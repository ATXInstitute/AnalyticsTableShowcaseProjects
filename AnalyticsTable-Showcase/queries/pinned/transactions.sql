-- @connectionId: local

SELECT order_id, strftime(order_date, '%Y-%m-%d') AS order_date, region, country,
       product, channel, customer, units, revenue, margin_pct
FROM sales
ORDER BY order_id
