"""Lab helper for Part 3. Usage:
  py -3.13 db_tool.py dump   <Library.db>            -> prints schema + all rows of table `login`
  py -3.13 db_tool.py setrole <Library.db> <Role>    -> sets role (e.g. Librarian) in every row (tamper test, lab emulator only)
"""
import sqlite3, sys

def dump(p):
    c = sqlite3.connect(p); cur = c.cursor()
    print("SCHEMA:")
    for (s,) in cur.execute("select sql from sqlite_master where sql is not null"): print(" ", s)
    cols = [r[1] for r in cur.execute("pragma table_info(login)")]
    rows = cur.execute("select * from login").fetchall()
    print("\nTABLE login: %d row(s)" % len(rows)); print(" | ".join(cols))
    for r in rows: print(" | ".join(str(x) for x in r))
    c.close()

def setrole(p, role):
    c = sqlite3.connect(p); c.execute("update login set role=?", (role,)); c.commit(); c.close()
    print("role set to", role)

if __name__ == "__main__":
    a = sys.argv[1:]
    if len(a) == 2 and a[0] == "dump": dump(a[1])
    elif len(a) == 3 and a[0] == "setrole": setrole(a[1], a[2])
    else: print(__doc__)