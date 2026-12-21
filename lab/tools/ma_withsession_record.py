"""Find the record wrapper HandleActivationInfoWithSessionRequest expects.

Value must be *serialized plist data* (XML parses; malformed XML falls back to
OpenStep ASCII and emits CFOldStylePlist errors). An empty dict yields
'Input data is missing activation record.', so the command looks for a named
record container. This probe serializes the identity-bearing record under every
plausible wrapper key and reports where extraction succeeds.

Fresh session per case; crash/liveness watched.

Evidence: lab/snapshots/ma-withsession-record-<stamp>.json
"""
from __future__ import annotations

import asyncio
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
         "Saved type", "panic", "Jetsam")


def wrappers(record: dict, stage_info: dict, stage_xml: bytes) -> list[tuple[str, bytes]]:
    out: list[tuple[str, bytes]] = []

    def add(label: str, obj) -> None:
        try:
            out.append((label, plistlib.dumps(obj)))
        except Exception:  # noqa: BLE001
            pass

    add("record-serialized", record)
    add("nested iphone-activation/activation-record", {"iphone-activation": {"activation-record": record}})
    add("activation-record", {"activation-record": record})
    add("ActivationRecord", {"ActivationRecord": record})
    add("activation_record", {"activation_record": record})
    add("iphone-activation/record", {"iphone-activation": {"record": record}})
    add("iphone-activation=record", {"iphone-activation": record})
    add("nested+stage3-info", {"iphone-activation": {"activation-record": record}, **stage_info})
    add("nested+stage3-xml", {"iphone-activation": {"activation-record": record},
                              "ActivationInfoXML": stage_xml})
    add("nested+binary", {"iphone-activation": {"activation-record": record}})
    # binary variant of the nested form
    try:
        out[-1] = ("nested+binary", plistlib.dumps({"iphone-activation": {"activation-record": record}},
                                                   fmt=plistlib.FMT_BINARY))
    except Exception:  # noqa: BLE001
        pass
    return out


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
        # One session to generate labels and the real stage-3 material.
        probe = await act.open_session(ld, post_activation=False)
        if probe is None:
            print("session failed")
            return 1
        bb = probe.inner.get("BasebandRequestInfo") or {}
        ident = {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                    "InternationalMobileEquipmentIdentity2",
                                    "MobileEquipmentIdentifier") if bb.get(k)}
        serial = probe.inner.get("DeviceID", {}).get("SerialNumber")
        key, cert = act.rsa_key_and_cert()
        base_record = act.build_record(ld.udid, serial, act.randomness_of(probe),
                                       key=key, cert=cert, token_extra=ident)
        labels = [label for label, _ in wrappers(base_record, dict(probe.info),
                                                 probe.info.get("ActivationInfoXML", b""))]

        for label in labels:
            row: dict = {"label": label}
            session = await act.open_session(ld, post_activation=False)
            if session is None:
                row["skip"] = "session"
                evidence["cases"].append(row)
                print(f"  {label:<48} SKIP")
                continue
            key, cert = act.rsa_key_and_cert()
            record = act.build_record(ld.udid, session.inner.get("DeviceID", {}).get("SerialNumber"),
                                      act.randomness_of(session), key=key, cert=cert,
                                      token_extra=ident)
            payload = None
            for cand_label, data in wrappers(record, dict(session.info),
                                             session.info.get("ActivationInfoXML", b"")):
                if cand_label == label:
                    payload = data
                    break
            mark = len(lines)
            t0 = time.monotonic()
            result = await act.send(ld, {"Command": "HandleActivationInfoWithSessionRequest",
                                         "Value": payload or b""})
            row.update({"ms": int((time.monotonic() - t0) * 1000),
                        "innermost": act.innermost(result),
                        "raw": str(result.get("Error", ""))[:2000]})
            await asyncio.sleep(0.8)
            window = [e["line"] for e in lines[mark:] if "mobileactivationd" in e["line"]]
            row["crash_lines"] = [w[:300] for w in window if any(m in w for m in CRASH)]
            alive = await act.command(ld, "GetActivationStateRequest")
            row["alive"] = "Error" not in alive
            evidence["cases"].append(row)
            print(f"  {label:<48} {row['ms']:>5}ms  {row['innermost'][:66]:<66} alive={row['alive']} crash={len(row['crash_lines'])}")
        evidence["state_after"] = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
        evidence["boot_after"] = await ld.get_value(key="BootSessionID")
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
    out = C.SNAPSHOTS / f"ma-withsession-record-{stamp}.json"
    out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
