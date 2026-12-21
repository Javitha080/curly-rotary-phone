// _deliver_baseband_ticket @ 1002dd9e0


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 _deliver_baseband_ticket(undefined8 param_1,ID param_2,ID param_3,undefined8 *param_4)

{
  ID self;
  ID IVar1;
  long lVar2;
  ulong uVar3;
  undefined8 uVar4;
  cfstringStruct *pcVar5;
  undefined8 uVar6;
  
  self = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
  if ((param_2 == 0) || (param_3 == 0)) {
    pcVar5 = &cf_Invalidinput_s__;
    uVar6 = 0x7ea;
    uVar4 = 0xfffffffffffffffe;
LAB_1002ddc4c:
    uVar6 = _createMobileActivationError
                      ("deliver_baseband_ticket",uVar6,&cf_com_apple_MobileActivation_ErrorDomain,
                       uVar4,0,pcVar5);
LAB_1002ddc6c:
    lVar2 = 0;
  }
  else {
    IVar1 = objc_stub::isEqualToString_(param_3,&cf_Activated);
    if (((IVar1 & 1) == 0) &&
       (IVar1 = objc_stub::isEqualToString_(param_3,&cf_FactoryActivated), (IVar1 & 1) == 0)) {
      pcVar5 = &cf_Deviceisnotactivated___;
      uVar6 = 0x7ef;
      uVar4 = 0xfffffffffffffff8;
      goto LAB_1002ddc4c;
    }
    IVar1 = objc_stub::objectForKeyedSubscript_(param_2,&cf_ActivationTicket);
    lVar2 = _isNSString();
    if (lVar2 == 0) {
      IVar1 = objc_stub::objectForKeyedSubscript_(param_2,&cf_WildcardTicket);
    }
    lVar2 = _isNSString(IVar1);
    if (lVar2 == 0) {
      uVar6 = _createMobileActivationError
                        ("deliver_baseband_ticket",0x7fc,&cf_com_apple_MobileActivation_ErrorDomain,
                         0xffffffffffffffff,0,&cf_Accounttokenmissingactivationticket_);
      goto LAB_1002ddc6c;
    }
    NSMutableDictionary::setObject_forKeyedSubscript_(self,IVar1,&cf_ActivationTicket);
    NSMutableDictionary::setObject_forKeyedSubscript_(self,param_3,&cf_ActivationState);
    IVar1 = objc_stub::objectForKeyedSubscript_(param_2,&cf_PhoneNumberNotificationURL);
    if (IVar1 != 0) {
      NSMutableDictionary::setObject_forKeyedSubscript_(self,IVar1,&cf_PhoneNumberNotificationURL);
    }
    IVar1 = objc_stub::objectForKeyedSubscript_(param_2,&cf_ActivityURL);
    lVar2 = _isNSString();
    if (lVar2 != 0) {
      NSMutableDictionary::setObject_forKeyedSubscript_(self,IVar1,&cf_ActivityURL);
    }
    IVar1 = objc_stub::objectForKeyedSubscript_(param_2,&cf_PostponementInfo);
    lVar2 = _isNSDictionary();
    if (lVar2 != 0) {
      NSMutableDictionary::addEntriesFromDictionary_(self,IVar1);
    }
    lVar2 = __CTServerConnectionCreate(*(undefined8 *)PTR__kCFAllocatorDefault_1003fb1a0,0,0);
    if (lVar2 == 0) {
      pcVar5 = &cf_FailedtoconnecttoCommCenter_;
      uVar6 = 0x814;
    }
    else {
      uVar3 = __CTServerConnectionSetPostponementTicket(lVar2,self);
      if (uVar3 >> 0x20 == 0) {
        uVar6 = 1;
        goto LAB_1002ddc94;
      }
      pcVar5 = &cf_Failedtoissuebasebandticket__d__d;
      uVar6 = 0x81a;
    }
    uVar6 = _createMobileActivationError
                      ("deliver_baseband_ticket",uVar6,&cf_com_apple_MobileActivation_ErrorDomain,
                       0xffffffffffffffff,0,pcVar5);
  }
  if (param_4 != (undefined8 *)0x0) {
    _objc_retainAutorelease(uVar6);
    *param_4 = uVar6;
  }
  uVar6 = 0;
  if (lVar2 == 0) {
    return 0;
  }
LAB_1002ddc94:
  _CFRelease(lVar2);
  return uVar6;
}

