# Run submission format checks from any working directory, with UTF-8 on Windows.
param([switch]$Ngay5)

$ErrorActionPreference = 'Stop'
$repoPath = Split-Path -Parent $PSScriptRoot
Push-Location -LiteralPath $repoPath
try {
    python -X utf8 check_setup.py
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    if ($Ngay5) {
        python -X utf8 -m labkit --ngay-5
    } else {
        python -X utf8 -m labkit
    }
    exit $LASTEXITCODE
} finally {
    Pop-Location
}
