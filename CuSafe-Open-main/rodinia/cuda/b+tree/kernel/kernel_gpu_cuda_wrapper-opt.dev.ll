; ModuleID = 'kernel/kernel_gpu_cuda_wrapper.dev.ll'
source_filename = "kernel/kernel_gpu_cuda_wrapper.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.knode = type { i32, [257 x i32], [257 x i32], i8, i32 }
%struct.record = type { i32 }

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @findK(i64 noundef %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, ptr noundef captures(none) %4, ptr noundef captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef writeonly captures(none) %7) local_unnamed_addr #0 !dbg !11 {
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
  %9 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !15
  %10 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !15
  %11 = add i32 %10, %9, !dbg !15
  %12 = add i32 %cusan_tid_x, %11, !dbg !15
  %13 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !15
  %14 = mul i32 %cusan_blk_z, %13, !dbg !15
  %15 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !15
  %16 = add i32 %15, %14, !dbg !15
  %17 = add i32 %cusan_blk_x, %16, !dbg !15
  %18 = mul i32 %17, %blockSize, !dbg !15
  %19 = add i32 %12, %18, !dbg !15
  %cusan_epochIdx = urem i32 %19, 524288, !dbg !15
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !15
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !15
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !15
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !15
  %20 = add i64 %cusan_lowerV, 1, !dbg !15
  %cusan_isInvalidRight = icmp ugt i64 %20, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !15
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !15
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !15
  %cusan_isInvalid228 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !15
  br i1 %cusan_isInvalid228, label %cusan_warn, label %mem.cont, !dbg !15, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %8
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !15
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !15
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !15
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !20
  %23 = icmp sgt i64 %0, 0, !dbg !23
  %24 = zext nneg i32 %22 to i64
  br i1 %23, label %27, label %25, !dbg !24

25:                                               ; preds = %mem.cont
  %26 = zext nneg i32 %21 to i64, !dbg !25
  br label %.loopexit, !dbg !24

27:                                               ; preds = %mem.cont
  %28 = getelementptr inbounds nuw i64, ptr %4, i64 %24
  %cusan_origPtrInt = ptrtoint ptr %4 to i64
  %cusan_gepPtrInt = ptrtoint ptr %28 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff3 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff3
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %29 = zext nneg i32 %21 to i64
  %30 = getelementptr inbounds nuw i32, ptr %6, i64 %24
  %cusan_origPtrInt4 = ptrtoint ptr %6 to i64
  %cusan_gepPtrInt5 = ptrtoint ptr %30 to i64
  %cusan_isLocalShifted6 = lshr i64 %cusan_origPtrInt4, 48
  %cusan_isLocal7 = and i64 %cusan_isLocalShifted6, 1
  %cusan_dynOff8 = mul i64 %cusan_isLocal7, 8
  %cusan_dynOff9 = add i64 %cusan_dynOff8, 41
  %cusan_tagPart10 = lshr i64 %cusan_origPtrInt4, %cusan_dynOff9
  %cusan_tag11 = and i64 %cusan_tagPart10, 63
  %cusan_shiftBaseSize12 = add i64 %cusan_tag11, 3
  %cusan_leastBits13 = xor i64 %cusan_origPtrInt4, %cusan_gepPtrInt5
  %cusan_isInvalid14 = lshr i64 %cusan_leastBits13, %cusan_shiftBaseSize12
  %cusan_isInvalidCmp15 = icmp ugt i64 %cusan_isInvalid14, 0
  %cusan_isInvalidZExt16 = zext i1 %cusan_isInvalidCmp15 to i64
  %cusan_isInvalidShifted17 = shl i64 %cusan_isInvalidZExt16, 63
  %cusan_newGEPInt18 = or i64 %cusan_gepPtrInt5, %cusan_isInvalidShifted17
  %cusan_newGEP19 = inttoptr i64 %cusan_newGEPInt18 to ptr
  %31 = add nuw nsw i32 %21, 1
  %32 = zext nneg i32 %31 to i64
  %33 = getelementptr inbounds nuw i64, ptr %5, i64 %24
  %cusan_origPtrInt20 = ptrtoint ptr %5 to i64
  %cusan_gepPtrInt21 = ptrtoint ptr %33 to i64
  %cusan_isLocalShifted22 = lshr i64 %cusan_origPtrInt20, 48
  %cusan_isLocal23 = and i64 %cusan_isLocalShifted22, 1
  %cusan_dynOff24 = mul i64 %cusan_isLocal23, 8
  %cusan_dynOff25 = add i64 %cusan_dynOff24, 41
  %cusan_tagPart26 = lshr i64 %cusan_origPtrInt20, %cusan_dynOff25
  %cusan_tag27 = and i64 %cusan_tagPart26, 63
  %cusan_shiftBaseSize28 = add i64 %cusan_tag27, 3
  %cusan_leastBits29 = xor i64 %cusan_origPtrInt20, %cusan_gepPtrInt21
  %cusan_isInvalid30 = lshr i64 %cusan_leastBits29, %cusan_shiftBaseSize28
  %cusan_isInvalidCmp31 = icmp ugt i64 %cusan_isInvalid30, 0
  %cusan_isInvalidZExt32 = zext i1 %cusan_isInvalidCmp31 to i64
  %cusan_isInvalidShifted33 = shl i64 %cusan_isInvalidZExt32, 63
  %cusan_newGEPInt34 = or i64 %cusan_gepPtrInt21, %cusan_isInvalidShifted33
  %cusan_newGEP35 = inttoptr i64 %cusan_newGEPInt34 to ptr
  %34 = icmp eq i32 %21, 0
  br label %35, !dbg !24

35:                                               ; preds = %56, %27
  %36 = phi i32 [ 0, %27 ], [ %57, %56 ]
  %cusan_ptrInt = ptrtoint ptr %28 to i64, !dbg !26
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !26
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !26
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !26
  %cusan_isLocalShifted229 = lshr i64 %cusan_ptrInt, 48, !dbg !26
  %cusan_isLocal230 = and i64 %cusan_isLocalShifted229, 1, !dbg !26
  %cusan_dynOff231 = mul i64 %cusan_isLocal230, 8, !dbg !26
  %cusan_dynOff232 = add i64 %cusan_dynOff231, 41, !dbg !26
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !26
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !26
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !26
  %cusan_isLocali1 = trunc i64 %cusan_isLocal230 to i1, !dbg !26
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !26
  %cusan_tagPart233 = lshr i64 %cusan_ptrInt, %cusan_dynOff232, !dbg !26
  %cusan_tag234 = and i64 %cusan_tagPart233, 63, !dbg !26
  %cusan_alignMask = shl i64 8, %cusan_tag234, !dbg !26
  %cusan_alignMask235 = sub i64 %cusan_alignMask, 1, !dbg !26
  %cusan_alignMask236 = xor i64 %cusan_alignMask235, -1, !dbg !26
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask236, !dbg !26
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !26
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !26
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !26
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !26
  %cusan_isInvalid237 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !26
  %cusan_accessOff238 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !26
  %cusan_isInvalidLeft239 = icmp slt i64 %cusan_accessOff238, 8, !dbg !26
  %cusan_isInvalid240 = or i1 %cusan_isInvalid237, %cusan_isInvalidLeft239, !dbg !26
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid240, %cusan_isInvalidPtr, !dbg !26
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !26
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn241, label %mem.cont242, !dbg !26, !prof !19

mem.cont242:                                      ; preds = %cusan_warn241, %35
  %37 = load i64, ptr %cusan_rawPtr, align 8, !dbg !26, !tbaa !27, !cusan_instrumented !14
  %38 = getelementptr inbounds %struct.knode, ptr %1, i64 %37, i32 2, i64 %29, !dbg !31
  %cusan_origPtrInt36 = ptrtoint ptr %1 to i64, !dbg !31
  %cusan_gepPtrInt37 = ptrtoint ptr %38 to i64, !dbg !31
  %cusan_isLocalShifted38 = lshr i64 %cusan_origPtrInt36, 48, !dbg !31
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !31
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !31
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !31
  %cusan_tagPart42 = lshr i64 %cusan_origPtrInt36, %cusan_dynOff41, !dbg !31
  %cusan_tag43 = and i64 %cusan_tagPart42, 63, !dbg !31
  %cusan_shiftBaseSize44 = add i64 %cusan_tag43, 3, !dbg !31
  %cusan_leastBits45 = xor i64 %cusan_origPtrInt36, %cusan_gepPtrInt37, !dbg !31
  %cusan_isInvalid46 = lshr i64 %cusan_leastBits45, %cusan_shiftBaseSize44, !dbg !31
  %cusan_isInvalidCmp47 = icmp ugt i64 %cusan_isInvalid46, 0, !dbg !31
  %cusan_isInvalidZExt48 = zext i1 %cusan_isInvalidCmp47 to i64, !dbg !31
  %cusan_isInvalidShifted49 = shl i64 %cusan_isInvalidZExt48, 63, !dbg !31
  %cusan_newGEPInt50 = or i64 %cusan_gepPtrInt37, %cusan_isInvalidShifted49, !dbg !31
  %cusan_newGEP51 = inttoptr i64 %cusan_newGEPInt50 to ptr, !dbg !31
  %cusan_ptrInt243 = ptrtoint ptr %cusan_newGEP51 to i64, !dbg !31
  %cusan_isInvalidPtr244 = icmp uge i64 %cusan_ptrInt243, -9223372036854775808, !dbg !31
  %cusan_rawPtrInt245 = and i64 %cusan_ptrInt243, -1152640029630136321, !dbg !31
  %cusan_rawPtr246 = inttoptr i64 %cusan_rawPtrInt245 to ptr, !dbg !31
  %cusan_isLocalShifted247 = lshr i64 %cusan_ptrInt243, 48, !dbg !31
  %cusan_isLocal248 = and i64 %cusan_isLocalShifted247, 1, !dbg !31
  %cusan_dynOff249 = mul i64 %cusan_isLocal248, 8, !dbg !31
  %cusan_dynOff250 = add i64 %cusan_dynOff249, 41, !dbg !31
  %cusan_ptrEpoch251 = lshr i64 %cusan_ptrInt243, 54, !dbg !31
  %cusan_ptrEpochCast252 = trunc i64 %cusan_ptrEpoch251 to i8, !dbg !31
  %cusan_isEpochInvalid253 = icmp ugt i8 %cusan_ptrEpochCast252, %cusan_epochRem, !dbg !31
  %cusan_isLocali1254 = trunc i64 %cusan_isLocal248 to i1, !dbg !31
  %cusan_isEpochInvalidOrPtr255 = and i1 %cusan_isEpochInvalid253, %cusan_isLocali1254, !dbg !31
  %cusan_tagPart256 = lshr i64 %cusan_ptrInt243, %cusan_dynOff250, !dbg !31
  %cusan_tag257 = and i64 %cusan_tagPart256, 63, !dbg !31
  %cusan_alignMask258 = shl i64 8, %cusan_tag257, !dbg !31
  %cusan_alignMask259 = sub i64 %cusan_alignMask258, 1, !dbg !31
  %cusan_alignMask260 = xor i64 %cusan_alignMask259, -1, !dbg !31
  %cusan_alignedPtrInt261 = and i64 %cusan_rawPtrInt245, %cusan_alignMask260, !dbg !31
  %cusan_alignedPtr262 = inttoptr i64 %cusan_alignedPtrInt261 to ptr, !dbg !31
  %cusan_exactSize263 = load i64, ptr %cusan_alignedPtr262, align 8, !dbg !31
  %cusan_bound264 = add i64 %cusan_rawPtrInt245, 4, !dbg !31
  %cusan_sizeBound265 = add i64 %cusan_alignedPtrInt261, %cusan_exactSize263, !dbg !31
  %cusan_isInvalid266 = icmp ugt i64 %cusan_bound264, %cusan_sizeBound265, !dbg !31
  %cusan_accessOff267 = sub i64 %cusan_rawPtrInt245, %cusan_alignedPtrInt261, !dbg !31
  %cusan_isInvalidLeft268 = icmp slt i64 %cusan_accessOff267, 8, !dbg !31
  %cusan_isInvalid269 = or i1 %cusan_isInvalid266, %cusan_isInvalidLeft268, !dbg !31
  %cusan_isInvalidFinal270 = or i1 %cusan_isInvalid269, %cusan_isInvalidPtr244, !dbg !31
  %cusan_isInvalidOrEpoch271 = or i1 %cusan_isInvalidFinal270, %cusan_isEpochInvalidOrPtr255, !dbg !31
  br i1 %cusan_isInvalidOrEpoch271, label %cusan_warn272, label %mem.cont273, !dbg !31, !prof !19

mem.cont273:                                      ; preds = %cusan_warn272, %mem.cont242
  %39 = load i32, ptr %cusan_rawPtr246, align 4, !dbg !31, !tbaa !32, !cusan_instrumented !14
  %cusan_ptrInt274 = ptrtoint ptr %cusan_newGEP19 to i64, !dbg !34
  %cusan_isInvalidPtr275 = icmp uge i64 %cusan_ptrInt274, -9223372036854775808, !dbg !34
  %cusan_rawPtrInt276 = and i64 %cusan_ptrInt274, -1152640029630136321, !dbg !34
  %cusan_rawPtr277 = inttoptr i64 %cusan_rawPtrInt276 to ptr, !dbg !34
  %cusan_isLocalShifted278 = lshr i64 %cusan_ptrInt274, 48, !dbg !34
  %cusan_isLocal279 = and i64 %cusan_isLocalShifted278, 1, !dbg !34
  %cusan_dynOff280 = mul i64 %cusan_isLocal279, 8, !dbg !34
  %cusan_dynOff281 = add i64 %cusan_dynOff280, 41, !dbg !34
  %cusan_ptrEpoch282 = lshr i64 %cusan_ptrInt274, 54, !dbg !34
  %cusan_ptrEpochCast283 = trunc i64 %cusan_ptrEpoch282 to i8, !dbg !34
  %cusan_isEpochInvalid284 = icmp ugt i8 %cusan_ptrEpochCast283, %cusan_epochRem, !dbg !34
  %cusan_isLocali1285 = trunc i64 %cusan_isLocal279 to i1, !dbg !34
  %cusan_isEpochInvalidOrPtr286 = and i1 %cusan_isEpochInvalid284, %cusan_isLocali1285, !dbg !34
  %cusan_tagPart287 = lshr i64 %cusan_ptrInt274, %cusan_dynOff281, !dbg !34
  %cusan_tag288 = and i64 %cusan_tagPart287, 63, !dbg !34
  %cusan_alignMask289 = shl i64 8, %cusan_tag288, !dbg !34
  %cusan_alignMask290 = sub i64 %cusan_alignMask289, 1, !dbg !34
  %cusan_alignMask291 = xor i64 %cusan_alignMask290, -1, !dbg !34
  %cusan_alignedPtrInt292 = and i64 %cusan_rawPtrInt276, %cusan_alignMask291, !dbg !34
  %cusan_alignedPtr293 = inttoptr i64 %cusan_alignedPtrInt292 to ptr, !dbg !34
  %cusan_exactSize294 = load i64, ptr %cusan_alignedPtr293, align 8, !dbg !34
  %cusan_bound295 = add i64 %cusan_rawPtrInt276, 4, !dbg !34
  %cusan_sizeBound296 = add i64 %cusan_alignedPtrInt292, %cusan_exactSize294, !dbg !34
  %cusan_isInvalid297 = icmp ugt i64 %cusan_bound295, %cusan_sizeBound296, !dbg !34
  %cusan_accessOff298 = sub i64 %cusan_rawPtrInt276, %cusan_alignedPtrInt292, !dbg !34
  %cusan_isInvalidLeft299 = icmp slt i64 %cusan_accessOff298, 8, !dbg !34
  %cusan_isInvalid300 = or i1 %cusan_isInvalid297, %cusan_isInvalidLeft299, !dbg !34
  %cusan_isInvalidFinal301 = or i1 %cusan_isInvalid300, %cusan_isInvalidPtr275, !dbg !34
  %cusan_isInvalidOrEpoch302 = or i1 %cusan_isInvalidFinal301, %cusan_isEpochInvalidOrPtr286, !dbg !34
  br i1 %cusan_isInvalidOrEpoch302, label %cusan_warn303, label %mem.cont304, !dbg !34, !prof !19

mem.cont304:                                      ; preds = %cusan_warn303, %mem.cont273
  %40 = load i32, ptr %cusan_rawPtr277, align 4, !dbg !34, !tbaa !32, !cusan_instrumented !14
  %41 = icmp sgt i32 %39, %40, !dbg !35
  br i1 %41, label %53, label %42, !dbg !36

42:                                               ; preds = %mem.cont304
  %43 = getelementptr inbounds %struct.knode, ptr %1, i64 %37, i32 2, i64 %32, !dbg !37
  %cusan_origPtrInt52 = ptrtoint ptr %1 to i64, !dbg !37
  %cusan_gepPtrInt53 = ptrtoint ptr %43 to i64, !dbg !37
  %cusan_isLocalShifted54 = lshr i64 %cusan_origPtrInt52, 48, !dbg !37
  %cusan_isLocal55 = and i64 %cusan_isLocalShifted54, 1, !dbg !37
  %cusan_dynOff56 = mul i64 %cusan_isLocal55, 8, !dbg !37
  %cusan_dynOff57 = add i64 %cusan_dynOff56, 41, !dbg !37
  %cusan_tagPart58 = lshr i64 %cusan_origPtrInt52, %cusan_dynOff57, !dbg !37
  %cusan_tag59 = and i64 %cusan_tagPart58, 63, !dbg !37
  %cusan_shiftBaseSize60 = add i64 %cusan_tag59, 3, !dbg !37
  %cusan_leastBits61 = xor i64 %cusan_origPtrInt52, %cusan_gepPtrInt53, !dbg !37
  %cusan_isInvalid62 = lshr i64 %cusan_leastBits61, %cusan_shiftBaseSize60, !dbg !37
  %cusan_isInvalidCmp63 = icmp ugt i64 %cusan_isInvalid62, 0, !dbg !37
  %cusan_isInvalidZExt64 = zext i1 %cusan_isInvalidCmp63 to i64, !dbg !37
  %cusan_isInvalidShifted65 = shl i64 %cusan_isInvalidZExt64, 63, !dbg !37
  %cusan_newGEPInt66 = or i64 %cusan_gepPtrInt53, %cusan_isInvalidShifted65, !dbg !37
  %cusan_newGEP67 = inttoptr i64 %cusan_newGEPInt66 to ptr, !dbg !37
  %cusan_ptrInt305 = ptrtoint ptr %cusan_newGEP67 to i64, !dbg !37
  %cusan_isInvalidPtr306 = icmp uge i64 %cusan_ptrInt305, -9223372036854775808, !dbg !37
  %cusan_rawPtrInt307 = and i64 %cusan_ptrInt305, -1152640029630136321, !dbg !37
  %cusan_rawPtr308 = inttoptr i64 %cusan_rawPtrInt307 to ptr, !dbg !37
  %cusan_isLocalShifted309 = lshr i64 %cusan_ptrInt305, 48, !dbg !37
  %cusan_isLocal310 = and i64 %cusan_isLocalShifted309, 1, !dbg !37
  %cusan_dynOff311 = mul i64 %cusan_isLocal310, 8, !dbg !37
  %cusan_dynOff312 = add i64 %cusan_dynOff311, 41, !dbg !37
  %cusan_ptrEpoch313 = lshr i64 %cusan_ptrInt305, 54, !dbg !37
  %cusan_ptrEpochCast314 = trunc i64 %cusan_ptrEpoch313 to i8, !dbg !37
  %cusan_isEpochInvalid315 = icmp ugt i8 %cusan_ptrEpochCast314, %cusan_epochRem, !dbg !37
  %cusan_isLocali1316 = trunc i64 %cusan_isLocal310 to i1, !dbg !37
  %cusan_isEpochInvalidOrPtr317 = and i1 %cusan_isEpochInvalid315, %cusan_isLocali1316, !dbg !37
  %cusan_tagPart318 = lshr i64 %cusan_ptrInt305, %cusan_dynOff312, !dbg !37
  %cusan_tag319 = and i64 %cusan_tagPart318, 63, !dbg !37
  %cusan_alignMask320 = shl i64 8, %cusan_tag319, !dbg !37
  %cusan_alignMask321 = sub i64 %cusan_alignMask320, 1, !dbg !37
  %cusan_alignMask322 = xor i64 %cusan_alignMask321, -1, !dbg !37
  %cusan_alignedPtrInt323 = and i64 %cusan_rawPtrInt307, %cusan_alignMask322, !dbg !37
  %cusan_alignedPtr324 = inttoptr i64 %cusan_alignedPtrInt323 to ptr, !dbg !37
  %cusan_exactSize325 = load i64, ptr %cusan_alignedPtr324, align 8, !dbg !37
  %cusan_bound326 = add i64 %cusan_rawPtrInt307, 4, !dbg !37
  %cusan_sizeBound327 = add i64 %cusan_alignedPtrInt323, %cusan_exactSize325, !dbg !37
  %cusan_isInvalid328 = icmp ugt i64 %cusan_bound326, %cusan_sizeBound327, !dbg !37
  %cusan_accessOff329 = sub i64 %cusan_rawPtrInt307, %cusan_alignedPtrInt323, !dbg !37
  %cusan_isInvalidLeft330 = icmp slt i64 %cusan_accessOff329, 8, !dbg !37
  %cusan_isInvalid331 = or i1 %cusan_isInvalid328, %cusan_isInvalidLeft330, !dbg !37
  %cusan_isInvalidFinal332 = or i1 %cusan_isInvalid331, %cusan_isInvalidPtr306, !dbg !37
  %cusan_isInvalidOrEpoch333 = or i1 %cusan_isInvalidFinal332, %cusan_isEpochInvalidOrPtr317, !dbg !37
  br i1 %cusan_isInvalidOrEpoch333, label %cusan_warn334, label %mem.cont335, !dbg !37, !prof !19

mem.cont335:                                      ; preds = %cusan_warn334, %42
  %44 = load i32, ptr %cusan_rawPtr308, align 4, !dbg !37, !tbaa !32, !cusan_instrumented !14
  %45 = icmp sgt i32 %44, %40, !dbg !38
  br i1 %45, label %46, label %53, !dbg !36

46:                                               ; preds = %mem.cont335
  %cusan_ptrInt336 = ptrtoint ptr %33 to i64, !dbg !39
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
  %cusan_bound357 = add i64 %cusan_rawPtrInt338, 8, !dbg !39
  %cusan_sizeBound358 = add i64 %cusan_alignedPtrInt354, %cusan_exactSize356, !dbg !39
  %cusan_isInvalid359 = icmp ugt i64 %cusan_bound357, %cusan_sizeBound358, !dbg !39
  %cusan_accessOff360 = sub i64 %cusan_rawPtrInt338, %cusan_alignedPtrInt354, !dbg !39
  %cusan_isInvalidLeft361 = icmp slt i64 %cusan_accessOff360, 8, !dbg !39
  %cusan_isInvalid362 = or i1 %cusan_isInvalid359, %cusan_isInvalidLeft361, !dbg !39
  %cusan_isInvalidFinal363 = or i1 %cusan_isInvalid362, %cusan_isInvalidPtr337, !dbg !39
  %cusan_isInvalidOrEpoch364 = or i1 %cusan_isInvalidFinal363, %cusan_isEpochInvalidOrPtr348, !dbg !39
  br i1 %cusan_isInvalidOrEpoch364, label %cusan_warn365, label %mem.cont366, !dbg !39, !prof !19

mem.cont366:                                      ; preds = %cusan_warn365, %46
  %47 = load i64, ptr %cusan_rawPtr339, align 8, !dbg !39, !tbaa !27, !cusan_instrumented !14
  %48 = getelementptr inbounds %struct.knode, ptr %1, i64 %47, i32 1, i64 %29, !dbg !40
  %cusan_origPtrInt68 = ptrtoint ptr %1 to i64, !dbg !40
  %cusan_gepPtrInt69 = ptrtoint ptr %48 to i64, !dbg !40
  %cusan_isLocalShifted70 = lshr i64 %cusan_origPtrInt68, 48, !dbg !40
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !40
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 8, !dbg !40
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !40
  %cusan_tagPart74 = lshr i64 %cusan_origPtrInt68, %cusan_dynOff73, !dbg !40
  %cusan_tag75 = and i64 %cusan_tagPart74, 63, !dbg !40
  %cusan_shiftBaseSize76 = add i64 %cusan_tag75, 3, !dbg !40
  %cusan_leastBits77 = xor i64 %cusan_origPtrInt68, %cusan_gepPtrInt69, !dbg !40
  %cusan_isInvalid78 = lshr i64 %cusan_leastBits77, %cusan_shiftBaseSize76, !dbg !40
  %cusan_isInvalidCmp79 = icmp ugt i64 %cusan_isInvalid78, 0, !dbg !40
  %cusan_isInvalidZExt80 = zext i1 %cusan_isInvalidCmp79 to i64, !dbg !40
  %cusan_isInvalidShifted81 = shl i64 %cusan_isInvalidZExt80, 63, !dbg !40
  %cusan_newGEPInt82 = or i64 %cusan_gepPtrInt69, %cusan_isInvalidShifted81, !dbg !40
  %cusan_newGEP83 = inttoptr i64 %cusan_newGEPInt82 to ptr, !dbg !40
  %cusan_ptrInt367 = ptrtoint ptr %cusan_newGEP83 to i64, !dbg !40
  %cusan_isInvalidPtr368 = icmp uge i64 %cusan_ptrInt367, -9223372036854775808, !dbg !40
  %cusan_rawPtrInt369 = and i64 %cusan_ptrInt367, -1152640029630136321, !dbg !40
  %cusan_rawPtr370 = inttoptr i64 %cusan_rawPtrInt369 to ptr, !dbg !40
  %cusan_isLocalShifted371 = lshr i64 %cusan_ptrInt367, 48, !dbg !40
  %cusan_isLocal372 = and i64 %cusan_isLocalShifted371, 1, !dbg !40
  %cusan_dynOff373 = mul i64 %cusan_isLocal372, 8, !dbg !40
  %cusan_dynOff374 = add i64 %cusan_dynOff373, 41, !dbg !40
  %cusan_ptrEpoch375 = lshr i64 %cusan_ptrInt367, 54, !dbg !40
  %cusan_ptrEpochCast376 = trunc i64 %cusan_ptrEpoch375 to i8, !dbg !40
  %cusan_isEpochInvalid377 = icmp ugt i8 %cusan_ptrEpochCast376, %cusan_epochRem, !dbg !40
  %cusan_isLocali1378 = trunc i64 %cusan_isLocal372 to i1, !dbg !40
  %cusan_isEpochInvalidOrPtr379 = and i1 %cusan_isEpochInvalid377, %cusan_isLocali1378, !dbg !40
  %cusan_tagPart380 = lshr i64 %cusan_ptrInt367, %cusan_dynOff374, !dbg !40
  %cusan_tag381 = and i64 %cusan_tagPart380, 63, !dbg !40
  %cusan_alignMask382 = shl i64 8, %cusan_tag381, !dbg !40
  %cusan_alignMask383 = sub i64 %cusan_alignMask382, 1, !dbg !40
  %cusan_alignMask384 = xor i64 %cusan_alignMask383, -1, !dbg !40
  %cusan_alignedPtrInt385 = and i64 %cusan_rawPtrInt369, %cusan_alignMask384, !dbg !40
  %cusan_alignedPtr386 = inttoptr i64 %cusan_alignedPtrInt385 to ptr, !dbg !40
  %cusan_exactSize387 = load i64, ptr %cusan_alignedPtr386, align 8, !dbg !40
  %cusan_bound388 = add i64 %cusan_rawPtrInt369, 4, !dbg !40
  %cusan_sizeBound389 = add i64 %cusan_alignedPtrInt385, %cusan_exactSize387, !dbg !40
  %cusan_isInvalid390 = icmp ugt i64 %cusan_bound388, %cusan_sizeBound389, !dbg !40
  %cusan_accessOff391 = sub i64 %cusan_rawPtrInt369, %cusan_alignedPtrInt385, !dbg !40
  %cusan_isInvalidLeft392 = icmp slt i64 %cusan_accessOff391, 8, !dbg !40
  %cusan_isInvalid393 = or i1 %cusan_isInvalid390, %cusan_isInvalidLeft392, !dbg !40
  %cusan_isInvalidFinal394 = or i1 %cusan_isInvalid393, %cusan_isInvalidPtr368, !dbg !40
  %cusan_isInvalidOrEpoch395 = or i1 %cusan_isInvalidFinal394, %cusan_isEpochInvalidOrPtr379, !dbg !40
  br i1 %cusan_isInvalidOrEpoch395, label %cusan_warn396, label %mem.cont397, !dbg !40, !prof !19

mem.cont397:                                      ; preds = %cusan_warn396, %mem.cont366
  %49 = load i32, ptr %cusan_rawPtr370, align 4, !dbg !40, !tbaa !32, !cusan_instrumented !14
  %50 = sext i32 %49 to i64, !dbg !40
  %51 = icmp sgt i64 %2, %50, !dbg !41
  br i1 %51, label %52, label %53, !dbg !41

52:                                               ; preds = %mem.cont397
  %cusan_ptrInt398 = ptrtoint ptr %33 to i64, !dbg !42
  %cusan_isInvalidPtr399 = icmp uge i64 %cusan_ptrInt398, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt400 = and i64 %cusan_ptrInt398, -1152640029630136321, !dbg !42
  %cusan_rawPtr401 = inttoptr i64 %cusan_rawPtrInt400 to ptr, !dbg !42
  %cusan_isLocalShifted402 = lshr i64 %cusan_ptrInt398, 48, !dbg !42
  %cusan_isLocal403 = and i64 %cusan_isLocalShifted402, 1, !dbg !42
  %cusan_dynOff404 = mul i64 %cusan_isLocal403, 8, !dbg !42
  %cusan_dynOff405 = add i64 %cusan_dynOff404, 41, !dbg !42
  %cusan_ptrEpoch406 = lshr i64 %cusan_ptrInt398, 54, !dbg !42
  %cusan_ptrEpochCast407 = trunc i64 %cusan_ptrEpoch406 to i8, !dbg !42
  %cusan_isEpochInvalid408 = icmp ugt i8 %cusan_ptrEpochCast407, %cusan_epochRem, !dbg !42
  %cusan_isLocali1409 = trunc i64 %cusan_isLocal403 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr410 = and i1 %cusan_isEpochInvalid408, %cusan_isLocali1409, !dbg !42
  %cusan_tagPart411 = lshr i64 %cusan_ptrInt398, %cusan_dynOff405, !dbg !42
  %cusan_tag412 = and i64 %cusan_tagPart411, 63, !dbg !42
  %cusan_alignMask413 = shl i64 8, %cusan_tag412, !dbg !42
  %cusan_alignMask414 = sub i64 %cusan_alignMask413, 1, !dbg !42
  %cusan_alignMask415 = xor i64 %cusan_alignMask414, -1, !dbg !42
  %cusan_alignedPtrInt416 = and i64 %cusan_rawPtrInt400, %cusan_alignMask415, !dbg !42
  %cusan_alignedPtr417 = inttoptr i64 %cusan_alignedPtrInt416 to ptr, !dbg !42
  %cusan_exactSize418 = load i64, ptr %cusan_alignedPtr417, align 8, !dbg !42
  %cusan_bound419 = add i64 %cusan_rawPtrInt400, 8, !dbg !42
  %cusan_sizeBound420 = add i64 %cusan_alignedPtrInt416, %cusan_exactSize418, !dbg !42
  %cusan_isInvalid421 = icmp ugt i64 %cusan_bound419, %cusan_sizeBound420, !dbg !42
  %cusan_accessOff422 = sub i64 %cusan_rawPtrInt400, %cusan_alignedPtrInt416, !dbg !42
  %cusan_isInvalidLeft423 = icmp slt i64 %cusan_accessOff422, 8, !dbg !42
  %cusan_isInvalid424 = or i1 %cusan_isInvalid421, %cusan_isInvalidLeft423, !dbg !42
  %cusan_isInvalidFinal425 = or i1 %cusan_isInvalid424, %cusan_isInvalidPtr399, !dbg !42
  %cusan_isInvalidOrEpoch426 = or i1 %cusan_isInvalidFinal425, %cusan_isEpochInvalidOrPtr410, !dbg !42
  br i1 %cusan_isInvalidOrEpoch426, label %cusan_warn427, label %mem.cont428, !dbg !42, !prof !19

mem.cont428:                                      ; preds = %cusan_warn427, %52
  store i64 %50, ptr %cusan_rawPtr401, align 8, !dbg !42, !tbaa !27, !cusan_instrumented !14
  br label %53, !dbg !43

53:                                               ; preds = %mem.cont428, %mem.cont397, %mem.cont335, %mem.cont304
  tail call void @llvm.nvvm.barrier0(), !dbg !44
  br i1 %34, label %54, label %56, !dbg !45

54:                                               ; preds = %53
  %cusan_ptrInt429 = ptrtoint ptr %cusan_newGEP35 to i64, !dbg !46
  %cusan_isInvalidPtr430 = icmp uge i64 %cusan_ptrInt429, -9223372036854775808, !dbg !46
  %cusan_rawPtrInt431 = and i64 %cusan_ptrInt429, -1152640029630136321, !dbg !46
  %cusan_rawPtr432 = inttoptr i64 %cusan_rawPtrInt431 to ptr, !dbg !46
  %cusan_isLocalShifted433 = lshr i64 %cusan_ptrInt429, 48, !dbg !46
  %cusan_isLocal434 = and i64 %cusan_isLocalShifted433, 1, !dbg !46
  %cusan_dynOff435 = mul i64 %cusan_isLocal434, 8, !dbg !46
  %cusan_dynOff436 = add i64 %cusan_dynOff435, 41, !dbg !46
  %cusan_ptrEpoch437 = lshr i64 %cusan_ptrInt429, 54, !dbg !46
  %cusan_ptrEpochCast438 = trunc i64 %cusan_ptrEpoch437 to i8, !dbg !46
  %cusan_isEpochInvalid439 = icmp ugt i8 %cusan_ptrEpochCast438, %cusan_epochRem, !dbg !46
  %cusan_isLocali1440 = trunc i64 %cusan_isLocal434 to i1, !dbg !46
  %cusan_isEpochInvalidOrPtr441 = and i1 %cusan_isEpochInvalid439, %cusan_isLocali1440, !dbg !46
  %cusan_tagPart442 = lshr i64 %cusan_ptrInt429, %cusan_dynOff436, !dbg !46
  %cusan_tag443 = and i64 %cusan_tagPart442, 63, !dbg !46
  %cusan_alignMask444 = shl i64 8, %cusan_tag443, !dbg !46
  %cusan_alignMask445 = sub i64 %cusan_alignMask444, 1, !dbg !46
  %cusan_alignMask446 = xor i64 %cusan_alignMask445, -1, !dbg !46
  %cusan_alignedPtrInt447 = and i64 %cusan_rawPtrInt431, %cusan_alignMask446, !dbg !46
  %cusan_alignedPtr448 = inttoptr i64 %cusan_alignedPtrInt447 to ptr, !dbg !46
  %cusan_exactSize449 = load i64, ptr %cusan_alignedPtr448, align 8, !dbg !46
  %cusan_bound450 = add i64 %cusan_rawPtrInt431, 8, !dbg !46
  %cusan_sizeBound451 = add i64 %cusan_alignedPtrInt447, %cusan_exactSize449, !dbg !46
  %cusan_isInvalid452 = icmp ugt i64 %cusan_bound450, %cusan_sizeBound451, !dbg !46
  %cusan_accessOff453 = sub i64 %cusan_rawPtrInt431, %cusan_alignedPtrInt447, !dbg !46
  %cusan_isInvalidLeft454 = icmp slt i64 %cusan_accessOff453, 8, !dbg !46
  %cusan_isInvalid455 = or i1 %cusan_isInvalid452, %cusan_isInvalidLeft454, !dbg !46
  %cusan_isInvalidFinal456 = or i1 %cusan_isInvalid455, %cusan_isInvalidPtr430, !dbg !46
  %cusan_isInvalidOrEpoch457 = or i1 %cusan_isInvalidFinal456, %cusan_isEpochInvalidOrPtr441, !dbg !46
  br i1 %cusan_isInvalidOrEpoch457, label %cusan_warn458, label %mem.cont459, !dbg !46, !prof !19

mem.cont459:                                      ; preds = %cusan_warn458, %54
  %55 = load i64, ptr %cusan_rawPtr432, align 8, !dbg !46, !tbaa !27, !cusan_instrumented !14
  %cusan_ptrInt460 = ptrtoint ptr %cusan_newGEP to i64, !dbg !47
  %cusan_isInvalidPtr461 = icmp uge i64 %cusan_ptrInt460, -9223372036854775808, !dbg !47
  %cusan_rawPtrInt462 = and i64 %cusan_ptrInt460, -1152640029630136321, !dbg !47
  %cusan_rawPtr463 = inttoptr i64 %cusan_rawPtrInt462 to ptr, !dbg !47
  %cusan_isLocalShifted464 = lshr i64 %cusan_ptrInt460, 48, !dbg !47
  %cusan_isLocal465 = and i64 %cusan_isLocalShifted464, 1, !dbg !47
  %cusan_dynOff466 = mul i64 %cusan_isLocal465, 8, !dbg !47
  %cusan_dynOff467 = add i64 %cusan_dynOff466, 41, !dbg !47
  %cusan_ptrEpoch468 = lshr i64 %cusan_ptrInt460, 54, !dbg !47
  %cusan_ptrEpochCast469 = trunc i64 %cusan_ptrEpoch468 to i8, !dbg !47
  %cusan_isEpochInvalid470 = icmp ugt i8 %cusan_ptrEpochCast469, %cusan_epochRem, !dbg !47
  %cusan_isLocali1471 = trunc i64 %cusan_isLocal465 to i1, !dbg !47
  %cusan_isEpochInvalidOrPtr472 = and i1 %cusan_isEpochInvalid470, %cusan_isLocali1471, !dbg !47
  %cusan_tagPart473 = lshr i64 %cusan_ptrInt460, %cusan_dynOff467, !dbg !47
  %cusan_tag474 = and i64 %cusan_tagPart473, 63, !dbg !47
  %cusan_alignMask475 = shl i64 8, %cusan_tag474, !dbg !47
  %cusan_alignMask476 = sub i64 %cusan_alignMask475, 1, !dbg !47
  %cusan_alignMask477 = xor i64 %cusan_alignMask476, -1, !dbg !47
  %cusan_alignedPtrInt478 = and i64 %cusan_rawPtrInt462, %cusan_alignMask477, !dbg !47
  %cusan_alignedPtr479 = inttoptr i64 %cusan_alignedPtrInt478 to ptr, !dbg !47
  %cusan_exactSize480 = load i64, ptr %cusan_alignedPtr479, align 8, !dbg !47
  %cusan_bound481 = add i64 %cusan_rawPtrInt462, 8, !dbg !47
  %cusan_sizeBound482 = add i64 %cusan_alignedPtrInt478, %cusan_exactSize480, !dbg !47
  %cusan_isInvalid483 = icmp ugt i64 %cusan_bound481, %cusan_sizeBound482, !dbg !47
  %cusan_accessOff484 = sub i64 %cusan_rawPtrInt462, %cusan_alignedPtrInt478, !dbg !47
  %cusan_isInvalidLeft485 = icmp slt i64 %cusan_accessOff484, 8, !dbg !47
  %cusan_isInvalid486 = or i1 %cusan_isInvalid483, %cusan_isInvalidLeft485, !dbg !47
  %cusan_isInvalidFinal487 = or i1 %cusan_isInvalid486, %cusan_isInvalidPtr461, !dbg !47
  %cusan_isInvalidOrEpoch488 = or i1 %cusan_isInvalidFinal487, %cusan_isEpochInvalidOrPtr472, !dbg !47
  br i1 %cusan_isInvalidOrEpoch488, label %cusan_warn489, label %mem.cont490, !dbg !47, !prof !19

mem.cont490:                                      ; preds = %cusan_warn489, %mem.cont459
  store i64 %55, ptr %cusan_rawPtr463, align 8, !dbg !47, !tbaa !27, !cusan_instrumented !14
  br label %56, !dbg !48

56:                                               ; preds = %mem.cont490, %53
  tail call void @llvm.nvvm.barrier0(), !dbg !49
  %57 = add nuw nsw i32 %36, 1, !dbg !50
  %58 = zext nneg i32 %57 to i64, !dbg !51
  %59 = icmp samesign ugt i64 %0, %58, !dbg !23
  br i1 %59, label %35, label %.loopexit.loopexit, !dbg !24, !llvm.loop !52

.loopexit.loopexit:                               ; preds = %56
  br label %.loopexit, !dbg !55

.loopexit:                                        ; preds = %.loopexit.loopexit, %25
  %60 = phi i64 [ %26, %25 ], [ %29, %.loopexit.loopexit ], !dbg !25
  %61 = getelementptr inbounds nuw i64, ptr %4, i64 %24, !dbg !55
  %cusan_origPtrInt84 = ptrtoint ptr %4 to i64, !dbg !55
  %cusan_gepPtrInt85 = ptrtoint ptr %61 to i64, !dbg !55
  %cusan_isLocalShifted86 = lshr i64 %cusan_origPtrInt84, 48, !dbg !55
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1, !dbg !55
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8, !dbg !55
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41, !dbg !55
  %cusan_tagPart90 = lshr i64 %cusan_origPtrInt84, %cusan_dynOff89, !dbg !55
  %cusan_tag91 = and i64 %cusan_tagPart90, 63, !dbg !55
  %cusan_shiftBaseSize92 = add i64 %cusan_tag91, 3, !dbg !55
  %cusan_leastBits93 = xor i64 %cusan_origPtrInt84, %cusan_gepPtrInt85, !dbg !55
  %cusan_isInvalid94 = lshr i64 %cusan_leastBits93, %cusan_shiftBaseSize92, !dbg !55
  %cusan_isInvalidCmp95 = icmp ugt i64 %cusan_isInvalid94, 0, !dbg !55
  %cusan_isInvalidZExt96 = zext i1 %cusan_isInvalidCmp95 to i64, !dbg !55
  %cusan_isInvalidShifted97 = shl i64 %cusan_isInvalidZExt96, 63, !dbg !55
  %cusan_newGEPInt98 = or i64 %cusan_gepPtrInt85, %cusan_isInvalidShifted97, !dbg !55
  %cusan_newGEP99 = inttoptr i64 %cusan_newGEPInt98 to ptr, !dbg !55
  %cusan_ptrInt491 = ptrtoint ptr %cusan_newGEP99 to i64, !dbg !55
  %cusan_isInvalidPtr492 = icmp uge i64 %cusan_ptrInt491, -9223372036854775808, !dbg !55
  %cusan_rawPtrInt493 = and i64 %cusan_ptrInt491, -1152640029630136321, !dbg !55
  %cusan_rawPtr494 = inttoptr i64 %cusan_rawPtrInt493 to ptr, !dbg !55
  %cusan_isLocalShifted495 = lshr i64 %cusan_ptrInt491, 48, !dbg !55
  %cusan_isLocal496 = and i64 %cusan_isLocalShifted495, 1, !dbg !55
  %cusan_dynOff497 = mul i64 %cusan_isLocal496, 8, !dbg !55
  %cusan_dynOff498 = add i64 %cusan_dynOff497, 41, !dbg !55
  %cusan_ptrEpoch499 = lshr i64 %cusan_ptrInt491, 54, !dbg !55
  %cusan_ptrEpochCast500 = trunc i64 %cusan_ptrEpoch499 to i8, !dbg !55
  %cusan_isEpochInvalid501 = icmp ugt i8 %cusan_ptrEpochCast500, %cusan_epochRem, !dbg !55
  %cusan_isLocali1502 = trunc i64 %cusan_isLocal496 to i1, !dbg !55
  %cusan_isEpochInvalidOrPtr503 = and i1 %cusan_isEpochInvalid501, %cusan_isLocali1502, !dbg !55
  %cusan_tagPart504 = lshr i64 %cusan_ptrInt491, %cusan_dynOff498, !dbg !55
  %cusan_tag505 = and i64 %cusan_tagPart504, 63, !dbg !55
  %cusan_alignMask506 = shl i64 8, %cusan_tag505, !dbg !55
  %cusan_alignMask507 = sub i64 %cusan_alignMask506, 1, !dbg !55
  %cusan_alignMask508 = xor i64 %cusan_alignMask507, -1, !dbg !55
  %cusan_alignedPtrInt509 = and i64 %cusan_rawPtrInt493, %cusan_alignMask508, !dbg !55
  %cusan_alignedPtr510 = inttoptr i64 %cusan_alignedPtrInt509 to ptr, !dbg !55
  %cusan_exactSize511 = load i64, ptr %cusan_alignedPtr510, align 8, !dbg !55
  %cusan_bound512 = add i64 %cusan_rawPtrInt493, 8, !dbg !55
  %cusan_sizeBound513 = add i64 %cusan_alignedPtrInt509, %cusan_exactSize511, !dbg !55
  %cusan_isInvalid514 = icmp ugt i64 %cusan_bound512, %cusan_sizeBound513, !dbg !55
  %cusan_accessOff515 = sub i64 %cusan_rawPtrInt493, %cusan_alignedPtrInt509, !dbg !55
  %cusan_isInvalidLeft516 = icmp slt i64 %cusan_accessOff515, 8, !dbg !55
  %cusan_isInvalid517 = or i1 %cusan_isInvalid514, %cusan_isInvalidLeft516, !dbg !55
  %cusan_isInvalidFinal518 = or i1 %cusan_isInvalid517, %cusan_isInvalidPtr492, !dbg !55
  %cusan_isInvalidOrEpoch519 = or i1 %cusan_isInvalidFinal518, %cusan_isEpochInvalidOrPtr503, !dbg !55
  br i1 %cusan_isInvalidOrEpoch519, label %cusan_warn520, label %mem.cont521, !dbg !55, !prof !19

mem.cont521:                                      ; preds = %cusan_warn520, %.loopexit
  %62 = load i64, ptr %cusan_rawPtr494, align 8, !dbg !55, !tbaa !27, !cusan_instrumented !14
  %63 = getelementptr inbounds %struct.knode, ptr %1, i64 %62, !dbg !25
  %cusan_origPtrInt100 = ptrtoint ptr %1 to i64, !dbg !56
  %cusan_gepPtrInt101 = ptrtoint ptr %63 to i64, !dbg !56
  %cusan_isLocalShifted102 = lshr i64 %cusan_origPtrInt100, 48, !dbg !56
  %cusan_isLocal103 = and i64 %cusan_isLocalShifted102, 1, !dbg !56
  %cusan_dynOff104 = mul i64 %cusan_isLocal103, 8, !dbg !56
  %cusan_dynOff105 = add i64 %cusan_dynOff104, 41, !dbg !56
  %cusan_tagPart106 = lshr i64 %cusan_origPtrInt100, %cusan_dynOff105, !dbg !56
  %cusan_tag107 = and i64 %cusan_tagPart106, 63, !dbg !56
  %cusan_shiftBaseSize108 = add i64 %cusan_tag107, 3, !dbg !56
  %cusan_leastBits109 = xor i64 %cusan_origPtrInt100, %cusan_gepPtrInt101, !dbg !56
  %cusan_isInvalid110 = lshr i64 %cusan_leastBits109, %cusan_shiftBaseSize108, !dbg !56
  %cusan_isInvalidCmp111 = icmp ugt i64 %cusan_isInvalid110, 0, !dbg !56
  %cusan_isInvalidZExt112 = zext i1 %cusan_isInvalidCmp111 to i64, !dbg !56
  %cusan_isInvalidShifted113 = shl i64 %cusan_isInvalidZExt112, 63, !dbg !56
  %cusan_newGEPInt114 = or i64 %cusan_gepPtrInt101, %cusan_isInvalidShifted113, !dbg !56
  %cusan_newGEP115 = inttoptr i64 %cusan_newGEPInt114 to ptr, !dbg !56
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 1032, !dbg !56
  %cusan_origPtrInt116 = ptrtoint ptr %63 to i64, !dbg !25
  %cusan_gepPtrInt117 = ptrtoint ptr %64 to i64, !dbg !25
  %cusan_isLocalShifted118 = lshr i64 %cusan_origPtrInt116, 48, !dbg !25
  %cusan_isLocal119 = and i64 %cusan_isLocalShifted118, 1, !dbg !25
  %cusan_dynOff120 = mul i64 %cusan_isLocal119, 8, !dbg !25
  %cusan_dynOff121 = add i64 %cusan_dynOff120, 41, !dbg !25
  %cusan_tagPart122 = lshr i64 %cusan_origPtrInt116, %cusan_dynOff121, !dbg !25
  %cusan_tag123 = and i64 %cusan_tagPart122, 63, !dbg !25
  %cusan_shiftBaseSize124 = add i64 %cusan_tag123, 3, !dbg !25
  %cusan_leastBits125 = xor i64 %cusan_origPtrInt116, %cusan_gepPtrInt117, !dbg !25
  %cusan_isInvalid126 = lshr i64 %cusan_leastBits125, %cusan_shiftBaseSize124, !dbg !25
  %cusan_isInvalidCmp127 = icmp ugt i64 %cusan_isInvalid126, 0, !dbg !25
  %cusan_isInvalidZExt128 = zext i1 %cusan_isInvalidCmp127 to i64, !dbg !25
  %cusan_isInvalidShifted129 = shl i64 %cusan_isInvalidZExt128, 63, !dbg !25
  %cusan_newGEPInt130 = or i64 %cusan_gepPtrInt117, %cusan_isInvalidShifted129, !dbg !25
  %cusan_newGEP131 = inttoptr i64 %cusan_newGEPInt130 to ptr, !dbg !25
  %65 = getelementptr inbounds nuw [257 x i32], ptr %cusan_newGEP131, i64 0, i64 %60, !dbg !25
  %cusan_origPtrInt132 = ptrtoint ptr %cusan_newGEP131 to i64, !dbg !25
  %cusan_gepPtrInt133 = ptrtoint ptr %65 to i64, !dbg !25
  %cusan_isLocalShifted134 = lshr i64 %cusan_origPtrInt132, 48, !dbg !25
  %cusan_isLocal135 = and i64 %cusan_isLocalShifted134, 1, !dbg !25
  %cusan_dynOff136 = mul i64 %cusan_isLocal135, 8, !dbg !25
  %cusan_dynOff137 = add i64 %cusan_dynOff136, 41, !dbg !25
  %cusan_tagPart138 = lshr i64 %cusan_origPtrInt132, %cusan_dynOff137, !dbg !25
  %cusan_tag139 = and i64 %cusan_tagPart138, 63, !dbg !25
  %cusan_shiftBaseSize140 = add i64 %cusan_tag139, 3, !dbg !25
  %cusan_leastBits141 = xor i64 %cusan_origPtrInt132, %cusan_gepPtrInt133, !dbg !25
  %cusan_isInvalid142 = lshr i64 %cusan_leastBits141, %cusan_shiftBaseSize140, !dbg !25
  %cusan_isInvalidCmp143 = icmp ugt i64 %cusan_isInvalid142, 0, !dbg !25
  %cusan_isInvalidZExt144 = zext i1 %cusan_isInvalidCmp143 to i64, !dbg !25
  %cusan_isInvalidShifted145 = shl i64 %cusan_isInvalidZExt144, 63, !dbg !25
  %cusan_newGEPInt146 = or i64 %cusan_gepPtrInt133, %cusan_isInvalidShifted145, !dbg !25
  %cusan_newGEP147 = inttoptr i64 %cusan_newGEPInt146 to ptr, !dbg !25
  %cusan_ptrInt522 = ptrtoint ptr %cusan_newGEP147 to i64, !dbg !25
  %cusan_isInvalidPtr523 = icmp uge i64 %cusan_ptrInt522, -9223372036854775808, !dbg !25
  %cusan_rawPtrInt524 = and i64 %cusan_ptrInt522, -1152640029630136321, !dbg !25
  %cusan_rawPtr525 = inttoptr i64 %cusan_rawPtrInt524 to ptr, !dbg !25
  %cusan_isLocalShifted526 = lshr i64 %cusan_ptrInt522, 48, !dbg !25
  %cusan_isLocal527 = and i64 %cusan_isLocalShifted526, 1, !dbg !25
  %cusan_dynOff528 = mul i64 %cusan_isLocal527, 8, !dbg !25
  %cusan_dynOff529 = add i64 %cusan_dynOff528, 41, !dbg !25
  %cusan_ptrEpoch530 = lshr i64 %cusan_ptrInt522, 54, !dbg !25
  %cusan_ptrEpochCast531 = trunc i64 %cusan_ptrEpoch530 to i8, !dbg !25
  %cusan_isEpochInvalid532 = icmp ugt i8 %cusan_ptrEpochCast531, %cusan_epochRem, !dbg !25
  %cusan_isLocali1533 = trunc i64 %cusan_isLocal527 to i1, !dbg !25
  %cusan_isEpochInvalidOrPtr534 = and i1 %cusan_isEpochInvalid532, %cusan_isLocali1533, !dbg !25
  %cusan_tagPart535 = lshr i64 %cusan_ptrInt522, %cusan_dynOff529, !dbg !25
  %cusan_tag536 = and i64 %cusan_tagPart535, 63, !dbg !25
  %cusan_alignMask537 = shl i64 8, %cusan_tag536, !dbg !25
  %cusan_alignMask538 = sub i64 %cusan_alignMask537, 1, !dbg !25
  %cusan_alignMask539 = xor i64 %cusan_alignMask538, -1, !dbg !25
  %cusan_alignedPtrInt540 = and i64 %cusan_rawPtrInt524, %cusan_alignMask539, !dbg !25
  %cusan_alignedPtr541 = inttoptr i64 %cusan_alignedPtrInt540 to ptr, !dbg !25
  %cusan_exactSize542 = load i64, ptr %cusan_alignedPtr541, align 8, !dbg !25
  %cusan_bound543 = add i64 %cusan_rawPtrInt524, 4, !dbg !25
  %cusan_sizeBound544 = add i64 %cusan_alignedPtrInt540, %cusan_exactSize542, !dbg !25
  %cusan_isInvalid545 = icmp ugt i64 %cusan_bound543, %cusan_sizeBound544, !dbg !25
  %cusan_accessOff546 = sub i64 %cusan_rawPtrInt524, %cusan_alignedPtrInt540, !dbg !25
  %cusan_isInvalidLeft547 = icmp slt i64 %cusan_accessOff546, 8, !dbg !25
  %cusan_isInvalid548 = or i1 %cusan_isInvalid545, %cusan_isInvalidLeft547, !dbg !25
  %cusan_isInvalidFinal549 = or i1 %cusan_isInvalid548, %cusan_isInvalidPtr523, !dbg !25
  %cusan_isInvalidOrEpoch550 = or i1 %cusan_isInvalidFinal549, %cusan_isEpochInvalidOrPtr534, !dbg !25
  br i1 %cusan_isInvalidOrEpoch550, label %cusan_warn551, label %mem.cont552, !dbg !25, !prof !19

mem.cont552:                                      ; preds = %cusan_warn551, %mem.cont521
  %66 = load i32, ptr %cusan_rawPtr525, align 4, !dbg !25, !tbaa !32, !cusan_instrumented !14
  %67 = getelementptr inbounds nuw i32, ptr %6, i64 %24, !dbg !57
  %cusan_origPtrInt148 = ptrtoint ptr %6 to i64, !dbg !57
  %cusan_gepPtrInt149 = ptrtoint ptr %67 to i64, !dbg !57
  %cusan_isLocalShifted150 = lshr i64 %cusan_origPtrInt148, 48, !dbg !57
  %cusan_isLocal151 = and i64 %cusan_isLocalShifted150, 1, !dbg !57
  %cusan_dynOff152 = mul i64 %cusan_isLocal151, 8, !dbg !57
  %cusan_dynOff153 = add i64 %cusan_dynOff152, 41, !dbg !57
  %cusan_tagPart154 = lshr i64 %cusan_origPtrInt148, %cusan_dynOff153, !dbg !57
  %cusan_tag155 = and i64 %cusan_tagPart154, 63, !dbg !57
  %cusan_shiftBaseSize156 = add i64 %cusan_tag155, 3, !dbg !57
  %cusan_leastBits157 = xor i64 %cusan_origPtrInt148, %cusan_gepPtrInt149, !dbg !57
  %cusan_isInvalid158 = lshr i64 %cusan_leastBits157, %cusan_shiftBaseSize156, !dbg !57
  %cusan_isInvalidCmp159 = icmp ugt i64 %cusan_isInvalid158, 0, !dbg !57
  %cusan_isInvalidZExt160 = zext i1 %cusan_isInvalidCmp159 to i64, !dbg !57
  %cusan_isInvalidShifted161 = shl i64 %cusan_isInvalidZExt160, 63, !dbg !57
  %cusan_newGEPInt162 = or i64 %cusan_gepPtrInt149, %cusan_isInvalidShifted161, !dbg !57
  %cusan_newGEP163 = inttoptr i64 %cusan_newGEPInt162 to ptr, !dbg !57
  %cusan_ptrInt553 = ptrtoint ptr %cusan_newGEP163 to i64, !dbg !57
  %cusan_isInvalidPtr554 = icmp uge i64 %cusan_ptrInt553, -9223372036854775808, !dbg !57
  %cusan_rawPtrInt555 = and i64 %cusan_ptrInt553, -1152640029630136321, !dbg !57
  %cusan_rawPtr556 = inttoptr i64 %cusan_rawPtrInt555 to ptr, !dbg !57
  %cusan_isLocalShifted557 = lshr i64 %cusan_ptrInt553, 48, !dbg !57
  %cusan_isLocal558 = and i64 %cusan_isLocalShifted557, 1, !dbg !57
  %cusan_dynOff559 = mul i64 %cusan_isLocal558, 8, !dbg !57
  %cusan_dynOff560 = add i64 %cusan_dynOff559, 41, !dbg !57
  %cusan_ptrEpoch561 = lshr i64 %cusan_ptrInt553, 54, !dbg !57
  %cusan_ptrEpochCast562 = trunc i64 %cusan_ptrEpoch561 to i8, !dbg !57
  %cusan_isEpochInvalid563 = icmp ugt i8 %cusan_ptrEpochCast562, %cusan_epochRem, !dbg !57
  %cusan_isLocali1564 = trunc i64 %cusan_isLocal558 to i1, !dbg !57
  %cusan_isEpochInvalidOrPtr565 = and i1 %cusan_isEpochInvalid563, %cusan_isLocali1564, !dbg !57
  %cusan_tagPart566 = lshr i64 %cusan_ptrInt553, %cusan_dynOff560, !dbg !57
  %cusan_tag567 = and i64 %cusan_tagPart566, 63, !dbg !57
  %cusan_alignMask568 = shl i64 8, %cusan_tag567, !dbg !57
  %cusan_alignMask569 = sub i64 %cusan_alignMask568, 1, !dbg !57
  %cusan_alignMask570 = xor i64 %cusan_alignMask569, -1, !dbg !57
  %cusan_alignedPtrInt571 = and i64 %cusan_rawPtrInt555, %cusan_alignMask570, !dbg !57
  %cusan_alignedPtr572 = inttoptr i64 %cusan_alignedPtrInt571 to ptr, !dbg !57
  %cusan_exactSize573 = load i64, ptr %cusan_alignedPtr572, align 8, !dbg !57
  %cusan_bound574 = add i64 %cusan_rawPtrInt555, 4, !dbg !57
  %cusan_sizeBound575 = add i64 %cusan_alignedPtrInt571, %cusan_exactSize573, !dbg !57
  %cusan_isInvalid576 = icmp ugt i64 %cusan_bound574, %cusan_sizeBound575, !dbg !57
  %cusan_accessOff577 = sub i64 %cusan_rawPtrInt555, %cusan_alignedPtrInt571, !dbg !57
  %cusan_isInvalidLeft578 = icmp slt i64 %cusan_accessOff577, 8, !dbg !57
  %cusan_isInvalid579 = or i1 %cusan_isInvalid576, %cusan_isInvalidLeft578, !dbg !57
  %cusan_isInvalidFinal580 = or i1 %cusan_isInvalid579, %cusan_isInvalidPtr554, !dbg !57
  %cusan_isInvalidOrEpoch581 = or i1 %cusan_isInvalidFinal580, %cusan_isEpochInvalidOrPtr565, !dbg !57
  br i1 %cusan_isInvalidOrEpoch581, label %cusan_warn582, label %mem.cont583, !dbg !57, !prof !19

mem.cont583:                                      ; preds = %cusan_warn582, %mem.cont552
  %68 = load i32, ptr %cusan_rawPtr556, align 4, !dbg !57, !tbaa !32, !cusan_instrumented !14
  %69 = icmp eq i32 %66, %68, !dbg !58
  br i1 %69, label %70, label %78, !dbg !58

70:                                               ; preds = %mem.cont583
  %71 = getelementptr inbounds nuw i8, ptr %cusan_newGEP115, i64 4, !dbg !59
  %cusan_origPtrInt164 = ptrtoint ptr %cusan_newGEP115 to i64, !dbg !60
  %cusan_gepPtrInt165 = ptrtoint ptr %71 to i64, !dbg !60
  %cusan_isLocalShifted166 = lshr i64 %cusan_origPtrInt164, 48, !dbg !60
  %cusan_isLocal167 = and i64 %cusan_isLocalShifted166, 1, !dbg !60
  %cusan_dynOff168 = mul i64 %cusan_isLocal167, 8, !dbg !60
  %cusan_dynOff169 = add i64 %cusan_dynOff168, 41, !dbg !60
  %cusan_tagPart170 = lshr i64 %cusan_origPtrInt164, %cusan_dynOff169, !dbg !60
  %cusan_tag171 = and i64 %cusan_tagPart170, 63, !dbg !60
  %cusan_shiftBaseSize172 = add i64 %cusan_tag171, 3, !dbg !60
  %cusan_leastBits173 = xor i64 %cusan_origPtrInt164, %cusan_gepPtrInt165, !dbg !60
  %cusan_isInvalid174 = lshr i64 %cusan_leastBits173, %cusan_shiftBaseSize172, !dbg !60
  %cusan_isInvalidCmp175 = icmp ugt i64 %cusan_isInvalid174, 0, !dbg !60
  %cusan_isInvalidZExt176 = zext i1 %cusan_isInvalidCmp175 to i64, !dbg !60
  %cusan_isInvalidShifted177 = shl i64 %cusan_isInvalidZExt176, 63, !dbg !60
  %cusan_newGEPInt178 = or i64 %cusan_gepPtrInt165, %cusan_isInvalidShifted177, !dbg !60
  %cusan_newGEP179 = inttoptr i64 %cusan_newGEPInt178 to ptr, !dbg !60
  %72 = getelementptr inbounds nuw [257 x i32], ptr %cusan_newGEP179, i64 0, i64 %60, !dbg !60
  %cusan_origPtrInt180 = ptrtoint ptr %cusan_newGEP179 to i64, !dbg !60
  %cusan_gepPtrInt181 = ptrtoint ptr %72 to i64, !dbg !60
  %cusan_isLocalShifted182 = lshr i64 %cusan_origPtrInt180, 48, !dbg !60
  %cusan_isLocal183 = and i64 %cusan_isLocalShifted182, 1, !dbg !60
  %cusan_dynOff184 = mul i64 %cusan_isLocal183, 8, !dbg !60
  %cusan_dynOff185 = add i64 %cusan_dynOff184, 41, !dbg !60
  %cusan_tagPart186 = lshr i64 %cusan_origPtrInt180, %cusan_dynOff185, !dbg !60
  %cusan_tag187 = and i64 %cusan_tagPart186, 63, !dbg !60
  %cusan_shiftBaseSize188 = add i64 %cusan_tag187, 3, !dbg !60
  %cusan_leastBits189 = xor i64 %cusan_origPtrInt180, %cusan_gepPtrInt181, !dbg !60
  %cusan_isInvalid190 = lshr i64 %cusan_leastBits189, %cusan_shiftBaseSize188, !dbg !60
  %cusan_isInvalidCmp191 = icmp ugt i64 %cusan_isInvalid190, 0, !dbg !60
  %cusan_isInvalidZExt192 = zext i1 %cusan_isInvalidCmp191 to i64, !dbg !60
  %cusan_isInvalidShifted193 = shl i64 %cusan_isInvalidZExt192, 63, !dbg !60
  %cusan_newGEPInt194 = or i64 %cusan_gepPtrInt181, %cusan_isInvalidShifted193, !dbg !60
  %cusan_newGEP195 = inttoptr i64 %cusan_newGEPInt194 to ptr, !dbg !60
  %cusan_ptrInt584 = ptrtoint ptr %cusan_newGEP195 to i64, !dbg !60
  %cusan_isInvalidPtr585 = icmp uge i64 %cusan_ptrInt584, -9223372036854775808, !dbg !60
  %cusan_rawPtrInt586 = and i64 %cusan_ptrInt584, -1152640029630136321, !dbg !60
  %cusan_rawPtr587 = inttoptr i64 %cusan_rawPtrInt586 to ptr, !dbg !60
  %cusan_isLocalShifted588 = lshr i64 %cusan_ptrInt584, 48, !dbg !60
  %cusan_isLocal589 = and i64 %cusan_isLocalShifted588, 1, !dbg !60
  %cusan_dynOff590 = mul i64 %cusan_isLocal589, 8, !dbg !60
  %cusan_dynOff591 = add i64 %cusan_dynOff590, 41, !dbg !60
  %cusan_ptrEpoch592 = lshr i64 %cusan_ptrInt584, 54, !dbg !60
  %cusan_ptrEpochCast593 = trunc i64 %cusan_ptrEpoch592 to i8, !dbg !60
  %cusan_isEpochInvalid594 = icmp ugt i8 %cusan_ptrEpochCast593, %cusan_epochRem, !dbg !60
  %cusan_isLocali1595 = trunc i64 %cusan_isLocal589 to i1, !dbg !60
  %cusan_isEpochInvalidOrPtr596 = and i1 %cusan_isEpochInvalid594, %cusan_isLocali1595, !dbg !60
  %cusan_tagPart597 = lshr i64 %cusan_ptrInt584, %cusan_dynOff591, !dbg !60
  %cusan_tag598 = and i64 %cusan_tagPart597, 63, !dbg !60
  %cusan_alignMask599 = shl i64 8, %cusan_tag598, !dbg !60
  %cusan_alignMask600 = sub i64 %cusan_alignMask599, 1, !dbg !60
  %cusan_alignMask601 = xor i64 %cusan_alignMask600, -1, !dbg !60
  %cusan_alignedPtrInt602 = and i64 %cusan_rawPtrInt586, %cusan_alignMask601, !dbg !60
  %cusan_alignedPtr603 = inttoptr i64 %cusan_alignedPtrInt602 to ptr, !dbg !60
  %cusan_exactSize604 = load i64, ptr %cusan_alignedPtr603, align 8, !dbg !60
  %cusan_bound605 = add i64 %cusan_rawPtrInt586, 4, !dbg !60
  %cusan_sizeBound606 = add i64 %cusan_alignedPtrInt602, %cusan_exactSize604, !dbg !60
  %cusan_isInvalid607 = icmp ugt i64 %cusan_bound605, %cusan_sizeBound606, !dbg !60
  %cusan_accessOff608 = sub i64 %cusan_rawPtrInt586, %cusan_alignedPtrInt602, !dbg !60
  %cusan_isInvalidLeft609 = icmp slt i64 %cusan_accessOff608, 8, !dbg !60
  %cusan_isInvalid610 = or i1 %cusan_isInvalid607, %cusan_isInvalidLeft609, !dbg !60
  %cusan_isInvalidFinal611 = or i1 %cusan_isInvalid610, %cusan_isInvalidPtr585, !dbg !60
  %cusan_isInvalidOrEpoch612 = or i1 %cusan_isInvalidFinal611, %cusan_isEpochInvalidOrPtr596, !dbg !60
  br i1 %cusan_isInvalidOrEpoch612, label %cusan_warn613, label %mem.cont614, !dbg !60, !prof !19

mem.cont614:                                      ; preds = %cusan_warn613, %70
  %73 = load i32, ptr %cusan_rawPtr587, align 4, !dbg !60, !tbaa !32, !cusan_instrumented !14
  %74 = sext i32 %73 to i64, !dbg !61
  %75 = getelementptr inbounds %struct.record, ptr %3, i64 %74, !dbg !61
  %cusan_origPtrInt196 = ptrtoint ptr %3 to i64, !dbg !62
  %cusan_gepPtrInt197 = ptrtoint ptr %75 to i64, !dbg !62
  %cusan_isLocalShifted198 = lshr i64 %cusan_origPtrInt196, 48, !dbg !62
  %cusan_isLocal199 = and i64 %cusan_isLocalShifted198, 1, !dbg !62
  %cusan_dynOff200 = mul i64 %cusan_isLocal199, 8, !dbg !62
  %cusan_dynOff201 = add i64 %cusan_dynOff200, 41, !dbg !62
  %cusan_tagPart202 = lshr i64 %cusan_origPtrInt196, %cusan_dynOff201, !dbg !62
  %cusan_tag203 = and i64 %cusan_tagPart202, 63, !dbg !62
  %cusan_shiftBaseSize204 = add i64 %cusan_tag203, 3, !dbg !62
  %cusan_leastBits205 = xor i64 %cusan_origPtrInt196, %cusan_gepPtrInt197, !dbg !62
  %cusan_isInvalid206 = lshr i64 %cusan_leastBits205, %cusan_shiftBaseSize204, !dbg !62
  %cusan_isInvalidCmp207 = icmp ugt i64 %cusan_isInvalid206, 0, !dbg !62
  %cusan_isInvalidZExt208 = zext i1 %cusan_isInvalidCmp207 to i64, !dbg !62
  %cusan_isInvalidShifted209 = shl i64 %cusan_isInvalidZExt208, 63, !dbg !62
  %cusan_newGEPInt210 = or i64 %cusan_gepPtrInt197, %cusan_isInvalidShifted209, !dbg !62
  %cusan_newGEP211 = inttoptr i64 %cusan_newGEPInt210 to ptr, !dbg !62
  %cusan_ptrInt615 = ptrtoint ptr %cusan_newGEP211 to i64, !dbg !62
  %cusan_isInvalidPtr616 = icmp uge i64 %cusan_ptrInt615, -9223372036854775808, !dbg !62
  %cusan_rawPtrInt617 = and i64 %cusan_ptrInt615, -1152640029630136321, !dbg !62
  %cusan_rawPtr618 = inttoptr i64 %cusan_rawPtrInt617 to ptr, !dbg !62
  %cusan_isLocalShifted619 = lshr i64 %cusan_ptrInt615, 48, !dbg !62
  %cusan_isLocal620 = and i64 %cusan_isLocalShifted619, 1, !dbg !62
  %cusan_dynOff621 = mul i64 %cusan_isLocal620, 8, !dbg !62
  %cusan_dynOff622 = add i64 %cusan_dynOff621, 41, !dbg !62
  %cusan_ptrEpoch623 = lshr i64 %cusan_ptrInt615, 54, !dbg !62
  %cusan_ptrEpochCast624 = trunc i64 %cusan_ptrEpoch623 to i8, !dbg !62
  %cusan_isEpochInvalid625 = icmp ugt i8 %cusan_ptrEpochCast624, %cusan_epochRem, !dbg !62
  %cusan_isLocali1626 = trunc i64 %cusan_isLocal620 to i1, !dbg !62
  %cusan_isEpochInvalidOrPtr627 = and i1 %cusan_isEpochInvalid625, %cusan_isLocali1626, !dbg !62
  %cusan_tagPart628 = lshr i64 %cusan_ptrInt615, %cusan_dynOff622, !dbg !62
  %cusan_tag629 = and i64 %cusan_tagPart628, 63, !dbg !62
  %cusan_alignMask630 = shl i64 8, %cusan_tag629, !dbg !62
  %cusan_alignMask631 = sub i64 %cusan_alignMask630, 1, !dbg !62
  %cusan_alignMask632 = xor i64 %cusan_alignMask631, -1, !dbg !62
  %cusan_alignedPtrInt633 = and i64 %cusan_rawPtrInt617, %cusan_alignMask632, !dbg !62
  %cusan_alignedPtr634 = inttoptr i64 %cusan_alignedPtrInt633 to ptr, !dbg !62
  %cusan_exactSize635 = load i64, ptr %cusan_alignedPtr634, align 8, !dbg !62
  %cusan_bound636 = add i64 %cusan_rawPtrInt617, 4, !dbg !62
  %cusan_sizeBound637 = add i64 %cusan_alignedPtrInt633, %cusan_exactSize635, !dbg !62
  %cusan_isInvalid638 = icmp ugt i64 %cusan_bound636, %cusan_sizeBound637, !dbg !62
  %cusan_accessOff639 = sub i64 %cusan_rawPtrInt617, %cusan_alignedPtrInt633, !dbg !62
  %cusan_isInvalidLeft640 = icmp slt i64 %cusan_accessOff639, 8, !dbg !62
  %cusan_isInvalid641 = or i1 %cusan_isInvalid638, %cusan_isInvalidLeft640, !dbg !62
  %cusan_isInvalidFinal642 = or i1 %cusan_isInvalid641, %cusan_isInvalidPtr616, !dbg !62
  %cusan_isInvalidOrEpoch643 = or i1 %cusan_isInvalidFinal642, %cusan_isEpochInvalidOrPtr627, !dbg !62
  br i1 %cusan_isInvalidOrEpoch643, label %cusan_warn644, label %mem.cont645, !dbg !62, !prof !19

mem.cont645:                                      ; preds = %cusan_warn644, %mem.cont614
  %76 = load i32, ptr %cusan_rawPtr618, align 4, !dbg !62, !tbaa !63, !cusan_instrumented !14
  %77 = getelementptr inbounds nuw %struct.record, ptr %7, i64 %24, !dbg !65
  %cusan_origPtrInt212 = ptrtoint ptr %7 to i64, !dbg !66
  %cusan_gepPtrInt213 = ptrtoint ptr %77 to i64, !dbg !66
  %cusan_isLocalShifted214 = lshr i64 %cusan_origPtrInt212, 48, !dbg !66
  %cusan_isLocal215 = and i64 %cusan_isLocalShifted214, 1, !dbg !66
  %cusan_dynOff216 = mul i64 %cusan_isLocal215, 8, !dbg !66
  %cusan_dynOff217 = add i64 %cusan_dynOff216, 41, !dbg !66
  %cusan_tagPart218 = lshr i64 %cusan_origPtrInt212, %cusan_dynOff217, !dbg !66
  %cusan_tag219 = and i64 %cusan_tagPart218, 63, !dbg !66
  %cusan_shiftBaseSize220 = add i64 %cusan_tag219, 3, !dbg !66
  %cusan_leastBits221 = xor i64 %cusan_origPtrInt212, %cusan_gepPtrInt213, !dbg !66
  %cusan_isInvalid222 = lshr i64 %cusan_leastBits221, %cusan_shiftBaseSize220, !dbg !66
  %cusan_isInvalidCmp223 = icmp ugt i64 %cusan_isInvalid222, 0, !dbg !66
  %cusan_isInvalidZExt224 = zext i1 %cusan_isInvalidCmp223 to i64, !dbg !66
  %cusan_isInvalidShifted225 = shl i64 %cusan_isInvalidZExt224, 63, !dbg !66
  %cusan_newGEPInt226 = or i64 %cusan_gepPtrInt213, %cusan_isInvalidShifted225, !dbg !66
  %cusan_newGEP227 = inttoptr i64 %cusan_newGEPInt226 to ptr, !dbg !66
  %cusan_ptrInt646 = ptrtoint ptr %cusan_newGEP227 to i64, !dbg !66
  %cusan_isInvalidPtr647 = icmp uge i64 %cusan_ptrInt646, -9223372036854775808, !dbg !66
  %cusan_rawPtrInt648 = and i64 %cusan_ptrInt646, -1152640029630136321, !dbg !66
  %cusan_rawPtr649 = inttoptr i64 %cusan_rawPtrInt648 to ptr, !dbg !66
  %cusan_isLocalShifted650 = lshr i64 %cusan_ptrInt646, 48, !dbg !66
  %cusan_isLocal651 = and i64 %cusan_isLocalShifted650, 1, !dbg !66
  %cusan_dynOff652 = mul i64 %cusan_isLocal651, 8, !dbg !66
  %cusan_dynOff653 = add i64 %cusan_dynOff652, 41, !dbg !66
  %cusan_ptrEpoch654 = lshr i64 %cusan_ptrInt646, 54, !dbg !66
  %cusan_ptrEpochCast655 = trunc i64 %cusan_ptrEpoch654 to i8, !dbg !66
  %cusan_isEpochInvalid656 = icmp ugt i8 %cusan_ptrEpochCast655, %cusan_epochRem, !dbg !66
  %cusan_isLocali1657 = trunc i64 %cusan_isLocal651 to i1, !dbg !66
  %cusan_isEpochInvalidOrPtr658 = and i1 %cusan_isEpochInvalid656, %cusan_isLocali1657, !dbg !66
  %cusan_tagPart659 = lshr i64 %cusan_ptrInt646, %cusan_dynOff653, !dbg !66
  %cusan_tag660 = and i64 %cusan_tagPart659, 63, !dbg !66
  %cusan_alignMask661 = shl i64 8, %cusan_tag660, !dbg !66
  %cusan_alignMask662 = sub i64 %cusan_alignMask661, 1, !dbg !66
  %cusan_alignMask663 = xor i64 %cusan_alignMask662, -1, !dbg !66
  %cusan_alignedPtrInt664 = and i64 %cusan_rawPtrInt648, %cusan_alignMask663, !dbg !66
  %cusan_alignedPtr665 = inttoptr i64 %cusan_alignedPtrInt664 to ptr, !dbg !66
  %cusan_exactSize666 = load i64, ptr %cusan_alignedPtr665, align 8, !dbg !66
  %cusan_bound667 = add i64 %cusan_rawPtrInt648, 4, !dbg !66
  %cusan_sizeBound668 = add i64 %cusan_alignedPtrInt664, %cusan_exactSize666, !dbg !66
  %cusan_isInvalid669 = icmp ugt i64 %cusan_bound667, %cusan_sizeBound668, !dbg !66
  %cusan_accessOff670 = sub i64 %cusan_rawPtrInt648, %cusan_alignedPtrInt664, !dbg !66
  %cusan_isInvalidLeft671 = icmp slt i64 %cusan_accessOff670, 8, !dbg !66
  %cusan_isInvalid672 = or i1 %cusan_isInvalid669, %cusan_isInvalidLeft671, !dbg !66
  %cusan_isInvalidFinal673 = or i1 %cusan_isInvalid672, %cusan_isInvalidPtr647, !dbg !66
  %cusan_isInvalidOrEpoch674 = or i1 %cusan_isInvalidFinal673, %cusan_isEpochInvalidOrPtr658, !dbg !66
  br i1 %cusan_isInvalidOrEpoch674, label %cusan_warn675, label %mem.cont676, !dbg !66, !prof !19

mem.cont676:                                      ; preds = %cusan_warn675, %mem.cont645
  store i32 %76, ptr %cusan_rawPtr649, align 4, !dbg !66, !tbaa !63, !cusan_instrumented !14
  br label %78, !dbg !67

78:                                               ; preds = %mem.cont676, %mem.cont583
  ret void, !dbg !68

cusan_warn:                                       ; preds = %8
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !15, !cusan_instrumented !14
  br label %mem.cont, !dbg !15

cusan_warn241:                                    ; preds = %35
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !26, !cusan_instrumented !14
  br label %mem.cont242, !dbg !26

cusan_warn272:                                    ; preds = %mem.cont242
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !31, !cusan_instrumented !14
  br label %mem.cont273, !dbg !31

cusan_warn303:                                    ; preds = %mem.cont273
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !34, !cusan_instrumented !14
  br label %mem.cont304, !dbg !34

cusan_warn334:                                    ; preds = %42
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !37, !cusan_instrumented !14
  br label %mem.cont335, !dbg !37

cusan_warn365:                                    ; preds = %46
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !14
  br label %mem.cont366, !dbg !39

cusan_warn396:                                    ; preds = %mem.cont366
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !14
  br label %mem.cont397, !dbg !40

cusan_warn427:                                    ; preds = %52
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont428, !dbg !42

cusan_warn458:                                    ; preds = %54
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !46, !cusan_instrumented !14
  br label %mem.cont459, !dbg !46

cusan_warn489:                                    ; preds = %mem.cont459
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !47, !cusan_instrumented !14
  br label %mem.cont490, !dbg !47

cusan_warn520:                                    ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !55, !cusan_instrumented !14
  br label %mem.cont521, !dbg !55

cusan_warn551:                                    ; preds = %mem.cont521
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !25, !cusan_instrumented !14
  br label %mem.cont552, !dbg !25

cusan_warn582:                                    ; preds = %mem.cont552
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !14
  br label %mem.cont583, !dbg !57

cusan_warn613:                                    ; preds = %70
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !60, !cusan_instrumented !14
  br label %mem.cont614, !dbg !60

cusan_warn644:                                    ; preds = %mem.cont614
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !62, !cusan_instrumented !14
  br label %mem.cont645, !dbg !62

cusan_warn675:                                    ; preds = %mem.cont645
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !66, !cusan_instrumented !14
  br label %mem.cont676, !dbg !66
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #3 {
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
define void @cusan_dummy_warning() local_unnamed_addr #3 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #4

attributes #0 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent nocallback nounwind }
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
!7 = !DIFile(filename: "kernel/kernel_gpu_cuda_wrapper.cu", directory: "/home/john/nvidia/rodinia/cuda/b+tree")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "findK", scope: !12, file: !12, line: 6, type: !13, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "kernel/./kernel_gpu_cuda.cu", directory: "/home/john/nvidia/rodinia/cuda/b+tree")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 53, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 18, column: 13, scope: !11)
!19 = !{!"branch_weights", i32 0, i32 1}
!20 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 19, column: 12, scope: !11)
!23 = !DILocation(line: 23, column: 15, scope: !11)
!24 = !DILocation(line: 23, column: 2, scope: !11)
!25 = !DILocation(line: 46, column: 5, scope: !11)
!26 = !DILocation(line: 26, column: 15, scope: !11)
!27 = !{!28, !28, i64 0}
!28 = !{!"long", !29, i64 0}
!29 = !{!"omnipotent char", !30, i64 0}
!30 = !{!"Simple C++ TBAA"}
!31 = !DILocation(line: 26, column: 7, scope: !11)
!32 = !{!33, !33, i64 0}
!33 = !{!"int", !29, i64 0}
!34 = !DILocation(line: 26, column: 47, scope: !11)
!35 = !DILocation(line: 26, column: 44, scope: !11)
!36 = !DILocation(line: 26, column: 58, scope: !11)
!37 = !DILocation(line: 26, column: 62, scope: !11)
!38 = !DILocation(line: 26, column: 100, scope: !11)
!39 = !DILocation(line: 30, column: 15, scope: !11)
!40 = !DILocation(line: 30, column: 7, scope: !11)
!41 = !DILocation(line: 30, column: 43, scope: !11)
!42 = !DILocation(line: 31, column: 18, scope: !11)
!43 = !DILocation(line: 32, column: 4, scope: !11)
!44 = !DILocation(line: 34, column: 3, scope: !11)
!45 = !DILocation(line: 37, column: 10, scope: !11)
!46 = !DILocation(line: 38, column: 22, scope: !11)
!47 = !DILocation(line: 38, column: 20, scope: !11)
!48 = !DILocation(line: 39, column: 3, scope: !11)
!49 = !DILocation(line: 40, column: 3, scope: !11)
!50 = !DILocation(line: 23, column: 26, scope: !11)
!51 = !DILocation(line: 23, column: 13, scope: !11)
!52 = distinct !{!52, !24, !53, !54}
!53 = !DILocation(line: 42, column: 2, scope: !11)
!54 = !{!"llvm.loop.mustprogress"}
!55 = !DILocation(line: 46, column: 13, scope: !11)
!56 = !DILocation(line: 46, column: 30, scope: !11)
!57 = !DILocation(line: 46, column: 44, scope: !11)
!58 = !DILocation(line: 46, column: 41, scope: !11)
!59 = !DILocation(line: 47, column: 55, scope: !11)
!60 = !DILocation(line: 47, column: 30, scope: !11)
!61 = !DILocation(line: 47, column: 21, scope: !11)
!62 = !DILocation(line: 47, column: 70, scope: !11)
!63 = !{!64, !33, i64 0}
!64 = !{!"_ZTS6record", !33, i64 0}
!65 = !DILocation(line: 47, column: 3, scope: !11)
!66 = !DILocation(line: 47, column: 19, scope: !11)
!67 = !DILocation(line: 48, column: 2, scope: !11)
!68 = !DILocation(line: 50, column: 1, scope: !11)
