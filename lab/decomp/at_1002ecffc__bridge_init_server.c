// function: _bridge_init_server @ 1002ecffc
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

bool _bridge_init_server(undefined8 param_1,undefined8 param_2)

{
  dispatch_queue_t pdVar1;
  ID IVar2;
  long lVar3;
  undefined *local_70;
  undefined8 local_68;
  code *local_60;
  undefined *puStack_58;
  undefined8 local_50;
  undefined8 local_48;
  
  pdVar1 = _dispatch_queue_create("com.apple.mobileactivationd.bridge",(dispatch_queue_attr_t)0x0);
  IVar2 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_bridge);
  lVar3 = _xpc_remote_connection_create_remote_service_listener(IVar2,pdVar1,0);
  if (lVar3 == 0) {
    _maLog("bridge_init_server",0,&cf_Failedtocreateremotelistener_);
  }
  else {
    local_70 = PTR___NSConcreteStackBlock_1003fb498;
    local_68 = 0xc2000000;
    local_60 = ___bridge_init_server_block_invoke;
    puStack_58 = &___block_descriptor_48_e8_32s40s_e33_v16__0__NSObject<OS_xpc_object>_8l;
    local_50 = param_2;
    local_48 = param_1;
    _xpc_remote_connection_set_event_handler(lVar3,&local_70);
    _xpc_remote_connection_activate(lVar3);
  }
  return lVar3 != 0;
}

