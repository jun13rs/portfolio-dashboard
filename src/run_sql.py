import math
import sqlite3, sys
import pandas as pd

conn = sqlite3.connect("portfolio.db")
conn.create_function("SQRT", 1, math.sqrt)
query = open(sys.argv[1]).read()
print(pd.read_sql_query(query, conn).to_string(index=False))
