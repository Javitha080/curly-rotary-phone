0x100346d5c: pacibsp  
0x100346d60: stp      x28, x27, [sp, #-0x60]!
0x100346d64: stp      x26, x25, [sp, #0x10]
0x100346d68: stp      x24, x23, [sp, #0x20]
0x100346d6c: stp      x22, x21, [sp, #0x30]
0x100346d70: stp      x20, x19, [sp, #0x40]
0x100346d74: stp      x29, x30, [sp, #0x50]
0x100346d78: add      x29, sp, #0x50
0x100346d7c: sub      sp, sp, #0x550
0x100346d80: mov      x21, x7
0x100346d84: mov      x23, x6
0x100346d88: mov      x19, x5
0x100346d8c: mov      x20, x4
0x100346d90: mov      x24, x3
0x100346d94: mov      x22, x2
0x100346d98: mov      x26, x1
0x100346d9c: mov      x25, x0
0x100346da0: adrp     x8, #0x1003fb000
0x100346da4: ldr      x8, [x8, #0x4a8]
0x100346da8: ldr      x8, [x8]
0x100346dac: stur     x8, [x29, #-0x58]
0x100346db0: mov      x8, #-0x5555555555555556
0x100346db4: stp      x8, x8, [sp, #0x78]
0x100346db8: add      x27, sp, #0x88
0x100346dbc: stp      x8, x8, [sp, #0x68]
0x100346dc0: add      x0, sp, #0x88
0x100346dc4: mov      w1, #0x4c0
0x100346dc8: bl       #0x10034e8ac
0x100346dcc: cmn      x25, x26
0x100346dd0: b.hs     #0x100347030
0x100346dd4: add      x8, x25, x26
0x100346dd8: cmp      x25, x8
0x100346ddc: b.hi     #0x10034702c
0x100346de0: mov      x9, #-0x5555555555555556
0x100346de4: stp      x8, x9, [sp, #0x58]
0x100346de8: str      x25, [sp, #0x50]
0x100346dec: add      x0, sp, #0x50
0x100346df0: add      x1, sp, #0x88
0x100346df4: add      x3, sp, #0x78
0x100346df8: add      x4, sp, #0x60
0x100346dfc: mov      w2, #4
0x100346e00: bl       #0x100349c2c
0x100346e04: cbnz     w0, #0x100346f94
0x100346e08: ldp      x8, x9, [sp, #0x50]
0x100346e0c: cmp      x8, x9
0x100346e10: b.eq     #0x100346e20
0x100346e14: mov      w0, #0xa
0x100346e18: movk     w0, #5, lsl #16
0x100346e1c: b        #0x100346f94
0x100346e20: tbnz     w24, #0, #0x100346e50
0x100346e24: ldr      x8, [sp, #0x198]
0x100346e28: cbnz     x8, #0x100346e50
0x100346e2c: add      x24, x27, #0x120
0x100346e30: add      x0, sp, #0x68
0x100346e34: add      x1, sp, #0x78
0x100346e38: bl       #0x100349e2c
0x100346e3c: ldr      x8, [sp, #0x68]
0x100346e40: str      x8, [sp, #0x1a8]
0x100346e44: cbz      x8, #0x100346e90
0x100346e48: str      x24, [x8, #0x128]
0x100346e4c: b        #0x100346e94
0x100346e50: ldrb     w8, [sp, #0x191]
0x100346e54: cmp      w8, #1
0x100346e58: b.ne     #0x100346e84
0x100346e5c: ldr      x9, [sp, #0x78]
0x100346e60: cbz      x9, #0x100346ea8
0x100346e64: mov      x0, x9
0x100346e68: ldrb     w8, [x0, #0x109]
0x100346e6c: tbz      w8, #0, #0x100346eb0
0x100346e70: ldr      x0, [x0, #0x110]
0x100346e74: cbnz     x0, #0x100346e68
0x100346e78: add      x8, x9, #0x130
0x100346e7c: mov      x0, x9
0x100346e80: b        #0x100346ebc
0x100346e84: add      x8, x27, #0x4c0
0x100346e88: add      x0, sp, #0x88
0x100346e8c: b        #0x100346ebc
0x100346e90: str      x24, [sp, #0x70]
0x100346e94: add      x8, sp, #0x88
0x100346e98: str      x8, [sp, #0x68]
0x100346e9c: add      x8, sp, #0x68
0x100346ea0: str      x8, [sp, #0x1b0]
0x100346ea4: b        #0x100346ee4
0x100346ea8: mov      x0, #0
0x100346eac: b        #0x100346ed0
0x100346eb0: add      x8, x0, #0x130
0x100346eb4: cmp      x0, x8
0x100346eb8: b.hi     #0x10034702c
0x100346ebc: add      x9, x0, #0x130
0x100346ec0: cmp      x9, x8
0x100346ec4: b.hi     #0x10034702c
0x100346ec8: cmp      x0, x9
0x100346ecc: b.hi     #0x10034702c
0x100346ed0: add      x1, sp, #0x78
0x100346ed4: add      x2, sp, #0x68
0x100346ed8: eor      w3, w24, #1
0x100346edc: bl       #0x100349e74
0x100346ee0: cbnz     w0, #0x100346f94
0x100346ee4: ldr      x24, [x29, #0x20]
0x100346ee8: stp      x23, x21, [sp, #0x40]
0x100346eec: cmp      x23, #0
0x100346ef0: ccmp     x21, #0, #4, ne
0x100346ef4: mov      x8, #-0x5555555555555556
0x100346ef8: stp      x8, x8, [sp, #0x20]
0x100346efc: str      x8, [sp, #0x18]
0x100346f00: ldr      q0, [x24]
0x100346f04: str      q0, [sp]
0x100346f08: ldrb     w8, [x24, #0x10]
0x100346f0c: strb     w8, [sp, #0x10]
0x100346f10: csinc    w8, w22, wzr, eq
0x100346f14: strb     w8, [sp, #0x11]
0x100346f18: ldrh     w8, [x24, #0x12]
0x100346f1c: strh     w8, [sp, #0x12]
0x100346f20: ldrb     w22, [x24, #0x14]
0x100346f24: strb     w22, [sp, #0x14]
0x100346f28: sturh    wzr, [sp, #0x15]
0x100346f2c: strb     wzr, [sp, #0x17]
0x100346f30: b.eq     #0x100346f4c
0x100346f34: add      x8, sp, #0x40
0x100346f38: ldr      x9, [x24, #0x20]
0x100346f3c: stp      x8, x9, [sp, #0x18]
0x100346f40: mov      x0, x21
0x100346f44: bl       #0x1003422b4
0x100346f48: b        #0x100346f64
0x100346f4c: ldr      x8, [x24, #0x18]
0x100346f50: add      x9, x8, #0x10
0x100346f54: cmp      x8, x9
0x100346f58: b.hi     #0x10034702c
0x100346f5c: ldp      x9, x0, [x24, #0x20]
0x100346f60: stp      x8, x9, [sp, #0x18]
0x100346f64: ldr      x8, [x24, #0x30]
0x100346f68: stp      x0, x8, [sp, #0x28]
0x100346f6c: cmp      w22, #0
0x100346f70: mov      w8, #4
0x100346f74: mov      w9, #7
0x100346f78: csel     w1, w9, w8, ne
0x100346f7c: add      x2, sp, #0x68
0x100346f80: mov      x3, sp
0x100346f84: mov      w0, #0xc
0x100346f88: mov      x4, #0
0x100346f8c: bl       #0x10034a1d0
0x100346f90: cbz      w0, #0x100346fcc
0x100346f94: ldur     x8, [x29, #-0x58]
0x100346f98: adrp     x9, #0x1003fb000
0x100346f9c: ldr      x9, [x9, #0x4a8]
0x100346fa0: ldr      x9, [x9]
0x100346fa4: cmp      x9, x8
0x100346fa8: b.ne     #0x100347034
0x100346fac: add      sp, sp, #0x550
0x100346fb0: ldp      x29, x30, [sp, #0x50]
0x100346fb4: ldp      x20, x19, [sp, #0x40]
0x100346fb8: ldp      x22, x21, [sp, #0x30]
0x100346fbc: ldp      x24, x23, [sp, #0x20]
0x100346fc0: ldp      x26, x25, [sp, #0x10]
0x100346fc4: ldp      x28, x27, [sp], #0x60
0x100346fc8: retab    
0x100346fcc: ldr      x21, [sp, #0x68]
0x100346fd0: cbz      x20, #0x100346ffc
0x100346fd4: cbz      x19, #0x100346ffc
0x100346fd8: cbz      x21, #0x100346ffc
0x100346fdc: add      x8, x21, #0x130
0x100346fe0: cmp      x21, x8
0x100346fe4: b.hi     #0x10034702c
0x100346fe8: mov      x0, x21
0x100346fec: mov      x1, x20
0x100346ff0: mov      x2, x19
0x100346ff4: bl       #0x10034836c
0x100346ff8: cbnz     w0, #0x100346f94
0x100346ffc: ldp      x8, x9, [x29, #0x10]
0x100347000: cbz      x9, #0x100347010
0x100347004: cbz      x21, #0x100347010
0x100347008: ldp      x11, x10, [x21, #0xf8]
0x10034700c: stp      x11, x10, [x9]
0x100347010: mov      w0, #0
0x100347014: cbz      x8, #0x100346f94
0x100347018: cbz      x21, #0x100346f94
0x10034701c: mov      w0, #0
0x100347020: ldr      x9, [x21, #0xf0]
0x100347024: str      x9, [x8]
0x100347028: b        #0x100346f94
0x10034702c: brk      #0x5519
0x100347030: brk      #0x5513
0x100347034: bl       #0x10034e80c
