# -MACollectionInterface_signingKey  0x1002e2768..0x1002e29ac  (0x244 bytes, 145 insns)
0x1002e2768: pacibsp  
0x1002e276c: sub      sp, sp, #0xa0
0x1002e2770: stp      x24, x23, [sp, #0x60]
0x1002e2774: stp      x22, x21, [sp, #0x70]
0x1002e2778: stp      x20, x19, [sp, #0x80]
0x1002e277c: stp      x29, x30, [sp, #0x90]
0x1002e2780: add      x29, sp, #0x90
0x1002e2784: mov      x19, x0
0x1002e2788: adrp     x8, #0x1003fb000
0x1002e278c: ldr      x8, [x8, #0x4a8]
0x1002e2790: ldr      x8, [x8]
0x1002e2794: stur     x8, [x29, #-0x38]
0x1002e2798: adrp     x8, #0x1003fb000
0x1002e279c: ldr      x8, [x8, #0x300]
0x1002e27a0: ldr      x0, [x8]
0x1002e27a4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002e27a8: mov      x20, x0
0x1002e27ac: str      xzr, [sp, #0x10]
0x1002e27b0: ldr      x8, [x19, #0x10]
0x1002e27b4: cbz      x8, #0x1002e27c4
0x1002e27b8: mov      x21, #0
0x1002e27bc: mov      x23, #0
0x1002e27c0: b        #0x1002e2958  ; -> -[MACollectionInterface signingKey]+0x1f0
0x1002e27c4: adrp     x8, #0x1003fb000
0x1002e27c8: ldr      x0, [x8, #0x40]
0x1002e27cc: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002e27d0: mov      x29, x29
0x1002e27d4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e27d8: mov      x22, x0
0x1002e27dc: adrp     x2, #0x1003ec000
0x1002e27e0: add      x2, x2, #0xc68  ; STR 'HasPKA'
0x1002e27e4: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002e27e8: mov      x21, x0
0x1002e27ec: mov      x0, x22
0x1002e27f0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e27f4: mov      x0, x21
0x1002e27f8: bl       #0x10000240c  ; -> _isNSNumber
0x1002e27fc: mov      x29, x29
0x1002e2800: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e2804: mov      x22, x0
0x1002e2808: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e280c: cbz      x22, #0x1002e2914
0x1002e2810: mov      x0, x21
0x1002e2814: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002e2818: cbz      w0, #0x1002e283c
0x1002e281c: adrp     x8, #0x1003fb000
0x1002e2820: ldr      x8, [x8, #0x308]
0x1002e2824: ldr      x0, [x8]
0x1002e2828: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002e282c: mov      x22, x0
0x1002e2830: mov      x0, x20
0x1002e2834: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e2838: mov      x20, x22
0x1002e283c: adrp     x8, #0x1003fb000
0x1002e2840: ldr      x8, [x8, #0x2c0]
0x1002e2844: ldr      x1, [x8]
0x1002e2848: add      x3, sp, #0x10
0x1002e284c: mov      x0, #0
0x1002e2850: mov      w2, #0x40000000
0x1002e2854: bl       #0x10034e42c  ; -> IMPORT _SecAccessControlCreateWithFlags
0x1002e2858: cbz      x0, #0x1002e2928
0x1002e285c: mov      x22, x0
0x1002e2860: adrp     x8, #0x1003fb000
0x1002e2864: ldr      x8, [x8, #0x2d8]
0x1002e2868: ldr      x8, [x8]
0x1002e286c: adrp     x9, #0x1003fb000
0x1002e2870: ldr      x9, [x9, #0x190]
0x1002e2874: adrp     x10, #0x1003fb000
0x1002e2878: ldr      x10, [x10, #0x338]
0x1002e287c: ldr      x10, [x10]
0x1002e2880: stp      x8, x10, [sp, #0x18]
0x1002e2884: adrp     x8, #0x1003fb000
0x1002e2888: ldr      x8, [x8, #0x340]
0x1002e288c: ldr      x8, [x8]
0x1002e2890: stp      x9, x8, [sp, #0x38]
0x1002e2894: adrp     x8, #0x1003fb000
0x1002e2898: ldr      x8, [x8, #0x2f8]
0x1002e289c: ldr      x8, [x8]
0x1002e28a0: adrp     x9, #0x1003fb000
0x1002e28a4: ldr      x9, [x9, #0x2a0]
0x1002e28a8: ldr      x9, [x9]
0x1002e28ac: stp      x8, x9, [sp, #0x28]
0x1002e28b0: stp      x20, x0, [sp, #0x48]
0x1002e28b4: adrp     x8, #0x1003fb000
0x1002e28b8: ldr      x0, [x8, #0x138]
0x1002e28bc: add      x2, sp, #0x38
0x1002e28c0: add      x3, sp, #0x18
0x1002e28c4: mov      w4, #4
0x1002e28c8: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x1002e28cc: mov      x29, x29
0x1002e28d0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e28d4: mov      x23, x0
0x1002e28d8: add      x1, sp, #0x10
0x1002e28dc: bl       #0x10034e5ec  ; -> IMPORT _SecKeyCreateRandomKey
0x1002e28e0: str      x0, [x19, #0x10]
0x1002e28e4: cbnz     x0, #0x1002e2908
0x1002e28e8: ldr      x8, [sp, #0x10]
0x1002e28ec: adrp     x0, #0x1003b5000
0x1002e28f0: add      x0, x0, #0xa54
0x1002e28f4: str      x8, [sp]
0x1002e28f8: adrp     x2, #0x1003ed000
0x1002e28fc: add      x2, x2, #0xa68  ; STR 'Failed to create ref key: %@'
0x1002e2900: mov      w1, #0
0x1002e2904: bl       #0x1002d7aec  ; -> _maLog
0x1002e2908: mov      x0, x22
0x1002e290c: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002e2910: b        #0x1002e294c  ; -> -[MACollectionInterface signingKey]+0x1e4
0x1002e2914: adrp     x0, #0x1003b5000
0x1002e2918: add      x0, x0, #0xa54
0x1002e291c: adrp     x2, #0x1003ec000
0x1002e2920: add      x2, x2, #0xc88  ; STR 'Failed to retrieve PKA state.'
0x1002e2924: b        #0x1002e2940  ; -> -[MACollectionInterface signingKey]+0x1d8
0x1002e2928: ldr      x8, [sp, #0x10]
0x1002e292c: adrp     x0, #0x1003b5000
0x1002e2930: add      x0, x0, #0xa54
0x1002e2934: str      x8, [sp]
0x1002e2938: adrp     x2, #0x1003ed000
0x1002e293c: add      x2, x2, #0xa48  ; STR 'Failed to create access control: %@'
0x1002e2940: mov      w1, #0
0x1002e2944: bl       #0x1002d7aec  ; -> _maLog
0x1002e2948: mov      x23, #0
0x1002e294c: ldr      x0, [sp, #0x10]
0x1002e2950: cbz      x0, #0x1002e2958
0x1002e2954: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002e2958: ldr      x19, [x19, #0x10]
0x1002e295c: mov      x0, x23
0x1002e2960: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e2964: mov      x0, x21
0x1002e2968: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e296c: mov      x0, x20
0x1002e2970: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e2974: ldur     x8, [x29, #-0x38]
0x1002e2978: adrp     x9, #0x1003fb000
0x1002e297c: ldr      x9, [x9, #0x4a8]
0x1002e2980: ldr      x9, [x9]
0x1002e2984: cmp      x9, x8
0x1002e2988: b.ne     #0x1002e29a8
0x1002e298c: mov      x0, x19
0x1002e2990: ldp      x29, x30, [sp, #0x90]
0x1002e2994: ldp      x20, x19, [sp, #0x80]
0x1002e2998: ldp      x22, x21, [sp, #0x70]
0x1002e299c: ldp      x24, x23, [sp, #0x60]
0x1002e29a0: add      sp, sp, #0xa0
0x1002e29a4: retab    
0x1002e29a8: bl       #0x10034e80c  ; -> IMPORT ___stack_chk_fail

# --- string refs ---
0x1002e27e0 STR 'HasPKA'
0x1002e28fc STR 'Failed to create ref key: %@'
0x1002e2920 STR 'Failed to retrieve PKA state.'
0x1002e293c STR 'Failed to create access control: %@'

# --- calls ---
0x1002e27a4 bl IMPORT _objc_retain
0x1002e27c0 b -[MACollectionInterface signingKey]+0x1f0
0x1002e27cc bl _objc_msgSend$getSharedInstance
0x1002e27d4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002e27e4 bl _objc_msgSend$copyAnswer:
0x1002e27f0 bl IMPORT _objc_release
0x1002e27f8 bl _isNSNumber
0x1002e2800 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002e2808 bl IMPORT _objc_release
0x1002e2814 bl _objc_msgSend$boolValue
0x1002e2828 bl IMPORT _objc_retain
0x1002e2834 bl IMPORT _objc_release
0x1002e2854 bl IMPORT _SecAccessControlCreateWithFlags
0x1002e28c8 bl _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x1002e28d0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002e28dc bl IMPORT _SecKeyCreateRandomKey
0x1002e2904 bl _maLog
0x1002e290c bl IMPORT _CFRelease
0x1002e2910 b -[MACollectionInterface signingKey]+0x1e4
0x1002e2924 b -[MACollectionInterface signingKey]+0x1d8
0x1002e2944 bl _maLog
0x1002e2954 bl IMPORT _CFRelease
0x1002e2960 bl IMPORT _objc_release
0x1002e2968 bl IMPORT _objc_release
0x1002e2970 bl IMPORT _objc_release
0x1002e29a8 bl IMPORT ___stack_chk_fail
