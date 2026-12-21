0x1002e5ac8: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e5acc: add      x0, x0, #0x299  ; c@"init_lockdown_server_block_invoke"
0x1002e5ad0: ldr      x8, [sp, #0x28]
0x1002e5ad4: stp      x19, x8, [sp]
0x1002e5ad8: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002e5adc: add      x2, x2, #0x188  ; cf@"Host connection (%@): %@"
0x1002e5ae0: mov      w1, #0
0x1002e5ae4: bl       #0x1002d7aec  ; _maLog+0x0  ; ___init_lockdown_server_block_invoke+0x524
0x1002e5ae8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5aec: add      x8, x8, #0x558  ; c@"h@?"
0x1002e5af0: ldr      x2, [x8]  ; -> cf@"CreateActivationInfoRequest"
0x1002e5af4: ldr      x0, [sp, #0x28]
0x1002e5af8: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0x538
0x1002e5afc: tbnz     w0, #0, #0x1002e5b18
0x1002e5b00: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5b04: add      x8, x8, #0x570  ; _kMACreateTunnel1ActivationInfoRequest+0x0
0x1002e5b08: ldr      x2, [x8]  ; -> cf@"CreateTunnel1ActivationInfoRequest"
0x1002e5b0c: ldr      x0, [sp, #0x28]
0x1002e5b10: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0x550
0x1002e5b14: cbz      w0, #0x1002e5d0c
0x1002e5b18: cbz      w21, #0x1002e5bbc
0x1002e5b1c: ldr      x21, [x20, #0x20]
0x1002e5b20: add      x8, sp, #0x208
0x1002e5b24: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e5b28: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e5b2c: mov      x17, x8
0x1002e5b30: movk     x17, #0x6ae1, lsl #48
0x1002e5b34: pacda    x16, x17
0x1002e5b38: str      x16, [sp, #0x208]
0x1002e5b3c: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e5b40: ldr      d0, [x9, #0x8a0]
0x1002e5b44: str      d0, [sp, #0x210]
0x1002e5b48: add      x8, x8, #0x10
0x1002e5b4c: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e5b50: add      x16, x16, #0x548  ; ___init_lockdown_server_block_invoke_2+0x0
0x1002e5b54: pacia    x16, x8
0x1002e5b58: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e5b5c: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e5b60: str      x16, [sp, #0x218]
0x1002e5b64: str      x8, [sp, #0x220]
0x1002e5b68: sub      x8, x29, #0xe8
0x1002e5b6c: sub      x9, x29, #0xb8
0x1002e5b70: str      x8, [sp, #0x230]
0x1002e5b74: str      x9, [sp, #0x238]
0x1002e5b78: ldr      x8, [sp, #0x30]
0x1002e5b7c: str      x8, [sp, #0x240]
0x1002e5b80: mov      x0, x19
0x1002e5b84: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0x5c4
0x1002e5b88: str      x0, [sp, #0x228]
0x1002e5b8c: add      x2, sp, #0x208
0x1002e5b90: mov      x0, x21
0x1002e5b94: bl       #0x100350060  ; objc_msgSend$createActivationInfoWithCompletionBlock:  ; ___init_lockdown_server_block_invoke+0x5d4
0x1002e5b98: mov      x25, #0
0x1002e5b9c: mov      x22, #0
0x1002e5ba0: mov      x23, #0
0x1002e5ba4: mov      x28, #0
0x1002e5ba8: mov      x27, #0
0x1002e5bac: mov      x21, #0
0x1002e5bb0: mov      x26, #0
0x1002e5bb4: ldr      x0, [sp, #0x228]
0x1002e5bb8: b        #0x1002e5c8c
0x1002e5bbc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5bc0: add      x8, x8, #0x648  ; _kMAValueKey+0x0
0x1002e5bc4: ldr      x2, [x8]  ; -> cf@"Value"
0x1002e5bc8: ldr      x0, [sp, #0x20]
0x1002e5bcc: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0x60c