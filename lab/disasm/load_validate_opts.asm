0x1002efdd8: pacibsp  
0x1002efddc: sub      sp, sp, #0x70
0x1002efde0: stp      x28, x27, [sp, #0x10]
0x1002efde4: stp      x26, x25, [sp, #0x20]
0x1002efde8: stp      x24, x23, [sp, #0x30]
0x1002efdec: stp      x22, x21, [sp, #0x40]
0x1002efdf0: stp      x20, x19, [sp, #0x50]
0x1002efdf4: stp      x29, x30, [sp, #0x60]
0x1002efdf8: add      x29, sp, #0x60
0x1002efdfc: mov      x24, x3
0x1002efe00: mov      x22, x2
0x1002efe04: mov      x20, x1
0x1002efe08: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _load_and_validate_activation_record+0x30
0x1002efe0c: mov      x19, x0
0x1002efe10: bl       #0x100002b04  ; _copy_activation_record+0x0  ; _load_and_validate_activation_record+0x38
0x1002efe14: mov      x29, x29
0x1002efe18: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_and_validate_activation_record+0x40
0x1002efe1c: mov      x21, x0
0x1002efe20: cbz      x0, #0x1002eff10
0x1002efe24: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002efe28: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x1002efe2c: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _load_and_validate_activation_record+0x54
0x1002efe30: mov      x23, x0
0x1002efe34: cbz      x0, #0x1002eff70
0x1002efe38: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002efe3c: add      x8, x8, #0x450  ; _kMAOptionsUseCommittedUIK+0x0
0x1002efe40: ldr      x3, [x8]  ; -> cf@"UseCommittedUIK"
0x1002efe44: adrp     x2, #0x1003fb000  ; page 0x1003fb000
0x1002efe48: ldr      x2, [x2, #0x198]  ; -> __mh_execute_header+0x19a
0x1002efe4c: mov      x0, x23
0x1002efe50: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _load_and_validate_activation_record+0x78
0x1002efe54: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _load_and_validate_activation_record+0x7c
0x1002efe58: adrp     x28, #0x1003d1000  ; page 0x1003d1000
0x1002efe5c: add      x28, x28, #0x698  ; _kMAUseQACertificates+0x0
0x1002efe60: cbz      w0, #0x1002effc0
0x1002efe64: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002efe68: ldr      x0, [x8, #0x180]  ; -> __mh_execute_header+0x197
0x1002efe6c: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _load_and_validate_activation_record+0x94
0x1002efe70: mov      x26, x0
0x1002efe74: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002efe78: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x1002efe7c: ldr      x2, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x1002efe80: bl       #0x100351620  ; objc_msgSend$persistentDomainForName:  ; _load_and_validate_activation_record+0xa8
0x1002efe84: mov      x29, x29
0x1002efe88: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_and_validate_activation_record+0xb0
0x1002efe8c: mov      x25, x0
0x1002efe90: mov      x0, x26
0x1002efe94: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_and_validate_activation_record+0xbc
0x1002efe98: ldr      x26, [x28]  ; -> cf@"UseQACertificates"
0x1002efe9c: mov      x0, x25
0x1002efea0: mov      x2, x26
0x1002efea4: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _load_and_validate_activation_record+0xcc
0x1002efea8: mov      x29, x29
0x1002efeac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_and_validate_activation_record+0xd4
0x1002efeb0: mov      x27, x0
0x1002efeb4: bl       #0x10000240c  ; _isNSNumber+0x0  ; _load_and_validate_activation_record+0xdc
0x1002efeb8: mov      x29, x29
0x1002efebc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_and_validate_activation_record+0xe4
0x1002efec0: mov      x28, x0
0x1002efec4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_and_validate_activation_record+0xec
0x1002efec8: mov      x0, x27
0x1002efecc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_and_validate_activation_record+0xf4
0x1002efed0: cbz      x28, #0x1002eff04
0x1002efed4: mov      x0, x25
0x1002efed8: mov      x2, x26
0x1002efedc: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _load_and_validate_activation_record+0x104
0x1002efee0: mov      x29, x29
0x1002efee4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_and_validate_activation_record+0x10c
0x1002efee8: mov      x27, x0
0x1002efeec: mov      x0, x23
0x1002efef0: mov      x2, x27
0x1002efef4: mov      x3, x26
0x1002efef8: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _load_and_validate_activation_record+0x120
0x1002efefc: mov      x0, x27
0x1002eff00: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_and_validate_activation_record+0x128
0x1002eff04: adrp     x28, #0x1003d1000  ; page 0x1003d1000
0x1002eff08: add      x28, x28, #0x698  ; _kMAUseQACertificates+0x0
0x1002eff0c: b        #0x1002effc4
0x1002eff10: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eff14: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eff18: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eff1c: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002eff20: add      x0, x0, #0xb28  ; c@"load_and_validate_activation_record"
0x1002eff24: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002eff28: add      x5, x5, #0x3e8  ; cf@"Could not find an activation record."
0x1002eff2c: mov      w1, #0x132
0x1002eff30: mov      x3, #-1
0x1002eff34: mov      x4, #0
0x1002eff38: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _load_and_validate_activation_record+0x160
0x1002eff3c: mov      x29, x29
0x1002eff40: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_and_validate_activation_record+0x168
0x1002eff44: mov      x26, x0
0x1002eff48: mov      x25, #0
0x1002eff4c: mov      x23, #0
0x1002eff50: cbz      x24, #0x1002effb0
0x1002eff54: mov      x0, x26
0x1002eff58: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _load_and_validate_activation_record+0x180
0x1002eff5c: mov      w8, #0
0x1002eff60: mov      w27, #0
0x1002eff64: str      x26, [x24]
0x1002eff68: cbz      x22, #0x1002f006c
0x1002eff6c: b        #0x1002f0068
0x1002eff70: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eff74: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eff78: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eff7c: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002eff80: add      x0, x0, #0xb28  ; c@"load_and_validate_activation_record"
0x1002eff84: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002eff88: add      x5, x5, #0x948  ; cf@"Failed to allocate dictionary."
0x1002eff8c: mov      w1, #0x138
0x1002eff90: mov      x3, #-1
0x1002eff94: mov      x4, #0
0x1002eff98: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _load_and_validate_activation_record+0x1c0
0x1002eff9c: mov      x29, x29
0x1002effa0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_and_validate_activation_record+0x1c8
0x1002effa4: mov      x26, x0
0x1002effa8: mov      x25, #0
0x1002effac: cbnz     x24, #0x1002eff54
0x1002effb0: mov      w8, #0
0x1002effb4: mov      w27, #0
0x1002effb8: cbz      x22, #0x1002f006c
0x1002effbc: b        #0x1002f0068
0x1002effc0: mov      x25, #0
0x1002effc4: str      xzr, [sp, #8]
0x1002effc8: add      x3, sp, #8
0x1002effcc: mov      x0, x19
0x1002effd0: mov      x1, x21
0x1002effd4: mov      x2, x23
0x1002effd8: bl       #0x100325068  ; _verify_activation_record+0x0  ; _load_and_validate_activation_record+0x200
0x1002effdc: mov      x27, x0
0x1002effe0: ldr      x0, [sp, #8]
0x1002effe4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _load_and_validate_activation_record+0x20c
0x1002effe8: mov      x26, x0
0x1002effec: sub      x8, x27, #1
0x1002efff0: cmp      x8, #2
0x1002efff4: b.hs     #0x1002f0004
0x1002efff8: cmp      x27, #2
0x1002efffc: cset     w8, eq
0x1002f0000: b        #0x1002f0060
0x1002f0004: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f0008: add      x8, x8, #0x6a0  ; _kMAUseFactoryCertificates+0x0
0x1002f000c: ldr      x3, [x8]  ; -> cf@"UseFactoryCertificates"
0x1002f0010: adrp     x2, #0x1003fb000  ; page 0x1003fb000
0x1002f0014: ldr      x2, [x2, #0x198]  ; -> __mh_execute_header+0x19a
0x1002f0018: mov      x0, x23
0x1002f001c: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _load_and_validate_activation_record+0x244
0x1002f0020: ldr      x3, [x28]  ; -> cf@"UseQACertificates"
0x1002f0024: adrp     x2, #0x1003fb000  ; page 0x1003fb000
0x1002f0028: ldr      x2, [x2, #0x190]  ; -> __mh_execute_header+0x199
0x1002f002c: mov      x0, x23
0x1002f0030: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _load_and_validate_activation_record+0x258
0x1002f0034: mov      x0, x19
0x1002f0038: mov      x1, x21
0x1002f003c: mov      x2, x23
0x1002f0040: mov      x3, #0
0x1002f0044: bl       #0x100325068  ; _verify_activation_record+0x0  ; _load_and_validate_activation_record+0x26c
0x1002f0048: cmp      x0, #2
0x1002f004c: b.ne     #0x1002f00d4
0x1002f0050: mov      x0, x26
0x1002f0054: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_and_validate_activation_record+0x27c
0x1002f0058: mov      x26, #0
0x1002f005c: mov      w8, #1
0x1002f0060: mov      w27, #1
0x1002f0064: cbz      x22, #0x1002f006c
0x1002f0068: strb     w8, [x22]
0x1002f006c: cmp      x20, #0
0x1002f0070: eor      w8, w27, #1
0x1002f0074: csinc    w8, w8, wzr, ne
0x1002f0078: tbnz     w8, #0, #0x1002f0088
0x1002f007c: mov      x0, x21
0x1002f0080: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _load_and_validate_activation_record+0x2a8
0x1002f0084: str      x21, [x20]
0x1002f0088: mov      x0, x23
0x1002f008c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_and_validate_activation_record+0x2b4
0x1002f0090: mov      x0, x25
0x1002f0094: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_and_validate_activation_record+0x2bc
0x1002f0098: mov      x0, x21
0x1002f009c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_and_validate_activation_record+0x2c4