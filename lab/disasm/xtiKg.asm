0x1003413b8: pacibsp  
0x1003413bc: sub      sp, sp, #0x80
0x1003413c0: stp      x29, x30, [sp, #0x70]
0x1003413c4: add      x29, sp, #0x70
0x1003413c8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003413cc: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1003413d0: ldr      x8, [x8]
0x1003413d4: stur     x8, [x29, #-8]
0x1003413d8: adrp     x8, #0x100400000  ; page 0x100400000
0x1003413dc: ldr      x9, [x8, #0xb58]
0x1003413e0: adrp     x10, #0x100400000  ; page 0x100400000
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
0x100341420: adrp     x8, #0x1003e3000  ; page 0x1003e3000
0x100341424: add      x8, x8, #0xfb0  ; ___block_literal_global.184+0x528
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
0x100341490: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x100341494: add      x11, x11, #0xa80  ; 0x1003a3a80
0x100341498: add      x11, x11, w9, uxtb
0x10034149c: ldrb     w11, [x11]
0x1003414a0: mov      w12, #0xcc
0x1003414a4: eor      w11, w11, w12
0x1003414a8: adrp     x12, #0x1003a3000  ; page 0x1003a3000
0x1003414ac: add      x12, x12, #0xb80  ; 0x1003a3b80
0x1003414b0: ldrb     w11, [x12, w11, uxtw]
0x1003414b4: stur     w10, [x29, #-0x20]
0x1003414b8: eor      w9, w9, w11
0x1003414bc: and      w9, w9, #0xff
0x1003414c0: add      w9, w9, #0x78d
0x1003414c4: ldr      x8, [x8, w9, uxtw #3]
0x1003414c8: sub      x0, x29, #0x20
0x1003414cc: mov      x17, #0xf5d9
0x1003414d0: blraa    x8, x17
0x1003414d4: ldur     w0, [x29, #-0x10]
0x1003414d8: ldur     x8, [x29, #-8]
0x1003414dc: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1003414e0: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1003414e4: ldr      x9, [x9]
0x1003414e8: cmp      x9, x8
0x1003414ec: b.ne     #0x1003414fc
0x1003414f0: ldp      x29, x30, [sp, #0x70]
0x1003414f4: add      sp, sp, #0x80
0x1003414f8: retab    
0x1003414fc: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; _xtiKg+0x144
0x100341500: pacibsp  
0x100341504: sub      sp, sp, #0x80
0x100341508: stp      x29, x30, [sp, #0x70]
0x10034150c: add      x29, sp, #0x70
0x100341510: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100341514: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100341518: ldr      x8, [x8]
0x10034151c: stur     x8, [x29, #-8]
0x100341520: adrp     x8, #0x100400000  ; page 0x100400000
0x100341524: ldr      x9, [x8, #0xb38]
0x100341528: adrp     x10, #0x100400000  ; page 0x100400000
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