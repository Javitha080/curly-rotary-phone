// function: ___data_ark_set_block_invoke @ 1002e1930
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 ___data_ark_set_block_invoke(long param_1)

{
  undefined8 uVar1;
  bool bVar2;
  code *pcVar3;
  ID IVar4;
  ID IVar5;
  undefined8 uVar6;
  long lVar7;
  ulong unaff_x30;
  
  IVar4 = objc_stub::path(*(ID *)(param_1 + 0x20));
  IVar4 = _load_dict(IVar4);
  if (*(long *)(param_1 + 0x28) == 0) {
    _maLog("data_ark_set_block_invoke",0,&cf_invalidvalue);
    goto LAB_1002e1c94;
  }
  IVar5 = objc_stub::store(*(ID *)(param_1 + 0x20));
  if (IVar5 == 0) goto LAB_1002e1c94;
  if (IVar4 == 0) {
    IVar4 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
  }
  uVar6 = __create_mapkey(*(undefined8 *)(param_1 + 0x30),*(undefined8 *)(param_1 + 0x38));
  lVar7 = __create_mapkey(*(undefined8 *)(param_1 + 0x30),0);
  IVar5 = objc_stub::store(*(ID *)(param_1 + 0x20));
  IVar5 = objc_stub::objectForKeyedSubscript_(IVar5,uVar6);
  if ((IVar5 == 0) ||
     (IVar5 = objc_stub::isEqual_(IVar5,*(undefined8 *)(param_1 + 0x28)), (IVar5 & 1) == 0)) {
    bVar2 = true;
  }
  else {
    bVar2 = false;
  }
  uVar1 = *(undefined8 *)(param_1 + 0x28);
  IVar5 = objc_stub::store(*(ID *)(param_1 + 0x20));
  objc_stub::setObject_forKeyedSubscript_(IVar5,uVar1,uVar6);
  if ((*(byte *)(param_1 + 0x48) & 1) == 0) {
    IVar5 = NSMutableDictionary::objectForKey_(IVar4,uVar6);
    if (IVar5 != 0) {
      if (*(char *)(param_1 + 0x48) == '\x01') goto LAB_1002e1aa8;
      NSMutableDictionary::removeObjectForKey_(IVar4,uVar6);
      goto LAB_1002e1ab8;
    }
  }
  else {
LAB_1002e1aa8:
    NSMutableDictionary::setObject_forKey_(IVar4,*(undefined8 *)(param_1 + 0x28),uVar6);
LAB_1002e1ab8:
    IVar5 = objc_stub::path(*(ID *)(param_1 + 0x20));
    _store_dict(IVar5,IVar4,0);
  }
  if ((bVar2) && (IVar4 = objc_stub::change_notifications(*(ID *)(param_1 + 0x20)), IVar4 != 0)) {
    IVar4 = objc_stub::change_notifications(*(ID *)(param_1 + 0x20));
    IVar4 = objc_stub::objectForKeyedSubscript_(IVar4,uVar6);
    if (IVar4 != 0) {
      objc_stub::postNotification_(*(ID *)(param_1 + 0x20),IVar4);
    }
    if (lVar7 != 0) {
      IVar4 = objc_stub::change_notifications(*(ID *)(param_1 + 0x20));
      IVar4 = objc_stub::objectForKeyedSubscript_(IVar4,lVar7);
      if (IVar4 != 0) {
        objc_stub::postNotification_(*(ID *)(param_1 + 0x20),IVar4);
      }
    }
  }
  IVar4 = objc_stub::set_notifications(*(ID *)(param_1 + 0x20));
  if (IVar4 != 0) {
    IVar4 = objc_stub::set_notifications(*(ID *)(param_1 + 0x20));
    IVar4 = objc_stub::objectForKeyedSubscript_(IVar4,uVar6);
    if (IVar4 != 0) {
      objc_stub::postNotification_(*(ID *)(param_1 + 0x20),IVar4);
    }
    if (lVar7 != 0) {
      IVar4 = objc_stub::set_notifications(*(ID *)(param_1 + 0x20));
      IVar4 = objc_stub::objectForKeyedSubscript_(IVar4,lVar7);
      if (IVar4 != 0) {
        objc_stub::postNotification_(*(ID *)(param_1 + 0x20),IVar4);
      }
    }
  }
  *(undefined1 *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18) = 1;
LAB_1002e1c94:
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
    return 0;
  }
                    /* WARNING: Does not return */
  pcVar3 = (code *)SoftwareBreakpoint(0xc471,0x1002e1cbc);
  (*pcVar3)();
}

