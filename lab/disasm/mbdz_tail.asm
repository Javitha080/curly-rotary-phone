# verify-fn tail  0x1001efeb8..0x1001f0528
0x1001efeb8: ccmp     w15, w10, #4, ne
0x1001efebc: cset     w10, ne
0x1001efec0: eor      w12, w14, w10, lsl #2
0x1001efec4: adrp     x10, #0x1003e3000
0x1001efec8: add      x10, x10, #0xfb0  ; ptr 0x1003e3fb0
0x1001efecc: ldr      x12, [x10, w12, sxtw #3]
0x1001efed0: mov      x17, #0xf212
0x1001efed4: braa     x12, x17
0x1001efed8: sub      w12, w11, #0x5ce
0x1001efedc: cmp      x24, #0
0x1001efee0: ccmp     w9, w12, #4, ne
0x1001efee4: cset     w9, eq
0x1001efee8: eor      w9, w11, w9
0x1001efeec: mov      w12, #1
0x1001efef0: bic      w9, w12, w9
0x1001efef4: mov      w12, #0x25
0x1001efef8: mul      w9, w9, w12
0x1001efefc: eor      w9, w9, w11
0x1001eff00: ldr      x9, [x10, w9, sxtw #3]
0x1001eff04: mov      x17, #0xc337
0x1001eff08: braa     x9, x17
0x1001eff0c: sub      w9, w11, #0x495
0x1001eff10: add      w9, w9, #0x290
0x1001eff14: add      x11, sp, #0x60
0x1001eff18: mov      w12, #0x766a
0x1001eff1c: movk     w12, #0x3703, lsl #16
0x1001eff20: orr      w12, w12, w11, lsl #1
0x1001eff24: sub      w11, w12, w11
0x1001eff28: mov      w12, #0x44cb
0x1001eff2c: movk     w12, #0x647e, lsl #16
0x1001eff30: add      w11, w11, w12
0x1001eff34: mov      w12, #0xcbdb
0x1001eff38: movk     w12, #0xb01d, lsl #16
0x1001eff3c: eor      w11, w11, w12
0x1001eff40: mov      w12, #0xb851
0x1001eff44: movk     w12, #0x6696, lsl #16
0x1001eff48: mul      w11, w11, w12
0x1001eff4c: add      x12, sp, #0x18
0x1001eff50: stp      x12, x24, [x8, #0x38]
0x1001eff54: mov      w8, #0x4299
0x1001eff58: movk     w8, #0xa1b3, lsl #16
0x1001eff5c: sub      w8, w8, w11
0x1001eff60: add      x12, sp, #0x14
0x1001eff64: add      x13, sp, #0x10
0x1001eff68: stp      x25, xzr, [sp, #0x60]
0x1001eff6c: mov      x14, #0xf282
0x1001eff70: movk     x14, #0xa7a0, lsl #16
0x1001eff74: movk     x14, #0x67e3, lsl #32
0x1001eff78: movk     x14, #0x2407, lsl #48
0x1001eff7c: stp      x14, x12, [sp, #0x80]
0x1001eff80: stp      x13, xzr, [sp, #0x70]
0x1001eff84: eor      w9, w9, w11
0x1001eff88: stp      w8, w9, [sp, #0xa8]
0x1001eff8c: adrp     x8, #0x100400000
0x1001eff90: ldr      x8, [x8, #0xac0]
0x1001eff94: ldr      w9, [x23, #0xb20]
0x1001eff98: ldr      w11, [x22, #0xae0]
0x1001eff9c: eor      w9, w9, w21
0x1001effa0: eor      w9, w9, w11
0x1001effa4: mul      w9, w9, w20
0x1001effa8: adrp     x11, #0x1003a3000
0x1001effac: add      x11, x11, #0xe80  ; ptr 0x1003a3e80
0x1001effb0: add      x11, x11, w9, uxtb
0x1001effb4: ldrb     w11, [x11]
0x1001effb8: mov      w12, #0xe8
0x1001effbc: eor      w11, w11, w12
0x1001effc0: adrp     x12, #0x1003a3000
0x1001effc4: add      x12, x12, #0xf80  ; ptr 0x1003a3f80
0x1001effc8: ldrb     w11, [x12, w11, uxtw]
0x1001effcc: str      x8, [sp, #0x38]
0x1001effd0: eor      w8, w9, w11
0x1001effd4: and      w8, w8, #0xff
0x1001effd8: add      w8, w8, #0x718
0x1001effdc: ldr      x8, [x10, w8, uxtw #3]
0x1001effe0: add      x0, sp, #0x60
0x1001effe4: add      x1, sp, #0x38
0x1001effe8: mov      x17, #0x8c0c
0x1001effec: blraa    x8, x17
0x1001efff0: mov      x8, sp
0x1001efff4: ldr      x9, [sp, #0x38]
0x1001efff8: add      x8, x8, x9
0x1001efffc: mov      sp, x8
0x1001f0000: ldr      w8, [sp, #0x90]
0x1001f0004: str      w8, [sp, #0xc]
0x1001f0008: ldr      w8, [sp, #0xc]
0x1001f000c: b        #0x1001f04e8  ; -> 0x1001f04e8
0x1001f0010: mov      w9, #0xedb8
0x1001f0014: movk     w9, #0xc208, lsl #16
0x1001f0018: add      w9, w10, w9
0x1001f001c: add      x10, sp, #0x60  ; ptr 0x1003e3060
0x1001f0020: mov      w11, #0xde8
0x1001f0024: movk     w11, #0xc11e, lsl #16
0x1001f0028: orr      w11, w10, w11
0x1001f002c: mov      x12, #0xf217
0x1001f0030: movk     x12, #0x3ee1, lsl #16
0x1001f0034: movk     x12, #0x4259, lsl #32
0x1001f0038: movk     x12, #0xf6de, lsl #48
0x1001f003c: orr      w10, w10, w12
0x1001f0040: sub      w10, w12, w10
0x1001f0044: add      w10, w10, w11
0x1001f0048: mov      w11, #0x7d06
0x1001f004c: movk     w11, #0xea82, lsl #16
0x1001f0050: eor      w10, w10, w11
0x1001f0054: mov      w11, #0xb851
0x1001f0058: movk     w11, #0x6696, lsl #16
0x1001f005c: mul      w10, w10, w11
0x1001f0060: eor      w9, w9, w10
0x1001f0064: stp      xzr, xzr, [sp, #0x70]
0x1001f0068: mov      x11, #0xf282
0x1001f006c: movk     x11, #0xa7a0, lsl #16
0x1001f0070: movk     x11, #0x67e3, lsl #32
0x1001f0074: movk     x11, #0x2407, lsl #48
0x1001f0078: stp      x11, xzr, [sp, #0x80]
0x1001f007c: stp      xzr, xzr, [sp, #0x60]
0x1001f0080: stp      x26, xzr, [x8, #0x38]
0x1001f0084: mov      w8, #0xd851
0x1001f0088: movk     w8, #0x9ff9, lsl #16
0x1001f008c: sub      w8, w8, w10
0x1001f0090: stp      w8, w9, [sp, #0xa8]
0x1001f0094: adrp     x8, #0x100400000
0x1001f0098: ldr      x8, [x8, #0xac0]
0x1001f009c: str      x8, [sp, #0x20]
0x1001f00a0: ldr      w8, [x23, #0xb20]
0x1001f00a4: ldr      w9, [x22, #0xae0]
0x1001f00a8: eor      w8, w8, w21
0x1001f00ac: eor      w8, w8, w9
0x1001f00b0: mul      w8, w8, w20
0x1001f00b4: adrp     x9, #0x1003a3000
0x1001f00b8: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
0x1001f00bc: add      x9, x9, w8, uxtb
0x1001f00c0: ldrb     w9, [x9]
0x1001f00c4: mov      w10, #0x73
0x1001f00c8: eor      w9, w9, w10
0x1001f00cc: adrp     x10, #0x1003a3000
0x1001f00d0: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
0x1001f00d4: ldrb     w9, [x10, w9, uxtw]
0x1001f00d8: eor      w8, w8, w9
0x1001f00dc: and      w8, w8, #0xff
0x1001f00e0: add      w8, w8, #0x6fe
0x1001f00e4: adrp     x9, #0x1003e3000
0x1001f00e8: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
0x1001f00ec: ldr      x8, [x9, w8, uxtw #3]
0x1001f00f0: add      x0, sp, #0x60
0x1001f00f4: add      x1, sp, #0x20
0x1001f00f8: mov      x17, #0x8c0c
0x1001f00fc: blraa    x8, x17
0x1001f0100: mov      x8, sp
0x1001f0104: ldr      x9, [sp, #0x20]
0x1001f0108: b        #0x1001f04dc  ; -> 0x1001f04dc
0x1001f010c: ldr      w8, [x12, #0x20]
0x1001f0110: ldp      x11, x9, [x12, #0x10]
0x1001f0114: ldr      x12, [x12, #8]
0x1001f0118: mov      x13, #0x88dc
0x1001f011c: movk     x13, #0xc35c, lsl #16
0x1001f0120: movk     x13, #0x5f5e, lsl #32
0x1001f0124: movk     x13, #0xe83, lsl #48
0x1001f0128: add      x14, sp, #0x60
0x1001f012c: and      w15, w14, w13
0x1001f0130: add      w13, w14, w13
0x1001f0134: sub      w13, w13, w15, lsl #1
0x1001f0138: mov      w14, #0x3321
0x1001f013c: movk     w14, #0x7d82, lsl #16
0x1001f0140: eor      w13, w13, w14
0x1001f0144: mov      w14, #0x87eb
0x1001f0148: movk     w14, #0x1b72, lsl #16
0x1001f014c: mul      w13, w13, w14
0x1001f0150: mov      w14, #0xedb8
0x1001f0154: movk     w14, #0xc208, lsl #16
0x1001f0158: add      w14, w13, w14
0x1001f015c: add      w10, w14, w10
0x1001f0160: sub      w10, w10, #0xb1
0x1001f0164: str      w10, [sp, #0x70]
0x1001f0168: add      w8, w8, w13
0x1001f016c: str      w8, [sp, #0x64]
0x1001f0170: str      x12, [sp, #0x68]
0x1001f0174: stp      x11, x9, [sp, #0x78]
0x1001f0178: ldr      w8, [x23, #0xb20]
0x1001f017c: ldr      w9, [x22, #0xae0]
0x1001f0180: add      w8, w9, w8
0x1001f0184: eor      w8, w8, w21
0x1001f0188: mul      w8, w8, w20
0x1001f018c: adrp     x9, #0x1003a3000
0x1001f0190: add      x9, x9, #0x680  ; ptr 0x1003a3680
0x1001f0194: add      x9, x9, w8, uxtb
0x1001f0198: ldrb     w9, [x9]
0x1001f019c: mov      w10, #0x17
0x1001f01a0: eor      w9, w9, w10
0x1001f01a4: adrp     x10, #0x1003a3000
0x1001f01a8: add      x10, x10, #0x780  ; ptr 0x1003a3780
0x1001f01ac: ldrb     w9, [x10, w9, uxtw]
0x1001f01b0: eor      w8, w8, w9
0x1001f01b4: and      w8, w8, #0xff
0x1001f01b8: add      w8, w8, #0x780
0x1001f01bc: adrp     x9, #0x1003e3000
0x1001f01c0: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
0x1001f01c4: ldr      x8, [x9, w8, uxtw #3]
0x1001f01c8: add      x0, sp, #0x60
0x1001f01cc: mov      x17, #0xcd9b
0x1001f01d0: blraa    x8, x17
0x1001f01d4: ldr      w8, [sp, #0x60]
0x1001f01d8: b        #0x1001f04e8  ; -> 0x1001f04e8
0x1001f01dc: ldp      x13, x9, [x12, #0x38]
0x1001f01e0: ldr      x14, [x12, #0x30]
0x1001f01e4: ldp      x12, x15, [x12, #0x10]
0x1001f01e8: str      x26, [sp, #0x18]
0x1001f01ec: str      w11, [sp, #0xc]
0x1001f01f0: mov      w11, #0xedb8
0x1001f01f4: movk     w11, #0xc208, lsl #16
0x1001f01f8: add      w10, w10, w11
0x1001f01fc: add      x11, sp, #0x60  ; ptr 0x1003a3060
0x1001f0200: mov      w16, #0x6eb8
0x1001f0204: movk     w16, #0xb10, lsl #16
0x1001f0208: and      w16, w11, w16
0x1001f020c: lsl      w16, w16, #1
0x1001f0210: sub      w11, w16, w11
0x1001f0214: mov      w16, #0x9146
0x1001f0218: movk     w16, #0x74ef, lsl #16
0x1001f021c: add      w11, w11, w16
0x1001f0220: mov      w16, #0xe1a8
0x1001f0224: movk     w16, #0x5f73, lsl #16
0x1001f0228: eor      w11, w11, w16
0x1001f022c: mov      w16, #0xb851
0x1001f0230: movk     w16, #0x6696, lsl #16
0x1001f0234: mul      w11, w11, w16
0x1001f0238: add      x16, sp, #0xc
0x1001f023c: stp      x14, x13, [sp, #0x70]
0x1001f0240: add      x13, sp, #0x18
0x1001f0244: mov      w14, #0x4a07
0x1001f0248: movk     w14, #0xdafa, lsl #16
0x1001f024c: sub      w14, w14, w11
0x1001f0250: mov      x17, #0xf282
0x1001f0254: movk     x17, #0xa7a0, lsl #16
0x1001f0258: movk     x17, #0x67e3, lsl #32
0x1001f025c: movk     x17, #0x2407, lsl #48
0x1001f0260: stp      x17, x16, [sp, #0x80]
0x1001f0264: stp      x12, x9, [sp, #0x60]
0x1001f0268: stp      x13, x15, [x8, #0x38]
0x1001f026c: eor      w8, w10, w11
0x1001f0270: stp      w14, w8, [sp, #0xa8]
0x1001f0274: adrp     x8, #0x100400000
0x1001f0278: ldr      x8, [x8, #0xac0]
0x1001f027c: str      x8, [sp, #0x40]
0x1001f0280: ldr      w8, [x23, #0xb20]
0x1001f0284: ldr      w9, [x22, #0xae0]
0x1001f0288: add      w8, w9, w8
0x1001f028c: eor      w8, w8, w21
0x1001f0290: mul      w8, w8, w20
0x1001f0294: adrp     x9, #0x1003a3000
0x1001f0298: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
0x1001f029c: add      x9, x9, w8, uxtb
0x1001f02a0: ldrb     w9, [x9]
0x1001f02a4: mov      w10, #0xeb
0x1001f02a8: eor      w9, w9, w10
0x1001f02ac: adrp     x10, #0x1003a3000
0x1001f02b0: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
0x1001f02b4: ldrb     w9, [x10, w9, uxtw]
0x1001f02b8: eor      w8, w8, w9
0x1001f02bc: and      w8, w8, #0xff
0x1001f02c0: add      w8, w8, #0x79a
0x1001f02c4: adrp     x9, #0x1003e3000
0x1001f02c8: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
0x1001f02cc: ldr      x8, [x9, w8, uxtw #3]
0x1001f02d0: add      x0, sp, #0x60
0x1001f02d4: add      x1, sp, #0x40
0x1001f02d8: mov      x17, #0x8c0c
0x1001f02dc: blraa    x8, x17
0x1001f02e0: mov      x8, sp
0x1001f02e4: ldr      x9, [sp, #0x40]
0x1001f02e8: b        #0x1001f04dc  ; -> 0x1001f04dc
0x1001f02ec: str      w11, [sp, #0xc]
0x1001f02f0: mov      w9, #0xedb8
0x1001f02f4: movk     w9, #0xc208, lsl #16
0x1001f02f8: add      w9, w10, w9
0x1001f02fc: add      x10, sp, #0x60  ; ptr 0x1003a3060
0x1001f0300: mov      w11, #0x1878
0x1001f0304: movk     w11, #0x1425, lsl #16
0x1001f0308: and      w11, w10, w11
0x1001f030c: lsl      w11, w11, #1
0x1001f0310: sub      w10, w11, w10
0x1001f0314: mov      w11, #0xe783
0x1001f0318: movk     w11, #0xebda, lsl #16
0x1001f031c: add      w10, w10, w11
0x1001f0320: mov      w11, #0x976d
0x1001f0324: movk     w11, #0xc046, lsl #16
0x1001f0328: eor      w10, w10, w11
0x1001f032c: mov      w11, #0xb851
0x1001f0330: movk     w11, #0x6696, lsl #16
0x1001f0334: mul      w10, w10, w11
0x1001f0338: mov      x11, #0xf282
0x1001f033c: movk     x11, #0xa7a0, lsl #16
0x1001f0340: movk     x11, #0x67e3, lsl #32
0x1001f0344: movk     x11, #0x2407, lsl #48
0x1001f0348: mov      w12, #0xae8a
0x1001f034c: movk     w12, #0xb426, lsl #16
0x1001f0350: sub      w12, w12, w10
0x1001f0354: stp      x11, xzr, [sp, #0x80]
0x1001f0358: stp      x26, xzr, [x8, #0x38]
0x1001f035c: add      x8, sp, #0xc  ; ptr 0x10040000c
0x1001f0360: stp      x8, xzr, [sp, #0x60]
0x1001f0364: eor      w8, w9, w10
0x1001f0368: stp      w12, w8, [sp, #0xa8]
0x1001f036c: stp      xzr, xzr, [sp, #0x70]
0x1001f0370: adrp     x8, #0x100400000
0x1001f0374: ldr      x8, [x8, #0xac0]
0x1001f0378: str      x8, [sp, #0x30]
0x1001f037c: ldr      w8, [x23, #0xb20]
0x1001f0380: ldr      w9, [x22, #0xae0]
0x1001f0384: sub      w8, w9, w8
0x1001f0388: eor      w8, w8, w21
0x1001f038c: mul      w8, w8, w20
0x1001f0390: adrp     x9, #0x1003a3000
0x1001f0394: add      x9, x9, #0x880  ; ptr 0x1003a3880
0x1001f0398: add      x9, x9, w8, uxtb
0x1001f039c: ldrb     w9, [x9]
0x1001f03a0: mov      w10, #0xd9
0x1001f03a4: eor      w9, w9, w10
0x1001f03a8: adrp     x10, #0x1003a3000
0x1001f03ac: add      x10, x10, #0x980  ; ptr 0x1003a3980
0x1001f03b0: ldrb     w9, [x10, w9, uxtw]
0x1001f03b4: eor      w8, w8, w9
0x1001f03b8: and      w8, w8, #0xff
0x1001f03bc: add      w8, w8, #0x6f1
0x1001f03c0: adrp     x9, #0x1003e3000
0x1001f03c4: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
0x1001f03c8: ldr      x8, [x9, w8, uxtw #3]
0x1001f03cc: add      x0, sp, #0x60
0x1001f03d0: add      x1, sp, #0x30
0x1001f03d4: mov      x17, #0x8c0c
0x1001f03d8: blraa    x8, x17
0x1001f03dc: mov      x8, sp
0x1001f03e0: ldr      x9, [sp, #0x30]
0x1001f03e4: b        #0x1001f04dc  ; -> 0x1001f04dc
0x1001f03e8: str      x26, [sp, #0x18]
0x1001f03ec: mov      w9, #0xedb8
0x1001f03f0: movk     w9, #0xc208, lsl #16
0x1001f03f4: add      w9, w10, w9
0x1001f03f8: add      x10, sp, #0x60  ; ptr 0x1003a3060
0x1001f03fc: mov      w11, #0xccc4
0x1001f0400: movk     w11, #0xf3de, lsl #16
0x1001f0404: orr      w11, w11, w10, lsl #1
0x1001f0408: sub      w10, w11, w10
0x1001f040c: mov      w11, #0x999e
0x1001f0410: movk     w11, #0x8610, lsl #16
0x1001f0414: add      w10, w10, w11
0x1001f0418: mov      w11, #0x168c
0x1001f041c: movk     w11, #0x5273, lsl #16
0x1001f0420: eor      w10, w10, w11
0x1001f0424: mov      w11, #0xb851
0x1001f0428: movk     w11, #0x6696, lsl #16
0x1001f042c: mul      w10, w10, w11
0x1001f0430: mov      x11, #0xf282
0x1001f0434: movk     x11, #0xa7a0, lsl #16
0x1001f0438: movk     x11, #0x67e3, lsl #32
0x1001f043c: movk     x11, #0x2407, lsl #48
0x1001f0440: stp      xzr, xzr, [sp, #0x60]
0x1001f0444: mov      w12, #0xd851
0x1001f0448: movk     w12, #0x8ef9, lsl #16
0x1001f044c: sub      w12, w12, w10
0x1001f0450: stp      x11, xzr, [sp, #0x80]
0x1001f0454: eor      w9, w9, w10
0x1001f0458: stp      w12, w9, [sp, #0xa8]
0x1001f045c: add      x9, sp, #0x18  ; ptr 0x1003e3018
0x1001f0460: stp      x9, xzr, [x8, #0x38]
0x1001f0464: stp      xzr, xzr, [sp, #0x70]
0x1001f0468: adrp     x8, #0x100400000
0x1001f046c: ldr      x8, [x8, #0xac0]
0x1001f0470: str      x8, [sp, #0x28]
0x1001f0474: ldr      w8, [x23, #0xb20]
0x1001f0478: ldr      w9, [x22, #0xae0]
0x1001f047c: add      w8, w9, w8
0x1001f0480: eor      w8, w8, w21
0x1001f0484: mul      w8, w8, w20
0x1001f0488: adrp     x9, #0x1003a3000
0x1001f048c: add      x9, x9, #0x680  ; ptr 0x1003a3680
0x1001f0490: add      x9, x9, w8, uxtb
0x1001f0494: ldrb     w9, [x9]
0x1001f0498: mov      w10, #0x43
0x1001f049c: eor      w9, w9, w10
0x1001f04a0: adrp     x10, #0x1003a3000
0x1001f04a4: add      x10, x10, #0x780  ; ptr 0x1003a3780
0x1001f04a8: ldrb     w9, [x10, w9, uxtw]
0x1001f04ac: eor      w8, w8, w9
0x1001f04b0: and      w8, w8, #0xff
0x1001f04b4: add      w8, w8, #0x6e4
0x1001f04b8: adrp     x9, #0x1003e3000
0x1001f04bc: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
0x1001f04c0: ldr      x8, [x9, w8, uxtw #3]
0x1001f04c4: add      x0, sp, #0x60
0x1001f04c8: add      x1, sp, #0x28
0x1001f04cc: mov      x17, #0x8c0c
0x1001f04d0: blraa    x8, x17
0x1001f04d4: mov      x8, sp
0x1001f04d8: ldr      x9, [sp, #0x28]
0x1001f04dc: add      x8, x8, x9
0x1001f04e0: mov      sp, x8
0x1001f04e4: ldr      w8, [sp, #0x90]
0x1001f04e8: str      w8, [x19, #0x10]
0x1001f04ec: ldur     x8, [x29, #-0x60]
0x1001f04f0: adrp     x9, #0x1003fb000
0x1001f04f4: ldr      x9, [x9, #0x4a8]
0x1001f04f8: ldr      x9, [x9]
0x1001f04fc: cmp      x9, x8
0x1001f0500: b.ne     #0x1001f0524  ; -> 0x1001f0524
0x1001f0504: ldp      x29, x30, [sp, #0x110]
0x1001f0508: ldp      x20, x19, [sp, #0x100]
0x1001f050c: ldp      x22, x21, [sp, #0xf0]
0x1001f0510: ldp      x24, x23, [sp, #0xe0]
0x1001f0514: ldp      x26, x25, [sp, #0xd0]
0x1001f0518: ldp      x28, x27, [sp, #0xc0]
0x1001f051c: add      sp, sp, #0x120
0x1001f0520: retab    
0x1001f0524: bl       #0x10034e80c  ; -> 0x10034e80c