// function: performMigrationWithCompletion:completion: @ 10032a4fc
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

void MobileActivationDaemon::performMigrationWithCompletion_completion_
               (ID param_1,SEL param_2,ID param_3,ID param_4,undefined4 param_5)

{
  int iVar1;
  bool bVar2;
  undefined8 uVar3;
  ID IVar4;
  ulong uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  cfstringStruct *pcVar8;
  undefined **ppuVar9;
  long lVar10;
  undefined8 local_98;
  undefined *local_90;
  undefined8 local_88;
  code *local_80;
  undefined *puStack_78;
  ID local_70;
  long lStack_68;
  undefined2 local_60 [4];
  cfstringStruct *local_58;
  undefined *local_50;
  long local_48;
  
  local_48 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  callingProcessName(param_1);
  uVar3 = _copySignpostLoggingHandle();
  iVar1 = _os_signpost_enabled(uVar3);
  ppuVar9 = (undefined **)param_4;
  if (iVar1 != 0) {
    lVar10 = -0x11114f4a4d4d1112;
    if (param_4 != 0xeeeeb0b5b2b2eeee) {
      uVar3 = _copySignpostLoggingHandle(0);
      lVar10 = _os_signpost_id_make_with_pointer(uVar3,param_4);
    }
    uVar3 = _copySignpostLoggingHandle(0);
    if ((lVar10 - 1U < 0xfffffffffffffffe) && (iVar1 = _os_signpost_enabled(uVar3), iVar1 != 0)) {
      local_60[0] = 0;
      __os_signpost_emit_with_name_impl
                (0x100000000,uVar3,1,lVar10,"PerformMigrationXPC"," enableTelemetry=YES ",local_60,2
                );
    }
    local_90 = PTR___NSConcreteStackBlock_1003fb498;
    local_88 = 0xc2000000;
    local_80 = 
    ___68__MobileActivationDaemon_performMigrationWithCompletion_completion___block_invoke;
    puStack_78 = &___block_descriptor_48_e8_32bs_e34_v24__0__NSDictionary_8__NSError_16l;
    ppuVar9 = &local_90;
    local_70 = param_4;
    lStack_68 = lVar10;
  }
  iVar1 = _data_migration_supported(0);
  if (iVar1 == 0) {
LAB_10032a6ec:
    uVar3 = 0;
  }
  else {
    _is_erase_installed_build();
    _maLog("-[MobileActivationDaemon performMigrationWithCompletion:completion:]",1,
           &cf_Datamigrationrequestedby______);
    bVar2 = isEntitled_(param_1,(ID)&cf_com_apple_mobileactivationd_spi);
    if ((bVar2 & 1) == 0) {
      local_58 = &cf_com_apple_mobileactivationd_spi;
      local_50 = PTR____kCFBooleanTrue_1003fb198;
      NSDictionary::dictionaryWithObjects_forKeys_count_
                ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_50,&local_58,1);
      pcVar8 = &cf_Clientismissingrequiredentitlement___;
      uVar6 = 0x234;
      uVar7 = 0xfffffffffffffff9;
      uVar3 = 0;
    }
    else {
      IVar4 = dark(param_1);
      uVar5 = _preSydroDataMigrationCompleted(IVar4);
      if ((uVar5 & 1) != 0) goto LAB_10032a6ec;
      IVar4 = dark(param_1);
      local_98 = 0;
      uVar5 = _performMigration(IVar4,&local_98);
      uVar3 = local_98;
      if ((uVar5 & 1) != 0) goto LAB_10032a774;
      pcVar8 = &cf_Failedtoperformmigration_;
      uVar6 = 0x240;
      uVar7 = 0xffffffffffffffff;
    }
    uVar3 = _createAndLogError("-[MobileActivationDaemon performMigrationWithCompletion:completion:]"
                               ,uVar6,&cf_com_apple_MobileActivation_ErrorDomain,uVar7,uVar3,pcVar8)
    ;
  }
LAB_10032a774:
  (*(code *)ppuVar9[2])(ppuVar9,0,uVar3);
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 == local_48) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  ___stack_chk_fail(0);
}

