"""Advisory intelligence for the iOS lab: NVD + CISA KEV + GitHub advisories.

Every CVE is looked up, saved raw, and marked VERIFIED only if NVD returns it.
CISA KEV adds exploitation status. GitHub's Advisory API is a second mirror
(GHSA IDs, package ranges, patched versions). The device's iOS version (from
the newest lockdown snapshot) is compared with the iOS versions named in the
NVD description, so the report says "appears patched" or "predates fix"
instead of guessing.

    python lab/tools/advisory_intel.py --cve CVE-2026-86950,CVE-2026-20700
    python lab/tools/advisory_intel.py --keyword "iOS 27" --max 20
    python lab/tools/advisory_intel.py --cve CVE-2026-86950 --no-kev --no-ghsa

Outputs: lab/advisories/advisory-<stamp>.md and .json, plus raw NVD/KEV/GHSA
JSON. NVD without an API key allows ~5 requests per 30 s; the default delay is
6.5 s. GitHub's unauthenticated API allows 60 requests per hour; responses are
cached for 7 days.
"""
from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import json
import pathlib
import re
import sys
import time
from typing import Any

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

try:
    import requests
except ImportError:
    print("requests is required")
    raise SystemExit(2)

NVD = "https://services.nvd.nist.gov/rest/json/cves/2.0"
KEV = "https://www.cisa.gov/sites/default/files/feeds/known_exploited_vulnerabilities.json"
GHSA = "https://api.github.com/advisories"
HEADERS = {"User-Agent": "ios27-lab/1.0 (local authorized research)"}
GHSA_HEADERS = {
    "Accept": "application/vnd.github+json",
    "User-Agent": "ios27-lab/1.0 (local authorized research)",
}
ADV = C.LAB / "advisories"
RAW = ADV / "raw"

FIXED_SENTENCE_RE = re.compile(r"fixed in (.*?)(?:\.(?=\s|$)|$)", re.IGNORECASE | re.DOTALL)
IOS_VERSION_RE = re.compile(r"\biOS\s+([0-9][0-9.]*)", re.IGNORECASE)


def parse_version(text: str) -> tuple[int, ...]:
    parts = []
    for piece in re.split(r"[.\-]", text):
        if piece.isdigit():
            parts.append(int(piece))
        else:
            break
    return tuple(parts)


def device_version() -> str | None:
    snaps = sorted(C.SNAPSHOTS.glob("lockdown-*.json"))
    if not snaps:
        return None
    try:
        data = json.loads(snaps[-1].read_text(encoding="utf-8"))
        return data.get("ProductVersion")
    except Exception:
        return None


def fetch_nvd(params: dict, attempts: int = 3, max_age: float = 86400.0) -> dict | None:
    RAW.mkdir(parents=True, exist_ok=True)
    cve_id = params.get("cveId")
    cache = RAW / f"nvd-{cve_id}.json" if cve_id else None
    if cache and cache.exists() and (time.time() - cache.stat().st_mtime) < max_age:
        try:
            print(f"[*] cache hit {cve_id}")
            return json.loads(cache.read_text(encoding="utf-8"))
        except Exception:
            pass

    last = None
    for attempt in range(1, attempts + 1):
        try:
            r = requests.get(NVD, params=params, headers=HEADERS, timeout=45)
            if r.status_code == 200:
                data = r.json()
                if cache:
                    cache.write_text(json.dumps(data, indent=1), encoding="utf-8")
                return data
            last = f"HTTP {r.status_code}: {r.text[:200]}"
            if r.status_code in (403, 429, 503):
                time.sleep(10 * attempt)
                continue
            return None
        except Exception as exc:  # noqa: BLE001
            last = f"{type(exc).__name__}: {exc}"
            time.sleep(5 * attempt)
    print(f"[!] NVD failed: {last}")
    return None


def ghsa_summary(items: list[dict]) -> dict | None:
    if not items:
        return None
    advisory = items[0]
    return {
        "id": advisory.get("ghsa_id"),
        "severity": advisory.get("severity"),
        "cvss": (advisory.get("cvss") or {}).get("score"),
        "summary": advisory.get("summary"),
        "url": advisory.get("html_url"),
        "published": advisory.get("published_at"),
        "packages": [
            {
                "ecosystem": (v.get("package") or {}).get("ecosystem"),
                "name": (v.get("package") or {}).get("name"),
                "range": v.get("vulnerable_version_range"),
                "patched": v.get("first_patched_version"),
            }
            for v in (advisory.get("vulnerabilities") or [])[:5]
        ],
    }


def fetch_ghsa(cve_id: str, max_age: float = 604800.0) -> dict | None:
    RAW.mkdir(parents=True, exist_ok=True)
    cache = RAW / f"ghsa-{cve_id}.json"
    if cache.exists() and (time.time() - cache.stat().st_mtime) < max_age:
        try:
            return ghsa_summary(json.loads(cache.read_text(encoding="utf-8")))
        except Exception:
            pass
    try:
        r = requests.get(GHSA, params={"cve_id": cve_id}, headers=GHSA_HEADERS, timeout=30)
        if r.status_code == 200:
            data = r.json()
            cache.write_text(json.dumps(data, indent=1), encoding="utf-8")
            return ghsa_summary(data)
        print(f"[!] GHSA {cve_id}: HTTP {r.status_code}")
    except Exception as exc:  # noqa: BLE001
        print(f"[!] GHSA {cve_id}: {type(exc).__name__}: {exc}")
    return None


def fetch_apple_advisory(url: str, max_age: float = 86400.0) -> dict | None:
    """Pull the iOS version and CVE list from an Apple security-content page."""
    RAW.mkdir(parents=True, exist_ok=True)
    digest = hashlib.sha1(url.encode("utf-8")).hexdigest()[:12]
    cache = RAW / f"apple-advisory-{digest}.json"
    if cache.exists() and (time.time() - cache.stat().st_mtime) < max_age:
        try:
            return json.loads(cache.read_text(encoding="utf-8"))
        except Exception:
            pass
    try:
        r = requests.get(url, headers=HEADERS, timeout=45)
        if r.status_code != 200:
            print(f"[!] Apple advisory {url}: HTTP {r.status_code}")
            return None
        html = r.text
        match = re.search(r"security content of iOS\s+([0-9]+(?:\.[0-9]+)+)", html)
        if not match:
            match = re.search(r"iOS\s+([0-9]+(?:\.[0-9]+)+)\s+and\s+iPadOS", html)
        version = match.group(1) if match else None
        cves = sorted(set(re.findall(r"CVE-\d{4}-\d{4,}", html)))
        data = {"url": url, "version": version, "cves": cves}
        cache.write_text(json.dumps(data, indent=1), encoding="utf-8")
        print(f"[*] Apple advisory {version or '?'}: {len(cves)} CVEs")
        return data
    except Exception as exc:  # noqa: BLE001
        print(f"[!] Apple advisory {url}: {type(exc).__name__}: {exc}")
        return None


def pick_metric(cve: dict) -> dict:
    metrics = cve.get("metrics", {}) or {}
    for key in ("cvssMetricV40", "cvssMetricV31", "cvssMetricV30", "cvssMetricV2"):
        entries = metrics.get(key) or []
        if entries:
            data = entries[0].get("cvssData", {})
            return {
                "version": data.get("version", key),
                "score": data.get("baseScore"),
                "severity": data.get("baseSeverity") or entries[0].get("baseSeverity"),
                "vector": data.get("vectorString"),
            }
    return {}


def weaknesses(cve: dict) -> list[str]:
    out = []
    for w in cve.get("weaknesses", []) or []:
        for d in w.get("description", []) or []:
            if d.get("value", "").startswith("CWE-"):
                out.append(d["value"])
    return sorted(set(out))


def fixed_versions(description: str) -> list[str]:
    """All iOS versions named in the 'fixed in ...' sentence, not just the first."""
    found: set[str] = set()
    for match in FIXED_SENTENCE_RE.finditer(description):
        found.update(IOS_VERSION_RE.findall(match.group(1)))
    return sorted(found, key=parse_version)


def kev_index(path: pathlib.Path) -> dict[str, dict]:
    if path.exists():
        try:
            data = json.loads(path.read_text(encoding="utf-8"))
        except Exception:
            data = None
    else:
        data = None
    if not data:
        print("[*] downloading CISA KEV...")
        r = requests.get(KEV, headers=HEADERS, timeout=90)
        r.raise_for_status()
        data = r.json()
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(json.dumps(data, indent=1), encoding="utf-8")
    return {x["cveID"]: x for x in data.get("vulnerabilities", [])}


def verdict(cve_id: str, fixed: list[str], device: str | None, kev: dict | None) -> str:
    bits = []
    if not device:
        bits.append("device version unknown")
    elif fixed:
        device_v = parse_version(device)
        patched = [v for v in fixed if parse_version(v) and device_v >= parse_version(v)]
        if patched:
            bits.append(f"device {device} >= fix {max(patched, key=parse_version)} (appears patched)")
        else:
            bits.append(f"device {device} predates fix {fixed[0]} (potentially affected)")
    else:
        bits.append("no iOS fix version in NVD description")
    if kev:
        bits.append(f"KEV since {kev.get('dateAdded')}")
        if str(kev.get("knownRansomwareCampaignUse", "")).lower() == "known":
            bits.append("ransomware use")
    return "; ".join(bits)


def cve_record(
    cve_id: str,
    data: dict,
    kev: dict | None,
    device: str | None,
    ghsa: dict | None = None,
    apple_versions: list[str] | None = None,
) -> dict:
    vulns = data.get("vulnerabilities") or []
    if not vulns:
        return {
            "id": cve_id,
            "verified": False,
            "reason": "not found in NVD",
            "kev": kev,
            "ghsa": ghsa,
            "fixed_apple": sorted(set(apple_versions or []), key=parse_version),
        }
    cve = vulns[0]["cve"]
    desc = next((d.get("value", "") for d in cve.get("descriptions", []) if d.get("lang") == "en"), "")
    fixed_nvd = fixed_versions(desc)
    fixed_apple = sorted(set(apple_versions or []), key=parse_version)
    fixed = sorted(set(fixed_nvd) | set(fixed_apple), key=parse_version)
    refs = [r.get("url") for r in cve.get("references", [])][:6]
    return {
        "id": cve_id,
        "verified": True,
        "published": cve.get("published"),
        "last_modified": cve.get("lastModified"),
        "status": cve.get("vulnStatus"),
        "description": desc,
        "metric": pick_metric(cve),
        "cwe": weaknesses(cve),
        "fixed_ios": fixed,
        "fixed_nvd": fixed_nvd,
        "fixed_apple": fixed_apple,
        "device_verdict": verdict(cve_id, fixed, device, kev),
        "kev": kev,
        "ghsa": ghsa,
        "references": refs,
    }


def render(
    records: list[dict],
    device: str | None,
    keyword: str | None,
    apple_urls: list[str] | None = None,
    ghsa_used: bool = True,
) -> str:
    lines = []
    lines.append("# iOS advisory intelligence")
    lines.append("")
    lines.append(f"- generated: {C.now_iso()}")
    lines.append(f"- device iOS: {device or 'unknown'}")
    sources = "NVD API 2.0, CISA KEV"
    if ghsa_used:
        sources += ", GitHub Advisory API"
    if apple_urls:
        sources += ", Apple security advisories"
    lines.append(f"- sources: {sources}")
    if apple_urls:
        lines.append(f"- Apple advisories: {', '.join(apple_urls)}")
    if keyword:
        lines.append(f"- NVD keyword: `{keyword}`")
    lines.append("")
    lines.append("| CVE | NVD | CVSS | KEV | GHSA | Fixed iOS | Device verdict |")
    lines.append("|---|---|---|---|---|---|---|")
    for r in records:
        if not r.get("verified"):
            g = r.get("ghsa") or {}
            lines.append(
                f"| {r['id']} | NOT FOUND | - | {'yes' if r.get('kev') else 'no'} | "
                f"{g.get('id') or '-'} | - | unverified |"
            )
            continue
        m = r.get("metric") or {}
        score = f"{m.get('score')} {m.get('severity') or ''}".strip() or "-"
        kev = "yes" if r.get("kev") else "no"
        g = r.get("ghsa") or {}
        ghsa_cell = f"{g.get('id')} ({g.get('severity')})" if g.get("id") else "-"
        fixed = ", ".join(r.get("fixed_ios") or []) or "-"
        lines.append(
            f"| {r['id']} | {r.get('status')} | {score} | {kev} | {ghsa_cell} | {fixed} | "
            f"{r.get('device_verdict')} |"
        )
    lines.append("")
    for r in records:
        lines.append(f"## {r['id']}")
        lines.append("")
        if not r.get("verified"):
            lines.append(f"**UNVERIFIED** — {r.get('reason', 'not found')}.")
            if r.get("kev"):
                lines.append("")
                lines.append("Present in CISA KEV but absent from NVD; treat as unresolved.")
            lines.append("")
            continue
        lines.append(f"- NVD status: {r.get('status')} (published {r.get('published')})")
        m = r.get("metric") or {}
        if m:
            lines.append(f"- CVSS: {m.get('score')} {m.get('severity') or ''} `{m.get('vector') or ''}`")
        if r.get("cwe"):
            lines.append(f"- CWE: {', '.join(r['cwe'])}")
        lines.append(f"- fixed in iOS: {', '.join(r.get('fixed_ios') or []) or 'not stated'}")
        if r.get("fixed_apple"):
            lines.append(f"- Apple advisory fix: {', '.join(r['fixed_apple'])}")
        lines.append(f"- device: {r.get('device_verdict')}")
        g = r.get("ghsa") or {}
        if g.get("id"):
            lines.append(
                f"- GHSA: {g.get('id')} ({g.get('severity')}, CVSS {g.get('cvss')}) {g.get('url') or ''}".rstrip()
            )
            for pkg in g.get("packages") or []:
                if pkg.get("name"):
                    lines.append(
                        f"  - package: {pkg.get('ecosystem')}/{pkg.get('name')} "
                        f"{pkg.get('range') or ''} -> {pkg.get('patched') or 'no fix listed'}"
                    )
        if r.get("kev"):
            k = r["kev"]
            lines.append(
                f"- CISA KEV: added {k.get('dateAdded')}, due {k.get('dueDate')}, "
                f"ransomware={k.get('knownRansomwareCampaignUse')}"
            )
            lines.append(f"- required action: {k.get('requiredAction')}")
        lines.append("")
        lines.append(r.get("description", ""))
        if r.get("references"):
            lines.append("")
            lines.append("References:")
            for ref in r["references"]:
                lines.append(f"- {ref}")
        lines.append("")
    lines.append("## Scope note")
    lines.append("")
    lines.append(
        "These are userland, dyld, file-parsing, and Bluetooth issues. None of them changes "
        "the activation protocol: an Apple-signed baseband ticket bound to the device "
        "IMEI/MEID is still required (layer 6), and Find My activation lock is enforced "
        "server-side. A userland exploit could support jailbreak or on-device research, not "
        "activation lock removal."
    )
    lines.append("")
    return "\n".join(lines)


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="NVD + CISA KEV + GHSA + Apple advisory intelligence")
    ap.add_argument("--cve", default="", help="comma-separated CVE IDs")
    ap.add_argument("--keyword", default="", help="NVD keyword search instead of --cve")
    ap.add_argument("--max", type=int, default=20, help="max keyword results")
    ap.add_argument("--no-kev", action="store_true")
    ap.add_argument("--no-ghsa", action="store_true", help="skip GitHub Advisory API cross-check")
    ap.add_argument("--apple", default="", help="comma-separated Apple security advisory URLs")
    ap.add_argument("--refresh", action="store_true", help="ignore cached NVD/GHSA/Apple responses")
    ap.add_argument("--delay", type=float, default=6.5, help="seconds between NVD calls")
    args = ap.parse_args()

    C.ensure_dirs()
    ADV.mkdir(parents=True, exist_ok=True)
    device = device_version()
    kev = {} if args.no_kev else kev_index(ADV / "kev-latest.json")

    apple_map: dict[str, list[str]] = {}
    apple_urls = [u.strip() for u in args.apple.split(",") if u.strip()]
    for url in apple_urls:
        data = fetch_apple_advisory(url, max_age=0 if args.refresh else 86400.0)
        if data and data.get("version"):
            for cve_id in data.get("cves", []):
                versions = apple_map.setdefault(cve_id, [])
                if data["version"] not in versions:
                    versions.append(data["version"])

    records: list[dict] = []
    if args.cve:
        ids = [x.strip().upper() for x in args.cve.split(",") if x.strip()]
        for i, cve_id in enumerate(ids):
            print(f"[*] NVD lookup {cve_id}")
            data = fetch_nvd({"cveId": cve_id}, max_age=0 if args.refresh else 86400.0)
            ghsa = None
            if not args.no_ghsa:
                ghsa = fetch_ghsa(cve_id, max_age=0 if args.refresh else 604800.0)
            records.append(
                cve_record(
                    cve_id,
                    data or {},
                    kev.get(cve_id),
                    device,
                    ghsa,
                    apple_map.get(cve_id, []),
                )
            )
            if i != len(ids) - 1:
                time.sleep(args.delay)
    elif args.keyword:
        print(f"[*] NVD keyword search: {args.keyword}")
        data = fetch_nvd({"keywordSearch": args.keyword, "resultsPerPage": max(1, min(args.max, 2000))})
        for item in (data or {}).get("vulnerabilities", [])[: args.max]:
            cve = item.get("cve", {})
            cve_id = cve.get("id")
            if cve_id:
                records.append(
                    cve_record(
                        cve_id,
                        {"vulnerabilities": [item]},
                        kev.get(cve_id),
                        device,
                        None,
                        apple_map.get(cve_id, []),
                    )
                )
    else:
        print("pass --cve or --keyword")
        return 1

    stamp = C.stamp()
    report = render(
        records,
        device,
        args.keyword or None,
        apple_urls=apple_urls,
        ghsa_used=not args.no_ghsa,
    )
    md = ADV / f"advisory-{stamp}.md"
    js = ADV / f"advisory-{stamp}.json"
    md.write_text(report, encoding="utf-8")
    js.write_text(json.dumps({"device": device, "records": records}, indent=2, default=str), encoding="utf-8")

    for r in records:
        if r.get("verified"):
            m = r.get("metric") or {}
            g = r.get("ghsa") or {}
            extra = f"  {g.get('id')}" if g.get("id") else ""
            print(f"  {r['id']:<18} verified  CVSS {m.get('score')}{extra}  {r.get('device_verdict')}")
        else:
            g = r.get("ghsa") or {}
            print(
                f"  {r['id']:<18} NOT FOUND in NVD  {'(in KEV)' if r.get('kev') else ''}"
                f"{'  ' + g['id'] if g.get('id') else ''}"
            )
    print(f"[*] report: {md}")
    print(f"[*] data:   {js}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
