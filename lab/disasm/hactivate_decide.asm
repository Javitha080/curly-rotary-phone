0x1002ebb00: adrp     x3, #0x1003ee000  ; page 0x1003ee000
0x1002ebb04: add      x3, x3, #0xdc8  ; cf@"effective-production-status-ap"
0x1002ebb08: mov      x0, x19
0x1002ebb0c: mov      x2, x22
0x1002ebb10: bl       #0x10034fe80  ; objc_msgSend$copyDeviceTreeInt:key:  ; -[DeviceType init]+0x448
0x1002ebb14: mov      x24, x0
0x1002ebb18: mov      x0, x22
0x1002ebb1c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x454
0x1002ebb20: mov      x0, x26
0x1002ebb24: mov      x2, x27
0x1002ebb28: bl       #0x1003523a0  ; objc_msgSend$stringByAppendingString:  ; -[DeviceType init]+0x460
0x1002ebb2c: mov      x29, x29
0x1002ebb30: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x468
0x1002ebb34: mov      x22, x0
0x1002ebb38: adrp     x3, #0x1003ee000  ; page 0x1003ee000
0x1002ebb3c: add      x3, x3, #0xde8  ; cf@"certificate-security-mode"
0x1002ebb40: mov      x0, x19
0x1002ebb44: mov      x2, x22
0x1002ebb48: bl       #0x10034fe80  ; objc_msgSend$copyDeviceTreeInt:key:  ; -[DeviceType init]+0x480
0x1002ebb4c: mov      x25, x0
0x1002ebb50: mov      x0, x22
0x1002ebb54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x48c
0x1002ebb58: mov      x0, x26
0x1002ebb5c: mov      x2, x27
0x1002ebb60: bl       #0x1003523a0  ; objc_msgSend$stringByAppendingString:  ; -[DeviceType init]+0x498
0x1002ebb64: mov      x29, x29
0x1002ebb68: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x4a0
0x1002ebb6c: mov      x22, x0
0x1002ebb70: adrp     x3, #0x1003ee000  ; page 0x1003ee000
0x1002ebb74: add      x3, x3, #0xe08  ; cf@"effective-security-mode-sep"
0x1002ebb78: mov      x0, x19
0x1002ebb7c: mov      x2, x22
0x1002ebb80: bl       #0x10034fe80  ; objc_msgSend$copyDeviceTreeInt:key:  ; -[DeviceType init]+0x4b8
0x1002ebb84: mov      x26, x0
0x1002ebb88: mov      x0, x22
0x1002ebb8c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x4c4
0x1002ebb90: cbz      x23, #0x1002ebc58
0x1002ebb94: cbz      x24, #0x1002ebc58
0x1002ebb98: cbz      x26, #0x1002ebc58
0x1002ebb9c: cbz      x25, #0x1002ebc58
0x1002ebba0: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002ebba4: add      x2, x2, #0xd90  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x108
0x1002ebba8: mov      x0, x23
0x1002ebbac: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x4e4
0x1002ebbb0: cbz      w0, #0x1002ebbfc
0x1002ebbb4: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002ebbb8: add      x2, x2, #0xda8  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x120
0x1002ebbbc: mov      x0, x24
0x1002ebbc0: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x4f8
0x1002ebbc4: cbz      w0, #0x1002ebbfc
0x1002ebbc8: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002ebbcc: add      x2, x2, #0xd90  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x108
0x1002ebbd0: mov      x0, x25
0x1002ebbd4: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x50c
0x1002ebbd8: cbz      w0, #0x1002ebbfc
0x1002ebbdc: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002ebbe0: add      x2, x2, #0xd90  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x108
0x1002ebbe4: mov      x0, x26
0x1002ebbe8: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x520
0x1002ebbec: cbz      w0, #0x1002ebbfc
0x1002ebbf0: mov      w8, #1
0x1002ebbf4: strb     w8, [x19, #0x15]
0x1002ebbf8: strb     w8, [x19, #0xb]
0x1002ebbfc: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002ebc00: add      x2, x2, #0xda8  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x120
0x1002ebc04: mov      x0, x23
0x1002ebc08: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x540
0x1002ebc0c: cbz      w0, #0x1002ebc58
0x1002ebc10: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002ebc14: add      x2, x2, #0xda8  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x120
0x1002ebc18: mov      x0, x24
0x1002ebc1c: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x554
0x1002ebc20: cbz      w0, #0x1002ebc58
0x1002ebc24: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002ebc28: add      x2, x2, #0xd90  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x108
0x1002ebc2c: mov      x0, x25
0x1002ebc30: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x568
0x1002ebc34: cbz      w0, #0x1002ebc58
0x1002ebc38: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002ebc3c: add      x2, x2, #0xd90  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x108
0x1002ebc40: mov      x0, x26
0x1002ebc44: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x57c
0x1002ebc48: cbz      w0, #0x1002ebc58
0x1002ebc4c: mov      w8, #1
0x1002ebc50: strb     w8, [x19, #0x15]
0x1002ebc54: strb     w8, [x19, #0xc]
0x1002ebc58: ldrb     w8, [x19, #0x16]
0x1002ebc5c: cmp      w8, #1
0x1002ebc60: b.ne     #0x1002ebf0c
0x1002ebc64: ldrb     w8, [x19, #0x15]
0x1002ebc68: tbnz     w8, #0, #0x1002ebc80
0x1002ebc6c: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002ebc70: add      x2, x2, #0xe28  ; cf@"ShouldHactivate"
0x1002ebc74: mov      x0, x20
0x1002ebc78: bl       #0x1003507a0  ; objc_msgSend$getBoolAnswer:  ; -[DeviceType init]+0x5b0
0x1002ebc7c: strb     w0, [x19, #0x15]
0x1002ebc80: mov      x0, x19
0x1002ebc84: bl       #0x10034fde0  ; objc_msgSend$copyBootArgs  ; -[DeviceType init]+0x5bc
0x1002ebc88: mov      x27, x0
0x1002ebc8c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ebc90: ldr      x0, [x8, #0x208]  ; -> c@"ethlist"
0x1002ebc94: bl       #0x1003526e0  ; objc_msgSend$whitespaceCharacterSet  ; -[DeviceType init]+0x5cc
0x1002ebc98: mov      x29, x29
0x1002ebc9c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x5d4
0x1002ebca0: mov      x22, x0
0x1002ebca4: str      x27, [sp, #0x10]
0x1002ebca8: mov      x0, x27
0x1002ebcac: mov      x2, x22
0x1002ebcb0: bl       #0x10034fc80  ; objc_msgSend$componentsSeparatedByCharactersInSet:  ; -[DeviceType init]+0x5e8
0x1002ebcb4: mov      x29, x29
0x1002ebcb8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x5f0
0x1002ebcbc: mov      x27, x0
0x1002ebcc0: mov      x0, x22
0x1002ebcc4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x5fc
0x1002ebcc8: ldr      x0, [x19, #0x20]
0x1002ebccc: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002ebcd0: add      x2, x2, #0xe48  ; cf@"iFPGA"
0x1002ebcd4: bl       #0x10034fd20  ; objc_msgSend$containsString:  ; -[DeviceType init]+0x60c
0x1002ebcd8: cbz      w0, #0x1002ebce8
0x1002ebcdc: mov      w8, #1
0x1002ebce0: strb     w8, [x19, #0x15]
0x1002ebce4: strb     w8, [x19, #0xe]
0x1002ebce8: str      x25, [sp, #0x28]
0x1002ebcec: ldrb     w8, [x19, #0xd]
0x1002ebcf0: cmp      w8, #1
0x1002ebcf4: b.ne     #0x1002ebcfc
0x1002ebcf8: strb     w8, [x19, #0x15]
0x1002ebcfc: mov      x0, x28
0x1002ebd00: bl       #0x10000240c  ; _isNSNumber+0x0  ; -[DeviceType init]+0x638
0x1002ebd04: mov      x29, x29
0x1002ebd08: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x640
0x1002ebd0c: cbz      x0, #0x1002ebd34
0x1002ebd10: mov      x22, x0
0x1002ebd14: mov      x0, x28
0x1002ebd18: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; -[DeviceType init]+0x650
0x1002ebd1c: mov      x25, x0
0x1002ebd20: mov      x0, x22
0x1002ebd24: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x65c
0x1002ebd28: cbz      w25, #0x1002ebd34
0x1002ebd2c: mov      w8, #1
0x1002ebd30: strb     w8, [x19, #0x15]
0x1002ebd34: str      x24, [sp, #0x20]
0x1002ebd38: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002ebd3c: add      x2, x2, #0xbc8  ; cf@"disable-hactivation-ma=1"
0x1002ebd40: mov      x0, x27
0x1002ebd44: bl       #0x10034fd00  ; objc_msgSend$containsObject:  ; -[DeviceType init]+0x67c
0x1002ebd48: cbz      w0, #0x1002ebd50
0x1002ebd4c: strb     wzr, [x19, #0x15]
0x1002ebd50: str      x27, [sp, #8]
0x1002ebd54: mov      x24, x28
0x1002ebd58: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ebd5c: ldr      x0, [x8, #0x220]  ; -> c@"list"
0x1002ebd60: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; -[DeviceType init]+0x698
0x1002ebd64: mov      x29, x29
0x1002ebd68: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x6a0
0x1002ebd6c: mov      x22, x0
0x1002ebd70: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002ebd74: add      x2, x2, #0xba8  ; cf@"/AppleInternal/Lockdown/.hactivateoff"
0x1002ebd78: bl       #0x100350680  ; objc_msgSend$fileExistsAtPath:  ; -[DeviceType init]+0x6b0
0x1002ebd7c: mov      x25, x0
0x1002ebd80: mov      x0, x22
0x1002ebd84: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x6bc
0x1002ebd88: cbz      w25, #0x1002ebd90
0x1002ebd8c: strb     wzr, [x19, #0x15]
0x1002ebd90: str      x26, [sp, #0x18]
0x1002ebd94: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ebd98: ldr      x0, [x8, #0x180]  ; -> __mh_execute_header+0x197
0x1002ebd9c: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; -[DeviceType init]+0x6d4
0x1002ebda0: mov      x22, x0
0x1002ebda4: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002ebda8: add      x2, x2, #0xe68  ; cf@"com.apple.mobileactivationd"
0x1002ebdac: bl       #0x100351620  ; objc_msgSend$persistentDomainForName:  ; -[DeviceType init]+0x6e4
0x1002ebdb0: mov      x29, x29
0x1002ebdb4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x6ec
0x1002ebdb8: mov      x27, x0
0x1002ebdbc: mov      x0, x22
0x1002ebdc0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x6f8
0x1002ebdc4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ebdc8: add      x8, x8, #0x850  ; _kMADisableHactivation+0x0
0x1002ebdcc: ldr      x25, [x8]  ; -> cf@"DisableHactivation"
0x1002ebdd0: mov      x0, x27
0x1002ebdd4: mov      x2, x25
0x1002ebdd8: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; -[DeviceType init]+0x710
0x1002ebddc: mov      x29, x29
0x1002ebde0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x718
0x1002ebde4: mov      x22, x0
0x1002ebde8: bl       #0x10000240c  ; _isNSNumber+0x0  ; -[DeviceType init]+0x720
0x1002ebdec: mov      x29, x29
0x1002ebdf0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x728
0x1002ebdf4: cbz      x0, #0x1002ebe44
0x1002ebdf8: mov      x28, x0
0x1002ebdfc: mov      x0, x27
0x1002ebe00: mov      x2, x25
0x1002ebe04: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; -[DeviceType init]+0x73c
0x1002ebe08: mov      x29, x29
0x1002ebe0c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x744
0x1002ebe10: mov      x25, x0
0x1002ebe14: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; -[DeviceType init]+0x74c
0x1002ebe18: mov      x26, x0
0x1002ebe1c: mov      x0, x25
0x1002ebe20: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x758
0x1002ebe24: mov      x0, x28
0x1002ebe28: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x760
0x1002ebe2c: mov      x0, x22
0x1002ebe30: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x768
0x1002ebe34: ldr      x25, [sp, #0x28]
0x1002ebe38: cbz      w26, #0x1002ebe50
0x1002ebe3c: strb     wzr, [x19, #0x15]
0x1002ebe40: b        #0x1002ebe50
0x1002ebe44: mov      x0, x22
0x1002ebe48: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x780
0x1002ebe4c: ldr      x25, [sp, #0x28]
0x1002ebe50: bl       #0x100323940  ; _is_virtual_machine+0x0  ; -[DeviceType init]+0x788
0x1002ebe54: mov      x28, x24
0x1002ebe58: cbz      w0, #0x1002ebee0
0x1002ebe5c: adrp     x0, #0x1003ee000  ; page 0x1003ee000
0x1002ebe60: add      x0, x0, #0xc88  ; cf@"IODeviceTree"
0x1002ebe64: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002ebe68: add      x2, x2, #0xd88  ; cf@":/chosen"
0x1002ebe6c: bl       #0x1003523a0  ; objc_msgSend$stringByAppendingString:  ; -[DeviceType init]+0x7a4
0x1002ebe70: mov      x29, x29
0x1002ebe74: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x7ac
0x1002ebe78: mov      x25, x0
0x1002ebe7c: adrp     x3, #0x1003ee000  ; page 0x1003ee000
0x1002ebe80: add      x3, x3, #0xe88  ; cf@"enable-avp-fairplay"
0x1002ebe84: mov      x0, x19
0x1002ebe88: mov      x2, x25
0x1002ebe8c: mov      w4, #0
0x1002ebe90: bl       #0x10034fea0  ; objc_msgSend$copyDeviceTreeInt:key:defaultValue:  ; -[DeviceType init]+0x7c8
0x1002ebe94: mov      x22, x0
0x1002ebe98: mov      x0, x25
0x1002ebe9c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x7d4
0x1002ebea0: mov      x0, x22
0x1002ebea4: bl       #0x10000240c  ; _isNSNumber+0x0  ; -[DeviceType init]+0x7dc
0x1002ebea8: mov      x29, x29
0x1002ebeac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x7e4
0x1002ebeb0: ldr      x24, [sp, #0x20]
0x1002ebeb4: cbz      x0, #0x1002ebed8
0x1002ebeb8: mov      x25, x0
0x1002ebebc: mov      x0, x22
0x1002ebec0: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; -[DeviceType init]+0x7f8
0x1002ebec4: mov      x26, x0
0x1002ebec8: mov      x0, x25
0x1002ebecc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x804
0x1002ebed0: cbz      w26, #0x1002ebed8
0x1002ebed4: strb     wzr, [x19, #0x15]
0x1002ebed8: ldr      x25, [sp, #0x28]
0x1002ebedc: b        #0x1002ebee8
0x1002ebee0: mov      x22, #0
0x1002ebee4: ldr      x24, [sp, #0x20]
0x1002ebee8: ldr      x0, [sp, #8]
0x1002ebeec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x824
0x1002ebef0: ldr      x0, [sp, #0x10]
0x1002ebef4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x82c
0x1002ebef8: mov      x0, x27
0x1002ebefc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x834