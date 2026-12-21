// function: ___82-[MobileActivationDaemon_createTunnel1ActivationInfo:options:withCompletionBlock:]_block_invoke.202 @ 10032aee0
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */

void ___82__MobileActivationDaemon_createTunnel1ActivationInfo_options_withCompletionBlock___block_invoke_202
               (long param_1)

{
  undefined *self;
  int iVar1;
  ID IVar2;
  ulong uVar3;
  ID IVar4;
  ID IVar5;
  long lVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  cfstringStruct *pcVar9;
  undefined8 in_x7;
  long *plVar10;
  undefined8 *puVar11;
  undefined *local_1e0;
  undefined8 local_1d8;
  code *local_1d0;
  undefined *puStack_1c8;
  undefined8 local_1c0;
  ID local_1b8;
  long local_1b0;
  undefined8 *puStack_1a8;
  undefined8 *local_1a0;
  undefined8 *local_198;
  undefined8 *puStack_190;
  undefined8 *local_188;
  undefined8 local_180;
  undefined8 local_178;
  undefined8 local_170;
  undefined8 local_168;
  undefined8 local_160;
  undefined8 *puStack_158;
  undefined8 local_150;
  undefined4 local_148;
  undefined8 local_140;
  undefined8 *local_138;
  undefined8 local_130;
  undefined4 local_128;
  undefined8 local_120;
  undefined8 *local_118;
  undefined8 local_110;
  undefined8 local_108;
  undefined8 local_100;
  undefined8 *local_f8;
  undefined8 local_f0;
  undefined4 local_e8;
  undefined8 local_e0;
  undefined8 *local_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  cfstringStruct *local_c0;
  cfstringStruct *pcStack_b8;
  cfstringStruct *local_b0;
  cfstringStruct *local_a8;
  cfstringStruct *local_a0;
  ID local_98;
  ID local_90;
  ID local_88;
  ID local_80;
  ID local_78;
  long local_70;
  
  local_70 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  local_d8 = &local_e0;
  local_e0 = 0;
  local_d0 = 0x2020000000;
  local_c8 = 0;
  local_f8 = &local_100;
  local_100 = 0;
  local_f0 = 0x2020000000;
  local_e8 = 0;
  local_118 = &local_120;
  local_120 = 0;
  local_110 = 0x2020000000;
  local_108 = 0;
  local_138 = &local_140;
  local_140 = 0;
  local_130 = 0x2020000000;
  local_128 = 0;
  puStack_158 = &local_160;
  local_160 = 0;
  local_150 = 0x2020000000;
  local_148 = 0;
  IVar2 = objc_stub::dark(*(ID *)(param_1 + 0x20));
  uVar3 = _dataMigrationCompleted(IVar2);
  if ((uVar3 & 1) == 0) {
    uVar7 = _createAndLogError("-[MobileActivationDaemon createTunnel1ActivationInfo:options:withCompletionBlock:]_block_invoke"
                               ,0x2c1,&cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                               0,&cf_DataMigrationnotcomplete_);
LAB_10032b524:
    *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x48) + 8) + 0x28) = uVar7;
  }
  else {
    IVar2 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
    if (IVar2 == 0) {
      uVar7 = _createAndLogError("-[MobileActivationDaemon createTunnel1ActivationInfo:options:withCompletionBlock:]_block_invoke"
                                 ,0x2c7,&cf_com_apple_MobileActivation_ErrorDomain,
                                 0xffffffffffffffff,0,&cf_Failedtoallocatedictionary_);
      goto LAB_10032b524;
    }
    if (*(long *)(param_1 + 0x28) != 0) {
      NSMutableDictionary::addEntriesFromDictionary_(IVar2);
    }
    IVar4 = NSNumber::numberWithBool_
                      ((ID)PTR__OBJC_CLASS___NSNumber_1003fb240,(ulong)*(byte *)(param_1 + 0x50));
    NSMutableDictionary::setObject_forKeyedSubscript_(IVar2,IVar4,&cf_UseCommittedUIK);
    if (*(long *)(param_1 + 0x30) == 0) {
      uVar7 = _createAndLogError("-[MobileActivationDaemon createTunnel1ActivationInfo:options:withCompletionBlock:]_block_invoke"
                                 ,0x2d9,&cf_com_apple_MobileActivation_ErrorDomain,
                                 0xffffffffffffffff,
                                 *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x48) + 8) + 0x28),
                                 &cf_Failedtocreateactivationnonce_);
      goto LAB_10032b524;
    }
    NSMutableDictionary::setObject_forKeyedSubscript_
              (IVar2,*(long *)(param_1 + 0x30),&cf_ActivationRandomness);
    plVar10 = (long *)(param_1 + 0x48);
    puVar11 = (undefined8 *)(*(long *)(*plVar10 + 8) + 0x28);
    local_168 = *puVar11;
    IVar5 = objc_stub::handleSessionResponse_withError_
                      (*(ID *)(param_1 + 0x20),*(undefined8 *)(param_1 + 0x38),&local_168);
    *puVar11 = local_168;
    if ((int)IVar5 == 0) {
      pcVar9 = &cf_Failedtoestablishsession_;
      uVar7 = 0x2e0;
LAB_10032b4ec:
      uVar7 = _createAndLogError("-[MobileActivationDaemon createTunnel1ActivationInfo:options:withCompletionBlock:]_block_invoke"
                                 ,uVar7,&cf_com_apple_MobileActivation_ErrorDomain,
                                 0xffffffffffffffff,*(undefined8 *)(*(long *)(*plVar10 + 8) + 0x28),
                                 pcVar9);
      goto LAB_10032b524;
    }
    IVar4 = NSNumber::boolValue(IVar4);
    if ((IVar4 & 1) == 0) {
      puVar11 = (undefined8 *)(*(long *)(*plVar10 + 8) + 0x28);
      local_170 = *puVar11;
      iVar1 = _libaks_system_key_operate(2,1,&local_170);
      *puVar11 = local_170;
      if (iVar1 == 0) {
        pcVar9 = &cf_FailedtobumpUIK_;
        uVar7 = 0x2e6;
        goto LAB_10032b4ec;
      }
      _maLog("-[MobileActivationDaemon createTunnel1ActivationInfo:options:withCompletionBlock:]_block_invoke"
             ,0,&cf_UIKbumped_);
    }
    IVar4 = objc_stub::dark(*(ID *)(param_1 + 0x20));
    puVar11 = (undefined8 *)(*(long *)(*plVar10 + 8) + 0x28);
    local_178 = *puVar11;
    IVar2 = _create_activation_info(IVar4,IVar2,&local_178);
    *puVar11 = local_178;
    if (IVar2 == 0) {
      IVar2 = objc_stub::dark(*(ID *)(param_1 + 0x20));
      _writeSplunkLog(IVar2,2,0xffffffffffffffff,
                      "-[MobileActivationDaemon createTunnel1ActivationInfo:options:withCompletionBlock:]_block_invoke"
                      ,0x2f0,0,&cf___,in_x7,*(undefined8 *)(*(long *)(*plVar10 + 8) + 0x28));
      pcVar9 = &cf_Failedtocreateactivationinfo_;
      uVar7 = 0x2f1;
      goto LAB_10032b4ec;
    }
    IVar4 = objc_stub::objectForKeyedSubscript_(IVar2);
    lVar6 = _isNSData(IVar4);
    if (lVar6 == 0) {
LAB_10032b670:
      pcVar9 = &cf_Invalidactivationrecord_;
      uVar8 = 0xfffffffffffffffe;
      uVar7 = 0x2fa;
LAB_10032b680:
      uVar7 = _createAndLogError("-[MobileActivationDaemon createTunnel1ActivationInfo:options:withCompletionBlock:]_block_invoke"
                                 ,uVar7,&cf_com_apple_MobileActivation_ErrorDomain,uVar8,0,pcVar9);
      goto LAB_10032b524;
    }
    IVar4 = objc_stub::objectForKeyedSubscript_(IVar2);
    lVar6 = _isNSData(IVar4);
    if (lVar6 == 0) goto LAB_10032b670;
    IVar4 = objc_stub::objectForKeyedSubscript_(IVar2);
    lVar6 = _isNSData(IVar4);
    if (lVar6 == 0) goto LAB_10032b670;
    IVar4 = objc_stub::objectForKeyedSubscript_(IVar2);
    lVar6 = _isNSData(IVar4);
    if (lVar6 == 0) goto LAB_10032b670;
    IVar4 = objc_stub::objectForKeyedSubscript_(IVar2);
    lVar6 = _isNSData(IVar4);
    self = PTR__OBJC_CLASS___NSPropertyListSerialization_1003fb248;
    if (lVar6 == 0) goto LAB_10032b670;
    if (*(long *)(param_1 + 0x28) != 0) {
      IVar4 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_ActivationInfoXML);
      lVar6 = *(long *)(*plVar10 + 8);
      local_180 = 0;
      IVar4 = NSPropertyListSerialization::propertyListWithData_options_format_error_
                        ((ID)self,IVar4,0,0,&local_180);
      *(undefined8 *)(lVar6 + 0x28) = local_180;
      if (IVar4 != 0) {
        IVar5 = objc_stub::objectForKeyedSubscript_(*(ID *)(param_1 + 0x28),&cf_ActivationLockInfo);
        lVar6 = _isNSString(IVar5);
        if (lVar6 != 0) {
          IVar4 = NSPropertyListSerialization::objectForKeyedSubscript_
                            (IVar4,&cf_ActivationLockInfo);
          lVar6 = _isNSString(IVar4);
          if (lVar6 == 0) {
            uVar7 = _createAndLogError("-[MobileActivationDaemon createTunnel1ActivationInfo:options:withCompletionBlock:]_block_invoke"
                                       ,0x308,&cf_com_apple_MobileActivation_ErrorDomain,
                                       0xffffffffffffffff,0,&cf_Missingactivationlockdata_);
            goto LAB_10032b524;
          }
        }
        goto LAB_10032b6d0;
      }
      pcVar9 = &cf_Failedtoconvertdatatodictionary_;
      uVar8 = 0xffffffffffffffff;
      uVar7 = 0x303;
      goto LAB_10032b680;
    }
LAB_10032b6d0:
    IVar4 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_ActivationInfoXML);
    IVar5 = _objc_alloc(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
    local_c0 = &cf_ActivationInfoXML;
    pcStack_b8 = &cf_FairPlaySignature;
    local_98 = IVar4;
    local_90 = objc_stub::objectForKeyedSubscript_(IVar2);
    local_b0 = &cf_FairPlayCertChain;
    local_88 = objc_stub::objectForKeyedSubscript_(IVar2);
    local_a8 = &cf_RKCertification;
    local_80 = objc_stub::objectForKeyedSubscript_(IVar2);
    local_a0 = &cf_RKSignature;
    local_78 = objc_stub::objectForKeyedSubscript_(IVar2);
    IVar2 = NSDictionary::dictionaryWithObjects_forKeys_count_
                      ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_98,&local_c0,5);
    IVar2 = NSMutableDictionary::initWithDictionary_(IVar5,IVar2);
    IVar5 = objc_stub::sessionQueue(*(ID *)(param_1 + 0x20));
    local_1e0 = PTR___NSConcreteStackBlock_1003fb498;
    local_1d8 = 0xc2000000;
    local_1b0 = *(long *)(param_1 + 0x48);
    local_1d0 = 
    ___82__MobileActivationDaemon_createTunnel1ActivationInfo_options_withCompletionBlock___block_invoke_2
    ;
    puStack_1c8 = &___block_descriptor_96_e8_32s40s48r56r64r72r80r88r_e5_v8__0l;
    local_1c0 = *(undefined8 *)(param_1 + 0x20);
    puStack_1a8 = &local_160;
    local_1a0 = &local_e0;
    local_198 = &local_100;
    puStack_190 = &local_120;
    local_188 = &local_140;
    local_1b8 = IVar4;
    _dispatch_sync(IVar5,&local_1e0);
    if (*(long *)(*(long *)(*(long *)(param_1 + 0x48) + 8) + 0x28) == 0) {
      IVar4 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
      IVar4 = NSData::initWithBytes_length_(IVar4,local_118[3],(ulong)*(uint *)(local_138 + 3));
      NSMutableDictionary::setObject_forKeyedSubscript_(IVar2,IVar4,&cf_serverKP);
      IVar4 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
      IVar4 = NSData::initWithBytes_length_(IVar4,local_d8[3],(ulong)*(uint *)(local_f8 + 3));
      NSMutableDictionary::setObject_forKeyedSubscript_(IVar2,IVar4,&cf_signActRequest);
      _dictionary_to_xml(IVar2);
      _maLog("-[MobileActivationDaemon createTunnel1ActivationInfo:options:withCompletionBlock:]_block_invoke"
             ,0,&cf_Activationinfo___);
      goto LAB_10032b548;
    }
  }
  IVar2 = 0;
LAB_10032b548:
  if (local_d8[3] != 0) {
    _ewFHQ();
  }
  if (local_118[3] != 0) {
    _ewFHQ();
  }
  lVar6 = *(long *)(param_1 + 0x40);
  if (lVar6 != 0) {
    (**(code **)(lVar6 + 0x10))
              (lVar6,IVar2,*(undefined8 *)(*(long *)(*(long *)(param_1 + 0x48) + 8) + 0x28));
  }
  __Block_object_dispose(&local_160,8);
  __Block_object_dispose(&local_140,8);
  __Block_object_dispose(&local_120,8);
  __Block_object_dispose(&local_100,8);
  __Block_object_dispose(&local_e0,8);
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_70) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return;
}

