// function: handleActivationInfoWithSession:activationSignature:completionBlock: @ 10032f218
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x28 bytes */

void MobileActivationDaemon::handleActivationInfoWithSession_activationSignature_completionBlock_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5,undefined4 param_6)

{
  undefined *self;
  int iVar1;
  bool bVar2;
  uint uVar3;
  ID IVar4;
  undefined8 uVar5;
  ID IVar6;
  ulong uVar7;
  cfstringStruct *pcVar8;
  ID IVar9;
  ID IVar10;
  long lVar11;
  undefined8 uVar12;
  long lVar13;
  undefined **ppuVar14;
  ID local_e8;
  ID local_e0;
  ID local_d8;
  undefined *local_d0;
  undefined8 local_c8;
  code *local_c0;
  undefined *puStack_b8;
  ID local_b0;
  long lStack_a8;
  undefined2 local_a0 [8];
  cfstringStruct *local_90;
  long lStack_88;
  cfstringStruct *local_80;
  ID IStack_78;
  long local_70;
  
  local_70 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  IVar4 = callingProcessName(param_1);
  uVar5 = _copySignpostLoggingHandle();
  iVar1 = _os_signpost_enabled(uVar5);
  ppuVar14 = (undefined **)param_5;
  if (iVar1 != 0) {
    lVar13 = -0x11114f4a4d4d1112;
    if (param_3 != 0xeeeeb0b5b2b2eeee) {
      uVar5 = _copySignpostLoggingHandle(0);
      lVar13 = _os_signpost_id_make_with_pointer(uVar5,param_3);
    }
    uVar5 = _copySignpostLoggingHandle(0);
    if ((lVar13 - 1U < 0xfffffffffffffffe) && (iVar1 = _os_signpost_enabled(uVar5), iVar1 != 0)) {
      local_a0[0] = 0;
      __os_signpost_emit_with_name_impl
                (0x100000000,uVar5,1,lVar13,"HandleActivationInfoXPCV2"," enableTelemetry=YES ",
                 local_a0,2);
    }
    local_d0 = PTR___NSConcreteStackBlock_1003fb498;
    local_c8 = 0xc2000000;
    local_c0 = 
    ___94__MobileActivationDaemon_handleActivationInfoWithSession_activationSignature_completionBlock___block_invoke
    ;
    puStack_b8 = &___block_descriptor_48_e8_32bs_e34_v24__0__NSDictionary_8__NSError_16l;
    ppuVar14 = &local_d0;
    local_b0 = param_5;
    lStack_a8 = lVar13;
  }
  _maLog("-[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]"
         ,1,&cf_Activation_session_requestedby__);
  if (param_3 == 0) {
    pcVar8 = &cf_Invalidinput_;
    uVar5 = 0x5d1;
    uVar12 = 0xfffffffffffffffe;
  }
  else {
    IVar6 = dark(param_1);
    uVar7 = _dataMigrationCompleted(IVar6);
    if ((uVar7 & 1) != 0) {
      IVar6 = dark(param_1);
      uVar5 = _data_ark_copy(IVar6,0,&cf_ActivationState);
      pcVar8 = (cfstringStruct *)_isNSString(uVar5);
      if (pcVar8 == (cfstringStruct *)0x0) {
        pcVar8 = &cf_Unactivated;
      }
      IVar6 = objc_stub::isEqualToString_((ID)pcVar8,&cf_Unactivated);
      if ((IVar6 & 1) == 0) {
        IVar4 = _createAndLogError("-[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]"
                                   ,0x5e0,&cf_com_apple_MobileActivation_ErrorDomain,
                                   0xffffffffffffffff,0,&cf_Deviceisalreadyactivated_____);
      }
      else {
        if (param_4 == 0) {
          IVar6 = 0;
        }
        else {
          local_d8 = 0;
          bVar2 = validateActivationDataSignature_activationSignature_withError_
                            (param_1,param_3,param_4,&local_d8);
          IVar6 = local_d8;
          if ((bVar2 & 1) != 0) {
            local_e0 = local_d8;
            lVar13 = _getSessionActivationRecordFromData(param_3,&local_e0);
            IVar6 = local_e0;
            if (lVar13 == 0) {
              IVar4 = _createAndLogError("-[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]"
                                         ,0x5eb,&cf_com_apple_MobileActivation_ErrorDomain,
                                         0xfffffffffffffffe,local_e0,
                                         &cf_Failedtoextractactivationrecord_);
            }
            else {
              IVar9 = activationNonce(param_1);
              if (IVar9 == 0) {
                IVar4 = _createAndLogError("-[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]"
                                           ,0x5f1,&cf_com_apple_MobileActivation_ErrorDomain,
                                           0xffffffffffffffff,0,&cf_Invalidactivationnonce_);
              }
              else {
                setActivationNonce_(param_1,0);
                IVar10 = activationSessionClientName(param_1);
                IVar4 = objc_stub::isEqualToString_(IVar10,IVar4);
                if ((IVar4 & 1) == 0) {
                  activationSessionClientName(param_1);
                  IVar4 = _createAndLogError("-[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]"
                                             ,0x5f8,&cf_com_apple_MobileActivation_ErrorDomain,
                                             0xffffffffffffffff,0,
                                             &cf_Invalidactivationsession_actual_expected_________);
                }
                else {
                  local_80 = &cf_ActivationRandomness;
                  IStack_78 = IVar9;
                  IVar4 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                    ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&IStack_78,
                                     &local_80,1);
                  IVar4 = NSDictionary::mutableCopy(IVar4);
                  self = PTR__OBJC_CLASS___NSNumber_1003fb240;
                  dark(param_1);
                  lVar11 = _copy_activation_record();
                  IVar9 = NSNumber::numberWithInt_((ID)self,(ulong)(lVar11 != 0));
                  NSDictionary::setObject_forKeyedSubscript_(IVar4,IVar9,&cf_UseCommittedUIK);
                  _dictionary_to_xml(lVar13);
                  _maLog("-[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]"
                         ,0,&cf_Activationmessage___);
                  IVar9 = dark(param_1);
                  local_90 = &cf_ActivationRecord;
                  lStack_88 = lVar13;
                  IVar10 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                     ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&lStack_88,
                                      &local_90,1);
                  local_e8 = IVar6;
                  uVar3 = _handle_activate(IVar9,IVar10,IVar4,&local_e8);
                  IVar4 = local_e8;
                  if ((uVar3 & 1) == 0) {
                    IVar6 = dark(param_1);
                    _writeSplunkLog(IVar6,4,0xffffffffffffffff,
                                    "-[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]"
                                    ,0x60a,0,&cf___);
                    IVar4 = _createAndLogError("-[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]"
                                               ,0x60b,&cf_com_apple_MobileActivation_ErrorDomain,
                                               0xffffffffffffffff,IVar4,&cf_Failedtoactivatedevice_)
                    ;
                  }
                  else {
                    iVar1 = _device_supports_dcrt_oob(0);
                    if (iVar1 != 0) {
                      IVar6 = dark(param_1);
                      IVar9 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_DCRT_OOB);
                      _scheduleXPCActivity(IVar6,IVar9,5,1,0x4000,0x1000,&___block_literal_global);
                      IVar6 = dark(param_1);
                      IVar9 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_SDCRT_OOB);
                      _scheduleXPCActivity
                                (IVar6,IVar9,5,1,0x4000,0x1000,&___block_literal_global_366);
                    }
                  }
                }
              }
            }
            goto LAB_10032f878;
          }
        }
        IVar4 = _createAndLogError("-[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]"
                                   ,0x5e5,&cf_com_apple_MobileActivation_ErrorDomain,
                                   0xffffffffffffffff,IVar6,&cf_Invalidactivationsignature_);
      }
      goto LAB_10032f878;
    }
    pcVar8 = &cf_DataMigrationnotcomplete_;
    uVar5 = 0x5d6;
    uVar12 = 0xffffffffffffffff;
  }
  IVar4 = _createAndLogError("-[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]"
                             ,uVar5,&cf_com_apple_MobileActivation_ErrorDomain,uVar12,0,pcVar8);
LAB_10032f878:
  if (ppuVar14 != (undefined **)0x0) {
    (*(code *)ppuVar14[2])(ppuVar14,0,IVar4);
  }
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_70) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return;
}

