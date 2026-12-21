// function: ___copy_activation_records_directory_path_for_mount_path_block_invoke @ 1003120b4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

bool ___copy_activation_records_directory_path_for_mount_path_block_invoke
               (long param_1,long param_2,long param_3)

{
  undefined *self;
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  undefined8 uVar4;
  long lVar5;
  ID IVar6;
  undefined8 in_x6;
  undefined8 in_x7;
  undefined8 uVar7;
  
  self = PTR__OBJC_CLASS___NSError_1003fb218;
  if (param_2 == 0) {
    if ((param_3 != 0) && (*(long *)(*(long *)(*(long *)(param_1 + 0x20) + 8) + 0x28) == 0)) {
      uVar7 = *(undefined8 *)PTR__NSPOSIXErrorDomain_1003fb1e8;
      iVar1 = _container_error_get_posix_errno(param_3);
      IVar6 = NSError::errorWithDomain_code_userInfo_((ID)self,uVar7,(long)iVar1,0);
      uVar7 = _container_error_get_path(param_3);
      uVar4 = _container_error_get_message(param_3);
      uVar7 = _createMobileActivationError
                        ("copy_activation_records_directory_path_for_mount_path_block_invoke",0x116,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,IVar6,
                         &cf_Failedtoenumeratethecontainerat_s__s,in_x6,in_x7,uVar7,uVar4);
      *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x20) + 8) + 0x28) = uVar7;
    }
  }
  else {
    pcVar2 = (char *)_container_get_identifier(param_2);
    if (pcVar2 != (char *)0x0) {
      pcVar3 = (char *)objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd);
      iVar1 = _strcmp(pcVar2,pcVar3);
      if ((iVar1 == 0) && (lVar5 = _container_get_path(param_2), lVar5 != 0)) {
        IVar6 = NSString::stringWithUTF8String_((ID)PTR__OBJC_CLASS___NSString_1003fb258,lVar5);
        *(ID *)(*(long *)(*(long *)(param_1 + 0x28) + 8) + 0x28) = IVar6;
        return param_2 == 0;
      }
    }
  }
  return true;
}

