// function: ___register_for_darwin_notifications_block_invoke @ 10033ca74
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

int ___register_for_darwin_notifications_block_invoke(long param_1,undefined8 param_2)

{
  int iVar1;
  char *pcVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined *local_50;
  undefined8 local_48;
  code *local_40;
  undefined *puStack_38;
  undefined8 local_30;
  
  pcVar2 = (char *)_xpc_dictionary_get_string
                             (param_2,*(undefined8 *)PTR___xpc_event_key_name_1003fb4c8);
  iVar1 = 0;
  if (pcVar2 != (char *)0x0) {
    iVar1 = _strcmp("com.apple.os-eligibility-domain.input-needed",pcVar2);
    if (iVar1 == 0) {
      uVar3 = *(undefined8 *)(param_1 + 0x20);
      uVar4 = _copyLoggingHandle();
      iVar1 = _os_log_type_enabled(uVar4,0);
      if (iVar1 != 0) {
        local_50 = (undefined *)((ulong)local_50 & 0xffffffffffff0000);
        __os_log_impl(0x100000000,uVar4,0,"Processing eligibility notification.",&local_50,2);
      }
      uVar4 = _copyMobileActivationSerialQueue(0);
      local_50 = PTR___NSConcreteStackBlock_1003fb498;
      local_48 = 0xc2000000;
      local_40 = ___handle_eligibility_domain_input_needed_notification_block_invoke;
      puStack_38 = &___block_descriptor_40_e8_32s_e5_v8__0l;
      local_30 = uVar3;
      _dispatch_async(uVar4,&local_50);
      iVar1 = 0;
    }
  }
  return iVar1;
}

