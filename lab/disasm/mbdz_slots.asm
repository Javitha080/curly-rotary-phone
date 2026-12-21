# verify-fn jump table targets  table 0x1003e3fb0
# === D+E (blraa x17=0x8c0c call sites) ===
## target 0x1001a7ac8  [PAC-HEAD]
    0x1001a7ac8: pacibsp  
    0x1001a7acc: sub      sp, sp, #0x60
    0x1001a7ad0: stp      x26, x25, [sp, #0x10]
    0x1001a7ad4: stp      x24, x23, [sp, #0x20]
    0x1001a7ad8: stp      x22, x21, [sp, #0x30]
    0x1001a7adc: stp      x20, x19, [sp, #0x40]
    0x1001a7ae0: stp      x29, x30, [sp, #0x50]
    0x1001a7ae4: add      x29, sp, #0x50
    0x1001a7ae8: mov      x20, x4
    0x1001a7aec: mov      x21, x3
    0x1001a7af0: mov      x22, x0
    0x1001a7af4: str      xzr, [sp, #8]
    0x1001a7af8: mov      w2, w2
    0x1001a7afc: mov      x0, #0
    0x1001a7b00: bl       #0x10034e20c  ; -> 0x10034e20c
    0x1001a7b04: mov      x19, x0
    0x1001a7b08: adrp     x8, #0x1003fb000
    0x1001a7b0c: ldr      x8, [x8, #0x380]
    0x1001a7b10: ldr      x1, [x8]
    0x1001a7b14: add      x3, sp, #8
    0x1001a7b18: mov      x0, x22
    0x1001a7b1c: mov      x2, x19
    0x1001a7b20: bl       #0x10034e5fc  ; -> 0x10034e5fc
    0x1001a7b24: cbz      x0, #0x1001a7b80
    0x1001a7b28: mov      x22, x0
    0x1001a7b2c: bl       #0x10034e22c  ; -> 0x10034e22c
    0x1001a7b30: mov      x24, x0
    0x1001a7b34: mov      w0, w24
    0x1001a7b38: mov      x1, #0x4924
    0x1001a7b3c: movk     x1, #0x7777, lsl #16
    0x1001a7b40: movk     x1, #0x40, lsl #32
    0x1001a7b44: movk     x1, #0x100, lsl #48
    0x1001a7b48: bl       #0x10034ee7c  ; -> 0x10034ee7c
    0x1001a7b4c: cbz      x0, #0x1001a7b8c
    0x1001a7b50: mov      x25, x0
    0x1001a7b54: mov      x0, x22
    0x1001a7b58: bl       #0x10034e22c  ; -> 0x10034e22c
    0x1001a7b5c: mov      x2, x0
    0x1001a7b60: mov      x0, x22
    0x1001a7b64: mov      x1, #0
    0x1001a7b68: mov      x3, x25
    0x1001a7b6c: bl       #0x10034e21c  ; -> 0x10034e21c
    0x1001a7b70: mov      w23, #0
    0x1001a7b74: str      x25, [x21]
    0x1001a7b78: str      w24, [x20]
    0x1001a7b7c: b        #0x1001a7b90
    0x1001a7b80: mov      w23, #-0xa441
    0x1001a7b84: cbnz     x19, #0x1001a7b9c
    0x1001a7b88: b        #0x1001a7ba4
    0x1001a7b8c: mov      w23, #-0xa42c
    0x1001a7b90: mov      x0, x22
    0x1001a7b94: bl       #0x10034e29c  ; -> 0x10034e29c
    0x1001a7b98: cbz      x19, #0x1001a7ba4
    0x1001a7b9c: mov      x0, x19
    0x1001a7ba0: bl       #0x10034e29c  ; -> 0x10034e29c
    0x1001a7ba4: mov      x0, x23
    0x1001a7ba8: ldp      x29, x30, [sp, #0x50]
    0x1001a7bac: ldp      x20, x19, [sp, #0x40]
    0x1001a7bb0: ldp      x22, x21, [sp, #0x30]
    0x1001a7bb4: ldp      x24, x23, [sp, #0x20]
    0x1001a7bb8: ldp      x26, x25, [sp, #0x10]
    0x1001a7bbc: add      sp, sp, #0x60
    0x1001a7bc0: retab    
    0x1001a7bc4: pacibsp  
    0x1001a7bc8: sub      sp, sp, #0xd0
    0x1001a7bcc: stp      x20, x19, [sp, #0xb0]
    0x1001a7bd0: stp      x29, x30, [sp, #0xc0]
    0x1001a7bd4: add      x29, sp, #0xc0
    0x1001a7bd8: adrp     x8, #0x1003fb000
    0x1001a7bdc: ldr      x8, [x8, #0x4a8]
    0x1001a7be0: ldr      x8, [x8]
    0x1001a7be4: stur     x8, [x29, #-0x18]
## target 0x1001a7bc4  [PAC-HEAD]
    0x1001a7bc4: pacibsp  
    0x1001a7bc8: sub      sp, sp, #0xd0
    0x1001a7bcc: stp      x20, x19, [sp, #0xb0]
    0x1001a7bd0: stp      x29, x30, [sp, #0xc0]
    0x1001a7bd4: add      x29, sp, #0xc0
    0x1001a7bd8: adrp     x8, #0x1003fb000
    0x1001a7bdc: ldr      x8, [x8, #0x4a8]
    0x1001a7be0: ldr      x8, [x8]
    0x1001a7be4: stur     x8, [x29, #-0x18]
    0x1001a7be8: add      x8, sp, #0x38  ; ptr 0x1003fb038
    0x1001a7bec: stp      xzr, x8, [sp, #0x38]
    0x1001a7bf0: adrp     x9, #0x10037a000
    0x1001a7bf4: ldr      d0, [x9, #0xe30]
    0x1001a7bf8: str      d0, [sp, #0x48]
    0x1001a7bfc: add      x9, x8, #0x18  ; ptr 0x10037a018
    0x1001a7c00: adrp     x16, #0x1001a7000
    0x1001a7c04: add      x16, x16, #0xdc4  ; ptr 0x1001a7dc4
    0x1001a7c08: pacia    x16, x9
    0x1001a7c0c: str      x16, [sp, #0x50]
    0x1001a7c10: add      x8, x8, #0x20  ; ptr 0x1003fb020
    0x1001a7c14: adrp     x16, #0x1001a7000
    0x1001a7c18: add      x16, x16, #0xdd4  ; ptr 0x1001a7dd4
    0x1001a7c1c: pacia    x16, x8
    0x1001a7c20: stp      x16, xzr, [sp, #0x58]
    0x1001a7c24: mov      x0, #0
    0x1001a7c28: bl       #0x10034ed1c  ; -> 0x10034ed1c
    0x1001a7c2c: mov      x19, x0
    0x1001a7c30: cbz      x0, #0x1001a7c9c
    0x1001a7c34: adrp     x0, #0x1003c3000
    0x1001a7c38: add      x0, x0, #0x53c  ; STR 'RunningTestSUInfoRefetch'
    0x1001a7c3c: bl       #0x10034edbc  ; -> 0x10034edbc
    0x1001a7c40: cbz      x0, #0x1001a7ca4
    0x1001a7c44: adrp     x8, #0x1003f3000
    0x1001a7c48: add      x8, x8, #0xe88  ; STR '\'
    0x1001a7c4c: stur     x8, [x29, #-0x48]
    0x1001a7c50: adrp     x8, #0x1003fb000
    0x1001a7c54: ldr      x0, [x8, #0x240]
    0x1001a7c58: mov      w2, #1
    0x1001a7c5c: bl       #0x1003514a0  ; -> 0x1003514a0
    0x1001a7c60: adrp     x8, #0x1003f3000
    0x1001a7c64: add      x8, x8, #0xfa8  ; STR '\'
    0x1001a7c68: adrp     x9, #0x1003fb000
    0x1001a7c6c: ldr      x9, [x9, #0x198]
    0x1001a7c70: stp      x0, x9, [x29, #-0x30]
    0x1001a7c74: adrp     x9, #0x1003f3000
    0x1001a7c78: add      x9, x9, #0xea8  ; STR '\'
    0x1001a7c7c: stp      x8, x9, [x29, #-0x40]
    0x1001a7c80: adrp     x8, #0x1003f9000
    0x1001a7c84: add      x8, x8, #0xfe8  ; STR ']'
    0x1001a7c88: stur     x8, [x29, #-0x20]
    0x1001a7c8c: sub      x3, x29, #0x48
    0x1001a7c90: sub      x2, x29, #0x30
    0x1001a7c94: mov      w4, #3
    0x1001a7c98: b        #0x1001a7cc8
    0x1001a7c9c: mov      w20, #-0xa42c
    0x1001a7ca0: b        #0x1001a7d68
    0x1001a7ca4: adrp     x8, #0x1003f3000
    0x1001a7ca8: add      x8, x8, #0xfa8  ; STR '\'
    0x1001a7cac: stur     x8, [x29, #-0x58]
    0x1001a7cb0: adrp     x8, #0x1003fb000
    0x1001a7cb4: ldr      x8, [x8, #0x198]
    0x1001a7cb8: stur     x8, [x29, #-0x50]
    0x1001a7cbc: sub      x3, x29, #0x58
    0x1001a7cc0: sub      x2, x29, #0x50
    0x1001a7cc4: mov      w4, #1
    0x1001a7cc8: adrp     x8, #0x1003fb000
    0x1001a7ccc: ldr      x0, [x8, #0x138]
    0x1001a7cd0: bl       #0x100350540  ; -> 0x100350540
    0x1001a7cd4: mov      x1, x0
    0x1001a7cd8: add      x8, sp, #8
    0x1001a7cdc: adrp     x16, #0x1003fb000
    0x1001a7ce0: ldr      x16, [x16, #0x498]
## target 0x1001a7e88  [PAC-HEAD]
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
## target 0x1001a8090  [PAC-HEAD]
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
## target 0x1001a81f0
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
## target 0x1001a8294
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
    0x1001ef994: braa     x13, x17
    0x1001ef998: mov      w8, #0xedb8
    0x1001ef99c: movk     w8, #0xc208, lsl #16
    0x1001ef9a0: add      w8, w10, w8
    0x1001ef9a4: sub      w28, w8, #0x290
    0x1001ef9a8: sub      w8, w8, #0x14f
    0x1001ef9ac: cmp      x26, #0
    0x1001ef9b0: ccmp     x25, #0, #4, ne
## target 0x1001ef8b8  [PAC-HEAD]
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
    0x1001ef994: braa     x13, x17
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
## target 0x1001f0528  [PAC-HEAD]
    0x1001f0528: pacibsp  
    0x1001f052c: stp      x28, x27, [sp, #-0x60]!
    0x1001f0530: stp      x26, x25, [sp, #0x10]
    0x1001f0534: stp      x24, x23, [sp, #0x20]
    0x1001f0538: stp      x22, x21, [sp, #0x30]
    0x1001f053c: stp      x20, x19, [sp, #0x40]
    0x1001f0540: stp      x29, x30, [sp, #0x50]
    0x1001f0544: add      x29, sp, #0x50
    0x1001f0548: sub      sp, sp, #0x250
    0x1001f054c: mov      x22, x0
    0x1001f0550: adrp     x8, #0x1003fb000
    0x1001f0554: ldr      x8, [x8, #0x4a8]
    0x1001f0558: ldr      x8, [x8]
    0x1001f055c: stur     x8, [x29, #-0x60]
    0x1001f0560: mov      x14, #0x365d
    0x1001f0564: movk     x14, #0x5bfd, lsl #16
    0x1001f0568: movk     x14, #0x8d9c, lsl #32
    0x1001f056c: movk     x14, #0xc9a, lsl #48
    0x1001f0570: mov      w13, #0x893d
    0x1001f0574: movk     w13, #0xda48, lsl #16
    0x1001f0578: mov      w19, #0x6f1d
    0x1001f057c: movk     w19, #0x8bea, lsl #16
    0x1001f0580: adrp     x10, #0x100400000
    0x1001f0584: ldr      x8, [x10, #0xb08]
    0x1001f0588: adrp     x11, #0x100400000
    0x1001f058c: ldr      x9, [x11, #0xae0]
    0x1001f0590: sub      x8, x9, x8
    0x1001f0594: sub      x9, x29, #0xc8
    0x1001f0598: add      x8, x8, x9
    0x1001f059c: sub      x9, x8, x14
    0x1001f05a0: mul      x9, x9, x13
    0x1001f05a4: eor      x8, x8, x14
    0x1001f05a8: mul      x8, x8, x13
    0x1001f05ac: str      x9, [x10, #0xb08]
    0x1001f05b0: str      x8, [x11, #0xae0]
    0x1001f05b4: mov      w10, #0xb0d1
    0x1001f05b8: movk     w10, #0xba6a, lsl #16
    0x1001f05bc: orr      w10, w22, w10
    0x1001f05c0: sub      w10, w10, w22
    0x1001f05c4: mov      w11, #0x4f2e
    0x1001f05c8: movk     w11, #0x4595, lsl #16
    0x1001f05cc: and      w11, w22, w11
    0x1001f05d0: add      w10, w10, w11
    0x1001f05d4: mov      w11, #0xcc1c
    0x1001f05d8: movk     w11, #0x3f25, lsl #16
    0x1001f05dc: eor      w10, w10, w11
    0x1001f05e0: mov      w11, #0x3f3f
    0x1001f05e4: movk     w11, #0xc1f, lsl #16
    0x1001f05e8: mul      w10, w10, w11
    0x1001f05ec: ldp      w11, w12, [x0, #0x18]
    0x1001f05f0: sub      w21, w11, w10
    0x1001f05f4: eor      w20, w12, w10
    0x1001f05f8: and      w10, w20, #0xfffffff0
    0x1001f05fc: sub      w11, w19, #0xd
    0x1001f0600: eor      w10, w10, w11
    0x1001f0604: add      w10, w10, #0x10
    0x1001f0608: mov      w11, #0xde96
    0x1001f060c: movk     w11, #0x7bda, lsl #16
    0x1001f0610: eor      w11, w10, w11
    0x1001f0614: mov      w12, #0xbd20
    0x1001f0618: movk     w12, #0xf7b5, lsl #16
    0x1001f061c: and      w10, w12, w10, lsl #1
    0x1001f0620: add      w24, w10, w11
    0x1001f0624: mov      w10, #0x216a
    0x1001f0628: movk     w10, #0x8425, lsl #16
    0x1001f062c: add      w0, w24, w10
    0x1001f0630: sub      w8, w8, w9
    0x1001f0634: eor      w8, w8, w14
    0x1001f0638: mul      w8, w8, w13
    0x1001f063c: adrp     x9, #0x1003a3000
    0x1001f0640: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x1001f0644: add      x9, x9, w8, uxtb
## target 0x1001f0730
    0x1001f0730: eor      w9, w20, w19
    0x1001f0734: add      w9, w10, w9
    0x1001f0738: sub      w12, w9, #1
    0x1001f073c: mov      w13, #0x79b
    0x1001f0740: sub      w1, w11, #0x18c
    0x1001f0744: mov      w2, #0x16
    0x1001f0748: mov      w3, #0x6f2
    0x1001f074c: ldr      x17, [x22]
    0x1001f0750: eor      w9, w11, w13
    0x1001f0754: add      w4, w10, w8
    0x1001f0758: add      x17, x17, x4
    0x1001f075c: ldrb     w17, [x17]
    0x1001f0760: add      x5, x0, x4
    0x1001f0764: and      x4, x4, #0xf
    0x1001f0768: add      x6, x16, x4
    0x1001f076c: ldrb     w6, [x6]
    0x1001f0770: add      x7, x15, x4
    0x1001f0774: ldrb     w7, [x7]
    0x1001f0778: orr      w19, w4, w4, lsl #5
    0x1001f077c: neg      w19, w19
    0x1001f0780: add      x4, x9, x4
    0x1001f0784: add      x4, x4, x14
    0x1001f0788: sub      x4, x4, #0x313
    0x1001f078c: ldrb     w4, [x4]
    0x1001f0790: eor      w17, w17, w6
    0x1001f0794: eor      w6, w7, w19
    0x1001f0798: eor      w17, w17, w6
    0x1001f079c: eor      w17, w17, w4
    0x1001f07a0: eor      w17, w17, w2
    0x1001f07a4: strb     w17, [x5]
    0x1001f07a8: cmp      w10, w12
    0x1001f07ac: add      w10, w10, #1
    0x1001f07b0: cset     w17, eq
    0x1001f07b4: mul      w17, w17, w3
    0x1001f07b8: eor      w17, w17, w1
    0x1001f07bc: ldr      x4, [x23, w17, sxtw #3]
    0x1001f07c0: mov      x17, #0x7530
    0x1001f07c4: braa     x4, x17
    0x1001f07c8: b        #0x1001f074c
    0x1001f07cc: mov      w8, #-0xafd5
    0x1001f07d0: b        #0x1001f89b4
    0x1001f07d4: mov      w12, #0xace
    0x1001f07d8: movk     w12, #0x57d1, lsl #16
    0x1001f07dc: mov      w13, #0x2c01
    0x1001f07e0: movk     w13, #0x47b4, lsl #16
    0x1001f07e4: add      w11, w9, #0x94
    0x1001f07e8: add      w17, w10, w8
    0x1001f07ec: add      x1, x0, x17
    0x1001f07f0: and      x17, x17, #0xf
    0x1001f07f4: add      x16, x16, x17
    0x1001f07f8: ldrb     w16, [x16]
    0x1001f07fc: add      x15, x15, x17
    0x1001f0800: ldrb     w15, [x15]
    0x1001f0804: orr      w2, w17, w17, lsl #5
    0x1001f0808: neg      w2, w2
    0x1001f080c: add      x14, x17, x14
    0x1001f0810: ldrb     w14, [x14, #2]
    0x1001f0814: eor      w15, w16, w15
    0x1001f0818: eor      w14, w14, w2
    0x1001f081c: eor      w14, w15, w14
    0x1001f0820: mov      w15, #0x96
    0x1001f0824: eor      w14, w14, w15
    0x1001f0828: strb     w14, [x1]
    0x1001f082c: eor      w14, w11, w13
    0x1001f0830: add      w15, w14, w10
    0x1001f0834: mov      w14, #0x2c38
    0x1001f0838: movk     w14, #0xdbf6, lsl #16
    0x1001f083c: add      w14, w24, w14
    0x1001f0840: cmp      w15, w12
    0x1001f0844: cset     w16, lo
    0x1001f0848: cmp      w14, w12
    0x1001f084c: cset     w17, lo
## target 0x1001f07d4
    0x1001f07d4: mov      w12, #0xace
    0x1001f07d8: movk     w12, #0x57d1, lsl #16
    0x1001f07dc: mov      w13, #0x2c01
    0x1001f07e0: movk     w13, #0x47b4, lsl #16
    0x1001f07e4: add      w11, w9, #0x94
    0x1001f07e8: add      w17, w10, w8
    0x1001f07ec: add      x1, x0, x17
    0x1001f07f0: and      x17, x17, #0xf
    0x1001f07f4: add      x16, x16, x17
    0x1001f07f8: ldrb     w16, [x16]
    0x1001f07fc: add      x15, x15, x17
    0x1001f0800: ldrb     w15, [x15]
    0x1001f0804: orr      w2, w17, w17, lsl #5
    0x1001f0808: neg      w2, w2
    0x1001f080c: add      x14, x17, x14
    0x1001f0810: ldrb     w14, [x14, #2]
    0x1001f0814: eor      w15, w16, w15
    0x1001f0818: eor      w14, w14, w2
    0x1001f081c: eor      w14, w15, w14
    0x1001f0820: mov      w15, #0x96
    0x1001f0824: eor      w14, w14, w15
    0x1001f0828: strb     w14, [x1]
    0x1001f082c: eor      w14, w11, w13
    0x1001f0830: add      w15, w14, w10
    0x1001f0834: mov      w14, #0x2c38
    0x1001f0838: movk     w14, #0xdbf6, lsl #16
    0x1001f083c: add      w14, w24, w14
    0x1001f0840: cmp      w15, w12
    0x1001f0844: cset     w16, lo
    0x1001f0848: cmp      w14, w12
    0x1001f084c: cset     w17, lo
    0x1001f0850: eor      w16, w17, w16
    0x1001f0854: cmp      w15, w14
    0x1001f0858: cset     w15, lo
    0x1001f085c: cmp      w16, #0
    0x1001f0860: csel     w15, w17, w15, ne
    0x1001f0864: lsl      w16, w15, #1
    0x1001f0868: orr      w15, w16, w15, lsl #3
    0x1001f086c: orr      w15, w15, w9
    0x1001f0870: ldr      x15, [x23, w15, sxtw #3]
    0x1001f0874: mov      x17, #0xf426
    0x1001f0878: braa     x15, x17
    0x1001f087c: cmp      w14, w12
    0x1001f0880: cset     w15, lo
    0x1001f0884: add      w16, w13, w10
    0x1001f0888: add      w10, w10, #1
    0x1001f088c: add      w17, w10, w8
    0x1001f0890: add      x1, x0, x17
    0x1001f0894: and      x17, x17, #0xf
    0x1001f0898: adrp     x2, #0x1003a4000
    0x1001f089c: add      x2, x2, #0x180  ; ptr 0x1003a4180
    0x1001f08a0: add      x2, x2, x17
    0x1001f08a4: ldrb     w2, [x2]
    0x1001f08a8: adrp     x3, #0x10039f000
    0x1001f08ac: add      x3, x3, #0xd10  ; ptr 0x10039fd10
    0x1001f08b0: add      x3, x17, x3
    0x1001f08b4: ldrb     w3, [x3, #4]
    0x1001f08b8: adrp     x4, #0x100389000
    0x1001f08bc: add      x4, x4, #0x3b0  ; ptr 0x1003893b0
    0x1001f08c0: orr      w5, w17, w17, lsl #6
    0x1001f08c4: add      x17, x4, x17
    0x1001f08c8: ldrb     w17, [x17]
    0x1001f08cc: eor      w2, w2, w3
    0x1001f08d0: eor      w17, w17, w5
    0x1001f08d4: eor      w17, w2, w17
    0x1001f08d8: eor      w17, w17, #0x80
    0x1001f08dc: strb     w17, [x1]
    0x1001f08e0: add      w16, w16, #0x3a8
    0x1001f08e4: sub      w17, w12, #0x167
    0x1001f08e8: eor      w17, w11, w17
    0x1001f08ec: cmp      w16, w17
    0x1001f08f0: cset     w17, lo
## target 0x1001f70e8
    0x1001f70e8: mov      w8, #0x4c
    0x1001f70ec: movk     w8, #0x9b54, lsl #16
    0x1001f70f0: add      w8, w19, w8
    0x1001f70f4: mov      w9, #0x892a
    0x1001f70f8: movk     w9, #0x3b5, lsl #16
    0x1001f70fc: add      w21, w19, w9
    0x1001f7100: mov      w9, #0x77bb
    0x1001f7104: movk     w9, #0xfc4a, lsl #16
    0x1001f7108: and      w25, w21, w9
    0x1001f710c: adrp     x27, #0x100400000
    0x1001f7110: ldr      w9, [x27, #0xb08]
    0x1001f7114: adrp     x22, #0x100400000
    0x1001f7118: ldr      w10, [x22, #0xae0]
    0x1001f711c: add      w9, w10, w9
    0x1001f7120: mov      x24, #0x365d
    0x1001f7124: movk     x24, #0x5bfd, lsl #16
    0x1001f7128: movk     x24, #0x8d9c, lsl #32
    0x1001f712c: movk     x24, #0xc9a, lsl #48
    0x1001f7130: eor      w9, w9, w24
    0x1001f7134: mov      w23, #0x893d
    0x1001f7138: movk     w23, #0xda48, lsl #16
    0x1001f713c: mul      w9, w9, w23
    0x1001f7140: adrp     x10, #0x1003a3000
    0x1001f7144: add      x10, x10, #0x880  ; ptr 0x1003a3880
    0x1001f7148: add      x10, x10, w9, uxtb
    0x1001f714c: ldrb     w10, [x10]
    0x1001f7150: mov      w11, #0x52
    0x1001f7154: eor      w10, w10, w11
    0x1001f7158: mov      w11, #0x2540
    0x1001f715c: movk     w11, #0x4029, lsl #16
    0x1001f7160: adrp     x12, #0x1003a3000
    0x1001f7164: add      x12, x12, #0x980  ; ptr 0x1003a3980
    0x1001f7168: ldrb     w10, [x12, w10, uxtw]
    0x1001f716c: orr      w20, w8, w11
    0x1001f7170: eor      w8, w9, w10
    0x1001f7174: and      w8, w8, #0xff
    0x1001f7178: add      w8, w8, #0x758
    0x1001f717c: adrp     x26, #0x1003e3000
    0x1001f7180: add      x26, x26, #0xfb0  ; ptr 0x1003e3fb0
    0x1001f7184: ldr      x8, [x26, w8, uxtw #3]
    0x1001f7188: mov      w0, #0x404
    0x1001f718c: mov      x17, #0xf5d9
    0x1001f7190: blraa    x8, x17
    0x1001f7194: mov      x30, x26
    0x1001f7198: stp      xzr, xzr, [sp, #0x180]
    0x1001f719c: mov      x11, #0
    0x1001f71a0: str      xzr, [sp, #0x170]
    0x1001f71a4: stur     xzr, [x29, #-0xf0]
    0x1001f71a8: str      xzr, [sp, #0x198]
    0x1001f71ac: str      xzr, [sp, #0x178]
    0x1001f71b0: cmp      x0, #0
    0x1001f71b4: cset     w8, eq
    0x1001f71b8: eor      w8, w21, w8
    0x1001f71bc: and      w8, w8, #1
    0x1001f71c0: mov      w9, #0xdc70
    0x1001f71c4: movk     w9, #0x2482, lsl #16
    0x1001f71c8: add      w9, w20, w9
    0x1001f71cc: mul      w8, w8, w9
    0x1001f71d0: eor      w8, w8, w19
    0x1001f71d4: ldr      x8, [x26, w8, sxtw #3]
    0x1001f71d8: mov      w9, #-0xa785
    0x1001f71dc: str      w9, [sp, #0x16c]
    0x1001f71e0: mov      x17, #0x183c
    0x1001f71e4: braa     x8, x17
    0x1001f71e8: stur     x0, [x29, #-0xf0]
    0x1001f71ec: mov      w8, #0x4591
    0x1001f71f0: movk     w8, #0xbb7a, lsl #16
    0x1001f71f4: mov      w15, #0x4406
    0x1001f71f8: movk     w15, #0x71ef, lsl #16
    0x1001f71fc: mov      w14, #0x8856
    0x1001f7200: movk     w14, #0x46e0, lsl #16
    0x1001f7204: mov      w9, #0x242a
## target 0x1001f78bc
    0x1001f78bc: mov      x26, x0
    0x1001f78c0: ldr      w8, [sp, #0x128]
    0x1001f78c4: ldur     w3, [x29, #-0xfc]
    0x1001f78c8: eor      w8, w8, w3
    0x1001f78cc: mov      w9, #0x72fc
    0x1001f78d0: movk     w9, #0x3ea9, lsl #16
    0x1001f78d4: eor      w8, w8, w9
    0x1001f78d8: mov      w9, #0xb336
    0x1001f78dc: movk     w9, #0xe3d0, lsl #16
    0x1001f78e0: add      w9, w9, w8, lsl #1
    0x1001f78e4: mov      w10, #0xbb94
    0x1001f78e8: movk     w10, #0xbaa6, lsl #16
    0x1001f78ec: and      w9, w9, w10
    0x1001f78f0: sub      w8, w8, w9
    0x1001f78f4: mov      w9, #0xb765
    0x1001f78f8: movk     w9, #0x4f3b, lsl #16
    0x1001f78fc: add      w8, w8, w9
    0x1001f7900: mov      w9, #0x5dca
    0x1001f7904: movk     w9, #0x5d53, lsl #16
    0x1001f7908: eor      w8, w8, w9
    0x1001f790c: mov      w9, #0x8711
    0x1001f7910: movk     w9, #0x546b, lsl #16
    0x1001f7914: ldr      w10, [sp, #0xf8]
    0x1001f7918: eor      w9, w10, w9
    0x1001f791c: stur     w9, [x29, #-0xe8]
    0x1001f7920: add      w8, w8, w9
    0x1001f7924: mov      w9, #0x98e2
    0x1001f7928: movk     w9, #0x51e6, lsl #16
    0x1001f792c: and      w9, w9, w8, lsl #1
    0x1001f7930: sub      w8, w8, w9
    0x1001f7934: mov      w9, #0x4c71
    0x1001f7938: movk     w9, #0xa8f3, lsl #16
    0x1001f793c: add      w8, w8, w9
    0x1001f7940: and      w8, w8, #0xfffffffe
    0x1001f7944: mov      w9, #0x7909
    0x1001f7948: movk     w9, #0xdf2, lsl #16
    0x1001f794c: eor      w8, w8, w9
    0x1001f7950: ldr      w9, [sp, #0x154]
    0x1001f7954: ldr      w10, [sp, #0x150]
    0x1001f7958: eor      w9, w10, w9
    0x1001f795c: ldr      w10, [sp, #0x158]
    0x1001f7960: eor      w9, w9, w10
    0x1001f7964: mov      w10, #0xa71c
    0x1001f7968: movk     w10, #0xc406, lsl #16
    0x1001f796c: eor      w28, w10, w9, lsr #8
    0x1001f7970: mov      w9, #0x516a
    0x1001f7974: movk     w9, #0xf2c1, lsl #16
    0x1001f7978: mul      w9, w8, w9
    0x1001f797c: lsl      w10, w8, #1
    0x1001f7980: mov      w11, #0x574b
    0x1001f7984: movk     w11, #0x69f, lsl #16
    0x1001f7988: mul      w11, w8, w11
    0x1001f798c: mvn      w11, w11
    0x1001f7990: mov      w12, #0xff
    0x1001f7994: mov      w13, #0x5b40
    0x1001f7998: movk     w13, #0x261, lsl #16
    0x1001f799c: mov      w14, #0xbd5a
    0x1001f79a0: movk     w14, #0x4c2, lsl #16
    0x1001f79a4: mov      w15, #0xad
    0x1001f79a8: mov      w16, #0x5e6
    0x1001f79ac: mov      w0, #0x7fff
    0x1001f79b0: movk     w0, #0xe850, lsl #16
    0x1001f79b4: mov      w1, #0xc03c
    0x1001f79b8: movk     w1, #0xdbd7, lsl #16
    0x1001f79bc: adrp     x2, #0x10037a000
    0x1001f79c0: add      x2, x2, #0xe40  ; ptr 0x10037ae40
    0x1001f79c4: ldr      w17, [sp, #0x2c]
    0x1001f79c8: ldr      w4, [sp, #0xd8]
    0x1001f79cc: eor      w17, w4, w17
    0x1001f79d0: eor      w3, w17, w3
    0x1001f79d4: mov      w4, #0xef54
    0x1001f79d8: movk     w4, #0x803a, lsl #16
## target 0x1001f7a90
    0x1001f7a90: mov      w8, #0xdcd
    0x1001f7a94: movk     w8, #0x6e9, lsl #16
    0x1001f7a98: add      w8, w19, w8
    0x1001f7a9c: adrp     x27, #0x100400000
    0x1001f7aa0: ldr      w9, [x27, #0xb08]
    0x1001f7aa4: adrp     x22, #0x100400000
    0x1001f7aa8: ldr      w10, [x22, #0xae0]
    0x1001f7aac: sub      w9, w10, w9
    0x1001f7ab0: eor      w9, w9, w23
    0x1001f7ab4: mov      x24, x23
    0x1001f7ab8: mov      w23, #0x893d
    0x1001f7abc: movk     w23, #0xda48, lsl #16
    0x1001f7ac0: mul      w9, w9, w23
    0x1001f7ac4: adrp     x10, #0x1003a3000
    0x1001f7ac8: add      x10, x10, #0x480  ; ptr 0x1003a3480
    0x1001f7acc: add      x10, x10, w9, uxtb
    0x1001f7ad0: ldrb     w10, [x10]
    0x1001f7ad4: mov      w11, #0x56
    0x1001f7ad8: eor      w10, w10, w11
    0x1001f7adc: mov      w11, #0xeeff
    0x1001f7ae0: movk     w11, #0xf916, lsl #16
    0x1001f7ae4: adrp     x12, #0x1003a3000
    0x1001f7ae8: add      x12, x12, #0x580  ; ptr 0x1003a3580
    0x1001f7aec: ldrb     w10, [x12, w10, uxtw]
    0x1001f7af0: and      w25, w8, w11
    0x1001f7af4: eor      w8, w9, w10
    0x1001f7af8: and      w8, w8, #0xff
    0x1001f7afc: add      w8, w8, #0x6d6
    0x1001f7b00: ldr      x8, [x30, w8, uxtw #3]
    0x1001f7b04: mov      w0, #0x408
    0x1001f7b08: mov      x17, #0xf5d9
    0x1001f7b0c: blraa    x8, x17
    0x1001f7b10: adrp     x30, #0x1003e3000
    0x1001f7b14: add      x30, x30, #0xfb0  ; ptr 0x1003e3fb0
    0x1001f7b18: stp      xzr, xzr, [sp, #0x180]
    0x1001f7b1c: mov      x11, #0
    0x1001f7b20: stp      xzr, x26, [sp, #0x170]
    0x1001f7b24: cmp      x0, #0
    0x1001f7b28: cset     w8, eq
    0x1001f7b2c: mov      w9, #0x2a0
    0x1001f7b30: eor      w9, w25, w9
    0x1001f7b34: mul      w8, w8, w9
    0x1001f7b38: eor      w8, w8, w19
    0x1001f7b3c: ldr      x8, [x30, w8, sxtw #3]
    0x1001f7b40: mov      w9, #-0xa785
    0x1001f7b44: str      w9, [sp, #0x16c]
    0x1001f7b48: mov      x17, #0x83bc
    0x1001f7b4c: braa     x8, x17
    0x1001f7b50: sub      w8, w19, #0x1ed
    0x1001f7b54: mov      x7, x0
    0x1001f7b58: mov      w9, #0xaf6f
    0x1001f7b5c: movk     w9, #0xd3ed, lsl #16
    0x1001f7b60: mov      w12, #0x4b9c
    0x1001f7b64: movk     w12, #0x2c12, lsl #16
    0x1001f7b68: mov      w10, #0xed95
    0x1001f7b6c: movk     w10, #0xbcb7, lsl #16
    0x1001f7b70: add      w8, w8, w10
    0x1001f7b74: mov      w10, #0x5ff9
    0x1001f7b78: movk     w10, #0x6f5a, lsl #16
    0x1001f7b7c: and      w10, w8, w10
    0x1001f7b80: mov      w8, #0x7ba2
    0x1001f7b84: movk     w8, #0xf173, lsl #16
    0x1001f7b88: add      w8, w10, w8
    0x1001f7b8c: ldr      w16, [sp, #0x124]
    0x1001f7b90: eor      w8, w8, w16
    0x1001f7b94: mov      w11, #0x54e8
    0x1001f7b98: movk     w11, #0x2346, lsl #16
    0x1001f7b9c: add      w13, w11, w8, lsl #1
    0x1001f7ba0: mov      w17, #0x79ea
    0x1001f7ba4: movk     w17, #0x3d30, lsl #16
    0x1001f7ba8: and      w13, w13, w17
    0x1001f7bac: sub      w8, w8, w13
## target 0x1001f8130
    0x1001f8130: mov      x25, x0
    0x1001f8134: mov      w8, #0x3989
    0x1001f8138: movk     w8, #0x4d93, lsl #16
    0x1001f813c: ldr      w9, [sp, #0xc8]
    0x1001f8140: eor      w9, w9, w8
    0x1001f8144: mov      w10, #0x1334
    0x1001f8148: movk     w10, #0x4cc9, lsl #16
    0x1001f814c: add      w11, w10, w9, lsl #1
    0x1001f8150: mov      w12, #0x8856
    0x1001f8154: movk     w12, #0x46e0, lsl #16
    0x1001f8158: and      w11, w11, w12
    0x1001f815c: sub      w9, w9, w11
    0x1001f8160: mov      w11, #0xcdc5
    0x1001f8164: movk     w11, #0x89d4, lsl #16
    0x1001f8168: add      w9, w9, w11
    0x1001f816c: eor      w8, w9, w8
    0x1001f8170: add      w9, w10, w8, lsl #1
    0x1001f8174: and      w9, w9, w12
    0x1001f8178: sub      w8, w8, w9
    0x1001f817c: add      w8, w8, w11
    0x1001f8180: and      w8, w8, #0xfffffffe
    0x1001f8184: mov      w9, #0xd13f
    0x1001f8188: movk     w9, #0x618d, lsl #16
    0x1001f818c: eor      w8, w8, w9
    0x1001f8190: mov      w9, #0xfb7f
    0x1001f8194: movk     w9, #0x7dff, lsl #16
    0x1001f8198: add      w9, w9, #0x34e
    0x1001f819c: mov      w10, #0xec74
    0x1001f81a0: movk     w10, #0xfac0, lsl #16
    0x1001f81a4: msub     w9, w8, w9, w10
    0x1001f81a8: mov      w10, #0x266
    0x1001f81ac: movk     w10, #0x400, lsl #16
    0x1001f81b0: mul      w10, w8, w10
    0x1001f81b4: lsl      w11, w8, #1
    0x1001f81b8: mov      w12, #0xff
    0x1001f81bc: sub      w21, w19, #0x165
    0x1001f81c0: mov      w13, #0xd8e8
    0x1001f81c4: movk     w13, #0xf581, lsl #16
    0x1001f81c8: sub      w14, w19, #0x3bb
    0x1001f81cc: mov      w15, #0xca
    0x1001f81d0: adrp     x16, #0x1003a3000
    0x1001f81d4: add      x16, x16, #0x60  ; ptr 0x1003a3060
    0x1001f81d8: mov      w0, #0x38a
    0x1001f81dc: movk     w0, #0xef7d, lsl #16
    0x1001f81e0: mov      w1, #0xdd5a
    0x1001f81e4: movk     w1, #0x9911, lsl #16
    0x1001f81e8: mov      w2, #0x7072
    0x1001f81ec: movk     w2, #0x4447, lsl #16
    0x1001f81f0: ldp      w3, w17, [sp, #0x1c]
    0x1001f81f4: eor      w17, w17, w3
    0x1001f81f8: ldr      w3, [sp, #0x194]
    0x1001f81fc: eor      w3, w17, w3
    0x1001f8200: mov      w4, #0x3a72
    0x1001f8204: movk     w4, #0x28bc, lsl #16
    0x1001f8208: mov      w5, #0x74
    0x1001f820c: mov      w6, #0x73
    0x1001f8210: mov      x23, x22
    0x1001f8214: and      w17, w10, w13
    0x1001f8218: sub      w17, w9, w17
    0x1001f821c: eor      w7, w17, w20
    0x1001f8220: and      w7, w7, w14
    0x1001f8224: eor      w7, w7, w15
    0x1001f8228: ldr      w7, [x16, w7, uxtw #2]
    0x1001f822c: add      w22, w0, w7, lsl #1
    0x1001f8230: and      w22, w22, w1
    0x1001f8234: sub      w7, w7, w22
    0x1001f8238: add      w7, w7, w2
    0x1001f823c: eor      w22, w3, w7
    0x1001f8240: eor      w22, w22, w7, lsr #4
    0x1001f8244: eor      w7, w22, w7, lsr #1
    0x1001f8248: eor      w7, w7, w4
    0x1001f824c: and      w17, w17, #0xff
## target 0x1001f834c
    0x1001f834c: ldr      w8, [x27, #0xb08]
    0x1001f8350: ldr      w9, [x22, #0xae0]
    0x1001f8354: add      w8, w9, w8
    0x1001f8358: eor      w8, w8, w24
    0x1001f835c: mul      w8, w8, w23
    0x1001f8360: adrp     x28, #0x1003a3000
    0x1001f8364: add      x28, x28, #0xc80  ; ptr 0x1003a3c80
    0x1001f8368: add      x9, x28, w8, uxtb
    0x1001f836c: ldrb     w9, [x9]
    0x1001f8370: mov      w19, #0xfd
    0x1001f8374: eor      w9, w9, w19
    0x1001f8378: adrp     x26, #0x1003a3000
    0x1001f837c: add      x26, x26, #0xd80  ; ptr 0x1003a3d80
    0x1001f8380: ldrb     w9, [x26, w9, uxtw]
    0x1001f8384: add      w20, w25, #0x3a1
    0x1001f8388: eor      w8, w8, w9
    0x1001f838c: and      w8, w8, #0xff
    0x1001f8390: add      w8, w8, #0x76d
    0x1001f8394: ldr      x8, [x30, w8, uxtw #3]
    0x1001f8398: ldur     x0, [x29, #-0xd8]
    0x1001f839c: mov      x21, x11
    0x1001f83a0: mov      x17, #0xb02
    0x1001f83a4: blraa    x8, x17
    0x1001f83a8: ldr      w8, [x27, #0xb08]
    0x1001f83ac: ldr      w9, [x22, #0xae0]
    0x1001f83b0: add      w8, w9, w8
    0x1001f83b4: eor      w8, w8, w24
    0x1001f83b8: mul      w8, w8, w23
    0x1001f83bc: adrp     x9, #0x1003a3000
    0x1001f83c0: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x1001f83c4: add      x9, x9, w8, uxtb
    0x1001f83c8: ldrb     w9, [x9]
    0x1001f83cc: mov      w10, #0x72
    0x1001f83d0: eor      w9, w9, w10
    0x1001f83d4: adrp     x10, #0x1003a3000
    0x1001f83d8: add      x10, x10, #0x580  ; ptr 0x1003a3580
    0x1001f83dc: ldrb     w9, [x10, w9, uxtw]
    0x1001f83e0: eor      w8, w8, w9
    0x1001f83e4: and      w8, w8, #0xff
    0x1001f83e8: add      w8, w8, #0x72c
    0x1001f83ec: adrp     x9, #0x1003e3000
    0x1001f83f0: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x1001f83f4: ldr      x8, [x9, w8, uxtw #3]
    0x1001f83f8: mov      x0, x21
    0x1001f83fc: mov      x17, #0xb02
    0x1001f8400: blraa    x8, x17
    0x1001f8404: ldr      w8, [x27, #0xb08]
    0x1001f8408: ldr      w9, [x22, #0xae0]
    0x1001f840c: eor      w8, w8, w24
    0x1001f8410: eor      w8, w8, w9
    0x1001f8414: mul      w8, w8, w23
    0x1001f8418: add      x9, x28, w8, uxtb
    0x1001f841c: ldrb     w9, [x9]
    0x1001f8420: eor      w9, w9, w19
    0x1001f8424: ldrb     w9, [x26, w9, uxtw]
    0x1001f8428: eor      w8, w8, w9
    0x1001f842c: and      w8, w8, #0xff
    0x1001f8430: add      w8, w8, #0x76d
    0x1001f8434: adrp     x9, #0x1003e3000
    0x1001f8438: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x1001f843c: ldr      x8, [x9, w8, uxtw #3]
    0x1001f8440: ldr      x0, [sp, #0x198]
    0x1001f8444: mov      x17, #0xb02
    0x1001f8448: blraa    x8, x17
    0x1001f844c: ldr      w8, [x27, #0xb08]
    0x1001f8450: ldr      w9, [x22, #0xae0]
    0x1001f8454: sub      w8, w9, w8
    0x1001f8458: eor      w8, w8, w24
    0x1001f845c: mul      w8, w8, w23
    0x1001f8460: adrp     x25, #0x1003a3000
    0x1001f8464: add      x25, x25, #0x880  ; ptr 0x1003a3880
    0x1001f8468: add      x9, x25, w8, uxtb
## target 0x100200ab4
    0x100200ab4: eor      w8, w1, w0
    0x100200ab8: tst      x8, #7
    0x100200abc: b.eq     #0x100200aec
    0x100200ac0: add      w8, w2, #7
    0x100200ac4: cmp      w8, #8
    0x100200ac8: b.lo     #0x100200c44
    0x100200acc: lsr      w8, w8, #3
    0x100200ad0: and      x9, x2, #7
    0x100200ad4: cmp      x9, #3
    0x100200ad8: b.gt     #0x100200b20
    0x100200adc: cmp      x9, #1
    0x100200ae0: b.gt     #0x100200bcc
    0x100200ae4: cbz      x9, #0x100200bfc
    0x100200ae8: b        #0x100200c34
    0x100200aec: neg      w8, w0
    0x100200af0: and      w8, w8, #7
    0x100200af4: cmp      w8, #3
    0x100200af8: b.gt     #0x100200b0c
    0x100200afc: cmp      w8, #1
    0x100200b00: b.gt     #0x100200b34
    0x100200b04: cbnz     w8, #0x100200b78
    0x100200b08: b        #0x100200b80
    0x100200b0c: cmp      w8, #5
    0x100200b10: b.gt     #0x100200b40
    0x100200b14: cmp      w8, #4
    0x100200b18: b.ne     #0x100200b58
    0x100200b1c: b        #0x100200b60
    0x100200b20: cmp      x9, #5
    0x100200b24: b.gt     #0x100200bd8
    0x100200b28: cmp      x9, #4
    0x100200b2c: b.ne     #0x100200c14
    0x100200b30: b        #0x100200c1c
    0x100200b34: cmp      w8, #2
    0x100200b38: b.ne     #0x100200b68
    0x100200b3c: b        #0x100200b70
    0x100200b40: cmp      w8, #6
    0x100200b44: b.eq     #0x100200b50
    0x100200b48: ldrb     w9, [x0], #1
    0x100200b4c: strb     w9, [x1], #1
    0x100200b50: ldrb     w9, [x0], #1
    0x100200b54: strb     w9, [x1], #1
    0x100200b58: ldrb     w9, [x0], #1
    0x100200b5c: strb     w9, [x1], #1
    0x100200b60: ldrb     w9, [x0], #1
    0x100200b64: strb     w9, [x1], #1
    0x100200b68: ldrb     w9, [x0], #1
    0x100200b6c: strb     w9, [x1], #1
    0x100200b70: ldrb     w9, [x0], #1
    0x100200b74: strb     w9, [x1], #1
    0x100200b78: ldrb     w9, [x0], #1
    0x100200b7c: strb     w9, [x1], #1
    0x100200b80: subs     x8, x2, x8
    0x100200b84: csel     x8, xzr, x8, lo
    0x100200b88: cmp      x8, #8
    0x100200b8c: b.lo     #0x100200c90
    0x100200b90: lsr      x9, x8, #3
    0x100200b94: add      x9, x9, #7
    0x100200b98: lsr      x9, x9, #3
    0x100200b9c: ubfx     x10, x8, #3, #3
    0x100200ba0: cmp      x10, #3
    0x100200ba4: b.gt     #0x100200bb8
    0x100200ba8: cmp      x10, #1
    0x100200bac: b.gt     #0x100200be4
    0x100200bb0: cbz      x10, #0x100200c48
    0x100200bb4: b        #0x100200c80
    0x100200bb8: cmp      x10, #5
    0x100200bbc: b.gt     #0x100200bf0
    0x100200bc0: cmp      x10, #4
    0x100200bc4: b.ne     #0x100200c60
    0x100200bc8: b        #0x100200c68
    0x100200bcc: cmp      x9, #2
    0x100200bd0: b.ne     #0x100200c24
## target 0x100200d10
    0x100200d10: neg      w8, w0
    0x100200d14: and      x8, x8, #7
    0x100200d18: cmp      x2, x8
    0x100200d1c: csel     x8, x2, x8, lo
    0x100200d20: cmp      w8, #3
    0x100200d24: b.gt     #0x100200d38
    0x100200d28: cmp      w8, #1
    0x100200d2c: b.gt     #0x100200d4c
    0x100200d30: cbnz     w8, #0x100200d78
    0x100200d34: b        #0x100200d7c
    0x100200d38: cmp      w8, #5
    0x100200d3c: b.gt     #0x100200d58
    0x100200d40: cmp      w8, #4
    0x100200d44: b.ne     #0x100200d68
    0x100200d48: b        #0x100200d6c
    0x100200d4c: cmp      w8, #2
    0x100200d50: b.ne     #0x100200d70
    0x100200d54: b        #0x100200d74
    0x100200d58: cmp      w8, #6
    0x100200d5c: b.eq     #0x100200d64
    0x100200d60: strb     w1, [x0], #1
    0x100200d64: strb     w1, [x0], #1
    0x100200d68: strb     w1, [x0], #1
    0x100200d6c: strb     w1, [x0], #1
    0x100200d70: strb     w1, [x0], #1
    0x100200d74: strb     w1, [x0], #1
    0x100200d78: strb     w1, [x0], #1
    0x100200d7c: sub      x8, x2, x8
    0x100200d80: cmp      x8, #8
    0x100200d84: b.lo     #0x100200e10
    0x100200d88: mov      w9, w1
    0x100200d8c: mov      x10, #0x101010101010101
    0x100200d90: mul      x9, x9, x10
    0x100200d94: lsr      x10, x8, #3
    0x100200d98: add      x10, x10, #7
    0x100200d9c: lsr      x10, x10, #3
    0x100200da0: ubfx     x11, x8, #3, #3
    0x100200da4: cmp      x11, #3
    0x100200da8: b.gt     #0x100200dbc
    0x100200dac: cmp      x11, #1
    0x100200db0: b.gt     #0x100200dd0
    0x100200db4: cbz      x11, #0x100200de8
    0x100200db8: b        #0x100200e04
    0x100200dbc: cmp      x11, #5
    0x100200dc0: b.gt     #0x100200ddc
    0x100200dc4: cmp      x11, #4
    0x100200dc8: b.ne     #0x100200df4
    0x100200dcc: b        #0x100200df8
    0x100200dd0: cmp      x11, #2
    0x100200dd4: b.ne     #0x100200dfc
    0x100200dd8: b        #0x100200e00
    0x100200ddc: cmp      x11, #6
    0x100200de0: b.ne     #0x100200dec
    0x100200de4: b        #0x100200df0
    0x100200de8: str      x9, [x0], #8
    0x100200dec: str      x9, [x0], #8
    0x100200df0: str      x9, [x0], #8
    0x100200df4: str      x9, [x0], #8
    0x100200df8: str      x9, [x0], #8
    0x100200dfc: str      x9, [x0], #8
    0x100200e00: str      x9, [x0], #8
    0x100200e04: str      x9, [x0], #8
    0x100200e08: subs     x10, x10, #1
    0x100200e0c: b.ne     #0x100200de8
    0x100200e10: and      x8, x8, #7
    0x100200e14: cmp      x8, #3
    0x100200e18: b.gt     #0x100200e2c
    0x100200e1c: cmp      x8, #1
    0x100200e20: b.gt     #0x100200e40
    0x100200e24: cbnz     x8, #0x100200e6c
    0x100200e28: ret      
## target 0x100200e74  [PAC-HEAD]
    0x100200e74: pacibsp  
    0x100200e78: stp      x28, x27, [sp, #-0x60]!
    0x100200e7c: stp      x26, x25, [sp, #0x10]
    0x100200e80: stp      x24, x23, [sp, #0x20]
    0x100200e84: stp      x22, x21, [sp, #0x30]
    0x100200e88: stp      x20, x19, [sp, #0x40]
    0x100200e8c: stp      x29, x30, [sp, #0x50]
    0x100200e90: add      x29, sp, #0x50
    0x100200e94: mov      w9, #0x1870
    0x100200e98: adrp     x17, #0x1003fb000
    0x100200e9c: add      x17, x17, #0x558  ; ptr 0x1003fb558
    0x100200ea0: ldr      x16, [x17]
    0x100200ea4: blraa    x16, x17
    0x100200ea8: sub      sp, sp, #1, lsl #12
    0x100200eac: sub      sp, sp, #0x870
    0x100200eb0: add      x15, sp, #1, lsl #12
    0x100200eb4: add      x15, x15, #0x721
    0x100200eb8: adrp     x8, #0x1003fb000
    0x100200ebc: ldr      x8, [x8, #0x4a8]
    0x100200ec0: ldr      x8, [x8]
    0x100200ec4: stur     x8, [x29, #-0x68]
    0x100200ec8: mov      x10, #0x365d
    0x100200ecc: movk     x10, #0x5bfd, lsl #16
    0x100200ed0: movk     x10, #0x8d9c, lsl #32
    0x100200ed4: movk     x10, #0xc9a, lsl #48
    0x100200ed8: mov      w24, #0x893d
    0x100200edc: movk     w24, #0xda48, lsl #16
    0x100200ee0: adrp     x12, #0x100400000
    0x100200ee4: ldr      x8, [x12, #0xae8]
    0x100200ee8: adrp     x11, #0x100400000
    0x100200eec: ldr      x9, [x11, #0xae0]
    0x100200ef0: add      x8, x9, x8
    0x100200ef4: add      x9, sp, #0xcc8
    0x100200ef8: eor      x8, x8, x9
    0x100200efc: madd     x9, x8, x24, x10
    0x100200f00: eor      x8, x8, x10
    0x100200f04: mul      x8, x8, x24
    0x100200f08: str      x9, [x12, #0xae8]
    0x100200f0c: str      x8, [x11, #0xae0]
    0x100200f10: ldr      x8, [x1]
    0x100200f14: add      x8, x8, #0x70  ; ptr 0x1003fb070
    0x100200f18: mov      x9, #0x59b4
    0x100200f1c: movk     x9, #0x12be, lsl #16
    0x100200f20: movk     x9, #0x3eae, lsl #32
    0x100200f24: movk     x9, #0x25d8, lsl #48
    0x100200f28: str      x8, [x1]
    0x100200f2c: orr      x8, x9, x0, lsl #1
    0x100200f30: sub      x8, x8, x0
    0x100200f34: mov      x9, #0xd326
    0x100200f38: movk     x9, #0xf6a0, lsl #16
    0x100200f3c: movk     x9, #0xe0a8, lsl #32
    0x100200f40: movk     x9, #0xed13, lsl #48
    0x100200f44: add      x8, x8, x9
    0x100200f48: mov      x9, #0x5c34
    0x100200f4c: movk     x9, #0x22c3, lsl #16
    0x100200f50: movk     x9, #0x5152, lsl #32
    0x100200f54: movk     x9, #0x7f4, lsl #48
    0x100200f58: eor      x8, x8, x9
    0x100200f5c: mov      w9, #0xb851
    0x100200f60: movk     w9, #0x6696, lsl #16
    0x100200f64: mul      x12, x8, x9
    0x100200f68: ldr      w8, [x0, #0x4c]
    0x100200f6c: eor      w8, w8, w12
    0x100200f70: str      x8, [sp, #0x580]
    0x100200f74: add      w13, w8, #0x25e
    0x100200f78: str      xzr, [sp, #0xaf8]
    0x100200f7c: mov      x8, #0x9782
    0x100200f80: movk     x8, #0xe750, lsl #16
    0x100200f84: movk     x8, #0x37b9, lsl #32
    0x100200f88: movk     x8, #0x1cb8, lsl #48
    0x100200f8c: add      x9, sp, #0x958
    0x100200f90: add      x19, x9, x8
## target 0x10020229c
    0x10020229c: mov      x9, x22
    0x1002022a0: add      w22, w22, #1
    0x1002022a4: mov      w12, #0xc74
    0x1002022a8: movk     w12, #0x9f85, lsl #16
    0x1002022ac: add      w10, w9, w12
    0x1002022b0: adrp     x13, #0x100400000
    0x1002022b4: add      x13, x13, #0xf0  ; ptr 0x1004000f0
    0x1002022b8: ldr      w10, [x13, w10, uxtw #2]
    0x1002022bc: add      w11, w22, w12
    0x1002022c0: add      w12, w26, #2
    0x1002022c4: eor      w12, w10, w12
    0x1002022c8: eor      w10, w12, w10, lsr #30
    0x1002022cc: mov      w12, #0x16ca
    0x1002022d0: movk     w12, #0xbab1, lsl #16
    0x1002022d4: mul      w12, w10, w12
    0x1002022d8: mov      w15, #0xe100
    0x1002022dc: movk     w15, #0x9553, lsl #16
    0x1002022e0: and      w12, w12, w15
    0x1002022e4: neg      w12, w12
    0x1002022e8: mov      w15, #0x8b65
    0x1002022ec: movk     w15, #0x5d58, lsl #16
    0x1002022f0: madd     w10, w10, w15, w12
    0x1002022f4: ldr      w12, [x13, w11, uxtw #2]
    0x1002022f8: mov      w15, #0xf080
    0x1002022fc: movk     w15, #0x4aa9, lsl #16
    0x100202300: add      w10, w10, w15
    0x100202304: mov      w15, #0xaf74
    0x100202308: movk     w15, #0xdce4, lsl #16
    0x10020230c: eor      w12, w12, w15
    0x100202310: eor      w10, w12, w10
    0x100202314: sub      w10, w10, w9
    0x100202318: mov      w12, #0xe716
    0x10020231c: movk     w12, #0xf5, lsl #16
    0x100202320: add      w12, w12, w10, lsl #1
    0x100202324: mov      w15, #0xbfe8
    0x100202328: movk     w15, #0x2c9a, lsl #16
    0x10020232c: and      w12, w12, w15
    0x100202330: sub      w10, w10, w12
    0x100202334: mov      w12, #0x537f
    0x100202338: movk     w12, #0xf6c8, lsl #16
    0x10020233c: add      w10, w10, w12
    0x100202340: str      w10, [x13, w11, uxtw #2]
    0x100202344: mov      w10, #0x181e
    0x100202348: movk     w10, #0xf57f, lsl #16
    0x10020234c: add      w10, w8, w10
    0x100202350: mov      w11, #0xe47a
    0x100202354: movk     w11, #0xa80, lsl #16
    0x100202358: add      w11, w10, w11
    0x10020235c: ldr      x11, [x14, w11, sxtw #3]
    0x100202360: str      x11, [sp, #0xa98]
    0x100202364: sub      w11, w10, #0x2b
    0x100202368: str      w11, [sp, #0xaa0]
    0x10020236c: mov      w11, #0x7d
    0x100202370: eor      w11, w10, w11
    0x100202374: str      w10, [sp, #0xab0]
    0x100202378: str      w11, [sp, #0xac0]
    0x10020237c: mov      x11, #0x2e7d
    0x100202380: movk     x11, #0x500a, lsl #16
    0x100202384: movk     x11, #0xba15, lsl #32
    0x100202388: movk     x11, #0x2c55, lsl #48
    0x10020238c: orr      w10, w11, w19
    0x100202390: and      w11, w19, w11
    0x100202394: sub      w10, w10, w11
    0x100202398: mov      w11, #0x22ad
    0x10020239c: movk     w11, #0xc43c, lsl #16
    0x1002023a0: eor      w10, w10, w11
    0x1002023a4: mov      w11, #0x642d
    0x1002023a8: movk     w11, #0x5ec, lsl #16
    0x1002023ac: mov      w12, #0x958d
    0x1002023b0: movk     w12, #0xc8e3, lsl #16
    0x1002023b4: madd     w10, w10, w11, w12
    0x1002023b8: add      w8, w10, w8
## target 0x100202e0c
    0x100202e0c: mov      w9, #0x490
    0x100202e10: eor      w9, w8, w9
    0x100202e14: ldr      x10, [sp, #0x540]
    0x100202e18: cmp      x10, #0
    0x100202e1c: cset     w10, ne
    0x100202e20: mov      w11, #-0x49d
    0x100202e24: eor      w11, w8, w11
    0x100202e28: add      w9, w9, w11
    0x100202e2c: mul      w9, w9, w10
    0x100202e30: eor      w8, w9, w8
    0x100202e34: ldr      x8, [x2, w8, sxtw #3]
    0x100202e38: mov      w0, #-0xa427
    0x100202e3c: mov      x17, #0xc973
    0x100202e40: braa     x8, x17
    0x100202e44: adrp     x8, #0x100400000
    0x100202e48: ldr      w8, [x8, #0xae8]
    0x100202e4c: adrp     x9, #0x100400000
    0x100202e50: ldr      w9, [x9, #0xae0]
    0x100202e54: mov      x10, #0x365d
    0x100202e58: movk     x10, #0x5bfd, lsl #16
    0x100202e5c: movk     x10, #0x8d9c, lsl #32
    0x100202e60: movk     x10, #0xc9a, lsl #48
    0x100202e64: eor      w8, w8, w10
    0x100202e68: eor      w8, w8, w9
    0x100202e6c: mul      w8, w8, w15
    0x100202e70: adrp     x9, #0x1003a3000
    0x100202e74: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x100202e78: add      x9, x9, w8, uxtb
    0x100202e7c: ldrb     w9, [x9]
    0x100202e80: mov      w10, #0x73
    0x100202e84: eor      w9, w9, w10
    0x100202e88: adrp     x10, #0x1003a3000
    0x100202e8c: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x100202e90: ldrb     w9, [x10, w9, uxtw]
    0x100202e94: eor      w8, w8, w9
    0x100202e98: and      w8, w8, #0xff
    0x100202e9c: add      w8, w8, #0x6f8
    0x100202ea0: ldr      x8, [x2, w8, uxtw #3]
    0x100202ea4: ldr      x0, [sp, #0x540]
    0x100202ea8: b        #0x1002060dc
    0x100202eac: mov      w14, #0x50f
    0x100202eb0: eor      w14, w15, w14
    0x100202eb4: mov      w16, #0x24a
    0x100202eb8: mul      w14, w14, w16
    0x100202ebc: mov      w16, #0x44f
    0x100202ec0: eor      w16, w15, w16
    0x100202ec4: add      w16, w16, w16, lsl #1
    0x100202ec8: add      w13, w16, w13
    0x100202ecc: add      w13, w13, w14
    0x100202ed0: cmp      w12, w13
    0x100202ed4: cset     w12, eq
    0x100202ed8: mov      w13, #0xa2
    0x100202edc: mul      w12, w12, w13
    0x100202ee0: orr      w12, w12, w15
    0x100202ee4: ldr      x12, [x2, w12, sxtw #3]
    0x100202ee8: mov      w0, #-0xa7ab
    0x100202eec: mov      x17, #0xa9e6
    0x100202ef0: braa     x12, x17
    0x100202ef4: sub      w12, w14, #0x6de
    0x100202ef8: mov      w13, #0x731
    0x100202efc: orr      w12, w12, w13
    0x100202f00: ldr      x13, [sp, #0x540]
    0x100202f04: ldr      x25, [x13]
    0x100202f08: ldr      x13, [sp, #0x520]
    0x100202f0c: ldr      w13, [x13]
    0x100202f10: mov      w15, #0x53d6ffff
    0x100202f14: eor      w15, w13, w15
    0x100202f18: sub      w16, w12, #0x730
    0x100202f1c: lsl      w13, w13, w16
    0x100202f20: mov      w16, #0xfffe
    0x100202f24: movk     w16, #0xa7ad, lsl #16
    0x100202f28: and      w13, w13, w16
## target 0x100202e44
    0x100202e44: adrp     x8, #0x100400000
    0x100202e48: ldr      w8, [x8, #0xae8]
    0x100202e4c: adrp     x9, #0x100400000
    0x100202e50: ldr      w9, [x9, #0xae0]
    0x100202e54: mov      x10, #0x365d
    0x100202e58: movk     x10, #0x5bfd, lsl #16
    0x100202e5c: movk     x10, #0x8d9c, lsl #32
    0x100202e60: movk     x10, #0xc9a, lsl #48
    0x100202e64: eor      w8, w8, w10
    0x100202e68: eor      w8, w8, w9
    0x100202e6c: mul      w8, w8, w15
    0x100202e70: adrp     x9, #0x1003a3000
    0x100202e74: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x100202e78: add      x9, x9, w8, uxtb
    0x100202e7c: ldrb     w9, [x9]
    0x100202e80: mov      w10, #0x73
    0x100202e84: eor      w9, w9, w10
    0x100202e88: adrp     x10, #0x1003a3000
    0x100202e8c: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x100202e90: ldrb     w9, [x10, w9, uxtw]
    0x100202e94: eor      w8, w8, w9
    0x100202e98: and      w8, w8, #0xff
    0x100202e9c: add      w8, w8, #0x6f8
    0x100202ea0: ldr      x8, [x2, w8, uxtw #3]
    0x100202ea4: ldr      x0, [sp, #0x540]
    0x100202ea8: b        #0x1002060dc
    0x100202eac: mov      w14, #0x50f
    0x100202eb0: eor      w14, w15, w14
    0x100202eb4: mov      w16, #0x24a
    0x100202eb8: mul      w14, w14, w16
    0x100202ebc: mov      w16, #0x44f
    0x100202ec0: eor      w16, w15, w16
    0x100202ec4: add      w16, w16, w16, lsl #1
    0x100202ec8: add      w13, w16, w13
    0x100202ecc: add      w13, w13, w14
    0x100202ed0: cmp      w12, w13
    0x100202ed4: cset     w12, eq
    0x100202ed8: mov      w13, #0xa2
    0x100202edc: mul      w12, w12, w13
    0x100202ee0: orr      w12, w12, w15
    0x100202ee4: ldr      x12, [x2, w12, sxtw #3]
    0x100202ee8: mov      w0, #-0xa7ab
    0x100202eec: mov      x17, #0xa9e6
    0x100202ef0: braa     x12, x17
    0x100202ef4: sub      w12, w14, #0x6de
    0x100202ef8: mov      w13, #0x731
    0x100202efc: orr      w12, w12, w13
    0x100202f00: ldr      x13, [sp, #0x540]
    0x100202f04: ldr      x25, [x13]
    0x100202f08: ldr      x13, [sp, #0x520]
    0x100202f0c: ldr      w13, [x13]
    0x100202f10: mov      w15, #0x53d6ffff
    0x100202f14: eor      w15, w13, w15
    0x100202f18: sub      w16, w12, #0x730
    0x100202f1c: lsl      w13, w13, w16
    0x100202f20: mov      w16, #0xfffe
    0x100202f24: movk     w16, #0xa7ad, lsl #16
    0x100202f28: and      w13, w13, w16
    0x100202f2c: mov      w16, #0xbe6b
    0x100202f30: movk     w16, #0xbf7d, lsl #16
    0x100202f34: add      w15, w15, w16
    0x100202f38: add      w26, w15, w13
    0x100202f3c: str      w26, [sp, #0x984]
    0x100202f40: cmp      x25, #0
    0x100202f44: cset     w13, ne
    0x100202f48: mov      w15, #0x1db
    0x100202f4c: mul      w13, w13, w15
    0x100202f50: eor      w13, w13, w14
    0x100202f54: ldr      x13, [x2, w13, sxtw #3]
    0x100202f58: mov      w0, #-0xa427
    0x100202f5c: mov      x17, #0x72bb
    0x100202f60: braa     x13, x17
## target 0x100202f64
    0x100202f64: mov      w15, #0x89fd
    0x100202f68: movk     w15, #0x7c5c, lsl #16
    0x100202f6c: str      x25, [sp, #0x918]
    0x100202f70: mov      w14, #0xf689
    0x100202f74: movk     w14, #0x2df7, lsl #16
    0x100202f78: sub      w13, w12, #0x4ca
    0x100202f7c: str      xzr, [sp, #0x640]
    0x100202f80: str      w14, [sp, #0x8e4]
    0x100202f84: str      xzr, [sp, #0xa30]
    0x100202f88: mov      w12, #0x2532
    0x100202f8c: strh     w12, [sp, #0x726]
    0x100202f90: str      xzr, [sp, #0x8d8]
    0x100202f94: mov      w12, #0x3a20
    0x100202f98: strh     w12, [sp, #0x8ae]
    0x100202f9c: str      xzr, [sp, #0x950]
    0x100202fa0: mov      w12, #0x1ba1
    0x100202fa4: movk     w12, #0x840f, lsl #16
    0x100202fa8: str      w12, [sp, #0x710]
    0x100202fac: str      xzr, [sp, #0x830]
    0x100202fb0: mov      w12, #0xa8f5
    0x100202fb4: movk     w12, #0x6131, lsl #16
    0x100202fb8: str      w12, [sp, #0x824]
    0x100202fbc: str      xzr, [sp, #0x600]
    0x100202fc0: str      xzr, [sp, #0x610]
    0x100202fc4: str      w15, [sp, #0x970]
    0x100202fc8: ldr      w12, [x25, #4]
    0x100202fcc: mov      w14, #0xb5eb
    0x100202fd0: movk     w14, #0x2a9d, lsl #16
    0x100202fd4: mov      w15, #0x758c
    0x100202fd8: movk     w15, #0xb082, lsl #16
    0x100202fdc: add      w15, w13, w15
    0x100202fe0: mov      w16, #0x89ee
    0x100202fe4: movk     w16, #0x4f7d, lsl #16
    0x100202fe8: and      w15, w15, w16
    0x100202fec: sub      w16, w13, #0x79
    0x100202ff0: add      w17, w15, w14
    0x100202ff4: add      w17, w17, #0xce
    0x100202ff8: eor      w17, w17, w16
    0x100202ffc: cmp      w12, w17
    0x100203000: cset     w17, lt
    0x100203004: mov      w0, #0x16
    0x100203008: mul      w17, w17, w0
    0x10020300c: eor      w13, w17, w13
    0x100203010: adrp     x7, #0x1003e3000
    0x100203014: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x100203018: ldr      x13, [x7, w13, sxtw #3]
    0x10020301c: mov      x17, #0xeffe
    0x100203020: braa     x13, x17
    0x100203024: sub      w13, w15, #0x1e2
    0x100203028: mov      w16, #0x263
    0x10020302c: orr      w13, w13, w16
    0x100203030: sub      w24, w15, #0x160
    0x100203034: add      w14, w14, w13
    0x100203038: add      w14, w14, #0x1a3
    0x10020303c: eor      w14, w14, w24
    0x100203040: cmp      w12, w14
    0x100203044: cset     w12, eq
    0x100203048: mov      w14, #0x56f
    0x10020304c: mul      w12, w12, w14
    0x100203050: eor      w12, w12, w15
    0x100203054: ldr      x12, [x7, w12, uxtw #3]
    0x100203058: mov      w0, #-0xa411
    0x10020305c: mov      x17, #0x8209
    0x100203060: braa     x12, x17
    0x100203064: sub      w12, w13, #0x1e7
    0x100203068: sub      w14, w13, #0x11b
    0x10020306c: mov      w15, #0x281
    0x100203070: orr      w14, w14, w15
    0x100203074: add      x20, x25, #0x60
    0x100203078: str      x20, [sp, #0x590]
    0x10020307c: ldr      w15, [x25, #0x60]
    0x100203080: and      w16, w15, #4
## target 0x100202fcc
    0x100202fcc: mov      w14, #0xb5eb
    0x100202fd0: movk     w14, #0x2a9d, lsl #16
    0x100202fd4: mov      w15, #0x758c
    0x100202fd8: movk     w15, #0xb082, lsl #16
    0x100202fdc: add      w15, w13, w15
    0x100202fe0: mov      w16, #0x89ee
    0x100202fe4: movk     w16, #0x4f7d, lsl #16
    0x100202fe8: and      w15, w15, w16
    0x100202fec: sub      w16, w13, #0x79
    0x100202ff0: add      w17, w15, w14
    0x100202ff4: add      w17, w17, #0xce
    0x100202ff8: eor      w17, w17, w16
    0x100202ffc: cmp      w12, w17
    0x100203000: cset     w17, lt
    0x100203004: mov      w0, #0x16
    0x100203008: mul      w17, w17, w0
    0x10020300c: eor      w13, w17, w13
    0x100203010: adrp     x7, #0x1003e3000
    0x100203014: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x100203018: ldr      x13, [x7, w13, sxtw #3]
    0x10020301c: mov      x17, #0xeffe
    0x100203020: braa     x13, x17
    0x100203024: sub      w13, w15, #0x1e2
    0x100203028: mov      w16, #0x263
    0x10020302c: orr      w13, w13, w16
    0x100203030: sub      w24, w15, #0x160
    0x100203034: add      w14, w14, w13
    0x100203038: add      w14, w14, #0x1a3
    0x10020303c: eor      w14, w14, w24
    0x100203040: cmp      w12, w14
    0x100203044: cset     w12, eq
    0x100203048: mov      w14, #0x56f
    0x10020304c: mul      w12, w12, w14
    0x100203050: eor      w12, w12, w15
    0x100203054: ldr      x12, [x7, w12, uxtw #3]
    0x100203058: mov      w0, #-0xa411
    0x10020305c: mov      x17, #0x8209
    0x100203060: braa     x12, x17
    0x100203064: sub      w12, w13, #0x1e7
    0x100203068: sub      w14, w13, #0x11b
    0x10020306c: mov      w15, #0x281
    0x100203070: orr      w14, w14, w15
    0x100203074: add      x20, x25, #0x60
    0x100203078: str      x20, [sp, #0x590]
    0x10020307c: ldr      w15, [x25, #0x60]
    0x100203080: and      w16, w15, #4
    0x100203084: eor      w17, w12, #0x7c
    0x100203088: cmp      w16, w17
    0x10020308c: cset     w16, eq
    0x100203090: mov      w17, #0x793
    0x100203094: eor      w17, w14, w17
    0x100203098: mul      w16, w16, w17
    0x10020309c: eor      w13, w16, w13
    0x1002030a0: ldr      x13, [x7, w13, sxtw #3]
    0x1002030a4: mov      x17, #0x1a50
    0x1002030a8: braa     x13, x17
    0x1002030ac: add      w22, w12, #8
    0x1002030b0: ldr      x13, [x25, #0x78]
    0x1002030b4: mov      x14, #0xa4de
    0x1002030b8: movk     x14, #0x9bef, lsl #16
    0x1002030bc: movk     x14, #0x5e3d, lsl #32
    0x1002030c0: movk     x14, #0x4eb2, lsl #48
    0x1002030c4: cmp      x13, x14
    0x1002030c8: cset     w14, ne
    0x1002030cc: mov      w15, #0x50
    0x1002030d0: eor      w15, w22, w15
    0x1002030d4: mul      w14, w14, w15
    0x1002030d8: eor      w12, w14, w12
    0x1002030dc: ldr      x12, [x7, w12, sxtw #3]
    0x1002030e0: mov      w0, #-0xa7b5
    0x1002030e4: mov      x17, #0x6490
    0x1002030e8: braa     x12, x17
## target 0x100203238
    0x100203238: ldr      w10, [x20]
    0x10020323c: mov      w8, #0x36d
    0x100203240: eor      w8, w21, w8
    0x100203244: add      w8, w8, w8, lsl #2
    0x100203248: lsl      w8, w8, #1
    0x10020324c: sub      w9, w21, #0x131
    0x100203250: mov      w11, #0x21
    0x100203254: orr      w9, w9, w11
    0x100203258: sub      w11, w21, #0x86
    0x10020325c: sub      w12, w8, #0x666
    0x100203260: tst      w12, w10
    0x100203264: cset     w10, eq
    0x100203268: mov      w12, #0x5e1
    0x10020326c: eor      w12, w9, w12
    0x100203270: mul      w10, w10, w12
    0x100203274: eor      w10, w10, w11
    0x100203278: ldr      x10, [x7, w10, sxtw #3]
    0x10020327c: mov      x17, #0x6ce0
    0x100203280: braa     x10, x17
    0x100203284: mov      w10, #0x4b
    0x100203288: eor      w10, w8, w10
    0x10020328c: mov      w11, #0x13
    0x100203290: madd     w9, w10, w11, w9
    0x100203294: add      w9, w9, #0x6b
    0x100203298: cmp      w12, w9
    0x10020329c: cset     w9, eq
    0x1002032a0: mov      w10, #0x56c
    0x1002032a4: mul      w9, w9, w10
    0x1002032a8: eor      w9, w9, w8
    0x1002032ac: ldr      x9, [x2, w9, sxtw #3]
    0x1002032b0: mov      w0, #-0xa7ab
    0x1002032b4: mov      x17, #0xa40b
    0x1002032b8: braa     x9, x17
    0x1002032bc: mov      w9, #0x3647
    0x1002032c0: movk     w9, #0x35fc, lsl #16
    0x1002032c4: add      w9, w8, w9
    0x1002032c8: mov      w10, #0xcbfd
    0x1002032cc: movk     w10, #0xca03, lsl #16
    0x1002032d0: and      w11, w9, w10
    0x1002032d4: ldr      x9, [sp, #0x540]
    0x1002032d8: ldr      x27, [x9]
    0x1002032dc: ldr      x9, [sp, #0x520]
    0x1002032e0: ldr      w24, [x9]
    0x1002032e4: ldr      x9, [sp, #0x518]
    0x1002032e8: ldr      w10, [x9]
    0x1002032ec: str      x27, [sp, #0x818]
    0x1002032f0: ldr      w9, [x27]
    0x1002032f4: mov      w12, #0xb60c
    0x1002032f8: movk     w12, #0x7923, lsl #16
    0x1002032fc: cmp      w9, w12
    0x100203300: cset     w9, eq
    0x100203304: sub      w12, w11, #0x1d0
    0x100203308: mul      w9, w9, w12
    0x10020330c: eor      w8, w9, w8
    0x100203310: ldr      x8, [x2, w8, sxtw #3]
    0x100203314: mov      w0, #-0xa795
    0x100203318: mov      x17, #0xa40b
    0x10020331c: braa     x8, x17
    0x100203320: mov      w0, #0
    0x100203324: mov      w8, #0x143
    0x100203328: movk     w8, #0x158, lsl #16
    0x10020332c: add      w8, w11, w8
    0x100203330: ldr      w9, [x27, #0x60]
    0x100203334: mov      w12, #0xb992
    0x100203338: movk     w12, #0x922e, lsl #16
    0x10020333c: add      w12, w12, #0x3c9
    0x100203340: cmp      w9, w12
    0x100203344: cset     w12, eq
    0x100203348: eor      w12, w8, w12
    0x10020334c: mov      w13, #1
    0x100203350: bic      w12, w13, w12
    0x100203354: mov      w13, #0x77
## target 0x100203388
    0x100203388: mov      w15, #0xb5eb
    0x10020338c: movk     w15, #0x2a9d, lsl #16
    0x100203390: mov      w11, #0x721
    0x100203394: eor      w11, w13, w11
    0x100203398: add      w11, w11, w11, lsl #1
    0x10020339c: sub      w12, w13, #0x3f7
    0x1002033a0: add      w14, w12, w15
    0x1002033a4: add      w14, w14, w11
    0x1002033a8: cmp      w8, w14
    0x1002033ac: cset     w14, lt
    0x1002033b0: orr      w13, w13, w14, lsl #5
    0x1002033b4: adrp     x7, #0x1003e3000
    0x1002033b8: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x1002033bc: ldr      x13, [x7, w13, sxtw #3]
    0x1002033c0: mov      x17, #0x4869
    0x1002033c4: braa     x13, x17
    0x1002033c8: add      w12, w15, #0x320
    0x1002033cc: eor      w12, w11, w12
    0x1002033d0: cmp      w8, w12
    0x1002033d4: cset     w12, eq
    0x1002033d8: mov      w13, #0x23d
    0x1002033dc: mul      w12, w12, w13
    0x1002033e0: eor      w12, w12, w11
    0x1002033e4: ldr      x12, [x7, w12, sxtw #3]
    0x1002033e8: mov      w0, #-0xa411
    0x1002033ec: mov      x17, #0xa40b
    0x1002033f0: braa     x12, x17
    0x1002033f4: sub      w12, w11, #0x70
    0x1002033f8: mov      w13, #0xc1
    0x1002033fc: orr      w13, w12, w13
    0x100203400: cmp      w10, #0x15
    0x100203404: cset     w12, hi
    0x100203408: add      w14, w13, #0x3a1
    0x10020340c: mul      w12, w14, w12
    0x100203410: eor      w11, w12, w11
    0x100203414: ldr      x11, [x7, w11, sxtw #3]
    0x100203418: mov      w0, #-0xa427
    0x10020341c: mov      x17, #0xa40b
    0x100203420: braa     x11, x17
    0x100203424: add      w12, w13, #0x468
    0x100203428: ldr      x11, [sp, #0x510]
    0x10020342c: ldrb     w11, [x11]
    0x100203430: and      w14, w12, #0xff
    0x100203434: eor      w14, w14, #0x30
    0x100203438: cmp      w11, w14
    0x10020343c: cset     w11, eq
    0x100203440: add      w14, w13, #0xe9
    0x100203444: mul      w11, w11, w14
    0x100203448: eor      w11, w11, w13
    0x10020344c: ldr      x11, [x7, w11, sxtw #3]
    0x100203450: mov      w0, #-0xa411
    0x100203454: mov      x17, #0x2729
    0x100203458: braa     x11, x17
    0x10020345c: sub      w11, w12, #0x268
    0x100203460: mov      w13, #0x130
    0x100203464: orr      w2, w11, w13
    0x100203468: ldr      x16, [sp, #0x510]
    0x10020346c: ldrb     w11, [x16, #1]
    0x100203470: sub      w13, w2, #0x3f8
    0x100203474: lsl      w13, w11, w13
    0x100203478: sub      w14, w12, #0x168
    0x10020347c: mov      w15, #0xb3
    0x100203480: eor      w14, w14, w15
    0x100203484: and      w13, w13, w14
    0x100203488: sub      w11, w11, w13
    0x10020348c: mov      w13, #-0x4300
    0x100203490: add      w11, w13, w11, lsl #8
    0x100203494: eor      w11, w11, w13
    0x100203498: mov      w13, #-0x3c00
    0x10020349c: and      w13, w13, w11, lsl #1
    0x1002034a0: sub      w11, w11, w13
    0x1002034a4: mov      w13, #-0x1dcb
## target 0x1002033c8
    0x1002033c8: add      w12, w15, #0x320
    0x1002033cc: eor      w12, w11, w12
    0x1002033d0: cmp      w8, w12
    0x1002033d4: cset     w12, eq
    0x1002033d8: mov      w13, #0x23d
    0x1002033dc: mul      w12, w12, w13
    0x1002033e0: eor      w12, w12, w11
    0x1002033e4: ldr      x12, [x7, w12, sxtw #3]
    0x1002033e8: mov      w0, #-0xa411
    0x1002033ec: mov      x17, #0xa40b
    0x1002033f0: braa     x12, x17
    0x1002033f4: sub      w12, w11, #0x70
    0x1002033f8: mov      w13, #0xc1
    0x1002033fc: orr      w13, w12, w13
    0x100203400: cmp      w10, #0x15
    0x100203404: cset     w12, hi
    0x100203408: add      w14, w13, #0x3a1
    0x10020340c: mul      w12, w14, w12
    0x100203410: eor      w11, w12, w11
    0x100203414: ldr      x11, [x7, w11, sxtw #3]
    0x100203418: mov      w0, #-0xa427
    0x10020341c: mov      x17, #0xa40b
    0x100203420: braa     x11, x17
    0x100203424: add      w12, w13, #0x468
    0x100203428: ldr      x11, [sp, #0x510]
    0x10020342c: ldrb     w11, [x11]
    0x100203430: and      w14, w12, #0xff
    0x100203434: eor      w14, w14, #0x30
    0x100203438: cmp      w11, w14
    0x10020343c: cset     w11, eq
    0x100203440: add      w14, w13, #0xe9
    0x100203444: mul      w11, w11, w14
    0x100203448: eor      w11, w11, w13
    0x10020344c: ldr      x11, [x7, w11, sxtw #3]
    0x100203450: mov      w0, #-0xa411
    0x100203454: mov      x17, #0x2729
    0x100203458: braa     x11, x17
    0x10020345c: sub      w11, w12, #0x268
    0x100203460: mov      w13, #0x130
    0x100203464: orr      w2, w11, w13
    0x100203468: ldr      x16, [sp, #0x510]
    0x10020346c: ldrb     w11, [x16, #1]
    0x100203470: sub      w13, w2, #0x3f8
    0x100203474: lsl      w13, w11, w13
    0x100203478: sub      w14, w12, #0x168
    0x10020347c: mov      w15, #0xb3
    0x100203480: eor      w14, w14, w15
    0x100203484: and      w13, w13, w14
    0x100203488: sub      w11, w11, w13
    0x10020348c: mov      w13, #-0x4300
    0x100203490: add      w11, w13, w11, lsl #8
    0x100203494: eor      w11, w11, w13
    0x100203498: mov      w13, #-0x3c00
    0x10020349c: and      w13, w13, w11, lsl #1
    0x1002034a0: sub      w11, w11, w13
    0x1002034a4: mov      w13, #-0x1dcb
    0x1002034a8: add      w11, w11, w13
    0x1002034ac: ldrb     w14, [x16, #2]
    0x1002034b0: mov      w15, #0x36
    0x1002034b4: and      w15, w15, w14, lsl #1
    0x1002034b8: sub      w14, w14, w15
    0x1002034bc: mov      w15, #-0x73e5
    0x1002034c0: add      w14, w14, w15
    0x1002034c4: eor      w11, w11, w13
    0x1002034c8: eor      w13, w14, w15
    0x1002034cc: orr      w11, w11, w13
    0x1002034d0: mov      w13, #-0x349
    0x1002034d4: eor      w13, w11, w13
    0x1002034d8: mov      w14, #-0x692
    0x1002034dc: and      w11, w14, w11, lsl #1
    0x1002034e0: mov      w14, #0x176d
    0x1002034e4: add      w13, w13, w14
## target 0x100204cf8
    0x100204cf8: mov      w9, #0x270
    0x100204cfc: eor      w9, w19, w9
    0x100204d00: mov      w10, #0x7a5
    0x100204d04: eor      w22, w9, w10
    0x100204d08: ldr      w9, [x26, #0xae8]
    0x100204d0c: ldr      w10, [x25, #0xae0]
    0x100204d10: add      w9, w10, w9
    0x100204d14: mov      x10, #0x365d
    0x100204d18: movk     x10, #0x5bfd, lsl #16
    0x100204d1c: movk     x10, #0x8d9c, lsl #32
    0x100204d20: movk     x10, #0xc9a, lsl #48
    0x100204d24: eor      w9, w9, w10
    0x100204d28: mul      w9, w9, w23
    0x100204d2c: adrp     x10, #0x1003a3000
    0x100204d30: add      x10, x10, #0xe80  ; ptr 0x1003a3e80
    0x100204d34: add      x10, x10, w9, uxtb
    0x100204d38: ldrb     w10, [x10]
    0x100204d3c: mov      w11, #0x26
    0x100204d40: eor      w10, w10, w11
    0x100204d44: adrp     x11, #0x1003a3000
    0x100204d48: add      x11, x11, #0xf80  ; ptr 0x1003a3f80
    0x100204d4c: ldrb     w10, [x11, w10, uxtw]
    0x100204d50: mov      x11, #0x2ab5
    0x100204d54: movk     x11, #0x66dd, lsl #16
    0x100204d58: movk     x11, #0x1304, lsl #32
    0x100204d5c: movk     x11, #0xee3b, lsl #48
    0x100204d60: eor      w9, w9, w10
    0x100204d64: and      w9, w9, #0xff
    0x100204d68: add      w9, w9, #0x77a
    0x100204d6c: ldr      x9, [x14, w9, uxtw #3]
    0x100204d70: add      x0, x8, x11
    0x100204d74: mov      x17, #0xb02
    0x100204d78: blraa    x9, x17
    0x100204d7c: adrp     x14, #0x1003e3000
    0x100204d80: add      x14, x14, #0xfb0  ; ptr 0x1003e3fb0
    0x100204d84: str      x21, [x20, #0x40]
    0x100204d88: add      w8, w22, #0x6b
    0x100204d8c: mov      w9, #0xc9
    0x100204d90: orr      w19, w8, w9
    0x100204d94: sub      w8, w19, #0x343
    0x100204d98: mov      w9, #0x7c8c
    0x100204d9c: movk     w9, #0x2436, lsl #16
    0x100204da0: str      w9, [x20, #0x48]
    0x100204da4: ldr      x21, [x20, #0x78]
    0x100204da8: mov      x9, #0xa4de
    0x100204dac: movk     x9, #0x9bef, lsl #16
    0x100204db0: movk     x9, #0x5e3d, lsl #32
    0x100204db4: movk     x9, #0x4eb2, lsl #48
    0x100204db8: cmp      x21, x9
    0x100204dbc: cset     w9, eq
    0x100204dc0: sub      w10, w19, #0x3be
    0x100204dc4: mul      w9, w9, w10
    0x100204dc8: eor      w9, w9, w22
    0x100204dcc: ldr      x9, [x14, w9, sxtw #3]
    0x100204dd0: mov      x17, #0x5bdf
    0x100204dd4: braa     x9, x17
    0x100204dd8: b        #0x100205ec8
    0x100204ddc: mov      x26, #0
    0x100204de0: str      xzr, [sp, #0x858]
    0x100204de4: str      x9, [sp, #0x8f0]
    0x100204de8: ldr      x8, [sp, #0x578]
    0x100204dec: str      x8, [sp, #0x910]
    0x100204df0: b        #0x10026ba84
    0x100204df4: mov      w8, #0x16c
    0x100204df8: eor      w24, w16, w8
    0x100204dfc: add      w22, w16, #0x69
    0x100204e00: add      w8, w14, w24
    0x100204e04: add      w8, w8, w22
    0x100204e08: add      w8, w8, #0xb2
    0x100204e0c: cmp      w12, w8
    0x100204e10: cset     w8, le
    0x100204e14: mov      w9, #0x5ea
## target 0x1002050d4
    0x1002050d4: mov      x15, #0
    0x1002050d8: mov      w10, #0xeba1
    0x1002050dc: movk     w10, #0x1a32, lsl #16
    0x1002050e0: mov      w24, #0x893d
    0x1002050e4: movk     w24, #0xda48, lsl #16
    0x1002050e8: adrp     x7, #0x100400000
    0x1002050ec: ldr      w23, [sp, #0x570]
    0x1002050f0: b        #0x1002065dc
    0x1002050f4: add      w8, w9, #0x6b
    0x1002050f8: mov      w10, #0xc9
    0x1002050fc: orr      w19, w8, w10
    0x100205100: sub      w8, w19, #0x343
    0x100205104: mov      w10, #0x7c8c
    0x100205108: movk     w10, #0x2436, lsl #16
    0x10020510c: str      w10, [x20, #0x48]
    0x100205110: ldr      x21, [x20, #0x78]
    0x100205114: mov      x10, #0xa4de
    0x100205118: movk     x10, #0x9bef, lsl #16
    0x10020511c: movk     x10, #0x5e3d, lsl #32
    0x100205120: movk     x10, #0x4eb2, lsl #48
    0x100205124: cmp      x21, x10
    0x100205128: cset     w10, eq
    0x10020512c: sub      w11, w19, #0x3be
    0x100205130: mul      w10, w10, w11
    0x100205134: eor      w9, w10, w9
    0x100205138: ldr      x9, [x14, w9, sxtw #3]
    0x10020513c: mov      x17, #0x5bdf
    0x100205140: braa     x9, x17
    0x100205144: mov      w9, #0x6f39
    0x100205148: movk     w9, #0xb351, lsl #16
    0x10020514c: add      w9, w8, w9
    0x100205150: mov      x22, #0xa4de
    0x100205154: movk     x22, #0x9bef, lsl #16
    0x100205158: movk     x22, #0x5e3d, lsl #32
    0x10020515c: movk     x22, #0x4eb2, lsl #48
    0x100205160: cmp      x21, x22
    0x100205164: cset     w10, eq
    0x100205168: eor      w10, w10, w9
    0x10020516c: and      w10, w10, #1
    0x100205170: mov      w11, #0x19a
    0x100205174: mul      w10, w10, w11
    0x100205178: eor      w10, w10, w8
    0x10020517c: ldr      x10, [x14, w10, sxtw #3]
    0x100205180: mov      x17, #0xfcd7
    0x100205184: braa     x10, x17
    0x100205188: mov      w8, #0x94e3
    0x10020518c: movk     w8, #0x4cae, lsl #16
    0x100205190: and      w8, w9, w8
    0x100205194: sub      w19, w8, #0xda
    0x100205198: mov      x9, #0x5b2a
    0x10020519c: movk     x9, #0x6410, lsl #16
    0x1002051a0: movk     x9, #0xa1c2, lsl #32
    0x1002051a4: movk     x9, #0xb14d, lsl #48
    0x1002051a8: add      x9, x21, x9
    0x1002051ac: ldr      x0, [x9]
    0x1002051b0: cmp      x0, #0
    0x1002051b4: cset     w9, eq
    0x1002051b8: eor      w9, w9, w19
    0x1002051bc: and      w9, w9, #1
    0x1002051c0: mov      w10, #0x3da
    0x1002051c4: eor      w10, w19, w10
    0x1002051c8: mul      w9, w9, w10
    0x1002051cc: eor      w8, w9, w8
    0x1002051d0: ldr      x8, [x14, w8, sxtw #3]
    0x1002051d4: mov      x17, #0xe74d
    0x1002051d8: braa     x8, x17
    0x1002051dc: ldr      w8, [x26, #0xae8]
    0x1002051e0: ldr      w9, [x25, #0xae0]
    0x1002051e4: mov      x10, #0x365d
    0x1002051e8: movk     x10, #0x5bfd, lsl #16
    0x1002051ec: movk     x10, #0x8d9c, lsl #32
    0x1002051f0: movk     x10, #0xc9a, lsl #48
## target 0x1002050f4
    0x1002050f4: add      w8, w9, #0x6b
    0x1002050f8: mov      w10, #0xc9
    0x1002050fc: orr      w19, w8, w10
    0x100205100: sub      w8, w19, #0x343
    0x100205104: mov      w10, #0x7c8c
    0x100205108: movk     w10, #0x2436, lsl #16
    0x10020510c: str      w10, [x20, #0x48]
    0x100205110: ldr      x21, [x20, #0x78]
    0x100205114: mov      x10, #0xa4de
    0x100205118: movk     x10, #0x9bef, lsl #16
    0x10020511c: movk     x10, #0x5e3d, lsl #32
    0x100205120: movk     x10, #0x4eb2, lsl #48
    0x100205124: cmp      x21, x10
    0x100205128: cset     w10, eq
    0x10020512c: sub      w11, w19, #0x3be
    0x100205130: mul      w10, w10, w11
    0x100205134: eor      w9, w10, w9
    0x100205138: ldr      x9, [x14, w9, sxtw #3]
    0x10020513c: mov      x17, #0x5bdf
    0x100205140: braa     x9, x17
    0x100205144: mov      w9, #0x6f39
    0x100205148: movk     w9, #0xb351, lsl #16
    0x10020514c: add      w9, w8, w9
    0x100205150: mov      x22, #0xa4de
    0x100205154: movk     x22, #0x9bef, lsl #16
    0x100205158: movk     x22, #0x5e3d, lsl #32
    0x10020515c: movk     x22, #0x4eb2, lsl #48
    0x100205160: cmp      x21, x22
    0x100205164: cset     w10, eq
    0x100205168: eor      w10, w10, w9
    0x10020516c: and      w10, w10, #1
    0x100205170: mov      w11, #0x19a
    0x100205174: mul      w10, w10, w11
    0x100205178: eor      w10, w10, w8
    0x10020517c: ldr      x10, [x14, w10, sxtw #3]
    0x100205180: mov      x17, #0xfcd7
    0x100205184: braa     x10, x17
    0x100205188: mov      w8, #0x94e3
    0x10020518c: movk     w8, #0x4cae, lsl #16
    0x100205190: and      w8, w9, w8
    0x100205194: sub      w19, w8, #0xda
    0x100205198: mov      x9, #0x5b2a
    0x10020519c: movk     x9, #0x6410, lsl #16
    0x1002051a0: movk     x9, #0xa1c2, lsl #32
    0x1002051a4: movk     x9, #0xb14d, lsl #48
    0x1002051a8: add      x9, x21, x9
    0x1002051ac: ldr      x0, [x9]
    0x1002051b0: cmp      x0, #0
    0x1002051b4: cset     w9, eq
    0x1002051b8: eor      w9, w9, w19
    0x1002051bc: and      w9, w9, #1
    0x1002051c0: mov      w10, #0x3da
    0x1002051c4: eor      w10, w19, w10
    0x1002051c8: mul      w9, w9, w10
    0x1002051cc: eor      w8, w9, w8
    0x1002051d0: ldr      x8, [x14, w8, sxtw #3]
    0x1002051d4: mov      x17, #0xe74d
    0x1002051d8: braa     x8, x17
    0x1002051dc: ldr      w8, [x26, #0xae8]
    0x1002051e0: ldr      w9, [x25, #0xae0]
    0x1002051e4: mov      x10, #0x365d
    0x1002051e8: movk     x10, #0x5bfd, lsl #16
    0x1002051ec: movk     x10, #0x8d9c, lsl #32
    0x1002051f0: movk     x10, #0xc9a, lsl #48
    0x1002051f4: eor      w8, w8, w10
    0x1002051f8: eor      w8, w8, w9
    0x1002051fc: mul      w8, w8, w23
    0x100205200: adrp     x9, #0x1003a3000
    0x100205204: add      x9, x9, #0xe80  ; ptr 0x1003a3e80
    0x100205208: add      x9, x9, w8, uxtb
    0x10020520c: ldrb     w9, [x9]
    0x100205210: mov      w10, #0xe8
## target 0x100205294
    0x100205294: mov      w11, #0x24d9
    0x100205298: movk     w11, #0x36e7, lsl #16
    0x10020529c: add      w11, w12, w11
    0x1002052a0: mov      w13, #0xdbdd
    0x1002052a4: movk     w13, #0xc918, lsl #16
    0x1002052a8: and      w11, w11, w13
    0x1002052ac: add      w13, w15, #0x38b
    0x1002052b0: cmp      w8, w13
    0x1002052b4: cset     w13, le
    0x1002052b8: add      w11, w11, #0x36d
    0x1002052bc: mul      w11, w11, w13
    0x1002052c0: eor      w11, w11, w12
    0x1002052c4: ldr      x11, [x7, w11, sxtw #3]
    0x1002052c8: mov      w0, #-0xa411
    0x1002052cc: mov      x17, #0x5df3
    0x1002052d0: braa     x11, x17
    0x1002052d4: sub      w11, w12, #0x29a
    0x1002052d8: add      w12, w11, #0x5f1
    0x1002052dc: orr      w12, w12, #2
    0x1002052e0: cmp      w10, #0x10
    0x1002052e4: cset     w10, eq
    0x1002052e8: sub      w13, w12, #0x3c6
    0x1002052ec: mul      w10, w13, w10
    0x1002052f0: eor      w10, w10, w11
    0x1002052f4: ldr      x10, [x7, w10, sxtw #3]
    0x1002052f8: mov      w0, #-0xa7b0
    0x1002052fc: mov      x17, #0xa40b
    0x100205300: braa     x10, x17
    0x100205304: mov      w10, #0x97cd
    0x100205308: movk     w10, #0x1839, lsl #16
    0x10020530c: sub      w10, w10, #0x20
    0x100205310: str      w10, [sp, #0x578]
    0x100205314: mov      w10, #0x598e
    0x100205318: movk     w10, #0x1542, lsl #16
    0x10020531c: add      w10, w12, w10
    0x100205320: mov      w11, #0xa3cf
    0x100205324: movk     w11, #0xeabd, lsl #16
    0x100205328: and      w11, w10, w11
    0x10020532c: mov      w10, #0x523
    0x100205330: eor      w21, w12, w10
    0x100205334: str      xzr, [sp, #0x6b8]
    0x100205338: mov      w10, #0x3c8
    0x10020533c: eor      w10, w11, w10
    0x100205340: tst      w10, w9
    0x100205344: cset     w9, eq
    0x100205348: mov      w10, #0x779
    0x10020534c: eor      w10, w12, w10
    0x100205350: mul      w9, w9, w10
    0x100205354: eor      w9, w9, w12
    0x100205358: ldr      x9, [x7, w9, sxtw #3]
    0x10020535c: ldr      x30, [sp, #0x510]
    0x100205360: mov      x17, #0x6da
    0x100205364: braa     x9, x17
    0x100205368: str      x30, [sp, #0x548]
    0x10020536c: mov      x1, #0x4924
    0x100205370: movk     x1, #0x7777, lsl #16
    0x100205374: movk     x1, #0x40, lsl #32
    0x100205378: movk     x1, #0x100, lsl #48
    0x10020537c: mov      w8, #0x35f
    0x100205380: eor      w8, w21, w8
    0x100205384: mov      w9, #0xd
    0x100205388: mul      w10, w8, w9
    0x10020538c: add      w22, w21, #0x81
    0x100205390: and      w8, w24, #0xfffffff0
    0x100205394: mov      w9, #0x13b
    0x100205398: str      w10, [sp, #0x570]
    0x10020539c: eor      w9, w10, w9
    0x1002053a0: add      w8, w9, w8
    0x1002053a4: mov      w9, #0xdafe
    0x1002053a8: movk     w9, #0x59fd, lsl #16
    0x1002053ac: eor      w9, w8, w9
    0x1002053b0: mov      w10, #0xb5e0
## target 0x100205368
    0x100205368: str      x30, [sp, #0x548]
    0x10020536c: mov      x1, #0x4924
    0x100205370: movk     x1, #0x7777, lsl #16
    0x100205374: movk     x1, #0x40, lsl #32
    0x100205378: movk     x1, #0x100, lsl #48
    0x10020537c: mov      w8, #0x35f
    0x100205380: eor      w8, w21, w8
    0x100205384: mov      w9, #0xd
    0x100205388: mul      w10, w8, w9
    0x10020538c: add      w22, w21, #0x81
    0x100205390: and      w8, w24, #0xfffffff0
    0x100205394: mov      w9, #0x13b
    0x100205398: str      w10, [sp, #0x570]
    0x10020539c: eor      w9, w10, w9
    0x1002053a0: add      w8, w9, w8
    0x1002053a4: mov      w9, #0xdafe
    0x1002053a8: movk     w9, #0x59fd, lsl #16
    0x1002053ac: eor      w9, w8, w9
    0x1002053b0: mov      w10, #0xb5e0
    0x1002053b4: movk     w10, #0xb3fb, lsl #16
    0x1002053b8: and      w8, w10, w8, lsl #1
    0x1002053bc: add      w12, w8, w9
    0x1002053c0: mov      x8, #0xad52
    0x1002053c4: movk     x8, #0x1e0a, lsl #16
    0x1002053c8: movk     x8, #0xec01, lsl #32
    0x1002053cc: movk     x8, #0x5d34, lsl #48
    0x1002053d0: str      x8, [sp, #0x728]
    0x1002053d4: mov      w8, #0x95e6
    0x1002053d8: movk     w8, #0x235d, lsl #16
    0x1002053dc: str      w8, [sp, #0x810]
    0x1002053e0: mov      w8, #0x2502
    0x1002053e4: movk     w8, #0xa602, lsl #16
    0x1002053e8: adrp     x9, #0x100400000
    0x1002053ec: ldr      w9, [x9, #0xae8]
    0x1002053f0: adrp     x10, #0x100400000
    0x1002053f4: ldr      w10, [x10, #0xae0]
    0x1002053f8: add      w9, w10, w9
    0x1002053fc: mov      x10, #0x365d
    0x100205400: movk     x10, #0x5bfd, lsl #16
    0x100205404: movk     x10, #0x8d9c, lsl #32
    0x100205408: movk     x10, #0xc9a, lsl #48
    0x10020540c: eor      w9, w9, w10
    0x100205410: mul      w9, w9, w23
    0x100205414: adrp     x10, #0x1003a3000
    0x100205418: add      x10, x10, #0xc80  ; ptr 0x1003a3c80
    0x10020541c: add      x10, x10, w9, uxtb
    0x100205420: ldrb     w10, [x10]
    0x100205424: mov      w11, #0x17
    0x100205428: eor      w10, w10, w11
    0x10020542c: adrp     x11, #0x1003a3000
    0x100205430: add      x11, x11, #0xd80  ; ptr 0x1003a3d80
    0x100205434: ldrb     w10, [x11, w10, uxtw]
    0x100205438: str      w12, [sp, #0x558]
    0x10020543c: add      w0, w12, w8
    0x100205440: eor      w8, w9, w10
    0x100205444: and      w8, w8, #0xff
    0x100205448: add      w8, w8, #0x654
    0x10020544c: ldr      x8, [x7, w8, uxtw #3]
    0x100205450: str      x0, [sp, #0x560]
    0x100205454: mov      x20, x7
    0x100205458: mov      x17, #0xf5d9
    0x10020545c: blraa    x8, x17
    0x100205460: str      x0, [sp, #0x568]
    0x100205464: cmp      x0, #0
    0x100205468: cset     w8, eq
    0x10020546c: mov      w9, #0x3f2
    0x100205470: eor      w9, w22, w9
    0x100205474: mul      w8, w8, w9
    0x100205478: eor      w8, w8, w21
    0x10020547c: ldr      x8, [x20, w8, sxtw #3]
    0x100205480: mov      w0, #-0xa42c
    0x100205484: mov      x17, #0x35b5
## target 0x100205bec
    0x100205bec: eor      w9, w12, w2
    0x100205bf0: add      w11, w9, w9, lsl #1
    0x100205bf4: sub      w9, w12, #0x2a0
    0x100205bf8: add      w13, w19, #0x208
    0x100205bfc: cmp      w10, w13
    0x100205c00: cset     w13, lt
    0x100205c04: add      w14, w9, w11
    0x100205c08: sub      w14, w14, #0x3aa
    0x100205c0c: mul      w13, w14, w13
    0x100205c10: eor      w12, w13, w12
    0x100205c14: ldr      x12, [x7, w12, sxtw #3]
    0x100205c18: mov      x17, #0x3e05
    0x100205c1c: braa     x12, x17
    0x100205c20: adrp     x8, #0x100400000
    0x100205c24: ldr      w8, [x8, #0xae8]
    0x100205c28: adrp     x10, #0x100400000
    0x100205c2c: ldr      w10, [x10, #0xae0]
    0x100205c30: mov      x11, #0x365d
    0x100205c34: movk     x11, #0x5bfd, lsl #16
    0x100205c38: movk     x11, #0x8d9c, lsl #32
    0x100205c3c: movk     x11, #0xc9a, lsl #48
    0x100205c40: eor      w8, w8, w11
    0x100205c44: eor      w8, w8, w10
    0x100205c48: mov      w10, #0x893d
    0x100205c4c: movk     w10, #0xda48, lsl #16
    0x100205c50: mul      w8, w8, w10
    0x100205c54: adrp     x10, #0x1003a3000
    0x100205c58: add      x10, x10, #0x480  ; ptr 0x1003a3480
    0x100205c5c: add      x10, x10, w8, uxtb
    0x100205c60: ldrb     w10, [x10]
    0x100205c64: mov      w11, #0x56
    0x100205c68: eor      w10, w10, w11
    0x100205c6c: adrp     x11, #0x1003a3000
    0x100205c70: add      x11, x11, #0x580  ; ptr 0x1003a3580
    0x100205c74: ldrb     w10, [x11, w10, uxtw]
    0x100205c78: add      w22, w9, #0x7d
    0x100205c7c: eor      w8, w8, w10
    0x100205c80: and      w8, w8, #0xff
    0x100205c84: add      w8, w8, #0x6de
    0x100205c88: ldr      x8, [x7, w8, uxtw #3]
    0x100205c8c: mov      x17, #0xf5d9
    0x100205c90: blraa    x8, x17
    0x100205c94: mov      w5, #0x207
    0x100205c98: mov      w4, #1
    0x100205c9c: mov      w3, #0xa774
    0x100205ca0: movk     w3, #0x2cf2, lsl #16
    0x100205ca4: mov      w2, #0x40a
    0x100205ca8: mov      w1, #0x9687
    0x100205cac: movk     w1, #0x9566, lsl #16
    0x100205cb0: mov      w16, #0x7092
    0x100205cb4: movk     w16, #0xc9bf, lsl #16
    0x100205cb8: add      x15, sp, #0xcf0
    0x100205cbc: adrp     x7, #0x1003e3000
    0x100205cc0: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x100205cc4: mov      w8, #0xf09e
    0x100205cc8: movk     w8, #0x59bc, lsl #16
    0x100205ccc: eor      w8, w22, w8
    0x100205cd0: and      w8, w8, w0, lsl #1
    0x100205cd4: sub      w8, w0, w8
    0x100205cd8: mov      w0, #0x646a
    0x100205cdc: movk     w0, #0x6a99, lsl #16
    0x100205ce0: mov      w9, #0x790d
    0x100205ce4: movk     w9, #0x2cde, lsl #16
    0x100205ce8: add      w8, w8, w9
    0x100205cec: b        #0x100205d24
    0x100205cf0: add      w22, w11, #0x7d
    0x100205cf4: sub      w9, w11, #0xe9
    0x100205cf8: add      w12, w19, #0x205
    0x100205cfc: cmp      w10, w12
    0x100205d00: cset     w10, ge
    0x100205d04: eor      w10, w9, w10
    0x100205d08: bic      w10, w4, w10
## target 0x100205cf0
    0x100205cf0: add      w22, w11, #0x7d
    0x100205cf4: sub      w9, w11, #0xe9
    0x100205cf8: add      w12, w19, #0x205
    0x100205cfc: cmp      w10, w12
    0x100205d00: cset     w10, ge
    0x100205d04: eor      w10, w9, w10
    0x100205d08: bic      w10, w4, w10
    0x100205d0c: eor      w12, w22, w5
    0x100205d10: mul      w10, w10, w12
    0x100205d14: eor      w10, w10, w11
    0x100205d18: ldr      x10, [x7, w10, sxtw #3]
    0x100205d1c: mov      x17, #0x9b5a
    0x100205d20: braa     x10, x17
    0x100205d24: sub      w9, w22, #0x166
    0x100205d28: eor      w10, w8, #0xffffff83
    0x100205d2c: add      x11, x15, x23
    0x100205d30: strb     w10, [x11]
    0x100205d34: sub      w10, w22, #0x27c
    0x100205d38: lsr      w8, w8, w10
    0x100205d3c: eor      w8, w8, w3
    0x100205d40: eor      w10, w9, w20
    0x100205d44: mul      w10, w10, w26
    0x100205d48: cmp      x23, #0xf
    0x100205d4c: cset     w11, eq
    0x100205d50: eor      w12, w10, w27
    0x100205d54: mul      w11, w12, w11
    0x100205d58: eor      w11, w11, w9
    0x100205d5c: ldr      x11, [x7, w11, sxtw #3]
    0x100205d60: mov      x17, #0xbd5c
    0x100205d64: braa     x11, x17
    0x100205d68: eor      w22, w9, w21
    0x100205d6c: add      w24, w24, #1
    0x100205d70: add      w25, w25, #2
    0x100205d74: add      x23, x23, #1
    0x100205d78: b        #0x100205b9c
    0x100205d7c: mov      w9, #0x319
    0x100205d80: eor      w9, w11, w9
    0x100205d84: mov      w12, #0x83
    0x100205d88: eor      w22, w11, w12
    0x100205d8c: add      w12, w19, w9
    0x100205d90: add      w12, w12, #0xea
    0x100205d94: cmp      w10, w12
    0x100205d98: cset     w10, ne
    0x100205d9c: sub      w12, w22, #0x201
    0x100205da0: mul      w10, w10, w12
    0x100205da4: eor      w10, w10, w11
    0x100205da8: ldr      x10, [x7, w10, sxtw #3]
    0x100205dac: mov      x17, #0x9b5a
    0x100205db0: braa     x10, x17
    0x100205db4: add      w8, w19, #0x24d
    0x100205db8: mov      x9, #0x5b3a
    0x100205dbc: movk     x9, #0x6410, lsl #16
    0x100205dc0: movk     x9, #0xa1c2, lsl #32
    0x100205dc4: movk     x9, #0xb14d, lsl #48
    0x100205dc8: add      x9, x21, x9
    0x100205dcc: ldr      x0, [x9]
    0x100205dd0: cmp      x0, #0
    0x100205dd4: cset     w9, eq
    0x100205dd8: mov      w10, #0x39
    0x100205ddc: mul      w9, w9, w10
    0x100205de0: eor      w8, w9, w8
    0x100205de4: ldr      x8, [x14, w8, sxtw #3]
    0x100205de8: mov      x17, #0x19ef
    0x100205dec: braa     x8, x17
    0x100205df0: ldr      w8, [x26, #0xae8]
    0x100205df4: ldr      w9, [x25, #0xae0]
    0x100205df8: mov      x24, #0x365d
    0x100205dfc: movk     x24, #0x5bfd, lsl #16
    0x100205e00: movk     x24, #0x8d9c, lsl #32
    0x100205e04: movk     x24, #0xc9a, lsl #48
    0x100205e08: eor      w8, w8, w24
    0x100205e0c: eor      w8, w8, w9
## target 0x100206378
    0x100206378: mov      x15, #0
    0x10020637c: mov      x11, x10
    0x100206380: mov      w10, #0x2504
    0x100206384: movk     w10, #0x19c6, lsl #16
    0x100206388: mov      x20, #0x365d
    0x10020638c: movk     x20, #0x5bfd, lsl #16
    0x100206390: movk     x20, #0x8d9c, lsl #32
    0x100206394: movk     x20, #0xc9a, lsl #48
    0x100206398: ldr      w7, [sp, #0x578]
    0x10020639c: b        #0x100207768
    0x1002063a0: mov      w8, #0x5b3
    0x1002063a4: ldr      x9, [sp, #0x578]
    0x1002063a8: str      x9, [sp, #0x790]
    0x1002063ac: eor      w9, w10, w8
    0x1002063b0: ldrb     w8, [sp, #0xcf0]
    0x1002063b4: mov      w10, #0x8e
    0x1002063b8: eor      w8, w8, w10
    0x1002063bc: strb     w8, [sp, #0xd00]
    0x1002063c0: ldrb     w8, [sp, #0xcf1]
    0x1002063c4: eor      w8, w8, w10
    0x1002063c8: strb     w8, [sp, #0xd01]
    0x1002063cc: ldrb     w8, [sp, #0xcf2]
    0x1002063d0: eor      w8, w8, w10
    0x1002063d4: strb     w8, [sp, #0xd02]
    0x1002063d8: ldrb     w8, [sp, #0xcf3]
    0x1002063dc: eor      w8, w8, w10
    0x1002063e0: strb     w8, [sp, #0xd03]
    0x1002063e4: ldrb     w8, [sp, #0xcf4]
    0x1002063e8: mov      w11, #0x67
    0x1002063ec: eor      w8, w8, w11
    0x1002063f0: eor      w8, w9, w8
    0x1002063f4: strb     w8, [sp, #0xd04]
    0x1002063f8: ldrb     w8, [sp, #0xcf5]
    0x1002063fc: eor      w8, w8, w10
    0x100206400: strb     w8, [sp, #0xd05]
    0x100206404: ldrb     w8, [sp, #0xcf6]
    0x100206408: eor      w8, w8, w10
    0x10020640c: strb     w8, [sp, #0xd06]
    0x100206410: ldrb     w8, [sp, #0xcf7]
    0x100206414: eor      w8, w8, w10
    0x100206418: strb     w8, [sp, #0xd07]
    0x10020641c: ldrb     w8, [sp, #0xcf8]
    0x100206420: eor      w8, w8, w10
    0x100206424: strb     w8, [sp, #0xd08]
    0x100206428: ldrb     w8, [sp, #0xcf9]
    0x10020642c: eor      w8, w8, w10
    0x100206430: strb     w8, [sp, #0xd09]
    0x100206434: ldrb     w8, [sp, #0xcfa]
    0x100206438: eor      w8, w8, w10
    0x10020643c: strb     w8, [sp, #0xd0a]
    0x100206440: ldrb     w8, [sp, #0xcfb]
    0x100206444: eor      w8, w8, w10
    0x100206448: strb     w8, [sp, #0xd0b]
    0x10020644c: ldrb     w8, [sp, #0xcfc]
    0x100206450: eor      w8, w8, w10
    0x100206454: strb     w8, [sp, #0xd0c]
    0x100206458: ldrb     w8, [sp, #0xcfd]
    0x10020645c: eor      w8, w8, w10
    0x100206460: strb     w8, [sp, #0xd0d]
    0x100206464: ldrb     w8, [sp, #0xcfe]
    0x100206468: eor      w8, w8, w10
    0x10020646c: strb     w8, [sp, #0xd0e]
    0x100206470: ldrb     w8, [sp, #0xcff]
    0x100206474: eor      w8, w8, w10
    0x100206478: strb     w8, [sp, #0xd0f]
    0x10020647c: mov      w8, #0x1d6b
    0x100206480: movk     w8, #0x815a, lsl #16
    0x100206484: sub      w8, w8, #3
    0x100206488: str      w8, [sp, #0xdc8]
    0x10020648c: mov      x8, #0xcb16
    0x100206490: movk     x8, #0x29dc, lsl #16
    0x100206494: movk     x8, #0xfcd8, lsl #32
## target 0x100206cc4
    0x100206cc4: mov      w8, #0xb7fb
    0x100206cc8: movk     w8, #0xc0a2, lsl #16
    0x100206ccc: ldr      w9, [x23, #0xae8]
    0x100206cd0: adrp     x10, #0x100400000
    0x100206cd4: ldr      w10, [x10, #0xae0]
    0x100206cd8: add      w9, w10, w9
    0x100206cdc: eor      w9, w9, w27
    0x100206ce0: mul      w9, w9, w28
    0x100206ce4: adrp     x10, #0x1003a3000
    0x100206ce8: add      x10, x10, #0xc80  ; ptr 0x1003a3c80
    0x100206cec: add      x10, x10, w9, uxtb
    0x100206cf0: ldrb     w10, [x10]
    0x100206cf4: eor      w10, w10, w24
    0x100206cf8: adrp     x11, #0x1003a3000
    0x100206cfc: add      x11, x11, #0xd80  ; ptr 0x1003a3d80
    0x100206d00: ldrb     w10, [x11, w10, uxtw]
    0x100206d04: add      w21, w26, w8
    0x100206d08: eor      w8, w9, w10
    0x100206d0c: and      w8, w8, #0xff
    0x100206d10: add      w8, w8, #0x654
    0x100206d14: ldr      x8, [x6, w8, uxtw #3]
    0x100206d18: mov      w0, #0x10
    0x100206d1c: mov      x27, #0x4924
    0x100206d20: movk     x27, #0x7777, lsl #16
    0x100206d24: movk     x27, #0x40, lsl #32
    0x100206d28: movk     x27, #0x100, lsl #48
    0x100206d2c: mov      x1, x27
    0x100206d30: mov      x17, #0xf5d9
    0x100206d34: blraa    x8, x17
    0x100206d38: adrp     x7, #0x1003e3000
    0x100206d3c: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x100206d40: str      x0, [sp, #0xa30]
    0x100206d44: cmp      x0, #0
    0x100206d48: cset     w8, eq
    0x100206d4c: eor      w8, w21, w8
    0x100206d50: and      w8, w8, #1
    0x100206d54: orr      w8, w8, w8, lsl #1
    0x100206d58: orr      w8, w8, w26
    0x100206d5c: ldr      x8, [x7, w8, sxtw #3]
    0x100206d60: mov      x17, #0xb236
    0x100206d64: braa     x8, x17
    0x100206d68: mov      w8, #0x437b
    0x100206d6c: movk     w8, #0x3f5d, lsl #16
    0x100206d70: and      w8, w21, w8
    0x100206d74: sub      w9, w8, #0x259
    0x100206d78: orr      w24, w9, #0x80
    0x100206d7c: mov      w9, #0x7327
    0x100206d80: movk     w9, #0xb336, lsl #16
    0x100206d84: add      w9, w8, w9
    0x100206d88: mov      w10, #0x8aff
    0x100206d8c: movk     w10, #0x4cc9, lsl #16
    0x100206d90: ldr      w13, [sp, #0x570]
    0x100206d94: mov      w11, w13
    0x100206d98: mov      w12, #0x3132
    0x100206d9c: movk     w12, #0x5e48, lsl #16
    0x100206da0: add      w12, w12, #0x10
    0x100206da4: cmp      w13, w12
    0x100206da8: mov      x12, #0x100000000
    0x100206dac: csel     x12, x12, xzr, lo
    0x100206db0: orr      x11, x11, x12
    0x100206db4: mov      x12, #0xc2cf
    0x100206db8: movk     x12, #0xa990, lsl #16
    0x100206dbc: movk     x12, #0xaf29, lsl #32
    0x100206dc0: movk     x12, #0x2c7d, lsl #48
    0x100206dc4: add      x11, x11, x12
    0x100206dc8: mov      x12, #0xb71
    0x100206dcc: movk     x12, #0xf827, lsl #16
    0x100206dd0: movk     x12, #0x50d5, lsl #32
    0x100206dd4: movk     x12, #0xd382, lsl #48
    0x100206dd8: add      x13, x11, x12
    0x100206ddc: add      x14, x13, #0x7e
    0x100206de0: ldrb     w14, [x22, x14]
## target 0x100207220
    0x100207220: mov      w17, #0x3b5
    0x100207224: eor      w1, w4, w17
    0x100207228: mov      w4, #0x45
    0x10020722c: eor      w4, w1, w4
    0x100207230: add      w4, w4, w4, lsl #4
    0x100207234: eor      w17, w1, w17
    0x100207238: mov      w6, #0xed60
    0x10020723c: cmp      w6, w0, uxth
    0x100207240: cset     w0, eq
    0x100207244: add      w17, w17, w4
    0x100207248: sub      w17, w17, #0x240
    0x10020724c: mul      w17, w17, w0
    0x100207250: eor      w17, w17, w1
    0x100207254: ldr      x6, [x22, w17, sxtw #3]
    0x100207258: mov      w0, #-0xa427
    0x10020725c: mov      x1, x5
    0x100207260: mov      x17, #0x6490
    0x100207264: braa     x6, x17
    0x100207268: mov      w17, #0x583
    0x10020726c: eor      w0, w4, w17
    0x100207270: add      w17, w4, #0x186
    0x100207274: add      w2, w3, w2
    0x100207278: mov      w5, #0x89d0
    0x10020727c: movk     w5, #0xf0, lsl #16
    0x100207280: add      w5, w5, w2, lsl #1
    0x100207284: mov      w6, #0xadc8
    0x100207288: movk     w6, #0xfce, lsl #16
    0x10020728c: and      w5, w5, w6
    0x100207290: sub      w2, w2, w5
    0x100207294: mov      w5, #0x9bcc
    0x100207298: movk     w5, #0x405f, lsl #16
    0x10020729c: add      w5, w2, w5
    0x1002072a0: mov      w2, #-0x76b8
    0x1002072a4: add      w2, w2, w3, lsl #1
    0x1002072a8: mov      w6, #-0x2296
    0x1002072ac: eor      w6, w4, w6
    0x1002072b0: and      w2, w6, w2
    0x1002072b4: sub      w2, w3, w2
    0x1002072b8: mov      w3, #-0x4c0b
    0x1002072bc: add      w2, w2, w3
    0x1002072c0: mov      w3, #-0x6f52
    0x1002072c4: eor      w2, w2, w3
    0x1002072c8: mov      w3, #-0x1423
    0x1002072cc: add      w11, w11, w3
    0x1002072d0: add      w11, w11, w2
    0x1002072d4: mov      w2, #0x5ea7
    0x1002072d8: eor      w2, w11, w2
    0x1002072dc: mov      w3, #-0x42b2
    0x1002072e0: and      w11, w3, w11, lsl #1
    0x1002072e4: add      w2, w2, w11
    0x1002072e8: mov      w11, #-0x4a83
    0x1002072ec: add      w11, w2, w11
    0x1002072f0: mov      w3, #-0x5eaa
    0x1002072f4: add      w2, w2, w3
    0x1002072f8: mov      w3, #0xfffd
    0x1002072fc: cmp      w3, w2, uxth
    0x100207300: cset     w2, hi
    0x100207304: lsl      w3, w2, #1
    0x100207308: orr      w2, w3, w2, lsl #5
    0x10020730c: eor      w17, w2, w17
    0x100207310: ldr      x2, [x22, w17, sxtw #3]
    0x100207314: mov      x7, x22
    0x100207318: mov      x17, #0xd64c
    0x10020731c: braa     x2, x17
    0x100207320: sub      w4, w0, #0x281
    0x100207324: and      w17, w11, #0xffff
    0x100207328: mov      w2, #0x17ed
    0x10020732c: eor      w2, w4, w2
    0x100207330: cmp      w17, w2, uxth
    0x100207334: mov      w17, #0x10000
    0x100207338: csel     w17, w17, wzr, lo
    0x10020733c: and      w2, w5, #0xffff
## target 0x1002074e8
    0x1002074e8: sub      w17, w20, #0x4ed
    0x1002074ec: mov      w4, #0x388
    0x1002074f0: orr      w4, w17, w4
    0x1002074f4: cmp      w7, #2
    0x1002074f8: cset     w17, eq
    0x1002074fc: mov      w7, #0x12c
    0x100207500: eor      w7, w4, w7
    0x100207504: mul      w17, w7, w17
    0x100207508: eor      w17, w17, w20
    0x10020750c: ldr      x7, [x22, w17, sxtw #3]
    0x100207510: mov      x17, #0x6490
    0x100207514: braa     x7, x17
    0x100207518: add      x10, x6, #3
    0x10020751c: mov      w17, #0x3e1
    0x100207520: eor      w17, w4, w17
    0x100207524: add      w1, w17, w17, lsl #1
    0x100207528: mov      w17, #0xe9a7
    0x10020752c: add      w17, w4, w17
    0x100207530: sub      w6, w0, w17
    0x100207534: eor      w7, w17, w0
    0x100207538: bic      w6, w6, w7
    0x10020753c: and      w7, w0, w7
    0x100207540: orr      w6, w7, w6
    0x100207544: ubfx     w6, w6, #0xf, #1
    0x100207548: eor      w6, w6, #1
    0x10020754c: mov      w7, #0xea79
    0x100207550: add      w7, w1, w7
    0x100207554: eor      w17, w7, w17
    0x100207558: mov      w7, #0x15
    0x10020755c: mul      w6, w6, w7
    0x100207560: eor      w17, w17, w6
    0x100207564: ldr      x6, [x22, w17, sxtw #3]
    0x100207568: mov      x17, #0x5fa6
    0x10020756c: braa     x6, x17
    0x100207570: add      w17, w1, #0x351
    0x100207574: mov      w4, #0x13b
    0x100207578: eor      w4, w1, w4
    0x10020757c: add      w4, w4, w4, lsl #1
    0x100207580: mov      w6, #0xed70
    0x100207584: cmp      w6, w0, uxth
    0x100207588: cset     w0, eq
    0x10020758c: mov      w6, #0x4a1
    0x100207590: eor      w17, w17, w6
    0x100207594: eor      w17, w17, w4
    0x100207598: mul      w17, w17, w0
    0x10020759c: eor      w17, w17, w1
    0x1002075a0: ldr      x6, [x22, w17, sxtw #3]
    0x1002075a4: mov      w0, #-0xa427
    0x1002075a8: mov      x1, x5
    0x1002075ac: mov      x17, #0xa40b
    0x1002075b0: braa     x6, x17
    0x1002075b4: mov      w17, #0x710
    0x1002075b8: eor      w17, w4, w17
    0x1002075bc: mov      w0, #0x1a2
    0x1002075c0: eor      w0, w17, w0
    0x1002075c4: sub      w4, w0, #0x1b2
    0x1002075c8: sub      w20, w0, #0x17a
    0x1002075cc: and      w7, w7, #0xff
    0x1002075d0: cmp      w7, w20, uxtb
    0x1002075d4: cset     w7, eq
    0x1002075d8: mov      w20, #0x11b
    0x1002075dc: mul      w7, w7, w20
    0x1002075e0: eor      w17, w7, w17
    0x1002075e4: ldr      x7, [x22, w17, sxtw #3]
    0x1002075e8: mov      x17, #0xa40b
    0x1002075ec: braa     x7, x17
    0x1002075f0: mov      w17, #0x578
    0x1002075f4: eor      w17, w0, w17
    0x1002075f8: mov      w7, #0x143
    0x1002075fc: mov      w4, #0x542
    0x100207600: eor      w4, w0, w4
    0x100207604: add      w4, w4, w4, lsl #4
## target 0x100207518
    0x100207518: add      x10, x6, #3
    0x10020751c: mov      w17, #0x3e1
    0x100207520: eor      w17, w4, w17
    0x100207524: add      w1, w17, w17, lsl #1
    0x100207528: mov      w17, #0xe9a7
    0x10020752c: add      w17, w4, w17
    0x100207530: sub      w6, w0, w17
    0x100207534: eor      w7, w17, w0
    0x100207538: bic      w6, w6, w7
    0x10020753c: and      w7, w0, w7
    0x100207540: orr      w6, w7, w6
    0x100207544: ubfx     w6, w6, #0xf, #1
    0x100207548: eor      w6, w6, #1
    0x10020754c: mov      w7, #0xea79
    0x100207550: add      w7, w1, w7
    0x100207554: eor      w17, w7, w17
    0x100207558: mov      w7, #0x15
    0x10020755c: mul      w6, w6, w7
    0x100207560: eor      w17, w17, w6
    0x100207564: ldr      x6, [x22, w17, sxtw #3]
    0x100207568: mov      x17, #0x5fa6
    0x10020756c: braa     x6, x17
    0x100207570: add      w17, w1, #0x351
    0x100207574: mov      w4, #0x13b
    0x100207578: eor      w4, w1, w4
    0x10020757c: add      w4, w4, w4, lsl #1
    0x100207580: mov      w6, #0xed70
    0x100207584: cmp      w6, w0, uxth
    0x100207588: cset     w0, eq
    0x10020758c: mov      w6, #0x4a1
    0x100207590: eor      w17, w17, w6
    0x100207594: eor      w17, w17, w4
    0x100207598: mul      w17, w17, w0
    0x10020759c: eor      w17, w17, w1
    0x1002075a0: ldr      x6, [x22, w17, sxtw #3]
    0x1002075a4: mov      w0, #-0xa427
    0x1002075a8: mov      x1, x5
    0x1002075ac: mov      x17, #0xa40b
    0x1002075b0: braa     x6, x17
    0x1002075b4: mov      w17, #0x710
    0x1002075b8: eor      w17, w4, w17
    0x1002075bc: mov      w0, #0x1a2
    0x1002075c0: eor      w0, w17, w0
    0x1002075c4: sub      w4, w0, #0x1b2
    0x1002075c8: sub      w20, w0, #0x17a
    0x1002075cc: and      w7, w7, #0xff
    0x1002075d0: cmp      w7, w20, uxtb
    0x1002075d4: cset     w7, eq
    0x1002075d8: mov      w20, #0x11b
    0x1002075dc: mul      w7, w7, w20
    0x1002075e0: eor      w17, w7, w17
    0x1002075e4: ldr      x7, [x22, w17, sxtw #3]
    0x1002075e8: mov      x17, #0xa40b
    0x1002075ec: braa     x7, x17
    0x1002075f0: mov      w17, #0x578
    0x1002075f4: eor      w17, w0, w17
    0x1002075f8: mov      w7, #0x143
    0x1002075fc: mov      w4, #0x542
    0x100207600: eor      w4, w0, w4
    0x100207604: add      w4, w4, w4, lsl #4
    0x100207608: mov      w20, #0xee97
    0x10020760c: eor      w20, w4, w20
    0x100207610: and      w5, w5, #0xffff
    0x100207614: cmp      w5, w20, uxth
    0x100207618: cset     w5, eq
    0x10020761c: mov      w20, #-0xe6
    0x100207620: madd     w17, w17, w7, w20
    0x100207624: mul      w17, w5, w17
    0x100207628: eor      w17, w17, w0
    0x10020762c: ldr      x5, [x22, w17, sxtw #3]
    0x100207630: mov      w0, #-0xa427
    0x100207634: mov      x17, #0xabfa
## target 0x100207570
    0x100207570: add      w17, w1, #0x351
    0x100207574: mov      w4, #0x13b
    0x100207578: eor      w4, w1, w4
    0x10020757c: add      w4, w4, w4, lsl #1
    0x100207580: mov      w6, #0xed70
    0x100207584: cmp      w6, w0, uxth
    0x100207588: cset     w0, eq
    0x10020758c: mov      w6, #0x4a1
    0x100207590: eor      w17, w17, w6
    0x100207594: eor      w17, w17, w4
    0x100207598: mul      w17, w17, w0
    0x10020759c: eor      w17, w17, w1
    0x1002075a0: ldr      x6, [x22, w17, sxtw #3]
    0x1002075a4: mov      w0, #-0xa427
    0x1002075a8: mov      x1, x5
    0x1002075ac: mov      x17, #0xa40b
    0x1002075b0: braa     x6, x17
    0x1002075b4: mov      w17, #0x710
    0x1002075b8: eor      w17, w4, w17
    0x1002075bc: mov      w0, #0x1a2
    0x1002075c0: eor      w0, w17, w0
    0x1002075c4: sub      w4, w0, #0x1b2
    0x1002075c8: sub      w20, w0, #0x17a
    0x1002075cc: and      w7, w7, #0xff
    0x1002075d0: cmp      w7, w20, uxtb
    0x1002075d4: cset     w7, eq
    0x1002075d8: mov      w20, #0x11b
    0x1002075dc: mul      w7, w7, w20
    0x1002075e0: eor      w17, w7, w17
    0x1002075e4: ldr      x7, [x22, w17, sxtw #3]
    0x1002075e8: mov      x17, #0xa40b
    0x1002075ec: braa     x7, x17
    0x1002075f0: mov      w17, #0x578
    0x1002075f4: eor      w17, w0, w17
    0x1002075f8: mov      w7, #0x143
    0x1002075fc: mov      w4, #0x542
    0x100207600: eor      w4, w0, w4
    0x100207604: add      w4, w4, w4, lsl #4
    0x100207608: mov      w20, #0xee97
    0x10020760c: eor      w20, w4, w20
    0x100207610: and      w5, w5, #0xffff
    0x100207614: cmp      w5, w20, uxth
    0x100207618: cset     w5, eq
    0x10020761c: mov      w20, #-0xe6
    0x100207620: madd     w17, w17, w7, w20
    0x100207624: mul      w17, w5, w17
    0x100207628: eor      w17, w17, w0
    0x10020762c: ldr      x5, [x22, w17, sxtw #3]
    0x100207630: mov      w0, #-0xa427
    0x100207634: mov      x17, #0xabfa
    0x100207638: braa     x5, x17
    0x10020763c: add      x30, x6, #3
    0x100207640: b        #0x100207268
    0x100207644: sub      w8, w26, #0x662
    0x100207648: mov      w0, #-0xa42c
    0x10020764c: mov      w9, #0x84
    0x100207650: eor      w9, w8, w9
    0x100207654: mov      w10, #0x35
    0x100207658: mul      w20, w9, w10
    0x10020765c: sub      w9, w8, #0x5e
    0x100207660: mov      w10, #0x408
    0x100207664: orr      w27, w9, w10
    0x100207668: cmp      x22, #0
    0x10020766c: cset     w9, eq
    0x100207670: add      w10, w20, w27
    0x100207674: sub      w10, w10, #0x156
    0x100207678: mul      w9, w10, w9
    0x10020767c: eor      w8, w9, w8
    0x100207680: ldr      x8, [x7, w8, sxtw #3]
    0x100207684: mov      w24, #0x893d
    0x100207688: movk     w24, #0xda48, lsl #16
    0x10020768c: mov      x17, #0xa40b
## target 0x1002075b4
    0x1002075b4: mov      w17, #0x710
    0x1002075b8: eor      w17, w4, w17
    0x1002075bc: mov      w0, #0x1a2
    0x1002075c0: eor      w0, w17, w0
    0x1002075c4: sub      w4, w0, #0x1b2
    0x1002075c8: sub      w20, w0, #0x17a
    0x1002075cc: and      w7, w7, #0xff
    0x1002075d0: cmp      w7, w20, uxtb
    0x1002075d4: cset     w7, eq
    0x1002075d8: mov      w20, #0x11b
    0x1002075dc: mul      w7, w7, w20
    0x1002075e0: eor      w17, w7, w17
    0x1002075e4: ldr      x7, [x22, w17, sxtw #3]
    0x1002075e8: mov      x17, #0xa40b
    0x1002075ec: braa     x7, x17
    0x1002075f0: mov      w17, #0x578
    0x1002075f4: eor      w17, w0, w17
    0x1002075f8: mov      w7, #0x143
    0x1002075fc: mov      w4, #0x542
    0x100207600: eor      w4, w0, w4
    0x100207604: add      w4, w4, w4, lsl #4
    0x100207608: mov      w20, #0xee97
    0x10020760c: eor      w20, w4, w20
    0x100207610: and      w5, w5, #0xffff
    0x100207614: cmp      w5, w20, uxth
    0x100207618: cset     w5, eq
    0x10020761c: mov      w20, #-0xe6
    0x100207620: madd     w17, w17, w7, w20
    0x100207624: mul      w17, w5, w17
    0x100207628: eor      w17, w17, w0
    0x10020762c: ldr      x5, [x22, w17, sxtw #3]
    0x100207630: mov      w0, #-0xa427
    0x100207634: mov      x17, #0xabfa
    0x100207638: braa     x5, x17
    0x10020763c: add      x30, x6, #3
    0x100207640: b        #0x100207268
    0x100207644: sub      w8, w26, #0x662
    0x100207648: mov      w0, #-0xa42c
    0x10020764c: mov      w9, #0x84
    0x100207650: eor      w9, w8, w9
    0x100207654: mov      w10, #0x35
    0x100207658: mul      w20, w9, w10
    0x10020765c: sub      w9, w8, #0x5e
    0x100207660: mov      w10, #0x408
    0x100207664: orr      w27, w9, w10
    0x100207668: cmp      x22, #0
    0x10020766c: cset     w9, eq
    0x100207670: add      w10, w20, w27
    0x100207674: sub      w10, w10, #0x156
    0x100207678: mul      w9, w10, w9
    0x10020767c: eor      w8, w9, w8
    0x100207680: ldr      x8, [x7, w8, sxtw #3]
    0x100207684: mov      w24, #0x893d
    0x100207688: movk     w24, #0xda48, lsl #16
    0x10020768c: mov      x17, #0xa40b
    0x100207690: braa     x8, x17
    0x100207694: mov      w12, #0x249a
    0x100207698: movk     w12, #0x8ba8, lsl #16
    0x10020769c: mov      w10, #0x6630
    0x1002076a0: movk     w10, #0x7853, lsl #16
    0x1002076a4: add      w13, w26, w10
    0x1002076a8: mov      x14, #0x100000000
    0x1002076ac: mov      w15, #0x5d
    0x1002076b0: mov      w16, #0xff97
    0x1002076b4: movk     w16, #0x71e1, lsl #16
    0x1002076b8: mov      w1, #0xb
    0x1002076bc: mov      w17, #0x2504
    0x1002076c0: movk     w17, #0x19c6, lsl #16
    0x1002076c4: mov      x20, #0x365d
    0x1002076c8: movk     x20, #0x5bfd, lsl #16
    0x1002076cc: movk     x20, #0x8d9c, lsl #32
    0x1002076d0: movk     x20, #0xc9a, lsl #48
## target 0x10020763c
    0x10020763c: add      x30, x6, #3
    0x100207640: b        #0x100207268
    0x100207644: sub      w8, w26, #0x662
    0x100207648: mov      w0, #-0xa42c
    0x10020764c: mov      w9, #0x84
    0x100207650: eor      w9, w8, w9
    0x100207654: mov      w10, #0x35
    0x100207658: mul      w20, w9, w10
    0x10020765c: sub      w9, w8, #0x5e
    0x100207660: mov      w10, #0x408
    0x100207664: orr      w27, w9, w10
    0x100207668: cmp      x22, #0
    0x10020766c: cset     w9, eq
    0x100207670: add      w10, w20, w27
    0x100207674: sub      w10, w10, #0x156
    0x100207678: mul      w9, w10, w9
    0x10020767c: eor      w8, w9, w8
    0x100207680: ldr      x8, [x7, w8, sxtw #3]
    0x100207684: mov      w24, #0x893d
    0x100207688: movk     w24, #0xda48, lsl #16
    0x10020768c: mov      x17, #0xa40b
    0x100207690: braa     x8, x17
    0x100207694: mov      w12, #0x249a
    0x100207698: movk     w12, #0x8ba8, lsl #16
    0x10020769c: mov      w10, #0x6630
    0x1002076a0: movk     w10, #0x7853, lsl #16
    0x1002076a4: add      w13, w26, w10
    0x1002076a8: mov      x14, #0x100000000
    0x1002076ac: mov      w15, #0x5d
    0x1002076b0: mov      w16, #0xff97
    0x1002076b4: movk     w16, #0x71e1, lsl #16
    0x1002076b8: mov      w1, #0xb
    0x1002076bc: mov      w17, #0x2504
    0x1002076c0: movk     w17, #0x19c6, lsl #16
    0x1002076c4: mov      x20, #0x365d
    0x1002076c8: movk     x20, #0x5bfd, lsl #16
    0x1002076cc: movk     x20, #0x8d9c, lsl #32
    0x1002076d0: movk     x20, #0xc9a, lsl #48
    0x1002076d4: ldr      w7, [sp, #0x578]
    0x1002076d8: cmp      w13, w12
    0x1002076dc: cset     w2, lo
    0x1002076e0: add      w3, w11, #0x3d7
    0x1002076e4: cmp      w17, w9
    0x1002076e8: csel     x10, x14, xzr, lo
    0x1002076ec: add      x4, x8, w17, uxtw
    0x1002076f0: add      x10, x4, x10
    0x1002076f4: ldr      x4, [sp, #0x538]
    0x1002076f8: ldrb     w4, [x4, x10]
    0x1002076fc: add      x10, x0, x10
    0x100207700: eor      w5, w4, w15
    0x100207704: lsl      w4, w4, #1
    0x100207708: and      w4, w4, #0xbbbbbbbb
    0x10020770c: add      w4, w5, w4
    0x100207710: sub      w4, w4, #0x10
    0x100207714: strb     w4, [x10]
    0x100207718: add      w10, w17, #1
    0x10020771c: add      w17, w17, w16
    0x100207720: cmp      w17, w12
    0x100207724: cset     w4, lo
    0x100207728: eor      w4, w2, w4
    0x10020772c: cmp      w17, w13
    0x100207730: cset     w17, lo
    0x100207734: cmp      w4, #0
    0x100207738: csel     w17, w2, w17, ne
    0x10020773c: eor      w17, w17, #1
    0x100207740: mul      w17, w17, w1
    0x100207744: eor      w17, w17, w3
    0x100207748: ldr      x2, [x6, w17, sxtw #3]
    0x10020774c: mov      x17, #0x4a7d
    0x100207750: braa     x2, x17
    0x100207754: mov      x17, x10
    0x100207758: b        #0x1002076d8
## target 0x100207754
    0x100207754: mov      x17, x10
    0x100207758: b        #0x1002076d8
    0x10020775c: cmp      w10, w9
    0x100207760: mov      x12, #0x100000000
    0x100207764: csel     x15, x12, xzr, lo
    0x100207768: mov      w12, #0xc9b5
    0x10020776c: movk     w12, #0xd81f, lsl #16
    0x100207770: mov      w13, #0xa1e7
    0x100207774: movk     w13, #0xbe59, lsl #16
    0x100207778: mov      w14, #0x208
    0x10020777c: eor      w14, w11, w14
    0x100207780: add      w22, w14, #0x394
    0x100207784: sub      w16, w11, #0x208
    0x100207788: add      x11, x8, w10, uxtw
    0x10020778c: add      x11, x11, x15
    0x100207790: add      x11, x24, x11
    0x100207794: mov      x15, #0x5984
    0x100207798: movk     x15, #0xcbbd, lsl #16
    0x10020779c: movk     x15, #0x447c, lsl #32
    0x1002077a0: movk     x15, #0xaba1, lsl #48
    0x1002077a4: add      x11, x11, x15
    0x1002077a8: mov      w15, #0xcd
    0x1002077ac: strb     w15, [x11]
    0x1002077b0: eor      w11, w22, w13
    0x1002077b4: add      w15, w11, w10
    0x1002077b8: mov      w11, #0xd2f8
    0x1002077bc: movk     w11, #0x2a1f, lsl #16
    0x1002077c0: add      w11, w7, w11
    0x1002077c4: cmp      w15, w12
    0x1002077c8: cset     w17, lo
    0x1002077cc: cmp      w11, w12
    0x1002077d0: cset     w1, lo
    0x1002077d4: eor      w17, w1, w17
    0x1002077d8: cmp      w15, w11
    0x1002077dc: cset     w15, lo
    0x1002077e0: cmp      w17, #0
    0x1002077e4: csel     w17, w1, w15, ne
    0x1002077e8: mov      w15, #0x3c7
    0x1002077ec: mul      w17, w17, w15
    0x1002077f0: eor      w16, w17, w16
    0x1002077f4: ldr      x1, [x6, w16, sxtw #3]
    0x1002077f8: adrp     x3, #0x1003a3000
    0x1002077fc: add      x3, x3, #0x980  ; ptr 0x1003a3980
    0x100207800: adrp     x4, #0x1003a3000
    0x100207804: add      x4, x4, #0x880  ; ptr 0x1003a3880
    0x100207808: mov      x17, #0x57b7
    0x10020780c: braa     x1, x17
    0x100207810: cmp      w11, w12
    0x100207814: cset     w16, lo
    0x100207818: add      w17, w13, w10
    0x10020781c: add      w10, w10, #1
    0x100207820: cmp      w10, w9
    0x100207824: mov      x1, #0x100000000
    0x100207828: csel     x1, x1, xzr, lo
    0x10020782c: add      x2, x8, #0x4ad
    0x100207830: eor      x2, x22, x2
    0x100207834: add      x1, x10, x1
    0x100207838: add      x1, x1, x2
    0x10020783c: add      x1, x0, x1
    0x100207840: mov      w2, #0x4d
    0x100207844: strb     w2, [x1]
    0x100207848: add      w17, w17, #0x2cc
    0x10020784c: cmp      w17, w12
    0x100207850: cset     w1, lo
    0x100207854: eor      w1, w16, w1
    0x100207858: cmp      w17, w11
    0x10020785c: cset     w17, lo
    0x100207860: cmp      w1, #0
    0x100207864: csel     w16, w16, w17, ne
    0x100207868: mul      w16, w16, w15
    0x10020786c: eor      w16, w16, w14
    0x100207870: ldr      x1, [x6, w16, sxtw #3]
## target 0x10020775c
    0x10020775c: cmp      w10, w9
    0x100207760: mov      x12, #0x100000000
    0x100207764: csel     x15, x12, xzr, lo
    0x100207768: mov      w12, #0xc9b5
    0x10020776c: movk     w12, #0xd81f, lsl #16
    0x100207770: mov      w13, #0xa1e7
    0x100207774: movk     w13, #0xbe59, lsl #16
    0x100207778: mov      w14, #0x208
    0x10020777c: eor      w14, w11, w14
    0x100207780: add      w22, w14, #0x394
    0x100207784: sub      w16, w11, #0x208
    0x100207788: add      x11, x8, w10, uxtw
    0x10020778c: add      x11, x11, x15
    0x100207790: add      x11, x24, x11
    0x100207794: mov      x15, #0x5984
    0x100207798: movk     x15, #0xcbbd, lsl #16
    0x10020779c: movk     x15, #0x447c, lsl #32
    0x1002077a0: movk     x15, #0xaba1, lsl #48
    0x1002077a4: add      x11, x11, x15
    0x1002077a8: mov      w15, #0xcd
    0x1002077ac: strb     w15, [x11]
    0x1002077b0: eor      w11, w22, w13
    0x1002077b4: add      w15, w11, w10
    0x1002077b8: mov      w11, #0xd2f8
    0x1002077bc: movk     w11, #0x2a1f, lsl #16
    0x1002077c0: add      w11, w7, w11
    0x1002077c4: cmp      w15, w12
    0x1002077c8: cset     w17, lo
    0x1002077cc: cmp      w11, w12
    0x1002077d0: cset     w1, lo
    0x1002077d4: eor      w17, w1, w17
    0x1002077d8: cmp      w15, w11
    0x1002077dc: cset     w15, lo
    0x1002077e0: cmp      w17, #0
    0x1002077e4: csel     w17, w1, w15, ne
    0x1002077e8: mov      w15, #0x3c7
    0x1002077ec: mul      w17, w17, w15
    0x1002077f0: eor      w16, w17, w16
    0x1002077f4: ldr      x1, [x6, w16, sxtw #3]
    0x1002077f8: adrp     x3, #0x1003a3000
    0x1002077fc: add      x3, x3, #0x980  ; ptr 0x1003a3980
    0x100207800: adrp     x4, #0x1003a3000
    0x100207804: add      x4, x4, #0x880  ; ptr 0x1003a3880
    0x100207808: mov      x17, #0x57b7
    0x10020780c: braa     x1, x17
    0x100207810: cmp      w11, w12
    0x100207814: cset     w16, lo
    0x100207818: add      w17, w13, w10
    0x10020781c: add      w10, w10, #1
    0x100207820: cmp      w10, w9
    0x100207824: mov      x1, #0x100000000
    0x100207828: csel     x1, x1, xzr, lo
    0x10020782c: add      x2, x8, #0x4ad
    0x100207830: eor      x2, x22, x2
    0x100207834: add      x1, x10, x1
    0x100207838: add      x1, x1, x2
    0x10020783c: add      x1, x0, x1
    0x100207840: mov      w2, #0x4d
    0x100207844: strb     w2, [x1]
    0x100207848: add      w17, w17, #0x2cc
    0x10020784c: cmp      w17, w12
    0x100207850: cset     w1, lo
    0x100207854: eor      w1, w16, w1
    0x100207858: cmp      w17, w11
    0x10020785c: cset     w17, lo
    0x100207860: cmp      w1, #0
    0x100207864: csel     w16, w16, w17, ne
    0x100207868: mul      w16, w16, w15
    0x10020786c: eor      w16, w16, w14
    0x100207870: ldr      x1, [x6, w16, sxtw #3]
    0x100207874: mov      x17, #0x57b7
    0x100207878: braa     x1, x17
## target 0x100207c68
    0x100207c68: mov      w8, #0xf6cf
    0x100207c6c: movk     w8, #0x7ff7, lsl #16
    0x100207c70: add      w8, w22, w8
    0x100207c74: add      w8, w8, #0x8fd
    0x100207c78: str      x21, [sp, #0x640]
    0x100207c7c: str      w8, [sp, #0x8e4]
    0x100207c80: add      w8, w22, w25
    0x100207c84: mov      w9, #0x93b9
    0x100207c88: movk     w9, #0xc380, lsl #16
    0x100207c8c: add      w8, w8, w9
    0x100207c90: mov      x28, x21
    0x100207c94: sub      w21, w8, #0x39b
    0x100207c98: b        #0x100208868
    0x100207c9c: mov      w8, #0x88
    0x100207ca0: mov      x10, x28
    0x100207ca4: orr      w28, w20, w8
    0x100207ca8: mov      w8, #0xb9
    0x100207cac: eor      w8, w28, w8
    0x100207cb0: adrp     x23, #0x100400000
    0x100207cb4: ldr      w9, [x23, #0xae8]
    0x100207cb8: ldr      w10, [x10, #0xae0]
    0x100207cbc: add      w9, w10, w9
    0x100207cc0: eor      w9, w9, w21
    0x100207cc4: mov      w21, #0x893d
    0x100207cc8: movk     w21, #0xda48, lsl #16
    0x100207ccc: mul      w9, w9, w21
    0x100207cd0: adrp     x10, #0x1003a3000
    0x100207cd4: add      x10, x10, #0x680  ; ptr 0x1003a3680
    0x100207cd8: add      x10, x10, w9, uxtb
    0x100207cdc: ldrb     w10, [x10]
    0x100207ce0: mov      w11, #0x43
    0x100207ce4: eor      w10, w10, w11
    0x100207ce8: adrp     x11, #0x1003a3000
    0x100207cec: add      x11, x11, #0x780  ; ptr 0x1003a3780
    0x100207cf0: ldrb     w10, [x11, w10, uxtw]
    0x100207cf4: mov      w11, #0x33
    0x100207cf8: mul      w25, w8, w11
    0x100207cfc: eor      w8, w9, w10
    0x100207d00: and      w8, w8, #0xff
    0x100207d04: add      w8, w8, #0x6f9
    0x100207d08: ldr      x8, [x12, w8, uxtw #3]
    0x100207d0c: ldr      x20, [sp, #0x568]
    0x100207d10: mov      x0, x20
    0x100207d14: mov      w1, #0
    0x100207d18: ldr      x2, [sp, #0x560]
    0x100207d1c: mov      x3, #-1
    0x100207d20: mov      x17, #0x8c0c
    0x100207d24: blraa    x8, x17
    0x100207d28: ldr      x8, [sp, #0x728]
    0x100207d2c: ldr      w9, [sp, #0x810]
    0x100207d30: mov      w10, #0xc2dd
    0x100207d34: movk     w10, #0x34d7, lsl #16
    0x100207d38: mov      w11, #0x4c72
    0x100207d3c: movk     w11, #0xf073, lsl #16
    0x100207d40: madd     w9, w9, w10, w11
    0x100207d44: mov      w10, #0xeffa
    0x100207d48: movk     w10, #0x7ded, lsl #16
    0x100207d4c: eor      w10, w9, w10
    0x100207d50: mov      w11, #0xdff4
    0x100207d54: movk     w11, #0xfbdb, lsl #16
    0x100207d58: and      w9, w11, w9, lsl #1
    0x100207d5c: mov      w11, #0xbf78
    0x100207d60: movk     w11, #0xe6f7, lsl #16
    0x100207d64: add      w10, w10, w11
    0x100207d68: add      w9, w10, w9
    0x100207d6c: ldr      w22, [sp, #0x558]
    0x100207d70: add      w10, w25, w22, lsl #1
    0x100207d74: mov      w11, #0x463b
    0x100207d78: movk     w11, #0x4c04, lsl #16
    0x100207d7c: add      w10, w10, w11
    0x100207d80: mov      w11, #0x4c3c
    0x100207d84: movk     w11, #0xbe61, lsl #16
## target 0x100207fcc
    0x100207fcc: mov      w0, #0
    0x100207fd0: mov      w8, #0xda
    0x100207fd4: eor      w8, w9, w8
    0x100207fd8: mov      w10, #0x33
    0x100207fdc: mul      w8, w8, w10
    0x100207fe0: mov      w10, #0x3c9
    0x100207fe4: eor      w8, w8, w10
    0x100207fe8: ldr      w10, [x27, #0x60]
    0x100207fec: and      w10, w10, #2
    0x100207ff0: cmp      w10, w8
    0x100207ff4: cset     w8, eq
    0x100207ff8: mov      w10, #0x2a3
    0x100207ffc: mul      w8, w8, w10
    0x100208000: eor      w8, w8, w9
    0x100208004: ldr      x8, [x21, w8, sxtw #3]
    0x100208008: mov      x17, #0x2729
    0x10020800c: braa     x8, x17
    0x100208010: eor      w11, w9, #0x300
    0x100208014: mov      w8, #0x97cd
    0x100208018: movk     w8, #0x1839, lsl #16
    0x10020801c: mov      w9, #0xf9b3
    0x100208020: movk     w9, #0x35e1, lsl #16
    0x100208024: add      w9, w11, w9
    0x100208028: mov      w10, #0x2ff
    0x10020802c: movk     w10, #0xca1e, lsl #16
    0x100208030: and      w9, w9, w10
    0x100208034: add      w10, w9, #0xed
    0x100208038: add      w11, w11, #0x2d9
    0x10020803c: ldr      w14, [sp, #0x578]
    0x100208040: cmp      w14, w8
    0x100208044: cset     w12, ge
    0x100208048: mov      w13, #0x17f
    0x10020804c: eor      w13, w10, w13
    0x100208050: mul      w12, w13, w12
    0x100208054: eor      w11, w12, w11
    0x100208058: ldr      x11, [x21, w11, sxtw #3]
    0x10020805c: mov      x17, #0x312c
    0x100208060: braa     x11, x17
    0x100208064: add      w9, w10, #0x39f
    0x100208068: orr      w9, w9, #4
    0x10020806c: cmp      w14, w8
    0x100208070: cset     w8, eq
    0x100208074: add      w11, w10, #0x179
    0x100208078: eor      w11, w9, w11
    0x10020807c: mul      w8, w11, w8
    0x100208080: eor      w8, w8, w10
    0x100208084: ldr      x8, [x21, w8, sxtw #3]
    0x100208088: mov      w0, #-0xa7b0
    0x10020808c: mov      x17, #0xfeeb
    0x100208090: braa     x8, x17
    0x100208094: mov      w8, #0x41ed
    0x100208098: movk     w8, #0x778, lsl #16
    0x10020809c: add      w11, w9, w8
    0x1002080a0: sub      w8, w9, #0x443
    0x1002080a4: orr      w12, w8, #0x300
    0x1002080a8: mov      x8, #0xdf55
    0x1002080ac: movk     x8, #0xee56, lsl #16
    0x1002080b0: movk     x8, #0xf70e, lsl #32
    0x1002080b4: movk     x8, #0x6353, lsl #48
    0x1002080b8: add      x10, sp, #0xcf0
    0x1002080bc: add      x8, x10, x8
    0x1002080c0: str      x8, [sp, #0x850]
    0x1002080c4: mov      w10, #0xd0
    0x1002080c8: str      x10, [sp, #0x858]
    0x1002080cc: ldr      x10, [sp, #0x6b8]
    0x1002080d0: add      x13, x27, #0x68
    0x1002080d4: str      x13, [sp, #0x5b8]
    0x1002080d8: ldr      x13, [x27, #0x68]
    0x1002080dc: cmp      x13, #0
    0x1002080e0: cset     w13, eq
    0x1002080e4: eor      w13, w11, w13
    0x1002080e8: and      w13, w13, #1
## target 0x10020996c
    0x10020996c: mov      w9, #0x1d60
    0x100209970: movk     w9, #0xfca6, lsl #16
    0x100209974: add      w9, w8, w9
    0x100209978: mov      w10, #0xe3cf
    0x10020997c: movk     w10, #0x359, lsl #16
    0x100209980: and      w21, w9, w10
    0x100209984: add      w20, w8, #0x130
    0x100209988: ldr      x0, [sp, #0x610]
    0x10020998c: cmp      x0, #0
    0x100209990: cset     w10, eq
    0x100209994: eor      w9, w10, w9
    0x100209998: and      w9, w9, #1
    0x10020999c: mov      w10, #0x3a1
    0x1002099a0: eor      w10, w20, w10
    0x1002099a4: mul      w9, w9, w10
    0x1002099a8: eor      w8, w9, w8
    0x1002099ac: ldr      x8, [x7, w8, sxtw #3]
    0x1002099b0: ldr      x22, [sp, #0x510]
    0x1002099b4: mov      x17, #0x8845
    0x1002099b8: braa     x8, x17
    0x1002099bc: add      w8, w20, #0x1ba
    0x1002099c0: ldr      x0, [sp, #0x600]
    0x1002099c4: cmp      x0, #0
    0x1002099c8: cset     w9, eq
    0x1002099cc: lsl      w10, w9, #3
    0x1002099d0: orr      w9, w10, w9, lsl #5
    0x1002099d4: orr      w8, w9, w8
    0x1002099d8: ldr      x8, [x7, w8, sxtw #3]
    0x1002099dc: mov      x17, #0x2b2
    0x1002099e0: braa     x8, x17
    0x1002099e4: ldr      w8, [x25, #0xae8]
    0x1002099e8: ldr      w9, [x23, #0xae0]
    0x1002099ec: mov      x10, #0x365d
    0x1002099f0: movk     x10, #0x5bfd, lsl #16
    0x1002099f4: movk     x10, #0x8d9c, lsl #32
    0x1002099f8: movk     x10, #0xc9a, lsl #48
    0x1002099fc: eor      w8, w8, w10
    0x100209a00: eor      w8, w8, w9
    0x100209a04: mul      w8, w8, w24
    0x100209a08: adrp     x9, #0x1003a3000
    0x100209a0c: add      x9, x9, #0xc80  ; ptr 0x1003a3c80
    0x100209a10: add      x9, x9, w8, uxtb
    0x100209a14: ldrb     w9, [x9]
    0x100209a18: mov      w10, #0x17
    0x100209a1c: eor      w9, w9, w10
    0x100209a20: adrp     x10, #0x1003a3000
    0x100209a24: add      x10, x10, #0xd80  ; ptr 0x1003a3d80
    0x100209a28: ldrb     w9, [x10, w9, uxtw]
    0x100209a2c: eor      w8, w8, w9
    0x100209a30: and      w8, w8, #0xff
    0x100209a34: add      w8, w8, #0x705
    0x100209a38: ldr      x8, [x7, w8, uxtw #3]
    0x100209a3c: mov      x17, #0xb02
    0x100209a40: blraa    x8, x17
    0x100209a44: adrp     x7, #0x1003e3000
    0x100209a48: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x100209a4c: mov      w8, #0x3c4
    0x100209a50: eor      w8, w20, w8
    0x100209a54: add      w10, w8, #0x4ff
    0x100209a58: add      w9, w8, w8, lsl #3
    0x100209a5c: lsl      w9, w9, #3
    0x100209a60: sub      w11, w20, #0x167
    0x100209a64: sub      w8, w8, #0xd
    0x100209a68: mov      x0, x19
    0x100209a6c: cmp      w19, w8
    0x100209a70: cset     w12, eq
    0x100209a74: ldr      x8, [sp, #0xa30]
    0x100209a78: sub      w13, w9, #0x3a2
    0x100209a7c: mul      w12, w12, w13
    0x100209a80: eor      w11, w12, w11
    0x100209a84: ldr      x11, [x7, w11, sxtw #3]
    0x100209a88: mov      x17, #0x1a50
## target 0x100209b50
    0x100209b50: mov      w8, #0x4f7
    0x100209b54: eor      w8, w9, w8
    0x100209b58: ldr      w9, [x25, #0xae8]
    0x100209b5c: ldr      w10, [x23, #0xae0]
    0x100209b60: mov      x11, #0x365d
    0x100209b64: movk     x11, #0x5bfd, lsl #16
    0x100209b68: movk     x11, #0x8d9c, lsl #32
    0x100209b6c: movk     x11, #0xc9a, lsl #48
    0x100209b70: eor      w9, w9, w11
    0x100209b74: eor      w9, w9, w10
    0x100209b78: mul      w9, w9, w24
    0x100209b7c: adrp     x10, #0x1003a3000
    0x100209b80: add      x10, x10, #0x880  ; ptr 0x1003a3880
    0x100209b84: add      x10, x10, w9, uxtb
    0x100209b88: ldrb     w10, [x10]
    0x100209b8c: mov      w11, #0xd9
    0x100209b90: eor      w10, w10, w11
    0x100209b94: adrp     x11, #0x1003a3000
    0x100209b98: add      x11, x11, #0x980  ; ptr 0x1003a3980
    0x100209b9c: ldrb     w10, [x11, w10, uxtw]
    0x100209ba0: mov      w11, #0x13
    0x100209ba4: mul      w22, w8, w11
    0x100209ba8: eor      w8, w9, w10
    0x100209bac: and      w8, w8, #0xff
    0x100209bb0: add      w8, w8, #0x6eb
    0x100209bb4: ldr      x8, [x7, w8, uxtw #3]
    0x100209bb8: mov      x17, #0xb02
    0x100209bbc: blraa    x8, x17
    0x100209bc0: adrp     x7, #0x1003e3000
    0x100209bc4: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x100209bc8: mov      w8, #0xa8f5
    0x100209bcc: movk     w8, #0x6131, lsl #16
    0x100209bd0: str      w8, [sp, #0x824]
    0x100209bd4: mov      w8, #0x1d60
    0x100209bd8: movk     w8, #0xfca6, lsl #16
    0x100209bdc: add      w8, w22, w8
    0x100209be0: mov      w9, #0xe3cf
    0x100209be4: movk     w9, #0x359, lsl #16
    0x100209be8: and      w21, w8, w9
    0x100209bec: add      w20, w22, #0x130
    0x100209bf0: ldr      x0, [sp, #0x610]
    0x100209bf4: cmp      x0, #0
    0x100209bf8: cset     w9, eq
    0x100209bfc: eor      w8, w9, w8
    0x100209c00: and      w8, w8, #1
    0x100209c04: mov      w9, #0x3a1
    0x100209c08: eor      w9, w20, w9
    0x100209c0c: mul      w8, w8, w9
    0x100209c10: eor      w8, w8, w22
    0x100209c14: ldr      x8, [x7, w8, sxtw #3]
    0x100209c18: ldr      x22, [sp, #0x510]
    0x100209c1c: mov      x17, #0x8845
    0x100209c20: braa     x8, x17
    0x100209c24: ldr      w8, [x25, #0xae8]
    0x100209c28: ldr      w9, [x23, #0xae0]
    0x100209c2c: add      w8, w9, w8
    0x100209c30: mov      x9, #0x365d
    0x100209c34: movk     x9, #0x5bfd, lsl #16
    0x100209c38: movk     x9, #0x8d9c, lsl #32
    0x100209c3c: movk     x9, #0xc9a, lsl #48
    0x100209c40: eor      w8, w8, w9
    0x100209c44: mul      w8, w8, w24
    0x100209c48: adrp     x9, #0x1003a3000
    0x100209c4c: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x100209c50: add      x9, x9, w8, uxtb
    0x100209c54: ldrb     w9, [x9]
    0x100209c58: mov      w10, #0x56
    0x100209c5c: eor      w9, w9, w10
    0x100209c60: adrp     x10, #0x1003a3000
    0x100209c64: add      x10, x10, #0x580  ; ptr 0x1003a3580
    0x100209c68: ldrb     w9, [x10, w9, uxtw]
    0x100209c6c: eor      w8, w8, w9
## target 0x100209f64
    0x100209f64: sub      w8, w12, #0x578
    0x100209f68: sub      w13, w12, #0x5dd
    0x100209f6c: cmp      w14, w13, sxtb
    0x100209f70: cset     w13, lt
    0x100209f74: mov      w15, #0x52
    0x100209f78: mul      w13, w13, w15
    0x100209f7c: eor      w12, w13, w12
    0x100209f80: adrp     x22, #0x1003e3000
    0x100209f84: add      x22, x22, #0xfb0  ; ptr 0x1003e3fb0
    0x100209f88: ldr      x12, [x22, w12, sxtw #3]
    0x100209f8c: mov      x17, #0x9f21
    0x100209f90: braa     x12, x17
    0x100209f94: sub      w25, w8, #0x15f
    0x100209f98: mov      w12, #0x394
    0x100209f9c: eor      w12, w25, w12
    0x100209fa0: sub      w13, w12, #0x75
    0x100209fa4: and      w14, w14, #0xff
    0x100209fa8: cmp      w14, w13, uxtb
    0x100209fac: cset     w13, eq
    0x100209fb0: mov      w14, #0x3b0
    0x100209fb4: mul      w13, w13, w14
    0x100209fb8: eor      w8, w13, w8
    0x100209fbc: ldr      x8, [x22, w8, sxtw #3]
    0x100209fc0: mov      x17, #0xac5b
    0x100209fc4: braa     x8, x17
    0x100209fc8: ldr      x8, [sp, #0x578]
    0x100209fcc: ldr      w20, [x8, #0x58]
    0x100209fd0: mov      w8, #0xff8d
    0x100209fd4: movk     w8, #0xa70b, lsl #16
    0x100209fd8: add      w8, w12, w8
    0x100209fdc: mov      w11, #0xfda9
    0x100209fe0: movk     w11, #0x58f3, lsl #16
    0x100209fe4: and      w11, w8, w11
    0x100209fe8: mov      w8, #0x118
    0x100209fec: eor      w8, w11, w8
    0x100209ff0: mov      w14, #0x4ecb
    0x100209ff4: movk     w14, #0x2f42, lsl #16
    0x100209ff8: add      x13, x14, x4
    0x100209ffc: ldrb     w15, [x24, x13]
    0x10020a000: mov      w9, #0x84
    0x10020a004: eor      w17, w15, w9
    0x10020a008: mov      w2, #0x76
    0x10020a00c: and      w15, w2, w15, lsl #1
    0x10020a010: sub      w15, w17, w15
    0x10020a014: add      w15, w15, #0x45
    0x10020a018: lsl      w15, w15, w8
    0x10020a01c: mov      w17, #-0xa000000
    0x10020a020: add      w15, w15, w17
    0x10020a024: mov      w17, #0x3b000000
    0x10020a028: eor      w15, w15, w17
    0x10020a02c: mov      w17, #0x4e000000
    0x10020a030: and      w17, w17, w15, lsl #1
    0x10020a034: mov      w22, #0xa5f1
    0x10020a038: movk     w22, #0x2714, lsl #16
    0x10020a03c: add      w15, w15, w22
    0x10020a040: sub      w15, w15, w17
    0x10020a044: add      x17, x13, #1
    0x10020a048: ldrb     w17, [x24, x17]
    0x10020a04c: eor      w2, w17, w9
    0x10020a050: mov      w21, #0xc2
    0x10020a054: and      w17, w21, w17, lsl #1
    0x10020a058: sub      w17, w2, w17
    0x10020a05c: mov      w2, #-0x1b0000
    0x10020a060: add      w17, w2, w17, lsl #16
    0x10020a064: mov      w2, #-0x5e840000
    0x10020a068: add      w17, w17, w2
    0x10020a06c: mov      w2, #-0x5e9f0000
    0x10020a070: eor      w17, w17, w2
    0x10020a074: mov      w2, #0x7a0000
    0x10020a078: and      w2, w2, w17, lsl #1
    0x10020a07c: mov      w21, #0xfbd7
    0x10020a080: movk     w21, #0x403d, lsl #16
## target 0x100209f94
    0x100209f94: sub      w25, w8, #0x15f
    0x100209f98: mov      w12, #0x394
    0x100209f9c: eor      w12, w25, w12
    0x100209fa0: sub      w13, w12, #0x75
    0x100209fa4: and      w14, w14, #0xff
    0x100209fa8: cmp      w14, w13, uxtb
    0x100209fac: cset     w13, eq
    0x100209fb0: mov      w14, #0x3b0
    0x100209fb4: mul      w13, w13, w14
    0x100209fb8: eor      w8, w13, w8
    0x100209fbc: ldr      x8, [x22, w8, sxtw #3]
    0x100209fc0: mov      x17, #0xac5b
    0x100209fc4: braa     x8, x17
    0x100209fc8: ldr      x8, [sp, #0x578]
    0x100209fcc: ldr      w20, [x8, #0x58]
    0x100209fd0: mov      w8, #0xff8d
    0x100209fd4: movk     w8, #0xa70b, lsl #16
    0x100209fd8: add      w8, w12, w8
    0x100209fdc: mov      w11, #0xfda9
    0x100209fe0: movk     w11, #0x58f3, lsl #16
    0x100209fe4: and      w11, w8, w11
    0x100209fe8: mov      w8, #0x118
    0x100209fec: eor      w8, w11, w8
    0x100209ff0: mov      w14, #0x4ecb
    0x100209ff4: movk     w14, #0x2f42, lsl #16
    0x100209ff8: add      x13, x14, x4
    0x100209ffc: ldrb     w15, [x24, x13]
    0x10020a000: mov      w9, #0x84
    0x10020a004: eor      w17, w15, w9
    0x10020a008: mov      w2, #0x76
    0x10020a00c: and      w15, w2, w15, lsl #1
    0x10020a010: sub      w15, w17, w15
    0x10020a014: add      w15, w15, #0x45
    0x10020a018: lsl      w15, w15, w8
    0x10020a01c: mov      w17, #-0xa000000
    0x10020a020: add      w15, w15, w17
    0x10020a024: mov      w17, #0x3b000000
    0x10020a028: eor      w15, w15, w17
    0x10020a02c: mov      w17, #0x4e000000
    0x10020a030: and      w17, w17, w15, lsl #1
    0x10020a034: mov      w22, #0xa5f1
    0x10020a038: movk     w22, #0x2714, lsl #16
    0x10020a03c: add      w15, w15, w22
    0x10020a040: sub      w15, w15, w17
    0x10020a044: add      x17, x13, #1
    0x10020a048: ldrb     w17, [x24, x17]
    0x10020a04c: eor      w2, w17, w9
    0x10020a050: mov      w21, #0xc2
    0x10020a054: and      w17, w21, w17, lsl #1
    0x10020a058: sub      w17, w2, w17
    0x10020a05c: mov      w2, #-0x1b0000
    0x10020a060: add      w17, w2, w17, lsl #16
    0x10020a064: mov      w2, #-0x5e840000
    0x10020a068: add      w17, w17, w2
    0x10020a06c: mov      w2, #-0x5e9f0000
    0x10020a070: eor      w17, w17, w2
    0x10020a074: mov      w2, #0x7a0000
    0x10020a078: and      w2, w2, w17, lsl #1
    0x10020a07c: mov      w21, #0xfbd7
    0x10020a080: movk     w21, #0x403d, lsl #16
    0x10020a084: add      w17, w17, w21
    0x10020a088: sub      w17, w17, w2
    0x10020a08c: eor      w15, w15, w22
    0x10020a090: eor      w17, w17, w21
    0x10020a094: orr      w15, w17, w15
    0x10020a098: mov      w17, #0x8146
    0x10020a09c: movk     w17, #0xd861, lsl #16
    0x10020a0a0: and      w17, w17, w15, lsl #1
    0x10020a0a4: mov      w21, #0xc0a3
    0x10020a0a8: movk     w21, #0xec30, lsl #16
    0x10020a0ac: add      w15, w15, w21
    0x10020a0b0: sub      w15, w15, w17
## target 0x10020a958
    0x10020a958: add      w20, w8, #0x2a
    0x10020a95c: sub      w12, w8, #0x1a7
    0x10020a960: mov      w13, #0x48
    0x10020a964: orr      w25, w12, w13
    0x10020a968: sub      w12, w25, #6
    0x10020a96c: and      w13, w14, #0xff
    0x10020a970: cmp      w13, w12, uxtb
    0x10020a974: cset     w12, eq
    0x10020a978: mov      w13, #0x62c
    0x10020a97c: mul      w12, w12, w13
    0x10020a980: eor      w8, w12, w8
    0x10020a984: ldr      x12, [x22, w8, sxtw #3]
    0x10020a988: mov      w8, #0x4ecb
    0x10020a98c: movk     w8, #0x2f42, lsl #16
    0x10020a990: adrp     x26, #0x10037f000
    0x10020a994: add      x26, x26, #0x950  ; ptr 0x10037f950
    0x10020a998: adrp     x1, #0x10039f000
    0x10020a99c: add      x1, x1, #0x904  ; ptr 0x10039f904
    0x10020a9a0: adrp     x27, #0x100380000
    0x10020a9a4: add      x27, x27, #0x2bb  ; STR 'Y^chY^chY^chY^chW[`fW[`fW[`fW[`fV]biV]biV]biV]biX\agX\agX\agX\ag'
    0x10020a9a8: mov      w9, #0x72
    0x10020a9ac: mov      x17, #0xac5b
    0x10020a9b0: braa     x12, x17
    0x10020a9b4: add      x11, x8, x4
    0x10020a9b8: ldrb     w12, [x24, x11]
    0x10020a9bc: mov      w2, #0x84
    0x10020a9c0: eor      w12, w12, w2
    0x10020a9c4: mov      w13, #0x1cc
    0x10020a9c8: and      w13, w13, w12, lsl #1
    0x10020a9cc: mov      w15, #0x4ae6
    0x10020a9d0: movk     w15, #0x78b3, lsl #16
    0x10020a9d4: add      w12, w12, w15
    0x10020a9d8: sub      w12, w12, w13
    0x10020a9dc: add      x13, x11, #1
    0x10020a9e0: ldrb     w13, [x24, x13]
    0x10020a9e4: eor      w13, w13, w2
    0x10020a9e8: mov      w14, #0x104
    0x10020a9ec: and      w14, w14, w13, lsl #1
    0x10020a9f0: sub      w13, w13, w14
    0x10020a9f4: mov      w14, #0x8200
    0x10020a9f8: movk     w14, #0xe839, lsl #16
    0x10020a9fc: add      w13, w14, w13, lsl #8
    0x10020aa00: eor      w13, w13, w14
    0x10020aa04: mov      w14, #0x8e00
    0x10020aa08: movk     w14, #0x65ee, lsl #16
    0x10020aa0c: and      w14, w14, w13, lsl #1
    0x10020aa10: mov      w17, #0x47b7
    0x10020aa14: movk     w17, #0x32f7, lsl #16
    0x10020aa18: add      w13, w13, w17
    0x10020aa1c: sub      w13, w13, w14
    0x10020aa20: eor      w13, w13, w17
    0x10020aa24: eor      w12, w12, w15
    0x10020aa28: orr      w12, w13, w12
    0x10020aa2c: mov      w13, #0x2008
    0x10020aa30: movk     w13, #0x7a3a, lsl #16
    0x10020aa34: and      w13, w13, w12, lsl #1
    0x10020aa38: mov      w15, #0x1004
    0x10020aa3c: movk     w15, #0xbd1d, lsl #16
    0x10020aa40: add      w12, w12, w15
    0x10020aa44: sub      w12, w12, w13
    0x10020aa48: add      x13, x11, #2
    0x10020aa4c: ldrb     w13, [x24, x13]
    0x10020aa50: eor      w13, w13, w2
    0x10020aa54: mov      w14, #0x7a
    0x10020aa58: and      w14, w14, w13, lsl #1
    0x10020aa5c: sub      w13, w13, w14
    0x10020aa60: mov      w14, #-0x140000
    0x10020aa64: add      w13, w14, w13, lsl #16
    0x10020aa68: mov      w14, #0x62510000
    0x10020aa6c: add      w13, w13, w14
    0x10020aa70: mov      w14, #0x623d0000
    0x10020aa74: eor      w13, w13, w14
## target 0x10020a9b4
    0x10020a9b4: add      x11, x8, x4
    0x10020a9b8: ldrb     w12, [x24, x11]
    0x10020a9bc: mov      w2, #0x84
    0x10020a9c0: eor      w12, w12, w2
    0x10020a9c4: mov      w13, #0x1cc
    0x10020a9c8: and      w13, w13, w12, lsl #1
    0x10020a9cc: mov      w15, #0x4ae6
    0x10020a9d0: movk     w15, #0x78b3, lsl #16
    0x10020a9d4: add      w12, w12, w15
    0x10020a9d8: sub      w12, w12, w13
    0x10020a9dc: add      x13, x11, #1
    0x10020a9e0: ldrb     w13, [x24, x13]
    0x10020a9e4: eor      w13, w13, w2
    0x10020a9e8: mov      w14, #0x104
    0x10020a9ec: and      w14, w14, w13, lsl #1
    0x10020a9f0: sub      w13, w13, w14
    0x10020a9f4: mov      w14, #0x8200
    0x10020a9f8: movk     w14, #0xe839, lsl #16
    0x10020a9fc: add      w13, w14, w13, lsl #8
    0x10020aa00: eor      w13, w13, w14
    0x10020aa04: mov      w14, #0x8e00
    0x10020aa08: movk     w14, #0x65ee, lsl #16
    0x10020aa0c: and      w14, w14, w13, lsl #1
    0x10020aa10: mov      w17, #0x47b7
    0x10020aa14: movk     w17, #0x32f7, lsl #16
    0x10020aa18: add      w13, w13, w17
    0x10020aa1c: sub      w13, w13, w14
    0x10020aa20: eor      w13, w13, w17
    0x10020aa24: eor      w12, w12, w15
    0x10020aa28: orr      w12, w13, w12
    0x10020aa2c: mov      w13, #0x2008
    0x10020aa30: movk     w13, #0x7a3a, lsl #16
    0x10020aa34: and      w13, w13, w12, lsl #1
    0x10020aa38: mov      w15, #0x1004
    0x10020aa3c: movk     w15, #0xbd1d, lsl #16
    0x10020aa40: add      w12, w12, w15
    0x10020aa44: sub      w12, w12, w13
    0x10020aa48: add      x13, x11, #2
    0x10020aa4c: ldrb     w13, [x24, x13]
    0x10020aa50: eor      w13, w13, w2
    0x10020aa54: mov      w14, #0x7a
    0x10020aa58: and      w14, w14, w13, lsl #1
    0x10020aa5c: sub      w13, w13, w14
    0x10020aa60: mov      w14, #-0x140000
    0x10020aa64: add      w13, w14, w13, lsl #16
    0x10020aa68: mov      w14, #0x62510000
    0x10020aa6c: add      w13, w13, w14
    0x10020aa70: mov      w14, #0x623d0000
    0x10020aa74: eor      w13, w13, w14
    0x10020aa78: mov      w14, #0x638c0000
    0x10020aa7c: and      w14, w14, w13, lsl #1
    0x10020aa80: mov      w17, #0x765d
    0x10020aa84: movk     w17, #0xb1c6, lsl #16
    0x10020aa88: add      w13, w13, w17
    0x10020aa8c: sub      w13, w13, w14
    0x10020aa90: eor      w12, w12, w15
    0x10020aa94: eor      w13, w13, w17
    0x10020aa98: orr      w12, w12, w13
    0x10020aa9c: mov      w13, #0x30ec
    0x10020aaa0: movk     w13, #0x62dc, lsl #16
    0x10020aaa4: and      w13, w13, w12, lsl #1
    0x10020aaa8: mov      w15, #0x1876
    0x10020aaac: movk     w15, #0xf16e, lsl #16
    0x10020aab0: add      w12, w12, w15
    0x10020aab4: sub      w12, w12, w13
    0x10020aab8: add      x13, x11, #3
    0x10020aabc: ldrb     w13, [x24, x13]
    0x10020aac0: eor      w13, w13, w2
    0x10020aac4: ubfiz    w14, w13, #1, #6
    0x10020aac8: sub      w13, w13, w14
    0x10020aacc: mov      w14, #-0x3000000
    0x10020aad0: add      w13, w14, w13, lsl #24
## target 0x10020af2c
    0x10020af2c: mov      x14, x2
    0x10020af30: sub      w20, w7, #0x423
    0x10020af34: eor      w8, w8, w10
    0x10020af38: eor      w11, w28, w10
    0x10020af3c: eor      w13, w2, w12
    0x10020af40: eor      w13, w11, w13
    0x10020af44: add      w8, w13, w8
    0x10020af48: mov      w13, #0x68f6
    0x10020af4c: movk     w13, #0xe9ee, lsl #16
    0x10020af50: add      w13, w7, w13
    0x10020af54: eor      w13, w8, w13
    0x10020af58: mov      w15, #0xddaa
    0x10020af5c: movk     w15, #0xd3dc, lsl #16
    0x10020af60: and      w8, w15, w8, lsl #1
    0x10020af64: add      x15, x16, x4
    0x10020af68: ldrb     w17, [x26, x15]
    0x10020af6c: lsl      w17, w17, #2
    0x10020af70: sub      w17, w17, #0x1e4
    0x10020af74: and      x17, x17, #0x3fc
    0x10020af78: ldr      w17, [x0, x17]
    0x10020af7c: eor      w17, w17, w6
    0x10020af80: add      w8, w13, w8
    0x10020af84: mov      w13, #0x912b
    0x10020af88: movk     w13, #0x1611, lsl #16
    0x10020af8c: add      w8, w8, w13
    0x10020af90: add      w8, w17, w8
    0x10020af94: mov      w13, #0xafff
    0x10020af98: movk     w13, #0x4b0d, lsl #16
    0x10020af9c: eor      w13, w8, w13
    0x10020afa0: mov      w17, #0x5ffe
    0x10020afa4: movk     w17, #0x961b, lsl #16
    0x10020afa8: and      w8, w17, w8, lsl #1
    0x10020afac: ldr      w17, [x1, x15, lsl #2]
    0x10020afb0: add      w13, w13, w17
    0x10020afb4: add      w8, w13, w8
    0x10020afb8: mov      w13, #0x2dda
    0x10020afbc: movk     w13, #0x11c8, lsl #16
    0x10020afc0: add      w13, w13, w8, lsl #1
    0x10020afc4: and      w13, w13, w3
    0x10020afc8: sub      w8, w8, w13
    0x10020afcc: mov      w13, #0xe5c6
    0x10020afd0: movk     w13, #0x8058, lsl #16
    0x10020afd4: add      w8, w8, w13
    0x10020afd8: ldrb     w13, [x27, x15]
    0x10020afdc: eor      w8, w8, w10
    0x10020afe0: sub      w15, w13, #0x52
    0x10020afe4: lsl      w15, w8, w15
    0x10020afe8: mov      w17, #0xa6d0
    0x10020afec: movk     w17, #0x8d05, lsl #16
    0x10020aff0: and      w17, w17, w15, lsl #1
    0x10020aff4: mov      w2, #0xd368
    0x10020aff8: movk     w2, #0xc682, lsl #16
    0x10020affc: add      w15, w15, w2
    0x10020b000: sub      w15, w15, w17
    0x10020b004: sub      w13, w9, w13
    0x10020b008: lsr      w8, w8, w13
    0x10020b00c: mov      w13, #0xe512
    0x10020b010: movk     w13, #0xe58e, lsl #16
    0x10020b014: and      w13, w13, w8, lsl #1
    0x10020b018: mov      w17, #0x7289
    0x10020b01c: movk     w17, #0xf2c7, lsl #16
    0x10020b020: add      w8, w8, w17
    0x10020b024: sub      w8, w8, w13
    0x10020b028: eor      w13, w15, w2
    0x10020b02c: eor      w8, w8, w17
    0x10020b030: orr      w8, w13, w8
    0x10020b034: mov      w13, #0xf3b0
    0x10020b038: movk     w13, #0x5324, lsl #16
    0x10020b03c: and      w13, w13, w8, lsl #1
    0x10020b040: mov      w15, #0x79d8
    0x10020b044: movk     w15, #0x2992, lsl #16
    0x10020b048: add      w8, w8, w15
## target 0x10020b834
    0x10020b834: add      w13, w8, #0x369
    0x10020b838: ldr      x8, [sp, #0x4d8]
    0x10020b83c: str      x8, [sp, #0x858]
    0x10020b840: str      w30, [sp, #0x784]
    0x10020b844: str      w11, [sp, #0x744]
    0x10020b848: ldr      w8, [sp, #0x568]
    0x10020b84c: str      w8, [sp, #0x668]
    0x10020b850: ldr      w8, [sp, #0x560]
    0x10020b854: str      w8, [sp, #0x848]
    0x10020b858: mov      w9, #0xc769
    0x10020b85c: movk     w9, #0x78ab, lsl #16
    0x10020b860: str      w28, [sp, #0xa80]
    0x10020b864: mov      x8, #-0xc768
    0x10020b868: movk     x8, #0x8754, lsl #16
    0x10020b86c: mov      w10, #0x839b
    0x10020b870: movk     w10, #0x53f4, lsl #16
    0x10020b874: add      w10, w13, w10
    0x10020b878: mov      w11, #0x7eae
    0x10020b87c: movk     w11, #0xac0b, lsl #16
    0x10020b880: and      w11, w10, w11
    0x10020b884: ldr      x12, [sp, #0x868]
    0x10020b888: mov      w9, w9
    0x10020b88c: mov      w10, #0x1d39
    0x10020b890: movk     w10, #0x2de9, lsl #16
    0x10020b894: add      w13, w11, w10
    0x10020b898: mov      w14, #0xdfef
    0x10020b89c: movk     w14, #0xd216, lsl #16
    0x10020b8a0: mov      w15, #0x84
    0x10020b8a4: mov      w16, #0x18b
    0x10020b8a8: and      w10, w13, w14
    0x10020b8ac: add      x17, x8, #0x2a0
    0x10020b8b0: eor      x17, x10, x17
    0x10020b8b4: add      x17, x17, x9
    0x10020b8b8: strb     w15, [x12, x17]
    0x10020b8bc: add      x17, x9, x8
    0x10020b8c0: cmp      x17, #0x38
    0x10020b8c4: cset     w17, lo
    0x10020b8c8: mul      w17, w17, w16
    0x10020b8cc: eor      w17, w17, w11
    0x10020b8d0: ldr      x0, [x7, w17, sxtw #3]
    0x10020b8d4: mov      x17, #0x70a7
    0x10020b8d8: braa     x0, x17
    0x10020b8dc: add      x9, x9, #1
    0x10020b8e0: b        #0x10020b8a8
    0x10020b8e4: add      w9, w10, #0x381
    0x10020b8e8: ldr      x20, [sp, #0x5d8]
    0x10020b8ec: add      x8, x20, #0x60
    0x10020b8f0: str      x8, [sp, #0x698]
    0x10020b8f4: ldrb     w8, [x20, #0x60]
    0x10020b8f8: add      w10, w10, #0x364
    0x10020b8fc: eor      w8, w8, w10
    0x10020b900: sxtb     w8, w8
    0x10020b904: mov      w10, #0xe02f
    0x10020b908: movk     w10, #0x1c45, lsl #16
    0x10020b90c: add      w10, w9, w10
    0x10020b910: mov      w11, #0x1fa8
    0x10020b914: movk     w11, #0xe3ba, lsl #16
    0x10020b918: and      w11, w10, w11
    0x10020b91c: mov      w10, #0x68a0
    0x10020b920: movk     w10, #0xdd7b, lsl #16
    0x10020b924: add      w10, w9, w10
    0x10020b928: mov      w12, #0x973f
    0x10020b92c: movk     w12, #0x2284, lsl #16
    0x10020b930: and      w10, w10, w12
    0x10020b934: mov      w12, #0x63
    0x10020b938: eor      w12, w10, w12
    0x10020b93c: add      w12, w12, w11
    0x10020b940: cmp      w8, w12, sxtb
    0x10020b944: cset     w12, lt
    0x10020b948: mov      w13, #0x65
    0x10020b94c: mul      w12, w12, w13
    0x10020b950: eor      w9, w12, w9
## target 0x10020b8dc
    0x10020b8dc: add      x9, x9, #1
    0x10020b8e0: b        #0x10020b8a8
    0x10020b8e4: add      w9, w10, #0x381
    0x10020b8e8: ldr      x20, [sp, #0x5d8]
    0x10020b8ec: add      x8, x20, #0x60
    0x10020b8f0: str      x8, [sp, #0x698]
    0x10020b8f4: ldrb     w8, [x20, #0x60]
    0x10020b8f8: add      w10, w10, #0x364
    0x10020b8fc: eor      w8, w8, w10
    0x10020b900: sxtb     w8, w8
    0x10020b904: mov      w10, #0xe02f
    0x10020b908: movk     w10, #0x1c45, lsl #16
    0x10020b90c: add      w10, w9, w10
    0x10020b910: mov      w11, #0x1fa8
    0x10020b914: movk     w11, #0xe3ba, lsl #16
    0x10020b918: and      w11, w10, w11
    0x10020b91c: mov      w10, #0x68a0
    0x10020b920: movk     w10, #0xdd7b, lsl #16
    0x10020b924: add      w10, w9, w10
    0x10020b928: mov      w12, #0x973f
    0x10020b92c: movk     w12, #0x2284, lsl #16
    0x10020b930: and      w10, w10, w12
    0x10020b934: mov      w12, #0x63
    0x10020b938: eor      w12, w10, w12
    0x10020b93c: add      w12, w12, w11
    0x10020b940: cmp      w8, w12, sxtb
    0x10020b944: cset     w12, lt
    0x10020b948: mov      w13, #0x65
    0x10020b94c: mul      w12, w12, w13
    0x10020b950: eor      w9, w12, w9
    0x10020b954: ldr      x9, [x7, w9, sxtw #3]
    0x10020b958: mov      x17, #0xde9c
    0x10020b95c: braa     x9, x17
    0x10020b960: mov      w9, #0xa85b
    0x10020b964: movk     w9, #0x9ae7, lsl #16
    0x10020b968: add      w9, w10, w9
    0x10020b96c: mov      w11, #0xf8f7
    0x10020b970: movk     w11, #0xe7fb, lsl #16
    0x10020b974: and      w11, w9, w11
    0x10020b978: mov      w9, #0x701
    0x10020b97c: eor      w9, w10, w9
    0x10020b980: mov      w12, #0x39
    0x10020b984: mul      w9, w9, w12
    0x10020b988: mov      w12, #0xb1
    0x10020b98c: eor      w12, w9, w12
    0x10020b990: and      w8, w8, #0xff
    0x10020b994: cmp      w8, w12, uxtb
    0x10020b998: cset     w8, eq
    0x10020b99c: mov      w12, #0xa816
    0x10020b9a0: movk     w12, #0x82e3, lsl #16
    0x10020b9a4: eor      w12, w11, w12
    0x10020b9a8: mul      w8, w8, w12
    0x10020b9ac: eor      w8, w8, w10
    0x10020b9b0: ldr      x8, [x7, w8, uxtw #3]
    0x10020b9b4: mov      x17, #0x72bb
    0x10020b9b8: braa     x8, x17
    0x10020b9bc: mov      w8, #0x2768
    0x10020b9c0: movk     w8, #0xc39e, lsl #16
    0x10020b9c4: add      w8, w11, w8
    0x10020b9c8: mov      w9, #0x33fd
    0x10020b9cc: movk     w9, #0xb97e, lsl #16
    0x10020b9d0: and      w9, w8, w9
    0x10020b9d4: ldr      x8, [sp, #0x9a0]
    0x10020b9d8: ldrb     w10, [x8]
    0x10020b9dc: lsl      w10, w10, #3
    0x10020b9e0: eor      w10, w10, #0xc0
    0x10020b9e4: sub      w10, w10, #0x7c
    0x10020b9e8: ldr      x24, [sp, #0x868]
    0x10020b9ec: strb     w10, [x24, #0x38]
    0x10020b9f0: ldr      w10, [x8]
    0x10020b9f4: eor      w10, w9, w10, lsr #5
    0x10020b9f8: mov      w11, #0xab
## target 0x10020b960
    0x10020b960: mov      w9, #0xa85b
    0x10020b964: movk     w9, #0x9ae7, lsl #16
    0x10020b968: add      w9, w10, w9
    0x10020b96c: mov      w11, #0xf8f7
    0x10020b970: movk     w11, #0xe7fb, lsl #16
    0x10020b974: and      w11, w9, w11
    0x10020b978: mov      w9, #0x701
    0x10020b97c: eor      w9, w10, w9
    0x10020b980: mov      w12, #0x39
    0x10020b984: mul      w9, w9, w12
    0x10020b988: mov      w12, #0xb1
    0x10020b98c: eor      w12, w9, w12
    0x10020b990: and      w8, w8, #0xff
    0x10020b994: cmp      w8, w12, uxtb
    0x10020b998: cset     w8, eq
    0x10020b99c: mov      w12, #0xa816
    0x10020b9a0: movk     w12, #0x82e3, lsl #16
    0x10020b9a4: eor      w12, w11, w12
    0x10020b9a8: mul      w8, w8, w12
    0x10020b9ac: eor      w8, w8, w10
    0x10020b9b0: ldr      x8, [x7, w8, uxtw #3]
    0x10020b9b4: mov      x17, #0x72bb
    0x10020b9b8: braa     x8, x17
    0x10020b9bc: mov      w8, #0x2768
    0x10020b9c0: movk     w8, #0xc39e, lsl #16
    0x10020b9c4: add      w8, w11, w8
    0x10020b9c8: mov      w9, #0x33fd
    0x10020b9cc: movk     w9, #0xb97e, lsl #16
    0x10020b9d0: and      w9, w8, w9
    0x10020b9d4: ldr      x8, [sp, #0x9a0]
    0x10020b9d8: ldrb     w10, [x8]
    0x10020b9dc: lsl      w10, w10, #3
    0x10020b9e0: eor      w10, w10, #0xc0
    0x10020b9e4: sub      w10, w10, #0x7c
    0x10020b9e8: ldr      x24, [sp, #0x868]
    0x10020b9ec: strb     w10, [x24, #0x38]
    0x10020b9f0: ldr      w10, [x8]
    0x10020b9f4: eor      w10, w9, w10, lsr #5
    0x10020b9f8: mov      w11, #0xab
    0x10020b9fc: eor      w10, w10, w11
    0x10020ba00: strb     w10, [x24, #0x39]
    0x10020ba04: ldr      w10, [x8]
    0x10020ba08: lsr      w10, w10, #0xd
    0x10020ba0c: eor      w10, w10, #0xffffffe3
    0x10020ba10: strb     w10, [x24, #0x3a]
    0x10020ba14: ldr      w10, [x8]
    0x10020ba18: mov      w11, #0xa8
    0x10020ba1c: eor      w10, w11, w10, lsr #21
    0x10020ba20: strb     w10, [x24, #0x3b]
    0x10020ba24: ldr      w10, [x20, #0x40]
    0x10020ba28: ldr      w8, [x8]
    0x10020ba2c: mov      w11, #0xcb16
    0x10020ba30: movk     w11, #0x9dc, lsl #16
    0x10020ba34: eor      w10, w10, w11
    0x10020ba38: eor      w8, w8, #0x80000000
    0x10020ba3c: extr     w8, w10, w8, #0x1d
    0x10020ba40: mov      w10, #0x42
    0x10020ba44: and      w10, w10, w8, lsl #1
    0x10020ba48: sub      w8, w8, w10
    0x10020ba4c: sub      w8, w8, #0x5f
    0x10020ba50: mov      w10, #0x25
    0x10020ba54: eor      w8, w8, w10
    0x10020ba58: strb     w8, [x24, #0x3c]
    0x10020ba5c: ldr      w8, [x20, #0x40]
    0x10020ba60: mov      w10, #0xdc
    0x10020ba64: eor      w8, w10, w8, lsr #5
    0x10020ba68: strb     w8, [x24, #0x3d]
    0x10020ba6c: ldr      w8, [x20, #0x40]
    0x10020ba70: mov      w10, #0x62
    0x10020ba74: eor      w8, w10, w8, lsr #13
    0x10020ba78: strb     w8, [x24, #0x3e]
    0x10020ba7c: ldr      w8, [x20, #0x40]
## target 0x10020b9bc
    0x10020b9bc: mov      w8, #0x2768
    0x10020b9c0: movk     w8, #0xc39e, lsl #16
    0x10020b9c4: add      w8, w11, w8
    0x10020b9c8: mov      w9, #0x33fd
    0x10020b9cc: movk     w9, #0xb97e, lsl #16
    0x10020b9d0: and      w9, w8, w9
    0x10020b9d4: ldr      x8, [sp, #0x9a0]
    0x10020b9d8: ldrb     w10, [x8]
    0x10020b9dc: lsl      w10, w10, #3
    0x10020b9e0: eor      w10, w10, #0xc0
    0x10020b9e4: sub      w10, w10, #0x7c
    0x10020b9e8: ldr      x24, [sp, #0x868]
    0x10020b9ec: strb     w10, [x24, #0x38]
    0x10020b9f0: ldr      w10, [x8]
    0x10020b9f4: eor      w10, w9, w10, lsr #5
    0x10020b9f8: mov      w11, #0xab
    0x10020b9fc: eor      w10, w10, w11
    0x10020ba00: strb     w10, [x24, #0x39]
    0x10020ba04: ldr      w10, [x8]
    0x10020ba08: lsr      w10, w10, #0xd
    0x10020ba0c: eor      w10, w10, #0xffffffe3
    0x10020ba10: strb     w10, [x24, #0x3a]
    0x10020ba14: ldr      w10, [x8]
    0x10020ba18: mov      w11, #0xa8
    0x10020ba1c: eor      w10, w11, w10, lsr #21
    0x10020ba20: strb     w10, [x24, #0x3b]
    0x10020ba24: ldr      w10, [x20, #0x40]
    0x10020ba28: ldr      w8, [x8]
    0x10020ba2c: mov      w11, #0xcb16
    0x10020ba30: movk     w11, #0x9dc, lsl #16
    0x10020ba34: eor      w10, w10, w11
    0x10020ba38: eor      w8, w8, #0x80000000
    0x10020ba3c: extr     w8, w10, w8, #0x1d
    0x10020ba40: mov      w10, #0x42
    0x10020ba44: and      w10, w10, w8, lsl #1
    0x10020ba48: sub      w8, w8, w10
    0x10020ba4c: sub      w8, w8, #0x5f
    0x10020ba50: mov      w10, #0x25
    0x10020ba54: eor      w8, w8, w10
    0x10020ba58: strb     w8, [x24, #0x3c]
    0x10020ba5c: ldr      w8, [x20, #0x40]
    0x10020ba60: mov      w10, #0xdc
    0x10020ba64: eor      w8, w10, w8, lsr #5
    0x10020ba68: strb     w8, [x24, #0x3d]
    0x10020ba6c: ldr      w8, [x20, #0x40]
    0x10020ba70: mov      w10, #0x62
    0x10020ba74: eor      w8, w10, w8, lsr #13
    0x10020ba78: strb     w8, [x24, #0x3e]
    0x10020ba7c: ldr      w8, [x20, #0x40]
    0x10020ba80: mov      w10, #0xca
    0x10020ba84: eor      w8, w10, w8, lsr #21
    0x10020ba88: b        #0x10020bea8
    0x10020ba8c: mov      w9, #0x719
    0x10020ba90: eor      w9, w11, w9
    0x10020ba94: mov      w10, #0x39
    0x10020ba98: mul      w9, w9, w10
    0x10020ba9c: mov      w10, #0x2b74
    0x10020baa0: movk     w10, #0xf253, lsl #16
    0x10020baa4: add      w10, w9, w10
    0x10020baa8: mov      w12, #0xd4ff
    0x10020baac: movk     w12, #0xdac, lsl #16
    0x10020bab0: and      w10, w10, w12
    0x10020bab4: cmp      w8, #0x7b
    0x10020bab8: cset     w8, ne
    0x10020babc: sub      w12, w10, #0x425
    0x10020bac0: mul      w8, w12, w8
    0x10020bac4: eor      w8, w8, w11
    0x10020bac8: ldr      x8, [x7, w8, sxtw #3]
    0x10020bacc: mov      x17, #0x72bb
    0x10020bad0: braa     x8, x17
    0x10020bad4: ldr      x24, [sp, #0x868]
    0x10020bad8: b        #0x10020beac
## target 0x10020ba8c
    0x10020ba8c: mov      w9, #0x719
    0x10020ba90: eor      w9, w11, w9
    0x10020ba94: mov      w10, #0x39
    0x10020ba98: mul      w9, w9, w10
    0x10020ba9c: mov      w10, #0x2b74
    0x10020baa0: movk     w10, #0xf253, lsl #16
    0x10020baa4: add      w10, w9, w10
    0x10020baa8: mov      w12, #0xd4ff
    0x10020baac: movk     w12, #0xdac, lsl #16
    0x10020bab0: and      w10, w10, w12
    0x10020bab4: cmp      w8, #0x7b
    0x10020bab8: cset     w8, ne
    0x10020babc: sub      w12, w10, #0x425
    0x10020bac0: mul      w8, w12, w8
    0x10020bac4: eor      w8, w8, w11
    0x10020bac8: ldr      x8, [x7, w8, sxtw #3]
    0x10020bacc: mov      x17, #0x72bb
    0x10020bad0: braa     x8, x17
    0x10020bad4: ldr      x24, [sp, #0x868]
    0x10020bad8: b        #0x10020beac
    0x10020badc: add      w9, w8, #0x385
    0x10020bae0: sub      w8, w9, #0x4af
    0x10020bae4: ldr      x10, [sp, #0x4d8]
    0x10020bae8: str      x10, [sp, #0x858]
    0x10020baec: str      w30, [sp, #0x784]
    0x10020baf0: str      w11, [sp, #0x744]
    0x10020baf4: ldr      w10, [sp, #0x568]
    0x10020baf8: str      w10, [sp, #0x668]
    0x10020bafc: ldr      w10, [sp, #0x560]
    0x10020bb00: str      w10, [sp, #0x848]
    0x10020bb04: str      w28, [sp, #0xa80]
    0x10020bb08: ldr      x10, [sp, #0x698]
    0x10020bb0c: ldrb     w10, [x10]
    0x10020bb10: sub      w9, w9, #0x488
    0x10020bb14: eor      w9, w10, w9
    0x10020bb18: add      w10, w8, #0x21e
    0x10020bb1c: mov      w11, #0x26
    0x10020bb20: orr      w11, w10, w11
    0x10020bb24: sub      w10, w9, w8
    0x10020bb28: eor      w12, w9, w8
    0x10020bb2c: bic      w10, w10, w12
    0x10020bb30: orr      w12, w8, w9
    0x10020bb34: sub      w12, w12, w8
    0x10020bb38: orr      w10, w12, w10
    0x10020bb3c: ubfx     w10, w10, #7, #1
    0x10020bb40: add      w12, w8, #0x64b
    0x10020bb44: mov      w13, #0x286
    0x10020bb48: eor      w13, w11, w13
    0x10020bb4c: mul      w10, w10, w13
    0x10020bb50: eor      w10, w10, w12
    0x10020bb54: ldr      x10, [x7, w10, sxtw #3]
    0x10020bb58: adrp     x27, #0x100400000
    0x10020bb5c: mov      x17, #0x5b7e
    0x10020bb60: braa     x10, x17
    0x10020bb64: add      w11, w8, #0x244
    0x10020bb68: mov      w8, #0x275
    0x10020bb6c: eor      w8, w11, w8
    0x10020bb70: mov      w10, #0x9d
    0x10020bb74: mul      w10, w8, w10
    0x10020bb78: add      w8, w11, #0x153
    0x10020bb7c: add      w12, w11, #0x170
    0x10020bb80: eor      w12, w10, w12
    0x10020bb84: and      w9, w9, #0xff
    0x10020bb88: cmp      w9, w12, uxtb
    0x10020bb8c: cset     w9, eq
    0x10020bb90: mov      w12, #0x5e7
    0x10020bb94: mul      w9, w9, w12
    0x10020bb98: eor      w9, w9, w11
    0x10020bb9c: ldr      x9, [x7, w9, sxtw #3]
    0x10020bba0: mov      x17, #0x527
    0x10020bba4: braa     x9, x17
    0x10020bba8: mov      w13, #0x1461
## target 0x10020bad4
    0x10020bad4: ldr      x24, [sp, #0x868]
    0x10020bad8: b        #0x10020beac
    0x10020badc: add      w9, w8, #0x385
    0x10020bae0: sub      w8, w9, #0x4af
    0x10020bae4: ldr      x10, [sp, #0x4d8]
    0x10020bae8: str      x10, [sp, #0x858]
    0x10020baec: str      w30, [sp, #0x784]
    0x10020baf0: str      w11, [sp, #0x744]
    0x10020baf4: ldr      w10, [sp, #0x568]
    0x10020baf8: str      w10, [sp, #0x668]
    0x10020bafc: ldr      w10, [sp, #0x560]
    0x10020bb00: str      w10, [sp, #0x848]
    0x10020bb04: str      w28, [sp, #0xa80]
    0x10020bb08: ldr      x10, [sp, #0x698]
    0x10020bb0c: ldrb     w10, [x10]
    0x10020bb10: sub      w9, w9, #0x488
    0x10020bb14: eor      w9, w10, w9
    0x10020bb18: add      w10, w8, #0x21e
    0x10020bb1c: mov      w11, #0x26
    0x10020bb20: orr      w11, w10, w11
    0x10020bb24: sub      w10, w9, w8
    0x10020bb28: eor      w12, w9, w8
    0x10020bb2c: bic      w10, w10, w12
    0x10020bb30: orr      w12, w8, w9
    0x10020bb34: sub      w12, w12, w8
    0x10020bb38: orr      w10, w12, w10
    0x10020bb3c: ubfx     w10, w10, #7, #1
    0x10020bb40: add      w12, w8, #0x64b
    0x10020bb44: mov      w13, #0x286
    0x10020bb48: eor      w13, w11, w13
    0x10020bb4c: mul      w10, w10, w13
    0x10020bb50: eor      w10, w10, w12
    0x10020bb54: ldr      x10, [x7, w10, sxtw #3]
    0x10020bb58: adrp     x27, #0x100400000
    0x10020bb5c: mov      x17, #0x5b7e
    0x10020bb60: braa     x10, x17
    0x10020bb64: add      w11, w8, #0x244
    0x10020bb68: mov      w8, #0x275
    0x10020bb6c: eor      w8, w11, w8
    0x10020bb70: mov      w10, #0x9d
    0x10020bb74: mul      w10, w8, w10
    0x10020bb78: add      w8, w11, #0x153
    0x10020bb7c: add      w12, w11, #0x170
    0x10020bb80: eor      w12, w10, w12
    0x10020bb84: and      w9, w9, #0xff
    0x10020bb88: cmp      w9, w12, uxtb
    0x10020bb8c: cset     w9, eq
    0x10020bb90: mov      w12, #0x5e7
    0x10020bb94: mul      w9, w9, w12
    0x10020bb98: eor      w9, w9, w11
    0x10020bb9c: ldr      x9, [x7, w9, sxtw #3]
    0x10020bba0: mov      x17, #0x527
    0x10020bba4: braa     x9, x17
    0x10020bba8: mov      w13, #0x1461
    0x10020bbac: movk     w13, #0x5303, lsl #16
    0x10020bbb0: add      w8, w10, #0x1f2
    0x10020bbb4: eor      w14, w8, w13
    0x10020bbb8: ldr      x9, [sp, #0x5d8]
    0x10020bbbc: ldr      w11, [x9, #0x5c]
    0x10020bbc0: mov      w12, #0xf4e
    0x10020bbc4: movk     w12, #0xd661, lsl #16
    0x10020bbc8: add      w12, w14, w12
    0x10020bbcc: cmp      w11, w12
    0x10020bbd0: cset     w11, ne
    0x10020bbd4: mov      w12, #0x2b
    0x10020bbd8: mul      w11, w11, w12
    0x10020bbdc: eor      w10, w11, w10
    0x10020bbe0: adrp     x11, #0x1003e3000
    0x10020bbe4: add      x11, x11, #0xfb0  ; ptr 0x1003e3fb0
    0x10020bbe8: ldr      x10, [x11, w10, sxtw #3]
    0x10020bbec: mov      x17, #0xae6f
    0x10020bbf0: braa     x10, x17
## target 0x10020bba8
    0x10020bba8: mov      w13, #0x1461
    0x10020bbac: movk     w13, #0x5303, lsl #16
    0x10020bbb0: add      w8, w10, #0x1f2
    0x10020bbb4: eor      w14, w8, w13
    0x10020bbb8: ldr      x9, [sp, #0x5d8]
    0x10020bbbc: ldr      w11, [x9, #0x5c]
    0x10020bbc0: mov      w12, #0xf4e
    0x10020bbc4: movk     w12, #0xd661, lsl #16
    0x10020bbc8: add      w12, w14, w12
    0x10020bbcc: cmp      w11, w12
    0x10020bbd0: cset     w11, ne
    0x10020bbd4: mov      w12, #0x2b
    0x10020bbd8: mul      w11, w11, w12
    0x10020bbdc: eor      w10, w11, w10
    0x10020bbe0: adrp     x11, #0x1003e3000
    0x10020bbe4: add      x11, x11, #0xfb0  ; ptr 0x1003e3fb0
    0x10020bbe8: ldr      x10, [x11, w10, sxtw #3]
    0x10020bbec: mov      x17, #0xae6f
    0x10020bbf0: braa     x10, x17
    0x10020bbf4: mov      x10, #0xc896
    0x10020bbf8: movk     x10, #0xf77e, lsl #16
    0x10020bbfc: movk     x10, #0xe5b, lsl #32
    0x10020bc00: movk     x10, #0xc139, lsl #48
    0x10020bc04: mov      w11, #0xaa7a
    0x10020bc08: movk     w11, #0xe44c, lsl #16
    0x10020bc0c: mov      w12, #0x94cd
    0x10020bc10: movk     w12, #0x44cd, lsl #16
    0x10020bc14: sub      w8, w14, w13
    0x10020bc18: sub      w13, w8, #0xd1
    0x10020bc1c: ldr      x14, [sp, #0x678]
    0x10020bc20: mov      x15, #0xa154
    0x10020bc24: movk     x15, #0xc3b3, lsl #16
    0x10020bc28: movk     x15, #0xf1a3, lsl #32
    0x10020bc2c: movk     x15, #0x3ec6, lsl #48
    0x10020bc30: mov      x16, #0x100000000
    0x10020bc34: mov      w0, #0x6b33
    0x10020bc38: movk     w0, #0xbb32, lsl #16
    0x10020bc3c: add      x1, x9, #0x48
    0x10020bc40: mov      w2, #-0x51
    0x10020bc44: mov      w3, #0x25
    0x10020bc48: mov      w4, #0xa6
    0x10020bc4c: mov      w5, #0xb
    0x10020bc50: mov      w6, #0x15b1
    0x10020bc54: movk     w6, #0x9f7f, lsl #16
    0x10020bc58: mov      w7, #0x8384
    0x10020bc5c: movk     w7, #0xbae8, lsl #16
    0x10020bc60: mov      w19, #0x749
    0x10020bc64: mov      w20, #0x94cd
    0x10020bc68: movk     w20, #0x44cd, lsl #16
    0x10020bc6c: adrp     x30, #0x1003a4000
    0x10020bc70: add      x30, x30, #0x1b0  ; ptr 0x1003a41b0
    0x10020bc74: adrp     x28, #0x1003a4000
    0x10020bc78: add      x28, x28, #0xc0  ; ptr 0x1003a40c0
    0x10020bc7c: add      w8, w13, #0x153
    0x10020bc80: eor      x17, x8, x15
    0x10020bc84: add      x21, x17, w20, uxtw
    0x10020bc88: cmp      w20, w12
    0x10020bc8c: csel     x22, x16, xzr, lo
    0x10020bc90: add      w17, w20, w0
    0x10020bc94: and      w17, w17, #0xfffffffc
    0x10020bc98: ldr      w17, [x1, w17, uxtw]
    0x10020bc9c: add      x22, x22, x10
    0x10020bca0: add      x21, x21, x22
    0x10020bca4: and      x22, x21, #0xf
    0x10020bca8: add      x23, x30, x22
    0x10020bcac: ldrb     w23, [x23]
    0x10020bcb0: add      x24, x28, x22
    0x10020bcb4: ldrb     w24, [x24]
    0x10020bcb8: mul      w25, w22, w2
    0x10020bcbc: adrp     x27, #0x10037c000
    0x10020bcc0: add      x27, x27, #0x2a0  ; ptr 0x10037c2a0
    0x10020bcc4: add      x22, x22, x27
## target 0x10020bdf0
    0x10020bdf0: ldr      w8, [x20, #0x40]
    0x10020bdf4: mov      w9, #0xca
    0x10020bdf8: eor      w8, w9, w8, lsr #21
    0x10020bdfc: ldr      x24, [sp, #0x868]
    0x10020be00: strb     w8, [x24, #0x38]
    0x10020be04: ldr      w8, [x20, #0x40]
    0x10020be08: sub      w9, w10, #0x430
    0x10020be0c: lsr      w8, w8, w9
    0x10020be10: mov      w11, #0x62
    0x10020be14: eor      w8, w8, w11
    0x10020be18: strb     w8, [x24, #0x39]
    0x10020be1c: ldr      w8, [x20, #0x40]
    0x10020be20: mov      w9, #0xdc
    0x10020be24: eor      w8, w9, w8, lsr #5
    0x10020be28: strb     w8, [x24, #0x3a]
    0x10020be2c: ldr      w8, [x20, #0x40]
    0x10020be30: ldr      x12, [sp, #0x9a0]
    0x10020be34: ldr      w9, [x12]
    0x10020be38: mov      w13, #0xcb16
    0x10020be3c: movk     w13, #0x9dc, lsl #16
    0x10020be40: eor      w8, w8, w13
    0x10020be44: eor      w9, w9, #0x80000000
    0x10020be48: extr     w8, w8, w9, #0x1d
    0x10020be4c: sub      w9, w10, #0x74
    0x10020be50: mov      w10, #0x1a
    0x10020be54: and      w10, w10, w8, lsl #1
    0x10020be58: sub      w8, w8, w10
    0x10020be5c: add      w8, w8, #0xd
    0x10020be60: mov      w10, #0x89
    0x10020be64: eor      w8, w8, w10
    0x10020be68: strb     w8, [x24, #0x3b]
    0x10020be6c: ldr      w8, [x12]
    0x10020be70: mov      w10, #0xa8
    0x10020be74: eor      w8, w10, w8, lsr #21
    0x10020be78: strb     w8, [x24, #0x3c]
    0x10020be7c: ldr      w8, [x12]
    0x10020be80: lsr      w8, w8, #0xd
    0x10020be84: eor      w8, w8, #0xffffffe3
    0x10020be88: strb     w8, [x24, #0x3d]
    0x10020be8c: ldr      w8, [x12]
    0x10020be90: eor      w8, w11, w8, lsr #5
    0x10020be94: strb     w8, [x24, #0x3e]
    0x10020be98: ldrb     w8, [x12]
    0x10020be9c: lsl      w8, w8, #3
    0x10020bea0: eor      w8, w8, #0xc0
    0x10020bea4: sub      w8, w8, #0x7c
    0x10020bea8: strb     w8, [x24, #0x3f]
    0x10020beac: mov      w13, #0x9f98
    0x10020beb0: movk     w13, #0xc03b, lsl #16
    0x10020beb4: sub      w9, w9, #0x3b0
    0x10020beb8: b        #0x1002862ec
    0x10020bebc: mov      w8, #0xd965
    0x10020bec0: movk     w8, #0x8f0e, lsl #16
    0x10020bec4: add      w8, w11, w8
    0x10020bec8: mov      w10, #0x27ed
    0x10020becc: movk     w10, #0x70f1, lsl #16
    0x10020bed0: and      w8, w8, w10
    0x10020bed4: sub      w10, w11, #0x75
    0x10020bed8: mov      w12, #0x68
    0x10020bedc: orr      w10, w10, w12
    0x10020bee0: eor      w12, w10, w8
    0x10020bee4: mov      w13, #0x92
    0x10020bee8: eor      w12, w12, w13
    0x10020beec: and      w9, w9, #0xff
    0x10020bef0: cmp      w9, w12, uxtb
    0x10020bef4: cset     w9, eq
    0x10020bef8: mov      w12, #0x646
    0x10020befc: mul      w9, w9, w12
    0x10020bf00: eor      w9, w9, w11
    0x10020bf04: ldr      x9, [x7, w9, sxtw #3]
    0x10020bf08: mov      x17, #0x527
    0x10020bf0c: braa     x9, x17
## target 0x100231bbc
    0x100231bbc: mov      x8, #0
    0x100231bc0: mov      w9, #0x308
    0x100231bc4: eor      w9, w10, w9
    0x100231bc8: mov      w10, #0x17e
    0x100231bcc: mul      w9, w9, w10
    0x100231bd0: ldr      x10, [sp, #0x5c0]
    0x100231bd4: add      x11, x10, x22
    0x100231bd8: ldr      x20, [sp, #0x6f0]
    0x100231bdc: ldr      w10, [sp, #0x9f4]
    0x100231be0: mov      w12, #0x9ea7
    0x100231be4: movk     w12, #0xa231, lsl #16
    0x100231be8: eor      w12, w9, w12
    0x100231bec: ldr      w13, [sp, #0x4e8]
    0x100231bf0: add      w10, w13, w10
    0x100231bf4: mov      w13, #0x49cf
    0x100231bf8: movk     w13, #0x30e7, lsl #16
    0x100231bfc: add      w10, w10, w13
    0x100231c00: add      w13, w10, w12
    0x100231c04: mov      w12, #0xc0
    0x100231c08: sub      w10, w9, #0x23c
    0x100231c0c: mov      w14, #0x1f6
    0x100231c10: add      x15, x11, x8
    0x100231c14: ldrb     w15, [x15]
    0x100231c18: ldrb     w16, [x20, w13, uxtw]
    0x100231c1c: eor      w15, w16, w15
    0x100231c20: eor      w12, w12, w10
    0x100231c24: orr      w12, w15, w12
    0x100231c28: lsr      w15, w12, #6
    0x100231c2c: add      w12, w12, w15, lsl #7
    0x100231c30: sub      w12, w12, #0x40
    0x100231c34: cmp      x8, #0xf
    0x100231c38: cset     w15, ne
    0x100231c3c: mul      w15, w15, w14
    0x100231c40: eor      w15, w15, w9
    0x100231c44: ldr      x15, [x7, w15, sxtw #3]
    0x100231c48: mov      x17, #0x5df3
    0x100231c4c: braa     x15, x17
    0x100231c50: add      w13, w13, #1
    0x100231c54: add      x8, x8, #1
    0x100231c58: b        #0x100231c10
    0x100231c5c: mov      x26, #0
    0x100231c60: mov      w8, #0xc8
    0x100231c64: eor      w8, w10, w8
    0x100231c68: mov      w9, #0x34
    0x100231c6c: mul      w9, w8, w9
    0x100231c70: sub      w8, w12, w10
    0x100231c74: sub      w11, w10, w12
    0x100231c78: orr      w8, w8, w11
    0x100231c7c: ubfx     w8, w8, #7, #1
    0x100231c80: eor      w8, w8, #1
    0x100231c84: mov      w11, #0x26
    0x100231c88: mul      w8, w8, w11
    0x100231c8c: mov      w11, #0x45f
    0x100231c90: eor      w10, w10, w11
    0x100231c94: eor      w8, w10, w8
    0x100231c98: ldr      x10, [x7, w8, sxtw #3]
    0x100231c9c: mov      w8, #-0xa797
    0x100231ca0: mov      x17, #0xbcfb
    0x100231ca4: braa     x10, x17
    0x100231ca8: mov      w8, #0x125
    0x100231cac: eor      w13, w9, w8
    0x100231cb0: mov      x9, #0xbdd7
    0x100231cb4: movk     x9, #0xce5f, lsl #16
    0x100231cb8: movk     x9, #0x492d, lsl #32
    0x100231cbc: movk     x9, #0xb65f, lsl #48
    0x100231cc0: mov      x10, #0xac30
    0x100231cc4: movk     x10, #0x7b6a, lsl #16
    0x100231cc8: movk     x10, #0x7b2f, lsl #32
    0x100231ccc: movk     x10, #0x6d69, lsl #48
    0x100231cd0: mov      w1, #0xd57e
    0x100231cd4: movk     w1, #0x234e, lsl #16
    0x100231cd8: add      w11, w13, #0x6c
## target 0x1002322a0
    0x1002322a0: str      x22, [sp, #0x578]
    0x1002322a4: mov      x10, x28
    0x1002322a8: sub      w28, w9, #0x284
    0x1002322ac: adrp     x8, #0x100400000
    0x1002322b0: ldr      w8, [x8, #0xae8]
    0x1002322b4: ldr      w9, [x10, #0xae0]
    0x1002322b8: mov      x10, #0x365d
    0x1002322bc: movk     x10, #0x5bfd, lsl #16
    0x1002322c0: movk     x10, #0x8d9c, lsl #32
    0x1002322c4: movk     x10, #0xc9a, lsl #48
    0x1002322c8: eor      w8, w8, w10
    0x1002322cc: eor      w8, w8, w9
    0x1002322d0: mov      w9, #0x893d
    0x1002322d4: movk     w9, #0xda48, lsl #16
    0x1002322d8: mul      w8, w8, w9
    0x1002322dc: adrp     x9, #0x1003a3000
    0x1002322e0: add      x9, x9, #0x880  ; ptr 0x1003a3880
    0x1002322e4: add      x9, x9, w8, uxtb
    0x1002322e8: ldrb     w9, [x9]
    0x1002322ec: mov      w10, #0xd9
    0x1002322f0: eor      w9, w9, w10
    0x1002322f4: adrp     x10, #0x1003a3000
    0x1002322f8: add      x10, x10, #0x980  ; ptr 0x1003a3980
    0x1002322fc: ldrb     w9, [x10, w9, uxtw]
    0x100232300: add      w21, w28, #0xd4
    0x100232304: eor      w8, w8, w9
    0x100232308: and      w8, w8, #0xff
    0x10023230c: add      w8, w8, #0x6fa
    0x100232310: ldr      x8, [x7, w8, uxtw #3]
    0x100232314: add      x1, sp, #0xa5c
    0x100232318: mov      w0, #0
    0x10023231c: mov      x17, #0xd16
    0x100232320: blraa    x8, x17
    0x100232324: adrp     x7, #0x1003e3000
    0x100232328: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x10023232c: mov      w8, #0x7f7e
    0x100232330: movk     w8, #0x327f, lsl #16
    0x100232334: eor      w9, w0, w8
    0x100232338: sub      w10, w28, #0x144
    0x10023233c: lsl      w10, w0, w10
    0x100232340: mov      w11, #0xfefc
    0x100232344: movk     w11, #0x64fe, lsl #16
    0x100232348: and      w10, w10, w11
    0x10023234c: add      w9, w10, w9
    0x100232350: cmp      w9, w8
    0x100232354: cset     w8, eq
    0x100232358: mov      w9, #0x2c5
    0x10023235c: mul      w8, w8, w9
    0x100232360: eor      w8, w8, w28
    0x100232364: ldr      x8, [x7, w8, sxtw #3]
    0x100232368: mov      x17, #0xbf70
    0x10023236c: braa     x8, x17
    0x100232370: mov      w8, #0xd99a
    0x100232374: movk     w8, #0x36ec, lsl #16
    0x100232378: add      w22, w28, w8
    0x10023237c: mov      w8, #0x2739
    0x100232380: movk     w8, #0xc913, lsl #16
    0x100232384: adrp     x9, #0x100400000
    0x100232388: ldr      w9, [x9, #0xae8]
    0x10023238c: adrp     x10, #0x100400000
    0x100232390: ldr      w10, [x10, #0xae0]
    0x100232394: mov      x11, #0x365d
    0x100232398: movk     x11, #0x5bfd, lsl #16
    0x10023239c: movk     x11, #0x8d9c, lsl #32
    0x1002323a0: movk     x11, #0xc9a, lsl #48
    0x1002323a4: eor      w9, w9, w11
    0x1002323a8: eor      w9, w9, w10
    0x1002323ac: mov      w10, #0x893d
    0x1002323b0: movk     w10, #0xda48, lsl #16
    0x1002323b4: mul      w9, w9, w10
    0x1002323b8: adrp     x10, #0x1003a3000
    0x1002323bc: add      x10, x10, #0x480  ; ptr 0x1003a3480
## target 0x1002327a4
    0x1002327a4: mov      w10, #0x3a
    0x1002327a8: ldrb     w8, [x19, #0xc]
    0x1002327ac: adrp     x5, #0x1003a2000
    0x1002327b0: add      x5, x5, #0x3d0  ; ptr 0x1003a23d0
    0x1002327b4: eor      x8, x8, x10
    0x1002327b8: mov      w13, #0x3a
    0x1002327bc: add      x8, x5, x8
    0x1002327c0: ldrb     w8, [x8]
    0x1002327c4: mvn      w9, w8
    0x1002327c8: mov      w10, #0x5c
    0x1002327cc: eor      w8, w8, w10
    0x1002327d0: lsl      w8, w8, #0x18
    0x1002327d4: extr     w8, w9, w8, #0x19
    0x1002327d8: mov      w9, #0xf4
    0x1002327dc: and      w9, w9, w8, lsl #1
    0x1002327e0: sub      w8, w8, w9
    0x1002327e4: add      w8, w8, #0x7a
    0x1002327e8: adrp     x23, #0x10037b000
    0x1002327ec: add      x23, x23, #0x770  ; ptr 0x10037b770
    0x1002327f0: ldrb     w9, [x19, #5]
    0x1002327f4: mov      w10, #0x61
    0x1002327f8: eor      x9, x9, x10
    0x1002327fc: mov      w10, #0x76
    0x100232800: eor      w8, w8, w10
    0x100232804: mov      w10, #0xa0
    0x100232808: and      w10, w10, w8, lsl #1
    0x10023280c: sub      w8, w8, w10
    0x100232810: mov      w10, #0x5d000000
    0x100232814: add      w8, w10, w8, lsl #24
    0x100232818: mov      w27, #-0xd000000
    0x10023281c: add      w8, w8, w27
    0x100232820: mov      w11, #0x50000000
    0x100232824: eor      w8, w8, w11
    0x100232828: lsl      w11, w8, #1
    0x10023282c: and      w11, w11, #0x87ffffff
    0x100232830: sub      w8, w8, w11
    0x100232834: mov      w12, #0x6398
    0x100232838: movk     w12, #0xc33b, lsl #16
    0x10023283c: add      w14, w8, w12
    0x100232840: add      x8, x23, x9
    0x100232844: ldrb     w9, [x8]
    0x100232848: ldrb     w11, [x19, #0xa]
    0x10023284c: mov      w8, #0x55
    0x100232850: eor      w9, w9, w8
    0x100232854: and      w13, w13, w9, lsl #1
    0x100232858: mov      w3, #0x3a
    0x10023285c: sub      w9, w9, w13
    0x100232860: mov      w13, #0x2a280000
    0x100232864: add      w9, w13, w9, lsl #16
    0x100232868: sub      w9, w9, #0xb0, lsl #12
    0x10023286c: mov      w13, #0x2a1d0000
    0x100232870: eor      w9, w9, w13
    0x100232874: mov      w13, #-0x4b060001
    0x100232878: orn      w15, w13, w9, lsl #1
    0x10023287c: mov      w13, #0x63cf
    0x100232880: movk     w13, #0xe583, lsl #16
    0x100232884: add      w9, w9, w13
    0x100232888: add      w9, w9, w15
    0x10023288c: mov      w15, #0x4e
    0x100232890: eor      x11, x11, x15
    0x100232894: mov      w2, #0x4e
    0x100232898: add      x11, x5, x11
    0x10023289c: ldrb     w11, [x11]
    0x1002328a0: mvn      w15, w11
    0x1002328a4: mov      w0, #0x5c
    0x1002328a8: eor      w11, w11, w0
    0x1002328ac: lsl      w11, w11, #0x18
    0x1002328b0: extr     w11, w15, w11, #0x19
    0x1002328b4: orr      w15, w9, #1
    0x1002328b8: mov      w9, #0xbf
    0x1002328bc: orn      w9, w9, w11, lsl #1
    0x1002328c0: add      w9, w11, w9
## target 0x10023e608
    0x10023e608: mov      x8, #0xa67c
    0x10023e60c: movk     x8, #0x3442, lsl #16
    0x10023e610: movk     x8, #0xbb83, lsl #32
    0x10023e614: movk     x8, #0x545e, lsl #48
    0x10023e618: add      x7, x0, x8
    0x10023e61c: mov      x8, #-0x6398
    0x10023e620: movk     x8, #0xe8e1, lsl #16
    0x10023e624: mov      w9, #0x6398
    0x10023e628: movk     w9, #0x171e, lsl #16
    0x10023e62c: mov      w10, #0xcd66
    0x10023e630: movk     w10, #0x337d, lsl #16
    0x10023e634: add      w10, w19, w10
    0x10023e638: add      w14, w19, #0x69
    0x10023e63c: mov      w11, #0xbe6a
    0x10023e640: movk     w11, #0x1354, lsl #16
    0x10023e644: cmp      w23, w11
    0x10023e648: cset     w11, eq
    0x10023e64c: mov      w12, #0x2c8c
    0x10023e650: movk     w12, #0xcc82, lsl #16
    0x10023e654: eor      w12, w14, w12
    0x10023e658: add      w12, w12, w10
    0x10023e65c: mul      w11, w12, w11
    0x10023e660: eor      w11, w11, w19
    0x10023e664: ldr      x11, [x5, w11, sxtw #3]
    0x10023e668: mov      x17, #0xe111
    0x10023e66c: braa     x11, x17
    0x10023e670: mov      x15, #0
    0x10023e674: mov      w10, #0x6398
    0x10023e678: movk     w10, #0x171e, lsl #16
    0x10023e67c: b        #0x10023e75c
    0x10023e680: mov      w11, #0x4b16
    0x10023e684: movk     w11, #0xf679, lsl #16
    0x10023e688: mov      w12, #0x5ef4
    0x10023e68c: movk     w12, #0xd1f0, lsl #16
    0x10023e690: add      w10, w10, w12
    0x10023e694: mov      w12, #0xd6dd
    0x10023e698: movk     w12, #0xfa91, lsl #16
    0x10023e69c: and      w12, w10, w12
    0x10023e6a0: mov      w10, #0x8cac
    0x10023e6a4: movk     w10, #0xe324, lsl #16
    0x10023e6a8: add      w14, w23, w10
    0x10023e6ac: sub      w13, w12, #0x4cf
    0x10023e6b0: mov      x15, #0x100000000
    0x10023e6b4: mov      w10, #0x86
    0x10023e6b8: eor      w16, w13, w10
    0x10023e6bc: mov      w1, #0xe77f
    0x10023e6c0: movk     w1, #0xdf5a, lsl #16
    0x10023e6c4: mov      w17, #0x6398
    0x10023e6c8: movk     w17, #0x171e, lsl #16
    0x10023e6cc: ldr      x6, [sp, #0x538]
    0x10023e6d0: cmp      w14, w11
    0x10023e6d4: cset     w2, lo
    0x10023e6d8: cmp      w17, w9
    0x10023e6dc: csel     x10, x15, xzr, lo
    0x10023e6e0: add      x3, x8, w17, uxtw
    0x10023e6e4: add      x10, x3, x10
    0x10023e6e8: ldrb     w3, [x6, x10]
    0x10023e6ec: add      x10, x0, x10
    0x10023e6f0: eor      w4, w3, w16
    0x10023e6f4: lsl      w3, w3, #1
    0x10023e6f8: and      w3, w3, #0xffffff9f
    0x10023e6fc: add      w3, w3, w4
    0x10023e700: sub      w3, w3, #2
    0x10023e704: strb     w3, [x10]
    0x10023e708: add      w10, w17, #1
    0x10023e70c: add      w17, w17, w1
    0x10023e710: cmp      w17, w11
    0x10023e714: cset     w3, lo
    0x10023e718: eor      w3, w2, w3
    0x10023e71c: cmp      w17, w14
    0x10023e720: cset     w17, lo
    0x10023e724: cmp      w3, #0
## target 0x10023ef9c
    0x10023ef9c: ldr      w8, [x21, #0xae8]
    0x10023efa0: ldr      w9, [x27, #0xae0]
    0x10023efa4: eor      w8, w8, w26
    0x10023efa8: eor      w8, w8, w9
    0x10023efac: mul      w8, w8, w24
    0x10023efb0: adrp     x9, #0x1003a3000
    0x10023efb4: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x10023efb8: add      x9, x9, w8, uxtb
    0x10023efbc: ldrb     w9, [x9]
    0x10023efc0: mov      w10, #0xeb
    0x10023efc4: eor      w9, w9, w10
    0x10023efc8: adrp     x10, #0x1003a3000
    0x10023efcc: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x10023efd0: ldrb     w9, [x10, w9, uxtw]
    0x10023efd4: eor      w8, w8, w9
    0x10023efd8: and      w8, w8, #0xff
    0x10023efdc: add      w8, w8, #0x794
    0x10023efe0: ldr      x8, [x5, w8, uxtw #3]
    0x10023efe4: ldr      x0, [sp, #0x580]
    0x10023efe8: mov      x17, #0xb02
    0x10023efec: blraa    x8, x17
    0x10023eff0: adrp     x7, #0x1003e3000
    0x10023eff4: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x10023eff8: mov      w19, #0x4a8e
    0x10023effc: movk     w19, #0x43a2, lsl #16
    0x10023f000: mov      x0, x20
    0x10023f004: mov      w6, #0x4a8e
    0x10023f008: movk     w6, #0x43a2, lsl #16
    0x10023f00c: sub      w9, w25, #0x215
    0x10023f010: ldr      x8, [sp, #0x640]
    0x10023f014: cmp      x8, #0
    0x10023f018: cset     w10, ne
    0x10023f01c: lsl      w11, w10, #4
    0x10023f020: orr      w10, w11, w10, lsl #6
    0x10023f024: eor      w9, w10, w9
    0x10023f028: ldr      x9, [x7, w9, sxtw #3]
    0x10023f02c: mov      x17, #0x428e
    0x10023f030: braa     x9, x17
    0x10023f034: adrp     x9, #0x100400000
    0x10023f038: ldr      w9, [x9, #0xae8]
    0x10023f03c: adrp     x10, #0x100400000
    0x10023f040: ldr      w10, [x10, #0xae0]
    0x10023f044: mov      x11, #0x365d
    0x10023f048: movk     x11, #0x5bfd, lsl #16
    0x10023f04c: movk     x11, #0x8d9c, lsl #32
    0x10023f050: movk     x11, #0xc9a, lsl #48
    0x10023f054: eor      w9, w9, w11
    0x10023f058: eor      w9, w9, w10
    0x10023f05c: mul      w9, w9, w24
    0x10023f060: adrp     x10, #0x1003a3000
    0x10023f064: add      x10, x10, #0x880  ; ptr 0x1003a3880
    0x10023f068: add      x10, x10, w9, uxtb
    0x10023f06c: ldrb     w10, [x10]
    0x10023f070: mov      w11, #0xd9
    0x10023f074: eor      w10, w10, w11
    0x10023f078: adrp     x11, #0x1003a3000
    0x10023f07c: add      x11, x11, #0x980  ; ptr 0x1003a3980
    0x10023f080: ldrb     w10, [x11, w10, uxtw]
    0x10023f084: eor      w9, w9, w10
    0x10023f088: and      w9, w9, #0xff
    0x10023f08c: add      w9, w9, #0x6eb
    0x10023f090: ldr      x9, [x7, w9, uxtw #3]
    0x10023f094: mov      x20, x0
    0x10023f098: mov      x0, x8
    0x10023f09c: mov      x17, #0xb02
    0x10023f0a0: blraa    x9, x17
    0x10023f0a4: mov      w6, #0x4a8e
    0x10023f0a8: movk     w6, #0x43a2, lsl #16
    0x10023f0ac: adrp     x7, #0x1003e3000
    0x10023f0b0: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x10023f0b4: mov      x0, x20
    0x10023f0b8: str      xzr, [sp, #0x640]
## target 0x10023f3f4
    0x10023f3f4: mov      w9, #0x1919
    0x10023f3f8: movk     w9, #0x2279, lsl #16
    0x10023f3fc: add      w8, w8, w9
    0x10023f400: mov      w9, #0xe7f3
    0x10023f404: movk     w9, #0xdd86, lsl #16
    0x10023f408: and      w8, w8, w9
    0x10023f40c: mov      w9, #0x43ee
    0x10023f410: add      w9, w8, w9
    0x10023f414: eor      w9, w9, w19
    0x10023f418: add      w9, w9, #3
    0x10023f41c: mov      w10, #0x57ff
    0x10023f420: eor      w10, w9, w10
    0x10023f424: mov      w11, #0x2ffe
    0x10023f428: and      w9, w11, w9, lsl #1
    0x10023f42c: add      w10, w27, w10
    0x10023f430: add      w9, w10, w9
    0x10023f434: mov      w10, #-0x57ff
    0x10023f438: add      w27, w9, w10
    0x10023f43c: strh     w27, [sp, #0x726]
    0x10023f440: mov      w12, #0x89fd
    0x10023f444: movk     w12, #0x7c5c, lsl #16
    0x10023f448: mov      w9, #0xdf
    0x10023f44c: movk     w9, #0xbb4, lsl #16
    0x10023f450: add      w9, w8, w9
    0x10023f454: mov      w10, #0xfee7
    0x10023f458: movk     w10, #0xf44b, lsl #16
    0x10023f45c: and      w20, w9, w10
    0x10023f460: mov      w9, #0x62c
    0x10023f464: eor      w9, w20, w9
    0x10023f468: add      w9, w9, w9, lsl #1
    0x10023f46c: ldr      w22, [sp, #0x970]
    0x10023f470: cmp      w22, w12
    0x10023f474: cset     w10, ne
    0x10023f478: mov      w11, #0x9b
    0x10023f47c: eor      w11, w9, w11
    0x10023f480: mul      w10, w11, w10
    0x10023f484: eor      w8, w10, w8
    0x10023f488: ldr      x8, [x7, w8, sxtw #3]
    0x10023f48c: mov      x17, #0xdc88
    0x10023f490: braa     x8, x17
    0x10023f494: sub      w24, w9, #0x5f
    0x10023f498: mov      w8, #0xfd96
    0x10023f49c: movk     w8, #0xf449, lsl #16
    0x10023f4a0: add      w8, w9, w8
    0x10023f4a4: mov      w10, #0x7fb
    0x10023f4a8: movk     w10, #0xbb6, lsl #16
    0x10023f4ac: and      w8, w8, w10
    0x10023f4b0: mov      w10, #0x2532
    0x10023f4b4: cmp      w10, w27, uxth
    0x10023f4b8: mov      w10, #0x10000
    0x10023f4bc: csel     x10, x10, xzr, hi
    0x10023f4c0: add      w11, w12, w8
    0x10023f4c4: sub      w11, w11, #0x673
    0x10023f4c8: eor      w11, w11, w22
    0x10023f4cc: mov      x12, #0xcaff
    0x10023f4d0: movk     x12, #0xf79f, lsl #16
    0x10023f4d4: movk     x12, #0x87bd, lsl #32
    0x10023f4d8: movk     x12, #0xe66f, lsl #48
    0x10023f4dc: eor      x12, x11, x12
    0x10023f4e0: mov      x13, #0x95fe
    0x10023f4e4: movk     x13, #0xef3f, lsl #16
    0x10023f4e8: movk     x13, #1, lsl #32
    0x10023f4ec: and      x11, x13, x11, lsl #1
    0x10023f4f0: bfxil    x10, x27, #0, #0x10
    0x10023f4f4: add      x10, x10, x12
    0x10023f4f8: add      x10, x10, x11
    0x10023f4fc: mov      x11, #0xfd2
    0x10023f500: movk     x11, #0x860, lsl #16
    0x10023f504: movk     x11, #0x7842, lsl #32
    0x10023f508: movk     x11, #0x1990, lsl #48
    0x10023f50c: add      x10, x10, x11
    0x10023f510: cmp      x10, #0x10, lsl #12
## target 0x10023fbec
    0x10023fbec: mov      w12, #0x396
    0x10023fbf0: movk     w12, #0xfce8, lsl #16
    0x10023fbf4: sub      w10, w11, #0x13b
    0x10023fbf8: orr      w10, w10, #0x30
    0x10023fbfc: mov      w13, #0xbcaf
    0x10023fc00: movk     w13, #0xdcfc, lsl #16
    0x10023fc04: add      w13, w9, w13
    0x10023fc08: mov      w14, #2
    0x10023fc0c: strb     w14, [x8, w13, uxtw]
    0x10023fc10: mov      w14, #0x2831
    0x10023fc14: movk     w14, #0x11c1, lsl #16
    0x10023fc18: add      w9, w9, w14
    0x10023fc1c: mov      w14, #0x6b81
    0x10023fc20: movk     w14, #0x34c4, lsl #16
    0x10023fc24: cmp      w9, w14
    0x10023fc28: mov      x14, #0x100000000
    0x10023fc2c: csel     x14, x14, xzr, lo
    0x10023fc30: orr      x9, x9, x14
    0x10023fc34: mov      x14, #0xed2a
    0x10023fc38: movk     x14, #0x3e7a, lsl #16
    0x10023fc3c: movk     x14, #0x4da9, lsl #32
    0x10023fc40: movk     x14, #0x5099, lsl #48
    0x10023fc44: mov      x15, #0xa755
    0x10023fc48: movk     x15, #0x8cc0, lsl #16
    0x10023fc4c: movk     x15, #0xb256, lsl #32
    0x10023fc50: movk     x15, #0xaf66, lsl #48
    0x10023fc54: add      x14, x14, x15
    0x10023fc58: add      x9, x9, x14
    0x10023fc5c: eor      w14, w10, w22, lsr #8
    0x10023fc60: mov      w15, #0xbc
    0x10023fc64: eor      w14, w14, w15
    0x10023fc68: strb     w14, [x8, x9]
    0x10023fc6c: add      x9, x9, #1
    0x10023fc70: eor      w14, w22, #0xfffffffd
    0x10023fc74: strb     w14, [x8, x9]
    0x10023fc78: add      w9, w13, #3
    0x10023fc7c: add      x8, x8, x9
    0x10023fc80: eor      w9, w22, w16
    0x10023fc84: mov      x13, #0xfe03
    0x10023fc88: movk     x13, #0x7ffb, lsl #16
    0x10023fc8c: movk     x13, #0xc7f3, lsl #32
    0x10023fc90: movk     x13, #0x56bf, lsl #48
    0x10023fc94: eor      x13, x9, x13
    0x10023fc98: mov      w14, #0xfc06
    0x10023fc9c: movk     w14, #0xfff7, lsl #16
    0x10023fca0: and      x9, x14, x9, lsl #1
    0x10023fca4: mov      x14, #0x593
    0x10023fca8: movk     x14, #0x7cec, lsl #16
    0x10023fcac: movk     x14, #0x380d, lsl #32
    0x10023fcb0: movk     x14, #0xa940, lsl #48
    0x10023fcb4: add      x13, x13, x14
    0x10023fcb8: add      x9, x13, x9
    0x10023fcbc: cmp      x9, x12
    0x10023fcc0: cset     w13, ne
    0x10023fcc4: eor      w13, w11, w13
    0x10023fcc8: ldr      x0, [x7, w13, sxtw #3]
    0x10023fccc: mov      x13, #0xad3d
    0x10023fcd0: movk     x13, #0xa324, lsl #16
    0x10023fcd4: movk     x13, #0x5513, lsl #32
    0x10023fcd8: movk     x13, #0x73d7, lsl #48
    0x10023fcdc: mov      x14, #0xbb11
    0x10023fce0: movk     x14, #0xff02, lsl #16
    0x10023fce4: movk     x14, #0x82e9, lsl #32
    0x10023fce8: movk     x14, #0x4e56, lsl #48
    0x10023fcec: mov      x15, #0x223b
    0x10023fcf0: movk     x15, #0xe067, lsl #16
    0x10023fcf4: movk     x15, #0x94b9, lsl #32
    0x10023fcf8: movk     x15, #0x6e51, lsl #48
    0x10023fcfc: mov      x17, #0x9f82
    0x10023fd00: braa     x0, x17
    0x10023fd04: cmp      x9, x12
    0x10023fd08: cset     w16, lo
## target 0x100240528
    0x100240528: cmp      x16, x10
    0x10024052c: cset     w15, lo
    0x100240530: sub      w9, w11, #0x561
    0x100240534: mov      w17, #0x209
    0x100240538: orr      w9, w9, w17
    0x10024053c: mov      x17, #0xbc6
    0x100240540: movk     x17, #0xbe81, lsl #16
    0x100240544: movk     x17, #0xda0f, lsl #32
    0x100240548: movk     x17, #0xa7d9, lsl #48
    0x10024054c: add      x17, x12, x17
    0x100240550: ldrb     w17, [x14, x17]
    0x100240554: mov      x2, #0x1023
    0x100240558: movk     x2, #0x42ff, lsl #16
    0x10024055c: movk     x2, #0x3522, lsl #32
    0x100240560: movk     x2, #0xa1b7, lsl #48
    0x100240564: add      x2, x0, x2
    0x100240568: mov      w3, #0x86
    0x10024056c: eor      w17, w17, w3
    0x100240570: strb     w17, [x13, x2]
    0x100240574: add      x17, x0, x9
    0x100240578: sub      x0, x17, #0x3c8
    0x10024057c: add      x12, x12, #1
    0x100240580: mov      x17, #0xc075
    0x100240584: movk     x17, #0x1620, lsl #16
    0x100240588: movk     x17, #0x496c, lsl #32
    0x10024058c: movk     x17, #0xcef8, lsl #48
    0x100240590: add      x17, x1, x17
    0x100240594: add      x1, x1, #1
    0x100240598: cmp      x17, x10
    0x10024059c: cset     w2, lo
    0x1002405a0: eor      w2, w15, w2
    0x1002405a4: cmp      x17, x16
    0x1002405a8: cset     w17, lo
    0x1002405ac: cmp      w2, #0
    0x1002405b0: csel     w15, w15, w17, ne
    0x1002405b4: mov      w17, #0x1b
    0x1002405b8: mul      w15, w15, w17
    0x1002405bc: eor      w15, w15, w11
    0x1002405c0: ldr      x15, [x4, w15, sxtw #3]
    0x1002405c4: mov      x17, #0x8ee
    0x1002405c8: braa     x15, x17
    0x1002405cc: ldr      w15, [sp, #0x824]
    0x1002405d0: b        #0x1002405d4
    0x1002405d4: mov      w10, #0xdcb6
    0x1002405d8: movk     w10, #0xcbd7, lsl #16
    0x1002405dc: add      w14, w15, w10
    0x1002405e0: cmp      w19, w23
    0x1002405e4: cset     w11, eq
    0x1002405e8: mov      w10, #0x3ce
    0x1002405ec: eor      w10, w9, w10
    0x1002405f0: mov      w12, #0x3cb
    0x1002405f4: eor      w12, w9, w12
    0x1002405f8: mov      w13, #0xf1
    0x1002405fc: mul      w12, w12, w13
    0x100240600: mov      w13, #0x33
    0x100240604: mul      w10, w10, w13
    0x100240608: add      w9, w9, #0xdd
    0x10024060c: eor      w11, w12, w11
    0x100240610: mov      w13, #1
    0x100240614: bic      w11, w13, w11
    0x100240618: mov      w15, #0x127
    0x10024061c: eor      w15, w10, w15
    0x100240620: mul      w11, w11, w15
    0x100240624: eor      w9, w11, w9
    0x100240628: adrp     x11, #0x1003e3000
    0x10024062c: add      x11, x11, #0xfb0  ; ptr 0x1003e3fb0
    0x100240630: ldr      x9, [x11, w9, sxtw #3]
    0x100240634: mov      x17, #0x6857
    0x100240638: braa     x9, x17
    0x10024063c: mov      w9, #0xe26b
    0x100240640: movk     w9, #0x1ecc, lsl #16
    0x100240644: mov      w11, #0xe2e8
## target 0x1002405cc
    0x1002405cc: ldr      w15, [sp, #0x824]
    0x1002405d0: b        #0x1002405d4
    0x1002405d4: mov      w10, #0xdcb6
    0x1002405d8: movk     w10, #0xcbd7, lsl #16
    0x1002405dc: add      w14, w15, w10
    0x1002405e0: cmp      w19, w23
    0x1002405e4: cset     w11, eq
    0x1002405e8: mov      w10, #0x3ce
    0x1002405ec: eor      w10, w9, w10
    0x1002405f0: mov      w12, #0x3cb
    0x1002405f4: eor      w12, w9, w12
    0x1002405f8: mov      w13, #0xf1
    0x1002405fc: mul      w12, w12, w13
    0x100240600: mov      w13, #0x33
    0x100240604: mul      w10, w10, w13
    0x100240608: add      w9, w9, #0xdd
    0x10024060c: eor      w11, w12, w11
    0x100240610: mov      w13, #1
    0x100240614: bic      w11, w13, w11
    0x100240618: mov      w15, #0x127
    0x10024061c: eor      w15, w10, w15
    0x100240620: mul      w11, w11, w15
    0x100240624: eor      w9, w11, w9
    0x100240628: adrp     x11, #0x1003e3000
    0x10024062c: add      x11, x11, #0xfb0  ; ptr 0x1003e3fb0
    0x100240630: ldr      x9, [x11, w9, sxtw #3]
    0x100240634: mov      x17, #0x6857
    0x100240638: braa     x9, x17
    0x10024063c: mov      w9, #0xe26b
    0x100240640: movk     w9, #0x1ecc, lsl #16
    0x100240644: mov      w11, #0xe2e8
    0x100240648: movk     w11, #0x1637, lsl #16
    0x10024064c: mov      w12, #0x160
    0x100240650: eor      w12, w10, w12
    0x100240654: mov      w15, #0x7a5b
    0x100240658: movk     w15, #0xd2f6, lsl #16
    0x10024065c: add      w15, w14, w15
    0x100240660: strb     w13, [x8, w15, uxtw]
    0x100240664: mov      w16, #0xee
    0x100240668: mov      w13, #0x6e08
    0x10024066c: movk     w13, #0xf6bd, lsl #16
    0x100240670: add      w13, w14, w13
    0x100240674: mov      w14, #0xf3ac
    0x100240678: movk     w14, #0x23c6, lsl #16
    0x10024067c: cmp      w13, w14
    0x100240680: mov      x14, #0x100000000
    0x100240684: csel     x14, x14, xzr, lo
    0x100240688: orr      x13, x13, x14
    0x10024068c: mov      x14, #0xb14f
    0x100240690: movk     x14, #0x5926, lsl #16
    0x100240694: movk     x14, #0x2967, lsl #32
    0x100240698: movk     x14, #0x3cf7, lsl #48
    0x10024069c: add      x14, x13, x14
    0x1002406a0: ldr      x13, [sp, #0x918]
    0x1002406a4: ldr      w17, [x13, #0x38]
    0x1002406a8: lsr      w0, w17, #8
    0x1002406ac: mov      x1, #0x5b05
    0x1002406b0: movk     x1, #0x8312, lsl #16
    0x1002406b4: movk     x1, #0xd698, lsl #32
    0x1002406b8: movk     x1, #0xc308, lsl #48
    0x1002406bc: add      x2, x14, x1
    0x1002406c0: eor      w0, w0, #0xe
    0x1002406c4: strb     w0, [x8, x2]
    0x1002406c8: mul      w16, w12, w16
    0x1002406cc: add      x12, x1, #0x49b
    0x1002406d0: eor      x12, x16, x12
    0x1002406d4: add      x12, x12, x14
    0x1002406d8: mov      w14, #0x4b
    0x1002406dc: eor      w14, w17, w14
    0x1002406e0: strb     w14, [x8, x12]
    0x1002406e4: add      w12, w15, #3
    0x1002406e8: add      x14, x8, x12
## target 0x100243118
    0x100243118: str      w21, [sp, #0x568]
    0x10024311c: str      w6, [sp, #0x4f0]
    0x100243120: mov      w8, #0x335b
    0x100243124: movk     w8, #0xed98, lsl #16
    0x100243128: ldr      x11, [sp, #0x570]
    0x10024312c: udiv     w9, w8, w11
    0x100243130: msub     w8, w9, w11, w8
    0x100243134: ldr      x12, [sp, #0xbb0]
    0x100243138: ldr      x8, [x12, w8, uxtw #3]
    0x10024313c: mov      x13, #0x1111111111111111
    0x100243140: eor      x13, x13, #0x3c3c3c3c3c3c3c3c
    0x100243144: eor      x8, x8, x13
    0x100243148: mov      w9, #0x2be5
    0x10024314c: movk     w9, #0x1486, lsl #16
    0x100243150: add      x8, x8, x9
    0x100243154: mov      x9, #0x9f9f
    0x100243158: movk     x9, #0xdf5b, lsl #16
    0x10024315c: movk     x9, #0xdbfe, lsl #32
    0x100243160: movk     x9, #0xff7f, lsl #48
    0x100243164: eor      x9, x8, x9
    0x100243168: mov      x11, #0x3f3e
    0x10024316c: movk     x11, #0xbeb7, lsl #16
    0x100243170: movk     x11, #0xb7fd, lsl #32
    0x100243174: movk     x11, #0xfeff, lsl #48
    0x100243178: and      x8, x11, x8, lsl #1
    0x10024317c: mov      x11, #0x6061
    0x100243180: movk     x11, #0x20a4, lsl #16
    0x100243184: movk     x11, #0x2401, lsl #32
    0x100243188: movk     x11, #0x80, lsl #48
    0x10024318c: add      x9, x9, x11
    0x100243190: add      x8, x9, x8
    0x100243194: ldr      x14, [sp, #0x528]
    0x100243198: udiv     x9, x8, x14
    0x10024319c: msub     x8, x9, x14, x8
    0x1002431a0: ldr      x8, [x12, x8, lsl #3]
    0x1002431a4: eor      x8, x8, x13
    0x1002431a8: mov      w9, #0xf10c
    0x1002431ac: movk     w9, #0xa54a, lsl #16
    0x1002431b0: add      x8, x8, x9
    0x1002431b4: mov      x9, #0x7d97
    0x1002431b8: movk     x9, #0xfff7, lsl #16
    0x1002431bc: movk     x9, #0xffb4, lsl #32
    0x1002431c0: movk     x9, #0x7f67, lsl #48
    0x1002431c4: eor      x9, x8, x9
    0x1002431c8: mov      x11, #0xfb2e
    0x1002431cc: movk     x11, #0xffee, lsl #16
    0x1002431d0: movk     x11, #0xff69, lsl #32
    0x1002431d4: movk     x11, #0xfecf, lsl #48
    0x1002431d8: and      x8, x11, x8, lsl #1
    0x1002431dc: mov      x11, #0x8269
    0x1002431e0: movk     x11, #8, lsl #16
    0x1002431e4: movk     x11, #0x4b, lsl #32
    0x1002431e8: movk     x11, #0x8098, lsl #48
    0x1002431ec: add      x9, x9, x11
    0x1002431f0: add      x8, x9, x8
    0x1002431f4: udiv     x9, x8, x14
    0x1002431f8: msub     x8, x9, x14, x8
    0x1002431fc: ldr      x8, [x12, x8, lsl #3]
    0x100243200: eor      x8, x8, x13
    0x100243204: mov      w9, #0x8689
    0x100243208: movk     w9, #0x248b, lsl #16
    0x10024320c: add      x8, x8, x9
    0x100243210: mov      x9, #0x3fdf
    0x100243214: movk     x9, #0x6bff, lsl #16
    0x100243218: movk     x9, #0x777d, lsl #32
    0x10024321c: movk     x9, #0xd1ff, lsl #48
    0x100243220: eor      x9, x8, x9
    0x100243224: mov      x11, #0x7fbe
    0x100243228: movk     x11, #0xd7fe, lsl #16
    0x10024322c: movk     x11, #0xeefa, lsl #32
    0x100243230: movk     x11, #0xa3fe, lsl #48
    0x100243234: and      x8, x11, x8, lsl #1
## target 0x10024a504
    0x10024a504: add      x5, x5, #1
    0x10024a508: b        #0x100249e14
    0x10024a50c: mov      w8, #0x405
    0x10024a510: movk     w8, #0x60a7, lsl #16
    0x10024a514: ldr      x9, [sp, #0x570]
    0x10024a518: udiv     w10, w8, w9
    0x10024a51c: msub     w8, w10, w9, w8
    0x10024a520: ldr      x13, [sp, #0xbb0]
    0x10024a524: ldr      x8, [x13, w8, uxtw #3]
    0x10024a528: mov      x9, #0x1111111111111111
    0x10024a52c: eor      x9, x9, #0x3c3c3c3c3c3c3c3c
    0x10024a530: eor      x8, x8, x9
    0x10024a534: mov      w10, #0x6e0c
    0x10024a538: movk     w10, #0x6799, lsl #16
    0x10024a53c: add      x8, x8, x10
    0x10024a540: mov      x10, #0xefb3
    0x10024a544: movk     x10, #0x3ff6, lsl #16
    0x10024a548: movk     x10, #0xfffc, lsl #32
    0x10024a54c: movk     x10, #0xe72a, lsl #48
    0x10024a550: eor      x10, x8, x10
    0x10024a554: mov      x11, #0xdf66
    0x10024a558: movk     x11, #0x7fed, lsl #16
    0x10024a55c: movk     x11, #0xfff8, lsl #32
    0x10024a560: movk     x11, #0xce55, lsl #48
    0x10024a564: and      x8, x11, x8, lsl #1
    0x10024a568: mov      x11, #0x104d
    0x10024a56c: movk     x11, #0xc009, lsl #16
    0x10024a570: movk     x11, #3, lsl #32
    0x10024a574: movk     x11, #0x18d5, lsl #48
    0x10024a578: add      x10, x10, x11
    0x10024a57c: add      x8, x10, x8
    0x10024a580: ldr      x12, [sp, #0x528]
    0x10024a584: udiv     x10, x8, x12
    0x10024a588: msub     x8, x10, x12, x8
    0x10024a58c: ldr      x8, [x13, x8, lsl #3]
    0x10024a590: eor      x8, x8, x9
    0x10024a594: mov      w10, #0x4a27
    0x10024a598: movk     w10, #0x6462, lsl #16
    0x10024a59c: add      x8, x8, x10
    0x10024a5a0: mov      x10, #0x7fb5
    0x10024a5a4: movk     x10, #0xf9d9, lsl #16
    0x10024a5a8: movk     x10, #0xff62, lsl #32
    0x10024a5ac: movk     x10, #0x5fd6, lsl #48
    0x10024a5b0: eor      x10, x8, x10
    0x10024a5b4: mov      x11, #0xff6a
    0x10024a5b8: movk     x11, #0xf3b2, lsl #16
    0x10024a5bc: movk     x11, #0xfec5, lsl #32
    0x10024a5c0: movk     x11, #0xbfad, lsl #48
    0x10024a5c4: and      x8, x11, x8, lsl #1
    0x10024a5c8: mov      x11, #0x804b
    0x10024a5cc: movk     x11, #0x626, lsl #16
    0x10024a5d0: movk     x11, #0x9d, lsl #32
    0x10024a5d4: movk     x11, #0xa029, lsl #48
    0x10024a5d8: add      x10, x10, x11
    0x10024a5dc: add      x8, x10, x8
    0x10024a5e0: udiv     x10, x8, x12
    0x10024a5e4: msub     x8, x10, x12, x8
    0x10024a5e8: ldr      x8, [x13, x8, lsl #3]
    0x10024a5ec: eor      x8, x8, x9
    0x10024a5f0: mov      w10, #0xd819
    0x10024a5f4: movk     w10, #0x37e5, lsl #16
    0x10024a5f8: add      x8, x8, x10
    0x10024a5fc: mov      x10, #0xfeb7
    0x10024a600: movk     x10, #0xf1bf, lsl #16
    0x10024a604: movk     x10, #0x3fff, lsl #32
    0x10024a608: movk     x10, #0x7bfd, lsl #48
    0x10024a60c: eor      x10, x8, x10
    0x10024a610: mov      x11, #0xfd6e
    0x10024a614: movk     x11, #0xe37f, lsl #16
    0x10024a618: movk     x11, #0x7fff, lsl #32
    0x10024a61c: movk     x11, #0xf7fa, lsl #48
    0x10024a620: and      x8, x11, x8, lsl #1
## target 0x10024a50c
    0x10024a50c: mov      w8, #0x405
    0x10024a510: movk     w8, #0x60a7, lsl #16
    0x10024a514: ldr      x9, [sp, #0x570]
    0x10024a518: udiv     w10, w8, w9
    0x10024a51c: msub     w8, w10, w9, w8
    0x10024a520: ldr      x13, [sp, #0xbb0]
    0x10024a524: ldr      x8, [x13, w8, uxtw #3]
    0x10024a528: mov      x9, #0x1111111111111111
    0x10024a52c: eor      x9, x9, #0x3c3c3c3c3c3c3c3c
    0x10024a530: eor      x8, x8, x9
    0x10024a534: mov      w10, #0x6e0c
    0x10024a538: movk     w10, #0x6799, lsl #16
    0x10024a53c: add      x8, x8, x10
    0x10024a540: mov      x10, #0xefb3
    0x10024a544: movk     x10, #0x3ff6, lsl #16
    0x10024a548: movk     x10, #0xfffc, lsl #32
    0x10024a54c: movk     x10, #0xe72a, lsl #48
    0x10024a550: eor      x10, x8, x10
    0x10024a554: mov      x11, #0xdf66
    0x10024a558: movk     x11, #0x7fed, lsl #16
    0x10024a55c: movk     x11, #0xfff8, lsl #32
    0x10024a560: movk     x11, #0xce55, lsl #48
    0x10024a564: and      x8, x11, x8, lsl #1
    0x10024a568: mov      x11, #0x104d
    0x10024a56c: movk     x11, #0xc009, lsl #16
    0x10024a570: movk     x11, #3, lsl #32
    0x10024a574: movk     x11, #0x18d5, lsl #48
    0x10024a578: add      x10, x10, x11
    0x10024a57c: add      x8, x10, x8
    0x10024a580: ldr      x12, [sp, #0x528]
    0x10024a584: udiv     x10, x8, x12
    0x10024a588: msub     x8, x10, x12, x8
    0x10024a58c: ldr      x8, [x13, x8, lsl #3]
    0x10024a590: eor      x8, x8, x9
    0x10024a594: mov      w10, #0x4a27
    0x10024a598: movk     w10, #0x6462, lsl #16
    0x10024a59c: add      x8, x8, x10
    0x10024a5a0: mov      x10, #0x7fb5
    0x10024a5a4: movk     x10, #0xf9d9, lsl #16
    0x10024a5a8: movk     x10, #0xff62, lsl #32
    0x10024a5ac: movk     x10, #0x5fd6, lsl #48
    0x10024a5b0: eor      x10, x8, x10
    0x10024a5b4: mov      x11, #0xff6a
    0x10024a5b8: movk     x11, #0xf3b2, lsl #16
    0x10024a5bc: movk     x11, #0xfec5, lsl #32
    0x10024a5c0: movk     x11, #0xbfad, lsl #48
    0x10024a5c4: and      x8, x11, x8, lsl #1
    0x10024a5c8: mov      x11, #0x804b
    0x10024a5cc: movk     x11, #0x626, lsl #16
    0x10024a5d0: movk     x11, #0x9d, lsl #32
    0x10024a5d4: movk     x11, #0xa029, lsl #48
    0x10024a5d8: add      x10, x10, x11
    0x10024a5dc: add      x8, x10, x8
    0x10024a5e0: udiv     x10, x8, x12
    0x10024a5e4: msub     x8, x10, x12, x8
    0x10024a5e8: ldr      x8, [x13, x8, lsl #3]
    0x10024a5ec: eor      x8, x8, x9
    0x10024a5f0: mov      w10, #0xd819
    0x10024a5f4: movk     w10, #0x37e5, lsl #16
    0x10024a5f8: add      x8, x8, x10
    0x10024a5fc: mov      x10, #0xfeb7
    0x10024a600: movk     x10, #0xf1bf, lsl #16
    0x10024a604: movk     x10, #0x3fff, lsl #32
    0x10024a608: movk     x10, #0x7bfd, lsl #48
    0x10024a60c: eor      x10, x8, x10
    0x10024a610: mov      x11, #0xfd6e
    0x10024a614: movk     x11, #0xe37f, lsl #16
    0x10024a618: movk     x11, #0x7fff, lsl #32
    0x10024a61c: movk     x11, #0xf7fa, lsl #48
    0x10024a620: and      x8, x11, x8, lsl #1
    0x10024a624: mov      x11, #0x149
    0x10024a628: movk     x11, #0xe40, lsl #16
## target 0x100264474
    0x100264474: eor      x13, x15, x14
    0x100264478: mov      w9, #0xd16a
    0x10026447c: movk     w9, #0x1786, lsl #16
    0x100264480: add      w9, w19, w9
    0x100264484: mov      w14, #0xc148
    0x100264488: movk     w14, #0xd06, lsl #16
    0x10026448c: cmp      w9, w14
    0x100264490: mov      x9, #0x100000000
    0x100264494: csel     x9, x9, xzr, lo
    0x100264498: mov      x14, #0xdf24
    0x10026449c: movk     x14, #0x102c, lsl #16
    0x1002644a0: movk     x14, #0xf77d, lsl #32
    0x1002644a4: movk     x14, #0xfda4, lsl #48
    0x1002644a8: add      x10, x10, x14
    0x1002644ac: add      x9, x10, x9
    0x1002644b0: mov      x14, #0x30fd
    0x1002644b4: movk     x14, #0xfa53, lsl #16
    0x1002644b8: movk     x14, #0x882, lsl #32
    0x1002644bc: movk     x14, #0x25b, lsl #48
    0x1002644c0: add      x10, x13, x14
    0x1002644c4: add      x14, x14, #1
    0x1002644c8: mov      w15, #0x246
    0x1002644cc: mov      w13, #0x399
    0x1002644d0: eor      w16, w12, w13
    0x1002644d4: eor      w13, w12, w15
    0x1002644d8: add      x17, x9, x14
    0x1002644dc: strb     wzr, [x8, x17]
    0x1002644e0: sub      x17, x14, x10
    0x1002644e4: sub      x0, x10, x14
    0x1002644e8: orr      x17, x17, x0
    0x1002644ec: lsr      x17, x17, #0x3f
    0x1002644f0: eor      w17, w17, #1
    0x1002644f4: mul      w17, w17, w16
    0x1002644f8: eor      w17, w17, w12
    0x1002644fc: ldr      x0, [x5, w17, sxtw #3]
    0x100264500: mov      x17, #0xcbe8
    0x100264504: braa     x0, x17
    0x100264508: add      x14, x14, #1
    0x10026450c: b        #0x1002644d4
    0x100264510: str      wzr, [sp, #0x560]
    0x100264514: sub      w8, w13, #0x8c
    0x100264518: mov      w9, #0x281
    0x10026451c: orr      w9, w8, w9
    0x100264520: mov      w8, #0xc59
    0x100264524: movk     w8, #0xa80, lsl #16
    0x100264528: add      w8, w19, w8
    0x10026452c: add      w8, w8, w11
    0x100264530: add      w8, w8, w9
    0x100264534: mov      w10, #0xfbef
    0x100264538: movk     w10, #0x7ddf, lsl #16
    0x10026453c: eor      w10, w8, w10
    0x100264540: mov      w11, #0xf7de
    0x100264544: movk     w11, #0xfbbf, lsl #16
    0x100264548: and      w8, w11, w8, lsl #1
    0x10026454c: mov      w11, #0xfffb
    0x100264550: movk     w11, #0x96fd, lsl #16
    0x100264554: add      w10, w10, w11
    0x100264558: add      w8, w10, w8
    0x10026455c: str      w8, [sp, #0x714]
    0x100264560: mov      w8, #0x17a
    0x100264564: mov      w10, #0xbe04
    0x100264568: movk     w10, #0x3a6c, lsl #16
    0x10026456c: orr      w4, w10, w8
    0x100264570: b        #0x10027b0fc
    0x100264574: mov      w8, #0x2b4b
    0x100264578: movk     w8, #0xec0b, lsl #16
    0x10026457c: add      w8, w19, w8
    0x100264580: mov      w9, #0xd3c4
    0x100264584: movk     w9, #0x13f4, lsl #16
    0x100264588: add      w10, w8, w9
    0x10026458c: add      w10, w10, #0x343
    0x100264590: orr      w20, w10, #0x40
## target 0x1002651c8
    0x1002651c8: add      w17, w10, #0xaa
    0x1002651cc: orr      w7, w17, #0x400
    0x1002651d0: add      w17, w10, #0x159
    0x1002651d4: orr      w21, w17, #0x1c0
    0x1002651d8: add      x17, x23, x11
    0x1002651dc: ldr      x17, [x17]
    0x1002651e0: add      x0, x17, x19
    0x1002651e4: eor      x0, x0, x25
    0x1002651e8: eor      x17, x0, x17, ror #61
    0x1002651ec: ror      x0, x0, #8
    0x1002651f0: add      x0, x0, x17
    0x1002651f4: mov      x22, #0xbb90
    0x1002651f8: movk     x22, #0x15ca, lsl #16
    0x1002651fc: movk     x22, #0x9299, lsl #32
    0x100265200: movk     x22, #0x8e21, lsl #48
    0x100265204: and      x22, x22, x0, lsl #1
    0x100265208: sub      x0, x22, x0
    0x10026520c: mov      x22, #0x9e6e
    0x100265210: movk     x22, #0x751a, lsl #16
    0x100265214: movk     x22, #0x36b3, lsl #32
    0x100265218: movk     x22, #0xb8ef, lsl #48
    0x10026521c: add      x22, x21, x22
    0x100265220: add      x0, x0, x22
    0x100265224: mov      x22, #0xf635
    0x100265228: movk     x22, #0x78c2, lsl #16
    0x10026522c: movk     x22, #0x4cc5, lsl #32
    0x100265230: movk     x22, #0x2bdc, lsl #48
    0x100265234: eor      x22, x7, x22
    0x100265238: eor      x0, x22, x0
    0x10026523c: eor      x17, x0, x17, ror #61
    0x100265240: ror      x0, x0, #8
    0x100265244: add      x0, x0, x17
    0x100265248: eor      x0, x0, x9
    0x10026524c: ror      x22, x0, #8
    0x100265250: eor      x17, x0, x17, ror #61
    0x100265254: add      x0, x22, x17
    0x100265258: eor      x0, x0, x15
    0x10026525c: eor      x17, x0, x17, ror #61
    0x100265260: ror      x0, x0, #8
    0x100265264: add      x0, x0, x17
    0x100265268: eor      x0, x0, x12
    0x10026526c: eor      x17, x0, x17, ror #61
    0x100265270: ror      x0, x0, #8
    0x100265274: add      x0, x0, x17
    0x100265278: mov      x22, #0xb375
    0x10026527c: movk     x22, #0x1219, lsl #16
    0x100265280: movk     x22, #0x88a8, lsl #32
    0x100265284: movk     x22, #0x3ba3, lsl #48
    0x100265288: orr      x22, x0, x22
    0x10026528c: mov      x25, #0x4c8a
    0x100265290: movk     x25, #0xede6, lsl #16
    0x100265294: movk     x25, #0x7757, lsl #32
    0x100265298: movk     x25, #0xc45c, lsl #48
    0x10026529c: orr      x0, x0, x25
    0x1002652a0: sub      x0, x25, x0
    0x1002652a4: mov      x25, #0xdfd
    0x1002652a8: movk     x25, #0x57f6, lsl #16
    0x1002652ac: movk     x25, #0x4ece, lsl #32
    0x1002652b0: movk     x25, #0x8307, lsl #48
    0x1002652b4: add      x0, x0, x22
    0x1002652b8: mov      x22, #0x1874
    0x1002652bc: movk     x22, #0xe389, lsl #16
    0x1002652c0: movk     x22, #0xe289, lsl #32
    0x1002652c4: movk     x22, #0x41b4, lsl #48
    0x1002652c8: eor      x0, x0, x22
    0x1002652cc: eor      x17, x0, x17, ror #61
    0x1002652d0: ror      x0, x0, #8
    0x1002652d4: add      x0, x0, x17
    0x1002652d8: eor      x0, x0, x6
    0x1002652dc: ror      x22, x0, #8
    0x1002652e0: eor      x17, x0, x17, ror #61
    0x1002652e4: add      x17, x22, x17
## target 0x100266218
    0x100266218: mov      w10, #0xe10d
    0x10026621c: movk     w10, #0xd1e5, lsl #16
    0x100266220: add      w8, w10, w8
    0x100266224: add      w10, w8, #0x20
    0x100266228: b        #0x1002664ec
    0x10026622c: sxtw     x17, w7
    0x100266230: sub      w11, w10, #0x4e
    0x100266234: mov      w0, #0xa
    0x100266238: orr      w7, w11, w0
    0x10026623c: add      w11, w10, #0x15c
    0x100266240: and      x17, x2, x17
    0x100266244: add      x17, x23, x17
    0x100266248: ldr      x17, [x17]
    0x10026624c: add      x21, x17, x19
    0x100266250: add      x22, x25, x7
    0x100266254: sub      x22, x22, #0x8a
    0x100266258: eor      x21, x22, x21
    0x10026625c: ror      x22, x21, #8
    0x100266260: eor      x17, x21, x17, ror #61
    0x100266264: add      x21, x22, x17
    0x100266268: eor      x21, x21, x16
    0x10026626c: eor      x17, x21, x17, ror #61
    0x100266270: ror      x21, x21, #8
    0x100266274: add      x21, x21, x17
    0x100266278: eor      x21, x21, x9
    0x10026627c: eor      x17, x21, x17, ror #61
    0x100266280: ror      x21, x21, #8
    0x100266284: add      x21, x21, x17
    0x100266288: mov      x0, #0xee04
    0x10026628c: movk     x0, #0xbeab, lsl #16
    0x100266290: movk     x0, #0xf40e, lsl #32
    0x100266294: movk     x0, #0x967e, lsl #48
    0x100266298: and      x22, x0, x21, lsl #1
    0x10026629c: sub      x21, x21, x22
    0x1002662a0: mov      x0, #0xf702
    0x1002662a4: movk     x0, #0x5f55, lsl #16
    0x1002662a8: movk     x0, #0x7a07, lsl #32
    0x1002662ac: movk     x0, #0xcb3f, lsl #48
    0x1002662b0: add      x21, x21, x0
    0x1002662b4: mov      x0, #0xd392
    0x1002662b8: movk     x0, #0x434e, lsl #16
    0x1002662bc: movk     x0, #0xf521, lsl #32
    0x1002662c0: movk     x0, #0x4f78, lsl #48
    0x1002662c4: eor      x21, x21, x0
    0x1002662c8: ror      x22, x21, #8
    0x1002662cc: eor      x17, x21, x17, ror #61
    0x1002662d0: add      x21, x22, x17
    0x1002662d4: sub      x22, x12, #0x1e6
    0x1002662d8: eor      x22, x11, x22
    0x1002662dc: eor      x21, x22, x21
    0x1002662e0: eor      x17, x21, x17, ror #61
    0x1002662e4: ror      x21, x21, #8
    0x1002662e8: add      x21, x21, x17
    0x1002662ec: eor      x21, x21, x1
    0x1002662f0: ror      x22, x21, #8
    0x1002662f4: eor      x17, x21, x17, ror #61
    0x1002662f8: add      x21, x22, x17
    0x1002662fc: eor      x21, x21, x6
    0x100266300: eor      x17, x21, x17, ror #61
    0x100266304: ror      x21, x21, #8
    0x100266308: add      x17, x21, x17
    0x10026630c: eor      x17, x17, x3
    0x100266310: lsr      x17, x17, x5
    0x100266314: eor      w17, w17, w4
    0x100266318: sxtb     w17, w17
    0x10026631c: cmp      w17, #0x60
    0x100266320: cset     w17, gt
    0x100266324: mov      w0, #0x5ba
    0x100266328: mul      w17, w17, w0
    0x10026632c: eor      w10, w17, w10
    0x100266330: ldr      x10, [x26, w10, sxtw #3]
    0x100266334: mov      w21, #-0xafca
## target 0x100266704
    0x100266704: b        #0x100264bc4
    0x100266708: mov      w10, #0xba3d
    0x10026670c: movk     w10, #0xf8ed, lsl #16
    0x100266710: add      w8, w10, w8
    0x100266714: add      w28, w8, #0x20
    0x100266718: adrp     x27, #0x100400000
    0x10026671c: mov      x25, #0xdfd
    0x100266720: movk     x25, #0x57f6, lsl #16
    0x100266724: movk     x25, #0x4ece, lsl #32
    0x100266728: movk     x25, #0x8307, lsl #48
    0x10026672c: b        #0x10026593c
    0x100266730: mov      w9, #0x425
    0x100266734: eor      w9, w10, w9
    0x100266738: sub      w22, w9, #0x40f
    0x10026673c: add      w20, w9, #0x9f
    0x100266740: add      w10, w28, #0x1a
    0x100266744: cmp      w8, w10
    0x100266748: cset     w8, eq
    0x10026674c: mov      w10, #0x4bb
    0x100266750: eor      w10, w20, w10
    0x100266754: add      w10, w10, w22
    0x100266758: mul      w8, w10, w8
    0x10026675c: eor      w8, w8, w9
    0x100266760: ldr      x9, [x1, w8, sxtw #3]
    0x100266764: mov      w8, #-0xa79b
    0x100266768: mov      x17, #0x7d80
    0x10026676c: braa     x9, x17
    0x100266770: mov      w8, #0x57f
    0x100266774: eor      w8, w20, w8
    0x100266778: mov      w9, #0x56
    0x10026677c: mul      w19, w8, w9
    0x100266780: mov      w8, #0x3ce
    0x100266784: ldr      w9, [x27, #0xae8]
    0x100266788: ldr      w10, [x26, #0xae0]
    0x10026678c: sub      w9, w10, w9
    0x100266790: mov      x10, #0x365d
    0x100266794: movk     x10, #0x5bfd, lsl #16
    0x100266798: movk     x10, #0x8d9c, lsl #32
    0x10026679c: movk     x10, #0xc9a, lsl #48
    0x1002667a0: eor      w9, w9, w10
    0x1002667a4: mul      w9, w9, w23
    0x1002667a8: adrp     x10, #0x1003a3000
    0x1002667ac: add      x10, x10, #0xe80  ; ptr 0x1003a3e80
    0x1002667b0: add      x10, x10, w9, uxtb
    0x1002667b4: ldrb     w10, [x10]
    0x1002667b8: mov      w11, #0xe8
    0x1002667bc: eor      w10, w10, w11
    0x1002667c0: adrp     x11, #0x1003a3000
    0x1002667c4: add      x11, x11, #0xf80  ; ptr 0x1003a3f80
    0x1002667c8: ldrb     w10, [x11, w10, uxtw]
    0x1002667cc: eor      w22, w19, w8
    0x1002667d0: eor      w8, w9, w10
    0x1002667d4: and      w8, w8, #0xff
    0x1002667d8: add      w8, w8, #0x661
    0x1002667dc: ldr      x8, [x1, w8, uxtw #3]
    0x1002667e0: mov      x1, #0x4924
    0x1002667e4: movk     x1, #0x7777, lsl #16
    0x1002667e8: movk     x1, #0x40, lsl #32
    0x1002667ec: movk     x1, #0x100, lsl #48
    0x1002667f0: mov      w0, #0x19
    0x1002667f4: mov      x17, #0xf5d9
    0x1002667f8: blraa    x8, x17
    0x1002667fc: adrp     x1, #0x1003e3000
    0x100266800: add      x1, x1, #0xfb0  ; ptr 0x1003e3fb0
    0x100266804: str      x0, [sp, #0x7f8]
    0x100266808: cmp      x0, #0
    0x10026680c: cset     w8, eq
    0x100266810: add      w9, w22, #2
    0x100266814: mul      w8, w8, w9
    0x100266818: eor      w8, w8, w20
    0x10026681c: ldr      x9, [x1, w8, sxtw #3]
    0x100266820: mov      w8, #-0xafc9
## target 0x100268a38
    0x100268a38: add      w15, w15, w9
    0x100268a3c: add      w14, w15, w14
    0x100268a40: sub      w14, w14, w16
    0x100268a44: add      w14, w14, w6
    0x100268a48: add      w9, w9, #1
    0x100268a4c: add      w10, w10, #1
    0x100268a50: b        #0x1002689d4
    0x100268a54: ldr      x8, [sp, #0x580]
    0x100268a58: mov      x19, x8
    0x100268a5c: b        #0x100269560
    0x100268a60: mov      w8, #0xe2fb
    0x100268a64: movk     w8, #0x3e2a, lsl #16
    0x100268a68: add      w8, w11, w8
    0x100268a6c: str      w13, [sp, #0x764]
    0x100268a70: adrp     x19, #0x100400000
    0x100268a74: ldr      w9, [x19, #0xae8]
    0x100268a78: ldr      w10, [x28, #0xae0]
    0x100268a7c: add      w9, w10, w9
    0x100268a80: eor      w9, w9, w20
    0x100268a84: mul      w9, w9, w24
    0x100268a88: add      x10, x21, w9, uxtb
    0x100268a8c: ldrb     w10, [x10]
    0x100268a90: eor      w10, w10, w7
    0x100268a94: ldrb     w10, [x23, w10, uxtw]
    0x100268a98: mov      w11, #0x1bef
    0x100268a9c: movk     w11, #0xc1d5, lsl #16
    0x100268aa0: and      w21, w8, w11
    0x100268aa4: eor      w8, w9, w10
    0x100268aa8: and      w8, w8, #0xff
    0x100268aac: add      w8, w8, #0x743
    0x100268ab0: ldr      x8, [x1, w8, uxtw #3]
    0x100268ab4: ldr      x23, [sp, #0x4d8]
    0x100268ab8: mov      x0, x23
    0x100268abc: mov      x1, #0
    0x100268ac0: mov      x17, #0x76e3
    0x100268ac4: blraa    x8, x17
    0x100268ac8: ldr      w8, [x23]
    0x100268acc: sub      w9, w21, #0x3c8
    0x100268ad0: lsl      w9, w8, w9
    0x100268ad4: mov      w23, #0x322e
    0x100268ad8: movk     w23, #0xc62a, lsl #16
    0x100268adc: and      w9, w9, w23
    0x100268ae0: mov      w26, #0x1917
    0x100268ae4: movk     w26, #0x6315, lsl #16
    0x100268ae8: add      w8, w8, w26
    0x100268aec: sub      w8, w8, w9
    0x100268af0: ldr      w9, [x25, #0x18]
    0x100268af4: and      w10, w23, w9, lsl #1
    0x100268af8: add      w9, w9, w26
    0x100268afc: sub      w9, w9, w10
    0x100268b00: ldr      w10, [x19, #0xae8]
    0x100268b04: ldr      w11, [x28, #0xae0]
    0x100268b08: eor      w10, w10, w20
    0x100268b0c: eor      w10, w10, w11
    0x100268b10: mul      w10, w10, w24
    0x100268b14: adrp     x11, #0x1003a3000
    0x100268b18: add      x11, x11, #0xe80  ; ptr 0x1003a3e80
    0x100268b1c: add      x11, x11, w10, uxtb
    0x100268b20: ldrb     w11, [x11]
    0x100268b24: mov      w12, #0xe8
    0x100268b28: eor      w11, w11, w12
    0x100268b2c: adrp     x12, #0x1003a3000
    0x100268b30: add      x12, x12, #0xf80  ; ptr 0x1003a3f80
    0x100268b34: ldrb     w11, [x12, w11, uxtw]
    0x100268b38: stp      w9, w8, [x25, #4]
    0x100268b3c: eor      w8, w10, w11
    0x100268b40: and      w8, w8, #0xff
    0x100268b44: add      w8, w8, #0x71f
    0x100268b48: adrp     x9, #0x1003e3000
    0x100268b4c: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x100268b50: ldr      x8, [x9, w8, uxtw #3]
    0x100268b54: mov      x17, #0xf5d9
## target 0x100268a60
    0x100268a60: mov      w8, #0xe2fb
    0x100268a64: movk     w8, #0x3e2a, lsl #16
    0x100268a68: add      w8, w11, w8
    0x100268a6c: str      w13, [sp, #0x764]
    0x100268a70: adrp     x19, #0x100400000
    0x100268a74: ldr      w9, [x19, #0xae8]
    0x100268a78: ldr      w10, [x28, #0xae0]
    0x100268a7c: add      w9, w10, w9
    0x100268a80: eor      w9, w9, w20
    0x100268a84: mul      w9, w9, w24
    0x100268a88: add      x10, x21, w9, uxtb
    0x100268a8c: ldrb     w10, [x10]
    0x100268a90: eor      w10, w10, w7
    0x100268a94: ldrb     w10, [x23, w10, uxtw]
    0x100268a98: mov      w11, #0x1bef
    0x100268a9c: movk     w11, #0xc1d5, lsl #16
    0x100268aa0: and      w21, w8, w11
    0x100268aa4: eor      w8, w9, w10
    0x100268aa8: and      w8, w8, #0xff
    0x100268aac: add      w8, w8, #0x743
    0x100268ab0: ldr      x8, [x1, w8, uxtw #3]
    0x100268ab4: ldr      x23, [sp, #0x4d8]
    0x100268ab8: mov      x0, x23
    0x100268abc: mov      x1, #0
    0x100268ac0: mov      x17, #0x76e3
    0x100268ac4: blraa    x8, x17
    0x100268ac8: ldr      w8, [x23]
    0x100268acc: sub      w9, w21, #0x3c8
    0x100268ad0: lsl      w9, w8, w9
    0x100268ad4: mov      w23, #0x322e
    0x100268ad8: movk     w23, #0xc62a, lsl #16
    0x100268adc: and      w9, w9, w23
    0x100268ae0: mov      w26, #0x1917
    0x100268ae4: movk     w26, #0x6315, lsl #16
    0x100268ae8: add      w8, w8, w26
    0x100268aec: sub      w8, w8, w9
    0x100268af0: ldr      w9, [x25, #0x18]
    0x100268af4: and      w10, w23, w9, lsl #1
    0x100268af8: add      w9, w9, w26
    0x100268afc: sub      w9, w9, w10
    0x100268b00: ldr      w10, [x19, #0xae8]
    0x100268b04: ldr      w11, [x28, #0xae0]
    0x100268b08: eor      w10, w10, w20
    0x100268b0c: eor      w10, w10, w11
    0x100268b10: mul      w10, w10, w24
    0x100268b14: adrp     x11, #0x1003a3000
    0x100268b18: add      x11, x11, #0xe80  ; ptr 0x1003a3e80
    0x100268b1c: add      x11, x11, w10, uxtb
    0x100268b20: ldrb     w11, [x11]
    0x100268b24: mov      w12, #0xe8
    0x100268b28: eor      w11, w11, w12
    0x100268b2c: adrp     x12, #0x1003a3000
    0x100268b30: add      x12, x12, #0xf80  ; ptr 0x1003a3f80
    0x100268b34: ldrb     w11, [x12, w11, uxtw]
    0x100268b38: stp      w9, w8, [x25, #4]
    0x100268b3c: eor      w8, w10, w11
    0x100268b40: and      w8, w8, #0xff
    0x100268b44: add      w8, w8, #0x71f
    0x100268b48: adrp     x9, #0x1003e3000
    0x100268b4c: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x100268b50: ldr      x8, [x9, w8, uxtw #3]
    0x100268b54: mov      x17, #0xf5d9
    0x100268b58: blraa    x8, x17
    0x100268b5c: and      w8, w23, w0, lsl #1
    0x100268b60: add      w9, w0, w26
    0x100268b64: sub      w8, w9, w8
    0x100268b68: ldr      w9, [x19, #0xae8]
    0x100268b6c: ldr      w10, [x28, #0xae0]
    0x100268b70: add      w9, w10, w9
    0x100268b74: eor      w9, w9, w20
    0x100268b78: mov      w20, #0x893d
    0x100268b7c: movk     w20, #0xda48, lsl #16
## target 0x1002691e8
    0x1002691e8: mov      x9, x26
    0x1002691ec: add      w26, w26, #1
    0x1002691f0: mov      w11, #0xb1f8
    0x1002691f4: movk     w11, #0xdfc4, lsl #16
    0x1002691f8: add      w10, w26, w11
    0x1002691fc: add      w11, w9, w11
    0x100269200: adrp     x14, #0x100400000
    0x100269204: add      x14, x14, #0xf0  ; ptr 0x1004000f0
    0x100269208: ldr      w11, [x14, w11, uxtw #2]
    0x10026920c: add      w12, w22, #2
    0x100269210: eor      w12, w11, w12
    0x100269214: eor      w11, w12, w11, lsr #30
    0x100269218: mov      w12, #0x16ca
    0x10026921c: movk     w12, #0xbab1, lsl #16
    0x100269220: mul      w12, w11, w12
    0x100269224: mov      w15, #0x8ce0
    0x100269228: movk     w15, #0xd6d2, lsl #16
    0x10026922c: and      w12, w12, w15
    0x100269230: neg      w12, w12
    0x100269234: mov      w15, #0x8b65
    0x100269238: movk     w15, #0x5d58, lsl #16
    0x10026923c: madd     w11, w11, w15, w12
    0x100269240: ldr      w12, [x14, w10, uxtw #2]
    0x100269244: mov      w15, #0x4670
    0x100269248: movk     w15, #0x6b69, lsl #16
    0x10026924c: add      w11, w11, w15
    0x100269250: mov      w15, #0x1984
    0x100269254: movk     w15, #0xfd24, lsl #16
    0x100269258: eor      w12, w12, w15
    0x10026925c: eor      w11, w12, w11
    0x100269260: sub      w11, w11, w9
    0x100269264: mov      w12, #0x9c0e
    0x100269268: movk     w12, #0x76, lsl #16
    0x10026926c: add      w12, w12, w11, lsl #1
    0x100269270: mov      w15, #0xbfe8
    0x100269274: movk     w15, #0x2c9a, lsl #16
    0x100269278: and      w12, w12, w15
    0x10026927c: sub      w11, w11, w12
    0x100269280: mov      w12, #0xadfb
    0x100269284: movk     w12, #0xb688, lsl #16
    0x100269288: add      w11, w11, w12
    0x10026928c: str      w11, [x14, w10, uxtw #2]
    0x100269290: mov      w11, #0x126f
    0x100269294: movk     w11, #0xa823, lsl #16
    0x100269298: add      w10, w8, w11
    0x10026929c: add      w11, w11, #0x3ea
    0x1002692a0: eor      w11, w10, w11
    0x1002692a4: ldr      x11, [x13, w11, sxtw #3]
    0x1002692a8: str      x11, [sp, #0xa98]
    0x1002692ac: mov      w11, #0x4a
    0x1002692b0: eor      w11, w10, w11
    0x1002692b4: str      w11, [sp, #0xaa0]
    0x1002692b8: eor      w11, w10, #7
    0x1002692bc: str      w10, [sp, #0xab0]
    0x1002692c0: str      w11, [sp, #0xac0]
    0x1002692c4: mov      w10, #0x114e
    0x1002692c8: movk     w10, #0x4b6d, lsl #16
    0x1002692cc: orr      w10, w27, w10
    0x1002692d0: mov      x12, #0xeeb1
    0x1002692d4: movk     x12, #0xb492, lsl #16
    0x1002692d8: movk     x12, #0x53d0, lsl #32
    0x1002692dc: movk     x12, #0x1e50, lsl #48
    0x1002692e0: orr      w11, w27, w12
    0x1002692e4: sub      w11, w12, w11
    0x1002692e8: add      w10, w11, w10
    0x1002692ec: mov      w11, #0x1d9e
    0x1002692f0: movk     w11, #0xdf5b, lsl #16
    0x1002692f4: eor      w10, w10, w11
    0x1002692f8: mov      w11, #0x642d
    0x1002692fc: movk     w11, #0x5ec, lsl #16
    0x100269300: mov      w12, #0x958d
    0x100269304: movk     w12, #0xc8e3, lsl #16
## target 0x10026a470
    0x10026a470: mov      x23, x0
    0x10026a474: mov      w8, #0x19c
    0x10026a478: mov      x19, x10
    0x10026a47c: eor      w8, w10, w8
    0x10026a480: mov      w9, #0x8e
    0x10026a484: mul      w24, w8, w9
    0x10026a488: sub      w8, w10, #0x119
    0x10026a48c: ldr      w9, [x27, #0xae8]
    0x10026a490: ldr      w10, [x25, #0xae0]
    0x10026a494: sub      w9, w10, w9
    0x10026a498: eor      w9, w9, w22
    0x10026a49c: mul      w9, w9, w21
    0x10026a4a0: adrp     x10, #0x1003a3000
    0x10026a4a4: add      x10, x10, #0x480  ; ptr 0x1003a3480
    0x10026a4a8: add      x10, x10, w9, uxtb
    0x10026a4ac: ldrb     w10, [x10]
    0x10026a4b0: mov      w11, #0x97
    0x10026a4b4: eor      w10, w10, w11
    0x10026a4b8: adrp     x11, #0x1003a3000
    0x10026a4bc: add      x11, x11, #0x580  ; ptr 0x1003a3580
    0x10026a4c0: ldrb     w10, [x11, w10, uxtw]
    0x10026a4c4: orr      w20, w8, #8
    0x10026a4c8: eor      w8, w9, w10
    0x10026a4cc: and      w8, w8, #0xff
    0x10026a4d0: add      w8, w8, #0x724
    0x10026a4d4: ldr      x8, [x14, w8, uxtw #3]
    0x10026a4d8: ldr      x0, [sp, #0x548]
    0x10026a4dc: mov      w1, #1
    0x10026a4e0: mov      x2, x26
    0x10026a4e4: ldr      x3, [sp, #0x570]
    0x10026a4e8: mov      x17, #0xe0b0
    0x10026a4ec: blraa    x8, x17
    0x10026a4f0: adrp     x14, #0x1003e3000
    0x10026a4f4: add      x14, x14, #0xfb0  ; ptr 0x1003e3fb0
    0x10026a4f8: mov      w8, #0x8f2c
    0x10026a4fc: movk     w8, #0x4e37, lsl #16
    0x10026a500: and      w8, w8, w0, lsl #1
    0x10026a504: sub      w8, w0, w8
    0x10026a508: mov      w9, #0xc796
    0x10026a50c: movk     w9, #0x271b, lsl #16
    0x10026a510: add      w8, w8, w9
    0x10026a514: mov      w9, #0xc2b9
    0x10026a518: movk     w9, #0x1cdc, lsl #16
    0x10026a51c: add      w9, w24, w9
    0x10026a520: ldr      w10, [sp, #0x560]
    0x10026a524: add      w9, w10, w9
    0x10026a528: str      w9, [sp, #0x4e8]
    0x10026a52c: eor      w8, w8, w26
    0x10026a530: mov      w9, #0xc70c
    0x10026a534: movk     w9, #0x271b, lsl #16
    0x10026a538: str      w20, [sp, #0x578]
    0x10026a53c: add      w9, w20, w9
    0x10026a540: cmp      w8, w9
    0x10026a544: cset     w8, eq
    0x10026a548: mov      w9, #0x3c1
    0x10026a54c: mul      w8, w8, w9
    0x10026a550: eor      w8, w8, w19
    0x10026a554: ldr      x8, [x14, w8, sxtw #3]
    0x10026a558: mov      w20, #-0xa7a3
    0x10026a55c: mov      x17, #0x407a
    0x10026a560: braa     x8, x17
    0x10026a564: mov      w8, #0x998b
    0x10026a568: movk     w8, #0x5188, lsl #16
    0x10026a56c: add      w8, w24, w8
    0x10026a570: mov      w9, #0x67bf
    0x10026a574: movk     w9, #0xae77, lsl #16
    0x10026a578: and      w8, w8, w9
    0x10026a57c: mov      w9, #0x368
    0x10026a580: eor      w10, w24, w9
    0x10026a584: mov      w9, #0xfdd4
    0x10026a588: movk     w9, #0x3feb, lsl #16
    0x10026a58c: ldr      w11, [sp, #0x560]
## target 0x10026a6f0
    0x10026a6f0: ldr      w8, [x27, #0xae8]
    0x10026a6f4: ldr      w9, [x25, #0xae0]
    0x10026a6f8: eor      w8, w8, w22
    0x10026a6fc: eor      w8, w8, w9
    0x10026a700: mul      w8, w8, w21
    0x10026a704: adrp     x9, #0x1003a3000
    0x10026a708: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x10026a70c: add      x9, x9, w8, uxtb
    0x10026a710: ldrb     w9, [x9]
    0x10026a714: mov      w10, #0x97
    0x10026a718: eor      w9, w9, w10
    0x10026a71c: adrp     x10, #0x1003a3000
    0x10026a720: add      x10, x10, #0x580  ; ptr 0x1003a3580
    0x10026a724: ldrb     w9, [x10, w9, uxtw]
    0x10026a728: ldr      w10, [sp, #0x578]
    0x10026a72c: add      w22, w10, #0x3e
    0x10026a730: eor      w8, w8, w9
    0x10026a734: and      w8, w8, #0xff
    0x10026a738: add      w8, w8, #0x784
    0x10026a73c: ldr      x8, [x14, w8, uxtw #3]
    0x10026a740: ldr      x0, [sp, #0x570]
    0x10026a744: mov      x17, #0x4c91
    0x10026a748: blraa    x8, x17
    0x10026a74c: adrp     x1, #0x1003e3000
    0x10026a750: add      x1, x1, #0xfb0  ; ptr 0x1003e3fb0
    0x10026a754: mov      x8, x20
    0x10026a758: b        #0x10027d470
    0x10026a75c: mov      w8, #0xf07
    0x10026a760: movk     w8, #0x9cf0, lsl #16
    0x10026a764: add      w8, w24, w8
    0x10026a768: ldr      w10, [x27, #0xae8]
    0x10026a76c: adrp     x11, #0x100400000
    0x10026a770: ldr      w11, [x11, #0xae0]
    0x10026a774: sub      w10, w11, w10
    0x10026a778: mov      x11, #0x365d
    0x10026a77c: movk     x11, #0x5bfd, lsl #16
    0x10026a780: movk     x11, #0x8d9c, lsl #32
    0x10026a784: movk     x11, #0xc9a, lsl #48
    0x10026a788: eor      w10, w10, w11
    0x10026a78c: mov      w11, #0x893d
    0x10026a790: movk     w11, #0xda48, lsl #16
    0x10026a794: mul      w10, w10, w11
    0x10026a798: add      x11, x20, w10, uxtb
    0x10026a79c: ldrb     w11, [x11]
    0x10026a7a0: mov      w12, #0x73
    0x10026a7a4: eor      w11, w11, w12
    0x10026a7a8: mov      w12, #0xebfb
    0x10026a7ac: movk     w12, #0x630f, lsl #16
    0x10026a7b0: ldrb     w11, [x19, w11, uxtw]
    0x10026a7b4: and      w22, w8, w12
    0x10026a7b8: eor      w8, w10, w11
    0x10026a7bc: and      w8, w8, #0xff
    0x10026a7c0: add      w8, w8, #0x6f8
    0x10026a7c4: ldr      x8, [x1, w8, uxtw #3]
    0x10026a7c8: mov      x19, x9
    0x10026a7cc: mov      x17, #0xb02
    0x10026a7d0: blraa    x8, x17
    0x10026a7d4: adrp     x1, #0x1003e3000
    0x10026a7d8: add      x1, x1, #0xfb0  ; ptr 0x1003e3fb0
    0x10026a7dc: mov      x8, x19
    0x10026a7e0: b        #0x10027d470
    0x10026a7e4: add      w20, w12, #0x1da
    0x10026a7e8: str      x9, [sp, #0x5a8]
    0x10026a7ec: str      x8, [sp, #0x7d8]
    0x10026a7f0: add      x21, sp, #0xa2c
    0x10026a7f4: ldr      x8, [sp, #0x578]
    0x10026a7f8: str      x8, [sp, #0x9d8]
    0x10026a7fc: ldr      x0, [sp, #0x490]
    0x10026a800: mov      w8, #0x5ea
    0x10026a804: eor      w19, w8, w20, lsl #1
    0x10026a808: mov      w8, #0x9413
    0x10026a80c: movk     w8, #0x3e75, lsl #16
## target 0x10026be24
    0x10026be24: sub      w20, w25, #0x15f
    0x10026be28: sub      w8, w25, #0x62e
    0x10026be2c: mov      w9, #0x34a
    0x10026be30: orr      w28, w8, w9
    0x10026be34: adrp     x8, #0x100400000
    0x10026be38: ldr      w8, [x8, #0xae8]
    0x10026be3c: adrp     x9, #0x100400000
    0x10026be40: ldr      w9, [x9, #0xae0]
    0x10026be44: sub      w8, w9, w8
    0x10026be48: mov      x9, #0x365d
    0x10026be4c: movk     x9, #0x5bfd, lsl #16
    0x10026be50: movk     x9, #0x8d9c, lsl #32
    0x10026be54: movk     x9, #0xc9a, lsl #48
    0x10026be58: eor      w8, w8, w9
    0x10026be5c: mov      w9, #0x893d
    0x10026be60: movk     w9, #0xda48, lsl #16
    0x10026be64: mul      w8, w8, w9
    0x10026be68: adrp     x9, #0x1003a3000
    0x10026be6c: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x10026be70: add      x9, x9, w8, uxtb
    0x10026be74: ldrb     w9, [x9]
    0x10026be78: mov      w10, #0xcc
    0x10026be7c: eor      w9, w9, w10
    0x10026be80: adrp     x24, #0x1003a3000
    0x10026be84: add      x24, x24, #0xb80  ; ptr 0x1003a3b80
    0x10026be88: ldrb     w9, [x24, w9, uxtw]
    0x10026be8c: ldr      x1, [x21]
    0x10026be90: eor      w8, w8, w9
    0x10026be94: and      w8, w8, #0xff
    0x10026be98: add      w8, w8, #0x797
    0x10026be9c: ldr      x8, [x26, w8, uxtw #3]
    0x10026bea0: adrp     x0, #0x10039a000
    0x10026bea4: add      x0, x0, #0xba0  ; STR 'mobileactivationd'
    0x10026bea8: mov      x17, #0xcb87
    0x10026beac: blraa    x8, x17
    0x10026beb0: mov      w8, #0xfa1c
    0x10026beb4: movk     w8, #0x5fff, lsl #16
    0x10026beb8: add      w9, w8, #0x35a
    0x10026bebc: eor      w9, w0, w9
    0x10026bec0: mov      w10, #0xfaec
    0x10026bec4: movk     w10, #0xbfff, lsl #16
    0x10026bec8: and      w10, w10, w0, lsl #1
    0x10026becc: add      w9, w10, w9
    0x10026bed0: add      w8, w28, w8
    0x10026bed4: cmp      w9, w8
    0x10026bed8: cset     w8, ne
    0x10026bedc: mov      w9, #0x6a
    0x10026bee0: mul      w8, w8, w9
    0x10026bee4: eor      w8, w8, w25
    0x10026bee8: ldr      x8, [x26, w8, uxtw #3]
    0x10026beec: mov      x17, #0xda74
    0x10026bef0: braa     x8, x17
    0x10026bef4: mov      w22, #0x3537
    0x10026bef8: movk     w22, #0xf377, lsl #16
    0x10026befc: add      w8, w28, #0x128
    0x10026bf00: mov      w9, #0x5d
    0x10026bf04: orr      w20, w8, w9
    0x10026bf08: mov      w8, #0xcc91
    0x10026bf0c: movk     w8, #0x1ae, lsl #16
    0x10026bf10: add      w8, w28, w8
    0x10026bf14: mov      w9, #0x375f
    0x10026bf18: movk     w9, #0xfe51, lsl #16
    0x10026bf1c: and      w25, w8, w9
    0x10026bf20: adrp     x8, #0x100400000
    0x10026bf24: ldr      w8, [x8, #0xae8]
    0x10026bf28: adrp     x9, #0x100400000
    0x10026bf2c: ldr      w9, [x9, #0xae0]
    0x10026bf30: sub      w8, w9, w8
    0x10026bf34: mov      x9, #0x365d
    0x10026bf38: movk     x9, #0x5bfd, lsl #16
    0x10026bf3c: movk     x9, #0x8d9c, lsl #32
    0x10026bf40: movk     x9, #0xc9a, lsl #48
## target 0x10026c0c0
    0x10026c0c0: mov      w22, #0xcf93
    0x10026c0c4: movk     w22, #0xa8be, lsl #16
    0x10026c0c8: sub      w8, w28, #0xc6
    0x10026c0cc: mov      w9, #0x102
    0x10026c0d0: orr      w25, w8, w9
    0x10026c0d4: add      w8, w28, #0x38a
    0x10026c0d8: mov      w9, #0x46
    0x10026c0dc: orr      w20, w8, w9
    0x10026c0e0: adrp     x8, #0x100400000
    0x10026c0e4: ldr      w8, [x8, #0xae8]
    0x10026c0e8: adrp     x9, #0x100400000
    0x10026c0ec: ldr      w9, [x9, #0xae0]
    0x10026c0f0: mov      x10, #0x365d
    0x10026c0f4: movk     x10, #0x5bfd, lsl #16
    0x10026c0f8: movk     x10, #0x8d9c, lsl #32
    0x10026c0fc: movk     x10, #0xc9a, lsl #48
    0x10026c100: eor      w8, w8, w10
    0x10026c104: eor      w8, w8, w9
    0x10026c108: mov      w9, #0x893d
    0x10026c10c: movk     w9, #0xda48, lsl #16
    0x10026c110: mul      w8, w8, w9
    0x10026c114: adrp     x9, #0x1003a3000
    0x10026c118: add      x9, x9, #0xe80  ; ptr 0x1003a3e80
    0x10026c11c: add      x9, x9, w8, uxtb
    0x10026c120: ldrb     w9, [x9]
    0x10026c124: mov      w23, #0x26
    0x10026c128: eor      w9, w9, w23
    0x10026c12c: adrp     x10, #0x1003a3000
    0x10026c130: add      x10, x10, #0xf80  ; ptr 0x1003a3f80
    0x10026c134: ldrb     w9, [x10, w9, uxtw]
    0x10026c138: ldr      x1, [x21]
    0x10026c13c: eor      w8, w8, w9
    0x10026c140: and      w8, w8, #0xff
    0x10026c144: add      w8, w8, #0x770
    0x10026c148: ldr      x8, [x26, w8, uxtw #3]
    0x10026c14c: adrp     x0, #0x100389000
    0x10026c150: add      x0, x0, #0x3c1  ; STR 'identityservicesd'
    0x10026c154: mov      x17, #0xcb87
    0x10026c158: blraa    x8, x17
    0x10026c15c: mov      w8, #0xbe38
    0x10026c160: movk     w8, #0xed5f, lsl #16
    0x10026c164: eor      w9, w25, w8
    0x10026c168: eor      w9, w9, w0
    0x10026c16c: mov      w10, #0x7ee6
    0x10026c170: movk     w10, #0xdabf, lsl #16
    0x10026c174: and      w10, w10, w0, lsl #1
    0x10026c178: add      w9, w10, w9
    0x10026c17c: add      w8, w8, #0x13b
    0x10026c180: cmp      w9, w8
    0x10026c184: cset     w8, eq
    0x10026c188: mov      w9, #0x49f
    0x10026c18c: eor      w9, w20, w9
    0x10026c190: mul      w8, w8, w9
    0x10026c194: eor      w8, w8, w28
    0x10026c198: ldr      x8, [x26, w8, sxtw #3]
    0x10026c19c: mov      w27, #0x588d
    0x10026c1a0: mov      x17, #0x7de1
    0x10026c1a4: braa     x8, x17
    0x10026c1a8: add      w8, w25, #0x3d7
    0x10026c1ac: mov      w9, #0x21c
    0x10026c1b0: orr      w28, w8, w9
    0x10026c1b4: sub      w20, w28, #0x25f
    0x10026c1b8: adrp     x8, #0x100400000
    0x10026c1bc: ldr      w8, [x8, #0xae8]
    0x10026c1c0: adrp     x9, #0x100400000
    0x10026c1c4: ldr      w9, [x9, #0xae0]
    0x10026c1c8: mov      x10, #0x365d
    0x10026c1cc: movk     x10, #0x5bfd, lsl #16
    0x10026c1d0: movk     x10, #0x8d9c, lsl #32
    0x10026c1d4: movk     x10, #0xc9a, lsl #48
    0x10026c1d8: eor      w8, w8, w10
    0x10026c1dc: eor      w8, w8, w9
## target 0x10026c338
    0x10026c338: mov      w9, #0xd320
    0x10026c33c: movk     w9, #0x72c, lsl #16
    0x10026c340: mov      w8, #0xd5ae
    0x10026c344: movk     w8, #0x72c, lsl #16
    0x10026c348: add      w28, w25, w8
    0x10026c34c: eor      w20, w28, w9
    0x10026c350: adrp     x8, #0x100400000
    0x10026c354: ldr      w8, [x8, #0xae8]
    0x10026c358: adrp     x9, #0x100400000
    0x10026c35c: ldr      w9, [x9, #0xae0]
    0x10026c360: add      w8, w9, w8
    0x10026c364: mov      x9, #0x365d
    0x10026c368: movk     x9, #0x5bfd, lsl #16
    0x10026c36c: movk     x9, #0x8d9c, lsl #32
    0x10026c370: movk     x9, #0xc9a, lsl #48
    0x10026c374: eor      w8, w8, w9
    0x10026c378: mov      w9, #0x893d
    0x10026c37c: movk     w9, #0xda48, lsl #16
    0x10026c380: mul      w8, w8, w9
    0x10026c384: adrp     x9, #0x1003a3000
    0x10026c388: add      x9, x9, #0xc80  ; ptr 0x1003a3c80
    0x10026c38c: add      x9, x9, w8, uxtb
    0x10026c390: ldrb     w9, [x9]
    0x10026c394: mov      w10, #0x17
    0x10026c398: eor      w9, w9, w10
    0x10026c39c: adrp     x10, #0x1003a3000
    0x10026c3a0: add      x10, x10, #0xd80  ; ptr 0x1003a3d80
    0x10026c3a4: mov      x23, x10
    0x10026c3a8: ldrb     w9, [x10, w9, uxtw]
    0x10026c3ac: ldr      x1, [x21]
    0x10026c3b0: eor      w8, w8, w9
    0x10026c3b4: and      w8, w8, #0xff
    0x10026c3b8: add      w8, w8, #0x6fb
    0x10026c3bc: ldr      x8, [x26, w8, uxtw #3]
    0x10026c3c0: adrp     x0, #0x1003a2000
    0x10026c3c4: add      x0, x0, #0x3c0  ; STR 'itunesstored'
    0x10026c3c8: mov      x17, #0xcb87
    0x10026c3cc: blraa    x8, x17
    0x10026c3d0: mov      w8, #0xbbbb
    0x10026c3d4: movk     w8, #0xfefd, lsl #16
    0x10026c3d8: eor      w9, w0, w8
    0x10026c3dc: mov      w10, #0x7297
    0x10026c3e0: movk     w10, #0xfdfb, lsl #16
    0x10026c3e4: add      w10, w20, w10
    0x10026c3e8: and      w10, w10, w0, lsl #1
    0x10026c3ec: add      w9, w10, w9
    0x10026c3f0: cmp      w9, w8
    0x10026c3f4: cset     w8, ne
    0x10026c3f8: mov      w9, #0x29
    0x10026c3fc: mul      w8, w8, w9
    0x10026c400: eor      w8, w8, w25
    0x10026c404: ldr      x8, [x26, w8, sxtw #3]
    0x10026c408: mov      x17, #0xdad5
    0x10026c40c: braa     x8, x17
    0x10026c410: mov      w27, #0xd320
    0x10026c414: movk     w27, #0x72c, lsl #16
    0x10026c418: add      w8, w27, #0x13e
    0x10026c41c: eor      w8, w28, w8
    0x10026c420: lsl      w25, w8, #1
    0x10026c424: adrp     x8, #0x100400000
    0x10026c428: ldr      w8, [x8, #0xae8]
    0x10026c42c: adrp     x9, #0x100400000
    0x10026c430: ldr      w9, [x9, #0xae0]
    0x10026c434: mov      x10, #0x365d
    0x10026c438: movk     x10, #0x5bfd, lsl #16
    0x10026c43c: movk     x10, #0x8d9c, lsl #32
    0x10026c440: movk     x10, #0xc9a, lsl #48
    0x10026c444: eor      w8, w8, w10
    0x10026c448: eor      w8, w8, w9
    0x10026c44c: mov      w9, #0x893d
    0x10026c450: movk     w9, #0xda48, lsl #16
    0x10026c454: mul      w8, w8, w9
## target 0x10026c5d4
    0x10026c5d4: mov      w8, #0x290
    0x10026c5d8: eor      w8, w28, w8
    0x10026c5dc: mov      w9, #0xb
    0x10026c5e0: mul      w25, w8, w9
    0x10026c5e4: add      w20, w28, #0x23a
    0x10026c5e8: adrp     x8, #0x100400000
    0x10026c5ec: ldr      w8, [x8, #0xae8]
    0x10026c5f0: adrp     x9, #0x100400000
    0x10026c5f4: ldr      w9, [x9, #0xae0]
    0x10026c5f8: mov      x10, #0x365d
    0x10026c5fc: movk     x10, #0x5bfd, lsl #16
    0x10026c600: movk     x10, #0x8d9c, lsl #32
    0x10026c604: movk     x10, #0xc9a, lsl #48
    0x10026c608: eor      w8, w8, w10
    0x10026c60c: eor      w8, w8, w9
    0x10026c610: mov      w9, #0x893d
    0x10026c614: movk     w9, #0xda48, lsl #16
    0x10026c618: mul      w8, w8, w9
    0x10026c61c: adrp     x9, #0x1003a3000
    0x10026c620: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x10026c624: add      x9, x9, w8, uxtb
    0x10026c628: ldrb     w9, [x9]
    0x10026c62c: mov      w10, #0x72
    0x10026c630: eor      w9, w9, w10
    0x10026c634: adrp     x10, #0x1003a3000
    0x10026c638: add      x10, x10, #0x580  ; ptr 0x1003a3580
    0x10026c63c: ldrb     w9, [x10, w9, uxtw]
    0x10026c640: ldr      x1, [x21]
    0x10026c644: eor      w8, w8, w9
    0x10026c648: and      w8, w8, #0xff
    0x10026c64c: add      w8, w8, #0x722
    0x10026c650: ldr      x8, [x26, w8, uxtw #3]
    0x10026c654: adrp     x0, #0x10037c000
    0x10026c658: add      x0, x0, #0x70  ; STR 'Fitness'
    0x10026c65c: mov      x17, #0xcb87
    0x10026c660: blraa    x8, x17
    0x10026c664: mov      w8, #0xaaf8
    0x10026c668: movk     w8, #0x179f, lsl #16
    0x10026c66c: eor      w9, w0, w8
    0x10026c670: mov      w10, #0x534b
    0x10026c674: movk     w10, #0x2f3f, lsl #16
    0x10026c678: add      w10, w28, w10
    0x10026c67c: and      w10, w10, w0, lsl #1
    0x10026c680: add      w9, w10, w9
    0x10026c684: cmp      w9, w8
    0x10026c688: cset     w8, ne
    0x10026c68c: sub      w9, w25, #0xc2
    0x10026c690: mul      w8, w8, w9
    0x10026c694: eor      w8, w8, w28
    0x10026c698: ldr      x8, [x26, w8, sxtw #3]
    0x10026c69c: mov      x17, #0x1e78
    0x10026c6a0: braa     x8, x17
    0x10026c6a4: mov      w8, #0x2d6
    0x10026c6a8: eor      w28, w25, w8
    0x10026c6ac: add      w20, w28, #0x44e
    0x10026c6b0: adrp     x8, #0x100400000
    0x10026c6b4: ldr      w8, [x8, #0xae8]
    0x10026c6b8: adrp     x9, #0x100400000
    0x10026c6bc: ldr      w9, [x9, #0xae0]
    0x10026c6c0: mov      x10, #0x365d
    0x10026c6c4: movk     x10, #0x5bfd, lsl #16
    0x10026c6c8: movk     x10, #0x8d9c, lsl #32
    0x10026c6cc: movk     x10, #0xc9a, lsl #48
    0x10026c6d0: eor      w8, w8, w10
    0x10026c6d4: eor      w8, w8, w9
    0x10026c6d8: mov      w9, #0x893d
    0x10026c6dc: movk     w9, #0xda48, lsl #16
    0x10026c6e0: mul      w8, w8, w9
    0x10026c6e4: adrp     x9, #0x1003a3000
    0x10026c6e8: add      x9, x9, #0x880  ; ptr 0x1003a3880
    0x10026c6ec: add      x9, x9, w8, uxtb
    0x10026c6f0: ldrb     w9, [x9]
## target 0x10026c910
    0x10026c910: mov      w8, #0x7636
    0x10026c914: movk     w8, #0x3079, lsl #16
    0x10026c918: add      w8, w24, w8
    0x10026c91c: mov      w9, #0x8c2
    0x10026c920: mov      w10, #0x851d
    0x10026c924: movk     w10, #0xcf86, lsl #16
    0x10026c928: orr      w9, w10, w9
    0x10026c92c: and      w20, w8, w9
    0x10026c930: adrp     x8, #0x100400000
    0x10026c934: ldr      w8, [x8, #0xae8]
    0x10026c938: adrp     x9, #0x100400000
    0x10026c93c: ldr      w9, [x9, #0xae0]
    0x10026c940: mov      x10, #0x365d
    0x10026c944: movk     x10, #0x5bfd, lsl #16
    0x10026c948: movk     x10, #0x8d9c, lsl #32
    0x10026c94c: movk     x10, #0xc9a, lsl #48
    0x10026c950: eor      w8, w8, w10
    0x10026c954: eor      w8, w8, w9
    0x10026c958: mov      w9, #0x893d
    0x10026c95c: movk     w9, #0xda48, lsl #16
    0x10026c960: mul      w8, w8, w9
    0x10026c964: adrp     x9, #0x1003a3000
    0x10026c968: add      x9, x9, #0x880  ; ptr 0x1003a3880
    0x10026c96c: add      x9, x9, w8, uxtb
    0x10026c970: ldrb     w9, [x9]
    0x10026c974: mov      w10, #0xb4
    0x10026c978: eor      w9, w9, w10
    0x10026c97c: adrp     x10, #0x1003a3000
    0x10026c980: add      x10, x10, #0x980  ; ptr 0x1003a3980
    0x10026c984: ldrb     w9, [x10, w9, uxtw]
    0x10026c988: ldr      x1, [x21]
    0x10026c98c: eor      w8, w8, w9
    0x10026c990: and      w8, w8, #0xff
    0x10026c994: add      w8, w8, #0x77d
    0x10026c998: ldr      x8, [x26, w8, uxtw #3]
    0x10026c99c: adrp     x0, #0x10039d000
    0x10026c9a0: add      x0, x0, #0x147  ; STR 'ProvenanceCombo'
    0x10026c9a4: mov      x17, #0xcb87
    0x10026c9a8: blraa    x8, x17
    0x10026c9ac: mov      w8, #0xcbe5
    0x10026c9b0: movk     w8, #0x678b, lsl #16
    0x10026c9b4: add      w8, w8, #0x3f1
    0x10026c9b8: eor      w9, w0, w8
    0x10026c9bc: mov      w10, #0x9fac
    0x10026c9c0: movk     w10, #0xcf17, lsl #16
    0x10026c9c4: and      w10, w10, w0, lsl #1
    0x10026c9c8: add      w9, w10, w9
    0x10026c9cc: cmp      w9, w8
    0x10026c9d0: cset     w8, eq
    0x10026c9d4: sub      w9, w20, #0x3b7
    0x10026c9d8: mul      w8, w8, w9
    0x10026c9dc: eor      w8, w8, w24
    0x10026c9e0: ldr      x8, [x26, w8, sxtw #3]
    0x10026c9e4: mov      w0, #-0xa796
    0x10026c9e8: mov      x17, #0x2729
    0x10026c9ec: braa     x8, x17
    0x10026c9f0: sub      w24, w20, #0x116
    0x10026c9f4: adrp     x8, #0x100400000
    0x10026c9f8: ldr      w8, [x8, #0xae8]
    0x10026c9fc: adrp     x9, #0x100400000
    0x10026ca00: ldr      w9, [x9, #0xae0]
    0x10026ca04: sub      w8, w9, w8
    0x10026ca08: mov      x9, #0x365d
    0x10026ca0c: movk     x9, #0x5bfd, lsl #16
    0x10026ca10: movk     x9, #0x8d9c, lsl #32
    0x10026ca14: movk     x9, #0xc9a, lsl #48
    0x10026ca18: eor      w8, w8, w9
    0x10026ca1c: mov      w9, #0x893d
    0x10026ca20: movk     w9, #0xda48, lsl #16
    0x10026ca24: mul      w8, w8, w9
    0x10026ca28: adrp     x9, #0x1003a3000
    0x10026ca2c: add      x9, x9, #0x680  ; ptr 0x1003a3680
## target 0x10026c9f0
    0x10026c9f0: sub      w24, w20, #0x116
    0x10026c9f4: adrp     x8, #0x100400000
    0x10026c9f8: ldr      w8, [x8, #0xae8]
    0x10026c9fc: adrp     x9, #0x100400000
    0x10026ca00: ldr      w9, [x9, #0xae0]
    0x10026ca04: sub      w8, w9, w8
    0x10026ca08: mov      x9, #0x365d
    0x10026ca0c: movk     x9, #0x5bfd, lsl #16
    0x10026ca10: movk     x9, #0x8d9c, lsl #32
    0x10026ca14: movk     x9, #0xc9a, lsl #48
    0x10026ca18: eor      w8, w8, w9
    0x10026ca1c: mov      w9, #0x893d
    0x10026ca20: movk     w9, #0xda48, lsl #16
    0x10026ca24: mul      w8, w8, w9
    0x10026ca28: adrp     x9, #0x1003a3000
    0x10026ca2c: add      x9, x9, #0x680  ; ptr 0x1003a3680
    0x10026ca30: add      x9, x9, w8, uxtb
    0x10026ca34: ldrb     w9, [x9]
    0x10026ca38: mov      w10, #0x17
    0x10026ca3c: eor      w9, w9, w10
    0x10026ca40: adrp     x10, #0x1003a3000
    0x10026ca44: add      x10, x10, #0x780  ; ptr 0x1003a3780
    0x10026ca48: ldrb     w9, [x10, w9, uxtw]
    0x10026ca4c: add      w23, w20, #0x21
    0x10026ca50: eor      w8, w8, w9
    0x10026ca54: and      w8, w8, #0xff
    0x10026ca58: add      w8, w8, #0x688
    0x10026ca5c: ldr      x8, [x26, w8, uxtw #3]
    0x10026ca60: mov      x1, #0x18f
    0x10026ca64: movk     x1, #0x1ea5, lsl #16
    0x10026ca68: movk     x1, #0x40, lsl #32
    0x10026ca6c: movk     x1, #0x103, lsl #48
    0x10026ca70: mov      w0, #0x98
    0x10026ca74: mov      x17, #0xf5d9
    0x10026ca78: blraa    x8, x17
    0x10026ca7c: mov      x21, x0
    0x10026ca80: str      x0, [sp, #0x658]
    0x10026ca84: cmp      x0, #0
    0x10026ca88: cset     w8, ne
    0x10026ca8c: eor      w9, w23, w24
    0x10026ca90: mov      w10, #0x6fd
    0x10026ca94: eor      w9, w9, w10
    0x10026ca98: mul      w8, w8, w9
    0x10026ca9c: eor      w8, w8, w20
    0x10026caa0: ldr      x8, [x26, w8, sxtw #3]
    0x10026caa4: mov      w0, #-0xa42c
    0x10026caa8: mov      x17, #0xfe8a
    0x10026caac: braa     x8, x17
    0x10026cab0: mov      w12, #0xa57b
    0x10026cab4: movk     w12, #0xc251, lsl #16
    0x10026cab8: mov      w8, #0x86ff
    0x10026cabc: movk     w8, #0x68e2, lsl #16
    0x10026cac0: add      w10, w23, w8
    0x10026cac4: add      w8, w8, #0x137
    0x10026cac8: eor      w9, w10, w8
    0x10026cacc: mov      w8, #0x7670
    0x10026cad0: movk     w8, #0x971d, lsl #16
    0x10026cad4: and      w8, w10, w8
    0x10026cad8: mov      w10, #0xb60c
    0x10026cadc: movk     w10, #0x7923, lsl #16
    0x10026cae0: sub      w10, w10, #2
    0x10026cae4: str      w10, [x21]
    0x10026cae8: str      xzr, [x21, #0x30]
    0x10026caec: mov      w10, #0xe4b
    0x10026caf0: movk     w10, #0x8e7f, lsl #16
    0x10026caf4: str      w10, [x21, #0x38]
    0x10026caf8: mov      x10, #0xd54b
    0x10026cafc: movk     x10, #0x9922, lsl #16
    0x10026cb00: movk     x10, #0xecfb, lsl #32
    0x10026cb04: movk     x10, #0x11c4, lsl #48
    0x10026cb08: str      x10, [x21, #0x40]
    0x10026cb0c: mov      w10, #0x7c8c
## target 0x10026cdb4
    0x10026cdb4: add      w8, w19, #0x208
    0x10026cdb8: add      w9, w19, #0x38e
    0x10026cdbc: mov      w10, #0x149
    0x10026cdc0: orr      w24, w8, w10
    0x10026cdc4: ldr      x8, [sp, #0x540]
    0x10026cdc8: add      x8, x8, #5
    0x10026cdcc: sub      x10, x29, #0xb8
    0x10026cdd0: mov      w11, #0xb3da
    0x10026cdd4: movk     w11, #0x68fd, lsl #16
    0x10026cdd8: bic      w11, w11, w10
    0x10026cddc: mov      w12, #0xb3db
    0x10026cde0: movk     w12, #0x68fd, lsl #16
    0x10026cde4: orn      w10, w12, w10
    0x10026cde8: sub      w10, w11, w10
    0x10026cdec: mov      w11, #0x2723
    0x10026cdf0: movk     w11, #0xe503, lsl #16
    0x10026cdf4: eor      w10, w10, w11
    0x10026cdf8: mov      w11, #0x2a0f
    0x10026cdfc: movk     w11, #0xde0d, lsl #16
    0x10026ce00: mul      w10, w10, w11
    0x10026ce04: mov      w11, #0xd46f
    0x10026ce08: movk     w11, #0x3754, lsl #16
    0x10026ce0c: add      w11, w10, w11
    0x10026ce10: add      w11, w11, w20
    0x10026ce14: stur     x8, [x29, #-0xb8]
    0x10026ce18: add      w8, w10, w19
    0x10026ce1c: add      w8, w8, #0x2fa
    0x10026ce20: stp      w11, w8, [x29, #-0xb0]
    0x10026ce24: adrp     x8, #0x100400000
    0x10026ce28: ldr      x8, [x8, #0xad8]
    0x10026ce2c: str      x8, [sp, #0xcb8]
    0x10026ce30: adrp     x8, #0x100400000
    0x10026ce34: ldr      w8, [x8, #0xae8]
    0x10026ce38: adrp     x10, #0x100400000
    0x10026ce3c: ldr      w10, [x10, #0xae0]
    0x10026ce40: add      w8, w10, w8
    0x10026ce44: mov      x10, #0x365d
    0x10026ce48: movk     x10, #0x5bfd, lsl #16
    0x10026ce4c: movk     x10, #0x8d9c, lsl #32
    0x10026ce50: movk     x10, #0xc9a, lsl #48
    0x10026ce54: eor      w8, w8, w10
    0x10026ce58: mov      w10, #0x893d
    0x10026ce5c: movk     w10, #0xda48, lsl #16
    0x10026ce60: mul      w8, w8, w10
    0x10026ce64: adrp     x21, #0x1003a3000
    0x10026ce68: add      x21, x21, #0xc80  ; ptr 0x1003a3c80
    0x10026ce6c: add      x10, x21, w8, uxtb
    0x10026ce70: ldrb     w10, [x10]
    0x10026ce74: mov      w11, #0xfd
    0x10026ce78: eor      w10, w10, w11
    0x10026ce7c: adrp     x23, #0x1003a3000
    0x10026ce80: add      x23, x23, #0xd80  ; ptr 0x1003a3d80
    0x10026ce84: ldrb     w10, [x23, w10, uxtw]
    0x10026ce88: orr      w25, w9, #0x1e0
    0x10026ce8c: eor      w8, w8, w10
    0x10026ce90: and      w8, w8, #0xff
    0x10026ce94: add      w8, w8, #0x74f
    0x10026ce98: ldr      x8, [x28, w8, uxtw #3]
    0x10026ce9c: sub      x0, x29, #0xb8
    0x10026cea0: add      x1, sp, #0xcb8
    0x10026cea4: mov      x17, #0xe2c4
    0x10026cea8: blraa    x8, x17
    0x10026ceac: mov      x8, sp
    0x10026ceb0: ldr      x9, [sp, #0xcb8]
    0x10026ceb4: add      x8, x8, x9
    0x10026ceb8: mov      sp, x8
    0x10026cebc: ldur     w0, [x29, #-0xa8]
    0x10026cec0: cmp      w0, #0
    0x10026cec4: cset     w8, eq
    0x10026cec8: add      w9, w24, w25
    0x10026cecc: sub      w9, w9, #0x92a
    0x10026ced0: mul      w8, w8, w9
## target 0x10026cf2c
    0x10026cf2c: mov      w8, #0x34f0
    0x10026cf30: movk     w8, #0x5ec1, lsl #16
    0x10026cf34: add      w10, w20, w8
    0x10026cf38: sub      w9, w25, #0x2d4
    0x10026cf3c: mov      w8, #0xdbd1
    0x10026cf40: movk     w8, #0x5b05, lsl #16
    0x10026cf44: add      w8, w9, w8
    0x10026cf48: mov      w11, #0x25fe
    0x10026cf4c: movk     w11, #0xa4fa, lsl #16
    0x10026cf50: and      w8, w8, w11
    0x10026cf54: mov      w11, #0x30d9
    0x10026cf58: movk     w11, #0x5d87, lsl #16
    0x10026cf5c: cmp      w10, w11
    0x10026cf60: mov      x10, #0x100000000
    0x10026cf64: csel     x10, x10, xzr, lo
    0x10026cf68: add      x10, x10, w20, sxtw
    0x10026cf6c: mov      x11, #0x67ac
    0x10026cf70: movk     x11, #0xdd35, lsl #16
    0x10026cf74: movk     x11, #0xe07b, lsl #32
    0x10026cf78: movk     x11, #0x42d6, lsl #48
    0x10026cf7c: mov      x12, #0x9c6b
    0x10026cf80: movk     x12, #0x2404, lsl #16
    0x10026cf84: movk     x12, #0x1f84, lsl #32
    0x10026cf88: movk     x12, #0xbd29, lsl #48
    0x10026cf8c: add      x11, x11, x12
    0x10026cf90: add      x10, x10, x11
    0x10026cf94: ldr      x14, [sp, #0x540]
    0x10026cf98: ldrb     w11, [x14, x10]
    0x10026cf9c: lsl      w12, w11, #1
    0x10026cfa0: and      w12, w12, #0xeeeeeeee
    0x10026cfa4: sub      w11, w11, w12
    0x10026cfa8: mov      w12, #-0x8f4
    0x10026cfac: eor      w12, w9, w12
    0x10026cfb0: add      w12, w8, w12
    0x10026cfb4: add      w11, w12, w11, lsl #8
    0x10026cfb8: sub      w11, w11, #0x200
    0x10026cfbc: mov      w12, #-0x900
    0x10026cfc0: eor      w11, w11, w12
    0x10026cfc4: mov      w12, #-0x6401
    0x10026cfc8: orn      w12, w12, w11, lsl #1
    0x10026cfcc: mov      w13, #0x3285
    0x10026cfd0: add      w11, w11, w13
    0x10026cfd4: add      w11, w11, w12
    0x10026cfd8: add      x10, x10, #1
    0x10026cfdc: ldrb     w10, [x14, x10]
    0x10026cfe0: mov      w12, #0x1d2
    0x10026cfe4: and      w12, w12, w10, lsl #1
    0x10026cfe8: sub      w10, w10, w12
    0x10026cfec: mov      w12, #0x3ae9
    0x10026cff0: add      w10, w10, w12
    0x10026cff4: mov      w13, #0x3284
    0x10026cff8: eor      w11, w11, w13
    0x10026cffc: eor      w10, w10, w12
    0x10026d000: orr      w10, w11, w10
    0x10026d004: mov      w11, #0x8896
    0x10026d008: and      w11, w11, w10, lsl #1
    0x10026d00c: sub      w10, w10, w11
    0x10026d010: mov      w11, #0x444b
    0x10026d014: add      w10, w10, w11
    0x10026d018: eor      w10, w10, w11
    0x10026d01c: and      w11, w10, #0xffff
    0x10026d020: mov      w12, #0xefe4
    0x10026d024: movk     w12, #0xf57f, lsl #16
    0x10026d028: eor      w11, w11, w12
    0x10026d02c: mov      w12, #0xd336
    0x10026d030: movk     w12, #1, lsl #16
    0x10026d034: add      w12, w12, #0xc92
    0x10026d038: and      w10, w12, w10, lsl #1
    0x10026d03c: add      w19, w10, w11
    0x10026d040: mov      w10, #0x49d9
    0x10026d044: movk     w10, #0xbe97, lsl #16
    0x10026d048: add      w10, w22, w10
## target 0x10026d1bc
    0x10026d1bc: sub      w11, w10, w26
    0x10026d1c0: sub      w12, w11, #0xa
    0x10026d1c4: sub      w11, w9, w10
    0x10026d1c8: eor      w13, w10, w9
    0x10026d1cc: bic      w11, w11, w13
    0x10026d1d0: and      w13, w9, w13
    0x10026d1d4: orr      w11, w13, w11
    0x10026d1d8: lsr      w11, w11, #0x1f
    0x10026d1dc: add      w13, w26, #0x3cd
    0x10026d1e0: eor      w13, w10, w13
    0x10026d1e4: eor      w14, w12, w16
    0x10026d1e8: mul      w11, w11, w14
    0x10026d1ec: eor      w11, w13, w11
    0x10026d1f0: ldr      x11, [x5, w11, sxtw #3]
    0x10026d1f4: mov      x17, #0x7d80
    0x10026d1f8: braa     x11, x17
    0x10026d1fc: add      w10, w23, w10
    0x10026d200: add      w10, w10, #0x7d
    0x10026d204: orr      w27, w10, #3
    0x10026d208: add      w10, w27, w0
    0x10026d20c: and      w10, w10, w1
    0x10026d210: add      w11, w26, #0x8a
    0x10026d214: cmp      w9, w11
    0x10026d218: cset     w9, ge
    0x10026d21c: add      w11, w24, #0x217
    0x10026d220: eor      w11, w10, w11
    0x10026d224: mul      w9, w11, w9
    0x10026d228: orr      w9, w9, w27
    0x10026d22c: ldr      x9, [x5, w9, sxtw #3]
    0x10026d230: mov      x17, #0x6490
    0x10026d234: braa     x9, x17
    0x10026d238: b        #0x10026d330
    0x10026d23c: add      w11, w12, #0x1c
    0x10026d240: add      w10, w24, #0x28a
    0x10026d244: eor      w10, w12, w10
    0x10026d248: eor      w13, w11, w26
    0x10026d24c: cmp      w9, w13
    0x10026d250: cset     w9, eq
    0x10026d254: eor      w13, w10, w24
    0x10026d258: mul      w9, w9, w13
    0x10026d25c: eor      w9, w9, w12
    0x10026d260: ldr      x9, [x5, w9, sxtw #3]
    0x10026d264: mov      x17, #0x6490
    0x10026d268: braa     x9, x17
    0x10026d26c: adrp     x8, #0x100400000
    0x10026d270: ldr      w8, [x8, #0xae8]
    0x10026d274: adrp     x9, #0x100400000
    0x10026d278: ldr      w9, [x9, #0xae0]
    0x10026d27c: add      w8, w9, w8
    0x10026d280: mov      x9, #0x365d
    0x10026d284: movk     x9, #0x5bfd, lsl #16
    0x10026d288: movk     x9, #0x8d9c, lsl #32
    0x10026d28c: movk     x9, #0xc9a, lsl #48
    0x10026d290: eor      w8, w8, w9
    0x10026d294: mov      w9, #0x893d
    0x10026d298: movk     w9, #0xda48, lsl #16
    0x10026d29c: mul      w8, w8, w9
    0x10026d2a0: adrp     x9, #0x1003a3000
    0x10026d2a4: add      x9, x9, #0xc80  ; ptr 0x1003a3c80
    0x10026d2a8: add      x9, x9, w8, uxtb
    0x10026d2ac: ldrb     w9, [x9]
    0x10026d2b0: mov      w10, #0xfd
    0x10026d2b4: eor      w9, w9, w10
    0x10026d2b8: adrp     x10, #0x1003a3000
    0x10026d2bc: add      x10, x10, #0xd80  ; ptr 0x1003a3d80
    0x10026d2c0: ldrb     w9, [x10, w9, uxtw]
    0x10026d2c4: sub      w27, w11, #0x1c
    0x10026d2c8: eor      w8, w8, w9
    0x10026d2cc: and      w8, w8, #0xff
    0x10026d2d0: add      w8, w8, #0x77a
    0x10026d2d4: ldr      x8, [x5, w8, uxtw #3]
    0x10026d2d8: mov      x17, #0xf5d9
## target 0x10026e78c
    0x10026e78c: mov      x23, x0
    0x10026e790: mov      w10, #0x893d
    0x10026e794: movk     w10, #0xda48, lsl #16
    0x10026e798: sub      w24, w20, #0x7a
    0x10026e79c: ldr      x19, [sp, #0x800]
    0x10026e7a0: ldr      w8, [x27, #0xae8]
    0x10026e7a4: ldr      w9, [x28, #0xae0]
    0x10026e7a8: eor      w8, w8, w25
    0x10026e7ac: eor      w8, w8, w9
    0x10026e7b0: mul      w8, w8, w10
    0x10026e7b4: adrp     x9, #0x1003a3000
    0x10026e7b8: add      x9, x9, #0x880  ; ptr 0x1003a3880
    0x10026e7bc: add      x9, x9, w8, uxtb
    0x10026e7c0: ldrb     w9, [x9]
    0x10026e7c4: mov      w10, #0xb4
    0x10026e7c8: eor      w9, w9, w10
    0x10026e7cc: adrp     x10, #0x1003a3000
    0x10026e7d0: add      x10, x10, #0x980  ; ptr 0x1003a3980
    0x10026e7d4: ldrb     w9, [x10, w9, uxtw]
    0x10026e7d8: add      x22, x19, #0x10
    0x10026e7dc: eor      w8, w8, w9
    0x10026e7e0: and      w8, w8, #0xff
    0x10026e7e4: add      w8, w8, #0x788
    0x10026e7e8: ldr      x8, [x5, w8, uxtw #3]
    0x10026e7ec: adrp     x0, #0x1003a4000
    0x10026e7f0: add      x0, x0, #0x1c0  ; ptr 0x1003a41c0
    0x10026e7f4: mov      x1, x22
    0x10026e7f8: mov      w2, #0x10
    0x10026e7fc: mov      x17, #0xb02
    0x10026e800: blraa    x8, x17
    0x10026e804: adrp     x5, #0x1003e3000
    0x10026e808: add      x5, x5, #0xfb0  ; ptr 0x1003e3fb0
    0x10026e80c: ldrb     w8, [x21, #4]
    0x10026e810: and      w9, w8, #0x7f
    0x10026e814: eor      w9, w9, #0xfffffff7
    0x10026e818: and      w8, w8, #0x7c
    0x10026e81c: eor      w8, w24, w8
    0x10026e820: eor      w8, w8, #0x1f
    0x10026e824: mov      w10, #0xe9
    0x10026e828: eor      w8, w10, w8, lsl #1
    0x10026e82c: add      w8, w9, w8
    0x10026e830: add      w8, w8, #0x7d
    0x10026e834: eor      w8, w8, #0x7c
    0x10026e838: strb     w8, [x23]
    0x10026e83c: ldrb     w8, [x21, #0xc]
    0x10026e840: eor      w8, w8, #0x66666666
    0x10026e844: strb     w8, [x23, #1]
    0x10026e848: ldrb     w8, [x21, #0xd]
    0x10026e84c: eor      w8, w8, #0x66666666
    0x10026e850: strb     w8, [x23, #2]
    0x10026e854: ldrb     w8, [x21, #0xe]
    0x10026e858: eor      w8, w8, #0x66666666
    0x10026e85c: strb     w8, [x23, #3]
    0x10026e860: ldrb     w8, [x21, #0xf]
    0x10026e864: eor      w8, w8, #0x66666666
    0x10026e868: strb     w8, [x23, #4]
    0x10026e86c: ldrb     w8, [x21, #0x10]
    0x10026e870: eor      w8, w8, #0x66666666
    0x10026e874: strb     w8, [x23, #5]
    0x10026e878: ldrb     w8, [x21, #0x11]
    0x10026e87c: eor      w8, w8, #0x66666666
    0x10026e880: strb     w8, [x23, #6]
    0x10026e884: ldrb     w8, [x21, #0x12]
    0x10026e888: eor      w8, w8, #0x66666666
    0x10026e88c: strb     w8, [x23, #7]
    0x10026e890: ldrb     w8, [x21, #0x13]
    0x10026e894: eor      w8, w8, #0x66666666
    0x10026e898: strb     w8, [x23, #8]
    0x10026e89c: ldrb     w8, [x21, #0x14]
    0x10026e8a0: eor      w8, w8, #0x66666666
    0x10026e8a4: strb     w8, [x23, #9]
    0x10026e8a8: ldrb     w8, [x21, #0x15]
## target 0x10026eb30
    0x10026eb30: ldr      w8, [x27, #0xae8]
    0x10026eb34: ldr      w9, [x28, #0xae0]
    0x10026eb38: sub      w8, w9, w8
    0x10026eb3c: eor      w8, w8, w25
    0x10026eb40: mul      w8, w8, w24
    0x10026eb44: adrp     x9, #0x1003a3000
    0x10026eb48: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x10026eb4c: add      x9, x9, w8, uxtb
    0x10026eb50: ldrb     w9, [x9]
    0x10026eb54: mov      w10, #0x97
    0x10026eb58: eor      w9, w9, w10
    0x10026eb5c: adrp     x10, #0x1003a3000
    0x10026eb60: add      x10, x10, #0x580  ; ptr 0x1003a3580
    0x10026eb64: ldrb     w9, [x10, w9, uxtw]
    0x10026eb68: ldr      x0, [sp, #0x658]
    0x10026eb6c: eor      w8, w8, w9
    0x10026eb70: and      w8, w8, #0xff
    0x10026eb74: add      w8, w8, #0x760
    0x10026eb78: ldr      x8, [x5, w8, uxtw #3]
    0x10026eb7c: mov      x17, #0xb02
    0x10026eb80: blraa    x8, x17
    0x10026eb84: mov      x0, x19
    0x10026eb88: ldr      x8, [sp, #0x550]
    0x10026eb8c: str      w0, [x8, #0x30]
    0x10026eb90: ldur     x8, [x29, #-0x68]
    0x10026eb94: adrp     x9, #0x1003fb000
    0x10026eb98: ldr      x9, [x9, #0x4a8]
    0x10026eb9c: ldr      x9, [x9]
    0x10026eba0: cmp      x9, x8
    0x10026eba4: b.ne     #0x100279da4
    0x10026eba8: add      sp, sp, #1, lsl #12
    0x10026ebac: add      sp, sp, #0x870
    0x10026ebb0: ldp      x29, x30, [sp, #0x50]
    0x10026ebb4: ldp      x20, x19, [sp, #0x40]
    0x10026ebb8: ldp      x22, x21, [sp, #0x30]
    0x10026ebbc: ldp      x24, x23, [sp, #0x20]
    0x10026ebc0: ldp      x26, x25, [sp, #0x10]
    0x10026ebc4: ldp      x28, x27, [sp], #0x60
    0x10026ebc8: retab    
    0x10026ebcc: mov      w11, #0x160
    0x10026ebd0: eor      w12, w24, w11
    0x10026ebd4: sub      w11, w24, #0xca
    0x10026ebd8: cmp      x16, #0
    0x10026ebdc: ccmp     x9, #0, #4, ne
    0x10026ebe0: cset     w9, eq
    0x10026ebe4: eor      w13, w12, w11
    0x10026ebe8: mov      w14, #0x90
    0x10026ebec: eor      w13, w13, w14
    0x10026ebf0: mul      w9, w13, w9
    0x10026ebf4: eor      w9, w9, w24
    0x10026ebf8: ldr      x9, [x5, w9, sxtw #3]
    0x10026ebfc: mov      x3, x22
    0x10026ec00: mov      x17, #0x3e66
    0x10026ec04: braa     x9, x17
    0x10026ec08: str      x16, [sp, #0x560]
    0x10026ec0c: mov      x8, #0
    0x10026ec10: mov      w13, #0xc1bf
    0x10026ec14: movk     w13, #0xf089, lsl #16
    0x10026ec18: sub      w1, w11, #0x23
    0x10026ec1c: str      xzr, [sp, #0xb38]
    0x10026ec20: str      xzr, [sp, #0xb48]
    0x10026ec24: str      xzr, [sp, #0xb28]
    0x10026ec28: mov      w9, #0x6e
    0x10026ec2c: ldrb     w10, [x3, #3]
    0x10026ec30: adrp     x0, #0x100384000
    0x10026ec34: add      x0, x0, #0x6f0  ; ptr 0x1003846f0
    0x10026ec38: eor      x9, x10, x9
    0x10026ec3c: ldrb     w9, [x0, x9]
    0x10026ec40: str      w9, [sp, #0x4c8]
    0x10026ec44: ldrb     w2, [x3, #8]
    0x10026ec48: mov      w9, #0x42dc
    0x10026ec4c: movk     w9, #0xbc4a, lsl #16
## target 0x10026eb88
    0x10026eb88: ldr      x8, [sp, #0x550]
    0x10026eb8c: str      w0, [x8, #0x30]
    0x10026eb90: ldur     x8, [x29, #-0x68]
    0x10026eb94: adrp     x9, #0x1003fb000
    0x10026eb98: ldr      x9, [x9, #0x4a8]
    0x10026eb9c: ldr      x9, [x9]
    0x10026eba0: cmp      x9, x8
    0x10026eba4: b.ne     #0x100279da4
    0x10026eba8: add      sp, sp, #1, lsl #12
    0x10026ebac: add      sp, sp, #0x870
    0x10026ebb0: ldp      x29, x30, [sp, #0x50]
    0x10026ebb4: ldp      x20, x19, [sp, #0x40]
    0x10026ebb8: ldp      x22, x21, [sp, #0x30]
    0x10026ebbc: ldp      x24, x23, [sp, #0x20]
    0x10026ebc0: ldp      x26, x25, [sp, #0x10]
    0x10026ebc4: ldp      x28, x27, [sp], #0x60
    0x10026ebc8: retab    
    0x10026ebcc: mov      w11, #0x160
    0x10026ebd0: eor      w12, w24, w11
    0x10026ebd4: sub      w11, w24, #0xca
    0x10026ebd8: cmp      x16, #0
    0x10026ebdc: ccmp     x9, #0, #4, ne
    0x10026ebe0: cset     w9, eq
    0x10026ebe4: eor      w13, w12, w11
    0x10026ebe8: mov      w14, #0x90
    0x10026ebec: eor      w13, w13, w14
    0x10026ebf0: mul      w9, w13, w9
    0x10026ebf4: eor      w9, w9, w24
    0x10026ebf8: ldr      x9, [x5, w9, sxtw #3]
    0x10026ebfc: mov      x3, x22
    0x10026ec00: mov      x17, #0x3e66
    0x10026ec04: braa     x9, x17
    0x10026ec08: str      x16, [sp, #0x560]
    0x10026ec0c: mov      x8, #0
    0x10026ec10: mov      w13, #0xc1bf
    0x10026ec14: movk     w13, #0xf089, lsl #16
    0x10026ec18: sub      w1, w11, #0x23
    0x10026ec1c: str      xzr, [sp, #0xb38]
    0x10026ec20: str      xzr, [sp, #0xb48]
    0x10026ec24: str      xzr, [sp, #0xb28]
    0x10026ec28: mov      w9, #0x6e
    0x10026ec2c: ldrb     w10, [x3, #3]
    0x10026ec30: adrp     x0, #0x100384000
    0x10026ec34: add      x0, x0, #0x6f0  ; ptr 0x1003846f0
    0x10026ec38: eor      x9, x10, x9
    0x10026ec3c: ldrb     w9, [x0, x9]
    0x10026ec40: str      w9, [sp, #0x4c8]
    0x10026ec44: ldrb     w2, [x3, #8]
    0x10026ec48: mov      w9, #0x42dc
    0x10026ec4c: movk     w9, #0xbc4a, lsl #16
    0x10026ec50: add      w10, w11, #7
    0x10026ec54: adrp     x16, #0x1003a2000
    0x10026ec58: add      x16, x16, #0xd30  ; ptr 0x1003a2d30
    0x10026ec5c: ldrb     w14, [x3, #0xc]
    0x10026ec60: ldrb     w11, [x3, #1]
    0x10026ec64: mov      w12, #0xd2
    0x10026ec68: str      x14, [sp, #0x488]
    0x10026ec6c: eor      x12, x14, x12
    0x10026ec70: ldrb     w12, [x16, x12]
    0x10026ec74: str      w12, [sp, #0x480]
    0x10026ec78: mov      w12, #0xc8
    0x10026ec7c: ldrb     w14, [x3, #5]
    0x10026ec80: adrp     x15, #0x10039f000
    0x10026ec84: add      x15, x15, #0x7b0  ; ptr 0x10039f7b0
    0x10026ec88: eor      x11, x11, x12
    0x10026ec8c: ldrb     w11, [x15, x11]
    0x10026ec90: str      w11, [sp, #0x4d0]
    0x10026ec94: ldrb     w12, [x3]
    0x10026ec98: mov      w11, #0xcc
    0x10026ec9c: eor      x11, x14, x11
    0x10026eca0: ldrb     w11, [x15, x11]
    0x10026eca4: str      w11, [sp, #0x4d8]
## target 0x100275444
    0x100275444: str      x21, [sp, #0x570]
    0x100275448: add      w19, w16, #0x33d
    0x10027544c: mov      w8, #0x569
    0x100275450: eor      w11, w19, w8
    0x100275454: adrp     x21, #0x100400000
    0x100275458: ldr      w8, [x21, #0xae8]
    0x10027545c: ldr      w9, [x28, #0xae0]
    0x100275460: sub      w8, w9, w8
    0x100275464: mov      x28, #0x365d
    0x100275468: movk     x28, #0x5bfd, lsl #16
    0x10027546c: movk     x28, #0x8d9c, lsl #32
    0x100275470: movk     x28, #0xc9a, lsl #48
    0x100275474: eor      w8, w8, w28
    0x100275478: mov      w26, #0x893d
    0x10027547c: movk     w26, #0xda48, lsl #16
    0x100275480: mul      w8, w8, w26
    0x100275484: adrp     x9, #0x1003a3000
    0x100275488: add      x9, x9, #0x680  ; ptr 0x1003a3680
    0x10027548c: add      x9, x9, w8, uxtb
    0x100275490: ldrb     w9, [x9]
    0x100275494: mov      w10, #0x43
    0x100275498: eor      w9, w9, w10
    0x10027549c: adrp     x10, #0x1003a3000
    0x1002754a0: add      x10, x10, #0x780  ; ptr 0x1003a3780
    0x1002754a4: ldrb     w9, [x10, w9, uxtw]
    0x1002754a8: str      w11, [sp, #0x578]
    0x1002754ac: add      w27, w11, #0x9a
    0x1002754b0: eor      w8, w8, w9
    0x1002754b4: and      w8, w8, #0xff
    0x1002754b8: add      w8, w8, #0x6e3
    0x1002754bc: adrp     x20, #0x1003e3000
    0x1002754c0: add      x20, x20, #0xfb0  ; ptr 0x1003e3fb0
    0x1002754c4: ldr      x8, [x20, w8, uxtw #3]
    0x1002754c8: mov      w0, #0x408
    0x1002754cc: mov      x17, #0xf5d9
    0x1002754d0: blraa    x8, x17
    0x1002754d4: mov      x10, x20
    0x1002754d8: str      x0, [sp, #0xb48]
    0x1002754dc: cmp      x0, #0
    0x1002754e0: cset     w8, eq
    0x1002754e4: eor      w8, w27, w8
    0x1002754e8: mov      w9, #1
    0x1002754ec: bic      w8, w9, w8
    0x1002754f0: mov      w9, #0x15
    0x1002754f4: mul      w8, w8, w9
    0x1002754f8: eor      w8, w8, w19
    0x1002754fc: ldr      x8, [x20, w8, sxtw #3]
    0x100275500: mov      x17, #0x4f06
    0x100275504: braa     x8, x17
    0x100275508: str      w22, [sp, #0x4e8]
    0x10027550c: ldr      w8, [sp, #0x510]
    0x100275510: ldr      w9, [sp, #0x518]
    0x100275514: eor      w8, w9, w8
    0x100275518: mov      w9, #0x1c02
    0x10027551c: movk     w9, #0x1ced, lsl #16
    0x100275520: eor      w10, w8, w9
    0x100275524: mov      w11, #0x3b40
    0x100275528: movk     w11, #0x1324, lsl #16
    0x10027552c: add      w12, w10, w11
    0x100275530: mov      w13, #0x4239
    0x100275534: movk     w13, #0x3287, lsl #16
    0x100275538: and      w12, w12, w13
    0x10027553c: and      w8, w8, #8
    0x100275540: eor      w8, w12, w8
    0x100275544: sub      w8, w10, w8, lsl #1
    0x100275548: mov      w10, #0x7d71
    0x10027554c: movk     w10, #0x85ab, lsl #16
    0x100275550: add      w8, w8, w10
    0x100275554: eor      w12, w8, w9
    0x100275558: add      w14, w12, w11
    0x10027555c: and      w14, w14, w13
    0x100275560: and      w8, w8, #8
## target 0x100276418
    0x100276418: mov      w8, #0xe998
    0x10027641c: movk     w8, #0xc387, lsl #16
    0x100276420: ldr      w24, [sp, #0x500]
    0x100276424: add      w8, w24, w8
    0x100276428: mov      w9, #0x1376
    0x10027642c: movk     w9, #0x3c78, lsl #16
    0x100276430: and      w22, w8, w9
    0x100276434: adrp     x21, #0x100400000
    0x100276438: ldr      w8, [x21, #0xae8]
    0x10027643c: adrp     x9, #0x100400000
    0x100276440: ldr      w9, [x9, #0xae0]
    0x100276444: mov      x28, #0x365d
    0x100276448: movk     x28, #0x5bfd, lsl #16
    0x10027644c: movk     x28, #0x8d9c, lsl #32
    0x100276450: movk     x28, #0xc9a, lsl #48
    0x100276454: eor      w8, w8, w28
    0x100276458: eor      w8, w8, w9
    0x10027645c: mov      w26, #0x893d
    0x100276460: movk     w26, #0xda48, lsl #16
    0x100276464: mul      w8, w8, w26
    0x100276468: adrp     x9, #0x1003a3000
    0x10027646c: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x100276470: add      x9, x9, w8, uxtb
    0x100276474: ldrb     w9, [x9]
    0x100276478: mov      w10, #0xcc
    0x10027647c: eor      w9, w9, w10
    0x100276480: adrp     x10, #0x1003a3000
    0x100276484: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x100276488: ldrb     w9, [x10, w9, uxtw]
    0x10027648c: sub      w20, w24, #0x4bb
    0x100276490: eor      w8, w8, w9
    0x100276494: and      w8, w8, #0xff
    0x100276498: add      w8, w8, #0x7a6
    0x10027649c: adrp     x19, #0x1003e3000
    0x1002764a0: add      x19, x19, #0xfb0  ; ptr 0x1003e3fb0
    0x1002764a4: ldr      x8, [x19, w8, uxtw #3]
    0x1002764a8: mov      w0, #0x408
    0x1002764ac: mov      x17, #0xf5d9
    0x1002764b0: blraa    x8, x17
    0x1002764b4: mov      x10, x19
    0x1002764b8: str      x0, [sp, #0xb40]
    0x1002764bc: cmp      x0, #0
    0x1002764c0: cset     w8, ne
    0x1002764c4: mov      w9, #-0x269
    0x1002764c8: eor      w9, w22, w9
    0x1002764cc: str      w20, [sp, #0x578]
    0x1002764d0: add      w9, w9, w20
    0x1002764d4: mul      w8, w8, w9
    0x1002764d8: eor      w8, w8, w24
    0x1002764dc: ldr      x8, [x19, w8, sxtw #3]
    0x1002764e0: ldr      w15, [sp, #0x4b8]
    0x1002764e4: mov      x17, #0x4441
    0x1002764e8: braa     x8, x17
    0x1002764ec: mov      w8, #0x7a66
    0x1002764f0: movk     w8, #0x2645, lsl #16
    0x1002764f4: mov      w16, #0x511d
    0x1002764f8: movk     w16, #0x20f8, lsl #16
    0x1002764fc: ldr      w9, [sp, #0x4e0]
    0x100276500: ldr      w10, [sp, #0x518]
    0x100276504: eor      w10, w9, w10
    0x100276508: mov      w11, #0x7ccb
    0x10027650c: movk     w11, #0x6115, lsl #16
    0x100276510: eor      w10, w10, w11
    0x100276514: mov      w11, #0xc694
    0x100276518: movk     w11, #0x7cc1, lsl #16
    0x10027651c: add      w12, w11, w10, lsl #1
    0x100276520: mov      w13, #0x9788
    0x100276524: movk     w13, #0xc309, lsl #16
    0x100276528: and      w12, w12, w13
    0x10027652c: sub      w10, w10, w12
    0x100276530: mov      w12, #0xaf0e
    0x100276534: movk     w12, #0x1fe5, lsl #16
## target 0x100279da8
    0x100279da8: mov      w9, #0x1a3
    0x100279dac: eor      w9, w8, w9
    0x100279db0: add      w10, w9, w9, lsl #4
    0x100279db4: sub      w9, w10, #9
    0x100279db8: mov      w11, #9
    0x100279dbc: orr      w9, w9, w11
    0x100279dc0: adrp     x15, #0x100400000
    0x100279dc4: add      x15, x15, #0xf0  ; ptr 0x1004000f0
    0x100279dc8: ldr      w11, [x15, #0x9bc]
    0x100279dcc: and      w11, w11, #0x80000000
    0x100279dd0: ldr      w12, [x15]
    0x100279dd4: and      w13, w12, #0x7ffffffe
    0x100279dd8: orr      w11, w13, w11
    0x100279ddc: eor      w11, w11, w5
    0x100279de0: sub      w13, w9, #0x3c7
    0x100279de4: and      w13, w13, w12
    0x100279de8: mov      w16, #0x4064
    0x100279dec: movk     w16, #0x2b52, lsl #16
    0x100279df0: add      w14, w16, #2
    0x100279df4: and      w14, w11, w14
    0x100279df8: eor      w13, w14, w13
    0x100279dfc: add      w11, w11, w16
    0x100279e00: sub      w11, w11, w13, lsl #1
    0x100279e04: ldr      w13, [x15, #0x630]
    0x100279e08: and      x12, x12, #1
    0x100279e0c: add      x14, sp, #0xcd0
    0x100279e10: add      x12, x14, x12, lsl #2
    0x100279e14: ldr      w12, [x12]
    0x100279e18: eor      w12, w13, w12
    0x100279e1c: eor      w11, w12, w11, lsr #1
    0x100279e20: mov      w12, #0xb55b
    0x100279e24: movk     w12, #0x8d98, lsl #16
    0x100279e28: eor      w11, w11, w12
    0x100279e2c: str      w11, [x15, #0x9bc]
    0x100279e30: ldr      w11, [sp, #0x7ec]
    0x100279e34: cmp      w11, #0x26f
    0x100279e38: cset     w11, hi
    0x100279e3c: mov      w12, #0x415
    0x100279e40: mul      w11, w11, w12
    0x100279e44: eor      w8, w11, w8
    0x100279e48: ldr      x8, [x4, w8, sxtw #3]
    0x100279e4c: mov      x17, #0xaa47
    0x100279e50: braa     x8, x17
    0x100279e54: str      wzr, [sp, #0x7ec]
    0x100279e58: b        #0x100279e60
    0x100279e5c: mov      x9, x10
    0x100279e60: mov      w13, #0x92c9
    0x100279e64: movk     w13, #0x9058, lsl #16
    0x100279e68: add      w8, w9, w13
    0x100279e6c: ldr      w10, [sp, #0x7ec]
    0x100279e70: mov      w11, #0xf1f5
    0x100279e74: movk     w11, #0x5d0a, lsl #16
    0x100279e78: add      w11, w10, w11
    0x100279e7c: add      w12, w10, #1
    0x100279e80: str      w12, [sp, #0x7ec]
    0x100279e84: adrp     x12, #0x100400000
    0x100279e88: add      x12, x12, #0xf0  ; ptr 0x1004000f0
    0x100279e8c: ldr      w19, [x12, x10, lsl #2]
    0x100279e90: adrp     x10, #0x100400000
    0x100279e94: str      w11, [x10, #0xab8]
    0x100279e98: ldr      w21, [x22, #0xec]
    0x100279e9c: mov      w10, #0xebfb
    0x100279ea0: movk     w10, #0xdc7c, lsl #16
    0x100279ea4: add      w20, w21, w10
    0x100279ea8: mov      w10, #0x28
    0x100279eac: orr      w10, w8, w10
    0x100279eb0: add      w11, w8, #0x4a
    0x100279eb4: add      w12, w13, #0x42a
    0x100279eb8: eor      w12, w8, w12
    0x100279ebc: ldr      x12, [x4, w12, sxtw #3]
    0x100279ec0: str      x12, [sp, #0xa98]
    0x100279ec4: str      w11, [sp, #0xaa0]
## target 0x10027a834
    0x10027a834: mov      w8, #0x51c
    0x10027a838: eor      w8, w26, w8
    0x10027a83c: mov      w9, #0x143
    0x10027a840: mul      w22, w8, w9
    0x10027a844: ldr      w8, [sp, #0x66c]
    0x10027a848: mov      w9, #0xfee3
    0x10027a84c: movk     w9, #0x7f9f, lsl #16
    0x10027a850: eor      w9, w8, w9
    0x10027a854: sub      w10, w22, #0x3c8
    0x10027a858: lsl      w8, w8, w10
    0x10027a85c: mov      w10, #0xfdc6
    0x10027a860: movk     w10, #0xff3f, lsl #16
    0x10027a864: and      w8, w8, w10
    0x10027a868: mov      w10, #0x2b5e
    0x10027a86c: movk     w10, #0xacfb, lsl #16
    0x10027a870: add      w9, w9, w10
    0x10027a874: add      w8, w9, w8
    0x10027a878: adrp     x9, #0x100400000
    0x10027a87c: str      w8, [x9, #0xe8]
    0x10027a880: mov      x0, x19
    0x10027a884: adrp     x8, #0x100400000
    0x10027a888: ldr      w8, [x8, #0xae8]
    0x10027a88c: adrp     x9, #0x100400000
    0x10027a890: ldr      w9, [x9, #0xae0]
    0x10027a894: mov      x19, #0x365d
    0x10027a898: movk     x19, #0x5bfd, lsl #16
    0x10027a89c: movk     x19, #0x8d9c, lsl #32
    0x10027a8a0: movk     x19, #0xc9a, lsl #48
    0x10027a8a4: eor      w8, w8, w19
    0x10027a8a8: eor      w8, w8, w9
    0x10027a8ac: mov      w26, #0x893d
    0x10027a8b0: movk     w26, #0xda48, lsl #16
    0x10027a8b4: mul      w8, w8, w26
    0x10027a8b8: adrp     x9, #0x1003a3000
    0x10027a8bc: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x10027a8c0: add      x9, x9, w8, uxtb
    0x10027a8c4: ldrb     w9, [x9]
    0x10027a8c8: mov      w10, #0x73
    0x10027a8cc: eor      w9, w9, w10
    0x10027a8d0: adrp     x10, #0x1003a3000
    0x10027a8d4: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x10027a8d8: ldrb     w9, [x10, w9, uxtw]
    0x10027a8dc: eor      w8, w8, w9
    0x10027a8e0: and      w8, w8, #0xff
    0x10027a8e4: add      w8, w8, #0x712
    0x10027a8e8: ldr      x8, [x11, w8, uxtw #3]
    0x10027a8ec: mov      x17, #0x76e3
    0x10027a8f0: blraa    x8, x17
    0x10027a8f4: adrp     x8, #0x100400000
    0x10027a8f8: adrp     x9, #0x100400000
    0x10027a8fc: adrp     x10, #0x1003e3000
    0x10027a900: add      x10, x10, #0xfb0  ; ptr 0x1003e3fb0
    0x10027a904: sub      w22, w22, #0x214
    0x10027a908: ldr      w8, [x8, #0xae8]
    0x10027a90c: ldr      w9, [x9, #0xae0]
    0x10027a910: sub      w8, w9, w8
    0x10027a914: eor      w8, w8, w19
    0x10027a918: mul      w8, w8, w26
    0x10027a91c: adrp     x9, #0x1003a3000
    0x10027a920: add      x9, x9, #0xc80  ; ptr 0x1003a3c80
    0x10027a924: add      x9, x9, w8, uxtb
    0x10027a928: ldrb     w9, [x9]
    0x10027a92c: mov      w11, #0x17
    0x10027a930: eor      w9, w9, w11
    0x10027a934: adrp     x11, #0x1003a3000
    0x10027a938: add      x11, x11, #0xd80  ; ptr 0x1003a3d80
    0x10027a93c: ldrb     w9, [x11, w9, uxtw]
    0x10027a940: ldr      w0, [sp, #0x704]
    0x10027a944: eor      w8, w8, w9
    0x10027a948: and      w8, w8, #0xff
    0x10027a94c: add      w8, w8, #0x71f
    0x10027a950: ldr      x8, [x10, w8, uxtw #3]
## target 0x10027acf8
    0x10027acf8: mov      w8, #0xbe04
    0x10027acfc: movk     w8, #0x3a6c, lsl #16
    0x10027ad00: add      w8, w9, w8
    0x10027ad04: mov      w10, #0xa
    0x10027ad08: eor      w10, w9, w10
    0x10027ad0c: mov      w11, #0x6556
    0x10027ad10: movk     w11, #0xc61e, lsl #16
    0x10027ad14: eor      w11, w8, w11
    0x10027ad18: ldr      w4, [sp, #0x570]
    0x10027ad1c: cmp      w4, w11
    0x10027ad20: cset     w11, lt
    0x10027ad24: sub      w12, w10, #0x74
    0x10027ad28: mul      w11, w11, w12
    0x10027ad2c: eor      w9, w11, w9
    0x10027ad30: ldr      x9, [x5, w9, sxtw #3]
    0x10027ad34: mov      x17, #0xe9c2
    0x10027ad38: braa     x9, x17
    0x10027ad3c: mov      w9, #0xb201
    0x10027ad40: movk     w9, #0x30ea, lsl #16
    0x10027ad44: add      w9, w8, w9
    0x10027ad48: sub      w10, w4, w8
    0x10027ad4c: eor      w11, w4, w8
    0x10027ad50: eor      w11, w11, w9
    0x10027ad54: bic      w10, w10, w11
    0x10027ad58: orr      w11, w8, w4
    0x10027ad5c: sub      w11, w11, w8
    0x10027ad60: orr      w10, w10, w11
    0x10027ad64: lsr      w10, w10, #0x1f
    0x10027ad68: mov      w11, #0x4321
    0x10027ad6c: movk     w11, #0xc593, lsl #16
    0x10027ad70: add      w11, w8, w11
    0x10027ad74: mov      w12, #0x31
    0x10027ad78: mul      w10, w10, w12
    0x10027ad7c: eor      w10, w10, w11
    0x10027ad80: ldr      x10, [x5, w10, sxtw #3]
    0x10027ad84: mov      x17, #0x46b6
    0x10027ad88: braa     x10, x17
    0x10027ad8c: mov      w8, #0x8ffd
    0x10027ad90: movk     w8, #0x94a8, lsl #16
    0x10027ad94: and      w10, w9, w8
    0x10027ad98: sub      w9, w10, #0xdc
    0x10027ad9c: mov      w8, #0x114
    0x10027ada0: eor      w8, w9, w8
    0x10027ada4: ldr      w11, [sp, #0x530]
    0x10027ada8: eor      w11, w8, w11
    0x10027adac: cmp      w4, w11
    0x10027adb0: cset     w11, eq
    0x10027adb4: mov      w12, #0x2a2
    0x10027adb8: mul      w11, w11, w12
    0x10027adbc: eor      w10, w11, w10
    0x10027adc0: ldr      x10, [x5, w10, sxtw #3]
    0x10027adc4: mov      x17, #0xe9c2
    0x10027adc8: braa     x10, x17
    0x10027adcc: mov      w9, #0x5401
    0x10027add0: movk     w9, #0x8b25, lsl #16
    0x10027add4: add      w8, w8, w9
    0x10027add8: mov      w9, #0xedfd
    0x10027addc: movk     w9, #0x3a6d, lsl #16
    0x10027ade0: and      w10, w8, w9
    0x10027ade4: sub      w9, w10, #0x4e
    0x10027ade8: mov      w8, #0x16a
    0x10027adec: eor      w8, w10, w8
    0x10027adf0: mul      w8, w8, w15
    0x10027adf4: mov      w11, #0xbe04
    0x10027adf8: movk     w11, #0x3a6c, lsl #16
    0x10027adfc: add      w11, w11, #0x1f6
    0x10027ae00: eor      w11, w8, w11
    0x10027ae04: add      w11, w11, w9
    0x10027ae08: cmp      w4, w11
    0x10027ae0c: cset     w11, eq
    0x10027ae10: mov      w12, #0x24c
    0x10027ae14: mul      w11, w11, w12
## target 0x10027ae6c
    0x10027ae6c: add      w8, w24, #0x5e
    0x10027ae70: mov      w9, #0x340
    0x10027ae74: orr      w19, w8, w9
    0x10027ae78: ldr      w9, [sp, #0x714]
    0x10027ae7c: ldr      x8, [sp, #0x8a0]
    0x10027ae80: mov      w10, #0x416
    0x10027ae84: movk     w10, #0xeb22, lsl #16
    0x10027ae88: add      w11, w9, w10
    0x10027ae8c: mov      w12, #0x80
    0x10027ae90: strb     w12, [x8, w11, uxtw]
    0x10027ae94: mov      w11, #0x46d8
    0x10027ae98: movk     w11, #0x12c6, lsl #16
    0x10027ae9c: add      w20, w9, w11
    0x10027aea0: mov      w11, #0x3c8
    0x10027aea4: orr      w10, w10, w11
    0x10027aea8: eor      w10, w19, w10
    0x10027aeac: add      w9, w10, w9
    0x10027aeb0: add      x21, x8, x9
    0x10027aeb4: adrp     x28, #0x100400000
    0x10027aeb8: adrp     x27, #0x100400000
    0x10027aebc: ldr      x22, [x5, w24, sxtw #3]
    0x10027aec0: mov      w9, #0x7a7e
    0x10027aec4: movk     w9, #0x10b7, lsl #16
    0x10027aec8: add      w9, w9, w20, lsl #1
    0x10027aecc: mov      w10, #0xde3a
    0x10027aed0: movk     w10, #0x17d4, lsl #16
    0x10027aed4: and      w9, w9, w10
    0x10027aed8: sub      w9, w20, w9
    0x10027aedc: mov      w10, #0x2c5c
    0x10027aee0: movk     w10, #0x6446, lsl #16
    0x10027aee4: add      w9, w9, w10
    0x10027aee8: mov      x10, #0xd614
    0x10027aeec: movk     x10, #0x3fdd, lsl #16
    0x10027aef0: movk     x10, #0x84eb, lsl #32
    0x10027aef4: movk     x10, #0x5484, lsl #48
    0x10027aef8: sub      x11, x29, #0xb8
    0x10027aefc: and      w12, w11, w10
    0x10027af00: add      w10, w11, w10
    0x10027af04: sub      w10, w10, w12, lsl #1
    0x10027af08: mov      w11, #0xaad9
    0x10027af0c: movk     w11, #0xba92, lsl #16
    0x10027af10: eor      w10, w10, w11
    0x10027af14: mov      w11, #0x3f3f
    0x10027af18: movk     w11, #0xc1f, lsl #16
    0x10027af1c: mul      w10, w10, w11
    0x10027af20: add      w11, w10, w19
    0x10027af24: add      w11, w11, #0xc5
    0x10027af28: stur     x21, [x29, #-0xa8]
    0x10027af2c: stur     x8, [x29, #-0xb8]
    0x10027af30: eor      w8, w9, w10
    0x10027af34: ldr      w9, [x27, #0xae8]
    0x10027af38: ldr      w10, [x28, #0xae0]
    0x10027af3c: add      w9, w10, w9
    0x10027af40: mov      x10, #0x365d
    0x10027af44: movk     x10, #0x5bfd, lsl #16
    0x10027af48: movk     x10, #0x8d9c, lsl #32
    0x10027af4c: movk     x10, #0xc9a, lsl #48
    0x10027af50: eor      w9, w9, w10
    0x10027af54: mov      w10, #0x893d
    0x10027af58: movk     w10, #0xda48, lsl #16
    0x10027af5c: mul      w9, w9, w10
    0x10027af60: adrp     x28, #0x1003a3000
    0x10027af64: add      x28, x28, #0x480  ; ptr 0x1003a3480
    0x10027af68: add      x10, x28, w9, uxtb
    0x10027af6c: ldrb     w10, [x10]
    0x10027af70: mov      w12, #0x72
    0x10027af74: eor      w10, w10, w12
    0x10027af78: adrp     x27, #0x1003a3000
    0x10027af7c: add      x27, x27, #0x580  ; ptr 0x1003a3580
    0x10027af80: ldrb     w10, [x27, w10, uxtw]
    0x10027af84: stp      w11, w8, [x29, #-0xa0]
    0x10027af88: eor      w8, w9, w10
## target 0x10027b1fc
    0x10027b1fc: mov      x26, #0
    0x10027b200: mov      w9, #0xb66c
    0x10027b204: movk     w9, #0x4b2b, lsl #16
    0x10027b208: add      w9, w8, w9
    0x10027b20c: mov      w10, #0x4d73
    0x10027b210: movk     w10, #0xb4d4, lsl #16
    0x10027b214: and      w9, w9, w10
    0x10027b218: mov      w10, #0x502
    0x10027b21c: eor      w10, w9, w10
    0x10027b220: mov      w11, #0x33
    0x10027b224: mul      w19, w10, w11
    0x10027b228: ldr      x20, [sp, #0x6f0]
    0x10027b22c: ldrb     w10, [x20, #2]
    0x10027b230: cmp      w10, #1
    0x10027b234: cset     w10, eq
    0x10027b238: sub      w11, w19, #0x361
    0x10027b23c: mul      w10, w11, w10
    0x10027b240: ldr      w11, [sp, #0x60c]
    0x10027b244: str      w11, [sp, #0x4e8]
    0x10027b248: eor      w8, w10, w8
    0x10027b24c: ldr      x10, [x5, w8, sxtw #3]
    0x10027b250: mov      w8, #-0xa798
    0x10027b254: mov      x25, x5
    0x10027b258: mov      w22, #0x893d
    0x10027b25c: movk     w22, #0xda48, lsl #16
    0x10027b260: adrp     x24, #0x100400000
    0x10027b264: mov      x17, #0x68b8
    0x10027b268: braa     x10, x17
    0x10027b26c: sub      w8, w9, #0x403
    0x10027b270: sub      w5, w9, #0x449
    0x10027b274: ldr      w21, [sp, #0x4e8]
    0x10027b278: mov      w3, #0x4196
    0x10027b27c: movk     w3, #0xecab, lsl #16
    0x10027b280: add      w10, w3, w21
    0x10027b284: add      w10, w10, #1
    0x10027b288: ldrb     w6, [x20, w10, uxtw]
    0x10027b28c: sub      w10, w9, #0x411
    0x10027b290: cmp      w6, w10, uxtb
    0x10027b294: cset     w10, eq
    0x10027b298: eor      w10, w8, w10
    0x10027b29c: mov      w11, #1
    0x10027b2a0: bic      w10, w11, w10
    0x10027b2a4: mov      w11, #0x51
    0x10027b2a8: mul      w10, w10, w11
    0x10027b2ac: eor      w9, w10, w9
    0x10027b2b0: ldr      x9, [x25, w9, sxtw #3]
    0x10027b2b4: mov      x17, #0x4019
    0x10027b2b8: braa     x9, x17
    0x10027b2bc: mov      x26, #0
    0x10027b2c0: add      w23, w5, #0xd1
    0x10027b2c4: add      w19, w5, #0x301
    0x10027b2c8: mov      w8, #0x2e
    0x10027b2cc: eor      w8, w23, w8
    0x10027b2d0: add      w8, w8, w19
    0x10027b2d4: cmp      w6, w8, uxtb
    0x10027b2d8: cset     w8, eq
    0x10027b2dc: orr      w8, w8, w8, lsl #2
    0x10027b2e0: orr      w8, w8, w5
    0x10027b2e4: adrp     x25, #0x1003e3000
    0x10027b2e8: add      x25, x25, #0xfb0  ; ptr 0x1003e3fb0
    0x10027b2ec: ldr      x9, [x25, w8, sxtw #3]
    0x10027b2f0: mov      w8, #-0xa797
    0x10027b2f4: mov      x17, #0xfac3
    0x10027b2f8: braa     x9, x17
    0x10027b2fc: sub      w8, w23, #0x191
    0x10027b300: mov      w9, #0x464
    0x10027b304: ldr      w10, [x24, #0xae8]
    0x10027b308: adrp     x28, #0x100400000
    0x10027b30c: ldr      w11, [x28, #0xae0]
    0x10027b310: add      w10, w11, w10
    0x10027b314: mov      x11, #0x365d
    0x10027b318: movk     x11, #0x5bfd, lsl #16
## target 0x10027b5a0
    0x10027b5a0: mov      w8, #0x9209
    0x10027b5a4: movk     w8, #0x4259, lsl #16
    0x10027b5a8: mov      w9, #0x1e2
    0x10027b5ac: eor      w9, w19, w9
    0x10027b5b0: add      w9, w9, w9, lsl #1
    0x10027b5b4: add      w22, w19, #0x60
    0x10027b5b8: mov      w10, #0xa57b
    0x10027b5bc: movk     w10, #0xc251, lsl #16
    0x10027b5c0: add      w10, w10, #0x137
    0x10027b5c4: eor      w10, w9, w10
    0x10027b5c8: cmp      w21, w10
    0x10027b5cc: mov      x10, #0x100000000
    0x10027b5d0: csel     x10, x10, xzr, lo
    0x10027b5d4: orr      x10, x21, x10
    0x10027b5d8: mov      x11, #-0x1372
    0x10027b5dc: movk     x11, #0x8007, lsl #16
    0x10027b5e0: add      x10, x10, x11
    0x10027b5e4: cmp      x10, x8
    0x10027b5e8: cset     w11, eq
    0x10027b5ec: eor      w11, w22, w11
    0x10027b5f0: and      w11, w11, #1
    0x10027b5f4: orr      w11, w11, w11, lsl #1
    0x10027b5f8: eor      w11, w11, w19
    0x10027b5fc: ldr      x11, [x5, w11, sxtw #3]
    0x10027b600: mov      x17, #0x8ee2
    0x10027b604: braa     x11, x17
    0x10027b608: mov      x11, #0x764a
    0x10027b60c: movk     x11, #0x7538, lsl #16
    0x10027b610: movk     x11, #0xddd8, lsl #32
    0x10027b614: movk     x11, #0x542e, lsl #48
    0x10027b618: mov      x12, #0x8fc2
    0x10027b61c: movk     x12, #0x46f4, lsl #16
    0x10027b620: movk     x12, #0xa6f, lsl #32
    0x10027b624: movk     x12, #0x77fb, lsl #48
    0x10027b628: mov      x13, #0x59d5
    0x10027b62c: movk     x13, #0xae99, lsl #16
    0x10027b630: movk     x13, #0x290f, lsl #32
    0x10027b634: movk     x13, #0x2ea1, lsl #48
    0x10027b638: ldr      x14, [sp, #0x598]
    0x10027b63c: mov      w15, #0x2c8
    0x10027b640: mov      x16, #0x88b5
    0x10027b644: movk     x16, #0x8ac7, lsl #16
    0x10027b648: movk     x16, #0x2227, lsl #32
    0x10027b64c: movk     x16, #0xabd1, lsl #48
    0x10027b650: mov      x1, #0x703e
    0x10027b654: movk     x1, #0xb90b, lsl #16
    0x10027b658: movk     x1, #0xf590, lsl #32
    0x10027b65c: movk     x1, #0x8804, lsl #48
    0x10027b660: mov      w2, #0xb0
    0x10027b664: mov      x3, #0x3835
    0x10027b668: movk     x3, #0x93c0, lsl #16
    0x10027b66c: movk     x3, #0xd6f0, lsl #32
    0x10027b670: movk     x3, #0xd15e, lsl #48
    0x10027b674: cmp      x10, x8
    0x10027b678: cset     w17, lo
    0x10027b67c: eor      w22, w9, w15
    0x10027b680: add      w4, w9, #0x17f
    0x10027b684: add      x5, x11, x16
    0x10027b688: add      x5, x22, x5
    0x10027b68c: ldrb     w5, [x14, x5]
    0x10027b690: add      x6, x12, x1
    0x10027b694: and      w7, w2, w5, lsl #1
    0x10027b698: sub      w5, w5, w7
    0x10027b69c: sub      w5, w5, #0x28
    0x10027b6a0: strb     w5, [x0, x6]
    0x10027b6a4: add      x5, x13, x3
    0x10027b6a8: cmp      x5, x8
    0x10027b6ac: cset     w6, lo
    0x10027b6b0: eor      w6, w17, w6
    0x10027b6b4: cmp      x5, x10
    0x10027b6b8: cset     w5, lo
    0x10027b6bc: cmp      w6, #0
## target 0x10027b6f4
    0x10027b6f4: mov      x26, #0
    0x10027b6f8: mov      w8, #-0xa797
    0x10027b6fc: ldr      w9, [sp, #0x60c]
    0x10027b700: str      w9, [sp, #0x4e8]
    0x10027b704: mov      x25, x5
    0x10027b708: b        #0x10027d674
    0x10027b70c: mov      w9, #0x1540
    0x10027b710: movk     w9, #0xcea2, lsl #16
    0x10027b714: mov      w10, #0x5a9f
    0x10027b718: movk     w10, #0xbb4d, lsl #16
    0x10027b71c: add      w8, w8, #0x23
    0x10027b720: add      w11, w10, #0x11f
    0x10027b724: eor      w11, w8, w11
    0x10027b728: ldr      w6, [sp, #0x4e8]
    0x10027b72c: add      w11, w11, w6
    0x10027b730: add      w12, w9, #0x3c9
    0x10027b734: mov      w13, #0xde1f
    0x10027b738: movk     w13, #0x5a9, lsl #16
    0x10027b73c: mov      w14, #0x6eba
    0x10027b740: movk     w14, #0x2f55, lsl #16
    0x10027b744: mov      w15, #0x93dd
    0x10027b748: movk     w15, #0xd0aa, lsl #16
    0x10027b74c: mov      w16, #0x25ef
    0x10027b750: movk     w16, #0xfa56, lsl #16
    0x10027b754: mov      w0, #0x78b
    0x10027b758: mov      w1, #0x11
    0x10027b75c: mov      w2, #0x588
    0x10027b760: sub      w3, w3, #0x38
    0x10027b764: mov      w4, #0x326
    0x10027b768: adrp     x25, #0x1003e3000
    0x10027b76c: add      x25, x25, #0xfb0  ; ptr 0x1003e3fb0
    0x10027b770: mov      x26, #0
    0x10027b774: cmp      w11, w12
    0x10027b778: cset     w17, lo
    0x10027b77c: add      w5, w8, w14
    0x10027b780: and      w19, w5, w15
    0x10027b784: add      w5, w6, w10
    0x10027b788: add      w7, w19, w9
    0x10027b78c: cmp      w5, w7
    0x10027b790: cset     w21, lo
    0x10027b794: eor      w17, w17, w21
    0x10027b798: cmp      w5, w11
    0x10027b79c: cset     w5, hs
    0x10027b7a0: cmp      w17, #0
    0x10027b7a4: add      w17, w8, w13
    0x10027b7a8: and      w7, w17, w16
    0x10027b7ac: csel     w17, w21, w5, ne
    0x10027b7b0: eor      w5, w7, w0
    0x10027b7b4: mul      w17, w17, w5
    0x10027b7b8: eor      w8, w17, w8
    0x10027b7bc: ldr      x5, [x25, w8, sxtw #3]
    0x10027b7c0: mov      w8, #-0xa797
    0x10027b7c4: mov      x17, #0x68b8
    0x10027b7c8: braa     x5, x17
    0x10027b7cc: sub      w8, w7, #0x420
    0x10027b7d0: orr      w8, w8, w1
    0x10027b7d4: eor      w5, w7, w2
    0x10027b7d8: add      w17, w6, w8
    0x10027b7dc: sub      w21, w17, #0x132
    0x10027b7e0: eor      w17, w5, w3
    0x10027b7e4: add      w17, w17, w6
    0x10027b7e8: ldrb     w6, [x20, w17, uxtw]
    0x10027b7ec: cmp      w6, #0
    0x10027b7f0: cset     w17, eq
    0x10027b7f4: mul      w17, w17, w4
    0x10027b7f8: eor      w17, w17, w7
    0x10027b7fc: ldr      x7, [x25, w17, sxtw #3]
    0x10027b800: mov      x17, #0x4019
    0x10027b804: braa     x7, x17
    0x10027b808: mov      x6, x21
    0x10027b80c: b        #0x10027b770
    0x10027b810: mov      w8, #0x73c
## target 0x10027c54c
    0x10027c54c: sub      w16, w14, #0x384
    0x10027c550: cmp      w5, w10
    0x10027c554: mov      w17, #0x230
    0x10027c558: orr      w16, w16, w17
    0x10027c55c: ccmp     x9, x5, #0, hs
    0x10027c560: cset     w17, lo
    0x10027c564: mov      w0, #0x27f
    0x10027c568: eor      w0, w16, w0
    0x10027c56c: mul      w17, w0, w17
    0x10027c570: eor      w14, w17, w14
    0x10027c574: ldr      x14, [x19, w14, sxtw #3]
    0x10027c578: mov      x17, #0x37c9
    0x10027c57c: braa     x14, x17
    0x10027c580: sub      w14, w16, #0xc6
    0x10027c584: mov      w16, #0xe618
    0x10027c588: movk     w16, #0xf920, lsl #16
    0x10027c58c: eor      w16, w14, w16
    0x10027c590: ldr      w17, [sp, #0x568]
    0x10027c594: add      w17, w17, w25
    0x10027c598: add      w16, w17, w16
    0x10027c59c: add      w16, w16, #0x1a2
    0x10027c5a0: ldr      x17, [sp, #0x570]
    0x10027c5a4: ldrb     w16, [x17, w16, uxtw]
    0x10027c5a8: b        #0x10028667c
    0x10027c5ac: mov      w14, #0x263a
    0x10027c5b0: movk     w14, #0xed3, lsl #16
    0x10027c5b4: cmp      w6, w14
    0x10027c5b8: mov      w14, #0x3de
    0x10027c5bc: eor      w14, w16, w14
    0x10027c5c0: ccmp     x30, x6, #0, hs
    0x10027c5c4: cset     w17, lo
    0x10027c5c8: add      w0, w14, #0x38a
    0x10027c5cc: mul      w17, w0, w17
    0x10027c5d0: eor      w17, w17, w16
    0x10027c5d4: ldr      x0, [x19, w17, sxtw #3]
    0x10027c5d8: mov      x17, #0xeffe
    0x10027c5dc: braa     x0, x17
    0x10027c5e0: sub      w14, w16, #0xc6
    0x10027c5e4: mov      w17, #0x81a4
    0x10027c5e8: movk     w17, #0x7f92, lsl #16
    0x10027c5ec: and      w17, w22, w17
    0x10027c5f0: sub      w17, w27, w17
    0x10027c5f4: mov      w21, #0xbf94
    0x10027c5f8: movk     w21, #0xc036, lsl #16
    0x10027c5fc: eor      w17, w17, w21
    0x10027c600: add      w21, w25, w17
    0x10027c604: lsl      w21, w21, #1
    0x10027c608: add      w21, w21, #0x352
    0x10027c60c: mov      w0, #0x8e
    0x10027c610: and      w0, w21, w0
    0x10027c614: add      w16, w17, w16
    0x10027c618: sub      w16, w16, w0
    0x10027c61c: add      w16, w25, w16
    0x10027c620: sub      w16, w16, #2
    0x10027c624: mov      w17, #0x49
    0x10027c628: eor      w17, w16, w17
    0x10027c62c: b        #0x1002863b8
    0x10027c630: mov      w17, #0xe
    0x10027c634: b        #0x1002863b8
    0x10027c638: mov      w8, #0x1c87
    0x10027c63c: movk     w8, #0x5c30, lsl #16
    0x10027c640: add      w13, w8, #1
    0x10027c644: mov      w24, #0x893d
    0x10027c648: movk     w24, #0xda48, lsl #16
    0x10027c64c: b        #0x1002174bc
    0x10027c650: ldr      w8, [x20, #0xae8]
    0x10027c654: adrp     x23, #0x100400000
    0x10027c658: ldr      w9, [x23, #0xae0]
    0x10027c65c: eor      w8, w8, w26
    0x10027c660: eor      w8, w8, w9
    0x10027c664: mov      w24, #0x893d
    0x10027c668: movk     w24, #0xda48, lsl #16
## target 0x10027c5e0
    0x10027c5e0: sub      w14, w16, #0xc6
    0x10027c5e4: mov      w17, #0x81a4
    0x10027c5e8: movk     w17, #0x7f92, lsl #16
    0x10027c5ec: and      w17, w22, w17
    0x10027c5f0: sub      w17, w27, w17
    0x10027c5f4: mov      w21, #0xbf94
    0x10027c5f8: movk     w21, #0xc036, lsl #16
    0x10027c5fc: eor      w17, w17, w21
    0x10027c600: add      w21, w25, w17
    0x10027c604: lsl      w21, w21, #1
    0x10027c608: add      w21, w21, #0x352
    0x10027c60c: mov      w0, #0x8e
    0x10027c610: and      w0, w21, w0
    0x10027c614: add      w16, w17, w16
    0x10027c618: sub      w16, w16, w0
    0x10027c61c: add      w16, w25, w16
    0x10027c620: sub      w16, w16, #2
    0x10027c624: mov      w17, #0x49
    0x10027c628: eor      w17, w16, w17
    0x10027c62c: b        #0x1002863b8
    0x10027c630: mov      w17, #0xe
    0x10027c634: b        #0x1002863b8
    0x10027c638: mov      w8, #0x1c87
    0x10027c63c: movk     w8, #0x5c30, lsl #16
    0x10027c640: add      w13, w8, #1
    0x10027c644: mov      w24, #0x893d
    0x10027c648: movk     w24, #0xda48, lsl #16
    0x10027c64c: b        #0x1002174bc
    0x10027c650: ldr      w8, [x20, #0xae8]
    0x10027c654: adrp     x23, #0x100400000
    0x10027c658: ldr      w9, [x23, #0xae0]
    0x10027c65c: eor      w8, w8, w26
    0x10027c660: eor      w8, w8, w9
    0x10027c664: mov      w24, #0x893d
    0x10027c668: movk     w24, #0xda48, lsl #16
    0x10027c66c: mul      w8, w8, w24
    0x10027c670: add      x9, x28, w8, uxtb
    0x10027c674: ldrb     w9, [x9]
    0x10027c678: mov      w10, #0x97
    0x10027c67c: eor      w9, w9, w10
    0x10027c680: ldrb     w9, [x27, w9, uxtw]
    0x10027c684: sub      w19, w22, #0x2a5
    0x10027c688: eor      w8, w8, w9
    0x10027c68c: and      w8, w8, #0xff
    0x10027c690: add      w8, w8, #0x77e
    0x10027c694: ldr      x8, [x12, w8, uxtw #3]
    0x10027c698: ldr      w0, [sp, #0x560]
    0x10027c69c: mov      x17, #0xb65e
    0x10027c6a0: blraa    x8, x17
    0x10027c6a4: ldr      w8, [x20, #0xae8]
    0x10027c6a8: ldr      w9, [x23, #0xae0]
    0x10027c6ac: add      w8, w9, w8
    0x10027c6b0: eor      w8, w8, w26
    0x10027c6b4: mul      w8, w8, w24
    0x10027c6b8: adrp     x9, #0x1003a3000
    0x10027c6bc: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x10027c6c0: add      x9, x9, w8, uxtb
    0x10027c6c4: ldrb     w9, [x9]
    0x10027c6c8: mov      w10, #0x73
    0x10027c6cc: eor      w9, w9, w10
    0x10027c6d0: adrp     x10, #0x1003a3000
    0x10027c6d4: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x10027c6d8: ldrb     w9, [x10, w9, uxtw]
    0x10027c6dc: eor      w8, w8, w9
    0x10027c6e0: and      w8, w8, #0xff
    0x10027c6e4: add      w8, w8, #0x6f8
    0x10027c6e8: adrp     x9, #0x1003e3000
    0x10027c6ec: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x10027c6f0: ldr      x8, [x9, w8, uxtw #3]
    0x10027c6f4: mov      x0, x21
    0x10027c6f8: mov      x17, #0xb02
    0x10027c6fc: blraa    x8, x17
## target 0x10027c8b8
    0x10027c8b8: mov      w8, #0xc2b8
    0x10027c8bc: movk     w8, #0x855f, lsl #16
    0x10027c8c0: add      w8, w26, w8
    0x10027c8c4: mov      w9, #0x3d7a
    0x10027c8c8: movk     w9, #0x7aa0, lsl #16
    0x10027c8cc: and      w22, w8, w9
    0x10027c8d0: mov      w8, #0x7bb
    0x10027c8d4: eor      w24, w26, w8
    0x10027c8d8: ldr      x1, [sp, #0x8a0]
    0x10027c8dc: ldr      w23, [sp, #0x680]
    0x10027c8e0: mov      w8, #0xd01e
    0x10027c8e4: movk     w8, #0xeef4, lsl #16
    0x10027c8e8: add      w2, w23, w8
    0x10027c8ec: mov      w8, #0x4a09
    0x10027c8f0: movk     w8, #0xd9dd, lsl #16
    0x10027c8f4: add      w8, w24, w8
    0x10027c8f8: adrp     x9, #0x100400000
    0x10027c8fc: ldr      w9, [x9, #0xae8]
    0x10027c900: ldr      w10, [x28, #0xae0]
    0x10027c904: mov      x11, #0x365d
    0x10027c908: movk     x11, #0x5bfd, lsl #16
    0x10027c90c: movk     x11, #0x8d9c, lsl #32
    0x10027c910: movk     x11, #0xc9a, lsl #48
    0x10027c914: eor      w9, w9, w11
    0x10027c918: eor      w9, w9, w10
    0x10027c91c: mul      w9, w9, w20
    0x10027c920: adrp     x10, #0x1003a3000
    0x10027c924: add      x10, x10, #0x680  ; ptr 0x1003a3680
    0x10027c928: add      x10, x10, w9, uxtb
    0x10027c92c: ldrb     w10, [x10]
    0x10027c930: mov      w11, #0xb0
    0x10027c934: eor      w10, w10, w11
    0x10027c938: adrp     x11, #0x1003a3000
    0x10027c93c: add      x11, x11, #0x780  ; ptr 0x1003a3780
    0x10027c940: ldrb     w10, [x11, w10, uxtw]
    0x10027c944: add      w19, w8, w22
    0x10027c948: eor      w8, w9, w10
    0x10027c94c: and      w8, w8, #0xff
    0x10027c950: add      w8, w8, #0x76c
    0x10027c954: ldr      x8, [x12, w8, uxtw #3]
    0x10027c958: add      w0, w19, w25
    0x10027c95c: mov      x17, #0x61ba
    0x10027c960: blraa    x8, x17
    0x10027c964: adrp     x12, #0x1003e3000
    0x10027c968: add      x12, x12, #0xfb0  ; ptr 0x1003e3fb0
    0x10027c96c: mov      x8, #0xf9dc
    0x10027c970: movk     x8, #0xf6ff, lsl #16
    0x10027c974: movk     x8, #0x6b77, lsl #32
    0x10027c978: movk     x8, #0x77fd, lsl #48
    0x10027c97c: eor      x9, x0, x8
    0x10027c980: mov      x8, #0xf3b8
    0x10027c984: movk     x8, #0xedff, lsl #16
    0x10027c988: movk     x8, #0xd6ef, lsl #32
    0x10027c98c: movk     x8, #0xeffa, lsl #48
    0x10027c990: and      x10, x8, x0, lsl #1
    0x10027c994: mov      w8, #0x2fe2
    0x10027c998: movk     w8, #0x110b, lsl #16
    0x10027c99c: cmp      w23, w8
    0x10027c9a0: mov      x8, #0x100000000
    0x10027c9a4: csel     x8, x8, xzr, lo
    0x10027c9a8: orr      x8, x23, x8
    0x10027c9ac: mov      x11, #0xb992
    0x10027c9b0: movk     x11, #0x41b7, lsl #16
    0x10027c9b4: movk     x11, #0x835e, lsl #32
    0x10027c9b8: movk     x11, #0x1124, lsl #48
    0x10027c9bc: add      x8, x8, x11
    0x10027c9c0: sub      x9, x9, x8
    0x10027c9c4: add      x9, x9, x10
    0x10027c9c8: mov      x10, #0x1068
    0x10027c9cc: movk     x10, #0xa43d, lsl #16
    0x10027c9d0: movk     x10, #0xe819, lsl #32
    0x10027c9d4: movk     x10, #0x66d8, lsl #48
## target 0x10027d194
    0x10027d194: ldr      w8, [x27, #0xae8]
    0x10027d198: ldr      w9, [x26, #0xae0]
    0x10027d19c: add      w8, w9, w8
    0x10027d1a0: mov      x9, #0x365d
    0x10027d1a4: movk     x9, #0x5bfd, lsl #16
    0x10027d1a8: movk     x9, #0x8d9c, lsl #32
    0x10027d1ac: movk     x9, #0xc9a, lsl #48
    0x10027d1b0: eor      w8, w8, w9
    0x10027d1b4: mul      w8, w8, w21
    0x10027d1b8: adrp     x9, #0x1003a3000
    0x10027d1bc: add      x9, x9, #0x880  ; ptr 0x1003a3880
    0x10027d1c0: add      x9, x9, w8, uxtb
    0x10027d1c4: ldrb     w9, [x9]
    0x10027d1c8: mov      w10, #0x52
    0x10027d1cc: eor      w9, w9, w10
    0x10027d1d0: adrp     x10, #0x1003a3000
    0x10027d1d4: add      x10, x10, #0x980  ; ptr 0x1003a3980
    0x10027d1d8: ldrb     w9, [x10, w9, uxtw]
    0x10027d1dc: eor      w8, w8, w9
    0x10027d1e0: and      w8, w8, #0xff
    0x10027d1e4: add      w8, w8, #0x753
    0x10027d1e8: ldr      x8, [x25, w8, uxtw #3]
    0x10027d1ec: mov      x17, #0xb02
    0x10027d1f0: blraa    x8, x17
    0x10027d1f4: adrp     x25, #0x1003e3000
    0x10027d1f8: add      x25, x25, #0xfb0  ; ptr 0x1003e3fb0
    0x10027d1fc: str      xzr, [x20, #8]
    0x10027d200: mov      w8, #0xff3e
    0x10027d204: movk     w8, #0x1e92, lsl #16
    0x10027d208: str      w8, [x20, #0x10]
    0x10027d20c: mov      w22, #0x893d
    0x10027d210: movk     w22, #0xda48, lsl #16
    0x10027d214: ldr      x8, [sp, #0x858]
    0x10027d218: sub      x24, x8, #0x90
    0x10027d21c: str      x24, [sp, #0x858]
    0x10027d220: ldr      x8, [sp, #0x738]
    0x10027d224: mov      x0, x19
    0x10027d228: mov      x17, #0xcc49
    0x10027d22c: braa     x8, x17
    0x10027d230: ldr      x12, [sp, #0x580]
    0x10027d234: add      w8, w12, #0x7e
    0x10027d238: add      w9, w12, #0x19c
    0x10027d23c: cmp      w0, #0
    0x10027d240: cset     w10, eq
    0x10027d244: eor      w10, w10, w8
    0x10027d248: and      w10, w10, #1
    0x10027d24c: mov      w11, #0xd1
    0x10027d250: mul      w10, w10, w11
    0x10027d254: eor      w9, w10, w9
    0x10027d258: ldr      x9, [x25, w9, sxtw #3]
    0x10027d25c: mov      x17, #0x2b2
    0x10027d260: braa     x9, x17
    0x10027d264: mov      w8, #0x6b29
    0x10027d268: movk     w8, #0x4d3b, lsl #16
    0x10027d26c: str      w8, [sp, #0x974]
    0x10027d270: mov      x8, x12
    0x10027d274: b        #0x10027d310
    0x10027d278: mov      w8, #0x3b5
    0x10027d27c: ldr      x11, [sp, #0x580]
    0x10027d280: eor      w9, w11, w8
    0x10027d284: add      w8, w11, #0x7e
    0x10027d288: add      w10, w11, #0x3e
    0x10027d28c: sub      w11, w11, #0x3c9
    0x10027d290: cmp      w0, w11
    0x10027d294: cset     w11, eq
    0x10027d298: sub      w12, w9, #0x5b
    0x10027d29c: mul      w11, w11, w12
    0x10027d2a0: eor      w10, w11, w10
    0x10027d2a4: ldr      x10, [x25, w10, sxtw #3]
    0x10027d2a8: mov      x17, #0x4f06
    0x10027d2ac: braa     x10, x17
    0x10027d2b0: mov      w8, #0xe74d
## target 0x10027d20c
    0x10027d20c: mov      w22, #0x893d
    0x10027d210: movk     w22, #0xda48, lsl #16
    0x10027d214: ldr      x8, [sp, #0x858]
    0x10027d218: sub      x24, x8, #0x90
    0x10027d21c: str      x24, [sp, #0x858]
    0x10027d220: ldr      x8, [sp, #0x738]
    0x10027d224: mov      x0, x19
    0x10027d228: mov      x17, #0xcc49
    0x10027d22c: braa     x8, x17
    0x10027d230: ldr      x12, [sp, #0x580]
    0x10027d234: add      w8, w12, #0x7e
    0x10027d238: add      w9, w12, #0x19c
    0x10027d23c: cmp      w0, #0
    0x10027d240: cset     w10, eq
    0x10027d244: eor      w10, w10, w8
    0x10027d248: and      w10, w10, #1
    0x10027d24c: mov      w11, #0xd1
    0x10027d250: mul      w10, w10, w11
    0x10027d254: eor      w9, w10, w9
    0x10027d258: ldr      x9, [x25, w9, sxtw #3]
    0x10027d25c: mov      x17, #0x2b2
    0x10027d260: braa     x9, x17
    0x10027d264: mov      w8, #0x6b29
    0x10027d268: movk     w8, #0x4d3b, lsl #16
    0x10027d26c: str      w8, [sp, #0x974]
    0x10027d270: mov      x8, x12
    0x10027d274: b        #0x10027d310
    0x10027d278: mov      w8, #0x3b5
    0x10027d27c: ldr      x11, [sp, #0x580]
    0x10027d280: eor      w9, w11, w8
    0x10027d284: add      w8, w11, #0x7e
    0x10027d288: add      w10, w11, #0x3e
    0x10027d28c: sub      w11, w11, #0x3c9
    0x10027d290: cmp      w0, w11
    0x10027d294: cset     w11, eq
    0x10027d298: sub      w12, w9, #0x5b
    0x10027d29c: mul      w11, w11, w12
    0x10027d2a0: eor      w10, w11, w10
    0x10027d2a4: ldr      x10, [x25, w10, sxtw #3]
    0x10027d2a8: mov      x17, #0x4f06
    0x10027d2ac: braa     x10, x17
    0x10027d2b0: mov      w8, #0xe74d
    0x10027d2b4: movk     w8, #0x9734, lsl #16
    0x10027d2b8: add      w8, w9, w8
    0x10027d2bc: mov      w10, #0x1bff
    0x10027d2c0: movk     w10, #0x68cb, lsl #16
    0x10027d2c4: and      w8, w8, w10
    0x10027d2c8: add      w10, w9, #0x34d
    0x10027d2cc: ldr      w11, [sp, #0x974]
    0x10027d2d0: add      w12, w11, #1
    0x10027d2d4: str      w12, [sp, #0x974]
    0x10027d2d8: mov      w12, #0x94d8
    0x10027d2dc: movk     w12, #0x32c4, lsl #16
    0x10027d2e0: eor      w10, w10, w12
    0x10027d2e4: eor      w10, w10, w8
    0x10027d2e8: add      w10, w10, w11
    0x10027d2ec: mov      w11, #-0x7fffffff
    0x10027d2f0: cmp      w10, w11
    0x10027d2f4: cset     w10, lo
    0x10027d2f8: mov      w11, #0x19c
    0x10027d2fc: mul      w10, w10, w11
    0x10027d300: eor      w9, w10, w9
    0x10027d304: ldr      x9, [x25, w9, sxtw #3]
    0x10027d308: mov      x17, #0x6490
    0x10027d30c: braa     x9, x17
    0x10027d310: mov      w9, #0xc3ec
    0x10027d314: movk     w9, #0x4d41, lsl #16
    0x10027d318: add      w9, w8, w9
    0x10027d31c: mov      w10, #0x3cfe
    0x10027d320: movk     w10, #0xb2be, lsl #16
    0x10027d324: and      w20, w9, w10
    0x10027d328: ldr      w9, [x27, #0xae8]
## target 0x10027d4f8
    0x10027d4f8: add      w26, w19, #0x2f6
    0x10027d4fc: mov      w21, #0x2db2
    0x10027d500: movk     w21, #0x17ae, lsl #16
    0x10027d504: sub      w8, w26, #0x25d
    0x10027d508: mov      w9, #0x210
    0x10027d50c: orr      w23, w8, w9
    0x10027d510: sub      w8, w26, #0x636
    0x10027d514: mov      w9, #0x340
    0x10027d518: orr      w19, w8, w9
    0x10027d51c: ldr      w8, [sp, #0x6d4]
    0x10027d520: mov      w9, #0x996
    0x10027d524: movk     w9, #0xc99c, lsl #16
    0x10027d528: eor      w9, w19, w9
    0x10027d52c: add      w9, w9, w8
    0x10027d530: mov      w12, #0x893d
    0x10027d534: movk     w12, #0xda48, lsl #16
    0x10027d538: add      x24, x20, x9
    0x10027d53c: ldr      x14, [sp, #0x858]
    0x10027d540: mov      w9, #0x14be
    0x10027d544: movk     w9, #0x1338, lsl #16
    0x10027d548: add      w9, w9, w8, lsl #1
    0x10027d54c: mov      w10, #0xde3a
    0x10027d550: movk     w10, #0x17d4, lsl #16
    0x10027d554: and      w9, w9, w10
    0x10027d558: sub      w8, w8, w9
    0x10027d55c: mov      w9, #0x797c
    0x10027d560: movk     w9, #0x5586, lsl #16
    0x10027d564: add      w8, w8, w9
    0x10027d568: sub      x9, x29, #0xb8
    0x10027d56c: mov      w10, #0xead0
    0x10027d570: movk     w10, #0x1a75, lsl #16
    0x10027d574: and      w10, w9, w10
    0x10027d578: lsl      w10, w10, #1
    0x10027d57c: sub      w9, w10, w9
    0x10027d580: mov      w10, #0x152e
    0x10027d584: movk     w10, #0xe58a, lsl #16
    0x10027d588: add      w9, w9, w10
    0x10027d58c: mov      w10, #0x69e3
    0x10027d590: movk     w10, #0x60c5, lsl #16
    0x10027d594: eor      w9, w9, w10
    0x10027d598: mov      w10, #0x3f3f
    0x10027d59c: movk     w10, #0xc1f, lsl #16
    0x10027d5a0: mul      w9, w9, w10
    0x10027d5a4: ldr      w10, [x27, #0xae8]
    0x10027d5a8: adrp     x11, #0x100400000
    0x10027d5ac: ldr      w11, [x11, #0xae0]
    0x10027d5b0: mov      x13, #0x365d
    0x10027d5b4: movk     x13, #0x5bfd, lsl #16
    0x10027d5b8: movk     x13, #0x8d9c, lsl #32
    0x10027d5bc: movk     x13, #0xc9a, lsl #48
    0x10027d5c0: eor      w10, w10, w13
    0x10027d5c4: eor      w10, w10, w11
    0x10027d5c8: mul      w10, w10, w12
    0x10027d5cc: adrp     x11, #0x1003a3000
    0x10027d5d0: add      x11, x11, #0x480  ; ptr 0x1003a3480
    0x10027d5d4: add      x11, x11, w10, uxtb
    0x10027d5d8: ldrb     w11, [x11]
    0x10027d5dc: mov      w12, #0x56
    0x10027d5e0: eor      w11, w11, w12
    0x10027d5e4: adrp     x12, #0x1003a3000
    0x10027d5e8: add      x12, x12, #0x580  ; ptr 0x1003a3580
    0x10027d5ec: ldrb     w11, [x12, w11, uxtw]
    0x10027d5f0: add      x12, sp, #0xcf0  ; ptr 0x1003a3cf0
    0x10027d5f4: mov      x22, x14
    0x10027d5f8: add      x27, x12, x14
    0x10027d5fc: eor      w8, w8, w9
    0x10027d600: stur     x27, [x29, #-0xa8]
    0x10027d604: stur     x20, [x29, #-0xb8]
    0x10027d608: add      w9, w9, w26
    0x10027d60c: sub      w9, w9, #0x231
    0x10027d610: stp      w9, w8, [x29, #-0xa0]
    0x10027d614: eor      w8, w10, w11
## target 0x10027d990
    0x10027d990: mov      x26, #0
    0x10027d994: add      w8, w9, #0x7be
    0x10027d998: sub      w9, w8, #0x408
    0x10027d99c: mov      w10, #0x418
    0x10027d9a0: eor      w19, w8, w10
    0x10027d9a4: mov      w10, #0x4196
    0x10027d9a8: movk     w10, #0xecab, lsl #16
    0x10027d9ac: ldr      w11, [sp, #0x4e8]
    0x10027d9b0: add      w10, w11, w10
    0x10027d9b4: eor      w10, w8, w10
    0x10027d9b8: sub      w11, w19, #0x3c8
    0x10027d9bc: orr      w11, w10, w11
    0x10027d9c0: clz      w11, w11
    0x10027d9c4: and      w10, w10, w8
    0x10027d9c8: mvn      w11, w11
    0x10027d9cc: lsr      w10, w10, w11
    0x10027d9d0: and      w10, w10, #1
    0x10027d9d4: mov      w11, #0x540
    0x10027d9d8: eor      w11, w9, w11
    0x10027d9dc: mul      w10, w10, w11
    0x10027d9e0: mov      w11, #0x6e0
    0x10027d9e4: eor      w8, w8, w11
    0x10027d9e8: eor      w8, w8, w10
    0x10027d9ec: ldr      x10, [x25, w8, sxtw #3]
    0x10027d9f0: mov      w8, #-0xa79b
    0x10027d9f4: mov      x17, #0x68b8
    0x10027d9f8: braa     x10, x17
    0x10027d9fc: add      x21, x20, #2
    0x10027da00: mov      w8, #0xcb1e
    0x10027da04: movk     w8, #0x9b6f, lsl #16
    0x10027da08: add      w4, w8, #0x1b5
    0x10027da0c: mov      w8, #1
    0x10027da10: str      w8, [sp, #0x560]
    0x10027da14: mov      x5, x25
    0x10027da18: ldr      w1, [sp, #0x4e8]
    0x10027da1c: mov      x26, x22
    0x10027da20: b        #0x10027b0fc
    0x10027da24: mov      x3, x26
    0x10027da28: sxtb     w13, w8
    0x10027da2c: mov      w12, #0xc22e
    0x10027da30: movk     w12, #0x4165, lsl #16
    0x10027da34: mov      w8, #0x4c6
    0x10027da38: eor      w8, w10, w8
    0x10027da3c: lsl      w8, w8, #2
    0x10027da40: mov      w9, #0xeb9e
    0x10027da44: movk     w9, #0xfadd, lsl #16
    0x10027da48: add      w9, w10, w9
    0x10027da4c: mov      w14, #0x15fe
    0x10027da50: movk     w14, #0x522, lsl #16
    0x10027da54: and      w9, w9, w14
    0x10027da58: mov      w14, #0x63
    0x10027da5c: eor      w14, w8, w14
    0x10027da60: cmp      w13, w14, sxtb
    0x10027da64: cset     w13, gt
    0x10027da68: sub      w14, w9, #0x5e2
    0x10027da6c: mul      w13, w13, w14
    0x10027da70: eor      w10, w13, w10
    0x10027da74: ldr      x10, [x25, w10, sxtw #3]
    0x10027da78: mov      x17, #0x511a
    0x10027da7c: braa     x10, x17
    0x10027da80: mov      w10, #0
    0x10027da84: b        #0x10027db14
    0x10027da88: mov      x9, #0
    0x10027da8c: ldr      w10, [sp, #0x654]
    0x10027da90: add      x13, x3, #7
    0x10027da94: ldr      x15, [sp, #0x900]
    0x10027da98: sub      w14, w8, #0x80
    0x10027da9c: mov      w16, #0x9e
    0x10027daa0: eor      w16, w14, w16
    0x10027daa4: mov      w0, #0x34
    0x10027daa8: add      x17, x13, x9
    0x10027daac: ldrb     w17, [x17]
## target 0x10027d9fc
    0x10027d9fc: add      x21, x20, #2
    0x10027da00: mov      w8, #0xcb1e
    0x10027da04: movk     w8, #0x9b6f, lsl #16
    0x10027da08: add      w4, w8, #0x1b5
    0x10027da0c: mov      w8, #1
    0x10027da10: str      w8, [sp, #0x560]
    0x10027da14: mov      x5, x25
    0x10027da18: ldr      w1, [sp, #0x4e8]
    0x10027da1c: mov      x26, x22
    0x10027da20: b        #0x10027b0fc
    0x10027da24: mov      x3, x26
    0x10027da28: sxtb     w13, w8
    0x10027da2c: mov      w12, #0xc22e
    0x10027da30: movk     w12, #0x4165, lsl #16
    0x10027da34: mov      w8, #0x4c6
    0x10027da38: eor      w8, w10, w8
    0x10027da3c: lsl      w8, w8, #2
    0x10027da40: mov      w9, #0xeb9e
    0x10027da44: movk     w9, #0xfadd, lsl #16
    0x10027da48: add      w9, w10, w9
    0x10027da4c: mov      w14, #0x15fe
    0x10027da50: movk     w14, #0x522, lsl #16
    0x10027da54: and      w9, w9, w14
    0x10027da58: mov      w14, #0x63
    0x10027da5c: eor      w14, w8, w14
    0x10027da60: cmp      w13, w14, sxtb
    0x10027da64: cset     w13, gt
    0x10027da68: sub      w14, w9, #0x5e2
    0x10027da6c: mul      w13, w13, w14
    0x10027da70: eor      w10, w13, w10
    0x10027da74: ldr      x10, [x25, w10, sxtw #3]
    0x10027da78: mov      x17, #0x511a
    0x10027da7c: braa     x10, x17
    0x10027da80: mov      w10, #0
    0x10027da84: b        #0x10027db14
    0x10027da88: mov      x9, #0
    0x10027da8c: ldr      w10, [sp, #0x654]
    0x10027da90: add      x13, x3, #7
    0x10027da94: ldr      x15, [sp, #0x900]
    0x10027da98: sub      w14, w8, #0x80
    0x10027da9c: mov      w16, #0x9e
    0x10027daa0: eor      w16, w14, w16
    0x10027daa4: mov      w0, #0x34
    0x10027daa8: add      x17, x13, x9
    0x10027daac: ldrb     w17, [x17]
    0x10027dab0: add      x1, x15, x9
    0x10027dab4: lsl      w2, w17, #1
    0x10027dab8: and      w2, w2, #4
    0x10027dabc: add      w17, w17, w16
    0x10027dac0: sub      w17, w17, w2
    0x10027dac4: strb     w17, [x1]
    0x10027dac8: cmp      x9, #0x2f
    0x10027dacc: cset     w17, eq
    0x10027dad0: mul      w17, w17, w0
    0x10027dad4: eor      w17, w17, w8
    0x10027dad8: ldr      x1, [x25, w17, sxtw #3]
    0x10027dadc: mov      x17, #0x1c64
    0x10027dae0: braa     x1, x17
    0x10027dae4: add      x9, x9, #1
    0x10027dae8: b        #0x10027daa8
    0x10027daec: add      w9, w14, #0x3e2
    0x10027daf0: mov      w8, #0x91aa
    0x10027daf4: movk     w8, #0xb386, lsl #16
    0x10027daf8: add      w8, w10, w8
    0x10027dafc: mov      w10, #-0x5c2
    0x10027db00: eor      w10, w9, w10
    0x10027db04: cmp      w8, w10
    0x10027db08: mov      w8, #-0xa427
    0x10027db0c: csel     w10, wzr, w8, lo
    0x10027db10: add      w12, w12, #0x30
    0x10027db14: mov      w8, #0xc6
    0x10027db18: eor      w8, w9, w8
## target 0x10027e4a4
    0x10027e4a4: mov      w9, #0x380f
    0x10027e4a8: movk     w9, #0xc828, lsl #16
    0x10027e4ac: add      w9, w8, w9
    0x10027e4b0: mov      w10, #0xc7dd
    0x10027e4b4: movk     w10, #0x37d7, lsl #16
    0x10027e4b8: and      w9, w9, w10
    0x10027e4bc: ldr      w21, [sp, #0xa84]
    0x10027e4c0: mov      w10, #0x30ce
    0x10027e4c4: movk     w10, #0x6ebe, lsl #16
    0x10027e4c8: cmp      w21, w10
    0x10027e4cc: mov      x10, #0x100000000
    0x10027e4d0: csel     x19, x10, xzr, lo
    0x10027e4d4: mov      w10, #0xcb69
    0x10027e4d8: movk     w10, #0x9141, lsl #16
    0x10027e4dc: add      w10, w21, w10
    0x10027e4e0: add      w9, w10, w9
    0x10027e4e4: cmp      w9, #0x43
    0x10027e4e8: cset     w9, lo
    0x10027e4ec: lsl      w10, w9, #1
    0x10027e4f0: orr      w9, w10, w9, lsl #5
    0x10027e4f4: orr      w9, w9, w8
    0x10027e4f8: ldr      x9, [x25, w9, sxtw #3]
    0x10027e4fc: mov      w0, #-0xa422
    0x10027e500: mov      x17, #0x8e81
    0x10027e504: braa     x9, x17
    0x10027e508: mov      w9, #0xccb9
    0x10027e50c: movk     w9, #0x5449, lsl #16
    0x10027e510: add      w8, w8, w9
    0x10027e514: mov      w9, #0xd092
    0x10027e518: movk     w9, #0x5449, lsl #16
    0x10027e51c: eor      w8, w8, w9
    0x10027e520: mov      w9, #0xc7
    0x10027e524: mul      w9, w8, w9
    0x10027e528: ldr      x23, [sp, #0x870]
    0x10027e52c: ldr      x2, [sp, #0x538]
    0x10027e530: add      x10, x2, #1
    0x10027e534: mov      x11, #0x3a0b
    0x10027e538: movk     x11, #0xd4cb, lsl #16
    0x10027e53c: movk     x11, #0x9f48, lsl #32
    0x10027e540: movk     x11, #0x7c83, lsl #48
    0x10027e544: mov      w12, #0x1c
    0x10027e548: mov      x13, #0xc5f5
    0x10027e54c: movk     x13, #0x2b34, lsl #16
    0x10027e550: movk     x13, #0x60b7, lsl #32
    0x10027e554: movk     x13, #0x837c, lsl #48
    0x10027e558: mov      w14, #0x702
    0x10027e55c: mov      w15, #0xdb
    0x10027e560: add      w8, w9, #0x192
    0x10027e564: add      x16, x11, x13
    0x10027e568: ldrb     w16, [x10, x16]
    0x10027e56c: add      x17, x23, x12
    0x10027e570: lsl      w0, w16, #1
    0x10027e574: and      w0, w0, #0xcccccccc
    0x10027e578: sub      w16, w16, w0
    0x10027e57c: add      w16, w16, #0x66
    0x10027e580: strb     w16, [x17]
    0x10027e584: cmp      x12, #0x2b
    0x10027e588: cset     w16, eq
    0x10027e58c: mul      w16, w16, w15
    0x10027e590: eor      w16, w16, w9
    0x10027e594: ldr      x0, [x25, w16, sxtw #3]
    0x10027e598: mov      x17, #0x96d1
    0x10027e59c: braa     x0, x17
    0x10027e5a0: eor      x8, x8, x14
    0x10027e5a4: add      x11, x11, x8
    0x10027e5a8: add      x12, x12, #1
    0x10027e5ac: b        #0x10027e560
    0x10027e5b0: mov      w9, #0xf8c6
    0x10027e5b4: movk     w9, #0xe4ca, lsl #16
    0x10027e5b8: add      w9, w8, w9
    0x10027e5bc: mov      w10, #0xff
    0x10027e5c0: movk     w10, #0x1b35, lsl #16
## target 0x10027e6e8
    0x10027e6e8: mov      x28, x25
    0x10027e6ec: mov      x1, #0x4924
    0x10027e6f0: movk     x1, #0x7777, lsl #16
    0x10027e6f4: movk     x1, #0x40, lsl #32
    0x10027e6f8: movk     x1, #0x100, lsl #48
    0x10027e6fc: add      w8, w26, #0x237
    0x10027e700: mov      w9, #0x2cf4
    0x10027e704: movk     w9, #0x3df8, lsl #16
    0x10027e708: add      w9, w26, w9
    0x10027e70c: mov      w10, #0xd77f
    0x10027e710: movk     w10, #0x4207, lsl #16
    0x10027e714: and      w25, w9, w10
    0x10027e718: mov      w9, #0xc9
    0x10027e71c: orr      w27, w8, w9
    0x10027e720: mov      w8, #0xb888
    0x10027e724: eor      w8, w25, w8
    0x10027e728: adrp     x9, #0x100400000
    0x10027e72c: ldr      w9, [x9, #0xae8]
    0x10027e730: adrp     x10, #0x100400000
    0x10027e734: ldr      w10, [x10, #0xae0]
    0x10027e738: add      w9, w10, w9
    0x10027e73c: mov      x10, #0x365d
    0x10027e740: movk     x10, #0x5bfd, lsl #16
    0x10027e744: movk     x10, #0x8d9c, lsl #32
    0x10027e748: movk     x10, #0xc9a, lsl #48
    0x10027e74c: eor      w9, w9, w10
    0x10027e750: mul      w9, w9, w22
    0x10027e754: adrp     x10, #0x1003a3000
    0x10027e758: add      x10, x10, #0x680  ; ptr 0x1003a3680
    0x10027e75c: add      x10, x10, w9, uxtb
    0x10027e760: ldrb     w10, [x10]
    0x10027e764: mov      w11, #0x17
    0x10027e768: eor      w10, w10, w11
    0x10027e76c: adrp     x11, #0x1003a3000
    0x10027e770: add      x11, x11, #0x780  ; ptr 0x1003a3780
    0x10027e774: ldrb     w10, [x11, w10, uxtw]
    0x10027e778: ldr      x11, [sp, #0x578]
    0x10027e77c: add      w8, w8, w11
    0x10027e780: eor      w9, w9, w10
    0x10027e784: and      w9, w9, #0xff
    0x10027e788: add      w9, w9, #0x688
    0x10027e78c: ldr      x9, [x28, w9, uxtw #3]
    0x10027e790: and      x0, x8, #0xffff
    0x10027e794: mov      x17, #0xf5d9
    0x10027e798: blraa    x9, x17
    0x10027e79c: mov      x8, x0
    0x10027e7a0: mov      x9, #0xd54b
    0x10027e7a4: movk     x9, #0x9922, lsl #16
    0x10027e7a8: movk     x9, #0xecfb, lsl #32
    0x10027e7ac: movk     x9, #0x11c4, lsl #48
    0x10027e7b0: add      x9, x0, x9
    0x10027e7b4: str      x9, [sp, #0x568]
    0x10027e7b8: str      x9, [sp, #0x968]
    0x10027e7bc: cmp      x0, #0
    0x10027e7c0: cset     w9, ne
    0x10027e7c4: mov      w10, #0x207
    0x10027e7c8: eor      w10, w27, w10
    0x10027e7cc: mul      w9, w9, w10
    0x10027e7d0: eor      w9, w9, w26
    0x10027e7d4: ldr      x9, [x28, w9, uxtw #3]
    0x10027e7d8: mov      w0, #-0xa42c
    0x10027e7dc: mov      x17, #0x2729
    0x10027e7e0: braa     x9, x17
    0x10027e7e4: mov      w10, #0x1d50
    0x10027e7e8: movk     w10, #0xd867, lsl #16
    0x10027e7ec: mov      w9, #0x2ac0
    0x10027e7f0: movk     w9, #0x8f19, lsl #16
    0x10027e7f4: add      w9, w25, w9
    0x10027e7f8: mov      w11, #0xd377
    0x10027e7fc: movk     w11, #0x70e6, lsl #16
    0x10027e800: and      w9, w9, w11
    0x10027e804: mov      w11, #0x424b
## target 0x10027f380
    0x10027f380: mov      x1, x0
    0x10027f384: mov      w8, #0xe5ff
    0x10027f388: movk     w8, #0xed6f, lsl #16
    0x10027f38c: and      w28, w27, w8
    0x10027f390: add      w25, w28, #0x540
    0x10027f394: add      w8, w28, #0x152
    0x10027f398: orr      w19, w8, #0xc0
    0x10027f39c: adrp     x8, #0x100400000
    0x10027f3a0: ldr      w8, [x8, #0xae8]
    0x10027f3a4: adrp     x9, #0x100400000
    0x10027f3a8: ldr      w9, [x9, #0xae0]
    0x10027f3ac: mov      x10, #0x365d
    0x10027f3b0: movk     x10, #0x5bfd, lsl #16
    0x10027f3b4: movk     x10, #0x8d9c, lsl #32
    0x10027f3b8: movk     x10, #0xc9a, lsl #48
    0x10027f3bc: eor      w8, w8, w10
    0x10027f3c0: eor      w8, w8, w9
    0x10027f3c4: mul      w8, w8, w22
    0x10027f3c8: adrp     x9, #0x1003a3000
    0x10027f3cc: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x10027f3d0: add      x9, x9, w8, uxtb
    0x10027f3d4: ldrb     w9, [x9]
    0x10027f3d8: mov      w10, #0xeb
    0x10027f3dc: eor      w9, w9, w10
    0x10027f3e0: adrp     x10, #0x1003a3000
    0x10027f3e4: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x10027f3e8: ldrb     w9, [x10, w9, uxtw]
    0x10027f3ec: ldr      w0, [sp, #0x624]
    0x10027f3f0: eor      w8, w8, w9
    0x10027f3f4: and      w8, w8, #0xff
    0x10027f3f8: add      w8, w8, #0x7bf
    0x10027f3fc: adrp     x27, #0x1003e3000
    0x10027f400: add      x27, x27, #0xfb0  ; ptr 0x1003e3fb0
    0x10027f404: ldr      x8, [x27, w8, uxtw #3]
    0x10027f408: add      x2, sp, #0x99c
    0x10027f40c: mov      x17, #0x4c91
    0x10027f410: blraa    x8, x17
    0x10027f414: mov      w8, #0x7dff
    0x10027f418: movk     w8, #0x61fb, lsl #16
    0x10027f41c: eor      w9, w0, w8
    0x10027f420: mov      w10, #0x6f6
    0x10027f424: str      w25, [sp, #0x540]
    0x10027f428: eor      w10, w25, w10
    0x10027f42c: lsl      w10, w0, w10
    0x10027f430: mov      w11, #0xfbfe
    0x10027f434: movk     w11, #0xc3f6, lsl #16
    0x10027f438: and      w10, w10, w11
    0x10027f43c: add      w9, w10, w9
    0x10027f440: add      w8, w8, #0x37
    0x10027f444: eor      w8, w19, w8
    0x10027f448: cmp      w9, w8
    0x10027f44c: cset     w8, ne
    0x10027f450: mov      w9, #0x43
    0x10027f454: mul      w8, w8, w9
    0x10027f458: eor      w8, w8, w28
    0x10027f45c: ldr      x8, [x27, w8, sxtw #3]
    0x10027f460: mov      x17, #0x8209
    0x10027f464: braa     x8, x17
    0x10027f468: mov      w8, #0xa106
    0x10027f46c: movk     w8, #0x6412, lsl #16
    0x10027f470: ldr      w27, [sp, #0x540]
    0x10027f474: add      w19, w27, w8
    0x10027f478: adrp     x8, #0x100400000
    0x10027f47c: ldr      w8, [x8, #0xae8]
    0x10027f480: adrp     x9, #0x100400000
    0x10027f484: ldr      w9, [x9, #0xae0]
    0x10027f488: add      w8, w9, w8
    0x10027f48c: mov      x9, #0x365d
    0x10027f490: movk     x9, #0x5bfd, lsl #16
    0x10027f494: movk     x9, #0x8d9c, lsl #32
    0x10027f498: movk     x9, #0xc9a, lsl #48
    0x10027f49c: eor      w8, w8, w9
## target 0x10027f514
    0x10027f514: mov      x25, x0
    0x10027f518: ldr      w8, [sp, #0x540]
    0x10027f51c: add      w27, w8, #0x7c
    0x10027f520: mov      w8, #0x4ba
    0x10027f524: eor      w19, w27, w8
    0x10027f528: adrp     x8, #0x1003fb000
    0x10027f52c: ldr      x8, [x8, #0x4e8]
    0x10027f530: adrp     x9, #0x100400000
    0x10027f534: ldr      w9, [x9, #0xae8]
    0x10027f538: adrp     x10, #0x100400000
    0x10027f53c: ldr      w10, [x10, #0xae0]
    0x10027f540: add      w9, w10, w9
    0x10027f544: mov      x10, #0x365d
    0x10027f548: movk     x10, #0x5bfd, lsl #16
    0x10027f54c: movk     x10, #0x8d9c, lsl #32
    0x10027f550: movk     x10, #0xc9a, lsl #48
    0x10027f554: eor      w9, w9, w10
    0x10027f558: mul      w9, w9, w22
    0x10027f55c: adrp     x10, #0x1003a3000
    0x10027f560: add      x10, x10, #0x480  ; ptr 0x1003a3480
    0x10027f564: add      x10, x10, w9, uxtb
    0x10027f568: ldrb     w10, [x10]
    0x10027f56c: mov      w11, #0x72
    0x10027f570: eor      w10, w10, w11
    0x10027f574: adrp     x11, #0x1003a3000
    0x10027f578: add      x11, x11, #0x580  ; ptr 0x1003a3580
    0x10027f57c: ldrb     w10, [x11, w10, uxtw]
    0x10027f580: ldr      w1, [x8]
    0x10027f584: eor      w8, w9, w10
    0x10027f588: and      w8, w8, #0xff
    0x10027f58c: add      w8, w8, #0x733
    0x10027f590: ldr      x8, [x28, w8, uxtw #3]
    0x10027f594: add      x3, sp, #0x6ec
    0x10027f598: mov      w2, #0
    0x10027f59c: mov      x17, #0xe0b0
    0x10027f5a0: blraa    x8, x17
    0x10027f5a4: mov      w8, #0x2df7
    0x10027f5a8: movk     w8, #0xd37f, lsl #16
    0x10027f5ac: eor      w9, w0, w8
    0x10027f5b0: mov      w10, #0x5bee
    0x10027f5b4: movk     w10, #0xa6fe, lsl #16
    0x10027f5b8: and      w10, w10, w0, lsl #1
    0x10027f5bc: add      w9, w10, w9
    0x10027f5c0: cmp      w9, w8
    0x10027f5c4: cset     w8, eq
    0x10027f5c8: sub      w9, w19, #0x3c2
    0x10027f5cc: mul      w8, w8, w9
    0x10027f5d0: eor      w8, w8, w27
    0x10027f5d4: ldr      x8, [x28, w8, sxtw #3]
    0x10027f5d8: mov      x17, #0x89f8
    0x10027f5dc: braa     x8, x17
    0x10027f5e0: sub      w19, w27, #0x3aa
    0x10027f5e4: ldr      w8, [sp, #0x6ec]
    0x10027f5e8: mov      w9, #0x3eef
    0x10027f5ec: movk     w9, #0xffdf, lsl #16
    0x10027f5f0: eor      w9, w8, w9
    0x10027f5f4: sub      w10, w27, #0x772
    0x10027f5f8: lsl      w8, w8, w10
    0x10027f5fc: mov      w10, #0x7dde
    0x10027f600: movk     w10, #0xffbe, lsl #16
    0x10027f604: and      w8, w8, w10
    0x10027f608: mov      w10, #0xe46e
    0x10027f60c: movk     w10, #0x2cbb, lsl #16
    0x10027f610: add      w9, w9, w10
    0x10027f614: add      w8, w9, w8
    0x10027f618: add      w8, w8, #0x6e4
    0x10027f61c: adrp     x9, #0x100400000
    0x10027f620: str      w8, [x9, #0xe8]
    0x10027f624: b        #0x10027f638
    0x10027f628: mov      w8, #0x5bcb
    0x10027f62c: movk     w8, #0x9bed, lsl #16
    0x10027f630: and      w19, w19, w8
## target 0x10027f5e0
    0x10027f5e0: sub      w19, w27, #0x3aa
    0x10027f5e4: ldr      w8, [sp, #0x6ec]
    0x10027f5e8: mov      w9, #0x3eef
    0x10027f5ec: movk     w9, #0xffdf, lsl #16
    0x10027f5f0: eor      w9, w8, w9
    0x10027f5f4: sub      w10, w27, #0x772
    0x10027f5f8: lsl      w8, w8, w10
    0x10027f5fc: mov      w10, #0x7dde
    0x10027f600: movk     w10, #0xffbe, lsl #16
    0x10027f604: and      w8, w8, w10
    0x10027f608: mov      w10, #0xe46e
    0x10027f60c: movk     w10, #0x2cbb, lsl #16
    0x10027f610: add      w9, w9, w10
    0x10027f614: add      w8, w9, w8
    0x10027f618: add      w8, w8, #0x6e4
    0x10027f61c: adrp     x9, #0x100400000
    0x10027f620: str      w8, [x9, #0xe8]
    0x10027f624: b        #0x10027f638
    0x10027f628: mov      w8, #0x5bcb
    0x10027f62c: movk     w8, #0x9bed, lsl #16
    0x10027f630: and      w19, w19, w8
    0x10027f634: b        #0x10027f6ac
    0x10027f638: adrp     x8, #0x100400000
    0x10027f63c: ldr      w8, [x8, #0xae8]
    0x10027f640: adrp     x9, #0x100400000
    0x10027f644: ldr      w9, [x9, #0xae0]
    0x10027f648: add      w8, w9, w8
    0x10027f64c: mov      x9, #0x365d
    0x10027f650: movk     x9, #0x5bfd, lsl #16
    0x10027f654: movk     x9, #0x8d9c, lsl #32
    0x10027f658: movk     x9, #0xc9a, lsl #48
    0x10027f65c: eor      w8, w8, w9
    0x10027f660: mul      w8, w8, w22
    0x10027f664: adrp     x9, #0x1003a3000
    0x10027f668: add      x9, x9, #0xe80  ; ptr 0x1003a3e80
    0x10027f66c: add      x9, x9, w8, uxtb
    0x10027f670: ldrb     w9, [x9]
    0x10027f674: mov      w10, #0xe8
    0x10027f678: eor      w9, w9, w10
    0x10027f67c: adrp     x10, #0x1003a3000
    0x10027f680: add      x10, x10, #0xf80  ; ptr 0x1003a3f80
    0x10027f684: ldrb     w9, [x10, w9, uxtw]
    0x10027f688: eor      w8, w8, w9
    0x10027f68c: and      w8, w8, #0xff
    0x10027f690: add      w8, w8, #0x72c
    0x10027f694: adrp     x9, #0x1003e3000
    0x10027f698: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x10027f69c: ldr      x8, [x9, w8, uxtw #3]
    0x10027f6a0: mov      x0, x25
    0x10027f6a4: mov      x17, #0x76e3
    0x10027f6a8: blraa    x8, x17
    0x10027f6ac: adrp     x8, #0x100400000
    0x10027f6b0: ldr      w8, [x8, #0xae8]
    0x10027f6b4: adrp     x9, #0x100400000
    0x10027f6b8: ldr      w9, [x9, #0xae0]
    0x10027f6bc: sub      w8, w9, w8
    0x10027f6c0: mov      x9, #0x365d
    0x10027f6c4: movk     x9, #0x5bfd, lsl #16
    0x10027f6c8: movk     x9, #0x8d9c, lsl #32
    0x10027f6cc: movk     x9, #0xc9a, lsl #48
    0x10027f6d0: eor      w8, w8, w9
    0x10027f6d4: mul      w8, w8, w22
    0x10027f6d8: adrp     x9, #0x1003a3000
    0x10027f6dc: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x10027f6e0: add      x9, x9, w8, uxtb
    0x10027f6e4: ldrb     w9, [x9]
    0x10027f6e8: mov      w10, #0x72
    0x10027f6ec: eor      w9, w9, w10
    0x10027f6f0: adrp     x10, #0x1003a3000
    0x10027f6f4: add      x10, x10, #0x580  ; ptr 0x1003a3580
    0x10027f6f8: ldrb     w9, [x10, w9, uxtw]
    0x10027f6fc: ldr      w0, [sp, #0x99c]
## target 0x10027f628
    0x10027f628: mov      w8, #0x5bcb
    0x10027f62c: movk     w8, #0x9bed, lsl #16
    0x10027f630: and      w19, w19, w8
    0x10027f634: b        #0x10027f6ac
    0x10027f638: adrp     x8, #0x100400000
    0x10027f63c: ldr      w8, [x8, #0xae8]
    0x10027f640: adrp     x9, #0x100400000
    0x10027f644: ldr      w9, [x9, #0xae0]
    0x10027f648: add      w8, w9, w8
    0x10027f64c: mov      x9, #0x365d
    0x10027f650: movk     x9, #0x5bfd, lsl #16
    0x10027f654: movk     x9, #0x8d9c, lsl #32
    0x10027f658: movk     x9, #0xc9a, lsl #48
    0x10027f65c: eor      w8, w8, w9
    0x10027f660: mul      w8, w8, w22
    0x10027f664: adrp     x9, #0x1003a3000
    0x10027f668: add      x9, x9, #0xe80  ; ptr 0x1003a3e80
    0x10027f66c: add      x9, x9, w8, uxtb
    0x10027f670: ldrb     w9, [x9]
    0x10027f674: mov      w10, #0xe8
    0x10027f678: eor      w9, w9, w10
    0x10027f67c: adrp     x10, #0x1003a3000
    0x10027f680: add      x10, x10, #0xf80  ; ptr 0x1003a3f80
    0x10027f684: ldrb     w9, [x10, w9, uxtw]
    0x10027f688: eor      w8, w8, w9
    0x10027f68c: and      w8, w8, #0xff
    0x10027f690: add      w8, w8, #0x72c
    0x10027f694: adrp     x9, #0x1003e3000
    0x10027f698: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x10027f69c: ldr      x8, [x9, w8, uxtw #3]
    0x10027f6a0: mov      x0, x25
    0x10027f6a4: mov      x17, #0x76e3
    0x10027f6a8: blraa    x8, x17
    0x10027f6ac: adrp     x8, #0x100400000
    0x10027f6b0: ldr      w8, [x8, #0xae8]
    0x10027f6b4: adrp     x9, #0x100400000
    0x10027f6b8: ldr      w9, [x9, #0xae0]
    0x10027f6bc: sub      w8, w9, w8
    0x10027f6c0: mov      x9, #0x365d
    0x10027f6c4: movk     x9, #0x5bfd, lsl #16
    0x10027f6c8: movk     x9, #0x8d9c, lsl #32
    0x10027f6cc: movk     x9, #0xc9a, lsl #48
    0x10027f6d0: eor      w8, w8, w9
    0x10027f6d4: mul      w8, w8, w22
    0x10027f6d8: adrp     x9, #0x1003a3000
    0x10027f6dc: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x10027f6e0: add      x9, x9, w8, uxtb
    0x10027f6e4: ldrb     w9, [x9]
    0x10027f6e8: mov      w10, #0x72
    0x10027f6ec: eor      w9, w9, w10
    0x10027f6f0: adrp     x10, #0x1003a3000
    0x10027f6f4: add      x10, x10, #0x580  ; ptr 0x1003a3580
    0x10027f6f8: ldrb     w9, [x10, w9, uxtw]
    0x10027f6fc: ldr      w0, [sp, #0x99c]
    0x10027f700: eor      w8, w8, w9
    0x10027f704: and      w8, w8, #0xff
    0x10027f708: add      w8, w8, #0x746
    0x10027f70c: adrp     x9, #0x1003e3000
    0x10027f710: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x10027f714: ldr      x8, [x9, w8, uxtw #3]
    0x10027f718: mov      x17, #0x76e3
    0x10027f71c: blraa    x8, x17
    0x10027f720: sub      w8, w19, #0x2b9
    0x10027f724: mov      w9, #0x87
    0x10027f728: orr      w9, w8, w9
    0x10027f72c: add      w10, w19, #0x192
    0x10027f730: adrp     x8, #0x100400000
    0x10027f734: ldr      w8, [x8, #0xe8]
    0x10027f738: mov      w11, #0x2a41
    0x10027f73c: movk     w11, #0x2c9b, lsl #16
    0x10027f740: cmp      w8, w11
    0x10027f744: cset     w11, eq
## target 0x10027f638
    0x10027f638: adrp     x8, #0x100400000
    0x10027f63c: ldr      w8, [x8, #0xae8]
    0x10027f640: adrp     x9, #0x100400000
    0x10027f644: ldr      w9, [x9, #0xae0]
    0x10027f648: add      w8, w9, w8
    0x10027f64c: mov      x9, #0x365d
    0x10027f650: movk     x9, #0x5bfd, lsl #16
    0x10027f654: movk     x9, #0x8d9c, lsl #32
    0x10027f658: movk     x9, #0xc9a, lsl #48
    0x10027f65c: eor      w8, w8, w9
    0x10027f660: mul      w8, w8, w22
    0x10027f664: adrp     x9, #0x1003a3000
    0x10027f668: add      x9, x9, #0xe80  ; ptr 0x1003a3e80
    0x10027f66c: add      x9, x9, w8, uxtb
    0x10027f670: ldrb     w9, [x9]
    0x10027f674: mov      w10, #0xe8
    0x10027f678: eor      w9, w9, w10
    0x10027f67c: adrp     x10, #0x1003a3000
    0x10027f680: add      x10, x10, #0xf80  ; ptr 0x1003a3f80
    0x10027f684: ldrb     w9, [x10, w9, uxtw]
    0x10027f688: eor      w8, w8, w9
    0x10027f68c: and      w8, w8, #0xff
    0x10027f690: add      w8, w8, #0x72c
    0x10027f694: adrp     x9, #0x1003e3000
    0x10027f698: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x10027f69c: ldr      x8, [x9, w8, uxtw #3]
    0x10027f6a0: mov      x0, x25
    0x10027f6a4: mov      x17, #0x76e3
    0x10027f6a8: blraa    x8, x17
    0x10027f6ac: adrp     x8, #0x100400000
    0x10027f6b0: ldr      w8, [x8, #0xae8]
    0x10027f6b4: adrp     x9, #0x100400000
    0x10027f6b8: ldr      w9, [x9, #0xae0]
    0x10027f6bc: sub      w8, w9, w8
    0x10027f6c0: mov      x9, #0x365d
    0x10027f6c4: movk     x9, #0x5bfd, lsl #16
    0x10027f6c8: movk     x9, #0x8d9c, lsl #32
    0x10027f6cc: movk     x9, #0xc9a, lsl #48
    0x10027f6d0: eor      w8, w8, w9
    0x10027f6d4: mul      w8, w8, w22
    0x10027f6d8: adrp     x9, #0x1003a3000
    0x10027f6dc: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x10027f6e0: add      x9, x9, w8, uxtb
    0x10027f6e4: ldrb     w9, [x9]
    0x10027f6e8: mov      w10, #0x72
    0x10027f6ec: eor      w9, w9, w10
    0x10027f6f0: adrp     x10, #0x1003a3000
    0x10027f6f4: add      x10, x10, #0x580  ; ptr 0x1003a3580
    0x10027f6f8: ldrb     w9, [x10, w9, uxtw]
    0x10027f6fc: ldr      w0, [sp, #0x99c]
    0x10027f700: eor      w8, w8, w9
    0x10027f704: and      w8, w8, #0xff
    0x10027f708: add      w8, w8, #0x746
    0x10027f70c: adrp     x9, #0x1003e3000
    0x10027f710: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x10027f714: ldr      x8, [x9, w8, uxtw #3]
    0x10027f718: mov      x17, #0x76e3
    0x10027f71c: blraa    x8, x17
    0x10027f720: sub      w8, w19, #0x2b9
    0x10027f724: mov      w9, #0x87
    0x10027f728: orr      w9, w8, w9
    0x10027f72c: add      w10, w19, #0x192
    0x10027f730: adrp     x8, #0x100400000
    0x10027f734: ldr      w8, [x8, #0xe8]
    0x10027f738: mov      w11, #0x2a41
    0x10027f73c: movk     w11, #0x2c9b, lsl #16
    0x10027f740: cmp      w8, w11
    0x10027f744: cset     w11, eq
    0x10027f748: mov      w12, #0x1ad
    0x10027f74c: eor      w12, w9, w12
    0x10027f750: mul      w11, w11, w12
    0x10027f754: eor      w10, w11, w10
## target 0x10027f720
    0x10027f720: sub      w8, w19, #0x2b9
    0x10027f724: mov      w9, #0x87
    0x10027f728: orr      w9, w8, w9
    0x10027f72c: add      w10, w19, #0x192
    0x10027f730: adrp     x8, #0x100400000
    0x10027f734: ldr      w8, [x8, #0xe8]
    0x10027f738: mov      w11, #0x2a41
    0x10027f73c: movk     w11, #0x2c9b, lsl #16
    0x10027f740: cmp      w8, w11
    0x10027f744: cset     w11, eq
    0x10027f748: mov      w12, #0x1ad
    0x10027f74c: eor      w12, w9, w12
    0x10027f750: mul      w11, w11, w12
    0x10027f754: eor      w10, w11, w10
    0x10027f758: adrp     x11, #0x1003e3000
    0x10027f75c: add      x11, x11, #0xfb0  ; ptr 0x1003e3fb0
    0x10027f760: ldr      x10, [x11, w10, sxtw #3]
    0x10027f764: mov      x17, #0xeb75
    0x10027f768: braa     x10, x17
    0x10027f76c: str      x24, [sp, #0x858]
    0x10027f770: mov      w26, #-0xa794
    0x10027f774: b        #0x10028007c
    0x10027f778: add      x4, x23, #0x4c
    0x10027f77c: add      x10, sp, #0xcf0
    0x10027f780: add      x2, x10, x24
    0x10027f784: mov      w10, #0xb036
    0x10027f788: movk     w10, #0xe4a1, lsl #16
    0x10027f78c: ldr      w11, [sp, #0x548]
    0x10027f790: eor      w10, w11, w10
    0x10027f794: str      w10, [x2]
    0x10027f798: mov      w10, #0x58ad
    0x10027f79c: ldr      w11, [sp, #0x558]
    0x10027f7a0: eor      w10, w11, w10
    0x10027f7a4: strh     w10, [x2, #4]
    0x10027f7a8: add      x11, x2, #6
    0x10027f7ac: mov      x10, #0x2435
    0x10027f7b0: movk     x10, #0xeb6, lsl #16
    0x10027f7b4: movk     x10, #0xb1a9, lsl #32
    0x10027f7b8: movk     x10, #0xa82, lsl #48
    0x10027f7bc: ldr      x12, [sp, #0x538]
    0x10027f7c0: add      x12, x12, x10
    0x10027f7c4: mov      w13, #0x2f
    0x10027f7c8: mov      w10, #0x72b
    0x10027f7cc: eor      w10, w9, w10
    0x10027f7d0: mov      x14, #0xdd60
    0x10027f7d4: movk     x14, #0xf149, lsl #16
    0x10027f7d8: movk     x14, #0x4e56, lsl #32
    0x10027f7dc: movk     x14, #0xf57d, lsl #48
    0x10027f7e0: eor      x14, x10, x14
    0x10027f7e4: mov      w15, #0x706
    0x10027f7e8: adrp     x6, #0x1003e3000
    0x10027f7ec: add      x6, x6, #0xfb0  ; ptr 0x1003e3fb0
    0x10027f7f0: add      x16, x12, x14
    0x10027f7f4: ldrb     w16, [x16]
    0x10027f7f8: strb     w16, [x11], #1
    0x10027f7fc: cmp      x13, #0
    0x10027f800: cset     w16, eq
    0x10027f804: mul      w16, w16, w15
    0x10027f808: eor      w16, w16, w9
    0x10027f80c: ldr      x0, [x6, w16, sxtw #3]
    0x10027f810: mov      x17, #0x2b51
    0x10027f814: braa     x0, x17
    0x10027f818: sub      x13, x13, #1
    0x10027f81c: add      x12, x12, #1
    0x10027f820: add      x16, x12, x14
    0x10027f824: ldrb     w16, [x16]
    0x10027f828: strb     w16, [x11], #1
    0x10027f82c: cmp      x13, #0
    0x10027f830: cset     w16, eq
    0x10027f834: mul      w16, w16, w15
    0x10027f838: eor      w16, w16, w9
    0x10027f83c: ldr      x0, [x6, w16, sxtw #3]
## target 0x10027fb04
    0x10027fb04: ldr      x8, [sp, #0xa90]
    0x10027fb08: add      x21, x8, #0x70
    0x10027fb0c: add      x3, x8, #0x50
    0x10027fb10: mov      w9, #0x100
    0x10027fb14: str      x9, [sp, #0xa38]
    0x10027fb18: ldrb     w9, [x23, #0xc]
    0x10027fb1c: eor      w9, w9, #0x66666666
    0x10027fb20: strb     w9, [x8, #0x50]
    0x10027fb24: ldrb     w9, [x23, #0xd]
    0x10027fb28: eor      w9, w9, #0x66666666
    0x10027fb2c: strb     w9, [x8, #0x51]
    0x10027fb30: ldrb     w9, [x23, #0xe]
    0x10027fb34: eor      w9, w9, #0x66666666
    0x10027fb38: strb     w9, [x8, #0x52]
    0x10027fb3c: ldrb     w9, [x23, #0xf]
    0x10027fb40: eor      w9, w9, #0x66666666
    0x10027fb44: strb     w9, [x8, #0x53]
    0x10027fb48: ldrb     w9, [x23, #0x10]
    0x10027fb4c: eor      w9, w9, #0x66666666
    0x10027fb50: strb     w9, [x8, #0x54]
    0x10027fb54: ldrb     w9, [x23, #0x11]
    0x10027fb58: add      w10, w24, #0x25b
    0x10027fb5c: mov      w11, #0xaf
    0x10027fb60: eor      w9, w9, w11
    0x10027fb64: eor      w9, w10, w9
    0x10027fb68: strb     w9, [x8, #0x55]
    0x10027fb6c: ldrb     w9, [x23, #0x12]
    0x10027fb70: eor      w9, w9, #0x66666666
    0x10027fb74: strb     w9, [x8, #0x56]
    0x10027fb78: ldrb     w9, [x23, #0x13]
    0x10027fb7c: eor      w9, w9, #0x66666666
    0x10027fb80: strb     w9, [x8, #0x57]
    0x10027fb84: ldrb     w9, [x23, #0x14]
    0x10027fb88: eor      w9, w9, #0x66666666
    0x10027fb8c: strb     w9, [x8, #0x58]
    0x10027fb90: ldrb     w9, [x23, #0x15]
    0x10027fb94: eor      w9, w9, #0x66666666
    0x10027fb98: strb     w9, [x8, #0x59]
    0x10027fb9c: ldrb     w9, [x23, #0x16]
    0x10027fba0: eor      w9, w9, #0x66666666
    0x10027fba4: strb     w9, [x8, #0x5a]
    0x10027fba8: ldrb     w9, [x23, #0x17]
    0x10027fbac: eor      w9, w9, #0x66666666
    0x10027fbb0: strb     w9, [x8, #0x5b]
    0x10027fbb4: ldrb     w9, [x23, #0x18]
    0x10027fbb8: eor      w9, w9, #0x66666666
    0x10027fbbc: strb     w9, [x8, #0x5c]
    0x10027fbc0: ldrb     w9, [x23, #0x19]
    0x10027fbc4: eor      w9, w9, #0x66666666
    0x10027fbc8: strb     w9, [x8, #0x5d]
    0x10027fbcc: ldrb     w9, [x23, #0x1a]
    0x10027fbd0: eor      w9, w9, #0x66666666
    0x10027fbd4: strb     w9, [x8, #0x5e]
    0x10027fbd8: ldrb     w9, [x23, #0x1b]
    0x10027fbdc: eor      w9, w9, #0x66666666
    0x10027fbe0: strb     w9, [x8, #0x5f]
    0x10027fbe4: ldrb     w9, [x23, #0x1c]
    0x10027fbe8: eor      w9, w9, #0x66666666
    0x10027fbec: strb     w9, [x8, #0x60]
    0x10027fbf0: ldrb     w9, [x23, #0x1d]
    0x10027fbf4: eor      w9, w9, #0x66666666
    0x10027fbf8: strb     w9, [x8, #0x61]
    0x10027fbfc: ldrb     w9, [x23, #0x1e]
    0x10027fc00: eor      w9, w9, #0x66666666
    0x10027fc04: strb     w9, [x8, #0x62]
    0x10027fc08: ldrb     w9, [x23, #0x1f]
    0x10027fc0c: eor      w9, w9, #0x66666666
    0x10027fc10: strb     w9, [x8, #0x63]
    0x10027fc14: ldrb     w9, [x23, #0x20]
    0x10027fc18: eor      w9, w9, #0x66666666
    0x10027fc1c: strb     w9, [x8, #0x64]
    0x10027fc20: ldrb     w9, [x23, #0x21]
## target 0x100280290
    0x100280290: str      w30, [sp, #0x558]
    0x100280294: mov      w11, #0x3411
    0x100280298: movk     w11, #0x5192, lsl #16
    0x10028029c: add      w8, w13, w11
    0x1002802a0: mov      w9, #0xef91
    0x1002802a4: movk     w9, #0x1486, lsl #16
    0x1002802a8: mov      w10, #0x5f4e
    0x1002802ac: movk     w10, #0x8d8e, lsl #16
    0x1002802b0: str      w10, [sp, #0x1718]
    0x1002802b4: str      w9, [sp, #0x171c]
    0x1002802b8: adrp     x9, #0x100400000
    0x1002802bc: ldr      w9, [x9, #0xab8]
    0x1002802c0: mov      w10, #0xe0c
    0x1002802c4: movk     w10, #0xa2f5, lsl #16
    0x1002802c8: add      w9, w9, w10
    0x1002802cc: str      w9, [sp, #0x71c]
    0x1002802d0: ldr      w19, [x23, #0xec]
    0x1002802d4: mov      w9, #0x58
    0x1002802d8: eor      w9, w8, w9
    0x1002802dc: sub      w10, w8, #0x2f
    0x1002802e0: add      w11, w11, #0x34a
    0x1002802e4: eor      w11, w8, w11
    0x1002802e8: ldr      x11, [x7, w11, sxtw #3]
    0x1002802ec: str      x11, [sp, #0xa98]
    0x1002802f0: mov      w11, #0x897
    0x1002802f4: movk     w11, #0x29bd, lsl #16
    0x1002802f8: str      x11, [sp, #0xaa8]
    0x1002802fc: str      x19, [sp, #0xab8]
    0x100280300: str      w9, [sp, #0xaa0]
    0x100280304: str      wzr, [sp, #0xaa4]
    0x100280308: str      w10, [sp, #0xab0]
    0x10028030c: str      w8, [sp, #0xac0]
    0x100280310: sub      x8, x29, #0xb8
    0x100280314: mov      x10, #0x210d
    0x100280318: movk     x10, #0x2217, lsl #16
    0x10028031c: movk     x10, #0xb539, lsl #32
    0x100280320: movk     x10, #0x26a4, lsl #48
    0x100280324: orr      w9, w10, w8
    0x100280328: and      w8, w8, w10
    0x10028032c: sub      w8, w9, w8
    0x100280330: mov      w9, #0x2ddd
    0x100280334: movk     w9, #0xb621, lsl #16
    0x100280338: eor      w8, w8, w9
    0x10028033c: mov      w9, #0x642d
    0x100280340: movk     w9, #0x5ec, lsl #16
    0x100280344: mov      w10, #0x958d
    0x100280348: movk     w10, #0xc8e3, lsl #16
    0x10028034c: madd     w8, w8, w9, w10
    0x100280350: add      w8, w8, w13
    0x100280354: stur     w8, [x29, #-0xb8]
    0x100280358: add      x8, sp, #0xa98
    0x10028035c: stur     x8, [x29, #-0xb0]
    0x100280360: adrp     x8, #0x100400000
    0x100280364: ldr      x8, [x8, #0xac8]
    0x100280368: ldr      w9, [x27, #0xae8]
    0x10028036c: ldr      w10, [x28, #0xae0]
    0x100280370: sub      w9, w10, w9
    0x100280374: eor      w9, w9, w20
    0x100280378: mul      w9, w9, w24
    0x10028037c: adrp     x10, #0x1003a3000
    0x100280380: add      x10, x10, #0x480  ; ptr 0x1003a3480
    0x100280384: add      x10, x10, w9, uxtb
    0x100280388: ldrb     w10, [x10]
    0x10028038c: mov      w11, #0x97
    0x100280390: eor      w10, w10, w11
    0x100280394: adrp     x11, #0x1003a3000
    0x100280398: add      x11, x11, #0x580  ; ptr 0x1003a3580
    0x10028039c: ldrb     w10, [x11, w10, uxtw]
    0x1002803a0: str      x8, [sp, #0xbf0]
    0x1002803a4: eor      w8, w9, w10
    0x1002803a8: and      w8, w8, #0xff
    0x1002803ac: add      w8, w8, #0x754
## target 0x1002805cc
    0x1002805cc: add      w17, w3, w1
    0x1002805d0: add      w17, w17, w2
    0x1002805d4: sub      w17, w17, w4
    0x1002805d8: add      w17, w17, w16
    0x1002805dc: add      w1, w1, #1
    0x1002805e0: add      w9, w9, #1
    0x1002805e4: b        #0x100280564
    0x1002805e8: mov      x19, x9
    0x1002805ec: add      w9, w19, #0x218
    0x1002805f0: mov      w10, #0xe2
    0x1002805f4: adrp     x17, #0x100400000
    0x1002805f8: add      x17, x17, #0xf0  ; ptr 0x1004000f0
    0x1002805fc: ldr      w11, [x17]
    0x100280600: sub      w8, w9, #0x218
    0x100280604: mov      w12, #0x5ff4
    0x100280608: movk     w12, #0x964d, lsl #16
    0x10028060c: sub      w12, w12, #0x3b7
    0x100280610: eor      w12, w8, w12
    0x100280614: mov      w13, #0xa
    0x100280618: add      x14, sp, #1, lsl #12
    0x10028061c: add      x14, x14, #0x718
    0x100280620: mov      w15, #0x1314
    0x100280624: movk     w15, #0xba7e, lsl #16
    0x100280628: mov      w16, #0x3f4
    0x10028062c: mov      x0, x17
    0x100280630: mov      w5, #0x98b5
    0x100280634: movk     w5, #0x6fe0, lsl #16
    0x100280638: and      w1, w11, #0x80000000
    0x10028063c: ldr      w11, [x0, #4]!
    0x100280640: and      w2, w11, #0x7ffffffe
    0x100280644: orr      w1, w2, w1
    0x100280648: eor      w1, w12, w1
    0x10028064c: add      w2, w5, #9
    0x100280650: and      w2, w1, w2
    0x100280654: and      w3, w11, w13
    0x100280658: eor      w2, w2, w3
    0x10028065c: add      w1, w1, w5
    0x100280660: sub      w1, w1, w2, lsl #1
    0x100280664: ldr      w2, [x17, #0x634]
    0x100280668: and      x3, x11, #1
    0x10028066c: add      x3, x14, x3, lsl #2
    0x100280670: ldr      w3, [x3]
    0x100280674: eor      w2, w2, w3
    0x100280678: eor      w1, w2, w1, lsr #1
    0x10028067c: eor      w1, w1, w15
    0x100280680: str      w1, [x17]
    0x100280684: cmp      x10, #0
    0x100280688: cset     w17, eq
    0x10028068c: mul      w17, w17, w16
    0x100280690: eor      w17, w17, w9
    0x100280694: ldr      x1, [x4, w17, sxtw #3]
    0x100280698: mov      x17, #0x83bc
    0x10028069c: braa     x1, x17
    0x1002806a0: sub      x10, x10, #1
    0x1002806a4: mov      x17, x0
    0x1002806a8: b        #0x100280638
    0x1002806ac: adrp     x0, #0x100400000
    0x1002806b0: add      x0, x0, #0xf0  ; ptr 0x1004000f0
    0x1002806b4: ldr      w10, [x0, #0x38c]
    0x1002806b8: mov      w11, #0x18b
    0x1002806bc: mov      w9, #0x34d
    0x1002806c0: eor      w9, w8, w9
    0x1002806c4: lsl      w12, w9, #3
    0x1002806c8: sub      w9, w12, w9
    0x1002806cc: mov      w12, #0x752c
    0x1002806d0: movk     w12, #0xa48b, lsl #16
    0x1002806d4: add      w12, w9, w12
    0x1002806d8: mov      w13, #0xbc65
    0x1002806dc: movk     w13, #0xd245, lsl #16
    0x1002806e0: add      x14, sp, #1, lsl #12
    0x1002806e4: add      x14, x14, #0x718
    0x1002806e8: mov      w15, #0x817c
## target 0x10028081c
    0x10028081c: mov      w9, #0xe36e
    0x100280820: movk     w9, #0x5539, lsl #16
    0x100280824: add      w8, w8, w9
    0x100280828: str      wzr, [sp, #0x71c]
    0x10028082c: b        #0x100280a2c
    0x100280830: mov      w8, #0x3b0
    0x100280834: eor      w23, w10, w8
    0x100280838: ldr      w8, [x27, #0xae8]
    0x10028083c: ldr      w9, [x28, #0xae0]
    0x100280840: add      w8, w9, w8
    0x100280844: eor      w8, w8, w20
    0x100280848: mul      w8, w8, w24
    0x10028084c: adrp     x9, #0x1003a3000
    0x100280850: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x100280854: add      x9, x9, w8, uxtb
    0x100280858: ldrb     w9, [x9]
    0x10028085c: mov      w10, #0x72
    0x100280860: eor      w9, w9, w10
    0x100280864: adrp     x10, #0x1003a3000
    0x100280868: add      x10, x10, #0x580  ; ptr 0x1003a3580
    0x10028086c: ldrb     w9, [x10, w9, uxtw]
    0x100280870: str      w11, [sp, #0x71c]
    0x100280874: eor      w8, w8, w9
    0x100280878: and      w8, w8, #0xff
    0x10028087c: add      w8, w8, #0x736
    0x100280880: ldr      x8, [x6, w8, uxtw #3]
    0x100280884: add      x0, x26, #0x10
    0x100280888: mov      x1, #0
    0x10028088c: mov      x17, #0x76e3
    0x100280890: blraa    x8, x17
    0x100280894: ldur     w8, [x26, #0x10]
    0x100280898: mov      w19, #0xc946
    0x10028089c: movk     w19, #0xeaf7, lsl #16
    0x1002808a0: and      w9, w19, w8, lsl #1
    0x1002808a4: mov      w21, #0xe4a3
    0x1002808a8: movk     w21, #0x757b, lsl #16
    0x1002808ac: add      w10, w21, w23
    0x1002808b0: add      w8, w10, w8
    0x1002808b4: sub      w8, w8, w9
    0x1002808b8: ldr      w9, [x26, #0x18]
    0x1002808bc: and      w10, w19, w9, lsl #1
    0x1002808c0: add      w9, w9, w21
    0x1002808c4: sub      w9, w9, w10
    0x1002808c8: ldr      w10, [x27, #0xae8]
    0x1002808cc: ldr      w11, [x28, #0xae0]
    0x1002808d0: eor      w10, w10, w20
    0x1002808d4: eor      w10, w10, w11
    0x1002808d8: mul      w10, w10, w24
    0x1002808dc: adrp     x11, #0x1003a3000
    0x1002808e0: add      x11, x11, #0xe80  ; ptr 0x1003a3e80
    0x1002808e4: add      x11, x11, w10, uxtb
    0x1002808e8: ldrb     w11, [x11]
    0x1002808ec: mov      w12, #0xe8
    0x1002808f0: eor      w11, w11, w12
    0x1002808f4: sub      w8, w8, #0x3c9
    0x1002808f8: adrp     x12, #0x1003a3000
    0x1002808fc: add      x12, x12, #0xf80  ; ptr 0x1003a3f80
    0x100280900: ldrb     w11, [x12, w11, uxtw]
    0x100280904: stp      w9, w8, [x26, #4]
    0x100280908: eor      w8, w10, w11
    0x10028090c: and      w8, w8, #0xff
    0x100280910: add      w8, w8, #0x71f
    0x100280914: adrp     x9, #0x1003e3000
    0x100280918: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x10028091c: ldr      x8, [x9, w8, uxtw #3]
    0x100280920: mov      x17, #0xf5d9
    0x100280924: blraa    x8, x17
    0x100280928: and      w8, w19, w0, lsl #1
    0x10028092c: add      w9, w0, w21
    0x100280930: sub      w8, w9, w8
    0x100280934: ldr      w9, [x27, #0xae8]
    0x100280938: ldr      w10, [x28, #0xae0]
## target 0x100280830
    0x100280830: mov      w8, #0x3b0
    0x100280834: eor      w23, w10, w8
    0x100280838: ldr      w8, [x27, #0xae8]
    0x10028083c: ldr      w9, [x28, #0xae0]
    0x100280840: add      w8, w9, w8
    0x100280844: eor      w8, w8, w20
    0x100280848: mul      w8, w8, w24
    0x10028084c: adrp     x9, #0x1003a3000
    0x100280850: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x100280854: add      x9, x9, w8, uxtb
    0x100280858: ldrb     w9, [x9]
    0x10028085c: mov      w10, #0x72
    0x100280860: eor      w9, w9, w10
    0x100280864: adrp     x10, #0x1003a3000
    0x100280868: add      x10, x10, #0x580  ; ptr 0x1003a3580
    0x10028086c: ldrb     w9, [x10, w9, uxtw]
    0x100280870: str      w11, [sp, #0x71c]
    0x100280874: eor      w8, w8, w9
    0x100280878: and      w8, w8, #0xff
    0x10028087c: add      w8, w8, #0x736
    0x100280880: ldr      x8, [x6, w8, uxtw #3]
    0x100280884: add      x0, x26, #0x10
    0x100280888: mov      x1, #0
    0x10028088c: mov      x17, #0x76e3
    0x100280890: blraa    x8, x17
    0x100280894: ldur     w8, [x26, #0x10]
    0x100280898: mov      w19, #0xc946
    0x10028089c: movk     w19, #0xeaf7, lsl #16
    0x1002808a0: and      w9, w19, w8, lsl #1
    0x1002808a4: mov      w21, #0xe4a3
    0x1002808a8: movk     w21, #0x757b, lsl #16
    0x1002808ac: add      w10, w21, w23
    0x1002808b0: add      w8, w10, w8
    0x1002808b4: sub      w8, w8, w9
    0x1002808b8: ldr      w9, [x26, #0x18]
    0x1002808bc: and      w10, w19, w9, lsl #1
    0x1002808c0: add      w9, w9, w21
    0x1002808c4: sub      w9, w9, w10
    0x1002808c8: ldr      w10, [x27, #0xae8]
    0x1002808cc: ldr      w11, [x28, #0xae0]
    0x1002808d0: eor      w10, w10, w20
    0x1002808d4: eor      w10, w10, w11
    0x1002808d8: mul      w10, w10, w24
    0x1002808dc: adrp     x11, #0x1003a3000
    0x1002808e0: add      x11, x11, #0xe80  ; ptr 0x1003a3e80
    0x1002808e4: add      x11, x11, w10, uxtb
    0x1002808e8: ldrb     w11, [x11]
    0x1002808ec: mov      w12, #0xe8
    0x1002808f0: eor      w11, w11, w12
    0x1002808f4: sub      w8, w8, #0x3c9
    0x1002808f8: adrp     x12, #0x1003a3000
    0x1002808fc: add      x12, x12, #0xf80  ; ptr 0x1003a3f80
    0x100280900: ldrb     w11, [x12, w11, uxtw]
    0x100280904: stp      w9, w8, [x26, #4]
    0x100280908: eor      w8, w10, w11
    0x10028090c: and      w8, w8, #0xff
    0x100280910: add      w8, w8, #0x71f
    0x100280914: adrp     x9, #0x1003e3000
    0x100280918: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x10028091c: ldr      x8, [x9, w8, uxtw #3]
    0x100280920: mov      x17, #0xf5d9
    0x100280924: blraa    x8, x17
    0x100280928: and      w8, w19, w0, lsl #1
    0x10028092c: add      w9, w0, w21
    0x100280930: sub      w8, w9, w8
    0x100280934: ldr      w9, [x27, #0xae8]
    0x100280938: ldr      w10, [x28, #0xae0]
    0x10028093c: sub      w9, w10, w9
    0x100280940: eor      w9, w9, w20
    0x100280944: mov      w22, #0x893d
    0x100280948: movk     w22, #0xda48, lsl #16
    0x10028094c: mul      w9, w9, w24
## target 0x100280fbc
    0x100280fbc: ldr      x9, [sp, #0x4d0]
    0x100280fc0: str      x9, [sp, #0x858]
    0x100280fc4: str      x11, [sp, #0x5a0]
    0x100280fc8: ldr      w9, [x27, #0xae8]
    0x100280fcc: ldr      w10, [x28, #0xae0]
    0x100280fd0: add      w9, w10, w9
    0x100280fd4: eor      w9, w9, w20
    0x100280fd8: mul      w9, w9, w24
    0x100280fdc: adrp     x10, #0x1003a3000
    0x100280fe0: add      x10, x10, #0xa80  ; ptr 0x1003a3a80
    0x100280fe4: add      x10, x10, w9, uxtb
    0x100280fe8: ldrb     w10, [x10]
    0x100280fec: mov      w11, #0x73
    0x100280ff0: eor      w10, w10, w11
    0x100280ff4: adrp     x11, #0x1003a3000
    0x100280ff8: add      x11, x11, #0xb80  ; ptr 0x1003a3b80
    0x100280ffc: ldrb     w10, [x11, w10, uxtw]
    0x100281000: sub      w20, w13, #0x305
    0x100281004: ldr      x11, [sp, #0x578]
    0x100281008: str      x11, [sp, #0x7b0]
    0x10028100c: eor      w9, w9, w10
    0x100281010: and      w9, w9, #0xff
    0x100281014: add      w9, w9, #0x6f8
    0x100281018: ldr      x9, [x7, w9, uxtw #3]
    0x10028101c: mov      x19, x8
    0x100281020: mov      x0, x22
    0x100281024: mov      x17, #0xb02
    0x100281028: blraa    x9, x17
    0x10028102c: adrp     x7, #0x1003e3000
    0x100281030: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x100281034: mov      x8, x19
    0x100281038: str      xzr, [sp, #0x690]
    0x10028103c: ldr      x26, [sp, #0x4d8]
    0x100281040: mov      w9, #0x120
    0x100281044: eor      w9, w20, w9
    0x100281048: mov      w10, #0x39
    0x10028104c: mul      w19, w9, w10
    0x100281050: mov      w9, #0x156
    0x100281054: eor      w9, w20, w9
    0x100281058: add      w9, w9, w9, lsl #2
    0x10028105c: ldr      x28, [sp, #0x778]
    0x100281060: cmp      x28, #0
    0x100281064: cset     w10, eq
    0x100281068: eor      w10, w10, w9
    0x10028106c: and      w10, w10, #1
    0x100281070: mov      w11, #0x3ab
    0x100281074: eor      w11, w19, w11
    0x100281078: mul      w10, w10, w11
    0x10028107c: eor      w10, w10, w20
    0x100281080: ldr      x10, [x7, w10, sxtw #3]
    0x100281084: mov      x25, x7
    0x100281088: mov      x17, #0x68b8
    0x10028108c: braa     x10, x17
    0x100281090: str      x26, [sp, #0x4d8]
    0x100281094: mov      w3, #0x897
    0x100281098: movk     w3, #0x29bd, lsl #16
    0x10028109c: mov      w4, #0x5733
    0x1002810a0: movk     w4, #0xc75f, lsl #16
    0x1002810a4: mov      w5, #0x4af1
    0x1002810a8: movk     w5, #0x22de, lsl #16
    0x1002810ac: mov      w10, #0xcdfc
    0x1002810b0: movk     w10, #0x7fb6, lsl #16
    0x1002810b4: add      w9, w9, w10
    0x1002810b8: mov      w10, #0x3646
    0x1002810bc: movk     w10, #0x8049, lsl #16
    0x1002810c0: and      w10, w9, w10
    0x1002810c4: mov      x9, #0xe3bb
    0x1002810c8: movk     x9, #0xfff7, lsl #16
    0x1002810cc: movk     x9, #0xbf75, lsl #32
    0x1002810d0: movk     x9, #0x5ff7, lsl #48
    0x1002810d4: add      x11, sp, #0x7ec  ; ptr 0x1003a37ec
    0x1002810d8: eor      x9, x11, x9
## target 0x1002821d4
    0x1002821d4: mov      w8, #0x60cb
    0x1002821d8: movk     w8, #0x864b, lsl #16
    0x1002821dc: eor      w9, w12, w8
    0x1002821e0: adrp     x1, #0x100400000
    0x1002821e4: add      x1, x1, #0xf0  ; ptr 0x1004000f0
    0x1002821e8: ldr      w10, [x1, #0x38c]
    0x1002821ec: mov      w11, #0x18b
    0x1002821f0: sub      w8, w9, #0x18b
    0x1002821f4: mov      w12, #0x19b
    0x1002821f8: eor      w12, w8, w12
    0x1002821fc: mov      w13, #0xa250
    0x100282200: movk     w13, #0xc021, lsl #16
    0x100282204: mov      w14, #0xd128
    0x100282208: movk     w14, #0x6010, lsl #16
    0x10028220c: add      x15, sp, #0xcd0
    0x100282210: mov      w16, #0xfdfd
    0x100282214: movk     w16, #0xa839, lsl #16
    0x100282218: mov      w0, #0x418
    0x10028221c: and      w17, w10, #0x80000000
    0x100282220: ldr      w10, [x1, #0x390]
    0x100282224: and      w2, w10, #0x7ffffffe
    0x100282228: orr      w17, w2, w17
    0x10028222c: eor      w17, w17, w5
    0x100282230: lsl      w2, w17, w12
    0x100282234: and      w2, w2, w13
    0x100282238: sub      w17, w17, w2
    0x10028223c: add      w17, w17, w14
    0x100282240: ldr      w2, [x1]
    0x100282244: and      x3, x10, #1
    0x100282248: add      x3, x15, x3, lsl #2
    0x10028224c: ldr      w3, [x3]
    0x100282250: eor      w2, w2, w3
    0x100282254: eor      w17, w2, w17, lsr #1
    0x100282258: eor      w17, w17, w16
    0x10028225c: str      w17, [x1, #0x38c]
    0x100282260: cmp      x11, #0
    0x100282264: cset     w17, eq
    0x100282268: mul      w17, w17, w0
    0x10028226c: eor      w17, w17, w9
    0x100282270: ldr      x2, [x4, w17, sxtw #3]
    0x100282274: mov      x17, #0x33a1
    0x100282278: braa     x2, x17
    0x10028227c: add      x1, x1, #4
    0x100282280: sub      x11, x11, #1
    0x100282284: b        #0x10028221c
    0x100282288: mov      w12, #0x85
    0x10028228c: eor      w13, w2, w12
    0x100282290: mov      w12, #0xea18
    0x100282294: movk     w12, #0xd938, lsl #16
    0x100282298: add      w12, w25, w12
    0x10028229c: udiv     w14, w12, w9
    0x1002822a0: msub     w12, w14, w9, w12
    0x1002822a4: add      x12, x26, x12
    0x1002822a8: mov      x14, #-0x13aa
    0x1002822ac: movk     x14, #0xd938, lsl #16
    0x1002822b0: eor      x14, x13, x14
    0x1002822b4: add      x14, x14, x25
    0x1002822b8: ldr      x8, [sp, #0x570]
    0x1002822bc: ldrb     w14, [x8, x14]
    0x1002822c0: ldrb     w15, [x12]
    0x1002822c4: eor      w14, w15, w14
    0x1002822c8: eor      w14, w14, #0xf0
    0x1002822cc: strb     w14, [x12]
    0x1002822d0: add      x25, x25, #1
    0x1002822d4: mov      w8, #0x15e8
    0x1002822d8: movk     w8, #0x26c7, lsl #16
    0x1002822dc: add      x12, x8, #0x40
    0x1002822e0: cmp      x25, x12
    0x1002822e4: cset     w12, ne
    0x1002822e8: orr      w12, w2, w12, lsl #2
    0x1002822ec: ldr      x12, [x27, w12, sxtw #3]
    0x1002822f0: mov      w14, #0x2906
## target 0x100282288
    0x100282288: mov      w12, #0x85
    0x10028228c: eor      w13, w2, w12
    0x100282290: mov      w12, #0xea18
    0x100282294: movk     w12, #0xd938, lsl #16
    0x100282298: add      w12, w25, w12
    0x10028229c: udiv     w14, w12, w9
    0x1002822a0: msub     w12, w14, w9, w12
    0x1002822a4: add      x12, x26, x12
    0x1002822a8: mov      x14, #-0x13aa
    0x1002822ac: movk     x14, #0xd938, lsl #16
    0x1002822b0: eor      x14, x13, x14
    0x1002822b4: add      x14, x14, x25
    0x1002822b8: ldr      x8, [sp, #0x570]
    0x1002822bc: ldrb     w14, [x8, x14]
    0x1002822c0: ldrb     w15, [x12]
    0x1002822c4: eor      w14, w15, w14
    0x1002822c8: eor      w14, w14, #0xf0
    0x1002822cc: strb     w14, [x12]
    0x1002822d0: add      x25, x25, #1
    0x1002822d4: mov      w8, #0x15e8
    0x1002822d8: movk     w8, #0x26c7, lsl #16
    0x1002822dc: add      x12, x8, #0x40
    0x1002822e0: cmp      x25, x12
    0x1002822e4: cset     w12, ne
    0x1002822e8: orr      w12, w2, w12, lsl #2
    0x1002822ec: ldr      x12, [x27, w12, sxtw #3]
    0x1002822f0: mov      w14, #0x2906
    0x1002822f4: movk     w14, #0x799b, lsl #16
    0x1002822f8: mov      x17, #0xf1b1
    0x1002822fc: braa     x12, x17
    0x100282300: sub      w12, w13, #0x46
    0x100282304: mov      w8, #0xd6fa
    0x100282308: movk     w8, #0x8664, lsl #16
    0x10028230c: add      w8, w14, w8
    0x100282310: udiv     w15, w8, w9
    0x100282314: msub     w8, w15, w9, w8
    0x100282318: add      x8, x26, x8
    0x10028231c: ldrb     w15, [x8]
    0x100282320: mov      x16, #-0x2906
    0x100282324: movk     x16, #0x8664, lsl #16
    0x100282328: add      x16, x14, x16
    0x10028232c: ldr      x17, [sp, #0x578]
    0x100282330: ldrb     w16, [x17, x16]
    0x100282334: mov      w17, #0xa1
    0x100282338: eor      w16, w16, w17
    0x10028233c: eor      w15, w15, w16
    0x100282340: strb     w15, [x8]
    0x100282344: add      x14, x14, #1
    0x100282348: mov      w8, #0x2906
    0x10028234c: movk     w8, #0x799b, lsl #16
    0x100282350: add      x8, x8, #0x13f
    0x100282354: cmp      x14, x8
    0x100282358: cset     w8, ne
    0x10028235c: mov      w15, #0xe6
    0x100282360: mul      w8, w8, w15
    0x100282364: eor      w8, w8, w13
    0x100282368: ldr      x8, [x27, w8, sxtw #3]
    0x10028236c: mov      x17, #0x4655
    0x100282370: braa     x8, x17
    0x100282374: add      w13, w12, #0x76
    0x100282378: mov      w8, #0x6bc1
    0x10028237c: movk     w8, #0xdb1a, lsl #16
    0x100282380: add      w16, w11, w8
    0x100282384: add      w8, w16, #0xb1
    0x100282388: udiv     w14, w8, w9
    0x10028238c: msub     w8, w14, w9, w8
    0x100282390: add      x14, x26, x8
    0x100282394: add      w8, w16, #0xaa
    0x100282398: udiv     w17, w8, w9
    0x10028239c: ldrb     w15, [x14]
    0x1002823a0: msub     w8, w17, w9, w8
    0x1002823a4: add      x17, x26, x8
## target 0x1002827b8
    0x1002827b8: mov      w16, #0x9cd6
    0x1002827bc: movk     w16, #0x4bae, lsl #16
    0x1002827c0: mov      w11, #0xb70
    0x1002827c4: movk     w11, #0xa629, lsl #16
    0x1002827c8: mov      w12, #0xf3f5
    0x1002827cc: movk     w12, #0x59d6, lsl #16
    0x1002827d0: mov      w13, #0xf3f5
    0x1002827d4: movk     w13, #0x59d6, lsl #16
    0x1002827d8: sub      w14, w10, #4
    0x1002827dc: mov      w8, #0xb540
    0x1002827e0: movk     w8, #0xe6e1, lsl #16
    0x1002827e4: add      w10, w8, #0x10
    0x1002827e8: add      w8, w0, w15
    0x1002827ec: add      w8, w8, w14
    0x1002827f0: mov      w9, #0x632a
    0x1002827f4: movk     w9, #0xb451, lsl #16
    0x1002827f8: add      w15, w16, w9
    0x1002827fc: udiv     w17, w15, w8
    0x100282800: msub     w15, w17, w8, w15
    0x100282804: ldr      x1, [sp, #0x578]
    0x100282808: ldrb     w15, [x1, w15, uxtw]
    0x10028280c: str      w10, [sp, #0x6c4]
    0x100282810: mov      x10, #-0x9cd6
    0x100282814: movk     x10, #0xb451, lsl #16
    0x100282818: add      x17, x16, x10
    0x10028281c: strb     w15, [x22, x17]
    0x100282820: add      x15, x16, #1
    0x100282824: add      x16, x16, #0x13f
    0x100282828: cmp      x15, x16
    0x10028282c: cset     w17, ne
    0x100282830: orr      w17, w14, w17, lsl #2
    0x100282834: ldr      x0, [x7, w17, sxtw #3]
    0x100282838: mov      x17, #0xc5ac
    0x10028283c: braa     x0, x17
    0x100282840: add      w17, w15, w9
    0x100282844: udiv     w0, w17, w8
    0x100282848: msub     w17, w0, w8, w17
    0x10028284c: ldrb     w17, [x1, w17, uxtw]
    0x100282850: add      x0, x15, x10
    0x100282854: strb     w17, [x22, x0]
    0x100282858: add      x15, x15, #1
    0x10028285c: cmp      x15, x16
    0x100282860: cset     w17, ne
    0x100282864: orr      w17, w14, w17, lsl #2
    0x100282868: ldr      x0, [x7, w17, sxtw #3]
    0x10028286c: mov      x17, #0xc5ac
    0x100282870: braa     x0, x17
    0x100282874: mov      w8, #0x4153
    0x100282878: movk     w8, #0x7584, lsl #16
    0x10028287c: add      w8, w14, w8
    0x100282880: mov      w9, #0xbffd
    0x100282884: movk     w9, #0x8a7b, lsl #16
    0x100282888: and      w8, w8, w9
    0x10028288c: add      w9, w13, #0xc0b
    0x100282890: and      w9, w9, #0xffff
    0x100282894: sub      w10, w8, #0x28d
    0x100282898: and      w10, w10, #0xffff
    0x10028289c: udiv     w15, w9, w10
    0x1002828a0: add      w16, w13, w11
    0x1002828a4: add      w17, w16, #0x8e
    0x1002828a8: mov      w0, #0x2753
    0x1002828ac: movk     w0, #0xcd71, lsl #16
    0x1002828b0: umull    x1, w17, w0
    0x1002828b4: msub     w9, w15, w10, w9
    0x1002828b8: lsr      x10, x1, #0x28
    0x1002828bc: mov      w1, #0x13f
    0x1002828c0: msub     w10, w10, w1, w17
    0x1002828c4: ldrb     w10, [x22, w10, uxtw]
    0x1002828c8: add      x15, x22, x9
    0x1002828cc: eor      w9, w10, #1
    0x1002828d0: eor      w10, w10, #0xffffffbf
    0x1002828d4: lsl      w10, w10, #0x18
## target 0x100286474
    0x100286474: sub      w14, w21, #0x1f2
    0x100286478: mov      w16, #0x12c
    0x10028647c: orr      w14, w14, w16
    0x100286480: ldrb     w17, [x11]
    0x100286484: and      x16, x8, #0xfffffffffffffff8
    0x100286488: mov      w0, #0xa9cb
    0x10028648c: movk     w0, #0xaf23, lsl #16
    0x100286490: orr      w0, w16, w0
    0x100286494: mov      w21, #0x5635
    0x100286498: movk     w21, #0x50dc, lsl #16
    0x10028649c: orr      w21, w16, w21
    0x1002864a0: mov      w2, #0x8f9f
    0x1002864a4: movk     w2, #0xaaa1, lsl #16
    0x1002864a8: add      w0, w2, w0
    0x1002864ac: add      w0, w0, w21
    0x1002864b0: add      w0, w0, w14
    0x1002864b4: sub      w0, w0, #0x1ac
    0x1002864b8: sxtw     x0, w0
    0x1002864bc: and      x0, x15, x0
    0x1002864c0: add      x0, x7, x0
    0x1002864c4: ldr      x0, [x0]
    0x1002864c8: ror      x16, x16, #8
    0x1002864cc: add      x16, x0, x16
    0x1002864d0: mov      x2, #0xdfd
    0x1002864d4: movk     x2, #0x57f6, lsl #16
    0x1002864d8: movk     x2, #0x4ece, lsl #32
    0x1002864dc: movk     x2, #0x8307, lsl #48
    0x1002864e0: eor      x16, x16, x2
    0x1002864e4: eor      x0, x16, x0, ror #61
    0x1002864e8: ror      x16, x16, #8
    0x1002864ec: add      x16, x16, x0
    0x1002864f0: mov      x2, #0x5158
    0x1002864f4: movk     x2, #0xdd8, lsl #16
    0x1002864f8: movk     x2, #0x7a76, lsl #32
    0x1002864fc: movk     x2, #0x9333, lsl #48
    0x100286500: eor      x16, x16, x2
    0x100286504: eor      x0, x16, x0, ror #61
    0x100286508: ror      x16, x16, #8
    0x10028650c: add      x16, x16, x0
    0x100286510: mov      x21, #0xbb58
    0x100286514: movk     x21, #0x3c42, lsl #16
    0x100286518: movk     x21, #0x43af, lsl #32
    0x10028651c: movk     x21, #0x2592, lsl #48
    0x100286520: and      x21, x21, x16, lsl #1
    0x100286524: sub      x16, x21, x16
    0x100286528: mov      x21, #0xa253
    0x10028652c: movk     x21, #0x61de, lsl #16
    0x100286530: movk     x21, #0xde28, lsl #32
    0x100286534: movk     x21, #0x6d36, lsl #48
    0x100286538: add      x16, x16, x21
    0x10028653c: mov      x21, #0x9100
    0x100286540: movk     x21, #0x1d96, lsl #16
    0x100286544: movk     x21, #0x8e1a, lsl #32
    0x100286548: movk     x21, #0xb313, lsl #48
    0x10028654c: eor      x16, x16, x21
    0x100286550: eor      x0, x16, x0, ror #61
    0x100286554: ror      x16, x16, #8
    0x100286558: add      x16, x16, x0
    0x10028655c: mov      x21, #0x158e
    0x100286560: movk     x21, #0x8c94, lsl #16
    0x100286564: movk     x21, #0x63c7, lsl #32
    0x100286568: movk     x21, #0x152, lsl #48
    0x10028656c: and      x21, x16, x21
    0x100286570: mov      x2, #0xd
    0x100286574: movk     x2, #0x8810, lsl #16
    0x100286578: movk     x2, #0x6046, lsl #32
    0x10028657c: eor      x2, x21, x2
    0x100286580: mov      x21, #0xea71
    0x100286584: movk     x21, #0x736b, lsl #16
    0x100286588: movk     x21, #0x9c38, lsl #32
    0x10028658c: movk     x21, #0xfead, lsl #48
    0x100286590: and      x16, x16, x21
## target 0x1002868ac  [PAC-HEAD]
    0x1002868ac: pacibsp  
    0x1002868b0: stp      x22, x21, [sp, #-0x30]!
    0x1002868b4: stp      x20, x19, [sp, #0x10]
    0x1002868b8: stp      x29, x30, [sp, #0x20]
    0x1002868bc: add      x29, sp, #0x20
    0x1002868c0: sub      sp, sp, #0x10
    0x1002868c4: mov      x19, x1
    0x1002868c8: adrp     x12, #0x100400000
    0x1002868cc: ldr      x8, [x12, #0xb40]
    0x1002868d0: adrp     x13, #0x100400000
    0x1002868d4: ldr      x9, [x13, #0xae0]
    0x1002868d8: sub      x8, x9, x8
    0x1002868dc: sub      x9, x29, #0x28
    0x1002868e0: add      x8, x8, x9
    0x1002868e4: mov      x14, #0x365d
    0x1002868e8: movk     x14, #0x5bfd, lsl #16
    0x1002868ec: movk     x14, #0x8d9c, lsl #32
    0x1002868f0: movk     x14, #0xc9a, lsl #48
    0x1002868f4: sub      x9, x8, x14
    0x1002868f8: mov      w15, #0x893d
    0x1002868fc: movk     w15, #0xda48, lsl #16
    0x100286900: mul      x9, x9, x15
    0x100286904: eor      x8, x8, x14
    0x100286908: mul      x8, x8, x15
    0x10028690c: str      x9, [x12, #0xb40]
    0x100286910: str      x8, [x13, #0xae0]
    0x100286914: ldr      x21, [x1]
    0x100286918: mov      w8, #0x2ecd
    0x10028691c: mov      x9, #1
    0x100286920: madd     x8, x21, x8, x9
    0x100286924: adrp     x9, #0x100400000
    0x100286928: str      x8, [x9, #0xac0]
    0x10028692c: lsr      x8, x8, #0x38
    0x100286930: and      x8, x8, #0xf0
    0x100286934: add      x8, x8, #0x10
    0x100286938: mov      x9, x8
    0x10028693c: adrp     x17, #0x1003fb000
    0x100286940: add      x17, x17, #0x558  ; ptr 0x1003fb558
    0x100286944: ldr      x16, [x17]
    0x100286948: blraa    x16, x17
    0x10028694c: mov      x9, sp
    0x100286950: sub      x20, x9, x8
    0x100286954: mov      sp, x20
    0x100286958: sub      x8, x21, #0x70
    0x10028695c: str      x8, [x20]
    0x100286960: ldr      w8, [x12, #0xb40]
    0x100286964: ldr      w9, [x13, #0xae0]
    0x100286968: eor      w8, w8, w14
    0x10028696c: eor      w8, w8, w9
    0x100286970: mul      w8, w8, w15
    0x100286974: adrp     x9, #0x1003a3000
    0x100286978: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x10028697c: add      x9, x9, w8, uxtb
    0x100286980: ldrb     w9, [x9]
    0x100286984: mov      w10, #0xeb
    0x100286988: eor      w9, w9, w10
    0x10028698c: adrp     x10, #0x1003a3000
    0x100286990: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x100286994: ldrb     w9, [x10, w9, uxtw]
    0x100286998: eor      w8, w8, w9
    0x10028699c: and      w8, w8, #0xff
    0x1002869a0: add      w8, w8, #0x7ca
    0x1002869a4: adrp     x9, #0x1003e3000
    0x1002869a8: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x1002869ac: ldr      x8, [x9, w8, uxtw #3]
    0x1002869b0: mov      x1, x20
    0x1002869b4: mov      x17, #0xf7ed
    0x1002869b8: blraa    x8, x17
    0x1002869bc: ldr      w8, [x20]
    0x1002869c0: sub      w8, w8, w21
    0x1002869c4: ubfiz    x8, x8, #4, #0x10
    0x1002869c8: str      x8, [x19]
## target 0x1002869e0  [PAC-HEAD]
    0x1002869e0: pacibsp  
    0x1002869e4: sub      sp, sp, #0x1f0
    0x1002869e8: stp      x28, x27, [sp, #0x190]
    0x1002869ec: stp      x26, x25, [sp, #0x1a0]
    0x1002869f0: stp      x24, x23, [sp, #0x1b0]
    0x1002869f4: stp      x22, x21, [sp, #0x1c0]
    0x1002869f8: stp      x20, x19, [sp, #0x1d0]
    0x1002869fc: stp      x29, x30, [sp, #0x1e0]
    0x100286a00: add      x29, sp, #0x1e0
    0x100286a04: mov      x19, x0
    0x100286a08: add      x21, sp, #0xb0
    0x100286a0c: mov      x26, #0x365d
    0x100286a10: movk     x26, #0x5bfd, lsl #16
    0x100286a14: movk     x26, #0x8d9c, lsl #32
    0x100286a18: movk     x26, #0xc9a, lsl #48
    0x100286a1c: mov      w24, #0x893d
    0x100286a20: movk     w24, #0xda48, lsl #16
    0x100286a24: adrp     x25, #0x100400000
    0x100286a28: ldr      x8, [x25, #0xaf0]
    0x100286a2c: adrp     x28, #0x100400000
    0x100286a30: ldr      x9, [x28, #0xae0]
    0x100286a34: sub      x8, x9, x8
    0x100286a38: sub      x9, x29, #0x60
    0x100286a3c: eor      x8, x8, x9
    0x100286a40: sub      x9, x8, x26
    0x100286a44: mul      x9, x9, x24
    0x100286a48: eor      x8, x8, x26
    0x100286a4c: mul      x8, x8, x24
    0x100286a50: str      x9, [x25, #0xaf0]
    0x100286a54: str      x8, [x28, #0xae0]
    0x100286a58: ldr      x8, [x1]
    0x100286a5c: add      x8, x8, #0xc0
    0x100286a60: str      x8, [x1]
    0x100286a64: mov      x8, #0x16ad
    0x100286a68: movk     x8, #0xc452, lsl #16
    0x100286a6c: movk     x8, #0xf71a, lsl #32
    0x100286a70: movk     x8, #0x1374, lsl #48
    0x100286a74: orr      w9, w19, w8
    0x100286a78: and      w8, w19, w8
    0x100286a7c: orn      w8, w8, w9
    0x100286a80: mov      w9, #0xe582
    0x100286a84: movk     w9, #0xaf9b, lsl #16
    0x100286a88: eor      w8, w8, w9
    0x100286a8c: mov      w9, #0x642d
    0x100286a90: movk     w9, #0x5ec, lsl #16
    0x100286a94: ldr      w10, [x0]
    0x100286a98: msub     w9, w8, w9, w10
    0x100286a9c: ldr      x8, [x0, #8]
    0x100286aa0: ldr      x12, [x8, #0x30]
    0x100286aa4: ldr      x20, [x8, #0x10]
    0x100286aa8: ldr      x27, [x8, #0x40]
    0x100286aac: ldr      x10, [x8, #0x20]
    0x100286ab0: ldr      x11, [x8]
    0x100286ab4: mov      x17, #0xf8af
    0x100286ab8: braa     x11, x17
    0x100286abc: ldr      x9, [x8, #0x20]
    0x100286ac0: ldr      x10, [x8, #0x10]
    0x100286ac4: ldp      w12, w11, [x8, #8]
    0x100286ac8: cmp      x9, x10
    0x100286acc: cset     w9, hi
    0x100286ad0: cset     w10, eq
    0x100286ad4: tst      w12, #1
    0x100286ad8: csel     w9, w9, w10, ne
    0x100286adc: b        #0x100286cf0
    0x100286ae0: ldr      x10, [x8, #0x38]
    0x100286ae4: str      x10, [sp]
    0x100286ae8: ldp      w10, w8, [x8, #8]
    0x100286aec: str      w10, [sp, #0x10]
    0x100286af0: str      w8, [sp, #8]
    0x100286af4: mov      w23, #0x9268
    0x100286af8: movk     w23, #0xc8e3, lsl #16
    0x100286afc: mov      w16, #0x66aa
## target 0x100286fcc
    0x100286fcc: add      w9, w8, #0x409, lsl #12
    0x100286fd0: add      w9, w9, #0x4ca
    0x100286fd4: mov      w10, #0x116
    0x100286fd8: movk     w10, #0xc8a3, lsl #16
    0x100286fdc: orr      w22, w9, w10
    0x100286fe0: sub      w9, w8, w16
    0x100286fe4: sub      w9, w9, #0x376
    0x100286fe8: ldr      x10, [x21, #0x58]
    0x100286fec: mov      x11, #0x5b2a
    0x100286ff0: movk     x11, #0x6410, lsl #16
    0x100286ff4: movk     x11, #0xa1c2, lsl #32
    0x100286ff8: movk     x11, #0xb14d, lsl #48
    0x100286ffc: add      x10, x10, x11
    0x100287000: ldr      x10, [x10]
    0x100287004: str      x10, [x21, #0x68]
    0x100287008: cmp      x10, #0
    0x10028700c: cset     w10, eq
    0x100287010: mov      w11, #-0x1d2
    0x100287014: eor      w11, w22, w11
    0x100287018: add      w11, w11, w9
    0x10028701c: mul      w10, w10, w11
    0x100287020: eor      w8, w10, w8
    0x100287024: ldr      x8, [x14, w8, sxtw #3]
    0x100287028: mov      x17, #0xb8d3
    0x10028702c: braa     x8, x17
    0x100287030: mov      x22, x9
    0x100287034: b        #0x1002876b4
    0x100287038: mov      w21, #0x5732
    0x10028703c: movk     w21, #0xf986, lsl #16
    0x100287040: mov      w26, #0x72eb
    0x100287044: movk     w26, #0x2add, lsl #16
    0x100287048: add      w20, w22, #0x25b
    0x10028704c: mov      x8, #0x5b32
    0x100287050: movk     x8, #0x6410, lsl #16
    0x100287054: movk     x8, #0xa1c2, lsl #32
    0x100287058: movk     x8, #0xb14d, lsl #48
    0x10028705c: add      x8, x25, x8
    0x100287060: str      x8, [sp, #0x70]
    0x100287064: ldr      w8, [x8]
    0x100287068: eor      w8, w8, w26
    0x10028706c: add      w8, w8, #0xb
    0x100287070: mov      w9, #0xd97e
    0x100287074: movk     w9, #0x7fad, lsl #16
    0x100287078: eor      w9, w8, w9
    0x10028707c: mov      w10, #0xb2fc
    0x100287080: movk     w10, #0xff5b, lsl #16
    0x100287084: and      w8, w10, w8, lsl #1
    0x100287088: mov      x10, #0x5b42
    0x10028708c: movk     x10, #0x6410, lsl #16
    0x100287090: movk     x10, #0xa1c2, lsl #32
    0x100287094: movk     x10, #0xb14d, lsl #48
    0x100287098: add      x10, x25, x10
    0x10028709c: str      x10, [sp, #0x78]
    0x1002870a0: ldr      w10, [x10]
    0x1002870a4: eor      w10, w10, w21
    0x1002870a8: mov      w11, #0x2527
    0x1002870ac: movk     w11, #0x8052, lsl #16
    0x1002870b0: eor      w11, w20, w11
    0x1002870b4: add      w10, w10, w11
    0x1002870b8: add      w9, w10, w9
    0x1002870bc: add      w8, w9, w8
    0x1002870c0: mov      w9, #0xfdf5
    0x1002870c4: movk     w9, #0x7fb7, lsl #16
    0x1002870c8: eor      w9, w8, w9
    0x1002870cc: mov      w10, #0xfbea
    0x1002870d0: movk     w10, #0xff6f, lsl #16
    0x1002870d4: and      w8, w10, w8, lsl #1
    0x1002870d8: add      w8, w8, w9
    0x1002870dc: mov      w9, #0xab00
    0x1002870e0: movk     w9, #0xe179, lsl #16
    0x1002870e4: add      w9, w8, w9
    0x1002870e8: str      w9, [sp, #0x84]
## target 0x1002874cc
    0x1002874cc: add      w8, w10, #0x17a
    0x1002874d0: mov      x10, #0xb6aa
    0x1002874d4: movk     x10, #0x3dec, lsl #16
    0x1002874d8: movk     x10, #0xe158, lsl #32
    0x1002874dc: movk     x10, #0x5433, lsl #48
    0x1002874e0: str      x10, [sp, #0x50]
    0x1002874e4: mov      x10, #0xb7f4
    0x1002874e8: movk     x10, #0xed0c, lsl #16
    0x1002874ec: movk     x10, #0x4e01, lsl #32
    0x1002874f0: movk     x10, #0x12f9, lsl #48
    0x1002874f4: str      x10, [sp, #0x58]
    0x1002874f8: mov      x10, #0x91c1
    0x1002874fc: movk     x10, #0xe42f, lsl #16
    0x100287500: movk     x10, #0xf03f, lsl #32
    0x100287504: movk     x10, #0x53e9, lsl #48
    0x100287508: str      x10, [sp, #0x60]
    0x10028750c: ldp      x10, x14, [x2]
    0x100287510: ldrb     w11, [sp, #0xcf]
    0x100287514: ldr      x12, [x2, #0x10]
    0x100287518: mov      w13, #0x9295
    0x10028751c: movk     w13, #0x8c94, lsl #16
    0x100287520: sub      x14, x14, #0x178
    0x100287524: mov      w15, #0x58a
    0x100287528: eor      w15, w8, w15
    0x10028752c: mov      w16, #0x5e
    0x100287530: mul      w15, w15, w16
    0x100287534: mov      w16, #0x26
    0x100287538: ldrb     w17, [x14, w15, uxtw]
    0x10028753c: strb     w17, [x10], #1
    0x100287540: cmp      x13, x9
    0x100287544: cset     w17, lo
    0x100287548: eor      w17, w11, w17
    0x10028754c: cmp      x13, x12
    0x100287550: cset     w0, lo
    0x100287554: cmp      w17, #0
    0x100287558: csel     w17, w11, w0, ne
    0x10028755c: eor      w17, w17, #1
    0x100287560: mul      w17, w17, w16
    0x100287564: eor      w17, w17, w8
    0x100287568: ldr      x0, [x28, w17, sxtw #3]
    0x10028756c: mov      x17, #0x422d
    0x100287570: braa     x0, x17
    0x100287574: add      x13, x13, #1
    0x100287578: add      x14, x14, #1
    0x10028757c: b        #0x100287538
    0x100287580: mov      w8, #0x2dd
    0x100287584: eor      w20, w15, w8
    0x100287588: add      w8, w20, #0xa11, lsl #12
    0x10028758c: add      w8, w8, #0x461
    0x100287590: mov      w9, #0x8150
    0x100287594: movk     w9, #0xc842, lsl #16
    0x100287598: orr      w8, w8, w9
    0x10028759c: ldr      x9, [sp, #0x28]
    0x1002875a0: mov      x10, #0xb9a4
    0x1002875a4: movk     x10, #0xfb6, lsl #16
    0x1002875a8: movk     x10, #0xf0b9, lsl #32
    0x1002875ac: movk     x10, #0xfcff, lsl #48
    0x1002875b0: add      x10, x27, x10
    0x1002875b4: str      x9, [x10]
    0x1002875b8: ldr      w9, [sp, #0x24]
    0x1002875bc: mov      x10, #0x5006
    0x1002875c0: movk     x10, #0x7759, lsl #16
    0x1002875c4: movk     x10, #0x806f, lsl #32
    0x1002875c8: movk     x10, #0xec6b, lsl #48
    0x1002875cc: ldr      x11, [sp]
    0x1002875d0: add      x10, x11, x10
    0x1002875d4: mov      w11, #0x9268
    0x1002875d8: movk     w11, #0xc8e3, lsl #16
    0x1002875dc: add      w11, w11, #0x6ef
    0x1002875e0: eor      w8, w8, w11
    0x1002875e4: lsl      w8, w9, w8
    0x1002875e8: mov      w11, #0x3742
## target 0x100287588
    0x100287588: add      w8, w20, #0xa11, lsl #12
    0x10028758c: add      w8, w8, #0x461
    0x100287590: mov      w9, #0x8150
    0x100287594: movk     w9, #0xc842, lsl #16
    0x100287598: orr      w8, w8, w9
    0x10028759c: ldr      x9, [sp, #0x28]
    0x1002875a0: mov      x10, #0xb9a4
    0x1002875a4: movk     x10, #0xfb6, lsl #16
    0x1002875a8: movk     x10, #0xf0b9, lsl #32
    0x1002875ac: movk     x10, #0xfcff, lsl #48
    0x1002875b0: add      x10, x27, x10
    0x1002875b4: str      x9, [x10]
    0x1002875b8: ldr      w9, [sp, #0x24]
    0x1002875bc: mov      x10, #0x5006
    0x1002875c0: movk     x10, #0x7759, lsl #16
    0x1002875c4: movk     x10, #0x806f, lsl #32
    0x1002875c8: movk     x10, #0xec6b, lsl #48
    0x1002875cc: ldr      x11, [sp]
    0x1002875d0: add      x10, x11, x10
    0x1002875d4: mov      w11, #0x9268
    0x1002875d8: movk     w11, #0xc8e3, lsl #16
    0x1002875dc: add      w11, w11, #0x6ef
    0x1002875e0: eor      w8, w8, w11
    0x1002875e4: lsl      w8, w9, w8
    0x1002875e8: mov      w11, #0x3742
    0x1002875ec: movk     w11, #0x81e, lsl #16
    0x1002875f0: and      w8, w8, w11
    0x1002875f4: sub      w8, w9, w8
    0x1002875f8: mov      w9, #0x1ba1
    0x1002875fc: movk     w9, #0x840f, lsl #16
    0x100287600: add      w8, w8, w9
    0x100287604: str      w8, [x10]
    0x100287608: mov      x8, #0x1345
    0x10028760c: movk     x8, #0xbdf1, lsl #16
    0x100287610: movk     x8, #0x5104, lsl #32
    0x100287614: movk     x8, #0xef24, lsl #48
    0x100287618: ldr      x9, [sp, #8]
    0x10028761c: add      x8, x9, x8
    0x100287620: ldr      x9, [sp, #0x88]
    0x100287624: str      x9, [x8]
    0x100287628: mov      x8, #0xb864
    0x10028762c: movk     x8, #0xa294, lsl #16
    0x100287630: movk     x8, #0x1756, lsl #32
    0x100287634: movk     x8, #0xcbd3, lsl #48
    0x100287638: ldr      x9, [sp, #0x10]
    0x10028763c: add      x8, x9, x8
    0x100287640: ldr      w9, [sp, #0x84]
    0x100287644: str      w9, [x8]
    0x100287648: ldr      w8, [sp, #0x6c]
    0x10028764c: b        #0x100288648
    0x100287650: ldr      w8, [x25, #0xaf0]
    0x100287654: ldr      w9, [x28, #0xae0]
    0x100287658: eor      w8, w8, w26
    0x10028765c: eor      w8, w8, w9
    0x100287660: mul      w8, w8, w24
    0x100287664: adrp     x9, #0x1003a3000
    0x100287668: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x10028766c: add      x9, x9, w8, uxtb
    0x100287670: ldrb     w9, [x9]
    0x100287674: mov      w10, #0x73
    0x100287678: eor      w9, w9, w10
    0x10028767c: adrp     x10, #0x1003a3000
    0x100287680: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x100287684: ldrb     w9, [x10, w9, uxtw]
    0x100287688: ldr      x0, [x21, #0x68]
    0x10028768c: eor      w8, w8, w9
    0x100287690: and      w8, w8, #0xff
    0x100287694: add      w8, w8, #0x6f8
    0x100287698: ldr      x8, [x14, w8, uxtw #3]
    0x10028769c: mov      x17, #0xb02
    0x1002876a0: blraa    x8, x17
    0x1002876a4: mov      w16, #0x66aa
## target 0x100287cf8
    0x100287cf8: adrp     x8, #0x100400000
    0x100287cfc: ldr      w8, [x8, #0xaf0]
    0x100287d00: adrp     x25, #0x100400000
    0x100287d04: ldr      w9, [x25, #0xae0]
    0x100287d08: eor      w8, w8, w26
    0x100287d0c: eor      w8, w8, w9
    0x100287d10: mul      w8, w8, w24
    0x100287d14: adrp     x9, #0x1003a3000
    0x100287d18: add      x9, x9, #0x880  ; ptr 0x1003a3880
    0x100287d1c: add      x9, x9, w8, uxtb
    0x100287d20: ldrb     w9, [x9]
    0x100287d24: mov      w10, #0x11
    0x100287d28: eor      w9, w9, w10
    0x100287d2c: adrp     x10, #0x1003a3000
    0x100287d30: add      x10, x10, #0x980  ; ptr 0x1003a3980
    0x100287d34: ldrb     w9, [x10, w9, uxtw]
    0x100287d38: ldr      x0, [x21, #0xb0]
    0x100287d3c: eor      w8, w8, w9
    0x100287d40: and      w8, w8, #0xff
    0x100287d44: add      w8, w8, #0x71f
    0x100287d48: ldr      x8, [x7, w8, uxtw #3]
    0x100287d4c: mov      x17, #0xb02
    0x100287d50: blraa    x8, x17
    0x100287d54: adrp     x7, #0x1003e3000
    0x100287d58: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x100287d5c: add      w8, w23, #0x10a
    0x100287d60: ldr      x9, [x21, #0x98]
    0x100287d64: ldr      x9, [x9]
    0x100287d68: str      x9, [x21, #0xb8]
    0x100287d6c: cmp      x9, #0
    0x100287d70: cset     w9, eq
    0x100287d74: mov      w10, #0x55
    0x100287d78: mul      w9, w9, w10
    0x100287d7c: orr      w8, w9, w8
    0x100287d80: ldr      x8, [x7, w8, sxtw #3]
    0x100287d84: mov      x17, #0x538f
    0x100287d88: braa     x8, x17
    0x100287d8c: adrp     x23, #0x100400000
    0x100287d90: b        #0x100287ee0
    0x100287d94: add      w11, w22, #0x108
    0x100287d98: mov      w8, #0xf48f
    0x100287d9c: movk     w8, #0x5717, lsl #16
    0x100287da0: mov      w9, #0xe4e8
    0x100287da4: movk     w9, #0x5247, lsl #16
    0x100287da8: add      w9, w11, w9
    0x100287dac: mov      w10, #0x1b7f
    0x100287db0: movk     w10, #0xadb8, lsl #16
    0x100287db4: and      w9, w9, w10
    0x100287db8: add      w10, w11, #0x67
    0x100287dbc: orr      w10, w10, #4
    0x100287dc0: ldr      x12, [x21, #0x78]
    0x100287dc4: ldr      w13, [sp, #8]
    0x100287dc8: str      w13, [x12, #0x20]
    0x100287dcc: ldr      x12, [sp, #0xa0]
    0x100287dd0: mov      x13, #0xf3e4
    0x100287dd4: movk     x13, #0xfe7f, lsl #16
    0x100287dd8: movk     x13, #0xfdfb, lsl #32
    0x100287ddc: movk     x13, #0xb92f, lsl #48
    0x100287de0: eor      x13, x12, x13
    0x100287de4: mov      w14, #0x278
    0x100287de8: eor      x14, x9, x14
    0x100287dec: lsl      x12, x12, x14
    0x100287df0: mov      x14, #0xe7c8
    0x100287df4: movk     x14, #0xfcff, lsl #16
    0x100287df8: movk     x14, #1, lsl #32
    0x100287dfc: and      x12, x12, x14
    0x100287e00: mov      x14, #0xab
    0x100287e04: movk     x14, #0x5898, lsl #16
    0x100287e08: movk     x14, #0x204, lsl #32
    0x100287e0c: movk     x14, #0x46d0, lsl #48
    0x100287e10: add      x13, x13, x14
    0x100287e14: add      x12, x13, x12
## target 0x100287e4c
    0x100287e4c: add      w8, w23, #0x10a
    0x100287e50: ldr      x9, [x21, #0x98]
    0x100287e54: ldr      x9, [x9]
    0x100287e58: str      x9, [x21, #0xb8]
    0x100287e5c: cmp      x9, #0
    0x100287e60: cset     w9, eq
    0x100287e64: mov      w10, #0x55
    0x100287e68: mul      w9, w9, w10
    0x100287e6c: orr      w8, w9, w8
    0x100287e70: ldr      x8, [x7, w8, sxtw #3]
    0x100287e74: adrp     x25, #0x100400000
    0x100287e78: mov      x17, #0x538f
    0x100287e7c: braa     x8, x17
    0x100287e80: adrp     x23, #0x100400000
    0x100287e84: ldr      w8, [x23, #0xaf0]
    0x100287e88: ldr      w9, [x25, #0xae0]
    0x100287e8c: eor      w8, w8, w26
    0x100287e90: eor      w8, w8, w9
    0x100287e94: mul      w8, w8, w24
    0x100287e98: adrp     x9, #0x1003a3000
    0x100287e9c: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x100287ea0: add      x9, x9, w8, uxtb
    0x100287ea4: ldrb     w9, [x9]
    0x100287ea8: mov      w10, #0xcc
    0x100287eac: eor      w9, w9, w10
    0x100287eb0: adrp     x10, #0x1003a3000
    0x100287eb4: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x100287eb8: ldrb     w9, [x10, w9, uxtw]
    0x100287ebc: ldr      x0, [x21, #0xb8]
    0x100287ec0: eor      w8, w8, w9
    0x100287ec4: and      w8, w8, #0xff
    0x100287ec8: add      w8, w8, #0x7a1
    0x100287ecc: ldr      x8, [x7, w8, uxtw #3]
    0x100287ed0: mov      x17, #0xb02
    0x100287ed4: blraa    x8, x17
    0x100287ed8: adrp     x7, #0x1003e3000
    0x100287edc: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x100287ee0: adrp     x11, #0x1003a3000
    0x100287ee4: add      x11, x11, #0x580  ; ptr 0x1003a3580
    0x100287ee8: adrp     x10, #0x1003a3000
    0x100287eec: add      x10, x10, #0x480  ; ptr 0x1003a3480
    0x100287ef0: mov      w8, #0x9268
    0x100287ef4: movk     w8, #0xc8e3, lsl #16
    0x100287ef8: add      w8, w8, #0x7d8
    0x100287efc: eor      w28, w22, w8
    0x100287f00: ldr      w8, [x23, #0xaf0]
    0x100287f04: ldr      w9, [x25, #0xae0]
    0x100287f08: sub      w8, w9, w8
    0x100287f0c: eor      w8, w8, w26
    0x100287f10: mul      w8, w8, w24
    0x100287f14: add      x9, x10, w8, uxtb
    0x100287f18: ldrb     w9, [x9]
    0x100287f1c: mov      w10, #0x72
    0x100287f20: eor      w9, w9, w10
    0x100287f24: ldrb     w9, [x11, w9, uxtw]
    0x100287f28: ldr      x0, [x21, #0x88]
    0x100287f2c: eor      w8, w8, w9
    0x100287f30: and      w8, w8, #0xff
    0x100287f34: add      w8, w8, #0x72c
    0x100287f38: ldr      x8, [x7, w8, uxtw #3]
    0x100287f3c: mov      x17, #0xb02
    0x100287f40: blraa    x8, x17
    0x100287f44: adrp     x7, #0x1003e3000
    0x100287f48: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x100287f4c: add      w8, w28, #3
    0x100287f50: mov      w9, #0x313
    0x100287f54: eor      w10, w28, w9
    0x100287f58: mov      w9, #0xbf
    0x100287f5c: mul      w23, w10, w9
    0x100287f60: ldr      x10, [x21, #0x50]
    0x100287f64: ldr      x11, [x10, #0x30]!
    0x100287f68: cmp      x11, #0
## target 0x100288198
    0x100288198: adrp     x28, #0x100400000
    0x10028819c: b        #0x100288450
    0x1002881a0: mov      w8, #0x7284
    0x1002881a4: movk     w8, #0xa5fb, lsl #16
    0x1002881a8: add      w8, w9, w8
    0x1002881ac: mov      w10, #0x8fee
    0x1002881b0: movk     w10, #0x5a04, lsl #16
    0x1002881b4: and      w22, w8, w10
    0x1002881b8: ldr      x8, [sp, #0x78]
    0x1002881bc: cmp      x8, x12
    0x1002881c0: cset     w8, eq
    0x1002881c4: mov      w10, #0x35f
    0x1002881c8: eor      w10, w22, w10
    0x1002881cc: mul      w8, w8, w10
    0x1002881d0: eor      w8, w8, w9
    0x1002881d4: ldr      x8, [x7, w8, sxtw #3]
    0x1002881d8: adrp     x28, #0x100400000
    0x1002881dc: mov      x17, #0xfec
    0x1002881e0: braa     x8, x17
    0x1002881e4: b        #0x10028843c
    0x1002881e8: mov      x22, x26
    0x1002881ec: add      w8, w9, #0x3fe
    0x1002881f0: sub      w9, w8, #0x2f2
    0x1002881f4: ldr      x10, [sp, #0x78]
    0x1002881f8: mov      x11, #0x5b2a
    0x1002881fc: movk     x11, #0x6410, lsl #16
    0x100288200: movk     x11, #0xa1c2, lsl #32
    0x100288204: movk     x11, #0xb14d, lsl #48
    0x100288208: add      x10, x10, x11
    0x10028820c: ldr      x10, [x10]
    0x100288210: str      x10, [sp, #0x88]
    0x100288214: cmp      x10, #0
    0x100288218: cset     w10, eq
    0x10028821c: eor      w10, w9, w10
    0x100288220: and      w10, w10, #1
    0x100288224: sub      w11, w8, #0x309
    0x100288228: mul      w10, w10, w11
    0x10028822c: eor      w10, w10, w8
    0x100288230: ldr      x10, [x7, w10, sxtw #3]
    0x100288234: adrp     x26, #0x1003a3000
    0x100288238: add      x26, x26, #0xe80  ; ptr 0x1003a3e80
    0x10028823c: adrp     x20, #0x1003a3000
    0x100288240: add      x20, x20, #0xf80  ; ptr 0x1003a3f80
    0x100288244: mov      x17, #0x5542
    0x100288248: braa     x10, x17
    0x10028824c: add      w25, w9, #0xd5
    0x100288250: adrp     x8, #0x100400000
    0x100288254: ldr      w8, [x8, #0xaf0]
    0x100288258: ldr      w9, [x28, #0xae0]
    0x10028825c: eor      w8, w8, w22
    0x100288260: eor      w8, w8, w9
    0x100288264: mul      w8, w8, w24
    0x100288268: add      x9, x26, w8, uxtb
    0x10028826c: ldrb     w9, [x9]
    0x100288270: mov      w10, #0x26
    0x100288274: eor      w9, w9, w10
    0x100288278: ldrb     w9, [x20, w9, uxtw]
    0x10028827c: ldr      x0, [sp, #0x88]
    0x100288280: eor      w8, w8, w9
    0x100288284: and      w8, w8, #0xff
    0x100288288: add      w8, w8, #0x77a
    0x10028828c: ldr      x8, [x7, w8, uxtw #3]
    0x100288290: mov      x17, #0xb02
    0x100288294: blraa    x8, x17
    0x100288298: adrp     x7, #0x1003e3000
    0x10028829c: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x1002882a0: b        #0x1002882a8
    0x1002882a4: sub      w25, w8, #0x21d
    0x1002882a8: mov      w9, #0x258
    0x1002882ac: eor      w24, w25, w9
    0x1002882b0: mov      w8, #0x2a8
    0x1002882b4: eor      w8, w25, w8
## target 0x1002881a0
    0x1002881a0: mov      w8, #0x7284
    0x1002881a4: movk     w8, #0xa5fb, lsl #16
    0x1002881a8: add      w8, w9, w8
    0x1002881ac: mov      w10, #0x8fee
    0x1002881b0: movk     w10, #0x5a04, lsl #16
    0x1002881b4: and      w22, w8, w10
    0x1002881b8: ldr      x8, [sp, #0x78]
    0x1002881bc: cmp      x8, x12
    0x1002881c0: cset     w8, eq
    0x1002881c4: mov      w10, #0x35f
    0x1002881c8: eor      w10, w22, w10
    0x1002881cc: mul      w8, w8, w10
    0x1002881d0: eor      w8, w8, w9
    0x1002881d4: ldr      x8, [x7, w8, sxtw #3]
    0x1002881d8: adrp     x28, #0x100400000
    0x1002881dc: mov      x17, #0xfec
    0x1002881e0: braa     x8, x17
    0x1002881e4: b        #0x10028843c
    0x1002881e8: mov      x22, x26
    0x1002881ec: add      w8, w9, #0x3fe
    0x1002881f0: sub      w9, w8, #0x2f2
    0x1002881f4: ldr      x10, [sp, #0x78]
    0x1002881f8: mov      x11, #0x5b2a
    0x1002881fc: movk     x11, #0x6410, lsl #16
    0x100288200: movk     x11, #0xa1c2, lsl #32
    0x100288204: movk     x11, #0xb14d, lsl #48
    0x100288208: add      x10, x10, x11
    0x10028820c: ldr      x10, [x10]
    0x100288210: str      x10, [sp, #0x88]
    0x100288214: cmp      x10, #0
    0x100288218: cset     w10, eq
    0x10028821c: eor      w10, w9, w10
    0x100288220: and      w10, w10, #1
    0x100288224: sub      w11, w8, #0x309
    0x100288228: mul      w10, w10, w11
    0x10028822c: eor      w10, w10, w8
    0x100288230: ldr      x10, [x7, w10, sxtw #3]
    0x100288234: adrp     x26, #0x1003a3000
    0x100288238: add      x26, x26, #0xe80  ; ptr 0x1003a3e80
    0x10028823c: adrp     x20, #0x1003a3000
    0x100288240: add      x20, x20, #0xf80  ; ptr 0x1003a3f80
    0x100288244: mov      x17, #0x5542
    0x100288248: braa     x10, x17
    0x10028824c: add      w25, w9, #0xd5
    0x100288250: adrp     x8, #0x100400000
    0x100288254: ldr      w8, [x8, #0xaf0]
    0x100288258: ldr      w9, [x28, #0xae0]
    0x10028825c: eor      w8, w8, w22
    0x100288260: eor      w8, w8, w9
    0x100288264: mul      w8, w8, w24
    0x100288268: add      x9, x26, w8, uxtb
    0x10028826c: ldrb     w9, [x9]
    0x100288270: mov      w10, #0x26
    0x100288274: eor      w9, w9, w10
    0x100288278: ldrb     w9, [x20, w9, uxtw]
    0x10028827c: ldr      x0, [sp, #0x88]
    0x100288280: eor      w8, w8, w9
    0x100288284: and      w8, w8, #0xff
    0x100288288: add      w8, w8, #0x77a
    0x10028828c: ldr      x8, [x7, w8, uxtw #3]
    0x100288290: mov      x17, #0xb02
    0x100288294: blraa    x8, x17
    0x100288298: adrp     x7, #0x1003e3000
    0x10028829c: add      x7, x7, #0xfb0  ; ptr 0x1003e3fb0
    0x1002882a0: b        #0x1002882a8
    0x1002882a4: sub      w25, w8, #0x21d
    0x1002882a8: mov      w9, #0x258
    0x1002882ac: eor      w24, w25, w9
    0x1002882b0: mov      w8, #0x2a8
    0x1002882b4: eor      w8, w25, w8
    0x1002882b8: mov      w10, #0xd
    0x1002882bc: mul      w8, w8, w10
## target 0x1002887bc  [PAC-HEAD]
    0x1002887bc: pacibsp  
    0x1002887c0: stp      x22, x21, [sp, #-0x30]!
    0x1002887c4: stp      x20, x19, [sp, #0x10]
    0x1002887c8: stp      x29, x30, [sp, #0x20]
    0x1002887cc: add      x29, sp, #0x20
    0x1002887d0: sub      sp, sp, #0x10
    0x1002887d4: mov      x19, x1
    0x1002887d8: adrp     x12, #0x100400000
    0x1002887dc: ldr      x8, [x12, #0xb50]
    0x1002887e0: adrp     x13, #0x100400000
    0x1002887e4: ldr      x9, [x13, #0xae0]
    0x1002887e8: sub      x10, x29, #0x28
    0x1002887ec: eor      x8, x10, x8
    0x1002887f0: mov      x14, #0x365d
    0x1002887f4: movk     x14, #0x5bfd, lsl #16
    0x1002887f8: movk     x14, #0x8d9c, lsl #32
    0x1002887fc: movk     x14, #0xc9a, lsl #48
    0x100288800: eor      x9, x9, x14
    0x100288804: eor      x8, x8, x9
    0x100288808: mov      w15, #0x893d
    0x10028880c: movk     w15, #0xda48, lsl #16
    0x100288810: mul      x8, x8, x15
    0x100288814: str      x8, [x12, #0xb50]
    0x100288818: str      x8, [x13, #0xae0]
    0x10028881c: ldr      x21, [x1]
    0x100288820: mov      w8, #0x2e95
    0x100288824: mov      x9, #1
    0x100288828: madd     x8, x21, x8, x9
    0x10028882c: adrp     x9, #0x100400000
    0x100288830: str      x8, [x9, #0xac8]
    0x100288834: lsr      x8, x8, #0x38
    0x100288838: and      x8, x8, #0xf0
    0x10028883c: add      x8, x8, #0x10
    0x100288840: mov      x9, x8
    0x100288844: adrp     x17, #0x1003fb000
    0x100288848: add      x17, x17, #0x558  ; ptr 0x1003fb558
    0x10028884c: ldr      x16, [x17]
    0x100288850: blraa    x16, x17
    0x100288854: mov      x9, sp
    0x100288858: sub      x20, x9, x8
    0x10028885c: mov      sp, x20
    0x100288860: sub      x8, x21, #0xc0
    0x100288864: str      x8, [x20]
    0x100288868: ldr      w8, [x12, #0xb50]
    0x10028886c: ldr      w9, [x13, #0xae0]
    0x100288870: sub      w8, w9, w8
    0x100288874: eor      w8, w8, w14
    0x100288878: mul      w8, w8, w15
    0x10028887c: adrp     x9, #0x1003a3000
    0x100288880: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x100288884: add      x9, x9, w8, uxtb
    0x100288888: ldrb     w9, [x9]
    0x10028888c: mov      w10, #0xeb
    0x100288890: eor      w9, w9, w10
    0x100288894: adrp     x10, #0x1003a3000
    0x100288898: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x10028889c: ldrb     w9, [x10, w9, uxtw]
    0x1002888a0: eor      w8, w8, w9
    0x1002888a4: and      w8, w8, #0xff
    0x1002888a8: add      w8, w8, #0x7d5
    0x1002888ac: adrp     x9, #0x1003e3000
    0x1002888b0: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x1002888b4: ldr      x8, [x9, w8, uxtw #3]
    0x1002888b8: mov      x1, x20
    0x1002888bc: mov      x17, #0xe2c4
    0x1002888c0: blraa    x8, x17
    0x1002888c4: ldr      w8, [x20]
    0x1002888c8: sub      w8, w8, w21
    0x1002888cc: ubfiz    x8, x8, #4, #0x10
    0x1002888d0: str      x8, [x19]
    0x1002888d4: sub      sp, x29, #0x20
    0x1002888d8: ldp      x29, x30, [sp, #0x20]
## target 0x1002888e8  [PAC-HEAD]
    0x1002888e8: pacibsp  
    0x1002888ec: stp      x28, x27, [sp, #-0x60]!
    0x1002888f0: stp      x26, x25, [sp, #0x10]
    0x1002888f4: stp      x24, x23, [sp, #0x20]
    0x1002888f8: stp      x22, x21, [sp, #0x30]
    0x1002888fc: stp      x20, x19, [sp, #0x40]
    0x100288900: stp      x29, x30, [sp, #0x50]
    0x100288904: add      x29, sp, #0x50
    0x100288908: mov      w9, #0x1e90
    0x10028890c: adrp     x17, #0x1003fb000
    0x100288910: add      x17, x17, #0x558  ; ptr 0x1003fb558
    0x100288914: ldr      x16, [x17]
    0x100288918: blraa    x16, x17
    0x10028891c: sub      sp, sp, #1, lsl #12
    0x100288920: sub      sp, sp, #0xe90
    0x100288924: adrp     x8, #0x1003fb000
    0x100288928: ldr      x8, [x8, #0x4a8]
    0x10028892c: ldr      x8, [x8]
    0x100288930: stur     x8, [x29, #-0x68]
    0x100288934: mov      x12, #0x365d
    0x100288938: movk     x12, #0x5bfd, lsl #16
    0x10028893c: movk     x12, #0x8d9c, lsl #32
    0x100288940: movk     x12, #0xc9a, lsl #48
    0x100288944: mov      w11, #0x893d
    0x100288948: movk     w11, #0xda48, lsl #16
    0x10028894c: adrp     x13, #0x100400000
    0x100288950: ldr      x8, [x13, #0xb10]
    0x100288954: adrp     x14, #0x100400000
    0x100288958: ldr      x9, [x14, #0xae0]
    0x10028895c: sub      x8, x9, x8
    0x100288960: add      x9, sp, #0x1c8
    0x100288964: add      x8, x8, x9
    0x100288968: madd     x9, x8, x11, x12
    0x10028896c: eor      x8, x8, x12
    0x100288970: mul      x8, x8, x11
    0x100288974: str      x9, [x13, #0xb10]
    0x100288978: str      x8, [x14, #0xae0]
    0x10028897c: ldr      x8, [x1]
    0x100288980: add      x8, x8, #0xb0  ; ptr 0x1003fb0b0
    0x100288984: str      x8, [x1]
    0x100288988: mov      x8, #0x60
    0x10028898c: movk     x8, #0xca41, lsl #16
    0x100288990: movk     x8, #0x2984, lsl #32
    0x100288994: movk     x8, #0x2800, lsl #48
    0x100288998: eor      x8, x0, x8
    0x10028899c: mov      x9, #0xd81d
    0x1002889a0: movk     x9, #0x2582, lsl #16
    0x1002889a4: movk     x9, #0x1000, lsl #32
    0x1002889a8: movk     x9, #0x82c0, lsl #48
    0x1002889ac: eor      x9, x0, x9
    0x1002889b0: mov      x10, #0xdd1d
    0x1002889b4: movk     x10, #0x25a6, lsl #16
    0x1002889b8: movk     x10, #0x9633, lsl #32
    0x1002889bc: movk     x10, #0x86db, lsl #48
    0x1002889c0: and      x9, x9, x10
    0x1002889c4: bic      x8, x8, x10
    0x1002889c8: orr      x8, x8, x9
    0x1002889cc: mov      x9, #0x2bc0
    0x1002889d0: movk     x9, #0xadff, lsl #16
    0x1002889d4: movk     x9, #0x7d4, lsl #32
    0x1002889d8: movk     x9, #0x4dbe, lsl #48
    0x1002889dc: eor      x23, x8, x9
    0x1002889e0: mov      w8, #0xd54f
    0x1002889e4: movk     w8, #0x837d, lsl #16
    0x1002889e8: mul      x19, x23, x8
    0x1002889ec: ldr      w8, [x0, #0x20]
    0x1002889f0: sub      w20, w8, w19
    0x1002889f4: str      x0, [sp, #0x40]
    0x1002889f8: ldr      x21, [x0, #0x40]
    0x1002889fc: ldr      w8, [x13, #0xb10]
    0x100288a00: ldr      w9, [x14, #0xae0]
    0x100288a04: eor      w8, w8, w12
## target 0x100288b8c
    0x100288b8c: str      xzr, [sp, #0x58]
    0x100288b90: ldr      x9, [sp, #0x40]
    0x100288b94: ldp      x14, x2, [x9, #0x10]
    0x100288b98: ldp      x4, x1, [x9, #0x30]
    0x100288b9c: add      w9, w8, #0x298
    0x100288ba0: mov      x10, #0xf3c5
    0x100288ba4: movk     x10, #0xe796, lsl #16
    0x100288ba8: movk     x10, #0x59b8, lsl #32
    0x100288bac: movk     x10, #0x38bd, lsl #48
    0x100288bb0: cmp      x2, x10
    0x100288bb4: mov      x10, #0x1f93
    0x100288bb8: movk     x10, #0x5c5e, lsl #16
    0x100288bbc: movk     x10, #0xdeae, lsl #32
    0x100288bc0: movk     x10, #0x5577, lsl #48
    0x100288bc4: ccmp     x1, x10, #4, ne
    0x100288bc8: mov      x10, #0xa2f7
    0x100288bcc: movk     x10, #0xa2fc, lsl #16
    0x100288bd0: movk     x10, #0xe838, lsl #32
    0x100288bd4: movk     x10, #0x5e0b, lsl #48
    0x100288bd8: ccmp     x4, x10, #4, ne
    0x100288bdc: mov      x10, #0xd54b
    0x100288be0: movk     x10, #0x9922, lsl #16
    0x100288be4: movk     x10, #0xecfb, lsl #32
    0x100288be8: movk     x10, #0x11c4, lsl #48
    0x100288bec: ccmp     x14, x10, #4, ne
    0x100288bf0: cset     w10, ne
    0x100288bf4: mov      w11, #0x5c4
    0x100288bf8: eor      w11, w9, w11
    0x100288bfc: mul      w10, w10, w11
    0x100288c00: eor      w8, w10, w8
    0x100288c04: adrp     x10, #0x1003e3000
    0x100288c08: add      x10, x10, #0xfb0  ; ptr 0x1003e3fb0
    0x100288c0c: ldr      x8, [x10, w8, sxtw #3]
    0x100288c10: mov      w21, #-0xa794
    0x100288c14: mov      x17, #0xc9d4
    0x100288c18: braa     x8, x17
    0x100288c1c: str      x4, [sp, #0x198]
    0x100288c20: str      w3, [sp, #0x1a4]
    0x100288c24: stp      x2, x23, [sp, #0x1a8]
    0x100288c28: stp      x1, x13, [sp, #0x1b8]
    0x100288c2c: stp      w16, w0, [sp, #0x28]
    0x100288c30: str      w15, [sp, #0x1c]
    0x100288c34: str      x12, [sp, #0x20]
    0x100288c38: mov      w8, #0x71f
    0x100288c3c: eor      w8, w9, w8
    0x100288c40: mov      w13, #0xbc1c
    0x100288c44: movk     w13, #0x2863, lsl #16
    0x100288c48: mov      w11, #0xbc1c
    0x100288c4c: movk     w11, #0x2863, lsl #16
    0x100288c50: sub      w8, w8, #0x14d
    0x100288c54: mov      w9, #0x237
    0x100288c58: orr      w10, w8, w9
    0x100288c5c: mov      x8, #0x2acc
    0x100288c60: movk     x8, #0x66dd, lsl #16
    0x100288c64: movk     x8, #0x1304, lsl #32
    0x100288c68: movk     x8, #0xee3b, lsl #48
    0x100288c6c: add      x8, x14, x8
    0x100288c70: ldrb     w23, [x8]
    0x100288c74: mov      x8, #0x2bfc
    0x100288c78: movk     x8, #0x66dd, lsl #16
    0x100288c7c: movk     x8, #0x1304, lsl #32
    0x100288c80: movk     x8, #0xee3b, lsl #48
    0x100288c84: add      x8, x14, x8
    0x100288c88: ldrb     w7, [x8]
    0x100288c8c: mov      x8, #0x2b94
    0x100288c90: movk     x8, #0x66dd, lsl #16
    0x100288c94: movk     x8, #0x1304, lsl #32
    0x100288c98: movk     x8, #0xee3b, lsl #48
    0x100288c9c: add      x8, x14, x8
    0x100288ca0: ldrb     w22, [x8]
    0x100288ca4: mov      x8, #0x2ad6
    0x100288ca8: movk     x8, #0x66dd, lsl #16
## target 0x10028a900
    0x10028a900: mov      w8, #0x7d4
    0x10028a904: eor      w8, w9, w8
    0x10028a908: mov      w9, #0x7255
    0x10028a90c: movk     w9, #0xcf79, lsl #16
    0x10028a910: add      w8, w8, w9
    0x10028a914: mov      w9, #0x8dc7
    0x10028a918: movk     w9, #0x3086, lsl #16
    0x10028a91c: and      w8, w8, w9
    0x10028a920: ldrb     w5, [x13, #0x62e]
    0x10028a924: ldrb     w14, [x13, #0x465]
    0x10028a928: ldrb     w24, [x13, #0xef]
    0x10028a92c: ldrb     w11, [x13, #0x29c]
    0x10028a930: add      w9, w3, #1
    0x10028a934: b        #0x10028a9a0
    0x10028a938: mov      w9, #0xecad
    0x10028a93c: movk     w9, #0x6458, lsl #16
    0x10028a940: add      w8, w8, w9
    0x10028a944: mov      w9, #0x136f
    0x10028a948: movk     w9, #0x9ba7, lsl #16
    0x10028a94c: and      w8, w8, w9
    0x10028a950: add      w9, w8, #8
    0x10028a954: ldr      w10, [sp, #0x50]
    0x10028a958: eor      w24, w9, w10
    0x10028a95c: strb     w24, [x13, #0xef]
    0x10028a960: lsr      w9, w10, #8
    0x10028a964: eor      w5, w9, #0x1e
    0x10028a968: strb     w5, [x13, #0x62e]
    0x10028a96c: mov      w9, #-0x73
    0x10028a970: eor      w14, w9, w10, lsr #16
    0x10028a974: strb     w14, [x13, #0x465]
    0x10028a978: lsr      w9, w10, #0x18
    0x10028a97c: mov      w10, #0x783a
    0x10028a980: movk     w10, #0x13eb, lsl #16
    0x10028a984: eor      w10, w9, w10
    0x10028a988: str      w10, [sp, #0x50]
    0x10028a98c: mov      w10, #0x75
    0x10028a990: eor      w11, w9, w10
    0x10028a994: strb     w11, [x13, #0x29c]
    0x10028a998: mov      w9, #0x77d8
    0x10028a99c: movk     w9, #0x7f4c, lsl #16
    0x10028a9a0: str      w9, [sp, #0x138]
    0x10028a9a4: stp      w20, w21, [sp, #0xac]
    0x10028a9a8: add      w6, w8, #0x82
    0x10028a9ac: ldrb     w7, [x13, #0x5da]
    0x10028a9b0: ldrb     w8, [x13, #0x5f6]
    0x10028a9b4: str      w8, [sp, #0x16c]
    0x10028a9b8: ldrb     w30, [x13, #0xd3]
    0x10028a9bc: ldrb     w27, [x13, #0x42d]
    0x10028a9c0: ldrb     w8, [x13, #0x2b]
    0x10028a9c4: str      w8, [sp, #0x188]
    0x10028a9c8: ldrb     w16, [x13, #0x210]
    0x10028a9cc: ldrb     w23, [x13, #0x248]
    0x10028a9d0: ldrb     w8, [x13, #0xb7]
    0x10028a9d4: str      w8, [sp, #0x1a4]
    0x10028a9d8: ldrb     w12, [x13, #0x449]
    0x10028a9dc: ldrb     w8, [x13, #0x5be]
    0x10028a9e0: str      w8, [sp, #0x140]
    0x10028a9e4: ldrb     w8, [x13, #0x63]
    0x10028a9e8: str      w8, [sp, #0x144]
    0x10028a9ec: ldrb     w3, [x13, #0x411]
    0x10028a9f0: ldrb     w15, [x13, #0x280]
    0x10028a9f4: ldrb     w4, [x13, #0x3f5]
    0x10028a9f8: ldrb     w22, [x13, #0x264]
    0x10028a9fc: ldrb     w8, [x13, #0x47]
    0x10028aa00: str      w8, [sp, #0x180]
    0x10028aa04: ldrb     w8, [x13, #0x3a1]
    0x10028aa08: str      w8, [sp, #0x13c]
    0x10028aa0c: ldrb     w25, [x13, #0x5a2]
    0x10028aa10: ldrb     w20, [x13, #0x3bd]
    0x10028aa14: ldrb     w0, [x13, #0x3d9]
    0x10028aa18: ldrb     w8, [x13, #0x56a]
    0x10028aa1c: str      w8, [sp, #0x184]
## target 0x10028a938
    0x10028a938: mov      w9, #0xecad
    0x10028a93c: movk     w9, #0x6458, lsl #16
    0x10028a940: add      w8, w8, w9
    0x10028a944: mov      w9, #0x136f
    0x10028a948: movk     w9, #0x9ba7, lsl #16
    0x10028a94c: and      w8, w8, w9
    0x10028a950: add      w9, w8, #8
    0x10028a954: ldr      w10, [sp, #0x50]
    0x10028a958: eor      w24, w9, w10
    0x10028a95c: strb     w24, [x13, #0xef]
    0x10028a960: lsr      w9, w10, #8
    0x10028a964: eor      w5, w9, #0x1e
    0x10028a968: strb     w5, [x13, #0x62e]
    0x10028a96c: mov      w9, #-0x73
    0x10028a970: eor      w14, w9, w10, lsr #16
    0x10028a974: strb     w14, [x13, #0x465]
    0x10028a978: lsr      w9, w10, #0x18
    0x10028a97c: mov      w10, #0x783a
    0x10028a980: movk     w10, #0x13eb, lsl #16
    0x10028a984: eor      w10, w9, w10
    0x10028a988: str      w10, [sp, #0x50]
    0x10028a98c: mov      w10, #0x75
    0x10028a990: eor      w11, w9, w10
    0x10028a994: strb     w11, [x13, #0x29c]
    0x10028a998: mov      w9, #0x77d8
    0x10028a99c: movk     w9, #0x7f4c, lsl #16
    0x10028a9a0: str      w9, [sp, #0x138]
    0x10028a9a4: stp      w20, w21, [sp, #0xac]
    0x10028a9a8: add      w6, w8, #0x82
    0x10028a9ac: ldrb     w7, [x13, #0x5da]
    0x10028a9b0: ldrb     w8, [x13, #0x5f6]
    0x10028a9b4: str      w8, [sp, #0x16c]
    0x10028a9b8: ldrb     w30, [x13, #0xd3]
    0x10028a9bc: ldrb     w27, [x13, #0x42d]
    0x10028a9c0: ldrb     w8, [x13, #0x2b]
    0x10028a9c4: str      w8, [sp, #0x188]
    0x10028a9c8: ldrb     w16, [x13, #0x210]
    0x10028a9cc: ldrb     w23, [x13, #0x248]
    0x10028a9d0: ldrb     w8, [x13, #0xb7]
    0x10028a9d4: str      w8, [sp, #0x1a4]
    0x10028a9d8: ldrb     w12, [x13, #0x449]
    0x10028a9dc: ldrb     w8, [x13, #0x5be]
    0x10028a9e0: str      w8, [sp, #0x140]
    0x10028a9e4: ldrb     w8, [x13, #0x63]
    0x10028a9e8: str      w8, [sp, #0x144]
    0x10028a9ec: ldrb     w3, [x13, #0x411]
    0x10028a9f0: ldrb     w15, [x13, #0x280]
    0x10028a9f4: ldrb     w4, [x13, #0x3f5]
    0x10028a9f8: ldrb     w22, [x13, #0x264]
    0x10028a9fc: ldrb     w8, [x13, #0x47]
    0x10028aa00: str      w8, [sp, #0x180]
    0x10028aa04: ldrb     w8, [x13, #0x3a1]
    0x10028aa08: str      w8, [sp, #0x13c]
    0x10028aa0c: ldrb     w25, [x13, #0x5a2]
    0x10028aa10: ldrb     w20, [x13, #0x3bd]
    0x10028aa14: ldrb     w0, [x13, #0x3d9]
    0x10028aa18: ldrb     w8, [x13, #0x56a]
    0x10028aa1c: str      w8, [sp, #0x184]
    0x10028aa20: ldrb     w8, [x13, #0x1d8]
    0x10028aa24: str      w8, [sp, #0x148]
    0x10028aa28: ldrb     w17, [x13, #0x612]
    0x10028aa2c: ldrb     w2, [x13, #0x22c]
    0x10028aa30: ldrb     w8, [x13, #0x586]
    0x10028aa34: str      w8, [sp, #0x17c]
    0x10028aa38: ldrb     w8, [x13, #0x7f]
    0x10028aa3c: str      w8, [sp, #0x170]
    0x10028aa40: ldrb     w1, [x13, #0x1f4]
    0x10028aa44: ldrb     w26, [x13, #0x9b]
    0x10028aa48: mov      x21, x24
    0x10028aa4c: str      w15, [sp, #0x6c]
    0x10028aa50: eor      w8, w15, #0x66666666
    0x10028aa54: and      w8, w8, #0xff
## target 0x10029ed84
    0x10029ed84: b        #0x10029d664
    0x10029ed88: mov      w8, #0x718
    0x10029ed8c: ldr      x9, [sp, #0x1a8]
    0x10029ed90: eor      w11, w9, w8
    0x10029ed94: mov      w8, #0x1c9
    0x10029ed98: mul      w9, w22, w8
    0x10029ed9c: mov      w15, #0xb3c5
    0x10029eda0: movk     w15, #0x91a2, lsl #16
    0x10029eda4: mov      w8, #0x625d
    0x10029eda8: movk     w8, #0xc41a, lsl #16
    0x10029edac: add      w17, w9, w8
    0x10029edb0: mov      w20, #0x708
    0x10029edb4: add      x13, sp, #1, lsl #12
    0x10029edb8: add      x13, x13, #0x760
    0x10029edbc: mov      w8, #0x61
    0x10029edc0: mul      w4, w22, w8
    0x10029edc4: mov      w8, #0xc18d
    0x10029edc8: movk     w8, #0xb171, lsl #16
    0x10029edcc: add      w10, w22, w8
    0x10029edd0: add      w14, w17, #0x392
    0x10029edd4: lsr      w10, w10, #2
    0x10029edd8: mov      w12, #0xefdf
    0x10029eddc: movk     w12, #0xbf9e, lsl #16
    0x10029ede0: eor      w12, w10, w12
    0x10029ede4: str      w11, [sp, #0x1a4]
    0x10029ede8: sub      w0, w11, #0x3dc
    0x10029edec: lsl      w10, w10, w0
    0x10029edf0: umull    x0, w14, w15
    0x10029edf4: mov      w1, #0xdfbe
    0x10029edf8: movk     w1, #0x7f3d, lsl #16
    0x10029edfc: and      w10, w10, w1
    0x10029ee00: add      w8, w10, w12
    0x10029ee04: str      w8, [sp, #0x198]
    0x10029ee08: mov      w12, #0x9e6c
    0x10029ee0c: movk     w12, #0x65e7, lsl #16
    0x10029ee10: add      w8, w8, w12
    0x10029ee14: str      x8, [sp, #0x190]
    0x10029ee18: lsr      x1, x0, #0x2a
    0x10029ee1c: mov      w8, #0xc0a9
    0x10029ee20: movk     w8, #0x3c1b, lsl #16
    0x10029ee24: add      w6, w4, w8
    0x10029ee28: add      w3, w6, #0x61
    0x10029ee2c: mov      w0, #0x2a8b
    0x10029ee30: movk     w0, #0xbf11, lsl #16
    0x10029ee34: umull    x2, w3, w0
    0x10029ee38: lsr      x5, x2, #0x2a
    0x10029ee3c: msub     w7, w1, w20, w14
    0x10029ee40: mov      w1, #0x55c
    0x10029ee44: add      x2, sp, #0x1e0
    0x10029ee48: umull    x14, w6, w0
    0x10029ee4c: lsr      x14, x14, #0x2a
    0x10029ee50: msub     w21, w14, w1, w6
    0x10029ee54: msub     w23, w5, w1, w3
    0x10029ee58: mov      w8, #0xecd
    0x10029ee5c: movk     w8, #0xc41c, lsl #16
    0x10029ee60: add      w14, w9, w8
    0x10029ee64: add      w9, w14, #0x55b
    0x10029ee68: umull    x3, w9, w15
    0x10029ee6c: lsr      x3, x3, #0x2a
    0x10029ee70: add      w19, w6, #0x123
    0x10029ee74: msub     w3, w3, w20, w9
    0x10029ee78: umull    x9, w19, w0
    0x10029ee7c: lsr      x9, x9, #0x2a
    0x10029ee80: mov      w8, #0x1b99
    0x10029ee84: movk     w8, #0x3c1c, lsl #16
    0x10029ee88: add      w5, w4, w8
    0x10029ee8c: add      w4, w5, #0xc2
    0x10029ee90: umull    x24, w4, w0
    0x10029ee94: msub     w9, w9, w1, w19
    0x10029ee98: lsr      x19, x24, #0x2a
    0x10029ee9c: msub     w4, w19, w1, w4
    0x10029eea0: add      w24, w17, #0x1c9
## target 0x10029f580
    0x10029f580: ldr      w5, [sp, #0x1a4]
    0x10029f584: sub      w9, w5, #0x19
    0x10029f588: mov      w8, #0xb1c9
    0x10029f58c: movk     w8, #0xf2f4, lsl #16
    0x10029f590: add      w17, w8, w7
    0x10029f594: str      w9, [sp, #0x1a8]
    0x10029f598: add      w8, w17, w9
    0x10029f59c: mov      w9, #0xffed
    0x10029f5a0: movk     w9, #0x5ef6, lsl #16
    0x10029f5a4: eor      w9, w9, w8, lsr #2
    0x10029f5a8: mov      w10, #0xffda
    0x10029f5ac: movk     w10, #0x3ded, lsl #16
    0x10029f5b0: and      w8, w10, w8, lsr #1
    0x10029f5b4: add      w8, w9, w8
    0x10029f5b8: mov      w9, #0xbafb
    0x10029f5bc: movk     w9, #0xffbb, lsl #16
    0x10029f5c0: add      w10, w7, #9
    0x10029f5c4: add      w16, w17, #0x780
    0x10029f5c8: extr     w10, w10, w16, #5
    0x10029f5cc: add      w6, w8, w9
    0x10029f5d0: mov      w8, #0x6bcc
    0x10029f5d4: movk     w8, #0xae5a, lsl #16
    0x10029f5d8: and      w8, w8, w10, lsl #1
    0x10029f5dc: sub      w8, w10, w8
    0x10029f5e0: mov      w9, #0x35e6
    0x10029f5e4: movk     w9, #0x572d, lsl #16
    0x10029f5e8: mov      w10, #0x15e6
    0x10029f5ec: add      w8, w8, w9
    0x10029f5f0: eor      w9, w8, w10
    0x10029f5f4: mov      w10, #0x2000
    0x10029f5f8: movk     w10, #0x572d, lsl #16
    0x10029f5fc: eor      w8, w8, w10
    0x10029f600: mov      w10, #0xbd44
    0x10029f604: movk     w10, #0x5ac5, lsl #16
    0x10029f608: extr     w8, w9, w8, #0xd
    0x10029f60c: and      w9, w10, w8, lsl #1
    0x10029f610: sub      w8, w8, w9
    0x10029f614: mov      w9, #0xdea2
    0x10029f618: movk     w9, #0xad62, lsl #16
    0x10029f61c: add      w8, w8, w9
    0x10029f620: mov      w9, #0x1ea2
    0x10029f624: eor      w9, w8, w9
    0x10029f628: mov      w10, #0xc000
    0x10029f62c: movk     w10, #0xad62, lsl #16
    0x10029f630: eor      w8, w8, w10
    0x10029f634: extr     w8, w9, w8, #0xe
    0x10029f638: mov      w9, #0x6fbf
    0x10029f63c: movk     w9, #0xfee3, lsl #16
    0x10029f640: eor      w9, w8, w9
    0x10029f644: mov      w10, #0xdf7e
    0x10029f648: movk     w10, #0xfdc6, lsl #16
    0x10029f64c: and      w8, w10, w8, lsl #1
    0x10029f650: mov      w10, #0x350a
    0x10029f654: movk     w10, #0xeba, lsl #16
    0x10029f658: mov      w11, #0x61
    0x10029f65c: madd     w24, w7, w11, w10
    0x10029f660: add      w10, w24, #0x61
    0x10029f664: umull    x16, w10, w0
    0x10029f668: add      w8, w8, w9
    0x10029f66c: lsr      x9, x16, #0x2a
    0x10029f670: msub     w9, w9, w1, w10
    0x10029f674: mov      w10, #0x8f18
    0x10029f678: movk     w10, #0x1e47, lsl #16
    0x10029f67c: madd     w10, w6, w11, w10
    0x10029f680: umull    x16, w10, w0
    0x10029f684: mov      w4, #0xa8a1
    0x10029f688: movk     w4, #0x6bd2, lsl #16
    0x10029f68c: madd     w8, w8, w11, w4
    0x10029f690: lsr      x16, x16, #0x2a
    0x10029f694: msub     w19, w16, w1, w10
    0x10029f698: mov      w10, #0xf65d
    0x10029f69c: movk     w10, #0xb6df, lsl #16
## target 0x1002a0ff0
    0x1002a0ff0: mov      w12, #0x61
    0x1002a0ff4: mov      w8, #0xbee0
    0x1002a0ff8: movk     w8, #0xebe4, lsl #16
    0x1002a0ffc: madd     w8, w19, w12, w8
    0x1002a1000: mov      w14, #0x2a8b
    0x1002a1004: movk     w14, #0xbf11, lsl #16
    0x1002a1008: umull    x9, w8, w14
    0x1002a100c: lsr      x9, x9, #0x2a
    0x1002a1010: mov      w15, #0x55c
    0x1002a1014: msub     w8, w9, w15, w8
    0x1002a1018: add      x0, sp, #0x1e0
    0x1002a101c: ldr      w9, [x0, w8, uxtw #2]
    0x1002a1020: sub      w8, w24, #0xa1
    0x1002a1024: ldr      x10, [sp, #0x1c0]
    0x1002a1028: ldr      x10, [x10]
    0x1002a102c: add      x10, x10, x19, lsl #2
    0x1002a1030: mov      x11, #0x3efe
    0x1002a1034: movk     x11, #0x5a88, lsl #16
    0x1002a1038: movk     x11, #0x13fd, lsl #32
    0x1002a103c: movk     x11, #0xa2cb, lsl #48
    0x1002a1040: add      x10, x10, x11
    0x1002a1044: str      w9, [x10]
    0x1002a1048: add      x19, x19, #1
    0x1002a104c: mov      w9, #0x5520
    0x1002a1050: movk     w9, #0x61db, lsl #16
    0x1002a1054: add      x9, x9, #0x100
    0x1002a1058: cmp      x19, x9
    0x1002a105c: cset     w9, eq
    0x1002a1060: eor      w9, w8, w9
    0x1002a1064: mov      w10, #1
    0x1002a1068: bic      w9, w10, w9
    0x1002a106c: mov      w10, #0x1fb
    0x1002a1070: mul      w9, w9, w10
    0x1002a1074: eor      w9, w9, w24
    0x1002a1078: ldr      x9, [x7, w9, sxtw #3]
    0x1002a107c: mov      x17, #0x5d92
    0x1002a1080: braa     x9, x17
    0x1002a1084: mov      w9, #0x24
    0x1002a1088: orr      w11, w8, w9
    0x1002a108c: mov      w8, #0x1d73
    0x1002a1090: movk     w8, #0x95a8, lsl #16
    0x1002a1094: mov      w10, #0x2f02
    0x1002a1098: movk     w10, #0x835b, lsl #16
    0x1002a109c: mov      w13, #0xc1c4
    0x1002a10a0: movk     w13, #0x6169, lsl #16
    0x1002a10a4: mov      w16, #0x8b3b
    0x1002a10a8: movk     w16, #0x54f4, lsl #16
    0x1002a10ac: mov      w3, #0x3f83
    0x1002a10b0: movk     w3, #0x1f0c, lsl #16
    0x1002a10b4: mov      w4, #0x5ddc
    0x1002a10b8: movk     w4, #0x17af, lsl #16
    0x1002a10bc: mov      w1, #0xd94
    0x1002a10c0: movk     w1, #0x963, lsl #16
    0x1002a10c4: sub      w2, w11, #0x21
    0x1002a10c8: mov      w11, #0xa1a
    0x1002a10cc: movk     w11, #0xc908, lsl #16
    0x1002a10d0: eor      w11, w2, w11
    0x1002a10d4: ldr      w17, [sp, #0x10c]
    0x1002a10d8: add      w11, w11, w17
    0x1002a10dc: str      w11, [sp, #0x1b8]
    0x1002a10e0: eor      w6, w11, w1
    0x1002a10e4: mov      w7, #0x1c9
    0x1002a10e8: mov      w21, #0x392
    0x1002a10ec: mov      w24, #0xb3c5
    0x1002a10f0: movk     w24, #0x91a2, lsl #16
    0x1002a10f4: mov      w25, #0x708
    0x1002a10f8: add      x26, sp, #1, lsl #12
    0x1002a10fc: add      x26, x26, #0x760
    0x1002a1100: mov      w20, #0x66
    0x1002a1104: mov      w27, #-0x61c40000
    0x1002a1108: mov      w30, #0x9500
    0x1002a110c: movk     w30, #0x447a, lsl #16
## target 0x1002a1084
    0x1002a1084: mov      w9, #0x24
    0x1002a1088: orr      w11, w8, w9
    0x1002a108c: mov      w8, #0x1d73
    0x1002a1090: movk     w8, #0x95a8, lsl #16
    0x1002a1094: mov      w10, #0x2f02
    0x1002a1098: movk     w10, #0x835b, lsl #16
    0x1002a109c: mov      w13, #0xc1c4
    0x1002a10a0: movk     w13, #0x6169, lsl #16
    0x1002a10a4: mov      w16, #0x8b3b
    0x1002a10a8: movk     w16, #0x54f4, lsl #16
    0x1002a10ac: mov      w3, #0x3f83
    0x1002a10b0: movk     w3, #0x1f0c, lsl #16
    0x1002a10b4: mov      w4, #0x5ddc
    0x1002a10b8: movk     w4, #0x17af, lsl #16
    0x1002a10bc: mov      w1, #0xd94
    0x1002a10c0: movk     w1, #0x963, lsl #16
    0x1002a10c4: sub      w2, w11, #0x21
    0x1002a10c8: mov      w11, #0xa1a
    0x1002a10cc: movk     w11, #0xc908, lsl #16
    0x1002a10d0: eor      w11, w2, w11
    0x1002a10d4: ldr      w17, [sp, #0x10c]
    0x1002a10d8: add      w11, w11, w17
    0x1002a10dc: str      w11, [sp, #0x1b8]
    0x1002a10e0: eor      w6, w11, w1
    0x1002a10e4: mov      w7, #0x1c9
    0x1002a10e8: mov      w21, #0x392
    0x1002a10ec: mov      w24, #0xb3c5
    0x1002a10f0: movk     w24, #0x91a2, lsl #16
    0x1002a10f4: mov      w25, #0x708
    0x1002a10f8: add      x26, sp, #1, lsl #12
    0x1002a10fc: add      x26, x26, #0x760
    0x1002a1100: mov      w20, #0x66
    0x1002a1104: mov      w27, #-0x61c40000
    0x1002a1108: mov      w30, #0x9500
    0x1002a110c: movk     w30, #0x447a, lsl #16
    0x1002a1110: mov      w5, #0x2500
    0x1002a1114: movk     w5, #0xee26, lsl #16
    0x1002a1118: mov      w17, #0x2e5a
    0x1002a111c: movk     w17, #0x3158, lsl #16
    0x1002a1120: add      w1, w17, #0xa6
    0x1002a1124: and      w19, w1, #3
    0x1002a1128: and      w22, w17, #1
    0x1002a112c: eor      w19, w19, w22
    0x1002a1130: add      w1, w10, w1, uxtb
    0x1002a1134: sub      w1, w1, w19, lsl #1
    0x1002a1138: eor      w1, w1, w10
    0x1002a113c: mul      w19, w1, w7
    0x1002a1140: mov      w11, #0xb27d
    0x1002a1144: movk     w11, #0xf7f5, lsl #16
    0x1002a1148: eor      w19, w19, w11
    0x1002a114c: mul      w1, w1, w21
    0x1002a1150: mov      w11, #0x64fa
    0x1002a1154: movk     w11, #0x6feb, lsl #16
    0x1002a1158: and      w1, w1, w11
    0x1002a115c: add      w1, w1, w19
    0x1002a1160: mov      w11, #0x51c3
    0x1002a1164: movk     w11, #0x80e, lsl #16
    0x1002a1168: add      w1, w1, w11
    0x1002a116c: umull    x19, w1, w24
    0x1002a1170: lsr      x19, x19, #0x2a
    0x1002a1174: msub     w1, w19, w25, w1
    0x1002a1178: ldrb     w1, [x26, w1, uxtw]
    0x1002a117c: mov      w11, #0x11
    0x1002a1180: eor      w19, w1, w11
    0x1002a1184: mov      w11, #0xb3ea
    0x1002a1188: movk     w11, #0x3b77, lsl #16
    0x1002a118c: eor      w1, w1, w11
    0x1002a1190: lsl      w19, w19, #1
    0x1002a1194: and      w19, w19, #0xfffffff7
    0x1002a1198: add      w1, w19, w1
    0x1002a119c: mov      w11, #0x551
    0x1002a11a0: mov      w19, #0xf001
## target 0x1002a1e58
    0x1002a1e58: sub      w13, w28, #0xc1
    0x1002a1e5c: mov      w14, #0x61
    0x1002a1e60: mov      w8, #0xeb37
    0x1002a1e64: movk     w8, #0xd0cf, lsl #16
    0x1002a1e68: madd     w8, w19, w14, w8
    0x1002a1e6c: mov      w15, #0x2a8b
    0x1002a1e70: movk     w15, #0xbf11, lsl #16
    0x1002a1e74: umull    x9, w8, w15
    0x1002a1e78: lsr      x9, x9, #0x2a
    0x1002a1e7c: mov      w0, #0x55c
    0x1002a1e80: msub     w8, w9, w0, w8
    0x1002a1e84: add      x1, sp, #0x1e0
    0x1002a1e88: ldr      w8, [x1, w8, uxtw #2]
    0x1002a1e8c: ldr      x9, [sp, #0x1c0]
    0x1002a1e90: ldr      x9, [x9]
    0x1002a1e94: add      x9, x9, x19, lsl #2
    0x1002a1e98: mov      x10, #0x35da
    0x1002a1e9c: movk     x10, #0xb5c9, lsl #16
    0x1002a1ea0: movk     x10, #0x13fe, lsl #32
    0x1002a1ea4: movk     x10, #0xa2cb, lsl #48
    0x1002a1ea8: add      x9, x9, x10
    0x1002a1eac: str      w8, [x9]
    0x1002a1eb0: add      x19, x19, #1
    0x1002a1eb4: eor      x8, x13, x11
    0x1002a1eb8: cmp      x19, x8
    0x1002a1ebc: cset     w8, ne
    0x1002a1ec0: lsl      w9, w8, #5
    0x1002a1ec4: sub      w8, w9, w8
    0x1002a1ec8: eor      w8, w8, w28
    0x1002a1ecc: ldr      x8, [x12, w8, sxtw #3]
    0x1002a1ed0: mov      x17, #0x4655
    0x1002a1ed4: braa     x8, x17
    0x1002a1ed8: mov      w5, #0x1794
    0x1002a1edc: movk     w5, #0x6f07, lsl #16
    0x1002a1ee0: mov      w6, #0x3a7e
    0x1002a1ee4: movk     w6, #0x6943, lsl #16
    0x1002a1ee8: mov      w11, #0xac35
    0x1002a1eec: movk     w11, #0x6379, lsl #16
    0x1002a1ef0: mov      w10, #0x9d2b
    0x1002a1ef4: movk     w10, #0xa6b, lsl #16
    0x1002a1ef8: mov      w8, #0x812e
    0x1002a1efc: movk     w8, #0x865a, lsl #16
    0x1002a1f00: ldr      w9, [sp, #0x138]
    0x1002a1f04: eor      w8, w9, w8
    0x1002a1f08: add      w17, w5, #0x4ca
    0x1002a1f0c: mov      w9, #0x6b1
    0x1002a1f10: eor      w2, w13, w9
    0x1002a1f14: mov      w9, #0x59c
    0x1002a1f18: eor      w7, w13, w9
    0x1002a1f1c: mov      w20, #0x1c9
    0x1002a1f20: mov      w22, #0x392
    0x1002a1f24: mov      w25, #0xb3c5
    0x1002a1f28: movk     w25, #0x91a2, lsl #16
    0x1002a1f2c: mov      w26, #0x708
    0x1002a1f30: add      x27, sp, #1, lsl #12
    0x1002a1f34: add      x27, x27, #0x760
    0x1002a1f38: mov      w30, #0x66
    0x1002a1f3c: mov      w28, #0xf000
    0x1002a1f40: movk     w28, #0x378e, lsl #16
    0x1002a1f44: mov      w24, #0xda00
    0x1002a1f48: movk     w24, #0x55a2, lsl #16
    0x1002a1f4c: add      w19, w17, #0xa2
    0x1002a1f50: and      w23, w7, w19, lsl #1
    0x1002a1f54: add      w19, w10, w19, uxtb
    0x1002a1f58: sub      w19, w19, w23
    0x1002a1f5c: eor      w19, w19, w10
    0x1002a1f60: mul      w23, w19, w20
    0x1002a1f64: mov      w9, #0xf37d
    0x1002a1f68: movk     w9, #0xabef, lsl #16
    0x1002a1f6c: eor      w23, w23, w9
    0x1002a1f70: mul      w19, w19, w22
    0x1002a1f74: mov      w9, #0xe6fa
## target 0x1002a284c
    0x1002a284c: mov      w8, #0xca6
    0x1002a2850: movk     w8, #0xfabd, lsl #16
    0x1002a2854: mov      w16, #0xc05f
    0x1002a2858: movk     w16, #0xfa6c, lsl #16
    0x1002a285c: mov      w0, #0xdfca
    0x1002a2860: movk     w0, #0xf2c3, lsl #16
    0x1002a2864: mov      w1, #0x6a6d
    0x1002a2868: movk     w1, #0x9b6b, lsl #16
    0x1002a286c: mov      w2, #0x6fb0
    0x1002a2870: movk     w2, #0x6283, lsl #16
    0x1002a2874: mov      w3, #0x3c30
    0x1002a2878: movk     w3, #0x3e1f, lsl #16
    0x1002a287c: mov      w4, #0xb3c1
    0x1002a2880: movk     w4, #0x305b, lsl #16
    0x1002a2884: mov      w10, #0xcd65
    0x1002a2888: movk     w10, #0x82b9, lsl #16
    0x1002a288c: add      w10, w10, #0x465
    0x1002a2890: eor      w12, w9, w10
    0x1002a2894: ldr      w9, [sp, #0x13c]
    0x1002a2898: ldr      w10, [sp, #0x134]
    0x1002a289c: eor      w9, w10, w9
    0x1002a28a0: ldr      w10, [sp, #0x138]
    0x1002a28a4: eor      w9, w9, w10
    0x1002a28a8: mov      w10, #0xf819
    0x1002a28ac: movk     w10, #0x1874, lsl #16
    0x1002a28b0: add      w10, w12, w10
    0x1002a28b4: eor      w13, w9, w10
    0x1002a28b8: mov      w9, #0x5f36
    0x1002a28bc: movk     w9, #0xb48d, lsl #16
    0x1002a28c0: add      w9, w12, w9
    0x1002a28c4: mov      w10, #0x9fff
    0x1002a28c8: movk     w10, #0x4b72, lsl #16
    0x1002a28cc: and      w9, w9, w10
    0x1002a28d0: sub      w6, w9, #0x298
    0x1002a28d4: mov      w7, #0x1c9
    0x1002a28d8: mov      w19, #0x392
    0x1002a28dc: mov      w23, #0xb3c5
    0x1002a28e0: movk     w23, #0x91a2, lsl #16
    0x1002a28e4: mov      w24, #0x708
    0x1002a28e8: add      x25, sp, #1, lsl #12
    0x1002a28ec: add      x25, x25, #0x760
    0x1002a28f0: mov      w21, #0x66
    0x1002a28f4: mov      w27, #-0x3e2a0000
    0x1002a28f8: mov      w17, #0x9a7b
    0x1002a28fc: movk     w17, #0x279d, lsl #16
    0x1002a2900: add      w28, w17, #0x85
    0x1002a2904: lsl      w30, w28, #1
    0x1002a2908: and      w30, w30, #0x60
    0x1002a290c: add      w28, w3, w28, uxtb
    0x1002a2910: sub      w28, w28, w30
    0x1002a2914: eor      w28, w28, w3
    0x1002a2918: mul      w30, w28, w7
    0x1002a291c: mov      w10, #0xbf7f
    0x1002a2920: movk     w10, #0xbfa6, lsl #16
    0x1002a2924: eor      w30, w30, w10
    0x1002a2928: mul      w28, w28, w19
    0x1002a292c: mov      w10, #0x7efe
    0x1002a2930: movk     w10, #0xd, lsl #16
    0x1002a2934: and      w28, w28, w10
    0x1002a2938: add      w28, w28, w30
    0x1002a293c: mov      w10, #0x44c1
    0x1002a2940: movk     w10, #0x405d, lsl #16
    0x1002a2944: add      w28, w28, w10
    0x1002a2948: umull    x30, w28, w23
    0x1002a294c: lsr      x30, x30, #0x2a
    0x1002a2950: msub     w28, w30, w24, w28
    0x1002a2954: ldrb     w28, [x25, w28, uxtw]
    0x1002a2958: mov      w10, #0xb1
    0x1002a295c: eor      w28, w28, w10
    0x1002a2960: mov      w10, #0xf76f
    0x1002a2964: movk     w10, #0xfdff, lsl #16
    0x1002a2968: add      w30, w10, #0x58f
## target 0x1002a3ac0
    0x1002a3ac0: mov      w8, #0x35d
    0x1002a3ac4: eor      w8, w16, w8
    0x1002a3ac8: mov      w5, #0x421a
    0x1002a3acc: movk     w5, #0xcdfd, lsl #16
    0x1002a3ad0: mov      w6, #0xb3fa
    0x1002a3ad4: movk     w6, #0xaa1f, lsl #16
    0x1002a3ad8: mov      w7, #0xcd14
    0x1002a3adc: movk     w7, #0x9ba0, lsl #16
    0x1002a3ae0: mov      w20, #0x34e9
    0x1002a3ae4: movk     w20, #0x662b, lsl #16
    0x1002a3ae8: mov      w21, #0x51dc
    0x1002a3aec: movk     w21, #0x62c8, lsl #16
    0x1002a3af0: mov      w22, #0xe658
    0x1002a3af4: movk     w22, #0x3c31, lsl #16
    0x1002a3af8: mov      w9, #0xcab2
    0x1002a3afc: movk     w9, #0xe2a3, lsl #16
    0x1002a3b00: ldr      w10, [sp, #0x144]
    0x1002a3b04: eor      w24, w10, w9
    0x1002a3b08: sub      w9, w8, #0x5c8
    0x1002a3b0c: mov      w10, #0x66d
    0x1002a3b10: orr      w2, w9, w10
    0x1002a3b14: sub      w25, w8, #0x473
    0x1002a3b18: mov      w27, #0x1c9
    0x1002a3b1c: mov      w30, #0x392
    0x1002a3b20: mov      w9, #0xb3c5
    0x1002a3b24: movk     w9, #0x91a2, lsl #16
    0x1002a3b28: mov      w13, #0x708
    0x1002a3b2c: add      x12, sp, #1, lsl #12
    0x1002a3b30: add      x12, x12, #0x760
    0x1002a3b34: mov      w8, #0xfbb5
    0x1002a3b38: movk     w8, #0x4c2f, lsl #16
    0x1002a3b3c: sub      w16, w8, #0xab5
    0x1002a3b40: mov      w8, #0x66
    0x1002a3b44: mov      w17, #0x401b
    0x1002a3b48: movk     w17, #0x10f6, lsl #16
    0x1002a3b4c: add      w19, w17, #0xe5
    0x1002a3b50: mov      w10, #0x8e
    0x1002a3b54: and      w23, w10, w19, lsl #1
    0x1002a3b58: mov      w10, #0xecd8
    0x1002a3b5c: movk     w10, #0xfc9e, lsl #16
    0x1002a3b60: add      w26, w2, w10
    0x1002a3b64: add      w19, w26, w19, uxtb
    0x1002a3b68: sub      w19, w19, w23
    0x1002a3b6c: add      w23, w10, #0x66f
    0x1002a3b70: eor      w19, w19, w23
    0x1002a3b74: mul      w23, w19, w27
    0x1002a3b78: mov      w10, #0xfefb
    0x1002a3b7c: movk     w10, #0xfbfe, lsl #16
    0x1002a3b80: eor      w23, w23, w10
    0x1002a3b84: mul      w19, w19, w30
    0x1002a3b88: mov      w10, #0xfdf6
    0x1002a3b8c: movk     w10, #0x7d, lsl #16
    0x1002a3b90: and      w19, w19, w10
    0x1002a3b94: add      w19, w19, w23
    0x1002a3b98: mov      w10, #0x545
    0x1002a3b9c: movk     w10, #0x405, lsl #16
    0x1002a3ba0: add      w19, w19, w10
    0x1002a3ba4: umull    x23, w19, w9
    0x1002a3ba8: lsr      x23, x23, #0x2a
    0x1002a3bac: msub     w19, w23, w13, w19
    0x1002a3bb0: ldrb     w19, [x12, w19, uxtw]
    0x1002a3bb4: eor      w23, w19, #0x30
    0x1002a3bb8: mov      w10, #0xb5cd
    0x1002a3bbc: movk     w10, #0x7bfd, lsl #16
    0x1002a3bc0: eor      w19, w19, w10
    0x1002a3bc4: mov      w10, #0x1e8
    0x1002a3bc8: and      w23, w10, w23, lsl #1
    0x1002a3bcc: add      w19, w23, w19
    0x1002a3bd0: mov      w10, #0x551
    0x1002a3bd4: mov      w11, #0xa01
    0x1002a3bd8: movk     w11, #0xd03f, lsl #16
    0x1002a3bdc: madd     w19, w19, w10, w11
## target 0x1002a3f0c
    0x1002a3f0c: sub      w8, w2, #0x5d7
    0x1002a3f10: mov      w9, #0x166
    0x1002a3f14: orr      w8, w8, w9
    0x1002a3f18: mov      w15, #0x61
    0x1002a3f1c: mov      w9, #0xfc44
    0x1002a3f20: movk     w9, #0xf590, lsl #16
    0x1002a3f24: eor      w9, w8, w9
    0x1002a3f28: madd     w9, w23, w15, w9
    0x1002a3f2c: mov      w0, #0x2a8b
    0x1002a3f30: movk     w0, #0xbf11, lsl #16
    0x1002a3f34: umull    x10, w9, w0
    0x1002a3f38: lsr      x10, x10, #0x2a
    0x1002a3f3c: mov      w1, #0x55c
    0x1002a3f40: msub     w9, w10, w1, w9
    0x1002a3f44: add      x3, sp, #0x1e0
    0x1002a3f48: ldr      w9, [x3, w9, uxtw #2]
    0x1002a3f4c: ldr      x10, [x26]
    0x1002a3f50: add      x10, x10, x23, lsl #2
    0x1002a3f54: mov      x11, #0x8766
    0x1002a3f58: movk     x11, #0xeeb9, lsl #16
    0x1002a3f5c: movk     x11, #0x13fd, lsl #32
    0x1002a3f60: movk     x11, #0xa2cb, lsl #48
    0x1002a3f64: add      x10, x10, x11
    0x1002a3f68: str      w9, [x10]
    0x1002a3f6c: add      x23, x23, #1
    0x1002a3f70: mov      w9, #6
    0x1002a3f74: movk     w9, #0x3ccf, lsl #16
    0x1002a3f78: add      x9, x9, #0x100
    0x1002a3f7c: cmp      x23, x9
    0x1002a3f80: cset     w9, eq
    0x1002a3f84: mov      w10, #0xcc
    0x1002a3f88: mul      w9, w9, w10
    0x1002a3f8c: eor      w9, w9, w2
    0x1002a3f90: ldr      x9, [x4, w9, sxtw #3]
    0x1002a3f94: mov      x17, #0x4655
    0x1002a3f98: braa     x9, x17
    0x1002a3f9c: mov      w10, #0xf7a3
    0x1002a3fa0: movk     w10, #0xc833, lsl #16
    0x1002a3fa4: mov      w11, #0x5f99
    0x1002a3fa8: movk     w11, #0xad22, lsl #16
    0x1002a3fac: mov      w14, #0x3465
    0x1002a3fb0: movk     w14, #0xaaac, lsl #16
    0x1002a3fb4: mov      w13, #0x7c04
    0x1002a3fb8: movk     w13, #0x9a1b, lsl #16
    0x1002a3fbc: mov      w2, #0x99e0
    0x1002a3fc0: movk     w2, #0x5584, lsl #16
    0x1002a3fc4: mov      w5, #0x323d
    0x1002a3fc8: movk     w5, #0x4d3c, lsl #16
    0x1002a3fcc: mov      w6, #0x1064
    0x1002a3fd0: movk     w6, #0x3d3, lsl #16
    0x1002a3fd4: mov      w12, #0x29fa
    0x1002a3fd8: movk     w12, #0xa03b, lsl #16
    0x1002a3fdc: add      w8, w8, w12
    0x1002a3fe0: mov      w12, #0xd5ff
    0x1002a3fe4: movk     w12, #0x5fc4, lsl #16
    0x1002a3fe8: and      w4, w8, w12
    0x1002a3fec: mov      w8, #0x2ac5
    0x1002a3ff0: movk     w8, #0x7b0, lsl #16
    0x1002a3ff4: ldr      w12, [sp, #0x118]
    0x1002a3ff8: add      w9, w12, w8
    0x1002a3ffc: add      w8, w4, w14
    0x1002a4000: str      w9, [sp, #0x1a4]
    0x1002a4004: eor      w7, w8, w9
    0x1002a4008: mov      w21, #0x1c9
    0x1002a400c: mov      w23, #0x392
    0x1002a4010: mov      w14, #0xb3c5
    0x1002a4014: movk     w14, #0x91a2, lsl #16
    0x1002a4018: mov      w26, #0x708
    0x1002a401c: add      x27, sp, #1, lsl #12
    0x1002a4020: add      x27, x27, #0x760
    0x1002a4024: mov      w28, #0x66
    0x1002a4028: mov      w25, #0x398e0000
## target 0x1002a5330
    0x1002a5330: mov      w8, #0x743
    0x1002a5334: eor      w8, w12, w8
    0x1002a5338: mov      w9, #0x49
    0x1002a533c: mul      w8, w8, w9
    0x1002a5340: mov      w9, #0x61
    0x1002a5344: mov      w13, #0x7cfe
    0x1002a5348: movk     w13, #0xb68c, lsl #16
    0x1002a534c: add      w13, w13, w23, lsl #1
    0x1002a5350: mov      w4, #0x7d40
    0x1002a5354: movk     w4, #0xf706, lsl #16
    0x1002a5358: and      w13, w13, w4
    0x1002a535c: sub      w13, w23, w13
    0x1002a5360: mov      w14, #0x7d1f
    0x1002a5364: movk     w14, #0x56c9, lsl #16
    0x1002a5368: add      w16, w13, w14
    0x1002a536c: madd     w13, w23, w9, w8
    0x1002a5370: mov      w14, #0x90fe
    0x1002a5374: movk     w14, #0x159a, lsl #16
    0x1002a5378: add      w15, w13, w14
    0x1002a537c: mov      w13, #0x2a8b
    0x1002a5380: movk     w13, #0xbf11, lsl #16
    0x1002a5384: umull    x14, w15, w13
    0x1002a5388: lsr      x17, x14, #0x2a
    0x1002a538c: mov      w14, #0x55c
    0x1002a5390: msub     w17, w17, w14, w15
    0x1002a5394: add      x15, sp, #0x1e0
    0x1002a5398: ldr      w17, [x15, w17, uxtw #2]
    0x1002a539c: ldr      x10, [sp, #0x1c0]
    0x1002a53a0: ldr      x0, [x10]
    0x1002a53a4: mov      w1, #0x3ea0
    0x1002a53a8: movk     w1, #0x7b83, lsl #16
    0x1002a53ac: eor      w1, w16, w1
    0x1002a53b0: mov      x2, #0xbf76
    0x1002a53b4: movk     x2, #0xdfbd, lsl #16
    0x1002a53b8: movk     x2, #0xeb0f, lsl #32
    0x1002a53bc: movk     x2, #0x357f, lsl #48
    0x1002a53c0: eor      x2, x1, x2
    0x1002a53c4: mov      x3, #0x7eec
    0x1002a53c8: movk     x3, #0xbf7b, lsl #16
    0x1002a53cc: movk     x3, #1, lsl #32
    0x1002a53d0: and      x1, x3, x1, lsl #1
    0x1002a53d4: add      x1, x2, x1
    0x1002a53d8: add      x0, x0, x1, lsl #2
    0x1002a53dc: mov      x1, #0x54d6
    0x1002a53e0: movk     x1, #0x62fe, lsl #16
    0x1002a53e4: movk     x1, #0x67bf, lsl #32
    0x1002a53e8: movk     x1, #0xcccb, lsl #48
    0x1002a53ec: add      x0, x0, x1
    0x1002a53f0: str      w17, [x0]
    0x1002a53f4: eor      w17, w4, w16, lsl #1
    0x1002a53f8: mov      w0, #0x8420
    0x1002a53fc: movk     w0, #0xa558, lsl #16
    0x1002a5400: and      w0, w0, w17, lsl #1
    0x1002a5404: mov      w10, #0x4210
    0x1002a5408: movk     w10, #0xd2ac, lsl #16
    0x1002a540c: add      w17, w17, w10
    0x1002a5410: sub      w17, w17, w0
    0x1002a5414: mov      w0, #-0x1066
    0x1002a5418: and      w17, w17, w0
    0x1002a541c: mov      w0, #0xc96d
    0x1002a5420: movk     w0, #0x847c, lsl #16
    0x1002a5424: eor      w16, w16, w0
    0x1002a5428: eor      w17, w17, w10
    0x1002a542c: add      w16, w17, w16
    0x1002a5430: mov      w17, #0xfdf7
    0x1002a5434: movk     w17, #0x65ff, lsl #16
    0x1002a5438: eor      w17, w16, w17
    0x1002a543c: mov      w0, #0xfbee
    0x1002a5440: movk     w0, #0xcbff, lsl #16
    0x1002a5444: and      w16, w0, w16, lsl #1
    0x1002a5448: add      w16, w16, w17
    0x1002a544c: mov      w17, #0xcbbe
## target 0x1002a5480
    0x1002a5480: mov      w12, #0x30d1
    0x1002a5484: movk     w12, #0xdf0a, lsl #16
    0x1002a5488: mov      w16, #0x5918
    0x1002a548c: movk     w16, #0x6114, lsl #16
    0x1002a5490: mov      w10, #0x747e
    0x1002a5494: movk     w10, #0x9780, lsl #16
    0x1002a5498: ldr      w11, [sp, #0x11c]
    0x1002a549c: add      w10, w11, w10
    0x1002a54a0: and      w11, w10, #0xffffff00
    0x1002a54a4: mov      w17, #0xd200
    0x1002a54a8: movk     w17, #0xd597, lsl #16
    0x1002a54ac: and      w10, w17, w10, lsl #1
    0x1002a54b0: sub      w10, w11, w10
    0x1002a54b4: mov      w11, #0xe93f
    0x1002a54b8: movk     w11, #0x6acb, lsl #16
    0x1002a54bc: add      w10, w10, w11
    0x1002a54c0: eor      w1, w10, w11
    0x1002a54c4: mov      w10, #0xd682
    0x1002a54c8: movk     w10, #0x1108, lsl #16
    0x1002a54cc: add      w10, w8, w10
    0x1002a54d0: mov      w11, #0x29be
    0x1002a54d4: movk     w11, #0xeef7, lsl #16
    0x1002a54d8: and      w11, w10, w11
    0x1002a54dc: mov      w10, #0x90a
    0x1002a54e0: eor      w5, w11, w10
    0x1002a54e4: mov      w22, #0x97f
    0x1002a54e8: mov      w23, #9
    0x1002a54ec: mov      w24, #0x17
    0x1002a54f0: mov      w25, #0x2e
    0x1002a54f4: mov      w26, #0xab
    0x1002a54f8: mov      w27, #0xbcff
    0x1002a54fc: movk     w27, #0xdaf3, lsl #16
    0x1002a5500: mov      w28, #0x1c9
    0x1002a5504: mov      w30, #0xd809
    0x1002a5508: movk     w30, #0x22e5, lsl #16
    0x1002a550c: mov      w10, #0xb3c5
    0x1002a5510: movk     w10, #0x91a2, lsl #16
    0x1002a5514: mov      w0, #0x708
    0x1002a5518: add      x2, sp, #1, lsl #12
    0x1002a551c: add      x2, x2, #0x760
    0x1002a5520: mov      w3, #0x66
    0x1002a5524: mov      w4, #0x98b2
    0x1002a5528: movk     w4, #0x2d7d, lsl #16
    0x1002a552c: mov      w6, #0xc3
    0x1002a5530: mov      w17, #0xa20e
    0x1002a5534: movk     w17, #0x2c65, lsl #16
    0x1002a5538: adrp     x21, #0x1003e3000
    0x1002a553c: add      x21, x21, #0xfb0  ; ptr 0x1003e3fb0
    0x1002a5540: mov      w7, #0x5df2
    0x1002a5544: movk     w7, #0xd39a, lsl #16
    0x1002a5548: add      w7, w17, w7
    0x1002a554c: mov      w19, #0x29
    0x1002a5550: eor      w7, w7, w19
    0x1002a5554: mov      w19, #0x61a2
    0x1002a5558: movk     w19, #0xbe14, lsl #16
    0x1002a555c: and      w19, w19, w7, lsl #1
    0x1002a5560: add      w7, w7, w12
    0x1002a5564: sub      w7, w7, w19
    0x1002a5568: eor      w7, w7, w12
    0x1002a556c: mul      w19, w7, w5
    0x1002a5570: mov      w20, #0xffdf
    0x1002a5574: movk     w20, #0xf777, lsl #16
    0x1002a5578: eor      w19, w19, w20
    0x1002a557c: mov      w20, #0x1148
    0x1002a5580: mul      w7, w7, w20
    0x1002a5584: mov      w20, #0xffb8
    0x1002a5588: movk     w20, #0xeeef, lsl #16
    0x1002a558c: and      w7, w7, w20
    0x1002a5590: add      w7, w7, w19
    0x1002a5594: mov      w19, #0x204d
    0x1002a5598: movk     w19, #0x8c5, lsl #16
    0x1002a559c: add      w7, w7, w19
## target 0x1002a5b0c
    0x1002a5b0c: mov      w8, #0xe516
    0x1002a5b10: movk     w8, #0x9bc5, lsl #16
    0x1002a5b14: mov      w9, #0x4a16
    0x1002a5b18: movk     w9, #0x85df, lsl #16
    0x1002a5b1c: mov      w11, #0x9451
    0x1002a5b20: movk     w11, #0x69ef, lsl #16
    0x1002a5b24: sub      w12, w13, #2
    0x1002a5b28: mov      w10, #0x9796
    0x1002a5b2c: movk     w10, #0x5cfe, lsl #16
    0x1002a5b30: ldr      w13, [sp, #0x120]
    0x1002a5b34: sub      w10, w10, w13
    0x1002a5b38: and      w13, w10, #0xffffff00
    0x1002a5b3c: mov      w14, #0xac00
    0x1002a5b40: movk     w14, #0x6f0a, lsl #16
    0x1002a5b44: and      w10, w14, w10, lsl #1
    0x1002a5b48: mov      w14, #0x52c7
    0x1002a5b4c: movk     w14, #0xb785, lsl #16
    0x1002a5b50: add      w13, w13, w14
    0x1002a5b54: sub      w10, w13, w10
    0x1002a5b58: add      w10, w10, #0x3a7
    0x1002a5b5c: eor      w13, w12, w14
    0x1002a5b60: eor      w13, w10, w13
    0x1002a5b64: mov      w10, #0x5cb
    0x1002a5b68: eor      w10, w12, w10
    0x1002a5b6c: mov      w14, #0x61
    0x1002a5b70: mov      w15, #0x1c9
    0x1002a5b74: mov      w16, #0x76a7
    0x1002a5b78: movk     w16, #0xe352, lsl #16
    0x1002a5b7c: add      x0, sp, #1, lsl #12
    0x1002a5b80: add      x0, x0, #0x760
    0x1002a5b84: mov      w1, #0x66
    0x1002a5b88: mov      w2, #0x2c
    0x1002a5b8c: mov      w3, #0xcd4f
    0x1002a5b90: movk     w3, #0xdc38, lsl #16
    0x1002a5b94: mov      w4, #0x2a8b
    0x1002a5b98: movk     w4, #0xbf11, lsl #16
    0x1002a5b9c: mov      w5, #0x55c
    0x1002a5ba0: add      x6, sp, #0x1e0
    0x1002a5ba4: mov      w17, #0x9451
    0x1002a5ba8: movk     w17, #0x69ef, lsl #16
    0x1002a5bac: ldr      x22, [sp, #0x1c0]
    0x1002a5bb0: mov      w23, #0xbc1c
    0x1002a5bb4: movk     w23, #0x2863, lsl #16
    0x1002a5bb8: mov      w24, #0x7838
    0x1002a5bbc: movk     w24, #0x50c7, lsl #16
    0x1002a5bc0: add      w19, w17, #1
    0x1002a5bc4: madd     w7, w17, w15, w16
    0x1002a5bc8: add      w20, w10, #0x5a6
    0x1002a5bcc: udiv     w21, w7, w20
    0x1002a5bd0: msub     w7, w21, w20, w7
    0x1002a5bd4: ldrb     w7, [x0, w7, uxtw]
    0x1002a5bd8: eor      w7, w7, w1
    0x1002a5bdc: and      w20, w2, w7, lsl #1
    0x1002a5be0: add      w7, w7, w9
    0x1002a5be4: sub      w7, w7, w20
    0x1002a5be8: madd     w17, w17, w14, w3
    0x1002a5bec: umull    x20, w17, w4
    0x1002a5bf0: lsr      x20, x20, #0x2a
    0x1002a5bf4: msub     w17, w20, w5, w17
    0x1002a5bf8: eor      w7, w7, w9
    0x1002a5bfc: orr      w7, w7, w13
    0x1002a5c00: and      w20, w24, w7, lsl #1
    0x1002a5c04: add      w7, w7, w23
    0x1002a5c08: sub      w7, w7, w20
    0x1002a5c0c: str      w7, [x6, w17, uxtw #2]
    0x1002a5c10: add      w17, w11, #0x100
    0x1002a5c14: cmp      w19, w17
    0x1002a5c18: cset     w17, ne
    0x1002a5c1c: orr      w17, w12, w17, lsl #1
    0x1002a5c20: adrp     x21, #0x1003e3000
    0x1002a5c24: add      x21, x21, #0xfb0  ; ptr 0x1003e3fb0
    0x1002a5c28: ldr      x20, [x21, w17, sxtw #3]
## target 0x1002a5e50
    0x1002a5e50: mov      w9, #0x61
    0x1002a5e54: madd     w10, w7, w9, w24
    0x1002a5e58: add      w12, w10, #0x1a4
    0x1002a5e5c: mov      w10, #0x2a8b
    0x1002a5e60: movk     w10, #0xbf11, lsl #16
    0x1002a5e64: umull    x11, w12, w10
    0x1002a5e68: lsr      x13, x11, #0x2a
    0x1002a5e6c: mov      w11, #0x55c
    0x1002a5e70: msub     w13, w13, w11, w12
    0x1002a5e74: add      x12, sp, #0x1e0
    0x1002a5e78: ldr      w13, [x12, w13, uxtw #2]
    0x1002a5e7c: ldr      x15, [x22]
    0x1002a5e80: add      x15, x15, x7, lsl #2
    0x1002a5e84: mov      x16, #0x280e
    0x1002a5e88: movk     x16, #0x55c9, lsl #16
    0x1002a5e8c: movk     x16, #0x13fe, lsl #32
    0x1002a5e90: movk     x16, #0xa2cb, lsl #48
    0x1002a5e94: add      x15, x15, x16
    0x1002a5e98: str      w13, [x15]
    0x1002a5e9c: add      x7, x7, #1
    0x1002a5ea0: add      x13, x8, #0x100
    0x1002a5ea4: cmp      x7, x13
    0x1002a5ea8: cset     w13, ne
    0x1002a5eac: sub      w15, w14, #0x23a
    0x1002a5eb0: mul      w13, w13, w15
    0x1002a5eb4: eor      w13, w13, w14
    0x1002a5eb8: ldr      x13, [x21, w13, sxtw #3]
    0x1002a5ebc: mov      x17, #0xdce9
    0x1002a5ec0: braa     x13, x17
    0x1002a5ec4: add      w23, w14, #0x31b
    0x1002a5ec8: mov      w13, #0x533d
    0x1002a5ecc: movk     w13, #0xed4f, lsl #16
    0x1002a5ed0: mov      w15, #0x83ee
    0x1002a5ed4: movk     w15, #0x73eb, lsl #16
    0x1002a5ed8: mov      w16, #0x231b
    0x1002a5edc: movk     w16, #0x3d2e, lsl #16
    0x1002a5ee0: mov      w17, #0x88ba
    0x1002a5ee4: movk     w17, #0x33aa, lsl #16
    0x1002a5ee8: mov      w8, #0xf9e6
    0x1002a5eec: movk     w8, #0xd7a7, lsl #16
    0x1002a5ef0: ldr      x14, [sp, #0x20]
    0x1002a5ef4: str      w8, [x14]
    0x1002a5ef8: add      w8, w17, #2
    0x1002a5efc: str      w8, [sp, #0x1b0]
    0x1002a5f00: add      w8, w16, #0xe5
    0x1002a5f04: str      w8, [sp, #0x1a8]
    0x1002a5f08: add      w25, w15, #0x12
    0x1002a5f0c: mov      w6, #0x3532
    0x1002a5f10: movk     w6, #0x9a2d, lsl #16
    0x1002a5f14: mov      w26, #0x800
    0x1002a5f18: movk     w26, #0xe7d7, lsl #16
    0x1002a5f1c: mov      w8, #0x4800
    0x1002a5f20: movk     w8, #0x7a5c, lsl #16
    0x1002a5f24: str      w8, [sp, #0x1a4]
    0x1002a5f28: mov      x28, #0x100000000
    0x1002a5f2c: mov      w7, #0x7e2d
    0x1002a5f30: movk     w7, #0x2860, lsl #16
    0x1002a5f34: mov      w19, #0xd5b
    0x1002a5f38: movk     w19, #0x9638, lsl #16
    0x1002a5f3c: mov      w16, #0x9159
    0x1002a5f40: movk     w16, #0xa23, lsl #16
    0x1002a5f44: mov      w0, #0x101
    0x1002a5f48: mov      w1, #0x1de
    0x1002a5f4c: mov      w3, #0x1fa
    0x1002a5f50: mov      w4, #0xdfb3
    0x1002a5f54: movk     w4, #0x77ee, lsl #16
    0x1002a5f58: mov      w2, #0xc2
    0x1002a5f5c: mov      w14, #0xbf66
    0x1002a5f60: movk     w14, #5, lsl #16
    0x1002a5f64: mov      w15, #0x91f9
    0x1002a5f68: movk     w15, #0x8811, lsl #16
    0x1002a5f6c: mov      x8, #0xc642
## target 0x1002a6260
    0x1002a6260: adrp     x8, #0x100400000
    0x1002a6264: ldr      w8, [x8, #0xb10]
    0x1002a6268: adrp     x9, #0x100400000
    0x1002a626c: ldr      w9, [x9, #0xae0]
    0x1002a6270: mov      x10, #0x365d
    0x1002a6274: movk     x10, #0x5bfd, lsl #16
    0x1002a6278: movk     x10, #0x8d9c, lsl #32
    0x1002a627c: movk     x10, #0xc9a, lsl #48
    0x1002a6280: eor      w8, w8, w10
    0x1002a6284: eor      w8, w8, w9
    0x1002a6288: mov      w9, #0x893d
    0x1002a628c: movk     w9, #0xda48, lsl #16
    0x1002a6290: mul      w8, w8, w9
    0x1002a6294: adrp     x9, #0x1003a3000
    0x1002a6298: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x1002a629c: add      x9, x9, w8, uxtb
    0x1002a62a0: ldrb     w9, [x9]
    0x1002a62a4: mov      w10, #0xcc
    0x1002a62a8: eor      w9, w9, w10
    0x1002a62ac: adrp     x10, #0x1003a3000
    0x1002a62b0: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x1002a62b4: ldrb     w9, [x10, w9, uxtw]
    0x1002a62b8: eor      w8, w8, w9
    0x1002a62bc: and      w8, w8, #0xff
    0x1002a62c0: add      w8, w8, #0x7a1
    0x1002a62c4: adrp     x9, #0x1003e3000
    0x1002a62c8: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x1002a62cc: ldr      x8, [x9, w8, uxtw #3]
    0x1002a62d0: ldr      x0, [sp, #0x58]
    0x1002a62d4: mov      x17, #0xb02
    0x1002a62d8: blraa    x8, x17
    0x1002a62dc: ldr      x8, [sp, #0x40]
    0x1002a62e0: str      w21, [x8, #8]
    0x1002a62e4: ldur     x8, [x29, #-0x68]
    0x1002a62e8: adrp     x9, #0x1003fb000
    0x1002a62ec: ldr      x9, [x9, #0x4a8]
    0x1002a62f0: ldr      x9, [x9]
    0x1002a62f4: cmp      x9, x8
    0x1002a62f8: b.ne     #0x1002a6320
    0x1002a62fc: add      sp, sp, #1, lsl #12
    0x1002a6300: add      sp, sp, #0xe90
    0x1002a6304: ldp      x29, x30, [sp, #0x50]
    0x1002a6308: ldp      x20, x19, [sp, #0x40]
    0x1002a630c: ldp      x22, x21, [sp, #0x30]
    0x1002a6310: ldp      x24, x23, [sp, #0x20]
    0x1002a6314: ldp      x26, x25, [sp, #0x10]
    0x1002a6318: ldp      x28, x27, [sp], #0x60
    0x1002a631c: retab    
    0x1002a6320: bl       #0x10034e80c  ; -> 0x10034e80c
    0x1002a6324: pacibsp  
    0x1002a6328: stp      x22, x21, [sp, #-0x30]!
    0x1002a632c: stp      x20, x19, [sp, #0x10]
    0x1002a6330: stp      x29, x30, [sp, #0x20]
    0x1002a6334: add      x29, sp, #0x20
    0x1002a6338: sub      sp, sp, #0x10
    0x1002a633c: mov      x19, x1
    0x1002a6340: adrp     x12, #0x100400000
    0x1002a6344: ldr      x8, [x12, #0xb30]
    0x1002a6348: adrp     x13, #0x100400000
    0x1002a634c: ldr      x9, [x13, #0xae0]
    0x1002a6350: sub      x10, x29, #0x28
    0x1002a6354: eor      x8, x10, x8
    0x1002a6358: eor      x8, x8, x9
    0x1002a635c: mov      w14, #0x893d
    0x1002a6360: movk     w14, #0xda48, lsl #16
    0x1002a6364: mov      x15, #0x365d
    0x1002a6368: movk     x15, #0x5bfd, lsl #16
    0x1002a636c: movk     x15, #0x8d9c, lsl #32
    0x1002a6370: movk     x15, #0xc9a, lsl #48
    0x1002a6374: neg      x9, x15
    0x1002a6378: madd     x9, x8, x14, x9
    0x1002a637c: eor      x8, x8, x15
## target 0x1002a6324  [PAC-HEAD]
    0x1002a6324: pacibsp  
    0x1002a6328: stp      x22, x21, [sp, #-0x30]!
    0x1002a632c: stp      x20, x19, [sp, #0x10]
    0x1002a6330: stp      x29, x30, [sp, #0x20]
    0x1002a6334: add      x29, sp, #0x20
    0x1002a6338: sub      sp, sp, #0x10
    0x1002a633c: mov      x19, x1
    0x1002a6340: adrp     x12, #0x100400000
    0x1002a6344: ldr      x8, [x12, #0xb30]
    0x1002a6348: adrp     x13, #0x100400000
    0x1002a634c: ldr      x9, [x13, #0xae0]
    0x1002a6350: sub      x10, x29, #0x28
    0x1002a6354: eor      x8, x10, x8
    0x1002a6358: eor      x8, x8, x9
    0x1002a635c: mov      w14, #0x893d
    0x1002a6360: movk     w14, #0xda48, lsl #16
    0x1002a6364: mov      x15, #0x365d
    0x1002a6368: movk     x15, #0x5bfd, lsl #16
    0x1002a636c: movk     x15, #0x8d9c, lsl #32
    0x1002a6370: movk     x15, #0xc9a, lsl #48
    0x1002a6374: neg      x9, x15
    0x1002a6378: madd     x9, x8, x14, x9
    0x1002a637c: eor      x8, x8, x15
    0x1002a6380: mul      x8, x8, x14
    0x1002a6384: str      x9, [x12, #0xb30]
    0x1002a6388: str      x8, [x13, #0xae0]
    0x1002a638c: ldr      x21, [x1]
    0x1002a6390: mov      w8, #0x2ed5
    0x1002a6394: mov      x9, #1
    0x1002a6398: madd     x8, x21, x8, x9
    0x1002a639c: adrp     x9, #0x100400000
    0x1002a63a0: str      x8, [x9, #0xad0]
    0x1002a63a4: lsr      x8, x8, #0x38
    0x1002a63a8: and      x8, x8, #0xf0
    0x1002a63ac: add      x8, x8, #0x10
    0x1002a63b0: mov      x9, x8
    0x1002a63b4: adrp     x17, #0x1003fb000
    0x1002a63b8: add      x17, x17, #0x558  ; ptr 0x1003fb558
    0x1002a63bc: ldr      x16, [x17]
    0x1002a63c0: blraa    x16, x17
    0x1002a63c4: mov      x9, sp
    0x1002a63c8: sub      x20, x9, x8
    0x1002a63cc: mov      sp, x20
    0x1002a63d0: sub      x8, x21, #0xb0
    0x1002a63d4: str      x8, [x20]
    0x1002a63d8: ldr      w8, [x12, #0xb30]
    0x1002a63dc: ldr      w9, [x13, #0xae0]
    0x1002a63e0: sub      w8, w9, w8
    0x1002a63e4: eor      w8, w8, w15
    0x1002a63e8: mul      w8, w8, w14
    0x1002a63ec: adrp     x9, #0x1003a3000
    0x1002a63f0: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x1002a63f4: add      x9, x9, w8, uxtb
    0x1002a63f8: ldrb     w9, [x9]
    0x1002a63fc: mov      w10, #0xeb
    0x1002a6400: eor      w9, w9, w10
    0x1002a6404: adrp     x10, #0x1003a3000
    0x1002a6408: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x1002a640c: ldrb     w9, [x10, w9, uxtw]
    0x1002a6410: eor      w8, w8, w9
    0x1002a6414: and      w8, w8, #0xff
    0x1002a6418: add      w8, w8, #0x76c
    0x1002a641c: adrp     x9, #0x1003e3000
    0x1002a6420: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x1002a6424: ldr      x8, [x9, w8, uxtw #3]
    0x1002a6428: mov      x1, x20
    0x1002a642c: mov      x17, #0x4c91
    0x1002a6430: blraa    x8, x17
    0x1002a6434: ldr      w8, [x20]
    0x1002a6438: sub      w8, w8, w21
    0x1002a643c: ubfiz    x8, x8, #4, #0x10
    0x1002a6440: str      x8, [x19]
## target 0x1002a6458  [PAC-HEAD]
    0x1002a6458: pacibsp  
    0x1002a645c: stp      x28, x27, [sp, #-0x60]!
    0x1002a6460: stp      x26, x25, [sp, #0x10]
    0x1002a6464: stp      x24, x23, [sp, #0x20]
    0x1002a6468: stp      x22, x21, [sp, #0x30]
    0x1002a646c: stp      x20, x19, [sp, #0x40]
    0x1002a6470: stp      x29, x30, [sp, #0x50]
    0x1002a6474: add      x29, sp, #0x50
    0x1002a6478: sub      sp, sp, #0xed0
    0x1002a647c: mov      x21, x0
    0x1002a6480: adrp     x8, #0x1003fb000
    0x1002a6484: ldr      x8, [x8, #0x4a8]
    0x1002a6488: ldr      x8, [x8]
    0x1002a648c: stur     x8, [x29, #-0x68]
    0x1002a6490: mov      x11, #0x26c2
    0x1002a6494: movk     x11, #0xde6c, lsl #16
    0x1002a6498: movk     x11, #0x8165, lsl #32
    0x1002a649c: movk     x11, #0x6969, lsl #48
    0x1002a64a0: mov      x12, #0x365d
    0x1002a64a4: movk     x12, #0x5bfd, lsl #16
    0x1002a64a8: movk     x12, #0x8d9c, lsl #32
    0x1002a64ac: movk     x12, #0xc9a, lsl #48
    0x1002a64b0: mov      w26, #0x893d
    0x1002a64b4: movk     w26, #0xda48, lsl #16
    0x1002a64b8: mov      w24, #0xd05e
    0x1002a64bc: movk     w24, #0x361a, lsl #16
    0x1002a64c0: adrp     x13, #0x100400000
    0x1002a64c4: ldr      x8, [x13, #0xaf8]
    0x1002a64c8: adrp     x14, #0x100400000
    0x1002a64cc: ldr      x9, [x14, #0xae0]
    0x1002a64d0: eor      x8, x9, x8
    0x1002a64d4: add      x9, sp, #0x618
    0x1002a64d8: sub      x8, x8, x9
    0x1002a64dc: madd     x9, x8, x26, x12
    0x1002a64e0: eor      x8, x8, x12
    0x1002a64e4: mul      x8, x8, x26
    0x1002a64e8: str      x9, [x13, #0xaf8]
    0x1002a64ec: str      x8, [x14, #0xae0]
    0x1002a64f0: ldr      x8, [x1]
    0x1002a64f4: add      x8, x8, #0xc0  ; ptr 0x1003fb0c0
    0x1002a64f8: str      x8, [x1]
    0x1002a64fc: mov      w8, #0x1f26
    0x1002a6500: movk     w8, #0x5d50, lsl #16
    0x1002a6504: orr      w8, w8, w21, lsl #1
    0x1002a6508: sub      w8, w8, w21
    0x1002a650c: mov      w9, #0xf06d
    0x1002a6510: movk     w9, #0xd157, lsl #16
    0x1002a6514: add      w8, w8, w9
    0x1002a6518: mov      w9, #0x9b6b
    0x1002a651c: movk     w9, #0xa356, lsl #16
    0x1002a6520: eor      w8, w8, w9
    0x1002a6524: mov      w9, #0x2a0f
    0x1002a6528: movk     w9, #0xde0d, lsl #16
    0x1002a652c: mul      w8, w8, w9
    0x1002a6530: ldp      w10, w9, [x0, #8]
    0x1002a6534: sub      w22, w9, w8
    0x1002a6538: ldr      x23, [x0]
    0x1002a653c: sub      w27, w10, w8
    0x1002a6540: str      x11, [sp, #0x500]
    0x1002a6544: cmp      x23, #0
    0x1002a6548: mov      w8, #0xcb85
    0x1002a654c: movk     w8, #0xbd10, lsl #16
    0x1002a6550: add      w8, w22, w8
    0x1002a6554: mov      w9, #0x37fe
    0x1002a6558: movk     w9, #0x42ef, lsl #16
    0x1002a655c: and      w19, w8, w9
    0x1002a6560: ccmp     w27, w24, #4, ne
    0x1002a6564: cset     w8, ne
    0x1002a6568: mov      w9, #0x6f9
    0x1002a656c: eor      w9, w19, w9
    0x1002a6570: mul      w8, w8, w9
    0x1002a6574: eor      w8, w8, w22
## target 0x1002a66bc
    0x1002a66bc: str      x21, [sp, #0x3e8]
    0x1002a66c0: mov      w8, #0xf76f
    0x1002a66c4: movk     w8, #0xbefd, lsl #16
    0x1002a66c8: add      w19, w28, w8
    0x1002a66cc: mov      w10, #0x1e0c
    0x1002a66d0: movk     w10, #0xc40e, lsl #16
    0x1002a66d4: add      w8, w20, #0x1c7
    0x1002a66d8: mov      w9, #0x82
    0x1002a66dc: orr      w8, w8, w9
    0x1002a66e0: sub      w9, w19, w27
    0x1002a66e4: mov      w11, #1
    0x1002a66e8: mov      x1, x0
    0x1002a66ec: strb     w11, [x1], #1
    0x1002a66f0: add      w11, w24, #0x32e
    0x1002a66f4: eor      w11, w8, w11
    0x1002a66f8: cmp      w27, w11
    0x1002a66fc: mov      x11, #0x100000000
    0x1002a6700: csel     x11, x11, xzr, lo
    0x1002a6704: orr      x11, x27, x11
    0x1002a6708: mov      x12, #0x4eb3
    0x1002a670c: movk     x12, #0xaf07, lsl #16
    0x1002a6710: movk     x12, #0x29b1, lsl #32
    0x1002a6714: movk     x12, #0x10a, lsl #48
    0x1002a6718: add      x2, x11, x12
    0x1002a671c: mov      w12, #0x4dae
    0x1002a6720: movk     w12, #0x8df3, lsl #16
    0x1002a6724: add      x11, x11, x12
    0x1002a6728: cmp      x11, x10
    0x1002a672c: cset     w12, eq
    0x1002a6730: lsl      w13, w12, #2
    0x1002a6734: orr      w12, w13, w12, lsl #4
    0x1002a6738: orr      w12, w12, w20
    0x1002a673c: ldr      x15, [x30, w12, uxtw #3]
    0x1002a6740: mov      x12, #0x8fc7
    0x1002a6744: movk     x12, #0x4a17, lsl #16
    0x1002a6748: movk     x12, #0x1e9b, lsl #32
    0x1002a674c: movk     x12, #0x1bca, lsl #48
    0x1002a6750: mov      x13, #0x38a0
    0x1002a6754: movk     x13, #0xa958, lsl #16
    0x1002a6758: movk     x13, #0xfcf3, lsl #32
    0x1002a675c: movk     x13, #0x21da, lsl #48
    0x1002a6760: mov      x14, #0x5bb2
    0x1002a6764: movk     x14, #0x141b, lsl #16
    0x1002a6768: movk     x14, #0x3377, lsl #32
    0x1002a676c: movk     x14, #0x3ad1, lsl #48
    0x1002a6770: mov      x17, #0x951e
    0x1002a6774: braa     x15, x17
    0x1002a6778: cmp      x11, x10
    0x1002a677c: cset     w15, lo
    0x1002a6780: add      w8, w20, #0x249
    0x1002a6784: mov      x16, #0x7039
    0x1002a6788: movk     x16, #0xb5e8, lsl #16
    0x1002a678c: movk     x16, #0xe164, lsl #32
    0x1002a6790: movk     x16, #0xe435, lsl #48
    0x1002a6794: add      x16, x12, x16
    0x1002a6798: ldrb     w16, [x23, x16]
    0x1002a679c: mov      x17, #0xc760
    0x1002a67a0: movk     x17, #0x56a7, lsl #16
    0x1002a67a4: movk     x17, #0x30c, lsl #32
    0x1002a67a8: movk     x17, #0xde25, lsl #48
    0x1002a67ac: add      x17, x13, x17
    0x1002a67b0: strb     w16, [x1, x17]
    0x1002a67b4: add      x13, x13, #1
    0x1002a67b8: add      x12, x12, #1
    0x1002a67bc: mov      x16, #0xc189
    0x1002a67c0: movk     x16, #0xaff2, lsl #16
    0x1002a67c4: movk     x16, #0xcc89, lsl #32
    0x1002a67c8: movk     x16, #0xc52e, lsl #48
    0x1002a67cc: eor      x16, x8, x16
    0x1002a67d0: add      x16, x16, x14
    0x1002a67d4: add      x14, x14, #1
    0x1002a67d8: cmp      x16, x10
## target 0x1002a690c
    0x1002a690c: adrp     x24, #0x100400000
    0x1002a6910: ldr      w8, [x24, #0xaf8]
    0x1002a6914: adrp     x22, #0x100400000
    0x1002a6918: ldr      w9, [x22, #0xae0]
    0x1002a691c: mov      x25, #0x365d
    0x1002a6920: movk     x25, #0x5bfd, lsl #16
    0x1002a6924: movk     x25, #0x8d9c, lsl #32
    0x1002a6928: movk     x25, #0xc9a, lsl #48
    0x1002a692c: eor      w8, w8, w25
    0x1002a6930: eor      w8, w8, w9
    0x1002a6934: mul      w8, w8, w26
    0x1002a6938: adrp     x26, #0x1003a3000
    0x1002a693c: add      x26, x26, #0xe80  ; ptr 0x1003a3e80
    0x1002a6940: add      x9, x26, w8, uxtb
    0x1002a6944: ldrb     w9, [x9]
    0x1002a6948: mov      w10, #0xe8
    0x1002a694c: eor      w9, w9, w10
    0x1002a6950: adrp     x10, #0x1003a3000
    0x1002a6954: add      x10, x10, #0xf80  ; ptr 0x1003a3f80
    0x1002a6958: ldrb     w9, [x10, w9, uxtw]
    0x1002a695c: mov      w21, #0x893d
    0x1002a6960: movk     w21, #0xda48, lsl #16
    0x1002a6964: add      w27, w20, #0x2bc
    0x1002a6968: eor      w8, w8, w9
    0x1002a696c: and      w8, w8, #0xff
    0x1002a6970: add      w8, w8, #0x721
    0x1002a6974: ldr      x8, [x30, w8, uxtw #3]
    0x1002a6978: add      x1, sp, #0x46c
    0x1002a697c: mov      w0, #0
    0x1002a6980: mov      x17, #0xd16
    0x1002a6984: blraa    x8, x17
    0x1002a6988: adrp     x30, #0x1003e3000
    0x1002a698c: add      x30, x30, #0xfb0  ; ptr 0x1003e3fb0
    0x1002a6990: mov      w8, #0xfabe
    0x1002a6994: movk     w8, #0x6b8e, lsl #16
    0x1002a6998: eor      w9, w0, w8
    0x1002a699c: mov      w10, #0x57d
    0x1002a69a0: eor      w10, w27, w10
    0x1002a69a4: lsl      w10, w0, w10
    0x1002a69a8: mov      w11, #0xf57c
    0x1002a69ac: movk     w11, #0xd71d, lsl #16
    0x1002a69b0: and      w10, w10, w11
    0x1002a69b4: add      w9, w10, w9
    0x1002a69b8: cmp      w9, w8
    0x1002a69bc: cset     w8, eq
    0x1002a69c0: mov      w9, #0x2f
    0x1002a69c4: mul      w8, w8, w9
    0x1002a69c8: eor      w8, w8, w20
    0x1002a69cc: ldr      x8, [x30, w8, sxtw #3]
    0x1002a69d0: mov      x17, #0xc7c0
    0x1002a69d4: braa     x8, x17
    0x1002a69d8: add      x8, sp, #0x621
    0x1002a69dc: sub      w9, w20, #0x2bc
    0x1002a69e0: mov      w10, #0x578
    0x1002a69e4: orr      w27, w9, w10
    0x1002a69e8: mov      x9, #0x6f63
    0x1002a69ec: movk     x9, #0x5f6d, lsl #16
    0x1002a69f0: movk     x9, #0x7061, lsl #32
    0x1002a69f4: movk     x9, #0x6c70, lsl #48
    0x1002a69f8: mov      x10, #0x5f65
    0x1002a69fc: movk     x10, #0x7264, lsl #16
    0x1002a6a00: movk     x10, #0x7669, lsl #32
    0x1002a6a04: movk     x10, #0x7265, lsl #48
    0x1002a6a08: stp      x9, x10, [x8]
    0x1002a6a0c: mov      x9, #0x465f
    0x1002a6a10: movk     x9, #0x6961, lsl #16
    0x1002a6a14: movk     x9, #0x5072, lsl #32
    0x1002a6a18: movk     x9, #0x616c, lsl #48
    0x1002a6a1c: str      x9, [x8, #0x10]
    0x1002a6a20: mov      w9, #0x4979
    0x1002a6a24: movk     w9, #0x4b4f, lsl #16
    0x1002a6a28: str      w9, [x8, #0x18]
## target 0x1002a6c10
    0x1002a6c10: mov      w8, #0x24
    0x1002a6c14: eor      w20, w27, w8
    0x1002a6c18: adrp     x8, #0x1003fb000
    0x1002a6c1c: ldr      x8, [x8, #0x4e8]
    0x1002a6c20: ldr      w9, [x24, #0xaf8]
    0x1002a6c24: ldr      w10, [x22, #0xae0]
    0x1002a6c28: eor      w9, w9, w25
    0x1002a6c2c: eor      w9, w9, w10
    0x1002a6c30: mul      w9, w9, w21
    0x1002a6c34: adrp     x10, #0x1003a3000
    0x1002a6c38: add      x10, x10, #0x880  ; ptr 0x1003a3880
    0x1002a6c3c: add      x10, x10, w9, uxtb
    0x1002a6c40: ldrb     w10, [x10]
    0x1002a6c44: mov      w11, #0xd9
    0x1002a6c48: eor      w10, w10, w11
    0x1002a6c4c: adrp     x11, #0x1003a3000
    0x1002a6c50: add      x11, x11, #0x980  ; ptr 0x1003a3980
    0x1002a6c54: ldrb     w10, [x11, w10, uxtw]
    0x1002a6c58: ldr      w1, [x8]
    0x1002a6c5c: eor      w8, w9, w10
    0x1002a6c60: and      w8, w8, #0xff
    0x1002a6c64: add      w8, w8, #0x6f2
    0x1002a6c68: ldr      x8, [x12, w8, uxtw #3]
    0x1002a6c6c: add      x3, sp, #0x56c
    0x1002a6c70: str      w0, [sp, #0x3b8]
    0x1002a6c74: mov      w2, #0
    0x1002a6c78: mov      x17, #0xe0b0
    0x1002a6c7c: blraa    x8, x17
    0x1002a6c80: adrp     x11, #0x1003e3000
    0x1002a6c84: add      x11, x11, #0xfb0  ; ptr 0x1003e3fb0
    0x1002a6c88: mov      w8, #0xfc81
    0x1002a6c8c: movk     w8, #0xff74, lsl #16
    0x1002a6c90: eor      w9, w20, w8
    0x1002a6c94: eor      w9, w9, w0
    0x1002a6c98: mov      w10, #0xffe6
    0x1002a6c9c: movk     w10, #0xfee9, lsl #16
    0x1002a6ca0: and      w10, w10, w0, lsl #1
    0x1002a6ca4: add      w9, w10, w9
    0x1002a6ca8: mov      w10, #0x372
    0x1002a6cac: orr      w8, w8, w10
    0x1002a6cb0: cmp      w9, w8
    0x1002a6cb4: cset     w8, eq
    0x1002a6cb8: mov      w9, #0x98
    0x1002a6cbc: mul      w8, w8, w9
    0x1002a6cc0: eor      w8, w8, w27
    0x1002a6cc4: ldr      x8, [x11, w8, sxtw #3]
    0x1002a6cc8: mov      x17, #0x7530
    0x1002a6ccc: braa     x8, x17
    0x1002a6cd0: mov      w8, #0x44a0
    0x1002a6cd4: movk     w8, #0x1f8d, lsl #16
    0x1002a6cd8: add      w8, w27, w8
    0x1002a6cdc: mov      w9, #0xbb7b
    0x1002a6ce0: movk     w9, #0xe072, lsl #16
    0x1002a6ce4: and      w20, w8, w9
    0x1002a6ce8: ldr      w8, [sp, #0x56c]
    0x1002a6cec: mov      w9, #0xee53
    0x1002a6cf0: movk     w9, #0xbdfb, lsl #16
    0x1002a6cf4: eor      w9, w8, w9
    0x1002a6cf8: sub      w10, w20, #0x371
    0x1002a6cfc: lsl      w8, w8, w10
    0x1002a6d00: mov      w10, #0xdca6
    0x1002a6d04: movk     w10, #0x7bf7, lsl #16
    0x1002a6d08: and      w8, w8, w10
    0x1002a6d0c: mov      w10, #0x3bee
    0x1002a6d10: movk     w10, #0x6e9f, lsl #16
    0x1002a6d14: add      w9, w9, w10
    0x1002a6d18: add      w8, w9, w8
    0x1002a6d1c: adrp     x9, #0x100400000
    0x1002a6d20: str      w8, [x9, #0xe8]
    0x1002a6d24: adrp     x26, #0x1003a3000
    0x1002a6d28: add      x26, x26, #0xe80  ; ptr 0x1003a3e80
    0x1002a6d2c: ldr      w8, [x24, #0xaf8]
## target 0x1002a6d94
    0x1002a6d94: adrp     x26, #0x1003a3000
    0x1002a6d98: add      x26, x26, #0xe80  ; ptr 0x1003a3e80
    0x1002a6d9c: sub      w8, w20, #0x25e
    0x1002a6da0: mov      w9, #0x468
    0x1002a6da4: orr      w27, w8, w9
    0x1002a6da8: ldr      w8, [x24, #0xaf8]
    0x1002a6dac: ldr      w9, [x22, #0xae0]
    0x1002a6db0: eor      w8, w8, w25
    0x1002a6db4: eor      w8, w8, w9
    0x1002a6db8: mul      w8, w8, w21
    0x1002a6dbc: add      x9, x26, w8, uxtb
    0x1002a6dc0: ldrb     w9, [x9]
    0x1002a6dc4: mov      w10, #0xe8
    0x1002a6dc8: eor      w9, w9, w10
    0x1002a6dcc: adrp     x10, #0x1003a3000
    0x1002a6dd0: add      x10, x10, #0xf80  ; ptr 0x1003a3f80
    0x1002a6dd4: ldrb     w9, [x10, w9, uxtw]
    0x1002a6dd8: ldr      w0, [sp, #0x55c]
    0x1002a6ddc: eor      w8, w8, w9
    0x1002a6de0: and      w8, w8, #0xff
    0x1002a6de4: add      w8, w8, #0x72c
    0x1002a6de8: ldr      x8, [x12, w8, uxtw #3]
    0x1002a6dec: mov      x17, #0x76e3
    0x1002a6df0: blraa    x8, x17
    0x1002a6df4: adrp     x30, #0x1003e3000
    0x1002a6df8: add      x30, x30, #0xfb0  ; ptr 0x1003e3fb0
    0x1002a6dfc: sub      w9, w27, #0x34d
    0x1002a6e00: mov      w8, #0x4c5
    0x1002a6e04: eor      w10, w27, w8
    0x1002a6e08: adrp     x8, #0x100400000
    0x1002a6e0c: ldr      w8, [x8, #0xe8]
    0x1002a6e10: mov      w11, #0x2881
    0x1002a6e14: movk     w11, #0x2c9b, lsl #16
    0x1002a6e18: add      w11, w11, #0x1c0
    0x1002a6e1c: cmp      w8, w11
    0x1002a6e20: cset     w11, eq
    0x1002a6e24: eor      w11, w11, w9
    0x1002a6e28: and      w11, w11, #1
    0x1002a6e2c: mov      w12, #0x385
    0x1002a6e30: eor      w10, w12, w10, lsl #1
    0x1002a6e34: mul      w10, w11, w10
    0x1002a6e38: eor      w10, w10, w27
    0x1002a6e3c: ldr      x10, [x30, w10, sxtw #3]
    0x1002a6e40: mov      w25, #-0xa794
    0x1002a6e44: mov      w27, #0x893d
    0x1002a6e48: movk     w27, #0xda48, lsl #16
    0x1002a6e4c: adrp     x21, #0x1003a3000
    0x1002a6e50: add      x21, x21, #0xb80  ; ptr 0x1003a3b80
    0x1002a6e54: mov      x17, #0x6c7f
    0x1002a6e58: braa     x10, x17
    0x1002a6e5c: ldr      x10, [sp, #0x3e0]
    0x1002a6e60: add      x1, x10, #2
    0x1002a6e64: add      x11, sp, #0x660
    0x1002a6e68: add      x2, x11, #0x10
    0x1002a6e6c: mov      w10, #0x95e
    0x1002a6e70: movk     w10, #0x6793, lsl #16
    0x1002a6e74: mov      w12, #0x221
    0x1002a6e78: eor      w12, w9, w12
    0x1002a6e7c: mov      w13, #0xd
    0x1002a6e80: mul      w27, w12, w13
    0x1002a6e84: str      wzr, [x2]
    0x1002a6e88: add      x11, x11, #0x14
    0x1002a6e8c: mov      w12, #0xf50e
    0x1002a6e90: movk     w12, #0x207c, lsl #16
    0x1002a6e94: cmp      w19, w12
    0x1002a6e98: mov      x12, #0x100000000
    0x1002a6e9c: csel     x12, x12, xzr, lo
    0x1002a6ea0: orr      x20, x19, x12
    0x1002a6ea4: mov      w12, #0x1450
    0x1002a6ea8: movk     w12, #0x4716, lsl #16
    0x1002a6eac: add      x12, x20, x12
    0x1002a6eb0: add      x13, x10, #0x8a
## target 0x1002a739c
    0x1002a739c: mov      w8, #0x250
    0x1002a73a0: eor      w8, w20, w8
    0x1002a73a4: add      w22, w8, w8, lsl #3
    0x1002a73a8: add      w19, w20, #0x141
    0x1002a73ac: adrp     x8, #0x100400000
    0x1002a73b0: ldr      w8, [x8, #0xaf8]
    0x1002a73b4: adrp     x9, #0x100400000
    0x1002a73b8: ldr      w9, [x9, #0xae0]
    0x1002a73bc: mov      x10, #0x365d
    0x1002a73c0: movk     x10, #0x5bfd, lsl #16
    0x1002a73c4: movk     x10, #0x8d9c, lsl #32
    0x1002a73c8: movk     x10, #0xc9a, lsl #48
    0x1002a73cc: eor      w8, w8, w10
    0x1002a73d0: eor      w8, w8, w9
    0x1002a73d4: mul      w8, w8, w27
    0x1002a73d8: adrp     x9, #0x1003a3000
    0x1002a73dc: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x1002a73e0: add      x9, x9, w8, uxtb
    0x1002a73e4: ldrb     w9, [x9]
    0x1002a73e8: mov      w10, #0x56
    0x1002a73ec: eor      w9, w9, w10
    0x1002a73f0: mov      w10, #1
    0x1002a73f4: adrp     x11, #0x1003a3000
    0x1002a73f8: add      x11, x11, #0x580  ; ptr 0x1003a3580
    0x1002a73fc: ldrb     w9, [x11, w9, uxtw]
    0x1002a7400: str      x10, [sp, #0x538]
    0x1002a7404: eor      w8, w8, w9
    0x1002a7408: and      w8, w8, #0xff
    0x1002a740c: add      w8, w8, #0x6ee
    0x1002a7410: ldr      x8, [x30, w8, uxtw #3]
    0x1002a7414: adrp     x1, #0x10039d000
    0x1002a7418: add      x1, x1, #0x124  ; STR 'systemgroup.com.apple.pisco.suinfo'
    0x1002a741c: add      x2, sp, #0x538
    0x1002a7420: mov      x0, #0
    0x1002a7424: mov      x17, #0xa135
    0x1002a7428: blraa    x8, x17
    0x1002a742c: adrp     x30, #0x1003e3000
    0x1002a7430: add      x30, x30, #0xfb0  ; ptr 0x1003e3fb0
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
    0x1002a74b0: adrp     x22, #0x100400000
    0x1002a74b4: ldr      w9, [x22, #0xaf8]
    0x1002a74b8: adrp     x25, #0x100400000
## target 0x1002a7668
    0x1002a7668: adrp     x8, #0x100400000
    0x1002a766c: ldr      w8, [x8, #0xaf8]
    0x1002a7670: adrp     x9, #0x100400000
    0x1002a7674: ldr      w9, [x9, #0xae0]
    0x1002a7678: add      w8, w9, w8
    0x1002a767c: mov      x9, #0x365d
    0x1002a7680: movk     x9, #0x5bfd, lsl #16
    0x1002a7684: movk     x9, #0x8d9c, lsl #32
    0x1002a7688: movk     x9, #0xc9a, lsl #48
    0x1002a768c: eor      w8, w8, w9
    0x1002a7690: mul      w8, w8, w27
    0x1002a7694: adrp     x9, #0x1003a3000
    0x1002a7698: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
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
    0x1002a76d8: adrp     x9, #0x1003fb000
    0x1002a76dc: ldr      x9, [x9, #0x4a8]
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
    0x1002a7714: adrp     x8, #0x100400000
    0x1002a7718: ldr      w8, [x8, #0xaf8]
    0x1002a771c: adrp     x9, #0x100400000
    0x1002a7720: ldr      w9, [x9, #0xae0]
    0x1002a7724: sub      w8, w9, w8
    0x1002a7728: mov      x9, #0x365d
    0x1002a772c: movk     x9, #0x5bfd, lsl #16
    0x1002a7730: movk     x9, #0x8d9c, lsl #32
    0x1002a7734: movk     x9, #0xc9a, lsl #48
    0x1002a7738: eor      w8, w8, w9
    0x1002a773c: mul      w8, w8, w27
    0x1002a7740: adrp     x9, #0x1003a3000
    0x1002a7744: add      x9, x9, #0x680  ; ptr 0x1003a3680
    0x1002a7748: add      x9, x9, w8, uxtb
    0x1002a774c: ldrb     w9, [x9]
    0x1002a7750: mov      w10, #0xb0
    0x1002a7754: eor      w9, w9, w10
    0x1002a7758: adrp     x10, #0x1003a3000
    0x1002a775c: add      x10, x10, #0x780  ; ptr 0x1003a3780
    0x1002a7760: ldrb     w9, [x10, w9, uxtw]
    0x1002a7764: add      w27, w20, #0x226
    0x1002a7768: eor      w8, w8, w9
    0x1002a776c: and      w8, w8, #0xff
    0x1002a7770: add      w8, w8, #0x764
    0x1002a7774: ldr      x8, [x30, w8, uxtw #3]
    0x1002a7778: mov      w0, #0
    0x1002a777c: mov      x17, #0xb65e
    0x1002a7780: blraa    x8, x17
    0x1002a7784: adrp     x1, #0x1003e3000
## target 0x1002a76d0
    0x1002a76d0: str      w25, [x21, #0x10]
    0x1002a76d4: ldur     x8, [x29, #-0x68]
    0x1002a76d8: adrp     x9, #0x1003fb000
    0x1002a76dc: ldr      x9, [x9, #0x4a8]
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
    0x1002a7714: adrp     x8, #0x100400000
    0x1002a7718: ldr      w8, [x8, #0xaf8]
    0x1002a771c: adrp     x9, #0x100400000
    0x1002a7720: ldr      w9, [x9, #0xae0]
    0x1002a7724: sub      w8, w9, w8
    0x1002a7728: mov      x9, #0x365d
    0x1002a772c: movk     x9, #0x5bfd, lsl #16
    0x1002a7730: movk     x9, #0x8d9c, lsl #32
    0x1002a7734: movk     x9, #0xc9a, lsl #48
    0x1002a7738: eor      w8, w8, w9
    0x1002a773c: mul      w8, w8, w27
    0x1002a7740: adrp     x9, #0x1003a3000
    0x1002a7744: add      x9, x9, #0x680  ; ptr 0x1003a3680
    0x1002a7748: add      x9, x9, w8, uxtb
    0x1002a774c: ldrb     w9, [x9]
    0x1002a7750: mov      w10, #0xb0
    0x1002a7754: eor      w9, w9, w10
    0x1002a7758: adrp     x10, #0x1003a3000
    0x1002a775c: add      x10, x10, #0x780  ; ptr 0x1003a3780
    0x1002a7760: ldrb     w9, [x10, w9, uxtw]
    0x1002a7764: add      w27, w20, #0x226
    0x1002a7768: eor      w8, w8, w9
    0x1002a776c: and      w8, w8, #0xff
    0x1002a7770: add      w8, w8, #0x764
    0x1002a7774: ldr      x8, [x30, w8, uxtw #3]
    0x1002a7778: mov      w0, #0
    0x1002a777c: mov      x17, #0xb65e
    0x1002a7780: blraa    x8, x17
    0x1002a7784: adrp     x1, #0x1003e3000
    0x1002a7788: add      x1, x1, #0xfb0  ; ptr 0x1003e3fb0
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
## target 0x1002a7a80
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
    0x1002a7b20: adrp     x8, #0x100400000
    0x1002a7b24: ldr      w8, [x8, #0xaf8]
    0x1002a7b28: adrp     x9, #0x100400000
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
    0x1002a7b7c: adrp     x13, #0x1003e3000
    0x1002a7b80: add      x13, x13, #0xfb0  ; ptr 0x1003e3fb0
    0x1002a7b84: mov      w8, #0xf5be
    0x1002a7b88: movk     w8, #0xdea2, lsl #16
    0x1002a7b8c: orr      w9, w8, #1
    0x1002a7b90: eor      w9, w0, w9
    0x1002a7b94: mov      w10, #0xeb7e
    0x1002a7b98: movk     w10, #0xbd45, lsl #16
    0x1002a7b9c: and      w10, w10, w0, lsl #1
## target 0x1002a83d4
    0x1002a83d4: adrp     x8, #0x100400000
    0x1002a83d8: ldr      w8, [x8, #0xaf8]
    0x1002a83dc: adrp     x9, #0x100400000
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
    0x1002a8408: adrp     x9, #0x1003a3000
    0x1002a840c: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x1002a8410: add      x9, x9, w8, uxtb
    0x1002a8414: ldrb     w9, [x9]
    0x1002a8418: mov      w10, #0x72
    0x1002a841c: eor      w9, w9, w10
    0x1002a8420: adrp     x10, #0x1003a3000
    0x1002a8424: add      x10, x10, #0x580  ; ptr 0x1003a3580
    0x1002a8428: ldrb     w9, [x10, w9, uxtw]
    0x1002a842c: eor      w8, w8, w9
    0x1002a8430: and      w8, w8, #0xff
    0x1002a8434: add      w8, w8, #0x725
    0x1002a8438: ldr      x8, [x12, w8, uxtw #3]
    0x1002a843c: add      w0, w22, w21
    0x1002a8440: add      x1, x27, x24
    0x1002a8444: mov      x17, #0xb65e
    0x1002a8448: blraa    x8, x17
    0x1002a844c: adrp     x12, #0x1003e3000
    0x1002a8450: add      x12, x12, #0xfb0  ; ptr 0x1003e3fb0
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
    0x1002a84b4: adrp     x28, #0x1003a3000
    0x1002a84b8: add      x28, x28, #0xc80  ; ptr 0x1003a3c80
    0x1002a84bc: adrp     x13, #0x1003a3000
    0x1002a84c0: add      x13, x13, #0xd80  ; ptr 0x1003a3d80
    0x1002a84c4: mov      x17, #0x318d
    0x1002a84c8: braa     x9, x17
    0x1002a84cc: adrp     x8, #0x100400000
    0x1002a84d0: ldr      w8, [x8, #0xaf8]
    0x1002a84d4: adrp     x9, #0x100400000
    0x1002a84d8: ldr      w9, [x9, #0xae0]
    0x1002a84dc: sub      w8, w9, w8
    0x1002a84e0: mov      x9, #0x365d
    0x1002a84e4: movk     x9, #0x5bfd, lsl #16
    0x1002a84e8: movk     x9, #0x8d9c, lsl #32
    0x1002a84ec: movk     x9, #0xc9a, lsl #48
    0x1002a84f0: eor      w8, w8, w9
## target 0x1002a85b0
    0x1002a85b0: mov      w8, #0x24b
    0x1002a85b4: eor      w27, w20, w8
    0x1002a85b8: mov      w8, #0x3d0
    0x1002a85bc: adrp     x24, #0x100400000
    0x1002a85c0: ldr      w9, [x24, #0xaf8]
    0x1002a85c4: adrp     x25, #0x100400000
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
    0x1002a85f0: adrp     x10, #0x1003a3000
    0x1002a85f4: add      x10, x10, #0xa80  ; ptr 0x1003a3a80
    0x1002a85f8: add      x10, x10, w9, uxtb
    0x1002a85fc: ldrb     w10, [x10]
    0x1002a8600: mov      w11, #0xeb
    0x1002a8604: eor      w10, w10, w11
    0x1002a8608: adrp     x11, #0x1003a3000
    0x1002a860c: add      x11, x11, #0xb80  ; ptr 0x1003a3b80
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
    0x1002a865c: adrp     x10, #0x1003fb000
    0x1002a8660: ldr      x10, [x10, #0x1a0]
    0x1002a8664: ldr      x0, [x10]
    0x1002a8668: ldr      w10, [x24, #0xaf8]
    0x1002a866c: ldr      w11, [x25, #0xae0]
    0x1002a8670: add      w10, w11, w10
    0x1002a8674: eor      w10, w10, w22
    0x1002a8678: mul      w10, w10, w21
    0x1002a867c: adrp     x11, #0x1003a3000
    0x1002a8680: add      x11, x11, #0x480  ; ptr 0x1003a3480
    0x1002a8684: add      x11, x11, w10, uxtb
    0x1002a8688: ldrb     w11, [x11]
    0x1002a868c: mov      w22, #0x56
    0x1002a8690: eor      w11, w11, w22
    0x1002a8694: adrp     x12, #0x1003a3000
    0x1002a8698: add      x12, x12, #0x580  ; ptr 0x1003a3580
    0x1002a869c: ldrb     w11, [x12, w11, uxtw]
    0x1002a86a0: add      x9, x9, #0x53
    0x1002a86a4: eor      w10, w10, w11
    0x1002a86a8: and      w10, w10, #0xff
    0x1002a86ac: add      w10, w10, #0x6f0
    0x1002a86b0: adrp     x11, #0x1003e3000
    0x1002a86b4: add      x11, x11, #0xfb0  ; ptr 0x1003e3fb0
    0x1002a86b8: ldr      x10, [x11, w10, uxtw #3]
    0x1002a86bc: eor      x2, x8, x9
    0x1002a86c0: mov      x1, x26
    0x1002a86c4: mov      w3, #0
    0x1002a86c8: mov      x17, #0x61ba
    0x1002a86cc: blraa    x10, x17
## target 0x1002a890c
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
## target 0x1002a8c88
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
    0x1002a8cb0: adrp     x25, #0x1003a3000
    0x1002a8cb4: add      x25, x25, #0xc80  ; ptr 0x1003a3c80
    0x1002a8cb8: add      x10, x25, w9, uxtb
    0x1002a8cbc: ldrb     w10, [x10]
    0x1002a8cc0: eor      w10, w10, w23
    0x1002a8cc4: adrp     x23, #0x1003a3000
    0x1002a8cc8: add      x23, x23, #0xd80  ; ptr 0x1003a3d80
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
    0x1002a8cf4: adrp     x12, #0x1003e3000
    0x1002a8cf8: add      x12, x12, #0xfb0  ; ptr 0x1003e3fb0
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
    0x1002a8d50: add      x8, x8, #0x40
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
## target 0x1002a983c
    0x1002a983c: mov      w8, #-0xa427
    0x1002a9840: str      w8, [sp, #0x3a8]
    0x1002a9844: adrp     x21, #0x1003a3000
    0x1002a9848: add      x21, x21, #0xb80  ; ptr 0x1003a3b80
    0x1002a984c: b        #0x1002d5408
    0x1002a9850: mov      w23, #-0xafc8
    0x1002a9854: adrp     x20, #0x1003a3000
    0x1002a9858: add      x20, x20, #0xb80  ; ptr 0x1003a3b80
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
    0x1002a9888: adrp     x11, #0x1003a3000
    0x1002a988c: add      x11, x11, #0xa80  ; ptr 0x1003a3a80
    0x1002a9890: add      x11, x11, w10, uxtb
    0x1002a9894: ldrb     w11, [x11]
    0x1002a9898: mov      w13, #0x73
    0x1002a989c: eor      w11, w11, w13
    0x1002a98a0: mov      x25, x20
    0x1002a98a4: adrp     x20, #0x1003a3000
    0x1002a98a8: add      x20, x20, #0xb80  ; ptr 0x1003a3b80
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
    0x1002a98fc: adrp     x9, #0x1003a3000
    0x1002a9900: add      x9, x9, #0x480  ; ptr 0x1003a3480
    0x1002a9904: add      x9, x9, w8, uxtb
    0x1002a9908: ldrb     w9, [x9]
    0x1002a990c: mov      w10, #0x97
    0x1002a9910: eor      w9, w9, w10
    0x1002a9914: mov      x10, #0xbfe8
    0x1002a9918: movk     x10, #0xd0db, lsl #16
    0x1002a991c: movk     x10, #0x56f5, lsl #32
    0x1002a9920: movk     x10, #0xfebb, lsl #48
    0x1002a9924: adrp     x11, #0x1003a3000
    0x1002a9928: add      x11, x11, #0x580  ; ptr 0x1003a3580
    0x1002a992c: ldrb     w9, [x11, w9, uxtw]
    0x1002a9930: and      x24, x10, x0, lsl #1
    0x1002a9934: eor      w8, w8, w9
    0x1002a9938: and      w8, w8, #0xff
    0x1002a993c: add      w8, w8, #0x764
    0x1002a9940: adrp     x9, #0x1003e3000
    0x1002a9944: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x1002a9948: ldr      x8, [x9, w8, uxtw #3]
    0x1002a994c: mov      x17, #0xd16
    0x1002a9950: blraa    x8, x17
    0x1002a9954: adrp     x11, #0x1003e3000
    0x1002a9958: add      x11, x11, #0xfb0  ; ptr 0x1003e3fb0
## target 0x1002aa4b4
    0x1002aa4b4: sub      w8, w20, #0x258
    0x1002aa4b8: str      x8, [sp, #0x3d0]
    0x1002aa4bc: sub      w19, w20, #0x472
    0x1002aa4c0: ldr      w8, [x26, #0xaf8]
    0x1002aa4c4: ldr      w9, [x28, #0xae0]
    0x1002aa4c8: eor      w8, w8, w21
    0x1002aa4cc: eor      w8, w8, w9
    0x1002aa4d0: mul      w8, w8, w27
    0x1002aa4d4: adrp     x9, #0x1003a3000
    0x1002aa4d8: add      x9, x9, #0xc80  ; ptr 0x1003a3c80
    0x1002aa4dc: add      x9, x9, w8, uxtb
    0x1002aa4e0: ldrb     w9, [x9]
    0x1002aa4e4: mov      w10, #0xfd
    0x1002aa4e8: eor      w9, w9, w10
    0x1002aa4ec: mov      w10, #0x127d
    0x1002aa4f0: movk     w10, #0x2a43, lsl #16
    0x1002aa4f4: add      w10, w10, #0x26
    0x1002aa4f8: adrp     x11, #0x1003a3000
    0x1002aa4fc: add      x11, x11, #0xd80  ; ptr 0x1003a3d80
    0x1002aa500: ldrb     w9, [x11, w9, uxtw]
    0x1002aa504: str      w10, [sp, #0x51c]
    0x1002aa508: eor      w8, w8, w9
    0x1002aa50c: and      w8, w8, #0xff
    0x1002aa510: add      w8, w8, #0x6bc
    0x1002aa514: ldr      x8, [x12, w8, uxtw #3]
    0x1002aa518: mov      w0, #8
    0x1002aa51c: mov      x1, #0x4924
    0x1002aa520: movk     x1, #0x7777, lsl #16
    0x1002aa524: movk     x1, #0x40, lsl #32
    0x1002aa528: movk     x1, #0x100, lsl #48
    0x1002aa52c: mov      x17, #0xf5d9
    0x1002aa530: blraa    x8, x17
    0x1002aa534: adrp     x12, #0x1003e3000
    0x1002aa538: add      x12, x12, #0xfb0  ; ptr 0x1003e3fb0
    0x1002aa53c: str      x0, [sp, #0x470]
    0x1002aa540: cmp      x0, #0
    0x1002aa544: cset     w8, eq
    0x1002aa548: eor      w9, w19, w8
    0x1002aa54c: eon      w8, w19, w8
    0x1002aa550: mov      w10, #1
    0x1002aa554: bic      w9, w10, w9
    0x1002aa558: lsl      w9, w9, #1
    0x1002aa55c: bfi      w9, w8, #6, #1
    0x1002aa560: eor      w8, w9, w20
    0x1002aa564: ldr      x8, [x12, w8, sxtw #3]
    0x1002aa568: mov      w23, #-0xafc9
    0x1002aa56c: mov      x17, #0x4c6
    0x1002aa570: braa     x8, x17
    0x1002aa574: mov      w8, #0x404
    0x1002aa578: orr      w20, w19, w8
    0x1002aa57c: sub      w8, w20, #0x384
    0x1002aa580: mov      w9, #0x205
    0x1002aa584: eor      w22, w8, w9
    0x1002aa588: mov      w9, #0x107
    0x1002aa58c: orr      w19, w8, w9
    0x1002aa590: ldr      x8, [sp, #0x4c0]
    0x1002aa594: lsr      x8, x8, #0x38
    0x1002aa598: sub      x9, x22, #0x14
    0x1002aa59c: lsl      x9, x8, x9
    0x1002aa5a0: sub      w10, w19, #0x2bd
    0x1002aa5a4: and      w9, w9, w10
    0x1002aa5a8: sub      w8, w8, w9
    0x1002aa5ac: sub      w8, w8, #0x53
    0x1002aa5b0: mov      w9, #0xad
    0x1002aa5b4: eor      w8, w8, w9
    0x1002aa5b8: strb     w8, [x0]
    0x1002aa5bc: ldr      x8, [sp, #0x4c0]
    0x1002aa5c0: lsr      x9, x8, #0x30
    0x1002aa5c4: lsr      x8, x8, #0x2f
    0x1002aa5c8: mov      w10, #0x52
    0x1002aa5cc: and      w8, w8, w10
    0x1002aa5d0: sub      w8, w9, w8
## target 0x1002ac2c4
    0x1002ac2c4: sub      w8, w2, #0x75c
    0x1002ac2c8: mov      w10, #0x370
    0x1002ac2cc: orr      w8, w8, w10
    0x1002ac2d0: ldr      w10, [x0, #0x40]
    0x1002ac2d4: mov      w17, #0x9381
    0x1002ac2d8: movk     w17, #0xbb5d, lsl #16
    0x1002ac2dc: eor      w10, w10, w17
    0x1002ac2e0: lsl      w12, w10, #1
    0x1002ac2e4: add      w12, w12, #2
    0x1002ac2e8: mov      w1, #0x2470
    0x1002ac2ec: movk     w1, #0x76bb, lsl #16
    0x1002ac2f0: eor      w8, w8, w1
    0x1002ac2f4: and      w8, w12, w8
    0x1002ac2f8: add      w10, w17, w10
    0x1002ac2fc: sub      w8, w10, w8
    0x1002ac300: add      w8, w8, #1
    0x1002ac304: str      w8, [x0, #0x40]
    0x1002ac308: ldr      x8, [sp, #0x550]
    0x1002ac30c: mov      x17, #0xe172
    0x1002ac310: braa     x8, x17
    0x1002ac314: ldr      w10, [sp, #0x3dc]
    0x1002ac318: sub      w8, w10, #0x352
    0x1002ac31c: ldr      x12, [sp, #0x328]
    0x1002ac320: b        #0x1002ae888
    0x1002ac324: add      w8, w12, #0x25b
    0x1002ac328: mov      w10, #0x918e
    0x1002ac32c: movk     w10, #0x4910, lsl #16
    0x1002ac330: add      w10, w0, w10
    0x1002ac334: str      w10, [sp, #0x524]
    0x1002ac338: str      x30, [sp, #0x560]
    0x1002ac33c: mov      w10, #0xf2e5
    0x1002ac340: movk     w10, #0x20e0, lsl #16
    0x1002ac344: sub      w10, w10, #5
    0x1002ac348: mov      x28, x30
    0x1002ac34c: mov      x2, x30
    0x1002ac350: b        #0x1002ae994
    0x1002ac354: ldr      w10, [sp, #0x3dc]
    0x1002ac358: sub      w8, w10, #0x34e
    0x1002ac35c: ldr      x12, [sp, #0x390]
    0x1002ac360: b        #0x1002ae888
    0x1002ac364: adrp     x8, #0x1003a2000
    0x1002ac368: add      x8, x8, #0x4d0  ; ptr 0x1003a24d0
    0x1002ac36c: add      x7, x8, #0x10
    0x1002ac370: ldr      w10, [sp, #0x3dc]
    0x1002ac374: sub      w8, w10, #0x351
    0x1002ac378: b        #0x1002abfcc
    0x1002ac37c: add      x12, x0, x1
    0x1002ac380: add      x0, x0, #1
    0x1002ac384: strb     w11, [x30, x12]
    0x1002ac388: add      x12, x0, x1
    0x1002ac38c: cmp      x12, #0x3f
    0x1002ac390: cset     w12, hi
    0x1002ac394: mul      w12, w12, w2
    0x1002ac398: eor      w12, w12, w10
    0x1002ac39c: ldr      x12, [x26, w12, sxtw #3]
    0x1002ac3a0: mov      x17, #0x98e5
    0x1002ac3a4: braa     x12, x17
    0x1002ac3a8: mov      w10, #0x9f
    0x1002ac3ac: eor      w8, w8, w10
    0x1002ac3b0: mov      x10, #0xd94e
    0x1002ac3b4: movk     x10, #0x2193, lsl #16
    0x1002ac3b8: movk     x10, #0x7e9a, lsl #32
    0x1002ac3bc: movk     x10, #0x9696, lsl #48
    0x1002ac3c0: add      x10, x3, x10
    0x1002ac3c4: add      x12, sp, #0x660
    0x1002ac3c8: add      x19, x12, x10
    0x1002ac3cc: str      x3, [sp, #0x3d0]
    0x1002ac3d0: add      x10, x8, x3
    0x1002ac3d4: sub      x10, x10, #0x23c
    0x1002ac3d8: str      x10, [sp, #0x3c8]
    0x1002ac3dc: ldr      x10, [sp, #0x478]
    0x1002ac3e0: str      x10, [sp, #0x3a8]
## target 0x1002ac308
    0x1002ac308: ldr      x8, [sp, #0x550]
    0x1002ac30c: mov      x17, #0xe172
    0x1002ac310: braa     x8, x17
    0x1002ac314: ldr      w10, [sp, #0x3dc]
    0x1002ac318: sub      w8, w10, #0x352
    0x1002ac31c: ldr      x12, [sp, #0x328]
    0x1002ac320: b        #0x1002ae888
    0x1002ac324: add      w8, w12, #0x25b
    0x1002ac328: mov      w10, #0x918e
    0x1002ac32c: movk     w10, #0x4910, lsl #16
    0x1002ac330: add      w10, w0, w10
    0x1002ac334: str      w10, [sp, #0x524]
    0x1002ac338: str      x30, [sp, #0x560]
    0x1002ac33c: mov      w10, #0xf2e5
    0x1002ac340: movk     w10, #0x20e0, lsl #16
    0x1002ac344: sub      w10, w10, #5
    0x1002ac348: mov      x28, x30
    0x1002ac34c: mov      x2, x30
    0x1002ac350: b        #0x1002ae994
    0x1002ac354: ldr      w10, [sp, #0x3dc]
    0x1002ac358: sub      w8, w10, #0x34e
    0x1002ac35c: ldr      x12, [sp, #0x390]
    0x1002ac360: b        #0x1002ae888
    0x1002ac364: adrp     x8, #0x1003a2000
    0x1002ac368: add      x8, x8, #0x4d0  ; ptr 0x1003a24d0
    0x1002ac36c: add      x7, x8, #0x10
    0x1002ac370: ldr      w10, [sp, #0x3dc]
    0x1002ac374: sub      w8, w10, #0x351
    0x1002ac378: b        #0x1002abfcc
    0x1002ac37c: add      x12, x0, x1
    0x1002ac380: add      x0, x0, #1
    0x1002ac384: strb     w11, [x30, x12]
    0x1002ac388: add      x12, x0, x1
    0x1002ac38c: cmp      x12, #0x3f
    0x1002ac390: cset     w12, hi
    0x1002ac394: mul      w12, w12, w2
    0x1002ac398: eor      w12, w12, w10
    0x1002ac39c: ldr      x12, [x26, w12, sxtw #3]
    0x1002ac3a0: mov      x17, #0x98e5
    0x1002ac3a4: braa     x12, x17
    0x1002ac3a8: mov      w10, #0x9f
    0x1002ac3ac: eor      w8, w8, w10
    0x1002ac3b0: mov      x10, #0xd94e
    0x1002ac3b4: movk     x10, #0x2193, lsl #16
    0x1002ac3b8: movk     x10, #0x7e9a, lsl #32
    0x1002ac3bc: movk     x10, #0x9696, lsl #48
    0x1002ac3c0: add      x10, x3, x10
    0x1002ac3c4: add      x12, sp, #0x660
    0x1002ac3c8: add      x19, x12, x10
    0x1002ac3cc: str      x3, [sp, #0x3d0]
    0x1002ac3d0: add      x10, x8, x3
    0x1002ac3d4: sub      x10, x10, #0x23c
    0x1002ac3d8: str      x10, [sp, #0x3c8]
    0x1002ac3dc: ldr      x10, [sp, #0x478]
    0x1002ac3e0: str      x10, [sp, #0x3a8]
    0x1002ac3e4: ldr      x3, [sp, #0x528]
    0x1002ac3e8: ldr      x10, [sp, #0x4e0]
    0x1002ac3ec: str      x10, [sp, #0x3a0]
    0x1002ac3f0: str      x3, [sp, #0x3c0]
    0x1002ac3f4: sub      w8, w8, #0x2c
    0x1002ac3f8: orr      w10, w8, #0xc
    0x1002ac3fc: str      w30, [sp, #0x3b8]
    0x1002ac400: b        #0x1002ac440
    0x1002ac404: sub      w8, w12, #0xa
    0x1002ac408: sub      w10, w12, #0x268
    0x1002ac40c: mov      w17, #0x248
    0x1002ac410: orr      w10, w10, w17
    0x1002ac414: sub      w17, w21, #0x129
    0x1002ac418: eor      w17, w10, w17
    0x1002ac41c: cmp      w30, w17
    0x1002ac420: cset     w17, eq
    0x1002ac424: mov      w1, #0x9a
## target 0x1002ac8a4
    0x1002ac8a4: mov      x3, x25
    0x1002ac8a8: mov      x10, x8
    0x1002ac8ac: mov      x8, x21
    0x1002ac8b0: eor      w12, w25, w9
    0x1002ac8b4: eor      w17, w10, w9
    0x1002ac8b8: and      w17, w12, w17
    0x1002ac8bc: mov      w1, #0x5400
    0x1002ac8c0: movk     w1, #0x8273, lsl #16
    0x1002ac8c4: and      w1, w1, w17, lsl #1
    0x1002ac8c8: mov      w6, #0xaa00
    0x1002ac8cc: movk     w6, #0xc139, lsl #16
    0x1002ac8d0: add      w17, w17, w6
    0x1002ac8d4: sub      w17, w17, w1
    0x1002ac8d8: eor      w1, w21, w9
    0x1002ac8dc: mov      w5, #0x515e
    0x1002ac8e0: movk     w5, #0x3c95, lsl #16
    0x1002ac8e4: eor      w5, w10, w5
    0x1002ac8e8: and      w1, w5, w1
    0x1002ac8ec: mov      w5, #0xf7a4
    0x1002ac8f0: movk     w5, #0x1b44, lsl #16
    0x1002ac8f4: and      w5, w5, w1, lsl #1
    0x1002ac8f8: mov      w21, #0x7bd2
    0x1002ac8fc: movk     w21, #0x8da2, lsl #16
    0x1002ac900: add      w1, w1, w21
    0x1002ac904: sub      w1, w1, w5
    0x1002ac908: eor      w17, w17, w6
    0x1002ac90c: eor      w1, w1, w21
    0x1002ac910: orr      w17, w17, w1
    0x1002ac914: mov      w1, #0x7208
    0x1002ac918: movk     w1, #0xe370, lsl #16
    0x1002ac91c: and      w1, w1, w17, lsl #1
    0x1002ac920: mov      w5, #0x3904
    0x1002ac924: movk     w5, #0x71b8, lsl #16
    0x1002ac928: add      w17, w17, w5
    0x1002ac92c: sub      w17, w17, w1
    0x1002ac930: eor      w1, w7, w9
    0x1002ac934: eor      w17, w17, w5
    0x1002ac938: add      w17, w17, w1
    0x1002ac93c: mov      w1, #0x6efe
    0x1002ac940: movk     w1, #0xcdbb, lsl #16
    0x1002ac944: eor      w1, w17, w1
    0x1002ac948: mov      w5, #0xddfc
    0x1002ac94c: movk     w5, #0x9b76, lsl #16
    0x1002ac950: and      w17, w5, w17, lsl #1
    0x1002ac954: add      w5, w2, w16
    0x1002ac958: ldrb     w6, [x14, w5, uxtw]
    0x1002ac95c: lsl      w6, w6, #2
    0x1002ac960: sub      w6, w6, #0x1e4
    0x1002ac964: and      x6, x6, #0x3fc
    0x1002ac968: ldr      w6, [x19, x6]
    0x1002ac96c: eor      w6, w6, w4
    0x1002ac970: add      w17, w1, w17
    0x1002ac974: mov      w1, #0x9102
    0x1002ac978: movk     w1, #0x3244, lsl #16
    0x1002ac97c: add      w17, w17, w1
    0x1002ac980: add      w17, w6, w17
    0x1002ac984: mov      w1, #0xfef7
    0x1002ac988: movk     w1, #0x19da, lsl #16
    0x1002ac98c: eor      w1, w17, w1
    0x1002ac990: mov      w6, #0xfdee
    0x1002ac994: movk     w6, #0x33b5, lsl #16
    0x1002ac998: and      w17, w6, w17, lsl #1
    0x1002ac99c: ldr      w6, [x15, w5, uxtw #2]
    0x1002ac9a0: add      w1, w1, w6
    0x1002ac9a4: add      w17, w1, w17
    0x1002ac9a8: mov      w1, #0x8fea
    0x1002ac9ac: movk     w1, #0x742d, lsl #16
    0x1002ac9b0: add      w1, w1, w17, lsl #1
    0x1002ac9b4: and      w1, w1, w24
    0x1002ac9b8: sub      w17, w17, w1
    0x1002ac9bc: mov      w1, #0x7696
    0x1002ac9c0: movk     w1, #0x7d81, lsl #16
## target 0x1002acc1c
    0x1002acc1c: mov      x1, x25
    0x1002acc20: mov      x27, x21
    0x1002acc24: mov      w8, #0xdd
    0x1002acc28: eor      w8, w6, w8
    0x1002acc2c: add      w23, w8, w8, lsl #2
    0x1002acc30: eor      w8, w25, w9
    0x1002acc34: mov      w10, #0x515e
    0x1002acc38: movk     w10, #0x3c95, lsl #16
    0x1002acc3c: eor      w10, w21, w10
    0x1002acc40: orr      w10, w8, w10
    0x1002acc44: mov      w17, #0xfed1
    0x1002acc48: movk     w17, #0xc808, lsl #16
    0x1002acc4c: add      w17, w23, w17
    0x1002acc50: and      w17, w17, w10, lsl #1
    0x1002acc54: sub      w10, w10, w17
    0x1002acc58: mov      w17, #0x80f1
    0x1002acc5c: movk     w17, #0xe404, lsl #16
    0x1002acc60: add      w10, w10, w17
    0x1002acc64: eor      w17, w7, w9
    0x1002acc68: mov      w3, #0x2e50
    0x1002acc6c: movk     w3, #0x276e, lsl #16
    0x1002acc70: eor      w3, w12, w3
    0x1002acc74: eor      w10, w3, w10
    0x1002acc78: add      w10, w10, w17
    0x1002acc7c: mov      w17, #0x3dff
    0x1002acc80: movk     w17, #0x5efd, lsl #16
    0x1002acc84: eor      w17, w10, w17
    0x1002acc88: mov      w3, #0x7bfe
    0x1002acc8c: movk     w3, #0xbdfa, lsl #16
    0x1002acc90: and      w10, w3, w10, lsl #1
    0x1002acc94: add      w3, w2, w16
    0x1002acc98: ldrb     w5, [x14, w3, uxtw]
    0x1002acc9c: lsl      w5, w5, #2
    0x1002acca0: sub      w5, w5, #0x1e4
    0x1002acca4: and      x5, x5, #0x3fc
    0x1002acca8: ldr      w5, [x19, x5]
    0x1002accac: eor      w5, w5, w4
    0x1002accb0: add      w10, w17, w10
    0x1002accb4: mov      w17, #0xc201
    0x1002accb8: movk     w17, #0xa102, lsl #16
    0x1002accbc: add      w10, w10, w17
    0x1002accc0: add      w10, w5, w10
    0x1002accc4: mov      w17, #0xfceb
    0x1002accc8: movk     w17, #0xf5ef, lsl #16
    0x1002acccc: eor      w17, w10, w17
    0x1002accd0: mov      w5, #0xf9d6
    0x1002accd4: movk     w5, #0xebdf, lsl #16
    0x1002accd8: and      w10, w5, w10, lsl #1
    0x1002accdc: ldr      w5, [x15, w3, uxtw #2]
    0x1002acce0: add      w17, w17, w5
    0x1002acce4: add      w10, w17, w10
    0x1002acce8: mov      w17, #0x9402
    0x1002accec: movk     w17, #0xbc03, lsl #16
    0x1002accf0: add      w17, w17, w10, lsl #1
    0x1002accf4: and      w17, w17, w24
    0x1002accf8: sub      w10, w10, w17
    0x1002accfc: mov      w17, #0x78a2
    0x1002acd00: movk     w17, #0xa16c, lsl #16
    0x1002acd04: add      w10, w10, w17
    0x1002acd08: ldrb     w17, [x20, w3, uxtw]
    0x1002acd0c: eor      w10, w10, w9
    0x1002acd10: sub      w3, w17, #0x52
    0x1002acd14: lsl      w3, w10, w3
    0x1002acd18: mov      w5, #0xdf6a
    0x1002acd1c: movk     w5, #0x7359, lsl #16
    0x1002acd20: and      w5, w5, w3, lsl #1
    0x1002acd24: mov      w7, #0xefb5
    0x1002acd28: movk     w7, #0x39ac, lsl #16
    0x1002acd2c: add      w3, w3, w7
    0x1002acd30: sub      w3, w3, w5
    0x1002acd34: sub      w17, w13, w17
    0x1002acd38: lsr      w10, w10, w17
## target 0x1002ad9a8
    0x1002ad9a8: mov      w8, #0x282
    0x1002ad9ac: eor      w8, w12, w8
    0x1002ad9b0: lsl      w10, w8, #1
    0x1002ad9b4: add      w8, w12, #0x315
    0x1002ad9b8: add      w17, w21, #2
    0x1002ad9bc: cmp      w30, w17
    0x1002ad9c0: cset     w17, eq
    0x1002ad9c4: eor      w17, w17, w8
    0x1002ad9c8: and      w1, w17, #1
    0x1002ad9cc: lsl      w1, w1, #4
    0x1002ad9d0: bfi      w1, w17, #6, #1
    0x1002ad9d4: eor      w12, w1, w12
    0x1002ad9d8: ldr      x12, [x26, w12, sxtw #3]
    0x1002ad9dc: mov      x17, #0xb63
    0x1002ad9e0: braa     x12, x17
    0x1002ad9e4: add      w12, w8, #0x14a
    0x1002ad9e8: add      w17, w8, #0x136
    0x1002ad9ec: ldr      w10, [x1]
    0x1002ad9f0: mov      w14, #0x6e72
    0x1002ad9f4: movk     w14, #0xb6ef, lsl #16
    0x1002ad9f8: add      w0, w14, w10
    0x1002ad9fc: add      w0, w0, w12
    0x1002ada00: sub      w0, w0, #0x47c
    0x1002ada04: ldr      w1, [sp, #0x388]
    0x1002ada08: cmp      w0, w1
    0x1002ada0c: cset     w0, ls
    0x1002ada10: lsl      w1, w0, #2
    0x1002ada14: orr      w0, w1, w0, lsl #4
    0x1002ada18: orr      w17, w0, w17
    0x1002ada1c: ldr      x1, [x26, w17, sxtw #3]
    0x1002ada20: mov      w0, #0x42a3
    0x1002ada24: movk     w0, #0x7e00, lsl #16
    0x1002ada28: adrp     x14, #0x1003a4000
    0x1002ada2c: add      x14, x14, #0xb0  ; ptr 0x1003a40b0
    0x1002ada30: adrp     x15, #0x10037c000
    0x1002ada34: add      x15, x15, #0x80  ; ptr 0x10037c080
    0x1002ada38: mov      w22, #-0x35
    0x1002ada3c: mov      w23, #0x92
    0x1002ada40: mov      w25, #0x483
    0x1002ada44: mov      x27, #-0x42a3
    0x1002ada48: movk     x27, #0x81ff, lsl #16
    0x1002ada4c: mov      w28, #0x37d
    0x1002ada50: mov      w21, #0x23f
    0x1002ada54: ldr      x30, [sp, #0x380]
    0x1002ada58: mov      x17, #0xa7d2
    0x1002ada5c: braa     x1, x17
    0x1002ada60: eor      w8, w12, w25
    0x1002ada64: lsl      w17, w8, #4
    0x1002ada68: sub      w8, w17, w8, lsl #1
    0x1002ada6c: mov      w17, #0x6e72
    0x1002ada70: movk     w17, #0xb6ef, lsl #16
    0x1002ada74: add      w17, w10, w17
    0x1002ada78: add      w10, w10, #1
    0x1002ada7c: add      x1, x2, x17
    0x1002ada80: ldrb     w1, [x1]
    0x1002ada84: add      x2, x0, x27
    0x1002ada88: eor      x3, x8, x28
    0x1002ada8c: and      x17, x17, x3
    0x1002ada90: add      x3, x14, x17
    0x1002ada94: ldrb     w3, [x3]
    0x1002ada98: add      x5, x17, #1
    0x1002ada9c: add      x6, x15, x5
    0x1002adaa0: ldrb     w6, [x6]
    0x1002adaa4: adrp     x20, #0x10037c000
    0x1002adaa8: add      x20, x20, #0x3e0  ; ptr 0x10037c3e0
    0x1002adaac: add      x5, x20, x5
    0x1002adab0: ldrb     w5, [x5]
    0x1002adab4: mul      w17, w17, w22
    0x1002adab8: eor      w1, w1, w3
    0x1002adabc: eor      w1, w1, w6
    0x1002adac0: eor      w17, w5, w17
    0x1002adac4: eor      w17, w1, w17
## target 0x1002adb2c
    0x1002adb2c: ldr      w5, [sp, #0x348]
    0x1002adb30: mov      w2, #0xcb06
    0x1002adb34: movk     w2, #0x8a15, lsl #16
    0x1002adb38: cmp      w5, w2
    0x1002adb3c: cset     w17, lo
    0x1002adb40: mov      w10, #0x83e9
    0x1002adb44: movk     w10, #0x1dc5, lsl #16
    0x1002adb48: add      w10, w8, w10
    0x1002adb4c: mov      w12, #0x7de6
    0x1002adb50: movk     w12, #0xe23a, lsl #16
    0x1002adb54: and      w12, w10, w12
    0x1002adb58: add      w0, w8, #0x1d7
    0x1002adb5c: ldr      w10, [x1]
    0x1002adb60: mov      w1, #0xf2d7
    0x1002adb64: movk     w1, #0x773d, lsl #16
    0x1002adb68: add      w1, w10, w1
    0x1002adb6c: add      w2, w2, #0x33e
    0x1002adb70: eor      w2, w12, w2
    0x1002adb74: cmp      w1, w2
    0x1002adb78: cset     w2, lo
    0x1002adb7c: eor      w17, w17, w2
    0x1002adb80: cmp      w1, w5
    0x1002adb84: cset     w1, hi
    0x1002adb88: cmp      w17, #0
    0x1002adb8c: csel     w17, w2, w1, ne
    0x1002adb90: eor      w17, w17, #1
    0x1002adb94: mov      w1, #0x1b
    0x1002adb98: mul      w17, w17, w1
    0x1002adb9c: eor      w17, w17, w0
    0x1002adba0: ldr      x1, [x26, w17, sxtw #3]
    0x1002adba4: mov      w0, #0x5603
    0x1002adba8: movk     w0, #0x12b6, lsl #16
    0x1002adbac: mov      w30, #0x5603
    0x1002adbb0: movk     w30, #0x12b6, lsl #16
    0x1002adbb4: mov      w5, #0x2791
    0x1002adbb8: movk     w5, #0xed28, lsl #16
    0x1002adbbc: mov      w6, #0xd191
    0x1002adbc0: movk     w6, #0x124c, lsl #16
    0x1002adbc4: mov      w7, #0x74
    0x1002adbc8: mov      w23, #0xec9b
    0x1002adbcc: movk     w23, #0x5fdf, lsl #16
    0x1002adbd0: mov      w25, #0xdfb2
    0x1002adbd4: movk     w25, #0xb26c, lsl #16
    0x1002adbd8: mov      x27, #-0x5603
    0x1002adbdc: movk     x27, #0xed49, lsl #16
    0x1002adbe0: ldr      x28, [sp, #0x3a8]
    0x1002adbe4: mov      x17, #0x9e
    0x1002adbe8: braa     x1, x17
    0x1002adbec: add      w8, w12, w23
    0x1002adbf0: and      w8, w8, w25
    0x1002adbf4: eor      w17, w8, w6
    0x1002adbf8: add      w1, w10, w5
    0x1002adbfc: add      w10, w17, w10
    0x1002adc00: ldrb     w17, [x28, w1, uxtw]
    0x1002adc04: add      x1, x0, x27
    0x1002adc08: and      w2, w7, w17, lsl #1
    0x1002adc0c: sub      w17, w17, w2
    0x1002adc10: add      w17, w17, #0x3a
    0x1002adc14: strb     w17, [x3, x1]
    0x1002adc18: add      x0, x0, #1
    0x1002adc1c: add      x17, x30, #0x40
    0x1002adc20: cmp      x0, x17
    0x1002adc24: cset     w17, ne
    0x1002adc28: add      w17, w12, w17, lsl #4
    0x1002adc2c: ldr      x1, [x26, w17, sxtw #3]
    0x1002adc30: mov      x17, #0x9e
    0x1002adc34: braa     x1, x17
    0x1002adc38: add      w12, w6, #0x151
    0x1002adc3c: eor      w8, w8, w12
    0x1002adc40: str      w10, [sp, #0x518]
    0x1002adc44: sub      w30, w21, #4
    0x1002adc48: mov      x28, x3
## target 0x1002adcf8
    0x1002adcf8: mov      w8, #0x536
    0x1002adcfc: eor      w12, w12, w8
    0x1002add00: sub      w8, w12, #0xb
    0x1002add04: mov      w17, #0x52
    0x1002add08: eor      w17, w8, w17
    0x1002add0c: add      w17, w17, #0x14
    0x1002add10: and      w10, w10, #0xff
    0x1002add14: cmp      w10, w17, uxtb
    0x1002add18: cset     w10, eq
    0x1002add1c: mov      w17, #0x77b
    0x1002add20: mul      w10, w10, w17
    0x1002add24: eor      w10, w10, w12
    0x1002add28: ldr      x10, [x26, w10, sxtw #3]
    0x1002add2c: mov      w6, #-0x35
    0x1002add30: mov      w0, #0x211
    0x1002add34: mov      x1, #0x100000000
    0x1002add38: mov      w27, #0xecf3
    0x1002add3c: movk     w27, #0x9c0a, lsl #16
    0x1002add40: mov      x28, #0xd328
    0x1002add44: movk     x28, #0xb5ec, lsl #16
    0x1002add48: movk     x28, #0x5df6, lsl #32
    0x1002add4c: movk     x28, #0x4c2c, lsl #48
    0x1002add50: mov      w23, #9
    0x1002add54: adrp     x14, #0x1003a4000
    0x1002add58: add      x14, x14, #0xb0  ; ptr 0x1003a40b0
    0x1002add5c: adrp     x15, #0x10037c000
    0x1002add60: add      x15, x15, #0x80  ; ptr 0x10037c080
    0x1002add64: adrp     x25, #0x10037c000
    0x1002add68: add      x25, x25, #0x3e0  ; ptr 0x10037c3e0
    0x1002add6c: mov      x17, #0xd8c1
    0x1002add70: braa     x10, x17
    0x1002add74: ldr      w10, [x2, #0x5c]
    0x1002add78: mov      w12, #0xf0d8
    0x1002add7c: movk     w12, #0x1d89, lsl #16
    0x1002add80: sub      w12, w12, #0x10
    0x1002add84: cmp      w10, w12
    0x1002add88: cset     w10, eq
    0x1002add8c: sub      w12, w8, #0x215
    0x1002add90: mul      w10, w10, w12
    0x1002add94: orr      w10, w10, w8
    0x1002add98: ldr      x12, [x26, w10, sxtw #3]
    0x1002add9c: mov      w10, #0x130d
    0x1002adda0: movk     w10, #0x63f5, lsl #16
    0x1002adda4: mov      x17, #0xd8c1
    0x1002adda8: braa     x12, x17
    0x1002addac: eor      w12, w8, w0
    0x1002addb0: add      w0, w12, w12, lsl #3
    0x1002addb4: mov      w12, w10
    0x1002addb8: mov      w17, #0x130d
    0x1002addbc: movk     w17, #0x63f5, lsl #16
    0x1002addc0: cmp      w10, w17
    0x1002addc4: csel     x17, x1, xzr, lo
    0x1002addc8: orr      x12, x12, x17
    0x1002addcc: add      x17, x12, x7
    0x1002addd0: add      w12, w10, w27
    0x1002addd4: and      w12, w12, #0xfffffffc
    0x1002addd8: add      x1, x2, #0x48
    0x1002adddc: ldr      w12, [x1, w12, uxtw]
    0x1002adde0: lsl      w0, w0, #1
    0x1002adde4: add      x1, x17, x28
    0x1002adde8: and      x2, x1, #0xf
    0x1002addec: add      x3, x14, x2
    0x1002addf0: mov      w5, #0x373
    0x1002addf4: eor      x0, x0, x5
    0x1002addf8: add      x0, x2, x0
    0x1002addfc: ldrb     w3, [x3]
    0x1002ade00: add      x5, x15, x0
    0x1002ade04: ldrb     w5, [x5]
    0x1002ade08: add      x0, x25, x0
    0x1002ade0c: ldrb     w0, [x0]
    0x1002ade10: mul      w2, w2, w6
    0x1002ade14: eor      w3, w3, w12
## target 0x1002adf8c
    0x1002adf8c: add      w12, w8, #0x147
    0x1002adf90: cmn      w10, #0x7b
    0x1002adf94: cset     w10, eq
    0x1002adf98: mov      w17, #0x2d3
    0x1002adf9c: eor      w12, w12, w17
    0x1002adfa0: mul      w10, w12, w10
    0x1002adfa4: eor      w10, w10, w8
    0x1002adfa8: ldr      x10, [x26, w10, uxtw #3]
    0x1002adfac: mov      w7, #-0x35
    0x1002adfb0: mov      x19, #0x100000000
    0x1002adfb4: mov      w23, #9
    0x1002adfb8: mov      w25, #0xc2
    0x1002adfbc: adrp     x14, #0x1003a4000
    0x1002adfc0: add      x14, x14, #0xb0  ; ptr 0x1003a40b0
    0x1002adfc4: adrp     x15, #0x10037c000
    0x1002adfc8: add      x15, x15, #0x80  ; ptr 0x10037c080
    0x1002adfcc: adrp     x27, #0x10037c000
    0x1002adfd0: add      x27, x27, #0x3e0  ; ptr 0x10037c3e0
    0x1002adfd4: mov      x17, #0xd8c1
    0x1002adfd8: braa     x10, x17
    0x1002adfdc: sub      w10, w8, #0xe9
    0x1002adfe0: mov      w12, #0x230
    0x1002adfe4: orr      w10, w10, w12
    0x1002adfe8: ldr      w12, [x2, #0x5c]
    0x1002adfec: mov      w17, #0xf0d8
    0x1002adff0: movk     w17, #0x1d89, lsl #16
    0x1002adff4: sub      w17, w17, #0x10
    0x1002adff8: cmp      w12, w17
    0x1002adffc: cset     w12, ne
    0x1002ae000: sub      w10, w10, #0x28a
    0x1002ae004: mul      w10, w12, w10
    0x1002ae008: eor      w10, w10, w8
    0x1002ae00c: ldr      x12, [x26, w10, sxtw #3]
    0x1002ae010: mov      w10, #0xe140
    0x1002ae014: movk     w10, #0x4887, lsl #16
    0x1002ae018: mov      x17, #0xd8c1
    0x1002ae01c: braa     x12, x17
    0x1002ae020: mov      w12, w10
    0x1002ae024: mov      w17, #0xe140
    0x1002ae028: movk     w17, #0x4887, lsl #16
    0x1002ae02c: cmp      w10, w17
    0x1002ae030: csel     x17, x19, xzr, lo
    0x1002ae034: orr      x17, x12, x17
    0x1002ae038: add      w12, w8, #0x147
    0x1002ae03c: mov      w0, #0x1ec0
    0x1002ae040: movk     w0, #0xb778, lsl #16
    0x1002ae044: add      w0, w10, w0
    0x1002ae048: mov      w1, #0x370
    0x1002ae04c: eor      w12, w12, w1
    0x1002ae050: lsr      w12, w0, w12
    0x1002ae054: add      x0, x2, #0x48
    0x1002ae058: ldr      w12, [x0, w12, uxtw #2]
    0x1002ae05c: add      x17, x17, x6
    0x1002ae060: mov      x0, #0xb7e6
    0x1002ae064: movk     x0, #0xdb58, lsl #16
    0x1002ae068: movk     x0, #0xb38b, lsl #32
    0x1002ae06c: movk     x0, #0x26d, lsl #48
    0x1002ae070: add      x0, x17, x0
    0x1002ae074: and      x1, x0, #0xc
    0x1002ae078: add      x2, x14, x1
    0x1002ae07c: orr      x3, x1, #1
    0x1002ae080: ldrb     w2, [x2]
    0x1002ae084: add      x5, x15, x3
    0x1002ae088: ldrb     w5, [x5]
    0x1002ae08c: mul      w1, w1, w7
    0x1002ae090: add      x3, x27, x3
    0x1002ae094: ldrb     w3, [x3]
    0x1002ae098: eor      w2, w2, w5
    0x1002ae09c: eor      w2, w2, w12, lsr #24
    0x1002ae0a0: eor      w1, w3, w1
    0x1002ae0a4: eor      w1, w1, w22
    0x1002ae0a8: eor      w1, w2, w1
## target 0x1002ae918
    0x1002ae918: mov      w8, #0x6b9
    0x1002ae91c: eor      w8, w0, w8
    0x1002ae920: sub      w10, w8, #0x332
    0x1002ae924: cmp      w1, w10
    0x1002ae928: cset     w10, lo
    0x1002ae92c: mov      w17, #0x27a
    0x1002ae930: mul      w10, w10, w17
    0x1002ae934: eor      w10, w10, w0
    0x1002ae938: ldr      x10, [x26, w10, sxtw #3]
    0x1002ae93c: mov      x1, #-0x4669
    0x1002ae940: movk     x1, #0xfafb, lsl #16
    0x1002ae944: mov      w2, #0x71
    0x1002ae948: mov      x17, #0x98e5
    0x1002ae94c: braa     x10, x17
    0x1002ae950: add      w10, w8, #0x248
    0x1002ae954: add      x0, x12, #1
    0x1002ae958: add      x12, x12, x1
    0x1002ae95c: strb     w11, [x30, x12]
    0x1002ae960: add      x12, x0, x1
    0x1002ae964: cmp      x12, #0x3f
    0x1002ae968: cset     w12, hi
    0x1002ae96c: mul      w12, w12, w2
    0x1002ae970: eor      w12, w12, w10
    0x1002ae974: ldr      x12, [x26, w12, sxtw #3]
    0x1002ae978: mov      x17, #0x98e5
    0x1002ae97c: braa     x12, x17
    0x1002ae980: mov      w10, #0xf2e5
    0x1002ae984: movk     w10, #0x20e0, lsl #16
    0x1002ae988: sub      w10, w10, #1
    0x1002ae98c: mov      x2, x30
    0x1002ae990: mov      x28, x30
    0x1002ae994: mov      x30, x10
    0x1002ae998: mov      w1, #0x9729
    0x1002ae99c: movk     w1, #0x96b8, lsl #16
    0x1002ae9a0: mov      w22, #0x361
    0x1002ae9a4: adrp     x14, #0x10037f000
    0x1002ae9a8: add      x14, x14, #0x950  ; ptr 0x10037f950
    0x1002ae9ac: adrp     x15, #0x10039f000
    0x1002ae9b0: add      x15, x15, #0x904  ; ptr 0x10039f904
    0x1002ae9b4: adrp     x20, #0x100380000
    0x1002ae9b8: add      x20, x20, #0x2bb  ; STR 'Y^chY^chY^chY^chW[`fW[`fW[`fW[`fV]biV]biV]biV]biX\agX\agX\agX\ag'
    0x1002ae9bc: b        #0x1002aed68
    0x1002ae9c0: sub      w17, w10, #0x28b
    0x1002ae9c4: mov      w8, #0xf5d8
    0x1002ae9c8: movk     w8, #0x4269, lsl #16
    0x1002ae9cc: add      w8, w17, w8
    0x1002ae9d0: mov      w10, #0xfef
    0x1002ae9d4: movk     w10, #0xbd96, lsl #16
    0x1002ae9d8: and      w8, w8, w10
    0x1002ae9dc: mov      w10, #0x7e78
    0x1002ae9e0: movk     w10, #0xbff9, lsl #16
    0x1002ae9e4: add      w10, w17, w10
    0x1002ae9e8: mov      w0, #0xc9e6
    0x1002ae9ec: movk     w0, #0xd59e, lsl #16
    0x1002ae9f0: and      w10, w10, w0
    0x1002ae9f4: cmp      w1, #0x38
    0x1002ae9f8: cset     w0, lo
    0x1002ae9fc: mov      w1, #0x42a7
    0x1002aea00: movk     w1, #0x9598, lsl #16
    0x1002aea04: add      w1, w8, w1
    0x1002aea08: eor      w1, w1, w10
    0x1002aea0c: mul      w0, w1, w0
    0x1002aea10: orr      w17, w0, w17
    0x1002aea14: ldr      x0, [x26, w17, sxtw #3]
    0x1002aea18: mov      w21, #0xf2e5
    0x1002aea1c: movk     w21, #0x20e0, lsl #16
    0x1002aea20: mov      w22, #0x361
    0x1002aea24: adrp     x14, #0x10037f000
    0x1002aea28: add      x14, x14, #0x950  ; ptr 0x10037f950
    0x1002aea2c: adrp     x15, #0x10039f000
    0x1002aea30: add      x15, x15, #0x904  ; ptr 0x10039f904
    0x1002aea34: adrp     x20, #0x100380000
## target 0x1002ae950
    0x1002ae950: add      w10, w8, #0x248
    0x1002ae954: add      x0, x12, #1
    0x1002ae958: add      x12, x12, x1
    0x1002ae95c: strb     w11, [x30, x12]
    0x1002ae960: add      x12, x0, x1
    0x1002ae964: cmp      x12, #0x3f
    0x1002ae968: cset     w12, hi
    0x1002ae96c: mul      w12, w12, w2
    0x1002ae970: eor      w12, w12, w10
    0x1002ae974: ldr      x12, [x26, w12, sxtw #3]
    0x1002ae978: mov      x17, #0x98e5
    0x1002ae97c: braa     x12, x17
    0x1002ae980: mov      w10, #0xf2e5
    0x1002ae984: movk     w10, #0x20e0, lsl #16
    0x1002ae988: sub      w10, w10, #1
    0x1002ae98c: mov      x2, x30
    0x1002ae990: mov      x28, x30
    0x1002ae994: mov      x30, x10
    0x1002ae998: mov      w1, #0x9729
    0x1002ae99c: movk     w1, #0x96b8, lsl #16
    0x1002ae9a0: mov      w22, #0x361
    0x1002ae9a4: adrp     x14, #0x10037f000
    0x1002ae9a8: add      x14, x14, #0x950  ; ptr 0x10037f950
    0x1002ae9ac: adrp     x15, #0x10039f000
    0x1002ae9b0: add      x15, x15, #0x904  ; ptr 0x10039f904
    0x1002ae9b4: adrp     x20, #0x100380000
    0x1002ae9b8: add      x20, x20, #0x2bb  ; STR 'Y^chY^chY^chY^chW[`fW[`fW[`fW[`fV]biV]biV]biV]biX\agX\agX\agX\ag'
    0x1002ae9bc: b        #0x1002aed68
    0x1002ae9c0: sub      w17, w10, #0x28b
    0x1002ae9c4: mov      w8, #0xf5d8
    0x1002ae9c8: movk     w8, #0x4269, lsl #16
    0x1002ae9cc: add      w8, w17, w8
    0x1002ae9d0: mov      w10, #0xfef
    0x1002ae9d4: movk     w10, #0xbd96, lsl #16
    0x1002ae9d8: and      w8, w8, w10
    0x1002ae9dc: mov      w10, #0x7e78
    0x1002ae9e0: movk     w10, #0xbff9, lsl #16
    0x1002ae9e4: add      w10, w17, w10
    0x1002ae9e8: mov      w0, #0xc9e6
    0x1002ae9ec: movk     w0, #0xd59e, lsl #16
    0x1002ae9f0: and      w10, w10, w0
    0x1002ae9f4: cmp      w1, #0x38
    0x1002ae9f8: cset     w0, lo
    0x1002ae9fc: mov      w1, #0x42a7
    0x1002aea00: movk     w1, #0x9598, lsl #16
    0x1002aea04: add      w1, w8, w1
    0x1002aea08: eor      w1, w1, w10
    0x1002aea0c: mul      w0, w1, w0
    0x1002aea10: orr      w17, w0, w17
    0x1002aea14: ldr      x0, [x26, w17, sxtw #3]
    0x1002aea18: mov      w21, #0xf2e5
    0x1002aea1c: movk     w21, #0x20e0, lsl #16
    0x1002aea20: mov      w22, #0x361
    0x1002aea24: adrp     x14, #0x10037f000
    0x1002aea28: add      x14, x14, #0x950  ; ptr 0x10037f950
    0x1002aea2c: adrp     x15, #0x10039f000
    0x1002aea30: add      x15, x15, #0x904  ; ptr 0x10039f904
    0x1002aea34: adrp     x20, #0x100380000
    0x1002aea38: add      x20, x20, #0x2bb  ; STR 'Y^chY^chY^chY^chW[`fW[`fW[`fW[`fV]biV]biV]biV]biX\agX\agX\agX\ag'
    0x1002aea3c: mov      x17, #0x517b
    0x1002aea40: braa     x0, x17
    0x1002aea44: mov      w8, #0x42a7
    0x1002aea48: movk     w8, #0x9598, lsl #16
    0x1002aea4c: sub      w8, w10, w8
    0x1002aea50: sub      w10, w8, #0x5b8
    0x1002aea54: ldr      x0, [sp, #0x4f8]
    0x1002aea58: mov      w12, w12
    0x1002aea5c: mov      w8, #0xdc
    0x1002aea60: eor      w8, w10, w8
    0x1002aea64: mov      w17, #0x1d
    0x1002aea68: mul      w8, w8, w17
    0x1002aea6c: add      x1, x12, #1
## target 0x1002ae9c0
    0x1002ae9c0: sub      w17, w10, #0x28b
    0x1002ae9c4: mov      w8, #0xf5d8
    0x1002ae9c8: movk     w8, #0x4269, lsl #16
    0x1002ae9cc: add      w8, w17, w8
    0x1002ae9d0: mov      w10, #0xfef
    0x1002ae9d4: movk     w10, #0xbd96, lsl #16
    0x1002ae9d8: and      w8, w8, w10
    0x1002ae9dc: mov      w10, #0x7e78
    0x1002ae9e0: movk     w10, #0xbff9, lsl #16
    0x1002ae9e4: add      w10, w17, w10
    0x1002ae9e8: mov      w0, #0xc9e6
    0x1002ae9ec: movk     w0, #0xd59e, lsl #16
    0x1002ae9f0: and      w10, w10, w0
    0x1002ae9f4: cmp      w1, #0x38
    0x1002ae9f8: cset     w0, lo
    0x1002ae9fc: mov      w1, #0x42a7
    0x1002aea00: movk     w1, #0x9598, lsl #16
    0x1002aea04: add      w1, w8, w1
    0x1002aea08: eor      w1, w1, w10
    0x1002aea0c: mul      w0, w1, w0
    0x1002aea10: orr      w17, w0, w17
    0x1002aea14: ldr      x0, [x26, w17, sxtw #3]
    0x1002aea18: mov      w21, #0xf2e5
    0x1002aea1c: movk     w21, #0x20e0, lsl #16
    0x1002aea20: mov      w22, #0x361
    0x1002aea24: adrp     x14, #0x10037f000
    0x1002aea28: add      x14, x14, #0x950  ; ptr 0x10037f950
    0x1002aea2c: adrp     x15, #0x10039f000
    0x1002aea30: add      x15, x15, #0x904  ; ptr 0x10039f904
    0x1002aea34: adrp     x20, #0x100380000
    0x1002aea38: add      x20, x20, #0x2bb  ; STR 'Y^chY^chY^chY^chW[`fW[`fW[`fW[`fV]biV]biV]biV]biX\agX\agX\agX\ag'
    0x1002aea3c: mov      x17, #0x517b
    0x1002aea40: braa     x0, x17
    0x1002aea44: mov      w8, #0x42a7
    0x1002aea48: movk     w8, #0x9598, lsl #16
    0x1002aea4c: sub      w8, w10, w8
    0x1002aea50: sub      w10, w8, #0x5b8
    0x1002aea54: ldr      x0, [sp, #0x4f8]
    0x1002aea58: mov      w12, w12
    0x1002aea5c: mov      w8, #0xdc
    0x1002aea60: eor      w8, w10, w8
    0x1002aea64: mov      w17, #0x1d
    0x1002aea68: mul      w8, w8, w17
    0x1002aea6c: add      x1, x12, #1
    0x1002aea70: mov      x17, #-0x4669
    0x1002aea74: movk     x17, #0xfafb, lsl #16
    0x1002aea78: add      x12, x12, x17
    0x1002aea7c: strb     w11, [x0, x12]
    0x1002aea80: add      x12, x1, x17
    0x1002aea84: cmp      x12, #0x38
    0x1002aea88: cset     w17, lo
    0x1002aea8c: sub      w12, w8, #0x23c
    0x1002aea90: mul      w17, w17, w12
    0x1002aea94: eor      w17, w17, w10
    0x1002aea98: ldr      x2, [x26, w17, sxtw #3]
    0x1002aea9c: mov      x17, #0x517b
    0x1002aeaa0: braa     x2, x17
    0x1002aeaa4: mov      x2, #-0x4669
    0x1002aeaa8: movk     x2, #0xfafb, lsl #16
    0x1002aeaac: add      x17, x1, x2
    0x1002aeab0: add      x1, x1, #1
    0x1002aeab4: strb     w11, [x0, x17]
    0x1002aeab8: add      x17, x1, x2
    0x1002aeabc: cmp      x17, #0x38
    0x1002aeac0: cset     w17, lo
    0x1002aeac4: mul      w17, w17, w12
    0x1002aeac8: eor      w17, w17, w10
    0x1002aeacc: ldr      x2, [x26, w17, sxtw #3]
    0x1002aead0: mov      x17, #0x517b
    0x1002aead4: braa     x2, x17
    0x1002aead8: sub      w8, w8, #0x653
    0x1002aeadc: ldr      x3, [sp, #0x488]
## target 0x1002aeb7c
    0x1002aeb7c: sub      w8, w0, #0x158
    0x1002aeb80: ldr      x10, [sp, #0x4b0]
    0x1002aeb84: ldrb     w12, [x10]
    0x1002aeb88: lsl      w12, w12, #3
    0x1002aeb8c: eor      w12, w12, #0x60
    0x1002aeb90: lsl      w17, w12, #1
    0x1002aeb94: and      w17, w17, #0x70
    0x1002aeb98: sub      w12, w12, w17
    0x1002aeb9c: add      w12, w12, #0x3a
    0x1002aeba0: ldr      x28, [sp, #0x4f8]
    0x1002aeba4: strb     w12, [x28, #0x38]
    0x1002aeba8: ldr      w12, [x10]
    0x1002aebac: eor      w12, w8, w12, lsr #5
    0x1002aebb0: mov      w17, #0x62
    0x1002aebb4: eor      w12, w12, w17
    0x1002aebb8: strb     w12, [x28, #0x39]
    0x1002aebbc: ldr      w12, [x10]
    0x1002aebc0: mov      w17, #0xd3
    0x1002aebc4: eor      w12, w17, w12, lsr #13
    0x1002aebc8: strb     w12, [x28, #0x3a]
    0x1002aebcc: ldr      w12, [x10]
    0x1002aebd0: lsr      w12, w12, #0x15
    0x1002aebd4: eor      w12, w12, #0x77777777
    0x1002aebd8: strb     w12, [x28, #0x3b]
    0x1002aebdc: ldr      w12, [x3, #0x40]
    0x1002aebe0: ldr      w10, [x10]
    0x1002aebe4: mov      w17, #0x9381
    0x1002aebe8: movk     w17, #0x1b5d, lsl #16
    0x1002aebec: eor      w12, w12, w17
    0x1002aebf0: eor      w10, w10, #0xc0000000
    0x1002aebf4: extr     w10, w12, w10, #0x1d
    0x1002aebf8: mov      w12, #0x4c
    0x1002aebfc: and      w12, w12, w10, lsl #1
    0x1002aec00: sub      w10, w10, w12
    0x1002aec04: add      w10, w10, #0x26
    0x1002aec08: eor      w10, w10, #0x1c
    0x1002aec0c: strb     w10, [x28, #0x3c]
    0x1002aec10: ldr      w10, [x3, #0x40]
    0x1002aec14: mov      w12, #0xa6
    0x1002aec18: eor      w10, w12, w10, lsr #5
    0x1002aec1c: strb     w10, [x28, #0x3d]
    0x1002aec20: ldr      w10, [x3, #0x40]
    0x1002aec24: mov      w12, #0xd6
    0x1002aec28: eor      w10, w12, w10, lsr #13
    0x1002aec2c: strb     w10, [x28, #0x3e]
    0x1002aec30: mov      x2, x3
    0x1002aec34: ldr      w10, [x3, #0x40]
    0x1002aec38: lsr      w10, w10, #0x15
    0x1002aec3c: eor      w10, w10, #0xe0
    0x1002aec40: b        #0x1002aed54
    0x1002aec44: sub      w8, w10, #0x22
    0x1002aec48: mov      w17, #0x172
    0x1002aec4c: orr      w8, w8, w17
    0x1002aec50: add      w17, w10, #0x21e
    0x1002aec54: mov      w0, #0x8a
    0x1002aec58: orr      w0, w17, w0
    0x1002aec5c: cmp      w12, #0xdc
    0x1002aec60: cset     w12, eq
    0x1002aec64: sub      w17, w0, #0x152
    0x1002aec68: eor      w17, w17, w8
    0x1002aec6c: mul      w12, w17, w12
    0x1002aec70: eor      w10, w12, w10
    0x1002aec74: ldr      x10, [x26, w10, sxtw #3]
    0x1002aec78: mov      x17, #0x841d
    0x1002aec7c: braa     x10, x17
    0x1002aec80: mov      w8, #0xdeb5
    0x1002aec84: movk     w8, #0x5c6b, lsl #16
    0x1002aec88: add      w8, w0, w8
    0x1002aec8c: mov      w10, #0x1ff2
    0x1002aec90: movk     w10, #0xa394, lsl #16
    0x1002aec94: and      w8, w8, w10
    0x1002aec98: ldr      w10, [x3, #0x40]
## target 0x1002aee7c
    0x1002aee7c: add      w10, w10, #0x2bc
    0x1002aee80: ldr      x11, [sp, #0x498]
    0x1002aee84: mov      x12, #0x7887
    0x1002aee88: movk     x12, #0xf3bd, lsl #16
    0x1002aee8c: movk     x12, #0xad41, lsl #32
    0x1002aee90: movk     x12, #0xdffe, lsl #48
    0x1002aee94: add      x11, x11, x12
    0x1002aee98: mov      x12, #0x2ad1
    0x1002aee9c: movk     x12, #0x4a99, lsl #16
    0x1002aeea0: movk     x12, #0xfcd, lsl #32
    0x1002aeea4: movk     x12, #0x47a3, lsl #48
    0x1002aeea8: ldr      x13, [sp, #0x530]
    0x1002aeeac: mov      x14, #0xf49d
    0x1002aeeb0: movk     x14, #0x4ece, lsl #16
    0x1002aeeb4: movk     x14, #0x1e3a, lsl #32
    0x1002aeeb8: movk     x14, #0xff2, lsl #48
    0x1002aeebc: mov      x15, #0x3c14
    0x1002aeec0: movk     x15, #0xdbf4, lsl #16
    0x1002aeec4: movk     x15, #0x63ea, lsl #32
    0x1002aeec8: movk     x15, #0x694c, lsl #48
    0x1002aeecc: sub      w19, w10, #0x5c2
    0x1002aeed0: mov      x16, #0xd52f
    0x1002aeed4: movk     x16, #0xb566, lsl #16
    0x1002aeed8: movk     x16, #0xf032, lsl #32
    0x1002aeedc: movk     x16, #0xb85c, lsl #48
    0x1002aeee0: mov      x0, #0xb63
    0x1002aeee4: movk     x0, #0xb131, lsl #16
    0x1002aeee8: movk     x0, #0xe1c5, lsl #32
    0x1002aeeec: movk     x0, #0xf00d, lsl #48
    0x1002aeef0: mov      w17, #0x13c
    0x1002aeef4: eor      x1, x19, x17
    0x1002aeef8: mov      w2, #-0x35
    0x1002aeefc: mov      w3, #0xa8
    0x1002aef00: mov      x4, #0xb554
    0x1002aef04: movk     x4, #0x6694, lsl #16
    0x1002aef08: movk     x4, #0x9c15, lsl #32
    0x1002aef0c: movk     x4, #0x96b3, lsl #48
    0x1002aef10: adrp     x25, #0x10037c000
    0x1002aef14: add      x25, x25, #0x3e0  ; ptr 0x10037c3e0
    0x1002aef18: cmp      x9, x8
    0x1002aef1c: cset     w17, lo
    0x1002aef20: add      x5, x12, x16
    0x1002aef24: ldrb     w6, [x13, x5]
    0x1002aef28: add      x7, x14, x11
    0x1002aef2c: add      x7, x7, x0
    0x1002aef30: and      x5, x5, #0xf
    0x1002aef34: add      x20, x23, x5
    0x1002aef38: ldrb     w20, [x20]
    0x1002aef3c: add      x21, x5, x1
    0x1002aef40: add      x22, x24, x21
    0x1002aef44: ldrb     w22, [x22]
    0x1002aef48: mul      w5, w5, w2
    0x1002aef4c: add      x21, x25, x21
    0x1002aef50: ldrb     w21, [x21]
    0x1002aef54: eor      w6, w6, w20
    0x1002aef58: eor      w5, w6, w5
    0x1002aef5c: eor      w5, w5, w22
    0x1002aef60: eor      w6, w21, w3
    0x1002aef64: eor      w5, w5, w6
    0x1002aef68: strb     w5, [x7]
    0x1002aef6c: add      x5, x15, x4
    0x1002aef70: cmp      x5, x8
    0x1002aef74: cset     w6, lo
    0x1002aef78: eor      w6, w17, w6
    0x1002aef7c: cmp      x5, x9
    0x1002aef80: cset     w5, lo
    0x1002aef84: cmp      w6, #0
    0x1002aef88: csel     w17, w17, w5, ne
    0x1002aef8c: lsl      w5, w17, #9
    0x1002aef90: sub      w17, w5, w17, lsl #4
    0x1002aef94: eor      w17, w17, w10
    0x1002aef98: ldr      x5, [x26, w17, sxtw #3]
## target 0x1002aefa4
    0x1002aefa4: add      x14, x14, #1
    0x1002aefa8: add      x12, x12, #1
    0x1002aefac: add      x15, x15, #1
    0x1002aefb0: b        #0x1002aef18
    0x1002aefb4: sub      w10, w19, #0x41
    0x1002aefb8: mov      w8, #0x219e
    0x1002aefbc: movk     w8, #0x5ffd, lsl #16
    0x1002aefc0: add      w8, w19, w8
    0x1002aefc4: mov      w9, #0xffe7
    0x1002aefc8: movk     w9, #0xfbb7, lsl #16
    0x1002aefcc: and      w20, w8, w9
    0x1002aefd0: ldr      x8, [sp, #0x500]
    0x1002aefd4: mov      x9, #-0x23d9
    0x1002aefd8: movk     x9, #0xa44a, lsl #16
    0x1002aefdc: str      x10, [sp, #0x320]
    0x1002aefe0: add      x9, x10, x9
    0x1002aefe4: eor      x9, x20, x9
    0x1002aefe8: add      x8, x9, x8
    0x1002aefec: str      x8, [sp, #0x500]
    0x1002aeff0: add      x8, sp, #0x660
    0x1002aeff4: add      x9, x8, #0x38
    0x1002aeff8: str      x9, [sp, #0x5b0]
    0x1002aeffc: ldr      x8, [sp, #0x390]
    0x1002af000: str      x8, [sp, #0x5a8]
    0x1002af004: str      x9, [sp, #0x598]
    0x1002af008: str      x9, [sp, #0x310]
    0x1002af00c: str      x9, [sp, #0x5c0]
    0x1002af010: adrp     x23, #0x100400000
    0x1002af014: ldr      w8, [x23, #0xaf8]
    0x1002af018: adrp     x24, #0x100400000
    0x1002af01c: ldr      w9, [x24, #0xae0]
    0x1002af020: sub      w8, w9, w8
    0x1002af024: mov      x22, #0x365d
    0x1002af028: movk     x22, #0x5bfd, lsl #16
    0x1002af02c: movk     x22, #0x8d9c, lsl #32
    0x1002af030: movk     x22, #0xc9a, lsl #48
    0x1002af034: eor      w8, w8, w22
    0x1002af038: mov      w21, #0x893d
    0x1002af03c: movk     w21, #0xda48, lsl #16
    0x1002af040: mul      w8, w8, w21
    0x1002af044: adrp     x9, #0x1003a3000
    0x1002af048: add      x9, x9, #0x680  ; ptr 0x1003a3680
    0x1002af04c: add      x9, x9, w8, uxtb
    0x1002af050: ldrb     w9, [x9]
    0x1002af054: mov      w10, #0x17
    0x1002af058: eor      w9, w9, w10
    0x1002af05c: adrp     x10, #0x1003a3000
    0x1002af060: add      x10, x10, #0x780  ; ptr 0x1003a3780
    0x1002af064: ldrb     w9, [x10, w9, uxtw]
    0x1002af068: str      xzr, [sp, #0x5b8]
    0x1002af06c: eor      w8, w8, w9
    0x1002af070: and      w8, w8, #0xff
    0x1002af074: add      w8, w8, #0x73e
    0x1002af078: ldr      x8, [x26, w8, uxtw #3]
    0x1002af07c: mov      w0, #0x404
    0x1002af080: mov      x17, #0xf5d9
    0x1002af084: blraa    x8, x17
    0x1002af088: mov      x25, x0
    0x1002af08c: ldr      w8, [x23, #0xaf8]
    0x1002af090: ldr      w9, [x24, #0xae0]
    0x1002af094: eor      w8, w8, w22
    0x1002af098: eor      w8, w8, w9
    0x1002af09c: mul      w8, w8, w21
    0x1002af0a0: adrp     x9, #0x1003a3000
    0x1002af0a4: add      x9, x9, #0xc80  ; ptr 0x1003a3c80
    0x1002af0a8: add      x9, x9, w8, uxtb
    0x1002af0ac: ldrb     w9, [x9]
    0x1002af0b0: mov      w10, #0xfd
    0x1002af0b4: eor      w9, w9, w10
    0x1002af0b8: adrp     x10, #0x1003a3000
    0x1002af0bc: add      x10, x10, #0xd80  ; ptr 0x1003a3d80
    0x1002af0c0: ldrb     w9, [x10, w9, uxtw]
## target 0x1002aefb4
    0x1002aefb4: sub      w10, w19, #0x41
    0x1002aefb8: mov      w8, #0x219e
    0x1002aefbc: movk     w8, #0x5ffd, lsl #16
    0x1002aefc0: add      w8, w19, w8
    0x1002aefc4: mov      w9, #0xffe7
    0x1002aefc8: movk     w9, #0xfbb7, lsl #16
    0x1002aefcc: and      w20, w8, w9
    0x1002aefd0: ldr      x8, [sp, #0x500]
    0x1002aefd4: mov      x9, #-0x23d9
    0x1002aefd8: movk     x9, #0xa44a, lsl #16
    0x1002aefdc: str      x10, [sp, #0x320]
    0x1002aefe0: add      x9, x10, x9
    0x1002aefe4: eor      x9, x20, x9
    0x1002aefe8: add      x8, x9, x8
    0x1002aefec: str      x8, [sp, #0x500]
    0x1002aeff0: add      x8, sp, #0x660
    0x1002aeff4: add      x9, x8, #0x38
    0x1002aeff8: str      x9, [sp, #0x5b0]
    0x1002aeffc: ldr      x8, [sp, #0x390]
    0x1002af000: str      x8, [sp, #0x5a8]
    0x1002af004: str      x9, [sp, #0x598]
    0x1002af008: str      x9, [sp, #0x310]
    0x1002af00c: str      x9, [sp, #0x5c0]
    0x1002af010: adrp     x23, #0x100400000
    0x1002af014: ldr      w8, [x23, #0xaf8]
    0x1002af018: adrp     x24, #0x100400000
    0x1002af01c: ldr      w9, [x24, #0xae0]
    0x1002af020: sub      w8, w9, w8
    0x1002af024: mov      x22, #0x365d
    0x1002af028: movk     x22, #0x5bfd, lsl #16
    0x1002af02c: movk     x22, #0x8d9c, lsl #32
    0x1002af030: movk     x22, #0xc9a, lsl #48
    0x1002af034: eor      w8, w8, w22
    0x1002af038: mov      w21, #0x893d
    0x1002af03c: movk     w21, #0xda48, lsl #16
    0x1002af040: mul      w8, w8, w21
    0x1002af044: adrp     x9, #0x1003a3000
    0x1002af048: add      x9, x9, #0x680  ; ptr 0x1003a3680
    0x1002af04c: add      x9, x9, w8, uxtb
    0x1002af050: ldrb     w9, [x9]
    0x1002af054: mov      w10, #0x17
    0x1002af058: eor      w9, w9, w10
    0x1002af05c: adrp     x10, #0x1003a3000
    0x1002af060: add      x10, x10, #0x780  ; ptr 0x1003a3780
    0x1002af064: ldrb     w9, [x10, w9, uxtw]
    0x1002af068: str      xzr, [sp, #0x5b8]
    0x1002af06c: eor      w8, w8, w9
    0x1002af070: and      w8, w8, #0xff
    0x1002af074: add      w8, w8, #0x73e
    0x1002af078: ldr      x8, [x26, w8, uxtw #3]
    0x1002af07c: mov      w0, #0x404
    0x1002af080: mov      x17, #0xf5d9
    0x1002af084: blraa    x8, x17
    0x1002af088: mov      x25, x0
    0x1002af08c: ldr      w8, [x23, #0xaf8]
    0x1002af090: ldr      w9, [x24, #0xae0]
    0x1002af094: eor      w8, w8, w22
    0x1002af098: eor      w8, w8, w9
    0x1002af09c: mul      w8, w8, w21
    0x1002af0a0: adrp     x9, #0x1003a3000
    0x1002af0a4: add      x9, x9, #0xc80  ; ptr 0x1003a3c80
    0x1002af0a8: add      x9, x9, w8, uxtb
    0x1002af0ac: ldrb     w9, [x9]
    0x1002af0b0: mov      w10, #0xfd
    0x1002af0b4: eor      w9, w9, w10
    0x1002af0b8: adrp     x10, #0x1003a3000
    0x1002af0bc: add      x10, x10, #0xd80  ; ptr 0x1003a3d80
    0x1002af0c0: ldrb     w9, [x10, w9, uxtw]
    0x1002af0c4: str      x0, [sp, #0x5b8]
    0x1002af0c8: eor      w8, w8, w9
    0x1002af0cc: and      w8, w8, #0xff
    0x1002af0d0: add      w8, w8, #0x772
## target 0x1002d05ac
    0x1002d05ac: mov      w12, #0x4bb9
    0x1002d05b0: movk     w12, #0x6479, lsl #16
    0x1002d05b4: add      w12, w12, w14
    0x1002d05b8: add      w14, w12, #0x20
    0x1002d05bc: b        #0x1002d0884
    0x1002d05c0: sub      w17, w1, #0x1f3
    0x1002d05c4: orr      w3, w17, #0x200
    0x1002d05c8: mov      w17, #0x2f2
    0x1002d05cc: eor      w17, w1, w17
    0x1002d05d0: mov      w7, #0x2d90
    0x1002d05d4: movk     w7, #0xda60, lsl #16
    0x1002d05d8: and      w7, w25, w7
    0x1002d05dc: mov      w20, #0x1613
    0x1002d05e0: movk     w20, #0x6d30, lsl #16
    0x1002d05e4: add      w17, w20, w17, lsl #1
    0x1002d05e8: eor      w17, w17, w12
    0x1002d05ec: add      w17, w7, w17
    0x1002d05f0: mov      w7, #0x582b
    0x1002d05f4: movk     w7, #0x12f5, lsl #16
    0x1002d05f8: add      w17, w17, w7
    0x1002d05fc: and      w17, w2, w17
    0x1002d0600: ldr      x17, [x9, w17, sxtw]
    0x1002d0604: add      x7, x17, x27
    0x1002d0608: eor      x7, x7, x30
    0x1002d060c: ror      x20, x7, #8
    0x1002d0610: eor      x17, x7, x17, ror #61
    0x1002d0614: add      x7, x20, x17
    0x1002d0618: mov      x20, #0x868e
    0x1002d061c: movk     x20, #0xe20c, lsl #16
    0x1002d0620: movk     x20, #0x2589, lsl #32
    0x1002d0624: movk     x20, #0x713b, lsl #48
    0x1002d0628: eor      x7, x7, x20
    0x1002d062c: mov      x20, #0xf516
    0x1002d0630: movk     x20, #0x7388, lsl #16
    0x1002d0634: movk     x20, #0xb5c5, lsl #32
    0x1002d0638: movk     x20, #0x50fe, lsl #48
    0x1002d063c: add      x20, x3, x20
    0x1002d0640: and      x20, x20, x7, lsl #1
    0x1002d0644: sub      x7, x7, x20
    0x1002d0648: mov      x20, #0x7be6
    0x1002d064c: movk     x20, #0xb9c4, lsl #16
    0x1002d0650: movk     x20, #0x5ae2, lsl #32
    0x1002d0654: movk     x20, #0x287f, lsl #48
    0x1002d0658: add      x7, x7, x20
    0x1002d065c: mov      x20, #0xe6bf
    0x1002d0660: movk     x20, #0xbfac, lsl #16
    0x1002d0664: movk     x20, #0xefb8, lsl #32
    0x1002d0668: movk     x20, #0x8c9a, lsl #48
    0x1002d066c: eor      x7, x7, x20
    0x1002d0670: eor      x17, x7, x17, ror #61
    0x1002d0674: ror      x7, x7, #8
    0x1002d0678: add      x7, x7, x17
    0x1002d067c: eor      x7, x7, x8
    0x1002d0680: eor      x17, x7, x17, ror #61
    0x1002d0684: ror      x7, x7, #8
    0x1002d0688: add      x7, x7, x17
    0x1002d068c: eor      x7, x7, x10
    0x1002d0690: eor      x17, x7, x17, ror #61
    0x1002d0694: ror      x7, x7, #8
    0x1002d0698: add      x7, x7, x17
    0x1002d069c: eor      x7, x7, x5
    0x1002d06a0: eor      x17, x7, x17, ror #61
    0x1002d06a4: ror      x7, x7, #8
    0x1002d06a8: add      x7, x7, x17
    0x1002d06ac: eor      x7, x7, x0
    0x1002d06b0: ror      x20, x7, #8
    0x1002d06b4: eor      x17, x7, x17, ror #61
    0x1002d06b8: add      x7, x20, x17
    0x1002d06bc: eor      x7, x7, x16
    0x1002d06c0: eor      x17, x7, x17, ror #61
    0x1002d06c4: ror      x7, x7, #8
    0x1002d06c8: add      x17, x7, x17
## target 0x1002d0700
    0x1002d0700: add      w17, w3, #0x8c
    0x1002d0704: orr      w7, w17, #0x30
    0x1002d0708: add      w12, w12, w23
    0x1002d070c: and      w12, w2, w12
    0x1002d0710: ldr      x12, [x9, w12, sxtw]
    0x1002d0714: add      x17, x12, x27
    0x1002d0718: eor      x17, x17, x30
    0x1002d071c: eor      x12, x17, x12, ror #61
    0x1002d0720: ror      x17, x17, #8
    0x1002d0724: add      x17, x17, x12
    0x1002d0728: mov      x1, #0xcbf8
    0x1002d072c: movk     x1, #3, lsl #16
    0x1002d0730: movk     x1, #0x5897, lsl #32
    0x1002d0734: movk     x1, #0x4f6b, lsl #48
    0x1002d0738: orr      x1, x1, x17, lsl #1
    0x1002d073c: sub      x17, x1, x17
    0x1002d0740: mov      x1, #0x1a04
    0x1002d0744: movk     x1, #0x7ffe, lsl #16
    0x1002d0748: movk     x1, #0x53b4, lsl #32
    0x1002d074c: movk     x1, #0xd84a, lsl #48
    0x1002d0750: add      x17, x17, x1
    0x1002d0754: mov      x1, #0xfd59
    0x1002d0758: movk     x1, #0x6465, lsl #16
    0x1002d075c: movk     x1, #0x3c98, lsl #32
    0x1002d0760: movk     x1, #0xf26b, lsl #48
    0x1002d0764: eor      x1, x7, x1
    0x1002d0768: eor      x17, x1, x17
    0x1002d076c: ror      x1, x17, #8
    0x1002d0770: eor      x12, x17, x12, ror #61
    0x1002d0774: add      x17, x1, x12
    0x1002d0778: eor      x17, x17, x8
    0x1002d077c: eor      x12, x17, x12, ror #61
    0x1002d0780: ror      x17, x17, #8
    0x1002d0784: add      x17, x17, x12
    0x1002d0788: mov      x1, #0xe996
    0x1002d078c: movk     x1, #0xce81, lsl #16
    0x1002d0790: movk     x1, #0xc401, lsl #32
    0x1002d0794: movk     x1, #0x4bc1, lsl #48
    0x1002d0798: and      x1, x1, x17, lsl #1
    0x1002d079c: sub      x17, x1, x17
    0x1002d07a0: mov      x1, #0xb34
    0x1002d07a4: movk     x1, #0x18bf, lsl #16
    0x1002d07a8: movk     x1, #0x1dff, lsl #32
    0x1002d07ac: movk     x1, #0xda1f, lsl #48
    0x1002d07b0: add      x17, x17, x1
    0x1002d07b4: mov      x1, #0x5f39
    0x1002d07b8: movk     x1, #0x112e, lsl #16
    0x1002d07bc: movk     x1, #0xe95f, lsl #32
    0x1002d07c0: movk     x1, #0xc5e8, lsl #48
    0x1002d07c4: eor      x17, x17, x1
    0x1002d07c8: eor      x12, x17, x12, ror #61
    0x1002d07cc: ror      x17, x17, #8
    0x1002d07d0: add      x17, x17, x12
    0x1002d07d4: eor      x17, x17, x5
    0x1002d07d8: ror      x1, x17, #8
    0x1002d07dc: eor      x12, x17, x12, ror #61
    0x1002d07e0: add      x17, x1, x12
    0x1002d07e4: mov      x1, #0x678
    0x1002d07e8: movk     x1, #0x9e0f, lsl #16
    0x1002d07ec: movk     x1, #0x4639, lsl #32
    0x1002d07f0: movk     x1, #0x4203, lsl #48
    0x1002d07f4: orr      x1, x17, x1
    0x1002d07f8: mov      x3, #0xf987
    0x1002d07fc: movk     x3, #0x61f0, lsl #16
    0x1002d0800: movk     x3, #0xb9c6, lsl #32
    0x1002d0804: movk     x3, #0xbdfc, lsl #48
    0x1002d0808: orr      x17, x17, x3
    0x1002d080c: sub      x17, x3, x17
    0x1002d0810: add      x17, x17, x1
    0x1002d0814: mov      x1, #0x6254
    0x1002d0818: movk     x1, #0x3b92, lsl #16
    0x1002d081c: movk     x1, #0x2b8e, lsl #32
## target 0x1002d08d8
    0x1002d08d8: add      w13, w12, #0xf4
    0x1002d08dc: mov      w17, #0xa911
    0x1002d08e0: movk     w17, #0xba52, lsl #16
    0x1002d08e4: eor      w17, w13, w17
    0x1002d08e8: add      w17, w17, w22, lsl #4
    0x1002d08ec: mov      w1, #0x35d3
    0x1002d08f0: movk     w1, #0xb39f, lsl #16
    0x1002d08f4: add      w14, w14, w1
    0x1002d08f8: orr      w17, w17, w14
    0x1002d08fc: sub      w14, w12, #0x12c
    0x1002d0900: lsl      w14, w17, w14
    0x1002d0904: mov      w1, #0x72
    0x1002d0908: and      w1, w14, w1
    0x1002d090c: mov      w20, #0x1838
    0x1002d0910: movk     w20, #0x8f0e, lsl #16
    0x1002d0914: eor      w14, w15, w20
    0x1002d0918: ldr      x15, [sp, #0x3d0]
    0x1002d091c: add      x15, x15, w14, sxtw
    0x1002d0920: and      x3, x15, #0xfffffffffffffff8
    0x1002d0924: add      w7, w3, w23
    0x1002d0928: and      w7, w2, w7
    0x1002d092c: ldr      x7, [x9, w7, sxtw]
    0x1002d0930: sub      w17, w17, w1
    0x1002d0934: ror      x1, x3, #8
    0x1002d0938: add      x1, x7, x1
    0x1002d093c: mov      x3, #0xffdc
    0x1002d0940: movk     x3, #0xafe3, lsl #16
    0x1002d0944: movk     x3, #0x376a, lsl #32
    0x1002d0948: movk     x3, #0x7177, lsl #48
    0x1002d094c: eor      x3, x1, x3
    0x1002d0950: mov      x19, #0x7d11
    0x1002d0954: movk     x19, #0xc8fb, lsl #16
    0x1002d0958: movk     x19, #0x117c, lsl #32
    0x1002d095c: movk     x19, #0x9072, lsl #48
    0x1002d0960: and      x1, x1, x19
    0x1002d0964: mov      x22, #-0x7fffffffffffffff
    0x1002d0968: movk     x22, #0x4018, lsl #16
    0x1002d096c: movk     x22, #0x14, lsl #32
    0x1002d0970: eor      x1, x1, x22
    0x1002d0974: add      x1, x1, x3
    0x1002d0978: and      x3, x3, x19
    0x1002d097c: sub      x1, x1, x3
    0x1002d0980: mov      x3, #0xdef8
    0x1002d0984: movk     x3, #0xec49, lsl #16
    0x1002d0988: movk     x3, #0x29d8, lsl #32
    0x1002d098c: movk     x3, #0xd575, lsl #48
    0x1002d0990: eor      x1, x1, x3
    0x1002d0994: eor      x3, x1, x7, ror #61
    0x1002d0998: ror      x1, x1, #8
    0x1002d099c: add      x1, x1, x3
    0x1002d09a0: eor      x1, x1, x11
    0x1002d09a4: ror      x7, x1, #8
    0x1002d09a8: eor      x1, x1, x3, ror #61
    0x1002d09ac: add      x3, x7, x1
    0x1002d09b0: mov      x7, #0xa622
    0x1002d09b4: movk     x7, #0x1b34, lsl #16
    0x1002d09b8: movk     x7, #0x10ff, lsl #32
    0x1002d09bc: movk     x7, #0x4529, lsl #48
    0x1002d09c0: orr      x7, x7, x3, lsl #1
    0x1002d09c4: sub      x3, x7, x3
    0x1002d09c8: mov      x7, #0xacef
    0x1002d09cc: movk     x7, #0x7265, lsl #16
    0x1002d09d0: movk     x7, #0x7780, lsl #32
    0x1002d09d4: movk     x7, #0x5d6b, lsl #48
    0x1002d09d8: add      x3, x3, x7
    0x1002d09dc: mov      x7, #0x877f
    0x1002d09e0: movk     x7, #0x2299, lsl #16
    0x1002d09e4: movk     x7, #0xe122, lsl #32
    0x1002d09e8: movk     x7, #0x5834, lsl #48
    0x1002d09ec: eor      x3, x3, x7
    0x1002d09f0: eor      x1, x3, x1, ror #61
    0x1002d09f4: ror      x3, x3, #8
## target 0x1002d0bb8
    0x1002d0bb8: adrp     x8, #0x100400000
    0x1002d0bbc: ldr      w8, [x8, #0xaf8]
    0x1002d0bc0: adrp     x9, #0x100400000
    0x1002d0bc4: ldr      w9, [x9, #0xae0]
    0x1002d0bc8: mov      x10, #0x365d
    0x1002d0bcc: movk     x10, #0x5bfd, lsl #16
    0x1002d0bd0: movk     x10, #0x8d9c, lsl #32
    0x1002d0bd4: movk     x10, #0xc9a, lsl #48
    0x1002d0bd8: eor      w8, w8, w10
    0x1002d0bdc: eor      w8, w8, w9
    0x1002d0be0: mov      w27, #0x893d
    0x1002d0be4: movk     w27, #0xda48, lsl #16
    0x1002d0be8: mul      w8, w8, w27
    0x1002d0bec: adrp     x9, #0x1003a3000
    0x1002d0bf0: add      x9, x9, #0xe80  ; ptr 0x1003a3e80
    0x1002d0bf4: add      x9, x9, w8, uxtb
    0x1002d0bf8: ldrb     w9, [x9]
    0x1002d0bfc: mov      w10, #0xe8
    0x1002d0c00: eor      w9, w9, w10
    0x1002d0c04: adrp     x10, #0x1003a3000
    0x1002d0c08: add      x10, x10, #0xf80  ; ptr 0x1003a3f80
    0x1002d0c0c: ldrb     w9, [x10, w9, uxtw]
    0x1002d0c10: ldr      x0, [sp, #0x540]
    0x1002d0c14: eor      w8, w8, w9
    0x1002d0c18: and      w8, w8, #0xff
    0x1002d0c1c: add      w8, w8, #0x712
    0x1002d0c20: ldr      x8, [x21, w8, uxtw #3]
    0x1002d0c24: mov      x17, #0xb02
    0x1002d0c28: blraa    x8, x17
    0x1002d0c2c: mov      x30, x21
    0x1002d0c30: b        #0x1002d0e1c
    0x1002d0c34: mov      w8, #0x1f22
    0x1002d0c38: movk     w8, #0x6fef, lsl #16
    0x1002d0c3c: mov      w9, #0x595
    0x1002d0c40: eor      w19, w10, w9
    0x1002d0c44: add      w9, w19, w8
    0x1002d0c48: ldr      x0, [sp, #0x678]
    0x1002d0c4c: cmp      x0, #0
    0x1002d0c50: cset     w11, ne
    0x1002d0c54: add      w12, w8, #0x139
    0x1002d0c58: eor      w12, w9, w12
    0x1002d0c5c: mul      w11, w11, w12
    0x1002d0c60: eor      w10, w11, w10
    0x1002d0c64: ldr      x10, [x21, w10, sxtw #3]
    0x1002d0c68: mov      x17, #0xfe8a
    0x1002d0c6c: braa     x10, x17
    0x1002d0c70: adrp     x10, #0x100400000
    0x1002d0c74: ldr      w10, [x10, #0xaf8]
    0x1002d0c78: adrp     x11, #0x100400000
    0x1002d0c7c: ldr      w11, [x11, #0xae0]
    0x1002d0c80: add      w10, w11, w10
    0x1002d0c84: mov      x11, #0x365d
    0x1002d0c88: movk     x11, #0x5bfd, lsl #16
    0x1002d0c8c: movk     x11, #0x8d9c, lsl #32
    0x1002d0c90: movk     x11, #0xc9a, lsl #48
    0x1002d0c94: eor      w10, w10, w11
    0x1002d0c98: mov      w11, #0x893d
    0x1002d0c9c: movk     w11, #0xda48, lsl #16
    0x1002d0ca0: mul      w10, w10, w11
    0x1002d0ca4: adrp     x11, #0x1003a3000
    0x1002d0ca8: add      x11, x11, #0x680  ; ptr 0x1003a3680
    0x1002d0cac: add      x11, x11, w10, uxtb
    0x1002d0cb0: ldrb     w11, [x11]
    0x1002d0cb4: mov      w12, #0x17
    0x1002d0cb8: eor      w11, w11, w12
    0x1002d0cbc: add      w8, w8, #0x200
    0x1002d0cc0: adrp     x12, #0x1003a3000
    0x1002d0cc4: add      x12, x12, #0x780  ; ptr 0x1003a3780
    0x1002d0cc8: ldrb     w11, [x12, w11, uxtw]
    0x1002d0ccc: eor      w19, w9, w8
    0x1002d0cd0: eor      w8, w10, w11
    0x1002d0cd4: and      w8, w8, #0xff
## target 0x1002d0f10
    0x1002d0f10: mov      w10, #0xdd
    0x1002d0f14: eor      w10, w11, w10
    0x1002d0f18: mov      w12, #0x126
    0x1002d0f1c: mul      w12, w10, w12
    0x1002d0f20: mov      w10, #0x79e0
    0x1002d0f24: movk     w10, #0x839, lsl #16
    0x1002d0f28: add      w10, w11, w10
    0x1002d0f2c: mov      w13, #0x874b
    0x1002d0f30: movk     w13, #0xf7c6, lsl #16
    0x1002d0f34: and      w13, w10, w13
    0x1002d0f38: ldr      x10, [sp, #0x3b0]
    0x1002d0f3c: ldrb     w14, [x10]
    0x1002d0f40: mov      w10, #0xcdcf
    0x1002d0f44: movk     w10, #0xebef, lsl #16
    0x1002d0f48: eor      w10, w14, w10
    0x1002d0f4c: str      x14, [sp, #0x3b0]
    0x1002d0f50: lsl      w14, w14, #1
    0x1002d0f54: and      w14, w14, #0xffffff9f
    0x1002d0f58: add      w10, w14, w10
    0x1002d0f5c: ldr      x14, [sp, #0x3c0]
    0x1002d0f60: sub      w14, w14, w10
    0x1002d0f64: str      w14, [sp, #0x3b8]
    0x1002d0f68: add      w14, w13, w14
    0x1002d0f6c: sub      w14, w14, #0x1fc
    0x1002d0f70: and      w15, w14, #0xf
    0x1002d0f74: lsl      w14, w14, #1
    0x1002d0f78: and      w14, w14, #0x18
    0x1002d0f7c: cmp      w14, w15
    0x1002d0f80: cset     w14, eq
    0x1002d0f84: mov      w15, #0x27e
    0x1002d0f88: mul      w14, w14, w15
    0x1002d0f8c: eor      w11, w14, w11
    0x1002d0f90: ldr      x11, [x30, w11, sxtw #3]
    0x1002d0f94: mov      w25, #-0xa7a5
    0x1002d0f98: mov      x17, #0xd071
    0x1002d0f9c: braa     x11, x17
    0x1002d0fa0: mov      w11, #0xf581
    0x1002d0fa4: movk     w11, #0x7c79, lsl #16
    0x1002d0fa8: eor      w11, w12, w11
    0x1002d0fac: add      w6, w10, w11
    0x1002d0fb0: mov      w14, #0x9729
    0x1002d0fb4: movk     w14, #0x96b8, lsl #16
    0x1002d0fb8: mov      w11, #0x178
    0x1002d0fbc: eor      w12, w13, w11
    0x1002d0fc0: ldr      x11, [sp, #0x3e0]
    0x1002d0fc4: add      x15, x11, #3
    0x1002d0fc8: ldr      x11, [sp, #0x500]
    0x1002d0fcc: str      x11, [sp, #0x3c8]
    0x1002d0fd0: add      w11, w14, #0xad
    0x1002d0fd4: str      w11, [sp, #0x58c]
    0x1002d0fd8: mov      w11, #0xc6c8
    0x1002d0fdc: movk     w11, #0x6869, lsl #16
    0x1002d0fe0: eor      w11, w13, w11
    0x1002d0fe4: str      x15, [sp, #0x3d0]
    0x1002d0fe8: cmp      x15, #0
    0x1002d0fec: ccmp     w6, w11, #4, eq
    0x1002d0ff0: ccmp     x8, #0, #4, eq
    0x1002d0ff4: cset     w11, ne
    0x1002d0ff8: mov      w14, #0x20d
    0x1002d0ffc: eor      w14, w13, w14
    0x1002d1000: mul      w11, w11, w14
    0x1002d1004: eor      w11, w11, w13
    0x1002d1008: ldr      x11, [x30, w11, sxtw #3]
    0x1002d100c: mov      w25, #-0xa7a6
    0x1002d1010: mov      x17, #0x183c
    0x1002d1014: braa     x11, x17
    0x1002d1018: mov      x12, #0
    0x1002d101c: mov      x11, #0xd94e
    0x1002d1020: movk     x11, #0x2193, lsl #16
    0x1002d1024: movk     x11, #0x7e9a, lsl #32
    0x1002d1028: movk     x11, #0x9696, lsl #48
    0x1002d102c: mov      w14, #0x8003
## target 0x1002d11a0
    0x1002d11a0: sub      w30, w24, #0x71
    0x1002d11a4: mov      w11, #0xd75d
    0x1002d11a8: movk     w11, #0x92ac, lsl #16
    0x1002d11ac: cmp      w6, w11
    0x1002d11b0: mov      w11, #0xd7ef
    0x1002d11b4: movk     w11, #0x626d, lsl #16
    0x1002d11b8: add      w11, w24, w11
    0x1002d11bc: mov      w17, #0x279f
    0x1002d11c0: movk     w17, #0x9d92, lsl #16
    0x1002d11c4: and      w28, w11, w17
    0x1002d11c8: mov      w11, #0xe076
    0x1002d11cc: movk     w11, #0xc43b, lsl #16
    0x1002d11d0: add      x11, x12, x11
    0x1002d11d4: add      x11, x11, x30
    0x1002d11d8: ccmp     x11, x7, #0, hs
    0x1002d11dc: cset     w11, lo
    0x1002d11e0: sub      w17, w28, #0xed
    0x1002d11e4: mul      w11, w11, w17
    0x1002d11e8: eor      w11, w11, w24
    0x1002d11ec: ldr      x11, [x20, w11, sxtw #3]
    0x1002d11f0: mov      x17, #0x407a
    0x1002d11f4: braa     x11, x17
    0x1002d11f8: mov      w11, #0x11b
    0x1002d11fc: eor      w11, w28, w11
    0x1002d1200: mov      w13, #0x9f
    0x1002d1204: mul      w28, w11, w13
    0x1002d1208: add      w11, w25, w12
    0x1002d120c: add      w11, w11, w28
    0x1002d1210: ldr      x13, [sp, #0x3d0]
    0x1002d1214: ldrb     w11, [x13, w11, uxtw]
    0x1002d1218: mov      w13, #0x3a
    0x1002d121c: and      w13, w13, w11, lsl #1
    0x1002d1220: sub      w11, w11, w13
    0x1002d1224: b        #0x1002d6e98
    0x1002d1228: mov      w11, #0x11e
    0x1002d122c: eor      w11, w30, w11
    0x1002d1230: mov      w17, #0x13e
    0x1002d1234: mul      w28, w11, w17
    0x1002d1238: mov      w11, #0x2818
    0x1002d123c: movk     w11, #0x72ac, lsl #16
    0x1002d1240: add      x11, x12, x11
    0x1002d1244: add      x11, x11, x28
    0x1002d1248: cmp      x11, x19
    0x1002d124c: cset     w11, lo
    0x1002d1250: mov      w17, #0x77c
    0x1002d1254: mul      w11, w11, w17
    0x1002d1258: eor      w11, w11, w30
    0x1002d125c: adrp     x13, #0x1003e3000
    0x1002d1260: add      x13, x13, #0xfb0  ; ptr 0x1003e3fb0
    0x1002d1264: ldr      x11, [x13, w11, sxtw #3]
    0x1002d1268: mov      x17, #0xe7ae
    0x1002d126c: braa     x11, x17
    0x1002d1270: sub      w17, w30, #0x93
    0x1002d1274: mov      w24, #0x330
    0x1002d1278: orr      w28, w17, w24
    0x1002d127c: mov      w17, #0x9482
    0x1002d1280: movk     w17, #0x28e0, lsl #16
    0x1002d1284: and      w17, w26, w17
    0x1002d1288: sub      w17, w12, w17
    0x1002d128c: mov      w24, #0x4a88
    0x1002d1290: movk     w24, #0x1470, lsl #16
    0x1002d1294: add      w17, w17, w24
    0x1002d1298: mov      w24, #0xb507
    0x1002d129c: movk     w24, #0xeb8f, lsl #16
    0x1002d12a0: eor      w17, w17, w24
    0x1002d12a4: add      w24, w17, w27
    0x1002d12a8: add      w24, w30, w24, lsl #1
    0x1002d12ac: sub      w24, w24, #0x44b
    0x1002d12b0: and      w24, w24, #4
    0x1002d12b4: add      w30, w4, w12
    0x1002d12b8: add      w17, w30, w17
    0x1002d12bc: sub      w17, w17, w24
## target 0x1002d3830
    0x1002d3830: str      x23, [sp, #0x330]
    0x1002d3834: mov      x8, #0
    0x1002d3838: mov      x10, #0xf95d
    0x1002d383c: movk     x10, #0xe33c, lsl #16
    0x1002d3840: movk     x10, #0x7f93, lsl #32
    0x1002d3844: movk     x10, #0xf6e0, lsl #48
    0x1002d3848: mov      x13, #0xea5e
    0x1002d384c: movk     x13, #0x74c2, lsl #16
    0x1002d3850: movk     x13, #0x36a9, lsl #32
    0x1002d3854: movk     x13, #0x9f29, lsl #48
    0x1002d3858: mov      x15, #0x642c
    0x1002d385c: movk     x15, #0xa59d, lsl #16
    0x1002d3860: movk     x15, #0x6db7, lsl #32
    0x1002d3864: movk     x15, #0x46f2, lsl #48
    0x1002d3868: mov      x1, #0xdd1f
    0x1002d386c: movk     x1, #0x4d6b, lsl #16
    0x1002d3870: movk     x1, #0x9d38, lsl #32
    0x1002d3874: movk     x1, #0x263f, lsl #48
    0x1002d3878: mov      w3, #0x1c68
    0x1002d387c: movk     w3, #0x327d, lsl #16
    0x1002d3880: mov      w4, #0x17d0
    0x1002d3884: movk     w4, #0x506, lsl #16
    0x1002d3888: adrp     x9, #0x100400000
    0x1002d388c: ldr      w5, [x9, #0xed0]
    0x1002d3890: adrp     x9, #0x100401000
    0x1002d3894: ldr      x6, [x9, #0xd8]
    0x1002d3898: and      w7, w5, #0xfffffff8
    0x1002d389c: lsl      x20, x0, #3
    0x1002d38a0: mov      w9, #0x9bc2
    0x1002d38a4: movk     w9, #0x5735, lsl #16
    0x1002d38a8: add      w27, w19, w9
    0x1002d38ac: mov      x22, #0x52af
    0x1002d38b0: movk     x22, #0x1552, lsl #16
    0x1002d38b4: movk     x22, #0x74cc, lsl #32
    0x1002d38b8: movk     x22, #0x16e8, lsl #48
    0x1002d38bc: mov      x23, #0x6e04
    0x1002d38c0: movk     x23, #0xaf22, lsl #16
    0x1002d38c4: movk     x23, #0xa14c, lsl #32
    0x1002d38c8: movk     x23, #0x77fe, lsl #48
    0x1002d38cc: mov      x25, #0xc8fd
    0x1002d38d0: movk     x25, #0xa86e, lsl #16
    0x1002d38d4: movk     x25, #0xaf59, lsl #32
    0x1002d38d8: movk     x25, #0xc400, lsl #48
    0x1002d38dc: mov      x28, #0x8c92
    0x1002d38e0: movk     x28, #0xb3e6, lsl #16
    0x1002d38e4: movk     x28, #0xe307, lsl #32
    0x1002d38e8: movk     x28, #0xa17d, lsl #48
    0x1002d38ec: mov      x30, #0x15a1
    0x1002d38f0: movk     x30, #0x8b3d, lsl #16
    0x1002d38f4: movk     x30, #0xc956, lsl #32
    0x1002d38f8: movk     x30, #0x60d6, lsl #48
    0x1002d38fc: mov      x9, #0x77b5
    0x1002d3900: movk     x9, #0x4ac1, lsl #16
    0x1002d3904: movk     x9, #0x212d, lsl #32
    0x1002d3908: movk     x9, #0xc91a, lsl #48
    0x1002d390c: mov      w11, #0x36
    0x1002d3910: mov      w12, #0x7a
    0x1002d3914: ldr      x14, [sp, #0x678]
    0x1002d3918: add      x17, x14, x8
    0x1002d391c: and      x14, x17, #0xfffffffffffffff8
    0x1002d3920: mov      w16, #0xc1dd
    0x1002d3924: movk     w16, #0x5940, lsl #16
    0x1002d3928: mul      w24, w14, w16
    0x1002d392c: mov      w16, #0x83ba
    0x1002d3930: movk     w16, #0x281, lsl #16
    0x1002d3934: mul      w26, w14, w16
    0x1002d3938: and      w26, w26, w4
    0x1002d393c: add      w16, w4, #8
    0x1002d3940: eor      w16, w26, w16
    0x1002d3944: mov      w2, #0xbec
    0x1002d3948: movk     w2, #0x8283, lsl #16
    0x1002d394c: eor      w24, w24, w2
## target 0x1002d532c
    0x1002d532c: ldr      x8, [sp, #0x3d0]
    0x1002d5330: add      w8, w8, #0x2ff
    0x1002d5334: mov      w9, #0x44
    0x1002d5338: orr      w19, w8, w9
    0x1002d533c: ldr      w8, [x26, #0xaf8]
    0x1002d5340: ldr      w9, [x28, #0xae0]
    0x1002d5344: add      w8, w9, w8
    0x1002d5348: eor      w8, w8, w21
    0x1002d534c: mul      w8, w8, w27
    0x1002d5350: adrp     x24, #0x1003a3000
    0x1002d5354: add      x24, x24, #0xa80  ; ptr 0x1003a3a80
    0x1002d5358: add      x9, x24, w8, uxtb
    0x1002d535c: ldrb     w9, [x9]
    0x1002d5360: mov      w10, #0xcc
    0x1002d5364: eor      w9, w9, w10
    0x1002d5368: ldr      x10, [sp, #0x500]
    0x1002d536c: add      x10, x10, x19
    0x1002d5370: sub      x10, x10, #0x72d
    0x1002d5374: adrp     x20, #0x1003a3000
    0x1002d5378: add      x20, x20, #0xb80  ; ptr 0x1003a3b80
    0x1002d537c: ldrb     w9, [x20, w9, uxtw]
    0x1002d5380: str      x10, [sp, #0x500]
    0x1002d5384: eor      w8, w8, w9
    0x1002d5388: and      w8, w8, #0xff
    0x1002d538c: add      w8, w8, #0x747
    0x1002d5390: ldr      x8, [x12, w8, uxtw #3]
    0x1002d5394: ldr      x0, [sp, #0x380]
    0x1002d5398: mov      x17, #0xa135
    0x1002d539c: blraa    x8, x17
    0x1002d53a0: adrp     x12, #0x1003e3000
    0x1002d53a4: add      x12, x12, #0xfb0  ; ptr 0x1003e3fb0
    0x1002d53a8: mov      w27, #0x893d
    0x1002d53ac: movk     w27, #0xda48, lsl #16
    0x1002d53b0: str      w23, [sp, #0x3a8]
    0x1002d53b4: sub      w8, w19, #0x5e0
    0x1002d53b8: ldr      w9, [x26, #0xaf8]
    0x1002d53bc: ldr      w10, [x28, #0xae0]
    0x1002d53c0: sub      w9, w10, w9
    0x1002d53c4: eor      w9, w9, w21
    0x1002d53c8: mul      w9, w9, w27
    0x1002d53cc: add      x10, x24, w9, uxtb
    0x1002d53d0: ldrb     w10, [x10]
    0x1002d53d4: mov      w11, #0xcc
    0x1002d53d8: eor      w10, w10, w11
    0x1002d53dc: mov      w11, #0x402
    0x1002d53e0: ldrb     w10, [x20, w10, uxtw]
    0x1002d53e4: orr      w22, w8, w11
    0x1002d53e8: eor      w8, w9, w10
    0x1002d53ec: and      w8, w8, #0xff
    0x1002d53f0: add      w8, w8, #0x747
    0x1002d53f4: ldr      x8, [x12, w8, uxtw #3]
    0x1002d53f8: ldr      x0, [sp, #0x388]
    0x1002d53fc: mov      x17, #0xa135
    0x1002d5400: blraa    x8, x17
    0x1002d5404: mov      x21, x20
    0x1002d5408: add      x8, sp, #0x660
    0x1002d540c: mov      x9, #0x87b1
    0x1002d5410: movk     x9, #0xc42, lsl #16
    0x1002d5414: movk     x9, #0x52be, lsl #32
    0x1002d5418: movk     x9, #0x2001, lsl #48
    0x1002d541c: add      x23, x8, x9
    0x1002d5420: sub      w8, w22, #0x10f
    0x1002d5424: orr      w11, w8, #0x1c
    0x1002d5428: ldr      w8, [sp, #0x680]
    0x1002d542c: sub      w10, w11, #0x21c
    0x1002d5430: mov      w9, #0x8e1d
    0x1002d5434: movk     w9, #0xea52, lsl #16
    0x1002d5438: add      w9, w11, w9
    0x1002d543c: mov      w12, #0x6ff7
    0x1002d5440: movk     w12, #0x15ad, lsl #16
    0x1002d5444: and      w9, w9, w12
    0x1002d5448: mov      w12, #0x31
## target 0x1002d6d94
    0x1002d6d94: add      w28, w28, #0x29d
    0x1002d6d98: add      x11, x8, x12
    0x1002d6d9c: ldrb     w17, [x11]
    0x1002d6da0: and      x11, x11, #0xfffffffffffffff8
    0x1002d6da4: add      w24, w11, w28
    0x1002d6da8: mov      w30, #0x9dec
    0x1002d6dac: movk     w30, #0xf3a5, lsl #16
    0x1002d6db0: add      w24, w24, w30
    0x1002d6db4: add      w30, w5, #2
    0x1002d6db8: orr      w24, w24, w30
    0x1002d6dbc: mov      w30, #0x5e58
    0x1002d6dc0: movk     w30, #0xc5a, lsl #16
    0x1002d6dc4: sub      w30, w30, w11
    0x1002d6dc8: and      w30, w30, w5
    0x1002d6dcc: sub      w24, w24, w30
    0x1002d6dd0: mov      w30, #0xcd4e
    0x1002d6dd4: movk     w30, #0x8c7f, lsl #16
    0x1002d6dd8: add      w24, w24, w30
    0x1002d6ddc: and      w24, w21, w24
    0x1002d6de0: ldr      x24, [x14, w24, sxtw]
    0x1002d6de4: ror      x11, x11, #8
    0x1002d6de8: add      x11, x24, x11
    0x1002d6dec: eor      x11, x11, x2
    0x1002d6df0: eor      x24, x11, x24, ror #61
    0x1002d6df4: ror      x11, x11, #8
    0x1002d6df8: add      x11, x11, x24
    0x1002d6dfc: mov      x13, #0x1bd7
    0x1002d6e00: movk     x13, #0xe464, lsl #16
    0x1002d6e04: movk     x13, #0x90d3, lsl #32
    0x1002d6e08: movk     x13, #0xd5de, lsl #48
    0x1002d6e0c: eor      x11, x11, x13
    0x1002d6e10: eor      x24, x11, x24, ror #61
    0x1002d6e14: ror      x11, x11, #8
    0x1002d6e18: add      x11, x11, x24
    0x1002d6e1c: mov      x13, #0xd46e
    0x1002d6e20: movk     x13, #0xaf03, lsl #16
    0x1002d6e24: movk     x13, #0x695d, lsl #32
    0x1002d6e28: movk     x13, #0xfaa0, lsl #48
    0x1002d6e2c: eor      x11, x11, x13
    0x1002d6e30: ror      x30, x11, #8
    0x1002d6e34: eor      x11, x11, x24, ror #61
    0x1002d6e38: add      x24, x30, x11
    0x1002d6e3c: eor      x24, x24, x3
    0x1002d6e40: eor      x11, x24, x11, ror #61
    0x1002d6e44: ror      x24, x24, #8
    0x1002d6e48: add      x24, x24, x11
    0x1002d6e4c: eor      x24, x24, x0
    0x1002d6e50: eor      x11, x24, x11, ror #61
    0x1002d6e54: ror      x24, x24, #8
    0x1002d6e58: add      x24, x24, x11
    0x1002d6e5c: eor      x24, x24, x1
    0x1002d6e60: eor      x11, x24, x11, ror #61
    0x1002d6e64: ror      x24, x24, #8
    0x1002d6e68: add      x24, x24, x11
    0x1002d6e6c: eor      x24, x24, x15
    0x1002d6e70: eor      x11, x24, x11, ror #61
    0x1002d6e74: ror      x24, x24, #8
    0x1002d6e78: add      x11, x24, x11
    0x1002d6e7c: eor      x11, x11, x16
    0x1002d6e80: and      x24, x23, #0x38
    0x1002d6e84: lsr      x11, x11, x24
    0x1002d6e88: eor      w11, w11, w17
    0x1002d6e8c: mov      w17, #0x3a
    0x1002d6e90: and      w17, w17, w11, lsl #1
    0x1002d6e94: sub      w11, w11, w17
    0x1002d6e98: add      w17, w11, #0x1d
    0x1002d6e9c: add      w30, w28, #0x38b
    0x1002d6ea0: mov      w11, #0x697
    0x1002d6ea4: eor      w24, w30, w11
    0x1002d6ea8: adrp     x11, #0x10037d000
    0x1002d6eac: add      x11, x11, #0xd70  ; ptr 0x10037dd70
    0x1002d6eb0: add      x11, x11, x12
## target 0x1002d70d0  [PAC-HEAD]
    0x1002d70d0: pacibsp  
    0x1002d70d4: stp      x22, x21, [sp, #-0x30]!
    0x1002d70d8: stp      x20, x19, [sp, #0x10]
    0x1002d70dc: stp      x29, x30, [sp, #0x20]
    0x1002d70e0: add      x29, sp, #0x20
    0x1002d70e4: sub      sp, sp, #0x10
    0x1002d70e8: mov      x19, x1
    0x1002d70ec: adrp     x12, #0x100400000
    0x1002d70f0: ldr      x8, [x12, #0xb68]
    0x1002d70f4: adrp     x13, #0x100400000
    0x1002d70f8: ldr      x9, [x13, #0xae0]
    0x1002d70fc: sub      x8, x9, x8
    0x1002d7100: sub      x9, x29, #0x28
    0x1002d7104: eor      x8, x8, x9
    0x1002d7108: mov      w14, #0x893d
    0x1002d710c: movk     w14, #0xda48, lsl #16
    0x1002d7110: mov      x15, #0x365d
    0x1002d7114: movk     x15, #0x5bfd, lsl #16
    0x1002d7118: movk     x15, #0x8d9c, lsl #32
    0x1002d711c: movk     x15, #0xc9a, lsl #48
    0x1002d7120: neg      x9, x15
    0x1002d7124: madd     x9, x8, x14, x9
    0x1002d7128: eor      x8, x8, x15
    0x1002d712c: mul      x8, x8, x14
    0x1002d7130: str      x9, [x12, #0xb68]
    0x1002d7134: str      x8, [x13, #0xae0]
    0x1002d7138: ldr      x21, [x1]
    0x1002d713c: mov      w8, #0x2ea5
    0x1002d7140: mov      x9, #1
    0x1002d7144: madd     x8, x21, x8, x9
    0x1002d7148: adrp     x9, #0x100400000
    0x1002d714c: str      x8, [x9, #0xad8]
    0x1002d7150: lsr      x8, x8, #0x38
    0x1002d7154: and      x8, x8, #0xf0
    0x1002d7158: add      x8, x8, #0x10
    0x1002d715c: mov      x9, x8
    0x1002d7160: adrp     x17, #0x1003fb000
    0x1002d7164: add      x17, x17, #0x558  ; ptr 0x1003fb558
    0x1002d7168: ldr      x16, [x17]
    0x1002d716c: blraa    x16, x17
    0x1002d7170: mov      x9, sp
    0x1002d7174: sub      x20, x9, x8
    0x1002d7178: mov      sp, x20
    0x1002d717c: sub      x8, x21, #0xc0
    0x1002d7180: str      x8, [x20]
    0x1002d7184: ldr      w8, [x12, #0xb68]
    0x1002d7188: ldr      w9, [x13, #0xae0]
    0x1002d718c: eor      w8, w8, w15
    0x1002d7190: eor      w8, w8, w9
    0x1002d7194: mul      w8, w8, w14
    0x1002d7198: adrp     x9, #0x1003a3000
    0x1002d719c: add      x9, x9, #0x680  ; ptr 0x1003a3680
    0x1002d71a0: add      x9, x9, w8, uxtb
    0x1002d71a4: ldrb     w9, [x9]
    0x1002d71a8: mov      w10, #0x43
    0x1002d71ac: eor      w9, w9, w10
    0x1002d71b0: adrp     x10, #0x1003a3000
    0x1002d71b4: add      x10, x10, #0x780  ; ptr 0x1003a3780
    0x1002d71b8: ldrb     w9, [x10, w9, uxtw]
    0x1002d71bc: eor      w8, w8, w9
    0x1002d71c0: and      w8, w8, #0xff
    0x1002d71c4: add      w8, w8, #0x70c
    0x1002d71c8: adrp     x9, #0x1003e3000
    0x1002d71cc: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
    0x1002d71d0: ldr      x8, [x9, w8, uxtw #3]
    0x1002d71d4: mov      x1, x20
    0x1002d71d8: mov      x17, #0xcd9b
    0x1002d71dc: blraa    x8, x17
    0x1002d71e0: ldr      w8, [x20]
    0x1002d71e4: sub      w8, w8, w21
    0x1002d71e8: ubfiz    x8, x8, #4, #0x10
    0x1002d71ec: str      x8, [x19]
## target 0x10034d774  [PAC-HEAD]
    0x10034d774: pacibsp  
    0x10034d778: mov      x7, x30
    0x10034d77c: bl       #0x10033f710  ; -> 0x10033f710
    0x10034d780: mov      x30, x7
    0x10034d784: stp      x29, x30, [sp, #0xd0]
    0x10034d788: add      x29, sp, #0xd0
    0x10034d78c: bl       #0x10033f6a0  ; -> ___stack_chk_guard
    0x10034d790: mov      w8, w0
    0x10034d794: stp      xzr, x8, [x29, #-0x58]
    0x10034d798: bl       #0x10033f6e0  ; -> 0x10033f6e0
    0x10034d79c: stur     wzr, [x29, #-0x5c]
    0x10034d7a0: add      w21, w8, #6
    0x10034d7a4: cbz      x1, #0x10034d838
    0x10034d7a8: mov      x20, x5
    0x10034d7ac: cbz      x5, #0x10034d838
    0x10034d7b0: mov      x19, x6
    0x10034d7b4: cbz      x6, #0x10034d838
    0x10034d7b8: mov      x24, x4
    0x10034d7bc: mov      x25, x3
    0x10034d7c0: mov      x23, x2
    0x10034d7c4: mov      x22, x1
    0x10034d7c8: bl       #0x10033f44c  ; -> 0x10033f44c
    0x10034d7cc: cbz      w0, #0x10034d860
    0x10034d7d0: mov      x21, x0
    0x10034d7d4: adrp     x8, #0x1003b7000
    0x10034d7d8: add      x8, x8, #0xd7a  ; ptr 0x1003b7d7a
    0x10034d7dc: cmp      x25, #0
    0x10034d7e0: csel     x8, x8, x25, eq
    0x10034d7e4: csel     x9, xzr, x24, eq
    0x10034d7e8: stp      x22, x23, [sp]
    0x10034d7ec: sub      x0, x29, #0x58
    0x10034d7f0: sub      x1, x29, #0x5c
    0x10034d7f4: stp      x8, x9, [sp, #0x10]
    0x10034d7f8: mov      w2, #2
    0x10034d7fc: bl       #0x10033fd58  ; -> 0x10033fd58
    0x10034d800: ldr      x8, [x19]
    0x10034d804: str      x8, [sp, #0x68]
    0x10034d808: ldur     x4, [x29, #-0x58]
    0x10034d80c: ldursw   x5, [x29, #-0x5c]
    0x10034d810: add      x8, sp, #0x68  ; STR '_date'
    0x10034d814: stp      x20, x8, [sp]
    0x10034d818: sub      x2, x29, #0x50
    0x10034d81c: mov      x0, x21
    0x10034d820: mov      w1, #0x51
    0x10034d824: bl       #0x10033f6c4  ; -> 0x10033f6c4
    0x10034d828: mov      x21, x0
    0x10034d82c: cbnz     w0, #0x10034d838
    0x10034d830: ldrsw    x8, [sp, #0x68]
    0x10034d834: str      x8, [x19]
    0x10034d838: ldur     x0, [x29, #-0x58]
    0x10034d83c: bl       #0x10034edac  ; -> 0x10034edac
    0x10034d840: bl       #0x10033f688  ; -> ___stack_chk_guard
    0x10034d844: b.ne     #0x10034d888
    0x10034d848: mov      x0, x21
    0x10034d84c: ldp      x29, x30, [sp, #0xd0]
    0x10034d850: mov      x1, x30
    0x10034d854: bl       #0x10033f6f8  ; -> 0x10033f6f8
    0x10034d858: mov      x30, x1
    0x10034d85c: retab    
    0x10034d860: bl       #0x10033f66c  ; -> ___stdoutp
    0x10034d864: mov      w9, #0xf65
    0x10034d868: bl       #0x10033f6b4  ; -> 0x10033f6b4
    0x10034d86c: adrp     x9, #0x1003c3000
    0x10034d870: add      x9, x9, #0x4c8  ; STR 'aks_absinthe_generate'
    0x10034d874: bl       #0x10033f648  ; -> 0x10033f648
    0x10034d878: stp      x9, x8, [sp]
    0x10034d87c: bl       #0x10034ed9c  ; -> 0x10034ed9c
    0x10034d880: bl       #0x10033f6ec  ; -> 0x10033f6ec
    0x10034d884: b        #0x10034d838
    0x10034d888: bl       #0x10034e80c  ; -> 0x10034e80c
    0x10034d88c: pacibsp  
    0x10034d890: sub      sp, sp, #0x40
## target 0x110dd57d7  [UNMAPPED]
## target 0x11e71b845  [UNMAPPED]
## target 0x123c7de57  [UNMAPPED]
## target 0x1319f1c9f  [UNMAPPED]
## target 0x148e2399d  [UNMAPPED]
## target 0x155d71d58  [UNMAPPED]
## target 0x159134301  [UNMAPPED]
## target 0x181c57b7d  [UNMAPPED]
## target 0x184e0a217  [UNMAPPED]
## target 0x198b3fdc4  [UNMAPPED]
# === B+C union (other dispatch sites) ===