# validate continuation head 0x1001efe74
0x1001efe74: mov      w11, #0x1043
0x1001efe78: movk     w11, #0x3df7, lsl #16
0x1001efe7c: sub      w11, w10, w11
0x1001efe80: mov      w13, #0xedb8
0x1001efe84: movk     w13, #0xc208, lsl #16
0x1001efe88: add      w14, w10, w13
0x1001efe8c: sub      w14, w14, #0xfe
0x1001efe90: ldr      w15, [x12, #0x20]
0x1001efe94: ldr      x12, [x12, #8]
0x1001efe98: str      x12, [sp, #0x18]
0x1001efe9c: stp      w9, w15, [sp, #0x10]
0x1001efea0: sub      w12, w13, #0x195
0x1001efea4: cmp      x25, #0
0x1001efea8: eor      w10, w10, w12
0x1001efeac: add      w10, w11, w10
0x1001efeb0: mov      w12, #-0xa427
0x1001efeb4: str      w12, [sp, #0xc]
0x1001efeb8: ccmp     w15, w10, #4, ne
0x1001efebc: cset     w10, ne
0x1001efec0: eor      w12, w14, w10, lsl #2
0x1001efec4: adrp     x10, #0x1003e3000
0x1001efec8: add      x10, x10, #0xfb0  ; ptr 0x1003e3fb0

# verify-upper head 0x10034a1d0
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
0x10034a21c: cbz      x3, #0x10034a258  ; -> 0x10034a258
0x10034a220: ldr      x0, [x20, #0x30]
0x10034a224: cbz      x0, #0x10034a258  ; -> 0x10034a258
0x10034a228: ldr      x8, [x0, #8]
0x10034a22c: cbz      x8, #0x10034a258  ; -> 0x10034a258
0x10034a230: add      x1, x24, #0xd0
0x10034a234: add      x8, x24, #0xe0  ; ptr 0x1003fb0e0
0x10034a238: cmp      x1, x8
0x10034a23c: b.hi     #0x10034a7f0  ; -> 0x10034a7f0
0x10034a240: bl       #0x1000045d0  ; -> 0x1000045d0
0x10034a244: cbz      w0, #0x10034a254  ; -> 0x10034a254
0x10034a248: mov      w0, #0x15
0x10034a24c: movk     w0, #5, lsl #16
0x10034a250: b        #0x10034a768  ; -> 0x10034a768
0x10034a254: ldr      x24, [x21]
0x10034a258: cbz      x24, #0x10034a4b8  ; -> 0x10034a4b8
0x10034a25c: stp      x21, x25, [sp]
0x10034a260: mov      x19, #0
0x10034a264: mov      w28, #0
0x10034a268: str      wzr, [sp, #0x10]
0x10034a26c: mov      x26, #-1
0x10034a270: add      x27, x24, #0x130
0x10034a274: ldr      x25, [x24, #0x120]
0x10034a278: add      x22, x25, #0x130
0x10034a27c: cbz      x25, #0x10034a418  ; -> 0x10034a418
0x10034a280: mov      w21, #0
0x10034a284: cmp      x24, x27
0x10034a288: b.hi     #0x10034a7f0  ; -> 0x10034a7f0
0x10034a28c: cbz      x19, #0x10034a2ac  ; -> 0x10034a2ac
0x10034a290: ldr      x8, [x24, #0x20]
0x10034a294: cmp      x8, #2
0x10034a298: b.lo     #0x10034a2ac  ; -> 0x10034a2ac
0x10034a29c: ldrb     w8, [x24, #0x109]
0x10034a2a0: tbz      w8, #0, #0x10034a748
0x10034a2a4: ldrb     w8, [x24, #0x108]
0x10034a2a8: tbz      w8, #2, #0x10034a758
0x10034a2ac: ldr      x8, [x24, #0xc8]
0x10034a2b0: cbz      x8, #0x10034a2bc  ; -> 0x10034a2bc
0x10034a2b4: cmp      x8, x19
0x10034a2b8: b.lo     #0x10034a690  ; -> 0x10034a690
0x10034a2bc: ldrb     w8, [x24, #0x10a]
0x10034a2c0: cmp      w8, #1
0x10034a2c4: b.eq     #0x10034a6a0  ; -> 0x10034a6a0
0x10034a2c8: add      x0, x24, #0x28
0x10034a2cc: add      x1, x24, #0x98
0x10034a2d0: bl       #0x1000045d0  ; -> 0x1000045d0
0x10034a2d4: cbnz     w0, #0x10034a6c4  ; -> 0x10034a6c4
0x10034a2d8: tbnz     w21, #0, #0x10034a31c
0x10034a2dc: ldr      x8, [x24, #0xb0]
0x10034a2e0: cbz      x8, #0x10034a31c  ; -> 0x10034a31c
0x10034a2e4: ldr      x8, [x24, #0xa8]
0x10034a2e8: cbz      x8, #0x10034a31c  ; -> 0x10034a31c
0x10034a2ec: add      x8, x25, #0x130  ; ptr 0x1003fb130
0x10034a2f0: cmp      x8, x22
0x10034a2f4: b.hi     #0x10034a7f0  ; -> 0x10034a7f0
0x10034a2f8: cmp      x25, x8
0x10034a2fc: b.hi     #0x10034a7f0  ; -> 0x10034a7f0
0x10034a300: add      x1, x25, #0xb8
0x10034a304: add      x8, x25, #0xc8  ; ptr 0x1003fb0c8
0x10034a308: cmp      x1, x8
0x10034a30c: b.hi     #0x10034a7f0  ; -> 0x10034a7f0

# keyparse call site region 0x10034a500
0x10034a500: ldr      x8, [x21, #8]
0x10034a504: ldr      x8, [x8, #8]
0x10034a508: ldr      x22, [x8]
0x10034a50c: add      x8, x22, #0x130
0x10034a510: cmp      w9, #1
0x10034a514: b.eq     #0x10034a5b8  ; -> 0x10034a5b8
0x10034a518: mov      x9, #-0x5555555555555556
0x10034a51c: stp      x9, x9, [sp, #0x38]
0x10034a520: stp      x9, x9, [sp, #0x28]
0x10034a524: cmp      x22, x8
0x10034a528: add      x0, x22, #0x58
0x10034a52c: add      x8, x22, #0x68
0x10034a530: ccmp     x0, x8, #2, ls
0x10034a534: stp      x9, x9, [sp, #0x18]
0x10034a538: b.hi     #0x10034a7f0  ; -> 0x10034a7f0
0x10034a53c: add      x1, sp, #0x38
0x10034a540: add      x2, sp, #0x18
0x10034a544: add      x3, sp, #0x28
0x10034a548: bl       #0x100348168  ; -> 0x100348168
0x10034a54c: cbnz     w0, #0x10034a58c  ; -> 0x10034a58c
0x10034a550: ldr      x1, [x20, #0x20]
0x10034a554: add      x0, sp, #0x38
0x10034a558: bl       #0x1000045d0  ; -> 0x1000045d0
0x10034a55c: cbnz     w0, #0x10034a570  ; -> 0x10034a570
0x10034a560: ldr      x1, [x20, #0x18]
0x10034a564: add      x0, sp, #0x28
0x10034a568: bl       #0x1000045d0  ; -> 0x1000045d0
0x10034a56c: cbz      w0, #0x10034a7c8  ; -> 0x10034a7c8
0x10034a570: ldp      x1, x2, [x20, #0x20]
0x10034a574: ldr      x0, [x20, #0x18]
0x10034a578: add      x3, x22, #0x10
0x10034a57c: add      x4, x22, #0x28
0x10034a580: add      x5, x22, #0x38
0x10034a584: bl       #0x1003488d4  ; -> 0x1003488d4
0x10034a588: cbz      w0, #0x10034a6e0  ; -> 0x10034a6e0
0x10034a58c: mov      w8, #8
0x10034a590: movk     w8, #9, lsl #16
0x10034a594: b        #0x10034a688  ; -> 0x10034a688
0x10034a598: ldrb     w9, [x20, #0x10]
0x10034a59c: cmp      w9, #1
0x10034a5a0: b.ne     #0x10034a6e0  ; -> 0x10034a6e0
0x10034a5a4: lsl      w19, w8, #8
0x10034a5a8: ldr      x8, [x21, #8]
0x10034a5ac: ldr      x8, [x8, #8]
0x10034a5b0: ldr      x22, [x8]
0x10034a5b4: add      x8, x22, #0x130
0x10034a5b8: cmp      x22, x8
0x10034a5bc: b.hi     #0x10034a7f0  ; -> 0x10034a7f0

# bridge 0x1002ed908
0x1002ed908: pacibsp  
0x1002ed90c: sub      sp, sp, #0x50
0x1002ed910: stp      x24, x23, [sp, #0x10]
0x1002ed914: stp      x22, x21, [sp, #0x20]
0x1002ed918: stp      x20, x19, [sp, #0x30]
0x1002ed91c: stp      x29, x30, [sp, #0x40]
0x1002ed920: add      x29, sp, #0x40
0x1002ed924: mov      x21, x2
0x1002ed928: mov      x20, x1
0x1002ed92c: bl       #0x10034f01c  ; -> _objc_retain
0x1002ed930: mov      x19, x0
0x1002ed934: mov      x0, x20
0x1002ed938: bl       #0x10034f01c  ; -> _objc_retain
0x1002ed93c: mov      x20, x0
0x1002ed940: cbz      x19, #0x1002ed9c4  ; -> 0x1002ed9c4
0x1002ed944: mov      x0, x19
0x1002ed948: bl       #0x10034f02c  ; -> _objc_retainAutorelease
0x1002ed94c: bl       #0x10034fae0  ; -> 0x10034fae0
0x1002ed950: mov      x22, x0
0x1002ed954: mov      x0, x19
0x1002ed958: bl       #0x1003511c0  ; -> 0x1003511c0
0x1002ed95c: mov      x23, x0
0x1002ed960: mov      x0, x20
0x1002ed964: bl       #0x10034f02c  ; -> _objc_retainAutorelease
0x1002ed968: bl       #0x10034fae0  ; -> 0x10034fae0
0x1002ed96c: mov      x24, x0
0x1002ed970: mov      x0, x20
0x1002ed974: bl       #0x1003511c0  ; -> 0x1003511c0
0x1002ed978: mov      x3, x0
0x1002ed97c: mov      x0, x22
0x1002ed980: mov      x1, x23
0x1002ed984: mov      x2, x24
0x1002ed988: mov      x4, #0
0x1002ed98c: mov      x5, #0
0x1002ed990: bl       #0x10034710c  ; -> 0x10034710c
0x1002ed994: cbz      w0, #0x1002eda14  ; -> 0x1002eda14
0x1002ed998: adrp     x8, #0x1003d1000
0x1002ed99c: add      x8, x8, #0x120  ; ptr 0x1003d1120
0x1002ed9a0: ldr      x2, [x8]
0x1002ed9a4: str      x0, [sp]
0x1002ed9a8: adrp     x0, #0x1003b7000
0x1002ed9ac: add      x0, x0, #0x5e4  ; STR 'evaluateUCRTTrust'
0x1002ed9b0: adrp     x5, #0x1003ef000
0x1002ed9b4: add      x5, x5, #0x108  ; STR '\'
0x1002ed9b8: mov      w1, #0x99
0x1002ed9bc: mov      x3, #-1
0x1002ed9c0: b        #0x1002ed9e8  ; -> 0x1002ed9e8
0x1002ed9c4: adrp     x8, #0x1003d1000
0x1002ed9c8: add      x8, x8, #0x120  ; ptr 0x1003d1120
0x1002ed9cc: ldr      x2, [x8]
0x1002ed9d0: adrp     x0, #0x1003b7000
0x1002ed9d4: add      x0, x0, #0x5e4  ; STR 'evaluateUCRTTrust'
0x1002ed9d8: adrp     x5, #0x1003ec000
0x1002ed9dc: add      x5, x5, #0x608  ; STR '\'
0x1002ed9e0: mov      w1, #0x93
0x1002ed9e4: mov      x3, #-2
0x1002ed9e8: mov      x4, #0
0x1002ed9ec: bl       #0x100321bf8  ; -> 0x100321bf8
0x1002ed9f0: mov      x29, x29
0x1002ed9f4: bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue