// function: _copy_activation_record @ 100002b04
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

ID _copy_activation_record(void)

{
  code *pcVar1;
  ID IVar2;
  ID IVar3;
  ulong unaff_x30;
  
  IVar2 = _load_activation_records();
  IVar3 = objc_stub::count(IVar2);
  if (IVar3 == 0) {
    IVar2 = 0;
  }
  else {
    IVar2 = objc_stub::allValues(IVar2);
    IVar2 = objc_stub::objectAtIndex_(IVar2,0);
    IVar2 = objc_stub::mutableCopy(IVar2);
  }
  IVar2 = objc_stub::copy(IVar2);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100002bb4);
    (*pcVar1)();
  }
  return IVar2;
}

