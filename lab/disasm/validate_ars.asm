0x100329f34: pacibsp  
0x100329f38: sub      sp, sp, #0xe0
0x100329f3c: stp      x24, x23, [sp, #0xa0]
0x100329f40: stp      x22, x21, [sp, #0xb0]
0x100329f44: stp      x20, x19, [sp, #0xc0]
0x100329f48: stp      x29, x30, [sp, #0xd0]
0x100329f4c: add      x29, sp, #0xd0
0x100329f50: mov      x21, x4
0x100329f54: mov      x20, x3
0x100329f58: mov      x22, x0
0x100329f5c: mov      x0, x2
0x100329f60: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x2c
0x100329f64: mov      x19, x0
0x100329f68: mov      x0, x20
0x100329f6c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x38
0x100329f70: mov      x20, x0
0x100329f74: sub      x8, x29, #0x60
0x100329f78: stp      xzr, x8, [x29, #-0x60]
0x100329f7c: adrp     x9, #0x100353000  ; page 0x100353000
0x100329f80: ldr      d0, [x9, #0x8c8]
0x100329f84: stur     d0, [x29, #-0x50]
0x100329f88: add      x9, x8, #0x18
0x100329f8c: adrp     x16, #0x100329000  ; page 0x100329000
0x100329f90: add      x16, x16, #0xa6c  ; ___Block_byref_object_copy_+0x0
0x100329f94: pacia    x16, x9
0x100329f98: stur     x16, [x29, #-0x48]
0x100329f9c: add      x8, x8, #0x20
0x100329fa0: adrp     x16, #0x100006000  ; page 0x100006000
0x100329fa4: add      x16, x16, #0x578  ; ___Block_byref_object_dispose_+0x0
0x100329fa8: pacia    x16, x8
0x100329fac: stp      x16, xzr, [x29, #-0x40]
0x100329fb0: add      x8, sp, #0x50
0x100329fb4: stp      xzr, x8, [sp, #0x50]
0x100329fb8: adrp     x8, #0x100353000  ; page 0x100353000
0x100329fbc: ldr      d0, [x8, #0xf40]
0x100329fc0: str      d0, [sp, #0x60]
0x100329fc4: str      wzr, [sp, #0x68]
0x100329fc8: cbz      x19, #0x10032a090
0x100329fcc: cbz      x20, #0x10032a090
0x100329fd0: mov      x0, x22
0x100329fd4: bl       #0x100351a60  ; objc_msgSend$sessionQueue  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0xa0
0x100329fd8: mov      x29, x29
0x100329fdc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0xa8
0x100329fe0: mov      x23, x0
0x100329fe4: add      x8, sp, #8
0x100329fe8: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x100329fec: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x100329ff0: mov      x17, x8
0x100329ff4: movk     x17, #0x6ae1, lsl #48
0x100329ff8: pacda    x16, x17
0x100329ffc: str      x16, [sp, #8]
0x10032a000: adrp     x9, #0x100353000  ; page 0x100353000
0x10032a004: ldr      d0, [x9, #0x8a0]
0x10032a008: str      d0, [sp, #0x10]
0x10032a00c: add      x8, x8, #0x10
0x10032a010: adrp     x16, #0x10032a000  ; page 0x10032a000
0x10032a014: add      x16, x16, #0x164  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x0
0x10032a018: pacia    x16, x8
0x10032a01c: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x10032a020: add      x8, x8, #0x248  ; ___block_descriptor_72_e8_32s40s48s56r64r_e5_v8?0l+0x0
0x10032a024: stp      x16, x8, [sp, #0x18]
0x10032a028: sub      x8, x29, #0x60
0x10032a02c: str      x22, [sp, #0x28]
0x10032a030: str      x8, [sp, #0x40]
0x10032a034: add      x8, sp, #0x50
0x10032a038: str      x8, [sp, #0x48]
0x10032a03c: mov      x0, x19
0x10032a040: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x10c
0x10032a044: str      x0, [sp, #0x30]
0x10032a048: mov      x0, x20
0x10032a04c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x118
0x10032a050: str      x0, [sp, #0x38]
0x10032a054: add      x1, sp, #8
0x10032a058: mov      x0, x23
0x10032a05c: bl       #0x10034ed4c  ; __merge_dict_cb.cold.1+0xb8c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x128
0x10032a060: mov      x0, x23
0x10032a064: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x130
0x10032a068: ldr      x0, [sp, #0x38]
0x10032a06c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x138
0x10032a070: ldr      x0, [sp, #0x30]
0x10032a074: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x140
0x10032a078: ldur     x8, [x29, #-0x58]
0x10032a07c: ldr      x8, [x8, #0x28]
0x10032a080: cmp      x8, #0
0x10032a084: cset     w22, eq
0x10032a088: cbnz     x21, #0x10032a0e0
0x10032a08c: b        #0x10032a0f4
0x10032a090: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032a094: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032a098: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032a09c: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032a0a0: add      x0, x0, #0x21d  ; c@"-[MobileActivationDaemon validateActivationDataSignature:act"
0x10032a0a4: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x10032a0a8: add      x5, x5, #0xea8  ; cf@"Invalid input(s)."
0x10032a0ac: mov      w1, #0x1d5
0x10032a0b0: mov      x3, #-2
0x10032a0b4: mov      x4, #0
0x10032a0b8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x184
0x10032a0bc: mov      x29, x29
0x10032a0c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x18c
0x10032a0c4: ldur     x9, [x29, #-0x58]
0x10032a0c8: ldr      x8, [x9, #0x28]
0x10032a0cc: str      x0, [x9, #0x28]
0x10032a0d0: mov      x0, x8
0x10032a0d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x1a0
0x10032a0d8: mov      w22, #0
0x10032a0dc: cbz      x21, #0x10032a0f4
0x10032a0e0: tbnz     w22, #0, #0x10032a0f4
0x10032a0e4: ldur     x8, [x29, #-0x58]
0x10032a0e8: ldr      x0, [x8, #0x28]
0x10032a0ec: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x1b8
0x10032a0f0: str      x0, [x21]
0x10032a0f4: add      x0, sp, #0x50
0x10032a0f8: mov      w1, #8
0x10032a0fc: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x1c8
0x10032a100: sub      x0, x29, #0x60
0x10032a104: mov      w1, #8
0x10032a108: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x1d4
0x10032a10c: ldur     x0, [x29, #-0x38]
0x10032a110: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x1dc
0x10032a114: mov      x0, x20
0x10032a118: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x1e4
0x10032a11c: mov      x0, x19
0x10032a120: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x1ec
0x10032a124: mov      x0, x22
0x10032a128: ldp      x29, x30, [sp, #0xd0]
0x10032a12c: ldp      x20, x19, [sp, #0xc0]
0x10032a130: ldp      x22, x21, [sp, #0xb0]
0x10032a134: ldp      x24, x23, [sp, #0xa0]
0x10032a138: add      sp, sp, #0xe0
0x10032a13c: retab    
0x10032a140: mov      x19, x0
0x10032a144: add      x0, sp, #0x50
0x10032a148: mov      w1, #8
0x10032a14c: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x218
0x10032a150: sub      x0, x29, #0x60
0x10032a154: mov      w1, #8
0x10032a158: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x224
0x10032a15c: mov      x0, x19
0x10032a160: bl       #0x10034e7cc  ; __merge_dict_cb.cold.1+0x60c  ; -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x22c
0x10032a164: pacibsp  
0x10032a168: sub      sp, sp, #0x50
0x10032a16c: stp      x24, x23, [sp, #0x10]
0x10032a170: stp      x22, x21, [sp, #0x20]
0x10032a174: stp      x20, x19, [sp, #0x30]
0x10032a178: stp      x29, x30, [sp, #0x40]
0x10032a17c: add      x29, sp, #0x40
0x10032a180: mov      x19, x0
0x10032a184: ldr      x0, [x0, #0x20]
0x10032a188: bl       #0x100351a20  ; objc_msgSend$session  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x24
0x10032a18c: cbz      x0, #0x10032a2c4
0x10032a190: ldr      x0, [x19, #0x20]
0x10032a194: bl       #0x100351a20  ; objc_msgSend$session  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x30
0x10032a198: mov      x20, x0
0x10032a19c: ldr      x0, [x19, #0x28]
0x10032a1a0: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x3c
0x10032a1a4: bl       #0x10034fae0  ; objc_msgSend$bytes  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x40
0x10032a1a8: mov      x21, x0
0x10032a1ac: ldr      x0, [x19, #0x28]
0x10032a1b0: bl       #0x1003511c0  ; objc_msgSend$length  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x4c
0x10032a1b4: mov      x22, x0
0x10032a1b8: ldr      x0, [x19, #0x30]
0x10032a1bc: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x58
0x10032a1c0: bl       #0x10034fae0  ; objc_msgSend$bytes  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x5c
0x10032a1c4: mov      x23, x0
0x10032a1c8: ldr      x0, [x19, #0x30]
0x10032a1cc: bl       #0x1003511c0  ; objc_msgSend$length  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x68
0x10032a1d0: mov      x4, x0
0x10032a1d4: mov      x0, x20
0x10032a1d8: mov      x1, x21
0x10032a1dc: mov      x2, x22
0x10032a1e0: mov      x3, x23
0x10032a1e4: bl       #0x100340d54  ; _mbdz5ztWyQD+0x0  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x80
0x10032a1e8: ldr      x8, [x19, #0x40]
0x10032a1ec: ldr      x8, [x8, #8]
0x10032a1f0: str      w0, [x8, #0x18]
0x10032a1f4: ldr      x8, [x19, #0x40]
0x10032a1f8: ldr      x8, [x8, #8]
0x10032a1fc: ldr      w8, [x8, #0x18]
0x10032a200: cbz      w8, #0x10032a334
0x10032a204: ldr      x0, [x19, #0x20]
0x10032a208: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0xa4
0x10032a20c: mov      x29, x29
0x10032a210: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0xac
0x10032a214: mov      x20, x0
0x10032a218: ldr      x8, [x19, #0x40]
0x10032a21c: ldr      x8, [x8, #8]
0x10032a220: ldrsw    x2, [x8, #0x18]
0x10032a224: adrp     x21, #0x1003c0000  ; page 0x1003c0000
0x10032a228: add      x21, x21, #0x276  ; c@"-[MobileActivationDaemon validateActivationDataSignature:act"
0x10032a22c: mov      w1, #6
0x10032a230: mov      x3, x21
0x10032a234: mov      w4, #0x1e7
0x10032a238: mov      x5, #0
0x10032a23c: mov      x6, #0
0x10032a240: bl       #0x10030dbb0  ; _writeSplunkLog+0x0  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0xdc
0x10032a244: mov      x0, x20
0x10032a248: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0xe4
0x10032a24c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032a250: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032a254: ldr      x22, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032a258: ldr      x0, [x19, #0x30]
0x10032a25c: mov      x2, #0
0x10032a260: bl       #0x10034faa0  ; objc_msgSend$base64EncodedStringWithOptions:  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0xfc
0x10032a264: mov      x29, x29
0x10032a268: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x104
0x10032a26c: mov      x20, x0
0x10032a270: ldr      x8, [x19, #0x40]
0x10032a274: ldr      x8, [x8, #8]  ; -> cf@"com.apple.MobileActivation.ServerErrorDomain"
0x10032a278: ldr      w8, [x8, #0x18]  ; -> c@"GEZERO"
0x10032a27c: stp      x0, x8, [sp]
0x10032a280: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032a284: add      x5, x5, #0x3e8  ; cf@"Failed to verify message signature (%@): %d"
0x10032a288: mov      x0, x21
0x10032a28c: mov      w1, #0x1e8
0x10032a290: mov      x2, x22
0x10032a294: mov      x3, #-0xf
0x10032a298: mov      x4, #0
0x10032a29c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x138
0x10032a2a0: mov      x29, x29
0x10032a2a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x140
0x10032a2a8: ldr      x8, [x19, #0x38]
0x10032a2ac: ldr      x9, [x8, #8]  ; -> __mh_execute_header+0x7c8
0x10032a2b0: ldr      x8, [x9, #0x28]
0x10032a2b4: str      x0, [x9, #0x28]
0x10032a2b8: mov      x0, x8
0x10032a2bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x158
0x10032a2c0: b        #0x10032a308
0x10032a2c4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032a2c8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032a2cc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032a2d0: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032a2d4: add      x0, x0, #0x276  ; c@"-[MobileActivationDaemon validateActivationDataSignature:act"
0x10032a2d8: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032a2dc: add      x5, x5, #0x3a8  ; cf@"Invalid session."
0x10032a2e0: mov      w1, #0x1dc
0x10032a2e4: mov      x3, #-1
0x10032a2e8: mov      x4, #0
0x10032a2ec: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x188
0x10032a2f0: mov      x29, x29
0x10032a2f4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x190
0x10032a2f8: ldr      x8, [x19, #0x38]
0x10032a2fc: ldr      x8, [x8, #8]  ; -> cf@"com.apple.MobileActivation.ServerErrorDomain"
0x10032a300: ldr      x20, [x8, #0x28]  ; -> __mh_execute_header+0x7c8
0x10032a304: str      x0, [x8, #0x28]
0x10032a308: mov      x0, x20
0x10032a30c: ldp      x29, x30, [sp, #0x40]
0x10032a310: ldp      x20, x19, [sp, #0x30]
0x10032a314: ldp      x22, x21, [sp, #0x20]
0x10032a318: ldp      x24, x23, [sp, #0x10]
0x10032a31c: add      sp, sp, #0x50
0x10032a320: autibsp  
0x10032a324: eor      x16, x30, x30, lsl #1
0x10032a328: tbz      x16, #0x3e, #0x10032a330
0x10032a32c: brk      #0xc471
0x10032a330: b        #0x10034f00c
0x10032a334: ldp      x29, x30, [sp, #0x40]
0x10032a338: ldp      x20, x19, [sp, #0x30]
0x10032a33c: ldp      x22, x21, [sp, #0x20]
0x10032a340: ldp      x24, x23, [sp, #0x10]
0x10032a344: add      sp, sp, #0x50
0x10032a348: retab    
0x10032a34c: pacibsp  
0x10032a350: sub      sp, sp, #0x70
0x10032a354: stp      x24, x23, [sp, #0x30]
0x10032a358: stp      x22, x21, [sp, #0x40]
0x10032a35c: stp      x20, x19, [sp, #0x50]
0x10032a360: stp      x29, x30, [sp, #0x60]
0x10032a364: add      x29, sp, #0x60
0x10032a368: mov      x20, x0
0x10032a36c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032a370: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10032a374: ldr      x8, [x8]
0x10032a378: str      x8, [sp, #0x28]
0x10032a37c: mov      x0, x2
0x10032a380: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x34
0x10032a384: mov      x19, x0
0x10032a388: mov      x0, x20
0x10032a38c: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x40
0x10032a390: mov      x29, x29
0x10032a394: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x48
0x10032a398: mov      x21, x0
0x10032a39c: bl       #0x100002290  ; _dataMigrationCompleted+0x0  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x50
0x10032a3a0: mov      x22, x0
0x10032a3a4: mov      x0, x21
0x10032a3a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x5c
0x10032a3ac: tbz      w22, #0, #0x10032a458
0x10032a3b0: mov      x0, x20
0x10032a3b4: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x68
0x10032a3b8: mov      x29, x29
0x10032a3bc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x70
0x10032a3c0: mov      x22, x0
0x10032a3c4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032a3c8: add      x8, x8, #0x668  ; c@"hD?"
0x10032a3cc: ldr      x20, [x8]  ; -> cf@"ActivationState"
0x10032a3d0: mov      x1, #0
0x10032a3d4: mov      x2, x20
0x10032a3d8: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x8c
0x10032a3dc: mov      x29, x29
0x10032a3e0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x94
0x10032a3e4: mov      x23, x0
0x10032a3e8: bl       #0x100002480  ; _isNSString+0x0  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x9c
0x10032a3ec: mov      x29, x29
0x10032a3f0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0xa4
0x10032a3f4: mov      x21, x0
0x10032a3f8: mov      x0, x23
0x10032a3fc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0xb0
0x10032a400: mov      x0, x22
0x10032a404: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0xb8
0x10032a408: cbnz     x21, #0x10032a420
0x10032a40c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032a410: add      x8, x8, #0x340  ; c@"H8?"
0x10032a414: ldr      x0, [x8]  ; -> cf@"Unactivated"
0x10032a418: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0xcc
0x10032a41c: mov      x21, x0
0x10032a420: stp      x20, x21, [sp, #8]
0x10032a424: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032a428: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x10032a42c: add      x2, sp, #0x10
0x10032a430: add      x3, sp, #8
0x10032a434: mov      w4, #1
0x10032a438: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0xec
0x10032a43c: mov      x29, x29
0x10032a440: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0xf4
0x10032a444: mov      x20, x0
0x10032a448: mov      x0, x21
0x10032a44c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x100
0x10032a450: cbnz     x19, #0x10032a4a0
0x10032a454: b        #0x10032a4b8
0x10032a458: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032a45c: add      x8, x8, #0x668  ; c@"hD?"
0x10032a460: ldr      x8, [x8]  ; -> cf@"ActivationState"
0x10032a464: str      x8, [sp, #0x18]
0x10032a468: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032a46c: add      x8, x8, #0x358  ; _kMAActivationStateUnavailable+0x0
0x10032a470: ldr      x8, [x8]  ; -> cf@"Unavailable"
0x10032a474: str      x8, [sp, #0x20]
0x10032a478: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032a47c: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x10032a480: add      x2, sp, #0x20
0x10032a484: add      x3, sp, #0x18
0x10032a488: mov      w4, #1
0x10032a48c: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x140
0x10032a490: mov      x29, x29
0x10032a494: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x148
0x10032a498: mov      x20, x0
0x10032a49c: cbz      x19, #0x10032a4b8
0x10032a4a0: mov      x8, x19
0x10032a4a4: ldr      x9, [x8, #0x10]!  ; -> c@"com.apple.MobileActivation.ErrorDomain"
0x10032a4a8: mov      x0, x19
0x10032a4ac: mov      x1, x20
0x10032a4b0: mov      x2, #0
0x10032a4b4: blraa    x9, x8
0x10032a4b8: mov      x0, x20
0x10032a4bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x170
0x10032a4c0: mov      x0, x19
0x10032a4c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x178
0x10032a4c8: ldr      x8, [sp, #0x28]
0x10032a4cc: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x10032a4d0: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10032a4d4: ldr      x9, [x9]
0x10032a4d8: cmp      x9, x8
0x10032a4dc: b.ne     #0x10032a4f8
0x10032a4e0: ldp      x29, x30, [sp, #0x60]
0x10032a4e4: ldp      x20, x19, [sp, #0x50]
0x10032a4e8: ldp      x22, x21, [sp, #0x40]
0x10032a4ec: ldp      x24, x23, [sp, #0x30]
0x10032a4f0: add      sp, sp, #0x70
0x10032a4f4: retab    
0x10032a4f8: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; -[MobileActivationDaemon getActivationStateWithCompletionBlock:]+0x1ac
0x10032a4fc: pacibsp  
0x10032a500: sub      sp, sp, #0xb0
0x10032a504: stp      x24, x23, [sp, #0x70]
0x10032a508: stp      x22, x21, [sp, #0x80]
0x10032a50c: stp      x20, x19, [sp, #0x90]
0x10032a510: stp      x29, x30, [sp, #0xa0]
0x10032a514: add      x29, sp, #0xa0
0x10032a518: mov      x21, x0
0x10032a51c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032a520: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10032a524: ldr      x8, [x8]
0x10032a528: stur     x8, [x29, #-0x38]
0x10032a52c: mov      x0, x3
0x10032a530: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x34
0x10032a534: mov      x19, x0
0x10032a538: mov      x0, x21
0x10032a53c: bl       #0x10034fb00  ; objc_msgSend$callingProcessName  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x40
0x10032a540: mov      x29, x29
0x10032a544: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x48
0x10032a548: mov      x20, x0
0x10032a54c: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x50
0x10032a550: mov      x29, x29
0x10032a554: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x58
0x10032a558: mov      x22, x0
0x10032a55c: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x60
0x10032a560: mov      x23, x0
0x10032a564: mov      x0, x22
0x10032a568: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x6c
0x10032a56c: cbz      w23, #0x10032a668
0x10032a570: mov      x22, #-0x1111111111111112
0x10032a574: movk     x22, #0xb2b2, lsl #16
0x10032a578: movk     x22, #0xb0b5, lsl #32
0x10032a57c: cmp      x19, x22
0x10032a580: b.eq     #0x10032a5a8
0x10032a584: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x88
0x10032a588: mov      x29, x29
0x10032a58c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x90
0x10032a590: mov      x23, x0
0x10032a594: mov      x1, x19
0x10032a598: bl       #0x10034f12c  ; __merge_dict_cb.cold.1+0xf6c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x9c
0x10032a59c: mov      x22, x0
0x10032a5a0: mov      x0, x23
0x10032a5a4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0xa8
0x10032a5a8: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0xac
0x10032a5ac: mov      x29, x29
0x10032a5b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0xb4
0x10032a5b4: mov      x23, x0
0x10032a5b8: sub      x8, x22, #1
0x10032a5bc: cmn      x8, #3
0x10032a5c0: b.hi     #0x10032a604
0x10032a5c4: mov      x0, x23
0x10032a5c8: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0xcc
0x10032a5cc: cbz      w0, #0x10032a604
0x10032a5d0: strh     wzr, [sp, #0x50]
0x10032a5d4: adrp     x0, #0x100000000  ; page 0x100000000
0x10032a5d8: add      x0, x0, #0  ; __mh_execute_header+0x0
0x10032a5dc: adrp     x4, #0x1003c8000  ; page 0x1003c8000
0x10032a5e0: add      x4, x4, #0x202  ; c@"PerformMigrationXPC"
0x10032a5e4: adrp     x5, #0x1003c8000  ; page 0x1003c8000
0x10032a5e8: add      x5, x5, #0x1ec  ; c@" enableTelemetry=YES "
0x10032a5ec: add      x6, sp, #0x50
0x10032a5f0: mov      x1, x23
0x10032a5f4: mov      w2, #1
0x10032a5f8: mov      x3, x22
0x10032a5fc: mov      w7, #2
0x10032a600: bl       #0x10034e87c  ; __merge_dict_cb.cold.1+0x6bc  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x104
0x10032a604: mov      x0, x23
0x10032a608: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x10c
0x10032a60c: add      x8, sp, #0x20
0x10032a610: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x10032a614: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x10032a618: mov      x17, x8
0x10032a61c: movk     x17, #0x6ae1, lsl #48
0x10032a620: pacda    x16, x17
0x10032a624: str      x16, [sp, #0x20]
0x10032a628: adrp     x9, #0x100353000  ; page 0x100353000
0x10032a62c: ldr      d0, [x9, #0x8a0]
0x10032a630: str      d0, [sp, #0x28]
0x10032a634: add      x8, x8, #0x10
0x10032a638: adrp     x9, #0x1003d2000  ; page 0x1003d2000
0x10032a63c: add      x9, x9, #0x278  ; ___block_descriptor_48_e8_32bs_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x10032a640: adrp     x16, #0x10032a000  ; page 0x10032a000
0x10032a644: add      x16, x16, #0x840  ; ___68-[MobileActivationDaemon performMigrationWithCompletion:completion:]_block_invoke+0x0
0x10032a648: pacia    x16, x8
0x10032a64c: stp      x16, x9, [sp, #0x30]
0x10032a650: stp      x19, x22, [sp, #0x40]
0x10032a654: add      x0, sp, #0x20
0x10032a658: bl       #0x10034f05c  ; __merge_dict_cb.cold.1+0xe9c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x15c
0x10032a65c: mov      x19, x0
0x10032a660: ldr      x0, [sp, #0x40]
0x10032a664: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x168
0x10032a668: bl       #0x100325898  ; _data_migration_supported+0x0  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x16c
0x10032a66c: cbz      w0, #0x10032a6ec
0x10032a670: bl       #0x100325820  ; _is_erase_installed_build+0x0  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x174
0x10032a674: adrp     x8, #0x1003f7000  ; page 0x1003f7000
0x10032a678: add      x8, x8, #0x448  ; cf@"upgrade-install"
0x10032a67c: adrp     x9, #0x1003f7000  ; page 0x1003f7000
0x10032a680: add      x9, x9, #0x428  ; cf@"erase-install"
0x10032a684: cmp      w0, #0
0x10032a688: csel     x8, x9, x8, ne
0x10032a68c: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032a690: add      x0, x0, #0x308  ; c@"-[MobileActivationDaemon performMigrationWithCompletion:comp"
0x10032a694: stp      x20, x8, [sp]
0x10032a698: adrp     x2, #0x1003f7000  ; page 0x1003f7000
0x10032a69c: add      x2, x2, #0x408  ; cf@"Data migration requested by %@ (%@)"
0x10032a6a0: mov      w1, #1
0x10032a6a4: bl       #0x1002d7aec  ; _maLog+0x0  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x1a8
0x10032a6a8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032a6ac: add      x8, x8, #0x2c8  ; _kMAEntitlementSPI+0x0
0x10032a6b0: ldr      x22, [x8]  ; -> cf@"com.apple.mobileactivationd.spi"
0x10032a6b4: mov      x0, x21
0x10032a6b8: mov      x2, x22
0x10032a6bc: bl       #0x100350e20  ; objc_msgSend$isEntitled:  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x1c0
0x10032a6c0: tbz      w0, #0, #0x10032a6f4
0x10032a6c4: mov      x0, x21
0x10032a6c8: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x1cc
0x10032a6cc: mov      x29, x29
0x10032a6d0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x1d4
0x10032a6d4: mov      x22, x0
0x10032a6d8: bl       #0x1002f49ec  ; _preSydroDataMigrationCompleted+0x0  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x1dc
0x10032a6dc: mov      x23, x0
0x10032a6e0: mov      x0, x22
0x10032a6e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x1e8
0x10032a6e8: tbz      w23, #0, #0x10032a7d4
0x10032a6ec: mov      x21, #0
0x10032a6f0: b        #0x10032a774
0x10032a6f4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032a6f8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032a6fc: ldr      x23, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032a700: stur     x22, [x29, #-0x48]
0x10032a704: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032a708: ldr      x8, [x8, #0x198]  ; -> __mh_execute_header+0x19a
0x10032a70c: stur     x8, [x29, #-0x40]
0x10032a710: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032a714: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x10032a718: sub      x2, x29, #0x40
0x10032a71c: sub      x3, x29, #0x48
0x10032a720: mov      w4, #1
0x10032a724: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x228
0x10032a728: mov      x29, x29
0x10032a72c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x230
0x10032a730: mov      x21, x0
0x10032a734: str      x0, [sp]
0x10032a738: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032a73c: add      x0, x0, #0x308  ; c@"-[MobileActivationDaemon performMigrationWithCompletion:comp"
0x10032a740: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032a744: add      x5, x5, #0x468  ; cf@"Client is missing required entitlement: %@"
0x10032a748: mov      w1, #0x234
0x10032a74c: mov      x2, x23
0x10032a750: mov      x3, #-7
0x10032a754: mov      x4, #0
0x10032a758: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x25c
0x10032a75c: mov      x29, x29
0x10032a760: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x264
0x10032a764: mov      x22, x0
0x10032a768: mov      x0, x21
0x10032a76c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x270
0x10032a770: mov      x21, x22
0x10032a774: mov      x8, x19
0x10032a778: ldr      x9, [x8, #0x10]!
0x10032a77c: mov      x0, x19
0x10032a780: mov      x1, #0
0x10032a784: mov      x2, x21
0x10032a788: blraa    x9, x8
0x10032a78c: mov      x0, x20
0x10032a790: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x294
0x10032a794: mov      x0, x21
0x10032a798: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x29c
0x10032a79c: mov      x0, x19
0x10032a7a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x2a4
0x10032a7a4: ldur     x8, [x29, #-0x38]
0x10032a7a8: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x10032a7ac: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10032a7b0: ldr      x9, [x9]
0x10032a7b4: cmp      x9, x8
0x10032a7b8: b.ne     #0x10032a83c
0x10032a7bc: ldp      x29, x30, [sp, #0xa0]
0x10032a7c0: ldp      x20, x19, [sp, #0x90]
0x10032a7c4: ldp      x22, x21, [sp, #0x80]
0x10032a7c8: ldp      x24, x23, [sp, #0x70]
0x10032a7cc: add      sp, sp, #0xb0
0x10032a7d0: retab    
0x10032a7d4: mov      x0, x21
0x10032a7d8: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x2dc
0x10032a7dc: mov      x29, x29
0x10032a7e0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x2e4
0x10032a7e4: mov      x22, x0
0x10032a7e8: str      xzr, [sp, #0x18]
0x10032a7ec: add      x1, sp, #0x18
0x10032a7f0: bl       #0x1002f20f4  ; _performMigration+0x0  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x2f4
0x10032a7f4: mov      x23, x0
0x10032a7f8: ldr      x0, [sp, #0x18]
0x10032a7fc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x300