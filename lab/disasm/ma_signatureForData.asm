# -MACollectionInterface_signatureForData:error:  0x1002e31b0..0x1002e32b4  (0x104 bytes, 65 insns)
0x1002e31b0: pacibsp  
0x1002e31b4: sub      sp, sp, #0x40
0x1002e31b8: stp      x22, x21, [sp, #0x10]
0x1002e31bc: stp      x20, x19, [sp, #0x20]
0x1002e31c0: stp      x29, x30, [sp, #0x30]
0x1002e31c4: add      x29, sp, #0x30
0x1002e31c8: mov      x19, x3
0x1002e31cc: mov      x20, x0
0x1002e31d0: str      xzr, [sp, #8]
0x1002e31d4: mov      x0, x2
0x1002e31d8: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002e31dc: mov      x21, x0
0x1002e31e0: mov      x0, x20
0x1002e31e4: bl       #0x100352200  ; -> _objc_msgSend$signingKey
0x1002e31e8: adrp     x8, #0x1003fb000
0x1002e31ec: ldr      x8, [x8, #0x380]
0x1002e31f0: ldr      x1, [x8]
0x1002e31f4: add      x3, sp, #8
0x1002e31f8: mov      x2, x21
0x1002e31fc: bl       #0x10034e5fc  ; -> IMPORT _SecKeyCreateSignature
0x1002e3200: mov      x20, x0
0x1002e3204: mov      x0, x21
0x1002e3208: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e320c: cbz      x20, #0x1002e3220
0x1002e3210: mov      x0, x20
0x1002e3214: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002e3218: mov      x21, #0
0x1002e321c: b        #0x1002e3258  ; -> -[MACollectionInterface signatureForData:error:]+0xa8
0x1002e3220: adrp     x8, #0x1003d1000
0x1002e3224: add      x8, x8, #0x120
0x1002e3228: ldr      x2, [x8]
0x1002e322c: ldr      x4, [sp, #8]
0x1002e3230: adrp     x0, #0x1003b5000
0x1002e3234: add      x0, x0, #0xc94
0x1002e3238: adrp     x5, #0x1003ec000
0x1002e323c: add      x5, x5, #0xda8  ; STR 'Failed to sign activation data with ref key.'
0x1002e3240: mov      w1, #0x13d
0x1002e3244: mov      x3, #-1
0x1002e3248: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002e324c: mov      x29, x29
0x1002e3250: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3254: mov      x21, x0
0x1002e3258: ldr      x0, [sp, #8]
0x1002e325c: cbz      x0, #0x1002e3264
0x1002e3260: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002e3264: str      xzr, [sp, #8]
0x1002e3268: cbz      x19, #0x1002e327c
0x1002e326c: cbnz     x20, #0x1002e327c
0x1002e3270: mov      x0, x21
0x1002e3274: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002e3278: str      x21, [x19]
0x1002e327c: mov      x0, x21
0x1002e3280: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e3284: mov      x0, x20
0x1002e3288: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e328c: mov      x0, x20
0x1002e3290: ldp      x29, x30, [sp, #0x30]
0x1002e3294: ldp      x20, x19, [sp, #0x20]
0x1002e3298: ldp      x22, x21, [sp, #0x10]
0x1002e329c: add      sp, sp, #0x40
0x1002e32a0: autibsp  
0x1002e32a4: eor      x16, x30, x30, lsl #1
0x1002e32a8: tbz      x16, #0x3e, #0x1002e32b0
0x1002e32ac: brk      #0xc471
0x1002e32b0: b        #0x10034ef5c  ; -> IMPORT _objc_autoreleaseReturnValue

# --- string refs ---
0x1002e323c STR 'Failed to sign activation data with ref key.'

# --- calls ---
0x1002e31d8 bl IMPORT _objc_retain
0x1002e31e4 bl _objc_msgSend$signingKey
0x1002e31fc bl IMPORT _SecKeyCreateSignature
0x1002e3208 bl IMPORT _objc_release
0x1002e3214 bl IMPORT _objc_retain
0x1002e321c b -[MACollectionInterface signatureForData:error:]+0xa8
0x1002e3248 bl _createMobileActivationError
0x1002e3250 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3260 bl IMPORT _CFRelease
0x1002e3274 bl IMPORT _objc_retainAutorelease
0x1002e3280 bl IMPORT _objc_release
0x1002e3288 bl IMPORT _objc_release
0x1002e32b0 b IMPORT _objc_autoreleaseReturnValue
