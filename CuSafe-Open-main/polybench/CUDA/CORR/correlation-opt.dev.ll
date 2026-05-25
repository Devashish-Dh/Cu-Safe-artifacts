; ModuleID = 'correlation.dev.ll'
source_filename = "correlation.cu"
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

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z10std_kerneliiPfS_S_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, ptr noundef readonly captures(none) %4) local_unnamed_addr #1 !dbg !49 {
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
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !50
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !50
  %8 = add i32 %7, %6, !dbg !50
  %9 = add i32 %cusan_tid_x, %8, !dbg !50
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !50
  %11 = mul i32 %cusan_blk_z, %10, !dbg !50
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !50
  %13 = add i32 %12, %11, !dbg !50
  %14 = add i32 %cusan_blk_x, %13, !dbg !50
  %15 = mul i32 %14, %blockSize, !dbg !50
  %16 = add i32 %9, %15, !dbg !50
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !50
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !50
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !50
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !50
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !50
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !50
  %17 = add i64 %cusan_lowerV, 1, !dbg !50
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !50
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !50
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !50
  %cusan_isInvalid73 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !50
  br i1 %cusan_isInvalid73, label %cusan_warn, label %mem.cont, !dbg !50, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !50
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !50
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !50
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !50
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !52
  %20 = mul i32 %18, %19, !dbg !54
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !55
  %22 = add i32 %20, %21, !dbg !57
  %23 = icmp slt i32 %22, %0, !dbg !58
  br i1 %23, label %24, label %79, !dbg !58

24:                                               ; preds = %mem.cont
  %25 = sext i32 %22 to i64, !dbg !59
  %26 = getelementptr inbounds float, ptr %3, i64 %25, !dbg !59
  %cusan_origPtrInt = ptrtoint ptr %3 to i64, !dbg !60
  %cusan_gepPtrInt = ptrtoint ptr %26 to i64, !dbg !60
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !60
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !60
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !60
  %cusan_dynOff8 = add i64 %cusan_dynOff, 41, !dbg !60
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff8, !dbg !60
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !60
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !60
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !60
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !60
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !60
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !60
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !60
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !60
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !60
  %cusan_ptrInt = ptrtoint ptr %26 to i64, !dbg !60
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !60
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !60
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !60
  %cusan_isLocalShifted74 = lshr i64 %cusan_ptrInt, 48, !dbg !60
  %cusan_isLocal75 = and i64 %cusan_isLocalShifted74, 1, !dbg !60
  %cusan_dynOff76 = mul i64 %cusan_isLocal75, 8, !dbg !60
  %cusan_dynOff77 = add i64 %cusan_dynOff76, 41, !dbg !60
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !60
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !60
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !60
  %cusan_isLocali1 = trunc i64 %cusan_isLocal75 to i1, !dbg !60
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !60
  %cusan_tagPart78 = lshr i64 %cusan_ptrInt, %cusan_dynOff77, !dbg !60
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !60
  %cusan_alignMask = shl i64 8, %cusan_tag79, !dbg !60
  %cusan_alignMask80 = sub i64 %cusan_alignMask, 1, !dbg !60
  %cusan_alignMask81 = xor i64 %cusan_alignMask80, -1, !dbg !60
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask81, !dbg !60
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !60
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !60
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !60
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !60
  %cusan_isInvalid82 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !60
  %cusan_accessOff83 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !60
  %cusan_isInvalidLeft84 = icmp slt i64 %cusan_accessOff83, 8, !dbg !60
  %cusan_isInvalid85 = or i1 %cusan_isInvalid82, %cusan_isInvalidLeft84, !dbg !60
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid85, %cusan_isInvalidPtr, !dbg !60
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !60
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn86, label %mem.cont87, !dbg !60, !prof !18

mem.cont87:                                       ; preds = %cusan_warn86, %24
  store float 0.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !60, !tbaa !30, !cusan_instrumented !13
  %27 = icmp sgt i32 %1, 0, !dbg !61
  br i1 %27, label %28, label %73, !dbg !62

28:                                               ; preds = %mem.cont87
  %29 = getelementptr inbounds float, ptr %2, i64 %25
  %cusan_origPtrInt9 = ptrtoint ptr %2 to i64, !dbg !62
  %cusan_gepPtrInt10 = ptrtoint ptr %29 to i64, !dbg !62
  %cusan_isLocalShifted11 = lshr i64 %cusan_origPtrInt9, 48, !dbg !62
  %cusan_isLocal12 = and i64 %cusan_isLocalShifted11, 1, !dbg !62
  %cusan_dynOff13 = mul i64 %cusan_isLocal12, 8, !dbg !62
  %cusan_dynOff14 = add i64 %cusan_dynOff13, 41, !dbg !62
  %cusan_tagPart15 = lshr i64 %cusan_origPtrInt9, %cusan_dynOff14, !dbg !62
  %cusan_tag16 = and i64 %cusan_tagPart15, 63, !dbg !62
  %cusan_shiftBaseSize17 = add i64 %cusan_tag16, 3, !dbg !62
  %cusan_leastBits18 = xor i64 %cusan_origPtrInt9, %cusan_gepPtrInt10, !dbg !62
  %cusan_isInvalid19 = lshr i64 %cusan_leastBits18, %cusan_shiftBaseSize17, !dbg !62
  %cusan_isInvalidCmp20 = icmp ugt i64 %cusan_isInvalid19, 0, !dbg !62
  %cusan_isInvalidZExt21 = zext i1 %cusan_isInvalidCmp20 to i64, !dbg !62
  %cusan_isInvalidShifted22 = shl i64 %cusan_isInvalidZExt21, 63, !dbg !62
  %cusan_newGEPInt23 = or i64 %cusan_gepPtrInt10, %cusan_isInvalidShifted22, !dbg !62
  %cusan_newGEP24 = inttoptr i64 %cusan_newGEPInt23 to ptr, !dbg !62
  %30 = and i32 %1, 1, !dbg !62
  %31 = icmp eq i32 %1, 1, !dbg !62
  br i1 %31, label %59, label %32, !dbg !62

32:                                               ; preds = %28
  %33 = and i32 %1, 2147483646, !dbg !62
  %34 = add i32 %22, 20480, !dbg !62
  br label %35, !dbg !62

35:                                               ; preds = %mem.cont273, %32
  %36 = phi float [ 0.000000e+00, %32 ], [ %54, %mem.cont273 ], !dbg !63
  %37 = phi i32 [ 0, %32 ], [ %55, %mem.cont273 ]
  %38 = mul nuw nsw i32 %37, 20480, !dbg !64
  %39 = add nsw i32 %38, %22, !dbg !65
  %40 = sext i32 %39 to i64, !dbg !66
  %41 = getelementptr inbounds float, ptr %4, i64 %40, !dbg !66
  %cusan_origPtrInt25 = ptrtoint ptr %4 to i64, !dbg !66
  %cusan_gepPtrInt26 = ptrtoint ptr %41 to i64, !dbg !66
  %cusan_isLocalShifted27 = lshr i64 %cusan_origPtrInt25, 48, !dbg !66
  %cusan_isLocal28 = and i64 %cusan_isLocalShifted27, 1, !dbg !66
  %cusan_dynOff29 = mul i64 %cusan_isLocal28, 8, !dbg !66
  %cusan_dynOff30 = add i64 %cusan_dynOff29, 41, !dbg !66
  %cusan_tagPart31 = lshr i64 %cusan_origPtrInt25, %cusan_dynOff30, !dbg !66
  %cusan_tag32 = and i64 %cusan_tagPart31, 63, !dbg !66
  %cusan_shiftBaseSize33 = add i64 %cusan_tag32, 3, !dbg !66
  %cusan_leastBits34 = xor i64 %cusan_origPtrInt25, %cusan_gepPtrInt26, !dbg !66
  %cusan_isInvalid35 = lshr i64 %cusan_leastBits34, %cusan_shiftBaseSize33, !dbg !66
  %cusan_isInvalidCmp36 = icmp ugt i64 %cusan_isInvalid35, 0, !dbg !66
  %cusan_isInvalidZExt37 = zext i1 %cusan_isInvalidCmp36 to i64, !dbg !66
  %cusan_isInvalidShifted38 = shl i64 %cusan_isInvalidZExt37, 63, !dbg !66
  %cusan_newGEPInt39 = or i64 %cusan_gepPtrInt26, %cusan_isInvalidShifted38, !dbg !66
  %cusan_newGEP40 = inttoptr i64 %cusan_newGEPInt39 to ptr, !dbg !66
  %cusan_ptrInt88 = ptrtoint ptr %cusan_newGEP40 to i64, !dbg !66
  %cusan_isInvalidPtr89 = icmp uge i64 %cusan_ptrInt88, -9223372036854775808, !dbg !66
  %cusan_rawPtrInt90 = and i64 %cusan_ptrInt88, -1152640029630136321, !dbg !66
  %cusan_rawPtr91 = inttoptr i64 %cusan_rawPtrInt90 to ptr, !dbg !66
  %cusan_isLocalShifted92 = lshr i64 %cusan_ptrInt88, 48, !dbg !66
  %cusan_isLocal93 = and i64 %cusan_isLocalShifted92, 1, !dbg !66
  %cusan_dynOff94 = mul i64 %cusan_isLocal93, 8, !dbg !66
  %cusan_dynOff95 = add i64 %cusan_dynOff94, 41, !dbg !66
  %cusan_ptrEpoch96 = lshr i64 %cusan_ptrInt88, 54, !dbg !66
  %cusan_ptrEpochCast97 = trunc i64 %cusan_ptrEpoch96 to i8, !dbg !66
  %cusan_isEpochInvalid98 = icmp ugt i8 %cusan_ptrEpochCast97, %cusan_epochRem, !dbg !66
  %cusan_isLocali199 = trunc i64 %cusan_isLocal93 to i1, !dbg !66
  %cusan_isEpochInvalidOrPtr100 = and i1 %cusan_isEpochInvalid98, %cusan_isLocali199, !dbg !66
  %cusan_tagPart101 = lshr i64 %cusan_ptrInt88, %cusan_dynOff95, !dbg !66
  %cusan_tag102 = and i64 %cusan_tagPart101, 63, !dbg !66
  %cusan_alignMask103 = shl i64 8, %cusan_tag102, !dbg !66
  %cusan_alignMask104 = sub i64 %cusan_alignMask103, 1, !dbg !66
  %cusan_alignMask105 = xor i64 %cusan_alignMask104, -1, !dbg !66
  %cusan_alignedPtrInt106 = and i64 %cusan_rawPtrInt90, %cusan_alignMask105, !dbg !66
  %cusan_alignedPtr107 = inttoptr i64 %cusan_alignedPtrInt106 to ptr, !dbg !66
  %cusan_exactSize108 = load i64, ptr %cusan_alignedPtr107, align 8, !dbg !66
  %cusan_bound109 = add i64 %cusan_rawPtrInt90, 4, !dbg !66
  %cusan_sizeBound110 = add i64 %cusan_alignedPtrInt106, %cusan_exactSize108, !dbg !66
  %cusan_isInvalid111 = icmp ugt i64 %cusan_bound109, %cusan_sizeBound110, !dbg !66
  %cusan_accessOff112 = sub i64 %cusan_rawPtrInt90, %cusan_alignedPtrInt106, !dbg !66
  %cusan_isInvalidLeft113 = icmp slt i64 %cusan_accessOff112, 8, !dbg !66
  %cusan_isInvalid114 = or i1 %cusan_isInvalid111, %cusan_isInvalidLeft113, !dbg !66
  %cusan_isInvalidFinal115 = or i1 %cusan_isInvalid114, %cusan_isInvalidPtr89, !dbg !66
  %cusan_isInvalidOrEpoch116 = or i1 %cusan_isInvalidFinal115, %cusan_isEpochInvalidOrPtr100, !dbg !66
  br i1 %cusan_isInvalidOrEpoch116, label %cusan_warn117, label %mem.cont118, !dbg !66, !prof !18

mem.cont118:                                      ; preds = %cusan_warn117, %35
  %42 = load float, ptr %cusan_rawPtr91, align 4, !dbg !66, !tbaa !30, !cusan_instrumented !13
  %cusan_ptrInt119 = ptrtoint ptr %29 to i64, !dbg !67
  %cusan_isInvalidPtr120 = icmp uge i64 %cusan_ptrInt119, -9223372036854775808, !dbg !67
  %cusan_rawPtrInt121 = and i64 %cusan_ptrInt119, -1152640029630136321, !dbg !67
  %cusan_rawPtr122 = inttoptr i64 %cusan_rawPtrInt121 to ptr, !dbg !67
  %cusan_isLocalShifted123 = lshr i64 %cusan_ptrInt119, 48, !dbg !67
  %cusan_isLocal124 = and i64 %cusan_isLocalShifted123, 1, !dbg !67
  %cusan_dynOff125 = mul i64 %cusan_isLocal124, 8, !dbg !67
  %cusan_dynOff126 = add i64 %cusan_dynOff125, 41, !dbg !67
  %cusan_ptrEpoch127 = lshr i64 %cusan_ptrInt119, 54, !dbg !67
  %cusan_ptrEpochCast128 = trunc i64 %cusan_ptrEpoch127 to i8, !dbg !67
  %cusan_isEpochInvalid129 = icmp ugt i8 %cusan_ptrEpochCast128, %cusan_epochRem, !dbg !67
  %cusan_isLocali1130 = trunc i64 %cusan_isLocal124 to i1, !dbg !67
  %cusan_isEpochInvalidOrPtr131 = and i1 %cusan_isEpochInvalid129, %cusan_isLocali1130, !dbg !67
  %cusan_tagPart132 = lshr i64 %cusan_ptrInt119, %cusan_dynOff126, !dbg !67
  %cusan_tag133 = and i64 %cusan_tagPart132, 63, !dbg !67
  %cusan_alignMask134 = shl i64 8, %cusan_tag133, !dbg !67
  %cusan_alignMask135 = sub i64 %cusan_alignMask134, 1, !dbg !67
  %cusan_alignMask136 = xor i64 %cusan_alignMask135, -1, !dbg !67
  %cusan_alignedPtrInt137 = and i64 %cusan_rawPtrInt121, %cusan_alignMask136, !dbg !67
  %cusan_alignedPtr138 = inttoptr i64 %cusan_alignedPtrInt137 to ptr, !dbg !67
  %cusan_exactSize139 = load i64, ptr %cusan_alignedPtr138, align 8, !dbg !67
  %cusan_bound140 = add i64 %cusan_rawPtrInt121, 4, !dbg !67
  %cusan_sizeBound141 = add i64 %cusan_alignedPtrInt137, %cusan_exactSize139, !dbg !67
  %cusan_isInvalid142 = icmp ugt i64 %cusan_bound140, %cusan_sizeBound141, !dbg !67
  %cusan_accessOff143 = sub i64 %cusan_rawPtrInt121, %cusan_alignedPtrInt137, !dbg !67
  %cusan_isInvalidLeft144 = icmp slt i64 %cusan_accessOff143, 8, !dbg !67
  %cusan_isInvalid145 = or i1 %cusan_isInvalid142, %cusan_isInvalidLeft144, !dbg !67
  %cusan_isInvalidFinal146 = or i1 %cusan_isInvalid145, %cusan_isInvalidPtr120, !dbg !67
  %cusan_isInvalidOrEpoch147 = or i1 %cusan_isInvalidFinal146, %cusan_isEpochInvalidOrPtr131, !dbg !67
  br i1 %cusan_isInvalidOrEpoch147, label %cusan_warn148, label %mem.cont149, !dbg !67, !prof !18

mem.cont149:                                      ; preds = %cusan_warn148, %mem.cont118
  %43 = load float, ptr %cusan_rawPtr122, align 4, !dbg !67, !tbaa !30, !cusan_instrumented !13
  %44 = fsub contract float %42, %43, !dbg !68
  %45 = fmul contract float %44, %44, !dbg !69
  %46 = fadd contract float %36, %45, !dbg !63
  %cusan_ptrInt150 = ptrtoint ptr %26 to i64, !dbg !63
  %cusan_isInvalidPtr151 = icmp uge i64 %cusan_ptrInt150, -9223372036854775808, !dbg !63
  %cusan_rawPtrInt152 = and i64 %cusan_ptrInt150, -1152640029630136321, !dbg !63
  %cusan_rawPtr153 = inttoptr i64 %cusan_rawPtrInt152 to ptr, !dbg !63
  %cusan_isLocalShifted154 = lshr i64 %cusan_ptrInt150, 48, !dbg !63
  %cusan_isLocal155 = and i64 %cusan_isLocalShifted154, 1, !dbg !63
  %cusan_dynOff156 = mul i64 %cusan_isLocal155, 8, !dbg !63
  %cusan_dynOff157 = add i64 %cusan_dynOff156, 41, !dbg !63
  %cusan_ptrEpoch158 = lshr i64 %cusan_ptrInt150, 54, !dbg !63
  %cusan_ptrEpochCast159 = trunc i64 %cusan_ptrEpoch158 to i8, !dbg !63
  %cusan_isEpochInvalid160 = icmp ugt i8 %cusan_ptrEpochCast159, %cusan_epochRem, !dbg !63
  %cusan_isLocali1161 = trunc i64 %cusan_isLocal155 to i1, !dbg !63
  %cusan_isEpochInvalidOrPtr162 = and i1 %cusan_isEpochInvalid160, %cusan_isLocali1161, !dbg !63
  %cusan_tagPart163 = lshr i64 %cusan_ptrInt150, %cusan_dynOff157, !dbg !63
  %cusan_tag164 = and i64 %cusan_tagPart163, 63, !dbg !63
  %cusan_alignMask165 = shl i64 8, %cusan_tag164, !dbg !63
  %cusan_alignMask166 = sub i64 %cusan_alignMask165, 1, !dbg !63
  %cusan_alignMask167 = xor i64 %cusan_alignMask166, -1, !dbg !63
  %cusan_alignedPtrInt168 = and i64 %cusan_rawPtrInt152, %cusan_alignMask167, !dbg !63
  %cusan_alignedPtr169 = inttoptr i64 %cusan_alignedPtrInt168 to ptr, !dbg !63
  %cusan_exactSize170 = load i64, ptr %cusan_alignedPtr169, align 8, !dbg !63
  %cusan_bound171 = add i64 %cusan_rawPtrInt152, 4, !dbg !63
  %cusan_sizeBound172 = add i64 %cusan_alignedPtrInt168, %cusan_exactSize170, !dbg !63
  %cusan_isInvalid173 = icmp ugt i64 %cusan_bound171, %cusan_sizeBound172, !dbg !63
  %cusan_accessOff174 = sub i64 %cusan_rawPtrInt152, %cusan_alignedPtrInt168, !dbg !63
  %cusan_isInvalidLeft175 = icmp slt i64 %cusan_accessOff174, 8, !dbg !63
  %cusan_isInvalid176 = or i1 %cusan_isInvalid173, %cusan_isInvalidLeft175, !dbg !63
  %cusan_isInvalidFinal177 = or i1 %cusan_isInvalid176, %cusan_isInvalidPtr151, !dbg !63
  %cusan_isInvalidOrEpoch178 = or i1 %cusan_isInvalidFinal177, %cusan_isEpochInvalidOrPtr162, !dbg !63
  br i1 %cusan_isInvalidOrEpoch178, label %cusan_warn179, label %mem.cont180, !dbg !63, !prof !18

mem.cont180:                                      ; preds = %cusan_warn179, %mem.cont149
  store float %46, ptr %cusan_rawPtr153, align 4, !dbg !63, !tbaa !30, !cusan_instrumented !13
  %47 = add i32 %34, %38
  %48 = sext i32 %47 to i64, !dbg !66
  %49 = getelementptr inbounds float, ptr %4, i64 %48, !dbg !66
  %cusan_origPtrInt41 = ptrtoint ptr %4 to i64, !dbg !66
  %cusan_gepPtrInt42 = ptrtoint ptr %49 to i64, !dbg !66
  %cusan_isLocalShifted43 = lshr i64 %cusan_origPtrInt41, 48, !dbg !66
  %cusan_isLocal44 = and i64 %cusan_isLocalShifted43, 1, !dbg !66
  %cusan_dynOff45 = mul i64 %cusan_isLocal44, 8, !dbg !66
  %cusan_dynOff46 = add i64 %cusan_dynOff45, 41, !dbg !66
  %cusan_tagPart47 = lshr i64 %cusan_origPtrInt41, %cusan_dynOff46, !dbg !66
  %cusan_tag48 = and i64 %cusan_tagPart47, 63, !dbg !66
  %cusan_shiftBaseSize49 = add i64 %cusan_tag48, 3, !dbg !66
  %cusan_leastBits50 = xor i64 %cusan_origPtrInt41, %cusan_gepPtrInt42, !dbg !66
  %cusan_isInvalid51 = lshr i64 %cusan_leastBits50, %cusan_shiftBaseSize49, !dbg !66
  %cusan_isInvalidCmp52 = icmp ugt i64 %cusan_isInvalid51, 0, !dbg !66
  %cusan_isInvalidZExt53 = zext i1 %cusan_isInvalidCmp52 to i64, !dbg !66
  %cusan_isInvalidShifted54 = shl i64 %cusan_isInvalidZExt53, 63, !dbg !66
  %cusan_newGEPInt55 = or i64 %cusan_gepPtrInt42, %cusan_isInvalidShifted54, !dbg !66
  %cusan_newGEP56 = inttoptr i64 %cusan_newGEPInt55 to ptr, !dbg !66
  %cusan_ptrInt181 = ptrtoint ptr %cusan_newGEP56 to i64, !dbg !66
  %cusan_isInvalidPtr182 = icmp uge i64 %cusan_ptrInt181, -9223372036854775808, !dbg !66
  %cusan_rawPtrInt183 = and i64 %cusan_ptrInt181, -1152640029630136321, !dbg !66
  %cusan_rawPtr184 = inttoptr i64 %cusan_rawPtrInt183 to ptr, !dbg !66
  %cusan_isLocalShifted185 = lshr i64 %cusan_ptrInt181, 48, !dbg !66
  %cusan_isLocal186 = and i64 %cusan_isLocalShifted185, 1, !dbg !66
  %cusan_dynOff187 = mul i64 %cusan_isLocal186, 8, !dbg !66
  %cusan_dynOff188 = add i64 %cusan_dynOff187, 41, !dbg !66
  %cusan_ptrEpoch189 = lshr i64 %cusan_ptrInt181, 54, !dbg !66
  %cusan_ptrEpochCast190 = trunc i64 %cusan_ptrEpoch189 to i8, !dbg !66
  %cusan_isEpochInvalid191 = icmp ugt i8 %cusan_ptrEpochCast190, %cusan_epochRem, !dbg !66
  %cusan_isLocali1192 = trunc i64 %cusan_isLocal186 to i1, !dbg !66
  %cusan_isEpochInvalidOrPtr193 = and i1 %cusan_isEpochInvalid191, %cusan_isLocali1192, !dbg !66
  %cusan_tagPart194 = lshr i64 %cusan_ptrInt181, %cusan_dynOff188, !dbg !66
  %cusan_tag195 = and i64 %cusan_tagPart194, 63, !dbg !66
  %cusan_alignMask196 = shl i64 8, %cusan_tag195, !dbg !66
  %cusan_alignMask197 = sub i64 %cusan_alignMask196, 1, !dbg !66
  %cusan_alignMask198 = xor i64 %cusan_alignMask197, -1, !dbg !66
  %cusan_alignedPtrInt199 = and i64 %cusan_rawPtrInt183, %cusan_alignMask198, !dbg !66
  %cusan_alignedPtr200 = inttoptr i64 %cusan_alignedPtrInt199 to ptr, !dbg !66
  %cusan_exactSize201 = load i64, ptr %cusan_alignedPtr200, align 8, !dbg !66
  %cusan_bound202 = add i64 %cusan_rawPtrInt183, 4, !dbg !66
  %cusan_sizeBound203 = add i64 %cusan_alignedPtrInt199, %cusan_exactSize201, !dbg !66
  %cusan_isInvalid204 = icmp ugt i64 %cusan_bound202, %cusan_sizeBound203, !dbg !66
  %cusan_accessOff205 = sub i64 %cusan_rawPtrInt183, %cusan_alignedPtrInt199, !dbg !66
  %cusan_isInvalidLeft206 = icmp slt i64 %cusan_accessOff205, 8, !dbg !66
  %cusan_isInvalid207 = or i1 %cusan_isInvalid204, %cusan_isInvalidLeft206, !dbg !66
  %cusan_isInvalidFinal208 = or i1 %cusan_isInvalid207, %cusan_isInvalidPtr182, !dbg !66
  %cusan_isInvalidOrEpoch209 = or i1 %cusan_isInvalidFinal208, %cusan_isEpochInvalidOrPtr193, !dbg !66
  br i1 %cusan_isInvalidOrEpoch209, label %cusan_warn210, label %mem.cont211, !dbg !66, !prof !18

mem.cont211:                                      ; preds = %cusan_warn210, %mem.cont180
  %50 = load float, ptr %cusan_rawPtr184, align 4, !dbg !66, !tbaa !30, !cusan_instrumented !13
  %cusan_ptrInt212 = ptrtoint ptr %29 to i64, !dbg !67
  %cusan_isInvalidPtr213 = icmp uge i64 %cusan_ptrInt212, -9223372036854775808, !dbg !67
  %cusan_rawPtrInt214 = and i64 %cusan_ptrInt212, -1152640029630136321, !dbg !67
  %cusan_rawPtr215 = inttoptr i64 %cusan_rawPtrInt214 to ptr, !dbg !67
  %cusan_isLocalShifted216 = lshr i64 %cusan_ptrInt212, 48, !dbg !67
  %cusan_isLocal217 = and i64 %cusan_isLocalShifted216, 1, !dbg !67
  %cusan_dynOff218 = mul i64 %cusan_isLocal217, 8, !dbg !67
  %cusan_dynOff219 = add i64 %cusan_dynOff218, 41, !dbg !67
  %cusan_ptrEpoch220 = lshr i64 %cusan_ptrInt212, 54, !dbg !67
  %cusan_ptrEpochCast221 = trunc i64 %cusan_ptrEpoch220 to i8, !dbg !67
  %cusan_isEpochInvalid222 = icmp ugt i8 %cusan_ptrEpochCast221, %cusan_epochRem, !dbg !67
  %cusan_isLocali1223 = trunc i64 %cusan_isLocal217 to i1, !dbg !67
  %cusan_isEpochInvalidOrPtr224 = and i1 %cusan_isEpochInvalid222, %cusan_isLocali1223, !dbg !67
  %cusan_tagPart225 = lshr i64 %cusan_ptrInt212, %cusan_dynOff219, !dbg !67
  %cusan_tag226 = and i64 %cusan_tagPart225, 63, !dbg !67
  %cusan_alignMask227 = shl i64 8, %cusan_tag226, !dbg !67
  %cusan_alignMask228 = sub i64 %cusan_alignMask227, 1, !dbg !67
  %cusan_alignMask229 = xor i64 %cusan_alignMask228, -1, !dbg !67
  %cusan_alignedPtrInt230 = and i64 %cusan_rawPtrInt214, %cusan_alignMask229, !dbg !67
  %cusan_alignedPtr231 = inttoptr i64 %cusan_alignedPtrInt230 to ptr, !dbg !67
  %cusan_exactSize232 = load i64, ptr %cusan_alignedPtr231, align 8, !dbg !67
  %cusan_bound233 = add i64 %cusan_rawPtrInt214, 4, !dbg !67
  %cusan_sizeBound234 = add i64 %cusan_alignedPtrInt230, %cusan_exactSize232, !dbg !67
  %cusan_isInvalid235 = icmp ugt i64 %cusan_bound233, %cusan_sizeBound234, !dbg !67
  %cusan_accessOff236 = sub i64 %cusan_rawPtrInt214, %cusan_alignedPtrInt230, !dbg !67
  %cusan_isInvalidLeft237 = icmp slt i64 %cusan_accessOff236, 8, !dbg !67
  %cusan_isInvalid238 = or i1 %cusan_isInvalid235, %cusan_isInvalidLeft237, !dbg !67
  %cusan_isInvalidFinal239 = or i1 %cusan_isInvalid238, %cusan_isInvalidPtr213, !dbg !67
  %cusan_isInvalidOrEpoch240 = or i1 %cusan_isInvalidFinal239, %cusan_isEpochInvalidOrPtr224, !dbg !67
  br i1 %cusan_isInvalidOrEpoch240, label %cusan_warn241, label %mem.cont242, !dbg !67, !prof !18

mem.cont242:                                      ; preds = %cusan_warn241, %mem.cont211
  %51 = load float, ptr %cusan_rawPtr215, align 4, !dbg !67, !tbaa !30, !cusan_instrumented !13
  %52 = fsub contract float %50, %51, !dbg !68
  %53 = fmul contract float %52, %52, !dbg !69
  %54 = fadd contract float %46, %53, !dbg !63
  %cusan_ptrInt243 = ptrtoint ptr %26 to i64, !dbg !63
  %cusan_isInvalidPtr244 = icmp uge i64 %cusan_ptrInt243, -9223372036854775808, !dbg !63
  %cusan_rawPtrInt245 = and i64 %cusan_ptrInt243, -1152640029630136321, !dbg !63
  %cusan_rawPtr246 = inttoptr i64 %cusan_rawPtrInt245 to ptr, !dbg !63
  %cusan_isLocalShifted247 = lshr i64 %cusan_ptrInt243, 48, !dbg !63
  %cusan_isLocal248 = and i64 %cusan_isLocalShifted247, 1, !dbg !63
  %cusan_dynOff249 = mul i64 %cusan_isLocal248, 8, !dbg !63
  %cusan_dynOff250 = add i64 %cusan_dynOff249, 41, !dbg !63
  %cusan_ptrEpoch251 = lshr i64 %cusan_ptrInt243, 54, !dbg !63
  %cusan_ptrEpochCast252 = trunc i64 %cusan_ptrEpoch251 to i8, !dbg !63
  %cusan_isEpochInvalid253 = icmp ugt i8 %cusan_ptrEpochCast252, %cusan_epochRem, !dbg !63
  %cusan_isLocali1254 = trunc i64 %cusan_isLocal248 to i1, !dbg !63
  %cusan_isEpochInvalidOrPtr255 = and i1 %cusan_isEpochInvalid253, %cusan_isLocali1254, !dbg !63
  %cusan_tagPart256 = lshr i64 %cusan_ptrInt243, %cusan_dynOff250, !dbg !63
  %cusan_tag257 = and i64 %cusan_tagPart256, 63, !dbg !63
  %cusan_alignMask258 = shl i64 8, %cusan_tag257, !dbg !63
  %cusan_alignMask259 = sub i64 %cusan_alignMask258, 1, !dbg !63
  %cusan_alignMask260 = xor i64 %cusan_alignMask259, -1, !dbg !63
  %cusan_alignedPtrInt261 = and i64 %cusan_rawPtrInt245, %cusan_alignMask260, !dbg !63
  %cusan_alignedPtr262 = inttoptr i64 %cusan_alignedPtrInt261 to ptr, !dbg !63
  %cusan_exactSize263 = load i64, ptr %cusan_alignedPtr262, align 8, !dbg !63
  %cusan_bound264 = add i64 %cusan_rawPtrInt245, 4, !dbg !63
  %cusan_sizeBound265 = add i64 %cusan_alignedPtrInt261, %cusan_exactSize263, !dbg !63
  %cusan_isInvalid266 = icmp ugt i64 %cusan_bound264, %cusan_sizeBound265, !dbg !63
  %cusan_accessOff267 = sub i64 %cusan_rawPtrInt245, %cusan_alignedPtrInt261, !dbg !63
  %cusan_isInvalidLeft268 = icmp slt i64 %cusan_accessOff267, 8, !dbg !63
  %cusan_isInvalid269 = or i1 %cusan_isInvalid266, %cusan_isInvalidLeft268, !dbg !63
  %cusan_isInvalidFinal270 = or i1 %cusan_isInvalid269, %cusan_isInvalidPtr244, !dbg !63
  %cusan_isInvalidOrEpoch271 = or i1 %cusan_isInvalidFinal270, %cusan_isEpochInvalidOrPtr255, !dbg !63
  br i1 %cusan_isInvalidOrEpoch271, label %cusan_warn272, label %mem.cont273, !dbg !63, !prof !18

mem.cont273:                                      ; preds = %cusan_warn272, %mem.cont242
  store float %54, ptr %cusan_rawPtr246, align 4, !dbg !63, !tbaa !30, !cusan_instrumented !13
  %55 = add nuw i32 %37, 2, !dbg !70
  %56 = icmp eq i32 %55, %33, !dbg !62
  br i1 %56, label %57, label %35, !dbg !62, !llvm.loop !71

57:                                               ; preds = %mem.cont273
  %.lcssa7 = phi float [ %54, %mem.cont273 ], !dbg !63
  %.lcssa = phi i32 [ %55, %mem.cont273 ], !dbg !70
  %58 = mul nuw nsw i32 %.lcssa, 20480, !dbg !64
  br label %59, !dbg !62

59:                                               ; preds = %57, %28
  %60 = phi float [ poison, %28 ], [ %.lcssa7, %57 ]
  %61 = phi float [ 0.000000e+00, %28 ], [ %.lcssa7, %57 ]
  %62 = phi i32 [ 0, %28 ], [ %58, %57 ]
  %63 = icmp eq i32 %30, 0, !dbg !62
  br i1 %63, label %73, label %64, !dbg !62

64:                                               ; preds = %59
  %65 = add nsw i32 %62, %22, !dbg !65
  %66 = sext i32 %65 to i64, !dbg !66
  %67 = getelementptr inbounds float, ptr %4, i64 %66, !dbg !66
  %cusan_origPtrInt57 = ptrtoint ptr %4 to i64, !dbg !66
  %cusan_gepPtrInt58 = ptrtoint ptr %67 to i64, !dbg !66
  %cusan_isLocalShifted59 = lshr i64 %cusan_origPtrInt57, 48, !dbg !66
  %cusan_isLocal60 = and i64 %cusan_isLocalShifted59, 1, !dbg !66
  %cusan_dynOff61 = mul i64 %cusan_isLocal60, 8, !dbg !66
  %cusan_dynOff62 = add i64 %cusan_dynOff61, 41, !dbg !66
  %cusan_tagPart63 = lshr i64 %cusan_origPtrInt57, %cusan_dynOff62, !dbg !66
  %cusan_tag64 = and i64 %cusan_tagPart63, 63, !dbg !66
  %cusan_shiftBaseSize65 = add i64 %cusan_tag64, 3, !dbg !66
  %cusan_leastBits66 = xor i64 %cusan_origPtrInt57, %cusan_gepPtrInt58, !dbg !66
  %cusan_isInvalid67 = lshr i64 %cusan_leastBits66, %cusan_shiftBaseSize65, !dbg !66
  %cusan_isInvalidCmp68 = icmp ugt i64 %cusan_isInvalid67, 0, !dbg !66
  %cusan_isInvalidZExt69 = zext i1 %cusan_isInvalidCmp68 to i64, !dbg !66
  %cusan_isInvalidShifted70 = shl i64 %cusan_isInvalidZExt69, 63, !dbg !66
  %cusan_newGEPInt71 = or i64 %cusan_gepPtrInt58, %cusan_isInvalidShifted70, !dbg !66
  %cusan_newGEP72 = inttoptr i64 %cusan_newGEPInt71 to ptr, !dbg !66
  %cusan_ptrInt274 = ptrtoint ptr %cusan_newGEP72 to i64, !dbg !66
  %cusan_isInvalidPtr275 = icmp uge i64 %cusan_ptrInt274, -9223372036854775808, !dbg !66
  %cusan_rawPtrInt276 = and i64 %cusan_ptrInt274, -1152640029630136321, !dbg !66
  %cusan_rawPtr277 = inttoptr i64 %cusan_rawPtrInt276 to ptr, !dbg !66
  %cusan_isLocalShifted278 = lshr i64 %cusan_ptrInt274, 48, !dbg !66
  %cusan_isLocal279 = and i64 %cusan_isLocalShifted278, 1, !dbg !66
  %cusan_dynOff280 = mul i64 %cusan_isLocal279, 8, !dbg !66
  %cusan_dynOff281 = add i64 %cusan_dynOff280, 41, !dbg !66
  %cusan_ptrEpoch282 = lshr i64 %cusan_ptrInt274, 54, !dbg !66
  %cusan_ptrEpochCast283 = trunc i64 %cusan_ptrEpoch282 to i8, !dbg !66
  %cusan_isEpochInvalid284 = icmp ugt i8 %cusan_ptrEpochCast283, %cusan_epochRem, !dbg !66
  %cusan_isLocali1285 = trunc i64 %cusan_isLocal279 to i1, !dbg !66
  %cusan_isEpochInvalidOrPtr286 = and i1 %cusan_isEpochInvalid284, %cusan_isLocali1285, !dbg !66
  %cusan_tagPart287 = lshr i64 %cusan_ptrInt274, %cusan_dynOff281, !dbg !66
  %cusan_tag288 = and i64 %cusan_tagPart287, 63, !dbg !66
  %cusan_alignMask289 = shl i64 8, %cusan_tag288, !dbg !66
  %cusan_alignMask290 = sub i64 %cusan_alignMask289, 1, !dbg !66
  %cusan_alignMask291 = xor i64 %cusan_alignMask290, -1, !dbg !66
  %cusan_alignedPtrInt292 = and i64 %cusan_rawPtrInt276, %cusan_alignMask291, !dbg !66
  %cusan_alignedPtr293 = inttoptr i64 %cusan_alignedPtrInt292 to ptr, !dbg !66
  %cusan_exactSize294 = load i64, ptr %cusan_alignedPtr293, align 8, !dbg !66
  %cusan_bound295 = add i64 %cusan_rawPtrInt276, 4, !dbg !66
  %cusan_sizeBound296 = add i64 %cusan_alignedPtrInt292, %cusan_exactSize294, !dbg !66
  %cusan_isInvalid297 = icmp ugt i64 %cusan_bound295, %cusan_sizeBound296, !dbg !66
  %cusan_accessOff298 = sub i64 %cusan_rawPtrInt276, %cusan_alignedPtrInt292, !dbg !66
  %cusan_isInvalidLeft299 = icmp slt i64 %cusan_accessOff298, 8, !dbg !66
  %cusan_isInvalid300 = or i1 %cusan_isInvalid297, %cusan_isInvalidLeft299, !dbg !66
  %cusan_isInvalidFinal301 = or i1 %cusan_isInvalid300, %cusan_isInvalidPtr275, !dbg !66
  %cusan_isInvalidOrEpoch302 = or i1 %cusan_isInvalidFinal301, %cusan_isEpochInvalidOrPtr286, !dbg !66
  br i1 %cusan_isInvalidOrEpoch302, label %cusan_warn303, label %mem.cont304, !dbg !66, !prof !18

mem.cont304:                                      ; preds = %cusan_warn303, %64
  %68 = load float, ptr %cusan_rawPtr277, align 4, !dbg !66, !tbaa !30, !cusan_instrumented !13
  %cusan_ptrInt305 = ptrtoint ptr %cusan_newGEP24 to i64, !dbg !67
  %cusan_isInvalidPtr306 = icmp uge i64 %cusan_ptrInt305, -9223372036854775808, !dbg !67
  %cusan_rawPtrInt307 = and i64 %cusan_ptrInt305, -1152640029630136321, !dbg !67
  %cusan_rawPtr308 = inttoptr i64 %cusan_rawPtrInt307 to ptr, !dbg !67
  %cusan_isLocalShifted309 = lshr i64 %cusan_ptrInt305, 48, !dbg !67
  %cusan_isLocal310 = and i64 %cusan_isLocalShifted309, 1, !dbg !67
  %cusan_dynOff311 = mul i64 %cusan_isLocal310, 8, !dbg !67
  %cusan_dynOff312 = add i64 %cusan_dynOff311, 41, !dbg !67
  %cusan_ptrEpoch313 = lshr i64 %cusan_ptrInt305, 54, !dbg !67
  %cusan_ptrEpochCast314 = trunc i64 %cusan_ptrEpoch313 to i8, !dbg !67
  %cusan_isEpochInvalid315 = icmp ugt i8 %cusan_ptrEpochCast314, %cusan_epochRem, !dbg !67
  %cusan_isLocali1316 = trunc i64 %cusan_isLocal310 to i1, !dbg !67
  %cusan_isEpochInvalidOrPtr317 = and i1 %cusan_isEpochInvalid315, %cusan_isLocali1316, !dbg !67
  %cusan_tagPart318 = lshr i64 %cusan_ptrInt305, %cusan_dynOff312, !dbg !67
  %cusan_tag319 = and i64 %cusan_tagPart318, 63, !dbg !67
  %cusan_alignMask320 = shl i64 8, %cusan_tag319, !dbg !67
  %cusan_alignMask321 = sub i64 %cusan_alignMask320, 1, !dbg !67
  %cusan_alignMask322 = xor i64 %cusan_alignMask321, -1, !dbg !67
  %cusan_alignedPtrInt323 = and i64 %cusan_rawPtrInt307, %cusan_alignMask322, !dbg !67
  %cusan_alignedPtr324 = inttoptr i64 %cusan_alignedPtrInt323 to ptr, !dbg !67
  %cusan_exactSize325 = load i64, ptr %cusan_alignedPtr324, align 8, !dbg !67
  %cusan_bound326 = add i64 %cusan_rawPtrInt307, 4, !dbg !67
  %cusan_sizeBound327 = add i64 %cusan_alignedPtrInt323, %cusan_exactSize325, !dbg !67
  %cusan_isInvalid328 = icmp ugt i64 %cusan_bound326, %cusan_sizeBound327, !dbg !67
  %cusan_accessOff329 = sub i64 %cusan_rawPtrInt307, %cusan_alignedPtrInt323, !dbg !67
  %cusan_isInvalidLeft330 = icmp slt i64 %cusan_accessOff329, 8, !dbg !67
  %cusan_isInvalid331 = or i1 %cusan_isInvalid328, %cusan_isInvalidLeft330, !dbg !67
  %cusan_isInvalidFinal332 = or i1 %cusan_isInvalid331, %cusan_isInvalidPtr306, !dbg !67
  %cusan_isInvalidOrEpoch333 = or i1 %cusan_isInvalidFinal332, %cusan_isEpochInvalidOrPtr317, !dbg !67
  br i1 %cusan_isInvalidOrEpoch333, label %cusan_warn334, label %mem.cont335, !dbg !67, !prof !18

mem.cont335:                                      ; preds = %cusan_warn334, %mem.cont304
  %69 = load float, ptr %cusan_rawPtr308, align 4, !dbg !67, !tbaa !30, !cusan_instrumented !13
  %70 = fsub contract float %68, %69, !dbg !68
  %71 = fmul contract float %70, %70, !dbg !69
  %72 = fadd contract float %61, %71, !dbg !63
  %cusan_ptrInt336 = ptrtoint ptr %26 to i64, !dbg !63
  %cusan_isInvalidPtr337 = icmp uge i64 %cusan_ptrInt336, -9223372036854775808, !dbg !63
  %cusan_rawPtrInt338 = and i64 %cusan_ptrInt336, -1152640029630136321, !dbg !63
  %cusan_rawPtr339 = inttoptr i64 %cusan_rawPtrInt338 to ptr, !dbg !63
  %cusan_isLocalShifted340 = lshr i64 %cusan_ptrInt336, 48, !dbg !63
  %cusan_isLocal341 = and i64 %cusan_isLocalShifted340, 1, !dbg !63
  %cusan_dynOff342 = mul i64 %cusan_isLocal341, 8, !dbg !63
  %cusan_dynOff343 = add i64 %cusan_dynOff342, 41, !dbg !63
  %cusan_ptrEpoch344 = lshr i64 %cusan_ptrInt336, 54, !dbg !63
  %cusan_ptrEpochCast345 = trunc i64 %cusan_ptrEpoch344 to i8, !dbg !63
  %cusan_isEpochInvalid346 = icmp ugt i8 %cusan_ptrEpochCast345, %cusan_epochRem, !dbg !63
  %cusan_isLocali1347 = trunc i64 %cusan_isLocal341 to i1, !dbg !63
  %cusan_isEpochInvalidOrPtr348 = and i1 %cusan_isEpochInvalid346, %cusan_isLocali1347, !dbg !63
  %cusan_tagPart349 = lshr i64 %cusan_ptrInt336, %cusan_dynOff343, !dbg !63
  %cusan_tag350 = and i64 %cusan_tagPart349, 63, !dbg !63
  %cusan_alignMask351 = shl i64 8, %cusan_tag350, !dbg !63
  %cusan_alignMask352 = sub i64 %cusan_alignMask351, 1, !dbg !63
  %cusan_alignMask353 = xor i64 %cusan_alignMask352, -1, !dbg !63
  %cusan_alignedPtrInt354 = and i64 %cusan_rawPtrInt338, %cusan_alignMask353, !dbg !63
  %cusan_alignedPtr355 = inttoptr i64 %cusan_alignedPtrInt354 to ptr, !dbg !63
  %cusan_exactSize356 = load i64, ptr %cusan_alignedPtr355, align 8, !dbg !63
  %cusan_bound357 = add i64 %cusan_rawPtrInt338, 4, !dbg !63
  %cusan_sizeBound358 = add i64 %cusan_alignedPtrInt354, %cusan_exactSize356, !dbg !63
  %cusan_isInvalid359 = icmp ugt i64 %cusan_bound357, %cusan_sizeBound358, !dbg !63
  %cusan_accessOff360 = sub i64 %cusan_rawPtrInt338, %cusan_alignedPtrInt354, !dbg !63
  %cusan_isInvalidLeft361 = icmp slt i64 %cusan_accessOff360, 8, !dbg !63
  %cusan_isInvalid362 = or i1 %cusan_isInvalid359, %cusan_isInvalidLeft361, !dbg !63
  %cusan_isInvalidFinal363 = or i1 %cusan_isInvalid362, %cusan_isInvalidPtr337, !dbg !63
  %cusan_isInvalidOrEpoch364 = or i1 %cusan_isInvalidFinal363, %cusan_isEpochInvalidOrPtr348, !dbg !63
  br i1 %cusan_isInvalidOrEpoch364, label %cusan_warn365, label %mem.cont366, !dbg !63, !prof !18

mem.cont366:                                      ; preds = %cusan_warn365, %mem.cont335
  store float %72, ptr %cusan_rawPtr339, align 4, !dbg !63, !tbaa !30, !cusan_instrumented !13
  br label %73, !dbg !73

73:                                               ; preds = %mem.cont366, %59, %mem.cont87
  %74 = phi float [ 0.000000e+00, %mem.cont87 ], [ %60, %59 ], [ %72, %mem.cont366 ], !dbg !73
  %75 = fdiv contract float %74, 0x414885C200000000, !dbg !73
  %76 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %75) #7, !dbg !74
  %77 = fcmp contract ugt float %76, 0x3F747AE140000000, !dbg !81
  %78 = select i1 %77, float %76, float 1.000000e+00, !dbg !81
  %cusan_ptrInt367 = ptrtoint ptr %cusan_newGEP to i64, !dbg !82
  %cusan_isInvalidPtr368 = icmp uge i64 %cusan_ptrInt367, -9223372036854775808, !dbg !82
  %cusan_rawPtrInt369 = and i64 %cusan_ptrInt367, -1152640029630136321, !dbg !82
  %cusan_rawPtr370 = inttoptr i64 %cusan_rawPtrInt369 to ptr, !dbg !82
  %cusan_isLocalShifted371 = lshr i64 %cusan_ptrInt367, 48, !dbg !82
  %cusan_isLocal372 = and i64 %cusan_isLocalShifted371, 1, !dbg !82
  %cusan_dynOff373 = mul i64 %cusan_isLocal372, 8, !dbg !82
  %cusan_dynOff374 = add i64 %cusan_dynOff373, 41, !dbg !82
  %cusan_ptrEpoch375 = lshr i64 %cusan_ptrInt367, 54, !dbg !82
  %cusan_ptrEpochCast376 = trunc i64 %cusan_ptrEpoch375 to i8, !dbg !82
  %cusan_isEpochInvalid377 = icmp ugt i8 %cusan_ptrEpochCast376, %cusan_epochRem, !dbg !82
  %cusan_isLocali1378 = trunc i64 %cusan_isLocal372 to i1, !dbg !82
  %cusan_isEpochInvalidOrPtr379 = and i1 %cusan_isEpochInvalid377, %cusan_isLocali1378, !dbg !82
  %cusan_tagPart380 = lshr i64 %cusan_ptrInt367, %cusan_dynOff374, !dbg !82
  %cusan_tag381 = and i64 %cusan_tagPart380, 63, !dbg !82
  %cusan_alignMask382 = shl i64 8, %cusan_tag381, !dbg !82
  %cusan_alignMask383 = sub i64 %cusan_alignMask382, 1, !dbg !82
  %cusan_alignMask384 = xor i64 %cusan_alignMask383, -1, !dbg !82
  %cusan_alignedPtrInt385 = and i64 %cusan_rawPtrInt369, %cusan_alignMask384, !dbg !82
  %cusan_alignedPtr386 = inttoptr i64 %cusan_alignedPtrInt385 to ptr, !dbg !82
  %cusan_exactSize387 = load i64, ptr %cusan_alignedPtr386, align 8, !dbg !82
  %cusan_bound388 = add i64 %cusan_rawPtrInt369, 4, !dbg !82
  %cusan_sizeBound389 = add i64 %cusan_alignedPtrInt385, %cusan_exactSize387, !dbg !82
  %cusan_isInvalid390 = icmp ugt i64 %cusan_bound388, %cusan_sizeBound389, !dbg !82
  %cusan_accessOff391 = sub i64 %cusan_rawPtrInt369, %cusan_alignedPtrInt385, !dbg !82
  %cusan_isInvalidLeft392 = icmp slt i64 %cusan_accessOff391, 8, !dbg !82
  %cusan_isInvalid393 = or i1 %cusan_isInvalid390, %cusan_isInvalidLeft392, !dbg !82
  %cusan_isInvalidFinal394 = or i1 %cusan_isInvalid393, %cusan_isInvalidPtr368, !dbg !82
  %cusan_isInvalidOrEpoch395 = or i1 %cusan_isInvalidFinal394, %cusan_isEpochInvalidOrPtr379, !dbg !82
  br i1 %cusan_isInvalidOrEpoch395, label %cusan_warn396, label %mem.cont397, !dbg !82, !prof !18

mem.cont397:                                      ; preds = %cusan_warn396, %73
  store float %78, ptr %cusan_rawPtr370, align 4, !dbg !82, !tbaa !30, !cusan_instrumented !13
  br label %79, !dbg !83

79:                                               ; preds = %mem.cont397, %mem.cont
  ret void, !dbg !84

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !50, !cusan_instrumented !13
  br label %mem.cont, !dbg !50

cusan_warn86:                                     ; preds = %24
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !60, !cusan_instrumented !13
  br label %mem.cont87, !dbg !60

cusan_warn117:                                    ; preds = %35
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !66, !cusan_instrumented !13
  br label %mem.cont118, !dbg !66

cusan_warn148:                                    ; preds = %mem.cont118
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !67, !cusan_instrumented !13
  br label %mem.cont149, !dbg !67

cusan_warn179:                                    ; preds = %mem.cont149
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !13
  br label %mem.cont180, !dbg !63

cusan_warn210:                                    ; preds = %mem.cont180
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !66, !cusan_instrumented !13
  br label %mem.cont211, !dbg !66

cusan_warn241:                                    ; preds = %mem.cont211
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !67, !cusan_instrumented !13
  br label %mem.cont242, !dbg !67

cusan_warn272:                                    ; preds = %mem.cont242
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !13
  br label %mem.cont273, !dbg !63

cusan_warn303:                                    ; preds = %64
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !66, !cusan_instrumented !13
  br label %mem.cont304, !dbg !66

cusan_warn334:                                    ; preds = %mem.cont304
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !67, !cusan_instrumented !13
  br label %mem.cont335, !dbg !67

cusan_warn365:                                    ; preds = %mem.cont335
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !13
  br label %mem.cont366, !dbg !63

cusan_warn396:                                    ; preds = %73
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !82, !cusan_instrumented !13
  br label %mem.cont397, !dbg !82
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z13reduce_kerneliiPfS_S_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef captures(none) %4) local_unnamed_addr #2 !dbg !85 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !86
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !86
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !86
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !86
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !86
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !86
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !86
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !86
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !86
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !86
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !86
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !86
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !86
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !86
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !86
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !86
  %8 = add i32 %7, %6, !dbg !86
  %9 = add i32 %cusan_tid_x, %8, !dbg !86
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !86
  %11 = mul i32 %cusan_blk_z, %10, !dbg !86
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !86
  %13 = add i32 %12, %11, !dbg !86
  %14 = add i32 %cusan_blk_x, %13, !dbg !86
  %15 = mul i32 %14, %blockSize, !dbg !86
  %16 = add i32 %9, %15, !dbg !86
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !86
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !86
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !86
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !86
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !86
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !86
  %17 = add i64 %cusan_lowerV, 1, !dbg !86
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !86
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !86
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !86
  %cusan_isInvalid35 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !86
  br i1 %cusan_isInvalid35, label %cusan_warn, label %mem.cont, !dbg !86, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !86
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !86
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !86
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !86
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !88
  %20 = mul i32 %18, %19, !dbg !90
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !91
  %22 = add i32 %20, %21, !dbg !93
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !94
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !97
  %25 = mul nuw nsw i32 %23, %24, !dbg !100
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !101
  %27 = add nuw nsw i32 %25, %26, !dbg !104
  %28 = icmp slt i32 %27, %1, !dbg !105
  %29 = icmp slt i32 %22, %0
  %30 = and i1 %29, %28, !dbg !106
  br i1 %30, label %31, label %46, !dbg !106

31:                                               ; preds = %mem.cont
  %32 = sext i32 %22 to i64, !dbg !107
  %33 = getelementptr inbounds float, ptr %2, i64 %32, !dbg !107
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !107
  %cusan_gepPtrInt = ptrtoint ptr %33 to i64, !dbg !107
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !107
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !107
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !107
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !107
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !107
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !107
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !107
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !107
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !107
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !107
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !107
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !107
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !107
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !107
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !107
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !107
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !107
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !107
  %cusan_isLocalShifted36 = lshr i64 %cusan_ptrInt, 48, !dbg !107
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !107
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !107
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !107
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !107
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !107
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !107
  %cusan_isLocali1 = trunc i64 %cusan_isLocal37 to i1, !dbg !107
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !107
  %cusan_tagPart40 = lshr i64 %cusan_ptrInt, %cusan_dynOff39, !dbg !107
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !107
  %cusan_alignMask = shl i64 8, %cusan_tag41, !dbg !107
  %cusan_alignMask42 = sub i64 %cusan_alignMask, 1, !dbg !107
  %cusan_alignMask43 = xor i64 %cusan_alignMask42, -1, !dbg !107
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask43, !dbg !107
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !107
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !107
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !107
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !107
  %cusan_isInvalid44 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !107
  %cusan_accessOff45 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !107
  %cusan_isInvalidLeft46 = icmp slt i64 %cusan_accessOff45, 8, !dbg !107
  %cusan_isInvalid47 = or i1 %cusan_isInvalid44, %cusan_isInvalidLeft46, !dbg !107
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid47, %cusan_isInvalidPtr, !dbg !107
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !107
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn48, label %mem.cont49, !dbg !107, !prof !18

mem.cont49:                                       ; preds = %cusan_warn48, %31
  %34 = load float, ptr %cusan_rawPtr, align 4, !dbg !107, !tbaa !30, !cusan_instrumented !13
  %35 = mul nuw nsw i32 %27, 20480, !dbg !108
  %36 = add nsw i32 %35, %22, !dbg !109
  %37 = sext i32 %36 to i64, !dbg !110
  %38 = getelementptr inbounds float, ptr %4, i64 %37, !dbg !110
  %cusan_origPtrInt3 = ptrtoint ptr %4 to i64, !dbg !111
  %cusan_gepPtrInt4 = ptrtoint ptr %38 to i64, !dbg !111
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !111
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !111
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !111
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !111
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !111
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !111
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !111
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !111
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !111
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !111
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !111
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !111
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !111
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !111
  %cusan_ptrInt50 = ptrtoint ptr %38 to i64, !dbg !111
  %cusan_isInvalidPtr51 = icmp uge i64 %cusan_ptrInt50, -9223372036854775808, !dbg !111
  %cusan_rawPtrInt52 = and i64 %cusan_ptrInt50, -1152640029630136321, !dbg !111
  %cusan_rawPtr53 = inttoptr i64 %cusan_rawPtrInt52 to ptr, !dbg !111
  %cusan_isLocalShifted54 = lshr i64 %cusan_ptrInt50, 48, !dbg !111
  %cusan_isLocal55 = and i64 %cusan_isLocalShifted54, 1, !dbg !111
  %cusan_dynOff56 = mul i64 %cusan_isLocal55, 8, !dbg !111
  %cusan_dynOff57 = add i64 %cusan_dynOff56, 41, !dbg !111
  %cusan_ptrEpoch58 = lshr i64 %cusan_ptrInt50, 54, !dbg !111
  %cusan_ptrEpochCast59 = trunc i64 %cusan_ptrEpoch58 to i8, !dbg !111
  %cusan_isEpochInvalid60 = icmp ugt i8 %cusan_ptrEpochCast59, %cusan_epochRem, !dbg !111
  %cusan_isLocali161 = trunc i64 %cusan_isLocal55 to i1, !dbg !111
  %cusan_isEpochInvalidOrPtr62 = and i1 %cusan_isEpochInvalid60, %cusan_isLocali161, !dbg !111
  %cusan_tagPart63 = lshr i64 %cusan_ptrInt50, %cusan_dynOff57, !dbg !111
  %cusan_tag64 = and i64 %cusan_tagPart63, 63, !dbg !111
  %cusan_alignMask65 = shl i64 8, %cusan_tag64, !dbg !111
  %cusan_alignMask66 = sub i64 %cusan_alignMask65, 1, !dbg !111
  %cusan_alignMask67 = xor i64 %cusan_alignMask66, -1, !dbg !111
  %cusan_alignedPtrInt68 = and i64 %cusan_rawPtrInt52, %cusan_alignMask67, !dbg !111
  %cusan_alignedPtr69 = inttoptr i64 %cusan_alignedPtrInt68 to ptr, !dbg !111
  %cusan_exactSize70 = load i64, ptr %cusan_alignedPtr69, align 8, !dbg !111
  %cusan_bound71 = add i64 %cusan_rawPtrInt52, 4, !dbg !111
  %cusan_sizeBound72 = add i64 %cusan_alignedPtrInt68, %cusan_exactSize70, !dbg !111
  %cusan_isInvalid73 = icmp ugt i64 %cusan_bound71, %cusan_sizeBound72, !dbg !111
  %cusan_accessOff74 = sub i64 %cusan_rawPtrInt52, %cusan_alignedPtrInt68, !dbg !111
  %cusan_isInvalidLeft75 = icmp slt i64 %cusan_accessOff74, 8, !dbg !111
  %cusan_isInvalid76 = or i1 %cusan_isInvalid73, %cusan_isInvalidLeft75, !dbg !111
  %cusan_isInvalidFinal77 = or i1 %cusan_isInvalid76, %cusan_isInvalidPtr51, !dbg !111
  %cusan_isInvalidOrEpoch78 = or i1 %cusan_isInvalidFinal77, %cusan_isEpochInvalidOrPtr62, !dbg !111
  br i1 %cusan_isInvalidOrEpoch78, label %cusan_warn79, label %mem.cont80, !dbg !111, !prof !18

mem.cont80:                                       ; preds = %cusan_warn79, %mem.cont49
  %39 = load float, ptr %cusan_rawPtr53, align 4, !dbg !111, !tbaa !30, !cusan_instrumented !13
  %40 = fsub contract float %39, %34, !dbg !111
  %cusan_ptrInt81 = ptrtoint ptr %38 to i64, !dbg !111
  %cusan_isInvalidPtr82 = icmp uge i64 %cusan_ptrInt81, -9223372036854775808, !dbg !111
  %cusan_rawPtrInt83 = and i64 %cusan_ptrInt81, -1152640029630136321, !dbg !111
  %cusan_rawPtr84 = inttoptr i64 %cusan_rawPtrInt83 to ptr, !dbg !111
  %cusan_isLocalShifted85 = lshr i64 %cusan_ptrInt81, 48, !dbg !111
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !111
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !111
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !111
  %cusan_ptrEpoch89 = lshr i64 %cusan_ptrInt81, 54, !dbg !111
  %cusan_ptrEpochCast90 = trunc i64 %cusan_ptrEpoch89 to i8, !dbg !111
  %cusan_isEpochInvalid91 = icmp ugt i8 %cusan_ptrEpochCast90, %cusan_epochRem, !dbg !111
  %cusan_isLocali192 = trunc i64 %cusan_isLocal86 to i1, !dbg !111
  %cusan_isEpochInvalidOrPtr93 = and i1 %cusan_isEpochInvalid91, %cusan_isLocali192, !dbg !111
  %cusan_tagPart94 = lshr i64 %cusan_ptrInt81, %cusan_dynOff88, !dbg !111
  %cusan_tag95 = and i64 %cusan_tagPart94, 63, !dbg !111
  %cusan_alignMask96 = shl i64 8, %cusan_tag95, !dbg !111
  %cusan_alignMask97 = sub i64 %cusan_alignMask96, 1, !dbg !111
  %cusan_alignMask98 = xor i64 %cusan_alignMask97, -1, !dbg !111
  %cusan_alignedPtrInt99 = and i64 %cusan_rawPtrInt83, %cusan_alignMask98, !dbg !111
  %cusan_alignedPtr100 = inttoptr i64 %cusan_alignedPtrInt99 to ptr, !dbg !111
  %cusan_exactSize101 = load i64, ptr %cusan_alignedPtr100, align 8, !dbg !111
  %cusan_bound102 = add i64 %cusan_rawPtrInt83, 4, !dbg !111
  %cusan_sizeBound103 = add i64 %cusan_alignedPtrInt99, %cusan_exactSize101, !dbg !111
  %cusan_isInvalid104 = icmp ugt i64 %cusan_bound102, %cusan_sizeBound103, !dbg !111
  %cusan_accessOff105 = sub i64 %cusan_rawPtrInt83, %cusan_alignedPtrInt99, !dbg !111
  %cusan_isInvalidLeft106 = icmp slt i64 %cusan_accessOff105, 8, !dbg !111
  %cusan_isInvalid107 = or i1 %cusan_isInvalid104, %cusan_isInvalidLeft106, !dbg !111
  %cusan_isInvalidFinal108 = or i1 %cusan_isInvalid107, %cusan_isInvalidPtr82, !dbg !111
  %cusan_isInvalidOrEpoch109 = or i1 %cusan_isInvalidFinal108, %cusan_isEpochInvalidOrPtr93, !dbg !111
  br i1 %cusan_isInvalidOrEpoch109, label %cusan_warn110, label %mem.cont111, !dbg !111, !prof !18

mem.cont111:                                      ; preds = %cusan_warn110, %mem.cont80
  store float %40, ptr %cusan_rawPtr84, align 4, !dbg !111, !tbaa !30, !cusan_instrumented !13
  %41 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float 0x414885C200000000) #7, !dbg !112
  %42 = getelementptr inbounds float, ptr %3, i64 %32, !dbg !115
  %cusan_origPtrInt19 = ptrtoint ptr %3 to i64, !dbg !115
  %cusan_gepPtrInt20 = ptrtoint ptr %42 to i64, !dbg !115
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !115
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !115
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !115
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !115
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !115
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !115
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !115
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !115
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !115
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !115
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !115
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !115
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !115
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !115
  %cusan_ptrInt112 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !115
  %cusan_isInvalidPtr113 = icmp uge i64 %cusan_ptrInt112, -9223372036854775808, !dbg !115
  %cusan_rawPtrInt114 = and i64 %cusan_ptrInt112, -1152640029630136321, !dbg !115
  %cusan_rawPtr115 = inttoptr i64 %cusan_rawPtrInt114 to ptr, !dbg !115
  %cusan_isLocalShifted116 = lshr i64 %cusan_ptrInt112, 48, !dbg !115
  %cusan_isLocal117 = and i64 %cusan_isLocalShifted116, 1, !dbg !115
  %cusan_dynOff118 = mul i64 %cusan_isLocal117, 8, !dbg !115
  %cusan_dynOff119 = add i64 %cusan_dynOff118, 41, !dbg !115
  %cusan_ptrEpoch120 = lshr i64 %cusan_ptrInt112, 54, !dbg !115
  %cusan_ptrEpochCast121 = trunc i64 %cusan_ptrEpoch120 to i8, !dbg !115
  %cusan_isEpochInvalid122 = icmp ugt i8 %cusan_ptrEpochCast121, %cusan_epochRem, !dbg !115
  %cusan_isLocali1123 = trunc i64 %cusan_isLocal117 to i1, !dbg !115
  %cusan_isEpochInvalidOrPtr124 = and i1 %cusan_isEpochInvalid122, %cusan_isLocali1123, !dbg !115
  %cusan_tagPart125 = lshr i64 %cusan_ptrInt112, %cusan_dynOff119, !dbg !115
  %cusan_tag126 = and i64 %cusan_tagPart125, 63, !dbg !115
  %cusan_alignMask127 = shl i64 8, %cusan_tag126, !dbg !115
  %cusan_alignMask128 = sub i64 %cusan_alignMask127, 1, !dbg !115
  %cusan_alignMask129 = xor i64 %cusan_alignMask128, -1, !dbg !115
  %cusan_alignedPtrInt130 = and i64 %cusan_rawPtrInt114, %cusan_alignMask129, !dbg !115
  %cusan_alignedPtr131 = inttoptr i64 %cusan_alignedPtrInt130 to ptr, !dbg !115
  %cusan_exactSize132 = load i64, ptr %cusan_alignedPtr131, align 8, !dbg !115
  %cusan_bound133 = add i64 %cusan_rawPtrInt114, 4, !dbg !115
  %cusan_sizeBound134 = add i64 %cusan_alignedPtrInt130, %cusan_exactSize132, !dbg !115
  %cusan_isInvalid135 = icmp ugt i64 %cusan_bound133, %cusan_sizeBound134, !dbg !115
  %cusan_accessOff136 = sub i64 %cusan_rawPtrInt114, %cusan_alignedPtrInt130, !dbg !115
  %cusan_isInvalidLeft137 = icmp slt i64 %cusan_accessOff136, 8, !dbg !115
  %cusan_isInvalid138 = or i1 %cusan_isInvalid135, %cusan_isInvalidLeft137, !dbg !115
  %cusan_isInvalidFinal139 = or i1 %cusan_isInvalid138, %cusan_isInvalidPtr113, !dbg !115
  %cusan_isInvalidOrEpoch140 = or i1 %cusan_isInvalidFinal139, %cusan_isEpochInvalidOrPtr124, !dbg !115
  br i1 %cusan_isInvalidOrEpoch140, label %cusan_warn141, label %mem.cont142, !dbg !115, !prof !18

mem.cont142:                                      ; preds = %cusan_warn141, %mem.cont111
  %43 = load float, ptr %cusan_rawPtr115, align 4, !dbg !115, !tbaa !30, !cusan_instrumented !13
  %44 = fmul contract float %41, %43, !dbg !116
  %45 = fdiv contract float %40, %44, !dbg !117
  %cusan_ptrInt143 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !117
  %cusan_isInvalidPtr144 = icmp uge i64 %cusan_ptrInt143, -9223372036854775808, !dbg !117
  %cusan_rawPtrInt145 = and i64 %cusan_ptrInt143, -1152640029630136321, !dbg !117
  %cusan_rawPtr146 = inttoptr i64 %cusan_rawPtrInt145 to ptr, !dbg !117
  %cusan_isLocalShifted147 = lshr i64 %cusan_ptrInt143, 48, !dbg !117
  %cusan_isLocal148 = and i64 %cusan_isLocalShifted147, 1, !dbg !117
  %cusan_dynOff149 = mul i64 %cusan_isLocal148, 8, !dbg !117
  %cusan_dynOff150 = add i64 %cusan_dynOff149, 41, !dbg !117
  %cusan_ptrEpoch151 = lshr i64 %cusan_ptrInt143, 54, !dbg !117
  %cusan_ptrEpochCast152 = trunc i64 %cusan_ptrEpoch151 to i8, !dbg !117
  %cusan_isEpochInvalid153 = icmp ugt i8 %cusan_ptrEpochCast152, %cusan_epochRem, !dbg !117
  %cusan_isLocali1154 = trunc i64 %cusan_isLocal148 to i1, !dbg !117
  %cusan_isEpochInvalidOrPtr155 = and i1 %cusan_isEpochInvalid153, %cusan_isLocali1154, !dbg !117
  %cusan_tagPart156 = lshr i64 %cusan_ptrInt143, %cusan_dynOff150, !dbg !117
  %cusan_tag157 = and i64 %cusan_tagPart156, 63, !dbg !117
  %cusan_alignMask158 = shl i64 8, %cusan_tag157, !dbg !117
  %cusan_alignMask159 = sub i64 %cusan_alignMask158, 1, !dbg !117
  %cusan_alignMask160 = xor i64 %cusan_alignMask159, -1, !dbg !117
  %cusan_alignedPtrInt161 = and i64 %cusan_rawPtrInt145, %cusan_alignMask160, !dbg !117
  %cusan_alignedPtr162 = inttoptr i64 %cusan_alignedPtrInt161 to ptr, !dbg !117
  %cusan_exactSize163 = load i64, ptr %cusan_alignedPtr162, align 8, !dbg !117
  %cusan_bound164 = add i64 %cusan_rawPtrInt145, 4, !dbg !117
  %cusan_sizeBound165 = add i64 %cusan_alignedPtrInt161, %cusan_exactSize163, !dbg !117
  %cusan_isInvalid166 = icmp ugt i64 %cusan_bound164, %cusan_sizeBound165, !dbg !117
  %cusan_accessOff167 = sub i64 %cusan_rawPtrInt145, %cusan_alignedPtrInt161, !dbg !117
  %cusan_isInvalidLeft168 = icmp slt i64 %cusan_accessOff167, 8, !dbg !117
  %cusan_isInvalid169 = or i1 %cusan_isInvalid166, %cusan_isInvalidLeft168, !dbg !117
  %cusan_isInvalidFinal170 = or i1 %cusan_isInvalid169, %cusan_isInvalidPtr144, !dbg !117
  %cusan_isInvalidOrEpoch171 = or i1 %cusan_isInvalidFinal170, %cusan_isEpochInvalidOrPtr155, !dbg !117
  br i1 %cusan_isInvalidOrEpoch171, label %cusan_warn172, label %mem.cont173, !dbg !117, !prof !18

mem.cont173:                                      ; preds = %cusan_warn172, %mem.cont142
  store float %45, ptr %cusan_rawPtr146, align 4, !dbg !117, !tbaa !30, !cusan_instrumented !13
  br label %46, !dbg !118

46:                                               ; preds = %mem.cont173, %mem.cont
  ret void, !dbg !119

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !13
  br label %mem.cont, !dbg !86

cusan_warn48:                                     ; preds = %31
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !13
  br label %mem.cont49, !dbg !107

cusan_warn79:                                     ; preds = %mem.cont49
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !13
  br label %mem.cont80, !dbg !111

cusan_warn110:                                    ; preds = %mem.cont80
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !13
  br label %mem.cont111, !dbg !111

cusan_warn141:                                    ; preds = %mem.cont111
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !13
  br label %mem.cont142, !dbg !115

cusan_warn172:                                    ; preds = %mem.cont142
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !117, !cusan_instrumented !13
  br label %mem.cont173, !dbg !117
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11corr_kerneliiPfS_(i32 noundef %0, i32 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !120 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !121
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !121
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !121
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !121
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !121
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !121
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !121
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !121
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !121
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !121
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !121
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !121
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !121
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !121
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !121
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !121
  %7 = add i32 %6, %5, !dbg !121
  %8 = add i32 %cusan_tid_x, %7, !dbg !121
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !121
  %10 = mul i32 %cusan_blk_z, %9, !dbg !121
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !121
  %12 = add i32 %11, %10, !dbg !121
  %13 = add i32 %cusan_blk_x, %12, !dbg !121
  %14 = mul i32 %13, %blockSize, !dbg !121
  %15 = add i32 %8, %14, !dbg !121
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !121
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !121
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !121
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !121
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !121
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !121
  %16 = add i64 %cusan_lowerV, 1, !dbg !121
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !121
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !121
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !121
  %cusan_isInvalid139 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !121
  br i1 %cusan_isInvalid139, label %cusan_warn, label %mem.cont, !dbg !121, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !121
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !121
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !121
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !121
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !123
  %19 = mul i32 %17, %18, !dbg !125
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !126
  %21 = add i32 %19, %20, !dbg !128
  %22 = add nsw i32 %0, -1, !dbg !129
  %23 = icmp slt i32 %21, %22, !dbg !130
  br i1 %23, label %24, label %.loopexit, !dbg !130

24:                                               ; preds = %mem.cont
  %25 = mul nsw i32 %21, 20480, !dbg !131
  %26 = mul i32 %21, 20481, !dbg !132
  %27 = sext i32 %26 to i64, !dbg !133
  %28 = getelementptr inbounds float, ptr %2, i64 %27, !dbg !133
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !134
  %cusan_gepPtrInt = ptrtoint ptr %28 to i64, !dbg !134
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !134
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !134
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !134
  %cusan_dynOff10 = add i64 %cusan_dynOff, 41, !dbg !134
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff10, !dbg !134
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !134
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !134
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !134
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !134
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !134
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !134
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !134
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !134
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !134
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !134
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !134
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !134
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !134
  %cusan_isLocalShifted140 = lshr i64 %cusan_ptrInt, 48, !dbg !134
  %cusan_isLocal141 = and i64 %cusan_isLocalShifted140, 1, !dbg !134
  %cusan_dynOff142 = mul i64 %cusan_isLocal141, 8, !dbg !134
  %cusan_dynOff143 = add i64 %cusan_dynOff142, 41, !dbg !134
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !134
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !134
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !134
  %cusan_isLocali1 = trunc i64 %cusan_isLocal141 to i1, !dbg !134
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !134
  %cusan_tagPart144 = lshr i64 %cusan_ptrInt, %cusan_dynOff143, !dbg !134
  %cusan_tag145 = and i64 %cusan_tagPart144, 63, !dbg !134
  %cusan_alignMask = shl i64 8, %cusan_tag145, !dbg !134
  %cusan_alignMask146 = sub i64 %cusan_alignMask, 1, !dbg !134
  %cusan_alignMask147 = xor i64 %cusan_alignMask146, -1, !dbg !134
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask147, !dbg !134
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !134
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !134
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !134
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !134
  %cusan_isInvalid148 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !134
  %cusan_accessOff149 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !134
  %cusan_isInvalidLeft150 = icmp slt i64 %cusan_accessOff149, 8, !dbg !134
  %cusan_isInvalid151 = or i1 %cusan_isInvalid148, %cusan_isInvalidLeft150, !dbg !134
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid151, %cusan_isInvalidPtr, !dbg !134
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !134
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn152, label %mem.cont153, !dbg !134, !prof !18

mem.cont153:                                      ; preds = %cusan_warn152, %24
  store float 1.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !134, !tbaa !30, !cusan_instrumented !13
  %29 = add nsw i32 %21, 1, !dbg !135
  %30 = icmp slt i32 %29, %0, !dbg !136
  br i1 %30, label %31, label %.loopexit, !dbg !137

31:                                               ; preds = %mem.cont153
  %32 = icmp sgt i32 %1, 0
  %33 = and i32 %1, 1
  %34 = icmp eq i32 %1, 1
  %35 = and i32 %1, 2147483646
  %36 = add i32 %21, 20480
  %37 = icmp eq i32 %33, 0
  br label %38, !dbg !137

38:                                               ; preds = %mem.cont494, %31
  %39 = phi i32 [ %29, %31 ], [ %95, %mem.cont494 ]
  %40 = add nsw i32 %39, %25, !dbg !138
  %41 = sext i32 %40 to i64, !dbg !139
  %42 = getelementptr inbounds float, ptr %2, i64 %41, !dbg !139
  %cusan_origPtrInt11 = ptrtoint ptr %2 to i64, !dbg !140
  %cusan_gepPtrInt12 = ptrtoint ptr %42 to i64, !dbg !140
  %cusan_isLocalShifted13 = lshr i64 %cusan_origPtrInt11, 48, !dbg !140
  %cusan_isLocal14 = and i64 %cusan_isLocalShifted13, 1, !dbg !140
  %cusan_dynOff15 = mul i64 %cusan_isLocal14, 8, !dbg !140
  %cusan_dynOff16 = add i64 %cusan_dynOff15, 41, !dbg !140
  %cusan_tagPart17 = lshr i64 %cusan_origPtrInt11, %cusan_dynOff16, !dbg !140
  %cusan_tag18 = and i64 %cusan_tagPart17, 63, !dbg !140
  %cusan_shiftBaseSize19 = add i64 %cusan_tag18, 3, !dbg !140
  %cusan_leastBits20 = xor i64 %cusan_origPtrInt11, %cusan_gepPtrInt12, !dbg !140
  %cusan_isInvalid21 = lshr i64 %cusan_leastBits20, %cusan_shiftBaseSize19, !dbg !140
  %cusan_isInvalidCmp22 = icmp ugt i64 %cusan_isInvalid21, 0, !dbg !140
  %cusan_isInvalidZExt23 = zext i1 %cusan_isInvalidCmp22 to i64, !dbg !140
  %cusan_isInvalidShifted24 = shl i64 %cusan_isInvalidZExt23, 63, !dbg !140
  %cusan_newGEPInt25 = or i64 %cusan_gepPtrInt12, %cusan_isInvalidShifted24, !dbg !140
  %cusan_newGEP26 = inttoptr i64 %cusan_newGEPInt25 to ptr, !dbg !140
  %cusan_ptrInt154 = ptrtoint ptr %42 to i64, !dbg !140
  %cusan_isInvalidPtr155 = icmp uge i64 %cusan_ptrInt154, -9223372036854775808, !dbg !140
  %cusan_rawPtrInt156 = and i64 %cusan_ptrInt154, -1152640029630136321, !dbg !140
  %cusan_rawPtr157 = inttoptr i64 %cusan_rawPtrInt156 to ptr, !dbg !140
  %cusan_isLocalShifted158 = lshr i64 %cusan_ptrInt154, 48, !dbg !140
  %cusan_isLocal159 = and i64 %cusan_isLocalShifted158, 1, !dbg !140
  %cusan_dynOff160 = mul i64 %cusan_isLocal159, 8, !dbg !140
  %cusan_dynOff161 = add i64 %cusan_dynOff160, 41, !dbg !140
  %cusan_ptrEpoch162 = lshr i64 %cusan_ptrInt154, 54, !dbg !140
  %cusan_ptrEpochCast163 = trunc i64 %cusan_ptrEpoch162 to i8, !dbg !140
  %cusan_isEpochInvalid164 = icmp ugt i8 %cusan_ptrEpochCast163, %cusan_epochRem, !dbg !140
  %cusan_isLocali1165 = trunc i64 %cusan_isLocal159 to i1, !dbg !140
  %cusan_isEpochInvalidOrPtr166 = and i1 %cusan_isEpochInvalid164, %cusan_isLocali1165, !dbg !140
  %cusan_tagPart167 = lshr i64 %cusan_ptrInt154, %cusan_dynOff161, !dbg !140
  %cusan_tag168 = and i64 %cusan_tagPart167, 63, !dbg !140
  %cusan_alignMask169 = shl i64 8, %cusan_tag168, !dbg !140
  %cusan_alignMask170 = sub i64 %cusan_alignMask169, 1, !dbg !140
  %cusan_alignMask171 = xor i64 %cusan_alignMask170, -1, !dbg !140
  %cusan_alignedPtrInt172 = and i64 %cusan_rawPtrInt156, %cusan_alignMask171, !dbg !140
  %cusan_alignedPtr173 = inttoptr i64 %cusan_alignedPtrInt172 to ptr, !dbg !140
  %cusan_exactSize174 = load i64, ptr %cusan_alignedPtr173, align 8, !dbg !140
  %cusan_bound175 = add i64 %cusan_rawPtrInt156, 4, !dbg !140
  %cusan_sizeBound176 = add i64 %cusan_alignedPtrInt172, %cusan_exactSize174, !dbg !140
  %cusan_isInvalid177 = icmp ugt i64 %cusan_bound175, %cusan_sizeBound176, !dbg !140
  %cusan_accessOff178 = sub i64 %cusan_rawPtrInt156, %cusan_alignedPtrInt172, !dbg !140
  %cusan_isInvalidLeft179 = icmp slt i64 %cusan_accessOff178, 8, !dbg !140
  %cusan_isInvalid180 = or i1 %cusan_isInvalid177, %cusan_isInvalidLeft179, !dbg !140
  %cusan_isInvalidFinal181 = or i1 %cusan_isInvalid180, %cusan_isInvalidPtr155, !dbg !140
  %cusan_isInvalidOrEpoch182 = or i1 %cusan_isInvalidFinal181, %cusan_isEpochInvalidOrPtr166, !dbg !140
  br i1 %cusan_isInvalidOrEpoch182, label %cusan_warn183, label %mem.cont184, !dbg !140, !prof !18

mem.cont184:                                      ; preds = %cusan_warn183, %38
  store float 0.000000e+00, ptr %cusan_rawPtr157, align 4, !dbg !140, !tbaa !30, !cusan_instrumented !13
  br i1 %32, label %43, label %89, !dbg !141

43:                                               ; preds = %mem.cont184
  br i1 %34, label %74, label %44, !dbg !141

44:                                               ; preds = %43
  %45 = add i32 %39, 20480, !dbg !141
  br label %46, !dbg !141

46:                                               ; preds = %mem.cont370, %44
  %47 = phi float [ 0.000000e+00, %44 ], [ %69, %mem.cont370 ], !dbg !142
  %48 = phi i32 [ 0, %44 ], [ %70, %mem.cont370 ]
  %49 = mul nuw nsw i32 %48, 20480, !dbg !142
  %50 = add nsw i32 %49, %21, !dbg !143
  %51 = sext i32 %50 to i64, !dbg !144
  %52 = getelementptr inbounds float, ptr %3, i64 %51, !dbg !144
  %cusan_origPtrInt27 = ptrtoint ptr %3 to i64, !dbg !144
  %cusan_gepPtrInt28 = ptrtoint ptr %52 to i64, !dbg !144
  %cusan_isLocalShifted29 = lshr i64 %cusan_origPtrInt27, 48, !dbg !144
  %cusan_isLocal30 = and i64 %cusan_isLocalShifted29, 1, !dbg !144
  %cusan_dynOff31 = mul i64 %cusan_isLocal30, 8, !dbg !144
  %cusan_dynOff32 = add i64 %cusan_dynOff31, 41, !dbg !144
  %cusan_tagPart33 = lshr i64 %cusan_origPtrInt27, %cusan_dynOff32, !dbg !144
  %cusan_tag34 = and i64 %cusan_tagPart33, 63, !dbg !144
  %cusan_shiftBaseSize35 = add i64 %cusan_tag34, 3, !dbg !144
  %cusan_leastBits36 = xor i64 %cusan_origPtrInt27, %cusan_gepPtrInt28, !dbg !144
  %cusan_isInvalid37 = lshr i64 %cusan_leastBits36, %cusan_shiftBaseSize35, !dbg !144
  %cusan_isInvalidCmp38 = icmp ugt i64 %cusan_isInvalid37, 0, !dbg !144
  %cusan_isInvalidZExt39 = zext i1 %cusan_isInvalidCmp38 to i64, !dbg !144
  %cusan_isInvalidShifted40 = shl i64 %cusan_isInvalidZExt39, 63, !dbg !144
  %cusan_newGEPInt41 = or i64 %cusan_gepPtrInt28, %cusan_isInvalidShifted40, !dbg !144
  %cusan_newGEP42 = inttoptr i64 %cusan_newGEPInt41 to ptr, !dbg !144
  %cusan_ptrInt185 = ptrtoint ptr %cusan_newGEP42 to i64, !dbg !144
  %cusan_isInvalidPtr186 = icmp uge i64 %cusan_ptrInt185, -9223372036854775808, !dbg !144
  %cusan_rawPtrInt187 = and i64 %cusan_ptrInt185, -1152640029630136321, !dbg !144
  %cusan_rawPtr188 = inttoptr i64 %cusan_rawPtrInt187 to ptr, !dbg !144
  %cusan_isLocalShifted189 = lshr i64 %cusan_ptrInt185, 48, !dbg !144
  %cusan_isLocal190 = and i64 %cusan_isLocalShifted189, 1, !dbg !144
  %cusan_dynOff191 = mul i64 %cusan_isLocal190, 8, !dbg !144
  %cusan_dynOff192 = add i64 %cusan_dynOff191, 41, !dbg !144
  %cusan_ptrEpoch193 = lshr i64 %cusan_ptrInt185, 54, !dbg !144
  %cusan_ptrEpochCast194 = trunc i64 %cusan_ptrEpoch193 to i8, !dbg !144
  %cusan_isEpochInvalid195 = icmp ugt i8 %cusan_ptrEpochCast194, %cusan_epochRem, !dbg !144
  %cusan_isLocali1196 = trunc i64 %cusan_isLocal190 to i1, !dbg !144
  %cusan_isEpochInvalidOrPtr197 = and i1 %cusan_isEpochInvalid195, %cusan_isLocali1196, !dbg !144
  %cusan_tagPart198 = lshr i64 %cusan_ptrInt185, %cusan_dynOff192, !dbg !144
  %cusan_tag199 = and i64 %cusan_tagPart198, 63, !dbg !144
  %cusan_alignMask200 = shl i64 8, %cusan_tag199, !dbg !144
  %cusan_alignMask201 = sub i64 %cusan_alignMask200, 1, !dbg !144
  %cusan_alignMask202 = xor i64 %cusan_alignMask201, -1, !dbg !144
  %cusan_alignedPtrInt203 = and i64 %cusan_rawPtrInt187, %cusan_alignMask202, !dbg !144
  %cusan_alignedPtr204 = inttoptr i64 %cusan_alignedPtrInt203 to ptr, !dbg !144
  %cusan_exactSize205 = load i64, ptr %cusan_alignedPtr204, align 8, !dbg !144
  %cusan_bound206 = add i64 %cusan_rawPtrInt187, 4, !dbg !144
  %cusan_sizeBound207 = add i64 %cusan_alignedPtrInt203, %cusan_exactSize205, !dbg !144
  %cusan_isInvalid208 = icmp ugt i64 %cusan_bound206, %cusan_sizeBound207, !dbg !144
  %cusan_accessOff209 = sub i64 %cusan_rawPtrInt187, %cusan_alignedPtrInt203, !dbg !144
  %cusan_isInvalidLeft210 = icmp slt i64 %cusan_accessOff209, 8, !dbg !144
  %cusan_isInvalid211 = or i1 %cusan_isInvalid208, %cusan_isInvalidLeft210, !dbg !144
  %cusan_isInvalidFinal212 = or i1 %cusan_isInvalid211, %cusan_isInvalidPtr186, !dbg !144
  %cusan_isInvalidOrEpoch213 = or i1 %cusan_isInvalidFinal212, %cusan_isEpochInvalidOrPtr197, !dbg !144
  br i1 %cusan_isInvalidOrEpoch213, label %cusan_warn214, label %mem.cont215, !dbg !144, !prof !18

mem.cont215:                                      ; preds = %cusan_warn214, %46
  %53 = load float, ptr %cusan_rawPtr188, align 4, !dbg !144, !tbaa !30, !cusan_instrumented !13
  %54 = add nsw i32 %49, %39, !dbg !145
  %55 = sext i32 %54 to i64, !dbg !146
  %56 = getelementptr inbounds float, ptr %3, i64 %55, !dbg !146
  %cusan_origPtrInt43 = ptrtoint ptr %3 to i64, !dbg !146
  %cusan_gepPtrInt44 = ptrtoint ptr %56 to i64, !dbg !146
  %cusan_isLocalShifted45 = lshr i64 %cusan_origPtrInt43, 48, !dbg !146
  %cusan_isLocal46 = and i64 %cusan_isLocalShifted45, 1, !dbg !146
  %cusan_dynOff47 = mul i64 %cusan_isLocal46, 8, !dbg !146
  %cusan_dynOff48 = add i64 %cusan_dynOff47, 41, !dbg !146
  %cusan_tagPart49 = lshr i64 %cusan_origPtrInt43, %cusan_dynOff48, !dbg !146
  %cusan_tag50 = and i64 %cusan_tagPart49, 63, !dbg !146
  %cusan_shiftBaseSize51 = add i64 %cusan_tag50, 3, !dbg !146
  %cusan_leastBits52 = xor i64 %cusan_origPtrInt43, %cusan_gepPtrInt44, !dbg !146
  %cusan_isInvalid53 = lshr i64 %cusan_leastBits52, %cusan_shiftBaseSize51, !dbg !146
  %cusan_isInvalidCmp54 = icmp ugt i64 %cusan_isInvalid53, 0, !dbg !146
  %cusan_isInvalidZExt55 = zext i1 %cusan_isInvalidCmp54 to i64, !dbg !146
  %cusan_isInvalidShifted56 = shl i64 %cusan_isInvalidZExt55, 63, !dbg !146
  %cusan_newGEPInt57 = or i64 %cusan_gepPtrInt44, %cusan_isInvalidShifted56, !dbg !146
  %cusan_newGEP58 = inttoptr i64 %cusan_newGEPInt57 to ptr, !dbg !146
  %cusan_ptrInt216 = ptrtoint ptr %cusan_newGEP58 to i64, !dbg !146
  %cusan_isInvalidPtr217 = icmp uge i64 %cusan_ptrInt216, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt218 = and i64 %cusan_ptrInt216, -1152640029630136321, !dbg !146
  %cusan_rawPtr219 = inttoptr i64 %cusan_rawPtrInt218 to ptr, !dbg !146
  %cusan_isLocalShifted220 = lshr i64 %cusan_ptrInt216, 48, !dbg !146
  %cusan_isLocal221 = and i64 %cusan_isLocalShifted220, 1, !dbg !146
  %cusan_dynOff222 = mul i64 %cusan_isLocal221, 8, !dbg !146
  %cusan_dynOff223 = add i64 %cusan_dynOff222, 41, !dbg !146
  %cusan_ptrEpoch224 = lshr i64 %cusan_ptrInt216, 54, !dbg !146
  %cusan_ptrEpochCast225 = trunc i64 %cusan_ptrEpoch224 to i8, !dbg !146
  %cusan_isEpochInvalid226 = icmp ugt i8 %cusan_ptrEpochCast225, %cusan_epochRem, !dbg !146
  %cusan_isLocali1227 = trunc i64 %cusan_isLocal221 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr228 = and i1 %cusan_isEpochInvalid226, %cusan_isLocali1227, !dbg !146
  %cusan_tagPart229 = lshr i64 %cusan_ptrInt216, %cusan_dynOff223, !dbg !146
  %cusan_tag230 = and i64 %cusan_tagPart229, 63, !dbg !146
  %cusan_alignMask231 = shl i64 8, %cusan_tag230, !dbg !146
  %cusan_alignMask232 = sub i64 %cusan_alignMask231, 1, !dbg !146
  %cusan_alignMask233 = xor i64 %cusan_alignMask232, -1, !dbg !146
  %cusan_alignedPtrInt234 = and i64 %cusan_rawPtrInt218, %cusan_alignMask233, !dbg !146
  %cusan_alignedPtr235 = inttoptr i64 %cusan_alignedPtrInt234 to ptr, !dbg !146
  %cusan_exactSize236 = load i64, ptr %cusan_alignedPtr235, align 8, !dbg !146
  %cusan_bound237 = add i64 %cusan_rawPtrInt218, 4, !dbg !146
  %cusan_sizeBound238 = add i64 %cusan_alignedPtrInt234, %cusan_exactSize236, !dbg !146
  %cusan_isInvalid239 = icmp ugt i64 %cusan_bound237, %cusan_sizeBound238, !dbg !146
  %cusan_accessOff240 = sub i64 %cusan_rawPtrInt218, %cusan_alignedPtrInt234, !dbg !146
  %cusan_isInvalidLeft241 = icmp slt i64 %cusan_accessOff240, 8, !dbg !146
  %cusan_isInvalid242 = or i1 %cusan_isInvalid239, %cusan_isInvalidLeft241, !dbg !146
  %cusan_isInvalidFinal243 = or i1 %cusan_isInvalid242, %cusan_isInvalidPtr217, !dbg !146
  %cusan_isInvalidOrEpoch244 = or i1 %cusan_isInvalidFinal243, %cusan_isEpochInvalidOrPtr228, !dbg !146
  br i1 %cusan_isInvalidOrEpoch244, label %cusan_warn245, label %mem.cont246, !dbg !146, !prof !18

mem.cont246:                                      ; preds = %cusan_warn245, %mem.cont215
  %57 = load float, ptr %cusan_rawPtr219, align 4, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %58 = fmul contract float %53, %57, !dbg !147
  %59 = fadd contract float %47, %58, !dbg !148
  %cusan_ptrInt247 = ptrtoint ptr %42 to i64, !dbg !148
  %cusan_isInvalidPtr248 = icmp uge i64 %cusan_ptrInt247, -9223372036854775808, !dbg !148
  %cusan_rawPtrInt249 = and i64 %cusan_ptrInt247, -1152640029630136321, !dbg !148
  %cusan_rawPtr250 = inttoptr i64 %cusan_rawPtrInt249 to ptr, !dbg !148
  %cusan_isLocalShifted251 = lshr i64 %cusan_ptrInt247, 48, !dbg !148
  %cusan_isLocal252 = and i64 %cusan_isLocalShifted251, 1, !dbg !148
  %cusan_dynOff253 = mul i64 %cusan_isLocal252, 8, !dbg !148
  %cusan_dynOff254 = add i64 %cusan_dynOff253, 41, !dbg !148
  %cusan_ptrEpoch255 = lshr i64 %cusan_ptrInt247, 54, !dbg !148
  %cusan_ptrEpochCast256 = trunc i64 %cusan_ptrEpoch255 to i8, !dbg !148
  %cusan_isEpochInvalid257 = icmp ugt i8 %cusan_ptrEpochCast256, %cusan_epochRem, !dbg !148
  %cusan_isLocali1258 = trunc i64 %cusan_isLocal252 to i1, !dbg !148
  %cusan_isEpochInvalidOrPtr259 = and i1 %cusan_isEpochInvalid257, %cusan_isLocali1258, !dbg !148
  %cusan_tagPart260 = lshr i64 %cusan_ptrInt247, %cusan_dynOff254, !dbg !148
  %cusan_tag261 = and i64 %cusan_tagPart260, 63, !dbg !148
  %cusan_alignMask262 = shl i64 8, %cusan_tag261, !dbg !148
  %cusan_alignMask263 = sub i64 %cusan_alignMask262, 1, !dbg !148
  %cusan_alignMask264 = xor i64 %cusan_alignMask263, -1, !dbg !148
  %cusan_alignedPtrInt265 = and i64 %cusan_rawPtrInt249, %cusan_alignMask264, !dbg !148
  %cusan_alignedPtr266 = inttoptr i64 %cusan_alignedPtrInt265 to ptr, !dbg !148
  %cusan_exactSize267 = load i64, ptr %cusan_alignedPtr266, align 8, !dbg !148
  %cusan_bound268 = add i64 %cusan_rawPtrInt249, 4, !dbg !148
  %cusan_sizeBound269 = add i64 %cusan_alignedPtrInt265, %cusan_exactSize267, !dbg !148
  %cusan_isInvalid270 = icmp ugt i64 %cusan_bound268, %cusan_sizeBound269, !dbg !148
  %cusan_accessOff271 = sub i64 %cusan_rawPtrInt249, %cusan_alignedPtrInt265, !dbg !148
  %cusan_isInvalidLeft272 = icmp slt i64 %cusan_accessOff271, 8, !dbg !148
  %cusan_isInvalid273 = or i1 %cusan_isInvalid270, %cusan_isInvalidLeft272, !dbg !148
  %cusan_isInvalidFinal274 = or i1 %cusan_isInvalid273, %cusan_isInvalidPtr248, !dbg !148
  %cusan_isInvalidOrEpoch275 = or i1 %cusan_isInvalidFinal274, %cusan_isEpochInvalidOrPtr259, !dbg !148
  br i1 %cusan_isInvalidOrEpoch275, label %cusan_warn276, label %mem.cont277, !dbg !148, !prof !18

mem.cont277:                                      ; preds = %cusan_warn276, %mem.cont246
  store float %59, ptr %cusan_rawPtr250, align 4, !dbg !148, !tbaa !30, !cusan_instrumented !13
  %60 = add i32 %36, %49
  %61 = sext i32 %60 to i64, !dbg !144
  %62 = getelementptr inbounds float, ptr %3, i64 %61, !dbg !144
  %cusan_origPtrInt59 = ptrtoint ptr %3 to i64, !dbg !144
  %cusan_gepPtrInt60 = ptrtoint ptr %62 to i64, !dbg !144
  %cusan_isLocalShifted61 = lshr i64 %cusan_origPtrInt59, 48, !dbg !144
  %cusan_isLocal62 = and i64 %cusan_isLocalShifted61, 1, !dbg !144
  %cusan_dynOff63 = mul i64 %cusan_isLocal62, 8, !dbg !144
  %cusan_dynOff64 = add i64 %cusan_dynOff63, 41, !dbg !144
  %cusan_tagPart65 = lshr i64 %cusan_origPtrInt59, %cusan_dynOff64, !dbg !144
  %cusan_tag66 = and i64 %cusan_tagPart65, 63, !dbg !144
  %cusan_shiftBaseSize67 = add i64 %cusan_tag66, 3, !dbg !144
  %cusan_leastBits68 = xor i64 %cusan_origPtrInt59, %cusan_gepPtrInt60, !dbg !144
  %cusan_isInvalid69 = lshr i64 %cusan_leastBits68, %cusan_shiftBaseSize67, !dbg !144
  %cusan_isInvalidCmp70 = icmp ugt i64 %cusan_isInvalid69, 0, !dbg !144
  %cusan_isInvalidZExt71 = zext i1 %cusan_isInvalidCmp70 to i64, !dbg !144
  %cusan_isInvalidShifted72 = shl i64 %cusan_isInvalidZExt71, 63, !dbg !144
  %cusan_newGEPInt73 = or i64 %cusan_gepPtrInt60, %cusan_isInvalidShifted72, !dbg !144
  %cusan_newGEP74 = inttoptr i64 %cusan_newGEPInt73 to ptr, !dbg !144
  %cusan_ptrInt278 = ptrtoint ptr %cusan_newGEP74 to i64, !dbg !144
  %cusan_isInvalidPtr279 = icmp uge i64 %cusan_ptrInt278, -9223372036854775808, !dbg !144
  %cusan_rawPtrInt280 = and i64 %cusan_ptrInt278, -1152640029630136321, !dbg !144
  %cusan_rawPtr281 = inttoptr i64 %cusan_rawPtrInt280 to ptr, !dbg !144
  %cusan_isLocalShifted282 = lshr i64 %cusan_ptrInt278, 48, !dbg !144
  %cusan_isLocal283 = and i64 %cusan_isLocalShifted282, 1, !dbg !144
  %cusan_dynOff284 = mul i64 %cusan_isLocal283, 8, !dbg !144
  %cusan_dynOff285 = add i64 %cusan_dynOff284, 41, !dbg !144
  %cusan_ptrEpoch286 = lshr i64 %cusan_ptrInt278, 54, !dbg !144
  %cusan_ptrEpochCast287 = trunc i64 %cusan_ptrEpoch286 to i8, !dbg !144
  %cusan_isEpochInvalid288 = icmp ugt i8 %cusan_ptrEpochCast287, %cusan_epochRem, !dbg !144
  %cusan_isLocali1289 = trunc i64 %cusan_isLocal283 to i1, !dbg !144
  %cusan_isEpochInvalidOrPtr290 = and i1 %cusan_isEpochInvalid288, %cusan_isLocali1289, !dbg !144
  %cusan_tagPart291 = lshr i64 %cusan_ptrInt278, %cusan_dynOff285, !dbg !144
  %cusan_tag292 = and i64 %cusan_tagPart291, 63, !dbg !144
  %cusan_alignMask293 = shl i64 8, %cusan_tag292, !dbg !144
  %cusan_alignMask294 = sub i64 %cusan_alignMask293, 1, !dbg !144
  %cusan_alignMask295 = xor i64 %cusan_alignMask294, -1, !dbg !144
  %cusan_alignedPtrInt296 = and i64 %cusan_rawPtrInt280, %cusan_alignMask295, !dbg !144
  %cusan_alignedPtr297 = inttoptr i64 %cusan_alignedPtrInt296 to ptr, !dbg !144
  %cusan_exactSize298 = load i64, ptr %cusan_alignedPtr297, align 8, !dbg !144
  %cusan_bound299 = add i64 %cusan_rawPtrInt280, 4, !dbg !144
  %cusan_sizeBound300 = add i64 %cusan_alignedPtrInt296, %cusan_exactSize298, !dbg !144
  %cusan_isInvalid301 = icmp ugt i64 %cusan_bound299, %cusan_sizeBound300, !dbg !144
  %cusan_accessOff302 = sub i64 %cusan_rawPtrInt280, %cusan_alignedPtrInt296, !dbg !144
  %cusan_isInvalidLeft303 = icmp slt i64 %cusan_accessOff302, 8, !dbg !144
  %cusan_isInvalid304 = or i1 %cusan_isInvalid301, %cusan_isInvalidLeft303, !dbg !144
  %cusan_isInvalidFinal305 = or i1 %cusan_isInvalid304, %cusan_isInvalidPtr279, !dbg !144
  %cusan_isInvalidOrEpoch306 = or i1 %cusan_isInvalidFinal305, %cusan_isEpochInvalidOrPtr290, !dbg !144
  br i1 %cusan_isInvalidOrEpoch306, label %cusan_warn307, label %mem.cont308, !dbg !144, !prof !18

mem.cont308:                                      ; preds = %cusan_warn307, %mem.cont277
  %63 = load float, ptr %cusan_rawPtr281, align 4, !dbg !144, !tbaa !30, !cusan_instrumented !13
  %64 = add i32 %45, %49
  %65 = sext i32 %64 to i64, !dbg !146
  %66 = getelementptr inbounds float, ptr %3, i64 %65, !dbg !146
  %cusan_origPtrInt75 = ptrtoint ptr %3 to i64, !dbg !146
  %cusan_gepPtrInt76 = ptrtoint ptr %66 to i64, !dbg !146
  %cusan_isLocalShifted77 = lshr i64 %cusan_origPtrInt75, 48, !dbg !146
  %cusan_isLocal78 = and i64 %cusan_isLocalShifted77, 1, !dbg !146
  %cusan_dynOff79 = mul i64 %cusan_isLocal78, 8, !dbg !146
  %cusan_dynOff80 = add i64 %cusan_dynOff79, 41, !dbg !146
  %cusan_tagPart81 = lshr i64 %cusan_origPtrInt75, %cusan_dynOff80, !dbg !146
  %cusan_tag82 = and i64 %cusan_tagPart81, 63, !dbg !146
  %cusan_shiftBaseSize83 = add i64 %cusan_tag82, 3, !dbg !146
  %cusan_leastBits84 = xor i64 %cusan_origPtrInt75, %cusan_gepPtrInt76, !dbg !146
  %cusan_isInvalid85 = lshr i64 %cusan_leastBits84, %cusan_shiftBaseSize83, !dbg !146
  %cusan_isInvalidCmp86 = icmp ugt i64 %cusan_isInvalid85, 0, !dbg !146
  %cusan_isInvalidZExt87 = zext i1 %cusan_isInvalidCmp86 to i64, !dbg !146
  %cusan_isInvalidShifted88 = shl i64 %cusan_isInvalidZExt87, 63, !dbg !146
  %cusan_newGEPInt89 = or i64 %cusan_gepPtrInt76, %cusan_isInvalidShifted88, !dbg !146
  %cusan_newGEP90 = inttoptr i64 %cusan_newGEPInt89 to ptr, !dbg !146
  %cusan_ptrInt309 = ptrtoint ptr %cusan_newGEP90 to i64, !dbg !146
  %cusan_isInvalidPtr310 = icmp uge i64 %cusan_ptrInt309, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt311 = and i64 %cusan_ptrInt309, -1152640029630136321, !dbg !146
  %cusan_rawPtr312 = inttoptr i64 %cusan_rawPtrInt311 to ptr, !dbg !146
  %cusan_isLocalShifted313 = lshr i64 %cusan_ptrInt309, 48, !dbg !146
  %cusan_isLocal314 = and i64 %cusan_isLocalShifted313, 1, !dbg !146
  %cusan_dynOff315 = mul i64 %cusan_isLocal314, 8, !dbg !146
  %cusan_dynOff316 = add i64 %cusan_dynOff315, 41, !dbg !146
  %cusan_ptrEpoch317 = lshr i64 %cusan_ptrInt309, 54, !dbg !146
  %cusan_ptrEpochCast318 = trunc i64 %cusan_ptrEpoch317 to i8, !dbg !146
  %cusan_isEpochInvalid319 = icmp ugt i8 %cusan_ptrEpochCast318, %cusan_epochRem, !dbg !146
  %cusan_isLocali1320 = trunc i64 %cusan_isLocal314 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr321 = and i1 %cusan_isEpochInvalid319, %cusan_isLocali1320, !dbg !146
  %cusan_tagPart322 = lshr i64 %cusan_ptrInt309, %cusan_dynOff316, !dbg !146
  %cusan_tag323 = and i64 %cusan_tagPart322, 63, !dbg !146
  %cusan_alignMask324 = shl i64 8, %cusan_tag323, !dbg !146
  %cusan_alignMask325 = sub i64 %cusan_alignMask324, 1, !dbg !146
  %cusan_alignMask326 = xor i64 %cusan_alignMask325, -1, !dbg !146
  %cusan_alignedPtrInt327 = and i64 %cusan_rawPtrInt311, %cusan_alignMask326, !dbg !146
  %cusan_alignedPtr328 = inttoptr i64 %cusan_alignedPtrInt327 to ptr, !dbg !146
  %cusan_exactSize329 = load i64, ptr %cusan_alignedPtr328, align 8, !dbg !146
  %cusan_bound330 = add i64 %cusan_rawPtrInt311, 4, !dbg !146
  %cusan_sizeBound331 = add i64 %cusan_alignedPtrInt327, %cusan_exactSize329, !dbg !146
  %cusan_isInvalid332 = icmp ugt i64 %cusan_bound330, %cusan_sizeBound331, !dbg !146
  %cusan_accessOff333 = sub i64 %cusan_rawPtrInt311, %cusan_alignedPtrInt327, !dbg !146
  %cusan_isInvalidLeft334 = icmp slt i64 %cusan_accessOff333, 8, !dbg !146
  %cusan_isInvalid335 = or i1 %cusan_isInvalid332, %cusan_isInvalidLeft334, !dbg !146
  %cusan_isInvalidFinal336 = or i1 %cusan_isInvalid335, %cusan_isInvalidPtr310, !dbg !146
  %cusan_isInvalidOrEpoch337 = or i1 %cusan_isInvalidFinal336, %cusan_isEpochInvalidOrPtr321, !dbg !146
  br i1 %cusan_isInvalidOrEpoch337, label %cusan_warn338, label %mem.cont339, !dbg !146, !prof !18

mem.cont339:                                      ; preds = %cusan_warn338, %mem.cont308
  %67 = load float, ptr %cusan_rawPtr312, align 4, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %68 = fmul contract float %63, %67, !dbg !147
  %69 = fadd contract float %59, %68, !dbg !148
  %cusan_ptrInt340 = ptrtoint ptr %42 to i64, !dbg !148
  %cusan_isInvalidPtr341 = icmp uge i64 %cusan_ptrInt340, -9223372036854775808, !dbg !148
  %cusan_rawPtrInt342 = and i64 %cusan_ptrInt340, -1152640029630136321, !dbg !148
  %cusan_rawPtr343 = inttoptr i64 %cusan_rawPtrInt342 to ptr, !dbg !148
  %cusan_isLocalShifted344 = lshr i64 %cusan_ptrInt340, 48, !dbg !148
  %cusan_isLocal345 = and i64 %cusan_isLocalShifted344, 1, !dbg !148
  %cusan_dynOff346 = mul i64 %cusan_isLocal345, 8, !dbg !148
  %cusan_dynOff347 = add i64 %cusan_dynOff346, 41, !dbg !148
  %cusan_ptrEpoch348 = lshr i64 %cusan_ptrInt340, 54, !dbg !148
  %cusan_ptrEpochCast349 = trunc i64 %cusan_ptrEpoch348 to i8, !dbg !148
  %cusan_isEpochInvalid350 = icmp ugt i8 %cusan_ptrEpochCast349, %cusan_epochRem, !dbg !148
  %cusan_isLocali1351 = trunc i64 %cusan_isLocal345 to i1, !dbg !148
  %cusan_isEpochInvalidOrPtr352 = and i1 %cusan_isEpochInvalid350, %cusan_isLocali1351, !dbg !148
  %cusan_tagPart353 = lshr i64 %cusan_ptrInt340, %cusan_dynOff347, !dbg !148
  %cusan_tag354 = and i64 %cusan_tagPart353, 63, !dbg !148
  %cusan_alignMask355 = shl i64 8, %cusan_tag354, !dbg !148
  %cusan_alignMask356 = sub i64 %cusan_alignMask355, 1, !dbg !148
  %cusan_alignMask357 = xor i64 %cusan_alignMask356, -1, !dbg !148
  %cusan_alignedPtrInt358 = and i64 %cusan_rawPtrInt342, %cusan_alignMask357, !dbg !148
  %cusan_alignedPtr359 = inttoptr i64 %cusan_alignedPtrInt358 to ptr, !dbg !148
  %cusan_exactSize360 = load i64, ptr %cusan_alignedPtr359, align 8, !dbg !148
  %cusan_bound361 = add i64 %cusan_rawPtrInt342, 4, !dbg !148
  %cusan_sizeBound362 = add i64 %cusan_alignedPtrInt358, %cusan_exactSize360, !dbg !148
  %cusan_isInvalid363 = icmp ugt i64 %cusan_bound361, %cusan_sizeBound362, !dbg !148
  %cusan_accessOff364 = sub i64 %cusan_rawPtrInt342, %cusan_alignedPtrInt358, !dbg !148
  %cusan_isInvalidLeft365 = icmp slt i64 %cusan_accessOff364, 8, !dbg !148
  %cusan_isInvalid366 = or i1 %cusan_isInvalid363, %cusan_isInvalidLeft365, !dbg !148
  %cusan_isInvalidFinal367 = or i1 %cusan_isInvalid366, %cusan_isInvalidPtr341, !dbg !148
  %cusan_isInvalidOrEpoch368 = or i1 %cusan_isInvalidFinal367, %cusan_isEpochInvalidOrPtr352, !dbg !148
  br i1 %cusan_isInvalidOrEpoch368, label %cusan_warn369, label %mem.cont370, !dbg !148, !prof !18

mem.cont370:                                      ; preds = %cusan_warn369, %mem.cont339
  store float %69, ptr %cusan_rawPtr343, align 4, !dbg !148, !tbaa !30, !cusan_instrumented !13
  %70 = add nuw i32 %48, 2, !dbg !149
  %71 = icmp eq i32 %70, %35, !dbg !141
  br i1 %71, label %72, label %46, !dbg !141, !llvm.loop !150

72:                                               ; preds = %mem.cont370
  %.lcssa9 = phi float [ %69, %mem.cont370 ], !dbg !148
  %.lcssa = phi i32 [ %70, %mem.cont370 ], !dbg !149
  %73 = mul nuw nsw i32 %.lcssa, 20480, !dbg !142
  br label %74, !dbg !141

74:                                               ; preds = %72, %43
  %75 = phi float [ poison, %43 ], [ %.lcssa9, %72 ]
  %76 = phi float [ 0.000000e+00, %43 ], [ %.lcssa9, %72 ]
  %77 = phi i32 [ 0, %43 ], [ %73, %72 ]
  br i1 %37, label %89, label %78, !dbg !141

78:                                               ; preds = %74
  %79 = add nsw i32 %77, %21, !dbg !143
  %80 = sext i32 %79 to i64, !dbg !144
  %81 = getelementptr inbounds float, ptr %3, i64 %80, !dbg !144
  %cusan_origPtrInt91 = ptrtoint ptr %3 to i64, !dbg !144
  %cusan_gepPtrInt92 = ptrtoint ptr %81 to i64, !dbg !144
  %cusan_isLocalShifted93 = lshr i64 %cusan_origPtrInt91, 48, !dbg !144
  %cusan_isLocal94 = and i64 %cusan_isLocalShifted93, 1, !dbg !144
  %cusan_dynOff95 = mul i64 %cusan_isLocal94, 8, !dbg !144
  %cusan_dynOff96 = add i64 %cusan_dynOff95, 41, !dbg !144
  %cusan_tagPart97 = lshr i64 %cusan_origPtrInt91, %cusan_dynOff96, !dbg !144
  %cusan_tag98 = and i64 %cusan_tagPart97, 63, !dbg !144
  %cusan_shiftBaseSize99 = add i64 %cusan_tag98, 3, !dbg !144
  %cusan_leastBits100 = xor i64 %cusan_origPtrInt91, %cusan_gepPtrInt92, !dbg !144
  %cusan_isInvalid101 = lshr i64 %cusan_leastBits100, %cusan_shiftBaseSize99, !dbg !144
  %cusan_isInvalidCmp102 = icmp ugt i64 %cusan_isInvalid101, 0, !dbg !144
  %cusan_isInvalidZExt103 = zext i1 %cusan_isInvalidCmp102 to i64, !dbg !144
  %cusan_isInvalidShifted104 = shl i64 %cusan_isInvalidZExt103, 63, !dbg !144
  %cusan_newGEPInt105 = or i64 %cusan_gepPtrInt92, %cusan_isInvalidShifted104, !dbg !144
  %cusan_newGEP106 = inttoptr i64 %cusan_newGEPInt105 to ptr, !dbg !144
  %cusan_ptrInt371 = ptrtoint ptr %cusan_newGEP106 to i64, !dbg !144
  %cusan_isInvalidPtr372 = icmp uge i64 %cusan_ptrInt371, -9223372036854775808, !dbg !144
  %cusan_rawPtrInt373 = and i64 %cusan_ptrInt371, -1152640029630136321, !dbg !144
  %cusan_rawPtr374 = inttoptr i64 %cusan_rawPtrInt373 to ptr, !dbg !144
  %cusan_isLocalShifted375 = lshr i64 %cusan_ptrInt371, 48, !dbg !144
  %cusan_isLocal376 = and i64 %cusan_isLocalShifted375, 1, !dbg !144
  %cusan_dynOff377 = mul i64 %cusan_isLocal376, 8, !dbg !144
  %cusan_dynOff378 = add i64 %cusan_dynOff377, 41, !dbg !144
  %cusan_ptrEpoch379 = lshr i64 %cusan_ptrInt371, 54, !dbg !144
  %cusan_ptrEpochCast380 = trunc i64 %cusan_ptrEpoch379 to i8, !dbg !144
  %cusan_isEpochInvalid381 = icmp ugt i8 %cusan_ptrEpochCast380, %cusan_epochRem, !dbg !144
  %cusan_isLocali1382 = trunc i64 %cusan_isLocal376 to i1, !dbg !144
  %cusan_isEpochInvalidOrPtr383 = and i1 %cusan_isEpochInvalid381, %cusan_isLocali1382, !dbg !144
  %cusan_tagPart384 = lshr i64 %cusan_ptrInt371, %cusan_dynOff378, !dbg !144
  %cusan_tag385 = and i64 %cusan_tagPart384, 63, !dbg !144
  %cusan_alignMask386 = shl i64 8, %cusan_tag385, !dbg !144
  %cusan_alignMask387 = sub i64 %cusan_alignMask386, 1, !dbg !144
  %cusan_alignMask388 = xor i64 %cusan_alignMask387, -1, !dbg !144
  %cusan_alignedPtrInt389 = and i64 %cusan_rawPtrInt373, %cusan_alignMask388, !dbg !144
  %cusan_alignedPtr390 = inttoptr i64 %cusan_alignedPtrInt389 to ptr, !dbg !144
  %cusan_exactSize391 = load i64, ptr %cusan_alignedPtr390, align 8, !dbg !144
  %cusan_bound392 = add i64 %cusan_rawPtrInt373, 4, !dbg !144
  %cusan_sizeBound393 = add i64 %cusan_alignedPtrInt389, %cusan_exactSize391, !dbg !144
  %cusan_isInvalid394 = icmp ugt i64 %cusan_bound392, %cusan_sizeBound393, !dbg !144
  %cusan_accessOff395 = sub i64 %cusan_rawPtrInt373, %cusan_alignedPtrInt389, !dbg !144
  %cusan_isInvalidLeft396 = icmp slt i64 %cusan_accessOff395, 8, !dbg !144
  %cusan_isInvalid397 = or i1 %cusan_isInvalid394, %cusan_isInvalidLeft396, !dbg !144
  %cusan_isInvalidFinal398 = or i1 %cusan_isInvalid397, %cusan_isInvalidPtr372, !dbg !144
  %cusan_isInvalidOrEpoch399 = or i1 %cusan_isInvalidFinal398, %cusan_isEpochInvalidOrPtr383, !dbg !144
  br i1 %cusan_isInvalidOrEpoch399, label %cusan_warn400, label %mem.cont401, !dbg !144, !prof !18

mem.cont401:                                      ; preds = %cusan_warn400, %78
  %82 = load float, ptr %cusan_rawPtr374, align 4, !dbg !144, !tbaa !30, !cusan_instrumented !13
  %83 = add nsw i32 %77, %39, !dbg !145
  %84 = sext i32 %83 to i64, !dbg !146
  %85 = getelementptr inbounds float, ptr %3, i64 %84, !dbg !146
  %cusan_origPtrInt107 = ptrtoint ptr %3 to i64, !dbg !146
  %cusan_gepPtrInt108 = ptrtoint ptr %85 to i64, !dbg !146
  %cusan_isLocalShifted109 = lshr i64 %cusan_origPtrInt107, 48, !dbg !146
  %cusan_isLocal110 = and i64 %cusan_isLocalShifted109, 1, !dbg !146
  %cusan_dynOff111 = mul i64 %cusan_isLocal110, 8, !dbg !146
  %cusan_dynOff112 = add i64 %cusan_dynOff111, 41, !dbg !146
  %cusan_tagPart113 = lshr i64 %cusan_origPtrInt107, %cusan_dynOff112, !dbg !146
  %cusan_tag114 = and i64 %cusan_tagPart113, 63, !dbg !146
  %cusan_shiftBaseSize115 = add i64 %cusan_tag114, 3, !dbg !146
  %cusan_leastBits116 = xor i64 %cusan_origPtrInt107, %cusan_gepPtrInt108, !dbg !146
  %cusan_isInvalid117 = lshr i64 %cusan_leastBits116, %cusan_shiftBaseSize115, !dbg !146
  %cusan_isInvalidCmp118 = icmp ugt i64 %cusan_isInvalid117, 0, !dbg !146
  %cusan_isInvalidZExt119 = zext i1 %cusan_isInvalidCmp118 to i64, !dbg !146
  %cusan_isInvalidShifted120 = shl i64 %cusan_isInvalidZExt119, 63, !dbg !146
  %cusan_newGEPInt121 = or i64 %cusan_gepPtrInt108, %cusan_isInvalidShifted120, !dbg !146
  %cusan_newGEP122 = inttoptr i64 %cusan_newGEPInt121 to ptr, !dbg !146
  %cusan_ptrInt402 = ptrtoint ptr %cusan_newGEP122 to i64, !dbg !146
  %cusan_isInvalidPtr403 = icmp uge i64 %cusan_ptrInt402, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt404 = and i64 %cusan_ptrInt402, -1152640029630136321, !dbg !146
  %cusan_rawPtr405 = inttoptr i64 %cusan_rawPtrInt404 to ptr, !dbg !146
  %cusan_isLocalShifted406 = lshr i64 %cusan_ptrInt402, 48, !dbg !146
  %cusan_isLocal407 = and i64 %cusan_isLocalShifted406, 1, !dbg !146
  %cusan_dynOff408 = mul i64 %cusan_isLocal407, 8, !dbg !146
  %cusan_dynOff409 = add i64 %cusan_dynOff408, 41, !dbg !146
  %cusan_ptrEpoch410 = lshr i64 %cusan_ptrInt402, 54, !dbg !146
  %cusan_ptrEpochCast411 = trunc i64 %cusan_ptrEpoch410 to i8, !dbg !146
  %cusan_isEpochInvalid412 = icmp ugt i8 %cusan_ptrEpochCast411, %cusan_epochRem, !dbg !146
  %cusan_isLocali1413 = trunc i64 %cusan_isLocal407 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr414 = and i1 %cusan_isEpochInvalid412, %cusan_isLocali1413, !dbg !146
  %cusan_tagPart415 = lshr i64 %cusan_ptrInt402, %cusan_dynOff409, !dbg !146
  %cusan_tag416 = and i64 %cusan_tagPart415, 63, !dbg !146
  %cusan_alignMask417 = shl i64 8, %cusan_tag416, !dbg !146
  %cusan_alignMask418 = sub i64 %cusan_alignMask417, 1, !dbg !146
  %cusan_alignMask419 = xor i64 %cusan_alignMask418, -1, !dbg !146
  %cusan_alignedPtrInt420 = and i64 %cusan_rawPtrInt404, %cusan_alignMask419, !dbg !146
  %cusan_alignedPtr421 = inttoptr i64 %cusan_alignedPtrInt420 to ptr, !dbg !146
  %cusan_exactSize422 = load i64, ptr %cusan_alignedPtr421, align 8, !dbg !146
  %cusan_bound423 = add i64 %cusan_rawPtrInt404, 4, !dbg !146
  %cusan_sizeBound424 = add i64 %cusan_alignedPtrInt420, %cusan_exactSize422, !dbg !146
  %cusan_isInvalid425 = icmp ugt i64 %cusan_bound423, %cusan_sizeBound424, !dbg !146
  %cusan_accessOff426 = sub i64 %cusan_rawPtrInt404, %cusan_alignedPtrInt420, !dbg !146
  %cusan_isInvalidLeft427 = icmp slt i64 %cusan_accessOff426, 8, !dbg !146
  %cusan_isInvalid428 = or i1 %cusan_isInvalid425, %cusan_isInvalidLeft427, !dbg !146
  %cusan_isInvalidFinal429 = or i1 %cusan_isInvalid428, %cusan_isInvalidPtr403, !dbg !146
  %cusan_isInvalidOrEpoch430 = or i1 %cusan_isInvalidFinal429, %cusan_isEpochInvalidOrPtr414, !dbg !146
  br i1 %cusan_isInvalidOrEpoch430, label %cusan_warn431, label %mem.cont432, !dbg !146, !prof !18

mem.cont432:                                      ; preds = %cusan_warn431, %mem.cont401
  %86 = load float, ptr %cusan_rawPtr405, align 4, !dbg !146, !tbaa !30, !cusan_instrumented !13
  %87 = fmul contract float %82, %86, !dbg !147
  %88 = fadd contract float %76, %87, !dbg !148
  %cusan_ptrInt433 = ptrtoint ptr %cusan_newGEP26 to i64, !dbg !148
  %cusan_isInvalidPtr434 = icmp uge i64 %cusan_ptrInt433, -9223372036854775808, !dbg !148
  %cusan_rawPtrInt435 = and i64 %cusan_ptrInt433, -1152640029630136321, !dbg !148
  %cusan_rawPtr436 = inttoptr i64 %cusan_rawPtrInt435 to ptr, !dbg !148
  %cusan_isLocalShifted437 = lshr i64 %cusan_ptrInt433, 48, !dbg !148
  %cusan_isLocal438 = and i64 %cusan_isLocalShifted437, 1, !dbg !148
  %cusan_dynOff439 = mul i64 %cusan_isLocal438, 8, !dbg !148
  %cusan_dynOff440 = add i64 %cusan_dynOff439, 41, !dbg !148
  %cusan_ptrEpoch441 = lshr i64 %cusan_ptrInt433, 54, !dbg !148
  %cusan_ptrEpochCast442 = trunc i64 %cusan_ptrEpoch441 to i8, !dbg !148
  %cusan_isEpochInvalid443 = icmp ugt i8 %cusan_ptrEpochCast442, %cusan_epochRem, !dbg !148
  %cusan_isLocali1444 = trunc i64 %cusan_isLocal438 to i1, !dbg !148
  %cusan_isEpochInvalidOrPtr445 = and i1 %cusan_isEpochInvalid443, %cusan_isLocali1444, !dbg !148
  %cusan_tagPart446 = lshr i64 %cusan_ptrInt433, %cusan_dynOff440, !dbg !148
  %cusan_tag447 = and i64 %cusan_tagPart446, 63, !dbg !148
  %cusan_alignMask448 = shl i64 8, %cusan_tag447, !dbg !148
  %cusan_alignMask449 = sub i64 %cusan_alignMask448, 1, !dbg !148
  %cusan_alignMask450 = xor i64 %cusan_alignMask449, -1, !dbg !148
  %cusan_alignedPtrInt451 = and i64 %cusan_rawPtrInt435, %cusan_alignMask450, !dbg !148
  %cusan_alignedPtr452 = inttoptr i64 %cusan_alignedPtrInt451 to ptr, !dbg !148
  %cusan_exactSize453 = load i64, ptr %cusan_alignedPtr452, align 8, !dbg !148
  %cusan_bound454 = add i64 %cusan_rawPtrInt435, 4, !dbg !148
  %cusan_sizeBound455 = add i64 %cusan_alignedPtrInt451, %cusan_exactSize453, !dbg !148
  %cusan_isInvalid456 = icmp ugt i64 %cusan_bound454, %cusan_sizeBound455, !dbg !148
  %cusan_accessOff457 = sub i64 %cusan_rawPtrInt435, %cusan_alignedPtrInt451, !dbg !148
  %cusan_isInvalidLeft458 = icmp slt i64 %cusan_accessOff457, 8, !dbg !148
  %cusan_isInvalid459 = or i1 %cusan_isInvalid456, %cusan_isInvalidLeft458, !dbg !148
  %cusan_isInvalidFinal460 = or i1 %cusan_isInvalid459, %cusan_isInvalidPtr434, !dbg !148
  %cusan_isInvalidOrEpoch461 = or i1 %cusan_isInvalidFinal460, %cusan_isEpochInvalidOrPtr445, !dbg !148
  br i1 %cusan_isInvalidOrEpoch461, label %cusan_warn462, label %mem.cont463, !dbg !148, !prof !18

mem.cont463:                                      ; preds = %cusan_warn462, %mem.cont432
  store float %88, ptr %cusan_rawPtr436, align 4, !dbg !148, !tbaa !30, !cusan_instrumented !13
  br label %89, !dbg !152

89:                                               ; preds = %mem.cont463, %74, %mem.cont184
  %90 = phi float [ 0.000000e+00, %mem.cont184 ], [ %75, %74 ], [ %88, %mem.cont463 ], !dbg !153
  %91 = mul nsw i32 %39, 20480, !dbg !152
  %92 = add nsw i32 %91, %21, !dbg !154
  %93 = sext i32 %92 to i64, !dbg !155
  %94 = getelementptr inbounds float, ptr %2, i64 %93, !dbg !155
  %cusan_origPtrInt123 = ptrtoint ptr %2 to i64, !dbg !156
  %cusan_gepPtrInt124 = ptrtoint ptr %94 to i64, !dbg !156
  %cusan_isLocalShifted125 = lshr i64 %cusan_origPtrInt123, 48, !dbg !156
  %cusan_isLocal126 = and i64 %cusan_isLocalShifted125, 1, !dbg !156
  %cusan_dynOff127 = mul i64 %cusan_isLocal126, 8, !dbg !156
  %cusan_dynOff128 = add i64 %cusan_dynOff127, 41, !dbg !156
  %cusan_tagPart129 = lshr i64 %cusan_origPtrInt123, %cusan_dynOff128, !dbg !156
  %cusan_tag130 = and i64 %cusan_tagPart129, 63, !dbg !156
  %cusan_shiftBaseSize131 = add i64 %cusan_tag130, 3, !dbg !156
  %cusan_leastBits132 = xor i64 %cusan_origPtrInt123, %cusan_gepPtrInt124, !dbg !156
  %cusan_isInvalid133 = lshr i64 %cusan_leastBits132, %cusan_shiftBaseSize131, !dbg !156
  %cusan_isInvalidCmp134 = icmp ugt i64 %cusan_isInvalid133, 0, !dbg !156
  %cusan_isInvalidZExt135 = zext i1 %cusan_isInvalidCmp134 to i64, !dbg !156
  %cusan_isInvalidShifted136 = shl i64 %cusan_isInvalidZExt135, 63, !dbg !156
  %cusan_newGEPInt137 = or i64 %cusan_gepPtrInt124, %cusan_isInvalidShifted136, !dbg !156
  %cusan_newGEP138 = inttoptr i64 %cusan_newGEPInt137 to ptr, !dbg !156
  %cusan_ptrInt464 = ptrtoint ptr %cusan_newGEP138 to i64, !dbg !156
  %cusan_isInvalidPtr465 = icmp uge i64 %cusan_ptrInt464, -9223372036854775808, !dbg !156
  %cusan_rawPtrInt466 = and i64 %cusan_ptrInt464, -1152640029630136321, !dbg !156
  %cusan_rawPtr467 = inttoptr i64 %cusan_rawPtrInt466 to ptr, !dbg !156
  %cusan_isLocalShifted468 = lshr i64 %cusan_ptrInt464, 48, !dbg !156
  %cusan_isLocal469 = and i64 %cusan_isLocalShifted468, 1, !dbg !156
  %cusan_dynOff470 = mul i64 %cusan_isLocal469, 8, !dbg !156
  %cusan_dynOff471 = add i64 %cusan_dynOff470, 41, !dbg !156
  %cusan_ptrEpoch472 = lshr i64 %cusan_ptrInt464, 54, !dbg !156
  %cusan_ptrEpochCast473 = trunc i64 %cusan_ptrEpoch472 to i8, !dbg !156
  %cusan_isEpochInvalid474 = icmp ugt i8 %cusan_ptrEpochCast473, %cusan_epochRem, !dbg !156
  %cusan_isLocali1475 = trunc i64 %cusan_isLocal469 to i1, !dbg !156
  %cusan_isEpochInvalidOrPtr476 = and i1 %cusan_isEpochInvalid474, %cusan_isLocali1475, !dbg !156
  %cusan_tagPart477 = lshr i64 %cusan_ptrInt464, %cusan_dynOff471, !dbg !156
  %cusan_tag478 = and i64 %cusan_tagPart477, 63, !dbg !156
  %cusan_alignMask479 = shl i64 8, %cusan_tag478, !dbg !156
  %cusan_alignMask480 = sub i64 %cusan_alignMask479, 1, !dbg !156
  %cusan_alignMask481 = xor i64 %cusan_alignMask480, -1, !dbg !156
  %cusan_alignedPtrInt482 = and i64 %cusan_rawPtrInt466, %cusan_alignMask481, !dbg !156
  %cusan_alignedPtr483 = inttoptr i64 %cusan_alignedPtrInt482 to ptr, !dbg !156
  %cusan_exactSize484 = load i64, ptr %cusan_alignedPtr483, align 8, !dbg !156
  %cusan_bound485 = add i64 %cusan_rawPtrInt466, 4, !dbg !156
  %cusan_sizeBound486 = add i64 %cusan_alignedPtrInt482, %cusan_exactSize484, !dbg !156
  %cusan_isInvalid487 = icmp ugt i64 %cusan_bound485, %cusan_sizeBound486, !dbg !156
  %cusan_accessOff488 = sub i64 %cusan_rawPtrInt466, %cusan_alignedPtrInt482, !dbg !156
  %cusan_isInvalidLeft489 = icmp slt i64 %cusan_accessOff488, 8, !dbg !156
  %cusan_isInvalid490 = or i1 %cusan_isInvalid487, %cusan_isInvalidLeft489, !dbg !156
  %cusan_isInvalidFinal491 = or i1 %cusan_isInvalid490, %cusan_isInvalidPtr465, !dbg !156
  %cusan_isInvalidOrEpoch492 = or i1 %cusan_isInvalidFinal491, %cusan_isEpochInvalidOrPtr476, !dbg !156
  br i1 %cusan_isInvalidOrEpoch492, label %cusan_warn493, label %mem.cont494, !dbg !156, !prof !18

mem.cont494:                                      ; preds = %cusan_warn493, %89
  store float %90, ptr %cusan_rawPtr467, align 4, !dbg !156, !tbaa !30, !cusan_instrumented !13
  %95 = add nsw i32 %39, 1, !dbg !135
  %96 = icmp slt i32 %95, %0, !dbg !136
  br i1 %96, label %38, label %.loopexit.loopexit, !dbg !137, !llvm.loop !157

.loopexit.loopexit:                               ; preds = %mem.cont494
  br label %.loopexit, !dbg !159

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont153, %mem.cont
  ret void, !dbg !159

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !13
  br label %mem.cont, !dbg !121

cusan_warn152:                                    ; preds = %24
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !134, !cusan_instrumented !13
  br label %mem.cont153, !dbg !134

cusan_warn183:                                    ; preds = %38
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !140, !cusan_instrumented !13
  br label %mem.cont184, !dbg !140

cusan_warn214:                                    ; preds = %46
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !144, !cusan_instrumented !13
  br label %mem.cont215, !dbg !144

cusan_warn245:                                    ; preds = %mem.cont215
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont246, !dbg !146

cusan_warn276:                                    ; preds = %mem.cont246
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !148, !cusan_instrumented !13
  br label %mem.cont277, !dbg !148

cusan_warn307:                                    ; preds = %mem.cont277
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !144, !cusan_instrumented !13
  br label %mem.cont308, !dbg !144

cusan_warn338:                                    ; preds = %mem.cont308
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont339, !dbg !146

cusan_warn369:                                    ; preds = %mem.cont339
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !148, !cusan_instrumented !13
  br label %mem.cont370, !dbg !148

cusan_warn400:                                    ; preds = %78
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !144, !cusan_instrumented !13
  br label %mem.cont401, !dbg !144

cusan_warn431:                                    ; preds = %mem.cont401
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont432, !dbg !146

cusan_warn462:                                    ; preds = %mem.cont432
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !148, !cusan_instrumented !13
  br label %mem.cont463, !dbg !148

cusan_warn493:                                    ; preds = %89
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !156, !cusan_instrumented !13
  br label %mem.cont494, !dbg !156
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.f(float) #4

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #5 {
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
define void @cusan_dummy_warning() local_unnamed_addr #5 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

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
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #6

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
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
!7 = !DIFile(filename: "correlation.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/CORR")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "mean_kernel", scope: !7, file: !7, line: 129, type: !12, scopeLine: 129, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 130, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 130, column: 24, scope: !11)
!22 = !DILocation(line: 130, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 130, column: 37, scope: !11)
!26 = !DILocation(line: 130, column: 35, scope: !11)
!27 = !DILocation(line: 132, column: 9, scope: !11)
!28 = !DILocation(line: 133, column: 5, scope: !11)
!29 = !DILocation(line: 133, column: 13, scope: !11)
!30 = !{!31, !31, i64 0}
!31 = !{!"float", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !DILocation(line: 136, column: 19, scope: !11)
!35 = !DILocation(line: 136, column: 5, scope: !11)
!36 = !DILocation(line: 137, column: 25, scope: !11)
!37 = !DILocation(line: 137, column: 29, scope: !11)
!38 = !DILocation(line: 137, column: 18, scope: !11)
!39 = !DILocation(line: 137, column: 15, scope: !11)
!40 = !DILocation(line: 136, column: 29, scope: !11)
!41 = distinct !{!41, !35, !42, !43}
!42 = !DILocation(line: 138, column: 5, scope: !11)
!43 = !{!"llvm.loop.mustprogress"}
!44 = distinct !{!44, !45}
!45 = !{!"llvm.loop.unroll.disable"}
!46 = !DILocation(line: 140, column: 13, scope: !11)
!47 = !DILocation(line: 141, column: 3, scope: !11)
!48 = !DILocation(line: 142, column: 1, scope: !11)
!49 = distinct !DISubprogram(name: "std_kernel", scope: !7, file: !7, line: 144, type: !12, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!50 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !51)
!51 = distinct !DILocation(line: 146, column: 11, scope: !49)
!52 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !53)
!53 = distinct !DILocation(line: 146, column: 24, scope: !49)
!54 = !DILocation(line: 146, column: 22, scope: !49)
!55 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !56)
!56 = distinct !DILocation(line: 146, column: 37, scope: !49)
!57 = !DILocation(line: 146, column: 35, scope: !49)
!58 = !DILocation(line: 148, column: 9, scope: !49)
!59 = !DILocation(line: 149, column: 5, scope: !49)
!60 = !DILocation(line: 149, column: 12, scope: !49)
!61 = !DILocation(line: 152, column: 19, scope: !49)
!62 = !DILocation(line: 152, column: 5, scope: !49)
!63 = !DILocation(line: 153, column: 14, scope: !49)
!64 = !DILocation(line: 153, column: 25, scope: !49)
!65 = !DILocation(line: 153, column: 29, scope: !49)
!66 = !DILocation(line: 153, column: 18, scope: !49)
!67 = !DILocation(line: 153, column: 36, scope: !49)
!68 = !DILocation(line: 153, column: 34, scope: !49)
!69 = !DILocation(line: 153, column: 45, scope: !49)
!70 = !DILocation(line: 152, column: 29, scope: !49)
!71 = distinct !{!71, !62, !72, !43}
!72 = !DILocation(line: 154, column: 5, scope: !49)
!73 = !DILocation(line: 155, column: 12, scope: !49)
!74 = !DILocation(line: 318, column: 44, scope: !75, inlinedAt: !77)
!75 = distinct !DISubprogram(name: "sqrtf", scope: !76, file: !76, line: 318, type: !12, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!76 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!77 = distinct !DILocation(line: 174, column: 43, scope: !78, inlinedAt: !80)
!78 = distinct !DISubprogram(name: "sqrt", scope: !79, file: !79, line: 174, type: !12, scopeLine: 174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!79 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!80 = distinct !DILocation(line: 156, column: 14, scope: !49)
!81 = !DILocation(line: 157, column: 16, scope: !49)
!82 = !DILocation(line: 0, scope: !49)
!83 = !DILocation(line: 160, column: 3, scope: !49)
!84 = !DILocation(line: 161, column: 1, scope: !49)
!85 = distinct !DISubprogram(name: "reduce_kernel", scope: !7, file: !7, line: 163, type: !12, scopeLine: 164, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!86 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !87)
!87 = distinct !DILocation(line: 165, column: 11, scope: !85)
!88 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !89)
!89 = distinct !DILocation(line: 165, column: 24, scope: !85)
!90 = !DILocation(line: 165, column: 22, scope: !85)
!91 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !92)
!92 = distinct !DILocation(line: 165, column: 37, scope: !85)
!93 = !DILocation(line: 165, column: 35, scope: !85)
!94 = !DILocation(line: 67, column: 3, scope: !95, inlinedAt: !96)
!95 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!96 = distinct !DILocation(line: 166, column: 11, scope: !85)
!97 = !DILocation(line: 80, column: 3, scope: !98, inlinedAt: !99)
!98 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!99 = distinct !DILocation(line: 166, column: 24, scope: !85)
!100 = !DILocation(line: 166, column: 22, scope: !85)
!101 = !DILocation(line: 54, column: 3, scope: !102, inlinedAt: !103)
!102 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!103 = distinct !DILocation(line: 166, column: 37, scope: !85)
!104 = !DILocation(line: 166, column: 35, scope: !85)
!105 = !DILocation(line: 168, column: 10, scope: !85)
!106 = !DILocation(line: 168, column: 19, scope: !85)
!107 = !DILocation(line: 169, column: 24, scope: !85)
!108 = !DILocation(line: 169, column: 12, scope: !85)
!109 = !DILocation(line: 169, column: 16, scope: !85)
!110 = !DILocation(line: 169, column: 5, scope: !85)
!111 = !DILocation(line: 169, column: 21, scope: !85)
!112 = !DILocation(line: 318, column: 44, scope: !75, inlinedAt: !113)
!113 = distinct !DILocation(line: 174, column: 43, scope: !78, inlinedAt: !114)
!114 = distinct !DILocation(line: 170, column: 25, scope: !85)
!115 = !DILocation(line: 170, column: 41, scope: !85)
!116 = !DILocation(line: 170, column: 39, scope: !85)
!117 = !DILocation(line: 170, column: 21, scope: !85)
!118 = !DILocation(line: 171, column: 3, scope: !85)
!119 = !DILocation(line: 172, column: 1, scope: !85)
!120 = distinct !DISubprogram(name: "corr_kernel", scope: !7, file: !7, line: 174, type: !12, scopeLine: 174, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!121 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !122)
!122 = distinct !DILocation(line: 175, column: 12, scope: !120)
!123 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !124)
!124 = distinct !DILocation(line: 175, column: 25, scope: !120)
!125 = !DILocation(line: 175, column: 23, scope: !120)
!126 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !127)
!127 = distinct !DILocation(line: 175, column: 38, scope: !120)
!128 = !DILocation(line: 175, column: 36, scope: !120)
!129 = !DILocation(line: 178, column: 19, scope: !120)
!130 = !DILocation(line: 178, column: 10, scope: !120)
!131 = !DILocation(line: 179, column: 15, scope: !120)
!132 = !DILocation(line: 179, column: 19, scope: !120)
!133 = !DILocation(line: 179, column: 5, scope: !120)
!134 = !DILocation(line: 179, column: 25, scope: !120)
!135 = !DILocation(line: 181, scope: !120)
!136 = !DILocation(line: 181, column: 28, scope: !120)
!137 = !DILocation(line: 181, column: 5, scope: !120)
!138 = !DILocation(line: 182, column: 21, scope: !120)
!139 = !DILocation(line: 182, column: 7, scope: !120)
!140 = !DILocation(line: 182, column: 27, scope: !120)
!141 = !DILocation(line: 184, column: 7, scope: !120)
!142 = !DILocation(line: 185, column: 39, scope: !120)
!143 = !DILocation(line: 185, column: 43, scope: !120)
!144 = !DILocation(line: 185, column: 32, scope: !120)
!145 = !DILocation(line: 185, column: 62, scope: !120)
!146 = !DILocation(line: 185, column: 51, scope: !120)
!147 = !DILocation(line: 185, column: 49, scope: !120)
!148 = !DILocation(line: 185, column: 29, scope: !120)
!149 = !DILocation(line: 184, column: 31, scope: !120)
!150 = distinct !{!150, !141, !151, !43}
!151 = !DILocation(line: 186, column: 7, scope: !120)
!152 = !DILocation(line: 187, column: 17, scope: !120)
!153 = !DILocation(line: 187, column: 29, scope: !120)
!154 = !DILocation(line: 187, column: 21, scope: !120)
!155 = !DILocation(line: 187, column: 7, scope: !120)
!156 = !DILocation(line: 187, column: 27, scope: !120)
!157 = distinct !{!157, !137, !158, !43}
!158 = !DILocation(line: 188, column: 5, scope: !120)
!159 = !DILocation(line: 190, column: 1, scope: !120)
