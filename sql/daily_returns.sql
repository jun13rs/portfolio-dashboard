WITH with_prev AS (
    SELECT
        ticker,
        date,
        close,
        LAG(close) OVER (PARTITION BY ticker ORDER BY date) AS prev_close
    FROM prices
)
SELECT
    ticker,
    date,
    close,
    prev_close,
    ROUND((close - prev_close ) / prev_close * 100, 2) AS daily_return_pct
FROM with_prev
WHERE prev_close IS NOT NULL
ORDER BY ticker, date
LIMIT 10;