0x1002f2d44: bl       #0x1002f401c  ; _dealwith_activation+0x0  ; ___performMigration_block_invoke+0xb70
0x1002f2d48: adrp     x8, #0x100400000  ; page 0x100400000
0x1002f2d4c: mov      w9, #1
0x1002f2d50: strb     w9, [x8, #0xc30]
0x1002f2d54: b        #0x1002f2da0
0x1002f2d58: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2d5c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f2d60: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f2d64: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f2d68: add      x0, x0, #0x18c  ; c@"performMigration_block_invoke"
0x1002f2d6c: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f2d70: add      x5, x5, #0x928  ; cf@"Failed to register XPC activities."
0x1002f2d74: mov      w1, #0x941
0x1002f2d78: mov      x3, #-1
0x1002f2d7c: mov      x4, x23
0x1002f2d80: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; ___performMigration_block_invoke+0xbac
0x1002f2d84: mov      x29, x29
0x1002f2d88: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xbb4
0x1002f2d8c: mov      x19, x0
0x1002f2d90: mov      x0, x23
0x1002f2d94: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xbc0
0x1002f2d98: mov      x23, x19
0x1002f2d9c: ldr      x21, [sp, #0x88]
0x1002f2da0: adrp     x8, #0x100400000  ; page 0x100400000
0x1002f2da4: ldr      x19, [x8, #0xc40]  ; -> __mh_execute_header+0x0
0x1002f2da8: str      x23, [x8, #0xc40]
0x1002f2dac: mov      x0, x23
0x1002f2db0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0xbdc
0x1002f2db4: mov      x20, x0
0x1002f2db8: mov      x0, x19
0x1002f2dbc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xbe8
0x1002f2dc0: ldr      x0, [x21, #0x20]
0x1002f2dc4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2dc8: add      x8, x8, #0x968  ; c@"(P?"
0x1002f2dcc: ldr      x2, [x8]  ; -> cf@"DataMigrationCompleted"
0x1002f2dd0: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x1002f2dd4: ldr      x3, [x3, #0x198]  ; -> __mh_execute_header+0x19a
0x1002f2dd8: mov      x1, #0
0x1002f2ddc: mov      w4, #0
0x1002f2de0: bl       #0x1002e1788  ; _data_ark_set+0x0  ; ___performMigration_block_invoke+0xc0c
0x1002f2de4: mov      x0, x20
0x1002f2de8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xc14
0x1002f2dec: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; ___performMigration_block_invoke+0xc18
0x1002f2df0: mov      x29, x29
0x1002f2df4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xc20
0x1002f2df8: mov      x19, x0
0x1002f2dfc: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; ___performMigration_block_invoke+0xc28
0x1002f2e00: cbz      w0, #0x1002f2e38
0x1002f2e04: strh     wzr, [sp, #0x220]
0x1002f2e08: adrp     x0, #0x100000000  ; page 0x100000000
0x1002f2e0c: add      x0, x0, #0  ; __mh_execute_header+0x0
0x1002f2e10: adrp     x4, #0x1003c7000  ; page 0x1003c7000
0x1002f2e14: add      x4, x4, #0x6c8  ; c@"performMigration"
0x1002f2e18: adrp     x5, #0x1003c7000  ; page 0x1003c7000
0x1002f2e1c: add      x5, x5, #0x6b6  ; 0x1003c76b6
0x1002f2e20: add      x6, sp, #0x220
0x1002f2e24: mov      x1, x19
0x1002f2e28: mov      w2, #2
0x1002f2e2c: mov      x3, x25
0x1002f2e30: mov      w7, #2
0x1002f2e34: bl       #0x10034e87c  ; __merge_dict_cb.cold.1+0x6bc  ; ___performMigration_block_invoke+0xc60
0x1002f2e38: mov      x0, x19
0x1002f2e3c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xc68
0x1002f2e40: ldur     x8, [x29, #-0x78]
0x1002f2e44: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002f2e48: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002f2e4c: ldr      x9, [x9]
0x1002f2e50: cmp      x9, x8
0x1002f2e54: b.ne     #0x1002f4018
0x1002f2e58: add      sp, sp, #0x350
0x1002f2e5c: ldp      x29, x30, [sp, #0x60]
0x1002f2e60: ldp      x20, x19, [sp, #0x50]
0x1002f2e64: ldp      x22, x21, [sp, #0x40]
0x1002f2e68: ldp      x24, x23, [sp, #0x30]
0x1002f2e6c: ldp      x26, x25, [sp, #0x20]
0x1002f2e70: ldp      x28, x27, [sp, #0x10]
0x1002f2e74: ldp      d9, d8, [sp], #0x70
0x1002f2e78: retab    
0x1002f2e7c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2e80: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f2e84: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f2e88: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f2e8c: add      x0, x0, #0x45c  ; c@"perform_data_migration"
0x1002f2e90: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002f2e94: add      x5, x5, #0x688  ; cf@"Failed to perform data migration task."
0x1002f2e98: mov      w1, #0x700
0x1002f2e9c: mov      x3, #-1
0x1002f2ea0: mov      x4, x28
0x1002f2ea4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0xcd0
0x1002f2ea8: mov      x29, x29
0x1002f2eac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xcd8
0x1002f2eb0: mov      x19, x0
0x1002f2eb4: mov      x0, x28
0x1002f2eb8: b        #0x1002f3484
0x1002f2ebc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2ec0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f2ec4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f2ec8: str      x19, [sp]
0x1002f2ecc: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f2ed0: add      x0, x0, #0xb24  ; c@"perform_dawn_data_migration_tasks"
0x1002f2ed4: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f2ed8: add      x5, x5, #0xa88  ; cf@"Failed to retrieve %@."
0x1002f2edc: mov      w1, #0x650
0x1002f2ee0: mov      x3, #-1
0x1002f2ee4: mov      x4, #0
0x1002f2ee8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0xd14
0x1002f2eec: mov      x29, x29
0x1002f2ef0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xd1c
0x1002f2ef4: mov      x24, x0
0x1002f2ef8: str      xzr, [sp, #0xa8]
0x1002f2efc: str      xzr, [sp, #0x90]
0x1002f2f00: stp      xzr, xzr, [sp, #0x48]
0x1002f2f04: mov      x27, #0
0x1002f2f08: b        #0x1002f2f54
0x1002f2f0c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2f10: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f2f14: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f2f18: str      x19, [sp]
0x1002f2f1c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f2f20: add      x0, x0, #0xb24  ; c@"perform_dawn_data_migration_tasks"
0x1002f2f24: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f2f28: add      x5, x5, #0xa88  ; cf@"Failed to retrieve %@."
0x1002f2f2c: mov      w1, #0x65b
0x1002f2f30: mov      x3, #-1
0x1002f2f34: mov      x4, #0
0x1002f2f38: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0xd64
0x1002f2f3c: mov      x29, x29