$ErrorActionPreference = "Stop"

$requiredCommands = @("git", "docker")
$missing = @()

foreach ($command in $requiredCommands) {
    if (-not (Get-Command $command -ErrorAction SilentlyContinue)) {
        $missing += $command
    }
}

if ($missing.Count -gt 0) {
    throw "Missing required command(s): $($missing -join ', ')"
}

docker info | Out-Null

Write-Host "Git and Docker are available, and Docker Desktop is running." -ForegroundColor Green
