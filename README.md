# Aurum Editor server

Single-file backend for the Aurum Editor Android app.

- Health check: `/api/health`
- Owner / admin panel: `/admin`
- Data: SQLite in `DATA_DIR` (default `/data` on Render, stored on a persistent disk).

The first account that signs up becomes owner (unlimited credits and admin panel access).
Environment variables: `DATA_DIR`, `AURUM_PUBLIC_URL`, optional `OWNER_EMAIL`, `OWNER_PASSWORD`, `OWNER_NAME`, `WELCOME_CREDITS`, `AURUM_RENDER_WORKER_URL`, `AURUM_RENDER_WORKER_TOKEN`, `AURUM_AI_URL`, `AURUM_AI_KEY`, `AURUM_AI_MODEL`.
