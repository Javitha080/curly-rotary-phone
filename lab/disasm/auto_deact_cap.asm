0x1002ec610: pacibsp  
0x1002ec614: stp      x29, x30, [sp, #-0x10]!
0x1002ec618: mov      x29, sp
0x1002ec61c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ec620: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x1002ec624: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x1002ec628: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _platform_supports_automatic_deactivation+0x18
0x1002ec62c: bl       #0x10034f18c  ; __merge_dict_cb.cold.1+0xfcc  ; _platform_supports_automatic_deactivation+0x1c
0x1002ec630: tbnz     w0, #0, #0x1002ec63c
0x1002ec634: bl       #0x1002ec654  ; _use_hactivation+0x0  ; _platform_supports_automatic_deactivation+0x24
0x1002ec638: tbz      w0, #0, #0x1002ec644
0x1002ec63c: mov      w0, #0
0x1002ec640: b        #0x1002ec64c
0x1002ec644: bl       #0x100323940  ; _is_virtual_machine+0x0  ; _platform_supports_automatic_deactivation+0x34
0x1002ec648: eor      w0, w0, #1
0x1002ec64c: ldp      x29, x30, [sp], #0x10
0x1002ec650: retab    