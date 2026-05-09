# Hochbeet Planer - App Launcher
# Startet die App im App-Modus (ohne Adressleiste) in Edge oder Chrome

$dir  = Split-Path $MyInvocation.MyCommand.Path -Resolve
$file = Join-Path $dir "index.html"
$url  = "file:///" + $file.Replace("\", "/")

$browsers = @(
    "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
    "${env:ProgramFiles}\Microsoft\Edge\Application\msedge.exe",
    "${env:LocalAppData}\Microsoft\Edge\Application\msedge.exe",
    "${env:ProgramFiles}\Google\Chrome\Application\chrome.exe",
    "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
    "${env:LocalAppData}\Google\Chrome\Application\chrome.exe"
)

$browser = $browsers | Where-Object { Test-Path $_ } | Select-Object -First 1

if ($browser) {
    Start-Process $browser "--app=`"$url`" --window-size=1280,820 --window-position=80,40"
} else {
    # Fallback: open in default browser
    Start-Process $file
    Write-Host "Hinweis: Installiere Microsoft Edge oder Google Chrome fur den App-Modus."
}
