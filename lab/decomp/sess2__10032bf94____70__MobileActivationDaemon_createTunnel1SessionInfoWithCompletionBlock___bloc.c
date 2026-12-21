// function: ___70-[MobileActivationDaemon_createTunnel1SessionInfoWithCompletionBlock:]_block_invoke.243 @ 10032bf94
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Type propagation algorithm not settling */

void ___70__MobileActivationDaemon_createTunnel1SessionInfoWithCompletionBlock___block_invoke_243
               (long param_1)

{
  int iVar1;
  ID IVar2;
  ulong uVar3;
  long lVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  undefined8 uVar8;
  cfstringStruct *pcVar9;
  ID *pIVar10;
  undefined *local_128;
  undefined8 local_120;
  code *local_118;
  undefined *puStack_110;
  undefined8 local_108;
  ID local_100;
  ID *local_f8;
  ID local_f0;
  ID local_e8;
  ID local_e0;
  ID local_d8 [2];
  ID *local_c8;
  undefined8 local_c0;
  code *local_b8;
  code *local_b0;
  undefined8 local_a8;
  cfstringStruct *local_a0;
  cfstringStruct *pcStack_98;
  cfstringStruct *local_90;
  ID local_88;
  ID IStack_80;
  ID local_78;
  long local_70;
  
  local_70 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  local_c8 = local_d8 + 1;
  local_d8[1] = 0;
  local_c0 = 0x3032000000;
  local_b8 = ___Block_byref_object_copy_;
  local_b0 = ___Block_byref_object_dispose_;
  local_a8 = 0;
  IVar2 = objc_stub::dark(*(ID *)(param_1 + 0x20),&local_b0);
  uVar3 = _dataMigrationCompleted(IVar2);
  if ((uVar3 & 1) == 0) {
    IVar2 = _createAndLogError("-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke"
                               ,0x36e,&cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                               0,&cf_DataMigrationnotcomplete_);
  }
  else {
    IVar2 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
    IVar2 = GestaltHlpr::copyAnswer_(IVar2,(__CFString *)&cf_UniqueDeviceID);
    lVar4 = _isNSString(IVar2);
    if (lVar4 == 0) {
      pcVar9 = &cf_FailedtoretrieveUDID_;
      uVar8 = 0x374;
    }
    else {
      IVar5 = _objc_alloc(&objc::class_t::MACollectionInterface);
      IVar6 = objc_stub::dark(*(ID *)(param_1 + 0x20));
      IVar5 = MACollectionInterface::initWithContext_(IVar5,IVar6);
      if (IVar5 != 0) {
        pIVar10 = local_c8 + 5;
        local_d8[0] = *pIVar10;
        IVar6 = MACollectionInterface::copyIngestData_(IVar5,local_d8);
        *pIVar10 = local_d8[0];
        if (IVar6 == 0) {
          IVar2 = _createAndLogError("-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke"
                                     ,0x382,&cf_com_apple_MobileActivation_ErrorDomain,
                                     0xffffffffffffffff,local_c8[5],&cf_Failedtocopyingestdata_);
        }
        else {
          pIVar10 = local_c8 + 5;
          local_e0 = *pIVar10;
          IVar7 = MACollectionInterface::signatureForData_error_(IVar5,IVar6,&local_e0);
          *pIVar10 = local_e0;
          if (IVar7 == 0) {
            IVar2 = _createAndLogError("-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke"
                                       ,0x38a,&cf_com_apple_MobileActivation_ErrorDomain,
                                       0xffffffffffffffff,local_c8[5],
                                       &cf_Failedtocomputedatasignature_);
          }
          else {
            pIVar10 = local_c8 + 5;
            local_e8 = *pIVar10;
            IVar5 = MACollectionInterface::signingKeyPublicKeyWithError_(IVar5,&local_e8);
            *pIVar10 = local_e8;
            if (IVar5 == 0) {
              IVar2 = _createAndLogError("-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke"
                                         ,0x392,&cf_com_apple_MobileActivation_ErrorDomain,
                                         0xffffffffffffffff,local_c8[5],
                                         &cf_Failedtoretrievesigningkeypublickey_);
            }
            else {
              IVar7 = objc_stub::base64EncodedStringWithOptions_(IVar7,0);
              IVar5 = objc_stub::base64EncodedStringWithOptions_(IVar5,0);
              if ((IVar7 == 0) || (IVar5 == 0)) {
                IVar2 = _createAndLogError("-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke"
                                           ,0x39b,&cf_com_apple_MobileActivation_ErrorDomain,
                                           0xffffffffffffffff,0,&cf_Failedtoencodedataasstring_);
              }
              else {
                local_a0 = &cf_X_Apple_Signature;
                pcStack_98 = &cf_X_Apple_Sig_Key;
                local_90 = &cf_IngestBody;
                local_88 = IVar7;
                IStack_80 = IVar5;
                local_78 = IVar6;
                IVar5 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                  ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_88,&local_a0,
                                   3);
                pIVar10 = local_c8;
                local_f0 = 0;
                IVar5 = NSPropertyListSerialization::dataWithPropertyList_format_options_error_
                                  ((ID)PTR__OBJC_CLASS___NSPropertyListSerialization_1003fb248,IVar5
                                   ,100,0,&local_f0);
                pIVar10[5] = local_f0;
                if (IVar5 == 0) {
                  IVar2 = _createAndLogError("-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke"
                                             ,0x3a8,&cf_com_apple_MobileActivation_ErrorDomain,
                                             0xffffffffffffffff,local_c8[5],
                                             &cf_Failedtoconvertdictionarytodata_);
                }
                else {
                  IVar6 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
                  if (IVar6 != 0) {
                    IVar7 = objc_stub::sessionQueue(*(ID *)(param_1 + 0x20));
                    local_128 = PTR___NSConcreteStackBlock_1003fb498;
                    local_120 = 0xc2000000;
                    local_118 = 
                    ___70__MobileActivationDaemon_createTunnel1SessionInfoWithCompletionBlock___block_invoke_2
                    ;
                    puStack_110 = &___block_descriptor_56_e8_32s40s48r_e5_v8__0l;
                    local_108 = *(undefined8 *)(param_1 + 0x20);
                    local_f8 = local_d8 + 1;
                    local_100 = IVar6;
                    _dispatch_sync(IVar7,&local_128);
                    if (local_c8[5] == 0) {
                      NSMutableDictionary::setObject_forKeyedSubscript_
                                (IVar6,IVar2,&cf_UniqueDeviceID);
                      NSMutableDictionary::setObject_forKeyedSubscript_
                                (IVar6,IVar5,&cf_CollectionBlob);
                      iVar1 = _is_internal_build();
                      if (iVar1 != 0) {
                        _dictionary_to_xml(IVar6);
                        _maLog("-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke"
                               ,0,&cf_Sessioninfo___);
                      }
                    }
                    else {
                      IVar6 = 0;
                    }
                    goto LAB_10032c3ac;
                  }
                  IVar2 = _createAndLogError("-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke"
                                             ,0x3ae,&cf_com_apple_MobileActivation_ErrorDomain,
                                             0xffffffffffffffff,0,&cf_Failedtocreatedictionary_);
                }
              }
            }
          }
        }
        goto LAB_10032c390;
      }
      pcVar9 = &cf_Failedtoinitializecollectioninterface_;
      uVar8 = 0x37c;
    }
    IVar2 = _createAndLogError("-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]_block_invoke"
                               ,uVar8,&cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                               0,pcVar9);
  }
LAB_10032c390:
  IVar6 = 0;
  local_c8[5] = IVar2;
LAB_10032c3ac:
  lVar4 = *(long *)(param_1 + 0x28);
  if (lVar4 != 0) {
    (**(code **)(lVar4 + 0x10))(lVar4,IVar6,local_c8[5]);
  }
  __Block_object_dispose(local_d8 + 1,8);
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_70) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return;
}

