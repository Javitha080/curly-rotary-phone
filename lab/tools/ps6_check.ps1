# ps6_check.ps1 -- list python processes + record6 log growth
Get-CimInstance Win32_Process -Filter "Name like 'python%'" |
  ForEach-Object {
    $c = $_.CommandLine
    if ($c -and $c.Length -gt 170) { $c = $c.Substring(0,170) }
    "{0}  {1}" -f $_.ProcessId, $c
  }
"---"
foreach ($f in @("lab\logs\record6-run.log","lab\logs\record6-syslog.log")) {
  if (Test-Path $f) {
    $i = Get-Item $f
    "{0}  len={1}  mtime={2}" -f $f, $i.Length, $i.LastWriteTime
  } else { "$f  MISSING" }
}
