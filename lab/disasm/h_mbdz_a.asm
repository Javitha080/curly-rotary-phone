0x1002a76d0: str      w25, [x21, #0x10]
0x1002a76d4: ldur     x8, [x29, #-0x68]
0x1002a76d8: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002a76dc: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002a76e0: ldr      x9, [x9]
0x1002a76e4: cmp      x9, x8
0x1002a76e8: b.ne     #0x1002aa9c4
0x1002a76ec: add      sp, sp, #0xed0
0x1002a76f0: ldp      x29, x30, [sp, #0x50]
0x1002a76f4: ldp      x20, x19, [sp, #0x40]
0x1002a76f8: ldp      x22, x21, [sp, #0x30]
0x1002a76fc: ldp      x24, x23, [sp, #0x20]
0x1002a7700: ldp      x26, x25, [sp, #0x10]
0x1002a7704: ldp      x28, x27, [sp], #0x60
0x1002a7708: retab    
0x1002a770c: mov      w19, #0x4405
0x1002a7710: movk     w19, #0xca9b, lsl #16
0x1002a7714: adrp     x8, #0x100400000  ; page 0x100400000
0x1002a7718: ldr      w8, [x8, #0xaf8]
0x1002a771c: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a7720: ldr      w9, [x9, #0xae0]
0x1002a7724: sub      w8, w9, w8
0x1002a7728: mov      x9, #0x365d
0x1002a772c: movk     x9, #0x5bfd, lsl #16
0x1002a7730: movk     x9, #0x8d9c, lsl #32
0x1002a7734: movk     x9, #0xc9a, lsl #48
0x1002a7738: eor      w8, w8, w9
0x1002a773c: mul      w8, w8, w27
0x1002a7740: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a7744: add      x9, x9, #0x680  ; 0x1003a3680
0x1002a7748: add      x9, x9, w8, uxtb
0x1002a774c: ldrb     w9, [x9]
0x1002a7750: mov      w10, #0xb0
0x1002a7754: eor      w9, w9, w10
0x1002a7758: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a775c: add      x10, x10, #0x780  ; 0x1003a3780
0x1002a7760: ldrb     w9, [x10, w9, uxtw]
0x1002a7764: add      w27, w20, #0x226
0x1002a7768: eor      w8, w8, w9
0x1002a776c: and      w8, w8, #0xff
0x1002a7770: add      w8, w8, #0x764
0x1002a7774: ldr      x8, [x30, w8, uxtw #3]
0x1002a7778: mov      w0, #0
0x1002a777c: mov      x17, #0xb65e
0x1002a7780: blraa    x8, x17
0x1002a7784: adrp     x1, #0x1003e3000  ; page 0x1003e3000
0x1002a7788: add      x1, x1, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a778c: str      w0, [sp, #0x390]
0x1002a7790: ldr      x8, [sp, #0x3a8]
0x1002a7794: mov      x9, #0x4c06
0x1002a7798: movk     x9, #0xfc7b, lsl #16
0x1002a779c: movk     x9, #0x5d00, lsl #32
0x1002a77a0: movk     x9, #0x4410, lsl #48
0x1002a77a4: add      x9, x26, x9
0x1002a77a8: cmp      x9, x19
0x1002a77ac: cset     w10, eq
0x1002a77b0: eor      w10, w10, w27
0x1002a77b4: and      w11, w10, #1
0x1002a77b8: mov      w10, #0xa2
0x1002a77bc: mul      w11, w11, w10
0x1002a77c0: eor      w11, w11, w20
0x1002a77c4: ldr      x14, [x1, w11, sxtw #3]
0x1002a77c8: mov      x11, #0x3c4d
0x1002a77cc: movk     x11, #0xce84, lsl #16
0x1002a77d0: movk     x11, #0xc2ce, lsl #32
0x1002a77d4: movk     x11, #0xe53, lsl #48
0x1002a77d8: mov      x12, #0x7274
0x1002a77dc: movk     x12, #0x2170, lsl #16
0x1002a77e0: movk     x12, #0xbff8, lsl #32
0x1002a77e4: movk     x12, #0x4d7b, lsl #48
0x1002a77e8: mov      x13, #0xe897
0x1002a77ec: movk     x13, #0x12f1, lsl #16
0x1002a77f0: movk     x13, #0x74f5, lsl #32
0x1002a77f4: movk     x13, #0x4859, lsl #48
0x1002a77f8: mov      x17, #0xdad5
0x1002a77fc: braa     x14, x17
0x1002a7800: cmp      x9, x19
0x1002a7804: cset     w14, lo
0x1002a7808: mov      x15, #0xc3b3
0x1002a780c: movk     x15, #0x317b, lsl #16
0x1002a7810: movk     x15, #0x3d31, lsl #32
0x1002a7814: movk     x15, #0xf1ac, lsl #48
0x1002a7818: add      x15, x11, x15
0x1002a781c: ldrb     w15, [x8, x15]  ; -> ___der_key_remote_session_signing_key_certificate+0x0
0x1002a7820: mov      x16, #0x8d8c
0x1002a7824: movk     x16, #0xde8f, lsl #16
0x1002a7828: movk     x16, #0x4007, lsl #32
0x1002a782c: movk     x16, #0xb284, lsl #48
0x1002a7830: add      x16, x12, x16
0x1002a7834: strb     w15, [x22, x16]
0x1002a7838: add      x12, x12, #1
0x1002a783c: add      x11, x27, x11
0x1002a7840: sub      x11, x11, #0x448
0x1002a7844: mov      x15, #0x5b6f
0x1002a7848: movk     x15, #0xb7a9, lsl #16
0x1002a784c: movk     x15, #0x8b0b, lsl #32
0x1002a7850: movk     x15, #0xb7a6, lsl #48
0x1002a7854: add      x15, x13, x15
0x1002a7858: add      x13, x13, #1
0x1002a785c: cmp      x15, x19
0x1002a7860: cset     w16, lo
0x1002a7864: eor      w16, w14, w16
0x1002a7868: cmp      x15, x9
0x1002a786c: cset     w15, lo
0x1002a7870: cmp      w16, #0
0x1002a7874: csel     w14, w14, w15, ne
0x1002a7878: mul      w14, w14, w10
0x1002a787c: eor      w14, w14, w20
0x1002a7880: ldr      x14, [x1, w14, sxtw #3]
0x1002a7884: mov      x17, #0xdad5
0x1002a7888: braa     x14, x17
0x1002a788c: add      w25, w27, #0x75
0x1002a7890: sub      w8, w27, #0x145
0x1002a7894: mov      x9, #0x354
0x1002a7898: movk     x9, #0x31e0, lsl #16
0x1002a789c: movk     x9, #0x5d00, lsl #32
0x1002a78a0: movk     x9, #0x4410, lsl #48
0x1002a78a4: str      x26, [sp, #0x398]
0x1002a78a8: add      x9, x9, x26
0x1002a78ac: add      x10, x9, #0x4ad
0x1002a78b0: add      x11, x22, x10
0x1002a78b4: mov      w10, #0x2f
0x1002a78b8: strb     w10, [x11]
0x1002a78bc: mov      w10, #0x4c
0x1002a78c0: strb     w10, [x11, #1]
0x1002a78c4: mov      w10, #0x69
0x1002a78c8: strb     w10, [x11, #2]
0x1002a78cc: mov      w10, #0x62
0x1002a78d0: strb     w10, [x11, #3]
0x1002a78d4: mov      w12, #0x72
0x1002a78d8: strb     w12, [x11, #4]
0x1002a78dc: mov      w10, #0x61
0x1002a78e0: strb     w10, [x11, #5]
0x1002a78e4: strb     w12, [x11, #6]
0x1002a78e8: mov      w10, #0x79
0x1002a78ec: strb     w10, [x11, #7]
0x1002a78f0: add      x9, x9, #0x4b5
0x1002a78f4: add      x20, x22, x9
0x1002a78f8: strb     wzr, [x20]
0x1002a78fc: adrp     x26, #0x100400000  ; page 0x100400000