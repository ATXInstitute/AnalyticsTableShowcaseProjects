-- Five million order lines in, six numbers out. The two columns worth
-- pointing at are ORDERS (a distinct count) and P95_LINE (a percentile):
-- the two aggregates people abandon in a spreadsheet.
SELECT region,
       COUNT(*)                                AS order_lines,
       COUNT(DISTINCT order_id)                AS orders,
       ROUND(SUM(revenue) / 1000000, 1)        AS revenue_m,
       ROUND(AVG(revenue), 2)                  AS avg_line,
       ROUND(QUANTILE_CONT(revenue, 0.95), 2)  AS p95_line
FROM order_lines
GROUP BY region
ORDER BY revenue_m DESC
