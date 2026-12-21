"""Browse mDNS services advertised by the phone at 192.168.8.102."""
from __future__ import annotations

import json
import pathlib
import sys
import time

from zeroconf import Zeroconf, ServiceBrowser, ServiceInfo

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

TYPES = [
    "_services._dns-sd._udp.local.",
    "_apple-mobdev2._tcp.local.",
    "_apple-pairable._tcp.local.",
    "_companion-link._tcp.local.",
    "_device-info._tcp.local.",
    "_airplay._tcp.local.",
    "_raop._tcp.local.",
    "_rdlink._tcp.local.",
    "_http._tcp.local.",
]


class Listener:
    def __init__(self) -> None:
        self.found: list[dict] = []

    def add_service(self, zc: Zeroconf, type_: str, name: str) -> None:
        info: ServiceInfo | None = zc.get_service_info(type_, name, timeout=2000)
        if info is None:
            self.found.append({"type": type_, "name": name, "info": None})
            return
        self.found.append({
            "type": type_, "name": name,
            "server": info.server,
            "addresses": [a for a in info.parsed_addresses()],
            "port": info.port,
            "properties": {k.decode(errors="replace"): v.decode(errors="replace")
                           for k, v in info.properties.items() if v is not None},
        })

    def update_service(self, *a, **k) -> None:
        pass

    def remove_service(self, *a, **k) -> None:
        pass


def main() -> int:
    zc = Zeroconf()
    listener = Listener()
    browsers = [ServiceBrowser(zc, t, listener) for t in TYPES]
    try:
        time.sleep(6)
    finally:
        zc.close()
    # Filter to the phone: by address or by server name containing the phone.
    hits = [f for f in listener.found if any(a == "192.168.8.102" for a in f.get("addresses", []))
            or "iPhone" in str(f.get("name", "")) or "iphone" in str(f.get("name", "")).lower()]
    out = {"all": listener.found, "phone": hits}
    print(json.dumps(hits or listener.found, indent=1, default=str)[:4500])
    path = C.SNAPSHOTS / f"mdns-{C.stamp()}.json"
    path.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
