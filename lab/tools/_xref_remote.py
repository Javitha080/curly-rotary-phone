"""Xrefs to arbitrary VAs: bl/b callers + adrp/add & pointer refs."""
from __future__ import annotations

import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import ma_xref as X  # noqa: E402
from capstone.arm64 import ARM64_OP_IMM  # noqa: E402


def all_xrefs(target: int) -> list[tuple[str, int]]:
    hits: list[tuple[str, int]] = []
    for ins in X.MD.disasm(X.CODE, X.TEXT_VA):
        if ins.mnemonic in ("bl", "b", "b.eq", "b.ne", "cbz", "cbnz",
                            "tbz", "tbnz") and ins.operands:
            op = ins.operands[0]
            if op.type == ARM64_OP_IMM and op.imm == target:
                hits.append((ins.mnemonic, ins.address))
    hits += [("ref", a) for a in X.str_refs(target)]
    return hits


def main() -> int:
    import json
    stubs = json.loads(pathlib.Path(
        r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\auth_stubs.json"
    ).read_text(encoding="utf-8"))
    want = [a for a, s in stubs.items()
            if "xpc_remote" in s or s in ("_xpc_connection_create_mach_service",
                                          "_xpc_connection_activate",
                                          "_xpc_connection_set_event_handler",
                                          "_xpc_connection_send_message_with_reply_sync")]
    print("== remote/xpc stubs ==")
    for a in want:
        print(f"  {a} {stubs[a]}")

    args = sys.argv[1:]
    if args:
        targets = [(n, int(n, 0)) for n in args]
    else:
        targets = [(stubs[a], int(a, 0)) for a in want]
    for name, va in targets:
        hits = all_xrefs(va)
        print(f"\nXREFS {name} ({va:#x}): {len(hits)}")
        for kind, a in hits[:30]:
            sa, sn = X.nearest(a)
            print(f"   {kind:<5} {a:#x}  in {sn}+{a-sa:#x}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
