# ingest continuation 0x1001efcc4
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
0x1001efd3c: braa     x12, x17  ; *** PAC ***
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
0x1001efd80: braa     x9, x17  ; *** PAC ***
0x1001efd84: add      w9, w12, w11
0x1001efd88: add      x11, sp, #0x60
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
0x1001efdcc: add      x12, sp, #0x14
0x1001efdd0: mov      w13, #0x339e
0x1001efdd4: movk     w13, #0xc58e, lsl #16
0x1001efdd8: sub      w11, w13, w11
0x1001efddc: stp      w11, w9, [sp, #0xa8]
0x1001efde0: mov      x9, #0xf282
0x1001efde4: movk     x9, #0xa7a0, lsl #16
0x1001efde8: movk     x9, #0x67e3, lsl #32
0x1001efdec: movk     x9, #0x2407, lsl #48
0x1001efdf0: stp      x9, x12, [sp, #0x80]
0x1001efdf4: add      x9, sp, #0x10
0x1001efdf8: stp      x9, xzr, [sp, #0x70]
0x1001efdfc: add      x9, sp, #0x18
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
0x1001efe58: add      x0, sp, #0x60
0x1001efe5c: add      x1, sp, #0x50
0x1001efe60: mov      x17, #0x8c0c
0x1001efe64: blraa    x8, x17  ; *** PAC ***
0x1001efe68: mov      x8, sp
0x1001efe6c: ldr      x9, [sp, #0x50]
0x1001efe70: b        #0x1001efff8  ; -> 0x1001efff8
0x1001efe74: mov      w11, #0x1043
0x1001efe78: movk     w11, #0x3df7, lsl #16

# -42928 producer 0x100280048 ctx
0x100280000: mov      w8, #0x10000
0x100280004: csel     w8, w8, wzr, lo
0x100280008: ldr      w9, [sp, #0x570]
0x10028000c: orr      w8, w9, w8
0x100280010: mov      w9, #0x3a41
0x100280014: movk     w9, #0x2436, lsl #16
0x100280018: add      w8, w8, w9
0x10028001c: str      w8, [x23, #0x48]
0x100280020: str      x21, [x23, #0x30]
0x100280024: ldr      w8, [sp, #0x560]
0x100280028: str      w8, [x23, #0x38]
0x10028002c: ldr      x8, [sp, #0x6a8]
0x100280030: mov      w9, #0xb60c
0x100280034: movk     w9, #0x7923, lsl #16
0x100280038: str      w9, [x8]
0x10028003c: ldr      w8, [sp, #0x580]
0x100280040: str      w8, [x23, #4]
0x100280044: b        #0x10026eb88  ; -> 0x10026eb88
0x100280048: mov      w26, #-0xa7b1
0x10028004c: ldr      x23, [sp, #0x870]
0x100280050: b        #0x100280058  ; -> 0x100280058
0x100280054: mov      w26, #-0xa42c
0x100280058: ldr      x8, [sp, #0x6a8]
0x10028005c: mov      w9, #0xb60c
0x100280060: movk     w9, #0x7923, lsl #16
0x100280064: str      w9, [x8]
0x100280068: ldr      w8, [sp, #0x580]
0x10028006c: str      w8, [x23, #4]
0x100280070: ldr      x21, [sp, #0xa10]
0x100280074: ldr      x8, [sp, #0x968]
0x100280078: str      x8, [sp, #0x568]
0x10028007c: adrp     x8, #0x100400000
0x100280080: ldr      w8, [x8, #0xae8]
0x100280084: adrp     x9, #0x100400000
0x100280088: ldr      w9, [x9, #0xae0]
0x10028008c: add      w8, w9, w8
0x100280090: mov      x9, #0x365d
0x100280094: movk     x9, #0x5bfd, lsl #16
0x100280098: movk     x9, #0x8d9c, lsl #32
0x10028009c: movk     x9, #0xc9a, lsl #48

# -42901 producer 0x10026c9e4 ctx
0x10026c9a0: add      x0, x0, #0x147
0x10026c9a4: mov      x17, #0xcb87
0x10026c9a8: blraa    x8, x17  ; *** PAC ***
0x10026c9ac: mov      w8, #0xcbe5
0x10026c9b0: movk     w8, #0x678b, lsl #16
0x10026c9b4: add      w8, w8, #0x3f1
0x10026c9b8: eor      w9, w0, w8
0x10026c9bc: mov      w10, #0x9fac
0x10026c9c0: movk     w10, #0xcf17, lsl #16
0x10026c9c4: and      w10, w10, w0, lsl #1
0x10026c9c8: add      w9, w10, w9
0x10026c9cc: cmp      w9, w8
0x10026c9d0: cset     w8, eq
0x10026c9d4: sub      w9, w20, #0x3b7
0x10026c9d8: mul      w8, w8, w9
0x10026c9dc: eor      w8, w8, w24
0x10026c9e0: ldr      x8, [x26, w8, sxtw #3]
0x10026c9e4: mov      w0, #-0xa796
0x10026c9e8: mov      x17, #0x2729
0x10026c9ec: braa     x8, x17  ; *** PAC ***
0x10026c9f0: sub      w24, w20, #0x116
0x10026c9f4: adrp     x8, #0x100400000
0x10026c9f8: ldr      w8, [x8, #0xae8]
0x10026c9fc: adrp     x9, #0x100400000
0x10026ca00: ldr      w9, [x9, #0xae0]
0x10026ca04: sub      w8, w9, w8
0x10026ca08: mov      x9, #0x365d
0x10026ca0c: movk     x9, #0x5bfd, lsl #16