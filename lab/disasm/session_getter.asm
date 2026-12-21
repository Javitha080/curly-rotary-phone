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