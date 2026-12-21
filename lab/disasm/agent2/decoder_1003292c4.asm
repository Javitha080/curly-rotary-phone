; section=__TEXT,__text
0x01003292c4  7f2303d5   pacibsp  
0x01003292c8  e923b96d   stp      d9, d8, [sp, #-0x70]!
0x01003292cc  fc6f01a9   stp      x28, x27, [sp, #0x10]
0x01003292d0  fa6702a9   stp      x26, x25, [sp, #0x20]
0x01003292d4  f85f03a9   stp      x24, x23, [sp, #0x30]
0x01003292d8  f65704a9   stp      x22, x21, [sp, #0x40]
0x01003292dc  f44f05a9   stp      x20, x19, [sp, #0x50]
0x01003292e0  fd7b06a9   stp      x29, x30, [sp, #0x60]
0x01003292e4  fd830191   add      x29, sp, #0x60
0x01003292e8  ff4306d1   sub      sp, sp, #0x190
0x01003292ec  e31300f9   str      x3, [sp, #0x20]
0x01003292f0  f80300aa   mov      x24, x0
0x01003292f4  e00302aa   mov      x0, x2
0x01003292f8  49970094   bl       #0x10034f01c   ; -> _objc_retain
0x01003292fc  f30300aa   mov      x19, x0
0x0100329300  a86302d1   sub      x8, x29, #0x98
0x0100329304  bfa336a9   stp      xzr, x8, [x29, #-0x98]
0x0100329308  490100d0   adrp     x9, #0x100353000
0x010032930c  206544fd   ldr      d0, [x9, #0x8c8]
0x0100329310  a08317fc   stur     d0, [x29, #-0x88]
0x0100329314  09610091   add      x9, x8, #0x18
0x0100329318  10000090   adrp     x16, #0x100329000
0x010032931c  10b22991   add      x16, x16, #0xa6c
0x0100329320  3001c1da   pacia    x16, x9
0x0100329324  b00318f8   stur     x16, [x29, #-0x80]
0x0100329328  08810091   add      x8, x8, #0x20
0x010032932c  f0e6ffb0   adrp     x16, #0x100006000
0x0100329330  10e21591   add      x16, x16, #0x578
0x0100329334  1001c1da   pacia    x16, x8
0x0100329338  b0ff38a9   stp      x16, xzr, [x29, #-0x78]
0x010032933c  a82303d1   sub      x8, x29, #0xc8
0x0100329340  bfa333a9   stp      xzr, x8, [x29, #-0xc8]
0x0100329344  a08314fc   stur     d0, [x29, #-0xb8]
0x0100329348  09610091   add      x9, x8, #0x18
0x010032934c  10000090   adrp     x16, #0x100329000
0x0100329350  10b22991   add      x16, x16, #0xa6c
0x0100329354  3001c1da   pacia    x16, x9
0x0100329358  b00315f8   stur     x16, [x29, #-0xb0]
0x010032935c  08810091   add      x8, x8, #0x20
0x0100329360  f0e6ffb0   adrp     x16, #0x100006000
0x0100329364  10e21591   add      x16, x16, #0x578
0x0100329368  1001c1da   pacia    x16, x8
0x010032936c  b0ff35a9   stp      x16, xzr, [x29, #-0xa8]
0x0100329370  e8e30391   add      x8, sp, #0xf8
0x0100329374  ffa30fa9   stp      xzr, x8, [sp, #0xf8]
0x0100329378  e08700fd   str      d0, [sp, #0x108]
0x010032937c  09610091   add      x9, x8, #0x18
0x0100329380  10000090   adrp     x16, #0x100329000
0x0100329384  10b22991   add      x16, x16, #0xa6c
0x0100329388  3001c1da   pacia    x16, x9
0x010032938c  f08b00f9   str      x16, [sp, #0x110]
0x0100329390  08810091   add      x8, x8, #0x20
0x0100329394  f0e6ffb0   adrp     x16, #0x100006000
0x0100329398  10e21591   add      x16, x16, #0x578
0x010032939c  1001c1da   pacia    x16, x8
0x01003293a0  f0ff11a9   stp      x16, xzr, [sp, #0x118]
0x01003293a4  e8630391   add      x8, sp, #0xd8
0x01003293a8  ffa30da9   stp      xzr, x8, [sp, #0xd8]
0x01003293ac  480100d0   adrp     x8, #0x100353000
0x01003293b0  00a147fd   ldr      d0, [x8, #0xf40]
0x01003293b4  e07700fd   str      d0, [sp, #0xe8]
0x01003293b8  fff300b9   str      wzr, [sp, #0xf0]
0x01003293bc  e00318aa   mov      x0, x24
0x01003293c0  e0a40094   bl       #0x100352740   ; -> _objc_msgSend$xpcQueue
0x01003293c4  fd031daa   mov      x29, x29
0x01003293c8  21970094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01003293cc  f40300aa   mov      x20, x0
0x01003293d0  2b960094   bl       #0x10034ec7c   ; -> _dispatch_assert_queue_not$V2
0x01003293d4  e00314aa   mov      x0, x20
0x01003293d8  0d970094   bl       #0x10034f00c   ; -> _objc_release
0x01003293dc  d31e00b4   cbz      x19, #0x1003297b4
0x01003293e0  a80600b0   adrp     x8, #0x1003fe000
0x01003293e4  00612e91   add      x0, x8, #0xb98
0x01003293e8  c9960094   bl       #0x10034ef0c   ; -> _objc_alloc
0x01003293ec  f50300aa   mov      x21, x0
0x01003293f0  e00318aa   mov      x0, x24
0x01003293f4  739b0094   bl       #0x1003501c0   ; -> _objc_msgSend$dark
0x01003293f8  fd031daa   mov      x29, x29
0x01003293fc  14970094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x0100329400  f40300aa   mov      x20, x0
0x0100329404  e00315aa   mov      x0, x21
0x0100329408  e20314aa   mov      x2, x20
0x010032940c  cd9d0094   bl       #0x100350b40   ; -> _objc_msgSend$initWithContext:
0x0100329410  f60300aa   mov      x22, x0
0x0100329414  e00314aa   mov      x0, x20
0x0100329418  fd960094   bl       #0x10034f00c   ; -> _objc_release
0x010032941c  961e00b4   cbz      x22, #0x1003297ec
0x0100329420  880600d0   adrp     x8, #0x1003fb000
0x0100329424  002140f9   ldr      x0, [x8, #0x40]
0x0100329428  1e9d0094   bl       #0x1003508a0   ; -> _objc_msgSend$getSharedInstance
0x010032942c  fd031daa   mov      x29, x29
0x0100329430  07970094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x0100329434  f70300aa   mov      x23, x0
0x0100329438  140600f0   adrp     x20, #0x1003ec000
0x010032943c  94a22f91   add      x20, x20, #0xbe8
0x0100329440  e20314aa   mov      x2, x20
0x0100329444  5f9a0094   bl       #0x10034fdc0   ; -> _objc_msgSend$copyAnswer:
0x0100329448  f50300aa   mov      x21, x0
0x010032944c  e00317aa   mov      x0, x23
0x0100329450  ef960094   bl       #0x10034f00c   ; -> _objc_release
0x0100329454  e00315aa   mov      x0, x21
0x0100329458  0a64f397   bl       #0x100002480   ; -> _isNSString
0x010032945c  fd031daa   mov      x29, x29
0x0100329460  fb960094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x0100329464  f70300aa   mov      x23, x0
0x0100329468  e9960094   bl       #0x10034f00c   ; -> _objc_release
0x010032946c  572500b4   cbz      x23, #0x100329914
0x0100329470  880600d0   adrp     x8, #0x1003fb000
0x0100329474  002541f9   ldr      x0, [x8, #0x248]
0x0100329478  b40357f8   ldur     x20, [x29, #-0x90]
0x010032947c  ff6b00f9   str      xzr, [sp, #0xd0]
0x0100329480  e5430391   add      x5, sp, #0xd0
0x0100329484  e20313aa   mov      x2, x19
0x0100329488  030080d2   mov      x3, #0
0x010032948c  040080d2   mov      x4, #0
0x0100329490  aca00094   bl       #0x100351740   ; -> _objc_msgSend$propertyListWithData:options:format:error:
0x0100329494  fd031daa   mov      x29, x29
0x0100329498  ed960094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x010032949c  f70300aa   mov      x23, x0
0x01003294a0  e16b40f9   ldr      x1, [sp, #0xd0]
0x01003294a4  80a20091   add      x0, x20, #0x28
0x01003294a8  f5960094   bl       #0x10034f07c   ; -> _objc_storeStrong
0x01003294ac  e00317aa   mov      x0, x23
0x01003294b0  16430094   bl       #0x10033a108   ; -> _isNSDictionary
0x01003294b4  fd031daa   mov      x29, x29
0x01003294b8  e5960094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01003294bc  f40300aa   mov      x20, x0
0x01003294c0  d3960094   bl       #0x10034f00c   ; -> _objc_release
0x01003294c4  742500b4   cbz      x20, #0x100329970
0x01003294c8  530dff97   bl       #0x1002eca14   ; -> _is_internal_build
0x01003294cc  e0010034   cbz      w0, #0x100329508
0x01003294d0  e00317aa   mov      x0, x23
0x01003294d4  9e430094   bl       #0x10033a34c   ; -> _dictionary_to_xml
0x01003294d8  fd031daa   mov      x29, x29
0x01003294dc  dc960094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01003294e0  f40300aa   mov      x20, x0
0x01003294e4  a00400f0   adrp     x0, #0x1003c0000
0x01003294e8  00340391   add      x0, x0, #0xcd
0x01003294ec  f40300f9   str      x20, [sp]
0x01003294f0  620600d0   adrp     x2, #0x1003f7000
0x01003294f4  42a00c91   add      x2, x2, #0x328
0x01003294f8  01008052   mov      w1, #0
0x01003294fc  7cb9fe97   bl       #0x1002d7aec   ; -> _maLog
0x0100329500  e00314aa   mov      x0, x20
0x0100329504  c2960094   bl       #0x10034f00c   ; -> _objc_release
0x0100329508  48050090   adrp     x8, #0x1003d1000
0x010032950c  08412e91   add      x8, x8, #0xb90
0x0100329510  020140f9   ldr      x2, [x8]
0x0100329514  e00317aa   mov      x0, x23
0x0100329518  22a00094   bl       #0x1003515a0   ; -> _objc_msgSend$objectForKeyedSubscript:
