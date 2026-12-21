# range_1002eb6c8_1002ebf80  0x1002eb6c8..0x1002ebf80  (0x8b8 bytes, 558 insns)
0x1002eb6c8: pacibsp  
0x1002eb6cc: sub      sp, sp, #0xa0
0x1002eb6d0: stp      x28, x27, [sp, #0x40]
0x1002eb6d4: stp      x26, x25, [sp, #0x50]
0x1002eb6d8: stp      x24, x23, [sp, #0x60]
0x1002eb6dc: stp      x22, x21, [sp, #0x70]
0x1002eb6e0: stp      x20, x19, [sp, #0x80]
0x1002eb6e4: stp      x29, x30, [sp, #0x90]
0x1002eb6e8: add      x29, sp, #0x90
0x1002eb6ec: adrp     x8, #0x1003f9000
0x1002eb6f0: ldr      x8, [x8, #0xca8]
0x1002eb6f4: stp      x0, x8, [sp, #0x30]
0x1002eb6f8: adrp     x8, #0x1003fd000
0x1002eb6fc: ldr      x1, [x8, #0x930]
0x1002eb700: add      x0, sp, #0x30
0x1002eb704: bl       #0x10034efcc  ; -> IMPORT _objc_msgSendSuper2
0x1002eb708: mov      x19, x0
0x1002eb70c: cbz      x0, #0x1002ebf44
0x1002eb710: adrp     x8, #0x1003d1000
0x1002eb714: add      x8, x8, #0xc68
0x1002eb718: ldr      x20, [x8]
0x1002eb71c: mov      x0, x20
0x1002eb720: bl       #0x10034f5c0  ; -> _objc_msgSend$UTF8String
0x1002eb724: bl       #0x10034f16c  ; -> IMPORT _os_variant_allows_internal_security_policies
0x1002eb728: strb     w0, [x19, #0x16]
0x1002eb72c: mov      x0, x20
0x1002eb730: bl       #0x10034f5c0  ; -> _objc_msgSend$UTF8String
0x1002eb734: bl       #0x10034f17c  ; -> IMPORT _os_variant_has_internal_diagnostics
0x1002eb738: strb     w0, [x19, #0x18]
0x1002eb73c: adrp     x24, #0x1003fb000
0x1002eb740: ldr      x0, [x24, #0x40]
0x1002eb744: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002eb748: mov      x29, x29
0x1002eb74c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002eb750: mov      x20, x0
0x1002eb754: adrp     x2, #0x1003ed000
0x1002eb758: add      x2, x2, #0xca8  ; STR 'ProductType'
0x1002eb75c: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002eb760: mov      x21, x0
0x1002eb764: bl       #0x100002480  ; -> _isNSString
0x1002eb768: mov      x29, x29
0x1002eb76c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002eb770: ldr      x8, [x19, #0x20]
0x1002eb774: str      x0, [x19, #0x20]
0x1002eb778: mov      x0, x8
0x1002eb77c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb780: mov      x0, x21
0x1002eb784: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb788: adrp     x2, #0x1003ee000
0x1002eb78c: add      x2, x2, #0xbe8  ; STR 'HWModelStr'
0x1002eb790: mov      x0, x20
0x1002eb794: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002eb798: mov      x21, x0
0x1002eb79c: bl       #0x100002480  ; -> _isNSString
0x1002eb7a0: mov      x29, x29
0x1002eb7a4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002eb7a8: ldr      x8, [x19, #0x30]
0x1002eb7ac: str      x0, [x19, #0x30]
0x1002eb7b0: mov      x0, x8
0x1002eb7b4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb7b8: mov      x0, x21
0x1002eb7bc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb7c0: ldr      x0, [x19, #0x20]
0x1002eb7c4: adrp     x2, #0x1003ed000
0x1002eb7c8: add      x2, x2, #0xea8  ; STR 'iPod'
0x1002eb7cc: bl       #0x100350940  ; -> _objc_msgSend$hasPrefix:
0x1002eb7d0: strb     w0, [x19, #0xf]
0x1002eb7d4: ldr      x0, [x19, #0x20]
0x1002eb7d8: adrp     x2, #0x1003ee000
0x1002eb7dc: add      x2, x2, #0xc08  ; STR 'iPad'
0x1002eb7e0: bl       #0x100350940  ; -> _objc_msgSend$hasPrefix:
0x1002eb7e4: strb     w0, [x19, #0x10]
0x1002eb7e8: ldr      x0, [x19, #0x20]
0x1002eb7ec: adrp     x2, #0x1003ee000
0x1002eb7f0: add      x2, x2, #0x6e8  ; STR 'iPhone'
0x1002eb7f4: bl       #0x100350940  ; -> _objc_msgSend$hasPrefix:
0x1002eb7f8: strb     w0, [x19, #0x11]
0x1002eb7fc: ldr      x0, [x19, #0x20]
0x1002eb800: adrp     x2, #0x1003ee000
0x1002eb804: add      x2, x2, #0xc28  ; STR 'AudioAccessory'
0x1002eb808: bl       #0x100350940  ; -> _objc_msgSend$hasPrefix:
0x1002eb80c: strb     w0, [x19, #0x12]
0x1002eb810: ldr      x0, [x19, #0x20]
0x1002eb814: adrp     x2, #0x1003ee000
0x1002eb818: add      x2, x2, #0xc48  ; STR 'HomeAccessory'
0x1002eb81c: bl       #0x100350940  ; -> _objc_msgSend$hasPrefix:
0x1002eb820: strb     w0, [x19, #0x13]
0x1002eb824: ldr      x0, [x19, #0x30]
0x1002eb828: adrp     x2, #0x1003ee000
0x1002eb82c: add      x2, x2, #0xc68  ; STR 'DEV'
0x1002eb830: bl       #0x100350960  ; -> _objc_msgSend$hasSuffix:
0x1002eb834: strb     w0, [x19, #0xd]
0x1002eb838: adrp     x2, #0x1003ed000
0x1002eb83c: add      x2, x2, #0xe88  ; STR 'DeviceClass'
0x1002eb840: mov      x0, x20
0x1002eb844: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002eb848: mov      x21, x0
0x1002eb84c: bl       #0x100002480  ; -> _isNSString
0x1002eb850: mov      x29, x29
0x1002eb854: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002eb858: ldr      x8, [x19, #0x28]
0x1002eb85c: str      x0, [x19, #0x28]
0x1002eb860: mov      x0, x8
0x1002eb864: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb868: mov      x0, x21
0x1002eb86c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb870: adrp     x2, #0x1003ee000
0x1002eb874: add      x2, x2, #8  ; STR 'HasBaseband'
0x1002eb878: mov      x0, x20
0x1002eb87c: bl       #0x1003507a0  ; -> _objc_msgSend$getBoolAnswer:
0x1002eb880: strb     w0, [x19, #0x14]
0x1002eb884: adrp     x21, #0x1003ee000
0x1002eb888: add      x21, x21, #0xc88  ; STR 'IODeviceTree'
0x1002eb88c: adrp     x2, #0x1003ee000
0x1002eb890: add      x2, x2, #0xca8  ; STR ':/arm-io'
0x1002eb894: mov      x0, x21
0x1002eb898: bl       #0x1003523a0  ; -> _objc_msgSend$stringByAppendingString:
0x1002eb89c: mov      x29, x29
0x1002eb8a0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002eb8a4: mov      x22, x0
0x1002eb8a8: adrp     x3, #0x1003ee000
0x1002eb8ac: add      x3, x3, #0xcc8  ; STR 'soc-generation'
0x1002eb8b0: mov      x0, x19
0x1002eb8b4: mov      x2, x22
0x1002eb8b8: mov      x4, #0
0x1002eb8bc: bl       #0x10034fee0  ; -> _objc_msgSend$copyDeviceTreeString:key:defaultValue:
0x1002eb8c0: mov      x23, x0
0x1002eb8c4: bl       #0x100352600  ; -> _objc_msgSend$uppercaseString
0x1002eb8c8: mov      x29, x29
0x1002eb8cc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002eb8d0: ldr      x8, [x19, #0x38]
0x1002eb8d4: str      x0, [x19, #0x38]
0x1002eb8d8: mov      x0, x8
0x1002eb8dc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb8e0: mov      x0, x23
0x1002eb8e4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb8e8: mov      x0, x22
0x1002eb8ec: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb8f0: adrp     x2, #0x1003ee000
0x1002eb8f4: add      x2, x2, #0xce8  ; STR ':/product'
0x1002eb8f8: mov      x0, x21
0x1002eb8fc: bl       #0x1003523a0  ; -> _objc_msgSend$stringByAppendingString:
0x1002eb900: mov      x29, x29
0x1002eb904: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002eb908: mov      x21, x0
0x1002eb90c: adrp     x3, #0x1003ee000
0x1002eb910: add      x3, x3, #0xd08  ; STR 'ucrt-enforced'
0x1002eb914: mov      x0, x19
0x1002eb918: mov      x2, x21
0x1002eb91c: mov      w4, #0
0x1002eb920: bl       #0x10034fea0  ; -> _objc_msgSend$copyDeviceTreeInt:key:defaultValue:
0x1002eb924: mov      x22, x0
0x1002eb928: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002eb92c: strb     w0, [x19, #0x19]
0x1002eb930: mov      x0, x22
0x1002eb934: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb938: mov      x0, x21
0x1002eb93c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb940: adrp     x2, #0x1003ee000
0x1002eb944: add      x2, x2, #0xd28  ; STR 'IsFactorySignedRestore'
0x1002eb948: mov      x0, x20
0x1002eb94c: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002eb950: mov      x21, x0
0x1002eb954: bl       #0x10000240c  ; -> _isNSNumber
0x1002eb958: mov      x29, x29
0x1002eb95c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002eb960: mov      x22, x0
0x1002eb964: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002eb968: strb     w0, [x19, #0x17]
0x1002eb96c: mov      x0, x22
0x1002eb970: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb974: mov      x0, x21
0x1002eb978: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb97c: ldr      x0, [x24, #0x40]
0x1002eb980: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002eb984: mov      x29, x29
0x1002eb988: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002eb98c: mov      x22, x0
0x1002eb990: adrp     x2, #0x1003ed000
0x1002eb994: add      x2, x2, #0x3e8  ; STR 'ChipID'
0x1002eb998: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002eb99c: mov      x23, x0
0x1002eb9a0: bl       #0x10000240c  ; -> _isNSNumber
0x1002eb9a4: mov      x29, x29
0x1002eb9a8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002eb9ac: mov      x21, x0
0x1002eb9b0: mov      x0, x23
0x1002eb9b4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb9b8: mov      x0, x22
0x1002eb9bc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002eb9c0: adrp     x2, #0x1003f9000
0x1002eb9c4: add      x2, x2, #0xd30
0x1002eb9c8: mov      x0, x21
0x1002eb9cc: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002eb9d0: tbnz     w0, #0, #0x1002eb9fc
0x1002eb9d4: adrp     x2, #0x1003f9000
0x1002eb9d8: add      x2, x2, #0xd48
0x1002eb9dc: mov      x0, x21
0x1002eb9e0: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002eb9e4: tbnz     w0, #0, #0x1002eb9fc
0x1002eb9e8: adrp     x2, #0x1003f9000
0x1002eb9ec: add      x2, x2, #0xd60
0x1002eb9f0: mov      x0, x21
0x1002eb9f4: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002eb9f8: tbz      w0, #0, #0x1002ebf68
0x1002eb9fc: mov      w8, #0
0x1002eba00: strb     w8, [x19, #9]
0x1002eba04: adrp     x2, #0x1003f9000
0x1002eba08: add      x2, x2, #0xd78
0x1002eba0c: mov      x0, x21
0x1002eba10: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002eba14: tbnz     w0, #0, #0x1002eba2c
0x1002eba18: adrp     x2, #0x1003f9000
0x1002eba1c: add      x2, x2, #0xd48
0x1002eba20: mov      x0, x21
0x1002eba24: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002eba28: tbz      w0, #0, #0x1002eba34
0x1002eba2c: mov      w8, #0
0x1002eba30: b        #0x1002eba48  ; -> -[DeviceType init]+0x380
0x1002eba34: adrp     x2, #0x1003f9000
0x1002eba38: add      x2, x2, #0xd60
0x1002eba3c: mov      x0, x21
0x1002eba40: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002eba44: eor      w8, w0, #1
0x1002eba48: strb     w8, [x19, #0xa]
0x1002eba4c: adrp     x2, #0x1003ee000
0x1002eba50: add      x2, x2, #0xd48  ; STR 'DeviceSupportsFairPlaySecureVideoPath'
0x1002eba54: mov      x0, x20
0x1002eba58: bl       #0x1003507a0  ; -> _objc_msgSend$getBoolAnswer:
0x1002eba5c: strb     w0, [x19, #8]
0x1002eba60: adrp     x26, #0x1003ee000
0x1002eba64: add      x26, x26, #0xc88  ; STR 'IODeviceTree'
0x1002eba68: adrp     x2, #0x1003ee000
0x1002eba6c: add      x2, x2, #0xce8  ; STR ':/product'
0x1002eba70: mov      x0, x26
0x1002eba74: bl       #0x1003523a0  ; -> _objc_msgSend$stringByAppendingString:
0x1002eba78: mov      x29, x29
0x1002eba7c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002eba80: mov      x22, x0
0x1002eba84: adrp     x3, #0x1003ee000
0x1002eba88: add      x3, x3, #0xd68  ; STR 'allow-hactivation'
0x1002eba8c: mov      x0, x19
0x1002eba90: mov      x2, x22
0x1002eba94: mov      w4, #0
0x1002eba98: bl       #0x10034fea0  ; -> _objc_msgSend$copyDeviceTreeInt:key:defaultValue:
0x1002eba9c: mov      x28, x0
0x1002ebaa0: mov      x0, x22
0x1002ebaa4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebaa8: adrp     x27, #0x1003ee000
0x1002ebaac: add      x27, x27, #0xd88  ; STR ':/chosen'
0x1002ebab0: mov      x0, x26
0x1002ebab4: mov      x2, x27
0x1002ebab8: bl       #0x1003523a0  ; -> _objc_msgSend$stringByAppendingString:
0x1002ebabc: mov      x29, x29
0x1002ebac0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebac4: mov      x22, x0
0x1002ebac8: adrp     x3, #0x1003ee000
0x1002ebacc: add      x3, x3, #0xda8  ; STR 'certificate-production-status'
0x1002ebad0: mov      x0, x19
0x1002ebad4: mov      x2, x22
0x1002ebad8: bl       #0x10034fe80  ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x1002ebadc: mov      x23, x0
0x1002ebae0: mov      x0, x22
0x1002ebae4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebae8: mov      x0, x26
0x1002ebaec: mov      x2, x27
0x1002ebaf0: bl       #0x1003523a0  ; -> _objc_msgSend$stringByAppendingString:
0x1002ebaf4: mov      x29, x29
0x1002ebaf8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebafc: mov      x22, x0
0x1002ebb00: adrp     x3, #0x1003ee000
0x1002ebb04: add      x3, x3, #0xdc8  ; STR 'effective-production-status-ap'
0x1002ebb08: mov      x0, x19
0x1002ebb0c: mov      x2, x22
0x1002ebb10: bl       #0x10034fe80  ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x1002ebb14: mov      x24, x0
0x1002ebb18: mov      x0, x22
0x1002ebb1c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebb20: mov      x0, x26
0x1002ebb24: mov      x2, x27
0x1002ebb28: bl       #0x1003523a0  ; -> _objc_msgSend$stringByAppendingString:
0x1002ebb2c: mov      x29, x29
0x1002ebb30: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebb34: mov      x22, x0
0x1002ebb38: adrp     x3, #0x1003ee000
0x1002ebb3c: add      x3, x3, #0xde8  ; STR 'certificate-security-mode'
0x1002ebb40: mov      x0, x19
0x1002ebb44: mov      x2, x22
0x1002ebb48: bl       #0x10034fe80  ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x1002ebb4c: mov      x25, x0
0x1002ebb50: mov      x0, x22
0x1002ebb54: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebb58: mov      x0, x26
0x1002ebb5c: mov      x2, x27
0x1002ebb60: bl       #0x1003523a0  ; -> _objc_msgSend$stringByAppendingString:
0x1002ebb64: mov      x29, x29
0x1002ebb68: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebb6c: mov      x22, x0
0x1002ebb70: adrp     x3, #0x1003ee000
0x1002ebb74: add      x3, x3, #0xe08  ; STR 'effective-security-mode-sep'
0x1002ebb78: mov      x0, x19
0x1002ebb7c: mov      x2, x22
0x1002ebb80: bl       #0x10034fe80  ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x1002ebb84: mov      x26, x0
0x1002ebb88: mov      x0, x22
0x1002ebb8c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebb90: cbz      x23, #0x1002ebc58
0x1002ebb94: cbz      x24, #0x1002ebc58
0x1002ebb98: cbz      x26, #0x1002ebc58
0x1002ebb9c: cbz      x25, #0x1002ebc58
0x1002ebba0: adrp     x2, #0x1003f9000
0x1002ebba4: add      x2, x2, #0xd90
0x1002ebba8: mov      x0, x23
0x1002ebbac: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002ebbb0: cbz      w0, #0x1002ebbfc
0x1002ebbb4: adrp     x2, #0x1003f9000
0x1002ebbb8: add      x2, x2, #0xda8
0x1002ebbbc: mov      x0, x24
0x1002ebbc0: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002ebbc4: cbz      w0, #0x1002ebbfc
0x1002ebbc8: adrp     x2, #0x1003f9000
0x1002ebbcc: add      x2, x2, #0xd90
0x1002ebbd0: mov      x0, x25
0x1002ebbd4: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002ebbd8: cbz      w0, #0x1002ebbfc
0x1002ebbdc: adrp     x2, #0x1003f9000
0x1002ebbe0: add      x2, x2, #0xd90
0x1002ebbe4: mov      x0, x26
0x1002ebbe8: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002ebbec: cbz      w0, #0x1002ebbfc
0x1002ebbf0: mov      w8, #1
0x1002ebbf4: strb     w8, [x19, #0x15]
0x1002ebbf8: strb     w8, [x19, #0xb]
0x1002ebbfc: adrp     x2, #0x1003f9000
0x1002ebc00: add      x2, x2, #0xda8
0x1002ebc04: mov      x0, x23
0x1002ebc08: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002ebc0c: cbz      w0, #0x1002ebc58
0x1002ebc10: adrp     x2, #0x1003f9000
0x1002ebc14: add      x2, x2, #0xda8
0x1002ebc18: mov      x0, x24
0x1002ebc1c: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002ebc20: cbz      w0, #0x1002ebc58
0x1002ebc24: adrp     x2, #0x1003f9000
0x1002ebc28: add      x2, x2, #0xd90
0x1002ebc2c: mov      x0, x25
0x1002ebc30: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002ebc34: cbz      w0, #0x1002ebc58
0x1002ebc38: adrp     x2, #0x1003f9000
0x1002ebc3c: add      x2, x2, #0xd90
0x1002ebc40: mov      x0, x26
0x1002ebc44: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002ebc48: cbz      w0, #0x1002ebc58
0x1002ebc4c: mov      w8, #1
0x1002ebc50: strb     w8, [x19, #0x15]
0x1002ebc54: strb     w8, [x19, #0xc]
0x1002ebc58: ldrb     w8, [x19, #0x16]
0x1002ebc5c: cmp      w8, #1
0x1002ebc60: b.ne     #0x1002ebf0c
0x1002ebc64: ldrb     w8, [x19, #0x15]
0x1002ebc68: tbnz     w8, #0, #0x1002ebc80
0x1002ebc6c: adrp     x2, #0x1003ee000
0x1002ebc70: add      x2, x2, #0xe28  ; STR 'ShouldHactivate'
0x1002ebc74: mov      x0, x20
0x1002ebc78: bl       #0x1003507a0  ; -> _objc_msgSend$getBoolAnswer:
0x1002ebc7c: strb     w0, [x19, #0x15]
0x1002ebc80: mov      x0, x19
0x1002ebc84: bl       #0x10034fde0  ; -> _objc_msgSend$copyBootArgs
0x1002ebc88: mov      x27, x0
0x1002ebc8c: adrp     x8, #0x1003fb000
0x1002ebc90: ldr      x0, [x8, #0x208]
0x1002ebc94: bl       #0x1003526e0  ; -> _objc_msgSend$whitespaceCharacterSet
0x1002ebc98: mov      x29, x29
0x1002ebc9c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebca0: mov      x22, x0
0x1002ebca4: str      x27, [sp, #0x10]
0x1002ebca8: mov      x0, x27
0x1002ebcac: mov      x2, x22
0x1002ebcb0: bl       #0x10034fc80  ; -> _objc_msgSend$componentsSeparatedByCharactersInSet:
0x1002ebcb4: mov      x29, x29
0x1002ebcb8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebcbc: mov      x27, x0
0x1002ebcc0: mov      x0, x22
0x1002ebcc4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebcc8: ldr      x0, [x19, #0x20]
0x1002ebccc: adrp     x2, #0x1003ee000
0x1002ebcd0: add      x2, x2, #0xe48  ; STR 'iFPGA'
0x1002ebcd4: bl       #0x10034fd20  ; -> _objc_msgSend$containsString:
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
0x1002ebd00: bl       #0x10000240c  ; -> _isNSNumber
0x1002ebd04: mov      x29, x29
0x1002ebd08: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebd0c: cbz      x0, #0x1002ebd34
0x1002ebd10: mov      x22, x0
0x1002ebd14: mov      x0, x28
0x1002ebd18: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002ebd1c: mov      x25, x0
0x1002ebd20: mov      x0, x22
0x1002ebd24: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebd28: cbz      w25, #0x1002ebd34
0x1002ebd2c: mov      w8, #1
0x1002ebd30: strb     w8, [x19, #0x15]
0x1002ebd34: str      x24, [sp, #0x20]
0x1002ebd38: adrp     x2, #0x1003ee000
0x1002ebd3c: add      x2, x2, #0xbc8  ; STR 'disable-hactivation-ma=1'
0x1002ebd40: mov      x0, x27
0x1002ebd44: bl       #0x10034fd00  ; -> _objc_msgSend$containsObject:
0x1002ebd48: cbz      w0, #0x1002ebd50
0x1002ebd4c: strb     wzr, [x19, #0x15]
0x1002ebd50: str      x27, [sp, #8]
0x1002ebd54: mov      x24, x28
0x1002ebd58: adrp     x8, #0x1003fb000
0x1002ebd5c: ldr      x0, [x8, #0x220]
0x1002ebd60: bl       #0x1003503e0  ; -> _objc_msgSend$defaultManager
0x1002ebd64: mov      x29, x29
0x1002ebd68: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebd6c: mov      x22, x0
0x1002ebd70: adrp     x2, #0x1003ee000
0x1002ebd74: add      x2, x2, #0xba8  ; STR '/AppleInternal/Lockdown/.hactivateoff'
0x1002ebd78: bl       #0x100350680  ; -> _objc_msgSend$fileExistsAtPath:
0x1002ebd7c: mov      x25, x0
0x1002ebd80: mov      x0, x22
0x1002ebd84: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebd88: cbz      w25, #0x1002ebd90
0x1002ebd8c: strb     wzr, [x19, #0x15]
0x1002ebd90: str      x26, [sp, #0x18]
0x1002ebd94: adrp     x8, #0x1003fb000
0x1002ebd98: ldr      x0, [x8, #0x180]
0x1002ebd9c: bl       #0x10034ef0c  ; -> IMPORT _objc_alloc
0x1002ebda0: mov      x22, x0
0x1002ebda4: adrp     x2, #0x1003ee000
0x1002ebda8: add      x2, x2, #0xe68  ; STR 'com.apple.mobileactivationd'
0x1002ebdac: bl       #0x100351620  ; -> _objc_msgSend$persistentDomainForName:
0x1002ebdb0: mov      x29, x29
0x1002ebdb4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebdb8: mov      x27, x0
0x1002ebdbc: mov      x0, x22
0x1002ebdc0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebdc4: adrp     x8, #0x1003d1000
0x1002ebdc8: add      x8, x8, #0x850
0x1002ebdcc: ldr      x25, [x8]
0x1002ebdd0: mov      x0, x27
0x1002ebdd4: mov      x2, x25
0x1002ebdd8: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002ebddc: mov      x29, x29
0x1002ebde0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebde4: mov      x22, x0
0x1002ebde8: bl       #0x10000240c  ; -> _isNSNumber
0x1002ebdec: mov      x29, x29
0x1002ebdf0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebdf4: cbz      x0, #0x1002ebe44
0x1002ebdf8: mov      x28, x0
0x1002ebdfc: mov      x0, x27
0x1002ebe00: mov      x2, x25
0x1002ebe04: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002ebe08: mov      x29, x29
0x1002ebe0c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebe10: mov      x25, x0
0x1002ebe14: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002ebe18: mov      x26, x0
0x1002ebe1c: mov      x0, x25
0x1002ebe20: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebe24: mov      x0, x28
0x1002ebe28: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebe2c: mov      x0, x22
0x1002ebe30: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebe34: ldr      x25, [sp, #0x28]
0x1002ebe38: cbz      w26, #0x1002ebe50
0x1002ebe3c: strb     wzr, [x19, #0x15]
0x1002ebe40: b        #0x1002ebe50  ; -> -[DeviceType init]+0x788
0x1002ebe44: mov      x0, x22
0x1002ebe48: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebe4c: ldr      x25, [sp, #0x28]
0x1002ebe50: bl       #0x100323940  ; -> _is_virtual_machine
0x1002ebe54: mov      x28, x24
0x1002ebe58: cbz      w0, #0x1002ebee0
0x1002ebe5c: adrp     x0, #0x1003ee000
0x1002ebe60: add      x0, x0, #0xc88  ; STR 'IODeviceTree'
0x1002ebe64: adrp     x2, #0x1003ee000
0x1002ebe68: add      x2, x2, #0xd88  ; STR ':/chosen'
0x1002ebe6c: bl       #0x1003523a0  ; -> _objc_msgSend$stringByAppendingString:
0x1002ebe70: mov      x29, x29
0x1002ebe74: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebe78: mov      x25, x0
0x1002ebe7c: adrp     x3, #0x1003ee000
0x1002ebe80: add      x3, x3, #0xe88  ; STR 'enable-avp-fairplay'
0x1002ebe84: mov      x0, x19
0x1002ebe88: mov      x2, x25
0x1002ebe8c: mov      w4, #0
0x1002ebe90: bl       #0x10034fea0  ; -> _objc_msgSend$copyDeviceTreeInt:key:defaultValue:
0x1002ebe94: mov      x22, x0
0x1002ebe98: mov      x0, x25
0x1002ebe9c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebea0: mov      x0, x22
0x1002ebea4: bl       #0x10000240c  ; -> _isNSNumber
0x1002ebea8: mov      x29, x29
0x1002ebeac: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ebeb0: ldr      x24, [sp, #0x20]
0x1002ebeb4: cbz      x0, #0x1002ebed8
0x1002ebeb8: mov      x25, x0
0x1002ebebc: mov      x0, x22
0x1002ebec0: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002ebec4: mov      x26, x0
0x1002ebec8: mov      x0, x25
0x1002ebecc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebed0: cbz      w26, #0x1002ebed8
0x1002ebed4: strb     wzr, [x19, #0x15]
0x1002ebed8: ldr      x25, [sp, #0x28]
0x1002ebedc: b        #0x1002ebee8  ; -> -[DeviceType init]+0x820
0x1002ebee0: mov      x22, #0
0x1002ebee4: ldr      x24, [sp, #0x20]
0x1002ebee8: ldr      x0, [sp, #8]
0x1002ebeec: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebef0: ldr      x0, [sp, #0x10]
0x1002ebef4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebef8: mov      x0, x27
0x1002ebefc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebf00: mov      x0, x22
0x1002ebf04: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebf08: ldr      x26, [sp, #0x18]
0x1002ebf0c: mov      x0, x21
0x1002ebf10: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebf14: mov      x0, x28
0x1002ebf18: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebf1c: mov      x0, x25
0x1002ebf20: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebf24: mov      x0, x26
0x1002ebf28: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebf2c: mov      x0, x24
0x1002ebf30: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebf34: mov      x0, x23
0x1002ebf38: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebf3c: mov      x0, x20
0x1002ebf40: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ebf44: mov      x0, x19
0x1002ebf48: ldp      x29, x30, [sp, #0x90]
0x1002ebf4c: ldp      x20, x19, [sp, #0x80]
0x1002ebf50: ldp      x22, x21, [sp, #0x70]
0x1002ebf54: ldp      x24, x23, [sp, #0x60]
0x1002ebf58: ldp      x26, x25, [sp, #0x50]
0x1002ebf5c: ldp      x28, x27, [sp, #0x40]
0x1002ebf60: add      sp, sp, #0xa0
0x1002ebf64: retab    
0x1002ebf68: adrp     x2, #0x1003f9000
0x1002ebf6c: add      x2, x2, #0xd78
0x1002ebf70: mov      x0, x21
0x1002ebf74: bl       #0x100350e80  ; -> _objc_msgSend$isEqualToNumber:
0x1002ebf78: eor      w8, w0, #1
0x1002ebf7c: b        #0x1002eba00  ; -> -[DeviceType init]+0x338
