// function: handleActivationInfo:withCompletionBlock: @ 10032cdc4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

void MobileActivationDaemon::handleActivationInfo_withCompletionBlock_
               (ID param_1,SEL param_2,ID param_3,ID param_4,undefined4 param_5)

{
  int iVar1;
  ID IVar2;
  undefined8 uVar3;
  ID IVar4;
  ulong uVar5;
  cfstringStruct *pcVar6;
  ID IVar7;
  ID self;
  undefined8 uVar8;
  undefined **ppuVar9;
  long lVar10;
  undefined8 local_a8;
  undefined *local_a0;
  undefined8 local_98;
  code *local_90;
  undefined *puStack_88;
  ID local_80;
  long lStack_78;
  undefined2 local_70 [8];
  
  IVar2 = callingProcessName(param_1);
  uVar3 = _copySignpostLoggingHandle();
  iVar1 = _os_signpost_enabled(uVar3);
  ppuVar9 = (undefined **)param_4;
  if (iVar1 != 0) {
    lVar10 = -0x11114f4a4d4d1112;
    if (param_4 != 0xeeeeb0b5b2b2eeee) {
      uVar3 = _copySignpostLoggingHandle(0);
      lVar10 = _os_signpost_id_make_with_pointer(uVar3,param_4);
    }
    uVar3 = _copySignpostLoggingHandle(0);
    if ((lVar10 - 1U < 0xfffffffffffffffe) && (iVar1 = _os_signpost_enabled(uVar3), iVar1 != 0)) {
      local_70[0] = 0;
      __os_signpost_emit_with_name_impl
                (0x100000000,uVar3,1,lVar10,"HandleActivationInfoLegacyXPC"," enableTelemetry=YES ",
                 local_70,2);
    }
    local_a0 = PTR___NSConcreteStackBlock_1003fb498;
    local_98 = 0xc2000000;
    local_90 = ___67__MobileActivationDaemon_handleActivationInfo_withCompletionBlock___block_invoke
    ;
    puStack_88 = &___block_descriptor_48_e8_32bs_e34_v24__0__NSDictionary_8__NSError_16l;
    ppuVar9 = &local_a0;
    local_80 = param_4;
    lStack_78 = lVar10;
  }
  _maLog("-[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]",1,
         &cf_Activation_legacy_requestedby__);
  if (param_3 == 0) {
    pcVar6 = &cf_Invalidinput_;
    uVar3 = 0x425;
    uVar8 = 0xfffffffffffffffe;
  }
  else {
    IVar4 = dark(param_1);
    uVar5 = _dataMigrationCompleted(IVar4);
    if ((uVar5 & 1) != 0) {
      IVar4 = dark(param_1);
      uVar3 = _data_ark_copy(IVar4,0,&cf_ActivationState);
      pcVar6 = (cfstringStruct *)_isNSString(uVar3);
      if (pcVar6 == (cfstringStruct *)0x0) {
        pcVar6 = &cf_Unactivated;
      }
      IVar4 = objc_stub::isEqualToString_((ID)pcVar6,&cf_Unactivated);
      if ((IVar4 & 1) == 0) {
        uVar3 = _createAndLogError("-[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]"
                                   ,0x434,&cf_com_apple_MobileActivation_ErrorDomain,
                                   0xffffffffffffffff,0,&cf_Deviceisalreadyactivated_____);
      }
      else {
        IVar4 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
        if (IVar4 == 0) {
          uVar3 = _createAndLogError("-[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]"
                                     ,0x43a,&cf_com_apple_MobileActivation_ErrorDomain,
                                     0xffffffffffffffff,0,&cf_Failedtoallocatedictionary_);
        }
        else {
          NSMutableDictionary::setObject_forKeyedSubscript_
                    (IVar4,PTR____kCFBooleanTrue_1003fb198,&cf_UseFactoryCertificates);
          IVar7 = activationNonce(param_1);
          if (IVar7 == 0) {
            uVar3 = _createAndLogError("-[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]"
                                       ,0x449,&cf_com_apple_MobileActivation_ErrorDomain,
                                       0xffffffffffffffff,0,&cf_Invalidactivationnonce_);
          }
          else {
            setActivationNonce_(param_1,0);
            self = activationSessionClientName(param_1);
            IVar2 = objc_stub::isEqualToString_(self,IVar2);
            if ((IVar2 & 1) == 0) {
              activationSessionClientName(param_1);
              uVar3 = _createAndLogError("-[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]"
                                         ,0x450,&cf_com_apple_MobileActivation_ErrorDomain,
                                         0xffffffffffffffff,0,
                                         &cf_Invalidactivationsession_actual_expected_________);
            }
            else {
              NSMutableDictionary::setObject_forKeyedSubscript_
                        (IVar4,IVar7,&cf_ActivationRandomness);
              _dictionary_to_xml(param_3);
              _maLog("-[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]",0,
                     &cf_Activationmessage___);
              IVar2 = dark(param_1);
              local_a8 = 0;
              uVar5 = _handle_activate(IVar2,param_3,IVar4,&local_a8);
              uVar3 = local_a8;
              if ((uVar5 & 1) == 0) {
                IVar2 = dark(param_1);
                _writeSplunkLog(IVar2,3,0xffffffffffffffff,
                                "-[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]"
                                ,0x459,0,&cf___);
                uVar3 = _createAndLogError("-[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]"
                                           ,0x45a,&cf_com_apple_MobileActivation_ErrorDomain,
                                           0xfffffffffffffffe,uVar3,&cf_Failedtoactivatedevice_);
              }
            }
          }
        }
      }
      goto LAB_10032d20c;
    }
    pcVar6 = &cf_DataMigrationnotcomplete_;
    uVar3 = 0x42a;
    uVar8 = 0xffffffffffffffff;
  }
  uVar3 = _createAndLogError("-[MobileActivationDaemon handleActivationInfo:withCompletionBlock:]",
                             uVar3,&cf_com_apple_MobileActivation_ErrorDomain,uVar8,0,pcVar6);
LAB_10032d20c:
  if (ppuVar9 != (undefined **)0x0) {
    (*(code *)ppuVar9[2])(ppuVar9,0,uVar3);
  }
  return;
}

