# LLM-Python-Microservice-Project-Template



This repository serves as a starting template for new projects primarily generated or heavily assisted by Large Language Models (LLMs). It contains boilerplate documentation, standards, and verification utilities to ensure high quality from day one.

> **Note to Engineer (and LLMs):** This template is a strict, generic baseline. All execution MUST occur within Docker. Before claiming completion, you MUST run the unified verification gate (`docker compose run --rm gate`) and follow the checklist in `docs/governance/llm_preferences.md`.

## What's Included

### 1. Governance (`docs/governance/`)
* **`llm_preferences.md`**: Default architectural and testing preferences given to LLMs to ensure code conforms to enterprise standards (Containerized Testing, Async Management, Decoupled Logic). Includes contextual escape hatches for heavy web frameworks.

### 2. Standards (`docs/development/`)
* **`coding_standards.md`**: Unforgiving complexity and readability limits for Python code.
* **`documentation_standards.md`**: Rules for structural documentation elements.
* **`logging.md`**: Structured logging setup, `request_id` correlation, and agent-assisted debug commands.
* **`quality_gate.md`**: Ten-check quality gate — lint, types, security, CVE, secrets, licences, and dual SBOM (CycloneDX + SPDX).
* **`testing_strategy.md`**: A conceptual framework outlining containerized testing, coverage, and best practices.
* **`networking.md`**: Understanding Docker service discovery and avoiding the "localhost" trap.
* **`usage.md`**: Commands for building, running, and testing the service.
* **`utilities.md`**: A guide to using the validation/metric scripts provided in the `utilities/` folder.

### 3. Utilities (`utilities/`)
* **`verify_docs.py`**: A python script that asserts all documentation follows the documentation_standards. (Run via `docker compose run --rm tester python utilities/verify_docs.py`).
* **`add_version_tags.py`**: A helper script to keep document versions up-to-date. (Run via `docker compose run --rm tester python utilities/add_version_tags.py`).
