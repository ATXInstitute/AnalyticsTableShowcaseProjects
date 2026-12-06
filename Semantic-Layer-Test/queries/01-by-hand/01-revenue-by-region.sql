SELECT g.region, SUM(o.amount) AS revenue FROM orders o JOIN customers c ON c.customer_id = o.customer_id JOIN geo g ON g.city_id = c.city_id GROUP BY 1 ORDER BY 1
