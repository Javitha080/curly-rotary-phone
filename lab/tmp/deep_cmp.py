import zipfile, hashlib, sqlite3, pathlib

def inner(p, name):
    with zipfile.ZipFile(p) as z:
        return z.read(name), [(i.filename, i.date_time, i.compress_type, i.CRC) for i in z.infolist()]

for name in ("Caches/com.apple.MobileGestalt.plist", "Caches/mimetype"):
    da, meta_a = inner("lab/payloads/r1nderpest-26.1/fixedfile", name)
    db, meta_b = inner("lab/payloads/r1nderpest-26.1-alt/fixedfile", name)
    print(f"{name}: bytes equal={da==db} sha_a={hashlib.sha256(da).hexdigest()[:16]} sha_b={hashlib.sha256(db).hexdigest()[:16]}")
print("zip meta a:", meta_a)
print("zip meta b:", meta_b)

print("\n=== logical DB comparison ===")
for dbname in ("belliloveu.png", "apllefuckedhhh.png"):
    pa = pathlib.Path("lab/payloads/r1nderpest-26.1") / dbname
    pb = pathlib.Path("lab/payloads/r1nderpest-26.1-alt") / dbname
    print(f"\n{dbname}: raw equal={pa.read_bytes()==pb.read_bytes()}")
    ca = sqlite3.connect(f"file:{pa.as_posix()}?mode=ro", uri=True)
    cb = sqlite3.connect(f"file:{pb.as_posix()}?mode=ro", uri=True)
    tabs = [r[0] for r in ca.execute("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name")]
    for t in tabs:
        ra = sorted(map(repr, ca.execute(f"SELECT * FROM {t}")))
        rb = sorted(map(repr, cb.execute(f"SELECT * FROM {t}")))
        if ra != rb:
            print(f"  [{t}] DIFFERS rows {len(ra)} vs {len(rb)}")
            for x, y in zip(ra, rb):
                if x != y:
                    print(f"    a={x[:200]}")
                    print(f"    b={y[:200]}")
                    break
        else:
            print(f"  [{t}] identical ({len(ra)} rows)")
    ca.close(); cb.close()
