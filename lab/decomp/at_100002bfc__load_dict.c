// function: _load_dict @ 100002bfc
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

ID _load_dict(long param_1)

{
  code *pcVar1;
  ID IVar2;
  ulong unaff_x30;
  
  IVar2 = 0;
  if (param_1 != 0) {
    IVar2 = NSMutableDictionary::dictionaryWithContentsOfFile_
                      ((ID)PTR__OBJC_CLASS___NSMutableDictionary_1003fb160,param_1);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100002c38);
    (*pcVar1)();
  }
  return IVar2;
}

