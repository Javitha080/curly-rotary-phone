0x100325898: pacibsp  
0x10032589c: stp      x20, x19, [sp, #-0x20]!
0x1003258a0: stp      x29, x30, [sp, #0x10]
0x1003258a4: add      x29, sp, #0x10
0x1003258a8: adrp     x0, #0x1003bd000  ; page 0x1003bd000
0x1003258ac: add      x0, x0, #0x94  ; c@"UserManagement"
0x1003258b0: adrp     x1, #0x1003bd000  ; page 0x1003bd000
0x1003258b4: add      x1, x1, #0xa3  ; c@"LocalUserEnrollment"
0x1003258b8: bl       #0x10034e83c  ; __merge_dict_cb.cold.1+0x67c  ; _data_migration_supported+0x20
0x1003258bc: cbz      w0, #0x1003258fc
0x1003258c0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003258c4: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x1003258c8: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x1003258cc: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _data_migration_supported+0x34
0x1003258d0: bl       #0x10034f18c  ; __merge_dict_cb.cold.1+0xfcc  ; _data_migration_supported+0x38
0x1003258d4: tbnz     w0, #0, #0x1003258fc
0x1003258d8: bl       #0x10034f4dc  ; __merge_dict_cb.cold.1+0x131c  ; _data_migration_supported+0x40
0x1003258dc: cbz      w0, #0x1003258fc
0x1003258e0: adrp     x8, #0x100400000  ; page 0x100400000
0x1003258e4: ldr      x8, [x8, #0xdb0]  ; -> __mh_execute_header+0x0
0x1003258e8: cmn      x8, #1
0x1003258ec: b.ne     #0x100325944
0x1003258f0: adrp     x8, #0x100400000  ; page 0x100400000
0x1003258f4: ldrb     w8, [x8, #0xdb8]  ; -> __mh_execute_header+0x0
0x1003258f8: tbnz     w8, #1, #0x10032590c
0x1003258fc: mov      w0, #0
0x100325900: ldp      x29, x30, [sp, #0x10]
0x100325904: ldp      x20, x19, [sp], #0x20
0x100325908: retab    
0x10032590c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100325910: ldr      x0, [x8, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x100325914: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _data_migration_supported+0x7c
0x100325918: mov      x29, x29
0x10032591c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _data_migration_supported+0x84
0x100325920: mov      x19, x0
0x100325924: adrp     x2, #0x1003f3000  ; page 0x1003f3000
0x100325928: add      x2, x2, #0x5e8  ; cf@"DeviceSupportsMultiUser"
0x10032592c: bl       #0x1003507a0  ; objc_msgSend$getBoolAnswer:  ; _data_migration_supported+0x94
0x100325930: mov      x20, x0
0x100325934: mov      x0, x19
0x100325938: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_migration_supported+0xa0
0x10032593c: mov      x0, x20
0x100325940: b        #0x100325900
0x100325944: bl       #0x10034bc44  ; _is_upgrade_installed_build.cold.1+0x0  ; _data_migration_supported+0xac
0x100325948: b        #0x1003258f0
0x10032594c: pacibsp  
0x100325950: stp      x29, x30, [sp, #-0x10]!
0x100325954: mov      x29, sp
0x100325958: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032595c: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0