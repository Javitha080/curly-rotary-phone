# site-C div-0x94f targets
## target 0x1001a7f88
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
0x1001a8040: blraa    x8, x17  ; *** PAC ***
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
0x1001a808c: bl       #0x10034e80c  ; -> ___stack_chk_fail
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
0x1001a813c: braa     x10, x17  ; *** PAC ***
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
## target 0x1001a805c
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
0x1001a808c: bl       #0x10034e80c  ; -> ___stack_chk_fail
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
0x1001a813c: braa     x10, x17  ; *** PAC ***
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
0x1001a8178: braa     x9, x17  ; *** PAC ***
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
0x1001a81ec: braa     x12, x17  ; *** PAC ***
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
## target 0x1001a8140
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
0x1001a8178: braa     x9, x17  ; *** PAC ***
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
0x1001a81ec: braa     x12, x17  ; *** PAC ***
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
0x1001a823c: braa     x13, x17  ; *** PAC ***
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
0x1001a8290: braa     x12, x17  ; *** PAC ***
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
## target 0x1001ef894
0x1001ef894: str      w14, [x0, #0x34]
0x1001ef898: add      sp, sp, #0x4d0
0x1001ef89c: ldp      x29, x30, [sp, #0x50]
0x1001ef8a0: ldp      x20, x19, [sp, #0x40]
0x1001ef8a4: ldp      x22, x21, [sp, #0x30]
0x1001ef8a8: ldp      x24, x23, [sp, #0x20]
0x1001ef8ac: ldp      x26, x25, [sp, #0x10]
0x1001ef8b0: ldp      x28, x27, [sp], #0x60
0x1001ef8b4: retab    
0x1001ef8b8: pacibsp  
0x1001ef8bc: sub      sp, sp, #0x120
0x1001ef8c0: stp      x28, x27, [sp, #0xc0]
0x1001ef8c4: stp      x26, x25, [sp, #0xd0]
0x1001ef8c8: stp      x24, x23, [sp, #0xe0]
0x1001ef8cc: stp      x22, x21, [sp, #0xf0]
0x1001ef8d0: stp      x20, x19, [sp, #0x100]
0x1001ef8d4: stp      x29, x30, [sp, #0x110]
0x1001ef8d8: add      x29, sp, #0x110
0x1001ef8dc: mov      x19, x0
0x1001ef8e0: add      x8, sp, #0x60
0x1001ef8e4: adrp     x9, #0x1003fb000
0x1001ef8e8: ldr      x9, [x9, #0x4a8]
0x1001ef8ec: ldr      x9, [x9]
0x1001ef8f0: stur     x9, [x29, #-0x60]
0x1001ef8f4: mov      x21, #0x365d
0x1001ef8f8: movk     x21, #0x5bfd, lsl #16
0x1001ef8fc: movk     x21, #0x8d9c, lsl #32
0x1001ef900: movk     x21, #0xc9a, lsl #48
0x1001ef904: mov      w20, #0x893d
0x1001ef908: movk     w20, #0xda48, lsl #16
0x1001ef90c: adrp     x23, #0x100400000
0x1001ef910: ldr      x9, [x23, #0xb20]
0x1001ef914: adrp     x22, #0x100400000
0x1001ef918: ldr      x10, [x22, #0xae0]
0x1001ef91c: sub      x9, x10, x9
0x1001ef920: add      x10, sp, #0x58
0x1001ef924: sub      x9, x9, x10
0x1001ef928: madd     x10, x9, x20, x21
0x1001ef92c: eor      x9, x9, x21
0x1001ef930: mul      x9, x9, x20
0x1001ef934: str      x10, [x23, #0xb20]
0x1001ef938: str      x9, [x22, #0xae0]
0x1001ef93c: mov      w9, #0xa13a
0x1001ef940: movk     w9, #0x8767, lsl #16
0x1001ef944: orr      w9, w19, w9
0x1001ef948: mov      w10, #0x5ec5
0x1001ef94c: movk     w10, #0x7898, lsl #16
0x1001ef950: orn      w10, w10, w19
0x1001ef954: add      w9, w9, w10
0x1001ef958: mov      w10, #-2
0x1001ef95c: sub      w9, w10, w9
0x1001ef960: mov      w10, #0xd829
0x1001ef964: movk     w10, #0xdb05, lsl #16
0x1001ef968: eor      w9, w9, w10
0x1001ef96c: mov      w10, #0x9ddb
0x1001ef970: movk     w10, #0x45f3, lsl #16
0x1001ef974: mul      w9, w9, w10
0x1001ef978: ldr      w10, [x0]
0x1001ef97c: eor      w10, w10, w9
0x1001ef980: ldr      x12, [x0, #8]
0x1001ef984: ldp      x25, x24, [x12, #0x10]
0x1001ef988: ldp      w11, w9, [x12, #0x20]
0x1001ef98c: ldp      x13, x26, [x12]
0x1001ef990: mov      x17, #0xf8af
0x1001ef994: braa     x13, x17  ; *** PAC ***
0x1001ef998: mov      w8, #0xedb8
0x1001ef99c: movk     w8, #0xc208, lsl #16
0x1001ef9a0: add      w8, w10, w8
0x1001ef9a4: sub      w28, w8, #0x290
0x1001ef9a8: sub      w8, w8, #0x14f
0x1001ef9ac: cmp      x26, #0
0x1001ef9b0: ccmp     x25, #0, #4, ne
0x1001ef9b4: ccmp     x24, #0, #4, ne
0x1001ef9b8: cset     w9, eq
0x1001ef9bc: mov      w10, #-0xa427
0x1001ef9c0: str      w10, [sp, #0xc]
0x1001ef9c4: eor      w9, w9, w28
0x1001ef9c8: and      w9, w9, #1
0x1001ef9cc: mov      w10, #0xb7
0x1001ef9d0: mul      w9, w9, w10
0x1001ef9d4: eor      w8, w9, w8
0x1001ef9d8: adrp     x27, #0x1003e3000
0x1001ef9dc: add      x27, x27, #0xfb0  ; ptr 0x1003e3fb0
0x1001ef9e0: ldr      x8, [x27, w8, sxtw #3]
0x1001ef9e4: mov      x17, #0xc7c0
0x1001ef9e8: braa     x8, x17  ; *** PAC ***
0x1001ef9ec: mov      w8, #0x1043
0x1001ef9f0: movk     w8, #0x3df7, lsl #16
0x1001ef9f4: add      w8, w8, #0x6e5
0x1001ef9f8: ldr      w9, [x23, #0xb20]
0x1001ef9fc: ldr      w10, [x22, #0xae0]
0x1001efa00: eor      w9, w9, w21
0x1001efa04: eor      w9, w9, w10
0x1001efa08: mul      w9, w9, w20
0x1001efa0c: adrp     x10, #0x1003a3000
0x1001efa10: add      x10, x10, #0xa80  ; ptr 0x1003a3a80
0x1001efa14: add      x10, x10, w9, uxtb
0x1001efa18: ldrb     w10, [x10]
0x1001efa1c: mov      w11, #0xeb
0x1001efa20: eor      w10, w10, w11
0x1001efa24: adrp     x11, #0x1003a3000
0x1001efa28: add      x11, x11, #0xb80  ; ptr 0x1003a3b80
0x1001efa2c: ldrb     w10, [x11, w10, uxtw]
0x1001efa30: eor      w8, w28, w8
0x1001efa34: str      w8, [sp, #8]
0x1001efa38: eor      w8, w9, w10
0x1001efa3c: and      w8, w8, #0xff
0x1001efa40: add      w8, w8, #0x786
0x1001efa44: ldr      x8, [x27, w8, uxtw #3]
0x1001efa48: adrp     x0, #0x10037d000
0x1001efa4c: add      x0, x0, #0xc50  ; ptr 0x10037dc50
0x1001efa50: mov      x17, #0xd16
0x1001efa54: blraa    x8, x17  ; *** PAC ***
0x1001efa58: add      x8, sp, #0x60
0x1001efa5c: mov      w9, #0x4e60
0x1001efa60: movk     w9, #0x235a, lsl #16
0x1001efa64: and      w9, w8, w9
0x1001efa68: lsl      w9, w9, #1
0x1001efa6c: sub      w8, w9, w8
0x1001efa70: mov      w9, #0xb19a
## target 0x1002aa74c
0x1002aa74c: add      w8, w22, #0x53
0x1002aa750: mov      w10, #0x85
0x1002aa754: orr      w8, w8, w10
0x1002aa758: str      w9, [sp, #0x468]
0x1002aa75c: mov      w11, #0x7c72
0x1002aa760: adrp     x27, #0x1003e3000
0x1002aa764: add      x27, x27, #0xfb0  ; ptr 0x1003e3fb0
0x1002aa768: b        #0x1002aa0a0  ; -> 0x1002aa0a0
0x1002aa76c: mov      x21, #0x1bd7
0x1002aa770: movk     x21, #0xe464, lsl #16
0x1002aa774: movk     x21, #0x90d3, lsl #32
0x1002aa778: movk     x21, #0xd5de, lsl #48
0x1002aa77c: mov      x11, #0x6db0
0x1002aa780: movk     x11, #0x9100, lsl #16
0x1002aa784: movk     x11, #0x4b10, lsl #32
0x1002aa788: movk     x11, #0x681a, lsl #48
0x1002aa78c: mov      x12, #0x446f
0x1002aa790: movk     x12, #0x1b88, lsl #16
0x1002aa794: movk     x12, #0x4c5e, lsl #32
0x1002aa798: movk     x12, #0x657d, lsl #48
0x1002aa79c: mov      x13, #0x642c
0x1002aa7a0: movk     x13, #0xa59d, lsl #16
0x1002aa7a4: movk     x13, #0x6db7, lsl #32
0x1002aa7a8: movk     x13, #0x46f2, lsl #48
0x1002aa7ac: mov      x14, #0x5c35
0x1002aa7b0: movk     x14, #0x8b51, lsl #16
0x1002aa7b4: movk     x14, #0xfce, lsl #32
0x1002aa7b8: movk     x14, #0x3470, lsl #48
0x1002aa7bc: mov      w15, #0x6ef4
0x1002aa7c0: movk     w15, #0x8025, lsl #16
0x1002aa7c4: sub      w8, w19, #0x77
0x1002aa7c8: mov      w9, #0x50
0x1002aa7cc: orr      w1, w8, w9
0x1002aa7d0: adrp     x8, #0x100400000
0x1002aa7d4: ldr      w8, [x8, #0xed0]
0x1002aa7d8: mov      w9, #-0x2f8
0x1002aa7dc: eor      w9, w1, w9
0x1002aa7e0: and      w2, w9, w8
0x1002aa7e4: orr      x3, x11, #1
0x1002aa7e8: mov      x4, #0x1e2d
0x1002aa7ec: movk     x4, #0x1a9, lsl #16
0x1002aa7f0: movk     x4, #0x5527, lsl #32
0x1002aa7f4: movk     x4, #0x20d8, lsl #48
0x1002aa7f8: mov      x5, #0x6c09
0x1002aa7fc: movk     x5, #0xa0a7, lsl #16
0x1002aa800: movk     x5, #0xbcf8, lsl #32
0x1002aa804: movk     x5, #0x1e80, lsl #48
0x1002aa808: mov      x6, #0xe1d3
0x1002aa80c: movk     x6, #0xfe56, lsl #16
0x1002aa810: movk     x6, #0xaad8, lsl #32
0x1002aa814: movk     x6, #0xdf27, lsl #48
0x1002aa818: mov      x7, #0x93f7
0x1002aa81c: movk     x7, #0x5f58, lsl #16
0x1002aa820: movk     x7, #0x4307, lsl #32
0x1002aa824: movk     x7, #0xe17f, lsl #48
0x1002aa828: adrp     x19, #0x100401000
0x1002aa82c: mov      x20, #0x46be
0x1002aa830: movk     x20, #0x2778, lsl #16
0x1002aa834: movk     x20, #0x3614, lsl #32
0x1002aa838: movk     x20, #0x901b, lsl #48
0x1002aa83c: mov      x23, #0x235f
0x1002aa840: movk     x23, #0x13bc, lsl #16
0x1002aa844: movk     x23, #0x9b0a, lsl #32
0x1002aa848: movk     x23, #0x480d, lsl #48
0x1002aa84c: mov      x25, #0xf731
0x1002aa850: movk     x25, #0xbcbf, lsl #16
0x1002aa854: movk     x25, #0xf257, lsl #32
0x1002aa858: movk     x25, #0xb2ad, lsl #48
0x1002aa85c: mov      x27, #0xb130
0x1002aa860: movk     x27, #0xae53, lsl #16
0x1002aa864: movk     x27, #0x4ac0, lsl #32
0x1002aa868: movk     x27, #0xf5ee, lsl #48
0x1002aa86c: mov      x28, #0x2767
0x1002aa870: movk     x28, #0xa8d6, lsl #16
0x1002aa874: movk     x28, #0xda9f, lsl #32
0x1002aa878: movk     x28, #0x8508, lsl #48
0x1002aa87c: mov      x30, #0x736a
0x1002aa880: movk     x30, #0xa147, lsl #16
0x1002aa884: movk     x30, #0x2e3f, lsl #32
0x1002aa888: movk     x30, #0x9aff, lsl #48
0x1002aa88c: mov      w8, #0x1e7
0x1002aa890: mov      w9, #0
0x1002aa894: sub      w22, w1, #0x2db
0x1002aa898: add      x16, x4, x6
0x1002aa89c: ldr      x10, [sp, #0x370]
0x1002aa8a0: ldrb     w17, [x10, x16]
0x1002aa8a4: add      x16, x5, x7
0x1002aa8a8: add      x24, x0, x16
0x1002aa8ac: and      x16, x24, #0xfffffffffffffff8
0x1002aa8b0: add      w26, w15, w22
0x1002aa8b4: add      w26, w26, w16
0x1002aa8b8: sub      w26, w26, #0x15
0x1002aa8bc: ldr      x10, [x19, #0xd8]
0x1002aa8c0: and      w26, w2, w26
0x1002aa8c4: ldr      x10, [x10, w26, sxtw]
0x1002aa8c8: ror      x16, x16, #8
0x1002aa8cc: add      x16, x16, x10
0x1002aa8d0: eor      x16, x16, x14
0x1002aa8d4: eor      x10, x16, x10, ror #61
0x1002aa8d8: ror      x16, x16, #8
0x1002aa8dc: add      x16, x16, x10
0x1002aa8e0: eor      x16, x16, x21
0x1002aa8e4: eor      x10, x16, x10, ror #61
0x1002aa8e8: ror      x16, x16, #8
0x1002aa8ec: add      x16, x16, x10
0x1002aa8f0: and      x26, x20, x16, lsl #1
0x1002aa8f4: sub      x16, x16, x26
0x1002aa8f8: add      x16, x16, x23
0x1002aa8fc: eor      x16, x16, x25
0x1002aa900: eor      x10, x16, x10, ror #61
0x1002aa904: ror      x16, x16, #8
0x1002aa908: add      x16, x16, x10
0x1002aa90c: and      x26, x27, x16, lsl #1
0x1002aa910: sub      x16, x26, x16
0x1002aa914: add      x16, x16, x28
0x1002aa918: eor      x16, x16, x30
0x1002aa91c: eor      x10, x16, x10, ror #61
0x1002aa920: ror      x16, x16, #8
0x1002aa924: add      x16, x16, x10
0x1002aa928: eor      x16, x16, x12
## target 0x1002d3fb0
0x1002d3fb0: mov      w9, #0x76e7
0x1002d3fb4: movk     w9, #0x3e7d, lsl #16
0x1002d3fb8: add      w9, w8, w9
0x1002d3fbc: mov      w10, #0xaa3d
0x1002d3fc0: movk     w10, #0xbfd, lsl #16
0x1002d3fc4: add      w19, w20, w10
0x1002d3fc8: add      w10, w9, #0x1c
0x1002d3fcc: eor      w11, w9, #6
0x1002d3fd0: sub      w12, w8, #0x307
0x1002d3fd4: ldr      x12, [x13, w12, sxtw #3]
0x1002d3fd8: str      x12, [sp, #0x3f0]
0x1002d3fdc: mov      w12, #1
0x1002d3fe0: str      w12, [sp, #0x3f8]
0x1002d3fe4: str      w11, [sp, #0x3fc]
0x1002d3fe8: str      x19, [sp, #0x400]
0x1002d3fec: str      w9, [sp, #0x408]
0x1002d3ff0: mov      w9, #0x4ddb
0x1002d3ff4: movk     w9, #0x59d4, lsl #16
0x1002d3ff8: str      x9, [sp, #0x410]
0x1002d3ffc: str      w10, [sp, #0x418]
0x1002d4000: mov      w9, #0x608c
0x1002d4004: movk     w9, #0x8f49, lsl #16
0x1002d4008: orr      w9, w9, w28, lsl #1
0x1002d400c: sub      w9, w9, w28
0x1002d4010: mov      w10, #0x4fba
0x1002d4014: movk     w10, #0x385b, lsl #16
0x1002d4018: add      w9, w9, w10
0x1002d401c: mov      w10, #0xbc96
0x1002d4020: movk     w10, #0x5392, lsl #16
0x1002d4024: eor      w9, w9, w10
0x1002d4028: stur     x25, [x29, #-0x80]
0x1002d402c: mov      w10, #0x642d
0x1002d4030: movk     w10, #0x5ec, lsl #16
0x1002d4034: mov      w11, #0x95e4
0x1002d4038: movk     w11, #0xc8e3, lsl #16
0x1002d403c: madd     w9, w9, w10, w11
0x1002d4040: add      w8, w9, w8
0x1002d4044: stur     w8, [x29, #-0x88]
0x1002d4048: adrp     x8, #0x100400000
0x1002d404c: ldr      x8, [x8, #0xac8]
0x1002d4050: adrp     x9, #0x100400000
0x1002d4054: ldr      w9, [x9, #0xaf8]
0x1002d4058: adrp     x10, #0x100400000
0x1002d405c: ldr      w10, [x10, #0xae0]
0x1002d4060: sub      w9, w10, w9
0x1002d4064: mov      x10, #0x365d
0x1002d4068: movk     x10, #0x5bfd, lsl #16
0x1002d406c: movk     x10, #0x8d9c, lsl #32
0x1002d4070: movk     x10, #0xc9a, lsl #48
0x1002d4074: eor      w9, w9, w10
0x1002d4078: mul      w9, w9, w26
0x1002d407c: adrp     x10, #0x1003a3000
0x1002d4080: add      x10, x10, #0x480  ; ptr 0x1003a3480
0x1002d4084: add      x10, x10, w9, uxtb
0x1002d4088: ldrb     w10, [x10]
0x1002d408c: mov      w11, #0x72
0x1002d4090: eor      w10, w10, w11
0x1002d4094: adrp     x11, #0x1003a3000
0x1002d4098: add      x11, x11, #0x580  ; ptr 0x1003a3580
0x1002d409c: ldrb     w10, [x11, w10, uxtw]
0x1002d40a0: str      x8, [sp, #0x5e8]
0x1002d40a4: eor      w8, w9, w10
0x1002d40a8: and      w8, w8, #0xff
0x1002d40ac: add      w8, w8, #0x720
0x1002d40b0: ldr      x8, [x13, w8, uxtw #3]
0x1002d40b4: sub      x0, x29, #0x88
0x1002d40b8: add      x1, sp, #0x5e8
0x1002d40bc: mov      x17, #0xb02
0x1002d40c0: blraa    x8, x17  ; *** PAC ***
0x1002d40c4: adrp     x15, #0x1003e3000
0x1002d40c8: add      x15, x15, #0xfb0  ; ptr 0x1003e3fb0
0x1002d40cc: mov      x8, sp
0x1002d40d0: ldr      x9, [sp, #0x5e8]
0x1002d40d4: add      x8, x8, x9
0x1002d40d8: mov      sp, x8
0x1002d40dc: ldursw   x8, [x29, #-0x78]
0x1002d40e0: add      x8, x15, x8, lsl #3
0x1002d40e4: ldr      x8, [x8]
0x1002d40e8: mov      x17, #0xb720
0x1002d40ec: braa     x8, x17  ; *** PAC ***
0x1002d40f0: ldr      w9, [sp, #0x3dc]
0x1002d40f4: mov      w8, #0x15f
0x1002d40f8: eor      w8, w9, w8
0x1002d40fc: mov      w10, #0x499c
0x1002d4100: movk     w10, #0x59d4, lsl #16
0x1002d4104: add      w9, w10, w9
0x1002d4108: add      w9, w9, #0xcd
0x1002d410c: eor      w10, w9, w19
0x1002d4110: orr      w11, w10, #1
0x1002d4114: clz      w11, w11
0x1002d4118: eor      w11, w11, #0x1f
0x1002d411c: and      w10, w10, w9
0x1002d4120: lsr      w10, w10, w11
0x1002d4124: ldr      w11, [sp, #0x398]
0x1002d4128: add      w9, w11, w9
0x1002d412c: and      w10, w10, #1
0x1002d4130: mov      w11, #0x1d
0x1002d4134: mul      w10, w10, w11
0x1002d4138: eor      w9, w10, w9
0x1002d413c: ldr      x9, [x15, w9, sxtw #3]
0x1002d4140: mov      x17, #0x1e78
0x1002d4144: braa     x9, x17  ; *** PAC ***
0x1002d4148: mov      w9, #0x5c61
0x1002d414c: movk     w9, #0xb229, lsl #16
0x1002d4150: add      w9, w9, w20
0x1002d4154: add      w20, w20, #1
0x1002d4158: mov      w10, #0x228
0x1002d415c: eor      w8, w8, w10
0x1002d4160: mov      w10, #0xe5
0x1002d4164: mul      w8, w8, w10
0x1002d4168: add      w9, w9, #1
0x1002d416c: ldr      x10, [sp, #0x3a8]
0x1002d4170: ldr      w10, [x10, w9, uxtw #2]
0x1002d4174: ldr      x12, [sp, #0x3d0]
0x1002d4178: ldr      w11, [x12, w9, uxtw #2]
0x1002d417c: eor      w10, w11, w10
0x1002d4180: mov      w11, #0xab43
0x1002d4184: movk     w11, #0x1a, lsl #16
0x1002d4188: add      w11, w8, w11
0x1002d418c: eor      w10, w10, w11
## target 0x1002aa9b4
0x1002aa9b4: add      x5, x5, #1
0x1002aa9b8: add      x4, x4, #1
0x1002aa9bc: add      x3, x3, #1
0x1002aa9c0: b        #0x1002aa890  ; -> 0x1002aa890
0x1002aa9c4: bl       #0x10034e80c  ; -> ___stack_chk_fail
0x1002aa9c8: ldrb     w12, [x22]
0x1002aa9cc: mov      w17, #-0x5c
0x1002aa9d0: eor      w12, w12, w17
0x1002aa9d4: add      w12, w12, #0x7f
0x1002aa9d8: mov      w17, #-0x3a
0x1002aa9dc: eor      w17, w12, w17
0x1002aa9e0: mov      w0, #-0x74
0x1002aa9e4: and      w12, w0, w12, lsl #1
0x1002aa9e8: add      w12, w12, w17
0x1002aa9ec: lsl      w17, w12, #1
0x1002aa9f0: and      w0, w17, #0x40
0x1002aa9f4: mov      w9, #0xa0
0x1002aa9f8: eor      w12, w12, w9
0x1002aa9fc: add      w12, w12, w0
0x1002aaa00: sub      w12, w12, #0x66
0x1002aaa04: mov      w0, #0xa4
0x1002aaa08: eor      w12, w12, w0
0x1002aaa0c: strb     w12, [x22]
0x1002aaa10: mov      w21, #0x9729
0x1002aaa14: movk     w21, #0x96b8, lsl #16
0x1002aaa18: sub      w12, w21, #1
0x1002aaa1c: cmp      w16, w12
0x1002aaa20: cinc     x0, x22, ne
0x1002aaa24: ldrb     w2, [x0]
0x1002aaa28: cinc     x12, x4, ne
0x1002aaa2c: ldrb     w3, [x12]
0x1002aaa30: cinc     x12, x15, ne
0x1002aaa34: ldrb     w6, [x12]
0x1002aaa38: mov      w16, #3
0x1002aaa3c: cinc     x12, x16, ne
0x1002aaa40: add      x12, x14, x12
0x1002aaa44: ldrb     w23, [x12]
0x1002aaa48: mov      w12, #0x5a
0x1002aaa4c: mov      w24, #0x25
0x1002aaa50: csel     w24, w24, w12, ne
0x1002aaa54: eor      w3, w3, w24
0x1002aaa58: eor      w3, w3, w6
0x1002aaa5c: eor      w3, w3, w23
0x1002aaa60: eor      w2, w3, w2
0x1002aaa64: sub      w2, w2, #0x14
0x1002aaa68: eor      w6, w2, #0x3c
0x1002aaa6c: lsl      w2, w2, #1
0x1002aaa70: and      w2, w2, #0x78
0x1002aaa74: add      w2, w6, w2
0x1002aaa78: sub      w2, w2, #8
0x1002aaa7c: mov      w6, #0x24
0x1002aaa80: and      w6, w6, w2, lsl #1
0x1002aaa84: mov      w23, #0x92
0x1002aaa88: eor      w2, w2, w23
0x1002aaa8c: add      w2, w2, w6
0x1002aaa90: add      w2, w2, #0x3a
0x1002aaa94: eor      w2, w3, w2
0x1002aaa98: strb     w2, [x0]
0x1002aaa9c: mov      w0, #2
0x1002aaaa0: udiv     w2, w0, w8
0x1002aaaa4: msub     w0, w2, w8, w0
0x1002aaaa8: add      x2, x22, x0
0x1002aaaac: ldrb     w3, [x2]
0x1002aaab0: add      x6, x4, x0
0x1002aaab4: ldrb     w6, [x6]
0x1002aaab8: add      x23, x15, x0
0x1002aaabc: ldrb     w23, [x23]
0x1002aaac0: add      x24, x0, x14
0x1002aaac4: ldrb     w24, [x24, #3]
0x1002aaac8: lsl      w25, w0, #7
0x1002aaacc: sub      w0, w25, w0
0x1002aaad0: eor      w0, w6, w0
0x1002aaad4: eor      w6, w23, w24
0x1002aaad8: eor      w0, w0, w6
0x1002aaadc: eor      w6, w0, w12
0x1002aaae0: eor      w0, w6, w3
0x1002aaae4: add      w0, w0, #0x6f
0x1002aaae8: mov      w3, #0x5d
0x1002aaaec: eor      w3, w0, w3
0x1002aaaf0: mov      w23, #-0x46
0x1002aaaf4: and      w0, w23, w0, lsl #1
0x1002aaaf8: add      w0, w0, w3
0x1002aaafc: sub      w23, w0, #0x1c
0x1002aab00: lsl      w0, w0, #1
0x1002aab04: sub      w0, w0, #0x38
0x1002aab08: mov      w3, #0xb4
0x1002aab0c: and      w24, w0, w3
0x1002aab10: mov      w0, #0xda
0x1002aab14: eor      w23, w23, w0
0x1002aab18: add      w23, w23, w24
0x1002aab1c: sub      w23, w23, #0x1b
0x1002aab20: eor      w6, w6, w23
0x1002aab24: strb     w6, [x2]
0x1002aab28: udiv     w2, w16, w8
0x1002aab2c: msub     w8, w2, w8, w16
0x1002aab30: add      x16, x22, x8
0x1002aab34: ldrb     w2, [x16]
0x1002aab38: add      x6, x4, x8
0x1002aab3c: ldrb     w6, [x6]
0x1002aab40: add      x23, x15, x8
0x1002aab44: ldrb     w23, [x23]
0x1002aab48: add      x24, x8, x14
0x1002aab4c: ldrb     w24, [x24, #3]
0x1002aab50: lsl      w25, w8, #7
0x1002aab54: sub      w8, w25, w8
0x1002aab58: eor      w8, w6, w8
0x1002aab5c: eor      w6, w23, w24
0x1002aab60: eor      w8, w8, w6
0x1002aab64: eor      w8, w8, w12
0x1002aab68: eor      w2, w8, w2
0x1002aab6c: add      w2, w2, w20
0x1002aab70: eor      w5, w2, #0x7f
0x1002aab74: add      w2, w5, w2, lsl #1
0x1002aab78: sub      w2, w2, #0x7f
0x1002aab7c: eor      w8, w8, w2
0x1002aab80: strb     w8, [x16]
0x1002aab84: ldr      w8, [sp, #0x58c]
0x1002aab88: ldr      w23, [sp, #0x58c]
0x1002aab8c: eor      w28, w8, w21
0x1002aab90: mov      w8, #4
## target 0x1001ef584
0x1001ef584: mov      w8, #0xdbd2
0x1001ef588: movk     w8, #0x3039, lsl #16
0x1001ef58c: add      w8, w8, #5
0x1001ef590: ldr      w14, [sp, #0xa4]
0x1001ef594: eor      w8, w14, w8
0x1001ef598: str      w8, [sp, #0x1e0]
0x1001ef59c: cmp      w22, #0x17
0x1001ef5a0: ldr      w8, [sp, #0xa8]
0x1001ef5a4: csel     w8, w13, w8, eq
0x1001ef5a8: str      w8, [sp, #0x240]
0x1001ef5ac: ldr      w8, [sp, #0xac]
0x1001ef5b0: csel     w8, w12, w8, eq
0x1001ef5b4: str      w8, [sp, #0x24c]
0x1001ef5b8: mov      w8, #0x38d
0x1001ef5bc: ldr      w10, [sp, #0x118]
0x1001ef5c0: eor      w8, w10, w8
0x1001ef5c4: mov      w10, #0x167
0x1001ef5c8: mul      w0, w8, w10
0x1001ef5cc: ldr      w8, [sp, #0x200]
0x1001ef5d0: csel     w8, w11, w8, eq
0x1001ef5d4: str      w8, [sp, #0x254]
0x1001ef5d8: ldr      w8, [sp, #0xb0]
0x1001ef5dc: csel     w8, w9, w8, eq
0x1001ef5e0: str      w8, [sp, #0x250]
0x1001ef5e4: ldr      w8, [sp, #0x494]
0x1001ef5e8: and      w8, w8, #3
0x1001ef5ec: mov      w17, #0x7267
0x1001ef5f0: movk     w17, #0xf14e, lsl #16
0x1001ef5f4: add      w9, w8, w17
0x1001ef5f8: mov      w10, #0x434
0x1001ef5fc: eor      w10, w0, w10
0x1001ef600: lsl      w8, w8, w10
0x1001ef604: sub      w8, w9, w8
0x1001ef608: ldr      w9, [sp, #0x108]
0x1001ef60c: and      w9, w9, #3
0x1001ef610: eor      w9, w9, #2
0x1001ef614: mov      w11, #0x981b
0x1001ef618: movk     w11, #0x5c17, lsl #16
0x1001ef61c: add      w10, w9, w11
0x1001ef620: sub      w10, w10, w9, lsl #1
0x1001ef624: eor      w9, w30, #8
0x1001ef628: eor      w10, w10, w11
0x1001ef62c: orr      w10, w10, w9
0x1001ef630: mov      w11, #0x23ce
0x1001ef634: movk     w11, #0x7f36, lsl #16
0x1001ef638: and      w11, w11, w10, lsl #1
0x1001ef63c: mov      w12, #0x11e4
0x1001ef640: movk     w12, #0xff9b, lsl #16
0x1001ef644: add      w10, w12, w10
0x1001ef648: sub      w10, w10, w11
0x1001ef64c: ldr      w11, [sp, #0x218]
0x1001ef650: sub      w11, w11, #1
0x1001ef654: and      w11, w11, #3
0x1001ef658: sub      w11, w11, w11, lsl #1
0x1001ef65c: mov      w12, #0xec57
0x1001ef660: movk     w12, #0x3e3a, lsl #16
0x1001ef664: add      w11, w11, w12
0x1001ef668: mov      w12, #0x4857
0x1001ef66c: movk     w12, #0x1618, lsl #16
0x1001ef670: eor      w11, w11, w12
0x1001ef674: mov      w12, #0x1108
0x1001ef678: movk     w12, #0xc0c1, lsl #16
0x1001ef67c: eor      w12, w30, w12
0x1001ef680: orr      w11, w11, w12
0x1001ef684: str      w11, [sp, #0x498]
0x1001ef688: ldr      w11, [sp, #0x1f8]
0x1001ef68c: add      w11, w11, #1
0x1001ef690: and      w11, w11, #3
0x1001ef694: mov      w13, #0x661b
0x1001ef698: movk     w13, #0x4dab, lsl #16
0x1001ef69c: add      w12, w11, w13
0x1001ef6a0: sub      w11, w12, w11, lsl #1
0x1001ef6a4: eor      w11, w11, w13
0x1001ef6a8: orr      w11, w11, w9
0x1001ef6ac: mov      w12, #0x68b6
0x1001ef6b0: movk     w12, #0xf7e, lsl #16
0x1001ef6b4: and      w12, w12, w11, lsl #1
0x1001ef6b8: mov      w13, #0x3457
0x1001ef6bc: movk     w13, #0x87bf, lsl #16
0x1001ef6c0: add      w11, w13, w11
0x1001ef6c4: sub      w11, w11, w12
0x1001ef6c8: ldr      w12, [sp, #0x204]
0x1001ef6cc: and      w12, w12, #3
0x1001ef6d0: orr      w12, w12, w30
0x1001ef6d4: eor      w12, w12, #8
0x1001ef6d8: mov      w13, #0x487
0x1001ef6dc: movk     w13, #0x3064, lsl #16
0x1001ef6e0: add      w13, w13, w12
0x1001ef6e4: sub      w12, w13, w12, lsl #1
0x1001ef6e8: ldr      w13, [sp, #0x21c]
0x1001ef6ec: sub      w13, w13, #1
0x1001ef6f0: and      w13, w13, #3
0x1001ef6f4: mov      w15, #0x162f
0x1001ef6f8: movk     w15, #0xe1c8, lsl #16
0x1001ef6fc: add      w14, w13, w15
0x1001ef700: sub      w13, w14, w13, lsl #1
0x1001ef704: eor      w13, w13, w15
0x1001ef708: orr      w13, w13, w9
0x1001ef70c: mov      w14, #0x3a12
0x1001ef710: movk     w14, #0x5918, lsl #16
0x1001ef714: and      w14, w14, w13, lsl #1
0x1001ef718: mov      w15, #0x1d09
0x1001ef71c: movk     w15, #0x6c8c, lsl #16
0x1001ef720: add      w13, w13, w15
0x1001ef724: sub      w13, w13, w14
0x1001ef728: str      w13, [sp, #0x1f8]
0x1001ef72c: ldr      w16, [sp, #0xb8]
0x1001ef730: and      w13, w16, #3
0x1001ef734: mov      w15, #0x88c5
0x1001ef738: movk     w15, #0x97a4, lsl #16
0x1001ef73c: add      w13, w15, w13
0x1001ef740: mov      w14, #-3
0x1001ef744: orn      w14, w14, w16, lsl #1
0x1001ef748: add      w13, w13, w14
0x1001ef74c: add      w13, w13, #1
0x1001ef750: eor      w13, w13, w15
0x1001ef754: orr      w13, w13, w9
0x1001ef758: mov      w14, #0x88
0x1001ef75c: and      w14, w14, w13, lsl #1
0x1001ef760: mov      w15, #0xfac4
## target 0x1002d3f88
0x1002d3f88: mov      w8, #0x2f4
0x1002d3f8c: eor      w8, w9, w8
0x1002d3f90: mov      w9, #0x62
0x1002d3f94: mul      w8, w8, w9
0x1002d3f98: adrp     x10, #0x100400000
0x1002d3f9c: add      x10, x10, #0xf0  ; ptr 0x1004000f0
0x1002d3fa0: ldr      w9, [x10, #0x9bc]
0x1002d3fa4: str      w9, [x10]
0x1002d3fa8: mov      w22, #0xc9bd
0x1002d3fac: movk     w22, #0x33f4, lsl #16
0x1002d3fb0: mov      w9, #0x76e7
0x1002d3fb4: movk     w9, #0x3e7d, lsl #16
0x1002d3fb8: add      w9, w8, w9
0x1002d3fbc: mov      w10, #0xaa3d
0x1002d3fc0: movk     w10, #0xbfd, lsl #16
0x1002d3fc4: add      w19, w20, w10
0x1002d3fc8: add      w10, w9, #0x1c
0x1002d3fcc: eor      w11, w9, #6
0x1002d3fd0: sub      w12, w8, #0x307
0x1002d3fd4: ldr      x12, [x13, w12, sxtw #3]
0x1002d3fd8: str      x12, [sp, #0x3f0]
0x1002d3fdc: mov      w12, #1
0x1002d3fe0: str      w12, [sp, #0x3f8]
0x1002d3fe4: str      w11, [sp, #0x3fc]
0x1002d3fe8: str      x19, [sp, #0x400]
0x1002d3fec: str      w9, [sp, #0x408]
0x1002d3ff0: mov      w9, #0x4ddb
0x1002d3ff4: movk     w9, #0x59d4, lsl #16
0x1002d3ff8: str      x9, [sp, #0x410]
0x1002d3ffc: str      w10, [sp, #0x418]
0x1002d4000: mov      w9, #0x608c
0x1002d4004: movk     w9, #0x8f49, lsl #16
0x1002d4008: orr      w9, w9, w28, lsl #1
0x1002d400c: sub      w9, w9, w28
0x1002d4010: mov      w10, #0x4fba
0x1002d4014: movk     w10, #0x385b, lsl #16
0x1002d4018: add      w9, w9, w10
0x1002d401c: mov      w10, #0xbc96
0x1002d4020: movk     w10, #0x5392, lsl #16
0x1002d4024: eor      w9, w9, w10
0x1002d4028: stur     x25, [x29, #-0x80]
0x1002d402c: mov      w10, #0x642d
0x1002d4030: movk     w10, #0x5ec, lsl #16
0x1002d4034: mov      w11, #0x95e4
0x1002d4038: movk     w11, #0xc8e3, lsl #16
0x1002d403c: madd     w9, w9, w10, w11
0x1002d4040: add      w8, w9, w8
0x1002d4044: stur     w8, [x29, #-0x88]
0x1002d4048: adrp     x8, #0x100400000
0x1002d404c: ldr      x8, [x8, #0xac8]
0x1002d4050: adrp     x9, #0x100400000
0x1002d4054: ldr      w9, [x9, #0xaf8]
0x1002d4058: adrp     x10, #0x100400000
0x1002d405c: ldr      w10, [x10, #0xae0]
0x1002d4060: sub      w9, w10, w9
0x1002d4064: mov      x10, #0x365d
0x1002d4068: movk     x10, #0x5bfd, lsl #16
0x1002d406c: movk     x10, #0x8d9c, lsl #32
0x1002d4070: movk     x10, #0xc9a, lsl #48
0x1002d4074: eor      w9, w9, w10
0x1002d4078: mul      w9, w9, w26
0x1002d407c: adrp     x10, #0x1003a3000
0x1002d4080: add      x10, x10, #0x480  ; ptr 0x1003a3480
0x1002d4084: add      x10, x10, w9, uxtb
0x1002d4088: ldrb     w10, [x10]
0x1002d408c: mov      w11, #0x72
0x1002d4090: eor      w10, w10, w11
0x1002d4094: adrp     x11, #0x1003a3000
0x1002d4098: add      x11, x11, #0x580  ; ptr 0x1003a3580
0x1002d409c: ldrb     w10, [x11, w10, uxtw]
0x1002d40a0: str      x8, [sp, #0x5e8]
0x1002d40a4: eor      w8, w9, w10
0x1002d40a8: and      w8, w8, #0xff
0x1002d40ac: add      w8, w8, #0x720
0x1002d40b0: ldr      x8, [x13, w8, uxtw #3]
0x1002d40b4: sub      x0, x29, #0x88
0x1002d40b8: add      x1, sp, #0x5e8
0x1002d40bc: mov      x17, #0xb02
0x1002d40c0: blraa    x8, x17  ; *** PAC ***
0x1002d40c4: adrp     x15, #0x1003e3000
0x1002d40c8: add      x15, x15, #0xfb0  ; ptr 0x1003e3fb0
0x1002d40cc: mov      x8, sp
0x1002d40d0: ldr      x9, [sp, #0x5e8]
0x1002d40d4: add      x8, x8, x9
0x1002d40d8: mov      sp, x8
0x1002d40dc: ldursw   x8, [x29, #-0x78]
0x1002d40e0: add      x8, x15, x8, lsl #3
0x1002d40e4: ldr      x8, [x8]
0x1002d40e8: mov      x17, #0xb720
0x1002d40ec: braa     x8, x17  ; *** PAC ***
0x1002d40f0: ldr      w9, [sp, #0x3dc]
0x1002d40f4: mov      w8, #0x15f
0x1002d40f8: eor      w8, w9, w8
0x1002d40fc: mov      w10, #0x499c
0x1002d4100: movk     w10, #0x59d4, lsl #16
0x1002d4104: add      w9, w10, w9
0x1002d4108: add      w9, w9, #0xcd
0x1002d410c: eor      w10, w9, w19
0x1002d4110: orr      w11, w10, #1
0x1002d4114: clz      w11, w11
0x1002d4118: eor      w11, w11, #0x1f
0x1002d411c: and      w10, w10, w9
0x1002d4120: lsr      w10, w10, w11
0x1002d4124: ldr      w11, [sp, #0x398]
0x1002d4128: add      w9, w11, w9
0x1002d412c: and      w10, w10, #1
0x1002d4130: mov      w11, #0x1d
0x1002d4134: mul      w10, w10, w11
0x1002d4138: eor      w9, w10, w9
0x1002d413c: ldr      x9, [x15, w9, sxtw #3]
0x1002d4140: mov      x17, #0x1e78
0x1002d4144: braa     x9, x17  ; *** PAC ***
0x1002d4148: mov      w9, #0x5c61
0x1002d414c: movk     w9, #0xb229, lsl #16
0x1002d4150: add      w9, w9, w20
0x1002d4154: add      w20, w20, #1
0x1002d4158: mov      w10, #0x228
0x1002d415c: eor      w8, w8, w10
0x1002d4160: mov      w10, #0xe5
0x1002d4164: mul      w8, w8, w10