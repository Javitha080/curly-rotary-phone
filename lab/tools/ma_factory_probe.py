"""ma_factory_probe.py - live test of the FactoryActivation option lever.

Static basis: ___init_lockdown_server_block_invoke @0x1002e598c reads
Options["FactoryActivation"] (NSNumber bool) from the host request; true ->
createActivationInfoWithCompletionBlock: (the w21!=0 branch @0x1002e5b18),
false/missing -> Value-NSData required -> createTunnel1ActivationInfo.
Prior attempt (ma-state-levers 12/08) sent CreateActivationInfoRequest with NO
Options and got "Failed to establish session -> Invalid input".

Protocol (single-threaded, read-only except MAD commands, no Handle):
  B  baseline: lockdownd state + GetActivationStateRequest
  S  start syslog relay (background)
  1  CreateActivationInfoRequest  Options={FactoryActivation:true}
  2  CreateTunnel1ActivationInfoRequest Options={FactoryActivation:true}
  3  CreateActivationInfoRequest  Options={FactoryActivation:false}  (control)
  4  CreateActivationInfoRequest  no options (prior known error, control)
  E  state re-read + syslog lines matching Factory/connection/session/activation

Evidence: lab/snapshots/ma-factory-<stamp>.json + lab/logs/ma-factory-<stamp>.log
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

KEYWORDS = ("factory", "host connection", "session", "createactivation",
            "activationstate", "short circuit", "hactivation")


async def state(ld) -> dict:
    out = {}
    try:
        out["mad"] = (await act.command(ld, "GetActivationStateRequest")).get("Value")
    except Exception as e:  # noqa: BLE001
        out["mad"] = f"<{type(e).__name__}: {e}>"
    for k in ("ActivationState", "BrickState"):
        try:
            out[k] = await ld.get_value(key=k)
        except Exception as e:  # noqa: BLE001
            out[k] = f"<{type(e).__name__}: {e}>"
    return out


def parse_syslog(raw: bytes) -> list[str]:
    msgs, off = [], 0
    while off + 4 <= len(raw):
        ln = struct.unpack(">I", raw[off:off + 4])[0]
        if ln == 0 or ln > (1 << 20) or off + 4 + ln > len(raw):
            return [p.decode("utf-8", "replace").strip()
                    for p in raw.split(b"\x00") if p.strip()]
        msgs.append(raw[off + 4:off + 4 + ln].rstrip(b"\x00").decode("utf-8", "replace"))
        off += 4 + ln
    return msgs


async def amain() -> int:
    C.ensure_dirs()
    snap: dict = {"started": C.now_iso(), "steps": []}

    ld = await act.connect()
    snap["baseline"] = await state(ld)
    print("baseline:", snap["baseline"])

    # syslog capture
    buf = {"raw": b"", "stop": False}

    async def syscap():
        try:
            conn = await ld.start_lockdown_service("com.apple.syslog_relay")
        except Exception as e:  # noqa: BLE001
            print(f"syslog start failed: {type(e).__name__}: {e}")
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
            except Exception:  # noqa: BLE001
                pass

    cap = asyncio.create_task(syscap())
    await asyncio.sleep(1.0)

    CASES = [
        ("cai-factory-true",
         {"Command": "CreateActivationInfoRequest", "Options": {"FactoryActivation": True}}),
        ("ct1i-factory-true",
         {"Command": "CreateTunnel1ActivationInfoRequest", "Options": {"FactoryActivation": True}}),
        ("cai-factory-false",
         {"Command": "CreateActivationInfoRequest", "Options": {"FactoryActivation": False}}),
        ("cai-no-options",
         {"Command": "CreateActivationInfoRequest"}),
        ("cai-factory-true+value",
         {"Command": "CreateActivationInfoRequest", "Options": {"FactoryActivation": True},
          "Value": b"\x00" * 16}),
    ]

    try:
        for label, payload in CASES:
            try:
                result = await act.send(ld, payload)
                inner = act.innermost(result)
                keys = sorted(result) if isinstance(result, dict) else None
            except Exception as e:  # noqa: BLE001
                result, inner, keys = None, f"<{type(e).__name__}: {e}>", None
            st = await state(ld)
            step = {"step": label, "innermost": inner, "result_keys": keys,
                    "state": st, "raw": str(result)[:1200] if result is not None else None}
            snap["steps"].append(step)
            print(f"{label}: {inner}  keys={keys}  state={st}")
    finally:
        await asyncio.sleep(1.5)
        buf["stop"] = True
        try:
            await asyncio.wait_for(cap, timeout=5)
        except Exception:  # noqa: BLE001
            cap.cancel()
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    lines = parse_syslog(buf["raw"])
    matches = [l for l in lines
               if any(k in l.lower() for k in KEYWORDS) and "factory" in l.lower()
               or "host connection" in l.lower()
               or "mobileactivationd" in l.lower() and any(
                   k in l.lower() for k in ("session", "activation info", "short circuit"))]
    snap["syslog_total"] = len(lines)
    snap["syslog_matches"] = matches[-60:]
    print(f"\nsyslog: {len(lines)} lines, {len(matches)} matches")
    for l in matches[-30:]:
        print("  ", l[:260])

    snap["final"] = await state(ld)
    print("final:", snap["final"])

    path = C.SNAPSHOTS / f"ma-factory-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
