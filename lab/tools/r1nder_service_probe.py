#!/usr/bin/env python3
"""Read-only probe of the R1nderPest payload service.

The client (`new_r1nderpest.py:1023`) asks `get2.php` for three stage URLs using
the device's product type, serial, GUID and iOS version. This tool makes the
same request with **synthetic** identifiers, so nothing about the real phone
leaves the machine, and reports what the service actually returns.

    python lab/tools/r1nder_service_probe.py
    python lab/tools/r1nder_service_probe.py --version 27.2.1 --version 26.1 --version 18.7.2

`--compare` requests the same version twice with two different synthetic
identities, downloads stage 1 from both, and reports whether the stored
MobileGestalt plist is identical. That is the test for "per-device payload"
versus "static template".

Findings on 2026-12-07 (see docs/10-layer6-teardown.md):

    27.2.1  -> 500 {"success":false,"error":"Plist not found"}
    26.1    -> 200, debug.plist_used .../Maker/iPhone13-2/26.1/...
    18.7.2  -> 200
    stage 1 -> byte-identical between two identities (only the ZIP timestamp differs)

This tool never contacts the phone and never writes to it.
"""
from __future__ import annotations

import argparse
import hashlib
import io
import json
import zipfile

import requests

URL = "http://194.99.21.156:8001//get2.php"
HEADERS = {"User-Agent": "r1nderpest-lab-probe"}
SYNTHETIC = (
    ("LABPROBE0001", "11111111-1111-1111-1111-111111111111"),
    ("ZZTEST9999", "99999999-9999-9999-9999-999999999999"),
)


def request_links(version: str, serial: str, guid: str, timeout: int) -> dict:
    params = {"prd": "iPhone13,2", "guid": guid, "sn": serial, "ver": version}
    r = requests.get(URL, params=params, headers=HEADERS, timeout=timeout)
    entry = {
        "version": version,
        "status": r.status_code,
        "bytes": len(r.content),
        "content_type": r.headers.get("Content-Type"),
        "json": None,
        "error": None,
    }
    try:
        entry["json"] = r.json()
    except ValueError:
        entry["error"] = r.text[:300]
    return entry


def show(entry: dict) -> None:
    print(f"version {entry['version']}: HTTP {entry['status']} ({entry['bytes']} B, {entry['content_type']})")
    data = entry["json"]
    if not isinstance(data, dict):
        print(f"  non-JSON: {entry['error']!r}")
        return
    if data.get("debug"):
        debug = data["debug"]
        print(f"  debug.plist_used: {debug.get('plist_used')}")
        print(f"  debug.plist_size: {debug.get('plist_size')}")
    print(f"  success: {data.get('success')}  error: {data.get('error')!r}")
    for name, link in (data.get("links") or {}).items():
        print(f"  {name}: {link}")


def fetch(url: str, timeout: int) -> bytes:
    r = requests.get(url, headers=HEADERS, timeout=timeout)
    r.raise_for_status()
    return r.content


def inner_plist(blob: bytes) -> bytes | None:
    try:
        with zipfile.ZipFile(io.BytesIO(blob)) as z:
            for name in z.namelist():
                if name.endswith("MobileGestalt.plist"):
                    return z.read(name)
    except zipfile.BadZipFile:
        return None
    return None


def compare(version: str, timeout: int) -> int:
    print(f"\n=== comparing two synthetic identities at ver={version} ===")
    (serial_a, guid_a), (serial_b, guid_b) = SYNTHETIC
    a = request_links(version, serial_a, guid_a, timeout)
    b = request_links(version, serial_b, guid_b, timeout)
    if not (a["json"] and b["json"] and a["json"].get("links") and b["json"].get("links")):
        print("one of the requests did not return links; nothing to compare")
        show(a)
        show(b)
        return 1

    url_a = a["json"]["links"]["step1_fixedfile"]
    url_b = b["json"]["links"]["step1_fixedfile"]
    if url_a == url_b:
        print(f"stage-1 URL is identical for both identities: {url_a}")
        return 0

    blob_a, blob_b = fetch(url_a, timeout), fetch(url_b, timeout)
    sha_a = hashlib.sha256(blob_a).hexdigest()
    sha_b = hashlib.sha256(blob_b).hexdigest()
    print(f"stage-1 URL A: {url_a}")
    print(f"stage-1 URL B: {url_b}")
    print(f"archive sha256 equal: {sha_a == sha_b}")
    print(f"  A {len(blob_a):>7} B  {sha_a}")
    print(f"  B {len(blob_b):>7} B  {sha_b}")

    plist_a, plist_b = inner_plist(blob_a), inner_plist(blob_b)
    if plist_a is None or plist_b is None:
        print("stage 1 is not a ZIP with a MobileGestalt plist; cannot compare inner payload")
        return 0

    inner_a = hashlib.sha256(plist_a).hexdigest()
    inner_b = hashlib.sha256(plist_b).hexdigest()
    print(f"stored MobileGestalt.plist equal: {plist_a == plist_b}")
    print(f"  A {len(plist_a):>7} B  {inner_a}")
    print(f"  B {len(plist_b):>7} B  {inner_b}")
    if plist_a == plist_b:
        print("\nconclusion: the payload is static. The changing URL hash is obfuscation,")
        print("not personalisation. Only the per-request URLs and the GUID are templated.")
    else:
        print("\nconclusion: the inner payload differs; the service personalises it.")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description="read-only R1nderPest service probe (synthetic identifiers)")
    ap.add_argument("--version", action="append", default=None,
                    help="iOS version to request; repeatable (default: 27.2.1, 26.1)")
    ap.add_argument("--serial", default=SYNTHETIC[0][0], help="synthetic serial (default: LABPROBE0001)")
    ap.add_argument("--guid", default=SYNTHETIC[0][1], help="synthetic GUID")
    ap.add_argument("--compare", action="store_true",
                    help="request two synthetic identities and diff the stage-1 payload")
    ap.add_argument("--timeout", type=int, default=20)
    ap.add_argument("--json", action="store_true", help="emit JSON instead of text")
    args = ap.parse_args()

    if args.compare:
        version = (args.version or ["26.1"])[0]
        return compare(version, args.timeout)

    versions = args.version or ["27.2.1", "26.1"]
    entries = [request_links(v, args.serial, args.guid, args.timeout) for v in versions]

    if args.json:
        print(json.dumps(entries, indent=2))
    else:
        for entry in entries:
            show(entry)
            print()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
