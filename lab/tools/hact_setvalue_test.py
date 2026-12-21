"""hact_setvalue_test.py - live test: does lockdownd's unauthenticated
SetValue `allow-hactivation` (finding-02) feed should_hactivate on a
production device?

Protocol (single-threaded, non-destructive, revert at end):
  B0  baseline: all_values + GetActivationStateRequest
  S1  start syslog_relay background capture (keyword filter)
  S2  set_value(True, key='allow-hactivation')                [default domain]
  S3  read ActivationState (lockdownd path) + state (MAD path) + syslog
  S4  set_value(True, key='allow-hactivation', iTunes domain)
  S5  read both states again + syslog
  R   revert: set_value(None) -> fallback set_value(False); confirm state
  E   dump syslog lines matching hactivation/should_hactivate/override

Evidence: lab/logs/hact-setvalue-<stamp>.jsonl + syslog excerpt
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import struct
import sys
import time

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import _common as C  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parents[2]
NOTES = ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

KEY = "allow-hactivation"
KEYWORDS = ("hactivation", "hactivate", "should_hactivate", "override",
            "ActivationState", "BrickState")

log_path = C.log_file("hact-setvalue", "jsonl")
logf = open(log_path, "a", encoding="utf-8")


def rec(stage, **kw):
    C.append_jsonl(logf, {"stage": stage, **kw})
    print(f"[{stage}] {str(kw)[:400]}")


async def allvals(ld):
    v = ld.all_values
    if asyncio.iscoroutine(v):
        v = await v
    return v


async def mad_state(ld) -> str:
    try:
        return (await act.command(ld, "GetActivationStateRequest"))["Value"]
    except Exception as e:  # noqa: BLE001
        return f"<{type(e).__name__}: {e}>"


def parse_syslog(raw: bytes) -> list[str]:
    msgs, off = [], 0
    while off + 4 <= len(raw):
        ln = struct.unpack(">I", raw[off:off + 4])[0]
        if ln == 0 or ln > (1 << 20) or off + 4 + ln > len(raw):
            # not framed -> split on NULs
            return [p.decode("utf-8", "replace").strip()
                    for p in raw.split(b"\x00") if p.strip()]
        msgs.append(raw[off + 4:off + 4 + ln].rstrip(b"\x00").decode("utf-8", "replace"))
        off += 4 + ln
    return msgs


async def main():
    from pymobiledevice3.lockdown import create_using_usbmux

    ld = await create_using_usbmux(serial="00008101-001A20C201FA001E",
                                   connection_type="USB")

    # B0 baseline
    try:
        av = await allvals(ld)
        rec("baseline", ActivationState=av.get("ActivationState"),
            BrickState=av.get("BrickState"),
            ActivationStateAcknowledged=av.get("ActivationStateAcknowledged"))
    except Exception as e:
        rec("baseline", error=f"{type(e).__name__}: {e}")
    rec("baseline", mad_state=await mad_state(ld))

    # S1 syslog capture in background
    buf = {"raw": b"", "stop": False}

    async def syscap():
        try:
            conn = await ld.start_lockdown_service("com.apple.syslog_relay")
        except Exception as e:
            rec("syslog_start", error=f"{type(e).__name__}: {e}")
            return
        try:
            while not buf["stop"]:
                try:
                    data = await asyncio.wait_for(conn.recv_any(4096), timeout=1.0)
                except asyncio.TimeoutError:
                    continue
                if not data:
                    break
                buf["raw"] += data
        finally:
            try:
                await conn.close()
            except Exception:
                pass

    cap_task = asyncio.create_task(syscap())
    await asyncio.sleep(1.0)

    # S2 default-domain set
    try:
        resp = await ld.set_value(True, key=KEY)
        rec("set_default", key=KEY, value=True, response=str(resp)[:300])
    except Exception as e:
        rec("set_default", error=f"{type(e).__name__}: {e}")
    await asyncio.sleep(1.0)
    try:
        av = await allvals(ld)
        rec("after_default", ActivationState=av.get("ActivationState"),
            BrickState=av.get("BrickState"))
    except Exception as e:
        rec("after_default", error=f"{type(e).__name__}: {e}")
    rec("after_default", mad_state=await mad_state(ld))

    # S4 iTunes-domain set
    try:
        resp = await ld.set_value(True, key=KEY, domain="com.apple.mobile.iTunes")
        rec("set_itunes", key=KEY, value=True, response=str(resp)[:300])
    except Exception as e:
        rec("set_itunes", error=f"{type(e).__name__}: {e}")
    await asyncio.sleep(1.0)
    try:
        av = await allvals(ld)
        rec("after_itunes", ActivationState=av.get("ActivationState"),
            BrickState=av.get("BrickState"))
    except Exception as e:
        rec("after_itunes", error=f"{type(e).__name__}: {e}")
    rec("after_itunes", mad_state=await mad_state(ld))

    # read the key back
    for dom in (None, "com.apple.mobile.iTunes"):
        try:
            v = await ld.get_value(KEY, domain=dom) if dom else await ld.get_value(KEY)
            rec("readback", domain=dom, value=str(v)[:200])
        except Exception as e:
            rec("readback", domain=dom, error=f"{type(e).__name__}: {e}")

    # R revert
    reverted = False
    try:
        resp = await ld.set_value(None, key=KEY)
        rec("revert_null", response=str(resp)[:300])
        reverted = True
    except Exception as e:
        rec("revert_null", error=f"{type(e).__name__}: {e}")
    if not reverted:
        try:
            resp = await ld.set_value(False, key=KEY)
            rec("revert_false", response=str(resp)[:300])
        except Exception as e:
            rec("revert_false", error=f"{type(e).__name__}: {e}")
    try:
        resp = await ld.set_value(None, key=KEY, domain="com.apple.mobile.iTunes")
        rec("revert_itunes_null", response=str(resp)[:300])
    except Exception as e:
        rec("revert_itunes_null", error=f"{type(e).__name__}: {e}")

    # stop syslog + dump matches
    await asyncio.sleep(1.0)
    buf["stop"] = True
    try:
        await asyncio.wait_for(cap_task, timeout=5)
    except Exception:
        cap_task.cancel()
    lines = parse_syslog(buf["raw"])
    matches = [l for l in lines if any(k.lower() in l.lower() for k in KEYWORDS)]
    rec("syslog", total_lines=len(lines), matched=len(matches))
    for l in matches[-40:]:
        rec("syslog_line", line=l[:300])

    try:
        av = await allvals(ld)
        rec("final", ActivationState=av.get("ActivationState"),
            BrickState=av.get("BrickState"))
    except Exception as e:
        rec("final", error=f"{type(e).__name__}: {e}")
    rec("final", mad_state=await mad_state(ld))
    print(f"log: {log_path}")


try:
    asyncio.run(main())
finally:
    logf.close()

