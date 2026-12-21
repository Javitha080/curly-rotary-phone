0x1002a85b0: mov      w8, #0x24b
0x1002a85b4: eor      w27, w20, w8
0x1002a85b8: mov      w8, #0x3d0
0x1002a85bc: adrp     x24, #0x100400000  ; page 0x100400000
0x1002a85c0: ldr      w9, [x24, #0xaf8]
0x1002a85c4: adrp     x25, #0x100400000  ; page 0x100400000
0x1002a85c8: ldr      w10, [x25, #0xae0]
0x1002a85cc: mov      x22, #0x365d
0x1002a85d0: movk     x22, #0x5bfd, lsl #16
0x1002a85d4: movk     x22, #0x8d9c, lsl #32
0x1002a85d8: movk     x22, #0xc9a, lsl #48
0x1002a85dc: eor      w9, w9, w22
0x1002a85e0: eor      w9, w9, w10
0x1002a85e4: mov      w21, #0x893d
0x1002a85e8: movk     w21, #0xda48, lsl #16
0x1002a85ec: mul      w9, w9, w21
0x1002a85f0: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a85f4: add      x10, x10, #0xa80  ; 0x1003a3a80
0x1002a85f8: add      x10, x10, w9, uxtb
0x1002a85fc: ldrb     w10, [x10]
0x1002a8600: mov      w11, #0xeb
0x1002a8604: eor      w10, w10, w11
0x1002a8608: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a860c: add      x11, x11, #0xb80  ; 0x1003a3b80
0x1002a8610: ldrb     w10, [x11, w10, uxtw]
0x1002a8614: eor      w19, w20, w8
0x1002a8618: eor      w8, w9, w10
0x1002a861c: and      w8, w8, #0xff
0x1002a8620: add      w8, w8, #0x77a
0x1002a8624: ldr      x8, [x12, w8, uxtw #3]
0x1002a8628: ldr      x26, [sp, #0x3a0]
0x1002a862c: mov      x0, x26
0x1002a8630: mov      x17, #0xe0b0
0x1002a8634: blraa    x8, x17
0x1002a8638: mov      w8, #0x14e8
0x1002a863c: movk     w8, #0x12cf, lsl #16
0x1002a8640: and      w8, w8, w0, lsl #1
0x1002a8644: mov      w9, #0x8a21
0x1002a8648: movk     w9, #0x967, lsl #16
0x1002a864c: add      w10, w27, w9
0x1002a8650: eor      w10, w10, w19
0x1002a8654: add      w10, w0, w10
0x1002a8658: sub      w8, w10, w8
0x1002a865c: adrp     x10, #0x1003fb000  ; page 0x1003fb000
0x1002a8660: ldr      x10, [x10, #0x1a0]  ; -> __mh_execute_header+0x19b
0x1002a8664: ldr      x0, [x10]
0x1002a8668: ldr      w10, [x24, #0xaf8]
0x1002a866c: ldr      w11, [x25, #0xae0]
0x1002a8670: add      w10, w11, w10
0x1002a8674: eor      w10, w10, w22
0x1002a8678: mul      w10, w10, w21
0x1002a867c: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a8680: add      x11, x11, #0x480  ; 0x1003a3480
0x1002a8684: add      x11, x11, w10, uxtb
0x1002a8688: ldrb     w11, [x11]
0x1002a868c: mov      w22, #0x56
0x1002a8690: eor      w11, w11, w22
0x1002a8694: adrp     x12, #0x1003a3000  ; page 0x1003a3000
0x1002a8698: add      x12, x12, #0x580  ; 0x1003a3580
0x1002a869c: ldrb     w11, [x12, w11, uxtw]
0x1002a86a0: add      x9, x9, #0x53
0x1002a86a4: eor      w10, w10, w11
0x1002a86a8: and      w10, w10, #0xff
0x1002a86ac: add      w10, w10, #0x6f0
0x1002a86b0: adrp     x11, #0x1003e3000  ; page 0x1003e3000
0x1002a86b4: add      x11, x11, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a86b8: ldr      x10, [x11, w10, uxtw #3]
0x1002a86bc: eor      x2, x8, x9
0x1002a86c0: mov      x1, x26
0x1002a86c4: mov      w3, #0
0x1002a86c8: mov      x17, #0x61ba
0x1002a86cc: blraa    x10, x17
0x1002a86d0: adrp     x12, #0x1003e3000  ; page 0x1003e3000
0x1002a86d4: add      x12, x12, #0xfb0  ; ___block_literal_global.184+0x528
0x1002a86d8: mov      w25, #0
0x1002a86dc: cmp      x0, #0
0x1002a86e0: cset     w8, ne
0x1002a86e4: mov      w9, #0x19
0x1002a86e8: mul      w8, w8, w9
0x1002a86ec: eor      w8, w8, w20
0x1002a86f0: ldr      x8, [x12, w8, sxtw #3]
0x1002a86f4: mov      x17, #0x1c03
0x1002a86f8: braa     x8, x17
0x1002a86fc: mov      w8, #0x4c0
0x1002a8700: eor      w8, w27, w8
0x1002a8704: add      w8, w8, w8, lsl #3
0x1002a8708: lsl      w19, w8, #2
0x1002a870c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002a8710: ldr      x8, [x8, #0x1c8]  ; -> c@"__objc_methlist"
0x1002a8714: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002a8718: ldr      x9, [x9, #0x1b0]  ; -> __mh_execute_header+0x19d
0x1002a871c: ldr      x1, [x8]
0x1002a8720: adrp     x26, #0x100400000  ; page 0x100400000
0x1002a8724: ldr      w8, [x26, #0xaf8]
0x1002a8728: adrp     x27, #0x100400000  ; page 0x100400000
0x1002a872c: ldr      w10, [x27, #0xae0]
0x1002a8730: sub      w8, w10, w8
0x1002a8734: mov      x24, #0x365d
0x1002a8738: movk     x24, #0x5bfd, lsl #16
0x1002a873c: movk     x24, #0x8d9c, lsl #32
0x1002a8740: movk     x24, #0xc9a, lsl #48
0x1002a8744: eor      w8, w8, w24
0x1002a8748: mov      w21, #0x893d
0x1002a874c: movk     w21, #0xda48, lsl #16
0x1002a8750: mul      w8, w8, w21
0x1002a8754: add      x10, x28, w8, uxtb
0x1002a8758: ldrb     w10, [x10]
0x1002a875c: mov      w11, #0x17
0x1002a8760: eor      w10, w10, w11
0x1002a8764: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a8768: add      x11, x11, #0xd80  ; 0x1003a3d80
0x1002a876c: ldrb     w10, [x11, w10, uxtw]
0x1002a8770: ldr      x2, [x9]
0x1002a8774: eor      w8, w8, w10
0x1002a8778: and      w8, w8, #0xff
0x1002a877c: add      w8, w8, #0x73c
0x1002a8780: ldr      x8, [x12, w8, uxtw #3]
0x1002a8784: mov      x25, x0
0x1002a8788: mov      x3, #0
0x1002a878c: mov      x17, #0x223f
0x1002a8790: blraa    x8, x17
0x1002a8794: eor      w8, w0, #0xfffffffd
0x1002a8798: lsl      w9, w0, #1
0x1002a879c: and      w9, w9, #0xfffffffb
0x1002a87a0: add      w20, w9, w8
0x1002a87a4: sub      w8, w19, #0x7f
0x1002a87a8: ldr      w9, [x26, #0xaf8]
0x1002a87ac: ldr      w10, [x27, #0xae0]
0x1002a87b0: add      w9, w10, w9
0x1002a87b4: eor      w9, w9, w24
0x1002a87b8: mul      w9, w9, w21
0x1002a87bc: adrp     x10, #0x1003a3000  ; page 0x1003a3000
0x1002a87c0: add      x10, x10, #0x480  ; 0x1003a3480
0x1002a87c4: add      x10, x10, w9, uxtb
0x1002a87c8: ldrb     w10, [x10]
0x1002a87cc: eor      w10, w10, w22
0x1002a87d0: adrp     x11, #0x1003a3000  ; page 0x1003a3000
0x1002a87d4: add      x11, x11, #0x580  ; 0x1003a3580
0x1002a87d8: ldrb     w10, [x11, w10, uxtw]
0x1002a87dc: and      w22, w8, #0xff