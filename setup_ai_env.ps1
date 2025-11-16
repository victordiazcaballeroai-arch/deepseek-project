# ============================
# AI Engineering Environment Setup (Robust Version)
# ============================

$venvPath = ".venv"

function Check-Python {
    try {
        python --version > $null 2>&1
        return $true
    } catch {
        Write-Host "Python is not installed or not in PATH. Please install Python 3.10+." -ForegroundColor Red
        exit 1
    }
}

Check-Python

if (-Not (Test-Path $venvPath)) {
    Write-Host "`nCreating Python virtual environment..." -ForegroundColor Cyan
    python -m venv $venvPath
} else {
    Write-Host "`nVirtual environment already exists. Skipping creation." -ForegroundColor Yellow
}

Write-Host "`nActivating environment..." -ForegroundColor Cyan
. "$venvPath\Scripts\Activate.ps1"

Write-Host "`nUpgrading pip..." -ForegroundColor Cyan
python -m pip install --upgrade pip

Write-Host "`nInstalling core AI libraries..." -ForegroundColor Cyan
$packages = @("jupyter", "torch", "transformers", "sentence-transformers", "chromadb", "langchain", "openai")
pip install $packages

Write-Host "`nDONE! To start working:" -ForegroundColor Green
Write-Host "    1. Activate environment: .\$venvPath\Scripts\Activate.ps1"
Write-Host "    2. Start Jupyter Notebook: jupyter notebook"
Write-Host "`nHappy AI Engineering!"
