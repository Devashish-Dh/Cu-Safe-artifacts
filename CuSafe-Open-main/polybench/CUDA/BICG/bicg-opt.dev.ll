; ModuleID = 'bicg.dev.ll'
source_filename = "bicg.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z12bicg_kernel1iiPfS_S_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid104 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid104, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %20 = mul i32 %18, %19, !dbg !22
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %22 = add i32 %20, %21, !dbg !26
  %23 = icmp slt i32 %22, %1, !dbg !27
  br i1 %23, label %24, label %73, !dbg !27

24:                                               ; preds = %mem.cont
  %25 = sext i32 %22 to i64, !dbg !28
  %26 = getelementptr inbounds float, ptr %4, i64 %25, !dbg !28
  %cusan_origPtrInt = ptrtoint ptr %4 to i64, !dbg !29
  %cusan_gepPtrInt = ptrtoint ptr %26 to i64, !dbg !29
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !29
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !29
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !29
  %cusan_dynOff7 = add i64 %cusan_dynOff, 41, !dbg !29
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff7, !dbg !29
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !29
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !29
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !29
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !29
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !29
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !29
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !29
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !29
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !29
  %cusan_ptrInt = ptrtoint ptr %26 to i64, !dbg !29
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !29
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !29
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !29
  %cusan_isLocalShifted105 = lshr i64 %cusan_ptrInt, 48, !dbg !29
  %cusan_isLocal106 = and i64 %cusan_isLocalShifted105, 1, !dbg !29
  %cusan_dynOff107 = mul i64 %cusan_isLocal106, 8, !dbg !29
  %cusan_dynOff108 = add i64 %cusan_dynOff107, 41, !dbg !29
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !29
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !29
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !29
  %cusan_isLocali1 = trunc i64 %cusan_isLocal106 to i1, !dbg !29
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !29
  %cusan_tagPart109 = lshr i64 %cusan_ptrInt, %cusan_dynOff108, !dbg !29
  %cusan_tag110 = and i64 %cusan_tagPart109, 63, !dbg !29
  %cusan_alignMask = shl i64 8, %cusan_tag110, !dbg !29
  %cusan_alignMask111 = sub i64 %cusan_alignMask, 1, !dbg !29
  %cusan_alignMask112 = xor i64 %cusan_alignMask111, -1, !dbg !29
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask112, !dbg !29
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !29
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !29
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !29
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !29
  %cusan_isInvalid113 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !29
  %cusan_accessOff114 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !29
  %cusan_isInvalidLeft115 = icmp slt i64 %cusan_accessOff114, 8, !dbg !29
  %cusan_isInvalid116 = or i1 %cusan_isInvalid113, %cusan_isInvalidLeft115, !dbg !29
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid116, %cusan_isInvalidPtr, !dbg !29
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !29
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn117, label %mem.cont118, !dbg !29, !prof !18

mem.cont118:                                      ; preds = %cusan_warn117, %24
  store float 0.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !29, !tbaa !30, !cusan_instrumented !13
  %27 = icmp sgt i32 %0, 0, !dbg !34
  br i1 %27, label %28, label %73, !dbg !35

28:                                               ; preds = %mem.cont118
  %29 = and i32 %0, 1, !dbg !35
  %30 = icmp eq i32 %0, 1, !dbg !35
  br i1 %30, label %.loopexit, label %31, !dbg !35

31:                                               ; preds = %28
  %32 = and i32 %0, 2147483646, !dbg !35
  br label %33, !dbg !35

33:                                               ; preds = %mem.cont304, %31
  %34 = phi float [ 0.000000e+00, %31 ], [ %56, %mem.cont304 ], !dbg !36
  %35 = phi i32 [ 0, %31 ], [ %57, %mem.cont304 ]
  %36 = zext nneg i32 %35 to i64, !dbg !36
  %37 = getelementptr inbounds nuw float, ptr %3, i64 %36, !dbg !36
  %cusan_origPtrInt8 = ptrtoint ptr %3 to i64, !dbg !36
  %cusan_gepPtrInt9 = ptrtoint ptr %37 to i64, !dbg !36
  %cusan_isLocalShifted10 = lshr i64 %cusan_origPtrInt8, 48, !dbg !36
  %cusan_isLocal11 = and i64 %cusan_isLocalShifted10, 1, !dbg !36
  %cusan_dynOff12 = mul i64 %cusan_isLocal11, 8, !dbg !36
  %cusan_dynOff13 = add i64 %cusan_dynOff12, 41, !dbg !36
  %cusan_tagPart14 = lshr i64 %cusan_origPtrInt8, %cusan_dynOff13, !dbg !36
  %cusan_tag15 = and i64 %cusan_tagPart14, 63, !dbg !36
  %cusan_shiftBaseSize16 = add i64 %cusan_tag15, 3, !dbg !36
  %cusan_leastBits17 = xor i64 %cusan_origPtrInt8, %cusan_gepPtrInt9, !dbg !36
  %cusan_isInvalid18 = lshr i64 %cusan_leastBits17, %cusan_shiftBaseSize16, !dbg !36
  %cusan_isInvalidCmp19 = icmp ugt i64 %cusan_isInvalid18, 0, !dbg !36
  %cusan_isInvalidZExt20 = zext i1 %cusan_isInvalidCmp19 to i64, !dbg !36
  %cusan_isInvalidShifted21 = shl i64 %cusan_isInvalidZExt20, 63, !dbg !36
  %cusan_newGEPInt22 = or i64 %cusan_gepPtrInt9, %cusan_isInvalidShifted21, !dbg !36
  %cusan_newGEP23 = inttoptr i64 %cusan_newGEPInt22 to ptr, !dbg !36
  %cusan_ptrInt119 = ptrtoint ptr %cusan_newGEP23 to i64, !dbg !36
  %cusan_isInvalidPtr120 = icmp uge i64 %cusan_ptrInt119, -9223372036854775808, !dbg !36
  %cusan_rawPtrInt121 = and i64 %cusan_ptrInt119, -1152640029630136321, !dbg !36
  %cusan_rawPtr122 = inttoptr i64 %cusan_rawPtrInt121 to ptr, !dbg !36
  %cusan_isLocalShifted123 = lshr i64 %cusan_ptrInt119, 48, !dbg !36
  %cusan_isLocal124 = and i64 %cusan_isLocalShifted123, 1, !dbg !36
  %cusan_dynOff125 = mul i64 %cusan_isLocal124, 8, !dbg !36
  %cusan_dynOff126 = add i64 %cusan_dynOff125, 41, !dbg !36
  %cusan_ptrEpoch127 = lshr i64 %cusan_ptrInt119, 54, !dbg !36
  %cusan_ptrEpochCast128 = trunc i64 %cusan_ptrEpoch127 to i8, !dbg !36
  %cusan_isEpochInvalid129 = icmp ugt i8 %cusan_ptrEpochCast128, %cusan_epochRem, !dbg !36
  %cusan_isLocali1130 = trunc i64 %cusan_isLocal124 to i1, !dbg !36
  %cusan_isEpochInvalidOrPtr131 = and i1 %cusan_isEpochInvalid129, %cusan_isLocali1130, !dbg !36
  %cusan_tagPart132 = lshr i64 %cusan_ptrInt119, %cusan_dynOff126, !dbg !36
  %cusan_tag133 = and i64 %cusan_tagPart132, 63, !dbg !36
  %cusan_alignMask134 = shl i64 8, %cusan_tag133, !dbg !36
  %cusan_alignMask135 = sub i64 %cusan_alignMask134, 1, !dbg !36
  %cusan_alignMask136 = xor i64 %cusan_alignMask135, -1, !dbg !36
  %cusan_alignedPtrInt137 = and i64 %cusan_rawPtrInt121, %cusan_alignMask136, !dbg !36
  %cusan_alignedPtr138 = inttoptr i64 %cusan_alignedPtrInt137 to ptr, !dbg !36
  %cusan_exactSize139 = load i64, ptr %cusan_alignedPtr138, align 8, !dbg !36
  %cusan_bound140 = add i64 %cusan_rawPtrInt121, 4, !dbg !36
  %cusan_sizeBound141 = add i64 %cusan_alignedPtrInt137, %cusan_exactSize139, !dbg !36
  %cusan_isInvalid142 = icmp ugt i64 %cusan_bound140, %cusan_sizeBound141, !dbg !36
  %cusan_accessOff143 = sub i64 %cusan_rawPtrInt121, %cusan_alignedPtrInt137, !dbg !36
  %cusan_isInvalidLeft144 = icmp slt i64 %cusan_accessOff143, 8, !dbg !36
  %cusan_isInvalid145 = or i1 %cusan_isInvalid142, %cusan_isInvalidLeft144, !dbg !36
  %cusan_isInvalidFinal146 = or i1 %cusan_isInvalid145, %cusan_isInvalidPtr120, !dbg !36
  %cusan_isInvalidOrEpoch147 = or i1 %cusan_isInvalidFinal146, %cusan_isEpochInvalidOrPtr131, !dbg !36
  br i1 %cusan_isInvalidOrEpoch147, label %cusan_warn148, label %mem.cont149, !dbg !36, !prof !18

mem.cont149:                                      ; preds = %cusan_warn148, %33
  %38 = load float, ptr %cusan_rawPtr122, align 4, !dbg !36, !tbaa !30, !cusan_instrumented !13
  %39 = mul nuw nsw i32 %35, 40960, !dbg !37
  %40 = add nsw i32 %39, %22, !dbg !38
  %41 = sext i32 %40 to i64, !dbg !39
  %42 = getelementptr inbounds float, ptr %2, i64 %41, !dbg !39
  %cusan_origPtrInt24 = ptrtoint ptr %2 to i64, !dbg !39
  %cusan_gepPtrInt25 = ptrtoint ptr %42 to i64, !dbg !39
  %cusan_isLocalShifted26 = lshr i64 %cusan_origPtrInt24, 48, !dbg !39
  %cusan_isLocal27 = and i64 %cusan_isLocalShifted26, 1, !dbg !39
  %cusan_dynOff28 = mul i64 %cusan_isLocal27, 8, !dbg !39
  %cusan_dynOff29 = add i64 %cusan_dynOff28, 41, !dbg !39
  %cusan_tagPart30 = lshr i64 %cusan_origPtrInt24, %cusan_dynOff29, !dbg !39
  %cusan_tag31 = and i64 %cusan_tagPart30, 63, !dbg !39
  %cusan_shiftBaseSize32 = add i64 %cusan_tag31, 3, !dbg !39
  %cusan_leastBits33 = xor i64 %cusan_origPtrInt24, %cusan_gepPtrInt25, !dbg !39
  %cusan_isInvalid34 = lshr i64 %cusan_leastBits33, %cusan_shiftBaseSize32, !dbg !39
  %cusan_isInvalidCmp35 = icmp ugt i64 %cusan_isInvalid34, 0, !dbg !39
  %cusan_isInvalidZExt36 = zext i1 %cusan_isInvalidCmp35 to i64, !dbg !39
  %cusan_isInvalidShifted37 = shl i64 %cusan_isInvalidZExt36, 63, !dbg !39
  %cusan_newGEPInt38 = or i64 %cusan_gepPtrInt25, %cusan_isInvalidShifted37, !dbg !39
  %cusan_newGEP39 = inttoptr i64 %cusan_newGEPInt38 to ptr, !dbg !39
  %cusan_ptrInt150 = ptrtoint ptr %cusan_newGEP39 to i64, !dbg !39
  %cusan_isInvalidPtr151 = icmp uge i64 %cusan_ptrInt150, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt152 = and i64 %cusan_ptrInt150, -1152640029630136321, !dbg !39
  %cusan_rawPtr153 = inttoptr i64 %cusan_rawPtrInt152 to ptr, !dbg !39
  %cusan_isLocalShifted154 = lshr i64 %cusan_ptrInt150, 48, !dbg !39
  %cusan_isLocal155 = and i64 %cusan_isLocalShifted154, 1, !dbg !39
  %cusan_dynOff156 = mul i64 %cusan_isLocal155, 8, !dbg !39
  %cusan_dynOff157 = add i64 %cusan_dynOff156, 41, !dbg !39
  %cusan_ptrEpoch158 = lshr i64 %cusan_ptrInt150, 54, !dbg !39
  %cusan_ptrEpochCast159 = trunc i64 %cusan_ptrEpoch158 to i8, !dbg !39
  %cusan_isEpochInvalid160 = icmp ugt i8 %cusan_ptrEpochCast159, %cusan_epochRem, !dbg !39
  %cusan_isLocali1161 = trunc i64 %cusan_isLocal155 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr162 = and i1 %cusan_isEpochInvalid160, %cusan_isLocali1161, !dbg !39
  %cusan_tagPart163 = lshr i64 %cusan_ptrInt150, %cusan_dynOff157, !dbg !39
  %cusan_tag164 = and i64 %cusan_tagPart163, 63, !dbg !39
  %cusan_alignMask165 = shl i64 8, %cusan_tag164, !dbg !39
  %cusan_alignMask166 = sub i64 %cusan_alignMask165, 1, !dbg !39
  %cusan_alignMask167 = xor i64 %cusan_alignMask166, -1, !dbg !39
  %cusan_alignedPtrInt168 = and i64 %cusan_rawPtrInt152, %cusan_alignMask167, !dbg !39
  %cusan_alignedPtr169 = inttoptr i64 %cusan_alignedPtrInt168 to ptr, !dbg !39
  %cusan_exactSize170 = load i64, ptr %cusan_alignedPtr169, align 8, !dbg !39
  %cusan_bound171 = add i64 %cusan_rawPtrInt152, 4, !dbg !39
  %cusan_sizeBound172 = add i64 %cusan_alignedPtrInt168, %cusan_exactSize170, !dbg !39
  %cusan_isInvalid173 = icmp ugt i64 %cusan_bound171, %cusan_sizeBound172, !dbg !39
  %cusan_accessOff174 = sub i64 %cusan_rawPtrInt152, %cusan_alignedPtrInt168, !dbg !39
  %cusan_isInvalidLeft175 = icmp slt i64 %cusan_accessOff174, 8, !dbg !39
  %cusan_isInvalid176 = or i1 %cusan_isInvalid173, %cusan_isInvalidLeft175, !dbg !39
  %cusan_isInvalidFinal177 = or i1 %cusan_isInvalid176, %cusan_isInvalidPtr151, !dbg !39
  %cusan_isInvalidOrEpoch178 = or i1 %cusan_isInvalidFinal177, %cusan_isEpochInvalidOrPtr162, !dbg !39
  br i1 %cusan_isInvalidOrEpoch178, label %cusan_warn179, label %mem.cont180, !dbg !39, !prof !18

mem.cont180:                                      ; preds = %cusan_warn179, %mem.cont149
  %43 = load float, ptr %cusan_rawPtr153, align 4, !dbg !39, !tbaa !30, !cusan_instrumented !13
  %44 = fmul contract float %38, %43, !dbg !40
  %45 = fadd contract float %34, %44, !dbg !41
  %cusan_ptrInt181 = ptrtoint ptr %26 to i64, !dbg !41
  %cusan_isInvalidPtr182 = icmp uge i64 %cusan_ptrInt181, -9223372036854775808, !dbg !41
  %cusan_rawPtrInt183 = and i64 %cusan_ptrInt181, -1152640029630136321, !dbg !41
  %cusan_rawPtr184 = inttoptr i64 %cusan_rawPtrInt183 to ptr, !dbg !41
  %cusan_isLocalShifted185 = lshr i64 %cusan_ptrInt181, 48, !dbg !41
  %cusan_isLocal186 = and i64 %cusan_isLocalShifted185, 1, !dbg !41
  %cusan_dynOff187 = mul i64 %cusan_isLocal186, 8, !dbg !41
  %cusan_dynOff188 = add i64 %cusan_dynOff187, 41, !dbg !41
  %cusan_ptrEpoch189 = lshr i64 %cusan_ptrInt181, 54, !dbg !41
  %cusan_ptrEpochCast190 = trunc i64 %cusan_ptrEpoch189 to i8, !dbg !41
  %cusan_isEpochInvalid191 = icmp ugt i8 %cusan_ptrEpochCast190, %cusan_epochRem, !dbg !41
  %cusan_isLocali1192 = trunc i64 %cusan_isLocal186 to i1, !dbg !41
  %cusan_isEpochInvalidOrPtr193 = and i1 %cusan_isEpochInvalid191, %cusan_isLocali1192, !dbg !41
  %cusan_tagPart194 = lshr i64 %cusan_ptrInt181, %cusan_dynOff188, !dbg !41
  %cusan_tag195 = and i64 %cusan_tagPart194, 63, !dbg !41
  %cusan_alignMask196 = shl i64 8, %cusan_tag195, !dbg !41
  %cusan_alignMask197 = sub i64 %cusan_alignMask196, 1, !dbg !41
  %cusan_alignMask198 = xor i64 %cusan_alignMask197, -1, !dbg !41
  %cusan_alignedPtrInt199 = and i64 %cusan_rawPtrInt183, %cusan_alignMask198, !dbg !41
  %cusan_alignedPtr200 = inttoptr i64 %cusan_alignedPtrInt199 to ptr, !dbg !41
  %cusan_exactSize201 = load i64, ptr %cusan_alignedPtr200, align 8, !dbg !41
  %cusan_bound202 = add i64 %cusan_rawPtrInt183, 4, !dbg !41
  %cusan_sizeBound203 = add i64 %cusan_alignedPtrInt199, %cusan_exactSize201, !dbg !41
  %cusan_isInvalid204 = icmp ugt i64 %cusan_bound202, %cusan_sizeBound203, !dbg !41
  %cusan_accessOff205 = sub i64 %cusan_rawPtrInt183, %cusan_alignedPtrInt199, !dbg !41
  %cusan_isInvalidLeft206 = icmp slt i64 %cusan_accessOff205, 8, !dbg !41
  %cusan_isInvalid207 = or i1 %cusan_isInvalid204, %cusan_isInvalidLeft206, !dbg !41
  %cusan_isInvalidFinal208 = or i1 %cusan_isInvalid207, %cusan_isInvalidPtr182, !dbg !41
  %cusan_isInvalidOrEpoch209 = or i1 %cusan_isInvalidFinal208, %cusan_isEpochInvalidOrPtr193, !dbg !41
  br i1 %cusan_isInvalidOrEpoch209, label %cusan_warn210, label %mem.cont211, !dbg !41, !prof !18

mem.cont211:                                      ; preds = %cusan_warn210, %mem.cont180
  store float %45, ptr %cusan_rawPtr184, align 4, !dbg !41, !tbaa !30, !cusan_instrumented !13
  %46 = or disjoint i32 %35, 1, !dbg !42
  %47 = zext nneg i32 %46 to i64, !dbg !36
  %48 = getelementptr inbounds nuw float, ptr %3, i64 %47, !dbg !36
  %cusan_origPtrInt40 = ptrtoint ptr %3 to i64, !dbg !36
  %cusan_gepPtrInt41 = ptrtoint ptr %48 to i64, !dbg !36
  %cusan_isLocalShifted42 = lshr i64 %cusan_origPtrInt40, 48, !dbg !36
  %cusan_isLocal43 = and i64 %cusan_isLocalShifted42, 1, !dbg !36
  %cusan_dynOff44 = mul i64 %cusan_isLocal43, 8, !dbg !36
  %cusan_dynOff45 = add i64 %cusan_dynOff44, 41, !dbg !36
  %cusan_tagPart46 = lshr i64 %cusan_origPtrInt40, %cusan_dynOff45, !dbg !36
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !36
  %cusan_shiftBaseSize48 = add i64 %cusan_tag47, 3, !dbg !36
  %cusan_leastBits49 = xor i64 %cusan_origPtrInt40, %cusan_gepPtrInt41, !dbg !36
  %cusan_isInvalid50 = lshr i64 %cusan_leastBits49, %cusan_shiftBaseSize48, !dbg !36
  %cusan_isInvalidCmp51 = icmp ugt i64 %cusan_isInvalid50, 0, !dbg !36
  %cusan_isInvalidZExt52 = zext i1 %cusan_isInvalidCmp51 to i64, !dbg !36
  %cusan_isInvalidShifted53 = shl i64 %cusan_isInvalidZExt52, 63, !dbg !36
  %cusan_newGEPInt54 = or i64 %cusan_gepPtrInt41, %cusan_isInvalidShifted53, !dbg !36
  %cusan_newGEP55 = inttoptr i64 %cusan_newGEPInt54 to ptr, !dbg !36
  %cusan_ptrInt212 = ptrtoint ptr %cusan_newGEP55 to i64, !dbg !36
  %cusan_isInvalidPtr213 = icmp uge i64 %cusan_ptrInt212, -9223372036854775808, !dbg !36
  %cusan_rawPtrInt214 = and i64 %cusan_ptrInt212, -1152640029630136321, !dbg !36
  %cusan_rawPtr215 = inttoptr i64 %cusan_rawPtrInt214 to ptr, !dbg !36
  %cusan_isLocalShifted216 = lshr i64 %cusan_ptrInt212, 48, !dbg !36
  %cusan_isLocal217 = and i64 %cusan_isLocalShifted216, 1, !dbg !36
  %cusan_dynOff218 = mul i64 %cusan_isLocal217, 8, !dbg !36
  %cusan_dynOff219 = add i64 %cusan_dynOff218, 41, !dbg !36
  %cusan_ptrEpoch220 = lshr i64 %cusan_ptrInt212, 54, !dbg !36
  %cusan_ptrEpochCast221 = trunc i64 %cusan_ptrEpoch220 to i8, !dbg !36
  %cusan_isEpochInvalid222 = icmp ugt i8 %cusan_ptrEpochCast221, %cusan_epochRem, !dbg !36
  %cusan_isLocali1223 = trunc i64 %cusan_isLocal217 to i1, !dbg !36
  %cusan_isEpochInvalidOrPtr224 = and i1 %cusan_isEpochInvalid222, %cusan_isLocali1223, !dbg !36
  %cusan_tagPart225 = lshr i64 %cusan_ptrInt212, %cusan_dynOff219, !dbg !36
  %cusan_tag226 = and i64 %cusan_tagPart225, 63, !dbg !36
  %cusan_alignMask227 = shl i64 8, %cusan_tag226, !dbg !36
  %cusan_alignMask228 = sub i64 %cusan_alignMask227, 1, !dbg !36
  %cusan_alignMask229 = xor i64 %cusan_alignMask228, -1, !dbg !36
  %cusan_alignedPtrInt230 = and i64 %cusan_rawPtrInt214, %cusan_alignMask229, !dbg !36
  %cusan_alignedPtr231 = inttoptr i64 %cusan_alignedPtrInt230 to ptr, !dbg !36
  %cusan_exactSize232 = load i64, ptr %cusan_alignedPtr231, align 8, !dbg !36
  %cusan_bound233 = add i64 %cusan_rawPtrInt214, 4, !dbg !36
  %cusan_sizeBound234 = add i64 %cusan_alignedPtrInt230, %cusan_exactSize232, !dbg !36
  %cusan_isInvalid235 = icmp ugt i64 %cusan_bound233, %cusan_sizeBound234, !dbg !36
  %cusan_accessOff236 = sub i64 %cusan_rawPtrInt214, %cusan_alignedPtrInt230, !dbg !36
  %cusan_isInvalidLeft237 = icmp slt i64 %cusan_accessOff236, 8, !dbg !36
  %cusan_isInvalid238 = or i1 %cusan_isInvalid235, %cusan_isInvalidLeft237, !dbg !36
  %cusan_isInvalidFinal239 = or i1 %cusan_isInvalid238, %cusan_isInvalidPtr213, !dbg !36
  %cusan_isInvalidOrEpoch240 = or i1 %cusan_isInvalidFinal239, %cusan_isEpochInvalidOrPtr224, !dbg !36
  br i1 %cusan_isInvalidOrEpoch240, label %cusan_warn241, label %mem.cont242, !dbg !36, !prof !18

mem.cont242:                                      ; preds = %cusan_warn241, %mem.cont211
  %49 = load float, ptr %cusan_rawPtr215, align 4, !dbg !36, !tbaa !30, !cusan_instrumented !13
  %50 = mul nuw nsw i32 %46, 40960, !dbg !37
  %51 = add nsw i32 %50, %22, !dbg !38
  %52 = sext i32 %51 to i64, !dbg !39
  %53 = getelementptr inbounds float, ptr %2, i64 %52, !dbg !39
  %cusan_origPtrInt56 = ptrtoint ptr %2 to i64, !dbg !39
  %cusan_gepPtrInt57 = ptrtoint ptr %53 to i64, !dbg !39
  %cusan_isLocalShifted58 = lshr i64 %cusan_origPtrInt56, 48, !dbg !39
  %cusan_isLocal59 = and i64 %cusan_isLocalShifted58, 1, !dbg !39
  %cusan_dynOff60 = mul i64 %cusan_isLocal59, 8, !dbg !39
  %cusan_dynOff61 = add i64 %cusan_dynOff60, 41, !dbg !39
  %cusan_tagPart62 = lshr i64 %cusan_origPtrInt56, %cusan_dynOff61, !dbg !39
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !39
  %cusan_shiftBaseSize64 = add i64 %cusan_tag63, 3, !dbg !39
  %cusan_leastBits65 = xor i64 %cusan_origPtrInt56, %cusan_gepPtrInt57, !dbg !39
  %cusan_isInvalid66 = lshr i64 %cusan_leastBits65, %cusan_shiftBaseSize64, !dbg !39
  %cusan_isInvalidCmp67 = icmp ugt i64 %cusan_isInvalid66, 0, !dbg !39
  %cusan_isInvalidZExt68 = zext i1 %cusan_isInvalidCmp67 to i64, !dbg !39
  %cusan_isInvalidShifted69 = shl i64 %cusan_isInvalidZExt68, 63, !dbg !39
  %cusan_newGEPInt70 = or i64 %cusan_gepPtrInt57, %cusan_isInvalidShifted69, !dbg !39
  %cusan_newGEP71 = inttoptr i64 %cusan_newGEPInt70 to ptr, !dbg !39
  %cusan_ptrInt243 = ptrtoint ptr %cusan_newGEP71 to i64, !dbg !39
  %cusan_isInvalidPtr244 = icmp uge i64 %cusan_ptrInt243, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt245 = and i64 %cusan_ptrInt243, -1152640029630136321, !dbg !39
  %cusan_rawPtr246 = inttoptr i64 %cusan_rawPtrInt245 to ptr, !dbg !39
  %cusan_isLocalShifted247 = lshr i64 %cusan_ptrInt243, 48, !dbg !39
  %cusan_isLocal248 = and i64 %cusan_isLocalShifted247, 1, !dbg !39
  %cusan_dynOff249 = mul i64 %cusan_isLocal248, 8, !dbg !39
  %cusan_dynOff250 = add i64 %cusan_dynOff249, 41, !dbg !39
  %cusan_ptrEpoch251 = lshr i64 %cusan_ptrInt243, 54, !dbg !39
  %cusan_ptrEpochCast252 = trunc i64 %cusan_ptrEpoch251 to i8, !dbg !39
  %cusan_isEpochInvalid253 = icmp ugt i8 %cusan_ptrEpochCast252, %cusan_epochRem, !dbg !39
  %cusan_isLocali1254 = trunc i64 %cusan_isLocal248 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr255 = and i1 %cusan_isEpochInvalid253, %cusan_isLocali1254, !dbg !39
  %cusan_tagPart256 = lshr i64 %cusan_ptrInt243, %cusan_dynOff250, !dbg !39
  %cusan_tag257 = and i64 %cusan_tagPart256, 63, !dbg !39
  %cusan_alignMask258 = shl i64 8, %cusan_tag257, !dbg !39
  %cusan_alignMask259 = sub i64 %cusan_alignMask258, 1, !dbg !39
  %cusan_alignMask260 = xor i64 %cusan_alignMask259, -1, !dbg !39
  %cusan_alignedPtrInt261 = and i64 %cusan_rawPtrInt245, %cusan_alignMask260, !dbg !39
  %cusan_alignedPtr262 = inttoptr i64 %cusan_alignedPtrInt261 to ptr, !dbg !39
  %cusan_exactSize263 = load i64, ptr %cusan_alignedPtr262, align 8, !dbg !39
  %cusan_bound264 = add i64 %cusan_rawPtrInt245, 4, !dbg !39
  %cusan_sizeBound265 = add i64 %cusan_alignedPtrInt261, %cusan_exactSize263, !dbg !39
  %cusan_isInvalid266 = icmp ugt i64 %cusan_bound264, %cusan_sizeBound265, !dbg !39
  %cusan_accessOff267 = sub i64 %cusan_rawPtrInt245, %cusan_alignedPtrInt261, !dbg !39
  %cusan_isInvalidLeft268 = icmp slt i64 %cusan_accessOff267, 8, !dbg !39
  %cusan_isInvalid269 = or i1 %cusan_isInvalid266, %cusan_isInvalidLeft268, !dbg !39
  %cusan_isInvalidFinal270 = or i1 %cusan_isInvalid269, %cusan_isInvalidPtr244, !dbg !39
  %cusan_isInvalidOrEpoch271 = or i1 %cusan_isInvalidFinal270, %cusan_isEpochInvalidOrPtr255, !dbg !39
  br i1 %cusan_isInvalidOrEpoch271, label %cusan_warn272, label %mem.cont273, !dbg !39, !prof !18

mem.cont273:                                      ; preds = %cusan_warn272, %mem.cont242
  %54 = load float, ptr %cusan_rawPtr246, align 4, !dbg !39, !tbaa !30, !cusan_instrumented !13
  %55 = fmul contract float %49, %54, !dbg !40
  %56 = fadd contract float %45, %55, !dbg !41
  %cusan_ptrInt274 = ptrtoint ptr %26 to i64, !dbg !41
  %cusan_isInvalidPtr275 = icmp uge i64 %cusan_ptrInt274, -9223372036854775808, !dbg !41
  %cusan_rawPtrInt276 = and i64 %cusan_ptrInt274, -1152640029630136321, !dbg !41
  %cusan_rawPtr277 = inttoptr i64 %cusan_rawPtrInt276 to ptr, !dbg !41
  %cusan_isLocalShifted278 = lshr i64 %cusan_ptrInt274, 48, !dbg !41
  %cusan_isLocal279 = and i64 %cusan_isLocalShifted278, 1, !dbg !41
  %cusan_dynOff280 = mul i64 %cusan_isLocal279, 8, !dbg !41
  %cusan_dynOff281 = add i64 %cusan_dynOff280, 41, !dbg !41
  %cusan_ptrEpoch282 = lshr i64 %cusan_ptrInt274, 54, !dbg !41
  %cusan_ptrEpochCast283 = trunc i64 %cusan_ptrEpoch282 to i8, !dbg !41
  %cusan_isEpochInvalid284 = icmp ugt i8 %cusan_ptrEpochCast283, %cusan_epochRem, !dbg !41
  %cusan_isLocali1285 = trunc i64 %cusan_isLocal279 to i1, !dbg !41
  %cusan_isEpochInvalidOrPtr286 = and i1 %cusan_isEpochInvalid284, %cusan_isLocali1285, !dbg !41
  %cusan_tagPart287 = lshr i64 %cusan_ptrInt274, %cusan_dynOff281, !dbg !41
  %cusan_tag288 = and i64 %cusan_tagPart287, 63, !dbg !41
  %cusan_alignMask289 = shl i64 8, %cusan_tag288, !dbg !41
  %cusan_alignMask290 = sub i64 %cusan_alignMask289, 1, !dbg !41
  %cusan_alignMask291 = xor i64 %cusan_alignMask290, -1, !dbg !41
  %cusan_alignedPtrInt292 = and i64 %cusan_rawPtrInt276, %cusan_alignMask291, !dbg !41
  %cusan_alignedPtr293 = inttoptr i64 %cusan_alignedPtrInt292 to ptr, !dbg !41
  %cusan_exactSize294 = load i64, ptr %cusan_alignedPtr293, align 8, !dbg !41
  %cusan_bound295 = add i64 %cusan_rawPtrInt276, 4, !dbg !41
  %cusan_sizeBound296 = add i64 %cusan_alignedPtrInt292, %cusan_exactSize294, !dbg !41
  %cusan_isInvalid297 = icmp ugt i64 %cusan_bound295, %cusan_sizeBound296, !dbg !41
  %cusan_accessOff298 = sub i64 %cusan_rawPtrInt276, %cusan_alignedPtrInt292, !dbg !41
  %cusan_isInvalidLeft299 = icmp slt i64 %cusan_accessOff298, 8, !dbg !41
  %cusan_isInvalid300 = or i1 %cusan_isInvalid297, %cusan_isInvalidLeft299, !dbg !41
  %cusan_isInvalidFinal301 = or i1 %cusan_isInvalid300, %cusan_isInvalidPtr275, !dbg !41
  %cusan_isInvalidOrEpoch302 = or i1 %cusan_isInvalidFinal301, %cusan_isEpochInvalidOrPtr286, !dbg !41
  br i1 %cusan_isInvalidOrEpoch302, label %cusan_warn303, label %mem.cont304, !dbg !41, !prof !18

mem.cont304:                                      ; preds = %cusan_warn303, %mem.cont273
  store float %56, ptr %cusan_rawPtr277, align 4, !dbg !41, !tbaa !30, !cusan_instrumented !13
  %57 = add nuw i32 %35, 2, !dbg !42
  %58 = icmp eq i32 %57, %32, !dbg !35
  br i1 %58, label %.loopexit.loopexit, label %33, !dbg !35, !llvm.loop !43

.loopexit.loopexit:                               ; preds = %mem.cont304
  br label %.loopexit, !dbg !35

.loopexit:                                        ; preds = %.loopexit.loopexit, %28
  %59 = phi float [ 0.000000e+00, %28 ], [ %56, %.loopexit.loopexit ]
  %60 = phi i32 [ 0, %28 ], [ %57, %.loopexit.loopexit ]
  %61 = icmp eq i32 %29, 0, !dbg !35
  br i1 %61, label %73, label %62, !dbg !35

62:                                               ; preds = %.loopexit
  %63 = zext nneg i32 %60 to i64, !dbg !36
  %64 = getelementptr inbounds nuw float, ptr %3, i64 %63, !dbg !36
  %cusan_origPtrInt72 = ptrtoint ptr %3 to i64, !dbg !36
  %cusan_gepPtrInt73 = ptrtoint ptr %64 to i64, !dbg !36
  %cusan_isLocalShifted74 = lshr i64 %cusan_origPtrInt72, 48, !dbg !36
  %cusan_isLocal75 = and i64 %cusan_isLocalShifted74, 1, !dbg !36
  %cusan_dynOff76 = mul i64 %cusan_isLocal75, 8, !dbg !36
  %cusan_dynOff77 = add i64 %cusan_dynOff76, 41, !dbg !36
  %cusan_tagPart78 = lshr i64 %cusan_origPtrInt72, %cusan_dynOff77, !dbg !36
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !36
  %cusan_shiftBaseSize80 = add i64 %cusan_tag79, 3, !dbg !36
  %cusan_leastBits81 = xor i64 %cusan_origPtrInt72, %cusan_gepPtrInt73, !dbg !36
  %cusan_isInvalid82 = lshr i64 %cusan_leastBits81, %cusan_shiftBaseSize80, !dbg !36
  %cusan_isInvalidCmp83 = icmp ugt i64 %cusan_isInvalid82, 0, !dbg !36
  %cusan_isInvalidZExt84 = zext i1 %cusan_isInvalidCmp83 to i64, !dbg !36
  %cusan_isInvalidShifted85 = shl i64 %cusan_isInvalidZExt84, 63, !dbg !36
  %cusan_newGEPInt86 = or i64 %cusan_gepPtrInt73, %cusan_isInvalidShifted85, !dbg !36
  %cusan_newGEP87 = inttoptr i64 %cusan_newGEPInt86 to ptr, !dbg !36
  %cusan_ptrInt305 = ptrtoint ptr %cusan_newGEP87 to i64, !dbg !36
  %cusan_isInvalidPtr306 = icmp uge i64 %cusan_ptrInt305, -9223372036854775808, !dbg !36
  %cusan_rawPtrInt307 = and i64 %cusan_ptrInt305, -1152640029630136321, !dbg !36
  %cusan_rawPtr308 = inttoptr i64 %cusan_rawPtrInt307 to ptr, !dbg !36
  %cusan_isLocalShifted309 = lshr i64 %cusan_ptrInt305, 48, !dbg !36
  %cusan_isLocal310 = and i64 %cusan_isLocalShifted309, 1, !dbg !36
  %cusan_dynOff311 = mul i64 %cusan_isLocal310, 8, !dbg !36
  %cusan_dynOff312 = add i64 %cusan_dynOff311, 41, !dbg !36
  %cusan_ptrEpoch313 = lshr i64 %cusan_ptrInt305, 54, !dbg !36
  %cusan_ptrEpochCast314 = trunc i64 %cusan_ptrEpoch313 to i8, !dbg !36
  %cusan_isEpochInvalid315 = icmp ugt i8 %cusan_ptrEpochCast314, %cusan_epochRem, !dbg !36
  %cusan_isLocali1316 = trunc i64 %cusan_isLocal310 to i1, !dbg !36
  %cusan_isEpochInvalidOrPtr317 = and i1 %cusan_isEpochInvalid315, %cusan_isLocali1316, !dbg !36
  %cusan_tagPart318 = lshr i64 %cusan_ptrInt305, %cusan_dynOff312, !dbg !36
  %cusan_tag319 = and i64 %cusan_tagPart318, 63, !dbg !36
  %cusan_alignMask320 = shl i64 8, %cusan_tag319, !dbg !36
  %cusan_alignMask321 = sub i64 %cusan_alignMask320, 1, !dbg !36
  %cusan_alignMask322 = xor i64 %cusan_alignMask321, -1, !dbg !36
  %cusan_alignedPtrInt323 = and i64 %cusan_rawPtrInt307, %cusan_alignMask322, !dbg !36
  %cusan_alignedPtr324 = inttoptr i64 %cusan_alignedPtrInt323 to ptr, !dbg !36
  %cusan_exactSize325 = load i64, ptr %cusan_alignedPtr324, align 8, !dbg !36
  %cusan_bound326 = add i64 %cusan_rawPtrInt307, 4, !dbg !36
  %cusan_sizeBound327 = add i64 %cusan_alignedPtrInt323, %cusan_exactSize325, !dbg !36
  %cusan_isInvalid328 = icmp ugt i64 %cusan_bound326, %cusan_sizeBound327, !dbg !36
  %cusan_accessOff329 = sub i64 %cusan_rawPtrInt307, %cusan_alignedPtrInt323, !dbg !36
  %cusan_isInvalidLeft330 = icmp slt i64 %cusan_accessOff329, 8, !dbg !36
  %cusan_isInvalid331 = or i1 %cusan_isInvalid328, %cusan_isInvalidLeft330, !dbg !36
  %cusan_isInvalidFinal332 = or i1 %cusan_isInvalid331, %cusan_isInvalidPtr306, !dbg !36
  %cusan_isInvalidOrEpoch333 = or i1 %cusan_isInvalidFinal332, %cusan_isEpochInvalidOrPtr317, !dbg !36
  br i1 %cusan_isInvalidOrEpoch333, label %cusan_warn334, label %mem.cont335, !dbg !36, !prof !18

mem.cont335:                                      ; preds = %cusan_warn334, %62
  %65 = load float, ptr %cusan_rawPtr308, align 4, !dbg !36, !tbaa !30, !cusan_instrumented !13
  %66 = mul nuw nsw i32 %60, 40960, !dbg !37
  %67 = add nsw i32 %66, %22, !dbg !38
  %68 = sext i32 %67 to i64, !dbg !39
  %69 = getelementptr inbounds float, ptr %2, i64 %68, !dbg !39
  %cusan_origPtrInt88 = ptrtoint ptr %2 to i64, !dbg !39
  %cusan_gepPtrInt89 = ptrtoint ptr %69 to i64, !dbg !39
  %cusan_isLocalShifted90 = lshr i64 %cusan_origPtrInt88, 48, !dbg !39
  %cusan_isLocal91 = and i64 %cusan_isLocalShifted90, 1, !dbg !39
  %cusan_dynOff92 = mul i64 %cusan_isLocal91, 8, !dbg !39
  %cusan_dynOff93 = add i64 %cusan_dynOff92, 41, !dbg !39
  %cusan_tagPart94 = lshr i64 %cusan_origPtrInt88, %cusan_dynOff93, !dbg !39
  %cusan_tag95 = and i64 %cusan_tagPart94, 63, !dbg !39
  %cusan_shiftBaseSize96 = add i64 %cusan_tag95, 3, !dbg !39
  %cusan_leastBits97 = xor i64 %cusan_origPtrInt88, %cusan_gepPtrInt89, !dbg !39
  %cusan_isInvalid98 = lshr i64 %cusan_leastBits97, %cusan_shiftBaseSize96, !dbg !39
  %cusan_isInvalidCmp99 = icmp ugt i64 %cusan_isInvalid98, 0, !dbg !39
  %cusan_isInvalidZExt100 = zext i1 %cusan_isInvalidCmp99 to i64, !dbg !39
  %cusan_isInvalidShifted101 = shl i64 %cusan_isInvalidZExt100, 63, !dbg !39
  %cusan_newGEPInt102 = or i64 %cusan_gepPtrInt89, %cusan_isInvalidShifted101, !dbg !39
  %cusan_newGEP103 = inttoptr i64 %cusan_newGEPInt102 to ptr, !dbg !39
  %cusan_ptrInt336 = ptrtoint ptr %cusan_newGEP103 to i64, !dbg !39
  %cusan_isInvalidPtr337 = icmp uge i64 %cusan_ptrInt336, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt338 = and i64 %cusan_ptrInt336, -1152640029630136321, !dbg !39
  %cusan_rawPtr339 = inttoptr i64 %cusan_rawPtrInt338 to ptr, !dbg !39
  %cusan_isLocalShifted340 = lshr i64 %cusan_ptrInt336, 48, !dbg !39
  %cusan_isLocal341 = and i64 %cusan_isLocalShifted340, 1, !dbg !39
  %cusan_dynOff342 = mul i64 %cusan_isLocal341, 8, !dbg !39
  %cusan_dynOff343 = add i64 %cusan_dynOff342, 41, !dbg !39
  %cusan_ptrEpoch344 = lshr i64 %cusan_ptrInt336, 54, !dbg !39
  %cusan_ptrEpochCast345 = trunc i64 %cusan_ptrEpoch344 to i8, !dbg !39
  %cusan_isEpochInvalid346 = icmp ugt i8 %cusan_ptrEpochCast345, %cusan_epochRem, !dbg !39
  %cusan_isLocali1347 = trunc i64 %cusan_isLocal341 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr348 = and i1 %cusan_isEpochInvalid346, %cusan_isLocali1347, !dbg !39
  %cusan_tagPart349 = lshr i64 %cusan_ptrInt336, %cusan_dynOff343, !dbg !39
  %cusan_tag350 = and i64 %cusan_tagPart349, 63, !dbg !39
  %cusan_alignMask351 = shl i64 8, %cusan_tag350, !dbg !39
  %cusan_alignMask352 = sub i64 %cusan_alignMask351, 1, !dbg !39
  %cusan_alignMask353 = xor i64 %cusan_alignMask352, -1, !dbg !39
  %cusan_alignedPtrInt354 = and i64 %cusan_rawPtrInt338, %cusan_alignMask353, !dbg !39
  %cusan_alignedPtr355 = inttoptr i64 %cusan_alignedPtrInt354 to ptr, !dbg !39
  %cusan_exactSize356 = load i64, ptr %cusan_alignedPtr355, align 8, !dbg !39
  %cusan_bound357 = add i64 %cusan_rawPtrInt338, 4, !dbg !39
  %cusan_sizeBound358 = add i64 %cusan_alignedPtrInt354, %cusan_exactSize356, !dbg !39
  %cusan_isInvalid359 = icmp ugt i64 %cusan_bound357, %cusan_sizeBound358, !dbg !39
  %cusan_accessOff360 = sub i64 %cusan_rawPtrInt338, %cusan_alignedPtrInt354, !dbg !39
  %cusan_isInvalidLeft361 = icmp slt i64 %cusan_accessOff360, 8, !dbg !39
  %cusan_isInvalid362 = or i1 %cusan_isInvalid359, %cusan_isInvalidLeft361, !dbg !39
  %cusan_isInvalidFinal363 = or i1 %cusan_isInvalid362, %cusan_isInvalidPtr337, !dbg !39
  %cusan_isInvalidOrEpoch364 = or i1 %cusan_isInvalidFinal363, %cusan_isEpochInvalidOrPtr348, !dbg !39
  br i1 %cusan_isInvalidOrEpoch364, label %cusan_warn365, label %mem.cont366, !dbg !39, !prof !18

mem.cont366:                                      ; preds = %cusan_warn365, %mem.cont335
  %70 = load float, ptr %cusan_rawPtr339, align 4, !dbg !39, !tbaa !30, !cusan_instrumented !13
  %71 = fmul contract float %65, %70, !dbg !40
  %72 = fadd contract float %59, %71, !dbg !41
  %cusan_ptrInt367 = ptrtoint ptr %cusan_newGEP to i64, !dbg !41
  %cusan_isInvalidPtr368 = icmp uge i64 %cusan_ptrInt367, -9223372036854775808, !dbg !41
  %cusan_rawPtrInt369 = and i64 %cusan_ptrInt367, -1152640029630136321, !dbg !41
  %cusan_rawPtr370 = inttoptr i64 %cusan_rawPtrInt369 to ptr, !dbg !41
  %cusan_isLocalShifted371 = lshr i64 %cusan_ptrInt367, 48, !dbg !41
  %cusan_isLocal372 = and i64 %cusan_isLocalShifted371, 1, !dbg !41
  %cusan_dynOff373 = mul i64 %cusan_isLocal372, 8, !dbg !41
  %cusan_dynOff374 = add i64 %cusan_dynOff373, 41, !dbg !41
  %cusan_ptrEpoch375 = lshr i64 %cusan_ptrInt367, 54, !dbg !41
  %cusan_ptrEpochCast376 = trunc i64 %cusan_ptrEpoch375 to i8, !dbg !41
  %cusan_isEpochInvalid377 = icmp ugt i8 %cusan_ptrEpochCast376, %cusan_epochRem, !dbg !41
  %cusan_isLocali1378 = trunc i64 %cusan_isLocal372 to i1, !dbg !41
  %cusan_isEpochInvalidOrPtr379 = and i1 %cusan_isEpochInvalid377, %cusan_isLocali1378, !dbg !41
  %cusan_tagPart380 = lshr i64 %cusan_ptrInt367, %cusan_dynOff374, !dbg !41
  %cusan_tag381 = and i64 %cusan_tagPart380, 63, !dbg !41
  %cusan_alignMask382 = shl i64 8, %cusan_tag381, !dbg !41
  %cusan_alignMask383 = sub i64 %cusan_alignMask382, 1, !dbg !41
  %cusan_alignMask384 = xor i64 %cusan_alignMask383, -1, !dbg !41
  %cusan_alignedPtrInt385 = and i64 %cusan_rawPtrInt369, %cusan_alignMask384, !dbg !41
  %cusan_alignedPtr386 = inttoptr i64 %cusan_alignedPtrInt385 to ptr, !dbg !41
  %cusan_exactSize387 = load i64, ptr %cusan_alignedPtr386, align 8, !dbg !41
  %cusan_bound388 = add i64 %cusan_rawPtrInt369, 4, !dbg !41
  %cusan_sizeBound389 = add i64 %cusan_alignedPtrInt385, %cusan_exactSize387, !dbg !41
  %cusan_isInvalid390 = icmp ugt i64 %cusan_bound388, %cusan_sizeBound389, !dbg !41
  %cusan_accessOff391 = sub i64 %cusan_rawPtrInt369, %cusan_alignedPtrInt385, !dbg !41
  %cusan_isInvalidLeft392 = icmp slt i64 %cusan_accessOff391, 8, !dbg !41
  %cusan_isInvalid393 = or i1 %cusan_isInvalid390, %cusan_isInvalidLeft392, !dbg !41
  %cusan_isInvalidFinal394 = or i1 %cusan_isInvalid393, %cusan_isInvalidPtr368, !dbg !41
  %cusan_isInvalidOrEpoch395 = or i1 %cusan_isInvalidFinal394, %cusan_isEpochInvalidOrPtr379, !dbg !41
  br i1 %cusan_isInvalidOrEpoch395, label %cusan_warn396, label %mem.cont397, !dbg !41, !prof !18

mem.cont397:                                      ; preds = %cusan_warn396, %mem.cont366
  store float %72, ptr %cusan_rawPtr370, align 4, !dbg !41, !tbaa !30, !cusan_instrumented !13
  br label %73, !dbg !46

73:                                               ; preds = %mem.cont397, %.loopexit, %mem.cont118, %mem.cont
  ret void, !dbg !46

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn117:                                    ; preds = %24
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !29, !cusan_instrumented !13
  br label %mem.cont118, !dbg !29

cusan_warn148:                                    ; preds = %33
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !36, !cusan_instrumented !13
  br label %mem.cont149, !dbg !36

cusan_warn179:                                    ; preds = %mem.cont149
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !13
  br label %mem.cont180, !dbg !39

cusan_warn210:                                    ; preds = %mem.cont180
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !41, !cusan_instrumented !13
  br label %mem.cont211, !dbg !41

cusan_warn241:                                    ; preds = %mem.cont211
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !36, !cusan_instrumented !13
  br label %mem.cont242, !dbg !36

cusan_warn272:                                    ; preds = %mem.cont242
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !13
  br label %mem.cont273, !dbg !39

cusan_warn303:                                    ; preds = %mem.cont273
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !41, !cusan_instrumented !13
  br label %mem.cont304, !dbg !41

cusan_warn334:                                    ; preds = %62
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !36, !cusan_instrumented !13
  br label %mem.cont335, !dbg !36

cusan_warn365:                                    ; preds = %mem.cont335
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !13
  br label %mem.cont366, !dbg !39

cusan_warn396:                                    ; preds = %mem.cont366
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !41, !cusan_instrumented !13
  br label %mem.cont397, !dbg !41
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z12bicg_kernel2iiPfS_S_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4) local_unnamed_addr #0 !dbg !47 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !48
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !48
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !48
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !48
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !48
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !48
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !48
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !48
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !48
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !48
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !48
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !48
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !48
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !48
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !48
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !48
  %8 = add i32 %7, %6, !dbg !48
  %9 = add i32 %cusan_tid_x, %8, !dbg !48
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !48
  %11 = mul i32 %cusan_blk_z, %10, !dbg !48
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !48
  %13 = add i32 %12, %11, !dbg !48
  %14 = add i32 %cusan_blk_x, %13, !dbg !48
  %15 = mul i32 %14, %blockSize, !dbg !48
  %16 = add i32 %9, %15, !dbg !48
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !48
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !48
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !48
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !48
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !48
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !48
  %17 = add i64 %cusan_lowerV, 1, !dbg !48
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !48
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !48
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !48
  %cusan_isInvalid104 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !48
  br i1 %cusan_isInvalid104, label %cusan_warn, label %mem.cont, !dbg !48, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !48
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !48
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !48
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !48
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !50
  %20 = mul i32 %18, %19, !dbg !52
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !53
  %22 = add i32 %20, %21, !dbg !55
  %23 = icmp slt i32 %22, %0, !dbg !56
  br i1 %23, label %24, label %71, !dbg !56

24:                                               ; preds = %mem.cont
  %25 = sext i32 %22 to i64, !dbg !57
  %26 = getelementptr inbounds float, ptr %4, i64 %25, !dbg !57
  %cusan_origPtrInt = ptrtoint ptr %4 to i64, !dbg !58
  %cusan_gepPtrInt = ptrtoint ptr %26 to i64, !dbg !58
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !58
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !58
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !58
  %cusan_dynOff7 = add i64 %cusan_dynOff, 41, !dbg !58
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff7, !dbg !58
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !58
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !58
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !58
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !58
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !58
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !58
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !58
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !58
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !58
  %cusan_ptrInt = ptrtoint ptr %26 to i64, !dbg !58
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !58
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !58
  %cusan_isLocalShifted105 = lshr i64 %cusan_ptrInt, 48, !dbg !58
  %cusan_isLocal106 = and i64 %cusan_isLocalShifted105, 1, !dbg !58
  %cusan_dynOff107 = mul i64 %cusan_isLocal106, 8, !dbg !58
  %cusan_dynOff108 = add i64 %cusan_dynOff107, 41, !dbg !58
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !58
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !58
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !58
  %cusan_isLocali1 = trunc i64 %cusan_isLocal106 to i1, !dbg !58
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !58
  %cusan_tagPart109 = lshr i64 %cusan_ptrInt, %cusan_dynOff108, !dbg !58
  %cusan_tag110 = and i64 %cusan_tagPart109, 63, !dbg !58
  %cusan_alignMask = shl i64 8, %cusan_tag110, !dbg !58
  %cusan_alignMask111 = sub i64 %cusan_alignMask, 1, !dbg !58
  %cusan_alignMask112 = xor i64 %cusan_alignMask111, -1, !dbg !58
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask112, !dbg !58
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !58
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !58
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !58
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !58
  %cusan_isInvalid113 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !58
  %cusan_accessOff114 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !58
  %cusan_isInvalidLeft115 = icmp slt i64 %cusan_accessOff114, 8, !dbg !58
  %cusan_isInvalid116 = or i1 %cusan_isInvalid113, %cusan_isInvalidLeft115, !dbg !58
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid116, %cusan_isInvalidPtr, !dbg !58
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !58
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn117, label %mem.cont118, !dbg !58, !prof !18

mem.cont118:                                      ; preds = %cusan_warn117, %24
  store float 0.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !58, !tbaa !30, !cusan_instrumented !13
  %27 = icmp sgt i32 %1, 0, !dbg !59
  br i1 %27, label %28, label %71, !dbg !60

28:                                               ; preds = %mem.cont118
  %29 = mul nsw i32 %22, 40960
  %30 = and i32 %1, 1, !dbg !60
  %31 = icmp eq i32 %1, 1, !dbg !60
  br i1 %31, label %.loopexit, label %32, !dbg !60

32:                                               ; preds = %28
  %33 = and i32 %1, 2147483646, !dbg !60
  br label %34, !dbg !60

34:                                               ; preds = %mem.cont304, %32
  %35 = phi float [ 0.000000e+00, %32 ], [ %55, %mem.cont304 ], !dbg !61
  %36 = phi i32 [ 0, %32 ], [ %56, %mem.cont304 ]
  %37 = add nsw i32 %36, %29, !dbg !61
  %38 = sext i32 %37 to i64, !dbg !62
  %39 = getelementptr inbounds float, ptr %2, i64 %38, !dbg !62
  %cusan_origPtrInt8 = ptrtoint ptr %2 to i64, !dbg !62
  %cusan_gepPtrInt9 = ptrtoint ptr %39 to i64, !dbg !62
  %cusan_isLocalShifted10 = lshr i64 %cusan_origPtrInt8, 48, !dbg !62
  %cusan_isLocal11 = and i64 %cusan_isLocalShifted10, 1, !dbg !62
  %cusan_dynOff12 = mul i64 %cusan_isLocal11, 8, !dbg !62
  %cusan_dynOff13 = add i64 %cusan_dynOff12, 41, !dbg !62
  %cusan_tagPart14 = lshr i64 %cusan_origPtrInt8, %cusan_dynOff13, !dbg !62
  %cusan_tag15 = and i64 %cusan_tagPart14, 63, !dbg !62
  %cusan_shiftBaseSize16 = add i64 %cusan_tag15, 3, !dbg !62
  %cusan_leastBits17 = xor i64 %cusan_origPtrInt8, %cusan_gepPtrInt9, !dbg !62
  %cusan_isInvalid18 = lshr i64 %cusan_leastBits17, %cusan_shiftBaseSize16, !dbg !62
  %cusan_isInvalidCmp19 = icmp ugt i64 %cusan_isInvalid18, 0, !dbg !62
  %cusan_isInvalidZExt20 = zext i1 %cusan_isInvalidCmp19 to i64, !dbg !62
  %cusan_isInvalidShifted21 = shl i64 %cusan_isInvalidZExt20, 63, !dbg !62
  %cusan_newGEPInt22 = or i64 %cusan_gepPtrInt9, %cusan_isInvalidShifted21, !dbg !62
  %cusan_newGEP23 = inttoptr i64 %cusan_newGEPInt22 to ptr, !dbg !62
  %cusan_ptrInt119 = ptrtoint ptr %cusan_newGEP23 to i64, !dbg !62
  %cusan_isInvalidPtr120 = icmp uge i64 %cusan_ptrInt119, -9223372036854775808, !dbg !62
  %cusan_rawPtrInt121 = and i64 %cusan_ptrInt119, -1152640029630136321, !dbg !62
  %cusan_rawPtr122 = inttoptr i64 %cusan_rawPtrInt121 to ptr, !dbg !62
  %cusan_isLocalShifted123 = lshr i64 %cusan_ptrInt119, 48, !dbg !62
  %cusan_isLocal124 = and i64 %cusan_isLocalShifted123, 1, !dbg !62
  %cusan_dynOff125 = mul i64 %cusan_isLocal124, 8, !dbg !62
  %cusan_dynOff126 = add i64 %cusan_dynOff125, 41, !dbg !62
  %cusan_ptrEpoch127 = lshr i64 %cusan_ptrInt119, 54, !dbg !62
  %cusan_ptrEpochCast128 = trunc i64 %cusan_ptrEpoch127 to i8, !dbg !62
  %cusan_isEpochInvalid129 = icmp ugt i8 %cusan_ptrEpochCast128, %cusan_epochRem, !dbg !62
  %cusan_isLocali1130 = trunc i64 %cusan_isLocal124 to i1, !dbg !62
  %cusan_isEpochInvalidOrPtr131 = and i1 %cusan_isEpochInvalid129, %cusan_isLocali1130, !dbg !62
  %cusan_tagPart132 = lshr i64 %cusan_ptrInt119, %cusan_dynOff126, !dbg !62
  %cusan_tag133 = and i64 %cusan_tagPart132, 63, !dbg !62
  %cusan_alignMask134 = shl i64 8, %cusan_tag133, !dbg !62
  %cusan_alignMask135 = sub i64 %cusan_alignMask134, 1, !dbg !62
  %cusan_alignMask136 = xor i64 %cusan_alignMask135, -1, !dbg !62
  %cusan_alignedPtrInt137 = and i64 %cusan_rawPtrInt121, %cusan_alignMask136, !dbg !62
  %cusan_alignedPtr138 = inttoptr i64 %cusan_alignedPtrInt137 to ptr, !dbg !62
  %cusan_exactSize139 = load i64, ptr %cusan_alignedPtr138, align 8, !dbg !62
  %cusan_bound140 = add i64 %cusan_rawPtrInt121, 4, !dbg !62
  %cusan_sizeBound141 = add i64 %cusan_alignedPtrInt137, %cusan_exactSize139, !dbg !62
  %cusan_isInvalid142 = icmp ugt i64 %cusan_bound140, %cusan_sizeBound141, !dbg !62
  %cusan_accessOff143 = sub i64 %cusan_rawPtrInt121, %cusan_alignedPtrInt137, !dbg !62
  %cusan_isInvalidLeft144 = icmp slt i64 %cusan_accessOff143, 8, !dbg !62
  %cusan_isInvalid145 = or i1 %cusan_isInvalid142, %cusan_isInvalidLeft144, !dbg !62
  %cusan_isInvalidFinal146 = or i1 %cusan_isInvalid145, %cusan_isInvalidPtr120, !dbg !62
  %cusan_isInvalidOrEpoch147 = or i1 %cusan_isInvalidFinal146, %cusan_isEpochInvalidOrPtr131, !dbg !62
  br i1 %cusan_isInvalidOrEpoch147, label %cusan_warn148, label %mem.cont149, !dbg !62, !prof !18

mem.cont149:                                      ; preds = %cusan_warn148, %34
  %40 = load float, ptr %cusan_rawPtr122, align 4, !dbg !62, !tbaa !30, !cusan_instrumented !13
  %41 = zext nneg i32 %36 to i64, !dbg !63
  %42 = getelementptr inbounds nuw float, ptr %3, i64 %41, !dbg !63
  %cusan_origPtrInt24 = ptrtoint ptr %3 to i64, !dbg !63
  %cusan_gepPtrInt25 = ptrtoint ptr %42 to i64, !dbg !63
  %cusan_isLocalShifted26 = lshr i64 %cusan_origPtrInt24, 48, !dbg !63
  %cusan_isLocal27 = and i64 %cusan_isLocalShifted26, 1, !dbg !63
  %cusan_dynOff28 = mul i64 %cusan_isLocal27, 8, !dbg !63
  %cusan_dynOff29 = add i64 %cusan_dynOff28, 41, !dbg !63
  %cusan_tagPart30 = lshr i64 %cusan_origPtrInt24, %cusan_dynOff29, !dbg !63
  %cusan_tag31 = and i64 %cusan_tagPart30, 63, !dbg !63
  %cusan_shiftBaseSize32 = add i64 %cusan_tag31, 3, !dbg !63
  %cusan_leastBits33 = xor i64 %cusan_origPtrInt24, %cusan_gepPtrInt25, !dbg !63
  %cusan_isInvalid34 = lshr i64 %cusan_leastBits33, %cusan_shiftBaseSize32, !dbg !63
  %cusan_isInvalidCmp35 = icmp ugt i64 %cusan_isInvalid34, 0, !dbg !63
  %cusan_isInvalidZExt36 = zext i1 %cusan_isInvalidCmp35 to i64, !dbg !63
  %cusan_isInvalidShifted37 = shl i64 %cusan_isInvalidZExt36, 63, !dbg !63
  %cusan_newGEPInt38 = or i64 %cusan_gepPtrInt25, %cusan_isInvalidShifted37, !dbg !63
  %cusan_newGEP39 = inttoptr i64 %cusan_newGEPInt38 to ptr, !dbg !63
  %cusan_ptrInt150 = ptrtoint ptr %cusan_newGEP39 to i64, !dbg !63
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
  %43 = load float, ptr %cusan_rawPtr153, align 4, !dbg !63, !tbaa !30, !cusan_instrumented !13
  %44 = fmul contract float %40, %43, !dbg !64
  %45 = fadd contract float %35, %44, !dbg !65
  %cusan_ptrInt181 = ptrtoint ptr %26 to i64, !dbg !65
  %cusan_isInvalidPtr182 = icmp uge i64 %cusan_ptrInt181, -9223372036854775808, !dbg !65
  %cusan_rawPtrInt183 = and i64 %cusan_ptrInt181, -1152640029630136321, !dbg !65
  %cusan_rawPtr184 = inttoptr i64 %cusan_rawPtrInt183 to ptr, !dbg !65
  %cusan_isLocalShifted185 = lshr i64 %cusan_ptrInt181, 48, !dbg !65
  %cusan_isLocal186 = and i64 %cusan_isLocalShifted185, 1, !dbg !65
  %cusan_dynOff187 = mul i64 %cusan_isLocal186, 8, !dbg !65
  %cusan_dynOff188 = add i64 %cusan_dynOff187, 41, !dbg !65
  %cusan_ptrEpoch189 = lshr i64 %cusan_ptrInt181, 54, !dbg !65
  %cusan_ptrEpochCast190 = trunc i64 %cusan_ptrEpoch189 to i8, !dbg !65
  %cusan_isEpochInvalid191 = icmp ugt i8 %cusan_ptrEpochCast190, %cusan_epochRem, !dbg !65
  %cusan_isLocali1192 = trunc i64 %cusan_isLocal186 to i1, !dbg !65
  %cusan_isEpochInvalidOrPtr193 = and i1 %cusan_isEpochInvalid191, %cusan_isLocali1192, !dbg !65
  %cusan_tagPart194 = lshr i64 %cusan_ptrInt181, %cusan_dynOff188, !dbg !65
  %cusan_tag195 = and i64 %cusan_tagPart194, 63, !dbg !65
  %cusan_alignMask196 = shl i64 8, %cusan_tag195, !dbg !65
  %cusan_alignMask197 = sub i64 %cusan_alignMask196, 1, !dbg !65
  %cusan_alignMask198 = xor i64 %cusan_alignMask197, -1, !dbg !65
  %cusan_alignedPtrInt199 = and i64 %cusan_rawPtrInt183, %cusan_alignMask198, !dbg !65
  %cusan_alignedPtr200 = inttoptr i64 %cusan_alignedPtrInt199 to ptr, !dbg !65
  %cusan_exactSize201 = load i64, ptr %cusan_alignedPtr200, align 8, !dbg !65
  %cusan_bound202 = add i64 %cusan_rawPtrInt183, 4, !dbg !65
  %cusan_sizeBound203 = add i64 %cusan_alignedPtrInt199, %cusan_exactSize201, !dbg !65
  %cusan_isInvalid204 = icmp ugt i64 %cusan_bound202, %cusan_sizeBound203, !dbg !65
  %cusan_accessOff205 = sub i64 %cusan_rawPtrInt183, %cusan_alignedPtrInt199, !dbg !65
  %cusan_isInvalidLeft206 = icmp slt i64 %cusan_accessOff205, 8, !dbg !65
  %cusan_isInvalid207 = or i1 %cusan_isInvalid204, %cusan_isInvalidLeft206, !dbg !65
  %cusan_isInvalidFinal208 = or i1 %cusan_isInvalid207, %cusan_isInvalidPtr182, !dbg !65
  %cusan_isInvalidOrEpoch209 = or i1 %cusan_isInvalidFinal208, %cusan_isEpochInvalidOrPtr193, !dbg !65
  br i1 %cusan_isInvalidOrEpoch209, label %cusan_warn210, label %mem.cont211, !dbg !65, !prof !18

mem.cont211:                                      ; preds = %cusan_warn210, %mem.cont180
  store float %45, ptr %cusan_rawPtr184, align 4, !dbg !65, !tbaa !30, !cusan_instrumented !13
  %46 = or disjoint i32 %36, 1, !dbg !66
  %47 = add nsw i32 %46, %29, !dbg !61
  %48 = sext i32 %47 to i64, !dbg !62
  %49 = getelementptr inbounds float, ptr %2, i64 %48, !dbg !62
  %cusan_origPtrInt40 = ptrtoint ptr %2 to i64, !dbg !62
  %cusan_gepPtrInt41 = ptrtoint ptr %49 to i64, !dbg !62
  %cusan_isLocalShifted42 = lshr i64 %cusan_origPtrInt40, 48, !dbg !62
  %cusan_isLocal43 = and i64 %cusan_isLocalShifted42, 1, !dbg !62
  %cusan_dynOff44 = mul i64 %cusan_isLocal43, 8, !dbg !62
  %cusan_dynOff45 = add i64 %cusan_dynOff44, 41, !dbg !62
  %cusan_tagPart46 = lshr i64 %cusan_origPtrInt40, %cusan_dynOff45, !dbg !62
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !62
  %cusan_shiftBaseSize48 = add i64 %cusan_tag47, 3, !dbg !62
  %cusan_leastBits49 = xor i64 %cusan_origPtrInt40, %cusan_gepPtrInt41, !dbg !62
  %cusan_isInvalid50 = lshr i64 %cusan_leastBits49, %cusan_shiftBaseSize48, !dbg !62
  %cusan_isInvalidCmp51 = icmp ugt i64 %cusan_isInvalid50, 0, !dbg !62
  %cusan_isInvalidZExt52 = zext i1 %cusan_isInvalidCmp51 to i64, !dbg !62
  %cusan_isInvalidShifted53 = shl i64 %cusan_isInvalidZExt52, 63, !dbg !62
  %cusan_newGEPInt54 = or i64 %cusan_gepPtrInt41, %cusan_isInvalidShifted53, !dbg !62
  %cusan_newGEP55 = inttoptr i64 %cusan_newGEPInt54 to ptr, !dbg !62
  %cusan_ptrInt212 = ptrtoint ptr %cusan_newGEP55 to i64, !dbg !62
  %cusan_isInvalidPtr213 = icmp uge i64 %cusan_ptrInt212, -9223372036854775808, !dbg !62
  %cusan_rawPtrInt214 = and i64 %cusan_ptrInt212, -1152640029630136321, !dbg !62
  %cusan_rawPtr215 = inttoptr i64 %cusan_rawPtrInt214 to ptr, !dbg !62
  %cusan_isLocalShifted216 = lshr i64 %cusan_ptrInt212, 48, !dbg !62
  %cusan_isLocal217 = and i64 %cusan_isLocalShifted216, 1, !dbg !62
  %cusan_dynOff218 = mul i64 %cusan_isLocal217, 8, !dbg !62
  %cusan_dynOff219 = add i64 %cusan_dynOff218, 41, !dbg !62
  %cusan_ptrEpoch220 = lshr i64 %cusan_ptrInt212, 54, !dbg !62
  %cusan_ptrEpochCast221 = trunc i64 %cusan_ptrEpoch220 to i8, !dbg !62
  %cusan_isEpochInvalid222 = icmp ugt i8 %cusan_ptrEpochCast221, %cusan_epochRem, !dbg !62
  %cusan_isLocali1223 = trunc i64 %cusan_isLocal217 to i1, !dbg !62
  %cusan_isEpochInvalidOrPtr224 = and i1 %cusan_isEpochInvalid222, %cusan_isLocali1223, !dbg !62
  %cusan_tagPart225 = lshr i64 %cusan_ptrInt212, %cusan_dynOff219, !dbg !62
  %cusan_tag226 = and i64 %cusan_tagPart225, 63, !dbg !62
  %cusan_alignMask227 = shl i64 8, %cusan_tag226, !dbg !62
  %cusan_alignMask228 = sub i64 %cusan_alignMask227, 1, !dbg !62
  %cusan_alignMask229 = xor i64 %cusan_alignMask228, -1, !dbg !62
  %cusan_alignedPtrInt230 = and i64 %cusan_rawPtrInt214, %cusan_alignMask229, !dbg !62
  %cusan_alignedPtr231 = inttoptr i64 %cusan_alignedPtrInt230 to ptr, !dbg !62
  %cusan_exactSize232 = load i64, ptr %cusan_alignedPtr231, align 8, !dbg !62
  %cusan_bound233 = add i64 %cusan_rawPtrInt214, 4, !dbg !62
  %cusan_sizeBound234 = add i64 %cusan_alignedPtrInt230, %cusan_exactSize232, !dbg !62
  %cusan_isInvalid235 = icmp ugt i64 %cusan_bound233, %cusan_sizeBound234, !dbg !62
  %cusan_accessOff236 = sub i64 %cusan_rawPtrInt214, %cusan_alignedPtrInt230, !dbg !62
  %cusan_isInvalidLeft237 = icmp slt i64 %cusan_accessOff236, 8, !dbg !62
  %cusan_isInvalid238 = or i1 %cusan_isInvalid235, %cusan_isInvalidLeft237, !dbg !62
  %cusan_isInvalidFinal239 = or i1 %cusan_isInvalid238, %cusan_isInvalidPtr213, !dbg !62
  %cusan_isInvalidOrEpoch240 = or i1 %cusan_isInvalidFinal239, %cusan_isEpochInvalidOrPtr224, !dbg !62
  br i1 %cusan_isInvalidOrEpoch240, label %cusan_warn241, label %mem.cont242, !dbg !62, !prof !18

mem.cont242:                                      ; preds = %cusan_warn241, %mem.cont211
  %50 = load float, ptr %cusan_rawPtr215, align 4, !dbg !62, !tbaa !30, !cusan_instrumented !13
  %51 = zext nneg i32 %46 to i64, !dbg !63
  %52 = getelementptr inbounds nuw float, ptr %3, i64 %51, !dbg !63
  %cusan_origPtrInt56 = ptrtoint ptr %3 to i64, !dbg !63
  %cusan_gepPtrInt57 = ptrtoint ptr %52 to i64, !dbg !63
  %cusan_isLocalShifted58 = lshr i64 %cusan_origPtrInt56, 48, !dbg !63
  %cusan_isLocal59 = and i64 %cusan_isLocalShifted58, 1, !dbg !63
  %cusan_dynOff60 = mul i64 %cusan_isLocal59, 8, !dbg !63
  %cusan_dynOff61 = add i64 %cusan_dynOff60, 41, !dbg !63
  %cusan_tagPart62 = lshr i64 %cusan_origPtrInt56, %cusan_dynOff61, !dbg !63
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !63
  %cusan_shiftBaseSize64 = add i64 %cusan_tag63, 3, !dbg !63
  %cusan_leastBits65 = xor i64 %cusan_origPtrInt56, %cusan_gepPtrInt57, !dbg !63
  %cusan_isInvalid66 = lshr i64 %cusan_leastBits65, %cusan_shiftBaseSize64, !dbg !63
  %cusan_isInvalidCmp67 = icmp ugt i64 %cusan_isInvalid66, 0, !dbg !63
  %cusan_isInvalidZExt68 = zext i1 %cusan_isInvalidCmp67 to i64, !dbg !63
  %cusan_isInvalidShifted69 = shl i64 %cusan_isInvalidZExt68, 63, !dbg !63
  %cusan_newGEPInt70 = or i64 %cusan_gepPtrInt57, %cusan_isInvalidShifted69, !dbg !63
  %cusan_newGEP71 = inttoptr i64 %cusan_newGEPInt70 to ptr, !dbg !63
  %cusan_ptrInt243 = ptrtoint ptr %cusan_newGEP71 to i64, !dbg !63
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
  %53 = load float, ptr %cusan_rawPtr246, align 4, !dbg !63, !tbaa !30, !cusan_instrumented !13
  %54 = fmul contract float %50, %53, !dbg !64
  %55 = fadd contract float %45, %54, !dbg !65
  %cusan_ptrInt274 = ptrtoint ptr %26 to i64, !dbg !65
  %cusan_isInvalidPtr275 = icmp uge i64 %cusan_ptrInt274, -9223372036854775808, !dbg !65
  %cusan_rawPtrInt276 = and i64 %cusan_ptrInt274, -1152640029630136321, !dbg !65
  %cusan_rawPtr277 = inttoptr i64 %cusan_rawPtrInt276 to ptr, !dbg !65
  %cusan_isLocalShifted278 = lshr i64 %cusan_ptrInt274, 48, !dbg !65
  %cusan_isLocal279 = and i64 %cusan_isLocalShifted278, 1, !dbg !65
  %cusan_dynOff280 = mul i64 %cusan_isLocal279, 8, !dbg !65
  %cusan_dynOff281 = add i64 %cusan_dynOff280, 41, !dbg !65
  %cusan_ptrEpoch282 = lshr i64 %cusan_ptrInt274, 54, !dbg !65
  %cusan_ptrEpochCast283 = trunc i64 %cusan_ptrEpoch282 to i8, !dbg !65
  %cusan_isEpochInvalid284 = icmp ugt i8 %cusan_ptrEpochCast283, %cusan_epochRem, !dbg !65
  %cusan_isLocali1285 = trunc i64 %cusan_isLocal279 to i1, !dbg !65
  %cusan_isEpochInvalidOrPtr286 = and i1 %cusan_isEpochInvalid284, %cusan_isLocali1285, !dbg !65
  %cusan_tagPart287 = lshr i64 %cusan_ptrInt274, %cusan_dynOff281, !dbg !65
  %cusan_tag288 = and i64 %cusan_tagPart287, 63, !dbg !65
  %cusan_alignMask289 = shl i64 8, %cusan_tag288, !dbg !65
  %cusan_alignMask290 = sub i64 %cusan_alignMask289, 1, !dbg !65
  %cusan_alignMask291 = xor i64 %cusan_alignMask290, -1, !dbg !65
  %cusan_alignedPtrInt292 = and i64 %cusan_rawPtrInt276, %cusan_alignMask291, !dbg !65
  %cusan_alignedPtr293 = inttoptr i64 %cusan_alignedPtrInt292 to ptr, !dbg !65
  %cusan_exactSize294 = load i64, ptr %cusan_alignedPtr293, align 8, !dbg !65
  %cusan_bound295 = add i64 %cusan_rawPtrInt276, 4, !dbg !65
  %cusan_sizeBound296 = add i64 %cusan_alignedPtrInt292, %cusan_exactSize294, !dbg !65
  %cusan_isInvalid297 = icmp ugt i64 %cusan_bound295, %cusan_sizeBound296, !dbg !65
  %cusan_accessOff298 = sub i64 %cusan_rawPtrInt276, %cusan_alignedPtrInt292, !dbg !65
  %cusan_isInvalidLeft299 = icmp slt i64 %cusan_accessOff298, 8, !dbg !65
  %cusan_isInvalid300 = or i1 %cusan_isInvalid297, %cusan_isInvalidLeft299, !dbg !65
  %cusan_isInvalidFinal301 = or i1 %cusan_isInvalid300, %cusan_isInvalidPtr275, !dbg !65
  %cusan_isInvalidOrEpoch302 = or i1 %cusan_isInvalidFinal301, %cusan_isEpochInvalidOrPtr286, !dbg !65
  br i1 %cusan_isInvalidOrEpoch302, label %cusan_warn303, label %mem.cont304, !dbg !65, !prof !18

mem.cont304:                                      ; preds = %cusan_warn303, %mem.cont273
  store float %55, ptr %cusan_rawPtr277, align 4, !dbg !65, !tbaa !30, !cusan_instrumented !13
  %56 = add nuw i32 %36, 2, !dbg !66
  %57 = icmp eq i32 %56, %33, !dbg !60
  br i1 %57, label %.loopexit.loopexit, label %34, !dbg !60, !llvm.loop !67

.loopexit.loopexit:                               ; preds = %mem.cont304
  br label %.loopexit, !dbg !60

.loopexit:                                        ; preds = %.loopexit.loopexit, %28
  %58 = phi float [ 0.000000e+00, %28 ], [ %55, %.loopexit.loopexit ]
  %59 = phi i32 [ 0, %28 ], [ %56, %.loopexit.loopexit ]
  %60 = icmp eq i32 %30, 0, !dbg !60
  br i1 %60, label %71, label %61, !dbg !60

61:                                               ; preds = %.loopexit
  %62 = add nsw i32 %59, %29, !dbg !61
  %63 = sext i32 %62 to i64, !dbg !62
  %64 = getelementptr inbounds float, ptr %2, i64 %63, !dbg !62
  %cusan_origPtrInt72 = ptrtoint ptr %2 to i64, !dbg !62
  %cusan_gepPtrInt73 = ptrtoint ptr %64 to i64, !dbg !62
  %cusan_isLocalShifted74 = lshr i64 %cusan_origPtrInt72, 48, !dbg !62
  %cusan_isLocal75 = and i64 %cusan_isLocalShifted74, 1, !dbg !62
  %cusan_dynOff76 = mul i64 %cusan_isLocal75, 8, !dbg !62
  %cusan_dynOff77 = add i64 %cusan_dynOff76, 41, !dbg !62
  %cusan_tagPart78 = lshr i64 %cusan_origPtrInt72, %cusan_dynOff77, !dbg !62
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !62
  %cusan_shiftBaseSize80 = add i64 %cusan_tag79, 3, !dbg !62
  %cusan_leastBits81 = xor i64 %cusan_origPtrInt72, %cusan_gepPtrInt73, !dbg !62
  %cusan_isInvalid82 = lshr i64 %cusan_leastBits81, %cusan_shiftBaseSize80, !dbg !62
  %cusan_isInvalidCmp83 = icmp ugt i64 %cusan_isInvalid82, 0, !dbg !62
  %cusan_isInvalidZExt84 = zext i1 %cusan_isInvalidCmp83 to i64, !dbg !62
  %cusan_isInvalidShifted85 = shl i64 %cusan_isInvalidZExt84, 63, !dbg !62
  %cusan_newGEPInt86 = or i64 %cusan_gepPtrInt73, %cusan_isInvalidShifted85, !dbg !62
  %cusan_newGEP87 = inttoptr i64 %cusan_newGEPInt86 to ptr, !dbg !62
  %cusan_ptrInt305 = ptrtoint ptr %cusan_newGEP87 to i64, !dbg !62
  %cusan_isInvalidPtr306 = icmp uge i64 %cusan_ptrInt305, -9223372036854775808, !dbg !62
  %cusan_rawPtrInt307 = and i64 %cusan_ptrInt305, -1152640029630136321, !dbg !62
  %cusan_rawPtr308 = inttoptr i64 %cusan_rawPtrInt307 to ptr, !dbg !62
  %cusan_isLocalShifted309 = lshr i64 %cusan_ptrInt305, 48, !dbg !62
  %cusan_isLocal310 = and i64 %cusan_isLocalShifted309, 1, !dbg !62
  %cusan_dynOff311 = mul i64 %cusan_isLocal310, 8, !dbg !62
  %cusan_dynOff312 = add i64 %cusan_dynOff311, 41, !dbg !62
  %cusan_ptrEpoch313 = lshr i64 %cusan_ptrInt305, 54, !dbg !62
  %cusan_ptrEpochCast314 = trunc i64 %cusan_ptrEpoch313 to i8, !dbg !62
  %cusan_isEpochInvalid315 = icmp ugt i8 %cusan_ptrEpochCast314, %cusan_epochRem, !dbg !62
  %cusan_isLocali1316 = trunc i64 %cusan_isLocal310 to i1, !dbg !62
  %cusan_isEpochInvalidOrPtr317 = and i1 %cusan_isEpochInvalid315, %cusan_isLocali1316, !dbg !62
  %cusan_tagPart318 = lshr i64 %cusan_ptrInt305, %cusan_dynOff312, !dbg !62
  %cusan_tag319 = and i64 %cusan_tagPart318, 63, !dbg !62
  %cusan_alignMask320 = shl i64 8, %cusan_tag319, !dbg !62
  %cusan_alignMask321 = sub i64 %cusan_alignMask320, 1, !dbg !62
  %cusan_alignMask322 = xor i64 %cusan_alignMask321, -1, !dbg !62
  %cusan_alignedPtrInt323 = and i64 %cusan_rawPtrInt307, %cusan_alignMask322, !dbg !62
  %cusan_alignedPtr324 = inttoptr i64 %cusan_alignedPtrInt323 to ptr, !dbg !62
  %cusan_exactSize325 = load i64, ptr %cusan_alignedPtr324, align 8, !dbg !62
  %cusan_bound326 = add i64 %cusan_rawPtrInt307, 4, !dbg !62
  %cusan_sizeBound327 = add i64 %cusan_alignedPtrInt323, %cusan_exactSize325, !dbg !62
  %cusan_isInvalid328 = icmp ugt i64 %cusan_bound326, %cusan_sizeBound327, !dbg !62
  %cusan_accessOff329 = sub i64 %cusan_rawPtrInt307, %cusan_alignedPtrInt323, !dbg !62
  %cusan_isInvalidLeft330 = icmp slt i64 %cusan_accessOff329, 8, !dbg !62
  %cusan_isInvalid331 = or i1 %cusan_isInvalid328, %cusan_isInvalidLeft330, !dbg !62
  %cusan_isInvalidFinal332 = or i1 %cusan_isInvalid331, %cusan_isInvalidPtr306, !dbg !62
  %cusan_isInvalidOrEpoch333 = or i1 %cusan_isInvalidFinal332, %cusan_isEpochInvalidOrPtr317, !dbg !62
  br i1 %cusan_isInvalidOrEpoch333, label %cusan_warn334, label %mem.cont335, !dbg !62, !prof !18

mem.cont335:                                      ; preds = %cusan_warn334, %61
  %65 = load float, ptr %cusan_rawPtr308, align 4, !dbg !62, !tbaa !30, !cusan_instrumented !13
  %66 = zext nneg i32 %59 to i64, !dbg !63
  %67 = getelementptr inbounds nuw float, ptr %3, i64 %66, !dbg !63
  %cusan_origPtrInt88 = ptrtoint ptr %3 to i64, !dbg !63
  %cusan_gepPtrInt89 = ptrtoint ptr %67 to i64, !dbg !63
  %cusan_isLocalShifted90 = lshr i64 %cusan_origPtrInt88, 48, !dbg !63
  %cusan_isLocal91 = and i64 %cusan_isLocalShifted90, 1, !dbg !63
  %cusan_dynOff92 = mul i64 %cusan_isLocal91, 8, !dbg !63
  %cusan_dynOff93 = add i64 %cusan_dynOff92, 41, !dbg !63
  %cusan_tagPart94 = lshr i64 %cusan_origPtrInt88, %cusan_dynOff93, !dbg !63
  %cusan_tag95 = and i64 %cusan_tagPart94, 63, !dbg !63
  %cusan_shiftBaseSize96 = add i64 %cusan_tag95, 3, !dbg !63
  %cusan_leastBits97 = xor i64 %cusan_origPtrInt88, %cusan_gepPtrInt89, !dbg !63
  %cusan_isInvalid98 = lshr i64 %cusan_leastBits97, %cusan_shiftBaseSize96, !dbg !63
  %cusan_isInvalidCmp99 = icmp ugt i64 %cusan_isInvalid98, 0, !dbg !63
  %cusan_isInvalidZExt100 = zext i1 %cusan_isInvalidCmp99 to i64, !dbg !63
  %cusan_isInvalidShifted101 = shl i64 %cusan_isInvalidZExt100, 63, !dbg !63
  %cusan_newGEPInt102 = or i64 %cusan_gepPtrInt89, %cusan_isInvalidShifted101, !dbg !63
  %cusan_newGEP103 = inttoptr i64 %cusan_newGEPInt102 to ptr, !dbg !63
  %cusan_ptrInt336 = ptrtoint ptr %cusan_newGEP103 to i64, !dbg !63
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
  %68 = load float, ptr %cusan_rawPtr339, align 4, !dbg !63, !tbaa !30, !cusan_instrumented !13
  %69 = fmul contract float %65, %68, !dbg !64
  %70 = fadd contract float %58, %69, !dbg !65
  %cusan_ptrInt367 = ptrtoint ptr %cusan_newGEP to i64, !dbg !65
  %cusan_isInvalidPtr368 = icmp uge i64 %cusan_ptrInt367, -9223372036854775808, !dbg !65
  %cusan_rawPtrInt369 = and i64 %cusan_ptrInt367, -1152640029630136321, !dbg !65
  %cusan_rawPtr370 = inttoptr i64 %cusan_rawPtrInt369 to ptr, !dbg !65
  %cusan_isLocalShifted371 = lshr i64 %cusan_ptrInt367, 48, !dbg !65
  %cusan_isLocal372 = and i64 %cusan_isLocalShifted371, 1, !dbg !65
  %cusan_dynOff373 = mul i64 %cusan_isLocal372, 8, !dbg !65
  %cusan_dynOff374 = add i64 %cusan_dynOff373, 41, !dbg !65
  %cusan_ptrEpoch375 = lshr i64 %cusan_ptrInt367, 54, !dbg !65
  %cusan_ptrEpochCast376 = trunc i64 %cusan_ptrEpoch375 to i8, !dbg !65
  %cusan_isEpochInvalid377 = icmp ugt i8 %cusan_ptrEpochCast376, %cusan_epochRem, !dbg !65
  %cusan_isLocali1378 = trunc i64 %cusan_isLocal372 to i1, !dbg !65
  %cusan_isEpochInvalidOrPtr379 = and i1 %cusan_isEpochInvalid377, %cusan_isLocali1378, !dbg !65
  %cusan_tagPart380 = lshr i64 %cusan_ptrInt367, %cusan_dynOff374, !dbg !65
  %cusan_tag381 = and i64 %cusan_tagPart380, 63, !dbg !65
  %cusan_alignMask382 = shl i64 8, %cusan_tag381, !dbg !65
  %cusan_alignMask383 = sub i64 %cusan_alignMask382, 1, !dbg !65
  %cusan_alignMask384 = xor i64 %cusan_alignMask383, -1, !dbg !65
  %cusan_alignedPtrInt385 = and i64 %cusan_rawPtrInt369, %cusan_alignMask384, !dbg !65
  %cusan_alignedPtr386 = inttoptr i64 %cusan_alignedPtrInt385 to ptr, !dbg !65
  %cusan_exactSize387 = load i64, ptr %cusan_alignedPtr386, align 8, !dbg !65
  %cusan_bound388 = add i64 %cusan_rawPtrInt369, 4, !dbg !65
  %cusan_sizeBound389 = add i64 %cusan_alignedPtrInt385, %cusan_exactSize387, !dbg !65
  %cusan_isInvalid390 = icmp ugt i64 %cusan_bound388, %cusan_sizeBound389, !dbg !65
  %cusan_accessOff391 = sub i64 %cusan_rawPtrInt369, %cusan_alignedPtrInt385, !dbg !65
  %cusan_isInvalidLeft392 = icmp slt i64 %cusan_accessOff391, 8, !dbg !65
  %cusan_isInvalid393 = or i1 %cusan_isInvalid390, %cusan_isInvalidLeft392, !dbg !65
  %cusan_isInvalidFinal394 = or i1 %cusan_isInvalid393, %cusan_isInvalidPtr368, !dbg !65
  %cusan_isInvalidOrEpoch395 = or i1 %cusan_isInvalidFinal394, %cusan_isEpochInvalidOrPtr379, !dbg !65
  br i1 %cusan_isInvalidOrEpoch395, label %cusan_warn396, label %mem.cont397, !dbg !65, !prof !18

mem.cont397:                                      ; preds = %cusan_warn396, %mem.cont366
  store float %70, ptr %cusan_rawPtr370, align 4, !dbg !65, !tbaa !30, !cusan_instrumented !13
  br label %71, !dbg !69

71:                                               ; preds = %mem.cont397, %.loopexit, %mem.cont118, %mem.cont
  ret void, !dbg !69

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !48, !cusan_instrumented !13
  br label %mem.cont, !dbg !48

cusan_warn117:                                    ; preds = %24
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !13
  br label %mem.cont118, !dbg !58

cusan_warn148:                                    ; preds = %34
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !62, !cusan_instrumented !13
  br label %mem.cont149, !dbg !62

cusan_warn179:                                    ; preds = %mem.cont149
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !13
  br label %mem.cont180, !dbg !63

cusan_warn210:                                    ; preds = %mem.cont180
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !65, !cusan_instrumented !13
  br label %mem.cont211, !dbg !65

cusan_warn241:                                    ; preds = %mem.cont211
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !62, !cusan_instrumented !13
  br label %mem.cont242, !dbg !62

cusan_warn272:                                    ; preds = %mem.cont242
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !13
  br label %mem.cont273, !dbg !63

cusan_warn303:                                    ; preds = %mem.cont273
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !65, !cusan_instrumented !13
  br label %mem.cont304, !dbg !65

cusan_warn334:                                    ; preds = %61
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !62, !cusan_instrumented !13
  br label %mem.cont335, !dbg !62

cusan_warn365:                                    ; preds = %mem.cont335
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !13
  br label %mem.cont366, !dbg !63

cusan_warn396:                                    ; preds = %mem.cont366
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !65, !cusan_instrumented !13
  br label %mem.cont397, !dbg !65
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
!7 = !DIFile(filename: "bicg.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/BICG")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "bicg_kernel1", scope: !7, file: !7, line: 88, type: !12, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 90, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 90, column: 24, scope: !11)
!22 = !DILocation(line: 90, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 90, column: 37, scope: !11)
!26 = !DILocation(line: 90, column: 35, scope: !11)
!27 = !DILocation(line: 92, column: 9, scope: !11)
!28 = !DILocation(line: 93, column: 5, scope: !11)
!29 = !DILocation(line: 93, column: 10, scope: !11)
!30 = !{!31, !31, i64 0}
!31 = !{!"float", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !DILocation(line: 96, column: 19, scope: !11)
!35 = !DILocation(line: 96, column: 5, scope: !11)
!36 = !DILocation(line: 97, column: 15, scope: !11)
!37 = !DILocation(line: 97, column: 26, scope: !11)
!38 = !DILocation(line: 97, column: 31, scope: !11)
!39 = !DILocation(line: 97, column: 22, scope: !11)
!40 = !DILocation(line: 97, column: 20, scope: !11)
!41 = !DILocation(line: 97, column: 12, scope: !11)
!42 = !DILocation(line: 96, column: 30, scope: !11)
!43 = distinct !{!43, !35, !44, !45}
!44 = !DILocation(line: 98, column: 5, scope: !11)
!45 = !{!"llvm.loop.mustprogress"}
!46 = !DILocation(line: 100, column: 1, scope: !11)
!47 = distinct !DISubprogram(name: "bicg_kernel2", scope: !7, file: !7, line: 103, type: !12, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!48 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !49)
!49 = distinct !DILocation(line: 105, column: 11, scope: !47)
!50 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !51)
!51 = distinct !DILocation(line: 105, column: 24, scope: !47)
!52 = !DILocation(line: 105, column: 22, scope: !47)
!53 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !54)
!54 = distinct !DILocation(line: 105, column: 37, scope: !47)
!55 = !DILocation(line: 105, column: 35, scope: !47)
!56 = !DILocation(line: 107, column: 9, scope: !47)
!57 = !DILocation(line: 108, column: 5, scope: !47)
!58 = !DILocation(line: 108, column: 10, scope: !47)
!59 = !DILocation(line: 111, column: 19, scope: !47)
!60 = !DILocation(line: 111, column: 5, scope: !47)
!61 = !DILocation(line: 112, column: 24, scope: !47)
!62 = !DILocation(line: 112, column: 15, scope: !47)
!63 = !DILocation(line: 112, column: 31, scope: !47)
!64 = !DILocation(line: 112, column: 29, scope: !47)
!65 = !DILocation(line: 112, column: 12, scope: !47)
!66 = !DILocation(line: 111, column: 30, scope: !47)
!67 = distinct !{!67, !60, !68, !45}
!68 = !DILocation(line: 113, column: 5, scope: !47)
!69 = !DILocation(line: 115, column: 1, scope: !47)
