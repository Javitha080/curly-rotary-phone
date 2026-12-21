// function: _performUCRTOOB @ 1002f81d0
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8
_performUCRTOOB(undefined8 param_1,int param_2,undefined8 param_3,undefined8 param_4,
               undefined8 param_5)

{
  dispatch_queue_t pdVar1;
  undefined *local_a0;
  undefined8 local_98;
  code *local_90;
  undefined *puStack_88;
  undefined8 local_80;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 local_68;
  
  if (param_2 == 0) {
    pdVar1 = _dispatch_get_global_queue(0,0);
    local_90 = ____performUCRTOOB_block_invoke;
  }
  else {
    pdVar1 = _dispatch_get_global_queue(0,0);
    local_90 = ____performUCRTHealingOOB_block_invoke;
  }
  local_98 = 0xc2000000;
  puStack_88 = &___block_descriptor_64_e8_32s40s48s56bs_e5_v8__0l;
  local_a0 = PTR___NSConcreteStackBlock_1003fb498;
  local_80 = param_1;
  local_78 = param_3;
  local_70 = param_4;
  local_68 = param_5;
  _dispatch_async(pdVar1,&local_a0);
  return 0;
}

