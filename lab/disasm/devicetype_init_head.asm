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