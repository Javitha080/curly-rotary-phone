0x10032cdc4: pacibsp  
0x10032cdc8: sub      sp, sp, #0xc0
0x10032cdcc: stp      x28, x27, [sp, #0x60]
0x10032cdd0: stp      x26, x25, [sp, #0x70]
0x10032cdd4: stp      x24, x23, [sp, #0x80]
0x10032cdd8: stp      x22, x21, [sp, #0x90]
0x10032cddc: stp      x20, x19, [sp, #0xa0]
0x10032cde0: stp      x29, x30, [sp, #0xb0]
0x10032cde4: add      x29, sp, #0xb0
0x10032cde8: mov      x20, x3
0x10032cdec: mov      x22, x0
0x10032cdf0: mov      x0, x2
0x10032cdf4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x30
0x10032cdf8: mov      x19, x0
0x10032cdfc: mov      x0, x20
0x10032ce00: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x3c
0x10032ce04: mov      x20, x0
0x10032ce08: mov      x0, x22
0x10032ce0c: bl       #0x10034fb00  ; objc_msgSend$callingProcessName  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x48
0x10032ce10: mov      x29, x29
0x10032ce14: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x50
0x10032ce18: mov      x21, x0
0x10032ce1c: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x58
0x10032ce20: mov      x29, x29
0x10032ce24: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x60
0x10032ce28: mov      x23, x0
0x10032ce2c: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x68
0x10032ce30: mov      x24, x0
0x10032ce34: mov      x0, x23
0x10032ce38: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x74
0x10032ce3c: cbz      w24, #0x10032cf38
0x10032ce40: mov      x23, #-0x1111111111111112
0x10032ce44: movk     x23, #0xb2b2, lsl #16
0x10032ce48: movk     x23, #0xb0b5, lsl #32
0x10032ce4c: cmp      x20, x23
0x10032ce50: b.eq     #0x10032ce78
0x10032ce54: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x90
0x10032ce58: mov      x29, x29
0x10032ce5c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x98
0x10032ce60: mov      x24, x0
0x10032ce64: mov      x1, x20
0x10032ce68: bl       #0x10034f12c  ; __merge_dict_cb.cold.1+0xf6c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0xa4
0x10032ce6c: mov      x23, x0
0x10032ce70: mov      x0, x24
0x10032ce74: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0xb0
0x10032ce78: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0xb4
0x10032ce7c: mov      x29, x29
0x10032ce80: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0xbc
0x10032ce84: mov      x24, x0
0x10032ce88: sub      x8, x23, #1
0x10032ce8c: cmn      x8, #3
0x10032ce90: b.hi     #0x10032ced4
0x10032ce94: mov      x0, x24
0x10032ce98: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0xd4
0x10032ce9c: cbz      w0, #0x10032ced4
0x10032cea0: strh     wzr, [sp, #0x50]
0x10032cea4: adrp     x0, #0x100000000  ; page 0x100000000
0x10032cea8: add      x0, x0, #0  ; __mh_execute_header+0x0
0x10032ceac: adrp     x4, #0x1003c8000  ; page 0x1003c8000
0x10032ceb0: add      x4, x4, #0x263  ; c@"HandleActivationInfoLegacyXPC"
0x10032ceb4: adrp     x5, #0x1003c8000  ; page 0x1003c8000
0x10032ceb8: add      x5, x5, #0x1ec  ; c@" enableTelemetry=YES "
0x10032cebc: add      x6, sp, #0x50
0x10032cec0: mov      x1, x24
0x10032cec4: mov      w2, #1
0x10032cec8: mov      x3, x23
0x10032cecc: mov      w7, #2
0x10032ced0: bl       #0x10034e87c  ; __merge_dict_cb.cold.1+0x6bc  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x10c
0x10032ced4: mov      x0, x24
0x10032ced8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x114
0x10032cedc: add      x8, sp, #0x20
0x10032cee0: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x10032cee4: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x10032cee8: mov      x17, x8
0x10032ceec: movk     x17, #0x6ae1, lsl #48
0x10032cef0: pacda    x16, x17
0x10032cef4: str      x16, [sp, #0x20]
0x10032cef8: adrp     x9, #0x100353000  ; page 0x100353000
0x10032cefc: ldr      d0, [x9, #0x8a0]
0x10032cf00: str      d0, [sp, #0x28]
0x10032cf04: add      x8, x8, #0x10
0x10032cf08: adrp     x9, #0x1003d2000  ; page 0x1003d2000
0x10032cf0c: add      x9, x9, #0x278  ; ___block_descriptor_48_e8_32bs_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x10032cf10: adrp     x16, #0x10032d000  ; page 0x10032d000
0x10032cf14: add      x16, x16, #0x3a4  ; ___67-[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]_block_invoke+0x0
0x10032cf18: pacia    x16, x8
0x10032cf1c: stp      x16, x9, [sp, #0x30]
0x10032cf20: stp      x20, x23, [sp, #0x40]
0x10032cf24: add      x0, sp, #0x20
0x10032cf28: bl       #0x10034f05c  ; __merge_dict_cb.cold.1+0xe9c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x164
0x10032cf2c: mov      x20, x0
0x10032cf30: ldr      x0, [sp, #0x40]
0x10032cf34: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x170
0x10032cf38: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032cf3c: add      x0, x0, #0xa0c  ; c@"-[MobileActivationDaemon handleActivationInfo:withCompletion"
0x10032cf40: str      x21, [sp]
0x10032cf44: adrp     x2, #0x1003f7000  ; page 0x1003f7000
0x10032cf48: add      x2, x2, #0x748  ; cf@"Activation (legacy) requested by %@"
0x10032cf4c: mov      w1, #1
0x10032cf50: bl       #0x1002d7aec  ; _maLog+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x18c
0x10032cf54: cbz      x19, #0x10032d1a0
0x10032cf58: mov      x0, x22
0x10032cf5c: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x198
0x10032cf60: mov      x29, x29
0x10032cf64: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x1a0
0x10032cf68: mov      x23, x0
0x10032cf6c: bl       #0x100002290  ; _dataMigrationCompleted+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x1a8
0x10032cf70: mov      x24, x0
0x10032cf74: mov      x0, x23
0x10032cf78: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x1b4
0x10032cf7c: tbz      w24, #0, #0x10032d1c8
0x10032cf80: mov      x0, x22
0x10032cf84: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x1c0
0x10032cf88: mov      x29, x29
0x10032cf8c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x1c8
0x10032cf90: mov      x24, x0
0x10032cf94: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032cf98: add      x8, x8, #0x668  ; c@"hD?"
0x10032cf9c: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x10032cfa0: mov      x1, #0
0x10032cfa4: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x1e0
0x10032cfa8: mov      x29, x29
0x10032cfac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x1e8
0x10032cfb0: mov      x25, x0
0x10032cfb4: bl       #0x100002480  ; _isNSString+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x1f0
0x10032cfb8: mov      x29, x29
0x10032cfbc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x1f8
0x10032cfc0: mov      x23, x0
0x10032cfc4: mov      x0, x25
0x10032cfc8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x204
0x10032cfcc: mov      x0, x24
0x10032cfd0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x20c
0x10032cfd4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032cfd8: add      x8, x8, #0x340  ; c@"H8?"
0x10032cfdc: ldr      x24, [x8]  ; -> cf@"Unactivated"
0x10032cfe0: cbnz     x23, #0x10032cff0
0x10032cfe4: mov      x0, x24
0x10032cfe8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x224
0x10032cfec: mov      x23, x0
0x10032cff0: mov      x0, x23
0x10032cff4: mov      x2, x24
0x10032cff8: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x234
0x10032cffc: tbz      w0, #0, #0x10032d280
0x10032d000: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032d004: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x10032d008: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x244
0x10032d00c: mov      x24, x0
0x10032d010: cbz      x0, #0x10032d2c8
0x10032d014: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032d018: add      x8, x8, #0x6a0  ; _kMAUseFactoryCertificates+0x0
0x10032d01c: ldr      x3, [x8]  ; -> cf@"UseFactoryCertificates"
0x10032d020: adrp     x2, #0x1003fb000  ; page 0x1003fb000
0x10032d024: ldr      x2, [x2, #0x198]  ; -> __mh_execute_header+0x19a
0x10032d028: mov      x0, x24
0x10032d02c: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x268
0x10032d030: mov      x0, x22
0x10032d034: bl       #0x10034f700  ; objc_msgSend$activationNonce  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x270
0x10032d038: mov      x29, x29
0x10032d03c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x278
0x10032d040: mov      x25, x0
0x10032d044: cbz      x0, #0x10032d308
0x10032d048: mov      x0, x22
0x10032d04c: mov      x2, #0
0x10032d050: bl       #0x100351aa0  ; objc_msgSend$setActivationNonce:  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x28c
0x10032d054: mov      x0, x22
0x10032d058: bl       #0x10034f720  ; objc_msgSend$activationSessionClientName  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x294
0x10032d05c: mov      x29, x29
0x10032d060: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x29c
0x10032d064: mov      x26, x0
0x10032d068: mov      x2, x21
0x10032d06c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x2a8
0x10032d070: mov      x27, x0
0x10032d074: mov      x0, x26
0x10032d078: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x2b4
0x10032d07c: tbz      w27, #0, #0x10032d344
0x10032d080: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032d084: add      x8, x8, #0x9b0  ; c@"HQ?"
0x10032d088: ldr      x3, [x8]  ; -> cf@"ActivationRandomness"
0x10032d08c: mov      x0, x24
0x10032d090: mov      x2, x25
0x10032d094: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x2d0
0x10032d098: mov      x0, x19
0x10032d09c: bl       #0x10033a34c  ; _dictionary_to_xml+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x2d8
0x10032d0a0: mov      x29, x29
0x10032d0a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x2e0
0x10032d0a8: mov      x26, x0
0x10032d0ac: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032d0b0: add      x0, x0, #0xa0c  ; c@"-[MobileActivationDaemon handleActivationInfo:withCompletion"
0x10032d0b4: str      x26, [sp]
0x10032d0b8: adrp     x2, #0x1003f7000  ; page 0x1003f7000
0x10032d0bc: add      x2, x2, #0x7c8  ; 0x1003f77c8
0x10032d0c0: mov      w1, #0
0x10032d0c4: bl       #0x1002d7aec  ; _maLog+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x300
0x10032d0c8: mov      x0, x26
0x10032d0cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x308
0x10032d0d0: mov      x0, x22
0x10032d0d4: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x310
0x10032d0d8: mov      x29, x29
0x10032d0dc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x318
0x10032d0e0: mov      x27, x0
0x10032d0e4: str      xzr, [sp, #0x18]
0x10032d0e8: add      x3, sp, #0x18
0x10032d0ec: mov      x1, x19
0x10032d0f0: mov      x2, x24
0x10032d0f4: bl       #0x1002fce30  ; _handle_activate+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x330
0x10032d0f8: mov      x28, x0
0x10032d0fc: ldr      x0, [sp, #0x18]
0x10032d100: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x33c
0x10032d104: mov      x26, x0
0x10032d108: mov      x0, x27
0x10032d10c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x348
0x10032d110: tbnz     w28, #0, #0x10032d20c
0x10032d114: mov      x0, x22
0x10032d118: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x354
0x10032d11c: mov      x29, x29
0x10032d120: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x35c
0x10032d124: mov      x22, x0
0x10032d128: str      x26, [sp]
0x10032d12c: adrp     x27, #0x1003c0000  ; page 0x1003c0000
0x10032d130: add      x27, x27, #0xa0c  ; c@"-[MobileActivationDaemon handleActivationInfo:withCompletion"
0x10032d134: adrp     x6, #0x1003ec000  ; page 0x1003ec000
0x10032d138: add      x6, x6, #0x588  ; cf@"%@"
0x10032d13c: mov      w1, #3
0x10032d140: mov      x2, #-1
0x10032d144: mov      x3, x27
0x10032d148: mov      w4, #0x459
0x10032d14c: mov      x5, #0
0x10032d150: bl       #0x10030dbb0  ; _writeSplunkLog+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x38c
0x10032d154: mov      x0, x22
0x10032d158: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x394
0x10032d15c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032d160: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032d164: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032d168: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x10032d16c: add      x5, x5, #0x228  ; cf@"Failed to activate device."
0x10032d170: mov      x0, x27
0x10032d174: mov      w1, #0x45a
0x10032d178: mov      x3, #-2
0x10032d17c: mov      x4, x26
0x10032d180: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x3bc
0x10032d184: mov      x29, x29
0x10032d188: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x3c4
0x10032d18c: mov      x22, x0
0x10032d190: mov      x0, x26
0x10032d194: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x3d0
0x10032d198: mov      x26, x22
0x10032d19c: b        #0x10032d20c
0x10032d1a0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032d1a4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032d1a8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032d1ac: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032d1b0: add      x0, x0, #0xa0c  ; c@"-[MobileActivationDaemon handleActivationInfo:withCompletion"
0x10032d1b4: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x10032d1b8: add      x5, x5, #0x608  ; cf@"Invalid input."
0x10032d1bc: mov      w1, #0x425
0x10032d1c0: mov      x3, #-2
0x10032d1c4: b        #0x10032d1ec
0x10032d1c8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032d1cc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032d1d0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032d1d4: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032d1d8: add      x0, x0, #0xa0c  ; c@"-[MobileActivationDaemon handleActivationInfo:withCompletion"
0x10032d1dc: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032d1e0: add      x5, x5, #0x508  ; cf@"Data Migration not complete."
0x10032d1e4: mov      w1, #0x42a
0x10032d1e8: mov      x3, #-1
0x10032d1ec: mov      x4, #0
0x10032d1f0: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x42c
0x10032d1f4: mov      x29, x29
0x10032d1f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x434
0x10032d1fc: mov      x26, x0
0x10032d200: mov      x25, #0
0x10032d204: mov      x24, #0
0x10032d208: mov      x23, #0
0x10032d20c: cbz      x20, #0x10032d228
0x10032d210: mov      x8, x20
0x10032d214: ldr      x9, [x8, #0x10]!
0x10032d218: mov      x0, x20
0x10032d21c: mov      x1, #0
0x10032d220: mov      x2, x26
0x10032d224: blraa    x9, x8
0x10032d228: mov      x0, x21
0x10032d22c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x468
0x10032d230: mov      x0, x25
0x10032d234: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x470
0x10032d238: mov      x0, x24
0x10032d23c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x478
0x10032d240: mov      x0, x23
0x10032d244: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x480
0x10032d248: mov      x0, x26
0x10032d24c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x488
0x10032d250: mov      x0, x20
0x10032d254: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x490
0x10032d258: mov      x0, x19
0x10032d25c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x498
0x10032d260: ldp      x29, x30, [sp, #0xb0]
0x10032d264: ldp      x20, x19, [sp, #0xa0]
0x10032d268: ldp      x22, x21, [sp, #0x90]
0x10032d26c: ldp      x24, x23, [sp, #0x80]
0x10032d270: ldp      x26, x25, [sp, #0x70]
0x10032d274: ldp      x28, x27, [sp, #0x60]
0x10032d278: add      sp, sp, #0xc0
0x10032d27c: retab    
0x10032d280: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032d284: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032d288: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032d28c: str      x23, [sp]
0x10032d290: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032d294: add      x0, x0, #0xa0c  ; c@"-[MobileActivationDaemon handleActivationInfo:withCompletion"
0x10032d298: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032d29c: add      x5, x5, #0x768  ; cf@"Device is already activated (%@)."
0x10032d2a0: mov      w1, #0x434
0x10032d2a4: mov      x3, #-1
0x10032d2a8: mov      x4, #0
0x10032d2ac: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x4e8
0x10032d2b0: mov      x29, x29
0x10032d2b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x4f0
0x10032d2b8: mov      x26, x0
0x10032d2bc: mov      x25, #0
0x10032d2c0: mov      x24, #0
0x10032d2c4: b        #0x10032d20c
0x10032d2c8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032d2cc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032d2d0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032d2d4: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032d2d8: add      x0, x0, #0xa0c  ; c@"-[MobileActivationDaemon handleActivationInfo:withCompletion"
0x10032d2dc: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x10032d2e0: add      x5, x5, #0x948  ; cf@"Failed to allocate dictionary."
0x10032d2e4: mov      w1, #0x43a
0x10032d2e8: mov      x3, #-1
0x10032d2ec: mov      x4, #0
0x10032d2f0: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x52c
0x10032d2f4: mov      x29, x29
0x10032d2f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x534
0x10032d2fc: mov      x26, x0
0x10032d300: mov      x25, #0
0x10032d304: b        #0x10032d20c
0x10032d308: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032d30c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032d310: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032d314: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032d318: add      x0, x0, #0xa0c  ; c@"-[MobileActivationDaemon handleActivationInfo:withCompletion"
0x10032d31c: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032d320: add      x5, x5, #0x788  ; cf@"Invalid activation nonce."
0x10032d324: mov      w1, #0x449
0x10032d328: mov      x3, #-1
0x10032d32c: mov      x4, #0
0x10032d330: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x56c
0x10032d334: mov      x29, x29
0x10032d338: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x574
0x10032d33c: mov      x26, x0
0x10032d340: b        #0x10032d20c
0x10032d344: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032d348: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032d34c: ldr      x26, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032d350: mov      x0, x22
0x10032d354: bl       #0x10034f720  ; objc_msgSend$activationSessionClientName  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x590
0x10032d358: mov      x29, x29
0x10032d35c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x598
0x10032d360: mov      x22, x0
0x10032d364: stp      x21, x0, [sp]
0x10032d368: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032d36c: add      x0, x0, #0xa0c  ; c@"-[MobileActivationDaemon handleActivationInfo:withCompletion"
0x10032d370: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032d374: add      x5, x5, #0x7a8  ; cf@"Invalid activation session (actual, expected): (%@, %@)"
0x10032d378: mov      w1, #0x450
0x10032d37c: mov      x2, x26
0x10032d380: mov      x3, #-1
0x10032d384: mov      x4, #0
0x10032d388: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x5c4
0x10032d38c: mov      x29, x29
0x10032d390: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x5cc
0x10032d394: mov      x26, x0
0x10032d398: mov      x0, x22
0x10032d39c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]+0x5d8
0x10032d3a0: b        #0x10032d20c