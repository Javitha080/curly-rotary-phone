0x1002ddffc: pacibsp  
0x1002de000: stp      x28, x27, [sp, #-0x60]!
0x1002de004: stp      x26, x25, [sp, #0x10]
0x1002de008: stp      x24, x23, [sp, #0x20]
0x1002de00c: stp      x22, x21, [sp, #0x30]
0x1002de010: stp      x20, x19, [sp, #0x40]
0x1002de014: stp      x29, x30, [sp, #0x50]
0x1002de018: add      x29, sp, #0x50
0x1002de01c: mov      w9, #0x12d0
0x1002de020: adrp     x17, #0x1003fb000  ; page 0x1003fb000
0x1002de024: add      x17, x17, #0x4f0  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x1868
0x1002de028: ldr      x16, [x17]  ; -> c@"EXT"
0x1002de02c: blraa    x16, x17
0x1002de030: sub      sp, sp, #1, lsl #12
0x1002de034: sub      sp, sp, #0x2d0
0x1002de038: str      x2, [sp, #0x80]
0x1002de03c: mov      x19, x1
0x1002de040: add      x20, sp, #1, lsl #12
0x1002de044: add      x20, x20, #0x1b0
0x1002de048: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002de04c: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002de050: ldr      x8, [x8]
0x1002de054: stur     x8, [x29, #-0x68]
0x1002de058: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _create_activation_info+0x5c
0x1002de05c: mov      x22, x0
0x1002de060: mov      x0, x19
0x1002de064: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _create_activation_info+0x68
0x1002de068: mov      x23, x0
0x1002de06c: movi     v0.2d, #0000000000000000
0x1002de070: stp      q0, q0, [x20, #0xe0]
0x1002de074: stp      q0, q0, [x20, #0xc0]
0x1002de078: stp      q0, q0, [x20, #0xa0]
0x1002de07c: stp      q0, q0, [x20, #0x80]
0x1002de080: stp      q0, q0, [x20, #0x60]
0x1002de084: stp      q0, q0, [x20, #0x40]
0x1002de088: stp      q0, q0, [x20, #0x20]
0x1002de08c: stp      q0, q0, [x20]
0x1002de090: mov      w8, #0x100
0x1002de094: str      w8, [sp, #0xec]
0x1002de098: mov      w19, #0x1000
0x1002de09c: add      x0, sp, #0x1b0
0x1002de0a0: mov      w1, #0x1000
0x1002de0a4: bl       #0x10034e8ac  ; __merge_dict_cb.cold.1+0x6ec  ; _create_activation_info+0xa8
0x1002de0a8: str      w19, [sp, #0xe8]
0x1002de0ac: str      xzr, [sp, #0xe0]
0x1002de0b0: stp      x23, x22, [sp, #0x40]
0x1002de0b4: cbz      x22, #0x1002de178
0x1002de0b8: cbz      x23, #0x1002de1e0
0x1002de0bc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002de0c0: add      x8, x8, #0x450  ; _kMAOptionsUseCommittedUIK+0x0
0x1002de0c4: ldr      x19, [x8]  ; -> cf@"UseCommittedUIK"
0x1002de0c8: mov      x0, x23
0x1002de0cc: mov      x2, x19
0x1002de0d0: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _create_activation_info+0xd4
0x1002de0d4: mov      x29, x29
0x1002de0d8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0xdc
0x1002de0dc: mov      x21, x0
0x1002de0e0: cbz      x0, #0x1002de1e4
0x1002de0e4: mov      x0, x21
0x1002de0e8: bl       #0x10000240c  ; _isNSNumber+0x0  ; _create_activation_info+0xec
0x1002de0ec: mov      x29, x29
0x1002de0f0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0xf4
0x1002de0f4: mov      x20, x0
0x1002de0f8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0xfc
0x1002de0fc: cbnz     x20, #0x1002de1e4
0x1002de100: str      x21, [sp, #0x38]
0x1002de104: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002de108: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002de10c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002de110: str      x19, [sp]
0x1002de114: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002de118: add      x0, x0, #0x8f  ; c@"create_activation_info"
0x1002de11c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002de120: add      x5, x5, #0x808  ; cf@"Invalid option (%@)."
0x1002de124: mov      w1, #0x8e0
0x1002de128: mov      x3, #-2
0x1002de12c: mov      x4, #0
0x1002de130: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _create_activation_info+0x134
0x1002de134: mov      x29, x29
0x1002de138: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x13c
0x1002de13c: mov      x19, x0
0x1002de140: mov      x24, #0
0x1002de144: mov      x28, #0
0x1002de148: mov      x23, #0
0x1002de14c: stp      xzr, xzr, [sp, #0x70]
0x1002de150: stp      xzr, xzr, [sp, #0x58]
0x1002de154: str      xzr, [sp, #0x68]
0x1002de158: mov      x25, #0
0x1002de15c: mov      x27, #0
0x1002de160: mov      x26, #0
0x1002de164: mov      x21, #0
0x1002de168: mov      x22, #0
0x1002de16c: str      xzr, [sp, #0x30]
0x1002de170: str      xzr, [sp, #0x50]
0x1002de174: b        #0x1002de548
0x1002de178: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002de17c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002de180: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002de184: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002de188: add      x0, x0, #0x8f  ; c@"create_activation_info"
0x1002de18c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002de190: add      x5, x5, #0x608  ; cf@"Invalid input."
0x1002de194: mov      w1, #0x8d9
0x1002de198: mov      x3, #-2
0x1002de19c: mov      x4, #0
0x1002de1a0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _create_activation_info+0x1a4
0x1002de1a4: mov      x29, x29
0x1002de1a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x1ac
0x1002de1ac: mov      x19, x0
0x1002de1b0: mov      x24, #0
0x1002de1b4: mov      x28, #0
0x1002de1b8: mov      x23, #0
0x1002de1bc: stp      xzr, xzr, [sp, #0x70]
0x1002de1c0: stp      xzr, xzr, [sp, #0x58]
0x1002de1c4: str      xzr, [sp, #0x68]
0x1002de1c8: mov      x25, #0
0x1002de1cc: mov      x27, #0
0x1002de1d0: mov      x26, #0
0x1002de1d4: mov      x21, #0
0x1002de1d8: stp      xzr, xzr, [sp, #0x30]
0x1002de1dc: b        #0x1002de540
0x1002de1e0: mov      x21, #0
0x1002de1e4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002de1e8: ldr      x0, [x8, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1002de1ec: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _create_activation_info+0x1f0
0x1002de1f0: mov      x29, x29
0x1002de1f4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x1f8
0x1002de1f8: mov      x19, x0
0x1002de1fc: adrp     x2, #0x1003ec000  ; page 0x1003ec000
0x1002de200: add      x2, x2, #0xc68  ; cf@"HasPKA"
0x1002de204: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _create_activation_info+0x208
0x1002de208: mov      x24, x0
0x1002de20c: mov      x0, x19
0x1002de210: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0x214
0x1002de214: mov      x0, x24
0x1002de218: bl       #0x10000240c  ; _isNSNumber+0x0  ; _create_activation_info+0x21c
0x1002de21c: mov      x29, x29
0x1002de220: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x224
0x1002de224: mov      x19, x0
0x1002de228: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0x22c
0x1002de22c: stp      x24, x21, [sp, #0x30]
0x1002de230: cbz      x19, #0x1002de430
0x1002de234: mov      x0, x21
0x1002de238: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _create_activation_info+0x23c
0x1002de23c: cmp      w0, #0
0x1002de240: mov      w8, #2
0x1002de244: cinc     w0, w8, eq
0x1002de248: str      xzr, [sp, #0xd8]
0x1002de24c: add      x2, sp, #0xd8
0x1002de250: mov      x1, #0
0x1002de254: bl       #0x100322260  ; _security_copy_system_key+0x0  ; _create_activation_info+0x258
0x1002de258: mov      x25, x0
0x1002de25c: ldr      x0, [sp, #0xd8]
0x1002de260: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _create_activation_info+0x264
0x1002de264: mov      x20, x0
0x1002de268: cbz      x25, #0x1002de46c
0x1002de26c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002de270: ldr      x8, [x8, #0x2c0]  ; -> __mh_execute_header+0x1bf
0x1002de274: ldr      x1, [x8]
0x1002de278: add      x3, sp, #0xe0
0x1002de27c: mov      x0, #0
0x1002de280: mov      w2, #0x40000000
0x1002de284: bl       #0x10034e42c  ; __merge_dict_cb.cold.1+0x26c  ; _create_activation_info+0x288
0x1002de288: cbz      x0, #0x1002de4c8
0x1002de28c: mov      x19, x0
0x1002de290: mov      x0, x24
0x1002de294: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _create_activation_info+0x298
0x1002de298: mov      x1, x0
0x1002de29c: str      x20, [sp, #0xd0]
0x1002de2a0: add      x3, sp, #0xd0
0x1002de2a4: str      x19, [sp, #0x18]
0x1002de2a8: mov      x0, x19
0x1002de2ac: mov      x2, #0
0x1002de2b0: bl       #0x1003169d4  ; _createReferenceKeyBlob+0x0  ; _create_activation_info+0x2b4
0x1002de2b4: mov      x19, x0
0x1002de2b8: ldr      x0, [sp, #0xd0]
0x1002de2bc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _create_activation_info+0x2c0
0x1002de2c0: mov      x21, x0
0x1002de2c4: mov      x0, x20
0x1002de2c8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0x2cc
0x1002de2cc: stp      x25, x19, [sp, #0x20]
0x1002de2d0: cbz      x19, #0x1002de65c
0x1002de2d4: str      x21, [sp, #0xc8]
0x1002de2d8: add      x2, sp, #0xc8
0x1002de2dc: mov      x0, x19
0x1002de2e0: mov      x1, x25
0x1002de2e4: bl       #0x100322ac0  ; _security_create_attestation+0x0  ; _create_activation_info+0x2e8
0x1002de2e8: mov      x29, x29
0x1002de2ec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x2f0
0x1002de2f0: mov      x19, x0
0x1002de2f4: ldr      x0, [sp, #0xc8]
0x1002de2f8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _create_activation_info+0x2fc
0x1002de2fc: mov      x20, x0
0x1002de300: mov      x0, x21
0x1002de304: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0x308
0x1002de308: cbz      x19, #0x1002de69c
0x1002de30c: str      x20, [sp, #0xc0]
0x1002de310: add      x1, sp, #0xc0
0x1002de314: mov      x0, x23
0x1002de318: bl       #0x1002dc2d4  ; _copy_uik_certificate_info+0x0  ; _create_activation_info+0x31c
0x1002de31c: mov      x29, x29
0x1002de320: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x324
0x1002de324: mov      x26, x0
0x1002de328: ldr      x0, [sp, #0xc0]
0x1002de32c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _create_activation_info+0x330
0x1002de330: mov      x21, x0
0x1002de334: mov      x0, x20
0x1002de338: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0x33c
0x1002de33c: str      x19, [sp, #0x50]
0x1002de340: cbz      x26, #0x1002de710
0x1002de344: str      x21, [sp, #0xb8]
0x1002de348: add      x1, sp, #0xb8
0x1002de34c: bl       #0x1002dc908  ; _copy_device_id_info+0x0  ; _create_activation_info+0x350
0x1002de350: mov      x29, x29
0x1002de354: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x358
0x1002de358: mov      x28, x0
0x1002de35c: ldr      x0, [sp, #0xb8]
0x1002de360: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _create_activation_info+0x364
0x1002de364: mov      x20, x0
0x1002de368: mov      x0, x21
0x1002de36c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0x370
0x1002de370: str      x26, [sp, #0x60]
0x1002de374: cbz      x28, #0x1002de774
0x1002de378: str      x20, [sp, #0xb0]
0x1002de37c: add      x1, sp, #0xb0
0x1002de380: bl       #0x1002dca0c  ; _copy_device_info+0x0  ; _create_activation_info+0x384
0x1002de384: mov      x29, x29
0x1002de388: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x38c
0x1002de38c: mov      x27, x0
0x1002de390: ldr      x0, [sp, #0xb0]
0x1002de394: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _create_activation_info+0x398
0x1002de398: mov      x21, x0
0x1002de39c: mov      x0, x20
0x1002de3a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0x3a4
0x1002de3a4: str      x28, [sp, #0x78]
0x1002de3a8: cbz      x27, #0x1002de7c8
0x1002de3ac: str      x21, [sp, #0xa8]
0x1002de3b0: add      x2, sp, #0xa8
0x1002de3b4: mov      x0, x22
0x1002de3b8: mov      x1, x23
0x1002de3bc: bl       #0x1002defa0  ; _copy_activation_request_info+0x0  ; _create_activation_info+0x3c0
0x1002de3c0: mov      x29, x29
0x1002de3c4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x3c8
0x1002de3c8: mov      x28, x0
0x1002de3cc: ldr      x0, [sp, #0xa8]
0x1002de3d0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _create_activation_info+0x3d4
0x1002de3d4: mov      x20, x0
0x1002de3d8: mov      x0, x21
0x1002de3dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0x3e0
0x1002de3e0: str      x28, [sp, #0x70]
0x1002de3e4: str      x27, [sp, #0x58]
0x1002de3e8: cbz      x28, #0x1002de824
0x1002de3ec: bl       #0x1002ec93c  ; _is_product_cellular+0x0  ; _create_activation_info+0x3f0
0x1002de3f0: cbz      w0, #0x1002de8ac
0x1002de3f4: str      x20, [sp, #0xa0]
0x1002de3f8: add      x2, sp, #0xa0
0x1002de3fc: bl       #0x1002dcb10  ; _copy_baseband_request_info+0x0  ; _create_activation_info+0x400
0x1002de400: mov      x29, x29
0x1002de404: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x408
0x1002de408: mov      x28, x0
0x1002de40c: ldr      x0, [sp, #0xa0]
0x1002de410: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _create_activation_info+0x414
0x1002de414: mov      x21, x0
0x1002de418: mov      x0, x20
0x1002de41c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0x420
0x1002de420: str      x28, [sp, #0x68]
0x1002de424: cbz      x28, #0x1002dec10
0x1002de428: mov      x20, x21
0x1002de42c: b        #0x1002de8b0
0x1002de430: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002de434: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002de438: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002de43c: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002de440: add      x0, x0, #0x8f  ; c@"create_activation_info"
0x1002de444: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002de448: add      x5, x5, #0xc88  ; cf@"Failed to retrieve PKA state."
0x1002de44c: mov      w1, #0x8e7
0x1002de450: mov      x3, #-1
0x1002de454: mov      x4, #0
0x1002de458: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _create_activation_info+0x45c
0x1002de45c: mov      x29, x29
0x1002de460: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x464
0x1002de464: mov      x19, x0
0x1002de468: b        #0x1002de510
0x1002de46c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002de470: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002de474: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002de478: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002de47c: add      x0, x0, #0x8f  ; c@"create_activation_info"
0x1002de480: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002de484: add      x5, x5, #0x628  ; cf@"Failed to copy UIK."
0x1002de488: mov      w1, #0x8ef
0x1002de48c: mov      x3, #-1
0x1002de490: mov      x4, x20
0x1002de494: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _create_activation_info+0x498
0x1002de498: mov      x29, x29
0x1002de49c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x4a0
0x1002de4a0: mov      x19, x0
0x1002de4a4: mov      x0, x20
0x1002de4a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0x4ac
0x1002de4ac: mov      x24, #0
0x1002de4b0: mov      x28, #0
0x1002de4b4: mov      x23, #0
0x1002de4b8: stp      xzr, xzr, [sp, #0x70]
0x1002de4bc: str      xzr, [sp, #0x58]
0x1002de4c0: str      xzr, [sp, #0x68]
0x1002de4c4: b        #0x1002de52c
0x1002de4c8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002de4cc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002de4d0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002de4d4: ldr      x4, [sp, #0xe0]
0x1002de4d8: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002de4dc: add      x0, x0, #0x8f  ; c@"create_activation_info"
0x1002de4e0: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002de4e4: add      x5, x5, #0xca8  ; cf@"Failed to create access control."
0x1002de4e8: mov      w1, #0x8f8
0x1002de4ec: mov      x3, #-1
0x1002de4f0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _create_activation_info+0x4f4
0x1002de4f4: mov      x29, x29
0x1002de4f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _create_activation_info+0x4fc
0x1002de4fc: mov      x19, x0
0x1002de500: mov      x0, x20
0x1002de504: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _create_activation_info+0x508
0x1002de508: mov      x0, x25
0x1002de50c: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _create_activation_info+0x510
0x1002de510: mov      x24, #0
0x1002de514: mov      x28, #0
0x1002de518: mov      x23, #0
0x1002de51c: stp      xzr, xzr, [sp, #0x70]
0x1002de520: str      xzr, [sp, #0x58]
0x1002de524: str      xzr, [sp, #0x68]
0x1002de528: mov      x25, #0
0x1002de52c: mov      x27, #0
0x1002de530: mov      x26, #0
0x1002de534: str      xzr, [sp, #0x60]
0x1002de538: mov      x21, #0
0x1002de53c: mov      x22, #0
0x1002de540: str      xzr, [sp, #0x50]
0x1002de544: mov      x20, #0
0x1002de548: ldr      x0, [sp, #0xe0]
0x1002de54c: cbz      x0, #0x1002de554
0x1002de550: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _create_activation_info+0x554
0x1002de554: str      xzr, [sp, #0xe0]
0x1002de558: ldr      x8, [sp, #0x80]
0x1002de55c: cbz      x8, #0x1002de574