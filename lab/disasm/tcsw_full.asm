0x100340ea8: pacibsp  
0x100340eac: sub      sp, sp, #0x80
0x100340eb0: stp      x29, x30, [sp, #0x70]
0x100340eb4: add      x29, sp, #0x70
0x100340eb8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100340ebc: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100340ec0: ldr      x8, [x8]
0x100340ec4: stur     x8, [x29, #-8]
0x100340ec8: adrp     x8, #0x100400000  ; page 0x100400000
0x100340ecc: ldr      x9, [x8, #0xb28]
0x100340ed0: adrp     x10, #0x100400000  ; page 0x100400000
0x100340ed4: ldr      x11, [x10, #0xae0]
0x100340ed8: sub      x12, x29, #0x28
0x100340edc: eor      x9, x9, x12
0x100340ee0: eor      x9, x9, x11
0x100340ee4: mov      w11, #0x893d
0x100340ee8: movk     w11, #0xda48, lsl #16
0x100340eec: mul      x12, x9, x11
0x100340ef0: mov      x13, #0x365d
0x100340ef4: movk     x13, #0x5bfd, lsl #16
0x100340ef8: movk     x13, #0x8d9c, lsl #32
0x100340efc: movk     x13, #0xc9a, lsl #48
0x100340f00: eor      x12, x12, x13
0x100340f04: eor      x9, x9, x13
0x100340f08: mul      x9, x9, x11
0x100340f0c: str      x12, [x8, #0xb28]
0x100340f10: str      x9, [x10, #0xae0]
0x100340f14: adrp     x8, #0x1003e3000  ; page 0x1003e3000
0x100340f18: add      x8, x8, #0xfb0  ; ___block_literal_global.184+0x528
0x100340f1c: ldr      x10, [x8, #0x318]
0x100340f20: stp      x10, x0, [sp]
0x100340f24: stp      x1, x2, [sp, #0x10]
0x100340f28: sub      x10, x29, #0x20
0x100340f2c: mov      w14, #0x86ec
0x100340f30: movk     w14, #0xa39d, lsl #16
0x100340f34: eor      w10, w10, w14
0x100340f38: mov      w14, #0x9ddb
0x100340f3c: movk     w14, #0x45f3, lsl #16
0x100340f40: mul      w10, w10, w14
0x100340f44: mov      w14, #0x1611
0x100340f48: movk     w14, #0x3df7, lsl #16
0x100340f4c: eor      w10, w10, w14
0x100340f50: stur     w10, [x29, #-0x20]
0x100340f54: mov      x10, sp
0x100340f58: sub      w9, w9, w12
0x100340f5c: eor      w9, w9, w13
0x100340f60: mul      w9, w9, w11
0x100340f64: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x100340f68: add      x11, x11, #0x480  ; 0x1003a3480
0x100340f6c: add      x11, x11, w9, uxtb
0x100340f70: ldrb     w11, [x11]
0x100340f74: mov      w12, #0x72
0x100340f78: eor      w11, w11, w12
0x100340f7c: adrp     x12, #0x1003a3000  ; page 0x1003a3000
0x100340f80: add      x12, x12, #0x580  ; 0x1003a3580
0x100340f84: ldrb     w11, [x12, w11, uxtw]
0x100340f88: stur     x10, [x29, #-0x18]
0x100340f8c: eor      w9, w9, w11
0x100340f90: and      w9, w9, #0xff
0x100340f94: add      w9, w9, #0x718
0x100340f98: ldr      x8, [x8, w9, uxtw #3]
0x100340f9c: sub      x0, x29, #0x20
0x100340fa0: mov      x17, #0xf5d9
0x100340fa4: blraa    x8, x17
0x100340fa8: ldur     w0, [x29, #-0x10]
0x100340fac: ldur     x8, [x29, #-8]
0x100340fb0: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x100340fb4: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100340fb8: ldr      x9, [x9]
0x100340fbc: cmp      x9, x8
0x100340fc0: b.ne     #0x100340fd0
0x100340fc4: ldp      x29, x30, [sp, #0x70]
0x100340fc8: add      sp, sp, #0x80
0x100340fcc: retab    
0x100340fd0: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; _TcswZQtsc8hw+0x128
0x100340fd4: pacibsp  
0x100340fd8: sub      sp, sp, #0x80
0x100340fdc: stp      x29, x30, [sp, #0x70]
0x100340fe0: add      x29, sp, #0x70
0x100340fe4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100340fe8: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100340fec: ldr      x8, [x8]
0x100340ff0: stur     x8, [x29, #-8]
0x100340ff4: adrp     x8, #0x100400000  ; page 0x100400000
0x100340ff8: ldr      x9, [x8, #0xb18]
0x100340ffc: adrp     x10, #0x100400000  ; page 0x100400000
0x100341000: ldr      x11, [x10, #0xae0]
0x100341004: add      x9, x11, x9
0x100341008: sub      x11, x29, #0x28
0x10034100c: eor      x9, x9, x11
0x100341010: mov      x11, #0x365d
0x100341014: movk     x11, #0x5bfd, lsl #16
0x100341018: movk     x11, #0x8d9c, lsl #32
0x10034101c: movk     x11, #0xc9a, lsl #48
0x100341020: sub      x12, x9, x11
0x100341024: mov      w13, #0x893d
0x100341028: movk     w13, #0xda48, lsl #16
0x10034102c: mul      x12, x12, x13
0x100341030: eor      x9, x9, x11
0x100341034: mul      x9, x9, x13
0x100341038: str      x12, [x8, #0xb18]
0x10034103c: str      x9, [x10, #0xae0]
0x100341040: adrp     x8, #0x1003e3000  ; page 0x1003e3000
0x100341044: add      x8, x8, #0xfb0  ; ___block_literal_global.184+0x528
0x100341048: ldr      x10, [x8, #0x110]
0x10034104c: stp      x10, x0, [sp]
0x100341050: str      w2, [sp, #0x20]
0x100341054: stp      x1, x3, [sp, #0x10]
0x100341058: stp      x4, x5, [sp, #0x30]
0x10034105c: str      x6, [sp, #0x40]
0x100341060: sub      x10, x29, #0x20
0x100341064: mov      w14, #0xae1e
0x100341068: movk     w14, #0x1802, lsl #16
0x10034106c: orr      w14, w10, w14
0x100341070: sub      w14, w14, w10
0x100341074: mov      w15, #0x51e0
0x100341078: movk     w15, #0xe7fd, lsl #16
0x10034107c: and      w10, w10, w15
0x100341080: add      w10, w14, w10
0x100341084: mov      w14, #0x28f2
0x100341088: movk     w14, #0xbb9f, lsl #16
0x10034108c: eor      w10, w10, w14
0x100341090: mov      w14, #0x9ddb
0x100341094: movk     w14, #0x45f3, lsl #16
0x100341098: mul      w10, w10, w14
0x10034109c: mov      w14, #0x1611
0x1003410a0: movk     w14, #0x3df7, lsl #16
0x1003410a4: eor      w10, w10, w14
0x1003410a8: stur     w10, [x29, #-0x20]
0x1003410ac: mov      x10, sp
0x1003410b0: eor      w11, w12, w11
0x1003410b4: eor      w9, w11, w9
0x1003410b8: mul      w9, w9, w13
0x1003410bc: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1003410c0: add      x11, x11, #0x880  ; 0x1003a3880
0x1003410c4: add      x11, x11, w9, uxtb
0x1003410c8: ldrb     w11, [x11]
0x1003410cc: mov      w12, #0x11
0x1003410d0: eor      w11, w11, w12
0x1003410d4: adrp     x12, #0x1003a3000  ; page 0x1003a3000
0x1003410d8: add      x12, x12, #0x980  ; 0x1003a3980
0x1003410dc: ldrb     w11, [x12, w11, uxtw]
0x1003410e0: stur     x10, [x29, #-0x18]
0x1003410e4: eor      w9, w9, w11
0x1003410e8: and      w9, w9, #0xff
0x1003410ec: add      w9, w9, #0x70b
0x1003410f0: ldr      x8, [x8, w9, uxtw #3]
0x1003410f4: sub      x0, x29, #0x20
0x1003410f8: mov      x17, #0xf5d9
0x1003410fc: blraa    x8, x17
0x100341100: ldur     w0, [x29, #-0x10]
0x100341104: ldur     x8, [x29, #-8]
0x100341108: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x10034110c: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100341110: ldr      x9, [x9]
0x100341114: cmp      x9, x8
0x100341118: b.ne     #0x100341128
0x10034111c: ldp      x29, x30, [sp, #0x70]
0x100341120: add      sp, sp, #0x80
0x100341124: retab    
0x100341128: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; _qSCskg+0x154
0x10034112c: pacibsp  