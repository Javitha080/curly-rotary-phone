# Capture phone traffic on the PC's LAN interface with tshark.
# Run elevated. Find interfaces with: & "C:\Program Files\Wireshark\tshark.exe" -D
#
#   .\lab\tools\pcap_lan.ps1 -PhoneIp 192.168.8.181 -Seconds 60
#   .\lab\tools\pcap_lan.ps1 -Seconds 30 -DisplayFilter "dns or http"
#
# Without -PhoneIp, the newest lab\snapshots\net-*.json candidate is used.
param(
    [string]$PhoneIp,
    [int]$Seconds = 60,
    [string]$Out,
    [string]$DisplayFilter = "dns or http or tls.handshake.extensions_server_name or icmp",
    [string]$Interface
)

$ErrorActionPreference = "Stop"
$lab = Split-Path -Parent $PSScriptRoot
$captures = Join-Path $lab "captures"
if (-not (Test-Path $captures)) { New-Item -ItemType Directory -Path $captures | Out-Null }

if (-not $PhoneIp) {
    $snap = Get-ChildItem (Join-Path $lab "snapshots\net-*.json") -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($snap) {
        $data = Get-Content $snap.FullName -Raw | ConvertFrom-Json
        if ($data.candidates -and $data.candidates.Count -gt 0) { $PhoneIp = $data.candidates[0].ip }
    }
}
if (-not $PhoneIp) { throw "No phone IP; pass -PhoneIp or run net_recon.py first" }

if (-not $Out) {
    $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $Out = Join-Path $captures "lan-$stamp.pcapng"
}

$tshark = "C:\Program Files\Wireshark\tshark.exe"
if (-not (Test-Path $tshark)) { throw "tshark not found at $tshark" }

if (-not $Interface) {
    $line = & $tshark -D 2>&1 | Select-String -Pattern "\(Ethernet\)" | Select-Object -First 1
    if (-not $line) { throw "No Ethernet interface found; run: & `"$tshark`" -D" }
    $Interface = ($line.ToString() -split '\.')[0].Trim()
}

Write-Host "[*] interface=$Interface phone=$PhoneIp seconds=$Seconds"
Write-Host "[*] output=$Out"
& $tshark -i $Interface -f "host $PhoneIp" -a "duration:$Seconds" -w $Out -q
if ($LASTEXITCODE -ne 0) { throw "tshark capture failed with $LASTEXITCODE" }

Write-Host "[*] captured $((Get-Item $Out).Length) bytes"
Write-Host "[*] matching packets:"
& $tshark -r $Out -Y $DisplayFilter -T fields -e frame.time -e ip.src -e ip.dst -e _ws.col.Protocol -e _ws.col.Info 2>$null |
    Select-Object -First 40
Write-Host "[*] open in Wireshark: $Out"
