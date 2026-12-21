// function: validateActivationDataSignature:activationSignature:withError: @ 100329f34
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* Function Stack Size: 0x28 bytes */

bool MobileActivationDaemon::validateActivationDataSignature_activationSignature_withError_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID *param_5)

{
  ID IVar1;
  undefined8 uVar2;
  bool bVar3;
  undefined *local_d8;
  undefined8 local_d0;
  code *local_c8;
  undefined *puStack_c0;
  ID local_b8;
  ID local_b0;
  ID local_a8;
  undefined8 *local_a0;
  undefined8 *local_98;
  undefined8 local_90;
  undefined8 *puStack_88;
  undefined8 local_80;
  undefined4 local_78;
  undefined8 local_70;
  undefined8 *local_68;
  undefined8 local_60;
  code *local_58;
  code *local_50;
  undefined8 local_48;
  
  local_68 = &local_70;
  local_70 = 0;
  local_60 = 0x3032000000;
  local_58 = ___Block_byref_object_copy_;
  local_50 = ___Block_byref_object_dispose_;
  local_48 = 0;
  puStack_88 = &local_90;
  local_90 = 0;
  local_80 = 0x2020000000;
  local_78 = 0;
  if ((param_3 == 0) || (param_4 == 0)) {
    uVar2 = _createMobileActivationError
                      ("-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]"
                       ,0x1d5,&cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                       &cf_Invalidinput_s__);
    local_68[5] = uVar2;
    bVar3 = 0;
  }
  else {
    IVar1 = sessionQueue(param_1);
    local_d8 = PTR___NSConcreteStackBlock_1003fb498;
    local_d0 = 0xc2000000;
    local_c8 = 
    ___88__MobileActivationDaemon_validateActivationDataSignature_activationSignature_withError___block_invoke
    ;
    puStack_c0 = &___block_descriptor_72_e8_32s40s48s56r64r_e5_v8__0l;
    local_a0 = &local_70;
    local_98 = &local_90;
    local_b8 = param_1;
    local_b0 = param_3;
    local_a8 = param_4;
    _dispatch_sync(IVar1,&local_d8);
    bVar3 = (bool)(local_68[5] == 0);
  }
  if ((param_5 != (ID *)0x0) && (bVar3 == 0)) {
    IVar1 = _objc_retainAutorelease(local_68[5]);
    *param_5 = IVar1;
  }
  __Block_object_dispose(&local_90,8);
  __Block_object_dispose(&local_70,8);
  return bVar3;
}

