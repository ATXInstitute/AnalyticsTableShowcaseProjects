# AnalyticsTable-KPI-Cockpit

A sample project for **ATX AnalyticsTable**: KPI cards and interactive dashboards. Nordlicht Outdoor is a
fictional outdoor retailer; its 18,309 order lines (2024-01-01 to 2026-11-30)
are in the seeded `project.duckdb`, and in `DATA\orders.csv` to rebuild it.

Open the folder with **File → Open Project**, then **Dashboard → Switch → KPI Cockpit**.

## What each card shows

The data ends on 2026-11-30, and the cards measure their periods back from that day.

| Card | Period | Value | Compared with | Change |
|---|---|---|---|---|
| Revenue · month to date | 2026-11-01 – 2026-11-30 | €240,652 | Previous period 2026-10-01 – 2026-10-30 | -2.3 % |
| Orders · last full quarter | 2026-07-01 – 2026-09-30 | 2020 | Previous year 2025-07-01 – 2025-09-30 | +14.9 % |
| Avg margin per line · 90 days | 2026-09-02 – 2026-11-30 | 44.3% | Target 45.0% | -1.5 % |
| Return rate · 30 days | 2026-11-01 – 2026-11-30 | 6.5% | Previous year 2025-11-01 – 2025-11-30 | +23.2 % |
| Revenue · year to date | 2026-01-01 – 2026-11-30 | €2,849,080 | Target €3,000,000 | -5.0 % |
| Avg delivery · last full quarter | 2026-07-01 – 2026-09-30 | 2.68 days | Previous year 2025-07-01 – 2025-09-30 | -9.5 % |

## Ten things to try

1. **Read the six cards** — Dashboard → Switch → KPI Cockpit. Each card names its period; the line under the number is the comparison.
2. **Change the date filter** — Order date → Last 30 days. Every card on order_date takes that window as its period and compares it with the 30 days before.
3. **Pick a region** — Region → EMEA. Cards, charts, pivot and the insight text follow; the filter bar shows a chip for it.
4. **Drill down** — Click EMEA in "Revenue by region": the chart shows its countries; click Germany for cities; the breadcrumb walks back.
5. **Click a channel** — In the channel donut, click Online: only the month chart and the pivot follow (Click filters → Only these widgets).
6. **Move the slider** — What if prices change by → +5 %: the year-to-date card shows the adjusted value and says so.
7. **Change the plan** — Settings → Parameters → revenueTarget → 2800000: the plan bullet moves.
8. **Apply a saved view** — Click "View: EMEA · last quarter", or Dashboard → Views. Save your own with Dashboard → Save view.
9. **Show the rows** — Right-click a KPI card or the Regions pivot → Show rows: the order lines behind the number, up to 500, Save CSV.
10. **Ask for a summary** — Click the insight card → properties → Write summary: Ask Greg writes two or three sentences from the card numbers only (needs an AI provider).

## Files

- `AnalyticsTable-KPI-Cockpit.atx` — the project (sheets Start and Numbers, dashboards KPI Cockpit and Regions)
- `project.duckdb` — the seeded database, table `orders`
- `DATA\orders.csv` and `queries\setup\01_build_orders.sql` — rebuild the table
- `queries\check\revenue_month_to_date.sql` — one card, checked by hand
- `SEMANTIC\` and `EMBED\` — the governed model and a URN dashboard with the same KPI card (see EMBED\README.md)

---

## Po polsku

Przykładowy projekt **ATX AnalyticsTable**: karty KPI i interaktywne pulpity. Nordlicht Outdoor to fikcyjna
firma; 18 309 wierszy zamówień (2024-01-01 – 2026-11-30) jest w `project.duckdb`.
Otwórz folder przez **File → Open Project**, potem **Dashboard → Switch → KPI Cockpit**. Karty liczą swoje
okresy wstecz od 2026-11-30 — najpóźniejszej daty w danych — a nie od dzisiaj. Arkusz **Numbers** pokazuje,
co każda karta musi wyświetlić, policzone w bazie, więc każdą kartę można sprawdzić ręcznie.
