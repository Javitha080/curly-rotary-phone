0x1002dae00: mov      w1, #0xd32
0x1002dae04: mov      x3, #-1
0x1002dae08: mov      x4, x23
0x1002dae0c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0x7d4
0x1002dae10: mov      x29, x29
0x1002dae14: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x7dc
0x1002dae18: mov      x21, x0
0x1002dae1c: mov      x0, x23
0x1002dae20: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x7e8
0x1002dae24: str      xzr, [sp, #0x40]
0x1002dae28: str      xzr, [sp, #0x90]
0x1002dae2c: stp      xzr, xzr, [sp, #0x30]
0x1002dae30: str      xzr, [sp, #0x88]
0x1002dae34: str      xzr, [sp, #0x70]
0x1002dae38: stp      xzr, xzr, [sp, #0x20]
0x1002dae3c: str      xzr, [sp, #0x18]
0x1002dae40: mov      x23, #0
0x1002dae44: mov      x26, #0
0x1002dae48: mov      x28, #0
0x1002dae4c: stp      xzr, xzr, [sp, #0x78]
0x1002dae50: stp      xzr, xzr, [sp, #0x60]
0x1002dae54: str      xzr, [sp, #0x58]
0x1002dae58: mov      x19, #0
0x1002dae5c: mov      x22, #0
0x1002dae60: mov      w8, #1
0x1002dae64: mov      w27, #3
0x1002dae68: mov      w9, #1
0x1002dae6c: ldr      x10, [sp, #0xa0]
0x1002dae70: cbz      x10, #0x1002dae8c
0x1002dae74: cbz      w8, #0x1002dae8c
0x1002dae78: cbz      w9, #0x1002dae8c
0x1002dae7c: mov      x0, x21
0x1002dae80: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _verify_ucrt+0x848
0x1002dae84: ldr      x8, [sp, #0xa0]
0x1002dae88: str      x21, [x8]
0x1002dae8c: cbz      x25, #0x1002dae98
0x1002dae90: mov      x0, x25
0x1002dae94: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _verify_ucrt+0x85c
0x1002dae98: ldr      x0, [sp, #0x90]
0x1002dae9c: cbz      x0, #0x1002daea4
0x1002daea0: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _verify_ucrt+0x868
0x1002daea4: ldr      x0, [sp, #0x38]
0x1002daea8: cbz      x0, #0x1002daeb0
0x1002daeac: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _verify_ucrt+0x874
0x1002daeb0: ldr      x0, [sp, #0x98]
0x1002daeb4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x87c
0x1002daeb8: mov      x0, x24
0x1002daebc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x884
0x1002daec0: mov      x0, x22
0x1002daec4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x88c
0x1002daec8: mov      x0, x19
0x1002daecc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x894
0x1002daed0: ldr      x0, [sp, #0x58]
0x1002daed4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x89c
0x1002daed8: ldr      x0, [sp, #0x60]
0x1002daedc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8a4
0x1002daee0: ldr      x0, [sp, #0x68]
0x1002daee4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8ac
0x1002daee8: ldr      x0, [sp, #0x78]
0x1002daeec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8b4
0x1002daef0: ldr      x0, [sp, #0x80]
0x1002daef4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8bc
0x1002daef8: mov      x0, x28
0x1002daefc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8c4
0x1002daf00: mov      x0, x26
0x1002daf04: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8cc
0x1002daf08: mov      x0, x23
0x1002daf0c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8d4
0x1002daf10: ldr      x0, [sp, #0x18]
0x1002daf14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8dc
0x1002daf18: ldr      x0, [sp, #0x20]
0x1002daf1c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8e4
0x1002daf20: ldr      x0, [sp, #0x28]
0x1002daf24: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8ec
0x1002daf28: ldr      x0, [sp, #0x70]
0x1002daf2c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8f4
0x1002daf30: ldr      x0, [sp, #0x88]
0x1002daf34: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x8fc
0x1002daf38: ldr      x0, [sp, #0x30]
0x1002daf3c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x904
0x1002daf40: mov      x0, x21
0x1002daf44: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x90c
0x1002daf48: ldr      x0, [sp, #0x40]
0x1002daf4c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x914
0x1002daf50: ldr      x0, [sp, #0x48]
0x1002daf54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x91c
0x1002daf58: mov      x0, x20
0x1002daf5c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x924
0x1002daf60: ldr      x0, [sp, #0x50]
0x1002daf64: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x92c
0x1002daf68: mov      x0, x27
0x1002daf6c: ldp      x29, x30, [sp, #0x140]
0x1002daf70: ldp      x20, x19, [sp, #0x130]
0x1002daf74: ldp      x22, x21, [sp, #0x120]
0x1002daf78: ldp      x24, x23, [sp, #0x110]
0x1002daf7c: ldp      x26, x25, [sp, #0x100]
0x1002daf80: ldp      x28, x27, [sp, #0xf0]
0x1002daf84: add      sp, sp, #0x150
0x1002daf88: retab    
0x1002daf8c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002daf90: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002daf94: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002daf98: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002daf9c: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002dafa0: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002dafa4: add      x5, x5, #0x568  ; cf@"Failed to load UCRT intermediate CA certificate."
0x1002dafa8: mov      w1, #0xd3c
0x1002dafac: mov      x3, #-1
0x1002dafb0: mov      x4, x26
0x1002dafb4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0x97c
0x1002dafb8: mov      x29, x29
0x1002dafbc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x984
0x1002dafc0: mov      x21, x0
0x1002dafc4: mov      x0, x26
0x1002dafc8: b        #0x1002dae20
0x1002dafcc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002dafd0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002dafd4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002dafd8: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002dafdc: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002dafe0: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002dafe4: add      x5, x5, #0x8e8  ; cf@"Failed to create certificate from pem data."
0x1002dafe8: mov      w1, #0xd51
0x1002dafec: mov      x3, #-1
0x1002daff0: mov      x4, x26
0x1002daff4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0x9bc
0x1002daff8: mov      x29, x29
0x1002daffc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x9c4
0x1002db000: mov      x21, x0
0x1002db004: mov      x0, x26
0x1002db008: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x9d0
0x1002db00c: b        #0x1002db058
0x1002db010: str      x27, [sp, #0x40]
0x1002db014: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002db018: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002db01c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002db020: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002db024: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db028: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002db02c: add      x5, x5, #0x8e8  ; cf@"Failed to create certificate from pem data."
0x1002db030: mov      w1, #0xd42
0x1002db034: mov      x3, #-1
0x1002db038: mov      x4, x23
0x1002db03c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0xa04
0x1002db040: mov      x29, x29
0x1002db044: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xa0c
0x1002db048: mov      x21, x0
0x1002db04c: mov      x0, x23
0x1002db050: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xa18
0x1002db054: str      xzr, [sp, #0x90]
0x1002db058: stp      xzr, xzr, [sp, #0x30]
0x1002db05c: str      xzr, [sp, #0x88]
0x1002db060: str      xzr, [sp, #0x70]
0x1002db064: stp      xzr, xzr, [sp, #0x20]
0x1002db068: str      xzr, [sp, #0x18]
0x1002db06c: mov      x23, #0
0x1002db070: mov      x26, #0
0x1002db074: b        #0x1002dae4c
0x1002db078: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002db07c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002db080: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002db084: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002db088: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db08c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002db090: add      x5, x5, #0xb28  ; cf@"Failed to verify UCRT."
0x1002db094: mov      w1, #0xd58
0x1002db098: mov      x3, #-1
0x1002db09c: mov      x4, x23
0x1002db0a0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0xa68
0x1002db0a4: mov      x29, x29
0x1002db0a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xa70
0x1002db0ac: mov      x21, x0
0x1002db0b0: mov      x0, x23
0x1002db0b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xa7c
0x1002db0b8: stp      xzr, xzr, [sp, #0x28]
0x1002db0bc: stp      xzr, xzr, [sp, #0x80]
0x1002db0c0: stp      xzr, xzr, [sp, #0x70]
0x1002db0c4: stp      xzr, xzr, [sp, #0x18]
0x1002db0c8: mov      x23, #0
0x1002db0cc: mov      x26, #0
0x1002db0d0: mov      x28, #0
0x1002db0d4: stp      xzr, xzr, [sp, #0x60]
0x1002db0d8: str      xzr, [sp, #0x58]
0x1002db0dc: mov      x19, #0
0x1002db0e0: mov      x22, #0
0x1002db0e4: mov      w8, #1
0x1002db0e8: mov      w27, #4
0x1002db0ec: b        #0x1002dae68
0x1002db0f0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002db0f4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002db0f8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002db0fc: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002db100: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db104: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002db108: add      x5, x5, #0x5a8  ; cf@"Failed to query UCRT device identifiers."
0x1002db10c: mov      w1, #0xd67
0x1002db110: mov      x3, #-1
0x1002db114: mov      x4, x21
0x1002db118: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0xae0
0x1002db11c: mov      x29, x29
0x1002db120: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xae8
0x1002db124: str      x0, [sp, #0x10]
0x1002db128: mov      x0, x21
0x1002db12c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xaf4
0x1002db130: stp      xzr, xzr, [sp, #0x28]
0x1002db134: stp      xzr, xzr, [sp, #0x80]
0x1002db138: stp      xzr, xzr, [sp, #0x70]
0x1002db13c: stp      xzr, xzr, [sp, #0x18]
0x1002db140: mov      x23, #0
0x1002db144: mov      x28, #0
0x1002db148: stp      xzr, xzr, [sp, #0x60]
0x1002db14c: str      xzr, [sp, #0x58]
0x1002db150: b        #0x1002db1b8
0x1002db154: mov      x0, x23
0x1002db158: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xb20
0x1002db15c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002db160: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002db164: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002db168: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002db16c: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db170: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002db174: add      x5, x5, #0x5e8  ; cf@"Invalid Serial."
0x1002db178: mov      w1, #0xd73
0x1002db17c: mov      x3, #-1
0x1002db180: mov      x4, #0
0x1002db184: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0xb4c
0x1002db188: mov      x29, x29
0x1002db18c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xb54
0x1002db190: str      x0, [sp, #0x10]
0x1002db194: mov      x0, x21
0x1002db198: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xb60
0x1002db19c: str      xzr, [sp, #0x70]
0x1002db1a0: str      xzr, [sp, #0x28]
0x1002db1a4: str      xzr, [sp, #0x20]
0x1002db1a8: str      xzr, [sp, #0x18]
0x1002db1ac: mov      x23, #0
0x1002db1b0: mov      x26, #0
0x1002db1b4: mov      x28, #0
0x1002db1b8: mov      x19, #0
0x1002db1bc: mov      x22, #0
0x1002db1c0: mov      w8, #1
0x1002db1c4: mov      w27, #5
0x1002db1c8: ldr      x21, [sp, #0x10]
0x1002db1cc: b        #0x1002dae68
0x1002db1d0: mov      x0, x23
0x1002db1d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xb9c
0x1002db1d8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002db1dc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002db1e0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002db1e4: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002db1e8: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db1ec: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002db1f0: add      x5, x5, #0x628  ; cf@"Invalid UDID."
0x1002db1f4: mov      w1, #0xd79
0x1002db1f8: mov      x3, #-1
0x1002db1fc: mov      x4, #0
0x1002db200: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0xbc8
0x1002db204: mov      x29, x29
0x1002db208: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xbd0
0x1002db20c: str      x0, [sp, #0x10]
0x1002db210: mov      x0, x21
0x1002db214: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xbdc
0x1002db218: b        #0x1002db1a0
0x1002db21c: stp      xzr, xzr, [sp, #0x20]
0x1002db220: str      xzr, [sp, #0x18]
0x1002db224: mov      x23, #0
0x1002db228: mov      x26, #0
0x1002db22c: mov      x28, #0
0x1002db230: mov      x19, #0
0x1002db234: mov      x22, #0
0x1002db238: ldr      w8, [sp, #0x10]
0x1002db23c: cmp      w8, #0xf
0x1002db240: cset     w8, eq
0x1002db244: cset     w9, ne
0x1002db248: mov      w10, #1
0x1002db24c: cinc     x27, x10, eq
0x1002db250: b        #0x1002dae6c
0x1002db254: mov      x26, #0
0x1002db258: ldr      x0, [sp, #0x60]
0x1002db25c: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0xc24
0x1002db260: mov      x29, x29
0x1002db264: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xc2c
0x1002db268: mov      x22, x0
0x1002db26c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xc34
0x1002db270: str      x26, [sp, #0x28]
0x1002db274: cbz      x22, #0x1002db320
0x1002db278: ldr      x0, [x28, #0x40]
0x1002db27c: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_ucrt+0xc44
0x1002db280: mov      x29, x29
0x1002db284: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xc4c
0x1002db288: mov      x22, x0
0x1002db28c: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002db290: add      x2, x2, #0x48  ; cf@"InternationalMobileEquipmentIdentity"
0x1002db294: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_ucrt+0xc5c
0x1002db298: mov      x26, x0
0x1002db29c: mov      x0, x22
0x1002db2a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xc68
0x1002db2a4: mov      x0, x26
0x1002db2a8: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0xc70
0x1002db2ac: mov      x29, x29
0x1002db2b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xc78
0x1002db2b4: cbz      x0, #0x1002db2d8
0x1002db2b8: mov      x22, x0
0x1002db2bc: mov      x0, x26
0x1002db2c0: ldr      x2, [sp, #0x60]
0x1002db2c4: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_ucrt+0xc8c
0x1002db2c8: mov      x23, x0
0x1002db2cc: mov      x0, x22
0x1002db2d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xc98
0x1002db2d4: tbnz     w23, #0, #0x1002db324
0x1002db2d8: str      x26, [sp, #0x20]
0x1002db2dc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002db2e0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002db2e4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002db2e8: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002db2ec: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db2f0: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002db2f4: add      x5, x5, #0x688  ; cf@"Invalid IMEI."
0x1002db2f8: mov      w1, #0xd89
0x1002db2fc: mov      x3, #-1
0x1002db300: mov      x4, #0
0x1002db304: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0xccc
0x1002db308: mov      x29, x29
0x1002db30c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xcd4
0x1002db310: str      x0, [sp, #0x10]
0x1002db314: mov      x0, x21
0x1002db318: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xce0
0x1002db31c: b        #0x1002db1a8
0x1002db320: mov      x26, #0
0x1002db324: ldr      x0, [sp, #0x58]
0x1002db328: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0xcf0
0x1002db32c: mov      x29, x29
0x1002db330: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xcf8
0x1002db334: mov      x22, x0
0x1002db338: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xd00
0x1002db33c: str      x26, [sp, #0x20]
0x1002db340: cbz      x22, #0x1002db3ec
0x1002db344: ldr      x0, [x28, #0x40]
0x1002db348: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_ucrt+0xd10
0x1002db34c: mov      x29, x29
0x1002db350: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xd18
0x1002db354: mov      x22, x0
0x1002db358: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002db35c: add      x2, x2, #0x6a8  ; cf@"InternationalMobileEquipmentIdentity2"
0x1002db360: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_ucrt+0xd28
0x1002db364: mov      x26, x0
0x1002db368: mov      x0, x22
0x1002db36c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xd34
0x1002db370: mov      x0, x26
0x1002db374: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0xd3c
0x1002db378: mov      x29, x29
0x1002db37c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xd44
0x1002db380: str      x26, [sp, #0x18]
0x1002db384: cbz      x0, #0x1002db3a8
0x1002db388: mov      x22, x0
0x1002db38c: mov      x0, x26
0x1002db390: ldr      x2, [sp, #0x58]
0x1002db394: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_ucrt+0xd5c
0x1002db398: mov      x23, x0
0x1002db39c: mov      x0, x22
0x1002db3a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xd68
0x1002db3a4: tbnz     w23, #0, #0x1002db3f0
0x1002db3a8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002db3ac: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002db3b0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002db3b4: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002db3b8: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db3bc: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002db3c0: add      x5, x5, #0x6c8  ; cf@"Invalid IMEI2."
0x1002db3c4: mov      w1, #0xd91
0x1002db3c8: mov      x3, #-1
0x1002db3cc: mov      x4, #0
0x1002db3d0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0xd98
0x1002db3d4: mov      x29, x29
0x1002db3d8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xda0
0x1002db3dc: str      x0, [sp, #0x10]
0x1002db3e0: mov      x0, x21
0x1002db3e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xdac
0x1002db3e8: b        #0x1002db1ac
0x1002db3ec: str      xzr, [sp, #0x18]
0x1002db3f0: cbz      w19, #0x1002db224
0x1002db3f4: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x1002db3f8: add      x8, x8, #0xb0  ; _kMAOptionsBAAOIDDeviceOSInformation+0x0
0x1002db3fc: ldr      x1, [x8]  ; -> cf@"1.2.840.113635.100.8.7"
0x1002db400: stur     x21, [x29, #-0x98]
0x1002db404: sub      x2, x29, #0x98
0x1002db408: mov      x0, x25
0x1002db40c: bl       #0x1002e6da0  ; _lockcrypto_query_certificate_properties+0x0  ; _verify_ucrt+0xdd4
0x1002db410: mov      x29, x29
0x1002db414: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xddc
0x1002db418: mov      x23, x0
0x1002db41c: ldur     x0, [x29, #-0x98]
0x1002db420: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_ucrt+0xde8
0x1002db424: str      x0, [sp, #8]
0x1002db428: mov      x0, x21
0x1002db42c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xdf4
0x1002db430: cbz      x23, #0x1002db530
0x1002db434: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002db438: add      x2, x2, #0x708  ; cf@"1400"
0x1002db43c: mov      x0, x23
0x1002db440: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0xe08
0x1002db444: mov      x29, x29
0x1002db448: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xe10
0x1002db44c: mov      x19, x0
0x1002db450: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002db454: add      x2, x2, #0x728  ; cf@"1403"
0x1002db458: mov      x0, x23
0x1002db45c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0xe24
0x1002db460: mov      x29, x29
0x1002db464: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xe2c
0x1002db468: mov      x22, x0
0x1002db46c: mov      x0, x19
0x1002db470: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0xe38
0x1002db474: mov      x29, x29
0x1002db478: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xe40
0x1002db47c: mov      x21, x0
0x1002db480: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xe48
0x1002db484: cbz      x21, #0x1002db588
0x1002db488: ldr      x0, [x28, #0x40]
0x1002db48c: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_ucrt+0xe54
0x1002db490: mov      x29, x29
0x1002db494: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xe5c
0x1002db498: mov      x21, x0
0x1002db49c: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002db4a0: add      x2, x2, #0x748  ; cf@"ProductVersion"
0x1002db4a4: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_ucrt+0xe6c
0x1002db4a8: mov      x26, x0
0x1002db4ac: mov      x0, x21
0x1002db4b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xe78
0x1002db4b4: mov      x0, x26
0x1002db4b8: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0xe80
0x1002db4bc: mov      x29, x29
0x1002db4c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xe88
0x1002db4c4: cbz      x0, #0x1002db4e8
0x1002db4c8: mov      x21, x0
0x1002db4cc: mov      x0, x26
0x1002db4d0: mov      x2, x19
0x1002db4d4: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_ucrt+0xe9c
0x1002db4d8: mov      x27, x0
0x1002db4dc: mov      x0, x21
0x1002db4e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xea8
0x1002db4e4: tbnz     w27, #0, #0x1002db58c
0x1002db4e8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002db4ec: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002db4f0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002db4f4: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002db4f8: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db4fc: adrp     x5, #0x1003ed000  ; page 0x1003ed000