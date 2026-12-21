"""Stage-5 matrix: which AccountToken signature does 24B156 accept?

Measured chain (this build):

  _verify_activation_record_certificates
    reads AccountToken        (0x1003d1a70)   -> line 0x138 if absent
    reads AccountTokenSignature (0x1003d1a50) -> line 0x13e if absent
    key  = <certificate public key>
    _lockcrypto_verify(key, AccountTokenSignature, AccountToken)
      -> _lockcrypto_digest_data: CCDigest(20-byte output) = SHA-1
      -> SecKeyVerifySignature(key,
           kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA1, sha1, sig)
    on failure -> line 0x143 "Failed to verify account token signature."

`build_record` in the notes lib signs AccountToken with SHA256, so it can
never clear 0x143.  This probe sweeps digest x certificate-source.

Key source candidates:
  * DeviceCertificate            (already in every record we send)
  * AccountTokenCertificate      (PEM; base path reads 0x1003d1a58)

The activation nonce is ONE-SHOT per session, so every attempt gets a
fresh session (stage 1 + real drmHandshake + stage 3) and exactly one
stage-5 request.  Nothing here writes state: stage 3 only mutates the
in-memory session, stage 5 only validates.

Evidence: lab/snapshots/ws-atoken-<stamp>.json
"""
from __future__ import annotations

import asyncio
import base64
import json
import pathlib
import plistlib
import re
import sys
import time

import requests

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography import x509  # noqa: E402
from cryptography.hazmat.primitives import hashes, serialization  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import padding  # noqa: E402
from cryptography.x509.oid import NameOID  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

CRASH = ("Terminating app due to uncaught exception", "NSInvalidArgumentException",
         "EXC_BAD_ACCESS", "EXC_CRASH", "SIGABRT", "SIGSEGV", "SIGBUS", "SIGILL",
         "panic", "Jetsam")
MARKERS = ("Activation (session)", "verify message signature", "account token",
           "activation record", "Invalid activation signature", "Invalid activation nonce",
           "factory certificates", "production certificates")


def drm_handshake(session_info: dict) -> tuple[int, bytes]:
    resp = requests.post(
        act.DRM_URL,
        data=plistlib.dumps(session_info),
        headers={"Content-Type": "application/x-apple-plist",
                 "Accept": "application/xml",
                 "User-Agent": act.USER_AGENT,
                 "Expect": "100-continue"},
        timeout=30,
    )
    return resp.status_code, resp.content


def pem_of(cert: bytes) -> bytes:
    if b"-----BEGIN" in cert:
        return cert
    return x509.load_der_x509_certificate(cert).public_bytes(
        serialization.Encoding.PEM)


def make_record(udid: str, serial: str, randomness: str, *, key, cert: bytes,
                atc: bytes | None, digest, token_extra: dict | None) -> dict:
    token = {"SerialNumber": serial, "UniqueDeviceID": udid,
             "ActivationRandomness": randomness}
    if token_extra:
        token.update(token_extra)
    blob = plistlib.dumps(token)
    rec = {
        "AccountToken": blob,
        "AccountTokenSignature": key.sign(blob, padding.PKCS1v15(), digest),
        "DeviceCertificate": cert,
        "SerialNumber": serial,
        "UniqueDeviceID": udid,
        "LDActivationVersion": 2,
        "ActivationRandomness": randomness,
        "AccountTokenXML": plistlib.dumps(token, fmt=plistlib.FMT_XML),
    }
    if atc is not None:
        rec["AccountTokenCertificate"] = atc
    return rec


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
                    if "mobileactivationd" in text:
                        lines.append({"t": round(time.time(), 3), "line": text[:1600]})
                    if stop.is_set():
                        break
        except Exception as exc:  # noqa: BLE001
            lines.append({"t": round(time.time(), 3), "line": f"<syslog {type(exc).__name__}: {exc}>"})

    task = asyncio.create_task(reader())
    await asyncio.sleep(1.5)

    evidence: dict = {"started": C.now_iso(), "attempts": []}
    try:
        key, cert = act.rsa_key_and_cert()
        atc_pem = pem_of(cert)
        atc_der = cert
        pub = key.public_key()

        DIG = {"sha1": hashes.SHA1(), "sha256": hashes.SHA256()}

        # ARS control first: is the record signature even checked now?
        ARS_CASES = ["garbage", "sha256-over-record", "empty", "none"]
        # record matrix: which digest, which certificate field
        REC_CASES = [
            ("devcert-sha1", None, "sha1"),
            ("devcert-sha256", None, "sha256"),
            ("atcpem-sha1", "pem", "sha1"),
            ("atcpem-sha256", "pem", "sha256"),
            ("atcder-sha1", "der", "sha1"),
        ]

        async def fresh_session(row: dict) -> tuple[dict, dict] | None:
            s1 = await act.command(ld, "CreateTunnel1SessionInfoRequest")
            si = s1.get("Value") if isinstance(s1, dict) else None
            if not isinstance(si, dict):
                row["stage1"] = act.innermost(s1)
                return None
            code, body = await asyncio.to_thread(drm_handshake, si)
            if code != 200 or not body:
                row["stage1"] = f"drmHandshake HTTP {code}"
                return None
            # send Apple's response byte-for-byte: re-serialising or
            # overriding a key (e.g. UniqueDeviceID) yields -42001
            s3 = await act.command(ld, "CreateTunnel1ActivationInfoRequest", body)
            if "Error" in (s3 or {}):
                row["stage3"] = act.innermost(s3)
                return None
            s3v = s3.get("Value") if isinstance(s3, dict) else None
            inner = {}
            if isinstance(s3v, dict) and s3v.get("ActivationInfoXML"):
                try:
                    inner = plistlib.loads(s3v["ActivationInfoXML"])
                except Exception:  # noqa: BLE001
                    inner = {}
            return si, inner

        def idents(inner: dict) -> dict:
            bb = inner.get("BasebandRequestInfo") or {}
            return {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                       "InternationalMobileEquipmentIdentity2",
                                       "MobileEquipmentIdentifier") if k in bb}

        def fields(inner: dict) -> tuple[str, str]:
            serial = (inner.get("DeviceID") or {}).get("SerialNumber") or "<DEVICE_SERIAL>"
            randomness = ((inner.get("ActivationRequestInfo") or {})
                          .get("ActivationRandomness")) or ""
            return serial, randomness

        async def stage5(row: dict, rec: dict, ars: str | None) -> None:
            payload = {"Command": "HandleActivationInfoWithSessionRequest",
                       # session branch requires Value[@"ActivationRecord"] as a
                       # DICT; sending the record itself makes
                       # _getActivationRecordFromData succeed -> legacy handler
                       "Value": plistlib.dumps({"ActivationRecord": rec})}
            if ars is not None:
                payload["ActivationResponseHeaders"] = {"ARS": ars}
            mark = len(lines)
            t0 = time.monotonic()
            res = await act.send(ld, payload)
            ms = int((time.monotonic() - t0) * 1000)
            await asyncio.sleep(0.7)
            window = [e["line"] for e in lines[mark:] if "mobileactivationd" in e["line"]]
            raw = str((res or {}).get("Error", ""))[:3000]
            row["ms"] = ms
            row["error_raw"] = raw
            row["innermost"] = act.innermost(res)
            row["codes"] = re.findall(r"Code=(-?\d+)", raw)
            row["handlers"] = [w[:220] for w in window if "Activation (" in w][:2]
            row["crash"] = [w[:200] for w in window if any(m in w for m in CRASH)]
            row["log"] = [w[:240] for w in window
                          if any(m in w for m in MARKERS)][:8]
            print(f"      {ms:>4}ms  {str(row['innermost'])[:66]:<66} "
                  f"codes={row['codes']} h={len(row['handlers'])}")

        # ---------- phase 1: ARS control (fixed record, sha256/devcert) ----
        for case in ARS_CASES:
            row: dict = {"phase": "ars", "case": case}
            evidence["attempts"].append(row)
            got = await fresh_session(row)
            if got is None:
                print(f"  ars/{case:<20} session refused: {row.get('stage1') or row.get('stage3')}")
                continue
            _si, inner = got
            serial, randomness = fields(inner)
            rec = make_record(ld.udid, serial, randomness, key=key, cert=cert,
                              atc=None, digest=hashes.SHA256(),
                              token_extra=idents(inner))
            rec_bytes = plistlib.dumps(rec)
            if case == "garbage":
                ars = base64.b64encode(b"\x00" * 256).decode()
            elif case == "sha256-over-record":
                ars = base64.b64encode(
                    key.sign(rec_bytes, padding.PKCS1v15(), hashes.SHA256())).decode()
            elif case == "empty":
                ars = ""
            else:
                ars = None
            print(f"  ars/{case}")
            await stage5(row, rec, ars)

        # ---------- phase 2: AccountToken signature matrix ------------------
        for case, atc_kind, dname in REC_CASES:
            row = {"phase": "record", "case": case}
            evidence["attempts"].append(row)
            got = await fresh_session(row)
            if got is None:
                print(f"  rec/{case:<20} session refused: {row.get('stage1') or row.get('stage3')}")
                continue
            _si, inner = got
            serial, randomness = fields(inner)
            atc = None
            if atc_kind == "pem":
                atc = atc_pem
            elif atc_kind == "der":
                atc = atc_der
            rec = make_record(ld.udid, serial, randomness, key=key, cert=cert,
                              atc=atc, digest=DIG[dname],
                              token_extra=idents(inner))
            rec_bytes = plistlib.dumps(rec)
            ars = base64.b64encode(
                key.sign(rec_bytes, padding.PKCS1v15(), hashes.SHA256())).decode()
            print(f"  rec/{case}")
            await stage5(row, rec, ars)

        evidence["state_after"] = {k: await ld.get_value(key=k)
                                   for k in ("ActivationState", "BrickState")}
        evidence["log_hits"] = [e["line"][:300] for e in lines
                                if any(m in e["line"] for m in MARKERS)][:40]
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
        out = C.SNAPSHOTS / f"ws-atoken-{stamp}.json"
        out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
        print("saved", out)
    return 0


if __name__ == "__main__":
    sys.exit(asyncio.run(amain()))
