0x10033c390: ldr      x0, [sp, #0x1b8]
0x10033c394: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1178
0x10033c398: ldr      x0, [sp, #0x1b0]
0x10033c39c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1180
0x10033c3a0: mov      w26, #1
0x10033c3a4: mov      x22, x19
0x10033c3a8: mov      x0, x25
0x10033c3ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1190
0x10033c3b0: ldr      x0, [sp, #0x70]
0x10033c3b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1198
0x10033c3b8: ldr      x0, [sp, #0x30]
0x10033c3bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11a0
0x10033c3c0: ldr      x0, [sp, #0x38]
0x10033c3c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11a8
0x10033c3c8: mov      x0, x23
0x10033c3cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11b0
0x10033c3d0: mov      x0, x21
0x10033c3d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11b8
0x10033c3d8: ldr      x0, [sp, #0x40]
0x10033c3dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11c0
0x10033c3e0: mov      x0, x27
0x10033c3e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11c8
0x10033c3e8: mov      x0, x24
0x10033c3ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11d0
0x10033c3f0: mov      x0, x22
0x10033c3f4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x11d8
0x10033c3f8: mov      x21, x0
0x10033c3fc: mov      x0, x19
0x10033c400: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11e4
0x10033c404: tbz      w26, #0, #0x10033c734
0x10033c408: bl       #0x100325898  ; _data_migration_supported+0x0  ; _main+0x11ec
0x10033c40c: ldr      x23, [sp, #0x48]
0x10033c410: cbz      w0, #0x10033c420
0x10033c414: mov      x0, x24
0x10033c418: bl       #0x1002f49ec  ; _preSydroDataMigrationCompleted+0x0  ; _main+0x11fc
0x10033c41c: cbz      w0, #0x10033c620
0x10033c420: str      x21, [sp, #0xd0]
0x10033c424: add      x1, sp, #0xd0
0x10033c428: mov      x0, x24
0x10033c42c: bl       #0x1002f20f4  ; _performMigration+0x0  ; _main+0x1210
0x10033c430: mov      x20, x0
0x10033c434: ldr      x0, [sp, #0xd0]
0x10033c438: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x121c
0x10033c43c: mov      x19, x0
0x10033c440: mov      x0, x21
0x10033c444: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1228
0x10033c448: ldr      x25, [sp, #0x28]
0x10033c44c: tbz      w20, #0, #0x10033c750
0x10033c450: mov      x21, x19
0x10033c454: str      x21, [sp, #0x98]
0x10033c458: add      x1, sp, #0x98
0x10033c45c: mov      x0, x24
0x10033c460: bl       #0x100315b44  ; _initializeTrialClient+0x0  ; _main+0x1244
0x10033c464: mov      x19, x0
0x10033c468: ldr      x0, [sp, #0x98]
0x10033c46c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x1250
0x10033c470: mov      x20, x0
0x10033c474: mov      x0, x21
0x10033c478: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x125c
0x10033c47c: tbz      w19, #0, #0x10033c73c
0x10033c480: adrp     x8, #0x1003fe000  ; page 0x1003fe000
0x10033c484: add      x0, x8, #0xdc8  ; _OBJC_CLASS_$_MobileActivationDaemon+0x0
0x10033c488: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _main+0x126c
0x10033c48c: mov      x2, x24
0x10033c490: mov      x3, x25
0x10033c494: bl       #0x100350b60  ; objc_msgSend$initWithContext:Queue:  ; _main+0x1278
0x10033c498: cbz      x0, #0x10033c744
0x10033c49c: mov      x19, x0
0x10033c4a0: ldr      x0, [sp, #0x88]
0x10033c4a4: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _main+0x1288
0x10033c4a8: bl       #0x10034f18c  ; __merge_dict_cb.cold.1+0xfcc  ; _main+0x128c
0x10033c4ac: tbnz     w0, #0, #0x10033c4c0
0x10033c4b0: mov      x0, x19
0x10033c4b4: mov      x1, x25
0x10033c4b8: bl       #0x1002e5428  ; _init_lockdown_server+0x0  ; _main+0x129c
0x10033c4bc: tbz      w0, #0, #0x10033c758
0x10033c4c0: adrp     x8, #0x100400000  ; page 0x100400000
0x10033c4c4: ldr      x22, [x8, #0xea8]  ; -> __mh_execute_header+0x0
0x10033c4c8: mov      x0, x24
0x10033c4cc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x12b0