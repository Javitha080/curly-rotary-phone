0x1002fe560: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x1730
0x1002fe564: mov      x22, x0
0x1002fe568: mov      x0, x20
0x1002fe56c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x173c
0x1002fe570: stp      xzr, xzr, [sp, #0x50]
0x1002fe574: b        #0x1002fe384
0x1002fe578: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe57c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fe580: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fe584: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fe588: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fe58c: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fe590: add      x5, x5, #0x388  ; cf@"Failed to store activation identity."
0x1002fe594: mov      w1, #0x106c
0x1002fe598: mov      x3, #-1
0x1002fe59c: mov      x4, x21
0x1002fe5a0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x1770
0x1002fe5a4: mov      x29, x29
0x1002fe5a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x1778
0x1002fe5ac: mov      x22, x0
0x1002fe5b0: mov      x0, x21
0x1002fe5b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x1784
0x1002fe5b8: stp      xzr, xzr, [sp, #0x50]
0x1002fe5bc: mov      x23, #0
0x1002fe5c0: b        #0x1002fe618
0x1002fe5c4: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _handle_activate+0x1794
0x1002fe5c8: cbz      w0, #0x1002fe5d4
0x1002fe5cc: bl       #0x100323940  ; _is_virtual_machine+0x0  ; _handle_activate+0x179c
0x1002fe5d0: tbnz     w0, #0, #0x1002fde00
0x1002fe5d4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe5d8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fe5dc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fe5e0: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fe5e4: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fe5e8: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fe5ec: add      x5, x5, #0x3a8  ; cf@"Activation record does not contain a UCRT."
0x1002fe5f0: mov      w1, #0x1077
0x1002fe5f4: mov      x3, #-1
0x1002fe5f8: mov      x4, #0
0x1002fe5fc: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x17cc
0x1002fe600: mov      x29, x29
0x1002fe604: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x17d4
0x1002fe608: mov      x22, x0
0x1002fe60c: mov      x0, x21
0x1002fe610: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x17e0
0x1002fe614: stp      xzr, xzr, [sp, #0x50]
0x1002fe618: mov      x20, #0
0x1002fe61c: mov      x24, #0
0x1002fe620: stp      xzr, xzr, [sp, #0x80]
0x1002fe624: str      xzr, [sp, #0x90]
0x1002fe628: mov      x21, #0
0x1002fe62c: ldr      x26, [sp, #0x18]
0x1002fe630: b        #0x1002fd7b4
0x1002fe634: str      xzr, [sp, #0x38]
0x1002fe638: stp      xzr, xzr, [sp, #0x80]
0x1002fe63c: str      xzr, [sp, #0x90]
0x1002fe640: str      xzr, [sp, #0x28]
0x1002fe644: str      x21, [sp, #0xd8]
0x1002fe648: add      x1, sp, #0xd8
0x1002fe64c: mov      x0, x24
0x1002fe650: bl       #0x1002fec44  ; _store_activation_record+0x0  ; _handle_activate+0x1820
0x1002fe654: mov      x22, x0
0x1002fe658: ldr      x0, [sp, #0xd8]
0x1002fe65c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x182c
0x1002fe660: mov      x24, x0
0x1002fe664: mov      x0, x21
0x1002fe668: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x1838
0x1002fe66c: tbz      w22, #0, #0x1002fe738
0x1002fe670: str      x24, [sp, #0xd0]
0x1002fe674: add      x1, sp, #0xd0
0x1002fe678: ldr      x0, [sp, #0xb8]
0x1002fe67c: bl       #0x100338ad4  ; _set_eligibility_input+0x0  ; _handle_activate+0x184c
0x1002fe680: mov      x22, x0
0x1002fe684: ldr      x0, [sp, #0xd0]
0x1002fe688: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x1858
0x1002fe68c: mov      x21, x0
0x1002fe690: mov      x0, x24
0x1002fe694: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x1864
0x1002fe698: tbz      w22, #0, #0x1002fe7b8
0x1002fe69c: str      x21, [sp, #0xc8]
0x1002fe6a0: add      x1, sp, #0xc8
0x1002fe6a4: ldr      x0, [sp, #0xb8]
0x1002fe6a8: bl       #0x100338724  ; _store_device_region_info+0x0  ; _handle_activate+0x1878
0x1002fe6ac: mov      x24, x0
0x1002fe6b0: ldr      x0, [sp, #0xc8]
0x1002fe6b4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x1884
0x1002fe6b8: mov      x22, x0
0x1002fe6bc: mov      x0, x21
0x1002fe6c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x1890
0x1002fe6c4: tbz      w24, #0, #0x1002fe940
0x1002fe6c8: ldr      x19, [sp, #0x60]
0x1002fe6cc: ldr      x24, [sp, #0xb8]
0x1002fe6d0: ldr      x26, [sp, #0x18]
0x1002fe6d4: b        #0x1002fe0bc
0x1002fe6d8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe6dc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fe6e0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fe6e4: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fe6e8: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fe6ec: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002fe6f0: add      x5, x5, #0xae8  ; cf@"Failed to query certificate(s) from pem data."
0x1002fe6f4: mov      w1, #0x107e
0x1002fe6f8: mov      x3, #-1
0x1002fe6fc: mov      x4, x23