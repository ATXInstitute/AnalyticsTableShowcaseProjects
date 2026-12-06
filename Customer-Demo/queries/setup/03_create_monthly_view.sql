-- One reshaping, defined once, that every widget and pin can read.
CREATE OR REPLACE VIEW sales_by_month AS
SELECT month,
       SUM(revenue) AS revenue,
       SUM(units) AS units,
       ROUND(SUM(revenue * margin_pct) / SUM(revenue), 1) AS weighted_margin_pct
FROM sales GROUP BY month ORDER BY month
