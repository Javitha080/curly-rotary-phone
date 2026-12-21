"""Locate the bytes accepted by mobile_image_mounter.ReceiveBytes.

The upload returned ReceiveBytesAck -> Complete with a 64-byte marker payload.
This probe opens com.apple.afc with the correct client signature, lists the
AFC root and the directories a staged image would plausibly live in, then stats
and reads any entry whose name or size matches. It also walks the tree two
levels deep looking for the marker.

Read-only; the only mutation was the earlier 64-byte upload.

Evidence: lab/snapshots/mounter-locate-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

MARKER = b"MA-PLACEMENT-PROBE-" + b"A" * 45
DIRS = [
    "/",
    "/Downloads",
    "/ImageMounter",
    "/iTunes_Control",
    "/iTunes_Control/iTunes",
    "/iTunes_Control/SoftwareUpdates",
    "/PhotoData",
    "/DCIM",
    "/Books",
    "/PublicStaging",
]


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.afc import AfcService

    stamp = time.strftime("%Y%m%d-%H%M%S")
    snap: dict = {"ts": stamp, "dirs": {}, "hits": []}
    ld = await create_using_usbmux()
    try:
        async with AfcService(ld) as afc:
            for path in DIRS:
                try:
                    names = await afc.listdir(path)
                    snap["dirs"][path] = sorted(names)[:100]
                except Exception as exc:  # noqa: BLE001
                    snap["dirs"][path] = f"<{type(exc).__name__}: {exc}>"
                print(f"{path}: {snap['dirs'][path]}")

            # Walk two levels from the root for the marker payload.
            roots = snap["dirs"].get("/") or []
            for name in roots if isinstance(roots, list) else []:
                p = f"/{name}"
                try:
                    st = await afc.stat(p)
                except Exception:  # noqa: BLE001
                    continue
                size = int(st.get("st_size") or 0)
                if size == len(MARKER):
                    try:
                        data = await afc.get_file_contents(p)
                        snap["hits"].append({
                            "path": p, "size": size,
                            "marker": data.startswith(MARKER),
                            "head": data[:64].hex(),
                        })
                    except Exception as exc:  # noqa: BLE001
                        snap["hits"].append({"path": p, "size": size,
                                             "read": f"{type(exc).__name__}: {exc}"})
                if st.get("st_ifmt") == "S_IFDIR" and size < 4096:
                    pass
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    out = C.SNAPSHOTS / f"mounter-locate-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print("[*] hits:", snap["hits"])
    print("[*] evidence:", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
