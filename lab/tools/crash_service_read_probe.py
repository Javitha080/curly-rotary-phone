"""Read the crash-service files that may describe the restore/activation flow.

The crash service root holds restore_perform.txt, Setup-*.ips and WebSheet-*.ips.
This probe opens one crash-service connection and reads a curated set, reporting
per-file stat/read results. It also lists the subdirectories once. Read-only.

Evidence: lab/snapshots/crash-read-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

SERVICE = "com.apple.crashreportcopymobile"
FILES = [
    "/restore_perform.txt",
    "/Setup-2026-12-05-234544.ips",
    "/WebSheet-2026-12-07-054949.ips",
    "/mobile_diagnostics_relay-2026-12-07-085607.ips",
    "/afc_probe_crash.bin",
]
DIRS = ["/DiagnosticLogs", "/Retired", "/Assistant"]


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.afc import AfcService

    stamp = time.strftime("%Y%m%d-%H%M%S")
    snap: dict = {"ts": stamp, "files": {}, "dirs": {}}
    ld = await create_using_usbmux()
    try:
        async with AfcService(ld, SERVICE) as afc:
            for path in DIRS:
                try:
                    snap["dirs"][path] = sorted(await afc.listdir(path))[:100]
                except Exception as exc:  # noqa: BLE001
                    snap["dirs"][path] = f"<{type(exc).__name__}: {exc}>"
                print(path, "->", str(snap["dirs"][path])[:300])

            for path in FILES:
                row: dict = {}
                try:
                    st = await afc.stat(path)
                    row["size"] = st.get("st_size")
                    row["ifmt"] = st.get("st_ifmt")
                except Exception as exc:  # noqa: BLE001
                    row["stat"] = f"<{type(exc).__name__}: {exc}>"
                try:
                    data = await afc.get_file_contents(path)
                    row["len"] = len(data)
                    row["head_text"] = data[:400].decode("utf-8", "replace")
                    row["tail_text"] = data[-200:].decode("utf-8", "replace") if data else ""
                except Exception as exc:  # noqa: BLE001
                    row["read"] = f"{type(exc).__name__}: {exc}"
                snap["files"][path] = row
                print(path, "->", json.dumps(row, default=str)[:400])
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    out = C.SNAPSHOTS / f"crash-read-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
