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