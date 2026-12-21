import sys
sys.path.insert(0, "lab/tools")
import macho_tool as M

path = sys.argv[1]
m = M.MachO(path)
for i, n in enumerate(m.imports):
    if n.startswith("_$s7Rapport") or n.startswith("_OBJC_CLASS_$_RP") or n.startswith("_OBJC_METACLASS_$_RP"):
        print(i, n)
