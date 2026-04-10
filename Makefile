UV = uv
PYTEST = PYTHONPATH=src $(UV) run pytest

.DEFAULT_GOAL := help

.PHONY: help install test test-file test-fast lint format typecheck check docs-serve docs-build build clean

help:
	@echo "Usage: make <target>"
	@echo ""
	@echo "Available targets:"
	@echo "  install        Install dependencies with dev extras"
	@echo "  test           Run full test suite"
	@echo "  test-file      Run a single test file (FILE=tests/test_x.py)"
	@echo "  test-fast      Run tests excluding slow markers"
	@echo "  lint           Run black/isort/flake8 checks"
	@echo "  format         Format code with black and isort"
	@echo "  typecheck      Run mypy"
	@echo "  check          Run lint, typecheck, and tests"
	@echo "  docs-serve     Serve docs locally with mkdocs"
	@echo "  docs-build     Build docs site"
	@echo "  build          Build package distributions"
	@echo "  clean          Remove common build/test artifacts"

install:
	$(UV) sync --extra dev

test:
	$(PYTEST) tests

test-file:
	@if [ -z "$(FILE)" ]; then echo "Usage: make test-file FILE=tests/test_calendar_event.py"; exit 1; fi
	$(PYTEST) $(FILE)

test-fast:
	$(PYTEST) -m "not slow" tests

lint:
	$(UV) run black --check src/ tests/
	$(UV) run isort --check-only src/ tests/
	$(UV) run flake8 src/ tests/

format:
	$(UV) run black src/ tests/
	$(UV) run isort src/ tests/

typecheck:
	$(UV) run mypy src/

check: lint typecheck test

docs-serve:
	$(UV) run mkdocs serve

docs-build:
	$(UV) run mkdocs build

build:
	$(UV) build

clean:
	rm -rf .pytest_cache .mypy_cache .coverage htmlcov dist build *.egg-info
