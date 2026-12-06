-- @notebook v1

-- %% [markdown]
-- # Long run — SQL (2 hours)
--
-- One SQL cell that runs on Local DuckDB for **run_minutes** minutes (shipped: 120) and then returns a one-row receipt. It keeps about one core busy and its memory flat. The check below fails unless the deadline was really reached.
--
-- **Limits:** the cell runs in the background lane, whose **Background job timeout** (Settings → Advanced configuration) defaults to 6 hours, so a 2-hour run needs no settings changed. Try **run_minutes = 1** first.
--
-- Last run: planned **{{long_sql.planned_s}} s**, ran **{{long_sql.elapsed_s}} s** (from {{long_sql.started_utc}} to {{long_sql.finished_utc}} UTC).

-- %% [param] name=run_minutes control=number label="Minutes to run"
120

-- %% [sql] name=long_sql connection=__local_duckdb__
WITH RECURSIVE spin(k, iterations, start_ms, now_ms, deadline_ms) USING KEY (k) AS (
  SELECT 1, 0::BIGINT,
         epoch_ms(uuid_extract_timestamp(uuidv7())),
         epoch_ms(uuid_extract_timestamp(uuidv7())),
         epoch_ms(uuid_extract_timestamp(uuidv7())) + CAST(round(${run_minutes} * 60000) AS BIGINT)
  UNION
  SELECT k, iterations + 1, start_ms,
         (SELECT max(epoch_ms(uuid_extract_timestamp(uuidv7()))) FROM range(2048)),
         deadline_ms
  FROM spin
  WHERE now_ms < deadline_ms
)
SELECT CAST(${run_minutes} * 60 AS DOUBLE)                 AS planned_s,
       strftime(make_timestamp(start_ms * 1000), '%Y-%m-%d %H:%M:%S') AS started_utc,
       strftime(make_timestamp(now_ms * 1000), '%Y-%m-%d %H:%M:%S')   AS finished_utc,
       round((now_ms - start_ms) / 1000.0, 1)               AS elapsed_s,
       iterations,
       CASE WHEN now_ms >= deadline_ms THEN 1 ELSE 0 END    AS reached_deadline
FROM spin

-- %% [check] source=long_sql
-- rows = 1
-- min(reached_deadline) >= 1
-- min(elapsed_s) >= 1

-- %% [markdown]
-- ## What to watch (LongRun sheet, scenarios L1, L4, L5, L7–L11)
--
-- - The window stays responsive: switch sheets, open another notebook, scroll.
-- - Query Monitor lists the query in the **background** lane for the whole run; **Stop** there or here ends it within seconds.
-- - Closing the notebook **window** stops the run. A notebook **tab** keeps running while you look at a sheet.
