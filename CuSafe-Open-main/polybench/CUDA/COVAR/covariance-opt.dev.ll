; ModuleID = 'covariance.dev.ll'
source_filename = "covariance.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mean_kerneliiPfS_(i32 noundef %0, i32 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !11 {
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
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %7 = add i32 %6, %5, !dbg !14
  %8 = add i32 %cusan_tid_x, %7, !dbg !14
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %10 = mul i32 %cusan_blk_z, %9, !dbg !14
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %12 = add i32 %11, %10, !dbg !14
  %13 = add i32 %cusan_blk_x, %12, !dbg !14
  %14 = mul i32 %13, %blockSize, !dbg !14
  %15 = add i32 %8, %14, !dbg !14
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %16 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid94 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid94, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %19 = mul i32 %17, %18, !dbg !22
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %21 = add i32 %19, %20, !dbg !26
  %22 = icmp slt i32 %21, %0, !dbg !27
  br i1 %22, label %23, label %79, !dbg !27

23:                                               ; preds = %mem.cont
  %24 = sext i32 %21 to i64, !dbg !28
  %25 = getelementptr inbounds float, ptr %2, i64 %24, !dbg !28
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !29
  %cusan_gepPtrInt = ptrtoint ptr %25 to i64, !dbg !29
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !29
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !29
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !29
  %cusan_dynOff13 = add i64 %cusan_dynOff, 41, !dbg !29
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff13, !dbg !29
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !29
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !29
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !29
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !29
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !29
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !29
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !29
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !29
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !29
  %cusan_ptrInt = ptrtoint ptr %25 to i64, !dbg !29
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !29
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !29
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !29
  %cusan_isLocalShifted95 = lshr i64 %cusan_ptrInt, 48, !dbg !29
  %cusan_isLocal96 = and i64 %cusan_isLocalShifted95, 1, !dbg !29
  %cusan_dynOff97 = mul i64 %cusan_isLocal96, 8, !dbg !29
  %cusan_dynOff98 = add i64 %cusan_dynOff97, 41, !dbg !29
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !29
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !29
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !29
  %cusan_isLocali1 = trunc i64 %cusan_isLocal96 to i1, !dbg !29
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !29
  %cusan_tagPart99 = lshr i64 %cusan_ptrInt, %cusan_dynOff98, !dbg !29
  %cusan_tag100 = and i64 %cusan_tagPart99, 63, !dbg !29
  %cusan_alignMask = shl i64 8, %cusan_tag100, !dbg !29
  %cusan_alignMask101 = sub i64 %cusan_alignMask, 1, !dbg !29
  %cusan_alignMask102 = xor i64 %cusan_alignMask101, -1, !dbg !29
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask102, !dbg !29
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !29
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !29
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !29
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !29
  %cusan_isInvalid103 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !29
  %cusan_accessOff104 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !29
  %cusan_isInvalidLeft105 = icmp slt i64 %cusan_accessOff104, 8, !dbg !29
  %cusan_isInvalid106 = or i1 %cusan_isInvalid103, %cusan_isInvalidLeft105, !dbg !29
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid106, %cusan_isInvalidPtr, !dbg !29
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !29
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn107, label %mem.cont108, !dbg !29, !prof !18

mem.cont108:                                      ; preds = %cusan_warn107, %23
  store float 0.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !29, !tbaa !30, !cusan_instrumented !13
  %26 = icmp sgt i32 %1, 0, !dbg !34
  br i1 %26, label %27, label %.loopexit, !dbg !35

27:                                               ; preds = %mem.cont108
  %28 = and i32 %1, 3, !dbg !35
  %29 = icmp ult i32 %1, 4, !dbg !35
  br i1 %29, label %.loopexit2, label %30, !dbg !35

30:                                               ; preds = %27
  %31 = and i32 %1, 2147483644, !dbg !35
  %32 = add i32 %21, 20480, !dbg !35
  %33 = add i32 %21, 40960, !dbg !35
  %34 = add i32 %21, 61440, !dbg !35
  br label %35, !dbg !35

35:                                               ; preds = %mem.cont356, %30
  %36 = phi float [ 0.000000e+00, %30 ], [ %58, %mem.cont356 ], !dbg !36
  %37 = phi i32 [ 0, %30 ], [ %59, %mem.cont356 ]
  %38 = mul nuw nsw i32 %37, 20480, !dbg !36
  %39 = add nsw i32 %38, %21, !dbg !37
  %40 = sext i32 %39 to i64, !dbg !38
  %41 = getelementptr inbounds float, ptr %3, i64 %40, !dbg !38
  %cusan_origPtrInt14 = ptrtoint ptr %3 to i64, !dbg !38
  %cusan_gepPtrInt15 = ptrtoint ptr %41 to i64, !dbg !38
  %cusan_isLocalShifted16 = lshr i64 %cusan_origPtrInt14, 48, !dbg !38
  %cusan_isLocal17 = and i64 %cusan_isLocalShifted16, 1, !dbg !38
  %cusan_dynOff18 = mul i64 %cusan_isLocal17, 8, !dbg !38
  %cusan_dynOff19 = add i64 %cusan_dynOff18, 41, !dbg !38
  %cusan_tagPart20 = lshr i64 %cusan_origPtrInt14, %cusan_dynOff19, !dbg !38
  %cusan_tag21 = and i64 %cusan_tagPart20, 63, !dbg !38
  %cusan_shiftBaseSize22 = add i64 %cusan_tag21, 3, !dbg !38
  %cusan_leastBits23 = xor i64 %cusan_origPtrInt14, %cusan_gepPtrInt15, !dbg !38
  %cusan_isInvalid24 = lshr i64 %cusan_leastBits23, %cusan_shiftBaseSize22, !dbg !38
  %cusan_isInvalidCmp25 = icmp ugt i64 %cusan_isInvalid24, 0, !dbg !38
  %cusan_isInvalidZExt26 = zext i1 %cusan_isInvalidCmp25 to i64, !dbg !38
  %cusan_isInvalidShifted27 = shl i64 %cusan_isInvalidZExt26, 63, !dbg !38
  %cusan_newGEPInt28 = or i64 %cusan_gepPtrInt15, %cusan_isInvalidShifted27, !dbg !38
  %cusan_newGEP29 = inttoptr i64 %cusan_newGEPInt28 to ptr, !dbg !38
  %cusan_ptrInt109 = ptrtoint ptr %cusan_newGEP29 to i64, !dbg !38
  %cusan_isInvalidPtr110 = icmp uge i64 %cusan_ptrInt109, -9223372036854775808, !dbg !38
  %cusan_rawPtrInt111 = and i64 %cusan_ptrInt109, -1152640029630136321, !dbg !38
  %cusan_rawPtr112 = inttoptr i64 %cusan_rawPtrInt111 to ptr, !dbg !38
  %cusan_isLocalShifted113 = lshr i64 %cusan_ptrInt109, 48, !dbg !38
  %cusan_isLocal114 = and i64 %cusan_isLocalShifted113, 1, !dbg !38
  %cusan_dynOff115 = mul i64 %cusan_isLocal114, 8, !dbg !38
  %cusan_dynOff116 = add i64 %cusan_dynOff115, 41, !dbg !38
  %cusan_ptrEpoch117 = lshr i64 %cusan_ptrInt109, 54, !dbg !38
  %cusan_ptrEpochCast118 = trunc i64 %cusan_ptrEpoch117 to i8, !dbg !38
  %cusan_isEpochInvalid119 = icmp ugt i8 %cusan_ptrEpochCast118, %cusan_epochRem, !dbg !38
  %cusan_isLocali1120 = trunc i64 %cusan_isLocal114 to i1, !dbg !38
  %cusan_isEpochInvalidOrPtr121 = and i1 %cusan_isEpochInvalid119, %cusan_isLocali1120, !dbg !38
  %cusan_tagPart122 = lshr i64 %cusan_ptrInt109, %cusan_dynOff116, !dbg !38
  %cusan_tag123 = and i64 %cusan_tagPart122, 63, !dbg !38
  %cusan_alignMask124 = shl i64 8, %cusan_tag123, !dbg !38
  %cusan_alignMask125 = sub i64 %cusan_alignMask124, 1, !dbg !38
  %cusan_alignMask126 = xor i64 %cusan_alignMask125, -1, !dbg !38
  %cusan_alignedPtrInt127 = and i64 %cusan_rawPtrInt111, %cusan_alignMask126, !dbg !38
  %cusan_alignedPtr128 = inttoptr i64 %cusan_alignedPtrInt127 to ptr, !dbg !38
  %cusan_exactSize129 = load i64, ptr %cusan_alignedPtr128, align 8, !dbg !38
  %cusan_bound130 = add i64 %cusan_rawPtrInt111, 4, !dbg !38
  %cusan_sizeBound131 = add i64 %cusan_alignedPtrInt127, %cusan_exactSize129, !dbg !38
  %cusan_isInvalid132 = icmp ugt i64 %cusan_bound130, %cusan_sizeBound131, !dbg !38
  %cusan_accessOff133 = sub i64 %cusan_rawPtrInt111, %cusan_alignedPtrInt127, !dbg !38
  %cusan_isInvalidLeft134 = icmp slt i64 %cusan_accessOff133, 8, !dbg !38
  %cusan_isInvalid135 = or i1 %cusan_isInvalid132, %cusan_isInvalidLeft134, !dbg !38
  %cusan_isInvalidFinal136 = or i1 %cusan_isInvalid135, %cusan_isInvalidPtr110, !dbg !38
  %cusan_isInvalidOrEpoch137 = or i1 %cusan_isInvalidFinal136, %cusan_isEpochInvalidOrPtr121, !dbg !38
  br i1 %cusan_isInvalidOrEpoch137, label %cusan_warn138, label %mem.cont139, !dbg !38, !prof !18

mem.cont139:                                      ; preds = %cusan_warn138, %35
  %42 = load float, ptr %cusan_rawPtr112, align 4, !dbg !38, !tbaa !30, !cusan_instrumented !13
  %43 = fadd contract float %36, %42, !dbg !39
  %cusan_ptrInt140 = ptrtoint ptr %25 to i64, !dbg !39
  %cusan_isInvalidPtr141 = icmp uge i64 %cusan_ptrInt140, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt142 = and i64 %cusan_ptrInt140, -1152640029630136321, !dbg !39
  %cusan_rawPtr143 = inttoptr i64 %cusan_rawPtrInt142 to ptr, !dbg !39
  %cusan_isLocalShifted144 = lshr i64 %cusan_ptrInt140, 48, !dbg !39
  %cusan_isLocal145 = and i64 %cusan_isLocalShifted144, 1, !dbg !39
  %cusan_dynOff146 = mul i64 %cusan_isLocal145, 8, !dbg !39
  %cusan_dynOff147 = add i64 %cusan_dynOff146, 41, !dbg !39
  %cusan_ptrEpoch148 = lshr i64 %cusan_ptrInt140, 54, !dbg !39
  %cusan_ptrEpochCast149 = trunc i64 %cusan_ptrEpoch148 to i8, !dbg !39
  %cusan_isEpochInvalid150 = icmp ugt i8 %cusan_ptrEpochCast149, %cusan_epochRem, !dbg !39
  %cusan_isLocali1151 = trunc i64 %cusan_isLocal145 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr152 = and i1 %cusan_isEpochInvalid150, %cusan_isLocali1151, !dbg !39
  %cusan_tagPart153 = lshr i64 %cusan_ptrInt140, %cusan_dynOff147, !dbg !39
  %cusan_tag154 = and i64 %cusan_tagPart153, 63, !dbg !39
  %cusan_alignMask155 = shl i64 8, %cusan_tag154, !dbg !39
  %cusan_alignMask156 = sub i64 %cusan_alignMask155, 1, !dbg !39
  %cusan_alignMask157 = xor i64 %cusan_alignMask156, -1, !dbg !39
  %cusan_alignedPtrInt158 = and i64 %cusan_rawPtrInt142, %cusan_alignMask157, !dbg !39
  %cusan_alignedPtr159 = inttoptr i64 %cusan_alignedPtrInt158 to ptr, !dbg !39
  %cusan_exactSize160 = load i64, ptr %cusan_alignedPtr159, align 8, !dbg !39
  %cusan_bound161 = add i64 %cusan_rawPtrInt142, 4, !dbg !39
  %cusan_sizeBound162 = add i64 %cusan_alignedPtrInt158, %cusan_exactSize160, !dbg !39
  %cusan_isInvalid163 = icmp ugt i64 %cusan_bound161, %cusan_sizeBound162, !dbg !39
  %cusan_accessOff164 = sub i64 %cusan_rawPtrInt142, %cusan_alignedPtrInt158, !dbg !39
  %cusan_isInvalidLeft165 = icmp slt i64 %cusan_accessOff164, 8, !dbg !39
  %cusan_isInvalid166 = or i1 %cusan_isInvalid163, %cusan_isInvalidLeft165, !dbg !39
  %cusan_isInvalidFinal167 = or i1 %cusan_isInvalid166, %cusan_isInvalidPtr141, !dbg !39
  %cusan_isInvalidOrEpoch168 = or i1 %cusan_isInvalidFinal167, %cusan_isEpochInvalidOrPtr152, !dbg !39
  br i1 %cusan_isInvalidOrEpoch168, label %cusan_warn169, label %mem.cont170, !dbg !39, !prof !18

mem.cont170:                                      ; preds = %cusan_warn169, %mem.cont139
  store float %43, ptr %cusan_rawPtr143, align 4, !dbg !39, !tbaa !30, !cusan_instrumented !13
  %44 = add i32 %32, %38
  %45 = sext i32 %44 to i64, !dbg !38
  %46 = getelementptr inbounds float, ptr %3, i64 %45, !dbg !38
  %cusan_origPtrInt30 = ptrtoint ptr %3 to i64, !dbg !38
  %cusan_gepPtrInt31 = ptrtoint ptr %46 to i64, !dbg !38
  %cusan_isLocalShifted32 = lshr i64 %cusan_origPtrInt30, 48, !dbg !38
  %cusan_isLocal33 = and i64 %cusan_isLocalShifted32, 1, !dbg !38
  %cusan_dynOff34 = mul i64 %cusan_isLocal33, 8, !dbg !38
  %cusan_dynOff35 = add i64 %cusan_dynOff34, 41, !dbg !38
  %cusan_tagPart36 = lshr i64 %cusan_origPtrInt30, %cusan_dynOff35, !dbg !38
  %cusan_tag37 = and i64 %cusan_tagPart36, 63, !dbg !38
  %cusan_shiftBaseSize38 = add i64 %cusan_tag37, 3, !dbg !38
  %cusan_leastBits39 = xor i64 %cusan_origPtrInt30, %cusan_gepPtrInt31, !dbg !38
  %cusan_isInvalid40 = lshr i64 %cusan_leastBits39, %cusan_shiftBaseSize38, !dbg !38
  %cusan_isInvalidCmp41 = icmp ugt i64 %cusan_isInvalid40, 0, !dbg !38
  %cusan_isInvalidZExt42 = zext i1 %cusan_isInvalidCmp41 to i64, !dbg !38
  %cusan_isInvalidShifted43 = shl i64 %cusan_isInvalidZExt42, 63, !dbg !38
  %cusan_newGEPInt44 = or i64 %cusan_gepPtrInt31, %cusan_isInvalidShifted43, !dbg !38
  %cusan_newGEP45 = inttoptr i64 %cusan_newGEPInt44 to ptr, !dbg !38
  %cusan_ptrInt171 = ptrtoint ptr %cusan_newGEP45 to i64, !dbg !38
  %cusan_isInvalidPtr172 = icmp uge i64 %cusan_ptrInt171, -9223372036854775808, !dbg !38
  %cusan_rawPtrInt173 = and i64 %cusan_ptrInt171, -1152640029630136321, !dbg !38
  %cusan_rawPtr174 = inttoptr i64 %cusan_rawPtrInt173 to ptr, !dbg !38
  %cusan_isLocalShifted175 = lshr i64 %cusan_ptrInt171, 48, !dbg !38
  %cusan_isLocal176 = and i64 %cusan_isLocalShifted175, 1, !dbg !38
  %cusan_dynOff177 = mul i64 %cusan_isLocal176, 8, !dbg !38
  %cusan_dynOff178 = add i64 %cusan_dynOff177, 41, !dbg !38
  %cusan_ptrEpoch179 = lshr i64 %cusan_ptrInt171, 54, !dbg !38
  %cusan_ptrEpochCast180 = trunc i64 %cusan_ptrEpoch179 to i8, !dbg !38
  %cusan_isEpochInvalid181 = icmp ugt i8 %cusan_ptrEpochCast180, %cusan_epochRem, !dbg !38
  %cusan_isLocali1182 = trunc i64 %cusan_isLocal176 to i1, !dbg !38
  %cusan_isEpochInvalidOrPtr183 = and i1 %cusan_isEpochInvalid181, %cusan_isLocali1182, !dbg !38
  %cusan_tagPart184 = lshr i64 %cusan_ptrInt171, %cusan_dynOff178, !dbg !38
  %cusan_tag185 = and i64 %cusan_tagPart184, 63, !dbg !38
  %cusan_alignMask186 = shl i64 8, %cusan_tag185, !dbg !38
  %cusan_alignMask187 = sub i64 %cusan_alignMask186, 1, !dbg !38
  %cusan_alignMask188 = xor i64 %cusan_alignMask187, -1, !dbg !38
  %cusan_alignedPtrInt189 = and i64 %cusan_rawPtrInt173, %cusan_alignMask188, !dbg !38
  %cusan_alignedPtr190 = inttoptr i64 %cusan_alignedPtrInt189 to ptr, !dbg !38
  %cusan_exactSize191 = load i64, ptr %cusan_alignedPtr190, align 8, !dbg !38
  %cusan_bound192 = add i64 %cusan_rawPtrInt173, 4, !dbg !38
  %cusan_sizeBound193 = add i64 %cusan_alignedPtrInt189, %cusan_exactSize191, !dbg !38
  %cusan_isInvalid194 = icmp ugt i64 %cusan_bound192, %cusan_sizeBound193, !dbg !38
  %cusan_accessOff195 = sub i64 %cusan_rawPtrInt173, %cusan_alignedPtrInt189, !dbg !38
  %cusan_isInvalidLeft196 = icmp slt i64 %cusan_accessOff195, 8, !dbg !38
  %cusan_isInvalid197 = or i1 %cusan_isInvalid194, %cusan_isInvalidLeft196, !dbg !38
  %cusan_isInvalidFinal198 = or i1 %cusan_isInvalid197, %cusan_isInvalidPtr172, !dbg !38
  %cusan_isInvalidOrEpoch199 = or i1 %cusan_isInvalidFinal198, %cusan_isEpochInvalidOrPtr183, !dbg !38
  br i1 %cusan_isInvalidOrEpoch199, label %cusan_warn200, label %mem.cont201, !dbg !38, !prof !18

mem.cont201:                                      ; preds = %cusan_warn200, %mem.cont170
  %47 = load float, ptr %cusan_rawPtr174, align 4, !dbg !38, !tbaa !30, !cusan_instrumented !13
  %48 = fadd contract float %43, %47, !dbg !39
  %cusan_ptrInt202 = ptrtoint ptr %25 to i64, !dbg !39
  %cusan_isInvalidPtr203 = icmp uge i64 %cusan_ptrInt202, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt204 = and i64 %cusan_ptrInt202, -1152640029630136321, !dbg !39
  %cusan_rawPtr205 = inttoptr i64 %cusan_rawPtrInt204 to ptr, !dbg !39
  %cusan_isLocalShifted206 = lshr i64 %cusan_ptrInt202, 48, !dbg !39
  %cusan_isLocal207 = and i64 %cusan_isLocalShifted206, 1, !dbg !39
  %cusan_dynOff208 = mul i64 %cusan_isLocal207, 8, !dbg !39
  %cusan_dynOff209 = add i64 %cusan_dynOff208, 41, !dbg !39
  %cusan_ptrEpoch210 = lshr i64 %cusan_ptrInt202, 54, !dbg !39
  %cusan_ptrEpochCast211 = trunc i64 %cusan_ptrEpoch210 to i8, !dbg !39
  %cusan_isEpochInvalid212 = icmp ugt i8 %cusan_ptrEpochCast211, %cusan_epochRem, !dbg !39
  %cusan_isLocali1213 = trunc i64 %cusan_isLocal207 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr214 = and i1 %cusan_isEpochInvalid212, %cusan_isLocali1213, !dbg !39
  %cusan_tagPart215 = lshr i64 %cusan_ptrInt202, %cusan_dynOff209, !dbg !39
  %cusan_tag216 = and i64 %cusan_tagPart215, 63, !dbg !39
  %cusan_alignMask217 = shl i64 8, %cusan_tag216, !dbg !39
  %cusan_alignMask218 = sub i64 %cusan_alignMask217, 1, !dbg !39
  %cusan_alignMask219 = xor i64 %cusan_alignMask218, -1, !dbg !39
  %cusan_alignedPtrInt220 = and i64 %cusan_rawPtrInt204, %cusan_alignMask219, !dbg !39
  %cusan_alignedPtr221 = inttoptr i64 %cusan_alignedPtrInt220 to ptr, !dbg !39
  %cusan_exactSize222 = load i64, ptr %cusan_alignedPtr221, align 8, !dbg !39
  %cusan_bound223 = add i64 %cusan_rawPtrInt204, 4, !dbg !39
  %cusan_sizeBound224 = add i64 %cusan_alignedPtrInt220, %cusan_exactSize222, !dbg !39
  %cusan_isInvalid225 = icmp ugt i64 %cusan_bound223, %cusan_sizeBound224, !dbg !39
  %cusan_accessOff226 = sub i64 %cusan_rawPtrInt204, %cusan_alignedPtrInt220, !dbg !39
  %cusan_isInvalidLeft227 = icmp slt i64 %cusan_accessOff226, 8, !dbg !39
  %cusan_isInvalid228 = or i1 %cusan_isInvalid225, %cusan_isInvalidLeft227, !dbg !39
  %cusan_isInvalidFinal229 = or i1 %cusan_isInvalid228, %cusan_isInvalidPtr203, !dbg !39
  %cusan_isInvalidOrEpoch230 = or i1 %cusan_isInvalidFinal229, %cusan_isEpochInvalidOrPtr214, !dbg !39
  br i1 %cusan_isInvalidOrEpoch230, label %cusan_warn231, label %mem.cont232, !dbg !39, !prof !18

mem.cont232:                                      ; preds = %cusan_warn231, %mem.cont201
  store float %48, ptr %cusan_rawPtr205, align 4, !dbg !39, !tbaa !30, !cusan_instrumented !13
  %49 = add i32 %33, %38
  %50 = sext i32 %49 to i64, !dbg !38
  %51 = getelementptr inbounds float, ptr %3, i64 %50, !dbg !38
  %cusan_origPtrInt46 = ptrtoint ptr %3 to i64, !dbg !38
  %cusan_gepPtrInt47 = ptrtoint ptr %51 to i64, !dbg !38
  %cusan_isLocalShifted48 = lshr i64 %cusan_origPtrInt46, 48, !dbg !38
  %cusan_isLocal49 = and i64 %cusan_isLocalShifted48, 1, !dbg !38
  %cusan_dynOff50 = mul i64 %cusan_isLocal49, 8, !dbg !38
  %cusan_dynOff51 = add i64 %cusan_dynOff50, 41, !dbg !38
  %cusan_tagPart52 = lshr i64 %cusan_origPtrInt46, %cusan_dynOff51, !dbg !38
  %cusan_tag53 = and i64 %cusan_tagPart52, 63, !dbg !38
  %cusan_shiftBaseSize54 = add i64 %cusan_tag53, 3, !dbg !38
  %cusan_leastBits55 = xor i64 %cusan_origPtrInt46, %cusan_gepPtrInt47, !dbg !38
  %cusan_isInvalid56 = lshr i64 %cusan_leastBits55, %cusan_shiftBaseSize54, !dbg !38
  %cusan_isInvalidCmp57 = icmp ugt i64 %cusan_isInvalid56, 0, !dbg !38
  %cusan_isInvalidZExt58 = zext i1 %cusan_isInvalidCmp57 to i64, !dbg !38
  %cusan_isInvalidShifted59 = shl i64 %cusan_isInvalidZExt58, 63, !dbg !38
  %cusan_newGEPInt60 = or i64 %cusan_gepPtrInt47, %cusan_isInvalidShifted59, !dbg !38
  %cusan_newGEP61 = inttoptr i64 %cusan_newGEPInt60 to ptr, !dbg !38
  %cusan_ptrInt233 = ptrtoint ptr %cusan_newGEP61 to i64, !dbg !38
  %cusan_isInvalidPtr234 = icmp uge i64 %cusan_ptrInt233, -9223372036854775808, !dbg !38
  %cusan_rawPtrInt235 = and i64 %cusan_ptrInt233, -1152640029630136321, !dbg !38
  %cusan_rawPtr236 = inttoptr i64 %cusan_rawPtrInt235 to ptr, !dbg !38
  %cusan_isLocalShifted237 = lshr i64 %cusan_ptrInt233, 48, !dbg !38
  %cusan_isLocal238 = and i64 %cusan_isLocalShifted237, 1, !dbg !38
  %cusan_dynOff239 = mul i64 %cusan_isLocal238, 8, !dbg !38
  %cusan_dynOff240 = add i64 %cusan_dynOff239, 41, !dbg !38
  %cusan_ptrEpoch241 = lshr i64 %cusan_ptrInt233, 54, !dbg !38
  %cusan_ptrEpochCast242 = trunc i64 %cusan_ptrEpoch241 to i8, !dbg !38
  %cusan_isEpochInvalid243 = icmp ugt i8 %cusan_ptrEpochCast242, %cusan_epochRem, !dbg !38
  %cusan_isLocali1244 = trunc i64 %cusan_isLocal238 to i1, !dbg !38
  %cusan_isEpochInvalidOrPtr245 = and i1 %cusan_isEpochInvalid243, %cusan_isLocali1244, !dbg !38
  %cusan_tagPart246 = lshr i64 %cusan_ptrInt233, %cusan_dynOff240, !dbg !38
  %cusan_tag247 = and i64 %cusan_tagPart246, 63, !dbg !38
  %cusan_alignMask248 = shl i64 8, %cusan_tag247, !dbg !38
  %cusan_alignMask249 = sub i64 %cusan_alignMask248, 1, !dbg !38
  %cusan_alignMask250 = xor i64 %cusan_alignMask249, -1, !dbg !38
  %cusan_alignedPtrInt251 = and i64 %cusan_rawPtrInt235, %cusan_alignMask250, !dbg !38
  %cusan_alignedPtr252 = inttoptr i64 %cusan_alignedPtrInt251 to ptr, !dbg !38
  %cusan_exactSize253 = load i64, ptr %cusan_alignedPtr252, align 8, !dbg !38
  %cusan_bound254 = add i64 %cusan_rawPtrInt235, 4, !dbg !38
  %cusan_sizeBound255 = add i64 %cusan_alignedPtrInt251, %cusan_exactSize253, !dbg !38
  %cusan_isInvalid256 = icmp ugt i64 %cusan_bound254, %cusan_sizeBound255, !dbg !38
  %cusan_accessOff257 = sub i64 %cusan_rawPtrInt235, %cusan_alignedPtrInt251, !dbg !38
  %cusan_isInvalidLeft258 = icmp slt i64 %cusan_accessOff257, 8, !dbg !38
  %cusan_isInvalid259 = or i1 %cusan_isInvalid256, %cusan_isInvalidLeft258, !dbg !38
  %cusan_isInvalidFinal260 = or i1 %cusan_isInvalid259, %cusan_isInvalidPtr234, !dbg !38
  %cusan_isInvalidOrEpoch261 = or i1 %cusan_isInvalidFinal260, %cusan_isEpochInvalidOrPtr245, !dbg !38
  br i1 %cusan_isInvalidOrEpoch261, label %cusan_warn262, label %mem.cont263, !dbg !38, !prof !18

mem.cont263:                                      ; preds = %cusan_warn262, %mem.cont232
  %52 = load float, ptr %cusan_rawPtr236, align 4, !dbg !38, !tbaa !30, !cusan_instrumented !13
  %53 = fadd contract float %48, %52, !dbg !39
  %cusan_ptrInt264 = ptrtoint ptr %25 to i64, !dbg !39
  %cusan_isInvalidPtr265 = icmp uge i64 %cusan_ptrInt264, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt266 = and i64 %cusan_ptrInt264, -1152640029630136321, !dbg !39
  %cusan_rawPtr267 = inttoptr i64 %cusan_rawPtrInt266 to ptr, !dbg !39
  %cusan_isLocalShifted268 = lshr i64 %cusan_ptrInt264, 48, !dbg !39
  %cusan_isLocal269 = and i64 %cusan_isLocalShifted268, 1, !dbg !39
  %cusan_dynOff270 = mul i64 %cusan_isLocal269, 8, !dbg !39
  %cusan_dynOff271 = add i64 %cusan_dynOff270, 41, !dbg !39
  %cusan_ptrEpoch272 = lshr i64 %cusan_ptrInt264, 54, !dbg !39
  %cusan_ptrEpochCast273 = trunc i64 %cusan_ptrEpoch272 to i8, !dbg !39
  %cusan_isEpochInvalid274 = icmp ugt i8 %cusan_ptrEpochCast273, %cusan_epochRem, !dbg !39
  %cusan_isLocali1275 = trunc i64 %cusan_isLocal269 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr276 = and i1 %cusan_isEpochInvalid274, %cusan_isLocali1275, !dbg !39
  %cusan_tagPart277 = lshr i64 %cusan_ptrInt264, %cusan_dynOff271, !dbg !39
  %cusan_tag278 = and i64 %cusan_tagPart277, 63, !dbg !39
  %cusan_alignMask279 = shl i64 8, %cusan_tag278, !dbg !39
  %cusan_alignMask280 = sub i64 %cusan_alignMask279, 1, !dbg !39
  %cusan_alignMask281 = xor i64 %cusan_alignMask280, -1, !dbg !39
  %cusan_alignedPtrInt282 = and i64 %cusan_rawPtrInt266, %cusan_alignMask281, !dbg !39
  %cusan_alignedPtr283 = inttoptr i64 %cusan_alignedPtrInt282 to ptr, !dbg !39
  %cusan_exactSize284 = load i64, ptr %cusan_alignedPtr283, align 8, !dbg !39
  %cusan_bound285 = add i64 %cusan_rawPtrInt266, 4, !dbg !39
  %cusan_sizeBound286 = add i64 %cusan_alignedPtrInt282, %cusan_exactSize284, !dbg !39
  %cusan_isInvalid287 = icmp ugt i64 %cusan_bound285, %cusan_sizeBound286, !dbg !39
  %cusan_accessOff288 = sub i64 %cusan_rawPtrInt266, %cusan_alignedPtrInt282, !dbg !39
  %cusan_isInvalidLeft289 = icmp slt i64 %cusan_accessOff288, 8, !dbg !39
  %cusan_isInvalid290 = or i1 %cusan_isInvalid287, %cusan_isInvalidLeft289, !dbg !39
  %cusan_isInvalidFinal291 = or i1 %cusan_isInvalid290, %cusan_isInvalidPtr265, !dbg !39
  %cusan_isInvalidOrEpoch292 = or i1 %cusan_isInvalidFinal291, %cusan_isEpochInvalidOrPtr276, !dbg !39
  br i1 %cusan_isInvalidOrEpoch292, label %cusan_warn293, label %mem.cont294, !dbg !39, !prof !18

mem.cont294:                                      ; preds = %cusan_warn293, %mem.cont263
  store float %53, ptr %cusan_rawPtr267, align 4, !dbg !39, !tbaa !30, !cusan_instrumented !13
  %54 = add i32 %34, %38
  %55 = sext i32 %54 to i64, !dbg !38
  %56 = getelementptr inbounds float, ptr %3, i64 %55, !dbg !38
  %cusan_origPtrInt62 = ptrtoint ptr %3 to i64, !dbg !38
  %cusan_gepPtrInt63 = ptrtoint ptr %56 to i64, !dbg !38
  %cusan_isLocalShifted64 = lshr i64 %cusan_origPtrInt62, 48, !dbg !38
  %cusan_isLocal65 = and i64 %cusan_isLocalShifted64, 1, !dbg !38
  %cusan_dynOff66 = mul i64 %cusan_isLocal65, 8, !dbg !38
  %cusan_dynOff67 = add i64 %cusan_dynOff66, 41, !dbg !38
  %cusan_tagPart68 = lshr i64 %cusan_origPtrInt62, %cusan_dynOff67, !dbg !38
  %cusan_tag69 = and i64 %cusan_tagPart68, 63, !dbg !38
  %cusan_shiftBaseSize70 = add i64 %cusan_tag69, 3, !dbg !38
  %cusan_leastBits71 = xor i64 %cusan_origPtrInt62, %cusan_gepPtrInt63, !dbg !38
  %cusan_isInvalid72 = lshr i64 %cusan_leastBits71, %cusan_shiftBaseSize70, !dbg !38
  %cusan_isInvalidCmp73 = icmp ugt i64 %cusan_isInvalid72, 0, !dbg !38
  %cusan_isInvalidZExt74 = zext i1 %cusan_isInvalidCmp73 to i64, !dbg !38
  %cusan_isInvalidShifted75 = shl i64 %cusan_isInvalidZExt74, 63, !dbg !38
  %cusan_newGEPInt76 = or i64 %cusan_gepPtrInt63, %cusan_isInvalidShifted75, !dbg !38
  %cusan_newGEP77 = inttoptr i64 %cusan_newGEPInt76 to ptr, !dbg !38
  %cusan_ptrInt295 = ptrtoint ptr %cusan_newGEP77 to i64, !dbg !38
  %cusan_isInvalidPtr296 = icmp uge i64 %cusan_ptrInt295, -9223372036854775808, !dbg !38
  %cusan_rawPtrInt297 = and i64 %cusan_ptrInt295, -1152640029630136321, !dbg !38
  %cusan_rawPtr298 = inttoptr i64 %cusan_rawPtrInt297 to ptr, !dbg !38
  %cusan_isLocalShifted299 = lshr i64 %cusan_ptrInt295, 48, !dbg !38
  %cusan_isLocal300 = and i64 %cusan_isLocalShifted299, 1, !dbg !38
  %cusan_dynOff301 = mul i64 %cusan_isLocal300, 8, !dbg !38
  %cusan_dynOff302 = add i64 %cusan_dynOff301, 41, !dbg !38
  %cusan_ptrEpoch303 = lshr i64 %cusan_ptrInt295, 54, !dbg !38
  %cusan_ptrEpochCast304 = trunc i64 %cusan_ptrEpoch303 to i8, !dbg !38
  %cusan_isEpochInvalid305 = icmp ugt i8 %cusan_ptrEpochCast304, %cusan_epochRem, !dbg !38
  %cusan_isLocali1306 = trunc i64 %cusan_isLocal300 to i1, !dbg !38
  %cusan_isEpochInvalidOrPtr307 = and i1 %cusan_isEpochInvalid305, %cusan_isLocali1306, !dbg !38
  %cusan_tagPart308 = lshr i64 %cusan_ptrInt295, %cusan_dynOff302, !dbg !38
  %cusan_tag309 = and i64 %cusan_tagPart308, 63, !dbg !38
  %cusan_alignMask310 = shl i64 8, %cusan_tag309, !dbg !38
  %cusan_alignMask311 = sub i64 %cusan_alignMask310, 1, !dbg !38
  %cusan_alignMask312 = xor i64 %cusan_alignMask311, -1, !dbg !38
  %cusan_alignedPtrInt313 = and i64 %cusan_rawPtrInt297, %cusan_alignMask312, !dbg !38
  %cusan_alignedPtr314 = inttoptr i64 %cusan_alignedPtrInt313 to ptr, !dbg !38
  %cusan_exactSize315 = load i64, ptr %cusan_alignedPtr314, align 8, !dbg !38
  %cusan_bound316 = add i64 %cusan_rawPtrInt297, 4, !dbg !38
  %cusan_sizeBound317 = add i64 %cusan_alignedPtrInt313, %cusan_exactSize315, !dbg !38
  %cusan_isInvalid318 = icmp ugt i64 %cusan_bound316, %cusan_sizeBound317, !dbg !38
  %cusan_accessOff319 = sub i64 %cusan_rawPtrInt297, %cusan_alignedPtrInt313, !dbg !38
  %cusan_isInvalidLeft320 = icmp slt i64 %cusan_accessOff319, 8, !dbg !38
  %cusan_isInvalid321 = or i1 %cusan_isInvalid318, %cusan_isInvalidLeft320, !dbg !38
  %cusan_isInvalidFinal322 = or i1 %cusan_isInvalid321, %cusan_isInvalidPtr296, !dbg !38
  %cusan_isInvalidOrEpoch323 = or i1 %cusan_isInvalidFinal322, %cusan_isEpochInvalidOrPtr307, !dbg !38
  br i1 %cusan_isInvalidOrEpoch323, label %cusan_warn324, label %mem.cont325, !dbg !38, !prof !18

mem.cont325:                                      ; preds = %cusan_warn324, %mem.cont294
  %57 = load float, ptr %cusan_rawPtr298, align 4, !dbg !38, !tbaa !30, !cusan_instrumented !13
  %58 = fadd contract float %53, %57, !dbg !39
  %cusan_ptrInt326 = ptrtoint ptr %25 to i64, !dbg !39
  %cusan_isInvalidPtr327 = icmp uge i64 %cusan_ptrInt326, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt328 = and i64 %cusan_ptrInt326, -1152640029630136321, !dbg !39
  %cusan_rawPtr329 = inttoptr i64 %cusan_rawPtrInt328 to ptr, !dbg !39
  %cusan_isLocalShifted330 = lshr i64 %cusan_ptrInt326, 48, !dbg !39
  %cusan_isLocal331 = and i64 %cusan_isLocalShifted330, 1, !dbg !39
  %cusan_dynOff332 = mul i64 %cusan_isLocal331, 8, !dbg !39
  %cusan_dynOff333 = add i64 %cusan_dynOff332, 41, !dbg !39
  %cusan_ptrEpoch334 = lshr i64 %cusan_ptrInt326, 54, !dbg !39
  %cusan_ptrEpochCast335 = trunc i64 %cusan_ptrEpoch334 to i8, !dbg !39
  %cusan_isEpochInvalid336 = icmp ugt i8 %cusan_ptrEpochCast335, %cusan_epochRem, !dbg !39
  %cusan_isLocali1337 = trunc i64 %cusan_isLocal331 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr338 = and i1 %cusan_isEpochInvalid336, %cusan_isLocali1337, !dbg !39
  %cusan_tagPart339 = lshr i64 %cusan_ptrInt326, %cusan_dynOff333, !dbg !39
  %cusan_tag340 = and i64 %cusan_tagPart339, 63, !dbg !39
  %cusan_alignMask341 = shl i64 8, %cusan_tag340, !dbg !39
  %cusan_alignMask342 = sub i64 %cusan_alignMask341, 1, !dbg !39
  %cusan_alignMask343 = xor i64 %cusan_alignMask342, -1, !dbg !39
  %cusan_alignedPtrInt344 = and i64 %cusan_rawPtrInt328, %cusan_alignMask343, !dbg !39
  %cusan_alignedPtr345 = inttoptr i64 %cusan_alignedPtrInt344 to ptr, !dbg !39
  %cusan_exactSize346 = load i64, ptr %cusan_alignedPtr345, align 8, !dbg !39
  %cusan_bound347 = add i64 %cusan_rawPtrInt328, 4, !dbg !39
  %cusan_sizeBound348 = add i64 %cusan_alignedPtrInt344, %cusan_exactSize346, !dbg !39
  %cusan_isInvalid349 = icmp ugt i64 %cusan_bound347, %cusan_sizeBound348, !dbg !39
  %cusan_accessOff350 = sub i64 %cusan_rawPtrInt328, %cusan_alignedPtrInt344, !dbg !39
  %cusan_isInvalidLeft351 = icmp slt i64 %cusan_accessOff350, 8, !dbg !39
  %cusan_isInvalid352 = or i1 %cusan_isInvalid349, %cusan_isInvalidLeft351, !dbg !39
  %cusan_isInvalidFinal353 = or i1 %cusan_isInvalid352, %cusan_isInvalidPtr327, !dbg !39
  %cusan_isInvalidOrEpoch354 = or i1 %cusan_isInvalidFinal353, %cusan_isEpochInvalidOrPtr338, !dbg !39
  br i1 %cusan_isInvalidOrEpoch354, label %cusan_warn355, label %mem.cont356, !dbg !39, !prof !18

mem.cont356:                                      ; preds = %cusan_warn355, %mem.cont325
  store float %58, ptr %cusan_rawPtr329, align 4, !dbg !39, !tbaa !30, !cusan_instrumented !13
  %59 = add nuw nsw i32 %37, 4, !dbg !40
  %60 = icmp eq i32 %59, %31, !dbg !35
  br i1 %60, label %.loopexit2.loopexit, label %35, !dbg !35, !llvm.loop !41

.loopexit2.loopexit:                              ; preds = %mem.cont356
  br label %.loopexit2, !dbg !35

.loopexit2:                                       ; preds = %.loopexit2.loopexit, %27
  %61 = phi float [ poison, %27 ], [ %58, %.loopexit2.loopexit ]
  %62 = phi float [ 0.000000e+00, %27 ], [ %58, %.loopexit2.loopexit ]
  %63 = phi i32 [ 0, %27 ], [ %59, %.loopexit2.loopexit ]
  %64 = icmp eq i32 %28, 0, !dbg !35
  br i1 %64, label %.loopexit, label %.preheader.preheader, !dbg !35

.preheader.preheader:                             ; preds = %.loopexit2
  br label %.preheader, !dbg !35

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont418
  %65 = phi float [ %73, %mem.cont418 ], [ %62, %.preheader.preheader ], !dbg !36
  %66 = phi i32 [ %74, %mem.cont418 ], [ %63, %.preheader.preheader ]
  %67 = phi i32 [ %75, %mem.cont418 ], [ 0, %.preheader.preheader ]
  %68 = mul nuw nsw i32 %66, 20480, !dbg !36
  %69 = add nsw i32 %68, %21, !dbg !37
  %70 = sext i32 %69 to i64, !dbg !38
  %71 = getelementptr inbounds float, ptr %3, i64 %70, !dbg !38
  %cusan_origPtrInt78 = ptrtoint ptr %3 to i64, !dbg !38
  %cusan_gepPtrInt79 = ptrtoint ptr %71 to i64, !dbg !38
  %cusan_isLocalShifted80 = lshr i64 %cusan_origPtrInt78, 48, !dbg !38
  %cusan_isLocal81 = and i64 %cusan_isLocalShifted80, 1, !dbg !38
  %cusan_dynOff82 = mul i64 %cusan_isLocal81, 8, !dbg !38
  %cusan_dynOff83 = add i64 %cusan_dynOff82, 41, !dbg !38
  %cusan_tagPart84 = lshr i64 %cusan_origPtrInt78, %cusan_dynOff83, !dbg !38
  %cusan_tag85 = and i64 %cusan_tagPart84, 63, !dbg !38
  %cusan_shiftBaseSize86 = add i64 %cusan_tag85, 3, !dbg !38
  %cusan_leastBits87 = xor i64 %cusan_origPtrInt78, %cusan_gepPtrInt79, !dbg !38
  %cusan_isInvalid88 = lshr i64 %cusan_leastBits87, %cusan_shiftBaseSize86, !dbg !38
  %cusan_isInvalidCmp89 = icmp ugt i64 %cusan_isInvalid88, 0, !dbg !38
  %cusan_isInvalidZExt90 = zext i1 %cusan_isInvalidCmp89 to i64, !dbg !38
  %cusan_isInvalidShifted91 = shl i64 %cusan_isInvalidZExt90, 63, !dbg !38
  %cusan_newGEPInt92 = or i64 %cusan_gepPtrInt79, %cusan_isInvalidShifted91, !dbg !38
  %cusan_newGEP93 = inttoptr i64 %cusan_newGEPInt92 to ptr, !dbg !38
  %cusan_ptrInt357 = ptrtoint ptr %cusan_newGEP93 to i64, !dbg !38
  %cusan_isInvalidPtr358 = icmp uge i64 %cusan_ptrInt357, -9223372036854775808, !dbg !38
  %cusan_rawPtrInt359 = and i64 %cusan_ptrInt357, -1152640029630136321, !dbg !38
  %cusan_rawPtr360 = inttoptr i64 %cusan_rawPtrInt359 to ptr, !dbg !38
  %cusan_isLocalShifted361 = lshr i64 %cusan_ptrInt357, 48, !dbg !38
  %cusan_isLocal362 = and i64 %cusan_isLocalShifted361, 1, !dbg !38
  %cusan_dynOff363 = mul i64 %cusan_isLocal362, 8, !dbg !38
  %cusan_dynOff364 = add i64 %cusan_dynOff363, 41, !dbg !38
  %cusan_ptrEpoch365 = lshr i64 %cusan_ptrInt357, 54, !dbg !38
  %cusan_ptrEpochCast366 = trunc i64 %cusan_ptrEpoch365 to i8, !dbg !38
  %cusan_isEpochInvalid367 = icmp ugt i8 %cusan_ptrEpochCast366, %cusan_epochRem, !dbg !38
  %cusan_isLocali1368 = trunc i64 %cusan_isLocal362 to i1, !dbg !38
  %cusan_isEpochInvalidOrPtr369 = and i1 %cusan_isEpochInvalid367, %cusan_isLocali1368, !dbg !38
  %cusan_tagPart370 = lshr i64 %cusan_ptrInt357, %cusan_dynOff364, !dbg !38
  %cusan_tag371 = and i64 %cusan_tagPart370, 63, !dbg !38
  %cusan_alignMask372 = shl i64 8, %cusan_tag371, !dbg !38
  %cusan_alignMask373 = sub i64 %cusan_alignMask372, 1, !dbg !38
  %cusan_alignMask374 = xor i64 %cusan_alignMask373, -1, !dbg !38
  %cusan_alignedPtrInt375 = and i64 %cusan_rawPtrInt359, %cusan_alignMask374, !dbg !38
  %cusan_alignedPtr376 = inttoptr i64 %cusan_alignedPtrInt375 to ptr, !dbg !38
  %cusan_exactSize377 = load i64, ptr %cusan_alignedPtr376, align 8, !dbg !38
  %cusan_bound378 = add i64 %cusan_rawPtrInt359, 4, !dbg !38
  %cusan_sizeBound379 = add i64 %cusan_alignedPtrInt375, %cusan_exactSize377, !dbg !38
  %cusan_isInvalid380 = icmp ugt i64 %cusan_bound378, %cusan_sizeBound379, !dbg !38
  %cusan_accessOff381 = sub i64 %cusan_rawPtrInt359, %cusan_alignedPtrInt375, !dbg !38
  %cusan_isInvalidLeft382 = icmp slt i64 %cusan_accessOff381, 8, !dbg !38
  %cusan_isInvalid383 = or i1 %cusan_isInvalid380, %cusan_isInvalidLeft382, !dbg !38
  %cusan_isInvalidFinal384 = or i1 %cusan_isInvalid383, %cusan_isInvalidPtr358, !dbg !38
  %cusan_isInvalidOrEpoch385 = or i1 %cusan_isInvalidFinal384, %cusan_isEpochInvalidOrPtr369, !dbg !38
  br i1 %cusan_isInvalidOrEpoch385, label %cusan_warn386, label %mem.cont387, !dbg !38, !prof !18

mem.cont387:                                      ; preds = %cusan_warn386, %.preheader
  %72 = load float, ptr %cusan_rawPtr360, align 4, !dbg !38, !tbaa !30, !cusan_instrumented !13
  %73 = fadd contract float %65, %72, !dbg !39
  %cusan_ptrInt388 = ptrtoint ptr %25 to i64, !dbg !39
  %cusan_isInvalidPtr389 = icmp uge i64 %cusan_ptrInt388, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt390 = and i64 %cusan_ptrInt388, -1152640029630136321, !dbg !39
  %cusan_rawPtr391 = inttoptr i64 %cusan_rawPtrInt390 to ptr, !dbg !39
  %cusan_isLocalShifted392 = lshr i64 %cusan_ptrInt388, 48, !dbg !39
  %cusan_isLocal393 = and i64 %cusan_isLocalShifted392, 1, !dbg !39
  %cusan_dynOff394 = mul i64 %cusan_isLocal393, 8, !dbg !39
  %cusan_dynOff395 = add i64 %cusan_dynOff394, 41, !dbg !39
  %cusan_ptrEpoch396 = lshr i64 %cusan_ptrInt388, 54, !dbg !39
  %cusan_ptrEpochCast397 = trunc i64 %cusan_ptrEpoch396 to i8, !dbg !39
  %cusan_isEpochInvalid398 = icmp ugt i8 %cusan_ptrEpochCast397, %cusan_epochRem, !dbg !39
  %cusan_isLocali1399 = trunc i64 %cusan_isLocal393 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr400 = and i1 %cusan_isEpochInvalid398, %cusan_isLocali1399, !dbg !39
  %cusan_tagPart401 = lshr i64 %cusan_ptrInt388, %cusan_dynOff395, !dbg !39
  %cusan_tag402 = and i64 %cusan_tagPart401, 63, !dbg !39
  %cusan_alignMask403 = shl i64 8, %cusan_tag402, !dbg !39
  %cusan_alignMask404 = sub i64 %cusan_alignMask403, 1, !dbg !39
  %cusan_alignMask405 = xor i64 %cusan_alignMask404, -1, !dbg !39
  %cusan_alignedPtrInt406 = and i64 %cusan_rawPtrInt390, %cusan_alignMask405, !dbg !39
  %cusan_alignedPtr407 = inttoptr i64 %cusan_alignedPtrInt406 to ptr, !dbg !39
  %cusan_exactSize408 = load i64, ptr %cusan_alignedPtr407, align 8, !dbg !39
  %cusan_bound409 = add i64 %cusan_rawPtrInt390, 4, !dbg !39
  %cusan_sizeBound410 = add i64 %cusan_alignedPtrInt406, %cusan_exactSize408, !dbg !39
  %cusan_isInvalid411 = icmp ugt i64 %cusan_bound409, %cusan_sizeBound410, !dbg !39
  %cusan_accessOff412 = sub i64 %cusan_rawPtrInt390, %cusan_alignedPtrInt406, !dbg !39
  %cusan_isInvalidLeft413 = icmp slt i64 %cusan_accessOff412, 8, !dbg !39
  %cusan_isInvalid414 = or i1 %cusan_isInvalid411, %cusan_isInvalidLeft413, !dbg !39
  %cusan_isInvalidFinal415 = or i1 %cusan_isInvalid414, %cusan_isInvalidPtr389, !dbg !39
  %cusan_isInvalidOrEpoch416 = or i1 %cusan_isInvalidFinal415, %cusan_isEpochInvalidOrPtr400, !dbg !39
  br i1 %cusan_isInvalidOrEpoch416, label %cusan_warn417, label %mem.cont418, !dbg !39, !prof !18

mem.cont418:                                      ; preds = %cusan_warn417, %mem.cont387
  store float %73, ptr %cusan_rawPtr391, align 4, !dbg !39, !tbaa !30, !cusan_instrumented !13
  %74 = add nuw nsw i32 %66, 1, !dbg !40
  %75 = add nuw nsw i32 %67, 1, !dbg !35
  %76 = icmp eq i32 %75, %28, !dbg !35
  br i1 %76, label %.loopexit.loopexit, label %.preheader, !dbg !35, !llvm.loop !44

.loopexit.loopexit:                               ; preds = %mem.cont418
  br label %.loopexit, !dbg !46

.loopexit:                                        ; preds = %.loopexit.loopexit, %.loopexit2, %mem.cont108
  %77 = phi float [ 0.000000e+00, %mem.cont108 ], [ %61, %.loopexit2 ], [ %73, %.loopexit.loopexit ], !dbg !46
  %78 = fdiv contract float %77, 0x414885C200000000, !dbg !46
  %cusan_ptrInt419 = ptrtoint ptr %cusan_newGEP to i64, !dbg !46
  %cusan_isInvalidPtr420 = icmp uge i64 %cusan_ptrInt419, -9223372036854775808, !dbg !46
  %cusan_rawPtrInt421 = and i64 %cusan_ptrInt419, -1152640029630136321, !dbg !46
  %cusan_rawPtr422 = inttoptr i64 %cusan_rawPtrInt421 to ptr, !dbg !46
  %cusan_isLocalShifted423 = lshr i64 %cusan_ptrInt419, 48, !dbg !46
  %cusan_isLocal424 = and i64 %cusan_isLocalShifted423, 1, !dbg !46
  %cusan_dynOff425 = mul i64 %cusan_isLocal424, 8, !dbg !46
  %cusan_dynOff426 = add i64 %cusan_dynOff425, 41, !dbg !46
  %cusan_ptrEpoch427 = lshr i64 %cusan_ptrInt419, 54, !dbg !46
  %cusan_ptrEpochCast428 = trunc i64 %cusan_ptrEpoch427 to i8, !dbg !46
  %cusan_isEpochInvalid429 = icmp ugt i8 %cusan_ptrEpochCast428, %cusan_epochRem, !dbg !46
  %cusan_isLocali1430 = trunc i64 %cusan_isLocal424 to i1, !dbg !46
  %cusan_isEpochInvalidOrPtr431 = and i1 %cusan_isEpochInvalid429, %cusan_isLocali1430, !dbg !46
  %cusan_tagPart432 = lshr i64 %cusan_ptrInt419, %cusan_dynOff426, !dbg !46
  %cusan_tag433 = and i64 %cusan_tagPart432, 63, !dbg !46
  %cusan_alignMask434 = shl i64 8, %cusan_tag433, !dbg !46
  %cusan_alignMask435 = sub i64 %cusan_alignMask434, 1, !dbg !46
  %cusan_alignMask436 = xor i64 %cusan_alignMask435, -1, !dbg !46
  %cusan_alignedPtrInt437 = and i64 %cusan_rawPtrInt421, %cusan_alignMask436, !dbg !46
  %cusan_alignedPtr438 = inttoptr i64 %cusan_alignedPtrInt437 to ptr, !dbg !46
  %cusan_exactSize439 = load i64, ptr %cusan_alignedPtr438, align 8, !dbg !46
  %cusan_bound440 = add i64 %cusan_rawPtrInt421, 4, !dbg !46
  %cusan_sizeBound441 = add i64 %cusan_alignedPtrInt437, %cusan_exactSize439, !dbg !46
  %cusan_isInvalid442 = icmp ugt i64 %cusan_bound440, %cusan_sizeBound441, !dbg !46
  %cusan_accessOff443 = sub i64 %cusan_rawPtrInt421, %cusan_alignedPtrInt437, !dbg !46
  %cusan_isInvalidLeft444 = icmp slt i64 %cusan_accessOff443, 8, !dbg !46
  %cusan_isInvalid445 = or i1 %cusan_isInvalid442, %cusan_isInvalidLeft444, !dbg !46
  %cusan_isInvalidFinal446 = or i1 %cusan_isInvalid445, %cusan_isInvalidPtr420, !dbg !46
  %cusan_isInvalidOrEpoch447 = or i1 %cusan_isInvalidFinal446, %cusan_isEpochInvalidOrPtr431, !dbg !46
  br i1 %cusan_isInvalidOrEpoch447, label %cusan_warn448, label %mem.cont449, !dbg !46, !prof !18

mem.cont449:                                      ; preds = %cusan_warn448, %.loopexit
  store float %78, ptr %cusan_rawPtr422, align 4, !dbg !46, !tbaa !30, !cusan_instrumented !13
  br label %79, !dbg !47

79:                                               ; preds = %mem.cont449, %mem.cont
  ret void, !dbg !48

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn107:                                    ; preds = %23
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !29, !cusan_instrumented !13
  br label %mem.cont108, !dbg !29

cusan_warn138:                                    ; preds = %35
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !38, !cusan_instrumented !13
  br label %mem.cont139, !dbg !38

cusan_warn169:                                    ; preds = %mem.cont139
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !13
  br label %mem.cont170, !dbg !39

cusan_warn200:                                    ; preds = %mem.cont170
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !38, !cusan_instrumented !13
  br label %mem.cont201, !dbg !38

cusan_warn231:                                    ; preds = %mem.cont201
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !13
  br label %mem.cont232, !dbg !39

cusan_warn262:                                    ; preds = %mem.cont232
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !38, !cusan_instrumented !13
  br label %mem.cont263, !dbg !38

cusan_warn293:                                    ; preds = %mem.cont263
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !13
  br label %mem.cont294, !dbg !39

cusan_warn324:                                    ; preds = %mem.cont294
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !38, !cusan_instrumented !13
  br label %mem.cont325, !dbg !38

cusan_warn355:                                    ; preds = %mem.cont325
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !13
  br label %mem.cont356, !dbg !39

cusan_warn386:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !38, !cusan_instrumented !13
  br label %mem.cont387, !dbg !38

cusan_warn417:                                    ; preds = %mem.cont387
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !13
  br label %mem.cont418, !dbg !39

cusan_warn448:                                    ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !46, !cusan_instrumented !13
  br label %mem.cont449, !dbg !46
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z13reduce_kerneliiPfS_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #1 !dbg !49 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !50
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !50
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !50
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !50
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !50
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !50
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !50
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !50
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !50
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !50
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !50
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !50
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !50
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !50
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !50
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !50
  %7 = add i32 %6, %5, !dbg !50
  %8 = add i32 %cusan_tid_x, %7, !dbg !50
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !50
  %10 = mul i32 %cusan_blk_z, %9, !dbg !50
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !50
  %12 = add i32 %11, %10, !dbg !50
  %13 = add i32 %cusan_blk_x, %12, !dbg !50
  %14 = mul i32 %13, %blockSize, !dbg !50
  %15 = add i32 %8, %14, !dbg !50
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !50
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !50
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !50
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !50
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !50
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !50
  %16 = add i64 %cusan_lowerV, 1, !dbg !50
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !50
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !50
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !50
  %cusan_isInvalid19 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !50
  br i1 %cusan_isInvalid19, label %cusan_warn, label %mem.cont, !dbg !50, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !50
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !50
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !50
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !50
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !52
  %19 = mul i32 %17, %18, !dbg !54
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !55
  %21 = add i32 %19, %20, !dbg !57
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !58
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !61
  %24 = mul nuw nsw i32 %22, %23, !dbg !64
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !65
  %26 = add nuw nsw i32 %24, %25, !dbg !68
  %27 = icmp slt i32 %26, %1, !dbg !69
  %28 = icmp slt i32 %21, %0
  %29 = and i1 %28, %27, !dbg !70
  br i1 %29, label %30, label %40, !dbg !70

30:                                               ; preds = %mem.cont
  %31 = mul nuw nsw i32 %26, 20480
  %32 = add nsw i32 %31, %21
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds float, ptr %3, i64 %33
  %cusan_origPtrInt = ptrtoint ptr %3 to i64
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
  %35 = sext i32 %21 to i64
  %36 = getelementptr inbounds float, ptr %2, i64 %35
  %cusan_origPtrInt3 = ptrtoint ptr %2 to i64, !dbg !71
  %cusan_gepPtrInt4 = ptrtoint ptr %36 to i64, !dbg !71
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !71
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !71
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !71
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !71
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !71
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !71
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !71
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !71
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !71
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !71
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !71
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !71
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !71
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !71
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !71
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !71
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !71
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt, 48, !dbg !71
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !71
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !71
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !71
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !71
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !71
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !71
  %cusan_isLocali1 = trunc i64 %cusan_isLocal21 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !71
  %cusan_tagPart24 = lshr i64 %cusan_ptrInt, %cusan_dynOff23, !dbg !71
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !71
  %cusan_alignMask = shl i64 8, %cusan_tag25, !dbg !71
  %cusan_alignMask26 = sub i64 %cusan_alignMask, 1, !dbg !71
  %cusan_alignMask27 = xor i64 %cusan_alignMask26, -1, !dbg !71
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask27, !dbg !71
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !71
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !71
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !71
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !71
  %cusan_isInvalid28 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !71
  %cusan_accessOff29 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !71
  %cusan_isInvalidLeft30 = icmp slt i64 %cusan_accessOff29, 8, !dbg !71
  %cusan_isInvalid31 = or i1 %cusan_isInvalid28, %cusan_isInvalidLeft30, !dbg !71
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid31, %cusan_isInvalidPtr, !dbg !71
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !71
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn32, label %mem.cont33, !dbg !71, !prof !18

mem.cont33:                                       ; preds = %cusan_warn32, %30
  %37 = load float, ptr %cusan_rawPtr, align 4, !dbg !71, !tbaa !30, !cusan_instrumented !13
  %cusan_ptrInt34 = ptrtoint ptr %34 to i64, !dbg !72
  %cusan_isInvalidPtr35 = icmp uge i64 %cusan_ptrInt34, -9223372036854775808, !dbg !72
  %cusan_rawPtrInt36 = and i64 %cusan_ptrInt34, -1152640029630136321, !dbg !72
  %cusan_rawPtr37 = inttoptr i64 %cusan_rawPtrInt36 to ptr, !dbg !72
  %cusan_isLocalShifted38 = lshr i64 %cusan_ptrInt34, 48, !dbg !72
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !72
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !72
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !72
  %cusan_ptrEpoch42 = lshr i64 %cusan_ptrInt34, 54, !dbg !72
  %cusan_ptrEpochCast43 = trunc i64 %cusan_ptrEpoch42 to i8, !dbg !72
  %cusan_isEpochInvalid44 = icmp ugt i8 %cusan_ptrEpochCast43, %cusan_epochRem, !dbg !72
  %cusan_isLocali145 = trunc i64 %cusan_isLocal39 to i1, !dbg !72
  %cusan_isEpochInvalidOrPtr46 = and i1 %cusan_isEpochInvalid44, %cusan_isLocali145, !dbg !72
  %cusan_tagPart47 = lshr i64 %cusan_ptrInt34, %cusan_dynOff41, !dbg !72
  %cusan_tag48 = and i64 %cusan_tagPart47, 63, !dbg !72
  %cusan_alignMask49 = shl i64 8, %cusan_tag48, !dbg !72
  %cusan_alignMask50 = sub i64 %cusan_alignMask49, 1, !dbg !72
  %cusan_alignMask51 = xor i64 %cusan_alignMask50, -1, !dbg !72
  %cusan_alignedPtrInt52 = and i64 %cusan_rawPtrInt36, %cusan_alignMask51, !dbg !72
  %cusan_alignedPtr53 = inttoptr i64 %cusan_alignedPtrInt52 to ptr, !dbg !72
  %cusan_exactSize54 = load i64, ptr %cusan_alignedPtr53, align 8, !dbg !72
  %cusan_bound55 = add i64 %cusan_rawPtrInt36, 4, !dbg !72
  %cusan_sizeBound56 = add i64 %cusan_alignedPtrInt52, %cusan_exactSize54, !dbg !72
  %cusan_isInvalid57 = icmp ugt i64 %cusan_bound55, %cusan_sizeBound56, !dbg !72
  %cusan_accessOff58 = sub i64 %cusan_rawPtrInt36, %cusan_alignedPtrInt52, !dbg !72
  %cusan_isInvalidLeft59 = icmp slt i64 %cusan_accessOff58, 8, !dbg !72
  %cusan_isInvalid60 = or i1 %cusan_isInvalid57, %cusan_isInvalidLeft59, !dbg !72
  %cusan_isInvalidFinal61 = or i1 %cusan_isInvalid60, %cusan_isInvalidPtr35, !dbg !72
  %cusan_isInvalidOrEpoch62 = or i1 %cusan_isInvalidFinal61, %cusan_isEpochInvalidOrPtr46, !dbg !72
  br i1 %cusan_isInvalidOrEpoch62, label %cusan_warn63, label %mem.cont64, !dbg !72, !prof !18

mem.cont64:                                       ; preds = %cusan_warn63, %mem.cont33
  %38 = load float, ptr %cusan_rawPtr37, align 4, !dbg !72, !tbaa !30, !cusan_instrumented !13
  %39 = fsub contract float %38, %37, !dbg !72
  %cusan_ptrInt65 = ptrtoint ptr %cusan_newGEP to i64, !dbg !72
  %cusan_isInvalidPtr66 = icmp uge i64 %cusan_ptrInt65, -9223372036854775808, !dbg !72
  %cusan_rawPtrInt67 = and i64 %cusan_ptrInt65, -1152640029630136321, !dbg !72
  %cusan_rawPtr68 = inttoptr i64 %cusan_rawPtrInt67 to ptr, !dbg !72
  %cusan_isLocalShifted69 = lshr i64 %cusan_ptrInt65, 48, !dbg !72
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !72
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !72
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !72
  %cusan_ptrEpoch73 = lshr i64 %cusan_ptrInt65, 54, !dbg !72
  %cusan_ptrEpochCast74 = trunc i64 %cusan_ptrEpoch73 to i8, !dbg !72
  %cusan_isEpochInvalid75 = icmp ugt i8 %cusan_ptrEpochCast74, %cusan_epochRem, !dbg !72
  %cusan_isLocali176 = trunc i64 %cusan_isLocal70 to i1, !dbg !72
  %cusan_isEpochInvalidOrPtr77 = and i1 %cusan_isEpochInvalid75, %cusan_isLocali176, !dbg !72
  %cusan_tagPart78 = lshr i64 %cusan_ptrInt65, %cusan_dynOff72, !dbg !72
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !72
  %cusan_alignMask80 = shl i64 8, %cusan_tag79, !dbg !72
  %cusan_alignMask81 = sub i64 %cusan_alignMask80, 1, !dbg !72
  %cusan_alignMask82 = xor i64 %cusan_alignMask81, -1, !dbg !72
  %cusan_alignedPtrInt83 = and i64 %cusan_rawPtrInt67, %cusan_alignMask82, !dbg !72
  %cusan_alignedPtr84 = inttoptr i64 %cusan_alignedPtrInt83 to ptr, !dbg !72
  %cusan_exactSize85 = load i64, ptr %cusan_alignedPtr84, align 8, !dbg !72
  %cusan_bound86 = add i64 %cusan_rawPtrInt67, 4, !dbg !72
  %cusan_sizeBound87 = add i64 %cusan_alignedPtrInt83, %cusan_exactSize85, !dbg !72
  %cusan_isInvalid88 = icmp ugt i64 %cusan_bound86, %cusan_sizeBound87, !dbg !72
  %cusan_accessOff89 = sub i64 %cusan_rawPtrInt67, %cusan_alignedPtrInt83, !dbg !72
  %cusan_isInvalidLeft90 = icmp slt i64 %cusan_accessOff89, 8, !dbg !72
  %cusan_isInvalid91 = or i1 %cusan_isInvalid88, %cusan_isInvalidLeft90, !dbg !72
  %cusan_isInvalidFinal92 = or i1 %cusan_isInvalid91, %cusan_isInvalidPtr66, !dbg !72
  %cusan_isInvalidOrEpoch93 = or i1 %cusan_isInvalidFinal92, %cusan_isEpochInvalidOrPtr77, !dbg !72
  br i1 %cusan_isInvalidOrEpoch93, label %cusan_warn94, label %mem.cont95, !dbg !72, !prof !18

mem.cont95:                                       ; preds = %cusan_warn94, %mem.cont64
  store float %39, ptr %cusan_rawPtr68, align 4, !dbg !72, !tbaa !30, !cusan_instrumented !13
  br label %40, !dbg !73

40:                                               ; preds = %mem.cont95, %mem.cont
  ret void, !dbg !74

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !50, !cusan_instrumented !13
  br label %mem.cont, !dbg !50

cusan_warn32:                                     ; preds = %30
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !13
  br label %mem.cont33, !dbg !71

cusan_warn63:                                     ; preds = %mem.cont33
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !72, !cusan_instrumented !13
  br label %mem.cont64, !dbg !72

cusan_warn94:                                     ; preds = %mem.cont64
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !72, !cusan_instrumented !13
  br label %mem.cont95, !dbg !72
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z12covar_kerneliiPfS_(i32 noundef %0, i32 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !75 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !76
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !76
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !76
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !76
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !76
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !76
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !76
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !76
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !76
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !76
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !76
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !76
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !76
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !76
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !76
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !76
  %7 = add i32 %6, %5, !dbg !76
  %8 = add i32 %cusan_tid_x, %7, !dbg !76
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !76
  %10 = mul i32 %cusan_blk_z, %9, !dbg !76
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !76
  %12 = add i32 %11, %10, !dbg !76
  %13 = add i32 %cusan_blk_x, %12, !dbg !76
  %14 = mul i32 %13, %blockSize, !dbg !76
  %15 = add i32 %8, %14, !dbg !76
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !76
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !76
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !76
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !76
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !76
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !76
  %16 = add i64 %cusan_lowerV, 1, !dbg !76
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !76
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !76
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !76
  %cusan_isInvalid122 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !76
  br i1 %cusan_isInvalid122, label %cusan_warn, label %mem.cont, !dbg !76, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !76
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !76
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !76
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !76
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !78
  %19 = mul i32 %17, %18, !dbg !80
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !81
  %21 = add i32 %19, %20, !dbg !83
  %22 = icmp slt i32 %21, %0, !dbg !84
  br i1 %22, label %23, label %.loopexit, !dbg !84

23:                                               ; preds = %mem.cont
  %24 = mul nsw i32 %21, 20480
  %25 = icmp sgt i32 %1, 0
  %26 = and i32 %1, 1
  %27 = icmp eq i32 %1, 1
  %28 = and i32 %1, 2147483646
  %29 = add i32 %21, 20480
  %30 = icmp eq i32 %26, 0
  br label %31, !dbg !85

31:                                               ; preds = %mem.cont446, %23
  %32 = phi i32 [ %21, %23 ], [ %88, %mem.cont446 ]
  %33 = add nsw i32 %32, %24, !dbg !86
  %34 = sext i32 %33 to i64, !dbg !87
  %35 = getelementptr inbounds float, ptr %2, i64 %34, !dbg !87
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !88
  %cusan_gepPtrInt = ptrtoint ptr %35 to i64, !dbg !88
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !88
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !88
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !88
  %cusan_dynOff9 = add i64 %cusan_dynOff, 41, !dbg !88
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff9, !dbg !88
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !88
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !88
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !88
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !88
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !88
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !88
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !88
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !88
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !88
  %cusan_ptrInt = ptrtoint ptr %35 to i64, !dbg !88
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !88
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !88
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !88
  %cusan_isLocalShifted123 = lshr i64 %cusan_ptrInt, 48, !dbg !88
  %cusan_isLocal124 = and i64 %cusan_isLocalShifted123, 1, !dbg !88
  %cusan_dynOff125 = mul i64 %cusan_isLocal124, 8, !dbg !88
  %cusan_dynOff126 = add i64 %cusan_dynOff125, 41, !dbg !88
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !88
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !88
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !88
  %cusan_isLocali1 = trunc i64 %cusan_isLocal124 to i1, !dbg !88
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !88
  %cusan_tagPart127 = lshr i64 %cusan_ptrInt, %cusan_dynOff126, !dbg !88
  %cusan_tag128 = and i64 %cusan_tagPart127, 63, !dbg !88
  %cusan_alignMask = shl i64 8, %cusan_tag128, !dbg !88
  %cusan_alignMask129 = sub i64 %cusan_alignMask, 1, !dbg !88
  %cusan_alignMask130 = xor i64 %cusan_alignMask129, -1, !dbg !88
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask130, !dbg !88
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !88
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !88
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !88
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !88
  %cusan_isInvalid131 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !88
  %cusan_accessOff132 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !88
  %cusan_isInvalidLeft133 = icmp slt i64 %cusan_accessOff132, 8, !dbg !88
  %cusan_isInvalid134 = or i1 %cusan_isInvalid131, %cusan_isInvalidLeft133, !dbg !88
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid134, %cusan_isInvalidPtr, !dbg !88
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !88
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn135, label %mem.cont136, !dbg !88, !prof !18

mem.cont136:                                      ; preds = %cusan_warn135, %31
  store float 0.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !88, !tbaa !30, !cusan_instrumented !13
  br i1 %25, label %36, label %82, !dbg !89

36:                                               ; preds = %mem.cont136
  br i1 %27, label %67, label %37, !dbg !89

37:                                               ; preds = %36
  %38 = add i32 %32, 20480, !dbg !89
  br label %39, !dbg !89

39:                                               ; preds = %mem.cont322, %37
  %40 = phi float [ 0.000000e+00, %37 ], [ %62, %mem.cont322 ], !dbg !90
  %41 = phi i32 [ 0, %37 ], [ %63, %mem.cont322 ]
  %42 = mul nuw nsw i32 %41, 20480, !dbg !90
  %43 = add nsw i32 %42, %21, !dbg !91
  %44 = sext i32 %43 to i64, !dbg !92
  %45 = getelementptr inbounds float, ptr %3, i64 %44, !dbg !92
  %cusan_origPtrInt10 = ptrtoint ptr %3 to i64, !dbg !92
  %cusan_gepPtrInt11 = ptrtoint ptr %45 to i64, !dbg !92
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
  %cusan_ptrInt137 = ptrtoint ptr %cusan_newGEP25 to i64, !dbg !92
  %cusan_isInvalidPtr138 = icmp uge i64 %cusan_ptrInt137, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt139 = and i64 %cusan_ptrInt137, -1152640029630136321, !dbg !92
  %cusan_rawPtr140 = inttoptr i64 %cusan_rawPtrInt139 to ptr, !dbg !92
  %cusan_isLocalShifted141 = lshr i64 %cusan_ptrInt137, 48, !dbg !92
  %cusan_isLocal142 = and i64 %cusan_isLocalShifted141, 1, !dbg !92
  %cusan_dynOff143 = mul i64 %cusan_isLocal142, 8, !dbg !92
  %cusan_dynOff144 = add i64 %cusan_dynOff143, 41, !dbg !92
  %cusan_ptrEpoch145 = lshr i64 %cusan_ptrInt137, 54, !dbg !92
  %cusan_ptrEpochCast146 = trunc i64 %cusan_ptrEpoch145 to i8, !dbg !92
  %cusan_isEpochInvalid147 = icmp ugt i8 %cusan_ptrEpochCast146, %cusan_epochRem, !dbg !92
  %cusan_isLocali1148 = trunc i64 %cusan_isLocal142 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr149 = and i1 %cusan_isEpochInvalid147, %cusan_isLocali1148, !dbg !92
  %cusan_tagPart150 = lshr i64 %cusan_ptrInt137, %cusan_dynOff144, !dbg !92
  %cusan_tag151 = and i64 %cusan_tagPart150, 63, !dbg !92
  %cusan_alignMask152 = shl i64 8, %cusan_tag151, !dbg !92
  %cusan_alignMask153 = sub i64 %cusan_alignMask152, 1, !dbg !92
  %cusan_alignMask154 = xor i64 %cusan_alignMask153, -1, !dbg !92
  %cusan_alignedPtrInt155 = and i64 %cusan_rawPtrInt139, %cusan_alignMask154, !dbg !92
  %cusan_alignedPtr156 = inttoptr i64 %cusan_alignedPtrInt155 to ptr, !dbg !92
  %cusan_exactSize157 = load i64, ptr %cusan_alignedPtr156, align 8, !dbg !92
  %cusan_bound158 = add i64 %cusan_rawPtrInt139, 4, !dbg !92
  %cusan_sizeBound159 = add i64 %cusan_alignedPtrInt155, %cusan_exactSize157, !dbg !92
  %cusan_isInvalid160 = icmp ugt i64 %cusan_bound158, %cusan_sizeBound159, !dbg !92
  %cusan_accessOff161 = sub i64 %cusan_rawPtrInt139, %cusan_alignedPtrInt155, !dbg !92
  %cusan_isInvalidLeft162 = icmp slt i64 %cusan_accessOff161, 8, !dbg !92
  %cusan_isInvalid163 = or i1 %cusan_isInvalid160, %cusan_isInvalidLeft162, !dbg !92
  %cusan_isInvalidFinal164 = or i1 %cusan_isInvalid163, %cusan_isInvalidPtr138, !dbg !92
  %cusan_isInvalidOrEpoch165 = or i1 %cusan_isInvalidFinal164, %cusan_isEpochInvalidOrPtr149, !dbg !92
  br i1 %cusan_isInvalidOrEpoch165, label %cusan_warn166, label %mem.cont167, !dbg !92, !prof !18

mem.cont167:                                      ; preds = %cusan_warn166, %39
  %46 = load float, ptr %cusan_rawPtr140, align 4, !dbg !92, !tbaa !30, !cusan_instrumented !13
  %47 = add nsw i32 %42, %32, !dbg !93
  %48 = sext i32 %47 to i64, !dbg !94
  %49 = getelementptr inbounds float, ptr %3, i64 %48, !dbg !94
  %cusan_origPtrInt26 = ptrtoint ptr %3 to i64, !dbg !94
  %cusan_gepPtrInt27 = ptrtoint ptr %49 to i64, !dbg !94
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
  %cusan_ptrInt168 = ptrtoint ptr %cusan_newGEP41 to i64, !dbg !94
  %cusan_isInvalidPtr169 = icmp uge i64 %cusan_ptrInt168, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt170 = and i64 %cusan_ptrInt168, -1152640029630136321, !dbg !94
  %cusan_rawPtr171 = inttoptr i64 %cusan_rawPtrInt170 to ptr, !dbg !94
  %cusan_isLocalShifted172 = lshr i64 %cusan_ptrInt168, 48, !dbg !94
  %cusan_isLocal173 = and i64 %cusan_isLocalShifted172, 1, !dbg !94
  %cusan_dynOff174 = mul i64 %cusan_isLocal173, 8, !dbg !94
  %cusan_dynOff175 = add i64 %cusan_dynOff174, 41, !dbg !94
  %cusan_ptrEpoch176 = lshr i64 %cusan_ptrInt168, 54, !dbg !94
  %cusan_ptrEpochCast177 = trunc i64 %cusan_ptrEpoch176 to i8, !dbg !94
  %cusan_isEpochInvalid178 = icmp ugt i8 %cusan_ptrEpochCast177, %cusan_epochRem, !dbg !94
  %cusan_isLocali1179 = trunc i64 %cusan_isLocal173 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr180 = and i1 %cusan_isEpochInvalid178, %cusan_isLocali1179, !dbg !94
  %cusan_tagPart181 = lshr i64 %cusan_ptrInt168, %cusan_dynOff175, !dbg !94
  %cusan_tag182 = and i64 %cusan_tagPart181, 63, !dbg !94
  %cusan_alignMask183 = shl i64 8, %cusan_tag182, !dbg !94
  %cusan_alignMask184 = sub i64 %cusan_alignMask183, 1, !dbg !94
  %cusan_alignMask185 = xor i64 %cusan_alignMask184, -1, !dbg !94
  %cusan_alignedPtrInt186 = and i64 %cusan_rawPtrInt170, %cusan_alignMask185, !dbg !94
  %cusan_alignedPtr187 = inttoptr i64 %cusan_alignedPtrInt186 to ptr, !dbg !94
  %cusan_exactSize188 = load i64, ptr %cusan_alignedPtr187, align 8, !dbg !94
  %cusan_bound189 = add i64 %cusan_rawPtrInt170, 4, !dbg !94
  %cusan_sizeBound190 = add i64 %cusan_alignedPtrInt186, %cusan_exactSize188, !dbg !94
  %cusan_isInvalid191 = icmp ugt i64 %cusan_bound189, %cusan_sizeBound190, !dbg !94
  %cusan_accessOff192 = sub i64 %cusan_rawPtrInt170, %cusan_alignedPtrInt186, !dbg !94
  %cusan_isInvalidLeft193 = icmp slt i64 %cusan_accessOff192, 8, !dbg !94
  %cusan_isInvalid194 = or i1 %cusan_isInvalid191, %cusan_isInvalidLeft193, !dbg !94
  %cusan_isInvalidFinal195 = or i1 %cusan_isInvalid194, %cusan_isInvalidPtr169, !dbg !94
  %cusan_isInvalidOrEpoch196 = or i1 %cusan_isInvalidFinal195, %cusan_isEpochInvalidOrPtr180, !dbg !94
  br i1 %cusan_isInvalidOrEpoch196, label %cusan_warn197, label %mem.cont198, !dbg !94, !prof !18

mem.cont198:                                      ; preds = %cusan_warn197, %mem.cont167
  %50 = load float, ptr %cusan_rawPtr171, align 4, !dbg !94, !tbaa !30, !cusan_instrumented !13
  %51 = fmul contract float %46, %50, !dbg !95
  %52 = fadd contract float %40, %51, !dbg !96
  %cusan_ptrInt199 = ptrtoint ptr %35 to i64, !dbg !96
  %cusan_isInvalidPtr200 = icmp uge i64 %cusan_ptrInt199, -9223372036854775808, !dbg !96
  %cusan_rawPtrInt201 = and i64 %cusan_ptrInt199, -1152640029630136321, !dbg !96
  %cusan_rawPtr202 = inttoptr i64 %cusan_rawPtrInt201 to ptr, !dbg !96
  %cusan_isLocalShifted203 = lshr i64 %cusan_ptrInt199, 48, !dbg !96
  %cusan_isLocal204 = and i64 %cusan_isLocalShifted203, 1, !dbg !96
  %cusan_dynOff205 = mul i64 %cusan_isLocal204, 8, !dbg !96
  %cusan_dynOff206 = add i64 %cusan_dynOff205, 41, !dbg !96
  %cusan_ptrEpoch207 = lshr i64 %cusan_ptrInt199, 54, !dbg !96
  %cusan_ptrEpochCast208 = trunc i64 %cusan_ptrEpoch207 to i8, !dbg !96
  %cusan_isEpochInvalid209 = icmp ugt i8 %cusan_ptrEpochCast208, %cusan_epochRem, !dbg !96
  %cusan_isLocali1210 = trunc i64 %cusan_isLocal204 to i1, !dbg !96
  %cusan_isEpochInvalidOrPtr211 = and i1 %cusan_isEpochInvalid209, %cusan_isLocali1210, !dbg !96
  %cusan_tagPart212 = lshr i64 %cusan_ptrInt199, %cusan_dynOff206, !dbg !96
  %cusan_tag213 = and i64 %cusan_tagPart212, 63, !dbg !96
  %cusan_alignMask214 = shl i64 8, %cusan_tag213, !dbg !96
  %cusan_alignMask215 = sub i64 %cusan_alignMask214, 1, !dbg !96
  %cusan_alignMask216 = xor i64 %cusan_alignMask215, -1, !dbg !96
  %cusan_alignedPtrInt217 = and i64 %cusan_rawPtrInt201, %cusan_alignMask216, !dbg !96
  %cusan_alignedPtr218 = inttoptr i64 %cusan_alignedPtrInt217 to ptr, !dbg !96
  %cusan_exactSize219 = load i64, ptr %cusan_alignedPtr218, align 8, !dbg !96
  %cusan_bound220 = add i64 %cusan_rawPtrInt201, 4, !dbg !96
  %cusan_sizeBound221 = add i64 %cusan_alignedPtrInt217, %cusan_exactSize219, !dbg !96
  %cusan_isInvalid222 = icmp ugt i64 %cusan_bound220, %cusan_sizeBound221, !dbg !96
  %cusan_accessOff223 = sub i64 %cusan_rawPtrInt201, %cusan_alignedPtrInt217, !dbg !96
  %cusan_isInvalidLeft224 = icmp slt i64 %cusan_accessOff223, 8, !dbg !96
  %cusan_isInvalid225 = or i1 %cusan_isInvalid222, %cusan_isInvalidLeft224, !dbg !96
  %cusan_isInvalidFinal226 = or i1 %cusan_isInvalid225, %cusan_isInvalidPtr200, !dbg !96
  %cusan_isInvalidOrEpoch227 = or i1 %cusan_isInvalidFinal226, %cusan_isEpochInvalidOrPtr211, !dbg !96
  br i1 %cusan_isInvalidOrEpoch227, label %cusan_warn228, label %mem.cont229, !dbg !96, !prof !18

mem.cont229:                                      ; preds = %cusan_warn228, %mem.cont198
  store float %52, ptr %cusan_rawPtr202, align 4, !dbg !96, !tbaa !30, !cusan_instrumented !13
  %53 = add i32 %29, %42
  %54 = sext i32 %53 to i64, !dbg !92
  %55 = getelementptr inbounds float, ptr %3, i64 %54, !dbg !92
  %cusan_origPtrInt42 = ptrtoint ptr %3 to i64, !dbg !92
  %cusan_gepPtrInt43 = ptrtoint ptr %55 to i64, !dbg !92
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
  %cusan_ptrInt230 = ptrtoint ptr %cusan_newGEP57 to i64, !dbg !92
  %cusan_isInvalidPtr231 = icmp uge i64 %cusan_ptrInt230, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt232 = and i64 %cusan_ptrInt230, -1152640029630136321, !dbg !92
  %cusan_rawPtr233 = inttoptr i64 %cusan_rawPtrInt232 to ptr, !dbg !92
  %cusan_isLocalShifted234 = lshr i64 %cusan_ptrInt230, 48, !dbg !92
  %cusan_isLocal235 = and i64 %cusan_isLocalShifted234, 1, !dbg !92
  %cusan_dynOff236 = mul i64 %cusan_isLocal235, 8, !dbg !92
  %cusan_dynOff237 = add i64 %cusan_dynOff236, 41, !dbg !92
  %cusan_ptrEpoch238 = lshr i64 %cusan_ptrInt230, 54, !dbg !92
  %cusan_ptrEpochCast239 = trunc i64 %cusan_ptrEpoch238 to i8, !dbg !92
  %cusan_isEpochInvalid240 = icmp ugt i8 %cusan_ptrEpochCast239, %cusan_epochRem, !dbg !92
  %cusan_isLocali1241 = trunc i64 %cusan_isLocal235 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr242 = and i1 %cusan_isEpochInvalid240, %cusan_isLocali1241, !dbg !92
  %cusan_tagPart243 = lshr i64 %cusan_ptrInt230, %cusan_dynOff237, !dbg !92
  %cusan_tag244 = and i64 %cusan_tagPart243, 63, !dbg !92
  %cusan_alignMask245 = shl i64 8, %cusan_tag244, !dbg !92
  %cusan_alignMask246 = sub i64 %cusan_alignMask245, 1, !dbg !92
  %cusan_alignMask247 = xor i64 %cusan_alignMask246, -1, !dbg !92
  %cusan_alignedPtrInt248 = and i64 %cusan_rawPtrInt232, %cusan_alignMask247, !dbg !92
  %cusan_alignedPtr249 = inttoptr i64 %cusan_alignedPtrInt248 to ptr, !dbg !92
  %cusan_exactSize250 = load i64, ptr %cusan_alignedPtr249, align 8, !dbg !92
  %cusan_bound251 = add i64 %cusan_rawPtrInt232, 4, !dbg !92
  %cusan_sizeBound252 = add i64 %cusan_alignedPtrInt248, %cusan_exactSize250, !dbg !92
  %cusan_isInvalid253 = icmp ugt i64 %cusan_bound251, %cusan_sizeBound252, !dbg !92
  %cusan_accessOff254 = sub i64 %cusan_rawPtrInt232, %cusan_alignedPtrInt248, !dbg !92
  %cusan_isInvalidLeft255 = icmp slt i64 %cusan_accessOff254, 8, !dbg !92
  %cusan_isInvalid256 = or i1 %cusan_isInvalid253, %cusan_isInvalidLeft255, !dbg !92
  %cusan_isInvalidFinal257 = or i1 %cusan_isInvalid256, %cusan_isInvalidPtr231, !dbg !92
  %cusan_isInvalidOrEpoch258 = or i1 %cusan_isInvalidFinal257, %cusan_isEpochInvalidOrPtr242, !dbg !92
  br i1 %cusan_isInvalidOrEpoch258, label %cusan_warn259, label %mem.cont260, !dbg !92, !prof !18

mem.cont260:                                      ; preds = %cusan_warn259, %mem.cont229
  %56 = load float, ptr %cusan_rawPtr233, align 4, !dbg !92, !tbaa !30, !cusan_instrumented !13
  %57 = add i32 %38, %42
  %58 = sext i32 %57 to i64, !dbg !94
  %59 = getelementptr inbounds float, ptr %3, i64 %58, !dbg !94
  %cusan_origPtrInt58 = ptrtoint ptr %3 to i64, !dbg !94
  %cusan_gepPtrInt59 = ptrtoint ptr %59 to i64, !dbg !94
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
  %cusan_ptrInt261 = ptrtoint ptr %cusan_newGEP73 to i64, !dbg !94
  %cusan_isInvalidPtr262 = icmp uge i64 %cusan_ptrInt261, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt263 = and i64 %cusan_ptrInt261, -1152640029630136321, !dbg !94
  %cusan_rawPtr264 = inttoptr i64 %cusan_rawPtrInt263 to ptr, !dbg !94
  %cusan_isLocalShifted265 = lshr i64 %cusan_ptrInt261, 48, !dbg !94
  %cusan_isLocal266 = and i64 %cusan_isLocalShifted265, 1, !dbg !94
  %cusan_dynOff267 = mul i64 %cusan_isLocal266, 8, !dbg !94
  %cusan_dynOff268 = add i64 %cusan_dynOff267, 41, !dbg !94
  %cusan_ptrEpoch269 = lshr i64 %cusan_ptrInt261, 54, !dbg !94
  %cusan_ptrEpochCast270 = trunc i64 %cusan_ptrEpoch269 to i8, !dbg !94
  %cusan_isEpochInvalid271 = icmp ugt i8 %cusan_ptrEpochCast270, %cusan_epochRem, !dbg !94
  %cusan_isLocali1272 = trunc i64 %cusan_isLocal266 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr273 = and i1 %cusan_isEpochInvalid271, %cusan_isLocali1272, !dbg !94
  %cusan_tagPart274 = lshr i64 %cusan_ptrInt261, %cusan_dynOff268, !dbg !94
  %cusan_tag275 = and i64 %cusan_tagPart274, 63, !dbg !94
  %cusan_alignMask276 = shl i64 8, %cusan_tag275, !dbg !94
  %cusan_alignMask277 = sub i64 %cusan_alignMask276, 1, !dbg !94
  %cusan_alignMask278 = xor i64 %cusan_alignMask277, -1, !dbg !94
  %cusan_alignedPtrInt279 = and i64 %cusan_rawPtrInt263, %cusan_alignMask278, !dbg !94
  %cusan_alignedPtr280 = inttoptr i64 %cusan_alignedPtrInt279 to ptr, !dbg !94
  %cusan_exactSize281 = load i64, ptr %cusan_alignedPtr280, align 8, !dbg !94
  %cusan_bound282 = add i64 %cusan_rawPtrInt263, 4, !dbg !94
  %cusan_sizeBound283 = add i64 %cusan_alignedPtrInt279, %cusan_exactSize281, !dbg !94
  %cusan_isInvalid284 = icmp ugt i64 %cusan_bound282, %cusan_sizeBound283, !dbg !94
  %cusan_accessOff285 = sub i64 %cusan_rawPtrInt263, %cusan_alignedPtrInt279, !dbg !94
  %cusan_isInvalidLeft286 = icmp slt i64 %cusan_accessOff285, 8, !dbg !94
  %cusan_isInvalid287 = or i1 %cusan_isInvalid284, %cusan_isInvalidLeft286, !dbg !94
  %cusan_isInvalidFinal288 = or i1 %cusan_isInvalid287, %cusan_isInvalidPtr262, !dbg !94
  %cusan_isInvalidOrEpoch289 = or i1 %cusan_isInvalidFinal288, %cusan_isEpochInvalidOrPtr273, !dbg !94
  br i1 %cusan_isInvalidOrEpoch289, label %cusan_warn290, label %mem.cont291, !dbg !94, !prof !18

mem.cont291:                                      ; preds = %cusan_warn290, %mem.cont260
  %60 = load float, ptr %cusan_rawPtr264, align 4, !dbg !94, !tbaa !30, !cusan_instrumented !13
  %61 = fmul contract float %56, %60, !dbg !95
  %62 = fadd contract float %52, %61, !dbg !96
  %cusan_ptrInt292 = ptrtoint ptr %35 to i64, !dbg !96
  %cusan_isInvalidPtr293 = icmp uge i64 %cusan_ptrInt292, -9223372036854775808, !dbg !96
  %cusan_rawPtrInt294 = and i64 %cusan_ptrInt292, -1152640029630136321, !dbg !96
  %cusan_rawPtr295 = inttoptr i64 %cusan_rawPtrInt294 to ptr, !dbg !96
  %cusan_isLocalShifted296 = lshr i64 %cusan_ptrInt292, 48, !dbg !96
  %cusan_isLocal297 = and i64 %cusan_isLocalShifted296, 1, !dbg !96
  %cusan_dynOff298 = mul i64 %cusan_isLocal297, 8, !dbg !96
  %cusan_dynOff299 = add i64 %cusan_dynOff298, 41, !dbg !96
  %cusan_ptrEpoch300 = lshr i64 %cusan_ptrInt292, 54, !dbg !96
  %cusan_ptrEpochCast301 = trunc i64 %cusan_ptrEpoch300 to i8, !dbg !96
  %cusan_isEpochInvalid302 = icmp ugt i8 %cusan_ptrEpochCast301, %cusan_epochRem, !dbg !96
  %cusan_isLocali1303 = trunc i64 %cusan_isLocal297 to i1, !dbg !96
  %cusan_isEpochInvalidOrPtr304 = and i1 %cusan_isEpochInvalid302, %cusan_isLocali1303, !dbg !96
  %cusan_tagPart305 = lshr i64 %cusan_ptrInt292, %cusan_dynOff299, !dbg !96
  %cusan_tag306 = and i64 %cusan_tagPart305, 63, !dbg !96
  %cusan_alignMask307 = shl i64 8, %cusan_tag306, !dbg !96
  %cusan_alignMask308 = sub i64 %cusan_alignMask307, 1, !dbg !96
  %cusan_alignMask309 = xor i64 %cusan_alignMask308, -1, !dbg !96
  %cusan_alignedPtrInt310 = and i64 %cusan_rawPtrInt294, %cusan_alignMask309, !dbg !96
  %cusan_alignedPtr311 = inttoptr i64 %cusan_alignedPtrInt310 to ptr, !dbg !96
  %cusan_exactSize312 = load i64, ptr %cusan_alignedPtr311, align 8, !dbg !96
  %cusan_bound313 = add i64 %cusan_rawPtrInt294, 4, !dbg !96
  %cusan_sizeBound314 = add i64 %cusan_alignedPtrInt310, %cusan_exactSize312, !dbg !96
  %cusan_isInvalid315 = icmp ugt i64 %cusan_bound313, %cusan_sizeBound314, !dbg !96
  %cusan_accessOff316 = sub i64 %cusan_rawPtrInt294, %cusan_alignedPtrInt310, !dbg !96
  %cusan_isInvalidLeft317 = icmp slt i64 %cusan_accessOff316, 8, !dbg !96
  %cusan_isInvalid318 = or i1 %cusan_isInvalid315, %cusan_isInvalidLeft317, !dbg !96
  %cusan_isInvalidFinal319 = or i1 %cusan_isInvalid318, %cusan_isInvalidPtr293, !dbg !96
  %cusan_isInvalidOrEpoch320 = or i1 %cusan_isInvalidFinal319, %cusan_isEpochInvalidOrPtr304, !dbg !96
  br i1 %cusan_isInvalidOrEpoch320, label %cusan_warn321, label %mem.cont322, !dbg !96, !prof !18

mem.cont322:                                      ; preds = %cusan_warn321, %mem.cont291
  store float %62, ptr %cusan_rawPtr295, align 4, !dbg !96, !tbaa !30, !cusan_instrumented !13
  %63 = add nuw i32 %41, 2, !dbg !97
  %64 = icmp eq i32 %63, %28, !dbg !89
  br i1 %64, label %65, label %39, !dbg !89, !llvm.loop !98

65:                                               ; preds = %mem.cont322
  %.lcssa8 = phi float [ %62, %mem.cont322 ], !dbg !96
  %.lcssa = phi i32 [ %63, %mem.cont322 ], !dbg !97
  %66 = mul nuw nsw i32 %.lcssa, 20480, !dbg !90
  br label %67, !dbg !89

67:                                               ; preds = %65, %36
  %68 = phi float [ poison, %36 ], [ %.lcssa8, %65 ]
  %69 = phi float [ 0.000000e+00, %36 ], [ %.lcssa8, %65 ]
  %70 = phi i32 [ 0, %36 ], [ %66, %65 ]
  br i1 %30, label %82, label %71, !dbg !89

71:                                               ; preds = %67
  %72 = add nsw i32 %70, %21, !dbg !91
  %73 = sext i32 %72 to i64, !dbg !92
  %74 = getelementptr inbounds float, ptr %3, i64 %73, !dbg !92
  %cusan_origPtrInt74 = ptrtoint ptr %3 to i64, !dbg !92
  %cusan_gepPtrInt75 = ptrtoint ptr %74 to i64, !dbg !92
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
  %cusan_ptrInt323 = ptrtoint ptr %cusan_newGEP89 to i64, !dbg !92
  %cusan_isInvalidPtr324 = icmp uge i64 %cusan_ptrInt323, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt325 = and i64 %cusan_ptrInt323, -1152640029630136321, !dbg !92
  %cusan_rawPtr326 = inttoptr i64 %cusan_rawPtrInt325 to ptr, !dbg !92
  %cusan_isLocalShifted327 = lshr i64 %cusan_ptrInt323, 48, !dbg !92
  %cusan_isLocal328 = and i64 %cusan_isLocalShifted327, 1, !dbg !92
  %cusan_dynOff329 = mul i64 %cusan_isLocal328, 8, !dbg !92
  %cusan_dynOff330 = add i64 %cusan_dynOff329, 41, !dbg !92
  %cusan_ptrEpoch331 = lshr i64 %cusan_ptrInt323, 54, !dbg !92
  %cusan_ptrEpochCast332 = trunc i64 %cusan_ptrEpoch331 to i8, !dbg !92
  %cusan_isEpochInvalid333 = icmp ugt i8 %cusan_ptrEpochCast332, %cusan_epochRem, !dbg !92
  %cusan_isLocali1334 = trunc i64 %cusan_isLocal328 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr335 = and i1 %cusan_isEpochInvalid333, %cusan_isLocali1334, !dbg !92
  %cusan_tagPart336 = lshr i64 %cusan_ptrInt323, %cusan_dynOff330, !dbg !92
  %cusan_tag337 = and i64 %cusan_tagPart336, 63, !dbg !92
  %cusan_alignMask338 = shl i64 8, %cusan_tag337, !dbg !92
  %cusan_alignMask339 = sub i64 %cusan_alignMask338, 1, !dbg !92
  %cusan_alignMask340 = xor i64 %cusan_alignMask339, -1, !dbg !92
  %cusan_alignedPtrInt341 = and i64 %cusan_rawPtrInt325, %cusan_alignMask340, !dbg !92
  %cusan_alignedPtr342 = inttoptr i64 %cusan_alignedPtrInt341 to ptr, !dbg !92
  %cusan_exactSize343 = load i64, ptr %cusan_alignedPtr342, align 8, !dbg !92
  %cusan_bound344 = add i64 %cusan_rawPtrInt325, 4, !dbg !92
  %cusan_sizeBound345 = add i64 %cusan_alignedPtrInt341, %cusan_exactSize343, !dbg !92
  %cusan_isInvalid346 = icmp ugt i64 %cusan_bound344, %cusan_sizeBound345, !dbg !92
  %cusan_accessOff347 = sub i64 %cusan_rawPtrInt325, %cusan_alignedPtrInt341, !dbg !92
  %cusan_isInvalidLeft348 = icmp slt i64 %cusan_accessOff347, 8, !dbg !92
  %cusan_isInvalid349 = or i1 %cusan_isInvalid346, %cusan_isInvalidLeft348, !dbg !92
  %cusan_isInvalidFinal350 = or i1 %cusan_isInvalid349, %cusan_isInvalidPtr324, !dbg !92
  %cusan_isInvalidOrEpoch351 = or i1 %cusan_isInvalidFinal350, %cusan_isEpochInvalidOrPtr335, !dbg !92
  br i1 %cusan_isInvalidOrEpoch351, label %cusan_warn352, label %mem.cont353, !dbg !92, !prof !18

mem.cont353:                                      ; preds = %cusan_warn352, %71
  %75 = load float, ptr %cusan_rawPtr326, align 4, !dbg !92, !tbaa !30, !cusan_instrumented !13
  %76 = add nsw i32 %70, %32, !dbg !93
  %77 = sext i32 %76 to i64, !dbg !94
  %78 = getelementptr inbounds float, ptr %3, i64 %77, !dbg !94
  %cusan_origPtrInt90 = ptrtoint ptr %3 to i64, !dbg !94
  %cusan_gepPtrInt91 = ptrtoint ptr %78 to i64, !dbg !94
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
  %cusan_ptrInt354 = ptrtoint ptr %cusan_newGEP105 to i64, !dbg !94
  %cusan_isInvalidPtr355 = icmp uge i64 %cusan_ptrInt354, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt356 = and i64 %cusan_ptrInt354, -1152640029630136321, !dbg !94
  %cusan_rawPtr357 = inttoptr i64 %cusan_rawPtrInt356 to ptr, !dbg !94
  %cusan_isLocalShifted358 = lshr i64 %cusan_ptrInt354, 48, !dbg !94
  %cusan_isLocal359 = and i64 %cusan_isLocalShifted358, 1, !dbg !94
  %cusan_dynOff360 = mul i64 %cusan_isLocal359, 8, !dbg !94
  %cusan_dynOff361 = add i64 %cusan_dynOff360, 41, !dbg !94
  %cusan_ptrEpoch362 = lshr i64 %cusan_ptrInt354, 54, !dbg !94
  %cusan_ptrEpochCast363 = trunc i64 %cusan_ptrEpoch362 to i8, !dbg !94
  %cusan_isEpochInvalid364 = icmp ugt i8 %cusan_ptrEpochCast363, %cusan_epochRem, !dbg !94
  %cusan_isLocali1365 = trunc i64 %cusan_isLocal359 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr366 = and i1 %cusan_isEpochInvalid364, %cusan_isLocali1365, !dbg !94
  %cusan_tagPart367 = lshr i64 %cusan_ptrInt354, %cusan_dynOff361, !dbg !94
  %cusan_tag368 = and i64 %cusan_tagPart367, 63, !dbg !94
  %cusan_alignMask369 = shl i64 8, %cusan_tag368, !dbg !94
  %cusan_alignMask370 = sub i64 %cusan_alignMask369, 1, !dbg !94
  %cusan_alignMask371 = xor i64 %cusan_alignMask370, -1, !dbg !94
  %cusan_alignedPtrInt372 = and i64 %cusan_rawPtrInt356, %cusan_alignMask371, !dbg !94
  %cusan_alignedPtr373 = inttoptr i64 %cusan_alignedPtrInt372 to ptr, !dbg !94
  %cusan_exactSize374 = load i64, ptr %cusan_alignedPtr373, align 8, !dbg !94
  %cusan_bound375 = add i64 %cusan_rawPtrInt356, 4, !dbg !94
  %cusan_sizeBound376 = add i64 %cusan_alignedPtrInt372, %cusan_exactSize374, !dbg !94
  %cusan_isInvalid377 = icmp ugt i64 %cusan_bound375, %cusan_sizeBound376, !dbg !94
  %cusan_accessOff378 = sub i64 %cusan_rawPtrInt356, %cusan_alignedPtrInt372, !dbg !94
  %cusan_isInvalidLeft379 = icmp slt i64 %cusan_accessOff378, 8, !dbg !94
  %cusan_isInvalid380 = or i1 %cusan_isInvalid377, %cusan_isInvalidLeft379, !dbg !94
  %cusan_isInvalidFinal381 = or i1 %cusan_isInvalid380, %cusan_isInvalidPtr355, !dbg !94
  %cusan_isInvalidOrEpoch382 = or i1 %cusan_isInvalidFinal381, %cusan_isEpochInvalidOrPtr366, !dbg !94
  br i1 %cusan_isInvalidOrEpoch382, label %cusan_warn383, label %mem.cont384, !dbg !94, !prof !18

mem.cont384:                                      ; preds = %cusan_warn383, %mem.cont353
  %79 = load float, ptr %cusan_rawPtr357, align 4, !dbg !94, !tbaa !30, !cusan_instrumented !13
  %80 = fmul contract float %75, %79, !dbg !95
  %81 = fadd contract float %69, %80, !dbg !96
  %cusan_ptrInt385 = ptrtoint ptr %cusan_newGEP to i64, !dbg !96
  %cusan_isInvalidPtr386 = icmp uge i64 %cusan_ptrInt385, -9223372036854775808, !dbg !96
  %cusan_rawPtrInt387 = and i64 %cusan_ptrInt385, -1152640029630136321, !dbg !96
  %cusan_rawPtr388 = inttoptr i64 %cusan_rawPtrInt387 to ptr, !dbg !96
  %cusan_isLocalShifted389 = lshr i64 %cusan_ptrInt385, 48, !dbg !96
  %cusan_isLocal390 = and i64 %cusan_isLocalShifted389, 1, !dbg !96
  %cusan_dynOff391 = mul i64 %cusan_isLocal390, 8, !dbg !96
  %cusan_dynOff392 = add i64 %cusan_dynOff391, 41, !dbg !96
  %cusan_ptrEpoch393 = lshr i64 %cusan_ptrInt385, 54, !dbg !96
  %cusan_ptrEpochCast394 = trunc i64 %cusan_ptrEpoch393 to i8, !dbg !96
  %cusan_isEpochInvalid395 = icmp ugt i8 %cusan_ptrEpochCast394, %cusan_epochRem, !dbg !96
  %cusan_isLocali1396 = trunc i64 %cusan_isLocal390 to i1, !dbg !96
  %cusan_isEpochInvalidOrPtr397 = and i1 %cusan_isEpochInvalid395, %cusan_isLocali1396, !dbg !96
  %cusan_tagPart398 = lshr i64 %cusan_ptrInt385, %cusan_dynOff392, !dbg !96
  %cusan_tag399 = and i64 %cusan_tagPart398, 63, !dbg !96
  %cusan_alignMask400 = shl i64 8, %cusan_tag399, !dbg !96
  %cusan_alignMask401 = sub i64 %cusan_alignMask400, 1, !dbg !96
  %cusan_alignMask402 = xor i64 %cusan_alignMask401, -1, !dbg !96
  %cusan_alignedPtrInt403 = and i64 %cusan_rawPtrInt387, %cusan_alignMask402, !dbg !96
  %cusan_alignedPtr404 = inttoptr i64 %cusan_alignedPtrInt403 to ptr, !dbg !96
  %cusan_exactSize405 = load i64, ptr %cusan_alignedPtr404, align 8, !dbg !96
  %cusan_bound406 = add i64 %cusan_rawPtrInt387, 4, !dbg !96
  %cusan_sizeBound407 = add i64 %cusan_alignedPtrInt403, %cusan_exactSize405, !dbg !96
  %cusan_isInvalid408 = icmp ugt i64 %cusan_bound406, %cusan_sizeBound407, !dbg !96
  %cusan_accessOff409 = sub i64 %cusan_rawPtrInt387, %cusan_alignedPtrInt403, !dbg !96
  %cusan_isInvalidLeft410 = icmp slt i64 %cusan_accessOff409, 8, !dbg !96
  %cusan_isInvalid411 = or i1 %cusan_isInvalid408, %cusan_isInvalidLeft410, !dbg !96
  %cusan_isInvalidFinal412 = or i1 %cusan_isInvalid411, %cusan_isInvalidPtr386, !dbg !96
  %cusan_isInvalidOrEpoch413 = or i1 %cusan_isInvalidFinal412, %cusan_isEpochInvalidOrPtr397, !dbg !96
  br i1 %cusan_isInvalidOrEpoch413, label %cusan_warn414, label %mem.cont415, !dbg !96, !prof !18

mem.cont415:                                      ; preds = %cusan_warn414, %mem.cont384
  store float %81, ptr %cusan_rawPtr388, align 4, !dbg !96, !tbaa !30, !cusan_instrumented !13
  br label %82, !dbg !100

82:                                               ; preds = %mem.cont415, %67, %mem.cont136
  %83 = phi float [ 0.000000e+00, %mem.cont136 ], [ %68, %67 ], [ %81, %mem.cont415 ], !dbg !101
  %84 = mul nsw i32 %32, 20480, !dbg !100
  %85 = add nsw i32 %84, %21, !dbg !102
  %86 = sext i32 %85 to i64, !dbg !103
  %87 = getelementptr inbounds float, ptr %2, i64 %86, !dbg !103
  %cusan_origPtrInt106 = ptrtoint ptr %2 to i64, !dbg !104
  %cusan_gepPtrInt107 = ptrtoint ptr %87 to i64, !dbg !104
  %cusan_isLocalShifted108 = lshr i64 %cusan_origPtrInt106, 48, !dbg !104
  %cusan_isLocal109 = and i64 %cusan_isLocalShifted108, 1, !dbg !104
  %cusan_dynOff110 = mul i64 %cusan_isLocal109, 8, !dbg !104
  %cusan_dynOff111 = add i64 %cusan_dynOff110, 41, !dbg !104
  %cusan_tagPart112 = lshr i64 %cusan_origPtrInt106, %cusan_dynOff111, !dbg !104
  %cusan_tag113 = and i64 %cusan_tagPart112, 63, !dbg !104
  %cusan_shiftBaseSize114 = add i64 %cusan_tag113, 3, !dbg !104
  %cusan_leastBits115 = xor i64 %cusan_origPtrInt106, %cusan_gepPtrInt107, !dbg !104
  %cusan_isInvalid116 = lshr i64 %cusan_leastBits115, %cusan_shiftBaseSize114, !dbg !104
  %cusan_isInvalidCmp117 = icmp ugt i64 %cusan_isInvalid116, 0, !dbg !104
  %cusan_isInvalidZExt118 = zext i1 %cusan_isInvalidCmp117 to i64, !dbg !104
  %cusan_isInvalidShifted119 = shl i64 %cusan_isInvalidZExt118, 63, !dbg !104
  %cusan_newGEPInt120 = or i64 %cusan_gepPtrInt107, %cusan_isInvalidShifted119, !dbg !104
  %cusan_newGEP121 = inttoptr i64 %cusan_newGEPInt120 to ptr, !dbg !104
  %cusan_ptrInt416 = ptrtoint ptr %cusan_newGEP121 to i64, !dbg !104
  %cusan_isInvalidPtr417 = icmp uge i64 %cusan_ptrInt416, -9223372036854775808, !dbg !104
  %cusan_rawPtrInt418 = and i64 %cusan_ptrInt416, -1152640029630136321, !dbg !104
  %cusan_rawPtr419 = inttoptr i64 %cusan_rawPtrInt418 to ptr, !dbg !104
  %cusan_isLocalShifted420 = lshr i64 %cusan_ptrInt416, 48, !dbg !104
  %cusan_isLocal421 = and i64 %cusan_isLocalShifted420, 1, !dbg !104
  %cusan_dynOff422 = mul i64 %cusan_isLocal421, 8, !dbg !104
  %cusan_dynOff423 = add i64 %cusan_dynOff422, 41, !dbg !104
  %cusan_ptrEpoch424 = lshr i64 %cusan_ptrInt416, 54, !dbg !104
  %cusan_ptrEpochCast425 = trunc i64 %cusan_ptrEpoch424 to i8, !dbg !104
  %cusan_isEpochInvalid426 = icmp ugt i8 %cusan_ptrEpochCast425, %cusan_epochRem, !dbg !104
  %cusan_isLocali1427 = trunc i64 %cusan_isLocal421 to i1, !dbg !104
  %cusan_isEpochInvalidOrPtr428 = and i1 %cusan_isEpochInvalid426, %cusan_isLocali1427, !dbg !104
  %cusan_tagPart429 = lshr i64 %cusan_ptrInt416, %cusan_dynOff423, !dbg !104
  %cusan_tag430 = and i64 %cusan_tagPart429, 63, !dbg !104
  %cusan_alignMask431 = shl i64 8, %cusan_tag430, !dbg !104
  %cusan_alignMask432 = sub i64 %cusan_alignMask431, 1, !dbg !104
  %cusan_alignMask433 = xor i64 %cusan_alignMask432, -1, !dbg !104
  %cusan_alignedPtrInt434 = and i64 %cusan_rawPtrInt418, %cusan_alignMask433, !dbg !104
  %cusan_alignedPtr435 = inttoptr i64 %cusan_alignedPtrInt434 to ptr, !dbg !104
  %cusan_exactSize436 = load i64, ptr %cusan_alignedPtr435, align 8, !dbg !104
  %cusan_bound437 = add i64 %cusan_rawPtrInt418, 4, !dbg !104
  %cusan_sizeBound438 = add i64 %cusan_alignedPtrInt434, %cusan_exactSize436, !dbg !104
  %cusan_isInvalid439 = icmp ugt i64 %cusan_bound437, %cusan_sizeBound438, !dbg !104
  %cusan_accessOff440 = sub i64 %cusan_rawPtrInt418, %cusan_alignedPtrInt434, !dbg !104
  %cusan_isInvalidLeft441 = icmp slt i64 %cusan_accessOff440, 8, !dbg !104
  %cusan_isInvalid442 = or i1 %cusan_isInvalid439, %cusan_isInvalidLeft441, !dbg !104
  %cusan_isInvalidFinal443 = or i1 %cusan_isInvalid442, %cusan_isInvalidPtr417, !dbg !104
  %cusan_isInvalidOrEpoch444 = or i1 %cusan_isInvalidFinal443, %cusan_isEpochInvalidOrPtr428, !dbg !104
  br i1 %cusan_isInvalidOrEpoch444, label %cusan_warn445, label %mem.cont446, !dbg !104, !prof !18

mem.cont446:                                      ; preds = %cusan_warn445, %82
  store float %83, ptr %cusan_rawPtr419, align 4, !dbg !104, !tbaa !30, !cusan_instrumented !13
  %88 = add nsw i32 %32, 1, !dbg !105
  %89 = icmp slt i32 %88, %0, !dbg !106
  br i1 %89, label %31, label %.loopexit.loopexit, !dbg !85, !llvm.loop !107

.loopexit.loopexit:                               ; preds = %mem.cont446
  br label %.loopexit, !dbg !109

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont
  ret void, !dbg !109

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !76, !cusan_instrumented !13
  br label %mem.cont, !dbg !76

cusan_warn135:                                    ; preds = %31
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !13
  br label %mem.cont136, !dbg !88

cusan_warn166:                                    ; preds = %39
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont167, !dbg !92

cusan_warn197:                                    ; preds = %mem.cont167
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont198, !dbg !94

cusan_warn228:                                    ; preds = %mem.cont198
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !96, !cusan_instrumented !13
  br label %mem.cont229, !dbg !96

cusan_warn259:                                    ; preds = %mem.cont229
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont260, !dbg !92

cusan_warn290:                                    ; preds = %mem.cont260
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont291, !dbg !94

cusan_warn321:                                    ; preds = %mem.cont291
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !96, !cusan_instrumented !13
  br label %mem.cont322, !dbg !96

cusan_warn352:                                    ; preds = %71
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont353, !dbg !92

cusan_warn383:                                    ; preds = %mem.cont353
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont384, !dbg !94

cusan_warn414:                                    ; preds = %mem.cont384
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !96, !cusan_instrumented !13
  br label %mem.cont415, !dbg !96

cusan_warn445:                                    ; preds = %82
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !104, !cusan_instrumented !13
  br label %mem.cont446, !dbg !104
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #3 {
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
define void @cusan_dummy_warning() local_unnamed_addr #3 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { alwaysinline }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "covariance.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/COVAR")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "mean_kernel", scope: !7, file: !7, line: 107, type: !12, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 108, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 108, column: 24, scope: !11)
!22 = !DILocation(line: 108, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 108, column: 37, scope: !11)
!26 = !DILocation(line: 108, column: 35, scope: !11)
!27 = !DILocation(line: 110, column: 9, scope: !11)
!28 = !DILocation(line: 111, column: 5, scope: !11)
!29 = !DILocation(line: 111, column: 13, scope: !11)
!30 = !{!31, !31, i64 0}
!31 = !{!"float", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !DILocation(line: 114, column: 19, scope: !11)
!35 = !DILocation(line: 114, column: 5, scope: !11)
!36 = !DILocation(line: 115, column: 25, scope: !11)
!37 = !DILocation(line: 115, column: 29, scope: !11)
!38 = !DILocation(line: 115, column: 18, scope: !11)
!39 = !DILocation(line: 115, column: 15, scope: !11)
!40 = !DILocation(line: 114, column: 29, scope: !11)
!41 = distinct !{!41, !35, !42, !43}
!42 = !DILocation(line: 116, column: 5, scope: !11)
!43 = !{!"llvm.loop.mustprogress"}
!44 = distinct !{!44, !45}
!45 = !{!"llvm.loop.unroll.disable"}
!46 = !DILocation(line: 117, column: 13, scope: !11)
!47 = !DILocation(line: 118, column: 3, scope: !11)
!48 = !DILocation(line: 119, column: 1, scope: !11)
!49 = distinct !DISubprogram(name: "reduce_kernel", scope: !7, file: !7, line: 121, type: !12, scopeLine: 121, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!50 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !51)
!51 = distinct !DILocation(line: 122, column: 11, scope: !49)
!52 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !53)
!53 = distinct !DILocation(line: 122, column: 24, scope: !49)
!54 = !DILocation(line: 122, column: 22, scope: !49)
!55 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !56)
!56 = distinct !DILocation(line: 122, column: 37, scope: !49)
!57 = !DILocation(line: 122, column: 35, scope: !49)
!58 = !DILocation(line: 67, column: 3, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!60 = distinct !DILocation(line: 123, column: 11, scope: !49)
!61 = !DILocation(line: 80, column: 3, scope: !62, inlinedAt: !63)
!62 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!63 = distinct !DILocation(line: 123, column: 24, scope: !49)
!64 = !DILocation(line: 123, column: 22, scope: !49)
!65 = !DILocation(line: 54, column: 3, scope: !66, inlinedAt: !67)
!66 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!67 = distinct !DILocation(line: 123, column: 37, scope: !49)
!68 = !DILocation(line: 123, column: 35, scope: !49)
!69 = !DILocation(line: 125, column: 10, scope: !49)
!70 = !DILocation(line: 125, column: 19, scope: !49)
!71 = !DILocation(line: 126, column: 24, scope: !49)
!72 = !DILocation(line: 126, column: 21, scope: !49)
!73 = !DILocation(line: 127, column: 3, scope: !49)
!74 = !DILocation(line: 128, column: 1, scope: !49)
!75 = distinct !DISubprogram(name: "covar_kernel", scope: !7, file: !7, line: 130, type: !12, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!76 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !77)
!77 = distinct !DILocation(line: 131, column: 12, scope: !75)
!78 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !79)
!79 = distinct !DILocation(line: 131, column: 25, scope: !75)
!80 = !DILocation(line: 131, column: 23, scope: !75)
!81 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !82)
!82 = distinct !DILocation(line: 131, column: 38, scope: !75)
!83 = !DILocation(line: 131, column: 36, scope: !75)
!84 = !DILocation(line: 134, column: 10, scope: !75)
!85 = !DILocation(line: 135, column: 5, scope: !75)
!86 = !DILocation(line: 136, column: 21, scope: !75)
!87 = !DILocation(line: 136, column: 7, scope: !75)
!88 = !DILocation(line: 136, column: 27, scope: !75)
!89 = !DILocation(line: 137, column: 7, scope: !75)
!90 = !DILocation(line: 138, column: 39, scope: !75)
!91 = !DILocation(line: 138, column: 43, scope: !75)
!92 = !DILocation(line: 138, column: 32, scope: !75)
!93 = !DILocation(line: 138, column: 62, scope: !75)
!94 = !DILocation(line: 138, column: 51, scope: !75)
!95 = !DILocation(line: 138, column: 49, scope: !75)
!96 = !DILocation(line: 138, column: 29, scope: !75)
!97 = !DILocation(line: 137, column: 31, scope: !75)
!98 = distinct !{!98, !89, !99, !43}
!99 = !DILocation(line: 139, column: 7, scope: !75)
!100 = !DILocation(line: 140, column: 17, scope: !75)
!101 = !DILocation(line: 140, column: 29, scope: !75)
!102 = !DILocation(line: 140, column: 21, scope: !75)
!103 = !DILocation(line: 140, column: 7, scope: !75)
!104 = !DILocation(line: 140, column: 27, scope: !75)
!105 = !DILocation(line: 135, column: 33, scope: !75)
!106 = !DILocation(line: 135, column: 22, scope: !75)
!107 = distinct !{!107, !85, !108, !43}
!108 = !DILocation(line: 141, column: 5, scope: !75)
!109 = !DILocation(line: 143, column: 1, scope: !75)
