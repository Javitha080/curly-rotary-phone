0x1002f1e84: pacibsp  
0x1002f1e88: stp      x22, x21, [sp, #-0x30]!
0x1002f1e8c: stp      x20, x19, [sp, #0x10]
0x1002f1e90: stp      x29, x30, [sp, #0x20]
0x1002f1e94: add      x29, sp, #0x20
0x1002f1e98: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _shouldEnforceValidActivationRecord+0x14
0x1002f1e9c: mov      x20, x0
0x1002f1ea0: bl       #0x1002f1f60  ; _overrideEnforceValidActivationRecordValue+0x0  ; _shouldEnforceValidActivationRecord+0x1c
0x1002f1ea4: mov      x29, x29
0x1002f1ea8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _shouldEnforceValidActivationRecord+0x24
0x1002f1eac: mov      x19, x0
0x1002f1eb0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f1eb4: add      x8, x8, #0x678  ; _kMAEnforceValidActivationRecordKey+0x0
0x1002f1eb8: ldr      x2, [x8]  ; -> cf@"EnforceValidActivationRecord"
0x1002f1ebc: mov      x0, x20
0x1002f1ec0: mov      x1, #0
0x1002f1ec4: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _shouldEnforceValidActivationRecord+0x40
0x1002f1ec8: mov      x29, x29
0x1002f1ecc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _shouldEnforceValidActivationRecord+0x48
0x1002f1ed0: mov      x21, x0
0x1002f1ed4: mov      x0, x20
0x1002f1ed8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _shouldEnforceValidActivationRecord+0x54
0x1002f1edc: mov      x0, x21
0x1002f1ee0: bl       #0x10000240c  ; _isNSNumber+0x0  ; _shouldEnforceValidActivationRecord+0x5c
0x1002f1ee4: mov      x29, x29
0x1002f1ee8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _shouldEnforceValidActivationRecord+0x64
0x1002f1eec: mov      x22, x0
0x1002f1ef0: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _shouldEnforceValidActivationRecord+0x6c
0x1002f1ef4: mov      x20, x0
0x1002f1ef8: mov      x0, x22
0x1002f1efc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _shouldEnforceValidActivationRecord+0x78
0x1002f1f00: mov      x0, x21
0x1002f1f04: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _shouldEnforceValidActivationRecord+0x80
0x1002f1f08: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _shouldEnforceValidActivationRecord+0x84
0x1002f1f0c: tbnz     w0, #0, #0x1002f1f28
0x1002f1f10: tbnz     w20, #0, #0x1002f1f28
0x1002f1f14: bl       #0x1002ecfb4  ; _device_supports_ucrt_enforcement+0x0  ; _shouldEnforceValidActivationRecord+0x90
0x1002f1f18: tbnz     w0, #0, #0x1002f1f2c
0x1002f1f1c: mov      w20, #0
0x1002f1f20: cbnz     x19, #0x1002f1f38
0x1002f1f24: b        #0x1002f1f44
0x1002f1f28: tbnz     w0, #0, #0x1002f1f1c
0x1002f1f2c: bl       #0x1002ec610  ; _platform_supports_automatic_deactivation+0x0  ; _shouldEnforceValidActivationRecord+0xa8
0x1002f1f30: mov      x20, x0
0x1002f1f34: cbz      x19, #0x1002f1f44
0x1002f1f38: mov      x0, x19
0x1002f1f3c: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _shouldEnforceValidActivationRecord+0xb8
0x1002f1f40: mov      x20, x0
0x1002f1f44: mov      x0, x19
0x1002f1f48: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _shouldEnforceValidActivationRecord+0xc4
0x1002f1f4c: mov      x0, x20
0x1002f1f50: ldp      x29, x30, [sp, #0x20]
0x1002f1f54: ldp      x20, x19, [sp, #0x10]
0x1002f1f58: ldp      x22, x21, [sp], #0x30
0x1002f1f5c: retab    
0x1002f1f60: pacibsp  
0x1002f1f64: stp      x22, x21, [sp, #-0x30]!
0x1002f1f68: stp      x20, x19, [sp, #0x10]
0x1002f1f6c: stp      x29, x30, [sp, #0x20]
0x1002f1f70: add      x29, sp, #0x20
0x1002f1f74: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _overrideEnforceValidActivationRecordValue+0x14
0x1002f1f78: cbz      w0, #0x1002f1ff4
0x1002f1f7c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f1f80: ldr      x0, [x8, #0x180]  ; -> __mh_execute_header+0x197
0x1002f1f84: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _overrideEnforceValidActivationRecordValue+0x24
0x1002f1f88: mov      x19, x0
0x1002f1f8c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f1f90: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x1002f1f94: ldr      x2, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x1002f1f98: bl       #0x100351620  ; objc_msgSend$persistentDomainForName:  ; _overrideEnforceValidActivationRecordValue+0x38
0x1002f1f9c: mov      x29, x29
0x1002f1fa0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _overrideEnforceValidActivationRecordValue+0x40
0x1002f1fa4: mov      x20, x0
0x1002f1fa8: mov      x0, x19
0x1002f1fac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _overrideEnforceValidActivationRecordValue+0x4c
0x1002f1fb0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f1fb4: add      x8, x8, #0x758  ; _kMAEnforceValidActivationRecordOverrideValue+0x0
0x1002f1fb8: ldr      x2, [x8]  ; -> cf@"EnforceValidActivationRecordOverrideValue"
0x1002f1fbc: mov      x0, x20
0x1002f1fc0: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _overrideEnforceValidActivationRecordValue+0x60
0x1002f1fc4: mov      x29, x29
0x1002f1fc8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _overrideEnforceValidActivationRecordValue+0x68
0x1002f1fcc: mov      x21, x0
0x1002f1fd0: bl       #0x10000240c  ; _isNSNumber+0x0  ; _overrideEnforceValidActivationRecordValue+0x70
0x1002f1fd4: mov      x29, x29
0x1002f1fd8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _overrideEnforceValidActivationRecordValue+0x78
0x1002f1fdc: mov      x19, x0
0x1002f1fe0: mov      x0, x21
0x1002f1fe4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _overrideEnforceValidActivationRecordValue+0x84
0x1002f1fe8: mov      x0, x20
0x1002f1fec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _overrideEnforceValidActivationRecordValue+0x8c
0x1002f1ff0: b        #0x1002f1ff8
0x1002f1ff4: mov      x19, #0
0x1002f1ff8: mov      x0, x19
0x1002f1ffc: ldp      x29, x30, [sp, #0x20]
0x1002f2000: ldp      x20, x19, [sp, #0x10]
0x1002f2004: ldp      x22, x21, [sp], #0x30
0x1002f2008: autibsp  
0x1002f200c: eor      x16, x30, x30, lsl #1
0x1002f2010: tbz      x16, #0x3e, #0x1002f2018
0x1002f2014: brk      #0xc471
0x1002f2018: b        #0x10034ef5c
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