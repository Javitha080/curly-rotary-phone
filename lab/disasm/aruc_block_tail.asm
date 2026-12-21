0x10030b180: add      x5, x5, #8
0x10030b184: mov      w1, #0x8c2
0x10030b188: mov      x3, #-2
0x10030b18c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x298
0x10030b190: mov      x29, x29
0x10030b194: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x2a0
0x10030b198: mov      x22, x0
0x10030b19c: b        #0x10030b1d4
0x10030b1a0: ldr      x2, [x26]
0x10030b1a4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x10030b1a8: add      x0, x0, #0xf73  ; c@"activationRecordAndUCRTIsValidWithCompletion_block_invoke"
0x10030b1ac: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x10030b1b0: add      x5, x5, #0x28  ; cf@"Failed to validate UCRT with UIK."
0x10030b1b4: mov      w1, #0x8c4
0x10030b1b8: mov      x3, #-1
0x10030b1bc: mov      x4, x23
0x10030b1c0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x2cc
0x10030b1c4: mov      x29, x29
0x10030b1c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x2d4
0x10030b1cc: mov      x22, x0
0x10030b1d0: mov      x21, x23
0x10030b1d4: ldr      x8, [x19, #0x48]
0x10030b1d8: ldr      x8, [x8, #8]
0x10030b1dc: ldr      x0, [x8, #0x18]
0x10030b1e0: cbz      x0, #0x10030b1f0
0x10030b1e4: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x2f0
0x10030b1e8: ldr      x8, [x19, #0x48]
0x10030b1ec: ldr      x8, [x8, #8]
0x10030b1f0: str      xzr, [x8, #0x18]
0x10030b1f4: ldr      x0, [x19, #0x40]
0x10030b1f8: mov      x8, x0
0x10030b1fc: ldr      x9, [x8, #0x10]!
0x10030b200: mov      x1, x20
0x10030b204: mov      x2, x22
0x10030b208: blraa    x9, x8
0x10030b20c: mov      x0, x21
0x10030b210: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x31c
0x10030b214: mov      x0, x22
0x10030b218: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x324
0x10030b21c: mov      x0, x20
0x10030b220: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x32c
0x10030b224: ldr      x8, [sp, #0x48]
0x10030b228: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x10030b22c: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10030b230: ldr      x9, [x9]
0x10030b234: cmp      x9, x8
0x10030b238: b.ne     #0x10030b334
0x10030b23c: ldp      x29, x30, [sp, #0xa0]
0x10030b240: ldp      x20, x19, [sp, #0x90]
0x10030b244: ldp      x22, x21, [sp, #0x80]
0x10030b248: ldp      x24, x23, [sp, #0x70]
0x10030b24c: ldp      x26, x25, [sp, #0x60]
0x10030b250: ldp      x28, x27, [sp, #0x50]
0x10030b254: add      sp, sp, #0xb0
0x10030b258: retab    
0x10030b25c: ldr      x2, [x26]
0x10030b260: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x10030b264: add      x0, x0, #0xaa  ; c@"activationRecordProductTypeIsValid"
0x10030b268: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x10030b26c: add      x5, x5, #0xc8  ; cf@"Failed to extract account token."
0x10030b270: mov      w1, #0x867
0x10030b274: mov      x3, #-1
0x10030b278: mov      x4, x24
0x10030b27c: b        #0x10030b2a0
0x10030b280: ldr      x2, [x26]
0x10030b284: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x10030b288: add      x0, x0, #0xaa  ; c@"activationRecordProductTypeIsValid"
0x10030b28c: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x10030b290: add      x5, x5, #0xe8  ; cf@"Account token product type inconsistency detected."
0x10030b294: mov      w1, #0x86d
0x10030b298: mov      x3, #-1
0x10030b29c: mov      x4, #0
0x10030b2a0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x3ac
0x10030b2a4: mov      x29, x29
0x10030b2a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x3b4
0x10030b2ac: mov      x25, x0
0x10030b2b0: mov      x0, x24
0x10030b2b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x3c0
0x10030b2b8: mov      x0, x25
0x10030b2bc: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x3c8
0x10030b2c0: mov      w27, #0
0x10030b2c4: mov      x24, x25
0x10030b2c8: mov      x0, x24
0x10030b2cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x3d8
0x10030b2d0: mov      x0, x23
0x10030b2d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x3e0
0x10030b2d8: mov      x0, x25
0x10030b2dc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x3e8
0x10030b2e0: mov      x24, x0
0x10030b2e4: mov      x0, x22
0x10030b2e8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x3f4
0x10030b2ec: tbz      w27, #0, #0x10030b2fc
0x10030b2f0: mov      x23, #0
0x10030b2f4: mov      w22, #1
0x10030b2f8: b        #0x10030b0c4
0x10030b2fc: ldr      x2, [x26]
0x10030b300: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x10030b304: add      x0, x0, #0x29  ; c@"activationRecordIsValid"
0x10030b308: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x10030b30c: add      x5, x5, #0xa8  ; cf@"Activation record product type invalid."
0x10030b310: mov      w1, #0x896
0x10030b314: mov      x3, #-1
0x10030b318: mov      x4, x24
0x10030b31c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x428
0x10030b320: mov      x29, x29
0x10030b324: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x430
0x10030b328: mov      x23, x0
0x10030b32c: mov      x22, x24
0x10030b330: b        #0x10030b0ac
0x10030b334: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x440
0x10030b338: pacibsp  
0x10030b33c: stp      x20, x19, [sp, #-0x20]!
0x10030b340: stp      x29, x30, [sp, #0x10]
0x10030b344: add      x29, sp, #0x10
0x10030b348: mov      x19, x1
0x10030b34c: mov      x20, x0
0x10030b350: ldr      x0, [x1, #0x20]
0x10030b354: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64b72r+0x1c
0x10030b358: ldr      x0, [x19, #0x28]
0x10030b35c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64b72r+0x24
0x10030b360: ldr      x0, [x19, #0x30]
0x10030b364: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64b72r+0x2c
0x10030b368: ldr      x0, [x19, #0x38]
0x10030b36c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64b72r+0x34
0x10030b370: ldr      x1, [x19, #0x40]
0x10030b374: add      x0, x20, #0x40  ; c@"ion record missing UCRT."
0x10030b378: mov      w2, #7
0x10030b37c: bl       #0x10034e74c  ; __merge_dict_cb.cold.1+0x58c  ; ___copy_helper_block_e8_32s40s48s56s64b72r+0x44
0x10030b380: ldr      x1, [x19, #0x48]
0x10030b384: add      x0, x20, #0x48  ; c@"rd missing UCRT."
0x10030b388: mov      w2, #8
0x10030b38c: ldp      x29, x30, [sp, #0x10]
0x10030b390: ldp      x20, x19, [sp], #0x20
0x10030b394: autibsp  
0x10030b398: eor      x16, x30, x30, lsl #1
0x10030b39c: tbz      x16, #0x3e, #0x10030b3a4
0x10030b3a0: brk      #0xc471
0x10030b3a4: b        #0x10034e74c
0x10030b3a8: pacibsp  
0x10030b3ac: stp      x20, x19, [sp, #-0x20]!
0x10030b3b0: stp      x29, x30, [sp, #0x10]
0x10030b3b4: add      x29, sp, #0x10
0x10030b3b8: mov      x19, x0
0x10030b3bc: ldr      x0, [x0, #0x48]
0x10030b3c0: mov      w1, #8
0x10030b3c4: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___destroy_helper_block_e8_32s40s48s56s64s72r+0x1c
0x10030b3c8: ldr      x0, [x19, #0x40]
0x10030b3cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72r+0x24
0x10030b3d0: ldr      x0, [x19, #0x38]
0x10030b3d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72r+0x2c
0x10030b3d8: ldr      x0, [x19, #0x30]
0x10030b3dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72r+0x34
0x10030b3e0: ldr      x0, [x19, #0x28]
0x10030b3e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72r+0x3c
0x10030b3e8: ldr      x0, [x19, #0x20]
0x10030b3ec: ldp      x29, x30, [sp, #0x10]
0x10030b3f0: ldp      x20, x19, [sp], #0x20
0x10030b3f4: autibsp  
0x10030b3f8: eor      x16, x30, x30, lsl #1
0x10030b3fc: tbz      x16, #0x3e, #0x10030b404
0x10030b400: brk      #0xc471
0x10030b404: b        #0x10034f00c
0x10030b408: pacibsp  
0x10030b40c: sub      sp, sp, #0x70
0x10030b410: stp      x20, x19, [sp, #0x50]
0x10030b414: stp      x29, x30, [sp, #0x60]
0x10030b418: add      x29, sp, #0x60
0x10030b41c: mov      x19, x0
0x10030b420: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10030b424: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10030b428: ldr      x8, [x8]
0x10030b42c: stur     x8, [x29, #-0x18]
0x10030b430: str      xzr, [sp]
0x10030b434: adrp     x20, #0x100400000  ; page 0x100400000
0x10030b438: ldr      x8, [x20, #0xc50]  ; -> __mh_execute_header+0x0
0x10030b43c: cbnz     x8, #0x10030b4b4
0x10030b440: add      x8, sp, #8
0x10030b444: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x10030b448: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x10030b44c: mov      x17, x8
0x10030b450: movk     x17, #0x6ae1, lsl #48
0x10030b454: pacda    x16, x17
0x10030b458: str      x16, [sp, #8]
0x10030b45c: adrp     x9, #0x100355000  ; page 0x100355000