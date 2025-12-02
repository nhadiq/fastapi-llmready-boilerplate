# FastAPI Boilerplate Project Instructions

You are working on a production-ready FastAPI project that uses `uv` for dependency management.

## 🚀 Project Context

-   **Framework**: FastAPI
-   **Package Manager**: `uv` (https://github.com/astral-sh/uv)
-   **Linting/Formatting**: `ruff`
-   **Type Checking**: `mypy`

## 📂 Folder Structure

-   `app/api/v1/endpoints`: API route handlers.
-   `app/schemas`: Pydantic models (Request/Response schemas).
-   `app/models`: Database models (if applicable).
-   `app/core`: Configuration and core logic.
-   `app/utils`: Shared utility functions.
-   `tests`: Pytest tests.
-   `scripts`: Automation scripts.

## 📏 Coding Standards

-   **Naming Conventions**:
    -   Classes/Pydantic Models: `PascalCase` (e.g., `UserResponse`, `CreateItem`).
    -   Functions/Variables: `snake_case` (e.g., `get_user`, `created_at`).
    -   Constants: `UPPER_CASE` (e.g., `MAX_RETRIES`).
-   **Type Hinting**: Fully type-hint all functions and arguments. Use `mypy` to verify.
-   **Docstrings**: Add docstrings to all public modules, classes, and functions.

## 🛠 Workflows & Automation

**ALWAYS** use the provided scripts for common tasks to ensure consistency.

### 1. Adding a New Endpoint
**DO NOT** manually create endpoint files. Use the generator script:
```bash
./scripts/add_endpoint.sh <endpoint_name>
```
This script automatically:
-   Creates `app/api/v1/endpoints/<name>.py`
-   Creates `app/schemas/<name>.py`
-   Updates `app/api/v1/api.py` to register the router.

### 2. Linting & Formatting
Before committing code, **ALWAYS** run:
```bash
./scripts/format.sh  # Fixes formatting and simple lint errors
./scripts/lint.sh    # Runs strict linting and type checking
```

### 3. Testing
Run tests using `uv`:
```bash
uv run pytest
```

## ⚠️ Important Rules

1.  **Dependency Management**: NEVER use `pip` directly. ALWAYS use `uv add` or `uv add --dev`.
2.  **Imports**: Use absolute imports (e.g., `from app.core.config import settings`).
3.  **Async**: Prefer `async def` for route handlers unless there is a specific blocking I/O reason not to.
4.  **Pydantic**: Use Pydantic V2 style (e.g., `model_config`, `Field`).
