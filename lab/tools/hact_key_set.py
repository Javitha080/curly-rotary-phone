"""hact_key_set.py - set/revert/status for lockdownd allow-hactivation key.

usage: hact_key_set.py set|revert|status
set:   SetValue True in default + com.apple.mobile.iTunes domains, read back
revert: SetValue False in both domains, read back
status: GetCurrentValue-style readback (get_value in both domains)
"""
from __future__ import annotations

import asyncio
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import _common as C  # noqa: E402

KEY = "allow-hactivation"
PINNED = "00008101-001A20C201FA001E"

log_path = C.log_file("hact-key", "jsonl")


async def main(mode: str):
    from pymobiledevice3.lockdown import create_using_usbmux

    ld = await create_using_usbmux(serial=PINNED, connection_type="USB")
    with open(log_path, "a", encoding="utf-8") as logf:
        def r(stage, **kw):
            C.append_jsonl(logf, {"stage": stage, **kw})
            print(f"[{stage}] {str(kw)[:400]}")

        if mode in ("set", "revert"):
            val = True if mode == "set" else False
            for dom in (None, "com.apple.mobile.iTunes"):
                try:
                    resp = await ld.set_value(val, key=KEY, domain=dom)
                    r(f"{mode}_ok", domain=dom, value=val, resp=str(resp)[:200])
                except Exception as e:  # noqa: BLE001
                    r(f"{mode}_err", domain=dom, error=f"{type(e).__name__}: {e}")

        # readback: signature is get_value(domain=None, key=None)
        for dom in (None, "com.apple.mobile.iTunes"):
            try:
                v = await ld.get_value(dom, KEY)
                r("readback", domain=dom, value=str(v)[:300])
            except Exception as e:  # noqa: BLE001
                r("readback", domain=dom, error=f"{type(e).__name__}: {e}")

        # state context
        try:
            av = ld.all_values
            if asyncio.iscoroutine(av):
                av = await av
            r("state", ActivationState=av.get("ActivationState"),
              BrickState=av.get("BrickState"))
        except Exception as e:  # noqa: BLE001
            r("state", error=f"{type(e).__name__}: {e}")

    print(f"log: {log_path}")


if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else "status"
    asyncio.run(main(mode))
