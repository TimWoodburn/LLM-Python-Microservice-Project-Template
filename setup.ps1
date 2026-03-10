# setup.ps1 - "Zero-Host" Bootstrap for LLM-Python-Microservice

$ProjectName = "LLM-Python-Microservice"
$DefaultPort = 8000

Write-Host "`n══════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  $ProjectName Bootstrap" -ForegroundColor Cyan
Write-Host "══════════════════════════════════════════════`n" -ForegroundColor Cyan

# 1. Pre-Flight Port Check
Write-Host "[1/3] Checking Port $DefaultPort availability..." -NoNewline
$portCheck = Get-NetTCPConnection -LocalPort $DefaultPort -ErrorAction SilentlyContinue
if ($portCheck) {
    Write-Host " [FAIL]" -ForegroundColor Red
    Write-Host "  ✗ ERROR: Port $DefaultPort is already in use by another process." -ForegroundColor Yellow
    Write-Host "  Please stop the competing service and try again.`n"
    exit 1
}
Write-Host " [OK]" -ForegroundColor Green

# 2. Environment Setup
Write-Host "[2/3] Initializing .env file..." -NoNewline
if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env" -ErrorAction SilentlyContinue
    if (-not (Test-Path ".env")) {
        # Create minimal .env if example is missing
        "PROJECT_NAME=$ProjectName`nLOG_LEVEL=DEBUG`nLOG_FORMAT=pretty" | Out-File -FilePath ".env" -Encoding utf8
    }
    Write-Host " [CREATED]" -ForegroundColor Green
} else {
    Write-Host " [EXISTS]" -ForegroundColor Gray
}

# 3. Docker Pull/Build
Write-Host "[3/3] Pulling/Building Docker images..."
docker compose build

Write-Host "`n══════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  Setup Complete! Run the service with:" -ForegroundColor Green
Write-Host "  docker compose up" -ForegroundColor Yellow
Write-Host "══════════════════════════════════════════════`n"
