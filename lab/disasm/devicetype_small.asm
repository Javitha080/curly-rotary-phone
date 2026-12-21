0x1002ec4d0: ldrb     w0, [x0, #0x15]
0x1002ec4d4: ret      
0x1002ec4d8: ldrb     w0, [x0, #0x16]
0x1002ec4dc: ret      
0x1002ec4e0: ldrb     w0, [x0, #0x17]
0x1002ec4e4: ret      
0x1002ec4e8: ldrb     w0, [x0, #0x18]
0x1002ec4ec: ret      
0x1002ec4f0: ldrb     w0, [x0, #0x19]
0x1002ec4f4: ret      
0x1002ec4f8: pacibsp  
0x1002ec4fc: stp      x20, x19, [sp, #-0x20]!
0x1002ec500: stp      x29, x30, [sp, #0x10]
0x1002ec504: add      x29, sp, #0x10
0x1002ec508: mov      x19, x0
0x1002ec50c: add      x0, x0, #0x38
0x1002ec510: mov      x1, #0
0x1002ec514: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; -[DeviceType .cxx_destruct]+0x1c
0x1002ec518: add      x0, x19, #0x30
0x1002ec51c: mov      x1, #0