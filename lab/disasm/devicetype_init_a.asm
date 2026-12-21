0x1002eb6c8: pacibsp  
0x1002eb6cc: sub      sp, sp, #0xa0
0x1002eb6d0: stp      x28, x27, [sp, #0x40]
0x1002eb6d4: stp      x26, x25, [sp, #0x50]
0x1002eb6d8: stp      x24, x23, [sp, #0x60]
0x1002eb6dc: stp      x22, x21, [sp, #0x70]
0x1002eb6e0: stp      x20, x19, [sp, #0x80]
0x1002eb6e4: stp      x29, x30, [sp, #0x90]
0x1002eb6e8: add      x29, sp, #0x90
0x1002eb6ec: adrp     x8, #0x1003f9000  ; page 0x1003f9000
0x1002eb6f0: ldr      x8, [x8, #0xca8]  ; -> _OBJC_CLASS_$_DeviceType+0x0
0x1002eb6f4: stp      x0, x8, [sp, #0x30]
0x1002eb6f8: adrp     x8, #0x1003fd000  ; page 0x1003fd000
0x1002eb6fc: ldr      x1, [x8, #0x930]  ; -> c@"init"
0x1002eb700: add      x0, sp, #0x30
0x1002eb704: bl       #0x10034efcc  ; __merge_dict_cb.cold.1+0xe0c  ; -[DeviceType init]+0x3c
0x1002eb708: mov      x19, x0
0x1002eb70c: cbz      x0, #0x1002ebf44
0x1002eb710: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb714: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x1002eb718: ldr      x20, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x1002eb71c: mov      x0, x20
0x1002eb720: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; -[DeviceType init]+0x58
0x1002eb724: bl       #0x10034f16c  ; __merge_dict_cb.cold.1+0xfac  ; -[DeviceType init]+0x5c
0x1002eb728: strb     w0, [x19, #0x16]
0x1002eb72c: mov      x0, x20
0x1002eb730: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; -[DeviceType init]+0x68
0x1002eb734: bl       #0x10034f17c  ; __merge_dict_cb.cold.1+0xfbc  ; -[DeviceType init]+0x6c
0x1002eb738: strb     w0, [x19, #0x18]
0x1002eb73c: adrp     x24, #0x1003fb000  ; page 0x1003fb000
0x1002eb740: ldr      x0, [x24, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1002eb744: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; -[DeviceType init]+0x7c
0x1002eb748: mov      x29, x29
0x1002eb74c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x84
0x1002eb750: mov      x20, x0
0x1002eb754: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002eb758: add      x2, x2, #0xca8  ; cf@"ProductType"
0x1002eb75c: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; -[DeviceType init]+0x94
0x1002eb760: mov      x21, x0
0x1002eb764: bl       #0x100002480  ; _isNSString+0x0  ; -[DeviceType init]+0x9c
0x1002eb768: mov      x29, x29
0x1002eb76c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0xa4
0x1002eb770: ldr      x8, [x19, #0x20]
0x1002eb774: str      x0, [x19, #0x20]
0x1002eb778: mov      x0, x8
0x1002eb77c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0xb4
0x1002eb780: mov      x0, x21
0x1002eb784: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0xbc
0x1002eb788: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eb78c: add      x2, x2, #0xbe8  ; cf@"HWModelStr"
0x1002eb790: mov      x0, x20
0x1002eb794: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; -[DeviceType init]+0xcc
0x1002eb798: mov      x21, x0
0x1002eb79c: bl       #0x100002480  ; _isNSString+0x0  ; -[DeviceType init]+0xd4
0x1002eb7a0: mov      x29, x29
0x1002eb7a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0xdc
0x1002eb7a8: ldr      x8, [x19, #0x30]
0x1002eb7ac: str      x0, [x19, #0x30]
0x1002eb7b0: mov      x0, x8
0x1002eb7b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0xec
0x1002eb7b8: mov      x0, x21
0x1002eb7bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0xf4
0x1002eb7c0: ldr      x0, [x19, #0x20]
0x1002eb7c4: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002eb7c8: add      x2, x2, #0xea8  ; cf@"iPod"
0x1002eb7cc: bl       #0x100350940  ; objc_msgSend$hasPrefix:  ; -[DeviceType init]+0x104
0x1002eb7d0: strb     w0, [x19, #0xf]
0x1002eb7d4: ldr      x0, [x19, #0x20]
0x1002eb7d8: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eb7dc: add      x2, x2, #0xc08  ; cf@"iPad"
0x1002eb7e0: bl       #0x100350940  ; objc_msgSend$hasPrefix:  ; -[DeviceType init]+0x118
0x1002eb7e4: strb     w0, [x19, #0x10]
0x1002eb7e8: ldr      x0, [x19, #0x20]
0x1002eb7ec: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eb7f0: add      x2, x2, #0x6e8  ; cf@"iPhone"
0x1002eb7f4: bl       #0x100350940  ; objc_msgSend$hasPrefix:  ; -[DeviceType init]+0x12c
0x1002eb7f8: strb     w0, [x19, #0x11]
0x1002eb7fc: ldr      x0, [x19, #0x20]
0x1002eb800: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eb804: add      x2, x2, #0xc28  ; cf@"AudioAccessory"
0x1002eb808: bl       #0x100350940  ; objc_msgSend$hasPrefix:  ; -[DeviceType init]+0x140
0x1002eb80c: strb     w0, [x19, #0x12]
0x1002eb810: ldr      x0, [x19, #0x20]
0x1002eb814: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eb818: add      x2, x2, #0xc48  ; cf@"HomeAccessory"
0x1002eb81c: bl       #0x100350940  ; objc_msgSend$hasPrefix:  ; -[DeviceType init]+0x154
0x1002eb820: strb     w0, [x19, #0x13]
0x1002eb824: ldr      x0, [x19, #0x30]
0x1002eb828: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eb82c: add      x2, x2, #0xc68  ; cf@"DEV"
0x1002eb830: bl       #0x100350960  ; objc_msgSend$hasSuffix:  ; -[DeviceType init]+0x168
0x1002eb834: strb     w0, [x19, #0xd]
0x1002eb838: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002eb83c: add      x2, x2, #0xe88  ; cf@"DeviceClass"
0x1002eb840: mov      x0, x20
0x1002eb844: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; -[DeviceType init]+0x17c
0x1002eb848: mov      x21, x0
0x1002eb84c: bl       #0x100002480  ; _isNSString+0x0  ; -[DeviceType init]+0x184
0x1002eb850: mov      x29, x29
0x1002eb854: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x18c
0x1002eb858: ldr      x8, [x19, #0x28]
0x1002eb85c: str      x0, [x19, #0x28]
0x1002eb860: mov      x0, x8
0x1002eb864: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x19c
0x1002eb868: mov      x0, x21
0x1002eb86c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x1a4
0x1002eb870: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eb874: add      x2, x2, #8  ; cf@"HasBaseband"
0x1002eb878: mov      x0, x20
0x1002eb87c: bl       #0x1003507a0  ; objc_msgSend$getBoolAnswer:  ; -[DeviceType init]+0x1b4
0x1002eb880: strb     w0, [x19, #0x14]
0x1002eb884: adrp     x21, #0x1003ee000  ; page 0x1003ee000
0x1002eb888: add      x21, x21, #0xc88  ; cf@"IODeviceTree"
0x1002eb88c: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eb890: add      x2, x2, #0xca8  ; cf@":/arm-io"
0x1002eb894: mov      x0, x21
0x1002eb898: bl       #0x1003523a0  ; objc_msgSend$stringByAppendingString:  ; -[DeviceType init]+0x1d0
0x1002eb89c: mov      x29, x29
0x1002eb8a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x1d8
0x1002eb8a4: mov      x22, x0
0x1002eb8a8: adrp     x3, #0x1003ee000  ; page 0x1003ee000
0x1002eb8ac: add      x3, x3, #0xcc8  ; cf@"soc-generation"
0x1002eb8b0: mov      x0, x19
0x1002eb8b4: mov      x2, x22
0x1002eb8b8: mov      x4, #0
0x1002eb8bc: bl       #0x10034fee0  ; objc_msgSend$copyDeviceTreeString:key:defaultValue:  ; -[DeviceType init]+0x1f4
0x1002eb8c0: mov      x23, x0
0x1002eb8c4: bl       #0x100352600  ; objc_msgSend$uppercaseString  ; -[DeviceType init]+0x1fc
0x1002eb8c8: mov      x29, x29
0x1002eb8cc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x204
0x1002eb8d0: ldr      x8, [x19, #0x38]
0x1002eb8d4: str      x0, [x19, #0x38]
0x1002eb8d8: mov      x0, x8
0x1002eb8dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x214
0x1002eb8e0: mov      x0, x23
0x1002eb8e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x21c
0x1002eb8e8: mov      x0, x22
0x1002eb8ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x224
0x1002eb8f0: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eb8f4: add      x2, x2, #0xce8  ; cf@":/product"
0x1002eb8f8: mov      x0, x21
0x1002eb8fc: bl       #0x1003523a0  ; objc_msgSend$stringByAppendingString:  ; -[DeviceType init]+0x234
0x1002eb900: mov      x29, x29
0x1002eb904: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x23c
0x1002eb908: mov      x21, x0
0x1002eb90c: adrp     x3, #0x1003ee000  ; page 0x1003ee000
0x1002eb910: add      x3, x3, #0xd08  ; cf@"ucrt-enforced"
0x1002eb914: mov      x0, x19
0x1002eb918: mov      x2, x21
0x1002eb91c: mov      w4, #0
0x1002eb920: bl       #0x10034fea0  ; objc_msgSend$copyDeviceTreeInt:key:defaultValue:  ; -[DeviceType init]+0x258
0x1002eb924: mov      x22, x0
0x1002eb928: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; -[DeviceType init]+0x260
0x1002eb92c: strb     w0, [x19, #0x19]
0x1002eb930: mov      x0, x22
0x1002eb934: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x26c
0x1002eb938: mov      x0, x21
0x1002eb93c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x274
0x1002eb940: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eb944: add      x2, x2, #0xd28  ; cf@"IsFactorySignedRestore"
0x1002eb948: mov      x0, x20
0x1002eb94c: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; -[DeviceType init]+0x284
0x1002eb950: mov      x21, x0
0x1002eb954: bl       #0x10000240c  ; _isNSNumber+0x0  ; -[DeviceType init]+0x28c
0x1002eb958: mov      x29, x29
0x1002eb95c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x294
0x1002eb960: mov      x22, x0
0x1002eb964: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; -[DeviceType init]+0x29c
0x1002eb968: strb     w0, [x19, #0x17]
0x1002eb96c: mov      x0, x22
0x1002eb970: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x2a8
0x1002eb974: mov      x0, x21
0x1002eb978: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x2b0
0x1002eb97c: ldr      x0, [x24, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1002eb980: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; -[DeviceType init]+0x2b8
0x1002eb984: mov      x29, x29
0x1002eb988: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x2c0
0x1002eb98c: mov      x22, x0
0x1002eb990: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002eb994: add      x2, x2, #0x3e8  ; cf@"ChipID"
0x1002eb998: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; -[DeviceType init]+0x2d0
0x1002eb99c: mov      x23, x0
0x1002eb9a0: bl       #0x10000240c  ; _isNSNumber+0x0  ; -[DeviceType init]+0x2d8
0x1002eb9a4: mov      x29, x29
0x1002eb9a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x2e0
0x1002eb9ac: mov      x21, x0
0x1002eb9b0: mov      x0, x23
0x1002eb9b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x2ec
0x1002eb9b8: mov      x0, x22
0x1002eb9bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x2f4
0x1002eb9c0: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002eb9c4: add      x2, x2, #0xd30  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0xa8
0x1002eb9c8: mov      x0, x21
0x1002eb9cc: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x304
0x1002eb9d0: tbnz     w0, #0, #0x1002eb9fc
0x1002eb9d4: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002eb9d8: add      x2, x2, #0xd48  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0xc0
0x1002eb9dc: mov      x0, x21
0x1002eb9e0: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x318
0x1002eb9e4: tbnz     w0, #0, #0x1002eb9fc
0x1002eb9e8: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002eb9ec: add      x2, x2, #0xd60  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0xd8
0x1002eb9f0: mov      x0, x21
0x1002eb9f4: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x32c
0x1002eb9f8: tbz      w0, #0, #0x1002ebf68
0x1002eb9fc: mov      w8, #0
0x1002eba00: strb     w8, [x19, #9]
0x1002eba04: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002eba08: add      x2, x2, #0xd78  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0xf0
0x1002eba0c: mov      x0, x21
0x1002eba10: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x348
0x1002eba14: tbnz     w0, #0, #0x1002eba2c
0x1002eba18: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002eba1c: add      x2, x2, #0xd48  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0xc0
0x1002eba20: mov      x0, x21
0x1002eba24: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x35c
0x1002eba28: tbz      w0, #0, #0x1002eba34
0x1002eba2c: mov      w8, #0
0x1002eba30: b        #0x1002eba48
0x1002eba34: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002eba38: add      x2, x2, #0xd60  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0xd8
0x1002eba3c: mov      x0, x21
0x1002eba40: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x378
0x1002eba44: eor      w8, w0, #1
0x1002eba48: strb     w8, [x19, #0xa]
0x1002eba4c: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eba50: add      x2, x2, #0xd48  ; cf@"DeviceSupportsFairPlaySecureVideoPath"
0x1002eba54: mov      x0, x20
0x1002eba58: bl       #0x1003507a0  ; objc_msgSend$getBoolAnswer:  ; -[DeviceType init]+0x390
0x1002eba5c: strb     w0, [x19, #8]
0x1002eba60: adrp     x26, #0x1003ee000  ; page 0x1003ee000
0x1002eba64: add      x26, x26, #0xc88  ; cf@"IODeviceTree"
0x1002eba68: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eba6c: add      x2, x2, #0xce8  ; cf@":/product"
0x1002eba70: mov      x0, x26
0x1002eba74: bl       #0x1003523a0  ; objc_msgSend$stringByAppendingString:  ; -[DeviceType init]+0x3ac
0x1002eba78: mov      x29, x29
0x1002eba7c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x3b4
0x1002eba80: mov      x22, x0
0x1002eba84: adrp     x3, #0x1003ee000  ; page 0x1003ee000
0x1002eba88: add      x3, x3, #0xd68  ; cf@"allow-hactivation"
0x1002eba8c: mov      x0, x19
0x1002eba90: mov      x2, x22
0x1002eba94: mov      w4, #0
0x1002eba98: bl       #0x10034fea0  ; objc_msgSend$copyDeviceTreeInt:key:defaultValue:  ; -[DeviceType init]+0x3d0
0x1002eba9c: mov      x28, x0
0x1002ebaa0: mov      x0, x22
0x1002ebaa4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x3dc
0x1002ebaa8: adrp     x27, #0x1003ee000  ; page 0x1003ee000
0x1002ebaac: add      x27, x27, #0xd88  ; cf@":/chosen"
0x1002ebab0: mov      x0, x26
0x1002ebab4: mov      x2, x27
0x1002ebab8: bl       #0x1003523a0  ; objc_msgSend$stringByAppendingString:  ; -[DeviceType init]+0x3f0
0x1002ebabc: mov      x29, x29
0x1002ebac0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x3f8
0x1002ebac4: mov      x22, x0
0x1002ebac8: adrp     x3, #0x1003ee000  ; page 0x1003ee000
0x1002ebacc: add      x3, x3, #0xda8  ; cf@"certificate-production-status"
0x1002ebad0: mov      x0, x19
0x1002ebad4: mov      x2, x22
0x1002ebad8: bl       #0x10034fe80  ; objc_msgSend$copyDeviceTreeInt:key:  ; -[DeviceType init]+0x410
0x1002ebadc: mov      x23, x0
0x1002ebae0: mov      x0, x22
0x1002ebae4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x41c
0x1002ebae8: mov      x0, x26
0x1002ebaec: mov      x2, x27
0x1002ebaf0: bl       #0x1003523a0  ; objc_msgSend$stringByAppendingString:  ; -[DeviceType init]+0x428
0x1002ebaf4: mov      x29, x29
0x1002ebaf8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType init]+0x430
0x1002ebafc: mov      x22, x0