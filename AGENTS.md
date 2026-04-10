# Agent Instructions for calendar-link

## Project Overview

Python package for generating calendar links (Google, Apple, Yahoo, AOL, Outlook, Microsoft 365) and ICS files.

- **Package name**: `calendar-link` (PyPI) / `calendar_link` (import)
- **Python**: 3.11+ required
- **Package manager**: uv

## Key Commands

```bash
# Install dependencies (includes dev tools)
uv sync --extra dev

# Run tests (must set PYTHONPATH)
PYTHONPATH=src uv run pytest tests

# Run a single test file
PYTHONPATH=src uv run pytest tests/test_calendar_event.py

# Run with markers
uv run pytest -m "not slow"

# Linting and type checking
uv run black src/ tests/
uv run isort src/ tests/
uv run flake8 src/ tests/
uv run mypy src/
```

## Code Organization

- **Source**: `src/calendar_link/` (main classes: `CalendarEvent`, `CalendarGenerator`)
- **Tests**: `tests/`
- **Docs**: `docs/` (mkdocs material theme)
- **Build**: hatchling (configured in `pyproject.toml`)

## Important Conventions

- **Imports**: Always import as `from calendar_link import ...` (underscore)
- **PYTHONPATH**: Must include `src/` when running tests or scripts directly
- **Line length**: 88 chars (black profile)
- **Type checking**: Strict mypy (`disallow_untyped_defs = true`)

## CI Configuration

- Runs on Python 3.11 and 3.12
- Test command: `PYTHONPATH=src uv run pytest tests --cov=src`
- Lint: flake8, black, isort
- Type check: mypy

## Test Markers

- `@pytest.mark.unit` - Unit tests
- `@pytest.mark.integration` - Integration tests
- `@pytest.mark.slow` - Slow tests (deselect with `-m "not slow"`)
