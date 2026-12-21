"""Probe the crash-report mover + AFC root for the relay crash logs.

Steps:
  1. Connect to com.apple.crashreportmover and read the 4-byte `ping\\0` ack.
  2. List the com.apple.crashreportcopymobile AFC root recursively (depth 2).
  3. stat and read each .ips file, recording the exact AFC status/exception.
  4. Re-read ActivationState/BrickState before and after.

Read-only apart from the mover's own flush. Evidence:
    lab/snapshots/crash-report-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import pathlib
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.services.crash_reports import CrashReportsManager  # noqa: E402


async def read_state(ld) -> dict:
    out = {}
    for key in ("ActivationState", "BrickState"):
        try:
            out[key] = await asyncio.wait_for(ld.get_value(key=key), timeout=8)
        except Exception as exc:  # noqa: BLE001
            out[key] = f"<{type(exc).__name__}: {exc}>"
    return out


async def main() -> int:
    C.ensure_dirs()
    evidence: dict = {"started": C.now_iso(), "steps": [], "state_initial": None, "state_final": None}
    from pymobiledevice3.lockdown import create_using_usbmux

    ld = await create_using_usbmux()
    mgr = CrashReportsManager(ld)
    try:
        evidence["state_initial"] = await read_state(ld)
        print(f"[*] initial state: {evidence['state_initial']}")

        t0 = time.monotonic()
        try:
            await asyncio.wait_for(mgr.flush(), timeout=20)
            ack = "ok"
            print("[*] mover flush: ping ack received")
        except Exception as exc:  # noqa: BLE001
            ack = f"{type(exc).__name__}: {exc}"
            print(f"[!] mover flush: {ack}")

        entries = []
        try:
            entries = await asyncio.wait_for(mgr.ls("/", depth=2), timeout=25)
        except Exception as exc:  # noqa: BLE001
            print(f"[!] ls failed: {type(exc).__name__}: {exc}")

        print(f"[*] {len(entries)} entries")
        ips = [e for e in entries if e.lower().endswith(".ips")]
        for e in entries:
            if "mobile_diagnostics_relay" in e.lower() or "WebSheet" in e or "Setup" in e:
                print(f"    {e}")
        rows = []
        for path in ips:
            row = {"path": path, "stat": None, "read": None}
            try:
                row["stat"] = await asyncio.wait_for(mgr.afc.stat(path), timeout=10)
            except Exception as exc:  # noqa: BLE001
                row["stat"] = f"<{type(exc).__name__}: {exc}>"
            try:
                data = await asyncio.wait_for(mgr.afc.get_file_contents(path), timeout=15)
                row["read"] = {"ok": True, "bytes": len(data), "sha256": C.sha256(data),
                               "head": data[:200].decode("utf-8", "replace")}
                print(f"[*] read {path}: {len(data)} bytes")
            except Exception as exc:  # noqa: BLE001
                st = getattr(exc, "status", None)
                row["read"] = {"ok": False, "error": f"{type(exc).__name__}: {exc}", "status": str(st)}
                print(f"[!] read {path}: {row['read']['error']} status={st}")
            rows.append(row)

        evidence["steps"].append({
            "flush_ack": ack,
            "entries_total": len(entries),
            "ips_total": len(ips),
            "ips": rows,
            "elapsed_s": round(time.monotonic() - t0, 2),
        })
        evidence["state_final"] = await read_state(ld)
        print(f"[*] final state: {evidence['state_final']}")
    finally:
        try:
            await mgr.aclose()
        except Exception:
            pass
        try:
            await ld.close()
        except Exception:
            pass
    out = C.SNAPSHOTS / f"crash-report-{C.stamp()}.json"
    out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
