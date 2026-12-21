// function: _copy_system_container_path @ 100311710
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

undefined8 _copy_system_container_path(void)

{
  code *pcVar1;
  ulong unaff_x30;
  
  if (_copy_system_container_path_onceToken != -1) {
    _copy_system_container_path_cold_1();
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100311734);
    (*pcVar1)();
  }
  return _copy_system_container_path_retval;
}

