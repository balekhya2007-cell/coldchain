.PHONY: test test-backend test-worker build-frontend

test: test-backend test-worker build-frontend

test-backend:
	cd backend && .venv/bin/pytest

test-worker:
	cd heatmap_worker && .venv/bin/pytest

build-frontend:
	npm run build
