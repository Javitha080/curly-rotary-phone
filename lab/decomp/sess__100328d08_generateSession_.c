// function: generateSession: @ 100328d08
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x14 bytes */

void MobileActivationDaemon::generateSession_(ID param_1,SEL param_2,bool param_3)

{
  int iVar1;
  ID IVar2;
  unsigned_long_long uVar3;
  undefined8 uVar4;
  long local_48;
  uint local_3c;
  long local_38;
  
  IVar2 = sessionQueue(param_1);
  _dispatch_assert_queue_V2(IVar2);
  local_38 = 0;
  local_3c = 0;
  local_48 = 0;
  if (((*(long *)(param_1 + 8) == 0) ||
      (uVar3 = currentSessionDuration(param_1), (param_3 & 1) != 0)) || (300 < uVar3)) {
    uVar4 = _clock_gettime_nsec_np(4);
    *(undefined8 *)(param_1 + 0x20) = uVar4;
    iVar1 = _TcswZQtsc8hw(&local_48,&local_38,&local_3c);
    if (iVar1 == 0) {
      IVar2 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
      IVar2 = NSData::initWithBytes_length_(IVar2,local_38,(ulong)local_3c);
      if (IVar2 == 0) {
        _maLog("-[MobileActivationDaemon generateSession:]",0,&cf_Failedtocreatedata_);
      }
      else {
        _maLog("-[MobileActivationDaemon generateSession:]",0,&cf_GeneratednewDRMsession_);
        if (*(long *)(param_1 + 8) != 0) {
          _ZyNF2D9();
        }
        *(long *)(param_1 + 8) = local_48;
        local_48 = 0;
        *(ID *)(param_1 + 0x10) = IVar2;
      }
    }
    else {
      _maLog("-[MobileActivationDaemon generateSession:]",0,
             &cf_Failedtocreatehandshakerequestmessage__d);
    }
  }
  if (local_38 != 0) {
    _ewFHQ();
  }
  if (local_48 != 0) {
    _ZyNF2D9();
  }
  return;
}

