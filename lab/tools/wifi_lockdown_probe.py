"""Probe lockdown over Wi-Fi (TCP 62078) without pairing.

Sends QueryType and GetValue over the raw lockdown framing and prints decoded
plists. No TLS/StartSession yet - this measures what an unpaired host can see
on the network transport, which the USB path hides behind usbmuxd.

Evidence: lab/snapshots/wifi-lockdown-<stamp>.json
"""
from __future__ import annotations

import json
import pathlib
import plistlib
import socket
import struct
import sys
import time

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

HOST, PORT = "192.168.8.102", 62078


def send_recv(sock: socket.socket, payload: dict, timeout: float = 4.0) -> dict | bytes | str:
    blob = plistlib.dumps(payload)
    sock.sendall(struct.pack(">I", len(blob)) + blob)
    sock.settimeout(timeout)
    head = b""
    while len(head) < 4:
        chunk = sock.recv(4 - len(head))
        if not chunk:
            return "<closed>"
        head += chunk
    (length,) = struct.unpack(">I", head)
    if length > 4 * 1024 * 1024:
        return f"<bad length {length}>"
    data = b""
    while len(data) < length:
        chunk = sock.recv(length - len(data))
        if not chunk:
            break
        data += chunk
    try:
        return plistlib.loads(data)
    except Exception:  # noqa: BLE001
        return data


def main() -> int:
    out: dict = {"host": HOST, "port": PORT, "steps": []}
    try:
        sock = socket.create_connection((HOST, PORT), timeout=5)
    except Exception as exc:  # noqa: BLE001
        print(f"connect failed: {exc}")
        return 1
    with sock:
        out["local"] = sock.getsockname()
        for label, req in (
            ("QueryType", {"Label": "lab-probe", "Request": "QueryType"}),
            ("GetValue:ActivationState", {"Label": "lab-probe", "Request": "GetValue", "Key": "ActivationState"}),
            ("GetValue:ProductType", {"Label": "lab-probe", "Request": "GetValue", "Key": "ProductType"}),
            ("GetValue:SerialNumber", {"Label": "lab-probe", "Request": "GetValue", "Key": "SerialNumber"}),
            ("GetValue:UniqueDeviceID", {"Label": "lab-probe", "Request": "GetValue", "Key": "UniqueDeviceID"}),
            ("StartSession", {"Label": "lab-probe", "Request": "StartSession", "HostID": "lab-probe"}),
        ):
            t0 = time.monotonic()
            try:
                resp = send_recv(sock, req)
            except Exception as exc:  # noqa: BLE001
                resp = {"error": f"{type(exc).__name__}: {exc}"}
            out["steps"].append({"step": label, "ms": int((time.monotonic() - t0) * 1000),
                                 "resp": resp if isinstance(resp, (dict, str)) else f"bytes[{len(resp)}]",
                                 "raw_hex": resp.hex()[:200] if isinstance(resp, bytes) else None})
            print(f"  {label:<28} {json.dumps(resp, default=str)[:300]}")
    path = C.SNAPSHOTS / f"wifi-lockdown-{C.stamp()}.json"
    path.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
