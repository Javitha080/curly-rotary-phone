// function: _data_ark_copy @ 1000020e0
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _data_ark_copy(ID param_1,undefined8 param_2,undefined8 param_3)

{
  code *pcVar1;
  ID IVar2;
  undefined8 uVar3;
  ulong unaff_x30;
  undefined *local_a0;
  undefined8 local_98;
  code *local_90;
  undefined *puStack_88;
  ID local_80;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 *puStack_68;
  undefined8 local_60;
  undefined8 *local_58;
  undefined8 local_50;
  code *local_48;
  code *local_40;
  undefined8 local_38;
  
  local_58 = &local_60;
  local_60 = 0;
  local_50 = 0x3032000000;
  local_48 = ___Block_byref_object_copy_;
  local_40 = ___Block_byref_object_dispose_;
  local_38 = 0;
  if (param_1 == 0) {
    uVar3 = 0;
  }
  else {
    IVar2 = objc_stub::queue(param_1,&local_40);
    local_a0 = PTR___NSConcreteStackBlock_1003fb498;
    local_98 = 0xc2000000;
    local_90 = ___data_ark_copy_block_invoke;
    puStack_88 = &___block_descriptor_64_e8_32s40s48s56r_e5_v8__0l;
    puStack_68 = &local_60;
    local_80 = param_1;
    local_78 = param_3;
    local_70 = param_2;
    _dispatch_sync(IVar2,&local_a0);
    uVar3 = local_58[5];
  }
  __Block_object_dispose(&local_60,8);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100002274);
    (*pcVar1)();
  }
  return uVar3;
}

