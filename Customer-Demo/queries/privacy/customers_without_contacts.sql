-- The safe shape of the customer list: everything the business needs,
-- and none of the columns a person could be identified by.
SELECT customer_no, account, country, city, segment, revenue_ytd
FROM customers ORDER BY revenue_ytd DESC
