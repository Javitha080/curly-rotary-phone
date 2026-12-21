0x10034ec30: add      x17, x17, #0xd30
0x10034ec34: ldr      x16, [x17]
0x10034ec38: braa     x16, x17
0x10034ec3c: adrp     x17, #0x1003fa000  ; page 0x1003fa000
0x10034ec40: add      x17, x17, #0xd38  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x10b0
0x10034ec44: ldr      x16, [x17]  ; -> __mh_execute_header+0x122
0x10034ec48: braa     x16, x17
0x10034ec4c: adrp     x17, #0x1003fa000  ; page 0x1003fa000