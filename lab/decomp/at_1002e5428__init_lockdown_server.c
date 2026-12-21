// function: _init_lockdown_server @ 1002e5428
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

bool _init_lockdown_server(undefined8 param_1,long param_2)

{
  bool bVar1;
  int iVar2;
  ID IVar3;
  cfstringStruct *pcVar4;
  undefined *local_80;
  undefined8 local_78;
  code *local_70;
  undefined *puStack_68;
  undefined8 local_60;
  undefined8 *puStack_58;
  undefined8 local_50;
  undefined8 *local_48;
  undefined8 local_40;
  undefined4 local_38;
  
  local_48 = &local_50;
  local_50 = 0;
  local_40 = 0x2020000000;
  local_38 = 0;
  if (param_2 == 0) {
    pcVar4 = &cf_invalidinput;
  }
  else {
    if (PTR__lockdown_checkin_xpc_1003fb4f8 != (undefined *)0x0) {
      IVar3 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_lockdown);
      local_80 = PTR___NSConcreteStackBlock_1003fb498;
      local_78 = 0xc2000000;
      local_70 = ___init_lockdown_server_block_invoke;
      puStack_68 = &
                   ___block_descriptor_48_e8_32s40r_e51_v24__0___lockdown_connection__8____CFDictionary__16l
      ;
      puStack_58 = &local_50;
      local_60 = param_1;
      iVar2 = _lockdown_checkin_xpc(IVar3,0,param_2,&local_80);
      *(int *)(local_48 + 3) = iVar2;
      if (iVar2 == 0) {
        bVar1 = true;
      }
      else {
        _maLog("init_lockdown_server",0,&cf_failedtocheckinwithlockdown_0x_08x);
        bVar1 = *(int *)(local_48 + 3) == 0;
      }
      goto LAB_1002e5574;
    }
    pcVar4 = &cf_Platformdoesnotsupportlockdown_;
  }
  _maLog("init_lockdown_server",0,pcVar4);
  bVar1 = false;
LAB_1002e5574:
  __Block_object_dispose(&local_50,8);
  return bVar1;
}

