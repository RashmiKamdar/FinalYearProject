#!/usr/bin/env python3
"""
Local MOCK backend for the Library Management VAPT lab.

- Listens on 127.0.0.1:8080 ONLY (never reachable from other machines).
  The emulator reaches it through its host alias http://10.0.2.2:8080/
- Contains FAKE data only. It is NOT the real PHP backend.
- Re-creates all 26 endpoints the app calls (request fields and JSON replies
  were read from the app's own Java source), with in-memory state so the full
  issue / return / block lifecycle works.
- Logs every request the app sends to mock_requests.log (evidence of what
  the client transmits: path, headers, body).
- Server-side behaviour here is ours, so results about server-side
  authorization must NOT be reported as findings against the app.

Run :  py -3.13 C:\\VAPT\\tools\\mock_server.py
Stop:  Ctrl+C
Log :  C:\\VAPT\\07_evidence_v2\\P1_baseline\\mock_requests.log
       (override with environment variable MOCK_LOG)
"""
import json, os, time, sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import parse_qs

PORT = 8080
LOG = os.environ.get("MOCK_LOG", r"C:\VAPT\07_evidence_v2\P1_baseline\mock_requests.log")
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
PENDING_ISSUE, ISSUED, PENDING_RETURN, RETURNED = [], [], [], []   # lists of dicts


def today():
    return time.strftime("%d-%m-%Y")


def ok(**kw):
    return dict(error=False, **kw)


def err(msg):
    return dict(error=True, message=msg)


def by_urn(lst, urn):
    return next((r for r in lst if r.get("urn") == urn), None)


def handle(path, f):
    g = lambda k, d="": f.get(k, [d])[0]
    p = path.strip("/")

    if p == "login.php":
        u = USERS.get(g("email"))
        if not u or u["password"] != g("password"):
            return err("Incorrect email or password!")
        user = {k: v for k, v in u.items() if k != "password"}
        user["email"] = g("email")
        return ok(user=user)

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
        with open(LOG, "a", encoding="utf-8") as fh:
            fh.write("=== %s POST %s\r\n" % (time.strftime("%H:%M:%S"), self.path))
            for k, v in self.headers.items():
                fh.write("%s: %s\r\n" % (k, v))
            fh.write("BODY: %s\r\n\r\n" % raw)
        out = json.dumps(handle(self.path, parse_qs(raw))).encode()
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(out)))
        self.end_headers()
        self.wfile.write(out)
        print("%s POST %-32s -> %d bytes" % (time.strftime("%H:%M:%S"), self.path, len(out)))

    do_GET = do_POST

    def log_message(self, *a):
        pass


if __name__ == "__main__":
    print("Mock server on http://127.0.0.1:%d  (emulator: http://10.0.2.2:%d/)  Ctrl+C to stop" % (PORT, PORT))
    print("log ->", LOG)
    print("Student   : student@test.local   / Student@123")
    print("Student 2 : student2@test.local  / Student@123")
    print("Librarian : librarian@test.local / Librarian@123")
    try:
        HTTPServer(("127.0.0.1", PORT), H).serve_forever()
    except KeyboardInterrupt:
        sys.exit(0)