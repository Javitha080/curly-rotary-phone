# ___88-MobileActivationDaemon_validateActivationDataSignature:activationSignature:withError:_block_invoke  0x10032a164..0x10032a34c  (0x1e8 bytes, 122 insns)
0x10032a164: pacibsp  
0x10032a168: sub      sp, sp, #0x50
0x10032a16c: stp      x24, x23, [sp, #0x10]
0x10032a170: stp      x22, x21, [sp, #0x20]
0x10032a174: stp      x20, x19, [sp, #0x30]
0x10032a178: stp      x29, x30, [sp, #0x40]
0x10032a17c: add      x29, sp, #0x40
0x10032a180: mov      x19, x0
0x10032a184: ldr      x0, [x0, #0x20]
0x10032a188: bl       #0x100351a20  ; -> _objc_msgSend$session
0x10032a18c: cbz      x0, #0x10032a2c4
0x10032a190: ldr      x0, [x19, #0x20]
0x10032a194: bl       #0x100351a20  ; -> _objc_msgSend$session
0x10032a198: mov      x20, x0
0x10032a19c: ldr      x0, [x19, #0x28]
0x10032a1a0: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x10032a1a4: bl       #0x10034fae0  ; -> _objc_msgSend$bytes
0x10032a1a8: mov      x21, x0
0x10032a1ac: ldr      x0, [x19, #0x28]
0x10032a1b0: bl       #0x1003511c0  ; -> _objc_msgSend$length
0x10032a1b4: mov      x22, x0
0x10032a1b8: ldr      x0, [x19, #0x30]
0x10032a1bc: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x10032a1c0: bl       #0x10034fae0  ; -> _objc_msgSend$bytes
0x10032a1c4: mov      x23, x0
0x10032a1c8: ldr      x0, [x19, #0x30]
0x10032a1cc: bl       #0x1003511c0  ; -> _objc_msgSend$length
0x10032a1d0: mov      x4, x0
0x10032a1d4: mov      x0, x20
0x10032a1d8: mov      x1, x21
0x10032a1dc: mov      x2, x22
0x10032a1e0: mov      x3, x23
0x10032a1e4: bl       #0x100340d54  ; -> _mbdz5ztWyQD
0x10032a1e8: ldr      x8, [x19, #0x40]
0x10032a1ec: ldr      x8, [x8, #8]
0x10032a1f0: str      w0, [x8, #0x18]
0x10032a1f4: ldr      x8, [x19, #0x40]
0x10032a1f8: ldr      x8, [x8, #8]
0x10032a1fc: ldr      w8, [x8, #0x18]
0x10032a200: cbz      w8, #0x10032a334
0x10032a204: ldr      x0, [x19, #0x20]
0x10032a208: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032a20c: mov      x29, x29
0x10032a210: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a214: mov      x20, x0
0x10032a218: ldr      x8, [x19, #0x40]
0x10032a21c: ldr      x8, [x8, #8]
0x10032a220: ldrsw    x2, [x8, #0x18]
0x10032a224: adrp     x21, #0x1003c0000
0x10032a228: add      x21, x21, #0x276
0x10032a22c: mov      w1, #6
0x10032a230: mov      x3, x21
0x10032a234: mov      w4, #0x1e7
0x10032a238: mov      x5, #0
0x10032a23c: mov      x6, #0
0x10032a240: bl       #0x10030dbb0  ; -> _writeSplunkLog
0x10032a244: mov      x0, x20
0x10032a248: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a24c: adrp     x8, #0x1003d1000
0x10032a250: add      x8, x8, #0x120
0x10032a254: ldr      x22, [x8]
0x10032a258: ldr      x0, [x19, #0x30]
0x10032a25c: mov      x2, #0
0x10032a260: bl       #0x10034faa0  ; -> _objc_msgSend$base64EncodedStringWithOptions:
0x10032a264: mov      x29, x29
0x10032a268: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a26c: mov      x20, x0
0x10032a270: ldr      x8, [x19, #0x40]
0x10032a274: ldr      x8, [x8, #8]
0x10032a278: ldr      w8, [x8, #0x18]
0x10032a27c: stp      x0, x8, [sp]
0x10032a280: adrp     x5, #0x1003f7000
0x10032a284: add      x5, x5, #0x3e8  ; STR 'Failed to verify message signature (%@): %d'
0x10032a288: mov      x0, x21
0x10032a28c: mov      w1, #0x1e8
0x10032a290: mov      x2, x22
0x10032a294: mov      x3, #-0xf
0x10032a298: mov      x4, #0
0x10032a29c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10032a2a0: mov      x29, x29
0x10032a2a4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a2a8: ldr      x8, [x19, #0x38]
0x10032a2ac: ldr      x9, [x8, #8]
0x10032a2b0: ldr      x8, [x9, #0x28]
0x10032a2b4: str      x0, [x9, #0x28]
0x10032a2b8: mov      x0, x8
0x10032a2bc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a2c0: b        #0x10032a308  ; -> ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x1a4
0x10032a2c4: adrp     x8, #0x1003d1000
0x10032a2c8: add      x8, x8, #0x120
0x10032a2cc: ldr      x2, [x8]
0x10032a2d0: adrp     x0, #0x1003c0000
0x10032a2d4: add      x0, x0, #0x276
0x10032a2d8: adrp     x5, #0x1003f7000
0x10032a2dc: add      x5, x5, #0x3a8  ; STR 'Invalid session.'
0x10032a2e0: mov      w1, #0x1dc
0x10032a2e4: mov      x3, #-1
0x10032a2e8: mov      x4, #0
0x10032a2ec: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10032a2f0: mov      x29, x29
0x10032a2f4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a2f8: ldr      x8, [x19, #0x38]
0x10032a2fc: ldr      x8, [x8, #8]
0x10032a300: ldr      x20, [x8, #0x28]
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
0x10032a330: b        #0x10034f00c  ; -> IMPORT _objc_release
0x10032a334: ldp      x29, x30, [sp, #0x40]
0x10032a338: ldp      x20, x19, [sp, #0x30]
0x10032a33c: ldp      x22, x21, [sp, #0x20]
0x10032a340: ldp      x24, x23, [sp, #0x10]
0x10032a344: add      sp, sp, #0x50
0x10032a348: retab    

# --- string refs ---
0x10032a284 STR 'Failed to verify message signature (%@): %d'
0x10032a2dc STR 'Invalid session.'

# --- calls ---
0x10032a188 bl _objc_msgSend$session
0x10032a194 bl _objc_msgSend$session
0x10032a1a0 bl IMPORT _objc_retainAutorelease
0x10032a1a4 bl _objc_msgSend$bytes
0x10032a1b0 bl _objc_msgSend$length
0x10032a1bc bl IMPORT _objc_retainAutorelease
0x10032a1c0 bl _objc_msgSend$bytes
0x10032a1cc bl _objc_msgSend$length
0x10032a1e4 bl _mbdz5ztWyQD
0x10032a208 bl _objc_msgSend$dark
0x10032a210 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032a240 bl _writeSplunkLog
0x10032a248 bl IMPORT _objc_release
0x10032a260 bl _objc_msgSend$base64EncodedStringWithOptions:
0x10032a268 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032a29c bl _createMobileActivationError
0x10032a2a4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032a2bc bl IMPORT _objc_release
0x10032a2c0 b ___88-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke+0x1a4
0x10032a2ec bl _createMobileActivationError
0x10032a2f4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032a330 b IMPORT _objc_release
