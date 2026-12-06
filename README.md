# ATX AnalyticsTable — Showcase projects

Ready-to-open sample projects for **ATX AnalyticsTable**, each built to show one area of the product
on realistic, fictional data. Every number comes from the DuckDB database (`project.duckdb`) inside the
project folder, so what you see is the real engine at work.

## How to open a project

1. Install ATX AnalyticsTable (https://atxinstitute.com).
2. Clone or download this repository.
3. In the app: **File → Open Project**, then choose one of the folders below.

No project names a drive. Paths are built on `${projectDir}` (the folder the project was opened from),
so each folder works wherever you put it.

## The projects

| Folder | What it shows | Start with |
|---|---|---|
| [AnalyticsTable-Showcase](AnalyticsTable-Showcase/) | The five-minute tour for a management audience: pinned SQL on the grid, pivots, charts, PDF board pack, pipelines, PII masking, data quality, AI cells, knowledge base, forecast and semantic dashboards | The **Sales** sheet |
| [AnalyticsTable-KPI-Cockpit](AnalyticsTable-KPI-Cockpit/) | KPI cards and interactive dashboards for a fictional outdoor retailer (18,309 order lines) | **Dashboard → Switch → KPI Cockpit** |
| [Notebook-Showcase](Notebook-Showcase/) | The SQL notebook and Python scripts, a notebook-driven dashboard and long-running notebooks | Notebook "01 Notebook tour" |
| [Knowledge-Test](Knowledge-Test/) | Knowledge bases: sheet ranges, tables, saved queries and documents (PDF, Word, e-mail, Markdown, scans), search modes, contradictions, as-of views, Ask Greg citations | The **Overview** sheet |
| [Semantic-Layer-Test](Semantic-Layer-Test/) | The governed semantic layer: measures, hierarchies, calculated members, joins, certification, provenance, a URN dashboard | Settings → Semantic objects |
| [DataAccess-RLS-Test](DataAccess-RLS-Test/) | Row- and column-level security with nine personas you can preview | Settings → Data access |
| [DataStory-Test](DataStory-Test/) | Data stories, AI explanation boxes in PDF reports, AI paragraphs in alert e-mails | The **Sales** dashboard |
| [Customer-Demo](Customer-Demo/) | A customer presentation: a supplier's messy spreadsheet becomes a masked extract and a board-ready PDF, then runs on a schedule | The **Welcome** sheet |

Each folder has its own README with a sheet-by-sheet guide.

## What you need for the AI features

Ask Greg, `AI_PROMPT` cells, AI pipeline steps, data stories and knowledge bases need a chat model and,
for knowledge bases, an embedding model (**Ask Greg → Providers**). Everything else works without one.
No knowledge base is shipped: a base is tied to the embedding model it was built with, so you build your
own in a few steps (each project's README says how).

## Data

All companies, people, e-mail addresses (`*.example`) and figures are fictional.
