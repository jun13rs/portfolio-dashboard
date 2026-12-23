WITH returns AS (
    SELECT
        ticker,
        (close - LAG(close) OVER (PARTITION BY ticker ORDER BY date))
            / LAG(close) OVER (PARTITION BY ticker ORDER BY date) * 100 AS daily_return_pct
    FROM prices
)
SELECT
    ticker,
    ROUND(MAX(daily_return_pct), 2) AS best_day_pct,
    ROUND(MIN(daily_return_pct), 2) AS worst_day_pct
FROM returns
GROUP BY ticker;