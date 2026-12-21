$devs = Get-PnpDevice -ErrorAction SilentlyContinue
"total: $($devs.Count)"
$devs | Group-Object Class | Sort-Object Count -Descending | Select-Object -First 15 Count, Name | Format-Table -AutoSize | Out-String -Width 120
$devs | Where-Object { $_.FriendlyName -match 'bluetooth' } | Select-Object Status, FriendlyName | Format-Table -AutoSize | Out-String -Width 200
