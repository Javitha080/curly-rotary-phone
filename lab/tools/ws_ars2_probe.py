"""Session-path ARS: whose key verifies it, over which bytes?

Dispatcher (0x1002e627c-0x1002e6298) passes:
    x2 = x27 = request["Value"] NSData   -> activationData
    x3 = base64(request[ActivationResponseHeaders][ARS]) -> activationSignature
so the signed bytes are the EXACT plist bytes we send as `Value`.

`_mbdz5ztWyQD(session, data, datalen, sig, siglen)` at 0x100340d54 takes the
session as first argument, so the verifying key plausibly lives in the session
-- and `serverKP` is supplied by US at stage 3 (CreateTunnel1ActivationInfo).

Matrix, one fresh session each (nonce is one-shot):
    serverKP x {real, our-rsa-spki, our-rsa-cert}   (stage 3)
    signed-by x {our-rsa, our-ec}                    (stage 5)
    signed-over x {exact Value bytes, inner record}

Nothing writes state: stage 3 mutates only the in-memory session, stage 5 only
validates.  Evidence: lab/snapshots/ws-ars2-<stamp>.json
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

from cryptography.hazmat.primitives import hashes, serialization  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import ec, padding  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

CRASH = ("Terminating app due to uncaught exception", "NSInvalidArgumentException",
         "EXC_BAD_ACCESS", "EXC_CRASH", "SIGABRT", "SIGSEGV", "SIGBUS", "SIGILL",
         "panic", "Jetsam")
MARKERS = ("Activation (session)", "verify message signature", "account token",
           "activation record", "Invalid activation signature", "factory certificates",
           "production certificates", "handshake")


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


def spki(pub) -> bytes:
    return pub.public_bytes(serialization.Encoding.DER,
                            serialization.PublicFormat.SubjectPublicKeyInfo)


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
        rsa_key, rsa_cert = act.rsa_key_and_cert()
        ec_key, ec_cert = act.ec_key_and_cert()
        rsa_pub, ec_pub = rsa_key.public_key(), ec_key.public_key()

        async def fresh_session(row: dict, kp: bytes) -> tuple[dict, dict] | None:
            s1 = await act.command(ld, "CreateTunnel1SessionInfoRequest")
            si = s1.get("Value") if isinstance(s1, dict) else None
            if not isinstance(si, dict):
                row["stage1"] = act.innermost(s1)
                return None
            code, body = await asyncio.to_thread(drm_handshake, si)
            if code != 200 or not body:
                row["stage1"] = f"drmHandshake HTTP {code}"
                return None
            base = plistlib.loads(body)
            base["serverKP"] = kp
            # Apple's body verbatim apart from the one field we swap;
            # re-serialising is required here and is accepted (see ws-srvkp)
            s3 = await act.command(ld, "CreateTunnel1ActivationInfoRequest",
                                   plistlib.dumps(base))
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

        def fields(inner: dict) -> tuple[str, str]:
            serial = (inner.get("DeviceID") or {}).get("SerialNumber") or "<DEVICE_SERIAL>"
            randomness = ((inner.get("ActivationRequestInfo") or {})
                          .get("ActivationRandomness")) or ""
            return serial, randomness

        def idents(inner: dict) -> dict:
            bb = inner.get("BasebandRequestInfo") or {}
            return {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                       "InternationalMobileEquipmentIdentity2",
                                       "MobileEquipmentIdentifier") if k in bb}

        async def stage5(row: dict, value_bytes: bytes, ars: str) -> None:
            mark = len(lines)
            t0 = time.monotonic()
            res = await act.send(ld, {
                "Command": "HandleActivationInfoWithSessionRequest",
                "Value": value_bytes,
                "ActivationResponseHeaders": {"ARS": ars},
            })
            ms = int((time.monotonic() - t0) * 1000)
            await asyncio.sleep(0.7)
            window = [e["line"] for e in lines[mark:] if "mobileactivationd" in e["line"]]
            raw = str((res or {}).get("Error", ""))[:3000]
            row["ms"] = ms
            row["error_raw"] = raw
            row["innermost"] = act.innermost(res)
            row["codes"] = re.findall(r"Code=(-?\d+)", raw)
            row["msgcodes"] = re.findall(r"signature \([^)]{0,20}\): (-?\d+)", raw)
            row["handlers"] = [w[:200] for w in window if "Activation (" in w][:1]
            row["crash"] = [w[:200] for w in window if any(m in w for m in CRASH)]
            row["log"] = [w[:240] for w in window
                          if any(m in w for m in MARKERS)][:6]
            print(f"      {ms:>4}ms  {str(row['innermost'])[:60]:<60} "
                  f"codes={row['codes']} msg={row['msgcodes']}")

        KPS: list[tuple[str, bytes]] = [
            ("real", None),          # filled per-session from Apple's body
            ("our-rsa-spki", spki(rsa_pub)),
            ("our-rsa-cert", rsa_cert),
        ]

        for kp_label, kp in KPS:
            for signer_label, signer in (("rsa", rsa_key), ("ec", ec_key)):
                for over_label in ("value", "record"):
                    row: dict = {"kp": kp_label, "signer": signer_label,
                                 "over": over_label}
                    evidence["attempts"].append(row)

                    # fresh session; real serverKP variant needs Apple's bytes
                    s1 = await act.command(ld, "CreateTunnel1SessionInfoRequest")
                    si = s1.get("Value") if isinstance(s1, dict) else None
                    if not isinstance(si, dict):
                        row["stage1"] = act.innermost(s1)
                        print(f"  {kp_label}/{signer_label}/{over_label} stage1 refused")
                        continue
                    code, body = await asyncio.to_thread(drm_handshake, si)
                    if code != 200 or not body:
                        row["stage1"] = f"drmHandshake HTTP {code}"
                        print(f"  {kp_label}/{signer_label}/{over_label} handshake {code}")
                        continue
                    base = plistlib.loads(body)
                    if kp is not None:
                        base["serverKP"] = kp
                    s3 = await act.command(ld, "CreateTunnel1ActivationInfoRequest",
                                           plistlib.dumps(base))
                    if "Error" in (s3 or {}):
                        row["stage3"] = act.innermost(s3)
                        print(f"  {kp_label}/{signer_label}/{over_label} stage3 "
                              f"{str(act.innermost(s3))[:60]}")
                        continue
                    s3v = s3.get("Value") if isinstance(s3, dict) else None
                    inner = {}
                    if isinstance(s3v, dict) and s3v.get("ActivationInfoXML"):
                        try:
                            inner = plistlib.loads(s3v["ActivationInfoXML"])
                        except Exception:  # noqa: BLE001
                            inner = {}
                    serial, randomness = fields(inner)
                    record = act.build_record(ld.udid, serial, randomness,
                                              key=rsa_key, cert=rsa_cert,
                                              token_extra=idents(inner))
                    value_obj = {"ActivationRecord": record}
                    value_bytes = plistlib.dumps(value_obj)
                    target = value_bytes if over_label == "value" else \
                        plistlib.dumps(record)
                    try:
                        if isinstance(signer, ec.EllipticCurvePrivateKey):
                            sig = signer.sign(target, ec.ECDSA(hashes.SHA256()))
                        else:
                            sig = signer.sign(target, padding.PKCS1v15(), hashes.SHA256())
                    except Exception as exc:  # noqa: BLE001
                        row["sign_err"] = str(exc)
                        continue

                    print(f"  {kp_label}/{signer_label}/{over_label}")
                    await stage5(row, value_bytes,
                                 base64.b64encode(sig).decode())

        evidence["state_after"] = {k: await ld.get_value(key=k)
                                   for k in ("ActivationState", "BrickState")}
        evidence["log_hits"] = [e["line"][:300] for e in lines
                                if any(m in e["line"] for m in MARKERS)][:40]
    finally:
        stop.set()
        task.cancel()
        try:
            await task
        except asyncio.CancelError:
            pass
        except asyncio.CancelledError:
            pass
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        out = C.SNAPSHOTS / f"ws-ars2-{stamp}.json"
        out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
        print("saved", out)
    return 0


if __name__ == "__main__":
    sys.exit(asyncio.run(amain()))
