import sys
sys.path.insert(0, 'lab/tools')
import fixups

for n in ("Received unknown", "PerformMigration", "PerformMigrationXPC", "HandleActivationInfoWithSession"):
    print(n, [hex(v) for v, s in fixups.find_cfstrings(n)])
