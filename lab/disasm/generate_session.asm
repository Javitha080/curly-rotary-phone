0x100328d08: pacibsp  
0x100328d0c: sub      sp, sp, #0x50
0x100328d10: stp      x22, x21, [sp, #0x20]
0x100328d14: stp      x20, x19, [sp, #0x30]
0x100328d18: stp      x29, x30, [sp, #0x40]
0x100328d1c: add      x29, sp, #0x40
0x100328d20: mov      x20, x2
0x100328d24: mov      x19, x0
0x100328d28: bl       #0x100351a60  ; objc_msgSend$sessionQueue  ; -[MobileActivationDaemon generateSession:]+0x20
0x100328d2c: mov      x29, x29
0x100328d30: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon generateSession:]+0x28
0x100328d34: mov      x21, x0
0x100328d38: bl       #0x10034ec6c  ; __merge_dict_cb.cold.1+0xaac  ; -[MobileActivationDaemon generateSession:]+0x30
0x100328d3c: mov      x0, x21
0x100328d40: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon generateSession:]+0x38
0x100328d44: str      xzr, [sp, #0x18]
0x100328d48: str      wzr, [sp, #0x14]
0x100328d4c: str      xzr, [sp, #8]
0x100328d50: ldr      x8, [x19, #8]
0x100328d54: cbz      x8, #0x100328d6c
0x100328d58: mov      x0, x19
0x100328d5c: bl       #0x1003501a0  ; objc_msgSend$currentSessionDuration  ; -[MobileActivationDaemon generateSession:]+0x54
0x100328d60: tbnz     w20, #0, #0x100328d6c
0x100328d64: cmp      x0, #0x12d
0x100328d68: b.lo     #0x100328dac
0x100328d6c: mov      w0, #4
0x100328d70: bl       #0x10034eb6c  ; __merge_dict_cb.cold.1+0x9ac  ; -[MobileActivationDaemon generateSession:]+0x68
0x100328d74: str      x0, [x19, #0x20]
0x100328d78: add      x0, sp, #8
0x100328d7c: add      x1, sp, #0x18
0x100328d80: add      x2, sp, #0x14
0x100328d84: bl       #0x100340ea8  ; _TcswZQtsc8hw+0x0  ; -[MobileActivationDaemon generateSession:]+0x7c
0x100328d88: cbz      w0, #0x100328de4
0x100328d8c: adrp     x8, #0x1003c0000  ; page 0x1003c0000
0x100328d90: add      x8, x8, #0x20  ; c@"-[MobileActivationDaemon generateSession:]"
0x100328d94: str      x0, [sp]
0x100328d98: adrp     x2, #0x1003f7000  ; page 0x1003f7000
0x100328d9c: add      x2, x2, #0x2c8  ; cf@"Failed to create handshake request message: %d"
0x100328da0: mov      x0, x8
0x100328da4: mov      w1, #0
0x100328da8: bl       #0x1002d7aec  ; _maLog+0x0  ; -[MobileActivationDaemon generateSession:]+0xa0
0x100328dac: mov      x20, #0
0x100328db0: ldr      x0, [sp, #0x18]
0x100328db4: cbz      x0, #0x100328dbc
0x100328db8: bl       #0x10034112c  ; _ewFHQ+0x0  ; -[MobileActivationDaemon generateSession:]+0xb0
0x100328dbc: ldr      x0, [sp, #8]
0x100328dc0: cbz      x0, #0x100328dc8
0x100328dc4: bl       #0x100341278  ; _ZyNF2D9+0x0  ; -[MobileActivationDaemon generateSession:]+0xbc
0x100328dc8: mov      x0, x20
0x100328dcc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon generateSession:]+0xc4
0x100328dd0: ldp      x29, x30, [sp, #0x40]
0x100328dd4: ldp      x20, x19, [sp, #0x30]
0x100328dd8: ldp      x22, x21, [sp, #0x20]
0x100328ddc: add      sp, sp, #0x50
0x100328de0: retab    
0x100328de4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100328de8: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x100328dec: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; -[MobileActivationDaemon generateSession:]+0xe4
0x100328df0: ldr      x2, [sp, #0x18]
0x100328df4: ldr      w3, [sp, #0x14]
0x100328df8: bl       #0x100350a80  ; objc_msgSend$initWithBytes:length:  ; -[MobileActivationDaemon generateSession:]+0xf0
0x100328dfc: mov      x20, x0
0x100328e00: cbz      x0, #0x100328e44
0x100328e04: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x100328e08: add      x0, x0, #0x20  ; c@"-[MobileActivationDaemon generateSession:]"
0x100328e0c: adrp     x2, #0x1003f7000  ; page 0x1003f7000
0x100328e10: add      x2, x2, #0x2e8  ; cf@"Generated new DRM session."
0x100328e14: mov      w1, #0
0x100328e18: bl       #0x1002d7aec  ; _maLog+0x0  ; -[MobileActivationDaemon generateSession:]+0x110
0x100328e1c: ldr      x0, [x19, #8]
0x100328e20: cbz      x0, #0x100328e28
0x100328e24: bl       #0x100341278  ; _ZyNF2D9+0x0  ; -[MobileActivationDaemon generateSession:]+0x11c
0x100328e28: ldr      x8, [sp, #8]
0x100328e2c: str      x8, [x19, #8]
0x100328e30: str      xzr, [sp, #8]
0x100328e34: add      x0, x19, #0x10
0x100328e38: mov      x1, x20
0x100328e3c: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; -[MobileActivationDaemon generateSession:]+0x134
0x100328e40: b        #0x100328db0
0x100328e44: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x100328e48: add      x0, x0, #0x20  ; c@"-[MobileActivationDaemon generateSession:]"
0x100328e4c: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x100328e50: add      x2, x2, #0x1c8  ; cf@"Failed to create data."
0x100328e54: mov      w1, #0
0x100328e58: bl       #0x1002d7aec  ; _maLog+0x0  ; -[MobileActivationDaemon generateSession:]+0x150
0x100328e5c: b        #0x100328db0
0x100328e60: pacibsp  
0x100328e64: stp      x20, x19, [sp, #-0x20]!
0x100328e68: stp      x29, x30, [sp, #0x10]
0x100328e6c: add      x29, sp, #0x10
0x100328e70: mov      x19, x0
0x100328e74: bl       #0x100351a60  ; objc_msgSend$sessionQueue  ; -[MobileActivationDaemon session]+0x14
0x100328e78: mov      x29, x29
0x100328e7c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon session]+0x1c
0x100328e80: mov      x20, x0
0x100328e84: bl       #0x10034ec6c  ; __merge_dict_cb.cold.1+0xaac  ; -[MobileActivationDaemon session]+0x24
0x100328e88: mov      x0, x20
0x100328e8c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon session]+0x2c
0x100328e90: mov      x0, x19
0x100328e94: mov      w2, #0
0x100328e98: bl       #0x100350760  ; objc_msgSend$generateSession:  ; -[MobileActivationDaemon session]+0x38
0x100328e9c: ldr      x0, [x19, #8]
0x100328ea0: ldp      x29, x30, [sp, #0x10]
0x100328ea4: ldp      x20, x19, [sp], #0x20
0x100328ea8: retab    
0x100328eac: pacibsp  
0x100328eb0: stp      x20, x19, [sp, #-0x20]!
0x100328eb4: stp      x29, x30, [sp, #0x10]
0x100328eb8: add      x29, sp, #0x10
0x100328ebc: mov      x19, x0
0x100328ec0: bl       #0x100351a60  ; objc_msgSend$sessionQueue  ; -[MobileActivationDaemon sessionHelloMessage]+0x14
0x100328ec4: mov      x29, x29
0x100328ec8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon sessionHelloMessage]+0x1c
0x100328ecc: mov      x20, x0
0x100328ed0: bl       #0x10034ec6c  ; __merge_dict_cb.cold.1+0xaac  ; -[MobileActivationDaemon sessionHelloMessage]+0x24
0x100328ed4: mov      x0, x20
0x100328ed8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon sessionHelloMessage]+0x2c
0x100328edc: mov      x0, x19
0x100328ee0: mov      w2, #0
0x100328ee4: bl       #0x100350760  ; objc_msgSend$generateSession:  ; -[MobileActivationDaemon sessionHelloMessage]+0x38
0x100328ee8: ldr      x0, [x19, #0x10]
0x100328eec: ldp      x29, x30, [sp, #0x10]
0x100328ef0: ldp      x20, x19, [sp], #0x20
0x100328ef4: autibsp  
0x100328ef8: eor      x16, x30, x30, lsl #1
0x100328efc: tbz      x16, #0x3e, #0x100328f04
0x100328f00: brk      #0xc471
0x100328f04: b        #0x10034f03c
0x100328f08: pacibsp  
0x100328f0c: stp      x22, x21, [sp, #-0x30]!
0x100328f10: stp      x20, x19, [sp, #0x10]
0x100328f14: stp      x29, x30, [sp, #0x20]
0x100328f18: add      x29, sp, #0x20
0x100328f1c: mov      x19, x0
0x100328f20: bl       #0x100352740  ; objc_msgSend$xpcQueue  ; -[MobileActivationDaemon callingProcessName]+0x18
0x100328f24: mov      x29, x29
0x100328f28: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon callingProcessName]+0x20
0x100328f2c: mov      x20, x0
0x100328f30: bl       #0x10034ec6c  ; __merge_dict_cb.cold.1+0xaac  ; -[MobileActivationDaemon callingProcessName]+0x28
0x100328f34: mov      x0, x20
0x100328f38: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon callingProcessName]+0x30
0x100328f3c: mov      x0, x19
0x100328f40: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon callingProcessName]+0x38
0x100328f44: mov      x29, x29
0x100328f48: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon callingProcessName]+0x40
0x100328f4c: mov      x21, x0
0x100328f50: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100328f54: add      x8, x8, #0x830  ; c@"HK?"
0x100328f58: ldr      x20, [x8]  ; -> cf@"HostProcessName"
0x100328f5c: mov      x1, #0
0x100328f60: mov      x2, x20
0x100328f64: bl       #0x1002e20b8  ; _data_ark_exists+0x0  ; -[MobileActivationDaemon callingProcessName]+0x5c
0x100328f68: mov      x22, x0
0x100328f6c: mov      x0, x21
0x100328f70: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon callingProcessName]+0x68
0x100328f74: cbz      w22, #0x100328fb0
0x100328f78: mov      x0, x19
0x100328f7c: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon callingProcessName]+0x74
0x100328f80: mov      x29, x29
0x100328f84: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon callingProcessName]+0x7c
0x100328f88: mov      x21, x0
0x100328f8c: mov      x1, #0
0x100328f90: mov      x2, x20
0x100328f94: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; -[MobileActivationDaemon callingProcessName]+0x8c
0x100328f98: mov      x29, x29
0x100328f9c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon callingProcessName]+0x94
0x100328fa0: mov      x19, x0
0x100328fa4: mov      x0, x21
0x100328fa8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon callingProcessName]+0xa0
0x100328fac: b        #0x100328fc0
0x100328fb0: bl       #0x100339cfc  ; _copy_calling_process_name+0x0  ; -[MobileActivationDaemon callingProcessName]+0xa8
0x100328fb4: mov      x29, x29
0x100328fb8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon callingProcessName]+0xb0
0x100328fbc: mov      x19, x0
0x100328fc0: mov      x0, x19
0x100328fc4: ldp      x29, x30, [sp, #0x20]
0x100328fc8: ldp      x20, x19, [sp, #0x10]
0x100328fcc: ldp      x22, x21, [sp], #0x30
0x100328fd0: autibsp  
0x100328fd4: eor      x16, x30, x30, lsl #1
0x100328fd8: tbz      x16, #0x3e, #0x100328fe0
0x100328fdc: brk      #0xc471
0x100328fe0: b        #0x10034ef5c
0x100328fe4: pacibsp  
0x100328fe8: stp      x20, x19, [sp, #-0x20]!
0x100328fec: stp      x29, x30, [sp, #0x10]
0x100328ff0: add      x29, sp, #0x10
0x100328ff4: mov      x19, x0
0x100328ff8: bl       #0x100352740  ; objc_msgSend$xpcQueue  ; -[MobileActivationDaemon isHostConnection]+0x14
0x100328ffc: mov      x29, x29
0x100329000: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon isHostConnection]+0x1c
0x100329004: mov      x20, x0
0x100329008: bl       #0x10034ec6c  ; __merge_dict_cb.cold.1+0xaac  ; -[MobileActivationDaemon isHostConnection]+0x24
0x10032900c: mov      x0, x20
0x100329010: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon isHostConnection]+0x2c
0x100329014: mov      x0, x19
0x100329018: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon isHostConnection]+0x34
0x10032901c: mov      x29, x29
0x100329020: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon isHostConnection]+0x3c
0x100329024: mov      x19, x0
0x100329028: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032902c: add      x8, x8, #0x830  ; c@"HK?"
0x100329030: ldr      x2, [x8]  ; -> cf@"HostProcessName"
0x100329034: mov      x1, #0
0x100329038: bl       #0x1002e20b8  ; _data_ark_exists+0x0  ; -[MobileActivationDaemon isHostConnection]+0x54
0x10032903c: mov      x20, x0
0x100329040: mov      x0, x19
0x100329044: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon isHostConnection]+0x60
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
0x100329074: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon isEntitled:]+0x1c
0x100329078: mov      x19, x0
0x10032907c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100329080: ldr      x0, [x8, #0x268]  ; -> c@"XT"
0x100329084: bl       #0x100350160  ; objc_msgSend$currentConnection  ; -[MobileActivationDaemon isEntitled:]+0x2c
0x100329088: mov      x29, x29
0x10032908c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon isEntitled:]+0x34
0x100329090: mov      x20, x0
0x100329094: mov      x0, x21
0x100329098: bl       #0x100352740  ; objc_msgSend$xpcQueue  ; -[MobileActivationDaemon isEntitled:]+0x40
0x10032909c: mov      x29, x29
0x1003290a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon isEntitled:]+0x48
0x1003290a4: mov      x21, x0
0x1003290a8: bl       #0x10034ec6c  ; __merge_dict_cb.cold.1+0xaac  ; -[MobileActivationDaemon isEntitled:]+0x50
0x1003290ac: mov      x0, x21
0x1003290b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon isEntitled:]+0x58
0x1003290b4: mov      x21, #0
0x1003290b8: mov      w22, #0
0x1003290bc: cbz      x19, #0x100329100
0x1003290c0: cbz      x20, #0x100329100
0x1003290c4: mov      x0, x20
0x1003290c8: mov      x2, x19
0x1003290cc: bl       #0x1003526a0  ; objc_msgSend$valueForEntitlement:  ; -[MobileActivationDaemon isEntitled:]+0x74
0x1003290d0: mov      x29, x29
0x1003290d4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon isEntitled:]+0x7c
0x1003290d8: mov      x21, x0
0x1003290dc: bl       #0x10000240c  ; _isNSNumber+0x0  ; -[MobileActivationDaemon isEntitled:]+0x84
0x1003290e0: mov      x29, x29
0x1003290e4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon isEntitled:]+0x8c
0x1003290e8: mov      x22, x0
0x1003290ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon isEntitled:]+0x94
0x1003290f0: cbz      x22, #0x100329100
0x1003290f4: mov      x0, x21
0x1003290f8: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; -[MobileActivationDaemon isEntitled:]+0xa0
0x1003290fc: mov      x22, x0
0x100329100: mov      x0, x21
0x100329104: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon isEntitled:]+0xac
0x100329108: mov      x0, x20
0x10032910c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon isEntitled:]+0xb4
0x100329110: mov      x0, x19
0x100329114: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon isEntitled:]+0xbc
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
0x100329148: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon valueForEntitlement:]+0x1c
0x10032914c: mov      x19, x0
0x100329150: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100329154: ldr      x0, [x8, #0x268]  ; -> c@"XT"
0x100329158: bl       #0x100350160  ; objc_msgSend$currentConnection  ; -[MobileActivationDaemon valueForEntitlement:]+0x2c
0x10032915c: mov      x29, x29
0x100329160: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon valueForEntitlement:]+0x34
0x100329164: mov      x20, x0
0x100329168: mov      x0, x21
0x10032916c: bl       #0x100352740  ; objc_msgSend$xpcQueue  ; -[MobileActivationDaemon valueForEntitlement:]+0x40
0x100329170: mov      x29, x29
0x100329174: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon valueForEntitlement:]+0x48
0x100329178: mov      x21, x0
0x10032917c: bl       #0x10034ec6c  ; __merge_dict_cb.cold.1+0xaac  ; -[MobileActivationDaemon valueForEntitlement:]+0x50
0x100329180: mov      x0, x21
0x100329184: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon valueForEntitlement:]+0x58
0x100329188: mov      x21, #0
0x10032918c: cbz      x19, #0x1003291ac
0x100329190: cbz      x20, #0x1003291ac
0x100329194: mov      x0, x20
0x100329198: mov      x2, x19
0x10032919c: bl       #0x1003526a0  ; objc_msgSend$valueForEntitlement:  ; -[MobileActivationDaemon valueForEntitlement:]+0x70
0x1003291a0: mov      x29, x29
0x1003291a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon valueForEntitlement:]+0x78
0x1003291a8: mov      x21, x0
0x1003291ac: mov      x0, x20
0x1003291b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon valueForEntitlement:]+0x84
0x1003291b4: mov      x0, x19
0x1003291b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon valueForEntitlement:]+0x8c
0x1003291bc: mov      x0, x21
0x1003291c0: ldp      x29, x30, [sp, #0x20]
0x1003291c4: ldp      x20, x19, [sp, #0x10]
0x1003291c8: ldp      x22, x21, [sp], #0x30
0x1003291cc: autibsp  
0x1003291d0: eor      x16, x30, x30, lsl #1
0x1003291d4: tbz      x16, #0x3e, #0x1003291dc
0x1003291d8: brk      #0xc471
0x1003291dc: b        #0x10034ef5c
0x1003291e0: pacibsp  
0x1003291e4: sub      sp, sp, #0x40
0x1003291e8: stp      x22, x21, [sp, #0x10]
0x1003291ec: stp      x20, x19, [sp, #0x20]
0x1003291f0: stp      x29, x30, [sp, #0x30]
0x1003291f4: add      x29, sp, #0x30
0x1003291f8: mov      x20, x2
0x1003291fc: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0x1c
0x100329200: mov      x29, x29
0x100329204: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0x24
0x100329208: mov      x22, x0
0x10032920c: str      xzr, [sp, #8]
0x100329210: add      x1, sp, #8
0x100329214: bl       #0x1002dcff0  ; _copyUCRTVersionInformation+0x0  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0x34
0x100329218: mov      x29, x29
0x10032921c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0x3c
0x100329220: mov      x19, x0
0x100329224: ldr      x0, [sp, #8]
0x100329228: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0x48
0x10032922c: mov      x21, x0
0x100329230: mov      x0, x22
0x100329234: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0x54
0x100329238: cbz      x19, #0x100329248
0x10032923c: mov      x0, x19
0x100329240: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0x60
0x100329244: b        #0x10032929c
0x100329248: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032924c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100329250: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100329254: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x100329258: add      x0, x0, #0x95  ; c@"-[MobileActivationDaemon copyUCRTVersionInfoWithError:]"
0x10032925c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100329260: add      x5, x5, #0xde8  ; cf@"Failed to copy UCRT version info."
0x100329264: mov      w1, #0x139
0x100329268: mov      x3, #-1
0x10032926c: mov      x4, x21
0x100329270: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0x90
0x100329274: mov      x29, x29
0x100329278: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0x98
0x10032927c: mov      x22, x0
0x100329280: mov      x0, x21
0x100329284: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0xa4
0x100329288: cbz      x20, #0x100329298
0x10032928c: mov      x0, x22
0x100329290: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0xb0
0x100329294: str      x22, [x20]
0x100329298: mov      x21, x22
0x10032929c: mov      x0, x21
0x1003292a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0xc0
0x1003292a4: mov      x0, x19
0x1003292a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyUCRTVersionInfoWithError:]+0xc8
0x1003292ac: mov      x0, x19
0x1003292b0: ldp      x29, x30, [sp, #0x30]
0x1003292b4: ldp      x20, x19, [sp, #0x20]
0x1003292b8: ldp      x22, x21, [sp, #0x10]
0x1003292bc: add      sp, sp, #0x40
0x1003292c0: retab    