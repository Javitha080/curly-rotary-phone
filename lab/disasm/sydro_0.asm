0x100305800: str      xzr, [sp, #0x190]
0x100305804: mov      x27, #0
0x100305808: mov      x24, #0
0x10030580c: ldr      x8, [sp, #0x290]
0x100305810: ldr      x8, [x8]
0x100305814: str      x8, [sp, #0x160]
0x100305818: mov      x21, #0
0x10030581c: mov      x19, x24
0x100305820: ldr      x8, [sp, #0x290]
0x100305824: ldr      x8, [x8]
0x100305828: ldr      x9, [sp, #0x160]
0x10030582c: cmp      x8, x9
0x100305830: b.eq     #0x100305840
0x100305834: adrp     x0, #0x1003fa000  ; page 0x1003fa000
0x100305838: add      x0, x0, #0x608  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x980
0x10030583c: bl       #0x10034ef8c  ; __merge_dict_cb.cold.1+0xdcc  ; _perform_sydro_data_migration_tasks+0xba0
0x100305840: ldr      x8, [sp, #0x288]
0x100305844: ldr      x22, [x8, x21, lsl #3]
0x100305848: ldr      x0, [x28, #0x220]
0x10030584c: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0xbb0
0x100305850: mov      x29, x29
0x100305854: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xbb8
0x100305858: mov      x20, x0
0x10030585c: str      x22, [sp, #0x188]
0x100305860: mov      x2, x22
0x100305864: mov      x3, #0
0x100305868: bl       #0x10034fd40  ; objc_msgSend$contentsOfDirectoryAtPath:error:  ; _perform_sydro_data_migration_tasks+0xbcc
0x10030586c: mov      x29, x29
0x100305870: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xbd4
0x100305874: mov      x24, x0
0x100305878: mov      x0, x19
0x10030587c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xbe0
0x100305880: mov      x0, x20
0x100305884: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xbe8
0x100305888: mov      x0, x24
0x10030588c: bl       #0x100350020  ; objc_msgSend$count  ; _perform_sydro_data_migration_tasks+0xbf0
0x100305890: cbz      x0, #0x100305b48
0x100305894: str      x21, [sp, #0x170]
0x100305898: bl       #0x100002bb8  ; _copy_activation_records_directory_path+0x0  ; _perform_sydro_data_migration_tasks+0xbfc
0x10030589c: mov      x29, x29
0x1003058a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xc04
0x1003058a4: mov      x22, x0
0x1003058a8: mov      x0, x23
0x1003058ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xc10
0x1003058b0: mov      x21, x28
0x1003058b4: ldr      x0, [x28, #0x220]
0x1003058b8: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0xc1c
0x1003058bc: mov      x29, x29
0x1003058c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xc24
0x1003058c4: mov      x19, x0
0x1003058c8: ldr      x8, [sp, #0x158]
0x1003058cc: str      x8, [sp, #0x478]
0x1003058d0: adrp     x8, #0x1003f9000  ; page 0x1003f9000
0x1003058d4: add      x8, x8, #0xe08  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x180
0x1003058d8: str      x8, [sp, #0x480]
0x1003058dc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003058e0: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1003058e4: add      x2, sp, #0x480
0x1003058e8: add      x3, sp, #0x478
0x1003058ec: mov      w4, #1
0x1003058f0: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _perform_sydro_data_migration_tasks+0xc54
0x1003058f4: mov      x29, x29
0x1003058f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xc5c
0x1003058fc: mov      x23, x0
0x100305900: str      x25, [sp, #0x278]
0x100305904: add      x5, sp, #0x278
0x100305908: mov      x0, x19
0x10030590c: mov      x2, x22
0x100305910: mov      w3, #1
0x100305914: mov      x4, x23
0x100305918: bl       #0x100350080  ; objc_msgSend$createDirectoryAtPath:withIntermediateDirectories:attributes:error:  ; _perform_sydro_data_migration_tasks+0xc7c
0x10030591c: mov      x26, x0
0x100305920: ldr      x0, [sp, #0x278]
0x100305924: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0xc88
0x100305928: mov      x20, x0
0x10030592c: mov      x0, x25
0x100305930: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xc94
0x100305934: mov      x0, x23
0x100305938: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xc9c
0x10030593c: mov      x0, x19
0x100305940: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xca4
0x100305944: tbnz     w26, #0, #0x100305964
0x100305948: stp      x22, x20, [sp]
0x10030594c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305950: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305954: mov      w1, #0
0x100305958: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x10030595c: add      x2, x2, #0x8e8  ; cf@"Could not create path %@: %@"
0x100305960: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0xcc4
0x100305964: add      x8, sp, #0x230
0x100305968: movi     v0.2d, #0000000000000000
0x10030596c: stp      q0, q0, [x8, #0x20]
0x100305970: stp      q0, q0, [x8]
0x100305974: str      x24, [sp, #0x178]
0x100305978: mov      x0, x24
0x10030597c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0xce0
0x100305980: add      x2, sp, #0x230
0x100305984: add      x3, sp, #0x3f8
0x100305988: str      x0, [sp, #0x180]
0x10030598c: mov      w4, #0x10
0x100305990: bl       #0x100350040  ; objc_msgSend$countByEnumeratingWithState:objects:count:  ; _perform_sydro_data_migration_tasks+0xcf4
0x100305994: cbz      x0, #0x100305b30
0x100305998: mov      x28, x0
0x10030599c: ldr      x8, [sp, #0x240]
0x1003059a0: ldr      x25, [x8]
0x1003059a4: mov      x24, #0
0x1003059a8: ldr      x19, [sp, #0x190]
0x1003059ac: mov      x23, x27
0x1003059b0: ldr      x8, [sp, #0x240]
0x1003059b4: ldr      x8, [x8]
0x1003059b8: cmp      x8, x25
0x1003059bc: b.eq     #0x1003059c8
0x1003059c0: ldr      x0, [sp, #0x180]
0x1003059c4: bl       #0x10034ef8c  ; __merge_dict_cb.cold.1+0xdcc  ; _perform_sydro_data_migration_tasks+0xd28
0x1003059c8: ldr      x8, [sp, #0x238]
0x1003059cc: ldr      x27, [x8, x24, lsl #3]
0x1003059d0: ldr      x0, [sp, #0x188]
0x1003059d4: mov      x2, x27
0x1003059d8: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _perform_sydro_data_migration_tasks+0xd3c
0x1003059dc: mov      x29, x29
0x1003059e0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xd44
0x1003059e4: mov      x26, x0
0x1003059e8: mov      x0, x23
0x1003059ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xd50
0x1003059f0: mov      x0, x22
0x1003059f4: mov      x2, x27
0x1003059f8: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _perform_sydro_data_migration_tasks+0xd5c
0x1003059fc: mov      x29, x29
0x100305a00: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xd64
0x100305a04: mov      x27, x0
0x100305a08: mov      x0, x19
0x100305a0c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xd70
0x100305a10: stp      x26, x27, [sp]
0x100305a14: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305a18: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305a1c: mov      w1, #0
0x100305a20: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305a24: add      x2, x2, #0x868  ; cf@"Migrating %@ to %@"
0x100305a28: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0xd8c
0x100305a2c: ldr      x0, [x21, #0x220]
0x100305a30: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0xd94
0x100305a34: mov      x29, x29
0x100305a38: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xd9c
0x100305a3c: mov      x23, x0
0x100305a40: str      x20, [sp, #0x228]
0x100305a44: add      x4, sp, #0x228
0x100305a48: mov      x2, x26
0x100305a4c: str      x27, [sp, #0x190]
0x100305a50: mov      x3, x27
0x100305a54: bl       #0x10034ff60  ; objc_msgSend$copyItemAtPath:toPath:error:  ; _perform_sydro_data_migration_tasks+0xdb8
0x100305a58: mov      x27, x0
0x100305a5c: ldr      x0, [sp, #0x228]
0x100305a60: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0xdc4
0x100305a64: mov      x19, x0
0x100305a68: mov      x0, x20
0x100305a6c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xdd0
0x100305a70: mov      x0, x23
0x100305a74: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xdd8
0x100305a78: tbnz     w27, #0, #0x100305a98
0x100305a7c: stp      x26, x19, [sp]
0x100305a80: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305a84: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305a88: mov      w1, #0
0x100305a8c: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305a90: add      x2, x2, #0x888  ; cf@"Failed to copy %@: %@"
0x100305a94: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0xdf8
0x100305a98: ldr      x0, [x21, #0x220]
0x100305a9c: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0xe00
0x100305aa0: mov      x29, x29
0x100305aa4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xe08
0x100305aa8: mov      x23, x0
0x100305aac: str      x19, [sp, #0x220]
0x100305ab0: add      x3, sp, #0x220
0x100305ab4: mov      x2, x26
0x100305ab8: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _perform_sydro_data_migration_tasks+0xe1c
0x100305abc: mov      x27, x0
0x100305ac0: ldr      x0, [sp, #0x220]
0x100305ac4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0xe28
0x100305ac8: mov      x20, x0
0x100305acc: mov      x0, x19
0x100305ad0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xe34
0x100305ad4: mov      x0, x23
0x100305ad8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xe3c
0x100305adc: tbnz     w27, #0, #0x100305afc
0x100305ae0: stp      x26, x20, [sp]
0x100305ae4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305ae8: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305aec: mov      w1, #0
0x100305af0: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305af4: add      x2, x2, #0x8a8  ; cf@"Failed to delete %@: %@"
0x100305af8: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0xe5c
0x100305afc: add      x24, x24, #1  ; 0x1
0x100305b00: ldr      x19, [sp, #0x190]
0x100305b04: mov      x23, x26
0x100305b08: subs     x28, x28, #1
0x100305b0c: b.ne     #0x1003059b0
0x100305b10: mov      x27, x26
0x100305b14: add      x2, sp, #0x230
0x100305b18: add      x3, sp, #0x3f8
0x100305b1c: ldr      x0, [sp, #0x180]
0x100305b20: mov      w4, #0x10
0x100305b24: bl       #0x100350040  ; objc_msgSend$countByEnumeratingWithState:objects:count:  ; _perform_sydro_data_migration_tasks+0xe88
0x100305b28: mov      x28, x0
0x100305b2c: cbnz     x0, #0x1003059a4
0x100305b30: ldr      x0, [sp, #0x180]
0x100305b34: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xe98
0x100305b38: mov      x25, x20
0x100305b3c: mov      x23, x22
0x100305b40: mov      x28, x21
0x100305b44: ldp      x21, x24, [sp, #0x170]
0x100305b48: add      x21, x21, #1
0x100305b4c: mov      x19, x24
0x100305b50: ldr      x8, [sp, #0x168]
0x100305b54: cmp      x21, x8
0x100305b58: b.ne     #0x100305820
0x100305b5c: add      x2, sp, #0x280
0x100305b60: add      x3, sp, #0x488
0x100305b64: adrp     x0, #0x1003fa000  ; page 0x1003fa000
0x100305b68: add      x0, x0, #0x608  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x980
0x100305b6c: mov      w4, #0x10
0x100305b70: bl       #0x100350040  ; objc_msgSend$countByEnumeratingWithState:objects:count:  ; _perform_sydro_data_migration_tasks+0xed4
0x100305b74: str      x0, [sp, #0x168]
0x100305b78: cbnz     x0, #0x100305818
0x100305b7c: b        #0x100305bdc
0x100305b80: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305b84: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100305b88: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100305b8c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305b90: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305b94: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x100305b98: add      x5, x5, #0x7e8  ; cf@"Failed to store DCRT."
0x100305b9c: mov      w1, #0x488
0x100305ba0: mov      x3, #-1
0x100305ba4: mov      x4, x20
0x100305ba8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _perform_sydro_data_migration_tasks+0xf0c
0x100305bac: mov      x29, x29
0x100305bb0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xf14
0x100305bb4: mov      x25, x0
0x100305bb8: mov      x0, x20
0x100305bbc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xf20
0x100305bc0: str      xzr, [sp, #0xe8]
0x100305bc4: str      xzr, [sp, #0x138]
0x100305bc8: str      xzr, [sp, #0xa8]
0x100305bcc: b        #0x100305064
0x100305bd0: str      xzr, [sp, #0x190]
0x100305bd4: mov      x27, #0
0x100305bd8: mov      x24, #0
0x100305bdc: ldr      x0, [x28, #0x220]
0x100305be0: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0xf44
0x100305be4: mov      x29, x29
0x100305be8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xf4c
0x100305bec: mov      x19, x0
0x100305bf0: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305bf4: add      x2, x2, #0x8c8  ; cf@"/private/var/mobile/Library/mad/data_ark.plist"
0x100305bf8: bl       #0x100350680  ; objc_msgSend$fileExistsAtPath:  ; _perform_sydro_data_migration_tasks+0xf5c
0x100305bfc: mov      x20, x0
0x100305c00: mov      x0, x19
0x100305c04: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xf68
0x100305c08: cbz      w20, #0x100305d1c
0x100305c0c: mov      x26, x25
0x100305c10: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100305c14: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x100305c18: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305c1c: add      x2, x2, #0x8c8  ; cf@"/private/var/mobile/Library/mad/data_ark.plist"
0x100305c20: bl       #0x100350500  ; objc_msgSend$dictionaryWithContentsOfFile:  ; _perform_sydro_data_migration_tasks+0xf84
0x100305c24: mov      x29, x29
0x100305c28: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xf8c
0x100305c2c: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305c30: add      x2, x2, #0x8e8  ; cf@"-LastActivated"
0x100305c34: str      x0, [sp, #0xc0]
0x100305c38: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _perform_sydro_data_migration_tasks+0xf9c
0x100305c3c: mov      x29, x29
0x100305c40: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xfa4
0x100305c44: mov      x22, x0
0x100305c48: bl       #0x100002480  ; _isNSString+0x0  ; _perform_sydro_data_migration_tasks+0xfac
0x100305c4c: mov      x29, x29
0x100305c50: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0xfb4
0x100305c54: cbz      x0, #0x100305ca0
0x100305c58: mov      x20, x0
0x100305c5c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305c60: add      x8, x8, #0x670  ; _kMALastBuildActivatedKey+0x0
0x100305c64: ldr      x19, [x8]  ; -> cf@"LastActivated"
0x100305c68: ldr      x0, [sp, #0x148]
0x100305c6c: mov      x1, #0
0x100305c70: mov      x2, x19
0x100305c74: bl       #0x1002e20b8  ; _data_ark_exists+0x0  ; _perform_sydro_data_migration_tasks+0xfd8
0x100305c78: mov      x21, x0
0x100305c7c: mov      x0, x20
0x100305c80: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0xfe4
0x100305c84: tbnz     w21, #0, #0x100305ca0
0x100305c88: ldr      x0, [sp, #0x148]
0x100305c8c: mov      x1, #0
0x100305c90: mov      x2, x19
0x100305c94: mov      x3, x22
0x100305c98: mov      w4, #1
0x100305c9c: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _perform_sydro_data_migration_tasks+0x1000
0x100305ca0: mov      x25, x22
0x100305ca4: ldr      x0, [x28, #0x220]
0x100305ca8: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _perform_sydro_data_migration_tasks+0x100c
0x100305cac: mov      x29, x29
0x100305cb0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _perform_sydro_data_migration_tasks+0x1014
0x100305cb4: mov      x21, x0
0x100305cb8: str      x26, [sp, #0x218]
0x100305cbc: adrp     x19, #0x1003f0000  ; page 0x1003f0000
0x100305cc0: add      x19, x19, #0x8c8  ; cf@"/private/var/mobile/Library/mad/data_ark.plist"
0x100305cc4: add      x3, sp, #0x218
0x100305cc8: mov      x2, x19
0x100305ccc: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _perform_sydro_data_migration_tasks+0x1030
0x100305cd0: mov      x22, x0
0x100305cd4: ldr      x0, [sp, #0x218]
0x100305cd8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _perform_sydro_data_migration_tasks+0x103c
0x100305cdc: mov      x20, x0
0x100305ce0: mov      x0, x26
0x100305ce4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1048
0x100305ce8: mov      x0, x21
0x100305cec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _perform_sydro_data_migration_tasks+0x1050
0x100305cf0: tbnz     w22, #0, #0x100305d10
0x100305cf4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x100305cf8: add      x0, x0, #0x4f2  ; c@"perform_sydro_data_migration_tasks"
0x100305cfc: stp      x19, x20, [sp]
0x100305d00: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100305d04: add      x2, x2, #0x8a8  ; cf@"Failed to delete %@: %@"
0x100305d08: mov      w1, #0
0x100305d0c: bl       #0x1002d7aec  ; _maLog+0x0  ; _perform_sydro_data_migration_tasks+0x1070
0x100305d10: str      x20, [sp, #0x188]
0x100305d14: mov      x22, x25
0x100305d18: b        #0x100305d28
0x100305d1c: str      x25, [sp, #0x188]
0x100305d20: mov      x22, #0
0x100305d24: str      xzr, [sp, #0xc0]
0x100305d28: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100305d2c: add      x8, x8, #0x8c0  ; _kMAUIKLegacyMigrationCompleted+0x0
0x100305d30: ldr      x20, [x8]  ; -> cf@"UIKLegacyMigrationCompleted"
0x100305d34: ldr      x0, [sp, #0x148]
0x100305d38: mov      x1, #0
0x100305d3c: mov      x2, x20