; ModuleID = '3mm.dev.ll'
source_filename = "3mm.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mm3_kernel1iiiiiPfS_S_(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef writeonly captures(none) %7) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid105 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid105, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %8
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %23 = mul i32 %21, %22, !dbg !22
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %25 = add i32 %23, %24, !dbg !26
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !27
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !30
  %28 = mul nuw nsw i32 %26, %27, !dbg !33
  %29 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !34
  %30 = add nuw nsw i32 %28, %29, !dbg !37
  %31 = icmp slt i32 %30, %0, !dbg !38
  %32 = icmp slt i32 %25, %1
  %33 = and i1 %31, %32, !dbg !39
  br i1 %33, label %34, label %88, !dbg !39

34:                                               ; preds = %mem.cont
  %35 = shl nsw i32 %30, 12, !dbg !40
  %36 = add nsw i32 %35, %25, !dbg !41
  %37 = sext i32 %36 to i64, !dbg !42
  %38 = getelementptr inbounds float, ptr %7, i64 %37, !dbg !42
  %cusan_origPtrInt = ptrtoint ptr %7 to i64, !dbg !43
  %cusan_gepPtrInt = ptrtoint ptr %38 to i64, !dbg !43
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
  %cusan_ptrInt = ptrtoint ptr %38 to i64, !dbg !43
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

mem.cont119:                                      ; preds = %cusan_warn118, %34
  store float 0.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !43, !tbaa !44, !cusan_instrumented !13
  %39 = icmp sgt i32 %2, 0, !dbg !48
  br i1 %39, label %40, label %88, !dbg !49

40:                                               ; preds = %mem.cont119
  %41 = and i32 %2, 1, !dbg !49
  %42 = icmp eq i32 %2, 1, !dbg !49
  br i1 %42, label %.loopexit, label %43, !dbg !49

43:                                               ; preds = %40
  %44 = and i32 %2, 2147483646, !dbg !49
  br label %45, !dbg !49

45:                                               ; preds = %mem.cont305, %43
  %46 = phi float [ 0.000000e+00, %43 ], [ %70, %mem.cont305 ], !dbg !50
  %47 = phi i32 [ 0, %43 ], [ %71, %mem.cont305 ]
  %48 = add nuw nsw i32 %47, %35, !dbg !50
  %49 = zext nneg i32 %48 to i64, !dbg !51
  %50 = getelementptr inbounds nuw float, ptr %5, i64 %49, !dbg !51
  %cusan_origPtrInt9 = ptrtoint ptr %5 to i64, !dbg !51
  %cusan_gepPtrInt10 = ptrtoint ptr %50 to i64, !dbg !51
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

mem.cont150:                                      ; preds = %cusan_warn149, %45
  %51 = load float, ptr %cusan_rawPtr123, align 4, !dbg !51, !tbaa !44, !cusan_instrumented !13
  %52 = shl nsw i32 %47, 12, !dbg !52
  %53 = add nsw i32 %52, %25, !dbg !53
  %54 = sext i32 %53 to i64, !dbg !54
  %55 = getelementptr inbounds float, ptr %6, i64 %54, !dbg !54
  %cusan_origPtrInt25 = ptrtoint ptr %6 to i64, !dbg !54
  %cusan_gepPtrInt26 = ptrtoint ptr %55 to i64, !dbg !54
  %cusan_isLocalShifted27 = lshr i64 %cusan_origPtrInt25, 48, !dbg !54
  %cusan_isLocal28 = and i64 %cusan_isLocalShifted27, 1, !dbg !54
  %cusan_dynOff29 = mul i64 %cusan_isLocal28, 8, !dbg !54
  %cusan_dynOff30 = add i64 %cusan_dynOff29, 41, !dbg !54
  %cusan_tagPart31 = lshr i64 %cusan_origPtrInt25, %cusan_dynOff30, !dbg !54
  %cusan_tag32 = and i64 %cusan_tagPart31, 63, !dbg !54
  %cusan_shiftBaseSize33 = add i64 %cusan_tag32, 3, !dbg !54
  %cusan_leastBits34 = xor i64 %cusan_origPtrInt25, %cusan_gepPtrInt26, !dbg !54
  %cusan_isInvalid35 = lshr i64 %cusan_leastBits34, %cusan_shiftBaseSize33, !dbg !54
  %cusan_isInvalidCmp36 = icmp ugt i64 %cusan_isInvalid35, 0, !dbg !54
  %cusan_isInvalidZExt37 = zext i1 %cusan_isInvalidCmp36 to i64, !dbg !54
  %cusan_isInvalidShifted38 = shl i64 %cusan_isInvalidZExt37, 63, !dbg !54
  %cusan_newGEPInt39 = or i64 %cusan_gepPtrInt26, %cusan_isInvalidShifted38, !dbg !54
  %cusan_newGEP40 = inttoptr i64 %cusan_newGEPInt39 to ptr, !dbg !54
  %cusan_ptrInt151 = ptrtoint ptr %cusan_newGEP40 to i64, !dbg !54
  %cusan_isInvalidPtr152 = icmp uge i64 %cusan_ptrInt151, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt153 = and i64 %cusan_ptrInt151, -1152640029630136321, !dbg !54
  %cusan_rawPtr154 = inttoptr i64 %cusan_rawPtrInt153 to ptr, !dbg !54
  %cusan_isLocalShifted155 = lshr i64 %cusan_ptrInt151, 48, !dbg !54
  %cusan_isLocal156 = and i64 %cusan_isLocalShifted155, 1, !dbg !54
  %cusan_dynOff157 = mul i64 %cusan_isLocal156, 8, !dbg !54
  %cusan_dynOff158 = add i64 %cusan_dynOff157, 41, !dbg !54
  %cusan_ptrEpoch159 = lshr i64 %cusan_ptrInt151, 54, !dbg !54
  %cusan_ptrEpochCast160 = trunc i64 %cusan_ptrEpoch159 to i8, !dbg !54
  %cusan_isEpochInvalid161 = icmp ugt i8 %cusan_ptrEpochCast160, %cusan_epochRem, !dbg !54
  %cusan_isLocali1162 = trunc i64 %cusan_isLocal156 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr163 = and i1 %cusan_isEpochInvalid161, %cusan_isLocali1162, !dbg !54
  %cusan_tagPart164 = lshr i64 %cusan_ptrInt151, %cusan_dynOff158, !dbg !54
  %cusan_tag165 = and i64 %cusan_tagPart164, 63, !dbg !54
  %cusan_alignMask166 = shl i64 8, %cusan_tag165, !dbg !54
  %cusan_alignMask167 = sub i64 %cusan_alignMask166, 1, !dbg !54
  %cusan_alignMask168 = xor i64 %cusan_alignMask167, -1, !dbg !54
  %cusan_alignedPtrInt169 = and i64 %cusan_rawPtrInt153, %cusan_alignMask168, !dbg !54
  %cusan_alignedPtr170 = inttoptr i64 %cusan_alignedPtrInt169 to ptr, !dbg !54
  %cusan_exactSize171 = load i64, ptr %cusan_alignedPtr170, align 8, !dbg !54
  %cusan_bound172 = add i64 %cusan_rawPtrInt153, 4, !dbg !54
  %cusan_sizeBound173 = add i64 %cusan_alignedPtrInt169, %cusan_exactSize171, !dbg !54
  %cusan_isInvalid174 = icmp ugt i64 %cusan_bound172, %cusan_sizeBound173, !dbg !54
  %cusan_accessOff175 = sub i64 %cusan_rawPtrInt153, %cusan_alignedPtrInt169, !dbg !54
  %cusan_isInvalidLeft176 = icmp slt i64 %cusan_accessOff175, 8, !dbg !54
  %cusan_isInvalid177 = or i1 %cusan_isInvalid174, %cusan_isInvalidLeft176, !dbg !54
  %cusan_isInvalidFinal178 = or i1 %cusan_isInvalid177, %cusan_isInvalidPtr152, !dbg !54
  %cusan_isInvalidOrEpoch179 = or i1 %cusan_isInvalidFinal178, %cusan_isEpochInvalidOrPtr163, !dbg !54
  br i1 %cusan_isInvalidOrEpoch179, label %cusan_warn180, label %mem.cont181, !dbg !54, !prof !18

mem.cont181:                                      ; preds = %cusan_warn180, %mem.cont150
  %56 = load float, ptr %cusan_rawPtr154, align 4, !dbg !54, !tbaa !44, !cusan_instrumented !13
  %57 = fmul contract float %51, %56, !dbg !55
  %58 = fadd contract float %46, %57, !dbg !56
  %cusan_ptrInt182 = ptrtoint ptr %38 to i64, !dbg !56
  %cusan_isInvalidPtr183 = icmp uge i64 %cusan_ptrInt182, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt184 = and i64 %cusan_ptrInt182, -1152640029630136321, !dbg !56
  %cusan_rawPtr185 = inttoptr i64 %cusan_rawPtrInt184 to ptr, !dbg !56
  %cusan_isLocalShifted186 = lshr i64 %cusan_ptrInt182, 48, !dbg !56
  %cusan_isLocal187 = and i64 %cusan_isLocalShifted186, 1, !dbg !56
  %cusan_dynOff188 = mul i64 %cusan_isLocal187, 8, !dbg !56
  %cusan_dynOff189 = add i64 %cusan_dynOff188, 41, !dbg !56
  %cusan_ptrEpoch190 = lshr i64 %cusan_ptrInt182, 54, !dbg !56
  %cusan_ptrEpochCast191 = trunc i64 %cusan_ptrEpoch190 to i8, !dbg !56
  %cusan_isEpochInvalid192 = icmp ugt i8 %cusan_ptrEpochCast191, %cusan_epochRem, !dbg !56
  %cusan_isLocali1193 = trunc i64 %cusan_isLocal187 to i1, !dbg !56
  %cusan_isEpochInvalidOrPtr194 = and i1 %cusan_isEpochInvalid192, %cusan_isLocali1193, !dbg !56
  %cusan_tagPart195 = lshr i64 %cusan_ptrInt182, %cusan_dynOff189, !dbg !56
  %cusan_tag196 = and i64 %cusan_tagPart195, 63, !dbg !56
  %cusan_alignMask197 = shl i64 8, %cusan_tag196, !dbg !56
  %cusan_alignMask198 = sub i64 %cusan_alignMask197, 1, !dbg !56
  %cusan_alignMask199 = xor i64 %cusan_alignMask198, -1, !dbg !56
  %cusan_alignedPtrInt200 = and i64 %cusan_rawPtrInt184, %cusan_alignMask199, !dbg !56
  %cusan_alignedPtr201 = inttoptr i64 %cusan_alignedPtrInt200 to ptr, !dbg !56
  %cusan_exactSize202 = load i64, ptr %cusan_alignedPtr201, align 8, !dbg !56
  %cusan_bound203 = add i64 %cusan_rawPtrInt184, 4, !dbg !56
  %cusan_sizeBound204 = add i64 %cusan_alignedPtrInt200, %cusan_exactSize202, !dbg !56
  %cusan_isInvalid205 = icmp ugt i64 %cusan_bound203, %cusan_sizeBound204, !dbg !56
  %cusan_accessOff206 = sub i64 %cusan_rawPtrInt184, %cusan_alignedPtrInt200, !dbg !56
  %cusan_isInvalidLeft207 = icmp slt i64 %cusan_accessOff206, 8, !dbg !56
  %cusan_isInvalid208 = or i1 %cusan_isInvalid205, %cusan_isInvalidLeft207, !dbg !56
  %cusan_isInvalidFinal209 = or i1 %cusan_isInvalid208, %cusan_isInvalidPtr183, !dbg !56
  %cusan_isInvalidOrEpoch210 = or i1 %cusan_isInvalidFinal209, %cusan_isEpochInvalidOrPtr194, !dbg !56
  br i1 %cusan_isInvalidOrEpoch210, label %cusan_warn211, label %mem.cont212, !dbg !56, !prof !18

mem.cont212:                                      ; preds = %cusan_warn211, %mem.cont181
  store float %58, ptr %cusan_rawPtr185, align 4, !dbg !56, !tbaa !44, !cusan_instrumented !13
  %59 = or disjoint i32 %47, 1, !dbg !57
  %60 = add nuw nsw i32 %59, %35, !dbg !50
  %61 = zext nneg i32 %60 to i64, !dbg !51
  %62 = getelementptr inbounds nuw float, ptr %5, i64 %61, !dbg !51
  %cusan_origPtrInt41 = ptrtoint ptr %5 to i64, !dbg !51
  %cusan_gepPtrInt42 = ptrtoint ptr %62 to i64, !dbg !51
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
  %63 = load float, ptr %cusan_rawPtr216, align 4, !dbg !51, !tbaa !44, !cusan_instrumented !13
  %64 = shl nsw i32 %59, 12, !dbg !52
  %65 = add nsw i32 %64, %25, !dbg !53
  %66 = sext i32 %65 to i64, !dbg !54
  %67 = getelementptr inbounds float, ptr %6, i64 %66, !dbg !54
  %cusan_origPtrInt57 = ptrtoint ptr %6 to i64, !dbg !54
  %cusan_gepPtrInt58 = ptrtoint ptr %67 to i64, !dbg !54
  %cusan_isLocalShifted59 = lshr i64 %cusan_origPtrInt57, 48, !dbg !54
  %cusan_isLocal60 = and i64 %cusan_isLocalShifted59, 1, !dbg !54
  %cusan_dynOff61 = mul i64 %cusan_isLocal60, 8, !dbg !54
  %cusan_dynOff62 = add i64 %cusan_dynOff61, 41, !dbg !54
  %cusan_tagPart63 = lshr i64 %cusan_origPtrInt57, %cusan_dynOff62, !dbg !54
  %cusan_tag64 = and i64 %cusan_tagPart63, 63, !dbg !54
  %cusan_shiftBaseSize65 = add i64 %cusan_tag64, 3, !dbg !54
  %cusan_leastBits66 = xor i64 %cusan_origPtrInt57, %cusan_gepPtrInt58, !dbg !54
  %cusan_isInvalid67 = lshr i64 %cusan_leastBits66, %cusan_shiftBaseSize65, !dbg !54
  %cusan_isInvalidCmp68 = icmp ugt i64 %cusan_isInvalid67, 0, !dbg !54
  %cusan_isInvalidZExt69 = zext i1 %cusan_isInvalidCmp68 to i64, !dbg !54
  %cusan_isInvalidShifted70 = shl i64 %cusan_isInvalidZExt69, 63, !dbg !54
  %cusan_newGEPInt71 = or i64 %cusan_gepPtrInt58, %cusan_isInvalidShifted70, !dbg !54
  %cusan_newGEP72 = inttoptr i64 %cusan_newGEPInt71 to ptr, !dbg !54
  %cusan_ptrInt244 = ptrtoint ptr %cusan_newGEP72 to i64, !dbg !54
  %cusan_isInvalidPtr245 = icmp uge i64 %cusan_ptrInt244, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt246 = and i64 %cusan_ptrInt244, -1152640029630136321, !dbg !54
  %cusan_rawPtr247 = inttoptr i64 %cusan_rawPtrInt246 to ptr, !dbg !54
  %cusan_isLocalShifted248 = lshr i64 %cusan_ptrInt244, 48, !dbg !54
  %cusan_isLocal249 = and i64 %cusan_isLocalShifted248, 1, !dbg !54
  %cusan_dynOff250 = mul i64 %cusan_isLocal249, 8, !dbg !54
  %cusan_dynOff251 = add i64 %cusan_dynOff250, 41, !dbg !54
  %cusan_ptrEpoch252 = lshr i64 %cusan_ptrInt244, 54, !dbg !54
  %cusan_ptrEpochCast253 = trunc i64 %cusan_ptrEpoch252 to i8, !dbg !54
  %cusan_isEpochInvalid254 = icmp ugt i8 %cusan_ptrEpochCast253, %cusan_epochRem, !dbg !54
  %cusan_isLocali1255 = trunc i64 %cusan_isLocal249 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr256 = and i1 %cusan_isEpochInvalid254, %cusan_isLocali1255, !dbg !54
  %cusan_tagPart257 = lshr i64 %cusan_ptrInt244, %cusan_dynOff251, !dbg !54
  %cusan_tag258 = and i64 %cusan_tagPart257, 63, !dbg !54
  %cusan_alignMask259 = shl i64 8, %cusan_tag258, !dbg !54
  %cusan_alignMask260 = sub i64 %cusan_alignMask259, 1, !dbg !54
  %cusan_alignMask261 = xor i64 %cusan_alignMask260, -1, !dbg !54
  %cusan_alignedPtrInt262 = and i64 %cusan_rawPtrInt246, %cusan_alignMask261, !dbg !54
  %cusan_alignedPtr263 = inttoptr i64 %cusan_alignedPtrInt262 to ptr, !dbg !54
  %cusan_exactSize264 = load i64, ptr %cusan_alignedPtr263, align 8, !dbg !54
  %cusan_bound265 = add i64 %cusan_rawPtrInt246, 4, !dbg !54
  %cusan_sizeBound266 = add i64 %cusan_alignedPtrInt262, %cusan_exactSize264, !dbg !54
  %cusan_isInvalid267 = icmp ugt i64 %cusan_bound265, %cusan_sizeBound266, !dbg !54
  %cusan_accessOff268 = sub i64 %cusan_rawPtrInt246, %cusan_alignedPtrInt262, !dbg !54
  %cusan_isInvalidLeft269 = icmp slt i64 %cusan_accessOff268, 8, !dbg !54
  %cusan_isInvalid270 = or i1 %cusan_isInvalid267, %cusan_isInvalidLeft269, !dbg !54
  %cusan_isInvalidFinal271 = or i1 %cusan_isInvalid270, %cusan_isInvalidPtr245, !dbg !54
  %cusan_isInvalidOrEpoch272 = or i1 %cusan_isInvalidFinal271, %cusan_isEpochInvalidOrPtr256, !dbg !54
  br i1 %cusan_isInvalidOrEpoch272, label %cusan_warn273, label %mem.cont274, !dbg !54, !prof !18

mem.cont274:                                      ; preds = %cusan_warn273, %mem.cont243
  %68 = load float, ptr %cusan_rawPtr247, align 4, !dbg !54, !tbaa !44, !cusan_instrumented !13
  %69 = fmul contract float %63, %68, !dbg !55
  %70 = fadd contract float %58, %69, !dbg !56
  %cusan_ptrInt275 = ptrtoint ptr %38 to i64, !dbg !56
  %cusan_isInvalidPtr276 = icmp uge i64 %cusan_ptrInt275, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt277 = and i64 %cusan_ptrInt275, -1152640029630136321, !dbg !56
  %cusan_rawPtr278 = inttoptr i64 %cusan_rawPtrInt277 to ptr, !dbg !56
  %cusan_isLocalShifted279 = lshr i64 %cusan_ptrInt275, 48, !dbg !56
  %cusan_isLocal280 = and i64 %cusan_isLocalShifted279, 1, !dbg !56
  %cusan_dynOff281 = mul i64 %cusan_isLocal280, 8, !dbg !56
  %cusan_dynOff282 = add i64 %cusan_dynOff281, 41, !dbg !56
  %cusan_ptrEpoch283 = lshr i64 %cusan_ptrInt275, 54, !dbg !56
  %cusan_ptrEpochCast284 = trunc i64 %cusan_ptrEpoch283 to i8, !dbg !56
  %cusan_isEpochInvalid285 = icmp ugt i8 %cusan_ptrEpochCast284, %cusan_epochRem, !dbg !56
  %cusan_isLocali1286 = trunc i64 %cusan_isLocal280 to i1, !dbg !56
  %cusan_isEpochInvalidOrPtr287 = and i1 %cusan_isEpochInvalid285, %cusan_isLocali1286, !dbg !56
  %cusan_tagPart288 = lshr i64 %cusan_ptrInt275, %cusan_dynOff282, !dbg !56
  %cusan_tag289 = and i64 %cusan_tagPart288, 63, !dbg !56
  %cusan_alignMask290 = shl i64 8, %cusan_tag289, !dbg !56
  %cusan_alignMask291 = sub i64 %cusan_alignMask290, 1, !dbg !56
  %cusan_alignMask292 = xor i64 %cusan_alignMask291, -1, !dbg !56
  %cusan_alignedPtrInt293 = and i64 %cusan_rawPtrInt277, %cusan_alignMask292, !dbg !56
  %cusan_alignedPtr294 = inttoptr i64 %cusan_alignedPtrInt293 to ptr, !dbg !56
  %cusan_exactSize295 = load i64, ptr %cusan_alignedPtr294, align 8, !dbg !56
  %cusan_bound296 = add i64 %cusan_rawPtrInt277, 4, !dbg !56
  %cusan_sizeBound297 = add i64 %cusan_alignedPtrInt293, %cusan_exactSize295, !dbg !56
  %cusan_isInvalid298 = icmp ugt i64 %cusan_bound296, %cusan_sizeBound297, !dbg !56
  %cusan_accessOff299 = sub i64 %cusan_rawPtrInt277, %cusan_alignedPtrInt293, !dbg !56
  %cusan_isInvalidLeft300 = icmp slt i64 %cusan_accessOff299, 8, !dbg !56
  %cusan_isInvalid301 = or i1 %cusan_isInvalid298, %cusan_isInvalidLeft300, !dbg !56
  %cusan_isInvalidFinal302 = or i1 %cusan_isInvalid301, %cusan_isInvalidPtr276, !dbg !56
  %cusan_isInvalidOrEpoch303 = or i1 %cusan_isInvalidFinal302, %cusan_isEpochInvalidOrPtr287, !dbg !56
  br i1 %cusan_isInvalidOrEpoch303, label %cusan_warn304, label %mem.cont305, !dbg !56, !prof !18

mem.cont305:                                      ; preds = %cusan_warn304, %mem.cont274
  store float %70, ptr %cusan_rawPtr278, align 4, !dbg !56, !tbaa !44, !cusan_instrumented !13
  %71 = add nuw i32 %47, 2, !dbg !57
  %72 = icmp eq i32 %71, %44, !dbg !49
  br i1 %72, label %.loopexit.loopexit, label %45, !dbg !49, !llvm.loop !58

.loopexit.loopexit:                               ; preds = %mem.cont305
  br label %.loopexit, !dbg !49

.loopexit:                                        ; preds = %.loopexit.loopexit, %40
  %73 = phi float [ 0.000000e+00, %40 ], [ %70, %.loopexit.loopexit ]
  %74 = phi i32 [ 0, %40 ], [ %71, %.loopexit.loopexit ]
  %75 = icmp eq i32 %41, 0, !dbg !49
  br i1 %75, label %88, label %76, !dbg !49

76:                                               ; preds = %.loopexit
  %77 = add nuw nsw i32 %74, %35, !dbg !50
  %78 = zext nneg i32 %77 to i64, !dbg !51
  %79 = getelementptr inbounds nuw float, ptr %5, i64 %78, !dbg !51
  %cusan_origPtrInt73 = ptrtoint ptr %5 to i64, !dbg !51
  %cusan_gepPtrInt74 = ptrtoint ptr %79 to i64, !dbg !51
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

mem.cont336:                                      ; preds = %cusan_warn335, %76
  %80 = load float, ptr %cusan_rawPtr309, align 4, !dbg !51, !tbaa !44, !cusan_instrumented !13
  %81 = shl nsw i32 %74, 12, !dbg !52
  %82 = add nsw i32 %81, %25, !dbg !53
  %83 = sext i32 %82 to i64, !dbg !54
  %84 = getelementptr inbounds float, ptr %6, i64 %83, !dbg !54
  %cusan_origPtrInt89 = ptrtoint ptr %6 to i64, !dbg !54
  %cusan_gepPtrInt90 = ptrtoint ptr %84 to i64, !dbg !54
  %cusan_isLocalShifted91 = lshr i64 %cusan_origPtrInt89, 48, !dbg !54
  %cusan_isLocal92 = and i64 %cusan_isLocalShifted91, 1, !dbg !54
  %cusan_dynOff93 = mul i64 %cusan_isLocal92, 8, !dbg !54
  %cusan_dynOff94 = add i64 %cusan_dynOff93, 41, !dbg !54
  %cusan_tagPart95 = lshr i64 %cusan_origPtrInt89, %cusan_dynOff94, !dbg !54
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !54
  %cusan_shiftBaseSize97 = add i64 %cusan_tag96, 3, !dbg !54
  %cusan_leastBits98 = xor i64 %cusan_origPtrInt89, %cusan_gepPtrInt90, !dbg !54
  %cusan_isInvalid99 = lshr i64 %cusan_leastBits98, %cusan_shiftBaseSize97, !dbg !54
  %cusan_isInvalidCmp100 = icmp ugt i64 %cusan_isInvalid99, 0, !dbg !54
  %cusan_isInvalidZExt101 = zext i1 %cusan_isInvalidCmp100 to i64, !dbg !54
  %cusan_isInvalidShifted102 = shl i64 %cusan_isInvalidZExt101, 63, !dbg !54
  %cusan_newGEPInt103 = or i64 %cusan_gepPtrInt90, %cusan_isInvalidShifted102, !dbg !54
  %cusan_newGEP104 = inttoptr i64 %cusan_newGEPInt103 to ptr, !dbg !54
  %cusan_ptrInt337 = ptrtoint ptr %cusan_newGEP104 to i64, !dbg !54
  %cusan_isInvalidPtr338 = icmp uge i64 %cusan_ptrInt337, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt339 = and i64 %cusan_ptrInt337, -1152640029630136321, !dbg !54
  %cusan_rawPtr340 = inttoptr i64 %cusan_rawPtrInt339 to ptr, !dbg !54
  %cusan_isLocalShifted341 = lshr i64 %cusan_ptrInt337, 48, !dbg !54
  %cusan_isLocal342 = and i64 %cusan_isLocalShifted341, 1, !dbg !54
  %cusan_dynOff343 = mul i64 %cusan_isLocal342, 8, !dbg !54
  %cusan_dynOff344 = add i64 %cusan_dynOff343, 41, !dbg !54
  %cusan_ptrEpoch345 = lshr i64 %cusan_ptrInt337, 54, !dbg !54
  %cusan_ptrEpochCast346 = trunc i64 %cusan_ptrEpoch345 to i8, !dbg !54
  %cusan_isEpochInvalid347 = icmp ugt i8 %cusan_ptrEpochCast346, %cusan_epochRem, !dbg !54
  %cusan_isLocali1348 = trunc i64 %cusan_isLocal342 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr349 = and i1 %cusan_isEpochInvalid347, %cusan_isLocali1348, !dbg !54
  %cusan_tagPart350 = lshr i64 %cusan_ptrInt337, %cusan_dynOff344, !dbg !54
  %cusan_tag351 = and i64 %cusan_tagPart350, 63, !dbg !54
  %cusan_alignMask352 = shl i64 8, %cusan_tag351, !dbg !54
  %cusan_alignMask353 = sub i64 %cusan_alignMask352, 1, !dbg !54
  %cusan_alignMask354 = xor i64 %cusan_alignMask353, -1, !dbg !54
  %cusan_alignedPtrInt355 = and i64 %cusan_rawPtrInt339, %cusan_alignMask354, !dbg !54
  %cusan_alignedPtr356 = inttoptr i64 %cusan_alignedPtrInt355 to ptr, !dbg !54
  %cusan_exactSize357 = load i64, ptr %cusan_alignedPtr356, align 8, !dbg !54
  %cusan_bound358 = add i64 %cusan_rawPtrInt339, 4, !dbg !54
  %cusan_sizeBound359 = add i64 %cusan_alignedPtrInt355, %cusan_exactSize357, !dbg !54
  %cusan_isInvalid360 = icmp ugt i64 %cusan_bound358, %cusan_sizeBound359, !dbg !54
  %cusan_accessOff361 = sub i64 %cusan_rawPtrInt339, %cusan_alignedPtrInt355, !dbg !54
  %cusan_isInvalidLeft362 = icmp slt i64 %cusan_accessOff361, 8, !dbg !54
  %cusan_isInvalid363 = or i1 %cusan_isInvalid360, %cusan_isInvalidLeft362, !dbg !54
  %cusan_isInvalidFinal364 = or i1 %cusan_isInvalid363, %cusan_isInvalidPtr338, !dbg !54
  %cusan_isInvalidOrEpoch365 = or i1 %cusan_isInvalidFinal364, %cusan_isEpochInvalidOrPtr349, !dbg !54
  br i1 %cusan_isInvalidOrEpoch365, label %cusan_warn366, label %mem.cont367, !dbg !54, !prof !18

mem.cont367:                                      ; preds = %cusan_warn366, %mem.cont336
  %85 = load float, ptr %cusan_rawPtr340, align 4, !dbg !54, !tbaa !44, !cusan_instrumented !13
  %86 = fmul contract float %80, %85, !dbg !55
  %87 = fadd contract float %73, %86, !dbg !56
  %cusan_ptrInt368 = ptrtoint ptr %cusan_newGEP to i64, !dbg !56
  %cusan_isInvalidPtr369 = icmp uge i64 %cusan_ptrInt368, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt370 = and i64 %cusan_ptrInt368, -1152640029630136321, !dbg !56
  %cusan_rawPtr371 = inttoptr i64 %cusan_rawPtrInt370 to ptr, !dbg !56
  %cusan_isLocalShifted372 = lshr i64 %cusan_ptrInt368, 48, !dbg !56
  %cusan_isLocal373 = and i64 %cusan_isLocalShifted372, 1, !dbg !56
  %cusan_dynOff374 = mul i64 %cusan_isLocal373, 8, !dbg !56
  %cusan_dynOff375 = add i64 %cusan_dynOff374, 41, !dbg !56
  %cusan_ptrEpoch376 = lshr i64 %cusan_ptrInt368, 54, !dbg !56
  %cusan_ptrEpochCast377 = trunc i64 %cusan_ptrEpoch376 to i8, !dbg !56
  %cusan_isEpochInvalid378 = icmp ugt i8 %cusan_ptrEpochCast377, %cusan_epochRem, !dbg !56
  %cusan_isLocali1379 = trunc i64 %cusan_isLocal373 to i1, !dbg !56
  %cusan_isEpochInvalidOrPtr380 = and i1 %cusan_isEpochInvalid378, %cusan_isLocali1379, !dbg !56
  %cusan_tagPart381 = lshr i64 %cusan_ptrInt368, %cusan_dynOff375, !dbg !56
  %cusan_tag382 = and i64 %cusan_tagPart381, 63, !dbg !56
  %cusan_alignMask383 = shl i64 8, %cusan_tag382, !dbg !56
  %cusan_alignMask384 = sub i64 %cusan_alignMask383, 1, !dbg !56
  %cusan_alignMask385 = xor i64 %cusan_alignMask384, -1, !dbg !56
  %cusan_alignedPtrInt386 = and i64 %cusan_rawPtrInt370, %cusan_alignMask385, !dbg !56
  %cusan_alignedPtr387 = inttoptr i64 %cusan_alignedPtrInt386 to ptr, !dbg !56
  %cusan_exactSize388 = load i64, ptr %cusan_alignedPtr387, align 8, !dbg !56
  %cusan_bound389 = add i64 %cusan_rawPtrInt370, 4, !dbg !56
  %cusan_sizeBound390 = add i64 %cusan_alignedPtrInt386, %cusan_exactSize388, !dbg !56
  %cusan_isInvalid391 = icmp ugt i64 %cusan_bound389, %cusan_sizeBound390, !dbg !56
  %cusan_accessOff392 = sub i64 %cusan_rawPtrInt370, %cusan_alignedPtrInt386, !dbg !56
  %cusan_isInvalidLeft393 = icmp slt i64 %cusan_accessOff392, 8, !dbg !56
  %cusan_isInvalid394 = or i1 %cusan_isInvalid391, %cusan_isInvalidLeft393, !dbg !56
  %cusan_isInvalidFinal395 = or i1 %cusan_isInvalid394, %cusan_isInvalidPtr369, !dbg !56
  %cusan_isInvalidOrEpoch396 = or i1 %cusan_isInvalidFinal395, %cusan_isEpochInvalidOrPtr380, !dbg !56
  br i1 %cusan_isInvalidOrEpoch396, label %cusan_warn397, label %mem.cont398, !dbg !56, !prof !18

mem.cont398:                                      ; preds = %cusan_warn397, %mem.cont367
  store float %87, ptr %cusan_rawPtr371, align 4, !dbg !56, !tbaa !44, !cusan_instrumented !13
  br label %88, !dbg !61

88:                                               ; preds = %mem.cont398, %.loopexit, %mem.cont119, %mem.cont
  ret void, !dbg !61

cusan_warn:                                       ; preds = %8
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn118:                                    ; preds = %34
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !13
  br label %mem.cont119, !dbg !43

cusan_warn149:                                    ; preds = %45
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !13
  br label %mem.cont150, !dbg !51

cusan_warn180:                                    ; preds = %mem.cont150
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !13
  br label %mem.cont181, !dbg !54

cusan_warn211:                                    ; preds = %mem.cont181
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !56, !cusan_instrumented !13
  br label %mem.cont212, !dbg !56

cusan_warn242:                                    ; preds = %mem.cont212
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !13
  br label %mem.cont243, !dbg !51

cusan_warn273:                                    ; preds = %mem.cont243
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !13
  br label %mem.cont274, !dbg !54

cusan_warn304:                                    ; preds = %mem.cont274
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !56, !cusan_instrumented !13
  br label %mem.cont305, !dbg !56

cusan_warn335:                                    ; preds = %76
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !13
  br label %mem.cont336, !dbg !51

cusan_warn366:                                    ; preds = %mem.cont336
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !13
  br label %mem.cont367, !dbg !54

cusan_warn397:                                    ; preds = %mem.cont367
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !56, !cusan_instrumented !13
  br label %mem.cont398, !dbg !56
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mm3_kernel2iiiiiPfS_S_(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef writeonly captures(none) %7) local_unnamed_addr #0 !dbg !62 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !63
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !63
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !63
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !63
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !63
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !63
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !63
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !63
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !63
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !63
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !63
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !63
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !63
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !63
  %9 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !63
  %10 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !63
  %11 = add i32 %10, %9, !dbg !63
  %12 = add i32 %cusan_tid_x, %11, !dbg !63
  %13 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !63
  %14 = mul i32 %cusan_blk_z, %13, !dbg !63
  %15 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !63
  %16 = add i32 %15, %14, !dbg !63
  %17 = add i32 %cusan_blk_x, %16, !dbg !63
  %18 = mul i32 %17, %blockSize, !dbg !63
  %19 = add i32 %12, %18, !dbg !63
  %cusan_epochIdx = urem i32 %19, 524288, !dbg !63
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !63
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !63
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !63
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !63
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !63
  %20 = add i64 %cusan_lowerV, 1, !dbg !63
  %cusan_isInvalidRight = icmp ugt i64 %20, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !63
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !63
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !63
  %cusan_isInvalid105 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !63
  br i1 %cusan_isInvalid105, label %cusan_warn, label %mem.cont, !dbg !63, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %8
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !63
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !63
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !63
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !63
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !65
  %23 = mul i32 %21, %22, !dbg !67
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !68
  %25 = add i32 %23, %24, !dbg !70
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !71
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !73
  %28 = mul nuw nsw i32 %26, %27, !dbg !75
  %29 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !76
  %30 = add nuw nsw i32 %28, %29, !dbg !78
  %31 = icmp slt i32 %30, %1, !dbg !79
  %32 = icmp slt i32 %25, %3
  %33 = and i1 %31, %32, !dbg !80
  br i1 %33, label %34, label %88, !dbg !80

34:                                               ; preds = %mem.cont
  %35 = shl nsw i32 %30, 12, !dbg !81
  %36 = add nsw i32 %35, %25, !dbg !82
  %37 = sext i32 %36 to i64, !dbg !83
  %38 = getelementptr inbounds float, ptr %7, i64 %37, !dbg !83
  %cusan_origPtrInt = ptrtoint ptr %7 to i64, !dbg !84
  %cusan_gepPtrInt = ptrtoint ptr %38 to i64, !dbg !84
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !84
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !84
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !84
  %cusan_dynOff8 = add i64 %cusan_dynOff, 41, !dbg !84
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff8, !dbg !84
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !84
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !84
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !84
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !84
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !84
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !84
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !84
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !84
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !84
  %cusan_ptrInt = ptrtoint ptr %38 to i64, !dbg !84
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !84
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !84
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !84
  %cusan_isLocalShifted106 = lshr i64 %cusan_ptrInt, 48, !dbg !84
  %cusan_isLocal107 = and i64 %cusan_isLocalShifted106, 1, !dbg !84
  %cusan_dynOff108 = mul i64 %cusan_isLocal107, 8, !dbg !84
  %cusan_dynOff109 = add i64 %cusan_dynOff108, 41, !dbg !84
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !84
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !84
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !84
  %cusan_isLocali1 = trunc i64 %cusan_isLocal107 to i1, !dbg !84
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !84
  %cusan_tagPart110 = lshr i64 %cusan_ptrInt, %cusan_dynOff109, !dbg !84
  %cusan_tag111 = and i64 %cusan_tagPart110, 63, !dbg !84
  %cusan_alignMask = shl i64 8, %cusan_tag111, !dbg !84
  %cusan_alignMask112 = sub i64 %cusan_alignMask, 1, !dbg !84
  %cusan_alignMask113 = xor i64 %cusan_alignMask112, -1, !dbg !84
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask113, !dbg !84
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !84
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !84
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !84
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !84
  %cusan_isInvalid114 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !84
  %cusan_accessOff115 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !84
  %cusan_isInvalidLeft116 = icmp slt i64 %cusan_accessOff115, 8, !dbg !84
  %cusan_isInvalid117 = or i1 %cusan_isInvalid114, %cusan_isInvalidLeft116, !dbg !84
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid117, %cusan_isInvalidPtr, !dbg !84
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !84
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn118, label %mem.cont119, !dbg !84, !prof !18

mem.cont119:                                      ; preds = %cusan_warn118, %34
  store float 0.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !84, !tbaa !44, !cusan_instrumented !13
  %39 = icmp sgt i32 %4, 0, !dbg !85
  br i1 %39, label %40, label %88, !dbg !86

40:                                               ; preds = %mem.cont119
  %41 = and i32 %4, 1, !dbg !86
  %42 = icmp eq i32 %4, 1, !dbg !86
  br i1 %42, label %.loopexit, label %43, !dbg !86

43:                                               ; preds = %40
  %44 = and i32 %4, 2147483646, !dbg !86
  br label %45, !dbg !86

45:                                               ; preds = %mem.cont305, %43
  %46 = phi float [ 0.000000e+00, %43 ], [ %70, %mem.cont305 ], !dbg !87
  %47 = phi i32 [ 0, %43 ], [ %71, %mem.cont305 ]
  %48 = add nuw nsw i32 %47, %35, !dbg !87
  %49 = zext nneg i32 %48 to i64, !dbg !88
  %50 = getelementptr inbounds nuw float, ptr %5, i64 %49, !dbg !88
  %cusan_origPtrInt9 = ptrtoint ptr %5 to i64, !dbg !88
  %cusan_gepPtrInt10 = ptrtoint ptr %50 to i64, !dbg !88
  %cusan_isLocalShifted11 = lshr i64 %cusan_origPtrInt9, 48, !dbg !88
  %cusan_isLocal12 = and i64 %cusan_isLocalShifted11, 1, !dbg !88
  %cusan_dynOff13 = mul i64 %cusan_isLocal12, 8, !dbg !88
  %cusan_dynOff14 = add i64 %cusan_dynOff13, 41, !dbg !88
  %cusan_tagPart15 = lshr i64 %cusan_origPtrInt9, %cusan_dynOff14, !dbg !88
  %cusan_tag16 = and i64 %cusan_tagPart15, 63, !dbg !88
  %cusan_shiftBaseSize17 = add i64 %cusan_tag16, 3, !dbg !88
  %cusan_leastBits18 = xor i64 %cusan_origPtrInt9, %cusan_gepPtrInt10, !dbg !88
  %cusan_isInvalid19 = lshr i64 %cusan_leastBits18, %cusan_shiftBaseSize17, !dbg !88
  %cusan_isInvalidCmp20 = icmp ugt i64 %cusan_isInvalid19, 0, !dbg !88
  %cusan_isInvalidZExt21 = zext i1 %cusan_isInvalidCmp20 to i64, !dbg !88
  %cusan_isInvalidShifted22 = shl i64 %cusan_isInvalidZExt21, 63, !dbg !88
  %cusan_newGEPInt23 = or i64 %cusan_gepPtrInt10, %cusan_isInvalidShifted22, !dbg !88
  %cusan_newGEP24 = inttoptr i64 %cusan_newGEPInt23 to ptr, !dbg !88
  %cusan_ptrInt120 = ptrtoint ptr %cusan_newGEP24 to i64, !dbg !88
  %cusan_isInvalidPtr121 = icmp uge i64 %cusan_ptrInt120, -9223372036854775808, !dbg !88
  %cusan_rawPtrInt122 = and i64 %cusan_ptrInt120, -1152640029630136321, !dbg !88
  %cusan_rawPtr123 = inttoptr i64 %cusan_rawPtrInt122 to ptr, !dbg !88
  %cusan_isLocalShifted124 = lshr i64 %cusan_ptrInt120, 48, !dbg !88
  %cusan_isLocal125 = and i64 %cusan_isLocalShifted124, 1, !dbg !88
  %cusan_dynOff126 = mul i64 %cusan_isLocal125, 8, !dbg !88
  %cusan_dynOff127 = add i64 %cusan_dynOff126, 41, !dbg !88
  %cusan_ptrEpoch128 = lshr i64 %cusan_ptrInt120, 54, !dbg !88
  %cusan_ptrEpochCast129 = trunc i64 %cusan_ptrEpoch128 to i8, !dbg !88
  %cusan_isEpochInvalid130 = icmp ugt i8 %cusan_ptrEpochCast129, %cusan_epochRem, !dbg !88
  %cusan_isLocali1131 = trunc i64 %cusan_isLocal125 to i1, !dbg !88
  %cusan_isEpochInvalidOrPtr132 = and i1 %cusan_isEpochInvalid130, %cusan_isLocali1131, !dbg !88
  %cusan_tagPart133 = lshr i64 %cusan_ptrInt120, %cusan_dynOff127, !dbg !88
  %cusan_tag134 = and i64 %cusan_tagPart133, 63, !dbg !88
  %cusan_alignMask135 = shl i64 8, %cusan_tag134, !dbg !88
  %cusan_alignMask136 = sub i64 %cusan_alignMask135, 1, !dbg !88
  %cusan_alignMask137 = xor i64 %cusan_alignMask136, -1, !dbg !88
  %cusan_alignedPtrInt138 = and i64 %cusan_rawPtrInt122, %cusan_alignMask137, !dbg !88
  %cusan_alignedPtr139 = inttoptr i64 %cusan_alignedPtrInt138 to ptr, !dbg !88
  %cusan_exactSize140 = load i64, ptr %cusan_alignedPtr139, align 8, !dbg !88
  %cusan_bound141 = add i64 %cusan_rawPtrInt122, 4, !dbg !88
  %cusan_sizeBound142 = add i64 %cusan_alignedPtrInt138, %cusan_exactSize140, !dbg !88
  %cusan_isInvalid143 = icmp ugt i64 %cusan_bound141, %cusan_sizeBound142, !dbg !88
  %cusan_accessOff144 = sub i64 %cusan_rawPtrInt122, %cusan_alignedPtrInt138, !dbg !88
  %cusan_isInvalidLeft145 = icmp slt i64 %cusan_accessOff144, 8, !dbg !88
  %cusan_isInvalid146 = or i1 %cusan_isInvalid143, %cusan_isInvalidLeft145, !dbg !88
  %cusan_isInvalidFinal147 = or i1 %cusan_isInvalid146, %cusan_isInvalidPtr121, !dbg !88
  %cusan_isInvalidOrEpoch148 = or i1 %cusan_isInvalidFinal147, %cusan_isEpochInvalidOrPtr132, !dbg !88
  br i1 %cusan_isInvalidOrEpoch148, label %cusan_warn149, label %mem.cont150, !dbg !88, !prof !18

mem.cont150:                                      ; preds = %cusan_warn149, %45
  %51 = load float, ptr %cusan_rawPtr123, align 4, !dbg !88, !tbaa !44, !cusan_instrumented !13
  %52 = shl nsw i32 %47, 12, !dbg !89
  %53 = add nsw i32 %52, %25, !dbg !90
  %54 = sext i32 %53 to i64, !dbg !91
  %55 = getelementptr inbounds float, ptr %6, i64 %54, !dbg !91
  %cusan_origPtrInt25 = ptrtoint ptr %6 to i64, !dbg !91
  %cusan_gepPtrInt26 = ptrtoint ptr %55 to i64, !dbg !91
  %cusan_isLocalShifted27 = lshr i64 %cusan_origPtrInt25, 48, !dbg !91
  %cusan_isLocal28 = and i64 %cusan_isLocalShifted27, 1, !dbg !91
  %cusan_dynOff29 = mul i64 %cusan_isLocal28, 8, !dbg !91
  %cusan_dynOff30 = add i64 %cusan_dynOff29, 41, !dbg !91
  %cusan_tagPart31 = lshr i64 %cusan_origPtrInt25, %cusan_dynOff30, !dbg !91
  %cusan_tag32 = and i64 %cusan_tagPart31, 63, !dbg !91
  %cusan_shiftBaseSize33 = add i64 %cusan_tag32, 3, !dbg !91
  %cusan_leastBits34 = xor i64 %cusan_origPtrInt25, %cusan_gepPtrInt26, !dbg !91
  %cusan_isInvalid35 = lshr i64 %cusan_leastBits34, %cusan_shiftBaseSize33, !dbg !91
  %cusan_isInvalidCmp36 = icmp ugt i64 %cusan_isInvalid35, 0, !dbg !91
  %cusan_isInvalidZExt37 = zext i1 %cusan_isInvalidCmp36 to i64, !dbg !91
  %cusan_isInvalidShifted38 = shl i64 %cusan_isInvalidZExt37, 63, !dbg !91
  %cusan_newGEPInt39 = or i64 %cusan_gepPtrInt26, %cusan_isInvalidShifted38, !dbg !91
  %cusan_newGEP40 = inttoptr i64 %cusan_newGEPInt39 to ptr, !dbg !91
  %cusan_ptrInt151 = ptrtoint ptr %cusan_newGEP40 to i64, !dbg !91
  %cusan_isInvalidPtr152 = icmp uge i64 %cusan_ptrInt151, -9223372036854775808, !dbg !91
  %cusan_rawPtrInt153 = and i64 %cusan_ptrInt151, -1152640029630136321, !dbg !91
  %cusan_rawPtr154 = inttoptr i64 %cusan_rawPtrInt153 to ptr, !dbg !91
  %cusan_isLocalShifted155 = lshr i64 %cusan_ptrInt151, 48, !dbg !91
  %cusan_isLocal156 = and i64 %cusan_isLocalShifted155, 1, !dbg !91
  %cusan_dynOff157 = mul i64 %cusan_isLocal156, 8, !dbg !91
  %cusan_dynOff158 = add i64 %cusan_dynOff157, 41, !dbg !91
  %cusan_ptrEpoch159 = lshr i64 %cusan_ptrInt151, 54, !dbg !91
  %cusan_ptrEpochCast160 = trunc i64 %cusan_ptrEpoch159 to i8, !dbg !91
  %cusan_isEpochInvalid161 = icmp ugt i8 %cusan_ptrEpochCast160, %cusan_epochRem, !dbg !91
  %cusan_isLocali1162 = trunc i64 %cusan_isLocal156 to i1, !dbg !91
  %cusan_isEpochInvalidOrPtr163 = and i1 %cusan_isEpochInvalid161, %cusan_isLocali1162, !dbg !91
  %cusan_tagPart164 = lshr i64 %cusan_ptrInt151, %cusan_dynOff158, !dbg !91
  %cusan_tag165 = and i64 %cusan_tagPart164, 63, !dbg !91
  %cusan_alignMask166 = shl i64 8, %cusan_tag165, !dbg !91
  %cusan_alignMask167 = sub i64 %cusan_alignMask166, 1, !dbg !91
  %cusan_alignMask168 = xor i64 %cusan_alignMask167, -1, !dbg !91
  %cusan_alignedPtrInt169 = and i64 %cusan_rawPtrInt153, %cusan_alignMask168, !dbg !91
  %cusan_alignedPtr170 = inttoptr i64 %cusan_alignedPtrInt169 to ptr, !dbg !91
  %cusan_exactSize171 = load i64, ptr %cusan_alignedPtr170, align 8, !dbg !91
  %cusan_bound172 = add i64 %cusan_rawPtrInt153, 4, !dbg !91
  %cusan_sizeBound173 = add i64 %cusan_alignedPtrInt169, %cusan_exactSize171, !dbg !91
  %cusan_isInvalid174 = icmp ugt i64 %cusan_bound172, %cusan_sizeBound173, !dbg !91
  %cusan_accessOff175 = sub i64 %cusan_rawPtrInt153, %cusan_alignedPtrInt169, !dbg !91
  %cusan_isInvalidLeft176 = icmp slt i64 %cusan_accessOff175, 8, !dbg !91
  %cusan_isInvalid177 = or i1 %cusan_isInvalid174, %cusan_isInvalidLeft176, !dbg !91
  %cusan_isInvalidFinal178 = or i1 %cusan_isInvalid177, %cusan_isInvalidPtr152, !dbg !91
  %cusan_isInvalidOrEpoch179 = or i1 %cusan_isInvalidFinal178, %cusan_isEpochInvalidOrPtr163, !dbg !91
  br i1 %cusan_isInvalidOrEpoch179, label %cusan_warn180, label %mem.cont181, !dbg !91, !prof !18

mem.cont181:                                      ; preds = %cusan_warn180, %mem.cont150
  %56 = load float, ptr %cusan_rawPtr154, align 4, !dbg !91, !tbaa !44, !cusan_instrumented !13
  %57 = fmul contract float %51, %56, !dbg !92
  %58 = fadd contract float %46, %57, !dbg !93
  %cusan_ptrInt182 = ptrtoint ptr %38 to i64, !dbg !93
  %cusan_isInvalidPtr183 = icmp uge i64 %cusan_ptrInt182, -9223372036854775808, !dbg !93
  %cusan_rawPtrInt184 = and i64 %cusan_ptrInt182, -1152640029630136321, !dbg !93
  %cusan_rawPtr185 = inttoptr i64 %cusan_rawPtrInt184 to ptr, !dbg !93
  %cusan_isLocalShifted186 = lshr i64 %cusan_ptrInt182, 48, !dbg !93
  %cusan_isLocal187 = and i64 %cusan_isLocalShifted186, 1, !dbg !93
  %cusan_dynOff188 = mul i64 %cusan_isLocal187, 8, !dbg !93
  %cusan_dynOff189 = add i64 %cusan_dynOff188, 41, !dbg !93
  %cusan_ptrEpoch190 = lshr i64 %cusan_ptrInt182, 54, !dbg !93
  %cusan_ptrEpochCast191 = trunc i64 %cusan_ptrEpoch190 to i8, !dbg !93
  %cusan_isEpochInvalid192 = icmp ugt i8 %cusan_ptrEpochCast191, %cusan_epochRem, !dbg !93
  %cusan_isLocali1193 = trunc i64 %cusan_isLocal187 to i1, !dbg !93
  %cusan_isEpochInvalidOrPtr194 = and i1 %cusan_isEpochInvalid192, %cusan_isLocali1193, !dbg !93
  %cusan_tagPart195 = lshr i64 %cusan_ptrInt182, %cusan_dynOff189, !dbg !93
  %cusan_tag196 = and i64 %cusan_tagPart195, 63, !dbg !93
  %cusan_alignMask197 = shl i64 8, %cusan_tag196, !dbg !93
  %cusan_alignMask198 = sub i64 %cusan_alignMask197, 1, !dbg !93
  %cusan_alignMask199 = xor i64 %cusan_alignMask198, -1, !dbg !93
  %cusan_alignedPtrInt200 = and i64 %cusan_rawPtrInt184, %cusan_alignMask199, !dbg !93
  %cusan_alignedPtr201 = inttoptr i64 %cusan_alignedPtrInt200 to ptr, !dbg !93
  %cusan_exactSize202 = load i64, ptr %cusan_alignedPtr201, align 8, !dbg !93
  %cusan_bound203 = add i64 %cusan_rawPtrInt184, 4, !dbg !93
  %cusan_sizeBound204 = add i64 %cusan_alignedPtrInt200, %cusan_exactSize202, !dbg !93
  %cusan_isInvalid205 = icmp ugt i64 %cusan_bound203, %cusan_sizeBound204, !dbg !93
  %cusan_accessOff206 = sub i64 %cusan_rawPtrInt184, %cusan_alignedPtrInt200, !dbg !93
  %cusan_isInvalidLeft207 = icmp slt i64 %cusan_accessOff206, 8, !dbg !93
  %cusan_isInvalid208 = or i1 %cusan_isInvalid205, %cusan_isInvalidLeft207, !dbg !93
  %cusan_isInvalidFinal209 = or i1 %cusan_isInvalid208, %cusan_isInvalidPtr183, !dbg !93
  %cusan_isInvalidOrEpoch210 = or i1 %cusan_isInvalidFinal209, %cusan_isEpochInvalidOrPtr194, !dbg !93
  br i1 %cusan_isInvalidOrEpoch210, label %cusan_warn211, label %mem.cont212, !dbg !93, !prof !18

mem.cont212:                                      ; preds = %cusan_warn211, %mem.cont181
  store float %58, ptr %cusan_rawPtr185, align 4, !dbg !93, !tbaa !44, !cusan_instrumented !13
  %59 = or disjoint i32 %47, 1, !dbg !94
  %60 = add nuw nsw i32 %59, %35, !dbg !87
  %61 = zext nneg i32 %60 to i64, !dbg !88
  %62 = getelementptr inbounds nuw float, ptr %5, i64 %61, !dbg !88
  %cusan_origPtrInt41 = ptrtoint ptr %5 to i64, !dbg !88
  %cusan_gepPtrInt42 = ptrtoint ptr %62 to i64, !dbg !88
  %cusan_isLocalShifted43 = lshr i64 %cusan_origPtrInt41, 48, !dbg !88
  %cusan_isLocal44 = and i64 %cusan_isLocalShifted43, 1, !dbg !88
  %cusan_dynOff45 = mul i64 %cusan_isLocal44, 8, !dbg !88
  %cusan_dynOff46 = add i64 %cusan_dynOff45, 41, !dbg !88
  %cusan_tagPart47 = lshr i64 %cusan_origPtrInt41, %cusan_dynOff46, !dbg !88
  %cusan_tag48 = and i64 %cusan_tagPart47, 63, !dbg !88
  %cusan_shiftBaseSize49 = add i64 %cusan_tag48, 3, !dbg !88
  %cusan_leastBits50 = xor i64 %cusan_origPtrInt41, %cusan_gepPtrInt42, !dbg !88
  %cusan_isInvalid51 = lshr i64 %cusan_leastBits50, %cusan_shiftBaseSize49, !dbg !88
  %cusan_isInvalidCmp52 = icmp ugt i64 %cusan_isInvalid51, 0, !dbg !88
  %cusan_isInvalidZExt53 = zext i1 %cusan_isInvalidCmp52 to i64, !dbg !88
  %cusan_isInvalidShifted54 = shl i64 %cusan_isInvalidZExt53, 63, !dbg !88
  %cusan_newGEPInt55 = or i64 %cusan_gepPtrInt42, %cusan_isInvalidShifted54, !dbg !88
  %cusan_newGEP56 = inttoptr i64 %cusan_newGEPInt55 to ptr, !dbg !88
  %cusan_ptrInt213 = ptrtoint ptr %cusan_newGEP56 to i64, !dbg !88
  %cusan_isInvalidPtr214 = icmp uge i64 %cusan_ptrInt213, -9223372036854775808, !dbg !88
  %cusan_rawPtrInt215 = and i64 %cusan_ptrInt213, -1152640029630136321, !dbg !88
  %cusan_rawPtr216 = inttoptr i64 %cusan_rawPtrInt215 to ptr, !dbg !88
  %cusan_isLocalShifted217 = lshr i64 %cusan_ptrInt213, 48, !dbg !88
  %cusan_isLocal218 = and i64 %cusan_isLocalShifted217, 1, !dbg !88
  %cusan_dynOff219 = mul i64 %cusan_isLocal218, 8, !dbg !88
  %cusan_dynOff220 = add i64 %cusan_dynOff219, 41, !dbg !88
  %cusan_ptrEpoch221 = lshr i64 %cusan_ptrInt213, 54, !dbg !88
  %cusan_ptrEpochCast222 = trunc i64 %cusan_ptrEpoch221 to i8, !dbg !88
  %cusan_isEpochInvalid223 = icmp ugt i8 %cusan_ptrEpochCast222, %cusan_epochRem, !dbg !88
  %cusan_isLocali1224 = trunc i64 %cusan_isLocal218 to i1, !dbg !88
  %cusan_isEpochInvalidOrPtr225 = and i1 %cusan_isEpochInvalid223, %cusan_isLocali1224, !dbg !88
  %cusan_tagPart226 = lshr i64 %cusan_ptrInt213, %cusan_dynOff220, !dbg !88
  %cusan_tag227 = and i64 %cusan_tagPart226, 63, !dbg !88
  %cusan_alignMask228 = shl i64 8, %cusan_tag227, !dbg !88
  %cusan_alignMask229 = sub i64 %cusan_alignMask228, 1, !dbg !88
  %cusan_alignMask230 = xor i64 %cusan_alignMask229, -1, !dbg !88
  %cusan_alignedPtrInt231 = and i64 %cusan_rawPtrInt215, %cusan_alignMask230, !dbg !88
  %cusan_alignedPtr232 = inttoptr i64 %cusan_alignedPtrInt231 to ptr, !dbg !88
  %cusan_exactSize233 = load i64, ptr %cusan_alignedPtr232, align 8, !dbg !88
  %cusan_bound234 = add i64 %cusan_rawPtrInt215, 4, !dbg !88
  %cusan_sizeBound235 = add i64 %cusan_alignedPtrInt231, %cusan_exactSize233, !dbg !88
  %cusan_isInvalid236 = icmp ugt i64 %cusan_bound234, %cusan_sizeBound235, !dbg !88
  %cusan_accessOff237 = sub i64 %cusan_rawPtrInt215, %cusan_alignedPtrInt231, !dbg !88
  %cusan_isInvalidLeft238 = icmp slt i64 %cusan_accessOff237, 8, !dbg !88
  %cusan_isInvalid239 = or i1 %cusan_isInvalid236, %cusan_isInvalidLeft238, !dbg !88
  %cusan_isInvalidFinal240 = or i1 %cusan_isInvalid239, %cusan_isInvalidPtr214, !dbg !88
  %cusan_isInvalidOrEpoch241 = or i1 %cusan_isInvalidFinal240, %cusan_isEpochInvalidOrPtr225, !dbg !88
  br i1 %cusan_isInvalidOrEpoch241, label %cusan_warn242, label %mem.cont243, !dbg !88, !prof !18

mem.cont243:                                      ; preds = %cusan_warn242, %mem.cont212
  %63 = load float, ptr %cusan_rawPtr216, align 4, !dbg !88, !tbaa !44, !cusan_instrumented !13
  %64 = shl nsw i32 %59, 12, !dbg !89
  %65 = add nsw i32 %64, %25, !dbg !90
  %66 = sext i32 %65 to i64, !dbg !91
  %67 = getelementptr inbounds float, ptr %6, i64 %66, !dbg !91
  %cusan_origPtrInt57 = ptrtoint ptr %6 to i64, !dbg !91
  %cusan_gepPtrInt58 = ptrtoint ptr %67 to i64, !dbg !91
  %cusan_isLocalShifted59 = lshr i64 %cusan_origPtrInt57, 48, !dbg !91
  %cusan_isLocal60 = and i64 %cusan_isLocalShifted59, 1, !dbg !91
  %cusan_dynOff61 = mul i64 %cusan_isLocal60, 8, !dbg !91
  %cusan_dynOff62 = add i64 %cusan_dynOff61, 41, !dbg !91
  %cusan_tagPart63 = lshr i64 %cusan_origPtrInt57, %cusan_dynOff62, !dbg !91
  %cusan_tag64 = and i64 %cusan_tagPart63, 63, !dbg !91
  %cusan_shiftBaseSize65 = add i64 %cusan_tag64, 3, !dbg !91
  %cusan_leastBits66 = xor i64 %cusan_origPtrInt57, %cusan_gepPtrInt58, !dbg !91
  %cusan_isInvalid67 = lshr i64 %cusan_leastBits66, %cusan_shiftBaseSize65, !dbg !91
  %cusan_isInvalidCmp68 = icmp ugt i64 %cusan_isInvalid67, 0, !dbg !91
  %cusan_isInvalidZExt69 = zext i1 %cusan_isInvalidCmp68 to i64, !dbg !91
  %cusan_isInvalidShifted70 = shl i64 %cusan_isInvalidZExt69, 63, !dbg !91
  %cusan_newGEPInt71 = or i64 %cusan_gepPtrInt58, %cusan_isInvalidShifted70, !dbg !91
  %cusan_newGEP72 = inttoptr i64 %cusan_newGEPInt71 to ptr, !dbg !91
  %cusan_ptrInt244 = ptrtoint ptr %cusan_newGEP72 to i64, !dbg !91
  %cusan_isInvalidPtr245 = icmp uge i64 %cusan_ptrInt244, -9223372036854775808, !dbg !91
  %cusan_rawPtrInt246 = and i64 %cusan_ptrInt244, -1152640029630136321, !dbg !91
  %cusan_rawPtr247 = inttoptr i64 %cusan_rawPtrInt246 to ptr, !dbg !91
  %cusan_isLocalShifted248 = lshr i64 %cusan_ptrInt244, 48, !dbg !91
  %cusan_isLocal249 = and i64 %cusan_isLocalShifted248, 1, !dbg !91
  %cusan_dynOff250 = mul i64 %cusan_isLocal249, 8, !dbg !91
  %cusan_dynOff251 = add i64 %cusan_dynOff250, 41, !dbg !91
  %cusan_ptrEpoch252 = lshr i64 %cusan_ptrInt244, 54, !dbg !91
  %cusan_ptrEpochCast253 = trunc i64 %cusan_ptrEpoch252 to i8, !dbg !91
  %cusan_isEpochInvalid254 = icmp ugt i8 %cusan_ptrEpochCast253, %cusan_epochRem, !dbg !91
  %cusan_isLocali1255 = trunc i64 %cusan_isLocal249 to i1, !dbg !91
  %cusan_isEpochInvalidOrPtr256 = and i1 %cusan_isEpochInvalid254, %cusan_isLocali1255, !dbg !91
  %cusan_tagPart257 = lshr i64 %cusan_ptrInt244, %cusan_dynOff251, !dbg !91
  %cusan_tag258 = and i64 %cusan_tagPart257, 63, !dbg !91
  %cusan_alignMask259 = shl i64 8, %cusan_tag258, !dbg !91
  %cusan_alignMask260 = sub i64 %cusan_alignMask259, 1, !dbg !91
  %cusan_alignMask261 = xor i64 %cusan_alignMask260, -1, !dbg !91
  %cusan_alignedPtrInt262 = and i64 %cusan_rawPtrInt246, %cusan_alignMask261, !dbg !91
  %cusan_alignedPtr263 = inttoptr i64 %cusan_alignedPtrInt262 to ptr, !dbg !91
  %cusan_exactSize264 = load i64, ptr %cusan_alignedPtr263, align 8, !dbg !91
  %cusan_bound265 = add i64 %cusan_rawPtrInt246, 4, !dbg !91
  %cusan_sizeBound266 = add i64 %cusan_alignedPtrInt262, %cusan_exactSize264, !dbg !91
  %cusan_isInvalid267 = icmp ugt i64 %cusan_bound265, %cusan_sizeBound266, !dbg !91
  %cusan_accessOff268 = sub i64 %cusan_rawPtrInt246, %cusan_alignedPtrInt262, !dbg !91
  %cusan_isInvalidLeft269 = icmp slt i64 %cusan_accessOff268, 8, !dbg !91
  %cusan_isInvalid270 = or i1 %cusan_isInvalid267, %cusan_isInvalidLeft269, !dbg !91
  %cusan_isInvalidFinal271 = or i1 %cusan_isInvalid270, %cusan_isInvalidPtr245, !dbg !91
  %cusan_isInvalidOrEpoch272 = or i1 %cusan_isInvalidFinal271, %cusan_isEpochInvalidOrPtr256, !dbg !91
  br i1 %cusan_isInvalidOrEpoch272, label %cusan_warn273, label %mem.cont274, !dbg !91, !prof !18

mem.cont274:                                      ; preds = %cusan_warn273, %mem.cont243
  %68 = load float, ptr %cusan_rawPtr247, align 4, !dbg !91, !tbaa !44, !cusan_instrumented !13
  %69 = fmul contract float %63, %68, !dbg !92
  %70 = fadd contract float %58, %69, !dbg !93
  %cusan_ptrInt275 = ptrtoint ptr %38 to i64, !dbg !93
  %cusan_isInvalidPtr276 = icmp uge i64 %cusan_ptrInt275, -9223372036854775808, !dbg !93
  %cusan_rawPtrInt277 = and i64 %cusan_ptrInt275, -1152640029630136321, !dbg !93
  %cusan_rawPtr278 = inttoptr i64 %cusan_rawPtrInt277 to ptr, !dbg !93
  %cusan_isLocalShifted279 = lshr i64 %cusan_ptrInt275, 48, !dbg !93
  %cusan_isLocal280 = and i64 %cusan_isLocalShifted279, 1, !dbg !93
  %cusan_dynOff281 = mul i64 %cusan_isLocal280, 8, !dbg !93
  %cusan_dynOff282 = add i64 %cusan_dynOff281, 41, !dbg !93
  %cusan_ptrEpoch283 = lshr i64 %cusan_ptrInt275, 54, !dbg !93
  %cusan_ptrEpochCast284 = trunc i64 %cusan_ptrEpoch283 to i8, !dbg !93
  %cusan_isEpochInvalid285 = icmp ugt i8 %cusan_ptrEpochCast284, %cusan_epochRem, !dbg !93
  %cusan_isLocali1286 = trunc i64 %cusan_isLocal280 to i1, !dbg !93
  %cusan_isEpochInvalidOrPtr287 = and i1 %cusan_isEpochInvalid285, %cusan_isLocali1286, !dbg !93
  %cusan_tagPart288 = lshr i64 %cusan_ptrInt275, %cusan_dynOff282, !dbg !93
  %cusan_tag289 = and i64 %cusan_tagPart288, 63, !dbg !93
  %cusan_alignMask290 = shl i64 8, %cusan_tag289, !dbg !93
  %cusan_alignMask291 = sub i64 %cusan_alignMask290, 1, !dbg !93
  %cusan_alignMask292 = xor i64 %cusan_alignMask291, -1, !dbg !93
  %cusan_alignedPtrInt293 = and i64 %cusan_rawPtrInt277, %cusan_alignMask292, !dbg !93
  %cusan_alignedPtr294 = inttoptr i64 %cusan_alignedPtrInt293 to ptr, !dbg !93
  %cusan_exactSize295 = load i64, ptr %cusan_alignedPtr294, align 8, !dbg !93
  %cusan_bound296 = add i64 %cusan_rawPtrInt277, 4, !dbg !93
  %cusan_sizeBound297 = add i64 %cusan_alignedPtrInt293, %cusan_exactSize295, !dbg !93
  %cusan_isInvalid298 = icmp ugt i64 %cusan_bound296, %cusan_sizeBound297, !dbg !93
  %cusan_accessOff299 = sub i64 %cusan_rawPtrInt277, %cusan_alignedPtrInt293, !dbg !93
  %cusan_isInvalidLeft300 = icmp slt i64 %cusan_accessOff299, 8, !dbg !93
  %cusan_isInvalid301 = or i1 %cusan_isInvalid298, %cusan_isInvalidLeft300, !dbg !93
  %cusan_isInvalidFinal302 = or i1 %cusan_isInvalid301, %cusan_isInvalidPtr276, !dbg !93
  %cusan_isInvalidOrEpoch303 = or i1 %cusan_isInvalidFinal302, %cusan_isEpochInvalidOrPtr287, !dbg !93
  br i1 %cusan_isInvalidOrEpoch303, label %cusan_warn304, label %mem.cont305, !dbg !93, !prof !18

mem.cont305:                                      ; preds = %cusan_warn304, %mem.cont274
  store float %70, ptr %cusan_rawPtr278, align 4, !dbg !93, !tbaa !44, !cusan_instrumented !13
  %71 = add nuw i32 %47, 2, !dbg !94
  %72 = icmp eq i32 %71, %44, !dbg !86
  br i1 %72, label %.loopexit.loopexit, label %45, !dbg !86, !llvm.loop !95

.loopexit.loopexit:                               ; preds = %mem.cont305
  br label %.loopexit, !dbg !86

.loopexit:                                        ; preds = %.loopexit.loopexit, %40
  %73 = phi float [ 0.000000e+00, %40 ], [ %70, %.loopexit.loopexit ]
  %74 = phi i32 [ 0, %40 ], [ %71, %.loopexit.loopexit ]
  %75 = icmp eq i32 %41, 0, !dbg !86
  br i1 %75, label %88, label %76, !dbg !86

76:                                               ; preds = %.loopexit
  %77 = add nuw nsw i32 %74, %35, !dbg !87
  %78 = zext nneg i32 %77 to i64, !dbg !88
  %79 = getelementptr inbounds nuw float, ptr %5, i64 %78, !dbg !88
  %cusan_origPtrInt73 = ptrtoint ptr %5 to i64, !dbg !88
  %cusan_gepPtrInt74 = ptrtoint ptr %79 to i64, !dbg !88
  %cusan_isLocalShifted75 = lshr i64 %cusan_origPtrInt73, 48, !dbg !88
  %cusan_isLocal76 = and i64 %cusan_isLocalShifted75, 1, !dbg !88
  %cusan_dynOff77 = mul i64 %cusan_isLocal76, 8, !dbg !88
  %cusan_dynOff78 = add i64 %cusan_dynOff77, 41, !dbg !88
  %cusan_tagPart79 = lshr i64 %cusan_origPtrInt73, %cusan_dynOff78, !dbg !88
  %cusan_tag80 = and i64 %cusan_tagPart79, 63, !dbg !88
  %cusan_shiftBaseSize81 = add i64 %cusan_tag80, 3, !dbg !88
  %cusan_leastBits82 = xor i64 %cusan_origPtrInt73, %cusan_gepPtrInt74, !dbg !88
  %cusan_isInvalid83 = lshr i64 %cusan_leastBits82, %cusan_shiftBaseSize81, !dbg !88
  %cusan_isInvalidCmp84 = icmp ugt i64 %cusan_isInvalid83, 0, !dbg !88
  %cusan_isInvalidZExt85 = zext i1 %cusan_isInvalidCmp84 to i64, !dbg !88
  %cusan_isInvalidShifted86 = shl i64 %cusan_isInvalidZExt85, 63, !dbg !88
  %cusan_newGEPInt87 = or i64 %cusan_gepPtrInt74, %cusan_isInvalidShifted86, !dbg !88
  %cusan_newGEP88 = inttoptr i64 %cusan_newGEPInt87 to ptr, !dbg !88
  %cusan_ptrInt306 = ptrtoint ptr %cusan_newGEP88 to i64, !dbg !88
  %cusan_isInvalidPtr307 = icmp uge i64 %cusan_ptrInt306, -9223372036854775808, !dbg !88
  %cusan_rawPtrInt308 = and i64 %cusan_ptrInt306, -1152640029630136321, !dbg !88
  %cusan_rawPtr309 = inttoptr i64 %cusan_rawPtrInt308 to ptr, !dbg !88
  %cusan_isLocalShifted310 = lshr i64 %cusan_ptrInt306, 48, !dbg !88
  %cusan_isLocal311 = and i64 %cusan_isLocalShifted310, 1, !dbg !88
  %cusan_dynOff312 = mul i64 %cusan_isLocal311, 8, !dbg !88
  %cusan_dynOff313 = add i64 %cusan_dynOff312, 41, !dbg !88
  %cusan_ptrEpoch314 = lshr i64 %cusan_ptrInt306, 54, !dbg !88
  %cusan_ptrEpochCast315 = trunc i64 %cusan_ptrEpoch314 to i8, !dbg !88
  %cusan_isEpochInvalid316 = icmp ugt i8 %cusan_ptrEpochCast315, %cusan_epochRem, !dbg !88
  %cusan_isLocali1317 = trunc i64 %cusan_isLocal311 to i1, !dbg !88
  %cusan_isEpochInvalidOrPtr318 = and i1 %cusan_isEpochInvalid316, %cusan_isLocali1317, !dbg !88
  %cusan_tagPart319 = lshr i64 %cusan_ptrInt306, %cusan_dynOff313, !dbg !88
  %cusan_tag320 = and i64 %cusan_tagPart319, 63, !dbg !88
  %cusan_alignMask321 = shl i64 8, %cusan_tag320, !dbg !88
  %cusan_alignMask322 = sub i64 %cusan_alignMask321, 1, !dbg !88
  %cusan_alignMask323 = xor i64 %cusan_alignMask322, -1, !dbg !88
  %cusan_alignedPtrInt324 = and i64 %cusan_rawPtrInt308, %cusan_alignMask323, !dbg !88
  %cusan_alignedPtr325 = inttoptr i64 %cusan_alignedPtrInt324 to ptr, !dbg !88
  %cusan_exactSize326 = load i64, ptr %cusan_alignedPtr325, align 8, !dbg !88
  %cusan_bound327 = add i64 %cusan_rawPtrInt308, 4, !dbg !88
  %cusan_sizeBound328 = add i64 %cusan_alignedPtrInt324, %cusan_exactSize326, !dbg !88
  %cusan_isInvalid329 = icmp ugt i64 %cusan_bound327, %cusan_sizeBound328, !dbg !88
  %cusan_accessOff330 = sub i64 %cusan_rawPtrInt308, %cusan_alignedPtrInt324, !dbg !88
  %cusan_isInvalidLeft331 = icmp slt i64 %cusan_accessOff330, 8, !dbg !88
  %cusan_isInvalid332 = or i1 %cusan_isInvalid329, %cusan_isInvalidLeft331, !dbg !88
  %cusan_isInvalidFinal333 = or i1 %cusan_isInvalid332, %cusan_isInvalidPtr307, !dbg !88
  %cusan_isInvalidOrEpoch334 = or i1 %cusan_isInvalidFinal333, %cusan_isEpochInvalidOrPtr318, !dbg !88
  br i1 %cusan_isInvalidOrEpoch334, label %cusan_warn335, label %mem.cont336, !dbg !88, !prof !18

mem.cont336:                                      ; preds = %cusan_warn335, %76
  %80 = load float, ptr %cusan_rawPtr309, align 4, !dbg !88, !tbaa !44, !cusan_instrumented !13
  %81 = shl nsw i32 %74, 12, !dbg !89
  %82 = add nsw i32 %81, %25, !dbg !90
  %83 = sext i32 %82 to i64, !dbg !91
  %84 = getelementptr inbounds float, ptr %6, i64 %83, !dbg !91
  %cusan_origPtrInt89 = ptrtoint ptr %6 to i64, !dbg !91
  %cusan_gepPtrInt90 = ptrtoint ptr %84 to i64, !dbg !91
  %cusan_isLocalShifted91 = lshr i64 %cusan_origPtrInt89, 48, !dbg !91
  %cusan_isLocal92 = and i64 %cusan_isLocalShifted91, 1, !dbg !91
  %cusan_dynOff93 = mul i64 %cusan_isLocal92, 8, !dbg !91
  %cusan_dynOff94 = add i64 %cusan_dynOff93, 41, !dbg !91
  %cusan_tagPart95 = lshr i64 %cusan_origPtrInt89, %cusan_dynOff94, !dbg !91
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !91
  %cusan_shiftBaseSize97 = add i64 %cusan_tag96, 3, !dbg !91
  %cusan_leastBits98 = xor i64 %cusan_origPtrInt89, %cusan_gepPtrInt90, !dbg !91
  %cusan_isInvalid99 = lshr i64 %cusan_leastBits98, %cusan_shiftBaseSize97, !dbg !91
  %cusan_isInvalidCmp100 = icmp ugt i64 %cusan_isInvalid99, 0, !dbg !91
  %cusan_isInvalidZExt101 = zext i1 %cusan_isInvalidCmp100 to i64, !dbg !91
  %cusan_isInvalidShifted102 = shl i64 %cusan_isInvalidZExt101, 63, !dbg !91
  %cusan_newGEPInt103 = or i64 %cusan_gepPtrInt90, %cusan_isInvalidShifted102, !dbg !91
  %cusan_newGEP104 = inttoptr i64 %cusan_newGEPInt103 to ptr, !dbg !91
  %cusan_ptrInt337 = ptrtoint ptr %cusan_newGEP104 to i64, !dbg !91
  %cusan_isInvalidPtr338 = icmp uge i64 %cusan_ptrInt337, -9223372036854775808, !dbg !91
  %cusan_rawPtrInt339 = and i64 %cusan_ptrInt337, -1152640029630136321, !dbg !91
  %cusan_rawPtr340 = inttoptr i64 %cusan_rawPtrInt339 to ptr, !dbg !91
  %cusan_isLocalShifted341 = lshr i64 %cusan_ptrInt337, 48, !dbg !91
  %cusan_isLocal342 = and i64 %cusan_isLocalShifted341, 1, !dbg !91
  %cusan_dynOff343 = mul i64 %cusan_isLocal342, 8, !dbg !91
  %cusan_dynOff344 = add i64 %cusan_dynOff343, 41, !dbg !91
  %cusan_ptrEpoch345 = lshr i64 %cusan_ptrInt337, 54, !dbg !91
  %cusan_ptrEpochCast346 = trunc i64 %cusan_ptrEpoch345 to i8, !dbg !91
  %cusan_isEpochInvalid347 = icmp ugt i8 %cusan_ptrEpochCast346, %cusan_epochRem, !dbg !91
  %cusan_isLocali1348 = trunc i64 %cusan_isLocal342 to i1, !dbg !91
  %cusan_isEpochInvalidOrPtr349 = and i1 %cusan_isEpochInvalid347, %cusan_isLocali1348, !dbg !91
  %cusan_tagPart350 = lshr i64 %cusan_ptrInt337, %cusan_dynOff344, !dbg !91
  %cusan_tag351 = and i64 %cusan_tagPart350, 63, !dbg !91
  %cusan_alignMask352 = shl i64 8, %cusan_tag351, !dbg !91
  %cusan_alignMask353 = sub i64 %cusan_alignMask352, 1, !dbg !91
  %cusan_alignMask354 = xor i64 %cusan_alignMask353, -1, !dbg !91
  %cusan_alignedPtrInt355 = and i64 %cusan_rawPtrInt339, %cusan_alignMask354, !dbg !91
  %cusan_alignedPtr356 = inttoptr i64 %cusan_alignedPtrInt355 to ptr, !dbg !91
  %cusan_exactSize357 = load i64, ptr %cusan_alignedPtr356, align 8, !dbg !91
  %cusan_bound358 = add i64 %cusan_rawPtrInt339, 4, !dbg !91
  %cusan_sizeBound359 = add i64 %cusan_alignedPtrInt355, %cusan_exactSize357, !dbg !91
  %cusan_isInvalid360 = icmp ugt i64 %cusan_bound358, %cusan_sizeBound359, !dbg !91
  %cusan_accessOff361 = sub i64 %cusan_rawPtrInt339, %cusan_alignedPtrInt355, !dbg !91
  %cusan_isInvalidLeft362 = icmp slt i64 %cusan_accessOff361, 8, !dbg !91
  %cusan_isInvalid363 = or i1 %cusan_isInvalid360, %cusan_isInvalidLeft362, !dbg !91
  %cusan_isInvalidFinal364 = or i1 %cusan_isInvalid363, %cusan_isInvalidPtr338, !dbg !91
  %cusan_isInvalidOrEpoch365 = or i1 %cusan_isInvalidFinal364, %cusan_isEpochInvalidOrPtr349, !dbg !91
  br i1 %cusan_isInvalidOrEpoch365, label %cusan_warn366, label %mem.cont367, !dbg !91, !prof !18

mem.cont367:                                      ; preds = %cusan_warn366, %mem.cont336
  %85 = load float, ptr %cusan_rawPtr340, align 4, !dbg !91, !tbaa !44, !cusan_instrumented !13
  %86 = fmul contract float %80, %85, !dbg !92
  %87 = fadd contract float %73, %86, !dbg !93
  %cusan_ptrInt368 = ptrtoint ptr %cusan_newGEP to i64, !dbg !93
  %cusan_isInvalidPtr369 = icmp uge i64 %cusan_ptrInt368, -9223372036854775808, !dbg !93
  %cusan_rawPtrInt370 = and i64 %cusan_ptrInt368, -1152640029630136321, !dbg !93
  %cusan_rawPtr371 = inttoptr i64 %cusan_rawPtrInt370 to ptr, !dbg !93
  %cusan_isLocalShifted372 = lshr i64 %cusan_ptrInt368, 48, !dbg !93
  %cusan_isLocal373 = and i64 %cusan_isLocalShifted372, 1, !dbg !93
  %cusan_dynOff374 = mul i64 %cusan_isLocal373, 8, !dbg !93
  %cusan_dynOff375 = add i64 %cusan_dynOff374, 41, !dbg !93
  %cusan_ptrEpoch376 = lshr i64 %cusan_ptrInt368, 54, !dbg !93
  %cusan_ptrEpochCast377 = trunc i64 %cusan_ptrEpoch376 to i8, !dbg !93
  %cusan_isEpochInvalid378 = icmp ugt i8 %cusan_ptrEpochCast377, %cusan_epochRem, !dbg !93
  %cusan_isLocali1379 = trunc i64 %cusan_isLocal373 to i1, !dbg !93
  %cusan_isEpochInvalidOrPtr380 = and i1 %cusan_isEpochInvalid378, %cusan_isLocali1379, !dbg !93
  %cusan_tagPart381 = lshr i64 %cusan_ptrInt368, %cusan_dynOff375, !dbg !93
  %cusan_tag382 = and i64 %cusan_tagPart381, 63, !dbg !93
  %cusan_alignMask383 = shl i64 8, %cusan_tag382, !dbg !93
  %cusan_alignMask384 = sub i64 %cusan_alignMask383, 1, !dbg !93
  %cusan_alignMask385 = xor i64 %cusan_alignMask384, -1, !dbg !93
  %cusan_alignedPtrInt386 = and i64 %cusan_rawPtrInt370, %cusan_alignMask385, !dbg !93
  %cusan_alignedPtr387 = inttoptr i64 %cusan_alignedPtrInt386 to ptr, !dbg !93
  %cusan_exactSize388 = load i64, ptr %cusan_alignedPtr387, align 8, !dbg !93
  %cusan_bound389 = add i64 %cusan_rawPtrInt370, 4, !dbg !93
  %cusan_sizeBound390 = add i64 %cusan_alignedPtrInt386, %cusan_exactSize388, !dbg !93
  %cusan_isInvalid391 = icmp ugt i64 %cusan_bound389, %cusan_sizeBound390, !dbg !93
  %cusan_accessOff392 = sub i64 %cusan_rawPtrInt370, %cusan_alignedPtrInt386, !dbg !93
  %cusan_isInvalidLeft393 = icmp slt i64 %cusan_accessOff392, 8, !dbg !93
  %cusan_isInvalid394 = or i1 %cusan_isInvalid391, %cusan_isInvalidLeft393, !dbg !93
  %cusan_isInvalidFinal395 = or i1 %cusan_isInvalid394, %cusan_isInvalidPtr369, !dbg !93
  %cusan_isInvalidOrEpoch396 = or i1 %cusan_isInvalidFinal395, %cusan_isEpochInvalidOrPtr380, !dbg !93
  br i1 %cusan_isInvalidOrEpoch396, label %cusan_warn397, label %mem.cont398, !dbg !93, !prof !18

mem.cont398:                                      ; preds = %cusan_warn397, %mem.cont367
  store float %87, ptr %cusan_rawPtr371, align 4, !dbg !93, !tbaa !44, !cusan_instrumented !13
  br label %88, !dbg !97

88:                                               ; preds = %mem.cont398, %.loopexit, %mem.cont119, %mem.cont
  ret void, !dbg !97

cusan_warn:                                       ; preds = %8
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !13
  br label %mem.cont, !dbg !63

cusan_warn118:                                    ; preds = %34
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont119, !dbg !84

cusan_warn149:                                    ; preds = %45
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !13
  br label %mem.cont150, !dbg !88

cusan_warn180:                                    ; preds = %mem.cont150
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !91, !cusan_instrumented !13
  br label %mem.cont181, !dbg !91

cusan_warn211:                                    ; preds = %mem.cont181
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !93, !cusan_instrumented !13
  br label %mem.cont212, !dbg !93

cusan_warn242:                                    ; preds = %mem.cont212
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !13
  br label %mem.cont243, !dbg !88

cusan_warn273:                                    ; preds = %mem.cont243
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !91, !cusan_instrumented !13
  br label %mem.cont274, !dbg !91

cusan_warn304:                                    ; preds = %mem.cont274
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !93, !cusan_instrumented !13
  br label %mem.cont305, !dbg !93

cusan_warn335:                                    ; preds = %76
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !13
  br label %mem.cont336, !dbg !88

cusan_warn366:                                    ; preds = %mem.cont336
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !91, !cusan_instrumented !13
  br label %mem.cont367, !dbg !91

cusan_warn397:                                    ; preds = %mem.cont367
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !93, !cusan_instrumented !13
  br label %mem.cont398, !dbg !93
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mm3_kernel3iiiiiPfS_S_(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef writeonly captures(none) %7) local_unnamed_addr #0 !dbg !98 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !99
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !99
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !99
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !99
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !99
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !99
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !99
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !99
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !99
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !99
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !99
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !99
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !99
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !99
  %9 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !99
  %10 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !99
  %11 = add i32 %10, %9, !dbg !99
  %12 = add i32 %cusan_tid_x, %11, !dbg !99
  %13 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !99
  %14 = mul i32 %cusan_blk_z, %13, !dbg !99
  %15 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !99
  %16 = add i32 %15, %14, !dbg !99
  %17 = add i32 %cusan_blk_x, %16, !dbg !99
  %18 = mul i32 %17, %blockSize, !dbg !99
  %19 = add i32 %12, %18, !dbg !99
  %cusan_epochIdx = urem i32 %19, 524288, !dbg !99
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !99
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !99
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !99
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !99
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !99
  %20 = add i64 %cusan_lowerV, 1, !dbg !99
  %cusan_isInvalidRight = icmp ugt i64 %20, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !99
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !99
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !99
  %cusan_isInvalid105 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !99
  br i1 %cusan_isInvalid105, label %cusan_warn, label %mem.cont, !dbg !99, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %8
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !99
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !99
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !99
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !99
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !101
  %23 = mul i32 %21, %22, !dbg !103
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !104
  %25 = add i32 %23, %24, !dbg !106
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !107
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !109
  %28 = mul nuw nsw i32 %26, %27, !dbg !111
  %29 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !112
  %30 = add nuw nsw i32 %28, %29, !dbg !114
  %31 = icmp slt i32 %30, %0, !dbg !115
  %32 = icmp slt i32 %25, %3
  %33 = and i1 %31, %32, !dbg !116
  br i1 %33, label %34, label %88, !dbg !116

34:                                               ; preds = %mem.cont
  %35 = shl nsw i32 %30, 12, !dbg !117
  %36 = add nsw i32 %35, %25, !dbg !118
  %37 = sext i32 %36 to i64, !dbg !119
  %38 = getelementptr inbounds float, ptr %7, i64 %37, !dbg !119
  %cusan_origPtrInt = ptrtoint ptr %7 to i64, !dbg !120
  %cusan_gepPtrInt = ptrtoint ptr %38 to i64, !dbg !120
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !120
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !120
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !120
  %cusan_dynOff8 = add i64 %cusan_dynOff, 41, !dbg !120
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff8, !dbg !120
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !120
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !120
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !120
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !120
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !120
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !120
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !120
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !120
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !120
  %cusan_ptrInt = ptrtoint ptr %38 to i64, !dbg !120
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !120
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !120
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !120
  %cusan_isLocalShifted106 = lshr i64 %cusan_ptrInt, 48, !dbg !120
  %cusan_isLocal107 = and i64 %cusan_isLocalShifted106, 1, !dbg !120
  %cusan_dynOff108 = mul i64 %cusan_isLocal107, 8, !dbg !120
  %cusan_dynOff109 = add i64 %cusan_dynOff108, 41, !dbg !120
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !120
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !120
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !120
  %cusan_isLocali1 = trunc i64 %cusan_isLocal107 to i1, !dbg !120
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !120
  %cusan_tagPart110 = lshr i64 %cusan_ptrInt, %cusan_dynOff109, !dbg !120
  %cusan_tag111 = and i64 %cusan_tagPart110, 63, !dbg !120
  %cusan_alignMask = shl i64 8, %cusan_tag111, !dbg !120
  %cusan_alignMask112 = sub i64 %cusan_alignMask, 1, !dbg !120
  %cusan_alignMask113 = xor i64 %cusan_alignMask112, -1, !dbg !120
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask113, !dbg !120
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !120
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !120
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !120
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !120
  %cusan_isInvalid114 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !120
  %cusan_accessOff115 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !120
  %cusan_isInvalidLeft116 = icmp slt i64 %cusan_accessOff115, 8, !dbg !120
  %cusan_isInvalid117 = or i1 %cusan_isInvalid114, %cusan_isInvalidLeft116, !dbg !120
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid117, %cusan_isInvalidPtr, !dbg !120
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !120
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn118, label %mem.cont119, !dbg !120, !prof !18

mem.cont119:                                      ; preds = %cusan_warn118, %34
  store float 0.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !120, !tbaa !44, !cusan_instrumented !13
  %39 = icmp sgt i32 %1, 0, !dbg !121
  br i1 %39, label %40, label %88, !dbg !122

40:                                               ; preds = %mem.cont119
  %41 = and i32 %1, 1, !dbg !122
  %42 = icmp eq i32 %1, 1, !dbg !122
  br i1 %42, label %.loopexit, label %43, !dbg !122

43:                                               ; preds = %40
  %44 = and i32 %1, 2147483646, !dbg !122
  br label %45, !dbg !122

45:                                               ; preds = %mem.cont305, %43
  %46 = phi float [ 0.000000e+00, %43 ], [ %70, %mem.cont305 ], !dbg !123
  %47 = phi i32 [ 0, %43 ], [ %71, %mem.cont305 ]
  %48 = add nuw nsw i32 %47, %35, !dbg !123
  %49 = zext nneg i32 %48 to i64, !dbg !124
  %50 = getelementptr inbounds nuw float, ptr %5, i64 %49, !dbg !124
  %cusan_origPtrInt9 = ptrtoint ptr %5 to i64, !dbg !124
  %cusan_gepPtrInt10 = ptrtoint ptr %50 to i64, !dbg !124
  %cusan_isLocalShifted11 = lshr i64 %cusan_origPtrInt9, 48, !dbg !124
  %cusan_isLocal12 = and i64 %cusan_isLocalShifted11, 1, !dbg !124
  %cusan_dynOff13 = mul i64 %cusan_isLocal12, 8, !dbg !124
  %cusan_dynOff14 = add i64 %cusan_dynOff13, 41, !dbg !124
  %cusan_tagPart15 = lshr i64 %cusan_origPtrInt9, %cusan_dynOff14, !dbg !124
  %cusan_tag16 = and i64 %cusan_tagPart15, 63, !dbg !124
  %cusan_shiftBaseSize17 = add i64 %cusan_tag16, 3, !dbg !124
  %cusan_leastBits18 = xor i64 %cusan_origPtrInt9, %cusan_gepPtrInt10, !dbg !124
  %cusan_isInvalid19 = lshr i64 %cusan_leastBits18, %cusan_shiftBaseSize17, !dbg !124
  %cusan_isInvalidCmp20 = icmp ugt i64 %cusan_isInvalid19, 0, !dbg !124
  %cusan_isInvalidZExt21 = zext i1 %cusan_isInvalidCmp20 to i64, !dbg !124
  %cusan_isInvalidShifted22 = shl i64 %cusan_isInvalidZExt21, 63, !dbg !124
  %cusan_newGEPInt23 = or i64 %cusan_gepPtrInt10, %cusan_isInvalidShifted22, !dbg !124
  %cusan_newGEP24 = inttoptr i64 %cusan_newGEPInt23 to ptr, !dbg !124
  %cusan_ptrInt120 = ptrtoint ptr %cusan_newGEP24 to i64, !dbg !124
  %cusan_isInvalidPtr121 = icmp uge i64 %cusan_ptrInt120, -9223372036854775808, !dbg !124
  %cusan_rawPtrInt122 = and i64 %cusan_ptrInt120, -1152640029630136321, !dbg !124
  %cusan_rawPtr123 = inttoptr i64 %cusan_rawPtrInt122 to ptr, !dbg !124
  %cusan_isLocalShifted124 = lshr i64 %cusan_ptrInt120, 48, !dbg !124
  %cusan_isLocal125 = and i64 %cusan_isLocalShifted124, 1, !dbg !124
  %cusan_dynOff126 = mul i64 %cusan_isLocal125, 8, !dbg !124
  %cusan_dynOff127 = add i64 %cusan_dynOff126, 41, !dbg !124
  %cusan_ptrEpoch128 = lshr i64 %cusan_ptrInt120, 54, !dbg !124
  %cusan_ptrEpochCast129 = trunc i64 %cusan_ptrEpoch128 to i8, !dbg !124
  %cusan_isEpochInvalid130 = icmp ugt i8 %cusan_ptrEpochCast129, %cusan_epochRem, !dbg !124
  %cusan_isLocali1131 = trunc i64 %cusan_isLocal125 to i1, !dbg !124
  %cusan_isEpochInvalidOrPtr132 = and i1 %cusan_isEpochInvalid130, %cusan_isLocali1131, !dbg !124
  %cusan_tagPart133 = lshr i64 %cusan_ptrInt120, %cusan_dynOff127, !dbg !124
  %cusan_tag134 = and i64 %cusan_tagPart133, 63, !dbg !124
  %cusan_alignMask135 = shl i64 8, %cusan_tag134, !dbg !124
  %cusan_alignMask136 = sub i64 %cusan_alignMask135, 1, !dbg !124
  %cusan_alignMask137 = xor i64 %cusan_alignMask136, -1, !dbg !124
  %cusan_alignedPtrInt138 = and i64 %cusan_rawPtrInt122, %cusan_alignMask137, !dbg !124
  %cusan_alignedPtr139 = inttoptr i64 %cusan_alignedPtrInt138 to ptr, !dbg !124
  %cusan_exactSize140 = load i64, ptr %cusan_alignedPtr139, align 8, !dbg !124
  %cusan_bound141 = add i64 %cusan_rawPtrInt122, 4, !dbg !124
  %cusan_sizeBound142 = add i64 %cusan_alignedPtrInt138, %cusan_exactSize140, !dbg !124
  %cusan_isInvalid143 = icmp ugt i64 %cusan_bound141, %cusan_sizeBound142, !dbg !124
  %cusan_accessOff144 = sub i64 %cusan_rawPtrInt122, %cusan_alignedPtrInt138, !dbg !124
  %cusan_isInvalidLeft145 = icmp slt i64 %cusan_accessOff144, 8, !dbg !124
  %cusan_isInvalid146 = or i1 %cusan_isInvalid143, %cusan_isInvalidLeft145, !dbg !124
  %cusan_isInvalidFinal147 = or i1 %cusan_isInvalid146, %cusan_isInvalidPtr121, !dbg !124
  %cusan_isInvalidOrEpoch148 = or i1 %cusan_isInvalidFinal147, %cusan_isEpochInvalidOrPtr132, !dbg !124
  br i1 %cusan_isInvalidOrEpoch148, label %cusan_warn149, label %mem.cont150, !dbg !124, !prof !18

mem.cont150:                                      ; preds = %cusan_warn149, %45
  %51 = load float, ptr %cusan_rawPtr123, align 4, !dbg !124, !tbaa !44, !cusan_instrumented !13
  %52 = shl nsw i32 %47, 12, !dbg !125
  %53 = add nsw i32 %52, %25, !dbg !126
  %54 = sext i32 %53 to i64, !dbg !127
  %55 = getelementptr inbounds float, ptr %6, i64 %54, !dbg !127
  %cusan_origPtrInt25 = ptrtoint ptr %6 to i64, !dbg !127
  %cusan_gepPtrInt26 = ptrtoint ptr %55 to i64, !dbg !127
  %cusan_isLocalShifted27 = lshr i64 %cusan_origPtrInt25, 48, !dbg !127
  %cusan_isLocal28 = and i64 %cusan_isLocalShifted27, 1, !dbg !127
  %cusan_dynOff29 = mul i64 %cusan_isLocal28, 8, !dbg !127
  %cusan_dynOff30 = add i64 %cusan_dynOff29, 41, !dbg !127
  %cusan_tagPart31 = lshr i64 %cusan_origPtrInt25, %cusan_dynOff30, !dbg !127
  %cusan_tag32 = and i64 %cusan_tagPart31, 63, !dbg !127
  %cusan_shiftBaseSize33 = add i64 %cusan_tag32, 3, !dbg !127
  %cusan_leastBits34 = xor i64 %cusan_origPtrInt25, %cusan_gepPtrInt26, !dbg !127
  %cusan_isInvalid35 = lshr i64 %cusan_leastBits34, %cusan_shiftBaseSize33, !dbg !127
  %cusan_isInvalidCmp36 = icmp ugt i64 %cusan_isInvalid35, 0, !dbg !127
  %cusan_isInvalidZExt37 = zext i1 %cusan_isInvalidCmp36 to i64, !dbg !127
  %cusan_isInvalidShifted38 = shl i64 %cusan_isInvalidZExt37, 63, !dbg !127
  %cusan_newGEPInt39 = or i64 %cusan_gepPtrInt26, %cusan_isInvalidShifted38, !dbg !127
  %cusan_newGEP40 = inttoptr i64 %cusan_newGEPInt39 to ptr, !dbg !127
  %cusan_ptrInt151 = ptrtoint ptr %cusan_newGEP40 to i64, !dbg !127
  %cusan_isInvalidPtr152 = icmp uge i64 %cusan_ptrInt151, -9223372036854775808, !dbg !127
  %cusan_rawPtrInt153 = and i64 %cusan_ptrInt151, -1152640029630136321, !dbg !127
  %cusan_rawPtr154 = inttoptr i64 %cusan_rawPtrInt153 to ptr, !dbg !127
  %cusan_isLocalShifted155 = lshr i64 %cusan_ptrInt151, 48, !dbg !127
  %cusan_isLocal156 = and i64 %cusan_isLocalShifted155, 1, !dbg !127
  %cusan_dynOff157 = mul i64 %cusan_isLocal156, 8, !dbg !127
  %cusan_dynOff158 = add i64 %cusan_dynOff157, 41, !dbg !127
  %cusan_ptrEpoch159 = lshr i64 %cusan_ptrInt151, 54, !dbg !127
  %cusan_ptrEpochCast160 = trunc i64 %cusan_ptrEpoch159 to i8, !dbg !127
  %cusan_isEpochInvalid161 = icmp ugt i8 %cusan_ptrEpochCast160, %cusan_epochRem, !dbg !127
  %cusan_isLocali1162 = trunc i64 %cusan_isLocal156 to i1, !dbg !127
  %cusan_isEpochInvalidOrPtr163 = and i1 %cusan_isEpochInvalid161, %cusan_isLocali1162, !dbg !127
  %cusan_tagPart164 = lshr i64 %cusan_ptrInt151, %cusan_dynOff158, !dbg !127
  %cusan_tag165 = and i64 %cusan_tagPart164, 63, !dbg !127
  %cusan_alignMask166 = shl i64 8, %cusan_tag165, !dbg !127
  %cusan_alignMask167 = sub i64 %cusan_alignMask166, 1, !dbg !127
  %cusan_alignMask168 = xor i64 %cusan_alignMask167, -1, !dbg !127
  %cusan_alignedPtrInt169 = and i64 %cusan_rawPtrInt153, %cusan_alignMask168, !dbg !127
  %cusan_alignedPtr170 = inttoptr i64 %cusan_alignedPtrInt169 to ptr, !dbg !127
  %cusan_exactSize171 = load i64, ptr %cusan_alignedPtr170, align 8, !dbg !127
  %cusan_bound172 = add i64 %cusan_rawPtrInt153, 4, !dbg !127
  %cusan_sizeBound173 = add i64 %cusan_alignedPtrInt169, %cusan_exactSize171, !dbg !127
  %cusan_isInvalid174 = icmp ugt i64 %cusan_bound172, %cusan_sizeBound173, !dbg !127
  %cusan_accessOff175 = sub i64 %cusan_rawPtrInt153, %cusan_alignedPtrInt169, !dbg !127
  %cusan_isInvalidLeft176 = icmp slt i64 %cusan_accessOff175, 8, !dbg !127
  %cusan_isInvalid177 = or i1 %cusan_isInvalid174, %cusan_isInvalidLeft176, !dbg !127
  %cusan_isInvalidFinal178 = or i1 %cusan_isInvalid177, %cusan_isInvalidPtr152, !dbg !127
  %cusan_isInvalidOrEpoch179 = or i1 %cusan_isInvalidFinal178, %cusan_isEpochInvalidOrPtr163, !dbg !127
  br i1 %cusan_isInvalidOrEpoch179, label %cusan_warn180, label %mem.cont181, !dbg !127, !prof !18

mem.cont181:                                      ; preds = %cusan_warn180, %mem.cont150
  %56 = load float, ptr %cusan_rawPtr154, align 4, !dbg !127, !tbaa !44, !cusan_instrumented !13
  %57 = fmul contract float %51, %56, !dbg !128
  %58 = fadd contract float %46, %57, !dbg !129
  %cusan_ptrInt182 = ptrtoint ptr %38 to i64, !dbg !129
  %cusan_isInvalidPtr183 = icmp uge i64 %cusan_ptrInt182, -9223372036854775808, !dbg !129
  %cusan_rawPtrInt184 = and i64 %cusan_ptrInt182, -1152640029630136321, !dbg !129
  %cusan_rawPtr185 = inttoptr i64 %cusan_rawPtrInt184 to ptr, !dbg !129
  %cusan_isLocalShifted186 = lshr i64 %cusan_ptrInt182, 48, !dbg !129
  %cusan_isLocal187 = and i64 %cusan_isLocalShifted186, 1, !dbg !129
  %cusan_dynOff188 = mul i64 %cusan_isLocal187, 8, !dbg !129
  %cusan_dynOff189 = add i64 %cusan_dynOff188, 41, !dbg !129
  %cusan_ptrEpoch190 = lshr i64 %cusan_ptrInt182, 54, !dbg !129
  %cusan_ptrEpochCast191 = trunc i64 %cusan_ptrEpoch190 to i8, !dbg !129
  %cusan_isEpochInvalid192 = icmp ugt i8 %cusan_ptrEpochCast191, %cusan_epochRem, !dbg !129
  %cusan_isLocali1193 = trunc i64 %cusan_isLocal187 to i1, !dbg !129
  %cusan_isEpochInvalidOrPtr194 = and i1 %cusan_isEpochInvalid192, %cusan_isLocali1193, !dbg !129
  %cusan_tagPart195 = lshr i64 %cusan_ptrInt182, %cusan_dynOff189, !dbg !129
  %cusan_tag196 = and i64 %cusan_tagPart195, 63, !dbg !129
  %cusan_alignMask197 = shl i64 8, %cusan_tag196, !dbg !129
  %cusan_alignMask198 = sub i64 %cusan_alignMask197, 1, !dbg !129
  %cusan_alignMask199 = xor i64 %cusan_alignMask198, -1, !dbg !129
  %cusan_alignedPtrInt200 = and i64 %cusan_rawPtrInt184, %cusan_alignMask199, !dbg !129
  %cusan_alignedPtr201 = inttoptr i64 %cusan_alignedPtrInt200 to ptr, !dbg !129
  %cusan_exactSize202 = load i64, ptr %cusan_alignedPtr201, align 8, !dbg !129
  %cusan_bound203 = add i64 %cusan_rawPtrInt184, 4, !dbg !129
  %cusan_sizeBound204 = add i64 %cusan_alignedPtrInt200, %cusan_exactSize202, !dbg !129
  %cusan_isInvalid205 = icmp ugt i64 %cusan_bound203, %cusan_sizeBound204, !dbg !129
  %cusan_accessOff206 = sub i64 %cusan_rawPtrInt184, %cusan_alignedPtrInt200, !dbg !129
  %cusan_isInvalidLeft207 = icmp slt i64 %cusan_accessOff206, 8, !dbg !129
  %cusan_isInvalid208 = or i1 %cusan_isInvalid205, %cusan_isInvalidLeft207, !dbg !129
  %cusan_isInvalidFinal209 = or i1 %cusan_isInvalid208, %cusan_isInvalidPtr183, !dbg !129
  %cusan_isInvalidOrEpoch210 = or i1 %cusan_isInvalidFinal209, %cusan_isEpochInvalidOrPtr194, !dbg !129
  br i1 %cusan_isInvalidOrEpoch210, label %cusan_warn211, label %mem.cont212, !dbg !129, !prof !18

mem.cont212:                                      ; preds = %cusan_warn211, %mem.cont181
  store float %58, ptr %cusan_rawPtr185, align 4, !dbg !129, !tbaa !44, !cusan_instrumented !13
  %59 = or disjoint i32 %47, 1, !dbg !130
  %60 = add nuw nsw i32 %59, %35, !dbg !123
  %61 = zext nneg i32 %60 to i64, !dbg !124
  %62 = getelementptr inbounds nuw float, ptr %5, i64 %61, !dbg !124
  %cusan_origPtrInt41 = ptrtoint ptr %5 to i64, !dbg !124
  %cusan_gepPtrInt42 = ptrtoint ptr %62 to i64, !dbg !124
  %cusan_isLocalShifted43 = lshr i64 %cusan_origPtrInt41, 48, !dbg !124
  %cusan_isLocal44 = and i64 %cusan_isLocalShifted43, 1, !dbg !124
  %cusan_dynOff45 = mul i64 %cusan_isLocal44, 8, !dbg !124
  %cusan_dynOff46 = add i64 %cusan_dynOff45, 41, !dbg !124
  %cusan_tagPart47 = lshr i64 %cusan_origPtrInt41, %cusan_dynOff46, !dbg !124
  %cusan_tag48 = and i64 %cusan_tagPart47, 63, !dbg !124
  %cusan_shiftBaseSize49 = add i64 %cusan_tag48, 3, !dbg !124
  %cusan_leastBits50 = xor i64 %cusan_origPtrInt41, %cusan_gepPtrInt42, !dbg !124
  %cusan_isInvalid51 = lshr i64 %cusan_leastBits50, %cusan_shiftBaseSize49, !dbg !124
  %cusan_isInvalidCmp52 = icmp ugt i64 %cusan_isInvalid51, 0, !dbg !124
  %cusan_isInvalidZExt53 = zext i1 %cusan_isInvalidCmp52 to i64, !dbg !124
  %cusan_isInvalidShifted54 = shl i64 %cusan_isInvalidZExt53, 63, !dbg !124
  %cusan_newGEPInt55 = or i64 %cusan_gepPtrInt42, %cusan_isInvalidShifted54, !dbg !124
  %cusan_newGEP56 = inttoptr i64 %cusan_newGEPInt55 to ptr, !dbg !124
  %cusan_ptrInt213 = ptrtoint ptr %cusan_newGEP56 to i64, !dbg !124
  %cusan_isInvalidPtr214 = icmp uge i64 %cusan_ptrInt213, -9223372036854775808, !dbg !124
  %cusan_rawPtrInt215 = and i64 %cusan_ptrInt213, -1152640029630136321, !dbg !124
  %cusan_rawPtr216 = inttoptr i64 %cusan_rawPtrInt215 to ptr, !dbg !124
  %cusan_isLocalShifted217 = lshr i64 %cusan_ptrInt213, 48, !dbg !124
  %cusan_isLocal218 = and i64 %cusan_isLocalShifted217, 1, !dbg !124
  %cusan_dynOff219 = mul i64 %cusan_isLocal218, 8, !dbg !124
  %cusan_dynOff220 = add i64 %cusan_dynOff219, 41, !dbg !124
  %cusan_ptrEpoch221 = lshr i64 %cusan_ptrInt213, 54, !dbg !124
  %cusan_ptrEpochCast222 = trunc i64 %cusan_ptrEpoch221 to i8, !dbg !124
  %cusan_isEpochInvalid223 = icmp ugt i8 %cusan_ptrEpochCast222, %cusan_epochRem, !dbg !124
  %cusan_isLocali1224 = trunc i64 %cusan_isLocal218 to i1, !dbg !124
  %cusan_isEpochInvalidOrPtr225 = and i1 %cusan_isEpochInvalid223, %cusan_isLocali1224, !dbg !124
  %cusan_tagPart226 = lshr i64 %cusan_ptrInt213, %cusan_dynOff220, !dbg !124
  %cusan_tag227 = and i64 %cusan_tagPart226, 63, !dbg !124
  %cusan_alignMask228 = shl i64 8, %cusan_tag227, !dbg !124
  %cusan_alignMask229 = sub i64 %cusan_alignMask228, 1, !dbg !124
  %cusan_alignMask230 = xor i64 %cusan_alignMask229, -1, !dbg !124
  %cusan_alignedPtrInt231 = and i64 %cusan_rawPtrInt215, %cusan_alignMask230, !dbg !124
  %cusan_alignedPtr232 = inttoptr i64 %cusan_alignedPtrInt231 to ptr, !dbg !124
  %cusan_exactSize233 = load i64, ptr %cusan_alignedPtr232, align 8, !dbg !124
  %cusan_bound234 = add i64 %cusan_rawPtrInt215, 4, !dbg !124
  %cusan_sizeBound235 = add i64 %cusan_alignedPtrInt231, %cusan_exactSize233, !dbg !124
  %cusan_isInvalid236 = icmp ugt i64 %cusan_bound234, %cusan_sizeBound235, !dbg !124
  %cusan_accessOff237 = sub i64 %cusan_rawPtrInt215, %cusan_alignedPtrInt231, !dbg !124
  %cusan_isInvalidLeft238 = icmp slt i64 %cusan_accessOff237, 8, !dbg !124
  %cusan_isInvalid239 = or i1 %cusan_isInvalid236, %cusan_isInvalidLeft238, !dbg !124
  %cusan_isInvalidFinal240 = or i1 %cusan_isInvalid239, %cusan_isInvalidPtr214, !dbg !124
  %cusan_isInvalidOrEpoch241 = or i1 %cusan_isInvalidFinal240, %cusan_isEpochInvalidOrPtr225, !dbg !124
  br i1 %cusan_isInvalidOrEpoch241, label %cusan_warn242, label %mem.cont243, !dbg !124, !prof !18

mem.cont243:                                      ; preds = %cusan_warn242, %mem.cont212
  %63 = load float, ptr %cusan_rawPtr216, align 4, !dbg !124, !tbaa !44, !cusan_instrumented !13
  %64 = shl nsw i32 %59, 12, !dbg !125
  %65 = add nsw i32 %64, %25, !dbg !126
  %66 = sext i32 %65 to i64, !dbg !127
  %67 = getelementptr inbounds float, ptr %6, i64 %66, !dbg !127
  %cusan_origPtrInt57 = ptrtoint ptr %6 to i64, !dbg !127
  %cusan_gepPtrInt58 = ptrtoint ptr %67 to i64, !dbg !127
  %cusan_isLocalShifted59 = lshr i64 %cusan_origPtrInt57, 48, !dbg !127
  %cusan_isLocal60 = and i64 %cusan_isLocalShifted59, 1, !dbg !127
  %cusan_dynOff61 = mul i64 %cusan_isLocal60, 8, !dbg !127
  %cusan_dynOff62 = add i64 %cusan_dynOff61, 41, !dbg !127
  %cusan_tagPart63 = lshr i64 %cusan_origPtrInt57, %cusan_dynOff62, !dbg !127
  %cusan_tag64 = and i64 %cusan_tagPart63, 63, !dbg !127
  %cusan_shiftBaseSize65 = add i64 %cusan_tag64, 3, !dbg !127
  %cusan_leastBits66 = xor i64 %cusan_origPtrInt57, %cusan_gepPtrInt58, !dbg !127
  %cusan_isInvalid67 = lshr i64 %cusan_leastBits66, %cusan_shiftBaseSize65, !dbg !127
  %cusan_isInvalidCmp68 = icmp ugt i64 %cusan_isInvalid67, 0, !dbg !127
  %cusan_isInvalidZExt69 = zext i1 %cusan_isInvalidCmp68 to i64, !dbg !127
  %cusan_isInvalidShifted70 = shl i64 %cusan_isInvalidZExt69, 63, !dbg !127
  %cusan_newGEPInt71 = or i64 %cusan_gepPtrInt58, %cusan_isInvalidShifted70, !dbg !127
  %cusan_newGEP72 = inttoptr i64 %cusan_newGEPInt71 to ptr, !dbg !127
  %cusan_ptrInt244 = ptrtoint ptr %cusan_newGEP72 to i64, !dbg !127
  %cusan_isInvalidPtr245 = icmp uge i64 %cusan_ptrInt244, -9223372036854775808, !dbg !127
  %cusan_rawPtrInt246 = and i64 %cusan_ptrInt244, -1152640029630136321, !dbg !127
  %cusan_rawPtr247 = inttoptr i64 %cusan_rawPtrInt246 to ptr, !dbg !127
  %cusan_isLocalShifted248 = lshr i64 %cusan_ptrInt244, 48, !dbg !127
  %cusan_isLocal249 = and i64 %cusan_isLocalShifted248, 1, !dbg !127
  %cusan_dynOff250 = mul i64 %cusan_isLocal249, 8, !dbg !127
  %cusan_dynOff251 = add i64 %cusan_dynOff250, 41, !dbg !127
  %cusan_ptrEpoch252 = lshr i64 %cusan_ptrInt244, 54, !dbg !127
  %cusan_ptrEpochCast253 = trunc i64 %cusan_ptrEpoch252 to i8, !dbg !127
  %cusan_isEpochInvalid254 = icmp ugt i8 %cusan_ptrEpochCast253, %cusan_epochRem, !dbg !127
  %cusan_isLocali1255 = trunc i64 %cusan_isLocal249 to i1, !dbg !127
  %cusan_isEpochInvalidOrPtr256 = and i1 %cusan_isEpochInvalid254, %cusan_isLocali1255, !dbg !127
  %cusan_tagPart257 = lshr i64 %cusan_ptrInt244, %cusan_dynOff251, !dbg !127
  %cusan_tag258 = and i64 %cusan_tagPart257, 63, !dbg !127
  %cusan_alignMask259 = shl i64 8, %cusan_tag258, !dbg !127
  %cusan_alignMask260 = sub i64 %cusan_alignMask259, 1, !dbg !127
  %cusan_alignMask261 = xor i64 %cusan_alignMask260, -1, !dbg !127
  %cusan_alignedPtrInt262 = and i64 %cusan_rawPtrInt246, %cusan_alignMask261, !dbg !127
  %cusan_alignedPtr263 = inttoptr i64 %cusan_alignedPtrInt262 to ptr, !dbg !127
  %cusan_exactSize264 = load i64, ptr %cusan_alignedPtr263, align 8, !dbg !127
  %cusan_bound265 = add i64 %cusan_rawPtrInt246, 4, !dbg !127
  %cusan_sizeBound266 = add i64 %cusan_alignedPtrInt262, %cusan_exactSize264, !dbg !127
  %cusan_isInvalid267 = icmp ugt i64 %cusan_bound265, %cusan_sizeBound266, !dbg !127
  %cusan_accessOff268 = sub i64 %cusan_rawPtrInt246, %cusan_alignedPtrInt262, !dbg !127
  %cusan_isInvalidLeft269 = icmp slt i64 %cusan_accessOff268, 8, !dbg !127
  %cusan_isInvalid270 = or i1 %cusan_isInvalid267, %cusan_isInvalidLeft269, !dbg !127
  %cusan_isInvalidFinal271 = or i1 %cusan_isInvalid270, %cusan_isInvalidPtr245, !dbg !127
  %cusan_isInvalidOrEpoch272 = or i1 %cusan_isInvalidFinal271, %cusan_isEpochInvalidOrPtr256, !dbg !127
  br i1 %cusan_isInvalidOrEpoch272, label %cusan_warn273, label %mem.cont274, !dbg !127, !prof !18

mem.cont274:                                      ; preds = %cusan_warn273, %mem.cont243
  %68 = load float, ptr %cusan_rawPtr247, align 4, !dbg !127, !tbaa !44, !cusan_instrumented !13
  %69 = fmul contract float %63, %68, !dbg !128
  %70 = fadd contract float %58, %69, !dbg !129
  %cusan_ptrInt275 = ptrtoint ptr %38 to i64, !dbg !129
  %cusan_isInvalidPtr276 = icmp uge i64 %cusan_ptrInt275, -9223372036854775808, !dbg !129
  %cusan_rawPtrInt277 = and i64 %cusan_ptrInt275, -1152640029630136321, !dbg !129
  %cusan_rawPtr278 = inttoptr i64 %cusan_rawPtrInt277 to ptr, !dbg !129
  %cusan_isLocalShifted279 = lshr i64 %cusan_ptrInt275, 48, !dbg !129
  %cusan_isLocal280 = and i64 %cusan_isLocalShifted279, 1, !dbg !129
  %cusan_dynOff281 = mul i64 %cusan_isLocal280, 8, !dbg !129
  %cusan_dynOff282 = add i64 %cusan_dynOff281, 41, !dbg !129
  %cusan_ptrEpoch283 = lshr i64 %cusan_ptrInt275, 54, !dbg !129
  %cusan_ptrEpochCast284 = trunc i64 %cusan_ptrEpoch283 to i8, !dbg !129
  %cusan_isEpochInvalid285 = icmp ugt i8 %cusan_ptrEpochCast284, %cusan_epochRem, !dbg !129
  %cusan_isLocali1286 = trunc i64 %cusan_isLocal280 to i1, !dbg !129
  %cusan_isEpochInvalidOrPtr287 = and i1 %cusan_isEpochInvalid285, %cusan_isLocali1286, !dbg !129
  %cusan_tagPart288 = lshr i64 %cusan_ptrInt275, %cusan_dynOff282, !dbg !129
  %cusan_tag289 = and i64 %cusan_tagPart288, 63, !dbg !129
  %cusan_alignMask290 = shl i64 8, %cusan_tag289, !dbg !129
  %cusan_alignMask291 = sub i64 %cusan_alignMask290, 1, !dbg !129
  %cusan_alignMask292 = xor i64 %cusan_alignMask291, -1, !dbg !129
  %cusan_alignedPtrInt293 = and i64 %cusan_rawPtrInt277, %cusan_alignMask292, !dbg !129
  %cusan_alignedPtr294 = inttoptr i64 %cusan_alignedPtrInt293 to ptr, !dbg !129
  %cusan_exactSize295 = load i64, ptr %cusan_alignedPtr294, align 8, !dbg !129
  %cusan_bound296 = add i64 %cusan_rawPtrInt277, 4, !dbg !129
  %cusan_sizeBound297 = add i64 %cusan_alignedPtrInt293, %cusan_exactSize295, !dbg !129
  %cusan_isInvalid298 = icmp ugt i64 %cusan_bound296, %cusan_sizeBound297, !dbg !129
  %cusan_accessOff299 = sub i64 %cusan_rawPtrInt277, %cusan_alignedPtrInt293, !dbg !129
  %cusan_isInvalidLeft300 = icmp slt i64 %cusan_accessOff299, 8, !dbg !129
  %cusan_isInvalid301 = or i1 %cusan_isInvalid298, %cusan_isInvalidLeft300, !dbg !129
  %cusan_isInvalidFinal302 = or i1 %cusan_isInvalid301, %cusan_isInvalidPtr276, !dbg !129
  %cusan_isInvalidOrEpoch303 = or i1 %cusan_isInvalidFinal302, %cusan_isEpochInvalidOrPtr287, !dbg !129
  br i1 %cusan_isInvalidOrEpoch303, label %cusan_warn304, label %mem.cont305, !dbg !129, !prof !18

mem.cont305:                                      ; preds = %cusan_warn304, %mem.cont274
  store float %70, ptr %cusan_rawPtr278, align 4, !dbg !129, !tbaa !44, !cusan_instrumented !13
  %71 = add nuw i32 %47, 2, !dbg !130
  %72 = icmp eq i32 %71, %44, !dbg !122
  br i1 %72, label %.loopexit.loopexit, label %45, !dbg !122, !llvm.loop !131

.loopexit.loopexit:                               ; preds = %mem.cont305
  br label %.loopexit, !dbg !122

.loopexit:                                        ; preds = %.loopexit.loopexit, %40
  %73 = phi float [ 0.000000e+00, %40 ], [ %70, %.loopexit.loopexit ]
  %74 = phi i32 [ 0, %40 ], [ %71, %.loopexit.loopexit ]
  %75 = icmp eq i32 %41, 0, !dbg !122
  br i1 %75, label %88, label %76, !dbg !122

76:                                               ; preds = %.loopexit
  %77 = add nuw nsw i32 %74, %35, !dbg !123
  %78 = zext nneg i32 %77 to i64, !dbg !124
  %79 = getelementptr inbounds nuw float, ptr %5, i64 %78, !dbg !124
  %cusan_origPtrInt73 = ptrtoint ptr %5 to i64, !dbg !124
  %cusan_gepPtrInt74 = ptrtoint ptr %79 to i64, !dbg !124
  %cusan_isLocalShifted75 = lshr i64 %cusan_origPtrInt73, 48, !dbg !124
  %cusan_isLocal76 = and i64 %cusan_isLocalShifted75, 1, !dbg !124
  %cusan_dynOff77 = mul i64 %cusan_isLocal76, 8, !dbg !124
  %cusan_dynOff78 = add i64 %cusan_dynOff77, 41, !dbg !124
  %cusan_tagPart79 = lshr i64 %cusan_origPtrInt73, %cusan_dynOff78, !dbg !124
  %cusan_tag80 = and i64 %cusan_tagPart79, 63, !dbg !124
  %cusan_shiftBaseSize81 = add i64 %cusan_tag80, 3, !dbg !124
  %cusan_leastBits82 = xor i64 %cusan_origPtrInt73, %cusan_gepPtrInt74, !dbg !124
  %cusan_isInvalid83 = lshr i64 %cusan_leastBits82, %cusan_shiftBaseSize81, !dbg !124
  %cusan_isInvalidCmp84 = icmp ugt i64 %cusan_isInvalid83, 0, !dbg !124
  %cusan_isInvalidZExt85 = zext i1 %cusan_isInvalidCmp84 to i64, !dbg !124
  %cusan_isInvalidShifted86 = shl i64 %cusan_isInvalidZExt85, 63, !dbg !124
  %cusan_newGEPInt87 = or i64 %cusan_gepPtrInt74, %cusan_isInvalidShifted86, !dbg !124
  %cusan_newGEP88 = inttoptr i64 %cusan_newGEPInt87 to ptr, !dbg !124
  %cusan_ptrInt306 = ptrtoint ptr %cusan_newGEP88 to i64, !dbg !124
  %cusan_isInvalidPtr307 = icmp uge i64 %cusan_ptrInt306, -9223372036854775808, !dbg !124
  %cusan_rawPtrInt308 = and i64 %cusan_ptrInt306, -1152640029630136321, !dbg !124
  %cusan_rawPtr309 = inttoptr i64 %cusan_rawPtrInt308 to ptr, !dbg !124
  %cusan_isLocalShifted310 = lshr i64 %cusan_ptrInt306, 48, !dbg !124
  %cusan_isLocal311 = and i64 %cusan_isLocalShifted310, 1, !dbg !124
  %cusan_dynOff312 = mul i64 %cusan_isLocal311, 8, !dbg !124
  %cusan_dynOff313 = add i64 %cusan_dynOff312, 41, !dbg !124
  %cusan_ptrEpoch314 = lshr i64 %cusan_ptrInt306, 54, !dbg !124
  %cusan_ptrEpochCast315 = trunc i64 %cusan_ptrEpoch314 to i8, !dbg !124
  %cusan_isEpochInvalid316 = icmp ugt i8 %cusan_ptrEpochCast315, %cusan_epochRem, !dbg !124
  %cusan_isLocali1317 = trunc i64 %cusan_isLocal311 to i1, !dbg !124
  %cusan_isEpochInvalidOrPtr318 = and i1 %cusan_isEpochInvalid316, %cusan_isLocali1317, !dbg !124
  %cusan_tagPart319 = lshr i64 %cusan_ptrInt306, %cusan_dynOff313, !dbg !124
  %cusan_tag320 = and i64 %cusan_tagPart319, 63, !dbg !124
  %cusan_alignMask321 = shl i64 8, %cusan_tag320, !dbg !124
  %cusan_alignMask322 = sub i64 %cusan_alignMask321, 1, !dbg !124
  %cusan_alignMask323 = xor i64 %cusan_alignMask322, -1, !dbg !124
  %cusan_alignedPtrInt324 = and i64 %cusan_rawPtrInt308, %cusan_alignMask323, !dbg !124
  %cusan_alignedPtr325 = inttoptr i64 %cusan_alignedPtrInt324 to ptr, !dbg !124
  %cusan_exactSize326 = load i64, ptr %cusan_alignedPtr325, align 8, !dbg !124
  %cusan_bound327 = add i64 %cusan_rawPtrInt308, 4, !dbg !124
  %cusan_sizeBound328 = add i64 %cusan_alignedPtrInt324, %cusan_exactSize326, !dbg !124
  %cusan_isInvalid329 = icmp ugt i64 %cusan_bound327, %cusan_sizeBound328, !dbg !124
  %cusan_accessOff330 = sub i64 %cusan_rawPtrInt308, %cusan_alignedPtrInt324, !dbg !124
  %cusan_isInvalidLeft331 = icmp slt i64 %cusan_accessOff330, 8, !dbg !124
  %cusan_isInvalid332 = or i1 %cusan_isInvalid329, %cusan_isInvalidLeft331, !dbg !124
  %cusan_isInvalidFinal333 = or i1 %cusan_isInvalid332, %cusan_isInvalidPtr307, !dbg !124
  %cusan_isInvalidOrEpoch334 = or i1 %cusan_isInvalidFinal333, %cusan_isEpochInvalidOrPtr318, !dbg !124
  br i1 %cusan_isInvalidOrEpoch334, label %cusan_warn335, label %mem.cont336, !dbg !124, !prof !18

mem.cont336:                                      ; preds = %cusan_warn335, %76
  %80 = load float, ptr %cusan_rawPtr309, align 4, !dbg !124, !tbaa !44, !cusan_instrumented !13
  %81 = shl nsw i32 %74, 12, !dbg !125
  %82 = add nsw i32 %81, %25, !dbg !126
  %83 = sext i32 %82 to i64, !dbg !127
  %84 = getelementptr inbounds float, ptr %6, i64 %83, !dbg !127
  %cusan_origPtrInt89 = ptrtoint ptr %6 to i64, !dbg !127
  %cusan_gepPtrInt90 = ptrtoint ptr %84 to i64, !dbg !127
  %cusan_isLocalShifted91 = lshr i64 %cusan_origPtrInt89, 48, !dbg !127
  %cusan_isLocal92 = and i64 %cusan_isLocalShifted91, 1, !dbg !127
  %cusan_dynOff93 = mul i64 %cusan_isLocal92, 8, !dbg !127
  %cusan_dynOff94 = add i64 %cusan_dynOff93, 41, !dbg !127
  %cusan_tagPart95 = lshr i64 %cusan_origPtrInt89, %cusan_dynOff94, !dbg !127
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !127
  %cusan_shiftBaseSize97 = add i64 %cusan_tag96, 3, !dbg !127
  %cusan_leastBits98 = xor i64 %cusan_origPtrInt89, %cusan_gepPtrInt90, !dbg !127
  %cusan_isInvalid99 = lshr i64 %cusan_leastBits98, %cusan_shiftBaseSize97, !dbg !127
  %cusan_isInvalidCmp100 = icmp ugt i64 %cusan_isInvalid99, 0, !dbg !127
  %cusan_isInvalidZExt101 = zext i1 %cusan_isInvalidCmp100 to i64, !dbg !127
  %cusan_isInvalidShifted102 = shl i64 %cusan_isInvalidZExt101, 63, !dbg !127
  %cusan_newGEPInt103 = or i64 %cusan_gepPtrInt90, %cusan_isInvalidShifted102, !dbg !127
  %cusan_newGEP104 = inttoptr i64 %cusan_newGEPInt103 to ptr, !dbg !127
  %cusan_ptrInt337 = ptrtoint ptr %cusan_newGEP104 to i64, !dbg !127
  %cusan_isInvalidPtr338 = icmp uge i64 %cusan_ptrInt337, -9223372036854775808, !dbg !127
  %cusan_rawPtrInt339 = and i64 %cusan_ptrInt337, -1152640029630136321, !dbg !127
  %cusan_rawPtr340 = inttoptr i64 %cusan_rawPtrInt339 to ptr, !dbg !127
  %cusan_isLocalShifted341 = lshr i64 %cusan_ptrInt337, 48, !dbg !127
  %cusan_isLocal342 = and i64 %cusan_isLocalShifted341, 1, !dbg !127
  %cusan_dynOff343 = mul i64 %cusan_isLocal342, 8, !dbg !127
  %cusan_dynOff344 = add i64 %cusan_dynOff343, 41, !dbg !127
  %cusan_ptrEpoch345 = lshr i64 %cusan_ptrInt337, 54, !dbg !127
  %cusan_ptrEpochCast346 = trunc i64 %cusan_ptrEpoch345 to i8, !dbg !127
  %cusan_isEpochInvalid347 = icmp ugt i8 %cusan_ptrEpochCast346, %cusan_epochRem, !dbg !127
  %cusan_isLocali1348 = trunc i64 %cusan_isLocal342 to i1, !dbg !127
  %cusan_isEpochInvalidOrPtr349 = and i1 %cusan_isEpochInvalid347, %cusan_isLocali1348, !dbg !127
  %cusan_tagPart350 = lshr i64 %cusan_ptrInt337, %cusan_dynOff344, !dbg !127
  %cusan_tag351 = and i64 %cusan_tagPart350, 63, !dbg !127
  %cusan_alignMask352 = shl i64 8, %cusan_tag351, !dbg !127
  %cusan_alignMask353 = sub i64 %cusan_alignMask352, 1, !dbg !127
  %cusan_alignMask354 = xor i64 %cusan_alignMask353, -1, !dbg !127
  %cusan_alignedPtrInt355 = and i64 %cusan_rawPtrInt339, %cusan_alignMask354, !dbg !127
  %cusan_alignedPtr356 = inttoptr i64 %cusan_alignedPtrInt355 to ptr, !dbg !127
  %cusan_exactSize357 = load i64, ptr %cusan_alignedPtr356, align 8, !dbg !127
  %cusan_bound358 = add i64 %cusan_rawPtrInt339, 4, !dbg !127
  %cusan_sizeBound359 = add i64 %cusan_alignedPtrInt355, %cusan_exactSize357, !dbg !127
  %cusan_isInvalid360 = icmp ugt i64 %cusan_bound358, %cusan_sizeBound359, !dbg !127
  %cusan_accessOff361 = sub i64 %cusan_rawPtrInt339, %cusan_alignedPtrInt355, !dbg !127
  %cusan_isInvalidLeft362 = icmp slt i64 %cusan_accessOff361, 8, !dbg !127
  %cusan_isInvalid363 = or i1 %cusan_isInvalid360, %cusan_isInvalidLeft362, !dbg !127
  %cusan_isInvalidFinal364 = or i1 %cusan_isInvalid363, %cusan_isInvalidPtr338, !dbg !127
  %cusan_isInvalidOrEpoch365 = or i1 %cusan_isInvalidFinal364, %cusan_isEpochInvalidOrPtr349, !dbg !127
  br i1 %cusan_isInvalidOrEpoch365, label %cusan_warn366, label %mem.cont367, !dbg !127, !prof !18

mem.cont367:                                      ; preds = %cusan_warn366, %mem.cont336
  %85 = load float, ptr %cusan_rawPtr340, align 4, !dbg !127, !tbaa !44, !cusan_instrumented !13
  %86 = fmul contract float %80, %85, !dbg !128
  %87 = fadd contract float %73, %86, !dbg !129
  %cusan_ptrInt368 = ptrtoint ptr %cusan_newGEP to i64, !dbg !129
  %cusan_isInvalidPtr369 = icmp uge i64 %cusan_ptrInt368, -9223372036854775808, !dbg !129
  %cusan_rawPtrInt370 = and i64 %cusan_ptrInt368, -1152640029630136321, !dbg !129
  %cusan_rawPtr371 = inttoptr i64 %cusan_rawPtrInt370 to ptr, !dbg !129
  %cusan_isLocalShifted372 = lshr i64 %cusan_ptrInt368, 48, !dbg !129
  %cusan_isLocal373 = and i64 %cusan_isLocalShifted372, 1, !dbg !129
  %cusan_dynOff374 = mul i64 %cusan_isLocal373, 8, !dbg !129
  %cusan_dynOff375 = add i64 %cusan_dynOff374, 41, !dbg !129
  %cusan_ptrEpoch376 = lshr i64 %cusan_ptrInt368, 54, !dbg !129
  %cusan_ptrEpochCast377 = trunc i64 %cusan_ptrEpoch376 to i8, !dbg !129
  %cusan_isEpochInvalid378 = icmp ugt i8 %cusan_ptrEpochCast377, %cusan_epochRem, !dbg !129
  %cusan_isLocali1379 = trunc i64 %cusan_isLocal373 to i1, !dbg !129
  %cusan_isEpochInvalidOrPtr380 = and i1 %cusan_isEpochInvalid378, %cusan_isLocali1379, !dbg !129
  %cusan_tagPart381 = lshr i64 %cusan_ptrInt368, %cusan_dynOff375, !dbg !129
  %cusan_tag382 = and i64 %cusan_tagPart381, 63, !dbg !129
  %cusan_alignMask383 = shl i64 8, %cusan_tag382, !dbg !129
  %cusan_alignMask384 = sub i64 %cusan_alignMask383, 1, !dbg !129
  %cusan_alignMask385 = xor i64 %cusan_alignMask384, -1, !dbg !129
  %cusan_alignedPtrInt386 = and i64 %cusan_rawPtrInt370, %cusan_alignMask385, !dbg !129
  %cusan_alignedPtr387 = inttoptr i64 %cusan_alignedPtrInt386 to ptr, !dbg !129
  %cusan_exactSize388 = load i64, ptr %cusan_alignedPtr387, align 8, !dbg !129
  %cusan_bound389 = add i64 %cusan_rawPtrInt370, 4, !dbg !129
  %cusan_sizeBound390 = add i64 %cusan_alignedPtrInt386, %cusan_exactSize388, !dbg !129
  %cusan_isInvalid391 = icmp ugt i64 %cusan_bound389, %cusan_sizeBound390, !dbg !129
  %cusan_accessOff392 = sub i64 %cusan_rawPtrInt370, %cusan_alignedPtrInt386, !dbg !129
  %cusan_isInvalidLeft393 = icmp slt i64 %cusan_accessOff392, 8, !dbg !129
  %cusan_isInvalid394 = or i1 %cusan_isInvalid391, %cusan_isInvalidLeft393, !dbg !129
  %cusan_isInvalidFinal395 = or i1 %cusan_isInvalid394, %cusan_isInvalidPtr369, !dbg !129
  %cusan_isInvalidOrEpoch396 = or i1 %cusan_isInvalidFinal395, %cusan_isEpochInvalidOrPtr380, !dbg !129
  br i1 %cusan_isInvalidOrEpoch396, label %cusan_warn397, label %mem.cont398, !dbg !129, !prof !18

mem.cont398:                                      ; preds = %cusan_warn397, %mem.cont367
  store float %87, ptr %cusan_rawPtr371, align 4, !dbg !129, !tbaa !44, !cusan_instrumented !13
  br label %88, !dbg !133

88:                                               ; preds = %mem.cont398, %.loopexit, %mem.cont119, %mem.cont
  ret void, !dbg !133

cusan_warn:                                       ; preds = %8
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !99, !cusan_instrumented !13
  br label %mem.cont, !dbg !99

cusan_warn118:                                    ; preds = %34
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !120, !cusan_instrumented !13
  br label %mem.cont119, !dbg !120

cusan_warn149:                                    ; preds = %45
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !124, !cusan_instrumented !13
  br label %mem.cont150, !dbg !124

cusan_warn180:                                    ; preds = %mem.cont150
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !127, !cusan_instrumented !13
  br label %mem.cont181, !dbg !127

cusan_warn211:                                    ; preds = %mem.cont181
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !129, !cusan_instrumented !13
  br label %mem.cont212, !dbg !129

cusan_warn242:                                    ; preds = %mem.cont212
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !124, !cusan_instrumented !13
  br label %mem.cont243, !dbg !124

cusan_warn273:                                    ; preds = %mem.cont243
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !127, !cusan_instrumented !13
  br label %mem.cont274, !dbg !127

cusan_warn304:                                    ; preds = %mem.cont274
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !129, !cusan_instrumented !13
  br label %mem.cont305, !dbg !129

cusan_warn335:                                    ; preds = %76
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !124, !cusan_instrumented !13
  br label %mem.cont336, !dbg !124

cusan_warn366:                                    ; preds = %mem.cont336
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !127, !cusan_instrumented !13
  br label %mem.cont367, !dbg !127

cusan_warn397:                                    ; preds = %mem.cont367
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !129, !cusan_instrumented !13
  br label %mem.cont398, !dbg !129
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
!7 = !DIFile(filename: "3mm.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/3MM")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "mm3_kernel1", scope: !7, file: !7, line: 91, type: !12, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 93, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 93, column: 24, scope: !11)
!22 = !DILocation(line: 93, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 93, column: 37, scope: !11)
!26 = !DILocation(line: 93, column: 35, scope: !11)
!27 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 94, column: 11, scope: !11)
!30 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 94, column: 24, scope: !11)
!33 = !DILocation(line: 94, column: 22, scope: !11)
!34 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 94, column: 37, scope: !11)
!37 = !DILocation(line: 94, column: 35, scope: !11)
!38 = !DILocation(line: 96, column: 10, scope: !11)
!39 = !DILocation(line: 96, column: 20, scope: !11)
!40 = !DILocation(line: 97, column: 9, scope: !11)
!41 = !DILocation(line: 97, column: 14, scope: !11)
!42 = !DILocation(line: 97, column: 5, scope: !11)
!43 = !DILocation(line: 97, column: 19, scope: !11)
!44 = !{!45, !45, i64 0}
!45 = !{!"float", !46, i64 0}
!46 = !{!"omnipotent char", !47, i64 0}
!47 = !{!"Simple C++ TBAA"}
!48 = !DILocation(line: 99, column: 19, scope: !11)
!49 = !DILocation(line: 99, column: 5, scope: !11)
!50 = !DILocation(line: 100, column: 33, scope: !11)
!51 = !DILocation(line: 100, column: 24, scope: !11)
!52 = !DILocation(line: 100, column: 44, scope: !11)
!53 = !DILocation(line: 100, column: 49, scope: !11)
!54 = !DILocation(line: 100, column: 40, scope: !11)
!55 = !DILocation(line: 100, column: 38, scope: !11)
!56 = !DILocation(line: 100, column: 21, scope: !11)
!57 = !DILocation(line: 99, column: 30, scope: !11)
!58 = distinct !{!58, !49, !59, !60}
!59 = !DILocation(line: 101, column: 5, scope: !11)
!60 = !{!"llvm.loop.mustprogress"}
!61 = !DILocation(line: 103, column: 1, scope: !11)
!62 = distinct !DISubprogram(name: "mm3_kernel2", scope: !7, file: !7, line: 105, type: !12, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!63 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !64)
!64 = distinct !DILocation(line: 107, column: 11, scope: !62)
!65 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !66)
!66 = distinct !DILocation(line: 107, column: 24, scope: !62)
!67 = !DILocation(line: 107, column: 22, scope: !62)
!68 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !69)
!69 = distinct !DILocation(line: 107, column: 37, scope: !62)
!70 = !DILocation(line: 107, column: 35, scope: !62)
!71 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !72)
!72 = distinct !DILocation(line: 108, column: 11, scope: !62)
!73 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !74)
!74 = distinct !DILocation(line: 108, column: 24, scope: !62)
!75 = !DILocation(line: 108, column: 22, scope: !62)
!76 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !77)
!77 = distinct !DILocation(line: 108, column: 37, scope: !62)
!78 = !DILocation(line: 108, column: 35, scope: !62)
!79 = !DILocation(line: 110, column: 10, scope: !62)
!80 = !DILocation(line: 110, column: 20, scope: !62)
!81 = !DILocation(line: 111, column: 9, scope: !62)
!82 = !DILocation(line: 111, column: 14, scope: !62)
!83 = !DILocation(line: 111, column: 5, scope: !62)
!84 = !DILocation(line: 111, column: 19, scope: !62)
!85 = !DILocation(line: 113, column: 19, scope: !62)
!86 = !DILocation(line: 113, column: 5, scope: !62)
!87 = !DILocation(line: 114, column: 33, scope: !62)
!88 = !DILocation(line: 114, column: 24, scope: !62)
!89 = !DILocation(line: 114, column: 44, scope: !62)
!90 = !DILocation(line: 114, column: 49, scope: !62)
!91 = !DILocation(line: 114, column: 40, scope: !62)
!92 = !DILocation(line: 114, column: 38, scope: !62)
!93 = !DILocation(line: 114, column: 21, scope: !62)
!94 = !DILocation(line: 113, column: 30, scope: !62)
!95 = distinct !{!95, !86, !96, !60}
!96 = !DILocation(line: 115, column: 5, scope: !62)
!97 = !DILocation(line: 117, column: 1, scope: !62)
!98 = distinct !DISubprogram(name: "mm3_kernel3", scope: !7, file: !7, line: 119, type: !12, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!99 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !100)
!100 = distinct !DILocation(line: 121, column: 11, scope: !98)
!101 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !102)
!102 = distinct !DILocation(line: 121, column: 24, scope: !98)
!103 = !DILocation(line: 121, column: 22, scope: !98)
!104 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !105)
!105 = distinct !DILocation(line: 121, column: 37, scope: !98)
!106 = !DILocation(line: 121, column: 35, scope: !98)
!107 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !108)
!108 = distinct !DILocation(line: 122, column: 11, scope: !98)
!109 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !110)
!110 = distinct !DILocation(line: 122, column: 24, scope: !98)
!111 = !DILocation(line: 122, column: 22, scope: !98)
!112 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !113)
!113 = distinct !DILocation(line: 122, column: 37, scope: !98)
!114 = !DILocation(line: 122, column: 35, scope: !98)
!115 = !DILocation(line: 124, column: 10, scope: !98)
!116 = !DILocation(line: 124, column: 20, scope: !98)
!117 = !DILocation(line: 125, column: 9, scope: !98)
!118 = !DILocation(line: 125, column: 14, scope: !98)
!119 = !DILocation(line: 125, column: 5, scope: !98)
!120 = !DILocation(line: 125, column: 19, scope: !98)
!121 = !DILocation(line: 127, column: 19, scope: !98)
!122 = !DILocation(line: 127, column: 5, scope: !98)
!123 = !DILocation(line: 128, column: 33, scope: !98)
!124 = !DILocation(line: 128, column: 24, scope: !98)
!125 = !DILocation(line: 128, column: 44, scope: !98)
!126 = !DILocation(line: 128, column: 49, scope: !98)
!127 = !DILocation(line: 128, column: 40, scope: !98)
!128 = !DILocation(line: 128, column: 38, scope: !98)
!129 = !DILocation(line: 128, column: 21, scope: !98)
!130 = !DILocation(line: 127, column: 30, scope: !98)
!131 = distinct !{!131, !122, !132, !60}
!132 = !DILocation(line: 129, column: 5, scope: !98)
!133 = !DILocation(line: 131, column: 1, scope: !98)
