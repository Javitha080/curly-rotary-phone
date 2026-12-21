// function: _performMigration @ 1002f20f4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

byte _performMigration(undefined8 param_1,undefined8 *param_2)

{
  undefined8 uVar1;
  undefined *local_58;
  undefined8 local_50;
  code *local_48;
  undefined *puStack_40;
  undefined8 local_38;
  
  local_58 = PTR___NSConcreteStackBlock_1003fb498;
  local_50 = 0xc2000000;
  local_48 = ___performMigration_block_invoke;
  puStack_40 = &___block_descriptor_40_e8_32s_e5_v8__0l;
  local_38 = param_1;
  if (_performMigration_onceToken != -1) {
    _dispatch_once(&_performMigration_onceToken,&local_58);
  }
  if ((param_2 != (undefined8 *)0x0) && ((_performMigration_retval & 1) == 0)) {
    uVar1 = _objc_retainAutorelease(_performMigration_localError);
    *param_2 = uVar1;
  }
  return _performMigration_retval;
}

