"""AFC reachability probe for the activation state directory.

The hactivation short-circuit reads/writes data_ark.plist under
/private/var/mobile/Library/mad/. If the stock AFC service exposes the mobile
home (even read-only), data_ark is readable and its keys become measurable.
If a write lands, that is a state lever - but do NOT write to arbitrary paths;
this probe is read-only by default and only lists/reads.

Evidence: lab/snapshots/afc-mad-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.services.afc import AfcService  # noqa: E402

PATHS = ["/", "/Library", "/Library/mad", "/Library/mad/data_ark.plist",
         "/Library/mad/activation_records",
         "/Library/mad/activation_records/activation_record.plist",
         "/Media", "/Documents", "/..", "/private/var/mobile/Library/mad"]


async def amain() -> int:
    C.ensure_dirs()
    from pymobiledevice3.lockdown import create_using_usbmux
    ld = await create_using_usbmux()
    snap: dict = {"started": C.now_iso(), "probes": []}
    try:
        async with AfcService(ld) as afc:
            for path in PATHS:
                row: dict = {"path": path}
                try:
                    entries = await afc.listdir(path)
                    row.update(ok=True, kind="dir", count=len(entries),
                               names=[e for e in entries[:40]])
                except Exception as exc:  # noqa: BLE001
                    row["dir_error"] = f"{type(exc).__name__}: {exc}"[:300]
                    try:
                        data = await afc.get_file_contents(path)
                        row.update(ok=True, kind="file", size=len(data),
                                   head_hex=data[:64].hex())
                        out = C.ROOT / "lab" / "pulled" / f"afc-{path.strip('/').replace('/','_') or 'root'}-{C.stamp()}.bin"
                        out.write_bytes(data)
                        row["saved"] = str(out)
                    except Exception as exc2:  # noqa: BLE001
                        row["file_error"] = f"{type(exc2).__name__}: {exc2}"[:300]
                snap["probes"].append(row)
                print(f"  {path:<58} {row.get('kind') or ''} "
                      f"{str(row.get('dir_error') or row.get('file_error') or '')[:110]}")
    finally:
        await ld.close()
    out = C.SNAPSHOTS / f"afc-mad-{C.stamp()}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
