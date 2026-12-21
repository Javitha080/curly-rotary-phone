0x1002ebf80: pacibsp  
0x1002ebf84: stp      x22, x21, [sp, #-0x30]!
0x1002ebf88: stp      x20, x19, [sp, #0x10]
0x1002ebf8c: stp      x29, x30, [sp, #0x20]
0x1002ebf90: add      x29, sp, #0x20
0x1002ebf94: mov      x0, x3
0x1002ebf98: mov      x21, x2
0x1002ebf9c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[DeviceType copyDeviceTreeProperty:key:]+0x1c
0x1002ebfa0: mov      x19, x0
0x1002ebfa4: mov      x20, #0
0x1002ebfa8: cbz      x21, #0x1002ec000
0x1002ebfac: cbz      x19, #0x1002ec000
0x1002ebfb0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ebfb4: ldr      x8, [x8, #0x280]  ; -> __mh_execute_header+0x1b7
0x1002ebfb8: ldr      w20, [x8]  ; -> __mh_execute_header+0x0
0x1002ebfbc: mov      x0, x21
0x1002ebfc0: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; -[DeviceType copyDeviceTreeProperty:key:]+0x40
0x1002ebfc4: bl       #0x1003506c0  ; objc_msgSend$fileSystemRepresentation  ; -[DeviceType copyDeviceTreeProperty:key:]+0x44
0x1002ebfc8: mov      x1, x0
0x1002ebfcc: mov      x0, x20
0x1002ebfd0: bl       #0x10034e33c  ; __merge_dict_cb.cold.1+0x17c  ; -[DeviceType copyDeviceTreeProperty:key:]+0x50
0x1002ebfd4: cbz      w0, #0x1002ebffc
0x1002ebfd8: mov      x21, x0
0x1002ebfdc: mov      x1, x19
0x1002ebfe0: mov      x2, #0
0x1002ebfe4: mov      w3, #0
0x1002ebfe8: bl       #0x10034e32c  ; __merge_dict_cb.cold.1+0x16c  ; -[DeviceType copyDeviceTreeProperty:key:]+0x68
0x1002ebfec: mov      x20, x0
0x1002ebff0: mov      x0, x21
0x1002ebff4: bl       #0x10034e30c  ; __merge_dict_cb.cold.1+0x14c  ; -[DeviceType copyDeviceTreeProperty:key:]+0x74
0x1002ebff8: b        #0x1002ec000
0x1002ebffc: mov      x20, #0
0x1002ec000: mov      x0, x19
0x1002ec004: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[DeviceType copyDeviceTreeProperty:key:]+0x84
0x1002ec008: mov      x0, x20
0x1002ec00c: ldp      x29, x30, [sp, #0x20]
0x1002ec010: ldp      x20, x19, [sp, #0x10]
0x1002ec014: ldp      x22, x21, [sp], #0x30
0x1002ec018: retab    
0x1002ec01c: pacibsp  
0x1002ec020: sub      sp, sp, #0x30
0x1002ec024: stp      x20, x19, [sp, #0x10]
0x1002ec028: stp      x29, x30, [sp, #0x20]
0x1002ec02c: add      x29, sp, #0x20
0x1002ec030: str      xzr, [sp, #8]
0x1002ec034: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ec038: add      x0, x0, #0x303  ; c@"kern.bootsessionuuid"
0x1002ec03c: add      x2, sp, #8
0x1002ec040: mov      x1, #0
0x1002ec044: mov      x3, #0
0x1002ec048: mov      x4, #0
0x1002ec04c: bl       #0x10034f2cc  ; __merge_dict_cb.cold.1+0x110c  ; -[DeviceType copyBootSessionUUID]+0x30
0x1002ec050: cbz      w0, #0x1002ec05c
0x1002ec054: mov      x20, #0
0x1002ec058: b        #0x1002ec0c0
0x1002ec05c: ldr      x0, [sp, #8]
0x1002ec060: mov      x1, #0x4924
0x1002ec064: movk     x1, #0x7777, lsl #16
0x1002ec068: movk     x1, #0x40, lsl #32
0x1002ec06c: movk     x1, #0x100, lsl #48
0x1002ec070: bl       #0x10034ee7c  ; __merge_dict_cb.cold.1+0xcbc  ; -[DeviceType copyBootSessionUUID]+0x54
0x1002ec074: cbz      x0, #0x1002ec054
0x1002ec078: mov      x19, x0
0x1002ec07c: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ec080: add      x0, x0, #0x303  ; c@"kern.bootsessionuuid"
0x1002ec084: add      x2, sp, #8
0x1002ec088: mov      x1, x19
0x1002ec08c: mov      x3, #0
0x1002ec090: mov      x4, #0
0x1002ec094: bl       #0x10034f2cc  ; __merge_dict_cb.cold.1+0x110c  ; -[DeviceType copyBootSessionUUID]+0x78
0x1002ec098: mov      x20, #0
0x1002ec09c: cbnz     w0, #0x1002ec0b8
0x1002ec0a0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ec0a4: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x1002ec0a8: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; -[DeviceType copyBootSessionUUID]+0x8c
0x1002ec0ac: mov      x2, x19
0x1002ec0b0: bl       #0x100350d40  ; objc_msgSend$initWithUTF8String:  ; -[DeviceType copyBootSessionUUID]+0x94
0x1002ec0b4: mov      x20, x0
0x1002ec0b8: mov      x0, x19
0x1002ec0bc: bl       #0x10034edac  ; __merge_dict_cb.cold.1+0xbec  ; -[DeviceType copyBootSessionUUID]+0xa0
0x1002ec0c0: mov      x0, x20
0x1002ec0c4: ldp      x29, x30, [sp, #0x20]
0x1002ec0c8: ldp      x20, x19, [sp, #0x10]
0x1002ec0cc: add      sp, sp, #0x30
0x1002ec0d0: retab    