$p = 'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\ipsw-24B156'
Get-ChildItem -LiteralPath $p -Force | ForEach-Object { "{0}  {1}  {2}" -f $_.Mode, $_.Length, $_.Name }
Write-Output '--- recursive depth 2 ---'
Get-ChildItem -LiteralPath $p -Force -Recurse -Depth 2 -ErrorAction SilentlyContinue | Select-Object -First 60 | ForEach-Object { $_.FullName.Substring($p.Length + 1) }
