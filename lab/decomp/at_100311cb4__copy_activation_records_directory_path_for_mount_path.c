// function: _copy_activation_records_directory_path_for_mount_path @ 100311cb4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

ID _copy_activation_records_directory_path_for_mount_path(ID param_1,undefined8 *param_2)

{
  code *pcVar1;
  int iVar2;
  long lVar3;
  ID IVar4;
  char *pcVar5;
  dispatch_queue_t pdVar6;
  int *piVar7;
  undefined8 uVar8;
  cfstringStruct *pcVar9;
  undefined8 in_x6;
  undefined8 in_x7;
  undefined4 uVar10;
  undefined8 uVar11;
  ulong unaff_x30;
  undefined *local_e0;
  undefined8 local_d8;
  code *local_d0;
  undefined *puStack_c8;
  undefined8 *local_c0;
  undefined8 *puStack_b8;
  undefined8 local_b0;
  undefined8 *local_a8;
  undefined8 local_a0;
  code *local_98;
  code *local_90;
  undefined8 local_88;
  undefined8 local_80;
  undefined8 *local_78;
  undefined8 local_70;
  code *local_68;
  code *local_60;
  undefined8 local_58;
  
  local_78 = &local_80;
  local_80 = 0;
  local_70 = 0x3032000000;
  local_68 = ___Block_byref_object_copy_;
  local_60 = ___Block_byref_object_dispose_;
  local_58 = 0;
  local_a8 = &local_b0;
  local_b0 = 0;
  local_a0 = 0x3032000000;
  local_98 = ___Block_byref_object_copy_;
  local_90 = ___Block_byref_object_dispose_;
  local_88 = 0;
  lVar3 = _isNSString(&local_90);
  if ((lVar3 == 0) || (IVar4 = objc_stub::length(param_1), IVar4 == 0)) {
    pcVar9 = &cf_Missingorinvalidsystemdatavolumemountpath_;
    uVar8 = 0xfffffffffffffffe;
    uVar11 = 0xde;
LAB_100311e7c:
    uVar11 = _createMobileActivationError
                       ("copy_activation_records_directory_path_for_mount_path",uVar11,
                        &cf_com_apple_MobileActivation_ErrorDomain,uVar8,0,pcVar9);
    lVar3 = 0;
  }
  else {
    lVar3 = _container_paths_context_create(0);
    if (lVar3 == 0) {
      pcVar9 = &cf_Failedtocreateacontainerpathscontext_;
      uVar8 = 0xffffffffffffffff;
      uVar11 = 0xe8;
      goto LAB_100311e7c;
    }
    _container_paths_context_set_class(lVar3,0xc);
    IVar4 = _objc_retainAutorelease(param_1);
    IVar4 = objc_stub::fileSystemRepresentation(IVar4);
    pcVar5 = (char *)_container_paths_copy_container_root_path_for_context(IVar4,1,lVar3);
    if (pcVar5 != (char *)0x0) {
      iVar2 = _open(pcVar5,0x1100000);
      if (iVar2 < 0) {
        piVar7 = ___error();
        IVar4 = NSError::errorWithDomain_code_userInfo_
                          ((ID)PTR__OBJC_CLASS___NSError_1003fb218,
                           *(undefined8 *)PTR__NSPOSIXErrorDomain_1003fb1e8,(long)*piVar7,0);
        uVar11 = _createMobileActivationError
                           ("copy_activation_records_directory_path_for_mount_path",0xfe,
                            &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,IVar4,
                            &cf_Failedtoopenthecontainerroot_s_,in_x6,in_x7,pcVar5);
        IVar4 = 0;
      }
      else {
        pdVar6 = _dispatch_queue_create
                           ("com.apple.mobileactivationd.containerEnumeration",
                            (dispatch_queue_attr_t)0x0);
        local_e0 = PTR___NSConcreteStackBlock_1003fb498;
        local_d8 = 0xc2000000;
        local_d0 = ___copy_activation_records_directory_path_for_mount_path_block_invoke;
        puStack_c8 = &
                     ___block_descriptor_48_e8_32r40r_e63_B24__0r__container_object_s__8r__container_error_extended_s__16l
        ;
        local_c0 = &local_b0;
        puStack_b8 = &local_80;
        _container_paths_enumerate_containers_at(iVar2,pdVar6,lVar3,&local_e0);
        if (local_78[5] == 0) {
          uVar10 = 0x136;
          if (local_a8[5] != 0) {
            uVar10 = 0x134;
          }
          uVar11 = _createMobileActivationError
                             ("copy_activation_records_directory_path_for_mount_path",uVar10,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                              local_a8[5],&cf_No__containerfoundunder___,in_x6,in_x7,
                              &cf_com_apple_mobileactivationd,param_1);
          IVar4 = 0;
        }
        else {
          IVar4 = objc_stub::stringByAppendingPathComponent_
                            (local_78[5],&cf_Library_activation_records);
          uVar11 = 0;
        }
        _close(iVar2);
      }
      _free(pcVar5);
      goto LAB_100311eb0;
    }
    uVar11 = _createMobileActivationError
                       ("copy_activation_records_directory_path_for_mount_path",0xf2,
                        &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                        &cf_Failedtodeterminethecontainerrootpathunder___,in_x6,in_x7,param_1);
  }
  IVar4 = 0;
LAB_100311eb0:
  _container_paths_context_free(lVar3);
  if ((param_2 != (undefined8 *)0x0) && (IVar4 == 0)) {
    _objc_retainAutorelease(uVar11);
    *param_2 = uVar11;
  }
  __Block_object_dispose(&local_b0,8);
  __Block_object_dispose(&local_80,8);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100311f38);
    (*pcVar1)();
  }
  return IVar4;
}

