WITH with_start AS (
    SELECT
        ticker,
        date,
        close,
        FIRST_VALUE(close) OVER (PARTITION BY ticker ORDER BY date) AS start_price
    FROM prices
)
SELECT
    ticker,
    date,
    ROUND(((close - start_price) / start_price) * 100, 2) AS growth_pct
FROM with_start
ORDER BY ticker, date;