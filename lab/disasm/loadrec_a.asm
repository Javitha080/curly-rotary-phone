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
0x1002f00a0: mov      x0, x26
0x1002f00a4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_and_validate_activation_record+0x2cc
0x1002f00a8: mov      x0, x19
0x1002f00ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_and_validate_activation_record+0x2d4
0x1002f00b0: mov      x0, x27
0x1002f00b4: ldp      x29, x30, [sp, #0x60]
0x1002f00b8: ldp      x20, x19, [sp, #0x50]
0x1002f00bc: ldp      x22, x21, [sp, #0x40]
0x1002f00c0: ldp      x24, x23, [sp, #0x30]
0x1002f00c4: ldp      x26, x25, [sp, #0x20]
0x1002f00c8: ldp      x28, x27, [sp, #0x10]
0x1002f00cc: add      sp, sp, #0x70
0x1002f00d0: retab    
0x1002f00d4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f00d8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f00dc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f00e0: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002f00e4: add      x0, x0, #0xb28  ; c@"load_and_validate_activation_record"
0x1002f00e8: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f00ec: add      x5, x5, #0x408  ; cf@"Failed to validate activation record."
0x1002f00f0: mov      w1, #0x159
0x1002f00f4: mov      x3, #-1
0x1002f00f8: mov      x4, x26
0x1002f00fc: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _load_and_validate_activation_record+0x324
0x1002f0100: mov      x29, x29
0x1002f0104: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_and_validate_activation_record+0x32c
0x1002f0108: mov      x27, x0
0x1002f010c: mov      x0, x26
0x1002f0110: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_and_validate_activation_record+0x338
0x1002f0114: mov      x26, x27
0x1002f0118: cbnz     x24, #0x1002eff54
0x1002f011c: b        #0x1002effb0
0x1002f0120: pacibsp  
0x1002f0124: sub      sp, sp, #0x60
0x1002f0128: stp      x24, x23, [sp, #0x20]
0x1002f012c: stp      x22, x21, [sp, #0x30]
0x1002f0130: stp      x20, x19, [sp, #0x40]
0x1002f0134: stp      x29, x30, [sp, #0x50]
0x1002f0138: add      x29, sp, #0x50
0x1002f013c: mov      x23, x1
0x1002f0140: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f0144: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002f0148: ldr      x8, [x8]
0x1002f014c: str      x8, [sp, #0x18]
0x1002f0150: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _send_activation_record_to_mc+0x30
0x1002f0154: mov      x19, x0
0x1002f0158: adrp     x24, #0x1003fb000  ; page 0x1003fb000
0x1002f015c: ldr      x0, [x24, #0x290]  ; -> __mh_execute_header+0x1b9
0x1002f0160: bl       #0x10034efdc  ; __merge_dict_cb.cold.1+0xe1c  ; _send_activation_record_to_mc+0x40
0x1002f0164: mov      x20, x0
0x1002f0168: cbz      x0, #0x1002f0208
0x1002f016c: ldr      x0, [x24, #0x290]  ; -> __mh_execute_header+0x1b9
0x1002f0170: bl       #0x10034efdc  ; __merge_dict_cb.cold.1+0xe1c  ; _send_activation_record_to_mc+0x50
0x1002f0174: cbz      x0, #0x1002f0254
0x1002f0178: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f017c: add      x8, x8, #0xac8  ; c@"hU?"
0x1002f0180: ldr      x22, [x8]  ; -> cf@"DeviceConfigurationFlags"
0x1002f0184: mov      x0, x19
0x1002f0188: mov      x2, x22
0x1002f018c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _send_activation_record_to_mc+0x6c
0x1002f0190: mov      x29, x29
0x1002f0194: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _send_activation_record_to_mc+0x74
0x1002f0198: mov      x21, x0
0x1002f019c: bl       #0x100002480  ; _isNSString+0x0  ; _send_activation_record_to_mc+0x7c
0x1002f01a0: mov      x29, x29
0x1002f01a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _send_activation_record_to_mc+0x84
0x1002f01a8: mov      x23, x0
0x1002f01ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _send_activation_record_to_mc+0x8c
0x1002f01b0: cbz      x23, #0x1002f0260
0x1002f01b4: stp      x22, x21, [sp, #8]
0x1002f01b8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f01bc: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1002f01c0: add      x2, sp, #0x10
0x1002f01c4: add      x3, sp, #8
0x1002f01c8: mov      w4, #1
0x1002f01cc: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _send_activation_record_to_mc+0xac
0x1002f01d0: mov      x29, x29
0x1002f01d4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _send_activation_record_to_mc+0xb4
0x1002f01d8: mov      x22, x0
0x1002f01dc: ldr      x0, [x24, #0x290]  ; -> __mh_execute_header+0x1b9
0x1002f01e0: bl       #0x100352160  ; objc_msgSend$sharedConnection  ; _send_activation_record_to_mc+0xc0
0x1002f01e4: mov      x29, x29
0x1002f01e8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _send_activation_record_to_mc+0xc8
0x1002f01ec: mov      x23, x0
0x1002f01f0: mov      x2, x22
0x1002f01f4: bl       #0x100351260  ; objc_msgSend$lockdownDidReceiveActivationRecord:  ; _send_activation_record_to_mc+0xd4
0x1002f01f8: mov      x0, x23
0x1002f01fc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _send_activation_record_to_mc+0xdc
0x1002f0200: mov      x0, #0
0x1002f0204: b        #0x1002f0268
0x1002f0208: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f020c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f0210: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f0214: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002f0218: add      x0, x0, #0xb97  ; c@"send_activation_record_to_mc"
0x1002f021c: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f0220: add      x5, x5, #0x428  ; cf@"ManagedConfirguation is not supported on this platform."
0x1002f0224: mov      w1, #0x176
0x1002f0228: mov      x3, #-3
0x1002f022c: mov      x4, #0
0x1002f0230: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _send_activation_record_to_mc+0x110
0x1002f0234: mov      x29, x29
0x1002f0238: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _send_activation_record_to_mc+0x118
0x1002f023c: cbz      x23, #0x1002f0254
0x1002f0240: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _send_activation_record_to_mc+0x120
0x1002f0244: mov      x22, #0
0x1002f0248: mov      x21, #0
0x1002f024c: str      x0, [x23]
0x1002f0250: b        #0x1002f0268
0x1002f0254: mov      x22, #0
0x1002f0258: mov      x21, #0
0x1002f025c: b        #0x1002f0268
0x1002f0260: mov      x0, #0
0x1002f0264: mov      x22, #0
0x1002f0268: cmp      x20, #0
0x1002f026c: cset     w20, ne
0x1002f0270: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _send_activation_record_to_mc+0x150
0x1002f0274: mov      x0, x22
0x1002f0278: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _send_activation_record_to_mc+0x158
0x1002f027c: mov      x0, x21
0x1002f0280: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _send_activation_record_to_mc+0x160
0x1002f0284: mov      x0, x19
0x1002f0288: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _send_activation_record_to_mc+0x168
0x1002f028c: ldr      x8, [sp, #0x18]
0x1002f0290: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002f0294: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002f0298: ldr      x9, [x9]
0x1002f029c: cmp      x9, x8
0x1002f02a0: b.ne     #0x1002f02c0
0x1002f02a4: mov      x0, x20
0x1002f02a8: ldp      x29, x30, [sp, #0x50]
0x1002f02ac: ldp      x20, x19, [sp, #0x40]
0x1002f02b0: ldp      x22, x21, [sp, #0x30]
0x1002f02b4: ldp      x24, x23, [sp, #0x20]
0x1002f02b8: add      sp, sp, #0x60
0x1002f02bc: retab    
0x1002f02c0: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; _send_activation_record_to_mc+0x1a0
0x1002f02c4: pacibsp  
0x1002f02c8: sub      sp, sp, #0x80
0x1002f02cc: stp      x22, x21, [sp, #0x50]
0x1002f02d0: stp      x20, x19, [sp, #0x60]
0x1002f02d4: stp      x29, x30, [sp, #0x70]
0x1002f02d8: add      x29, sp, #0x70
0x1002f02dc: mov      x21, x1
0x1002f02e0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _store_software_update_configuration_flags+0x1c
0x1002f02e4: mov      x19, x0
0x1002f02e8: cbz      x0, #0x1002f0400
0x1002f02ec: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f02f0: add      x8, x8, #0xad0  ; _kMASoftwareUpdateRecord+0x0
0x1002f02f4: ldr      x20, [x8]  ; -> cf@"SoftwareUpdate"
0x1002f02f8: mov      x0, x19
0x1002f02fc: mov      x2, x20
0x1002f0300: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _store_software_update_configuration_flags+0x3c
0x1002f0304: mov      x29, x29
0x1002f0308: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_software_update_configuration_flags+0x44
0x1002f030c: mov      x22, x0
0x1002f0310: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_software_update_configuration_flags+0x4c
0x1002f0314: cbz      x22, #0x1002f044c
0x1002f0318: mov      x0, x19
0x1002f031c: mov      x2, x20
0x1002f0320: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _store_software_update_configuration_flags+0x5c
0x1002f0324: mov      x29, x29
0x1002f0328: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_software_update_configuration_flags+0x64
0x1002f032c: mov      x20, x0
0x1002f0330: bl       #0x10033a108  ; _isNSDictionary+0x0  ; _store_software_update_configuration_flags+0x6c
0x1002f0334: mov      x29, x29
0x1002f0338: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_software_update_configuration_flags+0x74
0x1002f033c: mov      x22, x0
0x1002f0340: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_software_update_configuration_flags+0x7c
0x1002f0344: cbz      x22, #0x1002f045c
0x1002f0348: add      x8, sp, #0x30
0x1002f034c: stp      xzr, x8, [sp, #0x30]
0x1002f0350: adrp     x9, #0x100355000  ; page 0x100355000
0x1002f0354: ldr      d0, [x9, #0xe48]
0x1002f0358: str      d0, [sp, #0x40]
0x1002f035c: adrp     x9, #0x100400000  ; page 0x100400000
0x1002f0360: ldr      x22, [x9, #0xc18]  ; -> __mh_execute_header+0x0
0x1002f0364: str      x22, [sp, #0x48]
0x1002f0368: cbnz     x22, #0x1002f03c4
0x1002f036c: add      x9, sp, #8
0x1002f0370: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f0374: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f0378: mov      x17, x9
0x1002f037c: movk     x17, #0x6ae1, lsl #48
0x1002f0380: pacda    x16, x17
0x1002f0384: str      x16, [sp, #8]
0x1002f0388: adrp     x10, #0x100353000  ; page 0x100353000
0x1002f038c: ldr      d0, [x10, #0x8a0]
0x1002f0390: str      d0, [sp, #0x10]
0x1002f0394: add      x9, x9, #0x10
0x1002f0398: adrp     x16, #0x1002f0000  ; page 0x1002f0000
0x1002f039c: add      x16, x16, #0x500  ; ___getSUManagerClientClass_block_invoke+0x0
0x1002f03a0: pacia    x16, x9
0x1002f03a4: adrp     x9, #0x1003d0000  ; page 0x1003d0000
0x1002f03a8: add      x9, x9, #0x100  ; ___block_descriptor_40_e8_32r_e5_v8?0l+0x0
0x1002f03ac: stp      x16, x9, [sp, #0x18]
0x1002f03b0: str      x8, [sp, #0x28]
0x1002f03b4: add      x0, sp, #8
0x1002f03b8: bl       #0x1002f0500  ; ___getSUManagerClientClass_block_invoke+0x0  ; _store_software_update_configuration_flags+0xf4
0x1002f03bc: ldr      x8, [sp, #0x38]
0x1002f03c0: ldr      x22, [x8, #0x18]
0x1002f03c4: mov      x0, x22
0x1002f03c8: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _store_software_update_configuration_flags+0x104
0x1002f03cc: add      x0, sp, #0x30
0x1002f03d0: mov      w1, #8
0x1002f03d4: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _store_software_update_configuration_flags+0x110
0x1002f03d8: mov      x0, x22
0x1002f03dc: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _store_software_update_configuration_flags+0x118
0x1002f03e0: cbz      x0, #0x1002f0480
0x1002f03e4: mov      x22, x0
0x1002f03e8: mov      x2, x20
0x1002f03ec: bl       #0x100351e20  ; objc_msgSend$setMandatorySoftwareUpdateDictionary:  ; _store_software_update_configuration_flags+0x128
0x1002f03f0: mov      x0, x22
0x1002f03f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_software_update_configuration_flags+0x130
0x1002f03f8: mov      x0, #0
0x1002f03fc: b        #0x1002f0454