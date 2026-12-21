// function: _temporal_activation_activity_handler @ 1002feab0
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 _temporal_activation_activity_handler(undefined8 param_1)

{
  undefined8 uVar1;
  undefined *local_48;
  undefined8 local_40;
  code *local_38;
  undefined *puStack_30;
  undefined8 local_28;
  
  uVar1 = _copyMobileActivationSerialQueue();
  local_48 = PTR___NSConcreteStackBlock_1003fb498;
  local_40 = 0xc2000000;
  local_38 = ___temporal_activation_activity_handler_block_invoke;
  puStack_30 = &___block_descriptor_40_e8_32s_e5_v8__0l;
  local_28 = param_1;
  _dispatch_async(uVar1,&local_48);
  return 0;
}

