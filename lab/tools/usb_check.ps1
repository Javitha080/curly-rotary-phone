$devs = Get-PnpDevice -PresentOnly | Where-Object { $_.InstanceId -match 'VID_05AC' }
if (-not $devs) { Write-Output 'NO_APPLE_USB_DEVICE' } else {
  $devs | ForEach-Object {
    "{0} | {1} | {2} | {3}" -f $_.Status, $_.Class, $_.FriendlyName, $_.InstanceId
  }
}
Write-Output '=== usbmuxd service ==='
Get-Service -Name 'Apple Mobile Device Service' -ErrorAction SilentlyContinue | ForEach-Object { "{0} | {1}" -f $_.Status, $_.Name }
Write-Output '=== usbmuxd process ==='
Get-Process -Name 'AppleMobileDeviceService' -ErrorAction SilentlyContinue | ForEach-Object { "{0} PID={1}" -f $_.ProcessName, $_.Id }
