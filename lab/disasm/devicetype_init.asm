0x1002eb6c0: brk      #0xc471
0x1002eb6c4: b        #0x10034f00c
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