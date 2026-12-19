# Loads the HR csv into a SQLite database (hr.db) so I can query it with SQL.
import sqlite3
import pandas as pd

df = pd.read_csv("data/HR_capstone_dataset.csv")

# clean up column names (same fixes as in my Python project)
df = df.rename(columns={
    "average_montly_hours": "avg_monthly_hours",
    "time_spend_company": "tenure",
    "Work_accident": "work_accident",
    "promotion_last_5years": "promoted_last_5y",
    "Department": "department",
})

conn = sqlite3.connect("hr.db")
df.to_sql("employees", conn, if_exists="replace", index=False)
conn.close()

print(f"Loaded {len(df)} rows into hr.db (table: employees)")
