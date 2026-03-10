#!/bin/bash
# setup.sh - "Zero-Host" Bootstrap for LLM-Python-Microservice

PROJECT_NAME="LLM-Python-Microservice"
DEFAULT_PORT=8000

# Colors for output
CYAN='\033[0;36m'
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
GRAY='\033[0;90m'
NC='\033[0m' # No Color

echo -e "\n${CYAN}══════════════════════════════════════════════${NC}"
echo -e "${CYAN}  $PROJECT_NAME Bootstrap${NC}"
echo -e "${CYAN}══════════════════════════════════════════════\n${NC}"

# 1. Pre-Flight Port Check
printf "[1/3] Checking Port $DEFAULT_PORT availability..."
if lsof -Pi :$DEFAULT_PORT -sTCP:LISTEN -t >/dev/null 2>&1 || netstat -an | grep "\.$DEFAULT_PORT" | grep LISTEN >/dev/null 2>&1; then
    echo -e " [${RED}FAIL${NC}]"
    echo -e "  ${YELLOW}✗ ERROR: Port $DEFAULT_PORT is already in use by another process.${NC}"
    echo -e "  Please stop the competing service and try again.\n"
    exit 1
fi
echo -e " [${GREEN}OK${NC}]"

# 2. Environment Setup
printf "[2/3] Initializing .env file..."
if [ ! -f ".env" ]; then
    if [ -f ".env.example" ]; then
        cp .env.example .env
    else
        # Create minimal .env if example is missing
        echo -e "PROJECT_NAME=$PROJECT_NAME\nLOG_LEVEL=DEBUG\nLOG_FORMAT=pretty" > .env
    fi
    echo -e " [${GREEN}CREATED${NC}]"
else
    echo -e " [${GRAY}EXISTS${NC}]"
fi

# 3. Docker Pull/Build
echo "[3/3] Pulling/Building Docker images..."
docker compose build

echo -e "\n${CYAN}══════════════════════════════════════════════${NC}"
echo -e "  ${GREEN}Setup Complete!${NC} Run the service with:"
echo -e "  ${YELLOW}docker compose up${NC}"
echo -e "${CYAN}══════════════════════════════════════════════\n${NC}"
