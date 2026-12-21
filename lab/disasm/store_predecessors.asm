0x1002fe700: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x18d0
0x1002fe704: mov      x29, x29
0x1002fe708: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x18d8
0x1002fe70c: mov      x22, x0
0x1002fe710: mov      x0, x23
0x1002fe714: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x18e4
0x1002fe718: stp      xzr, xzr, [sp, #0x50]
0x1002fe71c: mov      x20, #0
0x1002fe720: mov      x24, #0
0x1002fe724: stp      xzr, xzr, [sp, #0x80]
0x1002fe728: str      xzr, [sp, #0x90]
0x1002fe72c: mov      x21, #0
0x1002fe730: ldp      x23, x26, [sp, #0x10]
0x1002fe734: b        #0x1002fd7b4
0x1002fe738: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe73c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fe740: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fe744: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fe748: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fe74c: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fe750: add      x5, x5, #0x488  ; cf@"Failed to store activation record."
0x1002fe754: mov      w1, #0x10c1
0x1002fe758: mov      x3, #-1
0x1002fe75c: mov      x4, x24
0x1002fe760: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x1930
0x1002fe764: mov      x29, x29
0x1002fe768: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x1938
0x1002fe76c: mov      x22, x0
0x1002fe770: mov      x0, x24
0x1002fe774: b        #0x1002fe7f4
0x1002fe778: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe77c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fe780: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fe784: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fe788: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fe78c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002fe790: add      x5, x5, #0x8e8  ; cf@"Failed to create certificate from pem data."
0x1002fe794: mov      w1, #0x1084
0x1002fe798: mov      x3, #-1
0x1002fe79c: mov      x4, x23
0x1002fe7a0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x1970
0x1002fe7a4: mov      x29, x29
0x1002fe7a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x1978
0x1002fe7ac: mov      x22, x0
0x1002fe7b0: mov      x0, x23
0x1002fe7b4: b        #0x1002fe840
0x1002fe7b8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe7bc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fe7c0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fe7c4: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fe7c8: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fe7cc: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fe7d0: add      x5, x5, #0x4a8  ; cf@"Failed to set eligibility input."
0x1002fe7d4: mov      w1, #0x10c8
0x1002fe7d8: mov      x3, #-1
0x1002fe7dc: mov      x4, x21
0x1002fe7e0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x19b0
0x1002fe7e4: mov      x29, x29
0x1002fe7e8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x19b8
0x1002fe7ec: mov      x22, x0
0x1002fe7f0: mov      x0, x21
0x1002fe7f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x19c4
0x1002fe7f8: stp      xzr, xzr, [sp, #0x50]
0x1002fe7fc: ldr      x26, [sp, #0x18]
0x1002fe800: b        #0x1002fe3e0
0x1002fe804: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe808: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fe80c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fe810: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fe814: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fe818: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fe81c: add      x5, x5, #0x3c8  ; cf@"Failed to copy certificate validity date."
0x1002fe820: mov      w1, #0x108a
0x1002fe824: mov      x3, #-1
0x1002fe828: mov      x4, x24
0x1002fe82c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x19fc
0x1002fe830: mov      x29, x29
0x1002fe834: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x1a04
0x1002fe838: mov      x22, x0
0x1002fe83c: mov      x0, x24
0x1002fe840: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x1a10
0x1002fe844: stp      xzr, xzr, [sp, #0x50]
0x1002fe848: mov      x24, #0
0x1002fe84c: stp      xzr, xzr, [sp, #0x80]
0x1002fe850: str      xzr, [sp, #0x90]
0x1002fe854: ldp      x23, x26, [sp, #0x10]
0x1002fe858: ldr      x20, [sp, #0x20]
0x1002fe85c: b        #0x1002fd7b4
0x1002fe860: str      xzr, [sp, #0x80]
0x1002fe864: str      xzr, [sp, #0x90]
0x1002fe868: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fe86c: ldr      x0, [x8, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1002fe870: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _handle_activate+0x1a40
0x1002fe874: mov      x29, x29
0x1002fe878: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x1a48
0x1002fe87c: mov      x22, x0
0x1002fe880: adrp     x21, #0x1003f0000  ; page 0x1003f0000
0x1002fe884: add      x21, x21, #0x428  ; cf@"DeviceSupportsBatteryInformation"
0x1002fe888: mov      x2, x21
0x1002fe88c: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _handle_activate+0x1a5c
0x1002fe890: mov      x19, x0
0x1002fe894: mov      x0, x22
0x1002fe898: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x1a68
0x1002fe89c: str      x19, [sp, #0x88]
0x1002fe8a0: mov      x0, x19
0x1002fe8a4: bl       #0x10000240c  ; _isNSNumber+0x0  ; _handle_activate+0x1a74
0x1002fe8a8: mov      x29, x29
0x1002fe8ac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x1a7c
0x1002fe8b0: mov      x22, x0
0x1002fe8b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x1a84
0x1002fe8b8: cbz      x22, #0x1002fe990
0x1002fe8bc: ldr      x0, [sp, #0x88]
0x1002fe8c0: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _handle_activate+0x1a90
0x1002fe8c4: cbz      w0, #0x1002fe8f8
0x1002fe8c8: str      x24, [sp, #0xe8]
0x1002fe8cc: add      x1, sp, #0xe8
0x1002fe8d0: ldr      x0, [sp, #0x38]
0x1002fe8d4: bl       #0x100325998  ; _setBatteryDateOfFirtUse+0x0  ; _handle_activate+0x1aa4
0x1002fe8d8: mov      x22, x0
0x1002fe8dc: ldr      x0, [sp, #0xe8]
0x1002fe8e0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x1ab0
0x1002fe8e4: mov      x21, x0
0x1002fe8e8: mov      x0, x24
0x1002fe8ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x1abc
0x1002fe8f0: tbz      w22, #0, #0x1002fea50
0x1002fe8f4: mov      x24, x21
0x1002fe8f8: str      x24, [sp, #0xe0]
0x1002fe8fc: add      x3, sp, #0xe0
0x1002fe900: ldr      x0, [sp, #0x30]
0x1002fe904: ldr      x1, [sp, #0x10]
0x1002fe908: ldr      x2, [sp, #0xb0]
0x1002fe90c: bl       #0x1002d9d30  ; _storeUCRT+0x0  ; _handle_activate+0x1adc
0x1002fe910: mov      x22, x0
0x1002fe914: ldr      x0, [sp, #0xe0]
0x1002fe918: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x1ae8
0x1002fe91c: mov      x21, x0
0x1002fe920: mov      x0, x24
0x1002fe924: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x1af4
0x1002fe928: tbz      w22, #0, #0x1002fea2c
0x1002fe92c: ldr      x19, [sp, #0x60]
0x1002fe930: ldr      x24, [sp, #0xb8]
0x1002fe934: ldr      x23, [sp, #0x10]
0x1002fe938: ldr      x20, [sp, #0x20]
0x1002fe93c: b        #0x1002fe644
0x1002fe940: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe944: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fe948: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fe94c: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fe950: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fe954: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fe958: add      x5, x5, #0x4c8  ; cf@"Failed to store device region info."
0x1002fe95c: mov      w1, #0x10ce