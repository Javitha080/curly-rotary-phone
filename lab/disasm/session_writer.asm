# diversifier signers + session writer
## session-gen fn for 'Generated new DRM session' head 0x100328d08 @ 0x100328d08
0x100328d08: pacibsp  
0x100328d0c: sub      sp, sp, #0x50
0x100328d10: stp      x22, x21, [sp, #0x20]
0x100328d14: stp      x20, x19, [sp, #0x30]
0x100328d18: stp      x29, x30, [sp, #0x40]
0x100328d1c: add      x29, sp, #0x40
0x100328d20: mov      x20, x2
0x100328d24: mov      x19, x0
0x100328d28: bl       #0x100351a60  ; -> 0x100351a60
0x100328d2c: mov      x29, x29
0x100328d30: bl       #0x10034f04c  ; -> 0x10034f04c
0x100328d34: mov      x21, x0
0x100328d38: bl       #0x10034ec6c  ; -> 0x10034ec6c
0x100328d3c: mov      x0, x21
0x100328d40: bl       #0x10034f00c  ; -> 0x10034f00c
0x100328d44: str      xzr, [sp, #0x18]
0x100328d48: str      wzr, [sp, #0x14]
0x100328d4c: str      xzr, [sp, #8]
0x100328d50: ldr      x8, [x19, #8]
0x100328d54: cbz      x8, #0x100328d6c  ; -> 0x100328d6c
0x100328d58: mov      x0, x19
0x100328d5c: bl       #0x1003501a0  ; -> 0x1003501a0
0x100328d60: tbnz     w20, #0, #0x100328d6c
0x100328d64: cmp      x0, #0x12d
0x100328d68: b.lo     #0x100328dac  ; -> 0x100328dac
0x100328d6c: mov      w0, #4
0x100328d70: bl       #0x10034eb6c  ; -> 0x10034eb6c
0x100328d74: str      x0, [x19, #0x20]
0x100328d78: add      x0, sp, #8
0x100328d7c: add      x1, sp, #0x18
0x100328d80: add      x2, sp, #0x14
0x100328d84: bl       #0x100340ea8  ; -> 0x100340ea8
0x100328d88: cbz      w0, #0x100328de4  ; -> 0x100328de4
0x100328d8c: adrp     x8, #0x1003c0000
0x100328d90: add      x8, x8, #0x20  ; STR '-[MobileActivationDaemon generateSession:]'
0x100328d94: str      x0, [sp]
0x100328d98: adrp     x2, #0x1003f7000
0x100328d9c: add      x2, x2, #0x2c8  ; STR '\'
0x100328da0: mov      x0, x8
0x100328da4: mov      w1, #0
0x100328da8: bl       #0x1002d7aec  ; -> 0x1002d7aec
0x100328dac: mov      x20, #0
0x100328db0: ldr      x0, [sp, #0x18]
0x100328db4: cbz      x0, #0x100328dbc  ; -> 0x100328dbc
0x100328db8: bl       #0x10034112c  ; -> 0x10034112c
0x100328dbc: ldr      x0, [sp, #8]
0x100328dc0: cbz      x0, #0x100328dc8  ; -> 0x100328dc8
0x100328dc4: bl       #0x100341278  ; -> 0x100341278
0x100328dc8: mov      x0, x20
0x100328dcc: bl       #0x10034f00c  ; -> 0x10034f00c
0x100328dd0: ldp      x29, x30, [sp, #0x40]
0x100328dd4: ldp      x20, x19, [sp, #0x30]
0x100328dd8: ldp      x22, x21, [sp, #0x20]
0x100328ddc: add      sp, sp, #0x50
0x100328de0: retab    
0x100328de4: adrp     x8, #0x1003fb000
0x100328de8: ldr      x0, [x8, #0x128]
0x100328dec: bl       #0x10034ef0c  ; -> 0x10034ef0c
0x100328df0: ldr      x2, [sp, #0x18]
0x100328df4: ldr      w3, [sp, #0x14]
0x100328df8: bl       #0x100350a80  ; -> 0x100350a80
0x100328dfc: mov      x20, x0
0x100328e00: cbz      x0, #0x100328e44  ; -> 0x100328e44
0x100328e04: adrp     x0, #0x1003c0000
0x100328e08: add      x0, x0, #0x20  ; STR '-[MobileActivationDaemon generateSession:]'
0x100328e0c: adrp     x2, #0x1003f7000
0x100328e10: add      x2, x2, #0x2e8  ; STR '\'
0x100328e14: mov      w1, #0
0x100328e18: bl       #0x1002d7aec  ; -> 0x1002d7aec
0x100328e1c: ldr      x0, [x19, #8]
0x100328e20: cbz      x0, #0x100328e28  ; -> 0x100328e28
0x100328e24: bl       #0x100341278  ; -> 0x100341278
0x100328e28: ldr      x8, [sp, #8]
0x100328e2c: str      x8, [x19, #8]
0x100328e30: str      xzr, [sp, #8]
0x100328e34: add      x0, x19, #0x10  ; STR 'ond.xpc.session'
0x100328e38: mov      x1, x20
0x100328e3c: bl       #0x10034f07c  ; -> 0x10034f07c
0x100328e40: b        #0x100328db0  ; -> 0x100328db0
0x100328e44: adrp     x0, #0x1003c0000
0x100328e48: add      x0, x0, #0x20  ; STR '-[MobileActivationDaemon generateSession:]'
0x100328e4c: adrp     x2, #0x1003ed000
0x100328e50: add      x2, x2, #0x1c8  ; STR '\'
0x100328e54: mov      w1, #0
0x100328e58: bl       #0x1002d7aec  ; -> 0x1002d7aec
0x100328e5c: b        #0x100328db0  ; -> 0x100328db0
0x100328e60: pacibsp  
0x100328e64: stp      x20, x19, [sp, #-0x20]!
0x100328e68: stp      x29, x30, [sp, #0x10]
0x100328e6c: add      x29, sp, #0x10
0x100328e70: mov      x19, x0
0x100328e74: bl       #0x100351a60  ; -> 0x100351a60
0x100328e78: mov      x29, x29
0x100328e7c: bl       #0x10034f04c  ; -> 0x10034f04c
0x100328e80: mov      x20, x0
0x100328e84: bl       #0x10034ec6c  ; -> 0x10034ec6c
0x100328e88: mov      x0, x20
0x100328e8c: bl       #0x10034f00c  ; -> 0x10034f00c
0x100328e90: mov      x0, x19
0x100328e94: mov      w2, #0
0x100328e98: bl       #0x100350760  ; -> 0x100350760
0x100328e9c: ldr      x0, [x19, #8]
0x100328ea0: ldp      x29, x30, [sp, #0x10]
0x100328ea4: ldp      x20, x19, [sp], #0x20
0x100328ea8: retab    
0x100328eac: pacibsp  
0x100328eb0: stp      x20, x19, [sp, #-0x20]!
0x100328eb4: stp      x29, x30, [sp, #0x10]
0x100328eb8: add      x29, sp, #0x10
0x100328ebc: mov      x19, x0
0x100328ec0: bl       #0x100351a60  ; -> 0x100351a60
0x100328ec4: mov      x29, x29
0x100328ec8: bl       #0x10034f04c  ; -> 0x10034f04c
0x100328ecc: mov      x20, x0
0x100328ed0: bl       #0x10034ec6c  ; -> 0x10034ec6c
0x100328ed4: mov      x0, x20
0x100328ed8: bl       #0x10034f00c  ; -> 0x10034f00c
0x100328edc: mov      x0, x19
0x100328ee0: mov      w2, #0
0x100328ee4: bl       #0x100350760  ; -> 0x100350760
0x100328ee8: ldr      x0, [x19, #0x10]
0x100328eec: ldp      x29, x30, [sp, #0x10]
0x100328ef0: ldp      x20, x19, [sp], #0x20
0x100328ef4: autibsp  
0x100328ef8: eor      x16, x30, x30, lsl #1
0x100328efc: tbz      x16, #0x3e, #0x100328f04
0x100328f00: brk      #0xc471
0x100328f04: b        #0x10034f03c  ; -> 0x10034f03c
0x100328f08: pacibsp  
0x100328f0c: stp      x22, x21, [sp, #-0x30]!
0x100328f10: stp      x20, x19, [sp, #0x10]
0x100328f14: stp      x29, x30, [sp, #0x20]
0x100328f18: add      x29, sp, #0x20
0x100328f1c: mov      x19, x0
0x100328f20: bl       #0x100352740  ; -> 0x100352740
0x100328f24: mov      x29, x29
0x100328f28: bl       #0x10034f04c  ; -> 0x10034f04c
0x100328f2c: mov      x20, x0
0x100328f30: bl       #0x10034ec6c  ; -> 0x10034ec6c
0x100328f34: mov      x0, x20
0x100328f38: bl       #0x10034f00c  ; -> 0x10034f00c
0x100328f3c: mov      x0, x19
0x100328f40: bl       #0x1003501c0  ; -> 0x1003501c0
0x100328f44: mov      x29, x29
0x100328f48: bl       #0x10034f04c  ; -> 0x10034f04c
0x100328f4c: mov      x21, x0
0x100328f50: adrp     x8, #0x1003d1000
0x100328f54: add      x8, x8, #0x830  ; STR 'HK?'
0x100328f58: ldr      x20, [x8]
0x100328f5c: mov      x1, #0
0x100328f60: mov      x2, x20
0x100328f64: bl       #0x1002e20b8  ; -> 0x1002e20b8
0x100328f68: mov      x22, x0
0x100328f6c: mov      x0, x21
0x100328f70: bl       #0x10034f00c  ; -> 0x10034f00c
0x100328f74: cbz      w22, #0x100328fb0  ; -> 0x100328fb0
0x100328f78: mov      x0, x19
0x100328f7c: bl       #0x1003501c0  ; -> 0x1003501c0
0x100328f80: mov      x29, x29
0x100328f84: bl       #0x10034f04c  ; -> 0x10034f04c
0x100328f88: mov      x21, x0
0x100328f8c: mov      x1, #0
0x100328f90: mov      x2, x20
0x100328f94: bl       #0x1000020e0  ; -> 0x1000020e0
0x100328f98: mov      x29, x29
0x100328f9c: bl       #0x10034f04c  ; -> 0x10034f04c
0x100328fa0: mov      x19, x0
0x100328fa4: mov      x0, x21
0x100328fa8: bl       #0x10034f00c  ; -> 0x10034f00c
0x100328fac: b        #0x100328fc0  ; -> 0x100328fc0
0x100328fb0: bl       #0x100339cfc  ; -> 0x100339cfc
0x100328fb4: mov      x29, x29
0x100328fb8: bl       #0x10034f04c  ; -> 0x10034f04c
0x100328fbc: mov      x19, x0
0x100328fc0: mov      x0, x19
0x100328fc4: ldp      x29, x30, [sp, #0x20]
0x100328fc8: ldp      x20, x19, [sp, #0x10]
0x100328fcc: ldp      x22, x21, [sp], #0x30
0x100328fd0: autibsp  
0x100328fd4: eor      x16, x30, x30, lsl #1
0x100328fd8: tbz      x16, #0x3e, #0x100328fe0
0x100328fdc: brk      #0xc471
0x100328fe0: b        #0x10034ef5c  ; -> 0x10034ef5c
0x100328fe4: pacibsp  
0x100328fe8: stp      x20, x19, [sp, #-0x20]!
0x100328fec: stp      x29, x30, [sp, #0x10]
0x100328ff0: add      x29, sp, #0x10
0x100328ff4: mov      x19, x0
0x100328ff8: bl       #0x100352740  ; -> 0x100352740
0x100328ffc: mov      x29, x29
0x100329000: bl       #0x10034f04c  ; -> 0x10034f04c
0x100329004: mov      x20, x0
0x100329008: bl       #0x10034ec6c  ; -> 0x10034ec6c
0x10032900c: mov      x0, x20
0x100329010: bl       #0x10034f00c  ; -> 0x10034f00c
0x100329014: mov      x0, x19
0x100329018: bl       #0x1003501c0  ; -> 0x1003501c0
0x10032901c: mov      x29, x29
0x100329020: bl       #0x10034f04c  ; -> 0x10034f04c
0x100329024: mov      x19, x0
0x100329028: adrp     x8, #0x1003d1000
0x10032902c: add      x8, x8, #0x830  ; STR 'HK?'
0x100329030: ldr      x2, [x8]
0x100329034: mov      x1, #0
0x100329038: bl       #0x1002e20b8  ; -> 0x1002e20b8
0x10032903c: mov      x20, x0
0x100329040: mov      x0, x19
0x100329044: bl       #0x10034f00c  ; -> 0x10034f00c
0x100329048: mov      x0, x20
0x10032904c: ldp      x29, x30, [sp, #0x10]
0x100329050: ldp      x20, x19, [sp], #0x20
0x100329054: retab    
0x100329058: pacibsp  
0x10032905c: stp      x22, x21, [sp, #-0x30]!
0x100329060: stp      x20, x19, [sp, #0x10]
0x100329064: stp      x29, x30, [sp, #0x20]
0x100329068: add      x29, sp, #0x20
0x10032906c: mov      x21, x0
0x100329070: mov      x0, x2
0x100329074: bl       #0x10034f01c  ; -> 0x10034f01c
0x100329078: mov      x19, x0
0x10032907c: adrp     x8, #0x1003fb000
0x100329080: ldr      x0, [x8, #0x268]
0x100329084: bl       #0x100350160  ; -> 0x100350160
0x100329088: mov      x29, x29
0x10032908c: bl       #0x10034f04c  ; -> 0x10034f04c
0x100329090: mov      x20, x0
0x100329094: mov      x0, x21
0x100329098: bl       #0x100352740  ; -> 0x100352740
0x10032909c: mov      x29, x29
0x1003290a0: bl       #0x10034f04c  ; -> 0x10034f04c
0x1003290a4: mov      x21, x0
0x1003290a8: bl       #0x10034ec6c  ; -> 0x10034ec6c
0x1003290ac: mov      x0, x21
0x1003290b0: bl       #0x10034f00c  ; -> 0x10034f00c
0x1003290b4: mov      x21, #0
0x1003290b8: mov      w22, #0
0x1003290bc: cbz      x19, #0x100329100  ; -> 0x100329100
0x1003290c0: cbz      x20, #0x100329100  ; -> 0x100329100
0x1003290c4: mov      x0, x20
0x1003290c8: mov      x2, x19
0x1003290cc: bl       #0x1003526a0  ; -> 0x1003526a0
0x1003290d0: mov      x29, x29
0x1003290d4: bl       #0x10034f04c  ; -> 0x10034f04c
0x1003290d8: mov      x21, x0
0x1003290dc: bl       #0x10000240c  ; -> 0x10000240c
0x1003290e0: mov      x29, x29
0x1003290e4: bl       #0x10034f04c  ; -> 0x10034f04c
0x1003290e8: mov      x22, x0
0x1003290ec: bl       #0x10034f00c  ; -> 0x10034f00c
0x1003290f0: cbz      x22, #0x100329100  ; -> 0x100329100
0x1003290f4: mov      x0, x21
0x1003290f8: bl       #0x10034fac0  ; -> 0x10034fac0
0x1003290fc: mov      x22, x0
0x100329100: mov      x0, x21
0x100329104: bl       #0x10034f00c  ; -> 0x10034f00c
0x100329108: mov      x0, x20
0x10032910c: bl       #0x10034f00c  ; -> 0x10034f00c
0x100329110: mov      x0, x19
0x100329114: bl       #0x10034f00c  ; -> 0x10034f00c
0x100329118: mov      x0, x22
0x10032911c: ldp      x29, x30, [sp, #0x20]
0x100329120: ldp      x20, x19, [sp, #0x10]
0x100329124: ldp      x22, x21, [sp], #0x30
0x100329128: retab    
0x10032912c: pacibsp  
0x100329130: stp      x22, x21, [sp, #-0x30]!
0x100329134: stp      x20, x19, [sp, #0x10]
0x100329138: stp      x29, x30, [sp, #0x20]
0x10032913c: add      x29, sp, #0x20
0x100329140: mov      x21, x0
0x100329144: mov      x0, x2
0x100329148: bl       #0x10034f01c  ; -> 0x10034f01c
0x10032914c: mov      x19, x0
0x100329150: adrp     x8, #0x1003fb000
0x100329154: ldr      x0, [x8, #0x268]
0x100329158: bl       #0x100350160  ; -> 0x100350160
0x10032915c: mov      x29, x29
0x100329160: bl       #0x10034f04c  ; -> 0x10034f04c
0x100329164: mov      x20, x0
0x100329168: mov      x0, x21
0x10032916c: bl       #0x100352740  ; -> 0x100352740
0x100329170: mov      x29, x29
0x100329174: bl       #0x10034f04c  ; -> 0x10034f04c
0x100329178: mov      x21, x0
0x10032917c: bl       #0x10034ec6c  ; -> 0x10034ec6c
0x100329180: mov      x0, x21
0x100329184: bl       #0x10034f00c  ; -> 0x10034f00c
0x100329188: mov      x21, #0
0x10032918c: cbz      x19, #0x1003291ac  ; -> 0x1003291ac
0x100329190: cbz      x20, #0x1003291ac  ; -> 0x1003291ac
0x100329194: mov      x0, x20
0x100329198: mov      x2, x19
0x10032919c: bl       #0x1003526a0  ; -> 0x1003526a0
0x1003291a0: mov      x29, x29
0x1003291a4: bl       #0x10034f04c  ; -> 0x10034f04c
0x1003291a8: mov      x21, x0
0x1003291ac: mov      x0, x20
0x1003291b0: bl       #0x10034f00c  ; -> 0x10034f00c
0x1003291b4: mov      x0, x19
0x1003291b8: bl       #0x10034f00c  ; -> 0x10034f00c
0x1003291bc: mov      x0, x21
0x1003291c0: ldp      x29, x30, [sp, #0x20]
0x1003291c4: ldp      x20, x19, [sp, #0x10]
0x1003291c8: ldp      x22, x21, [sp], #0x30
0x1003291cc: autibsp  
0x1003291d0: eor      x16, x30, x30, lsl #1
0x1003291d4: tbz      x16, #0x3e, #0x1003291dc
0x1003291d8: brk      #0xc471
0x1003291dc: b        #0x10034ef5c  ; -> 0x10034ef5c
0x1003291e0: pacibsp  
0x1003291e4: sub      sp, sp, #0x40
0x1003291e8: stp      x22, x21, [sp, #0x10]
0x1003291ec: stp      x20, x19, [sp, #0x20]
0x1003291f0: stp      x29, x30, [sp, #0x30]
0x1003291f4: add      x29, sp, #0x30
0x1003291f8: mov      x20, x2
0x1003291fc: bl       #0x1003501c0  ; -> 0x1003501c0
0x100329200: mov      x29, x29
0x100329204: bl       #0x10034f04c  ; -> 0x10034f04c
0x100329208: mov      x22, x0
0x10032920c: str      xzr, [sp, #8]
0x100329210: add      x1, sp, #8
0x100329214: bl       #0x1002dcff0  ; -> 0x1002dcff0
0x100329218: mov      x29, x29
0x10032921c: bl       #0x10034f04c  ; -> 0x10034f04c
0x100329220: mov      x19, x0
0x100329224: ldr      x0, [sp, #8]
0x100329228: bl       #0x10034f01c  ; -> 0x10034f01c
0x10032922c: mov      x21, x0
0x100329230: mov      x0, x22
0x100329234: bl       #0x10034f00c  ; -> 0x10034f00c
0x100329238: cbz      x19, #0x100329248  ; -> 0x100329248
0x10032923c: mov      x0, x19
0x100329240: bl       #0x10034f01c  ; -> 0x10034f01c
0x100329244: b        #0x10032929c  ; -> 0x10032929c
0x100329248: adrp     x8, #0x1003d1000
0x10032924c: add      x8, x8, #0x120  ; ptr 0x1003d1120
0x100329250: ldr      x2, [x8]
0x100329254: adrp     x0, #0x1003c0000
0x100329258: add      x0, x0, #0x95  ; STR '-[MobileActivationDaemon copyUCRTVersionInfoWithError:]'
0x10032925c: adrp     x5, #0x1003ec000
0x100329260: add      x5, x5, #0xde8  ; STR '\'
0x100329264: mov      w1, #0x139
0x100329268: mov      x3, #-1
0x10032926c: mov      x4, x21
0x100329270: bl       #0x100321bf8  ; -> 0x100321bf8
0x100329274: mov      x29, x29
0x100329278: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032927c: mov      x22, x0
0x100329280: mov      x0, x21
0x100329284: bl       #0x10034f00c  ; -> 0x10034f00c
0x100329288: cbz      x20, #0x100329298  ; -> 0x100329298
0x10032928c: mov      x0, x22
0x100329290: bl       #0x10034f02c  ; -> 0x10034f02c
0x100329294: str      x22, [x20]
0x100329298: mov      x21, x22
0x10032929c: mov      x0, x21
0x1003292a0: bl       #0x10034f00c  ; -> 0x10034f00c
0x1003292a4: mov      x0, x19
0x1003292a8: bl       #0x10034f00c  ; -> 0x10034f00c
0x1003292ac: mov      x0, x19
0x1003292b0: ldp      x29, x30, [sp, #0x30]
0x1003292b4: ldp      x20, x19, [sp, #0x20]
0x1003292b8: ldp      x22, x21, [sp, #0x10]
0x1003292bc: add      sp, sp, #0x40
0x1003292c0: retab    
0x1003292c4: pacibsp  
0x1003292c8: stp      d9, d8, [sp, #-0x70]!
0x1003292cc: stp      x28, x27, [sp, #0x10]
0x1003292d0: stp      x26, x25, [sp, #0x20]
0x1003292d4: stp      x24, x23, [sp, #0x30]
0x1003292d8: stp      x22, x21, [sp, #0x40]
0x1003292dc: stp      x20, x19, [sp, #0x50]
0x1003292e0: stp      x29, x30, [sp, #0x60]
0x1003292e4: add      x29, sp, #0x60
0x1003292e8: sub      sp, sp, #0x190
0x1003292ec: str      x3, [sp, #0x20]
0x1003292f0: mov      x24, x0
0x1003292f4: mov      x0, x2
0x1003292f8: bl       #0x10034f01c  ; -> 0x10034f01c
0x1003292fc: mov      x19, x0
0x100329300: sub      x8, x29, #0x98
0x100329304: stp      xzr, x8, [x29, #-0x98]
0x100329308: adrp     x9, #0x100353000
0x10032930c: ldr      d0, [x9, #0x8c8]
0x100329310: stur     d0, [x29, #-0x88]
0x100329314: add      x9, x8, #0x18  ; ptr 0x100353018
0x100329318: adrp     x16, #0x100329000
0x10032931c: add      x16, x16, #0xa6c  ; ptr 0x100329a6c
0x100329320: pacia    x16, x9
0x100329324: stur     x16, [x29, #-0x80]
0x100329328: add      x8, x8, #0x20  ; STR '8"1'
0x10032932c: adrp     x16, #0x100006000
0x100329330: add      x16, x16, #0x578  ; ptr 0x100006578
0x100329334: pacia    x16, x8
0x100329338: stp      x16, xzr, [x29, #-0x78]
0x10032933c: sub      x8, x29, #0xc8
0x100329340: stp      xzr, x8, [x29, #-0xc8]
0x100329344: stur     d0, [x29, #-0xb8]
## session-gen fn for 'Forcibly refreshing DRM session' head 0x10032c6a4 @ 0x10032c6a4
0x10032c6a4: pacibsp  
0x10032c6a8: sub      sp, sp, #0x40
0x10032c6ac: stp      x22, x21, [sp, #0x10]
0x10032c6b0: stp      x20, x19, [sp, #0x20]
0x10032c6b4: stp      x29, x30, [sp, #0x30]
0x10032c6b8: add      x29, sp, #0x30
0x10032c6bc: mov      x19, x0
0x10032c6c0: ldr      x0, [x0, #0x20]
0x10032c6c4: bl       #0x1003501a0  ; -> 0x1003501a0
0x10032c6c8: cmp      x0, #0x97
0x10032c6cc: b.lo     #0x10032c708  ; -> 0x10032c708
0x10032c6d0: ldr      x0, [x19, #0x20]
0x10032c6d4: bl       #0x1003501a0  ; -> 0x1003501a0
0x10032c6d8: mov      w9, #0x12c
0x10032c6dc: adrp     x8, #0x1003c0000
0x10032c6e0: add      x8, x8, #0x89f  ; STR '-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke_2'
0x10032c6e4: stp      x0, x9, [sp]
0x10032c6e8: adrp     x2, #0x1003f7000
0x10032c6ec: add      x2, x2, #0x6c8  ; STR '\'
0x10032c6f0: mov      x0, x8
0x10032c6f4: mov      w1, #0
0x10032c6f8: bl       #0x1002d7aec  ; -> 0x1002d7aec
0x10032c6fc: ldr      x0, [x19, #0x20]
0x10032c700: mov      w2, #1
0x10032c704: bl       #0x100350760  ; -> 0x100350760
0x10032c708: ldr      x0, [x19, #0x20]
0x10032c70c: bl       #0x100351a40  ; -> 0x100351a40
0x10032c710: mov      x29, x29
0x10032c714: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032c718: mov      x20, x0
0x10032c71c: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032c720: cbz      x20, #0x10032c764  ; -> 0x10032c764
0x10032c724: ldr      x0, [x19, #0x20]
0x10032c728: bl       #0x100351a40  ; -> 0x100351a40
0x10032c72c: mov      x29, x29
0x10032c730: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032c734: mov      x20, x0
0x10032c738: bl       #0x10034fda0  ; -> 0x10034fda0
0x10032c73c: mov      x21, x0
0x10032c740: ldr      x0, [x19, #0x28]
0x10032c744: adrp     x8, #0x1003d1000
0x10032c748: add      x8, x8, #0xb88  ; STR 'HX?'
0x10032c74c: ldr      x3, [x8]
0x10032c750: mov      x2, x21
0x10032c754: bl       #0x100351ea0  ; -> 0x100351ea0
0x10032c758: mov      x0, x21
0x10032c75c: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032c760: b        #0x10032c7a8  ; -> 0x10032c7a8
0x10032c764: adrp     x8, #0x1003d1000
0x10032c768: add      x8, x8, #0x120  ; ptr 0x1003d1120
0x10032c76c: ldr      x2, [x8]
0x10032c770: adrp     x0, #0x1003c0000
0x10032c774: add      x0, x0, #0x89f  ; STR '-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke_2'
0x10032c778: adrp     x5, #0x1003f7000
0x10032c77c: add      x5, x5, #0x6e8  ; STR '\'
0x10032c780: mov      w1, #0x3be
0x10032c784: mov      x3, #-1
0x10032c788: mov      x4, #0
0x10032c78c: bl       #0x1002d7bd0  ; -> 0x1002d7bd0
0x10032c790: mov      x29, x29
0x10032c794: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032c798: ldr      x8, [x19, #0x30]
0x10032c79c: ldr      x8, [x8, #8]
0x10032c7a0: ldr      x20, [x8, #0x28]
0x10032c7a4: str      x0, [x8, #0x28]
0x10032c7a8: mov      x0, x20
0x10032c7ac: ldp      x29, x30, [sp, #0x30]
0x10032c7b0: ldp      x20, x19, [sp, #0x20]
0x10032c7b4: ldp      x22, x21, [sp, #0x10]
0x10032c7b8: add      sp, sp, #0x40
0x10032c7bc: autibsp  
0x10032c7c0: eor      x16, x30, x30, lsl #1
0x10032c7c4: tbz      x16, #0x3e, #0x10032c7cc
0x10032c7c8: brk      #0xc471
0x10032c7cc: b        #0x10034f00c  ; -> 0x10034f00c
0x10032c7d0: pacibsp  
0x10032c7d4: sub      sp, sp, #0xc0
0x10032c7d8: stp      x24, x23, [sp, #0x80]
0x10032c7dc: stp      x22, x21, [sp, #0x90]
0x10032c7e0: stp      x20, x19, [sp, #0xa0]
0x10032c7e4: stp      x29, x30, [sp, #0xb0]
0x10032c7e8: add      x29, sp, #0xb0
0x10032c7ec: mov      x20, x0
0x10032c7f0: mov      x0, x2
0x10032c7f4: bl       #0x10034f01c  ; -> 0x10034f01c
0x10032c7f8: mov      x21, x0
0x10032c7fc: mov      x0, x20
0x10032c800: bl       #0x10034fb00  ; -> 0x10034fb00
0x10032c804: mov      x29, x29
0x10032c808: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032c80c: mov      x19, x0
0x10032c810: bl       #0x100338cec  ; -> 0x100338cec
0x10032c814: mov      x29, x29
0x10032c818: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032c81c: mov      x22, x0
0x10032c820: bl       #0x10034f11c  ; -> 0x10034f11c
0x10032c824: mov      x23, x0
0x10032c828: mov      x0, x22
0x10032c82c: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032c830: adrp     x24, #0x100353000
0x10032c834: cbz      w23, #0x10032c92c  ; -> 0x10032c92c
0x10032c838: mov      x22, #-0x1111111111111112
0x10032c83c: movk     x22, #0xb2b2, lsl #16
0x10032c840: movk     x22, #0xb0b5, lsl #32
0x10032c844: cmp      x21, x22
0x10032c848: b.eq     #0x10032c870  ; -> 0x10032c870
0x10032c84c: bl       #0x100338cec  ; -> 0x100338cec
0x10032c850: mov      x29, x29
0x10032c854: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032c858: mov      x23, x0
0x10032c85c: mov      x1, x21
0x10032c860: bl       #0x10034f12c  ; -> 0x10034f12c
0x10032c864: mov      x22, x0
0x10032c868: mov      x0, x23
0x10032c86c: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032c870: bl       #0x100338cec  ; -> 0x100338cec
0x10032c874: mov      x29, x29
0x10032c878: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032c87c: mov      x23, x0
0x10032c880: sub      x8, x22, #1
0x10032c884: cmn      x8, #3
0x10032c888: b.hi     #0x10032c8cc
0x10032c88c: mov      x0, x23
0x10032c890: bl       #0x10034f11c  ; -> 0x10034f11c
0x10032c894: cbz      w0, #0x10032c8cc  ; -> 0x10032c8cc
0x10032c898: sturh    wzr, [x29, #-0x40]
0x10032c89c: adrp     x0, #0x100000000
0x10032c8a0: add      x0, x0, #0
0x10032c8a4: adrp     x4, #0x1003c8000
0x10032c8a8: add      x4, x4, #0x245  ; STR 'CreateActivationInfoLegacyXPC'
0x10032c8ac: adrp     x5, #0x1003c8000
0x10032c8b0: add      x5, x5, #0x1ec  ; STR ' enableTelemetry=YES '
0x10032c8b4: sub      x6, x29, #0x40
0x10032c8b8: mov      x1, x23
0x10032c8bc: mov      w2, #1
0x10032c8c0: mov      x3, x22
0x10032c8c4: mov      w7, #2
0x10032c8c8: bl       #0x10034e87c  ; -> 0x10034e87c
0x10032c8cc: mov      x0, x23
0x10032c8d0: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032c8d4: add      x8, sp, #0x40  ; ptr 0x1003d1040
0x10032c8d8: adrp     x16, #0x1003fb000
0x10032c8dc: ldr      x16, [x16, #0x498]
0x10032c8e0: mov      x17, x8
0x10032c8e4: movk     x17, #0x6ae1, lsl #48
0x10032c8e8: pacda    x16, x17
0x10032c8ec: str      x16, [sp, #0x40]
0x10032c8f0: ldr      d0, [x24, #0x8a0]
0x10032c8f4: str      d0, [sp, #0x48]
0x10032c8f8: add      x8, x8, #0x10  ; ptr 0x1003d1010
0x10032c8fc: adrp     x9, #0x1003d2000
0x10032c900: add      x9, x9, #0x278  ; ptr 0x1003d2278
0x10032c904: adrp     x16, #0x10032c000
0x10032c908: add      x16, x16, #0xa50  ; ptr 0x10032ca50
0x10032c90c: pacia    x16, x8
0x10032c910: stp      x16, x9, [sp, #0x50]
0x10032c914: stp      x21, x22, [sp, #0x60]
0x10032c918: add      x0, sp, #0x40  ; ptr 0x100000040
0x10032c91c: bl       #0x10034f05c  ; -> 0x10034f05c
0x10032c920: mov      x21, x0
0x10032c924: ldr      x0, [sp, #0x60]
0x10032c928: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032c92c: adrp     x8, #0x1003fb000
0x10032c930: ldr      x0, [x8, #0x260]
0x10032c934: bl       #0x10034f5e0  ; -> 0x10034f5e0
0x10032c938: mov      x29, x29
0x10032c93c: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032c940: mov      x22, x0
0x10032c944: bl       #0x10034f600  ; -> 0x10034f600
0x10032c948: mov      x29, x29
0x10032c94c: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032c950: mov      x23, x0
0x10032c954: mov      x0, x22
0x10032c958: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032c95c: mov      x0, x20
0x10032c960: mov      x2, x23
0x10032c964: bl       #0x100351aa0  ; -> 0x100351aa0
0x10032c968: mov      x0, x20
0x10032c96c: mov      x2, x19
0x10032c970: bl       #0x100351ac0  ; -> 0x100351ac0
0x10032c974: mov      x0, x20
0x10032c978: bl       #0x100350100  ; -> 0x100350100
0x10032c97c: mov      x29, x29
0x10032c980: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032c984: mov      x22, x0
0x10032c988: mov      x8, sp
0x10032c98c: adrp     x16, #0x1003fb000
0x10032c990: ldr      x16, [x16, #0x498]
0x10032c994: mov      x17, x8
0x10032c998: movk     x17, #0x6ae1, lsl #48
0x10032c99c: pacda    x16, x17
0x10032c9a0: str      x16, [sp]
0x10032c9a4: ldr      d0, [x24, #0x8a0]
0x10032c9a8: str      d0, [sp, #8]
0x10032c9ac: add      x8, x8, #0x10  ; STR '/'
0x10032c9b0: adrp     x16, #0x10032c000
0x10032c9b4: add      x16, x16, #0xb30  ; ptr 0x10032cb30
0x10032c9b8: pacia    x16, x8
0x10032c9bc: adrp     x8, #0x1003d0000
0x10032c9c0: add      x8, x8, #0x580  ; ptr 0x1003d0580
0x10032c9c4: stp      x16, x8, [sp, #0x10]
0x10032c9c8: stp      x19, x20, [sp, #0x20]
0x10032c9cc: stp      x23, x21, [sp, #0x30]
0x10032c9d0: mov      x0, x21
0x10032c9d4: bl       #0x10034f01c  ; -> 0x10034f01c
0x10032c9d8: mov      x20, x0
0x10032c9dc: mov      x0, x23
0x10032c9e0: bl       #0x10034f01c  ; -> 0x10034f01c
0x10032c9e4: mov      x21, x0
0x10032c9e8: mov      x0, x19
0x10032c9ec: bl       #0x10034f01c  ; -> 0x10034f01c
0x10032c9f0: mov      x19, x0
0x10032c9f4: mov      x1, sp
0x10032c9f8: mov      x0, x22
0x10032c9fc: bl       #0x10034ec8c  ; -> 0x10034ec8c
0x10032ca00: mov      x0, x22
0x10032ca04: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032ca08: ldr      x0, [sp, #0x38]
0x10032ca0c: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032ca10: ldr      x0, [sp, #0x30]
0x10032ca14: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032ca18: ldr      x0, [sp, #0x20]
0x10032ca1c: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032ca20: mov      x0, x20
0x10032ca24: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032ca28: mov      x0, x21
0x10032ca2c: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032ca30: mov      x0, x19
0x10032ca34: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032ca38: ldp      x29, x30, [sp, #0xb0]
0x10032ca3c: ldp      x20, x19, [sp, #0xa0]
0x10032ca40: ldp      x22, x21, [sp, #0x90]
0x10032ca44: ldp      x24, x23, [sp, #0x80]
0x10032ca48: add      sp, sp, #0xc0
0x10032ca4c: retab    
0x10032ca50: pacibsp  
0x10032ca54: sub      sp, sp, #0x40
0x10032ca58: stp      x22, x21, [sp, #0x10]
0x10032ca5c: stp      x20, x19, [sp, #0x20]
0x10032ca60: stp      x29, x30, [sp, #0x30]
0x10032ca64: add      x29, sp, #0x30
0x10032ca68: mov      x20, x2
0x10032ca6c: mov      x22, x0
0x10032ca70: mov      x0, x1
0x10032ca74: bl       #0x10034f01c  ; -> 0x10034f01c
0x10032ca78: mov      x19, x0
0x10032ca7c: mov      x0, x20
0x10032ca80: bl       #0x10034f01c  ; -> 0x10034f01c
0x10032ca84: mov      x20, x0
0x10032ca88: ldr      x0, [x22, #0x20]
0x10032ca8c: cbz      x0, #0x10032caa4  ; -> 0x10032caa4
0x10032ca90: mov      x8, x0
0x10032ca94: ldr      x9, [x8, #0x10]!
0x10032ca98: mov      x1, x19
0x10032ca9c: mov      x2, x20
0x10032caa0: blraa    x9, x8
0x10032caa4: bl       #0x100338cec  ; -> 0x100338cec
0x10032caa8: mov      x29, x29
0x10032caac: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032cab0: mov      x21, x0
0x10032cab4: ldr      x22, [x22, #0x28]
0x10032cab8: sub      x8, x22, #1
0x10032cabc: cmn      x8, #3
0x10032cac0: b.hi     #0x10032cb04
0x10032cac4: mov      x0, x21
0x10032cac8: bl       #0x10034f11c  ; -> 0x10034f11c
0x10032cacc: cbz      w0, #0x10032cb04  ; -> 0x10032cb04
0x10032cad0: strh     wzr, [sp]
0x10032cad4: adrp     x0, #0x100000000
0x10032cad8: add      x0, x0, #0
0x10032cadc: adrp     x4, #0x1003c8000
0x10032cae0: add      x4, x4, #0x245  ; STR 'CreateActivationInfoLegacyXPC'
0x10032cae4: adrp     x5, #0x1003c8000
0x10032cae8: add      x5, x5, #0x1ec  ; STR ' enableTelemetry=YES '
0x10032caec: mov      x6, sp
0x10032caf0: mov      x1, x21
0x10032caf4: mov      w2, #2
0x10032caf8: mov      x3, x22
0x10032cafc: mov      w7, #2
0x10032cb00: bl       #0x10034e87c  ; -> 0x10034e87c
0x10032cb04: mov      x0, x21
0x10032cb08: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032cb0c: mov      x0, x20
0x10032cb10: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032cb14: mov      x0, x19
0x10032cb18: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032cb1c: ldp      x29, x30, [sp, #0x30]
0x10032cb20: ldp      x20, x19, [sp, #0x20]
0x10032cb24: ldp      x22, x21, [sp, #0x10]
0x10032cb28: add      sp, sp, #0x40
0x10032cb2c: retab    
0x10032cb30: pacibsp  
0x10032cb34: sub      sp, sp, #0x70
0x10032cb38: stp      x24, x23, [sp, #0x30]
0x10032cb3c: stp      x22, x21, [sp, #0x40]
0x10032cb40: stp      x20, x19, [sp, #0x50]
0x10032cb44: stp      x29, x30, [sp, #0x60]
0x10032cb48: add      x29, sp, #0x60
0x10032cb4c: mov      x19, x0
0x10032cb50: adrp     x8, #0x1003fb000
0x10032cb54: ldr      x8, [x8, #0x4a8]
0x10032cb58: ldr      x8, [x8]
0x10032cb5c: str      x8, [sp, #0x28]
0x10032cb60: ldr      x8, [x0, #0x20]
0x10032cb64: adrp     x0, #0x1003c0000
0x10032cb68: add      x0, x0, #0x993  ; STR '-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke'
0x10032cb6c: str      x8, [sp]
0x10032cb70: adrp     x2, #0x1003f7000
0x10032cb74: add      x2, x2, #0x728  ; STR '\'
0x10032cb78: mov      w1, #1
0x10032cb7c: bl       #0x1002d7aec  ; -> 0x1002d7aec
0x10032cb80: ldr      x0, [x19, #0x28]
0x10032cb84: bl       #0x1003501c0  ; -> 0x1003501c0
0x10032cb88: mov      x29, x29
0x10032cb8c: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032cb90: mov      x20, x0
0x10032cb94: bl       #0x100002290  ; -> 0x100002290
0x10032cb98: mov      x21, x0
0x10032cb9c: mov      x0, x20
0x10032cba0: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032cba4: tbz      w21, #0, #0x10032cc68
0x10032cba8: ldr      x8, [x19, #0x30]
0x10032cbac: cbz      x8, #0x10032cc8c  ; -> 0x10032cc8c
0x10032cbb0: adrp     x9, #0x1003d1000
0x10032cbb4: add      x9, x9, #0x9b0  ; STR 'HQ?'
0x10032cbb8: ldr      x9, [x9]
0x10032cbbc: stp      x9, x8, [sp, #0x18]
0x10032cbc0: adrp     x8, #0x1003fb000
0x10032cbc4: ldr      x0, [x8, #0x138]
0x10032cbc8: add      x2, sp, #0x20  ; ptr 0x1003f7020
0x10032cbcc: add      x3, sp, #0x18
0x10032cbd0: mov      w4, #1
0x10032cbd4: bl       #0x100350540  ; -> 0x100350540
0x10032cbd8: mov      x29, x29
0x10032cbdc: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032cbe0: mov      x20, x0
0x10032cbe4: ldr      x0, [x19, #0x28]
0x10032cbe8: bl       #0x1003501c0  ; -> 0x1003501c0
0x10032cbec: mov      x29, x29
0x10032cbf0: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032cbf4: mov      x23, x0
0x10032cbf8: str      xzr, [sp, #0x10]
0x10032cbfc: add      x2, sp, #0x10  ; ptr 0x1003f7010
0x10032cc00: mov      x1, x20
0x10032cc04: bl       #0x1002df33c  ; -> 0x1002df33c
0x10032cc08: mov      x29, x29
0x10032cc0c: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032cc10: mov      x22, x0
0x10032cc14: ldr      x0, [sp, #0x10]
0x10032cc18: bl       #0x10034f01c  ; -> 0x10034f01c
0x10032cc1c: mov      x21, x0
0x10032cc20: mov      x0, x23
0x10032cc24: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032cc28: cbz      x22, #0x10032cd30  ; -> 0x10032cd30
0x10032cc2c: mov      x0, x22
0x10032cc30: bl       #0x10033a34c  ; -> 0x10033a34c
0x10032cc34: mov      x29, x29
0x10032cc38: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032cc3c: mov      x23, x0
0x10032cc40: adrp     x0, #0x1003c0000
0x10032cc44: add      x0, x0, #0x993  ; STR '-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke'
0x10032cc48: str      x23, [sp]
0x10032cc4c: adrp     x2, #0x1003f7000
0x10032cc50: add      x2, x2, #0x628  ; STR '\'
0x10032cc54: mov      w1, #0
0x10032cc58: bl       #0x1002d7aec  ; -> 0x1002d7aec
0x10032cc5c: mov      x0, x23
0x10032cc60: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032cc64: b        #0x10032cccc  ; -> 0x10032cccc
0x10032cc68: adrp     x8, #0x1003d1000
0x10032cc6c: add      x8, x8, #0x120  ; ptr 0x1003d1120
0x10032cc70: ldr      x2, [x8]
0x10032cc74: adrp     x0, #0x1003c0000
0x10032cc78: add      x0, x0, #0x993  ; STR '-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke'
0x10032cc7c: adrp     x5, #0x1003f7000
0x10032cc80: add      x5, x5, #0x508  ; STR '\'
0x10032cc84: mov      w1, #0x3f8
0x10032cc88: b        #0x10032ccac  ; -> 0x10032ccac
0x10032cc8c: adrp     x8, #0x1003d1000
0x10032cc90: add      x8, x8, #0x120  ; ptr 0x1003d1120
0x10032cc94: ldr      x2, [x8]
0x10032cc98: adrp     x0, #0x1003c0000
0x10032cc9c: add      x0, x0, #0x993  ; STR '-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke'
0x10032cca0: adrp     x5, #0x1003f7000
0x10032cca4: add      x5, x5, #0x548  ; STR '\'
0x10032cca8: mov      w1, #0x3fd
0x10032ccac: mov      x3, #-1
0x10032ccb0: mov      x4, #0
0x10032ccb4: bl       #0x1002d7bd0  ; -> 0x1002d7bd0
0x10032ccb8: mov      x29, x29
0x10032ccbc: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032ccc0: mov      x21, x0
0x10032ccc4: mov      x22, #0
0x10032ccc8: mov      x20, #0
0x10032cccc: ldr      x0, [x19, #0x38]
0x10032ccd0: cbz      x0, #0x10032cce8  ; -> 0x10032cce8
0x10032ccd4: mov      x8, x0
0x10032ccd8: ldr      x9, [x8, #0x10]!
0x10032ccdc: mov      x1, x22
0x10032cce0: mov      x2, x21
## session-gen fn for 'Failed to process handshake response message' head 0x100329cc4 @ 0x100329cc4
0x100329cc4: pacibsp  
0x100329cc8: sub      sp, sp, #0x50
0x100329ccc: stp      x24, x23, [sp, #0x10]
0x100329cd0: stp      x22, x21, [sp, #0x20]
0x100329cd4: stp      x20, x19, [sp, #0x30]
0x100329cd8: stp      x29, x30, [sp, #0x40]
0x100329cdc: add      x29, sp, #0x40
0x100329ce0: mov      x19, x0
0x100329ce4: ldr      x0, [x0, #0x20]
0x100329ce8: bl       #0x100351a20  ; -> 0x100351a20
0x100329cec: cbz      x0, #0x100329d88  ; -> 0x100329d88
0x100329cf0: ldr      x0, [x19, #0x20]
0x100329cf4: bl       #0x100351a20  ; -> 0x100351a20
0x100329cf8: mov      x20, x0
0x100329cfc: ldr      x0, [x19, #0x28]
0x100329d00: bl       #0x10034f02c  ; -> 0x10034f02c
0x100329d04: bl       #0x10034fae0  ; -> 0x10034fae0
0x100329d08: mov      x21, x0
0x100329d0c: ldr      x0, [x19, #0x28]
0x100329d10: bl       #0x1003511c0  ; -> 0x1003511c0
0x100329d14: mov      x22, x0
0x100329d18: ldr      x0, [x19, #0x30]
0x100329d1c: bl       #0x10034f02c  ; -> 0x10034f02c
0x100329d20: bl       #0x10034fae0  ; -> 0x10034fae0
0x100329d24: mov      x23, x0
0x100329d28: ldr      x0, [x19, #0x30]
0x100329d2c: bl       #0x1003511c0  ; -> 0x1003511c0
0x100329d30: mov      x4, x0
0x100329d34: mov      x0, x20
0x100329d38: mov      x1, x21
0x100329d3c: mov      x2, x22
0x100329d40: mov      x3, x23
0x100329d44: bl       #0x1003413b8  ; -> 0x1003413b8
0x100329d48: ldr      x8, [x19, #0x40]
0x100329d4c: ldr      x8, [x8, #8]
0x100329d50: str      w0, [x8, #0x18]
0x100329d54: ldr      x8, [x19, #0x40]
0x100329d58: ldr      x8, [x8, #8]
0x100329d5c: ldr      w8, [x8, #0x18]
0x100329d60: mov      w9, #-0xa795
0x100329d64: cmp      w8, w9
0x100329d68: ccmp     w8, #0, #4, ne
0x100329d6c: b.ne     #0x100329dac  ; -> 0x100329dac
0x100329d70: ldp      x29, x30, [sp, #0x40]
0x100329d74: ldp      x20, x19, [sp, #0x30]
0x100329d78: ldp      x22, x21, [sp, #0x20]
0x100329d7c: ldp      x24, x23, [sp, #0x10]
0x100329d80: add      sp, sp, #0x50
0x100329d84: retab    
0x100329d88: adrp     x8, #0x1003d1000
0x100329d8c: add      x8, x8, #0x120  ; ptr 0x1003d1120
0x100329d90: ldr      x2, [x8]
0x100329d94: adrp     x0, #0x1003c0000
0x100329d98: add      x0, x0, #0x155  ; STR '-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke'
0x100329d9c: adrp     x5, #0x1003f7000
0x100329da0: add      x5, x5, #0x3a8  ; STR '\'
0x100329da4: mov      w1, #0x1a9
0x100329da8: b        #0x100329e20  ; -> 0x100329e20
0x100329dac: ldr      x0, [x19, #0x20]
0x100329db0: bl       #0x1003501c0  ; -> 0x1003501c0
0x100329db4: mov      x29, x29
0x100329db8: bl       #0x10034f04c  ; -> 0x10034f04c
0x100329dbc: mov      x20, x0
0x100329dc0: ldr      x8, [x19, #0x40]
0x100329dc4: ldr      x8, [x8, #8]
0x100329dc8: ldrsw    x2, [x8, #0x18]
0x100329dcc: adrp     x21, #0x1003c0000
0x100329dd0: add      x21, x21, #0x155  ; STR '-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke'
0x100329dd4: mov      w1, #7
0x100329dd8: mov      x3, x21
0x100329ddc: mov      w4, #0x1b4
0x100329de0: mov      x5, #0
0x100329de4: mov      x6, #0
0x100329de8: bl       #0x10030dbb0  ; -> 0x10030dbb0
0x100329dec: mov      x0, x20
0x100329df0: bl       #0x10034f00c  ; -> 0x10034f00c
0x100329df4: adrp     x8, #0x1003d1000
0x100329df8: add      x8, x8, #0x120  ; ptr 0x1003d1120
0x100329dfc: ldr      x2, [x8]
0x100329e00: ldr      x8, [x19, #0x40]
0x100329e04: ldr      x8, [x8, #8]
0x100329e08: ldr      w8, [x8, #0x18]
0x100329e0c: str      x8, [sp]
0x100329e10: adrp     x5, #0x1003f7000
0x100329e14: add      x5, x5, #0x3c8  ; STR '\'
0x100329e18: mov      x0, x21
0x100329e1c: mov      w1, #0x1b5
0x100329e20: mov      x3, #-1
0x100329e24: mov      x4, #0
0x100329e28: bl       #0x100321bf8  ; -> 0x100321bf8
0x100329e2c: mov      x29, x29
0x100329e30: bl       #0x10034f04c  ; -> 0x10034f04c
0x100329e34: ldr      x8, [x19, #0x38]
0x100329e38: ldr      x9, [x8, #8]
0x100329e3c: ldr      x8, [x9, #0x28]
0x100329e40: str      x0, [x9, #0x28]
0x100329e44: mov      x0, x8
0x100329e48: ldp      x29, x30, [sp, #0x40]
0x100329e4c: ldp      x20, x19, [sp, #0x30]
0x100329e50: ldp      x22, x21, [sp, #0x20]
0x100329e54: ldp      x24, x23, [sp, #0x10]
0x100329e58: add      sp, sp, #0x50
0x100329e5c: autibsp  
0x100329e60: eor      x16, x30, x30, lsl #1
0x100329e64: tbz      x16, #0x3e, #0x100329e6c
0x100329e68: brk      #0xc471
0x100329e6c: b        #0x10034f00c  ; -> 0x10034f00c
0x100329e70: pacibsp  
0x100329e74: stp      x20, x19, [sp, #-0x20]!
0x100329e78: stp      x29, x30, [sp, #0x10]
0x100329e7c: add      x29, sp, #0x10
0x100329e80: mov      x19, x1
0x100329e84: mov      x20, x0
0x100329e88: ldr      x0, [x1, #0x20]
0x100329e8c: bl       #0x10034f01c  ; -> 0x10034f01c
0x100329e90: ldr      x0, [x19, #0x28]
0x100329e94: bl       #0x10034f01c  ; -> 0x10034f01c
0x100329e98: ldr      x0, [x19, #0x30]
0x100329e9c: bl       #0x10034f01c  ; -> 0x10034f01c
0x100329ea0: ldr      x1, [x19, #0x38]
0x100329ea4: add      x0, x20, #0x38  ; STR ' generateSession:]'
0x100329ea8: mov      w2, #8
0x100329eac: bl       #0x10034e74c  ; -> 0x10034e74c
0x100329eb0: ldr      x1, [x19, #0x40]
0x100329eb4: add      x0, x20, #0x40  ; STR 'eSession:]'
0x100329eb8: mov      w2, #8
0x100329ebc: ldp      x29, x30, [sp, #0x10]
0x100329ec0: ldp      x20, x19, [sp], #0x20
0x100329ec4: autibsp  
0x100329ec8: eor      x16, x30, x30, lsl #1
0x100329ecc: tbz      x16, #0x3e, #0x100329ed4
0x100329ed0: brk      #0xc471
0x100329ed4: b        #0x10034e74c  ; -> 0x10034e74c
0x100329ed8: pacibsp  
0x100329edc: stp      x20, x19, [sp, #-0x20]!
0x100329ee0: stp      x29, x30, [sp, #0x10]
0x100329ee4: add      x29, sp, #0x10
0x100329ee8: mov      x19, x0
0x100329eec: ldr      x0, [x0, #0x40]
0x100329ef0: mov      w1, #8
0x100329ef4: bl       #0x10034e75c  ; -> 0x10034e75c
0x100329ef8: ldr      x0, [x19, #0x38]
0x100329efc: mov      w1, #8
0x100329f00: bl       #0x10034e75c  ; -> 0x10034e75c
0x100329f04: ldr      x0, [x19, #0x30]
0x100329f08: bl       #0x10034f00c  ; -> 0x10034f00c
0x100329f0c: ldr      x0, [x19, #0x28]
0x100329f10: bl       #0x10034f00c  ; -> 0x10034f00c
0x100329f14: ldr      x0, [x19, #0x20]
0x100329f18: ldp      x29, x30, [sp, #0x10]
0x100329f1c: ldp      x20, x19, [sp], #0x20
0x100329f20: autibsp  
0x100329f24: eor      x16, x30, x30, lsl #1
0x100329f28: tbz      x16, #0x3e, #0x100329f30
0x100329f2c: brk      #0xc471
0x100329f30: b        #0x10034f00c  ; -> 0x10034f00c
0x100329f34: pacibsp  
0x100329f38: sub      sp, sp, #0xe0
0x100329f3c: stp      x24, x23, [sp, #0xa0]
0x100329f40: stp      x22, x21, [sp, #0xb0]
0x100329f44: stp      x20, x19, [sp, #0xc0]
0x100329f48: stp      x29, x30, [sp, #0xd0]
0x100329f4c: add      x29, sp, #0xd0
0x100329f50: mov      x21, x4
0x100329f54: mov      x20, x3
0x100329f58: mov      x22, x0
0x100329f5c: mov      x0, x2
0x100329f60: bl       #0x10034f01c  ; -> 0x10034f01c
0x100329f64: mov      x19, x0
0x100329f68: mov      x0, x20
0x100329f6c: bl       #0x10034f01c  ; -> 0x10034f01c
0x100329f70: mov      x20, x0
0x100329f74: sub      x8, x29, #0x60
0x100329f78: stp      xzr, x8, [x29, #-0x60]
0x100329f7c: adrp     x9, #0x100353000
0x100329f80: ldr      d0, [x9, #0x8c8]
0x100329f84: stur     d0, [x29, #-0x50]
0x100329f88: add      x9, x8, #0x18  ; ptr 0x100353018
0x100329f8c: adrp     x16, #0x100329000
0x100329f90: add      x16, x16, #0xa6c  ; ptr 0x100329a6c
0x100329f94: pacia    x16, x9
0x100329f98: stur     x16, [x29, #-0x48]
0x100329f9c: add      x8, x8, #0x20  ; STR '8"1'
0x100329fa0: adrp     x16, #0x100006000
0x100329fa4: add      x16, x16, #0x578  ; ptr 0x100006578
0x100329fa8: pacia    x16, x8
0x100329fac: stp      x16, xzr, [x29, #-0x40]
0x100329fb0: add      x8, sp, #0x50  ; ptr 0x1003d1050
0x100329fb4: stp      xzr, x8, [sp, #0x50]
0x100329fb8: adrp     x8, #0x100353000
0x100329fbc: ldr      d0, [x8, #0xf40]
0x100329fc0: str      d0, [sp, #0x60]
0x100329fc4: str      wzr, [sp, #0x68]
0x100329fc8: cbz      x19, #0x10032a090  ; -> 0x10032a090
0x100329fcc: cbz      x20, #0x10032a090  ; -> 0x10032a090
0x100329fd0: mov      x0, x22
0x100329fd4: bl       #0x100351a60  ; -> 0x100351a60
0x100329fd8: mov      x29, x29
0x100329fdc: bl       #0x10034f04c  ; -> 0x10034f04c
0x100329fe0: mov      x23, x0
0x100329fe4: add      x8, sp, #8
0x100329fe8: adrp     x16, #0x1003fb000
0x100329fec: ldr      x16, [x16, #0x498]
0x100329ff0: mov      x17, x8
0x100329ff4: movk     x17, #0x6ae1, lsl #48
0x100329ff8: pacda    x16, x17
0x100329ffc: str      x16, [sp, #8]
0x10032a000: adrp     x9, #0x100353000
0x10032a004: ldr      d0, [x9, #0x8a0]
0x10032a008: str      d0, [sp, #0x10]
0x10032a00c: add      x8, x8, #0x10  ; ptr 0x100353010
0x10032a010: adrp     x16, #0x10032a000
0x10032a014: add      x16, x16, #0x164  ; ptr 0x10032a164
0x10032a018: pacia    x16, x8
0x10032a01c: adrp     x8, #0x1003d2000
0x10032a020: add      x8, x8, #0x248  ; ptr 0x1003d2248
0x10032a024: stp      x16, x8, [sp, #0x18]
0x10032a028: sub      x8, x29, #0x60
0x10032a02c: str      x22, [sp, #0x28]
0x10032a030: str      x8, [sp, #0x40]
0x10032a034: add      x8, sp, #0x50  ; ptr 0x1003d2050
0x10032a038: str      x8, [sp, #0x48]
0x10032a03c: mov      x0, x19
0x10032a040: bl       #0x10034f01c  ; -> 0x10034f01c
0x10032a044: str      x0, [sp, #0x30]
0x10032a048: mov      x0, x20
0x10032a04c: bl       #0x10034f01c  ; -> 0x10034f01c
0x10032a050: str      x0, [sp, #0x38]
0x10032a054: add      x1, sp, #8
0x10032a058: mov      x0, x23
0x10032a05c: bl       #0x10034ed4c  ; -> 0x10034ed4c
0x10032a060: mov      x0, x23
0x10032a064: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032a068: ldr      x0, [sp, #0x38]
0x10032a06c: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032a070: ldr      x0, [sp, #0x30]
0x10032a074: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032a078: ldur     x8, [x29, #-0x58]
0x10032a07c: ldr      x8, [x8, #0x28]
0x10032a080: cmp      x8, #0
0x10032a084: cset     w22, eq
0x10032a088: cbnz     x21, #0x10032a0e0  ; -> 0x10032a0e0
0x10032a08c: b        #0x10032a0f4  ; -> 0x10032a0f4
0x10032a090: adrp     x8, #0x1003d1000
0x10032a094: add      x8, x8, #0x120  ; ptr 0x1003d1120
0x10032a098: ldr      x2, [x8]
0x10032a09c: adrp     x0, #0x1003c0000
0x10032a0a0: add      x0, x0, #0x21d  ; STR '-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]'
0x10032a0a4: adrp     x5, #0x1003ec000
0x10032a0a8: add      x5, x5, #0xea8  ; STR '\'
0x10032a0ac: mov      w1, #0x1d5
0x10032a0b0: mov      x3, #-2
0x10032a0b4: mov      x4, #0
0x10032a0b8: bl       #0x100321bf8  ; -> 0x100321bf8
0x10032a0bc: mov      x29, x29
0x10032a0c0: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032a0c4: ldur     x9, [x29, #-0x58]
0x10032a0c8: ldr      x8, [x9, #0x28]
0x10032a0cc: str      x0, [x9, #0x28]
0x10032a0d0: mov      x0, x8
0x10032a0d4: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032a0d8: mov      w22, #0
0x10032a0dc: cbz      x21, #0x10032a0f4  ; -> 0x10032a0f4
0x10032a0e0: tbnz     w22, #0, #0x10032a0f4
0x10032a0e4: ldur     x8, [x29, #-0x58]
0x10032a0e8: ldr      x0, [x8, #0x28]
0x10032a0ec: bl       #0x10034f02c  ; -> 0x10034f02c
0x10032a0f0: str      x0, [x21]
0x10032a0f4: add      x0, sp, #0x50  ; STR 'd to create handshake request message: %d'
0x10032a0f8: mov      w1, #8
0x10032a0fc: bl       #0x10034e75c  ; -> 0x10034e75c
0x10032a100: sub      x0, x29, #0x60
0x10032a104: mov      w1, #8
0x10032a108: bl       #0x10034e75c  ; -> 0x10034e75c
0x10032a10c: ldur     x0, [x29, #-0x38]
0x10032a110: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032a114: mov      x0, x20
0x10032a118: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032a11c: mov      x0, x19
0x10032a120: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032a124: mov      x0, x22
0x10032a128: ldp      x29, x30, [sp, #0xd0]
0x10032a12c: ldp      x20, x19, [sp, #0xc0]
0x10032a130: ldp      x22, x21, [sp, #0xb0]
0x10032a134: ldp      x24, x23, [sp, #0xa0]
0x10032a138: add      sp, sp, #0xe0
0x10032a13c: retab    
0x10032a140: mov      x19, x0
0x10032a144: add      x0, sp, #0x50  ; STR 'd to create handshake request message: %d'
0x10032a148: mov      w1, #8
0x10032a14c: bl       #0x10034e75c  ; -> 0x10034e75c
0x10032a150: sub      x0, x29, #0x60
0x10032a154: mov      w1, #8
0x10032a158: bl       #0x10034e75c  ; -> 0x10034e75c
0x10032a15c: mov      x0, x19
0x10032a160: bl       #0x10034e7cc  ; -> 0x10034e7cc
0x10032a164: pacibsp  
0x10032a168: sub      sp, sp, #0x50
0x10032a16c: stp      x24, x23, [sp, #0x10]
0x10032a170: stp      x22, x21, [sp, #0x20]
0x10032a174: stp      x20, x19, [sp, #0x30]
0x10032a178: stp      x29, x30, [sp, #0x40]
0x10032a17c: add      x29, sp, #0x40
0x10032a180: mov      x19, x0
0x10032a184: ldr      x0, [x0, #0x20]
0x10032a188: bl       #0x100351a20  ; -> 0x100351a20
0x10032a18c: cbz      x0, #0x10032a2c4  ; -> 0x10032a2c4
0x10032a190: ldr      x0, [x19, #0x20]
0x10032a194: bl       #0x100351a20  ; -> 0x100351a20
0x10032a198: mov      x20, x0
0x10032a19c: ldr      x0, [x19, #0x28]
0x10032a1a0: bl       #0x10034f02c  ; -> 0x10034f02c
0x10032a1a4: bl       #0x10034fae0  ; -> 0x10034fae0
0x10032a1a8: mov      x21, x0
0x10032a1ac: ldr      x0, [x19, #0x28]
0x10032a1b0: bl       #0x1003511c0  ; -> 0x1003511c0
0x10032a1b4: mov      x22, x0
0x10032a1b8: ldr      x0, [x19, #0x30]
0x10032a1bc: bl       #0x10034f02c  ; -> 0x10034f02c
0x10032a1c0: bl       #0x10034fae0  ; -> 0x10034fae0
0x10032a1c4: mov      x23, x0
0x10032a1c8: ldr      x0, [x19, #0x30]
0x10032a1cc: bl       #0x1003511c0  ; -> 0x1003511c0
0x10032a1d0: mov      x4, x0
0x10032a1d4: mov      x0, x20
0x10032a1d8: mov      x1, x21
0x10032a1dc: mov      x2, x22
0x10032a1e0: mov      x3, x23
0x10032a1e4: bl       #0x100340d54  ; -> 0x100340d54
0x10032a1e8: ldr      x8, [x19, #0x40]
0x10032a1ec: ldr      x8, [x8, #8]
0x10032a1f0: str      w0, [x8, #0x18]
0x10032a1f4: ldr      x8, [x19, #0x40]
0x10032a1f8: ldr      x8, [x8, #8]
0x10032a1fc: ldr      w8, [x8, #0x18]
0x10032a200: cbz      w8, #0x10032a334  ; -> 0x10032a334
0x10032a204: ldr      x0, [x19, #0x20]
0x10032a208: bl       #0x1003501c0  ; -> 0x1003501c0
0x10032a20c: mov      x29, x29
0x10032a210: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032a214: mov      x20, x0
0x10032a218: ldr      x8, [x19, #0x40]
0x10032a21c: ldr      x8, [x8, #8]
0x10032a220: ldrsw    x2, [x8, #0x18]
0x10032a224: adrp     x21, #0x1003c0000
0x10032a228: add      x21, x21, #0x276  ; STR '-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke'
0x10032a22c: mov      w1, #6
0x10032a230: mov      x3, x21
0x10032a234: mov      w4, #0x1e7
0x10032a238: mov      x5, #0
0x10032a23c: mov      x6, #0
0x10032a240: bl       #0x10030dbb0  ; -> 0x10030dbb0
0x10032a244: mov      x0, x20
0x10032a248: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032a24c: adrp     x8, #0x1003d1000
0x10032a250: add      x8, x8, #0x120  ; ptr 0x1003d1120
0x10032a254: ldr      x22, [x8]
0x10032a258: ldr      x0, [x19, #0x30]
0x10032a25c: mov      x2, #0
0x10032a260: bl       #0x10034faa0  ; -> 0x10034faa0
0x10032a264: mov      x29, x29
0x10032a268: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032a26c: mov      x20, x0
0x10032a270: ldr      x8, [x19, #0x40]
0x10032a274: ldr      x8, [x8, #8]
0x10032a278: ldr      w8, [x8, #0x18]
0x10032a27c: stp      x0, x8, [sp]
0x10032a280: adrp     x5, #0x1003f7000
0x10032a284: add      x5, x5, #0x3e8  ; STR '\'
0x10032a288: mov      x0, x21
0x10032a28c: mov      w1, #0x1e8
0x10032a290: mov      x2, x22
0x10032a294: mov      x3, #-0xf
0x10032a298: mov      x4, #0
0x10032a29c: bl       #0x100321bf8  ; -> 0x100321bf8
0x10032a2a0: mov      x29, x29
0x10032a2a4: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032a2a8: ldr      x8, [x19, #0x38]
0x10032a2ac: ldr      x9, [x8, #8]
0x10032a2b0: ldr      x8, [x9, #0x28]
0x10032a2b4: str      x0, [x9, #0x28]
0x10032a2b8: mov      x0, x8
0x10032a2bc: bl       #0x10034f00c  ; -> 0x10034f00c
0x10032a2c0: b        #0x10032a308  ; -> 0x10032a308
0x10032a2c4: adrp     x8, #0x1003d1000
0x10032a2c8: add      x8, x8, #0x120  ; ptr 0x1003d1120
0x10032a2cc: ldr      x2, [x8]
0x10032a2d0: adrp     x0, #0x1003c0000
0x10032a2d4: add      x0, x0, #0x276  ; STR '-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke'
0x10032a2d8: adrp     x5, #0x1003f7000
0x10032a2dc: add      x5, x5, #0x3a8  ; STR '\'
0x10032a2e0: mov      w1, #0x1dc
0x10032a2e4: mov      x3, #-1
0x10032a2e8: mov      x4, #0
0x10032a2ec: bl       #0x100321bf8  ; -> 0x100321bf8
0x10032a2f0: mov      x29, x29
0x10032a2f4: bl       #0x10034f04c  ; -> 0x10034f04c
0x10032a2f8: ldr      x8, [x19, #0x38]
0x10032a2fc: ldr      x8, [x8, #8]
0x10032a300: ldr      x20, [x8, #0x28]