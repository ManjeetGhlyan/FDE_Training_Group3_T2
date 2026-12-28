# Backend

FastAPI service managed with uv. See the root README for commands.

```bash
uv sync           # install deps into .venv
uv run app        # start server (APP_DEBUG=true for auto-reload)
uv run pytest     # tests
uv run ruff check . && uv run ruff format .
```

Configuration is read from `APP_*` environment variables or `.env` (copy `.env.example`).
