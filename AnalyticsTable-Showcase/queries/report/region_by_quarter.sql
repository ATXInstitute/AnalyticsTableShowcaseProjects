-- @connectionId: local

WITH q AS (
  SELECT region, quarter, COUNT(*) AS orders, SUM(units) AS units,
         SUM(revenue) AS revenue, SUM(revenue - cost) AS profit
  FROM sales GROUP BY region, quarter
)
SELECT c.region, c.quarter, c.orders, c.units,
       ROUND(c.revenue, 2)                        AS revenue,
       ROUND(100.0 * c.profit / c.revenue, 1)     AS margin_pct,
       ROUND(100.0 * (c.revenue / p.revenue - 1), 1) AS vs_last_year_pct
FROM q c
LEFT JOIN q p
  ON p.region = c.region
 AND p.quarter = CAST(CAST(substr(c.quarter, 1, 4) AS INTEGER) - 1 AS VARCHAR) || substr(c.quarter, 5)
WHERE c.quarter LIKE '2026%'
ORDER BY c.region, c.quarter
