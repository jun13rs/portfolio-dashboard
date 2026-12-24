WITH returns AS (
    SELECT
        ticker,
        (close - LAG(close) OVER (PARTITION BY ticker ORDER BY date))
            / LAG(close) OVER (PARTITION BY ticker ORDER BY date) * 100 AS r
    FROM prices
)
SELECT
    ticker,
    ROUND(SQRT(AVG(r*r) - (AVG(r)*AVG(r))), 2) AS daily_volatility_pct
FROM returns
GROUP BY ticker
ORDER BY daily_volatility_pct DESC;