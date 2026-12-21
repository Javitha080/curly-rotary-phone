// function: ___copy_system_container_path_block_invoke @ 100311754
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

void ___copy_system_container_path_block_invoke(void)

{
  void *pvVar1;
  undefined8 local_28;
  
  local_28 = 1;
  pvVar1 = (void *)_container_system_path_for_identifier(0,&local_28);
  if (pvVar1 != (void *)0x0) {
    _copy_system_container_path_retval =
         NSString::stringWithUTF8String_((ID)PTR__OBJC_CLASS___NSString_1003fb258,pvVar1);
    _free(pvVar1);
  }
  return;
}

