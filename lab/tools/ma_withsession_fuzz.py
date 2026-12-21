"""Value-type fuzz for HandleActivationInfoWithSessionRequest.

That command does not take the record dict (it answers 'Request missing
required key: Value' and, with raw bytes, NSCocoaErrorDomain 3840 - it parses
Value as a property list/XML). This surfaces a parser that is reached before
the record gate. One fresh tunnel-1 session per case; syslog watched for
mobileactivationd faults; liveness checked after each case.

Value corpus: plist dicts/arrays/strings/data, binary plist, JSON, the device's
own ActivationInfoXML, the stage-3 info, deep/huge/malformed XML, and the live
Albert stage-4 response body.

Evidence:
    lab/snapshots/ma-withsession-fuzz-<stamp>.json
    lab/logs/ma-withsession-fuzz-<stamp>.jsonl
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import sys
import time

import requests

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

CRASH = ("Terminating app due to uncaught exception", "NSInvalidArgumentException",
         "EXC_BAD_ACCESS", "EXC_CRASH", "SIGABRT", "SIGSEGV", "SIGBUS", "SIGILL",
         "Saved type", "panic", "Jetsam")


def deep_xml(depth: int) -> bytes:
    return (b'<?xml version="1.0"?><plist version="1.0"><dict><key>k</key>'
            + b"<dict><key>k</key>" * depth + b"<string>x</string>"
            + b"</dict>" * (depth + 1) + b"</plist>")


def cases() -> list[tuple[str, object]]:
    return [
        ("value:empty", b""),
        ("value:zeros16", b"\x00" * 16),
        ("value:xml-empty-dict", plistlib.dumps({})),
        ("value:xml-array", plistlib.dumps([1, 2, 3])),
        ("value:xml-string", plistlib.dumps("hello")),
        ("value:xml-data", plistlib.dumps(b"\x00\x01")),
        ("value:bplist-dict", plistlib.dumps({}, fmt=plistlib.FMT_BINARY)),
        ("value:json", b"{}"),
        ("value:bytes-text", b"hello world"),
        ("value:deep-1024", deep_xml(1024)),
        ("value:huge-string", plistlib.dumps("A" * (512 * 1024))),
        ("value:xml-bad", b"<?xml version='1.0'?><plist><dict><key>x</key></dict>"),
        ("value:xml-trunc", plistlib.dumps({"a": "b"})[:-7]),
        ("value:session-xml", "SESSION_XML"),
        ("value:session-info", "SESSION_INFO"),
        ("value:session-record", "SESSION_RECORD"),
        ("value:albert-body", "ALBERT_BODY"),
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
                    if "mobileactivationd" in text or any(m in text for m in CRASH):
                        lines.append({"t": round(time.time(), 3), "line": text[:1800]})
                    if stop.is_set():
                        break
        except Exception as exc:  # noqa: BLE001
            lines.append({"t": round(time.time(), 3), "line": f"<syslog {type(exc).__name__}: {exc}>"})

    task = asyncio.create_task(reader())
    await asyncio.sleep(1.5)

    evidence: dict = {"started": C.now_iso(), "cases": []}
    try:
        # One session supplies the real XML/info and the Albert stage-4 body.
        session = await act.open_session(ld, post_activation=False)
        if session is None:
            print("session failed")
            return 1
        stage_xml = session.info.get("ActivationInfoXML")
        stage_info = dict(session.info)
        key, cert = act.rsa_key_and_cert()
        record = act.build_record(ld.udid, session.inner.get("DeviceID", {}).get("SerialNumber"),
                                  act.randomness_of(session), key=key, cert=cert,
                                  token_extra={k: v for k, v in
                                               (session.inner.get("BasebandRequestInfo") or {}).items()
                                               if k.startswith("InternationalMobileEquipmentIdentity")
                                               or k == "MobileEquipmentIdentifier"})
        albert_body = b""
        try:
            resp = requests.post(
                act.ACT_URL,
                data={"activation-info": plistlib.dumps(stage_info)},
                headers={"Accept": "application/xml", "User-Agent": act.USER_AGENT,
                         "Expect": "100-continue"},
                timeout=30,
            )
            albert_body = resp.content
            evidence["albert"] = {"status": resp.status_code, "len": len(albert_body),
                                  "ctype": resp.headers.get("Content-Type")}
            print(f"[*] albert stage 4: {resp.status_code} {len(albert_body)} B")
        except Exception as exc:  # noqa: BLE001
            evidence["albert"] = {"error": f"{type(exc).__name__}: {exc}"}

        for label, value in cases():
            if value == "SESSION_XML":
                payload = stage_xml
            elif value == "SESSION_INFO":
                payload = stage_info
            elif value == "SESSION_RECORD":
                payload = record
            elif value == "ALBERT_BODY":
                payload = albert_body or b""
            else:
                payload = value
            mark = len(lines)
            t0 = time.monotonic()
            result = await act.send(ld, {"Command": "HandleActivationInfoWithSessionRequest", "Value": payload})
            row: dict = {"label": label, "ms": int((time.monotonic() - t0) * 1000),
                         "innermost": act.innermost(result),
                         "raw": str(result.get("Error", ""))[:900]}
            await asyncio.sleep(0.8)
            window = [e["line"] for e in lines[mark:] if "mobileactivationd" in e["line"]]
            row["daemon_logs"] = window[-3:]
            row["crash_lines"] = [w[:300] for w in window if any(m in w for m in CRASH)]
            alive = await act.command(ld, "GetActivationStateRequest")
            row["alive"] = "Error" not in alive
            evidence["cases"].append(row)
            print(f"  {label:<26} {row['ms']:>5}ms  {row['innermost'][:60]:<60} alive={row['alive']} crash={len(row['crash_lines'])}")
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

    log_path = C.LOGS / f"ma-withsession-fuzz-{stamp}.jsonl"
    log_path.write_text("\n".join(json.dumps(e, ensure_ascii=False) for e in lines), encoding="utf-8")
    out = C.SNAPSHOTS / f"ma-withsession-fuzz-{stamp}.json"
    out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
    print(f"[*] logs: {log_path}")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
