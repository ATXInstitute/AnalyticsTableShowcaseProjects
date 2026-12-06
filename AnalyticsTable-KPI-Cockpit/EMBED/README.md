# The KPI card on a governed (URN) dashboard

`kpi-cockpit.dashboard.json` is a semantic-layer dashboard built on the model in `SEMANTIC\`
(Settings → Semantic objects → This project): a date filter, a region filter, three KPI cards
(month to date vs the previous period, last full quarter vs a year earlier, year to date vs a
3,000,000 target as a bullet bar) and a chart.

URN dashboards live in the installation's dashboard store, not in a project, so this file is
imported once through the REST API — an administrator or a developer does it:

    POST /api/dashboards   { "dashboard": <contents of kpi-cockpit.dashboard.json> }

The same dashboard then opens in the app's dashboard view and can be embedded in another web
application (POST /api/embed/token). The cards measure their periods back from 2026-11-30, like
the Revenue and Orders cards on the KPI Cockpit dashboard of this project, and show the same numbers.
