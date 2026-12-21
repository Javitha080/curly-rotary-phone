// function: _perform_sydro_data_migration_tasks @ 100304c9c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Type propagation algorithm not settling */

undefined8 _perform_sydro_data_migration_tasks(undefined8 param_1,undefined8 *param_2)

{
  long lVar1;
  int iVar2;
  ulong uVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  long lVar7;
  long lVar8;
  long lVar9;
  ID IVar10;
  ID IVar11;
  ID IVar12;
  ID self;
  undefined8 uVar13;
  cfstringStruct *pcVar14;
  undefined8 uVar15;
  undefined8 uVar16;
  undefined8 uVar17;
  undefined8 uVar18;
  undefined8 uVar19;
  undefined8 uVar20;
  bool bVar21;
  ID IVar22;
  long local_528;
  long local_4d0;
  long local_4c0;
  long local_4b8;
  long local_4b0;
  long local_4a0;
  long local_480;
  ID local_448;
  long local_430;
  long local_428;
  long local_418;
  long local_410;
  long local_408;
  long local_400;
  long local_3f8;
  long local_3f0;
  long local_3e8;
  long local_3e0;
  long local_3d8;
  long local_3d0;
  long local_3c8;
  long local_3c0;
  long local_3b8;
  long local_3b0;
  long local_3a8;
  long local_3a0;
  long local_398;
  long local_390;
  long local_388 [3];
  long *local_370;
  undefined8 uStack_368;
  undefined8 local_360;
  undefined8 uStack_358;
  undefined8 uStack_350;
  undefined8 uStack_348;
  long local_338 [3];
  long *local_320;
  undefined8 uStack_318;
  undefined8 local_310;
  undefined8 uStack_308;
  undefined8 uStack_300;
  undefined8 uStack_2f8;
  long local_2e8;
  long local_2e0;
  long local_2d8;
  long local_2d0;
  long local_2c8;
  long local_2c0;
  long local_2b8;
  long local_2b0;
  int local_2a4;
  long local_2a0;
  long local_298;
  undefined8 local_290;
  undefined8 local_288;
  undefined8 local_280;
  cfstringStruct *local_278;
  cfstringStruct *local_270;
  undefined *local_268;
  undefined *local_260;
  cfstringStruct *local_258;
  undefined *local_250;
  undefined8 local_248;
  undefined8 local_240;
  undefined8 local_238;
  undefined8 local_230;
  undefined *local_228;
  undefined8 local_220;
  ID local_218;
  long local_210;
  undefined8 local_208;
  undefined **local_200;
  undefined8 local_1f8;
  undefined8 local_1f0;
  undefined8 local_1e8;
  undefined8 local_1e0;
  undefined *local_1d8;
  undefined8 local_1d0;
  long local_1c8;
  long local_1c0;
  undefined1 auStack_1b8 [128];
  undefined8 local_138;
  undefined **local_130;
  undefined1 auStack_128 [128];
  cfstringStruct *local_a8;
  cfstringStruct *pcStack_a0;
  undefined *local_98;
  undefined *puStack_90;
  undefined8 local_88;
  undefined **ppuStack_80;
  long local_78;
  
  local_78 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  local_298 = 0;
  local_2a0 = 0;
  local_2a4 = -1;
  uVar3 = _preSydroDataMigrationCompleted();
  if ((uVar3 & 1) != 0) {
    local_430 = 0;
    local_528 = 0;
    local_4c0 = 0;
    local_4b8 = 0;
    local_480 = 0;
    local_4a0 = 0;
    local_4d0 = 0;
    local_4b0 = 0;
LAB_100304d68:
    uVar20 = 1;
    goto LAB_1003050dc;
  }
  IVar4 = _copy_ucrt_path();
  if (IVar4 == 0) {
    uVar19 = _createMobileActivationError
                       ("perform_sydro_data_migration_tasks",0x43a,
                        &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                        &cf_FailedtocopyUCRTpath_);
    goto LAB_100305064;
  }
  IVar5 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
  uVar19 = *(undefined8 *)PTR__NSFilePosixPermissions_1003fb1d0;
  ppuStack_80 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9df0;
  local_88 = uVar19;
  IVar6 = NSDictionary::dictionaryWithObjects_forKeys_count_
                    ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&ppuStack_80,&local_88,1);
  local_2b0 = 0;
  IVar5 = NSFileManager::createDirectoryAtPath_withIntermediateDirectories_attributes_error_
                    (IVar5,IVar4,1,IVar6,&local_2b0);
  lVar8 = local_2b0;
  if ((IVar5 & 1) == 0) {
    pcVar14 = &cf_Failedtocreate___;
    uVar19 = 0x43f;
LAB_100305030:
    uVar19 = _createMobileActivationError
                       ("perform_sydro_data_migration_tasks",uVar19,
                        &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,lVar8,pcVar14)
    ;
LAB_100305064:
    local_480 = 0;
    local_528 = 0;
  }
  else {
    IVar4 = objc_stub::stringByAppendingPathComponent_(IVar4,&cf_ucrt_pem);
    if (IVar4 == 0) {
      pcVar14 = &cf_FailedtocreateUCRTfilepath_;
      uVar19 = 0x445;
      lVar8 = 0;
      goto LAB_100305030;
    }
    local_2b8 = lVar8;
    _load_certificate(&local_298,&cf_lockdown_identities,&cf_com_apple_mobileactivation_ucrt,
                      &local_2a4,&local_2b8);
    lVar8 = local_2b8;
    if ((local_2a4 != -0x62d4) && (local_2a4 != 0)) {
      pcVar14 = &cf_Failedtoquerykeychain_;
      uVar19 = 1099;
LAB_1003053f0:
      uVar19 = _createMobileActivationError
                         ("perform_sydro_data_migration_tasks",uVar19,
                          &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,lVar8,
                          pcVar14);
      goto LAB_100305064;
    }
    if (local_298 != 0) {
      _maLog("perform_sydro_data_migration_tasks",0,&cf_MigratingUCRTfromthekeychain_);
      lVar7 = _SecCertificateCopyData(local_298);
      if (lVar7 == 0) {
        pcVar14 = &cf_FailedtocopyUCRTcertificatedata_;
        uVar19 = 0x454;
        lVar8 = 0;
        goto LAB_1003053f0;
      }
      local_2c0 = lVar8;
      lVar8 = _lockcrypto_create_pem(lVar7,"CERTIFICATE",&local_2c0);
      if (lVar8 == 0) {
        uVar19 = _createMobileActivationError
                           ("perform_sydro_data_migration_tasks",0x45a,
                            &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_2c0,
                            &cf_FailedtocreateUCRTPEMdata_);
      }
      else {
        local_2c8 = local_2c0;
        uVar3 = _store_data(IVar4,lVar8,&local_2c8);
        if ((uVar3 & 1) == 0) {
          uVar19 = _createMobileActivationError
                             ("perform_sydro_data_migration_tasks",0x45f,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                              local_2c8,&cf_FailedtostoreUCRTat___);
        }
        else {
          local_2d0 = local_2c8;
          uVar3 = _delete_certificate(&cf_lockdown_identities,&cf_com_apple_mobileactivation_ucrt,
                                      &local_2d0);
          lVar8 = local_2d0;
          if ((uVar3 & 1) != 0) {
            _maLog("perform_sydro_data_migration_tasks",0,
                   &cf_SuccessfullymigratedUCRTfromthekeychain_);
            goto LAB_1003052dc;
          }
          uVar19 = _createMobileActivationError
                             ("perform_sydro_data_migration_tasks",0x464,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                              local_2d0,&cf_FailedtodeleteUCRT_);
        }
      }
      goto LAB_100305064;
    }
LAB_1003052dc:
    IVar5 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
    local_280 = 0;
    IVar5 = NSData::initWithContentsOfFile_options_error_(IVar5,IVar4,0,&local_280);
    uVar20 = local_280;
    if (IVar5 == 0) {
LAB_10030541c:
      bVar21 = true;
    }
    else {
      lVar7 = _SecCertificateCreateWithData(*(undefined8 *)PTR__kCFAllocatorDefault_1003fb1a0,IVar5)
      ;
      if (lVar7 == 0) {
        bVar21 = true;
      }
      else {
        local_288 = uVar20;
        lVar9 = _lockcrypto_create_pem(IVar5,"CERTIFICATE",&local_288);
        if (lVar9 == 0) {
          lVar8 = _createMobileActivationError
                            ("convert_ucrt_from_der_to_pem",0xd8,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_288
                             ,&cf_FailedtocreateUCRTPEMdata_);
        }
        else {
          local_290 = local_288;
          uVar3 = _store_data(IVar4,lVar9,&local_290);
          if ((uVar3 & 1) != 0) {
            _CFRelease(lVar7);
            goto LAB_10030541c;
          }
          lVar8 = _createMobileActivationError
                            ("convert_ucrt_from_der_to_pem",0xdd,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_290
                             ,&cf_FailedtostoreUCRTat___);
        }
        _CFRelease(lVar7);
        _objc_retainAutorelease(lVar8);
        bVar21 = false;
      }
    }
    if (!bVar21) {
      uVar19 = _createMobileActivationError
                         ("perform_sydro_data_migration_tasks",0x46e,
                          &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,lVar8,
                          &cf_FailedtomigrateUCRTfromDERtoPEM_);
      goto LAB_100305064;
    }
    local_2d8 = lVar8;
    lVar7 = _copy_keychain_data(&cf_lockdown_identities,&cf_com_apple_mobileactivationd_dcrt,
                                &local_2a4,&local_2d8);
    lVar8 = local_2d8;
    if ((local_2a4 == -0x62d4) || (local_2a4 == 0)) {
      local_428 = local_2d8;
      if (lVar7 != 0) {
        _maLog("perform_sydro_data_migration_tasks",0,&cf_MigratingDCRTfromthekeychain_);
        local_a8 = &cf_UseCommittedDAK;
        pcStack_a0 = &cf_SkipCertificateValidation;
        local_98 = PTR____kCFBooleanTrue_1003fb198;
        puStack_90 = PTR____kCFBooleanTrue_1003fb198;
        IVar4 = NSDictionary::dictionaryWithObjects_forKeys_count_
                          ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_98,&local_a8,2);
        local_2e0 = lVar8;
        uVar3 = _storeDCRT(param_1,lVar7,IVar4,&local_2e0);
        if ((uVar3 & 1) == 0) {
          uVar19 = _createMobileActivationError
                             ("perform_sydro_data_migration_tasks",0x488,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                              local_2e0,&cf_FailedtostoreDCRT_);
          goto LAB_100305064;
        }
        local_2e8 = local_2e0;
        uVar3 = _delete_keychain_data
                          (&cf_lockdown_identities,&cf_com_apple_mobileactivationd_dcrt,&local_2e8);
        local_428 = local_2e8;
        if ((uVar3 & 1) == 0) {
          uVar19 = _createMobileActivationError
                             ("perform_sydro_data_migration_tasks",0x48d,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                              local_2e8,&cf_FailedtodeleteDCRT_);
          goto LAB_100306068;
        }
        _maLog("perform_sydro_data_migration_tasks",0,&cf_SuccessfullymigratedDCRTfromthekeychain_);
      }
      uStack_308 = 0;
      local_310 = 0;
      uStack_2f8 = 0;
      uStack_300 = 0;
      local_338[2] = 0;
      local_338[1] = 0;
      uStack_318 = 0;
      local_320 = (long *)0x0;
      local_448 = NSConstantArray::countByEnumeratingWithState_objects_count_
                            (0x1003fa608,local_338 + 1,auStack_128,0x10);
      if (local_448 != 0) {
        lVar8 = *local_320;
        do {
          IVar4 = 0;
          do {
            if (*local_320 != lVar8) {
              _objc_enumerationMutation(&PTR__OBJC_CLASS___NSConstantArray_1003fa608);
            }
            IVar22 = *(ID *)(local_338[2] + IVar4 * 8);
            IVar5 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            IVar5 = NSFileManager::contentsOfDirectoryAtPath_error_(IVar5,IVar22,0);
            IVar6 = NSFileManager::count(IVar5);
            if (IVar6 != 0) {
              IVar6 = _copy_activation_records_directory_path();
              IVar10 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
              local_130 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9e08;
              local_138 = uVar19;
              IVar11 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                 ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_130,&local_138
                                  ,1);
              local_338[0] = local_428;
              IVar10 = NSFileManager::
                       createDirectoryAtPath_withIntermediateDirectories_attributes_error_
                                 (IVar10,IVar6,1,IVar11,local_338);
              local_428 = local_338[0];
              if ((IVar10 & 1) == 0) {
                _maLog("perform_sydro_data_migration_tasks",0,&cf_Couldnotcreatepath_____);
              }
              uStack_358 = 0;
              local_360 = 0;
              uStack_348 = 0;
              uStack_350 = 0;
              local_388[2] = 0;
              local_388[1] = 0;
              uStack_368 = 0;
              local_370 = (long *)0x0;
              IVar10 = NSFileManager::countByEnumeratingWithState_objects_count_
                                 (IVar5,local_388 + 1,auStack_1b8,0x10);
              if (IVar10 != 0) {
                lVar7 = *local_370;
                do {
                  lVar9 = 0;
                  do {
                    if (*local_370 != lVar7) {
                      _objc_enumerationMutation(IVar5);
                    }
                    uVar20 = *(undefined8 *)(local_388[2] + lVar9 * 8);
                    IVar11 = objc_stub::stringByAppendingPathComponent_(IVar22,uVar20);
                    IVar12 = objc_stub::stringByAppendingPathComponent_(IVar6,uVar20);
                    _maLog("perform_sydro_data_migration_tasks",0,&cf_Migrating__to__);
                    self = NSFileManager::defaultManager
                                     ((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
                    local_388[0] = local_428;
                    IVar12 = NSFileManager::copyItemAtPath_toPath_error_
                                       (self,IVar11,IVar12,local_388);
                    lVar1 = local_388[0];
                    if ((IVar12 & 1) == 0) {
                      _maLog("perform_sydro_data_migration_tasks",0,&cf_Failedtocopy_____);
                    }
                    IVar12 = NSFileManager::defaultManager
                                       ((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
                    local_390 = lVar1;
                    IVar11 = NSFileManager::removeItemAtPath_error_(IVar12,IVar11,&local_390);
                    local_428 = local_390;
                    if ((IVar11 & 1) == 0) {
                      _maLog("perform_sydro_data_migration_tasks",0,&cf_Failedtodelete_____);
                    }
                    lVar9 = lVar9 + 1;
                    IVar10 = IVar10 - 1;
                  } while (IVar10 != 0);
                  IVar10 = NSFileManager::countByEnumeratingWithState_objects_count_
                                     (IVar5,local_388 + 1,auStack_1b8,0x10);
                } while (IVar10 != 0);
              }
            }
            IVar4 = IVar4 + 1;
          } while (IVar4 != local_448);
          local_448 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                (0x1003fa608,local_338 + 1,auStack_128,0x10);
        } while (local_448 != 0);
      }
      IVar4 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
      IVar4 = NSFileManager::fileExistsAtPath_
                        (IVar4,&cf__private_var_mobile_Library_mad_data_ark_plist);
      if ((int)IVar4 != 0) {
        IVar4 = NSDictionary::dictionaryWithContentsOfFile_
                          ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,
                           &cf__private_var_mobile_Library_mad_data_ark_plist);
        IVar4 = NSDictionary::objectForKeyedSubscript_(IVar4,&cf__LastActivated);
        lVar8 = _isNSString();
        if ((lVar8 != 0) &&
           (uVar3 = _data_ark_exists(param_1,0,&cf_LastActivated), (uVar3 & 1) == 0)) {
          _data_ark_set(param_1,0,&cf_LastActivated,IVar4,1);
        }
        IVar4 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
        local_398 = local_428;
        IVar4 = NSFileManager::removeItemAtPath_error_
                          (IVar4,&cf__private_var_mobile_Library_mad_data_ark_plist,&local_398);
        local_428 = local_398;
        if ((IVar4 & 1) == 0) {
          _maLog("perform_sydro_data_migration_tasks",0,&cf_Failedtodelete_____);
        }
      }
      IVar4 = _data_ark_copy(param_1,0,&cf_UIKLegacyMigrationCompleted);
      lVar8 = _isNSNumber();
      if ((lVar8 == 0) || (IVar4 = objc_stub::boolValue(IVar4), (IVar4 & 1) == 0)) {
        local_3a0 = local_428;
        lVar7 = _copy_keychain_data(&cf_lockdown_identities,&cf_com_apple_mobileactivation_uik,
                                    &local_2a4,&local_3a0);
        lVar8 = local_3a0;
        if ((local_2a4 == -0x62d4) || (local_2a4 == 0)) {
          if (lVar7 == 0) {
            local_528 = 0;
            local_3b8 = local_3a0;
LAB_100306704:
            local_480 = _copy_keychain_item(&cf_lockdown_identities,
                                            &cf_com_apple_mobileactivationd_uik_v2,0,&local_2a4,
                                            &local_3b8);
            local_428 = local_3b8;
            if ((local_2a4 == -0x62d4) || (local_2a4 == 0)) {
              if (local_480 == 0) {
LAB_100306aa8:
                _data_ark_set(param_1,0,&cf_UIKLegacyMigrationCompleted,
                              PTR____kCFBooleanTrue_1003fb198,1);
                goto LAB_100305d9c;
              }
              local_3c0 = local_3b8;
              lVar7 = _security_create_external_representation(local_480,0,&local_3c0);
              lVar8 = local_3c0;
              if (lVar7 == 0) {
                uVar19 = _createMobileActivationError
                                   ("perform_sydro_data_migration_tasks",0x4fd,
                                    &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                    local_3c0,&cf_FailedtoencodeUIKasdata_);
              }
              else {
                IVar4 = _copy_uik_path(0);
                if (IVar4 == 0) {
                  uVar19 = _createMobileActivationError
                                     ("perform_sydro_data_migration_tasks",0x503,
                                      &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                      0,&cf_FailedtoretrieveUIKpath_);
                }
                else {
                  IVar5 = NSFileManager::defaultManager
                                    ((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
                  local_200 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9e08;
                  local_208 = uVar19;
                  IVar6 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                    ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_200,
                                     &local_208,1);
                  local_3c8 = lVar8;
                  IVar5 = NSFileManager::
                          createDirectoryAtPath_withIntermediateDirectories_attributes_error_
                                    (IVar5,IVar4,1,IVar6,&local_3c8);
                  lVar8 = local_3c8;
                  if ((IVar5 & 1) == 0) {
                    uVar19 = _createMobileActivationError
                                       ("perform_sydro_data_migration_tasks",0x508,
                                        &cf_com_apple_MobileActivation_ErrorDomain,
                                        0xffffffffffffffff,local_3c8,&cf_Failedtocreate___);
                  }
                  else {
                    IVar4 = objc_stub::stringByAppendingPathComponent_(IVar4,&cf_uik_pem);
                    local_3d0 = lVar8;
                    uVar3 = _store_data(IVar4,lVar7,&local_3d0);
                    if ((uVar3 & 1) == 0) {
                      uVar19 = _createMobileActivationError
                                         ("perform_sydro_data_migration_tasks",0x50f,
                                          &cf_com_apple_MobileActivation_ErrorDomain,
                                          0xffffffffffffffff,local_3d0,&cf_FailedtostoreUIK_);
                    }
                    else {
                      local_3d8 = local_3d0;
                      uVar3 = _delete_keychain_item
                                        (&cf_lockdown_identities,
                                         &cf_com_apple_mobileactivationd_uik_v2,&local_3d8);
                      local_428 = local_3d8;
                      if ((uVar3 & 1) != 0) goto LAB_100306aa8;
                      uVar19 = _createMobileActivationError
                                         ("perform_sydro_data_migration_tasks",0x514,
                                          &cf_com_apple_MobileActivation_ErrorDomain,
                                          0xffffffffffffffff,local_3d8,
                                          &cf_FailedtodeleteUIKfromkeychain_);
                    }
                  }
                }
              }
            }
            else {
              uVar19 = _createMobileActivationError
                                 ("perform_sydro_data_migration_tasks",0x4f6,
                                  &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                  local_3b8,&cf_FailedtocopyUIKfromkeychain_);
            }
          }
          else {
            _maLog("perform_sydro_data_migration_tasks",0,&cf_ConvertinglegacyUIK_);
            local_528 = _SecAccessControlCreateWithFlags
                                  (0,*(undefined8 *)
                                      PTR__kSecAttrAccessibleAlwaysThisDeviceOnlyPrivate_1003fb2c0,
                                   0x40000000,&local_2a0);
            if (local_528 == 0) {
              uVar19 = _createMobileActivationError
                                 ("perform_sydro_data_migration_tasks",0x4d5,
                                  &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                  local_2a0,&cf_Failedtocreateaccesscontrol_);
              local_480 = 0;
              local_528 = 0;
            }
            else {
              local_1f8 = *(undefined8 *)PTR__kSecAttrIsPermanent_1003fb2d8;
              local_1f0 = *(undefined8 *)PTR__kSecAttrTokenID_1003fb338;
              local_1d0 = *(undefined8 *)PTR__kSecAttrTokenIDAppleKeyStore_1003fb340;
              local_1d8 = PTR____kCFBooleanFalse_1003fb190;
              local_1e8 = *(undefined8 *)PTR__kSecAttrTokenOID_1003fb350;
              local_1e0 = *(undefined8 *)PTR__kSecAttrAccessControl_1003fb2a0;
              local_1c8 = lVar7;
              local_1c0 = local_528;
              IVar4 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_1d8,&local_1f8,
                                 4);
              IVar5 = NSData::data((ID)PTR__OBJC_CLASS___NSData_1003fb128);
              local_480 = _SecKeyCreateWithData(IVar5,IVar4,&local_2a0);
              if (local_480 == 0) {
                uVar19 = _createMobileActivationError
                                   ("perform_sydro_data_migration_tasks",0x4e0,
                                    &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                    local_2a0,&cf_FailedtoconvertlegacyUIK_);
                local_480 = 0;
              }
              else {
                local_3a8 = lVar8;
                uVar3 = _store_keychain_item
                                  (local_480,&cf_lockdown_identities,
                                   &cf_com_apple_mobileactivationd_uik_v2,0,&local_3a8);
                if ((uVar3 & 1) == 0) {
                  uVar19 = _createMobileActivationError
                                     ("perform_sydro_data_migration_tasks",0x4e5,
                                      &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                      local_3a8,&cf_FailedtostoreUIK_);
                }
                else {
                  local_3b0 = local_3a8;
                  uVar3 = _delete_keychain_data
                                    (&cf_lockdown_identities,&cf_com_apple_mobileactivation_uik,
                                     &local_3b0);
                  lVar8 = local_3b0;
                  if ((uVar3 & 1) != 0) {
                    _maLog("perform_sydro_data_migration_tasks",0,
                           &cf_SuccessfullyconvertedlegacyUIK_);
                    _CFRelease(local_480);
                    local_3b8 = lVar8;
                    goto LAB_100306704;
                  }
                  uVar19 = _createMobileActivationError
                                     ("perform_sydro_data_migration_tasks",0x4ea,
                                      &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                      local_3b0,&cf_FailedtodeleteUIKfromkeychain_);
                }
              }
            }
          }
        }
        else {
          uVar19 = _createMobileActivationError
                             ("perform_sydro_data_migration_tasks",0x4cc,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                              local_3a0,&cf_FailedtocopyUIKfromkeychain_);
          local_480 = 0;
          local_528 = 0;
        }
      }
      else {
        local_480 = 0;
        local_528 = 0;
LAB_100305d9c:
        IVar4 = _data_ark_copy(param_1,0,&cf_MFIFactoryCertificatesMigrationCompleted);
        lVar8 = _isNSNumber();
        if ((lVar8 != 0) && (IVar4 = objc_stub::boolValue(IVar4), (IVar4 & 1) != 0)) {
          local_4b0 = 0;
          local_4a0 = 0;
          local_430 = 0;
          local_4d0 = 0;
          local_4c0 = 0;
          local_4b8 = 0;
LAB_1003071e4:
          IVar4 = _data_ark_copy(param_1,0,&cf_FactoryDCRTMigrationCompleted);
          lVar8 = _isNSNumber();
          if ((lVar8 == 0) || (IVar4 = objc_stub::boolValue(IVar4), (IVar4 & 1) == 0)) {
            IVar4 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
            IVar4 = NSData::initWithContentsOfFile_(IVar4,&cf__private_var_hardware_dcrt_dcrt_der);
            if (IVar4 != 0) {
              local_258 = &cf_UseCommittedDAK;
              local_250 = PTR____kCFBooleanTrue_1003fb198;
              IVar5 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_250,&local_258,
                                 1);
              local_410 = local_428;
              uVar3 = _storeDCRT(param_1,IVar4,IVar5,&local_410);
              local_428 = local_410;
              if ((uVar3 & 1) == 0) {
                uVar19 = _copyLoggingHandle(0);
                iVar2 = _os_log_type_enabled(uVar19,0x11);
                if (iVar2 != 0) {
                  _perform_sydro_data_migration_tasks_cold_2(local_428,uVar19);
                }
                local_428 = 0;
              }
              else {
                _maLog("perform_sydro_data_migration_tasks",0,
                       &cf_SuccessfullymigratedfactoryDCRTcerts_key_);
              }
            }
            IVar4 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            NSFileManager::removeItemAtPath_error_(IVar4,&cf__private_var_hardware_dcrt_dcrt_der,0);
            _data_ark_set(param_1,0,&cf_FactoryDCRTMigrationCompleted,
                          PTR____kCFBooleanTrue_1003fb198,1);
          }
          IVar4 = _data_ark_copy(param_1,0,&cf_FactorySDCRTMigrationCompleted);
          lVar8 = _isNSNumber();
          if ((lVar8 == 0) || (IVar4 = objc_stub::boolValue(IVar4), (IVar4 & 1) == 0)) {
            IVar4 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
            IVar4 = NSData::initWithContentsOfFile_(IVar4);
            if (IVar4 != 0) {
              local_278 = &cf_UseCommittedDAK;
              local_270 = &cf_sdcrtAttestation;
              local_268 = PTR____kCFBooleanTrue_1003fb198;
              local_260 = PTR____kCFBooleanTrue_1003fb198;
              IVar5 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_268,&local_278,
                                 2);
              local_418 = local_428;
              uVar3 = _storeDCRT(param_1,IVar4,IVar5,&local_418);
              lVar8 = local_418;
              if ((uVar3 & 1) == 0) {
                uVar19 = _copyLoggingHandle(0);
                iVar2 = _os_log_type_enabled(uVar19,0x11);
                if (iVar2 != 0) {
                  _perform_sydro_data_migration_tasks_cold_3(lVar8,uVar19);
                }
              }
              else {
                _maLog("perform_sydro_data_migration_tasks",0,
                       &cf_SuccessfullymigratedfactorySDCRTcerts_key_);
              }
            }
            IVar4 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            NSFileManager::removeItemAtPath_error_
                      (IVar4,&cf__private_var_hardware_sdcrt_sdcrt_der,0);
            _data_ark_set(param_1,0,&cf_FactorySDCRTMigrationCompleted,
                          PTR____kCFBooleanTrue_1003fb198,1);
          }
          if (((local_298 != 0) || (local_298 = _copyUCRT(param_1,0), local_298 != 0)) &&
             (lVar8 = _lockcrypto_query_certificate_properties
                                (local_298,&cf_1_2_840_113635_100_8_7,0), lVar8 == 0)) {
            _maLog("perform_sydro_data_migration_tasks",0,&cf_ExistingUCRTdoesnotcontaintheOID___);
            uVar20 = 1;
            _data_ark_set(param_1,0,&cf_UCRTUpgradeRequired,PTR____kCFBooleanTrue_1003fb198,1);
            goto LAB_1003050dc;
          }
          goto LAB_100304d68;
        }
        local_3e0 = 0;
        lVar8 = _copyRootCertificate(3,0,&local_3e0);
        if (lVar8 == 0) {
          uVar19 = _createMobileActivationError
                             ("perform_sydro_data_migration_tasks",0x527,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                              local_3e0,&cf_FailedtoloadBAArootCAcertificate_);
        }
        else {
          local_3e8 = local_3e0;
          local_4d0 = _lockcrypto_cert_from_pem_data(lVar8,&local_3e8);
          local_428 = local_3e8;
          if (local_4d0 != 0) {
            IVar4 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            IVar4 = NSFileManager::fileExistsAtPath_(IVar4,&cf__private_var_hardware_factory_mfi);
            if ((int)IVar4 == 0) {
              local_4b0 = 0;
              local_4a0 = 0;
              local_430 = 0;
              local_4c0 = 0;
              local_4b8 = 0;
            }
            else {
              uVar19 = *(undefined8 *)PTR__kSecAttrAccessibleAlwaysThisDeviceOnlyPrivate_1003fb2c0;
              uVar20 = *(undefined8 *)PTR__kSecAttrIsPermanent_1003fb2d8;
              uVar15 = *(undefined8 *)PTR__kSecAttrTokenID_1003fb338;
              uVar16 = *(undefined8 *)PTR__kSecAttrTokenIDAppleKeyStore_1003fb340;
              uVar17 = *(undefined8 *)PTR__kSecAttrTokenOID_1003fb350;
              uVar18 = *(undefined8 *)PTR__kSecAttrAccessControl_1003fb2a0;
              iVar2 = 1;
              do {
                NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_1003fb258,&cf____u);
                IVar4 = NSString::stringWithFormat_
                                  ((ID)PTR__OBJC_CLASS___NSString_1003fb258,&cf____rk_scrt);
                IVar5 = NSString::stringWithFormat_
                                  ((ID)PTR__OBJC_CLASS___NSString_1003fb258,&cf____combined_scrt);
                IVar6 = NSString::stringWithFormat_
                                  ((ID)PTR__OBJC_CLASS___NSString_1003fb258,
                                   &cf__private_var_hardware_factory_mfi_mfi_u_cert_der);
                IVar22 = NSString::stringWithFormat_
                                   ((ID)PTR__OBJC_CLASS___NSString_1003fb258,
                                    &cf__private_var_hardware_factory_mfi_mfi_u_key_der);
                IVar10 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
                IVar10 = NSData::initWithContentsOfFile_(IVar10,IVar6);
                if (IVar10 == 0) {
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",0x53e,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0
                                     ,&cf_Failedtoload___);
                  local_430 = 0;
                  local_4b8 = 0;
                  local_4b0 = 0;
                  local_4a0 = 0;
                  local_4c0 = 0;
                  goto LAB_10030715c;
                }
                local_3f0 = local_428;
                IVar11 = _parseDERCertificatesFromChain(IVar10,&local_3f0);
                lVar8 = local_3f0;
                if (IVar11 == 0) {
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",0x544,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     local_3f0,&cf_Failedtoparsecertificatechainfromdata_);
                  local_430 = 0;
                  local_4b0 = 0;
LAB_100306e84:
                  local_4a0 = 0;
                  local_4b8 = 0;
                  local_4c0 = 0;
LAB_10030715c:
                  uVar13 = 0;
                  goto LAB_100307168;
                }
                IVar12 = objc_stub::objectAtIndexedSubscript_(IVar11,0);
                local_430 = _SecCertificateCreateWithData(0,IVar12);
                if (local_430 == 0) {
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",0x54a,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0
                                     ,&cf_Failedtocreateleafcertificatefromdata_);
                  local_430 = 0;
LAB_100306e24:
                  local_4b0 = 0;
                  goto LAB_100306e84;
                }
                IVar11 = objc_stub::objectAtIndexedSubscript_(IVar11,1);
                local_4b0 = _SecCertificateCreateWithData(0,IVar11);
                if (local_4b0 == 0) {
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",0x550,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0
                                     ,&cf_Failedtocreateintermediatecertificatefromdata_);
                  goto LAB_100306e24;
                }
                local_3f8 = lVar8;
                uVar3 = _evaluateAccessoryTrustWithCerts
                                  (local_430,local_4b0,local_4d0,0,0,0,&local_3f8);
                lVar8 = local_3f8;
                if ((uVar3 & 1) == 0) {
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",0x555,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     local_3f8,&cf_FailedtoverifyBAAcertificatechain_);
                  goto LAB_100306e84;
                }
                IVar11 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
                IVar11 = NSData::initWithContentsOfFile_(IVar11,IVar22);
                if (IVar11 == 0) {
                  pcVar14 = &cf_Failedtoload___;
                  uVar19 = 0x55d;
                  lVar8 = 0;
LAB_100306ef0:
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",uVar19,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     lVar8,pcVar14);
                  local_4a0 = 0;
LAB_100306f98:
                  local_4b8 = 0;
                  local_4c0 = 0;
                  goto LAB_10030715c;
                }
                if (local_528 != 0) {
                  _CFRelease(local_528);
                }
                local_528 = _SecAccessControlCreateWithFlags(0,uVar19,0x40000000,&local_2a0);
                if (local_528 == 0) {
                  pcVar14 = &cf_Failedtocreateaccesscontrol_;
                  uVar19 = 0x564;
                  lVar8 = local_2a0;
                  goto LAB_100306ef0;
                }
                local_228 = PTR____kCFBooleanFalse_1003fb190;
                local_248 = uVar20;
                local_240 = uVar15;
                local_238 = uVar17;
                local_230 = uVar18;
                local_220 = uVar16;
                local_218 = IVar11;
                local_210 = local_528;
                IVar11 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                   ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_228,
                                    &local_248,4);
                IVar12 = NSData::data((ID)PTR__OBJC_CLASS___NSData_1003fb128);
                local_4a0 = _SecKeyCreateWithData(IVar12,IVar11,&local_2a0);
                if (local_4a0 == 0) {
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",0x570,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,
                                     local_2a0,&cf_FailedtoconvertRKdatablob_);
                  local_4a0 = 0;
                  goto LAB_100306f98;
                }
                local_4b8 = _SecKeyCopyPublicKey();
                if (local_4b8 == 0) {
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",0x576,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0
                                     ,&cf_FailedtocopyRKpublickey_);
                  goto LAB_100306f98;
                }
                IVar11 = _SecKeyCopyExternalRepresentation(local_4b8,&local_2a0);
                if (IVar11 == 0) {
                  pcVar14 = &cf_FailedtocopyRKpublickeybuffer_;
                  uVar19 = 0x57c;
                  lVar8 = local_2a0;
LAB_100307004:
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",uVar19,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     lVar8,pcVar14);
                  local_4c0 = 0;
                  goto LAB_10030715c;
                }
                local_4c0 = _SecCertificateCopyKey(local_430);
                if (local_4c0 == 0) {
                  pcVar14 = &cf_Failedtoretrievecertificatepublickey_;
                  uVar19 = 0x582;
                  lVar8 = 0;
                  goto LAB_100307004;
                }
                lVar7 = _SecKeyCopyExternalRepresentation(local_4c0,&local_2a0);
                if (lVar7 == 0) {
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",0x588,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     local_2a0,&cf_Failedtoencodecertificatepublickeyasdata_);
                  goto LAB_10030715c;
                }
                IVar11 = objc_stub::isEqualToData_(IVar11,lVar7);
                if ((IVar11 & 1) == 0) {
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",0x58f,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0
                                     ,&cf_CertificatepublickeydoesnotmatchRKpublickey_);
                  goto LAB_10030715c;
                }
                local_400 = lVar8;
                uVar3 = _store_keychain_data(IVar10,&cf_com_apple_mfiaccessory,IVar5,&local_400);
                if ((uVar3 & 1) == 0) {
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",0x596,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     local_400,&cf_Failedtostoreleaf_intermediatecertificates_);
                  goto LAB_10030715c;
                }
                local_408 = local_400;
                uVar3 = _store_keychain_item
                                  (local_4a0,&cf_com_apple_mfiaccessory,IVar4,0,&local_408);
                lVar8 = local_408;
                local_428 = local_408;
                if ((uVar3 & 1) == 0) {
                  lVar8 = _createMobileActivationError
                                    ("perform_sydro_data_migration_tasks",0x59b,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     local_408,&cf_Failedtostorereferencekey_);
                  goto LAB_10030715c;
                }
                IVar4 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220)
                ;
                NSFileManager::removeItemAtPath_error_(IVar4,IVar6,0);
                IVar4 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220)
                ;
                NSFileManager::removeItemAtPath_error_(IVar4,IVar22,0);
                _CFRelease(local_430);
                _CFRelease(local_4b0);
                _CFRelease(local_4a0);
                _CFRelease(local_4b8);
                uVar13 = _CFRelease(local_4c0);
                iVar2 = iVar2 + 1;
              } while (iVar2 != 5);
              local_430 = 0;
              local_4b8 = 0;
              local_4b0 = 0;
              local_4a0 = 0;
              local_4c0 = 0;
LAB_100307168:
              if (lVar8 == 0) {
                _maLog("perform_sydro_data_migration_tasks",0,
                       &cf_SuccessfullymigratedfactoryMFicerts_key_);
              }
              else {
                uVar19 = _copyLoggingHandle(uVar13);
                iVar2 = _os_log_type_enabled(uVar19,0x11);
                if (iVar2 != 0) {
                  _perform_sydro_data_migration_tasks_cold_1(lVar8,uVar19);
                }
              }
              local_428 = 0;
            }
            _data_ark_set(param_1,0,&cf_MFIFactoryCertificatesMigrationCompleted,
                          PTR____kCFBooleanTrue_1003fb198,1);
            goto LAB_1003071e4;
          }
          uVar19 = _createMobileActivationError
                             ("perform_sydro_data_migration_tasks",0x52d,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                              local_3e8,&cf_Failedtocreatecertificatefrompemdata_);
        }
      }
    }
    else {
      uVar19 = _createMobileActivationError
                         ("perform_sydro_data_migration_tasks",0x476,
                          &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_2d8,
                          &cf_Failedtoquerykeychain_);
LAB_100306068:
      local_480 = 0;
      local_528 = 0;
    }
  }
  _objc_retainAutorelease(uVar19);
  uVar20 = 0;
  local_4c0 = 0;
  local_4b8 = 0;
  local_4a0 = 0;
  local_4d0 = 0;
  local_4b0 = 0;
  local_430 = 0;
  *param_2 = uVar19;
LAB_1003050dc:
  if (local_298 != 0) {
    _CFRelease();
  }
  local_298 = 0;
  if (local_480 != 0) {
    _CFRelease();
  }
  if (local_528 != 0) {
    _CFRelease(local_528);
  }
  if (local_2a0 != 0) {
    _CFRelease();
  }
  local_2a0 = 0;
  if (local_430 != 0) {
    _CFRelease();
  }
  if (local_4b0 != 0) {
    _CFRelease();
  }
  if (local_4d0 != 0) {
    _CFRelease();
  }
  if (local_4a0 != 0) {
    _CFRelease();
  }
  if (local_4b8 != 0) {
    _CFRelease();
  }
  if (local_4c0 != 0) {
    _CFRelease();
  }
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_78) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return uVar20;
}

