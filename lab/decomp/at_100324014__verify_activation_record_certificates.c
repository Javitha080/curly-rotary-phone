// function: _verify_activation_record_certificates @ 100324014
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8
_verify_activation_record_certificates(undefined8 param_1,ID param_2,ID param_3,undefined8 *param_4)

{
  ID IVar1;
  long lVar2;
  ID IVar3;
  ID IVar4;
  long lVar5;
  long lVar6;
  ulong uVar7;
  undefined8 uVar8;
  cfstringStruct *pcVar9;
  undefined4 uVar10;
  uint uVar11;
  long lVar12;
  int iVar13;
  long lVar14;
  int iVar15;
  undefined8 uVar16;
  uint uVar17;
  long lVar18;
  undefined8 local_170;
  long local_168;
  long local_120;
  long local_118;
  undefined8 local_100;
  undefined8 local_f8;
  undefined8 local_f0;
  undefined8 local_e8;
  undefined8 local_e0;
  undefined8 local_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  undefined8 local_c0;
  undefined8 local_b8;
  undefined8 local_b0;
  undefined8 local_a8;
  undefined8 local_a0;
  undefined8 local_98;
  undefined8 local_90;
  long local_88;
  long lStack_80;
  long local_78;
  long local_70;
  
  local_70 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  if (param_3 == 0) {
    uVar11 = 0;
    IVar1 = 0;
    iVar15 = 0;
    iVar13 = 0;
LAB_1003242cc:
    IVar3 = 0;
  }
  else {
    IVar1 = objc_stub::objectForKeyedSubscript_(param_3,&cf_UseFactoryCertificates);
    lVar2 = _isNSNumber(IVar1);
    if (lVar2 == 0) {
      uVar11 = 0;
    }
    else {
      IVar1 = objc_stub::objectForKeyedSubscript_(param_3,&cf_UseFactoryCertificates);
      IVar1 = objc_stub::boolValue(IVar1);
      uVar11 = (uint)IVar1;
    }
    IVar1 = objc_stub::objectForKeyedSubscript_(param_3,&cf_UseQACertificates);
    lVar2 = _isNSNumber(IVar1);
    if (lVar2 == 0) {
      IVar1 = 0;
    }
    else {
      IVar1 = objc_stub::objectForKeyedSubscript_(param_3,&cf_UseQACertificates);
      IVar1 = objc_stub::boolValue(IVar1);
    }
    IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&cf_UseCommittedUIK);
    lVar2 = _isNSNumber(IVar3);
    if (lVar2 == 0) {
      iVar15 = 0;
    }
    else {
      IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&cf_UseCommittedUIK);
      IVar3 = objc_stub::boolValue(IVar3);
      iVar15 = (int)IVar3;
    }
    IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&cf_UseEnhancedValidation);
    lVar2 = _isNSNumber(IVar3);
    if (lVar2 == 0) {
      iVar13 = 0;
    }
    else {
      IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&cf_UseEnhancedValidation);
      IVar3 = objc_stub::boolValue(IVar3);
      iVar13 = (int)IVar3;
    }
    IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&cf_SkipUCRTValidation);
    lVar2 = _isNSNumber(IVar3);
    if (lVar2 == 0) goto LAB_1003242cc;
    IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&cf_SkipUCRTValidation);
    IVar3 = objc_stub::boolValue(IVar3);
  }
  IVar4 = objc_stub::objectForKeyedSubscript_(param_2,&cf_UniqueDeviceCertificate);
  if (IVar4 == 0) {
LAB_1003243b4:
    uVar17 = 0;
    local_118 = 0;
    uVar8 = 0;
LAB_1003243c0:
    if ((((uint)IVar1 | uVar11) & 1) == 0) {
      IVar1 = objc_stub::objectForKeyedSubscript_(param_2,&cf_AccountTokenCertificate);
      lVar2 = _isNSData(IVar1);
      if (lVar2 == 0) {
        uVar8 = _createMobileActivationError
                          ("verify_activation_record_certificates",0xde,
                           &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                           &cf_Failedtoretrieveaccounttokencertificatefromactivationrecord_);
        goto LAB_1003248d4;
      }
      local_c0 = uVar8;
      local_120 = _lockcrypto_cert_from_pem_data(lVar2,&local_c0);
      local_170 = local_c0;
      if (local_120 == 0) {
        uVar8 = _createMobileActivationError
                          ("verify_activation_record_certificates",0xe4,
                           &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_c0,
                           &cf_Failedtocreatecertificatefrompemdata_);
        lVar2 = 0;
        local_120 = 0;
LAB_100324c3c:
        lVar14 = 0;
        lVar18 = 0;
      }
      else {
        if (iVar13 == 0) {
          lVar2 = _SecCertificateCopyKey(local_120);
          if (lVar2 != 0) {
            local_168 = 0;
            lVar12 = 0;
            lVar14 = 0;
            lVar18 = 0;
            goto LAB_100324974;
          }
          uVar8 = _createMobileActivationError
                            ("verify_activation_record_certificates",300,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                             &cf_Failedtoretrievecertificatepublickey_);
          goto LAB_100324c3c;
        }
        IVar1 = objc_stub::objectForKeyedSubscript_(param_2,&cf_DeviceCertificate);
        lVar2 = _isNSData(IVar1);
        if (lVar2 == 0) {
          uVar8 = _createMobileActivationError
                            ("verify_activation_record_certificates",0xed,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                             &cf_Failedtoretrievedevicecertificatefromactivationrecord_);
          lVar2 = 0;
          goto LAB_100324c3c;
        }
        local_c8 = local_170;
        lVar18 = _lockcrypto_cert_from_pem_data(lVar2,&local_c8);
        if (lVar18 == 0) {
          uVar8 = _createMobileActivationError
                            ("verify_activation_record_certificates",0xf3,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_c8,
                             &cf_Failedtocreatecertificatefrompemdata_);
LAB_100324d68:
          lVar14 = 0;
        }
        else {
          local_d0 = local_c8;
          lVar2 = _copyRootCertificate(0xe,0,&local_d0);
          if (lVar2 == 0) {
            uVar8 = _createMobileActivationError
                              ("verify_activation_record_certificates",0xfd,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                               local_d0,&cf_FailedtoloadiPhoneCAcertificate_);
            goto LAB_100324d68;
          }
          local_d8 = local_d0;
          lVar14 = _lockcrypto_cert_from_pem_data(lVar2,&local_d8);
          if (lVar14 == 0) {
            uVar8 = _createMobileActivationError
                              ("verify_activation_record_certificates",0x103,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                               local_d8,&cf_Failedtocreatecertificatefrompemdata_);
          }
          else {
            local_e0 = local_d8;
            lVar2 = _copyRootCertificate(0xc,0,&local_e0);
            if (lVar2 != 0) {
              local_e8 = local_e0;
              lVar12 = _lockcrypto_cert_from_pem_data(lVar2,&local_e8);
              if (lVar12 == 0) {
                uVar8 = _createMobileActivationError
                                  ("verify_activation_record_certificates",0x113,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                   local_e8,&cf_Failedtocreatecertificatefrompemdata_);
                local_168 = 0;
                lVar2 = 0;
                uVar16 = 6;
                goto LAB_100324d90;
              }
              local_f0 = local_e8;
              uVar7 = _lockcrypto_verify_device_cert(lVar18,lVar12,lVar14,&local_f0);
              uVar8 = local_f0;
              if ((uVar7 & 1) == 0) {
                uVar8 = _createMobileActivationError
                                  ("verify_activation_record_certificates",0x11c,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                   local_f0,&cf_Failedtoverifydevicecertificate_);
                lVar2 = 0;
              }
              else {
                local_88 = local_120;
                lStack_80 = lVar14;
                IVar1 = NSArray::arrayWithObjects_count_
                                  ((ID)PTR__OBJC_CLASS___NSArray_1003fb118,&local_88,2);
                local_f8 = uVar8;
                lVar2 = _lockcrypto_extract_public_with_intermediate(IVar1,&local_f8);
                if (lVar2 != 0) {
                  local_170 = local_f8;
                  local_168 = 0;
                  goto LAB_100324974;
                }
                uVar8 = _createMobileActivationError
                                  ("verify_activation_record_certificates",0x126,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                   local_f8,&cf_Failedtoextractpublickeyfromproductioncertchain_);
              }
              local_168 = 0;
              uVar16 = 7;
              goto LAB_100324d90;
            }
            uVar8 = _createMobileActivationError
                              ("verify_activation_record_certificates",0x10d,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                               local_e0,&cf_FailedtoloaddeviceCAcertificate_);
          }
        }
        lVar2 = 0;
      }
    }
    else {
      uVar10 = 10;
      if (uVar11 == 0) {
        uVar10 = 0xd;
      }
      local_a8 = uVar8;
      lVar2 = _copyRootCertificate(uVar10,IVar1,&local_a8);
      if (lVar2 != 0) {
        local_b0 = local_a8;
        local_168 = _lockcrypto_cert_from_pem_data(lVar2,&local_b0);
        uVar8 = local_b0;
        if (local_168 == 0) {
          uVar8 = _createMobileActivationError
                            ("verify_activation_record_certificates",199,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_b0,
                             &cf_Failedtocreatecertificatefrompemdata_);
          goto LAB_1003248d4;
        }
        local_78 = local_168;
        IVar1 = NSArray::arrayWithObjects_count_
                          ((ID)PTR__OBJC_CLASS___NSArray_1003fb118,&local_78,1);
        local_b8 = uVar8;
        lVar2 = _lockcrypto_extract_public(IVar1,&local_b8);
        if (lVar2 == 0) {
          uVar8 = _createMobileActivationError
                            ("verify_activation_record_certificates",0xd5,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_b8,
                             &cf_Failedtoextractthepublickeyfromthefactorycertchain_);
          lVar12 = 0;
          lVar14 = 0;
          lVar18 = 0;
          local_120 = 0;
          uVar16 = 6;
        }
        else {
          local_170 = local_b8;
          lVar12 = 0;
          lVar14 = 0;
          lVar18 = 0;
          local_120 = 0;
          uVar17 = uVar11 | uVar17;
LAB_100324974:
          IVar1 = objc_stub::objectForKeyedSubscript_(param_2,&cf_AccountToken);
          lVar5 = _isNSData(IVar1);
          if (lVar5 == 0) {
            uVar8 = _createMobileActivationError
                              ("verify_activation_record_certificates",0x138,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                               &cf_Failedtoretrieveaccounttokenfromactivationrecord_);
          }
          else {
            IVar1 = objc_stub::objectForKeyedSubscript_(param_2,&cf_AccountTokenSignature);
            lVar6 = _isNSData(IVar1);
            if (lVar6 != 0) {
              local_100 = local_170;
              uVar7 = _lockcrypto_verify(lVar2,lVar6,lVar5,&local_100);
              if ((uVar7 & 1) != 0) {
                uVar16 = 1;
                if ((uVar17 & 1) != 0) {
                  uVar16 = 2;
                }
                goto LAB_100324dc0;
              }
              uVar8 = _createMobileActivationError
                                ("verify_activation_record_certificates",0x143,
                                 &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                 local_100,&cf_Failedtoverifyaccounttokensignature_);
              uVar16 = 5;
              goto LAB_100324d90;
            }
            uVar8 = _createMobileActivationError
                              ("verify_activation_record_certificates",0x13e,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                               &cf_Failedtoretrieveaccounttokensignaturefromactivationrecord_);
          }
          uVar16 = 5;
        }
        goto LAB_100324d90;
      }
      uVar8 = _createMobileActivationError
                        ("verify_activation_record_certificates",0xc1,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_a8,
                         &cf_Failedtoloadactivationcertificate_);
LAB_1003248d4:
      lVar2 = 0;
      lVar14 = 0;
      lVar18 = 0;
      local_120 = 0;
    }
    lVar12 = 0;
    local_168 = 0;
    uVar16 = 6;
  }
  else {
    lVar2 = _isNSData();
    if (lVar2 == 0) {
      pcVar9 = &cf_InvalidvalueforUCRT_;
      uVar8 = 0x91;
LAB_100324360:
      uVar8 = _createMobileActivationError
                        ("verify_activation_record_certificates",uVar8,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,pcVar9);
LAB_100324378:
      local_118 = 0;
    }
    else {
      if (uVar11 != 0) {
        pcVar9 = &cf_Unsupportedkeyinactivationrecordforrequestedvalidationtype_factory____;
        uVar8 = 0x96;
        goto LAB_100324360;
      }
      if ((IVar3 & 1) != 0) goto LAB_1003243b4;
      local_90 = 0;
      local_118 = _lockcrypto_cert_from_pem_data(IVar4,&local_90);
      if (local_118 == 0) {
        uVar8 = _createMobileActivationError
                          ("verify_activation_record_certificates",0x9d,
                           &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_90,
                           &cf_Failedtocreatecertificatefrompemdata_);
        goto LAB_100324378;
      }
      uVar8 = local_90;
      if (iVar13 == 0) {
LAB_100324764:
        local_a0 = uVar8;
        lVar2 = _verify_ucrt(IVar4,param_3,&local_a0);
        uVar8 = local_a0;
        if (0xfffffffffffffffd < lVar2 - 3U) {
          uVar17 = (uint)(lVar2 == 2);
          goto LAB_1003243c0;
        }
        _writeSplunkLog(param_1,5,0xffffffffffffffff,"verify_activation_record_certificates",0xaa,0,
                        0);
        pcVar9 = &cf_FailedtoverifyUCRT_;
        uVar16 = 0xab;
      }
      else {
        uVar10 = 2;
        if (iVar15 == 0) {
          uVar10 = 3;
        }
        local_98 = local_90;
        uVar7 = _certificatePublicKeyMatchesSystemPublicKey(uVar10,2,local_118,&local_98);
        uVar8 = local_98;
        if ((uVar7 & 1) != 0) goto LAB_100324764;
        pcVar9 = &cf_UCRTpublickeydoesnotmatchUIKpublickey_;
        uVar16 = 0xa3;
      }
      uVar8 = _createMobileActivationError
                        ("verify_activation_record_certificates",uVar16,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,uVar8,pcVar9)
      ;
    }
    lVar14 = 0;
    lVar12 = 0;
    local_168 = 0;
    lVar2 = 0;
    lVar18 = 0;
    local_120 = 0;
    uVar16 = 9;
  }
LAB_100324d90:
  if (param_4 != (undefined8 *)0x0) {
    _objc_retainAutorelease(uVar8);
    *param_4 = uVar8;
  }
LAB_100324dc0:
  if (local_168 != 0) {
    _CFRelease();
  }
  if (lVar12 != 0) {
    _CFRelease(lVar12);
  }
  if (lVar14 != 0) {
    _CFRelease(lVar14);
  }
  if (lVar2 != 0) {
    _CFRelease(lVar2);
  }
  if (lVar18 != 0) {
    _CFRelease(lVar18);
  }
  if (local_120 != 0) {
    _CFRelease(local_120);
  }
  if (local_118 != 0) {
    _CFRelease(local_118);
  }
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_70) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return uVar16;
}

