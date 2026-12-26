# Pre-commit hook: run the webapp's own biome:ci script, so the hook and CI use the
# same pinned biome from node_modules.
$ErrorActionPreference = "Stop"
$Webapp = Join-Path (Split-Path -Parent $PSScriptRoot) "webapp"
$Bun = Join-Path $env:USERPROFILE ".bun\bin\bun.exe"
& $Bun run --cwd $Webapp biome:ci
exit $LASTEXITCODE
