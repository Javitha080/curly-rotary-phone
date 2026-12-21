0x100001948: pacibsp  
0x10000194c: sub      sp, sp, #0xb0
0x100001950: stp      x24, x23, [sp, #0x70]
0x100001954: stp      x22, x21, [sp, #0x80]
0x100001958: stp      x20, x19, [sp, #0x90]
0x10000195c: stp      x29, x30, [sp, #0xa0]
0x100001960: add      x29, sp, #0xa0
0x100001964: mov      x19, x0
0x100001968: ldr      x0, [x0, #0x20]
0x10000196c: bl       #0x100352320  ; objc_msgSend$store  ; ___data_ark_copy_block_invoke+0x24
0x100001970: mov      x29, x29
0x100001974: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_copy_block_invoke+0x2c
0x100001978: mov      x20, x0
0x10000197c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_copy_block_invoke+0x34
0x100001980: cbz      x20, #0x100001b78
0x100001984: ldr      x1, [x19, #0x28]
0x100001988: cbz      x1, #0x1000019e4
0x10000198c: ldr      x0, [x19, #0x30]
0x100001990: bl       #0x100001bb0  ; __create_mapkey+0x0  ; ___data_ark_copy_block_invoke+0x48
0x100001994: mov      x29, x29
0x100001998: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_copy_block_invoke+0x50
0x10000199c: mov      x20, x0
0x1000019a0: ldr      x0, [x19, #0x20]
0x1000019a4: bl       #0x100352320  ; objc_msgSend$store  ; ___data_ark_copy_block_invoke+0x5c
0x1000019a8: mov      x29, x29
0x1000019ac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_copy_block_invoke+0x64
0x1000019b0: mov      x21, x0
0x1000019b4: mov      x2, x20
0x1000019b8: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___data_ark_copy_block_invoke+0x70
0x1000019bc: mov      x29, x29
0x1000019c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_copy_block_invoke+0x78
0x1000019c4: ldr      x8, [x19, #0x38]
0x1000019c8: ldr      x9, [x8, #8]
0x1000019cc: ldr      x8, [x9, #0x28]
0x1000019d0: str      x0, [x9, #0x28]
0x1000019d4: mov      x0, x8
0x1000019d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_copy_block_invoke+0x90
0x1000019dc: mov      x0, x21
0x1000019e0: b        #0x100001b6c
0x1000019e4: ldr      x0, [x19, #0x20]
0x1000019e8: bl       #0x100352320  ; objc_msgSend$store  ; ___data_ark_copy_block_invoke+0xa0
0x1000019ec: mov      x29, x29
0x1000019f0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_copy_block_invoke+0xa8
0x1000019f4: ldr      x21, [x19, #0x30]
0x1000019f8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___data_ark_copy_block_invoke+0xb0
0x1000019fc: mov      x20, x0
0x100001a00: mov      x0, x21
0x100001a04: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___data_ark_copy_block_invoke+0xbc
0x100001a08: mov      x21, x0
0x100001a0c: add      x8, sp, #0x40
0x100001a10: stp      xzr, x8, [sp, #0x40]
0x100001a14: adrp     x9, #0x100353000  ; page 0x100353000
0x100001a18: ldr      d0, [x9, #0x8c8]
0x100001a1c: str      d0, [sp, #0x50]
0x100001a20: add      x9, x8, #0x18
0x100001a24: adrp     x16, #0x1002e1000  ; page 0x1002e1000
0x100001a28: add      x16, x16, #0xcc0  ; ___Block_byref_object_copy_+0x0
0x100001a2c: pacia    x16, x9
0x100001a30: str      x16, [sp, #0x58]
0x100001a34: add      x8, x8, #0x20
0x100001a38: adrp     x16, #0x100006000  ; page 0x100006000
0x100001a3c: add      x16, x16, #0x528  ; ___Block_byref_object_dispose_+0x0
0x100001a40: pacia    x16, x8
0x100001a44: str      x16, [sp, #0x60]
0x100001a48: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100001a4c: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x100001a50: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; ___data_ark_copy_block_invoke+0x108
0x100001a54: str      x0, [sp, #0x68]
0x100001a58: cbz      x20, #0x100001a84
0x100001a5c: cbz      x21, #0x100001a90
0x100001a60: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100001a64: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x100001a68: str      x21, [sp]
0x100001a6c: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x100001a70: add      x2, x2, #0x9e8  ; cf@"%@-"
0x100001a74: bl       #0x100352420  ; objc_msgSend$stringWithFormat:  ; ___data_ark_copy_block_invoke+0x12c
0x100001a78: mov      x29, x29
0x100001a7c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_copy_block_invoke+0x134
0x100001a80: b        #0x100001a98
0x100001a84: mov      x22, #0
0x100001a88: mov      x23, #0
0x100001a8c: b        #0x100001b30
0x100001a90: adrp     x0, #0x1003ed000  ; page 0x1003ed000
0x100001a94: add      x0, x0, #0xa28  ; cf@"-"
0x100001a98: add      x8, sp, #0x10
0x100001a9c: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x100001aa0: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x100001aa4: mov      x17, x8
0x100001aa8: movk     x17, #0x6ae1, lsl #48
0x100001aac: pacda    x16, x17
0x100001ab0: str      x16, [sp, #0x10]
0x100001ab4: adrp     x9, #0x100353000  ; page 0x100353000
0x100001ab8: ldr      d0, [x9, #0x8a0]
0x100001abc: str      d0, [sp, #0x18]
0x100001ac0: add      x8, x8, #0x10
0x100001ac4: adrp     x16, #0x1002e2000  ; page 0x1002e2000
0x100001ac8: add      x16, x16, #0x2e4  ; ____copy_domain_block_invoke+0x0
0x100001acc: pacia    x16, x8
0x100001ad0: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x100001ad4: add      x8, x8, #0x270  ; ___block_descriptor_48_e8_32s40r_e15_v32?0816^B24l+0x0
0x100001ad8: stp      x16, x8, [sp, #0x20]
0x100001adc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___data_ark_copy_block_invoke+0x194
0x100001ae0: mov      x22, x0
0x100001ae4: add      x8, sp, #0x40
0x100001ae8: stp      x0, x8, [sp, #0x30]
0x100001aec: add      x2, sp, #0x10
0x100001af0: mov      x0, x20
0x100001af4: bl       #0x100350600  ; objc_msgSend$enumerateKeysAndObjectsUsingBlock:  ; ___data_ark_copy_block_invoke+0x1ac
0x100001af8: ldr      x8, [sp, #0x48]
0x100001afc: ldr      x0, [x8, #0x28]
0x100001b00: bl       #0x100350020  ; objc_msgSend$count  ; ___data_ark_copy_block_invoke+0x1b8
0x100001b04: cbnz     x0, #0x100001b18
0x100001b08: ldr      x8, [sp, #0x48]
0x100001b0c: ldr      x0, [x8, #0x28]
0x100001b10: str      xzr, [x8, #0x28]
0x100001b14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_copy_block_invoke+0x1cc
0x100001b18: ldr      x8, [sp, #0x48]
0x100001b1c: ldr      x0, [x8, #0x28]
0x100001b20: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___data_ark_copy_block_invoke+0x1d8
0x100001b24: mov      x23, x0
0x100001b28: ldr      x0, [sp, #0x30]
0x100001b2c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_copy_block_invoke+0x1e4
0x100001b30: add      x0, sp, #0x40
0x100001b34: mov      w1, #8
0x100001b38: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___data_ark_copy_block_invoke+0x1f0
0x100001b3c: ldr      x0, [sp, #0x68]
0x100001b40: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_copy_block_invoke+0x1f8
0x100001b44: mov      x0, x22
0x100001b48: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_copy_block_invoke+0x200
0x100001b4c: mov      x0, x21
0x100001b50: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_copy_block_invoke+0x208
0x100001b54: mov      x0, x20
0x100001b58: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_copy_block_invoke+0x210
0x100001b5c: ldr      x8, [x19, #0x38]
0x100001b60: ldr      x8, [x8, #8]
0x100001b64: ldr      x0, [x8, #0x28]
0x100001b68: str      x23, [x8, #0x28]
0x100001b6c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_copy_block_invoke+0x224
0x100001b70: mov      x0, x20
0x100001b74: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_copy_block_invoke+0x22c
0x100001b78: ldp      x29, x30, [sp, #0xa0]
0x100001b7c: ldp      x20, x19, [sp, #0x90]
0x100001b80: ldp      x22, x21, [sp, #0x80]
0x100001b84: ldp      x24, x23, [sp, #0x70]
0x100001b88: add      sp, sp, #0xb0
0x100001b8c: retab    
0x100001b90: mov      x19, x0
0x100001b94: add      x0, sp, #0x40
0x100001b98: mov      w1, #8
0x100001b9c: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___data_ark_copy_block_invoke+0x254
0x100001ba0: mov      x0, x19
0x100001ba4: bl       #0x10034e7cc  ; __merge_dict_cb.cold.1+0x60c  ; ___data_ark_copy_block_invoke+0x25c
0x100001ba8: ldr      x0, [x0, #0x38]
0x100001bac: ret      
0x100001bb0: pacibsp  
0x100001bb4: sub      sp, sp, #0x40
0x100001bb8: stp      x22, x21, [sp, #0x10]
0x100001bbc: stp      x20, x19, [sp, #0x20]
0x100001bc0: stp      x29, x30, [sp, #0x30]
0x100001bc4: add      x29, sp, #0x30
0x100001bc8: mov      x20, x1
0x100001bcc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; __create_mapkey+0x1c
0x100001bd0: mov      x19, x0
0x100001bd4: mov      x0, x20
0x100001bd8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; __create_mapkey+0x28
0x100001bdc: mov      x20, x0
0x100001be0: cbz      x19, #0x100001c00
0x100001be4: cbz      x20, #0x100001c00
0x100001be8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100001bec: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x100001bf0: stp      x19, x20, [sp]
0x100001bf4: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x100001bf8: add      x2, x2, #0x9c8  ; cf@"%@-%@"
0x100001bfc: b        #0x100001c34
0x100001c00: cbz      x19, #0x100001c1c
0x100001c04: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100001c08: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x100001c0c: str      x19, [sp]
0x100001c10: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x100001c14: add      x2, x2, #0x9e8  ; cf@"%@-"
0x100001c18: b        #0x100001c34
0x100001c1c: cbz      x20, #0x100001c7c
0x100001c20: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100001c24: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x100001c28: str      x20, [sp]
0x100001c2c: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x100001c30: add      x2, x2, #0xa08  ; cf@"-%@"
0x100001c34: bl       #0x100352420  ; objc_msgSend$stringWithFormat:  ; __create_mapkey+0x84
0x100001c38: mov      x29, x29
0x100001c3c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; __create_mapkey+0x8c
0x100001c40: mov      x21, x0
0x100001c44: mov      x0, x20
0x100001c48: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; __create_mapkey+0x98
0x100001c4c: mov      x0, x19
0x100001c50: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; __create_mapkey+0xa0
0x100001c54: mov      x0, x21
0x100001c58: ldp      x29, x30, [sp, #0x30]
0x100001c5c: ldp      x20, x19, [sp, #0x20]
0x100001c60: ldp      x22, x21, [sp, #0x10]
0x100001c64: add      sp, sp, #0x40
0x100001c68: autibsp  
0x100001c6c: eor      x16, x30, x30, lsl #1
0x100001c70: tbz      x16, #0x3e, #0x100001c78
0x100001c74: brk      #0xc471
0x100001c78: b        #0x10034ef5c
0x100001c7c: adrp     x21, #0x1003ed000  ; page 0x1003ed000
0x100001c80: add      x21, x21, #0xa28  ; cf@"-"
0x100001c84: b        #0x100001c44
0x100001c88: pacibsp  
0x100001c8c: sub      sp, sp, #0x60
0x100001c90: stp      x26, x25, [sp, #0x10]
0x100001c94: stp      x24, x23, [sp, #0x20]
0x100001c98: stp      x22, x21, [sp, #0x30]
0x100001c9c: stp      x20, x19, [sp, #0x40]
0x100001ca0: stp      x29, x30, [sp, #0x50]
0x100001ca4: add      x29, sp, #0x50
0x100001ca8: mov      x20, x0
0x100001cac: mov      x0, x2
0x100001cb0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x28
0x100001cb4: mov      x19, x0
0x100001cb8: bl       #0x100321bf4  ; _isRunningInRecovery+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x30
0x100001cbc: cbz      w0, #0x100001d4c
0x100001cc0: str      xzr, [sp, #8]
0x100001cc4: adrp     x21, #0x1003f7000  ; page 0x1003f7000
0x100001cc8: add      x21, x21, #0x2a8  ; cf@"/private/var/mnt"
0x100001ccc: add      x1, sp, #8
0x100001cd0: mov      x0, x21
0x100001cd4: bl       #0x100311cb4  ; _copy_activation_records_directory_path_for_mount_path+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x4c
0x100001cd8: mov      x29, x29
0x100001cdc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x54
0x100001ce0: mov      x23, x0
0x100001ce4: ldr      x0, [sp, #8]
0x100001ce8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x60
0x100001cec: mov      x20, x0
0x100001cf0: cbz      x23, #0x100001f48
0x100001cf4: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x100001cf8: add      x2, x2, #0x808  ; cf@"activation_record.plist"
0x100001cfc: mov      x0, x23
0x100001d00: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x78
0x100001d04: mov      x29, x29
0x100001d08: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x80
0x100001d0c: mov      x24, x0
0x100001d10: bl       #0x100002bfc  ; _load_dict+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x88
0x100001d14: mov      x29, x29
0x100001d18: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x90
0x100001d1c: mov      x22, x0
0x100001d20: mov      x0, x24
0x100001d24: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x9c
0x100001d28: mov      x0, x22
0x100001d2c: bl       #0x10033a108  ; _isNSDictionary+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0xa4
0x100001d30: mov      x29, x29
0x100001d34: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0xac
0x100001d38: mov      x24, x0
0x100001d3c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0xb4
0x100001d40: cbz      x24, #0x100001fdc
0x100001d44: mov      x21, #0
0x100001d48: b        #0x100001e30
0x100001d4c: mov      x0, x20
0x100001d50: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0xc8
0x100001d54: mov      x29, x29
0x100001d58: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0xd0
0x100001d5c: mov      x21, x0
0x100001d60: bl       #0x100002290  ; _dataMigrationCompleted+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0xd8
0x100001d64: mov      x22, x0
0x100001d68: mov      x0, x21
0x100001d6c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0xe4
0x100001d70: tbz      w22, #0, #0x100001f00
0x100001d74: mov      x0, x20
0x100001d78: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0xf0
0x100001d7c: mov      x29, x29
0x100001d80: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0xf8
0x100001d84: mov      x22, x0
0x100001d88: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100001d8c: add      x8, x8, #0x668  ; c@"hD?"
0x100001d90: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x100001d94: mov      x1, #0
0x100001d98: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x110
0x100001d9c: mov      x29, x29
0x100001da0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x118
0x100001da4: mov      x23, x0
0x100001da8: bl       #0x100002480  ; _isNSString+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x120
0x100001dac: mov      x29, x29
0x100001db0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x128
0x100001db4: mov      x21, x0
0x100001db8: mov      x0, x23
0x100001dbc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x134
0x100001dc0: mov      x0, x22
0x100001dc4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x13c
0x100001dc8: cbnz     x21, #0x100001de0
0x100001dcc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100001dd0: add      x8, x8, #0x340  ; c@"H8?"
0x100001dd4: ldr      x0, [x8]  ; -> cf@"Unactivated"
0x100001dd8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x150
0x100001ddc: mov      x21, x0
0x100001de0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100001de4: add      x8, x8, #0x348  ; c@"h8?"
0x100001de8: ldr      x2, [x8]  ; -> cf@"Activated"
0x100001dec: mov      x0, x21
0x100001df0: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x168
0x100001df4: tbz      w0, #0, #0x100001f98
0x100001df8: mov      x0, x20
0x100001dfc: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x174
0x100001e00: mov      x29, x29
0x100001e04: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x17c
0x100001e08: mov      x20, x0
0x100001e0c: bl       #0x100002b04  ; _copy_activation_record+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x184
0x100001e10: mov      x29, x29
0x100001e14: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x18c
0x100001e18: mov      x22, x0
0x100001e1c: mov      x0, x20
0x100001e20: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x198
0x100001e24: cbz      x22, #0x100002090
0x100001e28: mov      x20, #0
0x100001e2c: mov      x23, #0
0x100001e30: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100001e34: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x100001e38: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x1b0
0x100001e3c: mov      x24, x0
0x100001e40: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100001e44: add      x8, x8, #0xac8  ; c@"hU?"
0x100001e48: ldr      x25, [x8]  ; -> cf@"DeviceConfigurationFlags"
0x100001e4c: mov      x0, x22
0x100001e50: mov      x2, x25
0x100001e54: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x1cc
0x100001e58: mov      x29, x29
0x100001e5c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x1d4
0x100001e60: mov      x26, x0
0x100001e64: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x1dc
0x100001e68: cbz      x26, #0x100001e9c
0x100001e6c: mov      x0, x22
0x100001e70: mov      x2, x25
0x100001e74: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x1ec
0x100001e78: mov      x29, x29
0x100001e7c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x1f4
0x100001e80: mov      x26, x0
0x100001e84: mov      x0, x24
0x100001e88: mov      x2, x26
0x100001e8c: mov      x3, x25
0x100001e90: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x208
0x100001e94: mov      x0, x26
0x100001e98: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x210
0x100001e9c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100001ea0: add      x8, x8, #0xad0  ; _kMASoftwareUpdateRecord+0x0
0x100001ea4: ldr      x25, [x8]  ; -> cf@"SoftwareUpdate"
0x100001ea8: mov      x0, x22
0x100001eac: mov      x2, x25
0x100001eb0: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x228
0x100001eb4: mov      x29, x29
0x100001eb8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x230
0x100001ebc: mov      x26, x0
0x100001ec0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x238
0x100001ec4: cbz      x26, #0x100002028
0x100001ec8: mov      x0, x22
0x100001ecc: mov      x2, x25
0x100001ed0: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x248
0x100001ed4: mov      x29, x29
0x100001ed8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x250
0x100001edc: mov      x26, x0
0x100001ee0: mov      x0, x24
0x100001ee4: mov      x2, x26
0x100001ee8: mov      x3, x25
0x100001eec: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x264
0x100001ef0: mov      x0, x26
0x100001ef4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x26c
0x100001ef8: cbnz     x19, #0x10000202c
0x100001efc: b        #0x100002044
0x100001f00: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100001f04: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100001f08: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100001f0c: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x100001f10: add      x0, x0, #0xcca  ; c@"-[MobileActivationDaemon copyActivationRecordWithCompletionB"
0x100001f14: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x100001f18: add      x5, x5, #0x508  ; cf@"Data Migration not complete."
0x100001f1c: mov      w1, #0x539
0x100001f20: mov      x3, #-1
0x100001f24: mov      x4, #0
0x100001f28: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x2a0
0x100001f2c: mov      x29, x29
0x100001f30: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x2a8
0x100001f34: mov      x20, x0
0x100001f38: mov      x22, #0
0x100001f3c: mov      x24, #0
0x100001f40: mov      x21, #0
0x100001f44: b        #0x1000020cc
0x100001f48: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100001f4c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100001f50: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100001f54: str      x21, [sp]
0x100001f58: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x100001f5c: add      x0, x0, #0xcca  ; c@"-[MobileActivationDaemon copyActivationRecordWithCompletionB"
0x100001f60: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x100001f64: add      x5, x5, #0x868  ; cf@"Failed to locate the activation records directory under %@."
0x100001f68: mov      w1, #0x52e
0x100001f6c: mov      x3, #-1
0x100001f70: mov      x4, x20
0x100001f74: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x2ec
0x100001f78: mov      x29, x29
0x100001f7c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x2f4
0x100001f80: mov      x25, x0
0x100001f84: mov      x0, x20
0x100001f88: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x300
0x100001f8c: mov      x22, #0
0x100001f90: mov      x24, #0
0x100001f94: b        #0x100002020
0x100001f98: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100001f9c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100001fa0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100001fa4: str      x21, [sp]
0x100001fa8: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x100001fac: add      x0, x0, #0xcca  ; c@"-[MobileActivationDaemon copyActivationRecordWithCompletionB"
0x100001fb0: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100001fb4: add      x5, x5, #0xec8  ; cf@"Device is not activated: %@"
0x100001fb8: mov      w1, #0x543
0x100001fbc: mov      x3, #-8
0x100001fc0: mov      x4, #0
0x100001fc4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x33c
0x100001fc8: mov      x29, x29
0x100001fcc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x344
0x100001fd0: mov      x20, x0
0x100001fd4: mov      x22, #0
0x100001fd8: b        #0x1000020c8
0x100001fdc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100001fe0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100001fe4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100001fe8: str      x21, [sp]
0x100001fec: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x100001ff0: add      x0, x0, #0xcca  ; c@"-[MobileActivationDaemon copyActivationRecordWithCompletionB"
0x100001ff4: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x100001ff8: add      x5, x5, #0x888  ; cf@"Failed to read an activation record under %@."
0x100001ffc: mov      w1, #0x534
0x100002000: mov      x3, #-8
0x100002004: mov      x4, #0
0x100002008: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x380
0x10000200c: mov      x29, x29
0x100002010: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x388
0x100002014: mov      x25, x0
0x100002018: mov      x0, x20
0x10000201c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x394
0x100002020: mov      x21, #0
0x100002024: mov      x20, x25
0x100002028: cbz      x19, #0x100002044
0x10000202c: mov      x8, x19
0x100002030: ldr      x9, [x8, #0x10]!  ; -> c@"-%@"
0x100002034: mov      x0, x19
0x100002038: mov      x1, x24
0x10000203c: mov      x2, x20
0x100002040: blraa    x9, x8
0x100002044: mov      x0, x23
0x100002048: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x3c0
0x10000204c: mov      x0, x21
0x100002050: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x3c8
0x100002054: mov      x0, x20
0x100002058: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x3d0
0x10000205c: mov      x0, x24
0x100002060: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x3d8
0x100002064: mov      x0, x22
0x100002068: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x3e0
0x10000206c: mov      x0, x19
0x100002070: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x3e8
0x100002074: ldp      x29, x30, [sp, #0x50]
0x100002078: ldp      x20, x19, [sp, #0x40]
0x10000207c: ldp      x22, x21, [sp, #0x30]
0x100002080: ldp      x24, x23, [sp, #0x20]
0x100002084: ldp      x26, x25, [sp, #0x10]
0x100002088: add      sp, sp, #0x60
0x10000208c: retab    
0x100002090: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100002094: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100002098: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10000209c: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x1000020a0: add      x0, x0, #0xcca  ; c@"-[MobileActivationDaemon copyActivationRecordWithCompletionB"
0x1000020a4: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x1000020a8: add      x5, x5, #0x8a8  ; cf@"Failed to copy activation record."
0x1000020ac: mov      w1, #0x549
0x1000020b0: mov      x3, #-1
0x1000020b4: mov      x4, #0
0x1000020b8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x430
0x1000020bc: mov      x29, x29
0x1000020c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyActivationRecordWithCompletionBlock:]+0x438
0x1000020c4: mov      x20, x0
0x1000020c8: mov      x24, #0
0x1000020cc: mov      x23, #0
0x1000020d0: cbnz     x19, #0x10000202c
0x1000020d4: b        #0x100002044
0x1000020d8: ldr      x0, [x0, #0x18]
0x1000020dc: ret      