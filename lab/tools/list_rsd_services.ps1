$j = Get-Content -LiteralPath 'lab\snapshots\rsd-info-20261208-182959.json' -Raw | ConvertFrom-Json
$j.Services.PSObject.Properties.Name | Sort-Object
