// function: _copy_suinfo_directory_path @ 100006480
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

undefined8 _copy_suinfo_directory_path(void)

{
  code *pcVar1;
  ulong unaff_x30;
  
  if (_copy_suinfo_directory_path_onceToken != -1) {
    _copy_suinfo_directory_path_cold_1();
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1000064a4);
    (*pcVar1)();
  }
  return _copy_suinfo_directory_path_retval;
}

