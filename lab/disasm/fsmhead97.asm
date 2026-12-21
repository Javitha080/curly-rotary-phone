# FSM head 0x1001ef8b8
0x1001ef8b8: pacibsp  
0x1001ef8bc: sub      sp, sp, #0x120
0x1001ef8c0: stp      x28, x27, [sp, #0xc0]
0x1001ef8c4: stp      x26, x25, [sp, #0xd0]
0x1001ef8c8: stp      x24, x23, [sp, #0xe0]
0x1001ef8cc: stp      x22, x21, [sp, #0xf0]
0x1001ef8d0: stp      x20, x19, [sp, #0x100]
0x1001ef8d4: stp      x29, x30, [sp, #0x110]
0x1001ef8d8: add      x29, sp, #0x110
0x1001ef8dc: mov      x19, x0
0x1001ef8e0: add      x8, sp, #0x60
0x1001ef8e4: adrp     x9, #0x1003fb000
0x1001ef8e8: ldr      x9, [x9, #0x4a8]
0x1001ef8ec: ldr      x9, [x9]
0x1001ef8f0: stur     x9, [x29, #-0x60]
0x1001ef8f4: mov      x21, #0x365d
0x1001ef8f8: movk     x21, #0x5bfd, lsl #16
0x1001ef8fc: movk     x21, #0x8d9c, lsl #32
0x1001ef900: movk     x21, #0xc9a, lsl #48
0x1001ef904: mov      w20, #0x893d
0x1001ef908: movk     w20, #0xda48, lsl #16
0x1001ef90c: adrp     x23, #0x100400000
0x1001ef910: ldr      x9, [x23, #0xb20]
0x1001ef914: adrp     x22, #0x100400000
0x1001ef918: ldr      x10, [x22, #0xae0]
0x1001ef91c: sub      x9, x10, x9
0x1001ef920: add      x10, sp, #0x58
0x1001ef924: sub      x9, x9, x10
0x1001ef928: madd     x10, x9, x20, x21
0x1001ef92c: eor      x9, x9, x21
0x1001ef930: mul      x9, x9, x20
0x1001ef934: str      x10, [x23, #0xb20]
0x1001ef938: str      x9, [x22, #0xae0]
0x1001ef93c: mov      w9, #0xa13a
0x1001ef940: movk     w9, #0x8767, lsl #16
0x1001ef944: orr      w9, w19, w9
0x1001ef948: mov      w10, #0x5ec5
0x1001ef94c: movk     w10, #0x7898, lsl #16
0x1001ef950: orn      w10, w10, w19
0x1001ef954: add      w9, w9, w10
0x1001ef958: mov      w10, #-2
0x1001ef95c: sub      w9, w10, w9
0x1001ef960: mov      w10, #0xd829
0x1001ef964: movk     w10, #0xdb05, lsl #16
0x1001ef968: eor      w9, w9, w10
0x1001ef96c: mov      w10, #0x9ddb
0x1001ef970: movk     w10, #0x45f3, lsl #16
0x1001ef974: mul      w9, w9, w10
0x1001ef978: ldr      w10, [x0]
0x1001ef97c: eor      w10, w10, w9
0x1001ef980: ldr      x12, [x0, #8]
0x1001ef984: ldp      x25, x24, [x12, #0x10]
0x1001ef988: ldp      w11, w9, [x12, #0x20]
0x1001ef98c: ldp      x13, x26, [x12]
0x1001ef990: mov      x17, #0xf8af
0x1001ef994: braa     x13, x17  ; *** PAC ***
0x1001ef998: mov      w8, #0xedb8
0x1001ef99c: movk     w8, #0xc208, lsl #16
0x1001ef9a0: add      w8, w10, w8
0x1001ef9a4: sub      w28, w8, #0x290
0x1001ef9a8: sub      w8, w8, #0x14f
0x1001ef9ac: cmp      x26, #0
0x1001ef9b0: ccmp     x25, #0, #4, ne
0x1001ef9b4: ccmp     x24, #0, #4, ne
0x1001ef9b8: cset     w9, eq
0x1001ef9bc: mov      w10, #-0xa427
0x1001ef9c0: str      w10, [sp, #0xc]
0x1001ef9c4: eor      w9, w9, w28
0x1001ef9c8: and      w9, w9, #1
0x1001ef9cc: mov      w10, #0xb7
0x1001ef9d0: mul      w9, w9, w10
0x1001ef9d4: eor      w8, w9, w8
0x1001ef9d8: adrp     x27, #0x1003e3000
0x1001ef9dc: add      x27, x27, #0xfb0  ; ptr 0x1003e3fb0
0x1001ef9e0: ldr      x8, [x27, w8, sxtw #3]
0x1001ef9e4: mov      x17, #0xc7c0
0x1001ef9e8: braa     x8, x17  ; *** PAC ***
0x1001ef9ec: mov      w8, #0x1043
0x1001ef9f0: movk     w8, #0x3df7, lsl #16
0x1001ef9f4: add      w8, w8, #0x6e5