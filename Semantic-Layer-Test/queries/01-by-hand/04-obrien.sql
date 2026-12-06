SELECT SUM(o.amount) AS revenue, COUNT(*) AS orders FROM orders o JOIN customers c USING (customer_id) WHERE c.customer_name = 'O''Brien \ Sons'
