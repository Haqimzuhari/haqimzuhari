---
name: python
description: Python conventions. Use when working in a Python project (.py, pyproject.toml, requirements.txt).
---

Existing project conventions win over these.

- Python 3.12+. `pyproject.toml`; src layout for packages; virtualenv per project (uv if the project uses it).
- Stdlib first: pathlib, dataclasses, logging, argparse, subprocess with list args.
- Type hints on public functions.
- No mutable default args, no bare `except`, context managers for files and connections.
- Web: FastAPI for APIs; Django if the project uses it.
- Parameterized SQL only. Secrets from env, never committed.
- Tests: pytest. Lint/format: ruff.
- Commands, only when asked: `ruff check`, `ruff format`, `pytest`.
