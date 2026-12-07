"""
backend_server.py  --  Authorized local test backend for the Library Management VAPT project.

WHAT THIS IS
Implements every endpoint listed in Functions.java (login.php, BookBooking.php, etc.)
using Flask + SQLite, written in the same naive, un-hardened style common to small
student PHP/MySQL projects of this kind. It is NOT a secure reference backend --
it deliberately reproduces realistic server-side weaknesses so that the backend
VAPT test plan (B-01 to B-12) in the report has genuine, reproducible findings to
record, rather than invented ones.

RUN ONLY ON YOUR OWN MACHINE, FOR YOUR OWN AUTHORIZED PROJECT. NEVER ON A PUBLIC HOST.

USAGE
    py -3.13 -m pip install flask --break-system-packages
    py -3.13 backend_server.py                      # HTTP  on 0.0.0.0:9090 (for the app/emulator)
    py -3.13 backend_server.py --tls cert.pem key.pem   # also starts HTTPS on 0.0.0.0:9443 (for B-01)

The database file backend.db is created and seeded on first run in the same folder.
Delete backend.db to reset all data.

TEST ACCOUNTS (seeded)
    student1@test.local   / Student@123   (role Student, verify=1, active)
    student2@test.local   / Student@456   (role Student, verify=1, active)
    blocked@test.local    / Blocked@123   (role Student, verify=0, BLOCKED)
    librarian@test.local  / Librarian@123 (role Librarian)

Every request is appended to backend_requests.log for evidence, in the same
format used by mock_server.py, so it can be cited in the report the same way.
"""
import argparse
import datetime
import json
import os
import secrets
import sqlite3
import threading

from flask import Flask, request, jsonify, g

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
DB_PATH = os.path.join(BASE_DIR, "backend.db")
LOG_PATH = os.path.join(BASE_DIR, "backend_requests.log")
_log_lock = threading.Lock()

app = Flask(__name__)
# DEBUG is OFF by default (secure default). Flip to True only to DEMONSTRATE
# the B-09 misconfiguration risk for the report, then flip back.
app.config["DEBUG"] = False


# --------------------------------------------------------------------------- #
# Database setup
# --------------------------------------------------------------------------- #
def get_db():
    if "db" not in g:
        g.db = sqlite3.connect(DB_PATH)
        g.db.row_factory = sqlite3.Row
    return g.db


@app.teardown_appcontext
def close_db(exception=None):
    db = g.pop("db", None)
    if db is not None:
        db.close()


def init_db():
    first_time = not os.path.exists(DB_PATH)
    conn = sqlite3.connect(DB_PATH)
    conn.executescript(
        """
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            id_no TEXT, urn_no TEXT, name TEXT, surname TEXT,
            course TEXT, year TEXT, semester TEXT, phone TEXT,
            email TEXT UNIQUE, password TEXT, role TEXT, verify TEXT
        );
        CREATE TABLE IF NOT EXISTS books (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT, author TEXT, publication TEXT, category TEXT, quantity INTEGER
        );
        CREATE TABLE IF NOT EXISTS transactions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            code TEXT, student_email TEXT, book_name TEXT,
            status TEXT, created_at TEXT, imei TEXT
        );
        CREATE TABLE IF NOT EXISTS reset_tokens (
            email TEXT, token TEXT, expires_at TEXT
        );
        """
    )
    if first_time:
        # NOTE: passwords stored in plain text here to mirror a very common
        # real-world student-project mistake, so B-07/B-09 style inspection
        # of the database itself also has something genuine to find. If you
        # want a "good practice" variant for comparison, hash these with
        # werkzeug.security.generate_password_hash and check with check_password_hash.
        conn.executemany(
            "INSERT INTO users (id_no,urn_no,name,surname,course,year,semester,phone,"
            "email,password,role,verify) VALUES (?,?,?,?,?,?,?,?,?,?,?,?)",
            [
                ("S001", "URN1001", "Test", "StudentOne", "BTech", "4", "7",
                 "9000000001", "student1@test.local", "Student@123", "Student", "1"),
                ("S002", "URN1002", "Test", "StudentTwo", "BTech", "4", "7",
                 "9000000002", "student2@test.local", "Student@456", "Student", "1"),
                ("S003", "URN1003", "Blocked", "StudentThree", "BTech", "3", "5",
                 "9000000003", "blocked@test.local", "Blocked@123", "Student", "0"),
                ("L001", "URN2001", "Test", "Librarian", "-", "-", "-",
                 "9000000099", "librarian@test.local", "Librarian@123", "Librarian", "1"),
            ],
        )
        conn.executemany(
            "INSERT INTO books (name,author,publication,category,quantity) VALUES (?,?,?,?,?)",
            [
                ("Clean Code", "Robert C. Martin", "Prentice Hall", "Programming", 3),
                ("Design Patterns", "Gang of Four", "Addison-Wesley", "Programming", 0),
                ("Introduction to Algorithms", "Cormen et al.", "MIT Press", "Computer Science", 2),
                # Categories matching Fetch_Books.java's actual spinner list
                # exactly: Storage, Architecture, Cloud Computing, Data
                # Science, Machine Learning, Artificial Intelligence,
                # Soft Skills, Novels. One or more books seeded per category.
                ("Storage Systems: A Technical Approach", "Raina/Riedel", "Morgan Kaufmann", "Storage", 2),
                ("Software Architecture Patterns", "Mark Richards", "O'Reilly", "Architecture", 1),
                ("Cloud Computing Essentials", "Thomas Erl", "Pearson", "Cloud Computing", 4),
                ("Data Science from Scratch", "Joel Grus", "O'Reilly", "Data Science", 3),
                ("Hands-On Machine Learning", "Aurelien Geron", "O'Reilly", "Machine Learning", 2),
                ("Out of Stock ML Title", "Test Author", "Test Pub", "Machine Learning", 0),
                ("Deep Learning", "Ian Goodfellow", "MIT Press", "Artificial Intelligence", 5),
                ("Soft Skills: The Software Developer's Life Manual", "John Sonmez", "Manning", "Soft Skills", 2),
                ("Nineteen Eighty-Four", "George Orwell", "Secker & Warburg", "Novels", 6),
            ],
        )
        conn.commit()
    conn.close()


# --------------------------------------------------------------------------- #
# Logging (same style as mock_server.py, for continuity of evidence)
# --------------------------------------------------------------------------- #
@app.before_request
def log_request():
    with _log_lock:
        with open(LOG_PATH, "a", encoding="utf-8") as f:
            f.write(f"=== {datetime.datetime.now().strftime('%H:%M:%S')} {request.method} {request.path}\n")
            for k, v in request.headers.items():
                f.write(f"{k}: {v}\n")
            body = request.get_data(as_text=True)
            f.write(f"BODY: {body}\n\n")


def db_execute(query, params=()):
    db = get_db()
    cur = db.execute(query, params)
    db.commit()
    return cur


def row_to_user_json(row):
    return {
        "uid": str(row["id"]), "id_no": row["id_no"], "urn_no": row["urn_no"],
        "name": row["name"], "surname": row["surname"], "course": row["course"],
        "year": row["year"], "semester": row["semester"], "phone": row["phone"],
        "email": row["email"], "role": row["role"], "verify": row["verify"],
    }


# --------------------------------------------------------------------------- #
# NOTE ON AUTHENTICATION DESIGN (read this before running B-03/B-04/B-05)
# --------------------------------------------------------------------------- #
# This backend deliberately does NOT issue or check any session token or
# bearer credential after login. Every endpoint below identifies "who is
# calling" purely from the "email" request parameter, exactly like the
# Android client's own code does (it reads the e-mail from its local SQLite
# row and places it in every subsequent request). This is a realistic and
# common mistake, and it is EXACTLY what backend tests B-03, B-04 and B-05
# exist to catch. Do not "fix" this before testing -- find it with the
# tests first, record it, THEN fix it in the remediated version
# (backend_server_remediated.py, provided separately).
# --------------------------------------------------------------------------- #

@app.route("/login.php", methods=["POST"])
def login():
    email = request.form.get("email", "")
    password = request.form.get("password", "")
    # imei is accepted but intentionally never stored or required (B-12: should PASS)
    row = db_execute("SELECT * FROM users WHERE email=?", (email,)).fetchone()
    if row is None or row["password"] != password:
        # Generic message for both "no such user" and "wrong password" (good practice)
        return jsonify({"error": True, "message": "Invalid email or password"})
    if row["verify"] == "0":
        return jsonify({"error": True, "message": "Your account has been blocked. Contact admin."})
    return jsonify({"error": False, "user": row_to_user_json(row)})
    # NOTE (B-02): no attempt counter, no lockout, no delay -> brute force is
    # possible. This is intentional so B-02 has something real to find.


@app.route("/reset-password.php", methods=["POST"])
def reset_password():
    email = request.form.get("email", "")
    row = db_execute("SELECT * FROM users WHERE email=?", (email,)).fetchone()
    if row is None:
        # NOTE (B-10): message differs for existing vs non-existing e-mail,
        # which is a user-enumeration weakness, intentional for the test.
        return jsonify({"error": True, "message": "No account with that email"})
    token = secrets.token_hex(16)
    expires = (datetime.datetime.now() + datetime.timedelta(hours=24)).isoformat()
    db_execute("DELETE FROM reset_tokens WHERE email=?", (email,))
    db_execute("INSERT INTO reset_tokens (email, token, expires_at) VALUES (?,?,?)",
               (email, token, expires))
    # NOTE (B-10): a real system would e-mail this token out of band. Returning
    # it directly in the API response is a common shortcut in student projects
    # and is itself the finding: anyone who can call this endpoint for any
    # e-mail receives a usable reset token for that account.
    return jsonify({"error": False, "message": "Password reset token generated",
                     "reset_token": token})


@app.route("/SearchBooks.php", methods=["POST"])
def search_books():
    # The real client (Fetch_Books.java) sends the parameter as
    # "book_category"; "category" is also accepted so curl-based manual
    # tests from the report keep working.
    category = request.form.get("book_category", request.form.get("category", ""))
    db = get_db()
    # NOTE (B-07): deliberately vulnerable to SQL injection via string
    # formatting instead of a parameterized query, to give the SQL-injection
    # test (B-07) something real to find. Try category = ' OR '1'='1
    # or a UNION SELECT to extract rows from the users table, e.g.:
    #   zzz' UNION SELECT id,email,password,role,0,0 FROM users --
    query = "SELECT * FROM books WHERE category = '%s'" % category
    try:
        rows = db.execute(query).fetchall()
    except sqlite3.OperationalError as e:
        # NOTE (B-09): returns the raw database error to the client, which
        # leaks schema information -- intentional finding. Returned as a
        # JSON array with one object so the client's JSONArray parser does
        # not crash; the message still appears in the HTTP body for curl use.
        return jsonify([{"book_name": "ERROR", "author": str(e), "publication": "",
                          "category": "", "quantity": "0"}])
    # IMPORTANT: Fetch_Books.java parses the response with
    # "new JSONArray(response)" directly -- a bare JSON array, NOT an object
    # wrapping an "error"/"books" field. Columns are read BY POSITION
    # (not by name) so that a UNION-based injection payload, whose result
    # columns are not named "name"/"author"/etc., still maps cleanly onto
    # the fields the client displays -- this is what makes the injected
    # data (e.g. other users' e-mail/password) show up directly in the
    # app's own book list UI for a compelling, reproducible screenshot.
    # Row shape is (id, name, author, publication, category, quantity).
    books = []
    for r in rows:
        try:
            books.append({
                "book_name": str(r[1]),
                "author": str(r[2]),
                "publication": str(r[3]),
                "category": str(r[4]),
                "quantity": str(r[5]),
            })
        except IndexError:
            continue
    return jsonify(books)


@app.route("/VerifyStudents.php", methods=["POST"])
def verify_students():
    email = request.form.get("email", "")
    row = db_execute("SELECT verify FROM users WHERE email=?", (email,)).fetchone()
    if row is None:
        return jsonify({"error": True, "message": "User not found"})
    return jsonify({"error": False, "verify": row["verify"]})


@app.route("/BookBooking.php", methods=["POST"])
def book_booking():
    try:
        email = request.form.get("email", "")
        book_name = request.form.get("book_name", "")
        quantity = request.form.get("quantity", "0")
        code = request.form.get("code", "")
        imei = request.form.get("imei", "")
        # NOTE (B-08): server does NOT re-check the blocked ("verify") status
        # here, and does NOT re-check real stock in the books table against
        # the client-supplied "quantity" string -- both are trusted from the
        # client, intentionally, so the business-logic test has real findings.
        # NOTE (B-06): the client-supplied "code" is stored as given, with no
        # server-side generation and no uniqueness check -- intentional.
        db_execute(
            "INSERT INTO transactions (code, student_email, book_name, status, created_at, imei) "
            "VALUES (?,?,?,?,?,?)",
            (code, email, book_name, "requested", datetime.datetime.now().isoformat(), imei),
        )
        return jsonify({"error": False, "message": "Book booking request submitted"})
    except Exception as e:
        # NOTE (B-09): leaks the raw exception text -- intentional finding.
        return jsonify({"error": True, "message": "Server error: %s" % str(e)})


@app.route("/CancelBookIssue.php", methods=["POST"])
def cancel_book_issue():
    email = request.form.get("email", "")
    code = request.form.get("code", "")
    db_execute("UPDATE transactions SET status='cancelled' WHERE student_email=? AND code=?",
               (email, code))
    return jsonify({"error": False, "message": "Issue request cancelled"})


@app.route("/CancelBookReturn.php", methods=["POST"])
def cancel_book_return():
    email = request.form.get("email", "")
    code = request.form.get("code", "")
    db_execute("UPDATE transactions SET status='cancelled' WHERE student_email=? AND code=?",
               (email, code))
    return jsonify({"error": False, "message": "Return request cancelled"})


@app.route("/StudentViewIssuedBooks.php", methods=["POST"])
def student_view_issued():
    # NOTE (B-03/B-04): identity comes only from the "email" parameter with
    # no session check -- intentional, this is what the test must find.
    email = request.form.get("email", "")
    rows = db_execute(
        "SELECT * FROM transactions WHERE student_email=? AND status IN ('requested','issued')",
        (email,)).fetchall()
    return jsonify({"error": False, "books": [dict(r) for r in rows]})


@app.route("/StudentViewReturnedBooks.php", methods=["POST"])
def student_view_returned():
    email = request.form.get("email", "")
    rows = db_execute("SELECT * FROM transactions WHERE student_email=? AND status='returned'",
                       (email,)).fetchall()
    return jsonify({"error": False, "books": [dict(r) for r in rows]})


@app.route("/ReturnBook.php", methods=["POST"])
def return_book():
    email = request.form.get("email", "")
    code = request.form.get("code", "")
    db_execute("UPDATE transactions SET status='return_requested' WHERE student_email=? AND code=?",
               (email, code))
    return jsonify({"error": False, "message": "Return requested"})


# ---- Librarian endpoints: NOTE (B-05) none of these check that the caller's
# role is actually Librarian; they trust that only the librarian UI calls them.
@app.route("/AddBook.php", methods=["POST"])
def add_book():
    try:
        name = request.form.get("book_name", "")
        author = request.form.get("author", "")
        publication = request.form.get("publication", "")
        category = request.form.get("category", "")
        quantity = int(request.form.get("quantity", "0"))
        db_execute("INSERT INTO books (name,author,publication,category,quantity) VALUES (?,?,?,?,?)",
                   (name, author, publication, category, quantity))
        return jsonify({"error": False, "message": "Book added"})
    except Exception as e:
        return jsonify({"error": True, "message": "Server error: %s" % str(e)})


@app.route("/BlockStudents.php", methods=["POST"])
def block_students():
    email = request.form.get("email", "")
    db_execute("UPDATE users SET verify='0' WHERE email=?", (email,))
    return jsonify({"error": False, "message": "Student blocked"})


@app.route("/UnblockStudents.php", methods=["POST"])
def unblock_students():
    email = request.form.get("email", "")
    db_execute("UPDATE users SET verify='1' WHERE email=?", (email,))
    return jsonify({"error": False, "message": "Student unblocked"})


@app.route("/ViewBlockStudents.php", methods=["POST"])
def view_blocked():
    rows = db_execute("SELECT * FROM users WHERE verify='0' AND role='Student'").fetchall()
    return jsonify({"error": False, "students": [row_to_user_json(r) for r in rows]})


@app.route("/ViewUnblockStudents.php", methods=["POST"])
def view_unblocked():
    rows = db_execute("SELECT * FROM users WHERE verify='1' AND role='Student'").fetchall()
    return jsonify({"error": False, "students": [row_to_user_json(r) for r in rows]})


@app.route("/SearchIssuePending.php", methods=["POST"])
def search_issue_pending():
    rows = db_execute("SELECT * FROM transactions WHERE status='requested'").fetchall()
    return jsonify({"error": False, "pending": [dict(r) for r in rows]})


@app.route("/SearchReturnPending.php", methods=["POST"])
def search_return_pending():
    rows = db_execute("SELECT * FROM transactions WHERE status='return_requested'").fetchall()
    return jsonify({"error": False, "pending": [dict(r) for r in rows]})


@app.route("/ApproveBookIssue.php", methods=["POST"])
def approve_book_issue():
    code = request.form.get("code", "")
    # NOTE (B-06/B-11): approving by code alone, with no check of who
    # requested it or whether it was already approved, allows a captured
    # code to be replayed. Intentional for the test.
    db_execute("UPDATE transactions SET status='issued' WHERE code=?", (code,))
    return jsonify({"error": False, "message": "Issue approved"})


@app.route("/ApproveBookReturn.php", methods=["POST"])
def approve_book_return():
    code = request.form.get("code", "")
    db_execute("UPDATE transactions SET status='returned' WHERE code=?", (code,))
    return jsonify({"error": False, "message": "Return approved"})


@app.route("/LibrarianViewIssuedBooks.php", methods=["POST"])
def librarian_view_issued():
    rows = db_execute("SELECT * FROM transactions WHERE status='issued'").fetchall()
    return jsonify({"error": False, "books": [dict(r) for r in rows]})


@app.route("/_health", methods=["GET"])
def health():
    return jsonify({"ok": True, "service": "library-management test backend"})


if __name__ == "__main__":
    init_db()
    parser = argparse.ArgumentParser()
    parser.add_argument("--tls", nargs=2, metavar=("CERT", "KEY"), default=None,
                         help="Path to a certificate and key PEM file to also serve HTTPS on port 9443")
    parser.add_argument("--http-port", type=int, default=9090)
    parser.add_argument("--https-port", type=int, default=9443)
    args = parser.parse_args()

    if args.tls:
        import ssl
        cert, key = args.tls
        ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
        ctx.load_cert_chain(cert, key)

        def run_https():
            app.run(host="0.0.0.0", port=args.https_port, ssl_context=ctx, debug=False, use_reloader=False)

        threading.Thread(target=run_https, daemon=True).start()
        print(f"HTTPS test listener on 0.0.0.0:{args.https_port} (for B-01 TLS testing)")

    print(f"HTTP backend on 0.0.0.0:{args.http_port}  (emulator reaches it as 10.0.2.2:{args.http_port})")
    print(f"Database: {DB_PATH}")
    print(f"Request log: {LOG_PATH}")
    print("Test accounts: student1@test.local/Student@123, student2@test.local/Student@456, "
          "blocked@test.local/Blocked@123, librarian@test.local/Librarian@123")
    app.run(host="0.0.0.0", port=args.http_port, debug=False, use_reloader=False)
