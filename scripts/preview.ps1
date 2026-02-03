<#
One-click preview for Windows PowerShell.
Usage: PowerShell -ExecutionPolicy Bypass -File .\scripts\preview.ps1
This script will:
  - install mkdocs and mkdocs-material if missing
  - build the static site into `public/`
  - start a simple HTTP server at http://127.0.0.1:8000
#>

# Move to repo root (scripts/..)
Push-Location (Resolve-Path "$PSScriptRoot\..")

Write-Host "Installing/upgrading mkdocs and mkdocs-material (if needed)..." -ForegroundColor Cyan
python -m pip install --upgrade pip
pip install mkdocs mkdocs-material

Write-Host "Building site to public/ ..." -ForegroundColor Cyan
mkdocs build -d public

Write-Host "Serving public/ at http://127.0.0.1:8000 (Press Ctrl+C to stop)" -ForegroundColor Green
python -m http.server 8000 --directory public --bind 127.0.0.1

Pop-Location