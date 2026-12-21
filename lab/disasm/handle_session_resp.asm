0x100329cd0: stp      x22, x21, [sp, #0x20]
0x100329cd4: stp      x20, x19, [sp, #0x30]
0x100329cd8: stp      x29, x30, [sp, #0x40]
0x100329cdc: add      x29, sp, #0x40
0x100329ce0: mov      x19, x0
0x100329ce4: ldr      x0, [x0, #0x20]
0x100329ce8: bl       #0x100351a20  ; objc_msgSend$session  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x24
0x100329cec: cbz      x0, #0x100329d88
0x100329cf0: ldr      x0, [x19, #0x20]
0x100329cf4: bl       #0x100351a20  ; objc_msgSend$session  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x30
0x100329cf8: mov      x20, x0
0x100329cfc: ldr      x0, [x19, #0x28]
0x100329d00: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x3c
0x100329d04: bl       #0x10034fae0  ; objc_msgSend$bytes  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x40
0x100329d08: mov      x21, x0
0x100329d0c: ldr      x0, [x19, #0x28]
0x100329d10: bl       #0x1003511c0  ; objc_msgSend$length  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x4c
0x100329d14: mov      x22, x0
0x100329d18: ldr      x0, [x19, #0x30]
0x100329d1c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x58
0x100329d20: bl       #0x10034fae0  ; objc_msgSend$bytes  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x5c
0x100329d24: mov      x23, x0
0x100329d28: ldr      x0, [x19, #0x30]
0x100329d2c: bl       #0x1003511c0  ; objc_msgSend$length  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x68
0x100329d30: mov      x4, x0
0x100329d34: mov      x0, x20
0x100329d38: mov      x1, x21
0x100329d3c: mov      x2, x22
0x100329d40: mov      x3, x23
0x100329d44: bl       #0x1003413b8  ; _xtiKg+0x0  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x80
0x100329d48: ldr      x8, [x19, #0x40]
0x100329d4c: ldr      x8, [x8, #8]
0x100329d50: str      w0, [x8, #0x18]
0x100329d54: ldr      x8, [x19, #0x40]
0x100329d58: ldr      x8, [x8, #8]
0x100329d5c: ldr      w8, [x8, #0x18]
0x100329d60: mov      w9, #-0xa795
0x100329d64: cmp      w8, w9
0x100329d68: ccmp     w8, #0, #4, ne
0x100329d6c: b.ne     #0x100329dac
0x100329d70: ldp      x29, x30, [sp, #0x40]
0x100329d74: ldp      x20, x19, [sp, #0x30]
0x100329d78: ldp      x22, x21, [sp, #0x20]
0x100329d7c: ldp      x24, x23, [sp, #0x10]
0x100329d80: add      sp, sp, #0x50
0x100329d84: retab    
0x100329d88: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100329d8c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100329d90: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100329d94: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x100329d98: add      x0, x0, #0x155  ; c@"-[MobileActivationDaemon handleSessionResponse:withError:]_b"
0x100329d9c: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x100329da0: add      x5, x5, #0x3a8  ; cf@"Invalid session."
0x100329da4: mov      w1, #0x1a9
0x100329da8: b        #0x100329e20
0x100329dac: ldr      x0, [x19, #0x20]
0x100329db0: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0xec
0x100329db4: mov      x29, x29
0x100329db8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0xf4
0x100329dbc: mov      x20, x0
0x100329dc0: ldr      x8, [x19, #0x40]
0x100329dc4: ldr      x8, [x8, #8]  ; -> cf@"com.apple.MobileActivation.ServerErrorDomain"
0x100329dc8: ldrsw    x2, [x8, #0x18]  ; -> c@"GEZERO"
0x100329dcc: adrp     x21, #0x1003c0000  ; page 0x1003c0000