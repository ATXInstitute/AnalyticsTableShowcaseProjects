SELECT region, SUM(revenue) AS revenue, SUM(units) AS units
FROM sales GROUP BY region ORDER BY revenue DESC
