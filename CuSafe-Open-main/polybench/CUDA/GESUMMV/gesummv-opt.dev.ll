; ModuleID = 'gesummv.dev.ll'
source_filename = "gesummv.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z14gesummv_kerneliffPfS_S_S_S_(i32 noundef %0, float noundef %1, float noundef %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef captures(none) %7) local_unnamed_addr #0 !dbg !11 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !14
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !14
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !14
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !14
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !14
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !14
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !14
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !14
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !14
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !14
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !14
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !14
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !14
  %9 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %10 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %11 = add i32 %10, %9, !dbg !14
  %12 = add i32 %cusan_tid_x, %11, !dbg !14
  %13 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %14 = mul i32 %cusan_blk_z, %13, !dbg !14
  %15 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %16 = add i32 %15, %14, !dbg !14
  %17 = add i32 %cusan_blk_x, %16, !dbg !14
  %18 = mul i32 %17, %blockSize, !dbg !14
  %19 = add i32 %12, %18, !dbg !14
  %cusan_epochIdx = urem i32 %19, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %20 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %20, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid115 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid115, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %8
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %23 = mul i32 %21, %22, !dbg !22
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %25 = add i32 %23, %24, !dbg !26
  %26 = icmp slt i32 %25, %0, !dbg !27
  br i1 %26, label %27, label %66, !dbg !27

27:                                               ; preds = %mem.cont
  %28 = icmp sgt i32 %0, 0, !dbg !28
  br i1 %28, label %33, label %29, !dbg !29

29:                                               ; preds = %27
  %30 = sext i32 %25 to i64
  %31 = getelementptr inbounds float, ptr %7, i64 %30
  %cusan_origPtrInt = ptrtoint ptr %7 to i64, !dbg !30
  %cusan_gepPtrInt = ptrtoint ptr %31 to i64, !dbg !30
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !30
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !30
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !30
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !30
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !30
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !30
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !30
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !30
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !30
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !30
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !30
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !30
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !30
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !30
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !30
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !30
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !30
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !30
  %cusan_isLocalShifted116 = lshr i64 %cusan_ptrInt, 48, !dbg !30
  %cusan_isLocal117 = and i64 %cusan_isLocalShifted116, 1, !dbg !30
  %cusan_dynOff118 = mul i64 %cusan_isLocal117, 8, !dbg !30
  %cusan_dynOff119 = add i64 %cusan_dynOff118, 41, !dbg !30
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !30
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !30
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !30
  %cusan_isLocali1 = trunc i64 %cusan_isLocal117 to i1, !dbg !30
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !30
  %cusan_tagPart120 = lshr i64 %cusan_ptrInt, %cusan_dynOff119, !dbg !30
  %cusan_tag121 = and i64 %cusan_tagPart120, 63, !dbg !30
  %cusan_alignMask = shl i64 8, %cusan_tag121, !dbg !30
  %cusan_alignMask122 = sub i64 %cusan_alignMask, 1, !dbg !30
  %cusan_alignMask123 = xor i64 %cusan_alignMask122, -1, !dbg !30
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask123, !dbg !30
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !30
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !30
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !30
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !30
  %cusan_isInvalid124 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !30
  %cusan_accessOff125 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !30
  %cusan_isInvalidLeft126 = icmp slt i64 %cusan_accessOff125, 8, !dbg !30
  %cusan_isInvalid127 = or i1 %cusan_isInvalid124, %cusan_isInvalidLeft126, !dbg !30
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid127, %cusan_isInvalidPtr, !dbg !30
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !30
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn128, label %mem.cont129, !dbg !30, !prof !18

mem.cont129:                                      ; preds = %cusan_warn128, %29
  %32 = load float, ptr %cusan_rawPtr, align 4, !dbg !30, !tbaa !31, !cusan_instrumented !13
  br label %.loopexit, !dbg !29

33:                                               ; preds = %27
  %34 = mul nsw i32 %25, 40960
  %35 = sext i32 %25 to i64
  %36 = getelementptr inbounds float, ptr %5, i64 %35
  %cusan_origPtrInt3 = ptrtoint ptr %5 to i64
  %cusan_gepPtrInt4 = ptrtoint ptr %36 to i64
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8
  %cusan_tag10 = and i64 %cusan_tagPart9, 63
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr
  %37 = getelementptr inbounds float, ptr %7, i64 %35
  %cusan_origPtrInt19 = ptrtoint ptr %7 to i64, !dbg !29
  %cusan_gepPtrInt20 = ptrtoint ptr %37 to i64, !dbg !29
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !29
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !29
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !29
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !29
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !29
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !29
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !29
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !29
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !29
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !29
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !29
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !29
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !29
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !29
  br label %38, !dbg !29

38:                                               ; preds = %mem.cont377, %33
  %39 = phi i32 [ 0, %33 ], [ %56, %mem.cont377 ]
  %40 = add nsw i32 %39, %34, !dbg !35
  %41 = sext i32 %40 to i64, !dbg !36
  %42 = getelementptr inbounds float, ptr %3, i64 %41, !dbg !36
  %cusan_origPtrInt35 = ptrtoint ptr %3 to i64, !dbg !36
  %cusan_gepPtrInt36 = ptrtoint ptr %42 to i64, !dbg !36
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !36
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !36
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !36
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !36
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !36
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !36
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !36
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !36
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !36
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !36
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !36
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !36
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !36
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !36
  %cusan_ptrInt130 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !36
  %cusan_isInvalidPtr131 = icmp uge i64 %cusan_ptrInt130, -9223372036854775808, !dbg !36
  %cusan_rawPtrInt132 = and i64 %cusan_ptrInt130, -1152640029630136321, !dbg !36
  %cusan_rawPtr133 = inttoptr i64 %cusan_rawPtrInt132 to ptr, !dbg !36
  %cusan_isLocalShifted134 = lshr i64 %cusan_ptrInt130, 48, !dbg !36
  %cusan_isLocal135 = and i64 %cusan_isLocalShifted134, 1, !dbg !36
  %cusan_dynOff136 = mul i64 %cusan_isLocal135, 8, !dbg !36
  %cusan_dynOff137 = add i64 %cusan_dynOff136, 41, !dbg !36
  %cusan_ptrEpoch138 = lshr i64 %cusan_ptrInt130, 54, !dbg !36
  %cusan_ptrEpochCast139 = trunc i64 %cusan_ptrEpoch138 to i8, !dbg !36
  %cusan_isEpochInvalid140 = icmp ugt i8 %cusan_ptrEpochCast139, %cusan_epochRem, !dbg !36
  %cusan_isLocali1141 = trunc i64 %cusan_isLocal135 to i1, !dbg !36
  %cusan_isEpochInvalidOrPtr142 = and i1 %cusan_isEpochInvalid140, %cusan_isLocali1141, !dbg !36
  %cusan_tagPart143 = lshr i64 %cusan_ptrInt130, %cusan_dynOff137, !dbg !36
  %cusan_tag144 = and i64 %cusan_tagPart143, 63, !dbg !36
  %cusan_alignMask145 = shl i64 8, %cusan_tag144, !dbg !36
  %cusan_alignMask146 = sub i64 %cusan_alignMask145, 1, !dbg !36
  %cusan_alignMask147 = xor i64 %cusan_alignMask146, -1, !dbg !36
  %cusan_alignedPtrInt148 = and i64 %cusan_rawPtrInt132, %cusan_alignMask147, !dbg !36
  %cusan_alignedPtr149 = inttoptr i64 %cusan_alignedPtrInt148 to ptr, !dbg !36
  %cusan_exactSize150 = load i64, ptr %cusan_alignedPtr149, align 8, !dbg !36
  %cusan_bound151 = add i64 %cusan_rawPtrInt132, 4, !dbg !36
  %cusan_sizeBound152 = add i64 %cusan_alignedPtrInt148, %cusan_exactSize150, !dbg !36
  %cusan_isInvalid153 = icmp ugt i64 %cusan_bound151, %cusan_sizeBound152, !dbg !36
  %cusan_accessOff154 = sub i64 %cusan_rawPtrInt132, %cusan_alignedPtrInt148, !dbg !36
  %cusan_isInvalidLeft155 = icmp slt i64 %cusan_accessOff154, 8, !dbg !36
  %cusan_isInvalid156 = or i1 %cusan_isInvalid153, %cusan_isInvalidLeft155, !dbg !36
  %cusan_isInvalidFinal157 = or i1 %cusan_isInvalid156, %cusan_isInvalidPtr131, !dbg !36
  %cusan_isInvalidOrEpoch158 = or i1 %cusan_isInvalidFinal157, %cusan_isEpochInvalidOrPtr142, !dbg !36
  br i1 %cusan_isInvalidOrEpoch158, label %cusan_warn159, label %mem.cont160, !dbg !36, !prof !18

mem.cont160:                                      ; preds = %cusan_warn159, %38
  %43 = load float, ptr %cusan_rawPtr133, align 4, !dbg !36, !tbaa !31, !cusan_instrumented !13
  %44 = zext nneg i32 %39 to i64, !dbg !37
  %45 = getelementptr inbounds nuw float, ptr %6, i64 %44, !dbg !37
  %cusan_origPtrInt51 = ptrtoint ptr %6 to i64, !dbg !37
  %cusan_gepPtrInt52 = ptrtoint ptr %45 to i64, !dbg !37
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !37
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !37
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !37
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !37
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !37
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !37
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !37
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !37
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !37
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !37
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !37
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !37
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !37
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !37
  %cusan_ptrInt161 = ptrtoint ptr %45 to i64, !dbg !37
  %cusan_isInvalidPtr162 = icmp uge i64 %cusan_ptrInt161, -9223372036854775808, !dbg !37
  %cusan_rawPtrInt163 = and i64 %cusan_ptrInt161, -1152640029630136321, !dbg !37
  %cusan_rawPtr164 = inttoptr i64 %cusan_rawPtrInt163 to ptr, !dbg !37
  %cusan_isLocalShifted165 = lshr i64 %cusan_ptrInt161, 48, !dbg !37
  %cusan_isLocal166 = and i64 %cusan_isLocalShifted165, 1, !dbg !37
  %cusan_dynOff167 = mul i64 %cusan_isLocal166, 8, !dbg !37
  %cusan_dynOff168 = add i64 %cusan_dynOff167, 41, !dbg !37
  %cusan_ptrEpoch169 = lshr i64 %cusan_ptrInt161, 54, !dbg !37
  %cusan_ptrEpochCast170 = trunc i64 %cusan_ptrEpoch169 to i8, !dbg !37
  %cusan_isEpochInvalid171 = icmp ugt i8 %cusan_ptrEpochCast170, %cusan_epochRem, !dbg !37
  %cusan_isLocali1172 = trunc i64 %cusan_isLocal166 to i1, !dbg !37
  %cusan_isEpochInvalidOrPtr173 = and i1 %cusan_isEpochInvalid171, %cusan_isLocali1172, !dbg !37
  %cusan_tagPart174 = lshr i64 %cusan_ptrInt161, %cusan_dynOff168, !dbg !37
  %cusan_tag175 = and i64 %cusan_tagPart174, 63, !dbg !37
  %cusan_alignMask176 = shl i64 8, %cusan_tag175, !dbg !37
  %cusan_alignMask177 = sub i64 %cusan_alignMask176, 1, !dbg !37
  %cusan_alignMask178 = xor i64 %cusan_alignMask177, -1, !dbg !37
  %cusan_alignedPtrInt179 = and i64 %cusan_rawPtrInt163, %cusan_alignMask178, !dbg !37
  %cusan_alignedPtr180 = inttoptr i64 %cusan_alignedPtrInt179 to ptr, !dbg !37
  %cusan_exactSize181 = load i64, ptr %cusan_alignedPtr180, align 8, !dbg !37
  %cusan_bound182 = add i64 %cusan_rawPtrInt163, 4, !dbg !37
  %cusan_sizeBound183 = add i64 %cusan_alignedPtrInt179, %cusan_exactSize181, !dbg !37
  %cusan_isInvalid184 = icmp ugt i64 %cusan_bound182, %cusan_sizeBound183, !dbg !37
  %cusan_accessOff185 = sub i64 %cusan_rawPtrInt163, %cusan_alignedPtrInt179, !dbg !37
  %cusan_isInvalidLeft186 = icmp slt i64 %cusan_accessOff185, 8, !dbg !37
  %cusan_isInvalid187 = or i1 %cusan_isInvalid184, %cusan_isInvalidLeft186, !dbg !37
  %cusan_isInvalidFinal188 = or i1 %cusan_isInvalid187, %cusan_isInvalidPtr162, !dbg !37
  %cusan_isInvalidOrEpoch189 = or i1 %cusan_isInvalidFinal188, %cusan_isEpochInvalidOrPtr173, !dbg !37
  br i1 %cusan_isInvalidOrEpoch189, label %cusan_warn190, label %mem.cont191, !dbg !37, !prof !18

mem.cont191:                                      ; preds = %cusan_warn190, %mem.cont160
  %46 = load float, ptr %cusan_rawPtr164, align 4, !dbg !37, !tbaa !31, !cusan_instrumented !13
  %47 = fmul contract float %43, %46, !dbg !38
  %cusan_ptrInt192 = ptrtoint ptr %36 to i64, !dbg !39
  %cusan_isInvalidPtr193 = icmp uge i64 %cusan_ptrInt192, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt194 = and i64 %cusan_ptrInt192, -1152640029630136321, !dbg !39
  %cusan_rawPtr195 = inttoptr i64 %cusan_rawPtrInt194 to ptr, !dbg !39
  %cusan_isLocalShifted196 = lshr i64 %cusan_ptrInt192, 48, !dbg !39
  %cusan_isLocal197 = and i64 %cusan_isLocalShifted196, 1, !dbg !39
  %cusan_dynOff198 = mul i64 %cusan_isLocal197, 8, !dbg !39
  %cusan_dynOff199 = add i64 %cusan_dynOff198, 41, !dbg !39
  %cusan_ptrEpoch200 = lshr i64 %cusan_ptrInt192, 54, !dbg !39
  %cusan_ptrEpochCast201 = trunc i64 %cusan_ptrEpoch200 to i8, !dbg !39
  %cusan_isEpochInvalid202 = icmp ugt i8 %cusan_ptrEpochCast201, %cusan_epochRem, !dbg !39
  %cusan_isLocali1203 = trunc i64 %cusan_isLocal197 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr204 = and i1 %cusan_isEpochInvalid202, %cusan_isLocali1203, !dbg !39
  %cusan_tagPart205 = lshr i64 %cusan_ptrInt192, %cusan_dynOff199, !dbg !39
  %cusan_tag206 = and i64 %cusan_tagPart205, 63, !dbg !39
  %cusan_alignMask207 = shl i64 8, %cusan_tag206, !dbg !39
  %cusan_alignMask208 = sub i64 %cusan_alignMask207, 1, !dbg !39
  %cusan_alignMask209 = xor i64 %cusan_alignMask208, -1, !dbg !39
  %cusan_alignedPtrInt210 = and i64 %cusan_rawPtrInt194, %cusan_alignMask209, !dbg !39
  %cusan_alignedPtr211 = inttoptr i64 %cusan_alignedPtrInt210 to ptr, !dbg !39
  %cusan_exactSize212 = load i64, ptr %cusan_alignedPtr211, align 8, !dbg !39
  %cusan_bound213 = add i64 %cusan_rawPtrInt194, 4, !dbg !39
  %cusan_sizeBound214 = add i64 %cusan_alignedPtrInt210, %cusan_exactSize212, !dbg !39
  %cusan_isInvalid215 = icmp ugt i64 %cusan_bound213, %cusan_sizeBound214, !dbg !39
  %cusan_accessOff216 = sub i64 %cusan_rawPtrInt194, %cusan_alignedPtrInt210, !dbg !39
  %cusan_isInvalidLeft217 = icmp slt i64 %cusan_accessOff216, 8, !dbg !39
  %cusan_isInvalid218 = or i1 %cusan_isInvalid215, %cusan_isInvalidLeft217, !dbg !39
  %cusan_isInvalidFinal219 = or i1 %cusan_isInvalid218, %cusan_isInvalidPtr193, !dbg !39
  %cusan_isInvalidOrEpoch220 = or i1 %cusan_isInvalidFinal219, %cusan_isEpochInvalidOrPtr204, !dbg !39
  br i1 %cusan_isInvalidOrEpoch220, label %cusan_warn221, label %mem.cont222, !dbg !39, !prof !18

mem.cont222:                                      ; preds = %cusan_warn221, %mem.cont191
  %48 = load float, ptr %cusan_rawPtr195, align 4, !dbg !39, !tbaa !31, !cusan_instrumented !13
  %49 = fadd contract float %48, %47, !dbg !39
  %cusan_ptrInt223 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !39
  %cusan_isInvalidPtr224 = icmp uge i64 %cusan_ptrInt223, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt225 = and i64 %cusan_ptrInt223, -1152640029630136321, !dbg !39
  %cusan_rawPtr226 = inttoptr i64 %cusan_rawPtrInt225 to ptr, !dbg !39
  %cusan_isLocalShifted227 = lshr i64 %cusan_ptrInt223, 48, !dbg !39
  %cusan_isLocal228 = and i64 %cusan_isLocalShifted227, 1, !dbg !39
  %cusan_dynOff229 = mul i64 %cusan_isLocal228, 8, !dbg !39
  %cusan_dynOff230 = add i64 %cusan_dynOff229, 41, !dbg !39
  %cusan_ptrEpoch231 = lshr i64 %cusan_ptrInt223, 54, !dbg !39
  %cusan_ptrEpochCast232 = trunc i64 %cusan_ptrEpoch231 to i8, !dbg !39
  %cusan_isEpochInvalid233 = icmp ugt i8 %cusan_ptrEpochCast232, %cusan_epochRem, !dbg !39
  %cusan_isLocali1234 = trunc i64 %cusan_isLocal228 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr235 = and i1 %cusan_isEpochInvalid233, %cusan_isLocali1234, !dbg !39
  %cusan_tagPart236 = lshr i64 %cusan_ptrInt223, %cusan_dynOff230, !dbg !39
  %cusan_tag237 = and i64 %cusan_tagPart236, 63, !dbg !39
  %cusan_alignMask238 = shl i64 8, %cusan_tag237, !dbg !39
  %cusan_alignMask239 = sub i64 %cusan_alignMask238, 1, !dbg !39
  %cusan_alignMask240 = xor i64 %cusan_alignMask239, -1, !dbg !39
  %cusan_alignedPtrInt241 = and i64 %cusan_rawPtrInt225, %cusan_alignMask240, !dbg !39
  %cusan_alignedPtr242 = inttoptr i64 %cusan_alignedPtrInt241 to ptr, !dbg !39
  %cusan_exactSize243 = load i64, ptr %cusan_alignedPtr242, align 8, !dbg !39
  %cusan_bound244 = add i64 %cusan_rawPtrInt225, 4, !dbg !39
  %cusan_sizeBound245 = add i64 %cusan_alignedPtrInt241, %cusan_exactSize243, !dbg !39
  %cusan_isInvalid246 = icmp ugt i64 %cusan_bound244, %cusan_sizeBound245, !dbg !39
  %cusan_accessOff247 = sub i64 %cusan_rawPtrInt225, %cusan_alignedPtrInt241, !dbg !39
  %cusan_isInvalidLeft248 = icmp slt i64 %cusan_accessOff247, 8, !dbg !39
  %cusan_isInvalid249 = or i1 %cusan_isInvalid246, %cusan_isInvalidLeft248, !dbg !39
  %cusan_isInvalidFinal250 = or i1 %cusan_isInvalid249, %cusan_isInvalidPtr224, !dbg !39
  %cusan_isInvalidOrEpoch251 = or i1 %cusan_isInvalidFinal250, %cusan_isEpochInvalidOrPtr235, !dbg !39
  br i1 %cusan_isInvalidOrEpoch251, label %cusan_warn252, label %mem.cont253, !dbg !39, !prof !18

mem.cont253:                                      ; preds = %cusan_warn252, %mem.cont222
  store float %49, ptr %cusan_rawPtr226, align 4, !dbg !39, !tbaa !31, !cusan_instrumented !13
  %50 = getelementptr inbounds float, ptr %4, i64 %41, !dbg !40
  %cusan_origPtrInt67 = ptrtoint ptr %4 to i64, !dbg !40
  %cusan_gepPtrInt68 = ptrtoint ptr %50 to i64, !dbg !40
  %cusan_isLocalShifted69 = lshr i64 %cusan_origPtrInt67, 48, !dbg !40
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !40
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !40
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !40
  %cusan_tagPart73 = lshr i64 %cusan_origPtrInt67, %cusan_dynOff72, !dbg !40
  %cusan_tag74 = and i64 %cusan_tagPart73, 63, !dbg !40
  %cusan_shiftBaseSize75 = add i64 %cusan_tag74, 3, !dbg !40
  %cusan_leastBits76 = xor i64 %cusan_origPtrInt67, %cusan_gepPtrInt68, !dbg !40
  %cusan_isInvalid77 = lshr i64 %cusan_leastBits76, %cusan_shiftBaseSize75, !dbg !40
  %cusan_isInvalidCmp78 = icmp ugt i64 %cusan_isInvalid77, 0, !dbg !40
  %cusan_isInvalidZExt79 = zext i1 %cusan_isInvalidCmp78 to i64, !dbg !40
  %cusan_isInvalidShifted80 = shl i64 %cusan_isInvalidZExt79, 63, !dbg !40
  %cusan_newGEPInt81 = or i64 %cusan_gepPtrInt68, %cusan_isInvalidShifted80, !dbg !40
  %cusan_newGEP82 = inttoptr i64 %cusan_newGEPInt81 to ptr, !dbg !40
  %cusan_ptrInt254 = ptrtoint ptr %cusan_newGEP82 to i64, !dbg !40
  %cusan_isInvalidPtr255 = icmp uge i64 %cusan_ptrInt254, -9223372036854775808, !dbg !40
  %cusan_rawPtrInt256 = and i64 %cusan_ptrInt254, -1152640029630136321, !dbg !40
  %cusan_rawPtr257 = inttoptr i64 %cusan_rawPtrInt256 to ptr, !dbg !40
  %cusan_isLocalShifted258 = lshr i64 %cusan_ptrInt254, 48, !dbg !40
  %cusan_isLocal259 = and i64 %cusan_isLocalShifted258, 1, !dbg !40
  %cusan_dynOff260 = mul i64 %cusan_isLocal259, 8, !dbg !40
  %cusan_dynOff261 = add i64 %cusan_dynOff260, 41, !dbg !40
  %cusan_ptrEpoch262 = lshr i64 %cusan_ptrInt254, 54, !dbg !40
  %cusan_ptrEpochCast263 = trunc i64 %cusan_ptrEpoch262 to i8, !dbg !40
  %cusan_isEpochInvalid264 = icmp ugt i8 %cusan_ptrEpochCast263, %cusan_epochRem, !dbg !40
  %cusan_isLocali1265 = trunc i64 %cusan_isLocal259 to i1, !dbg !40
  %cusan_isEpochInvalidOrPtr266 = and i1 %cusan_isEpochInvalid264, %cusan_isLocali1265, !dbg !40
  %cusan_tagPart267 = lshr i64 %cusan_ptrInt254, %cusan_dynOff261, !dbg !40
  %cusan_tag268 = and i64 %cusan_tagPart267, 63, !dbg !40
  %cusan_alignMask269 = shl i64 8, %cusan_tag268, !dbg !40
  %cusan_alignMask270 = sub i64 %cusan_alignMask269, 1, !dbg !40
  %cusan_alignMask271 = xor i64 %cusan_alignMask270, -1, !dbg !40
  %cusan_alignedPtrInt272 = and i64 %cusan_rawPtrInt256, %cusan_alignMask271, !dbg !40
  %cusan_alignedPtr273 = inttoptr i64 %cusan_alignedPtrInt272 to ptr, !dbg !40
  %cusan_exactSize274 = load i64, ptr %cusan_alignedPtr273, align 8, !dbg !40
  %cusan_bound275 = add i64 %cusan_rawPtrInt256, 4, !dbg !40
  %cusan_sizeBound276 = add i64 %cusan_alignedPtrInt272, %cusan_exactSize274, !dbg !40
  %cusan_isInvalid277 = icmp ugt i64 %cusan_bound275, %cusan_sizeBound276, !dbg !40
  %cusan_accessOff278 = sub i64 %cusan_rawPtrInt256, %cusan_alignedPtrInt272, !dbg !40
  %cusan_isInvalidLeft279 = icmp slt i64 %cusan_accessOff278, 8, !dbg !40
  %cusan_isInvalid280 = or i1 %cusan_isInvalid277, %cusan_isInvalidLeft279, !dbg !40
  %cusan_isInvalidFinal281 = or i1 %cusan_isInvalid280, %cusan_isInvalidPtr255, !dbg !40
  %cusan_isInvalidOrEpoch282 = or i1 %cusan_isInvalidFinal281, %cusan_isEpochInvalidOrPtr266, !dbg !40
  br i1 %cusan_isInvalidOrEpoch282, label %cusan_warn283, label %mem.cont284, !dbg !40, !prof !18

mem.cont284:                                      ; preds = %cusan_warn283, %mem.cont253
  %51 = load float, ptr %cusan_rawPtr257, align 4, !dbg !40, !tbaa !31, !cusan_instrumented !13
  %cusan_ptrInt285 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !41
  %cusan_isInvalidPtr286 = icmp uge i64 %cusan_ptrInt285, -9223372036854775808, !dbg !41
  %cusan_rawPtrInt287 = and i64 %cusan_ptrInt285, -1152640029630136321, !dbg !41
  %cusan_rawPtr288 = inttoptr i64 %cusan_rawPtrInt287 to ptr, !dbg !41
  %cusan_isLocalShifted289 = lshr i64 %cusan_ptrInt285, 48, !dbg !41
  %cusan_isLocal290 = and i64 %cusan_isLocalShifted289, 1, !dbg !41
  %cusan_dynOff291 = mul i64 %cusan_isLocal290, 8, !dbg !41
  %cusan_dynOff292 = add i64 %cusan_dynOff291, 41, !dbg !41
  %cusan_ptrEpoch293 = lshr i64 %cusan_ptrInt285, 54, !dbg !41
  %cusan_ptrEpochCast294 = trunc i64 %cusan_ptrEpoch293 to i8, !dbg !41
  %cusan_isEpochInvalid295 = icmp ugt i8 %cusan_ptrEpochCast294, %cusan_epochRem, !dbg !41
  %cusan_isLocali1296 = trunc i64 %cusan_isLocal290 to i1, !dbg !41
  %cusan_isEpochInvalidOrPtr297 = and i1 %cusan_isEpochInvalid295, %cusan_isLocali1296, !dbg !41
  %cusan_tagPart298 = lshr i64 %cusan_ptrInt285, %cusan_dynOff292, !dbg !41
  %cusan_tag299 = and i64 %cusan_tagPart298, 63, !dbg !41
  %cusan_alignMask300 = shl i64 8, %cusan_tag299, !dbg !41
  %cusan_alignMask301 = sub i64 %cusan_alignMask300, 1, !dbg !41
  %cusan_alignMask302 = xor i64 %cusan_alignMask301, -1, !dbg !41
  %cusan_alignedPtrInt303 = and i64 %cusan_rawPtrInt287, %cusan_alignMask302, !dbg !41
  %cusan_alignedPtr304 = inttoptr i64 %cusan_alignedPtrInt303 to ptr, !dbg !41
  %cusan_exactSize305 = load i64, ptr %cusan_alignedPtr304, align 8, !dbg !41
  %cusan_bound306 = add i64 %cusan_rawPtrInt287, 4, !dbg !41
  %cusan_sizeBound307 = add i64 %cusan_alignedPtrInt303, %cusan_exactSize305, !dbg !41
  %cusan_isInvalid308 = icmp ugt i64 %cusan_bound306, %cusan_sizeBound307, !dbg !41
  %cusan_accessOff309 = sub i64 %cusan_rawPtrInt287, %cusan_alignedPtrInt303, !dbg !41
  %cusan_isInvalidLeft310 = icmp slt i64 %cusan_accessOff309, 8, !dbg !41
  %cusan_isInvalid311 = or i1 %cusan_isInvalid308, %cusan_isInvalidLeft310, !dbg !41
  %cusan_isInvalidFinal312 = or i1 %cusan_isInvalid311, %cusan_isInvalidPtr286, !dbg !41
  %cusan_isInvalidOrEpoch313 = or i1 %cusan_isInvalidFinal312, %cusan_isEpochInvalidOrPtr297, !dbg !41
  br i1 %cusan_isInvalidOrEpoch313, label %cusan_warn314, label %mem.cont315, !dbg !41, !prof !18

mem.cont315:                                      ; preds = %cusan_warn314, %mem.cont284
  %52 = load float, ptr %cusan_rawPtr288, align 4, !dbg !41, !tbaa !31, !cusan_instrumented !13
  %53 = fmul contract float %51, %52, !dbg !42
  %cusan_ptrInt316 = ptrtoint ptr %37 to i64, !dbg !43
  %cusan_isInvalidPtr317 = icmp uge i64 %cusan_ptrInt316, -9223372036854775808, !dbg !43
  %cusan_rawPtrInt318 = and i64 %cusan_ptrInt316, -1152640029630136321, !dbg !43
  %cusan_rawPtr319 = inttoptr i64 %cusan_rawPtrInt318 to ptr, !dbg !43
  %cusan_isLocalShifted320 = lshr i64 %cusan_ptrInt316, 48, !dbg !43
  %cusan_isLocal321 = and i64 %cusan_isLocalShifted320, 1, !dbg !43
  %cusan_dynOff322 = mul i64 %cusan_isLocal321, 8, !dbg !43
  %cusan_dynOff323 = add i64 %cusan_dynOff322, 41, !dbg !43
  %cusan_ptrEpoch324 = lshr i64 %cusan_ptrInt316, 54, !dbg !43
  %cusan_ptrEpochCast325 = trunc i64 %cusan_ptrEpoch324 to i8, !dbg !43
  %cusan_isEpochInvalid326 = icmp ugt i8 %cusan_ptrEpochCast325, %cusan_epochRem, !dbg !43
  %cusan_isLocali1327 = trunc i64 %cusan_isLocal321 to i1, !dbg !43
  %cusan_isEpochInvalidOrPtr328 = and i1 %cusan_isEpochInvalid326, %cusan_isLocali1327, !dbg !43
  %cusan_tagPart329 = lshr i64 %cusan_ptrInt316, %cusan_dynOff323, !dbg !43
  %cusan_tag330 = and i64 %cusan_tagPart329, 63, !dbg !43
  %cusan_alignMask331 = shl i64 8, %cusan_tag330, !dbg !43
  %cusan_alignMask332 = sub i64 %cusan_alignMask331, 1, !dbg !43
  %cusan_alignMask333 = xor i64 %cusan_alignMask332, -1, !dbg !43
  %cusan_alignedPtrInt334 = and i64 %cusan_rawPtrInt318, %cusan_alignMask333, !dbg !43
  %cusan_alignedPtr335 = inttoptr i64 %cusan_alignedPtrInt334 to ptr, !dbg !43
  %cusan_exactSize336 = load i64, ptr %cusan_alignedPtr335, align 8, !dbg !43
  %cusan_bound337 = add i64 %cusan_rawPtrInt318, 4, !dbg !43
  %cusan_sizeBound338 = add i64 %cusan_alignedPtrInt334, %cusan_exactSize336, !dbg !43
  %cusan_isInvalid339 = icmp ugt i64 %cusan_bound337, %cusan_sizeBound338, !dbg !43
  %cusan_accessOff340 = sub i64 %cusan_rawPtrInt318, %cusan_alignedPtrInt334, !dbg !43
  %cusan_isInvalidLeft341 = icmp slt i64 %cusan_accessOff340, 8, !dbg !43
  %cusan_isInvalid342 = or i1 %cusan_isInvalid339, %cusan_isInvalidLeft341, !dbg !43
  %cusan_isInvalidFinal343 = or i1 %cusan_isInvalid342, %cusan_isInvalidPtr317, !dbg !43
  %cusan_isInvalidOrEpoch344 = or i1 %cusan_isInvalidFinal343, %cusan_isEpochInvalidOrPtr328, !dbg !43
  br i1 %cusan_isInvalidOrEpoch344, label %cusan_warn345, label %mem.cont346, !dbg !43, !prof !18

mem.cont346:                                      ; preds = %cusan_warn345, %mem.cont315
  %54 = load float, ptr %cusan_rawPtr319, align 4, !dbg !43, !tbaa !31, !cusan_instrumented !13
  %55 = fadd contract float %54, %53, !dbg !43
  %cusan_ptrInt347 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !43
  %cusan_isInvalidPtr348 = icmp uge i64 %cusan_ptrInt347, -9223372036854775808, !dbg !43
  %cusan_rawPtrInt349 = and i64 %cusan_ptrInt347, -1152640029630136321, !dbg !43
  %cusan_rawPtr350 = inttoptr i64 %cusan_rawPtrInt349 to ptr, !dbg !43
  %cusan_isLocalShifted351 = lshr i64 %cusan_ptrInt347, 48, !dbg !43
  %cusan_isLocal352 = and i64 %cusan_isLocalShifted351, 1, !dbg !43
  %cusan_dynOff353 = mul i64 %cusan_isLocal352, 8, !dbg !43
  %cusan_dynOff354 = add i64 %cusan_dynOff353, 41, !dbg !43
  %cusan_ptrEpoch355 = lshr i64 %cusan_ptrInt347, 54, !dbg !43
  %cusan_ptrEpochCast356 = trunc i64 %cusan_ptrEpoch355 to i8, !dbg !43
  %cusan_isEpochInvalid357 = icmp ugt i8 %cusan_ptrEpochCast356, %cusan_epochRem, !dbg !43
  %cusan_isLocali1358 = trunc i64 %cusan_isLocal352 to i1, !dbg !43
  %cusan_isEpochInvalidOrPtr359 = and i1 %cusan_isEpochInvalid357, %cusan_isLocali1358, !dbg !43
  %cusan_tagPart360 = lshr i64 %cusan_ptrInt347, %cusan_dynOff354, !dbg !43
  %cusan_tag361 = and i64 %cusan_tagPart360, 63, !dbg !43
  %cusan_alignMask362 = shl i64 8, %cusan_tag361, !dbg !43
  %cusan_alignMask363 = sub i64 %cusan_alignMask362, 1, !dbg !43
  %cusan_alignMask364 = xor i64 %cusan_alignMask363, -1, !dbg !43
  %cusan_alignedPtrInt365 = and i64 %cusan_rawPtrInt349, %cusan_alignMask364, !dbg !43
  %cusan_alignedPtr366 = inttoptr i64 %cusan_alignedPtrInt365 to ptr, !dbg !43
  %cusan_exactSize367 = load i64, ptr %cusan_alignedPtr366, align 8, !dbg !43
  %cusan_bound368 = add i64 %cusan_rawPtrInt349, 4, !dbg !43
  %cusan_sizeBound369 = add i64 %cusan_alignedPtrInt365, %cusan_exactSize367, !dbg !43
  %cusan_isInvalid370 = icmp ugt i64 %cusan_bound368, %cusan_sizeBound369, !dbg !43
  %cusan_accessOff371 = sub i64 %cusan_rawPtrInt349, %cusan_alignedPtrInt365, !dbg !43
  %cusan_isInvalidLeft372 = icmp slt i64 %cusan_accessOff371, 8, !dbg !43
  %cusan_isInvalid373 = or i1 %cusan_isInvalid370, %cusan_isInvalidLeft372, !dbg !43
  %cusan_isInvalidFinal374 = or i1 %cusan_isInvalid373, %cusan_isInvalidPtr348, !dbg !43
  %cusan_isInvalidOrEpoch375 = or i1 %cusan_isInvalidFinal374, %cusan_isEpochInvalidOrPtr359, !dbg !43
  br i1 %cusan_isInvalidOrEpoch375, label %cusan_warn376, label %mem.cont377, !dbg !43, !prof !18

mem.cont377:                                      ; preds = %cusan_warn376, %mem.cont346
  store float %55, ptr %cusan_rawPtr350, align 4, !dbg !43, !tbaa !31, !cusan_instrumented !13
  %56 = add nuw nsw i32 %39, 1, !dbg !44
  %57 = icmp eq i32 %56, %0, !dbg !28
  br i1 %57, label %.loopexit.loopexit, label %38, !dbg !29, !llvm.loop !45

.loopexit.loopexit:                               ; preds = %mem.cont377
  br label %.loopexit, !dbg !48

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont129
  %58 = phi i64 [ %30, %mem.cont129 ], [ %35, %.loopexit.loopexit ], !dbg !48
  %59 = phi float [ %32, %mem.cont129 ], [ %55, %.loopexit.loopexit ], !dbg !30
  %60 = getelementptr inbounds float, ptr %5, i64 %58, !dbg !48
  %cusan_origPtrInt83 = ptrtoint ptr %5 to i64, !dbg !48
  %cusan_gepPtrInt84 = ptrtoint ptr %60 to i64, !dbg !48
  %cusan_isLocalShifted85 = lshr i64 %cusan_origPtrInt83, 48, !dbg !48
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !48
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !48
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !48
  %cusan_tagPart89 = lshr i64 %cusan_origPtrInt83, %cusan_dynOff88, !dbg !48
  %cusan_tag90 = and i64 %cusan_tagPart89, 63, !dbg !48
  %cusan_shiftBaseSize91 = add i64 %cusan_tag90, 3, !dbg !48
  %cusan_leastBits92 = xor i64 %cusan_origPtrInt83, %cusan_gepPtrInt84, !dbg !48
  %cusan_isInvalid93 = lshr i64 %cusan_leastBits92, %cusan_shiftBaseSize91, !dbg !48
  %cusan_isInvalidCmp94 = icmp ugt i64 %cusan_isInvalid93, 0, !dbg !48
  %cusan_isInvalidZExt95 = zext i1 %cusan_isInvalidCmp94 to i64, !dbg !48
  %cusan_isInvalidShifted96 = shl i64 %cusan_isInvalidZExt95, 63, !dbg !48
  %cusan_newGEPInt97 = or i64 %cusan_gepPtrInt84, %cusan_isInvalidShifted96, !dbg !48
  %cusan_newGEP98 = inttoptr i64 %cusan_newGEPInt97 to ptr, !dbg !48
  %cusan_ptrInt378 = ptrtoint ptr %cusan_newGEP98 to i64, !dbg !48
  %cusan_isInvalidPtr379 = icmp uge i64 %cusan_ptrInt378, -9223372036854775808, !dbg !48
  %cusan_rawPtrInt380 = and i64 %cusan_ptrInt378, -1152640029630136321, !dbg !48
  %cusan_rawPtr381 = inttoptr i64 %cusan_rawPtrInt380 to ptr, !dbg !48
  %cusan_isLocalShifted382 = lshr i64 %cusan_ptrInt378, 48, !dbg !48
  %cusan_isLocal383 = and i64 %cusan_isLocalShifted382, 1, !dbg !48
  %cusan_dynOff384 = mul i64 %cusan_isLocal383, 8, !dbg !48
  %cusan_dynOff385 = add i64 %cusan_dynOff384, 41, !dbg !48
  %cusan_ptrEpoch386 = lshr i64 %cusan_ptrInt378, 54, !dbg !48
  %cusan_ptrEpochCast387 = trunc i64 %cusan_ptrEpoch386 to i8, !dbg !48
  %cusan_isEpochInvalid388 = icmp ugt i8 %cusan_ptrEpochCast387, %cusan_epochRem, !dbg !48
  %cusan_isLocali1389 = trunc i64 %cusan_isLocal383 to i1, !dbg !48
  %cusan_isEpochInvalidOrPtr390 = and i1 %cusan_isEpochInvalid388, %cusan_isLocali1389, !dbg !48
  %cusan_tagPart391 = lshr i64 %cusan_ptrInt378, %cusan_dynOff385, !dbg !48
  %cusan_tag392 = and i64 %cusan_tagPart391, 63, !dbg !48
  %cusan_alignMask393 = shl i64 8, %cusan_tag392, !dbg !48
  %cusan_alignMask394 = sub i64 %cusan_alignMask393, 1, !dbg !48
  %cusan_alignMask395 = xor i64 %cusan_alignMask394, -1, !dbg !48
  %cusan_alignedPtrInt396 = and i64 %cusan_rawPtrInt380, %cusan_alignMask395, !dbg !48
  %cusan_alignedPtr397 = inttoptr i64 %cusan_alignedPtrInt396 to ptr, !dbg !48
  %cusan_exactSize398 = load i64, ptr %cusan_alignedPtr397, align 8, !dbg !48
  %cusan_bound399 = add i64 %cusan_rawPtrInt380, 4, !dbg !48
  %cusan_sizeBound400 = add i64 %cusan_alignedPtrInt396, %cusan_exactSize398, !dbg !48
  %cusan_isInvalid401 = icmp ugt i64 %cusan_bound399, %cusan_sizeBound400, !dbg !48
  %cusan_accessOff402 = sub i64 %cusan_rawPtrInt380, %cusan_alignedPtrInt396, !dbg !48
  %cusan_isInvalidLeft403 = icmp slt i64 %cusan_accessOff402, 8, !dbg !48
  %cusan_isInvalid404 = or i1 %cusan_isInvalid401, %cusan_isInvalidLeft403, !dbg !48
  %cusan_isInvalidFinal405 = or i1 %cusan_isInvalid404, %cusan_isInvalidPtr379, !dbg !48
  %cusan_isInvalidOrEpoch406 = or i1 %cusan_isInvalidFinal405, %cusan_isEpochInvalidOrPtr390, !dbg !48
  br i1 %cusan_isInvalidOrEpoch406, label %cusan_warn407, label %mem.cont408, !dbg !48, !prof !18

mem.cont408:                                      ; preds = %cusan_warn407, %.loopexit
  %61 = load float, ptr %cusan_rawPtr381, align 4, !dbg !48, !tbaa !31, !cusan_instrumented !13
  %62 = fmul contract float %1, %61, !dbg !49
  %63 = getelementptr inbounds float, ptr %7, i64 %58, !dbg !30
  %cusan_origPtrInt99 = ptrtoint ptr %7 to i64, !dbg !50
  %cusan_gepPtrInt100 = ptrtoint ptr %63 to i64, !dbg !50
  %cusan_isLocalShifted101 = lshr i64 %cusan_origPtrInt99, 48, !dbg !50
  %cusan_isLocal102 = and i64 %cusan_isLocalShifted101, 1, !dbg !50
  %cusan_dynOff103 = mul i64 %cusan_isLocal102, 8, !dbg !50
  %cusan_dynOff104 = add i64 %cusan_dynOff103, 41, !dbg !50
  %cusan_tagPart105 = lshr i64 %cusan_origPtrInt99, %cusan_dynOff104, !dbg !50
  %cusan_tag106 = and i64 %cusan_tagPart105, 63, !dbg !50
  %cusan_shiftBaseSize107 = add i64 %cusan_tag106, 3, !dbg !50
  %cusan_leastBits108 = xor i64 %cusan_origPtrInt99, %cusan_gepPtrInt100, !dbg !50
  %cusan_isInvalid109 = lshr i64 %cusan_leastBits108, %cusan_shiftBaseSize107, !dbg !50
  %cusan_isInvalidCmp110 = icmp ugt i64 %cusan_isInvalid109, 0, !dbg !50
  %cusan_isInvalidZExt111 = zext i1 %cusan_isInvalidCmp110 to i64, !dbg !50
  %cusan_isInvalidShifted112 = shl i64 %cusan_isInvalidZExt111, 63, !dbg !50
  %cusan_newGEPInt113 = or i64 %cusan_gepPtrInt100, %cusan_isInvalidShifted112, !dbg !50
  %cusan_newGEP114 = inttoptr i64 %cusan_newGEPInt113 to ptr, !dbg !50
  %64 = fmul contract float %2, %59, !dbg !50
  %65 = fadd contract float %64, %62, !dbg !51
  %cusan_ptrInt409 = ptrtoint ptr %cusan_newGEP114 to i64, !dbg !52
  %cusan_isInvalidPtr410 = icmp uge i64 %cusan_ptrInt409, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt411 = and i64 %cusan_ptrInt409, -1152640029630136321, !dbg !52
  %cusan_rawPtr412 = inttoptr i64 %cusan_rawPtrInt411 to ptr, !dbg !52
  %cusan_isLocalShifted413 = lshr i64 %cusan_ptrInt409, 48, !dbg !52
  %cusan_isLocal414 = and i64 %cusan_isLocalShifted413, 1, !dbg !52
  %cusan_dynOff415 = mul i64 %cusan_isLocal414, 8, !dbg !52
  %cusan_dynOff416 = add i64 %cusan_dynOff415, 41, !dbg !52
  %cusan_ptrEpoch417 = lshr i64 %cusan_ptrInt409, 54, !dbg !52
  %cusan_ptrEpochCast418 = trunc i64 %cusan_ptrEpoch417 to i8, !dbg !52
  %cusan_isEpochInvalid419 = icmp ugt i8 %cusan_ptrEpochCast418, %cusan_epochRem, !dbg !52
  %cusan_isLocali1420 = trunc i64 %cusan_isLocal414 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr421 = and i1 %cusan_isEpochInvalid419, %cusan_isLocali1420, !dbg !52
  %cusan_tagPart422 = lshr i64 %cusan_ptrInt409, %cusan_dynOff416, !dbg !52
  %cusan_tag423 = and i64 %cusan_tagPart422, 63, !dbg !52
  %cusan_alignMask424 = shl i64 8, %cusan_tag423, !dbg !52
  %cusan_alignMask425 = sub i64 %cusan_alignMask424, 1, !dbg !52
  %cusan_alignMask426 = xor i64 %cusan_alignMask425, -1, !dbg !52
  %cusan_alignedPtrInt427 = and i64 %cusan_rawPtrInt411, %cusan_alignMask426, !dbg !52
  %cusan_alignedPtr428 = inttoptr i64 %cusan_alignedPtrInt427 to ptr, !dbg !52
  %cusan_exactSize429 = load i64, ptr %cusan_alignedPtr428, align 8, !dbg !52
  %cusan_bound430 = add i64 %cusan_rawPtrInt411, 4, !dbg !52
  %cusan_sizeBound431 = add i64 %cusan_alignedPtrInt427, %cusan_exactSize429, !dbg !52
  %cusan_isInvalid432 = icmp ugt i64 %cusan_bound430, %cusan_sizeBound431, !dbg !52
  %cusan_accessOff433 = sub i64 %cusan_rawPtrInt411, %cusan_alignedPtrInt427, !dbg !52
  %cusan_isInvalidLeft434 = icmp slt i64 %cusan_accessOff433, 8, !dbg !52
  %cusan_isInvalid435 = or i1 %cusan_isInvalid432, %cusan_isInvalidLeft434, !dbg !52
  %cusan_isInvalidFinal436 = or i1 %cusan_isInvalid435, %cusan_isInvalidPtr410, !dbg !52
  %cusan_isInvalidOrEpoch437 = or i1 %cusan_isInvalidFinal436, %cusan_isEpochInvalidOrPtr421, !dbg !52
  br i1 %cusan_isInvalidOrEpoch437, label %cusan_warn438, label %mem.cont439, !dbg !52, !prof !18

mem.cont439:                                      ; preds = %cusan_warn438, %mem.cont408
  store float %65, ptr %cusan_rawPtr412, align 4, !dbg !52, !tbaa !31, !cusan_instrumented !13
  br label %66, !dbg !53

66:                                               ; preds = %mem.cont439, %mem.cont
  ret void, !dbg !54

cusan_warn:                                       ; preds = %8
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn128:                                    ; preds = %29
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !30, !cusan_instrumented !13
  br label %mem.cont129, !dbg !30

cusan_warn159:                                    ; preds = %38
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !36, !cusan_instrumented !13
  br label %mem.cont160, !dbg !36

cusan_warn190:                                    ; preds = %mem.cont160
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !37, !cusan_instrumented !13
  br label %mem.cont191, !dbg !37

cusan_warn221:                                    ; preds = %mem.cont191
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !13
  br label %mem.cont222, !dbg !39

cusan_warn252:                                    ; preds = %mem.cont222
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !13
  br label %mem.cont253, !dbg !39

cusan_warn283:                                    ; preds = %mem.cont253
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !13
  br label %mem.cont284, !dbg !40

cusan_warn314:                                    ; preds = %mem.cont284
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !41, !cusan_instrumented !13
  br label %mem.cont315, !dbg !41

cusan_warn345:                                    ; preds = %mem.cont315
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !13
  br label %mem.cont346, !dbg !43

cusan_warn376:                                    ; preds = %mem.cont346
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !13
  br label %mem.cont377, !dbg !43

cusan_warn407:                                    ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !48, !cusan_instrumented !13
  br label %mem.cont408, !dbg !48

cusan_warn438:                                    ; preds = %mem.cont408
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !13
  br label %mem.cont439, !dbg !52
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #2 {
cusan_exact_warning_bb:
  %7 = zext i1 %4 to i64
  %8 = zext i1 %5 to i64
  %9 = zext i1 %6 to i64
  %cusan_vaBuf = alloca [7 x i64], align 8
  store i64 %0, ptr %cusan_vaBuf, align 8, !cusan_inserted !13
  %cusan_printf1 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 8
  store i64 %1, ptr %cusan_printf1, align 8, !cusan_inserted !13
  %cusan_printf2 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 16
  store i64 %2, ptr %cusan_printf2, align 8, !cusan_inserted !13
  %cusan_printf3 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 24
  store i64 %3, ptr %cusan_printf3, align 8, !cusan_inserted !13
  %cusan_printf4 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 32
  store i64 %7, ptr %cusan_printf4, align 8, !cusan_inserted !13
  %cusan_printf5 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 40
  store i64 %8, ptr %cusan_printf5, align 8, !cusan_inserted !13
  %cusan_printf6 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 48
  store i64 %9, ptr %cusan_printf6, align 8, !cusan_inserted !13
  %10 = call i32 @vprintf(ptr nonnull @cusan_fmt, ptr nonnull %cusan_vaBuf)
  ret void
}

declare i32 @vprintf(ptr, ptr) local_unnamed_addr

; Function Attrs: alwaysinline
define void @cusan_dummy_warning() local_unnamed_addr #2 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { alwaysinline }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "gesummv.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/GESUMMV")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "gesummv_kernel", scope: !7, file: !7, line: 100, type: !12, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 103, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 103, column: 24, scope: !11)
!22 = !DILocation(line: 103, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 103, column: 37, scope: !11)
!26 = !DILocation(line: 103, column: 35, scope: !11)
!27 = !DILocation(line: 105, column: 9, scope: !11)
!28 = !DILocation(line: 107, column: 19, scope: !11)
!29 = !DILocation(line: 107, column: 5, scope: !11)
!30 = !DILocation(line: 111, column: 36, scope: !11)
!31 = !{!32, !32, i64 0}
!32 = !{!"float", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !DILocation(line: 108, column: 25, scope: !11)
!36 = !DILocation(line: 108, column: 17, scope: !11)
!37 = !DILocation(line: 108, column: 32, scope: !11)
!38 = !DILocation(line: 108, column: 30, scope: !11)
!39 = !DILocation(line: 108, column: 14, scope: !11)
!40 = !DILocation(line: 109, column: 15, scope: !11)
!41 = !DILocation(line: 109, column: 30, scope: !11)
!42 = !DILocation(line: 109, column: 28, scope: !11)
!43 = !DILocation(line: 109, column: 12, scope: !11)
!44 = !DILocation(line: 107, column: 29, scope: !11)
!45 = distinct !{!45, !29, !46, !47}
!46 = !DILocation(line: 110, column: 5, scope: !11)
!47 = !{!"llvm.loop.mustprogress"}
!48 = !DILocation(line: 111, column: 20, scope: !11)
!49 = !DILocation(line: 111, column: 18, scope: !11)
!50 = !DILocation(line: 111, column: 34, scope: !11)
!51 = !DILocation(line: 111, column: 27, scope: !11)
!52 = !DILocation(line: 111, column: 10, scope: !11)
!53 = !DILocation(line: 112, column: 3, scope: !11)
!54 = !DILocation(line: 113, column: 1, scope: !11)
