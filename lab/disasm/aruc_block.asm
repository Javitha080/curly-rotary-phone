0x10030aef4: pacibsp  
0x10030aef8: sub      sp, sp, #0xb0
0x10030aefc: stp      x28, x27, [sp, #0x50]
0x10030af00: stp      x26, x25, [sp, #0x60]
0x10030af04: stp      x24, x23, [sp, #0x70]
0x10030af08: stp      x22, x21, [sp, #0x80]
0x10030af0c: stp      x20, x19, [sp, #0x90]
0x10030af10: stp      x29, x30, [sp, #0xa0]
0x10030af14: add      x29, sp, #0xa0
0x10030af18: mov      x19, x0
0x10030af1c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10030af20: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10030af24: ldr      x8, [x8]
0x10030af28: str      x8, [sp, #0x48]
0x10030af2c: ldp      x21, x0, [x0, #0x20]
0x10030af30: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x3c
0x10030af34: mov      x20, x0
0x10030af38: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10030af3c: add      x8, x8, #0x6a8  ; c@"(E?"
0x10030af40: ldr      x8, [x8]  ; -> cf@"UseEnhancedValidation"
0x10030af44: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x10030af48: ldr      x9, [x9, #0x198]  ; -> __mh_execute_header+0x19a
0x10030af4c: adrp     x10, #0x1003d1000  ; page 0x1003d1000
0x10030af50: add      x10, x10, #0x6b0  ; c@"HE?"
0x10030af54: ldr      x10, [x10]  ; -> cf@"SkipUCRTValidation"
0x10030af58: stp      x8, x10, [sp, #0x18]
0x10030af5c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10030af60: add      x8, x8, #0x6b8  ; c@"hE?"
0x10030af64: stp      x9, x9, [sp, #0x30]
0x10030af68: ldr      x8, [x8]  ; -> cf@"SkipActivationRandomnessCheck"
0x10030af6c: str      x8, [sp, #0x28]
0x10030af70: str      x9, [sp, #0x40]
0x10030af74: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10030af78: ldr      x22, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x10030af7c: mov      x0, x21
0x10030af80: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x8c
0x10030af84: mov      x23, x0
0x10030af88: add      x2, sp, #0x30
0x10030af8c: add      x3, sp, #0x18
0x10030af90: mov      x0, x22
0x10030af94: mov      w4, #3
0x10030af98: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0xa4
0x10030af9c: mov      x29, x29
0x10030afa0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0xac
0x10030afa4: mov      x21, x0
0x10030afa8: str      xzr, [sp, #8]
0x10030afac: add      x3, sp, #8
0x10030afb0: mov      x0, x23
0x10030afb4: mov      x1, x20
0x10030afb8: mov      x2, x21
0x10030afbc: bl       #0x100325068  ; _verify_activation_record+0x0  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0xc8
0x10030afc0: mov      x24, x0
0x10030afc4: mov      x0, x23
0x10030afc8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0xd4
0x10030afcc: ldr      x0, [sp, #8]
0x10030afd0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0xdc
0x10030afd4: mov      x22, x0
0x10030afd8: sub      x8, x24, #1
0x10030afdc: adrp     x26, #0x1003d1000  ; page 0x1003d1000
0x10030afe0: add      x26, x26, #0x120  ; _MobileActivationErrorDomain+0x0
0x10030afe4: cmp      x8, #2
0x10030afe8: b.hs     #0x10030b058
0x10030afec: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10030aff0: add      x8, x8, #0xa28  ; _kMAUniqueDeviceCertificate+0x0
0x10030aff4: ldr      x2, [x8]  ; -> cf@"UniqueDeviceCertificate"
0x10030aff8: mov      x0, x20
0x10030affc: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x108
0x10030b000: mov      x29, x29
0x10030b004: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x110
0x10030b008: mov      x23, x0
0x10030b00c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x118
0x10030b010: cbz      x23, #0x10030b07c
0x10030b014: str      xzr, [sp, #0x10]
0x10030b018: add      x1, sp, #0x10
0x10030b01c: mov      x0, x20
0x10030b020: bl       #0x100323e34  ; _extract_account_token+0x0  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x12c
0x10030b024: mov      x29, x29
0x10030b028: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x134
0x10030b02c: mov      x23, x0
0x10030b030: ldr      x0, [sp, #0x10]
0x10030b034: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x140
0x10030b038: mov      x24, x0
0x10030b03c: cbz      x23, #0x10030b25c
0x10030b040: mov      x0, x23
0x10030b044: bl       #0x1002f1d90  ; _account_token_product_type_valid+0x0  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x150
0x10030b048: tbz      w0, #0, #0x10030b280
0x10030b04c: mov      w27, #1
0x10030b050: mov      x25, x22
0x10030b054: b        #0x10030b2c8
0x10030b058: ldr      x2, [x26]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10030b05c: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x10030b060: add      x0, x0, #0x29  ; c@"activationRecordIsValid"
0x10030b064: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x10030b068: add      x5, x5, #0x68  ; cf@"Failed verify activation record."
0x10030b06c: mov      w1, #0x88a
0x10030b070: mov      x3, #-1
0x10030b074: mov      x4, x22
0x10030b078: b        #0x10030b09c
0x10030b07c: ldr      x2, [x26]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10030b080: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x10030b084: add      x0, x0, #0x29  ; c@"activationRecordIsValid"
0x10030b088: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x10030b08c: add      x5, x5, #0x88  ; cf@"Activation record missing UCRT."
0x10030b090: mov      w1, #0x890
0x10030b094: mov      x3, #-1
0x10030b098: mov      x4, #0
0x10030b09c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x1a8
0x10030b0a0: mov      x29, x29
0x10030b0a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x1b0
0x10030b0a8: mov      x23, x0
0x10030b0ac: mov      x0, x22
0x10030b0b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x1bc
0x10030b0b4: mov      x0, x23
0x10030b0b8: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x1c4
0x10030b0bc: mov      w22, #0
0x10030b0c0: mov      x24, x23
0x10030b0c4: mov      x0, x21
0x10030b0c8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x1d4
0x10030b0cc: mov      x0, x24
0x10030b0d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x1dc
0x10030b0d4: mov      x0, x20
0x10030b0d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x1e4
0x10030b0dc: mov      x0, x23
0x10030b0e0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x1ec
0x10030b0e4: mov      x21, x0
0x10030b0e8: tbz      w22, #0, #0x10030b0f4
0x10030b0ec: mov      x20, #0
0x10030b0f0: b        #0x10030b124
0x10030b0f4: ldr      x2, [x26]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10030b0f8: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x10030b0fc: add      x0, x0, #0xf73  ; c@"activationRecordAndUCRTIsValidWithCompletion_block_invoke"
0x10030b100: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x10030b104: add      x5, x5, #0x408  ; cf@"Failed to validate activation record."
0x10030b108: mov      w1, #0x8be
0x10030b10c: mov      x3, #-1
0x10030b110: mov      x4, x21
0x10030b114: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x220
0x10030b118: mov      x29, x29
0x10030b11c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x228
0x10030b120: mov      x20, x0
0x10030b124: ldr      x8, [x19, #0x48]
0x10030b128: ldr      x8, [x8, #8]  ; -> cf@"ActivationInfoXML"
0x10030b12c: ldr      x0, [x8, #0x18]  ; -> __mh_execute_header+0x11
0x10030b130: cbz      x0, #0x10030b16c
0x10030b134: ldr      x1, [x19, #0x30]
0x10030b138: cbz      x1, #0x10030b16c
0x10030b13c: str      x21, [sp]
0x10030b140: mov      x2, sp
0x10030b144: bl       #0x1002e081c  ; _validate_ucrt_with_uik_pub_key_data+0x0  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x250
0x10030b148: mov      x22, x0
0x10030b14c: ldr      x0, [sp]
0x10030b150: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x25c
0x10030b154: mov      x23, x0
0x10030b158: mov      x0, x21
0x10030b15c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x268
0x10030b160: tbz      w22, #0, #0x10030b1a0
0x10030b164: mov      x22, #0
0x10030b168: b        #0x10030b1d0
0x10030b16c: ldr      x2, [x26]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10030b170: ldr      x4, [x19, #0x38]
0x10030b174: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x10030b178: add      x0, x0, #0xf73  ; c@"activationRecordAndUCRTIsValidWithCompletion_block_invoke"
0x10030b17c: adrp     x5, #0x1003f1000  ; page 0x1003f1000