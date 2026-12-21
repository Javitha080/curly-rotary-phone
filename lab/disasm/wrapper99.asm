# trampoline 0x100340d54
0x100340d54: pacibsp  
0x100340d58: sub      sp, sp, #0x80
0x100340d5c: stp      x29, x30, [sp, #0x70]
0x100340d60: add      x29, sp, #0x70
0x100340d64: adrp     x8, #0x1003fb000
0x100340d68: ldr      x8, [x8, #0x4a8]
0x100340d6c: ldr      x8, [x8]
0x100340d70: stur     x8, [x29, #-8]
0x100340d74: adrp     x8, #0x100400000
0x100340d78: ldr      x9, [x8, #0xb00]
0x100340d7c: adrp     x10, #0x100400000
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
0x100340db8: adrp     x8, #0x1003e3000
0x100340dbc: add      x8, x8, #0xfb0  ; ptr 0x1003e3fb0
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
0x100340e38: adrp     x11, #0x1003a3000
0x100340e3c: add      x11, x11, #0x880  ; ptr 0x1003a3880
0x100340e40: add      x11, x11, w9, uxtb
0x100340e44: ldrb     w11, [x11]
0x100340e48: mov      w12, #0x11
0x100340e4c: eor      w11, w11, w12
0x100340e50: adrp     x12, #0x1003a3000
0x100340e54: add      x12, x12, #0x980  ; ptr 0x1003a3980
0x100340e58: ldrb     w11, [x12, w11, uxtw]
0x100340e5c: stur     w10, [x29, #-0x20]
0x100340e60: eor      w9, w9, w11
0x100340e64: and      w9, w9, #0xff
0x100340e68: add      w9, w9, #0x70b
0x100340e6c: ldr      x8, [x8, w9, uxtw #3]
0x100340e70: sub      x0, x29, #0x20
0x100340e74: mov      x17, #0xf5d9
0x100340e78: blraa    x8, x17  ; *** PAC ***
0x100340e7c: ldur     w0, [x29, #-0x10]
0x100340e80: ldur     x8, [x29, #-8]
0x100340e84: adrp     x9, #0x1003fb000
0x100340e88: ldr      x9, [x9, #0x4a8]
0x100340e8c: ldr      x9, [x9]
0x100340e90: cmp      x9, x8
0x100340e94: b.ne     #0x100340ea4  ; -> 0x100340ea4
0x100340e98: ldp      x29, x30, [sp, #0x70]
0x100340e9c: add      sp, sp, #0x80
0x100340ea0: retab    
0x100340ea4: bl       #0x10034e80c  ; -> ___stack_chk_fail
0x100340ea8: pacibsp  
0x100340eac: sub      sp, sp, #0x80
0x100340eb0: stp      x29, x30, [sp, #0x70]
0x100340eb4: add      x29, sp, #0x70
0x100340eb8: adrp     x8, #0x1003fb000

# ingest twin 0x1003413b8
0x1003413b8: pacibsp  
0x1003413bc: sub      sp, sp, #0x80
0x1003413c0: stp      x29, x30, [sp, #0x70]
0x1003413c4: add      x29, sp, #0x70
0x1003413c8: adrp     x8, #0x1003fb000
0x1003413cc: ldr      x8, [x8, #0x4a8]
0x1003413d0: ldr      x8, [x8]
0x1003413d4: stur     x8, [x29, #-8]
0x1003413d8: adrp     x8, #0x100400000
0x1003413dc: ldr      x9, [x8, #0xb58]
0x1003413e0: adrp     x10, #0x100400000
0x1003413e4: ldr      x11, [x10, #0xae0]
0x1003413e8: sub      x12, x29, #0x28
0x1003413ec: eor      x9, x9, x12
0x1003413f0: eor      x9, x9, x11
0x1003413f4: mov      w11, #0x893d
0x1003413f8: movk     w11, #0xda48, lsl #16
0x1003413fc: mov      x12, #0x365d
0x100341400: movk     x12, #0x5bfd, lsl #16
0x100341404: movk     x12, #0x8d9c, lsl #32
0x100341408: movk     x12, #0xc9a, lsl #48
0x10034140c: madd     x13, x9, x11, x12
0x100341410: eor      x9, x9, x12
0x100341414: mul      x9, x9, x11
0x100341418: str      x13, [x8, #0xb58]
0x10034141c: str      x9, [x10, #0xae0]
0x100341420: adrp     x8, #0x1003e3000
0x100341424: add      x8, x8, #0xfb0  ; ptr 0x1003e3fb0
0x100341428: ldr      x10, [x8, #0x288]
0x10034142c: stp      x10, x0, [sp]
0x100341430: stp      x1, x3, [sp, #0x10]
0x100341434: stp      w2, w4, [sp, #0x20]
0x100341438: mov      x10, #0x4ef3
0x10034143c: movk     x10, #0xb8a, lsl #16
0x100341440: movk     x10, #0x20bc, lsl #32
0x100341444: movk     x10, #0x51ee, lsl #48
0x100341448: sub      x14, x29, #0x20
0x10034144c: and      w15, w14, w10
0x100341450: add      w10, w14, w10
0x100341454: sub      w10, w10, w15, lsl #1
0x100341458: mov      w14, #0xc81f
0x10034145c: movk     w14, #0xa817, lsl #16
0x100341460: eor      w10, w10, w14
0x100341464: mov      w14, #0x9ddb
0x100341468: movk     w14, #0x45f3, lsl #16
0x10034146c: mul      w10, w10, w14
0x100341470: mov      x14, sp
0x100341474: stur     x14, [x29, #-0x18]
0x100341478: mov      w14, #0x1611
0x10034147c: movk     w14, #0x3df7, lsl #16
0x100341480: eor      w10, w10, w14
0x100341484: eor      w12, w13, w12
0x100341488: eor      w9, w12, w9
0x10034148c: mul      w9, w9, w11
0x100341490: adrp     x11, #0x1003a3000
0x100341494: add      x11, x11, #0xa80  ; ptr 0x1003a3a80
0x100341498: add      x11, x11, w9, uxtb
0x10034149c: ldrb     w11, [x11]
0x1003414a0: mov      w12, #0xcc
0x1003414a4: eor      w11, w11, w12
0x1003414a8: adrp     x12, #0x1003a3000
0x1003414ac: add      x12, x12, #0xb80  ; ptr 0x1003a3b80
0x1003414b0: ldrb     w11, [x12, w11, uxtw]
0x1003414b4: stur     w10, [x29, #-0x20]
0x1003414b8: eor      w9, w9, w11
0x1003414bc: and      w9, w9, #0xff
0x1003414c0: add      w9, w9, #0x78d
0x1003414c4: ldr      x8, [x8, w9, uxtw #3]
0x1003414c8: sub      x0, x29, #0x20
0x1003414cc: mov      x17, #0xf5d9
0x1003414d0: blraa    x8, x17  ; *** PAC ***
0x1003414d4: ldur     w0, [x29, #-0x10]
0x1003414d8: ldur     x8, [x29, #-8]
0x1003414dc: adrp     x9, #0x1003fb000
0x1003414e0: ldr      x9, [x9, #0x4a8]
0x1003414e4: ldr      x9, [x9]
0x1003414e8: cmp      x9, x8
0x1003414ec: b.ne     #0x1003414fc  ; -> 0x1003414fc
0x1003414f0: ldp      x29, x30, [sp, #0x70]
0x1003414f4: add      sp, sp, #0x80
0x1003414f8: retab    
0x1003414fc: bl       #0x10034e80c  ; -> ___stack_chk_fail
0x100341500: pacibsp  
0x100341504: sub      sp, sp, #0x80
0x100341508: stp      x29, x30, [sp, #0x70]
0x10034150c: add      x29, sp, #0x70
0x100341510: adrp     x8, #0x1003fb000
0x100341514: ldr      x8, [x8, #0x4a8]
0x100341518: ldr      x8, [x8]
0x10034151c: stur     x8, [x29, #-8]
0x100341520: adrp     x8, #0x100400000
0x100341524: ldr      x9, [x8, #0xb38]
0x100341528: adrp     x10, #0x100400000
0x10034152c: ldr      x11, [x10, #0xae0]
0x100341530: sub      x9, x11, x9
0x100341534: sub      x11, x29, #0x28
0x100341538: eor      x9, x9, x11
0x10034153c: mov      w11, #0x893d
0x100341540: movk     w11, #0xda48, lsl #16
0x100341544: mov      x12, #0x365d
0x100341548: movk     x12, #0x5bfd, lsl #16
0x10034154c: movk     x12, #0x8d9c, lsl #32
0x100341550: movk     x12, #0xc9a, lsl #48
0x100341554: neg      x13, x12
0x100341558: madd     x13, x9, x11, x13
0x10034155c: eor      x9, x9, x12
0x100341560: mul      x9, x9, x11
0x100341564: str      x13, [x8, #0xb38]
0x100341568: str      x9, [x10, #0xae0]
0x10034156c: adrp     x8, #0x1003e3000