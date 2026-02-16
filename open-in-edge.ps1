# Open Job Notification Tracker in Microsoft Edge (run with dev server already started)
# First run in another terminal: npm run dev
$url = "http://localhost:5173"

$edgePath = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
if (-not (Test-Path $edgePath)) {
  $edgePath = "C:\Program Files\Microsoft\Edge\Application\msedge.exe"
}
if (Test-Path $edgePath) {
  Start-Process $edgePath -ArgumentList $url
  Write-Host "Opened Microsoft Edge at: $url"
} else {
  Write-Host "Edge not found. Open in Edge manually: $url"
}
Write-Host "Debug: Press F12 in Edge for DevTools."
