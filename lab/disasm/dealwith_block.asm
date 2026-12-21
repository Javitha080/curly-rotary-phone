0x1002fca04: pacibsp  
0x1002fca08: sub      sp, sp, #0x70
0x1002fca0c: stp      x24, x23, [sp, #0x30]
0x1002fca10: stp      x22, x21, [sp, #0x40]
0x1002fca14: stp      x20, x19, [sp, #0x50]
0x1002fca18: stp      x29, x30, [sp, #0x60]
0x1002fca1c: add      x29, sp, #0x60
0x1002fca20: mov      x20, x2
0x1002fca24: mov      x21, x0
0x1002fca28: mov      x0, x1
0x1002fca2c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___dealwith_activation_block_invoke+0x28
0x1002fca30: mov      x19, x0
0x1002fca34: mov      x0, x20
0x1002fca38: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___dealwith_activation_block_invoke+0x34
0x1002fca3c: mov      x20, x0
0x1002fca40: adrp     x23, #0x1003d1000  ; page 0x1003d1000
0x1002fca44: add      x23, x23, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fca48: cbz      x19, #0x1002fcaf0
0x1002fca4c: ldr      x2, [x23]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fca50: adrp     x22, #0x1003b8000  ; page 0x1003b8000
0x1002fca54: add      x22, x22, #0xcc1  ; c@"dealwith_activation_block_invoke"
0x1002fca58: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002fca5c: add      x5, x5, #0x408  ; cf@"Failed to validate activation record."
0x1002fca60: mov      x0, x22
0x1002fca64: mov      w1, #0xf1a
0x1002fca68: mov      x3, #-1
0x1002fca6c: mov      x4, x19
0x1002fca70: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___dealwith_activation_block_invoke+0x6c
0x1002fca74: mov      x29, x29
0x1002fca78: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___dealwith_activation_block_invoke+0x74
0x1002fca7c: ldr      x8, [x21, #0x30]
0x1002fca80: ldr      x9, [x8, #8]
0x1002fca84: ldr      x8, [x9, #0x28]
0x1002fca88: str      x0, [x9, #0x28]
0x1002fca8c: mov      x0, x8
0x1002fca90: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x8c
0x1002fca94: str      x19, [sp]
0x1002fca98: adrp     x2, #0x1003ec000  ; page 0x1003ec000
0x1002fca9c: add      x2, x2, #0x588  ; cf@"%@"
0x1002fcaa0: mov      x0, x22
0x1002fcaa4: mov      w1, #1
0x1002fcaa8: bl       #0x1002d7aec  ; _maLog+0x0  ; ___dealwith_activation_block_invoke+0xa4
0x1002fcaac: ldr      x0, [x21, #0x20]
0x1002fcab0: bl       #0x1002f1e84  ; _shouldEnforceValidActivationRecord+0x0  ; ___dealwith_activation_block_invoke+0xac
0x1002fcab4: cbz      w0, #0x1002fcaf0
0x1002fcab8: ldr      x0, [x21, #0x20]
0x1002fcabc: str      x19, [sp]
0x1002fcac0: adrp     x3, #0x1003b8000  ; page 0x1003b8000
0x1002fcac4: add      x3, x3, #0xcc1  ; c@"dealwith_activation_block_invoke"
0x1002fcac8: adrp     x6, #0x1003ec000  ; page 0x1003ec000
0x1002fcacc: add      x6, x6, #0x588  ; cf@"%@"
0x1002fcad0: mov      w1, #0x22
0x1002fcad4: mov      x2, #-1
0x1002fcad8: mov      w4, #0xf1e
0x1002fcadc: mov      x5, #0
0x1002fcae0: bl       #0x10030dbb0  ; _writeSplunkLog+0x0  ; ___dealwith_activation_block_invoke+0xdc
0x1002fcae4: mov      w24, #1
0x1002fcae8: cbnz     x20, #0x1002fcaf8
0x1002fcaec: b        #0x1002fcb94
0x1002fcaf0: mov      w24, #0
0x1002fcaf4: cbz      x20, #0x1002fcb94
0x1002fcaf8: ldr      x2, [x23]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fcafc: adrp     x22, #0x1003b8000  ; page 0x1003b8000
0x1002fcb00: add      x22, x22, #0xcc1  ; c@"dealwith_activation_block_invoke"
0x1002fcb04: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fcb08: add      x5, x5, #0x1a8  ; cf@"Failed to validate UCRT."
0x1002fcb0c: mov      x0, x22
0x1002fcb10: mov      w1, #0xf23
0x1002fcb14: mov      x3, #-1
0x1002fcb18: mov      x4, x20
0x1002fcb1c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___dealwith_activation_block_invoke+0x118
0x1002fcb20: mov      x29, x29
0x1002fcb24: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___dealwith_activation_block_invoke+0x120
0x1002fcb28: ldr      x8, [x21, #0x30]
0x1002fcb2c: ldr      x9, [x8, #8]
0x1002fcb30: ldr      x8, [x9, #0x28]
0x1002fcb34: str      x0, [x9, #0x28]
0x1002fcb38: mov      x0, x8
0x1002fcb3c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x138
0x1002fcb40: str      x20, [sp]
0x1002fcb44: adrp     x2, #0x1003ec000  ; page 0x1003ec000
0x1002fcb48: add      x2, x2, #0x588  ; cf@"%@"
0x1002fcb4c: mov      x0, x22
0x1002fcb50: mov      w1, #1
0x1002fcb54: bl       #0x1002d7aec  ; _maLog+0x0  ; ___dealwith_activation_block_invoke+0x150
0x1002fcb58: ldr      x0, [x21, #0x20]
0x1002fcb5c: bl       #0x1002f201c  ; _shouldEnforceValidUCRT+0x0  ; ___dealwith_activation_block_invoke+0x158