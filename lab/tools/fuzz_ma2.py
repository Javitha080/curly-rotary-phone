"""Round 2: fuzz mobileactivationd with the payload shape the handlers want.

Round 1 discovered the handlers require a top-level `Value` key and type-check
it (Value=1 still reports "missing required key: Value"). This round supplies
`Value` as a dict and walks progressively deeper into record parsing, using the
daemon's own error string as a progress oracle:

    missing required key: Value            -> shape wrong (dict required)
    record is missing the account token XML -> past shape check, into record parse
    (deeper errors)                        -> into XML / signature handling

Crash reports are diffed before/after; syslog relay runs throughout.
"""
from __future__ import annotations

import asyncio
import json
import sys
import time
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.crash_reports import CrashReportsManager  # noqa: E402
from pymobiledevice3.services.mobile_activation import (  # noqa: E402
    MobileActivationService,
)
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

OUT = Path("lab/logs")
SNAP = Path("lab/snapshots")

TOKEN_XML = (
    '<?xml version="1.0" encoding="UTF-8"?>\n'
    '<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" '
    '"http://www.apple.com/DTDs/PropertyList-1.0.dtd">\n'
    '<plist version="1.0"><dict>'
    '<key>AccountID</key><string>a@b.c</string>'
    '<key>Token</key><string>' + "T" * 512 + '</string>'
    '</dict></plist>'
)

SIG = "MII" + "A" * 4096 + "=="


def _deep(d: int) -> dict:
    node: dict = {}
    cur = node
    for _ in range(d):
        nxt: dict = {}
        cur["k"] = nxt
        cur = nxt
    cur["leaf"] = "x" * 16
    return node


BATTERY: list[tuple[str, str, dict]] = [
    # ---- HandleActivationInfoRequest: Value must be a dict -------------
    ("HandleActivationInfoRequest", "v-empty", {"Value": {}}),
    ("HandleActivationInfoRequest", "v-flat", {"Value": {"A": "x" * 256}}),
    ("HandleActivationInfoRequest", "v-token-only",
     {"Value": {"AccountToken": TOKEN_XML}}),
    ("HandleActivationInfoRequest", "v-token+sig",
     {"Value": {"AccountToken": TOKEN_XML, "AccountTokenSignature": SIG}}),
    ("HandleActivationInfoRequest", "v-record",
     {"Value": {"ActivationRecord": {"AccountToken": TOKEN_XML,
                                     "AccountTokenSignature": SIG}}}),
    ("HandleActivationInfoRequest", "v-temporal",
     {"Value": {"TemporalActivationRecord": {"AccountToken": TOKEN_XML,
                                             "AccountTokenSignature": SIG}}}),
    ("HandleActivationInfoRequest", "v-token-data",
     {"Value": {"AccountToken": TOKEN_XML.encode(),
                "AccountTokenSignature": SIG.encode()}}),
    ("HandleActivationInfoRequest", "v-token-garbage",
     {"Value": {"AccountToken": "\x00\x01\x02" * 4096,
                "AccountTokenSignature": "\xff" * 8192}}),
    ("HandleActivationInfoRequest", "v-xml-bomb",
     {"Value": {"AccountToken": "<!DOCTYPE x [<!ENTITY a '" + "A" * 200000 + "'>]>"
                                 "<x>&a;&a;&a;&a;</x>"}}),
    ("HandleActivationInfoRequest", "v-deep-xml",
     {"Value": {"AccountToken": "<a>" * 5000 + "</a>" * 5000}}),
    ("HandleActivationInfoRequest", "v-options",
     {"Value": {"UseFactoryCertificates": True, "UseQACertificates": True,
                "UseEnhancedValidation": True, "SkipUCRTValidation": True,
                "UseCommittedUIK": True, "AccountToken": TOKEN_XML,
                "AccountTokenSignature": SIG}}),
    ("HandleActivationInfoRequest", "v-deep50", {"Value": _deep(50)}),
    ("HandleActivationInfoRequest", "v-deep200", {"Value": _deep(200)}),
    ("HandleActivationInfoRequest", "v-wide20k",
     {"Value": {"L": ["W" * 32 for _ in range(20_000)]}}),
    ("HandleActivationInfoRequest", "v-256k-str",
     {"Value": {"AccountToken": "Z" * (256 * 1024)}}),
    ("HandleActivationInfoRequest", "v-16k-key",
     {"Value": {"K" * 16384: "v"}}),

    # ---- HandleActivationInfoWithSessionRequest ------------------------
    ("HandleActivationInfoWithSessionRequest", "s-empty", {"Value": {}}),
    ("HandleActivationInfoWithSessionRequest", "s-token+sig",
     {"Value": {"AccountToken": TOKEN_XML, "AccountTokenSignature": SIG}}),
    ("HandleActivationInfoWithSessionRequest", "s-record",
     {"Value": {"ActivationRecord": {"AccountToken": TOKEN_XML,
                                     "AccountTokenSignature": SIG}}}),
    ("HandleActivationInfoWithSessionRequest", "s-session",
     {"Value": {"Session": "x" * 65536, "AccountToken": TOKEN_XML,
                "AccountTokenSignature": SIG}}),
    ("HandleActivationInfoWithSessionRequest", "s-token-garbage",
     {"Value": {"AccountToken": "\x00\xff" * 8192,
                "AccountTokenSignature": "\xfe" * 16384}}),

    # ---- CreateActivationInfo with a dict Value ------------------------
    ("CreateActivationInfoRequest", "c-dict", {"Value": {"A": "x" * 4096}}),
    ("CreateActivationInfoRequest", "c-token",
     {"Value": {"AccountToken": TOKEN_XML}}),
]


async def ident(d) -> dict:
    o = {}
    for k in ("ProductType", "ProductVersion", "BuildVersion", "UniqueDeviceID",
              "SerialNumber", "ActivationState", "BrickState"):
        try:
            o[k] = await d.get_value(key=k)
        except Exception as e:  # noqa: BLE001
            o[k] = f"<{type(e).__name__}>"
    return o


async def crash_names(cr: CrashReportsManager) -> set[str]:
    try:
        return set(str(n) for n in await cr.ls())
    except Exception as e:  # noqa: BLE001
        print(f"  crash ls ERR {type(e).__name__}: {e}")
        return set()


async def _send(ma: MobileActivationService, data: dict):
    async with await ma.lockdown.start_lockdown_service(ma.SERVICE_NAME) as svc:
        return await svc.send_recv_plist(data)


async def main() -> int:
    sys.setrecursionlimit(20000)
    ts = time.strftime("%Y%m%d-%H%M%S")
    res: dict = {"ts": ts, "rounds": []}
    d = await create_using_usbmux()
    res["identity"] = await ident(d)
    print("identity:", json.dumps(res["identity"]))

    cr = CrashReportsManager(d)
    before = await crash_names(cr)
    res["crash_baseline"] = sorted(before)
    print(f"crash reports at baseline: {len(before)}")

    lines: list[str] = []
    stop = asyncio.Event()

    async def pump():
        svc = SyslogService(d)
        try:
            async for ln in svc.watch():
                lines.append(ln if isinstance(ln, str) else repr(ln))
                if stop.is_set():
                    break
        except Exception as e:  # noqa: BLE001
            lines.append(f"<stream ended: {type(e).__name__}: {e}>")

    task = asyncio.create_task(pump())
    await asyncio.sleep(2)

    ma = MobileActivationService(d)
    for i, (cmd, label, payload) in enumerate(BATTERY, 1):
        entry: dict = {"i": i, "cmd": cmd, "label": label}
        data = {"Command": cmd}
        data.update(payload)
        try:
            r = await asyncio.wait_for(_send(ma, data), timeout=60)
            entry["resp"] = repr(r)[:400]
        except Exception as e:  # noqa: BLE001
            entry["resp"] = f"ERR {type(e).__name__}: {str(e)[:250]}"
        short = entry["resp"].replace("\n", " ")[:155]
        print(f"  [{i:2d}/{len(BATTERY)}] {cmd:42s} {label:16s} {short}")

        try:
            await asyncio.wait_for(
                _send(ma, {"Command": "GetActivationStateRequest"}), timeout=15)
            entry["alive_after"] = True
        except Exception as e:  # noqa: BLE001
            entry["alive_after"] = f"False ({type(e).__name__})"
            print(f"        !! daemon unresponsive: {entry['alive_after']}")
            await asyncio.sleep(5)
            try:
                await asyncio.wait_for(
                    _send(ma, {"Command": "GetActivationStateRequest"}), timeout=25)
                print("        restarted OK")
            except Exception as e2:  # noqa: BLE001
                print(f"        still down: {type(e2).__name__}: {e2}")
        res["rounds"].append(entry)
        await asyncio.sleep(0.3)

    await asyncio.sleep(4)
    stop.set()
    await asyncio.sleep(1.0)
    task.cancel()
    try:
        await task
    except BaseException:  # noqa: BLE001
        pass

    after = await crash_names(cr)
    res["crash_after"] = sorted(after)
    res["crash_new"] = sorted(after - before)
    print(f"\ncrash reports after: {len(after)}  NEW: {len(res['crash_new'])}")
    for n in res["crash_new"]:
        print("   NEW:", n)

    res["identity_after"] = await ident(d)
    print("identity_after:", json.dumps(res["identity_after"]))

    logf = OUT / f"fuzz-ma2-{ts}.jsonl"
    logf.write_text("\n".join(lines), encoding="utf-8")
    mad = [ln for ln in lines if "mobileactivationd" in ln]
    res["log"] = {"file": str(logf), "total": len(lines), "ma_lines": len(mad)}
    print(f"syslog {len(lines)} lines ({len(mad)} mobileactivationd) -> {logf}")

    p = SNAP / f"fuzz-ma2-{ts}.json"
    p.write_text(json.dumps(res, indent=2, default=str), encoding="utf-8")
    print(f"\nwrote {p}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
