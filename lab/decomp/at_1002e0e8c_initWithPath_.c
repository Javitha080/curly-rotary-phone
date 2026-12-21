// function: initWithPath: @ 1002e0e8c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* Function Stack Size: 0x18 bytes */

ID DataArk::initWithPath_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  long lVar4;
  undefined8 uVar5;
  dispatch_queue_attr_t attr;
  dispatch_queue_t pdVar6;
  cfstringStruct *pcVar7;
  undefined8 uVar8;
  undefined8 local_70;
  ID local_68;
  class_t *pcStack_60;
  undefined8 local_58;
  undefined **ppuStack_50;
  long local_48;
  
  local_48 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  pcStack_60 = &objc::class_t::DataArk;
  local_68 = param_1;
  IVar1 = NSObject::init((ID)&local_68,"init");
  if (IVar1 == 0) goto LAB_1002e1160;
  if (param_3 == 0) {
    _maLog("-[DataArk initWithPath:]",0,&cf_Invalidinput_);
  }
  else {
    IVar2 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
    local_58 = *(undefined8 *)PTR__NSFilePosixPermissions_1003fb1d0;
    ppuStack_50 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9ce8;
    IVar3 = NSDictionary::dictionaryWithObjects_forKeys_count_
                      ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&ppuStack_50,&local_58,1);
    local_70 = 0;
    IVar2 = NSFileManager::createDirectoryAtPath_withIntermediateDirectories_attributes_error_
                      (IVar2,param_3,1,IVar3,&local_70);
    if ((IVar2 & 1) == 0) {
      pcVar7 = &cf_Couldnotcreatepath_____;
    }
    else {
      IVar2 = objc_stub::stringByAppendingPathComponent_(param_3,&cf_data_ark_plist);
      *(ID *)(IVar1 + 0x28) = IVar2;
      if (*(long *)(IVar1 + 0x28) != 0) {
        lVar4 = _load_dict();
        if (lVar4 == 0) {
          IVar2 = _objc_alloc_init();
        }
        else {
          IVar2 = NSMutableDictionary::dictionaryWithDictionary_
                            ((ID)PTR__OBJC_CLASS___NSMutableDictionary_1003fb160,lVar4);
        }
        *(ID *)(IVar1 + 8) = IVar2;
        if (*(long *)(IVar1 + 8) == 0) {
          pcVar7 = &cf_Failedtocreatedictionary_;
        }
        else {
          uVar5 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
          uVar8 = *(undefined8 *)(IVar1 + 0x10);
          *(undefined8 *)(IVar1 + 0x10) = uVar5;
          uVar5 = _objc_alloc_init(uVar8,PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
          uVar8 = *(undefined8 *)(IVar1 + 0x18);
          *(undefined8 *)(IVar1 + 0x18) = uVar5;
          uVar5 = _objc_alloc_init(uVar8,PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
          *(undefined8 *)(IVar1 + 0x20) = uVar5;
          if (((*(long *)(IVar1 + 0x10) == 0) || (*(long *)(IVar1 + 0x18) == 0)) ||
             (*(long *)(IVar1 + 0x20) == 0)) {
            pcVar7 = &cf_Failedtoallocatedictionary_;
          }
          else {
            attr = (dispatch_queue_attr_t)
                   _dispatch_queue_attr_make_with_autorelease_frequency
                             (PTR___dispatch_queue_attr_concurrent_1003fb4b8,1);
            pdVar6 = _dispatch_queue_create("com.apple.mobileactivationd.dark",attr);
            *(dispatch_queue_t *)(IVar1 + 0x30) = pdVar6;
            if (*(long *)(IVar1 + 0x30) != 0) goto LAB_1002e1160;
            pcVar7 = &cf_Failedtocreatequeue_;
          }
        }
        _maLog("-[DataArk initWithPath:]",0,pcVar7);
        goto LAB_1002e115c;
      }
      pcVar7 = &cf_Failedtocreatestring_;
    }
    _maLog("-[DataArk initWithPath:]",0,pcVar7);
  }
LAB_1002e115c:
  IVar1 = 0;
LAB_1002e1160:
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_48) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return IVar1;
}

