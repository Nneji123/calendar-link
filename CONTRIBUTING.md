# Contributing to calendar-link

Thank you for your interest in contributing to **calendar-link**! This Python package generates calendar links for various services (Google, Apple, Yahoo, AOL, Outlook, Microsoft 365) and ICS files. We welcome contributions from the community.

## Development Setup

### Prerequisites

- **Python**: 3.11 or higher is required
- **Package Manager**: [uv](https://docs.astral.sh/uv/) (our preferred package manager)

### Initial Setup

1. Fork the repository on GitHub
2. Clone your fork locally:
   ```bash
   git clone https://github.com/YOUR_USERNAME/calendar-link.git
   cd calendar-link
   ```

3. Install dependencies (including development tools):
   ```bash
   uv sync --extra dev
   ```

## Code Style Guidelines

We maintain strict code quality standards. All contributions must pass the following checks:

### Formatting

We use **Black** with an 88-character line length profile:

```bash
uv run black src/ tests/
```

### Import Sorting

We use **isort** to maintain consistent import ordering:

```bash
uv run isort src/ tests/
```

### Linting

We use **flake8** for code linting:

```bash
uv run flake8 src/ tests/
```

### Type Checking

We use **mypy** with strict type checking enabled (`disallow_untyped_defs = true`):

```bash
uv run mypy src/
```

### Pre-Submission Checklist

Before submitting your changes, please run all checks:

```bash
uv run black src/ tests/
uv run isort src/ tests/
uv run flake8 src/ tests/
uv run mypy src/
```

## Testing Requirements

All contributions should include appropriate tests. We use **pytest** for testing.

### Running Tests

**Important**: You must set `PYTHONPATH` to include the `src/` directory when running tests:

```bash
# Run all tests
PYTHONPATH=src uv run pytest tests

# Run a specific test file
PYTHONPATH=src uv run pytest tests/test_calendar_event.py

# Run with coverage
PYTHONPATH=src uv run pytest tests --cov=src
```

### Test Markers

We use the following pytest markers to categorize tests:

- `@pytest.mark.unit` - Unit tests (fast, isolated)
- `@pytest.mark.integration` - Integration tests (may involve external services)
- `@pytest.mark.slow` - Slow tests (can be skipped with `-m "not slow"`)

### Example: Running Tests by Marker

```bash
# Skip slow tests
uv run pytest -m "not slow"

# Run only unit tests
uv run pytest -m unit
```

## Code Organization

Understanding the project structure will help you make effective contributions:

- **Source Code**: `src/calendar_link/` - Contains the main package
  - `CalendarEvent` - Main class for calendar event data
  - `CalendarGenerator` - Main class for generating calendar links and ICS files
- **Tests**: `tests/` - All test files
- **Documentation**: `docs/` - Uses MkDocs Material theme
- **Build Configuration**: `pyproject.toml` - Uses hatchling as the build backend

### Important Conventions

- **Imports**: Always use the underscore format:
  ```python
  from calendar_link import CalendarEvent, CalendarGenerator
  ```
- **PYTHONPATH**: Must include `src/` when running tests or scripts directly
- **Type Annotations**: All functions must have complete type annotations (enforced by mypy)

## Pull Request Process

1. **Create a Branch**: Create a feature branch from `main`
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make Your Changes**: Write your code following our style guidelines

3. **Add Tests**: Include tests for any new functionality

4. **Run All Checks**: Ensure all linting, formatting, and tests pass
   ```bash
   uv run black src/ tests/
   uv run isort src/ tests/
   uv run flake8 src/ tests/
   uv run mypy src/
   PYTHONPATH=src uv run pytest tests
   ```

5. **Update Documentation**: If your changes affect user-facing functionality, update the relevant documentation in `docs/`

6. **Commit Your Changes**: Use clear, descriptive commit messages
   ```bash
   git add .
   git commit -m "Add feature: brief description"
   ```

7. **Push to Your Fork**:
   ```bash
   git push origin feature/your-feature-name
   ```

8. **Create a Pull Request**: Open a PR against the main repository's `main` branch

### PR Review Process

- All PRs must pass CI checks (Python 3.11 and 3.12)
- Maintainers will review your PR and may request changes
- Please respond to feedback promptly

## Questions or Help?

If you have questions or need help with your contribution:

- **Open an Issue**: For bug reports or feature requests, please open a GitHub issue
- **Discussions**: Use GitHub Discussions for general questions
- **Documentation**: Check the `docs/` directory for additional guidance

## License

By contributing to this project, you agree that your contributions will be licensed under the same license as the project.

---

Thank you for contributing to calendar-link! 🎉
