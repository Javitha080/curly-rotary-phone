"""b1_step4 -- decode the IRK/edPK read+write helpers (THE sink candidate).

  [A] fixed type-0xf scan: parse b1-selcallers identitiesOfType callers
      correctly + correct MOVZ mask (0xFF800000)
  [B] window read-helper 0x1001ad1fc (dict, key, maxlen, out*) -- does it
      CAP at maxlen or trust stored length?
  [C] window write-helper 0x1001c08a0 (dict[key]=data)
  [D] cfstring_at 0x100260b80 / 0x100260ba0 / 0x100255148 + type getter
      0x1001c3040 head
  [E] stub->selector decode for 0x1001b73c0 / 0x1001b4fe0 / 0x1001b8c80

Usage: python lab/tools/b1_step4.py
Evidence: lab/logs/b1-step4.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

LAB = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab")
BIN = (LAB / "pulled" / "24B156-remote" / "24B156__iPhone13,2_3"
       / "usr" / "libexec" / "rapportd")
IDCALLERS_SRC = LAB / "logs" / "b1-selcallers.txt"

md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []


def data_slice(m, va0: int, va1: int) -> bytes:
    oo0 = m.vm_to_off(va0)
    if oo0 is None:
        return b""
    return m.data[oo0:oo0 + (va1 - va0)]


def window(m, va0: int, va1: int, title: str, marks: tuple = ()) -> None:
    L.append("")
    L.append(title)
    blob = data_slice(m, va0, va1)
    adrp: dict = {}
    for ins in md.disasm(blob, va0):
        if ins.address >= va1:
            break
        ops = [x.strip() for x in ins.op_str.split(",")]
        note = ""
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            t = adrp[ops[1]] + int(ops[2][1:], 16)
            adrp[ops[0]] = t
            note = "  ; -> %s %s" % (hex(t), fixups.cfstring_at(t) or "")
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                note = "  ; -> %s" % hex(t)
            except ValueError:
                pass
        mark = " <== MARK" if ins.address in marks else ""
        L.append("    %s: %s %s%s%s" % (
            hex(ins.address), ins.mnemonic, ins.op_str, note, mark))


def movz_imm(w: int) -> tuple[int, int] | None:
    if (w & 0xFF800000) in (0x52800000, 0xD2800000) and ((w >> 21) & 3) == 0:
        return (w & 0x1F), ((w >> 5) & 0xFFFF)
    return None


def parse_idcallers() -> list[int]:
    out = []
    in_sec = False
    for line in IDCALLERS_SRC.read_text(encoding="utf-8",
                                        errors="replace").splitlines():
        if "selector needle" in line:
            in_sec = "identitiesOfType" in line
            continue
        if not in_sec:
            continue
        for key in ("bl at ", " b at "):
            if key in line:
                try:
                    out.append(int(line.split(key)[1].split()[0], 16))
                except (IndexError, ValueError):
                    pass
                break
    return out


def stub_to_selname(m, stub: int) -> str:
    """objc stub: adrp x1/add/ldr -> selref -> methname cstring."""
    blob = data_slice(m, stub, stub + 0x20)
    adrp: dict = {}
    slot = None
    for ins in md.disasm(blob, stub):
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic == "ldr" and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            if parts[0] in adrp:
                off = int(parts[1].lstrip("#"), 0) if len(parts) >= 2 and \
                    parts[1].startswith("#") else 0
                slot = adrp[parts[0]] + off
    if slot is None:
        return "?"
    v = struct.unpack("<Q", m.read(slot, 8) or b"\0" * 8)[0]
    tgt = 0x100000000 + (v & 0x7FFFFFFFFFF)
    b = m.read(tgt, 300) or b""
    return b.split(b"\0")[0].decode("utf-8", "replace")


def main() -> int:
    m = M.MachO(str(BIN))
    text = next(s for s in m.sections if s["name"] == "__text")
    L.append("=== b1_step4 rapportd 24B156 ===")

    # [A] fixed type-0xf scan
    idcallers = parse_idcallers()
    L.append("")
    L.append("[A] MOVZ #0xf in [fnstart..call] for %d identitiesOfType "
             "callers:" % len(idcallers))
    for pc in idcallers:
        lo = max(text["addr"], pc - 0x800)
        blob = data_slice(m, lo, pc + 0x40)
        found = []
        for off in range(0, len(blob) - 3, 4):
            w = struct.unpack_from("<I", blob, off)[0]
            r = movz_imm(w)
            if r and r[1] == 0xF:
                found.append((lo + off, r[0]))
        if found:
            L.append("    caller 0x%x: %s" % (
                pc, [(hex(a), "w%d" % r) for a, r in found]))

    # [B] read helper
    window(m, 0x1001AD1FC, 0x1001AD2FC,
           "[B] read-helper 0x1001ad1fc head 0x100 "
           "(dict, key, maxlen, out*):", marks=(0x1001AD1FC,))

    # [C] write helper
    window(m, 0x1001C08A0, 0x1001C0940,
           "[C] write-helper 0x1001c08a0 head:", marks=(0x1001C08A0,))

    # [D] keys + type getter
    L.append("")
    L.append("[D] keys:")
    for va in (0x100260B80, 0x100260BA0, 0x100255148, 0x1002608D0):
        L.append("    %s -> %r" % (hex(va), fixups.cfstring_at(va)))
    window(m, 0x1001C3040, 0x1001C30C0,
           "[D2] type getter 0x1001c3040 head:", marks=(0x1001C3040,))

    # [E] stub selectors
    L.append("")
    L.append("[E] stub selectors:")
    for st in (0x1001B73C0, 0x1001B4FE0, 0x1001B8C80, 0x1001B7320,
               0x1001AE7DC, 0x1001C1320, 0x1001AD6EC):
        L.append("    stub 0x%x -> %r" % (st, stub_to_selname(m, st)))

    outp = LAB / "logs" / "b1-step4.txt"
    outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
    print("\n".join(L))
    print("\nSAVED %d lines -> %s" % (len(L), outp))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
