0x1002f20f4: pacibsp  
0x1002f20f8: sub      sp, sp, #0x60
0x1002f20fc: stp      x22, x21, [sp, #0x30]
0x1002f2100: stp      x20, x19, [sp, #0x40]
0x1002f2104: stp      x29, x30, [sp, #0x50]
0x1002f2108: add      x29, sp, #0x50
0x1002f210c: mov      x19, x1
0x1002f2110: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _performMigration+0x1c
0x1002f2114: add      x8, sp, #8
0x1002f2118: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f211c: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f2120: mov      x17, x8
0x1002f2124: movk     x17, #0x6ae1, lsl #48
0x1002f2128: pacda    x16, x17
0x1002f212c: str      x16, [sp, #8]
0x1002f2130: adrp     x9, #0x100353000  ; page 0x100353000
0x1002f2134: ldr      d0, [x9, #0x8a0]
0x1002f2138: str      d0, [sp, #0x10]
0x1002f213c: add      x8, x8, #0x10
0x1002f2140: adrp     x16, #0x1002f2000  ; page 0x1002f2000
0x1002f2144: add      x16, x16, #0x1d4  ; ___performMigration_block_invoke+0x0
0x1002f2148: pacia    x16, x8
0x1002f214c: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002f2150: add      x8, x8, #0x40  ; ___block_descriptor_40_e8_32s_e5_v8?0l+0x0
0x1002f2154: stp      x16, x8, [sp, #0x18]
0x1002f2158: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _performMigration+0x64
0x1002f215c: mov      x20, x0
0x1002f2160: str      x0, [sp, #0x28]
0x1002f2164: adrp     x8, #0x100400000  ; page 0x100400000
0x1002f2168: ldr      x8, [x8, #0xc38]  ; -> __mh_execute_header+0x0
0x1002f216c: cmn      x8, #1
0x1002f2170: b.ne     #0x1002f21c0
0x1002f2174: adrp     x22, #0x100400000  ; page 0x100400000
0x1002f2178: ldrb     w21, [x22, #0xc30]  ; -> __mh_execute_header+0x0
0x1002f217c: cbz      x19, #0x1002f2198
0x1002f2180: tbnz     w21, #0, #0x1002f2198
0x1002f2184: adrp     x8, #0x100400000  ; page 0x100400000
0x1002f2188: ldr      x0, [x8, #0xc40]  ; -> __mh_execute_header+0x0
0x1002f218c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _performMigration+0x98
0x1002f2190: str      x0, [x19]
0x1002f2194: ldrb     w21, [x22, #0xc30]  ; -> __mh_execute_header+0x0
0x1002f2198: ldr      x0, [sp, #0x28]
0x1002f219c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _performMigration+0xa8
0x1002f21a0: mov      x0, x20
0x1002f21a4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _performMigration+0xb0
0x1002f21a8: mov      x0, x21
0x1002f21ac: ldp      x29, x30, [sp, #0x50]
0x1002f21b0: ldp      x20, x19, [sp, #0x40]
0x1002f21b4: ldp      x22, x21, [sp, #0x30]
0x1002f21b8: add      sp, sp, #0x60
0x1002f21bc: retab    
0x1002f21c0: adrp     x0, #0x100400000  ; page 0x100400000
0x1002f21c4: add      x0, x0, #0xc38  ; _performMigration.onceToken+0x0
0x1002f21c8: add      x1, sp, #8
0x1002f21cc: bl       #0x10034ecdc  ; __merge_dict_cb.cold.1+0xb1c  ; _performMigration+0xd8
0x1002f21d0: b        #0x1002f2174