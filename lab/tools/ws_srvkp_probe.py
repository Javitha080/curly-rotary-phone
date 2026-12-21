"""Does the session's message-signature key come from `serverKP`?

Chain measured on 24B156:

  CreateTunnel1SessionInfoRequest            -> session + HandshakeRequestMessage (21 B)
  CreateTunnel1ActivationInfoRequest(Value = <drmHandshake response plist bytes>)
      -> handleSessionResponse
         -> type checks: HRM/serverKP/SUInfo/FDRBlob must all be NSData
         -> _xtiKg(session, HRM, serverKP)      rc accepted only if {0, -42901}
  HandleActivationInfoWithSessionRequest
      Value  = activation record plist bytes
      ActivationResponseHeaders = {"ARS": <base64 signature over Value>}
      -> handleActivationInfoWithSession
         -> ActivationState == "Unactivated"    (passes on this device)
         -> validateActivationDataSignature(Value, ARS)
            -> _mbdz5ztWyQD(session, Value, ARS)  -> rc -42928 for every ARS so far

`serverKP` is supplied by *us* at stage 3: the notes lib POSTs Apple's real
drmHandshake body there. This probe keeps Apple's body (so SUInfo/FDRBlob stay
valid) and swaps only `serverKP` for key material we hold the private half of,
then signs Value with it.

Nothing here writes state: stage 3 only mutates the in-memory session, stage 5
only validates.

Evidence: lab/snapshots/ws-srvkp-<stamp>.json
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
MARKERS = ("Activation (session)", "Activation (legacy)",
           "handshake response message", "verify message signature",
           "Invalid activation signature", "Invalid session",
           "SUInfo", "establish session", "activation record")


def b64(raw: bytes) -> str:
    return base64.b64encode(raw).decode()


def spki(pub) -> bytes:
    return pub.public_bytes(serialization.Encoding.DER,
                            serialization.PublicFormat.SubjectPublicKeyInfo)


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

    evidence: dict = {"started": C.now_iso(), "stages": []}
    try:
        rsa_key, rsa_cert = act.rsa_key_and_cert()
        ec_key, ec_cert = act.ec_key_and_cert()
        rsa_pub, ec_pub = rsa_key.public_key(), ec_key.public_key()

        # --- one real handshake per variant so HRM stays consistent --------
        async def real_handshake() -> tuple[dict, bytes, str]:
            s = await act.command(ld, "CreateTunnel1SessionInfoRequest")
            info = s.get("Value") if isinstance(s, dict) else None
            if not isinstance(info, dict):
                raise RuntimeError(f"stage1 refused: {act.innermost(s)}")
            c, b = await asyncio.to_thread(drm_handshake, info)
            if c != 200 or not b:
                raise RuntimeError(f"drmHandshake HTTP {c}, {len(b)} B")
            return info, plistlib.loads(b), b

        # payload builders: "raw" and "roundtrip" isolate whether re-serialising
        # Apple's body alone breaks `_xtiKg`; the rest swap only `serverKP`.
        VARIANTS: list[tuple[str, object]] = [
            ("raw", lambda body, info, b: body),
            ("roundtrip", lambda body, info, b: plistlib.dumps(b)),
            ("kp=empty", lambda body, info, b: plistlib.dumps({**b, "serverKP": b""})),
            ("kp=rsa-spki", lambda body, info, b: plistlib.dumps(
                {**b, "serverKP": spki(rsa_pub)})),
            ("kp=rsa-cert", lambda body, info, b: plistlib.dumps(
                {**b, "serverKP": rsa_cert})),
            ("kp=ec-spki", lambda body, info, b: plistlib.dumps(
                {**b, "serverKP": spki(ec_pub)})),
            ("kp=ec-cert", lambda body, info, b: plistlib.dumps(
                {**b, "serverKP": ec_cert})),
        ]

        SIG: list[tuple[str, object]] = [
            ("rsa-sha256", lambda d: rsa_key.sign(d, padding.PKCS1v15(), hashes.SHA256())),
            ("rsa-sha1", lambda d: rsa_key.sign(d, padding.PKCS1v15(), hashes.SHA1())),
            ("ec-sha256", lambda d: ec_key.sign(d, ec.ECDSA(hashes.SHA256()))),
        ]

        for label, build in VARIANTS:
            row: dict = {"variant": label}
            # fresh session + fresh real handshake each time (stage 1 is one-shot)
            try:
                si, base, body = await real_handshake()
            except Exception as exc:  # noqa: BLE001
                row["stage1"] = str(exc)
                evidence["stages"].append(row)
                print(f"  {row['variant']:<16} {exc}")
                continue
            payload = build(body, si, base)
            row["payload_bytes"] = len(payload)
            if label == "raw":
                evidence["real_handshake_keys"] = {k: type(v).__name__
                                                   for k, v in base.items()}
                evidence["real_serverKP_len"] = len(base.get("serverKP", b""))
                evidence["real_handshake_keys_present"] = sorted(base)

            mark = len(lines)
            t0 = time.monotonic()
            s3 = await act.command(ld, "CreateTunnel1ActivationInfoRequest", payload)
            row["stage3_ms"] = int((time.monotonic() - t0) * 1000)
            row["stage3"] = act.innermost(s3) if isinstance(s3, dict) else str(s3)
            row["stage3_raw"] = str((s3 or {}).get("Error", ""))[:1500]
            row["stage3_ok"] = "Error" not in (s3 or {})
            window = [e["line"] for e in lines[mark:] if "mobileactivationd" in e["line"]]
            row["stage3_logs"] = [w[:260] for w in window
                                  if any(m in w for m in ("handshake", "SUInfo", "Session",
                                                          "activation info"))][:8]
            evidence["stages"].append(row)
            print(f"  {row['variant']:<16} stage3 {row['stage3_ms']:>4}ms ok={row['stage3_ok']} "
                  f"{str(row['stage3'])[:70]}")
            if not row["stage3_ok"]:
                print("      raw:", " ".join(row["stage3_raw"].split())[:420])
                continue

            s3v = s3.get("Value") if isinstance(s3, dict) else None
            inner = {}
            if isinstance(s3v, dict) and s3v.get("ActivationInfoXML"):
                try:
                    inner = plistlib.loads(s3v["ActivationInfoXML"])
                except Exception:  # noqa: BLE001
                    inner = {}
            serial = (inner.get("DeviceID") or {}).get("SerialNumber") or "<DEVICE_SERIAL>"
            randomness = ((inner.get("ActivationRequestInfo") or {})
                          .get("ActivationRandomness")) or ""
            bb = (inner.get("BasebandRequestInfo") or {})
            ident = {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                        "InternationalMobileEquipmentIdentity2",
                                        "MobileEquipmentIdentifier") if k in bb}
            record = act.build_record(ld.udid, serial, randomness,
                                      key=rsa_key, cert=rsa_cert, token_extra=ident)
            rec_bytes = plistlib.dumps(record)

            for sig_label, signer in SIG:
                try:
                    sig = signer(rec_bytes)
                except Exception as exc:  # noqa: BLE001
                    row.setdefault("sig_errors", []).append(f"{sig_label}: {exc}")
                    continue
                mark = len(lines)
                t0 = time.monotonic()
                res = await act.send(ld, {
                    "Command": "HandleActivationInfoWithSessionRequest",
                    "Value": rec_bytes,
                    "ActivationResponseHeaders": {"ARS": b64(sig)},
                })
                ms = int((time.monotonic() - t0) * 1000)
                await asyncio.sleep(0.6)
                window = [e["line"] for e in lines[mark:] if "mobileactivationd" in e["line"]]
                raw = str((res or {}).get("Error", ""))[:2400]
                srow = {
                    "sig": sig_label,
                    "sig_len": len(sig),
                    "ms": ms,
                    "innermost": act.innermost(res),
                    "codes": re.findall(r"Code=(-?\d+)", raw),
                    "msgcodes": re.findall(r"signature \([^)]{0,24}\): (-?\d+)", raw),
                    "handlers": [w[:220] for w in window if "Activation (" in w][:2],
                    "crash": [w[:200] for w in window if any(m in w for m in CRASH)],
                }
                row.setdefault("stage5", []).append(srow)
                print(f"      sig={sig_label:<12} {ms:>4}ms  {str(srow['innermost'])[:62]:<62} "
                      f"codes={srow['codes']} msg={srow['msgcodes']} h={len(srow['handlers'])}")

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
        out = C.SNAPSHOTS / f"ws-srvkp-{stamp}.json"
        out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
        print("saved", out)
    return 0


if __name__ == "__main__":
    sys.exit(asyncio.run(amain()))
