// function: ____performUCRTHealingOOB_block_invoke_2 @ 100309668
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8
____performUCRTHealingOOB_block_invoke_2(long param_1,undefined8 param_2,undefined8 param_3)

{
  dispatch_queue_t pdVar1;
  undefined *local_c0;
  undefined8 local_b8;
  code *local_b0;
  undefined *puStack_a8;
  undefined8 local_a0;
  undefined8 local_98;
  undefined8 local_90;
  undefined8 local_88;
  undefined8 local_80;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 local_68;
  undefined8 local_60;
  undefined8 local_58;
  undefined8 uStack_50;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined8 local_38;
  
  pdVar1 = _dispatch_get_global_queue(0,0);
  local_c0 = PTR___NSConcreteStackBlock_1003fb498;
  local_b8 = 0xc2000000;
  local_b0 = ____performUCRTHealingOOB_block_invoke_3;
  puStack_a8 = &
               ___block_descriptor_144_e8_32s40s48s56s64s72s80s88bs96r104r112r120r128r136r_e5_v8__0l
  ;
  local_60 = *(undefined8 *)(param_1 + 0x50);
  local_90 = *(undefined8 *)(param_1 + 0x20);
  local_88 = *(undefined8 *)(param_1 + 0x28);
  uStack_50 = *(undefined8 *)(param_1 + 0x60);
  local_58 = *(undefined8 *)(param_1 + 0x58);
  local_80 = *(undefined8 *)(param_1 + 0x30);
  local_78 = *(undefined8 *)(param_1 + 0x38);
  local_70 = *(undefined8 *)(param_1 + 0x40);
  uStack_40 = *(undefined8 *)(param_1 + 0x70);
  local_48 = *(undefined8 *)(param_1 + 0x68);
  local_38 = *(undefined8 *)(param_1 + 0x78);
  local_68 = *(undefined8 *)(param_1 + 0x48);
  local_a0 = param_3;
  local_98 = param_2;
  _dispatch_async(pdVar1,&local_c0);
  return 0;
}

