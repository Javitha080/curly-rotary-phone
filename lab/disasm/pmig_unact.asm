0x1002f3448: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f344c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f3450: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f3454: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f3458: add      x0, x0, #0x45c  ; c@"perform_data_migration"
0x1002f345c: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002f3460: add      x5, x5, #0x688  ; cf@"Failed to perform data migration task."
0x1002f3464: mov      w1, #0x705
0x1002f3468: mov      x3, #-1
0x1002f346c: mov      x4, x27
0x1002f3470: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0x129c
0x1002f3474: mov      x29, x29
0x1002f3478: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x12a4
0x1002f347c: mov      x19, x0
0x1002f3480: mov      x0, x27
0x1002f3484: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x12b0
0x1002f3488: b        #0x1002f2488
0x1002f348c: mov      x25, #0
0x1002f3490: mov      x24, #0
0x1002f3494: mov      x21, #0
0x1002f3498: mov      w20, #1
0x1002f349c: mov      x22, x27
0x1002f34a0: b        #0x1002f3588
0x1002f34a4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f34a8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f34ac: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f34b0: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f34b4: add      x0, x0, #0xbe0  ; c@"perform_luck_data_migration_tasks"
0x1002f34b8: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002f34bc: add      x5, x5, #0xce8  ; cf@"Failed to retrieve the device region path."
0x1002f34c0: mov      w1, #0x6b3
0x1002f34c4: mov      x3, #-1
0x1002f34c8: mov      x4, #0
0x1002f34cc: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0x12f8
0x1002f34d0: mov      x29, x29
0x1002f34d4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x1300
0x1002f34d8: mov      x22, x0
0x1002f34dc: mov      x25, #0
0x1002f34e0: b        #0x1002f3578
0x1002f34e4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f34e8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f34ec: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f34f0: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f34f4: add      x0, x0, #0xb24  ; c@"perform_dawn_data_migration_tasks"
0x1002f34f8: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002f34fc: add      x5, x5, #0xc68  ; cf@"Failed to parse DCRT DER cert chain."
0x1002f3500: mov      w1, #0x66e
0x1002f3504: mov      x3, #-1
0x1002f3508: mov      x4, x20
0x1002f350c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0x1338
0x1002f3510: mov      x29, x29
0x1002f3514: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x1340
0x1002f3518: mov      x24, x0
0x1002f351c: mov      x0, x20
0x1002f3520: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x134c
0x1002f3524: mov      x21, #0
0x1002f3528: b        #0x1002f2f54
0x1002f352c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f3530: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f3534: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f3538: str      x24, [sp]
0x1002f353c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f3540: add      x0, x0, #0xbe0  ; c@"perform_luck_data_migration_tasks"
0x1002f3544: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002f3548: add      x5, x5, #0xa48  ; cf@"Failed to create %@."
0x1002f354c: mov      w1, #0x6be
0x1002f3550: mov      x3, #-1
0x1002f3554: mov      x4, x21
0x1002f3558: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0x1384
0x1002f355c: mov      x29, x29