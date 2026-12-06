-- @notebook v1

-- %% [markdown]
-- # Monthly report app
--
-- Press **App** (top left) to see this notebook as a small app: choose a region and press **Run**. In **Edit**, press **Run all**.
--
-- **{{totals.region}}** led with **{{totals.revenue}}** revenue; all regions together made **{{totals.revenue.sum}}** across **{{monthly.rows}}** months.

-- %% [param] name=region control=select options="'EU', 'US', 'APAC', 'LATAM'" label="Region"
'EU'

-- %% [sql] name=sales
WITH regions(region, base) AS (VALUES ('EU', 160), ('US', 200), ('APAC', 110), ('LATAM', 70)),
months AS (SELECT range::INTEGER AS m FROM range(12))
SELECT strftime(DATE '2026-01-01' + to_months(m), '%Y-%m') AS month,
       region,
       base + m * 9 + (m % 3) * 6 AS revenue,
       (base / 10 + m)::INTEGER AS orders
FROM months, regions
ORDER BY month, region

-- %% [check] source=sales
-- rows = 48
-- not_blank(region)
-- between(revenue, 0, 1000)
-- unique(month, region)

-- %% [sql] name=totals mask="orders:partial"
SELECT region, SUM(revenue) AS revenue, SUM(orders) AS orders
FROM sales
GROUP BY region
ORDER BY revenue DESC

-- %% [chart] source=totals type=pie x=region y=revenue title="Share of revenue by region"

-- %% [sql] name=monthly
SELECT month, revenue
FROM sales
WHERE region = ${region}
ORDER BY month

-- %% [chart] source=monthly type=area x=month y=revenue title="Revenue by month in the chosen region"

-- %% [markdown]
-- ## Things to try
--
-- 1. Change a cell, then **Run changes**: the cells above it are reused (they say *reused*), the changed ones are marked *Changed* until they run.
-- 2. Break the check: change `rows = 48` to `rows = 50` — the run stops there and nothing below runs.
-- 3. Under a result: filter, click a column header to sort, **Profile**, **Open as tab**, **Place on sheet**.
-- 4. **History**: save twice and compare the versions; every run is logged.
-- 5. **Delivery and requirements**: put your address in *E-mail the scheduled report to* and schedule the notebook.
-- 6. Transform → Pipelines → "Notebook - report app as a step" runs this notebook as one pipeline step.
