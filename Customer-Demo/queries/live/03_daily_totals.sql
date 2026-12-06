-- What the pivot on the Daily sheet groups, written out as SQL.
-- Handy for "can we get this into our warehouse?" — yes, it is just this.
SELECT region, product, channel,
       SUM(revenue) AS revenue,
       SUM(units)   AS units,
       COUNT(*)     AS order_lines
FROM sales_daily
GROUP BY region, product, channel
ORDER BY region, product, channel
