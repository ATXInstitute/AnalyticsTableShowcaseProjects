-- @notebook v1
-- @requires pandas>=1.1

-- %% [markdown]
-- # Notebook tour
--
-- One document, every kind of cell. It **always runs from the top down** — press **Run all** above.
--
-- - **Text** cells like this one are Markdown: headings, **bold**, *italics*, `code`, lists and [links](https://www.atxinstitute.com).
-- - **Parameter** cells hold a value that SQL below uses as ${name}.
-- - **SQL** cells run on Local DuckDB; a later cell reads an earlier one by its name.
-- - **Python** cells read earlier results as pandas DataFrames and hand their `output` on.
-- - **Chart** cells draw bars or a line from any earlier result.
--
-- Nothing here needs a database set up: the first SQL cell makes the data.

-- %% [param] name=region
'EU'

-- %% [param] name=min_revenue
230

-- %% [markdown]
-- ## 1. SQL makes data
--
-- The cell below is named **sales**. It generates 12 months × 4 regions with DuckDB's range() — 48 rows.

-- %% [sql] name=sales
WITH regions(region, base) AS (VALUES ('EU', 160), ('US', 200), ('APAC', 110), ('LATAM', 70)),
months AS (SELECT range::INTEGER AS m FROM range(12))
SELECT strftime(DATE '2026-01-01' + to_months(m), '%Y-%m') AS month,
       region,
       base + m * 9 + (m % 3) * 6 AS revenue,
       (base / 10 + m)::INTEGER AS orders
FROM months, regions
ORDER BY month, region

-- %% [markdown]
-- A second SQL cell reads **sales** by its name, filtered by the **region** parameter. Change the parameter to 'US' and run again.

-- %% [sql] name=region_sales
SELECT month, revenue, orders
FROM sales
WHERE region = ${region}
ORDER BY month

-- %% [chart] source=region_sales type=line x=month y=revenue title="Revenue by month in the chosen region"

-- %% [sql] name=big_months
SELECT month, region, revenue
FROM sales
WHERE revenue >= ${min_revenue}
ORDER BY revenue DESC
LIMIT 10

-- %% [markdown]
-- ## 2. Python reads SQL results by name
--
-- Each Python cell starts in a fresh interpreter. It sees the earlier results it NAMES — here **sales** — as pandas DataFrames, and whatever it puts in `output` becomes its own result. What it prints is shown under the cell.

-- %% [python] name=by_region
-- summary = (sales.groupby('region', as_index=False)
--                 .agg(revenue=('revenue', 'sum'), orders=('orders', 'sum')))
-- summary['avg_order'] = (summary['revenue'] / summary['orders']).round(2)
-- summary['share_pct'] = (summary['revenue'] / summary['revenue'].sum() * 100).round(1)
-- print('Regions:', len(summary), '| total revenue:', int(summary['revenue'].sum()))
-- output = summary.sort_values('revenue', ascending=False)

-- %% [chart] source=by_region type=bar x=region y=revenue title="Revenue by region (from Python)"

-- %% [python] name=trend
-- monthly = sales.groupby('month', as_index=False)['revenue'].sum()
-- monthly['growth_pct'] = (monthly['revenue'].pct_change() * 100).round(1)
-- output = monthly

-- %% [chart] source=trend type=line x=month y=growth_pct title="Month-on-month growth, % (from Python)"

-- %% [markdown]
-- A Python cell does not have to return anything. This one only prints — it sets no `output`, so it hands nothing on (the cell says so).

-- %% [python] name=summary_note
-- best = by_region.iloc[0]
-- total = int(sales['revenue'].sum())
-- print(f"{len(sales)} rows, total revenue {total:,}")
-- print(f"Best region: {best['region']} with {int(best['revenue']):,} ({best['share_pct']}% of the total)")
-- print(f"Months with growth over 3%: {int((trend['growth_pct'] > 3).sum())}")

-- %% [markdown]
-- ## 3. SQL reads a Python result
--
-- **by_region** came from Python; this SQL cell queries it like a table.

-- %% [sql] name=above_average
SELECT region, revenue, avg_order, share_pct
FROM by_region
WHERE revenue > (SELECT AVG(revenue) FROM by_region)
ORDER BY revenue DESC

-- %% [markdown]
-- ## 4. Things to try
--
-- 1. **Run to here** on any SQL or Python cell runs every cell down to it, then stops.
-- 2. Break a cell on purpose (e.g. `raise ValueError('test')` in a Python cell): the run stops there, the error names the line, and every cell below says *Not run*.
-- 3. **Explain with Ask Greg** under a result writes a Text cell about it (needs an AI model in Settings).
-- 4. **Save as HTML** downloads a read-only report: text, tables, charts and what Python printed — no code.
-- 5. **Export .ipynb** opens in Jupyter; **Open .ipynb…** brings it back.
-- 6. Save the notebook, then schedule it in the Scheduler as a saved query; fill in *Scheduled report folder* to get a new HTML report every run.
-- 7. The file asks for **pandas>=1.1** (`-- @requires`, under *Delivery and requirements*). Change it to `pandas>=99` and Run all: the run stops before the first Python cell and names the missing package.
-- 8. Ctrl+Space in a SQL or Python cell suggests earlier cells, their columns and the parameters. Break a cell and press **Fix with Ask Greg** (needs an AI model): it proposes a fix you Apply or dismiss.
