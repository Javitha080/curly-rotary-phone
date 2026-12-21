// function: _load_activation_records @ 1000024f4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

ID _load_activation_records(undefined8 param_1)

{
  undefined *self;
  int iVar1;
  ID self_00;
  long lVar2;
  undefined8 uVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  long lVar8;
  cfstringStruct *pcVar9;
  cfstringStruct *pcVar10;
  ID IVar11;
  cfstringStruct *local_168;
  ID local_148;
  undefined8 local_140;
  long lStack_138;
  long *local_130;
  undefined8 uStack_128;
  undefined8 local_120;
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined1 auStack_f8 [128];
  undefined8 local_78;
  long local_70;
  
  local_70 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  self_00 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
  iVar1 = _is_temporal_activation(param_1);
  if (iVar1 == 0) {
    IVar7 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
    self = PTR__OBJC_CLASS___NSURL_1003fb178;
    uVar3 = _copy_activation_records_directory_path();
    IVar4 = NSURL::URLWithString_((ID)self,uVar3);
    uVar3 = *(undefined8 *)PTR__NSURLIsRegularFileKey_1003fb110;
    local_78 = uVar3;
    IVar5 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_1003fb118,&local_78,1);
    IVar4 = NSFileManager::enumeratorAtURL_includingPropertiesForKeys_options_errorHandler_
                      (IVar7,IVar4,IVar5,0,&___block_literal_global_354);
    uStack_118 = 0;
    local_120 = 0;
    uStack_108 = 0;
    uStack_110 = 0;
    lStack_138 = 0;
    local_140 = 0;
    uStack_128 = 0;
    local_130 = (long *)0x0;
    IVar7 = NSFileManager::countByEnumeratingWithState_objects_count_
                      (IVar4,&local_140,auStack_f8,0x10);
    if (IVar7 != 0) {
      pcVar9 = (cfstringStruct *)0x0;
      lVar2 = *local_130;
      local_168 = &cf_DEFAULT_RECORD;
      do {
        lVar8 = 0;
        pcVar10 = pcVar9;
        do {
          if (*local_130 != lVar2) {
            _objc_enumerationMutation(IVar4);
          }
          IVar11 = *(ID *)(lStack_138 + lVar8 * 8);
          local_148 = 0;
          objc_stub::getResourceValue_forKey_error_(IVar11,&local_148,uVar3,0);
          IVar5 = objc_stub::boolValue(local_148);
          pcVar9 = pcVar10;
          if ((int)IVar5 != 0) {
            IVar5 = objc_stub::path(IVar11);
            IVar5 = _load_dict(IVar5);
            if (IVar5 == 0) {
              _maLog("load_activation_records",0,&cf_Couldnotload__);
            }
            else {
              IVar6 = objc_stub::objectForKeyedSubscript_(IVar5,&cf_LDActivationVersion);
              IVar6 = _isNSNumber(IVar6);
              if ((IVar6 == 0) || (IVar6 = objc_stub::integerValue(IVar6), 1 < (long)IVar6)) {
                IVar6 = objc_stub::path(IVar11);
                IVar6 = objc_stub::lastPathComponent(IVar6);
                IVar6 = objc_stub::isEqualToString_(IVar6,&cf_activation_record_plist);
                pcVar9 = local_168;
                if ((IVar6 & 1) == 0) {
                  IVar6 = objc_stub::path(IVar11);
                  IVar6 = objc_stub::lastPathComponent(IVar6);
                  IVar6 = objc_stub::isEqualToString_(IVar6,&cf_pod_record_plist);
                  pcVar9 = &cf_POD_RECORD;
                  if ((IVar6 & 1) == 0) {
                    IVar6 = objc_stub::path(IVar11);
                    IVar6 = objc_stub::lastPathComponent(IVar6);
                    IVar6 = objc_stub::isEqualToString_(IVar6,&cf_unlock_record_plist);
                    pcVar9 = &cf_UNLOCK_RECORD;
                    if ((IVar6 & 1) == 0) {
                      IVar6 = objc_stub::path(IVar11);
                      IVar6 = objc_stub::lastPathComponent(IVar6);
                      IVar6 = objc_stub::isEqualToString_(IVar6,&cf_wildcard_record_plist);
                      pcVar9 = &cf_WILDCARD_RECORD;
                      if ((IVar6 & 1) == 0) {
                        IVar11 = objc_stub::path(IVar11);
                        IVar11 = objc_stub::lastPathComponent(IVar11);
                        IVar11 = objc_stub::isEqualToString_(IVar11,&cf_care_flag_plist);
                        pcVar9 = &cf_CARE_FLAG_RECORD;
                        if ((int)IVar11 == 0) {
                          pcVar9 = pcVar10;
                        }
                      }
                    }
                  }
                }
                if (pcVar9 != (cfstringStruct *)0x0) {
                  NSMutableDictionary::setObject_forKey_(self_00,IVar5,pcVar9);
                }
              }
              else {
                _maLog("load_activation_records",0,&cf_Deletingout_of_dateactivationrecord);
                IVar5 = objc_stub::path(IVar11);
                _delete_an_item(IVar5);
              }
            }
          }
          lVar8 = lVar8 + 1;
          IVar7 = IVar7 - 1;
          pcVar10 = pcVar9;
        } while (IVar7 != 0);
        IVar7 = NSFileManager::countByEnumeratingWithState_objects_count_
                          (IVar4,&local_140,auStack_f8,0x10);
      } while (IVar7 != 0);
    }
  }
  else {
    lVar2 = _data_ark_copy(param_1,0,&cf_TemporalActivationRecord);
    if (lVar2 != 0) {
      NSMutableDictionary::setObject_forKey_(self_00,lVar2,&cf_DEFAULT_RECORD);
    }
  }
  if ((self_00 != 0) && (IVar7 = NSMutableDictionary::count(self_00), IVar7 == 0)) {
    self_00 = 0;
  }
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_70) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return self_00;
}

