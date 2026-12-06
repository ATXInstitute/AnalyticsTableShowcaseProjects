-- @connectionId: local

CREATE OR REPLACE TABLE sales AS
SELECT * FROM read_csv('${dataDir}/sales.csv', header = true, columns = {
  'order_id': 'INTEGER',
  'order_date': 'DATE',
  'month': 'VARCHAR',
  'quarter': 'VARCHAR',
  'region': 'VARCHAR',
  'country': 'VARCHAR',
  'product': 'VARCHAR',
  'category': 'VARCHAR',
  'channel': 'VARCHAR',
  'customer': 'VARCHAR',
  'units': 'INTEGER',
  'unit_price': 'DOUBLE',
  'revenue': 'DOUBLE',
  'cost': 'DOUBLE',
  'margin_pct': 'DOUBLE'
})
