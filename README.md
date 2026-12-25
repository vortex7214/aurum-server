# Aurum Editor server

Single-file backend for the Aurum Editor Android app.

- Health check: `/api/health`
- Owner / admin panel: `/admin`
- Data: SQLite in `DATA_DIR` (default `/data`). The first account that signs up becomes owner (unlimited credits and admin panel access).

## Durable data on the free plan

Render's free web service has an ephemeral filesystem: local files are lost on every deploy, restart and spin-down. To keep accounts, credits, presets and sessions, set `DATABASE_URL` to a Postgres URL. The server then stores a base64 snapshot of the SQLite file in an `aurum_snapshot` table after every change and restores it at boot:

- Neon hosts (`*.neon.tech`) use the HTTP `/sql` endpoint (no driver needed).
- Other Postgres hosts (for example Render Postgres) use the `pg` driver over TCP (installed in the Dockerfile).
- Without `DATABASE_URL`, the server works normally but data is lost on restart/spin-down.

The free Render Postgres created for this project expires 30 days after creation (Render policy). Before that date, move `DATABASE_URL` to a permanent Postgres (for example Neon) or switch the web service to a paid plan with a persistent disk and remove `DATABASE_URL`.

## Environment variables

`PORT`, `DATA_DIR`, `AURUM_PUBLIC_URL`, optional `OWNER_EMAIL`, `OWNER_PASSWORD`, `OWNER_NAME`, `WELCOME_CREDITS`, `DATABASE_URL`, `AURUM_SNAPSHOT_ID`, `AURUM_SNAPSHOT_URL`, `AURUM_RENDER_WORKER_URL`, `AURUM_RENDER_WORKER_TOKEN`, `AURUM_AI_URL`, `AURUM_AI_KEY`, `AURUM_AI_MODEL`.
