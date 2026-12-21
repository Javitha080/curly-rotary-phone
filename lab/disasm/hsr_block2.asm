# ___58-MobileActivationDaemon_handleSessionResponse:withError:_block_invoke.153  0x100329cc4..0x100329e70  (0x1ac bytes, 107 insns)
0x100329cc4: pacibsp  
0x100329cc8: sub      sp, sp, #0x50
0x100329ccc: stp      x24, x23, [sp, #0x10]
0x100329cd0: stp      x22, x21, [sp, #0x20]
0x100329cd4: stp      x20, x19, [sp, #0x30]
0x100329cd8: stp      x29, x30, [sp, #0x40]
0x100329cdc: add      x29, sp, #0x40
0x100329ce0: mov      x19, x0
0x100329ce4: ldr      x0, [x0, #0x20]
0x100329ce8: bl       #0x100351a20  ; -> _objc_msgSend$session
0x100329cec: cbz      x0, #0x100329d88
0x100329cf0: ldr      x0, [x19, #0x20]
0x100329cf4: bl       #0x100351a20  ; -> _objc_msgSend$session
0x100329cf8: mov      x20, x0
0x100329cfc: ldr      x0, [x19, #0x28]
0x100329d00: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x100329d04: bl       #0x10034fae0  ; -> _objc_msgSend$bytes
0x100329d08: mov      x21, x0
0x100329d0c: ldr      x0, [x19, #0x28]
0x100329d10: bl       #0x1003511c0  ; -> _objc_msgSend$length
0x100329d14: mov      x22, x0
0x100329d18: ldr      x0, [x19, #0x30]
0x100329d1c: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x100329d20: bl       #0x10034fae0  ; -> _objc_msgSend$bytes
0x100329d24: mov      x23, x0
0x100329d28: ldr      x0, [x19, #0x30]
0x100329d2c: bl       #0x1003511c0  ; -> _objc_msgSend$length
0x100329d30: mov      x4, x0
0x100329d34: mov      x0, x20
0x100329d38: mov      x1, x21
0x100329d3c: mov      x2, x22
0x100329d40: mov      x3, x23
0x100329d44: bl       #0x1003413b8  ; -> _xtiKg
0x100329d48: ldr      x8, [x19, #0x40]
0x100329d4c: ldr      x8, [x8, #8]
0x100329d50: str      w0, [x8, #0x18]
0x100329d54: ldr      x8, [x19, #0x40]
0x100329d58: ldr      x8, [x8, #8]
0x100329d5c: ldr      w8, [x8, #0x18]
0x100329d60: mov      w9, #-0xa795
0x100329d64: cmp      w8, w9
0x100329d68: ccmp     w8, #0, #4, ne
0x100329d6c: b.ne     #0x100329dac
0x100329d70: ldp      x29, x30, [sp, #0x40]
0x100329d74: ldp      x20, x19, [sp, #0x30]
0x100329d78: ldp      x22, x21, [sp, #0x20]
0x100329d7c: ldp      x24, x23, [sp, #0x10]
0x100329d80: add      sp, sp, #0x50
0x100329d84: retab    
0x100329d88: adrp     x8, #0x1003d1000
0x100329d8c: add      x8, x8, #0x120
0x100329d90: ldr      x2, [x8]
0x100329d94: adrp     x0, #0x1003c0000
0x100329d98: add      x0, x0, #0x155
0x100329d9c: adrp     x5, #0x1003f7000
0x100329da0: add      x5, x5, #0x3a8  ; STR 'Invalid session.'
0x100329da4: mov      w1, #0x1a9
0x100329da8: b        #0x100329e20  ; -> ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x15c
0x100329dac: ldr      x0, [x19, #0x20]
0x100329db0: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x100329db4: mov      x29, x29
0x100329db8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100329dbc: mov      x20, x0
0x100329dc0: ldr      x8, [x19, #0x40]
0x100329dc4: ldr      x8, [x8, #8]
0x100329dc8: ldrsw    x2, [x8, #0x18]
0x100329dcc: adrp     x21, #0x1003c0000
0x100329dd0: add      x21, x21, #0x155
0x100329dd4: mov      w1, #7
0x100329dd8: mov      x3, x21
0x100329ddc: mov      w4, #0x1b4
0x100329de0: mov      x5, #0
0x100329de4: mov      x6, #0
0x100329de8: bl       #0x10030dbb0  ; -> _writeSplunkLog
0x100329dec: mov      x0, x20
0x100329df0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100329df4: adrp     x8, #0x1003d1000
0x100329df8: add      x8, x8, #0x120
0x100329dfc: ldr      x2, [x8]
0x100329e00: ldr      x8, [x19, #0x40]
0x100329e04: ldr      x8, [x8, #8]
0x100329e08: ldr      w8, [x8, #0x18]
0x100329e0c: str      x8, [sp]
0x100329e10: adrp     x5, #0x1003f7000
0x100329e14: add      x5, x5, #0x3c8  ; STR 'Failed to process handshake response message: %d'
0x100329e18: mov      x0, x21
0x100329e1c: mov      w1, #0x1b5
0x100329e20: mov      x3, #-1
0x100329e24: mov      x4, #0
0x100329e28: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100329e2c: mov      x29, x29
0x100329e30: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100329e34: ldr      x8, [x19, #0x38]
0x100329e38: ldr      x9, [x8, #8]
0x100329e3c: ldr      x8, [x9, #0x28]
0x100329e40: str      x0, [x9, #0x28]
0x100329e44: mov      x0, x8
0x100329e48: ldp      x29, x30, [sp, #0x40]
0x100329e4c: ldp      x20, x19, [sp, #0x30]
0x100329e50: ldp      x22, x21, [sp, #0x20]
0x100329e54: ldp      x24, x23, [sp, #0x10]
0x100329e58: add      sp, sp, #0x50
0x100329e5c: autibsp  
0x100329e60: eor      x16, x30, x30, lsl #1
0x100329e64: tbz      x16, #0x3e, #0x100329e6c
0x100329e68: brk      #0xc471
0x100329e6c: b        #0x10034f00c  ; -> IMPORT _objc_release

# --- string refs ---
0x100329da0 STR 'Invalid session.'
0x100329e14 STR 'Failed to process handshake response message: %d'

# --- calls ---
0x100329ce8 bl _objc_msgSend$session
0x100329cf4 bl _objc_msgSend$session
0x100329d00 bl IMPORT _objc_retainAutorelease
0x100329d04 bl _objc_msgSend$bytes
0x100329d10 bl _objc_msgSend$length
0x100329d1c bl IMPORT _objc_retainAutorelease
0x100329d20 bl _objc_msgSend$bytes
0x100329d2c bl _objc_msgSend$length
0x100329d44 bl _xtiKg
0x100329da8 b ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke.153+0x15c
0x100329db0 bl _objc_msgSend$dark
0x100329db8 bl IMPORT _objc_retainAutoreleasedReturnValue
0x100329de8 bl _writeSplunkLog
0x100329df0 bl IMPORT _objc_release
0x100329e28 bl _createMobileActivationError
0x100329e30 bl IMPORT _objc_retainAutoreleasedReturnValue
0x100329e6c b IMPORT _objc_release
