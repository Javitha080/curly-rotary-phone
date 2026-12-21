0x100311cb4: pacibsp  
0x100311cb8: sub      sp, sp, #0xf0
0x100311cbc: stp      x26, x25, [sp, #0xa0]
0x100311cc0: stp      x24, x23, [sp, #0xb0]
0x100311cc4: stp      x22, x21, [sp, #0xc0]
0x100311cc8: stp      x20, x19, [sp, #0xd0]
0x100311ccc: stp      x29, x30, [sp, #0xe0]
0x100311cd0: add      x29, sp, #0xe0
0x100311cd4: mov      x20, x1
0x100311cd8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _copy_activation_records_directory_path_for_mount_path+0x24
0x100311cdc: mov      x19, x0
0x100311ce0: add      x8, sp, #0x70
0x100311ce4: stp      xzr, x8, [sp, #0x70]
0x100311ce8: adrp     x9, #0x100353000  ; page 0x100353000
0x100311cec: ldr      d0, [x9, #0x8c8]
0x100311cf0: str      d0, [sp, #0x80]
0x100311cf4: add      x9, x8, #0x18
0x100311cf8: adrp     x16, #0x100312000  ; page 0x100312000
0x100311cfc: add      x16, x16, #0xa4  ; ___Block_byref_object_copy_+0x0
0x100311d00: pacia    x16, x9
0x100311d04: str      x16, [sp, #0x88]
0x100311d08: add      x8, x8, #0x20
0x100311d0c: adrp     x16, #0x100006000  ; page 0x100006000
0x100311d10: add      x16, x16, #0x560  ; ___Block_byref_object_dispose_+0x0
0x100311d14: pacia    x16, x8
0x100311d18: stp      x16, xzr, [sp, #0x90]
0x100311d1c: add      x8, sp, #0x40
0x100311d20: stp      xzr, x8, [sp, #0x40]
0x100311d24: str      d0, [sp, #0x50]
0x100311d28: add      x9, x8, #0x18
0x100311d2c: adrp     x16, #0x100312000  ; page 0x100312000
0x100311d30: add      x16, x16, #0xa4  ; ___Block_byref_object_copy_+0x0
0x100311d34: pacia    x16, x9
0x100311d38: str      x16, [sp, #0x58]
0x100311d3c: add      x8, x8, #0x20
0x100311d40: adrp     x16, #0x100006000  ; page 0x100006000
0x100311d44: add      x16, x16, #0x560  ; ___Block_byref_object_dispose_+0x0
0x100311d48: pacia    x16, x8
0x100311d4c: stp      x16, xzr, [sp, #0x60]
0x100311d50: bl       #0x100002480  ; _isNSString+0x0  ; _copy_activation_records_directory_path_for_mount_path+0x9c
0x100311d54: mov      x29, x29
0x100311d58: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_activation_records_directory_path_for_mount_path+0xa4
0x100311d5c: mov      x21, x0
0x100311d60: cbz      x0, #0x100311e6c
0x100311d64: mov      x0, x19
0x100311d68: bl       #0x1003511c0  ; objc_msgSend$length  ; _copy_activation_records_directory_path_for_mount_path+0xb4
0x100311d6c: mov      x22, x0
0x100311d70: mov      x0, x21
0x100311d74: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_records_directory_path_for_mount_path+0xc0
0x100311d78: cbz      x22, #0x100311e6c
0x100311d7c: bl       #0x10034ebdc  ; __merge_dict_cb.cold.1+0xa1c  ; _copy_activation_records_directory_path_for_mount_path+0xc8
0x100311d80: mov      x21, x0
0x100311d84: cbz      x0, #0x100311f3c
0x100311d88: mov      x0, x21
0x100311d8c: mov      w1, #0xc
0x100311d90: bl       #0x10034ebfc  ; __merge_dict_cb.cold.1+0xa3c  ; _copy_activation_records_directory_path_for_mount_path+0xdc
0x100311d94: mov      x0, x19
0x100311d98: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _copy_activation_records_directory_path_for_mount_path+0xe4
0x100311d9c: bl       #0x1003506c0  ; objc_msgSend$fileSystemRepresentation  ; _copy_activation_records_directory_path_for_mount_path+0xe8
0x100311da0: mov      w1, #1
0x100311da4: mov      x2, x21
0x100311da8: bl       #0x10034ec0c  ; __merge_dict_cb.cold.1+0xa4c  ; _copy_activation_records_directory_path_for_mount_path+0xf4
0x100311dac: mov      x22, x0
0x100311db0: cbz      x0, #0x100311f50
0x100311db4: mov      x0, x22
0x100311db8: mov      w1, #0x1100000
0x100311dbc: bl       #0x10034f0cc  ; __merge_dict_cb.cold.1+0xf0c  ; _copy_activation_records_directory_path_for_mount_path+0x108
0x100311dc0: mov      x24, x0
0x100311dc4: tbnz     w0, #0x1f, #0x100311f90
0x100311dc8: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x100311dcc: add      x0, x0, #0x9cf  ; c@"com.apple.mobileactivationd.containerEnumeration"
0x100311dd0: mov      x1, #0
0x100311dd4: bl       #0x10034ecfc  ; __merge_dict_cb.cold.1+0xb3c  ; _copy_activation_records_directory_path_for_mount_path+0x120
0x100311dd8: mov      x23, x0
0x100311ddc: add      x8, sp, #0x10
0x100311de0: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x100311de4: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x100311de8: mov      x17, x8
0x100311dec: movk     x17, #0x6ae1, lsl #48
0x100311df0: pacda    x16, x17
0x100311df4: str      x16, [sp, #0x10]
0x100311df8: adrp     x9, #0x100353000  ; page 0x100353000
0x100311dfc: ldr      d0, [x9, #0x8a0]
0x100311e00: str      d0, [sp, #0x18]
0x100311e04: add      x8, x8, #0x10
0x100311e08: adrp     x16, #0x100312000  ; page 0x100312000
0x100311e0c: add      x16, x16, #0xb4  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x0
0x100311e10: pacia    x16, x8
0x100311e14: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100311e18: add      x8, x8, #0x10  ; ___block_descriptor_48_e8_32r40r_e63_B24?0r^{container_object_s=}8r^{container_error_extended_s=}16l+0x0
0x100311e1c: stp      x16, x8, [sp, #0x20]
0x100311e20: add      x8, sp, #0x40
0x100311e24: add      x9, sp, #0x70
0x100311e28: stp      x8, x9, [sp, #0x30]
0x100311e2c: add      x3, sp, #0x10
0x100311e30: mov      x0, x24
0x100311e34: mov      x1, x23
0x100311e38: mov      x2, x21
0x100311e3c: bl       #0x10034ec1c  ; __merge_dict_cb.cold.1+0xa5c  ; _copy_activation_records_directory_path_for_mount_path+0x188
0x100311e40: ldr      x8, [sp, #0x78]
0x100311e44: ldr      x0, [x8, #0x28]
0x100311e48: cbz      x0, #0x100312010
0x100311e4c: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x100311e50: add      x2, x2, #0x848  ; cf@"Library/activation_records"
0x100311e54: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _copy_activation_records_directory_path_for_mount_path+0x1a0
0x100311e58: mov      x29, x29
0x100311e5c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_activation_records_directory_path_for_mount_path+0x1a8
0x100311e60: mov      x26, x0
0x100311e64: mov      x25, #0
0x100311e68: b        #0x10031206c
0x100311e6c: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x100311e70: add      x5, x5, #0x868  ; cf@"Missing or invalid system data volume mount path."
0x100311e74: mov      x3, #-2
0x100311e78: mov      w1, #0xde
0x100311e7c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100311e80: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100311e84: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100311e88: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x100311e8c: add      x0, x0, #0x8df  ; c@"copy_activation_records_directory_path_for_mount_path"
0x100311e90: mov      x4, #0
0x100311e94: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _copy_activation_records_directory_path_for_mount_path+0x1e0
0x100311e98: mov      x29, x29
0x100311e9c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_activation_records_directory_path_for_mount_path+0x1e8
0x100311ea0: mov      x25, x0
0x100311ea4: mov      x21, #0
0x100311ea8: mov      x23, #0
0x100311eac: mov      x26, #0
0x100311eb0: mov      x0, x21
0x100311eb4: bl       #0x10034ebec  ; __merge_dict_cb.cold.1+0xa2c  ; _copy_activation_records_directory_path_for_mount_path+0x200
0x100311eb8: cbz      x20, #0x100311ecc
0x100311ebc: cbnz     x26, #0x100311ecc
0x100311ec0: mov      x0, x25
0x100311ec4: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _copy_activation_records_directory_path_for_mount_path+0x210
0x100311ec8: str      x25, [x20]
0x100311ecc: mov      x0, x23
0x100311ed0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_records_directory_path_for_mount_path+0x21c
0x100311ed4: add      x0, sp, #0x40
0x100311ed8: mov      w1, #8
0x100311edc: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _copy_activation_records_directory_path_for_mount_path+0x228
0x100311ee0: ldr      x0, [sp, #0x68]
0x100311ee4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_records_directory_path_for_mount_path+0x230
0x100311ee8: mov      x0, x25
0x100311eec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_records_directory_path_for_mount_path+0x238
0x100311ef0: add      x0, sp, #0x70
0x100311ef4: mov      w1, #8
0x100311ef8: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _copy_activation_records_directory_path_for_mount_path+0x244
0x100311efc: ldr      x0, [sp, #0x98]
0x100311f00: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_records_directory_path_for_mount_path+0x24c
0x100311f04: mov      x0, x19
0x100311f08: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_records_directory_path_for_mount_path+0x254
0x100311f0c: mov      x0, x26
0x100311f10: ldp      x29, x30, [sp, #0xe0]
0x100311f14: ldp      x20, x19, [sp, #0xd0]
0x100311f18: ldp      x22, x21, [sp, #0xc0]
0x100311f1c: ldp      x24, x23, [sp, #0xb0]
0x100311f20: ldp      x26, x25, [sp, #0xa0]
0x100311f24: add      sp, sp, #0xf0
0x100311f28: autibsp  
0x100311f2c: eor      x16, x30, x30, lsl #1
0x100311f30: tbz      x16, #0x3e, #0x100311f38
0x100311f34: brk      #0xc471
0x100311f38: b        #0x10034ef5c
0x100311f3c: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x100311f40: add      x5, x5, #0x888  ; cf@"Failed to create a container paths context."
0x100311f44: mov      x3, #-1
0x100311f48: mov      w1, #0xe8
0x100311f4c: b        #0x100311e7c
0x100311f50: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100311f54: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100311f58: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100311f5c: str      x19, [sp]
0x100311f60: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x100311f64: add      x0, x0, #0x8df  ; c@"copy_activation_records_directory_path_for_mount_path"
0x100311f68: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x100311f6c: add      x5, x5, #0x8a8  ; cf@"Failed to determine the container root path under %@."
0x100311f70: mov      w1, #0xf2
0x100311f74: mov      x3, #-2
0x100311f78: mov      x4, #0
0x100311f7c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _copy_activation_records_directory_path_for_mount_path+0x2c8
0x100311f80: mov      x29, x29
0x100311f84: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_activation_records_directory_path_for_mount_path+0x2d0
0x100311f88: mov      x25, x0
0x100311f8c: b        #0x100311ea8
0x100311f90: bl       #0x10034e7ec  ; __merge_dict_cb.cold.1+0x62c  ; _copy_activation_records_directory_path_for_mount_path+0x2dc
0x100311f94: ldrsw    x3, [x0]
0x100311f98: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100311f9c: ldr      x0, [x8, #0x218]  ; -> c@"hlist"
0x100311fa0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100311fa4: ldr      x8, [x8, #0x1e8]  ; -> c@"jc_methlist"
0x100311fa8: ldr      x2, [x8]
0x100311fac: mov      x4, #0
0x100311fb0: bl       #0x100350640  ; objc_msgSend$errorWithDomain:code:userInfo:  ; _copy_activation_records_directory_path_for_mount_path+0x2fc
0x100311fb4: mov      x29, x29
0x100311fb8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_activation_records_directory_path_for_mount_path+0x304
0x100311fbc: mov      x23, x0
0x100311fc0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100311fc4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100311fc8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100311fcc: str      x22, [sp]
0x100311fd0: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x100311fd4: add      x0, x0, #0x8df  ; c@"copy_activation_records_directory_path_for_mount_path"
0x100311fd8: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x100311fdc: add      x5, x5, #0x8c8  ; cf@"Failed to open the container root %s."
0x100311fe0: mov      w1, #0xfe
0x100311fe4: mov      x3, #-1
0x100311fe8: mov      x4, x23
0x100311fec: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _copy_activation_records_directory_path_for_mount_path+0x338
0x100311ff0: mov      x29, x29
0x100311ff4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_activation_records_directory_path_for_mount_path+0x340
0x100311ff8: mov      x25, x0
0x100311ffc: mov      x0, x23
0x100312000: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_records_directory_path_for_mount_path+0x34c
0x100312004: mov      x23, #0
0x100312008: mov      x26, #0
0x10031200c: b        #0x100312074
0x100312010: ldr      x8, [sp, #0x48]
0x100312014: ldr      x4, [x8, #0x28]  ; -> cf@"com.apple.lockdown.identity.activation"
0x100312018: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10031201c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100312020: adrp     x9, #0x1003d1000  ; page 0x1003d1000
0x100312024: add      x9, x9, #0xc68  ; _kMAApplicationID+0x0
0x100312028: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10031202c: ldr      x8, [x9]  ; -> cf@"com.apple.mobileactivationd"
0x100312030: cmp      x4, #0
0x100312034: mov      w9, #0x134
0x100312038: mov      w10, #0x136
0x10031203c: csel     w1, w10, w9, eq
0x100312040: stp      x8, x19, [sp]
0x100312044: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x100312048: add      x0, x0, #0x8df  ; c@"copy_activation_records_directory_path_for_mount_path"
0x10031204c: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x100312050: add      x5, x5, #0x908  ; cf@"No %@ container found under %@."
0x100312054: mov      x3, #-1
0x100312058: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _copy_activation_records_directory_path_for_mount_path+0x3a4
0x10031205c: mov      x29, x29
0x100312060: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_activation_records_directory_path_for_mount_path+0x3ac
0x100312064: mov      x25, x0
0x100312068: mov      x26, #0
0x10031206c: mov      x0, x24
0x100312070: bl       #0x10034eb7c  ; __merge_dict_cb.cold.1+0x9bc  ; _copy_activation_records_directory_path_for_mount_path+0x3bc
0x100312074: mov      x0, x22
0x100312078: bl       #0x10034edac  ; __merge_dict_cb.cold.1+0xbec  ; _copy_activation_records_directory_path_for_mount_path+0x3c4
0x10031207c: b        #0x100311eb0
0x100312080: mov      x19, x0
0x100312084: add      x0, sp, #0x40
0x100312088: mov      w1, #8
0x10031208c: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _copy_activation_records_directory_path_for_mount_path+0x3d8
0x100312090: add      x0, sp, #0x70
0x100312094: mov      w1, #8
0x100312098: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _copy_activation_records_directory_path_for_mount_path+0x3e4
0x10031209c: mov      x0, x19
0x1003120a0: bl       #0x10034e7cc  ; __merge_dict_cb.cold.1+0x60c  ; _copy_activation_records_directory_path_for_mount_path+0x3ec
0x1003120a4: ldr      x8, [x1, #0x28]
0x1003120a8: str      x8, [x0, #0x28]
0x1003120ac: str      xzr, [x1, #0x28]
0x1003120b0: ret      
0x1003120b4: pacibsp  
0x1003120b8: sub      sp, sp, #0x50
0x1003120bc: stp      x24, x23, [sp, #0x10]
0x1003120c0: stp      x22, x21, [sp, #0x20]
0x1003120c4: stp      x20, x19, [sp, #0x30]
0x1003120c8: stp      x29, x30, [sp, #0x40]
0x1003120cc: add      x29, sp, #0x40
0x1003120d0: mov      x19, x0
0x1003120d4: cmp      x1, #0
0x1003120d8: cset     w24, eq
0x1003120dc: cbz      x1, #0x10031211c
0x1003120e0: mov      x21, x1
0x1003120e4: mov      x0, x1
0x1003120e8: bl       #0x10034ebbc  ; __merge_dict_cb.cold.1+0x9fc  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x34
0x1003120ec: cbz      x0, #0x100312114
0x1003120f0: mov      x20, x0
0x1003120f4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003120f8: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x1003120fc: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x100312100: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x4c
0x100312104: mov      x1, x0
0x100312108: mov      x0, x20
0x10031210c: bl       #0x10034f24c  ; __merge_dict_cb.cold.1+0x108c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x58
0x100312110: cbz      w0, #0x1003121e0
0x100312114: mov      w0, #1
0x100312118: b        #0x100312220
0x10031211c: mov      x20, x2
0x100312120: mov      w0, #1
0x100312124: cbz      x2, #0x100312220
0x100312128: ldr      x8, [x19, #0x20]
0x10031212c: ldr      x8, [x8, #8]  ; -> cf@"com.apple.mobileactivationd.collection"
0x100312130: ldr      x8, [x8, #0x28]  ; -> __mh_execute_header+0x7c8
0x100312134: cbnz     x8, #0x100312220
0x100312138: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10031213c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100312140: ldr      x22, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100312144: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100312148: ldr      x21, [x8, #0x218]  ; -> c@"hlist"
0x10031214c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100312150: ldr      x8, [x8, #0x1e8]  ; -> c@"jc_methlist"
0x100312154: ldr      x23, [x8]
0x100312158: mov      x0, x20
0x10031215c: bl       #0x10034ebac  ; __merge_dict_cb.cold.1+0x9ec  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0xa8
0x100312160: sxtw     x3, w0
0x100312164: mov      x0, x21
0x100312168: mov      x2, x23
0x10031216c: mov      x4, #0
0x100312170: bl       #0x100350640  ; objc_msgSend$errorWithDomain:code:userInfo:  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0xbc
0x100312174: mov      x29, x29
0x100312178: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0xc4
0x10031217c: mov      x21, x0
0x100312180: mov      x0, x20
0x100312184: bl       #0x10034eb9c  ; __merge_dict_cb.cold.1+0x9dc  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0xd0
0x100312188: mov      x23, x0
0x10031218c: mov      x0, x20
0x100312190: bl       #0x10034eb8c  ; __merge_dict_cb.cold.1+0x9cc  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0xdc
0x100312194: stp      x23, x0, [sp]
0x100312198: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x10031219c: add      x0, x0, #0xa00  ; c@"copy_activation_records_directory_path_for_mount_path_block_"
0x1003121a0: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x1003121a4: add      x5, x5, #0x8e8  ; cf@"Failed to enumerate the container at %s: %s"
0x1003121a8: mov      w1, #0x116
0x1003121ac: mov      x2, x22
0x1003121b0: mov      x3, #-1
0x1003121b4: mov      x4, x21
0x1003121b8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x104
0x1003121bc: mov      x29, x29
0x1003121c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x10c
0x1003121c4: ldr      x8, [x19, #0x20]
0x1003121c8: ldr      x9, [x8, #8]
0x1003121cc: ldr      x8, [x9, #0x28]  ; -> cf@"com.apple.mobileactivationd.DCRT.OOB.LoadSpreading"
0x1003121d0: str      x0, [x9, #0x28]
0x1003121d4: mov      x0, x8
0x1003121d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x124
0x1003121dc: b        #0x100312214
0x1003121e0: mov      x0, x21
0x1003121e4: bl       #0x10034ebcc  ; __merge_dict_cb.cold.1+0xa0c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x130
0x1003121e8: cbz      x0, #0x100312114
0x1003121ec: mov      x2, x0
0x1003121f0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003121f4: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x1003121f8: bl       #0x100352460  ; objc_msgSend$stringWithUTF8String:  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x144
0x1003121fc: mov      x29, x29