// function: ___performMigration_block_invoke @ 1002f21d4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */

void ___performMigration_block_invoke(long param_1)

{
  undefined **ppuVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  int iVar5;
  undefined8 uVar6;
  long lVar7;
  ID IVar8;
  long lVar9;
  ID IVar10;
  ID IVar11;
  ulong uVar12;
  cfstringStruct *pcVar13;
  ID IVar14;
  ID IVar15;
  ID IVar16;
  ID IVar17;
  ID IVar18;
  undefined8 uVar19;
  long lVar20;
  bool bVar21;
  ID IVar22;
  undefined8 uVar23;
  undefined *puVar24;
  cfstringStruct *local_340;
  undefined8 local_310;
  undefined *local_308;
  undefined8 local_300;
  code *local_2f8;
  undefined *puStack_2f0;
  long local_2e8;
  undefined *local_2e0;
  undefined8 local_2d8;
  code *local_2d0;
  undefined *puStack_2c8;
  long local_2c0;
  undefined *local_2b8;
  undefined8 local_2b0;
  code *local_2a8;
  undefined *puStack_2a0;
  long local_298;
  undefined4 local_290;
  undefined4 uStack_28c;
  undefined4 local_288;
  undefined2 uStack_284;
  undefined2 uStack_282;
  undefined6 local_280;
  undefined2 uStack_27a;
  undefined *local_278;
  long local_270;
  undefined4 local_260;
  undefined4 uStack_25c;
  undefined4 local_258;
  undefined2 uStack_254;
  undefined2 uStack_252;
  undefined6 local_250;
  undefined2 uStack_24a;
  undefined *local_248;
  long local_240;
  undefined *local_1e0;
  long lStack_1d8;
  code *local_1d0;
  undefined *puStack_1c8;
  long local_1c0;
  undefined8 uStack_1b8;
  undefined8 uStack_1b0;
  undefined8 uStack_1a8;
  undefined **local_1a0;
  undefined8 local_198;
  code *local_190;
  undefined *local_188;
  long local_180;
  undefined **local_120;
  long lStack_118;
  code *local_110;
  undefined *local_108;
  long local_100;
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  undefined8 uStack_e8;
  undefined *local_d8;
  undefined8 local_d0;
  code *local_c8;
  undefined *puStack_c0;
  long local_b8;
  undefined **local_b0;
  undefined8 local_a8;
  code *local_a0;
  undefined *puStack_98;
  long local_90;
  long local_88;
  
  local_88 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  uVar6 = _copySignpostLoggingHandle();
  iVar5 = _os_signpost_enabled();
  if (iVar5 != 0) {
    local_1a0 = (undefined **)((ulong)local_1a0 & 0xffffffffffff0000);
    __os_signpost_emit_with_name_impl
              (0x100000000,uVar6,1,0xeeeeb0b5b2b2eeee,"PerformMigration","",&local_1a0,2);
  }
  lVar7 = *(long *)(param_1 + 0x20);
  if (lVar7 == 0) {
    uVar6 = _createMobileActivationError
                      ("performMigration_block_invoke",0x932,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                       &cf_Invalidinput_s__);
    goto LAB_1002f2da0;
  }
  IVar8 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
  IVar8 = GestaltHlpr::copyAnswer_(IVar8,(__CFString *)&cf_BuildVersion);
  lVar9 = _isNSString(IVar8);
  if (lVar9 == 0) {
    uVar6 = _createMobileActivationError
                      ("perform_data_migration",0x6e3,&cf_com_apple_MobileActivation_ErrorDomain,
                       0xffffffffffffffff,0,&cf_Failedtoretrieve___);
LAB_1002f2488:
    _objc_retainAutorelease(uVar6);
    bVar21 = false;
  }
  else {
    local_340 = (cfstringStruct *)_data_ark_copy(lVar7,0);
    lVar9 = _isNSString();
    if (lVar9 == 0) {
      local_340 = &cf___;
    }
    IVar10 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
    IVar10 = GestaltHlpr::copyAnswer_(IVar10,(__CFString *)&cf_ProductVersion);
    lVar9 = _isNSString(IVar10);
    if (lVar9 == 0) {
      uVar6 = _createMobileActivationError
                        ("perform_data_migration",0x6ee,&cf_com_apple_MobileActivation_ErrorDomain,
                         0xffffffffffffffff,0,&cf_Failedtoretrieve___);
      goto LAB_1002f2488;
    }
    _data_ark_copy(lVar7,0);
    _isNSString();
    IVar11 = objc_stub::isEqualToString_(IVar8,local_340);
    if ((IVar11 & 1) == 0) {
      _maLog("perform_data_migration",0,&cf_Upgradefrom______to______detected_);
      local_310 = 0;
      uVar12 = _perform_sydro_data_migration_tasks(lVar7,&local_310);
      uVar6 = local_310;
      if ((uVar12 & 1) == 0) {
        uVar6 = _createMobileActivationError
                          ("perform_data_migration",0x700,&cf_com_apple_MobileActivation_ErrorDomain
                           ,0xffffffffffffffff,local_310,&cf_Failedtoperformdatamigrationtask_);
        goto LAB_1002f2488;
      }
      IVar11 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
      IVar11 = GestaltHlpr::copyAnswer_(IVar11,(__CFString *)&cf_BuildVersion);
      lVar9 = _isNSString(IVar11);
      if (lVar9 == 0) {
        uVar6 = _createMobileActivationError
                          ("perform_dawn_data_migration_tasks",0x650,
                           &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                           &cf_Failedtoretrieve___);
LAB_1002f2f54:
        _objc_retainAutorelease(uVar6);
        bVar21 = false;
      }
      else {
        pcVar13 = (cfstringStruct *)_data_ark_copy(lVar7,0,&cf_BuildVersion);
        lVar9 = _isNSString();
        if (lVar9 == 0) {
          pcVar13 = &cf___;
        }
        IVar14 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
        IVar14 = GestaltHlpr::copyAnswer_(IVar14,(__CFString *)&cf_ProductVersion);
        lVar9 = _isNSString(IVar14);
        if (lVar9 == 0) {
          uVar6 = _createMobileActivationError
                            ("perform_dawn_data_migration_tasks",0x65b,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                             &cf_Failedtoretrieve___);
          goto LAB_1002f2f54;
        }
        IVar11 = objc_stub::isEqualToString_(IVar11,pcVar13);
        if ((IVar11 & 1) == 0) {
          IVar11 = _copy_legacy_dcrt_path();
          IVar11 = objc_stub::stringByAppendingPathComponent_(IVar11,&cf_dcrt_der);
          IVar14 = _copy_dcrt_path(0);
          IVar14 = objc_stub::stringByAppendingPathComponent_(IVar14,&cf_dcrt_der);
          IVar15 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
          IVar15 = NSData::initWithContentsOfFile_(IVar15,IVar11);
          if (IVar15 == 0) goto LAB_1002f3218;
          local_1a0 = (undefined **)0x0;
          IVar15 = _parseDERCertificatesFromChain(IVar15,&local_1a0);
          ppuVar1 = local_1a0;
          if (IVar15 == 0) {
            uVar6 = _createMobileActivationError
                              ("perform_dawn_data_migration_tasks",0x66e,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                               local_1a0,&cf_FailedtoparseDCRTDERcertchain_);
            goto LAB_1002f2f54;
          }
          IVar15 = objc_stub::objectAtIndexedSubscript_(IVar15,0);
          lVar9 = _SecCertificateCreateWithData(0,IVar15);
          if (lVar9 == 0) {
            uVar6 = _createMobileActivationError
                              ("perform_dawn_data_migration_tasks",0x674,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                               &cf_Failedtocreatecertificate_);
            goto LAB_1002f2f54;
          }
          local_260 = SUB84(ppuVar1,0);
          uStack_25c = (undefined4)((ulong)ppuVar1 >> 0x20);
          iVar5 = _certificatePublicKeyMatchesSystemPublicKey(2,9,lVar9,&local_260);
          uVar4 = uStack_25c;
          uVar3 = local_260;
          if (iVar5 == 0) {
LAB_1002f3f14:
            IVar14 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            NSFileManager::removeItemAtPath_error_(IVar14,IVar11,0);
            bVar21 = true;
          }
          else {
            IVar15 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            uVar23 = _copy_dcrt_path();
            local_1e0 = *(undefined **)PTR__NSFilePosixPermissions_1003fb1d0;
            local_120 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9df0;
            IVar16 = NSDictionary::dictionaryWithObjects_forKeys_count_
                               ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_120,&local_1e0,1
                               );
            local_290 = uVar3;
            uStack_28c = uVar4;
            IVar15 = NSFileManager::
                     createDirectoryAtPath_withIntermediateDirectories_attributes_error_
                               (IVar15,uVar23,1,IVar16,&local_290);
            ppuVar1 = (undefined **)CONCAT44(uStack_28c,local_290);
            if ((IVar15 & 1) == 0) {
              _copy_dcrt_path(0);
              uVar6 = _createMobileActivationError
                                ("perform_dawn_data_migration_tasks",0x67a,
                                 &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                 ppuVar1,&cf_Failedtocreate___);
            }
            else {
              _maLog("perform_dawn_data_migration_tasks",0,
                     &cf_MovingDCRTfromlegacypathtosystemlocation_);
              IVar15 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
              NSFileManager::removeItemAtPath_error_(IVar15,IVar14,0);
              IVar15 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
              local_b0 = ppuVar1;
              IVar14 = NSFileManager::copyItemAtPath_toPath_error_(IVar15,IVar11,IVar14,&local_b0);
              if ((IVar14 & 1) != 0) {
                _maLog("perform_dawn_data_migration_tasks",0,
                       &cf_SuccessfulymovedDCRTtosystemlocation_);
                goto LAB_1002f3f14;
              }
              uVar6 = _createMobileActivationError
                                ("perform_dawn_data_migration_tasks",0x684,
                                 &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                 local_b0,&cf_Failedtocopy__to___);
            }
            _objc_retainAutorelease(uVar6);
            bVar21 = false;
          }
          _CFRelease(lVar9);
        }
        else {
LAB_1002f3218:
          bVar21 = true;
        }
      }
      if (bVar21) {
        uVar23 = _data_ark_copy(lVar7,0,&cf_ActivationState);
        IVar11 = _isNSString(uVar23);
        IVar11 = objc_stub::isEqualToString_(IVar11,&cf_Activated);
        if ((int)IVar11 == 0) {
LAB_1002f349c:
          bVar21 = true;
        }
        else {
          IVar11 = _copy_device_region_info_path();
          if (IVar11 == 0) {
            uVar6 = _createMobileActivationError
                              ("perform_luck_data_migration_tasks",0x6b3,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                               &cf_Failedtoretrievethedeviceregionpath_);
          }
          else {
            IVar14 = objc_stub::stringByAppendingPathComponent_(IVar11,&cf_region_info_plist);
            IVar15 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            IVar15 = NSFileManager::fileExistsAtPath_(IVar15,IVar14);
            if ((IVar15 & 1) != 0) goto LAB_1002f349c;
            IVar15 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            local_260 = (undefined4)*(undefined8 *)PTR__NSFilePosixPermissions_1003fb1d0;
            uStack_25c = (undefined4)
                         ((ulong)*(undefined8 *)PTR__NSFilePosixPermissions_1003fb1d0 >> 0x20);
            local_1a0 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9df0;
            IVar16 = NSDictionary::dictionaryWithObjects_forKeys_count_
                               ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_1a0,&local_260,1
                               );
            local_120 = (undefined **)0x0;
            IVar11 = NSFileManager::
                     createDirectoryAtPath_withIntermediateDirectories_attributes_error_
                               (IVar15,IVar11,1,IVar16,&local_120);
            if ((IVar11 & 1) == 0) {
              uVar6 = _createMobileActivationError
                                ("perform_luck_data_migration_tasks",0x6be,
                                 &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                 local_120,&cf_Failedtocreate___);
            }
            else {
              IVar11 = objc_stub::writeToFile_atomically_
                                 ((ID)PTR____NSDictionary0__struct_1003fb188,IVar14,1);
              if ((IVar11 & 1) != 0) goto LAB_1002f349c;
              uVar6 = _createMobileActivationError
                                ("perform_luck_data_migration_tasks",0x6c3,
                                 &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                                 &cf_Failedtocreatethedeviceregionfile_);
            }
          }
          _objc_retainAutorelease(uVar6);
          bVar21 = false;
        }
        if (bVar21) {
          IVar11 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
          uVar23 = _copy_splunk_directory_path();
          local_d8 = *(undefined **)PTR__NSFilePosixPermissions_1003fb1d0;
          local_b0 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9df0;
          IVar14 = NSDictionary::dictionaryWithObjects_forKeys_count_
                             ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_b0,&local_d8,1);
          local_2b8 = (undefined *)0x0;
          IVar11 = NSFileManager::
                   createDirectoryAtPath_withIntermediateDirectories_attributes_error_
                             (IVar11,uVar23,1,IVar14,&local_2b8);
          puVar24 = local_2b8;
          if ((IVar11 & 1) == 0) {
            _copy_splunk_directory_path(0);
            uVar6 = _createMobileActivationError
                              ("performRestoreLogMigrationTasks",0x8e,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,puVar24
                               ,&cf_Failedtocreate___);
            _objc_retainAutorelease(uVar6);
          }
          else {
            IVar14 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            puVar2 = PTR__OBJC_CLASS___NSURL_1003fb178;
            uVar23 = _copy_software_update_splunk_directory_path();
            IVar15 = NSURL::URLWithString_((ID)puVar2,uVar23);
            IVar15 = NSFileManager::
                     contentsOfDirectoryAtURL_includingPropertiesForKeys_options_error_
                               (IVar14,IVar15,0,4,0);
            uStack_f8 = 0;
            local_100 = 0;
            uStack_e8 = 0;
            uStack_f0 = 0;
            lStack_118 = 0;
            local_120 = (undefined **)0x0;
            local_108 = (undefined *)0x0;
            local_110 = (code *)0x0;
            IVar14 = NSFileManager::countByEnumeratingWithState_objects_count_
                               (IVar15,&local_120,&local_1a0,0x10);
            if (IVar14 != 0) {
              lVar9 = *(long *)local_110;
              do {
                lVar20 = 0;
                do {
                  if (*(long *)local_110 != lVar9) {
                    _objc_enumerationMutation(IVar15);
                  }
                  IVar22 = *(ID *)(lStack_118 + lVar20 * 8);
                  IVar16 = objc_stub::pathExtension(IVar22);
                  IVar16 = objc_stub::isEqualToString_(IVar16,&cf_splunklog);
                  if ((int)IVar16 != 0) {
                    IVar16 = _copy_splunk_directory_path(0);
                    IVar17 = objc_stub::lastPathComponent(IVar22);
                    IVar16 = objc_stub::stringByAppendingPathComponent_(IVar16,IVar17);
                    IVar17 = NSFileManager::defaultManager
                                       ((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
                    NSFileManager::removeItemAtPath_error_(IVar17,IVar16,0);
                    IVar17 = NSFileManager::defaultManager
                                       ((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
                    IVar18 = objc_stub::path(IVar22);
                    local_2e0 = puVar24;
                    IVar16 = NSFileManager::copyItemAtPath_toPath_error_
                                       (IVar17,IVar18,IVar16,&local_2e0);
                    puVar24 = local_2e0;
                    if ((IVar16 & 1) == 0) {
                      uVar23 = _copyLoggingHandle(0);
                      iVar5 = _os_log_type_enabled(uVar23,0x11);
                      if (iVar5 != 0) {
                        IVar16 = objc_stub::path(IVar22);
                        uVar19 = _copy_splunk_directory_path();
                        local_260 = 0x8400302;
                        uStack_25c = (undefined4)IVar16;
                        local_258 = (undefined4)(IVar16 >> 0x20);
                        uStack_254 = 0x840;
                        uStack_252 = (undefined2)uVar19;
                        local_250 = (undefined6)((ulong)uVar19 >> 0x10);
                        uStack_24a = 0x840;
                        local_248 = puVar24;
                        __os_log_fault_impl(0x100000000,uVar23,0x11,"Failed to copy %@ to %@: %@",
                                            &local_260,0x20);
                      }
                      puVar24 = (undefined *)0x0;
                    }
                    else {
                      objc_stub::path(IVar22);
                      _maLog("performRestoreLogMigrationTasks",0,&cf_Successfullycopied__to___);
                    }
                  }
                  lVar20 = lVar20 + 1;
                  IVar14 = IVar14 - 1;
                } while (IVar14 != 0);
                IVar14 = NSFileManager::countByEnumeratingWithState_objects_count_
                                   (IVar15,&local_120,&local_1a0,0x10);
              } while (IVar14 != 0);
            }
            IVar14 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            puVar2 = PTR__OBJC_CLASS___NSURL_1003fb178;
            uVar23 = _copy_software_update_log_directory_path();
            IVar15 = NSURL::URLWithString_((ID)puVar2,uVar23);
            IVar14 = NSFileManager::
                     contentsOfDirectoryAtURL_includingPropertiesForKeys_options_error_
                               (IVar14,IVar15,0,4,0);
            uStack_1b8 = 0;
            local_1c0 = 0;
            uStack_1a8 = 0;
            uStack_1b0 = 0;
            lStack_1d8 = 0;
            local_1e0 = (undefined *)0x0;
            puStack_1c8 = (undefined *)0x0;
            local_1d0 = (code *)0x0;
            IVar15 = NSFileManager::countByEnumeratingWithState_objects_count_
                               (IVar14,&local_1e0,&local_260,0x10);
            if (IVar15 != 0) {
              lVar9 = *(long *)local_1d0;
              do {
                lVar20 = 0;
                IVar16 = IVar15;
                do {
                  if (*(long *)local_1d0 != lVar9) {
                    IVar15 = _objc_enumerationMutation(IVar14);
                  }
                  IVar18 = *(ID *)(lStack_1d8 + lVar20 * 8);
                  IVar15 = _copy_log_directory_path(IVar15);
                  IVar22 = objc_stub::lastPathComponent(IVar18);
                  IVar15 = objc_stub::stringByAppendingPathComponent_(IVar15,IVar22);
                  IVar22 = NSFileManager::defaultManager
                                     ((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
                  NSFileManager::removeItemAtPath_error_(IVar22,IVar15,0);
                  IVar22 = NSFileManager::defaultManager
                                     ((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
                  IVar17 = objc_stub::path(IVar18);
                  local_308 = puVar24;
                  IVar22 = NSFileManager::copyItemAtPath_toPath_error_
                                     (IVar22,IVar17,IVar15,&local_308);
                  puVar24 = local_308;
                  if ((IVar22 & 1) == 0) {
                    uVar23 = _copyLoggingHandle(0);
                    iVar5 = _os_log_type_enabled(uVar23,0x11);
                    if (iVar5 != 0) {
                      IVar22 = objc_stub::path(IVar18);
                      local_290 = 0x8400302;
                      uStack_28c = (undefined4)IVar22;
                      local_288 = (undefined4)(IVar22 >> 0x20);
                      uStack_284 = 0x840;
                      uStack_282 = (undefined2)IVar15;
                      local_280 = (undefined6)(IVar15 >> 0x10);
                      uStack_27a = 0x840;
                      local_278 = puVar24;
                      __os_log_fault_impl(0x100000000,uVar23,0x11,"Failed to copy %@ to %@: %@",
                                          &local_290,0x20);
                    }
                    puVar24 = (undefined *)0x0;
                  }
                  else {
                    objc_stub::path(IVar18);
                    _maLog("performRestoreLogMigrationTasks",0,&cf_Successfullycopied__to___);
                  }
                  IVar15 = 0;
                  lVar20 = lVar20 + 1;
                  IVar16 = IVar16 - 1;
                } while (IVar16 != 0);
                IVar15 = NSFileManager::countByEnumeratingWithState_objects_count_
                                   (IVar14,&local_1e0,&local_260,0x10);
              } while (IVar15 != 0);
            }
          }
          if ((IVar11 & 1) != 0) {
            iVar5 = _is_dsp_device(0);
            if (iVar5 != 0) {
              _data_ark_set(lVar7,0,&cf_ActivationExpired,PTR____kCFBooleanTrue_1003fb198,1);
            }
            puVar24 = PTR____kCFBooleanTrue_1003fb198;
            bVar21 = true;
            _data_ark_set(lVar7,0,&cf_PreSydroDataMigrationCompleted,PTR____kCFBooleanTrue_1003fb198
                          ,1);
            _data_ark_set(lVar7,0,&cf_PreDawnDataMigrationCompleted,puVar24,1);
            _data_ark_set(lVar7,0,&cf_BuildVersion,IVar8,1);
            _data_ark_set(lVar7,0,&cf_ProductVersion,IVar10,1);
            _rollSplunkLogUUID(lVar7);
            uVar6 = 0;
            goto LAB_1002f24a4;
          }
          uVar6 = _createAndLogError("perform_data_migration",0x70f,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     uVar6,&cf_Failedtoperformrestorelogmigrationtask_);
        }
        else {
          uVar6 = _createMobileActivationError
                            ("perform_data_migration",0x70a,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,uVar6,
                             &cf_Failedtoperformdatamigrationtask_);
        }
      }
      else {
        uVar6 = _createMobileActivationError
                          ("perform_data_migration",0x705,&cf_com_apple_MobileActivation_ErrorDomain
                           ,0xffffffffffffffff,uVar6,&cf_Failedtoperformdatamigrationtask_);
      }
      goto LAB_1002f2488;
    }
    uVar6 = 0;
    bVar21 = true;
  }
LAB_1002f24a4:
  if (bVar21) {
    lVar7 = *(long *)(param_1 + 0x20);
    if (lVar7 == 0) {
      uVar6 = _createMobileActivationError
                        ("register_notifications",0x733,&cf_com_apple_MobileActivation_ErrorDomain,
                         0xfffffffffffffffe,0,&cf_Invalidintput_);
      _objc_retainAutorelease();
      uVar6 = _createAndLogError("performMigration_block_invoke",0x93c,
                                 &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,uVar6
                                 ,&cf_Failedtoregisternotifications_);
    }
    else {
      _data_ark_register_set_notification
                (lVar7,0,&cf_BrickState,&cf_com_apple_mobile_lockdown_brick_state,8);
      _data_ark_register_set_notification
                (lVar7,0,&cf_ActivationState,&cf_com_apple_mobile_lockdown_activation_state,8);
      _data_ark_register_set_notification
                (lVar7,0,&cf_CollectionLastPerformed,
                 &cf_com_apple_mobile_activation_collection_performed,2);
      _data_ark_register_set_notification
                (lVar7,0,&cf_UCRTOOBLastPerformed,&cf_com_apple_mobile_activation_ucrt_oob_performed
                 ,2);
      _data_ark_register_set_notification
                (lVar7,0,&cf_DCRTOOBLastPerformed,&cf_com_apple_mobile_activation_dcrt_oob_performed
                 ,2);
      lVar7 = *(long *)(param_1 + 0x20);
      if (lVar7 == 0) {
        uVar6 = _createMobileActivationError
                          ("register_xpc_activities",0x74f,
                           &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                           &cf_Invalidintput_s__);
        _objc_retainAutorelease();
        uVar6 = _createAndLogError("performMigration_block_invoke",0x941,
                                   &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                   uVar6,&cf_FailedtoregisterXPCactivities_);
      }
      else {
        IVar8 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_temporalactivation);
        uVar23 = *(undefined8 *)PTR__XPC_ACTIVITY_CHECK_IN_1003fb440;
        local_1a0 = (undefined **)PTR___NSConcreteStackBlock_1003fb498;
        local_198 = 0xc2000000;
        local_190 = ___register_xpc_activities_block_invoke;
        local_188 = &___block_descriptor_40_e8_32s_e33_v16__0__NSObject<OS_xpc_object>_8l;
        local_180 = lVar7;
        _xpc_activity_register(&local_190,IVar8,uVar23,&local_1a0);
        IVar8 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_collection);
        local_260 = SUB84(PTR___NSConcreteStackBlock_1003fb498,0);
        uStack_25c = (undefined4)((ulong)PTR___NSConcreteStackBlock_1003fb498 >> 0x20);
        local_258 = 0xc2000000;
        uStack_254 = 0;
        uStack_252 = 0;
        local_250 = 0x1003076e8;
        uStack_24a = 0;
        local_248 = &___block_descriptor_40_e8_32s_e33_v16__0__NSObject<OS_xpc_object>_8l;
        local_240 = lVar7;
        _xpc_activity_register(&local_250,IVar8,uVar23,&local_260);
        IVar8 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_UCRT_OOB);
        local_120 = (undefined **)PTR___NSConcreteStackBlock_1003fb498;
        lStack_118 = 0xc2000000;
        local_110 = ___register_xpc_activities_block_invoke_730;
        local_108 = &___block_descriptor_40_e8_32s_e33_v16__0__NSObject<OS_xpc_object>_8l;
        local_100 = lVar7;
        _xpc_activity_register(&local_110,IVar8,uVar23,&local_120);
        IVar8 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_DCRT_OOB);
        local_1e0 = PTR___NSConcreteStackBlock_1003fb498;
        lStack_1d8 = 0xc2000000;
        local_1d0 = ___register_xpc_activities_block_invoke_731;
        puStack_1c8 = &___block_descriptor_40_e8_32s_e33_v16__0__NSObject<OS_xpc_object>_8l;
        local_1c0 = lVar7;
        _xpc_activity_register(&local_1d0,IVar8,uVar23,&local_1e0);
        IVar8 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_SDCRT_OOB);
        local_290 = SUB84(PTR___NSConcreteStackBlock_1003fb498,0);
        uStack_28c = (undefined4)((ulong)PTR___NSConcreteStackBlock_1003fb498 >> 0x20);
        local_288 = 0xc2000000;
        uStack_284 = 0;
        uStack_282 = 0;
        local_280 = 0x100307970;
        uStack_27a = 0;
        local_278 = &___block_descriptor_40_e8_32s_e33_v16__0__NSObject<OS_xpc_object>_8l;
        local_270 = lVar7;
        _xpc_activity_register(&local_280,IVar8,uVar23,&local_290);
        IVar8 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_DCRT_OOB_LoadSpreading);
        local_b0 = (undefined **)PTR___NSConcreteStackBlock_1003fb498;
        local_a8 = 0xc2000000;
        local_a0 = ___register_xpc_activities_block_invoke_733;
        puStack_98 = &___block_descriptor_40_e8_32s_e33_v16__0__NSObject<OS_xpc_object>_8l;
        local_90 = lVar7;
        _xpc_activity_register(&local_a0,IVar8,uVar23,&local_b0);
        IVar8 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_SDCRT_OOB_LoadSpreading);
        local_d8 = PTR___NSConcreteStackBlock_1003fb498;
        local_d0 = 0xc2000000;
        local_c8 = ___register_xpc_activities_block_invoke_734;
        puStack_c0 = &___block_descriptor_40_e8_32s_e33_v16__0__NSObject<OS_xpc_object>_8l;
        local_b8 = lVar7;
        _xpc_activity_register(&local_c8,IVar8,uVar23,&local_d8);
        IVar8 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_splunklogging);
        local_2b8 = PTR___NSConcreteStackBlock_1003fb498;
        local_2b0 = 0xc2000000;
        local_2a8 = ___register_xpc_activities_block_invoke_735;
        puStack_2a0 = &___block_descriptor_40_e8_32s_e33_v16__0__NSObject<OS_xpc_object>_8l;
        local_298 = lVar7;
        _xpc_activity_register(&local_2a8,IVar8,uVar23,&local_2b8);
        IVar8 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_splunklogging_daily);
        local_2e0 = PTR___NSConcreteStackBlock_1003fb498;
        local_2d8 = 0xc2000000;
        local_2d0 = ___register_xpc_activities_block_invoke_736;
        puStack_2c8 = &___block_descriptor_40_e8_32s_e33_v16__0__NSObject<OS_xpc_object>_8l;
        local_2c0 = lVar7;
        _xpc_activity_register(&local_2d0,IVar8,uVar23,&local_2e0);
        IVar8 = objc_stub::UTF8String
                          ((ID)&cf_com_apple_mobileactivationd_splunklogging_rollidentifier);
        local_308 = PTR___NSConcreteStackBlock_1003fb498;
        local_300 = 0xc2000000;
        local_2f8 = ___register_xpc_activities_block_invoke_737;
        puStack_2f0 = &___block_descriptor_40_e8_32s_e33_v16__0__NSObject<OS_xpc_object>_8l;
        local_2e8 = lVar7;
        _xpc_activity_register(&local_2f8,IVar8,uVar23,&local_308);
        _dealwith_activation(*(undefined8 *)(param_1 + 0x20),0);
        _performMigration_retval = 1;
      }
    }
  }
  else {
    uVar6 = _createAndLogError("performMigration_block_invoke",0x937,
                               &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,uVar6,
                               &cf_Datamigrationfailed_);
  }
LAB_1002f2da0:
  _performMigration_localError = uVar6;
  _data_ark_set(*(undefined8 *)(param_1 + 0x20),0,&cf_DataMigrationCompleted,
                PTR____kCFBooleanTrue_1003fb198,0);
  uVar6 = _copySignpostLoggingHandle(0);
  iVar5 = _os_signpost_enabled();
  if (iVar5 != 0) {
    local_1a0 = (undefined **)((ulong)local_1a0 & 0xffffffffffff0000);
    __os_signpost_emit_with_name_impl
              (0x100000000,uVar6,2,0xeeeeb0b5b2b2eeee,"performMigration","",&local_1a0,2);
  }
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_88) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return;
}

