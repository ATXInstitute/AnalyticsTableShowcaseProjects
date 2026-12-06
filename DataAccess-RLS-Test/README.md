# DataAccess-RLS-Test

Row- and column-level security (Settings → **Data access**) on two DuckDB tables, a chain of views, a view in another schema, two macros and a sheet — with nine personas you can preview, and a verifier that proves what each one sees against the real backend.

- Administrator guide: `docs/DATA_ACCESS_POLICIES.md`
- In-app manual: Help → Manual → **Security** → "Row- and column-level security"

## Open it

0. `project.duckdb` is not in git (`*.duckdb` is ignored repository-wide). If it is missing, build it first — see **Regenerate** below.
1. Open the folder in ATX AnalyticsTable (File → Open, choose this folder).
2. Trust the project when the strip asks (it re-runs a pinned query on open).
3. **Settings → Data access**. You are the desktop user, which the policy names as an owner: full access to everything, and the policy editor.
4. **Preview as** → pick a persona → **Start preview**. The project reopens as that persona sees it, with a strip under the ribbon. **Stop preview** returns to you.

## The personas

| Persona | trades rows | notional | regions | employees rows | salary total visible | Salaries sheet |
| --- | ---: | ---: | --- | ---: | ---: | --- |
| `owner` — Data owner (sees everything) | 48 | 1,176,000 | AMER, APAC, EMEA | 12 | 919,000 | all rows, all columns |
| `emea-sales` — EMEA sales | 16 | 408,000 | EMEA | 0 | 0 | blank below the header |
| `anna` — Anna — EMEA sales, also covers APAC | 32 | 784,000 | APAC, EMEA | 0 | 0 | blank below the header |
| `bob` — Bob — sales, no region assigned yet | 0 | 0 | — | 0 | 0 | blank below the header |
| `risk` — Risk (all trades, counterparties pseudonymised) | 48 | 1,176,000 | AMER, APAC, EMEA | 0 | 0 | blank below the header |
| `auditor` — Internal audit (masked traders, no commission or contacts) | 48 | 1,176,000 | AMER, APAC, EMEA | 0 | 0 | blank below the header |
| `hr` — HR (all staff, all columns) | 0 | 0 | — | 12 | 919,000 | all rows, all columns |
| `ops-manager` — Ops manager (Ops salaries; everyone else without pay) | 0 | 0 | — | 12 | 183,000 | all names; Salary and Email only for Ops (e-mail masked) |
| `outsider` — Outsider (no grant at all) | 0 | 0 | — | 0 | 0 | blank below the header |

Column treatments on `trades`:

- **sales** (`emea-sales`, `anna`, `bob`): `commission` empty, `trader` a salted SHA-256 pseudonym (16 hex characters — equal traders stay equal), `counterparty_email` masked to `****` plus its last 4 characters.
- **risk**: every row; `counterparty_email` pseudonymised, everything else in full.
- **auditor**: every row; `trader` masked to `****` + last 2; `commission` and `counterparty_email` are **not there** (a query naming them fails).
- **outsider**: no rule names them — every secured table and sheet is empty for them, with the table's own columns.

On `employees` the two manager rules **compose cell by cell**: `ops-manager` sees every employee (the directory rule), but `salary` only on Ops rows (the own-department rule). `national_id` is hidden from managers everywhere.

## What to try (as `emea-sales`)

- `queries/01-try-as-each-persona/*` — every one returns only what the persona may see, including `SUMMARIZE trades`, `v_big_trades_emea_first` (a view over a view over the table) and `reporting.v_desk_book` (a view in another schema with a column alias list).
- `queries/02-bypass-attempts/*` — every one is **refused** with a sentence that says why.
- **Totals** sheet — its formulas read the secured Salaries sheet. Its cached results (the owner's) are dropped for a restricted persona and the app recalculates them over what that persona may see.
- **Pinned trades** — a static pin over `trades`; for a restricted persona the cached copy is blanked and re-read through the policy.
- **All trades (query)** — a query tab whose cached rows are dropped for a restricted persona; press Run to read through the policy.
- Try to **save** while previewing: refused (a preview is someone else's view).
- Settings → Data access → **Show what runs**: paste a query and see the SQL the server executes for the persona.

## Verify (no app needed)

    cd apps/bff
    node --import tsx ../../testProjects/DataAccess-RLS-Test/tools/verify.mjs

It copies the project to a temporary folder, then, through the backend's own `executeQuery` and project-load filter, checks every persona's rows, sums, columns, treatments and sheet cells against `tools/data.mjs`, and runs the whole bypass catalogue. It must end with `0 failed`.

The control run proves the checks bite: `RLS_CONTROL=1` opens the sales rule to every row in the temporary copy, and the same verifier must then report failures (30 at the time of writing).

    $env:RLS_CONTROL = "1"; node --import tsx ../../testProjects/DataAccess-RLS-Test/tools/verify.mjs   # PowerShell

## Regenerate

    cd apps/bff
    node ../../testProjects/DataAccess-RLS-Test/tools/generate.mjs

Close the project in the app first (Windows locks `project.duckdb`). Everything — the database, the project file, the policy, the query files and this README — is rebuilt from `tools/data.mjs`.

## The test salt

`hashSalt` in this project is a public test value so the pseudonyms can be checked. **Never copy it into a real policy** — a salt everyone knows protects nothing.
