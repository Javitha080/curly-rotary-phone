"""Type-confusion and size-boundary corpus for diagnostics_relay.

The relay is a root daemon reachable pre-activation. The earlier pass sent
well-formed requests and mapped the legacy actions; this pass sends the same
action names with wrong types, huge strings, deep nesting and oversized arrays,
one fresh connection per case, and checks daemon liveness plus activation state
after every case.

Read-only actions only: `All`, `IORegistry`, `MobileGestalt`. No Restart,
Shutdown, Sleep, Purge or NANDTask is ever sent.

Usage:
    python lab/tools/diagnostics_type_probe.py
Evidence:
    lab/snapshots/diag-type-<stamp>.json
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


def deep_dict(depth: int) -> dict:
    root: dict = {"leaf": True}
    node = root
    for _ in range(depth):
        nxt: dict = {}
        node["n"] = nxt
        node = nxt
    return root


def cases() -> list[tuple[str, object]]:
    big = "A" * (1024 * 1024)
    long_name = "io" * 32768
    out: list[tuple[str, object]] = [
        ("request:int", {"Request": 0}),
        ("request:array", {"Request": ["All"]}),
        ("request:dict", {"Request": {"Request": "All"}}),
        ("request:data", {"Request": b"\x00\x01\x02\x03"}),
        ("request:bool", {"Request": True}),
        ("request:huge-string", {"Request": big}),
        ("empty-dict", {}),
        ("all:extra-typed-keys", {"Request": "All", "Extra": [1, {"a": b"x"}], "Flag": None}),
        ("ioreg:plane-int", {"Request": "IORegistry", "CurrentPlane": 1}),
        ("ioreg:plane-dict", {"Request": "IORegistry", "CurrentPlane": {"a": 1}}),
        ("ioreg:entry-int", {"Request": "IORegistry", "CurrentPlane": "IOService", "EntryName": 7}),
        ("ioreg:entry-long", {"Request": "IORegistry", "CurrentPlane": "IOService", "EntryName": long_name}),
        ("ioreg:class-array", {"Request": "IORegistry", "CurrentPlane": "IOService", "EntryClass": ["IOPlatformExpertDevice"]}),
        ("ioreg:class-long", {"Request": "IORegistry", "CurrentPlane": "IOService", "EntryClass": "X" * 65536}),
        ("mg:keys-string", {"Request": "MobileGestalt", "MobileGestaltKeys": "BuildVersion"}),
        ("mg:keys-dict", {"Request": "MobileGestalt", "MobileGestaltKeys": {"BuildVersion": 1}}),
        ("mg:keys-mixed", {"Request": "MobileGestalt", "MobileGestaltKeys": ["BuildVersion", 1, {"a": 1}, b"x", None]}),
        ("mg:keys-oversize", {"Request": "MobileGestalt", "MobileGestaltKeys": ["K" * 4096] * 4096}),
        ("request:deep-200", {"Request": deep_dict(200)}),
    ]
    return out


async def read_state(ld) -> dict:
    out = {}
    for key in ("ActivationState", "BrickState"):
        try:
            out[key] = await asyncio.wait_for(ld.get_value(key=key), timeout=8)
        except Exception as exc:  # noqa: BLE001
            out[key] = f"<{type(exc).__name__}: {exc}>"
    return out


async def one(ld, label: str, payload: object) -> dict:
    started = time.monotonic()
    row = {"label": label, "sent_type": type(payload).__name__}
    svc = None
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(RELAY), timeout=15)
        resp = await asyncio.wait_for(svc.send_recv_plist(payload), timeout=20)
        row["ok"] = True
        if isinstance(resp, dict):
            row["response"] = {"keys": sorted(resp.keys()), "status": resp.get("Status")}
        else:
            row["response"] = {"type": type(resp).__name__, "repr": repr(resp)[:200]}
    except Exception as exc:  # noqa: BLE001
        row["ok"] = False
        row["error"] = f"{type(exc).__name__}: {exc}"[:300]
    finally:
        row["elapsed"] = round(time.monotonic() - started, 2)
        if svc is not None:
            try:
                await svc.close()
            except Exception:  # noqa: BLE001
                pass
    return row


async def alive(ld) -> bool:
    svc = None
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(RELAY), timeout=10)
        resp = await asyncio.wait_for(svc.send_recv_plist({"Request": "All"}), timeout=15)
        return isinstance(resp, dict) and resp.get("Status") == "Success"
    except Exception:  # noqa: BLE001
        return False
    finally:
        if svc is not None:
            try:
                await svc.close()
            except Exception:  # noqa: BLE001
                pass


async def amain() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    ld = await create_using_usbmux()
    evidence = {"initial": None, "cases": [], "final": None}
    try:
        evidence["initial"] = await read_state(ld)
        print(f"[*] initial: {evidence['initial']}")
        for label, payload in cases():
            row = await one(ld, label, payload)
            ok = False
            for attempt in range(4):
                await asyncio.sleep(1.0)
                ok = await alive(ld)
                if ok:
                    break
            row["probe_alive_after"] = ok
            row["probe_alive_attempts"] = attempt + 1
            row["state_after"] = await read_state(ld)
            evidence["cases"].append(row)
            status = row.get("response", {}).get("status") if row.get("ok") else row.get("error")
            print(f"  {label:<28} ok={row['ok']} alive={row['probe_alive_after']} "
                  f"state={row['state_after']} resp={status}")
            if not row["probe_alive_after"]:
                print("[!] relay failed liveness check; stopping corpus")
                break
    finally:
        try:
            evidence["final"] = await read_state(ld)
        except Exception as exc:  # noqa: BLE001
            evidence["final"] = {"error": f"{type(exc).__name__}: {exc}"}
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    path = C.SNAPSHOTS / f"diag-type-{C.stamp()}.json"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(evidence, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(amain()))
