// function: ___temporal_activation_activity_handler_block_invoke @ 1002ff86c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


void ___temporal_activation_activity_handler_block_invoke(long param_1)

{
  code *pcVar1;
  int iVar2;
  ulong unaff_x30;
  
  iVar2 = _is_temporal_activation(*(undefined8 *)(param_1 + 0x20));
  if (iVar2 == 0) {
    return;
  }
  _maLog("temporal_activation_activity_handler_block_invoke",0,&cf_Time_supCinderella_rebooting_);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1002ff8b4);
    (*pcVar1)();
  }
  _reboot3(0x8000000000000000);
  return;
}

