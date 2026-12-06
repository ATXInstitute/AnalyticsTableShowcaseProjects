-- @connectionId: local

SELECT product,
       COUNT(*)                                             AS orders,
       SUM(units)                                           AS units,
       ROUND(SUM(revenue), 2)                               AS revenue,
       ROUND(100.0 * SUM(revenue - cost) / SUM(revenue), 1) AS margin_pct
FROM sales
WHERE region = '${focusRegion}'
  AND order_date >= DATE '${fromDate}'
GROUP BY product
ORDER BY revenue DESC
LIMIT ${topN}
