// function: ___main_block_invoke_2 @ 10033c7f8
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8 ___main_block_invoke_2(long param_1)

{
  undefined *self;
  int iVar1;
  int iVar2;
  ulong uVar3;
  long lVar4;
  undefined8 uVar5;
  undefined **self_00;
  long lVar6;
  undefined **self_01;
  ID IVar7;
  SEL op;
  SEL extraout_x1;
  SEL op_00;
  SEL op_01;
  SEL op_02;
  undefined8 uVar8;
  double dVar9;
  double extraout_d0;
  double extraout_d0_00;
  undefined1 auVar10 [16];
  undefined8 uStack_98;
  undefined8 local_28;
  
  local_28 = 0;
  uVar3 = _performMigration(*(undefined8 *)(param_1 + 0x20),&local_28);
  if ((uVar3 & 1) == 0) {
    lVar4 = ___main_block_invoke_2_cold_1(local_28);
    iVar1 = _copyRTCResetCount();
    uStack_98 = 0;
    dVar9 = (double)_copyMonotonicClockTimeInterval(&uStack_98);
    uVar8 = uStack_98;
    if (dVar9 <= 0.0) {
      uVar5 = _copyLoggingHandle();
      iVar2 = _os_log_type_enabled(uVar5,0x11);
      if (iVar2 != 0) {
        ___perform_boot_initialization_tasks_block_invoke_cold_1(uVar8,uVar5);
      }
    }
    self_00 = (undefined **)_data_ark_copy(*(undefined8 *)(lVar4 + 0x20),0,&cf_LastBootClockTime);
    lVar6 = _isNSNumber();
    if (lVar6 == 0) {
      self_00 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9fd0;
    }
    self_01 = (undefined **)_data_ark_copy(*(undefined8 *)(lVar4 + 0x20),0,&cf_TotalRTCResetCount);
    auVar10 = _isNSNumber();
    op_00 = auVar10._8_8_;
    if (auVar10._0_8_ == 0) {
      self_01 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9fd0;
    }
    if (((iVar1 != 0) || (dVar9 <= 0.0)) ||
       ((NSConstantIntegerNumber::doubleValue((ID)self_00,op_00), 0.0 < extraout_d0 &&
        (NSConstantIntegerNumber::doubleValue((ID)self_00,op), op_00 = extraout_x1,
        dVar9 < extraout_d0_00)))) {
      self = PTR__OBJC_CLASS___NSNumber_1003fb240;
      IVar7 = NSConstantIntegerNumber::unsignedIntValue((ID)self_01,op_00);
      self_01 = (undefined **)
                NSNumber::numberWithUnsignedInt_((ID)self,op_01,(ulong)((int)IVar7 + 1));
    }
    _data_ark_set(*(undefined8 *)(lVar4 + 0x20),0,&cf_TotalRTCResetCount,self_01,1);
    uVar8 = *(undefined8 *)(lVar4 + 0x20);
    IVar7 = NSNumber::numberWithDouble_((ID)PTR__OBJC_CLASS___NSNumber_1003fb240,op_02,dVar9);
    _data_ark_set(uVar8,0,&cf_LastBootClockTime,IVar7,1);
    _data_ark_set(*(undefined8 *)(lVar4 + 0x20),0,&cf_BootSessionUUID,*(undefined8 *)(lVar4 + 0x28),
                  1);
    return 0;
  }
  return 0;
}

