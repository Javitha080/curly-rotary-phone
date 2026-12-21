0x1003470c4: pacibsp  
0x1003470c8: sub      sp, sp, #0x30
0x1003470cc: stp      x29, x30, [sp, #0x20]
0x1003470d0: add      x29, sp, #0x20
0x1003470d4: mov      x5, x3
0x1003470d8: mov      x4, x2
0x1003470dc: stp      xzr, xzr, [sp]
0x1003470e0: adrp     x8, #0x1003ec000
0x1003470e4: add      x8, x8, #0x2b0  ; _X509PolicyUcrt
0x1003470e8: str      x8, [sp, #0x10]
0x1003470ec: mov      w2, #0
0x1003470f0: mov      w3, #1
0x1003470f4: mov      x6, #0
0x1003470f8: mov      x7, #0
0x1003470fc: bl       #0x100346d5c
0x100347100: ldp      x29, x30, [sp, #0x20]
0x100347104: add      sp, sp, #0x30
0x100347108: retab    
0x10034710c: pacibsp  
0x100347110: sub      sp, sp, #0x30
0x100347114: stp      x29, x30, [sp, #0x20]
0x100347118: add      x29, sp, #0x20
0x10034711c: mov      x7, x3
0x100347120: mov      x6, x2
0x100347124: stp      xzr, xzr, [sp]
0x100347128: adrp     x8, #0x1003ec000
0x10034712c: add      x8, x8, #0x2b0  ; _X509PolicyUcrt
0x100347130: str      x8, [sp, #0x10]
0x100347134: mov      w2, #1
0x100347138: mov      w3, #1
0x10034713c: bl       #0x100346d5c
0x100347140: ldp      x29, x30, [sp, #0x20]
0x100347144: add      sp, sp, #0x30
0x100347148: retab    
0x10034714c: pacibsp  
0x100347150: sub      sp, sp, #0x50
0x100347154: stp      x29, x30, [sp, #0x40]
0x100347158: add      x29, sp, #0x40
0x10034715c: adrp     x8, #0x1003fb000
0x100347160: ldr      x8, [x8, #0x4a8]
0x100347164: ldr      x8, [x8]
0x100347168: stur     x8, [x29, #-8]
0x10034716c: adrp     x8, #0x1003b3000
0x100347170: ldr      q0, [x8, #0x800]
0x100347174: str      q0, [sp]
0x100347178: mov      w8, #1
0x10034717c: strb     w8, [sp, #0x10]
0x100347180: strb     w4, [sp, #0x11]
0x100347184: strh     wzr, [sp, #0x12]
0x100347188: strb     w8, [sp, #0x14]
0x10034718c: movi     v0.2d, #0000000000000000
0x100347190: stur     q0, [sp, #0x15]
0x100347194: stur     q0, [sp, #0x25]
0x100347198: str      wzr, [sp, #0x34]
0x10034719c: mov      x4, sp
0x1003471a0: bl       #0x100344ee0
0x1003471a4: ldur     x8, [x29, #-8]
0x1003471a8: adrp     x9, #0x1003fb000
0x1003471ac: ldr      x9, [x9, #0x4a8]
0x1003471b0: ldr      x9, [x9]
0x1003471b4: cmp      x9, x8
0x1003471b8: b.ne     #0x1003471c8
0x1003471bc: ldp      x29, x30, [sp, #0x40]
0x1003471c0: add      sp, sp, #0x50
0x1003471c4: retab    
0x1003471c8: bl       #0x10034e80c
