"""Crash-report oracle over com.apple.crashreportcopymobile.

Lists the crash directory, flushes pending reports, lists again, and pulls any
mobileactivationd / SpringBoard / backboardd reports to lab/pulled/crashes/.

This service exists precisely to copy reports without unlocking, so it is the
right way to see crashes that AFC denies.

Evidence: lab/snapshots/crash-oracle-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.crash_reports import CrashReportsManager  # noqa: E402

OUT = C.ROOT / "lab" / "pulled" / "crashes"


async def amain() -> int:
    C.ensure_dirs()
    OUT.mkdir(parents=True, exist_ok=True)
    ld = await create_using_usbmux()
    snap: dict = {"started": C.now_iso()}
    try:
        async with CrashReportsManager(ld) as mgr:
            try:
                snap["ls_before"] = await mgr.ls("/", depth=-1)
            except Exception as exc:  # noqa: BLE001
                snap["ls_before"] = f"<{type(exc).__name__}: {exc}>"
            print("files:", len(snap["ls_before"]) if isinstance(snap["ls_before"], list) else snap["ls_before"])
            try:
                await mgr.flush()
                snap["flush"] = "ok"
            except Exception as exc:  # noqa: BLE001
                snap["flush"] = f"{type(exc).__name__}: {exc}"
            try:
                snap["ls_after"] = await mgr.ls("/", depth=-1)
            except Exception as exc:  # noqa: BLE001
                snap["ls_after"] = f"<{type(exc).__name__}: {exc}>"
            names = snap["ls_after"] if isinstance(snap["ls_after"], list) else []
            print("files after flush:", len(names))
            for name in names[:40]:
                print("  ", name)
            targets = [n for n in names if any(k in n.lower() for k in
                                               ("mobileactivation", "springboard", "backboard", "amfi", "launchd"))]
            snap["targets"] = targets
            for name in targets[:12]:
                clean = name.lstrip("/").replace("/", "_")
                dst = OUT / clean
                try:
                    data = await mgr.afc.get_file_contents(name)
                    dst.write_bytes(data)
                    snap.setdefault("pulled", []).append({"name": name, "len": len(data), "path": str(dst)})
                    print(f"  pulled {name} {len(data)} B")
                except Exception as exc:  # noqa: BLE001
                    snap.setdefault("pull_errors", []).append({"name": name, "error": f"{type(exc).__name__}: {exc}"})
                    print(f"  pull failed {name}: {type(exc).__name__}: {exc}")
    finally:
        await ld.close()
    path = C.SNAPSHOTS / f"crash-oracle-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
