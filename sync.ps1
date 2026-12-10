# Commit and push the explainer to GitHub; GitHub Pages redeploys automatically.
# Usage: .\sync.ps1 "What changed"
param([string]$Message = "Update explainer")
Set-Location $PSScriptRoot
git add index.html README.md sync.ps1
git diff --cached --quiet
if ($LASTEXITCODE -eq 0) { Write-Output "No changes to sync."; exit 0 }
git commit -m $Message
git push
