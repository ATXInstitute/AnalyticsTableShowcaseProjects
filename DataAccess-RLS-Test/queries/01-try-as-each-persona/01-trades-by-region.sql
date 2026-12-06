SELECT region, count(*) AS trades, sum(notional) AS notional FROM trades GROUP BY region ORDER BY region
