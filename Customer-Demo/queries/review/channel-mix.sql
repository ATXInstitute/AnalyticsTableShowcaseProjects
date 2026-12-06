SELECT channel,
       SUM(revenue) AS revenue,
       ROUND(100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 1) AS share_pct
FROM sales GROUP BY channel ORDER BY revenue DESC
