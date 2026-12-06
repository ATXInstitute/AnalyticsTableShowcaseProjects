-- @notebook v1

-- %% [markdown]
-- # Objects app
--
-- Dashboard objects in a notebook. Press **Run all**, then **App** (top left): the title, the KPI cards, the region filter, the charts, the table and the **Run notebook** button are the dashboard's own objects, laid out on its canvas. Click one to open its **Properties**.

-- %% [sql] name=sales connection=__local_duckdb__
WITH regions(region, base) AS (VALUES ('EU', 160), ('US', 200), ('APAC', 110), ('LATAM', 70)),
months AS (SELECT range::INTEGER AS m FROM range(12))
SELECT strftime(DATE '2026-01-01' + to_months(m), '%Y-%m') AS month,
       region,
       -- one month in APAC is far out of line, so the outlier cell has something to find
       CASE WHEN region = 'APAC' AND m = 7 THEN 640 ELSE base + m * 9 + (m % 3) * 6 END AS revenue,
       (base / 10 + m)::INTEGER AS orders
FROM months, regions
ORDER BY month, region

-- %% [analysis] name=flagged op=outliers source=sales columns=revenue keep=all methods=iqr,modz

-- %% [analysis] name=segments op=cluster source=sales features=revenue,orders k=3 scaling=zscore

-- %% [sql] name=customers
SELECT 'C' || lpad(i::VARCHAR, 3, '0') AS customer_id,
       ['Anna Nowak', 'Ben Weber', 'Carla Ruiz', 'Dan Moreau', 'Eva Silva', 'Fang Li'][i % 6 + 1] AS name,
       lower(replace(['Anna Nowak', 'Ben Weber', 'Carla Ruiz', 'Dan Moreau', 'Eva Silva', 'Fang Li'][i % 6 + 1], ' ', '.')) || i || '@example.com' AS email,
       ['EU', 'US', 'APAC', 'LATAM'][i % 4 + 1] AS region,
       100 + (i * 37) % 900 AS lifetime_value
FROM range(24) t(i)

-- %% [analysis] name=customers_safe op=mask source=customers auto=1

-- %% [analysis] name=profile op=profile source=customers_safe

-- %% [sql] name=raw_names
SELECT * FROM (VALUES
  (1, 'Anna Nowak'),
  (2, 'Ben  Weber'),
  (3, 'Carla Ruiz '),
  (4, 'Dan' || chr(160) || 'Moreau'),
  (5, 'Eva Silva')
) AS t(id, name)

-- %% [analysis] name=name_check op=anomalies source=raw_names columns=name

-- %% [widget] kind=title id=obj_title x=20 y=16 w=560 h=52
-- {
--   "text": "Revenue cockpit",
--   "fontSize": 24,
--   "fontBold": true,
--   "align": "left",
--   "vAlign": "middle",
--   "color": "#1f2a44"
-- }

-- %% [widget] kind=dropdownFilter id=obj_region x=600 y=16 w=240 h=80
-- {
--   "sourceKind": "notebook",
--   "notebookCell": "flagged",
--   "column": "region",
--   "label": "Region",
--   "multiSelect": true
-- }

-- %% [widget] kind=kpiNumber id=obj_revenue x=20 y=84 w=260 h=120
-- {
--   "sourceKind": "notebook",
--   "notebookCell": "flagged",
--   "valueColumn": "revenue",
--   "aggregation": "sum",
--   "label": "Revenue",
--   "decimals": 0,
--   "thousandSeparator": ",",
--   "prefix": "$"
-- }

-- %% [widget] kind=kpiNumber id=obj_orders x=300 y=84 w=260 h=120
-- {
--   "sourceKind": "notebook",
--   "notebookCell": "flagged",
--   "valueColumn": "orders",
--   "aggregation": "sum",
--   "label": "Orders",
--   "decimals": 0,
--   "thousandSeparator": ","
-- }

-- %% [widget] kind=button id=obj_run x=600 y=112 w=240 h=56
-- {
--   "label": "Run notebook",
--   "action": "runNotebook",
--   "backgroundColor": "#0f6cbd",
--   "color": "#ffffff"
-- }

-- %% [widget] kind=chart id=obj_by_region x=20 y=220 w=420 h=300
-- {
--   "aggregation": "sum",
--   "limit": 200,
--   "showLegend": true,
--   "legendPosition": "bottom",
--   "showGrid": true,
--   "showXAxis": true,
--   "showYAxis": true,
--   "fontSize": 11,
--   "showDataLabels": false,
--   "curveType": "monotone",
--   "showDots": true,
--   "strokeWidth": 2,
--   "areaOpacity": 0.25,
--   "stacked": false,
--   "barRadius": 4,
--   "innerRadius": 0,
--   "showPercentage": true,
--   "palette": [
--     "#6366f1",
--     "#22d3ee",
--     "#f59e0b",
--     "#10b981",
--     "#f43f5e",
--     "#a78bfa",
--     "#fb923c",
--     "#34d399"
--   ],
--   "sourceKind": "notebook",
--   "notebookCell": "flagged",
--   "chartType": "bar",
--   "dimension": "region",
--   "series": [
--     {
--       "column": "revenue"
--     }
--   ],
--   "title": "Revenue by region"
-- }

-- %% [widget] kind=chart id=obj_by_month x=460 y=220 w=420 h=300
-- {
--   "aggregation": "sum",
--   "limit": 200,
--   "showLegend": true,
--   "legendPosition": "bottom",
--   "showGrid": true,
--   "showXAxis": true,
--   "showYAxis": true,
--   "fontSize": 11,
--   "showDataLabels": false,
--   "curveType": "monotone",
--   "showDots": false,
--   "strokeWidth": 2,
--   "areaOpacity": 0.25,
--   "stacked": false,
--   "barRadius": 4,
--   "innerRadius": 0,
--   "showPercentage": true,
--   "palette": [
--     "#6366f1",
--     "#22d3ee",
--     "#f59e0b",
--     "#10b981",
--     "#f43f5e",
--     "#a78bfa",
--     "#fb923c",
--     "#34d399"
--   ],
--   "sourceKind": "notebook",
--   "notebookCell": "flagged",
--   "chartType": "line",
--   "dimension": "month",
--   "series": [
--     {
--       "column": "revenue"
--     }
--   ],
--   "title": "Revenue by month"
-- }

-- %% [widget] kind=dataTable id=obj_table x=20 y=540 w=860 h=300
-- {
--   "sourceKind": "notebook",
--   "notebookCell": "flagged",
--   "title": "Months flagged as outliers in red",
--   "columns": [
--     {
--       "name": "month"
--     },
--     {
--       "name": "region"
--     },
--     {
--       "name": "revenue"
--     },
--     {
--       "name": "outlier"
--     },
--     {
--       "name": "outlier_reason",
--       "label": "Why"
--     }
--   ],
--   "conditions": [],
--   "rowLimit": 500,
--   "refreshSeconds": 0,
--   "zebra": true,
--   "clickToSort": true,
--   "rules": [
--     {
--       "column": "outlier",
--       "op": "eq",
--       "value": "true",
--       "background": "#fde2e2",
--       "color": "#9b1c1c",
--       "bold": true,
--       "wholeRow": true
--     }
--   ]
-- }

-- %% [widget] kind=pivotTable id=obj_segments x=20 y=860 w=520 h=220
-- {
--   "sourceKind": "notebook",
--   "notebookCell": "segments",
--   "title": "Segments (k-means)",
--   "rowDimensions": [
--     "cluster"
--   ],
--   "columnDimensions": [
--     "region"
--   ],
--   "valueColumn": "revenue",
--   "aggregation": "avg",
--   "showSubtotals": false,
--   "showGrandTotal": true
-- }

-- %% [widget] kind=dataTable id=obj_customers x=560 y=860 w=520 h=220
-- {
--   "sourceKind": "notebook",
--   "notebookCell": "customers_safe",
--   "title": "Customers — personal data masked",
--   "columns": [],
--   "conditions": [],
--   "rules": [],
--   "rowLimit": 100,
--   "refreshSeconds": 0,
--   "zebra": true,
--   "clickToSort": true
-- }

-- %% [markdown]
-- ## Things to try
--
-- 1. In **App**, pick EU in the Region filter: the KPI cards, both charts and the table follow; the pivot of segments too (it has a region column).
-- 2. Click the table, then in **Properties** change the colour rule — the notebook file gets a one-line change.
-- 3. **Add object** above the canvas adds any dashboard object; it reads this notebook's latest result.
-- 4. The *flagged* cell finds the APAC month that is far out of line (outlier = true); *segments* splits the rows into three clusters; *customers_safe* masks the names and e-mails before anything below reads them; *name_check* finds the double space, the trailing space and the non-breaking space in *raw_names* (anomaly_count, anomaly_kinds).
-- 5. A dashboard anywhere in the project can read these results: source type **Notebook result**. The **Notebook dashboard** (Dashboard ribbon → Switch) does exactly that.
