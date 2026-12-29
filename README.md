# FDE_Training_Group2

Full-stack skeleton: **Python (FastAPI) backend** + **React (Vite + TypeScript) frontend**.

This repository is used by Group 2 for the FDE training program.

```
backend/            Python service managed by uv
  src/app/
    main.py         FastAPI app factory (create_app) + `app` entrypoint
    config.py       Settings from env vars (prefix APP_) / .env
    api/router.py   Registers all route modules
    api/routes/     One module per resource (health.py as example)
  tests/            pytest (TestClient fixture in conftest.py)
frontend/           React 19 + TypeScript + Vite
  src/api/          Typed fetch client (calls /api/*)
  src/components/   UI components, tests co-located as *.test.tsx
  src/test/setup.ts Vitest + Testing Library setup
docs/               Project docs / requirements
```

## Prerequisites
- [uv](https://docs.astral.sh/uv/) (installs Python 3.12 automatically)
- Node.js 20+ and npm

## Getting started
```bash
make install
make dev-backend    # http://127.0.0.1:8000  (API docs at /docs)
make dev-frontend   # http://localhost:5173  (proxies /api to the backend)
```

## Quality
| Task      | Backend                          | Frontend                       |
|-----------|----------------------------------|--------------------------------|
| Lint      | `uv run ruff check .`            | `npm run lint` (oxlint)        |
| Format    | `uv run ruff format .`           |                                |
| Typecheck |                                  | `npm run typecheck`            |
| Test      | `uv run pytest`                  | `npm test` / `npm run test:watch` (Vitest) |

`make check` runs all of the above.

## Adding things
- **Backend dependency:** `cd backend && uv add <pkg>` (dev-only: `uv add --dev <pkg>`)
- **New API route:** create `backend/src/app/api/routes/<name>.py` with a `router = APIRouter()`,
  include it in `api/router.py`, add `backend/tests/test_<name>.py`.
- **Frontend dependency:** `cd frontend && npm install <pkg>`
- **New API call:** add a typed function in `frontend/src/api/client.ts`.
