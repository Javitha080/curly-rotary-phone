## handshake ingest fn (handleSessionResponse) @ 0x1003413b8
0x1003413b8: pacibsp  
0x1003413bc: sub      sp, sp, #0x80
0x1003413c0: stp      x29, x30, [sp, #0x70]
0x1003413c4: add      x29, sp, #0x70
0x1003413c8: adrp     x8, #0x1003fb000
0x1003413cc: ldr      x8, [x8, #0x4a8]
0x1003413d0: ldr      x8, [x8]
0x1003413d4: stur     x8, [x29, #-8]
0x1003413d8: adrp     x8, #0x100400000
0x1003413dc: ldr      x9, [x8, #0xb58]
0x1003413e0: adrp     x10, #0x100400000
0x1003413e4: ldr      x11, [x10, #0xae0]
0x1003413e8: sub      x12, x29, #0x28
0x1003413ec: eor      x9, x9, x12
0x1003413f0: eor      x9, x9, x11
0x1003413f4: mov      w11, #0x893d
0x1003413f8: movk     w11, #0xda48, lsl #16
0x1003413fc: mov      x12, #0x365d
0x100341400: movk     x12, #0x5bfd, lsl #16
0x100341404: movk     x12, #0x8d9c, lsl #32
0x100341408: movk     x12, #0xc9a, lsl #48
0x10034140c: madd     x13, x9, x11, x12
0x100341410: eor      x9, x9, x12
0x100341414: mul      x9, x9, x11
0x100341418: str      x13, [x8, #0xb58]
0x10034141c: str      x9, [x10, #0xae0]
0x100341420: adrp     x8, #0x1003e3000
0x100341424: add      x8, x8, #0xfb0  ; ptr 0x1003e3fb0
0x100341428: ldr      x10, [x8, #0x288]
0x10034142c: stp      x10, x0, [sp]
0x100341430: stp      x1, x3, [sp, #0x10]
0x100341434: stp      w2, w4, [sp, #0x20]
0x100341438: mov      x10, #0x4ef3
0x10034143c: movk     x10, #0xb8a, lsl #16
0x100341440: movk     x10, #0x20bc, lsl #32
0x100341444: movk     x10, #0x51ee, lsl #48
0x100341448: sub      x14, x29, #0x20
0x10034144c: and      w15, w14, w10
0x100341450: add      w10, w14, w10
0x100341454: sub      w10, w10, w15, lsl #1
0x100341458: mov      w14, #0xc81f
0x10034145c: movk     w14, #0xa817, lsl #16
0x100341460: eor      w10, w10, w14
0x100341464: mov      w14, #0x9ddb
0x100341468: movk     w14, #0x45f3, lsl #16
0x10034146c: mul      w10, w10, w14
0x100341470: mov      x14, sp
0x100341474: stur     x14, [x29, #-0x18]
0x100341478: mov      w14, #0x1611
0x10034147c: movk     w14, #0x3df7, lsl #16
0x100341480: eor      w10, w10, w14
0x100341484: eor      w12, w13, w12
0x100341488: eor      w9, w12, w9
0x10034148c: mul      w9, w9, w11
0x100341490: adrp     x11, #0x1003a3000
0x100341494: add      x11, x11, #0xa80  ; ptr 0x1003a3a80
0x100341498: add      x11, x11, w9, uxtb
0x10034149c: ldrb     w11, [x11]
0x1003414a0: mov      w12, #0xcc
0x1003414a4: eor      w11, w11, w12
0x1003414a8: adrp     x12, #0x1003a3000
0x1003414ac: add      x12, x12, #0xb80  ; ptr 0x1003a3b80
0x1003414b0: ldrb     w11, [x12, w11, uxtw]
0x1003414b4: stur     w10, [x29, #-0x20]
0x1003414b8: eor      w9, w9, w11
0x1003414bc: and      w9, w9, #0xff
0x1003414c0: add      w9, w9, #0x78d
0x1003414c4: ldr      x8, [x8, w9, uxtw #3]
0x1003414c8: sub      x0, x29, #0x20
0x1003414cc: mov      x17, #0xf5d9
0x1003414d0: blraa    x8, x17
0x1003414d4: ldur     w0, [x29, #-0x10]
0x1003414d8: ldur     x8, [x29, #-8]
0x1003414dc: adrp     x9, #0x1003fb000
0x1003414e0: ldr      x9, [x9, #0x4a8]
0x1003414e4: ldr      x9, [x9]
0x1003414e8: cmp      x9, x8
0x1003414ec: b.ne     #0x1003414fc  ; -> 0x1003414fc
0x1003414f0: ldp      x29, x30, [sp, #0x70]
0x1003414f4: add      sp, sp, #0x80
0x1003414f8: retab    
0x1003414fc: bl       #0x10034e80c  ; -> 0x10034e80c
0x100341500: pacibsp  
0x100341504: sub      sp, sp, #0x80
0x100341508: stp      x29, x30, [sp, #0x70]
0x10034150c: add      x29, sp, #0x70
0x100341510: adrp     x8, #0x1003fb000
0x100341514: ldr      x8, [x8, #0x4a8]
0x100341518: ldr      x8, [x8]
0x10034151c: stur     x8, [x29, #-8]
0x100341520: adrp     x8, #0x100400000
0x100341524: ldr      x9, [x8, #0xb38]
0x100341528: adrp     x10, #0x100400000
0x10034152c: ldr      x11, [x10, #0xae0]
0x100341530: sub      x9, x11, x9
0x100341534: sub      x11, x29, #0x28
0x100341538: eor      x9, x9, x11
0x10034153c: mov      w11, #0x893d
0x100341540: movk     w11, #0xda48, lsl #16
0x100341544: mov      x12, #0x365d
0x100341548: movk     x12, #0x5bfd, lsl #16
0x10034154c: movk     x12, #0x8d9c, lsl #32
0x100341550: movk     x12, #0xc9a, lsl #48
0x100341554: neg      x13, x12
0x100341558: madd     x13, x9, x11, x13
0x10034155c: eor      x9, x9, x12
0x100341560: mul      x9, x9, x11
0x100341564: str      x13, [x8, #0xb38]
0x100341568: str      x9, [x10, #0xae0]
0x10034156c: adrp     x8, #0x1003e3000
0x100341570: add      x8, x8, #0xfb0  ; ptr 0x1003e3fb0
0x100341574: ldr      x10, [x8, #0x1b8]
0x100341578: stp      x10, x0, [sp]
0x10034157c: str      w1, [sp, #0x20]
0x100341580: sub      x10, x29, #0x20
0x100341584: mov      w14, #0xa045
0x100341588: movk     w14, #0x8056, lsl #16
0x10034158c: orr      w14, w10, w14
0x100341590: mov      w15, #0x5fba
0x100341594: movk     w15, #0x7fa9, lsl #16
0x100341598: orn      w10, w15, w10
0x10034159c: add      w10, w14, w10
0x1003415a0: mov      w14, #0x26a8
0x1003415a4: movk     w14, #0x23cb, lsl #16
0x1003415a8: eor      w10, w10, w14
0x1003415ac: mov      w14, #0x9ddb
0x1003415b0: movk     w14, #0x45f3, lsl #16
0x1003415b4: mul      w10, w10, w14
0x1003415b8: mov      w14, #0x1611
0x1003415bc: movk     w14, #0x3df7, lsl #16
0x1003415c0: eor      w10, w10, w14
0x1003415c4: stur     w10, [x29, #-0x20]
0x1003415c8: mov      x10, sp
0x1003415cc: add      w9, w9, w13
0x1003415d0: eor      w9, w9, w12
0x1003415d4: mul      w9, w9, w11
0x1003415d8: adrp     x11, #0x1003a3000
0x1003415dc: add      x11, x11, #0xa80  ; ptr 0x1003a3a80
0x1003415e0: add      x11, x11, w9, uxtb
0x1003415e4: ldrb     w11, [x11]
0x1003415e8: mov      w12, #0xcc
0x1003415ec: eor      w11, w11, w12
0x1003415f0: adrp     x12, #0x1003a3000
0x1003415f4: add      x12, x12, #0xb80  ; ptr 0x1003a3b80
0x1003415f8: ldrb     w11, [x12, w11, uxtw]
0x1003415fc: stur     x10, [x29, #-0x18]
0x100341600: eor      w9, w9, w11
0x100341604: and      w9, w9, #0xff
0x100341608: add      w9, w9, #0x78d
0x10034160c: ldr      x8, [x8, w9, uxtw #3]
0x100341610: sub      x0, x29, #0x20
0x100341614: mov      x17, #0xf5d9
0x100341618: blraa    x8, x17
0x10034161c: ldur     w0, [x29, #-0x10]
0x100341620: ldur     x8, [x29, #-8]
0x100341624: adrp     x9, #0x1003fb000
0x100341628: ldr      x9, [x9, #0x4a8]
0x10034162c: ldr      x9, [x9]
0x100341630: cmp      x9, x8
0x100341634: b.ne     #0x100341644  ; -> 0x100341644
0x100341638: ldp      x29, x30, [sp, #0x70]
0x10034163c: add      sp, sp, #0x80
0x100341640: retab    
0x100341644: bl       #0x10034e80c  ; -> 0x10034e80c
0x100341648: pacibsp  
0x10034164c: sub      sp, sp, #0x40
0x100341650: stp      x20, x19, [sp, #0x20]
0x100341654: stp      x29, x30, [sp, #0x30]
0x100341658: add      x29, sp, #0x30
0x10034165c: mov      x19, x0
0x100341660: adrp     x8, #0x1003fb000
0x100341664: ldr      x8, [x8, #0x4a8]
0x100341668: ldr      x8, [x8]
0x10034166c: str      x8, [sp, #0x18]
0x100341670: add      x0, x0, #0x68
0x100341674: add      x8, x19, #0x78  ; ptr 0x1003fb078
0x100341678: mov      x9, #-0x5555555555555556
0x10034167c: stp      x9, x9, [sp, #8]
0x100341680: cmp      x0, x8
0x100341684: b.hi     #0x100341754
0x100341688: add      x1, sp, #8
0x10034168c: bl       #0x100348b64  ; -> 0x100348b64
0x100341690: cbnz     w0, #0x10034172c  ; -> 0x10034172c
0x100341694: adrp     x0, #0x1003e8000
0x100341698: add      x0, x0, #0x20  ; ptr 0x1003e8020
0x10034169c: add      x1, sp, #8
0x1003416a0: bl       #0x1000045d0  ; -> 0x1000045d0
0x1003416a4: cbz      w0, #0x100341700  ; -> 0x100341700
0x1003416a8: adrp     x0, #0x1003e8000
0x1003416ac: add      x0, x0, #0x30  ; ptr 0x1003e8030
0x1003416b0: add      x1, sp, #8
0x1003416b4: bl       #0x1000045d0  ; -> 0x1000045d0
0x1003416b8: cbz      w0, #0x100341708  ; -> 0x100341708
0x1003416bc: adrp     x0, #0x1003e8000
0x1003416c0: add      x0, x0, #0x40  ; STR ' B:'
0x1003416c4: add      x1, sp, #8
0x1003416c8: bl       #0x100346034  ; -> 0x100346034
0x1003416cc: cbz      w0, #0x100341714  ; -> 0x100341714
0x1003416d0: adrp     x0, #0x1003e8000
0x1003416d4: add      x0, x0, #0x50  ; STR 'MB:'
0x1003416d8: add      x1, sp, #8
0x1003416dc: bl       #0x100346034  ; -> 0x100346034
0x1003416e0: cbz      w0, #0x10034171c  ; -> 0x10034171c
0x1003416e4: adrp     x0, #0x1003e8000
0x1003416e8: add      x0, x0, #0x60  ; STR '{B:'
0x1003416ec: add      x1, sp, #8
0x1003416f0: bl       #0x100346034  ; -> 0x100346034
0x1003416f4: cbnz     w0, #0x10034172c  ; -> 0x10034172c
0x1003416f8: mov      x8, #0x1000000000
0x1003416fc: b        #0x100341720  ; -> 0x100341720
0x100341700: mov      w8, #0xf00
0x100341704: b        #0x100341720  ; -> 0x100341720
0x100341708: mov      x8, #8
0x10034170c: movk     x8, #0x8000, lsl #32
0x100341710: b        #0x100341720  ; -> 0x100341720
0x100341714: mov      x8, #0x400000000
0x100341718: b        #0x100341720  ; -> 0x100341720
0x10034171c: mov      x8, #0x800000000
0x100341720: ldr      x9, [x19, #0xf0]
0x100341724: orr      x8, x9, x8
0x100341728: str      x8, [x19, #0xf0]
0x10034172c: ldr      x8, [sp, #0x18]
0x100341730: adrp     x9, #0x1003fb000
0x100341734: ldr      x9, [x9, #0x4a8]
0x100341738: ldr      x9, [x9]
0x10034173c: cmp      x9, x8
0x100341740: b.ne     #0x100341758  ; -> 0x100341758
0x100341744: ldp      x29, x30, [sp, #0x30]
0x100341748: ldp      x20, x19, [sp, #0x20]
0x10034174c: add      sp, sp, #0x40
0x100341750: retab    
0x100341754: brk      #0x5519
0x100341758: bl       #0x10034e80c  ; -> 0x10034e80c
0x10034175c: pacibsp  
0x100341760: sub      sp, sp, #0x80
0x100341764: stp      x20, x19, [sp, #0x60]
0x100341768: stp      x29, x30, [sp, #0x70]
0x10034176c: add      x29, sp, #0x70
0x100341770: mov      x19, x0
0x100341774: adrp     x8, #0x1003fb000
0x100341778: ldr      x8, [x8, #0x4a8]
0x10034177c: ldr      x8, [x8]
0x100341780: stur     x8, [x29, #-0x18]
0x100341784: add      x0, x0, #0x68  ; STR '+'
0x100341788: add      x8, x19, #0x78  ; ptr 0x1003fb078
0x10034178c: mov      x9, #-0x5555555555555556
0x100341790: stp      x9, x9, [x29, #-0x28]
0x100341794: cmp      x0, x8
0x100341798: b.hi     #0x10034186c
0x10034179c: sub      x1, x29, #0x28
0x1003417a0: bl       #0x100348b64  ; -> 0x100348b64
0x1003417a4: cbnz     w0, #0x100341844  ; -> 0x100341844
0x1003417a8: adrp     x0, #0x1003e8000
0x1003417ac: add      x0, x0, #0x70  ; ptr 0x1003e8070
0x1003417b0: sub      x1, x29, #0x28
0x1003417b4: bl       #0x100346034  ; -> 0x100346034
0x1003417b8: cbz      w0, #0x1003417e0  ; -> 0x1003417e0
0x1003417bc: adrp     x0, #0x1003e8000
0x1003417c0: add      x0, x0, #0x80  ; ptr 0x1003e8080
0x1003417c4: sub      x1, x29, #0x28
0x1003417c8: bl       #0x100346034  ; -> 0x100346034
0x1003417cc: cbnz     w0, #0x100341844  ; -> 0x100341844
0x1003417d0: ldr      x8, [x19, #0xf0]
0x1003417d4: orr      x8, x8, #0x1000000000
0x1003417d8: str      x8, [x19, #0xf0]
0x1003417dc: b        #0x100341844  ; -> 0x100341844
0x1003417e0: stur     xzr, [x29, #-0x30]
0x1003417e4: sub      x1, x29, #0x30
0x1003417e8: mov      x0, x19
0x1003417ec: bl       #0x100348f3c  ; -> 0x100348f3c
0x1003417f0: cbnz     w0, #0x100341844  ; -> 0x100341844
0x1003417f4: str      xzr, [sp, #0x30]
0x1003417f8: movi     v0.2d, #0000000000000000
0x1003417fc: stp      q0, q0, [sp, #0x10]
0x100341800: str      q0, [sp]
0x100341804: adrp     x0, #0x1003c3000
0x100341808: add      x0, x0, #0x55a  ; STR '2006-05-31'
0x10034180c: adrp     x1, #0x1003c3000
0x100341810: add      x1, x1, #0x557  ; STR '%F'
0x100341814: mov      x2, sp
0x100341818: bl       #0x10034f29c  ; -> 0x10034f29c
0x10034181c: mov      x0, sp
0x100341820: bl       #0x10034f2fc  ; -> 0x10034f2fc
0x100341824: ldur     x1, [x29, #-0x30]
0x100341828: bl       #0x10034ec4c  ; -> 0x10034ec4c
0x10034182c: fcmp     d0, #0.0
0x100341830: b.ge     #0x100341844  ; -> 0x100341844
0x100341834: ldr      x8, [x19, #0xf0]
0x100341838: orr      x8, x8, #0x8000000
0x10034183c: str      x8, [x19, #0xf0]
0x100341840: b        #0x1003417bc  ; -> 0x1003417bc
0x100341844: ldur     x8, [x29, #-0x18]
0x100341848: adrp     x9, #0x1003fb000
0x10034184c: ldr      x9, [x9, #0x4a8]
0x100341850: ldr      x9, [x9]
0x100341854: cmp      x9, x8
0x100341858: b.ne     #0x100341870  ; -> 0x100341870
0x10034185c: ldp      x29, x30, [sp, #0x70]
0x100341860: ldp      x20, x19, [sp, #0x60]
0x100341864: add      sp, sp, #0x80
0x100341868: retab    
0x10034186c: brk      #0x5519
0x100341870: bl       #0x10034e80c  ; -> 0x10034e80c
0x100341874: pacibsp  
0x100341878: stp      x24, x23, [sp, #-0x40]!
0x10034187c: stp      x22, x21, [sp, #0x10]
0x100341880: stp      x20, x19, [sp, #0x20]
0x100341884: stp      x29, x30, [sp, #0x30]
0x100341888: add      x29, sp, #0x30
0x10034188c: cbz      x0, #0x100341a8c  ; -> 0x100341a8c
0x100341890: mov      x19, x1
0x100341894: mov      x20, x0
0x100341898: ldrb     w8, [x0, #0x10]
0x10034189c: cmp      w8, #1
0x1003418a0: b.ne     #0x10034191c  ; -> 0x10034191c
0x1003418a4: adrp     x8, #0x1003b3000
0x1003418a8: add      x8, x8, #0x6d1  ; ptr 0x1003b36d1
0x1003418ac: ldrb     w22, [x8]
0x1003418b0: cbz      x22, #0x10034191c  ; -> 0x10034191c
0x1003418b4: add      x21, x19, #0x58
0x1003418b8: add      x8, x19, #0x68  ; ptr 0x1003b3068
0x1003418bc: cmp      x21, x8
0x1003418c0: b.hi     #0x100341aa0
0x1003418c4: adrp     x23, #0x1003eb000
0x1003418c8: add      x23, x23, #0xcd8  ; ptr 0x1003ebcd8
0x1003418cc: mov      x24, x23
0x1003418d0: add      x8, x24, #8
0x1003418d4: cmp      x24, x23
0x1003418d8: add      x9, x23, #0x140  ; ptr 0x1003fb140
0x1003418dc: ccmp     x8, x9, #2, hs
0x1003418e0: ccmp     x24, x8, #2, ls
0x1003418e4: b.hi     #0x100341aa0
0x1003418e8: ldr      x1, [x24], #8
0x1003418ec: mov      x0, x21
0x1003418f0: bl       #0x1000045d0  ; -> 0x1000045d0
0x1003418f4: cbz      w0, #0x100341904  ; -> 0x100341904
0x1003418f8: subs     x22, x22, #1
0x1003418fc: b.eq     #0x10034191c  ; -> 0x10034191c
0x100341900: b        #0x1003418d0  ; -> 0x1003418d0
0x100341904: adrp     x8, #0x1003a4000
0x100341908: add      x8, x8, #0xa78  ; ptr 0x1003a4a78
0x10034190c: ldr      x8, [x8]
0x100341910: ldr      x9, [x19, #0xf0]
0x100341914: orr      x8, x9, x8
0x100341918: str      x8, [x19, #0xf0]
0x10034191c: ldr      x8, [x20, #8]
0x100341920: tbnz     w8, #0x18, #0x100341958
0x100341924: tst      x8, #0x1c00000000
0x100341928: b.eq     #0x1003419a0  ; -> 0x1003419a0
0x10034192c: add      x0, x19, #0x58  ; STR 'ing existing SDCRT'
0x100341930: add      x8, x19, #0x68  ; ptr 0x1003a4068
0x100341934: cmp      x0, x8
0x100341938: b.hi     #0x100341aa0
0x10034193c: adrp     x1, #0x1003e8000
0x100341940: add      x1, x1, #0xc0  ; ptr 0x1003e80c0
0x100341944: bl       #0x1000045d0  ; -> 0x1000045d0
0x100341948: cbnz     w0, #0x100341978  ; -> 0x100341978
0x10034194c: ldr      x8, [x19, #0xf0]
0x100341950: orr      x8, x8, #0x1c00000000
0x100341954: b        #0x10034199c  ; -> 0x10034199c
0x100341958: add      x0, x19, #0x58  ; STR 'ing existing SDCRT'
0x10034195c: add      x8, x19, #0x68  ; ptr 0x1003a4068
0x100341960: cmp      x0, x8
0x100341964: b.hi     #0x100341aa0
0x100341968: adrp     x1, #0x1003e8000
0x10034196c: add      x1, x1, #0xa0  ; STR '4C:'
0x100341970: bl       #0x1000045d0  ; -> 0x1000045d0
0x100341974: cbz      w0, #0x100341994  ; -> 0x100341994
0x100341978: ldrb     w8, [x20, #0x11]
0x10034197c: cmp      w8, #1
0x100341980: b.ne     #0x1003419a0  ; -> 0x1003419a0
0x100341984: mov      x0, x20
0x100341988: mov      x1, x19
0x10034198c: bl       #0x100341aa4  ; -> 0x100341aa4
0x100341990: b        #0x1003419a0  ; -> 0x1003419a0
0x100341994: ldr      x8, [x19, #0xf0]
0x100341998: orr      x8, x8, #0x1000000
0x10034199c: str      x8, [x19, #0xf0]
0x1003419a0: ldrb     w8, [x20, #0x10]
0x1003419a4: cmp      w8, #1
0x1003419a8: b.ne     #0x100341a44  ; -> 0x100341a44
0x1003419ac: ldrb     w8, [x20, #0x11]
0x1003419b0: cmp      w8, #1
0x1003419b4: b.ne     #0x100341a44  ; -> 0x100341a44
0x1003419b8: adrp     x8, #0x1003b3000
0x1003419bc: add      x8, x8, #0x6d1  ; ptr 0x1003b36d1
0x1003419c0: ldrb     w8, [x8]
0x1003419c4: adrp     x9, #0x1003b3000
0x1003419c8: add      x9, x9, #0x6d2  ; ptr 0x1003b36d2
0x1003419cc: ldrb     w9, [x9]
0x1003419d0: cmp      w8, w9
0x1003419d4: b.hs     #0x100341a44  ; -> 0x100341a44
0x1003419d8: add      x21, x19, #0x58
0x1003419dc: add      x10, x19, #0x68  ; ptr 0x100400068
0x1003419e0: cmp      x21, x10
0x1003419e4: b.hi     #0x100341aa0
0x1003419e8: adrp     x22, #0x1003eb000
0x1003419ec: add      x22, x22, #0xcd8  ; ptr 0x1003ebcd8
0x1003419f0: add      x23, x22, x8, lsl #3
0x1003419f4: sub      x24, x9, x8
0x1003419f8: add      x8, x23, #8
0x1003419fc: cmp      x23, x22
0x100341a00: add      x9, x22, #0x140  ; ptr 0x1003b3140
0x100341a04: ccmp     x8, x9, #2, hs
0x100341a08: ccmp     x23, x8, #2, ls
0x100341a0c: b.hi     #0x100341aa0
0x100341a10: ldr      x1, [x23], #8
0x100341a14: mov      x0, x21
0x100341a18: bl       #0x1000045d0  ; -> 0x1000045d0
0x100341a1c: cbz      w0, #0x100341a2c  ; -> 0x100341a2c
0x100341a20: subs     x24, x24, #1
0x100341a24: b.eq     #0x100341a44  ; -> 0x100341a44
0x100341a28: b        #0x1003419f8  ; -> 0x1003419f8
0x100341a2c: adrp     x8, #0x1003a4000
0x100341a30: add      x8, x8, #0xa78  ; ptr 0x1003a4a78
0x100341a34: ldr      x8, [x8]
0x100341a38: ldr      x9, [x19, #0xf0]
0x100341a3c: orr      x8, x9, x8
0x100341a40: str      x8, [x19, #0xf0]
0x100341a44: ldrb     w8, [x20, #0x10]
0x100341a48: cmp      w8, #1
0x100341a4c: b.ne     #0x100341a8c  ; -> 0x100341a8c
0x100341a50: ldrb     w8, [x20, #0x11]
0x100341a54: cmp      w8, #1
0x100341a58: b.ne     #0x100341a8c  ; -> 0x100341a8c
0x100341a5c: add      x0, x19, #0x58  ; STR 'ing existing SDCRT'
0x100341a60: add      x8, x19, #0x68  ; ptr 0x1003a4068
0x100341a64: cmp      x0, x8
0x100341a68: b.hi     #0x100341aa0
0x100341a6c: adrp     x1, #0x1003ea000
0x100341a70: add      x1, x1, #0x458  ; ptr 0x1003ea458
0x100341a74: bl       #0x1000045d0  ; -> 0x1000045d0
0x100341a78: cbnz     w0, #0x100341a8c  ; -> 0x100341a8c
0x100341a7c: ldr      x8, [x19, #0xf0]
0x100341a80: mov      w9, #0x6400000
0x100341a84: orr      x8, x8, x9
0x100341a88: str      x8, [x19, #0xf0]
0x100341a8c: ldp      x29, x30, [sp, #0x30]
0x100341a90: ldp      x20, x19, [sp, #0x20]
0x100341a94: ldp      x22, x21, [sp, #0x10]
0x100341a98: ldp      x24, x23, [sp], #0x40
0x100341a9c: retab    
0x100341aa0: brk      #0x5519
0x100341aa4: pacibsp  
0x100341aa8: sub      sp, sp, #0x50
0x100341aac: stp      x20, x19, [sp, #0x30]
0x100341ab0: stp      x29, x30, [sp, #0x40]
0x100341ab4: add      x29, sp, #0x40
0x100341ab8: mov      x20, x0
0x100341abc: adrp     x8, #0x1003fb000
0x100341ac0: ldr      x8, [x8, #0x4a8]
0x100341ac4: ldr      x8, [x8]
0x100341ac8: stur     x8, [x29, #-0x18]
0x100341acc: stp      xzr, xzr, [sp, #0x18]
0x100341ad0: add      x0, x1, #0x58  ; STR 'ing existing SDCRT'
0x100341ad4: add      x8, x1, #0x68  ; ptr 0x1003fb068
0x100341ad8: stp      xzr, xzr, [sp, #8]
0x100341adc: cmp      x0, x8
0x100341ae0: b.hi     #0x100341b54
0x100341ae4: mov      x19, x1
0x100341ae8: add      x1, sp, #0x18  ; ptr 0x1003ea018
0x100341aec: add      x3, sp, #8
0x100341af0: mov      x2, #0
0x100341af4: bl       #0x100348168  ; -> 0x100348168
0x100341af8: cbnz     w0, #0x100341b2c  ; -> 0x100341b2c
0x100341afc: ldr      x0, [x20, #0x20]
0x100341b00: add      x1, sp, #0x18  ; ptr 0x1003ea018
0x100341b04: bl       #0x1000045d0  ; -> 0x1000045d0
0x100341b08: cbnz     w0, #0x100341b2c  ; -> 0x100341b2c
0x100341b0c: ldr      x0, [x20, #0x18]
0x100341b10: add      x1, sp, #8
0x100341b14: bl       #0x1000045d0  ; -> 0x1000045d0
0x100341b18: cbnz     w0, #0x100341b2c  ; -> 0x100341b2c
0x100341b1c: ldr      x8, [x20, #8]
0x100341b20: ldr      x9, [x19, #0xf0]
0x100341b24: orr      x8, x9, x8
0x100341b28: str      x8, [x19, #0xf0]
0x100341b2c: ldur     x8, [x29, #-0x18]
0x100341b30: adrp     x9, #0x1003fb000
0x100341b34: ldr      x9, [x9, #0x4a8]
0x100341b38: ldr      x9, [x9]
0x100341b3c: cmp      x9, x8
0x100341b40: b.ne     #0x100341b58  ; -> 0x100341b58
0x100341b44: ldp      x29, x30, [sp, #0x40]
0x100341b48: ldp      x20, x19, [sp, #0x30]
0x100341b4c: add      sp, sp, #0x50
0x100341b50: retab    
0x100341b54: brk      #0x5519
0x100341b58: bl       #0x10034e80c  ; -> 0x10034e80c
0x100341b5c: pacibsp  
0x100341b60: stp      x22, x21, [sp, #-0x30]!
0x100341b64: stp      x20, x19, [sp, #0x10]
0x100341b68: stp      x29, x30, [sp, #0x20]
0x100341b6c: add      x29, sp, #0x20
0x100341b70: mov      x19, x0
0x100341b74: mov      x20, #0
0x100341b78: mov      x22, #0
0x100341b7c: adrp     x21, #0x1003eb000
0x100341b80: add      x21, x21, #0xfa8  ; ptr 0x1003ebfa8
0x100341b84: add      x8, x21, x22, lsl #5
0x100341b88: add      x0, x8, #8
0x100341b8c: add      x8, x21, x20
0x100341b90: add      x8, x8, #0x18  ; ptr 0x1003fb018
0x100341b94: cmp      x0, x8
0x100341b98: b.hi     #0x100341be0
0x100341b9c: ldp      x1, x2, [x19]
0x100341ba0: bl       #0x100346014  ; -> 0x100346014
0x100341ba4: cbz      w0, #0x100341bc0  ; -> 0x100341bc0
0x100341ba8: add      x22, x22, #1
0x100341bac: add      x20, x20, #0x20
0x100341bb0: cmp      x20, #0xa0
0x100341bb4: b.ne     #0x100341b84  ; -> 0x100341b84
0x100341bb8: mov      x0, #0
0x100341bbc: b        #0x100341bd0  ; -> 0x100341bd0
0x100341bc0: mvn      x8, x21
0x100341bc4: cmp      x20, x8
0x100341bc8: b.hi     #0x100341be4
0x100341bcc: add      x0, x21, x20
0x100341bd0: ldp      x29, x30, [sp, #0x20]
0x100341bd4: ldp      x20, x19, [sp, #0x10]
0x100341bd8: ldp      x22, x21, [sp], #0x30
0x100341bdc: retab    
0x100341be0: brk      #0x5519
0x100341be4: brk      #0x5513
0x100341be8: mov      x9, #0
0x100341bec: adrp     x10, #0x1003eb000
0x100341bf0: add      x10, x10, #0xfa8  ; ptr 0x1003ebfa8
0x100341bf4: add      x8, x10, x9
0x100341bf8: ldr      w11, [x8]
0x100341bfc: cmp      w11, w0
0x100341c00: b.eq     #0x100341c18  ; -> 0x100341c18
0x100341c04: add      x9, x9, #0x20  ; ptr 0x1003fb020
0x100341c08: cmp      x9, #0xa0
0x100341c0c: b.ne     #0x100341bf4  ; -> 0x100341bf4
0x100341c10: mov      x8, #0
0x100341c14: b        #0x100341c24  ; -> 0x100341c24
0x100341c18: mvn      x10, x10
0x100341c1c: cmp      x9, x10
0x100341c20: b.hi     #0x100341c2c
0x100341c24: mov      x0, x8
0x100341c28: ret      
0x100341c2c: brk      #0x5513
0x100341c30: pacibsp  
0x100341c34: stp      x22, x21, [sp, #-0x30]!
0x100341c38: stp      x20, x19, [sp, #0x10]
0x100341c3c: stp      x29, x30, [sp, #0x20]
0x100341c40: add      x29, sp, #0x20
0x100341c44: mov      x19, x0
0x100341c48: mov      w20, #0
0x100341c4c: mov      x8, #0
0x100341c50: adrp     x21, #0x1003eb000
0x100341c54: add      x21, x21, #0xe68  ; ptr 0x1003ebe68
0x100341c58: add      x8, x21, x8, lsl #5
0x100341c5c: add      x0, x8, #0x10  ; STR 'ing DCRT'
0x100341c60: add      x8, x8, #0x20  ; ptr 0x1003fb020
0x100341c64: cmp      x0, x8
0x100341c68: b.hi     #0x100341ca4
0x100341c6c: mov      x1, x19
0x100341c70: bl       #0x1000045d0  ; -> 0x1000045d0
0x100341c74: cmp      w0, #0
0x100341c78: cset     w9, ne
0x100341c7c: mov      w8, #1
0x100341c80: bic      w9, w9, w20
0x100341c84: mov      w20, #1
0x100341c88: tbnz     w9, #0, #0x100341c58
0x100341c8c: cmp      w0, #0
0x100341c90: cset     w0, eq
0x100341c94: ldp      x29, x30, [sp, #0x20]
0x100341c98: ldp      x20, x19, [sp, #0x10]
0x100341c9c: ldp      x22, x21, [sp], #0x30
0x100341ca0: retab    
0x100341ca4: brk      #0x5519
0x100341ca8: pacibsp  
0x100341cac: stp      x22, x21, [sp, #-0x30]!
0x100341cb0: stp      x20, x19, [sp, #0x10]
0x100341cb4: stp      x29, x30, [sp, #0x20]
0x100341cb8: add      x29, sp, #0x20
0x100341cbc: mov      x19, x1
0x100341cc0: mov      x20, x0
0x100341cc4: adrp     x1, #0x1003b3000
0x100341cc8: add      x1, x1, #0x6fc  ; ptr 0x1003b36fc
0x100341ccc: mov      w2, #9
0x100341cd0: bl       #0x100346014  ; -> 0x100346014
0x100341cd4: cbz      w0, #0x100341dc4  ; -> 0x100341dc4
0x100341cd8: adrp     x1, #0x1003b3000
0x100341cdc: add      x1, x1, #0x729  ; ptr 0x1003b3729
0x100341ce0: mov      x0, x20
0x100341ce4: mov      w2, #7
0x100341ce8: bl       #0x100346014  ; -> 0x100346014
0x100341cec: cbz      w0, #0x100341dc4  ; -> 0x100341dc4
0x100341cf0: adrp     x1, #0x1003b3000
0x100341cf4: add      x1, x1, #0x705  ; ptr 0x1003b3705
0x100341cf8: mov      w21, #9
0x100341cfc: mov      x0, x20
0x100341d00: mov      w2, #9
0x100341d04: bl       #0x100346014  ; -> 0x100346014
0x100341d08: cbz      w0, #0x100341dd4  ; -> 0x100341dd4
0x100341d0c: adrp     x1, #0x1003b3000
0x100341d10: add      x1, x1, #0x730  ; ptr 0x1003b3730
0x100341d14: mov      x0, x20