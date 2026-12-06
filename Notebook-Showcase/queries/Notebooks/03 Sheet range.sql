-- @notebook v1

-- %% [markdown]
-- # Sheet range cells
--
-- A notebook does not have to start from a database. A **Sheet range** cell reads a block of a sheet — here the **Sales** sheet, header row included — exactly as the grid shows it, every time the notebook runs.
--
-- Cells below read it by its name, **sheet_sales**: SQL as a table, Python as a DataFrame, a chart as its source.

-- %% [range] name=sheet_sales ref="Sales!C1R1:C4R25" header=1

-- %% [markdown]
-- ## SQL over the sheet

-- %% [sql] name=region_margin
SELECT Region,
       SUM(Revenue) AS revenue,
       SUM(Cost) AS cost,
       ROUND(100.0 * (SUM(Revenue) - SUM(Cost)) / SUM(Revenue), 1) AS margin_pct
FROM sheet_sales
GROUP BY Region
ORDER BY revenue DESC

-- %% [chart] source=region_margin type=bar x=Region y=revenue title="Revenue by region (from the Sales sheet)"

-- %% [markdown]
-- ## Python over the sheet

-- %% [python] name=monthly
-- monthly = sheet_sales.groupby('Month', as_index=False)[['Revenue', 'Cost']].sum()
-- monthly['Margin'] = monthly['Revenue'] - monthly['Cost']
-- output = monthly

-- %% [chart] source=monthly type=line x=Month y=Margin title="Margin by month (Python over the sheet)"

-- %% [markdown]
-- ## Try it
--
-- 1. Go to the **Sales** sheet, change a Revenue figure (e.g. EU in 2026-01), come back and **Run all**: every cell below follows.
-- 2. Untick **First row is the header**: the header row becomes data and the SQL cell fails — the column names are now C1..C4.
-- 3. Remove *Sales!* from the range: the cell says to name the sheet — a notebook has no current sheet of its own.
