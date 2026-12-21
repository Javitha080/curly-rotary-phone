# verify-fn call-site targets (table 0x1003e3fb0)
## site C -> 0x1001a7e88  [PAC-HEAD]
    0x1001a7e88: pacibsp  
    0x1001a7e8c: sub      sp, sp, #0x90
    0x1001a7e90: stp      x20, x19, [sp, #0x70]
    0x1001a7e94: stp      x29, x30, [sp, #0x80]
    0x1001a7e98: add      x29, sp, #0x80
    0x1001a7e9c: mov      x19, x0
    0x1001a7ea0: adrp     x8, #0x1003fb000
    0x1001a7ea4: ldr      x8, [x8, #0x4a8]
    0x1001a7ea8: ldr      x8, [x8]
    0x1001a7eac: stur     x8, [x29, #-0x18]
    0x1001a7eb0: mov      x9, #0x365d
    0x1001a7eb4: movk     x9, #0x5bfd, lsl #16
    0x1001a7eb8: movk     x9, #0x8d9c, lsl #32
    0x1001a7ebc: movk     x9, #0xc9a, lsl #48
    0x1001a7ec0: mov      w8, #0x893d
    0x1001a7ec4: movk     w8, #0xda48, lsl #16
    0x1001a7ec8: adrp     x10, #0x100400000
    0x1001a7ecc: ldr      x12, [x10, #0xb48]
    0x1001a7ed0: adrp     x11, #0x100400000
    0x1001a7ed4: ldr      x13, [x11, #0xae0]
    0x1001a7ed8: sub      x12, x13, x12
    0x1001a7edc: add      x13, sp, #0x10
    0x1001a7ee0: add      x12, x12, x13
    0x1001a7ee4: sub      x13, x12, x9
    0x1001a7ee8: mul      x13, x13, x8
    0x1001a7eec: eor      x12, x12, x9
    0x1001a7ef0: mul      x12, x12, x8
    0x1001a7ef4: str      x13, [x10, #0xb48]
    0x1001a7ef8: str      x12, [x11, #0xae0]
    0x1001a7efc: mov      w12, #0x7ea8
    0x1001a7f00: movk     w12, #0x2d6f, lsl #16
    0x1001a7f04: orr      w12, w19, w12
    0x1001a7f08: mov      x13, #0x8157
    0x1001a7f0c: movk     x13, #0xd290, lsl #16
    0x1001a7f10: movk     x13, #0x5f86, lsl #32
    0x1001a7f14: movk     x13, #0x223c, lsl #48
    0x1001a7f18: orr      w14, w19, w13
    0x1001a7f1c: sub      w13, w13, w14
    0x1001a7f20: add      w12, w13, w12
    0x1001a7f24: mov      w13, #0xc555
    0x1001a7f28: movk     w13, #0x93b1, lsl #16
    0x1001a7f2c: eor      w12, w12, w13
    0x1001a7f30: mov      w13, #0x87eb
    0x1001a7f34: movk     w13, #0x1b72, lsl #16
    0x1001a7f38: mul      w12, w12, w13
    0x1001a7f3c: ldr      w13, [x0, #0x10]
    0x1001a7f40: sub      w16, w13, w12
    0x1001a7f44: ldr      x15, [x0, #8]
    0x1001a7f48: ldp      x14, x13, [x0, #0x18]
    0x1001a7f4c: ldr      w17, [x0, #4]
    0x1001a7f50: sub      w12, w17, w12
    0x1001a7f54: str      w12, [sp, #4]
    0x1001a7f58: cmp      x15, #0
    0x1001a7f5c: ccmp     x14, #0, #4, ne
    0x1001a7f60: ccmp     x13, #0, #4, ne
    0x1001a7f64: cset     w12, ne
    0x1001a7f68: mov      w17, #0x39
    0x1001a7f6c: mul      w12, w12, w17
    0x1001a7f70: eor      w17, w12, w16
    0x1001a7f74: adrp     x12, #0x1003e3000
    0x1001a7f78: add      x12, x12, #0xfb0  ; ptr 0x1003e3fb0
    0x1001a7f7c: ldr      x0, [x12, w17, sxtw #3]
    0x1001a7f80: mov      x17, #0x94f
    0x1001a7f84: braa     x0, x17
## site D -> 0x1002868ac  [PAC-HEAD]
    0x1002868ac: pacibsp  
    0x1002868b0: stp      x22, x21, [sp, #-0x30]!
    0x1002868b4: stp      x20, x19, [sp, #0x10]
    0x1002868b8: stp      x29, x30, [sp, #0x20]
    0x1002868bc: add      x29, sp, #0x20
    0x1002868c0: sub      sp, sp, #0x10
    0x1002868c4: mov      x19, x1
    0x1002868c8: adrp     x12, #0x100400000
    0x1002868cc: ldr      x8, [x12, #0xb40]
    0x1002868d0: adrp     x13, #0x100400000
    0x1002868d4: ldr      x9, [x13, #0xae0]
    0x1002868d8: sub      x8, x9, x8
    0x1002868dc: sub      x9, x29, #0x28
    0x1002868e0: add      x8, x8, x9
    0x1002868e4: mov      x14, #0x365d
    0x1002868e8: movk     x14, #0x5bfd, lsl #16
    0x1002868ec: movk     x14, #0x8d9c, lsl #32
    0x1002868f0: movk     x14, #0xc9a, lsl #48
    0x1002868f4: sub      x9, x8, x14
    0x1002868f8: mov      w15, #0x893d
    0x1002868fc: movk     w15, #0xda48, lsl #16
    0x100286900: mul      x9, x9, x15
    0x100286904: eor      x8, x8, x14
    0x100286908: mul      x8, x8, x15
    0x10028690c: str      x9, [x12, #0xb40]
    0x100286910: str      x8, [x13, #0xae0]
    0x100286914: ldr      x21, [x1]
    0x100286918: mov      w8, #0x2ecd
    0x10028691c: mov      x9, #1
    0x100286920: madd     x8, x21, x8, x9
    0x100286924: adrp     x9, #0x100400000
    0x100286928: str      x8, [x9, #0xac0]
    0x10028692c: lsr      x8, x8, #0x38
    0x100286930: and      x8, x8, #0xf0
    0x100286934: add      x8, x8, #0x10
    0x100286938: mov      x9, x8
    0x10028693c: adrp     x17, #0x1003fb000
    0x100286940: add      x17, x17, #0x558  ; ptr 0x1003fb558
    0x100286944: ldr      x16, [x17]
    0x100286948: blraa    x16, x17
    0x10028694c: mov      x9, sp
    0x100286950: sub      x20, x9, x8
    0x100286954: mov      sp, x20
    0x100286958: sub      x8, x21, #0x70
    0x10028695c: str      x8, [x20]
    0x100286960: ldr      w8, [x12, #0xb40]
    0x100286964: ldr      w9, [x13, #0xae0]
    0x100286968: eor      w8, w8, w14
    0x10028696c: eor      w8, w8, w9
    0x100286970: mul      w8, w8, w15
    0x100286974: adrp     x9, #0x1003a3000
    0x100286978: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x10028697c: add      x9, x9, w8, uxtb
    0x100286980: ldrb     w9, [x9]
    0x100286984: mov      w10, #0xeb
    0x100286988: eor      w9, w9, w10
    0x10028698c: adrp     x10, #0x1003a3000
    0x100286990: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x100286994: ldrb     w9, [x10, w9, uxtw]
    0x100286998: eor      w8, w8, w9
    0x10028699c: and      w8, w8, #0xff
    0x1002869a0: add      w8, w8, #0x7ca
    0x1002869a4: adrp     x9, #0x1003e3000
    0x1002869a8: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0
## site E -> 0x1002868ac  [PAC-HEAD]
    0x1002868ac: pacibsp  
    0x1002868b0: stp      x22, x21, [sp, #-0x30]!
    0x1002868b4: stp      x20, x19, [sp, #0x10]
    0x1002868b8: stp      x29, x30, [sp, #0x20]
    0x1002868bc: add      x29, sp, #0x20
    0x1002868c0: sub      sp, sp, #0x10
    0x1002868c4: mov      x19, x1
    0x1002868c8: adrp     x12, #0x100400000
    0x1002868cc: ldr      x8, [x12, #0xb40]
    0x1002868d0: adrp     x13, #0x100400000
    0x1002868d4: ldr      x9, [x13, #0xae0]
    0x1002868d8: sub      x8, x9, x8
    0x1002868dc: sub      x9, x29, #0x28
    0x1002868e0: add      x8, x8, x9
    0x1002868e4: mov      x14, #0x365d
    0x1002868e8: movk     x14, #0x5bfd, lsl #16
    0x1002868ec: movk     x14, #0x8d9c, lsl #32
    0x1002868f0: movk     x14, #0xc9a, lsl #48
    0x1002868f4: sub      x9, x8, x14
    0x1002868f8: mov      w15, #0x893d
    0x1002868fc: movk     w15, #0xda48, lsl #16
    0x100286900: mul      x9, x9, x15
    0x100286904: eor      x8, x8, x14
    0x100286908: mul      x8, x8, x15
    0x10028690c: str      x9, [x12, #0xb40]
    0x100286910: str      x8, [x13, #0xae0]
    0x100286914: ldr      x21, [x1]
    0x100286918: mov      w8, #0x2ecd
    0x10028691c: mov      x9, #1
    0x100286920: madd     x8, x21, x8, x9
    0x100286924: adrp     x9, #0x100400000
    0x100286928: str      x8, [x9, #0xac0]
    0x10028692c: lsr      x8, x8, #0x38
    0x100286930: and      x8, x8, #0xf0
    0x100286934: add      x8, x8, #0x10
    0x100286938: mov      x9, x8
    0x10028693c: adrp     x17, #0x1003fb000
    0x100286940: add      x17, x17, #0x558  ; ptr 0x1003fb558
    0x100286944: ldr      x16, [x17]
    0x100286948: blraa    x16, x17
    0x10028694c: mov      x9, sp
    0x100286950: sub      x20, x9, x8
    0x100286954: mov      sp, x20
    0x100286958: sub      x8, x21, #0x70
    0x10028695c: str      x8, [x20]
    0x100286960: ldr      w8, [x12, #0xb40]
    0x100286964: ldr      w9, [x13, #0xae0]
    0x100286968: eor      w8, w8, w14
    0x10028696c: eor      w8, w8, w9
    0x100286970: mul      w8, w8, w15
    0x100286974: adrp     x9, #0x1003a3000
    0x100286978: add      x9, x9, #0xa80  ; ptr 0x1003a3a80
    0x10028697c: add      x9, x9, w8, uxtb
    0x100286980: ldrb     w9, [x9]
    0x100286984: mov      w10, #0xeb
    0x100286988: eor      w9, w9, w10
    0x10028698c: adrp     x10, #0x1003a3000
    0x100286990: add      x10, x10, #0xb80  ; ptr 0x1003a3b80
    0x100286994: ldrb     w9, [x10, w9, uxtw]
    0x100286998: eor      w8, w8, w9
    0x10028699c: and      w8, w8, #0xff
    0x1002869a0: add      w8, w8, #0x7ca
    0x1002869a4: adrp     x9, #0x1003e3000
    0x1002869a8: add      x9, x9, #0xfb0  ; ptr 0x1003e3fb0