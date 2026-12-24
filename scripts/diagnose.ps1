# Read-only ADB diagnostics. No changes to the TV.
$ErrorActionPreference = 'Stop'
if (-not (Get-Command adb -ErrorAction SilentlyContinue)) {
  throw 'adb не найден. Установите Android SDK Platform-Tools и добавьте adb в PATH.'
}
& adb devices -l
$devices = @(& adb devices | Select-String '^[^\s]+\s+device$')
if ($devices.Count -ne 1) {
  throw 'Требуется ровно одно авторизованное устройство со статусом device.'
}
Write-Host '=== Данные Android TV (только чтение) ==='
foreach ($key in @('ro.product.manufacturer','ro.product.model','ro.build.version.release','ro.build.version.sdk','ro.build.display.id')) {
  $value = (& adb shell getprop $key) -join ''
  Write-Host "${key}: $value"
}
Write-Host 'Команды изменения настроек не выполнялись.'
