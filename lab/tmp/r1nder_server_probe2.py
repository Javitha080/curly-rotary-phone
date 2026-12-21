"""Second liveness probe: does get2.php vary payloads per device?

Two different fake serial/GUID pairs at the same version. If the returned
links are identical, the service is not generating per-device payloads --
it is serving one static artifact set keyed only by iOS version.
"""
import json

import requests

URL = "http://194.99.21.156:8001//get2.php"


def probe(label, serial, guid):
    params = {
        "prd": "iPhone13,2",
        "guid": guid,
        "sn": serial,
        "ver": "26.1",
    }
    r = requests.get(URL, params=params, headers={"User-Agent": "r1nderpest-lab-probe"}, timeout=15)
    print(f"--- {label}: HTTP {r.status_code} bytes={len(r.content)}")
    try:
        data = r.json()
    except ValueError:
        print("   non-JSON body:", r.text[:200])
        return
    print("   keys:", sorted(data))
    print("   success:", data.get("success"), "| debug:", repr(data.get("debug"))[:300])
    print("   parameters:", json.dumps(data.get("parameters"), sort_keys=True))
    links = data.get("links") or {}
    for k, v in links.items():
        print(f"   {k}: {v}")


probe("identity A", "LABPROBE0001", "11111111-1111-1111-1111-111111111111")
probe("identity B", "ZZTEST9999", "99999999-9999-9999-9999-999999999999")
