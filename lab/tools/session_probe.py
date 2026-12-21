"""Round-4 probe: Stage-2/3 of the activation session protocol.

Static basis (24B156 disasm + tr4mpass session.c):
  - CreateTunnel1SessionInfoRequest returns HandshakeRequestMessage (works).
  - createTunnel1ActivationInfo's block calls
        handleSessionResponse:[block+0x38] withError:   (0x10032b02c)
    and on failure raises 'Failed to establish session.' (0x10032b470).
  - handleSessionResponse (0x1003292c4) parses the arg as a plist dict and
    requires four _isNSData fields:
        HandshakeResponseMessage (0x1003d1b90), serverKP (0x1003d1b78),
        SUInfo                   (0x1003d1b98), FDRBlob  (0x1003d1ba0)
    then dispatch_syncs two blocks (0x100329a7c / 0x100329cc4) and returns
    session->err == 0.

So the session response is supplied by the caller (us), not fetched by the
daemon.  We echo HandshakeRequestMessage back, exactly as tr4mpass's offline
build_offline_handshake() does, and watch whether the error chain moves.
"""
from __future__ import annotations

import os

import asyncio
import json
import plistlib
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

OUT = Path("lab/logs")
SNAP = Path("lab/snapshots")

WANT_UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
WANT_SERIAL = "<DEVICE_SERIAL>"
WANT_MODEL = "iPhone13,2"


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


def _val(resp):
    """Drill to the interesting leaf of a mobileactivation response."""
    try:
        v = resp["Value"]
        if isinstance(v, dict):
            err = v.get("Error") or v.get("NSLocalizedDescription")
            code = v.get("Code")
            extra = {k: x for k, x in v.items()
                     if k not in ("Error", "NSLocalizedDescription", "Code")}
            return f"Code={code} {err!r}" + (f" extra={list(extra)}" if extra else "")
        return repr(v)[:300]
    except Exception:  # noqa: BLE001
        return repr(resp)[:300]


def _chain(resp) -> str:
    """Flatten nested NSUnderlyingError chain into one line."""
    out, cur = [], resp
    seen = 0
    while isinstance(cur, dict) and seen < 8:
        e = cur.get("Error") or cur.get("NSLocalizedDescription")
        c = cur.get("Code")
        if e is None:
            break
        out.append(f"[{c}] {e}")
        cur = cur.get("NSUnderlyingError") or cur.get("UnderlyingError")
        seen += 1
    return "  <-  ".join(out) if out else _val(resp)


async def main() -> int:
    OUT.mkdir(exist_ok=True)
    SNAP.mkdir(exist_ok=True)

    d = await create_using_usbmux()
    before = await ident(d)
    assert_identity(before)
    print(f"identity OK: {before['ProductType']} {before['ProductVersion']} "
          f"state={before['ActivationState']} brick={before['BrickState']}")

    cr = CrashReportsManager(d)
    crashes_before = await crash_names(cr)
    print(f"crashes before: {len(crashes_before)}")

    ma = MobileActivationService(d)
    results: list[dict] = []
    ts = time.strftime("%Y%m%d-%H%M%S")

    async def step(label: str, cmd: dict):
        t0 = time.time()
        try:
            r = await _send(ma, cmd)
        except Exception as e:  # noqa: BLE001
            r = {"_exc": f"{type(e).__name__}: {e}"}
        dt = time.time() - t0
        rec = {"label": label, "req": cmd, "resp": r, "dt": round(dt, 3)}
        results.append(rec)
        print(f"[{label}] ({dt:.2f}s) {_chain(r)}")
        return r

    # --- Stage 1: session info (known to work) -------------------------
    r1 = await step("stage1-session-info",
                    {"Command": "CreateTunnel1SessionInfoRequest"})

    hrm = None
    v1 = (r1 or {}).get("Value")
    if isinstance(v1, dict):
        hrm = v1.get("HandshakeRequestMessage")
    if isinstance(hrm, bytes):
        print(f"  HandshakeRequestMessage: {len(hrm)} bytes")
    else:
        print(f"  HandshakeRequestMessage MISSING (type={type(hrm).__name__})")
        hrm = b""

    # --- Stage 2: offline handshake response (tr4mpass shape) ----------
    def hs(suinfo) -> dict:
        return {
            "HandshakeResponseMessage": hrm if hrm else b"",
            "serverKP": b"",
            "FDRBlob": b"",
            "SUInfo": suinfo,
            "UniqueDeviceID": WANT_UDID,
        }

    # A: SUInfo as empty data (satisfies _isNSData)
    await step("stage3a-createTunnel1-SUdata",
               {"Command": "CreateTunnel1ActivationInfoRequest",
                "Value": hs(b"")})

    # B: SUInfo as empty dict (tr4mpass literal shape)
    await step("stage3b-createTunnel1-SUdict",
               {"Command": "CreateTunnel1ActivationInfoRequest",
                "Value": hs({})})

    # C: legacy CreateActivationInfoRequest with the same Value
    await step("stage3c-create-legacy-SUdata",
               {"Command": "CreateActivationInfoRequest", "Value": hs(b"")})

    # D: control -- no Value at all, to confirm the baseline chain
    await step("control-create-noValue",
               {"Command": "CreateActivationInfoRequest"})

    # E: control -- Value but no handshake keys (isolates which key matters)
    await step("stage3e-create-emptydict",
               {"Command": "CreateActivationInfoRequest", "Value": {}})

    # --- after-state ---------------------------------------------------
    after = await ident(d)
    crashes_after = await crash_names(cr)
    new_crashes = sorted(crashes_after - crashes_before)

    snap = {
        "ts": ts,
        "probe": "session_probe",
        "before": before,
        "after": after,
        "state_unchanged": (before.get("ActivationState") == after.get("ActivationState")
                            and before.get("BrickState") == after.get("BrickState")),
        "new_crashes": new_crashes,
        "crashes_before": len(crashes_before),
        "crashes_after": len(crashes_after),
        "steps": results,
    }
    sp = SNAP / f"session-probe-{ts}.json"
    sp.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    lp = OUT / f"session-probe-{ts}.jsonl"
    lp.write_text("\n".join(json.dumps(r, default=str) for r in results),
                  encoding="utf-8")

    print(f"\nstate after: {after['ActivationState']} / brick={after['BrickState']} "
          f"(unchanged={snap['state_unchanged']})")
    print(f"new crashes: {len(new_crashes)} -> {new_crashes}")
    print(f"snapshot: {sp}")
    return 0


if __name__ == "__main__":
    sys.exit(asyncio.run(main()))
