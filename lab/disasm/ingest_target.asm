# xtiKg dispatch targets
## xtiKg target 0x1001ef8b8 @ 0x1001ef8b8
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
0x1001ef994: braa     x13, x17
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
0x1001ef9e8: braa     x8, x17
0x1001ef9ec: mov      w8, #0x1043
0x1001ef9f0: movk     w8, #0x3df7, lsl #16
0x1001ef9f4: add      w8, w8, #0x6e5
0x1001ef9f8: ldr      w9, [x23, #0xb20]
0x1001ef9fc: ldr      w10, [x22, #0xae0]
0x1001efa00: eor      w9, w9, w21
0x1001efa04: eor      w9, w9, w10
0x1001efa08: mul      w9, w9, w20
0x1001efa0c: adrp     x10, #0x1003a3000
0x1001efa10: add      x10, x10, #0xa80  ; ptr 0x1003a3a80
0x1001efa14: add      x10, x10, w9, uxtb
0x1001efa18: ldrb     w10, [x10]
0x1001efa1c: mov      w11, #0xeb
0x1001efa20: eor      w10, w10, w11
0x1001efa24: adrp     x11, #0x1003a3000
0x1001efa28: add      x11, x11, #0xb80  ; ptr 0x1003a3b80
0x1001efa2c: ldrb     w10, [x11, w10, uxtw]
0x1001efa30: eor      w8, w28, w8
0x1001efa34: str      w8, [sp, #8]
0x1001efa38: eor      w8, w9, w10
0x1001efa3c: and      w8, w8, #0xff
0x1001efa40: add      w8, w8, #0x786
0x1001efa44: ldr      x8, [x27, w8, uxtw #3]
0x1001efa48: adrp     x0, #0x10037d000
0x1001efa4c: add      x0, x0, #0xc50  ; ptr 0x10037dc50
0x1001efa50: mov      x17, #0xd16
0x1001efa54: blraa    x8, x17
0x1001efa58: add      x8, sp, #0x60
0x1001efa5c: mov      w9, #0x4e60
0x1001efa60: movk     w9, #0x235a, lsl #16
0x1001efa64: and      w9, w8, w9
0x1001efa68: lsl      w9, w9, #1
0x1001efa6c: sub      w8, w9, w8
0x1001efa70: mov      w9, #0xb19a
0x1001efa74: movk     w9, #0x5ca5, lsl #16
0x1001efa78: add      w8, w8, w9
0x1001efa7c: mov      w9, #0xa67
0x1001efa80: movk     w9, #0xe27b, lsl #16
0x1001efa84: eor      w8, w8, w9
0x1001efa88: mov      w9, #0x87eb
0x1001efa8c: movk     w9, #0x1b72, lsl #16
0x1001efa90: mul      w8, w8, w9
0x1001efa94: add      w9, w8, w28
0x1001efa98: add      w9, w9, #0x1df
0x1001efa9c: str      w9, [sp, #0x70]
0x1001efaa0: str      x26, [sp, #0x68]
0x1001efaa4: add      w8, w8, #1
0x1001efaa8: str      w8, [sp, #0x64]
0x1001efaac: ldr      w8, [x23, #0xb20]
0x1001efab0: ldr      w9, [x22, #0xae0]
0x1001efab4: eor      w8, w8, w21
0x1001efab8: eor      w8, w8, w9
0x1001efabc: mul      w8, w8, w20
0x1001efac0: adrp     x9, #0x1003a3000
0x1001efac4: add      x9, x9, #0x480  ; ptr 0x1003a3480
0x1001efac8: add      x9, x9, w8, uxtb
0x1001efacc: ldrb     w9, [x9]
0x1001efad0: mov      w10, #0x56
0x1001efad4: eor      w9, w9, w10
0x1001efad8: adrp     x10, #0x1003a3000
0x1001efadc: add      x10, x10, #0x580  ; ptr 0x1003a3580
0x1001efae0: ldrb     w9, [x10, w9, uxtw]
0x1001efae4: stp      x25, x24, [sp, #0x78]
0x1001efae8: eor      w8, w8, w9
0x1001efaec: and      w8, w8, #0xff
0x1001efaf0: add      w8, w8, #0x718
0x1001efaf4: ldr      x8, [x27, w8, uxtw #3]
0x1001efaf8: add      x0, sp, #0x60  ; ptr 0x10037d060
0x1001efafc: mov      x17, #0xcd9b
0x1001efb00: blraa    x8, x17
0x1001efb04: ldr      w8, [sp, #0x60]
0x1001efb08: mov      w9, #0x6d63
0x1001efb0c: movk     w9, #0x6361, lsl #16
0x1001efb10: ldr      w10, [sp, #8]
0x1001efb14: add      w9, w10, w9
0x1001efb18: and      w9, w9, w8, lsl #1
0x1001efb1c: sub      w8, w8, w9
0x1001efb20: mov      w9, #0x41ba
0x1001efb24: movk     w9, #0xd0ac, lsl #16
0x1001efb28: add      w8, w8, w9
0x1001efb2c: eor      w8, w8, w9
0x1001efb30: b        #0x1001f0004  ; -> 0x1001f0004
0x1001efb34: ldr      x11, [x12, #0x28]
0x1001efb38: mov      w13, #0x1043
0x1001efb3c: movk     w13, #0x3df7, lsl #16
0x1001efb40: add      w13, w13, #0x5d7
0x1001efb44: eor      w13, w10, w13
0x1001efb48: add      w14, w13, #0x164
0x1001efb4c: mov      w15, #0x61
0x1001efb50: mul      w13, w13, w15
0x1001efb54: mov      w15, #0xedb8
0x1001efb58: movk     w15, #0xc208, lsl #16
0x1001efb5c: add      w10, w10, w15
0x1001efb60: add      w10, w10, #0xb2
0x1001efb64: ldr      w12, [x12, #0x20]
0x1001efb68: stp      w12, w9, [sp, #0x10]
0x1001efb6c: cmp      x25, #0
0x1001efb70: mov      w15, #0x16f
0x1001efb74: eor      w14, w14, w15
0x1001efb78: ccmp     w12, w14, #4, ne
0x1001efb7c: cset     w12, eq
0x1001efb80: mov      w14, #-0xa427
0x1001efb84: str      w14, [sp, #0xc]
0x1001efb88: sub      w14, w13, #0x426
0x1001efb8c: mul      w12, w12, w14
0x1001efb90: eor      w12, w12, w10
0x1001efb94: adrp     x10, #0x1003e3000
0x1001efb98: add      x10, x10, #0xfb0  ; ptr 0x1003e3fb0
0x1001efb9c: ldr      x12, [x10, w12, sxtw #3]
0x1001efba0: mov      x17, #0x3bf1
0x1001efba4: braa     x12, x17
0x1001efba8: mov      w12, #0x512
0x1001efbac: eor      w12, w13, w12
0x1001efbb0: cmp      x24, #0
0x1001efbb4: mov      w14, #0x42b
0x1001efbb8: eor      w14, w13, w14
0x1001efbbc: ccmp     w9, w14, #4, ne
0x1001efbc0: cset     w9, eq
0x1001efbc4: sub      w14, w12, #0xcf
0x1001efbc8: mul      w9, w9, w14
0x1001efbcc: eor      w9, w9, w13
0x1001efbd0: ldr      x9, [x10, w9, sxtw #3]
0x1001efbd4: mov      x17, #0xfa62
0x1001efbd8: braa     x9, x17
0x1001efbdc: add      w9, w12, #0x290
0x1001efbe0: add      x12, sp, #0x60
0x1001efbe4: mov      w13, #0xf73c
0x1001efbe8: movk     w13, #0x2a7d, lsl #16
0x1001efbec: orr      w13, w13, w12, lsl #1
0x1001efbf0: sub      w12, w13, w12
0x1001efbf4: mov      w13, #0x462
0x1001efbf8: movk     w13, #0xeac1, lsl #16
0x1001efbfc: add      w12, w12, w13
0x1001efc00: mov      w13, #0x8b70
0x1001efc04: movk     w13, #0x3ea2, lsl #16
0x1001efc08: eor      w12, w12, w13
0x1001efc0c: mov      w13, #0xb851
0x1001efc10: movk     w13, #0x6696, lsl #16
0x1001efc14: mul      w12, w12, w13
0x1001efc18: eor      w9, w9, w12
0x1001efc1c: mov      w13, #0xab75
0x1001efc20: movk     w13, #0xda8b, lsl #16
0x1001efc24: sub      w12, w13, w12
0x1001efc28: add      x13, sp, #0x14
0x1001efc2c: stp      w12, w9, [sp, #0xa8]
0x1001efc30: mov      x9, #0xf282
0x1001efc34: movk     x9, #0xa7a0, lsl #16
0x1001efc38: movk     x9, #0x67e3, lsl #32
0x1001efc3c: movk     x9, #0x2407, lsl #48
0x1001efc40: stp      x9, x25, [sp, #0x80]
0x1001efc44: add      x9, sp, #0x10  ; ptr 0x1003a3010
0x1001efc48: stp      x26, x9, [x8, #0x38]
0x1001efc4c: stp      x11, xzr, [sp, #0x60]
0x1001efc50: stp      x24, x13, [sp, #0x70]
0x1001efc54: adrp     x8, #0x100400000
0x1001efc58: ldr      x8, [x8, #0xac0]
0x1001efc5c: ldr      w9, [x23, #0xb20]
0x1001efc60: ldr      w11, [x22, #0xae0]
0x1001efc64: sub      w9, w11, w9
0x1001efc68: eor      w9, w9, w21
0x1001efc6c: mul      w9, w9, w20
0x1001efc70: adrp     x11, #0x1003a3000
0x1001efc74: add      x11, x11, #0xe80  ; ptr 0x1003a3e80
0x1001efc78: add      x11, x11, w9, uxtb
0x1001efc7c: ldrb     w11, [x11]
0x1001efc80: mov      w12, #0x26
0x1001efc84: eor      w11, w11, w12
0x1001efc88: adrp     x12, #0x1003a3000
0x1001efc8c: add      x12, x12, #0xf80  ; ptr 0x1003a3f80
0x1001efc90: ldrb     w11, [x12, w11, uxtw]
0x1001efc94: str      x8, [sp, #0x48]
0x1001efc98: eor      w8, w9, w11
0x1001efc9c: and      w8, w8, #0xff
0x1001efca0: add      w8, w8, #0x780
0x1001efca4: ldr      x8, [x10, w8, uxtw #3]
0x1001efca8: add      x0, sp, #0x60  ; ptr 0x10037d060
0x1001efcac: add      x1, sp, #0x48
0x1001efcb0: mov      x17, #0x8c0c
0x1001efcb4: blraa    x8, x17
0x1001efcb8: mov      x8, sp
0x1001efcbc: ldr      x9, [sp, #0x48]
0x1001efcc0: b        #0x1001efff8  ; -> 0x1001efff8
0x1001efcc4: mov      w11, #0xedb8
0x1001efcc8: movk     w11, #0xc208, lsl #16
0x1001efccc: mov      w14, #0x1043
0x1001efcd0: movk     w14, #0x3df7, lsl #16
0x1001efcd4: sub      w13, w10, w14
0x1001efcd8: sub      w13, w13, #0xe9
0x1001efcdc: mov      w15, #0xb7de
0x1001efce0: movk     w15, #0x4aa0, lsl #16
0x1001efce4: add      w15, w10, w15
0x1001efce8: mov      w16, #0x337f
0x1001efcec: movk     w16, #0x7768, lsl #16
0x1001efcf0: and      w15, w15, w16
0x1001efcf4: add      w10, w10, w11
0x1001efcf8: add      w10, w10, #0x268
0x1001efcfc: ldr      w16, [x12, #0x20]
0x1001efd00: ldr      x12, [x12, #8]
0x1001efd04: str      x12, [sp, #0x18]
0x1001efd08: stp      w9, w16, [sp, #0x10]
0x1001efd0c: add      w12, w13, w15
0x1001efd10: sub      w12, w12, #0x654
0x1001efd14: cmp      x25, #0
0x1001efd18: mov      w15, #-0xa427
0x1001efd1c: str      w15, [sp, #0xc]
0x1001efd20: ccmp     w16, w12, #4, ne
0x1001efd24: cset     w12, ne
0x1001efd28: orr      w12, w10, w12, lsl #1
0x1001efd2c: adrp     x10, #0x1003e3000
0x1001efd30: add      x10, x10, #0xfb0  ; ptr 0x1003e3fb0
0x1001efd34: ldr      x12, [x10, w12, sxtw #3]
0x1001efd38: mov      x17, #0x19ef
0x1001efd3c: braa     x12, x17
0x1001efd40: mov      w12, #0x112e
0x1001efd44: movk     w12, #0xbdff, lsl #16
0x1001efd48: add      w12, w13, w12
0x1001efd4c: mov      w15, #0xfffd
0x1001efd50: movk     w15, #0x7ff7, lsl #16
0x1001efd54: and      w12, w12, w15
0x1001efd58: cmp      x24, #0
0x1001efd5c: add      w14, w14, #0x5ce
0x1001efd60: eor      w14, w12, w14
0x1001efd64: ccmp     w9, w14, #4, ne
0x1001efd68: cset     w9, eq
0x1001efd6c: sub      w14, w13, #0x2ff
0x1001efd70: mul      w9, w9, w14
0x1001efd74: eor      w9, w9, w13
0x1001efd78: ldr      x9, [x10, w9, sxtw #3]
0x1001efd7c: mov      x17, #0x13b3
0x1001efd80: braa     x9, x17
0x1001efd84: add      w9, w12, w11
0x1001efd88: add      x11, sp, #0x60  ; ptr 0x1003a3060
0x1001efd8c: mov      w12, #0xec88
0x1001efd90: movk     w12, #0x3844, lsl #16
0x1001efd94: and      w12, w11, w12
0x1001efd98: lsl      w12, w12, #1
0x1001efd9c: sub      w11, w12, w11
0x1001efda0: mov      w12, #0x1371
0x1001efda4: movk     w12, #0xc7bb, lsl #16
0x1001efda8: add      w11, w11, w12
0x1001efdac: mov      w12, #0x639f
0x1001efdb0: movk     w12, #0xec27, lsl #16
0x1001efdb4: eor      w11, w11, w12
0x1001efdb8: mov      w12, #0xb851
0x1001efdbc: movk     w12, #0x6696, lsl #16
0x1001efdc0: mul      w11, w11, w12
0x1001efdc4: stp      x25, xzr, [sp, #0x60]
0x1001efdc8: eor      w9, w9, w11
0x1001efdcc: add      x12, sp, #0x14  ; ptr 0x1003a3014
0x1001efdd0: mov      w13, #0x339e
0x1001efdd4: movk     w13, #0xc58e, lsl #16
0x1001efdd8: sub      w11, w13, w11
0x1001efddc: stp      w11, w9, [sp, #0xa8]
0x1001efde0: mov      x9, #0xf282
0x1001efde4: movk     x9, #0xa7a0, lsl #16
0x1001efde8: movk     x9, #0x67e3, lsl #32
0x1001efdec: movk     x9, #0x2407, lsl #48
0x1001efdf0: stp      x9, x12, [sp, #0x80]
0x1001efdf4: add      x9, sp, #0x10  ; ptr 0x1003a3010
0x1001efdf8: stp      x9, xzr, [sp, #0x70]
0x1001efdfc: add      x9, sp, #0x18  ; ptr 0x1003a3018
0x1001efe00: stp      x9, x24, [x8, #0x38]
0x1001efe04: adrp     x8, #0x100400000
0x1001efe08: ldr      x8, [x8, #0xac0]
0x1001efe0c: ldr      w9, [x23, #0xb20]
0x1001efe10: ldr      w11, [x22, #0xae0]
0x1001efe14: eor      w9, w9, w21
0x1001efe18: eor      w9, w9, w11
0x1001efe1c: mul      w9, w9, w20
0x1001efe20: adrp     x11, #0x1003a3000
0x1001efe24: add      x11, x11, #0x880  ; ptr 0x1003a3880
0x1001efe28: add      x11, x11, w9, uxtb
0x1001efe2c: ldrb     w11, [x11]
0x1001efe30: mov      w12, #0xd9
0x1001efe34: eor      w11, w11, w12
0x1001efe38: adrp     x12, #0x1003a3000
0x1001efe3c: add      x12, x12, #0x980  ; ptr 0x1003a3980
0x1001efe40: ldrb     w11, [x12, w11, uxtw]
0x1001efe44: str      x8, [sp, #0x50]
0x1001efe48: eor      w8, w9, w11
0x1001efe4c: and      w8, w8, #0xff
0x1001efe50: add      w8, w8, #0x6f1
0x1001efe54: ldr      x8, [x10, w8, uxtw #3]
0x1001efe58: add      x0, sp, #0x60  ; ptr 0x10037d060
0x1001efe5c: add      x1, sp, #0x50
0x1001efe60: mov      x17, #0x8c0c
0x1001efe64: blraa    x8, x17
0x1001efe68: mov      x8, sp
0x1001efe6c: ldr      x9, [sp, #0x50]
0x1001efe70: b        #0x1001efff8  ; -> 0x1001efff8
0x1001efe74: mov      w11, #0x1043
0x1001efe78: movk     w11, #0x3df7, lsl #16
0x1001efe7c: sub      w11, w10, w11
0x1001efe80: mov      w13, #0xedb8
0x1001efe84: movk     w13, #0xc208, lsl #16
0x1001efe88: add      w14, w10, w13
0x1001efe8c: sub      w14, w14, #0xfe
0x1001efe90: ldr      w15, [x12, #0x20]
0x1001efe94: ldr      x12, [x12, #8]
0x1001efe98: str      x12, [sp, #0x18]
0x1001efe9c: stp      w9, w15, [sp, #0x10]
0x1001efea0: sub      w12, w13, #0x195
0x1001efea4: cmp      x25, #0
0x1001efea8: eor      w10, w10, w12
0x1001efeac: add      w10, w11, w10
0x1001efeb0: mov      w12, #-0xa427
0x1001efeb4: str      w12, [sp, #0xc]
0x1001efeb8: ccmp     w15, w10, #4, ne
0x1001efebc: cset     w10, ne
0x1001efec0: eor      w12, w14, w10, lsl #2
0x1001efec4: adrp     x10, #0x1003e3000
0x1001efec8: add      x10, x10, #0xfb0  ; ptr 0x1003e3fb0
0x1001efecc: ldr      x12, [x10, w12, sxtw #3]
0x1001efed0: mov      x17, #0xf212
0x1001efed4: braa     x12, x17
0x1001efed8: sub      w12, w11, #0x5ce
0x1001efedc: cmp      x24, #0
0x1001efee0: ccmp     w9, w12, #4, ne
0x1001efee4: cset     w9, eq
0x1001efee8: eor      w9, w11, w9
0x1001efeec: mov      w12, #1
0x1001efef0: bic      w9, w12, w9
0x1001efef4: mov      w12, #0x25