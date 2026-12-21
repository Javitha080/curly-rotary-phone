# ___58-MobileActivationDaemon_handleSessionResponse:withError:_block_invoke  0x100329a7c..0x100329cc4  (0x248 bytes, 146 insns)
0x100329a7c: pacibsp  
0x100329a80: sub      sp, sp, #0x40
0x100329a84: stp      x22, x21, [sp, #0x10]
0x100329a88: stp      x20, x19, [sp, #0x20]
0x100329a8c: stp      x29, x30, [sp, #0x30]
0x100329a90: add      x29, sp, #0x30
0x100329a94: mov      x19, x0
0x100329a98: ldr      x8, [x0, #0x48]
0x100329a9c: ldr      x8, [x8, #8]
0x100329aa0: ldr      x0, [x8, #0x28]
0x100329aa4: mov      x2, #0
0x100329aa8: bl       #0x10034faa0  ; -> _objc_msgSend$base64EncodedStringWithOptions:
0x100329aac: mov      x29, x29
0x100329ab0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100329ab4: ldr      x8, [x19, #0x40]
0x100329ab8: ldr      x9, [x8, #8]
0x100329abc: ldr      x8, [x9, #0x28]
0x100329ac0: str      x0, [x9, #0x28]
0x100329ac4: mov      x0, x8
0x100329ac8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100329acc: ldr      x8, [x19, #0x40]
0x100329ad0: ldr      x8, [x8, #8]
0x100329ad4: ldr      x8, [x8, #0x28]
0x100329ad8: cbz      x8, #0x100329b88
0x100329adc: ldp      x0, x2, [x19, #0x20]
0x100329ae0: ldr      x8, [x19, #0x50]
0x100329ae4: ldr      x20, [x8, #8]
0x100329ae8: ldr      x8, [x20, #0x28]!
0x100329aec: str      x8, [sp, #8]
0x100329af0: add      x3, sp, #8
0x100329af4: bl       #0x100351700  ; -> _objc_msgSend$processSUInfo:withError:
0x100329af8: mov      x21, x0
0x100329afc: ldr      x1, [sp, #8]
0x100329b00: mov      x0, x20
0x100329b04: bl       #0x10034f07c  ; -> IMPORT _objc_storeStrong
0x100329b08: ldr      x0, [x19, #0x30]
0x100329b0c: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x100329b10: mov      x29, x29
0x100329b14: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100329b18: mov      x20, x0
0x100329b1c: adrp     x8, #0x1003d1000
0x100329b20: add      x8, x8, #0x7b0
0x100329b24: ldr      x2, [x8]
0x100329b28: tbz      w21, #0, #0x100329c04
0x100329b2c: ldr      x8, [x19, #0x40]
0x100329b30: ldr      x8, [x8, #8]
0x100329b34: ldr      x3, [x8, #0x28]
0x100329b38: mov      x0, x20
0x100329b3c: mov      x1, #0
0x100329b40: mov      w4, #1
0x100329b44: bl       #0x1002e1788  ; -> _data_ark_set
0x100329b48: mov      x0, x20
0x100329b4c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100329b50: ldr      x0, [x19, #0x30]
0x100329b54: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x100329b58: mov      x29, x29
0x100329b5c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100329b60: mov      x20, x0
0x100329b64: adrp     x8, #0x1003d1000
0x100329b68: add      x8, x8, #0x7c8
0x100329b6c: ldr      x2, [x8]
0x100329b70: ldr      x3, [x19, #0x38]
0x100329b74: mov      x1, #0
0x100329b78: mov      w4, #1
0x100329b7c: bl       #0x1002e1788  ; -> _data_ark_set
0x100329b80: mov      x0, x20
0x100329b84: b        #0x100329cac  ; -> ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x230
0x100329b88: adrp     x8, #0x1003d1000
0x100329b8c: add      x8, x8, #0x120
0x100329b90: ldr      x2, [x8]
0x100329b94: ldr      x8, [x19, #0x48]
0x100329b98: ldr      x8, [x8, #8]
0x100329b9c: ldr      x8, [x8, #0x28]
0x100329ba0: str      x8, [sp]
0x100329ba4: adrp     x0, #0x1003c0000
0x100329ba8: add      x0, x0, #0x155
0x100329bac: adrp     x5, #0x1003f7000
0x100329bb0: add      x5, x5, #0x368  ; STR 'Failed to decode PCRT receipt (%@).'
0x100329bb4: mov      w1, #0x188
0x100329bb8: mov      x3, #-1
0x100329bbc: mov      x4, #0
0x100329bc0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100329bc4: mov      x29, x29
0x100329bc8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100329bcc: ldr      x8, [x19, #0x50]
0x100329bd0: ldr      x9, [x8, #8]
0x100329bd4: ldr      x8, [x9, #0x28]
0x100329bd8: str      x0, [x9, #0x28]
0x100329bdc: mov      x0, x8
0x100329be0: ldp      x29, x30, [sp, #0x30]
0x100329be4: ldp      x20, x19, [sp, #0x20]
0x100329be8: ldp      x22, x21, [sp, #0x10]
0x100329bec: add      sp, sp, #0x40
0x100329bf0: autibsp  
0x100329bf4: eor      x16, x30, x30, lsl #1
0x100329bf8: tbz      x16, #0x3e, #0x100329c00
0x100329bfc: brk      #0xc471
0x100329c00: b        #0x10034f00c  ; -> IMPORT _objc_release
0x100329c04: mov      x0, x20
0x100329c08: mov      x1, #0
0x100329c0c: bl       #0x1002e1d78  ; -> _data_ark_remove
0x100329c10: mov      x0, x20
0x100329c14: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100329c18: ldr      x0, [x19, #0x30]
0x100329c1c: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x100329c20: mov      x29, x29
0x100329c24: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100329c28: mov      x20, x0
0x100329c2c: ldr      x8, [x19, #0x58]
0x100329c30: ldr      x8, [x8, #8]
0x100329c34: ldrsw    x2, [x8, #0x18]
0x100329c38: adrp     x21, #0x1003c0000
0x100329c3c: add      x21, x21, #0x155
0x100329c40: mov      w1, #8
0x100329c44: mov      x3, x21
0x100329c48: mov      w4, #0x190
0x100329c4c: mov      x5, #0
0x100329c50: mov      x6, #0
0x100329c54: bl       #0x10030dbb0  ; -> _writeSplunkLog
0x100329c58: mov      x0, x20
0x100329c5c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100329c60: adrp     x8, #0x1003d1000
0x100329c64: add      x8, x8, #0x120
0x100329c68: ldr      x2, [x8]
0x100329c6c: ldr      x8, [x19, #0x50]
0x100329c70: ldr      x8, [x8, #8]
0x100329c74: ldr      x4, [x8, #0x28]
0x100329c78: adrp     x5, #0x1003f7000
0x100329c7c: add      x5, x5, #0x388  ; STR 'Failed to process SUInfo.'
0x100329c80: mov      x0, x21
0x100329c84: mov      w1, #0x191
0x100329c88: mov      x3, #-1
0x100329c8c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100329c90: mov      x29, x29
0x100329c94: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100329c98: ldr      x8, [x19, #0x50]
0x100329c9c: ldr      x9, [x8, #8]
0x100329ca0: ldr      x8, [x9, #0x28]
0x100329ca4: str      x0, [x9, #0x28]
0x100329ca8: mov      x0, x8
0x100329cac: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100329cb0: ldp      x29, x30, [sp, #0x30]
0x100329cb4: ldp      x20, x19, [sp, #0x20]
0x100329cb8: ldp      x22, x21, [sp, #0x10]
0x100329cbc: add      sp, sp, #0x40
0x100329cc0: retab    

# --- string refs ---
0x100329bb0 STR 'Failed to decode PCRT receipt (%@).'
0x100329c7c STR 'Failed to process SUInfo.'

# --- calls ---
0x100329aa8 bl _objc_msgSend$base64EncodedStringWithOptions:
0x100329ab0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x100329ac8 bl IMPORT _objc_release
0x100329af4 bl _objc_msgSend$processSUInfo:withError:
0x100329b04 bl IMPORT _objc_storeStrong
0x100329b0c bl _objc_msgSend$dark
0x100329b14 bl IMPORT _objc_retainAutoreleasedReturnValue
0x100329b44 bl _data_ark_set
0x100329b4c bl IMPORT _objc_release
0x100329b54 bl _objc_msgSend$dark
0x100329b5c bl IMPORT _objc_retainAutoreleasedReturnValue
0x100329b7c bl _data_ark_set
0x100329b84 b ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x230
0x100329bc0 bl _createMobileActivationError
0x100329bc8 bl IMPORT _objc_retainAutoreleasedReturnValue
0x100329c00 b IMPORT _objc_release
0x100329c0c bl _data_ark_remove
0x100329c14 bl IMPORT _objc_release
0x100329c1c bl _objc_msgSend$dark
0x100329c24 bl IMPORT _objc_retainAutoreleasedReturnValue
0x100329c54 bl _writeSplunkLog
0x100329c5c bl IMPORT _objc_release
0x100329c8c bl _createMobileActivationError
0x100329c94 bl IMPORT _objc_retainAutoreleasedReturnValue
0x100329cac bl IMPORT _objc_release
