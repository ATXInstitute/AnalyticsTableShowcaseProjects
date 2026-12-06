-- The Revenue · month to date card, by hand.
SELECT SUM(revenue) AS revenue FROM orders WHERE order_date >= DATE '2026-11-01' AND order_date < DATE '2026-12-01'
