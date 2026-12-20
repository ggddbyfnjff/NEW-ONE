param(
  [int]$Port = 3210,
  [int]$TimeoutSeconds = 60
)

$ErrorActionPreference = "Stop"
$url = "http://127.0.0.1:$Port/"
$deadline = (Get-Date).AddSeconds($TimeoutSeconds)

while ((Get-Date) -lt $deadline) {
  $ready = $false
  try {
    $response = Invoke-WebRequest -UseBasicParsing -Uri $url -TimeoutSec 2
    if ($response.StatusCode -eq 200) { $ready = $true }
  } catch {
  }
  if ($ready) {
    Start-Process $url
    exit 0
  }
  Start-Sleep -Milliseconds 500
}
exit 1
