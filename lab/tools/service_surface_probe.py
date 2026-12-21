"""Read-only surface probe for the remaining pre-activation services.

Two services are still reachable while the device is `Unactivated`:

  com.apple.mobile.diagnostics_relay   plist request/response
  com.apple.mobile.heartbeat           Marco/Polo keep-alive

This tool enumerates the diagnostics relay's read-only actions and the
MobileGestalt keys that describe baseband / ticket / activation state, then
records the heartbeat messages. Every diagnostics request gets a fresh
service connection. Destructive actions (Restart, Shutdown, Sleep, Purge,
NANDTask) are deliberately not sent. Activation state is re-read after each
request and printed if it ever changes.

Usage:
    python lab/tools/service_surface_probe.py
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

RELAY = "com.apple.mobile.diagnostics_relay"
OLD_RELAY = "com.apple.iosdiagnostics.relay"
HEARTBEAT = "com.apple.mobile.heartbeat"

MG_KEYS = [
    "BuildVersion",
    "ProductVersion",
    "ProductType",
    "DeviceClass",
    "InDiagnosticsMode",
    "BasebandKeyHashInformation",
    "BasebandSkeyId",
    "BasebandStatus",
    "BasebandChipId",
    "ActivationProtocol",
    "NVRAMDictionary",
    "FusingStatus",
    "ProductionSOC",
    "HasBaseband",
    "UniqueDeviceID",
    "SerialNumber",
    "InternationalMobileEquipmentIdentity",
    "MobileEquipmentIdentifier",
]

# Read-only actions only. See module docstring.
RELAY_CASES: list[tuple[str, dict]] = [
    ("All", {"Request": "All"}),
    ("Battery", {"Request": "Battery"}),
    ("EnhancedBattery", {"Request": "EnhancedBattery"}),
    ("Power", {"Request": "Power"}),
    ("DiagnosticInformation", {"Request": "DiagnosticInformation"}),
    ("Diagnostics", {"Request": "Diagnostics"}),
    ("MobileGestalt", {"Request": "MobileGestalt", "MobileGestaltKeys": MG_KEYS}),
    ("IORegistry:IODeviceTree:chosen",
     {"Request": "IORegistry", "CurrentPlane": "IODeviceTree", "EntryName": "chosen"}),
    ("IORegistry:IODeviceTree:options",
     {"Request": "IORegistry", "CurrentPlane": "IODeviceTree", "EntryName": "options"}),
    ("IORegistry:IOService:IOPlatformExpertDevice",
     {"Request": "IORegistry", "CurrentPlane": "IOService",
      "EntryClass": "IOPlatformExpertDevice"}),
    ("NVRAM", {"Request": "NVRAM"}),
    ("Unknown:Connections", {"Request": "Connections"}),
]


def summarize_response(resp) -> dict:
    if not isinstance(resp, dict):
        return {"type": type(resp).__name__, "repr": repr(resp)[:400]}
    out = {"keys": sorted(resp.keys()), "status": resp.get("Status")}
    diag = resp.get("Diagnostics")
    if isinstance(diag, dict):
        out["diagnostics_keys"] = sorted(diag.keys())
        out["diagnostics"] = diag
    else:
        out["diagnostics"] = diag
    return out


async def read_state(ld) -> dict:
    out = {}
    for key in ("ActivationState", "BrickState"):
        try:
            out[key] = await asyncio.wait_for(ld.get_value(key=key), timeout=8)
        except Exception as exc:  # noqa: BLE001
            out[key] = f"<{type(exc).__name__}: {exc}>"
    return out


async def one_relay(ld, service_name: str, label: str, payload: dict) -> dict:
    started = time.monotonic()
    row: dict = {"label": label, "service": service_name, "request": payload}
    svc = None
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(service_name), timeout=15)
        resp = await asyncio.wait_for(svc.send_recv_plist(payload), timeout=25)
        row.update({"ok": True, "elapsed": round(time.monotonic() - started, 2),
                    "response": summarize_response(resp)})
    except Exception as exc:  # noqa: BLE001
        row.update({"ok": False, "elapsed": round(time.monotonic() - started, 2),
                    "error": f"{type(exc).__name__}: {exc}"})
    finally:
        if svc is not None:
            try:
                await svc.close()
            except Exception:
                pass
    return row


async def heartbeat_pass(ld, count: int = 3) -> list[dict]:
    rows: list[dict] = []
    svc = None
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(HEARTBEAT), timeout=15)
        for i in range(count):
            try:
                msg = await asyncio.wait_for(svc.recv_plist(), timeout=10)
            except asyncio.TimeoutError:
                rows.append({"i": i, "recv": "timeout"})
                break
            rows.append({"i": i, "recv": msg})
            if isinstance(msg, dict) and msg.get("Command") == "Marco":
                try:
                    await asyncio.wait_for(svc.send_plist({"Command": "Polo"}), timeout=5)
                    rows[-1]["polo"] = "sent"
                except Exception as exc:  # noqa: BLE001
                    rows[-1]["polo"] = f"{type(exc).__name__}: {exc}"
    except Exception as exc:  # noqa: BLE001
        rows.append({"error": f"{type(exc).__name__}: {exc}"})
    finally:
        if svc is not None:
            try:
                await svc.close()
            except Exception:
                pass
    return rows


async def amain() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    ld = await create_using_usbmux()
    evidence: dict = {"initial": None, "relay": [], "heartbeat": [], "final": None}
    try:
        evidence["initial"] = await read_state(ld)
        print(f"[*] initial state: {evidence['initial']}")

        relay_name = RELAY
        for label, payload in RELAY_CASES:
            row = await one_relay(ld, relay_name, label, payload)
            evidence["relay"].append(row)
            if row["ok"]:
                resp = row["response"]
                print(f"  {label:<42} OK  status={resp.get('status')!r} "
                      f"keys={resp.get('keys')} diag={resp.get('diagnostics_keys')}")
            else:
                print(f"  {label:<42} ERR {row['error'][:150]}")
                if relay_name == RELAY and ("StartService" in row["error"] or "InvalidService" in row["error"]):
                    print(f"[*] retrying with legacy relay name {OLD_RELAY}")
                    relay_name = OLD_RELAY
            state = await read_state(ld)
            if state != evidence["initial"]:
                print(f"[!] STATE CHANGED: {state}")
                evidence["relay"][-1]["state"] = state
                evidence["final"] = state
                break

        print("[*] heartbeat pass")
        evidence["heartbeat"] = await heartbeat_pass(ld)
        for row in evidence["heartbeat"]:
            print(f"  {row}")

        if evidence["final"] is None:
            evidence["final"] = await read_state(ld)
        print(f"[*] final state: {evidence['final']}")

        out = C.SNAPSHOTS / f"service-surface-{C.stamp()}.json"
        out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
        print(f"[*] evidence: {out}")
    finally:
        try:
            await ld.close()
        except Exception:
            pass
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
