"""Capture a real drmHandshake round-trip artifact (live channel).

Saves to lab/logs/:
  hs-req-<stamp>.plist     CreateTunnel1SessionInfoRequest Value (what we POST)
  hs-resp-<stamp>.bin      raw Apple drmHandshake response body
  hs-resp-<stamp>.plist    same, parsed (if plist)
  hs-actinfo-<stamp>.plist CreateTunnel1ActivationInfoRequest Value (daemon output)
Prints full nested structure so key material (plaintext vs opaque blob) is visible.
"""
from __future__ import annotations

import asyncio
import datetime as dt
import os
import pathlib
import plistlib
import sys

LIB = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch"
    r"\ios-activation-protocol-notes-main\ios-activation-protocol-notes-main\scripts\lib"
)
sys.path.insert(0, str(LIB))

import activation as act  # noqa: E402
import requests  # noqa: E402
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

OUT = pathlib.Path(__file__).resolve().parents[1] / "logs"


def describe(obj, depth: int = 0) -> str:
    pad = "  " * depth
    if isinstance(obj, dict):
        lines = [f"{pad}dict[{len(obj)}]:"]
        for k, v in obj.items():
            lines.append(f"{pad}  {k!r}: {describe(v, depth + 1)}")
        return "\n".join(lines)
    if isinstance(obj, (bytes, bytearray)):
        b = bytes(obj)
        return f"bytes[{len(b)}] head={b[:24].hex()}"
    if isinstance(obj, str):
        return f"str[{len(obj)}] {obj[:100]!r}"
    return f"{type(obj).__name__} {obj!r}"


async def main() -> int:
    udid = os.environ.get("DEVICE_UDID")
    if not udid:
        print("set DEVICE_UDID")
        return 2
    ld = await create_using_usbmux(serial=udid, connection_type="USB")
    stamp = dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    try:
        resp = await act.command(ld, "CreateTunnel1SessionInfoRequest")
        value = resp.get("Value")
        if value is None:
            print("session info refused:", act.innermost(resp))
            return 1
        (OUT / f"hs-req-{stamp}.plist").write_bytes(plistlib.dumps(value))
        print("== CreateTunnel1SessionInfoRequest Value ==")
        print(describe(value))

        r = requests.post(
            act.DRM_URL,
            data=plistlib.dumps(value),
            headers={
                "Content-Type": "application/x-apple-plist",
                "Accept": "application/xml",
                "User-Agent": act.USER_AGENT,
                "Expect": "100-continue",
            },
            timeout=30,
        )
        print(f"drmHandshake HTTP {r.status_code} {len(r.content)} B")
        (OUT / f"hs-resp-{stamp}.bin").write_bytes(r.content)
        print("== handshake response raw head ==")
        print(repr(r.content[:200]))
        try:
            parsed = plistlib.loads(r.content)
            print("== handshake response parsed ==")
            print(describe(parsed))
            (OUT / f"hs-resp-{stamp}.plist").write_bytes(plistlib.dumps(parsed))
        except Exception as exc:  # noqa: BLE001
            print("response not a plist:", exc)

        info = await act.command(ld, "CreateTunnel1ActivationInfoRequest", r.content)
        print("== CreateTunnel1ActivationInfoRequest ==")
        if "Error" in info:
            print("error:", act.innermost(info))
        else:
            v2 = info.get("Value")
            if isinstance(v2, dict):
                (OUT / f"hs-actinfo-{stamp}.plist").write_bytes(plistlib.dumps(v2))
                print(describe(v2))
            else:
                print(repr(info)[:600])
        return 0
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
