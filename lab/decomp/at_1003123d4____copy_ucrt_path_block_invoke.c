// function: ___copy_ucrt_path_block_invoke @ 1003123d4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 ___copy_ucrt_path_block_invoke(void)

{
  code *pcVar1;
  ID self;
  ulong unaff_x30;
  
  objc_stub::UTF8String((ID)&cf_systemgroup_com_apple_mobileactivationd);
  self = _copy_group_container_path();
  if (self != 0) {
    _copy_ucrt_path_retval = objc_stub::stringByAppendingPathComponent_(self,&cf_Library_ucrt);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100312450);
    (*pcVar1)();
  }
  return 0;
}

