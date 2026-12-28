# Portfolio Performance & Risk Dashboard

Tracks how a stock portfolio performs and how risky it is. Python pulls a year of daily prices, SQL calculates return and risk metrics with window functions, and a Power BI dashboard visualizes the results.

## Dashboard
![Performance page](docs/performance.png)
![Risk page](docs/risk.png)

## Pipeline
```
Yahoo Finance → Python (yfinance, pandas) → SQLite → SQL metrics → CSV → Power BI
```

## What it calculates
| Metric | How (SQL) | File |
|---|---|---|
| Daily % return | `LAG()` window function | `sql/daily_returns.sql` |
| Total return + profit on $1,000 | `FIRST_VALUE()` sorted ASC / DESC | `sql/total_return.sql` |
| Best & worst single day | `MAX` / `MIN` with `GROUP BY` | `sql/best_worst_day.sql` |
| Volatility (std. dev. of daily returns) | `SQRT(AVG(r²) − AVG(r)²)` | `sql/volatility.sql` |
| Max drawdown & max run-up | running `MAX` / `MIN` over time | `sql/drawdown_runup.sql` |

## Sample findings (1 year)
- **AAPL returned +26%** vs. **+7.5% for the S&P 500 (SPY)**, with lower volatility than MSFT, AMZN and GOOGL.
- **GOOGL** fell **35%** from its peak at one point, the deepest drawdown in the portfolio.
- **SPY** was the calmest (≈1% daily volatility), showing the effect of diversification.

## Run it
```
pip install -r requirements.txt
python src/fetch_prices.py                 # default: AAPL AMZN MSFT GOOGL SPY
python src/fetch_prices.py NVDA TSLA SPY   # or pick your own tickers
python src/run_sql.py sql/total_return.sql
python src/export_csv.py                   # writes powerbi/*.csv for the dashboard
```

## Roadmap
- [x] Python ETL into SQLite
- [x] Return and risk metrics with SQL window functions
- [x] Power BI dashboard (Performance + Risk pages)

## Tech
Python · pandas · yfinance · SQLite · SQL window functions · Power BI