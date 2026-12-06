SELECT strftime(order_date, '%Y-%m-%d') AS order_date,
       region, product, channel, revenue, units
FROM sales_daily
WHERE order_date > (SELECT MAX(order_date) - INTERVAL 3 DAY FROM sales_daily)
ORDER BY order_date, region, product
