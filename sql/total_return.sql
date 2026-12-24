WITH ends AS (
    SELECT DISTINCT
        ticker,
        FIRST_VALUE(close) OVER (PARTITION BY ticker ORDER BY date ASC) AS start_price,
        FIRST_VALUE(close) OVER (PARTITION BY ticker ORDER BY date DESC) AS end_price
    FROM prices
)
SELECT
    ticker,
    ROUND(start_price, 2) AS start_price,
    ROUND(end_price, 2) AS end_price,
    ROUND((end_price-start_price)/start_price*100, 2) AS total_return_pct,
    ROUND(1000 * (end_price - start_price) / start_price, 2) AS profit_on_1000
FROM ends
ORDER BY total_return_pct DESC;