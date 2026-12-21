"""B1 recon -- rapportd 24B156 symbol inventory for the IRK/EdPK path plus
disassembly windows at the 5 priority deviceIRKData/edPKData caller VAs.

Evidence: lab/logs/b1_recon.txt
"""
from __future__ import annotations

import pathlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN24 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled"
    r"\24B156-remote\24B156__iPhone13,2_3\usr\libexec\rapportd")

m = M.MachO(str(BIN24))
LOG = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\b1_recon.txt")
lines = []


def log(s=""):
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")


log("rapportd 24B156  size=%d  symbols=%d  imports=%d  bindslots=%d" % (
    len(m.data), len(m.symbols), len(m.imports), len(m.bind_slots)))

log("\n== segments ==")
for s in m.segments:
    log("  %-20s vm=%#x  vmsize=%#x  fileoff=%#x  filesize=%#x" % (
        s["name"], s["vmaddr"], s["vmsize"], s["fileoff"], s["filesize"]))

log("\n== sections in __TEXT* ==")
for s in m.sections:
    if s["seg"].startswith("__TEXT"):
        log("  %s,%-16s addr=%#x size=%#x" % (s["seg"], s["name"],
                                              s["addr"], s["size"]))

PAT = ("deviceirk", "edpk", "identitiesoftype", "rppairing", "adhoc",
       "irk", "identity")
log("\n== symbol matches ==")
for pat in PAT:
    hits = M.find(m, pat)
    log("\n-- %s  (%d hits) --" % (pat, len(hits)))
    for v, n in hits[:70]:
        log("   %#014x  %s" % (v, n))
    if len(hits) > 70:
        log("   ... %d more" % (len(hits) - 70))

log("\n== priority VA windows ==")
for va in (0x1000E0A04, 0x1000E03E0, 0x10009E0B0, 0x10009F22C, 0x1000A0038):
    log("\n---- %#x  section=%s  sym=%s" % (va, m.section_of(va),
                                            m.symbol_at(va)))
    rows = M.disasm(m, va - 0x20, 60)
    log(M.fmt(m, rows))

log("\ndone")
