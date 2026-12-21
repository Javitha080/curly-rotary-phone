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