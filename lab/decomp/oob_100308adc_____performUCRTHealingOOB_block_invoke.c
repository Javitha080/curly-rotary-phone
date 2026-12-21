// function: ____performUCRTHealingOOB_block_invoke @ 100308adc
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */

void ____performUCRTHealingOOB_block_invoke(long param_1)

{
  undefined *self;
  byte bVar1;
  int iVar2;
  ID IVar3;
  ID IVar4;
  long lVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  undefined8 uVar9;
  ID IVar10;
  long lVar11;
  ID IVar12;
  ID IVar13;
  long lVar14;
  undefined8 uVar15;
  long lVar16;
  cfstringStruct *pcVar17;
  undefined8 in_x6;
  undefined8 in_x7;
  undefined8 *puVar18;
  double extraout_d0;
  undefined *puStack_268;
  undefined8 local_260;
  code *local_258;
  undefined *puStack_250;
  long local_248;
  long local_240;
  undefined8 local_238;
  ID local_230;
  ID local_228;
  undefined8 local_220;
  undefined8 *local_218;
  undefined8 *local_210;
  undefined8 *local_208;
  undefined8 *local_200;
  undefined8 *local_1f8;
  undefined8 *puStack_1f0;
  undefined8 local_1e8;
  undefined8 local_1e0;
  undefined8 local_1d8;
  undefined8 local_1d0;
  undefined8 local_1c8;
  undefined8 local_1c0;
  undefined8 local_1b8;
  undefined8 *local_1b0;
  undefined8 local_1a8;
  undefined8 local_1a0;
  undefined8 local_198;
  undefined8 *local_190;
  undefined8 local_188;
  undefined8 local_180;
  undefined8 local_178;
  undefined8 *local_170;
  undefined8 local_168;
  code *local_160;
  code *local_158;
  undefined8 local_150;
  undefined8 local_148;
  undefined8 *local_140;
  undefined8 local_138;
  code *local_130;
  code *local_128;
  undefined8 local_120;
  undefined8 local_118;
  undefined8 *puStack_110;
  undefined8 local_108;
  code *local_100;
  code *local_f8;
  undefined8 local_f0;
  undefined8 local_e8;
  undefined8 *local_e0;
  undefined8 local_d8;
  code *local_d0;
  code *local_c8;
  undefined8 local_c0;
  cfstringStruct *local_b8;
  cfstringStruct *pcStack_b0;
  cfstringStruct *local_a8;
  cfstringStruct *pcStack_a0;
  cfstringStruct *local_98;
  cfstringStruct *local_90;
  cfstringStruct *pcStack_88;
  undefined **local_80;
  undefined *puStack_78;
  long local_70;
  
  local_70 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  local_e0 = &local_e8;
  local_e8 = 0;
  local_d8 = 0x3032000000;
  local_d0 = ___Block_byref_object_copy_;
  local_c8 = ___Block_byref_object_dispose_;
  local_c0 = 0;
  puStack_110 = &local_118;
  local_118 = 0;
  local_108 = 0x3032000000;
  local_100 = ___Block_byref_object_copy_;
  local_f8 = ___Block_byref_object_dispose_;
  local_f0 = 0;
  local_140 = &local_148;
  local_148 = 0;
  local_138 = 0x3032000000;
  local_130 = ___Block_byref_object_copy_;
  local_128 = ___Block_byref_object_dispose_;
  local_120 = 0;
  local_170 = &local_178;
  local_178 = 0;
  local_168 = 0x3032000000;
  local_160 = ___Block_byref_object_copy_;
  local_158 = ___Block_byref_object_dispose_;
  local_150 = 0;
  local_190 = &local_198;
  local_198 = 0;
  local_188 = 0x2020000000;
  local_180 = 0xffffffffffffffff;
  local_1b0 = &local_1b8;
  local_1b8 = 0;
  local_1a8 = 0x2020000000;
  local_1a0 = 0;
  if (((*(long *)(param_1 + 0x20) == 0) || (*(long *)(param_1 + 0x28) == 0)) ||
     (*(long *)(param_1 + 0x38) == 0)) {
    uVar9 = _createMobileActivationError
                      ("_performUCRTHealingOOB_block_invoke",0x1fd,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                       &cf_Invalidinput_s__);
  }
  else {
    IVar3 = _objc_alloc(PTR__OBJC_CLASS___NSUserDefaults_1003fb180);
    IVar3 = NSUserDefaults::persistentDomainForName_(IVar3,&cf_com_apple_mobileactivationd);
    IVar4 = objc_stub::objectForKeyedSubscript_(*(ID *)(param_1 + 0x30),&cf_PromptForCredentials);
    if ((IVar4 == 0) || (lVar5 = _isNSNumber(IVar4), lVar5 != 0)) {
      IVar6 = objc_stub::objectForKeyedSubscript_
                        (*(ID *)(param_1 + 0x30),&cf_ActivationLockUsername);
      if ((IVar6 == 0) || (lVar5 = _isNSString(IVar6), lVar5 != 0)) {
        IVar7 = objc_stub::objectForKeyedSubscript_(*(ID *)(param_1 + 0x30),&cf_ActivationLockPET);
        if ((IVar7 == 0) || (lVar5 = _isNSString(IVar7), lVar5 != 0)) {
          IVar8 = objc_stub::objectForKeyedSubscript_
                            (*(ID *)(param_1 + 0x30),&cf_NetworkTimeoutInterval);
          lVar5 = _isNSNumber(IVar8);
          if (lVar5 == 0) {
            IVar8 = 0;
          }
          else {
            IVar8 = objc_stub::objectForKeyedSubscript_
                              (*(ID *)(param_1 + 0x30),&cf_NetworkTimeoutInterval);
            objc_stub::doubleValue(IVar8);
            if (extraout_d0 <= 0.0) {
              uVar9 = _createMobileActivationError
                                ("_performUCRTHealingOOB_block_invoke",0x218,
                                 &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                                 &cf_Invalidnetworktimeoutrequested___,in_x6,in_x7,IVar8);
              goto LAB_100308e40;
            }
          }
          IVar10 = objc_stub::objectForKeyedSubscript_(*(ID *)(param_1 + 0x30),&cf_UseCommittedUIK);
          if ((IVar10 == 0) || (lVar5 = _isNSNumber(IVar10), lVar5 != 0)) {
            IVar10 = objc_stub::boolValue(IVar10);
            if ((IVar10 & 1) == 0) {
              puVar18 = local_e0 + 5;
              local_1c0 = *puVar18;
              iVar2 = _libaks_system_key_operate(2,1,&local_1c0);
              *puVar18 = local_1c0;
              if (iVar2 != 0) {
                _maLog("_performUCRTHealingOOB_block_invoke",0,&cf_UIKbumped_);
                goto LAB_1003090c0;
              }
              pcVar17 = &cf_FailedtobumpUIK_;
              uVar9 = 0x225;
            }
            else {
LAB_1003090c0:
              puVar18 = local_e0 + 5;
              local_1c8 = *puVar18;
              lVar5 = _create_ucrt_info(*(undefined8 *)(param_1 + 0x20),
                                        *(undefined8 *)(param_1 + 0x30),&local_1c8);
              *puVar18 = local_1c8;
              if (lVar5 != 0) {
                puVar18 = local_e0 + 5;
                local_1d0 = *puVar18;
                lVar11 = _createReferenceKeyBlob(0,1,0,&local_1d0);
                *puVar18 = local_1d0;
                local_1b0[3] = lVar11;
                puVar18 = local_e0 + 5;
                uVar9 = *puVar18;
                if (lVar11 == 0) {
                  pcVar17 = &cf_Failedtocreatereferencekey_;
                  uVar15 = 0x235;
                }
                else {
                  local_1d8 = uVar9;
                  lVar11 = _security_create_external_representation(lVar11,0,&local_1d8);
                  self = PTR__OBJC_CLASS___NSMutableDictionary_1003fb160;
                  *puVar18 = local_1d8;
                  if (lVar11 != 0) {
                    local_90 = &cf_Validity;
                    pcStack_88 = &cf_scrtAttestation;
                    local_80 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9e20;
                    puStack_78 = PTR____kCFBooleanTrue_1003fb198;
                    IVar10 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                       ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_80,
                                        &local_90,2);
                    IVar10 = NSMutableDictionary::dictionaryWithDictionary_((ID)self,IVar10);
                    if (IVar8 != 0) {
                      NSMutableDictionary::setObject_forKeyedSubscript_
                                (IVar10,IVar8,&cf_NetworkTimeoutInterval);
                    }
                    IVar12 = _objc_alloc(PTR__OBJC_CLASS___NSMutableArray_1003fb150);
                    local_b8 = &cf_1_2_840_113635_100_8_3;
                    pcStack_b0 = &cf_1_2_840_113635_100_10_1;
                    local_a8 = &cf_1_2_840_113635_100_8_4;
                    pcStack_a0 = &cf_1_2_840_113635_100_8_5;
                    local_98 = &cf_1_2_840_113635_100_8_7;
                    IVar13 = NSArray::arrayWithObjects_count_
                                       ((ID)PTR__OBJC_CLASS___NSArray_1003fb118,&local_b8,5);
                    IVar12 = NSMutableArray::initWithArray_(IVar12,IVar13);
                    NSMutableDictionary::setObject_forKeyedSubscript_
                              (IVar10,IVar12,&cf_OIDSToInclude);
                    puVar18 = local_e0 + 5;
                    local_1e0 = *puVar18;
                    bVar1 = _FindMyDeviceIsEnabled(&local_1e0);
                    *puVar18 = local_1e0;
                    if (((bVar1 & 1) == 0) && (lVar16 = local_e0[5], lVar16 != 0)) {
                      pcVar17 = &cf_FailedtoqueryFindMystate_;
                      uVar9 = 0x251;
                    }
                    else {
                      IVar4 = objc_stub::boolValue(IVar4);
                      puVar18 = local_e0 + 5;
                      local_1e8 = *puVar18;
                      lVar14 = _copyTokenForActivationLock(IVar6,IVar7,IVar4,0,&local_1e8);
                      *puVar18 = local_1e8;
                      lVar16 = local_e0[5];
                      if ((lVar14 == 0 & bVar1) != 1) {
                        local_e0[5] = 0;
                        puStack_268 = PTR___NSConcreteStackBlock_1003fb498;
                        local_260 = 0xc2000000;
                        local_258 = ____performUCRTHealingOOB_block_invoke_2;
                        puStack_250 = &
                                      ___block_descriptor_128_e8_32s40s48s56s64s72bs80r88r96r104r112r120r_e34_v24__0__NSDictionary_8__NSError_16l
                        ;
                        local_218 = &local_e8;
                        local_210 = &local_1b8;
                        local_208 = &local_118;
                        local_238 = *(undefined8 *)(param_1 + 0x28);
                        local_200 = &local_178;
                        local_1f8 = &local_148;
                        puStack_1f0 = &local_198;
                        local_220 = *(undefined8 *)(param_1 + 0x38);
                        local_248 = lVar14;
                        local_240 = lVar5;
                        local_230 = IVar8;
                        local_228 = IVar3;
                        _issueClientCertificateWithReferenceKey
                                  (*(undefined8 *)(param_1 + 0x20),*(undefined8 *)(param_1 + 0x28),
                                   lVar11,0,IVar10,&puStack_268);
                        goto LAB_100308ea0;
                      }
                      pcVar17 = &cf_Failedtoretrieveauthtoken_;
                      uVar9 = 599;
                    }
                    uVar9 = _createMobileActivationError
                                      ("_performUCRTHealingOOB_block_invoke",uVar9,
                                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff
                                       ,lVar16,pcVar17);
                    goto LAB_100308e40;
                  }
                  uVar9 = 0;
                  pcVar17 = &cf_FailedtoencodeRKasdata_;
                  uVar15 = 0x23b;
                }
                uVar9 = _createMobileActivationError
                                  ("_performUCRTHealingOOB_block_invoke",uVar15,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                   uVar9,pcVar17);
                goto LAB_100308e40;
              }
              pcVar17 = &cf_FailedtocreateUCRTinfo_;
              uVar9 = 0x22f;
            }
            uVar9 = _createMobileActivationError
                              ("_performUCRTHealingOOB_block_invoke",uVar9,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                               local_e0[5],pcVar17);
          }
          else {
            uVar9 = _createMobileActivationError
                              ("_performUCRTHealingOOB_block_invoke",0x21f,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                               &cf_Invalidoption_____,in_x6,in_x7,&cf_UseCommittedUIK);
          }
        }
        else {
          uVar9 = _createAndLogError("_performUCRTHealingOOB_block_invoke",0x211,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0
                                     ,&cf_Invalidoption_____,in_x6,in_x7,&cf_ActivationLockPET);
        }
      }
      else {
        uVar9 = _createAndLogError("_performUCRTHealingOOB_block_invoke",0x20b,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                                   &cf_Invalidoption_____,in_x6,in_x7,&cf_ActivationLockUsername);
      }
    }
    else {
      uVar9 = _createAndLogError("_performUCRTHealingOOB_block_invoke",0x205,
                                 &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                                 &cf_Invalidoption_____,in_x6,in_x7,&cf_PromptForCredentials);
    }
  }
LAB_100308e40:
  local_e0[5] = uVar9;
  lVar5 = *(long *)(param_1 + 0x38);
  if (lVar5 != 0) {
    (**(code **)(lVar5 + 0x10))(lVar5,local_170[5],local_140[5],local_190[3],local_e0[5]);
  }
  if (local_1b0[3] != 0) {
    _CFRelease();
  }
  local_1b0[3] = 0;
LAB_100308ea0:
  __Block_object_dispose(&local_1b8,8);
  __Block_object_dispose(&local_198,8);
  __Block_object_dispose(&local_178,8);
  __Block_object_dispose(&local_148,8);
  __Block_object_dispose(&local_118,8);
  __Block_object_dispose(&local_e8,8);
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 == local_70) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  ___stack_chk_fail(0);
}

