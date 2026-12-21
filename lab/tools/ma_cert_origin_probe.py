"""Which key does the first (default) validation call actually use?

The factory retry in `_load_and_validate_activation_record` masks the first
call's error. Syslog showed exactly one SecKeyVerifySignature failure and it
was against a 1024-bit RSA key - the Apple factory root, i.e. the retry - not
against the 2048-bit record certificate. This probe forces visible size
differences to identify the first call's verifying key:

  valid-4096   cert 4096-bit, signature by the same key (should pass)
  mismatch-4096  cert 4096-bit A, signature by unrelated 4096-bit B (logs 4096)
  valid-2048   control, cert 2048-bit and matching signature
  no-cert      no AccountTokenCertificate (first call cannot verify)

Options are empty so the loader supplies its own first-call options.

Evidence:
    lab/snapshots/ma-cert-origin-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import re
import ssl
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography.hazmat.primitives import hashes  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import padding, rsa  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

CASES = [
    ("valid-4096", 4096, True, True),
    ("mismatch-4096", 4096, False, True),
    ("valid-2048", 2048, True, True),
    ("no-cert", 2048, True, False),
]


def ident(inner: dict) -> dict:
    bb = inner.get("BasebandRequestInfo") or {}
    return {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                               "InternationalMobileEquipmentIdentity2",
                               "MobileEquipmentIdentifier") if bb.get(k)}


def pem(der: bytes) -> bytes:
    return ssl.DER_cert_to_PEM_cert(der).encode()


def build(session, serial, udid, bits, match, with_cert):
    key, cert = act.rsa_key_and_cert(bits)
    signer = key
    if not match:
        signer, _ = act.rsa_key_and_cert(bits)
    token = {"SerialNumber": serial, "UniqueDeviceID": udid,
             "ActivationRandomness": act.randomness_of(session)}
    token.update(ident(session.inner))
    blob = plistlib.dumps(token, fmt=plistlib.FMT_XML)
    record = {
        "AccountToken": blob,
        "AccountTokenXML": blob,
        "AccountTokenSignature": signer.sign(blob, padding.PKCS1v15(), hashes.SHA1()),
        "SerialNumber": serial,
        "UniqueDeviceID": udid,
        "LDActivationVersion": 2,
        "ActivationRandomness": act.randomness_of(session),
    }
    if with_cert:
        record["AccountTokenCertificate"] = pem(cert)
    return record


async def amain() -> int:
    C.ensure_dirs()
    stamp = C.stamp()
    device = json.loads((C.ROOT / "lab" / "device-info.json").read_text(encoding="utf-8"))
    serial = device["SerialNumber"]
    ld = await act.connect()
    lines: list[dict] = []
    mark = 0

    async def reader() -> None:
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    text = str(line)
                    if "SecKeyVerifySignature" in text or "mobileactivationd" in text:
                        lines.append({"t": round(time.time(), 3), "line": text[:4000]})
        except Exception as exc:  # noqa: BLE001
            lines.append({"t": round(time.time(), 3), "line": f"<syslog {type(exc).__name__}: {exc}>"})

    task = asyncio.create_task(reader())
    await asyncio.sleep(1.5)
    snap: dict = {"started": C.now_iso(), "cases": []}
    for label, bits, match, with_cert in CASES:
        session = await act.open_session(ld, post_activation=False)
        if session is None:
            snap["cases"].append({"label": label, "error": "<session failed>"})
            continue
        record = build(session, serial, ld.udid, bits, match, with_cert)
        start_idx = len(lines)
        result = await act.send(ld, {"Command": "HandleActivationInfoRequest",
                                     "Value": record, "Options": {}})
        await asyncio.sleep(2.5)
        window = lines[start_idx:]
        sizes = []
        for row in window:
            m = re.search(r"SecKeyVerifySignature failed:.*?(\d+) bits.*?(sign - [^\"]*|RSA[^\"]*)", row["line"])
            if m:
                sizes.append({"bits": int(m.group(1)), "msg": m.group(2)[:80]})
        row = {
            "label": label, "bits": bits, "match": match, "with_cert": with_cert,
            "error": act.innermost(result), "raw": str(result.get("Error", ""))[:1600],
            "sig_lines": sizes,
        }
        snap["cases"].append(row)
        print(f"  {label:<16} {row['error'][:70]!r} sig={sizes}")
    snap["syslog"] = lines
    out = C.SNAPSHOTS / f"ma-cert-origin-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2), encoding="utf-8")
    print(f"[*] saved {out}")
    task.cancel()
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(amain()))
