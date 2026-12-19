# Runs every statement in sql/analysis.sql against hr.db and prints the results.
import sqlite3
import pandas as pd

conn = sqlite3.connect("hr.db")
sql = open("sql/analysis.sql", encoding="utf-8").read()

for statement in sql.split(";"):
    lines = [l for l in statement.strip().splitlines() if l.strip()]
    code = "\n".join(l for l in lines if not l.strip().startswith("--"))
    if not code:
        continue
    if code.lstrip().upper().startswith("SELECT"):
        titles = [l for l in lines if l.strip().startswith("--")]
        if titles:
            print(titles[0])
        print(pd.read_sql(code, conn).to_string(index=False))
        print()
    else:
        conn.execute(code)  # CREATE VIEW / DROP VIEW

conn.close()
