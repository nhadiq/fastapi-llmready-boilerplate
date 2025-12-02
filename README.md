# FastAPI Boilerplate

A robust, production-ready FastAPI boilerplate project designed for scalability and ease of use. This project uses `uv` for modern, fast dependency management.

## 🚀 Features

-   **FastAPI**: High performance, easy to learn, fast to code, ready for production.
-   **Dependency Management**: Powered by `uv` for lightning-fast installs and resolution.
-   **Project Structure**: Clean, modular architecture suitable for growing applications.
-   **Quality Assurance**:
    -   **Linting**: `ruff` for extremely fast Python linting and formatting.
    -   **Type Checking**: `mypy` for static type analysis.
    -   **Pre-commit Hooks**: Automated checks before every commit.
-   **Automation**:
    -   **Endpoint Generator**: Script to automatically create new API endpoints with schemas and router updates.
    -   **Linting Scripts**: Easy-to-run scripts for code quality checks.
-   **Utilities**: Shared utility module for common functions.

## 🛠 Prerequisites

-   **Python 3.11+**
-   **uv**: An extremely fast Python package installer and resolver.
    ```bash
    curl -LsSf https://astral.sh/uv/install.sh | sh
    ```

## 📦 Installation

1.  **Clone the repository**:
    ```bash
    git clone <repository-url>
    cd fastapi-boilerplate
    ```

2.  **Install dependencies**:
    ```bash
    uv sync
    ```

3.  **Install pre-commit hooks**:
    ```bash
    uv run pre-commit install
    ```

## 🏃 Usage

### Running the Server

Start the development server with hot reload:

```bash
uv run uvicorn app.main:app --reload
```

The API will be available at `http://127.0.0.1:8000`.
Interactive API docs: `http://127.0.0.1:8000/docs`.

### Running Tests

Run the test suite using `pytest`:

```bash
uv run pytest
```

### Code Quality

Run linting and type checking:

```bash
./scripts/lint.sh
```

Format code:

```bash
./scripts/format.sh
```

## 📂 Project Structure

```
.
├── app
│   ├── __init__.py
│   ├── main.py              # Application entry point
│   ├── api
│   │   └── v1
│   │       ├── api.py       # Main API router
│   │       └── endpoints    # API endpoints
│   ├── core
│   │   └── config.py        # Application configuration
│   ├── models               # Database models
│   ├── schemas              # Pydantic schemas
│   └── utils                # Shared utilities
├── tests                    # Unit tests
├── scripts                  # Automation scripts
├── pyproject.toml           # Project configuration & dependencies
├── .pre-commit-config.yaml  # Pre-commit hooks configuration
└── README.md                # Project documentation
```

## 🔧 Scripts

### Adding a New Endpoint

Use the generator script to quickly add a new endpoint, schema, and route registration:

```bash
./scripts/add_endpoint.sh <endpoint_name>
```

Example:
```bash
./scripts/add_endpoint.sh users
```
This will:
1.  Create `app/api/v1/endpoints/users.py`.
2.  Create `app/schemas/users.py`.
3.  Register the router in `app/api/v1/api.py`.

## 🤝 Contributing

1.  Fork the repository.
2.  Create a feature branch (`git checkout -b feature/amazing-feature`).
3.  Commit your changes (`git commit -m 'Add some amazing feature'`).
4.  Push to the branch (`git push origin feature/amazing-feature`).
5.  Open a Pull Request.
