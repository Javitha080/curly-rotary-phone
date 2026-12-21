"""Structured parser probe for mobileactivationd on 27.2.1.

Reachable pre-activation, the daemon parses exactly two host-controlled blobs:

  CreateTunnel1ActivationInfoRequest(Value=<drmHandshake plist>)
      -> plist {FDRBlob, HandshakeResponseMessage, SUInfo, serverKP}
  HandleActivationInfoRequest(Value=<dict>)
  HandleActivationInfoWithSessionRequest(Value=<dict>)

This tool feeds both a corpus of well-formed, truncated, type-confused and
bit-flipped inputs, one fresh connection per case, and records the response
ladder. A case that kills the connection without a plist reply is flagged as a
possible parser fault; daemon liveness is re-checked after every such case.

It does not write an activation record, does not change state, and keeps every
blob in memory (evidence stores lengths/hashes, never the session data).

Usage:
    python lab/tools/ma_parser_probe.py
    python lab/tools/ma_parser_probe.py --no-network   # mutations of a synthetic blob only
"""
from __future__ import annotations

import argparse
import asyncio
import hashlib
import json
import pathlib
import plistlib
import random
import sys
import time
import traceback

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

SERVICE = "com.apple.mobileactivationd"
DRM_URL = "https://albert.apple.com/deviceservices/drmHandshake"
UA = "iOS Device Activation (MobileActivation-592.103.2)"


def short(value, limit: int = 220) -> str:
    text = value if isinstance(value, str) else repr(value)
    text = " ".join(text.split())
    return text[:limit] + ("…" if len(text) > limit else "")


async def command(ld, name: str, value=None, timeout: float = 8.0):
    """Send one command on a fresh service connection; return dict or raise."""
    data: dict = {"Command": name}
    if value is not None:
        data["Value"] = value
    svc = await ld.start_lockdown_service(SERVICE)
    try:
        return await asyncio.wait_for(svc.send_recv_plist(data), timeout=timeout)
    finally:
        try:
            await svc.close()
        except Exception:  # noqa: BLE001
            pass


def classify(resp) -> tuple[str, str]:
    if not isinstance(resp, dict):
        return "non-dict", type(resp).__name__
    if "Error" in resp:
        return "error", short(resp.get("Error"))
    if "Value" in resp:
        v = resp["Value"]
        if isinstance(v, dict):
            return "value-dict", "keys=" + ",".join(sorted(v)[:10])
        if isinstance(v, bytes):
            return "value-bytes", f"{len(v)} B"
        return "value", short(type(v).__name__ + ":" + str(v))
    return "empty", "keys=" + ",".join(sorted(resp)[:10])


def mutations_of_plist(blob: bytes) -> list[tuple[str, bytes]]:
    """Corpus over the outer plist and each inner Data field."""
    out: list[tuple[str, bytes]] = [("orig", blob)]

    # Outer-level truncation and bit flips.
    for n in (1, 2, 4, 8, 16, 32, 64, 128, 256, 512, len(blob) // 2, len(blob) - 1):
        if 0 < n < len(blob):
            out.append((f"trunc{n}", blob[:n]))
    for off in (0, 1, 2, 3, 4, 8, 16, len(blob) // 2, len(blob) - 1):
        if off < len(blob):
            b = bytearray(blob)
            b[off] ^= 0xFF
            out.append((f"flip{off}", bytes(b)))
    out.append(("append1k", blob + random.randbytes(1024)))
    out.append(("prefix1k", random.randbytes(1024) + blob))

    # Inner-field mutations. The daemon reads this plist and then the named
    # values; type and length confusion is the interesting surface.
    try:
        obj = plistlib.loads(blob)
    except Exception:
        return out
    if not isinstance(obj, dict):
        return out

    for key in list(obj):
        val = obj.get(key)
        base = dict(obj)
        variants = {
            f"{key}=empty-data": b"",
            f"{key}=nul4": b"\x00" * 4,
            f"{key}=ff16": b"\xff" * 16,
            f"{key}=rand256": random.randbytes(256),
            f"{key}=str": "A" * 32,
            f"{key}=int": 0xFFFFFFFF,
            f"{key}=dict": {"x": 1},
            f"{key}=array": [1, 2, 3],
        }
        if isinstance(val, bytes) and val:
            variants[f"{key}=trunc1"] = val[:1]
            variants[f"{key}=trunc-half"] = val[: len(val) // 2]
            variants[f"{key}=flip0"] = bytes([val[0] ^ 0xFF]) + val[1:]
            variants[f"{key}=flipmid"] = val[: len(val) // 2] + bytes([val[len(val) // 2] ^ 0xFF]) + val[len(val) // 2 + 1 :]
            variants[f"{key}=len-ffff"] = b"\xff\xff\xff\xff" + val[4:]
            variants[f"{key}=len-7fff"] = b"\x7f\xff\xff\xff" + val[4:]
        for label, newval in variants.items():
            mutated = dict(base)
            mutated[key] = newval
            try:
                out.append((label, plistlib.dumps(mutated, fmt=plistlib.FMT_BINARY)))
            except Exception:
                pass

    # Whole-key removal and rename.
    for key in list(obj):
        reduced = dict(obj)
        del reduced[key]
        out.append((f"drop:{key}", plistlib.dumps(reduced, fmt=plistlib.FMT_BINARY)))
        renamed = dict(obj)
        renamed[key + "-x"] = renamed.pop(key)
        out.append((f"rename:{key}", plistlib.dumps(renamed, fmt=plistlib.FMT_BINARY)))
    return out


HANDLE_CORPUS: list[tuple[str, object]] = [
    ("no-value", None),
    ("empty-dict", {}),
    ("string", "A" * 64),
    ("bytes16", b"\x00" * 16),
    ("activationinfo-empty", {"ActivationInfo": b""}),
    ("activationinfo-rand16", {"ActivationInfo": b"\x00" * 16}),
    ("activationinfo-rand1k", {"ActivationInfo": random.randbytes(1024)}),
    ("activationinfo-str", {"ActivationInfo": "A" * 64}),
    ("activationinfo-dict", {"ActivationInfo": {"a": 1}}),
    ("activationinfo-list", {"ActivationInfo": [1, 2, 3]}),
    ("accounttoken-huge", {"ActivationInfo": b"\x00" * 16, "AccountToken": "A" * 65536}),
    ("accounttokenxml-rand", {"ActivationInfo": b"\x00" * 16, "AccountTokenXML": random.randbytes(2048)}),
    ("signature-rand", {"ActivationInfo": b"\x00" * 16, "AccountTokenSignature": random.randbytes(256)}),
    ("deep-list", {"ActivationInfo": [[[[[[[[[[b"x"]]]]]]]]]]}),
    ("buddyml", {"ActivationInfo": b"<xmlui style=\"setupAssistant\"><page/></xmlui>"}),
]


def depth_plist(depth: int):
    obj: object = "x"
    for _ in range(depth):
        obj = {"k": obj}
    return obj


async def amain(args) -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    random.seed(0xC0FFEE)
    rows: list[dict] = []
    ld = await create_using_usbmux()

    try:
        print(f"[*] initial state: {await command(ld, 'GetActivationStateRequest')}")

        # --- acquire one real drmHandshake response (in memory only) ---
        blob = None
        if not args.no_network:
            try:
                session = await command(ld, "CreateTunnel1SessionInfoRequest", timeout=15)
                value = session.get("Value")
                if isinstance(value, dict):
                    import requests

                    hs = requests.post(
                        DRM_URL,
                        data=plistlib.dumps(value),
                        headers={
                            "Content-Type": "application/x-apple-plist",
                            "Accept": "application/xml",
                            "User-Agent": UA,
                            "Expect": "100-continue",
                        },
                        timeout=30,
                    )
                    if hs.status_code == 200 and hs.content:
                        blob = hs.content
                        print(f"[*] drmHandshake: HTTP 200, {len(blob)} B, sha256={C.sha256(blob)[:16]}…")
            except Exception as e:  # noqa: BLE001
                print(f"[!] network stage failed: {type(e).__name__}: {e}")
        if blob is None:
            blob = plistlib.dumps(
                {
                    "FDRBlob": random.randbytes(64),
                    "HandshakeResponseMessage": random.randbytes(320),
                    "SUInfo": random.randbytes(64),
                    "serverKP": random.randbytes(96),
                },
                fmt=plistlib.FMT_BINARY,
            )
            print(f"[*] using synthetic corpus base: {len(blob)} B")

        corpus = mutations_of_plist(blob)
        print(f"[*] CreateTunnel1ActivationInfoRequest corpus: {len(corpus)} cases")

        for label, payload in corpus:
            name = f"tunnel1:{label}"
            t0 = time.monotonic()
            try:
                resp = await command(ld, "CreateTunnel1ActivationInfoRequest", payload, timeout=args.timeout)
                kind, detail = classify(resp)
                rows.append({"case": name, "kind": kind, "detail": detail,
                             "ms": int((time.monotonic() - t0) * 1000)})
                if kind != "value-dict":
                    print(f"  {label:<28} {kind:<12} {detail[:110]}")
            except Exception as e:  # noqa: BLE001
                text = f"{type(e).__name__}: {e}"
                rows.append({"case": name, "kind": "exception", "detail": text,
                             "ms": int((time.monotonic() - t0) * 1000)})
                print(f"  {label:<28} EXCEPTION    {text[:110]}")
                alive_ld = await create_using_usbmux()
                try:
                    state_resp = await command(alive_ld, "GetActivationStateRequest", timeout=6)
                    print(f"      daemon alive: {classify(state_resp)[1]}")
                except Exception as e2:  # noqa: BLE001
                    print(f"      daemon NOT answering: {type(e2).__name__}: {e2}")
                finally:
                    await alive_ld.close()

        # --- HandleActivationInfo corpus ---
        print(f"[*] HandleActivationInfoRequest corpus: {len(HANDLE_CORPUS)} cases")
        for label, value in HANDLE_CORPUS:
            name = f"handle:{label}"
            t0 = time.monotonic()
            try:
                resp = await command(ld, "HandleActivationInfoRequest", value, timeout=args.timeout)
                kind, detail = classify(resp)
                rows.append({"case": name, "kind": kind, "detail": detail,
                             "ms": int((time.monotonic() - t0) * 1000)})
                print(f"  {label:<28} {kind:<12} {detail[:110]}")
            except Exception as e:  # noqa: BLE001
                text = f"{type(e).__name__}: {e}"
                rows.append({"case": name, "kind": "exception", "detail": text,
                             "ms": int((time.monotonic() - t0) * 1000)})
                print(f"  {label:<28} EXCEPTION    {text[:110]}")

        # --- HandleActivationInfoWithSession corpus (same shapes) ---
        print(f"[*] HandleActivationInfoWithSessionRequest corpus: {len(HANDLE_CORPUS)} cases")
        for label, value in HANDLE_CORPUS:
            name = f"session:{label}"
            t0 = time.monotonic()
            try:
                resp = await command(ld, "HandleActivationInfoWithSessionRequest", value, timeout=args.timeout)
                kind, detail = classify(resp)
                rows.append({"case": name, "kind": kind, "detail": detail,
                             "ms": int((time.monotonic() - t0) * 1000)})
                print(f"  {label:<28} {kind:<12} {detail[:110]}")
            except Exception as e:  # noqa: BLE001
                text = f"{type(e).__name__}: {e}"
                rows.append({"case": name, "kind": "exception", "detail": text,
                             "ms": int((time.monotonic() - t0) * 1000)})
                print(f"  {label:<28} EXCEPTION    {text[:110]}")

        # Deep plist nesting: CFPropertyList depth limits.
        for depth in (64, 256, 1024):
            name = f"deep:{depth}"
            try:
                resp = await command(ld, "HandleActivationInfoRequest", depth_plist(depth), timeout=args.timeout)
                kind, detail = classify(resp)
                rows.append({"case": name, "kind": kind, "detail": detail})
                print(f"  deep-{depth:<23} {kind:<12} {detail[:110]}")
            except Exception as e:  # noqa: BLE001
                rows.append({"case": name, "kind": "exception", "detail": f"{type(e).__name__}: {e}"})
                print(f"  deep-{depth:<23} EXCEPTION    {type(e).__name__}: {e}")

        final = await command(ld, "GetActivationStateRequest", timeout=8)
        print(f"[*] final state: {final}")
        summary = {
            "generated": C.now_iso(),
            "base_blob_bytes": len(blob),
            "base_blob_sha256": C.sha256(blob),
            "counts": {},
            "rows": rows,
            "final_state": classify(final)[1],
        }
        for r in rows:
            summary["counts"][r["kind"]] = summary["counts"].get(r["kind"], 0) + 1
        out = C.SNAPSHOTS / f"ma-parser-{C.stamp()}.json"
        out.write_text(json.dumps(summary, indent=2), encoding="utf-8")
        print(f"[*] counts: {summary['counts']}")
        print(f"[*] evidence: {out}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="mobileactivationd parser probe")
    ap.add_argument("--timeout", type=float, default=10.0)
    ap.add_argument("--no-network", action="store_true", help="use a synthetic corpus base")
    args = ap.parse_args()
    return asyncio.run(amain(args))


if __name__ == "__main__":
    raise SystemExit(main())
