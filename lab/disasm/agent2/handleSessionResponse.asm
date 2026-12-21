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
0x01003292f8  49970094   bl       #0x10034f01c  ; -> _objc_retain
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
0x01003293c0  e0a40094   bl       #0x100352740  ; -> _objc_msgSend$xpcQueue
0x01003293c4  fd031daa   mov      x29, x29
0x01003293c8  21970094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x01003293cc  f40300aa   mov      x20, x0
0x01003293d0  2b960094   bl       #0x10034ec7c  ; -> _dispatch_assert_queue_not$V2
0x01003293d4  e00314aa   mov      x0, x20
0x01003293d8  0d970094   bl       #0x10034f00c  ; -> _objc_release
0x01003293dc  d31e00b4   cbz      x19, #0x1003297b4
0x01003293e0  a80600b0   adrp     x8, #0x1003fe000
0x01003293e4  00612e91   add      x0, x8, #0xb98
0x01003293e8  c9960094   bl       #0x10034ef0c  ; -> _objc_alloc
0x01003293ec  f50300aa   mov      x21, x0
0x01003293f0  e00318aa   mov      x0, x24
0x01003293f4  739b0094   bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x01003293f8  fd031daa   mov      x29, x29
0x01003293fc  14970094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329400  f40300aa   mov      x20, x0
0x0100329404  e00315aa   mov      x0, x21
0x0100329408  e20314aa   mov      x2, x20
0x010032940c  cd9d0094   bl       #0x100350b40  ; -> _objc_msgSend$initWithContext:
0x0100329410  f60300aa   mov      x22, x0
0x0100329414  e00314aa   mov      x0, x20
0x0100329418  fd960094   bl       #0x10034f00c  ; -> _objc_release
0x010032941c  961e00b4   cbz      x22, #0x1003297ec
0x0100329420  880600d0   adrp     x8, #0x1003fb000
0x0100329424  002140f9   ldr      x0, [x8, #0x40]
0x0100329428  1e9d0094   bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x010032942c  fd031daa   mov      x29, x29
0x0100329430  07970094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329434  f70300aa   mov      x23, x0
0x0100329438  140600f0   adrp     x20, #0x1003ec000
0x010032943c  94a22f91   add      x20, x20, #0xbe8  ; CFSTR 'BuildVersion'
0x0100329440  e20314aa   mov      x2, x20
0x0100329444  5f9a0094   bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x0100329448  f50300aa   mov      x21, x0
0x010032944c  e00317aa   mov      x0, x23
0x0100329450  ef960094   bl       #0x10034f00c  ; -> _objc_release
0x0100329454  e00315aa   mov      x0, x21
0x0100329458  0a64f397   bl       #0x100002480
0x010032945c  fd031daa   mov      x29, x29
0x0100329460  fb960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329464  f70300aa   mov      x23, x0
0x0100329468  e9960094   bl       #0x10034f00c  ; -> _objc_release
0x010032946c  572500b4   cbz      x23, #0x100329914
0x0100329470  880600d0   adrp     x8, #0x1003fb000
0x0100329474  002541f9   ldr      x0, [x8, #0x248]
0x0100329478  b40357f8   ldur     x20, [x29, #-0x90]
0x010032947c  ff6b00f9   str      xzr, [sp, #0xd0]
0x0100329480  e5430391   add      x5, sp, #0xd0
0x0100329484  e20313aa   mov      x2, x19
0x0100329488  030080d2   mov      x3, #0
0x010032948c  040080d2   mov      x4, #0
0x0100329490  aca00094   bl       #0x100351740  ; -> _objc_msgSend$propertyListWithData:options:format:error:
0x0100329494  fd031daa   mov      x29, x29
0x0100329498  ed960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x010032949c  f70300aa   mov      x23, x0
0x01003294a0  e16b40f9   ldr      x1, [sp, #0xd0]
0x01003294a4  80a20091   add      x0, x20, #0x28
0x01003294a8  f5960094   bl       #0x10034f07c  ; -> _objc_storeStrong
0x01003294ac  e00317aa   mov      x0, x23
0x01003294b0  16430094   bl       #0x10033a108
0x01003294b4  fd031daa   mov      x29, x29
0x01003294b8  e5960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x01003294bc  f40300aa   mov      x20, x0
0x01003294c0  d3960094   bl       #0x10034f00c  ; -> _objc_release
0x01003294c4  742500b4   cbz      x20, #0x100329970
0x01003294c8  530dff97   bl       #0x1002eca14
0x01003294cc  e0010034   cbz      w0, #0x100329508
0x01003294d0  e00317aa   mov      x0, x23
0x01003294d4  9e430094   bl       #0x10033a34c
0x01003294d8  fd031daa   mov      x29, x29
0x01003294dc  dc960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x01003294e0  f40300aa   mov      x20, x0
0x01003294e4  a00400f0   adrp     x0, #0x1003c0000
0x01003294e8  00340391   add      x0, x0, #0xcd  ; cstr '-[MobileActivationDaemon handleSessionResponse:withError:]'
0x01003294ec  f40300f9   str      x20, [sp]
0x01003294f0  620600d0   adrp     x2, #0x1003f7000
0x01003294f4  42a00c91   add      x2, x2, #0x328  ; CFSTR 'Session message:\n%@'
0x01003294f8  01008052   mov      w1, #0
0x01003294fc  7cb9fe97   bl       #0x1002d7aec
0x0100329500  e00314aa   mov      x0, x20
0x0100329504  c2960094   bl       #0x10034f00c  ; -> _objc_release
0x0100329508  48050090   adrp     x8, #0x1003d1000
0x010032950c  08412e91   add      x8, x8, #0xb90
0x0100329510  020140f9   ldr      x2, [x8]
0x0100329514  e00317aa   mov      x0, x23
0x0100329518  22a00094   bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x010032951c  fd031daa   mov      x29, x29
0x0100329520  cb960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329524  fa0300aa   mov      x26, x0
0x0100329528  48050090   adrp     x8, #0x1003d1000
0x010032952c  08e12d91   add      x8, x8, #0xb78
0x0100329530  020140f9   ldr      x2, [x8]
0x0100329534  e00317aa   mov      x0, x23
0x0100329538  1aa00094   bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x010032953c  fd031daa   mov      x29, x29
0x0100329540  c3960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329544  f90300aa   mov      x25, x0
0x0100329548  48050090   adrp     x8, #0x1003d1000
0x010032954c  08612e91   add      x8, x8, #0xb98
0x0100329550  020140f9   ldr      x2, [x8]
0x0100329554  e00317aa   mov      x0, x23
0x0100329558  12a00094   bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x010032955c  fd031daa   mov      x29, x29
0x0100329560  bb960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329564  fb0300aa   mov      x27, x0
0x0100329568  48050090   adrp     x8, #0x1003d1000
0x010032956c  08812e91   add      x8, x8, #0xba0
0x0100329570  020140f9   ldr      x2, [x8]
0x0100329574  e00317aa   mov      x0, x23
0x0100329578  0aa00094   bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x010032957c  fd031daa   mov      x29, x29
0x0100329580  b3960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329584  a90354f8   ldur     x9, [x29, #-0xc0]
0x0100329588  281540f9   ldr      x8, [x9, #0x28]
0x010032958c  201500f9   str      x0, [x9, #0x28]
0x0100329590  e00308aa   mov      x0, x8
0x0100329594  9e960094   bl       #0x10034f00c  ; -> _objc_release
0x0100329598  e0031aaa   mov      x0, x26
0x010032959c  15430094   bl       #0x10033a1f0
0x01003295a0  fd031daa   mov      x29, x29
0x01003295a4  aa960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x01003295a8  fc0300aa   mov      x28, x0
0x01003295ac  a02100b4   cbz      x0, #0x1003299e0
0x01003295b0  e00319aa   mov      x0, x25
0x01003295b4  0f430094   bl       #0x10033a1f0
0x01003295b8  fd031daa   mov      x29, x29
0x01003295bc  a4960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x01003295c0  f40300aa   mov      x20, x0
0x01003295c4  a02000b4   cbz      x0, #0x1003299d8
0x01003295c8  e0031baa   mov      x0, x27
0x01003295cc  09430094   bl       #0x10033a1f0
0x01003295d0  fd031daa   mov      x29, x29
0x01003295d4  9e960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x01003295d8  c01f00b4   cbz      x0, #0x1003299d0
0x01003295dc  a80354f8   ldur     x8, [x29, #-0xc0]
0x01003295e0  e00f00f9   str      x0, [sp, #0x18]
0x01003295e4  001540f9   ldr      x0, [x8, #0x28]
0x01003295e8  02430094   bl       #0x10033a1f0
0x01003295ec  fd031daa   mov      x29, x29
0x01003295f0  97960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x01003295f4  e00b00f9   str      x0, [sp, #0x10]
0x01003295f8  85960094   bl       #0x10034f00c  ; -> _objc_release
0x01003295fc  e00f40f9   ldr      x0, [sp, #0x18]
0x0100329600  83960094   bl       #0x10034f00c  ; -> _objc_release
0x0100329604  e00314aa   mov      x0, x20
0x0100329608  81960094   bl       #0x10034f00c  ; -> _objc_release
0x010032960c  e0031caa   mov      x0, x28
0x0100329610  7f960094   bl       #0x10034f00c  ; -> _objc_release
0x0100329614  e80b40f9   ldr      x8, [sp, #0x10]
0x0100329618  481e00b4   cbz      x8, #0x1003299e0
0x010032961c  e00318aa   mov      x0, x24
0x0100329620  48a40094   bl       #0x100352740  ; -> _objc_msgSend$xpcQueue
0x0100329624  fd031daa   mov      x29, x29
0x0100329628  89960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x010032962c  fc0300aa   mov      x28, x0
0x0100329630  e8c30191   add      x8, sp, #0x70
0x0100329634  900600d0   adrp     x16, #0x1003fb000
0x0100329638  104e42f9   ldr      x16, [x16, #0x498]
0x010032963c  f10308aa   mov      x17, x8
0x0100329640  315cedf2   movk     x17, #0x6ae1, lsl #48
0x0100329644  300ac1da   pacda    x16, x17
0x0100329648  f03b00f9   str      x16, [sp, #0x70]
0x010032964c  490100d0   adrp     x9, #0x100353000
0x0100329650  285144fd   ldr      d8, [x9, #0x8a0]
0x0100329654  e83f00fd   str      d8, [sp, #0x78]
0x0100329658  08410091   add      x8, x8, #0x10
0x010032965c  10000090   adrp     x16, #0x100329000
0x0100329660  10f22991   add      x16, x16, #0xa7c
0x0100329664  1001c1da   pacia    x16, x8
0x0100329668  480500b0   adrp     x8, #0x1003d2000
0x010032966c  08610891   add      x8, x8, #0x218
0x0100329670  f02308a9   stp      x16, x8, [sp, #0x80]
0x0100329674  e8e30391   add      x8, sp, #0xf8
0x0100329678  a92303d1   sub      x9, x29, #0xc8
0x010032967c  e8270ba9   stp      x8, x9, [sp, #0xb0]
0x0100329680  a86302d1   sub      x8, x29, #0x98
0x0100329684  e86300f9   str      x8, [sp, #0xc0]
0x0100329688  e00316aa   mov      x0, x22
0x010032968c  64960094   bl       #0x10034f01c  ; -> _objc_retain
0x0100329690  f60300aa   mov      x22, x0
0x0100329694  e04b00f9   str      x0, [sp, #0x90]
0x0100329698  e0031baa   mov      x0, x27
0x010032969c  60960094   bl       #0x10034f01c  ; -> _objc_retain
0x01003296a0  fb0300aa   mov      x27, x0
0x01003296a4  e0e309a9   stp      x0, x24, [sp, #0x98]
0x01003296a8  e8630391   add      x8, sp, #0xd8
0x01003296ac  e86700f9   str      x8, [sp, #0xc8]
0x01003296b0  e00315aa   mov      x0, x21
0x01003296b4  5a960094   bl       #0x10034f01c  ; -> _objc_retain
0x01003296b8  f50300aa   mov      x21, x0
0x01003296bc  e05700f9   str      x0, [sp, #0xa8]
0x01003296c0  e1c30191   add      x1, sp, #0x70
0x01003296c4  e0031caa   mov      x0, x28
0x01003296c8  a1950094   bl       #0x10034ed4c  ; -> _dispatch_sync
0x01003296cc  e0031caa   mov      x0, x28
0x01003296d0  4f960094   bl       #0x10034f00c  ; -> _objc_release
0x01003296d4  e05740f9   ldr      x0, [sp, #0xa8]
0x01003296d8  4d960094   bl       #0x10034f00c  ; -> _objc_release
0x01003296dc  e04f40f9   ldr      x0, [sp, #0x98]
0x01003296e0  4b960094   bl       #0x10034f00c  ; -> _objc_release
0x01003296e4  e04b40f9   ldr      x0, [sp, #0x90]
0x01003296e8  49960094   bl       #0x10034f00c  ; -> _objc_release
0x01003296ec  a80357f8   ldur     x8, [x29, #-0x90]
0x01003296f0  081540f9   ldr      x8, [x8, #0x28]
0x01003296f4  a81900b5   cbnz     x8, #0x100329a28
0x01003296f8  e00318aa   mov      x0, x24
0x01003296fc  d9a00094   bl       #0x100351a60  ; -> _objc_msgSend$sessionQueue
0x0100329700  fd031daa   mov      x29, x29
0x0100329704  52960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329708  fc0300aa   mov      x28, x0
0x010032970c  e8a30091   add      x8, sp, #0x28
0x0100329710  900600d0   adrp     x16, #0x1003fb000
0x0100329714  104e42f9   ldr      x16, [x16, #0x498]
0x0100329718  f10308aa   mov      x17, x8
0x010032971c  315cedf2   movk     x17, #0x6ae1, lsl #48
0x0100329720  300ac1da   pacda    x16, x17
0x0100329724  f01700f9   str      x16, [sp, #0x28]
0x0100329728  e81b00fd   str      d8, [sp, #0x30]
0x010032972c  08410091   add      x8, x8, #0x10
0x0100329730  10000090   adrp     x16, #0x100329000
0x0100329734  10123391   add      x16, x16, #0xcc4
0x0100329738  1001c1da   pacia    x16, x8
0x010032973c  480500b0   adrp     x8, #0x1003d2000
0x0100329740  08210991   add      x8, x8, #0x248
0x0100329744  f0a303a9   stp      x16, x8, [sp, #0x38]
0x0100329748  a86302d1   sub      x8, x29, #0x98
0x010032974c  f82700f9   str      x24, [sp, #0x48]
0x0100329750  e83300f9   str      x8, [sp, #0x60]
0x0100329754  e8630391   add      x8, sp, #0xd8
0x0100329758  e83700f9   str      x8, [sp, #0x68]
0x010032975c  e0031aaa   mov      x0, x26
0x0100329760  2f960094   bl       #0x10034f01c  ; -> _objc_retain
0x0100329764  fa0300aa   mov      x26, x0
0x0100329768  e02b00f9   str      x0, [sp, #0x50]
0x010032976c  e00319aa   mov      x0, x25
0x0100329770  2b960094   bl       #0x10034f01c  ; -> _objc_retain
0x0100329774  f90300aa   mov      x25, x0
0x0100329778  e02f00f9   str      x0, [sp, #0x58]
0x010032977c  e1a30091   add      x1, sp, #0x28
0x0100329780  e0031caa   mov      x0, x28
0x0100329784  72950094   bl       #0x10034ed4c  ; -> _dispatch_sync
0x0100329788  e0031caa   mov      x0, x28
0x010032978c  20960094   bl       #0x10034f00c  ; -> _objc_release
0x0100329790  e02f40f9   ldr      x0, [sp, #0x58]
0x0100329794  1e960094   bl       #0x10034f00c  ; -> _objc_release
0x0100329798  e02b40f9   ldr      x0, [sp, #0x50]
0x010032979c  1c960094   bl       #0x10034f00c  ; -> _objc_release
0x01003297a0  a80357f8   ldur     x8, [x29, #-0x90]
0x01003297a4  081540f9   ldr      x8, [x8, #0x28]
0x01003297a8  1f0100f1   cmp      x8, #0
0x01003297ac  f8179f1a   cset     w24, eq
0x01003297b0  28000014   b        #0x100329850
0x01003297b4  48050090   adrp     x8, #0x1003d1000
0x01003297b8  08810491   add      x8, x8, #0x120
0x01003297bc  020140f9   ldr      x2, [x8]
0x01003297c0  a00400f0   adrp     x0, #0x1003c0000
0x01003297c4  00340391   add      x0, x0, #0xcd  ; cstr '-[MobileActivationDaemon handleSessionResponse:withError:]'
0x01003297c8  050600f0   adrp     x5, #0x1003ec000
0x01003297cc  a5201891   add      x5, x5, #0x608  ; CFSTR 'Invalid input.'
0x01003297d0  612b8052   mov      w1, #0x15b
0x01003297d4  23008092   mov      x3, #-2
0x01003297d8  040080d2   mov      x4, #0
0x01003297dc  07e1ff97   bl       #0x100321bf8
0x01003297e0  fd031daa   mov      x29, x29
0x01003297e4  1a960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x01003297e8  0e000014   b        #0x100329820
0x01003297ec  48050090   adrp     x8, #0x1003d1000
0x01003297f0  08810491   add      x8, x8, #0x120
0x01003297f4  020140f9   ldr      x2, [x8]
0x01003297f8  a00400f0   adrp     x0, #0x1003c0000
0x01003297fc  00340391   add      x0, x0, #0xcd  ; cstr '-[MobileActivationDaemon handleSessionResponse:withError:]'
0x0100329800  250600d0   adrp     x5, #0x1003ef000
0x0100329804  a5202e91   add      x5, x5, #0xb88  ; CFSTR 'Failed to create collection interface.'
0x0100329808  212c8052   mov      w1, #0x161
0x010032980c  03008092   mov      x3, #-1
0x0100329810  040080d2   mov      x4, #0
0x0100329814  f9e0ff97   bl       #0x100321bf8
0x0100329818  fd031daa   mov      x29, x29
0x010032981c  0c960094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329820  a90357f8   ldur     x9, [x29, #-0x90]
0x0100329824  281540f9   ldr      x8, [x9, #0x28]
0x0100329828  201500f9   str      x0, [x9, #0x28]
0x010032982c  e00308aa   mov      x0, x8
0x0100329830  f7950094   bl       #0x10034f00c  ; -> _objc_release
0x0100329834  190080d2   mov      x25, #0
0x0100329838  1b0080d2   mov      x27, #0
0x010032983c  150080d2   mov      x21, #0
0x0100329840  18008052   mov      w24, #0
0x0100329844  160080d2   mov      x22, #0
0x0100329848  1a0080d2   mov      x26, #0
0x010032984c  170080d2   mov      x23, #0
0x0100329850  f41340f9   ldr      x20, [sp, #0x20]
0x0100329854  d40000b4   cbz      x20, #0x10032986c
0x0100329858  b8000037   tbnz     w24, #0, #0x10032986c
0x010032985c  a80357f8   ldur     x8, [x29, #-0x90]
0x0100329860  001540f9   ldr      x0, [x8, #0x28]
0x0100329864  f2950094   bl       #0x10034f02c  ; -> _objc_retainAutorelease
0x0100329868  800200f9   str      x0, [x20]
0x010032986c  e00316aa   mov      x0, x22
0x0100329870  e7950094   bl       #0x10034f00c  ; -> _objc_release
0x0100329874  e0630391   add      x0, sp, #0xd8
0x0100329878  01018052   mov      w1, #8
0x010032987c  b8930094   bl       #0x10034e75c  ; -> __Block_object_dispose
0x0100329880  e0e30391   add      x0, sp, #0xf8
0x0100329884  01018052   mov      w1, #8
0x0100329888  b5930094   bl       #0x10034e75c  ; -> __Block_object_dispose
0x010032988c  e09340f9   ldr      x0, [sp, #0x120]
0x0100329890  df950094   bl       #0x10034f00c  ; -> _objc_release
0x0100329894  a02303d1   sub      x0, x29, #0xc8
0x0100329898  01018052   mov      w1, #8
0x010032989c  b0930094   bl       #0x10034e75c  ; -> __Block_object_dispose
0x01003298a0  a00356f8   ldur     x0, [x29, #-0xa0]
0x01003298a4  da950094   bl       #0x10034f00c  ; -> _objc_release
0x01003298a8  e00315aa   mov      x0, x21
0x01003298ac  d8950094   bl       #0x10034f00c  ; -> _objc_release
0x01003298b0  a06302d1   sub      x0, x29, #0x98
0x01003298b4  01018052   mov      w1, #8
0x01003298b8  a9930094   bl       #0x10034e75c  ; -> __Block_object_dispose
0x01003298bc  a00359f8   ldur     x0, [x29, #-0x70]
0x01003298c0  d3950094   bl       #0x10034f00c  ; -> _objc_release
0x01003298c4  e0031baa   mov      x0, x27
0x01003298c8  d1950094   bl       #0x10034f00c  ; -> _objc_release
0x01003298cc  e00319aa   mov      x0, x25
0x01003298d0  cf950094   bl       #0x10034f00c  ; -> _objc_release
0x01003298d4  e0031aaa   mov      x0, x26
0x01003298d8  cd950094   bl       #0x10034f00c  ; -> _objc_release
0x01003298dc  e00317aa   mov      x0, x23
0x01003298e0  cb950094   bl       #0x10034f00c  ; -> _objc_release
0x01003298e4  e00313aa   mov      x0, x19
0x01003298e8  c9950094   bl       #0x10034f00c  ; -> _objc_release
0x01003298ec  e00318aa   mov      x0, x24
0x01003298f0  ff430691   add      sp, sp, #0x190
0x01003298f4  fd7b46a9   ldp      x29, x30, [sp, #0x60]
0x01003298f8  f44f45a9   ldp      x20, x19, [sp, #0x50]
0x01003298fc  f65744a9   ldp      x22, x21, [sp, #0x40]
0x0100329900  f85f43a9   ldp      x24, x23, [sp, #0x30]
0x0100329904  fa6742a9   ldp      x26, x25, [sp, #0x20]
0x0100329908  fc6f41a9   ldp      x28, x27, [sp, #0x10]
0x010032990c  e923c76c   ldp      d9, d8, [sp], #0x70
0x0100329910  ff0f5fd6   retab    
0x0100329914  48050090   adrp     x8, #0x1003d1000
0x0100329918  08810491   add      x8, x8, #0x120
0x010032991c  020140f9   ldr      x2, [x8]
0x0100329920  f40300f9   str      x20, [sp]
0x0100329924  a00400f0   adrp     x0, #0x1003c0000
0x0100329928  00340391   add      x0, x0, #0xcd  ; cstr '-[MobileActivationDaemon handleSessionResponse:withError:]'
0x010032992c  250600d0   adrp     x5, #0x1003ef000
0x0100329930  a5202a91   add      x5, x5, #0xa88  ; CFSTR 'Failed to retrieve %@.'
0x0100329934  e12c8052   mov      w1, #0x167
0x0100329938  03008092   mov      x3, #-1
0x010032993c  040080d2   mov      x4, #0
0x0100329940  aee0ff97   bl       #0x100321bf8
0x0100329944  fd031daa   mov      x29, x29
0x0100329948  c1950094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x010032994c  a90357f8   ldur     x9, [x29, #-0x90]
0x0100329950  281540f9   ldr      x8, [x9, #0x28]
0x0100329954  201500f9   str      x0, [x9, #0x28]
0x0100329958  e00308aa   mov      x0, x8
0x010032995c  ac950094   bl       #0x10034f00c  ; -> _objc_release
0x0100329960  190080d2   mov      x25, #0
0x0100329964  1b0080d2   mov      x27, #0
0x0100329968  18008052   mov      w24, #0
0x010032996c  b7ffff17   b        #0x100329848
0x0100329970  48050090   adrp     x8, #0x1003d1000
0x0100329974  08810491   add      x8, x8, #0x120
0x0100329978  020140f9   ldr      x2, [x8]
0x010032997c  a80357f8   ldur     x8, [x29, #-0x90]
0x0100329980  041540f9   ldr      x4, [x8, #0x28]
0x0100329984  a00400f0   adrp     x0, #0x1003c0000
0x0100329988  00340391   add      x0, x0, #0xcd  ; cstr '-[MobileActivationDaemon handleSessionResponse:withError:]'
0x010032998c  650600d0   adrp     x5, #0x1003f7000
0x0100329990  a5200c91   add      x5, x5, #0x308  ; CFSTR 'Failed to decode session data.'
0x0100329994  012e8052   mov      w1, #0x170
0x0100329998  03008092   mov      x3, #-1
0x010032999c  97e0ff97   bl       #0x100321bf8
0x01003299a0  fd031daa   mov      x29, x29
0x01003299a4  aa950094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x01003299a8  a90357f8   ldur     x9, [x29, #-0x90]
0x01003299ac  281540f9   ldr      x8, [x9, #0x28]
0x01003299b0  201500f9   str      x0, [x9, #0x28]
0x01003299b4  e00308aa   mov      x0, x8
0x01003299b8  95950094   bl       #0x10034f00c  ; -> _objc_release
0x01003299bc  190080d2   mov      x25, #0
0x01003299c0  1b0080d2   mov      x27, #0
0x01003299c4  18008052   mov      w24, #0
0x01003299c8  1a0080d2   mov      x26, #0
0x01003299cc  a1ffff17   b        #0x100329850
0x01003299d0  e00314aa   mov      x0, x20
0x01003299d4  8e950094   bl       #0x10034f00c  ; -> _objc_release
0x01003299d8  e0031caa   mov      x0, x28
0x01003299dc  8c950094   bl       #0x10034f00c  ; -> _objc_release
0x01003299e0  48050090   adrp     x8, #0x1003d1000
0x01003299e4  08810491   add      x8, x8, #0x120
0x01003299e8  020140f9   ldr      x2, [x8]
0x01003299ec  a00400f0   adrp     x0, #0x1003c0000
0x01003299f0  00340391   add      x0, x0, #0xcd  ; cstr '-[MobileActivationDaemon handleSessionResponse:withError:]'
0x01003299f4  650600d0   adrp     x5, #0x1003f7000
0x01003299f8  a5200d91   add      x5, x5, #0x348  ; CFSTR 'Invalid session response.'
0x01003299fc  c12f8052   mov      w1, #0x17e
0x0100329a00  03008092   mov      x3, #-1
0x0100329a04  040080d2   mov      x4, #0
0x0100329a08  7ce0ff97   bl       #0x100321bf8
0x0100329a0c  fd031daa   mov      x29, x29
0x0100329a10  8f950094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329a14  a90357f8   ldur     x9, [x29, #-0x90]
0x0100329a18  281540f9   ldr      x8, [x9, #0x28]
0x0100329a1c  201500f9   str      x0, [x9, #0x28]
0x0100329a20  e00308aa   mov      x0, x8
0x0100329a24  7a950094   bl       #0x10034f00c  ; -> _objc_release
0x0100329a28  18008052   mov      w24, #0
0x0100329a2c  89ffff17   b        #0x100329850
0x0100329a30  f30300aa   mov      x19, x0
0x0100329a34  e0630391   add      x0, sp, #0xd8
0x0100329a38  01018052   mov      w1, #8
0x0100329a3c  48930094   bl       #0x10034e75c  ; -> __Block_object_dispose
0x0100329a40  e0e30391   add      x0, sp, #0xf8
0x0100329a44  01018052   mov      w1, #8
0x0100329a48  45930094   bl       #0x10034e75c  ; -> __Block_object_dispose
0x0100329a4c  a02303d1   sub      x0, x29, #0xc8
0x0100329a50  01018052   mov      w1, #8
0x0100329a54  42930094   bl       #0x10034e75c  ; -> __Block_object_dispose
0x0100329a58  a06302d1   sub      x0, x29, #0x98
0x0100329a5c  01018052   mov      w1, #8
0x0100329a60  3f930094   bl       #0x10034e75c  ; -> __Block_object_dispose
0x0100329a64  e00313aa   mov      x0, x19
0x0100329a68  59930094   bl       #0x10034e7cc  ; -> __Unwind_Resume
0x0100329a6c  281440f9   ldr      x8, [x1, #0x28]
0x0100329a70  081400f9   str      x8, [x0, #0x28]
0x0100329a74  3f1400f9   str      xzr, [x1, #0x28]
0x0100329a78  c0035fd6   ret      
0x0100329a7c  7f2303d5   pacibsp  
0x0100329a80  ff0301d1   sub      sp, sp, #0x40
0x0100329a84  f65701a9   stp      x22, x21, [sp, #0x10]
0x0100329a88  f44f02a9   stp      x20, x19, [sp, #0x20]
0x0100329a8c  fd7b03a9   stp      x29, x30, [sp, #0x30]
0x0100329a90  fdc30091   add      x29, sp, #0x30
0x0100329a94  f30300aa   mov      x19, x0
0x0100329a98  082440f9   ldr      x8, [x0, #0x48]  ; cstr ':]'
0x0100329a9c  080540f9   ldr      x8, [x8, #8]
0x0100329aa0  001540f9   ldr      x0, [x8, #0x28]
0x0100329aa4  020080d2   mov      x2, #0
0x0100329aa8  fe970094   bl       #0x10034faa0  ; -> _objc_msgSend$base64EncodedStringWithOptions:
0x0100329aac  fd031daa   mov      x29, x29
0x0100329ab0  67950094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329ab4  682240f9   ldr      x8, [x19, #0x40]
0x0100329ab8  090540f9   ldr      x9, [x8, #8]
0x0100329abc  281540f9   ldr      x8, [x9, #0x28]
0x0100329ac0  201500f9   str      x0, [x9, #0x28]
0x0100329ac4  e00308aa   mov      x0, x8
0x0100329ac8  51950094   bl       #0x10034f00c  ; -> _objc_release
0x0100329acc  682240f9   ldr      x8, [x19, #0x40]
0x0100329ad0  080540f9   ldr      x8, [x8, #8]
0x0100329ad4  081540f9   ldr      x8, [x8, #0x28]
0x0100329ad8  880500b4   cbz      x8, #0x100329b88
0x0100329adc  600a42a9   ldp      x0, x2, [x19, #0x20]
0x0100329ae0  682a40f9   ldr      x8, [x19, #0x50]
0x0100329ae4  140540f9   ldr      x20, [x8, #8]
0x0100329ae8  888e42f8   ldr      x8, [x20, #0x28]!
0x0100329aec  e80700f9   str      x8, [sp, #8]
0x0100329af0  e3230091   add      x3, sp, #8
0x0100329af4  039f0094   bl       #0x100351700  ; -> _objc_msgSend$processSUInfo:withError:
0x0100329af8  f50300aa   mov      x21, x0
0x0100329afc  e10740f9   ldr      x1, [sp, #8]
0x0100329b00  e00314aa   mov      x0, x20
0x0100329b04  5e950094   bl       #0x10034f07c  ; -> _objc_storeStrong
0x0100329b08  601a40f9   ldr      x0, [x19, #0x30]
0x0100329b0c  ad990094   bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x0100329b10  fd031daa   mov      x29, x29
0x0100329b14  4e950094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329b18  f40300aa   mov      x20, x0
0x0100329b1c  48050090   adrp     x8, #0x1003d1000
0x0100329b20  08c11e91   add      x8, x8, #0x7b0
0x0100329b24  020140f9   ldr      x2, [x8]
0x0100329b28  f5060036   tbz      w21, #0, #0x100329c04
0x0100329b2c  682240f9   ldr      x8, [x19, #0x40]
0x0100329b30  080540f9   ldr      x8, [x8, #8]
0x0100329b34  031540f9   ldr      x3, [x8, #0x28]
0x0100329b38  e00314aa   mov      x0, x20
0x0100329b3c  010080d2   mov      x1, #0
0x0100329b40  24008052   mov      w4, #1
0x0100329b44  11dffe97   bl       #0x1002e1788
0x0100329b48  e00314aa   mov      x0, x20
0x0100329b4c  30950094   bl       #0x10034f00c  ; -> _objc_release
0x0100329b50  601a40f9   ldr      x0, [x19, #0x30]
0x0100329b54  9b990094   bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x0100329b58  fd031daa   mov      x29, x29
0x0100329b5c  3c950094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329b60  f40300aa   mov      x20, x0
0x0100329b64  48050090   adrp     x8, #0x1003d1000
0x0100329b68  08211f91   add      x8, x8, #0x7c8
0x0100329b6c  020140f9   ldr      x2, [x8]
0x0100329b70  631e40f9   ldr      x3, [x19, #0x38]
0x0100329b74  010080d2   mov      x1, #0
0x0100329b78  24008052   mov      w4, #1
0x0100329b7c  03dffe97   bl       #0x1002e1788
0x0100329b80  e00314aa   mov      x0, x20
0x0100329b84  4a000014   b        #0x100329cac
0x0100329b88  48050090   adrp     x8, #0x1003d1000
0x0100329b8c  08810491   add      x8, x8, #0x120
0x0100329b90  020140f9   ldr      x2, [x8]
0x0100329b94  682640f9   ldr      x8, [x19, #0x48]
0x0100329b98  080540f9   ldr      x8, [x8, #8]
0x0100329b9c  081540f9   ldr      x8, [x8, #0x28]
0x0100329ba0  e80300f9   str      x8, [sp]
0x0100329ba4  a00400f0   adrp     x0, #0x1003c0000
0x0100329ba8  00540591   add      x0, x0, #0x155  ; cstr '-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke'
0x0100329bac  650600d0   adrp     x5, #0x1003f7000
0x0100329bb0  a5a00d91   add      x5, x5, #0x368  ; CFSTR 'Failed to decode PCRT receipt (%@).'
0x0100329bb4  01318052   mov      w1, #0x188
0x0100329bb8  03008092   mov      x3, #-1
0x0100329bbc  040080d2   mov      x4, #0
0x0100329bc0  0ee0ff97   bl       #0x100321bf8
0x0100329bc4  fd031daa   mov      x29, x29
0x0100329bc8  21950094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329bcc  682a40f9   ldr      x8, [x19, #0x50]
0x0100329bd0  090540f9   ldr      x9, [x8, #8]
0x0100329bd4  281540f9   ldr      x8, [x9, #0x28]
0x0100329bd8  201500f9   str      x0, [x9, #0x28]
0x0100329bdc  e00308aa   mov      x0, x8
0x0100329be0  fd7b43a9   ldp      x29, x30, [sp, #0x30]
0x0100329be4  f44f42a9   ldp      x20, x19, [sp, #0x20]
0x0100329be8  f65741a9   ldp      x22, x21, [sp, #0x10]
0x0100329bec  ff030191   add      sp, sp, #0x40
0x0100329bf0  ff2303d5   autibsp  
0x0100329bf4  d0071eca   eor      x16, x30, x30, lsl #1
0x0100329bf8  5000f0b6   tbz      x16, #0x3e, #0x100329c00
0x0100329bfc  208e38d4   brk      #0xc471
0x0100329c00  03950014   b        #0x10034f00c  ; -> _objc_release
0x0100329c04  e00314aa   mov      x0, x20
0x0100329c08  010080d2   mov      x1, #0
0x0100329c0c  5be0fe97   bl       #0x1002e1d78
0x0100329c10  e00314aa   mov      x0, x20
0x0100329c14  fe940094   bl       #0x10034f00c  ; -> _objc_release
0x0100329c18  601a40f9   ldr      x0, [x19, #0x30]
0x0100329c1c  69990094   bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x0100329c20  fd031daa   mov      x29, x29
0x0100329c24  0a950094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329c28  f40300aa   mov      x20, x0
0x0100329c2c  682e40f9   ldr      x8, [x19, #0x58]
0x0100329c30  080540f9   ldr      x8, [x8, #8]
0x0100329c34  021980b9   ldrsw    x2, [x8, #0x18]
0x0100329c38  b50400f0   adrp     x21, #0x1003c0000
0x0100329c3c  b5560591   add      x21, x21, #0x155  ; cstr '-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke'
0x0100329c40  01018052   mov      w1, #8
0x0100329c44  e30315aa   mov      x3, x21
0x0100329c48  04328052   mov      w4, #0x190
0x0100329c4c  050080d2   mov      x5, #0
0x0100329c50  060080d2   mov      x6, #0
0x0100329c54  d78fff97   bl       #0x10030dbb0
0x0100329c58  e00314aa   mov      x0, x20
0x0100329c5c  ec940094   bl       #0x10034f00c  ; -> _objc_release
0x0100329c60  48050090   adrp     x8, #0x1003d1000
0x0100329c64  08810491   add      x8, x8, #0x120
0x0100329c68  020140f9   ldr      x2, [x8]
0x0100329c6c  682a40f9   ldr      x8, [x19, #0x50]
0x0100329c70  080540f9   ldr      x8, [x8, #8]
0x0100329c74  041540f9   ldr      x4, [x8, #0x28]
0x0100329c78  650600d0   adrp     x5, #0x1003f7000
0x0100329c7c  a5200e91   add      x5, x5, #0x388  ; CFSTR 'Failed to process SUInfo.'
0x0100329c80  e00315aa   mov      x0, x21
0x0100329c84  21328052   mov      w1, #0x191
0x0100329c88  03008092   mov      x3, #-1
0x0100329c8c  dbdfff97   bl       #0x100321bf8
0x0100329c90  fd031daa   mov      x29, x29
0x0100329c94  ee940094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329c98  682a40f9   ldr      x8, [x19, #0x50]
0x0100329c9c  090540f9   ldr      x9, [x8, #8]
0x0100329ca0  281540f9   ldr      x8, [x9, #0x28]
0x0100329ca4  201500f9   str      x0, [x9, #0x28]
0x0100329ca8  e00308aa   mov      x0, x8
0x0100329cac  d8940094   bl       #0x10034f00c  ; -> _objc_release
0x0100329cb0  fd7b43a9   ldp      x29, x30, [sp, #0x30]
0x0100329cb4  f44f42a9   ldp      x20, x19, [sp, #0x20]
0x0100329cb8  f65741a9   ldp      x22, x21, [sp, #0x10]
0x0100329cbc  ff030191   add      sp, sp, #0x40
0x0100329cc0  ff0f5fd6   retab    
0x0100329cc4  7f2303d5   pacibsp  
0x0100329cc8  ff4301d1   sub      sp, sp, #0x50
0x0100329ccc  f85f01a9   stp      x24, x23, [sp, #0x10]
0x0100329cd0  f65702a9   stp      x22, x21, [sp, #0x20]
0x0100329cd4  f44f03a9   stp      x20, x19, [sp, #0x30]
0x0100329cd8  fd7b04a9   stp      x29, x30, [sp, #0x40]
0x0100329cdc  fd030191   add      x29, sp, #0x40
0x0100329ce0  f30300aa   mov      x19, x0
0x0100329ce4  001040f9   ldr      x0, [x0, #0x20]  ; cstr '-[MobileActivationDaemon generateSession:]'
0x0100329ce8  4e9f0094   bl       #0x100351a20  ; -> _objc_msgSend$session
0x0100329cec  e00400b4   cbz      x0, #0x100329d88
0x0100329cf0  601240f9   ldr      x0, [x19, #0x20]
0x0100329cf4  4b9f0094   bl       #0x100351a20  ; -> _objc_msgSend$session
0x0100329cf8  f40300aa   mov      x20, x0
0x0100329cfc  601640f9   ldr      x0, [x19, #0x28]
0x0100329d00  cb940094   bl       #0x10034f02c  ; -> _objc_retainAutorelease
0x0100329d04  77970094   bl       #0x10034fae0  ; -> _objc_msgSend$bytes
0x0100329d08  f50300aa   mov      x21, x0
0x0100329d0c  601640f9   ldr      x0, [x19, #0x28]
0x0100329d10  2c9d0094   bl       #0x1003511c0  ; -> _objc_msgSend$length
0x0100329d14  f60300aa   mov      x22, x0
0x0100329d18  601a40f9   ldr      x0, [x19, #0x30]
0x0100329d1c  c4940094   bl       #0x10034f02c  ; -> _objc_retainAutorelease
0x0100329d20  70970094   bl       #0x10034fae0  ; -> _objc_msgSend$bytes
0x0100329d24  f70300aa   mov      x23, x0
0x0100329d28  601a40f9   ldr      x0, [x19, #0x30]
0x0100329d2c  259d0094   bl       #0x1003511c0  ; -> _objc_msgSend$length
0x0100329d30  e40300aa   mov      x4, x0
0x0100329d34  e00314aa   mov      x0, x20
0x0100329d38  e10315aa   mov      x1, x21
0x0100329d3c  e20316aa   mov      x2, x22
0x0100329d40  e30317aa   mov      x3, x23
0x0100329d44  9d5d0094   bl       #0x1003413b8
0x0100329d48  682240f9   ldr      x8, [x19, #0x40]
0x0100329d4c  080540f9   ldr      x8, [x8, #8]
0x0100329d50  001900b9   str      w0, [x8, #0x18]
0x0100329d54  682240f9   ldr      x8, [x19, #0x40]
0x0100329d58  080540f9   ldr      x8, [x8, #8]
0x0100329d5c  081940b9   ldr      w8, [x8, #0x18]
0x0100329d60  89f29412   mov      w9, #-0xa795
0x0100329d64  1f01096b   cmp      w8, w9
0x0100329d68  0419407a   ccmp     w8, #0, #4, ne
0x0100329d6c  01020054   b.ne     #0x100329dac
0x0100329d70  fd7b44a9   ldp      x29, x30, [sp, #0x40]
0x0100329d74  f44f43a9   ldp      x20, x19, [sp, #0x30]
0x0100329d78  f65742a9   ldp      x22, x21, [sp, #0x20]
0x0100329d7c  f85f41a9   ldp      x24, x23, [sp, #0x10]
0x0100329d80  ff430191   add      sp, sp, #0x50
0x0100329d84  ff0f5fd6   retab    
0x0100329d88  48050090   adrp     x8, #0x1003d1000
0x0100329d8c  08810491   add      x8, x8, #0x120
0x0100329d90  020140f9   ldr      x2, [x8]
0x0100329d94  a00400f0   adrp     x0, #0x1003c0000
0x0100329d98  00540591   add      x0, x0, #0x155  ; cstr '-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke'
0x0100329d9c  650600d0   adrp     x5, #0x1003f7000
0x0100329da0  a5a00e91   add      x5, x5, #0x3a8  ; CFSTR 'Invalid session.'
0x0100329da4  21358052   mov      w1, #0x1a9
0x0100329da8  1e000014   b        #0x100329e20
0x0100329dac  601240f9   ldr      x0, [x19, #0x20]
0x0100329db0  04990094   bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x0100329db4  fd031daa   mov      x29, x29
0x0100329db8  a5940094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329dbc  f40300aa   mov      x20, x0
0x0100329dc0  682240f9   ldr      x8, [x19, #0x40]
0x0100329dc4  080540f9   ldr      x8, [x8, #8]
0x0100329dc8  021980b9   ldrsw    x2, [x8, #0x18]
0x0100329dcc  b50400f0   adrp     x21, #0x1003c0000
0x0100329dd0  b5560591   add      x21, x21, #0x155  ; cstr '-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke'
0x0100329dd4  e1008052   mov      w1, #7
0x0100329dd8  e30315aa   mov      x3, x21
0x0100329ddc  84368052   mov      w4, #0x1b4
0x0100329de0  050080d2   mov      x5, #0
0x0100329de4  060080d2   mov      x6, #0
0x0100329de8  728fff97   bl       #0x10030dbb0
0x0100329dec  e00314aa   mov      x0, x20
0x0100329df0  87940094   bl       #0x10034f00c  ; -> _objc_release
0x0100329df4  48050090   adrp     x8, #0x1003d1000
0x0100329df8  08810491   add      x8, x8, #0x120
0x0100329dfc  020140f9   ldr      x2, [x8]
0x0100329e00  682240f9   ldr      x8, [x19, #0x40]
0x0100329e04  080540f9   ldr      x8, [x8, #8]
0x0100329e08  081940b9   ldr      w8, [x8, #0x18]
0x0100329e0c  e80300f9   str      x8, [sp]
0x0100329e10  650600d0   adrp     x5, #0x1003f7000
0x0100329e14  a5200f91   add      x5, x5, #0x3c8  ; CFSTR 'Failed to process handshake response message: %d'
0x0100329e18  e00315aa   mov      x0, x21
0x0100329e1c  a1368052   mov      w1, #0x1b5
0x0100329e20  03008092   mov      x3, #-1
0x0100329e24  040080d2   mov      x4, #0
0x0100329e28  74dfff97   bl       #0x100321bf8
0x0100329e2c  fd031daa   mov      x29, x29
0x0100329e30  87940094   bl       #0x10034f04c  ; -> _objc_retainAutoreleasedReturnValue
0x0100329e34  681e40f9   ldr      x8, [x19, #0x38]
0x0100329e38  090540f9   ldr      x9, [x8, #8]
0x0100329e3c  281540f9   ldr      x8, [x9, #0x28]
0x0100329e40  201500f9   str      x0, [x9, #0x28]
0x0100329e44  e00308aa   mov      x0, x8
0x0100329e48  fd7b44a9   ldp      x29, x30, [sp, #0x40]
0x0100329e4c  f44f43a9   ldp      x20, x19, [sp, #0x30]
0x0100329e50  f65742a9   ldp      x22, x21, [sp, #0x20]
0x0100329e54  f85f41a9   ldp      x24, x23, [sp, #0x10]
0x0100329e58  ff430191   add      sp, sp, #0x50
0x0100329e5c  ff2303d5   autibsp  
0x0100329e60  d0071eca   eor      x16, x30, x30, lsl #1
0x0100329e64  5000f0b6   tbz      x16, #0x3e, #0x100329e6c
0x0100329e68  208e38d4   brk      #0xc471
0x0100329e6c  68940014   b        #0x10034f00c  ; -> _objc_release
0x0100329e70  7f2303d5   pacibsp  
0x0100329e74  f44fbea9   stp      x20, x19, [sp, #-0x20]!
0x0100329e78  fd7b01a9   stp      x29, x30, [sp, #0x10]
0x0100329e7c  fd430091   add      x29, sp, #0x10
0x0100329e80  f30301aa   mov      x19, x1
0x0100329e84  f40300aa   mov      x20, x0
0x0100329e88  201040f9   ldr      x0, [x1, #0x20]
0x0100329e8c  64940094   bl       #0x10034f01c  ; -> _objc_retain
0x0100329e90  601640f9   ldr      x0, [x19, #0x28]
0x0100329e94  62940094   bl       #0x10034f01c  ; -> _objc_retain
0x0100329e98  601a40f9   ldr      x0, [x19, #0x30]
0x0100329e9c  60940094   bl       #0x10034f01c  ; -> _objc_retain
0x0100329ea0  611e40f9   ldr      x1, [x19, #0x38]
0x0100329ea4  80e20091   add      x0, x20, #0x38
0x0100329ea8  02018052   mov      w2, #8
0x0100329eac  28920094   bl       #0x10034e74c  ; -> __Block_object_assign
0x0100329eb0  612240f9   ldr      x1, [x19, #0x40]
0x0100329eb4  80020191   add      x0, x20, #0x40
0x0100329eb8  02018052   mov      w2, #8
0x0100329ebc  fd7b41a9   ldp      x29, x30, [sp, #0x10]
0x0100329ec0  f44fc2a8   ldp      x20, x19, [sp], #0x20
0x0100329ec4  ff2303d5   autibsp  
0x0100329ec8  d0071eca   eor      x16, x30, x30, lsl #1
0x0100329ecc  5000f0b6   tbz      x16, #0x3e, #0x100329ed4
0x0100329ed0  208e38d4   brk      #0xc471
0x0100329ed4  1e920014   b        #0x10034e74c  ; -> __Block_object_assign
0x0100329ed8  7f2303d5   pacibsp  
0x0100329edc  f44fbea9   stp      x20, x19, [sp, #-0x20]!
0x0100329ee0  fd7b01a9   stp      x29, x30, [sp, #0x10]
0x0100329ee4  fd430091   add      x29, sp, #0x10
0x0100329ee8  f30300aa   mov      x19, x0
0x0100329eec  002040f9   ldr      x0, [x0, #0x40]  ; cstr 'eSession:]'
0x0100329ef0  01018052   mov      w1, #8
0x0100329ef4  1a920094   bl       #0x10034e75c  ; -> __Block_object_dispose
0x0100329ef8  601e40f9   ldr      x0, [x19, #0x38]
0x0100329efc  01018052   mov      w1, #8
0x0100329f00  17920094   bl       #0x10034e75c  ; -> __Block_object_dispose
0x0100329f04  601a40f9   ldr      x0, [x19, #0x30]
0x0100329f08  41940094   bl       #0x10034f00c  ; -> _objc_release
0x0100329f0c  601640f9   ldr      x0, [x19, #0x28]
0x0100329f10  3f940094   bl       #0x10034f00c  ; -> _objc_release
0x0100329f14  601240f9   ldr      x0, [x19, #0x20]
0x0100329f18  fd7b41a9   ldp      x29, x30, [sp, #0x10]
0x0100329f1c  f44fc2a8   ldp      x20, x19, [sp], #0x20
0x0100329f20  ff2303d5   autibsp  
0x0100329f24  d0071eca   eor      x16, x30, x30, lsl #1
0x0100329f28  5000f0b6   tbz      x16, #0x3e, #0x100329f30
0x0100329f2c  208e38d4   brk      #0xc471
0x0100329f30  37940014   b        #0x10034f00c  ; -> _objc_release
