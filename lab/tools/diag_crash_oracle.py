"""Crash-oracle pass over diagnostics_relay.

For each type-confusion case, send it on a fresh connection and then compare the
com.apple.crashreportcopymobile listing against the baseline. A new
mobile_diagnostics_relay-*.ips file proves the daemon faulted (the connection
drop alone does not distinguish a crash from a clean close).

Read-only actions only (`All`, `IORegistry`, `MobileGestalt`). Evidence:
    lab/snapshots/diag-crash-oracle-<stamp>.json
"""
from __future__ import annotations

import asyncio
import datetime as dt
import json
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402
from diagnostics_type_probe import cases  # noqa: E402

from pymobiledevice3.services.crash_reports import CrashReportsManager  # noqa: E402


def relay_logs(entries: list[str]) -> set[str]:
    return {e for e in entries if pathlib.PurePosixPath(e).name.startswith("mobile_diagnostics_relay-")}


def mtime_epoch(stat: dict) -> float | None:
    value = stat.get("st_mtime") if isinstance(stat, dict) else None
    if not value:
        return None
    try:
        return dt.datetime.fromisoformat(str(value)).timestamp()
    except ValueError:
        return None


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
    row = {"label": label, "sent_type": type(payload).__name__, "t0": time.time()}
    svc = None
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service("com.apple.mobile.diagnostics_relay"), timeout=15)
        resp = await asyncio.wait_for(svc.send_recv_plist(payload), timeout=20)
        row["ok"] = True
        row["response"] = ({"keys": sorted(resp.keys()), "status": resp.get("Status")}
                           if isinstance(resp, dict) else
                           {"type": type(resp).__name__, "repr": repr(resp)[:160]})
    except Exception as exc:  # noqa: BLE001
        row["ok"] = False
        row["error"] = f"{type(exc).__name__}: {exc}"[:300]
    finally:
        row["t1"] = time.time()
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
        svc = await asyncio.wait_for(ld.start_lockdown_service("com.apple.mobile.diagnostics_relay"), timeout=10)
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
    mgr = CrashReportsManager(ld)
    evidence: dict = {"started": C.now_iso(), "baseline": [], "cases": [], "new_logs": [], "final_state": None}
    try:
        evidence["state_initial"] = await read_state(ld)
        baseline = relay_logs(await asyncio.wait_for(mgr.ls("/", depth=2), timeout=25))
        evidence["baseline"] = sorted(baseline)
        print(f"[*] baseline relay logs: {len(baseline)}")

        for label, payload in cases():
            row = await one(ld, label, payload)
            # give osanalyticshelper time to publish the .ips, then check liveness
            await asyncio.sleep(1.5)
            row["alive_after"] = await alive(ld)
            evidence["cases"].append(row)
            status = row.get("response", {}).get("status") if row.get("ok") else row.get("error")
            print(f"  {label:<28} ok={row['ok']} alive={row['alive_after']} resp={status}")

        await asyncio.sleep(3.0)
        final = relay_logs(await asyncio.wait_for(mgr.ls("/", depth=2), timeout=25))
        evidence["baseline"] = sorted(baseline)
        new = sorted(final - baseline)
        evidence["new_logs"] = []
        case_windows = [(c["label"], c["t0"], c["t1"]) for c in evidence["cases"]]
        for name in new:
            try:
                stat = await asyncio.wait_for(mgr.afc.stat(name), timeout=10)
            except Exception as exc:  # noqa: BLE001
                stat = f"<{type(exc).__name__}: {exc}>"
            epoch = mtime_epoch(stat)
            label = None
            if epoch is not None:
                candidates = [(abs(epoch - t1), lab) for lab, t0, t1 in case_windows if t0 - 1 <= epoch <= t1 + 8]
                if candidates:
                    label = min(candidates)[1]
            item = {"name": name, "stat": stat, "case": label}
            evidence["new_logs"].append(item)
            print(f"[+] new crash log {name} size={stat.get('st_size') if isinstance(stat, dict) else stat} "
                  f"case={label}")
        if not new:
            print("[*] no new crash logs")

        evidence["final_state"] = await read_state(ld)
        print(f"[*] final state: {evidence['final_state']}")
    finally:
        try:
            await mgr.aclose()
        except Exception:
            pass
        try:
            await ld.close()
        except Exception:
            pass
    out = C.SNAPSHOTS / f"diag-crash-oracle-{C.stamp()}.json"
    out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
