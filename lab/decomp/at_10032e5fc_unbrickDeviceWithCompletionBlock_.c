// function: unbrickDeviceWithCompletionBlock: @ 10032e5fc
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void MobileActivationDaemon::unbrickDeviceWithCompletionBlock_
               (ID param_1,SEL param_2,ID param_3,undefined4 param_4)

{
  int iVar1;
  undefined8 uVar2;
  ID IVar3;
  ulong uVar4;
  cfstringStruct *self;
  undefined **ppuVar5;
  long lVar6;
  undefined8 local_88;
  undefined *local_80;
  undefined8 local_78;
  code *local_70;
  undefined *puStack_68;
  ID local_60;
  long lStack_58;
  undefined2 local_50 [8];
  
  uVar2 = _copySignpostLoggingHandle();
  iVar1 = _os_signpost_enabled(uVar2);
  ppuVar5 = (undefined **)param_3;
  if (iVar1 != 0) {
    lVar6 = -0x11114f4a4d4d1112;
    if (param_3 != 0xeeeeb0b5b2b2eeee) {
      uVar2 = _copySignpostLoggingHandle(0);
      lVar6 = _os_signpost_id_make_with_pointer(uVar2,param_3);
    }
    uVar2 = _copySignpostLoggingHandle(0);
    if ((lVar6 - 1U < 0xfffffffffffffffe) && (iVar1 = _os_signpost_enabled(uVar2), iVar1 != 0)) {
      local_50[0] = 0;
      __os_signpost_emit_with_name_impl(0x100000000,uVar2,1,lVar6,"UnbrickDeviceXPC","",local_50,2);
    }
    local_80 = PTR___NSConcreteStackBlock_1003fb498;
    local_78 = 0xc2000000;
    local_70 = ___59__MobileActivationDaemon_unbrickDeviceWithCompletionBlock___block_invoke;
    puStack_68 = &___block_descriptor_48_e8_32bs_e34_v24__0__NSDictionary_8__NSError_16l;
    ppuVar5 = &local_80;
    local_60 = param_3;
    lStack_58 = lVar6;
  }
  callingProcessName(param_1);
  _maLog("-[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]",1,&cf_Unbrickrequestedby__);
  IVar3 = dark(param_1);
  uVar4 = _dataMigrationCompleted(IVar3);
  if ((uVar4 & 1) == 0) {
    uVar2 = _createMobileActivationError
                      ("-[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]",0x56d,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                       &cf_DataMigrationnotcomplete_);
  }
  else {
    IVar3 = dark(param_1);
    uVar2 = _data_ark_copy(IVar3,0,&cf_ActivationState);
    self = (cfstringStruct *)_isNSString(uVar2);
    if (self == (cfstringStruct *)0x0) {
      self = &cf_Unactivated;
    }
    IVar3 = objc_stub::isEqualToString_((ID)self,&cf_Unactivated);
    if ((int)IVar3 == 0) {
      uVar2 = 0;
    }
    else {
      IVar3 = dark(param_1);
      local_88 = 0;
      uVar4 = _handle_unbrick(IVar3,&local_88);
      uVar2 = local_88;
      if ((uVar4 & 1) == 0) {
        uVar2 = _createAndLogError("-[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]",
                                   0x578,&cf_com_apple_MobileActivation_ErrorDomain,
                                   0xffffffffffffffff,local_88,&cf_Unbrickfailed_);
      }
    }
  }
  if (ppuVar5 != (undefined **)0x0) {
    (*(code *)ppuVar5[2])(ppuVar5,0,uVar2);
  }
  return;
}

