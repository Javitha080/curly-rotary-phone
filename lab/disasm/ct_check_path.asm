0x10034a1d0: pacibsp  
0x10034a1d4: sub      sp, sp, #0xb0
0x10034a1d8: stp      x28, x27, [sp, #0x50]
0x10034a1dc: stp      x26, x25, [sp, #0x60]
0x10034a1e0: stp      x24, x23, [sp, #0x70]
0x10034a1e4: stp      x22, x21, [sp, #0x80]
0x10034a1e8: stp      x20, x19, [sp, #0x90]
0x10034a1ec: stp      x29, x30, [sp, #0xa0]
0x10034a1f0: add      x29, sp, #0xa0
0x10034a1f4: mov      x25, x4
0x10034a1f8: mov      x20, x3
0x10034a1fc: mov      x21, x2
0x10034a200: str      w1, [sp, #0x14]
0x10034a204: mov      x23, x0
0x10034a208: adrp     x8, #0x1003fb000
0x10034a20c: ldr      x8, [x8, #0x4a8]
0x10034a210: ldr      x8, [x8]
0x10034a214: str      x8, [sp, #0x48]
0x10034a218: ldr      x24, [x2]
0x10034a21c: cbz      x3, #0x10034a258
0x10034a220: ldr      x0, [x20, #0x30]
0x10034a224: cbz      x0, #0x10034a258
0x10034a228: ldr      x8, [x0, #8]
0x10034a22c: cbz      x8, #0x10034a258
0x10034a230: add      x1, x24, #0xd0
0x10034a234: add      x8, x24, #0xe0
0x10034a238: cmp      x1, x8
0x10034a23c: b.hi     #0x10034a7f0
0x10034a240: bl       #0x1000045d0
0x10034a244: cbz      w0, #0x10034a254
0x10034a248: mov      w0, #0x15
0x10034a24c: movk     w0, #5, lsl #16
0x10034a250: b        #0x10034a768
0x10034a254: ldr      x24, [x21]
0x10034a258: cbz      x24, #0x10034a4b8
0x10034a25c: stp      x21, x25, [sp]
0x10034a260: mov      x19, #0
0x10034a264: mov      w28, #0
0x10034a268: str      wzr, [sp, #0x10]
0x10034a26c: mov      x26, #-1
0x10034a270: add      x27, x24, #0x130
0x10034a274: ldr      x25, [x24, #0x120]
0x10034a278: add      x22, x25, #0x130
0x10034a27c: cbz      x25, #0x10034a418
0x10034a280: mov      w21, #0
0x10034a284: cmp      x24, x27
0x10034a288: b.hi     #0x10034a7f0
0x10034a28c: cbz      x19, #0x10034a2ac
0x10034a290: ldr      x8, [x24, #0x20]
0x10034a294: cmp      x8, #2
0x10034a298: b.lo     #0x10034a2ac
0x10034a29c: ldrb     w8, [x24, #0x109]
0x10034a2a0: tbz      w8, #0, #0x10034a748
0x10034a2a4: ldrb     w8, [x24, #0x108]
0x10034a2a8: tbz      w8, #2, #0x10034a758
0x10034a2ac: ldr      x8, [x24, #0xc8]
0x10034a2b0: cbz      x8, #0x10034a2bc
0x10034a2b4: cmp      x8, x19
0x10034a2b8: b.lo     #0x10034a690
0x10034a2bc: ldrb     w8, [x24, #0x10a]
0x10034a2c0: cmp      w8, #1
0x10034a2c4: b.eq     #0x10034a6a0
0x10034a2c8: add      x0, x24, #0x28
0x10034a2cc: add      x1, x24, #0x98
0x10034a2d0: bl       #0x1000045d0
0x10034a2d4: cbnz     w0, #0x10034a6c4
0x10034a2d8: tbnz     w21, #0, #0x10034a31c
0x10034a2dc: ldr      x8, [x24, #0xb0]
0x10034a2e0: cbz      x8, #0x10034a31c
0x10034a2e4: ldr      x8, [x24, #0xa8]
0x10034a2e8: cbz      x8, #0x10034a31c
0x10034a2ec: add      x8, x25, #0x130
0x10034a2f0: cmp      x8, x22
0x10034a2f4: b.hi     #0x10034a7f0
0x10034a2f8: cmp      x25, x8
0x10034a2fc: b.hi     #0x10034a7f0
0x10034a300: add      x1, x25, #0xb8
0x10034a304: add      x8, x25, #0xc8
0x10034a308: cmp      x1, x8
0x10034a30c: b.hi     #0x10034a7f0
0x10034a310: add      x0, x24, #0xa8
0x10034a314: bl       #0x1000045d0
0x10034a318: cbnz     w0, #0x10034a7a0
0x10034a31c: cbz      x20, #0x10034a33c
0x10034a320: cbz      x19, #0x10034a33c
0x10034a324: ldr      x8, [x20, #8]
0x10034a328: ldr      x9, [x24, #0xf0]
0x10034a32c: tst      x9, x8
0x10034a330: b.ne     #0x10034a33c
0x10034a334: mov      x0, x24
0x10034a338: bl       #0x100341648
0x10034a33c: cmp      x25, x24
0x10034a340: b.ne     #0x10034a34c
0x10034a344: ldr      x8, [x24, #0xf0]
0x10034a348: cbz      x8, #0x10034a460
0x10034a34c: cbz      x20, #0x10034a370
0x10034a350: cmp      x25, x24
0x10034a354: b.eq     #0x10034a370
0x10034a358: ldrb     w8, [x20, #0x12]
0x10034a35c: cmp      w8, #1
0x10034a360: b.ne     #0x10034a370
0x10034a364: mov      x0, x24
0x10034a368: bl       #0x10034902c
0x10034a36c: tbz      w0, #0, #0x10034a7b4
0x10034a370: cbz      x20, #0x10034a39c
0x10034a374: cbnz     x19, #0x10034a39c
0x10034a378: ldr      x9, [x20, #8]
0x10034a37c: ldr      x8, [x24, #0xf0]
0x10034a380: tst      x8, x9
0x10034a384: b.ne     #0x10034a394
0x10034a388: mov      x0, x24
0x10034a38c: bl       #0x10034175c
0x10034a390: ldr      x8, [x24, #0xf0]
0x10034a394: and      x26, x8, x26
0x10034a398: b        #0x10034a3a8
0x10034a39c: ldr      x8, [x24, #0xf0]
0x10034a3a0: and      x26, x8, x26
0x10034a3a4: cbz      x20, #0x10034a3b8
0x10034a3a8: ldr      x8, [x20, #8]
0x10034a3ac: cbz      x8, #0x10034a3b8
0x10034a3b0: and      x8, x8, x26
0x10034a3b4: cbz      x8, #0x10034a714
0x10034a3b8: cmp      x25, x24
0x10034a3bc: cset     w8, eq
0x10034a3c0: orr      w23, w23, w8
0x10034a3c4: tbnz     w21, #0, #0x10034a3fc
0x10034a3c8: add      x8, x25, #0x130
0x10034a3cc: cmp      x8, x22
0x10034a3d0: b.hi     #0x10034a7f0
0x10034a3d4: cmp      x25, x8
0x10034a3d8: b.hi     #0x10034a7f0
0x10034a3dc: add      x3, x24, #0x10
0x10034a3e0: add      x4, x24, #0x28
0x10034a3e4: add      x5, x24, #0x38
0x10034a3e8: mov      x0, x23
0x10034a3ec: ldr      w1, [sp, #0x14]
0x10034a3f0: mov      x2, x25
0x10034a3f4: bl       #0x100348644
0x10034a3f8: cbnz     w0, #0x10034a6f0
0x10034a3fc: adds     x8, x19, #1
0x10034a400: b.hs     #0x10034a7f4
0x10034a404: ldr      x24, [x24, #0x120]
0x10034a408: add      w28, w28, #0x100
0x10034a40c: add      x19, x19, #1
0x10034a410: cbnz     x24, #0x10034a270
0x10034a414: b        #0x10034a6d4
0x10034a418: cmp      x24, x27
0x10034a41c: b.hi     #0x10034a7f0
0x10034a420: add      x0, x24, #0x78
0x10034a424: add      x1, x24, #0x68
0x10034a428: bl       #0x1000045d0
0x10034a42c: cbz      w0, #0x10034a450
0x10034a430: cbz      x20, #0x10034a730
0x10034a434: ldrb     w8, [x20, #0x10]
0x10034a438: cmp      w8, #1
0x10034a43c: b.ne     #0x10034a474
0x10034a440: ldrb     w1, [x20, #0x11]
0x10034a444: add      x0, x24, #0xa8
0x10034a448: bl       #0x10034a068  ; -> _X509ChainGetAppleRootUsingKeyIdentifier
0x10034a44c: b        #0x10034a484
0x10034a450: mov      w21, #0
0x10034a454: mov      x25, x24
0x10034a458: mov      x22, x27
0x10034a45c: b        #0x10034a284
0x10034a460: mov      x0, x20
0x10034a464: mov      x1, x24
0x10034a468: bl       #0x100341874
0x10034a46c: cbnz     x20, #0x10034a350
0x10034a470: b        #0x10034a370
0x10034a474: ldr      x8, [x20, #0x18]
0x10034a478: cbz      x8, #0x10034a4a4
0x10034a47c: add      x0, x24, #0xa8
0x10034a480: bl       #0x10034a120  ; -> _X509ChainGetBAARootUsingKeyIdentifier
0x10034a484: mov      x25, x0
0x10034a488: cmp      x0, #0
0x10034a48c: cset     w8, ne
0x10034a490: ldr      w9, [sp, #0x10]
0x10034a494: orr      w9, w8, w9
0x10034a498: str      w9, [sp, #0x10]
0x10034a49c: add      x22, x0, #0x130
0x10034a4a0: cbnz     x0, #0x10034a280
0x10034a4a4: ldrb     w8, [x20, #0x13]
0x10034a4a8: tbz      w8, #0, #0x10034a730
0x10034a4ac: mov      x25, #0
0x10034a4b0: mov      w21, #1
0x10034a4b4: b        #0x10034a284
0x10034a4b8: mov      w27, #0
0x10034a4bc: mov      x8, #0
0x10034a4c0: mov      x26, #-1
0x10034a4c4: cbz      x20, #0x10034a6e0
0x10034a4c8: ldr      x10, [x20]
0x10034a4cc: cbz      x10, #0x10034a4e8
0x10034a4d0: mov      x9, x8
0x10034a4d4: tbz      w27, #0, #0x10034a4e0
0x10034a4d8: adds     x9, x8, #1
0x10034a4dc: b.hs     #0x10034a7fc
0x10034a4e0: cmp      x10, x9
0x10034a4e4: b.ne     #0x10034a6b0
0x10034a4e8: ldr      x9, [x20, #0x18]
0x10034a4ec: cbz      x9, #0x10034a598
0x10034a4f0: ldr      x9, [x9, #8]
0x10034a4f4: cbz      x9, #0x10034a598
0x10034a4f8: ldrb     w9, [x20, #0x10]
0x10034a4fc: lsl      w19, w8, #8
0x10034a500: ldr      x8, [x21, #8]
0x10034a504: ldr      x8, [x8, #8]
0x10034a508: ldr      x22, [x8]
0x10034a50c: add      x8, x22, #0x130
0x10034a510: cmp      w9, #1
0x10034a514: b.eq     #0x10034a5b8
0x10034a518: mov      x9, #-0x5555555555555556
0x10034a51c: stp      x9, x9, [sp, #0x38]
0x10034a520: stp      x9, x9, [sp, #0x28]
0x10034a524: cmp      x22, x8
0x10034a528: add      x0, x22, #0x58
0x10034a52c: add      x8, x22, #0x68
0x10034a530: ccmp     x0, x8, #2, ls
0x10034a534: stp      x9, x9, [sp, #0x18]
0x10034a538: b.hi     #0x10034a7f0
0x10034a53c: add      x1, sp, #0x38
0x10034a540: add      x2, sp, #0x18
0x10034a544: add      x3, sp, #0x28
0x10034a548: bl       #0x100348168
0x10034a54c: cbnz     w0, #0x10034a58c
0x10034a550: ldr      x1, [x20, #0x20]
0x10034a554: add      x0, sp, #0x38
0x10034a558: bl       #0x1000045d0
0x10034a55c: cbnz     w0, #0x10034a570
0x10034a560: ldr      x1, [x20, #0x18]
0x10034a564: add      x0, sp, #0x28
0x10034a568: bl       #0x1000045d0
0x10034a56c: cbz      w0, #0x10034a7c8
0x10034a570: ldp      x1, x2, [x20, #0x20]
0x10034a574: ldr      x0, [x20, #0x18]
0x10034a578: add      x3, x22, #0x10
0x10034a57c: add      x4, x22, #0x28
0x10034a580: add      x5, x22, #0x38
0x10034a584: bl       #0x1003488d4
0x10034a588: cbz      w0, #0x10034a6e0
0x10034a58c: mov      w8, #8
0x10034a590: movk     w8, #9, lsl #16
0x10034a594: b        #0x10034a688
0x10034a598: ldrb     w9, [x20, #0x10]
0x10034a59c: cmp      w9, #1
0x10034a5a0: b.ne     #0x10034a6e0
0x10034a5a4: lsl      w19, w8, #8
0x10034a5a8: ldr      x8, [x21, #8]
0x10034a5ac: ldr      x8, [x8, #8]
0x10034a5b0: ldr      x22, [x8]
0x10034a5b4: add      x8, x22, #0x130
0x10034a5b8: cmp      x22, x8
0x10034a5bc: b.hi     #0x10034a7f0
0x10034a5c0: tst      w27, #1
0x10034a5c4: mov      w8, #0xc8
0x10034a5c8: mov      w9, #0xb8
0x10034a5cc: csel     x8, x9, x8, ne
0x10034a5d0: mov      w10, #0xa8
0x10034a5d4: csel     x9, x10, x9, ne
0x10034a5d8: add      x0, x22, x9
0x10034a5dc: add      x9, x22, x8
0x10034a5e0: add      x8, x0, #0x10
0x10034a5e4: cmp      x8, x9
0x10034a5e8: ccmp     x0, x8, #2, ls
0x10034a5ec: b.hi     #0x10034a7f0
0x10034a5f0: mov      w23, #8
0x10034a5f4: movk     w23, #9, lsl #16
0x10034a5f8: ldrb     w1, [x20, #0x11]
0x10034a5fc: bl       #0x10034a068  ; -> _X509ChainGetAppleRootUsingKeyIdentifier
0x10034a600: cbz      x0, #0x10034a724
0x10034a604: mov      x21, x0
0x10034a608: add      x24, x0, #0x130
0x10034a60c: tbnz     w27, #0, #0x10034a638
0x10034a610: add      x0, x22, #0x58
0x10034a614: add      x8, x22, #0x68
0x10034a618: cmp      x0, x8
0x10034a61c: ccmp     x21, x24, #2, ls
0x10034a620: add      x1, x21, #0x58
0x10034a624: add      x8, x21, #0x68
0x10034a628: ccmp     x1, x8, #2, ls
0x10034a62c: b.hi     #0x10034a7f0
0x10034a630: bl       #0x1000045d0
0x10034a634: cbz      w0, #0x10034a6e0
0x10034a638: ldrb     w8, [x20, #0x14]
0x10034a63c: cmp      w8, #0
0x10034a640: mov      w8, #4
0x10034a644: mov      w9, #7
0x10034a648: csel     w1, w9, w8, ne
0x10034a64c: cmp      x21, x24
0x10034a650: add      x3, x22, #0x10
0x10034a654: add      x8, x22, #0x20
0x10034a658: ccmp     x3, x8, #2, ls
0x10034a65c: add      x4, x22, #0x28
0x10034a660: add      x5, x22, #0x38
0x10034a664: add      x8, x22, #0x48
0x10034a668: ccmp     x4, x5, #2, ls
0x10034a66c: ccmp     x5, x8, #2, ls
0x10034a670: b.hi     #0x10034a7f0
0x10034a674: mov      w0, #0x1d
0x10034a678: mov      x2, x21
0x10034a67c: bl       #0x100348644
0x10034a680: cbz      w0, #0x10034a6e0
0x10034a684: add      w8, w23, #4
0x10034a688: orr      w0, w19, w8
0x10034a68c: b        #0x10034a768
0x10034a690: mov      w8, #8
0x10034a694: movk     w8, #9, lsl #16
0x10034a698: sub      w8, w8, #5
0x10034a69c: b        #0x10034a764
0x10034a6a0: mov      w8, #8
0x10034a6a4: movk     w8, #9, lsl #16
0x10034a6a8: sub      w8, w8, #1
0x10034a6ac: b        #0x10034a764
0x10034a6b0: mov      w8, #8
0x10034a6b4: movk     w8, #9, lsl #16
0x10034a6b8: sub      w8, w8, #2
0x10034a6bc: orr      w0, w8, w9, lsl #8
0x10034a6c0: b        #0x10034a768
0x10034a6c4: mov      w8, #8
0x10034a6c8: movk     w8, #9, lsl #16
0x10034a6cc: sub      w8, w8, #4
0x10034a6d0: b        #0x10034a764
0x10034a6d4: ldp      x21, x25, [sp]
0x10034a6d8: ldr      w27, [sp, #0x10]
0x10034a6dc: cbnz     x20, #0x10034a4c8
0x10034a6e0: mov      w0, #0
0x10034a6e4: cbz      x25, #0x10034a768
0x10034a6e8: str      x26, [x25]
0x10034a6ec: b        #0x10034a768
0x10034a6f0: mov      w8, #0x111
0x10034a6f4: movk     w8, #0xa, lsl #16
0x10034a6f8: cmp      w0, w8
0x10034a6fc: b.ne     #0x10034a768
0x10034a700: mov      w8, #8
0x10034a704: movk     w8, #9, lsl #16
0x10034a708: orr      w8, w28, w8
0x10034a70c: orr      w0, w8, #6
0x10034a710: b        #0x10034a768
0x10034a714: mov      w8, #8
0x10034a718: movk     w8, #9, lsl #16
0x10034a71c: sub      w8, w8, #3
0x10034a720: b        #0x10034a764
0x10034a724: orr      w8, w19, w23
0x10034a728: orr      w0, w8, #3
0x10034a72c: b        #0x10034a768
0x10034a730: mov      w8, #8
0x10034a734: movk     w8, #9, lsl #16
0x10034a738: orr      w8, w28, w8
0x10034a73c: mov      w9, #5
0x10034a740: orr      w0, w8, w9
0x10034a744: b        #0x10034a768
0x10034a748: mov      w8, #8
0x10034a74c: movk     w8, #9, lsl #16
0x10034a750: sub      w8, w8, #7
0x10034a754: b        #0x10034a764
0x10034a758: mov      w8, #8
0x10034a75c: movk     w8, #9, lsl #16
0x10034a760: sub      w8, w8, #6
0x10034a764: orr      w0, w28, w8
0x10034a768: ldr      x8, [sp, #0x48]
0x10034a76c: adrp     x9, #0x1003fb000
0x10034a770: ldr      x9, [x9, #0x4a8]
0x10034a774: ldr      x9, [x9]
0x10034a778: cmp      x9, x8
0x10034a77c: b.ne     #0x10034a7f8
0x10034a780: ldp      x29, x30, [sp, #0xa0]
0x10034a784: ldp      x20, x19, [sp, #0x90]
0x10034a788: ldp      x22, x21, [sp, #0x80]
0x10034a78c: ldp      x24, x23, [sp, #0x70]
0x10034a790: ldp      x26, x25, [sp, #0x60]
0x10034a794: ldp      x28, x27, [sp, #0x50]
0x10034a798: add      sp, sp, #0xb0
0x10034a79c: retab    
0x10034a7a0: mov      w8, #8
0x10034a7a4: movk     w8, #9, lsl #16
0x10034a7a8: orr      w8, w28, w8
0x10034a7ac: orr      w0, w8, #2
0x10034a7b0: b        #0x10034a768
0x10034a7b4: mov      w8, #8
0x10034a7b8: movk     w8, #9, lsl #16
0x10034a7bc: orr      w8, w28, w8
0x10034a7c0: orr      w0, w8, #1
0x10034a7c4: b        #0x10034a768
0x10034a7c8: ldr      x0, [x20, #0x20]
0x10034a7cc: adrp     x1, #0x1003eb000
0x10034a7d0: add      x1, x1, #0xe28  ; c@"H7;"
0x10034a7d4: bl       #0x1000045d0
0x10034a7d8: cbnz     w0, #0x10034a6e0
0x10034a7dc: ldr      x1, [x20, #0x28]
0x10034a7e0: add      x0, sp, #0x18
0x10034a7e4: bl       #0x1000045d0
0x10034a7e8: cbz      w0, #0x10034a6e0
0x10034a7ec: b        #0x10034a58c
0x10034a7f0: brk      #0x5519
0x10034a7f4: brk      #0x5500
0x10034a7f8: bl       #0x10034e80c
0x10034a7fc: brk      #0x5500
