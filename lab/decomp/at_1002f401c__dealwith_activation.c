// function: _dealwith_activation @ 1002f401c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

int _dealwith_activation(undefined8 param_1,undefined8 *param_2)

{
  int iVar1;
  code *pcVar2;
  int iVar3;
  undefined8 uVar4;
  cfstringStruct *self;
  cfstringStruct *pcVar5;
  ulong uVar6;
  ID IVar7;
  ID IVar8;
  dispatch_time_t dVar9;
  dispatch_queue_t pdVar10;
  long lVar11;
  undefined8 in_x7;
  undefined8 uVar12;
  undefined8 *puVar13;
  undefined8 local_180;
  undefined *local_170;
  undefined8 local_168;
  code *local_160;
  undefined *puStack_158;
  undefined8 local_150;
  ID local_148;
  undefined8 *local_140;
  undefined8 local_138;
  undefined8 local_130;
  char local_121;
  undefined8 local_120;
  undefined8 *local_118;
  undefined8 local_110;
  code *local_108;
  code *local_100;
  undefined8 local_f8;
  undefined *local_f0;
  undefined8 local_e8;
  code *local_e0;
  undefined *puStack_d8;
  undefined8 local_d0;
  undefined8 uStack_c8;
  long local_c0;
  undefined8 local_b8;
  undefined **local_b0;
  undefined8 *local_a8;
  undefined8 local_a0;
  undefined8 *puStack_98;
  undefined8 local_90;
  undefined8 local_88;
  undefined *local_80 [2];
  
  local_118 = &local_120;
  local_120 = 0;
  local_110 = 0x3032000000;
  local_108 = ___Block_byref_object_copy_;
  local_100 = ___Block_byref_object_dispose_;
  local_f8 = 0;
  local_121 = '\0';
  uVar4 = _data_ark_copy(param_1,0,&cf_ActivationState);
  self = (cfstringStruct *)_isNSString(uVar4);
  pcVar5 = (cfstringStruct *)0x0;
  if (self == (cfstringStruct *)0x0) {
    pcVar5 = &cf_Unactivated;
    self = pcVar5;
  }
  iVar3 = _use_hactivation(pcVar5);
  if (iVar3 == 0) {
    puVar13 = local_118 + 5;
    local_138 = *puVar13;
    local_130 = 0;
    uVar6 = _load_and_validate_activation_record(param_1,&local_130,&local_121,&local_138);
    uVar4 = local_130;
    *puVar13 = local_138;
    if ((uVar6 & 1) == 0) {
      uVar4 = _createAndLogError("dealwith_activation",0xed0,
                                 &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                 local_118[5],&cf_Failedtoloadorvalidateactivationrecord_);
      uVar12 = local_118[5];
      local_118[5] = uVar4;
      uVar6 = _isRunningInRecovery(uVar12,0);
      if ((uVar6 & 1) == 0) {
        IVar7 = objc_stub::isEqualToString_((ID)self,&cf_Activated);
        if ((int)IVar7 != 0) {
          uVar4 = _copyLoggingHandle();
          iVar3 = _os_log_type_enabled(uVar4,0x11);
          if (iVar3 != 0) {
            _dealwith_activation_cold_1(&local_118,uVar4);
          }
          _writeSplunkLog(param_1,0x22,0xffffffffffffffff,"dealwith_activation",0xed8,0,&cf___,in_x7
                          ,local_118[5]);
        }
        goto LAB_1002f42e4;
      }
    }
    else {
      if (local_121 != '\x01') {
        iVar3 = _data_ark_exists(param_1,0,&cf_CollectionLastPerformed);
        if (iVar3 != 0) {
          IVar7 = _copy_suinfo_directory_path();
          IVar7 = objc_stub::stringByAppendingPathComponent_(IVar7,&cf_psc_sui);
          if (IVar7 != 0) {
            IVar8 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            IVar7 = NSFileManager::fileExistsAtPath_isDirectory_(IVar8,IVar7,0);
            if ((IVar7 & 1) == 0) {
              _data_ark_copy(param_1,0,&cf_CollectionLastPerformed);
              _maLog("dealwith_activation",0,&cf_suinfofrom__isnowmissing_);
              _data_ark_remove(param_1,0,&cf_PCRTToken);
              _data_ark_remove(param_1,0,&cf_CollectionLastPerformed);
            }
          }
        }
        uVar12 = _data_ark_copy(param_1,0,&cf_ActivationExpired);
        IVar7 = _isNSNumber(uVar12);
        IVar7 = objc_stub::boolValue(IVar7);
        if ((int)IVar7 != 0) {
          _maLog("dealwith_activation",0,&cf_Activationhasexpired_deactivatingdevice_);
          _handle_deactivate(param_1,1);
          goto LAB_1002f4300;
        }
        _data_ark_set(param_1,0,&cf_BrickState,PTR____kCFBooleanFalse_1003fb190,1);
        _data_ark_set(param_1,0,&cf_ActivationState,&cf_Activated,1);
        uVar12 = _data_ark_copy(param_1,0,&cf_EnhancedActivationValidationBootSessionUUID);
        uVar12 = _isNSString(uVar12);
        IVar7 = _copy_bootsession_uuid(0);
        if (IVar7 == 0) {
          uVar4 = _createMobileActivationError
                            ("dealwith_activation",0xf10,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,0,&cf_FailedtoretrievebootsessionUUID_);
          local_118[5] = uVar4;
          IVar7 = objc_stub::description(local_118[5]);
          IVar7 = _objc_retainAutorelease(IVar7);
          objc_stub::UTF8String(IVar7);
          __os_crash();
                    /* WARNING: Does not return */
          pcVar2 = (code *)SoftwareBreakpoint(1,0x1002f49b8);
          (*pcVar2)();
        }
        IVar8 = objc_stub::isEqualToString_(IVar7,uVar12);
        if ((IVar8 & 1) != 0) goto LAB_1002f415c;
        local_170 = PTR___NSConcreteStackBlock_1003fb498;
        local_168 = 0xc2000000;
        local_160 = ___dealwith_activation_block_invoke;
        puStack_158 = &___block_descriptor_56_e8_32s40s48r_e29_v24__0__NSError_8__NSError_16l;
        local_140 = &local_120;
        local_150 = param_1;
        local_148 = IVar7;
        dVar9 = _dispatch_time(0,2000000000);
        pdVar10 = _dispatch_get_global_queue(0,0);
        puStack_98 = &local_a0;
        local_a0 = 0;
        local_90 = 0x2020000000;
        local_88 = 0;
        local_f0 = (undefined *)0x0;
        lVar11 = _copyUCRT(param_1,&local_f0);
        if (lVar11 == 0) {
          uVar12 = _createMobileActivationError
                             ("copyUCRTAndUIKPubKeyData",0x844,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_f0
                              ,&cf_FailedtocopyUCRT_);
LAB_1002f4810:
          local_180 = _objc_retainAutorelease(uVar12);
          local_c0 = 0;
        }
        else {
          local_80[0] = local_f0;
          local_c0 = _libaks_system_key_get_public(2,2,local_80);
          if (local_c0 == 0) {
            uVar12 = _createMobileActivationError
                               ("copyUCRTAndUIKPubKeyData",0x84a,
                                &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                local_80[0],&cf_FailedtocopyUIKpublickeydata_);
            _CFRelease(lVar11);
            goto LAB_1002f4810;
          }
          local_88 = _CFRetain(lVar11);
          _objc_retainAutorelease(local_c0);
          _CFRelease(lVar11);
          local_180 = 0;
        }
        local_f0 = PTR___NSConcreteStackBlock_1003fb498;
        local_e8 = 0xc2000000;
        local_e0 = ___activationRecordAndUCRTIsValidWithCompletion_block_invoke;
        puStack_d8 = &___block_descriptor_80_e8_32s40s48s56s64bs72r_e5_v8__0l;
        uStack_c8 = uVar4;
        local_a8 = &local_a0;
        local_b8 = local_180;
        local_d0 = param_1;
        local_b0 = &local_170;
        _dispatch_after(dVar9,pdVar10,&local_f0);
        __Block_object_dispose(&local_a0,8);
        goto LAB_1002f415c;
      }
      uVar4 = _createAndLogError("dealwith_activation",0xee4,
                                 &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                                 &
                                 cf_Invalidactivationrecordtype_actual_expected___temporal_production_
                                );
      uVar12 = local_118[5];
      local_118[5] = uVar4;
      uVar4 = _copyLoggingHandle(uVar12,0);
      iVar3 = _os_log_type_enabled(uVar4,0x11);
      if (iVar3 != 0) {
        _dealwith_activation_cold_2(&local_118,uVar4);
      }
LAB_1002f42e4:
      _handle_deactivate(param_1,1);
    }
LAB_1002f4300:
    iVar3 = 0;
  }
  else {
    _maLog("dealwith_activation",0,
           &cf_Hactivationisenabled_shortcircuitingactivationstatetoActivated_);
    _data_ark_set(param_1,0,&cf_ActivationState,&cf_Activated,0);
    _data_ark_set(param_1,0,&cf_BrickState,PTR____kCFBooleanFalse_1003fb190,0);
LAB_1002f415c:
    iVar3 = 1;
  }
  _data_ark_copy(param_1,0,&cf_ActivationState);
  _maLog("dealwith_activation",0,&cf_ActivationState___);
  _data_ark_set(param_1,0,&cf_ActivationExpired,PTR____kCFBooleanFalse_1003fb190,1);
  iVar1 = iVar3;
  if (param_2 == (undefined8 *)0x0) {
    iVar1 = 1;
  }
  if (iVar1 == 0) {
    uVar4 = _objc_retainAutorelease(local_118[5]);
    *param_2 = uVar4;
  }
  __Block_object_dispose(&local_120,8);
  return iVar3;
}

