0x1002d8b38: pacibsp  
0x1002d8b3c: stp      x28, x27, [sp, #-0x60]!
0x1002d8b40: stp      x26, x25, [sp, #0x10]
0x1002d8b44: stp      x24, x23, [sp, #0x20]
0x1002d8b48: stp      x22, x21, [sp, #0x30]
0x1002d8b4c: stp      x20, x19, [sp, #0x40]
0x1002d8b50: stp      x29, x30, [sp, #0x50]
0x1002d8b54: add      x29, sp, #0x50
0x1002d8b58: sub      sp, sp, #0x1c0
0x1002d8b5c: str      x3, [sp, #0x88]
0x1002d8b60: mov      x19, x2
0x1002d8b64: mov      x20, x1
0x1002d8b68: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002d8b6c: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002d8b70: ldr      x8, [x8]
0x1002d8b74: stur     x8, [x29, #-0x60]
0x1002d8b78: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _storeDCRT+0x40
0x1002d8b7c: mov      x26, x0
0x1002d8b80: mov      x0, x20
0x1002d8b84: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _storeDCRT+0x4c
0x1002d8b88: mov      x27, x0
0x1002d8b8c: mov      x0, x19
0x1002d8b90: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _storeDCRT+0x58
0x1002d8b94: mov      x21, x0
0x1002d8b98: cbz      x27, #0x1002d8c50
0x1002d8b9c: cbz      x21, #0x1002d8cb8
0x1002d8ba0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002d8ba4: add      x8, x8, #0x458  ; _kMAOptionsUseCommittedDAK+0x0
0x1002d8ba8: ldr      x19, [x8]  ; -> cf@"UseCommittedDAK"
0x1002d8bac: mov      x0, x21
0x1002d8bb0: mov      x2, x19
0x1002d8bb4: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _storeDCRT+0x7c
0x1002d8bb8: mov      x29, x29
0x1002d8bbc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x84
0x1002d8bc0: mov      x28, x0
0x1002d8bc4: ldr      x20, [sp, #0x88]
0x1002d8bc8: cbz      x0, #0x1002d8be8
0x1002d8bcc: mov      x0, x28
0x1002d8bd0: bl       #0x10000240c  ; _isNSNumber+0x0  ; _storeDCRT+0x98
0x1002d8bd4: mov      x29, x29
0x1002d8bd8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0xa0
0x1002d8bdc: mov      x22, x0
0x1002d8be0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0xa8
0x1002d8be4: cbz      x22, #0x1002d905c
0x1002d8be8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002d8bec: add      x8, x8, #0x8f0  ; c@"HN?"
0x1002d8bf0: ldr      x19, [x8]  ; -> cf@"ServerResponseDate"
0x1002d8bf4: mov      x0, x21
0x1002d8bf8: mov      x2, x19
0x1002d8bfc: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _storeDCRT+0xc4
0x1002d8c00: mov      x29, x29
0x1002d8c04: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0xcc
0x1002d8c08: mov      x22, x0
0x1002d8c0c: bl       #0x10033a2d8  ; _isNSDate+0x0  ; _storeDCRT+0xd4
0x1002d8c10: mov      x29, x29
0x1002d8c14: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0xdc
0x1002d8c18: mov      x24, x0
0x1002d8c1c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0xe4
0x1002d8c20: mov      x0, x22
0x1002d8c24: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0xec
0x1002d8c28: cmp      x24, #0
0x1002d8c2c: cset     w23, ne
0x1002d8c30: cbz      x24, #0x1002d8cd4
0x1002d8c34: mov      x0, x21
0x1002d8c38: mov      x2, x19
0x1002d8c3c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _storeDCRT+0x104
0x1002d8c40: mov      x29, x29
0x1002d8c44: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x10c
0x1002d8c48: str      x0, [sp, #0x68]
0x1002d8c4c: b        #0x1002d8cd8
0x1002d8c50: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002d8c54: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002d8c58: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002d8c5c: adrp     x0, #0x1003b4000  ; page 0x1003b4000
0x1002d8c60: add      x0, x0, #0x827  ; c@"storeDCRT"
0x1002d8c64: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002d8c68: add      x5, x5, #0x608  ; cf@"Invalid input."
0x1002d8c6c: mov      w1, #0x298
0x1002d8c70: mov      x3, #-2
0x1002d8c74: mov      x4, #0
0x1002d8c78: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _storeDCRT+0x140
0x1002d8c7c: mov      x29, x29
0x1002d8c80: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x148
0x1002d8c84: mov      x23, x0
0x1002d8c88: mov      w19, #0
0x1002d8c8c: mov      x28, #0
0x1002d8c90: mov      x22, #0
0x1002d8c94: mov      x24, #0
0x1002d8c98: stp      xzr, xzr, [sp, #0x78]
0x1002d8c9c: stp      xzr, xzr, [sp, #0x60]
0x1002d8ca0: str      xzr, [sp, #0x70]
0x1002d8ca4: stp      xzr, xzr, [sp, #0x50]
0x1002d8ca8: mov      x25, #0
0x1002d8cac: ldr      x20, [sp, #0x88]
0x1002d8cb0: cbz      x20, #0x1002d94e8
0x1002d8cb4: b        #0x1002d94d8
0x1002d8cb8: str      xzr, [sp, #0x68]
0x1002d8cbc: mov      x24, #0
0x1002d8cc0: mov      x28, #0
0x1002d8cc4: mov      x25, #0
0x1002d8cc8: str      wzr, [sp, #0x40]
0x1002d8ccc: ldr      x20, [sp, #0x88]
0x1002d8cd0: b        #0x1002d8d64
0x1002d8cd4: str      xzr, [sp, #0x68]
0x1002d8cd8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002d8cdc: add      x8, x8, #0x460  ; _kMAOptionsSkipCertificateValidation+0x0
0x1002d8ce0: ldr      x19, [x8]  ; -> cf@"SkipCertificateValidation"
0x1002d8ce4: mov      x0, x21
0x1002d8ce8: mov      x2, x19
0x1002d8cec: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _storeDCRT+0x1b4
0x1002d8cf0: mov      x29, x29
0x1002d8cf4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x1bc
0x1002d8cf8: mov      x24, x0
0x1002d8cfc: cbz      x0, #0x1002d8d1c
0x1002d8d00: mov      x0, x24
0x1002d8d04: bl       #0x10000240c  ; _isNSNumber+0x0  ; _storeDCRT+0x1cc
0x1002d8d08: mov      x29, x29
0x1002d8d0c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x1d4
0x1002d8d10: mov      x22, x0
0x1002d8d14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x1dc
0x1002d8d18: cbz      x22, #0x1002d90b4
0x1002d8d1c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002d8d20: add      x8, x8, #0x518  ; c@"h??"
0x1002d8d24: ldr      x19, [x8]  ; -> cf@"sdcrtAttestation"
0x1002d8d28: mov      x0, x21
0x1002d8d2c: mov      x2, x19
0x1002d8d30: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _storeDCRT+0x1f8
0x1002d8d34: mov      x29, x29
0x1002d8d38: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x200
0x1002d8d3c: mov      x25, x0
0x1002d8d40: cbz      x0, #0x1002d8d60
0x1002d8d44: mov      x0, x25
0x1002d8d48: bl       #0x10000240c  ; _isNSNumber+0x0  ; _storeDCRT+0x210
0x1002d8d4c: mov      x29, x29
0x1002d8d50: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x218
0x1002d8d54: mov      x22, x0
0x1002d8d58: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x220
0x1002d8d5c: cbz      x22, #0x1002d9478
0x1002d8d60: str      w23, [sp, #0x40]
0x1002d8d64: str      x25, [sp, #0x80]
0x1002d8d68: mov      x0, x25
0x1002d8d6c: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _storeDCRT+0x234
0x1002d8d70: adrp     x8, #0x1003ec000  ; page 0x1003ec000
0x1002d8d74: add      x8, x8, #0x7c8  ; cf@"DAK"
0x1002d8d78: adrp     x9, #0x1003ec000  ; page 0x1003ec000
0x1002d8d7c: add      x9, x9, #0x848  ; cf@"SDAK"
0x1002d8d80: cmp      w0, #0
0x1002d8d84: csel     x22, x9, x8, ne
0x1002d8d88: adrp     x8, #0x1003ec000  ; page 0x1003ec000
0x1002d8d8c: add      x8, x8, #0x7a8  ; cf@"DCRT"
0x1002d8d90: adrp     x9, #0x1003ec000  ; page 0x1003ec000
0x1002d8d94: add      x9, x9, #0x828  ; cf@"SDCRT"
0x1002d8d98: csel     x23, x9, x8, ne
0x1002d8d9c: mov      w8, #9
0x1002d8da0: stur     xzr, [x29, #-0xf8]
0x1002d8da4: cinc     w8, w8, ne
0x1002d8da8: str      w8, [sp, #0x4c]
0x1002d8dac: sub      x1, x29, #0xf8
0x1002d8db0: mov      x0, x27
0x1002d8db4: bl       #0x100003ba0  ; _parseDERCertificatesFromChain+0x0  ; _storeDCRT+0x27c
0x1002d8db8: mov      x29, x29
0x1002d8dbc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x284
0x1002d8dc0: mov      x19, x0
0x1002d8dc4: ldur     x0, [x29, #-0xf8]
0x1002d8dc8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _storeDCRT+0x290
0x1002d8dcc: mov      x25, x0
0x1002d8dd0: str      x28, [sp, #0x78]
0x1002d8dd4: str      x24, [sp, #0x60]
0x1002d8dd8: cbz      x19, #0x1002d8f60
0x1002d8ddc: mov      x0, x24
0x1002d8de0: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _storeDCRT+0x2a8
0x1002d8de4: str      x19, [sp, #0x70]
0x1002d8de8: str      x22, [sp, #0x28]
0x1002d8dec: str      x23, [sp, #0x38]
0x1002d8df0: tbz      w0, #0, #0x1002d8fac
0x1002d8df4: str      x27, [sp, #0x30]
0x1002d8df8: str      x26, [sp, #0x40]
0x1002d8dfc: stp      xzr, xzr, [sp, #0x50]
0x1002d8e00: mov      x24, #0
0x1002d8e04: mov      x22, #0
0x1002d8e08: mov      x28, #0
0x1002d8e0c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002d8e10: ldr      x0, [x8, #0x220]  ; -> c@"list"
0x1002d8e14: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _storeDCRT+0x2dc
0x1002d8e18: mov      x29, x29
0x1002d8e1c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x2e4
0x1002d8e20: mov      x23, x0
0x1002d8e24: bl       #0x100312454  ; _copy_dcrt_path+0x0  ; _storeDCRT+0x2ec
0x1002d8e28: mov      x29, x29
0x1002d8e2c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x2f4
0x1002d8e30: mov      x20, x0
0x1002d8e34: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002d8e38: ldr      x8, [x8, #0x1d0]  ; -> c@"_objc_methlist"
0x1002d8e3c: ldr      x9, [x8]
0x1002d8e40: adrp     x8, #0x1003f9000  ; page 0x1003f9000
0x1002d8e44: add      x8, x8, #0xcd0  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x48
0x1002d8e48: stp      x9, x8, [x29, #-0xf0]
0x1002d8e4c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002d8e50: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1002d8e54: sub      x2, x29, #0xe8
0x1002d8e58: sub      x3, x29, #0xf0
0x1002d8e5c: mov      w4, #1
0x1002d8e60: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _storeDCRT+0x328
0x1002d8e64: mov      x29, x29
0x1002d8e68: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x330
0x1002d8e6c: mov      x27, x0
0x1002d8e70: str      x25, [sp, #0xa0]
0x1002d8e74: add      x5, sp, #0xa0
0x1002d8e78: mov      x0, x23
0x1002d8e7c: mov      x2, x20
0x1002d8e80: mov      w3, #1
0x1002d8e84: mov      x4, x27
0x1002d8e88: bl       #0x100350080  ; objc_msgSend$createDirectoryAtPath:withIntermediateDirectories:attributes:error:  ; _storeDCRT+0x350
0x1002d8e8c: mov      x26, x0
0x1002d8e90: ldr      x0, [sp, #0xa0]
0x1002d8e94: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _storeDCRT+0x35c
0x1002d8e98: mov      x19, x0
0x1002d8e9c: mov      x0, x25
0x1002d8ea0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x368
0x1002d8ea4: mov      x0, x27
0x1002d8ea8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x370
0x1002d8eac: mov      x0, x20
0x1002d8eb0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x378
0x1002d8eb4: mov      x0, x23
0x1002d8eb8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x380
0x1002d8ebc: tbz      w26, #0, #0x1002d910c
0x1002d8ec0: bl       #0x100312454  ; _copy_dcrt_path+0x0  ; _storeDCRT+0x388
0x1002d8ec4: mov      x29, x29
0x1002d8ec8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x390
0x1002d8ecc: mov      x20, x0
0x1002d8ed0: ldr      x0, [sp, #0x80]
0x1002d8ed4: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _storeDCRT+0x39c
0x1002d8ed8: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002d8edc: add      x8, x8, #0xed8  ; _SDCRT_FILENAME+0x0
0x1002d8ee0: adrp     x9, #0x1003d0000  ; page 0x1003d0000
0x1002d8ee4: add      x9, x9, #0xed0  ; _DCRT_FILENAME+0x0
0x1002d8ee8: cmp      w0, #0
0x1002d8eec: csel     x8, x8, x9, ne
0x1002d8ef0: ldr      x2, [x8]
0x1002d8ef4: mov      x0, x20
0x1002d8ef8: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _storeDCRT+0x3c0
0x1002d8efc: mov      x29, x29
0x1002d8f00: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x3c8
0x1002d8f04: mov      x25, x0
0x1002d8f08: mov      x0, x20
0x1002d8f0c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x3d4
0x1002d8f10: ldr      x27, [sp, #0x30]
0x1002d8f14: cbz      x25, #0x1002d95ac
0x1002d8f18: str      x19, [sp, #0x98]
0x1002d8f1c: add      x2, sp, #0x98
0x1002d8f20: mov      x0, x25
0x1002d8f24: mov      x1, x27
0x1002d8f28: bl       #0x10033a3d4  ; _store_data+0x0  ; _storeDCRT+0x3f0
0x1002d8f2c: mov      x20, x0
0x1002d8f30: ldr      x0, [sp, #0x98]
0x1002d8f34: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _storeDCRT+0x3fc
0x1002d8f38: mov      x23, x0
0x1002d8f3c: mov      x0, x19
0x1002d8f40: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x408
0x1002d8f44: ldr      x26, [sp, #0x40]
0x1002d8f48: tbz      w20, #0, #0x1002d9658
0x1002d8f4c: ldr      x0, [sp, #0x78]
0x1002d8f50: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _storeDCRT+0x418
0x1002d8f54: tbz      w0, #0, #0x1002d96fc
0x1002d8f58: mov      w19, #1
0x1002d8f5c: b        #0x1002d9818
0x1002d8f60: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002d8f64: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002d8f68: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002d8f6c: adrp     x0, #0x1003b4000  ; page 0x1003b4000
0x1002d8f70: add      x0, x0, #0x827  ; c@"storeDCRT"
0x1002d8f74: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002d8f78: add      x5, x5, #0x968  ; cf@"Failed to decode certificates."
0x1002d8f7c: mov      w1, #0x2bd
0x1002d8f80: mov      x3, #-1
0x1002d8f84: mov      x4, x25
0x1002d8f88: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _storeDCRT+0x450
0x1002d8f8c: mov      x29, x29
0x1002d8f90: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x458
0x1002d8f94: mov      x23, x0
0x1002d8f98: mov      x0, x25
0x1002d8f9c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x464
0x1002d8fa0: mov      x28, #0
0x1002d8fa4: mov      x22, #0
0x1002d8fa8: b        #0x1002d94c4
0x1002d8fac: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _storeDCRT+0x474
0x1002d8fb0: cbz      w0, #0x1002d917c
0x1002d8fb4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002d8fb8: ldr      x0, [x8, #0x180]  ; -> __mh_execute_header+0x197
0x1002d8fbc: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _storeDCRT+0x484
0x1002d8fc0: mov      x19, x0
0x1002d8fc4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002d8fc8: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x1002d8fcc: ldr      x2, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x1002d8fd0: bl       #0x100351620  ; objc_msgSend$persistentDomainForName:  ; _storeDCRT+0x498
0x1002d8fd4: mov      x29, x29
0x1002d8fd8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x4a0
0x1002d8fdc: mov      x23, x0
0x1002d8fe0: mov      x0, x19
0x1002d8fe4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x4ac
0x1002d8fe8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002d8fec: add      x8, x8, #0x698  ; _kMAUseQACertificates+0x0
0x1002d8ff0: ldr      x19, [x8]  ; -> cf@"UseQACertificates"
0x1002d8ff4: mov      x0, x23
0x1002d8ff8: mov      x2, x19
0x1002d8ffc: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _storeDCRT+0x4c4
0x1002d9000: mov      x29, x29
0x1002d9004: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x4cc
0x1002d9008: mov      x22, x0
0x1002d900c: bl       #0x10000240c  ; _isNSNumber+0x0  ; _storeDCRT+0x4d4
0x1002d9010: mov      x29, x29
0x1002d9014: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x4dc
0x1002d9018: mov      x24, x0
0x1002d901c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x4e4
0x1002d9020: mov      x0, x22
0x1002d9024: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x4ec
0x1002d9028: str      x23, [sp, #0x58]
0x1002d902c: cbz      x24, #0x1002d9180
0x1002d9030: mov      x0, x23
0x1002d9034: mov      x2, x19
0x1002d9038: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _storeDCRT+0x500
0x1002d903c: mov      x29, x29
0x1002d9040: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x508
0x1002d9044: mov      x19, x0
0x1002d9048: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _storeDCRT+0x510
0x1002d904c: mov      x22, x0
0x1002d9050: mov      x0, x19
0x1002d9054: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _storeDCRT+0x51c
0x1002d9058: b        #0x1002d9184
0x1002d905c: str      x28, [sp, #0x78]
0x1002d9060: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002d9064: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002d9068: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002d906c: str      x19, [sp]
0x1002d9070: adrp     x0, #0x1003b4000  ; page 0x1003b4000
0x1002d9074: add      x0, x0, #0x827  ; c@"storeDCRT"
0x1002d9078: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002d907c: add      x5, x5, #0x948  ; cf@"Invalid value for option (%@)."
0x1002d9080: mov      w1, #0x29f
0x1002d9084: mov      x3, #-1
0x1002d9088: mov      x4, #0
0x1002d908c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _storeDCRT+0x554
0x1002d9090: mov      x29, x29
0x1002d9094: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x55c
0x1002d9098: mov      x23, x0
0x1002d909c: mov      w19, #0
0x1002d90a0: mov      x28, #0
0x1002d90a4: mov      x24, #0
0x1002d90a8: str      xzr, [sp, #0x80]
0x1002d90ac: stp      xzr, xzr, [sp, #0x60]
0x1002d90b0: b        #0x1002d94c8
0x1002d90b4: str      x24, [sp, #0x60]
0x1002d90b8: str      x28, [sp, #0x78]
0x1002d90bc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002d90c0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002d90c4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002d90c8: str      x19, [sp]
0x1002d90cc: adrp     x0, #0x1003b4000  ; page 0x1003b4000
0x1002d90d0: add      x0, x0, #0x827  ; c@"storeDCRT"
0x1002d90d4: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002d90d8: add      x5, x5, #0x948  ; cf@"Invalid value for option (%@)."
0x1002d90dc: mov      w1, #0x2aa
0x1002d90e0: mov      x3, #-1
0x1002d90e4: mov      x4, #0
0x1002d90e8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _storeDCRT+0x5b0
0x1002d90ec: mov      x29, x29
0x1002d90f0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _storeDCRT+0x5b8
0x1002d90f4: mov      x23, x0
0x1002d90f8: mov      w19, #0
0x1002d90fc: mov      x28, #0