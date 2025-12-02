#!/bin/bash
set -e

echo "Running ruff format..."
uv run ruff format .

echo "Running ruff check --fix..."
uv run ruff check --fix .
