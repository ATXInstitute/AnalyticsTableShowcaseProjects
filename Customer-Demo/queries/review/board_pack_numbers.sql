-- The board pack's own numbers, computed by the database, not by a sheet.
SELECT region,
       product,
       SUM(revenue)                                        AS revenue,
       SUM(units)                                          AS units,
       ROUND(SUM(revenue * margin_pct) / SUM(revenue), 1)   AS weighted_margin_pct
FROM sales
GROUP BY region, product
ORDER BY region, product
