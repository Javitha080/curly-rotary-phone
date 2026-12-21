0x1002a7000: movk     x11, #0x8d9c, lsl #32
0x1002a7004: movk     x11, #0xc9a, lsl #48
0x1002a7008: eor      w9, w9, w11
0x1002a700c: eor      w9, w9, w10
0x1002a7010: mov      w10, #0x893d
0x1002a7014: movk     w10, #0xda48, lsl #16
0x1002a7018: mul      w9, w9, w10
0x1002a701c: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a7020: add      x10, x10, #0x480  ; 0x1003a3480
0x1002a7024: add      x10, x10, w9, uxtb
0x1002a7028: ldrb     w10, [x10]
0x1002a702c: mov      w11, #0x56
0x1002a7030: eor      w10, w10, w11
0x1002a7034: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a7038: add      x11, x11, #0x580  ; 0x1003a3580
0x1002a703c: ldrb     w10, [x11, w10, uxtw]
0x1002a7040: eor      w11, w26, w12
0x1002a7044: eor      w9, w9, w10
0x1002a7048: and      w9, w9, #0xff
0x1002a704c: add      w9, w9, #0x6f8
0x1002a7050: ldr      x9, [x30, w9, uxtw #3]
0x1002a7054: add      w0, w11, w8
0x1002a7058: add      x5, sp, #0x548
0x1002a705c: mov      w1, #0x22
0x1002a7060: mov      w3, #0x7d8
0x1002a7064: str      x2, [sp, #0x3b8]
0x1002a7068: mov      x4, x2
0x1002a706c: mov      x17, #0x3768
0x1002a7070: blraa    x9, x17
0x1002a7074: adrp     x30, #0x1003e3000  ; page 0x1003e3000
0x1002a7078: add      x30, x30, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a707c: mov      x25, x0
0x1002a7080: sub      w8, w24, #0x372
0x1002a7084: cmp      w0, w8
0x1002a7088: cset     w8, eq
0x1002a708c: mov      w9, #0x72
0x1002a7090: mul      w8, w8, w9
0x1002a7094: eor      w8, w8, w27
0x1002a7098: mov      w27, #0x893d
0x1002a709c: movk     w27, #0xda48, lsl #16
0x1002a70a0: ldr      x8, [x30, w8, sxtw #3]
0x1002a70a4: mov      x17, #0xe59a
0x1002a70a8: braa     x8, x17
0x1002a70ac: add      w9, w26, #0x1ac
0x1002a70b0: sub      w8, w26, #0xc4
0x1002a70b4: mov      w10, #0x281
0x1002a70b8: orr      w8, w8, w10
0x1002a70bc: ldr      w10, [sp, #0xe44]
0x1002a70c0: mov      w11, #0xbdd7
0x1002a70c4: movk     w11, #0x5b3, lsl #16
0x1002a70c8: eor      w11, w8, w11
0x1002a70cc: sub      w10, w28, w10
0x1002a70d0: add      w10, w10, w11
0x1002a70d4: mov      w11, #0xbbf3
0x1002a70d8: movk     w11, #0x6732, lsl #16
0x1002a70dc: cmp      w10, w11
0x1002a70e0: cset     w10, eq
0x1002a70e4: mov      w11, #0x4d1
0x1002a70e8: eor      w9, w9, w11
0x1002a70ec: mul      w9, w10, w9
0x1002a70f0: eor      w9, w9, w26
0x1002a70f4: ldr      x9, [x30, w9, sxtw #3]
0x1002a70f8: mov      w25, #-0xa441
0x1002a70fc: mov      x17, #0xc398
0x1002a7100: braa     x9, x17
0x1002a7104: mov      w9, #0x4c2
0x1002a7108: movk     w9, #0x3d02, lsl #16
0x1002a710c: add      w9, w9, w28, lsl #1
0x1002a7110: mov      w10, #0x3b40
0x1002a7114: movk     w10, #0xc25c, lsl #16
0x1002a7118: and      w9, w9, w10
0x1002a711c: sub      w9, w28, w9
0x1002a7120: sub      w9, w9, #0x50d, lsl #12
0x1002a7124: sub      w9, w9, #0xfff
0x1002a7128: mov      x10, #0xc2c
0x1002a712c: movk     x10, #0xc6dc, lsl #16
0x1002a7130: movk     x10, #0x5e49, lsl #32
0x1002a7134: movk     x10, #0x2e26, lsl #48
0x1002a7138: add      x11, x20, x10
0x1002a713c: mov      w10, #0x11e3
0x1002a7140: movk     w10, #0xc22c, lsl #16
0x1002a7144: mov      w12, #0x38d
0x1002a7148: eor      w12, w8, w12
0x1002a714c: mov      w13, #0xd
0x1002a7150: mul      w22, w12, w13
0x1002a7154: mov      x12, #0x10a9
0x1002a7158: movk     x12, #0xdad3, lsl #16
0x1002a715c: movk     x12, #0xa1b6, lsl #32
0x1002a7160: movk     x12, #0xd1d9, lsl #48
0x1002a7164: add      x11, x11, x12
0x1002a7168: add      x12, x22, x10
0x1002a716c: sub      x12, x12, #0xb6
0x1002a7170: cmp      x11, x12
0x1002a7174: cset     w12, eq
0x1002a7178: lsl      w13, w12, #1
0x1002a717c: orr      w12, w13, w12, lsl #2
0x1002a7180: eor      w12, w12, w8
0x1002a7184: ldr      x15, [x30, w12, sxtw #3]
0x1002a7188: mov      x12, #0xce98
0x1002a718c: movk     x12, #0x974, lsl #16
0x1002a7190: movk     x12, #0xe317, lsl #32
0x1002a7194: movk     x12, #0x3092, lsl #48
0x1002a7198: mov      x13, #0xaad5
0x1002a719c: movk     x13, #0xddd8, lsl #16
0x1002a71a0: movk     x13, #0x809f, lsl #32
0x1002a71a4: movk     x13, #0x37f1, lsl #48
0x1002a71a8: mov      x14, #0x2241
0x1002a71ac: movk     x14, #0x96a3, lsl #16
0x1002a71b0: movk     x14, #0xa074, lsl #32
0x1002a71b4: movk     x14, #0x3df, lsl #48
0x1002a71b8: ldr      x0, [sp, #0x3b0]
0x1002a71bc: ldr      x1, [sp, #0x3b8]
0x1002a71c0: mov      x17, #0xb63
0x1002a71c4: braa     x15, x17
0x1002a71c8: cmp      x11, x10
0x1002a71cc: sub      w22, w8, #0x2cd
0x1002a71d0: mov      x15, #0x30b2
0x1002a71d4: movk     x15, #0xf68b, lsl #16
0x1002a71d8: movk     x15, #0x1ce8, lsl #32
0x1002a71dc: movk     x15, #0xcf6d, lsl #48
0x1002a71e0: add      x15, x12, x15
0x1002a71e4: add      x15, x22, x15
0x1002a71e8: add      x16, x1, #4
0x1002a71ec: ldrb     w15, [x16, x15]
0x1002a71f0: cset     w16, lo
0x1002a71f4: mov      x17, #0x552b
0x1002a71f8: movk     x17, #0x2227, lsl #16
0x1002a71fc: movk     x17, #0x7f60, lsl #32
0x1002a7200: movk     x17, #0xc80e, lsl #48
0x1002a7204: add      x17, x13, x17
0x1002a7208: strb     w15, [x0, x17]
0x1002a720c: add      x13, x13, #1
0x1002a7210: add      x12, x12, #1
0x1002a7214: mov      x15, #0xefa3
0x1002a7218: movk     x15, #0x2b88, lsl #16
0x1002a721c: movk     x15, #0x5f8c, lsl #32
0x1002a7220: movk     x15, #0xfc20, lsl #48
0x1002a7224: add      x15, x14, x15
0x1002a7228: add      x14, x14, #1
0x1002a722c: cmp      x15, x10
0x1002a7230: cset     w17, lo
0x1002a7234: eor      w17, w16, w17
0x1002a7238: cmp      x15, x11
0x1002a723c: cset     w15, lo
0x1002a7240: cmp      w17, #0
0x1002a7244: csel     w15, w16, w15, ne
0x1002a7248: eor      w15, w15, #1
0x1002a724c: lsl      w16, w15, #1
0x1002a7250: orr      w15, w16, w15, lsl #2
0x1002a7254: eor      w15, w15, w8
0x1002a7258: ldr      x15, [x30, w15, sxtw #3]
0x1002a725c: mov      x17, #0xb63
0x1002a7260: braa     x15, x17
0x1002a7264: mov      w8, #0x7749
0x1002a7268: movk     w8, #0x4024, lsl #16
0x1002a726c: add      w8, w22, w8
0x1002a7270: mov      w10, #0x8a12
0x1002a7274: movk     w10, #0xbfdb, lsl #16
0x1002a7278: add      w11, w8, w10
0x1002a727c: orr      w20, w11, #0x20
0x1002a7280: mov      w11, #0x160
0x1002a7284: orr      w10, w10, w11
0x1002a7288: and      w24, w8, w10
0x1002a728c: mov      x8, #0x26c2
0x1002a7290: movk     x8, #0xde6c, lsl #16
0x1002a7294: movk     x8, #0x8165, lsl #32
0x1002a7298: movk     x8, #0x6969, lsl #48
0x1002a729c: str      x8, [sp, #0x500]
0x1002a72a0: add      x8, x0, w19, uxtw
0x1002a72a4: sub      x10, x29, #0x88
0x1002a72a8: mov      x11, #0x8b08
0x1002a72ac: movk     x11, #0x6643, lsl #16
0x1002a72b0: movk     x11, #0x9018, lsl #32
0x1002a72b4: movk     x11, #0xd2d, lsl #48
0x1002a72b8: orr      w12, w11, w10
0x1002a72bc: and      w10, w10, w11
0x1002a72c0: sub      w10, w12, w10
0x1002a72c4: mov      w11, #0xf7c5
0x1002a72c8: movk     w11, #0xe30c, lsl #16
0x1002a72cc: eor      w10, w10, w11
0x1002a72d0: mov      w11, #0x3f3f
0x1002a72d4: movk     w11, #0xc1f, lsl #16
0x1002a72d8: mul      w10, w10, w11
0x1002a72dc: eor      w9, w10, w9
0x1002a72e0: mov      w11, #0x72bf
0x1002a72e4: movk     w11, #0xeac4, lsl #16
0x1002a72e8: eor      w9, w9, w11
0x1002a72ec: stur     x8, [x29, #-0x78]
0x1002a72f0: ldr      x8, [sp, #0x3e0]
0x1002a72f4: stur     x8, [x29, #-0x88]
0x1002a72f8: add      w8, w10, w22
0x1002a72fc: add      w8, w8, #0x3d8
0x1002a7300: adrp     x10, #0x100400000  ; page 0x100400000
0x1002a7304: ldr      w10, [x10, #0xaf8]
0x1002a7308: adrp     x11, #0x100400000  ; page 0x100400000
0x1002a730c: ldr      w11, [x11, #0xae0]
0x1002a7310: add      w10, w11, w10
0x1002a7314: mov      x11, #0x365d
0x1002a7318: movk     x11, #0x5bfd, lsl #16
0x1002a731c: movk     x11, #0x8d9c, lsl #32
0x1002a7320: movk     x11, #0xc9a, lsl #48
0x1002a7324: eor      w10, w10, w11
0x1002a7328: mul      w10, w10, w27
0x1002a732c: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a7330: add      x11, x11, #0xa80  ; 0x1003a3a80
0x1002a7334: add      x11, x11, w10, uxtb
0x1002a7338: ldrb     w11, [x11]
0x1002a733c: mov      w12, #0xcc
0x1002a7340: eor      w11, w11, w12
0x1002a7344: ldrb     w11, [x21, w11, uxtw]
0x1002a7348: stp      w8, w9, [x29, #-0x70]
0x1002a734c: eor      w8, w10, w11
0x1002a7350: and      w8, w8, #0xff
0x1002a7354: add      w8, w8, #0x7cd
0x1002a7358: ldr      x8, [x30, w8, uxtw #3]
0x1002a735c: sub      x0, x29, #0x88
0x1002a7360: mov      x17, #0x61ba
0x1002a7364: blraa    x8, x17
0x1002a7368: adrp     x30, #0x1003e3000  ; page 0x1003e3000
0x1002a736c: add      x30, x30, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7370: ldur     w25, [x29, #-0x80]
0x1002a7374: mov      w8, #0x372
0x1002a7378: eor      w8, w24, w8
0x1002a737c: cmp      w25, w8
0x1002a7380: cset     w8, eq
0x1002a7384: add      w9, w20, #0x5a5
0x1002a7388: mul      w8, w8, w9
0x1002a738c: eor      w8, w8, w22
0x1002a7390: ldr      x8, [x30, w8, sxtw #3]
0x1002a7394: mov      x17, #0xe59a
0x1002a7398: braa     x8, x17
0x1002a739c: mov      w8, #0x250
0x1002a73a0: eor      w8, w20, w8
0x1002a73a4: add      w22, w8, w8, lsl #3
0x1002a73a8: add      w19, w20, #0x141
0x1002a73ac: adrp     x8, #0x100400000  ; page 0x100400000
0x1002a73b0: ldr      w8, [x8, #0xaf8]
0x1002a73b4: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a73b8: ldr      w9, [x9, #0xae0]
0x1002a73bc: mov      x10, #0x365d
0x1002a73c0: movk     x10, #0x5bfd, lsl #16
0x1002a73c4: movk     x10, #0x8d9c, lsl #32
0x1002a73c8: movk     x10, #0xc9a, lsl #48
0x1002a73cc: eor      w8, w8, w10
0x1002a73d0: eor      w8, w8, w9
0x1002a73d4: mul      w8, w8, w27
0x1002a73d8: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a73dc: add      x9, x9, #0x480  ; 0x1003a3480
0x1002a73e0: add      x9, x9, w8, uxtb
0x1002a73e4: ldrb     w9, [x9]
0x1002a73e8: mov      w10, #0x56
0x1002a73ec: eor      w9, w9, w10
0x1002a73f0: mov      w10, #1
0x1002a73f4: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a73f8: add      x11, x11, #0x580  ; 0x1003a3580
0x1002a73fc: ldrb     w9, [x11, w9, uxtw]
0x1002a7400: str      x10, [sp, #0x538]
0x1002a7404: eor      w8, w8, w9
0x1002a7408: and      w8, w8, #0xff
0x1002a740c: add      w8, w8, #0x6ee
0x1002a7410: ldr      x8, [x30, w8, uxtw #3]
0x1002a7414: adrp     x1, #0x10039d000  ; page 0x10039d000
0x1002a7418: add      x1, x1, #0x124  ; c@"systemgroup.com.apple.pisco.suinfo"
0x1002a741c: add      x2, sp, #0x538
0x1002a7420: mov      x0, #0
0x1002a7424: mov      x17, #0xa135
0x1002a7428: blraa    x8, x17
0x1002a742c: adrp     x30, #0x1003e3000  ; page 0x1003e3000
0x1002a7430: add      x30, x30, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7434: cmp      x0, #0
0x1002a7438: cset     w8, ne
0x1002a743c: mov      w9, #0x65
0x1002a7440: eor      w9, w19, w9
0x1002a7444: eor      w9, w9, w22
0x1002a7448: mul      w8, w8, w9
0x1002a744c: eor      w8, w8, w20
0x1002a7450: ldr      x8, [x30, w8, sxtw #3]
0x1002a7454: mov      w25, #-0xa79c
0x1002a7458: mov      x17, #0x6ef4
0x1002a745c: braa     x8, x17
0x1002a7460: mov      w8, #0x1b
0x1002a7464: eor      w8, w22, w8
0x1002a7468: add      w19, w8, #6
0x1002a746c: ldr      x8, [sp, #0x538]
0x1002a7470: mov      w9, #0x379
0x1002a7474: eor      x9, x19, x9
0x1002a7478: cmp      x8, x9
0x1002a747c: cset     w8, eq
0x1002a7480: mov      w9, #0xc5
0x1002a7484: mul      w8, w8, w9
0x1002a7488: eor      w8, w8, w22
0x1002a748c: ldr      x8, [x30, w8, sxtw #3]
0x1002a7490: mov      x17, #0x7744
0x1002a7494: braa     x8, x17
0x1002a7498: mov      w8, #0xfbfa
0x1002a749c: movk     w8, #0x24a9, lsl #16
0x1002a74a0: add      w8, w19, w8
0x1002a74a4: mov      w9, #0x3ff
0x1002a74a8: movk     w9, #0xdb56, lsl #16
0x1002a74ac: and      w8, w8, w9
0x1002a74b0: adrp     x22, #0x100400000  ; page 0x100400000
0x1002a74b4: ldr      w9, [x22, #0xaf8]
0x1002a74b8: adrp     x25, #0x100400000  ; page 0x100400000
0x1002a74bc: ldr      w10, [x25, #0xae0]
0x1002a74c0: sub      w9, w10, w9
0x1002a74c4: mov      x21, #0x365d
0x1002a74c8: movk     x21, #0x5bfd, lsl #16
0x1002a74cc: movk     x21, #0x8d9c, lsl #32
0x1002a74d0: movk     x21, #0xc9a, lsl #48
0x1002a74d4: eor      w9, w9, w21
0x1002a74d8: mul      w9, w9, w27
0x1002a74dc: adrp     x24, #0x1003a3000  ; page 0x1003a3000
0x1002a74e0: add      x24, x24, #0x880  ; 0x1003a3880
0x1002a74e4: add      x10, x24, w9, uxtb
0x1002a74e8: ldrb     w10, [x10]
0x1002a74ec: mov      w11, #0xb4
0x1002a74f0: eor      w10, w10, w11
0x1002a74f4: adrp     x26, #0x1003a3000  ; page 0x1003a3000
0x1002a74f8: add      x26, x26, #0x980  ; 0x1003a3980
0x1002a74fc: ldrb     w10, [x26, w10, uxtw]
0x1002a7500: sub      w20, w8, #0x14f
0x1002a7504: eor      w8, w9, w10
0x1002a7508: and      w8, w8, #0xff
0x1002a750c: add      w8, w8, #0x76d
0x1002a7510: ldr      x8, [x30, w8, uxtw #3]
0x1002a7514: str      x0, [sp, #0x3a8]
0x1002a7518: mov      x17, #0xe0b0
0x1002a751c: blraa    x8, x17
0x1002a7520: mov      x8, #0xf7ff
0x1002a7524: movk     x8, #0xce1f, lsl #16
0x1002a7528: movk     x8, #0xa2ff, lsl #32
0x1002a752c: movk     x8, #0xbbef, lsl #48
0x1002a7530: eor      x8, x0, x8
0x1002a7534: mov      x9, #0xeddd
0x1002a7538: movk     x9, #0x9c3f, lsl #16
0x1002a753c: movk     x9, #0x45ff, lsl #32
0x1002a7540: movk     x9, #0x77df, lsl #48
0x1002a7544: eor      x9, x20, x9
0x1002a7548: and      x9, x9, x0, lsl #1
0x1002a754c: add      x11, x9, x8
0x1002a7550: ldr      w8, [x22, #0xaf8]
0x1002a7554: ldr      w9, [x25, #0xae0]
0x1002a7558: add      w8, w9, w8
0x1002a755c: eor      w8, w8, w21
0x1002a7560: adrp     x21, #0x1003a3000  ; page 0x1003a3000
0x1002a7564: add      x21, x21, #0xb80  ; 0x1003a3b80
0x1002a7568: mul      w8, w8, w27
0x1002a756c: add      x9, x24, w8, uxtb
0x1002a7570: ldrb     w9, [x9]
0x1002a7574: mov      w10, #0xd9
0x1002a7578: eor      w9, w9, w10
0x1002a757c: ldrb     w9, [x26, w9, uxtw]
0x1002a7580: mov      x26, x11
0x1002a7584: mov      x10, #0x354
0x1002a7588: movk     x10, #0x31e0, lsl #16
0x1002a758c: movk     x10, #0x5d00, lsl #32
0x1002a7590: movk     x10, #0x4410, lsl #48
0x1002a7594: add      x10, x11, x10
0x1002a7598: eor      w8, w8, w9
0x1002a759c: and      w8, w8, #0xff
0x1002a75a0: add      w8, w8, #0x63a
0x1002a75a4: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a75a8: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a75ac: ldr      x8, [x9, w8, uxtw #3]
0x1002a75b0: add      x0, x10, #0x4cb
0x1002a75b4: mov      x1, #0x4924
0x1002a75b8: movk     x1, #0x7777, lsl #16
0x1002a75bc: movk     x1, #0x40, lsl #32
0x1002a75c0: movk     x1, #0x100, lsl #48
0x1002a75c4: mov      x17, #0xf5d9
0x1002a75c8: blraa    x8, x17
0x1002a75cc: adrp     x30, #0x1003e3000  ; page 0x1003e3000
0x1002a75d0: add      x30, x30, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a75d4: mov      x22, x0
0x1002a75d8: ldr      x0, [sp, #0x3a8]
0x1002a75dc: cmp      x22, #0
0x1002a75e0: cset     w8, eq
0x1002a75e4: mov      w9, #0xdc
0x1002a75e8: mul      w8, w8, w9
0x1002a75ec: eor      w8, w8, w19
0x1002a75f0: ldr      x8, [x30, w8, sxtw #3]
0x1002a75f4: mov      x17, #0x22a0
0x1002a75f8: braa     x8, x17
0x1002a75fc: adrp     x8, #0x100400000  ; page 0x100400000
0x1002a7600: ldr      w8, [x8, #0xaf8]
0x1002a7604: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a7608: ldr      w9, [x9, #0xae0]
0x1002a760c: add      w8, w9, w8
0x1002a7610: mov      x9, #0x365d
0x1002a7614: movk     x9, #0x5bfd, lsl #16
0x1002a7618: movk     x9, #0x8d9c, lsl #32
0x1002a761c: movk     x9, #0xc9a, lsl #48
0x1002a7620: eor      w8, w8, w9
0x1002a7624: mul      w8, w8, w27
0x1002a7628: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a762c: add      x9, x9, #0xa80  ; 0x1003a3a80
0x1002a7630: add      x9, x9, w8, uxtb
0x1002a7634: ldrb     w9, [x9]
0x1002a7638: mov      w10, #0x73
0x1002a763c: eor      w9, w9, w10
0x1002a7640: ldrb     w9, [x21, w9, uxtw]
0x1002a7644: eor      w8, w8, w9
0x1002a7648: and      w8, w8, #0xff
0x1002a764c: add      w8, w8, #0x6f8
0x1002a7650: ldr      x8, [x30, w8, uxtw #3]
0x1002a7654: mov      x17, #0xb02
0x1002a7658: blraa    x8, x17
0x1002a765c: adrp     x30, #0x1003e3000  ; page 0x1003e3000
0x1002a7660: add      x30, x30, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7664: mov      w25, #-0xa79c
0x1002a7668: adrp     x8, #0x100400000  ; page 0x100400000
0x1002a766c: ldr      w8, [x8, #0xaf8]
0x1002a7670: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a7674: ldr      w9, [x9, #0xae0]
0x1002a7678: add      w8, w9, w8
0x1002a767c: mov      x9, #0x365d
0x1002a7680: movk     x9, #0x5bfd, lsl #16
0x1002a7684: movk     x9, #0x8d9c, lsl #32
0x1002a7688: movk     x9, #0xc9a, lsl #48
0x1002a768c: eor      w8, w8, w9
0x1002a7690: mul      w8, w8, w27
0x1002a7694: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a7698: add      x9, x9, #0xa80  ; 0x1003a3a80
0x1002a769c: add      x9, x9, w8, uxtb
0x1002a76a0: ldrb     w9, [x9]
0x1002a76a4: mov      w10, #0xcc
0x1002a76a8: eor      w9, w9, w10
0x1002a76ac: ldrb     w9, [x21, w9, uxtw]
0x1002a76b0: ldr      x0, [sp, #0x4b8]
0x1002a76b4: eor      w8, w8, w9
0x1002a76b8: and      w8, w8, #0xff
0x1002a76bc: add      w8, w8, #0x7a1
0x1002a76c0: ldr      x8, [x30, w8, uxtw #3]
0x1002a76c4: mov      x17, #0xb02
0x1002a76c8: blraa    x8, x17
0x1002a76cc: ldr      x21, [sp, #0x3e8]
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
0x1002a7900: ldr      w9, [x26, #0xaf8]
0x1002a7904: adrp     x10, #0x100400000  ; page 0x100400000
0x1002a7908: ldr      w10, [x10, #0xae0]
0x1002a790c: mov      x21, #0x365d
0x1002a7910: movk     x21, #0x5bfd, lsl #16
0x1002a7914: movk     x21, #0x8d9c, lsl #32
0x1002a7918: movk     x21, #0xc9a, lsl #48
0x1002a791c: eor      w9, w9, w21
0x1002a7920: eor      w9, w9, w10
0x1002a7924: mov      w10, #0x893d
0x1002a7928: movk     w10, #0xda48, lsl #16
0x1002a792c: mov      w26, #0x893d
0x1002a7930: movk     w26, #0xda48, lsl #16
0x1002a7934: mul      w9, w9, w10
0x1002a7938: adrp     x21, #0x1003a3000  ; page 0x1003a3000
0x1002a793c: add      x21, x21, #0xe80  ; 0x1003a3e80
0x1002a7940: add      x10, x21, w9, uxtb
0x1002a7944: ldrb     w10, [x10]
0x1002a7948: mov      w11, #0xe8
0x1002a794c: eor      w10, w10, w11
0x1002a7950: mov      x0, x22
0x1002a7954: adrp     x22, #0x1003a3000  ; page 0x1003a3000
0x1002a7958: add      x22, x22, #0xf80  ; 0x1003a3f80
0x1002a795c: ldrb     w10, [x22, w10, uxtw]
0x1002a7960: orr      w19, w8, #0x80
0x1002a7964: eor      w8, w9, w10
0x1002a7968: and      w8, w8, #0xff
0x1002a796c: add      w8, w8, #0x723
0x1002a7970: ldr      x8, [x1, w8, uxtw #3]
0x1002a7974: str      x0, [sp, #0x3a0]
0x1002a7978: mov      w1, #0x1ed
0x1002a797c: mov      x17, #0xb65e
0x1002a7980: blraa    x8, x17
0x1002a7984: adrp     x13, #0x1003e3000  ; page 0x1003e3000
0x1002a7988: add      x13, x13, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a798c: mov      w8, #0xe8c6
0x1002a7990: movk     w8, #0x7fef, lsl #16
0x1002a7994: add      w9, w8, #0x737
0x1002a7998: eor      w9, w0, w9
0x1002a799c: mov      w10, #0xdffa
0x1002a79a0: movk     w10, #0xffdf, lsl #16
0x1002a79a4: and      w10, w10, w0, lsl #1
0x1002a79a8: add      w9, w10, w9
0x1002a79ac: eor      w8, w25, w8
0x1002a79b0: eor      w8, w8, w19
0x1002a79b4: cmp      w9, w8
0x1002a79b8: cset     w8, ne
0x1002a79bc: mov      w9, #0xcc
0x1002a79c0: mul      w8, w8, w9
0x1002a79c4: eor      w8, w8, w27
0x1002a79c8: ldr      x8, [x13, w8, sxtw #3]
0x1002a79cc: mov      x17, #0x119f
0x1002a79d0: braa     x8, x17
0x1002a79d4: mov      w8, #0x73a
0x1002a79d8: eor      w19, w25, w8
0x1002a79dc: mov      w8, #0x1c2
0x1002a79e0: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a79e4: ldr      w9, [x9, #0xaf8]
0x1002a79e8: adrp     x10, #0x100400000  ; page 0x100400000
0x1002a79ec: ldr      w10, [x10, #0xae0]
0x1002a79f0: sub      w9, w10, w9
0x1002a79f4: mov      x10, #0x365d
0x1002a79f8: movk     x10, #0x5bfd, lsl #16
0x1002a79fc: movk     x10, #0x8d9c, lsl #32
0x1002a7a00: movk     x10, #0xc9a, lsl #48
0x1002a7a04: eor      w9, w9, w10
0x1002a7a08: mul      w9, w9, w26
0x1002a7a0c: add      x10, x24, w9, uxtb
0x1002a7a10: ldrb     w10, [x10]
0x1002a7a14: mov      w11, #0x11
0x1002a7a18: eor      w10, w10, w11
0x1002a7a1c: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a7a20: add      x11, x11, #0x980  ; 0x1003a3980
0x1002a7a24: ldrb     w10, [x11, w10, uxtw]
0x1002a7a28: mov      x27, x24
0x1002a7a2c: eor      w24, w25, w8
0x1002a7a30: eor      w8, w9, w10
0x1002a7a34: and      w8, w8, #0xff
0x1002a7a38: add      w8, w8, #0x6fb
0x1002a7a3c: ldr      x8, [x13, w8, uxtw #3]
0x1002a7a40: mov      x17, #0x4c91
0x1002a7a44: blraa    x8, x17
0x1002a7a48: adrp     x13, #0x1003e3000  ; page 0x1003e3000
0x1002a7a4c: add      x13, x13, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7a50: ldr      w8, [x0]
0x1002a7a54: cmp      w8, #0x11
0x1002a7a58: cset     w8, eq
0x1002a7a5c: mov      w9, #-0x528
0x1002a7a60: eor      w9, w25, w9
0x1002a7a64: add      w9, w9, w24
0x1002a7a68: mov      x24, x27
0x1002a7a6c: mul      w8, w8, w9
0x1002a7a70: eor      w8, w8, w25
0x1002a7a74: ldr      x8, [x13, w8, sxtw #3]
0x1002a7a78: mov      x17, #0xbcfb
0x1002a7a7c: braa     x8, x17
0x1002a7a80: mov      w8, #0xf43e
0x1002a7a84: movk     w8, #0x52b9, lsl #16
0x1002a7a88: add      w8, w19, w8
0x1002a7a8c: mov      w9, #0xcff
0x1002a7a90: movk     w9, #0xad46, lsl #16
0x1002a7a94: and      w25, w8, w9
0x1002a7a98: mov      w8, #0x2f
0x1002a7a9c: strb     w8, [x20]
0x1002a7aa0: mov      w8, #0x50
0x1002a7aa4: strb     w8, [x20, #1]
0x1002a7aa8: mov      w8, #0x72
0x1002a7aac: strb     w8, [x20, #2]
0x1002a7ab0: mov      w8, #0x6f
0x1002a7ab4: strb     w8, [x20, #3]
0x1002a7ab8: mov      w8, #0x76
0x1002a7abc: strb     w8, [x20, #4]
0x1002a7ac0: mov      w8, #0x65
0x1002a7ac4: strb     w8, [x20, #5]
0x1002a7ac8: mov      w9, #0x6e
0x1002a7acc: strb     w9, [x20, #6]
0x1002a7ad0: mov      w10, #0x61
0x1002a7ad4: strb     w10, [x20, #7]
0x1002a7ad8: strb     w9, [x20, #8]
0x1002a7adc: mov      w27, #0x63
0x1002a7ae0: strb     w27, [x20, #9]
0x1002a7ae4: strb     w8, [x20, #0xa]
0x1002a7ae8: mov      w8, #0x56
0x1002a7aec: strb     w8, [x20, #0xb]
0x1002a7af0: mov      w8, #0x32
0x1002a7af4: strb     w8, [x20, #0xc]
0x1002a7af8: mov      x8, #0x354
0x1002a7afc: movk     x8, #0x31e0, lsl #16
0x1002a7b00: movk     x8, #0x5d00, lsl #32
0x1002a7b04: movk     x8, #0x4410, lsl #48
0x1002a7b08: ldr      x9, [sp, #0x398]
0x1002a7b0c: add      x8, x9, x8
0x1002a7b10: add      x8, x8, x25
0x1002a7b14: ldr      x0, [sp, #0x3a0]
0x1002a7b18: add      x20, x0, x8
0x1002a7b1c: strb     wzr, [x20]
0x1002a7b20: adrp     x8, #0x100400000  ; page 0x100400000
0x1002a7b24: ldr      w8, [x8, #0xaf8]
0x1002a7b28: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a7b2c: ldr      w9, [x9, #0xae0]
0x1002a7b30: mov      x10, #0x365d
0x1002a7b34: movk     x10, #0x5bfd, lsl #16
0x1002a7b38: movk     x10, #0x8d9c, lsl #32
0x1002a7b3c: movk     x10, #0xc9a, lsl #48
0x1002a7b40: eor      w8, w8, w10
0x1002a7b44: eor      w8, w8, w9
0x1002a7b48: mul      w8, w8, w26
0x1002a7b4c: add      x9, x21, w8, uxtb
0x1002a7b50: ldrb     w9, [x9]
0x1002a7b54: mov      w10, #0xe8
0x1002a7b58: eor      w9, w9, w10
0x1002a7b5c: ldrb     w9, [x22, w9, uxtw]
0x1002a7b60: eor      w8, w8, w9
0x1002a7b64: and      w8, w8, #0xff
0x1002a7b68: add      w8, w8, #0x723
0x1002a7b6c: ldr      x8, [x13, w8, uxtw #3]
0x1002a7b70: mov      w1, #0x1ed
0x1002a7b74: mov      x17, #0xb65e
0x1002a7b78: blraa    x8, x17
0x1002a7b7c: adrp     x13, #0x1003e3000  ; page 0x1003e3000
0x1002a7b80: add      x13, x13, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7b84: mov      w8, #0xf5be
0x1002a7b88: movk     w8, #0xdea2, lsl #16
0x1002a7b8c: orr      w9, w8, #1
0x1002a7b90: eor      w9, w0, w9
0x1002a7b94: mov      w10, #0xeb7e
0x1002a7b98: movk     w10, #0xbd45, lsl #16
0x1002a7b9c: and      w10, w10, w0, lsl #1
0x1002a7ba0: add      w9, w10, w9
0x1002a7ba4: cmp      w9, w8
0x1002a7ba8: cset     w8, eq
0x1002a7bac: mov      w9, #0xd
0x1002a7bb0: mul      w8, w8, w9
0x1002a7bb4: eor      w8, w8, w19
0x1002a7bb8: ldr      x8, [x13, w8, sxtw #3]
0x1002a7bbc: mov      x17, #0x8c6d
0x1002a7bc0: braa     x8, x17
0x1002a7bc4: sub      w19, w19, #0x373
0x1002a7bc8: add      w8, w19, #0x42f
0x1002a7bcc: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a7bd0: ldr      w9, [x9, #0xaf8]
0x1002a7bd4: adrp     x10, #0x100400000  ; page 0x100400000
0x1002a7bd8: ldr      w10, [x10, #0xae0]
0x1002a7bdc: sub      w9, w10, w9
0x1002a7be0: mov      x10, #0x365d
0x1002a7be4: movk     x10, #0x5bfd, lsl #16
0x1002a7be8: movk     x10, #0x8d9c, lsl #32
0x1002a7bec: movk     x10, #0xc9a, lsl #48
0x1002a7bf0: eor      w9, w9, w10
0x1002a7bf4: mul      w9, w9, w26
0x1002a7bf8: add      x10, x21, w9, uxtb
0x1002a7bfc: ldrb     w10, [x10]
0x1002a7c00: mov      w11, #0xe8
0x1002a7c04: eor      w10, w10, w11
0x1002a7c08: mov      w11, #0x82
0x1002a7c0c: ldrb     w10, [x22, w10, uxtw]
0x1002a7c10: orr      w25, w8, w11
0x1002a7c14: eor      w8, w9, w10
0x1002a7c18: and      w8, w8, #0xff
0x1002a7c1c: add      w8, w8, #0x6ee
0x1002a7c20: ldr      x8, [x13, w8, uxtw #3]
0x1002a7c24: mov      x17, #0x4c91
0x1002a7c28: blraa    x8, x17
0x1002a7c2c: adrp     x13, #0x1003e3000  ; page 0x1003e3000
0x1002a7c30: add      x13, x13, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7c34: ldr      w8, [x0]
0x1002a7c38: sub      w9, w8, w19
0x1002a7c3c: sub      w8, w19, w8
0x1002a7c40: orr      w8, w9, w8
0x1002a7c44: lsr      w8, w8, #0x1f
0x1002a7c48: mov      w9, #0x4a3
0x1002a7c4c: eor      w9, w19, w9
0x1002a7c50: sub      w10, w25, #0x4b6
0x1002a7c54: mul      w8, w8, w10
0x1002a7c58: orr      w8, w8, w9
0x1002a7c5c: ldr      x8, [x13, w8, sxtw #3]
0x1002a7c60: mov      x17, #0xbcfb
0x1002a7c64: braa     x8, x17
0x1002a7c68: adrp     x22, #0x100400000  ; page 0x100400000
0x1002a7c6c: ldr      w8, [x22, #0xaf8]
0x1002a7c70: adrp     x21, #0x100400000  ; page 0x100400000
0x1002a7c74: ldr      w9, [x21, #0xae0]
0x1002a7c78: add      w8, w9, w8
0x1002a7c7c: mov      x20, #0x365d
0x1002a7c80: movk     x20, #0x5bfd, lsl #16
0x1002a7c84: movk     x20, #0x8d9c, lsl #32
0x1002a7c88: movk     x20, #0xc9a, lsl #48
0x1002a7c8c: eor      w8, w8, w20
0x1002a7c90: mov      w19, #0x893d
0x1002a7c94: movk     w19, #0xda48, lsl #16
0x1002a7c98: mul      w8, w8, w19
0x1002a7c9c: add      x9, x24, w8, uxtb
0x1002a7ca0: ldrb     w9, [x9]
0x1002a7ca4: mov      w10, #0x52
0x1002a7ca8: eor      w9, w9, w10
0x1002a7cac: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a7cb0: add      x10, x10, #0x980  ; 0x1003a3980
0x1002a7cb4: ldrb     w9, [x10, w9, uxtw]
0x1002a7cb8: eor      w8, w8, w9
0x1002a7cbc: and      w8, w8, #0xff
0x1002a7cc0: add      w8, w8, #0x771
0x1002a7cc4: ldr      x8, [x13, w8, uxtw #3]
0x1002a7cc8: ldr      w0, [sp, #0x390]
0x1002a7ccc: mov      x17, #0xb65e
0x1002a7cd0: blraa    x8, x17
0x1002a7cd4: ldr      w8, [x22, #0xaf8]
0x1002a7cd8: ldr      w9, [x21, #0xae0]
0x1002a7cdc: eor      w8, w8, w20
0x1002a7ce0: eor      w8, w8, w9
0x1002a7ce4: mul      w8, w8, w19
0x1002a7ce8: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a7cec: add      x9, x9, #0x680  ; 0x1003a3680
0x1002a7cf0: add      x9, x9, w8, uxtb
0x1002a7cf4: ldrb     w9, [x9]
0x1002a7cf8: mov      w10, #0xb0
0x1002a7cfc: eor      w9, w9, w10
0x1002a7d00: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a7d04: add      x10, x10, #0x780  ; 0x1003a3780
0x1002a7d08: ldrb     w9, [x10, w9, uxtw]
0x1002a7d0c: eor      w8, w8, w9
0x1002a7d10: and      w8, w8, #0xff
0x1002a7d14: add      w8, w8, #0x746
0x1002a7d18: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a7d1c: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7d20: ldr      x8, [x9, w8, uxtw #3]
0x1002a7d24: ldr      x0, [sp, #0x3a8]
0x1002a7d28: mov      x17, #0xb02
0x1002a7d2c: blraa    x8, x17
0x1002a7d30: ldr      w8, [x22, #0xaf8]
0x1002a7d34: ldr      w9, [x21, #0xae0]
0x1002a7d38: add      w8, w9, w8
0x1002a7d3c: eor      w8, w8, w20
0x1002a7d40: mul      w8, w8, w19
0x1002a7d44: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a7d48: add      x9, x9, #0xa80  ; 0x1003a3a80
0x1002a7d4c: add      x9, x9, w8, uxtb
0x1002a7d50: ldrb     w9, [x9]
0x1002a7d54: mov      w10, #0x73
0x1002a7d58: eor      w9, w9, w10
0x1002a7d5c: adrp     x21, #0x1003a3000  ; page 0x1003a3000
0x1002a7d60: add      x21, x21, #0xb80  ; 0x1003a3b80
0x1002a7d64: ldrb     w9, [x21, w9, uxtw]
0x1002a7d68: eor      w8, w8, w9
0x1002a7d6c: and      w8, w8, #0xff
0x1002a7d70: add      w8, w8, #0x6f8
0x1002a7d74: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a7d78: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7d7c: ldr      x8, [x9, w8, uxtw #3]
0x1002a7d80: ldr      x0, [sp, #0x3a0]
0x1002a7d84: mov      x17, #0xb02
0x1002a7d88: blraa    x8, x17
0x1002a7d8c: adrp     x30, #0x1003e3000  ; page 0x1003e3000
0x1002a7d90: add      x30, x30, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7d94: mov      w25, #-0xa79c
0x1002a7d98: mov      w27, #0x893d
0x1002a7d9c: movk     w27, #0xda48, lsl #16
0x1002a7da0: b        #0x1002a7668
0x1002a7da4: str      x25, [sp, #0x388]
0x1002a7da8: mov      w8, #0x4dd
0x1002a7dac: eor      w8, w25, w8
0x1002a7db0: mov      w9, #0x2f
0x1002a7db4: strb     w9, [x20]
0x1002a7db8: mov      w9, #0x70
0x1002a7dbc: strb     w9, [x20, #1]
0x1002a7dc0: mov      w9, #0x73
0x1002a7dc4: strb     w9, [x20, #2]
0x1002a7dc8: strb     w27, [x20, #3]
0x1002a7dcc: mov      w10, #0x2e
0x1002a7dd0: strb     w10, [x20, #4]
0x1002a7dd4: strb     w9, [x20, #5]
0x1002a7dd8: mov      w9, #0x75
0x1002a7ddc: strb     w9, [x20, #6]
0x1002a7de0: mov      w9, #0x69
0x1002a7de4: strb     w9, [x20, #7]
0x1002a7de8: mov      x9, #0x354
0x1002a7dec: movk     x9, #0x31e0, lsl #16
0x1002a7df0: movk     x9, #0x5d00, lsl #32
0x1002a7df4: movk     x9, #0x4410, lsl #48
0x1002a7df8: ldr      x10, [sp, #0x398]
0x1002a7dfc: add      x9, x9, x10
0x1002a7e00: add      x9, x9, #0x4ca
0x1002a7e04: ldr      x22, [sp, #0x3a0]
0x1002a7e08: strb     wzr, [x22, x9]
0x1002a7e0c: mov      w9, #0x13
0x1002a7e10: mov      w20, #0x56
0x1002a7e14: adrp     x27, #0x100400000  ; page 0x100400000
0x1002a7e18: ldr      w10, [x27, #0xaf8]
0x1002a7e1c: adrp     x19, #0x100400000  ; page 0x100400000
0x1002a7e20: ldr      w11, [x19, #0xae0]
0x1002a7e24: mov      x21, #0x365d
0x1002a7e28: movk     x21, #0x5bfd, lsl #16
0x1002a7e2c: movk     x21, #0x8d9c, lsl #32
0x1002a7e30: movk     x21, #0xc9a, lsl #48
0x1002a7e34: eor      w10, w10, w21
0x1002a7e38: eor      w10, w10, w11
0x1002a7e3c: mov      w26, #0x893d
0x1002a7e40: movk     w26, #0xda48, lsl #16
0x1002a7e44: mul      w10, w10, w26
0x1002a7e48: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a7e4c: add      x11, x11, #0x680  ; 0x1003a3680
0x1002a7e50: add      x11, x11, w10, uxtb
0x1002a7e54: ldrb     w11, [x11]
0x1002a7e58: mov      w12, #0xb0
0x1002a7e5c: eor      w11, w11, w12
0x1002a7e60: adrp     x12, #0x1003a3000  ; page 0x1003a3000
0x1002a7e64: add      x12, x12, #0x780  ; 0x1003a3780
0x1002a7e68: ldrb     w11, [x12, w11, uxtw]
0x1002a7e6c: mul      w8, w8, w9
0x1002a7e70: str      w8, [sp, #0x398]
0x1002a7e74: eor      w8, w10, w11
0x1002a7e78: and      w8, w8, #0xff
0x1002a7e7c: add      w8, w8, #0x764
0x1002a7e80: ldr      x8, [x13, w8, uxtw #3]
0x1002a7e84: ldr      w0, [sp, #0x390]
0x1002a7e88: mov      x17, #0xb65e
0x1002a7e8c: blraa    x8, x17
0x1002a7e90: ldr      w8, [x27, #0xaf8]
0x1002a7e94: ldr      w9, [x19, #0xae0]
0x1002a7e98: add      w8, w9, w8
0x1002a7e9c: eor      w8, w8, w21
0x1002a7ea0: mul      w8, w8, w26
0x1002a7ea4: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a7ea8: add      x9, x9, #0x480  ; 0x1003a3480
0x1002a7eac: add      x9, x9, w8, uxtb
0x1002a7eb0: ldrb     w9, [x9]
0x1002a7eb4: eor      w9, w9, w20
0x1002a7eb8: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a7ebc: add      x10, x10, #0x580  ; 0x1003a3580
0x1002a7ec0: ldrb     w9, [x10, w9, uxtw]
0x1002a7ec4: eor      w8, w8, w9
0x1002a7ec8: and      w8, w8, #0xff
0x1002a7ecc: add      w8, w8, #0x6d1
0x1002a7ed0: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a7ed4: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7ed8: ldr      x8, [x9, w8, uxtw #3]
0x1002a7edc: ldr      x0, [sp, #0x3a8]
0x1002a7ee0: mov      x17, #0xb02
0x1002a7ee4: blraa    x8, x17
0x1002a7ee8: ldr      w8, [x27, #0xaf8]
0x1002a7eec: ldr      w9, [x19, #0xae0]
0x1002a7ef0: eor      w8, w8, w21
0x1002a7ef4: eor      w8, w8, w9
0x1002a7ef8: mul      w8, w8, w26
0x1002a7efc: adrp     x25, #0x1003a3000  ; page 0x1003a3000
0x1002a7f00: add      x25, x25, #0xa80  ; 0x1003a3a80
0x1002a7f04: add      x9, x25, w8, uxtb
0x1002a7f08: ldrb     w9, [x9]
0x1002a7f0c: mov      w20, #0xcc
0x1002a7f10: eor      w9, w9, w20
0x1002a7f14: adrp     x24, #0x1003a3000  ; page 0x1003a3000
0x1002a7f18: add      x24, x24, #0xb80  ; 0x1003a3b80
0x1002a7f1c: ldrb     w9, [x24, w9, uxtw]
0x1002a7f20: eor      w8, w8, w9
0x1002a7f24: and      w8, w8, #0xff
0x1002a7f28: add      w8, w8, #0x7bf
0x1002a7f2c: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a7f30: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7f34: ldr      x8, [x9, w8, uxtw #3]
0x1002a7f38: mov      w0, #0x12
0x1002a7f3c: mov      x17, #0xb65e
0x1002a7f40: blraa    x8, x17
0x1002a7f44: str      w0, [sp, #0x3a8]
0x1002a7f48: ldr      w8, [x27, #0xaf8]
0x1002a7f4c: ldr      w9, [x19, #0xae0]
0x1002a7f50: ldr      w19, [sp, #0x398]
0x1002a7f54: add      w8, w9, w8
0x1002a7f58: eor      w8, w8, w21
0x1002a7f5c: mul      w8, w8, w26
0x1002a7f60: add      x9, x25, w8, uxtb
0x1002a7f64: ldrb     w9, [x9]
0x1002a7f68: eor      w9, w9, w20
0x1002a7f6c: ldrb     w9, [x24, w9, uxtw]
0x1002a7f70: eor      w8, w8, w9
0x1002a7f74: and      w8, w8, #0xff
0x1002a7f78: add      w8, w8, #0x7d4
0x1002a7f7c: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a7f80: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7f84: ldr      x8, [x9, w8, uxtw #3]
0x1002a7f88: mov      x0, x22
0x1002a7f8c: mov      w1, #0x121
0x1002a7f90: mov      x17, #0xd16
0x1002a7f94: blraa    x8, x17
0x1002a7f98: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a7f9c: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a7fa0: mov      w8, #0xf65b
0x1002a7fa4: movk     w8, #0xedfc, lsl #16
0x1002a7fa8: eor      w8, w0, w8
0x1002a7fac: mov      w9, #0xecb6
0x1002a7fb0: movk     w9, #0xdbf9, lsl #16
0x1002a7fb4: and      w9, w9, w0, lsl #1
0x1002a7fb8: add      w8, w9, w8
0x1002a7fbc: mov      w9, #0x5fb0
0x1002a7fc0: movk     w9, #0x1627, lsl #16
0x1002a7fc4: add      w22, w8, w9
0x1002a7fc8: mov      w9, #0xbe8
0x1002a7fcc: movk     w9, #0x9203, lsl #16
0x1002a7fd0: eor      w9, w19, w9
0x1002a7fd4: add      w9, w8, w9
0x1002a7fd8: mvn      w9, w9
0x1002a7fdc: lsr      w9, w9, #0x1f
0x1002a7fe0: lsl      w10, w9, #1
0x1002a7fe4: orr      w9, w10, w9, lsl #2
0x1002a7fe8: ldr      x10, [sp, #0x388]
0x1002a7fec: eor      w9, w9, w10
0x1002a7ff0: ldr      x9, [x12, w9, sxtw #3]
0x1002a7ff4: mov      x17, #0xbcfb
0x1002a7ff8: braa     x9, x17
0x1002a7ffc: add      w20, w19, #0x68
0x1002a8000: mov      w8, #0x32d4
0x1002a8004: movk     w8, #0x1569, lsl #16
0x1002a8008: add      w8, w19, w8
0x1002a800c: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a8010: ldr      w9, [x9, #0xaf8]
0x1002a8014: adrp     x10, #0x100400000  ; page 0x100400000
0x1002a8018: ldr      w10, [x10, #0xae0]
0x1002a801c: sub      w9, w10, w9
0x1002a8020: mov      x10, #0x365d
0x1002a8024: movk     x10, #0x5bfd, lsl #16
0x1002a8028: movk     x10, #0x8d9c, lsl #32
0x1002a802c: movk     x10, #0xc9a, lsl #48
0x1002a8030: eor      w9, w9, w10
0x1002a8034: mov      w10, #0x893d
0x1002a8038: movk     w10, #0xda48, lsl #16
0x1002a803c: mul      w9, w9, w10
0x1002a8040: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a8044: add      x10, x10, #0x880  ; 0x1003a3880
0x1002a8048: add      x10, x10, w9, uxtb
0x1002a804c: ldrb     w10, [x10]
0x1002a8050: mov      w11, #0x52
0x1002a8054: eor      w10, w10, w11
0x1002a8058: mov      w11, #0xcade
0x1002a805c: movk     w11, #0xea96, lsl #16
0x1002a8060: adrp     x13, #0x1003a3000  ; page 0x1003a3000
0x1002a8064: add      x13, x13, #0x980  ; 0x1003a3980
0x1002a8068: ldrb     w10, [x13, w10, uxtw]
0x1002a806c: orr      w27, w8, w11
0x1002a8070: eor      w8, w9, w10
0x1002a8074: and      w8, w8, #0xff
0x1002a8078: add      w8, w8, #0x72f
0x1002a807c: ldr      x8, [x12, w8, uxtw #3]
0x1002a8080: mov      x17, #0x4c91
0x1002a8084: blraa    x8, x17
0x1002a8088: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a808c: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a8090: ldr      w8, [x0]  ; -> ___der_key_remote_session_signing_key_certificate+0x0
0x1002a8094: mov      w9, #0x2b7
0x1002a8098: eor      w9, w20, w9
0x1002a809c: cmp      w8, w9
0x1002a80a0: cset     w8, eq
0x1002a80a4: eor      w9, w27, #0xffffffe1
0x1002a80a8: mul      w8, w8, w9
0x1002a80ac: eor      w8, w8, w19
0x1002a80b0: ldr      x8, [x12, w8, sxtw #3]
0x1002a80b4: mov      w25, #-0xa47e
0x1002a80b8: mov      w21, #0xa9f5
0x1002a80bc: movk     w21, #0xfbdb, lsl #16
0x1002a80c0: mov      x17, #0x2f79
0x1002a80c4: braa     x8, x17
0x1002a80c8: mov      w8, #0x2780
0x1002a80cc: movk     w8, #0xf706, lsl #16
0x1002a80d0: add      w8, w27, w8
0x1002a80d4: mov      w9, #0xbbf6
0x1002a80d8: movk     w9, #0x14aa, lsl #16
0x1002a80dc: add      w9, w27, w9
0x1002a80e0: mov      w10, #0x46bf
0x1002a80e4: movk     w10, #0xeb55, lsl #16
0x1002a80e8: and      w20, w9, w10
0x1002a80ec: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a80f0: ldr      w9, [x9, #0xaf8]
0x1002a80f4: adrp     x10, #0x100400000  ; page 0x100400000
0x1002a80f8: ldr      w10, [x10, #0xae0]
0x1002a80fc: sub      w9, w10, w9
0x1002a8100: mov      x10, #0x365d
0x1002a8104: movk     x10, #0x5bfd, lsl #16
0x1002a8108: movk     x10, #0x8d9c, lsl #32
0x1002a810c: movk     x10, #0xc9a, lsl #48
0x1002a8110: eor      w9, w9, w10
0x1002a8114: mov      w10, #0x893d
0x1002a8118: movk     w10, #0xda48, lsl #16
0x1002a811c: mul      w9, w9, w10
0x1002a8120: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a8124: add      x10, x10, #0x480  ; 0x1003a3480
0x1002a8128: add      x10, x10, w9, uxtb
0x1002a812c: ldrb     w10, [x10]
0x1002a8130: mov      w11, #0x97
0x1002a8134: eor      w10, w10, w11
0x1002a8138: mov      w11, #0xdacd
0x1002a813c: movk     w11, #0x8f9, lsl #16
0x1002a8140: adrp     x13, #0x1003a3000  ; page 0x1003a3000
0x1002a8144: add      x13, x13, #0x580  ; 0x1003a3580
0x1002a8148: ldrb     w10, [x13, w10, uxtw]
0x1002a814c: and      w19, w8, w11
0x1002a8150: eor      w8, w9, w10
0x1002a8154: and      w8, w8, #0xff
0x1002a8158: add      w8, w8, #0x750
0x1002a815c: ldr      x8, [x12, w8, uxtw #3]
0x1002a8160: mov      w9, #0x1a4
0x1002a8164: str      x9, [sp]
0x1002a8168: ldr      x0, [sp, #0x3a0]
0x1002a816c: mov      w1, #0x321
0x1002a8170: mov      w2, #4
0x1002a8174: mov      w3, #0
0x1002a8178: mov      x17, #0xcb87
0x1002a817c: blraa    x8, x17
0x1002a8180: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a8184: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a8188: mov      w8, #0x5d96
0x1002a818c: movk     w8, #0x77af, lsl #16
0x1002a8190: eor      w8, w19, w8
0x1002a8194: eor      w8, w8, w0
0x1002a8198: mov      w9, #0xbfb6
0x1002a819c: movk     w9, #0xef5e, lsl #16
0x1002a81a0: and      w9, w9, w0, lsl #1
0x1002a81a4: add      w8, w9, w8
0x1002a81a8: mov      w9, #0xf630
0x1002a81ac: movk     w9, #0x8c74, lsl #16
0x1002a81b0: add      w22, w8, w9
0x1002a81b4: mov      w9, #0xa025
0x1002a81b8: movk     w9, #0x850, lsl #16
0x1002a81bc: add      w8, w8, w9
0x1002a81c0: sub      w9, w27, w8
0x1002a81c4: eor      w8, w8, w27
0x1002a81c8: bic      w9, w9, w8
0x1002a81cc: and      w8, w27, w8
0x1002a81d0: orr      w8, w8, w9
0x1002a81d4: mvn      w8, w8
0x1002a81d8: lsr      w8, w8, #0x1f
0x1002a81dc: mov      w9, #0x24d
0x1002a81e0: and      w9, w27, w9
0x1002a81e4: mov      w10, #0xf1
0x1002a81e8: mul      w8, w8, w10
0x1002a81ec: eor      w8, w8, w9
0x1002a81f0: ldr      x8, [x12, w8, uxtw #3]
0x1002a81f4: mov      x17, #0x2f79
0x1002a81f8: braa     x8, x17
0x1002a81fc: add      w9, w19, #0x53
0x1002a8200: mov      w10, #0x15
0x1002a8204: orr      w20, w9, w10
0x1002a8208: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a820c: ldr      w9, [x9, #0xaf8]
0x1002a8210: adrp     x10, #0x100400000  ; page 0x100400000
0x1002a8214: ldr      w10, [x10, #0xae0]
0x1002a8218: sub      w9, w10, w9
0x1002a821c: mov      x10, #0x365d
0x1002a8220: movk     x10, #0x5bfd, lsl #16
0x1002a8224: movk     x10, #0x8d9c, lsl #32
0x1002a8228: movk     x10, #0xc9a, lsl #48
0x1002a822c: eor      w9, w9, w10
0x1002a8230: mov      w10, #0x893d
0x1002a8234: movk     w10, #0xda48, lsl #16
0x1002a8238: mul      w9, w9, w10
0x1002a823c: add      x10, x25, w9, uxtb
0x1002a8240: ldrb     w10, [x10]
0x1002a8244: mov      w11, #0xeb
0x1002a8248: eor      w10, w10, w11
0x1002a824c: ldrb     w10, [x24, w10, uxtw]
0x1002a8250: mov      w11, #0x9a5
0x1002a8254: movk     w11, #0x1203, lsl #16
0x1002a8258: eor      w9, w9, w10
0x1002a825c: and      w9, w9, #0xff
0x1002a8260: add      w9, w9, #0x7b0
0x1002a8264: ldr      x9, [x12, w9, uxtw #3]
0x1002a8268: mov      w10, #4
0x1002a826c: str      x10, [sp]
0x1002a8270: add      w0, w8, w11
0x1002a8274: mov      w1, #0x40
0x1002a8278: mov      x17, #0xa135
0x1002a827c: blraa    x9, x17
0x1002a8280: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a8284: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a8288: cmp      w0, #0
0x1002a828c: cset     w8, eq
0x1002a8290: mov      w9, #0x244
0x1002a8294: eor      w9, w20, w9
0x1002a8298: mul      w8, w8, w9
0x1002a829c: eor      w8, w8, w19
0x1002a82a0: ldr      x8, [x12, w8, sxtw #3]
0x1002a82a4: mov      w25, #-0xa7a2
0x1002a82a8: mov      w21, #0xa9f5
0x1002a82ac: movk     w21, #0xfbdb, lsl #16
0x1002a82b0: mov      x17, #0x2f79
0x1002a82b4: braa     x8, x17
0x1002a82b8: mov      w8, #0x8343
0x1002a82bc: movk     w8, #0xe570, lsl #16
0x1002a82c0: add      w8, w28, w8
0x1002a82c4: add      w20, w19, #0x68
0x1002a82c8: mov      w9, #0x80d0
0x1002a82cc: movk     w9, #0x46ef, lsl #16
0x1002a82d0: cmp      w8, w9
0x1002a82d4: mov      x9, #0x100000000
0x1002a82d8: csel     x9, x9, xzr, lo
0x1002a82dc: orr      x27, x8, x9
0x1002a82e0: adrp     x8, #0x100400000  ; page 0x100400000
0x1002a82e4: ldr      w8, [x8, #0xaf8]
0x1002a82e8: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a82ec: ldr      w9, [x9, #0xae0]
0x1002a82f0: add      w8, w9, w8
0x1002a82f4: mov      x9, #0x365d
0x1002a82f8: movk     x9, #0x5bfd, lsl #16
0x1002a82fc: movk     x9, #0x8d9c, lsl #32
0x1002a8300: movk     x9, #0xc9a, lsl #48
0x1002a8304: eor      w8, w8, w9
0x1002a8308: mov      w9, #0x893d
0x1002a830c: movk     w9, #0xda48, lsl #16
0x1002a8310: mul      w8, w8, w9
0x1002a8314: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a8318: add      x9, x9, #0xe80  ; 0x1003a3e80
0x1002a831c: add      x9, x9, w8, uxtb
0x1002a8320: ldrb     w9, [x9]
0x1002a8324: mov      w10, #0xe8
0x1002a8328: eor      w9, w9, w10
0x1002a832c: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a8330: add      x10, x10, #0xf80  ; 0x1003a3f80
0x1002a8334: ldrb     w9, [x10, w9, uxtw]
0x1002a8338: mov      x24, #-0x80d0
0x1002a833c: movk     x24, #0xb910, lsl #16
0x1002a8340: eor      w8, w8, w9
0x1002a8344: and      w8, w8, #0xff
0x1002a8348: add      w8, w8, #0x738
0x1002a834c: ldr      x8, [x12, w8, uxtw #3]
0x1002a8350: add      w0, w22, w21
0x1002a8354: add      x2, x27, x24
0x1002a8358: ldr      x1, [sp, #0x3e0]
0x1002a835c: mov      x17, #0x61ba
0x1002a8360: blraa    x8, x17
0x1002a8364: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a8368: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a836c: mov      x8, #0x7d8a
0x1002a8370: movk     x8, #0xfbfd, lsl #16
0x1002a8374: movk     x8, #0xf777, lsl #32
0x1002a8378: movk     x8, #0xf9bd, lsl #48
0x1002a837c: eor      x8, x20, x8
0x1002a8380: eor      x8, x8, x0
0x1002a8384: mov      x9, #0xfe7e
0x1002a8388: movk     x9, #0xf7fa, lsl #16
0x1002a838c: movk     x9, #0xeeef, lsl #32
0x1002a8390: movk     x9, #0xf37b, lsl #48
0x1002a8394: and      x9, x9, x0, lsl #1
0x1002a8398: sub      x8, x8, x27
0x1002a839c: add      x8, x8, x9
0x1002a83a0: mov      x9, #0xfe6f
0x1002a83a4: movk     x9, #0xb50d, lsl #16
0x1002a83a8: movk     x9, #0xf777, lsl #32
0x1002a83ac: movk     x9, #0xf9bd, lsl #48
0x1002a83b0: cmp      x8, x9
0x1002a83b4: cset     w8, eq
0x1002a83b8: mov      w9, #0x568
0x1002a83bc: mul      w8, w8, w9
0x1002a83c0: eor      w8, w8, w19
0x1002a83c4: ldr      x8, [x12, w8, sxtw #3]
0x1002a83c8: mov      w25, #-0xa7ad
0x1002a83cc: mov      x17, #0x2f79
0x1002a83d0: braa     x8, x17
0x1002a83d4: adrp     x8, #0x100400000  ; page 0x100400000
0x1002a83d8: ldr      w8, [x8, #0xaf8]
0x1002a83dc: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a83e0: ldr      w9, [x9, #0xae0]
0x1002a83e4: mov      x10, #0x365d
0x1002a83e8: movk     x10, #0x5bfd, lsl #16
0x1002a83ec: movk     x10, #0x8d9c, lsl #32
0x1002a83f0: movk     x10, #0xc9a, lsl #48
0x1002a83f4: eor      w8, w8, w10
0x1002a83f8: eor      w8, w8, w9
0x1002a83fc: mov      w9, #0x893d
0x1002a8400: movk     w9, #0xda48, lsl #16
0x1002a8404: mul      w8, w8, w9
0x1002a8408: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a840c: add      x9, x9, #0x480  ; 0x1003a3480
0x1002a8410: add      x9, x9, w8, uxtb
0x1002a8414: ldrb     w9, [x9]
0x1002a8418: mov      w10, #0x72
0x1002a841c: eor      w9, w9, w10
0x1002a8420: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a8424: add      x10, x10, #0x580  ; 0x1003a3580
0x1002a8428: ldrb     w9, [x10, w9, uxtw]
0x1002a842c: eor      w8, w8, w9
0x1002a8430: and      w8, w8, #0xff
0x1002a8434: add      w8, w8, #0x725
0x1002a8438: ldr      x8, [x12, w8, uxtw #3]
0x1002a843c: add      w0, w22, w21
0x1002a8440: add      x1, x27, x24
0x1002a8444: mov      x17, #0xb65e
0x1002a8448: blraa    x8, x17
0x1002a844c: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a8450: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a8454: sub      w8, w19, #0x24e
0x1002a8458: cmp      w0, w8
0x1002a845c: mov      w8, #-0xa7ae
0x1002a8460: csel     w25, w8, wzr, eq
0x1002a8464: mov      w11, #0x893d
0x1002a8468: movk     w11, #0xda48, lsl #16
0x1002a846c: sub      w8, w20, #0x43
0x1002a8470: orr      w19, w8, #0x100
0x1002a8474: mov      w8, #0x4cbd
0x1002a8478: movk     w8, #0xd25d, lsl #16
0x1002a847c: add      w8, w20, w8
0x1002a8480: mov      w9, #0xb3ff
0x1002a8484: movk     w9, #0x2da2, lsl #16
0x1002a8488: and      w8, w8, w9
0x1002a848c: add      w9, w21, #0x92
0x1002a8490: eor      w9, w8, w9
0x1002a8494: add      w0, w9, w22
0x1002a8498: sub      w9, w19, #0x373
0x1002a849c: cmp      w0, w9
0x1002a84a0: cset     w9, gt
0x1002a84a4: mov      w10, #0xb
0x1002a84a8: mul      w9, w9, w10
0x1002a84ac: eor      w9, w9, w20
0x1002a84b0: ldr      x9, [x12, w9, sxtw #3]
0x1002a84b4: adrp     x28, #0x1003a3000  ; page 0x1003a3000
0x1002a84b8: add      x28, x28, #0xc80  ; 0x1003a3c80
0x1002a84bc: adrp     x13, #0x1003a3000  ; page 0x1003a3000
0x1002a84c0: add      x13, x13, #0xd80  ; 0x1003a3d80
0x1002a84c4: mov      x17, #0x318d
0x1002a84c8: braa     x9, x17
0x1002a84cc: adrp     x8, #0x100400000  ; page 0x100400000
0x1002a84d0: ldr      w8, [x8, #0xaf8]
0x1002a84d4: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a84d8: ldr      w9, [x9, #0xae0]
0x1002a84dc: sub      w8, w9, w8
0x1002a84e0: mov      x9, #0x365d
0x1002a84e4: movk     x9, #0x5bfd, lsl #16
0x1002a84e8: movk     x9, #0x8d9c, lsl #32
0x1002a84ec: movk     x9, #0xc9a, lsl #48
0x1002a84f0: eor      w8, w8, w9
0x1002a84f4: mul      w8, w8, w11
0x1002a84f8: add      x9, x28, w8, uxtb
0x1002a84fc: ldrb     w9, [x9]
0x1002a8500: mov      w10, #0xfd
0x1002a8504: eor      w9, w9, w10
0x1002a8508: ldrb     w9, [x13, w9, uxtw]
0x1002a850c: eor      w8, w8, w9
0x1002a8510: and      w8, w8, #0xff
0x1002a8514: add      w8, w8, #0x78f
0x1002a8518: ldr      x8, [x12, w8, uxtw #3]
0x1002a851c: mov      x17, #0xf7ed
0x1002a8520: blraa    x8, x17
0x1002a8524: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a8528: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a852c: b        #0x1002a8534
0x1002a8530: mov      x19, x8
0x1002a8534: mov      w8, #0x375
0x1002a8538: eor      w8, w19, w8
0x1002a853c: mov      w9, #0x370
0x1002a8540: eor      w9, w19, w9
0x1002a8544: mov      w10, #0x356
0x1002a8548: mul      w20, w9, w10
0x1002a854c: mov      w9, #0xf4
0x1002a8550: mul      w8, w8, w9
0x1002a8554: sub      w9, w19, #0x124
0x1002a8558: mov      w10, #0x6ac
0x1002a855c: eor      w10, w8, w10
0x1002a8560: cmp      w25, w10
0x1002a8564: cset     w10, ge
0x1002a8568: mov      w11, #0xed
0x1002a856c: mul      w10, w10, w11
0x1002a8570: eor      w9, w10, w9
0x1002a8574: ldr      x9, [x12, w9, sxtw #3]
0x1002a8578: mov      x17, #0x8631
0x1002a857c: braa     x9, x17
0x1002a8580: sub      w19, w8, #0x130
0x1002a8584: mov      w9, #-0xa7ad
0x1002a8588: cmp      w25, w9
0x1002a858c: cset     w9, eq
0x1002a8590: mov      w10, #0x4dc
0x1002a8594: eor      w10, w19, w10
0x1002a8598: mul      w9, w10, w9
0x1002a859c: eor      w9, w9, w8
0x1002a85a0: ldr      x9, [x12, w9, sxtw #3]
0x1002a85a4: mov      x20, x8
0x1002a85a8: mov      x17, #0x1c03
0x1002a85ac: braa     x9, x17
0x1002a85b0: mov      w8, #0x24b
0x1002a85b4: eor      w27, w20, w8
0x1002a85b8: mov      w8, #0x3d0
0x1002a85bc: adrp     x24, #0x100400000  ; page 0x100400000
0x1002a85c0: ldr      w9, [x24, #0xaf8]
0x1002a85c4: adrp     x25, #0x100400000  ; page 0x100400000
0x1002a85c8: ldr      w10, [x25, #0xae0]
0x1002a85cc: mov      x22, #0x365d
0x1002a85d0: movk     x22, #0x5bfd, lsl #16
0x1002a85d4: movk     x22, #0x8d9c, lsl #32
0x1002a85d8: movk     x22, #0xc9a, lsl #48
0x1002a85dc: eor      w9, w9, w22
0x1002a85e0: eor      w9, w9, w10
0x1002a85e4: mov      w21, #0x893d
0x1002a85e8: movk     w21, #0xda48, lsl #16
0x1002a85ec: mul      w9, w9, w21
0x1002a85f0: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a85f4: add      x10, x10, #0xa80  ; 0x1003a3a80
0x1002a85f8: add      x10, x10, w9, uxtb
0x1002a85fc: ldrb     w10, [x10]
0x1002a8600: mov      w11, #0xeb
0x1002a8604: eor      w10, w10, w11
0x1002a8608: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a860c: add      x11, x11, #0xb80  ; 0x1003a3b80
0x1002a8610: ldrb     w10, [x11, w10, uxtw]
0x1002a8614: eor      w19, w20, w8
0x1002a8618: eor      w8, w9, w10
0x1002a861c: and      w8, w8, #0xff
0x1002a8620: add      w8, w8, #0x77a
0x1002a8624: ldr      x8, [x12, w8, uxtw #3]
0x1002a8628: ldr      x26, [sp, #0x3a0]
0x1002a862c: mov      x0, x26
0x1002a8630: mov      x17, #0xe0b0
0x1002a8634: blraa    x8, x17
0x1002a8638: mov      w8, #0x14e8
0x1002a863c: movk     w8, #0x12cf, lsl #16
0x1002a8640: and      w8, w8, w0, lsl #1
0x1002a8644: mov      w9, #0x8a21
0x1002a8648: movk     w9, #0x967, lsl #16
0x1002a864c: add      w10, w27, w9
0x1002a8650: eor      w10, w10, w19
0x1002a8654: add      w10, w0, w10
0x1002a8658: sub      w8, w10, w8
0x1002a865c: adrp     x10, #0x1003fb000  ; page 0x1003fb000
0x1002a8660: ldr      x10, [x10, #0x1a0]  ; -> __mh_execute_header+0x19b
0x1002a8664: ldr      x0, [x10]
0x1002a8668: ldr      w10, [x24, #0xaf8]
0x1002a866c: ldr      w11, [x25, #0xae0]
0x1002a8670: add      w10, w11, w10
0x1002a8674: eor      w10, w10, w22
0x1002a8678: mul      w10, w10, w21
0x1002a867c: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a8680: add      x11, x11, #0x480  ; 0x1003a3480
0x1002a8684: add      x11, x11, w10, uxtb
0x1002a8688: ldrb     w11, [x11]
0x1002a868c: mov      w22, #0x56
0x1002a8690: eor      w11, w11, w22
0x1002a8694: adrp     x12, #0x1003a3000  ; page 0x1003a3000
0x1002a8698: add      x12, x12, #0x580  ; 0x1003a3580
0x1002a869c: ldrb     w11, [x12, w11, uxtw]
0x1002a86a0: add      x9, x9, #0x53
0x1002a86a4: eor      w10, w10, w11
0x1002a86a8: and      w10, w10, #0xff
0x1002a86ac: add      w10, w10, #0x6f0
0x1002a86b0: adrp     x11, #0x1003e3000  ; page 0x1003e3000
0x1002a86b4: add      x11, x11, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a86b8: ldr      x10, [x11, w10, uxtw #3]
0x1002a86bc: eor      x2, x8, x9
0x1002a86c0: mov      x1, x26
0x1002a86c4: mov      w3, #0
0x1002a86c8: mov      x17, #0x61ba
0x1002a86cc: blraa    x10, x17
0x1002a86d0: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a86d4: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a86d8: mov      w25, #0
0x1002a86dc: cmp      x0, #0
0x1002a86e0: cset     w8, ne
0x1002a86e4: mov      w9, #0x19
0x1002a86e8: mul      w8, w8, w9
0x1002a86ec: eor      w8, w8, w20
0x1002a86f0: ldr      x8, [x12, w8, sxtw #3]
0x1002a86f4: mov      x17, #0x1c03
0x1002a86f8: braa     x8, x17
0x1002a86fc: mov      w8, #0x4c0
0x1002a8700: eor      w8, w27, w8
0x1002a8704: add      w8, w8, w8, lsl #3
0x1002a8708: lsl      w19, w8, #2
0x1002a870c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002a8710: ldr      x8, [x8, #0x1c8]  ; -> c@"__objc_methlist"
0x1002a8714: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002a8718: ldr      x9, [x9, #0x1b0]  ; -> __mh_execute_header+0x19d
0x1002a871c: ldr      x1, [x8]
0x1002a8720: adrp     x26, #0x100400000  ; page 0x100400000
0x1002a8724: ldr      w8, [x26, #0xaf8]
0x1002a8728: adrp     x27, #0x100400000  ; page 0x100400000
0x1002a872c: ldr      w10, [x27, #0xae0]
0x1002a8730: sub      w8, w10, w8
0x1002a8734: mov      x24, #0x365d
0x1002a8738: movk     x24, #0x5bfd, lsl #16
0x1002a873c: movk     x24, #0x8d9c, lsl #32
0x1002a8740: movk     x24, #0xc9a, lsl #48
0x1002a8744: eor      w8, w8, w24
0x1002a8748: mov      w21, #0x893d
0x1002a874c: movk     w21, #0xda48, lsl #16
0x1002a8750: mul      w8, w8, w21
0x1002a8754: add      x10, x28, w8, uxtb
0x1002a8758: ldrb     w10, [x10]
0x1002a875c: mov      w11, #0x17
0x1002a8760: eor      w10, w10, w11
0x1002a8764: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a8768: add      x11, x11, #0xd80  ; 0x1003a3d80
0x1002a876c: ldrb     w10, [x11, w10, uxtw]
0x1002a8770: ldr      x2, [x9]
0x1002a8774: eor      w8, w8, w10
0x1002a8778: and      w8, w8, #0xff
0x1002a877c: add      w8, w8, #0x73c
0x1002a8780: ldr      x8, [x12, w8, uxtw #3]
0x1002a8784: mov      x25, x0
0x1002a8788: mov      x3, #0
0x1002a878c: mov      x17, #0x223f
0x1002a8790: blraa    x8, x17
0x1002a8794: eor      w8, w0, #0xfffffffd
0x1002a8798: lsl      w9, w0, #1
0x1002a879c: and      w9, w9, #0xfffffffb
0x1002a87a0: add      w20, w9, w8
0x1002a87a4: sub      w8, w19, #0x7f
0x1002a87a8: ldr      w9, [x26, #0xaf8]
0x1002a87ac: ldr      w10, [x27, #0xae0]
0x1002a87b0: add      w9, w10, w9
0x1002a87b4: eor      w9, w9, w24
0x1002a87b8: mul      w9, w9, w21
0x1002a87bc: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a87c0: add      x10, x10, #0x480  ; 0x1003a3480
0x1002a87c4: add      x10, x10, w9, uxtb
0x1002a87c8: ldrb     w10, [x10]
0x1002a87cc: eor      w10, w10, w22
0x1002a87d0: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a87d4: add      x11, x11, #0x580  ; 0x1003a3580
0x1002a87d8: ldrb     w10, [x11, w10, uxtw]
0x1002a87dc: and      w22, w8, #0xff
0x1002a87e0: eor      w8, w9, w10
0x1002a87e4: and      w8, w8, #0xff
0x1002a87e8: add      w8, w8, #0x677
0x1002a87ec: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a87f0: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a87f4: ldr      x8, [x9, w8, uxtw #3]
0x1002a87f8: mov      x0, x25
0x1002a87fc: mov      x17, #0xa135
0x1002a8800: blraa    x8, x17
0x1002a8804: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a8808: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a880c: cmp      w22, w20, uxtb
0x1002a8810: mov      w8, #-0xa7a1
0x1002a8814: csel     w25, w8, wzr, eq
0x1002a8818: adrp     x24, #0x100400000  ; page 0x100400000
0x1002a881c: ldr      w8, [x24, #0xaf8]
0x1002a8820: adrp     x26, #0x100400000  ; page 0x100400000
0x1002a8824: ldr      w9, [x26, #0xae0]
0x1002a8828: mov      x21, #0x365d
0x1002a882c: movk     x21, #0x5bfd, lsl #16
0x1002a8830: movk     x21, #0x8d9c, lsl #32
0x1002a8834: movk     x21, #0xc9a, lsl #48
0x1002a8838: eor      w8, w8, w21
0x1002a883c: eor      w8, w8, w9
0x1002a8840: mov      w27, #0x893d
0x1002a8844: movk     w27, #0xda48, lsl #16
0x1002a8848: mul      w8, w8, w27
0x1002a884c: add      x9, x28, w8, uxtb
0x1002a8850: ldrb     w9, [x9]
0x1002a8854: mov      w22, #0x17
0x1002a8858: eor      w9, w9, w22
0x1002a885c: adrp     x28, #0x1003a3000  ; page 0x1003a3000
0x1002a8860: add      x28, x28, #0xd80  ; 0x1003a3d80
0x1002a8864: ldrb     w9, [x28, w9, uxtw]
0x1002a8868: sub      w20, w19, #0x20a
0x1002a886c: eor      w8, w8, w9
0x1002a8870: and      w8, w8, #0xff
0x1002a8874: add      w8, w8, #0x723
0x1002a8878: ldr      x8, [x12, w8, uxtw #3]
0x1002a887c: ldr      w0, [sp, #0x3a8]
0x1002a8880: mov      x17, #0xb65e
0x1002a8884: blraa    x8, x17
0x1002a8888: ldr      w8, [x24, #0xaf8]
0x1002a888c: ldr      w9, [x26, #0xae0]
0x1002a8890: eor      w8, w8, w21
0x1002a8894: eor      w8, w8, w9
0x1002a8898: mul      w8, w8, w27
0x1002a889c: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a88a0: add      x9, x9, #0xc80  ; 0x1003a3c80
0x1002a88a4: add      x9, x9, w8, uxtb
0x1002a88a8: ldrb     w9, [x9]
0x1002a88ac: eor      w9, w9, w22
0x1002a88b0: ldrb     w9, [x28, w9, uxtw]
0x1002a88b4: eor      w8, w8, w9
0x1002a88b8: and      w8, w8, #0xff
0x1002a88bc: add      w8, w8, #0x705
0x1002a88c0: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a88c4: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a88c8: ldr      x8, [x9, w8, uxtw #3]
0x1002a88cc: ldr      x0, [sp, #0x3a0]
0x1002a88d0: mov      x17, #0xb02
0x1002a88d4: blraa    x8, x17
0x1002a88d8: adrp     x30, #0x1003e3000  ; page 0x1003e3000
0x1002a88dc: add      x30, x30, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a88e0: cmp      w25, #0
0x1002a88e4: cset     w8, eq
0x1002a88e8: mov      w9, #0x158
0x1002a88ec: eor      w9, w20, w9
0x1002a88f0: mul      w8, w8, w9
0x1002a88f4: eor      w8, w8, w19
0x1002a88f8: ldr      x8, [x30, w8, sxtw #3]
0x1002a88fc: adrp     x21, #0x1003a3000  ; page 0x1003a3000
0x1002a8900: add      x21, x21, #0xb80  ; 0x1003a3b80
0x1002a8904: mov      x17, #0x6c7f
0x1002a8908: braa     x8, x17
0x1002a890c: mov      w8, #0x57e
0x1002a8910: eor      w8, w20, w8
0x1002a8914: mov      w9, #0x3e4
0x1002a8918: movk     w9, #0xc596, lsl #16
0x1002a891c: mov      w10, #0x11f
0x1002a8920: eor      w19, w8, w10
0x1002a8924: mov      x10, #0xddc0
0x1002a8928: movk     x10, #0xe073, lsl #16
0x1002a892c: movk     x10, #0xd64e, lsl #32
0x1002a8930: movk     x10, #0xfef5, lsl #48
0x1002a8934: ldr      x11, [sp, #0x3d0]
0x1002a8938: add      x10, x11, x10
0x1002a893c: add      x10, x10, x19
0x1002a8940: cmp      x10, x9
0x1002a8944: cset     w11, ne
0x1002a8948: mov      w12, #0x16
0x1002a894c: mul      w11, w11, w12
0x1002a8950: eor      w11, w11, w8
0x1002a8954: ldr      x14, [x30, w11, sxtw #3]
0x1002a8958: mov      x11, #0xba6
0x1002a895c: movk     x11, #0x3255, lsl #16
0x1002a8960: movk     x11, #0xb688, lsl #32
0x1002a8964: movk     x11, #0x281d, lsl #48
0x1002a8968: mov      x12, #0x5cd5
0x1002a896c: movk     x12, #0xe7f8, lsl #16
0x1002a8970: movk     x12, #0x813a, lsl #32
0x1002a8974: movk     x12, #0x48d8, lsl #48
0x1002a8978: mov      x13, #0x5171
0x1002a897c: movk     x13, #0x5d5c, lsl #16
0x1002a8980: movk     x13, #0x284, lsl #32
0x1002a8984: movk     x13, #0x6198, lsl #48
0x1002a8988: ldr      x0, [sp, #0x3e0]
0x1002a898c: mov      x17, #0x596a
0x1002a8990: braa     x14, x17
0x1002a8994: cmp      x10, x9
0x1002a8998: mov      x14, #0xf45a
0x1002a899c: movk     x14, #0xcdaa, lsl #16
0x1002a89a0: movk     x14, #0x4977, lsl #32
0x1002a89a4: movk     x14, #0xd7e2, lsl #48
0x1002a89a8: add      x14, x11, x14
0x1002a89ac: ldrb     w14, [x23, x14]
0x1002a89b0: cset     w15, lo
0x1002a89b4: mov      x16, #0xa32b
0x1002a89b8: movk     x16, #0x1807, lsl #16
0x1002a89bc: movk     x16, #0x7ec5, lsl #32
0x1002a89c0: movk     x16, #0xb727, lsl #48
0x1002a89c4: add      x16, x12, x16
0x1002a89c8: strb     w14, [x0, x16]
0x1002a89cc: add      x12, x12, #1
0x1002a89d0: add      x11, x11, #1
0x1002a89d4: mov      x14, #0xb274
0x1002a89d8: movk     x14, #0x6839, lsl #16
0x1002a89dc: movk     x14, #0xfd7c, lsl #32
0x1002a89e0: movk     x14, #0x9e67, lsl #48
0x1002a89e4: add      x14, x13, x14
0x1002a89e8: add      x13, x13, #1
0x1002a89ec: cmp      x14, x9
0x1002a89f0: cset     w16, lo
0x1002a89f4: eor      w16, w15, w16
0x1002a89f8: cmp      x14, x10
0x1002a89fc: cset     w14, lo
0x1002a8a00: cmp      w16, #0
0x1002a8a04: csel     w14, w15, w14, ne
0x1002a8a08: mov      w15, #0x61a
0x1002a8a0c: eor      w15, w8, w15
0x1002a8a10: mul      w14, w14, w15
0x1002a8a14: eor      w14, w14, w8
0x1002a8a18: ldr      x14, [x30, w14, sxtw #3]
0x1002a8a1c: mov      x17, #0x596a
0x1002a8a20: braa     x14, x17
0x1002a8a24: mov      w8, #0x730
0x1002a8a28: eor      w8, w19, w8
0x1002a8a2c: mov      w9, #0x711
0x1002a8a30: eor      w9, w19, w9
0x1002a8a34: mov      w10, #0x1d5
0x1002a8a38: mul      w20, w9, w10
0x1002a8a3c: mov      w9, #0x25
0x1002a8a40: mul      w22, w8, w9
0x1002a8a44: ldr      x8, [sp, #0x3b8]
0x1002a8a48: str      x8, [sp, #0x4a0]
0x1002a8a4c: add      x8, sp, #0x660
0x1002a8a50: add      x8, x8, #0x28
0x1002a8a54: str      x8, [sp, #0x390]
0x1002a8a58: mov      x8, #0x26c2
0x1002a8a5c: movk     x8, #0xde6c, lsl #16
0x1002a8a60: movk     x8, #0x8165, lsl #32
0x1002a8a64: movk     x8, #0x6969, lsl #48
0x1002a8a68: add      x8, x8, #0xa0
0x1002a8a6c: str      x8, [sp, #0x500]
0x1002a8a70: adrp     x8, #0x100400000  ; page 0x100400000
0x1002a8a74: ldr      x9, [x8, #0xab0]  ; -> 0x10037ea14
0x1002a8a78: ldrb     w10, [x9]
0x1002a8a7c: sub      w10, w10, #0x68
0x1002a8a80: strb     w10, [sp, #0x649]
0x1002a8a84: ldrb     w10, [x9, #1]
0x1002a8a88: sub      w10, w10, #0x68
0x1002a8a8c: strb     w10, [sp, #0x64a]
0x1002a8a90: ldrb     w10, [x9, #2]
0x1002a8a94: sub      w10, w10, #0x68
0x1002a8a98: strb     w10, [sp, #0x64b]
0x1002a8a9c: ldrb     w10, [x9, #3]
0x1002a8aa0: sub      w10, w10, #0x68
0x1002a8aa4: strb     w10, [sp, #0x64c]
0x1002a8aa8: ldrb     w10, [x9, #4]
0x1002a8aac: mov      w11, #0x32
0x1002a8ab0: eor      w11, w20, w11
0x1002a8ab4: add      w10, w10, w11
0x1002a8ab8: strb     w10, [sp, #0x64d]
0x1002a8abc: ldrb     w10, [x9, #5]
0x1002a8ac0: sub      w10, w10, #0x68
0x1002a8ac4: strb     w10, [sp, #0x64e]
0x1002a8ac8: ldrb     w10, [x9, #6]
0x1002a8acc: sub      w10, w10, #0x68
0x1002a8ad0: strb     w10, [sp, #0x64f]
0x1002a8ad4: ldrb     w10, [x9, #7]
0x1002a8ad8: mov      w11, #0x97
0x1002a8adc: eor      w11, w22, w11
0x1002a8ae0: add      w10, w10, w11
0x1002a8ae4: strb     w10, [sp, #0x650]
0x1002a8ae8: ldrb     w10, [x9, #8]
0x1002a8aec: sub      w10, w10, #0x68
0x1002a8af0: strb     w10, [sp, #0x651]
0x1002a8af4: ldrb     w10, [x9, #9]
0x1002a8af8: sub      w10, w10, #0x68
0x1002a8afc: strb     w10, [sp, #0x652]
0x1002a8b00: ldrb     w10, [x9, #0xa]
0x1002a8b04: sub      w10, w10, #0x68
0x1002a8b08: strb     w10, [sp, #0x653]
0x1002a8b0c: ldrb     w10, [x9, #0xb]
0x1002a8b10: sub      w10, w10, #0x68
0x1002a8b14: strb     w10, [sp, #0x654]
0x1002a8b18: ldrb     w10, [x9, #0xc]
0x1002a8b1c: sub      w10, w10, #0x68
0x1002a8b20: strb     w10, [sp, #0x655]
0x1002a8b24: ldrb     w10, [x9, #0xd]
0x1002a8b28: sub      w10, w10, #0x68
0x1002a8b2c: strb     w10, [sp, #0x656]
0x1002a8b30: ldrb     w10, [x9, #0xe]
0x1002a8b34: sub      w10, w10, #0x68
0x1002a8b38: strb     w10, [sp, #0x657]
0x1002a8b3c: ldrb     w10, [x9, #0xf]
0x1002a8b40: sub      w10, w10, #0x68
0x1002a8b44: strb     w10, [sp, #0x658]
0x1002a8b48: ldrb     w10, [x9, #0x10]
0x1002a8b4c: sub      w10, w10, #0x68
0x1002a8b50: strb     w10, [sp, #0x659]
0x1002a8b54: ldrb     w10, [x9, #0x11]
0x1002a8b58: sub      w10, w10, #0x68
0x1002a8b5c: strb     w10, [sp, #0x65a]
0x1002a8b60: ldrb     w10, [x9, #0x12]
0x1002a8b64: sub      w10, w10, #0x68
0x1002a8b68: strb     w10, [sp, #0x65b]
0x1002a8b6c: ldrb     w9, [x9, #0x13]
0x1002a8b70: sub      w9, w9, #0x68
0x1002a8b74: strb     w9, [sp, #0x65c]
0x1002a8b78: ldr      x8, [x8, #0xab0]  ; -> 0x10037ea14
0x1002a8b7c: ldrb     w9, [x8, #0x14]
0x1002a8b80: sub      w9, w9, #0x68
0x1002a8b84: strb     w9, [sp, #0x65d]
0x1002a8b88: ldrb     w9, [x8, #0x15]  ; -> ___Block_byref_object_dispose_+0x367
0x1002a8b8c: sub      w9, w9, #0x68
0x1002a8b90: strb     w9, [sp, #0x65e]
0x1002a8b94: ldrb     w8, [x8, #0x16]  ; -> __mh_execute_header+0x68
0x1002a8b98: sub      w8, w8, #0x68
0x1002a8b9c: adrp     x26, #0x100400000  ; page 0x100400000
0x1002a8ba0: ldr      w9, [x26, #0xaf8]
0x1002a8ba4: adrp     x28, #0x100400000  ; page 0x100400000
0x1002a8ba8: ldr      w10, [x28, #0xae0]
0x1002a8bac: sub      w9, w10, w9
0x1002a8bb0: mov      x21, #0x365d
0x1002a8bb4: movk     x21, #0x5bfd, lsl #16
0x1002a8bb8: movk     x21, #0x8d9c, lsl #32
0x1002a8bbc: movk     x21, #0xc9a, lsl #48
0x1002a8bc0: eor      w9, w9, w21
0x1002a8bc4: mul      w9, w9, w27
0x1002a8bc8: adrp     x25, #0x1003a3000  ; page 0x1003a3000
0x1002a8bcc: add      x25, x25, #0x680  ; 0x1003a3680
0x1002a8bd0: add      x10, x25, w9, uxtb
0x1002a8bd4: ldrb     w10, [x10]
0x1002a8bd8: mov      w23, #0x17
0x1002a8bdc: eor      w10, w10, w23
0x1002a8be0: adrp     x24, #0x1003a3000  ; page 0x1003a3000
0x1002a8be4: add      x24, x24, #0x780  ; 0x1003a3780
0x1002a8be8: ldrb     w10, [x24, w10, uxtw]
0x1002a8bec: strb     w8, [sp, #0x65f]
0x1002a8bf0: eor      w8, w9, w10
0x1002a8bf4: and      w8, w8, #0xff
0x1002a8bf8: add      w8, w8, #0x766
0x1002a8bfc: ldr      x8, [x30, w8, uxtw #3]
0x1002a8c00: mov      x17, #0x223f
0x1002a8c04: blraa    x8, x17
0x1002a8c08: mov      x2, x0
0x1002a8c0c: ldr      w8, [x26, #0xaf8]
0x1002a8c10: ldr      w9, [x28, #0xae0]
0x1002a8c14: add      w8, w9, w8
0x1002a8c18: eor      w8, w8, w21
0x1002a8c1c: mul      w8, w8, w27
0x1002a8c20: add      x9, x25, w8, uxtb
0x1002a8c24: ldrb     w9, [x9]
0x1002a8c28: eor      w9, w9, w23
0x1002a8c2c: ldrb     w9, [x24, w9, uxtw]
0x1002a8c30: eor      w8, w8, w9
0x1002a8c34: and      w8, w8, #0xff
0x1002a8c38: add      w8, w8, #0x752
0x1002a8c3c: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a8c40: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a8c44: ldr      x8, [x9, w8, uxtw #3]
0x1002a8c48: add      x1, sp, #0x649
0x1002a8c4c: mov      x0, #0
0x1002a8c50: mov      x17, #0x8c0c
0x1002a8c54: blraa    x8, x17
0x1002a8c58: adrp     x11, #0x1003e3000  ; page 0x1003e3000
0x1002a8c5c: add      x11, x11, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a8c60: cmp      x0, #0
0x1002a8c64: cset     w8, ne
0x1002a8c68: mov      w9, #0x26
0x1002a8c6c: mul      w8, w8, w9
0x1002a8c70: eor      w8, w8, w19
0x1002a8c74: ldr      x8, [x11, w8, sxtw #3]
0x1002a8c78: adrp     x24, #0x1003a3000  ; page 0x1003a3000
0x1002a8c7c: add      x24, x24, #0xa80  ; 0x1003a3a80
0x1002a8c80: mov      x17, #0x8ee
0x1002a8c84: braa     x8, x17
0x1002a8c88: mov      w8, #0x1e5
0x1002a8c8c: eor      w8, w20, w8
0x1002a8c90: add      w19, w8, w8, lsl #1
0x1002a8c94: mov      w8, #0x90eb
0x1002a8c98: movk     w8, #0x386c, lsl #16
0x1002a8c9c: ldr      w9, [x26, #0xaf8]
0x1002a8ca0: ldr      w10, [x28, #0xae0]
0x1002a8ca4: add      w9, w10, w9
0x1002a8ca8: eor      w9, w9, w21
0x1002a8cac: mul      w9, w9, w27
0x1002a8cb0: adrp     x25, #0x1003a3000  ; page 0x1003a3000
0x1002a8cb4: add      x25, x25, #0xc80  ; 0x1003a3c80
0x1002a8cb8: add      x10, x25, w9, uxtb
0x1002a8cbc: ldrb     w10, [x10]
0x1002a8cc0: eor      w10, w10, w23
0x1002a8cc4: adrp     x23, #0x1003a3000  ; page 0x1003a3000
0x1002a8cc8: add      x23, x23, #0xd80  ; 0x1003a3d80
0x1002a8ccc: ldrb     w10, [x23, w10, uxtw]
0x1002a8cd0: add      w22, w19, w8
0x1002a8cd4: eor      w8, w9, w10
0x1002a8cd8: mov      w9, #0x700
0x1002a8cdc: bfxil    w9, w8, #0, #8
0x1002a8ce0: ldr      x8, [x11, w9, uxtw #3]
0x1002a8ce4: str      x0, [sp, #0x388]
0x1002a8ce8: mov      x1, #0
0x1002a8cec: mov      x17, #0x3768
0x1002a8cf0: blraa    x8, x17
0x1002a8cf4: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a8cf8: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a8cfc: cmp      x0, #0
0x1002a8d00: cset     w8, eq
0x1002a8d04: eon      w8, w22, w8
0x1002a8d08: ubfiz    w8, w8, #2, #1
0x1002a8d0c: orr      w8, w8, w20
0x1002a8d10: ldr      x8, [x12, w8, sxtw #3]
0x1002a8d14: mov      x17, #0xa196
0x1002a8d18: braa     x8, x17
0x1002a8d1c: mov      w8, #0x6caf
0x1002a8d20: movk     w8, #0xc793, lsl #16
0x1002a8d24: and      w22, w22, w8
0x1002a8d28: add      w19, w22, #0xf5
0x1002a8d2c: sub      w20, w22, #0x13f
0x1002a8d30: ldr      x8, [sp, #0x500]
0x1002a8d34: add      x9, sp, #0x660
0x1002a8d38: mov      x10, #0xd94e
0x1002a8d3c: movk     x10, #0x2193, lsl #16
0x1002a8d40: movk     x10, #0x7e9a, lsl #32
0x1002a8d44: movk     x10, #0x9696, lsl #48
0x1002a8d48: add      x9, x9, x10
0x1002a8d4c: add      x9, x8, x9
0x1002a8d50: add      x8, x8, #0x40  ; 0x10037ea54
0x1002a8d54: str      x8, [sp, #0x500]
0x1002a8d58: str      x9, [sp, #0x3a0]
0x1002a8d5c: lsl      x8, x9, #4
0x1002a8d60: and      x8, x8, #0x20
0x1002a8d64: mov      x9, #0xdcbc
0x1002a8d68: movk     x9, #0xf5ff, lsl #16
0x1002a8d6c: movk     x9, #0x4f36, lsl #32
0x1002a8d70: movk     x9, #0xef7f, lsl #48
0x1002a8d74: eor      x9, x8, x9
0x1002a8d78: eor      x9, x20, x9
0x1002a8d7c: add      x8, x9, x8, lsl #1
0x1002a8d80: mov      x9, #0xfecc
0x1002a8d84: movk     x9, #0xbed5, lsl #16
0x1002a8d88: movk     x9, #0xbfd9, lsl #32
0x1002a8d8c: movk     x9, #0x18f5, lsl #48
0x1002a8d90: add      x8, x8, x9
0x1002a8d94: str      x8, [sp, #0x3a8]
0x1002a8d98: str      x8, [sp, #0x4f0]
0x1002a8d9c: str      xzr, [sp, #0x508]
0x1002a8da0: ldr      w8, [x26, #0xaf8]
0x1002a8da4: ldr      w9, [x28, #0xae0]
0x1002a8da8: sub      w8, w9, w8
0x1002a8dac: eor      w8, w8, w21
0x1002a8db0: mul      w8, w8, w27
0x1002a8db4: add      x9, x25, w8, uxtb
0x1002a8db8: ldrb     w9, [x9]
0x1002a8dbc: mov      w10, #0x17
0x1002a8dc0: eor      w9, w9, w10
0x1002a8dc4: ldrb     w9, [x23, w9, uxtw]
0x1002a8dc8: str      xzr, [sp, #0x470]
0x1002a8dcc: eor      w8, w8, w9
0x1002a8dd0: and      w8, w8, #0xff
0x1002a8dd4: add      w8, w8, #0x713
0x1002a8dd8: ldr      x8, [x12, w8, uxtw #3]
0x1002a8ddc: str      x0, [sp, #0x380]
0x1002a8de0: mov      x17, #0x8c0c
0x1002a8de4: blraa    x8, x17
0x1002a8de8: mov      x8, #0x3a82
0x1002a8dec: movk     x8, #0x8fdf, lsl #16
0x1002a8df0: movk     x8, #0x7f8f, lsl #32
0x1002a8df4: movk     x8, #0x4d3d, lsl #48
0x1002a8df8: add      x8, x19, x8
0x1002a8dfc: eor      x24, x0, x8
0x1002a8e00: ldr      w8, [x26, #0xaf8]
0x1002a8e04: ldr      w9, [x28, #0xae0]
0x1002a8e08: eor      w8, w8, w21
0x1002a8e0c: eor      w8, w8, w9
0x1002a8e10: mul      w8, w8, w27
0x1002a8e14: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a8e18: add      x9, x9, #0xe80  ; 0x1003a3e80
0x1002a8e1c: add      x9, x9, w8, uxtb
0x1002a8e20: ldrb     w9, [x9]
0x1002a8e24: mov      w10, #0x26
0x1002a8e28: eor      w9, w9, w10
0x1002a8e2c: mov      x10, #0x7ffe
0x1002a8e30: movk     x10, #0x1fbe, lsl #16
0x1002a8e34: movk     x10, #0xff1f, lsl #32
0x1002a8e38: movk     x10, #0x9a7a, lsl #48
0x1002a8e3c: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a8e40: add      x11, x11, #0xf80  ; 0x1003a3f80
0x1002a8e44: ldrb     w9, [x11, w9, uxtw]
0x1002a8e48: and      x25, x10, x0, lsl #1
0x1002a8e4c: eor      w8, w8, w9
0x1002a8e50: and      w8, w8, #0xff
0x1002a8e54: add      w8, w8, #0x78f
0x1002a8e58: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a8e5c: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a8e60: ldr      x8, [x9, w8, uxtw #3]
0x1002a8e64: mov      x17, #0xb65e
0x1002a8e68: blraa    x8, x17
0x1002a8e6c: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a8e70: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a8e74: add      x8, x24, x25
0x1002a8e78: sub      x8, x8, x0
0x1002a8e7c: mov      x9, #0x3fff
0x1002a8e80: movk     x9, #0x8fdf, lsl #16
0x1002a8e84: movk     x9, #0x7f8f, lsl #32
0x1002a8e88: movk     x9, #0x4d3d, lsl #48
0x1002a8e8c: cmp      x8, x9
0x1002a8e90: cset     w8, eq
0x1002a8e94: mov      w9, #0x29
0x1002a8e98: mul      w8, w8, w9
0x1002a8e9c: eor      w8, w8, w22
0x1002a8ea0: ldr      x8, [x12, w8, sxtw #3]
0x1002a8ea4: mov      x17, #0x119f
0x1002a8ea8: braa     x8, x17
0x1002a8eac: add      w25, w19, #0xcc
0x1002a8eb0: ldr      w8, [x26, #0xaf8]
0x1002a8eb4: ldr      w9, [x28, #0xae0]
0x1002a8eb8: sub      w8, w9, w8
0x1002a8ebc: eor      w8, w8, w21
0x1002a8ec0: mul      w8, w8, w27
0x1002a8ec4: adrp     x20, #0x1003a3000  ; page 0x1003a3000
0x1002a8ec8: add      x20, x20, #0x880  ; 0x1003a3880
0x1002a8ecc: add      x9, x20, w8, uxtb
0x1002a8ed0: ldrb     w9, [x9]
0x1002a8ed4: mov      w24, #0x52
0x1002a8ed8: eor      w9, w9, w24
0x1002a8edc: adrp     x23, #0x1003a3000  ; page 0x1003a3000
0x1002a8ee0: add      x23, x23, #0x980  ; 0x1003a3980
0x1002a8ee4: ldrb     w9, [x23, w9, uxtw]
0x1002a8ee8: sub      w22, w19, #0x1d3
0x1002a8eec: eor      w8, w8, w9
0x1002a8ef0: and      w8, w8, #0xff
0x1002a8ef4: add      w8, w8, #0x782
0x1002a8ef8: ldr      x8, [x12, w8, uxtw #3]
0x1002a8efc: ldr      x0, [sp, #0x380]
0x1002a8f00: mov      x17, #0x223f
0x1002a8f04: blraa    x8, x17
0x1002a8f08: mov      x8, #0xeefe
0x1002a8f0c: movk     x8, #0xefaf, lsl #16
0x1002a8f10: movk     x8, #0x3dbd, lsl #32
0x1002a8f14: movk     x8, #0x75de, lsl #48
0x1002a8f18: eor      x8, x0, x8
0x1002a8f1c: mov      x9, #0xde56
0x1002a8f20: movk     x9, #0xdf5f, lsl #16
0x1002a8f24: movk     x9, #0x7b7b, lsl #32
0x1002a8f28: movk     x9, #0xebbc, lsl #48
0x1002a8f2c: str      x22, [sp, #0x3d0]
0x1002a8f30: eor      x9, x22, x9
0x1002a8f34: and      x9, x9, x0, lsl #1
0x1002a8f38: add      x10, x9, x8
0x1002a8f3c: mov      x8, #0x2206
0x1002a8f40: movk     x8, #0x20a0, lsl #16
0x1002a8f44: movk     x8, #0x8484, lsl #32
0x1002a8f48: movk     x8, #0x1443, lsl #48
0x1002a8f4c: add      x8, x8, x10, lsl #1
0x1002a8f50: mov      x9, #0x1765
0x1002a8f54: movk     x9, #0x9d82, lsl #16
0x1002a8f58: movk     x9, #0xe8a0, lsl #32
0x1002a8f5c: movk     x9, #0xa66a, lsl #48
0x1002a8f60: mov      x22, x25
0x1002a8f64: eor      x9, x25, x9
0x1002a8f68: and      x8, x8, x9
0x1002a8f6c: str      x10, [sp, #0x3a8]
0x1002a8f70: sub      x8, x10, x8
0x1002a8f74: mov      x9, #0x1999
0x1002a8f78: movk     x9, #0x5f11, lsl #16
0x1002a8f7c: movk     x9, #0x3692, lsl #32
0x1002a8f80: movk     x9, #0x5d57, lsl #48
0x1002a8f84: add      x25, x8, x9
0x1002a8f88: ldr      w8, [x26, #0xaf8]
0x1002a8f8c: ldr      w9, [x28, #0xae0]
0x1002a8f90: add      w8, w9, w8
0x1002a8f94: eor      w8, w8, w21
0x1002a8f98: mul      w8, w8, w27
0x1002a8f9c: add      x9, x20, w8, uxtb
0x1002a8fa0: ldrb     w9, [x9]
0x1002a8fa4: eor      w9, w9, w24
0x1002a8fa8: ldrb     w9, [x23, w9, uxtw]
0x1002a8fac: mov      w27, #0x893d
0x1002a8fb0: movk     w27, #0xda48, lsl #16
0x1002a8fb4: mov      x10, #0x896
0x1002a8fb8: movk     x10, #0x4ec1, lsl #16
0x1002a8fbc: movk     x10, #0x7450, lsl #32
0x1002a8fc0: movk     x10, #0xd335, lsl #48
0x1002a8fc4: eor      w8, w8, w9
0x1002a8fc8: and      w8, w8, #0xff
0x1002a8fcc: add      w8, w8, #0x6a2
0x1002a8fd0: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a8fd4: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a8fd8: ldr      x8, [x9, w8, uxtw #3]
0x1002a8fdc: eor      x0, x25, x10
0x1002a8fe0: mov      x1, #0x4924
0x1002a8fe4: movk     x1, #0x7777, lsl #16
0x1002a8fe8: movk     x1, #0x40, lsl #32
0x1002a8fec: movk     x1, #0x100, lsl #48
0x1002a8ff0: mov      x17, #0xf5d9
0x1002a8ff4: blraa    x8, x17
0x1002a8ff8: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a8ffc: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a9000: str      x0, [sp, #0x490]
0x1002a9004: cmp      x0, #0
0x1002a9008: cset     w8, ne
0x1002a900c: lsl      w9, w8, #8
0x1002a9010: sub      w8, w9, w8, lsl #2
0x1002a9014: eor      w8, w8, w19
0x1002a9018: ldr      x8, [x12, w8, sxtw #3]
0x1002a901c: mov      w23, #-0xafc9
0x1002a9020: mov      x17, #0xabfa
0x1002a9024: braa     x8, x17
0x1002a9028: mov      x24, x22
0x1002a902c: sub      w19, w24, #0x549
0x1002a9030: mov      w8, #0x117
0x1002a9034: eor      w22, w19, w8
0x1002a9038: mov      w8, #0x421
0x1002a903c: ldr      w9, [x26, #0xaf8]
0x1002a9040: ldr      w10, [x28, #0xae0]
0x1002a9044: add      w9, w10, w9
0x1002a9048: eor      w9, w9, w21
0x1002a904c: mul      w9, w9, w27
0x1002a9050: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a9054: add      x10, x10, #0xe80  ; 0x1003a3e80
0x1002a9058: add      x10, x10, w9, uxtb
0x1002a905c: ldrb     w10, [x10]
0x1002a9060: mov      w11, #0x26
0x1002a9064: eor      w10, w10, w11
0x1002a9068: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a906c: add      x11, x11, #0xf80  ; 0x1003a3f80
0x1002a9070: ldrb     w10, [x11, w10, uxtw]
0x1002a9074: orr      w23, w19, w8
0x1002a9078: eor      w8, w9, w10
0x1002a907c: and      w8, w8, #0xff
0x1002a9080: add      w8, w8, #0x7a7
0x1002a9084: ldr      x8, [x12, w8, uxtw #3]
0x1002a9088: mov      x20, x0
0x1002a908c: mov      x17, #0x223f
0x1002a9090: blraa    x8, x17
0x1002a9094: mov      x3, x0
0x1002a9098: ldr      w8, [x26, #0xaf8]
0x1002a909c: ldr      w9, [x28, #0xae0]
0x1002a90a0: add      w8, w9, w8
0x1002a90a4: eor      w8, w8, w21
0x1002a90a8: mov      w21, #0x893d
0x1002a90ac: movk     w21, #0xda48, lsl #16
0x1002a90b0: mul      w8, w8, w27
0x1002a90b4: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a90b8: add      x9, x9, #0xc80  ; 0x1003a3c80
0x1002a90bc: add      x9, x9, w8, uxtb
0x1002a90c0: ldrb     w9, [x9]
0x1002a90c4: mov      w10, #0x17
0x1002a90c8: eor      w9, w9, w10
0x1002a90cc: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a90d0: add      x10, x10, #0xd80  ; 0x1003a3d80
0x1002a90d4: ldrb     w9, [x10, w9, uxtw]
0x1002a90d8: eor      w8, w8, w9
0x1002a90dc: and      w8, w8, #0xff
0x1002a90e0: add      w8, w8, #0x737
0x1002a90e4: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a90e8: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a90ec: ldr      x8, [x9, w8, uxtw #3]
0x1002a90f0: mov      x9, #0x896
0x1002a90f4: movk     x9, #0x4ec1, lsl #16
0x1002a90f8: movk     x9, #0x7450, lsl #32
0x1002a90fc: movk     x9, #0xd335, lsl #48
0x1002a9100: eor      x2, x25, x9
0x1002a9104: ldr      x0, [sp, #0x380]
0x1002a9108: str      x20, [sp, #0x370]
0x1002a910c: mov      x1, x20
0x1002a9110: mov      x17, #0xf7ed
0x1002a9114: blraa    x8, x17
0x1002a9118: adrp     x27, #0x1003e3000  ; page 0x1003e3000
0x1002a911c: add      x27, x27, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a9120: mov      w8, #0x45
0x1002a9124: eor      w8, w23, w8
0x1002a9128: eor      w8, w8, w0
0x1002a912c: mov      w9, #0xc8
0x1002a9130: and      w9, w9, w0, lsl #1
0x1002a9134: add      w8, w9, w8
0x1002a9138: and      w8, w8, #0xff
0x1002a913c: mov      w9, #0x64
0x1002a9140: eor      w9, w19, w9
0x1002a9144: cmp      w8, w9, uxtb
0x1002a9148: cset     w8, eq
0x1002a914c: mov      w9, #0x23
0x1002a9150: mul      w8, w8, w9
0x1002a9154: eor      w8, w8, w24
0x1002a9158: ldr      x8, [x27, w8, sxtw #3]
0x1002a915c: mov      w10, #-0xafca
0x1002a9160: mov      x17, #0x85d0
0x1002a9164: braa     x8, x17
0x1002a9168: mov      w8, #0x155e
0x1002a916c: movk     w8, #0xc575, lsl #16
0x1002a9170: add      w8, w23, w8
0x1002a9174: mov      w9, #0xe597
0x1002a9178: movk     w9, #0x3a8a, lsl #16
0x1002a917c: and      w22, w8, w9
0x1002a9180: sub      w20, w23, #0x19a
0x1002a9184: mov      w8, #0x760d
0x1002a9188: movk     w8, #0xb1be, lsl #16
0x1002a918c: eor      w8, w25, w8
0x1002a9190: mov      w9, #0x386
0x1002a9194: eor      w9, w20, w9
0x1002a9198: lsl      w9, w25, w9
0x1002a919c: mov      w10, #0xed7f
0x1002a91a0: movk     w10, #0xfefe, lsl #16
0x1002a91a4: add      w10, w10, #0xfb7
0x1002a91a8: and      w9, w9, w10
0x1002a91ac: mov      w10, #0x110d
0x1002a91b0: movk     w10, #0x9c82, lsl #16
0x1002a91b4: add      w10, w22, w10
0x1002a91b8: eor      w9, w9, w10
0x1002a91bc: add      w8, w9, w8
0x1002a91c0: mov      w9, #0x9400
0x1002a91c4: movk     w9, #0x2ac3, lsl #16
0x1002a91c8: add      w9, w8, w9
0x1002a91cc: str      w9, [sp, #0x51c]
0x1002a91d0: add      w8, w8, #0x808, lsl #12
0x1002a91d4: adrp     x9, #0x100400000  ; page 0x100400000
0x1002a91d8: ldr      w9, [x9, #0xaf8]
0x1002a91dc: adrp     x10, #0x100400000  ; page 0x100400000
0x1002a91e0: ldr      w10, [x10, #0xae0]
0x1002a91e4: sub      w9, w10, w9
0x1002a91e8: mov      x10, #0x365d
0x1002a91ec: movk     x10, #0x5bfd, lsl #16
0x1002a91f0: movk     x10, #0x8d9c, lsl #32
0x1002a91f4: movk     x10, #0xc9a, lsl #48
0x1002a91f8: eor      w9, w9, w10
0x1002a91fc: mul      w9, w9, w21
0x1002a9200: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a9204: add      x10, x10, #0x680  ; 0x1003a3680
0x1002a9208: add      x10, x10, w9, uxtb
0x1002a920c: ldrb     w10, [x10]
0x1002a9210: mov      w11, #0xb0
0x1002a9214: eor      w10, w10, w11
0x1002a9218: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a921c: add      x11, x11, #0x780  ; 0x1003a3780
0x1002a9220: ldrb     w10, [x11, w10, uxtw]
0x1002a9224: add      w0, w8, #0x165
0x1002a9228: eor      w8, w9, w10
0x1002a922c: and      w8, w8, #0xff
0x1002a9230: add      w8, w8, #0x695
0x1002a9234: ldr      x8, [x27, w8, uxtw #3]
0x1002a9238: mov      x1, #0x4924
0x1002a923c: movk     x1, #0x7777, lsl #16
0x1002a9240: movk     x1, #0x40, lsl #32
0x1002a9244: movk     x1, #0x100, lsl #48
0x1002a9248: mov      x17, #0xf5d9
0x1002a924c: blraa    x8, x17
0x1002a9250: str      x0, [sp, #0x508]
0x1002a9254: cmp      x0, #0
0x1002a9258: cset     w8, ne
0x1002a925c: lsl      w9, w8, #1
0x1002a9260: orr      w8, w9, w8, lsl #4
0x1002a9264: eor      w8, w8, w23
0x1002a9268: ldr      x8, [x27, w8, sxtw #3]
0x1002a926c: mov      w10, #-0xafc9
0x1002a9270: mov      x17, #0xc123
0x1002a9274: braa     x8, x17
0x1002a9278: mov      x8, #0x69f4
0x1002a927c: movk     x8, #0x870a, lsl #16
0x1002a9280: movk     x8, #0xbdf, lsl #32
0x1002a9284: movk     x8, #0x6e0c, lsl #48
0x1002a9288: mov      x10, #0x5c35
0x1002a928c: movk     x10, #0x8b51, lsl #16
0x1002a9290: movk     x10, #0xfce, lsl #32
0x1002a9294: movk     x10, #0x3470, lsl #48
0x1002a9298: mov      w11, #0xb3d2
0x1002a929c: movk     w11, #0x84b0, lsl #16
0x1002a92a0: mov      w9, #0x6ef4
0x1002a92a4: movk     w9, #0x8025, lsl #16
0x1002a92a8: sub      w12, w20, #0x266
0x1002a92ac: orr      w16, w12, #0x400
0x1002a92b0: mov      x12, #0xc4d4
0x1002a92b4: movk     x12, #0x9500, lsl #16
0x1002a92b8: movk     x12, #0xc242, lsl #32
0x1002a92bc: movk     x12, #0x8a21, lsl #48
0x1002a92c0: ldr      x13, [sp, #0x3a8]
0x1002a92c4: add      x12, x13, x12
0x1002a92c8: add      x13, x16, x11
0x1002a92cc: sub      x13, x13, #0x521
0x1002a92d0: cmp      x12, x13
0x1002a92d4: cset     w14, ne
0x1002a92d8: mov      w13, #0x1d
0x1002a92dc: mul      w14, w14, w13
0x1002a92e0: eor      w14, w14, w20
0x1002a92e4: ldr      x2, [x27, w14, sxtw #3]
0x1002a92e8: mov      x14, #0x8af9
0x1002a92ec: movk     x14, #0x5bfc, lsl #16
0x1002a92f0: movk     x14, #0x281e, lsl #32
0x1002a92f4: movk     x14, #0x584a, lsl #48
0x1002a92f8: mov      x15, #0x3509
0x1002a92fc: movk     x15, #0x6c89, lsl #16
0x1002a9300: movk     x15, #0x52bf, lsl #32
0x1002a9304: movk     x15, #0x2a88, lsl #48
0x1002a9308: mov      x1, #0x4269
0x1002a930c: movk     x1, #0x5ae7, lsl #16
0x1002a9310: movk     x1, #0x727, lsl #32
0x1002a9314: movk     x1, #0x7978, lsl #48
0x1002a9318: ldr      x19, [sp, #0x370]
0x1002a931c: mov      x17, #0xb6bf
0x1002a9320: braa     x2, x17
0x1002a9324: cmp      x12, x11
0x1002a9328: cset     w17, lo
0x1002a932c: mov      w4, #0x51e0
0x1002a9330: movk     w4, #0x4c90, lsl #16
0x1002a9334: mov      x16, #0x7507
0x1002a9338: movk     x16, #0xa403, lsl #16
0x1002a933c: movk     x16, #0xd7e1, lsl #32
0x1002a9340: movk     x16, #0xa7b5, lsl #48
0x1002a9344: add      x16, x14, x16
0x1002a9348: ldrb     w3, [x19, x16]  ; -> ___der_key_remote_session_signing_key_certificate+0x0
0x1002a934c: mov      x16, #0xcaf7
0x1002a9350: movk     x16, #0x9376, lsl #16
0x1002a9354: movk     x16, #0xad40, lsl #32
0x1002a9358: movk     x16, #0xd577, lsl #48
0x1002a935c: add      x16, x15, x16
0x1002a9360: add      x2, x0, x16
0x1002a9364: mov      w16, #0xafb9
0x1002a9368: movk     w16, #0xb36f, lsl #16
0x1002a936c: and      x5, x2, #0xfffffffffffffff8
0x1002a9370: adrp     x6, #0x100400000  ; page 0x100400000
0x1002a9374: ldr      w6, [x6, #0xed0]  ; -> __mh_execute_header+0x0
0x1002a9378: adrp     x7, #0x100401000  ; page 0x100401000
0x1002a937c: add      w22, w5, w9
0x1002a9380: ldr      x7, [x7, #0xd8]  ; -> __mh_execute_header+0x0
0x1002a9384: and      w6, w6, w22
0x1002a9388: sxtw     x6, w6
0x1002a938c: and      x6, x6, #0xfffffffffffffff8
0x1002a9390: add      x6, x7, x6
0x1002a9394: add      w4, w20, w4
0x1002a9398: ldr      x6, [x6]
0x1002a939c: ror      x5, x5, #8
0x1002a93a0: add      x5, x6, x5
0x1002a93a4: eor      x5, x5, x10
0x1002a93a8: and      w16, w4, w16
0x1002a93ac: eor      x4, x5, x6, ror #61
0x1002a93b0: ror      x5, x5, #8
0x1002a93b4: mov      w6, #0x520
0x1002a93b8: eor      x6, x16, x6
0x1002a93bc: add      x5, x5, x4
0x1002a93c0: lsl      x6, x5, x6
0x1002a93c4: mov      x7, #0xd6d0
0x1002a93c8: movk     x7, #0x6628, lsl #16
0x1002a93cc: movk     x7, #0xc93, lsl #32
0x1002a93d0: movk     x7, #0xc33b, lsl #48
0x1002a93d4: and      x6, x6, x7
0x1002a93d8: sub      x5, x6, x5
0x1002a93dc: mov      x6, #0x9497
0x1002a93e0: movk     x6, #0x4ceb, lsl #16
0x1002a93e4: movk     x6, #0x79b6, lsl #32
0x1002a93e8: movk     x6, #0x9e62, lsl #48
0x1002a93ec: add      x5, x5, x6
0x1002a93f0: mov      x6, #0x8f40
0x1002a93f4: movk     x6, #0xa88f, lsl #16
0x1002a93f8: movk     x6, #0xe965, lsl #32
0x1002a93fc: movk     x6, #0x4bbc, lsl #48
0x1002a9400: eor      x5, x5, x6
0x1002a9404: eor      x4, x5, x4, ror #61
0x1002a9408: ror      x5, x5, #8
0x1002a940c: add      x5, x5, x4
0x1002a9410: mov      x6, #0x5df0
0x1002a9414: movk     x6, #0xe49b, lsl #16
0x1002a9418: movk     x6, #0xa8ba, lsl #32
0x1002a941c: movk     x6, #0xab34, lsl #48
0x1002a9420: and      x6, x6, x5, lsl #1
0x1002a9424: sub      x5, x6, x5
0x1002a9428: mov      x6, #0x5107
0x1002a942c: movk     x6, #0x8db2, lsl #16
0x1002a9430: movk     x6, #0xaba2, lsl #32
0x1002a9434: movk     x6, #0x2a65, lsl #48
0x1002a9438: mov      x7, #0x8569
0x1002a943c: movk     x7, #0x22b1, lsl #16
0x1002a9440: movk     x7, #0xc2ff, lsl #32
0x1002a9444: movk     x7, #0xd0c5, lsl #48
0x1002a9448: add      x5, x5, x6
0x1002a944c: eor      x5, x5, x7
0x1002a9450: eor      x4, x5, x4, ror #61
0x1002a9454: ror      x5, x5, #8
0x1002a9458: mov      x6, #0x5681
0x1002a945c: movk     x6, #0xebbb, lsl #16
0x1002a9460: movk     x6, #0x6f78, lsl #32
0x1002a9464: movk     x6, #0x9dd1, lsl #48
0x1002a9468: add      x5, x5, x4
0x1002a946c: and      x6, x5, x6
0x1002a9470: mov      x7, #0x1080
0x1002a9474: movk     x7, #0xa939, lsl #16
0x1002a9478: movk     x7, #0x4978, lsl #32
0x1002a947c: movk     x7, #0x1000, lsl #48
0x1002a9480: mov      x22, #0xa97e
0x1002a9484: movk     x22, #0x1444, lsl #16
0x1002a9488: movk     x22, #0x9087, lsl #32
0x1002a948c: movk     x22, #0x622e, lsl #48
0x1002a9490: and      x5, x5, x22
0x1002a9494: mov      x22, #0x8959
0x1002a9498: movk     x22, #0x40, lsl #16
0x1002a949c: movk     x22, #0x8084, lsl #32
0x1002a94a0: movk     x22, #0x4026, lsl #48
0x1002a94a4: eor      x6, x6, x7
0x1002a94a8: eor      x5, x5, x22
0x1002a94ac: add      x5, x6, x5
0x1002a94b0: sub      x5, x5, #1
0x1002a94b4: mov      x6, #0xcdd5
0x1002a94b8: movk     x6, #0xa0e8, lsl #16
0x1002a94bc: movk     x6, #0x3d5c, lsl #32
0x1002a94c0: movk     x6, #0x4fd1, lsl #48
0x1002a94c4: eor      x5, x5, x6
0x1002a94c8: eor      x4, x5, x4, ror #61
0x1002a94cc: ror      x5, x5, #8
0x1002a94d0: add      x5, x5, x4
0x1002a94d4: mov      x6, #0xcb8e
0x1002a94d8: movk     x6, #0xe6bb, lsl #16
0x1002a94dc: movk     x6, #0x29e3, lsl #32
0x1002a94e0: movk     x6, #0xc493, lsl #48
0x1002a94e4: and      x6, x6, x5, lsl #1
0x1002a94e8: sub      x5, x6, x5
0x1002a94ec: mov      x6, #0x1a38
0x1002a94f0: movk     x6, #0xca2, lsl #16
0x1002a94f4: movk     x6, #0x6b0e, lsl #32
0x1002a94f8: movk     x6, #0x1db6, lsl #48
0x1002a94fc: add      x5, x5, x6
0x1002a9500: mov      x6, #0x5e57
0x1002a9504: movk     x6, #0x172a, lsl #16
0x1002a9508: movk     x6, #0x2750, lsl #32
0x1002a950c: movk     x6, #0x78cb, lsl #48
0x1002a9510: eor      x5, x5, x6
0x1002a9514: ror      x6, x5, #8
0x1002a9518: eor      x4, x5, x4, ror #61
0x1002a951c: add      x5, x6, x4
0x1002a9520: mov      x6, #0xd7c0
0x1002a9524: movk     x6, #0x2ab3, lsl #16
0x1002a9528: movk     x6, #0xf49c, lsl #32
0x1002a952c: movk     x6, #0x5a30, lsl #48
0x1002a9530: orr      x6, x6, x5, lsl #1
0x1002a9534: mov      x7, #0x1420
0x1002a9538: movk     x7, #0xeaa6, lsl #16
0x1002a953c: movk     x7, #0x85b1, lsl #32
0x1002a9540: movk     x7, #0xd2e7, lsl #48
0x1002a9544: sub      x5, x6, x5
0x1002a9548: add      x5, x5, x7
0x1002a954c: mov      x6, #0x8fcc
0x1002a9550: movk     x6, #0xb0c4, lsl #16
0x1002a9554: movk     x6, #0x17f9, lsl #32
0x1002a9558: movk     x6, #0x6bea, lsl #48
0x1002a955c: eor      x5, x5, x6
0x1002a9560: eor      x4, x5, x4, ror #61
0x1002a9564: ror      x5, x5, #8
0x1002a9568: add      x5, x5, x4
0x1002a956c: mov      x6, #0xee85
0x1002a9570: movk     x6, #0x2ec7, lsl #16
0x1002a9574: movk     x6, #0x963d, lsl #32
0x1002a9578: movk     x6, #0x21b6, lsl #48
0x1002a957c: eor      x5, x5, x6
0x1002a9580: mov      x6, #0x3c30
0x1002a9584: movk     x6, #0x299e, lsl #16
0x1002a9588: movk     x6, #0x135f, lsl #32
0x1002a958c: movk     x6, #0x744e, lsl #48
0x1002a9590: and      x6, x6, x5, lsl #1
0x1002a9594: sub      x5, x5, x6
0x1002a9598: mov      x6, #0x1e18
0x1002a959c: movk     x6, #0x94cf, lsl #16
0x1002a95a0: movk     x6, #0x9af, lsl #32
0x1002a95a4: movk     x6, #0xba27, lsl #48
0x1002a95a8: add      x5, x5, x6
0x1002a95ac: mov      x6, #0x9289
0x1002a95b0: movk     x6, #0x7bf4, lsl #16
0x1002a95b4: movk     x6, #0x77e9, lsl #32
0x1002a95b8: movk     x6, #0x325d, lsl #48
0x1002a95bc: eor      x5, x5, x6
0x1002a95c0: ror      x6, x5, #8
0x1002a95c4: eor      x4, x5, x4, ror #61
0x1002a95c8: add      x4, x6, x4
0x1002a95cc: eor      x4, x4, x8
0x1002a95d0: ubfiz    x5, x2, #3, #3
0x1002a95d4: add      x15, x15, #1
0x1002a95d8: lsr      x4, x4, x5
0x1002a95dc: add      x14, x14, #1
0x1002a95e0: mov      x5, #0x716a
0x1002a95e4: movk     x5, #0x29c9, lsl #16
0x1002a95e8: movk     x5, #0xf8d9, lsl #32
0x1002a95ec: movk     x5, #0x8687, lsl #48
0x1002a95f0: add      x5, x1, x5
0x1002a95f4: add      x1, x1, #1
0x1002a95f8: cmp      x5, x11
0x1002a95fc: eor      w3, w4, w3
0x1002a9600: cset     w4, lo
0x1002a9604: eor      w4, w17, w4
0x1002a9608: cmp      x5, x12
0x1002a960c: cset     w5, lo
0x1002a9610: cmp      w4, #0
0x1002a9614: strb     w3, [x2]
0x1002a9618: csel     w17, w17, w5, ne
0x1002a961c: mul      w17, w17, w13
0x1002a9620: eor      w17, w17, w20
0x1002a9624: ldr      x2, [x27, w17, sxtw #3]
0x1002a9628: mov      x17, #0xb6bf
0x1002a962c: braa     x2, x17
0x1002a9630: mov      w10, #0
0x1002a9634: sub      w11, w16, #0x51b
0x1002a9638: mov      w12, #0x11
0x1002a963c: orr      w22, w11, w12
0x1002a9640: ldr      x11, [sp, #0x3a8]
0x1002a9644: add      x11, x11, x0
0x1002a9648: mov      x12, #0x1102
0x1002a964c: movk     x12, #0x1050, lsl #16
0x1002a9650: movk     x12, #0xc242, lsl #32
0x1002a9654: movk     x12, #0x8a21, lsl #48
0x1002a9658: add      x11, x11, x12
0x1002a965c: and      x12, x11, #0xfffffffffffffff8
0x1002a9660: add      w9, w12, w9
0x1002a9664: adrp     x13, #0x100400000  ; page 0x100400000
0x1002a9668: ldr      w13, [x13, #0xed0]  ; -> __mh_execute_header+0x0
0x1002a966c: adrp     x14, #0x100401000  ; page 0x100401000
0x1002a9670: ldr      x14, [x14, #0xd8]  ; -> __mh_execute_header+0x0
0x1002a9674: and      w9, w9, w13
0x1002a9678: sxtw     x9, w9
0x1002a967c: and      x9, x9, #0xfffffffffffffff8
0x1002a9680: add      x9, x14, x9
0x1002a9684: ror      x12, x12, #8
0x1002a9688: ldr      x9, [x9]
0x1002a968c: add      x12, x9, x12
0x1002a9690: mov      x13, #0xecc3
0x1002a9694: movk     x13, #0x2bc5, lsl #16
0x1002a9698: movk     x13, #0x3f31, lsl #32
0x1002a969c: movk     x13, #0x237c, lsl #48
0x1002a96a0: add      x13, x22, x13
0x1002a96a4: and      x13, x13, x12, lsl #1
0x1002a96a8: sub      x12, x13, x12
0x1002a96ac: mov      x13, #0x992
0x1002a96b0: movk     x13, #0x6a1d, lsl #16
0x1002a96b4: movk     x13, #0xe067, lsl #32
0x1002a96b8: movk     x13, #0x6e41, lsl #48
0x1002a96bc: add      x12, x12, x13
0x1002a96c0: mov      x13, #0x55a7
0x1002a96c4: movk     x13, #0xe14c, lsl #16
0x1002a96c8: movk     x13, #0xefa9, lsl #32
0x1002a96cc: movk     x13, #0x5a31, lsl #48
0x1002a96d0: eor      x12, x12, x13
0x1002a96d4: ror      x13, x12, #8
0x1002a96d8: eor      x9, x12, x9, ror #61
0x1002a96dc: add      x12, x13, x9
0x1002a96e0: mov      x13, #0x1bd7
0x1002a96e4: movk     x13, #0xe464, lsl #16
0x1002a96e8: movk     x13, #0x90d3, lsl #32
0x1002a96ec: movk     x13, #0xd5de, lsl #48
0x1002a96f0: eor      x12, x12, x13
0x1002a96f4: ror      x13, x12, #8
0x1002a96f8: eor      x9, x12, x9, ror #61
0x1002a96fc: add      x12, x13, x9
0x1002a9700: mov      x13, #0x4312
0x1002a9704: movk     x13, #0x798c, lsl #16
0x1002a9708: movk     x13, #0x4bcc, lsl #32
0x1002a970c: movk     x13, #0xa755, lsl #48
0x1002a9710: orr      x13, x12, x13
0x1002a9714: mov      x14, #0xbced
0x1002a9718: movk     x14, #0x8673, lsl #16
0x1002a971c: movk     x14, #0xb433, lsl #32
0x1002a9720: movk     x14, #0x58aa, lsl #48
0x1002a9724: orr      x12, x12, x14
0x1002a9728: sub      x12, x13, x12
0x1002a972c: add      x12, x12, x14
0x1002a9730: mov      x13, #0x977c
0x1002a9734: movk     x13, #0xd68f, lsl #16
0x1002a9738: movk     x13, #0x2291, lsl #32
0x1002a973c: movk     x13, #0x5df5, lsl #48
0x1002a9740: eor      x12, x12, x13
0x1002a9744: ror      x13, x12, #8
0x1002a9748: eor      x9, x12, x9, ror #61
0x1002a974c: add      x12, x13, x9
0x1002a9750: mov      x13, #0x540d
0x1002a9754: movk     x13, #0x991, lsl #16
0x1002a9758: movk     x13, #0xf4a0, lsl #32
0x1002a975c: movk     x13, #0x1ff7, lsl #48
0x1002a9760: eor      x12, x12, x13
0x1002a9764: ror      x13, x12, #8
0x1002a9768: eor      x9, x12, x9, ror #61
0x1002a976c: add      x12, x13, x9
0x1002a9770: mov      x13, #0x446f
0x1002a9774: movk     x13, #0x1b88, lsl #16
0x1002a9778: movk     x13, #0x4c5e, lsl #32
0x1002a977c: movk     x13, #0x657d, lsl #48
0x1002a9780: eor      x12, x12, x13
0x1002a9784: ror      x13, x12, #8
0x1002a9788: eor      x9, x12, x9, ror #61
0x1002a978c: add      x12, x13, x9
0x1002a9790: mov      x13, #0x642c
0x1002a9794: movk     x13, #0xa59d, lsl #16
0x1002a9798: movk     x13, #0x6db7, lsl #32
0x1002a979c: movk     x13, #0x46f2, lsl #48
0x1002a97a0: eor      x12, x12, x13
0x1002a97a4: ror      x13, x12, #8
0x1002a97a8: eor      x9, x12, x9, ror #61
0x1002a97ac: add      x12, x13, x9
0x1002a97b0: mov      x13, #0x747c
0x1002a97b4: movk     x13, #0x6b10, lsl #16
0x1002a97b8: movk     x13, #0x10f9, lsl #32
0x1002a97bc: movk     x13, #0x3108, lsl #48
0x1002a97c0: and      x13, x13, x12, lsl #1
0x1002a97c4: sub      x12, x13, x12
0x1002a97c8: mov      x13, #0xc5c1
0x1002a97cc: movk     x13, #0x4a77, lsl #16
0x1002a97d0: movk     x13, #0xf783, lsl #32
0x1002a97d4: movk     x13, #0x677b, lsl #48
0x1002a97d8: add      x12, x12, x13
0x1002a97dc: mov      x13, #0xa7d5
0x1002a97e0: movk     x13, #0x8b8b, lsl #16
0x1002a97e4: movk     x13, #0x1ff8, lsl #32
0x1002a97e8: movk     x13, #0xceb7, lsl #48
0x1002a97ec: eor      x12, x12, x13
0x1002a97f0: eor      x9, x12, x9, ror #61
0x1002a97f4: ror      x12, x12, #8
0x1002a97f8: add      x9, x12, x9
0x1002a97fc: eor      x8, x9, x8
0x1002a9800: ubfiz    x9, x11, #3, #3
0x1002a9804: lsr      x8, x8, x9
0x1002a9808: strb     w8, [x11]
0x1002a980c: mov      w8, #0xfa
0x1002a9810: eor      w8, w22, w8
0x1002a9814: str      w10, [sp, #0x520]
0x1002a9818: mov      w9, #0x2213
0x1002a981c: eor      w9, w22, w9
0x1002a9820: ldr      x11, [sp, #0x3a8]
0x1002a9824: add      w9, w9, w11, lsl #1
0x1002a9828: mov      w10, #-0x70c
0x1002a982c: and      w9, w9, w10
0x1002a9830: sub      w9, w11, w9
0x1002a9834: mov      w10, #-0x7284
0x1002a9838: b        #0x1002aa09c
0x1002a983c: mov      w8, #-0xa427
0x1002a9840: str      w8, [sp, #0x3a8]
0x1002a9844: adrp     x21, #0x1003a3000  ; page 0x1003a3000
0x1002a9848: add      x21, x21, #0xb80  ; 0x1003a3b80
0x1002a984c: b        #0x1002d5408
0x1002a9850: mov      w23, #-0xafc8
0x1002a9854: adrp     x20, #0x1003a3000  ; page 0x1003a3000
0x1002a9858: add      x20, x20, #0xb80  ; 0x1003a3b80
0x1002a985c: b        #0x1002d53b0
0x1002a9860: mov      w8, #0xc033
0x1002a9864: movk     w8, #0xc320, lsl #16
0x1002a9868: add      w8, w20, w8
0x1002a986c: mov      w9, #0x3f8b
0x1002a9870: movk     w9, #0x3cdf, lsl #16
0x1002a9874: ldr      w10, [x26, #0xaf8]
0x1002a9878: ldr      w11, [x28, #0xae0]
0x1002a987c: add      w10, w11, w10
0x1002a9880: eor      w10, w10, w21
0x1002a9884: mul      w10, w10, w27
0x1002a9888: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a988c: add      x11, x11, #0xa80  ; 0x1003a3a80
0x1002a9890: add      x11, x11, w10, uxtb
0x1002a9894: ldrb     w11, [x11]
0x1002a9898: mov      w13, #0x73
0x1002a989c: eor      w11, w11, w13
0x1002a98a0: mov      x25, x20
0x1002a98a4: adrp     x20, #0x1003a3000  ; page 0x1003a3000
0x1002a98a8: add      x20, x20, #0xb80  ; 0x1003a3b80
0x1002a98ac: ldrb     w11, [x20, w11, uxtw]
0x1002a98b0: and      w23, w8, w9
0x1002a98b4: eor      w8, w10, w11
0x1002a98b8: and      w8, w8, #0xff
0x1002a98bc: add      w8, w8, #0x706
0x1002a98c0: ldr      x8, [x12, w8, uxtw #3]
0x1002a98c4: ldr      x19, [sp, #0x380]
0x1002a98c8: mov      x0, x19
0x1002a98cc: mov      x17, #0x8c0c
0x1002a98d0: blraa    x8, x17
0x1002a98d4: mov      x8, #0xdff4
0x1002a98d8: movk     x8, #0xe86d, lsl #16
0x1002a98dc: movk     x8, #0xab7a, lsl #32
0x1002a98e0: movk     x8, #0xff5d, lsl #48
0x1002a98e4: eor      x22, x0, x8
0x1002a98e8: ldr      w8, [x26, #0xaf8]
0x1002a98ec: ldr      w9, [x28, #0xae0]
0x1002a98f0: sub      w8, w9, w8
0x1002a98f4: eor      w8, w8, w21
0x1002a98f8: mul      w8, w8, w27
0x1002a98fc: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a9900: add      x9, x9, #0x480  ; 0x1003a3480
0x1002a9904: add      x9, x9, w8, uxtb
0x1002a9908: ldrb     w9, [x9]
0x1002a990c: mov      w10, #0x97
0x1002a9910: eor      w9, w9, w10
0x1002a9914: mov      x10, #0xbfe8
0x1002a9918: movk     x10, #0xd0db, lsl #16
0x1002a991c: movk     x10, #0x56f5, lsl #32
0x1002a9920: movk     x10, #0xfebb, lsl #48
0x1002a9924: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a9928: add      x11, x11, #0x580  ; 0x1003a3580
0x1002a992c: ldrb     w9, [x11, w9, uxtw]
0x1002a9930: and      x24, x10, x0, lsl #1
0x1002a9934: eor      w8, w8, w9
0x1002a9938: and      w8, w8, #0xff
0x1002a993c: add      w8, w8, #0x764
0x1002a9940: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a9944: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a9948: ldr      x8, [x9, w8, uxtw #3]
0x1002a994c: mov      x17, #0xd16
0x1002a9950: blraa    x8, x17
0x1002a9954: adrp     x11, #0x1003e3000  ; page 0x1003e3000
0x1002a9958: add      x11, x11, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a995c: add      x8, x22, x24
0x1002a9960: sub      x8, x8, x0
0x1002a9964: mov      x9, #0x842
0x1002a9968: movk     x9, #0xb6d, lsl #16
0x1002a996c: movk     x9, #0xd0e1, lsl #32
0x1002a9970: movk     x9, #0x7d8, lsl #48
0x1002a9974: add      x8, x8, x9
0x1002a9978: mov      x9, #0xe52e
0x1002a997c: movk     x9, #0xf3da, lsl #16
0x1002a9980: movk     x9, #0x7c5b, lsl #32
0x1002a9984: movk     x9, #0x736, lsl #48
0x1002a9988: add      x9, x23, x9
0x1002a998c: cmp      x8, x9
0x1002a9990: cset     w8, eq
0x1002a9994: lsl      w9, w8, #6
0x1002a9998: sub      w8, w9, w8, lsl #3
0x1002a999c: eor      w8, w8, w25
0x1002a99a0: ldr      x8, [x11, w8, sxtw #3]
0x1002a99a4: mov      w27, #0x893d
0x1002a99a8: movk     w27, #0xda48, lsl #16
0x1002a99ac: mov      x0, x19
0x1002a99b0: mov      x17, #0xb63
0x1002a99b4: braa     x8, x17
0x1002a99b8: mov      w8, #0x148d
0x1002a99bc: movk     w8, #0xd211, lsl #16
0x1002a99c0: add      w8, w23, w8
0x1002a99c4: mov      w9, #0xeeee
0x1002a99c8: movk     w9, #0x2dee, lsl #16
0x1002a99cc: and      w24, w8, w9
0x1002a99d0: ldr      w8, [x26, #0xaf8]
0x1002a99d4: ldr      w9, [x28, #0xae0]
0x1002a99d8: eor      w8, w8, w21
0x1002a99dc: eor      w8, w8, w9
0x1002a99e0: mul      w8, w8, w27
0x1002a99e4: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a99e8: add      x9, x9, #0xa80  ; 0x1003a3a80
0x1002a99ec: add      x9, x9, w8, uxtb
0x1002a99f0: ldrb     w9, [x9]
0x1002a99f4: mov      w10, #0xcc
0x1002a99f8: eor      w9, w9, w10
0x1002a99fc: ldrb     w9, [x20, w9, uxtw]
0x1002a9a00: add      w10, w23, #0xa2
0x1002a9a04: str      x10, [sp, #0x3d0]
0x1002a9a08: eor      w8, w8, w9
0x1002a9a0c: and      w8, w8, #0xff
0x1002a9a10: add      w8, w8, #0x7a4
0x1002a9a14: ldr      x8, [x11, w8, uxtw #3]
0x1002a9a18: mov      x17, #0xcb87
0x1002a9a1c: blraa    x8, x17
0x1002a9a20: mov      w8, #0x8db2
0x1002a9a24: movk     w8, #0x94f2, lsl #16
0x1002a9a28: and      w8, w8, w0, lsl #1
0x1002a9a2c: mov      x19, x24
0x1002a9a30: add      w9, w23, w24
0x1002a9a34: add      w9, w9, w0
0x1002a9a38: sub      w8, w9, w8
0x1002a9a3c: mov      w9, #0x3d4d
0x1002a9a40: movk     w9, #0xca79, lsl #16
0x1002a9a44: add      w8, w8, w9
0x1002a9a48: mov      w9, #0xf822
0x1002a9a4c: movk     w9, #0x35b6, lsl #16
0x1002a9a50: eor      w9, w8, w9
0x1002a9a54: mov      w10, #0x7df6
0x1002a9a58: movk     w10, #0xff9f, lsl #16
0x1002a9a5c: and      w8, w10, w8, lsl #1
0x1002a9a60: mov      w10, #0xdb2
0x1002a9a64: movk     w10, #0x9492, lsl #16
0x1002a9a68: eor      w8, w8, w10
0x1002a9a6c: add      w8, w8, w9
0x1002a9a70: mov      w9, #0x53a0
0x1002a9a74: movk     w9, #0x2a73, lsl #16
0x1002a9a78: add      w24, w8, w9
0x1002a9a7c: str      w24, [sp, #0x51c]
0x1002a9a80: add      w8, w8, #0x304, lsl #12
0x1002a9a84: ldr      w9, [x26, #0xaf8]
0x1002a9a88: ldr      w10, [x28, #0xae0]
0x1002a9a8c: eor      w9, w9, w21
0x1002a9a90: eor      w9, w9, w10
0x1002a9a94: mul      w9, w9, w27
0x1002a9a98: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a9a9c: add      x10, x10, #0x880  ; 0x1003a3880
0x1002a9aa0: add      x10, x10, w9, uxtb
0x1002a9aa4: ldrb     w10, [x10]
0x1002a9aa8: mov      w11, #0x52
0x1002a9aac: eor      w10, w10, w11
0x1002a9ab0: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a9ab4: add      x11, x11, #0x980  ; 0x1003a3980
0x1002a9ab8: ldrb     w10, [x11, w10, uxtw]
0x1002a9abc: add      w25, w8, #0x105
0x1002a9ac0: eor      w8, w9, w10
0x1002a9ac4: and      w8, w8, #0xff
0x1002a9ac8: add      w8, w8, #0x6a2
0x1002a9acc: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a9ad0: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a9ad4: ldr      x8, [x9, w8, uxtw #3]
0x1002a9ad8: mov      x0, x25
0x1002a9adc: mov      x1, #0x4924
0x1002a9ae0: movk     x1, #0x7777, lsl #16
0x1002a9ae4: movk     x1, #0x40, lsl #32
0x1002a9ae8: movk     x1, #0x100, lsl #48
0x1002a9aec: mov      x17, #0xf5d9
0x1002a9af0: blraa    x8, x17
0x1002a9af4: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a9af8: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a9afc: str      x0, [sp, #0x470]
0x1002a9b00: cmp      x0, #0
0x1002a9b04: cset     w8, eq
0x1002a9b08: lsl      w9, w8, #1
0x1002a9b0c: orr      w8, w9, w8, lsl #2
0x1002a9b10: eor      w8, w8, w23
0x1002a9b14: ldr      x8, [x12, w8, uxtw #3]
0x1002a9b18: mov      w23, #-0xafc9
0x1002a9b1c: mov      x17, #0x33a1
0x1002a9b20: braa     x8, x17
0x1002a9b24: mov      x3, x0
0x1002a9b28: mov      w8, #0x378
0x1002a9b2c: movk     w8, #0xe2a0, lsl #16
0x1002a9b30: mov      x23, x19
0x1002a9b34: add      w8, w19, w8
0x1002a9b38: mov      w9, #0xf77f
0x1002a9b3c: movk     w9, #0x1d5f, lsl #16
0x1002a9b40: sub      w10, w19, #0x672
0x1002a9b44: orr      w22, w10, #0xc
0x1002a9b48: mov      w10, #0x127d
0x1002a9b4c: movk     w10, #0x2a43, lsl #16
0x1002a9b50: add      w10, w22, w10
0x1002a9b54: cmp      w24, w10
0x1002a9b58: mov      x10, #0x100000000
0x1002a9b5c: csel     x15, x10, xzr, lo
0x1002a9b60: mov      x10, #0x213f
0x1002a9b64: movk     x10, #0x4b2a, lsl #16
0x1002a9b68: movk     x10, #0xf0ef, lsl #32
0x1002a9b6c: movk     x10, #0xf78a, lsl #48
0x1002a9b70: ldr      x14, [sp, #0x3a8]
0x1002a9b74: add      x10, x14, x10
0x1002a9b78: ldr      x13, [sp, #0x3a0]
0x1002a9b7c: add      x11, x13, x10
0x1002a9b80: and      w19, w8, w9
0x1002a9b84: str      x15, [sp, #0x3d0]
0x1002a9b88: orr      x8, x15, x24
0x1002a9b8c: mov      x9, #-0x1417
0x1002a9b90: movk     x9, #0xd5bc, lsl #16
0x1002a9b94: add      x9, x19, x9
0x1002a9b98: add      x2, x8, x9
0x1002a9b9c: stp      xzr, x2, [x11]
0x1002a9ba0: ldr      w8, [x26, #0xaf8]
0x1002a9ba4: ldr      w9, [x28, #0xae0]
0x1002a9ba8: sub      w8, w9, w8
0x1002a9bac: eor      w8, w8, w21
0x1002a9bb0: mul      w8, w8, w27
0x1002a9bb4: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a9bb8: add      x9, x9, #0x480  ; 0x1003a3480
0x1002a9bbc: add      x9, x9, w8, uxtb
0x1002a9bc0: ldrb     w9, [x9]
0x1002a9bc4: mov      w10, #0x97
0x1002a9bc8: eor      w9, w9, w10
0x1002a9bcc: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a9bd0: add      x10, x10, #0x580  ; 0x1003a3580
0x1002a9bd4: ldrb     w9, [x10, w9, uxtw]
0x1002a9bd8: str      x14, [sp, #0x4f0]
0x1002a9bdc: eor      w8, w8, w9
0x1002a9be0: and      w8, w8, #0xff
0x1002a9be4: add      w8, w8, #0x783
0x1002a9be8: ldr      x8, [x12, w8, uxtw #3]
0x1002a9bec: ldr      x0, [sp, #0x380]
0x1002a9bf0: mov      x1, #0
0x1002a9bf4: mov      x20, x3
0x1002a9bf8: mov      x17, #0x76e3
0x1002a9bfc: blraa    x8, x17
0x1002a9c00: ldr      w8, [x26, #0xaf8]
0x1002a9c04: ldr      w9, [x28, #0xae0]
0x1002a9c08: eor      w8, w8, w21
0x1002a9c0c: eor      w8, w8, w9
0x1002a9c10: mul      w8, w8, w27
0x1002a9c14: adrp     x9, #0x1003a3000  ; page 0x1003a3000
0x1002a9c18: add      x9, x9, #0xa80  ; 0x1003a3a80
0x1002a9c1c: add      x9, x9, w8, uxtb
0x1002a9c20: ldrb     w9, [x9]
0x1002a9c24: mov      w10, #0xcc
0x1002a9c28: eor      w9, w9, w10
0x1002a9c2c: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a9c30: add      x10, x10, #0xb80  ; 0x1003a3b80
0x1002a9c34: ldrb     w9, [x10, w9, uxtw]
0x1002a9c38: eor      w8, w8, w9
0x1002a9c3c: and      w8, w8, #0xff
0x1002a9c40: add      w8, w8, #0x6f0
0x1002a9c44: adrp     x9, #0x1003e3000  ; page 0x1003e3000
0x1002a9c48: add      x9, x9, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a9c4c: ldr      x8, [x9, w8, uxtw #3]
0x1002a9c50: mov      x0, x25
0x1002a9c54: mov      x1, #0x4924
0x1002a9c58: movk     x1, #0x7777, lsl #16
0x1002a9c5c: movk     x1, #0x40, lsl #32
0x1002a9c60: movk     x1, #0x100, lsl #48
0x1002a9c64: mov      x17, #0xf5d9
0x1002a9c68: blraa    x8, x17
0x1002a9c6c: mov      x21, x20
0x1002a9c70: adrp     x27, #0x1003e3000  ; page 0x1003e3000
0x1002a9c74: add      x27, x27, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a9c78: str      x0, [sp, #0x508]
0x1002a9c7c: cmp      x0, #0
0x1002a9c80: cset     w8, ne
0x1002a9c84: mov      w9, #0xb
0x1002a9c88: mul      w8, w8, w9
0x1002a9c8c: orr      w8, w8, w23
0x1002a9c90: ldr      x8, [x27, w8, uxtw #3]
0x1002a9c94: mov      w16, #-0xafc9
0x1002a9c98: mov      x17, #0x4655
0x1002a9c9c: braa     x8, x17
0x1002a9ca0: mov      w16, #0
0x1002a9ca4: mov      x8, #0x1bd7
0x1002a9ca8: movk     x8, #0xe464, lsl #16
0x1002a9cac: movk     x8, #0x90d3, lsl #32
0x1002a9cb0: movk     x8, #0xd5de, lsl #48
0x1002a9cb4: mov      x9, #0x1f5f
0x1002a9cb8: movk     x9, #0x623c, lsl #16
0x1002a9cbc: movk     x9, #0x2341, lsl #32
0x1002a9cc0: movk     x9, #0xd548, lsl #48
0x1002a9cc4: mov      x10, #0x247c
0x1002a9cc8: movk     x10, #0x6307, lsl #16
0x1002a9ccc: movk     x10, #0x4e3f, lsl #32
0x1002a9cd0: movk     x10, #0xcc3f, lsl #48
0x1002a9cd4: mov      x11, #0x6b8
0x1002a9cd8: movk     x11, #0xaa03, lsl #16
0x1002a9cdc: movk     x11, #0x6469, lsl #32
0x1002a9ce0: movk     x11, #0xafab, lsl #48
0x1002a9ce4: mov      x12, #0x69f4
0x1002a9ce8: movk     x12, #0x870a, lsl #16
0x1002a9cec: movk     x12, #0xbdf, lsl #32
0x1002a9cf0: movk     x12, #0x6e0c, lsl #48
0x1002a9cf4: mov      w13, #0x80b1
0x1002a9cf8: movk     w13, #0x32b2, lsl #16
0x1002a9cfc: mov      w14, #0x6ef4
0x1002a9d00: movk     w14, #0x8025, lsl #16
0x1002a9d04: add      w15, w19, w14
0x1002a9d08: sub      w15, w15, #0x751
0x1002a9d0c: mov      w17, #0x96fe
0x1002a9d10: movk     w17, #0x3fda, lsl #16
0x1002a9d14: and      w22, w15, w17
0x1002a9d18: ldr      x15, [sp, #0x3d0]
0x1002a9d1c: add      x15, x15, x24
0x1002a9d20: mov      w17, #0x6e16
0x1002a9d24: movk     w17, #0x86f, lsl #16
0x1002a9d28: add      x15, x15, x17
0x1002a9d2c: sub      x17, x13, #2
0x1002a9d30: eor      x1, x22, x17
0x1002a9d34: cmp      x15, x13
0x1002a9d38: cset     w17, eq
0x1002a9d3c: mov      w2, #0x340
0x1002a9d40: mul      w17, w17, w2
0x1002a9d44: eor      w17, w19, w17
0x1002a9d48: ldr      x5, [x27, w17, uxtw #3]
0x1002a9d4c: mov      x2, #0x2a33
0x1002a9d50: movk     x2, #0x8ae3, lsl #16
0x1002a9d54: movk     x2, #0x4a90, lsl #32
0x1002a9d58: movk     x2, #0x512e, lsl #48
0x1002a9d5c: mov      x3, #0x98a3
0x1002a9d60: movk     x3, #0x11ad, lsl #16
0x1002a9d64: movk     x3, #0x9e5b, lsl #32
0x1002a9d68: movk     x3, #0x247d, lsl #48
0x1002a9d6c: mov      x4, #0x864e
0x1002a9d70: movk     x4, #0x3186, lsl #16
0x1002a9d74: movk     x4, #0xcb37, lsl #32
0x1002a9d78: movk     x4, #0x5c8c, lsl #48
0x1002a9d7c: mov      x17, #0x7ff5
0x1002a9d80: braa     x5, x17
0x1002a9d84: cmp      x15, x1
0x1002a9d88: cset     w17, lo
0x1002a9d8c: mov      x16, #0xd5cd
0x1002a9d90: movk     x16, #0x751c, lsl #16
0x1002a9d94: movk     x16, #0xb56f, lsl #32
0x1002a9d98: movk     x16, #0xaed1, lsl #48
0x1002a9d9c: add      x16, x2, x16
0x1002a9da0: ldrb     w7, [x21, x16]
0x1002a9da4: add      w5, w19, #0xc0
0x1002a9da8: mov      x16, #0x675d
0x1002a9dac: movk     x16, #0xee52, lsl #16
0x1002a9db0: movk     x16, #0x61a4, lsl #32
0x1002a9db4: movk     x16, #0xdb82, lsl #48
0x1002a9db8: add      x16, x3, x16
0x1002a9dbc: add      x6, x0, x16
0x1002a9dc0: and      x16, x6, #0xfffffffffffffff8
0x1002a9dc4: mov      w20, #0x5bc1
0x1002a9dc8: movk     w20, #0x2bea, lsl #16
0x1002a9dcc: orr      w20, w16, w20
0x1002a9dd0: mov      w22, #0xa43f
0x1002a9dd4: movk     w22, #0xd415, lsl #16
0x1002a9dd8: sub      w23, w14, #0x22c
0x1002a9ddc: eor      w23, w5, w23
0x1002a9de0: orr      w22, w16, w22
0x1002a9de4: add      w20, w20, w23
0x1002a9de8: adrp     x23, #0x100400000  ; page 0x100400000
0x1002a9dec: ldr      w23, [x23, #0xed0]  ; -> __mh_execute_header+0x0
0x1002a9df0: adrp     x24, #0x100401000  ; page 0x100401000
0x1002a9df4: ldr      x24, [x24, #0xd8]  ; -> __mh_execute_header+0x0
0x1002a9df8: add      w20, w20, w22
0x1002a9dfc: and      w20, w23, w20
0x1002a9e00: sxtw     x20, w20
0x1002a9e04: and      x20, x20, #0xfffffffffffffff8
0x1002a9e08: add      x20, x24, x20
0x1002a9e0c: ror      x16, x16, #8
0x1002a9e10: ldr      x20, [x20]
0x1002a9e14: add      x16, x20, x16
0x1002a9e18: mov      x22, #0xb860
0x1002a9e1c: movk     x22, #0xc1fb, lsl #16
0x1002a9e20: movk     x22, #0x5d0f, lsl #32
0x1002a9e24: movk     x22, #0xae3b, lsl #48
0x1002a9e28: eor      x16, x16, x22
0x1002a9e2c: mov      x22, #0xc904
0x1002a9e30: movk     x22, #0x99ee, lsl #16
0x1002a9e34: movk     x22, #0x2add, lsl #32
0x1002a9e38: movk     x22, #0x3079, lsl #48
0x1002a9e3c: and      x22, x22, x16, lsl #1
0x1002a9e40: sub      x16, x16, x22
0x1002a9e44: mov      x22, #0x6482
0x1002a9e48: movk     x22, #0xccf7, lsl #16
0x1002a9e4c: movk     x22, #0x956e, lsl #32
0x1002a9e50: movk     x22, #0x183c, lsl #48
0x1002a9e54: add      x16, x16, x22
0x1002a9e58: mov      x22, #0x80d7
0x1002a9e5c: movk     x22, #0x865d, lsl #16
0x1002a9e60: movk     x22, #0xc7af, lsl #32
0x1002a9e64: movk     x22, #0x8277, lsl #48
0x1002a9e68: eor      x16, x16, x22
0x1002a9e6c: eor      x20, x16, x20, ror #61
0x1002a9e70: ror      x16, x16, #8
0x1002a9e74: add      x16, x16, x20
0x1002a9e78: eor      x16, x16, x8
0x1002a9e7c: ror      x22, x16, #8
0x1002a9e80: eor      x16, x16, x20, ror #61
0x1002a9e84: add      x20, x22, x16
0x1002a9e88: mov      x22, #0x6806
0x1002a9e8c: movk     x22, #0x1642, lsl #16
0x1002a9e90: movk     x22, #0x9725, lsl #32
0x1002a9e94: movk     x22, #0x144e, lsl #48
0x1002a9e98: and      x22, x22, x20, lsl #1
0x1002a9e9c: mov      x23, #0xcbfc
0x1002a9ea0: movk     x23, #0x74de, lsl #16
0x1002a9ea4: movk     x23, #0xb46d, lsl #32
0x1002a9ea8: movk     x23, #0xf5d8, lsl #48
0x1002a9eac: sub      x20, x22, x20
0x1002a9eb0: add      x20, x20, x23
0x1002a9eb4: mov      x22, #0x1f92
0x1002a9eb8: movk     x22, #0xdbdd, lsl #16
0x1002a9ebc: movk     x22, #0xdd30, lsl #32
0x1002a9ec0: movk     x22, #0xf78, lsl #48
0x1002a9ec4: eor      x20, x20, x22
0x1002a9ec8: eor      x16, x20, x16, ror #61
0x1002a9ecc: ror      x20, x20, #8
0x1002a9ed0: add      x20, x20, x16
0x1002a9ed4: mov      x22, #0xdb83
0x1002a9ed8: movk     x22, #0x9cf8, lsl #16
0x1002a9edc: movk     x22, #0xb1c0, lsl #32
0x1002a9ee0: movk     x22, #0x33c0, lsl #48
0x1002a9ee4: orr      x22, x20, x22
0x1002a9ee8: orr      x20, x20, x10
0x1002a9eec: sub      x20, x10, x20
0x1002a9ef0: add      x20, x20, x22
0x1002a9ef4: mov      x22, #0x8f8e
0x1002a9ef8: movk     x22, #0x9569, lsl #16
0x1002a9efc: movk     x22, #0x4560, lsl #32
0x1002a9f00: movk     x22, #0x2c37, lsl #48
0x1002a9f04: eor      x20, x20, x22
0x1002a9f08: eor      x16, x20, x16, ror #61
0x1002a9f0c: ror      x20, x20, #8
0x1002a9f10: add      x20, x20, x16
0x1002a9f14: mov      x22, #0x6c5a
0x1002a9f18: movk     x22, #0x732b, lsl #16
0x1002a9f1c: movk     x22, #0xbc0b, lsl #32
0x1002a9f20: movk     x22, #0x90f8, lsl #48
0x1002a9f24: eor      x22, x20, x22
0x1002a9f28: and      x20, x20, x9
0x1002a9f2c: mov      x23, #0x1305
0x1002a9f30: movk     x23, #0x14, lsl #16
0x1002a9f34: movk     x23, #0x340, lsl #32
0x1002a9f38: movk     x23, #0x4500, lsl #48
0x1002a9f3c: eor      x20, x20, x23
0x1002a9f40: add      x20, x20, x22
0x1002a9f44: and      x22, x22, x9
0x1002a9f48: sub      x20, x20, x22
0x1002a9f4c: mov      x22, #0x376a
0x1002a9f50: movk     x22, #0xa9f, lsl #16
0x1002a9f54: movk     x22, #0xd314, lsl #32
0x1002a9f58: movk     x22, #0x20cd, lsl #48
0x1002a9f5c: eor      x20, x20, x22
0x1002a9f60: ror      x22, x20, #8
0x1002a9f64: eor      x16, x20, x16, ror #61
0x1002a9f68: add      x20, x22, x16
0x1002a9f6c: mov      x22, #0xe5ea
0x1002a9f70: movk     x22, #0xf4d5, lsl #16
0x1002a9f74: movk     x22, #0x4e4f, lsl #32
0x1002a9f78: movk     x22, #0xa31e, lsl #48
0x1002a9f7c: and      x22, x22, x20, lsl #1
0x1002a9f80: mov      x23, #0xf2f5
0x1002a9f84: movk     x23, #0xfa6a, lsl #16
0x1002a9f88: movk     x23, #0x2727, lsl #32
0x1002a9f8c: movk     x23, #0x518f, lsl #48
0x1002a9f90: sub      x20, x20, x22
0x1002a9f94: add      x20, x20, x23
0x1002a9f98: mov      x22, #0x96d9
0x1002a9f9c: movk     x22, #0x5ff7, lsl #16
0x1002a9fa0: movk     x22, #0x4a90, lsl #32
0x1002a9fa4: movk     x22, #0x177d, lsl #48
0x1002a9fa8: eor      x20, x20, x22
0x1002a9fac: eor      x16, x20, x16, ror #61
0x1002a9fb0: ror      x20, x20, #8
0x1002a9fb4: add      x20, x20, x16
0x1002a9fb8: mov      x22, #0xf947
0x1002a9fbc: movk     x22, #0x55fc, lsl #16
0x1002a9fc0: movk     x22, #0x9b96, lsl #32
0x1002a9fc4: movk     x22, #0x5054, lsl #48
0x1002a9fc8: orr      x22, x20, x22
0x1002a9fcc: orr      x20, x20, x11
0x1002a9fd0: sub      x20, x11, x20
0x1002a9fd4: add      x20, x20, x22
0x1002a9fd8: mov      x22, #0x9b53
0x1002a9fdc: movk     x22, #0x9400, lsl #16
0x1002a9fe0: movk     x22, #0x73ed, lsl #32
0x1002a9fe4: movk     x22, #0xf998, lsl #48
0x1002a9fe8: eor      x20, x20, x22
0x1002a9fec: eor      x16, x20, x16, ror #61
0x1002a9ff0: ror      x20, x20, #8
0x1002a9ff4: add      x16, x20, x16
0x1002a9ff8: eor      x16, x16, x12
0x1002a9ffc: ubfiz    x20, x6, #3, #3