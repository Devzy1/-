# Explicitly re-enable one package; no deletion or OS modifications.
param([Parameter(Mandatory=$true)][string]$Package)
$ErrorActionPreference = 'Stop'
if ($Package -notmatch '^[A-Za-z0-9_]+(\.[A-Za-z0-9_]+)+$') { throw 'Неверный формат package ID.' }
if (-not (Get-Command adb -ErrorAction SilentlyContinue)) { throw 'adb не найден.' }
$devices = @(& adb devices | Select-String '^[^\s]+\s+device$')
if ($devices.Count -ne 1) { throw 'Требуется ровно одно авторизованное устройство.' }
Write-Host "Будет выполнено: adb shell pm enable $Package"
$answer = Read-Host 'Подтверждаете включение пакета? Введите YES'
if ($answer -cne 'YES') { Write-Host 'Отменено'; exit 0 }
& adb shell pm enable $Package
if ($LASTEXITCODE -ne 0) { throw 'ADB завершился с ошибкой.' }
