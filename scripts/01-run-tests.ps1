$ErrorActionPreference = "Stop"

$repositoryRoot = Split-Path -Parent $PSScriptRoot

Push-Location $repositoryRoot
try {
    docker run --rm `
        --volume "${repositoryRoot}:/workspace" `
        --workdir /workspace `
        maven:3.9.11-eclipse-temurin-21-alpine `
        mvn --batch-mode --no-transfer-progress clean verify
}
finally {
    Pop-Location
}
