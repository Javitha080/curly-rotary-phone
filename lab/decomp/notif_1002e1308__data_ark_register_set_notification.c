// function: _data_ark_register_set_notification @ 1002e1308
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

byte _data_ark_register_set_notification
               (ID param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
               undefined4 param_5)

{
  ID IVar1;
  byte bVar2;
  undefined *local_b0;
  undefined8 local_a8;
  code *local_a0;
  undefined *puStack_98;
  ID local_90;
  undefined8 local_88;
  undefined8 local_80;
  undefined8 local_78;
  undefined8 *local_70;
  undefined4 local_68;
  undefined8 local_60;
  undefined8 *local_58;
  undefined8 local_50;
  undefined1 local_48;
  
  local_58 = &local_60;
  local_60 = 0;
  local_50 = 0x2020000000;
  local_48 = 0;
  if (param_1 == 0) {
    bVar2 = 0;
  }
  else {
    IVar1 = objc_stub::queue(param_1);
    local_b0 = PTR___NSConcreteStackBlock_1003fb498;
    local_a8 = 0xc2000000;
    local_a0 = ___data_ark_register_set_notification_block_invoke;
    puStack_98 = &___block_descriptor_76_e8_32s40s48s56s64r_e5_v8__0l;
    local_70 = &local_60;
    local_90 = param_1;
    local_88 = param_2;
    local_80 = param_3;
    local_78 = param_4;
    local_68 = param_5;
    _dispatch_barrier_sync(IVar1,&local_b0);
    bVar2 = *(byte *)(local_58 + 3);
  }
  __Block_object_dispose(&local_60,8);
  return bVar2 & 1;
}

