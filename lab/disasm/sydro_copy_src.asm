0x100305780: ldr      x2, [x8]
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