0x100329a7c: pacibsp  
0x100329a80: sub      sp, sp, #0x40
0x100329a84: stp      x22, x21, [sp, #0x10]
0x100329a88: stp      x20, x19, [sp, #0x20]
0x100329a8c: stp      x29, x30, [sp, #0x30]
0x100329a90: add      x29, sp, #0x30
0x100329a94: mov      x19, x0
0x100329a98: ldr      x8, [x0, #0x48]
0x100329a9c: ldr      x8, [x8, #8]
0x100329aa0: ldr      x0, [x8, #0x28]
0x100329aa4: mov      x2, #0
0x100329aa8: bl       #0x10034faa0  ; objc_msgSend$base64EncodedStringWithOptions:  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x2c
0x100329aac: mov      x29, x29
0x100329ab0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x34
0x100329ab4: ldr      x8, [x19, #0x40]
0x100329ab8: ldr      x9, [x8, #8]
0x100329abc: ldr      x8, [x9, #0x28]
0x100329ac0: str      x0, [x9, #0x28]
0x100329ac4: mov      x0, x8
0x100329ac8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x4c
0x100329acc: ldr      x8, [x19, #0x40]
0x100329ad0: ldr      x8, [x8, #8]
0x100329ad4: ldr      x8, [x8, #0x28]
0x100329ad8: cbz      x8, #0x100329b88
0x100329adc: ldp      x0, x2, [x19, #0x20]
0x100329ae0: ldr      x8, [x19, #0x50]
0x100329ae4: ldr      x20, [x8, #8]
0x100329ae8: ldr      x8, [x20, #0x28]!
0x100329aec: str      x8, [sp, #8]
0x100329af0: add      x3, sp, #8
0x100329af4: bl       #0x100351700  ; objc_msgSend$processSUInfo:withError:  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x78
0x100329af8: mov      x21, x0
0x100329afc: ldr      x1, [sp, #8]
0x100329b00: mov      x0, x20
0x100329b04: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x88
0x100329b08: ldr      x0, [x19, #0x30]
0x100329b0c: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x90
0x100329b10: mov      x29, x29
0x100329b14: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x98
0x100329b18: mov      x20, x0
0x100329b1c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100329b20: add      x8, x8, #0x7b0  ; c@"HI?"
0x100329b24: ldr      x2, [x8]  ; -> cf@"PCRTToken"
0x100329b28: tbz      w21, #0, #0x100329c04
0x100329b2c: ldr      x8, [x19, #0x40]
0x100329b30: ldr      x8, [x8, #8]  ; -> cf@"PCRTCollectionString"
0x100329b34: ldr      x3, [x8, #0x28]  ; -> __mh_execute_header+0x7c8
0x100329b38: mov      x0, x20
0x100329b3c: mov      x1, #0
0x100329b40: mov      w4, #1
0x100329b44: bl       #0x1002e1788  ; _data_ark_set+0x0  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0xc8
0x100329b48: mov      x0, x20
0x100329b4c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0xd0
0x100329b50: ldr      x0, [x19, #0x30]
0x100329b54: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0xd8
0x100329b58: mov      x29, x29
0x100329b5c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0xe0
0x100329b60: mov      x20, x0
0x100329b64: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100329b68: add      x8, x8, #0x7c8  ; _kMACollectionLastPerformed+0x0
0x100329b6c: ldr      x2, [x8]  ; -> cf@"CollectionLastPerformed"
0x100329b70: ldr      x3, [x19, #0x38]
0x100329b74: mov      x1, #0
0x100329b78: mov      w4, #1
0x100329b7c: bl       #0x1002e1788  ; _data_ark_set+0x0  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x100
0x100329b80: mov      x0, x20
0x100329b84: b        #0x100329cac
0x100329b88: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100329b8c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100329b90: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100329b94: ldr      x8, [x19, #0x48]
0x100329b98: ldr      x8, [x8, #8]  ; -> cf@"com.apple.MobileActivation.ServerErrorDomain"
0x100329b9c: ldr      x8, [x8, #0x28]  ; -> __mh_execute_header+0x7c8
0x100329ba0: str      x8, [sp]
0x100329ba4: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x100329ba8: add      x0, x0, #0x155  ; c@"-[MobileActivationDaemon handleSessionResponse:withError:]_b"
0x100329bac: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x100329bb0: add      x5, x5, #0x368  ; cf@"Failed to decode PCRT receipt (%@)."
0x100329bb4: mov      w1, #0x188
0x100329bb8: mov      x3, #-1
0x100329bbc: mov      x4, #0
0x100329bc0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x144
0x100329bc4: mov      x29, x29
0x100329bc8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x14c
0x100329bcc: ldr      x8, [x19, #0x50]
0x100329bd0: ldr      x9, [x8, #8]  ; -> __mh_execute_header+0x0
0x100329bd4: ldr      x8, [x9, #0x28]
0x100329bd8: str      x0, [x9, #0x28]
0x100329bdc: mov      x0, x8
0x100329be0: ldp      x29, x30, [sp, #0x30]
0x100329be4: ldp      x20, x19, [sp, #0x20]
0x100329be8: ldp      x22, x21, [sp, #0x10]
0x100329bec: add      sp, sp, #0x40
0x100329bf0: autibsp  
0x100329bf4: eor      x16, x30, x30, lsl #1
0x100329bf8: tbz      x16, #0x3e, #0x100329c00
0x100329bfc: brk      #0xc471
0x100329c00: b        #0x10034f00c
0x100329c04: mov      x0, x20
0x100329c08: mov      x1, #0
0x100329c0c: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x190
0x100329c10: mov      x0, x20
0x100329c14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x198
0x100329c18: ldr      x0, [x19, #0x30]
0x100329c1c: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x1a0
0x100329c20: mov      x29, x29
0x100329c24: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x1a8
0x100329c28: mov      x20, x0
0x100329c2c: ldr      x8, [x19, #0x58]
0x100329c30: ldr      x8, [x8, #8]  ; -> __mh_execute_header+0x0
0x100329c34: ldrsw    x2, [x8, #0x18]  ; -> 0x100200085
0x100329c38: adrp     x21, #0x1003c0000  ; page 0x1003c0000
0x100329c3c: add      x21, x21, #0x155  ; c@"-[MobileActivationDaemon handleSessionResponse:withError:]_b"
0x100329c40: mov      w1, #8
0x100329c44: mov      x3, x21
0x100329c48: mov      w4, #0x190
0x100329c4c: mov      x5, #0
0x100329c50: mov      x6, #0
0x100329c54: bl       #0x10030dbb0  ; _writeSplunkLog+0x0  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x1d8
0x100329c58: mov      x0, x20
0x100329c5c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x1e0
0x100329c60: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100329c64: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100329c68: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100329c6c: ldr      x8, [x19, #0x50]
0x100329c70: ldr      x8, [x8, #8]  ; -> cf@"com.apple.MobileActivation.ServerErrorDomain"
0x100329c74: ldr      x4, [x8, #0x28]  ; -> __mh_execute_header+0x7c8
0x100329c78: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x100329c7c: add      x5, x5, #0x388  ; cf@"Failed to process SUInfo."
0x100329c80: mov      x0, x21
0x100329c84: mov      w1, #0x191
0x100329c88: mov      x3, #-1
0x100329c8c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x210
0x100329c90: mov      x29, x29
0x100329c94: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x218
0x100329c98: ldr      x8, [x19, #0x50]
0x100329c9c: ldr      x9, [x8, #8]  ; -> __mh_execute_header+0x7c8
0x100329ca0: ldr      x8, [x9, #0x28]
0x100329ca4: str      x0, [x9, #0x28]
0x100329ca8: mov      x0, x8
0x100329cac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x230
0x100329cb0: ldp      x29, x30, [sp, #0x30]
0x100329cb4: ldp      x20, x19, [sp, #0x20]
0x100329cb8: ldp      x22, x21, [sp, #0x10]
0x100329cbc: add      sp, sp, #0x40
0x100329cc0: retab    
0x100329cc4: pacibsp  
0x100329cc8: sub      sp, sp, #0x50
0x100329ccc: stp      x24, x23, [sp, #0x10]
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
0x100329cfc: ldr      x0, [x19, #0x28]  ; -> __mh_execute_header+0x7c8
0x100329d00: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x3c
0x100329d04: bl       #0x10034fae0  ; objc_msgSend$bytes  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x40
0x100329d08: mov      x21, x0
0x100329d0c: ldr      x0, [x19, #0x28]  ; -> __mh_execute_header+0x7c8
0x100329d10: bl       #0x1003511c0  ; objc_msgSend$length  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x4c
0x100329d14: mov      x22, x0
0x100329d18: ldr      x0, [x19, #0x30]  ; -> c@"FunctionName"
0x100329d1c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x58
0x100329d20: bl       #0x10034fae0  ; objc_msgSend$bytes  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x5c
0x100329d24: mov      x23, x0
0x100329d28: ldr      x0, [x19, #0x30]  ; -> c@"FunctionName"
0x100329d2c: bl       #0x1003511c0  ; objc_msgSend$length  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x68
0x100329d30: mov      x4, x0
0x100329d34: mov      x0, x20
0x100329d38: mov      x1, x21
0x100329d3c: mov      x2, x22