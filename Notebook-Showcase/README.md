# Notebook-Showcase

A demo of the **SQL notebook** and **Python scripts** (release 1.9 and the
notebook rounds after it). It needs no database setup: the notebook's first SQL
cell generates its own data.

Updated 2026-12-05: `-- @requires` in "01 Notebook tour", a text-anomalies cell in
"06 Objects app", a **Notebook dashboard** that reads notebook results, and two
**2-hour** notebooks ("07"/"08") with the **LongRun** sheet of scenarios.


## Before you start

1. **File -> Open Project**, pick the folder **Notebook-Showcase**.
2. Choose **Enable content** in the yellow strip. A project opened from a folder
   starts in Protected View, where no SQL or Python runs.
3. **Settings -> Python** should show a green line: Python 3.8+ with pandas.
   Leave the path empty to find one automatically, or give a `python.exe`.

## 1. The notebook — SQL -> Queries -> Notebooks -> "01 Notebook tour"

Press **Run all**. Every cell type, top to bottom:

| # | Cell | Name | What it shows |
| --- | --- | --- | --- |
| 1 | Text | | Markdown: headings, bold, italics, code, a list, a link |
| 2-3 | Parameter | region, min_revenue | Values SQL uses as ${name} |
| 5 | SQL | sales | 48 rows made with range() — no setup |
| 7 | SQL | region_sales | Reads **sales** by name, filtered by ${region} |
| 8 | Chart (line) | | From region_sales |
| 9 | SQL | big_months | ${min_revenue} in a WHERE |
| 11 | Python | by_region | pandas groupby over **sales**; prints a line |
| 12 | Chart (bar) | | From a PYTHON result |
| 13 | Python | trend | Month-on-month growth with pct_change() |
| 14 | Chart (line) | | Growth % from Python |
| 16 | Python | summary_note | Reads three earlier results, only prints (no output) |
| 18 | SQL | above_average | SQL over a Python result (by_region) |
| 19 | Text | | Things to try |

Things to try: change **region** to 'US'; **Run to here**; break a Python cell
(`raise ValueError('test')`) and watch the cells below say *Not run*; **Save as
HTML**; **Export .ipynb**; schedule it as a saved query with a *Scheduled report
folder*.

"02 Python only" is a notebook that is all Python: one cell hands **numbers**
to the next by name.

"03 Sheet range" starts from the **Sales** sheet instead of a database: a
**Sheet range** cell (sheet_sales = Sales!C1R1:C4R25, header row) is read as
the grid shows it, then a SQL cell (region_margin), a Python cell (monthly) and
two charts work over it. Change a figure on the sheet and Run all again.

"04 Report app" is the second round of notebook features: press **App** to use it
as an app (a Region list, Run), a **check** cell guards the data (rows, blanks,
range, uniqueness), the first Text cell quotes results with {{totals.region}} and
{{totals.revenue.sum}}, totals masks its orders column, and there are pie and area
charts. "Notebook - report app as a step" (Transform → Pipelines) runs it as one
pipeline step and writes the totals to the Start sheet.

"05 Delivery and charts" is set to deliver its scheduled report as **HTML and
PDF** (`-- @format both`): give it a *Scheduled report folder* and a schedule and
each run writes both files. It also has **bars with a line** on its own scale
(revenue and orders by month), a **heatmap** (revenue by region and month), SQL
written untidily so **Format** has something to tidy, and coloured code.

"01 Notebook tour" and "03 Sheet range" are also open as **notebook tabs** in
the sheet strip (marked NB): the whole window for the cells, and the results
stay while you look at a sheet. **+ -> Notebook** at the end of the strip opens
any notebook as a tab; the notebook window has **Open as tab**.

"06 Objects app" holds **dashboard objects** as cells: a title, two KPI cards,
a Region filter, a bar and a line chart, a table whose colour rule paints the
outlier rows red, a pivot of k-means segments, a masked customer table and a
**Run notebook** button. Press **App** to see them on the dashboard canvas;
click one for its Properties. Under them: an **outliers** analysis cell
(*flagged*), a **cluster** cell (*segments*), a **mask** cell (*customers_safe*)
and a **profile** of the masked table; the first SQL cell names its own
connection. A text **anomalies** cell (*name_check*) finds the double space,
trailing space and non-breaking space planted in *raw_names*.

The **Notebook dashboard** (Dashboard ribbon → Switch) is an ordinary dashboard
whose filter, KPI cards, chart and table use the source type **Notebook result**
(cells *flagged* and *name_check* of "06 Objects app"). Open it in a fresh
session without running the notebook: it runs the notebook once by itself.

"01 Notebook tour" asks for `pandas>=1.1` (`-- @requires`): set it to
`pandas>=99` and the run stops before the first Python cell, naming the package.

## 3. Long runs — "07 Long run - SQL (2 h)" and "08 Long run - Python (2 h)"

Each runs ONE cell for `run_minutes` minutes (shipped 120) and returns a
one-row receipt; a check cell fails unless the deadline was reached. The SQL
cell spins on a wall clock in DuckDB (about one core, flat memory); the Python
cell sleeps in 5-second heartbeats and reports the longest gap.

A 2-hour run meets three limits and the smallest wins. Since 2026-12-05 all
three default to **6 hours**, so a 2-hour run needs no settings changed:

| Limit | Default (before) |
| --- | --- |
| Settings → Advanced configuration → Background job timeout | 21600 s (7200 s) |
| `ANALYTICS_PYTHON_MAX_TIMEOUT_SEC` (Python only; restart the app) | 21600 s (600 s) |
| The Python cell's Time limit (`timeout=`), when empty | 21600 s (fixed 120 s) |

Start with **L1** (run_minutes = 1). The pipelines "Long run - SQL notebook
(2 h)" and "Long run - Python notebook (2 h)" run the same notebooks from the
Scheduler (schedules shipped DISABLED — Run now) and write the receipts to the
LongRun sheet. Scenarios L1–L12 are on that sheet, with a Result column.

## 4. The Run Python pipeline — Transform -> Pipelines -> "Python - margin columns"

Bound to the **Sales** sheet (C1R1:C4R25, header row). **Run**:

1. **Run Python** — the table arrives as `input` (a DataFrame); the script adds
   **Margin** and **Margin %** and puts the table in `output`. The sheet gains
   two columns.
2. **Run Python** — prints totals by region and sets no `output`, so the table
   passes on unchanged. What it printed is in the run log.

Ctrl+Z undoes the run. Open a step to see the editor.

## Expected

- Notebook: every cell OK; sales 48 rows; region_sales 12 rows; by_region 4 rows
  (US first); trend 12 rows, first growth empty; above_average 2 rows (US, EU).
- 04 Report app: the check cell passes 4 rules; Text reads "US led with …"; totals 4 rows
  with orders masked; App view → region US → monthly shows US months. The pipeline step
  writes the 4 totals rows to Start at C4R20.
- 05 Delivery and charts: monthly 12 rows; the combo chart has 12 bars and one line; the
  heatmap has 48 squares (4 regions x 12 months); Text names the best month (2026-12); Format leaves
  the result unchanged.
- 06 Objects app: flagged 48 rows with exactly one outlier (APAC, 2026-08, revenue 640);
  segments 48 rows in 3 clusters; customers_safe 24 rows with customer id, name and email masked;
  profile 5 rows. App view: 11 objects; Region = EU → Revenue KPI and charts show EU only.
- 06 name_check: raw_names 5 rows, 3 flagged (Ben, Carla, Dan) with anomaly_kinds filled in.
- Notebook dashboard: Revenue KPI equals the sum of *flagged*; the table shows 5 names, 3 shaded.
- 07 / 08 with run_minutes = 1: OK after ~60 s, reached_deadline 1, all checks pass. With 120 and
  the default limits: OK after ~2 h, elapsed_s ≈ 7200.
- 03 Sheet range: sheet_sales 24 rows; region_margin 4 rows (US first); monthly
  6 rows; both charts drawn.
- Pipeline: Sales gains Margin and Margin %; both steps succeed; step 2's message
  starts "The script set no output".
- Without pandas: the pandas cells fail with Python's own ImportError/AttributeError
  message and the line number — "02 Python only" still runs its first cell.
