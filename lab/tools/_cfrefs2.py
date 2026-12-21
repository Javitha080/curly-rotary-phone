import sys
sys.path.insert(0, 'lab/tools')
import fixups

for n in ("/private/var/mobile/Library/mad", "Library/activation_records", "FactoryActivated", "TemporalActivationRecord", "PreSydro", "DataMigrationCompleted"):
    print(n, [hex(v) for v, s in fixups.find_cfstrings(n)])
