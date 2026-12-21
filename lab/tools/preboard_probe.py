"""Probe com.apple.preboardservice_v2 at Hello: banner read + minimal plists.
Read-first; one fresh session; timeouts everywhere. A crash is acceptable.
Evidence: lab/logs/preboard_probe.txt
"""
from __future__ import annotations

import asyncio
import datetime as dt
import plistlib
import sys

import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[2]
NOTES = ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))

import activation as act  # noqa: E402

SVC = "com.apple.preboardservice_v2"


async def probe_send(svc, payload: dict, label: str) -> None:
    try:
        if hasattr(svc, "send_recv_plist"):
            resp = await asyncio.wait_for(svc.send_recv_plist(payload), timeout=6)
        else:
            await asyncio.wait_for(svc.send_plist(payload), timeout=6)
            resp = await asyncio.wait_for(svc.recv_plist(), timeout=6)
        print(f"[{label}] resp keys={sorted(resp) if isinstance(resp, dict) else type(resp).__name__}")
        print(f"[{label}] resp={repr(resp)[:800]}")
    except Exception as e:
        print(f"[{label}] FAIL {type(e).__name__}: {e}")


async def main() -> int:
    ld = await act.connect()
    try:
        svc = await ld.start_lockdown_service(SVC)
        print(f"started {SVC}: type={type(svc).__name__}")
        attrs = [a for a in dir(svc) if not a.startswith("_")]
        print(f"svc attrs: {attrs}")
        # 1) any unsolicited banner?
        try:
            reader = getattr(svc, "reader", None) or getattr(svc, "_reader", None)
            if reader is not None:
                banner = await asyncio.wait_for(reader.read(4096), timeout=3)
                print(f"[banner] {banner[:200]!r}")
            else:
                if hasattr(svc, "recv_plist"):
                    b = await asyncio.wait_for(svc.recv_plist(), timeout=3)
                    print(f"[banner-plist] {repr(b)[:400]}")
                else:
                    print("[banner] no reader/recv_plist attr, skipping")
        except Exception as e:
            print(f"[banner] none/timeout ({type(e).__name__})")
        # 2) minimal probes
        await probe_send(svc, {}, "empty-dict")
        await probe_send(svc, {"Command": "ListCommands"}, "listcommands")
        await probe_send(svc, {"Command": "ShowAlert"}, "showalert-sim")
        try:
            await svc.close()
        except Exception:
            pass
    finally:
        try:
            await ld.close()
        except Exception:
            pass
    print("done", dt.datetime.now().isoformat(timespec="seconds"))
    return 0


if __name__ == "__main__":
    raise SystemExit(act.run(main()))
