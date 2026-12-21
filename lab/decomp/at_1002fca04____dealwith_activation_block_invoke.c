// function: ___dealwith_activation_block_invoke @ 1002fca04
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 ___dealwith_activation_block_invoke(long param_1,long param_2,long param_3)

{
  bool bVar1;
  int iVar2;
  undefined8 uVar3;
  undefined8 in_x7;
  undefined8 uVar4;
  long lVar5;
  undefined *local_68;
  undefined8 local_60;
  code *local_58;
  undefined *puStack_50;
  undefined8 local_48;
  
  if (param_2 == 0) {
LAB_1002fcaf0:
    bVar1 = false;
  }
  else {
    uVar3 = _createMobileActivationError
                      ("dealwith_activation_block_invoke",0xf1a,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,param_2,
                       &cf_Failedtovalidateactivationrecord_);
    lVar5 = *(long *)(*(long *)(param_1 + 0x30) + 8);
    uVar4 = *(undefined8 *)(lVar5 + 0x28);
    *(undefined8 *)(lVar5 + 0x28) = uVar3;
    _maLog(uVar4,"dealwith_activation_block_invoke",1,&cf___);
    iVar2 = _shouldEnforceValidActivationRecord(*(undefined8 *)(param_1 + 0x20));
    if (iVar2 == 0) goto LAB_1002fcaf0;
    _writeSplunkLog(*(undefined8 *)(param_1 + 0x20),0x22,0xffffffffffffffff,
                    "dealwith_activation_block_invoke",0xf1e,0,&cf___,in_x7,param_2);
    bVar1 = true;
  }
  if (param_3 != 0) {
    uVar3 = _createMobileActivationError
                      ("dealwith_activation_block_invoke",0xf23,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,param_3,
                       &cf_FailedtovalidateUCRT_);
    lVar5 = *(long *)(*(long *)(param_1 + 0x30) + 8);
    uVar4 = *(undefined8 *)(lVar5 + 0x28);
    *(undefined8 *)(lVar5 + 0x28) = uVar3;
    _maLog(uVar4,"dealwith_activation_block_invoke",1,&cf___);
    iVar2 = _shouldEnforceValidUCRT(*(undefined8 *)(param_1 + 0x20));
    if (iVar2 != 0) {
      _writeSplunkLog(*(undefined8 *)(param_1 + 0x20),0x22,0xffffffffffffffff,
                      "dealwith_activation_block_invoke",0xf27,0,&cf___,in_x7,param_3);
      goto LAB_1002fcb98;
    }
  }
  if (!bVar1) {
    _data_ark_set(*(undefined8 *)(param_1 + 0x20),0,&cf_EnhancedActivationValidationBootSessionUUID,
                  *(undefined8 *)(param_1 + 0x28),1);
    return 0;
  }
LAB_1002fcb98:
  _maLog("dealwith_activation_block_invoke",1,&cf_Deactivatingdevice___);
  uVar3 = _copyMobileActivationSerialQueue();
  local_68 = PTR___NSConcreteStackBlock_1003fb498;
  local_60 = 0xc2000000;
  local_58 = ___dealwith_activation_block_invoke_2;
  puStack_50 = &___block_descriptor_40_e8_32s_e5_v8__0l;
  local_48 = *(undefined8 *)(param_1 + 0x20);
  _dispatch_async(uVar3,&local_68);
  return 0;
}

