param(
    [string]$PythonExe = "python"
)

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $repoRoot

if (-not (Test-Path ".venv")) {
    & $PythonExe -m venv .venv
}

$python = Join-Path $repoRoot ".venv\Scripts\python.exe"
$pip = Join-Path $repoRoot ".venv\Scripts\pip.exe"

if (-not (Test-Path $python)) {
    Write-Error "No Python executable found in .venv. Please ensure Python is installed and accessible."
    exit 1
}

& $python -m pip install --upgrade pip setuptools wheel

Write-Host "Installing PyTorch and vision/audio packages..."
& $python -m pip install --extra-index-url https://download.pytorch.org/whl/cu118 torch==2.1.2 torchvision==0.16.2 torchaudio==2.1.2

Write-Host "Installing project requirements..."
& $python -m pip install -r requirements.txt --no-build-isolation

Write-Host "Installing local CUDA/C++ extensions..."
& $python -m pip install -e submodules/diff-triangle-rasterization --no-build-isolation
& $python -m pip install -e submodules/simple-knn --no-build-isolation
& $python -m pip install -e src/model/encoder/backbone/croco/curope --no-build-isolation

Write-Host "Running smoke test..."
& $python -c "import sys; sys.path.append(r'$repoRoot'); import src.main; print('TriSplat import OK')"

Write-Host "Entorn instal·lat correctament. Per començar, activa la venv amb .\.venv\Scripts\Activate.ps1"
