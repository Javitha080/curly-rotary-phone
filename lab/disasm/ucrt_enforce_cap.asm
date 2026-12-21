0x1002ecfb4: pacibsp  
0x1002ecfb8: stp      x20, x19, [sp, #-0x20]!
0x1002ecfbc: stp      x29, x30, [sp, #0x10]
0x1002ecfc0: add      x29, sp, #0x10
0x1002ecfc4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ecfc8: ldr      x0, [x8, #0x38]  ; -> _OBJC_CLASS_$_DeviceType+0x0
0x1002ecfcc: bl       #0x1003521a0  ; objc_msgSend$sharedInstance  ; _device_supports_ucrt_enforcement+0x18
0x1002ecfd0: mov      x29, x29
0x1002ecfd4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _device_supports_ucrt_enforcement+0x20
0x1002ecfd8: mov      x19, x0
0x1002ecfdc: bl       #0x100352560  ; objc_msgSend$ucrt_enforced  ; _device_supports_ucrt_enforcement+0x28
0x1002ecfe0: mov      x20, x0
0x1002ecfe4: mov      x0, x19
0x1002ecfe8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _device_supports_ucrt_enforcement+0x34
0x1002ecfec: mov      x0, x20
0x1002ecff0: ldp      x29, x30, [sp, #0x10]