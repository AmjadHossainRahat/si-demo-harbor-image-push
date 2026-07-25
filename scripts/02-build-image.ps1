param(
    [string]$Tag = "local"
)

$ErrorActionPreference = "Stop"
$repositoryRoot = Split-Path -Parent $PSScriptRoot
$image = "si-demo-harbor-image-push:$Tag"

Push-Location $repositoryRoot
try {
    docker build --tag $image .
    Write-Host "Built image: $image" -ForegroundColor Green
    docker image ls $image
}
finally {
    Pop-Location
}
