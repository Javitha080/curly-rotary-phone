0x1002f2c40: mov      x27, x0
0x1002f2c44: bl       #0x100002480  ; _isNSString+0x0  ; ___performMigration_block_invoke+0xa70
0x1002f2c48: mov      x29, x29
0x1002f2c4c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xa78
0x1002f2c50: mov      x19, x0
0x1002f2c54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xa80
0x1002f2c58: cbnz     x19, #0x1002f2c6c
0x1002f2c5c: mov      x0, x27
0x1002f2c60: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xa8c
0x1002f2c64: adrp     x27, #0x1003f0000  ; page 0x1003f0000
0x1002f2c68: add      x27, x27, #0x648  ; 0x1003f0648
0x1002f2c6c: ldr      x0, [x20, #0x40]
0x1002f2c70: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; ___performMigration_block_invoke+0xa9c
0x1002f2c74: mov      x29, x29
0x1002f2c78: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xaa4
0x1002f2c7c: mov      x21, x0
0x1002f2c80: adrp     x19, #0x1003ed000  ; page 0x1003ed000
0x1002f2c84: add      x19, x19, #0x748  ; cf@"ProductVersion"
0x1002f2c88: mov      x2, x19
0x1002f2c8c: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; ___performMigration_block_invoke+0xab8
0x1002f2c90: mov      x20, x0
0x1002f2c94: mov      x0, x21
0x1002f2c98: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xac4
0x1002f2c9c: mov      x0, x20
0x1002f2ca0: bl       #0x100002480  ; _isNSString+0x0  ; ___performMigration_block_invoke+0xacc
0x1002f2ca4: mov      x29, x29
0x1002f2ca8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xad4
0x1002f2cac: mov      x21, x0
0x1002f2cb0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xadc
0x1002f2cb4: str      x20, [sp, #0x50]
0x1002f2cb8: cbz      x21, #0x1002f2f0c
0x1002f2cbc: mov      x0, x24
0x1002f2cc0: mov      x2, x27
0x1002f2cc4: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___performMigration_block_invoke+0xaf0
0x1002f2cc8: tbz      w0, #0, #0x1002f2f68
0x1002f2ccc: str      xzr, [sp, #0xa8]
0x1002f2cd0: str      xzr, [sp, #0x90]
0x1002f2cd4: b        #0x1002f3218
0x1002f2cd8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2cdc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f2ce0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f2ce4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f2ce8: add      x0, x0, #0xcd7  ; c@"register_xpc_activities"
0x1002f2cec: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002f2cf0: add      x5, x5, #0xda8  ; cf@"Invalid intput(s)."
0x1002f2cf4: mov      w1, #0x74f
0x1002f2cf8: mov      x3, #-2
0x1002f2cfc: mov      x4, #0
0x1002f2d00: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0xb2c
0x1002f2d04: mov      x29, x29
0x1002f2d08: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xb34
0x1002f2d0c: mov      x19, x0
0x1002f2d10: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___performMigration_block_invoke+0xb3c
0x1002f2d14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xb40
0x1002f2d18: mov      x0, x22
0x1002f2d1c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xb48
0x1002f2d20: mov      x0, x19
0x1002f2d24: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0xb50
0x1002f2d28: mov      x23, x0
0x1002f2d2c: mov      x0, x21
0x1002f2d30: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xb5c
0x1002f2d34: cbz      x22, #0x1002f2d58
0x1002f2d38: ldr      x21, [sp, #0x88]
0x1002f2d3c: ldr      x0, [x21, #0x20]
0x1002f2d40: mov      x1, #0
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