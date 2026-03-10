# ── Stage 1: Base ─────────────────────────────────────────────────────────────
# Minimal core for all stages.
FROM python:3.10-slim-bullseye AS base

WORKDIR /app

# Prevent Python from writing .pyc files and enable unbuffered logging.
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Common system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    jq \
    dos2unix \
    git \
    cloc \
    && rm -rf /var/lib/apt/lists/*

# ── Stage 2: Tester ───────────────────────────────────────────────────────────
# Extends base with build tools and testing dependencies.
FROM base AS tester

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    make \
    && rm -rf /var/lib/apt/lists/*

COPY utilities/requirements-tester.txt .
RUN pip install --no-cache-dir --upgrade pip setuptools wheel && \
    pip install --no-cache-dir -r requirements-tester.txt

# Run tests by default
CMD ["pytest"]

# ── Stage 3: Quality ──────────────────────────────────────────────────────────
# Extends base with security/quality tools (Syft, Cloc, etc.)
FROM base AS quality

# Install Syft (Anchore) for SPDX SBOM generation
ARG SYFT_VERSION=v1.42.1
RUN curl -sSfL https://raw.githubusercontent.com/anchore/syft/main/install.sh \
    | sh -s -- -b /usr/local/bin ${SYFT_VERSION}

COPY utilities/requirements-quality.txt .
RUN pip install --no-cache-dir --upgrade pip setuptools wheel && \
    pip install --no-cache-dir -r requirements-quality.txt

# Install the quality gate script to /usr/local/bin
COPY quality_gate.py /usr/local/bin/quality_gate.py
RUN dos2unix /usr/local/bin/quality_gate.py && \
    chmod +x /usr/local/bin/quality_gate.py

# Expected mount points
VOLUME ["/output"]
CMD ["/usr/local/bin/quality_gate.py"]

# ── Stage 4: Runtime ──────────────────────────────────────────────────────────
# Production-ready stage. Minimal surface area.
FROM base AS runtime

# Install production dependencies
# Note: In the template, we point to the main requirements file if available
# or use the quality/tester ones as a proxy for the baseline.
COPY utilities/requirements-tester.txt .
RUN pip install --no-cache-dir --upgrade pip setuptools wheel && \
    pip install --no-cache-dir -r requirements-tester.txt

# In a real app, you would COPY . /app and install the app package here.
# For the template, we assume the code is volume-mounted or copied in specialization.

# Default runtime command
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
