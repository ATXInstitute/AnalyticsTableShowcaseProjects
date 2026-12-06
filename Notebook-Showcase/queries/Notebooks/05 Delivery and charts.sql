-- @notebook v1
-- @format both

-- %% [markdown]
-- # Delivery and charts
--
-- This notebook delivers its scheduled report as **HTML and PDF** (Settings → *Scheduled report as*). Set *Scheduled report folder* (and, if you like, *E-mail the scheduled report to*), save, and schedule it: each run writes `05 Delivery and charts_<date>.html` and `.pdf` side by side.
--
-- Press **Run all**. The month with the most revenue was **{{best.month}}**.

-- %% [sql] name=sales
WITH regions(region, base) AS (VALUES ('EU', 160), ('US', 200), ('APAC', 110), ('LATAM', 70)),
months AS (SELECT range::INTEGER AS m FROM range(12))
SELECT strftime(DATE '2026-01-01' + to_months(m), '%Y-%m') AS month,
       region,
       base + m * 9 + (m % 3) * 6 AS revenue,
       (base / 10 + m)::INTEGER AS orders
FROM months, regions
ORDER BY month, region

-- %% [sql] name=monthly
select month, sum(revenue) as revenue, sum(orders) as orders from sales group by month order by month

-- %% [chart] source=monthly type=combo x=month y=revenue y2=orders title="Revenue (bars) and orders (line, right scale)"

-- %% [chart] source=sales type=heatmap x=month y=revenue group=region title="Revenue by region and month"

-- %% [sql] name=best
SELECT month, revenue FROM monthly ORDER BY revenue DESC LIMIT 1

-- %% [markdown]
-- ## Things to try
--
-- 1. Press **Format** under the *monthly* cell: keywords in capitals, one clause per line; the result does not change.
-- 2. The code is coloured as you type: keywords, strings, numbers, comments, functions and ${parameters}.
-- 3. Change the heatmap's *Rows* to month and *X* to region to turn it round.
-- 4. On a shared server, **Access** shares this notebook: *View* lets a colleague run it as an app without changing it.
