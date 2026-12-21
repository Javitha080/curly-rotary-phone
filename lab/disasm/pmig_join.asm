0x1002f3218: mov      x19, #0
0x1002f321c: str      xzr, [sp, #0x48]
0x1002f3220: mov      x21, #0
0x1002f3224: mov      w20, #1
0x1002f3228: mov      x24, x28
0x1002f322c: ldr      x0, [sp, #0x50]
0x1002f3230: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x105c
0x1002f3234: mov      x0, x27
0x1002f3238: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x1064
0x1002f323c: ldr      x0, [sp, #0x40]
0x1002f3240: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x106c
0x1002f3244: mov      x0, x21
0x1002f3248: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x1074
0x1002f324c: ldr      x0, [sp, #0x48]
0x1002f3250: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x107c
0x1002f3254: mov      x0, x19
0x1002f3258: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x1084
0x1002f325c: ldr      x0, [sp, #0x90]
0x1002f3260: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x108c
0x1002f3264: ldr      x0, [sp, #0xa8]
0x1002f3268: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x1094
0x1002f326c: mov      x0, x26
0x1002f3270: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x109c
0x1002f3274: mov      x0, x24
0x1002f3278: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x10a4
0x1002f327c: mov      x27, x0
0x1002f3280: mov      x0, x28
0x1002f3284: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x10b0
0x1002f3288: tbz      w20, #0, #0x1002f3448
0x1002f328c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f3290: add      x8, x8, #0x668  ; c@"hD?"
0x1002f3294: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x1002f3298: mov      x0, x26
0x1002f329c: mov      x1, #0
0x1002f32a0: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; ___performMigration_block_invoke+0x10cc
0x1002f32a4: mov      x29, x29
0x1002f32a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x10d4
0x1002f32ac: mov      x21, x0
0x1002f32b0: bl       #0x100002480  ; _isNSString+0x0  ; ___performMigration_block_invoke+0x10dc
0x1002f32b4: mov      x29, x29
0x1002f32b8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x10e4
0x1002f32bc: mov      x19, x0
0x1002f32c0: mov      x0, x21
0x1002f32c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x10f0
0x1002f32c8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f32cc: add      x8, x8, #0x348  ; c@"h8?"
0x1002f32d0: ldr      x2, [x8]  ; -> cf@"Activated"
0x1002f32d4: mov      x0, x19
0x1002f32d8: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___performMigration_block_invoke+0x1104
0x1002f32dc: str      x22, [sp, #0x38]
0x1002f32e0: cbz      w0, #0x1002f348c
0x1002f32e4: bl       #0x1003122cc  ; _copy_device_region_info_path+0x0  ; ___performMigration_block_invoke+0x1110
0x1002f32e8: mov      x29, x29
0x1002f32ec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x1118
0x1002f32f0: mov      x24, x0
0x1002f32f4: cbz      x0, #0x1002f34a4
0x1002f32f8: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002f32fc: add      x2, x2, #0xd08  ; cf@"region_info.plist"
0x1002f3300: mov      x0, x24
0x1002f3304: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; ___performMigration_block_invoke+0x1130
0x1002f3308: mov      x29, x29
0x1002f330c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x1138
0x1002f3310: mov      x25, x0
0x1002f3314: adrp     x20, #0x1003fb000  ; page 0x1003fb000
0x1002f3318: ldr      x0, [x20, #0x220]  ; -> c@"list"
0x1002f331c: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; ___performMigration_block_invoke+0x1148
0x1002f3320: mov      x29, x29
0x1002f3324: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x1150
0x1002f3328: mov      x21, x0
0x1002f332c: mov      x2, x25
0x1002f3330: bl       #0x100350680  ; objc_msgSend$fileExistsAtPath:  ; ___performMigration_block_invoke+0x115c
0x1002f3334: mov      x22, x0
0x1002f3338: mov      x0, x21
0x1002f333c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x1168
0x1002f3340: tbnz     w22, #0, #0x1002f3494
0x1002f3344: str      x26, [sp, #0x28]
0x1002f3348: mov      x28, x23
0x1002f334c: ldr      x0, [x20, #0x220]  ; -> c@"list"
0x1002f3350: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; ___performMigration_block_invoke+0x117c
0x1002f3354: mov      x29, x29
0x1002f3358: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x1184
0x1002f335c: mov      x22, x0
0x1002f3360: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f3364: ldr      x8, [x8, #0x1d0]  ; -> c@"_objc_methlist"
0x1002f3368: ldr      x8, [x8]
0x1002f336c: str      x8, [sp, #0x160]
0x1002f3370: adrp     x8, #0x1003f9000  ; page 0x1003f9000
0x1002f3374: add      x8, x8, #0xdf0  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x168
0x1002f3378: str      x8, [sp, #0x220]
0x1002f337c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f3380: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1002f3384: add      x2, sp, #0x220
0x1002f3388: add      x3, sp, #0x160
0x1002f338c: mov      w4, #1
0x1002f3390: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; ___performMigration_block_invoke+0x11bc
0x1002f3394: mov      x29, x29
0x1002f3398: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x11c4
0x1002f339c: mov      x23, x0
0x1002f33a0: str      xzr, [sp, #0x2a0]
0x1002f33a4: add      x5, sp, #0x2a0
0x1002f33a8: mov      x0, x22
0x1002f33ac: mov      x2, x24
0x1002f33b0: mov      w3, #1
0x1002f33b4: mov      x4, x23
0x1002f33b8: bl       #0x100350080  ; objc_msgSend$createDirectoryAtPath:withIntermediateDirectories:attributes:error:  ; ___performMigration_block_invoke+0x11e4
0x1002f33bc: mov      x26, x0