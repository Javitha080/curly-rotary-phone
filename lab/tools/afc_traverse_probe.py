"""afc_traverse_probe.py - can AFC escape the Media jail via '..'?

Read-only: listdir/stat attempts only, no writes.
Prior state: AFC root == /var/mobile/Media (listing shows probe artifacts);
/private/var/mobile/Library/mad is OBJECT_NOT_FOUND from inside the jail.
"""
from __future__ import annotations

import asyncio
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import _common as C  # noqa: E402

PINNED = "00008101-001A20C201FA001E"

log_path = C.log_file("afc-traverse", "jsonl")


def rec(stage, **kw):
    print(f"[{stage}] {kw}")


async def main():
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.afc import AfcService

    ld = await create_using_usbmux(serial=PINNED, connection_type="USB")
    try:
        afc = AfcService(lockdown=ld)
    except TypeError:
        afc = AfcService(ld)

    with open(log_path, "a", encoding="utf-8") as logf:
        def r(stage, **kw):
            C.append_jsonl(logf, {"stage": stage, **kw})
            print(f"[{stage}] {str(kw)[:400]}")

        # traversal candidates (all read-only)
        for p in ("..", "../Library", "../Library/mad",
                  "../Library/mad/data_ark.plist",
                  "../../Library/mad",
                  "/var/mobile/Library/mad",
                  "/private/var/mobile/Library/mad"):
            try:
                ents = await afc.listdir(p)
                r("listdir", path=p, count=len(ents), sample=ents[:20])
            except Exception as e:
                r("listdir", path=p, error=f"{type(e).__name__}: {e}")
            try:
                st = await afc.stat(p)
                r("stat", path=p, size=getattr(st, "st_size", None),
                  mtime=getattr(st, "st_mtime", None))
            except Exception as e:
                r("stat", path=p, error=f"{type(e).__name__}: {e}")

        # real fs root?
        for p in ("/etc", "/private/etc", "/var", "/private/var"):
            try:
                ents = await afc.listdir(p)
                r("listdir", path=p, count=len(ents), sample=ents[:10])
            except Exception as e:
                r("listdir", path=p, error=f"{type(e).__name__}: {e}")

    print(f"log: {log_path}")


asyncio.run(main())
