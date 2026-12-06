# DataStory-Test

This project tests data stories, AI explanation boxes in PDF reports, and the AI paragraph in alert e-mails, end to end. A **Sales** dashboard drives three things:

- **The data story.** It is read off the dashboard and covers 3 subjects: revenue with region, channel and units as candidate drivers plus a 3-month forecast; units by channel; and a budget table with no date column.
- **A PDF report.** It holds the story, a chart with an AI explanation box, and a SQL table with another box.
- **An insight-watch alert.** It has the AI paragraph switched on.

The data contains a known event: **North's revenue is tripled in the latest complete month**. That one event is a change, an anomaly and the driver of the change. So the figures a story should state are known in advance, and they are written on the **Expected** sheet.

- **Contract:** `docs/DATA_STORY.md`.
- **Built:** 2026-11-03.

## What is in the folder

| Path | What |
| --- | --- |
| `DataStory-Test.atx` | The project. It contains the sheets **Read me** and **Expected**, the dashboard **Sales**, the data story **"Sales — monthly story"**, the report **"Monthly sales story"** and the alert **"Revenue anomaly by region"** (switched off, no mail profile) |
| `project.duckdb` | Generated and not in git. It holds `sales` (792 orders: 33 months × 4 regions × 6) and `budget` (4 rows, no date) |
| `REPORTS_OUT/monthly-sales-story.pdf` | The PDF the verifier writes. Open it and look at it |
| `tools/data.mjs` | The rows, and every expected number computed from them in plain JavaScript |
| `tools/generate.mjs` | Builds the database, the project file and `GRID/` |
| `tools/verify.mjs` | Checks the whole feature with a scripted model and needs no endpoint |

The months are **anchored to the last complete month** before the build date, so the latest period in the data is always the latest complete period the tools look at. **Regenerate at the start of a month.** The amounts do not depend on the date, so the percentages are the same every time; only the month labels move.

## Regenerate

Close the project in the app first, because Windows locks `project.duckdb`.

    cd apps/bff
    node --import tsx ../../testProjects/DataStory-Test/tools/generate.mjs

## Verify (no app, no model endpoint)

    cd apps/bff
    node --import tsx ../../testProjects/DataStory-Test/tools/verify.mjs            # 32 checks, must pass
    node --import tsx ../../testProjects/DataStory-Test/tools/verify.mjs --control  # must FAIL (exit 0 means it did)

The verifier works on a private copy with a throwaway profile. It checks nine areas:

| | Area | What is checked |
| --- | --- | --- |
| A | Facts | The latest month's revenue and its change against the month before and against a year earlier; North's share of the change; the North anomaly; the driver and forecast facts; the level fact for `budget` |
| B | Template story | Every sentence cites one fact and passes the check |
| C | AI story | An honest story is kept whole. An invented figure, a phantom citation (F99) and an uncited sentence are removed (3 dropped, and the story says so) |
| D | Cache | The same facts reach the model once |
| E | Explanation boxes | A box over the report's SQL block passes the check; an invented "31%" is named |
| F | Alert | The watch fires on North. An honest paragraph is used. An invented figure means the condition's sentence is sent instead. Check with AI says "fires" |
| G | PDF | Written to `REPORTS_OUT/`, starts `%PDF-`, and is flagged as AI content |
| H | Languages | The template story in Polish (the change spelled `12,2%`, printed "Źródła", every sentence verified) and in Chinese ("来源") |
| I | Saved connection | The same rows in a second DuckDB file saved as a connection: change, year-on-year, contribution and anomaly facts are word for word those of the project table |

The control run builds the database **without** the spike. The expected numbers still assume the spike, so areas A, C, E, F, H and I turn red (12 checks). A verifier that stays green on wrong data proves nothing.

## Manual test (in the app)

| # | Do | Expect |
| --- | --- | --- |
| 1 | Open the **Sales** dashboard, then **Dashboard → Data story** | The editor opens on "Sales — monthly story" with 3 subjects |
| 2 | **Write the story** with no AI model configured | Badge "Written from templates", a note "No AI model is configured…", and every sentence has `[n]` marks with Sources listed under it |
| 3 | Compare with the **Expected** sheet | The first sentence carries the latest month's revenue and the % change against the month before, exactly as on the sheet |
| 4 | Configure a model (Ask Greg → Providers) and write the story again | Badge "Written by AI". Every figure appears on the Expected sheet. Sources name compare_periods / detect_anomalies / key_drivers / forecast_series |
| 5 | Write it again with nothing changed | Badge "Unchanged — reused". Settings → AI audit shows outcome `cached` |
| 6 | **Markdown (.md)** and **Document (.html)** | Markdown footnotes; numbered sources; the HTML opens in a browser and in Word |
| 7 | Choose a report, then **Add to the PDF report** | The report designer opens with a "Data story (AI)" block |
| 8 | Export → **PDF report** → "Monthly sales story" → Export PDF | The story with Sources; the chart; an **AI explanation box** in a ruled frame with "AI explanation · Revenue by region"; the table and its box. "Written by AI (model)" appears under each AI block |
| 9 | Transform → **Alerts** → "Revenue anomaly by region" → **Check with AI** | "Fires on the current data · a run now would send", plus a short explanation. Nothing is sent |
| 10 | Set a mail profile, switch the rule on, then **Check now** | The message has the headline, then the AI paragraph and "AI-generated (model) …", then the details |
| 11 | Ask Greg → Data policy: user level **schema only**, then write the story | The model is not called. The story is from templates, with a note about the policy |
| 12 | Put the user level back, add `units` to the **blocked columns**, then write the story | The Units subject is refused with a note naming the column; Revenue and Budget still tell their story |
| 13 | Licence without component `ai-narratives` (granular, issued after 2026-11-03) | Write the story → HTTP 402 with a sentence. A report box prints "[AI explanation unavailable: …]" and the rest of the report prints |
