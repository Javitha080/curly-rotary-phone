0x1002f2640: mov      x29, x29
0x1002f2644: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x470
0x1002f2648: mov      x21, x0
0x1002f264c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___performMigration_block_invoke+0x478
0x1002f2650: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x47c
0x1002f2654: mov      x0, x22
0x1002f2658: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x484
0x1002f265c: mov      x0, x21
0x1002f2660: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x48c
0x1002f2664: mov      x21, x0
0x1002f2668: mov      x0, x19
0x1002f266c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x498
0x1002f2670: cbz      x22, #0x1002f2b0c
0x1002f2674: ldr      x8, [sp, #0x88]
0x1002f2678: ldr      x0, [x8, #0x20]
0x1002f267c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x4a8
0x1002f2680: mov      x22, x0
0x1002f2684: cbz      x0, #0x1002f2cd8
0x1002f2688: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f268c: add      x8, x8, #0xca0  ; c@"h\?"
0x1002f2690: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.temporalactivation"
0x1002f2694: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___performMigration_block_invoke+0x4c0
0x1002f2698: mov      x19, x0
0x1002f269c: adrp     x8, #0x1003fb000  ; page 0x1003fb000