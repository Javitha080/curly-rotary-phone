// function: _verify_ucrt @ 1002da638
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 _verify_ucrt(undefined8 param_1,ID param_2,undefined8 *param_3)

{
  bool bVar1;
  bool bVar2;
  int iVar3;
  ID IVar4;
  long lVar5;
  ID IVar6;
  ID IVar7;
  ulong uVar8;
  ID IVar9;
  ID IVar10;
  ID IVar11;
  cfstringStruct *pcVar12;
  uint uVar13;
  undefined8 uVar14;
  uint uVar15;
  undefined8 uVar16;
  undefined8 uVar17;
  long lVar18;
  undefined8 local_140;
  long local_118;
  long local_c0;
  ID local_b8;
  undefined8 local_a8;
  undefined8 local_a0;
  undefined8 local_98;
  undefined8 local_90;
  long local_88;
  undefined8 local_80;
  undefined8 local_78;
  undefined8 local_70 [2];
  
  if (param_2 == 0) {
    uVar15 = 0;
    uVar13 = 0;
LAB_1002da7d4:
    local_b8 = 0;
    uVar14 = 0;
  }
  else {
    IVar4 = objc_stub::objectForKeyedSubscript_(param_2,&cf_UseEnhancedValidation);
    lVar5 = _isNSNumber(IVar4);
    uVar15 = 0;
    if (lVar5 != 0) {
      IVar4 = objc_stub::objectForKeyedSubscript_(param_2,&cf_UseEnhancedValidation);
      IVar4 = objc_stub::boolValue(IVar4);
      uVar15 = (uint)IVar4;
    }
    IVar4 = objc_stub::objectForKeyedSubscript_(param_2,&cf_UseEnhancedValidationWithVersionCheck);
    lVar5 = _isNSNumber(IVar4);
    if (lVar5 == 0) {
      uVar13 = 0;
    }
    else {
      IVar4 = objc_stub::objectForKeyedSubscript_(param_2,&cf_UseEnhancedValidationWithVersionCheck)
      ;
      IVar4 = objc_stub::boolValue(IVar4);
      uVar13 = (uint)IVar4;
    }
    IVar4 = objc_stub::objectForKeyedSubscript_(param_2,&cf_ServerResponseDate);
    lVar5 = _isNSDate(IVar4);
    if (lVar5 == 0) goto LAB_1002da7d4;
    local_b8 = objc_stub::objectForKeyedSubscript_(param_2,&cf_ServerResponseDate);
    uVar14 = 1;
  }
  iVar3 = _is_internal_build(local_b8);
  if (iVar3 == 0) {
LAB_1002da88c:
    IVar4 = 0;
  }
  else {
    IVar4 = _objc_alloc(PTR__OBJC_CLASS___NSUserDefaults_1003fb180);
    IVar4 = NSUserDefaults::persistentDomainForName_(IVar4,&cf_com_apple_mobileactivationd);
    IVar6 = NSUserDefaults::objectForKeyedSubscript_(IVar4,&cf_UseQACertificates);
    lVar5 = _isNSNumber(IVar6);
    if (lVar5 == 0) goto LAB_1002da88c;
    IVar4 = NSUserDefaults::objectForKeyedSubscript_(IVar4,&cf_UseQACertificates);
    IVar4 = NSUserDefaults::boolValue(IVar4);
  }
  local_70[0] = 0;
  IVar6 = _lockcrypto_decode_pems(param_1,"CERTIFICATE",local_70);
  uVar16 = local_70[0];
  if (IVar6 == 0) {
    local_140 = _createMobileActivationError
                          ("verify_ucrt",0xd21,&cf_com_apple_MobileActivation_ErrorDomain,
                           0xffffffffffffffff,local_70[0],
                           &cf_Failedtoquerycertificate_s_frompemdata_);
    lVar5 = 0;
LAB_1002dae28:
    local_c0 = 0;
LAB_1002dae4c:
    local_118 = 0;
    uVar14 = 3;
  }
  else {
    uVar17 = *(undefined8 *)PTR__kCFAllocatorDefault_1003fb1a0;
    IVar7 = objc_stub::objectAtIndexedSubscript_(IVar6,0);
    lVar5 = _SecCertificateCreateWithData(uVar17,IVar7);
    if (lVar5 == 0) {
      pcVar12 = &cf_Failedtocreatecertificatefrompemdata_;
      uVar14 = 0xd27;
LAB_1002dae04:
      local_140 = _createMobileActivationError
                            ("verify_ucrt",uVar14,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,uVar16,pcVar12);
      goto LAB_1002dae28;
    }
    IVar7 = objc_stub::count(IVar6);
    if (IVar7 < 2) {
      local_78 = uVar16;
      lVar18 = _copyRootCertificate(9,IVar4,&local_78);
      if (lVar18 == 0) {
        local_140 = _createMobileActivationError
                              ("verify_ucrt",0xd3c,&cf_com_apple_MobileActivation_ErrorDomain,
                               0xffffffffffffffff,local_78,
                               &cf_FailedtoloadUCRTintermediateCAcertificate_);
        goto LAB_1002dae28;
      }
      local_80 = local_78;
      local_c0 = _lockcrypto_cert_from_pem_data(lVar18,&local_80);
      uVar16 = local_80;
      if (local_c0 != 0) goto LAB_1002daa30;
      local_140 = _createMobileActivationError
                            ("verify_ucrt",0xd42,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,local_80,&cf_Failedtocreatecertificatefrompemdata_);
      local_c0 = 0;
      goto LAB_1002dae4c;
    }
    IVar4 = objc_stub::objectAtIndexedSubscript_(IVar6,1);
    local_c0 = _SecCertificateCreateWithData(uVar17,IVar4);
    if (local_c0 == 0) {
      pcVar12 = &cf_Failedtocreateintermediatecertificatefrompemdata_;
      uVar14 = 0xd32;
      goto LAB_1002dae04;
    }
    lVar18 = 0;
LAB_1002daa30:
    local_88 = lVar18;
    uVar17 = _SecCertificateCopyIssuerSequence();
    iVar3 = _copyRootCertificateAndTypeWithSubjectDN(uVar17,&local_88);
    if (iVar3 == 0) {
      local_140 = _createMobileActivationError
                            ("verify_ucrt",0xd4b,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,uVar16,&cf_FailedtoloadUCRTrootCAcertificate_);
      goto LAB_1002dae4c;
    }
    local_90 = uVar16;
    local_118 = _lockcrypto_cert_from_pem_data(local_88,&local_90);
    if (local_118 == 0) {
      local_140 = _createMobileActivationError
                            ("verify_ucrt",0xd51,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,local_90,&cf_Failedtocreatecertificatefrompemdata_);
      goto LAB_1002dae4c;
    }
    local_98 = local_90;
    uVar8 = _evaluateUCRTTrustWithCerts(lVar5,local_c0,local_118,uVar14,local_b8,&local_98);
    if ((uVar8 & 1) == 0) {
      local_140 = _createMobileActivationError
                            ("verify_ucrt",0xd58,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,local_98,&cf_FailedtoverifyUCRT_);
      uVar14 = 4;
    }
    else {
      local_a0 = local_98;
      IVar4 = _lockcrypto_query_certificate_properties(lVar5,&cf_1_2_840_113635_100_10_1,&local_a0);
      local_140 = local_a0;
      if (IVar4 == 0) {
        local_140 = _createMobileActivationError
                              ("verify_ucrt",0xd67,&cf_com_apple_MobileActivation_ErrorDomain,
                               0xffffffffffffffff,local_a0,&cf_FailedtoqueryUCRTdeviceidentifiers_);
      }
      else {
        IVar6 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_srnm);
        IVar7 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_udid);
        IVar9 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_meid);
        IVar10 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_imei);
        IVar4 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_ime2);
        IVar11 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
        IVar11 = GestaltHlpr::copyAnswer_(IVar11,(__CFString *)&cf_SerialNumber);
        lVar18 = _isNSString(IVar6);
        if (((lVar18 == 0) || (lVar18 = _isNSString(IVar11), lVar18 == 0)) ||
           (IVar6 = objc_stub::isEqualToString_(IVar11,IVar6), (IVar6 & 1) == 0)) {
          local_140 = _createMobileActivationError
                                ("verify_ucrt",0xd73,&cf_com_apple_MobileActivation_ErrorDomain,
                                 0xffffffffffffffff,0,&cf_InvalidSerial_);
        }
        else {
          IVar6 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
          IVar6 = GestaltHlpr::copyAnswer_(IVar6,(__CFString *)&cf_UniqueDeviceID);
          lVar18 = _isNSString(IVar7);
          if (((lVar18 != 0) && (lVar18 = _isNSString(IVar6), lVar18 != 0)) &&
             (IVar6 = objc_stub::isEqualToString_(IVar6,IVar7), (IVar6 & 1) != 0)) {
            if (((uVar15 | uVar13) & 1) != 0) {
              lVar18 = _isNSString(IVar9);
              if (lVar18 != 0) {
                IVar6 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
                IVar6 = GestaltHlpr::copyAnswer_(IVar6,(__CFString *)&cf_MobileEquipmentIdentifier);
                lVar18 = _isNSString(IVar6);
                if ((lVar18 == 0) ||
                   (IVar6 = objc_stub::isEqualToString_(IVar6,IVar9), (IVar6 & 1) == 0)) {
                  local_140 = _createMobileActivationError
                                        ("verify_ucrt",0xd81,
                                         &cf_com_apple_MobileActivation_ErrorDomain,
                                         0xffffffffffffffff,0,&cf_InvalidMEID_);
                  goto LAB_1002db1b8;
                }
              }
              lVar18 = _isNSString(IVar10);
              if (lVar18 != 0) {
                IVar6 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
                IVar6 = GestaltHlpr::copyAnswer_
                                  (IVar6,(__CFString *)&cf_InternationalMobileEquipmentIdentity);
                lVar18 = _isNSString(IVar6);
                if ((lVar18 == 0) ||
                   (IVar6 = objc_stub::isEqualToString_(IVar6,IVar10), (IVar6 & 1) == 0)) {
                  local_140 = _createMobileActivationError
                                        ("verify_ucrt",0xd89,
                                         &cf_com_apple_MobileActivation_ErrorDomain,
                                         0xffffffffffffffff,0,&cf_InvalidIMEI_);
                  goto LAB_1002db1b8;
                }
              }
              lVar18 = _isNSString(IVar4);
              if (lVar18 != 0) {
                IVar6 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
                IVar6 = GestaltHlpr::copyAnswer_
                                  (IVar6,(__CFString *)&cf_InternationalMobileEquipmentIdentity2);
                lVar18 = _isNSString(IVar6);
                if ((lVar18 == 0) ||
                   (IVar4 = objc_stub::isEqualToString_(IVar6,IVar4), (IVar4 & 1) == 0)) {
                  local_140 = _createMobileActivationError
                                        ("verify_ucrt",0xd91,
                                         &cf_com_apple_MobileActivation_ErrorDomain,
                                         0xffffffffffffffff,0,&cf_InvalidIMEI2_);
                  goto LAB_1002db1b8;
                }
              }
              if (uVar13 != 0) {
                local_a8 = local_140;
                IVar4 = _lockcrypto_query_certificate_properties
                                  (lVar5,&cf_1_2_840_113635_100_8_7,&local_a8);
                local_140 = local_a8;
                if (IVar4 == 0) {
                  local_140 = _createMobileActivationError
                                        ("verify_ucrt",0xd9c,
                                         &cf_com_apple_MobileActivation_ErrorDomain,
                                         0xffffffffffffffff,local_a8,
                                         &cf_FailedtoqueryUCRTdeviceOSinformation_);
LAB_1002db648:
                  uVar14 = 5;
                  goto LAB_1002dae68;
                }
                IVar6 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_1400);
                IVar4 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_1403);
                lVar18 = _isNSString(IVar6);
                if (lVar18 != 0) {
                  IVar7 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
                  IVar7 = GestaltHlpr::copyAnswer_(IVar7,(__CFString *)&cf_ProductVersion);
                  lVar18 = _isNSString(IVar7);
                  if ((lVar18 == 0) ||
                     (IVar6 = objc_stub::isEqualToString_(IVar7,IVar6), (IVar6 & 1) == 0)) {
                    local_140 = _createMobileActivationError
                                          ("verify_ucrt",0xda6,
                                           &cf_com_apple_MobileActivation_ErrorDomain,
                                           0xffffffffffffffff,0,&cf_InvalidProductVersion_);
                    goto LAB_1002db648;
                  }
                }
                lVar18 = _isNSString(IVar4);
                if (lVar18 != 0) {
                  IVar6 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
                  IVar6 = GestaltHlpr::copyAnswer_(IVar6,(__CFString *)&cf_BuildVersion);
                  lVar18 = _isNSString(IVar6);
                  if ((lVar18 == 0) ||
                     (IVar4 = objc_stub::isEqualToString_(IVar6,IVar4), (IVar4 & 1) == 0)) {
                    local_140 = _createMobileActivationError
                                          ("verify_ucrt",0xdae,
                                           &cf_com_apple_MobileActivation_ErrorDomain,
                                           0xffffffffffffffff,0,&cf_InvalidBuildVersion_);
                    goto LAB_1002db648;
                  }
                }
              }
            }
            bVar2 = iVar3 == 0xf;
            bVar1 = !bVar2;
            uVar14 = 1;
            if (bVar2) {
              uVar14 = 2;
            }
            goto LAB_1002dae6c;
          }
          local_140 = _createMobileActivationError
                                ("verify_ucrt",0xd79,&cf_com_apple_MobileActivation_ErrorDomain,
                                 0xffffffffffffffff,0,&cf_InvalidUDID_);
        }
      }
LAB_1002db1b8:
      uVar14 = 5;
    }
  }
LAB_1002dae68:
  bVar2 = true;
  bVar1 = true;
LAB_1002dae6c:
  if (((param_3 != (undefined8 *)0x0) && (bVar2)) && (bVar1)) {
    _objc_retainAutorelease(local_140);
    *param_3 = local_140;
  }
  if (lVar5 != 0) {
    _CFRelease(lVar5);
  }
  if (local_c0 != 0) {
    _CFRelease();
  }
  if (local_118 != 0) {
    _CFRelease();
  }
  return uVar14;
}

