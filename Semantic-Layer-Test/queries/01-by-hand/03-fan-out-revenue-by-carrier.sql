-- Over-counts on purpose: an order with two parcels is summed twice.
SELECT s.carrier, SUM(o.amount) AS revenue, COUNT(s.shipment_id) AS shipments FROM orders o LEFT JOIN shipments s ON s.order_id = o.order_id GROUP BY 1 ORDER BY 1
