"""Read-only liveness probe for the R1nderPest payload endpoint.

Uses a fake serial/GUID so the real device identifiers are not sent to a
third-party host. One GET per version. This is the same request the tool
makes at startup (`new_r1nderpest.py:1165`) and at payload time (`:1023`).
"""
import json

import requests

URL = "http://194.99.21.156:8001//get2.php"
HEADERS = {"User-Agent": "r1nderpest-lab-probe"}


def main() -> None:
    for version in ("27.2.1", "26.1", "18.7.2"):
        params = {
            "prd": "iPhone13,2",
            "guid": "00000000-0000-0000-0000-000000000000",
            "sn": "LABPROBE0001",
            "ver": version,
        }
        try:
            r = requests.get(URL, params=params, headers=HEADERS, timeout=15)
            body = r.text[:400].replace("\n", " ")
            print(f"ver={version} HTTP {r.status_code} bytes={len(r.content)}")
            print(f"  body: {body!r}")
            if r.headers.get("content-type"):
                print(f"  content-type: {r.headers['content-type']}")
            try:
                data = r.json()
                print(f"  json keys: {sorted(data) if isinstance(data, dict) else type(data).__name__}")
                if isinstance(data, dict):
                    print(f"  success={data.get('success')!r} error={data.get('error')!r} links={data.get('links')!r}")
            except (ValueError, json.JSONDecodeError):
                print("  json: not JSON")
        except Exception as exc:  # noqa: BLE001
            print(f"ver={version} ERR {type(exc).__name__}: {exc}")


if __name__ == "__main__":
    main()
