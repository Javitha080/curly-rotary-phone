0x1002fef74: pacibsp  
0x1002fef78: sub      sp, sp, #0x120
0x1002fef7c: stp      x28, x27, [sp, #0xc0]
0x1002fef80: stp      x26, x25, [sp, #0xd0]
0x1002fef84: stp      x24, x23, [sp, #0xe0]
0x1002fef88: stp      x22, x21, [sp, #0xf0]
0x1002fef8c: stp      x20, x19, [sp, #0x100]
0x1002fef90: stp      x29, x30, [sp, #0x110]
0x1002fef94: add      x29, sp, #0x110
0x1002fef98: str      x3, [sp, #0x48]
0x1002fef9c: mov      x19, x2
0x1002fefa0: mov      x20, x1
0x1002fefa4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fefa8: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002fefac: ldr      x8, [x8]
0x1002fefb0: stur     x8, [x29, #-0x60]
0x1002fefb4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_recert+0x40
0x1002fefb8: mov      x26, x0
0x1002fefbc: mov      x0, x20
0x1002fefc0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_recert+0x4c
0x1002fefc4: mov      x20, x0
0x1002fefc8: mov      x0, x19
0x1002fefcc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_recert+0x58
0x1002fefd0: stp      x0, x26, [sp, #0x60]
0x1002fefd4: cbz      x20, #0x1002ff380
0x1002fefd8: mov      x22, x0
0x1002fefdc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fefe0: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x1002fefe4: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _handle_recert+0x70
0x1002fefe8: mov      x23, x0
0x1002fefec: cbz      x0, #0x1002ff3d8
0x1002feff0: cbz      x22, #0x1002ff000
0x1002feff4: mov      x0, x23
0x1002feff8: mov      x2, x22
0x1002feffc: bl       #0x10034f780  ; objc_msgSend$addEntriesFromDictionary:  ; _handle_recert+0x88
0x1002ff000: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff004: add      x8, x8, #0x6a8  ; c@"(E?"
0x1002ff008: ldr      x3, [x8]  ; -> cf@"UseEnhancedValidation"
0x1002ff00c: adrp     x25, #0x1003fb000  ; page 0x1003fb000
0x1002ff010: ldr      x25, [x25, #0x198]  ; -> __mh_execute_header+0x19a
0x1002ff014: mov      x0, x23
0x1002ff018: mov      x2, x25
0x1002ff01c: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_recert+0xa8
0x1002ff020: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff024: add      x8, x8, #0x6c0  ; _kMAUseEnhancedValidationWithVersionCheck+0x0
0x1002ff028: ldr      x3, [x8]  ; -> cf@"UseEnhancedValidationWithVersionCheck"
0x1002ff02c: mov      x0, x23
0x1002ff030: mov      x2, x25
0x1002ff034: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_recert+0xc0
0x1002ff038: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff03c: add      x8, x8, #0x628  ; _kMACertificationRecord+0x0
0x1002ff040: ldr      x2, [x8]  ; -> cf@"certify-me"
0x1002ff044: mov      x0, x20
0x1002ff048: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_recert+0xd4
0x1002ff04c: mov      x29, x29
0x1002ff050: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0xdc
0x1002ff054: mov      x19, x0
0x1002ff058: bl       #0x10033a108  ; _isNSDictionary+0x0  ; _handle_recert+0xe4
0x1002ff05c: mov      x29, x29
0x1002ff060: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0xec
0x1002ff064: mov      x24, x0
0x1002ff068: mov      x0, x19
0x1002ff06c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_recert+0xf8
0x1002ff070: cbz      x24, #0x1002ff414
0x1002ff074: str      xzr, [sp, #0x88]
0x1002ff078: add      x1, sp, #0x88
0x1002ff07c: mov      x0, x24
0x1002ff080: bl       #0x100323e34  ; _extract_account_token+0x0  ; _handle_recert+0x10c
0x1002ff084: mov      x29, x29
0x1002ff088: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0x114
0x1002ff08c: mov      x21, x0
0x1002ff090: ldr      x0, [sp, #0x88]
0x1002ff094: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_recert+0x120
0x1002ff098: mov      x19, x0
0x1002ff09c: str      x21, [sp, #0x38]
0x1002ff0a0: cbz      x21, #0x1002ff44c
0x1002ff0a4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff0a8: add      x8, x8, #0x990  ; _kMAReCertRandomnessKey+0x0
0x1002ff0ac: ldr      x27, [x8]  ; -> cf@"ReCertRandomness"
0x1002ff0b0: mov      x0, x22
0x1002ff0b4: mov      x2, x27
0x1002ff0b8: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_recert+0x144
0x1002ff0bc: mov      x29, x29
0x1002ff0c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0x14c
0x1002ff0c4: mov      x28, x0
0x1002ff0c8: bl       #0x100002480  ; _isNSString+0x0  ; _handle_recert+0x154
0x1002ff0cc: mov      x29, x29
0x1002ff0d0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0x15c
0x1002ff0d4: mov      x22, x0
0x1002ff0d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_recert+0x164
0x1002ff0dc: cbz      x22, #0x1002ff5c8
0x1002ff0e0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff0e4: add      x8, x8, #0x9b0  ; c@"HQ?"
0x1002ff0e8: ldr      x2, [x8]  ; -> cf@"ActivationRandomness"
0x1002ff0ec: ldr      x0, [sp, #0x38]
0x1002ff0f0: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_recert+0x17c
0x1002ff0f4: mov      x29, x29
0x1002ff0f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0x184
0x1002ff0fc: mov      x21, x0
0x1002ff100: bl       #0x100002480  ; _isNSString+0x0  ; _handle_recert+0x18c
0x1002ff104: mov      x29, x29
0x1002ff108: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0x194
0x1002ff10c: mov      x22, x0
0x1002ff110: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_recert+0x19c
0x1002ff114: cbz      x22, #0x1002ff614
0x1002ff118: mov      x0, x28
0x1002ff11c: str      x21, [sp, #0x30]
0x1002ff120: mov      x2, x21
0x1002ff124: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _handle_recert+0x1b0
0x1002ff128: tbz      w0, #0, #0x1002ff674
0x1002ff12c: mov      x0, x26
0x1002ff130: mov      x1, #0
0x1002ff134: mov      x2, x27
0x1002ff138: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_recert+0x1c4
0x1002ff13c: str      x19, [sp, #0x80]
0x1002ff140: add      x3, sp, #0x80
0x1002ff144: mov      x0, x26
0x1002ff148: mov      x1, x24
0x1002ff14c: mov      x2, x23
0x1002ff150: bl       #0x100324014  ; _verify_activation_record_certificates+0x0  ; _handle_recert+0x1dc
0x1002ff154: mov      x21, x0
0x1002ff158: ldr      x0, [sp, #0x80]
0x1002ff15c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_recert+0x1e8
0x1002ff160: mov      x22, x0
0x1002ff164: mov      x0, x19
0x1002ff168: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_recert+0x1f4
0x1002ff16c: cmp      x21, #1
0x1002ff170: b.ne     #0x1002ff6bc
0x1002ff174: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff178: add      x8, x8, #0xa20  ; _kMADeviceCertificate+0x0
0x1002ff17c: ldr      x2, [x8]  ; -> cf@"DeviceCertificate"
0x1002ff180: mov      x0, x24
0x1002ff184: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_recert+0x210
0x1002ff188: mov      x29, x29
0x1002ff18c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0x218
0x1002ff190: mov      x27, x0
0x1002ff194: bl       #0x10033a1f0  ; _isNSData+0x0  ; _handle_recert+0x220
0x1002ff198: mov      x29, x29
0x1002ff19c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0x228
0x1002ff1a0: mov      x19, x0
0x1002ff1a4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_recert+0x230
0x1002ff1a8: cbz      x19, #0x1002ff71c
0x1002ff1ac: str      x22, [sp, #0x58]
0x1002ff1b0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff1b4: add      x8, x8, #0x668  ; c@"hD?"
0x1002ff1b8: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x1002ff1bc: mov      x0, x26
0x1002ff1c0: mov      x1, #0
0x1002ff1c4: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _handle_recert+0x250
0x1002ff1c8: mov      x29, x29
0x1002ff1cc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0x258
0x1002ff1d0: mov      x22, x0
0x1002ff1d4: bl       #0x100002480  ; _isNSString+0x0  ; _handle_recert+0x260
0x1002ff1d8: mov      x29, x29
0x1002ff1dc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0x268
0x1002ff1e0: mov      x21, x0
0x1002ff1e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_recert+0x270
0x1002ff1e8: cbnz     x21, #0x1002ff20c
0x1002ff1ec: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff1f0: add      x8, x8, #0x340  ; c@"H8?"
0x1002ff1f4: ldr      x0, [x8]  ; -> cf@"Unactivated"
0x1002ff1f8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_recert+0x284
0x1002ff1fc: mov      x21, x0
0x1002ff200: mov      x0, x22
0x1002ff204: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_recert+0x290
0x1002ff208: mov      x22, x21
0x1002ff20c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff210: add      x8, x8, #0x348  ; c@"h8?"
0x1002ff214: ldr      x2, [x8]  ; -> cf@"Activated"
0x1002ff218: mov      x0, x22
0x1002ff21c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _handle_recert+0x2a8
0x1002ff220: ldp      x21, x19, [sp, #0x30]
0x1002ff224: tbz      w0, #0, #0x1002ff76c
0x1002ff228: str      x22, [sp, #0x18]
0x1002ff22c: str      x27, [sp, #0x28]
0x1002ff230: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff234: add      x8, x8, #0x540  ; _kMAOptionsUseSystemKeychainSharediPadOnly+0x0
0x1002ff238: ldr      x22, [x8]  ; -> cf@"UseSystemKeychainSharediPadOnly"
0x1002ff23c: stp      x22, x25, [x29, #-0x70]
0x1002ff240: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ff244: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1002ff248: sub      x2, x29, #0x68
0x1002ff24c: sub      x3, x29, #0x70
0x1002ff250: mov      w4, #1
0x1002ff254: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _handle_recert+0x2e0
0x1002ff258: mov      x29, x29
0x1002ff25c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_recert+0x2e8
0x1002ff260: mov      x2, x0
0x1002ff264: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff268: add      x8, x8, #0x140  ; _LOCKDOWN_KEYCHAIN_GROUP+0x0
0x1002ff26c: ldr      x0, [x8]  ; -> cf@"lockdown-identities"
0x1002ff270: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff274: add      x8, x8, #0x148  ; _ACTIVATION_IDENTITY_KEYCHAIN_LABEL+0x0
0x1002ff278: ldr      x1, [x8]  ; -> cf@"com.apple.lockdown.identity.activation"
0x1002ff27c: ldr      x26, [sp, #0x58]