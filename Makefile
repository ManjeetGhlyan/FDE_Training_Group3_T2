.PHONY: install dev-backend dev-frontend lint format test check

install:            ## Install backend and frontend dependencies
	cd backend && uv sync
	cd frontend && npm install

dev-backend:        ## Run FastAPI with reload on :8000
	cd backend && APP_DEBUG=true uv run app

dev-frontend:       ## Run Vite dev server on :5173 (proxies /api -> :8000)
	cd frontend && npm run dev

lint:               ## Lint both sides
	cd backend && uv run ruff check . && uv run ruff format --check .
	cd frontend && npm run lint && npm run typecheck

format:             ## Auto-format / auto-fix backend
	cd backend && uv run ruff format . && uv run ruff check --fix .

test:               ## Run all tests
	cd backend && uv run pytest
	cd frontend && npm test

check: lint test    ## Lint + test (use before committing / in CI)
