param(
    [string]$Tag = "local",
    [int]$Port = 8080
)

$ErrorActionPreference = "Stop"
$containerName = "si-demo-harbor-image-push"
$image = "si-demo-harbor-image-push:$Tag"

$existing = docker ps --all --quiet --filter "name=^/${containerName}$"
if ($existing) {
    docker rm --force $containerName | Out-Null
}

docker run --detach `
    --name $containerName `
    --publish "${Port}:8080" `
    --env "APP_VERSION=$Tag" `
    $image

Write-Host "Container started." -ForegroundColor Green
Write-Host "API: http://localhost:$Port/api/hello"
