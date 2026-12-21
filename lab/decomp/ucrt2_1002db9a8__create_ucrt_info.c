// function: _create_ucrt_info @ 1002db9a8
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

ID _create_ucrt_info(long param_1,ID param_2,undefined8 *param_3)

{
  undefined *self;
  undefined8 uVar1;
  ID IVar2;
  long lVar3;
  ID IVar4;
  long lVar5;
  long lVar6;
  long lVar7;
  long lVar8;
  long lVar9;
  long lVar10;
  long lVar11;
  undefined8 in_x6;
  undefined8 in_x7;
  undefined4 uVar12;
  undefined1 auVar13 [16];
  undefined8 local_160;
  undefined8 local_118;
  undefined8 local_110;
  undefined8 local_108;
  undefined8 local_100;
  undefined8 local_f8;
  undefined8 local_f0;
  undefined8 local_e8;
  undefined8 local_e0;
  long local_d8;
  cfstringStruct *local_d0;
  cfstringStruct *pcStack_c8;
  cfstringStruct *local_c0;
  ID local_b8;
  long lStack_b0;
  long local_a8;
  cfstringStruct *local_a0;
  cfstringStruct *pcStack_98;
  cfstringStruct *local_90;
  long local_88;
  long lStack_80;
  long local_78;
  long local_70;
  
  local_70 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  local_d8 = 0;
  if (param_1 == 0) {
    local_160 = _createMobileActivationError
                          ("create_ucrt_info",0x4b2,&cf_com_apple_MobileActivation_ErrorDomain,
                           0xfffffffffffffffe,0,&cf_Invalidinput_);
LAB_1002dbacc:
    IVar2 = 0;
    goto LAB_1002dbdfc;
  }
  if (param_2 == 0) {
    IVar2 = 0;
  }
  else {
    IVar2 = objc_stub::objectForKeyedSubscript_(param_2,&cf_UseCommittedUIK);
    if ((IVar2 != 0) && (lVar3 = _isNSNumber(IVar2), lVar3 == 0)) {
      local_160 = _createMobileActivationError
                            ("create_ucrt_info",0x4c1,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xfffffffffffffffe,0,&cf_Invalidoption_____,in_x6,in_x7,
                             &cf_UseCommittedUIK);
      goto LAB_1002dbacc;
    }
  }
  IVar4 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
  IVar4 = GestaltHlpr::copyAnswer_(IVar4,(__CFString *)&cf_HasPKA);
  lVar3 = _isNSNumber(IVar4);
  if (lVar3 == 0) {
    local_160 = _createMobileActivationError
                          ("create_ucrt_info",0x4c8,&cf_com_apple_MobileActivation_ErrorDomain,
                           0xffffffffffffffff,0,&cf_FailedtoretrievePKAstate_);
  }
  else {
    IVar2 = objc_stub::boolValue(IVar2);
    uVar12 = 2;
    if ((int)IVar2 == 0) {
      uVar12 = 3;
    }
    local_e0 = 0;
    lVar3 = _security_copy_system_key(uVar12,0,&local_e0);
    uVar1 = local_e0;
    if (lVar3 == 0) {
      local_160 = _createMobileActivationError
                            ("create_ucrt_info",0x4d1,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,local_e0,&cf_FailedtocopyUIK_);
    }
    else {
      lVar5 = _SecAccessControlCreateWithFlags
                        (0,*(undefined8 *)
                            PTR__kSecAttrAccessibleAlwaysThisDeviceOnlyPrivate_1003fb2c0,0x40000000,
                         &local_d8);
      if (lVar5 != 0) {
        IVar2 = objc_stub::boolValue(IVar4);
        local_e8 = uVar1;
        lVar6 = _createReferenceKeyBlob(lVar5,IVar2,0,&local_e8);
        if (lVar6 == 0) {
          local_160 = _createMobileActivationError
                                ("create_ucrt_info",0x4e0,&cf_com_apple_MobileActivation_ErrorDomain
                                 ,0xffffffffffffffff,local_e8,&cf_Failedtocreaterefkey_);
LAB_1002dc014:
          IVar2 = 0;
        }
        else {
          local_f0 = local_e8;
          lVar7 = _security_create_attestation(lVar6,lVar3,&local_f0);
          if (lVar7 == 0) {
            local_160 = _createMobileActivationError
                                  ("create_ucrt_info",0x4e8,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffff5,
                                   local_f0,&cf_FailedtoattestrefkeytoUIK_);
            goto LAB_1002dc014;
          }
          local_f8 = local_f0;
          lVar8 = _copy_uik_certificate_info(param_2,&local_f8);
          if (lVar8 == 0) {
            local_160 = _createMobileActivationError
                                  ("create_ucrt_info",0x50b,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                   local_f8,&cf_FailedtocopyUIKcertificationinfo_);
            goto LAB_1002dc014;
          }
          local_100 = local_f8;
          lVar9 = _copy_device_id_info(0,&local_100);
          if (lVar9 == 0) {
            local_160 = _createMobileActivationError
                                  ("create_ucrt_info",0x513,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                   local_100,&cf_Failedtocopydeviceidinfo_);
            goto LAB_1002dc014;
          }
          local_108 = local_100;
          lVar10 = _copy_device_info(0,&local_108);
          uVar1 = local_108;
          if (lVar10 == 0) {
            local_160 = _createMobileActivationError
                                  ("create_ucrt_info",0x51b,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                   local_108,&cf_Failedtocopydeviceinfo_);
            goto LAB_1002dc014;
          }
          auVar13 = _is_product_cellular(0);
          if (auVar13._0_4_ == 0) {
            lVar11 = 0;
          }
          else {
            local_110 = uVar1;
            lVar11 = _copy_baseband_request_info(auVar13._0_8_,auVar13._8_8_,&local_110);
            if (lVar11 == 0) {
              local_160 = _createMobileActivationError
                                    ("create_ucrt_info",0x526,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     local_110,&cf_Failedtocopybasebandrequestinfo_);
              goto LAB_1002dc014;
            }
          }
          self = PTR__OBJC_CLASS___NSMutableDictionary_1003fb160;
          local_a0 = &cf_DeviceID;
          pcStack_98 = &cf_DeviceInfo;
          local_90 = &cf_UIKCertification;
          local_88 = lVar9;
          lStack_80 = lVar10;
          local_78 = lVar8;
          IVar2 = NSDictionary::dictionaryWithObjects_forKeys_count_
                            ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_88,&local_a0,3);
          IVar2 = NSMutableDictionary::dictionaryWithDictionary_((ID)self,IVar2);
          if (lVar11 != 0) {
            NSMutableDictionary::setObject_forKeyedSubscript_(IVar2,lVar11,&cf_BasebandRequestInfo);
          }
          local_118 = 0;
          IVar2 = NSPropertyListSerialization::dataWithPropertyList_format_options_error_
                            ((ID)PTR__OBJC_CLASS___NSPropertyListSerialization_1003fb248,IVar2,100,0
                             ,&local_118);
          local_160 = local_118;
          if (IVar2 == 0) {
            local_160 = _createMobileActivationError
                                  ("create_ucrt_info",0x546,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                   local_118,&cf_Couldnotconvertdictionarytoxmldata_);
LAB_1002dc27c:
            IVar2 = 0;
          }
          else {
            lVar8 = _SecKeyCreateSignature
                              (lVar6,*(undefined8 *)
                                      PTR__kSecKeyAlgorithmECDSASignatureMessageX962SHA256_1003fb380
                               ,IVar2,&local_d8);
            if (lVar8 == 0) {
              local_160 = _createMobileActivationError
                                    ("create_ucrt_info",0x54f,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     local_d8,&cf_Failedtosignactivationdatawithrefkey_);
              goto LAB_1002dc27c;
            }
            local_d0 = &cf_ActivationInfoXML;
            pcStack_c8 = &cf_RKCertification;
            local_c0 = &cf_RKSignature;
            local_b8 = IVar2;
            lStack_b0 = lVar7;
            local_a8 = lVar8;
            IVar2 = NSDictionary::dictionaryWithObjects_forKeys_count_
                              ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_b8,&local_d0,3);
          }
        }
        _CFRelease(lVar5);
        _CFRelease(lVar3);
        if (lVar6 != 0) {
          _CFRelease();
        }
        goto LAB_1002dbdfc;
      }
      local_160 = _createMobileActivationError
                            ("create_ucrt_info",0x4da,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,local_d8,&cf_Failedtocreateaccesscontrol_);
      _CFRelease(lVar3);
    }
  }
  IVar2 = 0;
LAB_1002dbdfc:
  if (local_d8 != 0) {
    _CFRelease();
  }
  local_d8 = 0;
  if ((param_3 != (undefined8 *)0x0) && (IVar2 == 0)) {
    _objc_retainAutorelease(local_160);
    *param_3 = local_160;
  }
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_70) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return IVar2;
}

