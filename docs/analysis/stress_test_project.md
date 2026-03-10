# Stress Test: Real-Time Log Anomaly Detector

This project is designed to exercise every "High-Maturity" feature of the **LLM-Python-Microservice-Project-Template** v0.5.0.

## Project Vision
Build a service that ingests high-frequency JSON log streams, analyzes them for "error spikes" or "latency anomalies" using a sliding window, and exposes a real-time status API.

---

## The Agent Prompt

**Role**: Senior Microservice Engineer
**Context**: You are starting a new project using the `LLM-Python-Microservice-Project-Template` (v0.5.0).
**Goal**: Implement a "Real-Time Log Anomaly Detector" while adhering strictly to the template's governance and standards.

### 1. Core Requirements
*   **In-Memory Storage**: Implement an `AnomalyRepository` using the established Repository Pattern. It must store the last 100 detected anomalies in memory (no DB needed).
*   **Ingestion API**: 
    - `POST /api/v1/ingest`: Accepts a list of log entries (timestamp, level, message, latency_ms).
    - Validation: Use Pydantic V2 for strict schema enforcement.
*   **Async Processing**:
    - When logs are ingested, dispatch an async task (simulated) to calculate if the "average latency" in the last burst exceeds a threshold (e.g., 500ms).
    - If a spike is detected, "log" it in the repository with a `correlation_id`.
*   **Observability**:
    - `GET /api/v1/alerts`: Returns the list of detected anomalies.
    - `GET /api/v1/meta`: Must accurately reflect the service name "Anomaly-Detector".

### 2. Stream Simulator (The Logic Source)
To simulate real-world traffic, you must create a `scripts/simulate_stream.py` utility:
*   **Engine**: Use `httpx` (already in `pyproject.toml`) to send batches of 10-50 logs every 2 seconds.
*   **Behavior**: It should randomly generate "Healthy" logs (latency < 100ms) and occasionally trigger a "Latency Spike" (e.g., 5 consecutive logs > 600ms) to verify the detector's logic.
*   **Correlation**: Every batch sent by the simulator must share a `request_id` header to test the template's structured logging correlation.

### 3. Standards Enforcement
*   **Zero-Host Bootstrap**: Ensure that `setup.sh` and `setup.ps1` are updated if any new environment variables (like `LATENCY_THRESHOLD`) are required.
*   **Postman Collection**: You **must** update the root `postman.json` to include the `ingest` and `alerts` endpoints with example JSON payloads.
*   **Quality Gate**: Every file you create must pass the `quality` profile (Ruff, Mypy, Bandit).
*   **Logging**: Use `structlog` for every ingestion event. High-latency events must be logged at `WARNING` level with the `latency_ms` field preserved in the JSON output.
*   **Lifespan**: The `lifespan` manager must "ping" the memory repository on startup to ensure its internal cache is initialized.

### 4. Success Criteria
1. `docker compose up backend` starts without errors.
2. `python scripts/simulate_stream.py` correctly populates the `/alerts` endpoint.
3. `python utilities/verify_docs.py` passes immediately after you add documentation for the new API.
4. The `postman.json` accurately reflects the new capabilities.

---

## Why this stress tests the template:
1.  **Async/Lifespan**: Tests the ability to handle background logic and startup guards.
2.  **Repo Pattern**: Forces the agent to follow the abstract-base-class pattern even for simple memory storage.
3.  **Docs-as-Code**: Requires updating breadcrumbs, version tags, and `verify_docs.py` compliance.
4.  **Simulation**: Mandates `postman.json` maintenance, ensuring the service is "stimmable" from day one.
5.  **Quality Gate**: The strict Mypy and Ruff rules will block any "lazy" implementation of the new logic.
