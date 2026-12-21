0x1003115d0: pacibsp  
0x1003115d4: sub      sp, sp, #0x70
0x1003115d8: stp      x28, x27, [sp, #0x10]
0x1003115dc: stp      x26, x25, [sp, #0x20]
0x1003115e0: stp      x24, x23, [sp, #0x30]
0x1003115e4: stp      x22, x21, [sp, #0x40]
0x1003115e8: stp      x20, x19, [sp, #0x50]
0x1003115ec: stp      x29, x30, [sp, #0x60]
0x1003115f0: add      x29, sp, #0x60
0x1003115f4: str      x1, [sp, #8]
0x1003115f8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _copyRootCertificateAndTypeWithSubjectDN+0x28
0x1003115fc: mov      x20, x0
0x100311600: mov      x26, #0
0x100311604: mov      w27, #9
0x100311608: adrp     x19, #0x1003d0000  ; page 0x1003d0000
0x10031160c: add      x19, x19, #0xdf8  ; _KNOWN_CA_CERTIFICATES+0x0
0x100311610: add      x8, x26, x26, lsl #1
0x100311614: add      x28, x19, x8, lsl #3
0x100311618: ldp      x21, x8, [x28, #8]
0x10031161c: ldr      w22, [x8]
0x100311620: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100311624: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x100311628: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _copyRootCertificateAndTypeWithSubjectDN+0x58
0x10031162c: mov      x2, x21
0x100311630: mov      x3, x22
0x100311634: mov      w4, #0
0x100311638: bl       #0x100350ae0  ; objc_msgSend$initWithBytesNoCopy:length:freeWhenDone:  ; _copyRootCertificateAndTypeWithSubjectDN+0x68
0x10031163c: mov      x22, x0
0x100311640: mov      x0, x20
0x100311644: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _copyRootCertificateAndTypeWithSubjectDN+0x74
0x100311648: mov      x21, x0
0x10031164c: mov      x0, x22
0x100311650: mov      x1, #0
0x100311654: bl       #0x1002eb318  ; _lockcrypto_cert_from_pem_data+0x0  ; _copyRootCertificateAndTypeWithSubjectDN+0x84
0x100311658: cbz      x0, #0x1003116a0
0x10031165c: mov      x23, x0
0x100311660: bl       #0x10034e4ac  ; __merge_dict_cb.cold.1+0x2ec  ; _copyRootCertificateAndTypeWithSubjectDN+0x90
0x100311664: cbz      x0, #0x100311698
0x100311668: mov      x24, x0
0x10031166c: mov      x2, x21
0x100311670: bl       #0x100350e60  ; objc_msgSend$isEqualToData:  ; _copyRootCertificateAndTypeWithSubjectDN+0xa0
0x100311674: mov      x25, x0
0x100311678: mov      x0, x23
0x10031167c: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _copyRootCertificateAndTypeWithSubjectDN+0xac
0x100311680: mov      x0, x24
0x100311684: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyRootCertificateAndTypeWithSubjectDN+0xb4
0x100311688: mov      x0, x21
0x10031168c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyRootCertificateAndTypeWithSubjectDN+0xbc
0x100311690: cbnz     w25, #0x1003116c4
0x100311694: b        #0x1003116a8
0x100311698: mov      x0, x23
0x10031169c: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _copyRootCertificateAndTypeWithSubjectDN+0xcc
0x1003116a0: mov      x0, x21
0x1003116a4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyRootCertificateAndTypeWithSubjectDN+0xd4
0x1003116a8: mov      x0, x22
0x1003116ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyRootCertificateAndTypeWithSubjectDN+0xdc
0x1003116b0: add      x26, x26, #1  ; 0x1
0x1003116b4: subs     x27, x27, #1
0x1003116b8: b.ne     #0x100311610
0x1003116bc: mov      w20, #0
0x1003116c0: b        #0x1003116e4
0x1003116c4: ldr      w20, [x28]
0x1003116c8: ldr      x19, [sp, #8]
0x1003116cc: cbz      x19, #0x1003116dc
0x1003116d0: mov      x0, x22
0x1003116d4: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _copyRootCertificateAndTypeWithSubjectDN+0x104
0x1003116d8: str      x22, [x19]
0x1003116dc: mov      x0, x22
0x1003116e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyRootCertificateAndTypeWithSubjectDN+0x110
0x1003116e4: mov      x0, x21
0x1003116e8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyRootCertificateAndTypeWithSubjectDN+0x118
0x1003116ec: mov      x0, x20
0x1003116f0: ldp      x29, x30, [sp, #0x60]
0x1003116f4: ldp      x20, x19, [sp, #0x50]
0x1003116f8: ldp      x22, x21, [sp, #0x40]
0x1003116fc: ldp      x24, x23, [sp, #0x30]
0x100311700: ldp      x26, x25, [sp, #0x20]
0x100311704: ldp      x28, x27, [sp, #0x10]
0x100311708: add      sp, sp, #0x70
0x10031170c: retab    
0x100311710: adrp     x8, #0x100400000  ; page 0x100400000
0x100311714: ldr      x8, [x8, #0xc80]  ; -> __mh_execute_header+0x0
0x100311718: cmn      x8, #1
0x10031171c: b.ne     #0x100311738
0x100311720: adrp     x8, #0x100400000  ; page 0x100400000
0x100311724: ldr      x0, [x8, #0xc78]  ; -> __mh_execute_header+0x0
0x100311728: eor      x16, x30, x30, lsl #1
0x10031172c: tbz      x16, #0x3e, #0x100311734
0x100311730: brk      #0xc471
0x100311734: b        #0x10034f03c
0x100311738: pacibsp  
0x10031173c: stp      x29, x30, [sp, #-0x10]!
0x100311740: mov      x29, sp
0x100311744: bl       #0x10034b844  ; _copy_system_container_path.cold.1+0x0  ; _copy_system_container_path+0x34
0x100311748: ldp      x29, x30, [sp], #0x10
0x10031174c: autibsp  
0x100311750: b        #0x100311720
0x100311754: pacibsp  
0x100311758: sub      sp, sp, #0x30
0x10031175c: stp      x20, x19, [sp, #0x10]
0x100311760: stp      x29, x30, [sp, #0x20]
0x100311764: add      x29, sp, #0x20
0x100311768: mov      w8, #1
0x10031176c: str      x8, [sp, #8]
0x100311770: add      x1, sp, #8
0x100311774: mov      x0, #0
0x100311778: bl       #0x10034ec3c  ; __merge_dict_cb.cold.1+0xa7c  ; ___copy_system_container_path_block_invoke+0x24
0x10031177c: cbz      x0, #0x1003117b8
0x100311780: mov      x19, x0
0x100311784: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100311788: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x10031178c: mov      x2, x19
0x100311790: bl       #0x100352460  ; objc_msgSend$stringWithUTF8String:  ; ___copy_system_container_path_block_invoke+0x3c
0x100311794: mov      x29, x29
0x100311798: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_system_container_path_block_invoke+0x44
0x10031179c: adrp     x9, #0x100400000  ; page 0x100400000
0x1003117a0: ldr      x8, [x9, #0xc78]  ; -> __mh_execute_header+0x0
0x1003117a4: str      x0, [x9, #0xc78]
0x1003117a8: mov      x0, x8
0x1003117ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___copy_system_container_path_block_invoke+0x58
0x1003117b0: mov      x0, x19
0x1003117b4: bl       #0x10034edac  ; __merge_dict_cb.cold.1+0xbec  ; ___copy_system_container_path_block_invoke+0x60
0x1003117b8: ldp      x29, x30, [sp, #0x20]
0x1003117bc: ldp      x20, x19, [sp, #0x10]
0x1003117c0: add      sp, sp, #0x30
0x1003117c4: retab    
0x1003117c8: pacibsp  
0x1003117cc: sub      sp, sp, #0x30
0x1003117d0: stp      x20, x19, [sp, #0x10]
0x1003117d4: stp      x29, x30, [sp, #0x20]
0x1003117d8: add      x29, sp, #0x20
0x1003117dc: mov      w8, #1
0x1003117e0: str      x8, [sp, #8]
0x1003117e4: cbz      x0, #0x100311828
0x1003117e8: mov      x1, x0
0x1003117ec: add      x2, sp, #8
0x1003117f0: mov      x0, #0
0x1003117f4: bl       #0x10034ec2c  ; __merge_dict_cb.cold.1+0xa6c  ; _copy_group_container_path+0x2c
0x1003117f8: cbz      x0, #0x100311828
0x1003117fc: mov      x19, x0
0x100311800: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100311804: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x100311808: mov      x2, x19
0x10031180c: bl       #0x100352460  ; objc_msgSend$stringWithUTF8String:  ; _copy_group_container_path+0x44
0x100311810: mov      x29, x29
0x100311814: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_group_container_path+0x4c
0x100311818: mov      x20, x0
0x10031181c: mov      x0, x19
0x100311820: bl       #0x10034edac  ; __merge_dict_cb.cold.1+0xbec  ; _copy_group_container_path+0x58
0x100311824: b        #0x10031182c
0x100311828: mov      x20, #0
0x10031182c: mov      x0, x20
0x100311830: ldp      x29, x30, [sp, #0x20]
0x100311834: ldp      x20, x19, [sp, #0x10]
0x100311838: add      sp, sp, #0x30
0x10031183c: autibsp  
0x100311840: eor      x16, x30, x30, lsl #1
0x100311844: tbz      x16, #0x3e, #0x10031184c
0x100311848: brk      #0xc471
0x10031184c: b        #0x10034ef5c
0x100311850: adrp     x8, #0x100400000  ; page 0x100400000
0x100311854: ldr      x8, [x8, #0xc90]  ; -> __mh_execute_header+0x0
0x100311858: cmn      x8, #1
0x10031185c: b.ne     #0x100311878
0x100311860: adrp     x8, #0x100400000  ; page 0x100400000
0x100311864: ldr      x0, [x8, #0xc88]  ; -> __mh_execute_header+0x0
0x100311868: eor      x16, x30, x30, lsl #1
0x10031186c: tbz      x16, #0x3e, #0x100311874
0x100311870: brk      #0xc471
0x100311874: b        #0x10034f03c
0x100311878: pacibsp  
0x10031187c: stp      x29, x30, [sp, #-0x10]!
0x100311880: mov      x29, sp
0x100311884: bl       #0x10034b858  ; _copy_regulatory_images_directory_path.cold.1+0x0  ; _copy_regulatory_images_directory_path+0x34
0x100311888: ldp      x29, x30, [sp], #0x10
0x10031188c: autibsp  
0x100311890: b        #0x100311860
0x100311894: pacibsp  
0x100311898: stp      x20, x19, [sp, #-0x20]!
0x10031189c: stp      x29, x30, [sp, #0x10]
0x1003118a0: add      x29, sp, #0x10
0x1003118a4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003118a8: add      x8, x8, #0xcc0  ; _kMARegulatoryImagesContainerID+0x0
0x1003118ac: ldr      x0, [x8]  ; -> cf@"systemgroup.com.apple.regulatory_images"
0x1003118b0: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___copy_regulatory_images_directory_path_block_invoke+0x1c
0x1003118b4: bl       #0x1003117c8  ; _copy_group_container_path+0x0  ; ___copy_regulatory_images_directory_path_block_invoke+0x20
0x1003118b8: mov      x29, x29
0x1003118bc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_regulatory_images_directory_path_block_invoke+0x28
0x1003118c0: mov      x19, x0
0x1003118c4: cbz      x0, #0x1003118f4
0x1003118c8: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x1003118cc: add      x2, x2, #0x788  ; cf@"Library/RegulatoryImages"
0x1003118d0: mov      x0, x19
0x1003118d4: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; ___copy_regulatory_images_directory_path_block_invoke+0x40
0x1003118d8: mov      x29, x29
0x1003118dc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_regulatory_images_directory_path_block_invoke+0x48
0x1003118e0: adrp     x9, #0x100400000  ; page 0x100400000
0x1003118e4: ldr      x8, [x9, #0xc88]  ; -> __mh_execute_header+0x0
0x1003118e8: str      x0, [x9, #0xc88]
0x1003118ec: mov      x0, x8
0x1003118f0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___copy_regulatory_images_directory_path_block_invoke+0x5c
0x1003118f4: mov      x0, x19
0x1003118f8: ldp      x29, x30, [sp, #0x10]
0x1003118fc: ldp      x20, x19, [sp], #0x20
0x100311900: autibsp  
0x100311904: eor      x16, x30, x30, lsl #1
0x100311908: tbz      x16, #0x3e, #0x100311910
0x10031190c: brk      #0xc471
0x100311910: b        #0x10034f00c
0x100311914: pacibsp  
0x100311918: stp      x20, x19, [sp, #-0x20]!
0x10031191c: stp      x29, x30, [sp, #0x10]
0x100311920: add      x29, sp, #0x10
0x100311924: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100311928: add      x8, x8, #0xcd0  ; c@"(]?"
0x10031192c: ldr      x0, [x8]  ; -> cf@"systemgroup.com.apple.pisco.suinfo"
0x100311930: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___copy_suinfo_directory_path_block_invoke+0x1c
0x100311934: bl       #0x1003117c8  ; _copy_group_container_path+0x0  ; ___copy_suinfo_directory_path_block_invoke+0x20
0x100311938: mov      x29, x29
0x10031193c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_suinfo_directory_path_block_invoke+0x28
0x100311940: mov      x19, x0
0x100311944: cbz      x0, #0x100311974
0x100311948: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x10031194c: add      x2, x2, #0x7a8  ; cf@"Library/ProvenanceV2"
0x100311950: mov      x0, x19
0x100311954: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; ___copy_suinfo_directory_path_block_invoke+0x40
0x100311958: mov      x29, x29
0x10031195c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_suinfo_directory_path_block_invoke+0x48
0x100311960: adrp     x9, #0x100400000  ; page 0x100400000
0x100311964: ldr      x8, [x9, #0xc98]  ; -> __mh_execute_header+0x0
0x100311968: str      x0, [x9, #0xc98]
0x10031196c: mov      x0, x8
0x100311970: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___copy_suinfo_directory_path_block_invoke+0x5c
0x100311974: mov      x0, x19
0x100311978: ldp      x29, x30, [sp, #0x10]
0x10031197c: ldp      x20, x19, [sp], #0x20
0x100311980: autibsp  
0x100311984: eor      x16, x30, x30, lsl #1
0x100311988: tbz      x16, #0x3e, #0x100311990
0x10031198c: brk      #0xc471
0x100311990: b        #0x10034f00c
0x100311994: adrp     x8, #0x100400000  ; page 0x100400000
0x100311998: ldr      x8, [x8, #0xcb0]  ; -> __mh_execute_header+0x0
0x10031199c: cmn      x8, #1
0x1003119a0: b.ne     #0x1003119bc
0x1003119a4: adrp     x8, #0x100400000  ; page 0x100400000
0x1003119a8: ldr      x0, [x8, #0xca8]  ; -> __mh_execute_header+0x0
0x1003119ac: eor      x16, x30, x30, lsl #1
0x1003119b0: tbz      x16, #0x3e, #0x1003119b8
0x1003119b4: brk      #0xc471
0x1003119b8: b        #0x10034f03c
0x1003119bc: pacibsp  
0x1003119c0: stp      x29, x30, [sp, #-0x10]!
0x1003119c4: mov      x29, sp
0x1003119c8: bl       #0x10034b86c  ; _copy_software_update_log_directory_path.cold.1+0x0  ; _copy_software_update_log_directory_path+0x34
0x1003119cc: ldp      x29, x30, [sp], #0x10
0x1003119d0: autibsp  
0x1003119d4: b        #0x1003119a4
0x1003119d8: pacibsp  
0x1003119dc: stp      x29, x30, [sp, #-0x10]!
0x1003119e0: mov      x29, sp
0x1003119e4: adrp     x0, #0x1003f1000  ; page 0x1003f1000
0x1003119e8: add      x0, x0, #0x668  ; cf@"/private/var/hardware/MobileActivation"
0x1003119ec: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x1003119f0: add      x2, x2, #0x7c8  ; cf@"logs"
0x1003119f4: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; ___copy_software_update_log_directory_path_block_invoke+0x1c
0x1003119f8: mov      x29, x29
0x1003119fc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_software_update_log_directory_path_block_invoke+0x24
0x100311a00: adrp     x9, #0x100400000  ; page 0x100400000
0x100311a04: ldr      x8, [x9, #0xca8]  ; -> __mh_execute_header+0x0
0x100311a08: str      x0, [x9, #0xca8]
0x100311a0c: mov      x0, x8
0x100311a10: ldp      x29, x30, [sp], #0x10
0x100311a14: autibsp  
0x100311a18: eor      x16, x30, x30, lsl #1
0x100311a1c: tbz      x16, #0x3e, #0x100311a24
0x100311a20: brk      #0xc471
0x100311a24: b        #0x10034f00c
0x100311a28: adrp     x8, #0x100400000  ; page 0x100400000
0x100311a2c: ldr      x8, [x8, #0xcc0]  ; -> __mh_execute_header+0x0
0x100311a30: cmn      x8, #1
0x100311a34: b.ne     #0x100311a50
0x100311a38: adrp     x8, #0x100400000  ; page 0x100400000
0x100311a3c: ldr      x0, [x8, #0xcb8]  ; -> __mh_execute_header+0x0
0x100311a40: eor      x16, x30, x30, lsl #1
0x100311a44: tbz      x16, #0x3e, #0x100311a4c
0x100311a48: brk      #0xc471
0x100311a4c: b        #0x10034f03c
0x100311a50: pacibsp  
0x100311a54: stp      x29, x30, [sp, #-0x10]!
0x100311a58: mov      x29, sp
0x100311a5c: bl       #0x10034b880  ; _copy_software_update_splunk_directory_path.cold.1+0x0  ; _copy_software_update_splunk_directory_path+0x34
0x100311a60: ldp      x29, x30, [sp], #0x10
0x100311a64: autibsp  
0x100311a68: b        #0x100311a38
0x100311a6c: pacibsp  
0x100311a70: stp      x29, x30, [sp, #-0x10]!
0x100311a74: mov      x29, sp
0x100311a78: adrp     x0, #0x1003f1000  ; page 0x1003f1000
0x100311a7c: add      x0, x0, #0x668  ; cf@"/private/var/hardware/MobileActivation"
0x100311a80: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x100311a84: add      x2, x2, #0x7e8  ; cf@"splunk"
0x100311a88: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; ___copy_software_update_splunk_directory_path_block_invoke+0x1c
0x100311a8c: mov      x29, x29
0x100311a90: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_software_update_splunk_directory_path_block_invoke+0x24
0x100311a94: adrp     x9, #0x100400000  ; page 0x100400000
0x100311a98: ldr      x8, [x9, #0xcb8]  ; -> __mh_execute_header+0x0
0x100311a9c: str      x0, [x9, #0xcb8]
0x100311aa0: mov      x0, x8
0x100311aa4: ldp      x29, x30, [sp], #0x10
0x100311aa8: autibsp  
0x100311aac: eor      x16, x30, x30, lsl #1
0x100311ab0: tbz      x16, #0x3e, #0x100311ab8
0x100311ab4: brk      #0xc471
0x100311ab8: b        #0x10034f00c
0x100311abc: adrp     x8, #0x100400000  ; page 0x100400000
0x100311ac0: ldr      x8, [x8, #0xcd0]  ; -> __mh_execute_header+0x0
0x100311ac4: cmn      x8, #1
0x100311ac8: b.ne     #0x100311ae4
0x100311acc: adrp     x8, #0x100400000  ; page 0x100400000
0x100311ad0: ldr      x0, [x8, #0xcc8]  ; -> __mh_execute_header+0x0
0x100311ad4: eor      x16, x30, x30, lsl #1
0x100311ad8: tbz      x16, #0x3e, #0x100311ae0
0x100311adc: brk      #0xc471
0x100311ae0: b        #0x10034f03c
0x100311ae4: pacibsp  
0x100311ae8: stp      x29, x30, [sp, #-0x10]!
0x100311aec: mov      x29, sp
0x100311af0: bl       #0x10034b894  ; _copy_uik_path.cold.1+0x0  ; _copy_uik_path+0x34
0x100311af4: ldp      x29, x30, [sp], #0x10
0x100311af8: autibsp  
0x100311afc: b        #0x100311acc
0x100311b00: pacibsp  
0x100311b04: stp      x20, x19, [sp, #-0x20]!
0x100311b08: stp      x29, x30, [sp, #0x10]
0x100311b0c: add      x29, sp, #0x10
0x100311b10: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100311b14: add      x8, x8, #0xcc8  ; _kMAMobileActivationGroupContainerID+0x0
0x100311b18: ldr      x0, [x8]  ; -> cf@"systemgroup.com.apple.mobileactivationd"
0x100311b1c: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___copy_uik_path_block_invoke+0x1c
0x100311b20: bl       #0x1003117c8  ; _copy_group_container_path+0x0  ; ___copy_uik_path_block_invoke+0x20
0x100311b24: mov      x29, x29
0x100311b28: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_uik_path_block_invoke+0x28
0x100311b2c: mov      x19, x0
0x100311b30: cbz      x0, #0x100311b60
0x100311b34: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x100311b38: add      x2, x2, #0x808  ; cf@"Library/uik"
0x100311b3c: mov      x0, x19
0x100311b40: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; ___copy_uik_path_block_invoke+0x40
0x100311b44: mov      x29, x29
0x100311b48: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_uik_path_block_invoke+0x48
0x100311b4c: adrp     x9, #0x100400000  ; page 0x100400000
0x100311b50: ldr      x8, [x9, #0xcc8]  ; -> __mh_execute_header+0x0
0x100311b54: str      x0, [x9, #0xcc8]
0x100311b58: mov      x0, x8
0x100311b5c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___copy_uik_path_block_invoke+0x5c
0x100311b60: mov      x0, x19
0x100311b64: ldp      x29, x30, [sp, #0x10]
0x100311b68: ldp      x20, x19, [sp], #0x20
0x100311b6c: autibsp  
0x100311b70: eor      x16, x30, x30, lsl #1
0x100311b74: tbz      x16, #0x3e, #0x100311b7c
0x100311b78: brk      #0xc471
0x100311b7c: b        #0x10034f00c
0x100311b80: adrp     x8, #0x100400000  ; page 0x100400000
0x100311b84: ldr      x8, [x8, #0xce0]  ; -> __mh_execute_header+0x0
0x100311b88: cmn      x8, #1
0x100311b8c: b.ne     #0x100311ba8
0x100311b90: adrp     x8, #0x100400000  ; page 0x100400000
0x100311b94: ldr      x0, [x8, #0xcd8]  ; -> __mh_execute_header+0x0
0x100311b98: eor      x16, x30, x30, lsl #1
0x100311b9c: tbz      x16, #0x3e, #0x100311ba4
0x100311ba0: brk      #0xc471
0x100311ba4: b        #0x10034f03c
0x100311ba8: pacibsp  
0x100311bac: stp      x29, x30, [sp, #-0x10]!
0x100311bb0: mov      x29, sp
0x100311bb4: bl       #0x10034b8a8  ; _copy_software_update_ucrt_directory_path.cold.1+0x0  ; _copy_software_update_ucrt_directory_path+0x34
0x100311bb8: ldp      x29, x30, [sp], #0x10
0x100311bbc: autibsp  
0x100311bc0: b        #0x100311b90
0x100311bc4: pacibsp  
0x100311bc8: stp      x20, x19, [sp, #-0x20]!
0x100311bcc: stp      x29, x30, [sp, #0x10]
0x100311bd0: add      x29, sp, #0x10
0x100311bd4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100311bd8: add      x8, x8, #0xcc8  ; _kMAMobileActivationGroupContainerID+0x0
0x100311bdc: ldr      x0, [x8]  ; -> cf@"systemgroup.com.apple.mobileactivationd"
0x100311be0: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___copy_software_update_ucrt_directory_path_block_invoke+0x1c
0x100311be4: bl       #0x1003117c8  ; _copy_group_container_path+0x0  ; ___copy_software_update_ucrt_directory_path_block_invoke+0x20
0x100311be8: mov      x29, x29
0x100311bec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_software_update_ucrt_directory_path_block_invoke+0x28
0x100311bf0: mov      x19, x0
0x100311bf4: cbz      x0, #0x100311c24
0x100311bf8: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x100311bfc: add      x2, x2, #0x828  ; cf@"Library/ucrt"