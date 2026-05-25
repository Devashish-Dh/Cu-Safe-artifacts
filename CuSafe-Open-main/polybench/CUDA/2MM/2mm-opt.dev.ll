; ModuleID = '2mm.dev.ll'
source_filename = "2mm.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mm2_kernel1iiiiffPfS_S_(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4, float noundef %5, ptr noundef writeonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8) local_unnamed_addr #0 !dbg !11 {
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
  %10 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %11 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %12 = add i32 %11, %10, !dbg !14
  %13 = add i32 %cusan_tid_x, %12, !dbg !14
  %14 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %15 = mul i32 %cusan_blk_z, %14, !dbg !14
  %16 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %17 = add i32 %16, %15, !dbg !14
  %18 = add i32 %cusan_blk_x, %17, !dbg !14
  %19 = mul i32 %18, %blockSize, !dbg !14
  %20 = add i32 %13, %19, !dbg !14
  %cusan_epochIdx = urem i32 %20, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %21 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %21, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid105 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid105, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %9
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %24 = mul i32 %22, %23, !dbg !22
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %26 = add i32 %24, %25, !dbg !26
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !27
  %28 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !30
  %29 = mul nuw nsw i32 %27, %28, !dbg !33
  %30 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !34
  %31 = add nuw nsw i32 %29, %30, !dbg !37
  %32 = icmp slt i32 %31, %0, !dbg !38
  %33 = icmp slt i32 %26, %1
  %34 = and i1 %32, %33, !dbg !39
  br i1 %34, label %35, label %92, !dbg !39

35:                                               ; preds = %mem.cont
  %36 = shl nsw i32 %31, 12, !dbg !40
  %37 = add nsw i32 %36, %26, !dbg !41
  %38 = sext i32 %37 to i64, !dbg !42
  %39 = getelementptr inbounds float, ptr %6, i64 %38, !dbg !42
  %cusan_origPtrInt = ptrtoint ptr %6 to i64, !dbg !43
  %cusan_gepPtrInt = ptrtoint ptr %39 to i64, !dbg !43
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !43
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !43
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !43
  %cusan_dynOff8 = add i64 %cusan_dynOff, 41, !dbg !43
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff8, !dbg !43
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !43
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !43
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !43
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !43
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !43
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !43
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !43
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !43
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !43
  %cusan_ptrInt = ptrtoint ptr %39 to i64, !dbg !43
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !43
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !43
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !43
  %cusan_isLocalShifted106 = lshr i64 %cusan_ptrInt, 48, !dbg !43
  %cusan_isLocal107 = and i64 %cusan_isLocalShifted106, 1, !dbg !43
  %cusan_dynOff108 = mul i64 %cusan_isLocal107, 8, !dbg !43
  %cusan_dynOff109 = add i64 %cusan_dynOff108, 41, !dbg !43
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !43
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !43
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !43
  %cusan_isLocali1 = trunc i64 %cusan_isLocal107 to i1, !dbg !43
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !43
  %cusan_tagPart110 = lshr i64 %cusan_ptrInt, %cusan_dynOff109, !dbg !43
  %cusan_tag111 = and i64 %cusan_tagPart110, 63, !dbg !43
  %cusan_alignMask = shl i64 8, %cusan_tag111, !dbg !43
  %cusan_alignMask112 = sub i64 %cusan_alignMask, 1, !dbg !43
  %cusan_alignMask113 = xor i64 %cusan_alignMask112, -1, !dbg !43
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask113, !dbg !43
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !43
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !43
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !43
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !43
  %cusan_isInvalid114 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !43
  %cusan_accessOff115 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !43
  %cusan_isInvalidLeft116 = icmp slt i64 %cusan_accessOff115, 8, !dbg !43
  %cusan_isInvalid117 = or i1 %cusan_isInvalid114, %cusan_isInvalidLeft116, !dbg !43
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid117, %cusan_isInvalidPtr, !dbg !43
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !43
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn118, label %mem.cont119, !dbg !43, !prof !18

mem.cont119:                                      ; preds = %cusan_warn118, %35
  store float 0.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !43, !tbaa !44, !cusan_instrumented !13
  %40 = icmp sgt i32 %2, 0, !dbg !48
  br i1 %40, label %41, label %92, !dbg !49

41:                                               ; preds = %mem.cont119
  %42 = and i32 %2, 1, !dbg !49
  %43 = icmp eq i32 %2, 1, !dbg !49
  br i1 %43, label %.loopexit, label %44, !dbg !49

44:                                               ; preds = %41
  %45 = and i32 %2, 2147483646, !dbg !49
  br label %46, !dbg !49

46:                                               ; preds = %mem.cont305, %44
  %47 = phi float [ 0.000000e+00, %44 ], [ %73, %mem.cont305 ], !dbg !50
  %48 = phi i32 [ 0, %44 ], [ %74, %mem.cont305 ]
  %49 = add nuw nsw i32 %48, %36, !dbg !50
  %50 = zext nneg i32 %49 to i64, !dbg !51
  %51 = getelementptr inbounds nuw float, ptr %7, i64 %50, !dbg !51
  %cusan_origPtrInt9 = ptrtoint ptr %7 to i64, !dbg !51
  %cusan_gepPtrInt10 = ptrtoint ptr %51 to i64, !dbg !51
  %cusan_isLocalShifted11 = lshr i64 %cusan_origPtrInt9, 48, !dbg !51
  %cusan_isLocal12 = and i64 %cusan_isLocalShifted11, 1, !dbg !51
  %cusan_dynOff13 = mul i64 %cusan_isLocal12, 8, !dbg !51
  %cusan_dynOff14 = add i64 %cusan_dynOff13, 41, !dbg !51
  %cusan_tagPart15 = lshr i64 %cusan_origPtrInt9, %cusan_dynOff14, !dbg !51
  %cusan_tag16 = and i64 %cusan_tagPart15, 63, !dbg !51
  %cusan_shiftBaseSize17 = add i64 %cusan_tag16, 3, !dbg !51
  %cusan_leastBits18 = xor i64 %cusan_origPtrInt9, %cusan_gepPtrInt10, !dbg !51
  %cusan_isInvalid19 = lshr i64 %cusan_leastBits18, %cusan_shiftBaseSize17, !dbg !51
  %cusan_isInvalidCmp20 = icmp ugt i64 %cusan_isInvalid19, 0, !dbg !51
  %cusan_isInvalidZExt21 = zext i1 %cusan_isInvalidCmp20 to i64, !dbg !51
  %cusan_isInvalidShifted22 = shl i64 %cusan_isInvalidZExt21, 63, !dbg !51
  %cusan_newGEPInt23 = or i64 %cusan_gepPtrInt10, %cusan_isInvalidShifted22, !dbg !51
  %cusan_newGEP24 = inttoptr i64 %cusan_newGEPInt23 to ptr, !dbg !51
  %cusan_ptrInt120 = ptrtoint ptr %cusan_newGEP24 to i64, !dbg !51
  %cusan_isInvalidPtr121 = icmp uge i64 %cusan_ptrInt120, -9223372036854775808, !dbg !51
  %cusan_rawPtrInt122 = and i64 %cusan_ptrInt120, -1152640029630136321, !dbg !51
  %cusan_rawPtr123 = inttoptr i64 %cusan_rawPtrInt122 to ptr, !dbg !51
  %cusan_isLocalShifted124 = lshr i64 %cusan_ptrInt120, 48, !dbg !51
  %cusan_isLocal125 = and i64 %cusan_isLocalShifted124, 1, !dbg !51
  %cusan_dynOff126 = mul i64 %cusan_isLocal125, 8, !dbg !51
  %cusan_dynOff127 = add i64 %cusan_dynOff126, 41, !dbg !51
  %cusan_ptrEpoch128 = lshr i64 %cusan_ptrInt120, 54, !dbg !51
  %cusan_ptrEpochCast129 = trunc i64 %cusan_ptrEpoch128 to i8, !dbg !51
  %cusan_isEpochInvalid130 = icmp ugt i8 %cusan_ptrEpochCast129, %cusan_epochRem, !dbg !51
  %cusan_isLocali1131 = trunc i64 %cusan_isLocal125 to i1, !dbg !51
  %cusan_isEpochInvalidOrPtr132 = and i1 %cusan_isEpochInvalid130, %cusan_isLocali1131, !dbg !51
  %cusan_tagPart133 = lshr i64 %cusan_ptrInt120, %cusan_dynOff127, !dbg !51
  %cusan_tag134 = and i64 %cusan_tagPart133, 63, !dbg !51
  %cusan_alignMask135 = shl i64 8, %cusan_tag134, !dbg !51
  %cusan_alignMask136 = sub i64 %cusan_alignMask135, 1, !dbg !51
  %cusan_alignMask137 = xor i64 %cusan_alignMask136, -1, !dbg !51
  %cusan_alignedPtrInt138 = and i64 %cusan_rawPtrInt122, %cusan_alignMask137, !dbg !51
  %cusan_alignedPtr139 = inttoptr i64 %cusan_alignedPtrInt138 to ptr, !dbg !51
  %cusan_exactSize140 = load i64, ptr %cusan_alignedPtr139, align 8, !dbg !51
  %cusan_bound141 = add i64 %cusan_rawPtrInt122, 4, !dbg !51
  %cusan_sizeBound142 = add i64 %cusan_alignedPtrInt138, %cusan_exactSize140, !dbg !51
  %cusan_isInvalid143 = icmp ugt i64 %cusan_bound141, %cusan_sizeBound142, !dbg !51
  %cusan_accessOff144 = sub i64 %cusan_rawPtrInt122, %cusan_alignedPtrInt138, !dbg !51
  %cusan_isInvalidLeft145 = icmp slt i64 %cusan_accessOff144, 8, !dbg !51
  %cusan_isInvalid146 = or i1 %cusan_isInvalid143, %cusan_isInvalidLeft145, !dbg !51
  %cusan_isInvalidFinal147 = or i1 %cusan_isInvalid146, %cusan_isInvalidPtr121, !dbg !51
  %cusan_isInvalidOrEpoch148 = or i1 %cusan_isInvalidFinal147, %cusan_isEpochInvalidOrPtr132, !dbg !51
  br i1 %cusan_isInvalidOrEpoch148, label %cusan_warn149, label %mem.cont150, !dbg !51, !prof !18

mem.cont150:                                      ; preds = %cusan_warn149, %46
  %52 = load float, ptr %cusan_rawPtr123, align 4, !dbg !51, !tbaa !44, !cusan_instrumented !13
  %53 = fmul contract float %4, %52, !dbg !52
  %54 = shl nsw i32 %48, 12, !dbg !53
  %55 = add nsw i32 %54, %26, !dbg !54
  %56 = sext i32 %55 to i64, !dbg !55
  %57 = getelementptr inbounds float, ptr %8, i64 %56, !dbg !55
  %cusan_origPtrInt25 = ptrtoint ptr %8 to i64, !dbg !55
  %cusan_gepPtrInt26 = ptrtoint ptr %57 to i64, !dbg !55
  %cusan_isLocalShifted27 = lshr i64 %cusan_origPtrInt25, 48, !dbg !55
  %cusan_isLocal28 = and i64 %cusan_isLocalShifted27, 1, !dbg !55
  %cusan_dynOff29 = mul i64 %cusan_isLocal28, 8, !dbg !55
  %cusan_dynOff30 = add i64 %cusan_dynOff29, 41, !dbg !55
  %cusan_tagPart31 = lshr i64 %cusan_origPtrInt25, %cusan_dynOff30, !dbg !55
  %cusan_tag32 = and i64 %cusan_tagPart31, 63, !dbg !55
  %cusan_shiftBaseSize33 = add i64 %cusan_tag32, 3, !dbg !55
  %cusan_leastBits34 = xor i64 %cusan_origPtrInt25, %cusan_gepPtrInt26, !dbg !55
  %cusan_isInvalid35 = lshr i64 %cusan_leastBits34, %cusan_shiftBaseSize33, !dbg !55
  %cusan_isInvalidCmp36 = icmp ugt i64 %cusan_isInvalid35, 0, !dbg !55
  %cusan_isInvalidZExt37 = zext i1 %cusan_isInvalidCmp36 to i64, !dbg !55
  %cusan_isInvalidShifted38 = shl i64 %cusan_isInvalidZExt37, 63, !dbg !55
  %cusan_newGEPInt39 = or i64 %cusan_gepPtrInt26, %cusan_isInvalidShifted38, !dbg !55
  %cusan_newGEP40 = inttoptr i64 %cusan_newGEPInt39 to ptr, !dbg !55
  %cusan_ptrInt151 = ptrtoint ptr %cusan_newGEP40 to i64, !dbg !55
  %cusan_isInvalidPtr152 = icmp uge i64 %cusan_ptrInt151, -9223372036854775808, !dbg !55
  %cusan_rawPtrInt153 = and i64 %cusan_ptrInt151, -1152640029630136321, !dbg !55
  %cusan_rawPtr154 = inttoptr i64 %cusan_rawPtrInt153 to ptr, !dbg !55
  %cusan_isLocalShifted155 = lshr i64 %cusan_ptrInt151, 48, !dbg !55
  %cusan_isLocal156 = and i64 %cusan_isLocalShifted155, 1, !dbg !55
  %cusan_dynOff157 = mul i64 %cusan_isLocal156, 8, !dbg !55
  %cusan_dynOff158 = add i64 %cusan_dynOff157, 41, !dbg !55
  %cusan_ptrEpoch159 = lshr i64 %cusan_ptrInt151, 54, !dbg !55
  %cusan_ptrEpochCast160 = trunc i64 %cusan_ptrEpoch159 to i8, !dbg !55
  %cusan_isEpochInvalid161 = icmp ugt i8 %cusan_ptrEpochCast160, %cusan_epochRem, !dbg !55
  %cusan_isLocali1162 = trunc i64 %cusan_isLocal156 to i1, !dbg !55
  %cusan_isEpochInvalidOrPtr163 = and i1 %cusan_isEpochInvalid161, %cusan_isLocali1162, !dbg !55
  %cusan_tagPart164 = lshr i64 %cusan_ptrInt151, %cusan_dynOff158, !dbg !55
  %cusan_tag165 = and i64 %cusan_tagPart164, 63, !dbg !55
  %cusan_alignMask166 = shl i64 8, %cusan_tag165, !dbg !55
  %cusan_alignMask167 = sub i64 %cusan_alignMask166, 1, !dbg !55
  %cusan_alignMask168 = xor i64 %cusan_alignMask167, -1, !dbg !55
  %cusan_alignedPtrInt169 = and i64 %cusan_rawPtrInt153, %cusan_alignMask168, !dbg !55
  %cusan_alignedPtr170 = inttoptr i64 %cusan_alignedPtrInt169 to ptr, !dbg !55
  %cusan_exactSize171 = load i64, ptr %cusan_alignedPtr170, align 8, !dbg !55
  %cusan_bound172 = add i64 %cusan_rawPtrInt153, 4, !dbg !55
  %cusan_sizeBound173 = add i64 %cusan_alignedPtrInt169, %cusan_exactSize171, !dbg !55
  %cusan_isInvalid174 = icmp ugt i64 %cusan_bound172, %cusan_sizeBound173, !dbg !55
  %cusan_accessOff175 = sub i64 %cusan_rawPtrInt153, %cusan_alignedPtrInt169, !dbg !55
  %cusan_isInvalidLeft176 = icmp slt i64 %cusan_accessOff175, 8, !dbg !55
  %cusan_isInvalid177 = or i1 %cusan_isInvalid174, %cusan_isInvalidLeft176, !dbg !55
  %cusan_isInvalidFinal178 = or i1 %cusan_isInvalid177, %cusan_isInvalidPtr152, !dbg !55
  %cusan_isInvalidOrEpoch179 = or i1 %cusan_isInvalidFinal178, %cusan_isEpochInvalidOrPtr163, !dbg !55
  br i1 %cusan_isInvalidOrEpoch179, label %cusan_warn180, label %mem.cont181, !dbg !55, !prof !18

mem.cont181:                                      ; preds = %cusan_warn180, %mem.cont150
  %58 = load float, ptr %cusan_rawPtr154, align 4, !dbg !55, !tbaa !44, !cusan_instrumented !13
  %59 = fmul contract float %53, %58, !dbg !56
  %60 = fadd contract float %47, %59, !dbg !57
  %cusan_ptrInt182 = ptrtoint ptr %39 to i64, !dbg !57
  %cusan_isInvalidPtr183 = icmp uge i64 %cusan_ptrInt182, -9223372036854775808, !dbg !57
  %cusan_rawPtrInt184 = and i64 %cusan_ptrInt182, -1152640029630136321, !dbg !57
  %cusan_rawPtr185 = inttoptr i64 %cusan_rawPtrInt184 to ptr, !dbg !57
  %cusan_isLocalShifted186 = lshr i64 %cusan_ptrInt182, 48, !dbg !57
  %cusan_isLocal187 = and i64 %cusan_isLocalShifted186, 1, !dbg !57
  %cusan_dynOff188 = mul i64 %cusan_isLocal187, 8, !dbg !57
  %cusan_dynOff189 = add i64 %cusan_dynOff188, 41, !dbg !57
  %cusan_ptrEpoch190 = lshr i64 %cusan_ptrInt182, 54, !dbg !57
  %cusan_ptrEpochCast191 = trunc i64 %cusan_ptrEpoch190 to i8, !dbg !57
  %cusan_isEpochInvalid192 = icmp ugt i8 %cusan_ptrEpochCast191, %cusan_epochRem, !dbg !57
  %cusan_isLocali1193 = trunc i64 %cusan_isLocal187 to i1, !dbg !57
  %cusan_isEpochInvalidOrPtr194 = and i1 %cusan_isEpochInvalid192, %cusan_isLocali1193, !dbg !57
  %cusan_tagPart195 = lshr i64 %cusan_ptrInt182, %cusan_dynOff189, !dbg !57
  %cusan_tag196 = and i64 %cusan_tagPart195, 63, !dbg !57
  %cusan_alignMask197 = shl i64 8, %cusan_tag196, !dbg !57
  %cusan_alignMask198 = sub i64 %cusan_alignMask197, 1, !dbg !57
  %cusan_alignMask199 = xor i64 %cusan_alignMask198, -1, !dbg !57
  %cusan_alignedPtrInt200 = and i64 %cusan_rawPtrInt184, %cusan_alignMask199, !dbg !57
  %cusan_alignedPtr201 = inttoptr i64 %cusan_alignedPtrInt200 to ptr, !dbg !57
  %cusan_exactSize202 = load i64, ptr %cusan_alignedPtr201, align 8, !dbg !57
  %cusan_bound203 = add i64 %cusan_rawPtrInt184, 4, !dbg !57
  %cusan_sizeBound204 = add i64 %cusan_alignedPtrInt200, %cusan_exactSize202, !dbg !57
  %cusan_isInvalid205 = icmp ugt i64 %cusan_bound203, %cusan_sizeBound204, !dbg !57
  %cusan_accessOff206 = sub i64 %cusan_rawPtrInt184, %cusan_alignedPtrInt200, !dbg !57
  %cusan_isInvalidLeft207 = icmp slt i64 %cusan_accessOff206, 8, !dbg !57
  %cusan_isInvalid208 = or i1 %cusan_isInvalid205, %cusan_isInvalidLeft207, !dbg !57
  %cusan_isInvalidFinal209 = or i1 %cusan_isInvalid208, %cusan_isInvalidPtr183, !dbg !57
  %cusan_isInvalidOrEpoch210 = or i1 %cusan_isInvalidFinal209, %cusan_isEpochInvalidOrPtr194, !dbg !57
  br i1 %cusan_isInvalidOrEpoch210, label %cusan_warn211, label %mem.cont212, !dbg !57, !prof !18

mem.cont212:                                      ; preds = %cusan_warn211, %mem.cont181
  store float %60, ptr %cusan_rawPtr185, align 4, !dbg !57, !tbaa !44, !cusan_instrumented !13
  %61 = or disjoint i32 %48, 1, !dbg !58
  %62 = add nuw nsw i32 %61, %36, !dbg !50
  %63 = zext nneg i32 %62 to i64, !dbg !51
  %64 = getelementptr inbounds nuw float, ptr %7, i64 %63, !dbg !51
  %cusan_origPtrInt41 = ptrtoint ptr %7 to i64, !dbg !51
  %cusan_gepPtrInt42 = ptrtoint ptr %64 to i64, !dbg !51
  %cusan_isLocalShifted43 = lshr i64 %cusan_origPtrInt41, 48, !dbg !51
  %cusan_isLocal44 = and i64 %cusan_isLocalShifted43, 1, !dbg !51
  %cusan_dynOff45 = mul i64 %cusan_isLocal44, 8, !dbg !51
  %cusan_dynOff46 = add i64 %cusan_dynOff45, 41, !dbg !51
  %cusan_tagPart47 = lshr i64 %cusan_origPtrInt41, %cusan_dynOff46, !dbg !51
  %cusan_tag48 = and i64 %cusan_tagPart47, 63, !dbg !51
  %cusan_shiftBaseSize49 = add i64 %cusan_tag48, 3, !dbg !51
  %cusan_leastBits50 = xor i64 %cusan_origPtrInt41, %cusan_gepPtrInt42, !dbg !51
  %cusan_isInvalid51 = lshr i64 %cusan_leastBits50, %cusan_shiftBaseSize49, !dbg !51
  %cusan_isInvalidCmp52 = icmp ugt i64 %cusan_isInvalid51, 0, !dbg !51
  %cusan_isInvalidZExt53 = zext i1 %cusan_isInvalidCmp52 to i64, !dbg !51
  %cusan_isInvalidShifted54 = shl i64 %cusan_isInvalidZExt53, 63, !dbg !51
  %cusan_newGEPInt55 = or i64 %cusan_gepPtrInt42, %cusan_isInvalidShifted54, !dbg !51
  %cusan_newGEP56 = inttoptr i64 %cusan_newGEPInt55 to ptr, !dbg !51
  %cusan_ptrInt213 = ptrtoint ptr %cusan_newGEP56 to i64, !dbg !51
  %cusan_isInvalidPtr214 = icmp uge i64 %cusan_ptrInt213, -9223372036854775808, !dbg !51
  %cusan_rawPtrInt215 = and i64 %cusan_ptrInt213, -1152640029630136321, !dbg !51
  %cusan_rawPtr216 = inttoptr i64 %cusan_rawPtrInt215 to ptr, !dbg !51
  %cusan_isLocalShifted217 = lshr i64 %cusan_ptrInt213, 48, !dbg !51
  %cusan_isLocal218 = and i64 %cusan_isLocalShifted217, 1, !dbg !51
  %cusan_dynOff219 = mul i64 %cusan_isLocal218, 8, !dbg !51
  %cusan_dynOff220 = add i64 %cusan_dynOff219, 41, !dbg !51
  %cusan_ptrEpoch221 = lshr i64 %cusan_ptrInt213, 54, !dbg !51
  %cusan_ptrEpochCast222 = trunc i64 %cusan_ptrEpoch221 to i8, !dbg !51
  %cusan_isEpochInvalid223 = icmp ugt i8 %cusan_ptrEpochCast222, %cusan_epochRem, !dbg !51
  %cusan_isLocali1224 = trunc i64 %cusan_isLocal218 to i1, !dbg !51
  %cusan_isEpochInvalidOrPtr225 = and i1 %cusan_isEpochInvalid223, %cusan_isLocali1224, !dbg !51
  %cusan_tagPart226 = lshr i64 %cusan_ptrInt213, %cusan_dynOff220, !dbg !51
  %cusan_tag227 = and i64 %cusan_tagPart226, 63, !dbg !51
  %cusan_alignMask228 = shl i64 8, %cusan_tag227, !dbg !51
  %cusan_alignMask229 = sub i64 %cusan_alignMask228, 1, !dbg !51
  %cusan_alignMask230 = xor i64 %cusan_alignMask229, -1, !dbg !51
  %cusan_alignedPtrInt231 = and i64 %cusan_rawPtrInt215, %cusan_alignMask230, !dbg !51
  %cusan_alignedPtr232 = inttoptr i64 %cusan_alignedPtrInt231 to ptr, !dbg !51
  %cusan_exactSize233 = load i64, ptr %cusan_alignedPtr232, align 8, !dbg !51
  %cusan_bound234 = add i64 %cusan_rawPtrInt215, 4, !dbg !51
  %cusan_sizeBound235 = add i64 %cusan_alignedPtrInt231, %cusan_exactSize233, !dbg !51
  %cusan_isInvalid236 = icmp ugt i64 %cusan_bound234, %cusan_sizeBound235, !dbg !51
  %cusan_accessOff237 = sub i64 %cusan_rawPtrInt215, %cusan_alignedPtrInt231, !dbg !51
  %cusan_isInvalidLeft238 = icmp slt i64 %cusan_accessOff237, 8, !dbg !51
  %cusan_isInvalid239 = or i1 %cusan_isInvalid236, %cusan_isInvalidLeft238, !dbg !51
  %cusan_isInvalidFinal240 = or i1 %cusan_isInvalid239, %cusan_isInvalidPtr214, !dbg !51
  %cusan_isInvalidOrEpoch241 = or i1 %cusan_isInvalidFinal240, %cusan_isEpochInvalidOrPtr225, !dbg !51
  br i1 %cusan_isInvalidOrEpoch241, label %cusan_warn242, label %mem.cont243, !dbg !51, !prof !18

mem.cont243:                                      ; preds = %cusan_warn242, %mem.cont212
  %65 = load float, ptr %cusan_rawPtr216, align 4, !dbg !51, !tbaa !44, !cusan_instrumented !13
  %66 = fmul contract float %4, %65, !dbg !52
  %67 = shl nsw i32 %61, 12, !dbg !53
  %68 = add nsw i32 %67, %26, !dbg !54
  %69 = sext i32 %68 to i64, !dbg !55
  %70 = getelementptr inbounds float, ptr %8, i64 %69, !dbg !55
  %cusan_origPtrInt57 = ptrtoint ptr %8 to i64, !dbg !55
  %cusan_gepPtrInt58 = ptrtoint ptr %70 to i64, !dbg !55
  %cusan_isLocalShifted59 = lshr i64 %cusan_origPtrInt57, 48, !dbg !55
  %cusan_isLocal60 = and i64 %cusan_isLocalShifted59, 1, !dbg !55
  %cusan_dynOff61 = mul i64 %cusan_isLocal60, 8, !dbg !55
  %cusan_dynOff62 = add i64 %cusan_dynOff61, 41, !dbg !55
  %cusan_tagPart63 = lshr i64 %cusan_origPtrInt57, %cusan_dynOff62, !dbg !55
  %cusan_tag64 = and i64 %cusan_tagPart63, 63, !dbg !55
  %cusan_shiftBaseSize65 = add i64 %cusan_tag64, 3, !dbg !55
  %cusan_leastBits66 = xor i64 %cusan_origPtrInt57, %cusan_gepPtrInt58, !dbg !55
  %cusan_isInvalid67 = lshr i64 %cusan_leastBits66, %cusan_shiftBaseSize65, !dbg !55
  %cusan_isInvalidCmp68 = icmp ugt i64 %cusan_isInvalid67, 0, !dbg !55
  %cusan_isInvalidZExt69 = zext i1 %cusan_isInvalidCmp68 to i64, !dbg !55
  %cusan_isInvalidShifted70 = shl i64 %cusan_isInvalidZExt69, 63, !dbg !55
  %cusan_newGEPInt71 = or i64 %cusan_gepPtrInt58, %cusan_isInvalidShifted70, !dbg !55
  %cusan_newGEP72 = inttoptr i64 %cusan_newGEPInt71 to ptr, !dbg !55
  %cusan_ptrInt244 = ptrtoint ptr %cusan_newGEP72 to i64, !dbg !55
  %cusan_isInvalidPtr245 = icmp uge i64 %cusan_ptrInt244, -9223372036854775808, !dbg !55
  %cusan_rawPtrInt246 = and i64 %cusan_ptrInt244, -1152640029630136321, !dbg !55
  %cusan_rawPtr247 = inttoptr i64 %cusan_rawPtrInt246 to ptr, !dbg !55
  %cusan_isLocalShifted248 = lshr i64 %cusan_ptrInt244, 48, !dbg !55
  %cusan_isLocal249 = and i64 %cusan_isLocalShifted248, 1, !dbg !55
  %cusan_dynOff250 = mul i64 %cusan_isLocal249, 8, !dbg !55
  %cusan_dynOff251 = add i64 %cusan_dynOff250, 41, !dbg !55
  %cusan_ptrEpoch252 = lshr i64 %cusan_ptrInt244, 54, !dbg !55
  %cusan_ptrEpochCast253 = trunc i64 %cusan_ptrEpoch252 to i8, !dbg !55
  %cusan_isEpochInvalid254 = icmp ugt i8 %cusan_ptrEpochCast253, %cusan_epochRem, !dbg !55
  %cusan_isLocali1255 = trunc i64 %cusan_isLocal249 to i1, !dbg !55
  %cusan_isEpochInvalidOrPtr256 = and i1 %cusan_isEpochInvalid254, %cusan_isLocali1255, !dbg !55
  %cusan_tagPart257 = lshr i64 %cusan_ptrInt244, %cusan_dynOff251, !dbg !55
  %cusan_tag258 = and i64 %cusan_tagPart257, 63, !dbg !55
  %cusan_alignMask259 = shl i64 8, %cusan_tag258, !dbg !55
  %cusan_alignMask260 = sub i64 %cusan_alignMask259, 1, !dbg !55
  %cusan_alignMask261 = xor i64 %cusan_alignMask260, -1, !dbg !55
  %cusan_alignedPtrInt262 = and i64 %cusan_rawPtrInt246, %cusan_alignMask261, !dbg !55
  %cusan_alignedPtr263 = inttoptr i64 %cusan_alignedPtrInt262 to ptr, !dbg !55
  %cusan_exactSize264 = load i64, ptr %cusan_alignedPtr263, align 8, !dbg !55
  %cusan_bound265 = add i64 %cusan_rawPtrInt246, 4, !dbg !55
  %cusan_sizeBound266 = add i64 %cusan_alignedPtrInt262, %cusan_exactSize264, !dbg !55
  %cusan_isInvalid267 = icmp ugt i64 %cusan_bound265, %cusan_sizeBound266, !dbg !55
  %cusan_accessOff268 = sub i64 %cusan_rawPtrInt246, %cusan_alignedPtrInt262, !dbg !55
  %cusan_isInvalidLeft269 = icmp slt i64 %cusan_accessOff268, 8, !dbg !55
  %cusan_isInvalid270 = or i1 %cusan_isInvalid267, %cusan_isInvalidLeft269, !dbg !55
  %cusan_isInvalidFinal271 = or i1 %cusan_isInvalid270, %cusan_isInvalidPtr245, !dbg !55
  %cusan_isInvalidOrEpoch272 = or i1 %cusan_isInvalidFinal271, %cusan_isEpochInvalidOrPtr256, !dbg !55
  br i1 %cusan_isInvalidOrEpoch272, label %cusan_warn273, label %mem.cont274, !dbg !55, !prof !18

mem.cont274:                                      ; preds = %cusan_warn273, %mem.cont243
  %71 = load float, ptr %cusan_rawPtr247, align 4, !dbg !55, !tbaa !44, !cusan_instrumented !13
  %72 = fmul contract float %66, %71, !dbg !56
  %73 = fadd contract float %60, %72, !dbg !57
  %cusan_ptrInt275 = ptrtoint ptr %39 to i64, !dbg !57
  %cusan_isInvalidPtr276 = icmp uge i64 %cusan_ptrInt275, -9223372036854775808, !dbg !57
  %cusan_rawPtrInt277 = and i64 %cusan_ptrInt275, -1152640029630136321, !dbg !57
  %cusan_rawPtr278 = inttoptr i64 %cusan_rawPtrInt277 to ptr, !dbg !57
  %cusan_isLocalShifted279 = lshr i64 %cusan_ptrInt275, 48, !dbg !57
  %cusan_isLocal280 = and i64 %cusan_isLocalShifted279, 1, !dbg !57
  %cusan_dynOff281 = mul i64 %cusan_isLocal280, 8, !dbg !57
  %cusan_dynOff282 = add i64 %cusan_dynOff281, 41, !dbg !57
  %cusan_ptrEpoch283 = lshr i64 %cusan_ptrInt275, 54, !dbg !57
  %cusan_ptrEpochCast284 = trunc i64 %cusan_ptrEpoch283 to i8, !dbg !57
  %cusan_isEpochInvalid285 = icmp ugt i8 %cusan_ptrEpochCast284, %cusan_epochRem, !dbg !57
  %cusan_isLocali1286 = trunc i64 %cusan_isLocal280 to i1, !dbg !57
  %cusan_isEpochInvalidOrPtr287 = and i1 %cusan_isEpochInvalid285, %cusan_isLocali1286, !dbg !57
  %cusan_tagPart288 = lshr i64 %cusan_ptrInt275, %cusan_dynOff282, !dbg !57
  %cusan_tag289 = and i64 %cusan_tagPart288, 63, !dbg !57
  %cusan_alignMask290 = shl i64 8, %cusan_tag289, !dbg !57
  %cusan_alignMask291 = sub i64 %cusan_alignMask290, 1, !dbg !57
  %cusan_alignMask292 = xor i64 %cusan_alignMask291, -1, !dbg !57
  %cusan_alignedPtrInt293 = and i64 %cusan_rawPtrInt277, %cusan_alignMask292, !dbg !57
  %cusan_alignedPtr294 = inttoptr i64 %cusan_alignedPtrInt293 to ptr, !dbg !57
  %cusan_exactSize295 = load i64, ptr %cusan_alignedPtr294, align 8, !dbg !57
  %cusan_bound296 = add i64 %cusan_rawPtrInt277, 4, !dbg !57
  %cusan_sizeBound297 = add i64 %cusan_alignedPtrInt293, %cusan_exactSize295, !dbg !57
  %cusan_isInvalid298 = icmp ugt i64 %cusan_bound296, %cusan_sizeBound297, !dbg !57
  %cusan_accessOff299 = sub i64 %cusan_rawPtrInt277, %cusan_alignedPtrInt293, !dbg !57
  %cusan_isInvalidLeft300 = icmp slt i64 %cusan_accessOff299, 8, !dbg !57
  %cusan_isInvalid301 = or i1 %cusan_isInvalid298, %cusan_isInvalidLeft300, !dbg !57
  %cusan_isInvalidFinal302 = or i1 %cusan_isInvalid301, %cusan_isInvalidPtr276, !dbg !57
  %cusan_isInvalidOrEpoch303 = or i1 %cusan_isInvalidFinal302, %cusan_isEpochInvalidOrPtr287, !dbg !57
  br i1 %cusan_isInvalidOrEpoch303, label %cusan_warn304, label %mem.cont305, !dbg !57, !prof !18

mem.cont305:                                      ; preds = %cusan_warn304, %mem.cont274
  store float %73, ptr %cusan_rawPtr278, align 4, !dbg !57, !tbaa !44, !cusan_instrumented !13
  %74 = add nuw i32 %48, 2, !dbg !58
  %75 = icmp eq i32 %74, %45, !dbg !49
  br i1 %75, label %.loopexit.loopexit, label %46, !dbg !49, !llvm.loop !59

.loopexit.loopexit:                               ; preds = %mem.cont305
  br label %.loopexit, !dbg !49

.loopexit:                                        ; preds = %.loopexit.loopexit, %41
  %76 = phi float [ 0.000000e+00, %41 ], [ %73, %.loopexit.loopexit ]
  %77 = phi i32 [ 0, %41 ], [ %74, %.loopexit.loopexit ]
  %78 = icmp eq i32 %42, 0, !dbg !49
  br i1 %78, label %92, label %79, !dbg !49

79:                                               ; preds = %.loopexit
  %80 = add nuw nsw i32 %77, %36, !dbg !50
  %81 = zext nneg i32 %80 to i64, !dbg !51
  %82 = getelementptr inbounds nuw float, ptr %7, i64 %81, !dbg !51
  %cusan_origPtrInt73 = ptrtoint ptr %7 to i64, !dbg !51
  %cusan_gepPtrInt74 = ptrtoint ptr %82 to i64, !dbg !51
  %cusan_isLocalShifted75 = lshr i64 %cusan_origPtrInt73, 48, !dbg !51
  %cusan_isLocal76 = and i64 %cusan_isLocalShifted75, 1, !dbg !51
  %cusan_dynOff77 = mul i64 %cusan_isLocal76, 8, !dbg !51
  %cusan_dynOff78 = add i64 %cusan_dynOff77, 41, !dbg !51
  %cusan_tagPart79 = lshr i64 %cusan_origPtrInt73, %cusan_dynOff78, !dbg !51
  %cusan_tag80 = and i64 %cusan_tagPart79, 63, !dbg !51
  %cusan_shiftBaseSize81 = add i64 %cusan_tag80, 3, !dbg !51
  %cusan_leastBits82 = xor i64 %cusan_origPtrInt73, %cusan_gepPtrInt74, !dbg !51
  %cusan_isInvalid83 = lshr i64 %cusan_leastBits82, %cusan_shiftBaseSize81, !dbg !51
  %cusan_isInvalidCmp84 = icmp ugt i64 %cusan_isInvalid83, 0, !dbg !51
  %cusan_isInvalidZExt85 = zext i1 %cusan_isInvalidCmp84 to i64, !dbg !51
  %cusan_isInvalidShifted86 = shl i64 %cusan_isInvalidZExt85, 63, !dbg !51
  %cusan_newGEPInt87 = or i64 %cusan_gepPtrInt74, %cusan_isInvalidShifted86, !dbg !51
  %cusan_newGEP88 = inttoptr i64 %cusan_newGEPInt87 to ptr, !dbg !51
  %cusan_ptrInt306 = ptrtoint ptr %cusan_newGEP88 to i64, !dbg !51
  %cusan_isInvalidPtr307 = icmp uge i64 %cusan_ptrInt306, -9223372036854775808, !dbg !51
  %cusan_rawPtrInt308 = and i64 %cusan_ptrInt306, -1152640029630136321, !dbg !51
  %cusan_rawPtr309 = inttoptr i64 %cusan_rawPtrInt308 to ptr, !dbg !51
  %cusan_isLocalShifted310 = lshr i64 %cusan_ptrInt306, 48, !dbg !51
  %cusan_isLocal311 = and i64 %cusan_isLocalShifted310, 1, !dbg !51
  %cusan_dynOff312 = mul i64 %cusan_isLocal311, 8, !dbg !51
  %cusan_dynOff313 = add i64 %cusan_dynOff312, 41, !dbg !51
  %cusan_ptrEpoch314 = lshr i64 %cusan_ptrInt306, 54, !dbg !51
  %cusan_ptrEpochCast315 = trunc i64 %cusan_ptrEpoch314 to i8, !dbg !51
  %cusan_isEpochInvalid316 = icmp ugt i8 %cusan_ptrEpochCast315, %cusan_epochRem, !dbg !51
  %cusan_isLocali1317 = trunc i64 %cusan_isLocal311 to i1, !dbg !51
  %cusan_isEpochInvalidOrPtr318 = and i1 %cusan_isEpochInvalid316, %cusan_isLocali1317, !dbg !51
  %cusan_tagPart319 = lshr i64 %cusan_ptrInt306, %cusan_dynOff313, !dbg !51
  %cusan_tag320 = and i64 %cusan_tagPart319, 63, !dbg !51
  %cusan_alignMask321 = shl i64 8, %cusan_tag320, !dbg !51
  %cusan_alignMask322 = sub i64 %cusan_alignMask321, 1, !dbg !51
  %cusan_alignMask323 = xor i64 %cusan_alignMask322, -1, !dbg !51
  %cusan_alignedPtrInt324 = and i64 %cusan_rawPtrInt308, %cusan_alignMask323, !dbg !51
  %cusan_alignedPtr325 = inttoptr i64 %cusan_alignedPtrInt324 to ptr, !dbg !51
  %cusan_exactSize326 = load i64, ptr %cusan_alignedPtr325, align 8, !dbg !51
  %cusan_bound327 = add i64 %cusan_rawPtrInt308, 4, !dbg !51
  %cusan_sizeBound328 = add i64 %cusan_alignedPtrInt324, %cusan_exactSize326, !dbg !51
  %cusan_isInvalid329 = icmp ugt i64 %cusan_bound327, %cusan_sizeBound328, !dbg !51
  %cusan_accessOff330 = sub i64 %cusan_rawPtrInt308, %cusan_alignedPtrInt324, !dbg !51
  %cusan_isInvalidLeft331 = icmp slt i64 %cusan_accessOff330, 8, !dbg !51
  %cusan_isInvalid332 = or i1 %cusan_isInvalid329, %cusan_isInvalidLeft331, !dbg !51
  %cusan_isInvalidFinal333 = or i1 %cusan_isInvalid332, %cusan_isInvalidPtr307, !dbg !51
  %cusan_isInvalidOrEpoch334 = or i1 %cusan_isInvalidFinal333, %cusan_isEpochInvalidOrPtr318, !dbg !51
  br i1 %cusan_isInvalidOrEpoch334, label %cusan_warn335, label %mem.cont336, !dbg !51, !prof !18

mem.cont336:                                      ; preds = %cusan_warn335, %79
  %83 = load float, ptr %cusan_rawPtr309, align 4, !dbg !51, !tbaa !44, !cusan_instrumented !13
  %84 = fmul contract float %4, %83, !dbg !52
  %85 = shl nsw i32 %77, 12, !dbg !53
  %86 = add nsw i32 %85, %26, !dbg !54
  %87 = sext i32 %86 to i64, !dbg !55
  %88 = getelementptr inbounds float, ptr %8, i64 %87, !dbg !55
  %cusan_origPtrInt89 = ptrtoint ptr %8 to i64, !dbg !55
  %cusan_gepPtrInt90 = ptrtoint ptr %88 to i64, !dbg !55
  %cusan_isLocalShifted91 = lshr i64 %cusan_origPtrInt89, 48, !dbg !55
  %cusan_isLocal92 = and i64 %cusan_isLocalShifted91, 1, !dbg !55
  %cusan_dynOff93 = mul i64 %cusan_isLocal92, 8, !dbg !55
  %cusan_dynOff94 = add i64 %cusan_dynOff93, 41, !dbg !55
  %cusan_tagPart95 = lshr i64 %cusan_origPtrInt89, %cusan_dynOff94, !dbg !55
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !55
  %cusan_shiftBaseSize97 = add i64 %cusan_tag96, 3, !dbg !55
  %cusan_leastBits98 = xor i64 %cusan_origPtrInt89, %cusan_gepPtrInt90, !dbg !55
  %cusan_isInvalid99 = lshr i64 %cusan_leastBits98, %cusan_shiftBaseSize97, !dbg !55
  %cusan_isInvalidCmp100 = icmp ugt i64 %cusan_isInvalid99, 0, !dbg !55
  %cusan_isInvalidZExt101 = zext i1 %cusan_isInvalidCmp100 to i64, !dbg !55
  %cusan_isInvalidShifted102 = shl i64 %cusan_isInvalidZExt101, 63, !dbg !55
  %cusan_newGEPInt103 = or i64 %cusan_gepPtrInt90, %cusan_isInvalidShifted102, !dbg !55
  %cusan_newGEP104 = inttoptr i64 %cusan_newGEPInt103 to ptr, !dbg !55
  %cusan_ptrInt337 = ptrtoint ptr %cusan_newGEP104 to i64, !dbg !55
  %cusan_isInvalidPtr338 = icmp uge i64 %cusan_ptrInt337, -9223372036854775808, !dbg !55
  %cusan_rawPtrInt339 = and i64 %cusan_ptrInt337, -1152640029630136321, !dbg !55
  %cusan_rawPtr340 = inttoptr i64 %cusan_rawPtrInt339 to ptr, !dbg !55
  %cusan_isLocalShifted341 = lshr i64 %cusan_ptrInt337, 48, !dbg !55
  %cusan_isLocal342 = and i64 %cusan_isLocalShifted341, 1, !dbg !55
  %cusan_dynOff343 = mul i64 %cusan_isLocal342, 8, !dbg !55
  %cusan_dynOff344 = add i64 %cusan_dynOff343, 41, !dbg !55
  %cusan_ptrEpoch345 = lshr i64 %cusan_ptrInt337, 54, !dbg !55
  %cusan_ptrEpochCast346 = trunc i64 %cusan_ptrEpoch345 to i8, !dbg !55
  %cusan_isEpochInvalid347 = icmp ugt i8 %cusan_ptrEpochCast346, %cusan_epochRem, !dbg !55
  %cusan_isLocali1348 = trunc i64 %cusan_isLocal342 to i1, !dbg !55
  %cusan_isEpochInvalidOrPtr349 = and i1 %cusan_isEpochInvalid347, %cusan_isLocali1348, !dbg !55
  %cusan_tagPart350 = lshr i64 %cusan_ptrInt337, %cusan_dynOff344, !dbg !55
  %cusan_tag351 = and i64 %cusan_tagPart350, 63, !dbg !55
  %cusan_alignMask352 = shl i64 8, %cusan_tag351, !dbg !55
  %cusan_alignMask353 = sub i64 %cusan_alignMask352, 1, !dbg !55
  %cusan_alignMask354 = xor i64 %cusan_alignMask353, -1, !dbg !55
  %cusan_alignedPtrInt355 = and i64 %cusan_rawPtrInt339, %cusan_alignMask354, !dbg !55
  %cusan_alignedPtr356 = inttoptr i64 %cusan_alignedPtrInt355 to ptr, !dbg !55
  %cusan_exactSize357 = load i64, ptr %cusan_alignedPtr356, align 8, !dbg !55
  %cusan_bound358 = add i64 %cusan_rawPtrInt339, 4, !dbg !55
  %cusan_sizeBound359 = add i64 %cusan_alignedPtrInt355, %cusan_exactSize357, !dbg !55
  %cusan_isInvalid360 = icmp ugt i64 %cusan_bound358, %cusan_sizeBound359, !dbg !55
  %cusan_accessOff361 = sub i64 %cusan_rawPtrInt339, %cusan_alignedPtrInt355, !dbg !55
  %cusan_isInvalidLeft362 = icmp slt i64 %cusan_accessOff361, 8, !dbg !55
  %cusan_isInvalid363 = or i1 %cusan_isInvalid360, %cusan_isInvalidLeft362, !dbg !55
  %cusan_isInvalidFinal364 = or i1 %cusan_isInvalid363, %cusan_isInvalidPtr338, !dbg !55
  %cusan_isInvalidOrEpoch365 = or i1 %cusan_isInvalidFinal364, %cusan_isEpochInvalidOrPtr349, !dbg !55
  br i1 %cusan_isInvalidOrEpoch365, label %cusan_warn366, label %mem.cont367, !dbg !55, !prof !18

mem.cont367:                                      ; preds = %cusan_warn366, %mem.cont336
  %89 = load float, ptr %cusan_rawPtr340, align 4, !dbg !55, !tbaa !44, !cusan_instrumented !13
  %90 = fmul contract float %84, %89, !dbg !56
  %91 = fadd contract float %76, %90, !dbg !57
  %cusan_ptrInt368 = ptrtoint ptr %cusan_newGEP to i64, !dbg !57
  %cusan_isInvalidPtr369 = icmp uge i64 %cusan_ptrInt368, -9223372036854775808, !dbg !57
  %cusan_rawPtrInt370 = and i64 %cusan_ptrInt368, -1152640029630136321, !dbg !57
  %cusan_rawPtr371 = inttoptr i64 %cusan_rawPtrInt370 to ptr, !dbg !57
  %cusan_isLocalShifted372 = lshr i64 %cusan_ptrInt368, 48, !dbg !57
  %cusan_isLocal373 = and i64 %cusan_isLocalShifted372, 1, !dbg !57
  %cusan_dynOff374 = mul i64 %cusan_isLocal373, 8, !dbg !57
  %cusan_dynOff375 = add i64 %cusan_dynOff374, 41, !dbg !57
  %cusan_ptrEpoch376 = lshr i64 %cusan_ptrInt368, 54, !dbg !57
  %cusan_ptrEpochCast377 = trunc i64 %cusan_ptrEpoch376 to i8, !dbg !57
  %cusan_isEpochInvalid378 = icmp ugt i8 %cusan_ptrEpochCast377, %cusan_epochRem, !dbg !57
  %cusan_isLocali1379 = trunc i64 %cusan_isLocal373 to i1, !dbg !57
  %cusan_isEpochInvalidOrPtr380 = and i1 %cusan_isEpochInvalid378, %cusan_isLocali1379, !dbg !57
  %cusan_tagPart381 = lshr i64 %cusan_ptrInt368, %cusan_dynOff375, !dbg !57
  %cusan_tag382 = and i64 %cusan_tagPart381, 63, !dbg !57
  %cusan_alignMask383 = shl i64 8, %cusan_tag382, !dbg !57
  %cusan_alignMask384 = sub i64 %cusan_alignMask383, 1, !dbg !57
  %cusan_alignMask385 = xor i64 %cusan_alignMask384, -1, !dbg !57
  %cusan_alignedPtrInt386 = and i64 %cusan_rawPtrInt370, %cusan_alignMask385, !dbg !57
  %cusan_alignedPtr387 = inttoptr i64 %cusan_alignedPtrInt386 to ptr, !dbg !57
  %cusan_exactSize388 = load i64, ptr %cusan_alignedPtr387, align 8, !dbg !57
  %cusan_bound389 = add i64 %cusan_rawPtrInt370, 4, !dbg !57
  %cusan_sizeBound390 = add i64 %cusan_alignedPtrInt386, %cusan_exactSize388, !dbg !57
  %cusan_isInvalid391 = icmp ugt i64 %cusan_bound389, %cusan_sizeBound390, !dbg !57
  %cusan_accessOff392 = sub i64 %cusan_rawPtrInt370, %cusan_alignedPtrInt386, !dbg !57
  %cusan_isInvalidLeft393 = icmp slt i64 %cusan_accessOff392, 8, !dbg !57
  %cusan_isInvalid394 = or i1 %cusan_isInvalid391, %cusan_isInvalidLeft393, !dbg !57
  %cusan_isInvalidFinal395 = or i1 %cusan_isInvalid394, %cusan_isInvalidPtr369, !dbg !57
  %cusan_isInvalidOrEpoch396 = or i1 %cusan_isInvalidFinal395, %cusan_isEpochInvalidOrPtr380, !dbg !57
  br i1 %cusan_isInvalidOrEpoch396, label %cusan_warn397, label %mem.cont398, !dbg !57, !prof !18

mem.cont398:                                      ; preds = %cusan_warn397, %mem.cont367
  store float %91, ptr %cusan_rawPtr371, align 4, !dbg !57, !tbaa !44, !cusan_instrumented !13
  br label %92, !dbg !62

92:                                               ; preds = %mem.cont398, %.loopexit, %mem.cont119, %mem.cont
  ret void, !dbg !62

cusan_warn:                                       ; preds = %9
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn118:                                    ; preds = %35
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !13
  br label %mem.cont119, !dbg !43

cusan_warn149:                                    ; preds = %46
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !13
  br label %mem.cont150, !dbg !51

cusan_warn180:                                    ; preds = %mem.cont150
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !55, !cusan_instrumented !13
  br label %mem.cont181, !dbg !55

cusan_warn211:                                    ; preds = %mem.cont181
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !13
  br label %mem.cont212, !dbg !57

cusan_warn242:                                    ; preds = %mem.cont212
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !13
  br label %mem.cont243, !dbg !51

cusan_warn273:                                    ; preds = %mem.cont243
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !55, !cusan_instrumented !13
  br label %mem.cont274, !dbg !55

cusan_warn304:                                    ; preds = %mem.cont274
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !13
  br label %mem.cont305, !dbg !57

cusan_warn335:                                    ; preds = %79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !13
  br label %mem.cont336, !dbg !51

cusan_warn366:                                    ; preds = %mem.cont336
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !55, !cusan_instrumented !13
  br label %mem.cont367, !dbg !55

cusan_warn397:                                    ; preds = %mem.cont367
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !13
  br label %mem.cont398, !dbg !57
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mm2_kernel2iiiiffPfS_S_(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4, float noundef %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef captures(none) %8) local_unnamed_addr #0 !dbg !63 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !64
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !64
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !64
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !64
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !64
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !64
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !64
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !64
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !64
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !64
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !64
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !64
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !64
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !64
  %10 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !64
  %11 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !64
  %12 = add i32 %11, %10, !dbg !64
  %13 = add i32 %cusan_tid_x, %12, !dbg !64
  %14 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !64
  %15 = mul i32 %cusan_blk_z, %14, !dbg !64
  %16 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !64
  %17 = add i32 %16, %15, !dbg !64
  %18 = add i32 %cusan_blk_x, %17, !dbg !64
  %19 = mul i32 %18, %blockSize, !dbg !64
  %20 = add i32 %13, %19, !dbg !64
  %cusan_epochIdx = urem i32 %20, 524288, !dbg !64
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !64
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !64
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !64
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !64
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !64
  %21 = add i64 %cusan_lowerV, 1, !dbg !64
  %cusan_isInvalidRight = icmp ugt i64 %21, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !64
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !64
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !64
  %cusan_isInvalid105 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !64
  br i1 %cusan_isInvalid105, label %cusan_warn, label %mem.cont, !dbg !64, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %9
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !64
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !64
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !64
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !66
  %24 = mul i32 %22, %23, !dbg !68
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !69
  %26 = add i32 %24, %25, !dbg !71
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !72
  %28 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !74
  %29 = mul nuw nsw i32 %27, %28, !dbg !76
  %30 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !77
  %31 = add nuw nsw i32 %29, %30, !dbg !79
  %32 = icmp slt i32 %31, %0, !dbg !80
  %33 = icmp slt i32 %26, %3
  %34 = and i1 %32, %33, !dbg !81
  br i1 %34, label %35, label %91, !dbg !81

35:                                               ; preds = %mem.cont
  %36 = shl nsw i32 %31, 12, !dbg !82
  %37 = add nsw i32 %36, %26, !dbg !83
  %38 = sext i32 %37 to i64, !dbg !84
  %39 = getelementptr inbounds float, ptr %8, i64 %38, !dbg !84
  %cusan_origPtrInt = ptrtoint ptr %8 to i64, !dbg !85
  %cusan_gepPtrInt = ptrtoint ptr %39 to i64, !dbg !85
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !85
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !85
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !85
  %cusan_dynOff8 = add i64 %cusan_dynOff, 41, !dbg !85
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff8, !dbg !85
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !85
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !85
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !85
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !85
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !85
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !85
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !85
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !85
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !85
  %cusan_ptrInt = ptrtoint ptr %39 to i64, !dbg !85
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !85
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !85
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !85
  %cusan_isLocalShifted106 = lshr i64 %cusan_ptrInt, 48, !dbg !85
  %cusan_isLocal107 = and i64 %cusan_isLocalShifted106, 1, !dbg !85
  %cusan_dynOff108 = mul i64 %cusan_isLocal107, 8, !dbg !85
  %cusan_dynOff109 = add i64 %cusan_dynOff108, 41, !dbg !85
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !85
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !85
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !85
  %cusan_isLocali1 = trunc i64 %cusan_isLocal107 to i1, !dbg !85
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !85
  %cusan_tagPart110 = lshr i64 %cusan_ptrInt, %cusan_dynOff109, !dbg !85
  %cusan_tag111 = and i64 %cusan_tagPart110, 63, !dbg !85
  %cusan_alignMask = shl i64 8, %cusan_tag111, !dbg !85
  %cusan_alignMask112 = sub i64 %cusan_alignMask, 1, !dbg !85
  %cusan_alignMask113 = xor i64 %cusan_alignMask112, -1, !dbg !85
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask113, !dbg !85
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !85
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !85
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !85
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !85
  %cusan_isInvalid114 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !85
  %cusan_accessOff115 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !85
  %cusan_isInvalidLeft116 = icmp slt i64 %cusan_accessOff115, 8, !dbg !85
  %cusan_isInvalid117 = or i1 %cusan_isInvalid114, %cusan_isInvalidLeft116, !dbg !85
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid117, %cusan_isInvalidPtr, !dbg !85
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !85
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn118, label %mem.cont119, !dbg !85, !prof !18

mem.cont119:                                      ; preds = %cusan_warn118, %35
  %40 = load float, ptr %cusan_rawPtr, align 4, !dbg !85, !tbaa !44, !cusan_instrumented !13
  %41 = fmul contract float %5, %40, !dbg !85
  %cusan_ptrInt120 = ptrtoint ptr %39 to i64, !dbg !85
  %cusan_isInvalidPtr121 = icmp uge i64 %cusan_ptrInt120, -9223372036854775808, !dbg !85
  %cusan_rawPtrInt122 = and i64 %cusan_ptrInt120, -1152640029630136321, !dbg !85
  %cusan_rawPtr123 = inttoptr i64 %cusan_rawPtrInt122 to ptr, !dbg !85
  %cusan_isLocalShifted124 = lshr i64 %cusan_ptrInt120, 48, !dbg !85
  %cusan_isLocal125 = and i64 %cusan_isLocalShifted124, 1, !dbg !85
  %cusan_dynOff126 = mul i64 %cusan_isLocal125, 8, !dbg !85
  %cusan_dynOff127 = add i64 %cusan_dynOff126, 41, !dbg !85
  %cusan_ptrEpoch128 = lshr i64 %cusan_ptrInt120, 54, !dbg !85
  %cusan_ptrEpochCast129 = trunc i64 %cusan_ptrEpoch128 to i8, !dbg !85
  %cusan_isEpochInvalid130 = icmp ugt i8 %cusan_ptrEpochCast129, %cusan_epochRem, !dbg !85
  %cusan_isLocali1131 = trunc i64 %cusan_isLocal125 to i1, !dbg !85
  %cusan_isEpochInvalidOrPtr132 = and i1 %cusan_isEpochInvalid130, %cusan_isLocali1131, !dbg !85
  %cusan_tagPart133 = lshr i64 %cusan_ptrInt120, %cusan_dynOff127, !dbg !85
  %cusan_tag134 = and i64 %cusan_tagPart133, 63, !dbg !85
  %cusan_alignMask135 = shl i64 8, %cusan_tag134, !dbg !85
  %cusan_alignMask136 = sub i64 %cusan_alignMask135, 1, !dbg !85
  %cusan_alignMask137 = xor i64 %cusan_alignMask136, -1, !dbg !85
  %cusan_alignedPtrInt138 = and i64 %cusan_rawPtrInt122, %cusan_alignMask137, !dbg !85
  %cusan_alignedPtr139 = inttoptr i64 %cusan_alignedPtrInt138 to ptr, !dbg !85
  %cusan_exactSize140 = load i64, ptr %cusan_alignedPtr139, align 8, !dbg !85
  %cusan_bound141 = add i64 %cusan_rawPtrInt122, 4, !dbg !85
  %cusan_sizeBound142 = add i64 %cusan_alignedPtrInt138, %cusan_exactSize140, !dbg !85
  %cusan_isInvalid143 = icmp ugt i64 %cusan_bound141, %cusan_sizeBound142, !dbg !85
  %cusan_accessOff144 = sub i64 %cusan_rawPtrInt122, %cusan_alignedPtrInt138, !dbg !85
  %cusan_isInvalidLeft145 = icmp slt i64 %cusan_accessOff144, 8, !dbg !85
  %cusan_isInvalid146 = or i1 %cusan_isInvalid143, %cusan_isInvalidLeft145, !dbg !85
  %cusan_isInvalidFinal147 = or i1 %cusan_isInvalid146, %cusan_isInvalidPtr121, !dbg !85
  %cusan_isInvalidOrEpoch148 = or i1 %cusan_isInvalidFinal147, %cusan_isEpochInvalidOrPtr132, !dbg !85
  br i1 %cusan_isInvalidOrEpoch148, label %cusan_warn149, label %mem.cont150, !dbg !85, !prof !18

mem.cont150:                                      ; preds = %cusan_warn149, %mem.cont119
  store float %41, ptr %cusan_rawPtr123, align 4, !dbg !85, !tbaa !44, !cusan_instrumented !13
  %42 = icmp sgt i32 %1, 0, !dbg !86
  br i1 %42, label %43, label %91, !dbg !87

43:                                               ; preds = %mem.cont150
  %44 = and i32 %1, 1, !dbg !87
  %45 = icmp eq i32 %1, 1, !dbg !87
  br i1 %45, label %.loopexit, label %46, !dbg !87

46:                                               ; preds = %43
  %47 = and i32 %1, 2147483646, !dbg !87
  br label %48, !dbg !87

48:                                               ; preds = %mem.cont336, %46
  %49 = phi float [ %41, %46 ], [ %73, %mem.cont336 ], !dbg !88
  %50 = phi i32 [ 0, %46 ], [ %74, %mem.cont336 ]
  %51 = add nuw nsw i32 %50, %36, !dbg !88
  %52 = zext nneg i32 %51 to i64, !dbg !89
  %53 = getelementptr inbounds nuw float, ptr %6, i64 %52, !dbg !89
  %cusan_origPtrInt9 = ptrtoint ptr %6 to i64, !dbg !89
  %cusan_gepPtrInt10 = ptrtoint ptr %53 to i64, !dbg !89
  %cusan_isLocalShifted11 = lshr i64 %cusan_origPtrInt9, 48, !dbg !89
  %cusan_isLocal12 = and i64 %cusan_isLocalShifted11, 1, !dbg !89
  %cusan_dynOff13 = mul i64 %cusan_isLocal12, 8, !dbg !89
  %cusan_dynOff14 = add i64 %cusan_dynOff13, 41, !dbg !89
  %cusan_tagPart15 = lshr i64 %cusan_origPtrInt9, %cusan_dynOff14, !dbg !89
  %cusan_tag16 = and i64 %cusan_tagPart15, 63, !dbg !89
  %cusan_shiftBaseSize17 = add i64 %cusan_tag16, 3, !dbg !89
  %cusan_leastBits18 = xor i64 %cusan_origPtrInt9, %cusan_gepPtrInt10, !dbg !89
  %cusan_isInvalid19 = lshr i64 %cusan_leastBits18, %cusan_shiftBaseSize17, !dbg !89
  %cusan_isInvalidCmp20 = icmp ugt i64 %cusan_isInvalid19, 0, !dbg !89
  %cusan_isInvalidZExt21 = zext i1 %cusan_isInvalidCmp20 to i64, !dbg !89
  %cusan_isInvalidShifted22 = shl i64 %cusan_isInvalidZExt21, 63, !dbg !89
  %cusan_newGEPInt23 = or i64 %cusan_gepPtrInt10, %cusan_isInvalidShifted22, !dbg !89
  %cusan_newGEP24 = inttoptr i64 %cusan_newGEPInt23 to ptr, !dbg !89
  %cusan_ptrInt151 = ptrtoint ptr %cusan_newGEP24 to i64, !dbg !89
  %cusan_isInvalidPtr152 = icmp uge i64 %cusan_ptrInt151, -9223372036854775808, !dbg !89
  %cusan_rawPtrInt153 = and i64 %cusan_ptrInt151, -1152640029630136321, !dbg !89
  %cusan_rawPtr154 = inttoptr i64 %cusan_rawPtrInt153 to ptr, !dbg !89
  %cusan_isLocalShifted155 = lshr i64 %cusan_ptrInt151, 48, !dbg !89
  %cusan_isLocal156 = and i64 %cusan_isLocalShifted155, 1, !dbg !89
  %cusan_dynOff157 = mul i64 %cusan_isLocal156, 8, !dbg !89
  %cusan_dynOff158 = add i64 %cusan_dynOff157, 41, !dbg !89
  %cusan_ptrEpoch159 = lshr i64 %cusan_ptrInt151, 54, !dbg !89
  %cusan_ptrEpochCast160 = trunc i64 %cusan_ptrEpoch159 to i8, !dbg !89
  %cusan_isEpochInvalid161 = icmp ugt i8 %cusan_ptrEpochCast160, %cusan_epochRem, !dbg !89
  %cusan_isLocali1162 = trunc i64 %cusan_isLocal156 to i1, !dbg !89
  %cusan_isEpochInvalidOrPtr163 = and i1 %cusan_isEpochInvalid161, %cusan_isLocali1162, !dbg !89
  %cusan_tagPart164 = lshr i64 %cusan_ptrInt151, %cusan_dynOff158, !dbg !89
  %cusan_tag165 = and i64 %cusan_tagPart164, 63, !dbg !89
  %cusan_alignMask166 = shl i64 8, %cusan_tag165, !dbg !89
  %cusan_alignMask167 = sub i64 %cusan_alignMask166, 1, !dbg !89
  %cusan_alignMask168 = xor i64 %cusan_alignMask167, -1, !dbg !89
  %cusan_alignedPtrInt169 = and i64 %cusan_rawPtrInt153, %cusan_alignMask168, !dbg !89
  %cusan_alignedPtr170 = inttoptr i64 %cusan_alignedPtrInt169 to ptr, !dbg !89
  %cusan_exactSize171 = load i64, ptr %cusan_alignedPtr170, align 8, !dbg !89
  %cusan_bound172 = add i64 %cusan_rawPtrInt153, 4, !dbg !89
  %cusan_sizeBound173 = add i64 %cusan_alignedPtrInt169, %cusan_exactSize171, !dbg !89
  %cusan_isInvalid174 = icmp ugt i64 %cusan_bound172, %cusan_sizeBound173, !dbg !89
  %cusan_accessOff175 = sub i64 %cusan_rawPtrInt153, %cusan_alignedPtrInt169, !dbg !89
  %cusan_isInvalidLeft176 = icmp slt i64 %cusan_accessOff175, 8, !dbg !89
  %cusan_isInvalid177 = or i1 %cusan_isInvalid174, %cusan_isInvalidLeft176, !dbg !89
  %cusan_isInvalidFinal178 = or i1 %cusan_isInvalid177, %cusan_isInvalidPtr152, !dbg !89
  %cusan_isInvalidOrEpoch179 = or i1 %cusan_isInvalidFinal178, %cusan_isEpochInvalidOrPtr163, !dbg !89
  br i1 %cusan_isInvalidOrEpoch179, label %cusan_warn180, label %mem.cont181, !dbg !89, !prof !18

mem.cont181:                                      ; preds = %cusan_warn180, %48
  %54 = load float, ptr %cusan_rawPtr154, align 4, !dbg !89, !tbaa !44, !cusan_instrumented !13
  %55 = shl nsw i32 %50, 12, !dbg !90
  %56 = add nsw i32 %55, %26, !dbg !91
  %57 = sext i32 %56 to i64, !dbg !92
  %58 = getelementptr inbounds float, ptr %7, i64 %57, !dbg !92
  %cusan_origPtrInt25 = ptrtoint ptr %7 to i64, !dbg !92
  %cusan_gepPtrInt26 = ptrtoint ptr %58 to i64, !dbg !92
  %cusan_isLocalShifted27 = lshr i64 %cusan_origPtrInt25, 48, !dbg !92
  %cusan_isLocal28 = and i64 %cusan_isLocalShifted27, 1, !dbg !92
  %cusan_dynOff29 = mul i64 %cusan_isLocal28, 8, !dbg !92
  %cusan_dynOff30 = add i64 %cusan_dynOff29, 41, !dbg !92
  %cusan_tagPart31 = lshr i64 %cusan_origPtrInt25, %cusan_dynOff30, !dbg !92
  %cusan_tag32 = and i64 %cusan_tagPart31, 63, !dbg !92
  %cusan_shiftBaseSize33 = add i64 %cusan_tag32, 3, !dbg !92
  %cusan_leastBits34 = xor i64 %cusan_origPtrInt25, %cusan_gepPtrInt26, !dbg !92
  %cusan_isInvalid35 = lshr i64 %cusan_leastBits34, %cusan_shiftBaseSize33, !dbg !92
  %cusan_isInvalidCmp36 = icmp ugt i64 %cusan_isInvalid35, 0, !dbg !92
  %cusan_isInvalidZExt37 = zext i1 %cusan_isInvalidCmp36 to i64, !dbg !92
  %cusan_isInvalidShifted38 = shl i64 %cusan_isInvalidZExt37, 63, !dbg !92
  %cusan_newGEPInt39 = or i64 %cusan_gepPtrInt26, %cusan_isInvalidShifted38, !dbg !92
  %cusan_newGEP40 = inttoptr i64 %cusan_newGEPInt39 to ptr, !dbg !92
  %cusan_ptrInt182 = ptrtoint ptr %cusan_newGEP40 to i64, !dbg !92
  %cusan_isInvalidPtr183 = icmp uge i64 %cusan_ptrInt182, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt184 = and i64 %cusan_ptrInt182, -1152640029630136321, !dbg !92
  %cusan_rawPtr185 = inttoptr i64 %cusan_rawPtrInt184 to ptr, !dbg !92
  %cusan_isLocalShifted186 = lshr i64 %cusan_ptrInt182, 48, !dbg !92
  %cusan_isLocal187 = and i64 %cusan_isLocalShifted186, 1, !dbg !92
  %cusan_dynOff188 = mul i64 %cusan_isLocal187, 8, !dbg !92
  %cusan_dynOff189 = add i64 %cusan_dynOff188, 41, !dbg !92
  %cusan_ptrEpoch190 = lshr i64 %cusan_ptrInt182, 54, !dbg !92
  %cusan_ptrEpochCast191 = trunc i64 %cusan_ptrEpoch190 to i8, !dbg !92
  %cusan_isEpochInvalid192 = icmp ugt i8 %cusan_ptrEpochCast191, %cusan_epochRem, !dbg !92
  %cusan_isLocali1193 = trunc i64 %cusan_isLocal187 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr194 = and i1 %cusan_isEpochInvalid192, %cusan_isLocali1193, !dbg !92
  %cusan_tagPart195 = lshr i64 %cusan_ptrInt182, %cusan_dynOff189, !dbg !92
  %cusan_tag196 = and i64 %cusan_tagPart195, 63, !dbg !92
  %cusan_alignMask197 = shl i64 8, %cusan_tag196, !dbg !92
  %cusan_alignMask198 = sub i64 %cusan_alignMask197, 1, !dbg !92
  %cusan_alignMask199 = xor i64 %cusan_alignMask198, -1, !dbg !92
  %cusan_alignedPtrInt200 = and i64 %cusan_rawPtrInt184, %cusan_alignMask199, !dbg !92
  %cusan_alignedPtr201 = inttoptr i64 %cusan_alignedPtrInt200 to ptr, !dbg !92
  %cusan_exactSize202 = load i64, ptr %cusan_alignedPtr201, align 8, !dbg !92
  %cusan_bound203 = add i64 %cusan_rawPtrInt184, 4, !dbg !92
  %cusan_sizeBound204 = add i64 %cusan_alignedPtrInt200, %cusan_exactSize202, !dbg !92
  %cusan_isInvalid205 = icmp ugt i64 %cusan_bound203, %cusan_sizeBound204, !dbg !92
  %cusan_accessOff206 = sub i64 %cusan_rawPtrInt184, %cusan_alignedPtrInt200, !dbg !92
  %cusan_isInvalidLeft207 = icmp slt i64 %cusan_accessOff206, 8, !dbg !92
  %cusan_isInvalid208 = or i1 %cusan_isInvalid205, %cusan_isInvalidLeft207, !dbg !92
  %cusan_isInvalidFinal209 = or i1 %cusan_isInvalid208, %cusan_isInvalidPtr183, !dbg !92
  %cusan_isInvalidOrEpoch210 = or i1 %cusan_isInvalidFinal209, %cusan_isEpochInvalidOrPtr194, !dbg !92
  br i1 %cusan_isInvalidOrEpoch210, label %cusan_warn211, label %mem.cont212, !dbg !92, !prof !18

mem.cont212:                                      ; preds = %cusan_warn211, %mem.cont181
  %59 = load float, ptr %cusan_rawPtr185, align 4, !dbg !92, !tbaa !44, !cusan_instrumented !13
  %60 = fmul contract float %54, %59, !dbg !93
  %61 = fadd contract float %49, %60, !dbg !94
  %cusan_ptrInt213 = ptrtoint ptr %39 to i64, !dbg !94
  %cusan_isInvalidPtr214 = icmp uge i64 %cusan_ptrInt213, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt215 = and i64 %cusan_ptrInt213, -1152640029630136321, !dbg !94
  %cusan_rawPtr216 = inttoptr i64 %cusan_rawPtrInt215 to ptr, !dbg !94
  %cusan_isLocalShifted217 = lshr i64 %cusan_ptrInt213, 48, !dbg !94
  %cusan_isLocal218 = and i64 %cusan_isLocalShifted217, 1, !dbg !94
  %cusan_dynOff219 = mul i64 %cusan_isLocal218, 8, !dbg !94
  %cusan_dynOff220 = add i64 %cusan_dynOff219, 41, !dbg !94
  %cusan_ptrEpoch221 = lshr i64 %cusan_ptrInt213, 54, !dbg !94
  %cusan_ptrEpochCast222 = trunc i64 %cusan_ptrEpoch221 to i8, !dbg !94
  %cusan_isEpochInvalid223 = icmp ugt i8 %cusan_ptrEpochCast222, %cusan_epochRem, !dbg !94
  %cusan_isLocali1224 = trunc i64 %cusan_isLocal218 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr225 = and i1 %cusan_isEpochInvalid223, %cusan_isLocali1224, !dbg !94
  %cusan_tagPart226 = lshr i64 %cusan_ptrInt213, %cusan_dynOff220, !dbg !94
  %cusan_tag227 = and i64 %cusan_tagPart226, 63, !dbg !94
  %cusan_alignMask228 = shl i64 8, %cusan_tag227, !dbg !94
  %cusan_alignMask229 = sub i64 %cusan_alignMask228, 1, !dbg !94
  %cusan_alignMask230 = xor i64 %cusan_alignMask229, -1, !dbg !94
  %cusan_alignedPtrInt231 = and i64 %cusan_rawPtrInt215, %cusan_alignMask230, !dbg !94
  %cusan_alignedPtr232 = inttoptr i64 %cusan_alignedPtrInt231 to ptr, !dbg !94
  %cusan_exactSize233 = load i64, ptr %cusan_alignedPtr232, align 8, !dbg !94
  %cusan_bound234 = add i64 %cusan_rawPtrInt215, 4, !dbg !94
  %cusan_sizeBound235 = add i64 %cusan_alignedPtrInt231, %cusan_exactSize233, !dbg !94
  %cusan_isInvalid236 = icmp ugt i64 %cusan_bound234, %cusan_sizeBound235, !dbg !94
  %cusan_accessOff237 = sub i64 %cusan_rawPtrInt215, %cusan_alignedPtrInt231, !dbg !94
  %cusan_isInvalidLeft238 = icmp slt i64 %cusan_accessOff237, 8, !dbg !94
  %cusan_isInvalid239 = or i1 %cusan_isInvalid236, %cusan_isInvalidLeft238, !dbg !94
  %cusan_isInvalidFinal240 = or i1 %cusan_isInvalid239, %cusan_isInvalidPtr214, !dbg !94
  %cusan_isInvalidOrEpoch241 = or i1 %cusan_isInvalidFinal240, %cusan_isEpochInvalidOrPtr225, !dbg !94
  br i1 %cusan_isInvalidOrEpoch241, label %cusan_warn242, label %mem.cont243, !dbg !94, !prof !18

mem.cont243:                                      ; preds = %cusan_warn242, %mem.cont212
  store float %61, ptr %cusan_rawPtr216, align 4, !dbg !94, !tbaa !44, !cusan_instrumented !13
  %62 = or disjoint i32 %50, 1, !dbg !95
  %63 = add nuw nsw i32 %62, %36, !dbg !88
  %64 = zext nneg i32 %63 to i64, !dbg !89
  %65 = getelementptr inbounds nuw float, ptr %6, i64 %64, !dbg !89
  %cusan_origPtrInt41 = ptrtoint ptr %6 to i64, !dbg !89
  %cusan_gepPtrInt42 = ptrtoint ptr %65 to i64, !dbg !89
  %cusan_isLocalShifted43 = lshr i64 %cusan_origPtrInt41, 48, !dbg !89
  %cusan_isLocal44 = and i64 %cusan_isLocalShifted43, 1, !dbg !89
  %cusan_dynOff45 = mul i64 %cusan_isLocal44, 8, !dbg !89
  %cusan_dynOff46 = add i64 %cusan_dynOff45, 41, !dbg !89
  %cusan_tagPart47 = lshr i64 %cusan_origPtrInt41, %cusan_dynOff46, !dbg !89
  %cusan_tag48 = and i64 %cusan_tagPart47, 63, !dbg !89
  %cusan_shiftBaseSize49 = add i64 %cusan_tag48, 3, !dbg !89
  %cusan_leastBits50 = xor i64 %cusan_origPtrInt41, %cusan_gepPtrInt42, !dbg !89
  %cusan_isInvalid51 = lshr i64 %cusan_leastBits50, %cusan_shiftBaseSize49, !dbg !89
  %cusan_isInvalidCmp52 = icmp ugt i64 %cusan_isInvalid51, 0, !dbg !89
  %cusan_isInvalidZExt53 = zext i1 %cusan_isInvalidCmp52 to i64, !dbg !89
  %cusan_isInvalidShifted54 = shl i64 %cusan_isInvalidZExt53, 63, !dbg !89
  %cusan_newGEPInt55 = or i64 %cusan_gepPtrInt42, %cusan_isInvalidShifted54, !dbg !89
  %cusan_newGEP56 = inttoptr i64 %cusan_newGEPInt55 to ptr, !dbg !89
  %cusan_ptrInt244 = ptrtoint ptr %cusan_newGEP56 to i64, !dbg !89
  %cusan_isInvalidPtr245 = icmp uge i64 %cusan_ptrInt244, -9223372036854775808, !dbg !89
  %cusan_rawPtrInt246 = and i64 %cusan_ptrInt244, -1152640029630136321, !dbg !89
  %cusan_rawPtr247 = inttoptr i64 %cusan_rawPtrInt246 to ptr, !dbg !89
  %cusan_isLocalShifted248 = lshr i64 %cusan_ptrInt244, 48, !dbg !89
  %cusan_isLocal249 = and i64 %cusan_isLocalShifted248, 1, !dbg !89
  %cusan_dynOff250 = mul i64 %cusan_isLocal249, 8, !dbg !89
  %cusan_dynOff251 = add i64 %cusan_dynOff250, 41, !dbg !89
  %cusan_ptrEpoch252 = lshr i64 %cusan_ptrInt244, 54, !dbg !89
  %cusan_ptrEpochCast253 = trunc i64 %cusan_ptrEpoch252 to i8, !dbg !89
  %cusan_isEpochInvalid254 = icmp ugt i8 %cusan_ptrEpochCast253, %cusan_epochRem, !dbg !89
  %cusan_isLocali1255 = trunc i64 %cusan_isLocal249 to i1, !dbg !89
  %cusan_isEpochInvalidOrPtr256 = and i1 %cusan_isEpochInvalid254, %cusan_isLocali1255, !dbg !89
  %cusan_tagPart257 = lshr i64 %cusan_ptrInt244, %cusan_dynOff251, !dbg !89
  %cusan_tag258 = and i64 %cusan_tagPart257, 63, !dbg !89
  %cusan_alignMask259 = shl i64 8, %cusan_tag258, !dbg !89
  %cusan_alignMask260 = sub i64 %cusan_alignMask259, 1, !dbg !89
  %cusan_alignMask261 = xor i64 %cusan_alignMask260, -1, !dbg !89
  %cusan_alignedPtrInt262 = and i64 %cusan_rawPtrInt246, %cusan_alignMask261, !dbg !89
  %cusan_alignedPtr263 = inttoptr i64 %cusan_alignedPtrInt262 to ptr, !dbg !89
  %cusan_exactSize264 = load i64, ptr %cusan_alignedPtr263, align 8, !dbg !89
  %cusan_bound265 = add i64 %cusan_rawPtrInt246, 4, !dbg !89
  %cusan_sizeBound266 = add i64 %cusan_alignedPtrInt262, %cusan_exactSize264, !dbg !89
  %cusan_isInvalid267 = icmp ugt i64 %cusan_bound265, %cusan_sizeBound266, !dbg !89
  %cusan_accessOff268 = sub i64 %cusan_rawPtrInt246, %cusan_alignedPtrInt262, !dbg !89
  %cusan_isInvalidLeft269 = icmp slt i64 %cusan_accessOff268, 8, !dbg !89
  %cusan_isInvalid270 = or i1 %cusan_isInvalid267, %cusan_isInvalidLeft269, !dbg !89
  %cusan_isInvalidFinal271 = or i1 %cusan_isInvalid270, %cusan_isInvalidPtr245, !dbg !89
  %cusan_isInvalidOrEpoch272 = or i1 %cusan_isInvalidFinal271, %cusan_isEpochInvalidOrPtr256, !dbg !89
  br i1 %cusan_isInvalidOrEpoch272, label %cusan_warn273, label %mem.cont274, !dbg !89, !prof !18

mem.cont274:                                      ; preds = %cusan_warn273, %mem.cont243
  %66 = load float, ptr %cusan_rawPtr247, align 4, !dbg !89, !tbaa !44, !cusan_instrumented !13
  %67 = shl nsw i32 %62, 12, !dbg !90
  %68 = add nsw i32 %67, %26, !dbg !91
  %69 = sext i32 %68 to i64, !dbg !92
  %70 = getelementptr inbounds float, ptr %7, i64 %69, !dbg !92
  %cusan_origPtrInt57 = ptrtoint ptr %7 to i64, !dbg !92
  %cusan_gepPtrInt58 = ptrtoint ptr %70 to i64, !dbg !92
  %cusan_isLocalShifted59 = lshr i64 %cusan_origPtrInt57, 48, !dbg !92
  %cusan_isLocal60 = and i64 %cusan_isLocalShifted59, 1, !dbg !92
  %cusan_dynOff61 = mul i64 %cusan_isLocal60, 8, !dbg !92
  %cusan_dynOff62 = add i64 %cusan_dynOff61, 41, !dbg !92
  %cusan_tagPart63 = lshr i64 %cusan_origPtrInt57, %cusan_dynOff62, !dbg !92
  %cusan_tag64 = and i64 %cusan_tagPart63, 63, !dbg !92
  %cusan_shiftBaseSize65 = add i64 %cusan_tag64, 3, !dbg !92
  %cusan_leastBits66 = xor i64 %cusan_origPtrInt57, %cusan_gepPtrInt58, !dbg !92
  %cusan_isInvalid67 = lshr i64 %cusan_leastBits66, %cusan_shiftBaseSize65, !dbg !92
  %cusan_isInvalidCmp68 = icmp ugt i64 %cusan_isInvalid67, 0, !dbg !92
  %cusan_isInvalidZExt69 = zext i1 %cusan_isInvalidCmp68 to i64, !dbg !92
  %cusan_isInvalidShifted70 = shl i64 %cusan_isInvalidZExt69, 63, !dbg !92
  %cusan_newGEPInt71 = or i64 %cusan_gepPtrInt58, %cusan_isInvalidShifted70, !dbg !92
  %cusan_newGEP72 = inttoptr i64 %cusan_newGEPInt71 to ptr, !dbg !92
  %cusan_ptrInt275 = ptrtoint ptr %cusan_newGEP72 to i64, !dbg !92
  %cusan_isInvalidPtr276 = icmp uge i64 %cusan_ptrInt275, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt277 = and i64 %cusan_ptrInt275, -1152640029630136321, !dbg !92
  %cusan_rawPtr278 = inttoptr i64 %cusan_rawPtrInt277 to ptr, !dbg !92
  %cusan_isLocalShifted279 = lshr i64 %cusan_ptrInt275, 48, !dbg !92
  %cusan_isLocal280 = and i64 %cusan_isLocalShifted279, 1, !dbg !92
  %cusan_dynOff281 = mul i64 %cusan_isLocal280, 8, !dbg !92
  %cusan_dynOff282 = add i64 %cusan_dynOff281, 41, !dbg !92
  %cusan_ptrEpoch283 = lshr i64 %cusan_ptrInt275, 54, !dbg !92
  %cusan_ptrEpochCast284 = trunc i64 %cusan_ptrEpoch283 to i8, !dbg !92
  %cusan_isEpochInvalid285 = icmp ugt i8 %cusan_ptrEpochCast284, %cusan_epochRem, !dbg !92
  %cusan_isLocali1286 = trunc i64 %cusan_isLocal280 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr287 = and i1 %cusan_isEpochInvalid285, %cusan_isLocali1286, !dbg !92
  %cusan_tagPart288 = lshr i64 %cusan_ptrInt275, %cusan_dynOff282, !dbg !92
  %cusan_tag289 = and i64 %cusan_tagPart288, 63, !dbg !92
  %cusan_alignMask290 = shl i64 8, %cusan_tag289, !dbg !92
  %cusan_alignMask291 = sub i64 %cusan_alignMask290, 1, !dbg !92
  %cusan_alignMask292 = xor i64 %cusan_alignMask291, -1, !dbg !92
  %cusan_alignedPtrInt293 = and i64 %cusan_rawPtrInt277, %cusan_alignMask292, !dbg !92
  %cusan_alignedPtr294 = inttoptr i64 %cusan_alignedPtrInt293 to ptr, !dbg !92
  %cusan_exactSize295 = load i64, ptr %cusan_alignedPtr294, align 8, !dbg !92
  %cusan_bound296 = add i64 %cusan_rawPtrInt277, 4, !dbg !92
  %cusan_sizeBound297 = add i64 %cusan_alignedPtrInt293, %cusan_exactSize295, !dbg !92
  %cusan_isInvalid298 = icmp ugt i64 %cusan_bound296, %cusan_sizeBound297, !dbg !92
  %cusan_accessOff299 = sub i64 %cusan_rawPtrInt277, %cusan_alignedPtrInt293, !dbg !92
  %cusan_isInvalidLeft300 = icmp slt i64 %cusan_accessOff299, 8, !dbg !92
  %cusan_isInvalid301 = or i1 %cusan_isInvalid298, %cusan_isInvalidLeft300, !dbg !92
  %cusan_isInvalidFinal302 = or i1 %cusan_isInvalid301, %cusan_isInvalidPtr276, !dbg !92
  %cusan_isInvalidOrEpoch303 = or i1 %cusan_isInvalidFinal302, %cusan_isEpochInvalidOrPtr287, !dbg !92
  br i1 %cusan_isInvalidOrEpoch303, label %cusan_warn304, label %mem.cont305, !dbg !92, !prof !18

mem.cont305:                                      ; preds = %cusan_warn304, %mem.cont274
  %71 = load float, ptr %cusan_rawPtr278, align 4, !dbg !92, !tbaa !44, !cusan_instrumented !13
  %72 = fmul contract float %66, %71, !dbg !93
  %73 = fadd contract float %61, %72, !dbg !94
  %cusan_ptrInt306 = ptrtoint ptr %39 to i64, !dbg !94
  %cusan_isInvalidPtr307 = icmp uge i64 %cusan_ptrInt306, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt308 = and i64 %cusan_ptrInt306, -1152640029630136321, !dbg !94
  %cusan_rawPtr309 = inttoptr i64 %cusan_rawPtrInt308 to ptr, !dbg !94
  %cusan_isLocalShifted310 = lshr i64 %cusan_ptrInt306, 48, !dbg !94
  %cusan_isLocal311 = and i64 %cusan_isLocalShifted310, 1, !dbg !94
  %cusan_dynOff312 = mul i64 %cusan_isLocal311, 8, !dbg !94
  %cusan_dynOff313 = add i64 %cusan_dynOff312, 41, !dbg !94
  %cusan_ptrEpoch314 = lshr i64 %cusan_ptrInt306, 54, !dbg !94
  %cusan_ptrEpochCast315 = trunc i64 %cusan_ptrEpoch314 to i8, !dbg !94
  %cusan_isEpochInvalid316 = icmp ugt i8 %cusan_ptrEpochCast315, %cusan_epochRem, !dbg !94
  %cusan_isLocali1317 = trunc i64 %cusan_isLocal311 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr318 = and i1 %cusan_isEpochInvalid316, %cusan_isLocali1317, !dbg !94
  %cusan_tagPart319 = lshr i64 %cusan_ptrInt306, %cusan_dynOff313, !dbg !94
  %cusan_tag320 = and i64 %cusan_tagPart319, 63, !dbg !94
  %cusan_alignMask321 = shl i64 8, %cusan_tag320, !dbg !94
  %cusan_alignMask322 = sub i64 %cusan_alignMask321, 1, !dbg !94
  %cusan_alignMask323 = xor i64 %cusan_alignMask322, -1, !dbg !94
  %cusan_alignedPtrInt324 = and i64 %cusan_rawPtrInt308, %cusan_alignMask323, !dbg !94
  %cusan_alignedPtr325 = inttoptr i64 %cusan_alignedPtrInt324 to ptr, !dbg !94
  %cusan_exactSize326 = load i64, ptr %cusan_alignedPtr325, align 8, !dbg !94
  %cusan_bound327 = add i64 %cusan_rawPtrInt308, 4, !dbg !94
  %cusan_sizeBound328 = add i64 %cusan_alignedPtrInt324, %cusan_exactSize326, !dbg !94
  %cusan_isInvalid329 = icmp ugt i64 %cusan_bound327, %cusan_sizeBound328, !dbg !94
  %cusan_accessOff330 = sub i64 %cusan_rawPtrInt308, %cusan_alignedPtrInt324, !dbg !94
  %cusan_isInvalidLeft331 = icmp slt i64 %cusan_accessOff330, 8, !dbg !94
  %cusan_isInvalid332 = or i1 %cusan_isInvalid329, %cusan_isInvalidLeft331, !dbg !94
  %cusan_isInvalidFinal333 = or i1 %cusan_isInvalid332, %cusan_isInvalidPtr307, !dbg !94
  %cusan_isInvalidOrEpoch334 = or i1 %cusan_isInvalidFinal333, %cusan_isEpochInvalidOrPtr318, !dbg !94
  br i1 %cusan_isInvalidOrEpoch334, label %cusan_warn335, label %mem.cont336, !dbg !94, !prof !18

mem.cont336:                                      ; preds = %cusan_warn335, %mem.cont305
  store float %73, ptr %cusan_rawPtr309, align 4, !dbg !94, !tbaa !44, !cusan_instrumented !13
  %74 = add nuw i32 %50, 2, !dbg !95
  %75 = icmp eq i32 %74, %47, !dbg !87
  br i1 %75, label %.loopexit.loopexit, label %48, !dbg !87, !llvm.loop !96

.loopexit.loopexit:                               ; preds = %mem.cont336
  br label %.loopexit, !dbg !87

.loopexit:                                        ; preds = %.loopexit.loopexit, %43
  %76 = phi float [ %41, %43 ], [ %73, %.loopexit.loopexit ]
  %77 = phi i32 [ 0, %43 ], [ %74, %.loopexit.loopexit ]
  %78 = icmp eq i32 %44, 0, !dbg !87
  br i1 %78, label %91, label %79, !dbg !87

79:                                               ; preds = %.loopexit
  %80 = add nuw nsw i32 %77, %36, !dbg !88
  %81 = zext nneg i32 %80 to i64, !dbg !89
  %82 = getelementptr inbounds nuw float, ptr %6, i64 %81, !dbg !89
  %cusan_origPtrInt73 = ptrtoint ptr %6 to i64, !dbg !89
  %cusan_gepPtrInt74 = ptrtoint ptr %82 to i64, !dbg !89
  %cusan_isLocalShifted75 = lshr i64 %cusan_origPtrInt73, 48, !dbg !89
  %cusan_isLocal76 = and i64 %cusan_isLocalShifted75, 1, !dbg !89
  %cusan_dynOff77 = mul i64 %cusan_isLocal76, 8, !dbg !89
  %cusan_dynOff78 = add i64 %cusan_dynOff77, 41, !dbg !89
  %cusan_tagPart79 = lshr i64 %cusan_origPtrInt73, %cusan_dynOff78, !dbg !89
  %cusan_tag80 = and i64 %cusan_tagPart79, 63, !dbg !89
  %cusan_shiftBaseSize81 = add i64 %cusan_tag80, 3, !dbg !89
  %cusan_leastBits82 = xor i64 %cusan_origPtrInt73, %cusan_gepPtrInt74, !dbg !89
  %cusan_isInvalid83 = lshr i64 %cusan_leastBits82, %cusan_shiftBaseSize81, !dbg !89
  %cusan_isInvalidCmp84 = icmp ugt i64 %cusan_isInvalid83, 0, !dbg !89
  %cusan_isInvalidZExt85 = zext i1 %cusan_isInvalidCmp84 to i64, !dbg !89
  %cusan_isInvalidShifted86 = shl i64 %cusan_isInvalidZExt85, 63, !dbg !89
  %cusan_newGEPInt87 = or i64 %cusan_gepPtrInt74, %cusan_isInvalidShifted86, !dbg !89
  %cusan_newGEP88 = inttoptr i64 %cusan_newGEPInt87 to ptr, !dbg !89
  %cusan_ptrInt337 = ptrtoint ptr %cusan_newGEP88 to i64, !dbg !89
  %cusan_isInvalidPtr338 = icmp uge i64 %cusan_ptrInt337, -9223372036854775808, !dbg !89
  %cusan_rawPtrInt339 = and i64 %cusan_ptrInt337, -1152640029630136321, !dbg !89
  %cusan_rawPtr340 = inttoptr i64 %cusan_rawPtrInt339 to ptr, !dbg !89
  %cusan_isLocalShifted341 = lshr i64 %cusan_ptrInt337, 48, !dbg !89
  %cusan_isLocal342 = and i64 %cusan_isLocalShifted341, 1, !dbg !89
  %cusan_dynOff343 = mul i64 %cusan_isLocal342, 8, !dbg !89
  %cusan_dynOff344 = add i64 %cusan_dynOff343, 41, !dbg !89
  %cusan_ptrEpoch345 = lshr i64 %cusan_ptrInt337, 54, !dbg !89
  %cusan_ptrEpochCast346 = trunc i64 %cusan_ptrEpoch345 to i8, !dbg !89
  %cusan_isEpochInvalid347 = icmp ugt i8 %cusan_ptrEpochCast346, %cusan_epochRem, !dbg !89
  %cusan_isLocali1348 = trunc i64 %cusan_isLocal342 to i1, !dbg !89
  %cusan_isEpochInvalidOrPtr349 = and i1 %cusan_isEpochInvalid347, %cusan_isLocali1348, !dbg !89
  %cusan_tagPart350 = lshr i64 %cusan_ptrInt337, %cusan_dynOff344, !dbg !89
  %cusan_tag351 = and i64 %cusan_tagPart350, 63, !dbg !89
  %cusan_alignMask352 = shl i64 8, %cusan_tag351, !dbg !89
  %cusan_alignMask353 = sub i64 %cusan_alignMask352, 1, !dbg !89
  %cusan_alignMask354 = xor i64 %cusan_alignMask353, -1, !dbg !89
  %cusan_alignedPtrInt355 = and i64 %cusan_rawPtrInt339, %cusan_alignMask354, !dbg !89
  %cusan_alignedPtr356 = inttoptr i64 %cusan_alignedPtrInt355 to ptr, !dbg !89
  %cusan_exactSize357 = load i64, ptr %cusan_alignedPtr356, align 8, !dbg !89
  %cusan_bound358 = add i64 %cusan_rawPtrInt339, 4, !dbg !89
  %cusan_sizeBound359 = add i64 %cusan_alignedPtrInt355, %cusan_exactSize357, !dbg !89
  %cusan_isInvalid360 = icmp ugt i64 %cusan_bound358, %cusan_sizeBound359, !dbg !89
  %cusan_accessOff361 = sub i64 %cusan_rawPtrInt339, %cusan_alignedPtrInt355, !dbg !89
  %cusan_isInvalidLeft362 = icmp slt i64 %cusan_accessOff361, 8, !dbg !89
  %cusan_isInvalid363 = or i1 %cusan_isInvalid360, %cusan_isInvalidLeft362, !dbg !89
  %cusan_isInvalidFinal364 = or i1 %cusan_isInvalid363, %cusan_isInvalidPtr338, !dbg !89
  %cusan_isInvalidOrEpoch365 = or i1 %cusan_isInvalidFinal364, %cusan_isEpochInvalidOrPtr349, !dbg !89
  br i1 %cusan_isInvalidOrEpoch365, label %cusan_warn366, label %mem.cont367, !dbg !89, !prof !18

mem.cont367:                                      ; preds = %cusan_warn366, %79
  %83 = load float, ptr %cusan_rawPtr340, align 4, !dbg !89, !tbaa !44, !cusan_instrumented !13
  %84 = shl nsw i32 %77, 12, !dbg !90
  %85 = add nsw i32 %84, %26, !dbg !91
  %86 = sext i32 %85 to i64, !dbg !92
  %87 = getelementptr inbounds float, ptr %7, i64 %86, !dbg !92
  %cusan_origPtrInt89 = ptrtoint ptr %7 to i64, !dbg !92
  %cusan_gepPtrInt90 = ptrtoint ptr %87 to i64, !dbg !92
  %cusan_isLocalShifted91 = lshr i64 %cusan_origPtrInt89, 48, !dbg !92
  %cusan_isLocal92 = and i64 %cusan_isLocalShifted91, 1, !dbg !92
  %cusan_dynOff93 = mul i64 %cusan_isLocal92, 8, !dbg !92
  %cusan_dynOff94 = add i64 %cusan_dynOff93, 41, !dbg !92
  %cusan_tagPart95 = lshr i64 %cusan_origPtrInt89, %cusan_dynOff94, !dbg !92
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !92
  %cusan_shiftBaseSize97 = add i64 %cusan_tag96, 3, !dbg !92
  %cusan_leastBits98 = xor i64 %cusan_origPtrInt89, %cusan_gepPtrInt90, !dbg !92
  %cusan_isInvalid99 = lshr i64 %cusan_leastBits98, %cusan_shiftBaseSize97, !dbg !92
  %cusan_isInvalidCmp100 = icmp ugt i64 %cusan_isInvalid99, 0, !dbg !92
  %cusan_isInvalidZExt101 = zext i1 %cusan_isInvalidCmp100 to i64, !dbg !92
  %cusan_isInvalidShifted102 = shl i64 %cusan_isInvalidZExt101, 63, !dbg !92
  %cusan_newGEPInt103 = or i64 %cusan_gepPtrInt90, %cusan_isInvalidShifted102, !dbg !92
  %cusan_newGEP104 = inttoptr i64 %cusan_newGEPInt103 to ptr, !dbg !92
  %cusan_ptrInt368 = ptrtoint ptr %cusan_newGEP104 to i64, !dbg !92
  %cusan_isInvalidPtr369 = icmp uge i64 %cusan_ptrInt368, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt370 = and i64 %cusan_ptrInt368, -1152640029630136321, !dbg !92
  %cusan_rawPtr371 = inttoptr i64 %cusan_rawPtrInt370 to ptr, !dbg !92
  %cusan_isLocalShifted372 = lshr i64 %cusan_ptrInt368, 48, !dbg !92
  %cusan_isLocal373 = and i64 %cusan_isLocalShifted372, 1, !dbg !92
  %cusan_dynOff374 = mul i64 %cusan_isLocal373, 8, !dbg !92
  %cusan_dynOff375 = add i64 %cusan_dynOff374, 41, !dbg !92
  %cusan_ptrEpoch376 = lshr i64 %cusan_ptrInt368, 54, !dbg !92
  %cusan_ptrEpochCast377 = trunc i64 %cusan_ptrEpoch376 to i8, !dbg !92
  %cusan_isEpochInvalid378 = icmp ugt i8 %cusan_ptrEpochCast377, %cusan_epochRem, !dbg !92
  %cusan_isLocali1379 = trunc i64 %cusan_isLocal373 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr380 = and i1 %cusan_isEpochInvalid378, %cusan_isLocali1379, !dbg !92
  %cusan_tagPart381 = lshr i64 %cusan_ptrInt368, %cusan_dynOff375, !dbg !92
  %cusan_tag382 = and i64 %cusan_tagPart381, 63, !dbg !92
  %cusan_alignMask383 = shl i64 8, %cusan_tag382, !dbg !92
  %cusan_alignMask384 = sub i64 %cusan_alignMask383, 1, !dbg !92
  %cusan_alignMask385 = xor i64 %cusan_alignMask384, -1, !dbg !92
  %cusan_alignedPtrInt386 = and i64 %cusan_rawPtrInt370, %cusan_alignMask385, !dbg !92
  %cusan_alignedPtr387 = inttoptr i64 %cusan_alignedPtrInt386 to ptr, !dbg !92
  %cusan_exactSize388 = load i64, ptr %cusan_alignedPtr387, align 8, !dbg !92
  %cusan_bound389 = add i64 %cusan_rawPtrInt370, 4, !dbg !92
  %cusan_sizeBound390 = add i64 %cusan_alignedPtrInt386, %cusan_exactSize388, !dbg !92
  %cusan_isInvalid391 = icmp ugt i64 %cusan_bound389, %cusan_sizeBound390, !dbg !92
  %cusan_accessOff392 = sub i64 %cusan_rawPtrInt370, %cusan_alignedPtrInt386, !dbg !92
  %cusan_isInvalidLeft393 = icmp slt i64 %cusan_accessOff392, 8, !dbg !92
  %cusan_isInvalid394 = or i1 %cusan_isInvalid391, %cusan_isInvalidLeft393, !dbg !92
  %cusan_isInvalidFinal395 = or i1 %cusan_isInvalid394, %cusan_isInvalidPtr369, !dbg !92
  %cusan_isInvalidOrEpoch396 = or i1 %cusan_isInvalidFinal395, %cusan_isEpochInvalidOrPtr380, !dbg !92
  br i1 %cusan_isInvalidOrEpoch396, label %cusan_warn397, label %mem.cont398, !dbg !92, !prof !18

mem.cont398:                                      ; preds = %cusan_warn397, %mem.cont367
  %88 = load float, ptr %cusan_rawPtr371, align 4, !dbg !92, !tbaa !44, !cusan_instrumented !13
  %89 = fmul contract float %83, %88, !dbg !93
  %90 = fadd contract float %76, %89, !dbg !94
  %cusan_ptrInt399 = ptrtoint ptr %cusan_newGEP to i64, !dbg !94
  %cusan_isInvalidPtr400 = icmp uge i64 %cusan_ptrInt399, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt401 = and i64 %cusan_ptrInt399, -1152640029630136321, !dbg !94
  %cusan_rawPtr402 = inttoptr i64 %cusan_rawPtrInt401 to ptr, !dbg !94
  %cusan_isLocalShifted403 = lshr i64 %cusan_ptrInt399, 48, !dbg !94
  %cusan_isLocal404 = and i64 %cusan_isLocalShifted403, 1, !dbg !94
  %cusan_dynOff405 = mul i64 %cusan_isLocal404, 8, !dbg !94
  %cusan_dynOff406 = add i64 %cusan_dynOff405, 41, !dbg !94
  %cusan_ptrEpoch407 = lshr i64 %cusan_ptrInt399, 54, !dbg !94
  %cusan_ptrEpochCast408 = trunc i64 %cusan_ptrEpoch407 to i8, !dbg !94
  %cusan_isEpochInvalid409 = icmp ugt i8 %cusan_ptrEpochCast408, %cusan_epochRem, !dbg !94
  %cusan_isLocali1410 = trunc i64 %cusan_isLocal404 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr411 = and i1 %cusan_isEpochInvalid409, %cusan_isLocali1410, !dbg !94
  %cusan_tagPart412 = lshr i64 %cusan_ptrInt399, %cusan_dynOff406, !dbg !94
  %cusan_tag413 = and i64 %cusan_tagPart412, 63, !dbg !94
  %cusan_alignMask414 = shl i64 8, %cusan_tag413, !dbg !94
  %cusan_alignMask415 = sub i64 %cusan_alignMask414, 1, !dbg !94
  %cusan_alignMask416 = xor i64 %cusan_alignMask415, -1, !dbg !94
  %cusan_alignedPtrInt417 = and i64 %cusan_rawPtrInt401, %cusan_alignMask416, !dbg !94
  %cusan_alignedPtr418 = inttoptr i64 %cusan_alignedPtrInt417 to ptr, !dbg !94
  %cusan_exactSize419 = load i64, ptr %cusan_alignedPtr418, align 8, !dbg !94
  %cusan_bound420 = add i64 %cusan_rawPtrInt401, 4, !dbg !94
  %cusan_sizeBound421 = add i64 %cusan_alignedPtrInt417, %cusan_exactSize419, !dbg !94
  %cusan_isInvalid422 = icmp ugt i64 %cusan_bound420, %cusan_sizeBound421, !dbg !94
  %cusan_accessOff423 = sub i64 %cusan_rawPtrInt401, %cusan_alignedPtrInt417, !dbg !94
  %cusan_isInvalidLeft424 = icmp slt i64 %cusan_accessOff423, 8, !dbg !94
  %cusan_isInvalid425 = or i1 %cusan_isInvalid422, %cusan_isInvalidLeft424, !dbg !94
  %cusan_isInvalidFinal426 = or i1 %cusan_isInvalid425, %cusan_isInvalidPtr400, !dbg !94
  %cusan_isInvalidOrEpoch427 = or i1 %cusan_isInvalidFinal426, %cusan_isEpochInvalidOrPtr411, !dbg !94
  br i1 %cusan_isInvalidOrEpoch427, label %cusan_warn428, label %mem.cont429, !dbg !94, !prof !18

mem.cont429:                                      ; preds = %cusan_warn428, %mem.cont398
  store float %90, ptr %cusan_rawPtr402, align 4, !dbg !94, !tbaa !44, !cusan_instrumented !13
  br label %91, !dbg !98

91:                                               ; preds = %mem.cont429, %.loopexit, %mem.cont150, %mem.cont
  ret void, !dbg !98

cusan_warn:                                       ; preds = %9
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !64, !cusan_instrumented !13
  br label %mem.cont, !dbg !64

cusan_warn118:                                    ; preds = %35
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont119, !dbg !85

cusan_warn149:                                    ; preds = %mem.cont119
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont150, !dbg !85

cusan_warn180:                                    ; preds = %48
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !13
  br label %mem.cont181, !dbg !89

cusan_warn211:                                    ; preds = %mem.cont181
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont212, !dbg !92

cusan_warn242:                                    ; preds = %mem.cont212
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont243, !dbg !94

cusan_warn273:                                    ; preds = %mem.cont243
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !13
  br label %mem.cont274, !dbg !89

cusan_warn304:                                    ; preds = %mem.cont274
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont305, !dbg !92

cusan_warn335:                                    ; preds = %mem.cont305
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont336, !dbg !94

cusan_warn366:                                    ; preds = %79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !13
  br label %mem.cont367, !dbg !89

cusan_warn397:                                    ; preds = %mem.cont367
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont398, !dbg !92

cusan_warn428:                                    ; preds = %mem.cont398
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont429, !dbg !94
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #1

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
!7 = !DIFile(filename: "2mm.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/2MM")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "mm2_kernel1", scope: !7, file: !7, line: 94, type: !12, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 97, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 97, column: 24, scope: !11)
!22 = !DILocation(line: 97, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 97, column: 37, scope: !11)
!26 = !DILocation(line: 97, column: 35, scope: !11)
!27 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 98, column: 11, scope: !11)
!30 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 98, column: 24, scope: !11)
!33 = !DILocation(line: 98, column: 22, scope: !11)
!34 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 98, column: 37, scope: !11)
!37 = !DILocation(line: 98, column: 35, scope: !11)
!38 = !DILocation(line: 100, column: 10, scope: !11)
!39 = !DILocation(line: 100, column: 20, scope: !11)
!40 = !DILocation(line: 101, column: 11, scope: !11)
!41 = !DILocation(line: 101, column: 16, scope: !11)
!42 = !DILocation(line: 101, column: 5, scope: !11)
!43 = !DILocation(line: 101, column: 21, scope: !11)
!44 = !{!45, !45, i64 0}
!45 = !{!"float", !46, i64 0}
!46 = !{!"omnipotent char", !47, i64 0}
!47 = !{!"Simple C++ TBAA"}
!48 = !DILocation(line: 103, column: 19, scope: !11)
!49 = !DILocation(line: 103, column: 5, scope: !11)
!50 = !DILocation(line: 104, column: 43, scope: !11)
!51 = !DILocation(line: 104, column: 34, scope: !11)
!52 = !DILocation(line: 104, column: 32, scope: !11)
!53 = !DILocation(line: 104, column: 54, scope: !11)
!54 = !DILocation(line: 104, column: 59, scope: !11)
!55 = !DILocation(line: 104, column: 50, scope: !11)
!56 = !DILocation(line: 104, column: 48, scope: !11)
!57 = !DILocation(line: 104, column: 23, scope: !11)
!58 = !DILocation(line: 103, column: 30, scope: !11)
!59 = distinct !{!59, !49, !60, !61}
!60 = !DILocation(line: 105, column: 5, scope: !11)
!61 = !{!"llvm.loop.mustprogress"}
!62 = !DILocation(line: 107, column: 1, scope: !11)
!63 = distinct !DISubprogram(name: "mm2_kernel2", scope: !7, file: !7, line: 109, type: !12, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!64 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !65)
!65 = distinct !DILocation(line: 112, column: 11, scope: !63)
!66 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !67)
!67 = distinct !DILocation(line: 112, column: 24, scope: !63)
!68 = !DILocation(line: 112, column: 22, scope: !63)
!69 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !70)
!70 = distinct !DILocation(line: 112, column: 37, scope: !63)
!71 = !DILocation(line: 112, column: 35, scope: !63)
!72 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !73)
!73 = distinct !DILocation(line: 113, column: 11, scope: !63)
!74 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !75)
!75 = distinct !DILocation(line: 113, column: 24, scope: !63)
!76 = !DILocation(line: 113, column: 22, scope: !63)
!77 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !78)
!78 = distinct !DILocation(line: 113, column: 37, scope: !63)
!79 = !DILocation(line: 113, column: 35, scope: !63)
!80 = !DILocation(line: 115, column: 10, scope: !63)
!81 = !DILocation(line: 115, column: 20, scope: !63)
!82 = !DILocation(line: 116, column: 9, scope: !63)
!83 = !DILocation(line: 116, column: 14, scope: !63)
!84 = !DILocation(line: 116, column: 5, scope: !63)
!85 = !DILocation(line: 116, column: 19, scope: !63)
!86 = !DILocation(line: 118, column: 19, scope: !63)
!87 = !DILocation(line: 118, column: 5, scope: !63)
!88 = !DILocation(line: 119, column: 35, scope: !63)
!89 = !DILocation(line: 119, column: 24, scope: !63)
!90 = !DILocation(line: 119, column: 46, scope: !63)
!91 = !DILocation(line: 119, column: 51, scope: !63)
!92 = !DILocation(line: 119, column: 42, scope: !63)
!93 = !DILocation(line: 119, column: 40, scope: !63)
!94 = !DILocation(line: 119, column: 21, scope: !63)
!95 = !DILocation(line: 118, column: 30, scope: !63)
!96 = distinct !{!96, !87, !97, !61}
!97 = !DILocation(line: 120, column: 5, scope: !63)
!98 = !DILocation(line: 122, column: 1, scope: !63)
