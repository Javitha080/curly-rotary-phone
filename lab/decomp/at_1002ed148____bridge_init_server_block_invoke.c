// function: ___bridge_init_server_block_invoke @ 1002ed148
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 ___bridge_init_server_block_invoke(long param_1,undefined8 param_2)

{
  undefined *puVar1;
  void *pvVar2;
  undefined *local_50;
  undefined8 local_48;
  code *local_40;
  undefined *puStack_38;
  undefined8 local_30;
  undefined8 local_28;
  
  puVar1 = (undefined *)_xpc_get_type();
  if (puVar1 == PTR___xpc_type_remote_connection_1003fb420) {
    _xpc_remote_connection_set_target_queue(param_2,*(undefined8 *)(param_1 + 0x20));
    local_50 = PTR___NSConcreteStackBlock_1003fb498;
    local_48 = 0xc2000000;
    local_40 = ___bridge_init_server_block_invoke_2;
    puStack_38 = &___block_descriptor_48_e8_32s40s_e33_v16__0__NSObject<OS_xpc_object>_8l;
    local_30 = *(undefined8 *)(param_1 + 0x28);
    local_28 = param_2;
    _xpc_remote_connection_set_event_handler(param_2,&local_50);
    _xpc_remote_connection_activate(param_2);
  }
  else {
    pvVar2 = (void *)_xpc_copy_description(param_2);
    _maLog("bridge_init_server_block_invoke",0,&cf_Unexpectedevent__s);
    if (pvVar2 != (void *)0x0) {
      _free(pvVar2);
    }
  }
  return 0;
}

