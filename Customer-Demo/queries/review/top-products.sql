SELECT product,
       SUM(revenue) AS revenue,
       SUM(units) AS units,
       ROUND(SUM(revenue * margin_pct) / SUM(revenue), 1) AS weighted_margin_pct
FROM sales GROUP BY product ORDER BY revenue DESC
