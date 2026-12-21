# Lab — tools and procedure

A working lab for the iPhone 12 (A14, iOS 27.2.1) on this PC's LAN. The tools
answer questions with measurements: where the phone is, what it fetches, what
its daemons log, what AFC actually permits, and what the activation protocol
returns.

Everything here runs against the operator's own phone and own network. Nothing
in this folder modifies tool source. Evidence lands in `lab/logs`,
`lab/captures`, `lab/snapshots`, `lab/pulled`.

## Requirements

| Component | Status on this PC |
|---|---|
| Python 3.14 | installed; Flask, requests, dnspython, scapy 2.8.0, zeroconf 0.154.0, beautifulsoup4 4.15.0 |
| pymobiledevice3 | 11.70.0 in the main interpreter |
| pymobiledevice3 10.8.1 | installed under `lab/venv-pmd3-10` (ApplePie-era client) |
| Npcap | running (`npcap` service) |
| Wireshark CLI | `C:\Program Files\Wireshark\tshark.exe`, `dumpcap.exe` |
| Apple Mobile Device Service | running |

Run commands from the workspace root. All paths below are relative to it.

## Quick start

```powershell
# 1. find the phone and what it advertises
python lab/tools/net_recon.py --phone 192.168.8.108 --mdns 5

# 2. snapshot identity + activation state
python lab/tools/lockdown_snapshot.py --redact

# 3. serve payloads with full request logging
python lab/tools/http_payload_server.py --port 8001

# 4. watch the device's own traffic while it runs
python lab/tools/pcap_device.py --duration 30 --out lab/captures/session.pcapng

# 5. syslog with a process filter
python lab/tools/syslog_capture.py --duration 30 --process afc,sandboxd,bookassetd

# 6. AFC operations
python lab/tools/afc_tool.py ls /Downloads
python lab/tools/afc_tool.py stat /Downloads/downloads.28.sqlitedb

# 7. run the documented activation probe with identity injected
python lab/tools/activation_probe.py --script extract_randomness.py

# 8. check the build against NVD, CISA KEV, GitHub, and Apple
python lab/tools/advisory_intel.py --cve CVE-2026-111497 --apple https://support.apple.com/en-us/149715

# 9. reproduce the online activation stages (read-only up to drmHandshake)
python lab/tools/albert_probe.py

# 10. probe the R1nderPest payload service with synthetic identifiers
python lab/tools/r1nder_service_probe.py --compare
```

## Tools

### `net_recon.py` — where is the phone

ARP sweep of the local /24 (Scapy, falls back to ping + `arp -a`), MAC vendor
lookup, mDNS browse of `_apple-mobdev2`, `_companion-link`, `_rdlink`,
`_airplay`, `_raop`, `_device-info`, and a TCP probe of iOS ports (62078
lockdown, 7000/49152 AirPlay, 5353, 80, 443). Candidates are ranked by mDNS
presence, port state, Apple OUI, and locally-administered MAC.

```powershell
python lab/tools/net_recon.py
python lab/tools/net_recon.py --cidr 192.168.8.0/24 --no-ports
```

Saves `lab/snapshots/net-<stamp>.json`; later tools read the newest file for a
default phone IP.

Note: iOS uses a private Wi-Fi address by default. The LAN MAC
(`2e:7c:27:…`) differs from the hardware `WiFiAddress` (`94:5c:9a:…`) in the
lockdown snapshot. Identify the phone by mDNS/ports, not by MAC alone.

### `http_payload_server.py` — what the phone fetches

Flask server that serves `lab/payloads` and records every request:
timestamp, client IP, method, path, query, full headers, body length, body
hash, and a body preview. Two logs per run: `lab/logs/http-*.jsonl` (machine)
and `lab/logs/http-*.log` (human).

```powershell
python lab/tools/http_payload_server.py --port 8001
python lab/tools/http_payload_server.py --selftest   # proves logging works, then exits
```

`GET /__ping` returns JSON without touching the payload directory. Point
ApplePie/R1nderPest-style stage URLs at `http://<PC-LAN-IP>:8001/...` to see
whether the device requests them.

Windows Firewall: an inbound rule for TCP 8001 named `ApplePie` already exists.

### `pcap_device.py` — the phone's own packets

`pcapd` is one of the eight services exposed before activation, so this works
while the phone is at the hello screen. Captures to pcapng with process
metadata; no Wi-Fi monitor mode, no ARP spoofing, no router access.

```powershell
python lab/tools/pcap_device.py --duration 30
python lab/tools/pcap_device.py --duration 30 --process mobileactivationd
python lab/tools/pcap_device.py --duration 30 --interface en0
python lab/tools/pcap_device.py --duration 35 --out lab/captures/activation.pcapng `
  --trigger "python lab/tools/activation_probe.py --script extract_randomness.py" `
  --trigger-delay 3
```

Output: `lab/captures/device-*.pcapng`, plus a per-process/per-interface
summary. Read it with `pcap_summary.ps1` or Wireshark.

`--trigger` runs a command inside the capture process, after `--trigger-delay`
seconds. Use it instead of launching the capture and the probe from two shells:
paths containing spaces (this workspace is under `icloud skip`) are not
re-quoted, so two-process orchestration can split the output path.

Measured: a capture during `ping` recorded 24 packets, including all six ICMP
request/reply pairs. A capture during `extract_randomness.py` recorded 21
packets and no Apple-bound DNS or TLS; the only query was mDNS
`_dosvc._tcp.local`. The phone's activation traffic is USB.

### `syslog_capture.py` — what the daemons say

Streams `syslog_relay` for a bounded duration. Every entry goes to
`lab/logs/syslog-*.jsonl`; the console shows only matches. Default exclusion
is `bluetoothd`, which otherwise floods the stream.

```powershell
python lab/tools/syslog_capture.py --duration 30 --process afc,sandboxd,bookassetd
python lab/tools/syslog_capture.py --duration 20 --grep "AFC" --console-all
python lab/tools/syslog_capture.py --duration 20 --process mobileactivationd,trustd
python lab/tools/syslog_capture.py --duration 30 --process mobileactivationd,afc,sandboxd `
  --trigger "python lab/tools/activation_probe.py --script extract_randomness.py" `
  --trigger-delay 2
```

`--trigger` runs a probe mid-capture in the same process. This is how the AFC
gate and the layer-6 rejection were captured:

```
Evaluating __AFCActivationStateAllowsOperationOnPath(<private>)
Setting error result -1, 0xE800400A  (AppleFileConduit/server.c:2278)
AFCProcessFileRefWrite -> Setting error result -1, 0xE8004002  (afc.c:116)
```

and:

```
MA: handle_activate: Activation State: Unactivated
MA: Failed to validate activation record with factory certificates.
    NSUnderlyingError=... "Invalid IMEI/MEID."
```

Syslog echoes the activation record (serial/UDID/token). Treat the JSONL logs as
sensitive.

### `afc_tool.py` — file service, with explicit results

One operation per invocation, fresh connection, hard timeout. Reports the
device's answer instead of hiding it.

```powershell
python lab/tools/afc_tool.py ls /
python lab/tools/afc_tool.py ls /Downloads
python lab/tools/afc_tool.py read /Books/MetadataStore
python lab/tools/afc_tool.py write /Downloads/probe.bin "hello"
python lab/tools/afc_tool.py push local.bin /Downloads/local.bin
python lab/tools/afc_tool.py rm /Downloads/probe.bin
python lab/tools/afc_tool.py rename /Downloads/a.bin /Downloads/b.bin
python lab/tools/afc_tool.py mkdir /Downloads/probe-dir
```

Measured on this phone with both 11.70.0 and 10.8.1: the file is created,
content write fails (`ConnectionTerminatedError` / `failed to write last
chunk`), `rename`/`rm` return `PERM_DENIED`, `mkdir` returns `MAKE_DIR …
PERM_DENIED`, and the downloads DB/WAL read returns `AFC status
UNKNOWN_ERROR`. `/DCIM` and `/Books` behave the same.

The device's syslog names the gate: the file is opened/created, then
`__AFCActivationStateAllowsOperationOnPath` fails with `0xE800400A`
(`AppleFileConduit/server.c:2278`), followed by `0xE8004002` (`afc.c:116`).
This is an activation-state policy, not file protection
(`protectionClass=4`, `minProtectionClass=3`, `enforced=0`). The AFC surface is
list/stat plus zero-byte file creation; a payload cannot be deployed.

### `lockdown_snapshot.py` — identity and activation fields

Dumps the full lockdown dictionary to `lab/snapshots/lockdown-*.json` and
prints the fields that matter for activation: `ActivationState`, `BrickState`,
`FusingStatus`, baseband version/status/ticket version, SIM state, region,
UDID/serial/IMEI, Wi-Fi/Bluetooth addresses, and `SKeyStatus`/`SKeyHash`.

```powershell
python lab/tools/lockdown_snapshot.py --redact
```

### `activation_probe.py` — run the notes' probes

Injects `TARGET_UDID`, `TARGET_SERIAL`, `TARGET_IMEI` from the live device
(fallback: `lab/device-info.json`) and runs a script from
`ios-activation-protocol-notes-main/.../scripts`, teeing output to
`lab/logs/activation-*.log`.

```powershell
python lab/tools/activation_probe.py --list
python lab/tools/activation_probe.py --script service_surface.py
python lab/tools/activation_probe.py --script extract_randomness.py
python lab/tools/activation_probe.py --script record_matrix.py -- structure
```

The notes scripts do not write to the device; the phone stays `Unactivated`.

### `albert_probe.py` — the online activation stages, measured

Reproduces the four stages of `tr4mpass/src/activation/session_online.c` against the phone and
Albert, and records what each one returns:

1. `CreateTunnel1SessionInfoRequest` (device)
2. `POST` the session plist to `albert.apple.com/deviceservices/drmHandshake`
3. `CreateTunnel1ActivationInfoRequest` (device)
4. optional `POST` the activation info to `/deviceActivation`

```powershell
python lab/tools/albert_probe.py
python lab/tools/albert_probe.py --post-activation
```

Stage 4 is opt-in. Measured 2026-12-07: stage 1 OK (46 KB session blob), stage 2 HTTP 200
(1 352 B, real `FDRBlob`/`SUInfo`/`serverKP`), stage 3 OK (`FairPlayCertChain`,
`ActivationRandomness`), stage 4 HTTP 200 with a 43 360 B `application/x-buddyml` Setup Assistant
document — not an activation record. The DRM handshake is **not** refused on a locked device; the
record is withheld one stage later, by Apple. The saved JSON (`lab/snapshots/albert-probe-*.json`)
records status codes, lengths and top-level keys only — not the session blob. This is the same
flow as `tr4mpass --activate-only`, without building the C project.

### `r1nder_service_probe.py` — what the payload service actually returns

Read-only probe of the R1nderPest endpoint (`new_r1nderpest.py:1023`). It sends **synthetic**
serial/GUID values, never the phone's, and reports status, the `debug` path, and the three stage
URLs:

```powershell
python lab/tools/r1nder_service_probe.py
python lab/tools/r1nder_service_probe.py --version 27.2.1 --version 26.1 --version 18.7.2
python lab/tools/r1nder_service_probe.py --compare
```

`--compare` requests stage 1 twice with two identities and diffs the stored
`MobileGestalt.plist`. Measured 2026-12-07: `27.2.1` returns HTTP 500 `Plist not found`; `26.1`
and `18.7.2` return links; the stage-1 plist is **byte-identical** between identities
(`sha256 4ab52842…`). The changing URL hash is obfuscation, not personalisation. The archive
hash itself can differ only because the server rewrites the ZIP's DOS timestamp.

### `advisory_intel.py` — is this build exposed?

Queries NVD API 2.0 for each CVE (a CVE is *verified* only if NVD returns it),
adds CISA KEV, GitHub's Advisory API (GHSA IDs, package ranges), and optionally
Apple security-content pages. It compares the fix versions with the iOS version
in the newest lockdown snapshot. Output: `lab/advisories/advisory-<stamp>.md`
and `.json`; raw responses under `lab/advisories/raw/`.

```powershell
python lab/tools/advisory_intel.py --cve CVE-2026-111497 `
  --apple https://support.apple.com/en-us/149715
python lab/tools/advisory_intel.py --cve "CVE-2026-86950,CVE-2026-20700" --no-ghsa
python lab/tools/advisory_intel.py --keyword "iOS 27" --max 20
```

Measured 2026-12-07: 11 CVEs checked, all fixed on 27.2.1; `CVE-2026-111497`
(Brotli, CVSS 9.2, KEV) is fixed by 27.2.1 specifically. Full analysis:
`docs/09-ios27-advisory-landscape.md`.

NVD without a key allows ~5 requests per 30 s (default delay 6.5 s); GitHub
allows 60 requests per hour unauthenticated (7-day cache). `--refresh` bypasses
the caches; `--no-kev` and `--no-ghsa` skip those sources.

### `pcap_lan.ps1` — PC-side LAN capture

Wraps `tshark` on the Ethernet interface with a `host <phone>` filter.

```powershell
.\lab\tools\pcap_lan.ps1 -PhoneIp 192.168.8.108 -Seconds 60
.\lab\tools\pcap_lan.ps1 -Seconds 30 -DisplayFilter "dns or http or icmp"
```

The PC only sees LAN traffic addressed to or from itself. To see the phone's
full conversation with the router, either use `pcap_device.py` (on-device) or
the ARP tool below. The default display filter includes `icmp`; without it, a
ping test looks like an empty capture.

### `pcap_summary.ps1` — offline conversation summary

Prints DNS queries, HTTP requests, TLS SNI, top TCP conversations, and packet
count from any capture.

```powershell
.\lab\tools\pcap_summary.ps1 -Path lab\captures\device-20261207-....pcapng
```

### `arp_mitm.py` — optional LAN MITM

Poisons phone↔gateway ARP so the PC sits in the path, enables IPv4 forwarding,
and restores the real mappings and original forwarding state on Ctrl+C. Needs
Npcap and an elevated shell. Use only on your own network.

```powershell
python lab/tools/arp_mitm.py --target 192.168.8.108 --dry-run
python lab/tools/arp_mitm.py --target 192.168.8.108
# second shell:
.\lab\tools\pcap_lan.ps1 -PhoneIp 192.168.8.108 -Seconds 60
```

Measured dry run: interface resolved, our MAC `14:da:e9:ef:f5:67`, target
`<WIFI_ADDRESS>`, gateway `192.168.8.1` / `d8:d8:66:4f:55:00`, forwarding
`Disabled`. The shell was not elevated (`admin: False`), so no poisoning was
attempted. The tool falls back to the default route when Scapy reports
`0.0.0.0` as the gateway for an on-link target.

If forwarding cannot be enabled, the tool refuses to poison (traffic would be
dropped). The restore path runs even on interrupt.

## Evidence layout

| Folder | Contents |
|---|---|
| `lab/logs/` | HTTP JSONL + text, syslog JSONL, activation runs, ARP poison log |
| `lab/captures/` | pcapng from `pcapd` and LAN captures |
| `lab/snapshots/` | lockdown dictionaries, net recon results |
| `lab/advisories/` | NVD/KEV/GHSA/Apple raw responses and reports |
| `lab/pulled/` | files successfully read over AFC |
| `lab/payloads/` | files the HTTP server serves |
| `lab/session-2026-12-07.md` | chronological probe record |

Identifiers (UDID, serial, IMEI, account mask) appear in snapshots and logs.
Do not publish this folder.

## What the lab can and cannot answer

It can answer:

- Is the phone reachable, and what does it advertise?
- Does the phone request a payload URL, and with what user agent/headers?
- What does `mobileactivationd`, `afc`, `bookassetd`, or `sandboxd` log at the
  moment of an operation?
- Which activation layer rejects a record, with the exact error string?
- What AFC operations does 27.2.1 permit?
- Is this build at or above the fix for a given CVE, and is it the newest
  signed firmware for the model?

It cannot answer:

- How to obtain an Apple-signed V2 baseband ticket bound to this IMEI/MEID.
  Layer 6 is enforced by Apple's signature, not by a local flag or file.
- How to remove Find My / Activation Lock without the account holder or Apple
  Support with proof of purchase.

No capture, spoof, or file-write in this lab produces that ticket. Treat any
claim otherwise as false.
