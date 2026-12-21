"""Find stub addresses resolving to a given import name.

usage: py find_stub.py <macho> <substr> [--objc]
"""
import sys

sys.path.insert(0, "lab/tools")
from macho_tool import MachO  # noqa: E402


def main(argv):
    m = MachO(argv[1])
    want = argv[2]
    objc = "--objc" in argv
    for s in m.sections:
        if s["name"] not in ("__auth_stubs", "__objc_stubs", "__stubs"):
            continue
        if objc != (s["name"] == "__objc_stubs"):
            continue
        for a in range(s["addr"], s["addr"] + s["size"], 16):
            n = m.stub_name(a)
            if n and want.lower() in n.lower():
                print(f"{a:#x} {n}")


if __name__ == "__main__":
    main(sys.argv)
