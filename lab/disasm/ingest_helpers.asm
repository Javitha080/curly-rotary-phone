# ingest helpers
## helper 0x100346034 @ 0x100346034
0x100346034: ldr      x2, [x0, #8]
0x100346038: ldr      x8, [x1, #8]
0x10034603c: cmp      x2, x8
0x100346040: b.ls     #0x10034604c
0x100346044: mov      w0, #-1
0x100346048: ret      
0x10034604c: ldr      x8, [x1]
0x100346050: ldr      x1, [x0]
0x100346054: mov      x0, x8
0x100346058: b        #0x10034ee8c  ; -> 0x10034ee8c
0x10034605c: pacibsp  
0x100346060: sub      sp, sp, #0x40
0x100346064: stp      x20, x19, [sp, #0x20]
0x100346068: stp      x29, x30, [sp, #0x30]
0x10034606c: add      x29, sp, #0x30
0x100346070: adrp     x8, #0x1003fb000
0x100346074: ldr      x8, [x8, #0x4a8]
0x100346078: ldr      x8, [x8]
0x10034607c: str      x8, [sp, #0x18]
0x100346080: str      xzr, [sp, #0x10]
0x100346084: ldp      x9, x8, [x0]
0x100346088: cmp      x9, x8
0x10034608c: b.hi     #0x100346170
0x100346090: mov      x20, x1
0x100346094: mov      x19, x0
0x100346098: stp      x9, x8, [sp]
0x10034609c: mov      x0, sp
0x1003460a0: add      x2, sp, #0x10
0x1003460a4: mov      w1, #0x17
0x1003460a8: bl       #0x10034e92c  ; -> 0x10034e92c
0x1003460ac: tbz      w0, #0, #0x1003460c4
0x1003460b0: ldr      x8, [sp, #0x10]
0x1003460b4: cmp      x8, #0xd
0x1003460b8: b.eq     #0x1003460fc  ; -> 0x1003460fc
0x1003460bc: mov      w0, #0
0x1003460c0: b        #0x100346148  ; -> 0x100346148
0x1003460c4: ldp      x9, x8, [x19]
0x1003460c8: cmp      x9, x8
0x1003460cc: b.hi     #0x100346170
0x1003460d0: stp      x9, x8, [sp]
0x1003460d4: mov      x0, sp
0x1003460d8: add      x2, sp, #0x10
0x1003460dc: mov      w1, #0x18
0x1003460e0: bl       #0x10034e92c  ; -> 0x10034e92c
0x1003460e4: mov      x8, x0
0x1003460e8: mov      w0, #0
0x1003460ec: cbz      w8, #0x100346148  ; -> 0x100346148
0x1003460f0: ldr      x8, [sp, #0x10]
0x1003460f4: cmp      x8, #0xf
0x1003460f8: b.ne     #0x100346148  ; -> 0x100346148
0x1003460fc: ldr      x9, [sp]
0x100346100: cbz      x20, #0x10034611c  ; -> 0x10034611c
0x100346104: ldr      x10, [sp, #8]
0x100346108: subs     x10, x10, x9
0x10034610c: b.lo     #0x100346170  ; -> 0x100346170
0x100346110: cmp      x8, x10
0x100346114: b.hi     #0x100346170
0x100346118: stp      x9, x8, [x20]
0x10034611c: cmn      x9, x8
0x100346120: b.hs     #0x100346178  ; -> 0x100346178
0x100346124: add      x8, x9, x8
0x100346128: ldr      x9, [x19, #8]
0x10034612c: cmp      x8, x9
0x100346130: b.hi     #0x100346170
0x100346134: ldr      x9, [x19]
0x100346138: cmp      x9, x8
0x10034613c: b.hi     #0x100346170
0x100346140: str      x8, [x19]
0x100346144: mov      w0, #1
0x100346148: ldr      x8, [sp, #0x18]
0x10034614c: adrp     x9, #0x1003fb000
0x100346150: ldr      x9, [x9, #0x4a8]
0x100346154: ldr      x9, [x9]
0x100346158: cmp      x9, x8
0x10034615c: b.ne     #0x100346174  ; -> 0x100346174
0x100346160: ldp      x29, x30, [sp, #0x30]
0x100346164: ldp      x20, x19, [sp, #0x20]
0x100346168: add      sp, sp, #0x40
0x10034616c: retab    
0x100346170: brk      #0x5519
## helper 0x100346014 @ 0x100346014
0x100346014: ldr      x8, [x0, #8]
0x100346018: cmp      x8, x2
0x10034601c: b.ne     #0x100346028  ; -> 0x100346028
0x100346020: ldr      x0, [x0]
0x100346024: b        #0x10034ee8c  ; -> 0x10034ee8c
0x100346028: mov      w8, #-1
0x10034602c: cneg     w0, w8, ls
0x100346030: ret      
0x100346034: ldr      x2, [x0, #8]
0x100346038: ldr      x8, [x1, #8]
0x10034603c: cmp      x2, x8
0x100346040: b.ls     #0x10034604c
0x100346044: mov      w0, #-1
0x100346048: ret      
0x10034604c: ldr      x8, [x1]
0x100346050: ldr      x1, [x0]
0x100346054: mov      x0, x8
0x100346058: b        #0x10034ee8c  ; -> 0x10034ee8c
0x10034605c: pacibsp  
0x100346060: sub      sp, sp, #0x40
0x100346064: stp      x20, x19, [sp, #0x20]
0x100346068: stp      x29, x30, [sp, #0x30]
0x10034606c: add      x29, sp, #0x30
0x100346070: adrp     x8, #0x1003fb000
0x100346074: ldr      x8, [x8, #0x4a8]
0x100346078: ldr      x8, [x8]
0x10034607c: str      x8, [sp, #0x18]
0x100346080: str      xzr, [sp, #0x10]
0x100346084: ldp      x9, x8, [x0]
0x100346088: cmp      x9, x8
0x10034608c: b.hi     #0x100346170
0x100346090: mov      x20, x1
0x100346094: mov      x19, x0
0x100346098: stp      x9, x8, [sp]
0x10034609c: mov      x0, sp
0x1003460a0: add      x2, sp, #0x10
0x1003460a4: mov      w1, #0x17
0x1003460a8: bl       #0x10034e92c  ; -> 0x10034e92c
0x1003460ac: tbz      w0, #0, #0x1003460c4
0x1003460b0: ldr      x8, [sp, #0x10]
0x1003460b4: cmp      x8, #0xd
0x1003460b8: b.eq     #0x1003460fc  ; -> 0x1003460fc
0x1003460bc: mov      w0, #0
0x1003460c0: b        #0x100346148  ; -> 0x100346148
0x1003460c4: ldp      x9, x8, [x19]
0x1003460c8: cmp      x9, x8
0x1003460cc: b.hi     #0x100346170
0x1003460d0: stp      x9, x8, [sp]
0x1003460d4: mov      x0, sp
0x1003460d8: add      x2, sp, #0x10
0x1003460dc: mov      w1, #0x18
0x1003460e0: bl       #0x10034e92c  ; -> 0x10034e92c
0x1003460e4: mov      x8, x0
0x1003460e8: mov      w0, #0
0x1003460ec: cbz      w8, #0x100346148  ; -> 0x100346148
0x1003460f0: ldr      x8, [sp, #0x10]
0x1003460f4: cmp      x8, #0xf
0x1003460f8: b.ne     #0x100346148  ; -> 0x100346148
0x1003460fc: ldr      x9, [sp]
0x100346100: cbz      x20, #0x10034611c  ; -> 0x10034611c
0x100346104: ldr      x10, [sp, #8]
0x100346108: subs     x10, x10, x9
0x10034610c: b.lo     #0x100346170  ; -> 0x100346170
0x100346110: cmp      x8, x10
0x100346114: b.hi     #0x100346170
0x100346118: stp      x9, x8, [x20]
0x10034611c: cmn      x9, x8
0x100346120: b.hs     #0x100346178  ; -> 0x100346178
0x100346124: add      x8, x9, x8
0x100346128: ldr      x9, [x19, #8]
0x10034612c: cmp      x8, x9
0x100346130: b.hi     #0x100346170
0x100346134: ldr      x9, [x19]
0x100346138: cmp      x9, x8
0x10034613c: b.hi     #0x100346170
0x100346140: str      x8, [x19]
0x100346144: mov      w0, #1
0x100346148: ldr      x8, [sp, #0x18]
0x10034614c: adrp     x9, #0x1003fb000
0x100346150: ldr      x9, [x9, #0x4a8]
## helper 0x100348b64 @ 0x100348b64
0x100348b64: pacibsp  
0x100348b68: sub      sp, sp, #0x80
0x100348b6c: stp      x22, x21, [sp, #0x50]
0x100348b70: stp      x20, x19, [sp, #0x60]
0x100348b74: stp      x29, x30, [sp, #0x70]
0x100348b78: add      x29, sp, #0x70
0x100348b7c: adrp     x8, #0x1003fb000
0x100348b80: ldr      x8, [x8, #0x4a8]
0x100348b84: ldr      x8, [x8]
0x100348b88: stur     x8, [x29, #-0x28]
0x100348b8c: ldp      x8, x9, [x0]
0x100348b90: stur     x9, [x29, #-0x30]
0x100348b94: cmn      x8, x9
0x100348b98: b.hs     #0x100348e74  ; -> 0x100348e74
0x100348b9c: add      x9, x8, x9
0x100348ba0: cmp      x8, x9
0x100348ba4: b.hi     #0x100348e28
0x100348ba8: mov      x19, x1
0x100348bac: stp      x8, x9, [sp, #0x30]
0x100348bb0: stp      xzr, xzr, [x1]
0x100348bb4: add      x10, x1, #0x10
0x100348bb8: cmp      x1, x10
0x100348bbc: b.hi     #0x100348e28
0x100348bc0: cmp      x8, x9
0x100348bc4: b.hs     #0x100348db4  ; -> 0x100348db4
0x100348bc8: mov      x21, #0x10
0x100348bcc: movk     x21, #0x2000, lsl #48
0x100348bd0: add      x0, sp, #0x30
0x100348bd4: add      x1, x21, #1
0x100348bd8: sub      x2, x29, #0x30
0x100348bdc: bl       #0x10034e92c  ; -> 0x10034e92c
0x100348be0: cbz      w0, #0x100348e2c  ; -> 0x100348e2c
0x100348be4: ldur     x9, [x29, #-0x30]
0x100348be8: cbz      x9, #0x100348e2c  ; -> 0x100348e2c
0x100348bec: ldr      x8, [sp, #0x30]
0x100348bf0: cmn      x8, x9
0x100348bf4: b.hs     #0x100348e74  ; -> 0x100348e74
0x100348bf8: add      x9, x8, x9
0x100348bfc: ldr      x10, [sp, #0x38]
0x100348c00: cmp      x8, x9
0x100348c04: ccmp     x9, x10, #2, ls
0x100348c08: b.hi     #0x100348e28
0x100348c0c: stp      x8, x9, [sp, #0x20]
0x100348c10: cmp      x8, x9
0x100348c14: b.hs     #0x100348d88  ; -> 0x100348d88
0x100348c18: add      x0, sp, #0x20
0x100348c1c: sub      x2, x29, #0x30
0x100348c20: mov      x1, #0x10
0x100348c24: movk     x1, #0x2000, lsl #48
0x100348c28: bl       #0x10034e92c  ; -> 0x10034e92c
0x100348c2c: cbz      w0, #0x100348e3c  ; -> 0x100348e3c
0x100348c30: ldr      x8, [sp, #0x20]
0x100348c34: ldur     x9, [x29, #-0x30]
0x100348c38: cmn      x8, x9
0x100348c3c: b.hs     #0x100348e74  ; -> 0x100348e74
0x100348c40: add      x9, x8, x9
0x100348c44: ldr      x10, [sp, #0x28]
0x100348c48: cmp      x8, x9
0x100348c4c: ccmp     x9, x10, #2, ls
0x100348c50: b.hi     #0x100348e28
0x100348c54: stp      x8, x9, [sp, #0x10]
0x100348c58: add      x0, sp, #0x10
0x100348c5c: sub      x2, x29, #0x30
0x100348c60: mov      w1, #6
0x100348c64: bl       #0x10034e92c  ; -> 0x10034e92c
0x100348c68: cbz      w0, #0x100348e4c  ; -> 0x100348e4c
0x100348c6c: ldp      x9, x8, [sp, #0x10]
0x100348c70: cmp      x9, x8
0x100348c74: b.hi     #0x100348e28
0x100348c78: ldur     x11, [x29, #-0x30]
0x100348c7c: sub      x10, x8, x9
0x100348c80: cmp      x11, x10
0x100348c84: b.hi     #0x100348e28
0x100348c88: cmn      x9, x11
0x100348c8c: b.hs     #0x100348e74  ; -> 0x100348e74
0x100348c90: add      x10, x9, x11
0x100348c94: cmp      x10, x8
0x100348c98: b.hi     #0x100348e28
0x100348c9c: cmp      x9, x10
0x100348ca0: b.hi     #0x100348e28
0x100348ca4: str      x10, [sp, #0x10]
0x100348ca8: cmp      x11, #3
0x100348cac: b.ne     #0x100348d68  ; -> 0x100348d68
0x100348cb0: ldrh     w11, [x9]
0x100348cb4: ldrb     w9, [x9, #2]
0x100348cb8: cmp      w11, #0x455
0x100348cbc: ccmp     w9, #3, #0, eq
0x100348cc0: b.ne     #0x100348d68  ; -> 0x100348d68
0x100348cc4: mov      w20, #5
0x100348cc8: movk     w20, #0xb, lsl #16
0x100348ccc: stp      x10, x8, [sp]
0x100348cd0: mov      x0, sp
0x100348cd4: sub      x2, x29, #0x30
0x100348cd8: mov      w1, #0xc
0x100348cdc: bl       #0x10034e92c  ; -> 0x10034e92c
0x100348ce0: tbnz     w0, #0, #0x100348d2c
0x100348ce4: ldp      x9, x8, [sp, #0x10]
0x100348ce8: cmp      x9, x8
0x100348cec: b.hi     #0x100348e28
0x100348cf0: stp      x9, x8, [sp]
0x100348cf4: mov      x0, sp
0x100348cf8: sub      x2, x29, #0x30
0x100348cfc: mov      w1, #0x13
0x100348d00: bl       #0x10034e92c  ; -> 0x10034e92c
0x100348d04: tbnz     w0, #0, #0x100348d2c
0x100348d08: ldp      x9, x8, [sp, #0x10]
0x100348d0c: cmp      x9, x8
0x100348d10: b.hi     #0x100348e28
0x100348d14: stp      x9, x8, [sp]
0x100348d18: mov      x0, sp
0x100348d1c: sub      x2, x29, #0x30
0x100348d20: mov      w1, #0x14
0x100348d24: bl       #0x10034e92c  ; -> 0x10034e92c
0x100348d28: cbz      w0, #0x100348df8  ; -> 0x100348df8
0x100348d2c: ldur     x9, [x29, #-0x30]
0x100348d30: cbz      x9, #0x100348df8  ; -> 0x100348df8
0x100348d34: ldr      x10, [sp]
0x100348d38: cmn      x10, x9
0x100348d3c: b.hs     #0x100348e74  ; -> 0x100348e74
0x100348d40: add      x11, x10, x9
## helper 0x100341aa4 @ 0x100341aa4
0x100341aa4: pacibsp  
0x100341aa8: sub      sp, sp, #0x50
0x100341aac: stp      x20, x19, [sp, #0x30]
0x100341ab0: stp      x29, x30, [sp, #0x40]
0x100341ab4: add      x29, sp, #0x40
0x100341ab8: mov      x20, x0
0x100341abc: adrp     x8, #0x1003fb000
0x100341ac0: ldr      x8, [x8, #0x4a8]
0x100341ac4: ldr      x8, [x8]
0x100341ac8: stur     x8, [x29, #-0x18]
0x100341acc: stp      xzr, xzr, [sp, #0x18]
0x100341ad0: add      x0, x1, #0x58
0x100341ad4: add      x8, x1, #0x68  ; ptr 0x1003fb068
0x100341ad8: stp      xzr, xzr, [sp, #8]
0x100341adc: cmp      x0, x8
0x100341ae0: b.hi     #0x100341b54
0x100341ae4: mov      x19, x1
0x100341ae8: add      x1, sp, #0x18
0x100341aec: add      x3, sp, #8
0x100341af0: mov      x2, #0
0x100341af4: bl       #0x100348168  ; -> 0x100348168
0x100341af8: cbnz     w0, #0x100341b2c  ; -> 0x100341b2c
0x100341afc: ldr      x0, [x20, #0x20]
0x100341b00: add      x1, sp, #0x18
0x100341b04: bl       #0x1000045d0  ; -> 0x1000045d0
0x100341b08: cbnz     w0, #0x100341b2c  ; -> 0x100341b2c
0x100341b0c: ldr      x0, [x20, #0x18]
0x100341b10: add      x1, sp, #8
0x100341b14: bl       #0x1000045d0  ; -> 0x1000045d0
0x100341b18: cbnz     w0, #0x100341b2c  ; -> 0x100341b2c
0x100341b1c: ldr      x8, [x20, #8]
0x100341b20: ldr      x9, [x19, #0xf0]
0x100341b24: orr      x8, x9, x8
0x100341b28: str      x8, [x19, #0xf0]
0x100341b2c: ldur     x8, [x29, #-0x18]
0x100341b30: adrp     x9, #0x1003fb000
0x100341b34: ldr      x9, [x9, #0x4a8]
0x100341b38: ldr      x9, [x9]
0x100341b3c: cmp      x9, x8
0x100341b40: b.ne     #0x100341b58  ; -> 0x100341b58
0x100341b44: ldp      x29, x30, [sp, #0x40]
0x100341b48: ldp      x20, x19, [sp, #0x30]
0x100341b4c: add      sp, sp, #0x50
0x100341b50: retab    
0x100341b54: brk      #0x5519
0x100341b58: bl       #0x10034e80c  ; -> 0x10034e80c
0x100341b5c: pacibsp  
0x100341b60: stp      x22, x21, [sp, #-0x30]!
0x100341b64: stp      x20, x19, [sp, #0x10]
0x100341b68: stp      x29, x30, [sp, #0x20]
0x100341b6c: add      x29, sp, #0x20
0x100341b70: mov      x19, x0
0x100341b74: mov      x20, #0
0x100341b78: mov      x22, #0
0x100341b7c: adrp     x21, #0x1003eb000
0x100341b80: add      x21, x21, #0xfa8  ; ptr 0x1003ebfa8
0x100341b84: add      x8, x21, x22, lsl #5
0x100341b88: add      x0, x8, #8
0x100341b8c: add      x8, x21, x20
0x100341b90: add      x8, x8, #0x18  ; ptr 0x1003fb018
0x100341b94: cmp      x0, x8
0x100341b98: b.hi     #0x100341be0
0x100341b9c: ldp      x1, x2, [x19]
0x100341ba0: bl       #0x100346014  ; -> 0x100346014
0x100341ba4: cbz      w0, #0x100341bc0  ; -> 0x100341bc0
0x100341ba8: add      x22, x22, #1
0x100341bac: add      x20, x20, #0x20
0x100341bb0: cmp      x20, #0xa0
0x100341bb4: b.ne     #0x100341b84  ; -> 0x100341b84
0x100341bb8: mov      x0, #0
0x100341bbc: b        #0x100341bd0  ; -> 0x100341bd0
0x100341bc0: mvn      x8, x21
0x100341bc4: cmp      x20, x8
0x100341bc8: b.hi     #0x100341be4
0x100341bcc: add      x0, x21, x20
0x100341bd0: ldp      x29, x30, [sp, #0x20]
0x100341bd4: ldp      x20, x19, [sp, #0x10]
0x100341bd8: ldp      x22, x21, [sp], #0x30
0x100341bdc: retab    
0x100341be0: brk      #0x5519
## helper 0x100348168 @ 0x100348168
0x100348168: pacibsp  
0x10034816c: sub      sp, sp, #0x70
0x100348170: stp      x22, x21, [sp, #0x40]
0x100348174: stp      x20, x19, [sp, #0x50]
0x100348178: stp      x29, x30, [sp, #0x60]
0x10034817c: add      x29, sp, #0x60
0x100348180: adrp     x8, #0x1003fb000
0x100348184: ldr      x8, [x8, #0x4a8]
0x100348188: ldr      x8, [x8]
0x10034818c: stur     x8, [x29, #-0x28]
0x100348190: ldp      x8, x9, [x0]
0x100348194: cmn      x8, x9
0x100348198: b.hs     #0x100348360  ; -> 0x100348360
0x10034819c: add      x9, x8, x9
0x1003481a0: cmp      x8, x9
0x1003481a4: b.hi     #0x10034833c
0x1003481a8: mov      x20, x3
0x1003481ac: mov      x21, x2
0x1003481b0: mov      x22, x1
0x1003481b4: mov      w19, #1
0x1003481b8: movk     w19, #0xa, lsl #16
0x1003481bc: stp      x8, x9, [sp, #0x28]
0x1003481c0: mov      x8, #-0x5555555555555556
0x1003481c4: str      x8, [sp, #0x20]
0x1003481c8: add      x0, sp, #0x28
0x1003481cc: add      x2, sp, #0x20
0x1003481d0: mov      x1, #0x10
0x1003481d4: movk     x1, #0x2000, lsl #48
0x1003481d8: bl       #0x10034e92c  ; -> 0x10034e92c
0x1003481dc: cbz      w0, #0x100348298  ; -> 0x100348298
0x1003481e0: add      x0, sp, #0x28
0x1003481e4: add      x2, sp, #0x20
0x1003481e8: mov      x1, #0x10
0x1003481ec: movk     x1, #0x2000, lsl #48
0x1003481f0: bl       #0x10034e92c  ; -> 0x10034e92c
0x1003481f4: cbz      w0, #0x10034828c  ; -> 0x10034828c
0x1003481f8: ldp      x9, x8, [sp, #0x20]
0x1003481fc: cmn      x8, x9
0x100348200: b.hs     #0x100348360  ; -> 0x100348360
0x100348204: add      x9, x8, x9
0x100348208: cmp      x8, x9
0x10034820c: b.hi     #0x10034833c
0x100348210: ldr      x10, [sp, #0x30]
0x100348214: cmp      x9, x10
0x100348218: b.hi     #0x10034833c
0x10034821c: stp      x8, x9, [sp, #0x10]
0x100348220: add      x0, sp, #0x10
0x100348224: add      x2, sp, #0x20
0x100348228: mov      w1, #6
0x10034822c: bl       #0x10034e92c  ; -> 0x10034e92c
0x100348230: cbz      w0, #0x100348294  ; -> 0x100348294
0x100348234: ldr      x8, [sp, #0x20]
0x100348238: ldr      x9, [sp, #0x10]
0x10034823c: cbz      x22, #0x100348258  ; -> 0x100348258
0x100348240: ldr      x10, [sp, #0x18]
0x100348244: subs     x10, x10, x9
0x100348248: b.lo     #0x10034833c  ; -> 0x10034833c
0x10034824c: cmp      x8, x10
0x100348250: b.hi     #0x10034833c
0x100348254: stp      x9, x8, [x22]
0x100348258: cmn      x9, x8
0x10034825c: b.hs     #0x100348360  ; -> 0x100348360
0x100348260: add      x10, x9, x8
0x100348264: cmp      x9, x10
0x100348268: b.hi     #0x10034833c
0x10034826c: ldr      x8, [sp, #0x18]
0x100348270: cmp      x10, x8
0x100348274: b.hi     #0x10034833c
0x100348278: b.eq     #0x1003482c8  ; -> 0x1003482c8
0x10034827c: cbz      x21, #0x1003482d0  ; -> 0x1003482d0
0x100348280: sub      x9, x8, x10
0x100348284: stp      x10, x9, [x21]
0x100348288: b        #0x1003482d0  ; -> 0x1003482d0
0x10034828c: add      w19, w19, #2
0x100348290: b        #0x100348298  ; -> 0x100348298
0x100348294: add      w19, w19, #1
0x100348298: ldur     x8, [x29, #-0x28]
0x10034829c: adrp     x9, #0x1003fb000
0x1003482a0: ldr      x9, [x9, #0x4a8]
0x1003482a4: ldr      x9, [x9]
## site-C entry + first dispatch @ 0x1001a7e88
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
0x1001a7f88: add      w16, w16, #0xb1
0x1001a7f8c: add      x17, sp, #0x18
0x1001a7f90: mov      w0, #0x70ee
0x1001a7f94: movk     w0, #0x2b9c, lsl #16
0x1001a7f98: eor      w17, w17, w0
0x1001a7f9c: mov      w0, #0xb851
0x1001a7fa0: movk     w0, #0x6696, lsl #16
0x1001a7fa4: mul      w17, w17, w0
0x1001a7fa8: eor      w16, w16, w17
0x1001a7fac: add      x0, sp, #4
0x1001a7fb0: stp      x15, x0, [sp, #0x50]
0x1001a7fb4: mov      w15, #0xceaa
0x1001a7fb8: movk     w15, #0xf260, lsl #16
0x1001a7fbc: sub      w15, w15, w17
0x1001a7fc0: stp      w15, w16, [sp, #0x60]
0x1001a7fc4: mov      x15, #0xf282
0x1001a7fc8: movk     x15, #0xa7a0, lsl #16
0x1001a7fcc: movk     x15, #0x67e3, lsl #32
0x1001a7fd0: movk     x15, #0x2407, lsl #48
0x1001a7fd4: stp      x14, xzr, [sp, #0x18]
0x1001a7fd8: stp      x15, x13, [sp, #0x38]
0x1001a7fdc: stp      xzr, xzr, [sp, #0x28]
0x1001a7fe0: adrp     x13, #0x100400000
0x1001a7fe4: ldr      x13, [x13, #0xac0]
0x1001a7fe8: ldr      w10, [x10, #0xb48]
0x1001a7fec: ldr      w11, [x11, #0xae0]