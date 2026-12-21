// function: ___copyNotificationSerialQueue_block_invoke @ 10033cb94
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 ___copyNotificationSerialQueue_block_invoke(void)

{
  code *pcVar1;
  dispatch_queue_attr_t attr;
  ulong unaff_x30;
  
  attr = (dispatch_queue_attr_t)_dispatch_queue_attr_make_with_autorelease_frequency(0,1);
  _copyNotificationSerialQueue_queue =
       _dispatch_queue_create("com.apple.mobileactivationd.notifications",attr);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x10033cbfc);
    (*pcVar1)();
  }
  return 0;
}

