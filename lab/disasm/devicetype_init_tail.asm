0x1002ebf00: mov      x0, x22
0x1002ebf04: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x83c
0x1002ebf08: ldr      x26, [sp, #0x18]
0x1002ebf0c: mov      x0, x21
0x1002ebf10: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x848
0x1002ebf14: mov      x0, x28
0x1002ebf18: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x850
0x1002ebf1c: mov      x0, x25
0x1002ebf20: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x858
0x1002ebf24: mov      x0, x26
0x1002ebf28: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x860
0x1002ebf2c: mov      x0, x24
0x1002ebf30: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x868
0x1002ebf34: mov      x0, x23
0x1002ebf38: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x870
0x1002ebf3c: mov      x0, x20
0x1002ebf40: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType init]+0x878
0x1002ebf44: mov      x0, x19
0x1002ebf48: ldp      x29, x30, [sp, #0x90]
0x1002ebf4c: ldp      x20, x19, [sp, #0x80]
0x1002ebf50: ldp      x22, x21, [sp, #0x70]
0x1002ebf54: ldp      x24, x23, [sp, #0x60]
0x1002ebf58: ldp      x26, x25, [sp, #0x50]
0x1002ebf5c: ldp      x28, x27, [sp, #0x40]
0x1002ebf60: add      sp, sp, #0xa0
0x1002ebf64: retab    
0x1002ebf68: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x1002ebf6c: add      x2, x2, #0xd78  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0xf0
0x1002ebf70: mov      x0, x21
0x1002ebf74: bl       #0x100350e80  ; objc_msgSend$isEqualToNumber:  ; -[DeviceType init]+0x8ac
0x1002ebf78: eor      w8, w0, #1
0x1002ebf7c: b        #0x1002eba00