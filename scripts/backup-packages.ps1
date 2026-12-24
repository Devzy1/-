# Export package lists locally, without modifying TV.
$ErrorActionPreference = 'Stop'
if (-not (Get-Command adb -ErrorAction SilentlyContinue)) { throw 'adb не найден в PATH.' }
$devices = @(& adb devices | Select-String '^[^\s]+\s+device$')
if ($devices.Count -ne 1) { throw 'Требуется ровно одно авторизованное ADB-устройство.' }
$dir = Join-Path (Get-Location) 'local-reports'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
& adb shell pm list packages | Set-Content -Encoding utf8 (Join-Path $dir 'all-packages.txt')
& adb shell pm list packages -3 | Set-Content -Encoding utf8 (Join-Path $dir 'third-party-packages.txt')
& adb shell pm list packages -d | Set-Content -Encoding utf8 (Join-Path $dir 'disabled-packages.txt')
Write-Host "Списки сохранены в $dir. Не загружайте личные отчёты в публичный GitHub."
