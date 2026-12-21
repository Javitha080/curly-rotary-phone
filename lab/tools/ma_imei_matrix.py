"""IMEI/MEID-bound record matrix against the live daemon.

Every case opens a fresh tunnel-1 session, reads the device's own
BasebandRequestInfo (IMEI/IMEI2/MEID/baseband serial) and builds the record
from those exact values - zero hardcoded identities. One submission per
session. Records the innermost error, daemon pid transitions and liveness.

Cases test where the identity block has to live:
    token, record top level, the device's own ActivationInfoXML, DeviceInfo /
    BasebandRequestInfo dicts, and the full stage-3 Value.

Evidence:
    lab/snapshots/ma-imei-matrix-<stamp>.json
    lab/logs/ma-imei-matrix-<stamp>.jsonl
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import re
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

CRASH_MARKERS = (
    "Terminating app due to uncaught exception", "NSInvalidArgumentException",
    "EXC_BAD_ACCESS", "EXC_CRASH", "SIGABRT", "SIGSEGV", "SIGBUS", "SIGILL",
    "Saved type", "ReportCrash", "panic",
)
PID = re.compile(r"mobileactivationd(?:\([^)]*\))?\[(\d+)\]")


def identity_of(session) -> dict:
    bb = session.inner.get("BasebandRequestInfo", {}) or {}
    out = {}
    for key in ("InternationalMobileEquipmentIdentity", "InternationalMobileEquipmentIdentity2",
                "MobileEquipmentIdentifier"):
        if bb.get(key):
            out[key] = bb[key]
    if bb.get("BasebandSerialNumber"):
        out["BasebandSerialNumber"] = bb["BasebandSerialNumber"]
    return out


def cases(session) -> list[tuple[str, dict, dict | None]]:
    uid = identity_of(session)
    imei = uid.get("InternationalMobileEquipmentIdentity")
    imei2 = uid.get("InternationalMobileEquipmentIdentity2")
    meid = uid.get("MobileEquipmentIdentifier")
    dev_info = session.inner.get("DeviceInfo", {}) or {}
    bb_info = session.inner.get("BasebandRequestInfo", {}) or {}
    xml = session.info.get("ActivationInfoXML")

    short = {k: uid[k] for k in ("InternationalMobileEquipmentIdentity",
                                 "InternationalMobileEquipmentIdentity2",
                                 "MobileEquipmentIdentifier") if k in uid}

    def rec(record_extra=None, token_extra=None, options=None):
        return dict(record_extra=record_extra, token_extra=token_extra, options=options)

    return [
        ("baseline", {}, None),
        ("token:imei1", {}, {"IMEI": imei}),
        ("token:identity3", {}, dict(short)),
        ("token:identity3+options", {}, dict(short)),
        ("token:IMEI+Intl (notes case 7)", {}, {"IMEI": imei, "InternationalMobileEquipmentIdentity": imei}),
        ("record:imei1", {"IMEI": imei}, None),
        ("record:identity3", dict(short), None),
        ("both:identity3", dict(short), dict(short)),
        ("token:devices-dicts", {}, {"DeviceInfo": dev_info, "BasebandRequestInfo": bb_info}),
        ("record:devices-dicts", {"DeviceInfo": dev_info, "BasebandRequestInfo": bb_info}, None),
        ("record:activationinfoxml", {"ActivationInfoXML": xml}, None),
        ("record:xml+identity", {"ActivationInfoXML": xml, **short}, None),
        ("record:xml+token-identity", {"ActivationInfoXML": xml}, dict(short)),
        ("value:stage3-verbatim", None, None),          # special-cased below
        ("token:imei2-only", {}, {"IMEI": imei2}),
        ("token:meid-only", {}, {"MEID": meid}),
    ]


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
                    if "mobileactivationd" in text or any(m in text for m in CRASH_MARKERS):
                        lines.append({"t": round(time.time(), 3), "line": text[:1800]})
                    if stop.is_set():
                        break
        except Exception as exc:  # noqa: BLE001
            lines.append({"t": round(time.time(), 3), "line": f"<syslog {type(exc).__name__}: {exc}>"})

    task = asyncio.create_task(reader())
    await asyncio.sleep(1.5)

    evidence: dict = {"started": C.now_iso(), "serial_suffix": "", "identity_source": None,
                      "cases": [], "pids": []}
    try:
        # One throwaway session to learn the labels (identities come from it too).
        probe = await act.open_session(ld, post_activation=False)
        if probe is None:
            print("session failed")
            return 1
        evidence["identity_source"] = identity_of(probe)
        evidence["serial_suffix"] = (probe.inner.get("DeviceID", {}).get("SerialNumber") or "")[-4:]
        labels = [label for label, _, _ in cases(probe)]
        print(f"[*] identities from device: {list(evidence['identity_source'])}")
        for label in labels:
            row: dict = {"label": label}
            session = await act.open_session(ld, post_activation=False)
            if session is None:
                row["skip"] = "session failed"
                evidence["cases"].append(row)
                print(f"  {label:<32} SKIP session")
                continue
            built = None
            for cand_label, record_extra, token_extra in cases(session):
                if cand_label == label:
                    built = (record_extra, token_extra)
                    break
            record_extra, token_extra = built or ({}, None)
            key, cert = act.rsa_key_and_cert()
            mark = len(lines)
            t0 = time.monotonic()
            if label == "value:stage3-verbatim":
                payload_value = dict(session.info)
            else:
                payload_value = act.build_record(ld.udid, session.inner.get("DeviceID", {}).get("SerialNumber") or "",
                                                 act.randomness_of(session), key=key, cert=cert,
                                                 record_extra=record_extra, token_extra=token_extra)
            request = {"Command": "HandleActivationInfoRequest", "Value": payload_value}
            if label.endswith("+options"):
                request["Options"] = act.OPTIONS_SKIP
            result = await act.send(ld, request)
            row["ms"] = int((time.monotonic() - t0) * 1000)
            row["innermost"] = act.innermost(result)
            row["randomness_match"] = act.parse_randomness(result)
            row["raw_len"] = len(str(result.get("Error", "")))
            await asyncio.sleep(1.0)
            window = [e["line"] for e in lines[mark:]]
            row["pids"] = sorted({p for line in window for p in PID.findall(line)})
            row["crash_lines"] = [line[:400] for line in window if any(m in line for m in CRASH_MARKERS)]
            alive = await act.command(ld, "GetActivationStateRequest")
            row["alive"] = act.innermost(alive) in ("NO ERROR", "Unactivated") or "Error" not in alive
            evidence["cases"].append(row)
            print(f"  {label:<32} {row['ms']:>5}ms  {row['innermost'][:64]:<64} pids={row['pids']} crash={len(row['crash_lines'])}")
        evidence["state_after"] = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
        evidence["boot_after"] = await ld.get_value(key="BootSessionID")
        evidence["final"] = await act.command(ld, "GetActivationStateRequest")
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

    log_path = C.LOGS / f"ma-imei-matrix-{stamp}.jsonl"
    log_path.write_text("\n".join(json.dumps(e, ensure_ascii=False) for e in lines), encoding="utf-8")
    out = C.SNAPSHOTS / f"ma-imei-matrix-{stamp}.json"
    out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
    print(f"[*] logs: {log_path}")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
