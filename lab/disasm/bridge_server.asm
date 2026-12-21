# range_1002ecffc_1002ed3a0  0x1002ecffc..0x1002ed3a0  (0x3a4 bytes, 233 insns)
0x1002ecffc: pacibsp  
0x1002ed000: sub      sp, sp, #0x70
0x1002ed004: stp      x24, x23, [sp, #0x30]
0x1002ed008: stp      x22, x21, [sp, #0x40]
0x1002ed00c: stp      x20, x19, [sp, #0x50]
0x1002ed010: stp      x29, x30, [sp, #0x60]
0x1002ed014: add      x29, sp, #0x60
0x1002ed018: mov      x20, x1
0x1002ed01c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed020: mov      x19, x0
0x1002ed024: mov      x0, x20
0x1002ed028: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed02c: mov      x20, x0
0x1002ed030: adrp     x0, #0x1003b7000
0x1002ed034: add      x0, x0, #0x3bb
0x1002ed038: mov      x1, #0
0x1002ed03c: bl       #0x10034ecfc  ; -> IMPORT _dispatch_queue_create
0x1002ed040: mov      x21, x0
0x1002ed044: adrp     x8, #0x1003d1000
0x1002ed048: add      x8, x8, #0xcb0
0x1002ed04c: ldr      x0, [x8]
0x1002ed050: bl       #0x10034f5c0  ; -> _objc_msgSend$UTF8String
0x1002ed054: mov      x1, x21
0x1002ed058: mov      x2, #0
0x1002ed05c: bl       #0x10034f45c  ; -> IMPORT _xpc_remote_connection_create_remote_service_listener
0x1002ed060: mov      x22, x0
0x1002ed064: cbz      x0, #0x1002ed0ec
0x1002ed068: mov      x8, sp
0x1002ed06c: adrp     x16, #0x1003fb000
0x1002ed070: ldr      x16, [x16, #0x498]
0x1002ed074: mov      x17, x8
0x1002ed078: movk     x17, #0x6ae1, lsl #48
0x1002ed07c: pacda    x16, x17
0x1002ed080: str      x16, [sp]
0x1002ed084: adrp     x9, #0x100353000
0x1002ed088: ldr      d0, [x9, #0x8a0]
0x1002ed08c: str      d0, [sp, #8]
0x1002ed090: add      x8, x8, #0x10
0x1002ed094: adrp     x16, #0x1002ed000
0x1002ed098: add      x16, x16, #0x148
0x1002ed09c: pacia    x16, x8
0x1002ed0a0: adrp     x8, #0x1003d0000
0x1002ed0a4: add      x8, x8, #0x3f8
0x1002ed0a8: stp      x16, x8, [sp, #0x10]
0x1002ed0ac: mov      x0, x20
0x1002ed0b0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed0b4: str      x0, [sp, #0x20]
0x1002ed0b8: mov      x0, x19
0x1002ed0bc: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed0c0: str      x0, [sp, #0x28]
0x1002ed0c4: mov      x1, sp
0x1002ed0c8: mov      x0, x22
0x1002ed0cc: bl       #0x10034f49c  ; -> IMPORT _xpc_remote_connection_set_event_handler
0x1002ed0d0: mov      x0, x22
0x1002ed0d4: bl       #0x10034f44c  ; -> IMPORT _xpc_remote_connection_activate
0x1002ed0d8: ldr      x0, [sp, #0x28]
0x1002ed0dc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ed0e0: ldr      x0, [sp, #0x20]
0x1002ed0e4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ed0e8: b        #0x1002ed104  ; -> _bridge_init_server+0x108
0x1002ed0ec: adrp     x0, #0x1003b7000
0x1002ed0f0: add      x0, x0, #0x3de
0x1002ed0f4: adrp     x2, #0x1003ee000
0x1002ed0f8: add      x2, x2, #0xfa8  ; STR 'Failed to create remote listener.'
0x1002ed0fc: mov      w1, #0
0x1002ed100: bl       #0x1002d7aec  ; -> _maLog
0x1002ed104: cmp      x22, #0
0x1002ed108: cset     w23, ne
0x1002ed10c: mov      x0, x21
0x1002ed110: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ed114: mov      x0, x22
0x1002ed118: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ed11c: mov      x0, x20
0x1002ed120: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ed124: mov      x0, x19
0x1002ed128: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ed12c: mov      x0, x23
0x1002ed130: ldp      x29, x30, [sp, #0x60]
0x1002ed134: ldp      x20, x19, [sp, #0x50]
0x1002ed138: ldp      x22, x21, [sp, #0x40]
0x1002ed13c: ldp      x24, x23, [sp, #0x30]
0x1002ed140: add      sp, sp, #0x70
0x1002ed144: retab    
0x1002ed148: pacibsp  
0x1002ed14c: sub      sp, sp, #0x60
0x1002ed150: stp      x20, x19, [sp, #0x40]
0x1002ed154: stp      x29, x30, [sp, #0x50]
0x1002ed158: add      x29, sp, #0x50
0x1002ed15c: mov      x20, x0
0x1002ed160: mov      x0, x1
0x1002ed164: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed168: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed16c: mov      x19, x0
0x1002ed170: bl       #0x10034f43c  ; -> IMPORT _xpc_get_type
0x1002ed174: adrp     x8, #0x1003fb000
0x1002ed178: ldr      x8, [x8, #0x420]
0x1002ed17c: cmp      x0, x8
0x1002ed180: b.eq     #0x1002ed1bc
0x1002ed184: mov      x0, x19
0x1002ed188: bl       #0x10034f38c  ; -> IMPORT _xpc_copy_description
0x1002ed18c: mov      x20, x0
0x1002ed190: adrp     x0, #0x1003b7000
0x1002ed194: add      x0, x0, #0x413
0x1002ed198: str      x20, [sp]
0x1002ed19c: adrp     x2, #0x1003ee000
0x1002ed1a0: add      x2, x2, #0xfc8  ; STR 'Unexpected event: %s'
0x1002ed1a4: mov      w1, #0
0x1002ed1a8: bl       #0x1002d7aec  ; -> _maLog
0x1002ed1ac: cbz      x20, #0x1002ed248
0x1002ed1b0: mov      x0, x20
0x1002ed1b4: bl       #0x10034edac  ; -> IMPORT _free
0x1002ed1b8: b        #0x1002ed248  ; -> ___bridge_init_server_block_invoke+0x100
0x1002ed1bc: ldr      x1, [x20, #0x20]
0x1002ed1c0: mov      x0, x19
0x1002ed1c4: bl       #0x10034f4ac  ; -> IMPORT _xpc_remote_connection_set_target_queue
0x1002ed1c8: add      x8, sp, #0x10
0x1002ed1cc: adrp     x16, #0x1003fb000
0x1002ed1d0: ldr      x16, [x16, #0x498]
0x1002ed1d4: mov      x17, x8
0x1002ed1d8: movk     x17, #0x6ae1, lsl #48
0x1002ed1dc: pacda    x16, x17
0x1002ed1e0: str      x16, [sp, #0x10]
0x1002ed1e4: adrp     x9, #0x100353000
0x1002ed1e8: ldr      d0, [x9, #0x8a0]
0x1002ed1ec: str      d0, [sp, #0x18]
0x1002ed1f0: add      x8, x8, #0x10
0x1002ed1f4: adrp     x16, #0x1002ed000
0x1002ed1f8: add      x16, x16, #0x268
0x1002ed1fc: pacia    x16, x8
0x1002ed200: adrp     x8, #0x1003d0000
0x1002ed204: add      x8, x8, #0x3f8
0x1002ed208: stp      x16, x8, [sp, #0x20]
0x1002ed20c: ldr      x0, [x20, #0x28]
0x1002ed210: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed214: str      x0, [sp, #0x30]
0x1002ed218: mov      x0, x19
0x1002ed21c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed220: mov      x20, x0
0x1002ed224: str      x0, [sp, #0x38]
0x1002ed228: add      x1, sp, #0x10
0x1002ed22c: bl       #0x10034f49c  ; -> IMPORT _xpc_remote_connection_set_event_handler
0x1002ed230: mov      x0, x20
0x1002ed234: bl       #0x10034f44c  ; -> IMPORT _xpc_remote_connection_activate
0x1002ed238: ldr      x0, [sp, #0x38]
0x1002ed23c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ed240: ldr      x0, [sp, #0x30]
0x1002ed244: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ed248: mov      x0, x19
0x1002ed24c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ed250: mov      x0, x19
0x1002ed254: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ed258: ldp      x29, x30, [sp, #0x50]
0x1002ed25c: ldp      x20, x19, [sp, #0x40]
0x1002ed260: add      sp, sp, #0x60
0x1002ed264: retab    
0x1002ed268: pacibsp  
0x1002ed26c: sub      sp, sp, #0xb0
0x1002ed270: stp      x28, x27, [sp, #0x50]
0x1002ed274: stp      x26, x25, [sp, #0x60]
0x1002ed278: stp      x24, x23, [sp, #0x70]
0x1002ed27c: stp      x22, x21, [sp, #0x80]
0x1002ed280: stp      x20, x19, [sp, #0x90]
0x1002ed284: stp      x29, x30, [sp, #0xa0]
0x1002ed288: add      x29, sp, #0xa0
0x1002ed28c: mov      x24, x0
0x1002ed290: adrp     x8, #0x1003fb000
0x1002ed294: ldr      x8, [x8, #0x4a8]
0x1002ed298: ldr      x8, [x8]
0x1002ed29c: str      x8, [sp, #0x48]
0x1002ed2a0: mov      x0, x1
0x1002ed2a4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed2a8: mov      x19, x0
0x1002ed2ac: bl       #0x10034f43c  ; -> IMPORT _xpc_get_type
0x1002ed2b0: adrp     x8, #0x1003fb000
0x1002ed2b4: ldr      x8, [x8, #0x4d8]
0x1002ed2b8: cmp      x0, x8
0x1002ed2bc: b.eq     #0x1002ed3b0
0x1002ed2c0: mov      x0, x19
0x1002ed2c4: bl       #0x10034f43c  ; -> IMPORT _xpc_get_type
0x1002ed2c8: adrp     x8, #0x1003fb000
0x1002ed2cc: ldr      x8, [x8, #0x4d0]
0x1002ed2d0: cmp      x0, x8
0x1002ed2d4: b.eq     #0x1002ed4dc
0x1002ed2d8: adrp     x8, #0x1003d1000
0x1002ed2dc: add      x8, x8, #0x640
0x1002ed2e0: ldr      x0, [x8]
0x1002ed2e4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed2e8: mov      x26, x0
0x1002ed2ec: adrp     x8, #0x1003d1000
0x1002ed2f0: add      x8, x8, #0x120
0x1002ed2f4: ldr      x2, [x8]
0x1002ed2f8: adrp     x0, #0x1003b7000
0x1002ed2fc: add      x0, x0, #0x448
0x1002ed300: adrp     x5, #0x1003ee000
0x1002ed304: add      x5, x5, #0xfe8  ; STR 'Invalid XPC message.'
0x1002ed308: mov      w1, #0x7e
0x1002ed30c: mov      x3, #-2
0x1002ed310: mov      x4, #0
0x1002ed314: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002ed318: mov      x29, x29
0x1002ed31c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ed320: mov      x20, x0
0x1002ed324: str      xzr, [sp, #0x30]
0x1002ed328: mov      x23, #0
0x1002ed32c: stp      xzr, xzr, [sp, #0x10]
0x1002ed330: str      xzr, [sp, #0x20]
0x1002ed334: ldr      x0, [x24, #0x28]
0x1002ed338: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed33c: mov      x28, x0
0x1002ed340: mov      x0, x19
0x1002ed344: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed348: mov      x22, x0
0x1002ed34c: mov      x0, x26
0x1002ed350: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed354: mov      x26, x0
0x1002ed358: mov      x0, x20
0x1002ed35c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ed360: mov      x27, x0
0x1002ed364: mov      x0, x26
0x1002ed368: mov      x2, x26
0x1002ed36c: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002ed370: cbz      w0, #0x1002ed390
0x1002ed374: adrp     x0, #0x1003b7000
0x1002ed378: add      x0, x0, #0x4df
0x1002ed37c: str      x27, [sp]
0x1002ed380: adrp     x2, #0x1003ef000
0x1002ed384: add      x2, x2, #0x68  ; STR 'Error occurred processing host-bridge request: %@'
0x1002ed388: mov      w1, #0
0x1002ed38c: bl       #0x1002d7aec  ; -> _maLog
0x1002ed390: cmp      x27, #0
0x1002ed394: ccmp     x26, #0, #4, ne
0x1002ed398: str      x23, [sp, #0x28]
0x1002ed39c: b.ne     #0x1002ed3d0
