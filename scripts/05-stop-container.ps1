$ErrorActionPreference = "Stop"
$containerName = "si-demo-harbor-image-push"

$existing = docker ps --all --quiet --filter "name=^/${containerName}$"
if (-not $existing) {
    Write-Host "Container does not exist: $containerName"
    exit 0
}

docker rm --force $containerName | Out-Null
Write-Host "Container stopped and removed." -ForegroundColor Green
