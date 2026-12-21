$ErrorActionPreference = 'Continue'
Set-Location 'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch'

if (-not (Test-Path '.git')) { git init 2>&1 | Out-Null }
git config core.longpaths true
$ec = git config user.email
if (-not $ec) { git config user.email "research@localhost"; git config user.name "skip-research" }

Write-Output "== git add -A =="
git add -A 2>&1 | Select-Object -Last 5

Write-Output "== oversized tracked scan (>100 MiB) =="
$big = @()
git ls-files | ForEach-Object {
    try {
        $i = Get-Item -LiteralPath $_ -ErrorAction Stop
        if ($i.Length -gt 104857600) { $big += ,@($_, $i.Length) }
    } catch {}
}
if ($big.Count -gt 0) {
    $big | ForEach-Object { "BIG: $($_[0])  $($_[1])" }
    $paths = $big | ForEach-Object { $_[0] }
    $paths | ForEach-Object { ($_ -replace '\\','/') } | Add-Content -Path '.gitignore' -Encoding utf8
    git rm --cached -q -- @paths 2>&1 | Out-Null
    git add -A 2>&1 | Out-Null
} else {
    Write-Output "none"
}

$tracked = (git ls-files | Measure-Object -Line).Lines
Write-Output "tracked files: $tracked"

Write-Output "== commit =="
git commit -q -m "Activation Lock research: findings, maps, tools, PoCs, evidence extracts" 2>&1 | Select-Object -Last 3

Write-Output "== repo =="
$existing = gh repo view skip-research --json nameWithOwner -q .nameWithOwner 2>$null
if ($existing) {
    Write-Output "exists: $existing"
    git push -q -u origin HEAD 2>&1 | Select-Object -Last 5
} else {
    gh repo create skip-research --private --source . --push 2>&1 | Select-Object -Last 5
}
Write-Output "== done =="
git log --oneline -1
