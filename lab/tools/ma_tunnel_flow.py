"""Live tunnel1 session flow: session info -> drmHandshake -> activation info.

Evidence kept in lab/snapshots/tunnel-flow-<stamp>/:
  session_value.plist      Value from CreateTunnel1SessionInfoRequest
  drm_request.plist        bytes POSTed to albert
  drm_response.bin         raw drmHandshake response
  activation_info_value.plist  Value from CreateTunnel1ActivationInfoRequest
  activation_info.xml      ActivationInfoXML bytes
  activation_info_inner.plist  parsed ActivationInfoXML
  device_activation.bin    raw deviceActivation response (if attempted)
  flow.json                metadata + structural description (no secrets)
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import ssl
import sys
import urllib.request

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

DRM_URL = "https://albert.apple.com/deviceservices/drmHandshake"
ACT_URL = "https://albert.apple.com/deviceservices/deviceActivation"
UA = "iOS Device Activator (MobileActivation-20 built on Jan 15 2012 at 19:07:28)"


def describe(obj, depth=0, maxdepth=7):
    pad = "  " * depth
    out = []
    if isinstance(obj, dict):
        for k, v in obj.items():
            if isinstance(v, dict):
                out.append(f"{pad}{k}: dict({len(v)})")
                if depth < maxdepth:
                    out.extend(describe(v, depth + 1, maxdepth))
            elif isinstance(v, (bytes, bytearray)):
                out.append(f"{pad}{k}: bytes[{len(v)}] head={bytes(v[:8]).hex()}")
            elif isinstance(v, str):
                out.append(f"{pad}{k}: str[{len(v)}] {v[:56]!r}")
            elif isinstance(v, list):
                out.append(f"{pad}{k}: list[{len(v)}]")
            else:
                out.append(f"{pad}{k}: {type(v).__name__} {v!r}")
    else:
        out.append(f"{pad}{type(obj).__name__}")
    return out


def post(url: str, data: bytes, content_type: str, accept: str) -> tuple[int, dict, bytes]:
    req = urllib.request.Request(url, data=data, method="POST")
    req.add_header("Content-Type", content_type)
    req.add_header("Accept", accept)
    req.add_header("User-Agent", UA)
    req.add_header("Expect", "100-continue")
    ctx = ssl.create_default_context()
    try:
        with urllib.request.urlopen(req, timeout=40, context=ctx) as r:
            return r.status, dict(r.headers), r.read()
    except urllib.error.HTTPError as e:
        return e.code, dict(e.headers), e.read()


async def amain() -> int:
    C.ensure_dirs()
    stamp = C.stamp()
    outdir = C.SNAPSHOTS / f"tunnel-flow-{stamp}"
    outdir.mkdir(parents=True, exist_ok=True)
    meta: dict = {"stamp": stamp}

    ld = await act.connect()
    try:
        resp = await act.send(ld, {"Command": "CreateTunnel1SessionInfoRequest"})
        value = resp.get("Value")
        meta["session_info"] = {"ok": isinstance(value, dict),
                                "innermost": act.innermost(resp)}
        print("== session info ==")
        print("  ok:", isinstance(value, dict), "|", act.innermost(resp))
        if not isinstance(value, dict):
            print(json.dumps(resp, indent=2, default=str)[:2000])
            return 1
        for line in describe(value):
            print("  " + line)
        (outdir / "session_value.plist").write_bytes(plistlib.dumps(value))
        meta["session_value_shape"] = describe(value)

        reqdata = plistlib.dumps(value)
        (outdir / "drm_request.plist").write_bytes(reqdata)
        print(f"== POST drmHandshake ({len(reqdata)} B) ==")
        status, headers, body = post(DRM_URL, reqdata, "application/x-apple-plist", "application/xml")
        meta["drm"] = {"status": status, "len": len(body),
                       "ctype": headers.get("Content-Type") or headers.get("content-type"),
                       "head": body[:16].hex()}
        print(f"  HTTP {status} len={len(body)} ctype={meta['drm']['ctype']} head={body[:16].hex()}")
        (outdir / "drm_response.bin").write_bytes(body)
        if status != 200 or not body:
            print("  body:", body[:600])
            return 2

        info = await act.send(ld, {"Command": "CreateTunnel1ActivationInfoRequest", "Value": body})
        meta["activation_info"] = {"innermost": act.innermost(info),
                                   "value_keys": list(info["Value"].keys()) if isinstance(info.get("Value"), dict) else None}
        print("== activation info ==")
        print("  innermost:", act.innermost(info)[:300])
        v = info.get("Value")
        if isinstance(v, dict):
            for line in describe(v):
                print("  " + line)
            (outdir / "activation_info_value.plist").write_bytes(plistlib.dumps(v))
            xml = v.get("ActivationInfoXML")
            if isinstance(xml, (bytes, bytearray)):
                (outdir / "activation_info.xml").write_bytes(bytes(xml))
                try:
                    inner = plistlib.loads(bytes(xml))
                    (outdir / "activation_info_inner.plist").write_bytes(plistlib.dumps(inner))
                    meta["inner_shape"] = describe(inner)
                    print("  -- ActivationInfoXML --")
                    for line in describe(inner):
                        print("    " + line)
                except Exception as exc:  # noqa: BLE001
                    meta["inner_parse_error"] = repr(exc)
                    print("  XML parse failed:", exc)
            # deviceActivation probe
            print("== POST deviceActivation ==")
            actdata = plistlib.dumps({"activation-info": plistlib.dumps(v)})
            try:
                st2, hd2, bd2 = post(ACT_URL, plistlib.dumps(v), "application/x-apple-plist", "application/xml")
            except Exception as exc:  # noqa: BLE001
                st2, hd2, bd2 = -1, {}, str(exc).encode()
            (outdir / "device_activation.bin").write_bytes(bd2)
            meta["device_activation"] = {"status": st2, "len": len(bd2),
                                         "ctype": hd2.get("Content-Type") or hd2.get("content-type"),
                                         "head": bd2[:16].hex()}
            print(f"  HTTP {st2} len={len(bd2)} head={bd2[:16].hex()}")
            print("  body head:", bd2[:500])
            _ = actdata
        else:
            (outdir / "activation_info_error.json").write_text(
                json.dumps(info, indent=2, default=lambda b: b.hex()), encoding="utf-8")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        (outdir / "flow.json").write_text(json.dumps(meta, indent=2), encoding="utf-8")
    print("[*] evidence:", outdir)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
