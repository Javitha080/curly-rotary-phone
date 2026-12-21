// function: entry @ 10033b21c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Type propagation algorithm not settling */

undefined8 entry(void)

{
  cfstringStruct *pcVar1;
  int iVar2;
  uid_t uVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  ulong uVar7;
  long lVar8;
  long lVar9;
  long lVar10;
  char *pcVar11;
  ID IVar12;
  ID IVar13;
  ID IVar14;
  char *pcVar15;
  undefined8 uVar16;
  cfstringStruct *pcVar17;
  dispatch_queue_t pdVar18;
  char *unaff_x21;
  bool bVar19;
  undefined *puStack_778;
  undefined8 uStack_770;
  code *pcStack_768;
  undefined *puStack_760;
  undefined8 uStack_758;
  char *pcStack_750;
  char *pcStack_748;
  undefined1 *puStack_740;
  code *pcStack_738;
  char *local_730;
  cfstringStruct *local_728;
  cfstringStruct *local_720;
  cfstringStruct *local_718;
  cfstringStruct *local_710;
  ID local_708;
  ID local_700;
  ID local_6f8;
  ID local_6f0;
  ID local_6e8;
  long local_6e0;
  long local_6d8;
  char *local_6d0;
  char *local_6c8;
  ID local_6c0;
  long local_6b8;
  char *local_6b0;
  cfstringStruct *local_6a8;
  ID local_6a0;
  char *local_698;
  undefined *local_690;
  undefined8 local_688;
  code *local_680;
  undefined *puStack_678;
  ID local_670;
  char *local_668;
  char *local_660;
  char *local_658;
  char *local_650;
  ID local_648 [3];
  long *local_630;
  undefined8 uStack_628;
  undefined8 local_620;
  undefined8 uStack_618;
  undefined8 local_610;
  undefined8 uStack_608;
  undefined8 *local_5f8;
  undefined8 local_5f0;
  undefined8 uStack_5e8;
  undefined8 uStack_5e0;
  undefined8 uStack_5d8;
  undefined8 local_5d0;
  undefined8 uStack_5c8;
  undefined8 uStack_5c0;
  undefined8 uStack_5b8;
  undefined8 local_5b0;
  undefined4 local_5a0;
  undefined4 uStack_59c;
  undefined4 uStack_598;
  undefined4 uStack_594;
  code *local_590;
  undefined *puStack_588;
  char *local_580;
  ID local_578;
  char *local_570;
  char *local_568;
  char *local_560;
  char *local_558;
  char *local_550;
  char *local_548;
  char *local_540;
  undefined1 auStack_538 [128];
  char *local_4b8;
  long local_4b0;
  long local_4a8;
  long local_4a0;
  undefined1 auStack_498 [1024];
  cfstringStruct *local_98;
  ID local_90;
  cfstringStruct *local_88;
  undefined *local_80;
  long local_78;
  
  local_78 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  pcVar5 = (char *)_objc_autoreleasePoolPush();
  local_5b0 = 0;
  uStack_5c8 = 0;
  local_5d0 = 0;
  uStack_5b8 = 0;
  uStack_5c0 = 0;
  uStack_5e8 = 0;
  local_5f0 = 0;
  uStack_5d8 = 0;
  uStack_5e0 = 0;
  local_5f8 = (undefined8 *)0x0;
  _bzero(auStack_498,0x400);
  pcVar6 = (char *)_os_transaction_create("com.apple.mobileactivationd.startup");
  NSError::_setFileNameLocalizationEnabled_((ID)PTR__OBJC_CLASS___NSError_1003fb218,0);
  iVar2 = _setiopolicy_np(9,0,1);
  pcVar11 = pcVar6;
  if (iVar2 == 0) {
    local_6a8 = &cf_com_apple_mobileactivationd;
    objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd);
    uVar7 = __set_user_dir_suffix();
    pcVar15 = unaff_x21;
    if ((uVar7 & 1) == 0) goto LAB_10033c714;
    _signal(0x1e);
    unaff_x21 = (char *)_copy_system_container_path();
    objc_stub::UTF8String((ID)&cf_systemgroup_com_apple_regulatory_images);
    lVar8 = _copy_group_container_path();
    objc_stub::UTF8String((ID)&cf_systemgroup_com_apple_pisco_suinfo);
    lVar9 = _copy_group_container_path();
    objc_stub::UTF8String((ID)&cf_systemgroup_com_apple_mobileactivationd);
    lVar10 = _copy_group_container_path();
    pcVar15 = unaff_x21;
    if ((((unaff_x21 == (char *)0x0) || (lVar8 == 0)) || (lVar9 == 0)) || (lVar10 == 0))
    goto LAB_10033c718;
    local_6e0 = lVar10;
    local_6d8 = lVar9;
    local_6d0 = pcVar6;
    local_6c8 = pcVar5;
    local_6b8 = lVar8;
    local_6b0 = unaff_x21;
    local_4b8 = unaff_x21;
    local_4b0 = lVar8;
    local_4a8 = lVar9;
    local_4a0 = lVar10;
    local_6a0 = NSArray::arrayWithObjects_count_
                          ((ID)PTR__OBJC_CLASS___NSArray_1003fb118,&local_4b8,4);
    local_648[2] = 0;
    local_648[1] = 0;
    uStack_628 = 0;
    local_630 = (long *)0x0;
    uStack_618 = 0;
    local_620 = 0;
    uStack_608 = 0;
    local_610 = 0;
    pcVar11 = (char *)NSArray::countByEnumeratingWithState_objects_count_
                                (local_6a0,local_648 + 1,auStack_538,0x10);
    if (pcVar11 == (char *)0x0) {
      pcVar5 = (char *)0x0;
      IVar14 = 0;
      pcVar11 = pcVar6;
    }
    else {
      pcVar5 = (char *)0x0;
      lVar8 = *local_630;
      unaff_x21 = *(char **)PTR__NSURLIsExcludedFromBackupKey_1003fb108;
      do {
        lVar9 = 0;
        pcVar6 = pcVar5;
        do {
          if (*local_630 != lVar8) {
            _objc_enumerationMutation(local_6a0);
          }
          IVar12 = NSURL::fileURLWithPath_
                             ((ID)PTR__OBJC_CLASS___NSURL_1003fb178,
                              *(undefined8 *)(local_648[2] + lVar9 * 8));
          local_650 = (char *)0x0;
          local_648[0] = 0;
          IVar13 = NSURL::getResourceValue_forKey_error_(IVar12,local_648,unaff_x21,&local_650);
          IVar14 = local_648[0];
          pcVar5 = local_650;
          if ((IVar13 & 1) == 0) {
            _main_cold_4(local_650);
            goto LAB_10033c700;
          }
          lVar10 = _isNSNumber(local_648[0]);
          if ((lVar10 == 0) || (IVar13 = objc_stub::boolValue(IVar14), (IVar13 & 1) == 0)) {
            local_658 = pcVar5;
            IVar12 = NSURL::setResourceValue_forKey_error_
                               (IVar12,PTR____kCFBooleanTrue_1003fb198,unaff_x21,&local_658);
            pcVar5 = local_658;
            if ((IVar12 & 1) == 0) {
              _main_cold_5(local_658);
              goto LAB_10033c710;
            }
          }
          lVar9 = lVar9 + 1;
          pcVar11 = pcVar11 + -1;
          pcVar6 = pcVar5;
        } while (pcVar11 != (char *)0x0);
        pcVar11 = (char *)objc_stub::countByEnumeratingWithState_objects_count_
                                    (local_6a0,local_648 + 1,auStack_538,0x10);
      } while (pcVar11 != (char *)0x0);
    }
    local_6e8 = IVar14;
    uVar3 = _getuid();
    iVar2 = _getpwuid_r(uVar3,&local_5f0,auStack_498,0x400,&local_5f8);
    pcVar15 = unaff_x21;
    if ((iVar2 != 0) || (local_5f8 == (undefined8 *)0x0)) goto LAB_10033c71c;
    pcVar11 = "main";
    _maLog("main",0,&cf_____________________MobileActivationStartup_____________________);
    IVar14 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
    local_730 = (char *)GestaltHlpr::copyAnswer_(IVar14,(__CFString *)&cf_BuildVersion);
    _maLog("main",0,&cf_build_version___);
    iVar2 = _is_internal_build(0);
    pcVar6 = "false";
    pcVar15 = "true";
    local_730 = pcVar15;
    if (iVar2 == 0) {
      local_730 = pcVar6;
    }
    _maLog("main",0,&cf_internal_build__s);
    local_730 = (char *)(ulong)*(uint *)(local_5f8 + 2);
    _maLog("main",0,&cf_uid__d);
    local_730 = (char *)*local_5f8;
    _maLog("main",0,&cf_user_name__s);
    local_730 = local_6b0;
    _maLog("main",0,&cf_system_container_path___);
    local_730 = (char *)local_6b8;
    _maLog("main",0,&cf_regulatory_images_path___);
    IVar14 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
    local_730 = (char *)GestaltHlpr::copyAnswer_(IVar14,(__CFString *)&cf_HWModelStr);
    _maLog("main",0,&cf_hardware_model___);
    local_730 = (char *)_get_device_type(0);
    _maLog("main",0,&cf_product_type___);
    local_730 = (char *)_get_device_class(0);
    _maLog("main",0,&cf_device_class___);
    iVar2 = _is_product_cellular(0);
    local_730 = pcVar15;
    if (iVar2 == 0) {
      local_730 = pcVar6;
    }
    _maLog("main",0,&cf_has_baseband__s);
    iVar2 = _use_hactivation();
    local_730 = pcVar15;
    if (iVar2 == 0) {
      local_730 = pcVar6;
    }
    _maLog("main",0,&cf_should_hactivate__s);
    iVar2 = _is_product_fpga();
    local_730 = pcVar15;
    if (iVar2 == 0) {
      local_730 = pcVar6;
    }
    _maLog("main",0,&cf_is_fpga__s);
    iVar2 = _is_devfused_undemoted();
    local_730 = pcVar15;
    if (iVar2 == 0) {
      local_730 = pcVar6;
    }
    _maLog("main",0,&cf_is_devfused_undemoted__s);
    iVar2 = _is_prodfused_demoted();
    local_730 = pcVar15;
    if (iVar2 == 0) {
      local_730 = pcVar6;
    }
    _maLog("main",0,&cf_is_prodfused_demoted__s);
    pcVar15 = (char *)_copy_soc_generation();
    local_730 = pcVar15;
    _maLog("main",0,&cf_soc_generation___);
    _maLog("main",0,&cf_____________________________________________________________________);
    IVar14 = _copyMobileActivationSerialQueue();
    if (IVar14 == 0) goto LAB_10033c724;
    IVar12 = _objc_alloc(&objc::class_t::DataArk);
    pcVar15 = (char *)_copy_data_ark_directory_path();
    unaff_x21 = (char *)DataArk::initWithPath_(IVar12,(ID)pcVar15);
    pcVar11 = unaff_x21;
    if (unaff_x21 == (char *)0x0) goto LAB_10033c72c;
    iVar2 = _is_internal_build();
    local_708 = IVar14;
    if (iVar2 == 0) {
      local_6f8 = 0;
      local_6f0 = 0;
      local_700 = 0;
      local_6c0 = 0;
      pcVar11 = (char *)0x0;
    }
    else {
      IVar14 = _objc_alloc(PTR__OBJC_CLASS___NSUserDefaults_1003fb180);
      IVar14 = NSUserDefaults::persistentDomainForName_(IVar14,local_6a8);
      IVar12 = NSUserDefaults::objectForKey_(IVar14,&cf_DeleteExistingUCRT);
      lVar8 = _isNSNumber(IVar12);
      if (lVar8 != 0) {
        IVar12 = NSUserDefaults::objectForKey_(IVar14,&cf_DeleteExistingUCRT);
        IVar12 = NSUserDefaults::boolValue(IVar12);
        if ((int)IVar12 != 0) {
          _maLog("perform_boot_initialization_tasks",0,&cf_OVERRIDE_DeletingexistingUCRT_OOB_);
          _deleteUCRT(unaff_x21,0);
          _data_ark_remove(unaff_x21,0,&cf_UCRTOOBForbidden);
        }
      }
      IVar12 = NSUserDefaults::objectForKey_(IVar14,&cf_UCRTHealingRequired);
      lVar8 = _isNSNumber(IVar12);
      if (lVar8 != 0) {
        IVar12 = NSUserDefaults::objectForKey_(IVar14,&cf_UCRTHealingRequired);
        IVar12 = NSUserDefaults::boolValue(IVar12);
        if ((int)IVar12 != 0) {
          _maLog("perform_boot_initialization_tasks",0,&cf_OVERRIDE_DeletingexistingUCRT_Healing_);
          _deleteUCRT(unaff_x21,0);
          _data_ark_remove(unaff_x21,0,&cf_UCRTOOBForbidden);
          _data_ark_set(unaff_x21,0,&cf_UCRTHealingRequired,PTR____kCFBooleanTrue_1003fb198,1);
        }
      }
      IVar12 = NSUserDefaults::objectForKey_(IVar14,&cf_DeleteExistingDCRT);
      lVar8 = _isNSNumber(IVar12);
      local_718 = &cf_UCRTHealingRequired;
      local_728 = &cf_DeleteExistingDCRT;
      if (lVar8 == 0) {
LAB_10033bb90:
        pcVar11 = (char *)0x0;
      }
      else {
        IVar12 = NSUserDefaults::objectForKey_(IVar14,&cf_DeleteExistingDCRT);
        IVar12 = NSUserDefaults::boolValue(IVar12);
        if ((int)IVar12 == 0) goto LAB_10033bb90;
        _maLog("perform_boot_initialization_tasks",0,&cf_OVERRIDE_DeletingexistingDCRT);
        _deleteDCRT(unaff_x21,0,0);
        _data_ark_remove(unaff_x21,0,&cf_DCRTOOBForbidden);
        local_540 = (char *)0x0;
        uVar7 = _libaks_system_key_operate(9,1,&local_540);
        pcVar11 = local_540;
        if (((uVar7 & 1) == 0) &&
           (uVar7 = _mobileactivationErrorHasDomainAndErrorCode
                              (local_540,&cf_com_apple_MobileActivation_ErrorDomain,
                               0xfffffffffffffffd), (uVar7 & 1) == 0)) {
          local_730 = pcVar11;
          _maLog("perform_boot_initialization_tasks",0,&cf_FailedtobumpDAK___);
        }
        local_548 = pcVar11;
        uVar7 = _libaks_system_key_operate(9,2,&local_548);
        pcVar11 = local_548;
        if (((uVar7 & 1) == 0) &&
           (uVar7 = _mobileactivationErrorHasDomainAndErrorCode
                              (local_548,&cf_com_apple_MobileActivation_ErrorDomain,
                               0xfffffffffffffffd), (uVar7 & 1) == 0)) {
          local_730 = pcVar11;
          _maLog("perform_boot_initialization_tasks",0,&cf_FailedtocommitDAK___);
        }
      }
      IVar12 = NSUserDefaults::objectForKey_(IVar14,&cf_DeleteExistingSDCRT);
      lVar8 = _isNSNumber(IVar12);
      local_710 = &cf_DeleteExistingUCRT;
      local_720 = &cf_DeleteExistingSDCRT;
      if (lVar8 != 0) {
        IVar12 = NSUserDefaults::objectForKey_(IVar14,&cf_DeleteExistingSDCRT);
        IVar12 = NSUserDefaults::boolValue(IVar12);
        if ((int)IVar12 != 0) {
          _maLog("perform_boot_initialization_tasks",0,&cf_OVERRIDE_DeletingexistingSDCRT);
          local_88 = &cf_sdcrtAttestation;
          local_80 = PTR____kCFBooleanTrue_1003fb198;
          IVar12 = NSDictionary::dictionaryWithObjects_forKeys_count_
                             ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_80,&local_88,1);
          _deleteDCRT(unaff_x21,IVar12,0);
          _data_ark_remove(unaff_x21,0,&cf_SDCRTOOBForbidden);
          local_550 = pcVar11;
          uVar7 = _libaks_system_key_operate(10,1,&local_550);
          pcVar11 = local_550;
          if (((uVar7 & 1) == 0) &&
             (uVar7 = _mobileactivationErrorHasDomainAndErrorCode
                                (local_550,&cf_com_apple_MobileActivation_ErrorDomain,
                                 0xfffffffffffffffd), (uVar7 & 1) == 0)) {
            uVar16 = _copyLoggingHandle();
            iVar2 = _os_log_type_enabled(uVar16,0);
            if (iVar2 != 0) {
              local_5a0 = 0x8400102;
              uStack_59c = SUB84(pcVar11,0);
              uStack_598 = (undefined4)((ulong)pcVar11 >> 0x20);
              __os_log_impl(0x100000000,uVar16,0,"Failed to bump SDAK: %@",&local_5a0,0xc);
            }
          }
          local_558 = pcVar11;
          uVar7 = _libaks_system_key_operate(10,2,&local_558);
          pcVar11 = local_558;
          if (((uVar7 & 1) == 0) &&
             (uVar7 = _mobileactivationErrorHasDomainAndErrorCode
                                (local_558,&cf_com_apple_MobileActivation_ErrorDomain,
                                 0xfffffffffffffffd), (uVar7 & 1) == 0)) {
            local_730 = pcVar11;
            _maLog("perform_boot_initialization_tasks",0,&cf_FailedtocommitSDAK___);
          }
        }
      }
      IVar12 = NSUserDefaults::objectForKey_(IVar14,&cf_DeleteExistingPCRT);
      lVar8 = _isNSNumber(IVar12);
      pcVar17 = local_728;
      if (lVar8 == 0) {
LAB_10033bf00:
        local_6f0 = 0;
      }
      else {
        IVar12 = NSUserDefaults::objectForKey_(IVar14,&cf_DeleteExistingPCRT);
        IVar12 = NSUserDefaults::boolValue(IVar12);
        if ((int)IVar12 == 0) goto LAB_10033bf00;
        _maLog("perform_boot_initialization_tasks",0,&cf_OVERRIDE_DeletingexistingPCRT);
        IVar12 = _copy_suinfo_directory_path();
        local_6f0 = objc_stub::stringByAppendingPathComponent_(IVar12,&cf_psc_sui);
        if (local_6f0 != 0) {
          IVar12 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
          NSFileManager::removeItemAtPath_error_(IVar12,local_6f0,0);
        }
        _data_ark_remove(unaff_x21,0,&cf_PCRTToken);
        _data_ark_remove(unaff_x21,0,&cf_CollectionLastPerformed);
        _data_ark_remove(unaff_x21,0,&cf_PCRTCollectionString);
        _data_ark_remove(unaff_x21,0,&cf_PCRTCollectionStringBuild);
      }
      IVar12 = NSUserDefaults::objectForKeyedSubscript_(IVar14,&cf_ShiptoCountryCode);
      lVar8 = _isNSString(IVar12);
      if (lVar8 == 0) {
LAB_10033c070:
        local_700 = 0;
        local_6f8 = 0;
        local_6c0 = 0;
      }
      else {
        IVar12 = _copy_activation_record(unaff_x21);
        local_6c0 = objc_stub::mutableCopy(IVar12);
        if (local_6c0 == 0) goto LAB_10033c070;
        _maLog("perform_boot_initialization_tasks",0,&cf_OVERRIDE_Overridingthedeviceregioninfofile)
        ;
        local_98 = &cf_ShiptoCountryCode;
        local_90 = NSUserDefaults::objectForKeyedSubscript_(IVar14,&cf_ShiptoCountryCode);
        local_6f8 = NSDictionary::dictionaryWithObjects_forKeys_count_
                              ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_90,&local_98,1);
        local_560 = pcVar11;
        local_700 = NSJSONSerialization::dataWithJSONObject_options_error_
                              ((ID)PTR__OBJC_CLASS___NSJSONSerialization_1003fb228,local_6f8,0,
                               &local_560);
        pcVar11 = local_560;
        IVar14 = local_6c0;
        if (local_700 == 0) {
LAB_10033c080:
          local_730 = pcVar11;
          _maLog("perform_boot_initialization_tasks",0,
                 &cf_Failedtooverridethedeviceregioninfofile___);
        }
        else {
          objc_stub::setObject_forKeyedSubscript_(local_6c0,local_700,&cf_RegulatoryInfo);
          local_568 = pcVar11;
          uVar7 = _store_device_region_info(IVar14,&local_568);
          pcVar11 = local_568;
          if ((uVar7 & 1) == 0) goto LAB_10033c080;
        }
      }
      pcVar1 = local_6a8;
      uVar16 = *(undefined8 *)PTR__kCFBooleanFalse_1003fb1a8;
      _CFPreferencesSetAppValue(local_710,uVar16,local_6a8);
      _CFPreferencesSetAppValue(local_718,uVar16,pcVar1);
      _CFPreferencesSetAppValue(&cf_DeleteExistingPCRT,uVar16,pcVar1);
      _CFPreferencesSetAppValue(pcVar17,uVar16,pcVar1);
      _CFPreferencesSetAppValue(local_720,uVar16,pcVar1);
      _CFPreferencesSetAppValue(&cf_ShiptoCountryCode,0,pcVar1);
      _CFPreferencesAppSynchronize(pcVar1);
    }
    pcVar17 = (cfstringStruct *)_data_ark_copy(unaff_x21,0,&cf_BootSessionUUID);
    lVar8 = _isNSString();
    if (lVar8 == 0) {
      pcVar17 = &cf___;
    }
    IVar14 = _copy_bootsession_uuid(0);
    if (IVar14 == 0) {
      pcVar15 = (char *)_createMobileActivationError
                                  ("perform_boot_initialization_tasks",0xb4,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                                   &cf_FailedtoretrievebootsessionUUID_);
LAB_10033c238:
      _objc_retainAutorelease(pcVar15);
      bVar19 = false;
    }
    else {
      IVar12 = objc_stub::isEqualToString_(IVar14,pcVar17);
      pcVar15 = pcVar5;
      if ((IVar12 & 1) == 0) {
        local_570 = pcVar11;
        uVar4 = _security_committed_uik_is_legacy(&local_570);
        pcVar11 = local_570;
        uVar16 = 0;
        if (((uVar4 & 1) == 0) && (local_570 != (char *)0x0)) {
          pcVar15 = (char *)_createMobileActivationError
                                      ("perform_boot_initialization_tasks",0xbb,
                                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff
                                       ,local_570,&cf_FailedtoquerylegacyUIKsupport_);
          goto LAB_10033c238;
        }
        if (uVar4 != 0) {
          uVar16 = _data_ark_set(unaff_x21,0,&cf_UIKUpgradeRequired,PTR____kCFBooleanTrue_1003fb198,
                                 1);
        }
        uVar16 = _copyRTCResetSerialQueue(uVar16);
        local_5a0 = SUB84(PTR___NSConcreteStackBlock_1003fb498,0);
        uStack_59c = (undefined4)((ulong)PTR___NSConcreteStackBlock_1003fb498 >> 0x20);
        uStack_598 = 0xc2000000;
        uStack_594 = 0;
        local_590 = ___perform_boot_initialization_tasks_block_invoke;
        puStack_588 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
        local_580 = unaff_x21;
        local_578 = IVar14;
        _dispatch_async(uVar16,&local_5a0);
        _data_ark_remove(unaff_x21,0,&cf_UCRTOOBForbidden);
        _data_ark_remove(unaff_x21,0,&cf_UCRTOOBForbiddenCount);
        _data_ark_remove(unaff_x21,0,&cf_DCRTOOBForbidden);
        _data_ark_remove(unaff_x21,0,&cf_DCRTOOBForbiddenCount);
        _data_ark_remove(unaff_x21,0,&cf_SDCRTOOBForbidden);
        _data_ark_remove(unaff_x21,0,&cf_SDCRTOOBForbiddenCount);
        bVar19 = true;
        pcVar11 = unaff_x21;
      }
      else {
        bVar19 = true;
      }
    }
    if (!bVar19) goto LAB_10033c734;
    iVar2 = _data_migration_supported(0);
    if ((iVar2 == 0) || (iVar2 = _preSydroDataMigrationCompleted(unaff_x21), iVar2 != 0)) {
      local_660 = pcVar15;
      pcVar11 = (char *)_performMigration(unaff_x21,&local_660);
      pcVar6 = local_660;
      pcVar15 = local_660;
      IVar14 = local_708;
      if (((ulong)pcVar11 & 1) == 0) {
        _main_cold_8(local_660);
        goto LAB_10033c758;
      }
    }
    else {
      iVar2 = _data_migration_supported();
      IVar14 = local_708;
      if ((iVar2 != 0) && (uVar7 = _preSydroDataMigrationCompleted(unaff_x21), (uVar7 & 1) == 0)) {
        pdVar18 = _dispatch_get_global_queue(0,0);
        local_690 = PTR___NSConcreteStackBlock_1003fb498;
        local_688 = 0xc2000000;
        local_680 = ___main_block_invoke;
        puStack_678 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
        local_670 = IVar14;
        local_668 = unaff_x21;
        _dispatch_async(pdVar18,&local_690);
      }
    }
    local_698 = pcVar15;
    uVar7 = _initializeTrialClient(unaff_x21,&local_698);
    pcVar11 = local_698;
    if ((uVar7 & 1) == 0) goto LAB_10033c73c;
    IVar12 = _objc_alloc(&objc::class_t::MobileActivationDaemon);
    pcVar6 = (char *)MobileActivationDaemon::initWithContext_Queue_(IVar12,(ID)unaff_x21,IVar14);
    if (pcVar6 != (char *)0x0) {
      objc_stub::UTF8String((ID)local_6a8);
      uVar7 = _os_variant_is_darwinos();
      if (((uVar7 & 1) == 0) && (uVar7 = _init_lockdown_server(pcVar6,IVar14), (uVar7 & 1) == 0)) {
LAB_10033c758:
        lVar8 = _main_cold_10(pcVar11);
        pcStack_738 = ___main_block_invoke;
        pcStack_750 = pcVar11;
        pcStack_748 = pcVar6;
        puStack_740 = &stack0xfffffffffffffff0;
        _DMPerformMigrationReturningAfterPlugin(&cf_com_apple_MobileActivationMigrator);
        uStack_758 = *(undefined8 *)(lVar8 + 0x28);
        puStack_778 = PTR___NSConcreteStackBlock_1003fb498;
        uStack_770 = 0xc2000000;
        pcStack_768 = ___main_block_invoke_2;
        puStack_760 = &___block_descriptor_40_e8_32s_e5_v8__0l;
        _dispatch_sync(*(undefined8 *)(lVar8 + 0x20),&puStack_778);
        return 0;
      }
      if (_copyNotificationSerialQueue_onceToken != -1) {
LAB_10033c700:
        _main_cold_11();
      }
      local_5a0 = SUB84(PTR___NSConcreteStackBlock_1003fb498,0);
      uStack_59c = (undefined4)((ulong)PTR___NSConcreteStackBlock_1003fb498 >> 0x20);
      uStack_598 = 0xc2000000;
      uStack_594 = 0;
      local_590 = ___register_for_darwin_notifications_block_invoke;
      puStack_588 = &___block_descriptor_40_e8_32s_e33_v16__0__NSObject<OS_xpc_object>_8l;
      local_580 = unaff_x21;
      _xpc_set_event_stream_handler
                ("com.apple.notifyd.matching",_copyNotificationSerialQueue_queue,&local_5a0);
      IVar14 = _objc_alloc(PTR__OBJC_CLASS___NSXPCListener_1003fb278);
      IVar14 = NSXPCListener::initWithMachServiceName_(IVar14,local_6a8);
      NSXPCListener::setDelegate_(IVar14,pcVar6);
      NSXPCListener::resume(IVar14);
      _objc_autoreleasePoolPop(local_6c8);
      _CFRunLoopRun();
      uVar16 = 0;
      if (*(long *)PTR____stack_chk_guard_1003fb4a8 == local_78) {
        return 1;
      }
      goto LAB_10033c74c;
    }
  }
  else {
LAB_10033c710:
    _main_cold_1();
    pcVar15 = unaff_x21;
LAB_10033c714:
    _main_cold_2();
LAB_10033c718:
    _main_cold_3();
LAB_10033c71c:
    _main_cold_6(pcVar5);
LAB_10033c724:
    _main_cold_14(pcVar5);
LAB_10033c72c:
    _main_cold_13(pcVar5);
LAB_10033c734:
    _main_cold_7(pcVar15);
LAB_10033c73c:
    _main_cold_9(pcVar11);
  }
  uVar16 = _main_cold_12(pcVar11);
LAB_10033c74c:
                    /* WARNING: Subroutine does not return */
  ___stack_chk_fail(uVar16);
}

