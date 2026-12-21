// function: ___bridge_init_server_block_invoke_2 @ 1002ed268
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

void ___bridge_init_server_block_invoke_2(long param_1,undefined8 param_2)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  undefined8 uVar4;
  ulong uVar5;
  long lVar6;
  long lVar7;
  cfstringStruct *pcVar8;
  undefined8 uVar9;
  cfstringStruct *pcVar10;
  undefined8 in_x6;
  undefined8 in_x7;
  cfstringStruct *local_78;
  ID IStack_70;
  long local_68;
  
  local_68 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  puVar1 = (undefined *)_xpc_get_type();
  if (puVar1 == PTR___xpc_type_error_1003fb4d8) goto LAB_1002ed6f8;
  puVar1 = (undefined *)_xpc_get_type(param_2);
  if (puVar1 == PTR___xpc_type_dictionary_1003fb4d0) {
    IVar2 = objc_stub::UTF8String((ID)&cf_BridgeXPCRequestEncodedDictionary);
    lVar6 = _xpc_dictionary_get_value(param_2,IVar2);
    if (lVar6 == 0) {
      pcVar8 = &cf_XPCmessagemissingkey_______;
      uVar9 = 0x85;
      goto LAB_1002ed30c;
    }
    IVar2 = __CFXPCCreateCFObjectFromXPCObject();
    lVar6 = _isNSDictionary();
    if (lVar6 == 0) {
      IVar2 = _createMobileActivationError
                        ("bridge_init_server_block_invoke_2",0x8c,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_FailedtocreatedictionaryfromXPCmessage_);
    }
    else {
      pcVar8 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar2,&cf_HostProcessName);
      lVar6 = _isNSString();
      if (lVar6 == 0) {
        pcVar8 = &cf_unknown;
      }
      IVar3 = objc_stub::dark(*(ID *)(param_1 + 0x20));
      _data_ark_set(IVar3,0,&cf_HostProcessName,pcVar8,0);
      pcVar8 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar2,&cf_Command);
      lVar6 = _isNSString();
      if (lVar6 == 0) {
        IVar2 = _createMobileActivationError
                          ("bridge_init_server_block_invoke_2",0x9a,
                           &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                           &cf_Requestmissingrequiredkey___,in_x6,in_x7,&cf_Command);
      }
      else {
        IVar2 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_Options);
        if ((IVar2 == 0) || (lVar6 = _isNSDictionary(), lVar6 != 0)) {
          _maLog("bridge_init_server_block_invoke_2",0,&cf_Hostconnection_______);
          pcVar10 = &cf_Receivedunknowncommand___;
          uVar9 = 0x1b0;
        }
        else {
          pcVar8 = &cf_Options;
          pcVar10 = &cf_Invalidkey___;
          uVar9 = 0xa1;
        }
        IVar2 = _createMobileActivationError
                          ("bridge_init_server_block_invoke_2",uVar9,
                           &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,pcVar10,
                           in_x6,in_x7,pcVar8);
      }
    }
  }
  else {
    pcVar8 = &cf_InvalidXPCmessage_;
    uVar9 = 0x7e;
LAB_1002ed30c:
    IVar2 = _createMobileActivationError
                      ("bridge_init_server_block_invoke_2",uVar9,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,pcVar8);
  }
  uVar9 = *(undefined8 *)(param_1 + 0x28);
  IVar3 = objc_stub::isEqualToString_((ID)&cf_Error,&cf_Error);
  if ((int)IVar3 != 0) {
    _maLog("send_reply",0,&cf_Erroroccurredprocessinghost_bridgerequest___);
  }
  puVar1 = PTR____NSDictionary0__struct_1003fb188;
  if (IVar2 != 0) {
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSError_1003fb218);
    uVar5 = _objc_opt_isKindOfClass(IVar2,uVar4);
    puVar1 = PTR__OBJC_CLASS___NSString_1003fb258;
    if ((uVar5 & 1) != 0) {
      objc_stub::localizedDescription(IVar2);
      objc_stub::userInfo(IVar2);
      IVar2 = NSString::stringWithFormat_((ID)puVar1,&cf_______);
    }
    local_78 = &cf_Error;
    IStack_70 = IVar2;
    puVar1 = (undefined *)
             NSDictionary::dictionaryWithObjects_forKeys_count_
                       ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&IStack_70,&local_78,1);
  }
  lVar6 = __CFXPCCreateXPCObjectFromCFObject(puVar1);
  if (lVar6 == 0) {
    _maLog("send_reply",0,&cf_FailedtocreateXPCdictionary_);
  }
  else {
    lVar7 = _xpc_dictionary_create_reply(param_2);
    if (lVar7 == 0) {
      _maLog("send_reply",0,&cf_FailedtocreateXPCreply_);
    }
    else {
      IVar2 = objc_stub::UTF8String((ID)&cf_BridgeXPCResponseEncodedDictionary);
      _xpc_dictionary_set_value(lVar7,IVar2,lVar6);
      _xpc_remote_connection_send_message(uVar9,lVar7);
    }
  }
LAB_1002ed6f8:
  IVar2 = objc_stub::dark(*(ID *)(param_1 + 0x20));
  _data_ark_remove(IVar2,0,&cf_HostProcessName);
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 == local_68) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  ___stack_chk_fail(0);
}

