; ModuleID = 'backprop_cuda.dev.ll'
source_filename = "backprop_cuda.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE10input_node = internal unnamed_addr addrspace(3) global [16 x float] undef, align 4
@_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z22bpnn_layerforward_CUDAPfS_S_S_ii(ptr noundef readonly captures(none) %0, ptr noundef readnone captures(none) %1, ptr noundef captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !11 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !15
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !15
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !15
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !15
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !15
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !15
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !15
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !15
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !15
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !15
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !15
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !15
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !15
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !15
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !15
  %9 = add i32 %8, %7, !dbg !15
  %10 = add i32 %cusan_tid_x, %9, !dbg !15
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !15
  %12 = mul i32 %cusan_blk_z, %11, !dbg !15
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !15
  %14 = add i32 %13, %12, !dbg !15
  %15 = add i32 %cusan_blk_x, %14, !dbg !15
  %16 = mul i32 %15, %blockSize, !dbg !15
  %17 = add i32 %10, %16, !dbg !15
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !15
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !15
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !15
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !15
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !15
  %18 = add i64 %cusan_lowerV, 1, !dbg !15
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !15
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !15
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !15
  %cusan_isInvalid51 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !15
  br i1 %cusan_isInvalid51, label %cusan_warn, label %mem.cont, !dbg !15, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !15
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !15
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !15
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !20
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !23
  %22 = add nsw i32 %5, 1, !dbg !26
  %23 = shl nuw nsw i32 %19, 4, !dbg !27
  %24 = add nuw nsw i32 %23, %21, !dbg !28
  %25 = mul i32 %22, %24, !dbg !28
  %26 = add nuw nsw i32 %20, 1, !dbg !29
  %27 = add i32 %26, %22, !dbg !30
  %28 = add i32 %27, %25, !dbg !28
  %29 = icmp eq i32 %20, 0, !dbg !31
  %30 = zext nneg i32 %21 to i64
  br i1 %29, label %31, label %38, !dbg !31

31:                                               ; preds = %mem.cont
  %32 = getelementptr inbounds nuw [16 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE10input_node to ptr), i64 0, i64 %30
  %33 = zext nneg i32 %24 to i64
  %34 = getelementptr float, ptr %0, i64 %33
  %cusan_origPtrInt = ptrtoint ptr %0 to i64
  %cusan_gepPtrInt = ptrtoint ptr %34 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %35 = getelementptr i8, ptr %cusan_newGEP, i64 4
  %cusan_origPtrInt3 = ptrtoint ptr %cusan_newGEP to i64, !dbg !32
  %cusan_gepPtrInt4 = ptrtoint ptr %35 to i64, !dbg !32
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !32
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !32
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !32
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !32
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !32
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !32
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !32
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !32
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !32
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !32
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !32
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !32
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !32
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !32
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !32
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !32
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !32
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !32
  %cusan_isLocalShifted52 = lshr i64 %cusan_ptrInt, 48, !dbg !32
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !32
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !32
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !32
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !32
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !32
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !32
  %cusan_isLocali1 = trunc i64 %cusan_isLocal53 to i1, !dbg !32
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !32
  %cusan_tagPart56 = lshr i64 %cusan_ptrInt, %cusan_dynOff55, !dbg !32
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !32
  %cusan_alignMask = shl i64 8, %cusan_tag57, !dbg !32
  %cusan_alignMask58 = sub i64 %cusan_alignMask, 1, !dbg !32
  %cusan_alignMask59 = xor i64 %cusan_alignMask58, -1, !dbg !32
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask59, !dbg !32
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !32
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !32
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !32
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !32
  %cusan_isInvalid60 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !32
  %cusan_accessOff61 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !32
  %cusan_isInvalidLeft62 = icmp slt i64 %cusan_accessOff61, 8, !dbg !32
  %cusan_isInvalid63 = or i1 %cusan_isInvalid60, %cusan_isInvalidLeft62, !dbg !32
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid63, %cusan_isInvalidPtr, !dbg !32
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !32
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn64, label %mem.cont65, !dbg !32, !prof !19

mem.cont65:                                       ; preds = %cusan_warn64, %31
  %36 = load float, ptr %cusan_rawPtr, align 4, !dbg !32, !tbaa !33, !cusan_instrumented !14
  %cusan_lowerV66 = ptrtoint ptr %32 to i64, !dbg !37
  %37 = add i64 %cusan_lowerV66, 4, !dbg !37
  %cusan_isInvalidRight67 = icmp ugt i64 %37, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE10input_node to ptr) to i64), i64 64), !dbg !37
  %cusan_accessOff68 = sub i64 %cusan_lowerV66, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE10input_node to ptr) to i64), !dbg !37
  %cusan_isInvalidLeft69 = icmp slt i64 %cusan_accessOff68, 0, !dbg !37
  %cusan_isInvalid70 = or i1 %cusan_isInvalidRight67, %cusan_isInvalidLeft69, !dbg !37
  br i1 %cusan_isInvalid70, label %cusan_warn71, label %mem.cont72, !dbg !37, !prof !19

mem.cont72:                                       ; preds = %cusan_warn71, %mem.cont65
  store float %36, ptr %32, align 4, !dbg !37, !tbaa !33
  br label %38, !dbg !38

38:                                               ; preds = %mem.cont72, %mem.cont
  tail call void @llvm.nvvm.barrier0(), !dbg !39
  %39 = sext i32 %28 to i64, !dbg !40
  %40 = getelementptr inbounds float, ptr %2, i64 %39, !dbg !40
  %cusan_origPtrInt19 = ptrtoint ptr %2 to i64, !dbg !40
  %cusan_gepPtrInt20 = ptrtoint ptr %40 to i64, !dbg !40
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !40
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !40
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !40
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !40
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !40
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !40
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !40
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !40
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !40
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !40
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !40
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !40
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !40
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !40
  %cusan_ptrInt73 = ptrtoint ptr %40 to i64, !dbg !40
  %cusan_isInvalidPtr74 = icmp uge i64 %cusan_ptrInt73, -9223372036854775808, !dbg !40
  %cusan_rawPtrInt75 = and i64 %cusan_ptrInt73, -1152640029630136321, !dbg !40
  %cusan_rawPtr76 = inttoptr i64 %cusan_rawPtrInt75 to ptr, !dbg !40
  %cusan_isLocalShifted77 = lshr i64 %cusan_ptrInt73, 48, !dbg !40
  %cusan_isLocal78 = and i64 %cusan_isLocalShifted77, 1, !dbg !40
  %cusan_dynOff79 = mul i64 %cusan_isLocal78, 8, !dbg !40
  %cusan_dynOff80 = add i64 %cusan_dynOff79, 41, !dbg !40
  %cusan_ptrEpoch81 = lshr i64 %cusan_ptrInt73, 54, !dbg !40
  %cusan_ptrEpochCast82 = trunc i64 %cusan_ptrEpoch81 to i8, !dbg !40
  %cusan_isEpochInvalid83 = icmp ugt i8 %cusan_ptrEpochCast82, %cusan_epochRem, !dbg !40
  %cusan_isLocali184 = trunc i64 %cusan_isLocal78 to i1, !dbg !40
  %cusan_isEpochInvalidOrPtr85 = and i1 %cusan_isEpochInvalid83, %cusan_isLocali184, !dbg !40
  %cusan_tagPart86 = lshr i64 %cusan_ptrInt73, %cusan_dynOff80, !dbg !40
  %cusan_tag87 = and i64 %cusan_tagPart86, 63, !dbg !40
  %cusan_alignMask88 = shl i64 8, %cusan_tag87, !dbg !40
  %cusan_alignMask89 = sub i64 %cusan_alignMask88, 1, !dbg !40
  %cusan_alignMask90 = xor i64 %cusan_alignMask89, -1, !dbg !40
  %cusan_alignedPtrInt91 = and i64 %cusan_rawPtrInt75, %cusan_alignMask90, !dbg !40
  %cusan_alignedPtr92 = inttoptr i64 %cusan_alignedPtrInt91 to ptr, !dbg !40
  %cusan_exactSize93 = load i64, ptr %cusan_alignedPtr92, align 8, !dbg !40
  %cusan_bound94 = add i64 %cusan_rawPtrInt75, 4, !dbg !40
  %cusan_sizeBound95 = add i64 %cusan_alignedPtrInt91, %cusan_exactSize93, !dbg !40
  %cusan_isInvalid96 = icmp ugt i64 %cusan_bound94, %cusan_sizeBound95, !dbg !40
  %cusan_accessOff97 = sub i64 %cusan_rawPtrInt75, %cusan_alignedPtrInt91, !dbg !40
  %cusan_isInvalidLeft98 = icmp slt i64 %cusan_accessOff97, 8, !dbg !40
  %cusan_isInvalid99 = or i1 %cusan_isInvalid96, %cusan_isInvalidLeft98, !dbg !40
  %cusan_isInvalidFinal100 = or i1 %cusan_isInvalid99, %cusan_isInvalidPtr74, !dbg !40
  %cusan_isInvalidOrEpoch101 = or i1 %cusan_isInvalidFinal100, %cusan_isEpochInvalidOrPtr85, !dbg !40
  br i1 %cusan_isInvalidOrEpoch101, label %cusan_warn102, label %mem.cont103, !dbg !40, !prof !19

mem.cont103:                                      ; preds = %cusan_warn102, %38
  %41 = load float, ptr %cusan_rawPtr76, align 4, !dbg !40, !tbaa !33, !cusan_instrumented !14
  %42 = zext nneg i32 %20 to i64, !dbg !41
  %43 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr), i64 0, i64 %30, i64 %42, !dbg !41
  %cusan_lowerV104 = ptrtoint ptr %43 to i64, !dbg !42
  %44 = add i64 %cusan_lowerV104, 4, !dbg !42
  %cusan_isInvalidRight105 = icmp ugt i64 %44, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), i64 1024), !dbg !42
  %cusan_accessOff106 = sub i64 %cusan_lowerV104, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), !dbg !42
  %cusan_isInvalidLeft107 = icmp slt i64 %cusan_accessOff106, 0, !dbg !42
  %cusan_isInvalid108 = or i1 %cusan_isInvalidRight105, %cusan_isInvalidLeft107, !dbg !42
  br i1 %cusan_isInvalid108, label %cusan_warn109, label %mem.cont110, !dbg !42, !prof !19

mem.cont110:                                      ; preds = %cusan_warn109, %mem.cont103
  store float %41, ptr %43, align 4, !dbg !42, !tbaa !33
  tail call void @llvm.nvvm.barrier0(), !dbg !43
  %cusan_lowerV111 = ptrtoint ptr %43 to i64, !dbg !44
  %45 = add i64 %cusan_lowerV111, 4, !dbg !44
  %cusan_isInvalidRight112 = icmp ugt i64 %45, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff113 = sub i64 %cusan_lowerV111, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft114 = icmp slt i64 %cusan_accessOff113, 0, !dbg !44
  %cusan_isInvalid115 = or i1 %cusan_isInvalidRight112, %cusan_isInvalidLeft114, !dbg !44
  br i1 %cusan_isInvalid115, label %cusan_warn116, label %mem.cont117, !dbg !44, !prof !19

mem.cont117:                                      ; preds = %cusan_warn116, %mem.cont110
  %46 = load float, ptr %43, align 4, !dbg !44, !tbaa !33
  %47 = getelementptr inbounds nuw [16 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE10input_node to ptr), i64 0, i64 %30, !dbg !45
  %cusan_lowerV118 = ptrtoint ptr %47 to i64, !dbg !45
  %48 = add i64 %cusan_lowerV118, 4, !dbg !45
  %cusan_isInvalidRight119 = icmp ugt i64 %48, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE10input_node to ptr) to i64), i64 64), !dbg !45
  %cusan_accessOff120 = sub i64 %cusan_lowerV118, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE10input_node to ptr) to i64), !dbg !45
  %cusan_isInvalidLeft121 = icmp slt i64 %cusan_accessOff120, 0, !dbg !45
  %cusan_isInvalid122 = or i1 %cusan_isInvalidRight119, %cusan_isInvalidLeft121, !dbg !45
  br i1 %cusan_isInvalid122, label %cusan_warn123, label %mem.cont124, !dbg !45, !prof !19

mem.cont124:                                      ; preds = %cusan_warn123, %mem.cont117
  %49 = load float, ptr %47, align 4, !dbg !45, !tbaa !33
  %50 = fmul contract float %46, %49, !dbg !46
  %cusan_lowerV125 = ptrtoint ptr %43 to i64, !dbg !47
  %51 = add i64 %cusan_lowerV125, 4, !dbg !47
  %cusan_isInvalidRight126 = icmp ugt i64 %51, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), i64 1024), !dbg !47
  %cusan_accessOff127 = sub i64 %cusan_lowerV125, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), !dbg !47
  %cusan_isInvalidLeft128 = icmp slt i64 %cusan_accessOff127, 0, !dbg !47
  %cusan_isInvalid129 = or i1 %cusan_isInvalidRight126, %cusan_isInvalidLeft128, !dbg !47
  br i1 %cusan_isInvalid129, label %cusan_warn130, label %mem.cont131, !dbg !47, !prof !19

mem.cont131:                                      ; preds = %cusan_warn130, %mem.cont124
  store float %50, ptr %43, align 4, !dbg !47, !tbaa !33
  tail call void @llvm.nvvm.barrier0(), !dbg !48
  %52 = tail call noundef float @llvm.nvvm.lg2.approx.f(float 1.600000e+01) #7
  %53 = fcmp contract ult float %52, 1.000000e+00, !dbg !49
  br i1 %53, label %.loopexit, label %54, !dbg !50

54:                                               ; preds = %mem.cont131
  %55 = tail call float @llvm.nvvm.lg2.approx.f(float 2.000000e+00) #7
  br label %58, !dbg !50

.loopexit.loopexit:                               ; preds = %77
  br label %.loopexit, !dbg !51

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont131
  %cusan_lowerV132 = ptrtoint ptr %43 to i64, !dbg !51
  %56 = add i64 %cusan_lowerV132, 4, !dbg !51
  %cusan_isInvalidRight133 = icmp ugt i64 %56, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), i64 1024), !dbg !51
  %cusan_accessOff134 = sub i64 %cusan_lowerV132, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), !dbg !51
  %cusan_isInvalidLeft135 = icmp slt i64 %cusan_accessOff134, 0, !dbg !51
  %cusan_isInvalid136 = or i1 %cusan_isInvalidRight133, %cusan_isInvalidLeft135, !dbg !51
  br i1 %cusan_isInvalid136, label %cusan_warn137, label %mem.cont138, !dbg !51, !prof !19

mem.cont138:                                      ; preds = %cusan_warn137, %.loopexit
  %57 = load float, ptr %43, align 4, !dbg !51, !tbaa !33
  %cusan_ptrInt139 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !52
  %cusan_isInvalidPtr140 = icmp uge i64 %cusan_ptrInt139, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt141 = and i64 %cusan_ptrInt139, -1152640029630136321, !dbg !52
  %cusan_rawPtr142 = inttoptr i64 %cusan_rawPtrInt141 to ptr, !dbg !52
  %cusan_isLocalShifted143 = lshr i64 %cusan_ptrInt139, 48, !dbg !52
  %cusan_isLocal144 = and i64 %cusan_isLocalShifted143, 1, !dbg !52
  %cusan_dynOff145 = mul i64 %cusan_isLocal144, 8, !dbg !52
  %cusan_dynOff146 = add i64 %cusan_dynOff145, 41, !dbg !52
  %cusan_ptrEpoch147 = lshr i64 %cusan_ptrInt139, 54, !dbg !52
  %cusan_ptrEpochCast148 = trunc i64 %cusan_ptrEpoch147 to i8, !dbg !52
  %cusan_isEpochInvalid149 = icmp ugt i8 %cusan_ptrEpochCast148, %cusan_epochRem, !dbg !52
  %cusan_isLocali1150 = trunc i64 %cusan_isLocal144 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr151 = and i1 %cusan_isEpochInvalid149, %cusan_isLocali1150, !dbg !52
  %cusan_tagPart152 = lshr i64 %cusan_ptrInt139, %cusan_dynOff146, !dbg !52
  %cusan_tag153 = and i64 %cusan_tagPart152, 63, !dbg !52
  %cusan_alignMask154 = shl i64 8, %cusan_tag153, !dbg !52
  %cusan_alignMask155 = sub i64 %cusan_alignMask154, 1, !dbg !52
  %cusan_alignMask156 = xor i64 %cusan_alignMask155, -1, !dbg !52
  %cusan_alignedPtrInt157 = and i64 %cusan_rawPtrInt141, %cusan_alignMask156, !dbg !52
  %cusan_alignedPtr158 = inttoptr i64 %cusan_alignedPtrInt157 to ptr, !dbg !52
  %cusan_exactSize159 = load i64, ptr %cusan_alignedPtr158, align 8, !dbg !52
  %cusan_bound160 = add i64 %cusan_rawPtrInt141, 4, !dbg !52
  %cusan_sizeBound161 = add i64 %cusan_alignedPtrInt157, %cusan_exactSize159, !dbg !52
  %cusan_isInvalid162 = icmp ugt i64 %cusan_bound160, %cusan_sizeBound161, !dbg !52
  %cusan_accessOff163 = sub i64 %cusan_rawPtrInt141, %cusan_alignedPtrInt157, !dbg !52
  %cusan_isInvalidLeft164 = icmp slt i64 %cusan_accessOff163, 8, !dbg !52
  %cusan_isInvalid165 = or i1 %cusan_isInvalid162, %cusan_isInvalidLeft164, !dbg !52
  %cusan_isInvalidFinal166 = or i1 %cusan_isInvalid165, %cusan_isInvalidPtr140, !dbg !52
  %cusan_isInvalidOrEpoch167 = or i1 %cusan_isInvalidFinal166, %cusan_isEpochInvalidOrPtr151, !dbg !52
  br i1 %cusan_isInvalidOrEpoch167, label %cusan_warn168, label %mem.cont169, !dbg !52, !prof !19

mem.cont169:                                      ; preds = %cusan_warn168, %mem.cont138
  store float %57, ptr %cusan_rawPtr142, align 4, !dbg !52, !tbaa !33, !cusan_instrumented !14
  tail call void @llvm.nvvm.barrier0(), !dbg !53
  br i1 %29, label %81, label %89, !dbg !54

58:                                               ; preds = %77, %54
  %59 = phi float [ 1.000000e+00, %54 ], [ %79, %77 ]
  %60 = phi i32 [ 1, %54 ], [ %78, %77 ]
  %61 = fmul float %55, %59, !dbg !55
  %62 = tail call noundef float @llvm.nvvm.ex2.approx.f(float %61) #7, !dbg !55
  %63 = fptosi float %62 to i32, !dbg !59
  %64 = srem i32 %21, %63, !dbg !60
  %65 = icmp eq i32 %64, 0, !dbg !61
  br i1 %65, label %66, label %77, !dbg !61

66:                                               ; preds = %58
  %cusan_lowerV170 = ptrtoint ptr %43 to i64, !dbg !62
  %67 = add i64 %cusan_lowerV170, 4, !dbg !62
  %cusan_isInvalidRight171 = icmp ugt i64 %67, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), i64 1024), !dbg !62
  %cusan_accessOff172 = sub i64 %cusan_lowerV170, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), !dbg !62
  %cusan_isInvalidLeft173 = icmp slt i64 %cusan_accessOff172, 0, !dbg !62
  %cusan_isInvalid174 = or i1 %cusan_isInvalidRight171, %cusan_isInvalidLeft173, !dbg !62
  br i1 %cusan_isInvalid174, label %cusan_warn175, label %mem.cont176, !dbg !62, !prof !19

mem.cont176:                                      ; preds = %cusan_warn175, %66
  %68 = load float, ptr %43, align 4, !dbg !62, !tbaa !33
  %69 = sdiv i32 %63, 2, !dbg !63
  %70 = add nsw i32 %69, %21, !dbg !64
  %71 = sext i32 %70 to i64, !dbg !65
  %72 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr), i64 0, i64 %71, i64 %42, !dbg !65
  %cusan_lowerV177 = ptrtoint ptr %72 to i64, !dbg !65
  %73 = add i64 %cusan_lowerV177, 4, !dbg !65
  %cusan_isInvalidRight178 = icmp ugt i64 %73, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), i64 1024), !dbg !65
  %cusan_accessOff179 = sub i64 %cusan_lowerV177, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), !dbg !65
  %cusan_isInvalidLeft180 = icmp slt i64 %cusan_accessOff179, 0, !dbg !65
  %cusan_isInvalid181 = or i1 %cusan_isInvalidRight178, %cusan_isInvalidLeft180, !dbg !65
  br i1 %cusan_isInvalid181, label %cusan_warn182, label %mem.cont183, !dbg !65, !prof !19

mem.cont183:                                      ; preds = %cusan_warn182, %mem.cont176
  %74 = load float, ptr %72, align 4, !dbg !65, !tbaa !33
  %75 = fadd contract float %68, %74, !dbg !66
  %cusan_lowerV184 = ptrtoint ptr %43 to i64, !dbg !67
  %76 = add i64 %cusan_lowerV184, 4, !dbg !67
  %cusan_isInvalidRight185 = icmp ugt i64 %76, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), i64 1024), !dbg !67
  %cusan_accessOff186 = sub i64 %cusan_lowerV184, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), !dbg !67
  %cusan_isInvalidLeft187 = icmp slt i64 %cusan_accessOff186, 0, !dbg !67
  %cusan_isInvalid188 = or i1 %cusan_isInvalidRight185, %cusan_isInvalidLeft187, !dbg !67
  br i1 %cusan_isInvalid188, label %cusan_warn189, label %mem.cont190, !dbg !67, !prof !19

mem.cont190:                                      ; preds = %cusan_warn189, %mem.cont183
  store float %75, ptr %43, align 4, !dbg !67, !tbaa !33
  br label %77, !dbg !68

77:                                               ; preds = %mem.cont190, %58
  tail call void @llvm.nvvm.barrier0(), !dbg !69
  %78 = add nuw nsw i32 %60, 1, !dbg !70
  %79 = uitofp nneg i32 %78 to float, !dbg !71
  %80 = fcmp contract ult float %52, %79, !dbg !49
  br i1 %80, label %.loopexit.loopexit, label %58, !dbg !50, !llvm.loop !72

81:                                               ; preds = %mem.cont169
  %82 = mul nsw i32 %5, %19
  %83 = add nsw i32 %82, %21
  %84 = sext i32 %83 to i64
  %85 = getelementptr inbounds float, ptr %3, i64 %84
  %cusan_origPtrInt35 = ptrtoint ptr %3 to i64
  %cusan_gepPtrInt36 = ptrtoint ptr %85 to i64
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40
  %cusan_tag42 = and i64 %cusan_tagPart41, 63
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr
  %86 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr), i64 0, i64 %42, i64 %30
  %cusan_lowerV191 = ptrtoint ptr %86 to i64, !dbg !75
  %87 = add i64 %cusan_lowerV191, 4, !dbg !75
  %cusan_isInvalidRight192 = icmp ugt i64 %87, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), i64 1024), !dbg !75
  %cusan_accessOff193 = sub i64 %cusan_lowerV191, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr) to i64), !dbg !75
  %cusan_isInvalidLeft194 = icmp slt i64 %cusan_accessOff193, 0, !dbg !75
  %cusan_isInvalid195 = or i1 %cusan_isInvalidRight192, %cusan_isInvalidLeft194, !dbg !75
  br i1 %cusan_isInvalid195, label %cusan_warn196, label %mem.cont197, !dbg !75, !prof !19

mem.cont197:                                      ; preds = %cusan_warn196, %81
  %88 = load float, ptr %86, align 4, !dbg !75, !tbaa !33
  %cusan_ptrInt198 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !76
  %cusan_isInvalidPtr199 = icmp uge i64 %cusan_ptrInt198, -9223372036854775808, !dbg !76
  %cusan_rawPtrInt200 = and i64 %cusan_ptrInt198, -1152640029630136321, !dbg !76
  %cusan_rawPtr201 = inttoptr i64 %cusan_rawPtrInt200 to ptr, !dbg !76
  %cusan_isLocalShifted202 = lshr i64 %cusan_ptrInt198, 48, !dbg !76
  %cusan_isLocal203 = and i64 %cusan_isLocalShifted202, 1, !dbg !76
  %cusan_dynOff204 = mul i64 %cusan_isLocal203, 8, !dbg !76
  %cusan_dynOff205 = add i64 %cusan_dynOff204, 41, !dbg !76
  %cusan_ptrEpoch206 = lshr i64 %cusan_ptrInt198, 54, !dbg !76
  %cusan_ptrEpochCast207 = trunc i64 %cusan_ptrEpoch206 to i8, !dbg !76
  %cusan_isEpochInvalid208 = icmp ugt i8 %cusan_ptrEpochCast207, %cusan_epochRem, !dbg !76
  %cusan_isLocali1209 = trunc i64 %cusan_isLocal203 to i1, !dbg !76
  %cusan_isEpochInvalidOrPtr210 = and i1 %cusan_isEpochInvalid208, %cusan_isLocali1209, !dbg !76
  %cusan_tagPart211 = lshr i64 %cusan_ptrInt198, %cusan_dynOff205, !dbg !76
  %cusan_tag212 = and i64 %cusan_tagPart211, 63, !dbg !76
  %cusan_alignMask213 = shl i64 8, %cusan_tag212, !dbg !76
  %cusan_alignMask214 = sub i64 %cusan_alignMask213, 1, !dbg !76
  %cusan_alignMask215 = xor i64 %cusan_alignMask214, -1, !dbg !76
  %cusan_alignedPtrInt216 = and i64 %cusan_rawPtrInt200, %cusan_alignMask215, !dbg !76
  %cusan_alignedPtr217 = inttoptr i64 %cusan_alignedPtrInt216 to ptr, !dbg !76
  %cusan_exactSize218 = load i64, ptr %cusan_alignedPtr217, align 8, !dbg !76
  %cusan_bound219 = add i64 %cusan_rawPtrInt200, 4, !dbg !76
  %cusan_sizeBound220 = add i64 %cusan_alignedPtrInt216, %cusan_exactSize218, !dbg !76
  %cusan_isInvalid221 = icmp ugt i64 %cusan_bound219, %cusan_sizeBound220, !dbg !76
  %cusan_accessOff222 = sub i64 %cusan_rawPtrInt200, %cusan_alignedPtrInt216, !dbg !76
  %cusan_isInvalidLeft223 = icmp slt i64 %cusan_accessOff222, 8, !dbg !76
  %cusan_isInvalid224 = or i1 %cusan_isInvalid221, %cusan_isInvalidLeft223, !dbg !76
  %cusan_isInvalidFinal225 = or i1 %cusan_isInvalid224, %cusan_isInvalidPtr199, !dbg !76
  %cusan_isInvalidOrEpoch226 = or i1 %cusan_isInvalidFinal225, %cusan_isEpochInvalidOrPtr210, !dbg !76
  br i1 %cusan_isInvalidOrEpoch226, label %cusan_warn227, label %mem.cont228, !dbg !76, !prof !19

mem.cont228:                                      ; preds = %cusan_warn227, %mem.cont197
  store float %88, ptr %cusan_rawPtr201, align 4, !dbg !76, !tbaa !33, !cusan_instrumented !14
  br label %89, !dbg !77

89:                                               ; preds = %mem.cont228, %mem.cont169
  ret void, !dbg !78

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !15, !cusan_instrumented !14
  br label %mem.cont, !dbg !15

cusan_warn64:                                     ; preds = %31
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !32, !cusan_instrumented !14
  br label %mem.cont65, !dbg !32

cusan_warn71:                                     ; preds = %mem.cont65
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !37, !cusan_instrumented !14
  br label %mem.cont72, !dbg !37

cusan_warn102:                                    ; preds = %38
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !14
  br label %mem.cont103, !dbg !40

cusan_warn109:                                    ; preds = %mem.cont103
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont110, !dbg !42

cusan_warn116:                                    ; preds = %mem.cont110
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont117, !dbg !44

cusan_warn123:                                    ; preds = %mem.cont117
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !14
  br label %mem.cont124, !dbg !45

cusan_warn130:                                    ; preds = %mem.cont124
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !47, !cusan_instrumented !14
  br label %mem.cont131, !dbg !47

cusan_warn137:                                    ; preds = %.loopexit
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !14
  br label %mem.cont138, !dbg !51

cusan_warn168:                                    ; preds = %mem.cont138
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !14
  br label %mem.cont169, !dbg !52

cusan_warn175:                                    ; preds = %66
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !62, !cusan_instrumented !14
  br label %mem.cont176, !dbg !62

cusan_warn182:                                    ; preds = %mem.cont176
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !65, !cusan_instrumented !14
  br label %mem.cont183, !dbg !65

cusan_warn189:                                    ; preds = %mem.cont183
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !67, !cusan_instrumented !14
  br label %mem.cont190, !dbg !67

cusan_warn196:                                    ; preds = %81
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !75, !cusan_instrumented !14
  br label %mem.cont197, !dbg !75

cusan_warn227:                                    ; preds = %mem.cont197
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !76, !cusan_instrumented !14
  br label %mem.cont228, !dbg !76
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z24bpnn_adjust_weights_cudaPfiS_iS_S_(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, i32 noundef %3, ptr noundef captures(none) %4, ptr noundef captures(none) %5) local_unnamed_addr #2 !dbg !79 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !80
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !80
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !80
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !80
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !80
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !80
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !80
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !80
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !80
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !80
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !80
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !80
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !80
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !80
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !80
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !80
  %9 = add i32 %8, %7, !dbg !80
  %10 = add i32 %cusan_tid_x, %9, !dbg !80
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !80
  %12 = mul i32 %cusan_blk_z, %11, !dbg !80
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !80
  %14 = add i32 %13, %12, !dbg !80
  %15 = add i32 %cusan_blk_x, %14, !dbg !80
  %16 = mul i32 %15, %blockSize, !dbg !80
  %17 = add i32 %10, %16, !dbg !80
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !80
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !80
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !80
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !80
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !80
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !80
  %18 = add i64 %cusan_lowerV, 1, !dbg !80
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !80
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !80
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !80
  %cusan_isInvalid98 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !80
  br i1 %cusan_isInvalid98, label %cusan_warn, label %mem.cont, !dbg !80, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !80
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !80
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !80
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !80
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !82
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !84
  %22 = add nsw i32 %1, 1, !dbg !86
  %23 = shl nuw nsw i32 %19, 4, !dbg !87
  %24 = add nuw nsw i32 %23, %21, !dbg !88
  %25 = mul i32 %22, %24, !dbg !88
  %26 = add nuw nsw i32 %20, 1, !dbg !89
  %27 = add i32 %22, %26, !dbg !90
  %28 = add i32 %27, %25, !dbg !88
  %29 = zext nneg i32 %26 to i64, !dbg !91
  %30 = getelementptr inbounds nuw float, ptr %0, i64 %29, !dbg !91
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !91
  %cusan_gepPtrInt = ptrtoint ptr %30 to i64, !dbg !91
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !91
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !91
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !91
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !91
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !91
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !91
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !91
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !91
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !91
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !91
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !91
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !91
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !91
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !91
  %cusan_ptrInt = ptrtoint ptr %30 to i64, !dbg !91
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !91
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !91
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !91
  %cusan_isLocalShifted99 = lshr i64 %cusan_ptrInt, 48, !dbg !91
  %cusan_isLocal100 = and i64 %cusan_isLocalShifted99, 1, !dbg !91
  %cusan_dynOff101 = mul i64 %cusan_isLocal100, 8, !dbg !91
  %cusan_dynOff102 = add i64 %cusan_dynOff101, 41, !dbg !91
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !91
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !91
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !91
  %cusan_isLocali1 = trunc i64 %cusan_isLocal100 to i1, !dbg !91
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !91
  %cusan_tagPart103 = lshr i64 %cusan_ptrInt, %cusan_dynOff102, !dbg !91
  %cusan_tag104 = and i64 %cusan_tagPart103, 63, !dbg !91
  %cusan_alignMask = shl i64 8, %cusan_tag104, !dbg !91
  %cusan_alignMask105 = sub i64 %cusan_alignMask, 1, !dbg !91
  %cusan_alignMask106 = xor i64 %cusan_alignMask105, -1, !dbg !91
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask106, !dbg !91
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !91
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !91
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !91
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !91
  %cusan_isInvalid107 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !91
  %cusan_accessOff108 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !91
  %cusan_isInvalidLeft109 = icmp slt i64 %cusan_accessOff108, 8, !dbg !91
  %cusan_isInvalid110 = or i1 %cusan_isInvalid107, %cusan_isInvalidLeft109, !dbg !91
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid110, %cusan_isInvalidPtr, !dbg !91
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !91
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn111, label %mem.cont112, !dbg !91, !prof !19

mem.cont112:                                      ; preds = %cusan_warn111, %mem.cont
  %31 = load float, ptr %cusan_rawPtr, align 4, !dbg !91, !tbaa !33, !cusan_instrumented !14
  %32 = fpext contract float %31 to double, !dbg !91
  %33 = fmul contract double %32, 3.000000e-01, !dbg !92
  %34 = zext nneg i32 %24 to i64, !dbg !93
  %35 = getelementptr float, ptr %2, i64 %34, !dbg !93
  %cusan_origPtrInt2 = ptrtoint ptr %2 to i64, !dbg !93
  %cusan_gepPtrInt3 = ptrtoint ptr %35 to i64, !dbg !93
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !93
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !93
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !93
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !93
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !93
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !93
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !93
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !93
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !93
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !93
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !93
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !93
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !93
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !93
  %36 = getelementptr i8, ptr %cusan_newGEP17, i64 4, !dbg !93
  %cusan_origPtrInt18 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !93
  %cusan_gepPtrInt19 = ptrtoint ptr %36 to i64, !dbg !93
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !93
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !93
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !93
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !93
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !93
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !93
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !93
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !93
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !93
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !93
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !93
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !93
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !93
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !93
  %cusan_ptrInt113 = ptrtoint ptr %36 to i64, !dbg !93
  %cusan_isInvalidPtr114 = icmp uge i64 %cusan_ptrInt113, -9223372036854775808, !dbg !93
  %cusan_rawPtrInt115 = and i64 %cusan_ptrInt113, -1152640029630136321, !dbg !93
  %cusan_rawPtr116 = inttoptr i64 %cusan_rawPtrInt115 to ptr, !dbg !93
  %cusan_isLocalShifted117 = lshr i64 %cusan_ptrInt113, 48, !dbg !93
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !93
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !93
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !93
  %cusan_ptrEpoch121 = lshr i64 %cusan_ptrInt113, 54, !dbg !93
  %cusan_ptrEpochCast122 = trunc i64 %cusan_ptrEpoch121 to i8, !dbg !93
  %cusan_isEpochInvalid123 = icmp ugt i8 %cusan_ptrEpochCast122, %cusan_epochRem, !dbg !93
  %cusan_isLocali1124 = trunc i64 %cusan_isLocal118 to i1, !dbg !93
  %cusan_isEpochInvalidOrPtr125 = and i1 %cusan_isEpochInvalid123, %cusan_isLocali1124, !dbg !93
  %cusan_tagPart126 = lshr i64 %cusan_ptrInt113, %cusan_dynOff120, !dbg !93
  %cusan_tag127 = and i64 %cusan_tagPart126, 63, !dbg !93
  %cusan_alignMask128 = shl i64 8, %cusan_tag127, !dbg !93
  %cusan_alignMask129 = sub i64 %cusan_alignMask128, 1, !dbg !93
  %cusan_alignMask130 = xor i64 %cusan_alignMask129, -1, !dbg !93
  %cusan_alignedPtrInt131 = and i64 %cusan_rawPtrInt115, %cusan_alignMask130, !dbg !93
  %cusan_alignedPtr132 = inttoptr i64 %cusan_alignedPtrInt131 to ptr, !dbg !93
  %cusan_exactSize133 = load i64, ptr %cusan_alignedPtr132, align 8, !dbg !93
  %cusan_bound134 = add i64 %cusan_rawPtrInt115, 4, !dbg !93
  %cusan_sizeBound135 = add i64 %cusan_alignedPtrInt131, %cusan_exactSize133, !dbg !93
  %cusan_isInvalid136 = icmp ugt i64 %cusan_bound134, %cusan_sizeBound135, !dbg !93
  %cusan_accessOff137 = sub i64 %cusan_rawPtrInt115, %cusan_alignedPtrInt131, !dbg !93
  %cusan_isInvalidLeft138 = icmp slt i64 %cusan_accessOff137, 8, !dbg !93
  %cusan_isInvalid139 = or i1 %cusan_isInvalid136, %cusan_isInvalidLeft138, !dbg !93
  %cusan_isInvalidFinal140 = or i1 %cusan_isInvalid139, %cusan_isInvalidPtr114, !dbg !93
  %cusan_isInvalidOrEpoch141 = or i1 %cusan_isInvalidFinal140, %cusan_isEpochInvalidOrPtr125, !dbg !93
  br i1 %cusan_isInvalidOrEpoch141, label %cusan_warn142, label %mem.cont143, !dbg !93, !prof !19

mem.cont143:                                      ; preds = %cusan_warn142, %mem.cont112
  %37 = load float, ptr %cusan_rawPtr116, align 4, !dbg !93, !tbaa !33, !cusan_instrumented !14
  %38 = fpext contract float %37 to double, !dbg !93
  %39 = fmul contract double %33, %38, !dbg !94
  %40 = sext i32 %28 to i64, !dbg !95
  %41 = getelementptr inbounds float, ptr %5, i64 %40, !dbg !95
  %cusan_origPtrInt34 = ptrtoint ptr %5 to i64, !dbg !95
  %cusan_gepPtrInt35 = ptrtoint ptr %41 to i64, !dbg !95
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !95
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !95
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !95
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !95
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !95
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !95
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !95
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !95
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !95
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !95
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !95
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !95
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !95
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !95
  %cusan_ptrInt144 = ptrtoint ptr %41 to i64, !dbg !95
  %cusan_isInvalidPtr145 = icmp uge i64 %cusan_ptrInt144, -9223372036854775808, !dbg !95
  %cusan_rawPtrInt146 = and i64 %cusan_ptrInt144, -1152640029630136321, !dbg !95
  %cusan_rawPtr147 = inttoptr i64 %cusan_rawPtrInt146 to ptr, !dbg !95
  %cusan_isLocalShifted148 = lshr i64 %cusan_ptrInt144, 48, !dbg !95
  %cusan_isLocal149 = and i64 %cusan_isLocalShifted148, 1, !dbg !95
  %cusan_dynOff150 = mul i64 %cusan_isLocal149, 8, !dbg !95
  %cusan_dynOff151 = add i64 %cusan_dynOff150, 41, !dbg !95
  %cusan_ptrEpoch152 = lshr i64 %cusan_ptrInt144, 54, !dbg !95
  %cusan_ptrEpochCast153 = trunc i64 %cusan_ptrEpoch152 to i8, !dbg !95
  %cusan_isEpochInvalid154 = icmp ugt i8 %cusan_ptrEpochCast153, %cusan_epochRem, !dbg !95
  %cusan_isLocali1155 = trunc i64 %cusan_isLocal149 to i1, !dbg !95
  %cusan_isEpochInvalidOrPtr156 = and i1 %cusan_isEpochInvalid154, %cusan_isLocali1155, !dbg !95
  %cusan_tagPart157 = lshr i64 %cusan_ptrInt144, %cusan_dynOff151, !dbg !95
  %cusan_tag158 = and i64 %cusan_tagPart157, 63, !dbg !95
  %cusan_alignMask159 = shl i64 8, %cusan_tag158, !dbg !95
  %cusan_alignMask160 = sub i64 %cusan_alignMask159, 1, !dbg !95
  %cusan_alignMask161 = xor i64 %cusan_alignMask160, -1, !dbg !95
  %cusan_alignedPtrInt162 = and i64 %cusan_rawPtrInt146, %cusan_alignMask161, !dbg !95
  %cusan_alignedPtr163 = inttoptr i64 %cusan_alignedPtrInt162 to ptr, !dbg !95
  %cusan_exactSize164 = load i64, ptr %cusan_alignedPtr163, align 8, !dbg !95
  %cusan_bound165 = add i64 %cusan_rawPtrInt146, 4, !dbg !95
  %cusan_sizeBound166 = add i64 %cusan_alignedPtrInt162, %cusan_exactSize164, !dbg !95
  %cusan_isInvalid167 = icmp ugt i64 %cusan_bound165, %cusan_sizeBound166, !dbg !95
  %cusan_accessOff168 = sub i64 %cusan_rawPtrInt146, %cusan_alignedPtrInt162, !dbg !95
  %cusan_isInvalidLeft169 = icmp slt i64 %cusan_accessOff168, 8, !dbg !95
  %cusan_isInvalid170 = or i1 %cusan_isInvalid167, %cusan_isInvalidLeft169, !dbg !95
  %cusan_isInvalidFinal171 = or i1 %cusan_isInvalid170, %cusan_isInvalidPtr145, !dbg !95
  %cusan_isInvalidOrEpoch172 = or i1 %cusan_isInvalidFinal171, %cusan_isEpochInvalidOrPtr156, !dbg !95
  br i1 %cusan_isInvalidOrEpoch172, label %cusan_warn173, label %mem.cont174, !dbg !95, !prof !19

mem.cont174:                                      ; preds = %cusan_warn173, %mem.cont143
  %42 = load float, ptr %cusan_rawPtr147, align 4, !dbg !95, !tbaa !33, !cusan_instrumented !14
  %43 = fpext contract float %42 to double, !dbg !95
  %44 = fmul contract double %43, 3.000000e-01, !dbg !96
  %45 = fadd contract double %39, %44, !dbg !97
  %46 = getelementptr inbounds float, ptr %4, i64 %40, !dbg !98
  %cusan_origPtrInt50 = ptrtoint ptr %4 to i64, !dbg !99
  %cusan_gepPtrInt51 = ptrtoint ptr %46 to i64, !dbg !99
  %cusan_isLocalShifted52 = lshr i64 %cusan_origPtrInt50, 48, !dbg !99
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !99
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !99
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !99
  %cusan_tagPart56 = lshr i64 %cusan_origPtrInt50, %cusan_dynOff55, !dbg !99
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !99
  %cusan_shiftBaseSize58 = add i64 %cusan_tag57, 3, !dbg !99
  %cusan_leastBits59 = xor i64 %cusan_origPtrInt50, %cusan_gepPtrInt51, !dbg !99
  %cusan_isInvalid60 = lshr i64 %cusan_leastBits59, %cusan_shiftBaseSize58, !dbg !99
  %cusan_isInvalidCmp61 = icmp ugt i64 %cusan_isInvalid60, 0, !dbg !99
  %cusan_isInvalidZExt62 = zext i1 %cusan_isInvalidCmp61 to i64, !dbg !99
  %cusan_isInvalidShifted63 = shl i64 %cusan_isInvalidZExt62, 63, !dbg !99
  %cusan_newGEPInt64 = or i64 %cusan_gepPtrInt51, %cusan_isInvalidShifted63, !dbg !99
  %cusan_newGEP65 = inttoptr i64 %cusan_newGEPInt64 to ptr, !dbg !99
  %cusan_ptrInt175 = ptrtoint ptr %46 to i64, !dbg !99
  %cusan_isInvalidPtr176 = icmp uge i64 %cusan_ptrInt175, -9223372036854775808, !dbg !99
  %cusan_rawPtrInt177 = and i64 %cusan_ptrInt175, -1152640029630136321, !dbg !99
  %cusan_rawPtr178 = inttoptr i64 %cusan_rawPtrInt177 to ptr, !dbg !99
  %cusan_isLocalShifted179 = lshr i64 %cusan_ptrInt175, 48, !dbg !99
  %cusan_isLocal180 = and i64 %cusan_isLocalShifted179, 1, !dbg !99
  %cusan_dynOff181 = mul i64 %cusan_isLocal180, 8, !dbg !99
  %cusan_dynOff182 = add i64 %cusan_dynOff181, 41, !dbg !99
  %cusan_ptrEpoch183 = lshr i64 %cusan_ptrInt175, 54, !dbg !99
  %cusan_ptrEpochCast184 = trunc i64 %cusan_ptrEpoch183 to i8, !dbg !99
  %cusan_isEpochInvalid185 = icmp ugt i8 %cusan_ptrEpochCast184, %cusan_epochRem, !dbg !99
  %cusan_isLocali1186 = trunc i64 %cusan_isLocal180 to i1, !dbg !99
  %cusan_isEpochInvalidOrPtr187 = and i1 %cusan_isEpochInvalid185, %cusan_isLocali1186, !dbg !99
  %cusan_tagPart188 = lshr i64 %cusan_ptrInt175, %cusan_dynOff182, !dbg !99
  %cusan_tag189 = and i64 %cusan_tagPart188, 63, !dbg !99
  %cusan_alignMask190 = shl i64 8, %cusan_tag189, !dbg !99
  %cusan_alignMask191 = sub i64 %cusan_alignMask190, 1, !dbg !99
  %cusan_alignMask192 = xor i64 %cusan_alignMask191, -1, !dbg !99
  %cusan_alignedPtrInt193 = and i64 %cusan_rawPtrInt177, %cusan_alignMask192, !dbg !99
  %cusan_alignedPtr194 = inttoptr i64 %cusan_alignedPtrInt193 to ptr, !dbg !99
  %cusan_exactSize195 = load i64, ptr %cusan_alignedPtr194, align 8, !dbg !99
  %cusan_bound196 = add i64 %cusan_rawPtrInt177, 4, !dbg !99
  %cusan_sizeBound197 = add i64 %cusan_alignedPtrInt193, %cusan_exactSize195, !dbg !99
  %cusan_isInvalid198 = icmp ugt i64 %cusan_bound196, %cusan_sizeBound197, !dbg !99
  %cusan_accessOff199 = sub i64 %cusan_rawPtrInt177, %cusan_alignedPtrInt193, !dbg !99
  %cusan_isInvalidLeft200 = icmp slt i64 %cusan_accessOff199, 8, !dbg !99
  %cusan_isInvalid201 = or i1 %cusan_isInvalid198, %cusan_isInvalidLeft200, !dbg !99
  %cusan_isInvalidFinal202 = or i1 %cusan_isInvalid201, %cusan_isInvalidPtr176, !dbg !99
  %cusan_isInvalidOrEpoch203 = or i1 %cusan_isInvalidFinal202, %cusan_isEpochInvalidOrPtr187, !dbg !99
  br i1 %cusan_isInvalidOrEpoch203, label %cusan_warn204, label %mem.cont205, !dbg !99, !prof !19

mem.cont205:                                      ; preds = %cusan_warn204, %mem.cont174
  %47 = load float, ptr %cusan_rawPtr178, align 4, !dbg !99, !tbaa !33, !cusan_instrumented !14
  %48 = fpext contract float %47 to double, !dbg !99
  %49 = fadd contract double %45, %48, !dbg !99
  %50 = fptrunc contract double %49 to float, !dbg !99
  %cusan_ptrInt206 = ptrtoint ptr %cusan_newGEP65 to i64, !dbg !99
  %cusan_isInvalidPtr207 = icmp uge i64 %cusan_ptrInt206, -9223372036854775808, !dbg !99
  %cusan_rawPtrInt208 = and i64 %cusan_ptrInt206, -1152640029630136321, !dbg !99
  %cusan_rawPtr209 = inttoptr i64 %cusan_rawPtrInt208 to ptr, !dbg !99
  %cusan_isLocalShifted210 = lshr i64 %cusan_ptrInt206, 48, !dbg !99
  %cusan_isLocal211 = and i64 %cusan_isLocalShifted210, 1, !dbg !99
  %cusan_dynOff212 = mul i64 %cusan_isLocal211, 8, !dbg !99
  %cusan_dynOff213 = add i64 %cusan_dynOff212, 41, !dbg !99
  %cusan_ptrEpoch214 = lshr i64 %cusan_ptrInt206, 54, !dbg !99
  %cusan_ptrEpochCast215 = trunc i64 %cusan_ptrEpoch214 to i8, !dbg !99
  %cusan_isEpochInvalid216 = icmp ugt i8 %cusan_ptrEpochCast215, %cusan_epochRem, !dbg !99
  %cusan_isLocali1217 = trunc i64 %cusan_isLocal211 to i1, !dbg !99
  %cusan_isEpochInvalidOrPtr218 = and i1 %cusan_isEpochInvalid216, %cusan_isLocali1217, !dbg !99
  %cusan_tagPart219 = lshr i64 %cusan_ptrInt206, %cusan_dynOff213, !dbg !99
  %cusan_tag220 = and i64 %cusan_tagPart219, 63, !dbg !99
  %cusan_alignMask221 = shl i64 8, %cusan_tag220, !dbg !99
  %cusan_alignMask222 = sub i64 %cusan_alignMask221, 1, !dbg !99
  %cusan_alignMask223 = xor i64 %cusan_alignMask222, -1, !dbg !99
  %cusan_alignedPtrInt224 = and i64 %cusan_rawPtrInt208, %cusan_alignMask223, !dbg !99
  %cusan_alignedPtr225 = inttoptr i64 %cusan_alignedPtrInt224 to ptr, !dbg !99
  %cusan_exactSize226 = load i64, ptr %cusan_alignedPtr225, align 8, !dbg !99
  %cusan_bound227 = add i64 %cusan_rawPtrInt208, 4, !dbg !99
  %cusan_sizeBound228 = add i64 %cusan_alignedPtrInt224, %cusan_exactSize226, !dbg !99
  %cusan_isInvalid229 = icmp ugt i64 %cusan_bound227, %cusan_sizeBound228, !dbg !99
  %cusan_accessOff230 = sub i64 %cusan_rawPtrInt208, %cusan_alignedPtrInt224, !dbg !99
  %cusan_isInvalidLeft231 = icmp slt i64 %cusan_accessOff230, 8, !dbg !99
  %cusan_isInvalid232 = or i1 %cusan_isInvalid229, %cusan_isInvalidLeft231, !dbg !99
  %cusan_isInvalidFinal233 = or i1 %cusan_isInvalid232, %cusan_isInvalidPtr207, !dbg !99
  %cusan_isInvalidOrEpoch234 = or i1 %cusan_isInvalidFinal233, %cusan_isEpochInvalidOrPtr218, !dbg !99
  br i1 %cusan_isInvalidOrEpoch234, label %cusan_warn235, label %mem.cont236, !dbg !99, !prof !19

mem.cont236:                                      ; preds = %cusan_warn235, %mem.cont205
  store float %50, ptr %cusan_rawPtr209, align 4, !dbg !99, !tbaa !33, !cusan_instrumented !14
  %cusan_ptrInt237 = ptrtoint ptr %30 to i64, !dbg !100
  %cusan_isInvalidPtr238 = icmp uge i64 %cusan_ptrInt237, -9223372036854775808, !dbg !100
  %cusan_rawPtrInt239 = and i64 %cusan_ptrInt237, -1152640029630136321, !dbg !100
  %cusan_rawPtr240 = inttoptr i64 %cusan_rawPtrInt239 to ptr, !dbg !100
  %cusan_isLocalShifted241 = lshr i64 %cusan_ptrInt237, 48, !dbg !100
  %cusan_isLocal242 = and i64 %cusan_isLocalShifted241, 1, !dbg !100
  %cusan_dynOff243 = mul i64 %cusan_isLocal242, 8, !dbg !100
  %cusan_dynOff244 = add i64 %cusan_dynOff243, 41, !dbg !100
  %cusan_ptrEpoch245 = lshr i64 %cusan_ptrInt237, 54, !dbg !100
  %cusan_ptrEpochCast246 = trunc i64 %cusan_ptrEpoch245 to i8, !dbg !100
  %cusan_isEpochInvalid247 = icmp ugt i8 %cusan_ptrEpochCast246, %cusan_epochRem, !dbg !100
  %cusan_isLocali1248 = trunc i64 %cusan_isLocal242 to i1, !dbg !100
  %cusan_isEpochInvalidOrPtr249 = and i1 %cusan_isEpochInvalid247, %cusan_isLocali1248, !dbg !100
  %cusan_tagPart250 = lshr i64 %cusan_ptrInt237, %cusan_dynOff244, !dbg !100
  %cusan_tag251 = and i64 %cusan_tagPart250, 63, !dbg !100
  %cusan_alignMask252 = shl i64 8, %cusan_tag251, !dbg !100
  %cusan_alignMask253 = sub i64 %cusan_alignMask252, 1, !dbg !100
  %cusan_alignMask254 = xor i64 %cusan_alignMask253, -1, !dbg !100
  %cusan_alignedPtrInt255 = and i64 %cusan_rawPtrInt239, %cusan_alignMask254, !dbg !100
  %cusan_alignedPtr256 = inttoptr i64 %cusan_alignedPtrInt255 to ptr, !dbg !100
  %cusan_exactSize257 = load i64, ptr %cusan_alignedPtr256, align 8, !dbg !100
  %cusan_bound258 = add i64 %cusan_rawPtrInt239, 4, !dbg !100
  %cusan_sizeBound259 = add i64 %cusan_alignedPtrInt255, %cusan_exactSize257, !dbg !100
  %cusan_isInvalid260 = icmp ugt i64 %cusan_bound258, %cusan_sizeBound259, !dbg !100
  %cusan_accessOff261 = sub i64 %cusan_rawPtrInt239, %cusan_alignedPtrInt255, !dbg !100
  %cusan_isInvalidLeft262 = icmp slt i64 %cusan_accessOff261, 8, !dbg !100
  %cusan_isInvalid263 = or i1 %cusan_isInvalid260, %cusan_isInvalidLeft262, !dbg !100
  %cusan_isInvalidFinal264 = or i1 %cusan_isInvalid263, %cusan_isInvalidPtr238, !dbg !100
  %cusan_isInvalidOrEpoch265 = or i1 %cusan_isInvalidFinal264, %cusan_isEpochInvalidOrPtr249, !dbg !100
  br i1 %cusan_isInvalidOrEpoch265, label %cusan_warn266, label %mem.cont267, !dbg !100, !prof !19

mem.cont267:                                      ; preds = %cusan_warn266, %mem.cont236
  %51 = load float, ptr %cusan_rawPtr240, align 4, !dbg !100, !tbaa !33, !cusan_instrumented !14
  %52 = fpext contract float %51 to double, !dbg !100
  %53 = fmul contract double %52, 3.000000e-01, !dbg !101
  %cusan_ptrInt268 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !102
  %cusan_isInvalidPtr269 = icmp uge i64 %cusan_ptrInt268, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt270 = and i64 %cusan_ptrInt268, -1152640029630136321, !dbg !102
  %cusan_rawPtr271 = inttoptr i64 %cusan_rawPtrInt270 to ptr, !dbg !102
  %cusan_isLocalShifted272 = lshr i64 %cusan_ptrInt268, 48, !dbg !102
  %cusan_isLocal273 = and i64 %cusan_isLocalShifted272, 1, !dbg !102
  %cusan_dynOff274 = mul i64 %cusan_isLocal273, 8, !dbg !102
  %cusan_dynOff275 = add i64 %cusan_dynOff274, 41, !dbg !102
  %cusan_ptrEpoch276 = lshr i64 %cusan_ptrInt268, 54, !dbg !102
  %cusan_ptrEpochCast277 = trunc i64 %cusan_ptrEpoch276 to i8, !dbg !102
  %cusan_isEpochInvalid278 = icmp ugt i8 %cusan_ptrEpochCast277, %cusan_epochRem, !dbg !102
  %cusan_isLocali1279 = trunc i64 %cusan_isLocal273 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr280 = and i1 %cusan_isEpochInvalid278, %cusan_isLocali1279, !dbg !102
  %cusan_tagPart281 = lshr i64 %cusan_ptrInt268, %cusan_dynOff275, !dbg !102
  %cusan_tag282 = and i64 %cusan_tagPart281, 63, !dbg !102
  %cusan_alignMask283 = shl i64 8, %cusan_tag282, !dbg !102
  %cusan_alignMask284 = sub i64 %cusan_alignMask283, 1, !dbg !102
  %cusan_alignMask285 = xor i64 %cusan_alignMask284, -1, !dbg !102
  %cusan_alignedPtrInt286 = and i64 %cusan_rawPtrInt270, %cusan_alignMask285, !dbg !102
  %cusan_alignedPtr287 = inttoptr i64 %cusan_alignedPtrInt286 to ptr, !dbg !102
  %cusan_exactSize288 = load i64, ptr %cusan_alignedPtr287, align 8, !dbg !102
  %cusan_bound289 = add i64 %cusan_rawPtrInt270, 4, !dbg !102
  %cusan_sizeBound290 = add i64 %cusan_alignedPtrInt286, %cusan_exactSize288, !dbg !102
  %cusan_isInvalid291 = icmp ugt i64 %cusan_bound289, %cusan_sizeBound290, !dbg !102
  %cusan_accessOff292 = sub i64 %cusan_rawPtrInt270, %cusan_alignedPtrInt286, !dbg !102
  %cusan_isInvalidLeft293 = icmp slt i64 %cusan_accessOff292, 8, !dbg !102
  %cusan_isInvalid294 = or i1 %cusan_isInvalid291, %cusan_isInvalidLeft293, !dbg !102
  %cusan_isInvalidFinal295 = or i1 %cusan_isInvalid294, %cusan_isInvalidPtr269, !dbg !102
  %cusan_isInvalidOrEpoch296 = or i1 %cusan_isInvalidFinal295, %cusan_isEpochInvalidOrPtr280, !dbg !102
  br i1 %cusan_isInvalidOrEpoch296, label %cusan_warn297, label %mem.cont298, !dbg !102, !prof !19

mem.cont298:                                      ; preds = %cusan_warn297, %mem.cont267
  %54 = load float, ptr %cusan_rawPtr271, align 4, !dbg !102, !tbaa !33, !cusan_instrumented !14
  %55 = fpext contract float %54 to double, !dbg !102
  %56 = fmul contract double %53, %55, !dbg !103
  %cusan_ptrInt299 = ptrtoint ptr %41 to i64, !dbg !104
  %cusan_isInvalidPtr300 = icmp uge i64 %cusan_ptrInt299, -9223372036854775808, !dbg !104
  %cusan_rawPtrInt301 = and i64 %cusan_ptrInt299, -1152640029630136321, !dbg !104
  %cusan_rawPtr302 = inttoptr i64 %cusan_rawPtrInt301 to ptr, !dbg !104
  %cusan_isLocalShifted303 = lshr i64 %cusan_ptrInt299, 48, !dbg !104
  %cusan_isLocal304 = and i64 %cusan_isLocalShifted303, 1, !dbg !104
  %cusan_dynOff305 = mul i64 %cusan_isLocal304, 8, !dbg !104
  %cusan_dynOff306 = add i64 %cusan_dynOff305, 41, !dbg !104
  %cusan_ptrEpoch307 = lshr i64 %cusan_ptrInt299, 54, !dbg !104
  %cusan_ptrEpochCast308 = trunc i64 %cusan_ptrEpoch307 to i8, !dbg !104
  %cusan_isEpochInvalid309 = icmp ugt i8 %cusan_ptrEpochCast308, %cusan_epochRem, !dbg !104
  %cusan_isLocali1310 = trunc i64 %cusan_isLocal304 to i1, !dbg !104
  %cusan_isEpochInvalidOrPtr311 = and i1 %cusan_isEpochInvalid309, %cusan_isLocali1310, !dbg !104
  %cusan_tagPart312 = lshr i64 %cusan_ptrInt299, %cusan_dynOff306, !dbg !104
  %cusan_tag313 = and i64 %cusan_tagPart312, 63, !dbg !104
  %cusan_alignMask314 = shl i64 8, %cusan_tag313, !dbg !104
  %cusan_alignMask315 = sub i64 %cusan_alignMask314, 1, !dbg !104
  %cusan_alignMask316 = xor i64 %cusan_alignMask315, -1, !dbg !104
  %cusan_alignedPtrInt317 = and i64 %cusan_rawPtrInt301, %cusan_alignMask316, !dbg !104
  %cusan_alignedPtr318 = inttoptr i64 %cusan_alignedPtrInt317 to ptr, !dbg !104
  %cusan_exactSize319 = load i64, ptr %cusan_alignedPtr318, align 8, !dbg !104
  %cusan_bound320 = add i64 %cusan_rawPtrInt301, 4, !dbg !104
  %cusan_sizeBound321 = add i64 %cusan_alignedPtrInt317, %cusan_exactSize319, !dbg !104
  %cusan_isInvalid322 = icmp ugt i64 %cusan_bound320, %cusan_sizeBound321, !dbg !104
  %cusan_accessOff323 = sub i64 %cusan_rawPtrInt301, %cusan_alignedPtrInt317, !dbg !104
  %cusan_isInvalidLeft324 = icmp slt i64 %cusan_accessOff323, 8, !dbg !104
  %cusan_isInvalid325 = or i1 %cusan_isInvalid322, %cusan_isInvalidLeft324, !dbg !104
  %cusan_isInvalidFinal326 = or i1 %cusan_isInvalid325, %cusan_isInvalidPtr300, !dbg !104
  %cusan_isInvalidOrEpoch327 = or i1 %cusan_isInvalidFinal326, %cusan_isEpochInvalidOrPtr311, !dbg !104
  br i1 %cusan_isInvalidOrEpoch327, label %cusan_warn328, label %mem.cont329, !dbg !104, !prof !19

mem.cont329:                                      ; preds = %cusan_warn328, %mem.cont298
  %57 = load float, ptr %cusan_rawPtr302, align 4, !dbg !104, !tbaa !33, !cusan_instrumented !14
  %58 = fpext contract float %57 to double, !dbg !104
  %59 = fmul contract double %58, 3.000000e-01, !dbg !105
  %60 = fadd contract double %56, %59, !dbg !106
  %61 = fptrunc contract double %60 to float, !dbg !107
  %cusan_ptrInt330 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !108
  %cusan_isInvalidPtr331 = icmp uge i64 %cusan_ptrInt330, -9223372036854775808, !dbg !108
  %cusan_rawPtrInt332 = and i64 %cusan_ptrInt330, -1152640029630136321, !dbg !108
  %cusan_rawPtr333 = inttoptr i64 %cusan_rawPtrInt332 to ptr, !dbg !108
  %cusan_isLocalShifted334 = lshr i64 %cusan_ptrInt330, 48, !dbg !108
  %cusan_isLocal335 = and i64 %cusan_isLocalShifted334, 1, !dbg !108
  %cusan_dynOff336 = mul i64 %cusan_isLocal335, 8, !dbg !108
  %cusan_dynOff337 = add i64 %cusan_dynOff336, 41, !dbg !108
  %cusan_ptrEpoch338 = lshr i64 %cusan_ptrInt330, 54, !dbg !108
  %cusan_ptrEpochCast339 = trunc i64 %cusan_ptrEpoch338 to i8, !dbg !108
  %cusan_isEpochInvalid340 = icmp ugt i8 %cusan_ptrEpochCast339, %cusan_epochRem, !dbg !108
  %cusan_isLocali1341 = trunc i64 %cusan_isLocal335 to i1, !dbg !108
  %cusan_isEpochInvalidOrPtr342 = and i1 %cusan_isEpochInvalid340, %cusan_isLocali1341, !dbg !108
  %cusan_tagPart343 = lshr i64 %cusan_ptrInt330, %cusan_dynOff337, !dbg !108
  %cusan_tag344 = and i64 %cusan_tagPart343, 63, !dbg !108
  %cusan_alignMask345 = shl i64 8, %cusan_tag344, !dbg !108
  %cusan_alignMask346 = sub i64 %cusan_alignMask345, 1, !dbg !108
  %cusan_alignMask347 = xor i64 %cusan_alignMask346, -1, !dbg !108
  %cusan_alignedPtrInt348 = and i64 %cusan_rawPtrInt332, %cusan_alignMask347, !dbg !108
  %cusan_alignedPtr349 = inttoptr i64 %cusan_alignedPtrInt348 to ptr, !dbg !108
  %cusan_exactSize350 = load i64, ptr %cusan_alignedPtr349, align 8, !dbg !108
  %cusan_bound351 = add i64 %cusan_rawPtrInt332, 4, !dbg !108
  %cusan_sizeBound352 = add i64 %cusan_alignedPtrInt348, %cusan_exactSize350, !dbg !108
  %cusan_isInvalid353 = icmp ugt i64 %cusan_bound351, %cusan_sizeBound352, !dbg !108
  %cusan_accessOff354 = sub i64 %cusan_rawPtrInt332, %cusan_alignedPtrInt348, !dbg !108
  %cusan_isInvalidLeft355 = icmp slt i64 %cusan_accessOff354, 8, !dbg !108
  %cusan_isInvalid356 = or i1 %cusan_isInvalid353, %cusan_isInvalidLeft355, !dbg !108
  %cusan_isInvalidFinal357 = or i1 %cusan_isInvalid356, %cusan_isInvalidPtr331, !dbg !108
  %cusan_isInvalidOrEpoch358 = or i1 %cusan_isInvalidFinal357, %cusan_isEpochInvalidOrPtr342, !dbg !108
  br i1 %cusan_isInvalidOrEpoch358, label %cusan_warn359, label %mem.cont360, !dbg !108, !prof !19

mem.cont360:                                      ; preds = %cusan_warn359, %mem.cont329
  store float %61, ptr %cusan_rawPtr333, align 4, !dbg !108, !tbaa !33, !cusan_instrumented !14
  tail call void @llvm.nvvm.barrier0(), !dbg !109
  %62 = or i32 %21, %19, !dbg !110
  %63 = icmp eq i32 %62, 0, !dbg !110
  br i1 %63, label %64, label %86, !dbg !110

64:                                               ; preds = %mem.cont360
  %cusan_ptrInt361 = ptrtoint ptr %30 to i64, !dbg !111
  %cusan_isInvalidPtr362 = icmp uge i64 %cusan_ptrInt361, -9223372036854775808, !dbg !111
  %cusan_rawPtrInt363 = and i64 %cusan_ptrInt361, -1152640029630136321, !dbg !111
  %cusan_rawPtr364 = inttoptr i64 %cusan_rawPtrInt363 to ptr, !dbg !111
  %cusan_isLocalShifted365 = lshr i64 %cusan_ptrInt361, 48, !dbg !111
  %cusan_isLocal366 = and i64 %cusan_isLocalShifted365, 1, !dbg !111
  %cusan_dynOff367 = mul i64 %cusan_isLocal366, 8, !dbg !111
  %cusan_dynOff368 = add i64 %cusan_dynOff367, 41, !dbg !111
  %cusan_ptrEpoch369 = lshr i64 %cusan_ptrInt361, 54, !dbg !111
  %cusan_ptrEpochCast370 = trunc i64 %cusan_ptrEpoch369 to i8, !dbg !111
  %cusan_isEpochInvalid371 = icmp ugt i8 %cusan_ptrEpochCast370, %cusan_epochRem, !dbg !111
  %cusan_isLocali1372 = trunc i64 %cusan_isLocal366 to i1, !dbg !111
  %cusan_isEpochInvalidOrPtr373 = and i1 %cusan_isEpochInvalid371, %cusan_isLocali1372, !dbg !111
  %cusan_tagPart374 = lshr i64 %cusan_ptrInt361, %cusan_dynOff368, !dbg !111
  %cusan_tag375 = and i64 %cusan_tagPart374, 63, !dbg !111
  %cusan_alignMask376 = shl i64 8, %cusan_tag375, !dbg !111
  %cusan_alignMask377 = sub i64 %cusan_alignMask376, 1, !dbg !111
  %cusan_alignMask378 = xor i64 %cusan_alignMask377, -1, !dbg !111
  %cusan_alignedPtrInt379 = and i64 %cusan_rawPtrInt363, %cusan_alignMask378, !dbg !111
  %cusan_alignedPtr380 = inttoptr i64 %cusan_alignedPtrInt379 to ptr, !dbg !111
  %cusan_exactSize381 = load i64, ptr %cusan_alignedPtr380, align 8, !dbg !111
  %cusan_bound382 = add i64 %cusan_rawPtrInt363, 4, !dbg !111
  %cusan_sizeBound383 = add i64 %cusan_alignedPtrInt379, %cusan_exactSize381, !dbg !111
  %cusan_isInvalid384 = icmp ugt i64 %cusan_bound382, %cusan_sizeBound383, !dbg !111
  %cusan_accessOff385 = sub i64 %cusan_rawPtrInt363, %cusan_alignedPtrInt379, !dbg !111
  %cusan_isInvalidLeft386 = icmp slt i64 %cusan_accessOff385, 8, !dbg !111
  %cusan_isInvalid387 = or i1 %cusan_isInvalid384, %cusan_isInvalidLeft386, !dbg !111
  %cusan_isInvalidFinal388 = or i1 %cusan_isInvalid387, %cusan_isInvalidPtr362, !dbg !111
  %cusan_isInvalidOrEpoch389 = or i1 %cusan_isInvalidFinal388, %cusan_isEpochInvalidOrPtr373, !dbg !111
  br i1 %cusan_isInvalidOrEpoch389, label %cusan_warn390, label %mem.cont391, !dbg !111, !prof !19

mem.cont391:                                      ; preds = %cusan_warn390, %64
  %65 = load float, ptr %cusan_rawPtr364, align 4, !dbg !111, !tbaa !33, !cusan_instrumented !14
  %66 = fpext contract float %65 to double, !dbg !111
  %67 = fmul contract double %66, 3.000000e-01, !dbg !112
  %68 = getelementptr inbounds nuw float, ptr %5, i64 %29, !dbg !113
  %cusan_origPtrInt66 = ptrtoint ptr %5 to i64, !dbg !113
  %cusan_gepPtrInt67 = ptrtoint ptr %68 to i64, !dbg !113
  %cusan_isLocalShifted68 = lshr i64 %cusan_origPtrInt66, 48, !dbg !113
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !113
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !113
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !113
  %cusan_tagPart72 = lshr i64 %cusan_origPtrInt66, %cusan_dynOff71, !dbg !113
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !113
  %cusan_shiftBaseSize74 = add i64 %cusan_tag73, 3, !dbg !113
  %cusan_leastBits75 = xor i64 %cusan_origPtrInt66, %cusan_gepPtrInt67, !dbg !113
  %cusan_isInvalid76 = lshr i64 %cusan_leastBits75, %cusan_shiftBaseSize74, !dbg !113
  %cusan_isInvalidCmp77 = icmp ugt i64 %cusan_isInvalid76, 0, !dbg !113
  %cusan_isInvalidZExt78 = zext i1 %cusan_isInvalidCmp77 to i64, !dbg !113
  %cusan_isInvalidShifted79 = shl i64 %cusan_isInvalidZExt78, 63, !dbg !113
  %cusan_newGEPInt80 = or i64 %cusan_gepPtrInt67, %cusan_isInvalidShifted79, !dbg !113
  %cusan_newGEP81 = inttoptr i64 %cusan_newGEPInt80 to ptr, !dbg !113
  %cusan_ptrInt392 = ptrtoint ptr %68 to i64, !dbg !113
  %cusan_isInvalidPtr393 = icmp uge i64 %cusan_ptrInt392, -9223372036854775808, !dbg !113
  %cusan_rawPtrInt394 = and i64 %cusan_ptrInt392, -1152640029630136321, !dbg !113
  %cusan_rawPtr395 = inttoptr i64 %cusan_rawPtrInt394 to ptr, !dbg !113
  %cusan_isLocalShifted396 = lshr i64 %cusan_ptrInt392, 48, !dbg !113
  %cusan_isLocal397 = and i64 %cusan_isLocalShifted396, 1, !dbg !113
  %cusan_dynOff398 = mul i64 %cusan_isLocal397, 8, !dbg !113
  %cusan_dynOff399 = add i64 %cusan_dynOff398, 41, !dbg !113
  %cusan_ptrEpoch400 = lshr i64 %cusan_ptrInt392, 54, !dbg !113
  %cusan_ptrEpochCast401 = trunc i64 %cusan_ptrEpoch400 to i8, !dbg !113
  %cusan_isEpochInvalid402 = icmp ugt i8 %cusan_ptrEpochCast401, %cusan_epochRem, !dbg !113
  %cusan_isLocali1403 = trunc i64 %cusan_isLocal397 to i1, !dbg !113
  %cusan_isEpochInvalidOrPtr404 = and i1 %cusan_isEpochInvalid402, %cusan_isLocali1403, !dbg !113
  %cusan_tagPart405 = lshr i64 %cusan_ptrInt392, %cusan_dynOff399, !dbg !113
  %cusan_tag406 = and i64 %cusan_tagPart405, 63, !dbg !113
  %cusan_alignMask407 = shl i64 8, %cusan_tag406, !dbg !113
  %cusan_alignMask408 = sub i64 %cusan_alignMask407, 1, !dbg !113
  %cusan_alignMask409 = xor i64 %cusan_alignMask408, -1, !dbg !113
  %cusan_alignedPtrInt410 = and i64 %cusan_rawPtrInt394, %cusan_alignMask409, !dbg !113
  %cusan_alignedPtr411 = inttoptr i64 %cusan_alignedPtrInt410 to ptr, !dbg !113
  %cusan_exactSize412 = load i64, ptr %cusan_alignedPtr411, align 8, !dbg !113
  %cusan_bound413 = add i64 %cusan_rawPtrInt394, 4, !dbg !113
  %cusan_sizeBound414 = add i64 %cusan_alignedPtrInt410, %cusan_exactSize412, !dbg !113
  %cusan_isInvalid415 = icmp ugt i64 %cusan_bound413, %cusan_sizeBound414, !dbg !113
  %cusan_accessOff416 = sub i64 %cusan_rawPtrInt394, %cusan_alignedPtrInt410, !dbg !113
  %cusan_isInvalidLeft417 = icmp slt i64 %cusan_accessOff416, 8, !dbg !113
  %cusan_isInvalid418 = or i1 %cusan_isInvalid415, %cusan_isInvalidLeft417, !dbg !113
  %cusan_isInvalidFinal419 = or i1 %cusan_isInvalid418, %cusan_isInvalidPtr393, !dbg !113
  %cusan_isInvalidOrEpoch420 = or i1 %cusan_isInvalidFinal419, %cusan_isEpochInvalidOrPtr404, !dbg !113
  br i1 %cusan_isInvalidOrEpoch420, label %cusan_warn421, label %mem.cont422, !dbg !113, !prof !19

mem.cont422:                                      ; preds = %cusan_warn421, %mem.cont391
  %69 = load float, ptr %cusan_rawPtr395, align 4, !dbg !113, !tbaa !33, !cusan_instrumented !14
  %70 = fpext contract float %69 to double, !dbg !113
  %71 = fmul contract double %70, 3.000000e-01, !dbg !114
  %72 = fadd contract double %67, %71, !dbg !115
  %73 = getelementptr inbounds nuw float, ptr %4, i64 %29, !dbg !116
  %cusan_origPtrInt82 = ptrtoint ptr %4 to i64, !dbg !117
  %cusan_gepPtrInt83 = ptrtoint ptr %73 to i64, !dbg !117
  %cusan_isLocalShifted84 = lshr i64 %cusan_origPtrInt82, 48, !dbg !117
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !117
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !117
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !117
  %cusan_tagPart88 = lshr i64 %cusan_origPtrInt82, %cusan_dynOff87, !dbg !117
  %cusan_tag89 = and i64 %cusan_tagPart88, 63, !dbg !117
  %cusan_shiftBaseSize90 = add i64 %cusan_tag89, 3, !dbg !117
  %cusan_leastBits91 = xor i64 %cusan_origPtrInt82, %cusan_gepPtrInt83, !dbg !117
  %cusan_isInvalid92 = lshr i64 %cusan_leastBits91, %cusan_shiftBaseSize90, !dbg !117
  %cusan_isInvalidCmp93 = icmp ugt i64 %cusan_isInvalid92, 0, !dbg !117
  %cusan_isInvalidZExt94 = zext i1 %cusan_isInvalidCmp93 to i64, !dbg !117
  %cusan_isInvalidShifted95 = shl i64 %cusan_isInvalidZExt94, 63, !dbg !117
  %cusan_newGEPInt96 = or i64 %cusan_gepPtrInt83, %cusan_isInvalidShifted95, !dbg !117
  %cusan_newGEP97 = inttoptr i64 %cusan_newGEPInt96 to ptr, !dbg !117
  %cusan_ptrInt423 = ptrtoint ptr %73 to i64, !dbg !117
  %cusan_isInvalidPtr424 = icmp uge i64 %cusan_ptrInt423, -9223372036854775808, !dbg !117
  %cusan_rawPtrInt425 = and i64 %cusan_ptrInt423, -1152640029630136321, !dbg !117
  %cusan_rawPtr426 = inttoptr i64 %cusan_rawPtrInt425 to ptr, !dbg !117
  %cusan_isLocalShifted427 = lshr i64 %cusan_ptrInt423, 48, !dbg !117
  %cusan_isLocal428 = and i64 %cusan_isLocalShifted427, 1, !dbg !117
  %cusan_dynOff429 = mul i64 %cusan_isLocal428, 8, !dbg !117
  %cusan_dynOff430 = add i64 %cusan_dynOff429, 41, !dbg !117
  %cusan_ptrEpoch431 = lshr i64 %cusan_ptrInt423, 54, !dbg !117
  %cusan_ptrEpochCast432 = trunc i64 %cusan_ptrEpoch431 to i8, !dbg !117
  %cusan_isEpochInvalid433 = icmp ugt i8 %cusan_ptrEpochCast432, %cusan_epochRem, !dbg !117
  %cusan_isLocali1434 = trunc i64 %cusan_isLocal428 to i1, !dbg !117
  %cusan_isEpochInvalidOrPtr435 = and i1 %cusan_isEpochInvalid433, %cusan_isLocali1434, !dbg !117
  %cusan_tagPart436 = lshr i64 %cusan_ptrInt423, %cusan_dynOff430, !dbg !117
  %cusan_tag437 = and i64 %cusan_tagPart436, 63, !dbg !117
  %cusan_alignMask438 = shl i64 8, %cusan_tag437, !dbg !117
  %cusan_alignMask439 = sub i64 %cusan_alignMask438, 1, !dbg !117
  %cusan_alignMask440 = xor i64 %cusan_alignMask439, -1, !dbg !117
  %cusan_alignedPtrInt441 = and i64 %cusan_rawPtrInt425, %cusan_alignMask440, !dbg !117
  %cusan_alignedPtr442 = inttoptr i64 %cusan_alignedPtrInt441 to ptr, !dbg !117
  %cusan_exactSize443 = load i64, ptr %cusan_alignedPtr442, align 8, !dbg !117
  %cusan_bound444 = add i64 %cusan_rawPtrInt425, 4, !dbg !117
  %cusan_sizeBound445 = add i64 %cusan_alignedPtrInt441, %cusan_exactSize443, !dbg !117
  %cusan_isInvalid446 = icmp ugt i64 %cusan_bound444, %cusan_sizeBound445, !dbg !117
  %cusan_accessOff447 = sub i64 %cusan_rawPtrInt425, %cusan_alignedPtrInt441, !dbg !117
  %cusan_isInvalidLeft448 = icmp slt i64 %cusan_accessOff447, 8, !dbg !117
  %cusan_isInvalid449 = or i1 %cusan_isInvalid446, %cusan_isInvalidLeft448, !dbg !117
  %cusan_isInvalidFinal450 = or i1 %cusan_isInvalid449, %cusan_isInvalidPtr424, !dbg !117
  %cusan_isInvalidOrEpoch451 = or i1 %cusan_isInvalidFinal450, %cusan_isEpochInvalidOrPtr435, !dbg !117
  br i1 %cusan_isInvalidOrEpoch451, label %cusan_warn452, label %mem.cont453, !dbg !117, !prof !19

mem.cont453:                                      ; preds = %cusan_warn452, %mem.cont422
  %74 = load float, ptr %cusan_rawPtr426, align 4, !dbg !117, !tbaa !33, !cusan_instrumented !14
  %75 = fpext contract float %74 to double, !dbg !117
  %76 = fadd contract double %72, %75, !dbg !117
  %77 = fptrunc contract double %76 to float, !dbg !117
  %cusan_ptrInt454 = ptrtoint ptr %cusan_newGEP97 to i64, !dbg !117
  %cusan_isInvalidPtr455 = icmp uge i64 %cusan_ptrInt454, -9223372036854775808, !dbg !117
  %cusan_rawPtrInt456 = and i64 %cusan_ptrInt454, -1152640029630136321, !dbg !117
  %cusan_rawPtr457 = inttoptr i64 %cusan_rawPtrInt456 to ptr, !dbg !117
  %cusan_isLocalShifted458 = lshr i64 %cusan_ptrInt454, 48, !dbg !117
  %cusan_isLocal459 = and i64 %cusan_isLocalShifted458, 1, !dbg !117
  %cusan_dynOff460 = mul i64 %cusan_isLocal459, 8, !dbg !117
  %cusan_dynOff461 = add i64 %cusan_dynOff460, 41, !dbg !117
  %cusan_ptrEpoch462 = lshr i64 %cusan_ptrInt454, 54, !dbg !117
  %cusan_ptrEpochCast463 = trunc i64 %cusan_ptrEpoch462 to i8, !dbg !117
  %cusan_isEpochInvalid464 = icmp ugt i8 %cusan_ptrEpochCast463, %cusan_epochRem, !dbg !117
  %cusan_isLocali1465 = trunc i64 %cusan_isLocal459 to i1, !dbg !117
  %cusan_isEpochInvalidOrPtr466 = and i1 %cusan_isEpochInvalid464, %cusan_isLocali1465, !dbg !117
  %cusan_tagPart467 = lshr i64 %cusan_ptrInt454, %cusan_dynOff461, !dbg !117
  %cusan_tag468 = and i64 %cusan_tagPart467, 63, !dbg !117
  %cusan_alignMask469 = shl i64 8, %cusan_tag468, !dbg !117
  %cusan_alignMask470 = sub i64 %cusan_alignMask469, 1, !dbg !117
  %cusan_alignMask471 = xor i64 %cusan_alignMask470, -1, !dbg !117
  %cusan_alignedPtrInt472 = and i64 %cusan_rawPtrInt456, %cusan_alignMask471, !dbg !117
  %cusan_alignedPtr473 = inttoptr i64 %cusan_alignedPtrInt472 to ptr, !dbg !117
  %cusan_exactSize474 = load i64, ptr %cusan_alignedPtr473, align 8, !dbg !117
  %cusan_bound475 = add i64 %cusan_rawPtrInt456, 4, !dbg !117
  %cusan_sizeBound476 = add i64 %cusan_alignedPtrInt472, %cusan_exactSize474, !dbg !117
  %cusan_isInvalid477 = icmp ugt i64 %cusan_bound475, %cusan_sizeBound476, !dbg !117
  %cusan_accessOff478 = sub i64 %cusan_rawPtrInt456, %cusan_alignedPtrInt472, !dbg !117
  %cusan_isInvalidLeft479 = icmp slt i64 %cusan_accessOff478, 8, !dbg !117
  %cusan_isInvalid480 = or i1 %cusan_isInvalid477, %cusan_isInvalidLeft479, !dbg !117
  %cusan_isInvalidFinal481 = or i1 %cusan_isInvalid480, %cusan_isInvalidPtr455, !dbg !117
  %cusan_isInvalidOrEpoch482 = or i1 %cusan_isInvalidFinal481, %cusan_isEpochInvalidOrPtr466, !dbg !117
  br i1 %cusan_isInvalidOrEpoch482, label %cusan_warn483, label %mem.cont484, !dbg !117, !prof !19

mem.cont484:                                      ; preds = %cusan_warn483, %mem.cont453
  store float %77, ptr %cusan_rawPtr457, align 4, !dbg !117, !tbaa !33, !cusan_instrumented !14
  %cusan_ptrInt485 = ptrtoint ptr %cusan_newGEP to i64, !dbg !118
  %cusan_isInvalidPtr486 = icmp uge i64 %cusan_ptrInt485, -9223372036854775808, !dbg !118
  %cusan_rawPtrInt487 = and i64 %cusan_ptrInt485, -1152640029630136321, !dbg !118
  %cusan_rawPtr488 = inttoptr i64 %cusan_rawPtrInt487 to ptr, !dbg !118
  %cusan_isLocalShifted489 = lshr i64 %cusan_ptrInt485, 48, !dbg !118
  %cusan_isLocal490 = and i64 %cusan_isLocalShifted489, 1, !dbg !118
  %cusan_dynOff491 = mul i64 %cusan_isLocal490, 8, !dbg !118
  %cusan_dynOff492 = add i64 %cusan_dynOff491, 41, !dbg !118
  %cusan_ptrEpoch493 = lshr i64 %cusan_ptrInt485, 54, !dbg !118
  %cusan_ptrEpochCast494 = trunc i64 %cusan_ptrEpoch493 to i8, !dbg !118
  %cusan_isEpochInvalid495 = icmp ugt i8 %cusan_ptrEpochCast494, %cusan_epochRem, !dbg !118
  %cusan_isLocali1496 = trunc i64 %cusan_isLocal490 to i1, !dbg !118
  %cusan_isEpochInvalidOrPtr497 = and i1 %cusan_isEpochInvalid495, %cusan_isLocali1496, !dbg !118
  %cusan_tagPart498 = lshr i64 %cusan_ptrInt485, %cusan_dynOff492, !dbg !118
  %cusan_tag499 = and i64 %cusan_tagPart498, 63, !dbg !118
  %cusan_alignMask500 = shl i64 8, %cusan_tag499, !dbg !118
  %cusan_alignMask501 = sub i64 %cusan_alignMask500, 1, !dbg !118
  %cusan_alignMask502 = xor i64 %cusan_alignMask501, -1, !dbg !118
  %cusan_alignedPtrInt503 = and i64 %cusan_rawPtrInt487, %cusan_alignMask502, !dbg !118
  %cusan_alignedPtr504 = inttoptr i64 %cusan_alignedPtrInt503 to ptr, !dbg !118
  %cusan_exactSize505 = load i64, ptr %cusan_alignedPtr504, align 8, !dbg !118
  %cusan_bound506 = add i64 %cusan_rawPtrInt487, 4, !dbg !118
  %cusan_sizeBound507 = add i64 %cusan_alignedPtrInt503, %cusan_exactSize505, !dbg !118
  %cusan_isInvalid508 = icmp ugt i64 %cusan_bound506, %cusan_sizeBound507, !dbg !118
  %cusan_accessOff509 = sub i64 %cusan_rawPtrInt487, %cusan_alignedPtrInt503, !dbg !118
  %cusan_isInvalidLeft510 = icmp slt i64 %cusan_accessOff509, 8, !dbg !118
  %cusan_isInvalid511 = or i1 %cusan_isInvalid508, %cusan_isInvalidLeft510, !dbg !118
  %cusan_isInvalidFinal512 = or i1 %cusan_isInvalid511, %cusan_isInvalidPtr486, !dbg !118
  %cusan_isInvalidOrEpoch513 = or i1 %cusan_isInvalidFinal512, %cusan_isEpochInvalidOrPtr497, !dbg !118
  br i1 %cusan_isInvalidOrEpoch513, label %cusan_warn514, label %mem.cont515, !dbg !118, !prof !19

mem.cont515:                                      ; preds = %cusan_warn514, %mem.cont484
  %78 = load float, ptr %cusan_rawPtr488, align 4, !dbg !118, !tbaa !33, !cusan_instrumented !14
  %79 = fpext contract float %78 to double, !dbg !118
  %80 = fmul contract double %79, 3.000000e-01, !dbg !119
  %cusan_ptrInt516 = ptrtoint ptr %68 to i64, !dbg !120
  %cusan_isInvalidPtr517 = icmp uge i64 %cusan_ptrInt516, -9223372036854775808, !dbg !120
  %cusan_rawPtrInt518 = and i64 %cusan_ptrInt516, -1152640029630136321, !dbg !120
  %cusan_rawPtr519 = inttoptr i64 %cusan_rawPtrInt518 to ptr, !dbg !120
  %cusan_isLocalShifted520 = lshr i64 %cusan_ptrInt516, 48, !dbg !120
  %cusan_isLocal521 = and i64 %cusan_isLocalShifted520, 1, !dbg !120
  %cusan_dynOff522 = mul i64 %cusan_isLocal521, 8, !dbg !120
  %cusan_dynOff523 = add i64 %cusan_dynOff522, 41, !dbg !120
  %cusan_ptrEpoch524 = lshr i64 %cusan_ptrInt516, 54, !dbg !120
  %cusan_ptrEpochCast525 = trunc i64 %cusan_ptrEpoch524 to i8, !dbg !120
  %cusan_isEpochInvalid526 = icmp ugt i8 %cusan_ptrEpochCast525, %cusan_epochRem, !dbg !120
  %cusan_isLocali1527 = trunc i64 %cusan_isLocal521 to i1, !dbg !120
  %cusan_isEpochInvalidOrPtr528 = and i1 %cusan_isEpochInvalid526, %cusan_isLocali1527, !dbg !120
  %cusan_tagPart529 = lshr i64 %cusan_ptrInt516, %cusan_dynOff523, !dbg !120
  %cusan_tag530 = and i64 %cusan_tagPart529, 63, !dbg !120
  %cusan_alignMask531 = shl i64 8, %cusan_tag530, !dbg !120
  %cusan_alignMask532 = sub i64 %cusan_alignMask531, 1, !dbg !120
  %cusan_alignMask533 = xor i64 %cusan_alignMask532, -1, !dbg !120
  %cusan_alignedPtrInt534 = and i64 %cusan_rawPtrInt518, %cusan_alignMask533, !dbg !120
  %cusan_alignedPtr535 = inttoptr i64 %cusan_alignedPtrInt534 to ptr, !dbg !120
  %cusan_exactSize536 = load i64, ptr %cusan_alignedPtr535, align 8, !dbg !120
  %cusan_bound537 = add i64 %cusan_rawPtrInt518, 4, !dbg !120
  %cusan_sizeBound538 = add i64 %cusan_alignedPtrInt534, %cusan_exactSize536, !dbg !120
  %cusan_isInvalid539 = icmp ugt i64 %cusan_bound537, %cusan_sizeBound538, !dbg !120
  %cusan_accessOff540 = sub i64 %cusan_rawPtrInt518, %cusan_alignedPtrInt534, !dbg !120
  %cusan_isInvalidLeft541 = icmp slt i64 %cusan_accessOff540, 8, !dbg !120
  %cusan_isInvalid542 = or i1 %cusan_isInvalid539, %cusan_isInvalidLeft541, !dbg !120
  %cusan_isInvalidFinal543 = or i1 %cusan_isInvalid542, %cusan_isInvalidPtr517, !dbg !120
  %cusan_isInvalidOrEpoch544 = or i1 %cusan_isInvalidFinal543, %cusan_isEpochInvalidOrPtr528, !dbg !120
  br i1 %cusan_isInvalidOrEpoch544, label %cusan_warn545, label %mem.cont546, !dbg !120, !prof !19

mem.cont546:                                      ; preds = %cusan_warn545, %mem.cont515
  %81 = load float, ptr %cusan_rawPtr519, align 4, !dbg !120, !tbaa !33, !cusan_instrumented !14
  %82 = fpext contract float %81 to double, !dbg !120
  %83 = fmul contract double %82, 3.000000e-01, !dbg !121
  %84 = fadd contract double %80, %83, !dbg !122
  %85 = fptrunc contract double %84 to float, !dbg !123
  %cusan_ptrInt547 = ptrtoint ptr %cusan_newGEP81 to i64, !dbg !124
  %cusan_isInvalidPtr548 = icmp uge i64 %cusan_ptrInt547, -9223372036854775808, !dbg !124
  %cusan_rawPtrInt549 = and i64 %cusan_ptrInt547, -1152640029630136321, !dbg !124
  %cusan_rawPtr550 = inttoptr i64 %cusan_rawPtrInt549 to ptr, !dbg !124
  %cusan_isLocalShifted551 = lshr i64 %cusan_ptrInt547, 48, !dbg !124
  %cusan_isLocal552 = and i64 %cusan_isLocalShifted551, 1, !dbg !124
  %cusan_dynOff553 = mul i64 %cusan_isLocal552, 8, !dbg !124
  %cusan_dynOff554 = add i64 %cusan_dynOff553, 41, !dbg !124
  %cusan_ptrEpoch555 = lshr i64 %cusan_ptrInt547, 54, !dbg !124
  %cusan_ptrEpochCast556 = trunc i64 %cusan_ptrEpoch555 to i8, !dbg !124
  %cusan_isEpochInvalid557 = icmp ugt i8 %cusan_ptrEpochCast556, %cusan_epochRem, !dbg !124
  %cusan_isLocali1558 = trunc i64 %cusan_isLocal552 to i1, !dbg !124
  %cusan_isEpochInvalidOrPtr559 = and i1 %cusan_isEpochInvalid557, %cusan_isLocali1558, !dbg !124
  %cusan_tagPart560 = lshr i64 %cusan_ptrInt547, %cusan_dynOff554, !dbg !124
  %cusan_tag561 = and i64 %cusan_tagPart560, 63, !dbg !124
  %cusan_alignMask562 = shl i64 8, %cusan_tag561, !dbg !124
  %cusan_alignMask563 = sub i64 %cusan_alignMask562, 1, !dbg !124
  %cusan_alignMask564 = xor i64 %cusan_alignMask563, -1, !dbg !124
  %cusan_alignedPtrInt565 = and i64 %cusan_rawPtrInt549, %cusan_alignMask564, !dbg !124
  %cusan_alignedPtr566 = inttoptr i64 %cusan_alignedPtrInt565 to ptr, !dbg !124
  %cusan_exactSize567 = load i64, ptr %cusan_alignedPtr566, align 8, !dbg !124
  %cusan_bound568 = add i64 %cusan_rawPtrInt549, 4, !dbg !124
  %cusan_sizeBound569 = add i64 %cusan_alignedPtrInt565, %cusan_exactSize567, !dbg !124
  %cusan_isInvalid570 = icmp ugt i64 %cusan_bound568, %cusan_sizeBound569, !dbg !124
  %cusan_accessOff571 = sub i64 %cusan_rawPtrInt549, %cusan_alignedPtrInt565, !dbg !124
  %cusan_isInvalidLeft572 = icmp slt i64 %cusan_accessOff571, 8, !dbg !124
  %cusan_isInvalid573 = or i1 %cusan_isInvalid570, %cusan_isInvalidLeft572, !dbg !124
  %cusan_isInvalidFinal574 = or i1 %cusan_isInvalid573, %cusan_isInvalidPtr548, !dbg !124
  %cusan_isInvalidOrEpoch575 = or i1 %cusan_isInvalidFinal574, %cusan_isEpochInvalidOrPtr559, !dbg !124
  br i1 %cusan_isInvalidOrEpoch575, label %cusan_warn576, label %mem.cont577, !dbg !124, !prof !19

mem.cont577:                                      ; preds = %cusan_warn576, %mem.cont546
  store float %85, ptr %cusan_rawPtr550, align 4, !dbg !124, !tbaa !33, !cusan_instrumented !14
  br label %86, !dbg !125

86:                                               ; preds = %mem.cont577, %mem.cont360
  ret void, !dbg !126

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !80, !cusan_instrumented !14
  br label %mem.cont, !dbg !80

cusan_warn111:                                    ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !91, !cusan_instrumented !14
  br label %mem.cont112, !dbg !91

cusan_warn142:                                    ; preds = %mem.cont112
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !93, !cusan_instrumented !14
  br label %mem.cont143, !dbg !93

cusan_warn173:                                    ; preds = %mem.cont143
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !95, !cusan_instrumented !14
  br label %mem.cont174, !dbg !95

cusan_warn204:                                    ; preds = %mem.cont174
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !99, !cusan_instrumented !14
  br label %mem.cont205, !dbg !99

cusan_warn235:                                    ; preds = %mem.cont205
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !99, !cusan_instrumented !14
  br label %mem.cont236, !dbg !99

cusan_warn266:                                    ; preds = %mem.cont236
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont267, !dbg !100

cusan_warn297:                                    ; preds = %mem.cont267
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont298, !dbg !102

cusan_warn328:                                    ; preds = %mem.cont298
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !104, !cusan_instrumented !14
  br label %mem.cont329, !dbg !104

cusan_warn359:                                    ; preds = %mem.cont329
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !108, !cusan_instrumented !14
  br label %mem.cont360, !dbg !108

cusan_warn390:                                    ; preds = %64
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !14
  br label %mem.cont391, !dbg !111

cusan_warn421:                                    ; preds = %mem.cont391
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !14
  br label %mem.cont422, !dbg !113

cusan_warn452:                                    ; preds = %mem.cont422
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !117, !cusan_instrumented !14
  br label %mem.cont453, !dbg !117

cusan_warn483:                                    ; preds = %mem.cont453
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !117, !cusan_instrumented !14
  br label %mem.cont484, !dbg !117

cusan_warn514:                                    ; preds = %mem.cont484
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !118, !cusan_instrumented !14
  br label %mem.cont515, !dbg !118

cusan_warn545:                                    ; preds = %mem.cont515
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !120, !cusan_instrumented !14
  br label %mem.cont546, !dbg !120

cusan_warn576:                                    ; preds = %mem.cont546
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !124, !cusan_instrumented !14
  br label %mem.cont577, !dbg !124
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.lg2.approx.f(float) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.f(float) #4

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #5 {
cusan_exact_warning_bb:
  %7 = zext i1 %4 to i64
  %8 = zext i1 %5 to i64
  %9 = zext i1 %6 to i64
  %cusan_vaBuf = alloca [7 x i64], align 8
  store i64 %0, ptr %cusan_vaBuf, align 8, !cusan_inserted !14
  %cusan_printf1 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 8
  store i64 %1, ptr %cusan_printf1, align 8, !cusan_inserted !14
  %cusan_printf2 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 16
  store i64 %2, ptr %cusan_printf2, align 8, !cusan_inserted !14
  %cusan_printf3 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 24
  store i64 %3, ptr %cusan_printf3, align 8, !cusan_inserted !14
  %cusan_printf4 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 32
  store i64 %7, ptr %cusan_printf4, align 8, !cusan_inserted !14
  %cusan_printf5 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 40
  store i64 %8, ptr %cusan_printf5, align 8, !cusan_inserted !14
  %cusan_printf6 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 48
  store i64 %9, ptr %cusan_printf6, align 8, !cusan_inserted !14
  %10 = call i32 @vprintf(ptr nonnull @cusan_fmt, ptr nonnull %cusan_vaBuf)
  ret void
}

declare i32 @vprintf(ptr, ptr) local_unnamed_addr

; Function Attrs: alwaysinline
define void @cusan_dummy_warning() local_unnamed_addr #5 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #6

attributes #0 = { convergent norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent nocallback nounwind }
attributes #2 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #5 = { alwaysinline }
attributes #6 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{}
!llvm.ident = !{!8, !9}
!nvvmir.version = !{!10}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "backprop_cuda.cu", directory: "/home/john/nvidia/rodinia/cuda/backprop")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "bpnn_layerforward_CUDA", scope: !12, file: !12, line: 13, type: !13, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "./backprop_cuda_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/backprop")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 67, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 67, type: !13, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 20, column: 13, scope: !11)
!19 = !{!"branch_weights", i32 0, i32 1}
!20 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 21, column: 13, scope: !11)
!23 = !DILocation(line: 54, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 54, type: !13, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 22, column: 13, scope: !11)
!26 = !DILocation(line: 24, column: 23, scope: !11)
!27 = !DILocation(line: 24, column: 38, scope: !11)
!28 = !DILocation(line: 24, column: 71, scope: !11)
!29 = !DILocation(line: 24, column: 62, scope: !11)
!30 = !DILocation(line: 24, column: 67, scope: !11)
!31 = !DILocation(line: 32, column: 12, scope: !11)
!32 = !DILocation(line: 33, column: 21, scope: !11)
!33 = !{!34, !34, i64 0}
!34 = !{!"float", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C++ TBAA"}
!37 = !DILocation(line: 33, column: 19, scope: !11)
!38 = !DILocation(line: 33, column: 4, scope: !11)
!39 = !DILocation(line: 35, column: 4, scope: !11)
!40 = !DILocation(line: 37, column: 28, scope: !11)
!41 = !DILocation(line: 37, column: 4, scope: !11)
!42 = !DILocation(line: 37, column: 26, scope: !11)
!43 = !DILocation(line: 39, column: 4, scope: !11)
!44 = !DILocation(line: 41, column: 28, scope: !11)
!45 = !DILocation(line: 41, column: 52, scope: !11)
!46 = !DILocation(line: 41, column: 50, scope: !11)
!47 = !DILocation(line: 41, column: 26, scope: !11)
!48 = !DILocation(line: 43, column: 4, scope: !11)
!49 = !DILocation(line: 45, column: 24, scope: !11)
!50 = !DILocation(line: 45, column: 4, scope: !11)
!51 = !DILocation(line: 58, column: 31, scope: !11)
!52 = !DILocation(line: 58, column: 29, scope: !11)
!53 = !DILocation(line: 72, column: 4, scope: !11)
!54 = !DILocation(line: 74, column: 12, scope: !11)
!55 = !DILocation(line: 508, column: 10, scope: !56, inlinedAt: !58)
!56 = distinct !DISubprogram(name: "__powf", scope: !57, file: !57, line: 507, type: !13, scopeLine: 507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!57 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_device_functions.h", directory: "/home/john")
!58 = distinct !DILocation(line: 47, column: 21, scope: !11)
!59 = !DILocation(line: 47, column: 21, scope: !11)
!60 = !DILocation(line: 49, column: 12, scope: !11)
!61 = !DILocation(line: 49, column: 24, scope: !11)
!62 = !DILocation(line: 50, column: 29, scope: !11)
!63 = !DILocation(line: 50, column: 81, scope: !11)
!64 = !DILocation(line: 50, column: 70, scope: !11)
!65 = !DILocation(line: 50, column: 53, scope: !11)
!66 = !DILocation(line: 50, column: 51, scope: !11)
!67 = !DILocation(line: 50, column: 27, scope: !11)
!68 = !DILocation(line: 50, column: 5, scope: !11)
!69 = !DILocation(line: 52, column: 5, scope: !11)
!70 = !DILocation(line: 45, column: 46, scope: !11)
!71 = !DILocation(line: 45, column: 22, scope: !11)
!72 = distinct !{!72, !50, !73, !74}
!73 = !DILocation(line: 54, column: 4, scope: !11)
!74 = !{!"llvm.loop.mustprogress"}
!75 = !DILocation(line: 75, column: 41, scope: !11)
!76 = !DILocation(line: 75, column: 39, scope: !11)
!77 = !DILocation(line: 76, column: 4, scope: !11)
!78 = !DILocation(line: 78, column: 1, scope: !11)
!79 = distinct !DISubprogram(name: "bpnn_adjust_weights_cuda", scope: !12, file: !12, line: 81, type: !13, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!80 = !DILocation(line: 67, column: 3, scope: !16, inlinedAt: !81)
!81 = distinct !DILocation(line: 90, column: 13, scope: !79)
!82 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !83)
!83 = distinct !DILocation(line: 92, column: 13, scope: !79)
!84 = !DILocation(line: 54, column: 3, scope: !24, inlinedAt: !85)
!85 = distinct !DILocation(line: 93, column: 13, scope: !79)
!86 = !DILocation(line: 95, column: 23, scope: !79)
!87 = !DILocation(line: 95, column: 38, scope: !79)
!88 = !DILocation(line: 95, column: 71, scope: !79)
!89 = !DILocation(line: 95, column: 62, scope: !79)
!90 = !DILocation(line: 95, column: 67, scope: !79)
!91 = !DILocation(line: 101, column: 24, scope: !79)
!92 = !DILocation(line: 101, column: 22, scope: !79)
!93 = !DILocation(line: 101, column: 41, scope: !79)
!94 = !DILocation(line: 101, column: 39, scope: !79)
!95 = !DILocation(line: 101, column: 68, scope: !79)
!96 = !DILocation(line: 101, column: 66, scope: !79)
!97 = !DILocation(line: 101, column: 54, scope: !79)
!98 = !DILocation(line: 101, column: 4, scope: !79)
!99 = !DILocation(line: 101, column: 13, scope: !79)
!100 = !DILocation(line: 102, column: 26, scope: !79)
!101 = !DILocation(line: 102, column: 24, scope: !79)
!102 = !DILocation(line: 102, column: 43, scope: !79)
!103 = !DILocation(line: 102, column: 41, scope: !79)
!104 = !DILocation(line: 102, column: 70, scope: !79)
!105 = !DILocation(line: 102, column: 68, scope: !79)
!106 = !DILocation(line: 102, column: 56, scope: !79)
!107 = !DILocation(line: 102, column: 18, scope: !79)
!108 = !DILocation(line: 102, column: 16, scope: !79)
!109 = !DILocation(line: 105, column: 4, scope: !79)
!110 = !DILocation(line: 107, column: 16, scope: !79)
!111 = !DILocation(line: 108, column: 26, scope: !79)
!112 = !DILocation(line: 108, column: 24, scope: !79)
!113 = !DILocation(line: 108, column: 56, scope: !79)
!114 = !DILocation(line: 108, column: 54, scope: !79)
!115 = !DILocation(line: 108, column: 42, scope: !79)
!116 = !DILocation(line: 108, column: 4, scope: !79)
!117 = !DILocation(line: 108, column: 15, scope: !79)
!118 = !DILocation(line: 109, column: 28, scope: !79)
!119 = !DILocation(line: 109, column: 26, scope: !79)
!120 = !DILocation(line: 109, column: 58, scope: !79)
!121 = !DILocation(line: 109, column: 56, scope: !79)
!122 = !DILocation(line: 109, column: 44, scope: !79)
!123 = !DILocation(line: 109, column: 20, scope: !79)
!124 = !DILocation(line: 109, column: 18, scope: !79)
!125 = !DILocation(line: 110, column: 4, scope: !79)
!126 = !DILocation(line: 113, column: 1, scope: !79)
