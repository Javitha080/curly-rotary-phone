"""Measure content writes on com.apple.crashreportcopymobile.

The crash service is an AFC server with a different root. Earlier probes only
established stat/open/read behavior. This one:
  - lists and stats the service root
  - pushes a 16-byte marker file and reads it back
  - attempts mkdir, rename, symlink and truncate
  - walks one level for symlinks that escape the root

Evidence: lab/snapshots/crash-write-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

SERVICE = "com.apple.crashreportcopymobile"
MARKER = b"CRASH-WRITE-PROBE"


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.afc import AfcService

    stamp = time.strftime("%Y%m%d-%H%M%S")
    snap: dict = {"ts": stamp, "service": SERVICE}
    tmp = C.ROOT / "lab" / "tmp"
    tmp.mkdir(parents=True, exist_ok=True)
    local = tmp / f"crash-marker-{stamp}.bin"
    local.write_bytes(MARKER)

    ld = await create_using_usbmux()
    try:
        async with AfcService(ld, SERVICE) as afc:
            try:
                snap["root"] = sorted(await afc.listdir("/"))[:80]
            except Exception as exc:  # noqa: BLE001
                snap["root_exc"] = f"{type(exc).__name__}: {exc}"
            try:
                snap["root_stat"] = await afc.stat("/")
            except Exception as exc:  # noqa: BLE001
                snap["root_stat_exc"] = f"{type(exc).__name__}: {exc}"

            steps = [
                ("push", lambda: afc.push(str(local), "/lab-crash-write.bin", progress_bar=False)),
                ("stat-after-push", lambda: afc.stat("/lab-crash-write.bin")),
                ("read-after-push", lambda: afc.get_file_contents("/lab-crash-write.bin")),
                ("mkdir", lambda: afc.mkdir("/lab-crash-dir")),
                ("rename", lambda: afc.rename("/lab-crash-write.bin", "/lab-crash-write2.bin")),
                ("symlink", lambda: afc.link("/private/var/mobile/Library", "/lab-crash-link")),
                ("truncate", lambda: afc.truncate("/lab-crash-write2.bin", 4)),
            ]
            for label, fn in steps:
                try:
                    res = await fn()
                    if isinstance(res, bytes):
                        res = {"len": len(res), "hex": res[:32].hex()}
                    snap[label] = res if isinstance(res, (dict, list, str, int, float, bool)) or res is None else str(res)
                except Exception as exc:  # noqa: BLE001
                    snap[label] = f"{type(exc).__name__}: {exc}"
                print(label, "->", str(snap[label])[:300])
            try:
                snap["root_after"] = sorted(await afc.listdir("/"))[:80]
            except Exception as exc:  # noqa: BLE001
                snap["root_after_exc"] = f"{type(exc).__name__}: {exc}"
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    out = C.SNAPSHOTS / f"crash-write-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
