[LLM-Python-Microservice-Project-Template](../../README.md) > [Development](README.md) > Usage
> *Version: 0.5.0 | Last Updated: 2026-03-10*

# Usage Guide

This guide outlines the standard commands for developing with the `LLM-Python-Microservice-Project-Template`.

## 1. Local Initialization (Bootstrap)

The template includes "Zero-Host" bootstrap scripts that check for port availability and initialize the environment.

### Windows (PowerShell)
```powershell
.\setup.ps1
```

### Linux / macOS (Bash)
```bash
chmod +x setup.sh
./setup.sh
```

---

## 2. Running the Service

To start the microservice in development mode with hot-reloading:

```bash
docker compose up backend
```
- **API Documentation**: Once running, visit [http://localhost:8000/docs](http://localhost:8000/docs) for the interactive Swagger UI.

---

## 3. Running Automated Tests

Tests run inside the isolated `tester` container against the logic in `app/`.

```bash
# Run all tests using Pytest
docker compose run --rm tester
```

---

## 4. Running the Quality Gate

The quality gate performs linting, type checking, security scans, and SBOM generation.

```bash
# Run the full quality gate (SBOMs, CVE scans, etc.)
docker compose --profile quality run --rm quality

# Run a "Fast-Track" check (Ruff + Mypy only)
docker compose --profile quality run --rm quality-check
```
- **Output**: Reports are written to the `./quality-output/` directory on your host.

---

## 5. Performance Instrumentation

The template provides minimalist telemetry utilities in `app/core/telemetry.py` to measure internal logic performance.

### Using the `@monitor` Decorator
Wrap functions to automatically log their execution time.

```python
from app.core.telemetry import monitor

@monitor
async def process_data(items: list):
    # logic here...
    pass
```

### Using the `timer()` Context Manager
Measure specific blocks of code within a function.

```python
from app.core.telemetry import timer

def handle_request():
    with timer("external_api_call"):
        # call api...
        pass
```

- **Logs**: Emits a JSON log with `event="performance_metric"`, `duration_ms`, and the name of the instrumented block/function.

---

## 6. Development Utilities

The `Makefile` provides shortcuts if you have `ruff`, `mypy`, or `pytest` installed locally:

```bash
make help        # Show all available shortcuts
make lint        # Run Ruff locally
make typecheck   # Run Mypy locally
make test        # Run Pytest locally
```

---

[Back to Development](README.md) | [Back to Documentation Index](../../README.md)
