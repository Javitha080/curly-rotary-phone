# -MACollectionInterface_signingKeyPublicKeyWithError:  0x1002e308c..0x1002e31b0  (0x124 bytes, 73 insns)
0x1002e308c: pacibsp  
0x1002e3090: sub      sp, sp, #0x40
0x1002e3094: stp      x22, x21, [sp, #0x10]
0x1002e3098: stp      x20, x19, [sp, #0x20]
0x1002e309c: stp      x29, x30, [sp, #0x30]
0x1002e30a0: add      x29, sp, #0x30
0x1002e30a4: mov      x20, x2
0x1002e30a8: str      xzr, [sp, #8]
0x1002e30ac: bl       #0x100352200  ; -> _objc_msgSend$signingKey
0x1002e30b0: bl       #0x10034e59c  ; -> IMPORT _SecKeyCopyPublicKey
0x1002e30b4: mov      x19, x0
0x1002e30b8: cbz      x0, #0x1002e30dc
0x1002e30bc: add      x1, sp, #8
0x1002e30c0: mov      x0, x19
0x1002e30c4: bl       #0x10034e58c  ; -> IMPORT _SecKeyCopyExternalRepresentation
0x1002e30c8: cbz      x0, #0x1002e3108
0x1002e30cc: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002e30d0: mov      x22, x0
0x1002e30d4: mov      x21, #0
0x1002e30d8: b        #0x1002e315c  ; -> -[MACollectionInterface signingKeyPublicKeyWithError:]+0xd0
0x1002e30dc: adrp     x8, #0x1003d1000
0x1002e30e0: add      x8, x8, #0x120
0x1002e30e4: ldr      x2, [x8]
0x1002e30e8: adrp     x0, #0x1003b5000
0x1002e30ec: add      x0, x0, #0xc1e
0x1002e30f0: adrp     x5, #0x1003ed000
0x1002e30f4: add      x5, x5, #0xb88  ; STR 'Failed to copy RK public key.'
0x1002e30f8: mov      w1, #0x11a
0x1002e30fc: mov      x3, #-1
0x1002e3100: mov      x4, #0
0x1002e3104: b        #0x1002e3130  ; -> -[MACollectionInterface signingKeyPublicKeyWithError:]+0xa4
0x1002e3108: adrp     x8, #0x1003d1000
0x1002e310c: add      x8, x8, #0x120
0x1002e3110: ldr      x2, [x8]
0x1002e3114: ldr      x4, [sp, #8]
0x1002e3118: adrp     x0, #0x1003b5000
0x1002e311c: add      x0, x0, #0xc1e
0x1002e3120: adrp     x5, #0x1003ed000
0x1002e3124: add      x5, x5, #0xba8  ; STR 'Failed to RK public key as data.'
0x1002e3128: mov      w1, #0x120
0x1002e312c: mov      x3, #-1
0x1002e3130: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002e3134: mov      x29, x29
0x1002e3138: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e313c: mov      x21, x0
0x1002e3140: cbz      x20, #0x1002e3158
0x1002e3144: mov      x0, x21
0x1002e3148: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002e314c: mov      x22, #0
0x1002e3150: str      x21, [x20]
0x1002e3154: b        #0x1002e315c  ; -> -[MACollectionInterface signingKeyPublicKeyWithError:]+0xd0
0x1002e3158: mov      x22, #0
0x1002e315c: ldr      x0, [sp, #8]
0x1002e3160: cbz      x0, #0x1002e3168
0x1002e3164: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002e3168: str      xzr, [sp, #8]
0x1002e316c: cbz      x19, #0x1002e3178
0x1002e3170: mov      x0, x19
0x1002e3174: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002e3178: mov      x0, x21
0x1002e317c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e3180: mov      x0, x22
0x1002e3184: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e3188: mov      x0, x22
0x1002e318c: ldp      x29, x30, [sp, #0x30]
0x1002e3190: ldp      x20, x19, [sp, #0x20]
0x1002e3194: ldp      x22, x21, [sp, #0x10]
0x1002e3198: add      sp, sp, #0x40
0x1002e319c: autibsp  
0x1002e31a0: eor      x16, x30, x30, lsl #1
0x1002e31a4: tbz      x16, #0x3e, #0x1002e31ac
0x1002e31a8: brk      #0xc471
0x1002e31ac: b        #0x10034ef5c  ; -> IMPORT _objc_autoreleaseReturnValue

# --- string refs ---
0x1002e30f4 STR 'Failed to copy RK public key.'
0x1002e3124 STR 'Failed to RK public key as data.'

# --- calls ---
0x1002e30ac bl _objc_msgSend$signingKey
0x1002e30b0 bl IMPORT _SecKeyCopyPublicKey
0x1002e30c4 bl IMPORT _SecKeyCopyExternalRepresentation
0x1002e30cc bl IMPORT _objc_retain
0x1002e30d8 b -[MACollectionInterface signingKeyPublicKeyWithError:]+0xd0
0x1002e3104 b -[MACollectionInterface signingKeyPublicKeyWithError:]+0xa4
0x1002e3130 bl _createMobileActivationError
0x1002e3138 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3148 bl IMPORT _objc_retainAutorelease
0x1002e3154 b -[MACollectionInterface signingKeyPublicKeyWithError:]+0xd0
0x1002e3164 bl IMPORT _CFRelease
0x1002e3174 bl IMPORT _CFRelease
0x1002e317c bl IMPORT _objc_release
0x1002e3184 bl IMPORT _objc_release
0x1002e31ac b IMPORT _objc_autoreleaseReturnValue
