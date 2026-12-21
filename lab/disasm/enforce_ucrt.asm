0x1002f201c: pacibsp  
0x1002f2020: stp      x22, x21, [sp, #-0x30]!
0x1002f2024: stp      x20, x19, [sp, #0x10]
0x1002f2028: stp      x29, x30, [sp, #0x20]
0x1002f202c: add      x29, sp, #0x20
0x1002f2030: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _shouldEnforceValidUCRT+0x14
0x1002f2034: mov      x20, x0
0x1002f2038: bl       #0x1002f1f60  ; _overrideEnforceValidActivationRecordValue+0x0  ; _shouldEnforceValidUCRT+0x1c
0x1002f203c: mov      x29, x29
0x1002f2040: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _shouldEnforceValidUCRT+0x24
0x1002f2044: mov      x19, x0
0x1002f2048: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f204c: add      x8, x8, #0x678  ; _kMAEnforceValidActivationRecordKey+0x0
0x1002f2050: ldr      x2, [x8]  ; -> cf@"EnforceValidActivationRecord"
0x1002f2054: mov      x0, x20
0x1002f2058: mov      x1, #0
0x1002f205c: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _shouldEnforceValidUCRT+0x40
0x1002f2060: mov      x29, x29
0x1002f2064: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _shouldEnforceValidUCRT+0x48
0x1002f2068: mov      x21, x0
0x1002f206c: mov      x0, x20
0x1002f2070: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _shouldEnforceValidUCRT+0x54
0x1002f2074: mov      x0, x21
0x1002f2078: bl       #0x10000240c  ; _isNSNumber+0x0  ; _shouldEnforceValidUCRT+0x5c
0x1002f207c: mov      x29, x29
0x1002f2080: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _shouldEnforceValidUCRT+0x64
0x1002f2084: mov      x22, x0
0x1002f2088: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _shouldEnforceValidUCRT+0x6c
0x1002f208c: mov      x20, x0
0x1002f2090: mov      x0, x22
0x1002f2094: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _shouldEnforceValidUCRT+0x78
0x1002f2098: mov      x0, x21
0x1002f209c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _shouldEnforceValidUCRT+0x80
0x1002f20a0: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _shouldEnforceValidUCRT+0x84
0x1002f20a4: tbnz     w0, #0, #0x1002f20b4
0x1002f20a8: tbnz     w20, #0, #0x1002f20b4
0x1002f20ac: bl       #0x1002ecfb4  ; _device_supports_ucrt_enforcement+0x0  ; _shouldEnforceValidUCRT+0x90
0x1002f20b0: cbz      w0, #0x1002f20e8
0x1002f20b4: bl       #0x1002ec610  ; _platform_supports_automatic_deactivation+0x0  ; _shouldEnforceValidUCRT+0x98
0x1002f20b8: mov      x20, x0
0x1002f20bc: cbz      x19, #0x1002f20cc
0x1002f20c0: mov      x0, x19
0x1002f20c4: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _shouldEnforceValidUCRT+0xa8
0x1002f20c8: mov      x20, x0
0x1002f20cc: mov      x0, x19
0x1002f20d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _shouldEnforceValidUCRT+0xb4
0x1002f20d4: mov      x0, x20
0x1002f20d8: ldp      x29, x30, [sp, #0x20]
0x1002f20dc: ldp      x20, x19, [sp, #0x10]
0x1002f20e0: ldp      x22, x21, [sp], #0x30
0x1002f20e4: retab    
0x1002f20e8: mov      w20, #0
0x1002f20ec: cbnz     x19, #0x1002f20c0
0x1002f20f0: b        #0x1002f20cc