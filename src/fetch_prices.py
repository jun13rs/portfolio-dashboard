import yfinance as yf

data = yf.download("AAPL", period="1mo", auto_adjust=True)
print(data.tail())