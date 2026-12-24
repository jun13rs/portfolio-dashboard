import sqlite3
import yfinance as yf
import sys  


DEFAULT_TICKERS = ["AAPL", "AMZN", "MSFT", "GOOGL", "SPY"]

if len(sys.argv) > 1:          # did the user type any tickers?
    TICKERS = sys.argv[1:]      # take everything after the script name
else:
    TICKERS = DEFAULT_TICKERS

print("Tracking:", TICKERS)  # 5 tickers as strings, e.g. "AAPL". Include "SPY".

data = yf.download(TICKERS, period="1y", auto_adjust=True)

# wide table (one column per stock) -> long table (one row per stock per day)
prices = data["Close"].reset_index().melt(id_vars="Date", var_name="ticker", value_name="close")
prices = prices.rename(columns={"Date": "date"}).dropna()
prices["date"] = prices["date"].dt.strftime("%Y-%m-%d")

conn = sqlite3.connect("portfolio.db")
prices.to_sql("prices", conn, if_exists="replace", index=False)
conn.close()
print(f"Saved {len(prices)} rows for {len(TICKERS)} stocks")
