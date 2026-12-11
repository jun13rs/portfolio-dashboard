import yfinance as yf
import sqlite3

data = yf.download("AAPL", period="1y", auto_adjust=True)

prices=data['Close'].reset_index()

#keeping date and closing price only

prices.columns = ['Date', 'Close']

#simple coloumn name change

prices['Date'] = prices['Date'].dt.strftime('%Y-%m-%d')
#creating new coloumn with ticker name
prices["ticker"] = "AAPL"

#opening connection to database file and creates new file if doesnt exist
conn = sqlite3.connect('portfolio.db')

#saving the data to the database as sql table, if table already exists it will be replaced
prices.to_sql('prices', conn, if_exists='replace', index=False)
#closing the connection to the database
conn.close()
# printing the number of rows saved to the database
print(f"saved {len(prices)} rows to the database")


