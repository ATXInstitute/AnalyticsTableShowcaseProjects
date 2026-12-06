-- 1. Anything the scheduled import brought that we have not got yet.
--    The > guard is what makes this safe to run twice.
INSERT INTO sales_daily
SELECT order_date, region, product, channel, revenue, units
FROM daily_import
WHERE order_date > (SELECT COALESCE(MAX(order_date), DATE '1900-01-01') FROM sales_daily);

-- 2. One more day, from whatever the newest day now is. Works whether or
--    not a file arrived. The drift is deterministic, not random.
INSERT INTO sales_daily
SELECT order_date + INTERVAL 1 DAY,
       region, product, channel,
       ROUND(revenue * (1 + ((CAST(strftime(order_date + INTERVAL 1 DAY, '%j') AS INTEGER) % 7) - 3) / 100.0), -1),
       units
FROM sales_daily
WHERE order_date = (SELECT MAX(order_date) FROM sales_daily);

-- 3. What this run produced. The last statement that returns rows becomes
--    the pipeline table, so these are the rows that land on the sheet.
SELECT strftime(order_date, '%Y-%m-%d') AS order_date,
       region, product, channel, revenue, units
FROM sales_daily
WHERE order_date = (SELECT MAX(order_date) FROM sales_daily)
ORDER BY revenue DESC
