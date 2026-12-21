// function: _ucrt_oob_activity_handler @ 1002f99f4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 _ucrt_oob_activity_handler(long param_1,int param_2)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined *local_80;
  undefined8 local_78;
  code *local_70;
  undefined *puStack_68;
  long local_60;
  undefined *local_58;
  undefined8 local_50;
  code *local_48;
  undefined *puStack_40;
  long local_38;
  
  if (param_1 == 0) {
    _maLog("ucrt_oob_activity_handler",0,&cf_Invalidinput_);
  }
  else if (param_2 == 0) {
    local_80 = PTR___NSConcreteStackBlock_1003fb498;
    local_78 = 0xc2000000;
    local_70 = ___ucrt_oob_activity_handler_block_invoke_3;
    puStack_68 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_60 = param_1;
    uVar1 = _dispatch_block_create_with_qos_class(0x20,0x15,0,&local_80);
    uVar2 = _copyMobileActivationSerialQueue();
    _dispatch_async(uVar2,uVar1);
  }
  else {
    local_58 = PTR___NSConcreteStackBlock_1003fb498;
    local_50 = 0xc2000000;
    local_48 = ___ucrt_oob_activity_handler_block_invoke;
    puStack_40 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_38 = param_1;
    uVar1 = _dispatch_block_create_with_qos_class(0x20,0x15,0,&local_58);
    uVar2 = _copyMobileActivationSerialQueue();
    _dispatch_async(uVar2,uVar1);
  }
  return 0;
}

