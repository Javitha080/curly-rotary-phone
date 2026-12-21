# Captive-Portal WebKit Harness (Track 3, Agent C)

Raises the iOS Setup-Assistant captive-portal WebKit sheet on demand, serves
attacker-controlled HTML into it, and instruments the run so you can prove four
things in order: the sheet fired, our page loaded, JS executed, and a chosen
WebKit bug crashed the WebContent process.

The sheet is the only pre-activation code-execution surface on this device that
is driven by the network rather than by a paired host. Nothing else at Hello can
be handed a document to parse.

This is a **delivery harness, not an exploit**. It delivers pages; C1's CVE work
supplies what the pages do.

## Status vs the spec's gate

| Tier | Criterion | Status here |
|---|---|---|
| AT1 | `captive.apple.com` resolves to the harness from a 2nd client | **ready** (`--verify` proves local mechanics) |
| AT2 | HTTP probe from the phone's IP in the log | **ready** (auto) |
| AT3 | sheet visible (operator) | **ready** (manual) |
| AT4 | beacon from the sheet's WebContent | **ready** (auto) |
| AT5 | capability report (UA, WASM, timings) | **ready** (auto) |
| AT6 | crash page crashes WebContent | **ready — C1 filed** (`cve/c1-classification.md`, page `pages/crash-132515.html`) |
| AT7 | C1's exploit slot runs, oracle fires | **staged — (a)-class filed** (`cve/fixsites-at7.md`, payload `pages/exploit.html`, CVE-2026-145377) — run after AT6; flip `CRASH_PAGE=null` first |

**Honest gate note (spec §12).** The 27.3 set (APPLE-SA-150141, 137 entries) is
extracted in `cve/activation-relevance.md` §9 and ~24 WebKit RCE entries map to
the `setup-web` channel. The gate is now filed: C1 confirmed a
JIT-less-reachable WebKit memory bug (CVE-2026-132515, layout-path stack
overflow — `cve/c1-classification.md`) and a JIT-less **(a)-class** candidate
with public fix-site mechanics (CVE-2026-145377, paint-walk UAF —
`cve/fixsites-at7.md`, which also carries the JIT-reachability classification
for the whole matched set). AT1–AT5 are proven live; AT6/AT7 are staged
against those two files.

`pages/exploit.html` and `pages/crash-<name>.html` are **C1's files** — this
harness never writes them (spec §12). `/exploit` serves an unmistakable
"slot empty" marker until C1 drops a payload; `/crash/<name>` 404s until C1
adds `pages/crash-<name>.html`.

## Modes

**Mode A (preferred)** — this host is the AP, DHCP server and DNS server. We
control DHCP option 114 (RFC 8910) and every DNS answer, so detection is
deterministic. Cost: the phone leaves `192.168.8.x` for the hosted subnet
(`192.168.137.x`); anything hardcoding `.102`/`.108` breaks, and Track 2 pauses
while the phone is on the rogue AP.

**Mode B (fallback)** — in-path on the existing LAN. ARP-spoof the gateway so
the phone's off-subnet traffic transits us, intercept DNS for the captive names
only, forward everything else to the real resolver. The phone keeps its address
and the LAN position survives.

**Decision rule (spec §4):** probe the adapter first — hosted-network support →
Mode A; otherwise → Mode B, and if raw ARP send fails, fall back to a dongle or
declare the track blocked. `--mode auto` runs this probe. On this host (Ethernet
only, no Wi-Fi adapter per `lab/README.md`) the probe returns **Mode B**.

## How iOS decides to show the sheet

1. **DNS must answer.** An NXDOMAIN probe reads as "no internet," not "captive."
   Never NXDOMAIN a captive name.
2. **The detect body must not contain `Success`.** The canonical positive body is
   `<HTML><HEAD><TITLE>Success</TITLE></HEAD><BODY>Success</BODY></HTML>`.
   Anything else (or a 302) reads as captive. We serve
   `<HTML><BODY>Captive</BODY></HTML>`.
3. **A failed HTTPS probe is itself a trigger.** Serve nothing on `:443` and let
   the TLS handshake fail — do not forge a certificate (spec §12).

## Components

```
lab/tools/portal/
  portal.py        main entry, mode switch, orchestrator, tier monitor
  dns_spoof.py     hand-parsed UDP 53 responder (Mode A bind / Mode B L2 sniff)
  http_server.py   endpoint router + JSONL request log
  arp_spoof.py     Mode B only; Npcap/scapy raw send
  dhcp_server.py   Mode A only; DHCP + option 114  (spec gap-fill)
  revert.py        one-command teardown + §10 re-verification
  pages/portal.html        the delivery page   (spec gap-fill)
  pages/capability.html    standalone capability probe
  pages/beacon.html        manual JS beacon test page
  pages/crash-TEMPLATE.html  template for C1's crash pages
  README.md
```

Logs: `lab/logs/portal-<ts>.jsonl` (one JSON object per request),
`lab/logs/portal-<ts>.log` (human), `lab/logs/portal-<ts>-syslog.txt`.

### Two spec notes filled in here

* The spec's component list omits the **delivery page** but §6/§7 both reference
  `GET /portal`; it lives at `pages/portal.html`.
* The spec requires **DHCP option 114** in Mode A but lists no DHCP component;
  `dhcp_server.py` is it. Option 114 defaults to `http://<our-ip>/portal` (the
  spec's "same URL"); pass `--opt114-url http://<our-ip>/captive-portal` for
  strict RFC 8910 semantics (option 114 = the JSON API endpoint).

### A deviation from the spec's assumption

The spec says hand-parse DNS "because `dnslib` and `scapy` are almost certainly
absent." Per `lab/README.md`, **scapy 2.8.0 and dnspython are already installed**
in the main Python 3.14 interpreter (pypi is blocked only for *new* installs).
DNS **parsing is still hand-rolled with `struct`** (no dnslib), as specified;
scapy is used only for Mode B's layer-2 send/sniff, which is the only reliable
way to intercept DNS in-path — the same mechanism the lab's tested
`arp_mitm.py` uses.

## Usage

```powershell
# local mechanics check (no phone, no AP) — proves AT1 DNS+detect behave
python lab/tools/portal/portal.py --verify

# HTTP endpoint selftest only (no admin needed; binds 127.0.0.1:8080)
python lab/tools/portal/portal.py --selftest

# Mode B (the realistic path on this host): decide nothing, run in-path
python lab/tools/portal/portal.py --mode B --phone 192.168.8.108 `
    --gateway 192.168.8.1 --resolver 192.168.8.1 --iface Ethernet

# Mode A (needs a hosted-network adapter + admin for :80/:53/:67)
python lab/tools/portal/portal.py --mode A --subnet 192.168.137.0/24

# teardown + re-verify (idempotent)
python lab/tools/portal/revert.py --gateway 192.168.8.1 --phone 192.168.8.108
```

`:80` and `:53` require **admin**. The `--selftest` path binds high ports so it
runs unprivileged.

## Trigger procedure (spec §9)

1. Start the harness. Confirm AT1 from a laptop on the same network.
2. Bring the phone to the Hello screen.
3. Mode A: operator joins the harness SSID from the Hello Wi-Fi picker.
   Mode B: the harness starts `arp_spoof.py` itself.
4. If no probe within 60 s, force re-evaluation in order: re-tap the joined
   network → toggle Wi-Fi off/on → forget and rejoin.
5. Operator must **not** tap Done on the sheet (Done closes it, we lose context).
6. Watch for AT2, then AT3.

## Logging schema (spec §8)

```json
{"ts":"...","src":"192.168.8.108","method":"GET","path":"/beacon",
 "ua":"...","stage":"pre","cve":null,"note":"","mode":"B","query":"...","status":200}
```

A separate channel captures USB syslog filtered to `SpringBoard`,
`CaptiveNetworkSupport`, `CaptivePortal`, `WebKit`, `backboardd`, `ReportCrash`.
Crash detection greps for `WebContent`, `SIGSEGV`, `EXC_BAD_ACCESS`,
`ReportCrash`, `jetsam` (AT6). A `backboardd` respring is a hard signal — the
watcher prints it; look at the screen.

## What C1 must drop in

* `pages/exploit.html` — the payload slot. The harness never edits it. The
  delivery page embeds it in a sandboxed iframe after 1.5 s and fires
  `/beacon?stage=exploit-slot` so AT7 is attributable.
* `pages/crash-<name>.html` — one page per candidate, copied from
  `pages/crash-TEMPLATE.html`: self-contained, deterministic (no timing), a
  `data-cve` attribute, and a `/beacon?stage=pre` fired **immediately before**
  the trigger so a WebContent crash in syslog is attributable.

## Failure modes (spec §11)

| Symptom | Cause | Response |
|---|---|---|
| No probe at all | DNS not answered, or phone cached a validated state | verify AT1; force re-eval; **never NXDOMAIN** |
| Probe, no sheet | body contained `Success`, or 200 empty | fix body; check `Content-Length` |
| Sheet closes instantly | redirect, or page took >~10 s | single document; serve in <200 ms |
| "Cannot Open Page" | our page 500'd | check the log; probe path ≠ portal path |
| Sheet but no beacon | JS blocked / CSP | no CSP header; use Image beacons |
| Beacon but no capability | `WebAssembly` threw | every probe is wrapped in try/catch |
| Crash then respring to Hello | expected | nothing to do; re-run |
| Phone drops off | Mode A subnet wrong, or ARP poisoned its own gateway | revert, re-measure, retry |

## Revert (spec §10)

`revert.py` flushes the poisoned ARP entries, re-measures the phone's address
(**never assumes it kept `.102`**), re-verifies `ProductVersion`,
`BuildVersion`, `ActivationState`, `BrickState` against `lab/device-info.json`,
and confirms `62078` / `57498` are reachable again. AT3–AT7 must not leave the
device in a modified state — a sheet left open is not a modification; a prefs
write would be, and there are none.

## Honest ceiling (spec §14)

A successful AT7 gives JS running inside a captive-portal WebContent process —
a foothold in a *sandboxed renderer* with no filesystem write, no exec, no
install channel. Stage 2 (escaping it) needs a binary to run, so stage 1 must
eventually deliver more than JS. The value of this track is that it is the only
surface where the device parses our bytes with a memory-unsafe parser and no
pairing. Worth a week. Not worth two.
