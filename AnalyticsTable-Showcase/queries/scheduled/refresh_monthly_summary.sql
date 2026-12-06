-- @connectionId: local

CREATE OR REPLACE TABLE monthly_summary AS
SELECT month,
       COUNT(*)                                        AS orders,
       SUM(units)                                      AS units,
       ROUND(SUM(revenue), 2)                          AS revenue,
       ROUND(100.0 * SUM(revenue - cost) / SUM(revenue), 1) AS margin_pct,
       COUNT(DISTINCT customer)                        AS active_accounts
FROM sales
GROUP BY month
ORDER BY month
