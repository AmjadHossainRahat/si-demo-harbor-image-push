param(
    [int]$Port = 8080,
    [int]$MaximumAttempts = 30
)

$ErrorActionPreference = "Stop"
$url = "http://localhost:$Port/api/hello"

for ($attempt = 1; $attempt -le $MaximumAttempts; $attempt++) {
    try {
        $response = Invoke-RestMethod -Method Get -Uri $url -TimeoutSec 5
        $response | ConvertTo-Json
        Write-Host "API test passed." -ForegroundColor Green
        exit 0
    }
    catch {
        if ($attempt -eq $MaximumAttempts) {
            throw "API did not become available at $url. Last error: $($_.Exception.Message)"
        }
        Start-Sleep -Seconds 2
    }
}
