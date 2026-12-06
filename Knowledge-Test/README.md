# Knowledge-Test

Knowledge bases (the **Knowledge** tab) end to end: sheet ranges with a key and a business date, a database table, a saved query and a folder of real documents — PDF, Word, e-mail, Markdown and a "scan" with no text — built so that a run shows provenance, every search mode, an exact contradiction, a false alarm that must **not** appear, duplicates, possible contradictions between documents, Keep newer with the as-of view, Ask Greg citing a document, and a refresh that re-embeds one row.

- Administrator guide: `docs/KNOWLEDGE_BASES.md`
- In-app manual: Help → Manual → **Knowledge**
- Built: 2026-11-09. No knowledge base is shipped — creating one is step 1.

## What is in the folder

| Path | What |
| --- | --- |
| `Knowledge-Test.atx` | The project: sheets **Overview** (every knowledge-base capability: where it is, how to try it here, what tests it), **Read me** (the steps), **Limits** (October in C1R2:C4R6, November in C1R9:C4R12), **Pins** (the saved query pinned as a static block) and **Expected** |
| `project.duckdb` | Generated, not in git. `desk_policy` — 5 rules keyed by `policy_id`, dated by `effective_date` |
| `queries/stop-loss-policies.sql` | A saved query that returns two rows of `desk_policy` again (the duplicates) |
| `Policies/escalation-2025.pdf` | 2 pages, own date 2025-03-01: escalate a limit breach **within one hour**; CBBT as the BVAL fallback |
| `Policies/escalation-2026.docx` | Word, own date 2026-10-15, three headings: escalate **within four hours** — replaces the 2025 policy |
| `Policies/market-data/price-sources.md` | Markdown, three sections; contains the ISIN DE0001102580; no own date (the file date is used) |
| `Policies/market-data/bval-fallback-change.eml` | E-mail of 2026-10-20: the previous day's BVAL replaces the CBBT fallback; one attachment, listed, not read |
| `Policies/archive/scan-2024.pdf` | A page with no text layer — reported, because the app does no OCR |
| `tools/data.mjs` | Every row, document, evaluation question, expected outcome and the Overview's capability list |
| `tools/generate.mjs` | Builds the database, the project file, the saved query and the documents |
| `tools/add-overview.mjs` | Puts the Overview, Read me and Expected sheets into an existing project file, keeping your changes and knowledge bases |
| `tools/verify.mjs` | The comprehensive test: offline without a model, or `--live` against your embedding model |
| `tools/ui-test.mjs` | The UI test: every button and control of the Knowledge feature in the running app |

The documents carry their **own dates** (PDF Info, Word core properties, the e-mail's Date header). A copy or a git checkout resets a file's modified time; the app uses the document's date first, so *Keep newer* picks the 2026 policy however the folder got onto the disk.

## Open it

0. `project.duckdb` is not in git. If it is missing, run **Regenerate** below.
1. File → Open → this folder. Trust the project when the strip asks.
2. Configure an embedding model if you have none: Ask Greg → Providers, a profile with the **embedding** role (OpenAI, Azure OpenAI, Gemini, or a local Ollama / vLLM server).
3. Start with the **Overview** sheet (the project opens on it), then follow **Read me**; the **Expected** sheet says what each step must show.

Add each Limits block as its own source (C1R2:C4R6 and C1R9:C4R12). A source over the whole sheet (C1R1:C4R12) turns the title rows and the second header into pieces, has no header row to take column names from, and cannot be keyed by Desk — the Rates contradiction is then not found.

## What a run must show

| Step | Expected |
| --- | --- |
| Add the five sources | 4 + 3 + 5 + 2 + 9 = **23 pieces**; the folder preview says *4 document(s), 9 page(s) or section(s)* and reports `scan-2024.pdf` (no text layer) and the e-mail's attachment |
| Search `DE0001102580`, Keyword | `price-sources.md — Government bonds` first |
| Search "who must a limit breach be escalated to and how fast" | the escalation documents first |
| Find conflicts | **one contradiction**: Rates 50 vs 40. **FX and Credit are not listed** (same key, same value — only the date differs). **2 duplicates**: P-01 and P-02. Possible contradictions: escalation 2025 PDF (one hour) vs 2026 Word (four hours), the 2026 one marked newer; and, model permitting, the CBBT fallback vs the e-mail |
| Keep newer on Rates | only 40 answers; As of 2026-10-15 shows 50 |
| Ask Greg, base ticked | four hours, citing `escalation-2026.docx` |
| FX 35 in November, refresh that source | 1 superseded, 1 added, 2 unchanged (not re-embedded); a new contradiction FX 30 vs 35 |

Possible contradictions depend on the embedding model. If one is missing, lower **Settings → Possible contradiction threshold** (default 0.90) — the exact contradiction and the duplicates do not depend on the model.

## The comprehensive test

    cd apps/bff
    node --import tsx ../../testProjects/Knowledge-Test/tools/verify.mjs            # offline: 67 checks, must end "0 failed"
    node --import tsx ../../testProjects/Knowledge-Test/tools/verify.mjs --live     # your default embedding model
    node --import tsx ../../testProjects/Knowledge-Test/tools/verify.mjs --control  # must FAIL (exit 0 means it did)

Every check is labelled with its row on the **Overview** sheet (A1 … L3), and the run fails if a row marked *auto* has no check. It works on a temporary copy of the project and drives the backend's own store, document readers, access rules, catalog, Ask Greg tools and proposal validators:

| Section | What it checks |
| --- | --- |
| A Bases | project and shared bases, `.gitignore`, duplicate names, rename/tags/grants, export and import, re-embed into a copy, delete by name |
| B Sources | sheet range (with provenance), pinned query, saved query, table, read-only SQL, documents folder, upload, pipeline step |
| C Mapping | Keep only, row template, the four chunking modes, preview stores nothing |
| D Documents | 4 documents / 9 sections, each document's own date, the scan (no OCR), the e-mail attachment |
| E Search | keyword, hybrid, similarity, diverse, exact, filters, as-of |
| F Conflicts | the one exact contradiction, the absent false alarm, duplicates, possible contradiction 2025 PDF vs 2026 Word, numbers named, Not a conflict remembered, Keep newer, Resolve all by newest date |
| G Freshness | Current / Changed, a one-row refresh, a retired row, Refresh queries |
| H Lifecycle | outdated with reason, soft delete and restore, purge retention, four-eyes setting |
| I Governance | classification ceiling, personal-data column kept out of the text, access levels, catalog lineage, activity log, AI judge off |
| J Ask Greg | tools offered only with a base, cited answer with document and date, the two proposals, outdated only in an as-of question |
| K Maintenance | integrity, rebuild index, compact, evaluation (6 questions, hit rate at 3) |
| L The model | `--live` only: ranking, similarity of the document pairs against unrelated pairs, a recommended possible-contradiction threshold, and conflicts found at it |

**Offline** uses a deterministic hash embedder and a throwaway profile: no model, no key, the same result on every machine.

**`--live`** uses your installation's own default embedding profile (Ask Greg → Providers, e.g. text-embedding-3-small, its key from the vault) and sends the project's text to it — about 60 short pieces, a fraction of a cent. The audit trail and every knowledge base stay in temporary folders; your own bases are not touched. It prints the model's similarities and recommends a **Possible contradiction** threshold for it; set that in your base's Settings. Re-embed (A7) is skipped because it needs a second model.

Measured with a local 300-dimension model as a stand-in: escalation pair 0.988, fallback pair 0.923, unrelated pairs 0.78–0.89 → recommended 0.94. A stronger model such as text-embedding-3-small usually scores everything lower, so its recommendation is typically below the default 0.90.

**`--control`** adds the monthly limits without a key column: the exact contradiction cannot be found and the checks must fail.

## The UI test — every button and control

`tools/ui-test.mjs` drives the real app in a browser (Playwright) on a fresh copy of this project and checks every control of the Knowledge feature, on screen and in the backend's own state:

| Area | Controls |
| --- | --- |
| Ribbon | all 31 buttons: disabled without a base, each one's action or the view it opens (Refresh, Refresh queries, Re-embed, Rebuild index, Compact, Check, Search, Browse, Ask Greg, Find conflicts, Review, Stale, Access, Activity, Evaluate, Manual, Export, Import, Delete, Copy, Properties and the eight Add buttons) |
| Workspace | open/close, base list (click, Enter), reload, "Use in Ask Greg", the seven view tabs, empty state |
| New | every field: name, description, both scopes, model, distance, chunking, classification, retention, Ask Greg, Restricted; duplicate name refused |
| Add content | Range, Selection (header-row default), Saved query, Pinned query (the **Pins** sheet), Table, SQL (a write refused), Documents (Browse, Include subfolders, scan and attachment reported), Upload (and re-upload); key, date, Keep only, template, label, refresh, chunking, tags, Update preview, Cancel |
| Overview, Sources | cards, Check; Check all, Changed after a cell edit, Only stale, refresh one, refresh policy, Refresh all, mark outdated, delete (Cancel and confirm) |
| Search | the five methods, Enter, Results, Compare with, Min. similarity, business dates from/to, Include outdated |
| Conflicts | Find conflicts, Review count, Show and Kind filters, Keep newer, Keep B, Not a conflict (not reported again), Keep both, Delete both (Cancel and confirm), Resolve all by newest date + Keep newer in N, the AI judge |
| Chunks | text and status filters, dates, row / page / Select all matching / Deselect all, reason, Mark outdated, Restore, Delete with confirmation, paging |
| Activity, Settings | filter, Download CSV; every setting saved and read back, number fields cleared and retyped, an invalid grant refused, Purge deleted now |
| Evaluate, Copy, Export, Import, Delete | plain and scored questions; copy with a new name; .atxkb download; import as shared; delete only after typing the name |
| Ask Greg, pipeline, scheduler | the knowledge picker; a question answered from the base; the "Add to knowledge base" step (dialog, two runs, one source); a knowledge-base schedule (Only due, Run now) |

    # the app running (BFF + web), a fresh copy of this folder, Playwright installed
    AT_URL=http://localhost:5173/ KT_PROJECT=<fresh copy> node tools/ui-test.mjs

It uses the installation's default embedding profile, and for Ask Greg and the AI judge its default chat profile (ASK_GREG=0 skips those two checks). It writes `coverage.md` — one row per check: id, area, control, result, detail — and a screenshot of every failure to `OUT` (default: a temporary folder). It changes only the copy it is given.

## Regenerate

Close the project in the app first (Windows locks `project.duckdb`).

    cd apps/bff
    node --import tsx ../../testProjects/Knowledge-Test/tools/generate.mjs

It rewrites the database, the project file (all four sheets), `GRID/`, the saved query and every file under `Policies/`, and creates `.gitignore` if it is missing. A knowledge base you created (`KNOWLEDGE/`) is left alone; delete it in the app to start over.
