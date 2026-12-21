0x100340d54: pacibsp  
0x100340d58: sub      sp, sp, #0x80
0x100340d5c: stp      x29, x30, [sp, #0x70]
0x100340d60: add      x29, sp, #0x70
0x100340d64: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100340d68: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100340d6c: ldr      x8, [x8]
0x100340d70: stur     x8, [x29, #-8]
0x100340d74: adrp     x8, #0x100400000  ; page 0x100400000
0x100340d78: ldr      x9, [x8, #0xb00]
0x100340d7c: adrp     x10, #0x100400000  ; page 0x100400000
0x100340d80: ldr      x11, [x10, #0xae0]
0x100340d84: sub      x12, x29, #0x28
0x100340d88: eor      x9, x9, x12
0x100340d8c: eor      x9, x9, x11
0x100340d90: mov      w11, #0x893d
0x100340d94: movk     w11, #0xda48, lsl #16
0x100340d98: mov      x12, #0x365d
0x100340d9c: movk     x12, #0x5bfd, lsl #16
0x100340da0: movk     x12, #0x8d9c, lsl #32
0x100340da4: movk     x12, #0xc9a, lsl #48
0x100340da8: madd     x13, x9, x11, x12
0x100340dac: eor      x9, x9, x12
0x100340db0: mul      x9, x9, x11
0x100340db4: str      x13, [x8, #0xb00]
0x100340db8: adrp     x8, #0x1003e3000  ; page 0x1003e3000
0x100340dbc: add      x8, x8, #0xfb0  ; ___block_literal_global.184+0x528
0x100340dc0: str      x9, [x10, #0xae0]
0x100340dc4: ldr      x10, [x8, #0x3b0]
0x100340dc8: stp      x10, x0, [sp]
0x100340dcc: stp      x1, x3, [sp, #0x10]
0x100340dd0: stp      w2, w4, [sp, #0x20]
0x100340dd4: sub      x10, x29, #0x20
0x100340dd8: mov      w14, #0x23f6
0x100340ddc: movk     w14, #0x97d0, lsl #16
0x100340de0: orr      w14, w10, w14
0x100340de4: mov      x15, #0xdc09
0x100340de8: movk     x15, #0x682f, lsl #16
0x100340dec: movk     x15, #0x6076, lsl #32
0x100340df0: movk     x15, #0xa42a, lsl #48
0x100340df4: orr      w10, w10, w15
0x100340df8: sub      w10, w15, w10
0x100340dfc: add      w10, w10, w14
0x100340e00: mov      w14, #0xa51a
0x100340e04: movk     w14, #0x344d, lsl #16
0x100340e08: eor      w10, w10, w14
0x100340e0c: mov      w14, #0x9ddb
0x100340e10: movk     w14, #0x45f3, lsl #16
0x100340e14: mul      w10, w10, w14
0x100340e18: mov      x14, sp
0x100340e1c: stur     x14, [x29, #-0x18]
0x100340e20: mov      w14, #0x1611
0x100340e24: movk     w14, #0x3df7, lsl #16
0x100340e28: eor      w10, w10, w14
0x100340e2c: sub      w9, w9, w13
0x100340e30: eor      w9, w9, w12
0x100340e34: mul      w9, w9, w11
0x100340e38: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x100340e3c: add      x11, x11, #0x880  ; 0x1003a3880
0x100340e40: add      x11, x11, w9, uxtb
0x100340e44: ldrb     w11, [x11]
0x100340e48: mov      w12, #0x11
0x100340e4c: eor      w11, w11, w12
0x100340e50: adrp     x12, #0x1003a3000  ; page 0x1003a3000
0x100340e54: add      x12, x12, #0x980  ; 0x1003a3980
0x100340e58: ldrb     w11, [x12, w11, uxtw]
0x100340e5c: stur     w10, [x29, #-0x20]
0x100340e60: eor      w9, w9, w11
0x100340e64: and      w9, w9, #0xff
0x100340e68: add      w9, w9, #0x70b
0x100340e6c: ldr      x8, [x8, w9, uxtw #3]
0x100340e70: sub      x0, x29, #0x20
0x100340e74: mov      x17, #0xf5d9
0x100340e78: blraa    x8, x17
0x100340e7c: ldur     w0, [x29, #-0x10]
0x100340e80: ldur     x8, [x29, #-8]
0x100340e84: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x100340e88: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100340e8c: ldr      x9, [x9]
0x100340e90: cmp      x9, x8
0x100340e94: b.ne     #0x100340ea4
0x100340e98: ldp      x29, x30, [sp, #0x70]
0x100340e9c: add      sp, sp, #0x80
0x100340ea0: retab    
0x100340ea4: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; _mbdz5ztWyQD+0x150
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