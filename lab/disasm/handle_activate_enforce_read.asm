0x1002fe150: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _handle_activate+0x1320
0x1002fe154: mov      x24, x0
0x1002fe158: mov      x0, x21
0x1002fe15c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x132c
0x1002fe160: str      x24, [sp, #0x50]
0x1002fe164: mov      x0, x24
0x1002fe168: bl       #0x100002480  ; _isNSString+0x0  ; _handle_activate+0x1338
0x1002fe16c: mov      x29, x29
0x1002fe170: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x1340
0x1002fe174: mov      x21, x0
0x1002fe178: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x1348
0x1002fe17c: ldr      x24, [sp, #0x38]
0x1002fe180: cbz      x21, #0x1002fe3e8
0x1002fe184: str      x22, [sp, #0x60]
0x1002fe188: ldr      x2, [x25]
0x1002fe18c: ldr      w21, [sp, #0x4c]
0x1002fe190: eor      w4, w21, #1
0x1002fe194: str      x20, [sp, #0x20]
0x1002fe198: ldr      x20, [sp, #0x30]
0x1002fe19c: mov      x0, x20
0x1002fe1a0: mov      x1, #0
0x1002fe1a4: ldr      x3, [sp, #0xa0]
0x1002fe1a8: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _handle_activate+0x1378
0x1002fe1ac: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe1b0: add      x8, x8, #0x670  ; _kMALastBuildActivatedKey+0x0
0x1002fe1b4: ldr      x2, [x8]  ; -> cf@"LastActivated"
0x1002fe1b8: eor      w4, w21, #1
0x1002fe1bc: mov      x0, x20
0x1002fe1c0: mov      x1, #0
0x1002fe1c4: ldr      x22, [sp, #0x50]
0x1002fe1c8: mov      x3, x22
0x1002fe1cc: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _handle_activate+0x139c
0x1002fe1d0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe1d4: add      x8, x8, #0x6f8  ; c@"hF?"
0x1002fe1d8: ldr      x2, [x8]  ; -> cf@"BrickState"
0x1002fe1dc: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x1002fe1e0: ldr      x3, [x3, #0x190]  ; -> __mh_execute_header+0x199
0x1002fe1e4: eor      w4, w21, #1
0x1002fe1e8: mov      x0, x20
0x1002fe1ec: mov      x1, #0
0x1002fe1f0: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _handle_activate+0x13c0
0x1002fe1f4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe1f8: add      x8, x8, #0x678  ; _kMAEnforceValidActivationRecordKey+0x0
0x1002fe1fc: ldr      x2, [x8]  ; -> cf@"EnforceValidActivationRecord"
0x1002fe200: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x1002fe204: ldr      x3, [x3, #0x198]  ; -> __mh_execute_header+0x19a
0x1002fe208: mov      w8, #1
0x1002fe20c: str      w8, [sp, #0x4c]
0x1002fe210: mov      x0, x20
0x1002fe214: ldr      x20, [sp, #0x20]
0x1002fe218: mov      x1, #0
0x1002fe21c: mov      w4, #1
0x1002fe220: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _handle_activate+0x13f0
0x1002fe224: ldr      x21, [sp, #0x28]
0x1002fe228: b        #0x1002fd824
0x1002fe22c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe230: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x1002fe234: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x1002fe238: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _handle_activate+0x1408
0x1002fe23c: bl       #0x10034f18c  ; __merge_dict_cb.cold.1+0xfcc  ; _handle_activate+0x140c
0x1002fe240: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe244: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fe248: ldr      x20, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fe24c: cbz      w0, #0x1002fe264
0x1002fe250: mov      x0, x21
0x1002fe254: mov      x1, x20
0x1002fe258: mov      x2, #-3
0x1002fe25c: bl       #0x100312760  ; _mobileactivationErrorHasDomainAndErrorCode+0x0  ; _handle_activate+0x142c
0x1002fe260: tbnz     w0, #0, #0x1002fdc08
0x1002fe264: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fe268: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fe26c: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fe270: add      x5, x5, #0x308  ; cf@"Failed to send activation record to managed configuration."
0x1002fe274: mov      w1, #0x1042
0x1002fe278: mov      x2, x20
0x1002fe27c: mov      x3, #-1
0x1002fe280: mov      x4, x21
0x1002fe284: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x1454
0x1002fe288: mov      x29, x29
0x1002fe28c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x145c
0x1002fe290: mov      x22, x0
0x1002fe294: mov      x0, x21
0x1002fe298: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x1468
0x1002fe29c: b        #0x1002fe300
0x1002fe2a0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fe2a4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fe2a8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fe2ac: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fe2b0: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fe2b4: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fe2b8: add      x5, x5, #0x328  ; cf@"Failed to store software update configuration flags."
0x1002fe2bc: mov      w1, #0x104b
0x1002fe2c0: b        #0x1002fe35c
0x1002fe2c4: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fe2c8: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fe2cc: adrp     x5, #0x1003f0000  ; page 0x1003f0000