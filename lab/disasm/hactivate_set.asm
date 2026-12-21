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