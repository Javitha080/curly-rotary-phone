// function: sessionHelloMessage @ 100328eac
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x10 bytes */

ID MobileActivationDaemon::sessionHelloMessage(ID param_1,SEL param_2)

{
  code *pcVar1;
  ID IVar2;
  ulong unaff_x30;
  
  IVar2 = sessionQueue(param_1);
  _dispatch_assert_queue_V2(IVar2);
  generateSession_(param_1,0);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100328f04);
    (*pcVar1)();
  }
  return *(ID *)(param_1 + 0x10);
}

