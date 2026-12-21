0x1002fef1c: pacibsp  
0x1002fef20: sub      sp, sp, #0x30
0x1002fef24: stp      x20, x19, [sp, #0x10]
0x1002fef28: stp      x29, x30, [sp, #0x20]
0x1002fef2c: add      x29, sp, #0x20
0x1002fef30: mov      x19, x1
0x1002fef34: str      xzr, [sp, #8]
0x1002fef38: add      x1, sp, #8
0x1002fef3c: bl       #0x1002f401c  ; _dealwith_activation+0x0  ; _handle_unbrick+0x20
0x1002fef40: mov      x20, x0
0x1002fef44: ldr      x0, [sp, #8]
0x1002fef48: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_unbrick+0x2c
0x1002fef4c: cbz      x19, #0x1002fef5c
0x1002fef50: tbnz     w20, #0, #0x1002fef5c
0x1002fef54: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _handle_unbrick+0x38
0x1002fef58: str      x0, [x19]
0x1002fef5c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_unbrick+0x40
0x1002fef60: mov      x0, x20
0x1002fef64: ldp      x29, x30, [sp, #0x20]
0x1002fef68: ldp      x20, x19, [sp, #0x10]
0x1002fef6c: add      sp, sp, #0x30
0x1002fef70: retab    