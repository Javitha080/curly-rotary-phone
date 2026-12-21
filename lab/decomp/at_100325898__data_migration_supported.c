// function: _data_migration_supported @ 100325898
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

bool _data_migration_supported(void)

{
  int iVar1;
  bool bVar2;
  ulong uVar3;
  ID IVar4;
  
  iVar1 = __os_feature_enabled_impl("UserManagement","LocalUserEnrollment");
  if (iVar1 != 0) {
    objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd);
    uVar3 = _os_variant_is_darwinos();
    if (((uVar3 & 1) == 0) && (iVar1 = _xpc_user_sessions_enabled(), iVar1 != 0)) {
      if (_copyUserDataDisposition_onceToken != -1) {
        _is_upgrade_installed_build_cold_1();
      }
      if (((byte)_copyUserDataDisposition_dataDisposition >> 1 & 1) != 0) {
        IVar4 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
        bVar2 = GestaltHlpr::getBoolAnswer_(IVar4,(__CFString *)&cf_DeviceSupportsMultiUser);
        return bVar2;
      }
    }
  }
  return 0;
}

