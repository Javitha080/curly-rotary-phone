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
0x1002fcb60: cbz      w0, #0x1002fcb94
0x1002fcb64: ldr      x0, [x21, #0x20]
0x1002fcb68: str      x20, [sp]
0x1002fcb6c: adrp     x3, #0x1003b8000  ; page 0x1003b8000
0x1002fcb70: add      x3, x3, #0xcc1  ; c@"dealwith_activation_block_invoke"
0x1002fcb74: adrp     x6, #0x1003ec000  ; page 0x1003ec000
0x1002fcb78: add      x6, x6, #0x588  ; cf@"%@"
0x1002fcb7c: mov      w1, #0x22
0x1002fcb80: mov      x2, #-1
0x1002fcb84: mov      w4, #0xf27
0x1002fcb88: mov      x5, #0
0x1002fcb8c: bl       #0x10030dbb0  ; _writeSplunkLog+0x0  ; ___dealwith_activation_block_invoke+0x188
0x1002fcb90: b        #0x1002fcb98
0x1002fcb94: cbz      w24, #0x1002fcc30
0x1002fcb98: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fcb9c: add      x0, x0, #0xcc1  ; c@"dealwith_activation_block_invoke"
0x1002fcba0: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002fcba4: add      x2, x2, #0x1c8  ; cf@"Deactivating device..."
0x1002fcba8: mov      w1, #1
0x1002fcbac: bl       #0x1002d7aec  ; _maLog+0x0  ; ___dealwith_activation_block_invoke+0x1a8
0x1002fcbb0: bl       #0x100005e00  ; _copyMobileActivationSerialQueue+0x0  ; ___dealwith_activation_block_invoke+0x1ac
0x1002fcbb4: mov      x29, x29
0x1002fcbb8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___dealwith_activation_block_invoke+0x1b4
0x1002fcbbc: mov      x22, x0
0x1002fcbc0: add      x8, sp, #8
0x1002fcbc4: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002fcbc8: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002fcbcc: mov      x17, x8
0x1002fcbd0: movk     x17, #0x6ae1, lsl #48
0x1002fcbd4: pacda    x16, x17
0x1002fcbd8: str      x16, [sp, #8]
0x1002fcbdc: adrp     x9, #0x100353000  ; page 0x100353000
0x1002fcbe0: ldr      d0, [x9, #0x8a0]
0x1002fcbe4: str      d0, [sp, #0x10]
0x1002fcbe8: add      x8, x8, #0x10
0x1002fcbec: adrp     x16, #0x1002fc000  ; page 0x1002fc000
0x1002fcbf0: add      x16, x16, #0xc74  ; ___dealwith_activation_block_invoke_2+0x0
0x1002fcbf4: pacia    x16, x8
0x1002fcbf8: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002fcbfc: add      x8, x8, #0x40  ; ___block_descriptor_40_e8_32s_e5_v8?0l+0x0
0x1002fcc00: stp      x16, x8, [sp, #0x18]
0x1002fcc04: ldr      x0, [x21, #0x20]
0x1002fcc08: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___dealwith_activation_block_invoke+0x204
0x1002fcc0c: str      x0, [sp, #0x28]
0x1002fcc10: add      x1, sp, #8
0x1002fcc14: mov      x0, x22
0x1002fcc18: bl       #0x10034ec8c  ; __merge_dict_cb.cold.1+0xacc  ; ___dealwith_activation_block_invoke+0x214
0x1002fcc1c: mov      x0, x22
0x1002fcc20: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x21c
0x1002fcc24: ldr      x0, [sp, #0x28]
0x1002fcc28: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x224
0x1002fcc2c: b        #0x1002fcc4c
0x1002fcc30: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fcc34: add      x8, x8, #0x908  ; _kMAEnhancedActivationValidationBootSessionUUID+0x0
0x1002fcc38: ldr      x2, [x8]  ; -> cf@"EnhancedActivationValidationBootSessionUUID"
0x1002fcc3c: ldp      x0, x3, [x21, #0x20]
0x1002fcc40: mov      x1, #0
0x1002fcc44: mov      w4, #1
0x1002fcc48: bl       #0x1002e1788  ; _data_ark_set+0x0  ; ___dealwith_activation_block_invoke+0x244
0x1002fcc4c: mov      x0, x20
0x1002fcc50: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x24c
0x1002fcc54: mov      x0, x19
0x1002fcc58: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x254
0x1002fcc5c: ldp      x29, x30, [sp, #0x60]
0x1002fcc60: ldp      x20, x19, [sp, #0x50]
0x1002fcc64: ldp      x22, x21, [sp, #0x40]
0x1002fcc68: ldp      x24, x23, [sp, #0x30]
0x1002fcc6c: add      sp, sp, #0x70
0x1002fcc70: retab    
0x1002fcc74: ldr      x0, [x0, #0x20]
0x1002fcc78: mov      w1, #1
0x1002fcc7c: b        #0x1002fc178
0x1002fcc80: pacibsp  
0x1002fcc84: stp      x20, x19, [sp, #-0x20]!
0x1002fcc88: stp      x29, x30, [sp, #0x10]
0x1002fcc8c: add      x29, sp, #0x10
0x1002fcc90: mov      x19, x1
0x1002fcc94: mov      x20, x0
0x1002fcc98: ldr      x0, [x1, #0x20]
0x1002fcc9c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48r+0x1c
0x1002fcca0: ldr      x0, [x19, #0x28]
0x1002fcca4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48r+0x24
0x1002fcca8: ldr      x1, [x19, #0x30]
0x1002fccac: add      x0, x20, #0x30
0x1002fccb0: mov      w2, #8
0x1002fccb4: ldp      x29, x30, [sp, #0x10]
0x1002fccb8: ldp      x20, x19, [sp], #0x20
0x1002fccbc: autibsp  
0x1002fccc0: eor      x16, x30, x30, lsl #1
0x1002fccc4: tbz      x16, #0x3e, #0x1002fcccc
0x1002fccc8: brk      #0xc471
0x1002fcccc: b        #0x10034e74c
0x1002fccd0: pacibsp  
0x1002fccd4: stp      x20, x19, [sp, #-0x20]!
0x1002fccd8: stp      x29, x30, [sp, #0x10]
0x1002fccdc: add      x29, sp, #0x10
0x1002fcce0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fcce4: add      x8, x8, #0x668  ; c@"hD?"
0x1002fcce8: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x1002fccec: mov      x1, #0
0x1002fccf0: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _is_temporal_activation+0x20
0x1002fccf4: mov      x29, x29
0x1002fccf8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _is_temporal_activation+0x28
0x1002fccfc: mov      x19, x0
0x1002fcd00: bl       #0x100002480  ; _isNSString+0x0  ; _is_temporal_activation+0x30
0x1002fcd04: mov      x29, x29
0x1002fcd08: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _is_temporal_activation+0x38
0x1002fcd0c: mov      x20, x0
0x1002fcd10: mov      x0, x19
0x1002fcd14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _is_temporal_activation+0x44
0x1002fcd18: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fcd1c: add      x8, x8, #0x350  ; _kMAActivationStateFactoryActivated+0x0
0x1002fcd20: ldr      x2, [x8]  ; -> cf@"FactoryActivated"
0x1002fcd24: mov      x0, x20
0x1002fcd28: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _is_temporal_activation+0x58
0x1002fcd2c: mov      x19, x0
0x1002fcd30: mov      x0, x20
0x1002fcd34: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _is_temporal_activation+0x64
0x1002fcd38: mov      x0, x19
0x1002fcd3c: ldp      x29, x30, [sp, #0x10]
0x1002fcd40: ldp      x20, x19, [sp], #0x20
0x1002fcd44: retab    
0x1002fcd48: mov      w0, #1
0x1002fcd4c: ret      
0x1002fcd50: pacibsp  
0x1002fcd54: sub      sp, sp, #0x50
0x1002fcd58: stp      x22, x21, [sp, #0x20]
0x1002fcd5c: stp      x20, x19, [sp, #0x30]
0x1002fcd60: stp      x29, x30, [sp, #0x40]
0x1002fcd64: add      x29, sp, #0x40
0x1002fcd68: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _delete_an_item+0x18
0x1002fcd6c: mov      x19, x0
0x1002fcd70: adrp     x22, #0x1003fb000  ; page 0x1003fb000
0x1002fcd74: ldr      x0, [x22, #0x220]  ; -> c@"list"
0x1002fcd78: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _delete_an_item+0x28
0x1002fcd7c: mov      x29, x29
0x1002fcd80: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _delete_an_item+0x30
0x1002fcd84: mov      x20, x0
0x1002fcd88: mov      x2, x19
0x1002fcd8c: bl       #0x100350680  ; objc_msgSend$fileExistsAtPath:  ; _delete_an_item+0x3c
0x1002fcd90: mov      x21, x0
0x1002fcd94: mov      x0, x20
0x1002fcd98: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0x48
0x1002fcd9c: cbz      w21, #0x1002fce14
0x1002fcda0: ldr      x0, [x22, #0x220]  ; -> c@"list"
0x1002fcda4: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _delete_an_item+0x54
0x1002fcda8: mov      x29, x29
0x1002fcdac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _delete_an_item+0x5c
0x1002fcdb0: mov      x21, x0
0x1002fcdb4: str      xzr, [sp, #0x18]
0x1002fcdb8: add      x3, sp, #0x18
0x1002fcdbc: mov      x2, x19
0x1002fcdc0: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _delete_an_item+0x70
0x1002fcdc4: mov      x22, x0
0x1002fcdc8: ldr      x0, [sp, #0x18]
0x1002fcdcc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _delete_an_item+0x7c
0x1002fcdd0: mov      x20, x0
0x1002fcdd4: mov      x0, x21
0x1002fcdd8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0x88
0x1002fcddc: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x1002fcde0: add      x0, x0, #0x121  ; c@"delete_an_item"
0x1002fcde4: tbz      w22, #0, #0x1002fcdf8
0x1002fcde8: str      x19, [sp]
0x1002fcdec: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x1002fcdf0: add      x2, x2, #0x108  ; cf@"Successfully deleted %@"
0x1002fcdf4: b        #0x1002fce04
0x1002fcdf8: stp      x19, x20, [sp]
0x1002fcdfc: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002fce00: add      x2, x2, #0x8a8  ; cf@"Failed to delete %@: %@"
0x1002fce04: mov      w1, #0
0x1002fce08: bl       #0x1002d7aec  ; _maLog+0x0  ; _delete_an_item+0xb8
0x1002fce0c: mov      x0, x20
0x1002fce10: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0xc0
0x1002fce14: mov      x0, x19
0x1002fce18: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0xc8
0x1002fce1c: ldp      x29, x30, [sp, #0x40]
0x1002fce20: ldp      x20, x19, [sp, #0x30]
0x1002fce24: ldp      x22, x21, [sp, #0x20]
0x1002fce28: add      sp, sp, #0x50
0x1002fce2c: retab    
0x1002fce30: pacibsp  
0x1002fce34: stp      x28, x27, [sp, #-0x60]!
0x1002fce38: stp      x26, x25, [sp, #0x10]
0x1002fce3c: stp      x24, x23, [sp, #0x20]
0x1002fce40: stp      x22, x21, [sp, #0x30]
0x1002fce44: stp      x20, x19, [sp, #0x40]
0x1002fce48: stp      x29, x30, [sp, #0x50]
0x1002fce4c: add      x29, sp, #0x50
0x1002fce50: sub      sp, sp, #0x1b0
0x1002fce54: str      x3, [sp, #0x40]
0x1002fce58: mov      x20, x2
0x1002fce5c: mov      x21, x1
0x1002fce60: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fce64: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002fce68: ldr      x8, [x8]
0x1002fce6c: stur     x8, [x29, #-0x60]
0x1002fce70: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x40
0x1002fce74: mov      x19, x0
0x1002fce78: mov      x0, x21
0x1002fce7c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x4c
0x1002fce80: mov      x21, x0
0x1002fce84: mov      x0, x20
0x1002fce88: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x58
0x1002fce8c: adrp     x25, #0x1003d1000  ; page 0x1003d1000
0x1002fce90: add      x25, x25, #0x668  ; c@"hD?"
0x1002fce94: stp      x0, x21, [sp, #0x70]
0x1002fce98: cbz      x19, #0x1002fcfb4
0x1002fce9c: cbz      x21, #0x1002fcfb4
0x1002fcea0: mov      x20, x0
0x1002fcea4: str      x19, [sp, #0x60]
0x1002fcea8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fceac: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x1002fceb0: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _handle_activate+0x80
0x1002fceb4: mov      x27, x0
0x1002fceb8: cbz      x0, #0x1002fd028
0x1002fcebc: cbz      x20, #0x1002fcecc
0x1002fcec0: mov      x0, x27
0x1002fcec4: mov      x2, x20
0x1002fcec8: bl       #0x10034f780  ; objc_msgSend$addEntriesFromDictionary:  ; _handle_activate+0x98
0x1002fcecc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fced0: add      x8, x8, #0x618  ; c@"hC?"
0x1002fced4: ldr      x2, [x8]  ; -> cf@"ActivationRecord"
0x1002fced8: mov      x0, x21
0x1002fcedc: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_activate+0xac
0x1002fcee0: mov      x29, x29
0x1002fcee4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0xb4
0x1002fcee8: mov      x24, x0
0x1002fceec: bl       #0x10033a108  ; _isNSDictionary+0x0  ; _handle_activate+0xbc
0x1002fcef0: mov      x29, x29
0x1002fcef4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0xc4
0x1002fcef8: mov      x20, x0
0x1002fcefc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xcc
0x1002fcf00: stp      x27, x24, [sp, #0xb0]
0x1002fcf04: cbz      x20, #0x1002fd084
0x1002fcf08: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _handle_activate+0xd8
0x1002fcf0c: adrp     x26, #0x1003d1000  ; page 0x1003d1000
0x1002fcf10: add      x26, x26, #0x698  ; _kMAUseQACertificates+0x0
0x1002fcf14: cbz      w0, #0x1002fd0e4
0x1002fcf18: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fcf1c: ldr      x0, [x8, #0x180]  ; -> __mh_execute_header+0x197
0x1002fcf20: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _handle_activate+0xf0
0x1002fcf24: mov      x20, x0
0x1002fcf28: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fcf2c: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x1002fcf30: ldr      x2, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x1002fcf34: bl       #0x100351620  ; objc_msgSend$persistentDomainForName:  ; _handle_activate+0x104
0x1002fcf38: mov      x29, x29
0x1002fcf3c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x10c
0x1002fcf40: mov      x19, x0
0x1002fcf44: mov      x0, x20
0x1002fcf48: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x118
0x1002fcf4c: ldr      x20, [x26]  ; -> cf@"UseQACertificates"
0x1002fcf50: mov      x0, x19
0x1002fcf54: mov      x2, x20
0x1002fcf58: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_activate+0x128
0x1002fcf5c: mov      x29, x29
0x1002fcf60: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x130
0x1002fcf64: mov      x21, x0
0x1002fcf68: bl       #0x10000240c  ; _isNSNumber+0x0  ; _handle_activate+0x138
0x1002fcf6c: mov      x29, x29
0x1002fcf70: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x140
0x1002fcf74: mov      x22, x0
0x1002fcf78: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x148
0x1002fcf7c: mov      x0, x21
0x1002fcf80: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x150
0x1002fcf84: cbz      x22, #0x1002fd0f4
0x1002fcf88: mov      x0, x19
0x1002fcf8c: mov      x2, x20
0x1002fcf90: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_activate+0x160
0x1002fcf94: mov      x29, x29
0x1002fcf98: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x168
0x1002fcf9c: mov      x21, x0
0x1002fcfa0: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _handle_activate+0x170
0x1002fcfa4: mov      x20, x0
0x1002fcfa8: mov      x0, x21
0x1002fcfac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x17c
0x1002fcfb0: b        #0x1002fd0f8
0x1002fcfb4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fcfb8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fcfbc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fcfc0: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fcfc4: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fcfc8: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002fcfcc: add      x5, x5, #0xea8  ; cf@"Invalid input(s)."
0x1002fcfd0: mov      w1, #0xfb4
0x1002fcfd4: mov      x3, #-2
0x1002fcfd8: mov      x4, #0
0x1002fcfdc: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x1ac
0x1002fcfe0: mov      x29, x29
0x1002fcfe4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x1b4
0x1002fcfe8: mov      x22, x0
0x1002fcfec: stp      xzr, xzr, [sp, #0xb0]
0x1002fcff0: stp      xzr, xzr, [sp, #0xa0]
0x1002fcff4: stp      xzr, xzr, [sp, #0x50]
0x1002fcff8: mov      x27, #0
0x1002fcffc: mov      x23, #0
0x1002fd000: mov      x28, #0
0x1002fd004: str      xzr, [sp, #0x68]
0x1002fd008: mov      x26, #0
0x1002fd00c: mov      x20, #0
0x1002fd010: mov      x24, #0
0x1002fd014: str      xzr, [sp, #0x98]
0x1002fd018: stp      xzr, xzr, [sp, #0x80]
0x1002fd01c: str      xzr, [sp, #0x90]
0x1002fd020: mov      x21, #0
0x1002fd024: b        #0x1002fd7b4
0x1002fd028: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fd02c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fd030: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fd034: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fd038: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fd03c: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002fd040: add      x5, x5, #0x948  ; cf@"Failed to allocate dictionary."
0x1002fd044: mov      w1, #0xfba
0x1002fd048: mov      x3, #-1
0x1002fd04c: mov      x4, #0
0x1002fd050: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x220
0x1002fd054: mov      x29, x29
0x1002fd058: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x228
0x1002fd05c: mov      x22, x0
0x1002fd060: stp      xzr, xzr, [sp, #0xb0]
0x1002fd064: stp      xzr, xzr, [sp, #0xa0]
0x1002fd068: stp      xzr, xzr, [sp, #0x50]
0x1002fd06c: mov      x23, #0
0x1002fd070: mov      x28, #0
0x1002fd074: str      xzr, [sp, #0x68]
0x1002fd078: mov      x26, #0
0x1002fd07c: mov      x20, #0