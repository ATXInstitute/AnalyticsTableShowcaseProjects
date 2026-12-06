-- @connectionId: local

SELECT customer, region,
       COUNT(*)                                             AS orders,
       SUM(units)                                           AS units,
       ROUND(SUM(revenue), 2)                               AS revenue,
       ROUND(SUM(revenue) / COUNT(*), 2)                    AS avg_order,
       ROUND(100.0 * SUM(revenue - cost) / SUM(revenue), 1) AS margin_pct,
       strftime(MAX(order_date), '%Y-%m-%d')                AS last_order
FROM sales
GROUP BY customer, region
ORDER BY revenue DESC
