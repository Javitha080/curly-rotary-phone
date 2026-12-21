"""Record-parser fault oracle for mobileactivationd, with syslog attribution.

Each case runs on a fresh tunnel-1 session (one submission per session is the
documented limit), builds a self-signed RSA record carrying the live
ActivationRandomness, applies one structural mutation, submits it, and records
the innermost error. A syslog watcher attributes any crash line to the daemon.

Evidence:
    lab/snapshots/ma-record-fuzz-<stamp>.json
    lab/logs/ma-record-fuzz-<stamp>.jsonl
"""
from __future__ import annotations

import argparse
import asyncio
import json
import pathlib
import plistlib
import random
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
    "Saved type", "ReportCrash", "Jetsam", "panic",
)


def deep_xml(depth: int) -> bytes:
    head = b'<?xml version="1.0" encoding="UTF-8"?><plist version="1.0">'
    body = b"<dict><key>k</key>" * depth + b"<string>x</string>" + b"</dict>" * depth
    return head + body + b"</plist>"


def deep_bplist(depth: int) -> bytes:
    obj: object = "x"
    for _ in range(depth):
        obj = {"k": obj}
    return plistlib.dumps(obj)


def dtd_entities() -> bytes:
    ents = ["<!ENTITY a0 'lol'>"]
    for i in range(1, 12):
        ents.append(f"<!ENTITY a{i} '&a{i-1};&a{i-1};&a{i-1};&a{i-1};&a{i-1};'>")
    return (
        '<?xml version="1.0"?><!DOCTYPE plist ['
        + "".join(ents)
        + ']><plist version="1.0"><string>&a11;</string></plist>'
    ).encode()


def cases(base: dict, randomness: str) -> list[tuple[str, dict]]:
    """(label, record) pairs; base is a valid record for this session."""
    out: list[tuple[str, dict]] = [("baseline", dict(base))]

    def mut(label: str, key: str, value) -> None:
        try:
            rec = dict(base)
            rec[key] = value
            out.append((label, rec))
        except Exception:
            pass

    # AccountTokenXML: a plist parsed on device after the nonce check.
    mut("xml:empty", "AccountTokenXML", b"")
    mut("xml:rand256", "AccountTokenXML", random.randbytes(256))
    mut("xml:trunc-1", "AccountTokenXML", base["AccountTokenXML"][:-1])
    mut("xml:flip-mid", "AccountTokenXML",
        base["AccountTokenXML"][:40] + bytes([base["AccountTokenXML"][40] ^ 0xFF]) + base["AccountTokenXML"][41:])
    mut("xml:dtd-entities", "AccountTokenXML", dtd_entities())
    mut("xml:deep-4096", "AccountTokenXML", deep_xml(4096))
    mut("xml:huge-attr", "AccountTokenXML",
        b'<?xml version="1.0"?><plist version="1.0"><dict><key>k</key><string a="'
        + b"A" * (512 * 1024) + b'">v</string></dict></plist>')
    mut("xml:bad-utf8", "AccountTokenXML", deep_xml(2).replace(b"<string>x</string>", b"<string>\xff\xfe</string>"))
    mut("xml:nul", "AccountTokenXML", deep_xml(2).replace(b"<string>x</string>", b"<string>a\x00b</string>"))
    mut("xml:root-array", "AccountTokenXML", b'<?xml version="1.0"?><plist version="1.0"><array><string>x</string></array></plist>')
    mut("xml:dup-keys-20k", "AccountTokenXML",
        b'<?xml version="1.0"?><plist version="1.0"><dict>'
        + b"<key>k</key><string>v</string>" * 20000 + b"</dict></plist>")

    # AccountToken: binary plist.
    mut("token:empty", "AccountToken", b"")
    mut("token:rand256", "AccountToken", random.randbytes(256))
    try:
        mut("token:deep-4096", "AccountToken", deep_bplist(4096))
    except RecursionError:
        pass
    mut("token:flip-mid", "AccountToken",
        base["AccountToken"][:20] + bytes([base["AccountToken"][20] ^ 0xFF]) + base["AccountToken"][21:])

    # Signature and certificate material.
    mut("sig:empty", "AccountTokenSignature", b"")
    mut("sig:1", "AccountTokenSignature", b"\x00")
    mut("sig:16384", "AccountTokenSignature", random.randbytes(16384))
    mut("cert:empty", "DeviceCertificate", b"")
    mut("cert:rand4k", "DeviceCertificate", random.randbytes(4096))
    mut("cert:trunc", "DeviceCertificate", base["DeviceCertificate"][:100])
    mut("cert:huge", "DeviceCertificate", b"\x30" * (1024 * 1024))

    # Scalar fields.
    mut("serial:huge", "SerialNumber", "A" * (256 * 1024))
    mut("udid:int", "UniqueDeviceID", 0xFFFFFFFF)
    mut("randomness:int", "ActivationRandomness", 12345)
    mut("ldver:huge", "LDActivationVersion", 2 ** 62)
    return out


async def amain(args) -> int:
    C.ensure_dirs()
    ld = await act.connect()
    serial = await ld.get_value(key="SerialNumber")
    boot = await ld.get_value(key="BootSessionID")
    key, cert = act.rsa_key_and_cert()
    stamp = C.stamp()
    dummy = {
        "AccountTokenXML": b"<?xml version='1.0'?><plist/>" + b" " * 64,
        "AccountToken": b"bplist00" + b"\x00" * 64,
        "AccountTokenSignature": b"\x00" * 8,
        "DeviceCertificate": b"\x30" * 128,
    }
    labels = [label for label, _ in cases(dummy, "00000000-0000-0000-0000-000000000000")]
    if args.max_cases:
        labels = labels[: args.max_cases]

    lines: list[dict] = []
    stop = asyncio.Event()

    async def reader() -> None:
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    text = str(line)
                    if "mobileactivationd" in text or any(m in text for m in CRASH_MARKERS):
                        lines.append({"t": round(time.time(), 3), "line": text[:2000]})
                    if stop.is_set():
                        break
        except Exception as exc:  # noqa: BLE001
            lines.append({"t": round(time.time(), 3), "line": f"<syslog {type(exc).__name__}: {exc}>"})

    task = asyncio.create_task(reader())
    await asyncio.sleep(2.0)

    evidence: dict = {
        "started": C.now_iso(), "boot": boot, "serial_suffix": (serial or "")[-4:],
        "cases": [], "final": None,
    }
    # Consume any session left pending by an earlier run: the first submission
    # after an unconsumed session fails the nonce check and would skew baseline.
    try:
        warm = await act.open_session(ld, post_activation=False)
        if warm is not None:
            warm_rec = act.build_record(ld.udid, serial, act.randomness_of(warm), key=key, cert=cert)
            evidence["warmup"] = act.innermost(
                await act.send(ld, {"Command": "HandleActivationInfoRequest", "Value": warm_rec})
            )
            print(f"[*] warmup: {evidence['warmup']}")
    except Exception as exc:  # noqa: BLE001
        evidence["warmup"] = f"<{type(exc).__name__}: {exc}>"
    try:
        for label in labels:
            t0 = time.monotonic()
            row: dict = {"label": label}
            session = await act.open_session(ld, post_activation=False)
            if session is None:
                row["skip"] = "session failed"
                evidence["cases"].append(row)
                print(f"  {label:<20} SKIP session")
                continue
            randomness = act.randomness_of(session)
            base = act.build_record(ld.udid, serial, randomness, key=key, cert=cert)
            payload = None
            for case_label, rec in cases(base, randomness):
                if case_label == label:
                    payload = rec
                    break
            if payload is None:
                payload = dict(base, AccountTokenXML=deep_xml(2))
            mark = len(lines)
            t1 = time.monotonic()
            result = await act.send(ld, {"Command": "HandleActivationInfoRequest", "Value": payload})
            row["ms"] = int((time.monotonic() - t1) * 1000)
            row["innermost"] = act.innermost(result)
            row["randomness_match"] = act.parse_randomness(result)
            row["total_ms"] = int((time.monotonic() - t0) * 1000)
            await asyncio.sleep(1.2)
            new = [entry for entry in lines[mark:] if "mobileactivationd" in entry["line"]]
            row["daemon_logs"] = [e["line"][:400] for e in new[-4:]]
            row["crash_lines"] = [e["line"][:400] for e in new if any(m in e["line"] for m in CRASH_MARKERS)]
            alive = await act.command(ld, "GetActivationStateRequest")
            row["alive"] = act.innermost(alive) == "NO ERROR"
            evidence["cases"].append(row)
            print(f"  {label:<20} {row.get('ms'):>5}ms  {row['innermost'][:70]}  alive={row['alive']} crash={len(row['crash_lines'])}")
        evidence["final"] = await act.command(ld, "GetActivationStateRequest")
        evidence["final_state"] = (evidence["final"].get("Value") if isinstance(evidence["final"], dict) else None)
        evidence["state_after"] = {
            k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")
        }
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

    log_path = C.LOGS / f"ma-record-fuzz-{stamp}.jsonl"
    log_path.write_text("\n".join(json.dumps(e, ensure_ascii=False) for e in lines), encoding="utf-8")
    out = C.SNAPSHOTS / f"ma-record-fuzz-{stamp}.json"
    out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
    print(f"[*] logs: {log_path}")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--max-cases", type=int, default=0)
    a = ap.parse_args()
    C.setup_console()
    raise SystemExit(asyncio.run(amain(a)))
