# Summarize DNS queries, HTTP requests, and TLS SNI in a pcap/pcapng file.
#
#   .\lab\tools\pcap_summary.ps1 -Path lab\captures\device-....pcapng
#   .\lab\tools\pcap_summary.ps1 -Path capture.pcapng -PhoneIp 192.168.8.181
param(
    [Parameter(Mandatory = $true)][string]$Path,
    [string]$PhoneIp
)

$ErrorActionPreference = "Stop"
$tshark = "C:\Program Files\Wireshark\tshark.exe"
if (-not (Test-Path $Path)) { throw "capture not found: $Path" }
if (-not (Test-Path $tshark)) { throw "tshark not found at $tshark" }

$hostFilter = ""
if ($PhoneIp) { $hostFilter = " and ip.addr==$PhoneIp" }

Write-Host "`n===== DNS queries ====="
& $tshark -r $Path -Y "dns.flags.response==0$hostFilter" -T fields `
    -e frame.time -e ip.src -e dns.qry.name 2>$null | Select-Object -First 60

Write-Host "`n===== HTTP requests ====="
& $tshark -r $Path -Y "http.request$hostFilter" -T fields `
    -e frame.time -e ip.src -e ip.dst -e http.host -e http.request.uri -e http.user_agent 2>$null |
    Select-Object -First 60

Write-Host "`n===== TLS SNI ====="
& $tshark -r $Path -Y "tls.handshake.extensions_server_name$hostFilter" -T fields `
    -e frame.time -e ip.src -e ip.dst -e tls.handshake.extensions_server_name 2>$null |
    Select-Object -First 60

Write-Host "`n===== TCP conversations (top 15) ====="
& $tshark -r $Path -q -z conv,tcp 2>$null | Select-Object -First 22

Write-Host "`n[*] packet count:"
& $tshark -r $Path -q -z io,stat,0 2>$null | Select-Object -First 6
