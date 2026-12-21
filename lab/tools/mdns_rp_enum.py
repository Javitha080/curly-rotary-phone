"""Browse mDNS services advertised by the phone; print type/name/port/address."""
from __future__ import annotations
import sys, time, socket
from zeroconf import Zeroconf, ServiceBrowser, ServiceInfo

TARGET_IP = sys.argv[1] if len(sys.argv) > 1 else "192.168.8.102"

TYPES = [
    "_services._dns-sd._udp.local.",
    "_apple-mobdev2._tcp.local.",
    "_applicationServicePairing._tcp.local.",
    "_appSvcPrePair._tcp.local.",
    "_rapport._tcp.local.",
    "_companion-link._tcp.local.",
    "_apple-pairable._tcp.local.",
    "_airplay._tcp.local.",
    "_raop._tcp.local.",
    "_rdlink._tcp.local.",
    "_touch-able._tcp.local.",
    "_googlecast._tcp.local.",
    "_homekit._tcp.local.",
]

class L:
    def __init__(self):
        self.seen = set()
    def add_service(self, zc, t, name):
        try:
            info = zc.get_service_info(t, name, timeout=2500)
        except Exception as e:
            print(f"[add] {t} {name} ERR {e}")
            return
        if not info:
            print(f"[add] {t} {name} <no info>")
            return
        addrs = info.parsed_addresses()
        key = (t, name, info.port)
        if key in self.seen:
            return
        self.seen.add(key)
        props = {k.decode(errors="replace"): (v.decode(errors="replace") if v is not None else None) for k, v in info.properties.items()}
        mark = " <== TARGET" if TARGET_IP in addrs else ""
        print(f"[add] {t} | name={name} | port={info.port} | addrs={addrs} | server={info.server}{mark}")
        if props:
            print(f"      txt={props}")
    def update_service(self, *a, **k):
        pass
    def remove_service(self, *a, **k):
        pass

def main():
    zc = Zeroconf()
    l = L()
    bs = [ServiceBrowser(zc, t, l) for t in TYPES]
    try:
        time.sleep(8)
    finally:
        zc.close()
    print(f"total seen {len(l.seen)}")

if __name__ == "__main__":
    main()
