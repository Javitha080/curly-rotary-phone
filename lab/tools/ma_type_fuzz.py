"""Type-confusion fuzz of the identity fields parsed before the signature gate.

The deepest pre-signature path is IMEI/MEID validation inside AccountToken.
This feeds every plist type into InternationalMobileEquipmentIdentity,
InternationalMobileEquipmentIdentity2, MobileEquipmentIdentifier, SerialNumber
and the record-level identity, one case per fresh session, and watches
mobileactivationd liveness plus the crash-report directory for new reports.

No destructive writes; only HandleActivationInfoRequest payloads.

Evidence:
    lab/snapshots/ma-type-fuzz-<stamp>.json
    lab/logs/ma-type-fuzz-<stamp>.jsonl
"""
from __future__ import annotations

import asyncio
import datetime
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

from pymobiledevice3.services.crash_reports import CrashReportsManager  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

CRASH = ("Terminating app due to uncaught exception", "NSInvalidArgumentException",
         "EXC_BAD_ACCESS", "EXC_CRASH", "SIGABRT", "SIGSEGV", "SIGBUS", "SIGILL",
         "Saved type", "panic", "Jetsam", "mobileactivationd")

IMEI = "<IMEI>"
IMEI2 = "<IMEI2>"
MEID = "<MEID>"


def corpus() -> list[tuple[str, object]]:
    big = "9" * 4096
    return [
        ("str-normal", IMEI),
        ("str-empty", ""),
        ("str-zero", "0"),
        ("str-14", "<MEID>"),
        ("str-16", "<IMEI>8"),
        ("str-1000", "3" * 1000),
        ("str-4096", big),
        ("str-alpha", "abcdefghijklmno"),
        ("str-mixed", "35336abc2117998"),
        ("str-nul-mid", "35336\x0012117998"),
        ("str-unicode", "\u0661\u0662\u0663\u0664"),
        ("str-newline", "353361\n732117998"),
        ("str-format", "%@%n%p%s"),
        ("str-xml", "35336<>&\"'17998"),
        ("str-plus", "+<IMEI>"),
        ("str-space", "35336 1732117998"),
        ("int-ok", 123456789012347),  # synthetic Luhn-valid IMEI shape
        ("int-neg", -1),
        ("int-zero", 0),
        ("int-max", 2**63 - 1),
        ("real", 1.5),
        ("bool-true", True),
        ("bool-false", False),
        ("data", b"\x00\x01\x02\x03"),
        ("data-empty", b""),
        ("array-empty", []),
        ("array-ints", [1, 2, 3]),
        ("array-strings", [IMEI]),
        ("dict-empty", {}),
        ("dict-str", {"a": "b"}),
        ("dict-imei", {"IMEI": IMEI}),
        ("date", datetime.datetime(2020, 1, 1, tzinfo=datetime.timezone.utc)),
    ]


def build(session, ld, key, cert, field, value):
    bb = session.inner.get("BasebandRequestInfo") or {}
    ident = {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                "InternationalMobileEquipmentIdentity2",
                                "MobileEquipmentIdentifier") if bb.get(k)}
    serial = session.inner.get("DeviceID", {}).get("SerialNumber")
    token = {"SerialNumber": serial, "UniqueDeviceID": ld.udid,
             "ActivationRandomness": act.randomness_of(session), **ident}
    token[field] = value
    token_bytes = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
    record = {
        "AccountToken": token_bytes,
        "AccountTokenXML": plistlib.dumps(token, fmt=plistlib.FMT_XML),
        "AccountTokenSignature": key.sign(token_bytes, padding.PKCS1v15(), hashes.SHA256()),
        "DeviceCertificate": cert,
        "SerialNumber": serial,
        "UniqueDeviceID": ld.udid,
        "LDActivationVersion": 2,
        "ActivationRandomness": act.randomness_of(session),
    }
    return record


from cryptography.hazmat.primitives import hashes  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import padding  # noqa: E402


async def crash_snapshot(ld) -> list[str]:
    try:
        async with CrashReportsManager(ld) as mgr:
            return [x for x in await mgr.ls("/", depth=1) if "mobileactivation" in x.lower()]
    except Exception:  # noqa: BLE001
        return []


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    stamp = C.stamp()
    lines: list[dict] = []
    stop = asyncio.Event()

    async def reader() -> None:
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    text = str(line)
                    if any(m in text for m in CRASH):
                        lines.append({"t": round(time.time(), 3), "line": text[:1800]})
                    if stop.is_set():
                        break
        except Exception as exc:  # noqa: BLE001
            lines.append({"t": round(time.time(), 3), "line": f"<syslog {type(exc).__name__}: {exc}>"})

    task = asyncio.create_task(reader())
    await asyncio.sleep(1.0)
    snap: dict = {"started": C.now_iso(), "cases": []}
    try:
        snap["crash_before"] = await crash_snapshot(ld)
        warm = await act.open_session(ld, post_activation=False)
        if warm is None:
            print("warm failed")
            return 1
        for field in ("InternationalMobileEquipmentIdentity",
                      "InternationalMobileEquipmentIdentity2",
                      "MobileEquipmentIdentifier", "SerialNumber"):
            for label, value in corpus():
                row: dict = {"field": field, "case": label}
                mark = len(lines)
                for attempt in (1, 2):
                    try:
                        session = await act.open_session(ld, post_activation=False)
                    except Exception as exc:  # noqa: BLE001
                        row["error"] = f"open_session {type(exc).__name__}: {exc}"
                        break
                    if session is None:
                        row["error"] = "open_session none"
                        break
                    key, cert = act.rsa_key_and_cert()
                    try:
                        record = build(session, ld, key, cert, field, value)
                    except Exception as exc:  # noqa: BLE001
                        row["error"] = f"build {type(exc).__name__}: {exc}"
                        break
                    result = await act.send(ld, {"Command": "HandleActivationInfoRequest",
                                                 "Value": record})
                    raw = str(result.get("Error", ""))
                    row.setdefault("attempts", []).append({
                        "n": attempt, "innermost": act.innermost(result),
                        "race": ("Invalid Randomness" in raw or "Invalid activation nonce" in raw),
                        "raw": raw[:1000],
                    })
                    if not row["attempts"][-1]["race"]:
                        break
                if row.get("attempts"):
                    row["final"] = row["attempts"][-1]["innermost"]
                else:
                    row["final"] = row.get("error", "<none>")
                await asyncio.sleep(0.4)
                window = [e["line"] for e in lines[mark:]]
                row["crash_lines"] = [w[:300] for w in window if any(m in w for m in CRASH)]
                try:
                    check = await act.command(ld, "GetActivationStateRequest")
                    row["alive"] = "Error" not in check and "error" not in str(check).lower()
                except Exception as exc:  # noqa: BLE001
                    row["alive"] = False
                    row["alive_error"] = f"{type(exc).__name__}: {exc}"
                snap["cases"].append(row)
                print(f"  {field[:18]:<18} {label:<14} {str(row['final'])[:64]:<64} "
                      f"alive={row['alive']} crash={len(row['crash_lines'])}")
        snap["crash_after"] = await crash_snapshot(ld)
        snap["new_crashes"] = [x for x in snap["crash_after"] if x not in snap["crash_before"]]
        snap["state_after"] = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
        snap["boot_after"] = await ld.get_value(key="BootSessionID")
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
    logp = C.LOGS / f"ma-type-fuzz-{stamp}.jsonl"
    logp.write_text("\n".join(json.dumps(e, ensure_ascii=False) for e in lines), encoding="utf-8")
    out = C.SNAPSHOTS / f"ma-type-fuzz-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"new crashes: {snap.get('new_crashes')}")
    print(f"[*] logs: {logp}")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
