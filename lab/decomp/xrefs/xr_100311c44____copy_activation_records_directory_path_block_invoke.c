// ___copy_activation_records_directory_path_block_invoke @ 100311c44


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 ___copy_activation_records_directory_path_block_invoke(void)

{
  code *pcVar1;
  ID self;
  ulong unaff_x30;
  
  self = _copy_system_container_path();
  if (self != 0) {
    _copy_activation_records_directory_path_retval =
         objc_stub::stringByAppendingPathComponent_(self,&cf_Library_activation_records);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100311cb0);
    (*pcVar1)();
  }
  return 0;
}

