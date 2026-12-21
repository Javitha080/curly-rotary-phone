## site-C callee (data+sig passthrough) @ 0x1001a7e88
0x1001a7e88: pacibsp  
0x1001a7e8c: sub      sp, sp, #0x90
0x1001a7e90: stp      x20, x19, [sp, #0x70]
0x1001a7e94: stp      x29, x30, [sp, #0x80]
0x1001a7e98: add      x29, sp, #0x80
0x1001a7e9c: mov      x19, x0
0x1001a7ea0: adrp     x8, #0x1003fb000
0x1001a7ea4: ldr      x8, [x8, #0x4a8]
0x1001a7ea8: ldr      x8, [x8]
0x1001a7eac: stur     x8, [x29, #-0x18]
0x1001a7eb0: mov      x9, #0x365d
0x1001a7eb4: movk     x9, #0x5bfd, lsl #16
0x1001a7eb8: movk     x9, #0x8d9c, lsl #32
0x1001a7ebc: movk     x9, #0xc9a, lsl #48
0x1001a7ec0: mov      w8, #0x893d
0x1001a7ec4: movk     w8, #0xda48, lsl #16
0x1001a7ec8: adrp     x10, #0x100400000
0x1001a7ecc: ldr      x12, [x10, #0xb48]
0x1001a7ed0: adrp     x11, #0x100400000
0x1001a7ed4: ldr      x13, [x11, #0xae0]
0x1001a7ed8: sub      x12, x13, x12
0x1001a7edc: add      x13, sp, #0x10
0x1001a7ee0: add      x12, x12, x13
0x1001a7ee4: sub      x13, x12, x9
0x1001a7ee8: mul      x13, x13, x8
0x1001a7eec: eor      x12, x12, x9
0x1001a7ef0: mul      x12, x12, x8
0x1001a7ef4: str      x13, [x10, #0xb48]
0x1001a7ef8: str      x12, [x11, #0xae0]
0x1001a7efc: mov      w12, #0x7ea8
0x1001a7f00: movk     w12, #0x2d6f, lsl #16
0x1001a7f04: orr      w12, w19, w12
0x1001a7f08: mov      x13, #0x8157
0x1001a7f0c: movk     x13, #0xd290, lsl #16
0x1001a7f10: movk     x13, #0x5f86, lsl #32
0x1001a7f14: movk     x13, #0x223c, lsl #48
0x1001a7f18: orr      w14, w19, w13
0x1001a7f1c: sub      w13, w13, w14
0x1001a7f20: add      w12, w13, w12
0x1001a7f24: mov      w13, #0xc555
0x1001a7f28: movk     w13, #0x93b1, lsl #16
0x1001a7f2c: eor      w12, w12, w13
0x1001a7f30: mov      w13, #0x87eb
0x1001a7f34: movk     w13, #0x1b72, lsl #16
0x1001a7f38: mul      w12, w12, w13
0x1001a7f3c: ldr      w13, [x0, #0x10]
0x1001a7f40: sub      w16, w13, w12
0x1001a7f44: ldr      x15, [x0, #8]
0x1001a7f48: ldp      x14, x13, [x0, #0x18]
0x1001a7f4c: ldr      w17, [x0, #4]
0x1001a7f50: sub      w12, w17, w12
0x1001a7f54: str      w12, [sp, #4]
0x1001a7f58: cmp      x15, #0
0x1001a7f5c: ccmp     x14, #0, #4, ne
0x1001a7f60: ccmp     x13, #0, #4, ne
0x1001a7f64: cset     w12, ne
0x1001a7f68: mov      w17, #0x39
0x1001a7f6c: mul      w12, w12, w17
0x1001a7f70: eor      w17, w12, w16
0x1001a7f74: adrp     x12, #0x1003e3000
0x1001a7f78: add      x12, x12, #0xfb0  ; ptr 0x1003e3fb0
0x1001a7f7c: ldr      x0, [x12, w17, sxtw #3]
0x1001a7f80: mov      x17, #0x94f
0x1001a7f84: braa     x0, x17
0x1001a7f88: add      w16, w16, #0xb1
0x1001a7f8c: add      x17, sp, #0x18
0x1001a7f90: mov      w0, #0x70ee
0x1001a7f94: movk     w0, #0x2b9c, lsl #16
0x1001a7f98: eor      w17, w17, w0
0x1001a7f9c: mov      w0, #0xb851
0x1001a7fa0: movk     w0, #0x6696, lsl #16
0x1001a7fa4: mul      w17, w17, w0
0x1001a7fa8: eor      w16, w16, w17
0x1001a7fac: add      x0, sp, #4
0x1001a7fb0: stp      x15, x0, [sp, #0x50]
0x1001a7fb4: mov      w15, #0xceaa
0x1001a7fb8: movk     w15, #0xf260, lsl #16
0x1001a7fbc: sub      w15, w15, w17
0x1001a7fc0: stp      w15, w16, [sp, #0x60]
0x1001a7fc4: mov      x15, #0xf282
0x1001a7fc8: movk     x15, #0xa7a0, lsl #16
0x1001a7fcc: movk     x15, #0x67e3, lsl #32
0x1001a7fd0: movk     x15, #0x2407, lsl #48
0x1001a7fd4: stp      x14, xzr, [sp, #0x18]
0x1001a7fd8: stp      x15, x13, [sp, #0x38]
0x1001a7fdc: stp      xzr, xzr, [sp, #0x28]
0x1001a7fe0: adrp     x13, #0x100400000
0x1001a7fe4: ldr      x13, [x13, #0xac0]
0x1001a7fe8: ldr      w10, [x10, #0xb48]
0x1001a7fec: ldr      w11, [x11, #0xae0]
0x1001a7ff0: add      w10, w11, w10
0x1001a7ff4: eor      w9, w10, w9
0x1001a7ff8: mul      w8, w9, w8
0x1001a7ffc: adrp     x9, #0x1003a3000
0x1001a8000: add      x9, x9, #0x480  ; ptr 0x1003a3480
0x1001a8004: add      x9, x9, w8, uxtb
0x1001a8008: ldrb     w9, [x9]
0x1001a800c: mov      w10, #0x72
0x1001a8010: eor      w9, w9, w10
0x1001a8014: adrp     x10, #0x1003a3000
0x1001a8018: add      x10, x10, #0x580  ; ptr 0x1003a3580
0x1001a801c: ldrb     w9, [x10, w9, uxtw]
0x1001a8020: str      x13, [sp, #8]
0x1001a8024: eor      w8, w8, w9
0x1001a8028: and      w8, w8, #0xff
0x1001a802c: add      w8, w8, #0x732
0x1001a8030: ldr      x8, [x12, w8, uxtw #3]
0x1001a8034: add      x0, sp, #0x18
0x1001a8038: add      x1, sp, #8
0x1001a803c: mov      x17, #0x8c0c
0x1001a8040: blraa    x8, x17
0x1001a8044: mov      x8, sp
0x1001a8048: ldr      x9, [sp, #8]
0x1001a804c: add      x8, x8, x9
0x1001a8050: mov      sp, x8
0x1001a8054: ldr      w8, [sp, #0x48]
0x1001a8058: b        #0x1001a8060  ; -> 0x1001a8060
0x1001a805c: mov      w8, #-0xa427
0x1001a8060: str      w8, [x19]
0x1001a8064: ldur     x8, [x29, #-0x18]
0x1001a8068: adrp     x9, #0x1003fb000
0x1001a806c: ldr      x9, [x9, #0x4a8]
0x1001a8070: ldr      x9, [x9]
0x1001a8074: cmp      x9, x8
0x1001a8078: b.ne     #0x1001a808c  ; -> 0x1001a808c
0x1001a807c: ldp      x29, x30, [sp, #0x80]
0x1001a8080: ldp      x20, x19, [sp, #0x70]
0x1001a8084: add      sp, sp, #0x90
0x1001a8088: retab    
0x1001a808c: bl       #0x10034e80c  ; -> 0x10034e80c
0x1001a8090: pacibsp  
0x1001a8094: stp      x28, x27, [sp, #-0x60]!
0x1001a8098: stp      x26, x25, [sp, #0x10]
0x1001a809c: stp      x24, x23, [sp, #0x20]
0x1001a80a0: stp      x22, x21, [sp, #0x30]
0x1001a80a4: stp      x20, x19, [sp, #0x40]
0x1001a80a8: stp      x29, x30, [sp, #0x50]
0x1001a80ac: sub      sp, sp, #0x4d0
0x1001a80b0: mov      x8, #0x10c2
0x1001a80b4: movk     x8, #0xf23c, lsl #16
0x1001a80b8: movk     x8, #0xa264, lsl #32
0x1001a80bc: movk     x8, #0xcb33, lsl #48
0x1001a80c0: orr      x9, x0, x8
0x1001a80c4: and      x8, x0, x8
0x1001a80c8: sub      x8, x9, x8
0x1001a80cc: mov      x9, #0x199b
0x1001a80d0: movk     x9, #0x24c, lsl #16
0x1001a80d4: movk     x9, #0x3ad5, lsl #32
0x1001a80d8: movk     x9, #0x7b07, lsl #48
0x1001a80dc: eor      x8, x8, x9
0x1001a80e0: mov      w9, #0x8035
0x1001a80e4: movk     w9, #0x8e41, lsl #16
0x1001a80e8: mul      x11, x8, x9
0x1001a80ec: ldr      w8, [x0, #0x28]
0x1001a80f0: eor      w10, w8, w11
0x1001a80f4: ldr      x8, [x0, #0x10]
0x1001a80f8: mov      x9, #0xad52
0x1001a80fc: movk     x9, #0x1e0a, lsl #16
0x1001a8100: movk     x9, #0xec01, lsl #32
0x1001a8104: movk     x9, #0x5d34, lsl #48
0x1001a8108: cmp      x8, x9
0x1001a810c: cset     w12, eq
0x1001a8110: sub      w9, w10, #0x1b1
0x1001a8114: eor      w12, w12, w9
0x1001a8118: and      w13, w12, #1
0x1001a811c: lsl      w13, w13, #1
0x1001a8120: bfi      w13, w12, #3, #1
0x1001a8124: eor      w10, w13, w10
0x1001a8128: adrp     x1, #0x1003e3000
0x1001a812c: add      x1, x1, #0xfb0  ; ptr 0x1003e3fb0
0x1001a8130: ldr      x10, [x1, w10, sxtw #3]
0x1001a8134: mov      w14, #-0xa794
0x1001a8138: mov      x17, #0x94f
0x1001a813c: braa     x10, x17
0x1001a8140: ldr      w10, [x0, #0x30]
0x1001a8144: eor      w10, w10, w11
0x1001a8148: add      w12, w9, #0x62e
0x1001a814c: mov      w13, #0x372
0x1001a8150: movk     w13, #0x64e6, lsl #16
0x1001a8154: cmp      w10, w13
0x1001a8158: cset     w10, eq
0x1001a815c: add      w13, w9, #0x638
0x1001a8160: eor      w13, w12, w13
0x1001a8164: mul      w10, w10, w13
0x1001a8168: eor      w9, w10, w9
0x1001a816c: ldr      x9, [x1, w9, sxtw #3]
0x1001a8170: mov      w14, #-0xa793
0x1001a8174: mov      x17, #0x7de1
0x1001a8178: braa     x9, x17
0x1001a817c: ldp      x16, x10, [x0]
0x1001a8180: mov      w9, #0x1083
0x1001a8184: movk     w9, #0x6570, lsl #16
0x1001a8188: add      w13, w12, w9
0x1001a818c: mov      w14, #0xe84d
0x1001a8190: movk     w14, #0x9a8f, lsl #16
0x1001a8194: add      w9, w13, w14
0x1001a8198: mov      w15, #0x102
0x1001a819c: orr      w9, w9, w15
0x1001a81a0: mov      w15, #0x2b2
0x1001a81a4: orr      w14, w14, w15
0x1001a81a8: and      w13, w13, w14
0x1001a81ac: str      x16, [sp, #0x98]
0x1001a81b0: cmp      x16, #0
0x1001a81b4: mov      x14, #0xa67c
0x1001a81b8: movk     x14, #0x3442, lsl #16
0x1001a81bc: movk     x14, #0xbb83, lsl #32
0x1001a81c0: movk     x14, #0x545e, lsl #48
0x1001a81c4: ccmp     x10, x14, #4, ne
0x1001a81c8: cset     w14, ne
0x1001a81cc: mov      w15, #-0x363
0x1001a81d0: eor      w15, w9, w15
0x1001a81d4: add      w13, w15, w13
0x1001a81d8: mul      w13, w14, w13
0x1001a81dc: eor      w12, w13, w12
0x1001a81e0: ldr      x12, [x1, w12, sxtw #3]
0x1001a81e4: mov      w14, #-0xa794
0x1001a81e8: mov      x17, #0x4a7d
0x1001a81ec: braa     x12, x17
0x1001a81f0: ldr      w12, [x0, #0x1c]
0x1001a81f4: add      w2, w12, w11
0x1001a81f8: ldr      w12, [x0, #0x2c]
0x1001a81fc: eor      w12, w12, w11
0x1001a8200: mov      w13, #0x8a4d
0x1001a8204: movk     w13, #0xfec6, lsl #16
0x1001a8208: eor      w13, w9, w13
0x1001a820c: add      w13, w2, w13
0x1001a8210: eor      w13, w13, w12
0x1001a8214: mov      w14, #0xa61e
0x1001a8218: movk     w14, #0x5f30, lsl #16
0x1001a821c: cmp      w13, w14
0x1001a8220: cset     w13, eq
0x1001a8224: mov      w14, #0x3ee
0x1001a8228: mul      w13, w13, w14
0x1001a822c: eor      w13, w13, w9
0x1001a8230: ldr      x13, [x1, w13, sxtw #3]
0x1001a8234: mov      w14, #-0xa793
0x1001a8238: mov      x17, #0x7de1
0x1001a823c: braa     x13, x17
0x1001a8240: ldr      w13, [x0, #0x18]
0x1001a8244: sub      w13, w13, w11
0x1001a8248: mov      w14, #0x140
0x1001a824c: eor      w14, w9, w14
0x1001a8250: mov      w15, #0xfc
0x1001a8254: sub      w16, w9, #0x134
0x1001a8258: and      w12, w16, w12
0x1001a825c: mov      w16, #-0x2e6
0x1001a8260: madd     w14, w14, w15, w16
0x1001a8264: mov      w15, #0x15d9
0x1001a8268: movk     w15, #0x121d, lsl #16
0x1001a826c: cmp      w13, w15
0x1001a8270: ccmp     w12, w14, #0, eq
0x1001a8274: cset     w12, eq
0x1001a8278: mov      w13, #0x6c0
0x1001a827c: mul      w12, w12, w13
0x1001a8280: eor      w12, w12, w9
0x1001a8284: ldr      x12, [x1, w12, sxtw #3]
0x1001a8288: mov      w14, #-0xa793
0x1001a828c: mov      x17, #0x7de1
0x1001a8290: braa     x12, x17
0x1001a8294: add      w12, w9, #0x24b
0x1001a8298: str      w2, [sp, #0x4c8]
0x1001a829c: mov      w2, #0xbbfe
0x1001a82a0: movk     w2, #0xb72f, lsl #16
0x1001a82a4: mov      w3, #0xbcd8
0x1001a82a8: movk     w3, #0xc1, lsl #16
0x1001a82ac: mov      w4, #0xeffe
0x1001a82b0: movk     w4, #0x14, lsl #16
0x1001a82b4: mov      w5, #0x73ee
0x1001a82b8: movk     w5, #0x11, lsl #16
0x1001a82bc: mov      w6, #0xd6fe
0x1001a82c0: movk     w6, #0xb, lsl #16
0x1001a82c4: ldrb     w9, [x0, #0x38]
0x1001a82c8: mov      w13, #0x7bb
0x1001a82cc: sub      w9, w9, w11
0x1001a82d0: str      w9, [sp, #0x1f4]
0x1001a82d4: eor      w27, w12, w13
0x1001a82d8: str      w27, [sp, #0x4b0]
0x1001a82dc: mov      w7, #0x100
0x1001a82e0: str      x0, [sp, #0x90]
0x1001a82e4: ldr      x12, [x0, #0x20]
0x1001a82e8: ldrb     w11, [x12, #1]
0x1001a82ec: cmp      w11, #0x52
0x1001a82f0: csel     w13, w7, wzr, lo
0x1001a82f4: mov      w9, #0x1bce
0x1001a82f8: orr      w13, w11, w13
0x1001a82fc: mov      w14, #0xa252
0x1001a8300: movk     w14, #0x31bc, lsl #16
0x1001a8304: mov      w11, #0xf036
0x1001a8308: movk     w11, #0x16f5, lsl #16
0x1001a830c: add      w13, w13, w14
0x1001a8310: mov      x14, #0x52ae
0x1001a8314: movk     x14, #0xe1f5, lsl #16
0x1001a8318: movk     x14, #0x13fe, lsl #32
0x1001a831c: movk     x14, #0xa2cb, lsl #48
0x1001a8320: lsl      w15, w13, #1
0x1001a8324: add      x19, x8, x14
0x1001a8328: add      w14, w15, #0xd20
0x1001a832c: mov      w15, #0x1014
0x1001a8330: adrp     x20, #0x10038a000
0x1001a8334: add      x20, x20, #0xa20  ; ptr 0x10038aa20
0x1001a8338: and      w14, w14, w15
0x1001a833c: ldrb     w15, [x12]
0x1001a8340: sub      w13, w13, w14
0x1001a8344: cmp      w15, #0x52
0x1001a8348: mov      w14, #0xae9a
0x1001a834c: movk     w14, #0x38d2, lsl #16
0x1001a8350: csel     w16, w7, wzr, lo
0x1001a8354: add      w13, w13, w14
0x1001a8358: orr      w14, w15, w16
0x1001a835c: and      w15, w13, #0xff
0x1001a8360: mov      w16, #0x489b
0x1001a8364: movk     w16, #0x3f58, lsl #16
0x1001a8368: eor      w15, w15, #0xfc
0x1001a836c: add      w14, w14, w16
0x1001a8370: mov      w21, #0x1bba
0x1001a8374: lsl      w16, w14, #1
0x1001a8378: mul      w17, w15, w21
0x1001a837c: add      w16, w16, #0x8e
0x1001a8380: mov      w0, #0x13ee
0x1001a8384: add      w1, w6, #0x6fa
0x1001a8388: and      w16, w16, w0
0x1001a838c: and      w17, w17, w1
0x1001a8390: sub      w14, w14, w16
0x1001a8394: mov      w22, #0xddd
0x1001a8398: mov      w16, #0xda3e
0x1001a839c: movk     w16, #0x18d7, lsl #16
0x1001a83a0: mul      w15, w15, w22
0x1001a83a4: add      w14, w14, w16
0x1001a83a8: mov      w16, #0xeefc
0x1001a83ac: movk     w16, #0x7fb5, lsl #16
0x1001a83b0: and      w0, w14, #0xff
0x1001a83b4: eor      w15, w15, w16
0x1001a83b8: eor      w16, w0, #1
0x1001a83bc: add      w15, w17, w15
0x1001a83c0: mul      w17, w16, w21
0x1001a83c4: add      w0, w4, #0xc00
0x1001a83c8: mov      w1, #0x1104
0x1001a83cc: movk     w1, #0x804a, lsl #16
0x1001a83d0: and      w17, w17, w0
0x1001a83d4: add      w15, w15, w1
0x1001a83d8: mul      w16, w16, w22
0x1001a83dc: mov      w0, #0x7dff
0x1001a83e0: movk     w0, #0x7f1a, lsl #16
0x1001a83e4: mov      w4, #0x1e53
0x1001a83e8: movk     w4, #0x7f41, lsl #16
0x1001a83ec: eor      w16, w16, w0
0x1001a83f0: umull    x0, w15, w4
0x1001a83f4: add      w16, w17, w16
0x1001a83f8: lsr      x17, x0, #0x2f
0x1001a83fc: mov      w0, #0x8201
0x1001a8400: movk     w0, #0x80e5, lsl #16
0x1001a8404: add      w16, w16, w0
0x1001a8408: mov      w23, #0x180
0x1001a840c: movk     w23, #1, lsl #16
0x1001a8410: umull    x0, w16, w4
0x1001a8414: lsr      x0, x0, #0x2f
0x1001a8418: msub     w15, w17, w23, w15
0x1001a841c: ldrb     w15, [x20, w15, uxtw]
0x1001a8420: sub      w15, w15, #0x1e
0x1001a8424: msub     w16, w0, w23, w16
0x1001a8428: and      w17, w15, #0xff
0x1001a842c: ldrb     w16, [x20, w16, uxtw]
0x1001a8430: mov      w0, #0x128
0x1001a8434: sub      w16, w16, #0x1e
0x1001a8438: and      w15, w0, w15, lsl #1
0x1001a843c: and      w0, w16, #0xff
0x1001a8440: sub      w15, w17, w15
0x1001a8444: mov      w17, #0x9c94
0x1001a8448: movk     w17, #0xa51a, lsl #16
0x1001a844c: mov      w24, #0x94
0x1001a8450: add      w15, w15, w17
0x1001a8454: and      w16, w24, w16, lsl #1
0x1001a8458: eor      w15, w15, w17
0x1001a845c: sub      w16, w0, w16
0x1001a8460: mov      w25, #0xb00
0x1001a8464: mov      w17, #0x934a
0x1001a8468: movk     w17, #0xf2ac, lsl #16
0x1001a846c: and      w13, w13, w25
0x1001a8470: add      w16, w16, w17
0x1001a8474: eor      w13, w13, #0x800
0x1001a8478: eor      w17, w16, w17
0x1001a847c: orr      w13, w15, w13
0x1001a8480: and      w14, w14, w25
0x1001a8484: mov      w0, #0x900
0x1001a8488: mov      w15, #0x18cd
0x1001a848c: movk     w15, #0x3e07, lsl #16
0x1001a8490: eor      w14, w14, w0
0x1001a8494: add      w0, w13, w15
0x1001a8498: orr      w14, w17, w14
0x1001a849c: mov      w17, #0x365a
0x1001a84a0: movk     w17, #0xb758, lsl #16
0x1001a84a4: mov      w1, #0x166e
0x1001a84a8: and      w1, w14, w1
0x1001a84ac: add      w14, w14, w17
0x1001a84b0: and      w16, w16, #4
0x1001a84b4: eor      w16, w1, w16
0x1001a84b8: mov      w1, #0x31fa
0x1001a84bc: movk     w1, #0x7c0e, lsl #16
0x1001a84c0: and      w13, w1, w13, lsl #1
0x1001a84c4: sub      w14, w14, w16, lsl #1
0x1001a84c8: sub      w13, w0, w13
0x1001a84cc: add      w14, w14, #0x10
0x1001a84d0: add      w13, w13, #0x30
0x1001a84d4: eor      w14, w14, w17
0x1001a84d8: eor      w13, w13, w15
0x1001a84dc: mov      w15, #0xff86
0x1001a84e0: movk     w15, #0xb7cb, lsl #16
0x1001a84e4: mov      x16, #0xffc3
0x1001a84e8: movk     x16, #0xdbe5, lsl #16
0x1001a84ec: movk     x16, #0x69b3, lsl #32
0x1001a84f0: movk     x16, #0x3ff7, lsl #48
0x1001a84f4: eor      x16, x13, x16
0x1001a84f8: and      x13, x15, x13, lsl #1
0x1001a84fc: mov      x15, #0xfdff
0x1001a8500: movk     x15, #0xdbbd, lsl #16
0x1001a8504: movk     x15, #0xcffb, lsl #32
0x1001a8508: movk     x15, #0x1afe, lsl #48
0x1001a850c: add      x13, x16, x13
0x1001a8510: eor      x15, x14, x15
0x1001a8514: add      x13, x19, x13, lsl #2
0x1001a8518: add      x16, x2, #0x4c4, lsl #12
0x1001a851c: mov      x17, #0xf4
0x1001a8520: movk     x17, #0x9068, lsl #16
0x1001a8524: movk     x17, #0x5930, lsl #32
0x1001a8528: movk     x17, #0x22, lsl #48
0x1001a852c: and      x14, x16, x14, lsl #1
0x1001a8530: add      x13, x13, x17
0x1001a8534: add      x14, x15, x14
0x1001a8538: ldr      w13, [x13]
0x1001a853c: add      x14, x19, x14, lsl #2
0x1001a8540: lsl      w15, w13, #0x10
0x1001a8544: mov      x16, #0x804
0x1001a8548: movk     x16, #0x9108, lsl #16
0x1001a854c: movk     x16, #0xc010, lsl #32
0x1001a8550: movk     x16, #0x9404, lsl #48
0x1001a8554: eor      w15, w15, #0x1c0000
0x1001a8558: add      x14, x14, x16
0x1001a855c: add      w15, w15, w3
0x1001a8560: ldr      w14, [x14]
0x1001a8564: lsl      w13, w13, #0x11
0x1001a8568: lsl      w14, w14, #0x18
0x1001a856c: and      w13, w13, #0xff83ffff
0x1001a8570: eor      w14, w14, #0x1c000000
0x1001a8574: sub      w13, w15, w13
0x1001a8578: lsl      w15, w14, #1
0x1001a857c: add      w13, w13, #0xf8a
0x1001a8580: and      w15, w15, #0xe3ffffff
0x1001a8584: and      w13, w13, #0xff0000
0x1001a8588: sub      w14, w14, w15
0x1001a858c: ldrb     w15, [x12, #2]
0x1001a8590: mov      w16, #0xbeae
0x1001a8594: movk     w16, #0xf146, lsl #16
0x1001a8598: cmp      w15, #0x52
0x1001a859c: add      w14, w14, w16
0x1001a85a0: csel     w17, w7, wzr, lo
0x1001a85a4: eor      w14, w14, w16
0x1001a85a8: orr      w15, w15, w17
0x1001a85ac: orr      w13, w13, w14
0x1001a85b0: mov      w16, #0xc10000
0x1001a85b4: mov      w14, #0xafb
0x1001a85b8: movk     w14, #0x3531, lsl #16
0x1001a85bc: eor      w13, w13, w16
0x1001a85c0: add      w14, w15, w14
0x1001a85c4: and      w11, w11, w13, lsl #1
0x1001a85c8: add      w15, w9, w14, lsl #1
0x1001a85cc: sub      w9, w13, w11
0x1001a85d0: mov      w11, #0x1152
0x1001a85d4: and      w11, w15, w11
0x1001a85d8: sub      w11, w14, w11
0x1001a85dc: mov      w13, #0x4690
0x1001a85e0: movk     w13, #0xbcc7, lsl #16
0x1001a85e4: ldrb     w14, [x12, #3]
0x1001a85e8: add      w13, w11, w13
0x1001a85ec: cmp      w14, #0x52
0x1001a85f0: and      w11, w13, #0xff
0x1001a85f4: csel     w15, w7, wzr, lo
0x1001a85f8: mov      w16, #0x5f
0x1001a85fc: orr      w14, w14, w15
0x1001a8600: eor      w11, w11, w16
0x1001a8604: mov      w15, #0xc097
0x1001a8608: movk     w15, #0x564b, lsl #16
0x1001a860c: mul      w16, w11, w21
0x1001a8610: add      w14, w14, w15
0x1001a8614: add      w15, w5, #0x986
0x1001a8618: lsl      w17, w14, #1
0x1001a861c: and      w15, w16, w15
0x1001a8620: add      w16, w17, #0x96
0x1001a8624: mul      w11, w11, w22
0x1001a8628: mov      w17, #0xbeba
0x1001a862c: movk     w17, #0x7fe8, lsl #16
0x1001a8630: eor      w11, w11, w17
0x1001a8634: mov      w17, #0xbea
0x1001a8638: and      w16, w16, w17
0x1001a863c: mov      w17, #0xb9ae
0x1001a8640: movk     w17, #0x1f, lsl #16
0x1001a8644: add      w15, w15, w11
0x1001a8648: sub      w11, w14, w16
0x1001a864c: mov      w14, #0xbe40
0x1001a8650: movk     w14, #0x8eae, lsl #16
0x1001a8654: mov      w16, #0x4146
0x1001a8658: movk     w16, #0x8017, lsl #16
0x1001a865c: add      w11, w11, w14
0x1001a8660: add      w14, w15, w16
0x1001a8664: and      w15, w11, #0xff
0x1001a8668: eor      w15, w15, #3
0x1001a866c: mul      w16, w15, w21
0x1001a8670: add      w17, w17, #0x648
0x1001a8674: and      w16, w16, w17
0x1001a8678: umull    x17, w14, w4
0x1001a867c: lsr      x17, x17, #0x2f
0x1001a8680: msub     w14, w17, w23, w14
0x1001a8684: mul      w15, w15, w22
0x1001a8688: mov      w17, #0xdffb
0x1001a868c: movk     w17, #0x77ff, lsl #16
0x1001a8690: eor      w15, w15, w17
0x1001a8694: ldrb     w14, [x20, w14, uxtw]
0x1001a8698: sub      w14, w14, #0x1e
0x1001a869c: add      w15, w16, w15
0x1001a86a0: mov      w16, #0x2005
0x1001a86a4: movk     w16, #0x8800, lsl #16
0x1001a86a8: add      w15, w15, w16
0x1001a86ac: and      w16, w14, #0xff
0x1001a86b0: mov      w17, #0x48
0x1001a86b4: and      w14, w17, w14, lsl #1
0x1001a86b8: sub      w14, w16, w14
0x1001a86bc: umull    x16, w15, w4
0x1001a86c0: lsr      x16, x16, #0x2f
0x1001a86c4: msub     w15, w16, w23, w15
0x1001a86c8: mov      w16, #0xac24
0x1001a86cc: movk     w16, #0xa498, lsl #16
0x1001a86d0: add      w14, w14, w16
0x1001a86d4: eor      w16, w14, w16
0x1001a86d8: and      w13, w13, w25
0x1001a86dc: eor      w13, w13, #0x800
0x1001a86e0: orr      w13, w16, w13
0x1001a86e4: mov      w3, #0xa
0x1001a86e8: and      w14, w14, w3
0x1001a86ec: mov      w16, #0x37e
0x1001a86f0: and      w16, w13, w16
0x1001a86f4: eor      w14, w16, w14
0x1001a86f8: mov      w16, #0xd344
0x1001a86fc: movk     w16, #0xd0eb, lsl #16
0x1001a8700: add      w13, w13, w16
0x1001a8704: sub      w13, w13, w14, lsl #1
0x1001a8708: ldrb     w14, [x20, w15, uxtw]
0x1001a870c: sub      w14, w14, #0x1e
0x1001a8710: and      w15, w14, #0xff
0x1001a8714: mov      w17, #0x1f2
0x1001a8718: and      w14, w17, w14, lsl #1
0x1001a871c: sub      w14, w15, w14
0x1001a8720: add      w13, w13, #0x30
0x1001a8724: eor      w13, w13, w16
0x1001a8728: mov      x15, #0xfbef
0x1001a872c: movk     x15, #0xfaf7, lsl #16
0x1001a8730: movk     x15, #0xdebe, lsl #32
0x1001a8734: movk     x15, #0x2bdb, lsl #48
0x1001a8738: eor      x15, x13, x15
0x1001a873c: mov      w16, #0xf7de
0x1001a8740: movk     w16, #0xf5ef, lsl #16
0x1001a8744: and      x13, x16, x13, lsl #1
0x1001a8748: add      x13, x15, x13
0x1001a874c: mov      w15, #0x92f9
0x1001a8750: movk     w15, #0x7d38, lsl #16
0x1001a8754: add      w14, w14, w15
0x1001a8758: eor      w15, w14, w15
0x1001a875c: and      w11, w11, w25
0x1001a8760: eor      w11, w11, #0x100
0x1001a8764: orr      w11, w15, w11
0x1001a8768: add      x13, x19, x13, lsl #2
0x1001a876c: mov      x15, #0x1044
0x1001a8770: movk     x15, #0x1420, lsl #16
0x1001a8774: movk     x15, #0x8504, lsl #32
0x1001a8778: movk     x15, #0x5090, lsl #48
0x1001a877c: add      x13, x13, x15
0x1001a8780: mov      w15, #0xa5e
0x1001a8784: and      w15, w11, w15
0x1001a8788: and      w14, w14, #2
0x1001a878c: eor      w14, w15, w14
0x1001a8790: ldr      w13, [x13]
0x1001a8794: mov      w5, #0x1c00
0x1001a8798: movk     w5, #0x63bc, lsl #16
0x1001a879c: eor      w13, w5, w13, lsl #8
0x1001a87a0: mov      w15, #0x1a00
0x1001a87a4: and      w15, w15, w13, lsl #1
0x1001a87a8: sub      w13, w13, w15
0x1001a87ac: sub      w11, w11, w14, lsl #1
0x1001a87b0: mov      w14, #0x4a5c
0x1001a87b4: movk     w14, #0x8ec4, lsl #16
0x1001a87b8: add      w11, w11, w14
0x1001a87bc: add      w14, w14, #0x10
0x1001a87c0: eor      w11, w11, w14
0x1001a87c4: mov      w14, #0xf80b
0x1001a87c8: movk     w14, #0xb7a, lsl #16
0x1001a87cc: add      w9, w9, w14
0x1001a87d0: eor      w14, w9, w14
0x1001a87d4: add      w13, w13, #0xd9b
0x1001a87d8: and      w13, w13, #0xff00
0x1001a87dc: mov      w15, #0xd00
0x1001a87e0: eor      w13, w13, w15
0x1001a87e4: orr      w13, w14, w13