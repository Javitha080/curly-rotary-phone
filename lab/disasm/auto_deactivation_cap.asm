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
0x1002ec654: pacibsp  
0x1002ec658: stp      x20, x19, [sp, #-0x20]!
0x1002ec65c: stp      x29, x30, [sp, #0x10]
0x1002ec660: add      x29, sp, #0x10
0x1002ec664: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ec668: ldr      x0, [x8, #0x38]  ; -> _OBJC_CLASS_$_DeviceType+0x0
0x1002ec66c: bl       #0x1003521a0  ; objc_msgSend$sharedInstance  ; _use_hactivation+0x18
0x1002ec670: mov      x29, x29
0x1002ec674: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _use_hactivation+0x20
0x1002ec678: mov      x19, x0
0x1002ec67c: bl       #0x1003521c0  ; objc_msgSend$should_hactivate  ; _use_hactivation+0x28
0x1002ec680: mov      x20, x0
0x1002ec684: mov      x0, x19
0x1002ec688: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _use_hactivation+0x34
0x1002ec68c: mov      x0, x20
0x1002ec690: ldp      x29, x30, [sp, #0x10]
0x1002ec694: ldp      x20, x19, [sp], #0x20
0x1002ec698: retab    
0x1002ec69c: pacibsp  
0x1002ec6a0: stp      x20, x19, [sp, #-0x20]!
0x1002ec6a4: stp      x29, x30, [sp, #0x10]
0x1002ec6a8: add      x29, sp, #0x10
0x1002ec6ac: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ec6b0: ldr      x0, [x8, #0x38]  ; -> _OBJC_CLASS_$_DeviceType+0x0
0x1002ec6b4: bl       #0x1003521a0  ; objc_msgSend$sharedInstance  ; _device_supports_dcrt_oob+0x18
0x1002ec6b8: mov      x29, x29
0x1002ec6bc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _device_supports_dcrt_oob+0x20
0x1002ec6c0: mov      x19, x0
0x1002ec6c4: bl       #0x100350480  ; objc_msgSend$device_supports_dcrt_oob  ; _device_supports_dcrt_oob+0x28
0x1002ec6c8: mov      x20, x0
0x1002ec6cc: mov      x0, x19
0x1002ec6d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _device_supports_dcrt_oob+0x34
0x1002ec6d4: mov      x0, x20
0x1002ec6d8: ldp      x29, x30, [sp, #0x10]
0x1002ec6dc: ldp      x20, x19, [sp], #0x20
0x1002ec6e0: retab    
0x1002ec6e4: pacibsp  
0x1002ec6e8: stp      x20, x19, [sp, #-0x20]!
0x1002ec6ec: stp      x29, x30, [sp, #0x10]
0x1002ec6f0: add      x29, sp, #0x10
0x1002ec6f4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ec6f8: ldr      x0, [x8, #0x38]  ; -> _OBJC_CLASS_$_DeviceType+0x0
0x1002ec6fc: bl       #0x1003521a0  ; objc_msgSend$sharedInstance  ; _is_prodfused_demoted+0x18
0x1002ec700: mov      x29, x29
0x1002ec704: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _is_prodfused_demoted+0x20
0x1002ec708: mov      x19, x0
0x1002ec70c: bl       #0x100351020  ; objc_msgSend$is_prodfused_demoted  ; _is_prodfused_demoted+0x28
0x1002ec710: mov      x20, x0
0x1002ec714: mov      x0, x19
0x1002ec718: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _is_prodfused_demoted+0x34
0x1002ec71c: mov      x0, x20
0x1002ec720: ldp      x29, x30, [sp, #0x10]
0x1002ec724: ldp      x20, x19, [sp], #0x20
0x1002ec728: retab    
0x1002ec72c: pacibsp  
0x1002ec730: stp      x20, x19, [sp, #-0x20]!
0x1002ec734: stp      x29, x30, [sp, #0x10]
0x1002ec738: add      x29, sp, #0x10
0x1002ec73c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ec740: ldr      x0, [x8, #0x38]  ; -> _OBJC_CLASS_$_DeviceType+0x0
0x1002ec744: bl       #0x1003521a0  ; objc_msgSend$sharedInstance  ; _is_devfused_undemoted+0x18
0x1002ec748: mov      x29, x29
0x1002ec74c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _is_devfused_undemoted+0x20
0x1002ec750: mov      x19, x0
0x1002ec754: bl       #0x100350f20  ; objc_msgSend$is_devfused_undemoted  ; _is_devfused_undemoted+0x28
0x1002ec758: mov      x20, x0
0x1002ec75c: mov      x0, x19
0x1002ec760: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _is_devfused_undemoted+0x34
0x1002ec764: mov      x0, x20
0x1002ec768: ldp      x29, x30, [sp, #0x10]
0x1002ec76c: ldp      x20, x19, [sp], #0x20
0x1002ec770: retab    
0x1002ec774: pacibsp  
0x1002ec778: stp      x20, x19, [sp, #-0x20]!
0x1002ec77c: stp      x29, x30, [sp, #0x10]
0x1002ec780: add      x29, sp, #0x10
0x1002ec784: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ec788: ldr      x0, [x8, #0x38]  ; -> _OBJC_CLASS_$_DeviceType+0x0
0x1002ec78c: bl       #0x1003521a0  ; objc_msgSend$sharedInstance  ; _is_dev_board+0x18
0x1002ec790: mov      x29, x29
0x1002ec794: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _is_dev_board+0x20
0x1002ec798: mov      x19, x0
0x1002ec79c: bl       #0x100350f00  ; objc_msgSend$is_dev_board  ; _is_dev_board+0x28
0x1002ec7a0: mov      x20, x0
0x1002ec7a4: mov      x0, x19
0x1002ec7a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _is_dev_board+0x34
0x1002ec7ac: mov      x0, x20
0x1002ec7b0: ldp      x29, x30, [sp, #0x10]
0x1002ec7b4: ldp      x20, x19, [sp], #0x20
0x1002ec7b8: retab    
0x1002ec7bc: pacibsp  
0x1002ec7c0: stp      x20, x19, [sp, #-0x20]!
0x1002ec7c4: stp      x29, x30, [sp, #0x10]
0x1002ec7c8: add      x29, sp, #0x10
0x1002ec7cc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ec7d0: ldr      x0, [x8, #0x38]  ; -> _OBJC_CLASS_$_DeviceType+0x0
0x1002ec7d4: bl       #0x1003521a0  ; objc_msgSend$sharedInstance  ; _is_product_fpga+0x18
0x1002ec7d8: mov      x29, x29
0x1002ec7dc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _is_product_fpga+0x20
0x1002ec7e0: mov      x19, x0
0x1002ec7e4: bl       #0x100350f60  ; objc_msgSend$is_fpga  ; _is_product_fpga+0x28
0x1002ec7e8: mov      x20, x0
0x1002ec7ec: mov      x0, x19
0x1002ec7f0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _is_product_fpga+0x34
0x1002ec7f4: mov      x0, x20
0x1002ec7f8: ldp      x29, x30, [sp, #0x10]
0x1002ec7fc: ldp      x20, x19, [sp], #0x20