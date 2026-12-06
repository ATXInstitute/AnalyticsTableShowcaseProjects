-- 5,000,000 order lines over 1096 days, generated rather than stored.
-- ONE statement, like every other reset query here: the SQL editor sends
-- the whole box as a single query and does not split on semicolons.
--
-- The shape is a real order book, because an audience checks the obvious
-- things: three lines to an order, so COUNT(DISTINCT order_id) is not just
-- COUNT(*); one date, region, country and channel per ORDER; the price set
-- by the PRODUCT, adjusted by the region and a per-line discount, so the
-- same product does not appear twice in one order at unrelated prices; and
-- revenue exactly units x unit_price, which is the first thing anybody
-- reconciles.
CREATE OR REPLACE TABLE order_lines AS
WITH lines AS (
  SELECT i, i // 3 AS o FROM range(0, 5000000) t(i)
), shaped AS (
  SELECT i, o,
         (o * 31) % 3              AS reg,
         ((i // 2) * 13 + o) % 3   AS prod,
         1 + (i * 23) % 40         AS units,
         ((i * 29) % 17) * 0.5     AS disc_pct
  FROM lines
), priced AS (
  SELECT *, ROUND(([40, 64, 96])[1 + prod]
                  * ([1, 0.86, 0.71])[1 + reg]
                  * (1 - disc_pct / 100), 2) AS unit_price
  FROM shaped
)
SELECT 100000 + o                                                   AS order_id,
       DATE '2024-01-01' + CAST((o * 7919) % 1096 AS INTEGER)      AS order_date,
       (['EMEA', 'Americas', 'APAC'])[1 + reg]                        AS region,
       (['Germany', 'France', 'Poland',
         'United States', 'Brazil', 'Canada',
         'Japan', 'Australia', 'Singapore'])[1 + reg * 3 + (o // 5) % 3]
                                                                    AS country,
       (['Atlas', 'Beacon', 'Corvus'])[1 + prod]                    AS product,
       (['Direct', 'Partner'])[1 + (o * 11) % 2]                    AS channel,
       CAST(units AS INTEGER)                                       AS units,
       unit_price,
       ROUND(units * unit_price, 2)                                 AS revenue,
       ROUND(18 + ((i * 37) % 25) * 0.6, 1)                         AS margin_pct
FROM priced
