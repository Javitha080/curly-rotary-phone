// function: __register_notification @ 1002e15c0
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 __register_notification(ID param_1,undefined8 param_2,undefined8 param_3,long param_4)

{
  long lVar1;
  undefined8 uVar2;
  
  if ((param_1 == 0) || (param_4 == 0)) {
    _maLog("_register_notification",0,&cf_invalidinputs);
    uVar2 = 0;
  }
  else {
    lVar1 = __create_mapkey(param_2,param_3);
    if (lVar1 == 0) {
      _maLog("_register_notification",0,&cf_failedtocreatemapkeyfor_____);
      uVar2 = 0;
    }
    else {
      objc_stub::setObject_forKeyedSubscript_(param_1,param_4,lVar1);
      uVar2 = 1;
    }
  }
  return uVar2;
}

