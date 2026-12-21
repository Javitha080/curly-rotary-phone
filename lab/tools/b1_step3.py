"""b1_step3 -- sink hunt: type-0xf widened + write/read path windows.

  [A] for every identitiesOfType caller: scan [fnstart, caller+0x40] for
      MOVZ Wd,#0xf (type may be set at fn entry, far from the call)
  [B] window fn 0x1000d7c90 (addOrUpdateAdHocPairedIdentity:error: sole
      caller; reads deviceIRKData @0x1000d7eb4 / edPKData @0x1000d7edc)
      head + read-site context
  [C] window fn 0x1000e00a8 read/set sites (0x1000e03e0..0x1000e0560)
      and fn 0x1000e0a04/0x1000e0a2c (deviceIRKData -> logIdentityUpdate)
  [D] scan +/-0x80 around B/C read sites for MOVZ #0x10/#0x20 (16/32-byte
      length assumptions -- the CVE shape)

Usage: python lab/tools/b1_step3.py [--bin 24|27]
Evidence: lab/logs/b1-step3.txt
"""
from __future__ import annotations

import argparse
import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import macho_tool as M  # noqa: E402

LAB = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab")
BINS = {
    "24": LAB / "pulled" / "24B156-remote" / "24B156__iPhone13,2_3"
         / "usr" / "libexec" / "rapportd",
    "27": LAB / "pulled" / "27.3-remote" / "24C69__iPhone13,2_3"
         / "usr" / "libexec" / "rapportd",
}
IDCALLERS_SRC = LAB / "logs" / "b1-selcallers.txt"

md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []


def data_slice(m, va0: int, va1: int) -> bytes:
    oo0 = m.vm_to_off(va0)
    if oo0 is None:
        return b""
    return m.data[oo0:oo0 + (va1 - va0)]


def fn_start(m, va: int, text_addr: int) -> int:
    lo = max(text_addr, va - 0x800)
    blob = data_slice(m, lo, va + 4)
    start = va
    for ins in md.disasm(blob, lo):
        if ins.address <= va and ins.mnemonic == "pacibsp":
            start = ins.address
    return start


def window(m, va0: int, va1: int, title: str, marks: tuple = ()) -> None:
    L.append("")
    L.append(title)
    blob = data_slice(m, va0, va1)
    for ins in md.disasm(blob, va0):
        if ins.address >= va1:
            break
        mark = " <== MARK" if ins.address in marks else ""
        L.append("    %s: %s %s%s" % (
            hex(ins.address), ins.mnemonic, ins.op_str, mark))


def movz_imm(w: int) -> tuple[int, int] | None:
    """(reg, imm16) for MOVZ Rd,#imm16,LSL#0 (32/64-bit both)."""
    if (w & 0x1F800000) == 0x52800000 or (w & 0x1F800000) == 0xD2800000:
        hw = (w >> 21) & 3
        if hw == 0:
            return (w & 0x1F), ((w >> 5) & 0xFFFF)
    return None


def scan_movz(blob: bytes, base: int, want: set[int]) -> list[tuple[int, int, int]]:
    out = []
    for off in range(0, len(blob) - 3, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        r = movz_imm(w)
        if r and r[1] in want:
            out.append((base + off, r[0], r[1]))
    return out


def parse_idcallers() -> list[int]:
    out = []
    for line in IDCALLERS_SRC.read_text(encoding="utf-8",
                                        errors="replace").splitlines():
        if "identitiesOfType" in line and "bl at" in line:
            try:
                out.append(int(line.split("bl at ")[1].split()[0], 16))
            except (IndexError, ValueError):
                pass
        elif "identitiesOfType" in line and " b at" in line:
            try:
                out.append(int(line.split(" b at ")[1].split()[0], 16))
            except (IndexError, ValueError):
                pass
    return out


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--bin", choices=("24", "27"), default="24")
    args = ap.parse_args()
    path = BINS[args.bin]
    m = M.MachO(str(path))
    text = next(s for s in m.sections if s["name"] == "__text")
    L.append("=== b1_step3 rapportd bin=%s ===" % args.bin)

    # [A] widened type-0xf scan
    idcallers = parse_idcallers()
    L.append("")
    L.append("[A] MOVZ #0xf in [fnstart, caller+0x40] for %d callers:"
             % len(idcallers))
    hits_a = []
    for pc in idcallers:
        fs = fn_start(m, pc, text["addr"])
        blob = data_slice(m, fs, pc + 0x40)
        found = scan_movz(blob, fs, {0xF})
        if found:
            hits_a.append((pc, fs, found))
    L.append("   %d callers with #0xf" % len(hits_a))
    for pc, fs, found in hits_a:
        L.append("    caller 0x%x fn 0x%x -> %s" % (
            pc, fs, [(hex(a), "w%d" % r) for a, r, i in found]))

    # [B] fn 0x1000d7c90 windows
    if args.bin == "24":
        b_fn = 0x1000D7C90
        b_reads = (0x1000D7EB4, 0x1000D7EDC, 0x1000D7CE0)
    else:
        b_fn, b_reads = 0, ()
    if b_fn:
        window(m, b_fn, b_fn + 0xC0,
               "[B1] fn 0x%x head:" % b_fn)
        for r in b_reads:
            window(m, r - 0x60, r + 0x50,
                   "[B2] read/call site 0x%x context:" % r, marks=(r,))

    # [C] fn 0x1000e00a8 + 0x1000e0a04 sites
    c_sites = {
        0x1000E03E0: "deviceIRKData get",
        0x1000E0444: "setDeviceIRKData:",
        0x1000E04E4: "edPKData get",
        0x1000E0548: "setEdPKData:",
        0x1000E0A04: "deviceIRKData get (log path)",
        0x1000E0A2C: "logIdentityUpdate... call",
    }
    if args.bin == "24":
        for va, what in c_sites.items():
            window(m, va - 0x50, va + 0x40,
                   "[C] %s @0x%x context:" % (what, va), marks=(va,))
    else:
        L.append("")
        L.append("[C] skipped (24B156 VAs)")

    # [D] 16/32-length constants around B/C sites
    L.append("")
    L.append("[D] MOVZ #0x10/#0x20 near read/set sites:")
    probes = list(b_reads) + list(c_sites)
    for va in probes:
        if va == 0:
            continue
        lo = max(text["addr"], va - 0x80)
        blob = data_slice(m, lo, va + 0x80)
        found = scan_movz(blob, lo, {0x10, 0x20})
        L.append("    0x%x: %s" % (va, [(hex(a), "w%d" % r, hex(i))
                                        for a, r, i in found]))

    outp = LAB / "logs" / ("b1-step3%s.txt" % (
        "" if args.bin == "24" else "-27"))
    outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
    print("\n".join(L))
    print("\nSAVED %d lines -> %s" % (len(L), outp))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
