# Portfolio Performance & Risk Dashboard

Tracks how a stock portfolio performs and how risky it is.
Python pulls daily stock prices, SQL calculates returns and risk metrics,
and a Power BI dashboard will visualize the results.

## Progress
- [x] Download daily stock prices with Python (yfinance)
- [ ] Store prices in a SQL database
- [ ] Calculate daily returns with SQL window functions
- [ ] Risk metrics: volatility, max drawdown, Sharpe ratio
- [ ] Power BI dashboard

## Run it
```
pip install -r requirements.txt
python src/fetch_prices.py
```

## Tech
Python · pandas · SQL · Power BI
