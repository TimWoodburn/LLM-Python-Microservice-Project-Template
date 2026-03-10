.PHONY: help format lint typecheck test test-watch security audit gate docker-gate

help: ## Show this help menu
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

format: ## Run Ruff formatter and auto-fix imports/style
	ruff format .
	ruff check --fix --select I .

lint: ## Run Ruff linter
	ruff check .

security: ## Run Bandit security scanner
	bandit -r app/

audit: ## Run Vulture for dead code and Radon for metrics
	vulture app/
	radon cc -a -s app/

typecheck: ## Run Mypy static type checker
	mypy app/

test: ## Run Pytest test suite with coverage
	pytest

test-watch: ## Run Pytest test suite in watch mode (requires pytest-watch)
	ptw

gate: ## [NON-DOCKER] Run full verification pass (test, lint, types, docs) locally
	pytest
	python quality_gate.py --mode quick
	python utilities/verify_docs.py

docker-gate: ## [DOCKER] Run full verification pass via container
	docker compose run --rm gate
