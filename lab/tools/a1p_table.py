#!/usr/bin/env python3
"""Compact per-function diff classification table for a1p_diff_all.txt (87 DIFF)."""
from __future__ import annotations

import re

SRC = r"lab\logs\a1p_diff_all.txt"
OUT = r"lab\logs\a1p_diff_table.txt"
HDR = re.compile(
    r"^### (.*?): (IDENTICAL \(normalised\)|DIFF)\s+24@(0x[0-9a-f]+)(?: sz=(0x[0-9a-f]+))?\s+27@(0x[0-9a-f]+)(?: sz=(0x[0-9a-f]+))?"
)

SPECIAL = {
    "_createUserAgentValue": "VERSION CFString",
    "_copy_sorted_file_list": "block-literal renumber",
    "_create_cert_request.cold.1": "block-literal renumber",
    "_isSupportedActivationLockClient.cold.1": "block-literal renumber",
    "_isSupportedRecoveryLogClient.cold.1": "block-literal renumber",
    "_CTEvaluateICDPFederation": "CFString/table layout shift",
    "_OowSGu": "normaliser artifact (instruction bytes identical)",
    "_OUTLINED_FUNCTION_12": "cstring addr shift (same bytes)",
    "__aks_operation": "cstring addr shift (same bytes)",
    "_aks_absinthe_generate": "cstring addr shift (same bytes)",
    "__params_get_der_key": "adr self addr shift",
    "_copyRootCertificate": "adr self addr shift",
    "_verify_activation_record_certificates": "RESIZED +diagnostic/log only; no check",
    "_validate_ucrt_with_uik_pub_key_data": "RESIZED +internal-build diagnostic only; same decision",
    "_handle_deactivate": "RESIZED +telemetry call; no check",
    "_storeUCRT": "RESIZED +telemetry call +lines; no check",
    "___dealwith_activation_block_invoke": "RESIZED +telemetry call; no check",
    "___writeSplunkLog_block_invoke": "version CFString + GOT slots",
}


def main():
    rows = open(SRC, encoding="utf-8", errors="replace").read().splitlines()
    entries, cur = [], None
    for ln in rows:
        m = HDR.match(ln)
        if m:
            if cur:
                entries.append(cur)
            cur = dict(name=m.group(1), kind=m.group(2), v24=m.group(3), s24=m.group(4),
                       v27=m.group(5), s27=m.group(6), lines=[])
            continue
        if cur is not None and (ln.startswith("  - ") or ln.startswith("  + ")):
            cur["lines"].append(ln)
    if cur:
        entries.append(cur)
    diffs = [e for e in entries if e["kind"] == "DIFF"]
    out = []
    classes = {}
    for e in diffs:
        ins = [re.sub(r"^[+-] \d+ 0x[0-9a-f]+: ", "", x.strip()) for x in e["lines"]]
        if e["name"] in SPECIAL:
            c = SPECIAL[e["name"]]
        elif all(re.match(r"mov w\d+, #0x[0-9a-f]+$", x) for x in ins):
            c = "LINE_IMM_ONLY"
        elif all("__oslogstring@" in x for x in ins):
            c = "oslogstring addr shift (same bytes)"
        elif all(re.match(r"ldr .*\[x\d+, #0x[0-9a-f]+\]$", x) for x in ins):
            c = "GOT slot shift +0x98 (same sym)"
        elif all(("__oslogstring@" in x) or re.match(r"ldr .*\[x\d+, #0x[0-9a-f]+\]$", x) for x in ins):
            c = "oslogstring + GOT slot shifts"
        elif all(re.match(r"mov w1, #0x[0-9a-f]+$", x) or re.match(r"ldr .*\[x\d+, #0x[0-9a-f]+\]$", x) for x in ins):
            c = "line imms + GOT slot shift"
        elif all(re.match(r"mov (w1, #0x[0-9a-f]+|w1, #0x[0-9a-f]+$)", x) or "movk w1" in x or re.match(r"ldr .*\[x\d+, #0x[0-9a-f]+\]$", x) for x in ins):
            c = "line imms + GOT slot + malloc-type id"
        else:
            c = "UNCLASSIFIED"
        classes[c] = classes.get(c, 0) + 1
        out.append(f"{c:46s} {e['name']}  24@{e['v24']} 27@{e['v27']}" + (f"  sz {e['s24']}->{e['s27']}" if e["s24"] != e["s27"] else ""))
    print(f"DIFF total {len(diffs)}")
    for k, v in sorted(classes.items()):
        print(f"  {v:3d}  {k}")
    with open(OUT, "w", encoding="utf-8") as f:
        f.write("\n".join(out) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
