0x100304c9c: pacibsp  
0x100304ca0: stp      x28, x27, [sp, #-0x60]!
0x100304ca4: stp      x26, x25, [sp, #0x10]
0x100304ca8: stp      x24, x23, [sp, #0x20]
0x100304cac: stp      x22, x21, [sp, #0x30]
0x100304cb0: stp      x20, x19, [sp, #0x40]
0x100304cb4: stp      x29, x30, [sp, #0x50]
0x100304cb8: add      x29, sp, #0x50
0x100304cbc: sub      sp, sp, #0x550
0x100304cc0: mov      x24, x1
0x100304cc4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100304cc8: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100304ccc: ldr      x8, [x8]
0x100304cd0: stur     x8, [x29, #-0x68]
0x100304cd4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x38
0x100304cd8: str      x0, [sp, #0x148]
0x100304cdc: str      xzr, [sp, #0x318]
0x100304ce0: str      xzr, [sp, #0x310]
0x100304ce4: mov      w8, #-1
0x100304ce8: str      w8, [sp, #0x30c]
0x100304cec: bl       #0x1002f49ec  ; _preSydroDataMigrationCompleted+0x0  ; _perform_sydro_data_migration_tasks+0x50
0x100304cf0: tbz      w0, #0, #0x100304d70
0x100304cf4: stp      xzr, xzr, [sp, #0x178]
0x100304cf8: str      xzr, [sp, #0xb0]
0x100304cfc: str      xzr, [sp, #0x190]
0x100304d00: mov      x23, #0
0x100304d04: stp      xzr, xzr, [sp, #0xc0]
0x100304d08: mov      x25, #0
0x100304d0c: stp      xzr, xzr, [sp, #0xf0]
0x100304d10: stp      xzr, xzr, [sp, #0x128]
0x100304d14: stp      xzr, xzr, [sp, #0x110]
0x100304d18: stp      xzr, xzr, [sp, #0xd8]
0x100304d1c: stp      xzr, xzr, [sp, #0x100]
0x100304d20: mov      x26, #0
0x100304d24: str      xzr, [sp, #0x120]
0x100304d28: mov      x22, #0
0x100304d2c: stp      xzr, xzr, [sp, #0x158]
0x100304d30: stp      xzr, xzr, [sp, #0x90]
0x100304d34: stp      xzr, xzr, [sp, #0x168]
0x100304d38: mov      x21, #0
0x100304d3c: mov      x19, #0
0x100304d40: str      xzr, [sp, #0xb8]
0x100304d44: stp      xzr, xzr, [sp, #0xa0]
0x100304d48: stp      xzr, xzr, [sp, #0x138]
0x100304d4c: mov      x28, #0
0x100304d50: mov      x27, #0
0x100304d54: str      xzr, [sp, #0xd0]
0x100304d58: mov      x24, #0
0x100304d5c: str      xzr, [sp, #0x150]
0x100304d60: str      xzr, [sp, #0xe8]
0x100304d64: str      xzr, [sp, #0x188]
0x100304d68: mov      w20, #1
0x100304d6c: b        #0x1003050dc
0x100304d70: bl       #0x100312390  ; _copy_ucrt_path+0x0  ; _perform_sydro_data_migration_tasks+0xd4
0x100304d74: mov      x29, x29
0x100304d78: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xdc
0x100304d7c: str      x0, [sp, #0xd8]
0x100304d80: str      x24, [sp, #0x80]
0x100304d84: cbz      x0, #0x100304f9c
0x100304d88: mov      x26, x0
0x100304d8c: adrp     x28, #0x1003fb000  ; page 0x1003fb000
0x100304d90: ldr      x0, [x28, #0x220]  ; -> c@"list"
0x100304d94: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0xf8
0x100304d98: mov      x29, x29
0x100304d9c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x100
0x100304da0: mov      x19, x0
0x100304da4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100304da8: ldr      x8, [x8, #0x1d0]  ; -> c@"_objc_methlist"
0x100304dac: ldr      x9, [x8]
0x100304db0: str      x9, [sp, #0x158]
0x100304db4: adrp     x8, #0x1003f9000  ; page 0x1003f9000
0x100304db8: add      x8, x8, #0xdf0  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x168
0x100304dbc: stp      x9, x8, [x29, #-0x78]
0x100304dc0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100304dc4: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x100304dc8: sub      x2, x29, #0x70
0x100304dcc: sub      x3, x29, #0x78
0x100304dd0: mov      w4, #1
0x100304dd4: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _perform_sydro_data_migration_tasks+0x138
0x100304dd8: mov      x29, x29
0x100304ddc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x140
0x100304de0: mov      x20, x0
0x100304de4: str      xzr, [sp, #0x300]
0x100304de8: add      x5, sp, #0x300
0x100304dec: mov      x0, x19
0x100304df0: mov      x2, x26
0x100304df4: mov      w3, #1
0x100304df8: mov      x4, x20
0x100304dfc: bl       #0x100350080  ; objc_msgSend$createDirectoryAtPath:withIntermediateDirectories:attributes:error:  ; _perform_sydro_data_migration_tasks+0x160
0x100304e00: mov      x22, x0
0x100304e04: ldr      x0, [sp, #0x300]
0x100304e08: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x16c
0x100304e0c: mov      x21, x0
0x100304e10: mov      x0, x20
0x100304e14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x178
0x100304e18: mov      x0, x19
0x100304e1c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x180
0x100304e20: tbz      w22, #0, #0x100304fd8
0x100304e24: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x100304e28: add      x8, x8, #0xee0  ; _UCRT_FILENAME+0x0
0x100304e2c: ldr      x2, [x8]  ; -> cf@"ucrt.pem"
0x100304e30: mov      x0, x26
0x100304e34: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _perform_sydro_data_migration_tasks+0x198
0x100304e38: mov      x29, x29
0x100304e3c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1a0
0x100304e40: cbz      x0, #0x100305008
0x100304e44: str      x0, [sp, #0x150]
0x100304e48: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100304e4c: add      x8, x8, #0x140  ; _LOCKDOWN_KEYCHAIN_GROUP+0x0
0x100304e50: ldr      x23, [x8]  ; -> cf@"lockdown-identities"
0x100304e54: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100304e58: add      x8, x8, #0x170  ; _UCRT_KEYCHAIN_LABEL+0x0
0x100304e5c: ldr      x20, [x8]  ; -> cf@"com.apple.mobileactivation.ucrt"
0x100304e60: str      x21, [sp, #0x2f8]
0x100304e64: add      x0, sp, #0x318
0x100304e68: add      x3, sp, #0x30c
0x100304e6c: add      x4, sp, #0x2f8
0x100304e70: mov      x1, x23
0x100304e74: mov      x2, x20
0x100304e78: bl       #0x100313128  ; _load_certificate+0x0  ; _perform_sydro_data_migration_tasks+0x1dc
0x100304e7c: ldr      x0, [sp, #0x2f8]
0x100304e80: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1e4
0x100304e84: mov      x19, x0
0x100304e88: mov      x0, x21
0x100304e8c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1f0
0x100304e90: ldr      w8, [sp, #0x30c]
0x100304e94: mov      w9, #-0x62d4
0x100304e98: cmp      w8, w9
0x100304e9c: b.eq     #0x100304ea4
0x100304ea0: cbnz     w8, #0x1003052ac
0x100304ea4: ldr      x8, [sp, #0x318]
0x100304ea8: cbz      x8, #0x1003052d8
0x100304eac: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100304eb0: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100304eb4: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100304eb8: add      x2, x2, #0x708  ; cf@"Migrating UCRT from the keychain."
0x100304ebc: mov      w1, #0
0x100304ec0: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0x224
0x100304ec4: ldr      x0, [sp, #0x318]
0x100304ec8: bl       #0x10034e45c  ; __merge_dict_cb.cold.1+0x29c  ; _perform_sydro_data_migration_tasks+0x22c
0x100304ecc: cbz      x0, #0x1003053c8
0x100304ed0: mov      x22, x0
0x100304ed4: str      x19, [sp, #0x2f0]
0x100304ed8: adrp     x1, #0x1003b4000  ; page 0x1003b4000
0x100304edc: add      x1, x1, #0x9d5  ; c@"CERTIFICATE"
0x100304ee0: add      x2, sp, #0x2f0
0x100304ee4: bl       #0x1002e8510  ; _lockcrypto_create_pem+0x0  ; _perform_sydro_data_migration_tasks+0x248
0x100304ee8: mov      x29, x29
0x100304eec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x250
0x100304ef0: mov      x27, x0
0x100304ef4: ldr      x0, [sp, #0x2f0]
0x100304ef8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x25c
0x100304efc: mov      x21, x0
0x100304f00: mov      x0, x19
0x100304f04: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x268
0x100304f08: mov      x0, x22
0x100304f0c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x270
0x100304f10: cbz      x27, #0x100305428
0x100304f14: mov      x25, x23
0x100304f18: str      x21, [sp, #0x2e8]
0x100304f1c: add      x2, sp, #0x2e8
0x100304f20: ldr      x23, [sp, #0x150]
0x100304f24: mov      x0, x23
0x100304f28: mov      x1, x27
0x100304f2c: bl       #0x10033a3d4  ; _store_data+0x0  ; _perform_sydro_data_migration_tasks+0x290
0x100304f30: mov      x19, x0
0x100304f34: ldr      x0, [sp, #0x2e8]
0x100304f38: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x29c
0x100304f3c: mov      x22, x0
0x100304f40: mov      x0, x21
0x100304f44: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x2a8
0x100304f48: tbz      w19, #0, #0x10030547c
0x100304f4c: str      x22, [sp, #0x2e0]
0x100304f50: add      x2, sp, #0x2e0
0x100304f54: mov      x23, x25
0x100304f58: mov      x0, x25
0x100304f5c: mov      x1, x20
0x100304f60: bl       #0x100313388  ; _delete_certificate+0x0  ; _perform_sydro_data_migration_tasks+0x2c4
0x100304f64: mov      x20, x0
0x100304f68: ldr      x0, [sp, #0x2e0]
0x100304f6c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x2d0
0x100304f70: mov      x19, x0
0x100304f74: mov      x0, x22
0x100304f78: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x2dc
0x100304f7c: tbz      w20, #0, #0x100305510
0x100304f80: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100304f84: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100304f88: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100304f8c: add      x2, x2, #0x788  ; cf@"Successfully migrated UCRT from the keychain."
0x100304f90: mov      w1, #0
0x100304f94: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0x2f8
0x100304f98: b        #0x1003052dc
0x100304f9c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100304fa0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100304fa4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100304fa8: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100304fac: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100304fb0: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100304fb4: add      x5, x5, #0x6c8  ; cf@"Failed to copy UCRT path."
0x100304fb8: mov      w1, #0x43a
0x100304fbc: mov      x3, #-1
0x100304fc0: mov      x4, #0
0x100304fc4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x328
0x100304fc8: mov      x29, x29
0x100304fcc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x330
0x100304fd0: mov      x25, x0
0x100304fd4: b        #0x100305048
0x100304fd8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100304fdc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100304fe0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100304fe4: str      x26, [sp]
0x100304fe8: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100304fec: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100304ff0: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100304ff4: add      x5, x5, #0xa48  ; cf@"Failed to create %@."
0x100304ff8: mov      w1, #0x43f
0x100304ffc: mov      x3, #-1
0x100305000: mov      x4, x21
0x100305004: b        #0x100305030
0x100305008: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10030500c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100305010: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100305014: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305018: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x10030501c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100305020: add      x5, x5, #0xb48  ; cf@"Failed to create UCRT file path."
0x100305024: mov      w1, #0x445
0x100305028: mov      x3, #-1
0x10030502c: mov      x4, #0
0x100305030: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x394
0x100305034: mov      x29, x29
0x100305038: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x39c
0x10030503c: mov      x25, x0
0x100305040: mov      x0, x21
0x100305044: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x3a8
0x100305048: str      xzr, [sp, #0xe8]
0x10030504c: str      xzr, [sp, #0x138]
0x100305050: str      xzr, [sp, #0xa8]
0x100305054: str      xzr, [sp, #0x150]
0x100305058: str      xzr, [sp, #0xd0]
0x10030505c: mov      x27, #0
0x100305060: str      xzr, [sp, #0x140]
0x100305064: stp      xzr, xzr, [sp, #0x98]
0x100305068: stp      xzr, xzr, [sp, #0xb8]
0x10030506c: str      xzr, [sp, #0x130]
0x100305070: str      xzr, [sp, #0x88]
0x100305074: str      xzr, [sp, #0xc8]
0x100305078: mov      x23, #0
0x10030507c: str      xzr, [sp, #0x190]
0x100305080: str      xzr, [sp, #0xb0]
0x100305084: str      xzr, [sp, #0x178]
0x100305088: mov      x0, x25
0x10030508c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _perform_sydro_data_migration_tasks+0x3f0
0x100305090: mov      w20, #0
0x100305094: stp      xzr, xzr, [sp, #0xf0]
0x100305098: stp      xzr, xzr, [sp, #0x110]
0x10030509c: str      xzr, [sp, #0xe0]
0x1003050a0: stp      xzr, xzr, [sp, #0x100]
0x1003050a4: stp      xzr, x25, [sp, #0x180]
0x1003050a8: mov      x26, #0
0x1003050ac: stp      xzr, xzr, [sp, #0x120]
0x1003050b0: mov      x22, #0
0x1003050b4: stp      xzr, xzr, [sp, #0x158]
0x1003050b8: stp      xzr, xzr, [sp, #0x168]
0x1003050bc: str      xzr, [sp, #0x90]
0x1003050c0: mov      x21, #0
0x1003050c4: mov      x19, #0
0x1003050c8: mov      x28, #0
0x1003050cc: mov      x24, #0
0x1003050d0: ldr      x8, [sp, #0x80]
0x1003050d4: str      x25, [x8]
0x1003050d8: ldr      x25, [sp, #0x88]
0x1003050dc: ldr      x0, [sp, #0x318]
0x1003050e0: cbz      x0, #0x1003050e8
0x1003050e4: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x448
0x1003050e8: str      xzr, [sp, #0x318]
0x1003050ec: ldr      x0, [sp, #0x130]
0x1003050f0: cbz      x0, #0x1003050f8
0x1003050f4: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x458
0x1003050f8: cbz      x25, #0x100305104
0x1003050fc: mov      x0, x25
0x100305100: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x464
0x100305104: ldr      x0, [sp, #0x310]
0x100305108: cbz      x0, #0x100305110
0x10030510c: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x470
0x100305110: str      xzr, [sp, #0x310]
0x100305114: ldr      x25, [sp, #0x98]
0x100305118: ldr      x0, [sp, #0x180]
0x10030511c: cbz      x0, #0x100305124
0x100305120: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x484
0x100305124: ldr      x0, [sp, #0x100]
0x100305128: cbz      x0, #0x100305130
0x10030512c: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x490
0x100305130: ldr      x0, [sp, #0xe0]
0x100305134: cbz      x0, #0x10030513c
0x100305138: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x49c
0x10030513c: ldr      x0, [sp, #0x110]
0x100305140: cbz      x0, #0x100305148
0x100305144: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x4a8
0x100305148: ldr      x0, [sp, #0xf8]
0x10030514c: cbz      x0, #0x100305154
0x100305150: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x4b4
0x100305154: ldr      x0, [sp, #0xf0]
0x100305158: cbz      x0, #0x100305160
0x10030515c: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x4c0
0x100305160: mov      x0, x26
0x100305164: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x4c8
0x100305168: ldr      x0, [sp, #0x118]
0x10030516c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x4d0
0x100305170: ldr      x0, [sp, #0x128]
0x100305174: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x4d8
0x100305178: ldr      x0, [sp, #0x120]
0x10030517c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x4e0
0x100305180: mov      x0, x22
0x100305184: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x4e8
0x100305188: ldr      x0, [sp, #0x158]
0x10030518c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x4f0
0x100305190: mov      x0, x25
0x100305194: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x4f8
0x100305198: ldr      x0, [sp, #0x168]
0x10030519c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x500
0x1003051a0: ldr      x0, [sp, #0xd8]
0x1003051a4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x508
0x1003051a8: ldr      x0, [sp, #0x160]
0x1003051ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x510
0x1003051b0: ldr      x0, [sp, #0x108]
0x1003051b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x518
0x1003051b8: ldr      x0, [sp, #0x170]
0x1003051bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x520
0x1003051c0: ldr      x0, [sp, #0x90]
0x1003051c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x528
0x1003051c8: mov      x0, x21
0x1003051cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x530
0x1003051d0: mov      x0, x19
0x1003051d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x538
0x1003051d8: ldr      x0, [sp, #0xb8]
0x1003051dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x540
0x1003051e0: ldr      x0, [sp, #0xa0]
0x1003051e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x548
0x1003051e8: ldr      x0, [sp, #0x140]
0x1003051ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x550
0x1003051f0: mov      x0, x28
0x1003051f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x558
0x1003051f8: mov      x0, x27
0x1003051fc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x560
0x100305200: ldr      x0, [sp, #0xd0]
0x100305204: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x568
0x100305208: mov      x0, x24
0x10030520c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x570
0x100305210: ldr      x0, [sp, #0x150]
0x100305214: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x578
0x100305218: ldr      x0, [sp, #0xa8]
0x10030521c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x580
0x100305220: ldr      x0, [sp, #0x138]
0x100305224: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x588
0x100305228: ldr      x0, [sp, #0xe8]
0x10030522c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x590
0x100305230: ldr      x0, [sp, #0x188]
0x100305234: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x598
0x100305238: ldr      x0, [sp, #0xc8]
0x10030523c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x5a0
0x100305240: ldr      x0, [sp, #0xc0]
0x100305244: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x5a8
0x100305248: mov      x0, x23
0x10030524c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x5b0
0x100305250: ldr      x0, [sp, #0x190]
0x100305254: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x5b8
0x100305258: ldr      x0, [sp, #0xb0]
0x10030525c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x5c0
0x100305260: ldr      x0, [sp, #0x178]
0x100305264: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x5c8
0x100305268: ldr      x0, [sp, #0x148]
0x10030526c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x5d0
0x100305270: ldur     x8, [x29, #-0x68]
0x100305274: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x100305278: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10030527c: ldr      x9, [x9]
0x100305280: cmp      x9, x8
0x100305284: b.ne     #0x100307638
0x100305288: mov      x0, x20
0x10030528c: add      sp, sp, #0x550
0x100305290: ldp      x29, x30, [sp, #0x50]
0x100305294: ldp      x20, x19, [sp, #0x40]
0x100305298: ldp      x22, x21, [sp, #0x30]
0x10030529c: ldp      x24, x23, [sp, #0x20]
0x1003052a0: ldp      x26, x25, [sp, #0x10]
0x1003052a4: ldp      x28, x27, [sp], #0x60
0x1003052a8: retab    
0x1003052ac: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003052b0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003052b4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003052b8: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1003052bc: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x1003052c0: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1003052c4: add      x5, x5, #0x6e8  ; cf@"Failed to query keychain."
0x1003052c8: mov      w1, #0x44b
0x1003052cc: mov      x3, #-1
0x1003052d0: mov      x4, x19
0x1003052d4: b        #0x1003053f0
0x1003052d8: mov      x27, #0
0x1003052dc: ldr      x0, [sp, #0x150]
0x1003052e0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x644
0x1003052e4: mov      x20, x0
0x1003052e8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003052ec: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x1003052f0: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _perform_sydro_data_migration_tasks+0x654
0x1003052f4: str      xzr, [sp, #0x330]
0x1003052f8: add      x4, sp, #0x330
0x1003052fc: str      x20, [sp, #0x150]
0x100305300: mov      x2, x20
0x100305304: mov      x3, #0
0x100305308: bl       #0x100350b20  ; objc_msgSend$initWithContentsOfFile:options:error:  ; _perform_sydro_data_migration_tasks+0x66c
0x10030530c: mov      x25, x0
0x100305310: ldr      x0, [sp, #0x330]
0x100305314: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x678
0x100305318: mov      x22, x0
0x10030531c: str      x27, [sp, #0xd0]
0x100305320: str      x23, [sp, #0x128]
0x100305324: cbz      x25, #0x100305418
0x100305328: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10030532c: ldr      x8, [x8, #0x1a0]  ; -> __mh_execute_header+0x19b
0x100305330: ldr      x0, [x8]
0x100305334: mov      x1, x25
0x100305338: bl       #0x10034e4bc  ; __merge_dict_cb.cold.1+0x2fc  ; _perform_sydro_data_migration_tasks+0x69c
0x10030533c: cbz      x0, #0x1003054c4
0x100305340: mov      x21, x0
0x100305344: str      x22, [sp, #0x328]
0x100305348: adrp     x1, #0x1003b4000  ; page 0x1003b4000
0x10030534c: add      x1, x1, #0x9d5  ; c@"CERTIFICATE"
0x100305350: add      x2, sp, #0x328
0x100305354: mov      x0, x25
0x100305358: bl       #0x1002e8510  ; _lockcrypto_create_pem+0x0  ; _perform_sydro_data_migration_tasks+0x6bc
0x10030535c: mov      x29, x29
0x100305360: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x6c4
0x100305364: mov      x20, x0
0x100305368: ldr      x0, [sp, #0x328]
0x10030536c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x6d0
0x100305370: mov      x24, x0
0x100305374: mov      x0, x22
0x100305378: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x6dc
0x10030537c: mov      x0, x25
0x100305380: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x6e4
0x100305384: cbz      x20, #0x1003054d4
0x100305388: str      x24, [sp, #0x320]
0x10030538c: add      x2, sp, #0x320
0x100305390: ldr      x25, [sp, #0x150]
0x100305394: mov      x0, x25
0x100305398: mov      x1, x20
0x10030539c: bl       #0x10033a3d4  ; _store_data+0x0  ; _perform_sydro_data_migration_tasks+0x700
0x1003053a0: mov      x23, x0
0x1003053a4: ldr      x0, [sp, #0x320]
0x1003053a8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x70c
0x1003053ac: mov      x22, x0
0x1003053b0: mov      x0, x24
0x1003053b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x718
0x1003053b8: tbz      w23, #0, #0x100305554
0x1003053bc: mov      x0, x21
0x1003053c0: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x724
0x1003053c4: b        #0x10030541c
0x1003053c8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003053cc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003053d0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003053d4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1003053d8: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x1003053dc: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1003053e0: add      x5, x5, #0x728  ; cf@"Failed to copy UCRT certificate data."
0x1003053e4: mov      w1, #0x454
0x1003053e8: mov      x3, #-1
0x1003053ec: mov      x4, #0
0x1003053f0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x754
0x1003053f4: mov      x29, x29
0x1003053f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x75c
0x1003053fc: mov      x25, x0
0x100305400: mov      x0, x19
0x100305404: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x768
0x100305408: str      xzr, [sp, #0xe8]
0x10030540c: str      xzr, [sp, #0x138]
0x100305410: str      xzr, [sp, #0xa8]
0x100305414: b        #0x100305058
0x100305418: mov      x20, #0
0x10030541c: mov      w21, #1
0x100305420: mov      x23, x19
0x100305424: b        #0x1003055b4
0x100305428: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10030542c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100305430: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100305434: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305438: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x10030543c: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100305440: add      x5, x5, #0x748  ; cf@"Failed to create UCRT PEM data."
0x100305444: mov      w1, #0x45a
0x100305448: mov      x3, #-1
0x10030544c: mov      x4, x21
0x100305450: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x7b4
0x100305454: mov      x29, x29
0x100305458: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x7bc
0x10030545c: mov      x25, x0
0x100305460: mov      x0, x21
0x100305464: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x7c8
0x100305468: str      xzr, [sp, #0xe8]
0x10030546c: str      xzr, [sp, #0x138]
0x100305470: str      xzr, [sp, #0xa8]
0x100305474: str      xzr, [sp, #0xd0]
0x100305478: b        #0x100305060
0x10030547c: str      x27, [sp, #0xd0]
0x100305480: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305484: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100305488: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10030548c: str      x23, [sp]
0x100305490: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305494: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305498: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x10030549c: add      x5, x5, #0xb68  ; cf@"Failed to store UCRT at %@."
0x1003054a0: mov      w1, #0x45f
0x1003054a4: mov      x3, #-1
0x1003054a8: mov      x4, x22
0x1003054ac: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x810
0x1003054b0: mov      x29, x29
0x1003054b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x818
0x1003054b8: mov      x25, x0
0x1003054bc: mov      x0, x22
0x1003054c0: b        #0x100305764
0x1003054c4: mov      w21, #1
0x1003054c8: mov      x23, x19
0x1003054cc: mov      x20, x25
0x1003054d0: b        #0x1003055b4
0x1003054d4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003054d8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003054dc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003054e0: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1003054e4: add      x0, x0, #0xb07  ; c@"convert_ucrt_from_der_to_pem"
0x1003054e8: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1003054ec: add      x5, x5, #0x748  ; cf@"Failed to create UCRT PEM data."
0x1003054f0: mov      w1, #0xd8
0x1003054f4: mov      x3, #-1
0x1003054f8: mov      x4, x24
0x1003054fc: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x860
0x100305500: mov      x29, x29
0x100305504: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x868
0x100305508: mov      x23, x0
0x10030550c: b        #0x100305594
0x100305510: str      x27, [sp, #0xd0]
0x100305514: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305518: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10030551c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100305520: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305524: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305528: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x10030552c: add      x5, x5, #0x768  ; cf@"Failed to delete UCRT."
0x100305530: mov      w1, #0x464
0x100305534: mov      x3, #-1
0x100305538: mov      x4, x19
0x10030553c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x8a0
0x100305540: mov      x29, x29
0x100305544: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x8a8
0x100305548: mov      x25, x0
0x10030554c: mov      x0, x19
0x100305550: b        #0x100305764
0x100305554: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305558: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10030555c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100305560: str      x25, [sp]
0x100305564: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305568: add      x0, x0, #0xb07  ; c@"convert_ucrt_from_der_to_pem"
0x10030556c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100305570: add      x5, x5, #0xb68  ; cf@"Failed to store UCRT at %@."
0x100305574: mov      w1, #0xdd
0x100305578: mov      x3, #-1
0x10030557c: mov      x4, x22
0x100305580: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x8e4
0x100305584: mov      x29, x29
0x100305588: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x8ec
0x10030558c: mov      x23, x0
0x100305590: mov      x24, x22
0x100305594: mov      x0, x24
0x100305598: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x8fc
0x10030559c: mov      x0, x21
0x1003055a0: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x904
0x1003055a4: mov      x0, x23
0x1003055a8: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _perform_sydro_data_migration_tasks+0x90c
0x1003055ac: mov      w21, #0
0x1003055b0: mov      x22, x23
0x1003055b4: mov      x0, x22
0x1003055b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x91c
0x1003055bc: mov      x0, x20
0x1003055c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x924
0x1003055c4: ldr      x0, [sp, #0x150]
0x1003055c8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x92c
0x1003055cc: mov      x0, x23
0x1003055d0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x934
0x1003055d4: mov      x20, x0
0x1003055d8: mov      x0, x19
0x1003055dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x940
0x1003055e0: tbz      w21, #0, #0x100305728
0x1003055e4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003055e8: add      x8, x8, #0x178  ; _DCRT_KEYCHAIN_LABEL+0x0
0x1003055ec: ldr      x19, [x8]  ; -> cf@"com.apple.mobileactivationd.dcrt"
0x1003055f0: str      x20, [sp, #0x2d8]
0x1003055f4: add      x2, sp, #0x30c
0x1003055f8: add      x3, sp, #0x2d8
0x1003055fc: ldr      x22, [sp, #0x128]
0x100305600: mov      x0, x22
0x100305604: mov      x1, x19
0x100305608: bl       #0x100314adc  ; _copy_keychain_data+0x0  ; _perform_sydro_data_migration_tasks+0x96c
0x10030560c: mov      x29, x29
0x100305610: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x974
0x100305614: mov      x27, x0
0x100305618: ldr      x0, [sp, #0x2d8]
0x10030561c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x980
0x100305620: mov      x25, x0
0x100305624: mov      x0, x20
0x100305628: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x98c
0x10030562c: ldr      w8, [sp, #0x30c]
0x100305630: mov      w9, #-0x62d4
0x100305634: cmp      w8, w9
0x100305638: b.eq     #0x100305640
0x10030563c: cbnz     w8, #0x100305778
0x100305640: cbz      x27, #0x1003057c4
0x100305644: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305648: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x10030564c: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305650: add      x2, x2, #0x7c8  ; cf@"Migrating DCRT from the keychain."
0x100305654: mov      w1, #0
0x100305658: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0x9bc
0x10030565c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305660: add      x8, x8, #0x458  ; _kMAOptionsUseCommittedDAK+0x0
0x100305664: ldr      x8, [x8]  ; -> cf@"UseCommittedDAK"
0x100305668: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x10030566c: ldr      x9, [x9, #0x198]  ; -> __mh_execute_header+0x19a
0x100305670: adrp     x10, #0x1003d1000  ; page 0x1003d1000
0x100305674: add      x10, x10, #0x460  ; _kMAOptionsSkipCertificateValidation+0x0
0x100305678: ldr      x10, [x10]  ; -> cf@"SkipCertificateValidation"
0x10030567c: stp      x8, x10, [x29, #-0x98]
0x100305680: stp      x9, x9, [x29, #-0x88]
0x100305684: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100305688: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x10030568c: sub      x2, x29, #0x88
0x100305690: sub      x3, x29, #0x98
0x100305694: mov      w4, #2
0x100305698: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _perform_sydro_data_migration_tasks+0x9fc
0x10030569c: mov      x29, x29
0x1003056a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xa04
0x1003056a4: mov      x2, x0
0x1003056a8: str      x25, [sp, #0x2d0]
0x1003056ac: add      x3, sp, #0x2d0
0x1003056b0: ldr      x0, [sp, #0x148]
0x1003056b4: mov      x1, x27
0x1003056b8: str      x2, [sp, #0x140]
0x1003056bc: bl       #0x1002d8b38  ; _storeDCRT+0x0  ; _perform_sydro_data_migration_tasks+0xa20
0x1003056c0: mov      x21, x0
0x1003056c4: ldr      x0, [sp, #0x2d0]
0x1003056c8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0xa2c
0x1003056cc: mov      x20, x0
0x1003056d0: mov      x0, x25
0x1003056d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xa38
0x1003056d8: tbz      w21, #0, #0x100305b80
0x1003056dc: str      x20, [sp, #0x2c8]
0x1003056e0: add      x2, sp, #0x2c8
0x1003056e4: mov      x0, x22
0x1003056e8: mov      x1, x19
0x1003056ec: bl       #0x100314f94  ; _delete_keychain_data+0x0  ; _perform_sydro_data_migration_tasks+0xa50
0x1003056f0: mov      x19, x0
0x1003056f4: ldr      x0, [sp, #0x2c8]
0x1003056f8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0xa5c
0x1003056fc: mov      x25, x0
0x100305700: mov      x0, x20
0x100305704: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xa68
0x100305708: tbz      w19, #0, #0x100306020
0x10030570c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305710: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305714: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305718: add      x2, x2, #0x828  ; cf@"Successfully migrated DCRT from the keychain."
0x10030571c: mov      w1, #0
0x100305720: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0xa84
0x100305724: b        #0x1003057c8
0x100305728: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10030572c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100305730: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100305734: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305738: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x10030573c: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100305740: add      x5, x5, #0x7a8  ; cf@"Failed to migrate UCRT from DER to PEM."
0x100305744: mov      w1, #0x46e
0x100305748: mov      x3, #-1
0x10030574c: mov      x4, x20
0x100305750: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0xab4
0x100305754: mov      x29, x29
0x100305758: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xabc
0x10030575c: mov      x25, x0
0x100305760: mov      x0, x20
0x100305764: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xac8
0x100305768: str      xzr, [sp, #0xe8]
0x10030576c: str      xzr, [sp, #0x138]
0x100305770: str      xzr, [sp, #0xa8]
0x100305774: b        #0x10030505c
0x100305778: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10030577c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100305780: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100305784: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305788: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x10030578c: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100305790: add      x5, x5, #0x6e8  ; cf@"Failed to query keychain."
0x100305794: mov      w1, #0x476
0x100305798: mov      x3, #-1
0x10030579c: mov      x4, x25
0x1003057a0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0xb04
0x1003057a4: mov      x29, x29
0x1003057a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xb0c
0x1003057ac: mov      x19, x0
0x1003057b0: mov      x0, x25
0x1003057b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xb18
0x1003057b8: str      xzr, [sp, #0xe8]
0x1003057bc: stp      xzr, xzr, [sp, #0x138]
0x1003057c0: b        #0x100306068
0x1003057c4: str      xzr, [sp, #0x140]
0x1003057c8: str      x27, [sp, #0x78]
0x1003057cc: add      x8, sp, #0x230
0x1003057d0: movi     v0.2d, #0000000000000000
0x1003057d4: stp      q0, q0, [x8, #0x70]
0x1003057d8: stp      q0, q0, [x8, #0x50]
0x1003057dc: adrp     x0, #0x1003fa000  ; page 0x1003fa000
0x1003057e0: add      x0, x0, #0x608  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x980
0x1003057e4: add      x2, sp, #0x280
0x1003057e8: add      x3, sp, #0x488
0x1003057ec: mov      w4, #0x10
0x1003057f0: bl       #0x100350040  ; objc_msgSend$countByEnumeratingWithState:objects:count:  ; _perform_sydro_data_migration_tasks+0xb54
0x1003057f4: str      x0, [sp, #0x168]
0x1003057f8: mov      x23, #0
0x1003057fc: cbz      x0, #0x100305bd0
0x100305800: str      xzr, [sp, #0x190]
0x100305804: mov      x27, #0
0x100305808: mov      x24, #0
0x10030580c: ldr      x8, [sp, #0x290]
0x100305810: ldr      x8, [x8]
0x100305814: str      x8, [sp, #0x160]
0x100305818: mov      x21, #0
0x10030581c: mov      x19, x24
0x100305820: ldr      x8, [sp, #0x290]
0x100305824: ldr      x8, [x8]
0x100305828: ldr      x9, [sp, #0x160]
0x10030582c: cmp      x8, x9
0x100305830: b.eq     #0x100305840
0x100305834: adrp     x0, #0x1003fa000  ; page 0x1003fa000
0x100305838: add      x0, x0, #0x608  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x980
0x10030583c: bl       #0x10034ef8c  ; __merge_dict_cb.cold.1+0xdcc  ; _perform_sydro_data_migration_tasks+0xba0
0x100305840: ldr      x8, [sp, #0x288]
0x100305844: ldr      x22, [x8, x21, lsl #3]
0x100305848: ldr      x0, [x28, #0x220]
0x10030584c: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0xbb0
0x100305850: mov      x29, x29
0x100305854: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xbb8
0x100305858: mov      x20, x0
0x10030585c: str      x22, [sp, #0x188]
0x100305860: mov      x2, x22
0x100305864: mov      x3, #0
0x100305868: bl       #0x10034fd40  ; objc_msgSend$contentsOfDirectoryAtPath:error:  ; _perform_sydro_data_migration_tasks+0xbcc
0x10030586c: mov      x29, x29
0x100305870: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xbd4
0x100305874: mov      x24, x0
0x100305878: mov      x0, x19
0x10030587c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xbe0
0x100305880: mov      x0, x20
0x100305884: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xbe8
0x100305888: mov      x0, x24
0x10030588c: bl       #0x100350020  ; objc_msgSend$count  ; _perform_sydro_data_migration_tasks+0xbf0
0x100305890: cbz      x0, #0x100305b48
0x100305894: str      x21, [sp, #0x170]
0x100305898: bl       #0x100002bb8  ; _copy_activation_records_directory_path+0x0  ; _perform_sydro_data_migration_tasks+0xbfc
0x10030589c: mov      x29, x29
0x1003058a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xc04
0x1003058a4: mov      x22, x0
0x1003058a8: mov      x0, x23
0x1003058ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xc10
0x1003058b0: mov      x21, x28
0x1003058b4: ldr      x0, [x28, #0x220]
0x1003058b8: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0xc1c
0x1003058bc: mov      x29, x29
0x1003058c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xc24
0x1003058c4: mov      x19, x0
0x1003058c8: ldr      x8, [sp, #0x158]
0x1003058cc: str      x8, [sp, #0x478]
0x1003058d0: adrp     x8, #0x1003f9000  ; page 0x1003f9000
0x1003058d4: add      x8, x8, #0xe08  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x180
0x1003058d8: str      x8, [sp, #0x480]
0x1003058dc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003058e0: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1003058e4: add      x2, sp, #0x480
0x1003058e8: add      x3, sp, #0x478
0x1003058ec: mov      w4, #1
0x1003058f0: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _perform_sydro_data_migration_tasks+0xc54
0x1003058f4: mov      x29, x29
0x1003058f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xc5c
0x1003058fc: mov      x23, x0
0x100305900: str      x25, [sp, #0x278]
0x100305904: add      x5, sp, #0x278
0x100305908: mov      x0, x19
0x10030590c: mov      x2, x22
0x100305910: mov      w3, #1
0x100305914: mov      x4, x23
0x100305918: bl       #0x100350080  ; objc_msgSend$createDirectoryAtPath:withIntermediateDirectories:attributes:error:  ; _perform_sydro_data_migration_tasks+0xc7c
0x10030591c: mov      x26, x0
0x100305920: ldr      x0, [sp, #0x278]
0x100305924: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0xc88
0x100305928: mov      x20, x0
0x10030592c: mov      x0, x25
0x100305930: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xc94
0x100305934: mov      x0, x23
0x100305938: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xc9c
0x10030593c: mov      x0, x19
0x100305940: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xca4
0x100305944: tbnz     w26, #0, #0x100305964
0x100305948: stp      x22, x20, [sp]
0x10030594c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305950: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305954: mov      w1, #0
0x100305958: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x10030595c: add      x2, x2, #0x8e8  ; cf@"Could not create path %@: %@"
0x100305960: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0xcc4
0x100305964: add      x8, sp, #0x230
0x100305968: movi     v0.2d, #0000000000000000
0x10030596c: stp      q0, q0, [x8, #0x20]
0x100305970: stp      q0, q0, [x8]
0x100305974: str      x24, [sp, #0x178]
0x100305978: mov      x0, x24
0x10030597c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0xce0
0x100305980: add      x2, sp, #0x230
0x100305984: add      x3, sp, #0x3f8
0x100305988: str      x0, [sp, #0x180]
0x10030598c: mov      w4, #0x10
0x100305990: bl       #0x100350040  ; objc_msgSend$countByEnumeratingWithState:objects:count:  ; _perform_sydro_data_migration_tasks+0xcf4
0x100305994: cbz      x0, #0x100305b30
0x100305998: mov      x28, x0
0x10030599c: ldr      x8, [sp, #0x240]
0x1003059a0: ldr      x25, [x8]
0x1003059a4: mov      x24, #0
0x1003059a8: ldr      x19, [sp, #0x190]
0x1003059ac: mov      x23, x27
0x1003059b0: ldr      x8, [sp, #0x240]
0x1003059b4: ldr      x8, [x8]
0x1003059b8: cmp      x8, x25
0x1003059bc: b.eq     #0x1003059c8
0x1003059c0: ldr      x0, [sp, #0x180]
0x1003059c4: bl       #0x10034ef8c  ; __merge_dict_cb.cold.1+0xdcc  ; _perform_sydro_data_migration_tasks+0xd28
0x1003059c8: ldr      x8, [sp, #0x238]
0x1003059cc: ldr      x27, [x8, x24, lsl #3]
0x1003059d0: ldr      x0, [sp, #0x188]
0x1003059d4: mov      x2, x27
0x1003059d8: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _perform_sydro_data_migration_tasks+0xd3c
0x1003059dc: mov      x29, x29
0x1003059e0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xd44
0x1003059e4: mov      x26, x0
0x1003059e8: mov      x0, x23
0x1003059ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xd50
0x1003059f0: mov      x0, x22
0x1003059f4: mov      x2, x27
0x1003059f8: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _perform_sydro_data_migration_tasks+0xd5c
0x1003059fc: mov      x29, x29
0x100305a00: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xd64
0x100305a04: mov      x27, x0
0x100305a08: mov      x0, x19
0x100305a0c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xd70
0x100305a10: stp      x26, x27, [sp]
0x100305a14: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305a18: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305a1c: mov      w1, #0
0x100305a20: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305a24: add      x2, x2, #0x868  ; cf@"Migrating %@ to %@"
0x100305a28: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0xd8c
0x100305a2c: ldr      x0, [x21, #0x220]
0x100305a30: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0xd94
0x100305a34: mov      x29, x29
0x100305a38: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xd9c
0x100305a3c: mov      x23, x0
0x100305a40: str      x20, [sp, #0x228]
0x100305a44: add      x4, sp, #0x228
0x100305a48: mov      x2, x26
0x100305a4c: str      x27, [sp, #0x190]
0x100305a50: mov      x3, x27
0x100305a54: bl       #0x10034ff60  ; objc_msgSend$copyItemAtPath:toPath:error:  ; _perform_sydro_data_migration_tasks+0xdb8
0x100305a58: mov      x27, x0
0x100305a5c: ldr      x0, [sp, #0x228]
0x100305a60: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0xdc4
0x100305a64: mov      x19, x0
0x100305a68: mov      x0, x20
0x100305a6c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xdd0
0x100305a70: mov      x0, x23
0x100305a74: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xdd8
0x100305a78: tbnz     w27, #0, #0x100305a98
0x100305a7c: stp      x26, x19, [sp]
0x100305a80: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305a84: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305a88: mov      w1, #0
0x100305a8c: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305a90: add      x2, x2, #0x888  ; cf@"Failed to copy %@: %@"
0x100305a94: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0xdf8
0x100305a98: ldr      x0, [x21, #0x220]
0x100305a9c: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0xe00
0x100305aa0: mov      x29, x29
0x100305aa4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xe08
0x100305aa8: mov      x23, x0
0x100305aac: str      x19, [sp, #0x220]
0x100305ab0: add      x3, sp, #0x220
0x100305ab4: mov      x2, x26
0x100305ab8: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _perform_sydro_data_migration_tasks+0xe1c
0x100305abc: mov      x27, x0
0x100305ac0: ldr      x0, [sp, #0x220]
0x100305ac4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0xe28
0x100305ac8: mov      x20, x0
0x100305acc: mov      x0, x19
0x100305ad0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xe34
0x100305ad4: mov      x0, x23
0x100305ad8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xe3c
0x100305adc: tbnz     w27, #0, #0x100305afc
0x100305ae0: stp      x26, x20, [sp]
0x100305ae4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305ae8: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305aec: mov      w1, #0
0x100305af0: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305af4: add      x2, x2, #0x8a8  ; cf@"Failed to delete %@: %@"
0x100305af8: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0xe5c
0x100305afc: add      x24, x24, #1  ; 0x1
0x100305b00: ldr      x19, [sp, #0x190]
0x100305b04: mov      x23, x26
0x100305b08: subs     x28, x28, #1
0x100305b0c: b.ne     #0x1003059b0
0x100305b10: mov      x27, x26
0x100305b14: add      x2, sp, #0x230
0x100305b18: add      x3, sp, #0x3f8
0x100305b1c: ldr      x0, [sp, #0x180]
0x100305b20: mov      w4, #0x10
0x100305b24: bl       #0x100350040  ; objc_msgSend$countByEnumeratingWithState:objects:count:  ; _perform_sydro_data_migration_tasks+0xe88
0x100305b28: mov      x28, x0
0x100305b2c: cbnz     x0, #0x1003059a4
0x100305b30: ldr      x0, [sp, #0x180]
0x100305b34: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xe98
0x100305b38: mov      x25, x20
0x100305b3c: mov      x23, x22
0x100305b40: mov      x28, x21
0x100305b44: ldp      x21, x24, [sp, #0x170]
0x100305b48: add      x21, x21, #1
0x100305b4c: mov      x19, x24
0x100305b50: ldr      x8, [sp, #0x168]
0x100305b54: cmp      x21, x8
0x100305b58: b.ne     #0x100305820
0x100305b5c: add      x2, sp, #0x280
0x100305b60: add      x3, sp, #0x488
0x100305b64: adrp     x0, #0x1003fa000  ; page 0x1003fa000
0x100305b68: add      x0, x0, #0x608  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x980
0x100305b6c: mov      w4, #0x10
0x100305b70: bl       #0x100350040  ; objc_msgSend$countByEnumeratingWithState:objects:count:  ; _perform_sydro_data_migration_tasks+0xed4
0x100305b74: str      x0, [sp, #0x168]
0x100305b78: cbnz     x0, #0x100305818
0x100305b7c: b        #0x100305bdc
0x100305b80: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305b84: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100305b88: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100305b8c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305b90: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305b94: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100305b98: add      x5, x5, #0x7e8  ; cf@"Failed to store DCRT."
0x100305b9c: mov      w1, #0x488
0x100305ba0: mov      x3, #-1
0x100305ba4: mov      x4, x20
0x100305ba8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0xf0c
0x100305bac: mov      x29, x29
0x100305bb0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xf14
0x100305bb4: mov      x25, x0
0x100305bb8: mov      x0, x20
0x100305bbc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xf20
0x100305bc0: str      xzr, [sp, #0xe8]
0x100305bc4: str      xzr, [sp, #0x138]
0x100305bc8: str      xzr, [sp, #0xa8]
0x100305bcc: b        #0x100305064
0x100305bd0: str      xzr, [sp, #0x190]
0x100305bd4: mov      x27, #0
0x100305bd8: mov      x24, #0
0x100305bdc: ldr      x0, [x28, #0x220]
0x100305be0: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0xf44
0x100305be4: mov      x29, x29
0x100305be8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xf4c
0x100305bec: mov      x19, x0
0x100305bf0: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305bf4: add      x2, x2, #0x8c8  ; cf@"/private/var/mobile/Library/mad/data_ark.plist"
0x100305bf8: bl       #0x100350680  ; objc_msgSend$fileExistsAtPath:  ; _perform_sydro_data_migration_tasks+0xf5c
0x100305bfc: mov      x20, x0
0x100305c00: mov      x0, x19
0x100305c04: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xf68
0x100305c08: cbz      w20, #0x100305d1c
0x100305c0c: mov      x26, x25
0x100305c10: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100305c14: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x100305c18: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305c1c: add      x2, x2, #0x8c8  ; cf@"/private/var/mobile/Library/mad/data_ark.plist"
0x100305c20: bl       #0x100350500  ; objc_msgSend$dictionaryWithContentsOfFile:  ; _perform_sydro_data_migration_tasks+0xf84
0x100305c24: mov      x29, x29
0x100305c28: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xf8c
0x100305c2c: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305c30: add      x2, x2, #0x8e8  ; cf@"-LastActivated"
0x100305c34: str      x0, [sp, #0xc0]
0x100305c38: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _perform_sydro_data_migration_tasks+0xf9c
0x100305c3c: mov      x29, x29
0x100305c40: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xfa4
0x100305c44: mov      x22, x0
0x100305c48: bl       #0x100002480  ; _isNSString+0x0  ; _perform_sydro_data_migration_tasks+0xfac
0x100305c4c: mov      x29, x29
0x100305c50: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xfb4
0x100305c54: cbz      x0, #0x100305ca0
0x100305c58: mov      x20, x0
0x100305c5c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305c60: add      x8, x8, #0x670  ; _kMALastBuildActivatedKey+0x0
0x100305c64: ldr      x19, [x8]  ; -> cf@"LastActivated"
0x100305c68: ldr      x0, [sp, #0x148]
0x100305c6c: mov      x1, #0
0x100305c70: mov      x2, x19
0x100305c74: bl       #0x1002e20b8  ; _data_ark_exists+0x0  ; _perform_sydro_data_migration_tasks+0xfd8
0x100305c78: mov      x21, x0
0x100305c7c: mov      x0, x20
0x100305c80: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xfe4
0x100305c84: tbnz     w21, #0, #0x100305ca0
0x100305c88: ldr      x0, [sp, #0x148]
0x100305c8c: mov      x1, #0
0x100305c90: mov      x2, x19
0x100305c94: mov      x3, x22
0x100305c98: mov      w4, #1
0x100305c9c: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _perform_sydro_data_migration_tasks+0x1000
0x100305ca0: mov      x25, x22
0x100305ca4: ldr      x0, [x28, #0x220]
0x100305ca8: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0x100c
0x100305cac: mov      x29, x29
0x100305cb0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1014
0x100305cb4: mov      x21, x0
0x100305cb8: str      x26, [sp, #0x218]
0x100305cbc: adrp     x19, #0x1003f0000  ; page 0x1003f0000
0x100305cc0: add      x19, x19, #0x8c8  ; cf@"/private/var/mobile/Library/mad/data_ark.plist"
0x100305cc4: add      x3, sp, #0x218
0x100305cc8: mov      x2, x19
0x100305ccc: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _perform_sydro_data_migration_tasks+0x1030
0x100305cd0: mov      x22, x0
0x100305cd4: ldr      x0, [sp, #0x218]
0x100305cd8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x103c
0x100305cdc: mov      x20, x0
0x100305ce0: mov      x0, x26
0x100305ce4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1048
0x100305ce8: mov      x0, x21
0x100305cec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1050
0x100305cf0: tbnz     w22, #0, #0x100305d10
0x100305cf4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305cf8: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305cfc: stp      x19, x20, [sp]
0x100305d00: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305d04: add      x2, x2, #0x8a8  ; cf@"Failed to delete %@: %@"
0x100305d08: mov      w1, #0
0x100305d0c: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0x1070
0x100305d10: str      x20, [sp, #0x188]
0x100305d14: mov      x22, x25
0x100305d18: b        #0x100305d28
0x100305d1c: str      x25, [sp, #0x188]
0x100305d20: mov      x22, #0
0x100305d24: str      xzr, [sp, #0xc0]
0x100305d28: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305d2c: add      x8, x8, #0x8c0  ; _kMAUIKLegacyMigrationCompleted+0x0
0x100305d30: ldr      x20, [x8]  ; -> cf@"UIKLegacyMigrationCompleted"
0x100305d34: ldr      x0, [sp, #0x148]
0x100305d38: mov      x1, #0
0x100305d3c: mov      x2, x20
0x100305d40: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _perform_sydro_data_migration_tasks+0x10a4
0x100305d44: mov      x29, x29
0x100305d48: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x10ac
0x100305d4c: mov      x25, x0
0x100305d50: bl       #0x10000240c  ; _isNSNumber+0x0  ; _perform_sydro_data_migration_tasks+0x10b4
0x100305d54: mov      x29, x29
0x100305d58: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x10bc
0x100305d5c: str      x22, [sp, #0xc8]
0x100305d60: stp      x27, x25, [sp, #0xb0]
0x100305d64: str      x24, [sp, #0x178]
0x100305d68: cbz      x0, #0x100305e2c
0x100305d6c: mov      x19, x0
0x100305d70: mov      x0, x25
0x100305d74: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _perform_sydro_data_migration_tasks+0x10d8
0x100305d78: mov      x21, x0
0x100305d7c: mov      x0, x19
0x100305d80: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x10e4
0x100305d84: tbz      w21, #0, #0x100305e2c
0x100305d88: str      xzr, [sp, #0xe8]
0x100305d8c: stp      xzr, xzr, [sp, #0x130]
0x100305d90: str      xzr, [sp, #0xa8]
0x100305d94: str      xzr, [sp, #0x88]
0x100305d98: ldr      x19, [sp, #0x148]
0x100305d9c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305da0: add      x8, x8, #0x8c8  ; _kMAMFIFactoryCertificatesMigrationCompleted+0x0
0x100305da4: ldr      x22, [x8]  ; -> cf@"MFIFactoryCertificatesMigrationCompleted"
0x100305da8: mov      x0, x19
0x100305dac: mov      x1, #0
0x100305db0: mov      x2, x22
0x100305db4: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _perform_sydro_data_migration_tasks+0x1118
0x100305db8: mov      x29, x29
0x100305dbc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1120
0x100305dc0: mov      x26, x0
0x100305dc4: bl       #0x10000240c  ; _isNSNumber+0x0  ; _perform_sydro_data_migration_tasks+0x1128
0x100305dc8: mov      x29, x29
0x100305dcc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1130
0x100305dd0: str      x26, [sp, #0xa0]
0x100305dd4: cbz      x0, #0x100306098
0x100305dd8: mov      x19, x0
0x100305ddc: mov      x0, x26
0x100305de0: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _perform_sydro_data_migration_tasks+0x1144
0x100305de4: mov      x20, x0
0x100305de8: mov      x0, x19
0x100305dec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1150
0x100305df0: tbz      w20, #0, #0x100306098
0x100305df4: stp      xzr, xzr, [sp, #0x90]
0x100305df8: stp      xzr, xzr, [sp, #0x168]
0x100305dfc: stp      xzr, xzr, [sp, #0x100]
0x100305e00: stp      xzr, xzr, [sp, #0x158]
0x100305e04: mov      x22, #0
0x100305e08: stp      xzr, xzr, [sp, #0x120]
0x100305e0c: stp      xzr, xzr, [sp, #0x110]
0x100305e10: mov      x26, #0
0x100305e14: str      xzr, [sp, #0x180]
0x100305e18: str      xzr, [sp, #0xe0]
0x100305e1c: stp      xzr, xzr, [sp, #0xf0]
0x100305e20: ldr      x19, [sp, #0x148]
0x100305e24: ldr      x25, [sp, #0x88]
0x100305e28: b        #0x1003071e4
0x100305e2c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305e30: add      x8, x8, #0x160  ; _UIK_KEYCHAIN_LABEL_LEGACY+0x0
0x100305e34: ldr      x22, [x8]  ; -> cf@"com.apple.mobileactivation.uik"
0x100305e38: ldr      x26, [sp, #0x188]
0x100305e3c: str      x26, [sp, #0x210]
0x100305e40: add      x2, sp, #0x30c
0x100305e44: add      x3, sp, #0x210
0x100305e48: ldr      x0, [sp, #0x128]
0x100305e4c: mov      x1, x22
0x100305e50: bl       #0x100314adc  ; _copy_keychain_data+0x0  ; _perform_sydro_data_migration_tasks+0x11b4
0x100305e54: mov      x29, x29
0x100305e58: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x11bc
0x100305e5c: mov      x24, x0
0x100305e60: ldr      x0, [sp, #0x210]
0x100305e64: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x11c8
0x100305e68: mov      x19, x0
0x100305e6c: mov      x0, x26
0x100305e70: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x11d4
0x100305e74: ldr      w8, [sp, #0x30c]
0x100305e78: mov      w9, #-0x62d4
0x100305e7c: cmp      w8, w9
0x100305e80: str      x24, [sp, #0xe8]
0x100305e84: b.eq     #0x100305e8c
0x100305e88: cbnz     w8, #0x10030669c
0x100305e8c: ldr      x27, [sp, #0x78]
0x100305e90: cbz      x24, #0x1003066f0
0x100305e94: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305e98: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305e9c: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305ea0: add      x2, x2, #0x928  ; cf@"Converting legacy UIK."
0x100305ea4: mov      w1, #0
0x100305ea8: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0x120c
0x100305eac: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100305eb0: ldr      x8, [x8, #0x2c0]  ; -> __mh_execute_header+0x1bf
0x100305eb4: ldr      x1, [x8]
0x100305eb8: add      x3, sp, #0x310
0x100305ebc: mov      x0, #0
0x100305ec0: mov      w2, #0x40000000
0x100305ec4: bl       #0x10034e42c  ; __merge_dict_cb.cold.1+0x26c  ; _perform_sydro_data_migration_tasks+0x1228
0x100305ec8: cbz      x0, #0x1003068dc
0x100305ecc: mov      x25, x0
0x100305ed0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100305ed4: ldr      x8, [x8, #0x2d8]  ; -> __mh_execute_header+0x1c2
0x100305ed8: ldr      x8, [x8]  ; -> _FKsdr5+0x995
0x100305edc: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x100305ee0: ldr      x9, [x9, #0x190]  ; -> __mh_execute_header+0x199
0x100305ee4: adrp     x10, #0x1003fb000  ; page 0x1003fb000
0x100305ee8: ldr      x10, [x10, #0x338]  ; -> __mh_execute_header+0x1ce
0x100305eec: ldr      x10, [x10]
0x100305ef0: str      x8, [sp, #0x3b8]
0x100305ef4: str      x10, [sp, #0x3c0]
0x100305ef8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100305efc: ldr      x8, [x8, #0x340]  ; -> __mh_execute_header+0x1cf
0x100305f00: ldr      x8, [x8]
0x100305f04: str      x9, [sp, #0x3d8]
0x100305f08: str      x8, [sp, #0x3e0]
0x100305f0c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100305f10: ldr      x8, [x8, #0x350]  ; -> c@"'5"
0x100305f14: ldr      x8, [x8]
0x100305f18: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x100305f1c: ldr      x9, [x9, #0x2a0]  ; -> __mh_execute_header+0x1bb
0x100305f20: ldr      x9, [x9]  ; -> __mh_execute_header+0x0
0x100305f24: str      x8, [sp, #0x3c8]
0x100305f28: str      x9, [sp, #0x3d0]
0x100305f2c: str      x24, [sp, #0x3e8]
0x100305f30: str      x0, [sp, #0x3f0]
0x100305f34: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100305f38: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x100305f3c: add      x2, sp, #0x3d8
0x100305f40: add      x3, sp, #0x3b8
0x100305f44: mov      w4, #4
0x100305f48: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _perform_sydro_data_migration_tasks+0x12ac
0x100305f4c: mov      x29, x29
0x100305f50: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x12b4
0x100305f54: mov      x26, x0
0x100305f58: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100305f5c: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x100305f60: bl       #0x1003501e0  ; objc_msgSend$data  ; _perform_sydro_data_migration_tasks+0x12c4
0x100305f64: add      x2, sp, #0x310
0x100305f68: mov      x1, x26
0x100305f6c: bl       #0x10034e60c  ; __merge_dict_cb.cold.1+0x44c  ; _perform_sydro_data_migration_tasks+0x12d0
0x100305f70: str      x26, [sp, #0x138]
0x100305f74: cbz      x0, #0x10030697c
0x100305f78: str      x23, [sp, #0x70]
0x100305f7c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305f80: add      x8, x8, #0x168  ; _UIK_KEYCHAIN_LABEL+0x0
0x100305f84: ldr      x21, [x8]  ; -> cf@"com.apple.mobileactivationd.uik.v2"
0x100305f88: str      x19, [sp, #0x208]
0x100305f8c: add      x4, sp, #0x208
0x100305f90: str      x0, [sp, #0x130]
0x100305f94: ldr      x27, [sp, #0x128]
0x100305f98: mov      x1, x27
0x100305f9c: mov      x2, x21
0x100305fa0: mov      x3, #0
0x100305fa4: bl       #0x1003144d0  ; _store_keychain_item+0x0  ; _perform_sydro_data_migration_tasks+0x1308
0x100305fa8: mov      x23, x0
0x100305fac: ldr      x0, [sp, #0x208]
0x100305fb0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1314
0x100305fb4: mov      x24, x0
0x100305fb8: mov      x0, x19
0x100305fbc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1320
0x100305fc0: tbz      w23, #0, #0x100306a60
0x100305fc4: str      x24, [sp, #0x200]
0x100305fc8: add      x2, sp, #0x200
0x100305fcc: mov      x0, x27
0x100305fd0: mov      x1, x22
0x100305fd4: bl       #0x100314f94  ; _delete_keychain_data+0x0  ; _perform_sydro_data_migration_tasks+0x1338
0x100305fd8: mov      x22, x0
0x100305fdc: ldr      x0, [sp, #0x200]
0x100305fe0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1344
0x100305fe4: mov      x19, x0
0x100305fe8: mov      x0, x24
0x100305fec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1350
0x100305ff0: tbz      w22, #0, #0x100306b54
0x100305ff4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305ff8: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305ffc: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100306000: add      x2, x2, #0x9a8  ; cf@"Successfully converted legacy UIK."
0x100306004: mov      w1, #0
0x100306008: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0x136c
0x10030600c: ldr      x0, [sp, #0x130]
0x100306010: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x1374
0x100306014: ldp      x23, x27, [sp, #0x70]
0x100306018: ldr      x24, [sp, #0xe8]
0x10030601c: b        #0x100306704
0x100306020: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306024: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306028: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10030602c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306030: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306034: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306038: add      x5, x5, #0x808  ; cf@"Failed to delete DCRT."
0x10030603c: mov      w1, #0x48d
0x100306040: mov      x3, #-1
0x100306044: mov      x4, x25
0x100306048: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x13ac
0x10030604c: mov      x29, x29
0x100306050: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x13b4
0x100306054: mov      x19, x0
0x100306058: mov      x0, x25
0x10030605c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x13c0
0x100306060: str      xzr, [sp, #0xe8]
0x100306064: str      xzr, [sp, #0x138]
0x100306068: str      xzr, [sp, #0xa8]
0x10030606c: stp      xzr, xzr, [sp, #0x98]
0x100306070: stp      xzr, xzr, [sp, #0xb8]
0x100306074: str      xzr, [sp, #0x130]
0x100306078: str      xzr, [sp, #0x88]
0x10030607c: str      xzr, [sp, #0xc8]
0x100306080: mov      x23, #0
0x100306084: str      xzr, [sp, #0x190]
0x100306088: str      xzr, [sp, #0xb0]
0x10030608c: str      xzr, [sp, #0x178]
0x100306090: mov      x25, x19
0x100306094: b        #0x100305088
0x100306098: ldr      x0, [sp, #0x188]
0x10030609c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1400
0x1003060a0: str      xzr, [sp, #0x1d0]
0x1003060a4: add      x2, sp, #0x1d0
0x1003060a8: mov      w0, #3
0x1003060ac: mov      w1, #0
0x1003060b0: bl       #0x10031125c  ; _copyRootCertificate+0x0  ; _perform_sydro_data_migration_tasks+0x1414
0x1003060b4: mov      x29, x29
0x1003060b8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x141c
0x1003060bc: mov      x20, x0
0x1003060c0: ldr      x0, [sp, #0x1d0]
0x1003060c4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1428
0x1003060c8: mov      x19, x0
0x1003060cc: cbz      x20, #0x100306930
0x1003060d0: str      x19, [sp, #0x1c8]
0x1003060d4: add      x1, sp, #0x1c8
0x1003060d8: mov      x0, x20
0x1003060dc: bl       #0x1002eb318  ; _lockcrypto_cert_from_pem_data+0x0  ; _perform_sydro_data_migration_tasks+0x1440
0x1003060e0: mov      x21, x0
0x1003060e4: ldr      x0, [sp, #0x1c8]
0x1003060e8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x144c
0x1003060ec: str      x0, [sp, #0x188]
0x1003060f0: mov      x0, x19
0x1003060f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1458
0x1003060f8: ldr      x27, [sp, #0x78]
0x1003060fc: str      x20, [sp, #0x98]
0x100306100: cbz      x21, #0x100306a18
0x100306104: str      x22, [sp, #0x50]
0x100306108: str      x21, [sp, #0xe0]
0x10030610c: ldr      x0, [x28, #0x220]
0x100306110: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0x1474
0x100306114: mov      x29, x29
0x100306118: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x147c
0x10030611c: mov      x19, x0
0x100306120: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100306124: add      x2, x2, #0xa08  ; cf@"/private/var/hardware/factory/mfi"
0x100306128: bl       #0x100350680  ; objc_msgSend$fileExistsAtPath:  ; _perform_sydro_data_migration_tasks+0x148c
0x10030612c: mov      x20, x0
0x100306130: mov      x0, x19
0x100306134: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1498
0x100306138: cbz      w20, #0x100306ad0
0x10030613c: stp      xzr, x23, [sp, #0x68]
0x100306140: mov      x20, #0
0x100306144: mov      x26, #0
0x100306148: stp      xzr, xzr, [sp, #0x58]
0x10030614c: str      xzr, [sp, #0x80]
0x100306150: stp      xzr, xzr, [sp, #0x168]
0x100306154: mov      x28, #0
0x100306158: mov      x22, #0
0x10030615c: mov      x23, #0
0x100306160: mov      w24, #1
0x100306164: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306168: add      x8, x8, #0x150  ; _COREACCESSORIES_MFI_KEYCHAIN_GROUP+0x0
0x10030616c: ldr      x8, [x8]  ; -> cf@"com.apple.mfiaccessory"
0x100306170: str      x8, [sp, #0x90]
0x100306174: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306178: add      x8, x8, #0x158  ; _COREACCESORRIES_MFI_KEYCHAIN_LABEL+0x0
0x10030617c: ldr      x8, [x8]  ; -> cf@"mfi-baa"
0x100306180: str      x8, [sp, #0x48]
0x100306184: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100306188: ldr      x8, [x8, #0x2c0]  ; -> __mh_execute_header+0x1bf
0x10030618c: ldr      x8, [x8]
0x100306190: str      x8, [sp, #0x38]
0x100306194: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100306198: ldr      x8, [x8, #0x2d8]  ; -> __mh_execute_header+0x1c2
0x10030619c: ldr      x8, [x8]  ; -> _FKsdr5+0x995
0x1003061a0: str      x8, [sp, #0x30]
0x1003061a4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003061a8: ldr      x8, [x8, #0x338]  ; -> __mh_execute_header+0x1ce
0x1003061ac: ldr      x8, [x8]
0x1003061b0: str      x8, [sp, #0x28]
0x1003061b4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003061b8: ldr      x8, [x8, #0x340]  ; -> __mh_execute_header+0x1cf
0x1003061bc: ldr      x8, [x8]
0x1003061c0: str      x8, [sp, #0x20]
0x1003061c4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003061c8: ldr      x8, [x8, #0x350]  ; -> c@"'5"
0x1003061cc: ldr      x8, [x8]
0x1003061d0: str      x8, [sp, #0x18]
0x1003061d4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003061d8: ldr      x8, [x8, #0x2a0]  ; -> __mh_execute_header+0x1bb
0x1003061dc: ldr      x8, [x8]  ; -> __mh_execute_header+0x0
0x1003061e0: str      x8, [sp, #0x10]
0x1003061e4: mov      x27, x24
0x1003061e8: ldr      x25, [sp, #0x88]
0x1003061ec: ldp      x8, x24, [sp, #0x168]
0x1003061f0: mov      x19, x22
0x1003061f4: str      x8, [sp, #0x180]
0x1003061f8: mov      x22, x20
0x1003061fc: ldr      x0, [sp, #0x90]
0x100306200: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1564
0x100306204: str      x0, [sp, #0x170]
0x100306208: mov      x0, x24
0x10030620c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1570
0x100306210: adrp     x20, #0x1003fb000  ; page 0x1003fb000
0x100306214: ldr      x0, [x20, #0x258]  ; -> c@"TEXT"
0x100306218: ldr      x8, [sp, #0x48]
0x10030621c: stp      x8, x27, [sp]
0x100306220: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100306224: add      x2, x2, #0xa28  ; cf@"%@%u"
0x100306228: bl       #0x100352420  ; objc_msgSend$stringWithFormat:  ; _perform_sydro_data_migration_tasks+0x158c
0x10030622c: mov      x29, x29
0x100306230: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1594
0x100306234: mov      x8, x0
0x100306238: mov      x0, x23
0x10030623c: mov      x23, x8
0x100306240: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x15a4
0x100306244: ldr      x0, [x20, #0x258]  ; -> c@"TEXT"
0x100306248: str      x23, [sp]
0x10030624c: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100306250: add      x2, x2, #0xa48  ; cf@"%@-rk-scrt"
0x100306254: bl       #0x100352420  ; objc_msgSend$stringWithFormat:  ; _perform_sydro_data_migration_tasks+0x15b8
0x100306258: mov      x29, x29
0x10030625c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x15c0
0x100306260: str      x0, [sp, #0x108]
0x100306264: mov      x0, x19
0x100306268: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x15cc
0x10030626c: ldr      x0, [x20, #0x258]  ; -> c@"TEXT"
0x100306270: str      x23, [sp]
0x100306274: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100306278: add      x2, x2, #0xa68  ; cf@"%@-combined-scrt"
0x10030627c: bl       #0x100352420  ; objc_msgSend$stringWithFormat:  ; _perform_sydro_data_migration_tasks+0x15e0
0x100306280: mov      x29, x29
0x100306284: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x15e8
0x100306288: str      x0, [sp, #0x160]
0x10030628c: mov      x0, x28
0x100306290: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x15f4
0x100306294: ldr      x0, [x20, #0x258]  ; -> c@"TEXT"
0x100306298: str      x27, [sp]
0x10030629c: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1003062a0: add      x2, x2, #0xa88  ; cf@"/private/var/hardware/factory/mfi/mfi%u-cert.der"
0x1003062a4: bl       #0x100352420  ; objc_msgSend$stringWithFormat:  ; _perform_sydro_data_migration_tasks+0x1608
0x1003062a8: mov      x29, x29
0x1003062ac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1610
0x1003062b0: mov      x19, x0
0x1003062b4: mov      x0, x26
0x1003062b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x161c
0x1003062bc: ldr      x0, [x20, #0x258]  ; -> c@"TEXT"
0x1003062c0: str      x27, [sp]
0x1003062c4: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1003062c8: add      x2, x2, #0xaa8  ; cf@"/private/var/hardware/factory/mfi/mfi%u-key.der"
0x1003062cc: bl       #0x100352420  ; objc_msgSend$stringWithFormat:  ; _perform_sydro_data_migration_tasks+0x1630
0x1003062d0: mov      x29, x29
0x1003062d4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1638
0x1003062d8: mov      x21, x0
0x1003062dc: mov      x0, x22
0x1003062e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1644
0x1003062e4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003062e8: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x1003062ec: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _perform_sydro_data_migration_tasks+0x1650
0x1003062f0: str      x19, [sp, #0x118]
0x1003062f4: mov      x2, x19
0x1003062f8: bl       #0x100350b00  ; objc_msgSend$initWithContentsOfFile:  ; _perform_sydro_data_migration_tasks+0x165c
0x1003062fc: mov      x22, x0
0x100306300: ldr      x0, [sp, #0x180]
0x100306304: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1668
0x100306308: str      x22, [sp, #0x168]
0x10030630c: cbz      x22, #0x100306ce0
0x100306310: ldr      x26, [sp, #0x188]
0x100306314: str      x26, [sp, #0x1c0]
0x100306318: add      x1, sp, #0x1c0
0x10030631c: mov      x0, x22
0x100306320: bl       #0x100003ba0  ; _parseDERCertificatesFromChain+0x0  ; _perform_sydro_data_migration_tasks+0x1684
0x100306324: mov      x29, x29
0x100306328: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x168c
0x10030632c: mov      x19, x0
0x100306330: ldr      x0, [sp, #0x1c0]
0x100306334: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1698
0x100306338: mov      x20, x0
0x10030633c: mov      x0, x26
0x100306340: mov      x26, x19
0x100306344: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x16a8
0x100306348: ldr      x0, [sp, #0x58]
0x10030634c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x16b0
0x100306350: cbz      x19, #0x100306d48
0x100306354: mov      x0, x26
0x100306358: mov      x2, #0
0x10030635c: bl       #0x100351540  ; objc_msgSend$objectAtIndexedSubscript:  ; _perform_sydro_data_migration_tasks+0x16c0
0x100306360: mov      x29, x29
0x100306364: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x16c8
0x100306368: mov      x19, x0
0x10030636c: mov      x0, #0
0x100306370: mov      x1, x19
0x100306374: bl       #0x10034e4bc  ; __merge_dict_cb.cold.1+0x2fc  ; _perform_sydro_data_migration_tasks+0x16d8
0x100306378: mov      x24, x0
0x10030637c: mov      x0, x19
0x100306380: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x16e4
0x100306384: adrp     x28, #0x1003fb000  ; page 0x1003fb000
0x100306388: str      x24, [sp, #0x180]
0x10030638c: cbz      x24, #0x100306da4
0x100306390: mov      x0, x26
0x100306394: mov      w2, #1
0x100306398: bl       #0x100351540  ; objc_msgSend$objectAtIndexedSubscript:  ; _perform_sydro_data_migration_tasks+0x16fc
0x10030639c: mov      x29, x29
0x1003063a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1704
0x1003063a4: mov      x19, x0
0x1003063a8: mov      x0, #0
0x1003063ac: mov      x1, x19
0x1003063b0: bl       #0x10034e4bc  ; __merge_dict_cb.cold.1+0x2fc  ; _perform_sydro_data_migration_tasks+0x1714
0x1003063b4: mov      x24, x0
0x1003063b8: mov      x0, x19
0x1003063bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1720
0x1003063c0: cbz      x24, #0x100306de8
0x1003063c4: str      x20, [sp, #0x1b8]
0x1003063c8: add      x6, sp, #0x1b8
0x1003063cc: ldr      x0, [sp, #0x180]
0x1003063d0: str      x24, [sp, #0x100]
0x1003063d4: mov      x1, x24
0x1003063d8: ldr      x2, [sp, #0xe0]
0x1003063dc: mov      w3, #0
0x1003063e0: mov      w4, #0
0x1003063e4: mov      x5, #0
0x1003063e8: bl       #0x1002ee660  ; _evaluateAccessoryTrustWithCerts+0x0  ; _perform_sydro_data_migration_tasks+0x174c
0x1003063ec: mov      x19, x0
0x1003063f0: ldr      x0, [sp, #0x1b8]
0x1003063f4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1758
0x1003063f8: str      x0, [sp, #0x188]
0x1003063fc: mov      x0, x20
0x100306400: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1764
0x100306404: tbz      w19, #0, #0x100306e38
0x100306408: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10030640c: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x100306410: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _perform_sydro_data_migration_tasks+0x1774
0x100306414: mov      x2, x21
0x100306418: bl       #0x100350b00  ; objc_msgSend$initWithContentsOfFile:  ; _perform_sydro_data_migration_tasks+0x177c
0x10030641c: mov      x19, x0
0x100306420: ldr      x0, [sp, #0x60]
0x100306424: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1788
0x100306428: cbz      x19, #0x100306e90
0x10030642c: cbz      x25, #0x100306438
0x100306430: mov      x0, x25
0x100306434: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x1798
0x100306438: add      x3, sp, #0x310
0x10030643c: mov      x0, #0
0x100306440: ldr      x1, [sp, #0x38]
0x100306444: mov      w2, #0x40000000
0x100306448: bl       #0x10034e42c  ; __merge_dict_cb.cold.1+0x26c  ; _perform_sydro_data_migration_tasks+0x17ac
0x10030644c: mov      x25, x0
0x100306450: cbz      x0, #0x100306ec4
0x100306454: ldp      x8, x9, [sp, #0x28]
0x100306458: str      x9, [sp, #0x368]
0x10030645c: str      x8, [sp, #0x370]
0x100306460: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100306464: ldr      x8, [x8, #0x190]  ; -> __mh_execute_header+0x199
0x100306468: str      x8, [sp, #0x388]
0x10030646c: ldp      x8, x9, [sp, #0x18]
0x100306470: str      x9, [sp, #0x390]
0x100306474: str      x8, [sp, #0x378]
0x100306478: ldr      x8, [sp, #0x10]
0x10030647c: str      x8, [sp, #0x380]
0x100306480: str      x19, [sp, #0x398]
0x100306484: str      x25, [sp, #0x3a0]
0x100306488: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10030648c: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x100306490: add      x2, sp, #0x388
0x100306494: add      x3, sp, #0x368
0x100306498: mov      w4, #4
0x10030649c: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _perform_sydro_data_migration_tasks+0x1800
0x1003064a0: mov      x29, x29
0x1003064a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1808
0x1003064a8: mov      x20, x0
0x1003064ac: ldr      x0, [sp, #0x138]
0x1003064b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1814
0x1003064b4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003064b8: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x1003064bc: bl       #0x1003501e0  ; objc_msgSend$data  ; _perform_sydro_data_migration_tasks+0x1820
0x1003064c0: add      x2, sp, #0x310
0x1003064c4: str      x20, [sp, #0x88]
0x1003064c8: mov      x1, x20
0x1003064cc: bl       #0x10034e60c  ; __merge_dict_cb.cold.1+0x44c  ; _perform_sydro_data_migration_tasks+0x1830
0x1003064d0: cbz      x0, #0x100306f0c
0x1003064d4: str      x0, [sp, #0x110]
0x1003064d8: bl       #0x10034e59c  ; __merge_dict_cb.cold.1+0x3dc  ; _perform_sydro_data_migration_tasks+0x183c
0x1003064dc: cbz      x0, #0x100306f50
0x1003064e0: add      x1, sp, #0x310
0x1003064e4: str      x0, [sp, #0xf8]
0x1003064e8: bl       #0x10034e58c  ; __merge_dict_cb.cold.1+0x3cc  ; _perform_sydro_data_migration_tasks+0x184c
0x1003064ec: mov      x24, x0
0x1003064f0: ldr      x0, [sp, #0x68]
0x1003064f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1858
0x1003064f8: cbz      x24, #0x100306fa8
0x1003064fc: str      x27, [sp, #0x138]
0x100306500: ldr      x0, [sp, #0x180]
0x100306504: bl       #0x10034e48c  ; __merge_dict_cb.cold.1+0x2cc  ; _perform_sydro_data_migration_tasks+0x1868
0x100306508: cbz      x0, #0x100306fd8
0x10030650c: add      x1, sp, #0x310
0x100306510: str      x0, [sp, #0xf0]
0x100306514: bl       #0x10034e58c  ; __merge_dict_cb.cold.1+0x3cc  ; _perform_sydro_data_migration_tasks+0x1878
0x100306518: mov      x27, x0
0x10030651c: ldr      x0, [sp, #0x80]
0x100306520: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1884
0x100306524: cbz      x27, #0x100307020
0x100306528: str      x19, [sp, #0x158]
0x10030652c: stp      x27, x26, [sp, #0x120]
0x100306530: mov      x20, x21
0x100306534: mov      x0, x24
0x100306538: mov      x2, x27
0x10030653c: bl       #0x100350e60  ; objc_msgSend$isEqualToData:  ; _perform_sydro_data_migration_tasks+0x18a0
0x100306540: tbz      w0, #0, #0x100307070
0x100306544: str      x24, [sp, #0x40]
0x100306548: ldr      x26, [sp, #0x188]
0x10030654c: str      x26, [sp, #0x1b0]
0x100306550: add      x3, sp, #0x1b0
0x100306554: mov      x0, x22
0x100306558: ldr      x22, [sp, #0x170]
0x10030655c: mov      x1, x22
0x100306560: ldr      x2, [sp, #0x160]
0x100306564: bl       #0x10031517c  ; _store_keychain_data+0x0  ; _perform_sydro_data_migration_tasks+0x18c8
0x100306568: mov      x21, x0
0x10030656c: ldr      x0, [sp, #0x1b0]
0x100306570: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x18d4
0x100306574: mov      x19, x0
0x100306578: mov      x0, x26
0x10030657c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x18e0
0x100306580: tbz      w21, #0, #0x1003070bc
0x100306584: str      x19, [sp, #0x1a8]
0x100306588: add      x4, sp, #0x1a8
0x10030658c: ldr      x24, [sp, #0x110]
0x100306590: mov      x0, x24
0x100306594: mov      x1, x22
0x100306598: ldr      x22, [sp, #0x108]
0x10030659c: mov      x2, x22
0x1003065a0: mov      x3, #0
0x1003065a4: bl       #0x1003144d0  ; _store_keychain_item+0x0  ; _perform_sydro_data_migration_tasks+0x1908
0x1003065a8: mov      x21, x0
0x1003065ac: ldr      x0, [sp, #0x1a8]
0x1003065b0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1914
0x1003065b4: str      x0, [sp, #0x188]
0x1003065b8: mov      x0, x19
0x1003065bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1920
0x1003065c0: ldr      x26, [sp, #0x118]
0x1003065c4: tbz      w21, #0, #0x100307100
0x1003065c8: ldr      x0, [x28, #0x220]  ; -> c@"list"
0x1003065cc: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0x1930
0x1003065d0: mov      x29, x29
0x1003065d4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1938
0x1003065d8: mov      x19, x0
0x1003065dc: mov      x2, x26
0x1003065e0: mov      x3, #0
0x1003065e4: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _perform_sydro_data_migration_tasks+0x1948
0x1003065e8: mov      x0, x19
0x1003065ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1950
0x1003065f0: ldr      x0, [x28, #0x220]  ; -> c@"list"
0x1003065f4: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0x1958
0x1003065f8: mov      x29, x29
0x1003065fc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1960
0x100306600: mov      x19, x0
0x100306604: mov      x2, x20
0x100306608: mov      x3, #0
0x10030660c: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _perform_sydro_data_migration_tasks+0x1970
0x100306610: mov      x0, x19
0x100306614: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1978
0x100306618: ldr      x0, [sp, #0x180]
0x10030661c: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x1980
0x100306620: ldr      x0, [sp, #0x100]
0x100306624: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x1988
0x100306628: mov      x0, x24
0x10030662c: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x1990
0x100306630: ldr      x0, [sp, #0xf8]
0x100306634: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x1998
0x100306638: ldr      x0, [sp, #0xf0]
0x10030663c: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _perform_sydro_data_migration_tasks+0x19a0
0x100306640: ldr      x27, [sp, #0x138]
0x100306644: add      w27, w27, #1
0x100306648: ldp      x8, x9, [sp, #0x120]
0x10030664c: str      x8, [sp, #0x80]
0x100306650: ldr      x24, [sp, #0x40]
0x100306654: str      x24, [sp, #0x68]
0x100306658: ldp      x19, x28, [sp, #0x158]
0x10030665c: stp      x9, x19, [sp, #0x58]
0x100306660: ldr      x8, [sp, #0x88]
0x100306664: str      x8, [sp, #0x138]
0x100306668: cmp      w27, #5
0x10030666c: b.ne     #0x1003061ec
0x100306670: str      x23, [sp, #0x90]
0x100306674: str      xzr, [sp, #0x180]
0x100306678: stp      xzr, xzr, [sp, #0xf8]
0x10030667c: str      xzr, [sp, #0x110]
0x100306680: str      xzr, [sp, #0xf0]
0x100306684: str      x8, [sp, #0x138]
0x100306688: ldr      x23, [sp, #0x70]
0x10030668c: adrp     x28, #0x1003fb000  ; page 0x1003fb000
0x100306690: ldr      x22, [sp, #0x188]
0x100306694: mov      x21, x20
0x100306698: b        #0x100307168
0x10030669c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003066a0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003066a4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003066a8: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1003066ac: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x1003066b0: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1003066b4: add      x5, x5, #0x908  ; cf@"Failed to copy UIK from keychain."
0x1003066b8: mov      w1, #0x4cc
0x1003066bc: mov      x3, #-1
0x1003066c0: mov      x4, x19
0x1003066c4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1a28
0x1003066c8: mov      x29, x29
0x1003066cc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1a30
0x1003066d0: mov      x25, x0
0x1003066d4: mov      x0, x19
0x1003066d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1a3c
0x1003066dc: stp      xzr, xzr, [sp, #0x130]
0x1003066e0: stp      xzr, xzr, [sp, #0xa0]
0x1003066e4: str      xzr, [sp, #0x98]
0x1003066e8: str      xzr, [sp, #0x88]
0x1003066ec: b        #0x100306974
0x1003066f0: mov      x25, #0
0x1003066f4: str      xzr, [sp, #0x138]
0x1003066f8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003066fc: add      x8, x8, #0x168  ; _UIK_KEYCHAIN_LABEL+0x0
0x100306700: ldr      x21, [x8]  ; -> cf@"com.apple.mobileactivationd.uik.v2"
0x100306704: str      x19, [sp, #0x1f8]
0x100306708: add      x3, sp, #0x30c
0x10030670c: add      x4, sp, #0x1f8
0x100306710: ldr      x0, [sp, #0x128]
0x100306714: mov      x1, x21
0x100306718: mov      x2, #0
0x10030671c: bl       #0x100313e54  ; _copy_keychain_item+0x0  ; _perform_sydro_data_migration_tasks+0x1a80
0x100306720: str      x0, [sp, #0x130]
0x100306724: ldr      x0, [sp, #0x1f8]
0x100306728: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1a8c
0x10030672c: str      x0, [sp, #0x188]
0x100306730: mov      x0, x19
0x100306734: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1a98
0x100306738: ldr      w8, [sp, #0x30c]
0x10030673c: mov      w9, #-0x62d4
0x100306740: cmp      w8, w9
0x100306744: str      x25, [sp, #0x88]
0x100306748: b.eq     #0x100306750
0x10030674c: cbnz     w8, #0x1003069d0
0x100306750: ldr      x0, [sp, #0x130]
0x100306754: cbz      x0, #0x100306aa4
0x100306758: ldr      x26, [sp, #0x188]
0x10030675c: str      x26, [sp, #0x1f0]
0x100306760: add      x2, sp, #0x1f0
0x100306764: mov      x1, #0
0x100306768: bl       #0x100322bd8  ; _security_create_external_representation+0x0  ; _perform_sydro_data_migration_tasks+0x1acc
0x10030676c: mov      x29, x29
0x100306770: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1ad4
0x100306774: mov      x19, x0
0x100306778: ldr      x0, [sp, #0x1f0]
0x10030677c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1ae0
0x100306780: mov      x22, x0
0x100306784: mov      x0, x26
0x100306788: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1aec
0x10030678c: mov      x0, x24
0x100306790: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1af4
0x100306794: cbz      x19, #0x100306b04
0x100306798: bl       #0x100311abc  ; _copy_uik_path+0x0  ; _perform_sydro_data_migration_tasks+0x1afc
0x10030679c: mov      x29, x29
0x1003067a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1b04
0x1003067a4: cbz      x0, #0x100306ba8
0x1003067a8: mov      x26, x0
0x1003067ac: str      x23, [sp, #0x70]
0x1003067b0: ldr      x0, [x28, #0x220]  ; -> c@"list"
0x1003067b4: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0x1b18
0x1003067b8: mov      x29, x29
0x1003067bc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1b20
0x1003067c0: mov      x23, x0
0x1003067c4: ldr      x8, [sp, #0x158]
0x1003067c8: str      x8, [sp, #0x3a8]
0x1003067cc: adrp     x8, #0x1003f9000  ; page 0x1003f9000
0x1003067d0: add      x8, x8, #0xe08  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x180
0x1003067d4: str      x8, [sp, #0x3b0]
0x1003067d8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003067dc: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1003067e0: add      x2, sp, #0x3b0
0x1003067e4: add      x3, sp, #0x3a8
0x1003067e8: mov      w4, #1
0x1003067ec: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _perform_sydro_data_migration_tasks+0x1b50
0x1003067f0: mov      x29, x29
0x1003067f4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1b58
0x1003067f8: mov      x28, x0
0x1003067fc: str      x22, [sp, #0x1e8]
0x100306800: add      x5, sp, #0x1e8
0x100306804: mov      x0, x23
0x100306808: mov      x2, x26
0x10030680c: mov      w3, #1
0x100306810: mov      x4, x28
0x100306814: bl       #0x100350080  ; objc_msgSend$createDirectoryAtPath:withIntermediateDirectories:attributes:error:  ; _perform_sydro_data_migration_tasks+0x1b78
0x100306818: mov      x27, x0
0x10030681c: ldr      x0, [sp, #0x1e8]
0x100306820: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1b84
0x100306824: mov      x24, x0
0x100306828: mov      x0, x22
0x10030682c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1b90
0x100306830: mov      x0, x28
0x100306834: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1b98
0x100306838: mov      x0, x23
0x10030683c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1ba0
0x100306840: tbz      w27, #0, #0x100306bf8
0x100306844: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x100306848: add      x8, x8, #0xee8  ; _UIK_FILENAME+0x0
0x10030684c: ldr      x2, [x8]  ; -> cf@"uik.pem"
0x100306850: mov      x0, x26
0x100306854: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _perform_sydro_data_migration_tasks+0x1bb8
0x100306858: mov      x29, x29
0x10030685c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1bc0
0x100306860: mov      x22, x0
0x100306864: mov      x0, x26
0x100306868: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1bcc
0x10030686c: str      x24, [sp, #0x1e0]
0x100306870: add      x2, sp, #0x1e0
0x100306874: mov      x0, x22
0x100306878: mov      x1, x19
0x10030687c: bl       #0x10033a3d4  ; _store_data+0x0  ; _perform_sydro_data_migration_tasks+0x1be0
0x100306880: mov      x23, x0
0x100306884: ldr      x0, [sp, #0x1e0]
0x100306888: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1bec
0x10030688c: mov      x27, x0
0x100306890: mov      x0, x24
0x100306894: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1bf8
0x100306898: tbz      w23, #0, #0x100306c4c
0x10030689c: str      x27, [sp, #0x1d8]
0x1003068a0: add      x2, sp, #0x1d8
0x1003068a4: ldr      x0, [sp, #0x128]
0x1003068a8: mov      x1, x21
0x1003068ac: bl       #0x1003142e8  ; _delete_keychain_item+0x0  ; _perform_sydro_data_migration_tasks+0x1c10
0x1003068b0: mov      x21, x0
0x1003068b4: ldr      x0, [sp, #0x1d8]
0x1003068b8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x1c1c
0x1003068bc: str      x0, [sp, #0x188]
0x1003068c0: mov      x0, x27
0x1003068c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1c28
0x1003068c8: tbz      w21, #0, #0x100306c8c
0x1003068cc: str      x19, [sp, #0xe8]
0x1003068d0: ldr      x23, [sp, #0x70]
0x1003068d4: adrp     x28, #0x1003fb000  ; page 0x1003fb000
0x1003068d8: b        #0x100306aa8
0x1003068dc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003068e0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003068e4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003068e8: ldr      x4, [sp, #0x310]
0x1003068ec: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1003068f0: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x1003068f4: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1003068f8: add      x5, x5, #0xca8  ; cf@"Failed to create access control."
0x1003068fc: mov      w1, #0x4d5
0x100306900: mov      x3, #-1
0x100306904: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1c68
0x100306908: mov      x29, x29
0x10030690c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1c70
0x100306910: mov      x25, x0
0x100306914: mov      x0, x19
0x100306918: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1c7c
0x10030691c: stp      xzr, xzr, [sp, #0x130]
0x100306920: stp      xzr, xzr, [sp, #0xa0]
0x100306924: str      xzr, [sp, #0x98]
0x100306928: str      xzr, [sp, #0x88]
0x10030692c: b        #0x100305088
0x100306930: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306934: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306938: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10030693c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306940: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306944: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100306948: add      x5, x5, #0x9a8  ; cf@"Failed to load BAA root CA certificate."
0x10030694c: mov      w1, #0x527
0x100306950: mov      x3, #-1
0x100306954: mov      x4, x19
0x100306958: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1cbc
0x10030695c: mov      x29, x29
0x100306960: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1cc4
0x100306964: mov      x25, x0
0x100306968: mov      x0, x19
0x10030696c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1cd0
0x100306970: str      xzr, [sp, #0x98]
0x100306974: ldr      x27, [sp, #0x78]
0x100306978: b        #0x100305088
0x10030697c: str      x25, [sp, #0x88]
0x100306980: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306984: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306988: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10030698c: ldr      x4, [sp, #0x310]
0x100306990: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306994: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306998: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x10030699c: add      x5, x5, #0x948  ; cf@"Failed to convert legacy UIK."
0x1003069a0: mov      w1, #0x4e0
0x1003069a4: mov      x3, #-1
0x1003069a8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1d0c
0x1003069ac: mov      x29, x29
0x1003069b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1d14
0x1003069b4: mov      x25, x0
0x1003069b8: mov      x0, x19
0x1003069bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1d20
0x1003069c0: stp      xzr, xzr, [sp, #0xa0]
0x1003069c4: str      xzr, [sp, #0x98]
0x1003069c8: str      xzr, [sp, #0x130]
0x1003069cc: b        #0x100305088
0x1003069d0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003069d4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003069d8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003069dc: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1003069e0: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x1003069e4: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1003069e8: add      x5, x5, #0x908  ; cf@"Failed to copy UIK from keychain."
0x1003069ec: mov      w1, #0x4f6
0x1003069f0: mov      x3, #-1
0x1003069f4: ldr      x26, [sp, #0x188]
0x1003069f8: mov      x4, x26
0x1003069fc: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1d60
0x100306a00: mov      x29, x29
0x100306a04: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1d68
0x100306a08: mov      x25, x0
0x100306a0c: mov      x0, x26
0x100306a10: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1d74
0x100306a14: b        #0x100306b48
0x100306a18: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306a1c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306a20: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306a24: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306a28: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306a2c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100306a30: add      x5, x5, #0x8e8  ; cf@"Failed to create certificate from pem data."
0x100306a34: mov      w1, #0x52d
0x100306a38: mov      x3, #-1
0x100306a3c: ldr      x20, [sp, #0x188]
0x100306a40: mov      x4, x20
0x100306a44: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1da8
0x100306a48: mov      x29, x29
0x100306a4c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1db0
0x100306a50: mov      x25, x0
0x100306a54: mov      x0, x20
0x100306a58: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1dbc
0x100306a5c: b        #0x100305088
0x100306a60: str      x25, [sp, #0x88]
0x100306a64: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306a68: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306a6c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306a70: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306a74: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306a78: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306a7c: add      x5, x5, #0x968  ; cf@"Failed to store UIK."
0x100306a80: mov      w1, #0x4e5
0x100306a84: mov      x3, #-1
0x100306a88: mov      x4, x24
0x100306a8c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1df0
0x100306a90: mov      x29, x29
0x100306a94: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1df8
0x100306a98: mov      x25, x0
0x100306a9c: mov      x0, x24
0x100306aa0: b        #0x100306b94
0x100306aa4: mov      x22, #0
0x100306aa8: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x100306aac: ldr      x3, [x3, #0x198]  ; -> __mh_execute_header+0x19a
0x100306ab0: ldr      x19, [sp, #0x148]
0x100306ab4: mov      x0, x19
0x100306ab8: mov      x1, #0
0x100306abc: mov      x2, x20
0x100306ac0: mov      w4, #1
0x100306ac4: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _perform_sydro_data_migration_tasks+0x1e28
0x100306ac8: str      x22, [sp, #0xa8]
0x100306acc: b        #0x100305d9c
0x100306ad0: str      xzr, [sp, #0x90]
0x100306ad4: stp      xzr, xzr, [sp, #0x168]
0x100306ad8: stp      xzr, xzr, [sp, #0x100]
0x100306adc: stp      xzr, xzr, [sp, #0x158]
0x100306ae0: mov      x24, #0
0x100306ae4: stp      xzr, xzr, [sp, #0x120]
0x100306ae8: stp      xzr, xzr, [sp, #0x110]
0x100306aec: mov      x21, #0
0x100306af0: str      xzr, [sp, #0x180]
0x100306af4: stp      xzr, xzr, [sp, #0xf0]
0x100306af8: ldr      x19, [sp, #0x148]
0x100306afc: ldr      x25, [sp, #0x88]
0x100306b00: b        #0x1003071c0
0x100306b04: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306b08: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306b0c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306b10: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306b14: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306b18: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306b1c: add      x5, x5, #0x9c8  ; cf@"Failed to encode UIK as data."
0x100306b20: mov      w1, #0x4fd
0x100306b24: mov      x3, #-1
0x100306b28: mov      x4, x22
0x100306b2c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1e90
0x100306b30: mov      x29, x29
0x100306b34: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1e98
0x100306b38: mov      x25, x0
0x100306b3c: mov      x0, x22
0x100306b40: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1ea4
0x100306b44: str      xzr, [sp, #0xe8]
0x100306b48: stp      xzr, xzr, [sp, #0xa0]
0x100306b4c: str      xzr, [sp, #0x98]
0x100306b50: b        #0x100305088
0x100306b54: str      x25, [sp, #0x88]
0x100306b58: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306b5c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306b60: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306b64: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306b68: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306b6c: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306b70: add      x5, x5, #0x988  ; cf@"Failed to delete UIK from keychain."
0x100306b74: mov      w1, #0x4ea
0x100306b78: mov      x3, #-1
0x100306b7c: mov      x4, x19
0x100306b80: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1ee4
0x100306b84: mov      x29, x29
0x100306b88: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1eec
0x100306b8c: mov      x25, x0
0x100306b90: mov      x0, x19
0x100306b94: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1ef8
0x100306b98: stp      xzr, xzr, [sp, #0xa0]
0x100306b9c: str      xzr, [sp, #0x98]
0x100306ba0: ldp      x23, x27, [sp, #0x70]
0x100306ba4: b        #0x100305088
0x100306ba8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306bac: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306bb0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306bb4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306bb8: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306bbc: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306bc0: add      x5, x5, #0x9e8  ; cf@"Failed to retrieve UIK path."
0x100306bc4: mov      w1, #0x503
0x100306bc8: mov      x3, #-1
0x100306bcc: mov      x4, #0
0x100306bd0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1f34
0x100306bd4: mov      x29, x29
0x100306bd8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1f3c
0x100306bdc: mov      x25, x0
0x100306be0: mov      x0, x22
0x100306be4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1f48
0x100306be8: stp      xzr, xzr, [sp, #0xa0]
0x100306bec: str      xzr, [sp, #0x98]
0x100306bf0: str      x19, [sp, #0xe8]
0x100306bf4: b        #0x100305088
0x100306bf8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306bfc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306c00: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306c04: str      x26, [sp, #0xa8]
0x100306c08: str      x26, [sp]
0x100306c0c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306c10: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306c14: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100306c18: add      x5, x5, #0xa48  ; cf@"Failed to create %@."
0x100306c1c: mov      w1, #0x508
0x100306c20: mov      x3, #-1
0x100306c24: mov      x4, x24
0x100306c28: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1f8c
0x100306c2c: mov      x29, x29
0x100306c30: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1f94
0x100306c34: mov      x25, x0
0x100306c38: mov      x0, x24
0x100306c3c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1fa0
0x100306c40: stp      xzr, xzr, [sp, #0x98]
0x100306c44: str      x19, [sp, #0xe8]
0x100306c48: b        #0x100306ba0
0x100306c4c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306c50: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306c54: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306c58: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306c5c: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306c60: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306c64: add      x5, x5, #0x968  ; cf@"Failed to store UIK."
0x100306c68: mov      w1, #0x50f
0x100306c6c: mov      x3, #-1
0x100306c70: mov      x4, x27
0x100306c74: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x1fd8
0x100306c78: mov      x29, x29
0x100306c7c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1fe0
0x100306c80: mov      x25, x0
0x100306c84: mov      x0, x27
0x100306c88: b        #0x100306ccc
0x100306c8c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306c90: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306c94: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306c98: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306c9c: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306ca0: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306ca4: add      x5, x5, #0x988  ; cf@"Failed to delete UIK from keychain."
0x100306ca8: mov      w1, #0x514
0x100306cac: mov      x3, #-1
0x100306cb0: ldr      x26, [sp, #0x188]
0x100306cb4: mov      x4, x26
0x100306cb8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x201c
0x100306cbc: mov      x29, x29
0x100306cc0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2024
0x100306cc4: mov      x25, x0
0x100306cc8: mov      x0, x26
0x100306ccc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x2030
0x100306cd0: stp      xzr, xzr, [sp, #0x98]
0x100306cd4: str      x19, [sp, #0xe8]
0x100306cd8: str      x22, [sp, #0xa8]
0x100306cdc: b        #0x100306ba0
0x100306ce0: str      x23, [sp, #0x90]
0x100306ce4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306ce8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306cec: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306cf0: ldr      x8, [sp, #0x118]
0x100306cf4: str      x8, [sp]
0x100306cf8: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306cfc: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306d00: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306d04: add      x5, x5, #0xac8  ; cf@"Failed to load %@."
0x100306d08: mov      w1, #0x53e
0x100306d0c: mov      x3, #-1
0x100306d10: mov      x4, #0
0x100306d14: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x2078
0x100306d18: mov      x29, x29
0x100306d1c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2080
0x100306d20: mov      x22, x0
0x100306d24: str      xzr, [sp, #0x180]
0x100306d28: stp      xzr, xzr, [sp, #0xf8]
0x100306d2c: str      xzr, [sp, #0x110]
0x100306d30: str      xzr, [sp, #0xf0]
0x100306d34: ldp      x24, x23, [sp, #0x68]
0x100306d38: adrp     x28, #0x1003fb000  ; page 0x1003fb000
0x100306d3c: ldr      x27, [sp, #0x80]
0x100306d40: ldp      x20, x19, [sp, #0x58]
0x100306d44: b        #0x10030715c
0x100306d48: str      x23, [sp, #0x90]
0x100306d4c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306d50: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306d54: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306d58: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306d5c: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306d60: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306d64: add      x5, x5, #0xae8  ; cf@"Failed to parse certificate chain from data."
0x100306d68: mov      w1, #0x544
0x100306d6c: mov      x3, #-1
0x100306d70: mov      x4, x20
0x100306d74: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x20d8
0x100306d78: mov      x29, x29
0x100306d7c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x20e0
0x100306d80: mov      x22, x0
0x100306d84: stp      xzr, x20, [sp, #0x180]
0x100306d88: stp      xzr, xzr, [sp, #0xf8]
0x100306d8c: str      xzr, [sp, #0x110]
0x100306d90: str      xzr, [sp, #0xf0]
0x100306d94: mov      x20, #0
0x100306d98: ldr      x23, [sp, #0x70]
0x100306d9c: adrp     x28, #0x1003fb000  ; page 0x1003fb000
0x100306da0: b        #0x100306e84
0x100306da4: str      x23, [sp, #0x90]
0x100306da8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306dac: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306db0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306db4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306db8: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306dbc: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306dc0: add      x5, x5, #0xb08  ; cf@"Failed to create leaf certificate from data."
0x100306dc4: mov      w1, #0x54a
0x100306dc8: mov      x3, #-1
0x100306dcc: mov      x4, #0
0x100306dd0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x2134
0x100306dd4: mov      x29, x29
0x100306dd8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x213c
0x100306ddc: mov      x22, x0
0x100306de0: str      xzr, [sp, #0x180]
0x100306de4: b        #0x100306e24
0x100306de8: str      x23, [sp, #0x90]
0x100306dec: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306df0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306df4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306df8: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306dfc: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306e00: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306e04: add      x5, x5, #0xb28  ; cf@"Failed to create intermediate certificate from data."
0x100306e08: mov      w1, #0x550
0x100306e0c: mov      x3, #-1
0x100306e10: mov      x4, #0
0x100306e14: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x2178
0x100306e18: mov      x29, x29
0x100306e1c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2180
0x100306e20: mov      x22, x0
0x100306e24: stp      xzr, xzr, [sp, #0xf8]
0x100306e28: str      xzr, [sp, #0x110]
0x100306e2c: str      xzr, [sp, #0xf0]
0x100306e30: str      x20, [sp, #0x188]
0x100306e34: b        #0x100306e7c
0x100306e38: str      x23, [sp, #0x90]
0x100306e3c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306e40: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306e44: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306e48: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306e4c: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306e50: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306e54: add      x5, x5, #0xb48  ; cf@"Failed to verify BAA certificate chain."
0x100306e58: mov      w1, #0x555
0x100306e5c: mov      x3, #-1
0x100306e60: ldr      x4, [sp, #0x188]
0x100306e64: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x21c8
0x100306e68: mov      x29, x29
0x100306e6c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x21d0
0x100306e70: mov      x22, x0
0x100306e74: str      xzr, [sp, #0x110]
0x100306e78: stp      xzr, xzr, [sp, #0xf0]
0x100306e7c: mov      x20, x26
0x100306e80: ldr      x23, [sp, #0x70]
0x100306e84: ldr      x27, [sp, #0x80]
0x100306e88: ldp      x19, x24, [sp, #0x60]
0x100306e8c: b        #0x10030715c
0x100306e90: str      x23, [sp, #0x90]
0x100306e94: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306e98: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306e9c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306ea0: str      x21, [sp]
0x100306ea4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306ea8: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306eac: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306eb0: add      x5, x5, #0xac8  ; cf@"Failed to load %@."
0x100306eb4: mov      w1, #0x55d
0x100306eb8: mov      x3, #-1
0x100306ebc: mov      x4, #0
0x100306ec0: b        #0x100306ef0
0x100306ec4: str      x23, [sp, #0x90]
0x100306ec8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306ecc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306ed0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306ed4: ldr      x4, [sp, #0x310]
0x100306ed8: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306edc: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306ee0: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100306ee4: add      x5, x5, #0xca8  ; cf@"Failed to create access control."
0x100306ee8: mov      w1, #0x564
0x100306eec: mov      x3, #-1
0x100306ef0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x2254
0x100306ef4: mov      x29, x29
0x100306ef8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x225c
0x100306efc: mov      x22, x0
0x100306f00: str      xzr, [sp, #0x110]
0x100306f04: stp      xzr, xzr, [sp, #0xf0]
0x100306f08: b        #0x100306f98
0x100306f0c: str      x23, [sp, #0x90]
0x100306f10: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306f14: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306f18: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306f1c: ldr      x4, [sp, #0x310]
0x100306f20: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306f24: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306f28: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x100306f2c: add      x5, x5, #0xe28  ; cf@"Failed to convert RK data blob."
0x100306f30: mov      w1, #0x570
0x100306f34: mov      x3, #-2
0x100306f38: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x229c
0x100306f3c: mov      x29, x29
0x100306f40: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x22a4
0x100306f44: mov      x22, x0
0x100306f48: str      xzr, [sp, #0x110]
0x100306f4c: b        #0x100306f8c
0x100306f50: str      x23, [sp, #0x90]
0x100306f54: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306f58: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306f5c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306f60: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306f64: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306f68: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x100306f6c: add      x5, x5, #0xb88  ; cf@"Failed to copy RK public key."
0x100306f70: mov      w1, #0x576
0x100306f74: mov      x3, #-1
0x100306f78: mov      x4, #0
0x100306f7c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x22e0
0x100306f80: mov      x29, x29
0x100306f84: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x22e8
0x100306f88: mov      x22, x0
0x100306f8c: stp      xzr, xzr, [sp, #0xf0]
0x100306f90: ldr      x8, [sp, #0x88]
0x100306f94: str      x8, [sp, #0x138]
0x100306f98: mov      x20, x26
0x100306f9c: ldp      x24, x23, [sp, #0x68]
0x100306fa0: ldr      x27, [sp, #0x80]
0x100306fa4: b        #0x10030715c
0x100306fa8: str      x23, [sp, #0x90]
0x100306fac: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306fb0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306fb4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306fb8: ldr      x4, [sp, #0x310]
0x100306fbc: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306fc0: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306fc4: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100306fc8: add      x5, x5, #0xb68  ; cf@"Failed to copy RK public key buffer."
0x100306fcc: mov      w1, #0x57c
0x100306fd0: mov      x3, #-1
0x100306fd4: b        #0x100307004
0x100306fd8: str      x23, [sp, #0x90]
0x100306fdc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100306fe0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100306fe4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100306fe8: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100306fec: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100306ff0: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100306ff4: add      x5, x5, #0x668  ; cf@"Failed to retrieve certificate public key."
0x100306ff8: mov      w1, #0x582
0x100306ffc: mov      x3, #-1
0x100307000: mov      x4, #0
0x100307004: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x2368
0x100307008: mov      x29, x29
0x10030700c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2370
0x100307010: mov      x22, x0
0x100307014: str      xzr, [sp, #0xf0]
0x100307018: ldp      x27, x8, [sp, #0x80]
0x10030701c: b        #0x100307060
0x100307020: str      x23, [sp, #0x90]
0x100307024: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100307028: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10030702c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100307030: ldr      x4, [sp, #0x310]
0x100307034: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100307038: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x10030703c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100307040: add      x5, x5, #0x688  ; cf@"Failed to encode certificate public key as data."
0x100307044: mov      w1, #0x588
0x100307048: mov      x3, #-1
0x10030704c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x23b0
0x100307050: mov      x29, x29
0x100307054: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x23b8
0x100307058: mov      x22, x0
0x10030705c: ldr      x8, [sp, #0x88]
0x100307060: str      x8, [sp, #0x138]
0x100307064: mov      x20, x26
0x100307068: ldr      x23, [sp, #0x70]
0x10030706c: b        #0x10030715c
0x100307070: str      x23, [sp, #0x90]
0x100307074: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100307078: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10030707c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100307080: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100307084: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100307088: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x10030708c: add      x5, x5, #0xb88  ; cf@"Certificate public key does not match RK public key."
0x100307090: mov      w1, #0x58f
0x100307094: mov      x3, #-1
0x100307098: mov      x4, #0
0x10030709c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x2400
0x1003070a0: mov      x29, x29
0x1003070a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2408
0x1003070a8: mov      x22, x0
0x1003070ac: ldr      x8, [sp, #0x88]
0x1003070b0: str      x8, [sp, #0x138]
0x1003070b4: ldr      x19, [sp, #0x158]
0x1003070b8: b        #0x10030714c
0x1003070bc: str      x23, [sp, #0x90]
0x1003070c0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003070c4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003070c8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003070cc: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1003070d0: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x1003070d4: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1003070d8: add      x5, x5, #0xba8  ; cf@"Failed to store leaf/intermediate certificates."
0x1003070dc: mov      w1, #0x596
0x1003070e0: mov      x3, #-1
0x1003070e4: mov      x4, x19
0x1003070e8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x244c
0x1003070ec: mov      x29, x29
0x1003070f0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2454
0x1003070f4: mov      x22, x0
0x1003070f8: str      x19, [sp, #0x188]
0x1003070fc: b        #0x10030713c
0x100307100: str      x23, [sp, #0x90]
0x100307104: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100307108: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10030710c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100307110: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100307114: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100307118: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x10030711c: add      x5, x5, #0xbc8  ; cf@"Failed to store reference key."
0x100307120: mov      w1, #0x59b
0x100307124: mov      x3, #-1
0x100307128: ldr      x4, [sp, #0x188]
0x10030712c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0x2490
0x100307130: mov      x29, x29
0x100307134: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2498
0x100307138: mov      x22, x0
0x10030713c: ldr      x8, [sp, #0x88]
0x100307140: str      x8, [sp, #0x138]
0x100307144: ldr      x19, [sp, #0x158]
0x100307148: ldr      x24, [sp, #0x40]
0x10030714c: ldp      x27, x8, [sp, #0x120]
0x100307150: ldr      x23, [sp, #0x70]
0x100307154: mov      x21, x20
0x100307158: mov      x20, x8
0x10030715c: ldr      x0, [sp, #0x188]
0x100307160: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x24c4
0x100307164: stp      x27, x20, [sp, #0x120]
0x100307168: str      x19, [sp, #0x158]
0x10030716c: cbz      x22, #0x1003071a0
0x100307170: bl       #0x1002d7818  ; _copyLoggingHandle+0x0  ; _perform_sydro_data_migration_tasks+0x24d4
0x100307174: mov      x29, x29
0x100307178: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x24dc
0x10030717c: mov      x19, x0
0x100307180: mov      w1, #0x11
0x100307184: bl       #0x10034f10c  ; __merge_dict_cb.cold.1+0xf4c  ; _perform_sydro_data_migration_tasks+0x24e8
0x100307188: cbnz     w0, #0x100307628
0x10030718c: mov      x0, x19
0x100307190: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x24f4
0x100307194: mov      x0, x22
0x100307198: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x24fc
0x10030719c: b        #0x1003071b8
0x1003071a0: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1003071a4: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x1003071a8: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1003071ac: add      x2, x2, #0xbe8  ; cf@"Successfully migrated factory MFi certs/key."
0x1003071b0: mov      w1, #0
0x1003071b4: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0x2518
0x1003071b8: str      xzr, [sp, #0x188]
0x1003071bc: ldr      x19, [sp, #0x148]
0x1003071c0: mov      x22, x24
0x1003071c4: mov      x26, x21
0x1003071c8: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x1003071cc: ldr      x3, [x3, #0x198]  ; -> __mh_execute_header+0x19a
0x1003071d0: mov      x0, x19
0x1003071d4: mov      x1, #0
0x1003071d8: ldr      x2, [sp, #0x50]
0x1003071dc: mov      w4, #1
0x1003071e0: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _perform_sydro_data_migration_tasks+0x2544
0x1003071e4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003071e8: add      x8, x8, #0x8d0  ; _kMAFactoryDCRTMigrationCompleted+0x0
0x1003071ec: ldr      x20, [x8]  ; -> cf@"FactoryDCRTMigrationCompleted"
0x1003071f0: mov      x0, x19
0x1003071f4: mov      x1, #0
0x1003071f8: mov      x2, x20
0x1003071fc: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _perform_sydro_data_migration_tasks+0x2560
0x100307200: mov      x29, x29
0x100307204: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2568
0x100307208: mov      x19, x0
0x10030720c: bl       #0x10000240c  ; _isNSNumber+0x0  ; _perform_sydro_data_migration_tasks+0x2570
0x100307210: mov      x29, x29
0x100307214: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2578
0x100307218: str      x23, [sp, #0x70]
0x10030721c: cbz      x0, #0x100307248
0x100307220: mov      x21, x0
0x100307224: mov      x0, x19
0x100307228: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _perform_sydro_data_migration_tasks+0x258c
0x10030722c: mov      x24, x0
0x100307230: mov      x0, x21
0x100307234: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x2598
0x100307238: tbz      w24, #0, #0x100307248
0x10030723c: ldr      x27, [sp, #0x78]
0x100307240: ldr      x21, [sp, #0x148]
0x100307244: b        #0x1003073a8
0x100307248: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10030724c: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x100307250: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _perform_sydro_data_migration_tasks+0x25b4
0x100307254: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x100307258: add      x8, x8, #0xef8  ; _FACTORY_DCRT_PATH+0x0
0x10030725c: ldr      x21, [x8]  ; -> cf@"/private/var/hardware/dcrt/dcrt.der"
0x100307260: mov      x2, x21
0x100307264: bl       #0x100350b00  ; objc_msgSend$initWithContentsOfFile:  ; _perform_sydro_data_migration_tasks+0x25c8
0x100307268: mov      x27, x0
0x10030726c: ldr      x0, [sp, #0x78]
0x100307270: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x25d4
0x100307274: cbz      x27, #0x100307320
0x100307278: str      x20, [sp, #0x88]
0x10030727c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100307280: add      x8, x8, #0x458  ; _kMAOptionsUseCommittedDAK+0x0
0x100307284: ldr      x8, [x8]  ; -> cf@"UseCommittedDAK"
0x100307288: str      x8, [sp, #0x358]
0x10030728c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100307290: ldr      x8, [x8, #0x198]  ; -> __mh_execute_header+0x19a
0x100307294: str      x8, [sp, #0x360]
0x100307298: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10030729c: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1003072a0: add      x2, sp, #0x360
0x1003072a4: add      x3, sp, #0x358
0x1003072a8: mov      w4, #1
0x1003072ac: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _perform_sydro_data_migration_tasks+0x2610
0x1003072b0: mov      x29, x29
0x1003072b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2618
0x1003072b8: mov      x23, x0
0x1003072bc: ldr      x0, [sp, #0x140]
0x1003072c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x2624
0x1003072c4: ldr      x20, [sp, #0x188]
0x1003072c8: str      x20, [sp, #0x1a0]
0x1003072cc: add      x3, sp, #0x1a0
0x1003072d0: ldr      x0, [sp, #0x148]
0x1003072d4: mov      x1, x27
0x1003072d8: str      x23, [sp, #0x140]
0x1003072dc: mov      x2, x23
0x1003072e0: bl       #0x1002d8b38  ; _storeDCRT+0x0  ; _perform_sydro_data_migration_tasks+0x2644
0x1003072e4: mov      x23, x0
0x1003072e8: ldr      x0, [sp, #0x1a0]
0x1003072ec: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x2650
0x1003072f0: mov      x24, x0
0x1003072f4: mov      x0, x20
0x1003072f8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x265c
0x1003072fc: tbz      w23, #0, #0x100307328
0x100307300: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100307304: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100307308: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x10030730c: add      x2, x2, #0xc08  ; cf@"Successfully migrated factory DCRT certs/key."
0x100307310: mov      w1, #0
0x100307314: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0x2678
0x100307318: ldr      x20, [sp, #0x88]
0x10030731c: b        #0x10030735c
0x100307320: ldr      x24, [sp, #0x188]
0x100307324: b        #0x10030735c
0x100307328: bl       #0x1002d7818  ; _copyLoggingHandle+0x0  ; _perform_sydro_data_migration_tasks+0x268c
0x10030732c: mov      x29, x29
0x100307330: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2694
0x100307334: mov      x23, x0
0x100307338: mov      w1, #0x11
0x10030733c: bl       #0x10034f10c  ; __merge_dict_cb.cold.1+0xf4c  ; _perform_sydro_data_migration_tasks+0x26a0
0x100307340: ldr      x20, [sp, #0x88]
0x100307344: cbnz     w0, #0x100307608
0x100307348: mov      x0, x23
0x10030734c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x26b0
0x100307350: mov      x0, x24
0x100307354: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x26b8
0x100307358: mov      x24, #0
0x10030735c: ldr      x0, [x28, #0x220]  ; -> c@"list"
0x100307360: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0x26c4
0x100307364: mov      x29, x29
0x100307368: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x26cc
0x10030736c: mov      x23, x0
0x100307370: mov      x2, x21
0x100307374: mov      x3, #0
0x100307378: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _perform_sydro_data_migration_tasks+0x26dc
0x10030737c: mov      x0, x23
0x100307380: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x26e4
0x100307384: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x100307388: ldr      x3, [x3, #0x198]  ; -> __mh_execute_header+0x19a
0x10030738c: ldr      x21, [sp, #0x148]
0x100307390: mov      x0, x21
0x100307394: mov      x1, #0
0x100307398: mov      x2, x20
0x10030739c: mov      w4, #1
0x1003073a0: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _perform_sydro_data_migration_tasks+0x2704
0x1003073a4: str      x24, [sp, #0x188]
0x1003073a8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003073ac: add      x8, x8, #0x8d8  ; _kMAFactorySDCRTMigrationCompleted+0x0
0x1003073b0: ldr      x24, [x8]  ; -> cf@"FactorySDCRTMigrationCompleted"
0x1003073b4: mov      x0, x21
0x1003073b8: mov      x1, #0
0x1003073bc: mov      x2, x24
0x1003073c0: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _perform_sydro_data_migration_tasks+0x2724
0x1003073c4: mov      x29, x29
0x1003073c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x272c
0x1003073cc: mov      x21, x0
0x1003073d0: bl       #0x10000240c  ; _isNSNumber+0x0  ; _perform_sydro_data_migration_tasks+0x2734
0x1003073d4: mov      x29, x29
0x1003073d8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x273c
0x1003073dc: cbz      x0, #0x100307404
0x1003073e0: mov      x20, x0
0x1003073e4: mov      x0, x21
0x1003073e8: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _perform_sydro_data_migration_tasks+0x274c
0x1003073ec: mov      x23, x0
0x1003073f0: mov      x0, x20
0x1003073f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x2758
0x1003073f8: tbz      w23, #0, #0x100307404
0x1003073fc: mov      x28, #0
0x100307400: b        #0x100307570
0x100307404: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100307408: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x10030740c: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _perform_sydro_data_migration_tasks+0x2770
0x100307410: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x100307414: add      x8, x8, #0xf00  ; _FACTORY_SDCRT_PATH+0x0
0x100307418: ldr      x2, [x8]  ; -> cf@"/private/var/hardware/sdcrt/sdcrt.der"
0x10030741c: str      x2, [sp, #0x88]
0x100307420: bl       #0x100350b00  ; objc_msgSend$initWithContentsOfFile:  ; _perform_sydro_data_migration_tasks+0x2784
0x100307424: mov      x28, x0
0x100307428: cbz      x0, #0x1003074e8
0x10030742c: str      x24, [sp, #0x80]
0x100307430: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100307434: add      x8, x8, #0x458  ; _kMAOptionsUseCommittedDAK+0x0
0x100307438: ldr      x8, [x8]  ; -> cf@"UseCommittedDAK"
0x10030743c: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x100307440: ldr      x9, [x9, #0x198]  ; -> __mh_execute_header+0x19a
0x100307444: adrp     x10, #0x1003d1000  ; page 0x1003d1000
0x100307448: add      x10, x10, #0x518  ; c@"h??"
0x10030744c: ldr      x10, [x10]  ; -> cf@"sdcrtAttestation"
0x100307450: str      x8, [sp, #0x338]
0x100307454: str      x10, [sp, #0x340]
0x100307458: str      x9, [sp, #0x348]
0x10030745c: str      x9, [sp, #0x350]
0x100307460: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100307464: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x100307468: add      x2, sp, #0x348
0x10030746c: add      x3, sp, #0x338
0x100307470: mov      w4, #2
0x100307474: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _perform_sydro_data_migration_tasks+0x27d8
0x100307478: mov      x29, x29
0x10030747c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x27e0
0x100307480: mov      x20, x0
0x100307484: ldr      x0, [sp, #0x140]
0x100307488: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x27ec
0x10030748c: ldr      x24, [sp, #0x188]
0x100307490: str      x24, [sp, #0x198]
0x100307494: add      x3, sp, #0x198
0x100307498: ldr      x0, [sp, #0x148]
0x10030749c: mov      x1, x28
0x1003074a0: str      x20, [sp, #0x140]
0x1003074a4: mov      x2, x20
0x1003074a8: bl       #0x1002d8b38  ; _storeDCRT+0x0  ; _perform_sydro_data_migration_tasks+0x280c
0x1003074ac: mov      x23, x0
0x1003074b0: ldr      x0, [sp, #0x198]
0x1003074b4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x2818
0x1003074b8: mov      x20, x0
0x1003074bc: mov      x0, x24
0x1003074c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x2824
0x1003074c4: tbz      w23, #0, #0x1003074f0
0x1003074c8: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1003074cc: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x1003074d0: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1003074d4: add      x2, x2, #0xc28  ; cf@"Successfully migrated factory SDCRT certs/key."
0x1003074d8: mov      w1, #0
0x1003074dc: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0x2840
0x1003074e0: ldr      x24, [sp, #0x80]
0x1003074e4: b        #0x100307524
0x1003074e8: ldr      x20, [sp, #0x188]
0x1003074ec: b        #0x100307524
0x1003074f0: bl       #0x1002d7818  ; _copyLoggingHandle+0x0  ; _perform_sydro_data_migration_tasks+0x2854
0x1003074f4: mov      x29, x29
0x1003074f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x285c
0x1003074fc: mov      x23, x0
0x100307500: mov      w1, #0x11
0x100307504: bl       #0x10034f10c  ; __merge_dict_cb.cold.1+0xf4c  ; _perform_sydro_data_migration_tasks+0x2868
0x100307508: ldr      x24, [sp, #0x80]
0x10030750c: cbnz     w0, #0x100307618
0x100307510: mov      x0, x23
0x100307514: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x2878
0x100307518: mov      x0, x20
0x10030751c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x2880
0x100307520: mov      x20, #0
0x100307524: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100307528: ldr      x0, [x8, #0x220]  ; -> c@"list"
0x10030752c: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0x2890
0x100307530: mov      x29, x29
0x100307534: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2898
0x100307538: mov      x23, x0
0x10030753c: ldr      x2, [sp, #0x88]
0x100307540: mov      x3, #0
0x100307544: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _perform_sydro_data_migration_tasks+0x28a8
0x100307548: mov      x0, x23
0x10030754c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x28b0
0x100307550: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x100307554: ldr      x3, [x3, #0x198]  ; -> __mh_execute_header+0x19a
0x100307558: ldr      x0, [sp, #0x148]
0x10030755c: mov      x1, #0
0x100307560: mov      x2, x24
0x100307564: mov      w4, #1
0x100307568: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _perform_sydro_data_migration_tasks+0x28cc
0x10030756c: str      x20, [sp, #0x188]
0x100307570: ldr      x0, [sp, #0x318]
0x100307574: ldr      x23, [sp, #0x70]
0x100307578: cbnz     x0, #0x100307590
0x10030757c: ldr      x0, [sp, #0x148]
0x100307580: mov      x1, #0
0x100307584: bl       #0x1002db660  ; _copyUCRT+0x0  ; _perform_sydro_data_migration_tasks+0x28e8
0x100307588: str      x0, [sp, #0x318]
0x10030758c: cbz      x0, #0x100307600
0x100307590: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x100307594: add      x8, x8, #0xb0  ; _kMAOptionsBAAOIDDeviceOSInformation+0x0
0x100307598: ldr      x20, [x8]  ; -> cf@"1.2.840.113635.100.8.7"
0x10030759c: mov      x1, x20
0x1003075a0: mov      x2, #0
0x1003075a4: bl       #0x1002e6da0  ; _lockcrypto_query_certificate_properties+0x0  ; _perform_sydro_data_migration_tasks+0x2908
0x1003075a8: mov      x29, x29
0x1003075ac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x2910
0x1003075b0: mov      x24, x0
0x1003075b4: cbnz     x0, #0x100304d68
0x1003075b8: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1003075bc: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x1003075c0: str      x20, [sp]
0x1003075c4: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1003075c8: add      x2, x2, #0xc48  ; cf@"Existing UCRT does not contain the OID %@."
0x1003075cc: mov      w1, #0
0x1003075d0: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0x2934
0x1003075d4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003075d8: add      x8, x8, #0x6d8  ; _kMAUCRTUpgradeRequired+0x0
0x1003075dc: ldr      x2, [x8]  ; -> cf@"UCRTUpgradeRequired"
0x1003075e0: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x1003075e4: ldr      x3, [x3, #0x198]  ; -> __mh_execute_header+0x19a
0x1003075e8: mov      w20, #1
0x1003075ec: ldr      x0, [sp, #0x148]
0x1003075f0: mov      x1, #0
0x1003075f4: mov      w4, #1
0x1003075f8: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _perform_sydro_data_migration_tasks+0x295c
0x1003075fc: b        #0x1003050dc
0x100307600: mov      x24, #0
0x100307604: b        #0x100304d68
0x100307608: mov      x0, x24
0x10030760c: mov      x1, x23
0x100307610: bl       #0x10034af24  ; _perform_sydro_data_migration_tasks.cold.2+0x0  ; _perform_sydro_data_migration_tasks+0x2974
0x100307614: b        #0x100307348
0x100307618: mov      x0, x20
0x10030761c: mov      x1, x23
0x100307620: bl       #0x10034af58  ; _perform_sydro_data_migration_tasks.cold.3+0x0  ; _perform_sydro_data_migration_tasks+0x2984
0x100307624: b        #0x100307510
0x100307628: mov      x0, x22
0x10030762c: mov      x1, x19
0x100307630: bl       #0x10034aef0  ; _perform_sydro_data_migration_tasks.cold.1+0x0  ; _perform_sydro_data_migration_tasks+0x2994
0x100307634: b        #0x10030718c
0x100307638: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; _perform_sydro_data_migration_tasks+0x299c
0x10030763c: pacibsp  
0x100307640: stp      x22, x21, [sp, #-0x30]!
0x100307644: stp      x20, x19, [sp, #0x10]
0x100307648: stp      x29, x30, [sp, #0x20]
0x10030764c: add      x29, sp, #0x20
0x100307650: mov      x20, x0
0x100307654: mov      x0, x1
0x100307658: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___register_xpc_activities_block_invoke+0x1c
0x10030765c: mov      x19, x0
0x100307660: bl       #0x10034f33c  ; __merge_dict_cb.cold.1+0x117c  ; ___register_xpc_activities_block_invoke+0x24
0x100307664: cmp      x0, #2
0x100307668: b.ne     #0x1003076ac
0x10030766c: mov      x0, x19
0x100307670: bl       #0x10034f36c  ; __merge_dict_cb.cold.1+0x11ac  ; ___register_xpc_activities_block_invoke+0x34
0x100307674: cbz      w0, #0x1003076ac
0x100307678: mov      x0, x19
0x10030767c: mov      w1, #3
0x100307680: bl       #0x10034f35c  ; __merge_dict_cb.cold.1+0x119c  ; ___register_xpc_activities_block_invoke+0x44
0x100307684: tbnz     w0, #0, #0x1003076c4
0x100307688: bl       #0x1002d7818  ; _copyLoggingHandle+0x0  ; ___register_xpc_activities_block_invoke+0x4c
0x10030768c: mov      x29, x29
0x100307690: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___register_xpc_activities_block_invoke+0x54
0x100307694: mov      x21, x0
0x100307698: mov      w1, #0x11
0x10030769c: bl       #0x10034f10c  ; __merge_dict_cb.cold.1+0xf4c  ; ___register_xpc_activities_block_invoke+0x60
0x1003076a0: cbnz     w0, #0x1003076dc
0x1003076a4: mov      x0, x21
0x1003076a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___register_xpc_activities_block_invoke+0x6c
0x1003076ac: mov      x0, x19
0x1003076b0: bl       #0x10034f33c  ; __merge_dict_cb.cold.1+0x117c  ; ___register_xpc_activities_block_invoke+0x74
0x1003076b4: cmp      x0, #2
0x1003076b8: b.ne     #0x1003076c4
0x1003076bc: ldr      x0, [x20, #0x20]
0x1003076c0: bl       #0x1002feab0  ; _temporal_activation_activity_handler+0x0  ; ___register_xpc_activities_block_invoke+0x84
0x1003076c4: mov      x0, x19
0x1003076c8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___register_xpc_activities_block_invoke+0x8c
0x1003076cc: ldp      x29, x30, [sp, #0x20]
0x1003076d0: ldp      x20, x19, [sp, #0x10]
0x1003076d4: ldp      x22, x21, [sp], #0x30
0x1003076d8: retab    
0x1003076dc: mov      x0, x21
0x1003076e0: bl       #0x10034af8c  ; ___register_xpc_activities_block_invoke.cold.1+0x0  ; ___register_xpc_activities_block_invoke+0xa4
0x1003076e4: b        #0x1003076a4
0x1003076e8: pacibsp  
0x1003076ec: stp      x22, x21, [sp, #-0x30]!
0x1003076f0: stp      x20, x19, [sp, #0x10]
0x1003076f4: stp      x29, x30, [sp, #0x20]
0x1003076f8: add      x29, sp, #0x20
0x1003076fc: mov      x20, x0
0x100307700: mov      x0, x1
0x100307704: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___register_xpc_activities_block_invoke.729+0x1c
0x100307708: mov      x19, x0
0x10030770c: bl       #0x10034f33c  ; __merge_dict_cb.cold.1+0x117c  ; ___register_xpc_activities_block_invoke.729+0x24
0x100307710: cmp      x0, #2
0x100307714: b.ne     #0x100307758
0x100307718: mov      x0, x19
0x10030771c: bl       #0x10034f36c  ; __merge_dict_cb.cold.1+0x11ac  ; ___register_xpc_activities_block_invoke.729+0x34
0x100307720: cbz      w0, #0x100307758
0x100307724: mov      x0, x19
0x100307728: mov      w1, #3
0x10030772c: bl       #0x10034f35c  ; __merge_dict_cb.cold.1+0x119c  ; ___register_xpc_activities_block_invoke.729+0x44
0x100307730: tbnz     w0, #0, #0x100307790
0x100307734: bl       #0x1002d7818  ; _copyLoggingHandle+0x0  ; ___register_xpc_activities_block_invoke.729+0x4c
0x100307738: mov      x29, x29
0x10030773c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___register_xpc_activities_block_invoke.729+0x54
0x100307740: mov      x21, x0
0x100307744: mov      w1, #0x11
0x100307748: bl       #0x10034f10c  ; __merge_dict_cb.cold.1+0xf4c  ; ___register_xpc_activities_block_invoke.729+0x60
0x10030774c: cbnz     w0, #0x1003077a8
0x100307750: mov      x0, x21
0x100307754: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___register_xpc_activities_block_invoke.729+0x6c
0x100307758: mov      x0, x19
0x10030775c: bl       #0x10034f32c  ; __merge_dict_cb.cold.1+0x116c  ; ___register_xpc_activities_block_invoke.729+0x74
0x100307760: mov      x21, x0
0x100307764: cbz      x0, #0x100307778
0x100307768: mov      x0, x19
0x10030776c: bl       #0x10034f33c  ; __merge_dict_cb.cold.1+0x117c  ; ___register_xpc_activities_block_invoke.729+0x84
0x100307770: cmp      x0, #2
0x100307774: b.ne     #0x100307788
0x100307778: cmp      x21, #0
0x10030777c: cset     w1, eq
0x100307780: ldr      x0, [x20, #0x20]
0x100307784: bl       #0x100005c60  ; _collection_activity_handler+0x0  ; ___register_xpc_activities_block_invoke.729+0x9c
0x100307788: mov      x0, x21
0x10030778c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___register_xpc_activities_block_invoke.729+0xa4
0x100307790: mov      x0, x19
0x100307794: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___register_xpc_activities_block_invoke.729+0xac
0x100307798: ldp      x29, x30, [sp, #0x20]
0x10030779c: ldp      x20, x19, [sp, #0x10]