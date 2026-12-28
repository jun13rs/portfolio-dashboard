import sqlite3, math, os
import pandas as pd

QUERIES = ["daily_returns", "total_return", "volatility", "drawdown_runup", "best_worst_day", "growth"]

conn = sqlite3.connect("portfolio.db")
conn.create_function("SQRT", 1, math.sqrt)
os.makedirs("powerbi", exist_ok=True)                  # make a "powerbi" folder

for name in QUERIES:
    sql = open(f"sql/{name}.sql").read()
    pd.read_sql_query(sql, conn).to_csv(f"powerbi/{name}.csv", index=False)
    print("Saved", name)
