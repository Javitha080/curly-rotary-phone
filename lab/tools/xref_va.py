"""Robust VA cross-reference scanner for the mobileactivationd Mach-O.

Unlike ma_xref.str_refs (first-match, adrp+add only), this walks the whole
__TEXT once, tracks adrp page materialisation across every register, and
reports every add / ldr / str that resolves to a requested virtual address.
Also resolves __cfstring indirection: adrp+ldr -> __cfstring entry -> cstring.
"""
from __future__ import annotations

import sys

import capstone

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TEXT_VA = 0x100000000
TEXT_OFF = 0
TEXT_SIZE = 0x400000          # covers __TEXT through the end of the image

data = open(BIN, "rb").read()


def rd(off: int, n: int) -> bytes:
    return data[off:off + n]


def va2off(va: int) -> int:
    return va - TEXT_VA


def read_cstr(va: int, limit: int = 400) -> str | None:
    try:
        off = va2off(va)
        if off < 0 or off >= len(data):
            return None
        end = data.find(b"\x00", off, off + limit)
        if end < 0:
            return None
        return data[off:end].decode("utf-8", "replace")
    except Exception:  # noqa: BLE001
        return None


def cfstring_target(addr: int) -> str | None:
    """__cfstring object at `addr`: qword[1] is the cstring pointer."""
    try:
        off = va2off(addr)
        if off < 0 or off + 16 > len(data):
            return None
        import struct
        cstr_ptr = struct.unpack_from("<Q", data, off + 8)[0]
        if not (0x100000000 <= cstr_ptr < 0x100400000):
            return None
        return read_cstr(cstr_ptr)
    except Exception:  # noqa: BLE001
        return None


def scan(wanted: set[int], collect_cfstring: bool = True) -> dict[int, list[dict]]:
    """Return {wanted_va: [ {site, insn, kind, via} ... ]}."""
    md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
    md.skipdata = True

    cfstr_targets: set[int] = set()
    if collect_cfstring:
        # pre-pass: which __cfstring objects point at our wanted cstrings?
        import struct
        for off in range(0, len(data) - 16, 8):
            try:
                p = struct.unpack_from("<Q", data, off + 8)[0]
            except struct.error:
                break
            if p in wanted:
                cfstr_targets.add(TEXT_VA + off)

    hits: dict[int, list[dict]] = {v: [] for v in wanted}
    regs: dict[str, int] = {}

    for insn in md.disasm(rd(TEXT_OFF, TEXT_SIZE), TEXT_VA + TEXT_OFF):
        if insn.mnemonic == "adrp":
            # adrp xd, #imm
            try:
                page = int(insn.op_str.split("#")[1], 16)
            except (IndexError, ValueError):
                continue
            regs[insn.op_str.split(",")[0].strip()] = page
            continue

        if insn.mnemonic in ("add", "ldr", "str"):
            ops = [o.strip() for o in insn.op_str.split(",")]
            if len(ops) < 2:
                continue
            # find base reg + optional #imm
            base = None
            imm = 0
            for tok in ops[1:]:
                t = tok.strip("[] ")
                if "#" in t:
                    try:
                        imm = int(t.split("#")[1], 16) if "0x" in t else int(t.split("#")[1])
                    except (IndexError, ValueError):
                        imm = 0
                elif t.startswith("x") or t.startswith("w"):
                    if t in regs:
                        base = t
                    elif t.rstrip("]") in regs:
                        base = t.rstrip("]")
            # base may appear as [x8, #0xc80] -> ops[1] = '[x8' , ops[2]='#0xc80]'
            if base is None:
                # retry: parse bracket form
                if "[" in insn.op_str:
                    inner = insn.op_str.split("[", 1)[1]
                    br = inner.split(",")[0].strip().rstrip("]")
                    if br in regs:
                        base = br
                        rest = inner.split(",", 1)
                        if len(rest) > 1 and "#" in rest[1]:
                            try:
                                h = rest[1].split("#")[1].strip().rstrip("]")
                                imm = int(h, 16) if h.startswith("0x") else int(h)
                            except (IndexError, ValueError):
                                imm = 0
            if base is None:
                continue
            target = regs[base] + imm
            kind = insn.mnemonic
            if target in wanted:
                hits[target].append({"site": insn.address, "insn": f"{insn.mnemonic} {insn.op_str}",
                                     "kind": kind, "via": "direct"})
            elif collect_cfstring and kind == "ldr" and target in cfstr_targets:
                hits_v = cfstring_targets  # map back
                for w in wanted:
                    # find which wanted cstring this cfstring holds
                    import struct
                    o = va2off(target)
                    p = struct.unpack_from("<Q", data, o + 8)[0]
                    if p == w:
                        hits[w].append({"site": insn.address, "insn": f"{insn.mnemonic} {insn.op_str}",
                                        "kind": kind, "via": f"__cfstring@0x{target:x}"})
    return hits


def main() -> int:
    targets = {
        0x1003b62f8: "Request missing required key: %@",
        0x1003bccdd: "Activation record is missing the account token XML.",
        0x1003b7b4c: "Could not find an activation record.",
        0x1003b8b8f: "Hactivation is enabled, short circuiting activation state to Activated.",
        0x1003b62bb: "Failed to receive request from host: 0x%08x",
    }
    hits = scan(set(targets))
    for va, label in targets.items():
        print(f"\n=== 0x{va:x}  {label!r} ===")
        hs = hits.get(va, [])
        if not hs:
            print("   (no adrp+add/ldr materialisation found)")
        for h in hs:
            print(f"   @0x{h['site']:x}  [{h['kind']}/{h['via']}]  {h['insn']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
