import subprocess, os

os.chdir(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch")
out = subprocess.run(
    ["git", "cat-file", "--batch-all-objects", "--batch-check=%(objecttype)\t%(objectsize)\t%(objectname)"],
    capture_output=True, text=True, errors="replace").stdout

blobs = []
for line in out.splitlines():
    parts = line.split("\t")
    if len(parts) == 3 and parts[0] == "blob":
        blobs.append((int(parts[1]), parts[2]))
blobs.sort(reverse=True)

# map sha -> path via rev-list
rl = subprocess.run(["git", "rev-list", "--objects", "--all"],
                    capture_output=True, text=True, errors="replace").stdout
sha2path = {}
for line in rl.splitlines():
    bits = line.split(" ", 1)
    if len(bits) == 2:
        sha2path[bits[0]] = bits[1]

total = sum(s for s, _ in blobs)
print(f"blob count={len(blobs)} total={total/1048576:.1f} MB")
for size, sha in blobs[:30]:
    print(f"{size/1048576:10.1f} MB  {sha2path.get(sha, '<no path: '+sha[:12]+'>')}")

# distribution
over = sum(1 for s, _ in blobs if s > 100*1048576)
print(f"blobs >100MB: {over}")
