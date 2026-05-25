; ModuleID = './CN_cuda-sm_120.ll'
source_filename = "CN_cuda.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17ExecuteFirstLayerPdPiS0_S0_S_(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4) local_unnamed_addr #0 !dbg !11 {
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
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %8 = add i32 %7, %6, !dbg !14
  %9 = add i32 %cusan_tid_x, %8, !dbg !14
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %11 = mul i32 %cusan_blk_z, %10, !dbg !14
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %13 = add i32 %12, %11, !dbg !14
  %14 = add i32 %cusan_blk_x, %13, !dbg !14
  %15 = mul i32 %14, %blockSize, !dbg !14
  %16 = add i32 %9, %15, !dbg !14
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %17 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid99 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid99, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !14
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !19
  %20 = add nsw i32 %18, -2
  %21 = add nsw i32 %19, -2
  %22 = shl nuw nsw i32 %18, 5
  %23 = add nuw nsw i32 %22, %19
  %24 = add nuw nsw i32 %19, 2
  %25 = add nuw nsw i32 %18, 2
  br label %27, !dbg !22

26:                                               ; preds = %mem.cont113
  ret void, !dbg !23

27:                                               ; preds = %mem.cont113, %mem.cont
  %28 = phi i32 [ 0, %mem.cont ], [ %38, %mem.cont113 ]
  %29 = mul nuw nsw i32 %28, 75
  %30 = add nuw nsw i32 %29, 12
  %31 = add nuw nsw i32 %29, 37
  %32 = add nuw nsw i32 %29, 62
  br label %40, !dbg !24

33:                                               ; preds = %47
  %.lcssa.lcssa = phi double [ %.lcssa, %47 ], !dbg !25
  %34 = shl nuw nsw i32 %28, 10, !dbg !26
  %35 = add nuw nsw i32 %23, %34, !dbg !27
  %36 = zext nneg i32 %35 to i64, !dbg !28
  %37 = getelementptr inbounds nuw double, ptr %4, i64 %36, !dbg !28
  %cusan_origPtrInt = ptrtoint ptr %4 to i64, !dbg !29
  %cusan_gepPtrInt = ptrtoint ptr %37 to i64, !dbg !29
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !29
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !29
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !29
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !29
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !29
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !29
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !29
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !29
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !29
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !29
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !29
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !29
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !29
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !29
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !29
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !29
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !29
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !29
  %cusan_isLocalShifted100 = lshr i64 %cusan_ptrInt, 48, !dbg !29
  %cusan_isLocal101 = and i64 %cusan_isLocalShifted100, 1, !dbg !29
  %cusan_dynOff102 = mul i64 %cusan_isLocal101, 8, !dbg !29
  %cusan_dynOff103 = add i64 %cusan_dynOff102, 41, !dbg !29
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !29
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !29
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !29
  %cusan_isLocali1 = trunc i64 %cusan_isLocal101 to i1, !dbg !29
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !29
  %cusan_tagPart104 = lshr i64 %cusan_ptrInt, %cusan_dynOff103, !dbg !29
  %cusan_tag105 = and i64 %cusan_tagPart104, 63, !dbg !29
  %cusan_alignMask = shl i64 8, %cusan_tag105, !dbg !29
  %cusan_alignMask106 = sub i64 %cusan_alignMask, 1, !dbg !29
  %cusan_alignMask107 = xor i64 %cusan_alignMask106, -1, !dbg !29
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask107, !dbg !29
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !29
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !29
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !29
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !29
  %cusan_isInvalid108 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !29
  %cusan_accessOff109 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !29
  %cusan_isInvalidLeft110 = icmp slt i64 %cusan_accessOff109, 8, !dbg !29
  %cusan_isInvalid111 = or i1 %cusan_isInvalid108, %cusan_isInvalidLeft110, !dbg !29
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid111, %cusan_isInvalidPtr, !dbg !29
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !29
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn112, label %mem.cont113, !dbg !29, !prof !18

mem.cont113:                                      ; preds = %cusan_warn112, %33
  store double %.lcssa.lcssa, ptr %cusan_rawPtr, align 8, !dbg !29, !tbaa !30, !cusan_instrumented !13
  %38 = add nuw nsw i32 %28, 1, !dbg !34
  %39 = icmp eq i32 %38, 32, !dbg !35
  br i1 %39, label %26, label %27, !dbg !22, !llvm.loop !36

40:                                               ; preds = %47, %27
  %41 = phi double [ 0.000000e+00, %27 ], [ %.lcssa, %47 ]
  %42 = phi i32 [ %20, %27 ], [ %48, %47 ]
  %43 = sub nsw i32 %42, %18
  %44 = mul nsw i32 %43, 5
  %45 = icmp sgt i32 %42, 31
  %46 = shl i32 %42, 5
  br label %50, !dbg !39

47:                                               ; preds = %89
  %.lcssa = phi double [ %91, %89 ], !dbg !25
  %48 = add nsw i32 %42, 1, !dbg !40
  %49 = icmp eq i32 %42, %25, !dbg !41
  br i1 %49, label %33, label %40, !dbg !24, !llvm.loop !42

50:                                               ; preds = %89, %40
  %51 = phi double [ %41, %40 ], [ %91, %89 ]
  %52 = phi i32 [ %21, %40 ], [ %92, %89 ]
  %53 = or i32 %52, %42, !dbg !44
  %54 = icmp slt i32 %53, 0, !dbg !44
  %55 = icmp sgt i32 %52, 31
  %56 = or i1 %45, %55
  %57 = or i1 %54, %56, !dbg !44
  br i1 %57, label %89, label %58, !dbg !44

58:                                               ; preds = %50
  %59 = sub nsw i32 %52, %19, !dbg !45
  %60 = add nsw i32 %59, %44, !dbg !46
  %61 = add i32 %52, %46, !dbg !47
  %62 = sext i32 %61 to i64, !dbg !48
  %63 = getelementptr inbounds i32, ptr %1, i64 %62, !dbg !48
  %cusan_origPtrInt3 = ptrtoint ptr %1 to i64, !dbg !48
  %cusan_gepPtrInt4 = ptrtoint ptr %63 to i64, !dbg !48
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !48
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !48
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !48
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !48
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !48
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !48
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !48
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !48
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !48
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !48
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !48
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !48
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !48
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !48
  %cusan_ptrInt114 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !48
  %cusan_isInvalidPtr115 = icmp uge i64 %cusan_ptrInt114, -9223372036854775808, !dbg !48
  %cusan_rawPtrInt116 = and i64 %cusan_ptrInt114, -1152640029630136321, !dbg !48
  %cusan_rawPtr117 = inttoptr i64 %cusan_rawPtrInt116 to ptr, !dbg !48
  %cusan_isLocalShifted118 = lshr i64 %cusan_ptrInt114, 48, !dbg !48
  %cusan_isLocal119 = and i64 %cusan_isLocalShifted118, 1, !dbg !48
  %cusan_dynOff120 = mul i64 %cusan_isLocal119, 8, !dbg !48
  %cusan_dynOff121 = add i64 %cusan_dynOff120, 41, !dbg !48
  %cusan_ptrEpoch122 = lshr i64 %cusan_ptrInt114, 54, !dbg !48
  %cusan_ptrEpochCast123 = trunc i64 %cusan_ptrEpoch122 to i8, !dbg !48
  %cusan_isEpochInvalid124 = icmp ugt i8 %cusan_ptrEpochCast123, %cusan_epochRem, !dbg !48
  %cusan_isLocali1125 = trunc i64 %cusan_isLocal119 to i1, !dbg !48
  %cusan_isEpochInvalidOrPtr126 = and i1 %cusan_isEpochInvalid124, %cusan_isLocali1125, !dbg !48
  %cusan_tagPart127 = lshr i64 %cusan_ptrInt114, %cusan_dynOff121, !dbg !48
  %cusan_tag128 = and i64 %cusan_tagPart127, 63, !dbg !48
  %cusan_alignMask129 = shl i64 8, %cusan_tag128, !dbg !48
  %cusan_alignMask130 = sub i64 %cusan_alignMask129, 1, !dbg !48
  %cusan_alignMask131 = xor i64 %cusan_alignMask130, -1, !dbg !48
  %cusan_alignedPtrInt132 = and i64 %cusan_rawPtrInt116, %cusan_alignMask131, !dbg !48
  %cusan_alignedPtr133 = inttoptr i64 %cusan_alignedPtrInt132 to ptr, !dbg !48
  %cusan_exactSize134 = load i64, ptr %cusan_alignedPtr133, align 8, !dbg !48
  %cusan_bound135 = add i64 %cusan_rawPtrInt116, 4, !dbg !48
  %cusan_sizeBound136 = add i64 %cusan_alignedPtrInt132, %cusan_exactSize134, !dbg !48
  %cusan_isInvalid137 = icmp ugt i64 %cusan_bound135, %cusan_sizeBound136, !dbg !48
  %cusan_accessOff138 = sub i64 %cusan_rawPtrInt116, %cusan_alignedPtrInt132, !dbg !48
  %cusan_isInvalidLeft139 = icmp slt i64 %cusan_accessOff138, 8, !dbg !48
  %cusan_isInvalid140 = or i1 %cusan_isInvalid137, %cusan_isInvalidLeft139, !dbg !48
  %cusan_isInvalidFinal141 = or i1 %cusan_isInvalid140, %cusan_isInvalidPtr115, !dbg !48
  %cusan_isInvalidOrEpoch142 = or i1 %cusan_isInvalidFinal141, %cusan_isEpochInvalidOrPtr126, !dbg !48
  br i1 %cusan_isInvalidOrEpoch142, label %cusan_warn143, label %mem.cont144, !dbg !48, !prof !18

mem.cont144:                                      ; preds = %cusan_warn143, %58
  %64 = load i32, ptr %cusan_rawPtr117, align 4, !dbg !48, !tbaa !49, !cusan_instrumented !13
  %65 = sitofp i32 %64 to double, !dbg !48
  %66 = add nsw i32 %30, %60, !dbg !51
  %67 = sext i32 %66 to i64, !dbg !52
  %68 = getelementptr inbounds double, ptr %0, i64 %67, !dbg !52
  %cusan_origPtrInt19 = ptrtoint ptr %0 to i64, !dbg !52
  %cusan_gepPtrInt20 = ptrtoint ptr %68 to i64, !dbg !52
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !52
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !52
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !52
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !52
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !52
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !52
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !52
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !52
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !52
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !52
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !52
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !52
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !52
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !52
  %cusan_ptrInt145 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !52
  %cusan_isInvalidPtr146 = icmp uge i64 %cusan_ptrInt145, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt147 = and i64 %cusan_ptrInt145, -1152640029630136321, !dbg !52
  %cusan_rawPtr148 = inttoptr i64 %cusan_rawPtrInt147 to ptr, !dbg !52
  %cusan_isLocalShifted149 = lshr i64 %cusan_ptrInt145, 48, !dbg !52
  %cusan_isLocal150 = and i64 %cusan_isLocalShifted149, 1, !dbg !52
  %cusan_dynOff151 = mul i64 %cusan_isLocal150, 8, !dbg !52
  %cusan_dynOff152 = add i64 %cusan_dynOff151, 41, !dbg !52
  %cusan_ptrEpoch153 = lshr i64 %cusan_ptrInt145, 54, !dbg !52
  %cusan_ptrEpochCast154 = trunc i64 %cusan_ptrEpoch153 to i8, !dbg !52
  %cusan_isEpochInvalid155 = icmp ugt i8 %cusan_ptrEpochCast154, %cusan_epochRem, !dbg !52
  %cusan_isLocali1156 = trunc i64 %cusan_isLocal150 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr157 = and i1 %cusan_isEpochInvalid155, %cusan_isLocali1156, !dbg !52
  %cusan_tagPart158 = lshr i64 %cusan_ptrInt145, %cusan_dynOff152, !dbg !52
  %cusan_tag159 = and i64 %cusan_tagPart158, 63, !dbg !52
  %cusan_alignMask160 = shl i64 8, %cusan_tag159, !dbg !52
  %cusan_alignMask161 = sub i64 %cusan_alignMask160, 1, !dbg !52
  %cusan_alignMask162 = xor i64 %cusan_alignMask161, -1, !dbg !52
  %cusan_alignedPtrInt163 = and i64 %cusan_rawPtrInt147, %cusan_alignMask162, !dbg !52
  %cusan_alignedPtr164 = inttoptr i64 %cusan_alignedPtrInt163 to ptr, !dbg !52
  %cusan_exactSize165 = load i64, ptr %cusan_alignedPtr164, align 8, !dbg !52
  %cusan_bound166 = add i64 %cusan_rawPtrInt147, 8, !dbg !52
  %cusan_sizeBound167 = add i64 %cusan_alignedPtrInt163, %cusan_exactSize165, !dbg !52
  %cusan_isInvalid168 = icmp ugt i64 %cusan_bound166, %cusan_sizeBound167, !dbg !52
  %cusan_accessOff169 = sub i64 %cusan_rawPtrInt147, %cusan_alignedPtrInt163, !dbg !52
  %cusan_isInvalidLeft170 = icmp slt i64 %cusan_accessOff169, 8, !dbg !52
  %cusan_isInvalid171 = or i1 %cusan_isInvalid168, %cusan_isInvalidLeft170, !dbg !52
  %cusan_isInvalidFinal172 = or i1 %cusan_isInvalid171, %cusan_isInvalidPtr146, !dbg !52
  %cusan_isInvalidOrEpoch173 = or i1 %cusan_isInvalidFinal172, %cusan_isEpochInvalidOrPtr157, !dbg !52
  br i1 %cusan_isInvalidOrEpoch173, label %cusan_warn174, label %mem.cont175, !dbg !52, !prof !18

mem.cont175:                                      ; preds = %cusan_warn174, %mem.cont144
  %69 = load double, ptr %cusan_rawPtr148, align 8, !dbg !52, !tbaa !30, !cusan_instrumented !13
  %70 = fmul contract double %69, %65, !dbg !53
  %71 = getelementptr inbounds i32, ptr %2, i64 %62, !dbg !54
  %cusan_origPtrInt35 = ptrtoint ptr %2 to i64, !dbg !54
  %cusan_gepPtrInt36 = ptrtoint ptr %71 to i64, !dbg !54
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !54
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !54
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !54
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !54
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !54
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !54
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !54
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !54
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !54
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !54
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !54
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !54
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !54
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !54
  %cusan_ptrInt176 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !54
  %cusan_isInvalidPtr177 = icmp uge i64 %cusan_ptrInt176, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt178 = and i64 %cusan_ptrInt176, -1152640029630136321, !dbg !54
  %cusan_rawPtr179 = inttoptr i64 %cusan_rawPtrInt178 to ptr, !dbg !54
  %cusan_isLocalShifted180 = lshr i64 %cusan_ptrInt176, 48, !dbg !54
  %cusan_isLocal181 = and i64 %cusan_isLocalShifted180, 1, !dbg !54
  %cusan_dynOff182 = mul i64 %cusan_isLocal181, 8, !dbg !54
  %cusan_dynOff183 = add i64 %cusan_dynOff182, 41, !dbg !54
  %cusan_ptrEpoch184 = lshr i64 %cusan_ptrInt176, 54, !dbg !54
  %cusan_ptrEpochCast185 = trunc i64 %cusan_ptrEpoch184 to i8, !dbg !54
  %cusan_isEpochInvalid186 = icmp ugt i8 %cusan_ptrEpochCast185, %cusan_epochRem, !dbg !54
  %cusan_isLocali1187 = trunc i64 %cusan_isLocal181 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr188 = and i1 %cusan_isEpochInvalid186, %cusan_isLocali1187, !dbg !54
  %cusan_tagPart189 = lshr i64 %cusan_ptrInt176, %cusan_dynOff183, !dbg !54
  %cusan_tag190 = and i64 %cusan_tagPart189, 63, !dbg !54
  %cusan_alignMask191 = shl i64 8, %cusan_tag190, !dbg !54
  %cusan_alignMask192 = sub i64 %cusan_alignMask191, 1, !dbg !54
  %cusan_alignMask193 = xor i64 %cusan_alignMask192, -1, !dbg !54
  %cusan_alignedPtrInt194 = and i64 %cusan_rawPtrInt178, %cusan_alignMask193, !dbg !54
  %cusan_alignedPtr195 = inttoptr i64 %cusan_alignedPtrInt194 to ptr, !dbg !54
  %cusan_exactSize196 = load i64, ptr %cusan_alignedPtr195, align 8, !dbg !54
  %cusan_bound197 = add i64 %cusan_rawPtrInt178, 4, !dbg !54
  %cusan_sizeBound198 = add i64 %cusan_alignedPtrInt194, %cusan_exactSize196, !dbg !54
  %cusan_isInvalid199 = icmp ugt i64 %cusan_bound197, %cusan_sizeBound198, !dbg !54
  %cusan_accessOff200 = sub i64 %cusan_rawPtrInt178, %cusan_alignedPtrInt194, !dbg !54
  %cusan_isInvalidLeft201 = icmp slt i64 %cusan_accessOff200, 8, !dbg !54
  %cusan_isInvalid202 = or i1 %cusan_isInvalid199, %cusan_isInvalidLeft201, !dbg !54
  %cusan_isInvalidFinal203 = or i1 %cusan_isInvalid202, %cusan_isInvalidPtr177, !dbg !54
  %cusan_isInvalidOrEpoch204 = or i1 %cusan_isInvalidFinal203, %cusan_isEpochInvalidOrPtr188, !dbg !54
  br i1 %cusan_isInvalidOrEpoch204, label %cusan_warn205, label %mem.cont206, !dbg !54, !prof !18

mem.cont206:                                      ; preds = %cusan_warn205, %mem.cont175
  %72 = load i32, ptr %cusan_rawPtr179, align 4, !dbg !54, !tbaa !49, !cusan_instrumented !13
  %73 = sitofp i32 %72 to double, !dbg !54
  %74 = add nsw i32 %31, %60, !dbg !55
  %75 = sext i32 %74 to i64, !dbg !56
  %76 = getelementptr inbounds double, ptr %0, i64 %75, !dbg !56
  %cusan_origPtrInt51 = ptrtoint ptr %0 to i64, !dbg !56
  %cusan_gepPtrInt52 = ptrtoint ptr %76 to i64, !dbg !56
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !56
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !56
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !56
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !56
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !56
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !56
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !56
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !56
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !56
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !56
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !56
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !56
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !56
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !56
  %cusan_ptrInt207 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !56
  %cusan_isInvalidPtr208 = icmp uge i64 %cusan_ptrInt207, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt209 = and i64 %cusan_ptrInt207, -1152640029630136321, !dbg !56
  %cusan_rawPtr210 = inttoptr i64 %cusan_rawPtrInt209 to ptr, !dbg !56
  %cusan_isLocalShifted211 = lshr i64 %cusan_ptrInt207, 48, !dbg !56
  %cusan_isLocal212 = and i64 %cusan_isLocalShifted211, 1, !dbg !56
  %cusan_dynOff213 = mul i64 %cusan_isLocal212, 8, !dbg !56
  %cusan_dynOff214 = add i64 %cusan_dynOff213, 41, !dbg !56
  %cusan_ptrEpoch215 = lshr i64 %cusan_ptrInt207, 54, !dbg !56
  %cusan_ptrEpochCast216 = trunc i64 %cusan_ptrEpoch215 to i8, !dbg !56
  %cusan_isEpochInvalid217 = icmp ugt i8 %cusan_ptrEpochCast216, %cusan_epochRem, !dbg !56
  %cusan_isLocali1218 = trunc i64 %cusan_isLocal212 to i1, !dbg !56
  %cusan_isEpochInvalidOrPtr219 = and i1 %cusan_isEpochInvalid217, %cusan_isLocali1218, !dbg !56
  %cusan_tagPart220 = lshr i64 %cusan_ptrInt207, %cusan_dynOff214, !dbg !56
  %cusan_tag221 = and i64 %cusan_tagPart220, 63, !dbg !56
  %cusan_alignMask222 = shl i64 8, %cusan_tag221, !dbg !56
  %cusan_alignMask223 = sub i64 %cusan_alignMask222, 1, !dbg !56
  %cusan_alignMask224 = xor i64 %cusan_alignMask223, -1, !dbg !56
  %cusan_alignedPtrInt225 = and i64 %cusan_rawPtrInt209, %cusan_alignMask224, !dbg !56
  %cusan_alignedPtr226 = inttoptr i64 %cusan_alignedPtrInt225 to ptr, !dbg !56
  %cusan_exactSize227 = load i64, ptr %cusan_alignedPtr226, align 8, !dbg !56
  %cusan_bound228 = add i64 %cusan_rawPtrInt209, 8, !dbg !56
  %cusan_sizeBound229 = add i64 %cusan_alignedPtrInt225, %cusan_exactSize227, !dbg !56
  %cusan_isInvalid230 = icmp ugt i64 %cusan_bound228, %cusan_sizeBound229, !dbg !56
  %cusan_accessOff231 = sub i64 %cusan_rawPtrInt209, %cusan_alignedPtrInt225, !dbg !56
  %cusan_isInvalidLeft232 = icmp slt i64 %cusan_accessOff231, 8, !dbg !56
  %cusan_isInvalid233 = or i1 %cusan_isInvalid230, %cusan_isInvalidLeft232, !dbg !56
  %cusan_isInvalidFinal234 = or i1 %cusan_isInvalid233, %cusan_isInvalidPtr208, !dbg !56
  %cusan_isInvalidOrEpoch235 = or i1 %cusan_isInvalidFinal234, %cusan_isEpochInvalidOrPtr219, !dbg !56
  br i1 %cusan_isInvalidOrEpoch235, label %cusan_warn236, label %mem.cont237, !dbg !56, !prof !18

mem.cont237:                                      ; preds = %cusan_warn236, %mem.cont206
  %77 = load double, ptr %cusan_rawPtr210, align 8, !dbg !56, !tbaa !30, !cusan_instrumented !13
  %78 = fmul contract double %77, %73, !dbg !57
  %79 = fadd contract double %70, %78, !dbg !58
  %80 = getelementptr inbounds i32, ptr %3, i64 %62, !dbg !59
  %cusan_origPtrInt67 = ptrtoint ptr %3 to i64, !dbg !59
  %cusan_gepPtrInt68 = ptrtoint ptr %80 to i64, !dbg !59
  %cusan_isLocalShifted69 = lshr i64 %cusan_origPtrInt67, 48, !dbg !59
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !59
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !59
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !59
  %cusan_tagPart73 = lshr i64 %cusan_origPtrInt67, %cusan_dynOff72, !dbg !59
  %cusan_tag74 = and i64 %cusan_tagPart73, 63, !dbg !59
  %cusan_shiftBaseSize75 = add i64 %cusan_tag74, 3, !dbg !59
  %cusan_leastBits76 = xor i64 %cusan_origPtrInt67, %cusan_gepPtrInt68, !dbg !59
  %cusan_isInvalid77 = lshr i64 %cusan_leastBits76, %cusan_shiftBaseSize75, !dbg !59
  %cusan_isInvalidCmp78 = icmp ugt i64 %cusan_isInvalid77, 0, !dbg !59
  %cusan_isInvalidZExt79 = zext i1 %cusan_isInvalidCmp78 to i64, !dbg !59
  %cusan_isInvalidShifted80 = shl i64 %cusan_isInvalidZExt79, 63, !dbg !59
  %cusan_newGEPInt81 = or i64 %cusan_gepPtrInt68, %cusan_isInvalidShifted80, !dbg !59
  %cusan_newGEP82 = inttoptr i64 %cusan_newGEPInt81 to ptr, !dbg !59
  %cusan_ptrInt238 = ptrtoint ptr %cusan_newGEP82 to i64, !dbg !59
  %cusan_isInvalidPtr239 = icmp uge i64 %cusan_ptrInt238, -9223372036854775808, !dbg !59
  %cusan_rawPtrInt240 = and i64 %cusan_ptrInt238, -1152640029630136321, !dbg !59
  %cusan_rawPtr241 = inttoptr i64 %cusan_rawPtrInt240 to ptr, !dbg !59
  %cusan_isLocalShifted242 = lshr i64 %cusan_ptrInt238, 48, !dbg !59
  %cusan_isLocal243 = and i64 %cusan_isLocalShifted242, 1, !dbg !59
  %cusan_dynOff244 = mul i64 %cusan_isLocal243, 8, !dbg !59
  %cusan_dynOff245 = add i64 %cusan_dynOff244, 41, !dbg !59
  %cusan_ptrEpoch246 = lshr i64 %cusan_ptrInt238, 54, !dbg !59
  %cusan_ptrEpochCast247 = trunc i64 %cusan_ptrEpoch246 to i8, !dbg !59
  %cusan_isEpochInvalid248 = icmp ugt i8 %cusan_ptrEpochCast247, %cusan_epochRem, !dbg !59
  %cusan_isLocali1249 = trunc i64 %cusan_isLocal243 to i1, !dbg !59
  %cusan_isEpochInvalidOrPtr250 = and i1 %cusan_isEpochInvalid248, %cusan_isLocali1249, !dbg !59
  %cusan_tagPart251 = lshr i64 %cusan_ptrInt238, %cusan_dynOff245, !dbg !59
  %cusan_tag252 = and i64 %cusan_tagPart251, 63, !dbg !59
  %cusan_alignMask253 = shl i64 8, %cusan_tag252, !dbg !59
  %cusan_alignMask254 = sub i64 %cusan_alignMask253, 1, !dbg !59
  %cusan_alignMask255 = xor i64 %cusan_alignMask254, -1, !dbg !59
  %cusan_alignedPtrInt256 = and i64 %cusan_rawPtrInt240, %cusan_alignMask255, !dbg !59
  %cusan_alignedPtr257 = inttoptr i64 %cusan_alignedPtrInt256 to ptr, !dbg !59
  %cusan_exactSize258 = load i64, ptr %cusan_alignedPtr257, align 8, !dbg !59
  %cusan_bound259 = add i64 %cusan_rawPtrInt240, 4, !dbg !59
  %cusan_sizeBound260 = add i64 %cusan_alignedPtrInt256, %cusan_exactSize258, !dbg !59
  %cusan_isInvalid261 = icmp ugt i64 %cusan_bound259, %cusan_sizeBound260, !dbg !59
  %cusan_accessOff262 = sub i64 %cusan_rawPtrInt240, %cusan_alignedPtrInt256, !dbg !59
  %cusan_isInvalidLeft263 = icmp slt i64 %cusan_accessOff262, 8, !dbg !59
  %cusan_isInvalid264 = or i1 %cusan_isInvalid261, %cusan_isInvalidLeft263, !dbg !59
  %cusan_isInvalidFinal265 = or i1 %cusan_isInvalid264, %cusan_isInvalidPtr239, !dbg !59
  %cusan_isInvalidOrEpoch266 = or i1 %cusan_isInvalidFinal265, %cusan_isEpochInvalidOrPtr250, !dbg !59
  br i1 %cusan_isInvalidOrEpoch266, label %cusan_warn267, label %mem.cont268, !dbg !59, !prof !18

mem.cont268:                                      ; preds = %cusan_warn267, %mem.cont237
  %81 = load i32, ptr %cusan_rawPtr241, align 4, !dbg !59, !tbaa !49, !cusan_instrumented !13
  %82 = sitofp i32 %81 to double, !dbg !59
  %83 = add nsw i32 %32, %60, !dbg !60
  %84 = sext i32 %83 to i64, !dbg !61
  %85 = getelementptr inbounds double, ptr %0, i64 %84, !dbg !61
  %cusan_origPtrInt83 = ptrtoint ptr %0 to i64, !dbg !61
  %cusan_gepPtrInt84 = ptrtoint ptr %85 to i64, !dbg !61
  %cusan_isLocalShifted85 = lshr i64 %cusan_origPtrInt83, 48, !dbg !61
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !61
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !61
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !61
  %cusan_tagPart89 = lshr i64 %cusan_origPtrInt83, %cusan_dynOff88, !dbg !61
  %cusan_tag90 = and i64 %cusan_tagPart89, 63, !dbg !61
  %cusan_shiftBaseSize91 = add i64 %cusan_tag90, 3, !dbg !61
  %cusan_leastBits92 = xor i64 %cusan_origPtrInt83, %cusan_gepPtrInt84, !dbg !61
  %cusan_isInvalid93 = lshr i64 %cusan_leastBits92, %cusan_shiftBaseSize91, !dbg !61
  %cusan_isInvalidCmp94 = icmp ugt i64 %cusan_isInvalid93, 0, !dbg !61
  %cusan_isInvalidZExt95 = zext i1 %cusan_isInvalidCmp94 to i64, !dbg !61
  %cusan_isInvalidShifted96 = shl i64 %cusan_isInvalidZExt95, 63, !dbg !61
  %cusan_newGEPInt97 = or i64 %cusan_gepPtrInt84, %cusan_isInvalidShifted96, !dbg !61
  %cusan_newGEP98 = inttoptr i64 %cusan_newGEPInt97 to ptr, !dbg !61
  %cusan_ptrInt269 = ptrtoint ptr %cusan_newGEP98 to i64, !dbg !61
  %cusan_isInvalidPtr270 = icmp uge i64 %cusan_ptrInt269, -9223372036854775808, !dbg !61
  %cusan_rawPtrInt271 = and i64 %cusan_ptrInt269, -1152640029630136321, !dbg !61
  %cusan_rawPtr272 = inttoptr i64 %cusan_rawPtrInt271 to ptr, !dbg !61
  %cusan_isLocalShifted273 = lshr i64 %cusan_ptrInt269, 48, !dbg !61
  %cusan_isLocal274 = and i64 %cusan_isLocalShifted273, 1, !dbg !61
  %cusan_dynOff275 = mul i64 %cusan_isLocal274, 8, !dbg !61
  %cusan_dynOff276 = add i64 %cusan_dynOff275, 41, !dbg !61
  %cusan_ptrEpoch277 = lshr i64 %cusan_ptrInt269, 54, !dbg !61
  %cusan_ptrEpochCast278 = trunc i64 %cusan_ptrEpoch277 to i8, !dbg !61
  %cusan_isEpochInvalid279 = icmp ugt i8 %cusan_ptrEpochCast278, %cusan_epochRem, !dbg !61
  %cusan_isLocali1280 = trunc i64 %cusan_isLocal274 to i1, !dbg !61
  %cusan_isEpochInvalidOrPtr281 = and i1 %cusan_isEpochInvalid279, %cusan_isLocali1280, !dbg !61
  %cusan_tagPart282 = lshr i64 %cusan_ptrInt269, %cusan_dynOff276, !dbg !61
  %cusan_tag283 = and i64 %cusan_tagPart282, 63, !dbg !61
  %cusan_alignMask284 = shl i64 8, %cusan_tag283, !dbg !61
  %cusan_alignMask285 = sub i64 %cusan_alignMask284, 1, !dbg !61
  %cusan_alignMask286 = xor i64 %cusan_alignMask285, -1, !dbg !61
  %cusan_alignedPtrInt287 = and i64 %cusan_rawPtrInt271, %cusan_alignMask286, !dbg !61
  %cusan_alignedPtr288 = inttoptr i64 %cusan_alignedPtrInt287 to ptr, !dbg !61
  %cusan_exactSize289 = load i64, ptr %cusan_alignedPtr288, align 8, !dbg !61
  %cusan_bound290 = add i64 %cusan_rawPtrInt271, 8, !dbg !61
  %cusan_sizeBound291 = add i64 %cusan_alignedPtrInt287, %cusan_exactSize289, !dbg !61
  %cusan_isInvalid292 = icmp ugt i64 %cusan_bound290, %cusan_sizeBound291, !dbg !61
  %cusan_accessOff293 = sub i64 %cusan_rawPtrInt271, %cusan_alignedPtrInt287, !dbg !61
  %cusan_isInvalidLeft294 = icmp slt i64 %cusan_accessOff293, 8, !dbg !61
  %cusan_isInvalid295 = or i1 %cusan_isInvalid292, %cusan_isInvalidLeft294, !dbg !61
  %cusan_isInvalidFinal296 = or i1 %cusan_isInvalid295, %cusan_isInvalidPtr270, !dbg !61
  %cusan_isInvalidOrEpoch297 = or i1 %cusan_isInvalidFinal296, %cusan_isEpochInvalidOrPtr281, !dbg !61
  br i1 %cusan_isInvalidOrEpoch297, label %cusan_warn298, label %mem.cont299, !dbg !61, !prof !18

mem.cont299:                                      ; preds = %cusan_warn298, %mem.cont268
  %86 = load double, ptr %cusan_rawPtr272, align 8, !dbg !61, !tbaa !30, !cusan_instrumented !13
  %87 = fmul contract double %86, %82, !dbg !62
  %88 = fadd contract double %79, %87, !dbg !63
  br label %89

89:                                               ; preds = %mem.cont299, %50
  %90 = phi double [ %88, %mem.cont299 ], [ 0.000000e+00, %50 ]
  %91 = fadd contract double %51, %90, !dbg !25
  %92 = add nsw i32 %52, 1, !dbg !64
  %93 = icmp eq i32 %52, %24, !dbg !65
  br i1 %93, label %47, label %50, !dbg !39, !llvm.loop !66

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn112:                                    ; preds = %33
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !29, !cusan_instrumented !13
  br label %mem.cont113, !dbg !29

cusan_warn143:                                    ; preds = %58
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !48, !cusan_instrumented !13
  br label %mem.cont144, !dbg !48

cusan_warn174:                                    ; preds = %mem.cont144
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !13
  br label %mem.cont175, !dbg !52

cusan_warn205:                                    ; preds = %mem.cont175
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !13
  br label %mem.cont206, !dbg !54

cusan_warn236:                                    ; preds = %mem.cont206
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !56, !cusan_instrumented !13
  br label %mem.cont237, !dbg !56

cusan_warn267:                                    ; preds = %mem.cont237
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !13
  br label %mem.cont268, !dbg !59

cusan_warn298:                                    ; preds = %mem.cont268
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !61, !cusan_instrumented !13
  br label %mem.cont299, !dbg !61
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18ExecuteSecondLayerPdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !68 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !69
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !69
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !69
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !69
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !69
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !69
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !69
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !69
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !69
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !69
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !69
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !69
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !69
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !69
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !69
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !69
  %6 = add i32 %5, %4, !dbg !69
  %7 = add i32 %cusan_tid_x, %6, !dbg !69
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !69
  %9 = mul i32 %cusan_blk_z, %8, !dbg !69
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !69
  %11 = add i32 %10, %9, !dbg !69
  %12 = add i32 %cusan_blk_x, %11, !dbg !69
  %13 = mul i32 %12, %blockSize, !dbg !69
  %14 = add i32 %7, %13, !dbg !69
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !69
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !69
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !69
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !69
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !69
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !69
  %15 = add i64 %cusan_lowerV, 1, !dbg !69
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !69
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !69
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !69
  %cusan_isInvalid170 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !69
  br i1 %cusan_isInvalid170, label %cusan_warn, label %mem.cont, !dbg !69, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !69
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !69
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !69
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !69
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !71
  %18 = or i32 %16, %17
  %19 = icmp samesign ult i32 %18, 16
  %20 = add nsw i32 %16, -2
  %21 = add nsw i32 %17, -2
  %22 = shl nuw nsw i32 %16, 4
  %23 = add nuw nsw i32 %22, %17
  %24 = icmp samesign ugt i32 %17, 17
  %25 = add nsw i32 %17, -1
  %26 = icmp samesign ugt i32 %17, 16
  %27 = icmp samesign ugt i32 %17, 15
  %28 = add nuw nsw i32 %17, 1
  %29 = icmp samesign ugt i32 %17, 14
  %30 = add nuw nsw i32 %17, 2
  %31 = icmp samesign ugt i32 %17, 13
  %32 = add nuw nsw i32 %16, 2
  br label %33, !dbg !73

33:                                               ; preds = %mem.cont184, %mem.cont
  %34 = phi i32 [ 0, %mem.cont ], [ %45, %mem.cont184 ]
  %35 = mul nuw nsw i32 %34, 800
  %reass.sub = sub nsw i32 %35, %17
  %36 = add nsw i32 %reass.sub, 12
  br label %47, !dbg !74

37:                                               ; preds = %mem.cont184
  ret void, !dbg !75

38:                                               ; preds = %147
  %.lcssa8 = phi double [ %148, %147 ], !dbg !76
  %39 = fcmp contract olt double %.lcssa8, 0.000000e+00, !dbg !77
  %40 = select i1 %39, double 0.000000e+00, double %.lcssa8, !dbg !77
  %41 = shl nuw nsw i32 %34, 8, !dbg !78
  %42 = add nuw nsw i32 %23, %41, !dbg !79
  %43 = zext nneg i32 %42 to i64, !dbg !80
  %44 = getelementptr inbounds nuw double, ptr %1, i64 %43, !dbg !80
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !81
  %cusan_gepPtrInt = ptrtoint ptr %44 to i64, !dbg !81
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !81
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !81
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !81
  %cusan_dynOff9 = add i64 %cusan_dynOff, 41, !dbg !81
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff9, !dbg !81
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !81
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !81
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !81
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !81
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !81
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !81
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !81
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !81
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !81
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !81
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !81
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !81
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !81
  %cusan_isLocalShifted171 = lshr i64 %cusan_ptrInt, 48, !dbg !81
  %cusan_isLocal172 = and i64 %cusan_isLocalShifted171, 1, !dbg !81
  %cusan_dynOff173 = mul i64 %cusan_isLocal172, 8, !dbg !81
  %cusan_dynOff174 = add i64 %cusan_dynOff173, 41, !dbg !81
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !81
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !81
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !81
  %cusan_isLocali1 = trunc i64 %cusan_isLocal172 to i1, !dbg !81
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !81
  %cusan_tagPart175 = lshr i64 %cusan_ptrInt, %cusan_dynOff174, !dbg !81
  %cusan_tag176 = and i64 %cusan_tagPart175, 63, !dbg !81
  %cusan_alignMask = shl i64 8, %cusan_tag176, !dbg !81
  %cusan_alignMask177 = sub i64 %cusan_alignMask, 1, !dbg !81
  %cusan_alignMask178 = xor i64 %cusan_alignMask177, -1, !dbg !81
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask178, !dbg !81
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !81
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !81
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !81
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !81
  %cusan_isInvalid179 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !81
  %cusan_accessOff180 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !81
  %cusan_isInvalidLeft181 = icmp slt i64 %cusan_accessOff180, 8, !dbg !81
  %cusan_isInvalid182 = or i1 %cusan_isInvalid179, %cusan_isInvalidLeft181, !dbg !81
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid182, %cusan_isInvalidPtr, !dbg !81
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !81
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn183, label %mem.cont184, !dbg !81, !prof !18

mem.cont184:                                      ; preds = %cusan_warn183, %38
  store double %40, ptr %cusan_rawPtr, align 8, !dbg !81, !tbaa !30, !cusan_instrumented !13
  %45 = add nuw nsw i32 %34, 1, !dbg !82
  %46 = icmp eq i32 %45, 32, !dbg !83
  br i1 %46, label %37, label %33, !dbg !73, !llvm.loop !84

47:                                               ; preds = %147, %33
  %48 = phi double [ 0.000000e+00, %33 ], [ %148, %147 ]
  %49 = phi i32 [ 0, %33 ], [ %149, %147 ]
  br i1 %19, label %50, label %147, !dbg !86

50:                                               ; preds = %47
  %51 = shl nuw nsw i32 %49, 8
  %52 = mul nuw nsw i32 %49, 25
  %53 = add nsw i32 %36, %52
  br label %56, !dbg !87

54:                                               ; preds = %142
  %.lcssa = phi double [ %144, %142 ], !dbg !76
  %55 = fadd contract double %48, %.lcssa, !dbg !88
  br label %147, !dbg !89

56:                                               ; preds = %142, %50
  %57 = phi i32 [ %20, %50 ], [ %145, %142 ]
  %58 = phi double [ 0.000000e+00, %50 ], [ %144, %142 ]
  %59 = sub nsw i32 %57, %16
  %60 = mul nsw i32 %59, 5
  %61 = icmp sgt i32 %57, 15
  %62 = shl nuw nsw i32 %57, 4
  %63 = add nuw nsw i32 %62, %51
  %64 = add nsw i32 %53, %60
  %65 = or i32 %57, %21, !dbg !90
  %66 = icmp slt i32 %65, 0, !dbg !90
  %67 = or i1 %24, %61
  %68 = select i1 %66, i1 true, i1 %67, !dbg !90
  br i1 %68, label %79, label %69, !dbg !90

69:                                               ; preds = %56
  %70 = add nsw i32 %63, %21, !dbg !91
  %71 = sext i32 %70 to i64, !dbg !92
  %72 = getelementptr inbounds double, ptr %2, i64 %71, !dbg !92
  %cusan_origPtrInt10 = ptrtoint ptr %2 to i64, !dbg !92
  %cusan_gepPtrInt11 = ptrtoint ptr %72 to i64, !dbg !92
  %cusan_isLocalShifted12 = lshr i64 %cusan_origPtrInt10, 48, !dbg !92
  %cusan_isLocal13 = and i64 %cusan_isLocalShifted12, 1, !dbg !92
  %cusan_dynOff14 = mul i64 %cusan_isLocal13, 8, !dbg !92
  %cusan_dynOff15 = add i64 %cusan_dynOff14, 41, !dbg !92
  %cusan_tagPart16 = lshr i64 %cusan_origPtrInt10, %cusan_dynOff15, !dbg !92
  %cusan_tag17 = and i64 %cusan_tagPart16, 63, !dbg !92
  %cusan_shiftBaseSize18 = add i64 %cusan_tag17, 3, !dbg !92
  %cusan_leastBits19 = xor i64 %cusan_origPtrInt10, %cusan_gepPtrInt11, !dbg !92
  %cusan_isInvalid20 = lshr i64 %cusan_leastBits19, %cusan_shiftBaseSize18, !dbg !92
  %cusan_isInvalidCmp21 = icmp ugt i64 %cusan_isInvalid20, 0, !dbg !92
  %cusan_isInvalidZExt22 = zext i1 %cusan_isInvalidCmp21 to i64, !dbg !92
  %cusan_isInvalidShifted23 = shl i64 %cusan_isInvalidZExt22, 63, !dbg !92
  %cusan_newGEPInt24 = or i64 %cusan_gepPtrInt11, %cusan_isInvalidShifted23, !dbg !92
  %cusan_newGEP25 = inttoptr i64 %cusan_newGEPInt24 to ptr, !dbg !92
  %cusan_ptrInt185 = ptrtoint ptr %cusan_newGEP25 to i64, !dbg !92
  %cusan_isInvalidPtr186 = icmp uge i64 %cusan_ptrInt185, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt187 = and i64 %cusan_ptrInt185, -1152640029630136321, !dbg !92
  %cusan_rawPtr188 = inttoptr i64 %cusan_rawPtrInt187 to ptr, !dbg !92
  %cusan_isLocalShifted189 = lshr i64 %cusan_ptrInt185, 48, !dbg !92
  %cusan_isLocal190 = and i64 %cusan_isLocalShifted189, 1, !dbg !92
  %cusan_dynOff191 = mul i64 %cusan_isLocal190, 8, !dbg !92
  %cusan_dynOff192 = add i64 %cusan_dynOff191, 41, !dbg !92
  %cusan_ptrEpoch193 = lshr i64 %cusan_ptrInt185, 54, !dbg !92
  %cusan_ptrEpochCast194 = trunc i64 %cusan_ptrEpoch193 to i8, !dbg !92
  %cusan_isEpochInvalid195 = icmp ugt i8 %cusan_ptrEpochCast194, %cusan_epochRem, !dbg !92
  %cusan_isLocali1196 = trunc i64 %cusan_isLocal190 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr197 = and i1 %cusan_isEpochInvalid195, %cusan_isLocali1196, !dbg !92
  %cusan_tagPart198 = lshr i64 %cusan_ptrInt185, %cusan_dynOff192, !dbg !92
  %cusan_tag199 = and i64 %cusan_tagPart198, 63, !dbg !92
  %cusan_alignMask200 = shl i64 8, %cusan_tag199, !dbg !92
  %cusan_alignMask201 = sub i64 %cusan_alignMask200, 1, !dbg !92
  %cusan_alignMask202 = xor i64 %cusan_alignMask201, -1, !dbg !92
  %cusan_alignedPtrInt203 = and i64 %cusan_rawPtrInt187, %cusan_alignMask202, !dbg !92
  %cusan_alignedPtr204 = inttoptr i64 %cusan_alignedPtrInt203 to ptr, !dbg !92
  %cusan_exactSize205 = load i64, ptr %cusan_alignedPtr204, align 8, !dbg !92
  %cusan_bound206 = add i64 %cusan_rawPtrInt187, 8, !dbg !92
  %cusan_sizeBound207 = add i64 %cusan_alignedPtrInt203, %cusan_exactSize205, !dbg !92
  %cusan_isInvalid208 = icmp ugt i64 %cusan_bound206, %cusan_sizeBound207, !dbg !92
  %cusan_accessOff209 = sub i64 %cusan_rawPtrInt187, %cusan_alignedPtrInt203, !dbg !92
  %cusan_isInvalidLeft210 = icmp slt i64 %cusan_accessOff209, 8, !dbg !92
  %cusan_isInvalid211 = or i1 %cusan_isInvalid208, %cusan_isInvalidLeft210, !dbg !92
  %cusan_isInvalidFinal212 = or i1 %cusan_isInvalid211, %cusan_isInvalidPtr186, !dbg !92
  %cusan_isInvalidOrEpoch213 = or i1 %cusan_isInvalidFinal212, %cusan_isEpochInvalidOrPtr197, !dbg !92
  br i1 %cusan_isInvalidOrEpoch213, label %cusan_warn214, label %mem.cont215, !dbg !92, !prof !18

mem.cont215:                                      ; preds = %cusan_warn214, %69
  %73 = load double, ptr %cusan_rawPtr188, align 8, !dbg !92, !tbaa !30, !cusan_instrumented !13
  %74 = add i32 %64, %21, !dbg !93
  %75 = sext i32 %74 to i64, !dbg !94
  %76 = getelementptr inbounds double, ptr %0, i64 %75, !dbg !94
  %cusan_origPtrInt26 = ptrtoint ptr %0 to i64, !dbg !94
  %cusan_gepPtrInt27 = ptrtoint ptr %76 to i64, !dbg !94
  %cusan_isLocalShifted28 = lshr i64 %cusan_origPtrInt26, 48, !dbg !94
  %cusan_isLocal29 = and i64 %cusan_isLocalShifted28, 1, !dbg !94
  %cusan_dynOff30 = mul i64 %cusan_isLocal29, 8, !dbg !94
  %cusan_dynOff31 = add i64 %cusan_dynOff30, 41, !dbg !94
  %cusan_tagPart32 = lshr i64 %cusan_origPtrInt26, %cusan_dynOff31, !dbg !94
  %cusan_tag33 = and i64 %cusan_tagPart32, 63, !dbg !94
  %cusan_shiftBaseSize34 = add i64 %cusan_tag33, 3, !dbg !94
  %cusan_leastBits35 = xor i64 %cusan_origPtrInt26, %cusan_gepPtrInt27, !dbg !94
  %cusan_isInvalid36 = lshr i64 %cusan_leastBits35, %cusan_shiftBaseSize34, !dbg !94
  %cusan_isInvalidCmp37 = icmp ugt i64 %cusan_isInvalid36, 0, !dbg !94
  %cusan_isInvalidZExt38 = zext i1 %cusan_isInvalidCmp37 to i64, !dbg !94
  %cusan_isInvalidShifted39 = shl i64 %cusan_isInvalidZExt38, 63, !dbg !94
  %cusan_newGEPInt40 = or i64 %cusan_gepPtrInt27, %cusan_isInvalidShifted39, !dbg !94
  %cusan_newGEP41 = inttoptr i64 %cusan_newGEPInt40 to ptr, !dbg !94
  %cusan_ptrInt216 = ptrtoint ptr %cusan_newGEP41 to i64, !dbg !94
  %cusan_isInvalidPtr217 = icmp uge i64 %cusan_ptrInt216, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt218 = and i64 %cusan_ptrInt216, -1152640029630136321, !dbg !94
  %cusan_rawPtr219 = inttoptr i64 %cusan_rawPtrInt218 to ptr, !dbg !94
  %cusan_isLocalShifted220 = lshr i64 %cusan_ptrInt216, 48, !dbg !94
  %cusan_isLocal221 = and i64 %cusan_isLocalShifted220, 1, !dbg !94
  %cusan_dynOff222 = mul i64 %cusan_isLocal221, 8, !dbg !94
  %cusan_dynOff223 = add i64 %cusan_dynOff222, 41, !dbg !94
  %cusan_ptrEpoch224 = lshr i64 %cusan_ptrInt216, 54, !dbg !94
  %cusan_ptrEpochCast225 = trunc i64 %cusan_ptrEpoch224 to i8, !dbg !94
  %cusan_isEpochInvalid226 = icmp ugt i8 %cusan_ptrEpochCast225, %cusan_epochRem, !dbg !94
  %cusan_isLocali1227 = trunc i64 %cusan_isLocal221 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr228 = and i1 %cusan_isEpochInvalid226, %cusan_isLocali1227, !dbg !94
  %cusan_tagPart229 = lshr i64 %cusan_ptrInt216, %cusan_dynOff223, !dbg !94
  %cusan_tag230 = and i64 %cusan_tagPart229, 63, !dbg !94
  %cusan_alignMask231 = shl i64 8, %cusan_tag230, !dbg !94
  %cusan_alignMask232 = sub i64 %cusan_alignMask231, 1, !dbg !94
  %cusan_alignMask233 = xor i64 %cusan_alignMask232, -1, !dbg !94
  %cusan_alignedPtrInt234 = and i64 %cusan_rawPtrInt218, %cusan_alignMask233, !dbg !94
  %cusan_alignedPtr235 = inttoptr i64 %cusan_alignedPtrInt234 to ptr, !dbg !94
  %cusan_exactSize236 = load i64, ptr %cusan_alignedPtr235, align 8, !dbg !94
  %cusan_bound237 = add i64 %cusan_rawPtrInt218, 8, !dbg !94
  %cusan_sizeBound238 = add i64 %cusan_alignedPtrInt234, %cusan_exactSize236, !dbg !94
  %cusan_isInvalid239 = icmp ugt i64 %cusan_bound237, %cusan_sizeBound238, !dbg !94
  %cusan_accessOff240 = sub i64 %cusan_rawPtrInt218, %cusan_alignedPtrInt234, !dbg !94
  %cusan_isInvalidLeft241 = icmp slt i64 %cusan_accessOff240, 8, !dbg !94
  %cusan_isInvalid242 = or i1 %cusan_isInvalid239, %cusan_isInvalidLeft241, !dbg !94
  %cusan_isInvalidFinal243 = or i1 %cusan_isInvalid242, %cusan_isInvalidPtr217, !dbg !94
  %cusan_isInvalidOrEpoch244 = or i1 %cusan_isInvalidFinal243, %cusan_isEpochInvalidOrPtr228, !dbg !94
  br i1 %cusan_isInvalidOrEpoch244, label %cusan_warn245, label %mem.cont246, !dbg !94, !prof !18

mem.cont246:                                      ; preds = %cusan_warn245, %mem.cont215
  %77 = load double, ptr %cusan_rawPtr219, align 8, !dbg !94, !tbaa !30, !cusan_instrumented !13
  %78 = fmul contract double %73, %77, !dbg !95
  br label %79

79:                                               ; preds = %mem.cont246, %56
  %80 = phi double [ %78, %mem.cont246 ], [ 0.000000e+00, %56 ]
  %81 = fadd contract double %58, %80, !dbg !76
  %82 = or i32 %57, %25, !dbg !90
  %83 = icmp slt i32 %82, 0, !dbg !90
  %84 = or i1 %26, %61
  %85 = select i1 %83, i1 true, i1 %84, !dbg !90
  br i1 %85, label %96, label %86, !dbg !90

86:                                               ; preds = %79
  %87 = add nsw i32 %63, %25, !dbg !91
  %88 = sext i32 %87 to i64, !dbg !92
  %89 = getelementptr inbounds double, ptr %2, i64 %88, !dbg !92
  %cusan_origPtrInt42 = ptrtoint ptr %2 to i64, !dbg !92
  %cusan_gepPtrInt43 = ptrtoint ptr %89 to i64, !dbg !92
  %cusan_isLocalShifted44 = lshr i64 %cusan_origPtrInt42, 48, !dbg !92
  %cusan_isLocal45 = and i64 %cusan_isLocalShifted44, 1, !dbg !92
  %cusan_dynOff46 = mul i64 %cusan_isLocal45, 8, !dbg !92
  %cusan_dynOff47 = add i64 %cusan_dynOff46, 41, !dbg !92
  %cusan_tagPart48 = lshr i64 %cusan_origPtrInt42, %cusan_dynOff47, !dbg !92
  %cusan_tag49 = and i64 %cusan_tagPart48, 63, !dbg !92
  %cusan_shiftBaseSize50 = add i64 %cusan_tag49, 3, !dbg !92
  %cusan_leastBits51 = xor i64 %cusan_origPtrInt42, %cusan_gepPtrInt43, !dbg !92
  %cusan_isInvalid52 = lshr i64 %cusan_leastBits51, %cusan_shiftBaseSize50, !dbg !92
  %cusan_isInvalidCmp53 = icmp ugt i64 %cusan_isInvalid52, 0, !dbg !92
  %cusan_isInvalidZExt54 = zext i1 %cusan_isInvalidCmp53 to i64, !dbg !92
  %cusan_isInvalidShifted55 = shl i64 %cusan_isInvalidZExt54, 63, !dbg !92
  %cusan_newGEPInt56 = or i64 %cusan_gepPtrInt43, %cusan_isInvalidShifted55, !dbg !92
  %cusan_newGEP57 = inttoptr i64 %cusan_newGEPInt56 to ptr, !dbg !92
  %cusan_ptrInt247 = ptrtoint ptr %cusan_newGEP57 to i64, !dbg !92
  %cusan_isInvalidPtr248 = icmp uge i64 %cusan_ptrInt247, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt249 = and i64 %cusan_ptrInt247, -1152640029630136321, !dbg !92
  %cusan_rawPtr250 = inttoptr i64 %cusan_rawPtrInt249 to ptr, !dbg !92
  %cusan_isLocalShifted251 = lshr i64 %cusan_ptrInt247, 48, !dbg !92
  %cusan_isLocal252 = and i64 %cusan_isLocalShifted251, 1, !dbg !92
  %cusan_dynOff253 = mul i64 %cusan_isLocal252, 8, !dbg !92
  %cusan_dynOff254 = add i64 %cusan_dynOff253, 41, !dbg !92
  %cusan_ptrEpoch255 = lshr i64 %cusan_ptrInt247, 54, !dbg !92
  %cusan_ptrEpochCast256 = trunc i64 %cusan_ptrEpoch255 to i8, !dbg !92
  %cusan_isEpochInvalid257 = icmp ugt i8 %cusan_ptrEpochCast256, %cusan_epochRem, !dbg !92
  %cusan_isLocali1258 = trunc i64 %cusan_isLocal252 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr259 = and i1 %cusan_isEpochInvalid257, %cusan_isLocali1258, !dbg !92
  %cusan_tagPart260 = lshr i64 %cusan_ptrInt247, %cusan_dynOff254, !dbg !92
  %cusan_tag261 = and i64 %cusan_tagPart260, 63, !dbg !92
  %cusan_alignMask262 = shl i64 8, %cusan_tag261, !dbg !92
  %cusan_alignMask263 = sub i64 %cusan_alignMask262, 1, !dbg !92
  %cusan_alignMask264 = xor i64 %cusan_alignMask263, -1, !dbg !92
  %cusan_alignedPtrInt265 = and i64 %cusan_rawPtrInt249, %cusan_alignMask264, !dbg !92
  %cusan_alignedPtr266 = inttoptr i64 %cusan_alignedPtrInt265 to ptr, !dbg !92
  %cusan_exactSize267 = load i64, ptr %cusan_alignedPtr266, align 8, !dbg !92
  %cusan_bound268 = add i64 %cusan_rawPtrInt249, 8, !dbg !92
  %cusan_sizeBound269 = add i64 %cusan_alignedPtrInt265, %cusan_exactSize267, !dbg !92
  %cusan_isInvalid270 = icmp ugt i64 %cusan_bound268, %cusan_sizeBound269, !dbg !92
  %cusan_accessOff271 = sub i64 %cusan_rawPtrInt249, %cusan_alignedPtrInt265, !dbg !92
  %cusan_isInvalidLeft272 = icmp slt i64 %cusan_accessOff271, 8, !dbg !92
  %cusan_isInvalid273 = or i1 %cusan_isInvalid270, %cusan_isInvalidLeft272, !dbg !92
  %cusan_isInvalidFinal274 = or i1 %cusan_isInvalid273, %cusan_isInvalidPtr248, !dbg !92
  %cusan_isInvalidOrEpoch275 = or i1 %cusan_isInvalidFinal274, %cusan_isEpochInvalidOrPtr259, !dbg !92
  br i1 %cusan_isInvalidOrEpoch275, label %cusan_warn276, label %mem.cont277, !dbg !92, !prof !18

mem.cont277:                                      ; preds = %cusan_warn276, %86
  %90 = load double, ptr %cusan_rawPtr250, align 8, !dbg !92, !tbaa !30, !cusan_instrumented !13
  %91 = add i32 %64, %25, !dbg !93
  %92 = sext i32 %91 to i64, !dbg !94
  %93 = getelementptr inbounds double, ptr %0, i64 %92, !dbg !94
  %cusan_origPtrInt58 = ptrtoint ptr %0 to i64, !dbg !94
  %cusan_gepPtrInt59 = ptrtoint ptr %93 to i64, !dbg !94
  %cusan_isLocalShifted60 = lshr i64 %cusan_origPtrInt58, 48, !dbg !94
  %cusan_isLocal61 = and i64 %cusan_isLocalShifted60, 1, !dbg !94
  %cusan_dynOff62 = mul i64 %cusan_isLocal61, 8, !dbg !94
  %cusan_dynOff63 = add i64 %cusan_dynOff62, 41, !dbg !94
  %cusan_tagPart64 = lshr i64 %cusan_origPtrInt58, %cusan_dynOff63, !dbg !94
  %cusan_tag65 = and i64 %cusan_tagPart64, 63, !dbg !94
  %cusan_shiftBaseSize66 = add i64 %cusan_tag65, 3, !dbg !94
  %cusan_leastBits67 = xor i64 %cusan_origPtrInt58, %cusan_gepPtrInt59, !dbg !94
  %cusan_isInvalid68 = lshr i64 %cusan_leastBits67, %cusan_shiftBaseSize66, !dbg !94
  %cusan_isInvalidCmp69 = icmp ugt i64 %cusan_isInvalid68, 0, !dbg !94
  %cusan_isInvalidZExt70 = zext i1 %cusan_isInvalidCmp69 to i64, !dbg !94
  %cusan_isInvalidShifted71 = shl i64 %cusan_isInvalidZExt70, 63, !dbg !94
  %cusan_newGEPInt72 = or i64 %cusan_gepPtrInt59, %cusan_isInvalidShifted71, !dbg !94
  %cusan_newGEP73 = inttoptr i64 %cusan_newGEPInt72 to ptr, !dbg !94
  %cusan_ptrInt278 = ptrtoint ptr %cusan_newGEP73 to i64, !dbg !94
  %cusan_isInvalidPtr279 = icmp uge i64 %cusan_ptrInt278, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt280 = and i64 %cusan_ptrInt278, -1152640029630136321, !dbg !94
  %cusan_rawPtr281 = inttoptr i64 %cusan_rawPtrInt280 to ptr, !dbg !94
  %cusan_isLocalShifted282 = lshr i64 %cusan_ptrInt278, 48, !dbg !94
  %cusan_isLocal283 = and i64 %cusan_isLocalShifted282, 1, !dbg !94
  %cusan_dynOff284 = mul i64 %cusan_isLocal283, 8, !dbg !94
  %cusan_dynOff285 = add i64 %cusan_dynOff284, 41, !dbg !94
  %cusan_ptrEpoch286 = lshr i64 %cusan_ptrInt278, 54, !dbg !94
  %cusan_ptrEpochCast287 = trunc i64 %cusan_ptrEpoch286 to i8, !dbg !94
  %cusan_isEpochInvalid288 = icmp ugt i8 %cusan_ptrEpochCast287, %cusan_epochRem, !dbg !94
  %cusan_isLocali1289 = trunc i64 %cusan_isLocal283 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr290 = and i1 %cusan_isEpochInvalid288, %cusan_isLocali1289, !dbg !94
  %cusan_tagPart291 = lshr i64 %cusan_ptrInt278, %cusan_dynOff285, !dbg !94
  %cusan_tag292 = and i64 %cusan_tagPart291, 63, !dbg !94
  %cusan_alignMask293 = shl i64 8, %cusan_tag292, !dbg !94
  %cusan_alignMask294 = sub i64 %cusan_alignMask293, 1, !dbg !94
  %cusan_alignMask295 = xor i64 %cusan_alignMask294, -1, !dbg !94
  %cusan_alignedPtrInt296 = and i64 %cusan_rawPtrInt280, %cusan_alignMask295, !dbg !94
  %cusan_alignedPtr297 = inttoptr i64 %cusan_alignedPtrInt296 to ptr, !dbg !94
  %cusan_exactSize298 = load i64, ptr %cusan_alignedPtr297, align 8, !dbg !94
  %cusan_bound299 = add i64 %cusan_rawPtrInt280, 8, !dbg !94
  %cusan_sizeBound300 = add i64 %cusan_alignedPtrInt296, %cusan_exactSize298, !dbg !94
  %cusan_isInvalid301 = icmp ugt i64 %cusan_bound299, %cusan_sizeBound300, !dbg !94
  %cusan_accessOff302 = sub i64 %cusan_rawPtrInt280, %cusan_alignedPtrInt296, !dbg !94
  %cusan_isInvalidLeft303 = icmp slt i64 %cusan_accessOff302, 8, !dbg !94
  %cusan_isInvalid304 = or i1 %cusan_isInvalid301, %cusan_isInvalidLeft303, !dbg !94
  %cusan_isInvalidFinal305 = or i1 %cusan_isInvalid304, %cusan_isInvalidPtr279, !dbg !94
  %cusan_isInvalidOrEpoch306 = or i1 %cusan_isInvalidFinal305, %cusan_isEpochInvalidOrPtr290, !dbg !94
  br i1 %cusan_isInvalidOrEpoch306, label %cusan_warn307, label %mem.cont308, !dbg !94, !prof !18

mem.cont308:                                      ; preds = %cusan_warn307, %mem.cont277
  %94 = load double, ptr %cusan_rawPtr281, align 8, !dbg !94, !tbaa !30, !cusan_instrumented !13
  %95 = fmul contract double %90, %94, !dbg !95
  br label %96

96:                                               ; preds = %mem.cont308, %79
  %97 = phi double [ %95, %mem.cont308 ], [ 0.000000e+00, %79 ]
  %98 = fadd contract double %81, %97, !dbg !76
  %99 = icmp slt i32 %57, 0, !dbg !90
  %100 = or i1 %27, %61
  %101 = select i1 %99, i1 true, i1 %100, !dbg !90
  br i1 %101, label %112, label %102, !dbg !90

102:                                              ; preds = %96
  %103 = or disjoint i32 %63, %17, !dbg !91
  %104 = zext nneg i32 %103 to i64, !dbg !92
  %105 = getelementptr inbounds nuw double, ptr %2, i64 %104, !dbg !92
  %cusan_origPtrInt74 = ptrtoint ptr %2 to i64, !dbg !92
  %cusan_gepPtrInt75 = ptrtoint ptr %105 to i64, !dbg !92
  %cusan_isLocalShifted76 = lshr i64 %cusan_origPtrInt74, 48, !dbg !92
  %cusan_isLocal77 = and i64 %cusan_isLocalShifted76, 1, !dbg !92
  %cusan_dynOff78 = mul i64 %cusan_isLocal77, 8, !dbg !92
  %cusan_dynOff79 = add i64 %cusan_dynOff78, 41, !dbg !92
  %cusan_tagPart80 = lshr i64 %cusan_origPtrInt74, %cusan_dynOff79, !dbg !92
  %cusan_tag81 = and i64 %cusan_tagPart80, 63, !dbg !92
  %cusan_shiftBaseSize82 = add i64 %cusan_tag81, 3, !dbg !92
  %cusan_leastBits83 = xor i64 %cusan_origPtrInt74, %cusan_gepPtrInt75, !dbg !92
  %cusan_isInvalid84 = lshr i64 %cusan_leastBits83, %cusan_shiftBaseSize82, !dbg !92
  %cusan_isInvalidCmp85 = icmp ugt i64 %cusan_isInvalid84, 0, !dbg !92
  %cusan_isInvalidZExt86 = zext i1 %cusan_isInvalidCmp85 to i64, !dbg !92
  %cusan_isInvalidShifted87 = shl i64 %cusan_isInvalidZExt86, 63, !dbg !92
  %cusan_newGEPInt88 = or i64 %cusan_gepPtrInt75, %cusan_isInvalidShifted87, !dbg !92
  %cusan_newGEP89 = inttoptr i64 %cusan_newGEPInt88 to ptr, !dbg !92
  %cusan_ptrInt309 = ptrtoint ptr %cusan_newGEP89 to i64, !dbg !92
  %cusan_isInvalidPtr310 = icmp uge i64 %cusan_ptrInt309, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt311 = and i64 %cusan_ptrInt309, -1152640029630136321, !dbg !92
  %cusan_rawPtr312 = inttoptr i64 %cusan_rawPtrInt311 to ptr, !dbg !92
  %cusan_isLocalShifted313 = lshr i64 %cusan_ptrInt309, 48, !dbg !92
  %cusan_isLocal314 = and i64 %cusan_isLocalShifted313, 1, !dbg !92
  %cusan_dynOff315 = mul i64 %cusan_isLocal314, 8, !dbg !92
  %cusan_dynOff316 = add i64 %cusan_dynOff315, 41, !dbg !92
  %cusan_ptrEpoch317 = lshr i64 %cusan_ptrInt309, 54, !dbg !92
  %cusan_ptrEpochCast318 = trunc i64 %cusan_ptrEpoch317 to i8, !dbg !92
  %cusan_isEpochInvalid319 = icmp ugt i8 %cusan_ptrEpochCast318, %cusan_epochRem, !dbg !92
  %cusan_isLocali1320 = trunc i64 %cusan_isLocal314 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr321 = and i1 %cusan_isEpochInvalid319, %cusan_isLocali1320, !dbg !92
  %cusan_tagPart322 = lshr i64 %cusan_ptrInt309, %cusan_dynOff316, !dbg !92
  %cusan_tag323 = and i64 %cusan_tagPart322, 63, !dbg !92
  %cusan_alignMask324 = shl i64 8, %cusan_tag323, !dbg !92
  %cusan_alignMask325 = sub i64 %cusan_alignMask324, 1, !dbg !92
  %cusan_alignMask326 = xor i64 %cusan_alignMask325, -1, !dbg !92
  %cusan_alignedPtrInt327 = and i64 %cusan_rawPtrInt311, %cusan_alignMask326, !dbg !92
  %cusan_alignedPtr328 = inttoptr i64 %cusan_alignedPtrInt327 to ptr, !dbg !92
  %cusan_exactSize329 = load i64, ptr %cusan_alignedPtr328, align 8, !dbg !92
  %cusan_bound330 = add i64 %cusan_rawPtrInt311, 8, !dbg !92
  %cusan_sizeBound331 = add i64 %cusan_alignedPtrInt327, %cusan_exactSize329, !dbg !92
  %cusan_isInvalid332 = icmp ugt i64 %cusan_bound330, %cusan_sizeBound331, !dbg !92
  %cusan_accessOff333 = sub i64 %cusan_rawPtrInt311, %cusan_alignedPtrInt327, !dbg !92
  %cusan_isInvalidLeft334 = icmp slt i64 %cusan_accessOff333, 8, !dbg !92
  %cusan_isInvalid335 = or i1 %cusan_isInvalid332, %cusan_isInvalidLeft334, !dbg !92
  %cusan_isInvalidFinal336 = or i1 %cusan_isInvalid335, %cusan_isInvalidPtr310, !dbg !92
  %cusan_isInvalidOrEpoch337 = or i1 %cusan_isInvalidFinal336, %cusan_isEpochInvalidOrPtr321, !dbg !92
  br i1 %cusan_isInvalidOrEpoch337, label %cusan_warn338, label %mem.cont339, !dbg !92, !prof !18

mem.cont339:                                      ; preds = %cusan_warn338, %102
  %106 = load double, ptr %cusan_rawPtr312, align 8, !dbg !92, !tbaa !30, !cusan_instrumented !13
  %107 = add i32 %64, %17, !dbg !93
  %108 = sext i32 %107 to i64, !dbg !94
  %109 = getelementptr inbounds double, ptr %0, i64 %108, !dbg !94
  %cusan_origPtrInt90 = ptrtoint ptr %0 to i64, !dbg !94
  %cusan_gepPtrInt91 = ptrtoint ptr %109 to i64, !dbg !94
  %cusan_isLocalShifted92 = lshr i64 %cusan_origPtrInt90, 48, !dbg !94
  %cusan_isLocal93 = and i64 %cusan_isLocalShifted92, 1, !dbg !94
  %cusan_dynOff94 = mul i64 %cusan_isLocal93, 8, !dbg !94
  %cusan_dynOff95 = add i64 %cusan_dynOff94, 41, !dbg !94
  %cusan_tagPart96 = lshr i64 %cusan_origPtrInt90, %cusan_dynOff95, !dbg !94
  %cusan_tag97 = and i64 %cusan_tagPart96, 63, !dbg !94
  %cusan_shiftBaseSize98 = add i64 %cusan_tag97, 3, !dbg !94
  %cusan_leastBits99 = xor i64 %cusan_origPtrInt90, %cusan_gepPtrInt91, !dbg !94
  %cusan_isInvalid100 = lshr i64 %cusan_leastBits99, %cusan_shiftBaseSize98, !dbg !94
  %cusan_isInvalidCmp101 = icmp ugt i64 %cusan_isInvalid100, 0, !dbg !94
  %cusan_isInvalidZExt102 = zext i1 %cusan_isInvalidCmp101 to i64, !dbg !94
  %cusan_isInvalidShifted103 = shl i64 %cusan_isInvalidZExt102, 63, !dbg !94
  %cusan_newGEPInt104 = or i64 %cusan_gepPtrInt91, %cusan_isInvalidShifted103, !dbg !94
  %cusan_newGEP105 = inttoptr i64 %cusan_newGEPInt104 to ptr, !dbg !94
  %cusan_ptrInt340 = ptrtoint ptr %cusan_newGEP105 to i64, !dbg !94
  %cusan_isInvalidPtr341 = icmp uge i64 %cusan_ptrInt340, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt342 = and i64 %cusan_ptrInt340, -1152640029630136321, !dbg !94
  %cusan_rawPtr343 = inttoptr i64 %cusan_rawPtrInt342 to ptr, !dbg !94
  %cusan_isLocalShifted344 = lshr i64 %cusan_ptrInt340, 48, !dbg !94
  %cusan_isLocal345 = and i64 %cusan_isLocalShifted344, 1, !dbg !94
  %cusan_dynOff346 = mul i64 %cusan_isLocal345, 8, !dbg !94
  %cusan_dynOff347 = add i64 %cusan_dynOff346, 41, !dbg !94
  %cusan_ptrEpoch348 = lshr i64 %cusan_ptrInt340, 54, !dbg !94
  %cusan_ptrEpochCast349 = trunc i64 %cusan_ptrEpoch348 to i8, !dbg !94
  %cusan_isEpochInvalid350 = icmp ugt i8 %cusan_ptrEpochCast349, %cusan_epochRem, !dbg !94
  %cusan_isLocali1351 = trunc i64 %cusan_isLocal345 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr352 = and i1 %cusan_isEpochInvalid350, %cusan_isLocali1351, !dbg !94
  %cusan_tagPart353 = lshr i64 %cusan_ptrInt340, %cusan_dynOff347, !dbg !94
  %cusan_tag354 = and i64 %cusan_tagPart353, 63, !dbg !94
  %cusan_alignMask355 = shl i64 8, %cusan_tag354, !dbg !94
  %cusan_alignMask356 = sub i64 %cusan_alignMask355, 1, !dbg !94
  %cusan_alignMask357 = xor i64 %cusan_alignMask356, -1, !dbg !94
  %cusan_alignedPtrInt358 = and i64 %cusan_rawPtrInt342, %cusan_alignMask357, !dbg !94
  %cusan_alignedPtr359 = inttoptr i64 %cusan_alignedPtrInt358 to ptr, !dbg !94
  %cusan_exactSize360 = load i64, ptr %cusan_alignedPtr359, align 8, !dbg !94
  %cusan_bound361 = add i64 %cusan_rawPtrInt342, 8, !dbg !94
  %cusan_sizeBound362 = add i64 %cusan_alignedPtrInt358, %cusan_exactSize360, !dbg !94
  %cusan_isInvalid363 = icmp ugt i64 %cusan_bound361, %cusan_sizeBound362, !dbg !94
  %cusan_accessOff364 = sub i64 %cusan_rawPtrInt342, %cusan_alignedPtrInt358, !dbg !94
  %cusan_isInvalidLeft365 = icmp slt i64 %cusan_accessOff364, 8, !dbg !94
  %cusan_isInvalid366 = or i1 %cusan_isInvalid363, %cusan_isInvalidLeft365, !dbg !94
  %cusan_isInvalidFinal367 = or i1 %cusan_isInvalid366, %cusan_isInvalidPtr341, !dbg !94
  %cusan_isInvalidOrEpoch368 = or i1 %cusan_isInvalidFinal367, %cusan_isEpochInvalidOrPtr352, !dbg !94
  br i1 %cusan_isInvalidOrEpoch368, label %cusan_warn369, label %mem.cont370, !dbg !94, !prof !18

mem.cont370:                                      ; preds = %cusan_warn369, %mem.cont339
  %110 = load double, ptr %cusan_rawPtr343, align 8, !dbg !94, !tbaa !30, !cusan_instrumented !13
  %111 = fmul contract double %106, %110, !dbg !95
  br label %112

112:                                              ; preds = %mem.cont370, %96
  %113 = phi double [ %111, %mem.cont370 ], [ 0.000000e+00, %96 ]
  %114 = fadd contract double %98, %113, !dbg !76
  %115 = or i1 %29, %61
  %116 = select i1 %99, i1 true, i1 %115, !dbg !90
  br i1 %116, label %127, label %117, !dbg !90

117:                                              ; preds = %112
  %118 = add nuw nsw i32 %63, %28, !dbg !91
  %119 = zext nneg i32 %118 to i64, !dbg !92
  %120 = getelementptr inbounds nuw double, ptr %2, i64 %119, !dbg !92
  %cusan_origPtrInt106 = ptrtoint ptr %2 to i64, !dbg !92
  %cusan_gepPtrInt107 = ptrtoint ptr %120 to i64, !dbg !92
  %cusan_isLocalShifted108 = lshr i64 %cusan_origPtrInt106, 48, !dbg !92
  %cusan_isLocal109 = and i64 %cusan_isLocalShifted108, 1, !dbg !92
  %cusan_dynOff110 = mul i64 %cusan_isLocal109, 8, !dbg !92
  %cusan_dynOff111 = add i64 %cusan_dynOff110, 41, !dbg !92
  %cusan_tagPart112 = lshr i64 %cusan_origPtrInt106, %cusan_dynOff111, !dbg !92
  %cusan_tag113 = and i64 %cusan_tagPart112, 63, !dbg !92
  %cusan_shiftBaseSize114 = add i64 %cusan_tag113, 3, !dbg !92
  %cusan_leastBits115 = xor i64 %cusan_origPtrInt106, %cusan_gepPtrInt107, !dbg !92
  %cusan_isInvalid116 = lshr i64 %cusan_leastBits115, %cusan_shiftBaseSize114, !dbg !92
  %cusan_isInvalidCmp117 = icmp ugt i64 %cusan_isInvalid116, 0, !dbg !92
  %cusan_isInvalidZExt118 = zext i1 %cusan_isInvalidCmp117 to i64, !dbg !92
  %cusan_isInvalidShifted119 = shl i64 %cusan_isInvalidZExt118, 63, !dbg !92
  %cusan_newGEPInt120 = or i64 %cusan_gepPtrInt107, %cusan_isInvalidShifted119, !dbg !92
  %cusan_newGEP121 = inttoptr i64 %cusan_newGEPInt120 to ptr, !dbg !92
  %cusan_ptrInt371 = ptrtoint ptr %cusan_newGEP121 to i64, !dbg !92
  %cusan_isInvalidPtr372 = icmp uge i64 %cusan_ptrInt371, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt373 = and i64 %cusan_ptrInt371, -1152640029630136321, !dbg !92
  %cusan_rawPtr374 = inttoptr i64 %cusan_rawPtrInt373 to ptr, !dbg !92
  %cusan_isLocalShifted375 = lshr i64 %cusan_ptrInt371, 48, !dbg !92
  %cusan_isLocal376 = and i64 %cusan_isLocalShifted375, 1, !dbg !92
  %cusan_dynOff377 = mul i64 %cusan_isLocal376, 8, !dbg !92
  %cusan_dynOff378 = add i64 %cusan_dynOff377, 41, !dbg !92
  %cusan_ptrEpoch379 = lshr i64 %cusan_ptrInt371, 54, !dbg !92
  %cusan_ptrEpochCast380 = trunc i64 %cusan_ptrEpoch379 to i8, !dbg !92
  %cusan_isEpochInvalid381 = icmp ugt i8 %cusan_ptrEpochCast380, %cusan_epochRem, !dbg !92
  %cusan_isLocali1382 = trunc i64 %cusan_isLocal376 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr383 = and i1 %cusan_isEpochInvalid381, %cusan_isLocali1382, !dbg !92
  %cusan_tagPart384 = lshr i64 %cusan_ptrInt371, %cusan_dynOff378, !dbg !92
  %cusan_tag385 = and i64 %cusan_tagPart384, 63, !dbg !92
  %cusan_alignMask386 = shl i64 8, %cusan_tag385, !dbg !92
  %cusan_alignMask387 = sub i64 %cusan_alignMask386, 1, !dbg !92
  %cusan_alignMask388 = xor i64 %cusan_alignMask387, -1, !dbg !92
  %cusan_alignedPtrInt389 = and i64 %cusan_rawPtrInt373, %cusan_alignMask388, !dbg !92
  %cusan_alignedPtr390 = inttoptr i64 %cusan_alignedPtrInt389 to ptr, !dbg !92
  %cusan_exactSize391 = load i64, ptr %cusan_alignedPtr390, align 8, !dbg !92
  %cusan_bound392 = add i64 %cusan_rawPtrInt373, 8, !dbg !92
  %cusan_sizeBound393 = add i64 %cusan_alignedPtrInt389, %cusan_exactSize391, !dbg !92
  %cusan_isInvalid394 = icmp ugt i64 %cusan_bound392, %cusan_sizeBound393, !dbg !92
  %cusan_accessOff395 = sub i64 %cusan_rawPtrInt373, %cusan_alignedPtrInt389, !dbg !92
  %cusan_isInvalidLeft396 = icmp slt i64 %cusan_accessOff395, 8, !dbg !92
  %cusan_isInvalid397 = or i1 %cusan_isInvalid394, %cusan_isInvalidLeft396, !dbg !92
  %cusan_isInvalidFinal398 = or i1 %cusan_isInvalid397, %cusan_isInvalidPtr372, !dbg !92
  %cusan_isInvalidOrEpoch399 = or i1 %cusan_isInvalidFinal398, %cusan_isEpochInvalidOrPtr383, !dbg !92
  br i1 %cusan_isInvalidOrEpoch399, label %cusan_warn400, label %mem.cont401, !dbg !92, !prof !18

mem.cont401:                                      ; preds = %cusan_warn400, %117
  %121 = load double, ptr %cusan_rawPtr374, align 8, !dbg !92, !tbaa !30, !cusan_instrumented !13
  %122 = add i32 %64, %28, !dbg !93
  %123 = sext i32 %122 to i64, !dbg !94
  %124 = getelementptr inbounds double, ptr %0, i64 %123, !dbg !94
  %cusan_origPtrInt122 = ptrtoint ptr %0 to i64, !dbg !94
  %cusan_gepPtrInt123 = ptrtoint ptr %124 to i64, !dbg !94
  %cusan_isLocalShifted124 = lshr i64 %cusan_origPtrInt122, 48, !dbg !94
  %cusan_isLocal125 = and i64 %cusan_isLocalShifted124, 1, !dbg !94
  %cusan_dynOff126 = mul i64 %cusan_isLocal125, 8, !dbg !94
  %cusan_dynOff127 = add i64 %cusan_dynOff126, 41, !dbg !94
  %cusan_tagPart128 = lshr i64 %cusan_origPtrInt122, %cusan_dynOff127, !dbg !94
  %cusan_tag129 = and i64 %cusan_tagPart128, 63, !dbg !94
  %cusan_shiftBaseSize130 = add i64 %cusan_tag129, 3, !dbg !94
  %cusan_leastBits131 = xor i64 %cusan_origPtrInt122, %cusan_gepPtrInt123, !dbg !94
  %cusan_isInvalid132 = lshr i64 %cusan_leastBits131, %cusan_shiftBaseSize130, !dbg !94
  %cusan_isInvalidCmp133 = icmp ugt i64 %cusan_isInvalid132, 0, !dbg !94
  %cusan_isInvalidZExt134 = zext i1 %cusan_isInvalidCmp133 to i64, !dbg !94
  %cusan_isInvalidShifted135 = shl i64 %cusan_isInvalidZExt134, 63, !dbg !94
  %cusan_newGEPInt136 = or i64 %cusan_gepPtrInt123, %cusan_isInvalidShifted135, !dbg !94
  %cusan_newGEP137 = inttoptr i64 %cusan_newGEPInt136 to ptr, !dbg !94
  %cusan_ptrInt402 = ptrtoint ptr %cusan_newGEP137 to i64, !dbg !94
  %cusan_isInvalidPtr403 = icmp uge i64 %cusan_ptrInt402, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt404 = and i64 %cusan_ptrInt402, -1152640029630136321, !dbg !94
  %cusan_rawPtr405 = inttoptr i64 %cusan_rawPtrInt404 to ptr, !dbg !94
  %cusan_isLocalShifted406 = lshr i64 %cusan_ptrInt402, 48, !dbg !94
  %cusan_isLocal407 = and i64 %cusan_isLocalShifted406, 1, !dbg !94
  %cusan_dynOff408 = mul i64 %cusan_isLocal407, 8, !dbg !94
  %cusan_dynOff409 = add i64 %cusan_dynOff408, 41, !dbg !94
  %cusan_ptrEpoch410 = lshr i64 %cusan_ptrInt402, 54, !dbg !94
  %cusan_ptrEpochCast411 = trunc i64 %cusan_ptrEpoch410 to i8, !dbg !94
  %cusan_isEpochInvalid412 = icmp ugt i8 %cusan_ptrEpochCast411, %cusan_epochRem, !dbg !94
  %cusan_isLocali1413 = trunc i64 %cusan_isLocal407 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr414 = and i1 %cusan_isEpochInvalid412, %cusan_isLocali1413, !dbg !94
  %cusan_tagPart415 = lshr i64 %cusan_ptrInt402, %cusan_dynOff409, !dbg !94
  %cusan_tag416 = and i64 %cusan_tagPart415, 63, !dbg !94
  %cusan_alignMask417 = shl i64 8, %cusan_tag416, !dbg !94
  %cusan_alignMask418 = sub i64 %cusan_alignMask417, 1, !dbg !94
  %cusan_alignMask419 = xor i64 %cusan_alignMask418, -1, !dbg !94
  %cusan_alignedPtrInt420 = and i64 %cusan_rawPtrInt404, %cusan_alignMask419, !dbg !94
  %cusan_alignedPtr421 = inttoptr i64 %cusan_alignedPtrInt420 to ptr, !dbg !94
  %cusan_exactSize422 = load i64, ptr %cusan_alignedPtr421, align 8, !dbg !94
  %cusan_bound423 = add i64 %cusan_rawPtrInt404, 8, !dbg !94
  %cusan_sizeBound424 = add i64 %cusan_alignedPtrInt420, %cusan_exactSize422, !dbg !94
  %cusan_isInvalid425 = icmp ugt i64 %cusan_bound423, %cusan_sizeBound424, !dbg !94
  %cusan_accessOff426 = sub i64 %cusan_rawPtrInt404, %cusan_alignedPtrInt420, !dbg !94
  %cusan_isInvalidLeft427 = icmp slt i64 %cusan_accessOff426, 8, !dbg !94
  %cusan_isInvalid428 = or i1 %cusan_isInvalid425, %cusan_isInvalidLeft427, !dbg !94
  %cusan_isInvalidFinal429 = or i1 %cusan_isInvalid428, %cusan_isInvalidPtr403, !dbg !94
  %cusan_isInvalidOrEpoch430 = or i1 %cusan_isInvalidFinal429, %cusan_isEpochInvalidOrPtr414, !dbg !94
  br i1 %cusan_isInvalidOrEpoch430, label %cusan_warn431, label %mem.cont432, !dbg !94, !prof !18

mem.cont432:                                      ; preds = %cusan_warn431, %mem.cont401
  %125 = load double, ptr %cusan_rawPtr405, align 8, !dbg !94, !tbaa !30, !cusan_instrumented !13
  %126 = fmul contract double %121, %125, !dbg !95
  br label %127

127:                                              ; preds = %mem.cont432, %112
  %128 = phi double [ %126, %mem.cont432 ], [ 0.000000e+00, %112 ]
  %129 = fadd contract double %114, %128, !dbg !76
  %130 = or i1 %31, %61
  %131 = select i1 %99, i1 true, i1 %130, !dbg !90
  br i1 %131, label %142, label %132, !dbg !90

132:                                              ; preds = %127
  %133 = add nuw nsw i32 %63, %30, !dbg !91
  %134 = zext nneg i32 %133 to i64, !dbg !92
  %135 = getelementptr inbounds nuw double, ptr %2, i64 %134, !dbg !92
  %cusan_origPtrInt138 = ptrtoint ptr %2 to i64, !dbg !92
  %cusan_gepPtrInt139 = ptrtoint ptr %135 to i64, !dbg !92
  %cusan_isLocalShifted140 = lshr i64 %cusan_origPtrInt138, 48, !dbg !92
  %cusan_isLocal141 = and i64 %cusan_isLocalShifted140, 1, !dbg !92
  %cusan_dynOff142 = mul i64 %cusan_isLocal141, 8, !dbg !92
  %cusan_dynOff143 = add i64 %cusan_dynOff142, 41, !dbg !92
  %cusan_tagPart144 = lshr i64 %cusan_origPtrInt138, %cusan_dynOff143, !dbg !92
  %cusan_tag145 = and i64 %cusan_tagPart144, 63, !dbg !92
  %cusan_shiftBaseSize146 = add i64 %cusan_tag145, 3, !dbg !92
  %cusan_leastBits147 = xor i64 %cusan_origPtrInt138, %cusan_gepPtrInt139, !dbg !92
  %cusan_isInvalid148 = lshr i64 %cusan_leastBits147, %cusan_shiftBaseSize146, !dbg !92
  %cusan_isInvalidCmp149 = icmp ugt i64 %cusan_isInvalid148, 0, !dbg !92
  %cusan_isInvalidZExt150 = zext i1 %cusan_isInvalidCmp149 to i64, !dbg !92
  %cusan_isInvalidShifted151 = shl i64 %cusan_isInvalidZExt150, 63, !dbg !92
  %cusan_newGEPInt152 = or i64 %cusan_gepPtrInt139, %cusan_isInvalidShifted151, !dbg !92
  %cusan_newGEP153 = inttoptr i64 %cusan_newGEPInt152 to ptr, !dbg !92
  %cusan_ptrInt433 = ptrtoint ptr %cusan_newGEP153 to i64, !dbg !92
  %cusan_isInvalidPtr434 = icmp uge i64 %cusan_ptrInt433, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt435 = and i64 %cusan_ptrInt433, -1152640029630136321, !dbg !92
  %cusan_rawPtr436 = inttoptr i64 %cusan_rawPtrInt435 to ptr, !dbg !92
  %cusan_isLocalShifted437 = lshr i64 %cusan_ptrInt433, 48, !dbg !92
  %cusan_isLocal438 = and i64 %cusan_isLocalShifted437, 1, !dbg !92
  %cusan_dynOff439 = mul i64 %cusan_isLocal438, 8, !dbg !92
  %cusan_dynOff440 = add i64 %cusan_dynOff439, 41, !dbg !92
  %cusan_ptrEpoch441 = lshr i64 %cusan_ptrInt433, 54, !dbg !92
  %cusan_ptrEpochCast442 = trunc i64 %cusan_ptrEpoch441 to i8, !dbg !92
  %cusan_isEpochInvalid443 = icmp ugt i8 %cusan_ptrEpochCast442, %cusan_epochRem, !dbg !92
  %cusan_isLocali1444 = trunc i64 %cusan_isLocal438 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr445 = and i1 %cusan_isEpochInvalid443, %cusan_isLocali1444, !dbg !92
  %cusan_tagPart446 = lshr i64 %cusan_ptrInt433, %cusan_dynOff440, !dbg !92
  %cusan_tag447 = and i64 %cusan_tagPart446, 63, !dbg !92
  %cusan_alignMask448 = shl i64 8, %cusan_tag447, !dbg !92
  %cusan_alignMask449 = sub i64 %cusan_alignMask448, 1, !dbg !92
  %cusan_alignMask450 = xor i64 %cusan_alignMask449, -1, !dbg !92
  %cusan_alignedPtrInt451 = and i64 %cusan_rawPtrInt435, %cusan_alignMask450, !dbg !92
  %cusan_alignedPtr452 = inttoptr i64 %cusan_alignedPtrInt451 to ptr, !dbg !92
  %cusan_exactSize453 = load i64, ptr %cusan_alignedPtr452, align 8, !dbg !92
  %cusan_bound454 = add i64 %cusan_rawPtrInt435, 8, !dbg !92
  %cusan_sizeBound455 = add i64 %cusan_alignedPtrInt451, %cusan_exactSize453, !dbg !92
  %cusan_isInvalid456 = icmp ugt i64 %cusan_bound454, %cusan_sizeBound455, !dbg !92
  %cusan_accessOff457 = sub i64 %cusan_rawPtrInt435, %cusan_alignedPtrInt451, !dbg !92
  %cusan_isInvalidLeft458 = icmp slt i64 %cusan_accessOff457, 8, !dbg !92
  %cusan_isInvalid459 = or i1 %cusan_isInvalid456, %cusan_isInvalidLeft458, !dbg !92
  %cusan_isInvalidFinal460 = or i1 %cusan_isInvalid459, %cusan_isInvalidPtr434, !dbg !92
  %cusan_isInvalidOrEpoch461 = or i1 %cusan_isInvalidFinal460, %cusan_isEpochInvalidOrPtr445, !dbg !92
  br i1 %cusan_isInvalidOrEpoch461, label %cusan_warn462, label %mem.cont463, !dbg !92, !prof !18

mem.cont463:                                      ; preds = %cusan_warn462, %132
  %136 = load double, ptr %cusan_rawPtr436, align 8, !dbg !92, !tbaa !30, !cusan_instrumented !13
  %137 = add i32 %64, %30, !dbg !93
  %138 = sext i32 %137 to i64, !dbg !94
  %139 = getelementptr inbounds double, ptr %0, i64 %138, !dbg !94
  %cusan_origPtrInt154 = ptrtoint ptr %0 to i64, !dbg !94
  %cusan_gepPtrInt155 = ptrtoint ptr %139 to i64, !dbg !94
  %cusan_isLocalShifted156 = lshr i64 %cusan_origPtrInt154, 48, !dbg !94
  %cusan_isLocal157 = and i64 %cusan_isLocalShifted156, 1, !dbg !94
  %cusan_dynOff158 = mul i64 %cusan_isLocal157, 8, !dbg !94
  %cusan_dynOff159 = add i64 %cusan_dynOff158, 41, !dbg !94
  %cusan_tagPart160 = lshr i64 %cusan_origPtrInt154, %cusan_dynOff159, !dbg !94
  %cusan_tag161 = and i64 %cusan_tagPart160, 63, !dbg !94
  %cusan_shiftBaseSize162 = add i64 %cusan_tag161, 3, !dbg !94
  %cusan_leastBits163 = xor i64 %cusan_origPtrInt154, %cusan_gepPtrInt155, !dbg !94
  %cusan_isInvalid164 = lshr i64 %cusan_leastBits163, %cusan_shiftBaseSize162, !dbg !94
  %cusan_isInvalidCmp165 = icmp ugt i64 %cusan_isInvalid164, 0, !dbg !94
  %cusan_isInvalidZExt166 = zext i1 %cusan_isInvalidCmp165 to i64, !dbg !94
  %cusan_isInvalidShifted167 = shl i64 %cusan_isInvalidZExt166, 63, !dbg !94
  %cusan_newGEPInt168 = or i64 %cusan_gepPtrInt155, %cusan_isInvalidShifted167, !dbg !94
  %cusan_newGEP169 = inttoptr i64 %cusan_newGEPInt168 to ptr, !dbg !94
  %cusan_ptrInt464 = ptrtoint ptr %cusan_newGEP169 to i64, !dbg !94
  %cusan_isInvalidPtr465 = icmp uge i64 %cusan_ptrInt464, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt466 = and i64 %cusan_ptrInt464, -1152640029630136321, !dbg !94
  %cusan_rawPtr467 = inttoptr i64 %cusan_rawPtrInt466 to ptr, !dbg !94
  %cusan_isLocalShifted468 = lshr i64 %cusan_ptrInt464, 48, !dbg !94
  %cusan_isLocal469 = and i64 %cusan_isLocalShifted468, 1, !dbg !94
  %cusan_dynOff470 = mul i64 %cusan_isLocal469, 8, !dbg !94
  %cusan_dynOff471 = add i64 %cusan_dynOff470, 41, !dbg !94
  %cusan_ptrEpoch472 = lshr i64 %cusan_ptrInt464, 54, !dbg !94
  %cusan_ptrEpochCast473 = trunc i64 %cusan_ptrEpoch472 to i8, !dbg !94
  %cusan_isEpochInvalid474 = icmp ugt i8 %cusan_ptrEpochCast473, %cusan_epochRem, !dbg !94
  %cusan_isLocali1475 = trunc i64 %cusan_isLocal469 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr476 = and i1 %cusan_isEpochInvalid474, %cusan_isLocali1475, !dbg !94
  %cusan_tagPart477 = lshr i64 %cusan_ptrInt464, %cusan_dynOff471, !dbg !94
  %cusan_tag478 = and i64 %cusan_tagPart477, 63, !dbg !94
  %cusan_alignMask479 = shl i64 8, %cusan_tag478, !dbg !94
  %cusan_alignMask480 = sub i64 %cusan_alignMask479, 1, !dbg !94
  %cusan_alignMask481 = xor i64 %cusan_alignMask480, -1, !dbg !94
  %cusan_alignedPtrInt482 = and i64 %cusan_rawPtrInt466, %cusan_alignMask481, !dbg !94
  %cusan_alignedPtr483 = inttoptr i64 %cusan_alignedPtrInt482 to ptr, !dbg !94
  %cusan_exactSize484 = load i64, ptr %cusan_alignedPtr483, align 8, !dbg !94
  %cusan_bound485 = add i64 %cusan_rawPtrInt466, 8, !dbg !94
  %cusan_sizeBound486 = add i64 %cusan_alignedPtrInt482, %cusan_exactSize484, !dbg !94
  %cusan_isInvalid487 = icmp ugt i64 %cusan_bound485, %cusan_sizeBound486, !dbg !94
  %cusan_accessOff488 = sub i64 %cusan_rawPtrInt466, %cusan_alignedPtrInt482, !dbg !94
  %cusan_isInvalidLeft489 = icmp slt i64 %cusan_accessOff488, 8, !dbg !94
  %cusan_isInvalid490 = or i1 %cusan_isInvalid487, %cusan_isInvalidLeft489, !dbg !94
  %cusan_isInvalidFinal491 = or i1 %cusan_isInvalid490, %cusan_isInvalidPtr465, !dbg !94
  %cusan_isInvalidOrEpoch492 = or i1 %cusan_isInvalidFinal491, %cusan_isEpochInvalidOrPtr476, !dbg !94
  br i1 %cusan_isInvalidOrEpoch492, label %cusan_warn493, label %mem.cont494, !dbg !94, !prof !18

mem.cont494:                                      ; preds = %cusan_warn493, %mem.cont463
  %140 = load double, ptr %cusan_rawPtr467, align 8, !dbg !94, !tbaa !30, !cusan_instrumented !13
  %141 = fmul contract double %136, %140, !dbg !95
  br label %142

142:                                              ; preds = %mem.cont494, %127
  %143 = phi double [ %141, %mem.cont494 ], [ 0.000000e+00, %127 ]
  %144 = fadd contract double %129, %143, !dbg !76
  %145 = add nsw i32 %57, 1, !dbg !96
  %146 = icmp eq i32 %57, %32, !dbg !97
  br i1 %146, label %54, label %56, !dbg !87, !llvm.loop !98

147:                                              ; preds = %54, %47
  %148 = phi double [ %55, %54 ], [ %48, %47 ], !dbg !76
  %149 = add nuw nsw i32 %49, 1, !dbg !100
  %150 = icmp eq i32 %149, 32, !dbg !101
  br i1 %150, label %38, label %47, !dbg !74, !llvm.loop !102

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !69, !cusan_instrumented !13
  br label %mem.cont, !dbg !69

cusan_warn183:                                    ; preds = %38
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !81, !cusan_instrumented !13
  br label %mem.cont184, !dbg !81

cusan_warn214:                                    ; preds = %69
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont215, !dbg !92

cusan_warn245:                                    ; preds = %mem.cont215
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont246, !dbg !94

cusan_warn276:                                    ; preds = %86
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont277, !dbg !92

cusan_warn307:                                    ; preds = %mem.cont277
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont308, !dbg !94

cusan_warn338:                                    ; preds = %102
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont339, !dbg !92

cusan_warn369:                                    ; preds = %mem.cont339
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont370, !dbg !94

cusan_warn400:                                    ; preds = %117
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont401, !dbg !92

cusan_warn431:                                    ; preds = %mem.cont401
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont432, !dbg !94

cusan_warn462:                                    ; preds = %132
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont463, !dbg !92

cusan_warn493:                                    ; preds = %mem.cont463
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont494, !dbg !94
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17ExecuteThirdLayerPdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !104 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !105
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !105
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !105
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !105
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !105
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !105
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !105
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !105
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !105
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !105
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !105
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !105
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !105
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !105
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !105
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !105
  %6 = add i32 %5, %4, !dbg !105
  %7 = add i32 %cusan_tid_x, %6, !dbg !105
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !105
  %9 = mul i32 %cusan_blk_z, %8, !dbg !105
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !105
  %11 = add i32 %10, %9, !dbg !105
  %12 = add i32 %cusan_blk_x, %11, !dbg !105
  %13 = mul i32 %12, %blockSize, !dbg !105
  %14 = add i32 %7, %13, !dbg !105
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !105
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !105
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !105
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !105
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !105
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !105
  %15 = add i64 %cusan_lowerV, 1, !dbg !105
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !105
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !105
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !105
  %cusan_isInvalid170 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !105
  br i1 %cusan_isInvalid170, label %cusan_warn, label %mem.cont, !dbg !105, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !105
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !105
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !105
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !105
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !107
  %18 = or i32 %16, %17
  %19 = icmp samesign ult i32 %18, 8
  %20 = add nsw i32 %16, -2
  %21 = add nsw i32 %17, -2
  %22 = shl nuw nsw i32 %16, 3
  %23 = add nuw nsw i32 %22, %17
  %24 = icmp samesign ugt i32 %17, 9
  %25 = add nsw i32 %17, -1
  %26 = icmp samesign ugt i32 %17, 8
  %27 = icmp samesign ugt i32 %17, 7
  %28 = add nuw nsw i32 %17, 1
  %29 = icmp samesign ugt i32 %17, 6
  %30 = add nuw nsw i32 %17, 2
  %31 = icmp samesign ugt i32 %17, 5
  %32 = add nuw nsw i32 %16, 2
  br label %33, !dbg !109

33:                                               ; preds = %mem.cont184, %mem.cont
  %34 = phi i32 [ 0, %mem.cont ], [ %45, %mem.cont184 ]
  %35 = mul nuw nsw i32 %34, 800
  %reass.sub = sub nsw i32 %35, %17
  %36 = add nsw i32 %reass.sub, 12
  br label %47, !dbg !110

37:                                               ; preds = %mem.cont184
  ret void, !dbg !111

38:                                               ; preds = %147
  %.lcssa8 = phi double [ %148, %147 ], !dbg !112
  %39 = fcmp contract olt double %.lcssa8, 0.000000e+00, !dbg !113
  %40 = select i1 %39, double 0.000000e+00, double %.lcssa8, !dbg !113
  %41 = shl nuw nsw i32 %34, 6, !dbg !114
  %42 = add nuw nsw i32 %23, %41, !dbg !115
  %43 = zext nneg i32 %42 to i64, !dbg !116
  %44 = getelementptr inbounds nuw double, ptr %1, i64 %43, !dbg !116
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !117
  %cusan_gepPtrInt = ptrtoint ptr %44 to i64, !dbg !117
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !117
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !117
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !117
  %cusan_dynOff9 = add i64 %cusan_dynOff, 41, !dbg !117
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff9, !dbg !117
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !117
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !117
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !117
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !117
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !117
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !117
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !117
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !117
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !117
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !117
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !117
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !117
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !117
  %cusan_isLocalShifted171 = lshr i64 %cusan_ptrInt, 48, !dbg !117
  %cusan_isLocal172 = and i64 %cusan_isLocalShifted171, 1, !dbg !117
  %cusan_dynOff173 = mul i64 %cusan_isLocal172, 8, !dbg !117
  %cusan_dynOff174 = add i64 %cusan_dynOff173, 41, !dbg !117
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !117
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !117
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !117
  %cusan_isLocali1 = trunc i64 %cusan_isLocal172 to i1, !dbg !117
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !117
  %cusan_tagPart175 = lshr i64 %cusan_ptrInt, %cusan_dynOff174, !dbg !117
  %cusan_tag176 = and i64 %cusan_tagPart175, 63, !dbg !117
  %cusan_alignMask = shl i64 8, %cusan_tag176, !dbg !117
  %cusan_alignMask177 = sub i64 %cusan_alignMask, 1, !dbg !117
  %cusan_alignMask178 = xor i64 %cusan_alignMask177, -1, !dbg !117
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask178, !dbg !117
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !117
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !117
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !117
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !117
  %cusan_isInvalid179 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !117
  %cusan_accessOff180 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !117
  %cusan_isInvalidLeft181 = icmp slt i64 %cusan_accessOff180, 8, !dbg !117
  %cusan_isInvalid182 = or i1 %cusan_isInvalid179, %cusan_isInvalidLeft181, !dbg !117
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid182, %cusan_isInvalidPtr, !dbg !117
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !117
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn183, label %mem.cont184, !dbg !117, !prof !18

mem.cont184:                                      ; preds = %cusan_warn183, %38
  store double %40, ptr %cusan_rawPtr, align 8, !dbg !117, !tbaa !30, !cusan_instrumented !13
  %45 = add nuw nsw i32 %34, 1, !dbg !118
  %46 = icmp eq i32 %45, 64, !dbg !119
  br i1 %46, label %37, label %33, !dbg !109, !llvm.loop !120

47:                                               ; preds = %147, %33
  %48 = phi double [ 0.000000e+00, %33 ], [ %148, %147 ]
  %49 = phi i32 [ 0, %33 ], [ %149, %147 ]
  br i1 %19, label %50, label %147, !dbg !122

50:                                               ; preds = %47
  %51 = shl nuw nsw i32 %49, 6
  %52 = mul nuw nsw i32 %49, 25
  %53 = add nsw i32 %36, %52
  br label %56, !dbg !123

54:                                               ; preds = %142
  %.lcssa = phi double [ %144, %142 ], !dbg !112
  %55 = fadd contract double %48, %.lcssa, !dbg !124
  br label %147, !dbg !125

56:                                               ; preds = %142, %50
  %57 = phi i32 [ %20, %50 ], [ %145, %142 ]
  %58 = phi double [ 0.000000e+00, %50 ], [ %144, %142 ]
  %59 = sub nsw i32 %57, %16
  %60 = mul nsw i32 %59, 5
  %61 = icmp sgt i32 %57, 7
  %62 = shl nuw nsw i32 %57, 3
  %63 = add nuw nsw i32 %62, %51
  %64 = add nsw i32 %53, %60
  %65 = or i32 %57, %21, !dbg !126
  %66 = icmp slt i32 %65, 0, !dbg !126
  %67 = or i1 %24, %61
  %68 = select i1 %66, i1 true, i1 %67, !dbg !126
  br i1 %68, label %79, label %69, !dbg !126

69:                                               ; preds = %56
  %70 = add nsw i32 %63, %21, !dbg !127
  %71 = sext i32 %70 to i64, !dbg !128
  %72 = getelementptr inbounds double, ptr %2, i64 %71, !dbg !128
  %cusan_origPtrInt10 = ptrtoint ptr %2 to i64, !dbg !128
  %cusan_gepPtrInt11 = ptrtoint ptr %72 to i64, !dbg !128
  %cusan_isLocalShifted12 = lshr i64 %cusan_origPtrInt10, 48, !dbg !128
  %cusan_isLocal13 = and i64 %cusan_isLocalShifted12, 1, !dbg !128
  %cusan_dynOff14 = mul i64 %cusan_isLocal13, 8, !dbg !128
  %cusan_dynOff15 = add i64 %cusan_dynOff14, 41, !dbg !128
  %cusan_tagPart16 = lshr i64 %cusan_origPtrInt10, %cusan_dynOff15, !dbg !128
  %cusan_tag17 = and i64 %cusan_tagPart16, 63, !dbg !128
  %cusan_shiftBaseSize18 = add i64 %cusan_tag17, 3, !dbg !128
  %cusan_leastBits19 = xor i64 %cusan_origPtrInt10, %cusan_gepPtrInt11, !dbg !128
  %cusan_isInvalid20 = lshr i64 %cusan_leastBits19, %cusan_shiftBaseSize18, !dbg !128
  %cusan_isInvalidCmp21 = icmp ugt i64 %cusan_isInvalid20, 0, !dbg !128
  %cusan_isInvalidZExt22 = zext i1 %cusan_isInvalidCmp21 to i64, !dbg !128
  %cusan_isInvalidShifted23 = shl i64 %cusan_isInvalidZExt22, 63, !dbg !128
  %cusan_newGEPInt24 = or i64 %cusan_gepPtrInt11, %cusan_isInvalidShifted23, !dbg !128
  %cusan_newGEP25 = inttoptr i64 %cusan_newGEPInt24 to ptr, !dbg !128
  %cusan_ptrInt185 = ptrtoint ptr %cusan_newGEP25 to i64, !dbg !128
  %cusan_isInvalidPtr186 = icmp uge i64 %cusan_ptrInt185, -9223372036854775808, !dbg !128
  %cusan_rawPtrInt187 = and i64 %cusan_ptrInt185, -1152640029630136321, !dbg !128
  %cusan_rawPtr188 = inttoptr i64 %cusan_rawPtrInt187 to ptr, !dbg !128
  %cusan_isLocalShifted189 = lshr i64 %cusan_ptrInt185, 48, !dbg !128
  %cusan_isLocal190 = and i64 %cusan_isLocalShifted189, 1, !dbg !128
  %cusan_dynOff191 = mul i64 %cusan_isLocal190, 8, !dbg !128
  %cusan_dynOff192 = add i64 %cusan_dynOff191, 41, !dbg !128
  %cusan_ptrEpoch193 = lshr i64 %cusan_ptrInt185, 54, !dbg !128
  %cusan_ptrEpochCast194 = trunc i64 %cusan_ptrEpoch193 to i8, !dbg !128
  %cusan_isEpochInvalid195 = icmp ugt i8 %cusan_ptrEpochCast194, %cusan_epochRem, !dbg !128
  %cusan_isLocali1196 = trunc i64 %cusan_isLocal190 to i1, !dbg !128
  %cusan_isEpochInvalidOrPtr197 = and i1 %cusan_isEpochInvalid195, %cusan_isLocali1196, !dbg !128
  %cusan_tagPart198 = lshr i64 %cusan_ptrInt185, %cusan_dynOff192, !dbg !128
  %cusan_tag199 = and i64 %cusan_tagPart198, 63, !dbg !128
  %cusan_alignMask200 = shl i64 8, %cusan_tag199, !dbg !128
  %cusan_alignMask201 = sub i64 %cusan_alignMask200, 1, !dbg !128
  %cusan_alignMask202 = xor i64 %cusan_alignMask201, -1, !dbg !128
  %cusan_alignedPtrInt203 = and i64 %cusan_rawPtrInt187, %cusan_alignMask202, !dbg !128
  %cusan_alignedPtr204 = inttoptr i64 %cusan_alignedPtrInt203 to ptr, !dbg !128
  %cusan_exactSize205 = load i64, ptr %cusan_alignedPtr204, align 8, !dbg !128
  %cusan_bound206 = add i64 %cusan_rawPtrInt187, 8, !dbg !128
  %cusan_sizeBound207 = add i64 %cusan_alignedPtrInt203, %cusan_exactSize205, !dbg !128
  %cusan_isInvalid208 = icmp ugt i64 %cusan_bound206, %cusan_sizeBound207, !dbg !128
  %cusan_accessOff209 = sub i64 %cusan_rawPtrInt187, %cusan_alignedPtrInt203, !dbg !128
  %cusan_isInvalidLeft210 = icmp slt i64 %cusan_accessOff209, 8, !dbg !128
  %cusan_isInvalid211 = or i1 %cusan_isInvalid208, %cusan_isInvalidLeft210, !dbg !128
  %cusan_isInvalidFinal212 = or i1 %cusan_isInvalid211, %cusan_isInvalidPtr186, !dbg !128
  %cusan_isInvalidOrEpoch213 = or i1 %cusan_isInvalidFinal212, %cusan_isEpochInvalidOrPtr197, !dbg !128
  br i1 %cusan_isInvalidOrEpoch213, label %cusan_warn214, label %mem.cont215, !dbg !128, !prof !18

mem.cont215:                                      ; preds = %cusan_warn214, %69
  %73 = load double, ptr %cusan_rawPtr188, align 8, !dbg !128, !tbaa !30, !cusan_instrumented !13
  %74 = add i32 %64, %21, !dbg !129
  %75 = sext i32 %74 to i64, !dbg !130
  %76 = getelementptr inbounds double, ptr %0, i64 %75, !dbg !130
  %cusan_origPtrInt26 = ptrtoint ptr %0 to i64, !dbg !130
  %cusan_gepPtrInt27 = ptrtoint ptr %76 to i64, !dbg !130
  %cusan_isLocalShifted28 = lshr i64 %cusan_origPtrInt26, 48, !dbg !130
  %cusan_isLocal29 = and i64 %cusan_isLocalShifted28, 1, !dbg !130
  %cusan_dynOff30 = mul i64 %cusan_isLocal29, 8, !dbg !130
  %cusan_dynOff31 = add i64 %cusan_dynOff30, 41, !dbg !130
  %cusan_tagPart32 = lshr i64 %cusan_origPtrInt26, %cusan_dynOff31, !dbg !130
  %cusan_tag33 = and i64 %cusan_tagPart32, 63, !dbg !130
  %cusan_shiftBaseSize34 = add i64 %cusan_tag33, 3, !dbg !130
  %cusan_leastBits35 = xor i64 %cusan_origPtrInt26, %cusan_gepPtrInt27, !dbg !130
  %cusan_isInvalid36 = lshr i64 %cusan_leastBits35, %cusan_shiftBaseSize34, !dbg !130
  %cusan_isInvalidCmp37 = icmp ugt i64 %cusan_isInvalid36, 0, !dbg !130
  %cusan_isInvalidZExt38 = zext i1 %cusan_isInvalidCmp37 to i64, !dbg !130
  %cusan_isInvalidShifted39 = shl i64 %cusan_isInvalidZExt38, 63, !dbg !130
  %cusan_newGEPInt40 = or i64 %cusan_gepPtrInt27, %cusan_isInvalidShifted39, !dbg !130
  %cusan_newGEP41 = inttoptr i64 %cusan_newGEPInt40 to ptr, !dbg !130
  %cusan_ptrInt216 = ptrtoint ptr %cusan_newGEP41 to i64, !dbg !130
  %cusan_isInvalidPtr217 = icmp uge i64 %cusan_ptrInt216, -9223372036854775808, !dbg !130
  %cusan_rawPtrInt218 = and i64 %cusan_ptrInt216, -1152640029630136321, !dbg !130
  %cusan_rawPtr219 = inttoptr i64 %cusan_rawPtrInt218 to ptr, !dbg !130
  %cusan_isLocalShifted220 = lshr i64 %cusan_ptrInt216, 48, !dbg !130
  %cusan_isLocal221 = and i64 %cusan_isLocalShifted220, 1, !dbg !130
  %cusan_dynOff222 = mul i64 %cusan_isLocal221, 8, !dbg !130
  %cusan_dynOff223 = add i64 %cusan_dynOff222, 41, !dbg !130
  %cusan_ptrEpoch224 = lshr i64 %cusan_ptrInt216, 54, !dbg !130
  %cusan_ptrEpochCast225 = trunc i64 %cusan_ptrEpoch224 to i8, !dbg !130
  %cusan_isEpochInvalid226 = icmp ugt i8 %cusan_ptrEpochCast225, %cusan_epochRem, !dbg !130
  %cusan_isLocali1227 = trunc i64 %cusan_isLocal221 to i1, !dbg !130
  %cusan_isEpochInvalidOrPtr228 = and i1 %cusan_isEpochInvalid226, %cusan_isLocali1227, !dbg !130
  %cusan_tagPart229 = lshr i64 %cusan_ptrInt216, %cusan_dynOff223, !dbg !130
  %cusan_tag230 = and i64 %cusan_tagPart229, 63, !dbg !130
  %cusan_alignMask231 = shl i64 8, %cusan_tag230, !dbg !130
  %cusan_alignMask232 = sub i64 %cusan_alignMask231, 1, !dbg !130
  %cusan_alignMask233 = xor i64 %cusan_alignMask232, -1, !dbg !130
  %cusan_alignedPtrInt234 = and i64 %cusan_rawPtrInt218, %cusan_alignMask233, !dbg !130
  %cusan_alignedPtr235 = inttoptr i64 %cusan_alignedPtrInt234 to ptr, !dbg !130
  %cusan_exactSize236 = load i64, ptr %cusan_alignedPtr235, align 8, !dbg !130
  %cusan_bound237 = add i64 %cusan_rawPtrInt218, 8, !dbg !130
  %cusan_sizeBound238 = add i64 %cusan_alignedPtrInt234, %cusan_exactSize236, !dbg !130
  %cusan_isInvalid239 = icmp ugt i64 %cusan_bound237, %cusan_sizeBound238, !dbg !130
  %cusan_accessOff240 = sub i64 %cusan_rawPtrInt218, %cusan_alignedPtrInt234, !dbg !130
  %cusan_isInvalidLeft241 = icmp slt i64 %cusan_accessOff240, 8, !dbg !130
  %cusan_isInvalid242 = or i1 %cusan_isInvalid239, %cusan_isInvalidLeft241, !dbg !130
  %cusan_isInvalidFinal243 = or i1 %cusan_isInvalid242, %cusan_isInvalidPtr217, !dbg !130
  %cusan_isInvalidOrEpoch244 = or i1 %cusan_isInvalidFinal243, %cusan_isEpochInvalidOrPtr228, !dbg !130
  br i1 %cusan_isInvalidOrEpoch244, label %cusan_warn245, label %mem.cont246, !dbg !130, !prof !18

mem.cont246:                                      ; preds = %cusan_warn245, %mem.cont215
  %77 = load double, ptr %cusan_rawPtr219, align 8, !dbg !130, !tbaa !30, !cusan_instrumented !13
  %78 = fmul contract double %73, %77, !dbg !131
  br label %79

79:                                               ; preds = %mem.cont246, %56
  %80 = phi double [ %78, %mem.cont246 ], [ 0.000000e+00, %56 ]
  %81 = fadd contract double %58, %80, !dbg !112
  %82 = or i32 %57, %25, !dbg !126
  %83 = icmp slt i32 %82, 0, !dbg !126
  %84 = or i1 %26, %61
  %85 = select i1 %83, i1 true, i1 %84, !dbg !126
  br i1 %85, label %96, label %86, !dbg !126

86:                                               ; preds = %79
  %87 = add nsw i32 %63, %25, !dbg !127
  %88 = sext i32 %87 to i64, !dbg !128
  %89 = getelementptr inbounds double, ptr %2, i64 %88, !dbg !128
  %cusan_origPtrInt42 = ptrtoint ptr %2 to i64, !dbg !128
  %cusan_gepPtrInt43 = ptrtoint ptr %89 to i64, !dbg !128
  %cusan_isLocalShifted44 = lshr i64 %cusan_origPtrInt42, 48, !dbg !128
  %cusan_isLocal45 = and i64 %cusan_isLocalShifted44, 1, !dbg !128
  %cusan_dynOff46 = mul i64 %cusan_isLocal45, 8, !dbg !128
  %cusan_dynOff47 = add i64 %cusan_dynOff46, 41, !dbg !128
  %cusan_tagPart48 = lshr i64 %cusan_origPtrInt42, %cusan_dynOff47, !dbg !128
  %cusan_tag49 = and i64 %cusan_tagPart48, 63, !dbg !128
  %cusan_shiftBaseSize50 = add i64 %cusan_tag49, 3, !dbg !128
  %cusan_leastBits51 = xor i64 %cusan_origPtrInt42, %cusan_gepPtrInt43, !dbg !128
  %cusan_isInvalid52 = lshr i64 %cusan_leastBits51, %cusan_shiftBaseSize50, !dbg !128
  %cusan_isInvalidCmp53 = icmp ugt i64 %cusan_isInvalid52, 0, !dbg !128
  %cusan_isInvalidZExt54 = zext i1 %cusan_isInvalidCmp53 to i64, !dbg !128
  %cusan_isInvalidShifted55 = shl i64 %cusan_isInvalidZExt54, 63, !dbg !128
  %cusan_newGEPInt56 = or i64 %cusan_gepPtrInt43, %cusan_isInvalidShifted55, !dbg !128
  %cusan_newGEP57 = inttoptr i64 %cusan_newGEPInt56 to ptr, !dbg !128
  %cusan_ptrInt247 = ptrtoint ptr %cusan_newGEP57 to i64, !dbg !128
  %cusan_isInvalidPtr248 = icmp uge i64 %cusan_ptrInt247, -9223372036854775808, !dbg !128
  %cusan_rawPtrInt249 = and i64 %cusan_ptrInt247, -1152640029630136321, !dbg !128
  %cusan_rawPtr250 = inttoptr i64 %cusan_rawPtrInt249 to ptr, !dbg !128
  %cusan_isLocalShifted251 = lshr i64 %cusan_ptrInt247, 48, !dbg !128
  %cusan_isLocal252 = and i64 %cusan_isLocalShifted251, 1, !dbg !128
  %cusan_dynOff253 = mul i64 %cusan_isLocal252, 8, !dbg !128
  %cusan_dynOff254 = add i64 %cusan_dynOff253, 41, !dbg !128
  %cusan_ptrEpoch255 = lshr i64 %cusan_ptrInt247, 54, !dbg !128
  %cusan_ptrEpochCast256 = trunc i64 %cusan_ptrEpoch255 to i8, !dbg !128
  %cusan_isEpochInvalid257 = icmp ugt i8 %cusan_ptrEpochCast256, %cusan_epochRem, !dbg !128
  %cusan_isLocali1258 = trunc i64 %cusan_isLocal252 to i1, !dbg !128
  %cusan_isEpochInvalidOrPtr259 = and i1 %cusan_isEpochInvalid257, %cusan_isLocali1258, !dbg !128
  %cusan_tagPart260 = lshr i64 %cusan_ptrInt247, %cusan_dynOff254, !dbg !128
  %cusan_tag261 = and i64 %cusan_tagPart260, 63, !dbg !128
  %cusan_alignMask262 = shl i64 8, %cusan_tag261, !dbg !128
  %cusan_alignMask263 = sub i64 %cusan_alignMask262, 1, !dbg !128
  %cusan_alignMask264 = xor i64 %cusan_alignMask263, -1, !dbg !128
  %cusan_alignedPtrInt265 = and i64 %cusan_rawPtrInt249, %cusan_alignMask264, !dbg !128
  %cusan_alignedPtr266 = inttoptr i64 %cusan_alignedPtrInt265 to ptr, !dbg !128
  %cusan_exactSize267 = load i64, ptr %cusan_alignedPtr266, align 8, !dbg !128
  %cusan_bound268 = add i64 %cusan_rawPtrInt249, 8, !dbg !128
  %cusan_sizeBound269 = add i64 %cusan_alignedPtrInt265, %cusan_exactSize267, !dbg !128
  %cusan_isInvalid270 = icmp ugt i64 %cusan_bound268, %cusan_sizeBound269, !dbg !128
  %cusan_accessOff271 = sub i64 %cusan_rawPtrInt249, %cusan_alignedPtrInt265, !dbg !128
  %cusan_isInvalidLeft272 = icmp slt i64 %cusan_accessOff271, 8, !dbg !128
  %cusan_isInvalid273 = or i1 %cusan_isInvalid270, %cusan_isInvalidLeft272, !dbg !128
  %cusan_isInvalidFinal274 = or i1 %cusan_isInvalid273, %cusan_isInvalidPtr248, !dbg !128
  %cusan_isInvalidOrEpoch275 = or i1 %cusan_isInvalidFinal274, %cusan_isEpochInvalidOrPtr259, !dbg !128
  br i1 %cusan_isInvalidOrEpoch275, label %cusan_warn276, label %mem.cont277, !dbg !128, !prof !18

mem.cont277:                                      ; preds = %cusan_warn276, %86
  %90 = load double, ptr %cusan_rawPtr250, align 8, !dbg !128, !tbaa !30, !cusan_instrumented !13
  %91 = add i32 %64, %25, !dbg !129
  %92 = sext i32 %91 to i64, !dbg !130
  %93 = getelementptr inbounds double, ptr %0, i64 %92, !dbg !130
  %cusan_origPtrInt58 = ptrtoint ptr %0 to i64, !dbg !130
  %cusan_gepPtrInt59 = ptrtoint ptr %93 to i64, !dbg !130
  %cusan_isLocalShifted60 = lshr i64 %cusan_origPtrInt58, 48, !dbg !130
  %cusan_isLocal61 = and i64 %cusan_isLocalShifted60, 1, !dbg !130
  %cusan_dynOff62 = mul i64 %cusan_isLocal61, 8, !dbg !130
  %cusan_dynOff63 = add i64 %cusan_dynOff62, 41, !dbg !130
  %cusan_tagPart64 = lshr i64 %cusan_origPtrInt58, %cusan_dynOff63, !dbg !130
  %cusan_tag65 = and i64 %cusan_tagPart64, 63, !dbg !130
  %cusan_shiftBaseSize66 = add i64 %cusan_tag65, 3, !dbg !130
  %cusan_leastBits67 = xor i64 %cusan_origPtrInt58, %cusan_gepPtrInt59, !dbg !130
  %cusan_isInvalid68 = lshr i64 %cusan_leastBits67, %cusan_shiftBaseSize66, !dbg !130
  %cusan_isInvalidCmp69 = icmp ugt i64 %cusan_isInvalid68, 0, !dbg !130
  %cusan_isInvalidZExt70 = zext i1 %cusan_isInvalidCmp69 to i64, !dbg !130
  %cusan_isInvalidShifted71 = shl i64 %cusan_isInvalidZExt70, 63, !dbg !130
  %cusan_newGEPInt72 = or i64 %cusan_gepPtrInt59, %cusan_isInvalidShifted71, !dbg !130
  %cusan_newGEP73 = inttoptr i64 %cusan_newGEPInt72 to ptr, !dbg !130
  %cusan_ptrInt278 = ptrtoint ptr %cusan_newGEP73 to i64, !dbg !130
  %cusan_isInvalidPtr279 = icmp uge i64 %cusan_ptrInt278, -9223372036854775808, !dbg !130
  %cusan_rawPtrInt280 = and i64 %cusan_ptrInt278, -1152640029630136321, !dbg !130
  %cusan_rawPtr281 = inttoptr i64 %cusan_rawPtrInt280 to ptr, !dbg !130
  %cusan_isLocalShifted282 = lshr i64 %cusan_ptrInt278, 48, !dbg !130
  %cusan_isLocal283 = and i64 %cusan_isLocalShifted282, 1, !dbg !130
  %cusan_dynOff284 = mul i64 %cusan_isLocal283, 8, !dbg !130
  %cusan_dynOff285 = add i64 %cusan_dynOff284, 41, !dbg !130
  %cusan_ptrEpoch286 = lshr i64 %cusan_ptrInt278, 54, !dbg !130
  %cusan_ptrEpochCast287 = trunc i64 %cusan_ptrEpoch286 to i8, !dbg !130
  %cusan_isEpochInvalid288 = icmp ugt i8 %cusan_ptrEpochCast287, %cusan_epochRem, !dbg !130
  %cusan_isLocali1289 = trunc i64 %cusan_isLocal283 to i1, !dbg !130
  %cusan_isEpochInvalidOrPtr290 = and i1 %cusan_isEpochInvalid288, %cusan_isLocali1289, !dbg !130
  %cusan_tagPart291 = lshr i64 %cusan_ptrInt278, %cusan_dynOff285, !dbg !130
  %cusan_tag292 = and i64 %cusan_tagPart291, 63, !dbg !130
  %cusan_alignMask293 = shl i64 8, %cusan_tag292, !dbg !130
  %cusan_alignMask294 = sub i64 %cusan_alignMask293, 1, !dbg !130
  %cusan_alignMask295 = xor i64 %cusan_alignMask294, -1, !dbg !130
  %cusan_alignedPtrInt296 = and i64 %cusan_rawPtrInt280, %cusan_alignMask295, !dbg !130
  %cusan_alignedPtr297 = inttoptr i64 %cusan_alignedPtrInt296 to ptr, !dbg !130
  %cusan_exactSize298 = load i64, ptr %cusan_alignedPtr297, align 8, !dbg !130
  %cusan_bound299 = add i64 %cusan_rawPtrInt280, 8, !dbg !130
  %cusan_sizeBound300 = add i64 %cusan_alignedPtrInt296, %cusan_exactSize298, !dbg !130
  %cusan_isInvalid301 = icmp ugt i64 %cusan_bound299, %cusan_sizeBound300, !dbg !130
  %cusan_accessOff302 = sub i64 %cusan_rawPtrInt280, %cusan_alignedPtrInt296, !dbg !130
  %cusan_isInvalidLeft303 = icmp slt i64 %cusan_accessOff302, 8, !dbg !130
  %cusan_isInvalid304 = or i1 %cusan_isInvalid301, %cusan_isInvalidLeft303, !dbg !130
  %cusan_isInvalidFinal305 = or i1 %cusan_isInvalid304, %cusan_isInvalidPtr279, !dbg !130
  %cusan_isInvalidOrEpoch306 = or i1 %cusan_isInvalidFinal305, %cusan_isEpochInvalidOrPtr290, !dbg !130
  br i1 %cusan_isInvalidOrEpoch306, label %cusan_warn307, label %mem.cont308, !dbg !130, !prof !18

mem.cont308:                                      ; preds = %cusan_warn307, %mem.cont277
  %94 = load double, ptr %cusan_rawPtr281, align 8, !dbg !130, !tbaa !30, !cusan_instrumented !13
  %95 = fmul contract double %90, %94, !dbg !131
  br label %96

96:                                               ; preds = %mem.cont308, %79
  %97 = phi double [ %95, %mem.cont308 ], [ 0.000000e+00, %79 ]
  %98 = fadd contract double %81, %97, !dbg !112
  %99 = icmp slt i32 %57, 0, !dbg !126
  %100 = or i1 %27, %61
  %101 = select i1 %99, i1 true, i1 %100, !dbg !126
  br i1 %101, label %112, label %102, !dbg !126

102:                                              ; preds = %96
  %103 = or disjoint i32 %63, %17, !dbg !127
  %104 = zext nneg i32 %103 to i64, !dbg !128
  %105 = getelementptr inbounds nuw double, ptr %2, i64 %104, !dbg !128
  %cusan_origPtrInt74 = ptrtoint ptr %2 to i64, !dbg !128
  %cusan_gepPtrInt75 = ptrtoint ptr %105 to i64, !dbg !128
  %cusan_isLocalShifted76 = lshr i64 %cusan_origPtrInt74, 48, !dbg !128
  %cusan_isLocal77 = and i64 %cusan_isLocalShifted76, 1, !dbg !128
  %cusan_dynOff78 = mul i64 %cusan_isLocal77, 8, !dbg !128
  %cusan_dynOff79 = add i64 %cusan_dynOff78, 41, !dbg !128
  %cusan_tagPart80 = lshr i64 %cusan_origPtrInt74, %cusan_dynOff79, !dbg !128
  %cusan_tag81 = and i64 %cusan_tagPart80, 63, !dbg !128
  %cusan_shiftBaseSize82 = add i64 %cusan_tag81, 3, !dbg !128
  %cusan_leastBits83 = xor i64 %cusan_origPtrInt74, %cusan_gepPtrInt75, !dbg !128
  %cusan_isInvalid84 = lshr i64 %cusan_leastBits83, %cusan_shiftBaseSize82, !dbg !128
  %cusan_isInvalidCmp85 = icmp ugt i64 %cusan_isInvalid84, 0, !dbg !128
  %cusan_isInvalidZExt86 = zext i1 %cusan_isInvalidCmp85 to i64, !dbg !128
  %cusan_isInvalidShifted87 = shl i64 %cusan_isInvalidZExt86, 63, !dbg !128
  %cusan_newGEPInt88 = or i64 %cusan_gepPtrInt75, %cusan_isInvalidShifted87, !dbg !128
  %cusan_newGEP89 = inttoptr i64 %cusan_newGEPInt88 to ptr, !dbg !128
  %cusan_ptrInt309 = ptrtoint ptr %cusan_newGEP89 to i64, !dbg !128
  %cusan_isInvalidPtr310 = icmp uge i64 %cusan_ptrInt309, -9223372036854775808, !dbg !128
  %cusan_rawPtrInt311 = and i64 %cusan_ptrInt309, -1152640029630136321, !dbg !128
  %cusan_rawPtr312 = inttoptr i64 %cusan_rawPtrInt311 to ptr, !dbg !128
  %cusan_isLocalShifted313 = lshr i64 %cusan_ptrInt309, 48, !dbg !128
  %cusan_isLocal314 = and i64 %cusan_isLocalShifted313, 1, !dbg !128
  %cusan_dynOff315 = mul i64 %cusan_isLocal314, 8, !dbg !128
  %cusan_dynOff316 = add i64 %cusan_dynOff315, 41, !dbg !128
  %cusan_ptrEpoch317 = lshr i64 %cusan_ptrInt309, 54, !dbg !128
  %cusan_ptrEpochCast318 = trunc i64 %cusan_ptrEpoch317 to i8, !dbg !128
  %cusan_isEpochInvalid319 = icmp ugt i8 %cusan_ptrEpochCast318, %cusan_epochRem, !dbg !128
  %cusan_isLocali1320 = trunc i64 %cusan_isLocal314 to i1, !dbg !128
  %cusan_isEpochInvalidOrPtr321 = and i1 %cusan_isEpochInvalid319, %cusan_isLocali1320, !dbg !128
  %cusan_tagPart322 = lshr i64 %cusan_ptrInt309, %cusan_dynOff316, !dbg !128
  %cusan_tag323 = and i64 %cusan_tagPart322, 63, !dbg !128
  %cusan_alignMask324 = shl i64 8, %cusan_tag323, !dbg !128
  %cusan_alignMask325 = sub i64 %cusan_alignMask324, 1, !dbg !128
  %cusan_alignMask326 = xor i64 %cusan_alignMask325, -1, !dbg !128
  %cusan_alignedPtrInt327 = and i64 %cusan_rawPtrInt311, %cusan_alignMask326, !dbg !128
  %cusan_alignedPtr328 = inttoptr i64 %cusan_alignedPtrInt327 to ptr, !dbg !128
  %cusan_exactSize329 = load i64, ptr %cusan_alignedPtr328, align 8, !dbg !128
  %cusan_bound330 = add i64 %cusan_rawPtrInt311, 8, !dbg !128
  %cusan_sizeBound331 = add i64 %cusan_alignedPtrInt327, %cusan_exactSize329, !dbg !128
  %cusan_isInvalid332 = icmp ugt i64 %cusan_bound330, %cusan_sizeBound331, !dbg !128
  %cusan_accessOff333 = sub i64 %cusan_rawPtrInt311, %cusan_alignedPtrInt327, !dbg !128
  %cusan_isInvalidLeft334 = icmp slt i64 %cusan_accessOff333, 8, !dbg !128
  %cusan_isInvalid335 = or i1 %cusan_isInvalid332, %cusan_isInvalidLeft334, !dbg !128
  %cusan_isInvalidFinal336 = or i1 %cusan_isInvalid335, %cusan_isInvalidPtr310, !dbg !128
  %cusan_isInvalidOrEpoch337 = or i1 %cusan_isInvalidFinal336, %cusan_isEpochInvalidOrPtr321, !dbg !128
  br i1 %cusan_isInvalidOrEpoch337, label %cusan_warn338, label %mem.cont339, !dbg !128, !prof !18

mem.cont339:                                      ; preds = %cusan_warn338, %102
  %106 = load double, ptr %cusan_rawPtr312, align 8, !dbg !128, !tbaa !30, !cusan_instrumented !13
  %107 = add i32 %64, %17, !dbg !129
  %108 = sext i32 %107 to i64, !dbg !130
  %109 = getelementptr inbounds double, ptr %0, i64 %108, !dbg !130
  %cusan_origPtrInt90 = ptrtoint ptr %0 to i64, !dbg !130
  %cusan_gepPtrInt91 = ptrtoint ptr %109 to i64, !dbg !130
  %cusan_isLocalShifted92 = lshr i64 %cusan_origPtrInt90, 48, !dbg !130
  %cusan_isLocal93 = and i64 %cusan_isLocalShifted92, 1, !dbg !130
  %cusan_dynOff94 = mul i64 %cusan_isLocal93, 8, !dbg !130
  %cusan_dynOff95 = add i64 %cusan_dynOff94, 41, !dbg !130
  %cusan_tagPart96 = lshr i64 %cusan_origPtrInt90, %cusan_dynOff95, !dbg !130
  %cusan_tag97 = and i64 %cusan_tagPart96, 63, !dbg !130
  %cusan_shiftBaseSize98 = add i64 %cusan_tag97, 3, !dbg !130
  %cusan_leastBits99 = xor i64 %cusan_origPtrInt90, %cusan_gepPtrInt91, !dbg !130
  %cusan_isInvalid100 = lshr i64 %cusan_leastBits99, %cusan_shiftBaseSize98, !dbg !130
  %cusan_isInvalidCmp101 = icmp ugt i64 %cusan_isInvalid100, 0, !dbg !130
  %cusan_isInvalidZExt102 = zext i1 %cusan_isInvalidCmp101 to i64, !dbg !130
  %cusan_isInvalidShifted103 = shl i64 %cusan_isInvalidZExt102, 63, !dbg !130
  %cusan_newGEPInt104 = or i64 %cusan_gepPtrInt91, %cusan_isInvalidShifted103, !dbg !130
  %cusan_newGEP105 = inttoptr i64 %cusan_newGEPInt104 to ptr, !dbg !130
  %cusan_ptrInt340 = ptrtoint ptr %cusan_newGEP105 to i64, !dbg !130
  %cusan_isInvalidPtr341 = icmp uge i64 %cusan_ptrInt340, -9223372036854775808, !dbg !130
  %cusan_rawPtrInt342 = and i64 %cusan_ptrInt340, -1152640029630136321, !dbg !130
  %cusan_rawPtr343 = inttoptr i64 %cusan_rawPtrInt342 to ptr, !dbg !130
  %cusan_isLocalShifted344 = lshr i64 %cusan_ptrInt340, 48, !dbg !130
  %cusan_isLocal345 = and i64 %cusan_isLocalShifted344, 1, !dbg !130
  %cusan_dynOff346 = mul i64 %cusan_isLocal345, 8, !dbg !130
  %cusan_dynOff347 = add i64 %cusan_dynOff346, 41, !dbg !130
  %cusan_ptrEpoch348 = lshr i64 %cusan_ptrInt340, 54, !dbg !130
  %cusan_ptrEpochCast349 = trunc i64 %cusan_ptrEpoch348 to i8, !dbg !130
  %cusan_isEpochInvalid350 = icmp ugt i8 %cusan_ptrEpochCast349, %cusan_epochRem, !dbg !130
  %cusan_isLocali1351 = trunc i64 %cusan_isLocal345 to i1, !dbg !130
  %cusan_isEpochInvalidOrPtr352 = and i1 %cusan_isEpochInvalid350, %cusan_isLocali1351, !dbg !130
  %cusan_tagPart353 = lshr i64 %cusan_ptrInt340, %cusan_dynOff347, !dbg !130
  %cusan_tag354 = and i64 %cusan_tagPart353, 63, !dbg !130
  %cusan_alignMask355 = shl i64 8, %cusan_tag354, !dbg !130
  %cusan_alignMask356 = sub i64 %cusan_alignMask355, 1, !dbg !130
  %cusan_alignMask357 = xor i64 %cusan_alignMask356, -1, !dbg !130
  %cusan_alignedPtrInt358 = and i64 %cusan_rawPtrInt342, %cusan_alignMask357, !dbg !130
  %cusan_alignedPtr359 = inttoptr i64 %cusan_alignedPtrInt358 to ptr, !dbg !130
  %cusan_exactSize360 = load i64, ptr %cusan_alignedPtr359, align 8, !dbg !130
  %cusan_bound361 = add i64 %cusan_rawPtrInt342, 8, !dbg !130
  %cusan_sizeBound362 = add i64 %cusan_alignedPtrInt358, %cusan_exactSize360, !dbg !130
  %cusan_isInvalid363 = icmp ugt i64 %cusan_bound361, %cusan_sizeBound362, !dbg !130
  %cusan_accessOff364 = sub i64 %cusan_rawPtrInt342, %cusan_alignedPtrInt358, !dbg !130
  %cusan_isInvalidLeft365 = icmp slt i64 %cusan_accessOff364, 8, !dbg !130
  %cusan_isInvalid366 = or i1 %cusan_isInvalid363, %cusan_isInvalidLeft365, !dbg !130
  %cusan_isInvalidFinal367 = or i1 %cusan_isInvalid366, %cusan_isInvalidPtr341, !dbg !130
  %cusan_isInvalidOrEpoch368 = or i1 %cusan_isInvalidFinal367, %cusan_isEpochInvalidOrPtr352, !dbg !130
  br i1 %cusan_isInvalidOrEpoch368, label %cusan_warn369, label %mem.cont370, !dbg !130, !prof !18

mem.cont370:                                      ; preds = %cusan_warn369, %mem.cont339
  %110 = load double, ptr %cusan_rawPtr343, align 8, !dbg !130, !tbaa !30, !cusan_instrumented !13
  %111 = fmul contract double %106, %110, !dbg !131
  br label %112

112:                                              ; preds = %mem.cont370, %96
  %113 = phi double [ %111, %mem.cont370 ], [ 0.000000e+00, %96 ]
  %114 = fadd contract double %98, %113, !dbg !112
  %115 = or i1 %29, %61
  %116 = select i1 %99, i1 true, i1 %115, !dbg !126
  br i1 %116, label %127, label %117, !dbg !126

117:                                              ; preds = %112
  %118 = add nuw nsw i32 %63, %28, !dbg !127
  %119 = zext nneg i32 %118 to i64, !dbg !128
  %120 = getelementptr inbounds nuw double, ptr %2, i64 %119, !dbg !128
  %cusan_origPtrInt106 = ptrtoint ptr %2 to i64, !dbg !128
  %cusan_gepPtrInt107 = ptrtoint ptr %120 to i64, !dbg !128
  %cusan_isLocalShifted108 = lshr i64 %cusan_origPtrInt106, 48, !dbg !128
  %cusan_isLocal109 = and i64 %cusan_isLocalShifted108, 1, !dbg !128
  %cusan_dynOff110 = mul i64 %cusan_isLocal109, 8, !dbg !128
  %cusan_dynOff111 = add i64 %cusan_dynOff110, 41, !dbg !128
  %cusan_tagPart112 = lshr i64 %cusan_origPtrInt106, %cusan_dynOff111, !dbg !128
  %cusan_tag113 = and i64 %cusan_tagPart112, 63, !dbg !128
  %cusan_shiftBaseSize114 = add i64 %cusan_tag113, 3, !dbg !128
  %cusan_leastBits115 = xor i64 %cusan_origPtrInt106, %cusan_gepPtrInt107, !dbg !128
  %cusan_isInvalid116 = lshr i64 %cusan_leastBits115, %cusan_shiftBaseSize114, !dbg !128
  %cusan_isInvalidCmp117 = icmp ugt i64 %cusan_isInvalid116, 0, !dbg !128
  %cusan_isInvalidZExt118 = zext i1 %cusan_isInvalidCmp117 to i64, !dbg !128
  %cusan_isInvalidShifted119 = shl i64 %cusan_isInvalidZExt118, 63, !dbg !128
  %cusan_newGEPInt120 = or i64 %cusan_gepPtrInt107, %cusan_isInvalidShifted119, !dbg !128
  %cusan_newGEP121 = inttoptr i64 %cusan_newGEPInt120 to ptr, !dbg !128
  %cusan_ptrInt371 = ptrtoint ptr %cusan_newGEP121 to i64, !dbg !128
  %cusan_isInvalidPtr372 = icmp uge i64 %cusan_ptrInt371, -9223372036854775808, !dbg !128
  %cusan_rawPtrInt373 = and i64 %cusan_ptrInt371, -1152640029630136321, !dbg !128
  %cusan_rawPtr374 = inttoptr i64 %cusan_rawPtrInt373 to ptr, !dbg !128
  %cusan_isLocalShifted375 = lshr i64 %cusan_ptrInt371, 48, !dbg !128
  %cusan_isLocal376 = and i64 %cusan_isLocalShifted375, 1, !dbg !128
  %cusan_dynOff377 = mul i64 %cusan_isLocal376, 8, !dbg !128
  %cusan_dynOff378 = add i64 %cusan_dynOff377, 41, !dbg !128
  %cusan_ptrEpoch379 = lshr i64 %cusan_ptrInt371, 54, !dbg !128
  %cusan_ptrEpochCast380 = trunc i64 %cusan_ptrEpoch379 to i8, !dbg !128
  %cusan_isEpochInvalid381 = icmp ugt i8 %cusan_ptrEpochCast380, %cusan_epochRem, !dbg !128
  %cusan_isLocali1382 = trunc i64 %cusan_isLocal376 to i1, !dbg !128
  %cusan_isEpochInvalidOrPtr383 = and i1 %cusan_isEpochInvalid381, %cusan_isLocali1382, !dbg !128
  %cusan_tagPart384 = lshr i64 %cusan_ptrInt371, %cusan_dynOff378, !dbg !128
  %cusan_tag385 = and i64 %cusan_tagPart384, 63, !dbg !128
  %cusan_alignMask386 = shl i64 8, %cusan_tag385, !dbg !128
  %cusan_alignMask387 = sub i64 %cusan_alignMask386, 1, !dbg !128
  %cusan_alignMask388 = xor i64 %cusan_alignMask387, -1, !dbg !128
  %cusan_alignedPtrInt389 = and i64 %cusan_rawPtrInt373, %cusan_alignMask388, !dbg !128
  %cusan_alignedPtr390 = inttoptr i64 %cusan_alignedPtrInt389 to ptr, !dbg !128
  %cusan_exactSize391 = load i64, ptr %cusan_alignedPtr390, align 8, !dbg !128
  %cusan_bound392 = add i64 %cusan_rawPtrInt373, 8, !dbg !128
  %cusan_sizeBound393 = add i64 %cusan_alignedPtrInt389, %cusan_exactSize391, !dbg !128
  %cusan_isInvalid394 = icmp ugt i64 %cusan_bound392, %cusan_sizeBound393, !dbg !128
  %cusan_accessOff395 = sub i64 %cusan_rawPtrInt373, %cusan_alignedPtrInt389, !dbg !128
  %cusan_isInvalidLeft396 = icmp slt i64 %cusan_accessOff395, 8, !dbg !128
  %cusan_isInvalid397 = or i1 %cusan_isInvalid394, %cusan_isInvalidLeft396, !dbg !128
  %cusan_isInvalidFinal398 = or i1 %cusan_isInvalid397, %cusan_isInvalidPtr372, !dbg !128
  %cusan_isInvalidOrEpoch399 = or i1 %cusan_isInvalidFinal398, %cusan_isEpochInvalidOrPtr383, !dbg !128
  br i1 %cusan_isInvalidOrEpoch399, label %cusan_warn400, label %mem.cont401, !dbg !128, !prof !18

mem.cont401:                                      ; preds = %cusan_warn400, %117
  %121 = load double, ptr %cusan_rawPtr374, align 8, !dbg !128, !tbaa !30, !cusan_instrumented !13
  %122 = add i32 %64, %28, !dbg !129
  %123 = sext i32 %122 to i64, !dbg !130
  %124 = getelementptr inbounds double, ptr %0, i64 %123, !dbg !130
  %cusan_origPtrInt122 = ptrtoint ptr %0 to i64, !dbg !130
  %cusan_gepPtrInt123 = ptrtoint ptr %124 to i64, !dbg !130
  %cusan_isLocalShifted124 = lshr i64 %cusan_origPtrInt122, 48, !dbg !130
  %cusan_isLocal125 = and i64 %cusan_isLocalShifted124, 1, !dbg !130
  %cusan_dynOff126 = mul i64 %cusan_isLocal125, 8, !dbg !130
  %cusan_dynOff127 = add i64 %cusan_dynOff126, 41, !dbg !130
  %cusan_tagPart128 = lshr i64 %cusan_origPtrInt122, %cusan_dynOff127, !dbg !130
  %cusan_tag129 = and i64 %cusan_tagPart128, 63, !dbg !130
  %cusan_shiftBaseSize130 = add i64 %cusan_tag129, 3, !dbg !130
  %cusan_leastBits131 = xor i64 %cusan_origPtrInt122, %cusan_gepPtrInt123, !dbg !130
  %cusan_isInvalid132 = lshr i64 %cusan_leastBits131, %cusan_shiftBaseSize130, !dbg !130
  %cusan_isInvalidCmp133 = icmp ugt i64 %cusan_isInvalid132, 0, !dbg !130
  %cusan_isInvalidZExt134 = zext i1 %cusan_isInvalidCmp133 to i64, !dbg !130
  %cusan_isInvalidShifted135 = shl i64 %cusan_isInvalidZExt134, 63, !dbg !130
  %cusan_newGEPInt136 = or i64 %cusan_gepPtrInt123, %cusan_isInvalidShifted135, !dbg !130
  %cusan_newGEP137 = inttoptr i64 %cusan_newGEPInt136 to ptr, !dbg !130
  %cusan_ptrInt402 = ptrtoint ptr %cusan_newGEP137 to i64, !dbg !130
  %cusan_isInvalidPtr403 = icmp uge i64 %cusan_ptrInt402, -9223372036854775808, !dbg !130
  %cusan_rawPtrInt404 = and i64 %cusan_ptrInt402, -1152640029630136321, !dbg !130
  %cusan_rawPtr405 = inttoptr i64 %cusan_rawPtrInt404 to ptr, !dbg !130
  %cusan_isLocalShifted406 = lshr i64 %cusan_ptrInt402, 48, !dbg !130
  %cusan_isLocal407 = and i64 %cusan_isLocalShifted406, 1, !dbg !130
  %cusan_dynOff408 = mul i64 %cusan_isLocal407, 8, !dbg !130
  %cusan_dynOff409 = add i64 %cusan_dynOff408, 41, !dbg !130
  %cusan_ptrEpoch410 = lshr i64 %cusan_ptrInt402, 54, !dbg !130
  %cusan_ptrEpochCast411 = trunc i64 %cusan_ptrEpoch410 to i8, !dbg !130
  %cusan_isEpochInvalid412 = icmp ugt i8 %cusan_ptrEpochCast411, %cusan_epochRem, !dbg !130
  %cusan_isLocali1413 = trunc i64 %cusan_isLocal407 to i1, !dbg !130
  %cusan_isEpochInvalidOrPtr414 = and i1 %cusan_isEpochInvalid412, %cusan_isLocali1413, !dbg !130
  %cusan_tagPart415 = lshr i64 %cusan_ptrInt402, %cusan_dynOff409, !dbg !130
  %cusan_tag416 = and i64 %cusan_tagPart415, 63, !dbg !130
  %cusan_alignMask417 = shl i64 8, %cusan_tag416, !dbg !130
  %cusan_alignMask418 = sub i64 %cusan_alignMask417, 1, !dbg !130
  %cusan_alignMask419 = xor i64 %cusan_alignMask418, -1, !dbg !130
  %cusan_alignedPtrInt420 = and i64 %cusan_rawPtrInt404, %cusan_alignMask419, !dbg !130
  %cusan_alignedPtr421 = inttoptr i64 %cusan_alignedPtrInt420 to ptr, !dbg !130
  %cusan_exactSize422 = load i64, ptr %cusan_alignedPtr421, align 8, !dbg !130
  %cusan_bound423 = add i64 %cusan_rawPtrInt404, 8, !dbg !130
  %cusan_sizeBound424 = add i64 %cusan_alignedPtrInt420, %cusan_exactSize422, !dbg !130
  %cusan_isInvalid425 = icmp ugt i64 %cusan_bound423, %cusan_sizeBound424, !dbg !130
  %cusan_accessOff426 = sub i64 %cusan_rawPtrInt404, %cusan_alignedPtrInt420, !dbg !130
  %cusan_isInvalidLeft427 = icmp slt i64 %cusan_accessOff426, 8, !dbg !130
  %cusan_isInvalid428 = or i1 %cusan_isInvalid425, %cusan_isInvalidLeft427, !dbg !130
  %cusan_isInvalidFinal429 = or i1 %cusan_isInvalid428, %cusan_isInvalidPtr403, !dbg !130
  %cusan_isInvalidOrEpoch430 = or i1 %cusan_isInvalidFinal429, %cusan_isEpochInvalidOrPtr414, !dbg !130
  br i1 %cusan_isInvalidOrEpoch430, label %cusan_warn431, label %mem.cont432, !dbg !130, !prof !18

mem.cont432:                                      ; preds = %cusan_warn431, %mem.cont401
  %125 = load double, ptr %cusan_rawPtr405, align 8, !dbg !130, !tbaa !30, !cusan_instrumented !13
  %126 = fmul contract double %121, %125, !dbg !131
  br label %127

127:                                              ; preds = %mem.cont432, %112
  %128 = phi double [ %126, %mem.cont432 ], [ 0.000000e+00, %112 ]
  %129 = fadd contract double %114, %128, !dbg !112
  %130 = or i1 %31, %61
  %131 = select i1 %99, i1 true, i1 %130, !dbg !126
  br i1 %131, label %142, label %132, !dbg !126

132:                                              ; preds = %127
  %133 = add nuw nsw i32 %63, %30, !dbg !127
  %134 = zext nneg i32 %133 to i64, !dbg !128
  %135 = getelementptr inbounds nuw double, ptr %2, i64 %134, !dbg !128
  %cusan_origPtrInt138 = ptrtoint ptr %2 to i64, !dbg !128
  %cusan_gepPtrInt139 = ptrtoint ptr %135 to i64, !dbg !128
  %cusan_isLocalShifted140 = lshr i64 %cusan_origPtrInt138, 48, !dbg !128
  %cusan_isLocal141 = and i64 %cusan_isLocalShifted140, 1, !dbg !128
  %cusan_dynOff142 = mul i64 %cusan_isLocal141, 8, !dbg !128
  %cusan_dynOff143 = add i64 %cusan_dynOff142, 41, !dbg !128
  %cusan_tagPart144 = lshr i64 %cusan_origPtrInt138, %cusan_dynOff143, !dbg !128
  %cusan_tag145 = and i64 %cusan_tagPart144, 63, !dbg !128
  %cusan_shiftBaseSize146 = add i64 %cusan_tag145, 3, !dbg !128
  %cusan_leastBits147 = xor i64 %cusan_origPtrInt138, %cusan_gepPtrInt139, !dbg !128
  %cusan_isInvalid148 = lshr i64 %cusan_leastBits147, %cusan_shiftBaseSize146, !dbg !128
  %cusan_isInvalidCmp149 = icmp ugt i64 %cusan_isInvalid148, 0, !dbg !128
  %cusan_isInvalidZExt150 = zext i1 %cusan_isInvalidCmp149 to i64, !dbg !128
  %cusan_isInvalidShifted151 = shl i64 %cusan_isInvalidZExt150, 63, !dbg !128
  %cusan_newGEPInt152 = or i64 %cusan_gepPtrInt139, %cusan_isInvalidShifted151, !dbg !128
  %cusan_newGEP153 = inttoptr i64 %cusan_newGEPInt152 to ptr, !dbg !128
  %cusan_ptrInt433 = ptrtoint ptr %cusan_newGEP153 to i64, !dbg !128
  %cusan_isInvalidPtr434 = icmp uge i64 %cusan_ptrInt433, -9223372036854775808, !dbg !128
  %cusan_rawPtrInt435 = and i64 %cusan_ptrInt433, -1152640029630136321, !dbg !128
  %cusan_rawPtr436 = inttoptr i64 %cusan_rawPtrInt435 to ptr, !dbg !128
  %cusan_isLocalShifted437 = lshr i64 %cusan_ptrInt433, 48, !dbg !128
  %cusan_isLocal438 = and i64 %cusan_isLocalShifted437, 1, !dbg !128
  %cusan_dynOff439 = mul i64 %cusan_isLocal438, 8, !dbg !128
  %cusan_dynOff440 = add i64 %cusan_dynOff439, 41, !dbg !128
  %cusan_ptrEpoch441 = lshr i64 %cusan_ptrInt433, 54, !dbg !128
  %cusan_ptrEpochCast442 = trunc i64 %cusan_ptrEpoch441 to i8, !dbg !128
  %cusan_isEpochInvalid443 = icmp ugt i8 %cusan_ptrEpochCast442, %cusan_epochRem, !dbg !128
  %cusan_isLocali1444 = trunc i64 %cusan_isLocal438 to i1, !dbg !128
  %cusan_isEpochInvalidOrPtr445 = and i1 %cusan_isEpochInvalid443, %cusan_isLocali1444, !dbg !128
  %cusan_tagPart446 = lshr i64 %cusan_ptrInt433, %cusan_dynOff440, !dbg !128
  %cusan_tag447 = and i64 %cusan_tagPart446, 63, !dbg !128
  %cusan_alignMask448 = shl i64 8, %cusan_tag447, !dbg !128
  %cusan_alignMask449 = sub i64 %cusan_alignMask448, 1, !dbg !128
  %cusan_alignMask450 = xor i64 %cusan_alignMask449, -1, !dbg !128
  %cusan_alignedPtrInt451 = and i64 %cusan_rawPtrInt435, %cusan_alignMask450, !dbg !128
  %cusan_alignedPtr452 = inttoptr i64 %cusan_alignedPtrInt451 to ptr, !dbg !128
  %cusan_exactSize453 = load i64, ptr %cusan_alignedPtr452, align 8, !dbg !128
  %cusan_bound454 = add i64 %cusan_rawPtrInt435, 8, !dbg !128
  %cusan_sizeBound455 = add i64 %cusan_alignedPtrInt451, %cusan_exactSize453, !dbg !128
  %cusan_isInvalid456 = icmp ugt i64 %cusan_bound454, %cusan_sizeBound455, !dbg !128
  %cusan_accessOff457 = sub i64 %cusan_rawPtrInt435, %cusan_alignedPtrInt451, !dbg !128
  %cusan_isInvalidLeft458 = icmp slt i64 %cusan_accessOff457, 8, !dbg !128
  %cusan_isInvalid459 = or i1 %cusan_isInvalid456, %cusan_isInvalidLeft458, !dbg !128
  %cusan_isInvalidFinal460 = or i1 %cusan_isInvalid459, %cusan_isInvalidPtr434, !dbg !128
  %cusan_isInvalidOrEpoch461 = or i1 %cusan_isInvalidFinal460, %cusan_isEpochInvalidOrPtr445, !dbg !128
  br i1 %cusan_isInvalidOrEpoch461, label %cusan_warn462, label %mem.cont463, !dbg !128, !prof !18

mem.cont463:                                      ; preds = %cusan_warn462, %132
  %136 = load double, ptr %cusan_rawPtr436, align 8, !dbg !128, !tbaa !30, !cusan_instrumented !13
  %137 = add i32 %64, %30, !dbg !129
  %138 = sext i32 %137 to i64, !dbg !130
  %139 = getelementptr inbounds double, ptr %0, i64 %138, !dbg !130
  %cusan_origPtrInt154 = ptrtoint ptr %0 to i64, !dbg !130
  %cusan_gepPtrInt155 = ptrtoint ptr %139 to i64, !dbg !130
  %cusan_isLocalShifted156 = lshr i64 %cusan_origPtrInt154, 48, !dbg !130
  %cusan_isLocal157 = and i64 %cusan_isLocalShifted156, 1, !dbg !130
  %cusan_dynOff158 = mul i64 %cusan_isLocal157, 8, !dbg !130
  %cusan_dynOff159 = add i64 %cusan_dynOff158, 41, !dbg !130
  %cusan_tagPart160 = lshr i64 %cusan_origPtrInt154, %cusan_dynOff159, !dbg !130
  %cusan_tag161 = and i64 %cusan_tagPart160, 63, !dbg !130
  %cusan_shiftBaseSize162 = add i64 %cusan_tag161, 3, !dbg !130
  %cusan_leastBits163 = xor i64 %cusan_origPtrInt154, %cusan_gepPtrInt155, !dbg !130
  %cusan_isInvalid164 = lshr i64 %cusan_leastBits163, %cusan_shiftBaseSize162, !dbg !130
  %cusan_isInvalidCmp165 = icmp ugt i64 %cusan_isInvalid164, 0, !dbg !130
  %cusan_isInvalidZExt166 = zext i1 %cusan_isInvalidCmp165 to i64, !dbg !130
  %cusan_isInvalidShifted167 = shl i64 %cusan_isInvalidZExt166, 63, !dbg !130
  %cusan_newGEPInt168 = or i64 %cusan_gepPtrInt155, %cusan_isInvalidShifted167, !dbg !130
  %cusan_newGEP169 = inttoptr i64 %cusan_newGEPInt168 to ptr, !dbg !130
  %cusan_ptrInt464 = ptrtoint ptr %cusan_newGEP169 to i64, !dbg !130
  %cusan_isInvalidPtr465 = icmp uge i64 %cusan_ptrInt464, -9223372036854775808, !dbg !130
  %cusan_rawPtrInt466 = and i64 %cusan_ptrInt464, -1152640029630136321, !dbg !130
  %cusan_rawPtr467 = inttoptr i64 %cusan_rawPtrInt466 to ptr, !dbg !130
  %cusan_isLocalShifted468 = lshr i64 %cusan_ptrInt464, 48, !dbg !130
  %cusan_isLocal469 = and i64 %cusan_isLocalShifted468, 1, !dbg !130
  %cusan_dynOff470 = mul i64 %cusan_isLocal469, 8, !dbg !130
  %cusan_dynOff471 = add i64 %cusan_dynOff470, 41, !dbg !130
  %cusan_ptrEpoch472 = lshr i64 %cusan_ptrInt464, 54, !dbg !130
  %cusan_ptrEpochCast473 = trunc i64 %cusan_ptrEpoch472 to i8, !dbg !130
  %cusan_isEpochInvalid474 = icmp ugt i8 %cusan_ptrEpochCast473, %cusan_epochRem, !dbg !130
  %cusan_isLocali1475 = trunc i64 %cusan_isLocal469 to i1, !dbg !130
  %cusan_isEpochInvalidOrPtr476 = and i1 %cusan_isEpochInvalid474, %cusan_isLocali1475, !dbg !130
  %cusan_tagPart477 = lshr i64 %cusan_ptrInt464, %cusan_dynOff471, !dbg !130
  %cusan_tag478 = and i64 %cusan_tagPart477, 63, !dbg !130
  %cusan_alignMask479 = shl i64 8, %cusan_tag478, !dbg !130
  %cusan_alignMask480 = sub i64 %cusan_alignMask479, 1, !dbg !130
  %cusan_alignMask481 = xor i64 %cusan_alignMask480, -1, !dbg !130
  %cusan_alignedPtrInt482 = and i64 %cusan_rawPtrInt466, %cusan_alignMask481, !dbg !130
  %cusan_alignedPtr483 = inttoptr i64 %cusan_alignedPtrInt482 to ptr, !dbg !130
  %cusan_exactSize484 = load i64, ptr %cusan_alignedPtr483, align 8, !dbg !130
  %cusan_bound485 = add i64 %cusan_rawPtrInt466, 8, !dbg !130
  %cusan_sizeBound486 = add i64 %cusan_alignedPtrInt482, %cusan_exactSize484, !dbg !130
  %cusan_isInvalid487 = icmp ugt i64 %cusan_bound485, %cusan_sizeBound486, !dbg !130
  %cusan_accessOff488 = sub i64 %cusan_rawPtrInt466, %cusan_alignedPtrInt482, !dbg !130
  %cusan_isInvalidLeft489 = icmp slt i64 %cusan_accessOff488, 8, !dbg !130
  %cusan_isInvalid490 = or i1 %cusan_isInvalid487, %cusan_isInvalidLeft489, !dbg !130
  %cusan_isInvalidFinal491 = or i1 %cusan_isInvalid490, %cusan_isInvalidPtr465, !dbg !130
  %cusan_isInvalidOrEpoch492 = or i1 %cusan_isInvalidFinal491, %cusan_isEpochInvalidOrPtr476, !dbg !130
  br i1 %cusan_isInvalidOrEpoch492, label %cusan_warn493, label %mem.cont494, !dbg !130, !prof !18

mem.cont494:                                      ; preds = %cusan_warn493, %mem.cont463
  %140 = load double, ptr %cusan_rawPtr467, align 8, !dbg !130, !tbaa !30, !cusan_instrumented !13
  %141 = fmul contract double %136, %140, !dbg !131
  br label %142

142:                                              ; preds = %mem.cont494, %127
  %143 = phi double [ %141, %mem.cont494 ], [ 0.000000e+00, %127 ]
  %144 = fadd contract double %129, %143, !dbg !112
  %145 = add nsw i32 %57, 1, !dbg !132
  %146 = icmp eq i32 %57, %32, !dbg !133
  br i1 %146, label %54, label %56, !dbg !123, !llvm.loop !134

147:                                              ; preds = %54, %47
  %148 = phi double [ %55, %54 ], [ %48, %47 ], !dbg !112
  %149 = add nuw nsw i32 %49, 1, !dbg !136
  %150 = icmp eq i32 %149, 32, !dbg !137
  br i1 %150, label %38, label %47, !dbg !110, !llvm.loop !138

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !105, !cusan_instrumented !13
  br label %mem.cont, !dbg !105

cusan_warn183:                                    ; preds = %38
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !117, !cusan_instrumented !13
  br label %mem.cont184, !dbg !117

cusan_warn214:                                    ; preds = %69
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !128, !cusan_instrumented !13
  br label %mem.cont215, !dbg !128

cusan_warn245:                                    ; preds = %mem.cont215
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !130, !cusan_instrumented !13
  br label %mem.cont246, !dbg !130

cusan_warn276:                                    ; preds = %86
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !128, !cusan_instrumented !13
  br label %mem.cont277, !dbg !128

cusan_warn307:                                    ; preds = %mem.cont277
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !130, !cusan_instrumented !13
  br label %mem.cont308, !dbg !130

cusan_warn338:                                    ; preds = %102
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !128, !cusan_instrumented !13
  br label %mem.cont339, !dbg !128

cusan_warn369:                                    ; preds = %mem.cont339
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !130, !cusan_instrumented !13
  br label %mem.cont370, !dbg !130

cusan_warn400:                                    ; preds = %117
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !128, !cusan_instrumented !13
  br label %mem.cont401, !dbg !128

cusan_warn431:                                    ; preds = %mem.cont401
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !130, !cusan_instrumented !13
  br label %mem.cont432, !dbg !130

cusan_warn462:                                    ; preds = %132
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !128, !cusan_instrumented !13
  br label %mem.cont463, !dbg !128

cusan_warn493:                                    ; preds = %mem.cont463
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !130, !cusan_instrumented !13
  br label %mem.cont494, !dbg !130
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18ExecuteFourthLayerPdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !140 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !141
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !141
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !141
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !141
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !141
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !141
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !141
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !141
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !141
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !141
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !141
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !141
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !141
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !141
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !141
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !141
  %6 = add i32 %5, %4, !dbg !141
  %7 = add i32 %cusan_tid_x, %6, !dbg !141
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !141
  %9 = mul i32 %cusan_blk_z, %8, !dbg !141
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !141
  %11 = add i32 %10, %9, !dbg !141
  %12 = add i32 %cusan_blk_x, %11, !dbg !141
  %13 = mul i32 %12, %blockSize, !dbg !141
  %14 = add i32 %7, %13, !dbg !141
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !141
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !141
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !141
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !141
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !141
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !141
  %15 = add i64 %cusan_lowerV, 1, !dbg !141
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !141
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !141
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !141
  %cusan_isInvalid994 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !141
  br i1 %cusan_isInvalid994, label %cusan_warn, label %mem.cont, !dbg !141, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !141
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !141
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !141
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !141
  %17 = shl nuw nsw i32 %16, 10
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !143
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt = ptrtoint ptr %18 to i64, !dbg !143
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !143
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !143
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !143
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !143
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !143
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !143
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !143
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !143
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !143
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !143
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !143
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !143
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !143
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !143
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !143
  %cusan_origPtrInt2 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt3 = ptrtoint ptr %19 to i64, !dbg !143
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !143
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !143
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !143
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !143
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !143
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !143
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !143
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !143
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !143
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !143
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !143
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !143
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !143
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !143
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !143
  %cusan_origPtrInt18 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt19 = ptrtoint ptr %20 to i64, !dbg !143
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !143
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !143
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !143
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !143
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !143
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !143
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !143
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !143
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !143
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !143
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !143
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !143
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !143
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !143
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !143
  %cusan_origPtrInt34 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt35 = ptrtoint ptr %21 to i64, !dbg !143
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !143
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !143
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !143
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !143
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !143
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !143
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !143
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !143
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !143
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !143
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !143
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !143
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !143
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !143
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !143
  %cusan_origPtrInt50 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt51 = ptrtoint ptr %22 to i64, !dbg !143
  %cusan_isLocalShifted52 = lshr i64 %cusan_origPtrInt50, 48, !dbg !143
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !143
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !143
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !143
  %cusan_tagPart56 = lshr i64 %cusan_origPtrInt50, %cusan_dynOff55, !dbg !143
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !143
  %cusan_shiftBaseSize58 = add i64 %cusan_tag57, 3, !dbg !143
  %cusan_leastBits59 = xor i64 %cusan_origPtrInt50, %cusan_gepPtrInt51, !dbg !143
  %cusan_isInvalid60 = lshr i64 %cusan_leastBits59, %cusan_shiftBaseSize58, !dbg !143
  %cusan_isInvalidCmp61 = icmp ugt i64 %cusan_isInvalid60, 0, !dbg !143
  %cusan_isInvalidZExt62 = zext i1 %cusan_isInvalidCmp61 to i64, !dbg !143
  %cusan_isInvalidShifted63 = shl i64 %cusan_isInvalidZExt62, 63, !dbg !143
  %cusan_newGEPInt64 = or i64 %cusan_gepPtrInt51, %cusan_isInvalidShifted63, !dbg !143
  %cusan_newGEP65 = inttoptr i64 %cusan_newGEPInt64 to ptr, !dbg !143
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !143
  %cusan_origPtrInt66 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt67 = ptrtoint ptr %23 to i64, !dbg !143
  %cusan_isLocalShifted68 = lshr i64 %cusan_origPtrInt66, 48, !dbg !143
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !143
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !143
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !143
  %cusan_tagPart72 = lshr i64 %cusan_origPtrInt66, %cusan_dynOff71, !dbg !143
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !143
  %cusan_shiftBaseSize74 = add i64 %cusan_tag73, 3, !dbg !143
  %cusan_leastBits75 = xor i64 %cusan_origPtrInt66, %cusan_gepPtrInt67, !dbg !143
  %cusan_isInvalid76 = lshr i64 %cusan_leastBits75, %cusan_shiftBaseSize74, !dbg !143
  %cusan_isInvalidCmp77 = icmp ugt i64 %cusan_isInvalid76, 0, !dbg !143
  %cusan_isInvalidZExt78 = zext i1 %cusan_isInvalidCmp77 to i64, !dbg !143
  %cusan_isInvalidShifted79 = shl i64 %cusan_isInvalidZExt78, 63, !dbg !143
  %cusan_newGEPInt80 = or i64 %cusan_gepPtrInt67, %cusan_isInvalidShifted79, !dbg !143
  %cusan_newGEP81 = inttoptr i64 %cusan_newGEPInt80 to ptr, !dbg !143
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !143
  %cusan_origPtrInt82 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt83 = ptrtoint ptr %24 to i64, !dbg !143
  %cusan_isLocalShifted84 = lshr i64 %cusan_origPtrInt82, 48, !dbg !143
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !143
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !143
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !143
  %cusan_tagPart88 = lshr i64 %cusan_origPtrInt82, %cusan_dynOff87, !dbg !143
  %cusan_tag89 = and i64 %cusan_tagPart88, 63, !dbg !143
  %cusan_shiftBaseSize90 = add i64 %cusan_tag89, 3, !dbg !143
  %cusan_leastBits91 = xor i64 %cusan_origPtrInt82, %cusan_gepPtrInt83, !dbg !143
  %cusan_isInvalid92 = lshr i64 %cusan_leastBits91, %cusan_shiftBaseSize90, !dbg !143
  %cusan_isInvalidCmp93 = icmp ugt i64 %cusan_isInvalid92, 0, !dbg !143
  %cusan_isInvalidZExt94 = zext i1 %cusan_isInvalidCmp93 to i64, !dbg !143
  %cusan_isInvalidShifted95 = shl i64 %cusan_isInvalidZExt94, 63, !dbg !143
  %cusan_newGEPInt96 = or i64 %cusan_gepPtrInt83, %cusan_isInvalidShifted95, !dbg !143
  %cusan_newGEP97 = inttoptr i64 %cusan_newGEPInt96 to ptr, !dbg !143
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !143
  %cusan_origPtrInt98 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt99 = ptrtoint ptr %25 to i64, !dbg !143
  %cusan_isLocalShifted100 = lshr i64 %cusan_origPtrInt98, 48, !dbg !143
  %cusan_isLocal101 = and i64 %cusan_isLocalShifted100, 1, !dbg !143
  %cusan_dynOff102 = mul i64 %cusan_isLocal101, 8, !dbg !143
  %cusan_dynOff103 = add i64 %cusan_dynOff102, 41, !dbg !143
  %cusan_tagPart104 = lshr i64 %cusan_origPtrInt98, %cusan_dynOff103, !dbg !143
  %cusan_tag105 = and i64 %cusan_tagPart104, 63, !dbg !143
  %cusan_shiftBaseSize106 = add i64 %cusan_tag105, 3, !dbg !143
  %cusan_leastBits107 = xor i64 %cusan_origPtrInt98, %cusan_gepPtrInt99, !dbg !143
  %cusan_isInvalid108 = lshr i64 %cusan_leastBits107, %cusan_shiftBaseSize106, !dbg !143
  %cusan_isInvalidCmp109 = icmp ugt i64 %cusan_isInvalid108, 0, !dbg !143
  %cusan_isInvalidZExt110 = zext i1 %cusan_isInvalidCmp109 to i64, !dbg !143
  %cusan_isInvalidShifted111 = shl i64 %cusan_isInvalidZExt110, 63, !dbg !143
  %cusan_newGEPInt112 = or i64 %cusan_gepPtrInt99, %cusan_isInvalidShifted111, !dbg !143
  %cusan_newGEP113 = inttoptr i64 %cusan_newGEPInt112 to ptr, !dbg !143
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !143
  %cusan_origPtrInt114 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt115 = ptrtoint ptr %26 to i64, !dbg !143
  %cusan_isLocalShifted116 = lshr i64 %cusan_origPtrInt114, 48, !dbg !143
  %cusan_isLocal117 = and i64 %cusan_isLocalShifted116, 1, !dbg !143
  %cusan_dynOff118 = mul i64 %cusan_isLocal117, 8, !dbg !143
  %cusan_dynOff119 = add i64 %cusan_dynOff118, 41, !dbg !143
  %cusan_tagPart120 = lshr i64 %cusan_origPtrInt114, %cusan_dynOff119, !dbg !143
  %cusan_tag121 = and i64 %cusan_tagPart120, 63, !dbg !143
  %cusan_shiftBaseSize122 = add i64 %cusan_tag121, 3, !dbg !143
  %cusan_leastBits123 = xor i64 %cusan_origPtrInt114, %cusan_gepPtrInt115, !dbg !143
  %cusan_isInvalid124 = lshr i64 %cusan_leastBits123, %cusan_shiftBaseSize122, !dbg !143
  %cusan_isInvalidCmp125 = icmp ugt i64 %cusan_isInvalid124, 0, !dbg !143
  %cusan_isInvalidZExt126 = zext i1 %cusan_isInvalidCmp125 to i64, !dbg !143
  %cusan_isInvalidShifted127 = shl i64 %cusan_isInvalidZExt126, 63, !dbg !143
  %cusan_newGEPInt128 = or i64 %cusan_gepPtrInt115, %cusan_isInvalidShifted127, !dbg !143
  %cusan_newGEP129 = inttoptr i64 %cusan_newGEPInt128 to ptr, !dbg !143
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !143
  %cusan_origPtrInt130 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt131 = ptrtoint ptr %27 to i64, !dbg !143
  %cusan_isLocalShifted132 = lshr i64 %cusan_origPtrInt130, 48, !dbg !143
  %cusan_isLocal133 = and i64 %cusan_isLocalShifted132, 1, !dbg !143
  %cusan_dynOff134 = mul i64 %cusan_isLocal133, 8, !dbg !143
  %cusan_dynOff135 = add i64 %cusan_dynOff134, 41, !dbg !143
  %cusan_tagPart136 = lshr i64 %cusan_origPtrInt130, %cusan_dynOff135, !dbg !143
  %cusan_tag137 = and i64 %cusan_tagPart136, 63, !dbg !143
  %cusan_shiftBaseSize138 = add i64 %cusan_tag137, 3, !dbg !143
  %cusan_leastBits139 = xor i64 %cusan_origPtrInt130, %cusan_gepPtrInt131, !dbg !143
  %cusan_isInvalid140 = lshr i64 %cusan_leastBits139, %cusan_shiftBaseSize138, !dbg !143
  %cusan_isInvalidCmp141 = icmp ugt i64 %cusan_isInvalid140, 0, !dbg !143
  %cusan_isInvalidZExt142 = zext i1 %cusan_isInvalidCmp141 to i64, !dbg !143
  %cusan_isInvalidShifted143 = shl i64 %cusan_isInvalidZExt142, 63, !dbg !143
  %cusan_newGEPInt144 = or i64 %cusan_gepPtrInt131, %cusan_isInvalidShifted143, !dbg !143
  %cusan_newGEP145 = inttoptr i64 %cusan_newGEPInt144 to ptr, !dbg !143
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !143
  %cusan_origPtrInt146 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt147 = ptrtoint ptr %28 to i64, !dbg !143
  %cusan_isLocalShifted148 = lshr i64 %cusan_origPtrInt146, 48, !dbg !143
  %cusan_isLocal149 = and i64 %cusan_isLocalShifted148, 1, !dbg !143
  %cusan_dynOff150 = mul i64 %cusan_isLocal149, 8, !dbg !143
  %cusan_dynOff151 = add i64 %cusan_dynOff150, 41, !dbg !143
  %cusan_tagPart152 = lshr i64 %cusan_origPtrInt146, %cusan_dynOff151, !dbg !143
  %cusan_tag153 = and i64 %cusan_tagPart152, 63, !dbg !143
  %cusan_shiftBaseSize154 = add i64 %cusan_tag153, 3, !dbg !143
  %cusan_leastBits155 = xor i64 %cusan_origPtrInt146, %cusan_gepPtrInt147, !dbg !143
  %cusan_isInvalid156 = lshr i64 %cusan_leastBits155, %cusan_shiftBaseSize154, !dbg !143
  %cusan_isInvalidCmp157 = icmp ugt i64 %cusan_isInvalid156, 0, !dbg !143
  %cusan_isInvalidZExt158 = zext i1 %cusan_isInvalidCmp157 to i64, !dbg !143
  %cusan_isInvalidShifted159 = shl i64 %cusan_isInvalidZExt158, 63, !dbg !143
  %cusan_newGEPInt160 = or i64 %cusan_gepPtrInt147, %cusan_isInvalidShifted159, !dbg !143
  %cusan_newGEP161 = inttoptr i64 %cusan_newGEPInt160 to ptr, !dbg !143
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !143
  %cusan_origPtrInt162 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt163 = ptrtoint ptr %29 to i64, !dbg !143
  %cusan_isLocalShifted164 = lshr i64 %cusan_origPtrInt162, 48, !dbg !143
  %cusan_isLocal165 = and i64 %cusan_isLocalShifted164, 1, !dbg !143
  %cusan_dynOff166 = mul i64 %cusan_isLocal165, 8, !dbg !143
  %cusan_dynOff167 = add i64 %cusan_dynOff166, 41, !dbg !143
  %cusan_tagPart168 = lshr i64 %cusan_origPtrInt162, %cusan_dynOff167, !dbg !143
  %cusan_tag169 = and i64 %cusan_tagPart168, 63, !dbg !143
  %cusan_shiftBaseSize170 = add i64 %cusan_tag169, 3, !dbg !143
  %cusan_leastBits171 = xor i64 %cusan_origPtrInt162, %cusan_gepPtrInt163, !dbg !143
  %cusan_isInvalid172 = lshr i64 %cusan_leastBits171, %cusan_shiftBaseSize170, !dbg !143
  %cusan_isInvalidCmp173 = icmp ugt i64 %cusan_isInvalid172, 0, !dbg !143
  %cusan_isInvalidZExt174 = zext i1 %cusan_isInvalidCmp173 to i64, !dbg !143
  %cusan_isInvalidShifted175 = shl i64 %cusan_isInvalidZExt174, 63, !dbg !143
  %cusan_newGEPInt176 = or i64 %cusan_gepPtrInt163, %cusan_isInvalidShifted175, !dbg !143
  %cusan_newGEP177 = inttoptr i64 %cusan_newGEPInt176 to ptr, !dbg !143
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !143
  %cusan_origPtrInt178 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt179 = ptrtoint ptr %30 to i64, !dbg !143
  %cusan_isLocalShifted180 = lshr i64 %cusan_origPtrInt178, 48, !dbg !143
  %cusan_isLocal181 = and i64 %cusan_isLocalShifted180, 1, !dbg !143
  %cusan_dynOff182 = mul i64 %cusan_isLocal181, 8, !dbg !143
  %cusan_dynOff183 = add i64 %cusan_dynOff182, 41, !dbg !143
  %cusan_tagPart184 = lshr i64 %cusan_origPtrInt178, %cusan_dynOff183, !dbg !143
  %cusan_tag185 = and i64 %cusan_tagPart184, 63, !dbg !143
  %cusan_shiftBaseSize186 = add i64 %cusan_tag185, 3, !dbg !143
  %cusan_leastBits187 = xor i64 %cusan_origPtrInt178, %cusan_gepPtrInt179, !dbg !143
  %cusan_isInvalid188 = lshr i64 %cusan_leastBits187, %cusan_shiftBaseSize186, !dbg !143
  %cusan_isInvalidCmp189 = icmp ugt i64 %cusan_isInvalid188, 0, !dbg !143
  %cusan_isInvalidZExt190 = zext i1 %cusan_isInvalidCmp189 to i64, !dbg !143
  %cusan_isInvalidShifted191 = shl i64 %cusan_isInvalidZExt190, 63, !dbg !143
  %cusan_newGEPInt192 = or i64 %cusan_gepPtrInt179, %cusan_isInvalidShifted191, !dbg !143
  %cusan_newGEP193 = inttoptr i64 %cusan_newGEPInt192 to ptr, !dbg !143
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !143
  %cusan_origPtrInt194 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt195 = ptrtoint ptr %31 to i64, !dbg !143
  %cusan_isLocalShifted196 = lshr i64 %cusan_origPtrInt194, 48, !dbg !143
  %cusan_isLocal197 = and i64 %cusan_isLocalShifted196, 1, !dbg !143
  %cusan_dynOff198 = mul i64 %cusan_isLocal197, 8, !dbg !143
  %cusan_dynOff199 = add i64 %cusan_dynOff198, 41, !dbg !143
  %cusan_tagPart200 = lshr i64 %cusan_origPtrInt194, %cusan_dynOff199, !dbg !143
  %cusan_tag201 = and i64 %cusan_tagPart200, 63, !dbg !143
  %cusan_shiftBaseSize202 = add i64 %cusan_tag201, 3, !dbg !143
  %cusan_leastBits203 = xor i64 %cusan_origPtrInt194, %cusan_gepPtrInt195, !dbg !143
  %cusan_isInvalid204 = lshr i64 %cusan_leastBits203, %cusan_shiftBaseSize202, !dbg !143
  %cusan_isInvalidCmp205 = icmp ugt i64 %cusan_isInvalid204, 0, !dbg !143
  %cusan_isInvalidZExt206 = zext i1 %cusan_isInvalidCmp205 to i64, !dbg !143
  %cusan_isInvalidShifted207 = shl i64 %cusan_isInvalidZExt206, 63, !dbg !143
  %cusan_newGEPInt208 = or i64 %cusan_gepPtrInt195, %cusan_isInvalidShifted207, !dbg !143
  %cusan_newGEP209 = inttoptr i64 %cusan_newGEPInt208 to ptr, !dbg !143
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !143
  %cusan_origPtrInt210 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt211 = ptrtoint ptr %32 to i64, !dbg !143
  %cusan_isLocalShifted212 = lshr i64 %cusan_origPtrInt210, 48, !dbg !143
  %cusan_isLocal213 = and i64 %cusan_isLocalShifted212, 1, !dbg !143
  %cusan_dynOff214 = mul i64 %cusan_isLocal213, 8, !dbg !143
  %cusan_dynOff215 = add i64 %cusan_dynOff214, 41, !dbg !143
  %cusan_tagPart216 = lshr i64 %cusan_origPtrInt210, %cusan_dynOff215, !dbg !143
  %cusan_tag217 = and i64 %cusan_tagPart216, 63, !dbg !143
  %cusan_shiftBaseSize218 = add i64 %cusan_tag217, 3, !dbg !143
  %cusan_leastBits219 = xor i64 %cusan_origPtrInt210, %cusan_gepPtrInt211, !dbg !143
  %cusan_isInvalid220 = lshr i64 %cusan_leastBits219, %cusan_shiftBaseSize218, !dbg !143
  %cusan_isInvalidCmp221 = icmp ugt i64 %cusan_isInvalid220, 0, !dbg !143
  %cusan_isInvalidZExt222 = zext i1 %cusan_isInvalidCmp221 to i64, !dbg !143
  %cusan_isInvalidShifted223 = shl i64 %cusan_isInvalidZExt222, 63, !dbg !143
  %cusan_newGEPInt224 = or i64 %cusan_gepPtrInt211, %cusan_isInvalidShifted223, !dbg !143
  %cusan_newGEP225 = inttoptr i64 %cusan_newGEPInt224 to ptr, !dbg !143
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !143
  %cusan_origPtrInt226 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt227 = ptrtoint ptr %33 to i64, !dbg !143
  %cusan_isLocalShifted228 = lshr i64 %cusan_origPtrInt226, 48, !dbg !143
  %cusan_isLocal229 = and i64 %cusan_isLocalShifted228, 1, !dbg !143
  %cusan_dynOff230 = mul i64 %cusan_isLocal229, 8, !dbg !143
  %cusan_dynOff231 = add i64 %cusan_dynOff230, 41, !dbg !143
  %cusan_tagPart232 = lshr i64 %cusan_origPtrInt226, %cusan_dynOff231, !dbg !143
  %cusan_tag233 = and i64 %cusan_tagPart232, 63, !dbg !143
  %cusan_shiftBaseSize234 = add i64 %cusan_tag233, 3, !dbg !143
  %cusan_leastBits235 = xor i64 %cusan_origPtrInt226, %cusan_gepPtrInt227, !dbg !143
  %cusan_isInvalid236 = lshr i64 %cusan_leastBits235, %cusan_shiftBaseSize234, !dbg !143
  %cusan_isInvalidCmp237 = icmp ugt i64 %cusan_isInvalid236, 0, !dbg !143
  %cusan_isInvalidZExt238 = zext i1 %cusan_isInvalidCmp237 to i64, !dbg !143
  %cusan_isInvalidShifted239 = shl i64 %cusan_isInvalidZExt238, 63, !dbg !143
  %cusan_newGEPInt240 = or i64 %cusan_gepPtrInt227, %cusan_isInvalidShifted239, !dbg !143
  %cusan_newGEP241 = inttoptr i64 %cusan_newGEPInt240 to ptr, !dbg !143
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 88, !dbg !143
  %cusan_origPtrInt242 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt243 = ptrtoint ptr %34 to i64, !dbg !143
  %cusan_isLocalShifted244 = lshr i64 %cusan_origPtrInt242, 48, !dbg !143
  %cusan_isLocal245 = and i64 %cusan_isLocalShifted244, 1, !dbg !143
  %cusan_dynOff246 = mul i64 %cusan_isLocal245, 8, !dbg !143
  %cusan_dynOff247 = add i64 %cusan_dynOff246, 41, !dbg !143
  %cusan_tagPart248 = lshr i64 %cusan_origPtrInt242, %cusan_dynOff247, !dbg !143
  %cusan_tag249 = and i64 %cusan_tagPart248, 63, !dbg !143
  %cusan_shiftBaseSize250 = add i64 %cusan_tag249, 3, !dbg !143
  %cusan_leastBits251 = xor i64 %cusan_origPtrInt242, %cusan_gepPtrInt243, !dbg !143
  %cusan_isInvalid252 = lshr i64 %cusan_leastBits251, %cusan_shiftBaseSize250, !dbg !143
  %cusan_isInvalidCmp253 = icmp ugt i64 %cusan_isInvalid252, 0, !dbg !143
  %cusan_isInvalidZExt254 = zext i1 %cusan_isInvalidCmp253 to i64, !dbg !143
  %cusan_isInvalidShifted255 = shl i64 %cusan_isInvalidZExt254, 63, !dbg !143
  %cusan_newGEPInt256 = or i64 %cusan_gepPtrInt243, %cusan_isInvalidShifted255, !dbg !143
  %cusan_newGEP257 = inttoptr i64 %cusan_newGEPInt256 to ptr, !dbg !143
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !143
  %cusan_origPtrInt258 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt259 = ptrtoint ptr %35 to i64, !dbg !143
  %cusan_isLocalShifted260 = lshr i64 %cusan_origPtrInt258, 48, !dbg !143
  %cusan_isLocal261 = and i64 %cusan_isLocalShifted260, 1, !dbg !143
  %cusan_dynOff262 = mul i64 %cusan_isLocal261, 8, !dbg !143
  %cusan_dynOff263 = add i64 %cusan_dynOff262, 41, !dbg !143
  %cusan_tagPart264 = lshr i64 %cusan_origPtrInt258, %cusan_dynOff263, !dbg !143
  %cusan_tag265 = and i64 %cusan_tagPart264, 63, !dbg !143
  %cusan_shiftBaseSize266 = add i64 %cusan_tag265, 3, !dbg !143
  %cusan_leastBits267 = xor i64 %cusan_origPtrInt258, %cusan_gepPtrInt259, !dbg !143
  %cusan_isInvalid268 = lshr i64 %cusan_leastBits267, %cusan_shiftBaseSize266, !dbg !143
  %cusan_isInvalidCmp269 = icmp ugt i64 %cusan_isInvalid268, 0, !dbg !143
  %cusan_isInvalidZExt270 = zext i1 %cusan_isInvalidCmp269 to i64, !dbg !143
  %cusan_isInvalidShifted271 = shl i64 %cusan_isInvalidZExt270, 63, !dbg !143
  %cusan_newGEPInt272 = or i64 %cusan_gepPtrInt259, %cusan_isInvalidShifted271, !dbg !143
  %cusan_newGEP273 = inttoptr i64 %cusan_newGEPInt272 to ptr, !dbg !143
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 104, !dbg !143
  %cusan_origPtrInt274 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt275 = ptrtoint ptr %36 to i64, !dbg !143
  %cusan_isLocalShifted276 = lshr i64 %cusan_origPtrInt274, 48, !dbg !143
  %cusan_isLocal277 = and i64 %cusan_isLocalShifted276, 1, !dbg !143
  %cusan_dynOff278 = mul i64 %cusan_isLocal277, 8, !dbg !143
  %cusan_dynOff279 = add i64 %cusan_dynOff278, 41, !dbg !143
  %cusan_tagPart280 = lshr i64 %cusan_origPtrInt274, %cusan_dynOff279, !dbg !143
  %cusan_tag281 = and i64 %cusan_tagPart280, 63, !dbg !143
  %cusan_shiftBaseSize282 = add i64 %cusan_tag281, 3, !dbg !143
  %cusan_leastBits283 = xor i64 %cusan_origPtrInt274, %cusan_gepPtrInt275, !dbg !143
  %cusan_isInvalid284 = lshr i64 %cusan_leastBits283, %cusan_shiftBaseSize282, !dbg !143
  %cusan_isInvalidCmp285 = icmp ugt i64 %cusan_isInvalid284, 0, !dbg !143
  %cusan_isInvalidZExt286 = zext i1 %cusan_isInvalidCmp285 to i64, !dbg !143
  %cusan_isInvalidShifted287 = shl i64 %cusan_isInvalidZExt286, 63, !dbg !143
  %cusan_newGEPInt288 = or i64 %cusan_gepPtrInt275, %cusan_isInvalidShifted287, !dbg !143
  %cusan_newGEP289 = inttoptr i64 %cusan_newGEPInt288 to ptr, !dbg !143
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !143
  %cusan_origPtrInt290 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt291 = ptrtoint ptr %37 to i64, !dbg !143
  %cusan_isLocalShifted292 = lshr i64 %cusan_origPtrInt290, 48, !dbg !143
  %cusan_isLocal293 = and i64 %cusan_isLocalShifted292, 1, !dbg !143
  %cusan_dynOff294 = mul i64 %cusan_isLocal293, 8, !dbg !143
  %cusan_dynOff295 = add i64 %cusan_dynOff294, 41, !dbg !143
  %cusan_tagPart296 = lshr i64 %cusan_origPtrInt290, %cusan_dynOff295, !dbg !143
  %cusan_tag297 = and i64 %cusan_tagPart296, 63, !dbg !143
  %cusan_shiftBaseSize298 = add i64 %cusan_tag297, 3, !dbg !143
  %cusan_leastBits299 = xor i64 %cusan_origPtrInt290, %cusan_gepPtrInt291, !dbg !143
  %cusan_isInvalid300 = lshr i64 %cusan_leastBits299, %cusan_shiftBaseSize298, !dbg !143
  %cusan_isInvalidCmp301 = icmp ugt i64 %cusan_isInvalid300, 0, !dbg !143
  %cusan_isInvalidZExt302 = zext i1 %cusan_isInvalidCmp301 to i64, !dbg !143
  %cusan_isInvalidShifted303 = shl i64 %cusan_isInvalidZExt302, 63, !dbg !143
  %cusan_newGEPInt304 = or i64 %cusan_gepPtrInt291, %cusan_isInvalidShifted303, !dbg !143
  %cusan_newGEP305 = inttoptr i64 %cusan_newGEPInt304 to ptr, !dbg !143
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 112, !dbg !143
  %cusan_origPtrInt306 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt307 = ptrtoint ptr %38 to i64, !dbg !143
  %cusan_isLocalShifted308 = lshr i64 %cusan_origPtrInt306, 48, !dbg !143
  %cusan_isLocal309 = and i64 %cusan_isLocalShifted308, 1, !dbg !143
  %cusan_dynOff310 = mul i64 %cusan_isLocal309, 8, !dbg !143
  %cusan_dynOff311 = add i64 %cusan_dynOff310, 41, !dbg !143
  %cusan_tagPart312 = lshr i64 %cusan_origPtrInt306, %cusan_dynOff311, !dbg !143
  %cusan_tag313 = and i64 %cusan_tagPart312, 63, !dbg !143
  %cusan_shiftBaseSize314 = add i64 %cusan_tag313, 3, !dbg !143
  %cusan_leastBits315 = xor i64 %cusan_origPtrInt306, %cusan_gepPtrInt307, !dbg !143
  %cusan_isInvalid316 = lshr i64 %cusan_leastBits315, %cusan_shiftBaseSize314, !dbg !143
  %cusan_isInvalidCmp317 = icmp ugt i64 %cusan_isInvalid316, 0, !dbg !143
  %cusan_isInvalidZExt318 = zext i1 %cusan_isInvalidCmp317 to i64, !dbg !143
  %cusan_isInvalidShifted319 = shl i64 %cusan_isInvalidZExt318, 63, !dbg !143
  %cusan_newGEPInt320 = or i64 %cusan_gepPtrInt307, %cusan_isInvalidShifted319, !dbg !143
  %cusan_newGEP321 = inttoptr i64 %cusan_newGEPInt320 to ptr, !dbg !143
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !143
  %cusan_origPtrInt322 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt323 = ptrtoint ptr %39 to i64, !dbg !143
  %cusan_isLocalShifted324 = lshr i64 %cusan_origPtrInt322, 48, !dbg !143
  %cusan_isLocal325 = and i64 %cusan_isLocalShifted324, 1, !dbg !143
  %cusan_dynOff326 = mul i64 %cusan_isLocal325, 8, !dbg !143
  %cusan_dynOff327 = add i64 %cusan_dynOff326, 41, !dbg !143
  %cusan_tagPart328 = lshr i64 %cusan_origPtrInt322, %cusan_dynOff327, !dbg !143
  %cusan_tag329 = and i64 %cusan_tagPart328, 63, !dbg !143
  %cusan_shiftBaseSize330 = add i64 %cusan_tag329, 3, !dbg !143
  %cusan_leastBits331 = xor i64 %cusan_origPtrInt322, %cusan_gepPtrInt323, !dbg !143
  %cusan_isInvalid332 = lshr i64 %cusan_leastBits331, %cusan_shiftBaseSize330, !dbg !143
  %cusan_isInvalidCmp333 = icmp ugt i64 %cusan_isInvalid332, 0, !dbg !143
  %cusan_isInvalidZExt334 = zext i1 %cusan_isInvalidCmp333 to i64, !dbg !143
  %cusan_isInvalidShifted335 = shl i64 %cusan_isInvalidZExt334, 63, !dbg !143
  %cusan_newGEPInt336 = or i64 %cusan_gepPtrInt323, %cusan_isInvalidShifted335, !dbg !143
  %cusan_newGEP337 = inttoptr i64 %cusan_newGEPInt336 to ptr, !dbg !143
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 120, !dbg !143
  %cusan_origPtrInt338 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt339 = ptrtoint ptr %40 to i64, !dbg !143
  %cusan_isLocalShifted340 = lshr i64 %cusan_origPtrInt338, 48, !dbg !143
  %cusan_isLocal341 = and i64 %cusan_isLocalShifted340, 1, !dbg !143
  %cusan_dynOff342 = mul i64 %cusan_isLocal341, 8, !dbg !143
  %cusan_dynOff343 = add i64 %cusan_dynOff342, 41, !dbg !143
  %cusan_tagPart344 = lshr i64 %cusan_origPtrInt338, %cusan_dynOff343, !dbg !143
  %cusan_tag345 = and i64 %cusan_tagPart344, 63, !dbg !143
  %cusan_shiftBaseSize346 = add i64 %cusan_tag345, 3, !dbg !143
  %cusan_leastBits347 = xor i64 %cusan_origPtrInt338, %cusan_gepPtrInt339, !dbg !143
  %cusan_isInvalid348 = lshr i64 %cusan_leastBits347, %cusan_shiftBaseSize346, !dbg !143
  %cusan_isInvalidCmp349 = icmp ugt i64 %cusan_isInvalid348, 0, !dbg !143
  %cusan_isInvalidZExt350 = zext i1 %cusan_isInvalidCmp349 to i64, !dbg !143
  %cusan_isInvalidShifted351 = shl i64 %cusan_isInvalidZExt350, 63, !dbg !143
  %cusan_newGEPInt352 = or i64 %cusan_gepPtrInt339, %cusan_isInvalidShifted351, !dbg !143
  %cusan_newGEP353 = inttoptr i64 %cusan_newGEPInt352 to ptr, !dbg !143
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !143
  %cusan_origPtrInt354 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt355 = ptrtoint ptr %41 to i64, !dbg !143
  %cusan_isLocalShifted356 = lshr i64 %cusan_origPtrInt354, 48, !dbg !143
  %cusan_isLocal357 = and i64 %cusan_isLocalShifted356, 1, !dbg !143
  %cusan_dynOff358 = mul i64 %cusan_isLocal357, 8, !dbg !143
  %cusan_dynOff359 = add i64 %cusan_dynOff358, 41, !dbg !143
  %cusan_tagPart360 = lshr i64 %cusan_origPtrInt354, %cusan_dynOff359, !dbg !143
  %cusan_tag361 = and i64 %cusan_tagPart360, 63, !dbg !143
  %cusan_shiftBaseSize362 = add i64 %cusan_tag361, 3, !dbg !143
  %cusan_leastBits363 = xor i64 %cusan_origPtrInt354, %cusan_gepPtrInt355, !dbg !143
  %cusan_isInvalid364 = lshr i64 %cusan_leastBits363, %cusan_shiftBaseSize362, !dbg !143
  %cusan_isInvalidCmp365 = icmp ugt i64 %cusan_isInvalid364, 0, !dbg !143
  %cusan_isInvalidZExt366 = zext i1 %cusan_isInvalidCmp365 to i64, !dbg !143
  %cusan_isInvalidShifted367 = shl i64 %cusan_isInvalidZExt366, 63, !dbg !143
  %cusan_newGEPInt368 = or i64 %cusan_gepPtrInt355, %cusan_isInvalidShifted367, !dbg !143
  %cusan_newGEP369 = inttoptr i64 %cusan_newGEPInt368 to ptr, !dbg !143
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !143
  %cusan_origPtrInt370 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt371 = ptrtoint ptr %42 to i64, !dbg !143
  %cusan_isLocalShifted372 = lshr i64 %cusan_origPtrInt370, 48, !dbg !143
  %cusan_isLocal373 = and i64 %cusan_isLocalShifted372, 1, !dbg !143
  %cusan_dynOff374 = mul i64 %cusan_isLocal373, 8, !dbg !143
  %cusan_dynOff375 = add i64 %cusan_dynOff374, 41, !dbg !143
  %cusan_tagPart376 = lshr i64 %cusan_origPtrInt370, %cusan_dynOff375, !dbg !143
  %cusan_tag377 = and i64 %cusan_tagPart376, 63, !dbg !143
  %cusan_shiftBaseSize378 = add i64 %cusan_tag377, 3, !dbg !143
  %cusan_leastBits379 = xor i64 %cusan_origPtrInt370, %cusan_gepPtrInt371, !dbg !143
  %cusan_isInvalid380 = lshr i64 %cusan_leastBits379, %cusan_shiftBaseSize378, !dbg !143
  %cusan_isInvalidCmp381 = icmp ugt i64 %cusan_isInvalid380, 0, !dbg !143
  %cusan_isInvalidZExt382 = zext i1 %cusan_isInvalidCmp381 to i64, !dbg !143
  %cusan_isInvalidShifted383 = shl i64 %cusan_isInvalidZExt382, 63, !dbg !143
  %cusan_newGEPInt384 = or i64 %cusan_gepPtrInt371, %cusan_isInvalidShifted383, !dbg !143
  %cusan_newGEP385 = inttoptr i64 %cusan_newGEPInt384 to ptr, !dbg !143
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !143
  %cusan_origPtrInt386 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt387 = ptrtoint ptr %43 to i64, !dbg !143
  %cusan_isLocalShifted388 = lshr i64 %cusan_origPtrInt386, 48, !dbg !143
  %cusan_isLocal389 = and i64 %cusan_isLocalShifted388, 1, !dbg !143
  %cusan_dynOff390 = mul i64 %cusan_isLocal389, 8, !dbg !143
  %cusan_dynOff391 = add i64 %cusan_dynOff390, 41, !dbg !143
  %cusan_tagPart392 = lshr i64 %cusan_origPtrInt386, %cusan_dynOff391, !dbg !143
  %cusan_tag393 = and i64 %cusan_tagPart392, 63, !dbg !143
  %cusan_shiftBaseSize394 = add i64 %cusan_tag393, 3, !dbg !143
  %cusan_leastBits395 = xor i64 %cusan_origPtrInt386, %cusan_gepPtrInt387, !dbg !143
  %cusan_isInvalid396 = lshr i64 %cusan_leastBits395, %cusan_shiftBaseSize394, !dbg !143
  %cusan_isInvalidCmp397 = icmp ugt i64 %cusan_isInvalid396, 0, !dbg !143
  %cusan_isInvalidZExt398 = zext i1 %cusan_isInvalidCmp397 to i64, !dbg !143
  %cusan_isInvalidShifted399 = shl i64 %cusan_isInvalidZExt398, 63, !dbg !143
  %cusan_newGEPInt400 = or i64 %cusan_gepPtrInt387, %cusan_isInvalidShifted399, !dbg !143
  %cusan_newGEP401 = inttoptr i64 %cusan_newGEPInt400 to ptr, !dbg !143
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !143
  %cusan_origPtrInt402 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt403 = ptrtoint ptr %44 to i64, !dbg !143
  %cusan_isLocalShifted404 = lshr i64 %cusan_origPtrInt402, 48, !dbg !143
  %cusan_isLocal405 = and i64 %cusan_isLocalShifted404, 1, !dbg !143
  %cusan_dynOff406 = mul i64 %cusan_isLocal405, 8, !dbg !143
  %cusan_dynOff407 = add i64 %cusan_dynOff406, 41, !dbg !143
  %cusan_tagPart408 = lshr i64 %cusan_origPtrInt402, %cusan_dynOff407, !dbg !143
  %cusan_tag409 = and i64 %cusan_tagPart408, 63, !dbg !143
  %cusan_shiftBaseSize410 = add i64 %cusan_tag409, 3, !dbg !143
  %cusan_leastBits411 = xor i64 %cusan_origPtrInt402, %cusan_gepPtrInt403, !dbg !143
  %cusan_isInvalid412 = lshr i64 %cusan_leastBits411, %cusan_shiftBaseSize410, !dbg !143
  %cusan_isInvalidCmp413 = icmp ugt i64 %cusan_isInvalid412, 0, !dbg !143
  %cusan_isInvalidZExt414 = zext i1 %cusan_isInvalidCmp413 to i64, !dbg !143
  %cusan_isInvalidShifted415 = shl i64 %cusan_isInvalidZExt414, 63, !dbg !143
  %cusan_newGEPInt416 = or i64 %cusan_gepPtrInt403, %cusan_isInvalidShifted415, !dbg !143
  %cusan_newGEP417 = inttoptr i64 %cusan_newGEPInt416 to ptr, !dbg !143
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !143
  %cusan_origPtrInt418 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt419 = ptrtoint ptr %45 to i64, !dbg !143
  %cusan_isLocalShifted420 = lshr i64 %cusan_origPtrInt418, 48, !dbg !143
  %cusan_isLocal421 = and i64 %cusan_isLocalShifted420, 1, !dbg !143
  %cusan_dynOff422 = mul i64 %cusan_isLocal421, 8, !dbg !143
  %cusan_dynOff423 = add i64 %cusan_dynOff422, 41, !dbg !143
  %cusan_tagPart424 = lshr i64 %cusan_origPtrInt418, %cusan_dynOff423, !dbg !143
  %cusan_tag425 = and i64 %cusan_tagPart424, 63, !dbg !143
  %cusan_shiftBaseSize426 = add i64 %cusan_tag425, 3, !dbg !143
  %cusan_leastBits427 = xor i64 %cusan_origPtrInt418, %cusan_gepPtrInt419, !dbg !143
  %cusan_isInvalid428 = lshr i64 %cusan_leastBits427, %cusan_shiftBaseSize426, !dbg !143
  %cusan_isInvalidCmp429 = icmp ugt i64 %cusan_isInvalid428, 0, !dbg !143
  %cusan_isInvalidZExt430 = zext i1 %cusan_isInvalidCmp429 to i64, !dbg !143
  %cusan_isInvalidShifted431 = shl i64 %cusan_isInvalidZExt430, 63, !dbg !143
  %cusan_newGEPInt432 = or i64 %cusan_gepPtrInt419, %cusan_isInvalidShifted431, !dbg !143
  %cusan_newGEP433 = inttoptr i64 %cusan_newGEPInt432 to ptr, !dbg !143
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 96, !dbg !143
  %cusan_origPtrInt434 = ptrtoint ptr %2 to i64, !dbg !143
  %cusan_gepPtrInt435 = ptrtoint ptr %46 to i64, !dbg !143
  %cusan_isLocalShifted436 = lshr i64 %cusan_origPtrInt434, 48, !dbg !143
  %cusan_isLocal437 = and i64 %cusan_isLocalShifted436, 1, !dbg !143
  %cusan_dynOff438 = mul i64 %cusan_isLocal437, 8, !dbg !143
  %cusan_dynOff439 = add i64 %cusan_dynOff438, 41, !dbg !143
  %cusan_tagPart440 = lshr i64 %cusan_origPtrInt434, %cusan_dynOff439, !dbg !143
  %cusan_tag441 = and i64 %cusan_tagPart440, 63, !dbg !143
  %cusan_shiftBaseSize442 = add i64 %cusan_tag441, 3, !dbg !143
  %cusan_leastBits443 = xor i64 %cusan_origPtrInt434, %cusan_gepPtrInt435, !dbg !143
  %cusan_isInvalid444 = lshr i64 %cusan_leastBits443, %cusan_shiftBaseSize442, !dbg !143
  %cusan_isInvalidCmp445 = icmp ugt i64 %cusan_isInvalid444, 0, !dbg !143
  %cusan_isInvalidZExt446 = zext i1 %cusan_isInvalidCmp445 to i64, !dbg !143
  %cusan_isInvalidShifted447 = shl i64 %cusan_isInvalidZExt446, 63, !dbg !143
  %cusan_newGEPInt448 = or i64 %cusan_gepPtrInt435, %cusan_isInvalidShifted447, !dbg !143
  %cusan_newGEP449 = inttoptr i64 %cusan_newGEPInt448 to ptr, !dbg !143
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !143
  %cusan_origPtrInt450 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt451 = ptrtoint ptr %47 to i64, !dbg !143
  %cusan_isLocalShifted452 = lshr i64 %cusan_origPtrInt450, 48, !dbg !143
  %cusan_isLocal453 = and i64 %cusan_isLocalShifted452, 1, !dbg !143
  %cusan_dynOff454 = mul i64 %cusan_isLocal453, 8, !dbg !143
  %cusan_dynOff455 = add i64 %cusan_dynOff454, 41, !dbg !143
  %cusan_tagPart456 = lshr i64 %cusan_origPtrInt450, %cusan_dynOff455, !dbg !143
  %cusan_tag457 = and i64 %cusan_tagPart456, 63, !dbg !143
  %cusan_shiftBaseSize458 = add i64 %cusan_tag457, 3, !dbg !143
  %cusan_leastBits459 = xor i64 %cusan_origPtrInt450, %cusan_gepPtrInt451, !dbg !143
  %cusan_isInvalid460 = lshr i64 %cusan_leastBits459, %cusan_shiftBaseSize458, !dbg !143
  %cusan_isInvalidCmp461 = icmp ugt i64 %cusan_isInvalid460, 0, !dbg !143
  %cusan_isInvalidZExt462 = zext i1 %cusan_isInvalidCmp461 to i64, !dbg !143
  %cusan_isInvalidShifted463 = shl i64 %cusan_isInvalidZExt462, 63, !dbg !143
  %cusan_newGEPInt464 = or i64 %cusan_gepPtrInt451, %cusan_isInvalidShifted463, !dbg !143
  %cusan_newGEP465 = inttoptr i64 %cusan_newGEPInt464 to ptr, !dbg !143
  br label %48, !dbg !143

48:                                               ; preds = %mem.cont1969, %mem.cont
  %49 = phi i32 [ 0, %mem.cont ], [ %151, %mem.cont1969 ]
  %50 = phi double [ 0.000000e+00, %mem.cont ], [ %150, %mem.cont1969 ]
  %51 = shl nuw nsw i32 %49, 4
  %52 = add nuw nsw i32 %51, %17, !dbg !144
  %53 = zext nneg i32 %51 to i64, !dbg !145
  %54 = getelementptr inbounds nuw double, ptr %2, i64 %53, !dbg !145
  %cusan_origPtrInt466 = ptrtoint ptr %2 to i64, !dbg !145
  %cusan_gepPtrInt467 = ptrtoint ptr %54 to i64, !dbg !145
  %cusan_isLocalShifted468 = lshr i64 %cusan_origPtrInt466, 48, !dbg !145
  %cusan_isLocal469 = and i64 %cusan_isLocalShifted468, 1, !dbg !145
  %cusan_dynOff470 = mul i64 %cusan_isLocal469, 8, !dbg !145
  %cusan_dynOff471 = add i64 %cusan_dynOff470, 41, !dbg !145
  %cusan_tagPart472 = lshr i64 %cusan_origPtrInt466, %cusan_dynOff471, !dbg !145
  %cusan_tag473 = and i64 %cusan_tagPart472, 63, !dbg !145
  %cusan_shiftBaseSize474 = add i64 %cusan_tag473, 3, !dbg !145
  %cusan_leastBits475 = xor i64 %cusan_origPtrInt466, %cusan_gepPtrInt467, !dbg !145
  %cusan_isInvalid476 = lshr i64 %cusan_leastBits475, %cusan_shiftBaseSize474, !dbg !145
  %cusan_isInvalidCmp477 = icmp ugt i64 %cusan_isInvalid476, 0, !dbg !145
  %cusan_isInvalidZExt478 = zext i1 %cusan_isInvalidCmp477 to i64, !dbg !145
  %cusan_isInvalidShifted479 = shl i64 %cusan_isInvalidZExt478, 63, !dbg !145
  %cusan_newGEPInt480 = or i64 %cusan_gepPtrInt467, %cusan_isInvalidShifted479, !dbg !145
  %cusan_newGEP481 = inttoptr i64 %cusan_newGEPInt480 to ptr, !dbg !145
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP481 to i64, !dbg !145
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !145
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !145
  %cusan_isLocalShifted995 = lshr i64 %cusan_ptrInt, 48, !dbg !145
  %cusan_isLocal996 = and i64 %cusan_isLocalShifted995, 1, !dbg !145
  %cusan_dynOff997 = mul i64 %cusan_isLocal996, 8, !dbg !145
  %cusan_dynOff998 = add i64 %cusan_dynOff997, 41, !dbg !145
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !145
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !145
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !145
  %cusan_isLocali1 = trunc i64 %cusan_isLocal996 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !145
  %cusan_tagPart999 = lshr i64 %cusan_ptrInt, %cusan_dynOff998, !dbg !145
  %cusan_tag1000 = and i64 %cusan_tagPart999, 63, !dbg !145
  %cusan_alignMask = shl i64 8, %cusan_tag1000, !dbg !145
  %cusan_alignMask1001 = sub i64 %cusan_alignMask, 1, !dbg !145
  %cusan_alignMask1002 = xor i64 %cusan_alignMask1001, -1, !dbg !145
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask1002, !dbg !145
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !145
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !145
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !145
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !145
  %cusan_isInvalid1003 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !145
  %cusan_accessOff1004 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !145
  %cusan_isInvalidLeft1005 = icmp slt i64 %cusan_accessOff1004, 8, !dbg !145
  %cusan_isInvalid1006 = or i1 %cusan_isInvalid1003, %cusan_isInvalidLeft1005, !dbg !145
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid1006, %cusan_isInvalidPtr, !dbg !145
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !145
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn1007, label %mem.cont1008, !dbg !145, !prof !18

mem.cont1008:                                     ; preds = %cusan_warn1007, %48
  %55 = load double, ptr %cusan_rawPtr, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %56 = zext nneg i32 %52 to i64, !dbg !146
  %57 = getelementptr inbounds nuw double, ptr %0, i64 %56, !dbg !146
  %cusan_origPtrInt482 = ptrtoint ptr %0 to i64, !dbg !146
  %cusan_gepPtrInt483 = ptrtoint ptr %57 to i64, !dbg !146
  %cusan_isLocalShifted484 = lshr i64 %cusan_origPtrInt482, 48, !dbg !146
  %cusan_isLocal485 = and i64 %cusan_isLocalShifted484, 1, !dbg !146
  %cusan_dynOff486 = mul i64 %cusan_isLocal485, 8, !dbg !146
  %cusan_dynOff487 = add i64 %cusan_dynOff486, 41, !dbg !146
  %cusan_tagPart488 = lshr i64 %cusan_origPtrInt482, %cusan_dynOff487, !dbg !146
  %cusan_tag489 = and i64 %cusan_tagPart488, 63, !dbg !146
  %cusan_shiftBaseSize490 = add i64 %cusan_tag489, 3, !dbg !146
  %cusan_leastBits491 = xor i64 %cusan_origPtrInt482, %cusan_gepPtrInt483, !dbg !146
  %cusan_isInvalid492 = lshr i64 %cusan_leastBits491, %cusan_shiftBaseSize490, !dbg !146
  %cusan_isInvalidCmp493 = icmp ugt i64 %cusan_isInvalid492, 0, !dbg !146
  %cusan_isInvalidZExt494 = zext i1 %cusan_isInvalidCmp493 to i64, !dbg !146
  %cusan_isInvalidShifted495 = shl i64 %cusan_isInvalidZExt494, 63, !dbg !146
  %cusan_newGEPInt496 = or i64 %cusan_gepPtrInt483, %cusan_isInvalidShifted495, !dbg !146
  %cusan_newGEP497 = inttoptr i64 %cusan_newGEPInt496 to ptr, !dbg !146
  %cusan_ptrInt1009 = ptrtoint ptr %cusan_newGEP497 to i64, !dbg !146
  %cusan_isInvalidPtr1010 = icmp uge i64 %cusan_ptrInt1009, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1011 = and i64 %cusan_ptrInt1009, -1152640029630136321, !dbg !146
  %cusan_rawPtr1012 = inttoptr i64 %cusan_rawPtrInt1011 to ptr, !dbg !146
  %cusan_isLocalShifted1013 = lshr i64 %cusan_ptrInt1009, 48, !dbg !146
  %cusan_isLocal1014 = and i64 %cusan_isLocalShifted1013, 1, !dbg !146
  %cusan_dynOff1015 = mul i64 %cusan_isLocal1014, 8, !dbg !146
  %cusan_dynOff1016 = add i64 %cusan_dynOff1015, 41, !dbg !146
  %cusan_ptrEpoch1017 = lshr i64 %cusan_ptrInt1009, 54, !dbg !146
  %cusan_ptrEpochCast1018 = trunc i64 %cusan_ptrEpoch1017 to i8, !dbg !146
  %cusan_isEpochInvalid1019 = icmp ugt i8 %cusan_ptrEpochCast1018, %cusan_epochRem, !dbg !146
  %cusan_isLocali11020 = trunc i64 %cusan_isLocal1014 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1021 = and i1 %cusan_isEpochInvalid1019, %cusan_isLocali11020, !dbg !146
  %cusan_tagPart1022 = lshr i64 %cusan_ptrInt1009, %cusan_dynOff1016, !dbg !146
  %cusan_tag1023 = and i64 %cusan_tagPart1022, 63, !dbg !146
  %cusan_alignMask1024 = shl i64 8, %cusan_tag1023, !dbg !146
  %cusan_alignMask1025 = sub i64 %cusan_alignMask1024, 1, !dbg !146
  %cusan_alignMask1026 = xor i64 %cusan_alignMask1025, -1, !dbg !146
  %cusan_alignedPtrInt1027 = and i64 %cusan_rawPtrInt1011, %cusan_alignMask1026, !dbg !146
  %cusan_alignedPtr1028 = inttoptr i64 %cusan_alignedPtrInt1027 to ptr, !dbg !146
  %cusan_exactSize1029 = load i64, ptr %cusan_alignedPtr1028, align 8, !dbg !146
  %cusan_bound1030 = add i64 %cusan_rawPtrInt1011, 8, !dbg !146
  %cusan_sizeBound1031 = add i64 %cusan_alignedPtrInt1027, %cusan_exactSize1029, !dbg !146
  %cusan_isInvalid1032 = icmp ugt i64 %cusan_bound1030, %cusan_sizeBound1031, !dbg !146
  %cusan_accessOff1033 = sub i64 %cusan_rawPtrInt1011, %cusan_alignedPtrInt1027, !dbg !146
  %cusan_isInvalidLeft1034 = icmp slt i64 %cusan_accessOff1033, 8, !dbg !146
  %cusan_isInvalid1035 = or i1 %cusan_isInvalid1032, %cusan_isInvalidLeft1034, !dbg !146
  %cusan_isInvalidFinal1036 = or i1 %cusan_isInvalid1035, %cusan_isInvalidPtr1010, !dbg !146
  %cusan_isInvalidOrEpoch1037 = or i1 %cusan_isInvalidFinal1036, %cusan_isEpochInvalidOrPtr1021, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1037, label %cusan_warn1038, label %mem.cont1039, !dbg !146, !prof !18

mem.cont1039:                                     ; preds = %cusan_warn1038, %mem.cont1008
  %58 = load double, ptr %cusan_rawPtr1012, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %59 = fmul contract double %55, %58, !dbg !147
  %60 = fadd contract double %50, %59, !dbg !148
  %61 = getelementptr inbounds nuw double, ptr %cusan_newGEP, i64 %53, !dbg !145
  %cusan_origPtrInt498 = ptrtoint ptr %cusan_newGEP to i64, !dbg !145
  %cusan_gepPtrInt499 = ptrtoint ptr %61 to i64, !dbg !145
  %cusan_isLocalShifted500 = lshr i64 %cusan_origPtrInt498, 48, !dbg !145
  %cusan_isLocal501 = and i64 %cusan_isLocalShifted500, 1, !dbg !145
  %cusan_dynOff502 = mul i64 %cusan_isLocal501, 8, !dbg !145
  %cusan_dynOff503 = add i64 %cusan_dynOff502, 41, !dbg !145
  %cusan_tagPart504 = lshr i64 %cusan_origPtrInt498, %cusan_dynOff503, !dbg !145
  %cusan_tag505 = and i64 %cusan_tagPart504, 63, !dbg !145
  %cusan_shiftBaseSize506 = add i64 %cusan_tag505, 3, !dbg !145
  %cusan_leastBits507 = xor i64 %cusan_origPtrInt498, %cusan_gepPtrInt499, !dbg !145
  %cusan_isInvalid508 = lshr i64 %cusan_leastBits507, %cusan_shiftBaseSize506, !dbg !145
  %cusan_isInvalidCmp509 = icmp ugt i64 %cusan_isInvalid508, 0, !dbg !145
  %cusan_isInvalidZExt510 = zext i1 %cusan_isInvalidCmp509 to i64, !dbg !145
  %cusan_isInvalidShifted511 = shl i64 %cusan_isInvalidZExt510, 63, !dbg !145
  %cusan_newGEPInt512 = or i64 %cusan_gepPtrInt499, %cusan_isInvalidShifted511, !dbg !145
  %cusan_newGEP513 = inttoptr i64 %cusan_newGEPInt512 to ptr, !dbg !145
  %cusan_ptrInt1040 = ptrtoint ptr %cusan_newGEP513 to i64, !dbg !145
  %cusan_isInvalidPtr1041 = icmp uge i64 %cusan_ptrInt1040, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1042 = and i64 %cusan_ptrInt1040, -1152640029630136321, !dbg !145
  %cusan_rawPtr1043 = inttoptr i64 %cusan_rawPtrInt1042 to ptr, !dbg !145
  %cusan_isLocalShifted1044 = lshr i64 %cusan_ptrInt1040, 48, !dbg !145
  %cusan_isLocal1045 = and i64 %cusan_isLocalShifted1044, 1, !dbg !145
  %cusan_dynOff1046 = mul i64 %cusan_isLocal1045, 8, !dbg !145
  %cusan_dynOff1047 = add i64 %cusan_dynOff1046, 41, !dbg !145
  %cusan_ptrEpoch1048 = lshr i64 %cusan_ptrInt1040, 54, !dbg !145
  %cusan_ptrEpochCast1049 = trunc i64 %cusan_ptrEpoch1048 to i8, !dbg !145
  %cusan_isEpochInvalid1050 = icmp ugt i8 %cusan_ptrEpochCast1049, %cusan_epochRem, !dbg !145
  %cusan_isLocali11051 = trunc i64 %cusan_isLocal1045 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1052 = and i1 %cusan_isEpochInvalid1050, %cusan_isLocali11051, !dbg !145
  %cusan_tagPart1053 = lshr i64 %cusan_ptrInt1040, %cusan_dynOff1047, !dbg !145
  %cusan_tag1054 = and i64 %cusan_tagPart1053, 63, !dbg !145
  %cusan_alignMask1055 = shl i64 8, %cusan_tag1054, !dbg !145
  %cusan_alignMask1056 = sub i64 %cusan_alignMask1055, 1, !dbg !145
  %cusan_alignMask1057 = xor i64 %cusan_alignMask1056, -1, !dbg !145
  %cusan_alignedPtrInt1058 = and i64 %cusan_rawPtrInt1042, %cusan_alignMask1057, !dbg !145
  %cusan_alignedPtr1059 = inttoptr i64 %cusan_alignedPtrInt1058 to ptr, !dbg !145
  %cusan_exactSize1060 = load i64, ptr %cusan_alignedPtr1059, align 8, !dbg !145
  %cusan_bound1061 = add i64 %cusan_rawPtrInt1042, 8, !dbg !145
  %cusan_sizeBound1062 = add i64 %cusan_alignedPtrInt1058, %cusan_exactSize1060, !dbg !145
  %cusan_isInvalid1063 = icmp ugt i64 %cusan_bound1061, %cusan_sizeBound1062, !dbg !145
  %cusan_accessOff1064 = sub i64 %cusan_rawPtrInt1042, %cusan_alignedPtrInt1058, !dbg !145
  %cusan_isInvalidLeft1065 = icmp slt i64 %cusan_accessOff1064, 8, !dbg !145
  %cusan_isInvalid1066 = or i1 %cusan_isInvalid1063, %cusan_isInvalidLeft1065, !dbg !145
  %cusan_isInvalidFinal1067 = or i1 %cusan_isInvalid1066, %cusan_isInvalidPtr1041, !dbg !145
  %cusan_isInvalidOrEpoch1068 = or i1 %cusan_isInvalidFinal1067, %cusan_isEpochInvalidOrPtr1052, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1068, label %cusan_warn1069, label %mem.cont1070, !dbg !145, !prof !18

mem.cont1070:                                     ; preds = %cusan_warn1069, %mem.cont1039
  %62 = load double, ptr %cusan_rawPtr1043, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %63 = getelementptr inbounds nuw double, ptr %cusan_newGEP17, i64 %56, !dbg !146
  %cusan_origPtrInt514 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !146
  %cusan_gepPtrInt515 = ptrtoint ptr %63 to i64, !dbg !146
  %cusan_isLocalShifted516 = lshr i64 %cusan_origPtrInt514, 48, !dbg !146
  %cusan_isLocal517 = and i64 %cusan_isLocalShifted516, 1, !dbg !146
  %cusan_dynOff518 = mul i64 %cusan_isLocal517, 8, !dbg !146
  %cusan_dynOff519 = add i64 %cusan_dynOff518, 41, !dbg !146
  %cusan_tagPart520 = lshr i64 %cusan_origPtrInt514, %cusan_dynOff519, !dbg !146
  %cusan_tag521 = and i64 %cusan_tagPart520, 63, !dbg !146
  %cusan_shiftBaseSize522 = add i64 %cusan_tag521, 3, !dbg !146
  %cusan_leastBits523 = xor i64 %cusan_origPtrInt514, %cusan_gepPtrInt515, !dbg !146
  %cusan_isInvalid524 = lshr i64 %cusan_leastBits523, %cusan_shiftBaseSize522, !dbg !146
  %cusan_isInvalidCmp525 = icmp ugt i64 %cusan_isInvalid524, 0, !dbg !146
  %cusan_isInvalidZExt526 = zext i1 %cusan_isInvalidCmp525 to i64, !dbg !146
  %cusan_isInvalidShifted527 = shl i64 %cusan_isInvalidZExt526, 63, !dbg !146
  %cusan_newGEPInt528 = or i64 %cusan_gepPtrInt515, %cusan_isInvalidShifted527, !dbg !146
  %cusan_newGEP529 = inttoptr i64 %cusan_newGEPInt528 to ptr, !dbg !146
  %cusan_ptrInt1071 = ptrtoint ptr %cusan_newGEP529 to i64, !dbg !146
  %cusan_isInvalidPtr1072 = icmp uge i64 %cusan_ptrInt1071, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1073 = and i64 %cusan_ptrInt1071, -1152640029630136321, !dbg !146
  %cusan_rawPtr1074 = inttoptr i64 %cusan_rawPtrInt1073 to ptr, !dbg !146
  %cusan_isLocalShifted1075 = lshr i64 %cusan_ptrInt1071, 48, !dbg !146
  %cusan_isLocal1076 = and i64 %cusan_isLocalShifted1075, 1, !dbg !146
  %cusan_dynOff1077 = mul i64 %cusan_isLocal1076, 8, !dbg !146
  %cusan_dynOff1078 = add i64 %cusan_dynOff1077, 41, !dbg !146
  %cusan_ptrEpoch1079 = lshr i64 %cusan_ptrInt1071, 54, !dbg !146
  %cusan_ptrEpochCast1080 = trunc i64 %cusan_ptrEpoch1079 to i8, !dbg !146
  %cusan_isEpochInvalid1081 = icmp ugt i8 %cusan_ptrEpochCast1080, %cusan_epochRem, !dbg !146
  %cusan_isLocali11082 = trunc i64 %cusan_isLocal1076 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1083 = and i1 %cusan_isEpochInvalid1081, %cusan_isLocali11082, !dbg !146
  %cusan_tagPart1084 = lshr i64 %cusan_ptrInt1071, %cusan_dynOff1078, !dbg !146
  %cusan_tag1085 = and i64 %cusan_tagPart1084, 63, !dbg !146
  %cusan_alignMask1086 = shl i64 8, %cusan_tag1085, !dbg !146
  %cusan_alignMask1087 = sub i64 %cusan_alignMask1086, 1, !dbg !146
  %cusan_alignMask1088 = xor i64 %cusan_alignMask1087, -1, !dbg !146
  %cusan_alignedPtrInt1089 = and i64 %cusan_rawPtrInt1073, %cusan_alignMask1088, !dbg !146
  %cusan_alignedPtr1090 = inttoptr i64 %cusan_alignedPtrInt1089 to ptr, !dbg !146
  %cusan_exactSize1091 = load i64, ptr %cusan_alignedPtr1090, align 8, !dbg !146
  %cusan_bound1092 = add i64 %cusan_rawPtrInt1073, 8, !dbg !146
  %cusan_sizeBound1093 = add i64 %cusan_alignedPtrInt1089, %cusan_exactSize1091, !dbg !146
  %cusan_isInvalid1094 = icmp ugt i64 %cusan_bound1092, %cusan_sizeBound1093, !dbg !146
  %cusan_accessOff1095 = sub i64 %cusan_rawPtrInt1073, %cusan_alignedPtrInt1089, !dbg !146
  %cusan_isInvalidLeft1096 = icmp slt i64 %cusan_accessOff1095, 8, !dbg !146
  %cusan_isInvalid1097 = or i1 %cusan_isInvalid1094, %cusan_isInvalidLeft1096, !dbg !146
  %cusan_isInvalidFinal1098 = or i1 %cusan_isInvalid1097, %cusan_isInvalidPtr1072, !dbg !146
  %cusan_isInvalidOrEpoch1099 = or i1 %cusan_isInvalidFinal1098, %cusan_isEpochInvalidOrPtr1083, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1099, label %cusan_warn1100, label %mem.cont1101, !dbg !146, !prof !18

mem.cont1101:                                     ; preds = %cusan_warn1100, %mem.cont1070
  %64 = load double, ptr %cusan_rawPtr1074, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %65 = fmul contract double %62, %64, !dbg !147
  %66 = fadd contract double %60, %65, !dbg !148
  %67 = getelementptr inbounds nuw double, ptr %cusan_newGEP33, i64 %53, !dbg !145
  %cusan_origPtrInt530 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !145
  %cusan_gepPtrInt531 = ptrtoint ptr %67 to i64, !dbg !145
  %cusan_isLocalShifted532 = lshr i64 %cusan_origPtrInt530, 48, !dbg !145
  %cusan_isLocal533 = and i64 %cusan_isLocalShifted532, 1, !dbg !145
  %cusan_dynOff534 = mul i64 %cusan_isLocal533, 8, !dbg !145
  %cusan_dynOff535 = add i64 %cusan_dynOff534, 41, !dbg !145
  %cusan_tagPart536 = lshr i64 %cusan_origPtrInt530, %cusan_dynOff535, !dbg !145
  %cusan_tag537 = and i64 %cusan_tagPart536, 63, !dbg !145
  %cusan_shiftBaseSize538 = add i64 %cusan_tag537, 3, !dbg !145
  %cusan_leastBits539 = xor i64 %cusan_origPtrInt530, %cusan_gepPtrInt531, !dbg !145
  %cusan_isInvalid540 = lshr i64 %cusan_leastBits539, %cusan_shiftBaseSize538, !dbg !145
  %cusan_isInvalidCmp541 = icmp ugt i64 %cusan_isInvalid540, 0, !dbg !145
  %cusan_isInvalidZExt542 = zext i1 %cusan_isInvalidCmp541 to i64, !dbg !145
  %cusan_isInvalidShifted543 = shl i64 %cusan_isInvalidZExt542, 63, !dbg !145
  %cusan_newGEPInt544 = or i64 %cusan_gepPtrInt531, %cusan_isInvalidShifted543, !dbg !145
  %cusan_newGEP545 = inttoptr i64 %cusan_newGEPInt544 to ptr, !dbg !145
  %cusan_ptrInt1102 = ptrtoint ptr %cusan_newGEP545 to i64, !dbg !145
  %cusan_isInvalidPtr1103 = icmp uge i64 %cusan_ptrInt1102, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1104 = and i64 %cusan_ptrInt1102, -1152640029630136321, !dbg !145
  %cusan_rawPtr1105 = inttoptr i64 %cusan_rawPtrInt1104 to ptr, !dbg !145
  %cusan_isLocalShifted1106 = lshr i64 %cusan_ptrInt1102, 48, !dbg !145
  %cusan_isLocal1107 = and i64 %cusan_isLocalShifted1106, 1, !dbg !145
  %cusan_dynOff1108 = mul i64 %cusan_isLocal1107, 8, !dbg !145
  %cusan_dynOff1109 = add i64 %cusan_dynOff1108, 41, !dbg !145
  %cusan_ptrEpoch1110 = lshr i64 %cusan_ptrInt1102, 54, !dbg !145
  %cusan_ptrEpochCast1111 = trunc i64 %cusan_ptrEpoch1110 to i8, !dbg !145
  %cusan_isEpochInvalid1112 = icmp ugt i8 %cusan_ptrEpochCast1111, %cusan_epochRem, !dbg !145
  %cusan_isLocali11113 = trunc i64 %cusan_isLocal1107 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1114 = and i1 %cusan_isEpochInvalid1112, %cusan_isLocali11113, !dbg !145
  %cusan_tagPart1115 = lshr i64 %cusan_ptrInt1102, %cusan_dynOff1109, !dbg !145
  %cusan_tag1116 = and i64 %cusan_tagPart1115, 63, !dbg !145
  %cusan_alignMask1117 = shl i64 8, %cusan_tag1116, !dbg !145
  %cusan_alignMask1118 = sub i64 %cusan_alignMask1117, 1, !dbg !145
  %cusan_alignMask1119 = xor i64 %cusan_alignMask1118, -1, !dbg !145
  %cusan_alignedPtrInt1120 = and i64 %cusan_rawPtrInt1104, %cusan_alignMask1119, !dbg !145
  %cusan_alignedPtr1121 = inttoptr i64 %cusan_alignedPtrInt1120 to ptr, !dbg !145
  %cusan_exactSize1122 = load i64, ptr %cusan_alignedPtr1121, align 8, !dbg !145
  %cusan_bound1123 = add i64 %cusan_rawPtrInt1104, 8, !dbg !145
  %cusan_sizeBound1124 = add i64 %cusan_alignedPtrInt1120, %cusan_exactSize1122, !dbg !145
  %cusan_isInvalid1125 = icmp ugt i64 %cusan_bound1123, %cusan_sizeBound1124, !dbg !145
  %cusan_accessOff1126 = sub i64 %cusan_rawPtrInt1104, %cusan_alignedPtrInt1120, !dbg !145
  %cusan_isInvalidLeft1127 = icmp slt i64 %cusan_accessOff1126, 8, !dbg !145
  %cusan_isInvalid1128 = or i1 %cusan_isInvalid1125, %cusan_isInvalidLeft1127, !dbg !145
  %cusan_isInvalidFinal1129 = or i1 %cusan_isInvalid1128, %cusan_isInvalidPtr1103, !dbg !145
  %cusan_isInvalidOrEpoch1130 = or i1 %cusan_isInvalidFinal1129, %cusan_isEpochInvalidOrPtr1114, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1130, label %cusan_warn1131, label %mem.cont1132, !dbg !145, !prof !18

mem.cont1132:                                     ; preds = %cusan_warn1131, %mem.cont1101
  %68 = load double, ptr %cusan_rawPtr1105, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %69 = getelementptr inbounds nuw double, ptr %cusan_newGEP49, i64 %56, !dbg !146
  %cusan_origPtrInt546 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !146
  %cusan_gepPtrInt547 = ptrtoint ptr %69 to i64, !dbg !146
  %cusan_isLocalShifted548 = lshr i64 %cusan_origPtrInt546, 48, !dbg !146
  %cusan_isLocal549 = and i64 %cusan_isLocalShifted548, 1, !dbg !146
  %cusan_dynOff550 = mul i64 %cusan_isLocal549, 8, !dbg !146
  %cusan_dynOff551 = add i64 %cusan_dynOff550, 41, !dbg !146
  %cusan_tagPart552 = lshr i64 %cusan_origPtrInt546, %cusan_dynOff551, !dbg !146
  %cusan_tag553 = and i64 %cusan_tagPart552, 63, !dbg !146
  %cusan_shiftBaseSize554 = add i64 %cusan_tag553, 3, !dbg !146
  %cusan_leastBits555 = xor i64 %cusan_origPtrInt546, %cusan_gepPtrInt547, !dbg !146
  %cusan_isInvalid556 = lshr i64 %cusan_leastBits555, %cusan_shiftBaseSize554, !dbg !146
  %cusan_isInvalidCmp557 = icmp ugt i64 %cusan_isInvalid556, 0, !dbg !146
  %cusan_isInvalidZExt558 = zext i1 %cusan_isInvalidCmp557 to i64, !dbg !146
  %cusan_isInvalidShifted559 = shl i64 %cusan_isInvalidZExt558, 63, !dbg !146
  %cusan_newGEPInt560 = or i64 %cusan_gepPtrInt547, %cusan_isInvalidShifted559, !dbg !146
  %cusan_newGEP561 = inttoptr i64 %cusan_newGEPInt560 to ptr, !dbg !146
  %cusan_ptrInt1133 = ptrtoint ptr %cusan_newGEP561 to i64, !dbg !146
  %cusan_isInvalidPtr1134 = icmp uge i64 %cusan_ptrInt1133, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1135 = and i64 %cusan_ptrInt1133, -1152640029630136321, !dbg !146
  %cusan_rawPtr1136 = inttoptr i64 %cusan_rawPtrInt1135 to ptr, !dbg !146
  %cusan_isLocalShifted1137 = lshr i64 %cusan_ptrInt1133, 48, !dbg !146
  %cusan_isLocal1138 = and i64 %cusan_isLocalShifted1137, 1, !dbg !146
  %cusan_dynOff1139 = mul i64 %cusan_isLocal1138, 8, !dbg !146
  %cusan_dynOff1140 = add i64 %cusan_dynOff1139, 41, !dbg !146
  %cusan_ptrEpoch1141 = lshr i64 %cusan_ptrInt1133, 54, !dbg !146
  %cusan_ptrEpochCast1142 = trunc i64 %cusan_ptrEpoch1141 to i8, !dbg !146
  %cusan_isEpochInvalid1143 = icmp ugt i8 %cusan_ptrEpochCast1142, %cusan_epochRem, !dbg !146
  %cusan_isLocali11144 = trunc i64 %cusan_isLocal1138 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1145 = and i1 %cusan_isEpochInvalid1143, %cusan_isLocali11144, !dbg !146
  %cusan_tagPart1146 = lshr i64 %cusan_ptrInt1133, %cusan_dynOff1140, !dbg !146
  %cusan_tag1147 = and i64 %cusan_tagPart1146, 63, !dbg !146
  %cusan_alignMask1148 = shl i64 8, %cusan_tag1147, !dbg !146
  %cusan_alignMask1149 = sub i64 %cusan_alignMask1148, 1, !dbg !146
  %cusan_alignMask1150 = xor i64 %cusan_alignMask1149, -1, !dbg !146
  %cusan_alignedPtrInt1151 = and i64 %cusan_rawPtrInt1135, %cusan_alignMask1150, !dbg !146
  %cusan_alignedPtr1152 = inttoptr i64 %cusan_alignedPtrInt1151 to ptr, !dbg !146
  %cusan_exactSize1153 = load i64, ptr %cusan_alignedPtr1152, align 8, !dbg !146
  %cusan_bound1154 = add i64 %cusan_rawPtrInt1135, 8, !dbg !146
  %cusan_sizeBound1155 = add i64 %cusan_alignedPtrInt1151, %cusan_exactSize1153, !dbg !146
  %cusan_isInvalid1156 = icmp ugt i64 %cusan_bound1154, %cusan_sizeBound1155, !dbg !146
  %cusan_accessOff1157 = sub i64 %cusan_rawPtrInt1135, %cusan_alignedPtrInt1151, !dbg !146
  %cusan_isInvalidLeft1158 = icmp slt i64 %cusan_accessOff1157, 8, !dbg !146
  %cusan_isInvalid1159 = or i1 %cusan_isInvalid1156, %cusan_isInvalidLeft1158, !dbg !146
  %cusan_isInvalidFinal1160 = or i1 %cusan_isInvalid1159, %cusan_isInvalidPtr1134, !dbg !146
  %cusan_isInvalidOrEpoch1161 = or i1 %cusan_isInvalidFinal1160, %cusan_isEpochInvalidOrPtr1145, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1161, label %cusan_warn1162, label %mem.cont1163, !dbg !146, !prof !18

mem.cont1163:                                     ; preds = %cusan_warn1162, %mem.cont1132
  %70 = load double, ptr %cusan_rawPtr1136, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %71 = fmul contract double %68, %70, !dbg !147
  %72 = fadd contract double %66, %71, !dbg !148
  %73 = getelementptr inbounds nuw double, ptr %cusan_newGEP65, i64 %53, !dbg !145
  %cusan_origPtrInt562 = ptrtoint ptr %cusan_newGEP65 to i64, !dbg !145
  %cusan_gepPtrInt563 = ptrtoint ptr %73 to i64, !dbg !145
  %cusan_isLocalShifted564 = lshr i64 %cusan_origPtrInt562, 48, !dbg !145
  %cusan_isLocal565 = and i64 %cusan_isLocalShifted564, 1, !dbg !145
  %cusan_dynOff566 = mul i64 %cusan_isLocal565, 8, !dbg !145
  %cusan_dynOff567 = add i64 %cusan_dynOff566, 41, !dbg !145
  %cusan_tagPart568 = lshr i64 %cusan_origPtrInt562, %cusan_dynOff567, !dbg !145
  %cusan_tag569 = and i64 %cusan_tagPart568, 63, !dbg !145
  %cusan_shiftBaseSize570 = add i64 %cusan_tag569, 3, !dbg !145
  %cusan_leastBits571 = xor i64 %cusan_origPtrInt562, %cusan_gepPtrInt563, !dbg !145
  %cusan_isInvalid572 = lshr i64 %cusan_leastBits571, %cusan_shiftBaseSize570, !dbg !145
  %cusan_isInvalidCmp573 = icmp ugt i64 %cusan_isInvalid572, 0, !dbg !145
  %cusan_isInvalidZExt574 = zext i1 %cusan_isInvalidCmp573 to i64, !dbg !145
  %cusan_isInvalidShifted575 = shl i64 %cusan_isInvalidZExt574, 63, !dbg !145
  %cusan_newGEPInt576 = or i64 %cusan_gepPtrInt563, %cusan_isInvalidShifted575, !dbg !145
  %cusan_newGEP577 = inttoptr i64 %cusan_newGEPInt576 to ptr, !dbg !145
  %cusan_ptrInt1164 = ptrtoint ptr %cusan_newGEP577 to i64, !dbg !145
  %cusan_isInvalidPtr1165 = icmp uge i64 %cusan_ptrInt1164, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1166 = and i64 %cusan_ptrInt1164, -1152640029630136321, !dbg !145
  %cusan_rawPtr1167 = inttoptr i64 %cusan_rawPtrInt1166 to ptr, !dbg !145
  %cusan_isLocalShifted1168 = lshr i64 %cusan_ptrInt1164, 48, !dbg !145
  %cusan_isLocal1169 = and i64 %cusan_isLocalShifted1168, 1, !dbg !145
  %cusan_dynOff1170 = mul i64 %cusan_isLocal1169, 8, !dbg !145
  %cusan_dynOff1171 = add i64 %cusan_dynOff1170, 41, !dbg !145
  %cusan_ptrEpoch1172 = lshr i64 %cusan_ptrInt1164, 54, !dbg !145
  %cusan_ptrEpochCast1173 = trunc i64 %cusan_ptrEpoch1172 to i8, !dbg !145
  %cusan_isEpochInvalid1174 = icmp ugt i8 %cusan_ptrEpochCast1173, %cusan_epochRem, !dbg !145
  %cusan_isLocali11175 = trunc i64 %cusan_isLocal1169 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1176 = and i1 %cusan_isEpochInvalid1174, %cusan_isLocali11175, !dbg !145
  %cusan_tagPart1177 = lshr i64 %cusan_ptrInt1164, %cusan_dynOff1171, !dbg !145
  %cusan_tag1178 = and i64 %cusan_tagPart1177, 63, !dbg !145
  %cusan_alignMask1179 = shl i64 8, %cusan_tag1178, !dbg !145
  %cusan_alignMask1180 = sub i64 %cusan_alignMask1179, 1, !dbg !145
  %cusan_alignMask1181 = xor i64 %cusan_alignMask1180, -1, !dbg !145
  %cusan_alignedPtrInt1182 = and i64 %cusan_rawPtrInt1166, %cusan_alignMask1181, !dbg !145
  %cusan_alignedPtr1183 = inttoptr i64 %cusan_alignedPtrInt1182 to ptr, !dbg !145
  %cusan_exactSize1184 = load i64, ptr %cusan_alignedPtr1183, align 8, !dbg !145
  %cusan_bound1185 = add i64 %cusan_rawPtrInt1166, 8, !dbg !145
  %cusan_sizeBound1186 = add i64 %cusan_alignedPtrInt1182, %cusan_exactSize1184, !dbg !145
  %cusan_isInvalid1187 = icmp ugt i64 %cusan_bound1185, %cusan_sizeBound1186, !dbg !145
  %cusan_accessOff1188 = sub i64 %cusan_rawPtrInt1166, %cusan_alignedPtrInt1182, !dbg !145
  %cusan_isInvalidLeft1189 = icmp slt i64 %cusan_accessOff1188, 8, !dbg !145
  %cusan_isInvalid1190 = or i1 %cusan_isInvalid1187, %cusan_isInvalidLeft1189, !dbg !145
  %cusan_isInvalidFinal1191 = or i1 %cusan_isInvalid1190, %cusan_isInvalidPtr1165, !dbg !145
  %cusan_isInvalidOrEpoch1192 = or i1 %cusan_isInvalidFinal1191, %cusan_isEpochInvalidOrPtr1176, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1192, label %cusan_warn1193, label %mem.cont1194, !dbg !145, !prof !18

mem.cont1194:                                     ; preds = %cusan_warn1193, %mem.cont1163
  %74 = load double, ptr %cusan_rawPtr1167, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %75 = getelementptr inbounds nuw double, ptr %cusan_newGEP81, i64 %56, !dbg !146
  %cusan_origPtrInt578 = ptrtoint ptr %cusan_newGEP81 to i64, !dbg !146
  %cusan_gepPtrInt579 = ptrtoint ptr %75 to i64, !dbg !146
  %cusan_isLocalShifted580 = lshr i64 %cusan_origPtrInt578, 48, !dbg !146
  %cusan_isLocal581 = and i64 %cusan_isLocalShifted580, 1, !dbg !146
  %cusan_dynOff582 = mul i64 %cusan_isLocal581, 8, !dbg !146
  %cusan_dynOff583 = add i64 %cusan_dynOff582, 41, !dbg !146
  %cusan_tagPart584 = lshr i64 %cusan_origPtrInt578, %cusan_dynOff583, !dbg !146
  %cusan_tag585 = and i64 %cusan_tagPart584, 63, !dbg !146
  %cusan_shiftBaseSize586 = add i64 %cusan_tag585, 3, !dbg !146
  %cusan_leastBits587 = xor i64 %cusan_origPtrInt578, %cusan_gepPtrInt579, !dbg !146
  %cusan_isInvalid588 = lshr i64 %cusan_leastBits587, %cusan_shiftBaseSize586, !dbg !146
  %cusan_isInvalidCmp589 = icmp ugt i64 %cusan_isInvalid588, 0, !dbg !146
  %cusan_isInvalidZExt590 = zext i1 %cusan_isInvalidCmp589 to i64, !dbg !146
  %cusan_isInvalidShifted591 = shl i64 %cusan_isInvalidZExt590, 63, !dbg !146
  %cusan_newGEPInt592 = or i64 %cusan_gepPtrInt579, %cusan_isInvalidShifted591, !dbg !146
  %cusan_newGEP593 = inttoptr i64 %cusan_newGEPInt592 to ptr, !dbg !146
  %cusan_ptrInt1195 = ptrtoint ptr %cusan_newGEP593 to i64, !dbg !146
  %cusan_isInvalidPtr1196 = icmp uge i64 %cusan_ptrInt1195, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1197 = and i64 %cusan_ptrInt1195, -1152640029630136321, !dbg !146
  %cusan_rawPtr1198 = inttoptr i64 %cusan_rawPtrInt1197 to ptr, !dbg !146
  %cusan_isLocalShifted1199 = lshr i64 %cusan_ptrInt1195, 48, !dbg !146
  %cusan_isLocal1200 = and i64 %cusan_isLocalShifted1199, 1, !dbg !146
  %cusan_dynOff1201 = mul i64 %cusan_isLocal1200, 8, !dbg !146
  %cusan_dynOff1202 = add i64 %cusan_dynOff1201, 41, !dbg !146
  %cusan_ptrEpoch1203 = lshr i64 %cusan_ptrInt1195, 54, !dbg !146
  %cusan_ptrEpochCast1204 = trunc i64 %cusan_ptrEpoch1203 to i8, !dbg !146
  %cusan_isEpochInvalid1205 = icmp ugt i8 %cusan_ptrEpochCast1204, %cusan_epochRem, !dbg !146
  %cusan_isLocali11206 = trunc i64 %cusan_isLocal1200 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1207 = and i1 %cusan_isEpochInvalid1205, %cusan_isLocali11206, !dbg !146
  %cusan_tagPart1208 = lshr i64 %cusan_ptrInt1195, %cusan_dynOff1202, !dbg !146
  %cusan_tag1209 = and i64 %cusan_tagPart1208, 63, !dbg !146
  %cusan_alignMask1210 = shl i64 8, %cusan_tag1209, !dbg !146
  %cusan_alignMask1211 = sub i64 %cusan_alignMask1210, 1, !dbg !146
  %cusan_alignMask1212 = xor i64 %cusan_alignMask1211, -1, !dbg !146
  %cusan_alignedPtrInt1213 = and i64 %cusan_rawPtrInt1197, %cusan_alignMask1212, !dbg !146
  %cusan_alignedPtr1214 = inttoptr i64 %cusan_alignedPtrInt1213 to ptr, !dbg !146
  %cusan_exactSize1215 = load i64, ptr %cusan_alignedPtr1214, align 8, !dbg !146
  %cusan_bound1216 = add i64 %cusan_rawPtrInt1197, 8, !dbg !146
  %cusan_sizeBound1217 = add i64 %cusan_alignedPtrInt1213, %cusan_exactSize1215, !dbg !146
  %cusan_isInvalid1218 = icmp ugt i64 %cusan_bound1216, %cusan_sizeBound1217, !dbg !146
  %cusan_accessOff1219 = sub i64 %cusan_rawPtrInt1197, %cusan_alignedPtrInt1213, !dbg !146
  %cusan_isInvalidLeft1220 = icmp slt i64 %cusan_accessOff1219, 8, !dbg !146
  %cusan_isInvalid1221 = or i1 %cusan_isInvalid1218, %cusan_isInvalidLeft1220, !dbg !146
  %cusan_isInvalidFinal1222 = or i1 %cusan_isInvalid1221, %cusan_isInvalidPtr1196, !dbg !146
  %cusan_isInvalidOrEpoch1223 = or i1 %cusan_isInvalidFinal1222, %cusan_isEpochInvalidOrPtr1207, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1223, label %cusan_warn1224, label %mem.cont1225, !dbg !146, !prof !18

mem.cont1225:                                     ; preds = %cusan_warn1224, %mem.cont1194
  %76 = load double, ptr %cusan_rawPtr1198, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %77 = fmul contract double %74, %76, !dbg !147
  %78 = fadd contract double %72, %77, !dbg !148
  %79 = getelementptr inbounds nuw double, ptr %cusan_newGEP385, i64 %53, !dbg !145
  %cusan_origPtrInt594 = ptrtoint ptr %cusan_newGEP385 to i64, !dbg !145
  %cusan_gepPtrInt595 = ptrtoint ptr %79 to i64, !dbg !145
  %cusan_isLocalShifted596 = lshr i64 %cusan_origPtrInt594, 48, !dbg !145
  %cusan_isLocal597 = and i64 %cusan_isLocalShifted596, 1, !dbg !145
  %cusan_dynOff598 = mul i64 %cusan_isLocal597, 8, !dbg !145
  %cusan_dynOff599 = add i64 %cusan_dynOff598, 41, !dbg !145
  %cusan_tagPart600 = lshr i64 %cusan_origPtrInt594, %cusan_dynOff599, !dbg !145
  %cusan_tag601 = and i64 %cusan_tagPart600, 63, !dbg !145
  %cusan_shiftBaseSize602 = add i64 %cusan_tag601, 3, !dbg !145
  %cusan_leastBits603 = xor i64 %cusan_origPtrInt594, %cusan_gepPtrInt595, !dbg !145
  %cusan_isInvalid604 = lshr i64 %cusan_leastBits603, %cusan_shiftBaseSize602, !dbg !145
  %cusan_isInvalidCmp605 = icmp ugt i64 %cusan_isInvalid604, 0, !dbg !145
  %cusan_isInvalidZExt606 = zext i1 %cusan_isInvalidCmp605 to i64, !dbg !145
  %cusan_isInvalidShifted607 = shl i64 %cusan_isInvalidZExt606, 63, !dbg !145
  %cusan_newGEPInt608 = or i64 %cusan_gepPtrInt595, %cusan_isInvalidShifted607, !dbg !145
  %cusan_newGEP609 = inttoptr i64 %cusan_newGEPInt608 to ptr, !dbg !145
  %cusan_ptrInt1226 = ptrtoint ptr %cusan_newGEP609 to i64, !dbg !145
  %cusan_isInvalidPtr1227 = icmp uge i64 %cusan_ptrInt1226, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1228 = and i64 %cusan_ptrInt1226, -1152640029630136321, !dbg !145
  %cusan_rawPtr1229 = inttoptr i64 %cusan_rawPtrInt1228 to ptr, !dbg !145
  %cusan_isLocalShifted1230 = lshr i64 %cusan_ptrInt1226, 48, !dbg !145
  %cusan_isLocal1231 = and i64 %cusan_isLocalShifted1230, 1, !dbg !145
  %cusan_dynOff1232 = mul i64 %cusan_isLocal1231, 8, !dbg !145
  %cusan_dynOff1233 = add i64 %cusan_dynOff1232, 41, !dbg !145
  %cusan_ptrEpoch1234 = lshr i64 %cusan_ptrInt1226, 54, !dbg !145
  %cusan_ptrEpochCast1235 = trunc i64 %cusan_ptrEpoch1234 to i8, !dbg !145
  %cusan_isEpochInvalid1236 = icmp ugt i8 %cusan_ptrEpochCast1235, %cusan_epochRem, !dbg !145
  %cusan_isLocali11237 = trunc i64 %cusan_isLocal1231 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1238 = and i1 %cusan_isEpochInvalid1236, %cusan_isLocali11237, !dbg !145
  %cusan_tagPart1239 = lshr i64 %cusan_ptrInt1226, %cusan_dynOff1233, !dbg !145
  %cusan_tag1240 = and i64 %cusan_tagPart1239, 63, !dbg !145
  %cusan_alignMask1241 = shl i64 8, %cusan_tag1240, !dbg !145
  %cusan_alignMask1242 = sub i64 %cusan_alignMask1241, 1, !dbg !145
  %cusan_alignMask1243 = xor i64 %cusan_alignMask1242, -1, !dbg !145
  %cusan_alignedPtrInt1244 = and i64 %cusan_rawPtrInt1228, %cusan_alignMask1243, !dbg !145
  %cusan_alignedPtr1245 = inttoptr i64 %cusan_alignedPtrInt1244 to ptr, !dbg !145
  %cusan_exactSize1246 = load i64, ptr %cusan_alignedPtr1245, align 8, !dbg !145
  %cusan_bound1247 = add i64 %cusan_rawPtrInt1228, 8, !dbg !145
  %cusan_sizeBound1248 = add i64 %cusan_alignedPtrInt1244, %cusan_exactSize1246, !dbg !145
  %cusan_isInvalid1249 = icmp ugt i64 %cusan_bound1247, %cusan_sizeBound1248, !dbg !145
  %cusan_accessOff1250 = sub i64 %cusan_rawPtrInt1228, %cusan_alignedPtrInt1244, !dbg !145
  %cusan_isInvalidLeft1251 = icmp slt i64 %cusan_accessOff1250, 8, !dbg !145
  %cusan_isInvalid1252 = or i1 %cusan_isInvalid1249, %cusan_isInvalidLeft1251, !dbg !145
  %cusan_isInvalidFinal1253 = or i1 %cusan_isInvalid1252, %cusan_isInvalidPtr1227, !dbg !145
  %cusan_isInvalidOrEpoch1254 = or i1 %cusan_isInvalidFinal1253, %cusan_isEpochInvalidOrPtr1238, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1254, label %cusan_warn1255, label %mem.cont1256, !dbg !145, !prof !18

mem.cont1256:                                     ; preds = %cusan_warn1255, %mem.cont1225
  %80 = load double, ptr %cusan_rawPtr1229, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %81 = getelementptr inbounds nuw double, ptr %cusan_newGEP401, i64 %56, !dbg !146
  %cusan_origPtrInt610 = ptrtoint ptr %cusan_newGEP401 to i64, !dbg !146
  %cusan_gepPtrInt611 = ptrtoint ptr %81 to i64, !dbg !146
  %cusan_isLocalShifted612 = lshr i64 %cusan_origPtrInt610, 48, !dbg !146
  %cusan_isLocal613 = and i64 %cusan_isLocalShifted612, 1, !dbg !146
  %cusan_dynOff614 = mul i64 %cusan_isLocal613, 8, !dbg !146
  %cusan_dynOff615 = add i64 %cusan_dynOff614, 41, !dbg !146
  %cusan_tagPart616 = lshr i64 %cusan_origPtrInt610, %cusan_dynOff615, !dbg !146
  %cusan_tag617 = and i64 %cusan_tagPart616, 63, !dbg !146
  %cusan_shiftBaseSize618 = add i64 %cusan_tag617, 3, !dbg !146
  %cusan_leastBits619 = xor i64 %cusan_origPtrInt610, %cusan_gepPtrInt611, !dbg !146
  %cusan_isInvalid620 = lshr i64 %cusan_leastBits619, %cusan_shiftBaseSize618, !dbg !146
  %cusan_isInvalidCmp621 = icmp ugt i64 %cusan_isInvalid620, 0, !dbg !146
  %cusan_isInvalidZExt622 = zext i1 %cusan_isInvalidCmp621 to i64, !dbg !146
  %cusan_isInvalidShifted623 = shl i64 %cusan_isInvalidZExt622, 63, !dbg !146
  %cusan_newGEPInt624 = or i64 %cusan_gepPtrInt611, %cusan_isInvalidShifted623, !dbg !146
  %cusan_newGEP625 = inttoptr i64 %cusan_newGEPInt624 to ptr, !dbg !146
  %cusan_ptrInt1257 = ptrtoint ptr %cusan_newGEP625 to i64, !dbg !146
  %cusan_isInvalidPtr1258 = icmp uge i64 %cusan_ptrInt1257, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1259 = and i64 %cusan_ptrInt1257, -1152640029630136321, !dbg !146
  %cusan_rawPtr1260 = inttoptr i64 %cusan_rawPtrInt1259 to ptr, !dbg !146
  %cusan_isLocalShifted1261 = lshr i64 %cusan_ptrInt1257, 48, !dbg !146
  %cusan_isLocal1262 = and i64 %cusan_isLocalShifted1261, 1, !dbg !146
  %cusan_dynOff1263 = mul i64 %cusan_isLocal1262, 8, !dbg !146
  %cusan_dynOff1264 = add i64 %cusan_dynOff1263, 41, !dbg !146
  %cusan_ptrEpoch1265 = lshr i64 %cusan_ptrInt1257, 54, !dbg !146
  %cusan_ptrEpochCast1266 = trunc i64 %cusan_ptrEpoch1265 to i8, !dbg !146
  %cusan_isEpochInvalid1267 = icmp ugt i8 %cusan_ptrEpochCast1266, %cusan_epochRem, !dbg !146
  %cusan_isLocali11268 = trunc i64 %cusan_isLocal1262 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1269 = and i1 %cusan_isEpochInvalid1267, %cusan_isLocali11268, !dbg !146
  %cusan_tagPart1270 = lshr i64 %cusan_ptrInt1257, %cusan_dynOff1264, !dbg !146
  %cusan_tag1271 = and i64 %cusan_tagPart1270, 63, !dbg !146
  %cusan_alignMask1272 = shl i64 8, %cusan_tag1271, !dbg !146
  %cusan_alignMask1273 = sub i64 %cusan_alignMask1272, 1, !dbg !146
  %cusan_alignMask1274 = xor i64 %cusan_alignMask1273, -1, !dbg !146
  %cusan_alignedPtrInt1275 = and i64 %cusan_rawPtrInt1259, %cusan_alignMask1274, !dbg !146
  %cusan_alignedPtr1276 = inttoptr i64 %cusan_alignedPtrInt1275 to ptr, !dbg !146
  %cusan_exactSize1277 = load i64, ptr %cusan_alignedPtr1276, align 8, !dbg !146
  %cusan_bound1278 = add i64 %cusan_rawPtrInt1259, 8, !dbg !146
  %cusan_sizeBound1279 = add i64 %cusan_alignedPtrInt1275, %cusan_exactSize1277, !dbg !146
  %cusan_isInvalid1280 = icmp ugt i64 %cusan_bound1278, %cusan_sizeBound1279, !dbg !146
  %cusan_accessOff1281 = sub i64 %cusan_rawPtrInt1259, %cusan_alignedPtrInt1275, !dbg !146
  %cusan_isInvalidLeft1282 = icmp slt i64 %cusan_accessOff1281, 8, !dbg !146
  %cusan_isInvalid1283 = or i1 %cusan_isInvalid1280, %cusan_isInvalidLeft1282, !dbg !146
  %cusan_isInvalidFinal1284 = or i1 %cusan_isInvalid1283, %cusan_isInvalidPtr1258, !dbg !146
  %cusan_isInvalidOrEpoch1285 = or i1 %cusan_isInvalidFinal1284, %cusan_isEpochInvalidOrPtr1269, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1285, label %cusan_warn1286, label %mem.cont1287, !dbg !146, !prof !18

mem.cont1287:                                     ; preds = %cusan_warn1286, %mem.cont1256
  %82 = load double, ptr %cusan_rawPtr1260, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %83 = fmul contract double %80, %82, !dbg !147
  %84 = fadd contract double %78, %83, !dbg !148
  %85 = getelementptr inbounds nuw double, ptr %cusan_newGEP97, i64 %53, !dbg !145
  %cusan_origPtrInt626 = ptrtoint ptr %cusan_newGEP97 to i64, !dbg !145
  %cusan_gepPtrInt627 = ptrtoint ptr %85 to i64, !dbg !145
  %cusan_isLocalShifted628 = lshr i64 %cusan_origPtrInt626, 48, !dbg !145
  %cusan_isLocal629 = and i64 %cusan_isLocalShifted628, 1, !dbg !145
  %cusan_dynOff630 = mul i64 %cusan_isLocal629, 8, !dbg !145
  %cusan_dynOff631 = add i64 %cusan_dynOff630, 41, !dbg !145
  %cusan_tagPart632 = lshr i64 %cusan_origPtrInt626, %cusan_dynOff631, !dbg !145
  %cusan_tag633 = and i64 %cusan_tagPart632, 63, !dbg !145
  %cusan_shiftBaseSize634 = add i64 %cusan_tag633, 3, !dbg !145
  %cusan_leastBits635 = xor i64 %cusan_origPtrInt626, %cusan_gepPtrInt627, !dbg !145
  %cusan_isInvalid636 = lshr i64 %cusan_leastBits635, %cusan_shiftBaseSize634, !dbg !145
  %cusan_isInvalidCmp637 = icmp ugt i64 %cusan_isInvalid636, 0, !dbg !145
  %cusan_isInvalidZExt638 = zext i1 %cusan_isInvalidCmp637 to i64, !dbg !145
  %cusan_isInvalidShifted639 = shl i64 %cusan_isInvalidZExt638, 63, !dbg !145
  %cusan_newGEPInt640 = or i64 %cusan_gepPtrInt627, %cusan_isInvalidShifted639, !dbg !145
  %cusan_newGEP641 = inttoptr i64 %cusan_newGEPInt640 to ptr, !dbg !145
  %cusan_ptrInt1288 = ptrtoint ptr %cusan_newGEP641 to i64, !dbg !145
  %cusan_isInvalidPtr1289 = icmp uge i64 %cusan_ptrInt1288, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1290 = and i64 %cusan_ptrInt1288, -1152640029630136321, !dbg !145
  %cusan_rawPtr1291 = inttoptr i64 %cusan_rawPtrInt1290 to ptr, !dbg !145
  %cusan_isLocalShifted1292 = lshr i64 %cusan_ptrInt1288, 48, !dbg !145
  %cusan_isLocal1293 = and i64 %cusan_isLocalShifted1292, 1, !dbg !145
  %cusan_dynOff1294 = mul i64 %cusan_isLocal1293, 8, !dbg !145
  %cusan_dynOff1295 = add i64 %cusan_dynOff1294, 41, !dbg !145
  %cusan_ptrEpoch1296 = lshr i64 %cusan_ptrInt1288, 54, !dbg !145
  %cusan_ptrEpochCast1297 = trunc i64 %cusan_ptrEpoch1296 to i8, !dbg !145
  %cusan_isEpochInvalid1298 = icmp ugt i8 %cusan_ptrEpochCast1297, %cusan_epochRem, !dbg !145
  %cusan_isLocali11299 = trunc i64 %cusan_isLocal1293 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1300 = and i1 %cusan_isEpochInvalid1298, %cusan_isLocali11299, !dbg !145
  %cusan_tagPart1301 = lshr i64 %cusan_ptrInt1288, %cusan_dynOff1295, !dbg !145
  %cusan_tag1302 = and i64 %cusan_tagPart1301, 63, !dbg !145
  %cusan_alignMask1303 = shl i64 8, %cusan_tag1302, !dbg !145
  %cusan_alignMask1304 = sub i64 %cusan_alignMask1303, 1, !dbg !145
  %cusan_alignMask1305 = xor i64 %cusan_alignMask1304, -1, !dbg !145
  %cusan_alignedPtrInt1306 = and i64 %cusan_rawPtrInt1290, %cusan_alignMask1305, !dbg !145
  %cusan_alignedPtr1307 = inttoptr i64 %cusan_alignedPtrInt1306 to ptr, !dbg !145
  %cusan_exactSize1308 = load i64, ptr %cusan_alignedPtr1307, align 8, !dbg !145
  %cusan_bound1309 = add i64 %cusan_rawPtrInt1290, 8, !dbg !145
  %cusan_sizeBound1310 = add i64 %cusan_alignedPtrInt1306, %cusan_exactSize1308, !dbg !145
  %cusan_isInvalid1311 = icmp ugt i64 %cusan_bound1309, %cusan_sizeBound1310, !dbg !145
  %cusan_accessOff1312 = sub i64 %cusan_rawPtrInt1290, %cusan_alignedPtrInt1306, !dbg !145
  %cusan_isInvalidLeft1313 = icmp slt i64 %cusan_accessOff1312, 8, !dbg !145
  %cusan_isInvalid1314 = or i1 %cusan_isInvalid1311, %cusan_isInvalidLeft1313, !dbg !145
  %cusan_isInvalidFinal1315 = or i1 %cusan_isInvalid1314, %cusan_isInvalidPtr1289, !dbg !145
  %cusan_isInvalidOrEpoch1316 = or i1 %cusan_isInvalidFinal1315, %cusan_isEpochInvalidOrPtr1300, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1316, label %cusan_warn1317, label %mem.cont1318, !dbg !145, !prof !18

mem.cont1318:                                     ; preds = %cusan_warn1317, %mem.cont1287
  %86 = load double, ptr %cusan_rawPtr1291, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %87 = getelementptr inbounds nuw double, ptr %cusan_newGEP113, i64 %56, !dbg !146
  %cusan_origPtrInt642 = ptrtoint ptr %cusan_newGEP113 to i64, !dbg !146
  %cusan_gepPtrInt643 = ptrtoint ptr %87 to i64, !dbg !146
  %cusan_isLocalShifted644 = lshr i64 %cusan_origPtrInt642, 48, !dbg !146
  %cusan_isLocal645 = and i64 %cusan_isLocalShifted644, 1, !dbg !146
  %cusan_dynOff646 = mul i64 %cusan_isLocal645, 8, !dbg !146
  %cusan_dynOff647 = add i64 %cusan_dynOff646, 41, !dbg !146
  %cusan_tagPart648 = lshr i64 %cusan_origPtrInt642, %cusan_dynOff647, !dbg !146
  %cusan_tag649 = and i64 %cusan_tagPart648, 63, !dbg !146
  %cusan_shiftBaseSize650 = add i64 %cusan_tag649, 3, !dbg !146
  %cusan_leastBits651 = xor i64 %cusan_origPtrInt642, %cusan_gepPtrInt643, !dbg !146
  %cusan_isInvalid652 = lshr i64 %cusan_leastBits651, %cusan_shiftBaseSize650, !dbg !146
  %cusan_isInvalidCmp653 = icmp ugt i64 %cusan_isInvalid652, 0, !dbg !146
  %cusan_isInvalidZExt654 = zext i1 %cusan_isInvalidCmp653 to i64, !dbg !146
  %cusan_isInvalidShifted655 = shl i64 %cusan_isInvalidZExt654, 63, !dbg !146
  %cusan_newGEPInt656 = or i64 %cusan_gepPtrInt643, %cusan_isInvalidShifted655, !dbg !146
  %cusan_newGEP657 = inttoptr i64 %cusan_newGEPInt656 to ptr, !dbg !146
  %cusan_ptrInt1319 = ptrtoint ptr %cusan_newGEP657 to i64, !dbg !146
  %cusan_isInvalidPtr1320 = icmp uge i64 %cusan_ptrInt1319, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1321 = and i64 %cusan_ptrInt1319, -1152640029630136321, !dbg !146
  %cusan_rawPtr1322 = inttoptr i64 %cusan_rawPtrInt1321 to ptr, !dbg !146
  %cusan_isLocalShifted1323 = lshr i64 %cusan_ptrInt1319, 48, !dbg !146
  %cusan_isLocal1324 = and i64 %cusan_isLocalShifted1323, 1, !dbg !146
  %cusan_dynOff1325 = mul i64 %cusan_isLocal1324, 8, !dbg !146
  %cusan_dynOff1326 = add i64 %cusan_dynOff1325, 41, !dbg !146
  %cusan_ptrEpoch1327 = lshr i64 %cusan_ptrInt1319, 54, !dbg !146
  %cusan_ptrEpochCast1328 = trunc i64 %cusan_ptrEpoch1327 to i8, !dbg !146
  %cusan_isEpochInvalid1329 = icmp ugt i8 %cusan_ptrEpochCast1328, %cusan_epochRem, !dbg !146
  %cusan_isLocali11330 = trunc i64 %cusan_isLocal1324 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1331 = and i1 %cusan_isEpochInvalid1329, %cusan_isLocali11330, !dbg !146
  %cusan_tagPart1332 = lshr i64 %cusan_ptrInt1319, %cusan_dynOff1326, !dbg !146
  %cusan_tag1333 = and i64 %cusan_tagPart1332, 63, !dbg !146
  %cusan_alignMask1334 = shl i64 8, %cusan_tag1333, !dbg !146
  %cusan_alignMask1335 = sub i64 %cusan_alignMask1334, 1, !dbg !146
  %cusan_alignMask1336 = xor i64 %cusan_alignMask1335, -1, !dbg !146
  %cusan_alignedPtrInt1337 = and i64 %cusan_rawPtrInt1321, %cusan_alignMask1336, !dbg !146
  %cusan_alignedPtr1338 = inttoptr i64 %cusan_alignedPtrInt1337 to ptr, !dbg !146
  %cusan_exactSize1339 = load i64, ptr %cusan_alignedPtr1338, align 8, !dbg !146
  %cusan_bound1340 = add i64 %cusan_rawPtrInt1321, 8, !dbg !146
  %cusan_sizeBound1341 = add i64 %cusan_alignedPtrInt1337, %cusan_exactSize1339, !dbg !146
  %cusan_isInvalid1342 = icmp ugt i64 %cusan_bound1340, %cusan_sizeBound1341, !dbg !146
  %cusan_accessOff1343 = sub i64 %cusan_rawPtrInt1321, %cusan_alignedPtrInt1337, !dbg !146
  %cusan_isInvalidLeft1344 = icmp slt i64 %cusan_accessOff1343, 8, !dbg !146
  %cusan_isInvalid1345 = or i1 %cusan_isInvalid1342, %cusan_isInvalidLeft1344, !dbg !146
  %cusan_isInvalidFinal1346 = or i1 %cusan_isInvalid1345, %cusan_isInvalidPtr1320, !dbg !146
  %cusan_isInvalidOrEpoch1347 = or i1 %cusan_isInvalidFinal1346, %cusan_isEpochInvalidOrPtr1331, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1347, label %cusan_warn1348, label %mem.cont1349, !dbg !146, !prof !18

mem.cont1349:                                     ; preds = %cusan_warn1348, %mem.cont1318
  %88 = load double, ptr %cusan_rawPtr1322, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %89 = fmul contract double %86, %88, !dbg !147
  %90 = fadd contract double %84, %89, !dbg !148
  %91 = getelementptr inbounds nuw double, ptr %cusan_newGEP129, i64 %53, !dbg !145
  %cusan_origPtrInt658 = ptrtoint ptr %cusan_newGEP129 to i64, !dbg !145
  %cusan_gepPtrInt659 = ptrtoint ptr %91 to i64, !dbg !145
  %cusan_isLocalShifted660 = lshr i64 %cusan_origPtrInt658, 48, !dbg !145
  %cusan_isLocal661 = and i64 %cusan_isLocalShifted660, 1, !dbg !145
  %cusan_dynOff662 = mul i64 %cusan_isLocal661, 8, !dbg !145
  %cusan_dynOff663 = add i64 %cusan_dynOff662, 41, !dbg !145
  %cusan_tagPart664 = lshr i64 %cusan_origPtrInt658, %cusan_dynOff663, !dbg !145
  %cusan_tag665 = and i64 %cusan_tagPart664, 63, !dbg !145
  %cusan_shiftBaseSize666 = add i64 %cusan_tag665, 3, !dbg !145
  %cusan_leastBits667 = xor i64 %cusan_origPtrInt658, %cusan_gepPtrInt659, !dbg !145
  %cusan_isInvalid668 = lshr i64 %cusan_leastBits667, %cusan_shiftBaseSize666, !dbg !145
  %cusan_isInvalidCmp669 = icmp ugt i64 %cusan_isInvalid668, 0, !dbg !145
  %cusan_isInvalidZExt670 = zext i1 %cusan_isInvalidCmp669 to i64, !dbg !145
  %cusan_isInvalidShifted671 = shl i64 %cusan_isInvalidZExt670, 63, !dbg !145
  %cusan_newGEPInt672 = or i64 %cusan_gepPtrInt659, %cusan_isInvalidShifted671, !dbg !145
  %cusan_newGEP673 = inttoptr i64 %cusan_newGEPInt672 to ptr, !dbg !145
  %cusan_ptrInt1350 = ptrtoint ptr %cusan_newGEP673 to i64, !dbg !145
  %cusan_isInvalidPtr1351 = icmp uge i64 %cusan_ptrInt1350, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1352 = and i64 %cusan_ptrInt1350, -1152640029630136321, !dbg !145
  %cusan_rawPtr1353 = inttoptr i64 %cusan_rawPtrInt1352 to ptr, !dbg !145
  %cusan_isLocalShifted1354 = lshr i64 %cusan_ptrInt1350, 48, !dbg !145
  %cusan_isLocal1355 = and i64 %cusan_isLocalShifted1354, 1, !dbg !145
  %cusan_dynOff1356 = mul i64 %cusan_isLocal1355, 8, !dbg !145
  %cusan_dynOff1357 = add i64 %cusan_dynOff1356, 41, !dbg !145
  %cusan_ptrEpoch1358 = lshr i64 %cusan_ptrInt1350, 54, !dbg !145
  %cusan_ptrEpochCast1359 = trunc i64 %cusan_ptrEpoch1358 to i8, !dbg !145
  %cusan_isEpochInvalid1360 = icmp ugt i8 %cusan_ptrEpochCast1359, %cusan_epochRem, !dbg !145
  %cusan_isLocali11361 = trunc i64 %cusan_isLocal1355 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1362 = and i1 %cusan_isEpochInvalid1360, %cusan_isLocali11361, !dbg !145
  %cusan_tagPart1363 = lshr i64 %cusan_ptrInt1350, %cusan_dynOff1357, !dbg !145
  %cusan_tag1364 = and i64 %cusan_tagPart1363, 63, !dbg !145
  %cusan_alignMask1365 = shl i64 8, %cusan_tag1364, !dbg !145
  %cusan_alignMask1366 = sub i64 %cusan_alignMask1365, 1, !dbg !145
  %cusan_alignMask1367 = xor i64 %cusan_alignMask1366, -1, !dbg !145
  %cusan_alignedPtrInt1368 = and i64 %cusan_rawPtrInt1352, %cusan_alignMask1367, !dbg !145
  %cusan_alignedPtr1369 = inttoptr i64 %cusan_alignedPtrInt1368 to ptr, !dbg !145
  %cusan_exactSize1370 = load i64, ptr %cusan_alignedPtr1369, align 8, !dbg !145
  %cusan_bound1371 = add i64 %cusan_rawPtrInt1352, 8, !dbg !145
  %cusan_sizeBound1372 = add i64 %cusan_alignedPtrInt1368, %cusan_exactSize1370, !dbg !145
  %cusan_isInvalid1373 = icmp ugt i64 %cusan_bound1371, %cusan_sizeBound1372, !dbg !145
  %cusan_accessOff1374 = sub i64 %cusan_rawPtrInt1352, %cusan_alignedPtrInt1368, !dbg !145
  %cusan_isInvalidLeft1375 = icmp slt i64 %cusan_accessOff1374, 8, !dbg !145
  %cusan_isInvalid1376 = or i1 %cusan_isInvalid1373, %cusan_isInvalidLeft1375, !dbg !145
  %cusan_isInvalidFinal1377 = or i1 %cusan_isInvalid1376, %cusan_isInvalidPtr1351, !dbg !145
  %cusan_isInvalidOrEpoch1378 = or i1 %cusan_isInvalidFinal1377, %cusan_isEpochInvalidOrPtr1362, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1378, label %cusan_warn1379, label %mem.cont1380, !dbg !145, !prof !18

mem.cont1380:                                     ; preds = %cusan_warn1379, %mem.cont1349
  %92 = load double, ptr %cusan_rawPtr1353, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %93 = getelementptr inbounds nuw double, ptr %cusan_newGEP145, i64 %56, !dbg !146
  %cusan_origPtrInt674 = ptrtoint ptr %cusan_newGEP145 to i64, !dbg !146
  %cusan_gepPtrInt675 = ptrtoint ptr %93 to i64, !dbg !146
  %cusan_isLocalShifted676 = lshr i64 %cusan_origPtrInt674, 48, !dbg !146
  %cusan_isLocal677 = and i64 %cusan_isLocalShifted676, 1, !dbg !146
  %cusan_dynOff678 = mul i64 %cusan_isLocal677, 8, !dbg !146
  %cusan_dynOff679 = add i64 %cusan_dynOff678, 41, !dbg !146
  %cusan_tagPart680 = lshr i64 %cusan_origPtrInt674, %cusan_dynOff679, !dbg !146
  %cusan_tag681 = and i64 %cusan_tagPart680, 63, !dbg !146
  %cusan_shiftBaseSize682 = add i64 %cusan_tag681, 3, !dbg !146
  %cusan_leastBits683 = xor i64 %cusan_origPtrInt674, %cusan_gepPtrInt675, !dbg !146
  %cusan_isInvalid684 = lshr i64 %cusan_leastBits683, %cusan_shiftBaseSize682, !dbg !146
  %cusan_isInvalidCmp685 = icmp ugt i64 %cusan_isInvalid684, 0, !dbg !146
  %cusan_isInvalidZExt686 = zext i1 %cusan_isInvalidCmp685 to i64, !dbg !146
  %cusan_isInvalidShifted687 = shl i64 %cusan_isInvalidZExt686, 63, !dbg !146
  %cusan_newGEPInt688 = or i64 %cusan_gepPtrInt675, %cusan_isInvalidShifted687, !dbg !146
  %cusan_newGEP689 = inttoptr i64 %cusan_newGEPInt688 to ptr, !dbg !146
  %cusan_ptrInt1381 = ptrtoint ptr %cusan_newGEP689 to i64, !dbg !146
  %cusan_isInvalidPtr1382 = icmp uge i64 %cusan_ptrInt1381, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1383 = and i64 %cusan_ptrInt1381, -1152640029630136321, !dbg !146
  %cusan_rawPtr1384 = inttoptr i64 %cusan_rawPtrInt1383 to ptr, !dbg !146
  %cusan_isLocalShifted1385 = lshr i64 %cusan_ptrInt1381, 48, !dbg !146
  %cusan_isLocal1386 = and i64 %cusan_isLocalShifted1385, 1, !dbg !146
  %cusan_dynOff1387 = mul i64 %cusan_isLocal1386, 8, !dbg !146
  %cusan_dynOff1388 = add i64 %cusan_dynOff1387, 41, !dbg !146
  %cusan_ptrEpoch1389 = lshr i64 %cusan_ptrInt1381, 54, !dbg !146
  %cusan_ptrEpochCast1390 = trunc i64 %cusan_ptrEpoch1389 to i8, !dbg !146
  %cusan_isEpochInvalid1391 = icmp ugt i8 %cusan_ptrEpochCast1390, %cusan_epochRem, !dbg !146
  %cusan_isLocali11392 = trunc i64 %cusan_isLocal1386 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1393 = and i1 %cusan_isEpochInvalid1391, %cusan_isLocali11392, !dbg !146
  %cusan_tagPart1394 = lshr i64 %cusan_ptrInt1381, %cusan_dynOff1388, !dbg !146
  %cusan_tag1395 = and i64 %cusan_tagPart1394, 63, !dbg !146
  %cusan_alignMask1396 = shl i64 8, %cusan_tag1395, !dbg !146
  %cusan_alignMask1397 = sub i64 %cusan_alignMask1396, 1, !dbg !146
  %cusan_alignMask1398 = xor i64 %cusan_alignMask1397, -1, !dbg !146
  %cusan_alignedPtrInt1399 = and i64 %cusan_rawPtrInt1383, %cusan_alignMask1398, !dbg !146
  %cusan_alignedPtr1400 = inttoptr i64 %cusan_alignedPtrInt1399 to ptr, !dbg !146
  %cusan_exactSize1401 = load i64, ptr %cusan_alignedPtr1400, align 8, !dbg !146
  %cusan_bound1402 = add i64 %cusan_rawPtrInt1383, 8, !dbg !146
  %cusan_sizeBound1403 = add i64 %cusan_alignedPtrInt1399, %cusan_exactSize1401, !dbg !146
  %cusan_isInvalid1404 = icmp ugt i64 %cusan_bound1402, %cusan_sizeBound1403, !dbg !146
  %cusan_accessOff1405 = sub i64 %cusan_rawPtrInt1383, %cusan_alignedPtrInt1399, !dbg !146
  %cusan_isInvalidLeft1406 = icmp slt i64 %cusan_accessOff1405, 8, !dbg !146
  %cusan_isInvalid1407 = or i1 %cusan_isInvalid1404, %cusan_isInvalidLeft1406, !dbg !146
  %cusan_isInvalidFinal1408 = or i1 %cusan_isInvalid1407, %cusan_isInvalidPtr1382, !dbg !146
  %cusan_isInvalidOrEpoch1409 = or i1 %cusan_isInvalidFinal1408, %cusan_isEpochInvalidOrPtr1393, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1409, label %cusan_warn1410, label %mem.cont1411, !dbg !146, !prof !18

mem.cont1411:                                     ; preds = %cusan_warn1410, %mem.cont1380
  %94 = load double, ptr %cusan_rawPtr1384, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %95 = fmul contract double %92, %94, !dbg !147
  %96 = fadd contract double %90, %95, !dbg !148
  %97 = getelementptr inbounds nuw double, ptr %cusan_newGEP161, i64 %53, !dbg !145
  %cusan_origPtrInt690 = ptrtoint ptr %cusan_newGEP161 to i64, !dbg !145
  %cusan_gepPtrInt691 = ptrtoint ptr %97 to i64, !dbg !145
  %cusan_isLocalShifted692 = lshr i64 %cusan_origPtrInt690, 48, !dbg !145
  %cusan_isLocal693 = and i64 %cusan_isLocalShifted692, 1, !dbg !145
  %cusan_dynOff694 = mul i64 %cusan_isLocal693, 8, !dbg !145
  %cusan_dynOff695 = add i64 %cusan_dynOff694, 41, !dbg !145
  %cusan_tagPart696 = lshr i64 %cusan_origPtrInt690, %cusan_dynOff695, !dbg !145
  %cusan_tag697 = and i64 %cusan_tagPart696, 63, !dbg !145
  %cusan_shiftBaseSize698 = add i64 %cusan_tag697, 3, !dbg !145
  %cusan_leastBits699 = xor i64 %cusan_origPtrInt690, %cusan_gepPtrInt691, !dbg !145
  %cusan_isInvalid700 = lshr i64 %cusan_leastBits699, %cusan_shiftBaseSize698, !dbg !145
  %cusan_isInvalidCmp701 = icmp ugt i64 %cusan_isInvalid700, 0, !dbg !145
  %cusan_isInvalidZExt702 = zext i1 %cusan_isInvalidCmp701 to i64, !dbg !145
  %cusan_isInvalidShifted703 = shl i64 %cusan_isInvalidZExt702, 63, !dbg !145
  %cusan_newGEPInt704 = or i64 %cusan_gepPtrInt691, %cusan_isInvalidShifted703, !dbg !145
  %cusan_newGEP705 = inttoptr i64 %cusan_newGEPInt704 to ptr, !dbg !145
  %cusan_ptrInt1412 = ptrtoint ptr %cusan_newGEP705 to i64, !dbg !145
  %cusan_isInvalidPtr1413 = icmp uge i64 %cusan_ptrInt1412, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1414 = and i64 %cusan_ptrInt1412, -1152640029630136321, !dbg !145
  %cusan_rawPtr1415 = inttoptr i64 %cusan_rawPtrInt1414 to ptr, !dbg !145
  %cusan_isLocalShifted1416 = lshr i64 %cusan_ptrInt1412, 48, !dbg !145
  %cusan_isLocal1417 = and i64 %cusan_isLocalShifted1416, 1, !dbg !145
  %cusan_dynOff1418 = mul i64 %cusan_isLocal1417, 8, !dbg !145
  %cusan_dynOff1419 = add i64 %cusan_dynOff1418, 41, !dbg !145
  %cusan_ptrEpoch1420 = lshr i64 %cusan_ptrInt1412, 54, !dbg !145
  %cusan_ptrEpochCast1421 = trunc i64 %cusan_ptrEpoch1420 to i8, !dbg !145
  %cusan_isEpochInvalid1422 = icmp ugt i8 %cusan_ptrEpochCast1421, %cusan_epochRem, !dbg !145
  %cusan_isLocali11423 = trunc i64 %cusan_isLocal1417 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1424 = and i1 %cusan_isEpochInvalid1422, %cusan_isLocali11423, !dbg !145
  %cusan_tagPart1425 = lshr i64 %cusan_ptrInt1412, %cusan_dynOff1419, !dbg !145
  %cusan_tag1426 = and i64 %cusan_tagPart1425, 63, !dbg !145
  %cusan_alignMask1427 = shl i64 8, %cusan_tag1426, !dbg !145
  %cusan_alignMask1428 = sub i64 %cusan_alignMask1427, 1, !dbg !145
  %cusan_alignMask1429 = xor i64 %cusan_alignMask1428, -1, !dbg !145
  %cusan_alignedPtrInt1430 = and i64 %cusan_rawPtrInt1414, %cusan_alignMask1429, !dbg !145
  %cusan_alignedPtr1431 = inttoptr i64 %cusan_alignedPtrInt1430 to ptr, !dbg !145
  %cusan_exactSize1432 = load i64, ptr %cusan_alignedPtr1431, align 8, !dbg !145
  %cusan_bound1433 = add i64 %cusan_rawPtrInt1414, 8, !dbg !145
  %cusan_sizeBound1434 = add i64 %cusan_alignedPtrInt1430, %cusan_exactSize1432, !dbg !145
  %cusan_isInvalid1435 = icmp ugt i64 %cusan_bound1433, %cusan_sizeBound1434, !dbg !145
  %cusan_accessOff1436 = sub i64 %cusan_rawPtrInt1414, %cusan_alignedPtrInt1430, !dbg !145
  %cusan_isInvalidLeft1437 = icmp slt i64 %cusan_accessOff1436, 8, !dbg !145
  %cusan_isInvalid1438 = or i1 %cusan_isInvalid1435, %cusan_isInvalidLeft1437, !dbg !145
  %cusan_isInvalidFinal1439 = or i1 %cusan_isInvalid1438, %cusan_isInvalidPtr1413, !dbg !145
  %cusan_isInvalidOrEpoch1440 = or i1 %cusan_isInvalidFinal1439, %cusan_isEpochInvalidOrPtr1424, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1440, label %cusan_warn1441, label %mem.cont1442, !dbg !145, !prof !18

mem.cont1442:                                     ; preds = %cusan_warn1441, %mem.cont1411
  %98 = load double, ptr %cusan_rawPtr1415, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %99 = getelementptr inbounds nuw double, ptr %cusan_newGEP177, i64 %56, !dbg !146
  %cusan_origPtrInt706 = ptrtoint ptr %cusan_newGEP177 to i64, !dbg !146
  %cusan_gepPtrInt707 = ptrtoint ptr %99 to i64, !dbg !146
  %cusan_isLocalShifted708 = lshr i64 %cusan_origPtrInt706, 48, !dbg !146
  %cusan_isLocal709 = and i64 %cusan_isLocalShifted708, 1, !dbg !146
  %cusan_dynOff710 = mul i64 %cusan_isLocal709, 8, !dbg !146
  %cusan_dynOff711 = add i64 %cusan_dynOff710, 41, !dbg !146
  %cusan_tagPart712 = lshr i64 %cusan_origPtrInt706, %cusan_dynOff711, !dbg !146
  %cusan_tag713 = and i64 %cusan_tagPart712, 63, !dbg !146
  %cusan_shiftBaseSize714 = add i64 %cusan_tag713, 3, !dbg !146
  %cusan_leastBits715 = xor i64 %cusan_origPtrInt706, %cusan_gepPtrInt707, !dbg !146
  %cusan_isInvalid716 = lshr i64 %cusan_leastBits715, %cusan_shiftBaseSize714, !dbg !146
  %cusan_isInvalidCmp717 = icmp ugt i64 %cusan_isInvalid716, 0, !dbg !146
  %cusan_isInvalidZExt718 = zext i1 %cusan_isInvalidCmp717 to i64, !dbg !146
  %cusan_isInvalidShifted719 = shl i64 %cusan_isInvalidZExt718, 63, !dbg !146
  %cusan_newGEPInt720 = or i64 %cusan_gepPtrInt707, %cusan_isInvalidShifted719, !dbg !146
  %cusan_newGEP721 = inttoptr i64 %cusan_newGEPInt720 to ptr, !dbg !146
  %cusan_ptrInt1443 = ptrtoint ptr %cusan_newGEP721 to i64, !dbg !146
  %cusan_isInvalidPtr1444 = icmp uge i64 %cusan_ptrInt1443, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1445 = and i64 %cusan_ptrInt1443, -1152640029630136321, !dbg !146
  %cusan_rawPtr1446 = inttoptr i64 %cusan_rawPtrInt1445 to ptr, !dbg !146
  %cusan_isLocalShifted1447 = lshr i64 %cusan_ptrInt1443, 48, !dbg !146
  %cusan_isLocal1448 = and i64 %cusan_isLocalShifted1447, 1, !dbg !146
  %cusan_dynOff1449 = mul i64 %cusan_isLocal1448, 8, !dbg !146
  %cusan_dynOff1450 = add i64 %cusan_dynOff1449, 41, !dbg !146
  %cusan_ptrEpoch1451 = lshr i64 %cusan_ptrInt1443, 54, !dbg !146
  %cusan_ptrEpochCast1452 = trunc i64 %cusan_ptrEpoch1451 to i8, !dbg !146
  %cusan_isEpochInvalid1453 = icmp ugt i8 %cusan_ptrEpochCast1452, %cusan_epochRem, !dbg !146
  %cusan_isLocali11454 = trunc i64 %cusan_isLocal1448 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1455 = and i1 %cusan_isEpochInvalid1453, %cusan_isLocali11454, !dbg !146
  %cusan_tagPart1456 = lshr i64 %cusan_ptrInt1443, %cusan_dynOff1450, !dbg !146
  %cusan_tag1457 = and i64 %cusan_tagPart1456, 63, !dbg !146
  %cusan_alignMask1458 = shl i64 8, %cusan_tag1457, !dbg !146
  %cusan_alignMask1459 = sub i64 %cusan_alignMask1458, 1, !dbg !146
  %cusan_alignMask1460 = xor i64 %cusan_alignMask1459, -1, !dbg !146
  %cusan_alignedPtrInt1461 = and i64 %cusan_rawPtrInt1445, %cusan_alignMask1460, !dbg !146
  %cusan_alignedPtr1462 = inttoptr i64 %cusan_alignedPtrInt1461 to ptr, !dbg !146
  %cusan_exactSize1463 = load i64, ptr %cusan_alignedPtr1462, align 8, !dbg !146
  %cusan_bound1464 = add i64 %cusan_rawPtrInt1445, 8, !dbg !146
  %cusan_sizeBound1465 = add i64 %cusan_alignedPtrInt1461, %cusan_exactSize1463, !dbg !146
  %cusan_isInvalid1466 = icmp ugt i64 %cusan_bound1464, %cusan_sizeBound1465, !dbg !146
  %cusan_accessOff1467 = sub i64 %cusan_rawPtrInt1445, %cusan_alignedPtrInt1461, !dbg !146
  %cusan_isInvalidLeft1468 = icmp slt i64 %cusan_accessOff1467, 8, !dbg !146
  %cusan_isInvalid1469 = or i1 %cusan_isInvalid1466, %cusan_isInvalidLeft1468, !dbg !146
  %cusan_isInvalidFinal1470 = or i1 %cusan_isInvalid1469, %cusan_isInvalidPtr1444, !dbg !146
  %cusan_isInvalidOrEpoch1471 = or i1 %cusan_isInvalidFinal1470, %cusan_isEpochInvalidOrPtr1455, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1471, label %cusan_warn1472, label %mem.cont1473, !dbg !146, !prof !18

mem.cont1473:                                     ; preds = %cusan_warn1472, %mem.cont1442
  %100 = load double, ptr %cusan_rawPtr1446, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %101 = fmul contract double %98, %100, !dbg !147
  %102 = fadd contract double %96, %101, !dbg !148
  %103 = getelementptr inbounds nuw double, ptr %cusan_newGEP417, i64 %53, !dbg !145
  %cusan_origPtrInt722 = ptrtoint ptr %cusan_newGEP417 to i64, !dbg !145
  %cusan_gepPtrInt723 = ptrtoint ptr %103 to i64, !dbg !145
  %cusan_isLocalShifted724 = lshr i64 %cusan_origPtrInt722, 48, !dbg !145
  %cusan_isLocal725 = and i64 %cusan_isLocalShifted724, 1, !dbg !145
  %cusan_dynOff726 = mul i64 %cusan_isLocal725, 8, !dbg !145
  %cusan_dynOff727 = add i64 %cusan_dynOff726, 41, !dbg !145
  %cusan_tagPart728 = lshr i64 %cusan_origPtrInt722, %cusan_dynOff727, !dbg !145
  %cusan_tag729 = and i64 %cusan_tagPart728, 63, !dbg !145
  %cusan_shiftBaseSize730 = add i64 %cusan_tag729, 3, !dbg !145
  %cusan_leastBits731 = xor i64 %cusan_origPtrInt722, %cusan_gepPtrInt723, !dbg !145
  %cusan_isInvalid732 = lshr i64 %cusan_leastBits731, %cusan_shiftBaseSize730, !dbg !145
  %cusan_isInvalidCmp733 = icmp ugt i64 %cusan_isInvalid732, 0, !dbg !145
  %cusan_isInvalidZExt734 = zext i1 %cusan_isInvalidCmp733 to i64, !dbg !145
  %cusan_isInvalidShifted735 = shl i64 %cusan_isInvalidZExt734, 63, !dbg !145
  %cusan_newGEPInt736 = or i64 %cusan_gepPtrInt723, %cusan_isInvalidShifted735, !dbg !145
  %cusan_newGEP737 = inttoptr i64 %cusan_newGEPInt736 to ptr, !dbg !145
  %cusan_ptrInt1474 = ptrtoint ptr %cusan_newGEP737 to i64, !dbg !145
  %cusan_isInvalidPtr1475 = icmp uge i64 %cusan_ptrInt1474, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1476 = and i64 %cusan_ptrInt1474, -1152640029630136321, !dbg !145
  %cusan_rawPtr1477 = inttoptr i64 %cusan_rawPtrInt1476 to ptr, !dbg !145
  %cusan_isLocalShifted1478 = lshr i64 %cusan_ptrInt1474, 48, !dbg !145
  %cusan_isLocal1479 = and i64 %cusan_isLocalShifted1478, 1, !dbg !145
  %cusan_dynOff1480 = mul i64 %cusan_isLocal1479, 8, !dbg !145
  %cusan_dynOff1481 = add i64 %cusan_dynOff1480, 41, !dbg !145
  %cusan_ptrEpoch1482 = lshr i64 %cusan_ptrInt1474, 54, !dbg !145
  %cusan_ptrEpochCast1483 = trunc i64 %cusan_ptrEpoch1482 to i8, !dbg !145
  %cusan_isEpochInvalid1484 = icmp ugt i8 %cusan_ptrEpochCast1483, %cusan_epochRem, !dbg !145
  %cusan_isLocali11485 = trunc i64 %cusan_isLocal1479 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1486 = and i1 %cusan_isEpochInvalid1484, %cusan_isLocali11485, !dbg !145
  %cusan_tagPart1487 = lshr i64 %cusan_ptrInt1474, %cusan_dynOff1481, !dbg !145
  %cusan_tag1488 = and i64 %cusan_tagPart1487, 63, !dbg !145
  %cusan_alignMask1489 = shl i64 8, %cusan_tag1488, !dbg !145
  %cusan_alignMask1490 = sub i64 %cusan_alignMask1489, 1, !dbg !145
  %cusan_alignMask1491 = xor i64 %cusan_alignMask1490, -1, !dbg !145
  %cusan_alignedPtrInt1492 = and i64 %cusan_rawPtrInt1476, %cusan_alignMask1491, !dbg !145
  %cusan_alignedPtr1493 = inttoptr i64 %cusan_alignedPtrInt1492 to ptr, !dbg !145
  %cusan_exactSize1494 = load i64, ptr %cusan_alignedPtr1493, align 8, !dbg !145
  %cusan_bound1495 = add i64 %cusan_rawPtrInt1476, 8, !dbg !145
  %cusan_sizeBound1496 = add i64 %cusan_alignedPtrInt1492, %cusan_exactSize1494, !dbg !145
  %cusan_isInvalid1497 = icmp ugt i64 %cusan_bound1495, %cusan_sizeBound1496, !dbg !145
  %cusan_accessOff1498 = sub i64 %cusan_rawPtrInt1476, %cusan_alignedPtrInt1492, !dbg !145
  %cusan_isInvalidLeft1499 = icmp slt i64 %cusan_accessOff1498, 8, !dbg !145
  %cusan_isInvalid1500 = or i1 %cusan_isInvalid1497, %cusan_isInvalidLeft1499, !dbg !145
  %cusan_isInvalidFinal1501 = or i1 %cusan_isInvalid1500, %cusan_isInvalidPtr1475, !dbg !145
  %cusan_isInvalidOrEpoch1502 = or i1 %cusan_isInvalidFinal1501, %cusan_isEpochInvalidOrPtr1486, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1502, label %cusan_warn1503, label %mem.cont1504, !dbg !145, !prof !18

mem.cont1504:                                     ; preds = %cusan_warn1503, %mem.cont1473
  %104 = load double, ptr %cusan_rawPtr1477, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %105 = getelementptr inbounds nuw double, ptr %cusan_newGEP433, i64 %56, !dbg !146
  %cusan_origPtrInt738 = ptrtoint ptr %cusan_newGEP433 to i64, !dbg !146
  %cusan_gepPtrInt739 = ptrtoint ptr %105 to i64, !dbg !146
  %cusan_isLocalShifted740 = lshr i64 %cusan_origPtrInt738, 48, !dbg !146
  %cusan_isLocal741 = and i64 %cusan_isLocalShifted740, 1, !dbg !146
  %cusan_dynOff742 = mul i64 %cusan_isLocal741, 8, !dbg !146
  %cusan_dynOff743 = add i64 %cusan_dynOff742, 41, !dbg !146
  %cusan_tagPart744 = lshr i64 %cusan_origPtrInt738, %cusan_dynOff743, !dbg !146
  %cusan_tag745 = and i64 %cusan_tagPart744, 63, !dbg !146
  %cusan_shiftBaseSize746 = add i64 %cusan_tag745, 3, !dbg !146
  %cusan_leastBits747 = xor i64 %cusan_origPtrInt738, %cusan_gepPtrInt739, !dbg !146
  %cusan_isInvalid748 = lshr i64 %cusan_leastBits747, %cusan_shiftBaseSize746, !dbg !146
  %cusan_isInvalidCmp749 = icmp ugt i64 %cusan_isInvalid748, 0, !dbg !146
  %cusan_isInvalidZExt750 = zext i1 %cusan_isInvalidCmp749 to i64, !dbg !146
  %cusan_isInvalidShifted751 = shl i64 %cusan_isInvalidZExt750, 63, !dbg !146
  %cusan_newGEPInt752 = or i64 %cusan_gepPtrInt739, %cusan_isInvalidShifted751, !dbg !146
  %cusan_newGEP753 = inttoptr i64 %cusan_newGEPInt752 to ptr, !dbg !146
  %cusan_ptrInt1505 = ptrtoint ptr %cusan_newGEP753 to i64, !dbg !146
  %cusan_isInvalidPtr1506 = icmp uge i64 %cusan_ptrInt1505, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1507 = and i64 %cusan_ptrInt1505, -1152640029630136321, !dbg !146
  %cusan_rawPtr1508 = inttoptr i64 %cusan_rawPtrInt1507 to ptr, !dbg !146
  %cusan_isLocalShifted1509 = lshr i64 %cusan_ptrInt1505, 48, !dbg !146
  %cusan_isLocal1510 = and i64 %cusan_isLocalShifted1509, 1, !dbg !146
  %cusan_dynOff1511 = mul i64 %cusan_isLocal1510, 8, !dbg !146
  %cusan_dynOff1512 = add i64 %cusan_dynOff1511, 41, !dbg !146
  %cusan_ptrEpoch1513 = lshr i64 %cusan_ptrInt1505, 54, !dbg !146
  %cusan_ptrEpochCast1514 = trunc i64 %cusan_ptrEpoch1513 to i8, !dbg !146
  %cusan_isEpochInvalid1515 = icmp ugt i8 %cusan_ptrEpochCast1514, %cusan_epochRem, !dbg !146
  %cusan_isLocali11516 = trunc i64 %cusan_isLocal1510 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1517 = and i1 %cusan_isEpochInvalid1515, %cusan_isLocali11516, !dbg !146
  %cusan_tagPart1518 = lshr i64 %cusan_ptrInt1505, %cusan_dynOff1512, !dbg !146
  %cusan_tag1519 = and i64 %cusan_tagPart1518, 63, !dbg !146
  %cusan_alignMask1520 = shl i64 8, %cusan_tag1519, !dbg !146
  %cusan_alignMask1521 = sub i64 %cusan_alignMask1520, 1, !dbg !146
  %cusan_alignMask1522 = xor i64 %cusan_alignMask1521, -1, !dbg !146
  %cusan_alignedPtrInt1523 = and i64 %cusan_rawPtrInt1507, %cusan_alignMask1522, !dbg !146
  %cusan_alignedPtr1524 = inttoptr i64 %cusan_alignedPtrInt1523 to ptr, !dbg !146
  %cusan_exactSize1525 = load i64, ptr %cusan_alignedPtr1524, align 8, !dbg !146
  %cusan_bound1526 = add i64 %cusan_rawPtrInt1507, 8, !dbg !146
  %cusan_sizeBound1527 = add i64 %cusan_alignedPtrInt1523, %cusan_exactSize1525, !dbg !146
  %cusan_isInvalid1528 = icmp ugt i64 %cusan_bound1526, %cusan_sizeBound1527, !dbg !146
  %cusan_accessOff1529 = sub i64 %cusan_rawPtrInt1507, %cusan_alignedPtrInt1523, !dbg !146
  %cusan_isInvalidLeft1530 = icmp slt i64 %cusan_accessOff1529, 8, !dbg !146
  %cusan_isInvalid1531 = or i1 %cusan_isInvalid1528, %cusan_isInvalidLeft1530, !dbg !146
  %cusan_isInvalidFinal1532 = or i1 %cusan_isInvalid1531, %cusan_isInvalidPtr1506, !dbg !146
  %cusan_isInvalidOrEpoch1533 = or i1 %cusan_isInvalidFinal1532, %cusan_isEpochInvalidOrPtr1517, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1533, label %cusan_warn1534, label %mem.cont1535, !dbg !146, !prof !18

mem.cont1535:                                     ; preds = %cusan_warn1534, %mem.cont1504
  %106 = load double, ptr %cusan_rawPtr1508, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %107 = fmul contract double %104, %106, !dbg !147
  %108 = fadd contract double %102, %107, !dbg !148
  %109 = getelementptr inbounds nuw double, ptr %cusan_newGEP193, i64 %53, !dbg !145
  %cusan_origPtrInt754 = ptrtoint ptr %cusan_newGEP193 to i64, !dbg !145
  %cusan_gepPtrInt755 = ptrtoint ptr %109 to i64, !dbg !145
  %cusan_isLocalShifted756 = lshr i64 %cusan_origPtrInt754, 48, !dbg !145
  %cusan_isLocal757 = and i64 %cusan_isLocalShifted756, 1, !dbg !145
  %cusan_dynOff758 = mul i64 %cusan_isLocal757, 8, !dbg !145
  %cusan_dynOff759 = add i64 %cusan_dynOff758, 41, !dbg !145
  %cusan_tagPart760 = lshr i64 %cusan_origPtrInt754, %cusan_dynOff759, !dbg !145
  %cusan_tag761 = and i64 %cusan_tagPart760, 63, !dbg !145
  %cusan_shiftBaseSize762 = add i64 %cusan_tag761, 3, !dbg !145
  %cusan_leastBits763 = xor i64 %cusan_origPtrInt754, %cusan_gepPtrInt755, !dbg !145
  %cusan_isInvalid764 = lshr i64 %cusan_leastBits763, %cusan_shiftBaseSize762, !dbg !145
  %cusan_isInvalidCmp765 = icmp ugt i64 %cusan_isInvalid764, 0, !dbg !145
  %cusan_isInvalidZExt766 = zext i1 %cusan_isInvalidCmp765 to i64, !dbg !145
  %cusan_isInvalidShifted767 = shl i64 %cusan_isInvalidZExt766, 63, !dbg !145
  %cusan_newGEPInt768 = or i64 %cusan_gepPtrInt755, %cusan_isInvalidShifted767, !dbg !145
  %cusan_newGEP769 = inttoptr i64 %cusan_newGEPInt768 to ptr, !dbg !145
  %cusan_ptrInt1536 = ptrtoint ptr %cusan_newGEP769 to i64, !dbg !145
  %cusan_isInvalidPtr1537 = icmp uge i64 %cusan_ptrInt1536, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1538 = and i64 %cusan_ptrInt1536, -1152640029630136321, !dbg !145
  %cusan_rawPtr1539 = inttoptr i64 %cusan_rawPtrInt1538 to ptr, !dbg !145
  %cusan_isLocalShifted1540 = lshr i64 %cusan_ptrInt1536, 48, !dbg !145
  %cusan_isLocal1541 = and i64 %cusan_isLocalShifted1540, 1, !dbg !145
  %cusan_dynOff1542 = mul i64 %cusan_isLocal1541, 8, !dbg !145
  %cusan_dynOff1543 = add i64 %cusan_dynOff1542, 41, !dbg !145
  %cusan_ptrEpoch1544 = lshr i64 %cusan_ptrInt1536, 54, !dbg !145
  %cusan_ptrEpochCast1545 = trunc i64 %cusan_ptrEpoch1544 to i8, !dbg !145
  %cusan_isEpochInvalid1546 = icmp ugt i8 %cusan_ptrEpochCast1545, %cusan_epochRem, !dbg !145
  %cusan_isLocali11547 = trunc i64 %cusan_isLocal1541 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1548 = and i1 %cusan_isEpochInvalid1546, %cusan_isLocali11547, !dbg !145
  %cusan_tagPart1549 = lshr i64 %cusan_ptrInt1536, %cusan_dynOff1543, !dbg !145
  %cusan_tag1550 = and i64 %cusan_tagPart1549, 63, !dbg !145
  %cusan_alignMask1551 = shl i64 8, %cusan_tag1550, !dbg !145
  %cusan_alignMask1552 = sub i64 %cusan_alignMask1551, 1, !dbg !145
  %cusan_alignMask1553 = xor i64 %cusan_alignMask1552, -1, !dbg !145
  %cusan_alignedPtrInt1554 = and i64 %cusan_rawPtrInt1538, %cusan_alignMask1553, !dbg !145
  %cusan_alignedPtr1555 = inttoptr i64 %cusan_alignedPtrInt1554 to ptr, !dbg !145
  %cusan_exactSize1556 = load i64, ptr %cusan_alignedPtr1555, align 8, !dbg !145
  %cusan_bound1557 = add i64 %cusan_rawPtrInt1538, 8, !dbg !145
  %cusan_sizeBound1558 = add i64 %cusan_alignedPtrInt1554, %cusan_exactSize1556, !dbg !145
  %cusan_isInvalid1559 = icmp ugt i64 %cusan_bound1557, %cusan_sizeBound1558, !dbg !145
  %cusan_accessOff1560 = sub i64 %cusan_rawPtrInt1538, %cusan_alignedPtrInt1554, !dbg !145
  %cusan_isInvalidLeft1561 = icmp slt i64 %cusan_accessOff1560, 8, !dbg !145
  %cusan_isInvalid1562 = or i1 %cusan_isInvalid1559, %cusan_isInvalidLeft1561, !dbg !145
  %cusan_isInvalidFinal1563 = or i1 %cusan_isInvalid1562, %cusan_isInvalidPtr1537, !dbg !145
  %cusan_isInvalidOrEpoch1564 = or i1 %cusan_isInvalidFinal1563, %cusan_isEpochInvalidOrPtr1548, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1564, label %cusan_warn1565, label %mem.cont1566, !dbg !145, !prof !18

mem.cont1566:                                     ; preds = %cusan_warn1565, %mem.cont1535
  %110 = load double, ptr %cusan_rawPtr1539, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %111 = getelementptr inbounds nuw double, ptr %cusan_newGEP209, i64 %56, !dbg !146
  %cusan_origPtrInt770 = ptrtoint ptr %cusan_newGEP209 to i64, !dbg !146
  %cusan_gepPtrInt771 = ptrtoint ptr %111 to i64, !dbg !146
  %cusan_isLocalShifted772 = lshr i64 %cusan_origPtrInt770, 48, !dbg !146
  %cusan_isLocal773 = and i64 %cusan_isLocalShifted772, 1, !dbg !146
  %cusan_dynOff774 = mul i64 %cusan_isLocal773, 8, !dbg !146
  %cusan_dynOff775 = add i64 %cusan_dynOff774, 41, !dbg !146
  %cusan_tagPart776 = lshr i64 %cusan_origPtrInt770, %cusan_dynOff775, !dbg !146
  %cusan_tag777 = and i64 %cusan_tagPart776, 63, !dbg !146
  %cusan_shiftBaseSize778 = add i64 %cusan_tag777, 3, !dbg !146
  %cusan_leastBits779 = xor i64 %cusan_origPtrInt770, %cusan_gepPtrInt771, !dbg !146
  %cusan_isInvalid780 = lshr i64 %cusan_leastBits779, %cusan_shiftBaseSize778, !dbg !146
  %cusan_isInvalidCmp781 = icmp ugt i64 %cusan_isInvalid780, 0, !dbg !146
  %cusan_isInvalidZExt782 = zext i1 %cusan_isInvalidCmp781 to i64, !dbg !146
  %cusan_isInvalidShifted783 = shl i64 %cusan_isInvalidZExt782, 63, !dbg !146
  %cusan_newGEPInt784 = or i64 %cusan_gepPtrInt771, %cusan_isInvalidShifted783, !dbg !146
  %cusan_newGEP785 = inttoptr i64 %cusan_newGEPInt784 to ptr, !dbg !146
  %cusan_ptrInt1567 = ptrtoint ptr %cusan_newGEP785 to i64, !dbg !146
  %cusan_isInvalidPtr1568 = icmp uge i64 %cusan_ptrInt1567, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1569 = and i64 %cusan_ptrInt1567, -1152640029630136321, !dbg !146
  %cusan_rawPtr1570 = inttoptr i64 %cusan_rawPtrInt1569 to ptr, !dbg !146
  %cusan_isLocalShifted1571 = lshr i64 %cusan_ptrInt1567, 48, !dbg !146
  %cusan_isLocal1572 = and i64 %cusan_isLocalShifted1571, 1, !dbg !146
  %cusan_dynOff1573 = mul i64 %cusan_isLocal1572, 8, !dbg !146
  %cusan_dynOff1574 = add i64 %cusan_dynOff1573, 41, !dbg !146
  %cusan_ptrEpoch1575 = lshr i64 %cusan_ptrInt1567, 54, !dbg !146
  %cusan_ptrEpochCast1576 = trunc i64 %cusan_ptrEpoch1575 to i8, !dbg !146
  %cusan_isEpochInvalid1577 = icmp ugt i8 %cusan_ptrEpochCast1576, %cusan_epochRem, !dbg !146
  %cusan_isLocali11578 = trunc i64 %cusan_isLocal1572 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1579 = and i1 %cusan_isEpochInvalid1577, %cusan_isLocali11578, !dbg !146
  %cusan_tagPart1580 = lshr i64 %cusan_ptrInt1567, %cusan_dynOff1574, !dbg !146
  %cusan_tag1581 = and i64 %cusan_tagPart1580, 63, !dbg !146
  %cusan_alignMask1582 = shl i64 8, %cusan_tag1581, !dbg !146
  %cusan_alignMask1583 = sub i64 %cusan_alignMask1582, 1, !dbg !146
  %cusan_alignMask1584 = xor i64 %cusan_alignMask1583, -1, !dbg !146
  %cusan_alignedPtrInt1585 = and i64 %cusan_rawPtrInt1569, %cusan_alignMask1584, !dbg !146
  %cusan_alignedPtr1586 = inttoptr i64 %cusan_alignedPtrInt1585 to ptr, !dbg !146
  %cusan_exactSize1587 = load i64, ptr %cusan_alignedPtr1586, align 8, !dbg !146
  %cusan_bound1588 = add i64 %cusan_rawPtrInt1569, 8, !dbg !146
  %cusan_sizeBound1589 = add i64 %cusan_alignedPtrInt1585, %cusan_exactSize1587, !dbg !146
  %cusan_isInvalid1590 = icmp ugt i64 %cusan_bound1588, %cusan_sizeBound1589, !dbg !146
  %cusan_accessOff1591 = sub i64 %cusan_rawPtrInt1569, %cusan_alignedPtrInt1585, !dbg !146
  %cusan_isInvalidLeft1592 = icmp slt i64 %cusan_accessOff1591, 8, !dbg !146
  %cusan_isInvalid1593 = or i1 %cusan_isInvalid1590, %cusan_isInvalidLeft1592, !dbg !146
  %cusan_isInvalidFinal1594 = or i1 %cusan_isInvalid1593, %cusan_isInvalidPtr1568, !dbg !146
  %cusan_isInvalidOrEpoch1595 = or i1 %cusan_isInvalidFinal1594, %cusan_isEpochInvalidOrPtr1579, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1595, label %cusan_warn1596, label %mem.cont1597, !dbg !146, !prof !18

mem.cont1597:                                     ; preds = %cusan_warn1596, %mem.cont1566
  %112 = load double, ptr %cusan_rawPtr1570, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %113 = fmul contract double %110, %112, !dbg !147
  %114 = fadd contract double %108, %113, !dbg !148
  %115 = getelementptr inbounds nuw double, ptr %cusan_newGEP225, i64 %53, !dbg !145
  %cusan_origPtrInt786 = ptrtoint ptr %cusan_newGEP225 to i64, !dbg !145
  %cusan_gepPtrInt787 = ptrtoint ptr %115 to i64, !dbg !145
  %cusan_isLocalShifted788 = lshr i64 %cusan_origPtrInt786, 48, !dbg !145
  %cusan_isLocal789 = and i64 %cusan_isLocalShifted788, 1, !dbg !145
  %cusan_dynOff790 = mul i64 %cusan_isLocal789, 8, !dbg !145
  %cusan_dynOff791 = add i64 %cusan_dynOff790, 41, !dbg !145
  %cusan_tagPart792 = lshr i64 %cusan_origPtrInt786, %cusan_dynOff791, !dbg !145
  %cusan_tag793 = and i64 %cusan_tagPart792, 63, !dbg !145
  %cusan_shiftBaseSize794 = add i64 %cusan_tag793, 3, !dbg !145
  %cusan_leastBits795 = xor i64 %cusan_origPtrInt786, %cusan_gepPtrInt787, !dbg !145
  %cusan_isInvalid796 = lshr i64 %cusan_leastBits795, %cusan_shiftBaseSize794, !dbg !145
  %cusan_isInvalidCmp797 = icmp ugt i64 %cusan_isInvalid796, 0, !dbg !145
  %cusan_isInvalidZExt798 = zext i1 %cusan_isInvalidCmp797 to i64, !dbg !145
  %cusan_isInvalidShifted799 = shl i64 %cusan_isInvalidZExt798, 63, !dbg !145
  %cusan_newGEPInt800 = or i64 %cusan_gepPtrInt787, %cusan_isInvalidShifted799, !dbg !145
  %cusan_newGEP801 = inttoptr i64 %cusan_newGEPInt800 to ptr, !dbg !145
  %cusan_ptrInt1598 = ptrtoint ptr %cusan_newGEP801 to i64, !dbg !145
  %cusan_isInvalidPtr1599 = icmp uge i64 %cusan_ptrInt1598, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1600 = and i64 %cusan_ptrInt1598, -1152640029630136321, !dbg !145
  %cusan_rawPtr1601 = inttoptr i64 %cusan_rawPtrInt1600 to ptr, !dbg !145
  %cusan_isLocalShifted1602 = lshr i64 %cusan_ptrInt1598, 48, !dbg !145
  %cusan_isLocal1603 = and i64 %cusan_isLocalShifted1602, 1, !dbg !145
  %cusan_dynOff1604 = mul i64 %cusan_isLocal1603, 8, !dbg !145
  %cusan_dynOff1605 = add i64 %cusan_dynOff1604, 41, !dbg !145
  %cusan_ptrEpoch1606 = lshr i64 %cusan_ptrInt1598, 54, !dbg !145
  %cusan_ptrEpochCast1607 = trunc i64 %cusan_ptrEpoch1606 to i8, !dbg !145
  %cusan_isEpochInvalid1608 = icmp ugt i8 %cusan_ptrEpochCast1607, %cusan_epochRem, !dbg !145
  %cusan_isLocali11609 = trunc i64 %cusan_isLocal1603 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1610 = and i1 %cusan_isEpochInvalid1608, %cusan_isLocali11609, !dbg !145
  %cusan_tagPart1611 = lshr i64 %cusan_ptrInt1598, %cusan_dynOff1605, !dbg !145
  %cusan_tag1612 = and i64 %cusan_tagPart1611, 63, !dbg !145
  %cusan_alignMask1613 = shl i64 8, %cusan_tag1612, !dbg !145
  %cusan_alignMask1614 = sub i64 %cusan_alignMask1613, 1, !dbg !145
  %cusan_alignMask1615 = xor i64 %cusan_alignMask1614, -1, !dbg !145
  %cusan_alignedPtrInt1616 = and i64 %cusan_rawPtrInt1600, %cusan_alignMask1615, !dbg !145
  %cusan_alignedPtr1617 = inttoptr i64 %cusan_alignedPtrInt1616 to ptr, !dbg !145
  %cusan_exactSize1618 = load i64, ptr %cusan_alignedPtr1617, align 8, !dbg !145
  %cusan_bound1619 = add i64 %cusan_rawPtrInt1600, 8, !dbg !145
  %cusan_sizeBound1620 = add i64 %cusan_alignedPtrInt1616, %cusan_exactSize1618, !dbg !145
  %cusan_isInvalid1621 = icmp ugt i64 %cusan_bound1619, %cusan_sizeBound1620, !dbg !145
  %cusan_accessOff1622 = sub i64 %cusan_rawPtrInt1600, %cusan_alignedPtrInt1616, !dbg !145
  %cusan_isInvalidLeft1623 = icmp slt i64 %cusan_accessOff1622, 8, !dbg !145
  %cusan_isInvalid1624 = or i1 %cusan_isInvalid1621, %cusan_isInvalidLeft1623, !dbg !145
  %cusan_isInvalidFinal1625 = or i1 %cusan_isInvalid1624, %cusan_isInvalidPtr1599, !dbg !145
  %cusan_isInvalidOrEpoch1626 = or i1 %cusan_isInvalidFinal1625, %cusan_isEpochInvalidOrPtr1610, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1626, label %cusan_warn1627, label %mem.cont1628, !dbg !145, !prof !18

mem.cont1628:                                     ; preds = %cusan_warn1627, %mem.cont1597
  %116 = load double, ptr %cusan_rawPtr1601, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %117 = getelementptr inbounds nuw double, ptr %cusan_newGEP241, i64 %56, !dbg !146
  %cusan_origPtrInt802 = ptrtoint ptr %cusan_newGEP241 to i64, !dbg !146
  %cusan_gepPtrInt803 = ptrtoint ptr %117 to i64, !dbg !146
  %cusan_isLocalShifted804 = lshr i64 %cusan_origPtrInt802, 48, !dbg !146
  %cusan_isLocal805 = and i64 %cusan_isLocalShifted804, 1, !dbg !146
  %cusan_dynOff806 = mul i64 %cusan_isLocal805, 8, !dbg !146
  %cusan_dynOff807 = add i64 %cusan_dynOff806, 41, !dbg !146
  %cusan_tagPart808 = lshr i64 %cusan_origPtrInt802, %cusan_dynOff807, !dbg !146
  %cusan_tag809 = and i64 %cusan_tagPart808, 63, !dbg !146
  %cusan_shiftBaseSize810 = add i64 %cusan_tag809, 3, !dbg !146
  %cusan_leastBits811 = xor i64 %cusan_origPtrInt802, %cusan_gepPtrInt803, !dbg !146
  %cusan_isInvalid812 = lshr i64 %cusan_leastBits811, %cusan_shiftBaseSize810, !dbg !146
  %cusan_isInvalidCmp813 = icmp ugt i64 %cusan_isInvalid812, 0, !dbg !146
  %cusan_isInvalidZExt814 = zext i1 %cusan_isInvalidCmp813 to i64, !dbg !146
  %cusan_isInvalidShifted815 = shl i64 %cusan_isInvalidZExt814, 63, !dbg !146
  %cusan_newGEPInt816 = or i64 %cusan_gepPtrInt803, %cusan_isInvalidShifted815, !dbg !146
  %cusan_newGEP817 = inttoptr i64 %cusan_newGEPInt816 to ptr, !dbg !146
  %cusan_ptrInt1629 = ptrtoint ptr %cusan_newGEP817 to i64, !dbg !146
  %cusan_isInvalidPtr1630 = icmp uge i64 %cusan_ptrInt1629, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1631 = and i64 %cusan_ptrInt1629, -1152640029630136321, !dbg !146
  %cusan_rawPtr1632 = inttoptr i64 %cusan_rawPtrInt1631 to ptr, !dbg !146
  %cusan_isLocalShifted1633 = lshr i64 %cusan_ptrInt1629, 48, !dbg !146
  %cusan_isLocal1634 = and i64 %cusan_isLocalShifted1633, 1, !dbg !146
  %cusan_dynOff1635 = mul i64 %cusan_isLocal1634, 8, !dbg !146
  %cusan_dynOff1636 = add i64 %cusan_dynOff1635, 41, !dbg !146
  %cusan_ptrEpoch1637 = lshr i64 %cusan_ptrInt1629, 54, !dbg !146
  %cusan_ptrEpochCast1638 = trunc i64 %cusan_ptrEpoch1637 to i8, !dbg !146
  %cusan_isEpochInvalid1639 = icmp ugt i8 %cusan_ptrEpochCast1638, %cusan_epochRem, !dbg !146
  %cusan_isLocali11640 = trunc i64 %cusan_isLocal1634 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1641 = and i1 %cusan_isEpochInvalid1639, %cusan_isLocali11640, !dbg !146
  %cusan_tagPart1642 = lshr i64 %cusan_ptrInt1629, %cusan_dynOff1636, !dbg !146
  %cusan_tag1643 = and i64 %cusan_tagPart1642, 63, !dbg !146
  %cusan_alignMask1644 = shl i64 8, %cusan_tag1643, !dbg !146
  %cusan_alignMask1645 = sub i64 %cusan_alignMask1644, 1, !dbg !146
  %cusan_alignMask1646 = xor i64 %cusan_alignMask1645, -1, !dbg !146
  %cusan_alignedPtrInt1647 = and i64 %cusan_rawPtrInt1631, %cusan_alignMask1646, !dbg !146
  %cusan_alignedPtr1648 = inttoptr i64 %cusan_alignedPtrInt1647 to ptr, !dbg !146
  %cusan_exactSize1649 = load i64, ptr %cusan_alignedPtr1648, align 8, !dbg !146
  %cusan_bound1650 = add i64 %cusan_rawPtrInt1631, 8, !dbg !146
  %cusan_sizeBound1651 = add i64 %cusan_alignedPtrInt1647, %cusan_exactSize1649, !dbg !146
  %cusan_isInvalid1652 = icmp ugt i64 %cusan_bound1650, %cusan_sizeBound1651, !dbg !146
  %cusan_accessOff1653 = sub i64 %cusan_rawPtrInt1631, %cusan_alignedPtrInt1647, !dbg !146
  %cusan_isInvalidLeft1654 = icmp slt i64 %cusan_accessOff1653, 8, !dbg !146
  %cusan_isInvalid1655 = or i1 %cusan_isInvalid1652, %cusan_isInvalidLeft1654, !dbg !146
  %cusan_isInvalidFinal1656 = or i1 %cusan_isInvalid1655, %cusan_isInvalidPtr1630, !dbg !146
  %cusan_isInvalidOrEpoch1657 = or i1 %cusan_isInvalidFinal1656, %cusan_isEpochInvalidOrPtr1641, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1657, label %cusan_warn1658, label %mem.cont1659, !dbg !146, !prof !18

mem.cont1659:                                     ; preds = %cusan_warn1658, %mem.cont1628
  %118 = load double, ptr %cusan_rawPtr1632, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %119 = fmul contract double %116, %118, !dbg !147
  %120 = fadd contract double %114, %119, !dbg !148
  %121 = getelementptr inbounds nuw double, ptr %cusan_newGEP257, i64 %53, !dbg !145
  %cusan_origPtrInt818 = ptrtoint ptr %cusan_newGEP257 to i64, !dbg !145
  %cusan_gepPtrInt819 = ptrtoint ptr %121 to i64, !dbg !145
  %cusan_isLocalShifted820 = lshr i64 %cusan_origPtrInt818, 48, !dbg !145
  %cusan_isLocal821 = and i64 %cusan_isLocalShifted820, 1, !dbg !145
  %cusan_dynOff822 = mul i64 %cusan_isLocal821, 8, !dbg !145
  %cusan_dynOff823 = add i64 %cusan_dynOff822, 41, !dbg !145
  %cusan_tagPart824 = lshr i64 %cusan_origPtrInt818, %cusan_dynOff823, !dbg !145
  %cusan_tag825 = and i64 %cusan_tagPart824, 63, !dbg !145
  %cusan_shiftBaseSize826 = add i64 %cusan_tag825, 3, !dbg !145
  %cusan_leastBits827 = xor i64 %cusan_origPtrInt818, %cusan_gepPtrInt819, !dbg !145
  %cusan_isInvalid828 = lshr i64 %cusan_leastBits827, %cusan_shiftBaseSize826, !dbg !145
  %cusan_isInvalidCmp829 = icmp ugt i64 %cusan_isInvalid828, 0, !dbg !145
  %cusan_isInvalidZExt830 = zext i1 %cusan_isInvalidCmp829 to i64, !dbg !145
  %cusan_isInvalidShifted831 = shl i64 %cusan_isInvalidZExt830, 63, !dbg !145
  %cusan_newGEPInt832 = or i64 %cusan_gepPtrInt819, %cusan_isInvalidShifted831, !dbg !145
  %cusan_newGEP833 = inttoptr i64 %cusan_newGEPInt832 to ptr, !dbg !145
  %cusan_ptrInt1660 = ptrtoint ptr %cusan_newGEP833 to i64, !dbg !145
  %cusan_isInvalidPtr1661 = icmp uge i64 %cusan_ptrInt1660, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1662 = and i64 %cusan_ptrInt1660, -1152640029630136321, !dbg !145
  %cusan_rawPtr1663 = inttoptr i64 %cusan_rawPtrInt1662 to ptr, !dbg !145
  %cusan_isLocalShifted1664 = lshr i64 %cusan_ptrInt1660, 48, !dbg !145
  %cusan_isLocal1665 = and i64 %cusan_isLocalShifted1664, 1, !dbg !145
  %cusan_dynOff1666 = mul i64 %cusan_isLocal1665, 8, !dbg !145
  %cusan_dynOff1667 = add i64 %cusan_dynOff1666, 41, !dbg !145
  %cusan_ptrEpoch1668 = lshr i64 %cusan_ptrInt1660, 54, !dbg !145
  %cusan_ptrEpochCast1669 = trunc i64 %cusan_ptrEpoch1668 to i8, !dbg !145
  %cusan_isEpochInvalid1670 = icmp ugt i8 %cusan_ptrEpochCast1669, %cusan_epochRem, !dbg !145
  %cusan_isLocali11671 = trunc i64 %cusan_isLocal1665 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1672 = and i1 %cusan_isEpochInvalid1670, %cusan_isLocali11671, !dbg !145
  %cusan_tagPart1673 = lshr i64 %cusan_ptrInt1660, %cusan_dynOff1667, !dbg !145
  %cusan_tag1674 = and i64 %cusan_tagPart1673, 63, !dbg !145
  %cusan_alignMask1675 = shl i64 8, %cusan_tag1674, !dbg !145
  %cusan_alignMask1676 = sub i64 %cusan_alignMask1675, 1, !dbg !145
  %cusan_alignMask1677 = xor i64 %cusan_alignMask1676, -1, !dbg !145
  %cusan_alignedPtrInt1678 = and i64 %cusan_rawPtrInt1662, %cusan_alignMask1677, !dbg !145
  %cusan_alignedPtr1679 = inttoptr i64 %cusan_alignedPtrInt1678 to ptr, !dbg !145
  %cusan_exactSize1680 = load i64, ptr %cusan_alignedPtr1679, align 8, !dbg !145
  %cusan_bound1681 = add i64 %cusan_rawPtrInt1662, 8, !dbg !145
  %cusan_sizeBound1682 = add i64 %cusan_alignedPtrInt1678, %cusan_exactSize1680, !dbg !145
  %cusan_isInvalid1683 = icmp ugt i64 %cusan_bound1681, %cusan_sizeBound1682, !dbg !145
  %cusan_accessOff1684 = sub i64 %cusan_rawPtrInt1662, %cusan_alignedPtrInt1678, !dbg !145
  %cusan_isInvalidLeft1685 = icmp slt i64 %cusan_accessOff1684, 8, !dbg !145
  %cusan_isInvalid1686 = or i1 %cusan_isInvalid1683, %cusan_isInvalidLeft1685, !dbg !145
  %cusan_isInvalidFinal1687 = or i1 %cusan_isInvalid1686, %cusan_isInvalidPtr1661, !dbg !145
  %cusan_isInvalidOrEpoch1688 = or i1 %cusan_isInvalidFinal1687, %cusan_isEpochInvalidOrPtr1672, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1688, label %cusan_warn1689, label %mem.cont1690, !dbg !145, !prof !18

mem.cont1690:                                     ; preds = %cusan_warn1689, %mem.cont1659
  %122 = load double, ptr %cusan_rawPtr1663, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %123 = getelementptr inbounds nuw double, ptr %cusan_newGEP273, i64 %56, !dbg !146
  %cusan_origPtrInt834 = ptrtoint ptr %cusan_newGEP273 to i64, !dbg !146
  %cusan_gepPtrInt835 = ptrtoint ptr %123 to i64, !dbg !146
  %cusan_isLocalShifted836 = lshr i64 %cusan_origPtrInt834, 48, !dbg !146
  %cusan_isLocal837 = and i64 %cusan_isLocalShifted836, 1, !dbg !146
  %cusan_dynOff838 = mul i64 %cusan_isLocal837, 8, !dbg !146
  %cusan_dynOff839 = add i64 %cusan_dynOff838, 41, !dbg !146
  %cusan_tagPart840 = lshr i64 %cusan_origPtrInt834, %cusan_dynOff839, !dbg !146
  %cusan_tag841 = and i64 %cusan_tagPart840, 63, !dbg !146
  %cusan_shiftBaseSize842 = add i64 %cusan_tag841, 3, !dbg !146
  %cusan_leastBits843 = xor i64 %cusan_origPtrInt834, %cusan_gepPtrInt835, !dbg !146
  %cusan_isInvalid844 = lshr i64 %cusan_leastBits843, %cusan_shiftBaseSize842, !dbg !146
  %cusan_isInvalidCmp845 = icmp ugt i64 %cusan_isInvalid844, 0, !dbg !146
  %cusan_isInvalidZExt846 = zext i1 %cusan_isInvalidCmp845 to i64, !dbg !146
  %cusan_isInvalidShifted847 = shl i64 %cusan_isInvalidZExt846, 63, !dbg !146
  %cusan_newGEPInt848 = or i64 %cusan_gepPtrInt835, %cusan_isInvalidShifted847, !dbg !146
  %cusan_newGEP849 = inttoptr i64 %cusan_newGEPInt848 to ptr, !dbg !146
  %cusan_ptrInt1691 = ptrtoint ptr %cusan_newGEP849 to i64, !dbg !146
  %cusan_isInvalidPtr1692 = icmp uge i64 %cusan_ptrInt1691, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1693 = and i64 %cusan_ptrInt1691, -1152640029630136321, !dbg !146
  %cusan_rawPtr1694 = inttoptr i64 %cusan_rawPtrInt1693 to ptr, !dbg !146
  %cusan_isLocalShifted1695 = lshr i64 %cusan_ptrInt1691, 48, !dbg !146
  %cusan_isLocal1696 = and i64 %cusan_isLocalShifted1695, 1, !dbg !146
  %cusan_dynOff1697 = mul i64 %cusan_isLocal1696, 8, !dbg !146
  %cusan_dynOff1698 = add i64 %cusan_dynOff1697, 41, !dbg !146
  %cusan_ptrEpoch1699 = lshr i64 %cusan_ptrInt1691, 54, !dbg !146
  %cusan_ptrEpochCast1700 = trunc i64 %cusan_ptrEpoch1699 to i8, !dbg !146
  %cusan_isEpochInvalid1701 = icmp ugt i8 %cusan_ptrEpochCast1700, %cusan_epochRem, !dbg !146
  %cusan_isLocali11702 = trunc i64 %cusan_isLocal1696 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1703 = and i1 %cusan_isEpochInvalid1701, %cusan_isLocali11702, !dbg !146
  %cusan_tagPart1704 = lshr i64 %cusan_ptrInt1691, %cusan_dynOff1698, !dbg !146
  %cusan_tag1705 = and i64 %cusan_tagPart1704, 63, !dbg !146
  %cusan_alignMask1706 = shl i64 8, %cusan_tag1705, !dbg !146
  %cusan_alignMask1707 = sub i64 %cusan_alignMask1706, 1, !dbg !146
  %cusan_alignMask1708 = xor i64 %cusan_alignMask1707, -1, !dbg !146
  %cusan_alignedPtrInt1709 = and i64 %cusan_rawPtrInt1693, %cusan_alignMask1708, !dbg !146
  %cusan_alignedPtr1710 = inttoptr i64 %cusan_alignedPtrInt1709 to ptr, !dbg !146
  %cusan_exactSize1711 = load i64, ptr %cusan_alignedPtr1710, align 8, !dbg !146
  %cusan_bound1712 = add i64 %cusan_rawPtrInt1693, 8, !dbg !146
  %cusan_sizeBound1713 = add i64 %cusan_alignedPtrInt1709, %cusan_exactSize1711, !dbg !146
  %cusan_isInvalid1714 = icmp ugt i64 %cusan_bound1712, %cusan_sizeBound1713, !dbg !146
  %cusan_accessOff1715 = sub i64 %cusan_rawPtrInt1693, %cusan_alignedPtrInt1709, !dbg !146
  %cusan_isInvalidLeft1716 = icmp slt i64 %cusan_accessOff1715, 8, !dbg !146
  %cusan_isInvalid1717 = or i1 %cusan_isInvalid1714, %cusan_isInvalidLeft1716, !dbg !146
  %cusan_isInvalidFinal1718 = or i1 %cusan_isInvalid1717, %cusan_isInvalidPtr1692, !dbg !146
  %cusan_isInvalidOrEpoch1719 = or i1 %cusan_isInvalidFinal1718, %cusan_isEpochInvalidOrPtr1703, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1719, label %cusan_warn1720, label %mem.cont1721, !dbg !146, !prof !18

mem.cont1721:                                     ; preds = %cusan_warn1720, %mem.cont1690
  %124 = load double, ptr %cusan_rawPtr1694, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %125 = fmul contract double %122, %124, !dbg !147
  %126 = fadd contract double %120, %125, !dbg !148
  %127 = getelementptr inbounds nuw double, ptr %cusan_newGEP449, i64 %53, !dbg !145
  %cusan_origPtrInt850 = ptrtoint ptr %cusan_newGEP449 to i64, !dbg !145
  %cusan_gepPtrInt851 = ptrtoint ptr %127 to i64, !dbg !145
  %cusan_isLocalShifted852 = lshr i64 %cusan_origPtrInt850, 48, !dbg !145
  %cusan_isLocal853 = and i64 %cusan_isLocalShifted852, 1, !dbg !145
  %cusan_dynOff854 = mul i64 %cusan_isLocal853, 8, !dbg !145
  %cusan_dynOff855 = add i64 %cusan_dynOff854, 41, !dbg !145
  %cusan_tagPart856 = lshr i64 %cusan_origPtrInt850, %cusan_dynOff855, !dbg !145
  %cusan_tag857 = and i64 %cusan_tagPart856, 63, !dbg !145
  %cusan_shiftBaseSize858 = add i64 %cusan_tag857, 3, !dbg !145
  %cusan_leastBits859 = xor i64 %cusan_origPtrInt850, %cusan_gepPtrInt851, !dbg !145
  %cusan_isInvalid860 = lshr i64 %cusan_leastBits859, %cusan_shiftBaseSize858, !dbg !145
  %cusan_isInvalidCmp861 = icmp ugt i64 %cusan_isInvalid860, 0, !dbg !145
  %cusan_isInvalidZExt862 = zext i1 %cusan_isInvalidCmp861 to i64, !dbg !145
  %cusan_isInvalidShifted863 = shl i64 %cusan_isInvalidZExt862, 63, !dbg !145
  %cusan_newGEPInt864 = or i64 %cusan_gepPtrInt851, %cusan_isInvalidShifted863, !dbg !145
  %cusan_newGEP865 = inttoptr i64 %cusan_newGEPInt864 to ptr, !dbg !145
  %cusan_ptrInt1722 = ptrtoint ptr %cusan_newGEP865 to i64, !dbg !145
  %cusan_isInvalidPtr1723 = icmp uge i64 %cusan_ptrInt1722, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1724 = and i64 %cusan_ptrInt1722, -1152640029630136321, !dbg !145
  %cusan_rawPtr1725 = inttoptr i64 %cusan_rawPtrInt1724 to ptr, !dbg !145
  %cusan_isLocalShifted1726 = lshr i64 %cusan_ptrInt1722, 48, !dbg !145
  %cusan_isLocal1727 = and i64 %cusan_isLocalShifted1726, 1, !dbg !145
  %cusan_dynOff1728 = mul i64 %cusan_isLocal1727, 8, !dbg !145
  %cusan_dynOff1729 = add i64 %cusan_dynOff1728, 41, !dbg !145
  %cusan_ptrEpoch1730 = lshr i64 %cusan_ptrInt1722, 54, !dbg !145
  %cusan_ptrEpochCast1731 = trunc i64 %cusan_ptrEpoch1730 to i8, !dbg !145
  %cusan_isEpochInvalid1732 = icmp ugt i8 %cusan_ptrEpochCast1731, %cusan_epochRem, !dbg !145
  %cusan_isLocali11733 = trunc i64 %cusan_isLocal1727 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1734 = and i1 %cusan_isEpochInvalid1732, %cusan_isLocali11733, !dbg !145
  %cusan_tagPart1735 = lshr i64 %cusan_ptrInt1722, %cusan_dynOff1729, !dbg !145
  %cusan_tag1736 = and i64 %cusan_tagPart1735, 63, !dbg !145
  %cusan_alignMask1737 = shl i64 8, %cusan_tag1736, !dbg !145
  %cusan_alignMask1738 = sub i64 %cusan_alignMask1737, 1, !dbg !145
  %cusan_alignMask1739 = xor i64 %cusan_alignMask1738, -1, !dbg !145
  %cusan_alignedPtrInt1740 = and i64 %cusan_rawPtrInt1724, %cusan_alignMask1739, !dbg !145
  %cusan_alignedPtr1741 = inttoptr i64 %cusan_alignedPtrInt1740 to ptr, !dbg !145
  %cusan_exactSize1742 = load i64, ptr %cusan_alignedPtr1741, align 8, !dbg !145
  %cusan_bound1743 = add i64 %cusan_rawPtrInt1724, 8, !dbg !145
  %cusan_sizeBound1744 = add i64 %cusan_alignedPtrInt1740, %cusan_exactSize1742, !dbg !145
  %cusan_isInvalid1745 = icmp ugt i64 %cusan_bound1743, %cusan_sizeBound1744, !dbg !145
  %cusan_accessOff1746 = sub i64 %cusan_rawPtrInt1724, %cusan_alignedPtrInt1740, !dbg !145
  %cusan_isInvalidLeft1747 = icmp slt i64 %cusan_accessOff1746, 8, !dbg !145
  %cusan_isInvalid1748 = or i1 %cusan_isInvalid1745, %cusan_isInvalidLeft1747, !dbg !145
  %cusan_isInvalidFinal1749 = or i1 %cusan_isInvalid1748, %cusan_isInvalidPtr1723, !dbg !145
  %cusan_isInvalidOrEpoch1750 = or i1 %cusan_isInvalidFinal1749, %cusan_isEpochInvalidOrPtr1734, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1750, label %cusan_warn1751, label %mem.cont1752, !dbg !145, !prof !18

mem.cont1752:                                     ; preds = %cusan_warn1751, %mem.cont1721
  %128 = load double, ptr %cusan_rawPtr1725, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %129 = getelementptr inbounds nuw double, ptr %cusan_newGEP465, i64 %56, !dbg !146
  %cusan_origPtrInt866 = ptrtoint ptr %cusan_newGEP465 to i64, !dbg !146
  %cusan_gepPtrInt867 = ptrtoint ptr %129 to i64, !dbg !146
  %cusan_isLocalShifted868 = lshr i64 %cusan_origPtrInt866, 48, !dbg !146
  %cusan_isLocal869 = and i64 %cusan_isLocalShifted868, 1, !dbg !146
  %cusan_dynOff870 = mul i64 %cusan_isLocal869, 8, !dbg !146
  %cusan_dynOff871 = add i64 %cusan_dynOff870, 41, !dbg !146
  %cusan_tagPart872 = lshr i64 %cusan_origPtrInt866, %cusan_dynOff871, !dbg !146
  %cusan_tag873 = and i64 %cusan_tagPart872, 63, !dbg !146
  %cusan_shiftBaseSize874 = add i64 %cusan_tag873, 3, !dbg !146
  %cusan_leastBits875 = xor i64 %cusan_origPtrInt866, %cusan_gepPtrInt867, !dbg !146
  %cusan_isInvalid876 = lshr i64 %cusan_leastBits875, %cusan_shiftBaseSize874, !dbg !146
  %cusan_isInvalidCmp877 = icmp ugt i64 %cusan_isInvalid876, 0, !dbg !146
  %cusan_isInvalidZExt878 = zext i1 %cusan_isInvalidCmp877 to i64, !dbg !146
  %cusan_isInvalidShifted879 = shl i64 %cusan_isInvalidZExt878, 63, !dbg !146
  %cusan_newGEPInt880 = or i64 %cusan_gepPtrInt867, %cusan_isInvalidShifted879, !dbg !146
  %cusan_newGEP881 = inttoptr i64 %cusan_newGEPInt880 to ptr, !dbg !146
  %cusan_ptrInt1753 = ptrtoint ptr %cusan_newGEP881 to i64, !dbg !146
  %cusan_isInvalidPtr1754 = icmp uge i64 %cusan_ptrInt1753, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1755 = and i64 %cusan_ptrInt1753, -1152640029630136321, !dbg !146
  %cusan_rawPtr1756 = inttoptr i64 %cusan_rawPtrInt1755 to ptr, !dbg !146
  %cusan_isLocalShifted1757 = lshr i64 %cusan_ptrInt1753, 48, !dbg !146
  %cusan_isLocal1758 = and i64 %cusan_isLocalShifted1757, 1, !dbg !146
  %cusan_dynOff1759 = mul i64 %cusan_isLocal1758, 8, !dbg !146
  %cusan_dynOff1760 = add i64 %cusan_dynOff1759, 41, !dbg !146
  %cusan_ptrEpoch1761 = lshr i64 %cusan_ptrInt1753, 54, !dbg !146
  %cusan_ptrEpochCast1762 = trunc i64 %cusan_ptrEpoch1761 to i8, !dbg !146
  %cusan_isEpochInvalid1763 = icmp ugt i8 %cusan_ptrEpochCast1762, %cusan_epochRem, !dbg !146
  %cusan_isLocali11764 = trunc i64 %cusan_isLocal1758 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1765 = and i1 %cusan_isEpochInvalid1763, %cusan_isLocali11764, !dbg !146
  %cusan_tagPart1766 = lshr i64 %cusan_ptrInt1753, %cusan_dynOff1760, !dbg !146
  %cusan_tag1767 = and i64 %cusan_tagPart1766, 63, !dbg !146
  %cusan_alignMask1768 = shl i64 8, %cusan_tag1767, !dbg !146
  %cusan_alignMask1769 = sub i64 %cusan_alignMask1768, 1, !dbg !146
  %cusan_alignMask1770 = xor i64 %cusan_alignMask1769, -1, !dbg !146
  %cusan_alignedPtrInt1771 = and i64 %cusan_rawPtrInt1755, %cusan_alignMask1770, !dbg !146
  %cusan_alignedPtr1772 = inttoptr i64 %cusan_alignedPtrInt1771 to ptr, !dbg !146
  %cusan_exactSize1773 = load i64, ptr %cusan_alignedPtr1772, align 8, !dbg !146
  %cusan_bound1774 = add i64 %cusan_rawPtrInt1755, 8, !dbg !146
  %cusan_sizeBound1775 = add i64 %cusan_alignedPtrInt1771, %cusan_exactSize1773, !dbg !146
  %cusan_isInvalid1776 = icmp ugt i64 %cusan_bound1774, %cusan_sizeBound1775, !dbg !146
  %cusan_accessOff1777 = sub i64 %cusan_rawPtrInt1755, %cusan_alignedPtrInt1771, !dbg !146
  %cusan_isInvalidLeft1778 = icmp slt i64 %cusan_accessOff1777, 8, !dbg !146
  %cusan_isInvalid1779 = or i1 %cusan_isInvalid1776, %cusan_isInvalidLeft1778, !dbg !146
  %cusan_isInvalidFinal1780 = or i1 %cusan_isInvalid1779, %cusan_isInvalidPtr1754, !dbg !146
  %cusan_isInvalidOrEpoch1781 = or i1 %cusan_isInvalidFinal1780, %cusan_isEpochInvalidOrPtr1765, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1781, label %cusan_warn1782, label %mem.cont1783, !dbg !146, !prof !18

mem.cont1783:                                     ; preds = %cusan_warn1782, %mem.cont1752
  %130 = load double, ptr %cusan_rawPtr1756, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %131 = fmul contract double %128, %130, !dbg !147
  %132 = fadd contract double %126, %131, !dbg !148
  %133 = getelementptr inbounds nuw double, ptr %cusan_newGEP289, i64 %53, !dbg !145
  %cusan_origPtrInt882 = ptrtoint ptr %cusan_newGEP289 to i64, !dbg !145
  %cusan_gepPtrInt883 = ptrtoint ptr %133 to i64, !dbg !145
  %cusan_isLocalShifted884 = lshr i64 %cusan_origPtrInt882, 48, !dbg !145
  %cusan_isLocal885 = and i64 %cusan_isLocalShifted884, 1, !dbg !145
  %cusan_dynOff886 = mul i64 %cusan_isLocal885, 8, !dbg !145
  %cusan_dynOff887 = add i64 %cusan_dynOff886, 41, !dbg !145
  %cusan_tagPart888 = lshr i64 %cusan_origPtrInt882, %cusan_dynOff887, !dbg !145
  %cusan_tag889 = and i64 %cusan_tagPart888, 63, !dbg !145
  %cusan_shiftBaseSize890 = add i64 %cusan_tag889, 3, !dbg !145
  %cusan_leastBits891 = xor i64 %cusan_origPtrInt882, %cusan_gepPtrInt883, !dbg !145
  %cusan_isInvalid892 = lshr i64 %cusan_leastBits891, %cusan_shiftBaseSize890, !dbg !145
  %cusan_isInvalidCmp893 = icmp ugt i64 %cusan_isInvalid892, 0, !dbg !145
  %cusan_isInvalidZExt894 = zext i1 %cusan_isInvalidCmp893 to i64, !dbg !145
  %cusan_isInvalidShifted895 = shl i64 %cusan_isInvalidZExt894, 63, !dbg !145
  %cusan_newGEPInt896 = or i64 %cusan_gepPtrInt883, %cusan_isInvalidShifted895, !dbg !145
  %cusan_newGEP897 = inttoptr i64 %cusan_newGEPInt896 to ptr, !dbg !145
  %cusan_ptrInt1784 = ptrtoint ptr %cusan_newGEP897 to i64, !dbg !145
  %cusan_isInvalidPtr1785 = icmp uge i64 %cusan_ptrInt1784, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1786 = and i64 %cusan_ptrInt1784, -1152640029630136321, !dbg !145
  %cusan_rawPtr1787 = inttoptr i64 %cusan_rawPtrInt1786 to ptr, !dbg !145
  %cusan_isLocalShifted1788 = lshr i64 %cusan_ptrInt1784, 48, !dbg !145
  %cusan_isLocal1789 = and i64 %cusan_isLocalShifted1788, 1, !dbg !145
  %cusan_dynOff1790 = mul i64 %cusan_isLocal1789, 8, !dbg !145
  %cusan_dynOff1791 = add i64 %cusan_dynOff1790, 41, !dbg !145
  %cusan_ptrEpoch1792 = lshr i64 %cusan_ptrInt1784, 54, !dbg !145
  %cusan_ptrEpochCast1793 = trunc i64 %cusan_ptrEpoch1792 to i8, !dbg !145
  %cusan_isEpochInvalid1794 = icmp ugt i8 %cusan_ptrEpochCast1793, %cusan_epochRem, !dbg !145
  %cusan_isLocali11795 = trunc i64 %cusan_isLocal1789 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1796 = and i1 %cusan_isEpochInvalid1794, %cusan_isLocali11795, !dbg !145
  %cusan_tagPart1797 = lshr i64 %cusan_ptrInt1784, %cusan_dynOff1791, !dbg !145
  %cusan_tag1798 = and i64 %cusan_tagPart1797, 63, !dbg !145
  %cusan_alignMask1799 = shl i64 8, %cusan_tag1798, !dbg !145
  %cusan_alignMask1800 = sub i64 %cusan_alignMask1799, 1, !dbg !145
  %cusan_alignMask1801 = xor i64 %cusan_alignMask1800, -1, !dbg !145
  %cusan_alignedPtrInt1802 = and i64 %cusan_rawPtrInt1786, %cusan_alignMask1801, !dbg !145
  %cusan_alignedPtr1803 = inttoptr i64 %cusan_alignedPtrInt1802 to ptr, !dbg !145
  %cusan_exactSize1804 = load i64, ptr %cusan_alignedPtr1803, align 8, !dbg !145
  %cusan_bound1805 = add i64 %cusan_rawPtrInt1786, 8, !dbg !145
  %cusan_sizeBound1806 = add i64 %cusan_alignedPtrInt1802, %cusan_exactSize1804, !dbg !145
  %cusan_isInvalid1807 = icmp ugt i64 %cusan_bound1805, %cusan_sizeBound1806, !dbg !145
  %cusan_accessOff1808 = sub i64 %cusan_rawPtrInt1786, %cusan_alignedPtrInt1802, !dbg !145
  %cusan_isInvalidLeft1809 = icmp slt i64 %cusan_accessOff1808, 8, !dbg !145
  %cusan_isInvalid1810 = or i1 %cusan_isInvalid1807, %cusan_isInvalidLeft1809, !dbg !145
  %cusan_isInvalidFinal1811 = or i1 %cusan_isInvalid1810, %cusan_isInvalidPtr1785, !dbg !145
  %cusan_isInvalidOrEpoch1812 = or i1 %cusan_isInvalidFinal1811, %cusan_isEpochInvalidOrPtr1796, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1812, label %cusan_warn1813, label %mem.cont1814, !dbg !145, !prof !18

mem.cont1814:                                     ; preds = %cusan_warn1813, %mem.cont1783
  %134 = load double, ptr %cusan_rawPtr1787, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %135 = getelementptr inbounds nuw double, ptr %cusan_newGEP305, i64 %56, !dbg !146
  %cusan_origPtrInt898 = ptrtoint ptr %cusan_newGEP305 to i64, !dbg !146
  %cusan_gepPtrInt899 = ptrtoint ptr %135 to i64, !dbg !146
  %cusan_isLocalShifted900 = lshr i64 %cusan_origPtrInt898, 48, !dbg !146
  %cusan_isLocal901 = and i64 %cusan_isLocalShifted900, 1, !dbg !146
  %cusan_dynOff902 = mul i64 %cusan_isLocal901, 8, !dbg !146
  %cusan_dynOff903 = add i64 %cusan_dynOff902, 41, !dbg !146
  %cusan_tagPart904 = lshr i64 %cusan_origPtrInt898, %cusan_dynOff903, !dbg !146
  %cusan_tag905 = and i64 %cusan_tagPart904, 63, !dbg !146
  %cusan_shiftBaseSize906 = add i64 %cusan_tag905, 3, !dbg !146
  %cusan_leastBits907 = xor i64 %cusan_origPtrInt898, %cusan_gepPtrInt899, !dbg !146
  %cusan_isInvalid908 = lshr i64 %cusan_leastBits907, %cusan_shiftBaseSize906, !dbg !146
  %cusan_isInvalidCmp909 = icmp ugt i64 %cusan_isInvalid908, 0, !dbg !146
  %cusan_isInvalidZExt910 = zext i1 %cusan_isInvalidCmp909 to i64, !dbg !146
  %cusan_isInvalidShifted911 = shl i64 %cusan_isInvalidZExt910, 63, !dbg !146
  %cusan_newGEPInt912 = or i64 %cusan_gepPtrInt899, %cusan_isInvalidShifted911, !dbg !146
  %cusan_newGEP913 = inttoptr i64 %cusan_newGEPInt912 to ptr, !dbg !146
  %cusan_ptrInt1815 = ptrtoint ptr %cusan_newGEP913 to i64, !dbg !146
  %cusan_isInvalidPtr1816 = icmp uge i64 %cusan_ptrInt1815, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1817 = and i64 %cusan_ptrInt1815, -1152640029630136321, !dbg !146
  %cusan_rawPtr1818 = inttoptr i64 %cusan_rawPtrInt1817 to ptr, !dbg !146
  %cusan_isLocalShifted1819 = lshr i64 %cusan_ptrInt1815, 48, !dbg !146
  %cusan_isLocal1820 = and i64 %cusan_isLocalShifted1819, 1, !dbg !146
  %cusan_dynOff1821 = mul i64 %cusan_isLocal1820, 8, !dbg !146
  %cusan_dynOff1822 = add i64 %cusan_dynOff1821, 41, !dbg !146
  %cusan_ptrEpoch1823 = lshr i64 %cusan_ptrInt1815, 54, !dbg !146
  %cusan_ptrEpochCast1824 = trunc i64 %cusan_ptrEpoch1823 to i8, !dbg !146
  %cusan_isEpochInvalid1825 = icmp ugt i8 %cusan_ptrEpochCast1824, %cusan_epochRem, !dbg !146
  %cusan_isLocali11826 = trunc i64 %cusan_isLocal1820 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1827 = and i1 %cusan_isEpochInvalid1825, %cusan_isLocali11826, !dbg !146
  %cusan_tagPart1828 = lshr i64 %cusan_ptrInt1815, %cusan_dynOff1822, !dbg !146
  %cusan_tag1829 = and i64 %cusan_tagPart1828, 63, !dbg !146
  %cusan_alignMask1830 = shl i64 8, %cusan_tag1829, !dbg !146
  %cusan_alignMask1831 = sub i64 %cusan_alignMask1830, 1, !dbg !146
  %cusan_alignMask1832 = xor i64 %cusan_alignMask1831, -1, !dbg !146
  %cusan_alignedPtrInt1833 = and i64 %cusan_rawPtrInt1817, %cusan_alignMask1832, !dbg !146
  %cusan_alignedPtr1834 = inttoptr i64 %cusan_alignedPtrInt1833 to ptr, !dbg !146
  %cusan_exactSize1835 = load i64, ptr %cusan_alignedPtr1834, align 8, !dbg !146
  %cusan_bound1836 = add i64 %cusan_rawPtrInt1817, 8, !dbg !146
  %cusan_sizeBound1837 = add i64 %cusan_alignedPtrInt1833, %cusan_exactSize1835, !dbg !146
  %cusan_isInvalid1838 = icmp ugt i64 %cusan_bound1836, %cusan_sizeBound1837, !dbg !146
  %cusan_accessOff1839 = sub i64 %cusan_rawPtrInt1817, %cusan_alignedPtrInt1833, !dbg !146
  %cusan_isInvalidLeft1840 = icmp slt i64 %cusan_accessOff1839, 8, !dbg !146
  %cusan_isInvalid1841 = or i1 %cusan_isInvalid1838, %cusan_isInvalidLeft1840, !dbg !146
  %cusan_isInvalidFinal1842 = or i1 %cusan_isInvalid1841, %cusan_isInvalidPtr1816, !dbg !146
  %cusan_isInvalidOrEpoch1843 = or i1 %cusan_isInvalidFinal1842, %cusan_isEpochInvalidOrPtr1827, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1843, label %cusan_warn1844, label %mem.cont1845, !dbg !146, !prof !18

mem.cont1845:                                     ; preds = %cusan_warn1844, %mem.cont1814
  %136 = load double, ptr %cusan_rawPtr1818, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %137 = fmul contract double %134, %136, !dbg !147
  %138 = fadd contract double %132, %137, !dbg !148
  %139 = getelementptr inbounds nuw double, ptr %cusan_newGEP321, i64 %53, !dbg !145
  %cusan_origPtrInt914 = ptrtoint ptr %cusan_newGEP321 to i64, !dbg !145
  %cusan_gepPtrInt915 = ptrtoint ptr %139 to i64, !dbg !145
  %cusan_isLocalShifted916 = lshr i64 %cusan_origPtrInt914, 48, !dbg !145
  %cusan_isLocal917 = and i64 %cusan_isLocalShifted916, 1, !dbg !145
  %cusan_dynOff918 = mul i64 %cusan_isLocal917, 8, !dbg !145
  %cusan_dynOff919 = add i64 %cusan_dynOff918, 41, !dbg !145
  %cusan_tagPart920 = lshr i64 %cusan_origPtrInt914, %cusan_dynOff919, !dbg !145
  %cusan_tag921 = and i64 %cusan_tagPart920, 63, !dbg !145
  %cusan_shiftBaseSize922 = add i64 %cusan_tag921, 3, !dbg !145
  %cusan_leastBits923 = xor i64 %cusan_origPtrInt914, %cusan_gepPtrInt915, !dbg !145
  %cusan_isInvalid924 = lshr i64 %cusan_leastBits923, %cusan_shiftBaseSize922, !dbg !145
  %cusan_isInvalidCmp925 = icmp ugt i64 %cusan_isInvalid924, 0, !dbg !145
  %cusan_isInvalidZExt926 = zext i1 %cusan_isInvalidCmp925 to i64, !dbg !145
  %cusan_isInvalidShifted927 = shl i64 %cusan_isInvalidZExt926, 63, !dbg !145
  %cusan_newGEPInt928 = or i64 %cusan_gepPtrInt915, %cusan_isInvalidShifted927, !dbg !145
  %cusan_newGEP929 = inttoptr i64 %cusan_newGEPInt928 to ptr, !dbg !145
  %cusan_ptrInt1846 = ptrtoint ptr %cusan_newGEP929 to i64, !dbg !145
  %cusan_isInvalidPtr1847 = icmp uge i64 %cusan_ptrInt1846, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1848 = and i64 %cusan_ptrInt1846, -1152640029630136321, !dbg !145
  %cusan_rawPtr1849 = inttoptr i64 %cusan_rawPtrInt1848 to ptr, !dbg !145
  %cusan_isLocalShifted1850 = lshr i64 %cusan_ptrInt1846, 48, !dbg !145
  %cusan_isLocal1851 = and i64 %cusan_isLocalShifted1850, 1, !dbg !145
  %cusan_dynOff1852 = mul i64 %cusan_isLocal1851, 8, !dbg !145
  %cusan_dynOff1853 = add i64 %cusan_dynOff1852, 41, !dbg !145
  %cusan_ptrEpoch1854 = lshr i64 %cusan_ptrInt1846, 54, !dbg !145
  %cusan_ptrEpochCast1855 = trunc i64 %cusan_ptrEpoch1854 to i8, !dbg !145
  %cusan_isEpochInvalid1856 = icmp ugt i8 %cusan_ptrEpochCast1855, %cusan_epochRem, !dbg !145
  %cusan_isLocali11857 = trunc i64 %cusan_isLocal1851 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1858 = and i1 %cusan_isEpochInvalid1856, %cusan_isLocali11857, !dbg !145
  %cusan_tagPart1859 = lshr i64 %cusan_ptrInt1846, %cusan_dynOff1853, !dbg !145
  %cusan_tag1860 = and i64 %cusan_tagPart1859, 63, !dbg !145
  %cusan_alignMask1861 = shl i64 8, %cusan_tag1860, !dbg !145
  %cusan_alignMask1862 = sub i64 %cusan_alignMask1861, 1, !dbg !145
  %cusan_alignMask1863 = xor i64 %cusan_alignMask1862, -1, !dbg !145
  %cusan_alignedPtrInt1864 = and i64 %cusan_rawPtrInt1848, %cusan_alignMask1863, !dbg !145
  %cusan_alignedPtr1865 = inttoptr i64 %cusan_alignedPtrInt1864 to ptr, !dbg !145
  %cusan_exactSize1866 = load i64, ptr %cusan_alignedPtr1865, align 8, !dbg !145
  %cusan_bound1867 = add i64 %cusan_rawPtrInt1848, 8, !dbg !145
  %cusan_sizeBound1868 = add i64 %cusan_alignedPtrInt1864, %cusan_exactSize1866, !dbg !145
  %cusan_isInvalid1869 = icmp ugt i64 %cusan_bound1867, %cusan_sizeBound1868, !dbg !145
  %cusan_accessOff1870 = sub i64 %cusan_rawPtrInt1848, %cusan_alignedPtrInt1864, !dbg !145
  %cusan_isInvalidLeft1871 = icmp slt i64 %cusan_accessOff1870, 8, !dbg !145
  %cusan_isInvalid1872 = or i1 %cusan_isInvalid1869, %cusan_isInvalidLeft1871, !dbg !145
  %cusan_isInvalidFinal1873 = or i1 %cusan_isInvalid1872, %cusan_isInvalidPtr1847, !dbg !145
  %cusan_isInvalidOrEpoch1874 = or i1 %cusan_isInvalidFinal1873, %cusan_isEpochInvalidOrPtr1858, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1874, label %cusan_warn1875, label %mem.cont1876, !dbg !145, !prof !18

mem.cont1876:                                     ; preds = %cusan_warn1875, %mem.cont1845
  %140 = load double, ptr %cusan_rawPtr1849, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %141 = getelementptr inbounds nuw double, ptr %cusan_newGEP337, i64 %56, !dbg !146
  %cusan_origPtrInt930 = ptrtoint ptr %cusan_newGEP337 to i64, !dbg !146
  %cusan_gepPtrInt931 = ptrtoint ptr %141 to i64, !dbg !146
  %cusan_isLocalShifted932 = lshr i64 %cusan_origPtrInt930, 48, !dbg !146
  %cusan_isLocal933 = and i64 %cusan_isLocalShifted932, 1, !dbg !146
  %cusan_dynOff934 = mul i64 %cusan_isLocal933, 8, !dbg !146
  %cusan_dynOff935 = add i64 %cusan_dynOff934, 41, !dbg !146
  %cusan_tagPart936 = lshr i64 %cusan_origPtrInt930, %cusan_dynOff935, !dbg !146
  %cusan_tag937 = and i64 %cusan_tagPart936, 63, !dbg !146
  %cusan_shiftBaseSize938 = add i64 %cusan_tag937, 3, !dbg !146
  %cusan_leastBits939 = xor i64 %cusan_origPtrInt930, %cusan_gepPtrInt931, !dbg !146
  %cusan_isInvalid940 = lshr i64 %cusan_leastBits939, %cusan_shiftBaseSize938, !dbg !146
  %cusan_isInvalidCmp941 = icmp ugt i64 %cusan_isInvalid940, 0, !dbg !146
  %cusan_isInvalidZExt942 = zext i1 %cusan_isInvalidCmp941 to i64, !dbg !146
  %cusan_isInvalidShifted943 = shl i64 %cusan_isInvalidZExt942, 63, !dbg !146
  %cusan_newGEPInt944 = or i64 %cusan_gepPtrInt931, %cusan_isInvalidShifted943, !dbg !146
  %cusan_newGEP945 = inttoptr i64 %cusan_newGEPInt944 to ptr, !dbg !146
  %cusan_ptrInt1877 = ptrtoint ptr %cusan_newGEP945 to i64, !dbg !146
  %cusan_isInvalidPtr1878 = icmp uge i64 %cusan_ptrInt1877, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1879 = and i64 %cusan_ptrInt1877, -1152640029630136321, !dbg !146
  %cusan_rawPtr1880 = inttoptr i64 %cusan_rawPtrInt1879 to ptr, !dbg !146
  %cusan_isLocalShifted1881 = lshr i64 %cusan_ptrInt1877, 48, !dbg !146
  %cusan_isLocal1882 = and i64 %cusan_isLocalShifted1881, 1, !dbg !146
  %cusan_dynOff1883 = mul i64 %cusan_isLocal1882, 8, !dbg !146
  %cusan_dynOff1884 = add i64 %cusan_dynOff1883, 41, !dbg !146
  %cusan_ptrEpoch1885 = lshr i64 %cusan_ptrInt1877, 54, !dbg !146
  %cusan_ptrEpochCast1886 = trunc i64 %cusan_ptrEpoch1885 to i8, !dbg !146
  %cusan_isEpochInvalid1887 = icmp ugt i8 %cusan_ptrEpochCast1886, %cusan_epochRem, !dbg !146
  %cusan_isLocali11888 = trunc i64 %cusan_isLocal1882 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1889 = and i1 %cusan_isEpochInvalid1887, %cusan_isLocali11888, !dbg !146
  %cusan_tagPart1890 = lshr i64 %cusan_ptrInt1877, %cusan_dynOff1884, !dbg !146
  %cusan_tag1891 = and i64 %cusan_tagPart1890, 63, !dbg !146
  %cusan_alignMask1892 = shl i64 8, %cusan_tag1891, !dbg !146
  %cusan_alignMask1893 = sub i64 %cusan_alignMask1892, 1, !dbg !146
  %cusan_alignMask1894 = xor i64 %cusan_alignMask1893, -1, !dbg !146
  %cusan_alignedPtrInt1895 = and i64 %cusan_rawPtrInt1879, %cusan_alignMask1894, !dbg !146
  %cusan_alignedPtr1896 = inttoptr i64 %cusan_alignedPtrInt1895 to ptr, !dbg !146
  %cusan_exactSize1897 = load i64, ptr %cusan_alignedPtr1896, align 8, !dbg !146
  %cusan_bound1898 = add i64 %cusan_rawPtrInt1879, 8, !dbg !146
  %cusan_sizeBound1899 = add i64 %cusan_alignedPtrInt1895, %cusan_exactSize1897, !dbg !146
  %cusan_isInvalid1900 = icmp ugt i64 %cusan_bound1898, %cusan_sizeBound1899, !dbg !146
  %cusan_accessOff1901 = sub i64 %cusan_rawPtrInt1879, %cusan_alignedPtrInt1895, !dbg !146
  %cusan_isInvalidLeft1902 = icmp slt i64 %cusan_accessOff1901, 8, !dbg !146
  %cusan_isInvalid1903 = or i1 %cusan_isInvalid1900, %cusan_isInvalidLeft1902, !dbg !146
  %cusan_isInvalidFinal1904 = or i1 %cusan_isInvalid1903, %cusan_isInvalidPtr1878, !dbg !146
  %cusan_isInvalidOrEpoch1905 = or i1 %cusan_isInvalidFinal1904, %cusan_isEpochInvalidOrPtr1889, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1905, label %cusan_warn1906, label %mem.cont1907, !dbg !146, !prof !18

mem.cont1907:                                     ; preds = %cusan_warn1906, %mem.cont1876
  %142 = load double, ptr %cusan_rawPtr1880, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %143 = fmul contract double %140, %142, !dbg !147
  %144 = fadd contract double %138, %143, !dbg !148
  %145 = getelementptr inbounds nuw double, ptr %cusan_newGEP353, i64 %53, !dbg !145
  %cusan_origPtrInt946 = ptrtoint ptr %cusan_newGEP353 to i64, !dbg !145
  %cusan_gepPtrInt947 = ptrtoint ptr %145 to i64, !dbg !145
  %cusan_isLocalShifted948 = lshr i64 %cusan_origPtrInt946, 48, !dbg !145
  %cusan_isLocal949 = and i64 %cusan_isLocalShifted948, 1, !dbg !145
  %cusan_dynOff950 = mul i64 %cusan_isLocal949, 8, !dbg !145
  %cusan_dynOff951 = add i64 %cusan_dynOff950, 41, !dbg !145
  %cusan_tagPart952 = lshr i64 %cusan_origPtrInt946, %cusan_dynOff951, !dbg !145
  %cusan_tag953 = and i64 %cusan_tagPart952, 63, !dbg !145
  %cusan_shiftBaseSize954 = add i64 %cusan_tag953, 3, !dbg !145
  %cusan_leastBits955 = xor i64 %cusan_origPtrInt946, %cusan_gepPtrInt947, !dbg !145
  %cusan_isInvalid956 = lshr i64 %cusan_leastBits955, %cusan_shiftBaseSize954, !dbg !145
  %cusan_isInvalidCmp957 = icmp ugt i64 %cusan_isInvalid956, 0, !dbg !145
  %cusan_isInvalidZExt958 = zext i1 %cusan_isInvalidCmp957 to i64, !dbg !145
  %cusan_isInvalidShifted959 = shl i64 %cusan_isInvalidZExt958, 63, !dbg !145
  %cusan_newGEPInt960 = or i64 %cusan_gepPtrInt947, %cusan_isInvalidShifted959, !dbg !145
  %cusan_newGEP961 = inttoptr i64 %cusan_newGEPInt960 to ptr, !dbg !145
  %cusan_ptrInt1908 = ptrtoint ptr %cusan_newGEP961 to i64, !dbg !145
  %cusan_isInvalidPtr1909 = icmp uge i64 %cusan_ptrInt1908, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt1910 = and i64 %cusan_ptrInt1908, -1152640029630136321, !dbg !145
  %cusan_rawPtr1911 = inttoptr i64 %cusan_rawPtrInt1910 to ptr, !dbg !145
  %cusan_isLocalShifted1912 = lshr i64 %cusan_ptrInt1908, 48, !dbg !145
  %cusan_isLocal1913 = and i64 %cusan_isLocalShifted1912, 1, !dbg !145
  %cusan_dynOff1914 = mul i64 %cusan_isLocal1913, 8, !dbg !145
  %cusan_dynOff1915 = add i64 %cusan_dynOff1914, 41, !dbg !145
  %cusan_ptrEpoch1916 = lshr i64 %cusan_ptrInt1908, 54, !dbg !145
  %cusan_ptrEpochCast1917 = trunc i64 %cusan_ptrEpoch1916 to i8, !dbg !145
  %cusan_isEpochInvalid1918 = icmp ugt i8 %cusan_ptrEpochCast1917, %cusan_epochRem, !dbg !145
  %cusan_isLocali11919 = trunc i64 %cusan_isLocal1913 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr1920 = and i1 %cusan_isEpochInvalid1918, %cusan_isLocali11919, !dbg !145
  %cusan_tagPart1921 = lshr i64 %cusan_ptrInt1908, %cusan_dynOff1915, !dbg !145
  %cusan_tag1922 = and i64 %cusan_tagPart1921, 63, !dbg !145
  %cusan_alignMask1923 = shl i64 8, %cusan_tag1922, !dbg !145
  %cusan_alignMask1924 = sub i64 %cusan_alignMask1923, 1, !dbg !145
  %cusan_alignMask1925 = xor i64 %cusan_alignMask1924, -1, !dbg !145
  %cusan_alignedPtrInt1926 = and i64 %cusan_rawPtrInt1910, %cusan_alignMask1925, !dbg !145
  %cusan_alignedPtr1927 = inttoptr i64 %cusan_alignedPtrInt1926 to ptr, !dbg !145
  %cusan_exactSize1928 = load i64, ptr %cusan_alignedPtr1927, align 8, !dbg !145
  %cusan_bound1929 = add i64 %cusan_rawPtrInt1910, 8, !dbg !145
  %cusan_sizeBound1930 = add i64 %cusan_alignedPtrInt1926, %cusan_exactSize1928, !dbg !145
  %cusan_isInvalid1931 = icmp ugt i64 %cusan_bound1929, %cusan_sizeBound1930, !dbg !145
  %cusan_accessOff1932 = sub i64 %cusan_rawPtrInt1910, %cusan_alignedPtrInt1926, !dbg !145
  %cusan_isInvalidLeft1933 = icmp slt i64 %cusan_accessOff1932, 8, !dbg !145
  %cusan_isInvalid1934 = or i1 %cusan_isInvalid1931, %cusan_isInvalidLeft1933, !dbg !145
  %cusan_isInvalidFinal1935 = or i1 %cusan_isInvalid1934, %cusan_isInvalidPtr1909, !dbg !145
  %cusan_isInvalidOrEpoch1936 = or i1 %cusan_isInvalidFinal1935, %cusan_isEpochInvalidOrPtr1920, !dbg !145
  br i1 %cusan_isInvalidOrEpoch1936, label %cusan_warn1937, label %mem.cont1938, !dbg !145, !prof !18

mem.cont1938:                                     ; preds = %cusan_warn1937, %mem.cont1907
  %146 = load double, ptr %cusan_rawPtr1911, align 8, !dbg !145, !tbaa !30, !cusan_instrumented !13
  %147 = getelementptr inbounds nuw double, ptr %cusan_newGEP369, i64 %56, !dbg !146
  %cusan_origPtrInt962 = ptrtoint ptr %cusan_newGEP369 to i64, !dbg !146
  %cusan_gepPtrInt963 = ptrtoint ptr %147 to i64, !dbg !146
  %cusan_isLocalShifted964 = lshr i64 %cusan_origPtrInt962, 48, !dbg !146
  %cusan_isLocal965 = and i64 %cusan_isLocalShifted964, 1, !dbg !146
  %cusan_dynOff966 = mul i64 %cusan_isLocal965, 8, !dbg !146
  %cusan_dynOff967 = add i64 %cusan_dynOff966, 41, !dbg !146
  %cusan_tagPart968 = lshr i64 %cusan_origPtrInt962, %cusan_dynOff967, !dbg !146
  %cusan_tag969 = and i64 %cusan_tagPart968, 63, !dbg !146
  %cusan_shiftBaseSize970 = add i64 %cusan_tag969, 3, !dbg !146
  %cusan_leastBits971 = xor i64 %cusan_origPtrInt962, %cusan_gepPtrInt963, !dbg !146
  %cusan_isInvalid972 = lshr i64 %cusan_leastBits971, %cusan_shiftBaseSize970, !dbg !146
  %cusan_isInvalidCmp973 = icmp ugt i64 %cusan_isInvalid972, 0, !dbg !146
  %cusan_isInvalidZExt974 = zext i1 %cusan_isInvalidCmp973 to i64, !dbg !146
  %cusan_isInvalidShifted975 = shl i64 %cusan_isInvalidZExt974, 63, !dbg !146
  %cusan_newGEPInt976 = or i64 %cusan_gepPtrInt963, %cusan_isInvalidShifted975, !dbg !146
  %cusan_newGEP977 = inttoptr i64 %cusan_newGEPInt976 to ptr, !dbg !146
  %cusan_ptrInt1939 = ptrtoint ptr %cusan_newGEP977 to i64, !dbg !146
  %cusan_isInvalidPtr1940 = icmp uge i64 %cusan_ptrInt1939, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt1941 = and i64 %cusan_ptrInt1939, -1152640029630136321, !dbg !146
  %cusan_rawPtr1942 = inttoptr i64 %cusan_rawPtrInt1941 to ptr, !dbg !146
  %cusan_isLocalShifted1943 = lshr i64 %cusan_ptrInt1939, 48, !dbg !146
  %cusan_isLocal1944 = and i64 %cusan_isLocalShifted1943, 1, !dbg !146
  %cusan_dynOff1945 = mul i64 %cusan_isLocal1944, 8, !dbg !146
  %cusan_dynOff1946 = add i64 %cusan_dynOff1945, 41, !dbg !146
  %cusan_ptrEpoch1947 = lshr i64 %cusan_ptrInt1939, 54, !dbg !146
  %cusan_ptrEpochCast1948 = trunc i64 %cusan_ptrEpoch1947 to i8, !dbg !146
  %cusan_isEpochInvalid1949 = icmp ugt i8 %cusan_ptrEpochCast1948, %cusan_epochRem, !dbg !146
  %cusan_isLocali11950 = trunc i64 %cusan_isLocal1944 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr1951 = and i1 %cusan_isEpochInvalid1949, %cusan_isLocali11950, !dbg !146
  %cusan_tagPart1952 = lshr i64 %cusan_ptrInt1939, %cusan_dynOff1946, !dbg !146
  %cusan_tag1953 = and i64 %cusan_tagPart1952, 63, !dbg !146
  %cusan_alignMask1954 = shl i64 8, %cusan_tag1953, !dbg !146
  %cusan_alignMask1955 = sub i64 %cusan_alignMask1954, 1, !dbg !146
  %cusan_alignMask1956 = xor i64 %cusan_alignMask1955, -1, !dbg !146
  %cusan_alignedPtrInt1957 = and i64 %cusan_rawPtrInt1941, %cusan_alignMask1956, !dbg !146
  %cusan_alignedPtr1958 = inttoptr i64 %cusan_alignedPtrInt1957 to ptr, !dbg !146
  %cusan_exactSize1959 = load i64, ptr %cusan_alignedPtr1958, align 8, !dbg !146
  %cusan_bound1960 = add i64 %cusan_rawPtrInt1941, 8, !dbg !146
  %cusan_sizeBound1961 = add i64 %cusan_alignedPtrInt1957, %cusan_exactSize1959, !dbg !146
  %cusan_isInvalid1962 = icmp ugt i64 %cusan_bound1960, %cusan_sizeBound1961, !dbg !146
  %cusan_accessOff1963 = sub i64 %cusan_rawPtrInt1941, %cusan_alignedPtrInt1957, !dbg !146
  %cusan_isInvalidLeft1964 = icmp slt i64 %cusan_accessOff1963, 8, !dbg !146
  %cusan_isInvalid1965 = or i1 %cusan_isInvalid1962, %cusan_isInvalidLeft1964, !dbg !146
  %cusan_isInvalidFinal1966 = or i1 %cusan_isInvalid1965, %cusan_isInvalidPtr1940, !dbg !146
  %cusan_isInvalidOrEpoch1967 = or i1 %cusan_isInvalidFinal1966, %cusan_isEpochInvalidOrPtr1951, !dbg !146
  br i1 %cusan_isInvalidOrEpoch1967, label %cusan_warn1968, label %mem.cont1969, !dbg !146, !prof !18

mem.cont1969:                                     ; preds = %cusan_warn1968, %mem.cont1938
  %148 = load double, ptr %cusan_rawPtr1942, align 8, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %149 = fmul contract double %146, %148, !dbg !147
  %150 = fadd contract double %144, %149, !dbg !148
  %151 = add nuw nsw i32 %49, 1, !dbg !149
  %152 = icmp eq i32 %151, 64, !dbg !150
  br i1 %152, label %153, label %48, !dbg !143, !llvm.loop !151

153:                                              ; preds = %mem.cont1969
  %.lcssa = phi double [ %150, %mem.cont1969 ], !dbg !148
  %154 = zext nneg i32 %16 to i64, !dbg !153
  %155 = getelementptr inbounds nuw double, ptr %1, i64 %154, !dbg !153
  %cusan_origPtrInt978 = ptrtoint ptr %1 to i64, !dbg !154
  %cusan_gepPtrInt979 = ptrtoint ptr %155 to i64, !dbg !154
  %cusan_isLocalShifted980 = lshr i64 %cusan_origPtrInt978, 48, !dbg !154
  %cusan_isLocal981 = and i64 %cusan_isLocalShifted980, 1, !dbg !154
  %cusan_dynOff982 = mul i64 %cusan_isLocal981, 8, !dbg !154
  %cusan_dynOff983 = add i64 %cusan_dynOff982, 41, !dbg !154
  %cusan_tagPart984 = lshr i64 %cusan_origPtrInt978, %cusan_dynOff983, !dbg !154
  %cusan_tag985 = and i64 %cusan_tagPart984, 63, !dbg !154
  %cusan_shiftBaseSize986 = add i64 %cusan_tag985, 3, !dbg !154
  %cusan_leastBits987 = xor i64 %cusan_origPtrInt978, %cusan_gepPtrInt979, !dbg !154
  %cusan_isInvalid988 = lshr i64 %cusan_leastBits987, %cusan_shiftBaseSize986, !dbg !154
  %cusan_isInvalidCmp989 = icmp ugt i64 %cusan_isInvalid988, 0, !dbg !154
  %cusan_isInvalidZExt990 = zext i1 %cusan_isInvalidCmp989 to i64, !dbg !154
  %cusan_isInvalidShifted991 = shl i64 %cusan_isInvalidZExt990, 63, !dbg !154
  %cusan_newGEPInt992 = or i64 %cusan_gepPtrInt979, %cusan_isInvalidShifted991, !dbg !154
  %cusan_newGEP993 = inttoptr i64 %cusan_newGEPInt992 to ptr, !dbg !154
  %cusan_ptrInt1970 = ptrtoint ptr %cusan_newGEP993 to i64, !dbg !154
  %cusan_isInvalidPtr1971 = icmp uge i64 %cusan_ptrInt1970, -9223372036854775808, !dbg !154
  %cusan_rawPtrInt1972 = and i64 %cusan_ptrInt1970, -1152640029630136321, !dbg !154
  %cusan_rawPtr1973 = inttoptr i64 %cusan_rawPtrInt1972 to ptr, !dbg !154
  %cusan_isLocalShifted1974 = lshr i64 %cusan_ptrInt1970, 48, !dbg !154
  %cusan_isLocal1975 = and i64 %cusan_isLocalShifted1974, 1, !dbg !154
  %cusan_dynOff1976 = mul i64 %cusan_isLocal1975, 8, !dbg !154
  %cusan_dynOff1977 = add i64 %cusan_dynOff1976, 41, !dbg !154
  %cusan_ptrEpoch1978 = lshr i64 %cusan_ptrInt1970, 54, !dbg !154
  %cusan_ptrEpochCast1979 = trunc i64 %cusan_ptrEpoch1978 to i8, !dbg !154
  %cusan_isEpochInvalid1980 = icmp ugt i8 %cusan_ptrEpochCast1979, %cusan_epochRem, !dbg !154
  %cusan_isLocali11981 = trunc i64 %cusan_isLocal1975 to i1, !dbg !154
  %cusan_isEpochInvalidOrPtr1982 = and i1 %cusan_isEpochInvalid1980, %cusan_isLocali11981, !dbg !154
  %cusan_tagPart1983 = lshr i64 %cusan_ptrInt1970, %cusan_dynOff1977, !dbg !154
  %cusan_tag1984 = and i64 %cusan_tagPart1983, 63, !dbg !154
  %cusan_alignMask1985 = shl i64 8, %cusan_tag1984, !dbg !154
  %cusan_alignMask1986 = sub i64 %cusan_alignMask1985, 1, !dbg !154
  %cusan_alignMask1987 = xor i64 %cusan_alignMask1986, -1, !dbg !154
  %cusan_alignedPtrInt1988 = and i64 %cusan_rawPtrInt1972, %cusan_alignMask1987, !dbg !154
  %cusan_alignedPtr1989 = inttoptr i64 %cusan_alignedPtrInt1988 to ptr, !dbg !154
  %cusan_exactSize1990 = load i64, ptr %cusan_alignedPtr1989, align 8, !dbg !154
  %cusan_bound1991 = add i64 %cusan_rawPtrInt1972, 8, !dbg !154
  %cusan_sizeBound1992 = add i64 %cusan_alignedPtrInt1988, %cusan_exactSize1990, !dbg !154
  %cusan_isInvalid1993 = icmp ugt i64 %cusan_bound1991, %cusan_sizeBound1992, !dbg !154
  %cusan_accessOff1994 = sub i64 %cusan_rawPtrInt1972, %cusan_alignedPtrInt1988, !dbg !154
  %cusan_isInvalidLeft1995 = icmp slt i64 %cusan_accessOff1994, 8, !dbg !154
  %cusan_isInvalid1996 = or i1 %cusan_isInvalid1993, %cusan_isInvalidLeft1995, !dbg !154
  %cusan_isInvalidFinal1997 = or i1 %cusan_isInvalid1996, %cusan_isInvalidPtr1971, !dbg !154
  %cusan_isInvalidOrEpoch1998 = or i1 %cusan_isInvalidFinal1997, %cusan_isEpochInvalidOrPtr1982, !dbg !154
  br i1 %cusan_isInvalidOrEpoch1998, label %cusan_warn1999, label %mem.cont2000, !dbg !154, !prof !18

mem.cont2000:                                     ; preds = %cusan_warn1999, %153
  store double %.lcssa, ptr %cusan_rawPtr1973, align 8, !dbg !154, !tbaa !30, !cusan_instrumented !13
  ret void, !dbg !155

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !141, !cusan_instrumented !13
  br label %mem.cont, !dbg !141

cusan_warn1007:                                   ; preds = %48
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1008, !dbg !145

cusan_warn1038:                                   ; preds = %mem.cont1008
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1039, !dbg !146

cusan_warn1069:                                   ; preds = %mem.cont1039
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1070, !dbg !145

cusan_warn1100:                                   ; preds = %mem.cont1070
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1101, !dbg !146

cusan_warn1131:                                   ; preds = %mem.cont1101
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1132, !dbg !145

cusan_warn1162:                                   ; preds = %mem.cont1132
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1163, !dbg !146

cusan_warn1193:                                   ; preds = %mem.cont1163
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1194, !dbg !145

cusan_warn1224:                                   ; preds = %mem.cont1194
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1225, !dbg !146

cusan_warn1255:                                   ; preds = %mem.cont1225
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1256, !dbg !145

cusan_warn1286:                                   ; preds = %mem.cont1256
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1287, !dbg !146

cusan_warn1317:                                   ; preds = %mem.cont1287
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1318, !dbg !145

cusan_warn1348:                                   ; preds = %mem.cont1318
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1349, !dbg !146

cusan_warn1379:                                   ; preds = %mem.cont1349
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1380, !dbg !145

cusan_warn1410:                                   ; preds = %mem.cont1380
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1411, !dbg !146

cusan_warn1441:                                   ; preds = %mem.cont1411
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1442, !dbg !145

cusan_warn1472:                                   ; preds = %mem.cont1442
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1473, !dbg !146

cusan_warn1503:                                   ; preds = %mem.cont1473
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1504, !dbg !145

cusan_warn1534:                                   ; preds = %mem.cont1504
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1535, !dbg !146

cusan_warn1565:                                   ; preds = %mem.cont1535
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1566, !dbg !145

cusan_warn1596:                                   ; preds = %mem.cont1566
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1597, !dbg !146

cusan_warn1627:                                   ; preds = %mem.cont1597
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1628, !dbg !145

cusan_warn1658:                                   ; preds = %mem.cont1628
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1659, !dbg !146

cusan_warn1689:                                   ; preds = %mem.cont1659
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1690, !dbg !145

cusan_warn1720:                                   ; preds = %mem.cont1690
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1721, !dbg !146

cusan_warn1751:                                   ; preds = %mem.cont1721
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1752, !dbg !145

cusan_warn1782:                                   ; preds = %mem.cont1752
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1783, !dbg !146

cusan_warn1813:                                   ; preds = %mem.cont1783
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1814, !dbg !145

cusan_warn1844:                                   ; preds = %mem.cont1814
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1845, !dbg !146

cusan_warn1875:                                   ; preds = %mem.cont1845
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1876, !dbg !145

cusan_warn1906:                                   ; preds = %mem.cont1876
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1907, !dbg !146

cusan_warn1937:                                   ; preds = %mem.cont1907
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont1938, !dbg !145

cusan_warn1968:                                   ; preds = %mem.cont1938
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont1969, !dbg !146

cusan_warn1999:                                   ; preds = %153
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !154, !cusan_instrumented !13
  br label %mem.cont2000, !dbg !154
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17ExecuteFifthLayerPdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !156 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !157
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !157
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !157
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !157
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !157
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !157
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !157
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !157
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !157
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !157
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !157
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !157
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !157
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !157
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !157
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !157
  %6 = add i32 %5, %4, !dbg !157
  %7 = add i32 %cusan_tid_x, %6, !dbg !157
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !157
  %9 = mul i32 %cusan_blk_z, %8, !dbg !157
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !157
  %11 = add i32 %10, %9, !dbg !157
  %12 = add i32 %cusan_blk_x, %11, !dbg !157
  %13 = mul i32 %12, %blockSize, !dbg !157
  %14 = add i32 %7, %13, !dbg !157
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !157
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !157
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !157
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !157
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !157
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !157
  %15 = add i64 %cusan_lowerV, 1, !dbg !157
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !157
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !157
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !157
  %cusan_isInvalid66 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !157
  br i1 %cusan_isInvalid66, label %cusan_warn, label %mem.cont, !dbg !157, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !157
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !157
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !157
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !157
  %17 = icmp samesign ult i32 %16, 9, !dbg !159
  br i1 %17, label %18, label %47, !dbg !159

18:                                               ; preds = %mem.cont
  %19 = shl nuw nsw i32 %16, 6
  br label %23, !dbg !160

20:                                               ; preds = %mem.cont204
  %.lcssa = phi double [ %44, %mem.cont204 ], !dbg !161
  %21 = zext nneg i32 %16 to i64, !dbg !162
  %22 = getelementptr inbounds nuw double, ptr %1, i64 %21, !dbg !162
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !163
  %cusan_gepPtrInt = ptrtoint ptr %22 to i64, !dbg !163
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !163
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !163
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !163
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !163
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !163
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !163
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !163
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !163
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !163
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !163
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !163
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !163
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !163
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !163
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !163
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !163
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !163
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !163
  %cusan_isLocalShifted67 = lshr i64 %cusan_ptrInt, 48, !dbg !163
  %cusan_isLocal68 = and i64 %cusan_isLocalShifted67, 1, !dbg !163
  %cusan_dynOff69 = mul i64 %cusan_isLocal68, 8, !dbg !163
  %cusan_dynOff70 = add i64 %cusan_dynOff69, 41, !dbg !163
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !163
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !163
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !163
  %cusan_isLocali1 = trunc i64 %cusan_isLocal68 to i1, !dbg !163
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !163
  %cusan_tagPart71 = lshr i64 %cusan_ptrInt, %cusan_dynOff70, !dbg !163
  %cusan_tag72 = and i64 %cusan_tagPart71, 63, !dbg !163
  %cusan_alignMask = shl i64 8, %cusan_tag72, !dbg !163
  %cusan_alignMask73 = sub i64 %cusan_alignMask, 1, !dbg !163
  %cusan_alignMask74 = xor i64 %cusan_alignMask73, -1, !dbg !163
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask74, !dbg !163
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !163
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !163
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !163
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !163
  %cusan_isInvalid75 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !163
  %cusan_accessOff76 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !163
  %cusan_isInvalidLeft77 = icmp slt i64 %cusan_accessOff76, 8, !dbg !163
  %cusan_isInvalid78 = or i1 %cusan_isInvalid75, %cusan_isInvalidLeft77, !dbg !163
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid78, %cusan_isInvalidPtr, !dbg !163
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !163
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn79, label %mem.cont80, !dbg !163, !prof !18

mem.cont80:                                       ; preds = %cusan_warn79, %20
  store double %.lcssa, ptr %cusan_rawPtr, align 8, !dbg !163, !tbaa !30, !cusan_instrumented !13
  br label %47, !dbg !164

23:                                               ; preds = %mem.cont204, %18
  %24 = phi i32 [ 0, %18 ], [ %45, %mem.cont204 ]
  %25 = phi double [ 0.000000e+00, %18 ], [ %44, %mem.cont204 ]
  %26 = zext nneg i32 %24 to i64, !dbg !165
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !165
  %cusan_origPtrInt2 = ptrtoint ptr %2 to i64, !dbg !165
  %cusan_gepPtrInt3 = ptrtoint ptr %27 to i64, !dbg !165
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !165
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !165
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !165
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !165
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !165
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !165
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !165
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !165
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !165
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !165
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !165
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !165
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !165
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !165
  %cusan_ptrInt81 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !165
  %cusan_isInvalidPtr82 = icmp uge i64 %cusan_ptrInt81, -9223372036854775808, !dbg !165
  %cusan_rawPtrInt83 = and i64 %cusan_ptrInt81, -1152640029630136321, !dbg !165
  %cusan_rawPtr84 = inttoptr i64 %cusan_rawPtrInt83 to ptr, !dbg !165
  %cusan_isLocalShifted85 = lshr i64 %cusan_ptrInt81, 48, !dbg !165
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !165
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !165
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !165
  %cusan_ptrEpoch89 = lshr i64 %cusan_ptrInt81, 54, !dbg !165
  %cusan_ptrEpochCast90 = trunc i64 %cusan_ptrEpoch89 to i8, !dbg !165
  %cusan_isEpochInvalid91 = icmp ugt i8 %cusan_ptrEpochCast90, %cusan_epochRem, !dbg !165
  %cusan_isLocali192 = trunc i64 %cusan_isLocal86 to i1, !dbg !165
  %cusan_isEpochInvalidOrPtr93 = and i1 %cusan_isEpochInvalid91, %cusan_isLocali192, !dbg !165
  %cusan_tagPart94 = lshr i64 %cusan_ptrInt81, %cusan_dynOff88, !dbg !165
  %cusan_tag95 = and i64 %cusan_tagPart94, 63, !dbg !165
  %cusan_alignMask96 = shl i64 8, %cusan_tag95, !dbg !165
  %cusan_alignMask97 = sub i64 %cusan_alignMask96, 1, !dbg !165
  %cusan_alignMask98 = xor i64 %cusan_alignMask97, -1, !dbg !165
  %cusan_alignedPtrInt99 = and i64 %cusan_rawPtrInt83, %cusan_alignMask98, !dbg !165
  %cusan_alignedPtr100 = inttoptr i64 %cusan_alignedPtrInt99 to ptr, !dbg !165
  %cusan_exactSize101 = load i64, ptr %cusan_alignedPtr100, align 8, !dbg !165
  %cusan_bound102 = add i64 %cusan_rawPtrInt83, 8, !dbg !165
  %cusan_sizeBound103 = add i64 %cusan_alignedPtrInt99, %cusan_exactSize101, !dbg !165
  %cusan_isInvalid104 = icmp ugt i64 %cusan_bound102, %cusan_sizeBound103, !dbg !165
  %cusan_accessOff105 = sub i64 %cusan_rawPtrInt83, %cusan_alignedPtrInt99, !dbg !165
  %cusan_isInvalidLeft106 = icmp slt i64 %cusan_accessOff105, 8, !dbg !165
  %cusan_isInvalid107 = or i1 %cusan_isInvalid104, %cusan_isInvalidLeft106, !dbg !165
  %cusan_isInvalidFinal108 = or i1 %cusan_isInvalid107, %cusan_isInvalidPtr82, !dbg !165
  %cusan_isInvalidOrEpoch109 = or i1 %cusan_isInvalidFinal108, %cusan_isEpochInvalidOrPtr93, !dbg !165
  br i1 %cusan_isInvalidOrEpoch109, label %cusan_warn110, label %mem.cont111, !dbg !165, !prof !18

mem.cont111:                                      ; preds = %cusan_warn110, %23
  %28 = load double, ptr %cusan_rawPtr84, align 8, !dbg !165, !tbaa !30, !cusan_instrumented !13
  %29 = add nuw nsw i32 %24, %19, !dbg !166
  %30 = zext nneg i32 %29 to i64, !dbg !167
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !167
  %cusan_origPtrInt18 = ptrtoint ptr %0 to i64, !dbg !167
  %cusan_gepPtrInt19 = ptrtoint ptr %31 to i64, !dbg !167
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !167
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !167
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !167
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !167
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !167
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !167
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !167
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !167
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !167
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !167
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !167
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !167
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !167
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !167
  %cusan_ptrInt112 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !167
  %cusan_isInvalidPtr113 = icmp uge i64 %cusan_ptrInt112, -9223372036854775808, !dbg !167
  %cusan_rawPtrInt114 = and i64 %cusan_ptrInt112, -1152640029630136321, !dbg !167
  %cusan_rawPtr115 = inttoptr i64 %cusan_rawPtrInt114 to ptr, !dbg !167
  %cusan_isLocalShifted116 = lshr i64 %cusan_ptrInt112, 48, !dbg !167
  %cusan_isLocal117 = and i64 %cusan_isLocalShifted116, 1, !dbg !167
  %cusan_dynOff118 = mul i64 %cusan_isLocal117, 8, !dbg !167
  %cusan_dynOff119 = add i64 %cusan_dynOff118, 41, !dbg !167
  %cusan_ptrEpoch120 = lshr i64 %cusan_ptrInt112, 54, !dbg !167
  %cusan_ptrEpochCast121 = trunc i64 %cusan_ptrEpoch120 to i8, !dbg !167
  %cusan_isEpochInvalid122 = icmp ugt i8 %cusan_ptrEpochCast121, %cusan_epochRem, !dbg !167
  %cusan_isLocali1123 = trunc i64 %cusan_isLocal117 to i1, !dbg !167
  %cusan_isEpochInvalidOrPtr124 = and i1 %cusan_isEpochInvalid122, %cusan_isLocali1123, !dbg !167
  %cusan_tagPart125 = lshr i64 %cusan_ptrInt112, %cusan_dynOff119, !dbg !167
  %cusan_tag126 = and i64 %cusan_tagPart125, 63, !dbg !167
  %cusan_alignMask127 = shl i64 8, %cusan_tag126, !dbg !167
  %cusan_alignMask128 = sub i64 %cusan_alignMask127, 1, !dbg !167
  %cusan_alignMask129 = xor i64 %cusan_alignMask128, -1, !dbg !167
  %cusan_alignedPtrInt130 = and i64 %cusan_rawPtrInt114, %cusan_alignMask129, !dbg !167
  %cusan_alignedPtr131 = inttoptr i64 %cusan_alignedPtrInt130 to ptr, !dbg !167
  %cusan_exactSize132 = load i64, ptr %cusan_alignedPtr131, align 8, !dbg !167
  %cusan_bound133 = add i64 %cusan_rawPtrInt114, 8, !dbg !167
  %cusan_sizeBound134 = add i64 %cusan_alignedPtrInt130, %cusan_exactSize132, !dbg !167
  %cusan_isInvalid135 = icmp ugt i64 %cusan_bound133, %cusan_sizeBound134, !dbg !167
  %cusan_accessOff136 = sub i64 %cusan_rawPtrInt114, %cusan_alignedPtrInt130, !dbg !167
  %cusan_isInvalidLeft137 = icmp slt i64 %cusan_accessOff136, 8, !dbg !167
  %cusan_isInvalid138 = or i1 %cusan_isInvalid135, %cusan_isInvalidLeft137, !dbg !167
  %cusan_isInvalidFinal139 = or i1 %cusan_isInvalid138, %cusan_isInvalidPtr113, !dbg !167
  %cusan_isInvalidOrEpoch140 = or i1 %cusan_isInvalidFinal139, %cusan_isEpochInvalidOrPtr124, !dbg !167
  br i1 %cusan_isInvalidOrEpoch140, label %cusan_warn141, label %mem.cont142, !dbg !167, !prof !18

mem.cont142:                                      ; preds = %cusan_warn141, %mem.cont111
  %32 = load double, ptr %cusan_rawPtr115, align 8, !dbg !167, !tbaa !30, !cusan_instrumented !13
  %33 = fmul contract double %28, %32, !dbg !168
  %34 = fadd contract double %25, %33, !dbg !161
  %35 = or disjoint i32 %24, 1, !dbg !169
  %36 = zext nneg i32 %35 to i64, !dbg !165
  %37 = getelementptr inbounds nuw double, ptr %2, i64 %36, !dbg !165
  %cusan_origPtrInt34 = ptrtoint ptr %2 to i64, !dbg !165
  %cusan_gepPtrInt35 = ptrtoint ptr %37 to i64, !dbg !165
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !165
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !165
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !165
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !165
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !165
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !165
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !165
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !165
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !165
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !165
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !165
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !165
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !165
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !165
  %cusan_ptrInt143 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !165
  %cusan_isInvalidPtr144 = icmp uge i64 %cusan_ptrInt143, -9223372036854775808, !dbg !165
  %cusan_rawPtrInt145 = and i64 %cusan_ptrInt143, -1152640029630136321, !dbg !165
  %cusan_rawPtr146 = inttoptr i64 %cusan_rawPtrInt145 to ptr, !dbg !165
  %cusan_isLocalShifted147 = lshr i64 %cusan_ptrInt143, 48, !dbg !165
  %cusan_isLocal148 = and i64 %cusan_isLocalShifted147, 1, !dbg !165
  %cusan_dynOff149 = mul i64 %cusan_isLocal148, 8, !dbg !165
  %cusan_dynOff150 = add i64 %cusan_dynOff149, 41, !dbg !165
  %cusan_ptrEpoch151 = lshr i64 %cusan_ptrInt143, 54, !dbg !165
  %cusan_ptrEpochCast152 = trunc i64 %cusan_ptrEpoch151 to i8, !dbg !165
  %cusan_isEpochInvalid153 = icmp ugt i8 %cusan_ptrEpochCast152, %cusan_epochRem, !dbg !165
  %cusan_isLocali1154 = trunc i64 %cusan_isLocal148 to i1, !dbg !165
  %cusan_isEpochInvalidOrPtr155 = and i1 %cusan_isEpochInvalid153, %cusan_isLocali1154, !dbg !165
  %cusan_tagPart156 = lshr i64 %cusan_ptrInt143, %cusan_dynOff150, !dbg !165
  %cusan_tag157 = and i64 %cusan_tagPart156, 63, !dbg !165
  %cusan_alignMask158 = shl i64 8, %cusan_tag157, !dbg !165
  %cusan_alignMask159 = sub i64 %cusan_alignMask158, 1, !dbg !165
  %cusan_alignMask160 = xor i64 %cusan_alignMask159, -1, !dbg !165
  %cusan_alignedPtrInt161 = and i64 %cusan_rawPtrInt145, %cusan_alignMask160, !dbg !165
  %cusan_alignedPtr162 = inttoptr i64 %cusan_alignedPtrInt161 to ptr, !dbg !165
  %cusan_exactSize163 = load i64, ptr %cusan_alignedPtr162, align 8, !dbg !165
  %cusan_bound164 = add i64 %cusan_rawPtrInt145, 8, !dbg !165
  %cusan_sizeBound165 = add i64 %cusan_alignedPtrInt161, %cusan_exactSize163, !dbg !165
  %cusan_isInvalid166 = icmp ugt i64 %cusan_bound164, %cusan_sizeBound165, !dbg !165
  %cusan_accessOff167 = sub i64 %cusan_rawPtrInt145, %cusan_alignedPtrInt161, !dbg !165
  %cusan_isInvalidLeft168 = icmp slt i64 %cusan_accessOff167, 8, !dbg !165
  %cusan_isInvalid169 = or i1 %cusan_isInvalid166, %cusan_isInvalidLeft168, !dbg !165
  %cusan_isInvalidFinal170 = or i1 %cusan_isInvalid169, %cusan_isInvalidPtr144, !dbg !165
  %cusan_isInvalidOrEpoch171 = or i1 %cusan_isInvalidFinal170, %cusan_isEpochInvalidOrPtr155, !dbg !165
  br i1 %cusan_isInvalidOrEpoch171, label %cusan_warn172, label %mem.cont173, !dbg !165, !prof !18

mem.cont173:                                      ; preds = %cusan_warn172, %mem.cont142
  %38 = load double, ptr %cusan_rawPtr146, align 8, !dbg !165, !tbaa !30, !cusan_instrumented !13
  %39 = add nuw nsw i32 %35, %19, !dbg !166
  %40 = zext nneg i32 %39 to i64, !dbg !167
  %41 = getelementptr inbounds nuw double, ptr %0, i64 %40, !dbg !167
  %cusan_origPtrInt50 = ptrtoint ptr %0 to i64, !dbg !167
  %cusan_gepPtrInt51 = ptrtoint ptr %41 to i64, !dbg !167
  %cusan_isLocalShifted52 = lshr i64 %cusan_origPtrInt50, 48, !dbg !167
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !167
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !167
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !167
  %cusan_tagPart56 = lshr i64 %cusan_origPtrInt50, %cusan_dynOff55, !dbg !167
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !167
  %cusan_shiftBaseSize58 = add i64 %cusan_tag57, 3, !dbg !167
  %cusan_leastBits59 = xor i64 %cusan_origPtrInt50, %cusan_gepPtrInt51, !dbg !167
  %cusan_isInvalid60 = lshr i64 %cusan_leastBits59, %cusan_shiftBaseSize58, !dbg !167
  %cusan_isInvalidCmp61 = icmp ugt i64 %cusan_isInvalid60, 0, !dbg !167
  %cusan_isInvalidZExt62 = zext i1 %cusan_isInvalidCmp61 to i64, !dbg !167
  %cusan_isInvalidShifted63 = shl i64 %cusan_isInvalidZExt62, 63, !dbg !167
  %cusan_newGEPInt64 = or i64 %cusan_gepPtrInt51, %cusan_isInvalidShifted63, !dbg !167
  %cusan_newGEP65 = inttoptr i64 %cusan_newGEPInt64 to ptr, !dbg !167
  %cusan_ptrInt174 = ptrtoint ptr %cusan_newGEP65 to i64, !dbg !167
  %cusan_isInvalidPtr175 = icmp uge i64 %cusan_ptrInt174, -9223372036854775808, !dbg !167
  %cusan_rawPtrInt176 = and i64 %cusan_ptrInt174, -1152640029630136321, !dbg !167
  %cusan_rawPtr177 = inttoptr i64 %cusan_rawPtrInt176 to ptr, !dbg !167
  %cusan_isLocalShifted178 = lshr i64 %cusan_ptrInt174, 48, !dbg !167
  %cusan_isLocal179 = and i64 %cusan_isLocalShifted178, 1, !dbg !167
  %cusan_dynOff180 = mul i64 %cusan_isLocal179, 8, !dbg !167
  %cusan_dynOff181 = add i64 %cusan_dynOff180, 41, !dbg !167
  %cusan_ptrEpoch182 = lshr i64 %cusan_ptrInt174, 54, !dbg !167
  %cusan_ptrEpochCast183 = trunc i64 %cusan_ptrEpoch182 to i8, !dbg !167
  %cusan_isEpochInvalid184 = icmp ugt i8 %cusan_ptrEpochCast183, %cusan_epochRem, !dbg !167
  %cusan_isLocali1185 = trunc i64 %cusan_isLocal179 to i1, !dbg !167
  %cusan_isEpochInvalidOrPtr186 = and i1 %cusan_isEpochInvalid184, %cusan_isLocali1185, !dbg !167
  %cusan_tagPart187 = lshr i64 %cusan_ptrInt174, %cusan_dynOff181, !dbg !167
  %cusan_tag188 = and i64 %cusan_tagPart187, 63, !dbg !167
  %cusan_alignMask189 = shl i64 8, %cusan_tag188, !dbg !167
  %cusan_alignMask190 = sub i64 %cusan_alignMask189, 1, !dbg !167
  %cusan_alignMask191 = xor i64 %cusan_alignMask190, -1, !dbg !167
  %cusan_alignedPtrInt192 = and i64 %cusan_rawPtrInt176, %cusan_alignMask191, !dbg !167
  %cusan_alignedPtr193 = inttoptr i64 %cusan_alignedPtrInt192 to ptr, !dbg !167
  %cusan_exactSize194 = load i64, ptr %cusan_alignedPtr193, align 8, !dbg !167
  %cusan_bound195 = add i64 %cusan_rawPtrInt176, 8, !dbg !167
  %cusan_sizeBound196 = add i64 %cusan_alignedPtrInt192, %cusan_exactSize194, !dbg !167
  %cusan_isInvalid197 = icmp ugt i64 %cusan_bound195, %cusan_sizeBound196, !dbg !167
  %cusan_accessOff198 = sub i64 %cusan_rawPtrInt176, %cusan_alignedPtrInt192, !dbg !167
  %cusan_isInvalidLeft199 = icmp slt i64 %cusan_accessOff198, 8, !dbg !167
  %cusan_isInvalid200 = or i1 %cusan_isInvalid197, %cusan_isInvalidLeft199, !dbg !167
  %cusan_isInvalidFinal201 = or i1 %cusan_isInvalid200, %cusan_isInvalidPtr175, !dbg !167
  %cusan_isInvalidOrEpoch202 = or i1 %cusan_isInvalidFinal201, %cusan_isEpochInvalidOrPtr186, !dbg !167
  br i1 %cusan_isInvalidOrEpoch202, label %cusan_warn203, label %mem.cont204, !dbg !167, !prof !18

mem.cont204:                                      ; preds = %cusan_warn203, %mem.cont173
  %42 = load double, ptr %cusan_rawPtr177, align 8, !dbg !167, !tbaa !30, !cusan_instrumented !13
  %43 = fmul contract double %38, %42, !dbg !168
  %44 = fadd contract double %34, %43, !dbg !161
  %45 = add nuw nsw i32 %24, 2, !dbg !169
  %46 = icmp eq i32 %45, 64, !dbg !170
  br i1 %46, label %20, label %23, !dbg !160, !llvm.loop !171

47:                                               ; preds = %mem.cont80, %mem.cont
  ret void, !dbg !173

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !157, !cusan_instrumented !13
  br label %mem.cont, !dbg !157

cusan_warn79:                                     ; preds = %20
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !163, !cusan_instrumented !13
  br label %mem.cont80, !dbg !163

cusan_warn110:                                    ; preds = %23
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !165, !cusan_instrumented !13
  br label %mem.cont111, !dbg !165

cusan_warn141:                                    ; preds = %mem.cont111
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !167, !cusan_instrumented !13
  br label %mem.cont142, !dbg !167

cusan_warn172:                                    ; preds = %mem.cont142
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !165, !cusan_instrumented !13
  br label %mem.cont173, !dbg !165

cusan_warn203:                                    ; preds = %mem.cont173
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !167, !cusan_instrumented !13
  br label %mem.cont204, !dbg !167
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z8pooling1PdS_iiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #0 !dbg !174 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !175
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !175
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !175
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !175
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !175
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !175
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !175
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !175
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !175
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !175
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !175
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !175
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !175
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !175
  %10 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !175
  %11 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !175
  %12 = add i32 %11, %10, !dbg !175
  %13 = add i32 %cusan_tid_x, %12, !dbg !175
  %14 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !175
  %15 = mul i32 %cusan_blk_z, %14, !dbg !175
  %16 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !175
  %17 = add i32 %16, %15, !dbg !175
  %18 = add i32 %cusan_blk_x, %17, !dbg !175
  %19 = mul i32 %18, %blockSize, !dbg !175
  %20 = add i32 %13, %19, !dbg !175
  %cusan_epochIdx = urem i32 %20, 524288, !dbg !175
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !175
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !175
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !175
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !175
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !175
  %21 = add i64 %cusan_lowerV, 1, !dbg !175
  %cusan_isInvalidRight = icmp ugt i64 %21, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !175
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !175
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !175
  %cusan_isInvalid28 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !175
  br i1 %cusan_isInvalid28, label %cusan_warn, label %mem.cont, !dbg !175, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %9
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !175
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !175
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !175
  %22 = icmp sgt i32 %2, 0, !dbg !175
  br i1 %22, label %23, label %.loopexit5, !dbg !176

23:                                               ; preds = %mem.cont
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !177
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !179
  %26 = and i32 %24, 1
  %27 = and i32 %26, %25
  %28 = icmp eq i32 %27, 0
  %29 = add nsw i32 %25, -1
  %30 = tail call i32 @llvm.umin.i32(i32 %25, i32 30)
  %31 = add nuw nsw i32 %30, 1
  %32 = icmp sgt i32 %29, %31
  %33 = add nsw i32 %24, -1
  %34 = tail call i32 @llvm.umin.i32(i32 %24, i32 30)
  %35 = add nuw nsw i32 %34, 1
  %36 = icmp sgt i32 %33, %35
  %37 = shl nsw i32 %29, 3
  %38 = ashr exact i32 %33, 1
  %39 = add nsw i32 %38, %37
  br label %40, !dbg !176

.loopexit5.loopexit:                              ; preds = %72
  br label %.loopexit5, !dbg !181

.loopexit5:                                       ; preds = %.loopexit5.loopexit, %mem.cont
  ret void, !dbg !181

40:                                               ; preds = %72, %23
  %41 = phi i32 [ 0, %23 ], [ %73, %72 ]
  br i1 %28, label %72, label %42, !dbg !182

42:                                               ; preds = %40
  br i1 %32, label %.loopexit4, label %43, !dbg !183

43:                                               ; preds = %42
  %44 = shl nsw i32 %41, 10
  br label %45, !dbg !183

45:                                               ; preds = %.loopexit, %43
  %46 = phi i32 [ %29, %43 ], [ %63, %.loopexit ]
  %47 = phi double [ 0.000000e+00, %43 ], [ %62, %.loopexit ]
  br i1 %36, label %.loopexit, label %48, !dbg !184

48:                                               ; preds = %45
  %49 = shl nsw i32 %46, 5
  %50 = add nsw i32 %49, %44
  br label %51, !dbg !184

51:                                               ; preds = %mem.cont42, %48
  %52 = phi i32 [ %33, %48 ], [ %60, %mem.cont42 ]
  %53 = phi double [ %47, %48 ], [ %59, %mem.cont42 ]
  %54 = add nsw i32 %50, %52, !dbg !185
  %55 = sext i32 %54 to i64, !dbg !186
  %56 = getelementptr inbounds double, ptr %0, i64 %55, !dbg !186
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !186
  %cusan_gepPtrInt = ptrtoint ptr %56 to i64, !dbg !186
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !186
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !186
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !186
  %cusan_dynOff11 = add i64 %cusan_dynOff, 41, !dbg !186
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff11, !dbg !186
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !186
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !186
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !186
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !186
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !186
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !186
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !186
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !186
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !186
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !186
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !186
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !186
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !186
  %cusan_isLocalShifted29 = lshr i64 %cusan_ptrInt, 48, !dbg !186
  %cusan_isLocal30 = and i64 %cusan_isLocalShifted29, 1, !dbg !186
  %cusan_dynOff31 = mul i64 %cusan_isLocal30, 8, !dbg !186
  %cusan_dynOff32 = add i64 %cusan_dynOff31, 41, !dbg !186
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !186
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !186
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !186
  %cusan_isLocali1 = trunc i64 %cusan_isLocal30 to i1, !dbg !186
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !186
  %cusan_tagPart33 = lshr i64 %cusan_ptrInt, %cusan_dynOff32, !dbg !186
  %cusan_tag34 = and i64 %cusan_tagPart33, 63, !dbg !186
  %cusan_alignMask = shl i64 8, %cusan_tag34, !dbg !186
  %cusan_alignMask35 = sub i64 %cusan_alignMask, 1, !dbg !186
  %cusan_alignMask36 = xor i64 %cusan_alignMask35, -1, !dbg !186
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask36, !dbg !186
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !186
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !186
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !186
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !186
  %cusan_isInvalid37 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !186
  %cusan_accessOff38 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !186
  %cusan_isInvalidLeft39 = icmp slt i64 %cusan_accessOff38, 8, !dbg !186
  %cusan_isInvalid40 = or i1 %cusan_isInvalid37, %cusan_isInvalidLeft39, !dbg !186
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid40, %cusan_isInvalidPtr, !dbg !186
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !186
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn41, label %mem.cont42, !dbg !186, !prof !18

mem.cont42:                                       ; preds = %cusan_warn41, %51
  %57 = load double, ptr %cusan_rawPtr, align 8, !dbg !186, !tbaa !30, !cusan_instrumented !13
  %58 = fcmp contract olt double %53, %57, !dbg !187
  %59 = select i1 %58, double %57, double %53, !dbg !187
  %60 = add nsw i32 %52, 1, !dbg !188
  %61 = icmp sgt i32 %52, %34, !dbg !184
  br i1 %61, label %.loopexit.loopexit, label %51, !dbg !184, !llvm.loop !189

.loopexit.loopexit:                               ; preds = %mem.cont42
  br label %.loopexit, !dbg !191

.loopexit:                                        ; preds = %.loopexit.loopexit, %45
  %62 = phi double [ %47, %45 ], [ %59, %.loopexit.loopexit ], !dbg !192
  %63 = add nsw i32 %46, 1, !dbg !191
  %64 = icmp sgt i32 %46, %30, !dbg !183
  br i1 %64, label %.loopexit4.loopexit, label %45, !dbg !183, !llvm.loop !193

.loopexit4.loopexit:                              ; preds = %.loopexit
  br label %.loopexit4, !dbg !195

.loopexit4:                                       ; preds = %.loopexit4.loopexit, %42
  %65 = phi double [ 0.000000e+00, %42 ], [ %62, %.loopexit4.loopexit ], !dbg !196
  %66 = fcmp contract olt double %65, 0.000000e+00, !dbg !195
  %67 = select i1 %66, double 0.000000e+00, double %65, !dbg !195
  %68 = shl nsw i32 %41, 8, !dbg !197
  %69 = add i32 %39, %68, !dbg !198
  %70 = sext i32 %69 to i64, !dbg !199
  %71 = getelementptr inbounds double, ptr %1, i64 %70, !dbg !199
  %cusan_origPtrInt12 = ptrtoint ptr %1 to i64, !dbg !200
  %cusan_gepPtrInt13 = ptrtoint ptr %71 to i64, !dbg !200
  %cusan_isLocalShifted14 = lshr i64 %cusan_origPtrInt12, 48, !dbg !200
  %cusan_isLocal15 = and i64 %cusan_isLocalShifted14, 1, !dbg !200
  %cusan_dynOff16 = mul i64 %cusan_isLocal15, 8, !dbg !200
  %cusan_dynOff17 = add i64 %cusan_dynOff16, 41, !dbg !200
  %cusan_tagPart18 = lshr i64 %cusan_origPtrInt12, %cusan_dynOff17, !dbg !200
  %cusan_tag19 = and i64 %cusan_tagPart18, 63, !dbg !200
  %cusan_shiftBaseSize20 = add i64 %cusan_tag19, 3, !dbg !200
  %cusan_leastBits21 = xor i64 %cusan_origPtrInt12, %cusan_gepPtrInt13, !dbg !200
  %cusan_isInvalid22 = lshr i64 %cusan_leastBits21, %cusan_shiftBaseSize20, !dbg !200
  %cusan_isInvalidCmp23 = icmp ugt i64 %cusan_isInvalid22, 0, !dbg !200
  %cusan_isInvalidZExt24 = zext i1 %cusan_isInvalidCmp23 to i64, !dbg !200
  %cusan_isInvalidShifted25 = shl i64 %cusan_isInvalidZExt24, 63, !dbg !200
  %cusan_newGEPInt26 = or i64 %cusan_gepPtrInt13, %cusan_isInvalidShifted25, !dbg !200
  %cusan_newGEP27 = inttoptr i64 %cusan_newGEPInt26 to ptr, !dbg !200
  %cusan_ptrInt43 = ptrtoint ptr %cusan_newGEP27 to i64, !dbg !200
  %cusan_isInvalidPtr44 = icmp uge i64 %cusan_ptrInt43, -9223372036854775808, !dbg !200
  %cusan_rawPtrInt45 = and i64 %cusan_ptrInt43, -1152640029630136321, !dbg !200
  %cusan_rawPtr46 = inttoptr i64 %cusan_rawPtrInt45 to ptr, !dbg !200
  %cusan_isLocalShifted47 = lshr i64 %cusan_ptrInt43, 48, !dbg !200
  %cusan_isLocal48 = and i64 %cusan_isLocalShifted47, 1, !dbg !200
  %cusan_dynOff49 = mul i64 %cusan_isLocal48, 8, !dbg !200
  %cusan_dynOff50 = add i64 %cusan_dynOff49, 41, !dbg !200
  %cusan_ptrEpoch51 = lshr i64 %cusan_ptrInt43, 54, !dbg !200
  %cusan_ptrEpochCast52 = trunc i64 %cusan_ptrEpoch51 to i8, !dbg !200
  %cusan_isEpochInvalid53 = icmp ugt i8 %cusan_ptrEpochCast52, %cusan_epochRem, !dbg !200
  %cusan_isLocali154 = trunc i64 %cusan_isLocal48 to i1, !dbg !200
  %cusan_isEpochInvalidOrPtr55 = and i1 %cusan_isEpochInvalid53, %cusan_isLocali154, !dbg !200
  %cusan_tagPart56 = lshr i64 %cusan_ptrInt43, %cusan_dynOff50, !dbg !200
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !200
  %cusan_alignMask58 = shl i64 8, %cusan_tag57, !dbg !200
  %cusan_alignMask59 = sub i64 %cusan_alignMask58, 1, !dbg !200
  %cusan_alignMask60 = xor i64 %cusan_alignMask59, -1, !dbg !200
  %cusan_alignedPtrInt61 = and i64 %cusan_rawPtrInt45, %cusan_alignMask60, !dbg !200
  %cusan_alignedPtr62 = inttoptr i64 %cusan_alignedPtrInt61 to ptr, !dbg !200
  %cusan_exactSize63 = load i64, ptr %cusan_alignedPtr62, align 8, !dbg !200
  %cusan_bound64 = add i64 %cusan_rawPtrInt45, 8, !dbg !200
  %cusan_sizeBound65 = add i64 %cusan_alignedPtrInt61, %cusan_exactSize63, !dbg !200
  %cusan_isInvalid66 = icmp ugt i64 %cusan_bound64, %cusan_sizeBound65, !dbg !200
  %cusan_accessOff67 = sub i64 %cusan_rawPtrInt45, %cusan_alignedPtrInt61, !dbg !200
  %cusan_isInvalidLeft68 = icmp slt i64 %cusan_accessOff67, 8, !dbg !200
  %cusan_isInvalid69 = or i1 %cusan_isInvalid66, %cusan_isInvalidLeft68, !dbg !200
  %cusan_isInvalidFinal70 = or i1 %cusan_isInvalid69, %cusan_isInvalidPtr44, !dbg !200
  %cusan_isInvalidOrEpoch71 = or i1 %cusan_isInvalidFinal70, %cusan_isEpochInvalidOrPtr55, !dbg !200
  br i1 %cusan_isInvalidOrEpoch71, label %cusan_warn72, label %mem.cont73, !dbg !200, !prof !18

mem.cont73:                                       ; preds = %cusan_warn72, %.loopexit4
  store double %67, ptr %cusan_rawPtr46, align 8, !dbg !200, !tbaa !30, !cusan_instrumented !13
  br label %72, !dbg !201

72:                                               ; preds = %mem.cont73, %40
  %73 = add nuw nsw i32 %41, 1, !dbg !202
  %74 = icmp eq i32 %73, %2, !dbg !175
  br i1 %74, label %.loopexit5.loopexit, label %40, !dbg !176, !llvm.loop !203

cusan_warn:                                       ; preds = %9
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !175, !cusan_instrumented !13
  br label %mem.cont, !dbg !175

cusan_warn41:                                     ; preds = %51
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !186, !cusan_instrumented !13
  br label %mem.cont42, !dbg !186

cusan_warn72:                                     ; preds = %.loopexit4
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !200, !cusan_instrumented !13
  br label %mem.cont73, !dbg !200
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z8pooling2PdS_iiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #0 !dbg !205 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !206
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !206
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !206
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !206
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !206
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !206
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !206
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !206
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !206
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !206
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !206
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !206
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !206
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !206
  %10 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !206
  %11 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !206
  %12 = add i32 %11, %10, !dbg !206
  %13 = add i32 %cusan_tid_x, %12, !dbg !206
  %14 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !206
  %15 = mul i32 %cusan_blk_z, %14, !dbg !206
  %16 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !206
  %17 = add i32 %16, %15, !dbg !206
  %18 = add i32 %cusan_blk_x, %17, !dbg !206
  %19 = mul i32 %18, %blockSize, !dbg !206
  %20 = add i32 %13, %19, !dbg !206
  %cusan_epochIdx = urem i32 %20, 524288, !dbg !206
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !206
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !206
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !206
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !206
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !206
  %21 = add i64 %cusan_lowerV, 1, !dbg !206
  %cusan_isInvalidRight = icmp ugt i64 %21, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !206
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !206
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !206
  %cusan_isInvalid38 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !206
  br i1 %cusan_isInvalid38, label %cusan_warn, label %mem.cont, !dbg !206, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %9
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !206
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !206
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !206
  %22 = icmp sgt i32 %2, 0, !dbg !206
  br i1 %22, label %23, label %.loopexit4, !dbg !207

23:                                               ; preds = %mem.cont
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !208
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !210
  %26 = and i32 %25, 1009
  %27 = icmp eq i32 %26, 1
  %28 = and i32 %24, 1009
  %29 = icmp eq i32 %28, 1
  %30 = and i1 %27, %29
  %31 = add nsw i32 %25, -1
  %32 = tail call i32 @llvm.umin.i32(i32 %25, i32 14)
  %33 = add nuw nsw i32 %32, 1
  %34 = icmp sgt i32 %31, %33
  %35 = add nsw i32 %24, -1
  %36 = tail call i32 @llvm.umin.i32(i32 %24, i32 14)
  %37 = add nuw nsw i32 %36, 1
  %38 = icmp sgt i32 %35, %37
  %39 = shl nuw nsw i32 %31, 2
  %40 = lshr exact i32 %35, 1
  %41 = add nuw i32 %39, %40, !dbg !207
  br label %42, !dbg !207

.loopexit4.loopexit:                              ; preds = %79
  br label %.loopexit4, !dbg !212

.loopexit4:                                       ; preds = %.loopexit4.loopexit, %mem.cont
  ret void, !dbg !212

42:                                               ; preds = %79, %23
  %43 = phi i32 [ 0, %23 ], [ %80, %79 ]
  br i1 %30, label %44, label %79, !dbg !213

44:                                               ; preds = %42
  br i1 %34, label %73, label %45, !dbg !214

45:                                               ; preds = %44
  %46 = shl nsw i32 %43, 8
  br label %47, !dbg !214

47:                                               ; preds = %.loopexit, %45
  %48 = phi i32 [ %31, %45 ], [ %68, %.loopexit ]
  %49 = phi double [ 0.000000e+00, %45 ], [ %67, %.loopexit ]
  %50 = phi i32 [ 0, %45 ], [ %66, %.loopexit ]
  br i1 %38, label %.loopexit, label %51, !dbg !215

51:                                               ; preds = %47
  %52 = shl nsw i32 %48, 4
  %53 = add nuw nsw i32 %52, %46
  br label %54, !dbg !215

54:                                               ; preds = %mem.cont52, %51
  %55 = phi i32 [ %35, %51 ], [ %64, %mem.cont52 ]
  %56 = phi double [ %49, %51 ], [ %62, %mem.cont52 ]
  %57 = phi i32 [ %50, %51 ], [ %63, %mem.cont52 ]
  %58 = add nuw nsw i32 %53, %55, !dbg !216
  %59 = zext nneg i32 %58 to i64, !dbg !217
  %60 = getelementptr inbounds nuw double, ptr %0, i64 %59, !dbg !217
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !217
  %cusan_gepPtrInt = ptrtoint ptr %60 to i64, !dbg !217
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !217
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !217
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !217
  %cusan_dynOff21 = add i64 %cusan_dynOff, 41, !dbg !217
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff21, !dbg !217
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !217
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !217
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !217
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !217
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !217
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !217
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !217
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !217
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !217
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !217
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !217
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !217
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !217
  %cusan_isLocalShifted39 = lshr i64 %cusan_ptrInt, 48, !dbg !217
  %cusan_isLocal40 = and i64 %cusan_isLocalShifted39, 1, !dbg !217
  %cusan_dynOff41 = mul i64 %cusan_isLocal40, 8, !dbg !217
  %cusan_dynOff42 = add i64 %cusan_dynOff41, 41, !dbg !217
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !217
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !217
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !217
  %cusan_isLocali1 = trunc i64 %cusan_isLocal40 to i1, !dbg !217
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !217
  %cusan_tagPart43 = lshr i64 %cusan_ptrInt, %cusan_dynOff42, !dbg !217
  %cusan_tag44 = and i64 %cusan_tagPart43, 63, !dbg !217
  %cusan_alignMask = shl i64 8, %cusan_tag44, !dbg !217
  %cusan_alignMask45 = sub i64 %cusan_alignMask, 1, !dbg !217
  %cusan_alignMask46 = xor i64 %cusan_alignMask45, -1, !dbg !217
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask46, !dbg !217
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !217
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !217
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !217
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !217
  %cusan_isInvalid47 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !217
  %cusan_accessOff48 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !217
  %cusan_isInvalidLeft49 = icmp slt i64 %cusan_accessOff48, 8, !dbg !217
  %cusan_isInvalid50 = or i1 %cusan_isInvalid47, %cusan_isInvalidLeft49, !dbg !217
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid50, %cusan_isInvalidPtr, !dbg !217
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !217
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn51, label %mem.cont52, !dbg !217, !prof !18

mem.cont52:                                       ; preds = %cusan_warn51, %54
  %61 = load double, ptr %cusan_rawPtr, align 8, !dbg !217, !tbaa !30, !cusan_instrumented !13
  %62 = fadd contract double %56, %61, !dbg !218
  %63 = add nsw i32 %57, 1, !dbg !219
  %64 = add nuw nsw i32 %55, 1, !dbg !220
  %65 = icmp sgt i32 %55, %36, !dbg !215
  br i1 %65, label %.loopexit.loopexit, label %54, !dbg !215, !llvm.loop !221

.loopexit.loopexit:                               ; preds = %mem.cont52
  br label %.loopexit, !dbg !223

.loopexit:                                        ; preds = %.loopexit.loopexit, %47
  %66 = phi i32 [ %50, %47 ], [ %63, %.loopexit.loopexit ], !dbg !224
  %67 = phi double [ %49, %47 ], [ %62, %.loopexit.loopexit ], !dbg !224
  %68 = add nuw nsw i32 %48, 1, !dbg !223
  %69 = icmp sgt i32 %48, %32, !dbg !214
  br i1 %69, label %70, label %47, !dbg !214, !llvm.loop !225

70:                                               ; preds = %.loopexit
  %.lcssa20 = phi i32 [ %66, %.loopexit ], !dbg !224
  %.lcssa = phi double [ %67, %.loopexit ], !dbg !224
  %71 = sitofp i32 %.lcssa20 to double, !dbg !227
  %72 = fdiv contract double %.lcssa, %71, !dbg !227
  br label %73, !dbg !227

73:                                               ; preds = %70, %44
  %74 = phi double [ 0x7FF8000000000000, %44 ], [ %72, %70 ], !dbg !228
  %75 = shl nsw i32 %43, 6, !dbg !229
  %76 = or disjoint i32 %75, %41
  %77 = zext nneg i32 %76 to i64, !dbg !230
  %78 = getelementptr inbounds nuw double, ptr %1, i64 %77, !dbg !230
  %cusan_origPtrInt22 = ptrtoint ptr %1 to i64, !dbg !231
  %cusan_gepPtrInt23 = ptrtoint ptr %78 to i64, !dbg !231
  %cusan_isLocalShifted24 = lshr i64 %cusan_origPtrInt22, 48, !dbg !231
  %cusan_isLocal25 = and i64 %cusan_isLocalShifted24, 1, !dbg !231
  %cusan_dynOff26 = mul i64 %cusan_isLocal25, 8, !dbg !231
  %cusan_dynOff27 = add i64 %cusan_dynOff26, 41, !dbg !231
  %cusan_tagPart28 = lshr i64 %cusan_origPtrInt22, %cusan_dynOff27, !dbg !231
  %cusan_tag29 = and i64 %cusan_tagPart28, 63, !dbg !231
  %cusan_shiftBaseSize30 = add i64 %cusan_tag29, 3, !dbg !231
  %cusan_leastBits31 = xor i64 %cusan_origPtrInt22, %cusan_gepPtrInt23, !dbg !231
  %cusan_isInvalid32 = lshr i64 %cusan_leastBits31, %cusan_shiftBaseSize30, !dbg !231
  %cusan_isInvalidCmp33 = icmp ugt i64 %cusan_isInvalid32, 0, !dbg !231
  %cusan_isInvalidZExt34 = zext i1 %cusan_isInvalidCmp33 to i64, !dbg !231
  %cusan_isInvalidShifted35 = shl i64 %cusan_isInvalidZExt34, 63, !dbg !231
  %cusan_newGEPInt36 = or i64 %cusan_gepPtrInt23, %cusan_isInvalidShifted35, !dbg !231
  %cusan_newGEP37 = inttoptr i64 %cusan_newGEPInt36 to ptr, !dbg !231
  %cusan_ptrInt53 = ptrtoint ptr %cusan_newGEP37 to i64, !dbg !231
  %cusan_isInvalidPtr54 = icmp uge i64 %cusan_ptrInt53, -9223372036854775808, !dbg !231
  %cusan_rawPtrInt55 = and i64 %cusan_ptrInt53, -1152640029630136321, !dbg !231
  %cusan_rawPtr56 = inttoptr i64 %cusan_rawPtrInt55 to ptr, !dbg !231
  %cusan_isLocalShifted57 = lshr i64 %cusan_ptrInt53, 48, !dbg !231
  %cusan_isLocal58 = and i64 %cusan_isLocalShifted57, 1, !dbg !231
  %cusan_dynOff59 = mul i64 %cusan_isLocal58, 8, !dbg !231
  %cusan_dynOff60 = add i64 %cusan_dynOff59, 41, !dbg !231
  %cusan_ptrEpoch61 = lshr i64 %cusan_ptrInt53, 54, !dbg !231
  %cusan_ptrEpochCast62 = trunc i64 %cusan_ptrEpoch61 to i8, !dbg !231
  %cusan_isEpochInvalid63 = icmp ugt i8 %cusan_ptrEpochCast62, %cusan_epochRem, !dbg !231
  %cusan_isLocali164 = trunc i64 %cusan_isLocal58 to i1, !dbg !231
  %cusan_isEpochInvalidOrPtr65 = and i1 %cusan_isEpochInvalid63, %cusan_isLocali164, !dbg !231
  %cusan_tagPart66 = lshr i64 %cusan_ptrInt53, %cusan_dynOff60, !dbg !231
  %cusan_tag67 = and i64 %cusan_tagPart66, 63, !dbg !231
  %cusan_alignMask68 = shl i64 8, %cusan_tag67, !dbg !231
  %cusan_alignMask69 = sub i64 %cusan_alignMask68, 1, !dbg !231
  %cusan_alignMask70 = xor i64 %cusan_alignMask69, -1, !dbg !231
  %cusan_alignedPtrInt71 = and i64 %cusan_rawPtrInt55, %cusan_alignMask70, !dbg !231
  %cusan_alignedPtr72 = inttoptr i64 %cusan_alignedPtrInt71 to ptr, !dbg !231
  %cusan_exactSize73 = load i64, ptr %cusan_alignedPtr72, align 8, !dbg !231
  %cusan_bound74 = add i64 %cusan_rawPtrInt55, 8, !dbg !231
  %cusan_sizeBound75 = add i64 %cusan_alignedPtrInt71, %cusan_exactSize73, !dbg !231
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound74, %cusan_sizeBound75, !dbg !231
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt55, %cusan_alignedPtrInt71, !dbg !231
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !231
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !231
  %cusan_isInvalidFinal80 = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr54, !dbg !231
  %cusan_isInvalidOrEpoch81 = or i1 %cusan_isInvalidFinal80, %cusan_isEpochInvalidOrPtr65, !dbg !231
  br i1 %cusan_isInvalidOrEpoch81, label %cusan_warn82, label %mem.cont83, !dbg !231, !prof !18

mem.cont83:                                       ; preds = %cusan_warn82, %73
  store double %74, ptr %cusan_rawPtr56, align 8, !dbg !231, !tbaa !30, !cusan_instrumented !13
  br label %79, !dbg !232

79:                                               ; preds = %mem.cont83, %42
  %80 = add nuw nsw i32 %43, 1, !dbg !233
  %81 = icmp eq i32 %80, %2, !dbg !206
  br i1 %81, label %.loopexit4.loopexit, label %42, !dbg !207, !llvm.loop !234

cusan_warn:                                       ; preds = %9
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !206, !cusan_instrumented !13
  br label %mem.cont, !dbg !206

cusan_warn51:                                     ; preds = %54
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !217, !cusan_instrumented !13
  br label %mem.cont52, !dbg !217

cusan_warn82:                                     ; preds = %73
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !231, !cusan_instrumented !13
  br label %mem.cont83, !dbg !231
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z8pooling3PdS_iiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #0 !dbg !236 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !237
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !237
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !237
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !237
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !237
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !237
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !237
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !237
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !237
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !237
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !237
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !237
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !237
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !237
  %10 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !237
  %11 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !237
  %12 = add i32 %11, %10, !dbg !237
  %13 = add i32 %cusan_tid_x, %12, !dbg !237
  %14 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !237
  %15 = mul i32 %cusan_blk_z, %14, !dbg !237
  %16 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !237
  %17 = add i32 %16, %15, !dbg !237
  %18 = add i32 %cusan_blk_x, %17, !dbg !237
  %19 = mul i32 %18, %blockSize, !dbg !237
  %20 = add i32 %13, %19, !dbg !237
  %cusan_epochIdx = urem i32 %20, 524288, !dbg !237
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !237
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !237
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !237
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !237
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !237
  %21 = add i64 %cusan_lowerV, 1, !dbg !237
  %cusan_isInvalidRight = icmp ugt i64 %21, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !237
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !237
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !237
  %cusan_isInvalid38 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !237
  br i1 %cusan_isInvalid38, label %cusan_warn, label %mem.cont, !dbg !237, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %9
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !237
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !237
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !237
  %22 = icmp sgt i32 %2, 0, !dbg !237
  br i1 %22, label %23, label %.loopexit4, !dbg !238

23:                                               ; preds = %mem.cont
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !239
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !241
  %26 = and i32 %25, 1017
  %27 = icmp eq i32 %26, 1
  %28 = and i32 %24, 1017
  %29 = icmp eq i32 %28, 1
  %30 = and i1 %27, %29
  %31 = add nsw i32 %25, -1
  %32 = tail call i32 @llvm.umin.i32(i32 %25, i32 6)
  %33 = add nuw nsw i32 %32, 1
  %34 = icmp sgt i32 %31, %33
  %35 = add nsw i32 %24, -1
  %36 = tail call i32 @llvm.umin.i32(i32 %24, i32 6)
  %37 = add nuw nsw i32 %36, 1
  %38 = icmp sgt i32 %35, %37
  %39 = shl nuw nsw i32 %31, 1
  %40 = lshr exact i32 %35, 1
  %41 = add nuw i32 %39, %40, !dbg !238
  br label %42, !dbg !238

.loopexit4.loopexit:                              ; preds = %79
  br label %.loopexit4, !dbg !243

.loopexit4:                                       ; preds = %.loopexit4.loopexit, %mem.cont
  ret void, !dbg !243

42:                                               ; preds = %79, %23
  %43 = phi i32 [ 0, %23 ], [ %80, %79 ]
  br i1 %30, label %44, label %79, !dbg !244

44:                                               ; preds = %42
  br i1 %34, label %73, label %45, !dbg !245

45:                                               ; preds = %44
  %46 = shl nsw i32 %43, 6
  br label %47, !dbg !245

47:                                               ; preds = %.loopexit, %45
  %48 = phi i32 [ %31, %45 ], [ %68, %.loopexit ]
  %49 = phi double [ 0.000000e+00, %45 ], [ %67, %.loopexit ]
  %50 = phi i32 [ 0, %45 ], [ %66, %.loopexit ]
  br i1 %38, label %.loopexit, label %51, !dbg !246

51:                                               ; preds = %47
  %52 = shl nsw i32 %48, 3
  %53 = add nuw nsw i32 %52, %46
  br label %54, !dbg !246

54:                                               ; preds = %mem.cont52, %51
  %55 = phi i32 [ %35, %51 ], [ %64, %mem.cont52 ]
  %56 = phi double [ %49, %51 ], [ %62, %mem.cont52 ]
  %57 = phi i32 [ %50, %51 ], [ %63, %mem.cont52 ]
  %58 = add nuw nsw i32 %53, %55, !dbg !247
  %59 = zext nneg i32 %58 to i64, !dbg !248
  %60 = getelementptr inbounds nuw double, ptr %0, i64 %59, !dbg !248
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !248
  %cusan_gepPtrInt = ptrtoint ptr %60 to i64, !dbg !248
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !248
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !248
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !248
  %cusan_dynOff21 = add i64 %cusan_dynOff, 41, !dbg !248
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff21, !dbg !248
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !248
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !248
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !248
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !248
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !248
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !248
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !248
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !248
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !248
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !248
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !248
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !248
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !248
  %cusan_isLocalShifted39 = lshr i64 %cusan_ptrInt, 48, !dbg !248
  %cusan_isLocal40 = and i64 %cusan_isLocalShifted39, 1, !dbg !248
  %cusan_dynOff41 = mul i64 %cusan_isLocal40, 8, !dbg !248
  %cusan_dynOff42 = add i64 %cusan_dynOff41, 41, !dbg !248
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !248
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !248
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !248
  %cusan_isLocali1 = trunc i64 %cusan_isLocal40 to i1, !dbg !248
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !248
  %cusan_tagPart43 = lshr i64 %cusan_ptrInt, %cusan_dynOff42, !dbg !248
  %cusan_tag44 = and i64 %cusan_tagPart43, 63, !dbg !248
  %cusan_alignMask = shl i64 8, %cusan_tag44, !dbg !248
  %cusan_alignMask45 = sub i64 %cusan_alignMask, 1, !dbg !248
  %cusan_alignMask46 = xor i64 %cusan_alignMask45, -1, !dbg !248
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask46, !dbg !248
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !248
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !248
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !248
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !248
  %cusan_isInvalid47 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !248
  %cusan_accessOff48 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !248
  %cusan_isInvalidLeft49 = icmp slt i64 %cusan_accessOff48, 8, !dbg !248
  %cusan_isInvalid50 = or i1 %cusan_isInvalid47, %cusan_isInvalidLeft49, !dbg !248
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid50, %cusan_isInvalidPtr, !dbg !248
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !248
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn51, label %mem.cont52, !dbg !248, !prof !18

mem.cont52:                                       ; preds = %cusan_warn51, %54
  %61 = load double, ptr %cusan_rawPtr, align 8, !dbg !248, !tbaa !30, !cusan_instrumented !13
  %62 = fadd contract double %56, %61, !dbg !249
  %63 = add nsw i32 %57, 1, !dbg !250
  %64 = add nuw nsw i32 %55, 1, !dbg !251
  %65 = icmp sgt i32 %55, %36, !dbg !246
  br i1 %65, label %.loopexit.loopexit, label %54, !dbg !246, !llvm.loop !252

.loopexit.loopexit:                               ; preds = %mem.cont52
  br label %.loopexit, !dbg !254

.loopexit:                                        ; preds = %.loopexit.loopexit, %47
  %66 = phi i32 [ %50, %47 ], [ %63, %.loopexit.loopexit ], !dbg !255
  %67 = phi double [ %49, %47 ], [ %62, %.loopexit.loopexit ], !dbg !255
  %68 = add nuw nsw i32 %48, 1, !dbg !254
  %69 = icmp sgt i32 %48, %32, !dbg !245
  br i1 %69, label %70, label %47, !dbg !245, !llvm.loop !256

70:                                               ; preds = %.loopexit
  %.lcssa20 = phi i32 [ %66, %.loopexit ], !dbg !255
  %.lcssa = phi double [ %67, %.loopexit ], !dbg !255
  %71 = sitofp i32 %.lcssa20 to double, !dbg !258
  %72 = fdiv contract double %.lcssa, %71, !dbg !258
  br label %73, !dbg !258

73:                                               ; preds = %70, %44
  %74 = phi double [ 0x7FF8000000000000, %44 ], [ %72, %70 ], !dbg !259
  %75 = shl nsw i32 %43, 4, !dbg !260
  %76 = or disjoint i32 %75, %41
  %77 = zext nneg i32 %76 to i64, !dbg !261
  %78 = getelementptr inbounds nuw double, ptr %1, i64 %77, !dbg !261
  %cusan_origPtrInt22 = ptrtoint ptr %1 to i64, !dbg !262
  %cusan_gepPtrInt23 = ptrtoint ptr %78 to i64, !dbg !262
  %cusan_isLocalShifted24 = lshr i64 %cusan_origPtrInt22, 48, !dbg !262
  %cusan_isLocal25 = and i64 %cusan_isLocalShifted24, 1, !dbg !262
  %cusan_dynOff26 = mul i64 %cusan_isLocal25, 8, !dbg !262
  %cusan_dynOff27 = add i64 %cusan_dynOff26, 41, !dbg !262
  %cusan_tagPart28 = lshr i64 %cusan_origPtrInt22, %cusan_dynOff27, !dbg !262
  %cusan_tag29 = and i64 %cusan_tagPart28, 63, !dbg !262
  %cusan_shiftBaseSize30 = add i64 %cusan_tag29, 3, !dbg !262
  %cusan_leastBits31 = xor i64 %cusan_origPtrInt22, %cusan_gepPtrInt23, !dbg !262
  %cusan_isInvalid32 = lshr i64 %cusan_leastBits31, %cusan_shiftBaseSize30, !dbg !262
  %cusan_isInvalidCmp33 = icmp ugt i64 %cusan_isInvalid32, 0, !dbg !262
  %cusan_isInvalidZExt34 = zext i1 %cusan_isInvalidCmp33 to i64, !dbg !262
  %cusan_isInvalidShifted35 = shl i64 %cusan_isInvalidZExt34, 63, !dbg !262
  %cusan_newGEPInt36 = or i64 %cusan_gepPtrInt23, %cusan_isInvalidShifted35, !dbg !262
  %cusan_newGEP37 = inttoptr i64 %cusan_newGEPInt36 to ptr, !dbg !262
  %cusan_ptrInt53 = ptrtoint ptr %cusan_newGEP37 to i64, !dbg !262
  %cusan_isInvalidPtr54 = icmp uge i64 %cusan_ptrInt53, -9223372036854775808, !dbg !262
  %cusan_rawPtrInt55 = and i64 %cusan_ptrInt53, -1152640029630136321, !dbg !262
  %cusan_rawPtr56 = inttoptr i64 %cusan_rawPtrInt55 to ptr, !dbg !262
  %cusan_isLocalShifted57 = lshr i64 %cusan_ptrInt53, 48, !dbg !262
  %cusan_isLocal58 = and i64 %cusan_isLocalShifted57, 1, !dbg !262
  %cusan_dynOff59 = mul i64 %cusan_isLocal58, 8, !dbg !262
  %cusan_dynOff60 = add i64 %cusan_dynOff59, 41, !dbg !262
  %cusan_ptrEpoch61 = lshr i64 %cusan_ptrInt53, 54, !dbg !262
  %cusan_ptrEpochCast62 = trunc i64 %cusan_ptrEpoch61 to i8, !dbg !262
  %cusan_isEpochInvalid63 = icmp ugt i8 %cusan_ptrEpochCast62, %cusan_epochRem, !dbg !262
  %cusan_isLocali164 = trunc i64 %cusan_isLocal58 to i1, !dbg !262
  %cusan_isEpochInvalidOrPtr65 = and i1 %cusan_isEpochInvalid63, %cusan_isLocali164, !dbg !262
  %cusan_tagPart66 = lshr i64 %cusan_ptrInt53, %cusan_dynOff60, !dbg !262
  %cusan_tag67 = and i64 %cusan_tagPart66, 63, !dbg !262
  %cusan_alignMask68 = shl i64 8, %cusan_tag67, !dbg !262
  %cusan_alignMask69 = sub i64 %cusan_alignMask68, 1, !dbg !262
  %cusan_alignMask70 = xor i64 %cusan_alignMask69, -1, !dbg !262
  %cusan_alignedPtrInt71 = and i64 %cusan_rawPtrInt55, %cusan_alignMask70, !dbg !262
  %cusan_alignedPtr72 = inttoptr i64 %cusan_alignedPtrInt71 to ptr, !dbg !262
  %cusan_exactSize73 = load i64, ptr %cusan_alignedPtr72, align 8, !dbg !262
  %cusan_bound74 = add i64 %cusan_rawPtrInt55, 8, !dbg !262
  %cusan_sizeBound75 = add i64 %cusan_alignedPtrInt71, %cusan_exactSize73, !dbg !262
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound74, %cusan_sizeBound75, !dbg !262
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt55, %cusan_alignedPtrInt71, !dbg !262
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !262
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !262
  %cusan_isInvalidFinal80 = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr54, !dbg !262
  %cusan_isInvalidOrEpoch81 = or i1 %cusan_isInvalidFinal80, %cusan_isEpochInvalidOrPtr65, !dbg !262
  br i1 %cusan_isInvalidOrEpoch81, label %cusan_warn82, label %mem.cont83, !dbg !262, !prof !18

mem.cont83:                                       ; preds = %cusan_warn82, %73
  store double %74, ptr %cusan_rawPtr56, align 8, !dbg !262, !tbaa !30, !cusan_instrumented !13
  br label %79, !dbg !263

79:                                               ; preds = %mem.cont83, %42
  %80 = add nuw nsw i32 %43, 1, !dbg !264
  %81 = icmp eq i32 %80, %2, !dbg !237
  br i1 %81, label %.loopexit4.loopexit, label %42, !dbg !238, !llvm.loop !265

cusan_warn:                                       ; preds = %9
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !237, !cusan_instrumented !13
  br label %mem.cont, !dbg !237

cusan_warn51:                                     ; preds = %54
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !248, !cusan_instrumented !13
  br label %mem.cont52, !dbg !248

cusan_warn82:                                     ; preds = %73
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !262, !cusan_instrumented !13
  br label %mem.cont83, !dbg !262
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #1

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
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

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
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #3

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
!7 = !DIFile(filename: "CN_cuda.cu", directory: "/home/john/nvidia/Tango/GPU/CifarNet")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "ExecuteFirstLayer", scope: !7, file: !7, line: 273, type: !12, scopeLine: 276, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 53, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 277, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 54, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 278, column: 11, scope: !11)
!22 = !DILocation(line: 279, column: 3, scope: !11)
!23 = !DILocation(line: 305, column: 1, scope: !11)
!24 = !DILocation(line: 281, column: 5, scope: !11)
!25 = !DILocation(line: 0, scope: !11)
!26 = !DILocation(line: 303, column: 28, scope: !11)
!27 = !DILocation(line: 303, column: 42, scope: !11)
!28 = !DILocation(line: 303, column: 5, scope: !11)
!29 = !DILocation(line: 303, column: 47, scope: !11)
!30 = !{!31, !31, i64 0}
!31 = !{!"double", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !DILocation(line: 279, column: 28, scope: !11)
!35 = !DILocation(line: 279, column: 21, scope: !11)
!36 = distinct !{!36, !22, !37, !38}
!37 = !DILocation(line: 304, column: 3, scope: !11)
!38 = !{!"llvm.loop.mustprogress"}
!39 = !DILocation(line: 282, column: 7, scope: !11)
!40 = !DILocation(line: 281, column: 38, scope: !11)
!41 = !DILocation(line: 281, column: 27, scope: !11)
!42 = distinct !{!42, !24, !43, !38}
!43 = !DILocation(line: 302, column: 5, scope: !11)
!44 = !DILocation(line: 286, column: 19, scope: !11)
!45 = !DILocation(line: 284, column: 25, scope: !11)
!46 = !DILocation(line: 285, column: 27, scope: !11)
!47 = !DILocation(line: 291, column: 65, scope: !11)
!48 = !DILocation(line: 291, column: 21, scope: !11)
!49 = !{!50, !50, i64 0}
!50 = !{!"int", !32, i64 0}
!51 = !DILocation(line: 293, column: 46, scope: !11)
!52 = !DILocation(line: 293, column: 25, scope: !11)
!53 = !DILocation(line: 292, column: 58, scope: !11)
!54 = !DILocation(line: 294, column: 21, scope: !11)
!55 = !DILocation(line: 296, column: 51, scope: !11)
!56 = !DILocation(line: 296, column: 25, scope: !11)
!57 = !DILocation(line: 295, column: 58, scope: !11)
!58 = !DILocation(line: 293, column: 56, scope: !11)
!59 = !DILocation(line: 297, column: 21, scope: !11)
!60 = !DILocation(line: 299, column: 51, scope: !11)
!61 = !DILocation(line: 299, column: 25, scope: !11)
!62 = !DILocation(line: 298, column: 58, scope: !11)
!63 = !DILocation(line: 296, column: 61, scope: !11)
!64 = !DILocation(line: 282, column: 40, scope: !11)
!65 = !DILocation(line: 282, column: 29, scope: !11)
!66 = distinct !{!66, !39, !67, !38}
!67 = !DILocation(line: 301, column: 7, scope: !11)
!68 = distinct !DISubprogram(name: "ExecuteSecondLayer", scope: !7, file: !7, line: 310, type: !12, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!69 = !DILocation(line: 53, column: 3, scope: !15, inlinedAt: !70)
!70 = distinct !DILocation(line: 314, column: 11, scope: !68)
!71 = !DILocation(line: 54, column: 3, scope: !20, inlinedAt: !72)
!72 = distinct !DILocation(line: 315, column: 11, scope: !68)
!73 = !DILocation(line: 316, column: 3, scope: !68)
!74 = !DILocation(line: 318, column: 5, scope: !68)
!75 = !DILocation(line: 348, column: 1, scope: !68)
!76 = !DILocation(line: 0, scope: !68)
!77 = !DILocation(line: 343, column: 18, scope: !68)
!78 = !DILocation(line: 345, column: 28, scope: !68)
!79 = !DILocation(line: 345, column: 42, scope: !68)
!80 = !DILocation(line: 345, column: 5, scope: !68)
!81 = !DILocation(line: 345, column: 47, scope: !68)
!82 = !DILocation(line: 316, column: 28, scope: !68)
!83 = !DILocation(line: 316, column: 21, scope: !68)
!84 = distinct !{!84, !73, !85, !38}
!85 = !DILocation(line: 347, column: 3, scope: !68)
!86 = !DILocation(line: 319, column: 13, scope: !68)
!87 = !DILocation(line: 322, column: 11, scope: !68)
!88 = !DILocation(line: 338, column: 20, scope: !68)
!89 = !DILocation(line: 339, column: 9, scope: !68)
!90 = !DILocation(line: 327, column: 25, scope: !68)
!91 = !DILocation(line: 332, column: 80, scope: !68)
!92 = !DILocation(line: 332, column: 27, scope: !68)
!93 = !DILocation(line: 334, column: 62, scope: !68)
!94 = !DILocation(line: 334, column: 27, scope: !68)
!95 = !DILocation(line: 333, column: 62, scope: !68)
!96 = !DILocation(line: 322, column: 44, scope: !68)
!97 = !DILocation(line: 322, column: 33, scope: !68)
!98 = distinct !{!98, !87, !99, !38}
!99 = !DILocation(line: 337, column: 11, scope: !68)
!100 = !DILocation(line: 318, column: 30, scope: !68)
!101 = !DILocation(line: 318, column: 23, scope: !68)
!102 = distinct !{!102, !74, !103, !38}
!103 = !DILocation(line: 341, column: 5, scope: !68)
!104 = distinct !DISubprogram(name: "ExecuteThirdLayer", scope: !7, file: !7, line: 353, type: !12, scopeLine: 355, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!105 = !DILocation(line: 53, column: 3, scope: !15, inlinedAt: !106)
!106 = distinct !DILocation(line: 357, column: 11, scope: !104)
!107 = !DILocation(line: 54, column: 3, scope: !20, inlinedAt: !108)
!108 = distinct !DILocation(line: 358, column: 11, scope: !104)
!109 = !DILocation(line: 359, column: 3, scope: !104)
!110 = !DILocation(line: 361, column: 5, scope: !104)
!111 = !DILocation(line: 391, column: 1, scope: !104)
!112 = !DILocation(line: 0, scope: !104)
!113 = !DILocation(line: 386, column: 18, scope: !104)
!114 = !DILocation(line: 388, column: 27, scope: !104)
!115 = !DILocation(line: 388, column: 39, scope: !104)
!116 = !DILocation(line: 388, column: 5, scope: !104)
!117 = !DILocation(line: 388, column: 44, scope: !104)
!118 = !DILocation(line: 359, column: 28, scope: !104)
!119 = !DILocation(line: 359, column: 21, scope: !104)
!120 = distinct !{!120, !109, !121, !38}
!121 = !DILocation(line: 390, column: 3, scope: !104)
!122 = !DILocation(line: 362, column: 13, scope: !104)
!123 = !DILocation(line: 365, column: 11, scope: !104)
!124 = !DILocation(line: 381, column: 20, scope: !104)
!125 = !DILocation(line: 382, column: 9, scope: !104)
!126 = !DILocation(line: 370, column: 25, scope: !104)
!127 = !DILocation(line: 375, column: 77, scope: !104)
!128 = !DILocation(line: 375, column: 27, scope: !104)
!129 = !DILocation(line: 377, column: 62, scope: !104)
!130 = !DILocation(line: 377, column: 27, scope: !104)
!131 = !DILocation(line: 376, column: 62, scope: !104)
!132 = !DILocation(line: 365, column: 44, scope: !104)
!133 = !DILocation(line: 365, column: 33, scope: !104)
!134 = distinct !{!134, !123, !135, !38}
!135 = !DILocation(line: 380, column: 11, scope: !104)
!136 = !DILocation(line: 361, column: 30, scope: !104)
!137 = !DILocation(line: 361, column: 23, scope: !104)
!138 = distinct !{!138, !110, !139, !38}
!139 = !DILocation(line: 384, column: 5, scope: !104)
!140 = distinct !DISubprogram(name: "ExecuteFourthLayer", scope: !7, file: !7, line: 396, type: !12, scopeLine: 398, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!141 = !DILocation(line: 53, column: 3, scope: !15, inlinedAt: !142)
!142 = distinct !DILocation(line: 399, column: 11, scope: !140)
!143 = !DILocation(line: 402, column: 5, scope: !140)
!144 = !DILocation(line: 403, column: 7, scope: !140)
!145 = !DILocation(line: 406, column: 15, scope: !140)
!146 = !DILocation(line: 407, column: 15, scope: !140)
!147 = !DILocation(line: 406, column: 59, scope: !140)
!148 = !DILocation(line: 405, column: 18, scope: !140)
!149 = !DILocation(line: 402, column: 30, scope: !140)
!150 = !DILocation(line: 402, column: 23, scope: !140)
!151 = distinct !{!151, !143, !152, !38}
!152 = !DILocation(line: 410, column: 5, scope: !140)
!153 = !DILocation(line: 411, column: 5, scope: !140)
!154 = !DILocation(line: 411, column: 24, scope: !140)
!155 = !DILocation(line: 414, column: 1, scope: !140)
!156 = distinct !DISubprogram(name: "ExecuteFifthLayer", scope: !7, file: !7, line: 419, type: !12, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!157 = !DILocation(line: 53, column: 3, scope: !15, inlinedAt: !158)
!158 = distinct !DILocation(line: 422, column: 11, scope: !156)
!159 = !DILocation(line: 423, column: 9, scope: !156)
!160 = !DILocation(line: 425, column: 5, scope: !156)
!161 = !DILocation(line: 426, column: 14, scope: !156)
!162 = !DILocation(line: 428, column: 5, scope: !156)
!163 = !DILocation(line: 428, column: 24, scope: !156)
!164 = !DILocation(line: 430, column: 3, scope: !156)
!165 = !DILocation(line: 426, column: 17, scope: !156)
!166 = !DILocation(line: 426, column: 59, scope: !156)
!167 = !DILocation(line: 426, column: 38, scope: !156)
!168 = !DILocation(line: 426, column: 36, scope: !156)
!169 = !DILocation(line: 425, column: 30, scope: !156)
!170 = !DILocation(line: 425, column: 23, scope: !156)
!171 = distinct !{!171, !160, !172, !38}
!172 = !DILocation(line: 427, column: 5, scope: !156)
!173 = !DILocation(line: 431, column: 1, scope: !156)
!174 = distinct !DISubprogram(name: "pooling1", scope: !7, file: !7, line: 436, type: !12, scopeLine: 438, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!175 = !DILocation(line: 443, column: 33, scope: !174)
!176 = !DILocation(line: 443, column: 5, scope: !174)
!177 = !DILocation(line: 54, column: 3, scope: !20, inlinedAt: !178)
!178 = distinct !DILocation(line: 440, column: 13, scope: !174)
!179 = !DILocation(line: 53, column: 3, scope: !15, inlinedAt: !180)
!180 = distinct !DILocation(line: 439, column: 13, scope: !174)
!181 = !DILocation(line: 467, column: 1, scope: !174)
!182 = !DILocation(line: 444, column: 19, scope: !174)
!183 = !DILocation(line: 446, column: 11, scope: !174)
!184 = !DILocation(line: 449, column: 13, scope: !174)
!185 = !DILocation(line: 452, column: 72, scope: !174)
!186 = !DILocation(line: 452, column: 27, scope: !174)
!187 = !DILocation(line: 452, column: 23, scope: !174)
!188 = !DILocation(line: 449, column: 50, scope: !174)
!189 = distinct !{!189, !184, !190, !38}
!190 = !DILocation(line: 454, column: 13, scope: !174)
!191 = !DILocation(line: 446, column: 48, scope: !174)
!192 = !DILocation(line: 0, scope: !174)
!193 = distinct !{!193, !183, !194, !38}
!194 = !DILocation(line: 455, column: 11, scope: !174)
!195 = !DILocation(line: 457, column: 19, scope: !174)
!196 = !DILocation(line: 441, column: 10, scope: !174)
!197 = !DILocation(line: 459, column: 39, scope: !174)
!198 = !DILocation(line: 459, column: 60, scope: !174)
!199 = !DILocation(line: 459, column: 11, scope: !174)
!200 = !DILocation(line: 459, column: 77, scope: !174)
!201 = !DILocation(line: 463, column: 9, scope: !174)
!202 = !DILocation(line: 443, column: 46, scope: !174)
!203 = distinct !{!203, !176, !204, !38}
!204 = !DILocation(line: 465, column: 5, scope: !174)
!205 = distinct !DISubprogram(name: "pooling2", scope: !7, file: !7, line: 472, type: !12, scopeLine: 474, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!206 = !DILocation(line: 480, column: 33, scope: !205)
!207 = !DILocation(line: 480, column: 5, scope: !205)
!208 = !DILocation(line: 54, column: 3, scope: !20, inlinedAt: !209)
!209 = distinct !DILocation(line: 478, column: 13, scope: !205)
!210 = !DILocation(line: 53, column: 3, scope: !15, inlinedAt: !211)
!211 = distinct !DILocation(line: 477, column: 13, scope: !205)
!212 = !DILocation(line: 501, column: 1, scope: !205)
!213 = !DILocation(line: 481, column: 26, scope: !205)
!214 = !DILocation(line: 483, column: 11, scope: !205)
!215 = !DILocation(line: 486, column: 13, scope: !205)
!216 = !DILocation(line: 489, column: 67, scope: !205)
!217 = !DILocation(line: 489, column: 22, scope: !205)
!218 = !DILocation(line: 489, column: 19, scope: !205)
!219 = !DILocation(line: 490, column: 29, scope: !205)
!220 = !DILocation(line: 486, column: 50, scope: !205)
!221 = distinct !{!221, !215, !222, !38}
!222 = !DILocation(line: 491, column: 13, scope: !205)
!223 = !DILocation(line: 483, column: 48, scope: !205)
!224 = !DILocation(line: 0, scope: !205)
!225 = distinct !{!225, !214, !226, !38}
!226 = !DILocation(line: 492, column: 11, scope: !205)
!227 = !DILocation(line: 494, column: 21, scope: !205)
!228 = !DILocation(line: 494, column: 19, scope: !205)
!229 = !DILocation(line: 493, column: 38, scope: !205)
!230 = !DILocation(line: 493, column: 11, scope: !205)
!231 = !DILocation(line: 493, column: 75, scope: !205)
!232 = !DILocation(line: 497, column: 9, scope: !205)
!233 = !DILocation(line: 480, column: 46, scope: !205)
!234 = distinct !{!234, !207, !235, !38}
!235 = !DILocation(line: 499, column: 5, scope: !205)
!236 = distinct !DISubprogram(name: "pooling3", scope: !7, file: !7, line: 506, type: !12, scopeLine: 508, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!237 = !DILocation(line: 514, column: 33, scope: !236)
!238 = !DILocation(line: 514, column: 5, scope: !236)
!239 = !DILocation(line: 54, column: 3, scope: !20, inlinedAt: !240)
!240 = distinct !DILocation(line: 512, column: 13, scope: !236)
!241 = !DILocation(line: 53, column: 3, scope: !15, inlinedAt: !242)
!242 = distinct !DILocation(line: 511, column: 13, scope: !236)
!243 = !DILocation(line: 536, column: 1, scope: !236)
!244 = !DILocation(line: 515, column: 26, scope: !236)
!245 = !DILocation(line: 517, column: 11, scope: !236)
!246 = !DILocation(line: 520, column: 13, scope: !236)
!247 = !DILocation(line: 523, column: 66, scope: !236)
!248 = !DILocation(line: 523, column: 24, scope: !236)
!249 = !DILocation(line: 523, column: 19, scope: !236)
!250 = !DILocation(line: 524, column: 20, scope: !236)
!251 = !DILocation(line: 520, column: 50, scope: !236)
!252 = distinct !{!252, !246, !253, !38}
!253 = !DILocation(line: 525, column: 13, scope: !236)
!254 = !DILocation(line: 517, column: 48, scope: !236)
!255 = !DILocation(line: 0, scope: !236)
!256 = distinct !{!256, !245, !257, !38}
!257 = !DILocation(line: 526, column: 11, scope: !236)
!258 = !DILocation(line: 528, column: 21, scope: !236)
!259 = !DILocation(line: 528, column: 19, scope: !236)
!260 = !DILocation(line: 527, column: 38, scope: !236)
!261 = !DILocation(line: 527, column: 11, scope: !236)
!262 = !DILocation(line: 527, column: 75, scope: !236)
!263 = !DILocation(line: 532, column: 9, scope: !236)
!264 = !DILocation(line: 514, column: 46, scope: !236)
!265 = distinct !{!265, !238, !266, !38}
!266 = !DILocation(line: 534, column: 5, scope: !236)
