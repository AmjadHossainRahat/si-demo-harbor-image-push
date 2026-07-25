param(
    [Parameter(Mandatory = $true)]
    [string]$HarborProject,

    [string]$SourceTag = "local",

    [string]$TargetTag = "manual"
)

$ErrorActionPreference = "Stop"
$sourceImage = "si-demo-harbor-image-push:$SourceTag"
$targetImage = "demo.goharbor.io/$HarborProject/si-demo-harbor-image-push:$TargetTag"

Write-Host "This script assumes that 'docker login demo.goharbor.io' has already succeeded."
docker image inspect $sourceImage | Out-Null
docker tag $sourceImage $targetImage
docker push $targetImage

Write-Host "Pushed: $targetImage" -ForegroundColor Green
