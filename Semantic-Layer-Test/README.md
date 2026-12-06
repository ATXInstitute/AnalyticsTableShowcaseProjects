# Semantic-Layer-Test

The governed semantic layer, end to end: definitions in **two scopes** (a shared catalog and this project's `SEMANTIC/` folder), **hierarchy levels**, every **measure type**, **calculated members** across joined datasets, a **to-many join**, **filters and parameters**, **validation** that reports every problem at once, **search** by synonym, **certification** that lapses on a definition edit (and not on a re-save), **history**, **provenance** on every result, a **data-access policy** that changes a metric per persona, a **URN dashboard**, and **Ask Greg** badges. Also included: a verifier that checks every number against an independent computation, and a control run that must fail.

- Contract: the semantic-layer enhancement of 2026-10-31 (`apps/bff/src/semantic/`, `packages/dashboard/src/planQuery.ts`).
- Older, narrower project: `testProjects/Semantic-Tab-Test` (the Settings panel before scopes).

## What is in the folder

| Path | What |
| --- | --- |
| `Semantic-Layer-Test.atx` | The project: sheets **Read me**, **Model** (every object), **Expected** (every query and its rows), **Ask Greg** (prompts and badges), **Governed pipeline** (the pipeline's output). Project parameters `channelA = web`, `channelB = store`, and the pipeline **"Governed revenue by region"** with one **Governed metrics** (`semanticQuery`) step |
| `project.duckdb` | Generated, not in git (`*.duckdb` is ignored repository-wide). `orders` (120, 2025–2026), `customers` (20), `geo` (region → country → city), `products` (category → subcategory → product), `shipments` (126; some orders ship twice) |
| `SEMANTIC/<kind>/<id>.json` | The 8 **project-scope** objects. Each one rests on shared objects |
| `bundles/shared-bundle.json` | The 40 **shared** objects. Import with scope **Shared** |
| `bundles/broken-bundle.json` | 7 trap objects: two cycles, a dangling reference, an unknown level |
| `bundles/dashboard.json` | A URN dashboard (posted by the live verifier) |
| `SECURITY/data-access.json` | Personas `owner`, `web-team` (web orders only), `outsider` |
| `queries/01-by-hand/` | Hand-written SQL to compare with the governed answers in the SQL tab |
| `interop/dbt/semantic_models.yml`, `interop/osi/shop.ossie.yaml` | The same shop as **dbt MetricFlow** and **Apache Ossie (OSI)** describe it — for Settings → Semantic objects → **Import dbt / OSI…** |
| `tools/` | `data.mjs` (rows), `model.mjs` (objects), `expect.mjs` (expected numbers, computed in plain JS), `interop.mjs` (the dbt / OSI models and their expected numbers), `generate.mjs`, `verify.mjs`, `ask-greg.mjs`, `lib.mjs` |

The bundles are in `bundles/` rather than `semantic/` on purpose. On Windows `semantic/` and `SEMANTIC/` are the same folder, so the bundles would land among the project's own definitions.

### The model

- **Datasets**: `orders`, `customers`, `geo`, `products`, `shipments` on the project DuckDB (`__local_duckdb__`). `completed_orders` is a **SQL view over another dataset**: `SELECT * FROM {{orders}} WHERE status = 'completed'`.
- **Joins**: orders → customers → geo, orders → products (many-to-one, left), and orders → shipments, which is **one-to-many** (fan-out).
- **Dimensions**: `geography` has levels Region / Country / City. `product` has levels Category / Subcategory / Product, and the Product level is labelled "Product name". `order_date` has levels Year / Quarter / Month. Also `channel` (one NULL), `status`, `customer_name` (one name contains a quote **and** a backslash: `O'Brien \ Sons`), `segment` (NULLs) and `carrier`.
- **Measures**, one per agg type: sum (`revenue`, `units`), count (`order_count`, `shipment_count`), count_distinct (`active_customers`, `customer_count` on customers), avg, min, max, and custom (`returned_revenue` = `SUM(amount) FILTER (WHERE status = 'returned')`).
- **Calculated members**: `return_rate` (shared); `revenue_per_customer` = revenue (orders) / customer_count (customers), so it spans **two joined datasets**; `revenue_per_customer_k` is a calc over a calc; also `revenue_per_unit` and `net_revenue` (project).
- **Parameters**: number `min_amount`, list `channels` (with allowed values), date `since`, boolean `include_returns`, and a project string parameter `focus_segment`.
- **Filters**: `completed_only`, `big_orders`, `in_channels`, `since_date` and `returns_toggle` use parameters. `emea_only` is bound to **geo**, a joined dataset. `focus_segment_only` is a project filter.
- **Synonyms / business definitions / owner**: Revenue has the synonyms "turnover" and "sales", a business definition and an owner. Customer count has the synonym "clients", Average order value has "AOV", and so on.

## Open it

0. If `project.duckdb` is missing, run **Regenerate** (below) first.
1. File → Open → this folder.
2. Start on the **Read me** sheet. It walks the steps below, and the **Expected** sheet has every number.

## Manual test

| # | Do | Expect |
| --- | --- | --- |
| 1 | Settings → **Semantic objects** → **Validate all** (shared catalog empty) | Dangling references: the 8 project objects point at shared URNs that are not there yet |
| 2 | **Import JSON…** → `bundles/shared-bundle.json`, scope **Shared** | 40 written. The list has a Scope column: 40 Shared + 8 This project |
| 3 | Validate all | No issues |
| 4 | Import `bundles/broken-bundle.json` (Shared), then Validate all | **Four** issues at once: cycle trap_a ↔ trap_b, cycle trap_x → trap_y → trap_z, dangling `dataset:trap_missing`, unknown level `geography/Planet`. Delete the 7 `trap_*` objects (deleting trap_a asks for force: it has dependents) |
| 5 | Open **Revenue** | Scope Shared, synonyms "turnover, sales", a business definition, an owner, certification **None** |
| 6 | **Try a query**: Revenue × Geography / Region | AMER 46,230 · APAC 58,540 · EMEA 73,880, plus the SQL (orders → customers → geo) and provenance |
| 7 | Try: Revenue + Shipment count × Carrier | DHL 65,610 · UPS 71,460 · FedEx 8,130 · (none) 55,200, **and a note** that the to-many join over-counts revenue. The sum (200,400) is more than total revenue (178,650), which is the point |
| 8 | Try: Revenue per customer × Geography / Region | EMEA 9,235 · AMER 9,246 · APAC 9,756.67 |
| 9 | Try: Revenue, where Customer name = `O'Brien \ Sons` | 9,950 (6 orders). The quote and the backslash stay inside the literal |
| 10 | Request certification on **Revenue** and **Orders**, then certify both (governance) | Chip **Certified**. Try a query on Revenue: provenance shows both certified, with who and when |
| 11 | Save Revenue again with nothing changed | Still **Certified**: a re-save is bookkeeping, not a definition change. History unchanged |
| 12 | Edit Revenue's business definition, save | **Lapsed**. History shows a new version. Put the text back: **Certified** again |
| 13 | Try to save **Discount total** (a project measure) with scope Shared | Refused: the URN exists in the project catalog (409 `semantic_urn_taken`) |
| 14 | Create a shared calc `{{urn:analytics:measure:discount_total}} * 2` | Refused: a shared object cannot reference project objects (`semantic_scope_direction`) |
| 15 | Settings → Data access → **Preview as web-team**, Try: Revenue | 66,010 (39 web orders) instead of 178,650. As `outsider`: empty |
| 16 | Search "turnover", "clients", "AOV", "revenue per client" | Revenue, Customer count, Average order value, Revenue per customer ranked first |
| 17 | Transform → Pipelines → **Governed revenue by region** → open the step | The **Governed metrics** editor: Revenue and Order count by Geography / Region, condition `channel in ${channelA}, ${channelB}`, sorted by revenue desc. **Preview** shows the rows, the provenance badges and the SQL |
| 18 | **Run** the pipeline | The **Governed pipeline** sheet: EMEA 58,273 (33 orders) · APAC 37,994 (24) · AMER 29,992 (22), with a header row. The run log names `Revenue [… #hash]` and `Order count [… #hash]` |
| 19 | Change the parameter `channelB` to `phone` and run again | The numbers change: the step resolves `${…}` before the request leaves |
| 20 | Edit the step: dimension Geography / **City**, limit **3**, run | The step **fails**: "more than 3 rows". Untick **Fail when the result is cut at the row limit** and it passes with 3 rows |
| 21 | Tick **Run only on certified definitions** and run before certifying Geography | The step fails and names the uncertified objects, e.g. `Geography (none)` |
| 22 | As **web-team** (preview), run the pipeline | Only web orders count: the step goes through the same data-access policy as every other reader |
| 23 | Settings → Semantic objects → **Import dbt / OSI…** → choose `interop/dbt/semantic_models.yml`, *This project's database*, id prefix `dbt`, into **This project** → **Preview** | dbt MetricFlow (dbt-yaml): 3 datasets, 6 dimensions, 2 joins, revenue / order_count / completed_revenue measures, `orders` and `aov` calculated members to create. `cumulative_revenue` and `revenue_mom` become time-window calculated members. **Left out (2)**: checkout_conversion — conversion metrics have no native form; revenue_start_of_month — offset_to_grain has no native form |
| 24 | **Import**, then Try a query: `dbt_revenue` by `dbt_region` | The same three regional totals as Revenue × Geography / Region (Expected sheet) |
| 25 | Import `interop/osi/shop.ossie.yaml` with prefix `osi` | OSI (0.2.0.dev0); `tableau_only` is left out: no expression in a dialect this engine can run. `osi_total_revenue` keeps the synonym "turnover" |
| 26 | Import the dbt file again with **no** prefix into **Shared** | Refused (409): the URNs already exist in the project catalog — use an id prefix |
| 27 | Ask Greg: "Chart revenue by region from the governed metric" | A chart card on `{kind:"metric"}`: its dimension reads **Geography / Region**; the card notes the definitions it rests on and whether each is certified |
| 28 | Ask Greg: "Every morning put certified revenue by region into the Governed pipeline sheet" | A pipeline card with a **Governed metrics** step; "Fail when the result is cut" is on and cannot be switched off by the agent |
| 29 | Ask Greg: "Make a data story of monthly revenue for the board" | A data-story card checked from templates (no model called): the facts it will be written from, graded on the predicted mentions. Place → Dashboard → Data story |

### Ask Greg

| Prompt | Expected tool use | Badge | Number |
| --- | --- | --- | --- |
| What is our total turnover? | search_metrics → query_metrics(revenue) | **Certified** (after step 10) | 178,650 |
| Revenue by region? | query_metrics(revenue, geography/Region) | **Governed** (Geography is not certified) | EMEA 73,880 |
| Sum the amount column of orders with SQL | run_sql | **Unverified** | 178,650 |
| Ask Greg → Governance → Data policy → **Governed metrics: Require**, then the same | run_sql **refused**: certified dataset "Orders", use query_metrics | — | — |
| As `web-team` (preview): total revenue | query_metrics | Certified | 66,010 |

A live model may phrase things differently. `tools/ask-greg.mjs` checks the badge logic with a scripted model, so it needs no endpoint.

## Verify (no app needed)

All commands run from `apps/bff`, so `@duckdb/node-api` and the workspace packages resolve.

**Offline** (built packages + the backend's modules in-process, on a copy of the project and a throwaway profile):

    node --import tsx ../../testProjects/Semantic-Layer-Test/tools/verify.mjs

This plans every query with the built `planQuery` / `planWidget` and runs the SQL on `project.duckdb` through the secured `executeQuery`. It also validates the model and the trap bundle with `ReferenceGraph`, and drives scopes, search, describe, provenance, certification and its lapse in-process. It must end with `0 failed` (190 checks on 2026-11-04). Section 7 also runs the pipeline step's request builder over two cases, one of which must report truncation. Section 8 converts `interop/` with `convertInterop`, saves the result with the prefixes `dbt_` and `osi_`, checks what was left out and why, and runs four governed queries over the imported objects against numbers computed in `tools/interop.mjs`; it then runs Ask Greg's propose validators (a chart and KPI on a metric, a Governed metrics step, a data story) against the REAL planner. The control run also breaks the dbt model's revenue column, so section 8 turns red too. Section 9 (added 2026-11-04, 22 checks) compile-checks Revenue (alone and by every reachable dimension), a measure over a missing column (fails with DuckDB's sentence) and Geography's levels; runs the certification gate (refused for the broken measure, allowed for Revenue); runs one metric test of every type against numbers computed in plain JS from `data.mjs` (Revenue 178,650; EMEA 73,880; 120 orders; newest order date), a refused writing reconciliation SQL and the badge; and checks the personal scope (Ann's measure is invisible to Ben and to governance, answers 2 × revenue for Ann, `not_found` for Ben, and nothing outside her personal scope may reference it). In the control run section 9 turns red too (6 of 22). Section 10 (added 2026-11-04, 14 checks, `tools/planner.mjs`) covers the planner extensions with numbers computed in plain JS from `data.mjs`: revenue / average / shipments by carrier over the to-many join, now **corrected** (each order once per carrier, de-duplicated on `order_id`; the plan says so) and in total; cumulative (all time, 3 months, year to date, distinct customers) and offset members (previous month, % change, 12 months back) by month; a **federated** query — orders in `project.duckdb`, a copy of customers in a second DuckDB file behind a saved connection — by CRM segment, with and without a `where` (both pushdowns shown, `federated: true`); the window refusal; the row cap (`ANALYTICS_SEMANTIC_FEDERATION_MAX_ROWS=3` → `federation_too_large`); and the dbt / OSI export round trip (OSI → import with prefix `rt` gives identical numbers on all 24 months; the dbt export has a cumulative metric, `grain_to_date` and an `offset_window`, which come back as windows). In the control run section 10 turns red too (5 of 14). The `fan-out-to-many` case of section 3 now expects the corrected numbers; section 8 imports dbt's `cumulative_revenue` and `revenue_mom` as window members and leaves out `checkout_conversion` (conversion) and `revenue_start_of_month` (`offset_to_grain`).

**Live** (the HTTP routes of a running BFF on this machine). The verifier imports into that server's **shared** catalog and posts a dashboard, then removes them; `--keep` leaves them. Certifications stay in that server's governance store, so use a throwaway server:

    # bash — a throwaway backend
    T=$(mktemp -d); PORT=18932 ANALYTICS_USER_DATA=$T/profile ANALYTICS_SEMANTIC_DIR=$T/shared \
      ANALYTICS_GOVERNANCE_DIR=$T/gov DUCKDB_PATH=$T/play.duckdb \
      ANALYTICS_API_TOKEN=semantic-layer-test-token-0123456789 npx tsx src/server.ts &
    ANALYTICS_API_TOKEN=semantic-layer-test-token-0123456789 \
      node ../../testProjects/Semantic-Layer-Test/tools/verify.mjs --base http://127.0.0.1:18932

    # PowerShell, against the running desktop app (find its port and .api-token first)
    node ..\..\testProjects\Semantic-Layer-Test\tools\verify.mjs --base http://127.0.0.1:<port> --token-file "$env:APPDATA\AnalyticsTable\.api-token"

The live run covers capabilities, imports into scopes, the cross-scope 409s, scope direction, validate (all four trap issues), search ranking, usable dimensions, every metric query and refusal, and explain. It also checks certification (request → certify, no lapse on a re-save, lapse on an edit, restore), history, provenance, the `x-atx-view-as` personas, and the URN dashboard: a hierarchy level on a chart, plus a geo filter that reaches only widgets reading geo (G5). It must end with `0 failed` (171 checks).

**Ask Greg** (scripted model, in-process):

    node --import tsx ../../testProjects/Semantic-Layer-Test/tools/ask-greg.mjs

It checks: certified metric → **Certified**; uncertified dimension → **Governed**; raw SQL → **Unverified** (also when mixed with a certified metric); `require` mode refuses aggregate SQL over `orders` (incl. GROUP BY, SUMMARIZE, a CTE) and allows row reads and aggregates over uncertified tables; the policy filters Ask Greg's numbers per persona; an edit after sign-off drops the badge to **Governed**. 32 checks.

**Control runs.** Each script accepts `--control` (or `SEMLAYER_CONTROL=1`). This corrupts the copy: Revenue becomes `SUM(amount + 1)` and loses the synonym "turnover", the Country level reads `city`, Revenue per customer divides by Order count, `trap_z` is dropped and the web team also gets the store channel. The run must then **fail**. At the time of writing: offline 55 of 173 red (2026-11-04), live 43 of 171, Ask Greg 10 of 32.

    node --import tsx ../../testProjects/Semantic-Layer-Test/tools/verify.mjs --control

## Regenerate

    cd apps/bff
    node ../../testProjects/Semantic-Layer-Test/tools/generate.mjs

Close the project in the app first (Windows locks `project.duckdb`). The script rebuilds the database, the project file, `GRID/`, `SEMANTIC/`, the bundles, the policy and the queries from `tools/data.mjs` + `tools/model.mjs`. This README is written by hand: if you change the data, update the numbers here from the **Expected** sheet.
