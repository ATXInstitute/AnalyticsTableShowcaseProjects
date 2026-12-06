# AnalyticsTable-Showcase

A five-minute tour of AnalyticsTable for a management audience. Fictional company
(Aurora Electronics), real engine: every number is read from the DuckDB database in this folder.

| | |
|---|---|
| Orders | 10,000 |
| Revenue | €21,200,504 |
| Accounts | 40 |
| Period | January 2025 – September 2026 |

## Open it

File → Open Project → this folder. The project opens on **Sales**.

## What is on each page

1. **Sales** — a 10,000-row DuckDB query pinned to the grid (a filter funnel on every header) and,
   beside it, a pivot (region × product), three charts and a roadmap timeline — all reading the same
   table. The banner at the top points to the PDF report designer.
2. **Accounts** — a pre-aggregated query pinned with data bars, a colour scale and arrows; the account
   contacts masked four ways (hash, partial, redact, synthetic); a query driven by `${focusRegion}`,
   `${topN}` and `${fromDate}`.
3. **Report** — the output of the *Build executive report* pipeline (SQL → format → PDF → Excel), a
   heatmap, a quarterly chart, and the report, schedule and parameter catalogue.
4. **Quality** — 20 rows with planted problems (invisible characters, an HTML entity, a number stored
   as text, three outliers). Check the left block with **Transform → Anomalies** and **Transform → Outliers**
   and fix it yourself; the right-hand block shows what the detectors report, before and after, and why.
5. **Roadmap** — a five-phase project plan typed as a table, and a Reports → Timeline BOUND to it: dates,
   owners, milestones and the "points to implement" (one bullet per `;`) all come from the cells.
   Change a date in the table and the chart moves. Below it, two **waterfalls**, each bound to a small
   DuckDB query pinned on the right: a revenue bridge (Jan–Sep 2025 → one step per region → Jan–Sep 2026)
   and a walk from 2026 revenue to gross margin (each product's cost a decrease).
   Under the waterfalls, **AI on the same figures**: `=AI_PROMPT(…)` cells that comment on the bridge,
   on each region and on the margin walk (press **Functions → Calc Sheet**), the cell that step 7 of the
   pipeline fills with an AI executive summary, and four **Ask Greg** questions with the answer to expect.
   All of it needs an AI model (**Ask Greg → Providers**); without one the cells show `#AI_ERR` and the
   pipeline step only warns. Account contacts reach a model only as PII-masked pseudonyms.
6. **Knowledge** — the policy behind the numbers. Two policy PDFs in `POLICIES\` (the *Commercial Policy 2026*
   and the *Pricing and Discount Memo 2025* it replaces) and two approval matrices on the sheet — the policy's,
   and a stale copy the Partner desk keeps — become one **knowledge base** (menu bar → **Knowledge**). The sheet
   gives the five steps (an embedding model under **Ask Greg → Providers**, then New → Documents → Range), searches
   to try (keyword, hybrid, similarity, *as of*), the contradictions a run must find — three exact ones between the
   two matrices, found by key with no AI, and none for the rows that agree — and five **Ask Greg** questions that
   join a rule from the policy to the 10,000 order lines, with the answer computed from the data. No base ships:
   a base pins the embedding model it was built with, and yours is not ours.
7. **Executive** dashboard — **Dashboard → Switch**. Section headings are text widgets; four filters
   drive every widget on the `sales` table.
8. **Forecast** dashboard — **Dashboard → Switch**. The sales outlook, fitted live from the same table:
   monthly revenue with 80 % / 95 % bands, a *Plan (+5 %)* and a *Downside (−8 %)* scenario and the
   backtest drawn over the history; one forecast per region; units by channel (damped Holt); average
   margin. Below, three **histograms**: order revenue (median and 90th percentile), margin per order
   (normal curve, ±1σ band, 25 % target) and order revenue per channel as a share of its orders. The
   region / product / channel slicers and the *Order size* range slider filter the history every
   forecast learns from. `${forecastMonths}` (Settings → Parameters, default 6) sets how far ahead the
   revenue outlook reaches.
9. **Sales Explorer** dashboard — the same 10,000 order lines read through the **semantic model** in
   `SEMANTIC\` (Settings → Semantic objects → *This project*): one dataset, five dimensions, six measures
   (Revenue, Cost of goods, Gross margin, Units sold, Orders, Active accounts), two calculated members
   (Gross margin %, Average order value) and a *Year 2026* filter. Every KPI, chart and the pivot is bound
   to those definitions (source: **Governed metric**), not to the table. The three amber **How it works**
   boxes are for you: double-click one and write the explanation in *Text*.

## Seven things to click

- **Export → PDF report → Executive Sales Pack → Export** — the whole board pack, printed from the project.
- **Settings → Parameters** — set `focusRegion` to *North America*, then **Refresh Data** on the Accounts sheet.
- **Transform → Pipelines → Build executive report → Run**.
- **Settings → Parameters** — set `forecastMonths` to 12; the revenue outlook on **Forecast** reaches a year ahead.
- **Settings → Scheduler** — seven ordered jobs. All ship **disabled**; nothing runs until you switch one on.
- **Knowledge** sheet — build the *Aurora policies* base in five steps, **Find conflicts**, then ask Greg *How many 2026 orders needed CFO approval because of their value?*
- Right-click the pivot → **Properties** — swap `product` for `channel`; it re-queries DuckDB.

## Folders

Nothing in this project names a drive. `outDir`, `dataDir` and `backupDir` are built on
`${projectDir}` — a built-in parameter the app sets to wherever the project was opened from —
so the folder works unchanged in your home folder, Documents or a network share. `${homeDir}`
(your home folder) is built in as well, e.g. `backupDir = ${homeDir}/AnalyticsTable-backups`.

## Rebuilding the database

It ships seeded. To rebuild it from `DATA\sales.csv`, run
`queries/setup/01_build_sales.sql`, then `queries/scheduled/refresh_monthly_summary.sql`.



---

# AnalyticsTable-Showcase (PL)

Pięciominutowa prezentacja AnalyticsTable dla zarządu. Firma fikcyjna (Aurora Electronics), silnik prawdziwy:
każda liczba pochodzi z bazy DuckDB w tym folderze.

1. **Sales** — 10 000 wierszy z DuckDB przypiętych do arkusza; obok tabela przestawna, trzy wykresy i roadmapa.
2. **Accounts** — zapytanie zagregowane z paskami danych i skalą kolorów; dane osobowe zamaskowane;
   zapytanie sterowane parametrami.
3. **Report** — wynik pipeline'u (SQL → formatowanie → PDF → Excel), heatmapa, harmonogram i parametry.
4. **Quality** — 20 wierszy z ukrytymi błędami do samodzielnego poprawienia (Transform → Anomalies / Outliers); obok wzorcowe rozwiązanie z krótkim komentarzem.
5. **Roadmap** — plan projektu w 5 etapach jako tabela; oś czasu (Reports → Timeline) rysowana z tej tabeli; pod nią dwa wykresy kaskadowe (waterfall) z zapytań DuckDB: most przychodu 2025 → 2026 według regionów i droga od przychodu do marży brutto. Niżej AI na tych samych liczbach: komórki `=AI_PROMPT(…)` komentujące most, każdy region i marżę (**Functions → Calc Sheet**), komórka, w którą krok 7 pipeline'u wpisuje podsumowanie AI, oraz cztery pytania do **Ask Greg** z oczekiwaną odpowiedzią. Wymaga skonfigurowanego modelu (**Ask Greg → Providers**); bez niego komórki pokazują `#AI_ERR`, a krok pipeline'u tylko ostrzega. Dane kontaktowe trafiają do modelu wyłącznie jako zamaskowane pseudonimy.
6. **Knowledge** — baza wiedzy: dwa PDF-y z polityką handlową w folderze `POLICIES\` (polityka 2026 i zastąpione przez nią memo 2025) oraz dwie macierze akceptacji na arkuszu (z polityki i nieaktualna kopia działu Partner). Arkusz prowadzi przez pięć kroków budowy bazy (model embeddingów w **Ask Greg → Providers**, potem Knowledge → New → Documents → Range), pokazuje wyszukiwania (keyword, hybrid, similarity, *as of*), sprzeczności, które baza musi znaleźć — trzy dokładne między macierzami, bez AI — oraz pięć pytań do **Ask Greg**, które łączą regułę z polityki z 10 000 zamówień; oczekiwane odpowiedzi wyliczone z danych. Baza nie jest dołączona, bo jest przypięta do modelu, którym ją zbudowano.
7. **Executive** — dashboard (**Dashboard → Switch**).
8. **Forecast** — dashboard z prognozą sprzedaży liczoną na bieżąco z tej samej tabeli: przychód miesięczny z przedziałami 80 % / 95 % i scenariuszami *Plan (+5 %)* / *Downside (−8 %)*, prognoza dla każdego regionu, jednostki według kanału i średnia marża; niżej trzy **histogramy** (wartość zamówienia, marża, wartość zamówienia według kanału). Parametr `${forecastMonths}` (domyślnie 6) ustala horyzont prognozy przychodu.
9. **Sales Explorer** — dashboard na **modelu semantycznym** z folderu `SEMANTIC\` (Settings → Semantic objects → *This project*): miary Revenue, Gross margin, Orders, Units sold, Active accounts, Cost of goods, miary wyliczane Gross margin % i Average order value oraz filtr *Year 2026*. Każdy KPI, wykres i tabela przestawna czyta te definicje (źródło: **Governed metric**), a nie tabelę. Trzy pomarańczowe pola **How it works** są do uzupełnienia — kliknij dwukrotnie i wpisz opis w polu *Text*.

Najważniejsze kliknięcie: **Export → PDF report → Executive Sales Pack**.
