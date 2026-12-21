"""Combine the ARS gate with a record wrapper the dispatcher accepts.

Observed so far for HandleActivationInfoWithSessionRequest (Value = plist data):
  no ARS + {} / {ARS:..}          -> "Input data is missing activation record."
  {ActivationRecord: rec}         -> "Request contains invalid key: ARS"
  plain record / {iphone-activation:{activation-record:rec}} -> reaches verify

The dispatcher requires BOTH: an "ARS" NSString (base64 -> NSData, handed to
handleActivationInfoWithSession:activationSignature:) and a record wrapper it
can extract. This matrix crosses them and records which handler logs, which
decides whether we reach the non-legacy path (production certificates).

Evidence: lab/snapshots/ws-combo-<stamp>.json
"""
from __future__ import annotations

import asyncio
import base64
import json
import pathlib
import plistlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

CRASH = ("Terminating app due to uncaught exception", "NSInvalidArgumentException",
         "EXC_BAD_ACCESS", "EXC_CRASH", "SIGABRT", "SIGSEGV", "SIGBUS", "SIGILL",
         "panic", "Jetsam")
HANDLER = ("Activation (legacy)", "Activation message",
           "handleActivationInfoWithSession", "handleActivationInfo:")


def b64(raw: bytes) -> str:
    return base64.b64encode(raw).decode()


async def amain() -> int:
    C.ensure_dirs()
    stamp = C.stamp()
    ld = await act.connect()
    lines: list[dict] = []
    stop = asyncio.Event()

    async def reader() -> None:
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    text = str(line)
                    if "mobileactivationd" in text or any(m in text for m in CRASH):
                        lines.append({"t": round(time.time(), 3), "line": text[:1600]})
                    if stop.is_set():
                        break
        except Exception as exc:  # noqa: BLE001
            lines.append({"t": round(time.time(), 3), "line": f"<syslog {type(exc).__name__}: {exc}>"})

    task = asyncio.create_task(reader())
    await asyncio.sleep(1.5)

    evidence: dict = {"started": C.now_iso(), "cases": []}
    try:
        probe = await act.open_session(ld, post_activation=False)
        if probe is None:
            print("session failed")
            return 1
        serial = probe.inner.get("DeviceID", {}).get("SerialNumber")
        bb = probe.inner.get("BasebandRequestInfo") or {}
        ident = {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                    "InternationalMobileEquipmentIdentity2",
                                    "MobileEquipmentIdentifier") if k in bb}
        key, cert = act.rsa_key_and_cert()
        record = act.build_record(ld.udid, serial, act.randomness_of(probe),
                                  key=key, cert=cert, token_extra=ident)
        rec_xml = plistlib.dumps(record)
        nested = {"iphone-activation": {"activation-record": record}}

        CASES: list[tuple[str, dict]] = [
            ("nested, no ARS", dict(nested)),
            ("nested + ARS=b64('test')", {**nested, "ARS": b64(b"test")}),
            ("nested + ARS=b64(record)", {**nested, "ARS": b64(rec_xml)}),
            ("nested + ARS=b64(ActivationInfoXML)",
             {**nested, "ARS": b64(probe.info.get("ActivationInfoXML", b"x"))}),
            ("record + ARS=b64('test')", {**record, "ARS": b64(b"test")}),
            ("plain record (control)", dict(record)),
        ]

        for label, obj in CASES:
            row: dict = {"label": label}
            session = await act.open_session(ld, post_activation=False)
            if session is None:
                row["skip"] = "session"
                evidence["cases"].append(row)
                print(f"  {label:<36} SKIP")
                continue
            mark = len(lines)
            t0 = time.monotonic()
            try:
                result = await act.send(ld, {"Command": "HandleActivationInfoWithSessionRequest",
                                             "Value": plistlib.dumps(obj)})
                row.update({"ms": int((time.monotonic() - t0) * 1000),
                            "innermost": act.innermost(result),
                            "raw": str(result.get("Error", ""))[:2400]})
            except Exception as exc:  # noqa: BLE001
                row["exc"] = f"{type(exc).__name__}: {exc}"
            await asyncio.sleep(0.9)
            window = [e["line"] for e in lines[mark:] if "mobileactivationd" in e["line"]]
            row["handlers"] = [w[:260] for w in window if any(h in w for h in HANDLER)]
            row["crash_lines"] = [w[:300] for w in window if any(m in w for m in CRASH)]
            try:
                alive = await act.command(ld, "GetActivationStateRequest")
                row["alive"] = "Error" not in alive
            except Exception:  # noqa: BLE001
                row["alive"] = False
            evidence["cases"].append(row)
            h = row["handlers"][0][120:230] if row["handlers"] else "-"
            print(f"  {label:<36} {row.get('ms','-'):>5}ms  {str(row.get('innermost',''))[:44]:<44} "
                  f"alive={row['alive']}")
            if row["handlers"]:
                print(f"      handler: {h}")

        evidence["state_after"] = {k: await ld.get_value(key=k)
                                   for k in ("ActivationState", "BrickState")}
    finally:
        stop.set()
        task.cancel()
        try:
            await task
        except asyncio.CancelledError:
            pass
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        out = C.SNAPSHOTS / f"ws-combo-{stamp}.json"
        out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
        print("saved", out)
    return 0


if __name__ == "__main__":
    sys.exit(asyncio.run(amain()))
