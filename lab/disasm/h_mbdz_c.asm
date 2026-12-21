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
0x10020badc: add      w9, w8, #0x385
0x10020bae0: sub      w8, w9, #0x4af
0x10020bae4: ldr      x10, [sp, #0x4d8]
0x10020bae8: str      x10, [sp, #0x858]
0x10020baec: str      w30, [sp, #0x784]
0x10020baf0: str      w11, [sp, #0x744]
0x10020baf4: ldr      w10, [sp, #0x568]
0x10020baf8: str      w10, [sp, #0x668]
0x10020bafc: ldr      w10, [sp, #0x560]