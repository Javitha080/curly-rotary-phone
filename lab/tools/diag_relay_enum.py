"""Enumerate the diagnostics_relay request surface (read-only probes only).

diagnostics_relay is one of the few rich services reachable on this unactivated
build. This script sends a fixed set of safe request names over the classic
lockdown service and records every response verbatim, including the error shape
for unknown requests. Destructive verbs (Restart/Shutdown/Sleep/ClearNVRAM/
EnableWiFi/DisableWiFi) are deliberately never sent.

    python lab/tools/diag_relay_enum.py
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import sys
import time
import warnings

warnings.filterwarnings("ignore")

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")

# (label, request dict). All read-only or no-op-on-missing-arg.
PROBES: list[tuple[str, dict]] = [
    ("All", {"Request": "All"}),
    ("GetAll", {"Request": "GetAll"}),
    ("Battery", {"Request": "Battery"}),
    ("GasGauge", {"Request": "GasGauge"}),
    ("WiFi", {"Request": "WiFi"}),
    ("NAND", {"Request": "NAND"}),
    ("Cloud", {"Request": "Cloud"}),
    ("Gestalt", {"Request": "Gestalt"}),
    ("MobileGestalt", {"Request": "MobileGestalt",
                       "MobileGestaltKeys": ["ProductType", "BuildVersion", "DeviceClass"]}),
    ("IORegistry:power", {"Request": "IORegistry", "EntryClass": "IOPMPowerSource"}),
    ("IORegistry:wifi", {"Request": "IORegistry", "EntryName": "AppleBCMWLANSkywalkInterface"}),
    # Supported-command probes; unknown names should come back as an error shape.
    ("SupportedCommands", {"Request": "SupportedCommands"}),
    ("CommandList", {"Request": "CommandList"}),
    ("GetSupportedCommands", {"Request": "GetSupportedCommands"}),
    ("ProcessList", {"Request": "ProcessList"}),
    ("KillProcess", {"Request": "KillProcess"}),
    ("DarwinNotification", {"Request": "DarwinNotification"}),
    ("Activation", {"Request": "Activation"}),
    ("ActivationState", {"Request": "ActivationState"}),
    ("BrickState", {"Request": "BrickState"}),
]


def summarize(resp) -> str:
    if not isinstance(resp, dict):
        return repr(resp)[:300]
    keys = list(resp)
    status = resp.get("Status")
    diag = resp.get("Diagnostics")
    inner = ""
    if isinstance(diag, dict):
        inner = f" diag_keys={list(diag)[:8]}"
    return f"keys={keys[:8]} status={status!r}{inner}"


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.diagnostics import DiagnosticsService

    C.ensure_dirs()
    ts = time.strftime("%Y%m%d-%H%M%S")
    out: dict = {"ts": C.now_iso(), "udid": UDID, "probes": {}}

    ld = await create_using_usbmux(serial=UDID, pair_timeout=30)
    ds = DiagnosticsService(ld)
    await asyncio.wait_for(ds.connect(), 20)
    print("[+] diagnostics_relay connected", flush=True)

    for label, req in PROBES:
        try:
            resp = await asyncio.wait_for(ds.service.send_recv_plist(req), 20)
        except Exception as e:  # noqa: BLE001
            print(f"  {label:<20} ERR {type(e).__name__}: {e}", flush=True)
            out["probes"][label] = {"request": req, "error": f"{type(e).__name__}: {e}"}
            # A closed/desynced socket cannot be reused; reconnect for the next probe.
            try:
                await ds.close()
                await asyncio.wait_for(ds.connect(), 20)
            except Exception as e2:  # noqa: BLE001
                print(f"    reconnect failed: {type(e2).__name__}: {e2}", flush=True)
                out["probes"][label]["reconnect"] = f"{type(e2).__name__}: {e2}"
                break
            continue
        print(f"  {label:<20} {summarize(resp)}", flush=True)
        text = json.dumps(resp, default=str) if not isinstance(resp, (bytes, bytearray)) else repr(resp)
        out["probes"][label] = {"request": req, "response": resp if len(text) < 60000 else text[:60000]}
        if len(text) >= 60000:
            out["probes"][label]["truncated_chars"] = len(text)

    try:
        await ds.close()
    except Exception:  # noqa: BLE001
        pass

    p = C.CAPTURES / f"diag-enum-{ts}.json"
    p.write_text(json.dumps(out, indent=1, default=str), encoding="utf-8")
    print(f"[*] wrote {p}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
