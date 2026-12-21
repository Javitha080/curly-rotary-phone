0x10032bf94: pacibsp  
0x10032bf98: sub      sp, sp, #0x150
0x10032bf9c: stp      x28, x27, [sp, #0xf0]
0x10032bfa0: stp      x26, x25, [sp, #0x100]
0x10032bfa4: stp      x24, x23, [sp, #0x110]
0x10032bfa8: stp      x22, x21, [sp, #0x120]
0x10032bfac: stp      x20, x19, [sp, #0x130]
0x10032bfb0: stp      x29, x30, [sp, #0x140]
0x10032bfb4: add      x29, sp, #0x140
0x10032bfb8: mov      x19, x0
0x10032bfbc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032bfc0: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10032bfc4: ldr      x8, [x8]
0x10032bfc8: stur     x8, [x29, #-0x60]
0x10032bfcc: add      x8, sp, #0x80
0x10032bfd0: stp      xzr, x8, [sp, #0x80]
0x10032bfd4: adrp     x9, #0x100353000  ; page 0x100353000
0x10032bfd8: ldr      d0, [x9, #0x8c8]
0x10032bfdc: str      d0, [sp, #0x90]
0x10032bfe0: add      x9, x8, #0x18
0x10032bfe4: adrp     x16, #0x100329000  ; page 0x100329000
0x10032bfe8: add      x16, x16, #0xa6c  ; ___Block_byref_object_copy_+0x0
0x10032bfec: pacia    x16, x9
0x10032bff0: str      x16, [sp, #0x98]
0x10032bff4: add      x8, x8, #0x20
0x10032bff8: adrp     x16, #0x100006000  ; page 0x100006000
0x10032bffc: add      x16, x16, #0x578  ; ___Block_byref_object_dispose_+0x0
0x10032c000: pacia    x16, x8
0x10032c004: stp      x16, xzr, [sp, #0xa0]
0x10032c008: ldr      x0, [x0, #0x20]
0x10032c00c: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x78
0x10032c010: mov      x29, x29
0x10032c014: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x80
0x10032c018: mov      x20, x0
0x10032c01c: bl       #0x100002290  ; _dataMigrationCompleted+0x0  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x88
0x10032c020: mov      x21, x0
0x10032c024: mov      x0, x20
0x10032c028: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x94
0x10032c02c: tbz      w21, #0, #0x10032c2f0
0x10032c030: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032c034: ldr      x0, [x8, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x10032c038: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0xa4
0x10032c03c: mov      x29, x29
0x10032c040: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0xac
0x10032c044: mov      x20, x0
0x10032c048: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x10032c04c: add      x2, x2, #0x608  ; cf@"UniqueDeviceID"
0x10032c050: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0xbc
0x10032c054: str      x0, [sp, #0x20]
0x10032c058: mov      x0, x20
0x10032c05c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0xc8
0x10032c060: ldr      x0, [sp, #0x20]
0x10032c064: bl       #0x100002480  ; _isNSString+0x0  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0xd0
0x10032c068: mov      x29, x29
0x10032c06c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0xd8
0x10032c070: cmp      x0, #0
0x10032c074: cset     w20, eq
0x10032c078: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0xe4
0x10032c07c: tbnz     w20, #0, #0x10032c32c
0x10032c080: adrp     x8, #0x1003fe000  ; page 0x1003fe000
0x10032c084: add      x0, x8, #0xb98  ; _OBJC_CLASS_$_MACollectionInterface+0x0
0x10032c088: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0xf4
0x10032c08c: mov      x20, x0
0x10032c090: ldr      x0, [x19, #0x20]
0x10032c094: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x100
0x10032c098: mov      x29, x29
0x10032c09c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x108
0x10032c0a0: mov      x22, x0
0x10032c0a4: mov      x0, x20
0x10032c0a8: mov      x2, x22
0x10032c0ac: bl       #0x100350b40  ; objc_msgSend$initWithContext:  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x118
0x10032c0b0: mov      x21, x0
0x10032c0b4: mov      x0, x22
0x10032c0b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x124
0x10032c0bc: cbz      x21, #0x10032c33c
0x10032c0c0: ldr      x20, [sp, #0x88]
0x10032c0c4: ldr      x8, [x20, #0x28]!
0x10032c0c8: str      x8, [sp, #0x78]
0x10032c0cc: add      x2, sp, #0x78
0x10032c0d0: mov      x0, x21
0x10032c0d4: bl       #0x10034ff00  ; objc_msgSend$copyIngestData:  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x140
0x10032c0d8: str      x0, [sp, #0x18]
0x10032c0dc: ldr      x1, [sp, #0x78]
0x10032c0e0: mov      x0, x20
0x10032c0e4: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x150
0x10032c0e8: ldr      x2, [sp, #0x18]
0x10032c0ec: cbz      x2, #0x10032c470
0x10032c0f0: ldr      x20, [sp, #0x88]
0x10032c0f4: ldr      x8, [x20, #0x28]!
0x10032c0f8: str      x8, [sp, #0x70]
0x10032c0fc: add      x3, sp, #0x70
0x10032c100: mov      x0, x21
0x10032c104: bl       #0x1003521e0  ; objc_msgSend$signatureForData:error:  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x170
0x10032c108: mov      x29, x29
0x10032c10c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x178
0x10032c110: mov      x23, x0
0x10032c114: ldr      x1, [sp, #0x70]
0x10032c118: mov      x0, x20
0x10032c11c: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x188
0x10032c120: cbz      x23, #0x10032c4b8
0x10032c124: ldr      x20, [sp, #0x88]
0x10032c128: ldr      x8, [x20, #0x28]!
0x10032c12c: str      x8, [sp, #0x68]
0x10032c130: add      x2, sp, #0x68
0x10032c134: mov      x0, x21
0x10032c138: bl       #0x100352220  ; objc_msgSend$signingKeyPublicKeyWithError:  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x1a4
0x10032c13c: mov      x29, x29
0x10032c140: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x1ac
0x10032c144: mov      x24, x0
0x10032c148: ldr      x1, [sp, #0x68]
0x10032c14c: mov      x0, x20
0x10032c150: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x1bc
0x10032c154: cbz      x24, #0x10032c50c
0x10032c158: mov      x0, x23
0x10032c15c: mov      x2, #0
0x10032c160: bl       #0x10034faa0  ; objc_msgSend$base64EncodedStringWithOptions:  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x1cc
0x10032c164: mov      x29, x29
0x10032c168: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x1d4
0x10032c16c: mov      x25, x0
0x10032c170: mov      x0, x24
0x10032c174: mov      x2, #0
0x10032c178: bl       #0x10034faa0  ; objc_msgSend$base64EncodedStringWithOptions:  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x1e4
0x10032c17c: mov      x29, x29
0x10032c180: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x1ec
0x10032c184: mov      x27, x0
0x10032c188: cbz      x25, #0x10032c554
0x10032c18c: cbz      x27, #0x10032c554
0x10032c190: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032c194: add      x8, x8, #0xbd0  ; c@"hY?"
0x10032c198: ldr      x8, [x8]  ; -> cf@"X-Apple-Signature"
0x10032c19c: adrp     x9, #0x1003d1000  ; page 0x1003d1000
0x10032c1a0: add      x9, x9, #0xbc8  ; c@"HY?"
0x10032c1a4: ldr      x9, [x9]  ; -> cf@"X-Apple-Sig-Key"
0x10032c1a8: stp      x8, x9, [x29, #-0x90]
0x10032c1ac: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032c1b0: add      x8, x8, #0xbd8  ; _kMASessionIngestBody+0x0
0x10032c1b4: stp      x25, x27, [x29, #-0x78]
0x10032c1b8: ldr      x8, [x8]  ; -> cf@"IngestBody"
0x10032c1bc: stur     x8, [x29, #-0x80]
0x10032c1c0: ldr      x8, [sp, #0x18]
0x10032c1c4: stur     x8, [x29, #-0x68]
0x10032c1c8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032c1cc: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x10032c1d0: sub      x2, x29, #0x78
0x10032c1d4: sub      x3, x29, #0x90
0x10032c1d8: mov      w4, #3
0x10032c1dc: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x248
0x10032c1e0: mov      x29, x29
0x10032c1e4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x250
0x10032c1e8: mov      x26, x0
0x10032c1ec: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032c1f0: ldr      x0, [x8, #0x248]  ; -> c@"__TEXT"
0x10032c1f4: ldr      x20, [sp, #0x88]
0x10032c1f8: str      xzr, [sp, #0x60]
0x10032c1fc: add      x5, sp, #0x60
0x10032c200: mov      x2, x26
0x10032c204: mov      w3, #0x64
0x10032c208: mov      x4, #0
0x10032c20c: bl       #0x100350300  ; objc_msgSend$dataWithPropertyList:format:options:error:  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x278
0x10032c210: mov      x29, x29
0x10032c214: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x280
0x10032c218: mov      x28, x0
0x10032c21c: ldr      x1, [sp, #0x60]
0x10032c220: add      x0, x20, #0x28  ; _OBJC_METACLASS_$_MACollectionInterface+0x0
0x10032c224: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x290
0x10032c228: cbz      x28, #0x10032c590
0x10032c22c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032c230: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x10032c234: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x2a0
0x10032c238: mov      x20, x0
0x10032c23c: cbz      x0, #0x10032c5d0
0x10032c240: ldr      x0, [x19, #0x20]
0x10032c244: bl       #0x100351a60  ; objc_msgSend$sessionQueue  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x2b0
0x10032c248: mov      x29, x29
0x10032c24c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___70-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243+0x2b8
0x10032c250: str      x0, [sp, #0x10]
0x10032c254: add      x9, sp, #0x28
0x10032c258: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x10032c25c: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa