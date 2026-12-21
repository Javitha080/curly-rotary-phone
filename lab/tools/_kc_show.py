import json, pathlib
d = json.loads(pathlib.Path('lab/pulled/kc-24B156.kexts.json').read_text())
for k in d['kexts']:
    if k['name'] in ('com.apple.kernel','com.apple.driver.AppleMobileFileIntegrity','com.apple.driver.AppleImage4','com.apple.driver.AppleSEPManager','com.apple.iokit.IOUSBHostFamily','com.apple.driver.AppleBasebandPCI'):
        print(json.dumps(k, indent=1))
