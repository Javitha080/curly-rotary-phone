0x100349e74: pacibsp  
0x100349e78: stp      x28, x27, [sp, #-0x60]!
0x100349e7c: stp      x26, x25, [sp, #0x10]
0x100349e80: stp      x24, x23, [sp, #0x20]
0x100349e84: stp      x22, x21, [sp, #0x30]
0x100349e88: stp      x20, x19, [sp, #0x40]
0x100349e8c: stp      x29, x30, [sp, #0x50]
0x100349e90: add      x29, sp, #0x50
0x100349e94: cbz      x0, #0x10034a014
0x100349e98: mov      x20, x2
0x100349e9c: add      x27, x2, #8
0x100349ea0: cmp      x2, x27
0x100349ea4: b.hi     #0x10034a064
0x100349ea8: mov      x22, x0
0x100349eac: add      x8, x0, #0x120
0x100349eb0: str      xzr, [x0, #0x120]
0x100349eb4: add      x9, x0, #0x128
0x100349eb8: cmp      x8, x9
0x100349ebc: b.hi     #0x10034a064
0x100349ec0: mov      x19, x3
0x100349ec4: mov      x21, x1
0x100349ec8: add      x26, x22, #0x130
0x100349ecc: stp      x22, x8, [x20]
0x100349ed0: mov      w28, #1
0x100349ed4: str      x20, [x22, #0x128]
0x100349ed8: add      x8, x22, #0x130
0x100349edc: cmp      x8, x26
0x100349ee0: ccmp     x22, x8, #2, ls
0x100349ee4: add      x23, x22, #0x78
0x100349ee8: add      x8, x22, #0x88
0x100349eec: ccmp     x23, x8, #2, ls
0x100349ef0: b.hi     #0x10034a064
0x100349ef4: add      x1, x22, #0x68
0x100349ef8: mov      x0, x23
0x100349efc: bl       #0x1000045d0
0x100349f00: cbz      w0, #0x10034a048
0x100349f04: add      x24, x22, #0xa8
0x100349f08: ldr      x8, [x22, #0xb0]
0x100349f0c: cbz      x8, #0x100349f58
0x100349f10: add      x8, x22, #0xb8
0x100349f14: cmp      x24, x8
0x100349f18: b.hi     #0x10034a064
0x100349f1c: mov      x0, x21
0x100349f20: mov      x1, x24
0x100349f24: bl       #0x100349dc4
0x100349f28: cbz      x0, #0x100349f58
0x100349f2c: mov      x25, x0
0x100349f30: add      x26, x0, #0x130
0x100349f34: cmp      x0, x26
0x100349f38: b.hi     #0x10034a064
0x100349f3c: add      x0, x25, #0x68
0x100349f40: add      x8, x25, #0x78
0x100349f44: cmp      x0, x8
0x100349f48: b.hi     #0x10034a064
0x100349f4c: mov      x1, x23
0x100349f50: bl       #0x1000045d0
0x100349f54: cbz      w0, #0x100349f94
0x100349f58: ldr      x25, [x21]
0x100349f5c: cbz      x25, #0x100349ff0
0x100349f60: add      x26, x25, #0x130
0x100349f64: cmp      x25, x26
0x100349f68: b.hi     #0x10034a064
0x100349f6c: add      x1, x25, #0x68
0x100349f70: add      x8, x25, #0x78
0x100349f74: cmp      x1, x8
0x100349f78: b.hi     #0x10034a064
0x100349f7c: mov      x0, x23
0x100349f80: bl       #0x1000045d0
0x100349f84: cbz      w0, #0x100349f94
0x100349f88: ldr      x25, [x25, #0x110]
0x100349f8c: cbnz     x25, #0x100349f60
0x100349f90: b        #0x100349ff0
0x100349f94: mov      x22, x25
0x100349f98: ldr      x8, [x20]
0x100349f9c: cbz      x8, #0x100349fb0
0x100349fa0: cmp      x8, x22
0x100349fa4: b.eq     #0x10034a020
0x100349fa8: ldr      x8, [x8, #0x120]
0x100349fac: cbnz     x8, #0x100349fa0
0x100349fb0: add      x9, x22, #0x130
0x100349fb4: cmp      x9, x26
0x100349fb8: b.hi     #0x10034a064
0x100349fbc: ldr      x8, [x27]
0x100349fc0: stp      xzr, x8, [x22, #0x120]
0x100349fc4: cmp      x22, x9
0x100349fc8: b.hi     #0x10034a064
0x100349fcc: add      x9, x22, #0x120
0x100349fd0: str      x22, [x8]
0x100349fd4: str      x9, [x27]
0x100349fd8: add      x28, x28, #1
0x100349fdc: cmp      x28, #0x10
0x100349fe0: b.ne     #0x100349ed8
0x100349fe4: mov      w8, #0x80008
0x100349fe8: add      w0, w8, #3
0x100349fec: b        #0x10034a048
0x100349ff0: add      x8, x22, #0xb8
0x100349ff4: cmp      x24, x8
0x100349ff8: b.hi     #0x10034a064
0x100349ffc: mov      x0, x24
0x10034a000: mov      w1, #1
0x10034a004: bl       #0x10034a068  ; -> _X509ChainGetAppleRootUsingKeyIdentifier
0x10034a008: cbz      x0, #0x10034a02c
0x10034a00c: mov      w0, #0
0x10034a010: b        #0x10034a048
0x10034a014: mov      w0, #0xb
0x10034a018: movk     w0, #5, lsl #16
0x10034a01c: b        #0x10034a048
0x10034a020: mov      w8, #0x80008
0x10034a024: add      w0, w8, #1
0x10034a028: b        #0x10034a048
0x10034a02c: mov      x0, x24
0x10034a030: bl       #0x10034a120  ; -> _X509ChainGetBAARootUsingKeyIdentifier
0x10034a034: cmp      w19, #0
0x10034a038: mov      w8, #0x80008
0x10034a03c: csel     w8, wzr, w8, ne
0x10034a040: cmp      x0, #0
0x10034a044: csel     w0, w8, wzr, eq
0x10034a048: ldp      x29, x30, [sp, #0x50]
0x10034a04c: ldp      x20, x19, [sp, #0x40]
0x10034a050: ldp      x22, x21, [sp, #0x30]
0x10034a054: ldp      x24, x23, [sp, #0x20]
0x10034a058: ldp      x26, x25, [sp, #0x10]
0x10034a05c: ldp      x28, x27, [sp], #0x60
0x10034a060: retab    
0x10034a064: brk      #0x5519
