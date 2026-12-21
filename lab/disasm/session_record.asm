0x1003213fc: pacibsp  
0x100321400: sub      sp, sp, #0x60
0x100321404: stp      x26, x25, [sp, #0x10]
0x100321408: stp      x24, x23, [sp, #0x20]
0x10032140c: stp      x22, x21, [sp, #0x30]
0x100321410: stp      x20, x19, [sp, #0x40]
0x100321414: stp      x29, x30, [sp, #0x50]
0x100321418: add      x29, sp, #0x50
0x10032141c: mov      x20, x1
0x100321420: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _getSessionActivationRecordFromData+0x24
0x100321424: mov      x19, x0
0x100321428: cbz      x0, #0x1003214d0
0x10032142c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100321430: ldr      x0, [x8, #0x248]  ; -> c@"__TEXT"
0x100321434: str      xzr, [sp, #8]
0x100321438: add      x5, sp, #8
0x10032143c: mov      x2, x19
0x100321440: mov      x3, #0
0x100321444: mov      x4, #0
0x100321448: bl       #0x100351740  ; objc_msgSend$propertyListWithData:options:format:error:  ; _getSessionActivationRecordFromData+0x4c
0x10032144c: mov      x29, x29
0x100321450: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _getSessionActivationRecordFromData+0x54
0x100321454: mov      x22, x0
0x100321458: ldr      x0, [sp, #8]
0x10032145c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _getSessionActivationRecordFromData+0x60
0x100321460: mov      x21, x0
0x100321464: mov      x0, x22
0x100321468: bl       #0x10033a108  ; _isNSDictionary+0x0  ; _getSessionActivationRecordFromData+0x6c
0x10032146c: mov      x29, x29
0x100321470: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _getSessionActivationRecordFromData+0x74
0x100321474: mov      x23, x0
0x100321478: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _getSessionActivationRecordFromData+0x7c
0x10032147c: cbz      x23, #0x10032151c
0x100321480: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100321484: add      x8, x8, #0x618  ; c@"hC?"
0x100321488: ldr      x2, [x8]  ; -> cf@"ActivationRecord"
0x10032148c: mov      x0, x22
0x100321490: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _getSessionActivationRecordFromData+0x94
0x100321494: mov      x29, x29
0x100321498: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _getSessionActivationRecordFromData+0x9c
0x10032149c: mov      x23, x0
0x1003214a0: bl       #0x10033a108  ; _isNSDictionary+0x0  ; _getSessionActivationRecordFromData+0xa4
0x1003214a4: mov      x29, x29
0x1003214a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _getSessionActivationRecordFromData+0xac
0x1003214ac: mov      x24, x0
0x1003214b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _getSessionActivationRecordFromData+0xb4
0x1003214b4: cbz      x24, #0x100321528
0x1003214b8: mov      x0, x23
0x1003214bc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _getSessionActivationRecordFromData+0xc0
0x1003214c0: mov      x24, x0
0x1003214c4: mov      x23, x0
0x1003214c8: cbnz     x20, #0x100321570
0x1003214cc: b        #0x100321580
0x1003214d0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003214d4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003214d8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003214dc: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x1003214e0: add      x0, x0, #0x453  ; c@"getSessionActivationRecordFromData"
0x1003214e4: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1003214e8: add      x5, x5, #0x608  ; cf@"Invalid input."
0x1003214ec: mov      w1, #0x76
0x1003214f0: mov      x3, #-2
0x1003214f4: mov      x4, #0
0x1003214f8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _getSessionActivationRecordFromData+0xfc
0x1003214fc: mov      x29, x29
0x100321500: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _getSessionActivationRecordFromData+0x104
0x100321504: mov      x21, x0
0x100321508: mov      x24, #0
0x10032150c: mov      x22, #0
0x100321510: mov      x23, #0
0x100321514: cbnz     x20, #0x100321570
0x100321518: b        #0x100321580
0x10032151c: mov      x24, #0
0x100321520: cbnz     x20, #0x100321570
0x100321524: b        #0x100321580
0x100321528: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032152c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100321530: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100321534: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100321538: add      x0, x0, #0x453  ; c@"getSessionActivationRecordFromData"
0x10032153c: adrp     x5, #0x1003f2000  ; page 0x1003f2000
0x100321540: add      x5, x5, #0xd68  ; cf@"Input data is missing activation record."
0x100321544: mov      w1, #0x81
0x100321548: mov      x3, #-1
0x10032154c: mov      x4, #0
0x100321550: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _getSessionActivationRecordFromData+0x154
0x100321554: mov      x29, x29
0x100321558: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _getSessionActivationRecordFromData+0x15c
0x10032155c: mov      x25, x0
0x100321560: mov      x0, x21
0x100321564: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _getSessionActivationRecordFromData+0x168
0x100321568: mov      x21, x25
0x10032156c: cbz      x20, #0x100321580
0x100321570: cbnz     x24, #0x100321580
0x100321574: mov      x0, x21
0x100321578: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _getSessionActivationRecordFromData+0x17c
0x10032157c: str      x21, [x20]
0x100321580: mov      x0, x24
0x100321584: bl       #0x10034f03c  ; __merge_dict_cb.cold.1+0xe7c  ; _getSessionActivationRecordFromData+0x188
0x100321588: mov      x0, x23
0x10032158c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _getSessionActivationRecordFromData+0x190
0x100321590: mov      x0, x22
0x100321594: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _getSessionActivationRecordFromData+0x198
0x100321598: mov      x0, x24
0x10032159c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _getSessionActivationRecordFromData+0x1a0
0x1003215a0: mov      x0, x21
0x1003215a4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _getSessionActivationRecordFromData+0x1a8
0x1003215a8: mov      x0, x19
0x1003215ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _getSessionActivationRecordFromData+0x1b0
0x1003215b0: mov      x0, x24
0x1003215b4: ldp      x29, x30, [sp, #0x50]
0x1003215b8: ldp      x20, x19, [sp, #0x40]
0x1003215bc: ldp      x22, x21, [sp, #0x30]
0x1003215c0: ldp      x24, x23, [sp, #0x20]
0x1003215c4: ldp      x26, x25, [sp, #0x10]
0x1003215c8: add      sp, sp, #0x60
0x1003215cc: retab    