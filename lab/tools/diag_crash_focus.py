"""Focused crash-oracle for the non-Request fields.

The first oracle pass proved the relay faults on non-string `Request` values.
That crash also takes the daemon down for a while, so the IORegistry and
MobileGestalt type cases were never delivered. This pass waits for the relay to
come back before every case, sends one case, then waits for the crash log to
appear.

Evidence:
    lab/snapshots/diag-crash-focus-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402
from diagnostics_type_probe import cases  # noqa: E402
from diag_crash_oracle import alive, mtime_epoch, one, read_state, relay_logs  # noqa: E402

from pymobiledevice3.services.crash_reports import CrashReportsManager  # noqa: E402

WANTED = {
    "request:int", "request:bool", "request:huge-string", "empty-dict",
    "all:extra-typed-keys", "ioreg:plane-int", "ioreg:plane-dict",
    "ioreg:entry-int", "ioreg:entry-long", "ioreg:class-array",
    "ioreg:class-long", "mg:keys-string", "mg:keys-dict", "mg:keys-oversize",
    "request:deep-200",
}


async def wait_alive(ld, timeout: float = 60.0) -> bool:
    end = time.monotonic() + timeout
    while time.monotonic() < end:
        if await alive(ld):
            return True
        await asyncio.sleep(2.0)
    return False


async def amain() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    ld = await create_using_usbmux()
    mgr = CrashReportsManager(ld)
    evidence: dict = {"started": C.now_iso(), "cases": [], "new_logs": [], "final_state": None}
    try:
        evidence["state_initial"] = await read_state(ld)
        baseline = relay_logs(await asyncio.wait_for(mgr.ls("/", depth=2), timeout=25))
        print(f"[*] baseline relay logs: {len(baseline)}")
        print(f"[*] initial alive: {await wait_alive(ld, 20)}")

        for label, payload in cases():
            if label not in WANTED:
                continue
            row = {"label": label}
            if not await wait_alive(ld, 60):
                row["skipped"] = "relay did not come back"
                evidence["cases"].append(row)
                print(f"  {label:<28} SKIP relay down")
                continue
            before = relay_logs(await asyncio.wait_for(mgr.ls("/", depth=2), timeout=25))
            sent = await one(ld, label, payload)
            row.update(sent)
            new = set()
            for _ in range(8):
                await asyncio.sleep(1.0)
                now = relay_logs(await asyncio.wait_for(mgr.ls("/", depth=2), timeout=25))
                new = now - before
                if new:
                    break
            row["new_logs"] = sorted(new)
            row["alive_after"] = await wait_alive(ld, 45)
            evidence["cases"].append(row)
            print(f"  {label:<28} sent_ok={row.get('ok')} new={sorted(new)} alive={row['alive_after']}")
            for name in sorted(new):
                try:
                    stat = await asyncio.wait_for(mgr.afc.stat(name), timeout=10)
                except Exception as exc:  # noqa: BLE001
                    stat = f"<{type(exc).__name__}: {exc}>"
                evidence["new_logs"].append({"name": name, "stat": stat, "case": label})
                print(f"      {name} size={stat.get('st_size') if isinstance(stat, dict) else stat}")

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
    out = C.SNAPSHOTS / f"diag-crash-focus-{C.stamp()}.json"
    out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
