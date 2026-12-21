import sqlite3, pathlib

def dump(dbpath, table, where=None):
    con = sqlite3.connect(f"file:{pathlib.Path(dbpath).as_posix()}?mode=ro", uri=True)
    cols = [r[1] for r in con.execute(f"PRAGMA table_info({table})")]
    q = f"SELECT * FROM {table}" + (f" WHERE {where}" if where else "")
    rows = list(con.execute(q))
    con.close()
    return cols, rows

for label, guid in (("A(zeros)", "00000000-0000-0000-0000-000000000000"),
                    ("B(ones)",  "11111111-1111-1111-1111-111111111111")):
    print(f"\n########## {label} ##########")

print("\n=== asset rows, DB A vs DB B ===")
ca, ra = dump("lab/payloads/r1nderpest-26.1/apllefuckedhhh.png", "asset")
cb, rb = dump("lab/payloads/r1nderpest-26.1-alt/apllefuckedhhh.png", "asset")
for i, (x, y) in enumerate(zip(ra, rb)):
    diffs = [(c, x[j], y[j]) for j, c in enumerate(ca) if x[j] != y[j]]
    print(f"\n row {i}: {len(diffs)} differing columns")
    for c, va, vb in diffs:
        print(f"   {c}:\n     A={str(va)[:220]}\n     B={str(vb)[:220]}")

print("\n=== ZBLDOWNLOADINFO differing columns ===")
ca, ra = dump("lab/payloads/r1nderpest-26.1/belliloveu.png", "ZBLDOWNLOADINFO")
cb, rb = dump("lab/payloads/r1nderpest-26.1-alt/belliloveu.png", "ZBLDOWNLOADINFO")
x, y = ra[0], rb[0]
for j, c in enumerate(ca):
    if x[j] != y[j]:
        print(f"   {c}:\n     A={str(x[j])[:220]}\n     B={str(y[j])[:220]}")
print("\n=== ZBLDOWNLOADINFO all non-null fields ===")
for j, c in enumerate(ca):
    if x[j] is not None:
        print(f"   {c} = {str(x[j])[:120]}")
