-- Where the scheduled import of northwind-daily-orders.xlsx lands.
-- Empty on purpose: see the note in demo-assets.mjs about why it must
-- nonetheless EXIST before the growth script ever runs.
CREATE TABLE IF NOT EXISTS daily_import (
  order_date DATE,
  region VARCHAR,
  product VARCHAR,
  channel VARCHAR,
  revenue DOUBLE,
  units INTEGER
)
