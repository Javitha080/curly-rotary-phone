"""Stat and read the AFC probe artifacts to separate empty files from real writes.

Earlier runs left many .bin names in /Downloads, /DCIM, /Books. This probe
stats each, reports st_size/st_ifmt, and reads the first bytes where allowed.
It also inspects /Photos (the 64-byte non-regular entry at the root) and walks
/iTunes_Control and /PhotoData one level for anything image-mounter shaped.

Read-only.

Evidence: lab/snapshots/afc-artifact-stat-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

TARGETS = [
    "/Photos",
    "/lab-gate-trav.bin",
    "/.ma_afc_diag1.txt",
    "/.ma_afc_probe_24b156.txt",
    "/Downloads/afc-push.bin",
    "/Downloads/pmd310-push.bin",
    "/Downloads/probe_ios27.bin",
    "/Downloads/r1p_size_65536.bin",
    "/Downloads/r1p_size_1.bin",
    "/Downloads/afc-probe.txt",
    "/Downloads/lab-gate-w.bin",
    "/Downloads/lab-deny-probe.bin",
    "/DCIM/afc-c.bin",
    "/Books/afc-d.bin",
    "/iTunes_Control/iTunes/lab-matrix.bin",
]


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.afc import AfcService

    stamp = time.strftime("%Y%m%d-%H%M%S")
    rows = []
    ld = await create_using_usbmux()
    try:
        async with AfcService(ld) as afc:
            for path in TARGETS:
                row = {"path": path}
                try:
                    st = await afc.stat(path)
                    row["ifmt"] = st.get("st_ifmt")
                    row["size"] = st.get("st_size")
                    row["mtime"] = str(st.get("st_mtime"))
                    row["link"] = st.get("st_linktarget") or st.get("LinkTarget")
                except Exception as exc:  # noqa: BLE001
                    row["stat"] = f"<{type(exc).__name__}: {exc}>"
                    rows.append(row)
                    continue
                try:
                    data = await afc.get_file_contents(path)
                    row["len"] = len(data)
                    row["head"] = data[:48].hex()
                    row["text"] = data[:80].decode("utf-8", "replace")
                except Exception as exc:  # noqa: BLE001
                    row["read"] = f"{type(exc).__name__}: {exc}"
                rows.append(row)
                print(row)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    out = C.SNAPSHOTS / f"afc-artifact-stat-{stamp}.json"
    out.write_text(json.dumps(rows, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
