// function: _handle_deactivate @ 1002fc178
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

void _handle_deactivate(undefined8 param_1,int param_2)

{
  undefined *puVar1;
  int iVar2;
  undefined8 uVar3;
  ID IVar4;
  ulong uVar5;
  undefined8 uVar6;
  undefined8 local_70;
  undefined8 local_68;
  undefined8 local_60;
  cfstringStruct *local_58;
  undefined *puStack_50;
  long local_48;
  
  puVar1 = PTR____kCFBooleanTrue_1003fb198;
  local_48 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  if (param_2 != 0) {
    uVar3 = _copy_activation_records_directory_path();
    _delete_an_item(uVar3);
    uVar3 = _copy_uik_path(0);
    _delete_an_item(uVar3);
    IVar4 = _copy_regulatory_images_directory_path(0);
    IVar4 = objc_stub::stringByAppendingPathComponent_(IVar4,&cf_regulatory_images_plist);
    _delete_an_item(IVar4);
    local_58 = &cf_UseSystemKeychainSharediPadOnly;
    puStack_50 = puVar1;
    IVar4 = NSDictionary::dictionaryWithObjects_forKeys_count_
                      ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&puStack_50,&local_58,1);
    local_60 = 0;
    uVar5 = _delete_identity(&cf_lockdown_identities,&cf_com_apple_lockdown_identity_activation,
                             IVar4,&local_60);
    uVar3 = local_60;
    if ((uVar5 & 1) == 0) {
      _maLog("handle_deactivate",0,&cf_Failedtodeletedeviceidentity___);
    }
    uVar6 = _copy_ucrt_path();
    _delete_an_item(uVar6);
    local_68 = uVar3;
    uVar5 = _libaks_system_key_operate(2,1,&local_68);
    uVar3 = local_68;
    if ((uVar5 & 1) == 0) {
      uVar6 = _copyLoggingHandle(0);
      iVar2 = _os_log_type_enabled(uVar6,0x11);
      if (iVar2 != 0) {
        _handle_deactivate_cold_1(uVar3,uVar6);
      }
    }
    _maLog("handle_deactivate",0,&cf_UIKbumped_);
    local_70 = uVar3;
    uVar5 = _libaks_system_key_operate(2,2,&local_70);
    uVar3 = local_70;
    if ((uVar5 & 1) == 0) {
      uVar6 = _copyLoggingHandle(0);
      iVar2 = _os_log_type_enabled(uVar6,0x11);
      if (iVar2 != 0) {
        _handle_deactivate_cold_2(uVar3,uVar6);
      }
    }
    _maLog("handle_deactivate",0,&cf_UIKcommitted_);
    uVar3 = _copy_device_region_info_path();
    _delete_an_item(uVar3);
    _data_ark_remove(param_1,0,&cf_UCRTOOBForbidden);
    _data_ark_remove(param_1,0,&cf_UCRTOOBForbiddenCount);
    _data_ark_remove(param_1,0,&cf_DCRTOOBForbidden);
    _data_ark_remove(param_1,0,&cf_DCRTOOBForbiddenCount);
    _data_ark_remove(param_1,0,&cf_SDCRTOOBForbidden);
    _data_ark_remove(param_1,0,&cf_SDCRTOOBForbiddenCount);
    _data_ark_remove(param_1,0,&cf_UCRTHealingRequired);
    _data_ark_remove(param_1,0,&cf_UCRTUpgradeRequired);
    _data_ark_remove(param_1,0,&cf_UIKUpgradeRequired);
    _data_ark_remove(param_1,0,&cf_LastActivated);
    _data_ark_remove(param_1,0,&cf_ActivationExpired);
  }
  _data_ark_set(param_1,0,&cf_BrickState,PTR____kCFBooleanTrue_1003fb198,1);
  _data_ark_set(param_1,0,&cf_ActivationState,&cf_Unactivated,1);
  objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_temporalactivation);
  _xpc_activity_unregister();
  _gTemporalActivationTransaction = 0;
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_48) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return;
}

