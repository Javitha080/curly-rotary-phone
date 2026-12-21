"""Round-3 probe: satisfy _extract_account_token's NSData contract and walk
_verify_activation_record's checks, using the daemon's error strings as oracle.

Static contract (disasm of 0x100323e34 / 0x100325068, 24B156):
  1. record[AccountToken] must be NSData whose plist root is a dict.
  2. token[SerialNumber]  == lockdown SerialNumber   else 'Invalid Serial/UDID.'
     token[UniqueDeviceID]== lockdown UniqueDeviceID else 'Invalid Serial/UDID.'
  3. has-baseband: token[MobileEquipmentIdentifier] and
     token[InternationalMobileEquipmentIdentity] must match lockdown.
  4. record[ActivationRandomness] must equal token[ActivationRandomness]
     (when the [sp,#0x14] flag is clear) else 'Invalid Randomness (...)'.
  5. only then _verify_activation_record_certificates runs.

Each Handle is preceded by a Create (one-shot session nonce). Identity is
pinned to the iPhone13,2 -- a second attached phone hijacks usbmux.
"""
from __future__ import annotations

import os

import asyncio
import json
import plistlib
import sys
import time
import uuid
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

WANT_UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
WANT_SERIAL = "<DEVICE_SERIAL>"
WANT_MODEL = "iPhone13,2"

# real device identity (read from lockdown at runtime, fallback to known values)
DEV = {
    "SerialNumber": WANT_SERIAL,
    "UniqueDeviceID": WANT_UDID,
    "MobileEquipmentIdentifier": "<MEID>",
    "InternationalMobileEquipmentIdentity": "<IMEI>",
}

RAND = str(uuid.uuid4())


def token_plist(extra: dict | None = None, *, serial: str | None = None,
                randomness: str | None = None) -> bytes:
    """AccountToken as NSData: XML plist whose root is an NSDictionary."""
    d = {
        "SerialNumber": serial if serial is not None else DEV["SerialNumber"],
        "UniqueDeviceID": DEV["UniqueDeviceID"],
        "MobileEquipmentIdentifier": DEV["MobileEquipmentIdentifier"],
        "InternationalMobileEquipmentIdentity":
            DEV["InternationalMobileEquipmentIdentity"],
        "ActivationRandomness": randomness if randomness is not None else RAND,
        "AccountID": "probe@example.invalid",
        "Token": "P" * 512,
    }
    if extra:
        d.update(extra)
    return plistlib.dumps(d, fmt=plistlib.FMT_XML)


SIG = "MII" + "A" * 4096 + "=="

# record = top-level Value dict (round-2 proved AccountToken at top level is
# the one handed to _extract_account_token).
def record(token: bytes, *, randomness: str | None = RAND,
           sig: str | SIG = SIG) -> dict:
    r = {"AccountToken": token, "AccountTokenSignature": sig}
    if randomness is not None:
        r["ActivationRandomness"] = randomness
    return r


WRONG_RAND = str(uuid.uuid4())

SEQUENCE: list[tuple[str, dict]] = [
    ("baseline-state", {"Command": "GetActivationStateRequest"}),

    # 1. full contract: identity matches, randomness matches -> cert wall?
    ("create-A", {"Command": "CreateActivationInfoRequest"}),
    ("handle-A-full-token", {"Command": "HandleActivationInfoRequest",
                             "Value": record(token_plist())}),

    # 2. wrong serial -> must be 'Invalid Serial/UDID.' if contract holds
    ("create-B", {"Command": "CreateActivationInfoRequest"}),
    ("handle-B-bad-serial", {"Command": "HandleActivationInfoRequest",
                             "Value": record(token_plist(serial="SERIALBAD1"))}),

    # 3. token randomness differs from record randomness
    ("create-C", {"Command": "CreateActivationInfoRequest"}),
    ("handle-C-bad-randomness",
     {"Command": "HandleActivationInfoRequest",
      "Value": record(token_plist(randomness=WRONG_RAND))}),

    # 4. control: XML string token (round-2 shape) -> 'Failed to retrieve
    #    account token.' proves the NSData check is what moved us forward
    ("create-D", {"Command": "CreateActivationInfoRequest"}),
    ("handle-D-string-token-control",
     {"Command": "HandleActivationInfoRequest",
      "Value": {"AccountToken": "<?xml version='1.0'?><plist><dict/></plist>",
                "AccountTokenSignature": SIG,
                "ActivationRandomness": RAND}}),

    # 5. wrong UDID only
    ("create-E", {"Command": "CreateActivationInfoRequest"}),
    ("handle-E-bad-udid",
     {"Command": "HandleActivationInfoRequest",
      "Value": record(token_plist(), )}),
    # (UDID is fixed in token_plist; mutate after build)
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


def assert_identity(o: dict) -> None:
    bad = []
    if o.get("UniqueDeviceID") != WANT_UDID:
        bad.append(f"UDID={o.get('UniqueDeviceID')}")
    if o.get("SerialNumber") != WANT_SERIAL:
        bad.append(f"serial={o.get('SerialNumber')}")
    if o.get("ProductType") != WANT_MODEL:
        bad.append(f"model={o.get('ProductType')}")
    if bad:
        raise SystemExit(f"WRONG DEVICE ATTACHED ({', '.join(bad)}) -- aborting")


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
    ts = time.strftime("%Y%m%d-%H%M%S")
    res: dict = {"ts": ts, "rand": RAND, "steps": []}

    try:
        d = await create_using_usbmux(serial=WANT_UDID)
    except TypeError:
        d = await create_using_usbmux()
    res["identity"] = await ident(d)
    print("identity:", json.dumps(res["identity"]))
    assert_identity(res["identity"])

    cr = CrashReportsManager(d)
    before = await crash_names(cr)
    res["crash_baseline_n"] = len(before)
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
    # step E: bad UDID variant (built here so UDID can be overridden)
    seq = list(SEQUENCE)
    # step E: token with a wrong UDID
    bad_token = plistlib.dumps({
        "SerialNumber": DEV["SerialNumber"],
        "UniqueDeviceID": "00008101-0000000000000000",
        "MobileEquipmentIdentifier": DEV["MobileEquipmentIdentifier"],
        "InternationalMobileEquipmentIdentity":
            DEV["InternationalMobileEquipmentIdentity"],
        "ActivationRandomness": RAND,
        "AccountID": "probe@example.invalid",
        "Token": "P" * 512,
    }, fmt=plistlib.FMT_XML)
    seq[-1] = ("handle-E-bad-udid",
               {"Command": "HandleActivationInfoRequest",
                "Value": record(bad_token)})

    for i, (label, payload) in enumerate(seq, 1):
        entry: dict = {"i": i, "label": label}
        try:
            r = await asyncio.wait_for(_send(ma, dict(payload)), timeout=60)
            entry["resp"] = repr(r)
        except Exception as e:  # noqa: BLE001
            entry["resp"] = f"ERR {type(e).__name__}: {str(e)[:300]}"
        short = entry["resp"].replace("\n", " ")[:200]
        print(f"  [{i:2d}/{len(seq)}] {label:32s} {short}")
        res["steps"].append(entry)

        if not label.startswith("baseline"):
            try:
                await asyncio.wait_for(
                    _send(ma, {"Command": "GetActivationStateRequest"}), timeout=15)
            except Exception as e:  # noqa: BLE001
                print(f"        !! daemon unresponsive: {type(e).__name__}: {e}")
                await asyncio.sleep(5)
        await asyncio.sleep(0.4)

    await asyncio.sleep(4)
    stop.set()
    await asyncio.sleep(1.0)
    task.cancel()
    try:
        await task
    except BaseException:  # noqa: BLE001
        pass

    after = await crash_names(cr)
    res["crash_after_n"] = len(after)
    res["crash_new"] = sorted(after - before)
    print(f"\ncrash reports after: {len(after)}  NEW: {res['crash_new']}")

    res["identity_after"] = await ident(d)
    print("identity_after:", json.dumps(res["identity_after"]))
    assert_identity(res["identity_after"])

    logf = OUT / f"token-probe-{ts}.jsonl"
    logf.write_text("\n".join(lines), encoding="utf-8")
    mad = [ln for ln in lines if "mobileactivationd" in ln]
    res["log"] = {"file": str(logf), "total": len(lines), "ma_lines": len(mad)}
    print(f"syslog {len(lines)} lines ({len(mad)} mobileactivationd) -> {logf}")

    p = SNAP / f"token-probe-{ts}.json"
    p.write_text(json.dumps(res, indent=2, default=str), encoding="utf-8")
    print(f"\nwrote {p}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
