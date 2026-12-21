"""Extract the set_attr_nolock / has_attr caller sections from arkcalls.txt."""
import re

txt = open(r"lab\logs\arkcalls.txt", encoding="utf-8", errors="replace").read()

for name in ("_data_ark_set_attr_nolock", "data_ark_has_attr"):
    m = re.search(r"=== " + re.escape(name) + r".*?(?====|\Z)", txt, re.S)
    if m:
        print(m.group(0)[:7000])
        print("-----")
