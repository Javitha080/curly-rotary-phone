# -42928/-42916 producers 0x1002052f8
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
0x100205300: braa     x10, x17  ; *** PAC ***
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

# producer 0x100208088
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
0x100208090: braa     x8, x17  ; *** PAC ***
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

# producer 0x1002081f4
0x1002081d4: sub      w8, w8, #0x8a6
0x1002081d8: eor      w8, w8, w28
0x1002081dc: cmp      w14, w8
0x1002081e0: cset     w8, eq
0x1002081e4: mov      w10, #0x31a
0x1002081e8: mul      w8, w8, w10
0x1002081ec: eor      w8, w8, w9
0x1002081f0: ldr      x8, [x21, w8, sxtw #3]
0x1002081f4: mov      w0, #-0xa7b0
0x1002081f8: mov      x17, #0x6490
0x1002081fc: braa     x8, x17  ; *** PAC ***
0x100208200: mov      x20, x21
0x100208204: mov      x21, #0x4924
0x100208208: movk     x21, #0x7777, lsl #16
0x10020820c: movk     x21, #0x40, lsl #32
0x100208210: movk     x21, #0x100, lsl #48
0x100208214: mov      w8, #0xc032
0x100208218: movk     w8, #0x3467, lsl #16
0x10020821c: add      w8, w28, w8
0x100208220: mov      w9, #0x3fdd
0x100208224: movk     w9, #0xcb98, lsl #16
0x100208228: and      w25, w8, w9
0x10020822c: and      w8, w24, #0xfffffff0
0x100208230: add      w8, w8, #0x10
0x100208234: mov      w9, #0xbbed
0x100208238: movk     w9, #0x69ec, lsl #16

# producer 0x10026bb84
0x10026bb64: add      w11, w8, #0x300
0x10026bb68: cmp      w9, #1
0x10026bb6c: cset     w9, eq
0x10026bb70: mov      w12, #0x2d9
0x10026bb74: eor      w11, w11, w12
0x10026bb78: mul      w9, w11, w9
0x10026bb7c: eor      w9, w9, w10
0x10026bb80: ldr      x9, [x2, w9, sxtw #3]
0x10026bb84: mov      w0, #-0xa7a4
0x10026bb88: mov      x17, #0xe961
0x10026bb8c: braa     x9, x17  ; *** PAC ***
0x10026bb90: eor      w9, w8, #0x300
0x10026bb94: ldr      w10, [sp, #0x944]
0x10026bb98: mov      x11, #0xb039
0x10026bb9c: movk     x11, #0x8815, lsl #16
0x10026bba0: movk     x11, #0xf358, lsl #32
0x10026bba4: movk     x11, #0x1ea4, lsl #48
0x10026bba8: sub      x12, x29, #0xb8
0x10026bbac: orr      w13, w12, w11
0x10026bbb0: and      w11, w12, w11
0x10026bbb4: orn      w11, w11, w13
0x10026bbb8: mov      w12, #0xdb3e
0x10026bbbc: movk     w12, #0xfa14, lsl #16
0x10026bbc0: eor      w11, w11, w12
0x10026bbc4: mov      w12, #0x2a0f
0x10026bbc8: movk     w12, #0xde0d, lsl #16

# producer 0x10026cc48
0x10026cc28: eor      w10, w11, w10
0x10026cc2c: cmp      w9, #2
0x10026cc30: cset     w9, eq
0x10026cc34: add      w13, w10, #0x31d
0x10026cc38: eor      w12, w12, w13
0x10026cc3c: mul      w9, w12, w9
0x10026cc40: eor      w9, w9, w11
0x10026cc44: ldr      x9, [x2, w9, sxtw #3]
0x10026cc48: mov      w0, #-0xa7a4
0x10026cc4c: mov      x17, #0x5df3
0x10026cc50: braa     x9, x17  ; *** PAC ***
0x10026cc54: mov      x28, x2
0x10026cc58: sub      w9, w10, #0x5e
0x10026cc5c: mov      w11, #0x510
0x10026cc60: orr      w9, w9, w11
0x10026cc64: ldr      x11, [sp, #0x540]
0x10026cc68: ldrb     w11, [x11, #2]
0x10026cc6c: mov      w12, #0xd8
0x10026cc70: eor      w12, w10, w12
0x10026cc74: mov      w13, #0x39
0x10026cc78: mov      w14, #0x38
0x10026cc7c: madd     w12, w12, w13, w14
0x10026cc80: cmp      w11, w12, uxtb
0x10026cc84: mov      w11, #-0xa422
0x10026cc88: csel     w0, w8, w11, eq
0x10026cc8c: cmp      w0, #0

# producer 0x1002d0f04
0x1002d0ee4: cset     w10, eq
0x1002d0ee8: mov      w13, #0x706
0x1002d0eec: eor      w13, w11, w13
0x1002d0ef0: mul      w10, w10, w13
0x1002d0ef4: eor      w10, w10, w11
0x1002d0ef8: adrp     x30, #0x1003e3000
0x1002d0efc: add      x30, x30, #0xfb0  ; ptr 0x1003e3fb0
0x1002d0f00: ldr      x10, [x30, w10, sxtw #3]
0x1002d0f04: mov      w25, #-0xa7a4
0x1002d0f08: mov      x17, #0xd071
0x1002d0f0c: braa     x10, x17  ; *** PAC ***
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