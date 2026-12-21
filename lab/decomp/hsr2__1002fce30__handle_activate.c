// function: _handle_activate @ 1002fce30
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined4 _handle_activate(long param_1,ID param_2,long param_3,long *param_4)

{
  cfstringStruct *pcVar1;
  undefined *puVar2;
  bool bVar3;
  int iVar4;
  ID IVar5;
  ID self;
  long lVar6;
  ID IVar7;
  ID IVar8;
  ID IVar9;
  long lVar10;
  long lVar11;
  ulong uVar12;
  undefined8 uVar13;
  undefined8 uVar14;
  undefined8 uVar15;
  cfstringStruct *pcVar16;
  bool bVar17;
  long local_1e8;
  undefined4 local_1c4;
  cfstringStruct *local_178;
  undefined8 local_150;
  undefined8 local_148;
  undefined8 local_140;
  undefined8 local_138;
  undefined8 local_130;
  undefined8 local_128;
  undefined8 local_120;
  undefined8 local_118;
  undefined8 local_110;
  undefined8 local_108;
  undefined8 local_100;
  undefined8 local_f8;
  undefined *local_f0;
  undefined8 local_e8;
  code *local_e0;
  undefined *puStack_d8;
  long local_d0;
  undefined8 local_c8;
  undefined8 local_c0;
  undefined8 local_b8;
  long local_b0;
  long local_a8;
  undefined8 local_a0;
  undefined8 local_98;
  cfstringStruct *local_90;
  undefined *local_88;
  undefined8 local_80;
  undefined **ppuStack_78;
  long local_70;
  
  local_70 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  if ((param_1 == 0) || (param_2 == 0)) {
    lVar6 = _createMobileActivationError
                      ("handle_activate",0xfb4,&cf_com_apple_MobileActivation_ErrorDomain,
                       0xfffffffffffffffe,0,&cf_Invalidinput_s__);
LAB_1002fd018:
    local_1e8 = 0;
  }
  else {
    IVar5 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
    if (IVar5 == 0) {
      lVar6 = _createMobileActivationError
                        ("handle_activate",0xfba,&cf_com_apple_MobileActivation_ErrorDomain,
                         0xffffffffffffffff,0,&cf_Failedtoallocatedictionary_);
    }
    else {
      if (param_3 != 0) {
        NSMutableDictionary::addEntriesFromDictionary_(IVar5,param_3);
      }
      self = objc_stub::objectForKeyedSubscript_(param_2,&cf_ActivationRecord);
      lVar6 = _isNSDictionary();
      if (lVar6 == 0) {
        lVar6 = _createMobileActivationError
                          ("handle_activate",0xfc4,&cf_com_apple_MobileActivation_ErrorDomain,
                           0xfffffffffffffffe,0,&cf_Messagedoesnotcontainavalidactivationrecord_);
      }
      else {
        iVar4 = _is_internal_build(0);
        if (iVar4 == 0) {
          local_178 = (cfstringStruct *)0x0;
          IVar7 = 0;
        }
        else {
          IVar7 = _objc_alloc(PTR__OBJC_CLASS___NSUserDefaults_1003fb180);
          IVar8 = NSUserDefaults::persistentDomainForName_(IVar7,&cf_com_apple_mobileactivationd);
          IVar7 = NSUserDefaults::objectForKeyedSubscript_(IVar8,&cf_UseQACertificates);
          lVar6 = _isNSNumber(IVar7);
          if (lVar6 == 0) {
            IVar7 = 0;
          }
          else {
            IVar7 = NSUserDefaults::objectForKeyedSubscript_(IVar8,&cf_UseQACertificates);
            IVar7 = NSUserDefaults::boolValue(IVar7);
          }
          IVar9 = NSUserDefaults::objectForKeyedSubscript_(IVar8,&cf_DSPExpirationDate);
          lVar6 = _isNSString(IVar9);
          if (lVar6 == 0) {
            local_178 = (cfstringStruct *)0x0;
          }
          else {
            local_178 = (cfstringStruct *)
                        NSUserDefaults::objectForKeyedSubscript_(IVar8,&cf_DSPExpirationDate);
          }
        }
        IVar8 = NSMutableDictionary::objectForKeyedSubscript_(IVar5,&cf_UseFactoryCertificates);
        lVar6 = _isNSNumber(IVar8);
        if (lVar6 != 0) {
          IVar8 = NSMutableDictionary::objectForKeyedSubscript_(IVar5,&cf_UseFactoryCertificates);
          IVar8 = NSMutableDictionary::boolValue(IVar8);
          if ((int)IVar8 == 0) goto LAB_1002fd364;
          NSMutableDictionary::setObject_forKeyedSubscript_
                    (IVar5,PTR____kCFBooleanFalse_1003fb190,&cf_UseQACertificates);
          puVar2 = PTR____kCFBooleanTrue_1003fb198;
          NSMutableDictionary::setObject_forKeyedSubscript_
                    (IVar5,PTR____kCFBooleanTrue_1003fb198,&cf_UseEnhancedValidation);
          NSMutableDictionary::setObject_forKeyedSubscript_
                    (IVar5,puVar2,&cf_UseEnhancedValidationWithVersionCheck);
          local_a8 = 0;
          lVar10 = _verify_activation_record(param_1,self,IVar5,&local_a8);
          lVar6 = local_a8;
          if (lVar10 == 2) {
LAB_1002fd45c:
            if (lVar6 != 0) goto LAB_1002fd7b0;
            bVar3 = true;
            local_c0 = 0;
            goto LAB_1002fd4a0;
          }
          lVar6 = _createMobileActivationError
                            ("handle_activate",0xfe0,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,local_a8,
                             &cf_Failedtovalidateactivationrecordwithfactorycertificates_);
          iVar4 = _is_internal_build(0);
          if ((iVar4 == 0) || (iVar4 = _is_virtual_machine(), iVar4 == 0)) goto LAB_1002fd45c;
          NSMutableDictionary::setObject_forKeyedSubscript_
                    (IVar5,PTR____kCFBooleanFalse_1003fb190,&cf_UseFactoryCertificates);
          IVar7 = NSNumber::numberWithBool_((ID)PTR__OBJC_CLASS___NSNumber_1003fb240,IVar7);
          NSMutableDictionary::setObject_forKeyedSubscript_(IVar5,IVar7,&cf_UseQACertificates);
          local_b0 = lVar6;
          lVar6 = _verify_activation_record(param_1,self,IVar5,&local_b0);
          if (lVar6 == 1) {
            bVar3 = false;
            local_c0 = 0;
            goto LAB_1002fd4a0;
          }
          lVar6 = _createMobileActivationError
                            ("handle_activate",0xfeb,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,local_b0,
                             &cf_Failedtovalidateactivationrecordwithproductioncertificates_);
LAB_1002fe328:
          local_1e8 = 0;
          goto LAB_1002fd7b4;
        }
LAB_1002fd364:
        NSMutableDictionary::setObject_forKeyedSubscript_
                  (IVar5,PTR____kCFBooleanFalse_1003fb190,&cf_UseFactoryCertificates);
        IVar7 = NSNumber::numberWithBool_((ID)PTR__OBJC_CLASS___NSNumber_1003fb240,IVar7);
        NSMutableDictionary::setObject_forKeyedSubscript_(IVar5,IVar7,&cf_UseQACertificates);
        puVar2 = PTR____kCFBooleanTrue_1003fb198;
        NSMutableDictionary::setObject_forKeyedSubscript_
                  (IVar5,PTR____kCFBooleanTrue_1003fb198,&cf_UseEnhancedValidation);
        NSMutableDictionary::setObject_forKeyedSubscript_
                  (IVar5,puVar2,&cf_UseEnhancedValidationWithVersionCheck);
        local_b8 = 0;
        lVar6 = _verify_activation_record(param_1,self,IVar5,&local_b8);
        if (lVar6 - 1U < 2) {
          bVar3 = lVar6 == 2;
          local_c0 = local_b8;
LAB_1002fd4a0:
          lVar6 = _extract_account_token(self,&local_c0);
          uVar13 = local_c0;
          if (lVar6 != 0) {
            if (self == 0) {
              uVar13 = _createMobileActivationError
                                 ("store_regulatory_images",0xfc,
                                  &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                                  &cf_Invalidinput_);
LAB_1002fda4c:
              _objc_retainAutorelease(uVar13);
              bVar17 = false;
            }
            else {
              IVar7 = objc_stub::objectForKeyedSubscript_(self,&cf_RegulatoryImages);
              lVar10 = _isNSArray(IVar7);
              IVar7 = objc_stub::objectForKeyedSubscript_(self,&cf_RegulatoryInfo);
              lVar11 = _isNSData(IVar7);
              if (lVar10 != 0 || lVar11 != 0) {
                IVar7 = _copy_regulatory_images_directory_path(0);
                if (IVar7 == 0) {
                  uVar13 = _createMobileActivationError
                                     ("store_regulatory_images",0x106,
                                      &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                      0,&cf_Failedtoretrieveregulatoryimagespath_);
                }
                else {
                  IVar8 = NSFileManager::defaultManager
                                    ((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
                  local_80 = *(undefined8 *)PTR__NSFilePosixPermissions_1003fb1d0;
                  ppuStack_78 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9e08;
                  IVar9 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                    ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&ppuStack_78,
                                     &local_80,1);
                  local_98 = 0;
                  IVar8 = NSFileManager::
                          createDirectoryAtPath_withIntermediateDirectories_attributes_error_
                                    (IVar8,IVar7,1,IVar9,&local_98);
                  uVar15 = local_98;
                  if ((IVar8 & 1) == 0) {
                    uVar13 = _createMobileActivationError
                                       ("store_regulatory_images",0x10b,
                                        &cf_com_apple_MobileActivation_ErrorDomain,
                                        0xffffffffffffffff,local_98,&cf_Failedtocreate___);
                  }
                  else {
                    IVar7 = objc_stub::stringByAppendingPathComponent_
                                      (IVar7,&cf_regulatory_images_plist);
                    IVar8 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
                    if (IVar8 == 0) {
                      uVar13 = _createMobileActivationError
                                         ("store_regulatory_images",0x113,
                                          &cf_com_apple_MobileActivation_ErrorDomain,
                                          0xffffffffffffffff,0,&cf_Failedtocreatedictionary_);
                    }
                    else {
                      IVar9 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
                      IVar9 = GestaltHlpr::copyAnswer_(IVar9,(__CFString *)&cf_ProductVersion);
                      if (IVar9 == 0) {
                        uVar13 = _createMobileActivationError
                                           ("store_regulatory_images",0x119,
                                            &cf_com_apple_MobileActivation_ErrorDomain,
                                            0xffffffffffffffff,0,&cf_Failedtoretrieveproductversion_
                                           );
                      }
                      else {
                        NSMutableDictionary::setObject_forKeyedSubscript_
                                  (IVar8,IVar9,&cf_ProductVersion);
                        if (lVar10 != 0) {
                          NSMutableDictionary::setObject_forKeyedSubscript_
                                    (IVar8,lVar10,&cf_RegulatoryImages);
                        }
                        if (lVar11 != 0) {
                          NSMutableDictionary::setObject_forKeyedSubscript_
                                    (IVar8,lVar11,&cf_RegulatoryInfo);
                        }
                        local_a0 = uVar15;
                        uVar12 = _store_dict(IVar7,IVar8,&local_a0);
                        if ((uVar12 & 1) != 0) goto LAB_1002fd9b8;
                        uVar13 = _createMobileActivationError
                                           ("store_regulatory_images",0x128,
                                            &cf_com_apple_MobileActivation_ErrorDomain,
                                            0xffffffffffffffff,local_a0,
                                            &cf_Failedtostoreregulatoryimagesat___);
                      }
                    }
                  }
                }
                goto LAB_1002fda4c;
              }
LAB_1002fd9b8:
              bVar17 = true;
            }
            if (!bVar17) {
              lVar6 = _createMobileActivationError
                                ("handle_activate",0x1013,&cf_com_apple_MobileActivation_ErrorDomain
                                 ,0xffffffffffffffff,uVar13,&cf_Failedtostoreregulatoryimages_);
              goto LAB_1002fe328;
            }
            pcVar16 = &cf_FactoryActivated;
            if (bVar3 == false) {
              pcVar16 = &cf_Activated;
            }
            IVar7 = objc_stub::isEqualToString_((ID)pcVar16,&cf_FactoryActivated);
            if ((int)IVar7 == 0) {
              local_f8 = uVar13;
              uVar12 = _send_activation_record_to_mc(self,&local_f8);
              uVar13 = local_f8;
              if ((uVar12 & 1) == 0) {
                objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd);
                iVar4 = _os_variant_is_darwinos();
                if ((iVar4 == 0) ||
                   (uVar12 = _mobileactivationErrorHasDomainAndErrorCode
                                       (uVar13,&cf_com_apple_MobileActivation_ErrorDomain,
                                        0xfffffffffffffffd), (uVar12 & 1) == 0)) {
                  lVar6 = _createMobileActivationError
                                    ("handle_activate",0x1042,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     uVar13,&cf_Failedtosendactivationrecordtomanagedconfiguration_)
                  ;
                  goto LAB_1002fe328;
                }
              }
              local_100 = uVar13;
              uVar12 = _store_software_update_configuration_flags(self,&local_100);
              uVar13 = local_100;
              if ((uVar12 & 1) == 0) {
                pcVar16 = &cf_Failedtostoresoftwareupdateconfigurationflags_;
                uVar15 = 0x104b;
              }
              else {
                uVar15 = _is_product_cellular(0);
                if ((int)uVar15 != 0) {
                  local_108 = uVar13;
                  uVar12 = _deliver_baseband_ticket(param_1,lVar6,pcVar16,&local_108);
                  uVar15 = 0;
                  uVar13 = local_108;
                  if ((uVar12 & 1) == 0) {
                    lVar6 = _createMobileActivationError
                                      ("handle_activate",0x1052,
                                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff
                                       ,local_108,&cf_Failedtodeliverbasebandticket_);
                    goto LAB_1002fd018;
                  }
                }
                uVar12 = _is_product_audio_accessory(uVar15);
                if ((uVar12 & 1) != 0) {
LAB_1002fdcb8:
                  IVar7 = objc_stub::objectForKeyedSubscript_(self,&cf_DeviceCertificate);
                  lVar6 = _isNSData(IVar7);
                  if (lVar6 == 0) {
                    lVar6 = _createMobileActivationError
                                      ("handle_activate",0x1062,
                                       &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe
                                       ,0,&cf_Activationrecorddoesnotcontaindevicecertificate_);
                    goto LAB_1002fd018;
                  }
                  local_90 = &cf_UseSystemKeychainSharediPadOnly;
                  local_88 = PTR____kCFBooleanTrue_1003fb198;
                  IVar7 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                    ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_88,
                                     &local_90,1);
                  uVar15 = _data_ark_copy(param_1,0,&cf_PrivateKey);
                  uVar15 = _isNSData(uVar15);
                  local_110 = uVar13;
                  uVar12 = _store_pem_as_identity
                                     (uVar15,lVar6,&cf_lockdown_identities,
                                      &cf_com_apple_lockdown_identity_activation,IVar7,&local_110);
                  uVar13 = local_110;
                  if ((uVar12 & 1) == 0) {
                    lVar6 = _createMobileActivationError
                                      ("handle_activate",0x106c,
                                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff
                                       ,local_110,&cf_Failedtostoreactivationidentity_);
                  }
                  else {
                    _post_notification(&cf_com_apple_mobile_lockdown_activation_identity_changed);
                    IVar7 = objc_stub::objectForKeyedSubscript_(self,&cf_UniqueDeviceCertificate);
                    lVar6 = _isNSData();
                    if ((lVar6 != 0) ||
                       ((iVar4 = _is_internal_build(), iVar4 != 0 &&
                        (uVar12 = _is_virtual_machine(), (uVar12 & 1) != 0)))) {
                      lVar6 = _isNSData(IVar7);
                      if (lVar6 == 0) {
                        local_1e8 = 0;
LAB_1002fe644:
                        local_138 = uVar13;
                        uVar12 = _store_activation_record(self,&local_138);
                        if ((uVar12 & 1) == 0) {
                          lVar6 = _createMobileActivationError
                                            ("handle_activate",0x10c1,
                                             &cf_com_apple_MobileActivation_ErrorDomain,
                                             0xffffffffffffffff,local_138,
                                             &cf_Failedtostoreactivationrecord_);
                        }
                        else {
                          local_140 = local_138;
                          uVar12 = _set_eligibility_input(self,&local_140);
                          if ((uVar12 & 1) == 0) {
                            lVar6 = _createMobileActivationError
                                              ("handle_activate",0x10c8,
                                               &cf_com_apple_MobileActivation_ErrorDomain,
                                               0xffffffffffffffff,local_140,
                                               &cf_Failedtoseteligibilityinput_);
                          }
                          else {
                            local_148 = local_140;
                            uVar12 = _store_device_region_info(self,&local_148);
                            uVar13 = local_148;
                            if ((uVar12 & 1) != 0) goto LAB_1002fe0bc;
                            lVar6 = _createMobileActivationError
                                              ("handle_activate",0x10ce,
                                               &cf_com_apple_MobileActivation_ErrorDomain,
                                               0xffffffffffffffff,local_148,
                                               &cf_Failedtostoredeviceregioninfo_);
                          }
                        }
                      }
                      else {
                        local_118 = uVar13;
                        IVar8 = _lockcrypto_decode_pems(IVar7,"CERTIFICATE",&local_118);
                        uVar13 = local_118;
                        if (IVar8 == 0) {
                          lVar6 = _createMobileActivationError
                                            ("handle_activate",0x107e,
                                             &cf_com_apple_MobileActivation_ErrorDomain,
                                             0xffffffffffffffff,local_118,
                                             &cf_Failedtoquerycertificate_s_frompemdata_);
                          local_1e8 = 0;
                        }
                        else {
                          uVar15 = *(undefined8 *)PTR__kCFAllocatorDefault_1003fb1a0;
                          IVar8 = objc_stub::objectAtIndexedSubscript_(IVar8,0);
                          local_1e8 = _SecCertificateCreateWithData(uVar15,IVar8);
                          if (local_1e8 == 0) {
                            lVar6 = _createMobileActivationError
                                              ("handle_activate",0x1084,
                                               &cf_com_apple_MobileActivation_ErrorDomain,
                                               0xffffffffffffffff,uVar13,
                                               &cf_Failedtocreatecertificatefrompemdata_);
                          }
                          else {
                            local_120 = uVar13;
                            lVar6 = _lockcrypto_copy_certificate_validity_date
                                              (local_1e8,0,&local_120);
                            uVar13 = local_120;
                            if (lVar6 == 0) {
                              lVar6 = _createMobileActivationError
                                                ("handle_activate",0x108a,
                                                 &cf_com_apple_MobileActivation_ErrorDomain,
                                                 0xffffffffffffffff,local_120,
                                                 &cf_Failedtocopycertificatevaliditydate_);
                            }
                            else {
                              iVar4 = _is_dsp_device(0);
                              if (iVar4 == 0) {
LAB_1002fe868:
                                IVar8 = GestaltHlpr::getSharedInstance
                                                  ((ID)PTR_GestaltHlpr_1003fb040);
                                IVar8 = GestaltHlpr::copyAnswer_
                                                  (IVar8,(__CFString *)
                                                         &cf_DeviceSupportsBatteryInformation);
                                lVar10 = _isNSNumber(IVar8);
                                if (lVar10 == 0) {
                                  lVar6 = _createMobileActivationError
                                                    ("handle_activate",0x10ac,
                                                     &cf_com_apple_MobileActivation_ErrorDomain,
                                                     0xffffffffffffffff,0,&cf_Failedtoretrieve_____)
                                  ;
                                }
                                else {
                                  IVar8 = objc_stub::boolValue(IVar8);
                                  if ((int)IVar8 == 0) {
LAB_1002fe8f8:
                                    local_130 = uVar13;
                                    uVar12 = _storeUCRT(param_1,IVar7,IVar5,&local_130);
                                    uVar13 = local_130;
                                    if ((uVar12 & 1) != 0) goto LAB_1002fe644;
                                    pcVar16 = &cf_FailedtostoreUCRT_;
                                    uVar15 = 0x10b9;
                                  }
                                  else {
                                    local_128 = uVar13;
                                    uVar12 = _setBatteryDateOfFirtUse(lVar6,&local_128);
                                    uVar13 = local_128;
                                    if ((uVar12 & 1) != 0) goto LAB_1002fe8f8;
                                    pcVar16 = &cf_Failedtosetbatterydateoffirstuse_;
                                    uVar15 = 0x10b2;
                                  }
                                  lVar6 = _createMobileActivationError
                                                    ("handle_activate",uVar15,
                                                     &cf_com_apple_MobileActivation_ErrorDomain,
                                                     0xffffffffffffffff,uVar13,pcVar16);
                                }
                              }
                              else {
                                pcVar1 = &cf_2025_07_20T12_00_00_0700;
                                if (local_178 != (cfstringStruct *)0x0) {
                                  pcVar1 = local_178;
                                }
                                IVar8 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_1003fb210
                                                        );
                                NSDateFormatter::setDateFormat_
                                          (IVar8,&cf_yyyy_MM_dd_T_HH_mm_ssZZZZZ);
                                IVar8 = NSDateFormatter::dateFromString_(IVar8,pcVar1);
                                if (IVar8 == 0) {
                                  lVar6 = _createMobileActivationError
                                                    ("handle_activate",0x1098,
                                                     &cf_com_apple_MobileActivation_ErrorDomain,
                                                     0xffffffffffffffff,0,
                                                     &
                                                  cf_Failedtocreatedatefrom___mustbeinformat______);
                                }
                                else {
                                  IVar8 = NSDateFormatter::compare_(IVar8,lVar6);
                                  if (IVar8 != 0xffffffffffffffff) goto LAB_1002fe868;
                                  lVar6 = _createMobileActivationError
                                                    ("handle_activate",0x10a0,
                                                     &cf_com_apple_MobileActivation_ErrorDomain,
                                                     0xffffffffffffffe9,0,
                                                     &cf_Activationhasexpired___<__)_);
                                }
                              }
                            }
                          }
                        }
                      }
                      goto LAB_1002fd7b4;
                    }
                    lVar6 = _createMobileActivationError
                                      ("handle_activate",0x1077,
                                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff
                                       ,0,&cf_ActivationrecorddoesnotcontainaUCRT_);
                  }
                  local_1e8 = 0;
                  goto LAB_1002fd7b4;
                }
                lVar6 = _getMSDKManagedDeviceClass();
                if (lVar6 != 0) {
                  IVar7 = _getMSDKManagedDeviceClass();
                  IVar7 = objc_stub::sharedInstance(IVar7);
                  IVar7 = objc_stub::clearOwnershipWarning(IVar7);
                  if ((IVar7 & 1) != 0) goto LAB_1002fdcb8;
                }
                pcVar16 = &cf_Failedtoupdatedemodeviceownershipwarning_;
                uVar15 = 0x1059;
                uVar13 = 0;
              }
LAB_1002fe364:
              lVar6 = _createMobileActivationError
                                ("handle_activate",uVar15,&cf_com_apple_MobileActivation_ErrorDomain
                                 ,0xffffffffffffffff,uVar13,pcVar16);
              goto LAB_1002fd018;
            }
            iVar4 = _is_product_cellular();
            if (iVar4 != 0) {
              _data_ark_set(param_1,0,&cf_TemporalActivationRecord,self,0);
              local_c8 = uVar13;
              uVar12 = _deliver_baseband_ticket(param_1,lVar6,pcVar16,&local_c8);
              uVar13 = local_c8;
              if ((uVar12 & 1) == 0) {
                pcVar16 = &cf_Failedtodeliverbasebandticket_;
                uVar15 = 0x1024;
                goto LAB_1002fe364;
              }
            }
            _data_ark_remove(param_1,0,&cf_LastActivated);
            objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_temporalactivation);
            uVar14 = _os_transaction_create();
            uVar15 = _gTemporalActivationTransaction;
            _gTemporalActivationTransaction = uVar14;
            IVar5 = objc_stub::UTF8String
                              ((ID)&cf_com_apple_mobileactivationd_temporalactivation,uVar15);
            local_f0 = PTR___NSConcreteStackBlock_1003fb498;
            local_e8 = 0xc2000000;
            local_e0 = ___handle_activate_block_invoke;
            puStack_d8 = &___block_descriptor_40_e8_32s_e17_v16__0__DataArk_8l;
            local_d0 = param_1;
            _scheduleXPCActivity(param_1,IVar5,0x5460,0,0,0,&local_f0);
            local_1e8 = 0;
LAB_1002fe0bc:
            IVar5 = objc_stub::objectForKeyedSubscript_(self,&cf_FairPlayKeyData);
            lVar6 = _isNSData(IVar5);
            if ((lVar6 == 0) ||
               (local_150 = uVar13, uVar12 = _store_fairplay_blob(param_1,lVar6,&local_150),
               (uVar12 & 1) != 0)) {
              IVar5 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
              IVar5 = GestaltHlpr::copyAnswer_(IVar5,(__CFString *)&cf_BuildVersion);
              lVar6 = _isNSString(IVar5);
              if (lVar6 != 0) {
                _data_ark_set(param_1,0,&cf_ActivationState,pcVar16,bVar3 ^ 1);
                _data_ark_set(param_1,0,&cf_LastActivated,IVar5,bVar3 ^ 1);
                _data_ark_set(param_1,0,&cf_BrickState,PTR____kCFBooleanFalse_1003fb190,bVar3 ^ 1);
                local_1c4 = 1;
                _data_ark_set(param_1,0,&cf_EnforceValidActivationRecord,
                              PTR____kCFBooleanTrue_1003fb198,1);
                goto LAB_1002fd824;
              }
              lVar6 = _createMobileActivationError
                                ("handle_activate",0x10e3,&cf_com_apple_MobileActivation_ErrorDomain
                                 ,0xffffffffffffffff,0,&cf_Failedtoretrievebuildversion_);
            }
            else {
              lVar6 = _createMobileActivationError
                                ("handle_activate",0x10d7,&cf_com_apple_MobileActivation_ErrorDomain
                                 ,0xffffffffffffffff,local_150,&cf_Failedtostorefairplayblob_);
            }
            goto LAB_1002fd7b4;
          }
          lVar6 = _createMobileActivationError
                            ("handle_activate",0x100d,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,local_c0,&cf_Failedtoretrieveaccounttoken_);
        }
        else {
          lVar6 = _createMobileActivationError
                            ("handle_activate",0x1001,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,local_b8,
                             &cf_Failedtovalidateactivationrecordwithproductioncertificates_);
        }
      }
    }
LAB_1002fd7b0:
    local_1e8 = 0;
  }
LAB_1002fd7b4:
  _handle_deactivate(param_1,1);
  if (param_4 != (long *)0x0) {
    _objc_retainAutorelease(lVar6);
    *param_4 = lVar6;
  }
  local_1c4 = 0;
LAB_1002fd824:
  _data_ark_copy(param_1,0,&cf_ActivationState);
  _maLog("handle_activate",0,&cf_ActivationState___);
  if (local_1e8 != 0) {
    _CFRelease(local_1e8);
  }
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_70) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return local_1c4;
}

