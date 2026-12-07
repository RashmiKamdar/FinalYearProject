#!/usr/bin/env python3
"""
Local MOCK backend v2 for the Library Management VAPT lab (Parts 4-5).

Same 26 endpoints and fake data as mock_server.py (v1, kept unchanged for Parts 1-3), plus the
SERVER-SIDE half of the Part 4 fixes. This is OUR test backend, so these checks demonstrate the
protocol the fixed app expects; they are not findings or fixes of the real (absent) PHP backend.

 - login.php returns a session token and expires_in (seconds)            (NIC 4.2 token sessions)
 - every other endpoint needs  Authorization: Bearer <token>             (token per call)
     missing / invalid / expired token -> HTTP 401
 - librarian-only endpoints reject student tokens -> HTTP 403            (role-based authorization)
 - a student token may only act on its own email / urn -> HTTP 403       (no identity spoofing)
 - approval codes are single-use and expire after MOCK_CODE_TTL seconds

Run :  py -3.13 C:\\VAPT\\tools\\mock_server_v2.py
Env :  MOCK_LOG (log path), MOCK_TOKEN_TTL (default 900 s), MOCK_CODE_TTL (default 600 s)
"""
import json, os, time, sys, secrets
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import parse_qs

PORT = 8080
LOG = os.environ.get("MOCK_LOG", r"C:\VAPT\07_evidence_v2\P5_retest\mock_requests_v2.log")
TOKEN_TTL = int(os.environ.get("MOCK_TOKEN_TTL", "900"))
CODE_TTL = int(os.environ.get("MOCK_CODE_TTL", "600"))
os.makedirs(os.path.dirname(LOG), exist_ok=True)

USERS = {
    "student@test.local": dict(password="Student@123", uid="1", id_no="S001", urn_no="URN1001",
        name="Test", surname="Student", course="BTech", year="4", semester="7",
        phone="9000000001", role="Student", verify="1"),
    "student2@test.local": dict(password="Student@123", uid="3", id_no="S002", urn_no="URN1002",
        name="Asha", surname="Patil", course="BTech", year="4", semester="7",
        phone="9000000003", role="Student", verify="1"),
    "librarian@test.local": dict(password="Librarian@123", uid="2", id_no="L001", urn_no="LIB001",
        name="Test", surname="Librarian", course="NA", year="NA", semester="NA",
        phone="9000000002", role="Librarian", verify="1"),
}
BOOKS = [
    dict(book_name="Operating System Concepts", author="Silberschatz", publication="Wiley", category="Computer", quantity="5"),
    dict(book_name="Computer Networks", author="Tanenbaum", publication="Pearson", category="Computer", quantity="3"),
    dict(book_name="Android Security Internals", author="Nikolay Elenkov", publication="No Starch", category="Security", quantity="2"),
    dict(book_name="The Web Application Hacker's Handbook", author="Stuttard", publication="Wiley", category="Security", quantity="4"),
    dict(book_name="Database System Concepts", author="Korth", publication="McGraw-Hill", category="Computer", quantity="6"),
    dict(book_name="Digital Forensics Basics", author="Casey", publication="Academic Press", category="Forensics", quantity="2"),
]
PENDING_ISSUE, ISSUED, PENDING_RETURN, RETURNED = [], [], [], []
TOKENS = {}      # token -> dict(email, role, urn, exp)
CODE_TIME = {}   # approval code -> time created

LIBRARIAN_ONLY = {"AddBook.php", "ApproveBookIssue.php", "ApproveBookReturn.php",
                  "LibrarianViewIssuedBooks.php", "ViewBlockStudents.php", "ViewUnblockStudents.php",
                  "BlockStudents.php", "UnblockStudents.php"}


def today():
    return time.strftime("%d-%m-%Y")


def ok(**kw):
    return dict(error=False, **kw)


def err(msg):
    return dict(error=True, message=msg)


def by_urn(lst, urn):
    return next((r for r in lst if r.get("urn") == urn), None)


def authorize(p, f, headers):
    """Return (status, body_or_None, note). status 200 means allowed."""
    if p == "login.php" or (p == "reset-password.php" and f.get("tag", [""])[0] == "forgot_pass"):
        return 200, None, "public endpoint"
    h = headers.get("Authorization", "")
    if not h.startswith("Bearer "):
        return 401, err("Unauthorized: token missing"), "DENY no token"
    sess = TOKENS.get(h[7:])
    if not sess:
        return 401, err("Unauthorized: token invalid"), "DENY invalid token"
    if time.time() >= sess["exp"]:
        TOKENS.pop(h[7:], None)
        return 401, err("Unauthorized: token expired"), "DENY expired token for %s" % sess["email"]
    if p in LIBRARIAN_ONLY and sess["role"] != "Librarian":
        return 403, err("Forbidden: librarian role required"), "DENY role %s on %s" % (sess["role"], p)
    if sess["role"] == "Student":
        em = f.get("email", [None])[0]
        ur = f.get("urn", [None])[0]
        if (em and em != sess["email"]) or (ur and ur != sess["urn"]):
            return 403, err("Forbidden: not your account"), "DENY identity mismatch (token %s)" % sess["email"]
    return 200, None, "ok user=%s role=%s" % (sess["email"], sess["role"])


def handle(path, f):
    g = lambda k, d="": f.get(k, [d])[0]
    p = path.strip("/")

    if p == "login.php":
        u = USERS.get(g("email"))
        if not u or u["password"] != g("password"):
            return err("Incorrect email or password!")
        user = {k: v for k, v in u.items() if k != "password"}
        user["email"] = g("email")
        tok = secrets.token_urlsafe(24)
        TOKENS[tok] = dict(email=g("email"), role=u["role"], urn=u["urn_no"], exp=time.time() + TOKEN_TTL)
        return ok(user=user, token=tok, expires_in=TOKEN_TTL)

    if p == "SearchBooks.php":
        return BOOKS
    if p == "AddBook.php":
        BOOKS.append(dict(book_name=g("name"), author=g("author"), publication=g("publication"),
                          category=g("cate"), quantity=g("qunat")))
        return ok(message="Book added successfully")
    if p == "VerifyStudents.php":
        u = USERS.get(g("email"))
        return ok(verify=u["verify"] if u else "0")

    if p == "BookBooking.php":
        PENDING_ISSUE.append(dict(name=g("name"), urn=g("urn"), email=g("email"), course=g("course"),
            year=g("year"), semester=g("sem"), book_name=g("book_name"), author_name=g("author"),
            publication=g("publication"), category=g("category"), approval_code=g("code")))
        CODE_TIME[g("code")] = time.time()
        return ok(message="Book request sent. Show the code to the librarian.")
    if p == "SearchIssuePending.php":
        r = by_urn(PENDING_ISSUE, g("urn"))
        return ok(message="Pending approval found", **r) if r else err("No pending request")
    if p == "CancelBookIssue.php":
        r = by_urn(PENDING_ISSUE, g("urn"))
        if r:
            PENDING_ISSUE.remove(r)
            return ok(message="Request cancelled", **{k: r[k] for k in ("course", "email", "name", "semester", "urn", "year")})
        return err("No pending request")
    if p == "ApproveBookIssue.php":
        r = next((x for x in PENDING_ISSUE if x["approval_code"] == g("code")), None)
        if not r:
            return err("Invalid code")
        if time.time() - CODE_TIME.get(g("code"), 0) > CODE_TTL:
            PENDING_ISSUE.remove(r)
            return err("Code expired")
        PENDING_ISSUE.remove(r)
        phone = next((u["phone"] for e, u in USERS.items() if e == r["email"]), "")
        ISSUED.append(dict(r, phone=phone, date=today()))
        return ok(message="Book issued successfully")

    if p == "StudentViewIssuedBooks.php":
        em = g("email")
        return [r for r in ISSUED if not em or r["email"] == em]
    if p == "LibrarianViewIssuedBooks.php":
        return ISSUED
    if p == "ReturnBook.php":
        PENDING_RETURN.append(dict(name=g("name"), urn=g("urn"), email=g("email"), course=g("course"),
            year=g("year"), semester=g("sem"), book_name=g("book_name"), author_name=g("author"),
            publication=g("publication"), category=g("category"), phone=g("phone"), approval_code=g("code")))
        CODE_TIME[g("code")] = time.time()
        return ok(message="Return request sent. Show the code to the librarian.")
    if p == "SearchReturnPending.php":
        r = by_urn(PENDING_RETURN, g("urn"))
        return ok(message="Pending return found", **r) if r else err("No pending return")
    if p == "CancelBookReturn.php":
        r = by_urn(PENDING_RETURN, g("urn"))
        if r:
            PENDING_RETURN.remove(r)
            return ok(message="Return cancelled", **{k: r[k] for k in ("course", "email", "name", "semester", "urn", "year")})
        return err("No pending return")
    if p == "ApproveBookReturn.php":
        r = next((x for x in PENDING_RETURN if x["approval_code"] == g("code")), None)
        if not r:
            return err("Invalid code")
        if time.time() - CODE_TIME.get(g("code"), 0) > CODE_TTL:
            PENDING_RETURN.remove(r)
            return err("Code expired")
        PENDING_RETURN.remove(r)
        for i in list(ISSUED):
            if i["urn"] == r["urn"] and i["book_name"] == r["book_name"]:
                ISSUED.remove(i)
        RETURNED.append(dict(r, date=today()))
        return ok(message="Book returned successfully")
    if p == "StudentViewReturnedBooks.php":
        return [r for r in RETURNED if r["urn"] == g("urn") or r["email"] == g("email")]

    # NOTE: the app's own naming is swapped - 'ViewBlockStudents' feeds the screen that
    # lists students you can BLOCK (verify=1); 'ViewUnblockStudents' lists blocked ones.
    def students(v):
        return [dict(name=u["name"], surname=u["surname"], urn_no=u["urn_no"], email=e)
                for e, u in USERS.items() if u["role"] == "Student" and u["verify"] == v
                and (not g("course") or u["course"] == g("course"))]
    if p == "ViewBlockStudents.php":
        return students("1")
    if p == "ViewUnblockStudents.php":
        return students("0")
    if p in ("BlockStudents.php", "UnblockStudents.php"):
        u = USERS.get(g("email"))
        if not u:
            return err("User not found")
        u["verify"] = g("status", "0")
        return ok(message="Student %s" % ("unblocked" if u["verify"] == "1" else "blocked"))

    if p == "reset-password.php":
        if g("tag") == "forgot_pass":
            return ok(message="Reset link sent to your email (mock)")
        u = USERS.get(g("email"))
        if u and u["password"] == g("old_password"):
            u["password"] = g("password")
            return ok(message="Password changed successfully")
        return err("Old password is incorrect")

    return err("Unknown endpoint: " + p)


class H(BaseHTTPRequestHandler):
    def do_POST(self):
        n = int(self.headers.get("Content-Length", 0) or 0)
        raw = self.rfile.read(n).decode("utf-8", "replace")
        f = parse_qs(raw)
        p = self.path.strip("/")
        status, body, note = authorize(p, f, self.headers)
        if status == 200:
            body = handle(self.path, f)
        with open(LOG, "a", encoding="utf-8") as fh:
            fh.write("=== %s POST %s\r\n" % (time.strftime("%H:%M:%S"), self.path))
            for k, v in self.headers.items():
                fh.write("%s: %s\r\n" % (k, v))
            fh.write("BODY: %s\r\n" % raw)
            fh.write("AUTH: %s -> HTTP %d\r\n\r\n" % (note, status))
        out = json.dumps(body).encode()
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(out)))
        self.end_headers()
        self.wfile.write(out)
        print("%s POST %-32s -> HTTP %d  %s" % (time.strftime("%H:%M:%S"), self.path, status, note))

    do_GET = do_POST

    def log_message(self, *a):
        pass


if __name__ == "__main__":
    print("Mock server v2 on http://127.0.0.1:%d  (emulator: http://10.0.2.2:%d/)  Ctrl+C to stop" % (PORT, PORT))
    print("token lifetime %d s, approval-code lifetime %d s" % (TOKEN_TTL, CODE_TTL))
    print("log ->", LOG)
    print("Student   : student@test.local   / Student@123")
    print("Student 2 : student2@test.local  / Student@123")
    print("Librarian : librarian@test.local / Librarian@123")
    try:
        HTTPServer(("127.0.0.1", PORT), H).serve_forever()
    except KeyboardInterrupt:
        sys.exit(0)