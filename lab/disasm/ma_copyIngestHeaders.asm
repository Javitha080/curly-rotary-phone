# -MACollectionInterface_copyIngestHeaders:withError:  0x1002e32b4..0x1002e362c  (0x378 bytes, 222 insns)
0x1002e32b4: pacibsp  
0x1002e32b8: sub      sp, sp, #0xd0
0x1002e32bc: stp      x28, x27, [sp, #0x70]
0x1002e32c0: stp      x26, x25, [sp, #0x80]
0x1002e32c4: stp      x24, x23, [sp, #0x90]
0x1002e32c8: stp      x22, x21, [sp, #0xa0]
0x1002e32cc: stp      x20, x19, [sp, #0xb0]
0x1002e32d0: stp      x29, x30, [sp, #0xc0]
0x1002e32d4: add      x29, sp, #0xc0
0x1002e32d8: mov      x20, x3
0x1002e32dc: mov      x22, x0
0x1002e32e0: adrp     x8, #0x1003fb000
0x1002e32e4: ldr      x8, [x8, #0x4a8]
0x1002e32e8: ldr      x8, [x8]
0x1002e32ec: stur     x8, [x29, #-0x58]
0x1002e32f0: mov      x0, x2
0x1002e32f4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002e32f8: mov      x19, x0
0x1002e32fc: mov      x0, x22
0x1002e3300: bl       #0x10034fc00  ; -> _objc_msgSend$collectionLibraryLoaded
0x1002e3304: tbz      w0, #0, #0x1002e346c
0x1002e3308: str      xzr, [sp, #0x10]
0x1002e330c: add      x3, sp, #0x10
0x1002e3310: mov      x0, x22
0x1002e3314: mov      x2, x19
0x1002e3318: bl       #0x1003521e0  ; -> _objc_msgSend$signatureForData:error:
0x1002e331c: mov      x29, x29
0x1002e3320: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3324: mov      x21, x0
0x1002e3328: ldr      x0, [sp, #0x10]
0x1002e332c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002e3330: mov      x24, x0
0x1002e3334: cbz      x21, #0x1002e34b4
0x1002e3338: str      x24, [sp, #8]
0x1002e333c: add      x2, sp, #8
0x1002e3340: mov      x0, x22
0x1002e3344: bl       #0x100352220  ; -> _objc_msgSend$signingKeyPublicKeyWithError:
0x1002e3348: mov      x29, x29
0x1002e334c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3350: mov      x23, x0
0x1002e3354: ldr      x0, [sp, #8]
0x1002e3358: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002e335c: mov      x22, x0
0x1002e3360: mov      x0, x24
0x1002e3364: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e3368: cbz      x23, #0x1002e3510
0x1002e336c: mov      x0, x21
0x1002e3370: mov      x2, #0
0x1002e3374: bl       #0x10034faa0  ; -> _objc_msgSend$base64EncodedStringWithOptions:
0x1002e3378: mov      x29, x29
0x1002e337c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3380: mov      x24, x0
0x1002e3384: mov      x0, x23
0x1002e3388: mov      x2, #0
0x1002e338c: bl       #0x10034faa0  ; -> _objc_msgSend$base64EncodedStringWithOptions:
0x1002e3390: mov      x29, x29
0x1002e3394: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3398: mov      x25, x0
0x1002e339c: cbz      x24, #0x1002e3560
0x1002e33a0: cbz      x25, #0x1002e3560
0x1002e33a4: adrp     x8, #0x1003d1000
0x1002e33a8: add      x8, x8, #0xbd0
0x1002e33ac: ldr      x8, [x8]
0x1002e33b0: adrp     x9, #0x1003d1000
0x1002e33b4: add      x9, x9, #0xbc8
0x1002e33b8: ldr      x9, [x9]
0x1002e33bc: stp      x8, x9, [sp, #0x18]
0x1002e33c0: stp      x24, x25, [sp, #0x40]
0x1002e33c4: adrp     x8, #0x1003d1000
0x1002e33c8: add      x8, x8, #0xe58
0x1002e33cc: ldr      x8, [x8]
0x1002e33d0: adrp     x9, #0x1003ed000
0x1002e33d4: add      x9, x9, #0xc28  ; STR 'application/octet-stream'
0x1002e33d8: adrp     x10, #0x1003ed000
0x1002e33dc: add      x10, x10, #0xc48  ; STR 'User-Agent'
0x1002e33e0: stp      x8, x10, [sp, #0x28]
0x1002e33e4: adrp     x8, #0x1003d1000
0x1002e33e8: add      x8, x8, #0x298
0x1002e33ec: ldr      x8, [x8]
0x1002e33f0: stp      x9, x8, [sp, #0x50]
0x1002e33f4: adrp     x8, #0x1003d1000
0x1002e33f8: add      x8, x8, #0xe68
0x1002e33fc: ldr      x8, [x8]
0x1002e3400: str      x8, [sp, #0x38]
0x1002e3404: adrp     x8, #0x1003fb000
0x1002e3408: ldr      x0, [x8, #0x260]
0x1002e340c: bl       #0x10034f5e0  ; -> _objc_msgSend$UUID
0x1002e3410: mov      x29, x29
0x1002e3414: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3418: mov      x27, x0
0x1002e341c: bl       #0x10034f600  ; -> _objc_msgSend$UUIDString
0x1002e3420: mov      x29, x29
0x1002e3424: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3428: mov      x28, x0
0x1002e342c: str      x0, [sp, #0x60]
0x1002e3430: adrp     x8, #0x1003fb000
0x1002e3434: ldr      x0, [x8, #0x138]
0x1002e3438: add      x2, sp, #0x40
0x1002e343c: add      x3, sp, #0x18
0x1002e3440: mov      w4, #5
0x1002e3444: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x1002e3448: mov      x29, x29
0x1002e344c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3450: mov      x26, x0
0x1002e3454: mov      x0, x28
0x1002e3458: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e345c: mov      x0, x27
0x1002e3460: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e3464: cbnz     x20, #0x1002e35ac
0x1002e3468: b        #0x1002e35bc  ; -> -[MACollectionInterface copyIngestHeaders:withError:]+0x308
0x1002e346c: adrp     x8, #0x1003d1000
0x1002e3470: add      x8, x8, #0x120
0x1002e3474: ldr      x2, [x8]
0x1002e3478: adrp     x0, #0x1003b5000
0x1002e347c: add      x0, x0, #0xcc5
0x1002e3480: adrp     x5, #0x1003ed000
0x1002e3484: add      x5, x5, #0xb48  ; STR 'Collection library not loaded.'
0x1002e3488: mov      w1, #0x158
0x1002e348c: mov      x3, #-1
0x1002e3490: mov      x4, #0
0x1002e3494: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002e3498: mov      x29, x29
0x1002e349c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e34a0: mov      x22, x0
0x1002e34a4: mov      x24, #0
0x1002e34a8: mov      x25, #0
0x1002e34ac: mov      x21, #0
0x1002e34b0: b        #0x1002e3500  ; -> -[MACollectionInterface copyIngestHeaders:withError:]+0x24c
0x1002e34b4: adrp     x8, #0x1003d1000
0x1002e34b8: add      x8, x8, #0x120
0x1002e34bc: ldr      x2, [x8]
0x1002e34c0: str      x24, [sp]
0x1002e34c4: adrp     x0, #0x1003b5000
0x1002e34c8: add      x0, x0, #0xcc5
0x1002e34cc: adrp     x5, #0x1003ed000
0x1002e34d0: add      x5, x5, #0xbc8  ; STR 'Failed to create signature for data: %@'
0x1002e34d4: mov      w1, #0x160
0x1002e34d8: mov      x3, #-1
0x1002e34dc: mov      x4, #0
0x1002e34e0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002e34e4: mov      x29, x29
0x1002e34e8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e34ec: mov      x22, x0
0x1002e34f0: mov      x0, x24
0x1002e34f4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e34f8: mov      x24, #0
0x1002e34fc: mov      x25, #0
0x1002e3500: mov      x23, #0
0x1002e3504: mov      x26, #0
0x1002e3508: cbnz     x20, #0x1002e35ac
0x1002e350c: b        #0x1002e35bc  ; -> -[MACollectionInterface copyIngestHeaders:withError:]+0x308
0x1002e3510: adrp     x8, #0x1003d1000
0x1002e3514: add      x8, x8, #0x120
0x1002e3518: ldr      x2, [x8]
0x1002e351c: str      x22, [sp]
0x1002e3520: adrp     x0, #0x1003b5000
0x1002e3524: add      x0, x0, #0xcc5
0x1002e3528: adrp     x5, #0x1003ed000
0x1002e352c: add      x5, x5, #0xbe8  ; STR 'Failed to copy signing key public key: %@'
0x1002e3530: mov      w1, #0x166
0x1002e3534: mov      x3, #-1
0x1002e3538: mov      x4, #0
0x1002e353c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002e3540: mov      x29, x29
0x1002e3544: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3548: mov      x27, x0
0x1002e354c: mov      x0, x22
0x1002e3550: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e3554: mov      x24, #0
0x1002e3558: mov      x25, #0
0x1002e355c: b        #0x1002e35a0  ; -> -[MACollectionInterface copyIngestHeaders:withError:]+0x2ec
0x1002e3560: adrp     x8, #0x1003d1000
0x1002e3564: add      x8, x8, #0x120
0x1002e3568: ldr      x2, [x8]
0x1002e356c: adrp     x0, #0x1003b5000
0x1002e3570: add      x0, x0, #0xcc5
0x1002e3574: adrp     x5, #0x1003ed000
0x1002e3578: add      x5, x5, #0xc08  ; STR 'Failed to encode data as string.'
0x1002e357c: mov      w1, #0x170
0x1002e3580: mov      x3, #-1
0x1002e3584: mov      x4, #0
0x1002e3588: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002e358c: mov      x29, x29
0x1002e3590: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e3594: mov      x27, x0
0x1002e3598: mov      x0, x22
0x1002e359c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e35a0: mov      x26, #0
0x1002e35a4: mov      x22, x27
0x1002e35a8: cbz      x20, #0x1002e35bc
0x1002e35ac: cbnz     x26, #0x1002e35bc
0x1002e35b0: mov      x0, x22
0x1002e35b4: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002e35b8: str      x22, [x20]
0x1002e35bc: mov      x0, x22
0x1002e35c0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e35c4: mov      x0, x23
0x1002e35c8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e35cc: mov      x0, x21
0x1002e35d0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e35d4: mov      x0, x25
0x1002e35d8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e35dc: mov      x0, x24
0x1002e35e0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e35e4: mov      x0, x19
0x1002e35e8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e35ec: ldur     x8, [x29, #-0x58]
0x1002e35f0: adrp     x9, #0x1003fb000
0x1002e35f4: ldr      x9, [x9, #0x4a8]
0x1002e35f8: ldr      x9, [x9]
0x1002e35fc: cmp      x9, x8
0x1002e3600: b.ne     #0x1002e3628
0x1002e3604: mov      x0, x26
0x1002e3608: ldp      x29, x30, [sp, #0xc0]
0x1002e360c: ldp      x20, x19, [sp, #0xb0]
0x1002e3610: ldp      x22, x21, [sp, #0xa0]
0x1002e3614: ldp      x24, x23, [sp, #0x90]
0x1002e3618: ldp      x26, x25, [sp, #0x80]
0x1002e361c: ldp      x28, x27, [sp, #0x70]
0x1002e3620: add      sp, sp, #0xd0
0x1002e3624: retab    
0x1002e3628: bl       #0x10034e80c  ; -> IMPORT ___stack_chk_fail
