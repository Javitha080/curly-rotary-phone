0x1002f0400: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f0404: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f0408: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f040c: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002f0410: add      x0, x0, #0xbec  ; c@"store_software_update_configuration_flags"
0x1002f0414: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002f0418: add      x5, x5, #0x608  ; cf@"Invalid input."
0x1002f041c: mov      w1, #0x198
0x1002f0420: mov      x3, #-2
0x1002f0424: mov      x4, #0
0x1002f0428: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _store_software_update_configuration_flags+0x164
0x1002f042c: mov      x29, x29
0x1002f0430: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_software_update_configuration_flags+0x16c
0x1002f0434: mov      x20, #0
0x1002f0438: cbz      x21, #0x1002f04b8
0x1002f043c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _store_software_update_configuration_flags+0x178
0x1002f0440: mov      w22, #0
0x1002f0444: str      x0, [x21]
0x1002f0448: b        #0x1002f04bc
0x1002f044c: mov      x0, #0
0x1002f0450: mov      x20, #0
0x1002f0454: mov      w22, #1
0x1002f0458: b        #0x1002f04bc
0x1002f045c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f0460: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f0464: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f0468: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002f046c: add      x0, x0, #0xbec  ; c@"store_software_update_configuration_flags"
0x1002f0470: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f0474: add      x5, x5, #0x448  ; cf@"Invalid software update record."
0x1002f0478: mov      w1, #0x19f
0x1002f047c: b        #0x1002f04a0
0x1002f0480: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f0484: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f0488: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f048c: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002f0490: add      x0, x0, #0xbec  ; c@"store_software_update_configuration_flags"
0x1002f0494: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f0498: add      x5, x5, #0x468  ; cf@"Failed to allocate SUManager."
0x1002f049c: mov      w1, #0x1a5
0x1002f04a0: mov      x3, #-1
0x1002f04a4: mov      x4, #0
0x1002f04a8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _store_software_update_configuration_flags+0x1e4
0x1002f04ac: mov      x29, x29
0x1002f04b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_software_update_configuration_flags+0x1ec
0x1002f04b4: cbnz     x21, #0x1002f043c
0x1002f04b8: mov      w22, #0
0x1002f04bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_software_update_configuration_flags+0x1f8
0x1002f04c0: mov      x0, x20
0x1002f04c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_software_update_configuration_flags+0x200
0x1002f04c8: mov      x0, x19
0x1002f04cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_software_update_configuration_flags+0x208
0x1002f04d0: mov      x0, x22
0x1002f04d4: ldp      x29, x30, [sp, #0x70]
0x1002f04d8: ldp      x20, x19, [sp, #0x60]
0x1002f04dc: ldp      x22, x21, [sp, #0x50]
0x1002f04e0: add      sp, sp, #0x80
0x1002f04e4: retab    
0x1002f04e8: mov      x19, x0
0x1002f04ec: add      x0, sp, #0x30
0x1002f04f0: mov      w1, #8
0x1002f04f4: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _store_software_update_configuration_flags+0x230
0x1002f04f8: mov      x0, x19
0x1002f04fc: bl       #0x10034e7cc  ; __merge_dict_cb.cold.1+0x60c  ; _store_software_update_configuration_flags+0x238
0x1002f0500: pacibsp  
0x1002f0504: sub      sp, sp, #0x70
0x1002f0508: stp      x20, x19, [sp, #0x50]
0x1002f050c: stp      x29, x30, [sp, #0x60]
0x1002f0510: add      x29, sp, #0x60
0x1002f0514: mov      x19, x0
0x1002f0518: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f051c: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002f0520: ldr      x8, [x8]
0x1002f0524: stur     x8, [x29, #-0x18]
0x1002f0528: str      xzr, [sp]
0x1002f052c: adrp     x20, #0x100400000  ; page 0x100400000
0x1002f0530: ldr      x8, [x20, #0xc20]  ; -> __mh_execute_header+0x0
0x1002f0534: cbnz     x8, #0x1002f05ac
0x1002f0538: add      x8, sp, #8
0x1002f053c: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f0540: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f0544: mov      x17, x8
0x1002f0548: movk     x17, #0x6ae1, lsl #48
0x1002f054c: pacda    x16, x17
0x1002f0550: str      x16, [sp, #8]
0x1002f0554: adrp     x9, #0x100355000  ; page 0x100355000
0x1002f0558: ldr      d0, [x9, #0xe50]
0x1002f055c: str      d0, [sp, #0x10]
0x1002f0560: add      x8, x8, #0x10
0x1002f0564: adrp     x9, #0x1003d0000  ; page 0x1003d0000
0x1002f0568: add      x9, x9, #0x4a0  ; ___block_descriptor_40_e5_v8?0l+0x0
0x1002f056c: adrp     x16, #0x1002f0000  ; page 0x1002f0000
0x1002f0570: add      x16, x16, #0x62c  ; ___SoftwareUpdateServicesLibraryCore_block_invoke+0x0
0x1002f0574: pacia    x16, x8
0x1002f0578: stp      x16, x9, [sp, #0x18]
0x1002f057c: mov      x8, sp
0x1002f0580: str      x8, [sp, #0x28]
0x1002f0584: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002f0588: add      x8, x8, #0x488  ; ___block_descriptor_56_e8_32s40r48r_e20_v20?0B8"NSError"12l+0x30
0x1002f058c: ldr      q0, [x8]  ; -> c@"/System/Library/PrivateFrameworks/SoftwareUpdateServices.fra"
0x1002f0590: str      q0, [sp, #0x30]
0x1002f0594: ldr      x8, [x8, #0x10]  ; -> __mh_execute_header+0x0
0x1002f0598: str      x8, [sp, #0x40]
0x1002f059c: add      x0, sp, #0x30
0x1002f05a0: mov      x1, sp
0x1002f05a4: bl       #0x10034e89c  ; __merge_dict_cb.cold.1+0x6dc  ; ___getSUManagerClientClass_block_invoke+0xa4
0x1002f05a8: str      x0, [x20, #0xc20]
0x1002f05ac: ldr      x8, [x20, #0xc20]  ; -> __mh_execute_header+0x0
0x1002f05b0: cbz      x8, #0x1002f0614
0x1002f05b4: ldr      x0, [sp]
0x1002f05b8: cbnz     x0, #0x1002f061c
0x1002f05bc: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002f05c0: add      x0, x0, #0xced  ; c@"SUManagerClient"
0x1002f05c4: bl       #0x10034ef9c  ; __merge_dict_cb.cold.1+0xddc  ; ___getSUManagerClientClass_block_invoke+0xc4
0x1002f05c8: ldr      x8, [x19, #0x20]
0x1002f05cc: ldr      x8, [x8, #8]
0x1002f05d0: str      x0, [x8, #0x18]
0x1002f05d4: ldr      x8, [x19, #0x20]
0x1002f05d8: ldr      x8, [x8, #8]
0x1002f05dc: ldr      x8, [x8, #0x18]  ; -> 0x100200085
0x1002f05e0: cbz      x8, #0x1002f0624
0x1002f05e4: adrp     x9, #0x100400000  ; page 0x100400000
0x1002f05e8: str      x8, [x9, #0xc18]
0x1002f05ec: ldur     x8, [x29, #-0x18]
0x1002f05f0: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002f05f4: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002f05f8: ldr      x9, [x9]
0x1002f05fc: cmp      x9, x8
0x1002f0600: b.ne     #0x1002f0628
0x1002f0604: ldp      x29, x30, [sp, #0x60]
0x1002f0608: ldp      x20, x19, [sp, #0x50]
0x1002f060c: add      sp, sp, #0x70
0x1002f0610: retab    
0x1002f0614: mov      x0, sp
0x1002f0618: bl       #0x10034ac08  ; ___getSUManagerClientClass_block_invoke.cold.2+0x0  ; ___getSUManagerClientClass_block_invoke+0x118
0x1002f061c: bl       #0x10034edac  ; __merge_dict_cb.cold.1+0xbec  ; ___getSUManagerClientClass_block_invoke+0x11c
0x1002f0620: b        #0x1002f05bc
0x1002f0624: bl       #0x10034ab7c  ; ___getSUManagerClientClass_block_invoke.cold.1+0x0  ; ___getSUManagerClientClass_block_invoke+0x124
0x1002f0628: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; ___getSUManagerClientClass_block_invoke+0x128
0x1002f062c: pacibsp  
0x1002f0630: sub      sp, sp, #0x30
0x1002f0634: stp      x29, x30, [sp, #0x20]
0x1002f0638: add      x29, sp, #0x20
0x1002f063c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f0640: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002f0644: ldr      x8, [x8]
0x1002f0648: adrp     x9, #0x1003d0000  ; page 0x1003d0000
0x1002f064c: add      x9, x9, #0x488  ; ___block_descriptor_56_e8_32s40r48r_e20_v20?0B8"NSError"12l+0x30
0x1002f0650: stur     x8, [x29, #-8]
0x1002f0654: ldr      q0, [x9]  ; -> c@"/System/Library/PrivateFrameworks/SoftwareUpdateServices.fra"
0x1002f0658: str      q0, [sp]
0x1002f065c: ldr      x8, [x9, #0x10]  ; -> __mh_execute_header+0x0
0x1002f0660: str      x8, [sp, #0x10]
0x1002f0664: ldr      x1, [x0, #0x20]
0x1002f0668: mov      x0, sp
0x1002f066c: bl       #0x10034e89c  ; __merge_dict_cb.cold.1+0x6dc  ; ___SoftwareUpdateServicesLibraryCore_block_invoke+0x40
0x1002f0670: adrp     x8, #0x100400000  ; page 0x100400000
0x1002f0674: str      x0, [x8, #0xc20]
0x1002f0678: ldur     x8, [x29, #-8]
0x1002f067c: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002f0680: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002f0684: ldr      x9, [x9]
0x1002f0688: cmp      x9, x8
0x1002f068c: b.ne     #0x1002f069c
0x1002f0690: ldp      x29, x30, [sp, #0x20]
0x1002f0694: add      sp, sp, #0x30
0x1002f0698: retab    
0x1002f069c: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; ___SoftwareUpdateServicesLibraryCore_block_invoke+0x70
0x1002f06a0: pacibsp  
0x1002f06a4: sub      sp, sp, #0x70
0x1002f06a8: stp      x26, x25, [sp, #0x20]
0x1002f06ac: stp      x24, x23, [sp, #0x30]
0x1002f06b0: stp      x22, x21, [sp, #0x40]
0x1002f06b4: stp      x20, x19, [sp, #0x50]
0x1002f06b8: stp      x29, x30, [sp, #0x60]
0x1002f06bc: add      x29, sp, #0x60
0x1002f06c0: mov      x20, x4
0x1002f06c4: mov      x21, x0
0x1002f06c8: mov      x0, x3
0x1002f06cc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x2c
0x1002f06d0: mov      x19, x0
0x1002f06d4: mov      x0, x20
0x1002f06d8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x38
0x1002f06dc: mov      x20, x0
0x1002f06e0: mov      x0, x19
0x1002f06e4: bl       #0x1003516a0  ; objc_msgSend$previousFailureCount  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x44
0x1002f06e8: cmp      x0, #1
0x1002f06ec: b.lt     #0x1002f0780
0x1002f06f0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f06f4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f06f8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f06fc: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002f0700: add      x0, x0, #0xde9  ; c@"-[MANetworkServiceClientVersion URLSession:didReceiveChallen"
0x1002f0704: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f0708: add      x5, x5, #0x5c8  ; cf@"Previous challenge failures."
0x1002f070c: mov      w1, #0x3c
0x1002f0710: mov      x3, #-1
0x1002f0714: mov      x4, #0
0x1002f0718: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x78
0x1002f071c: mov      x29, x29
0x1002f0720: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x80
0x1002f0724: mov      x22, x0
0x1002f0728: mov      x0, x21
0x1002f072c: mov      x2, x22
0x1002f0730: bl       #0x100351d40  ; objc_msgSend$setLastNetworkError:  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x90
0x1002f0734: mov      x8, x20
0x1002f0738: ldr      x9, [x8, #0x10]!
0x1002f073c: mov      x0, x20
0x1002f0740: mov      w1, #2
0x1002f0744: mov      x2, #0
0x1002f0748: blraa    x9, x8
0x1002f074c: mov      x0, x22
0x1002f0750: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0xb0
0x1002f0754: mov      x0, x20
0x1002f0758: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0xb8
0x1002f075c: mov      x0, x19
0x1002f0760: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0xc0
0x1002f0764: ldp      x29, x30, [sp, #0x60]
0x1002f0768: ldp      x20, x19, [sp, #0x50]
0x1002f076c: ldp      x22, x21, [sp, #0x40]
0x1002f0770: ldp      x24, x23, [sp, #0x30]
0x1002f0774: ldp      x26, x25, [sp, #0x20]
0x1002f0778: add      sp, sp, #0x70
0x1002f077c: retab    
0x1002f0780: mov      x0, x19
0x1002f0784: bl       #0x100351760  ; objc_msgSend$protectionSpace  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0xe4
0x1002f0788: mov      x29, x29
0x1002f078c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0xec
0x1002f0790: mov      x22, x0
0x1002f0794: bl       #0x10034fa40  ; objc_msgSend$authenticationMethod  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0xf4
0x1002f0798: mov      x29, x29
0x1002f079c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0xfc
0x1002f07a0: mov      x23, x0
0x1002f07a4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f07a8: ldr      x8, [x8, #0x50]  ; -> __mh_execute_header+0x171
0x1002f07ac: ldr      x2, [x8]
0x1002f07b0: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x110
0x1002f07b4: mov      x24, x0
0x1002f07b8: mov      x0, x23
0x1002f07bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x11c
0x1002f07c0: mov      x0, x22
0x1002f07c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x124
0x1002f07c8: tbz      w24, #0, #0x1002f0878
0x1002f07cc: str      wzr, [sp, #0x1c]
0x1002f07d0: mov      x0, x19
0x1002f07d4: bl       #0x100351760  ; objc_msgSend$protectionSpace  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x134
0x1002f07d8: mov      x29, x29
0x1002f07dc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x13c
0x1002f07e0: mov      x22, x0
0x1002f07e4: bl       #0x100351a00  ; objc_msgSend$serverTrust  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x144
0x1002f07e8: add      x1, sp, #0x1c
0x1002f07ec: bl       #0x10034e6fc  ; __merge_dict_cb.cold.1+0x53c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x14c
0x1002f07f0: mov      x0, x22
0x1002f07f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x154
0x1002f07f8: mov      x0, x21
0x1002f07fc: bl       #0x10034f8a0  ; objc_msgSend$allowInvalidCert  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x15c
0x1002f0800: tbnz     w0, #0, #0x1002f0818
0x1002f0804: ldr      w25, [sp, #0x1c]
0x1002f0808: cmp      w25, #1
0x1002f080c: b.eq     #0x1002f0818
0x1002f0810: cmp      w25, #4
0x1002f0814: b.ne     #0x1002f0894
0x1002f0818: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f081c: ldr      x21, [x8, #0x68]  ; -> __mh_execute_header+0x174
0x1002f0820: mov      x0, x19
0x1002f0824: bl       #0x100351760  ; objc_msgSend$protectionSpace  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x184
0x1002f0828: mov      x29, x29
0x1002f082c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x18c
0x1002f0830: mov      x22, x0
0x1002f0834: bl       #0x100351a00  ; objc_msgSend$serverTrust  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x194
0x1002f0838: mov      x2, x0
0x1002f083c: mov      x0, x21
0x1002f0840: bl       #0x100350120  ; objc_msgSend$credentialForTrust:  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x1a0
0x1002f0844: mov      x29, x29
0x1002f0848: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x1a8
0x1002f084c: mov      x21, x0
0x1002f0850: mov      x0, x22
0x1002f0854: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x1b4
0x1002f0858: mov      x8, x20
0x1002f085c: ldr      x9, [x8, #0x10]!
0x1002f0860: mov      x0, x20
0x1002f0864: mov      x1, #0
0x1002f0868: mov      x2, x21
0x1002f086c: blraa    x9, x8
0x1002f0870: mov      x0, x21
0x1002f0874: b        #0x1002f0750
0x1002f0878: mov      x8, x20
0x1002f087c: ldr      x9, [x8, #0x10]!
0x1002f0880: mov      x0, x20
0x1002f0884: mov      w1, #1
0x1002f0888: mov      x2, #0
0x1002f088c: blraa    x9, x8
0x1002f0890: b        #0x1002f0754
0x1002f0894: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f0898: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f089c: ldr      x22, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f08a0: mov      x0, x19
0x1002f08a4: bl       #0x100351760  ; objc_msgSend$protectionSpace  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x204
0x1002f08a8: mov      x29, x29
0x1002f08ac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x20c
0x1002f08b0: mov      x23, x0
0x1002f08b4: bl       #0x100351a00  ; objc_msgSend$serverTrust  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x214
0x1002f08b8: bl       #0x10034e6cc  ; __merge_dict_cb.cold.1+0x50c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x218
0x1002f08bc: mov      x24, x0
0x1002f08c0: stp      x25, x0, [sp]
0x1002f08c4: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002f08c8: add      x0, x0, #0xde9  ; c@"-[MANetworkServiceClientVersion URLSession:didReceiveChallen"
0x1002f08cc: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002f08d0: add      x5, x5, #0x648  ; cf@"Failed to evaluate trust: %d (%@)"
0x1002f08d4: mov      w1, #0x83
0x1002f08d8: mov      x2, x22
0x1002f08dc: mov      x3, #-1
0x1002f08e0: mov      x4, #0
0x1002f08e4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x244
0x1002f08e8: mov      x29, x29
0x1002f08ec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x24c
0x1002f08f0: mov      x22, x0
0x1002f08f4: mov      x0, x24
0x1002f08f8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x258
0x1002f08fc: mov      x0, x23
0x1002f0900: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MANetworkServiceClientVersion URLSession:didReceiveChallenge:completionHandler:]+0x260
0x1002f0904: b        #0x1002f0728
0x1002f0908: ldrb     w8, [x0, #8]
0x1002f090c: and      w0, w8, #1
0x1002f0910: ret      
0x1002f0914: strb     w2, [x0, #8]
0x1002f0918: ret      
0x1002f091c: mov      w2, #0x10
0x1002f0920: mov      w3, #1
0x1002f0924: b        #0x10034efac
0x1002f0928: mov      w3, #0x10
0x1002f092c: b        #0x10034f06c
0x1002f0930: add      x0, x0, #0x10
0x1002f0934: mov      x1, #0
0x1002f0938: b        #0x10034f07c
0x1002f093c: pacibsp  
0x1002f0940: stp      x28, x27, [sp, #-0x60]!
0x1002f0944: stp      x26, x25, [sp, #0x10]
0x1002f0948: stp      x24, x23, [sp, #0x20]
0x1002f094c: stp      x22, x21, [sp, #0x30]
0x1002f0950: stp      x20, x19, [sp, #0x40]
0x1002f0954: stp      x29, x30, [sp, #0x50]
0x1002f0958: add      x29, sp, #0x50
0x1002f095c: sub      sp, sp, #0x260
0x1002f0960: str      x6, [sp, #0x58]
0x1002f0964: str      x5, [sp, #0x40]
0x1002f0968: mov      x23, x4
0x1002f096c: mov      x21, x3
0x1002f0970: str      w2, [sp, #0x3c]
0x1002f0974: mov      x20, x1
0x1002f0978: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f097c: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002f0980: ldr      x8, [x8]
0x1002f0984: stur     x8, [x29, #-0x60]
0x1002f0988: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _talkToServerWithError+0x4c
0x1002f098c: mov      x19, x0
0x1002f0990: mov      x0, x21
0x1002f0994: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _talkToServerWithError+0x58
0x1002f0998: str      x0, [sp, #0x60]
0x1002f099c: sub      x8, x29, #0x100
0x1002f09a0: stp      xzr, x8, [x29, #-0x100]
0x1002f09a4: adrp     x9, #0x100353000  ; page 0x100353000
0x1002f09a8: ldr      d0, [x9, #0x8c8]
0x1002f09ac: stur     d0, [x29, #-0xf0]
0x1002f09b0: add      x9, x8, #0x18
0x1002f09b4: adrp     x16, #0x1002f1000  ; page 0x1002f1000
0x1002f09b8: add      x16, x16, #0x4d8  ; ___Block_byref_object_copy_+0x0
0x1002f09bc: pacia    x16, x9
0x1002f09c0: stur     x16, [x29, #-0xe8]
0x1002f09c4: add      x8, x8, #0x20
0x1002f09c8: adrp     x16, #0x100006000  ; page 0x100006000
0x1002f09cc: add      x16, x16, #0x548  ; ___Block_byref_object_dispose_+0x0
0x1002f09d0: pacia    x16, x8
0x1002f09d4: stp      x16, xzr, [x29, #-0xe0]
0x1002f09d8: add      x8, sp, #0x190
0x1002f09dc: stp      xzr, x8, [sp, #0x190]
0x1002f09e0: adrp     x8, #0x100353000  ; page 0x100353000
0x1002f09e4: ldr      d1, [x8, #0xf40]
0x1002f09e8: str      d1, [sp, #0x1a0]
0x1002f09ec: str      xzr, [sp, #0x1a8]
0x1002f09f0: add      x8, sp, #0x160
0x1002f09f4: stp      xzr, x8, [sp, #0x160]
0x1002f09f8: str      d0, [sp, #0x170]
0x1002f09fc: add      x9, x8, #0x18