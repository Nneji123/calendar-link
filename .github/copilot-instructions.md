# GitHub Copilot Instructions for calendar-link

## Project Overview

Python package for generating calendar links and ICS files for Google, Apple, Yahoo, AOL, Outlook, and Microsoft 365.

- **Python**: 3.11+ required
- **Package manager**: uv
- **Import name**: `calendar_link` (underscore, not hyphen)

## Essential Commands

```bash
# Install dependencies
uv sync --extra dev

# Run tests (PYTHONPATH is required!)
PYTHONPATH=src uv run pytest tests

# Format and lint
uv run black src/ tests/
uv run isort src/ tests/
uv run flake8 src/ tests/
uv run mypy src/
```

## Key Conventions

- **Imports**: Use `from calendar_link import CalendarEvent, CalendarGenerator`
- **PYTHONPATH**: Must include `src/` when running tests or scripts directly
- **Line length**: 88 characters (Black profile)
- **Type checking**: Strict mypy with `disallow_untyped_defs = true`
- **All functions must have complete type annotations**

## Code Organization

- `src/calendar_link/` - Main package
  - `CalendarEvent` - Event data class
  - `CalendarGenerator` - Link/ICS generation
- `tests/` - Test files
- `docs/` - MkDocs documentation

## Test Markers

- `@pytest.mark.unit` - Unit tests
- `@pytest.mark.integration` - Integration tests  
- `@pytest.mark.slow` - Slow tests (skip with `-m "not slow"`)
