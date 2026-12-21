"""Resolve ObjC method IMPs in restored_external (classes + categories).

Handles both method-list encodings seen in this binary: chained-pointer entries
(24-byte stride) and relative entries (12-byte stride). Dumps the WKMS unwrap
methods with symbolised call targets.
Output: lab/pulled/wkms-unwrap-code.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

import lief
from capstone import CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN, Cs

ROOT = pathlib.Path(__file__).resolve().parents[2]
BIN = ROOT / "lab" / "pulled" / "ramdisk" / "usr" / "local" / "bin" / "restored_external"
OUT = ROOT / "lab" / "pulled" / "wkms-unwrap-code.txt"

WANT = (
    "unwrappedKeyFromWKMSResponseBody:",
    "unwrapEncryptionKeyWithWrappedKey:encapsulatedKey:privateKey:error:",
    "isPrivateKeySEPBacked",
    "requiresSEPInFW",
)

md = Cs(CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN)
md.detail = True


def main() -> int:
    b = lief.parse(str(BIN))
    base = b.imagebase
    data = BIN.read_bytes()
    secs = {s.name: s for s in b.sections}

    def off_of(va: int) -> int | None:
        for s in b.sections:
            if s.virtual_address <= va < s.virtual_address + s.size:
                return s.offset + (va - s.virtual_address)
        return None

    def u32(va: int) -> int | None:
        o = off_of(va)
        return struct.unpack_from("<I", data, o)[0] if o is not None and o + 4 <= len(data) else None

    def u64(va: int) -> int | None:
        o = off_of(va)
        return struct.unpack_from("<Q", data, o)[0] if o is not None and o + 8 <= len(data) else None

    def cstr(va: int) -> str:
        o = off_of(va)
        if o is None:
            return f"<bad {va:#x}>"
        return data[o:data.find(b"\x00", o)].decode("utf-8", "replace")

    def fix(p: int) -> int:
        return (p & 0xFFFFFFFF) + base

    methname = secs.get("__objc_methname")
    meth_lo = methname.virtual_address if methname else 0
    meth_hi = meth_lo + methname.size if methname else 0

    def in_methname(va: int) -> bool:
        return meth_lo <= va < meth_hi

    def methods(ml: int) -> list[tuple[str, int]]:
        flags = u32(ml)
        count = u32(ml + 4)
        out: list[tuple[str, int]] = []
        if flags is None or count is None or count > 5000:
            return out
        entry = ml + 8
        first = u64(entry)
        pointer_form = first is not None and in_methname(fix(first))
        for j in range(count):
            if pointer_form:
                name_ptr = u64(entry + j * 24)
                imp_ptr = u64(entry + j * 24 + 16)
                if not name_ptr or not imp_ptr:
                    continue
                sel = cstr(fix(name_ptr))
                imp = fix(imp_ptr)
            else:
                o = off_of(entry + j * 12)
                if o is None:
                    continue
                name_off = struct.unpack_from("<i", data, o)[0]
                imp_off = struct.unpack_from("<i", data, o + 8)[0]
                sel_va = entry + j * 12 + name_off
                if not in_methname(sel_va):
                    # selector reference slot: points at the name
                    slot = u64(sel_va)
                    if slot:
                        sel_va = fix(slot)
                sel = cstr(sel_va)
                imp = entry + j * 12 + 8 + imp_off
            out.append((sel, imp))
        return out

    found: list[tuple[str, str, int]] = []  # (class, sel, imp)
    for secname, kind in (("__objc_classlist", "class"), ("__objc_catlist", "category")):
        sec = secs.get(secname)
        if sec is None:
            continue
        raw = data[sec.offset: sec.offset + sec.size]
        for i in range(0, len(raw) - 7, 8):
            va = fix(struct.unpack_from("<Q", raw, i)[0])
            if kind == "class":
                ro = fix(u64(va + 0x20) or 0)
                name = cstr(fix(u64(ro + 0x18) or 0))
                mlist = u64(ro + 0x20)
            else:
                name = cstr(fix(u64(va) or 0))
                mlist = u64(va + 0x10)
            if not mlist:
                continue
            for sel, imp in methods(fix(mlist)):
                if sel in WANT:
                    found.append((kind + ":" + name, sel, imp))

    print(f"resolved {len(found)} wanted methods")
    lines: list[str] = []
    seen: set[int] = set()
    for owner, sel, imp in found:
        print(f"  {owner} -[{sel}] {imp:#x}")
        if imp in seen:
            continue
        seen.add(imp)
        lines.append(f"{owner} -[{sel}] -> {imp:#x}")
        o = off_of(imp)
        if o is None:
            lines.append("  <unmapped>")
            continue
        chunk = data[o: o + 0x800]
        depth = 0
        for ins in md.disasm(chunk, imp):
            lines.append(f"  {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}")
            if ins.mnemonic == "ret":
                break
        lines.append("")
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"wrote {OUT} ({len(lines)} lines)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
