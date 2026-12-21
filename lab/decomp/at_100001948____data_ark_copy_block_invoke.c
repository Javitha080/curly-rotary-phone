// function: ___data_ark_copy_block_invoke @ 100001948
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */

undefined8 ___data_ark_copy_block_invoke(long param_1)

{
  ID IVar1;
  undefined8 uVar2;
  long lVar3;
  undefined *local_a0;
  undefined8 local_98;
  code *local_90;
  undefined *puStack_88;
  cfstringStruct *local_80;
  undefined8 *puStack_78;
  undefined8 local_70;
  undefined8 *local_68;
  undefined8 local_60;
  code *local_58;
  code *local_50;
  undefined8 local_48;
  
  IVar1 = objc_stub::store(*(ID *)(param_1 + 0x20));
  if (IVar1 != 0) {
    if (*(long *)(param_1 + 0x28) == 0) {
      IVar1 = objc_stub::store(*(ID *)(param_1 + 0x20));
      lVar3 = *(long *)(param_1 + 0x30);
      local_68 = &local_70;
      local_70 = 0;
      local_60 = 0x3032000000;
      local_58 = ___Block_byref_object_copy_;
      local_50 = ___Block_byref_object_dispose_;
      local_48 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
      if (IVar1 == 0) {
        uVar2 = 0;
      }
      else {
        if (lVar3 == 0) {
          local_80 = &cf__;
        }
        else {
          local_80 = (cfstringStruct *)
                     NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_1003fb258,&cf____);
        }
        local_a0 = PTR___NSConcreteStackBlock_1003fb498;
        local_98 = 0xc2000000;
        local_90 = ____copy_domain_block_invoke;
        puStack_88 = &___block_descriptor_48_e8_32s40r_e15_v32__0_8_16_B24l;
        puStack_78 = &local_70;
        objc_stub::enumerateKeysAndObjectsUsingBlock_(IVar1,&local_a0);
        IVar1 = objc_stub::count(local_68[5]);
        if (IVar1 == 0) {
          local_68[5] = 0;
        }
        uVar2 = local_68[5];
      }
      __Block_object_dispose(&local_70,8);
      *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x38) + 8) + 0x28) = uVar2;
    }
    else {
      uVar2 = __create_mapkey(*(undefined8 *)(param_1 + 0x30));
      IVar1 = objc_stub::store(*(ID *)(param_1 + 0x20));
      IVar1 = objc_stub::objectForKeyedSubscript_(IVar1,uVar2);
      *(ID *)(*(long *)(*(long *)(param_1 + 0x38) + 8) + 0x28) = IVar1;
    }
  }
  return 0;
}

