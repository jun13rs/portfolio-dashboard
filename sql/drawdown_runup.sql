WITH running AS (
    SELECT
        ticker,
        close,
        MAX(close) OVER (PARTITION BY ticker ORDER BY date) AS peak_so_far,
        MIN(close) OVER (PARTITION BY ticker ORDER BY date) AS low_so_far
    FROM prices
)
SELECT
    ticker,
    ROUND(MIN((close - peak_so_far) / peak_so_far * 100), 2) AS max_drawdown_pct,
    ROUND(MAX((close - low_so_far) / low_so_far * 100), 2) AS max_runup_pct
FROM running
GROUP BY ticker
ORDER BY max_drawdown_pct;