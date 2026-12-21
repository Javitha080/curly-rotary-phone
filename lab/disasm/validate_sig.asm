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