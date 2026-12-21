0x1002ec26c: mov      x8, x0
0x1002ec270: mov      x0, #0
0x1002ec274: cbz      x2, #0x1002ec2c0
0x1002ec278: cbz      x3, #0x1002ec2c0
0x1002ec27c: pacibsp  
0x1002ec280: stp      x20, x19, [sp, #-0x20]!
0x1002ec284: stp      x29, x30, [sp, #0x10]
0x1002ec288: add      x29, sp, #0x10
0x1002ec28c: mov      x19, x4
0x1002ec290: mov      x0, x8
0x1002ec294: bl       #0x10034fe80  ; objc_msgSend$copyDeviceTreeInt:key:  ; -[DeviceType copyDeviceTreeInt:key:defaultValue:]+0x28
0x1002ec298: cbnz     x0, #0x1002ec2b4
0x1002ec29c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ec2a0: ldr      x0, [x8, #0x240]  ; -> __mh_execute_header+0x1af
0x1002ec2a4: mov      x2, x19
0x1002ec2a8: bl       #0x100351420  ; objc_msgSend$numberWithInt:  ; -[DeviceType copyDeviceTreeInt:key:defaultValue:]+0x3c
0x1002ec2ac: mov      x29, x29
0x1002ec2b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[DeviceType copyDeviceTreeInt:key:defaultValue:]+0x44
0x1002ec2b4: ldp      x29, x30, [sp, #0x10]
0x1002ec2b8: ldp      x20, x19, [sp], #0x20
0x1002ec2bc: autibsp  
0x1002ec2c0: ret      