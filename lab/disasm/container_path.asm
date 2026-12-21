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