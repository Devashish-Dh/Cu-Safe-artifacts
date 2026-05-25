; ModuleID = 'kernel/kernel_gpu_cuda_wrapper_2.dev.ll'
source_filename = "kernel/kernel_gpu_cuda_wrapper_2.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.knode = type { i32, [257 x i32], [257 x i32], i8, i32 }

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @findRangeK(i64 noundef %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef captures(none) %3, ptr noundef captures(none) %4, ptr noundef captures(none) %5, ptr noundef captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8, ptr noundef captures(none) %9, ptr noundef writeonly captures(none) %10) local_unnamed_addr #0 !dbg !11 {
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
  %12 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !15
  %13 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !15
  %14 = add i32 %13, %12, !dbg !15
  %15 = add i32 %cusan_tid_x, %14, !dbg !15
  %16 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !15
  %17 = mul i32 %cusan_blk_z, %16, !dbg !15
  %18 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !15
  %19 = add i32 %18, %17, !dbg !15
  %20 = add i32 %cusan_blk_x, %19, !dbg !15
  %21 = mul i32 %20, %blockSize, !dbg !15
  %22 = add i32 %15, %21, !dbg !15
  %cusan_epochIdx = urem i32 %22, 524288, !dbg !15
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !15
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !15
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !15
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !15
  %23 = add i64 %cusan_lowerV, 1, !dbg !15
  %cusan_isInvalidRight = icmp ugt i64 %23, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !15
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !15
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !15
  %cusan_isInvalid550 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !15
  br i1 %cusan_isInvalid550, label %cusan_warn, label %mem.cont, !dbg !15, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %11
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !15
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !15
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !15
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !20
  %26 = icmp sgt i64 %0, 0, !dbg !23
  %27 = zext nneg i32 %25 to i64
  br i1 %26, label %30, label %28, !dbg !24

28:                                               ; preds = %mem.cont
  %29 = zext nneg i32 %24 to i64, !dbg !25
  br label %.loopexit, !dbg !24

30:                                               ; preds = %mem.cont
  %31 = getelementptr inbounds nuw i64, ptr %3, i64 %27
  %cusan_origPtrInt = ptrtoint ptr %3 to i64
  %cusan_gepPtrInt = ptrtoint ptr %31 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff5 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff5
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %32 = zext nneg i32 %24 to i64
  %33 = getelementptr inbounds nuw i32, ptr %7, i64 %27
  %cusan_origPtrInt6 = ptrtoint ptr %7 to i64
  %cusan_gepPtrInt7 = ptrtoint ptr %33 to i64
  %cusan_isLocalShifted8 = lshr i64 %cusan_origPtrInt6, 48
  %cusan_isLocal9 = and i64 %cusan_isLocalShifted8, 1
  %cusan_dynOff10 = mul i64 %cusan_isLocal9, 8
  %cusan_dynOff11 = add i64 %cusan_dynOff10, 41
  %cusan_tagPart12 = lshr i64 %cusan_origPtrInt6, %cusan_dynOff11
  %cusan_tag13 = and i64 %cusan_tagPart12, 63
  %cusan_shiftBaseSize14 = add i64 %cusan_tag13, 3
  %cusan_leastBits15 = xor i64 %cusan_origPtrInt6, %cusan_gepPtrInt7
  %cusan_isInvalid16 = lshr i64 %cusan_leastBits15, %cusan_shiftBaseSize14
  %cusan_isInvalidCmp17 = icmp ugt i64 %cusan_isInvalid16, 0
  %cusan_isInvalidZExt18 = zext i1 %cusan_isInvalidCmp17 to i64
  %cusan_isInvalidShifted19 = shl i64 %cusan_isInvalidZExt18, 63
  %cusan_newGEPInt20 = or i64 %cusan_gepPtrInt7, %cusan_isInvalidShifted19
  %cusan_newGEP21 = inttoptr i64 %cusan_newGEPInt20 to ptr
  %34 = add nuw nsw i32 %24, 1
  %35 = zext nneg i32 %34 to i64
  %36 = getelementptr inbounds nuw i64, ptr %4, i64 %27
  %cusan_origPtrInt22 = ptrtoint ptr %4 to i64
  %cusan_gepPtrInt23 = ptrtoint ptr %36 to i64
  %cusan_isLocalShifted24 = lshr i64 %cusan_origPtrInt22, 48
  %cusan_isLocal25 = and i64 %cusan_isLocalShifted24, 1
  %cusan_dynOff26 = mul i64 %cusan_isLocal25, 8
  %cusan_dynOff27 = add i64 %cusan_dynOff26, 41
  %cusan_tagPart28 = lshr i64 %cusan_origPtrInt22, %cusan_dynOff27
  %cusan_tag29 = and i64 %cusan_tagPart28, 63
  %cusan_shiftBaseSize30 = add i64 %cusan_tag29, 3
  %cusan_leastBits31 = xor i64 %cusan_origPtrInt22, %cusan_gepPtrInt23
  %cusan_isInvalid32 = lshr i64 %cusan_leastBits31, %cusan_shiftBaseSize30
  %cusan_isInvalidCmp33 = icmp ugt i64 %cusan_isInvalid32, 0
  %cusan_isInvalidZExt34 = zext i1 %cusan_isInvalidCmp33 to i64
  %cusan_isInvalidShifted35 = shl i64 %cusan_isInvalidZExt34, 63
  %cusan_newGEPInt36 = or i64 %cusan_gepPtrInt23, %cusan_isInvalidShifted35
  %cusan_newGEP37 = inttoptr i64 %cusan_newGEPInt36 to ptr
  %37 = getelementptr inbounds nuw i64, ptr %5, i64 %27
  %cusan_origPtrInt38 = ptrtoint ptr %5 to i64
  %cusan_gepPtrInt39 = ptrtoint ptr %37 to i64
  %cusan_isLocalShifted40 = lshr i64 %cusan_origPtrInt38, 48
  %cusan_isLocal41 = and i64 %cusan_isLocalShifted40, 1
  %cusan_dynOff42 = mul i64 %cusan_isLocal41, 8
  %cusan_dynOff43 = add i64 %cusan_dynOff42, 41
  %cusan_tagPart44 = lshr i64 %cusan_origPtrInt38, %cusan_dynOff43
  %cusan_tag45 = and i64 %cusan_tagPart44, 63
  %cusan_shiftBaseSize46 = add i64 %cusan_tag45, 3
  %cusan_leastBits47 = xor i64 %cusan_origPtrInt38, %cusan_gepPtrInt39
  %cusan_isInvalid48 = lshr i64 %cusan_leastBits47, %cusan_shiftBaseSize46
  %cusan_isInvalidCmp49 = icmp ugt i64 %cusan_isInvalid48, 0
  %cusan_isInvalidZExt50 = zext i1 %cusan_isInvalidCmp49 to i64
  %cusan_isInvalidShifted51 = shl i64 %cusan_isInvalidZExt50, 63
  %cusan_newGEPInt52 = or i64 %cusan_gepPtrInt39, %cusan_isInvalidShifted51
  %cusan_newGEP53 = inttoptr i64 %cusan_newGEPInt52 to ptr
  %38 = getelementptr inbounds nuw i32, ptr %8, i64 %27
  %cusan_origPtrInt54 = ptrtoint ptr %8 to i64
  %cusan_gepPtrInt55 = ptrtoint ptr %38 to i64
  %cusan_isLocalShifted56 = lshr i64 %cusan_origPtrInt54, 48
  %cusan_isLocal57 = and i64 %cusan_isLocalShifted56, 1
  %cusan_dynOff58 = mul i64 %cusan_isLocal57, 8
  %cusan_dynOff59 = add i64 %cusan_dynOff58, 41
  %cusan_tagPart60 = lshr i64 %cusan_origPtrInt54, %cusan_dynOff59
  %cusan_tag61 = and i64 %cusan_tagPart60, 63
  %cusan_shiftBaseSize62 = add i64 %cusan_tag61, 3
  %cusan_leastBits63 = xor i64 %cusan_origPtrInt54, %cusan_gepPtrInt55
  %cusan_isInvalid64 = lshr i64 %cusan_leastBits63, %cusan_shiftBaseSize62
  %cusan_isInvalidCmp65 = icmp ugt i64 %cusan_isInvalid64, 0
  %cusan_isInvalidZExt66 = zext i1 %cusan_isInvalidCmp65 to i64
  %cusan_isInvalidShifted67 = shl i64 %cusan_isInvalidZExt66, 63
  %cusan_newGEPInt68 = or i64 %cusan_gepPtrInt55, %cusan_isInvalidShifted67
  %cusan_newGEP69 = inttoptr i64 %cusan_newGEPInt68 to ptr
  %39 = getelementptr inbounds nuw i64, ptr %6, i64 %27
  %cusan_origPtrInt70 = ptrtoint ptr %6 to i64
  %cusan_gepPtrInt71 = ptrtoint ptr %39 to i64
  %cusan_isLocalShifted72 = lshr i64 %cusan_origPtrInt70, 48
  %cusan_isLocal73 = and i64 %cusan_isLocalShifted72, 1
  %cusan_dynOff74 = mul i64 %cusan_isLocal73, 8
  %cusan_dynOff75 = add i64 %cusan_dynOff74, 41
  %cusan_tagPart76 = lshr i64 %cusan_origPtrInt70, %cusan_dynOff75
  %cusan_tag77 = and i64 %cusan_tagPart76, 63
  %cusan_shiftBaseSize78 = add i64 %cusan_tag77, 3
  %cusan_leastBits79 = xor i64 %cusan_origPtrInt70, %cusan_gepPtrInt71
  %cusan_isInvalid80 = lshr i64 %cusan_leastBits79, %cusan_shiftBaseSize78
  %cusan_isInvalidCmp81 = icmp ugt i64 %cusan_isInvalid80, 0
  %cusan_isInvalidZExt82 = zext i1 %cusan_isInvalidCmp81 to i64
  %cusan_isInvalidShifted83 = shl i64 %cusan_isInvalidZExt82, 63
  %cusan_newGEPInt84 = or i64 %cusan_gepPtrInt71, %cusan_isInvalidShifted83
  %cusan_newGEP85 = inttoptr i64 %cusan_newGEPInt84 to ptr
  %40 = icmp eq i32 %24, 0
  br label %41, !dbg !24

41:                                               ; preds = %84, %30
  %42 = phi i32 [ 0, %30 ], [ %85, %84 ]
  %cusan_ptrInt = ptrtoint ptr %31 to i64, !dbg !26
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !26
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !26
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !26
  %cusan_isLocalShifted551 = lshr i64 %cusan_ptrInt, 48, !dbg !26
  %cusan_isLocal552 = and i64 %cusan_isLocalShifted551, 1, !dbg !26
  %cusan_dynOff553 = mul i64 %cusan_isLocal552, 8, !dbg !26
  %cusan_dynOff554 = add i64 %cusan_dynOff553, 41, !dbg !26
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !26
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !26
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !26
  %cusan_isLocali1 = trunc i64 %cusan_isLocal552 to i1, !dbg !26
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !26
  %cusan_tagPart555 = lshr i64 %cusan_ptrInt, %cusan_dynOff554, !dbg !26
  %cusan_tag556 = and i64 %cusan_tagPart555, 63, !dbg !26
  %cusan_alignMask = shl i64 8, %cusan_tag556, !dbg !26
  %cusan_alignMask557 = sub i64 %cusan_alignMask, 1, !dbg !26
  %cusan_alignMask558 = xor i64 %cusan_alignMask557, -1, !dbg !26
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask558, !dbg !26
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !26
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !26
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !26
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !26
  %cusan_isInvalid559 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !26
  %cusan_accessOff560 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !26
  %cusan_isInvalidLeft561 = icmp slt i64 %cusan_accessOff560, 8, !dbg !26
  %cusan_isInvalid562 = or i1 %cusan_isInvalid559, %cusan_isInvalidLeft561, !dbg !26
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid562, %cusan_isInvalidPtr, !dbg !26
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !26
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn563, label %mem.cont564, !dbg !26, !prof !19

mem.cont564:                                      ; preds = %cusan_warn563, %41
  %43 = load i64, ptr %cusan_rawPtr, align 8, !dbg !26, !tbaa !27, !cusan_instrumented !14
  %44 = getelementptr inbounds %struct.knode, ptr %1, i64 %43, !dbg !31
  %cusan_origPtrInt86 = ptrtoint ptr %1 to i64, !dbg !32
  %cusan_gepPtrInt87 = ptrtoint ptr %44 to i64, !dbg !32
  %cusan_isLocalShifted88 = lshr i64 %cusan_origPtrInt86, 48, !dbg !32
  %cusan_isLocal89 = and i64 %cusan_isLocalShifted88, 1, !dbg !32
  %cusan_dynOff90 = mul i64 %cusan_isLocal89, 8, !dbg !32
  %cusan_dynOff91 = add i64 %cusan_dynOff90, 41, !dbg !32
  %cusan_tagPart92 = lshr i64 %cusan_origPtrInt86, %cusan_dynOff91, !dbg !32
  %cusan_tag93 = and i64 %cusan_tagPart92, 63, !dbg !32
  %cusan_shiftBaseSize94 = add i64 %cusan_tag93, 3, !dbg !32
  %cusan_leastBits95 = xor i64 %cusan_origPtrInt86, %cusan_gepPtrInt87, !dbg !32
  %cusan_isInvalid96 = lshr i64 %cusan_leastBits95, %cusan_shiftBaseSize94, !dbg !32
  %cusan_isInvalidCmp97 = icmp ugt i64 %cusan_isInvalid96, 0, !dbg !32
  %cusan_isInvalidZExt98 = zext i1 %cusan_isInvalidCmp97 to i64, !dbg !32
  %cusan_isInvalidShifted99 = shl i64 %cusan_isInvalidZExt98, 63, !dbg !32
  %cusan_newGEPInt100 = or i64 %cusan_gepPtrInt87, %cusan_isInvalidShifted99, !dbg !32
  %cusan_newGEP101 = inttoptr i64 %cusan_newGEPInt100 to ptr, !dbg !32
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 1032, !dbg !32
  %cusan_origPtrInt102 = ptrtoint ptr %44 to i64, !dbg !31
  %cusan_gepPtrInt103 = ptrtoint ptr %45 to i64, !dbg !31
  %cusan_isLocalShifted104 = lshr i64 %cusan_origPtrInt102, 48, !dbg !31
  %cusan_isLocal105 = and i64 %cusan_isLocalShifted104, 1, !dbg !31
  %cusan_dynOff106 = mul i64 %cusan_isLocal105, 8, !dbg !31
  %cusan_dynOff107 = add i64 %cusan_dynOff106, 41, !dbg !31
  %cusan_tagPart108 = lshr i64 %cusan_origPtrInt102, %cusan_dynOff107, !dbg !31
  %cusan_tag109 = and i64 %cusan_tagPart108, 63, !dbg !31
  %cusan_shiftBaseSize110 = add i64 %cusan_tag109, 3, !dbg !31
  %cusan_leastBits111 = xor i64 %cusan_origPtrInt102, %cusan_gepPtrInt103, !dbg !31
  %cusan_isInvalid112 = lshr i64 %cusan_leastBits111, %cusan_shiftBaseSize110, !dbg !31
  %cusan_isInvalidCmp113 = icmp ugt i64 %cusan_isInvalid112, 0, !dbg !31
  %cusan_isInvalidZExt114 = zext i1 %cusan_isInvalidCmp113 to i64, !dbg !31
  %cusan_isInvalidShifted115 = shl i64 %cusan_isInvalidZExt114, 63, !dbg !31
  %cusan_newGEPInt116 = or i64 %cusan_gepPtrInt103, %cusan_isInvalidShifted115, !dbg !31
  %cusan_newGEP117 = inttoptr i64 %cusan_newGEPInt116 to ptr, !dbg !31
  %46 = getelementptr inbounds nuw [257 x i32], ptr %45, i64 0, i64 %32, !dbg !31
  %cusan_origPtrInt118 = ptrtoint ptr %45 to i64, !dbg !31
  %cusan_gepPtrInt119 = ptrtoint ptr %46 to i64, !dbg !31
  %cusan_isLocalShifted120 = lshr i64 %cusan_origPtrInt118, 48, !dbg !31
  %cusan_isLocal121 = and i64 %cusan_isLocalShifted120, 1, !dbg !31
  %cusan_dynOff122 = mul i64 %cusan_isLocal121, 8, !dbg !31
  %cusan_dynOff123 = add i64 %cusan_dynOff122, 41, !dbg !31
  %cusan_tagPart124 = lshr i64 %cusan_origPtrInt118, %cusan_dynOff123, !dbg !31
  %cusan_tag125 = and i64 %cusan_tagPart124, 63, !dbg !31
  %cusan_shiftBaseSize126 = add i64 %cusan_tag125, 3, !dbg !31
  %cusan_leastBits127 = xor i64 %cusan_origPtrInt118, %cusan_gepPtrInt119, !dbg !31
  %cusan_isInvalid128 = lshr i64 %cusan_leastBits127, %cusan_shiftBaseSize126, !dbg !31
  %cusan_isInvalidCmp129 = icmp ugt i64 %cusan_isInvalid128, 0, !dbg !31
  %cusan_isInvalidZExt130 = zext i1 %cusan_isInvalidCmp129 to i64, !dbg !31
  %cusan_isInvalidShifted131 = shl i64 %cusan_isInvalidZExt130, 63, !dbg !31
  %cusan_newGEPInt132 = or i64 %cusan_gepPtrInt119, %cusan_isInvalidShifted131, !dbg !31
  %cusan_newGEP133 = inttoptr i64 %cusan_newGEPInt132 to ptr, !dbg !31
  %cusan_ptrInt565 = ptrtoint ptr %cusan_newGEP133 to i64, !dbg !31
  %cusan_isInvalidPtr566 = icmp uge i64 %cusan_ptrInt565, -9223372036854775808, !dbg !31
  %cusan_rawPtrInt567 = and i64 %cusan_ptrInt565, -1152640029630136321, !dbg !31
  %cusan_rawPtr568 = inttoptr i64 %cusan_rawPtrInt567 to ptr, !dbg !31
  %cusan_isLocalShifted569 = lshr i64 %cusan_ptrInt565, 48, !dbg !31
  %cusan_isLocal570 = and i64 %cusan_isLocalShifted569, 1, !dbg !31
  %cusan_dynOff571 = mul i64 %cusan_isLocal570, 8, !dbg !31
  %cusan_dynOff572 = add i64 %cusan_dynOff571, 41, !dbg !31
  %cusan_ptrEpoch573 = lshr i64 %cusan_ptrInt565, 54, !dbg !31
  %cusan_ptrEpochCast574 = trunc i64 %cusan_ptrEpoch573 to i8, !dbg !31
  %cusan_isEpochInvalid575 = icmp ugt i8 %cusan_ptrEpochCast574, %cusan_epochRem, !dbg !31
  %cusan_isLocali1576 = trunc i64 %cusan_isLocal570 to i1, !dbg !31
  %cusan_isEpochInvalidOrPtr577 = and i1 %cusan_isEpochInvalid575, %cusan_isLocali1576, !dbg !31
  %cusan_tagPart578 = lshr i64 %cusan_ptrInt565, %cusan_dynOff572, !dbg !31
  %cusan_tag579 = and i64 %cusan_tagPart578, 63, !dbg !31
  %cusan_alignMask580 = shl i64 8, %cusan_tag579, !dbg !31
  %cusan_alignMask581 = sub i64 %cusan_alignMask580, 1, !dbg !31
  %cusan_alignMask582 = xor i64 %cusan_alignMask581, -1, !dbg !31
  %cusan_alignedPtrInt583 = and i64 %cusan_rawPtrInt567, %cusan_alignMask582, !dbg !31
  %cusan_alignedPtr584 = inttoptr i64 %cusan_alignedPtrInt583 to ptr, !dbg !31
  %cusan_exactSize585 = load i64, ptr %cusan_alignedPtr584, align 8, !dbg !31
  %cusan_bound586 = add i64 %cusan_rawPtrInt567, 4, !dbg !31
  %cusan_sizeBound587 = add i64 %cusan_alignedPtrInt583, %cusan_exactSize585, !dbg !31
  %cusan_isInvalid588 = icmp ugt i64 %cusan_bound586, %cusan_sizeBound587, !dbg !31
  %cusan_accessOff589 = sub i64 %cusan_rawPtrInt567, %cusan_alignedPtrInt583, !dbg !31
  %cusan_isInvalidLeft590 = icmp slt i64 %cusan_accessOff589, 8, !dbg !31
  %cusan_isInvalid591 = or i1 %cusan_isInvalid588, %cusan_isInvalidLeft590, !dbg !31
  %cusan_isInvalidFinal592 = or i1 %cusan_isInvalid591, %cusan_isInvalidPtr566, !dbg !31
  %cusan_isInvalidOrEpoch593 = or i1 %cusan_isInvalidFinal592, %cusan_isEpochInvalidOrPtr577, !dbg !31
  br i1 %cusan_isInvalidOrEpoch593, label %cusan_warn594, label %mem.cont595, !dbg !31, !prof !19

mem.cont595:                                      ; preds = %cusan_warn594, %mem.cont564
  %47 = load i32, ptr %cusan_rawPtr568, align 4, !dbg !31, !tbaa !33, !cusan_instrumented !14
  %cusan_ptrInt596 = ptrtoint ptr %cusan_newGEP21 to i64, !dbg !35
  %cusan_isInvalidPtr597 = icmp uge i64 %cusan_ptrInt596, -9223372036854775808, !dbg !35
  %cusan_rawPtrInt598 = and i64 %cusan_ptrInt596, -1152640029630136321, !dbg !35
  %cusan_rawPtr599 = inttoptr i64 %cusan_rawPtrInt598 to ptr, !dbg !35
  %cusan_isLocalShifted600 = lshr i64 %cusan_ptrInt596, 48, !dbg !35
  %cusan_isLocal601 = and i64 %cusan_isLocalShifted600, 1, !dbg !35
  %cusan_dynOff602 = mul i64 %cusan_isLocal601, 8, !dbg !35
  %cusan_dynOff603 = add i64 %cusan_dynOff602, 41, !dbg !35
  %cusan_ptrEpoch604 = lshr i64 %cusan_ptrInt596, 54, !dbg !35
  %cusan_ptrEpochCast605 = trunc i64 %cusan_ptrEpoch604 to i8, !dbg !35
  %cusan_isEpochInvalid606 = icmp ugt i8 %cusan_ptrEpochCast605, %cusan_epochRem, !dbg !35
  %cusan_isLocali1607 = trunc i64 %cusan_isLocal601 to i1, !dbg !35
  %cusan_isEpochInvalidOrPtr608 = and i1 %cusan_isEpochInvalid606, %cusan_isLocali1607, !dbg !35
  %cusan_tagPart609 = lshr i64 %cusan_ptrInt596, %cusan_dynOff603, !dbg !35
  %cusan_tag610 = and i64 %cusan_tagPart609, 63, !dbg !35
  %cusan_alignMask611 = shl i64 8, %cusan_tag610, !dbg !35
  %cusan_alignMask612 = sub i64 %cusan_alignMask611, 1, !dbg !35
  %cusan_alignMask613 = xor i64 %cusan_alignMask612, -1, !dbg !35
  %cusan_alignedPtrInt614 = and i64 %cusan_rawPtrInt598, %cusan_alignMask613, !dbg !35
  %cusan_alignedPtr615 = inttoptr i64 %cusan_alignedPtrInt614 to ptr, !dbg !35
  %cusan_exactSize616 = load i64, ptr %cusan_alignedPtr615, align 8, !dbg !35
  %cusan_bound617 = add i64 %cusan_rawPtrInt598, 4, !dbg !35
  %cusan_sizeBound618 = add i64 %cusan_alignedPtrInt614, %cusan_exactSize616, !dbg !35
  %cusan_isInvalid619 = icmp ugt i64 %cusan_bound617, %cusan_sizeBound618, !dbg !35
  %cusan_accessOff620 = sub i64 %cusan_rawPtrInt598, %cusan_alignedPtrInt614, !dbg !35
  %cusan_isInvalidLeft621 = icmp slt i64 %cusan_accessOff620, 8, !dbg !35
  %cusan_isInvalid622 = or i1 %cusan_isInvalid619, %cusan_isInvalidLeft621, !dbg !35
  %cusan_isInvalidFinal623 = or i1 %cusan_isInvalid622, %cusan_isInvalidPtr597, !dbg !35
  %cusan_isInvalidOrEpoch624 = or i1 %cusan_isInvalidFinal623, %cusan_isEpochInvalidOrPtr608, !dbg !35
  br i1 %cusan_isInvalidOrEpoch624, label %cusan_warn625, label %mem.cont626, !dbg !35, !prof !19

mem.cont626:                                      ; preds = %cusan_warn625, %mem.cont595
  %48 = load i32, ptr %cusan_rawPtr599, align 4, !dbg !35, !tbaa !33, !cusan_instrumented !14
  %49 = icmp sgt i32 %47, %48, !dbg !36
  br i1 %49, label %61, label %50, !dbg !37

50:                                               ; preds = %mem.cont626
  %51 = getelementptr inbounds nuw [257 x i32], ptr %cusan_newGEP117, i64 0, i64 %35, !dbg !38
  %cusan_origPtrInt134 = ptrtoint ptr %cusan_newGEP117 to i64, !dbg !38
  %cusan_gepPtrInt135 = ptrtoint ptr %51 to i64, !dbg !38
  %cusan_isLocalShifted136 = lshr i64 %cusan_origPtrInt134, 48, !dbg !38
  %cusan_isLocal137 = and i64 %cusan_isLocalShifted136, 1, !dbg !38
  %cusan_dynOff138 = mul i64 %cusan_isLocal137, 8, !dbg !38
  %cusan_dynOff139 = add i64 %cusan_dynOff138, 41, !dbg !38
  %cusan_tagPart140 = lshr i64 %cusan_origPtrInt134, %cusan_dynOff139, !dbg !38
  %cusan_tag141 = and i64 %cusan_tagPart140, 63, !dbg !38
  %cusan_shiftBaseSize142 = add i64 %cusan_tag141, 3, !dbg !38
  %cusan_leastBits143 = xor i64 %cusan_origPtrInt134, %cusan_gepPtrInt135, !dbg !38
  %cusan_isInvalid144 = lshr i64 %cusan_leastBits143, %cusan_shiftBaseSize142, !dbg !38
  %cusan_isInvalidCmp145 = icmp ugt i64 %cusan_isInvalid144, 0, !dbg !38
  %cusan_isInvalidZExt146 = zext i1 %cusan_isInvalidCmp145 to i64, !dbg !38
  %cusan_isInvalidShifted147 = shl i64 %cusan_isInvalidZExt146, 63, !dbg !38
  %cusan_newGEPInt148 = or i64 %cusan_gepPtrInt135, %cusan_isInvalidShifted147, !dbg !38
  %cusan_newGEP149 = inttoptr i64 %cusan_newGEPInt148 to ptr, !dbg !38
  %cusan_ptrInt627 = ptrtoint ptr %cusan_newGEP149 to i64, !dbg !38
  %cusan_isInvalidPtr628 = icmp uge i64 %cusan_ptrInt627, -9223372036854775808, !dbg !38
  %cusan_rawPtrInt629 = and i64 %cusan_ptrInt627, -1152640029630136321, !dbg !38
  %cusan_rawPtr630 = inttoptr i64 %cusan_rawPtrInt629 to ptr, !dbg !38
  %cusan_isLocalShifted631 = lshr i64 %cusan_ptrInt627, 48, !dbg !38
  %cusan_isLocal632 = and i64 %cusan_isLocalShifted631, 1, !dbg !38
  %cusan_dynOff633 = mul i64 %cusan_isLocal632, 8, !dbg !38
  %cusan_dynOff634 = add i64 %cusan_dynOff633, 41, !dbg !38
  %cusan_ptrEpoch635 = lshr i64 %cusan_ptrInt627, 54, !dbg !38
  %cusan_ptrEpochCast636 = trunc i64 %cusan_ptrEpoch635 to i8, !dbg !38
  %cusan_isEpochInvalid637 = icmp ugt i8 %cusan_ptrEpochCast636, %cusan_epochRem, !dbg !38
  %cusan_isLocali1638 = trunc i64 %cusan_isLocal632 to i1, !dbg !38
  %cusan_isEpochInvalidOrPtr639 = and i1 %cusan_isEpochInvalid637, %cusan_isLocali1638, !dbg !38
  %cusan_tagPart640 = lshr i64 %cusan_ptrInt627, %cusan_dynOff634, !dbg !38
  %cusan_tag641 = and i64 %cusan_tagPart640, 63, !dbg !38
  %cusan_alignMask642 = shl i64 8, %cusan_tag641, !dbg !38
  %cusan_alignMask643 = sub i64 %cusan_alignMask642, 1, !dbg !38
  %cusan_alignMask644 = xor i64 %cusan_alignMask643, -1, !dbg !38
  %cusan_alignedPtrInt645 = and i64 %cusan_rawPtrInt629, %cusan_alignMask644, !dbg !38
  %cusan_alignedPtr646 = inttoptr i64 %cusan_alignedPtrInt645 to ptr, !dbg !38
  %cusan_exactSize647 = load i64, ptr %cusan_alignedPtr646, align 8, !dbg !38
  %cusan_bound648 = add i64 %cusan_rawPtrInt629, 4, !dbg !38
  %cusan_sizeBound649 = add i64 %cusan_alignedPtrInt645, %cusan_exactSize647, !dbg !38
  %cusan_isInvalid650 = icmp ugt i64 %cusan_bound648, %cusan_sizeBound649, !dbg !38
  %cusan_accessOff651 = sub i64 %cusan_rawPtrInt629, %cusan_alignedPtrInt645, !dbg !38
  %cusan_isInvalidLeft652 = icmp slt i64 %cusan_accessOff651, 8, !dbg !38
  %cusan_isInvalid653 = or i1 %cusan_isInvalid650, %cusan_isInvalidLeft652, !dbg !38
  %cusan_isInvalidFinal654 = or i1 %cusan_isInvalid653, %cusan_isInvalidPtr628, !dbg !38
  %cusan_isInvalidOrEpoch655 = or i1 %cusan_isInvalidFinal654, %cusan_isEpochInvalidOrPtr639, !dbg !38
  br i1 %cusan_isInvalidOrEpoch655, label %cusan_warn656, label %mem.cont657, !dbg !38, !prof !19

mem.cont657:                                      ; preds = %cusan_warn656, %50
  %52 = load i32, ptr %cusan_rawPtr630, align 4, !dbg !38, !tbaa !33, !cusan_instrumented !14
  %53 = icmp sgt i32 %52, %48, !dbg !39
  br i1 %53, label %54, label %61, !dbg !37

54:                                               ; preds = %mem.cont657
  %55 = getelementptr inbounds nuw i8, ptr %cusan_newGEP101, i64 4, !dbg !40
  %cusan_origPtrInt150 = ptrtoint ptr %cusan_newGEP101 to i64, !dbg !41
  %cusan_gepPtrInt151 = ptrtoint ptr %55 to i64, !dbg !41
  %cusan_isLocalShifted152 = lshr i64 %cusan_origPtrInt150, 48, !dbg !41
  %cusan_isLocal153 = and i64 %cusan_isLocalShifted152, 1, !dbg !41
  %cusan_dynOff154 = mul i64 %cusan_isLocal153, 8, !dbg !41
  %cusan_dynOff155 = add i64 %cusan_dynOff154, 41, !dbg !41
  %cusan_tagPart156 = lshr i64 %cusan_origPtrInt150, %cusan_dynOff155, !dbg !41
  %cusan_tag157 = and i64 %cusan_tagPart156, 63, !dbg !41
  %cusan_shiftBaseSize158 = add i64 %cusan_tag157, 3, !dbg !41
  %cusan_leastBits159 = xor i64 %cusan_origPtrInt150, %cusan_gepPtrInt151, !dbg !41
  %cusan_isInvalid160 = lshr i64 %cusan_leastBits159, %cusan_shiftBaseSize158, !dbg !41
  %cusan_isInvalidCmp161 = icmp ugt i64 %cusan_isInvalid160, 0, !dbg !41
  %cusan_isInvalidZExt162 = zext i1 %cusan_isInvalidCmp161 to i64, !dbg !41
  %cusan_isInvalidShifted163 = shl i64 %cusan_isInvalidZExt162, 63, !dbg !41
  %cusan_newGEPInt164 = or i64 %cusan_gepPtrInt151, %cusan_isInvalidShifted163, !dbg !41
  %cusan_newGEP165 = inttoptr i64 %cusan_newGEPInt164 to ptr, !dbg !41
  %56 = getelementptr inbounds nuw [257 x i32], ptr %cusan_newGEP165, i64 0, i64 %32, !dbg !41
  %cusan_origPtrInt166 = ptrtoint ptr %cusan_newGEP165 to i64, !dbg !41
  %cusan_gepPtrInt167 = ptrtoint ptr %56 to i64, !dbg !41
  %cusan_isLocalShifted168 = lshr i64 %cusan_origPtrInt166, 48, !dbg !41
  %cusan_isLocal169 = and i64 %cusan_isLocalShifted168, 1, !dbg !41
  %cusan_dynOff170 = mul i64 %cusan_isLocal169, 8, !dbg !41
  %cusan_dynOff171 = add i64 %cusan_dynOff170, 41, !dbg !41
  %cusan_tagPart172 = lshr i64 %cusan_origPtrInt166, %cusan_dynOff171, !dbg !41
  %cusan_tag173 = and i64 %cusan_tagPart172, 63, !dbg !41
  %cusan_shiftBaseSize174 = add i64 %cusan_tag173, 3, !dbg !41
  %cusan_leastBits175 = xor i64 %cusan_origPtrInt166, %cusan_gepPtrInt167, !dbg !41
  %cusan_isInvalid176 = lshr i64 %cusan_leastBits175, %cusan_shiftBaseSize174, !dbg !41
  %cusan_isInvalidCmp177 = icmp ugt i64 %cusan_isInvalid176, 0, !dbg !41
  %cusan_isInvalidZExt178 = zext i1 %cusan_isInvalidCmp177 to i64, !dbg !41
  %cusan_isInvalidShifted179 = shl i64 %cusan_isInvalidZExt178, 63, !dbg !41
  %cusan_newGEPInt180 = or i64 %cusan_gepPtrInt167, %cusan_isInvalidShifted179, !dbg !41
  %cusan_newGEP181 = inttoptr i64 %cusan_newGEPInt180 to ptr, !dbg !41
  %cusan_ptrInt658 = ptrtoint ptr %cusan_newGEP181 to i64, !dbg !41
  %cusan_isInvalidPtr659 = icmp uge i64 %cusan_ptrInt658, -9223372036854775808, !dbg !41
  %cusan_rawPtrInt660 = and i64 %cusan_ptrInt658, -1152640029630136321, !dbg !41
  %cusan_rawPtr661 = inttoptr i64 %cusan_rawPtrInt660 to ptr, !dbg !41
  %cusan_isLocalShifted662 = lshr i64 %cusan_ptrInt658, 48, !dbg !41
  %cusan_isLocal663 = and i64 %cusan_isLocalShifted662, 1, !dbg !41
  %cusan_dynOff664 = mul i64 %cusan_isLocal663, 8, !dbg !41
  %cusan_dynOff665 = add i64 %cusan_dynOff664, 41, !dbg !41
  %cusan_ptrEpoch666 = lshr i64 %cusan_ptrInt658, 54, !dbg !41
  %cusan_ptrEpochCast667 = trunc i64 %cusan_ptrEpoch666 to i8, !dbg !41
  %cusan_isEpochInvalid668 = icmp ugt i8 %cusan_ptrEpochCast667, %cusan_epochRem, !dbg !41
  %cusan_isLocali1669 = trunc i64 %cusan_isLocal663 to i1, !dbg !41
  %cusan_isEpochInvalidOrPtr670 = and i1 %cusan_isEpochInvalid668, %cusan_isLocali1669, !dbg !41
  %cusan_tagPart671 = lshr i64 %cusan_ptrInt658, %cusan_dynOff665, !dbg !41
  %cusan_tag672 = and i64 %cusan_tagPart671, 63, !dbg !41
  %cusan_alignMask673 = shl i64 8, %cusan_tag672, !dbg !41
  %cusan_alignMask674 = sub i64 %cusan_alignMask673, 1, !dbg !41
  %cusan_alignMask675 = xor i64 %cusan_alignMask674, -1, !dbg !41
  %cusan_alignedPtrInt676 = and i64 %cusan_rawPtrInt660, %cusan_alignMask675, !dbg !41
  %cusan_alignedPtr677 = inttoptr i64 %cusan_alignedPtrInt676 to ptr, !dbg !41
  %cusan_exactSize678 = load i64, ptr %cusan_alignedPtr677, align 8, !dbg !41
  %cusan_bound679 = add i64 %cusan_rawPtrInt660, 4, !dbg !41
  %cusan_sizeBound680 = add i64 %cusan_alignedPtrInt676, %cusan_exactSize678, !dbg !41
  %cusan_isInvalid681 = icmp ugt i64 %cusan_bound679, %cusan_sizeBound680, !dbg !41
  %cusan_accessOff682 = sub i64 %cusan_rawPtrInt660, %cusan_alignedPtrInt676, !dbg !41
  %cusan_isInvalidLeft683 = icmp slt i64 %cusan_accessOff682, 8, !dbg !41
  %cusan_isInvalid684 = or i1 %cusan_isInvalid681, %cusan_isInvalidLeft683, !dbg !41
  %cusan_isInvalidFinal685 = or i1 %cusan_isInvalid684, %cusan_isInvalidPtr659, !dbg !41
  %cusan_isInvalidOrEpoch686 = or i1 %cusan_isInvalidFinal685, %cusan_isEpochInvalidOrPtr670, !dbg !41
  br i1 %cusan_isInvalidOrEpoch686, label %cusan_warn687, label %mem.cont688, !dbg !41, !prof !19

mem.cont688:                                      ; preds = %cusan_warn687, %54
  %57 = load i32, ptr %cusan_rawPtr661, align 4, !dbg !41, !tbaa !33, !cusan_instrumented !14
  %58 = sext i32 %57 to i64, !dbg !41
  %59 = icmp sgt i64 %2, %58, !dbg !42
  br i1 %59, label %60, label %61, !dbg !42

60:                                               ; preds = %mem.cont688
  %cusan_ptrInt689 = ptrtoint ptr %36 to i64, !dbg !43
  %cusan_isInvalidPtr690 = icmp uge i64 %cusan_ptrInt689, -9223372036854775808, !dbg !43
  %cusan_rawPtrInt691 = and i64 %cusan_ptrInt689, -1152640029630136321, !dbg !43
  %cusan_rawPtr692 = inttoptr i64 %cusan_rawPtrInt691 to ptr, !dbg !43
  %cusan_isLocalShifted693 = lshr i64 %cusan_ptrInt689, 48, !dbg !43
  %cusan_isLocal694 = and i64 %cusan_isLocalShifted693, 1, !dbg !43
  %cusan_dynOff695 = mul i64 %cusan_isLocal694, 8, !dbg !43
  %cusan_dynOff696 = add i64 %cusan_dynOff695, 41, !dbg !43
  %cusan_ptrEpoch697 = lshr i64 %cusan_ptrInt689, 54, !dbg !43
  %cusan_ptrEpochCast698 = trunc i64 %cusan_ptrEpoch697 to i8, !dbg !43
  %cusan_isEpochInvalid699 = icmp ugt i8 %cusan_ptrEpochCast698, %cusan_epochRem, !dbg !43
  %cusan_isLocali1700 = trunc i64 %cusan_isLocal694 to i1, !dbg !43
  %cusan_isEpochInvalidOrPtr701 = and i1 %cusan_isEpochInvalid699, %cusan_isLocali1700, !dbg !43
  %cusan_tagPart702 = lshr i64 %cusan_ptrInt689, %cusan_dynOff696, !dbg !43
  %cusan_tag703 = and i64 %cusan_tagPart702, 63, !dbg !43
  %cusan_alignMask704 = shl i64 8, %cusan_tag703, !dbg !43
  %cusan_alignMask705 = sub i64 %cusan_alignMask704, 1, !dbg !43
  %cusan_alignMask706 = xor i64 %cusan_alignMask705, -1, !dbg !43
  %cusan_alignedPtrInt707 = and i64 %cusan_rawPtrInt691, %cusan_alignMask706, !dbg !43
  %cusan_alignedPtr708 = inttoptr i64 %cusan_alignedPtrInt707 to ptr, !dbg !43
  %cusan_exactSize709 = load i64, ptr %cusan_alignedPtr708, align 8, !dbg !43
  %cusan_bound710 = add i64 %cusan_rawPtrInt691, 8, !dbg !43
  %cusan_sizeBound711 = add i64 %cusan_alignedPtrInt707, %cusan_exactSize709, !dbg !43
  %cusan_isInvalid712 = icmp ugt i64 %cusan_bound710, %cusan_sizeBound711, !dbg !43
  %cusan_accessOff713 = sub i64 %cusan_rawPtrInt691, %cusan_alignedPtrInt707, !dbg !43
  %cusan_isInvalidLeft714 = icmp slt i64 %cusan_accessOff713, 8, !dbg !43
  %cusan_isInvalid715 = or i1 %cusan_isInvalid712, %cusan_isInvalidLeft714, !dbg !43
  %cusan_isInvalidFinal716 = or i1 %cusan_isInvalid715, %cusan_isInvalidPtr690, !dbg !43
  %cusan_isInvalidOrEpoch717 = or i1 %cusan_isInvalidFinal716, %cusan_isEpochInvalidOrPtr701, !dbg !43
  br i1 %cusan_isInvalidOrEpoch717, label %cusan_warn718, label %mem.cont719, !dbg !43, !prof !19

mem.cont719:                                      ; preds = %cusan_warn718, %60
  store i64 %58, ptr %cusan_rawPtr692, align 8, !dbg !43, !tbaa !27, !cusan_instrumented !14
  br label %61, !dbg !44

61:                                               ; preds = %mem.cont719, %mem.cont688, %mem.cont657, %mem.cont626
  %cusan_ptrInt720 = ptrtoint ptr %37 to i64, !dbg !45
  %cusan_isInvalidPtr721 = icmp uge i64 %cusan_ptrInt720, -9223372036854775808, !dbg !45
  %cusan_rawPtrInt722 = and i64 %cusan_ptrInt720, -1152640029630136321, !dbg !45
  %cusan_rawPtr723 = inttoptr i64 %cusan_rawPtrInt722 to ptr, !dbg !45
  %cusan_isLocalShifted724 = lshr i64 %cusan_ptrInt720, 48, !dbg !45
  %cusan_isLocal725 = and i64 %cusan_isLocalShifted724, 1, !dbg !45
  %cusan_dynOff726 = mul i64 %cusan_isLocal725, 8, !dbg !45
  %cusan_dynOff727 = add i64 %cusan_dynOff726, 41, !dbg !45
  %cusan_ptrEpoch728 = lshr i64 %cusan_ptrInt720, 54, !dbg !45
  %cusan_ptrEpochCast729 = trunc i64 %cusan_ptrEpoch728 to i8, !dbg !45
  %cusan_isEpochInvalid730 = icmp ugt i8 %cusan_ptrEpochCast729, %cusan_epochRem, !dbg !45
  %cusan_isLocali1731 = trunc i64 %cusan_isLocal725 to i1, !dbg !45
  %cusan_isEpochInvalidOrPtr732 = and i1 %cusan_isEpochInvalid730, %cusan_isLocali1731, !dbg !45
  %cusan_tagPart733 = lshr i64 %cusan_ptrInt720, %cusan_dynOff727, !dbg !45
  %cusan_tag734 = and i64 %cusan_tagPart733, 63, !dbg !45
  %cusan_alignMask735 = shl i64 8, %cusan_tag734, !dbg !45
  %cusan_alignMask736 = sub i64 %cusan_alignMask735, 1, !dbg !45
  %cusan_alignMask737 = xor i64 %cusan_alignMask736, -1, !dbg !45
  %cusan_alignedPtrInt738 = and i64 %cusan_rawPtrInt722, %cusan_alignMask737, !dbg !45
  %cusan_alignedPtr739 = inttoptr i64 %cusan_alignedPtrInt738 to ptr, !dbg !45
  %cusan_exactSize740 = load i64, ptr %cusan_alignedPtr739, align 8, !dbg !45
  %cusan_bound741 = add i64 %cusan_rawPtrInt722, 8, !dbg !45
  %cusan_sizeBound742 = add i64 %cusan_alignedPtrInt738, %cusan_exactSize740, !dbg !45
  %cusan_isInvalid743 = icmp ugt i64 %cusan_bound741, %cusan_sizeBound742, !dbg !45
  %cusan_accessOff744 = sub i64 %cusan_rawPtrInt722, %cusan_alignedPtrInt738, !dbg !45
  %cusan_isInvalidLeft745 = icmp slt i64 %cusan_accessOff744, 8, !dbg !45
  %cusan_isInvalid746 = or i1 %cusan_isInvalid743, %cusan_isInvalidLeft745, !dbg !45
  %cusan_isInvalidFinal747 = or i1 %cusan_isInvalid746, %cusan_isInvalidPtr721, !dbg !45
  %cusan_isInvalidOrEpoch748 = or i1 %cusan_isInvalidFinal747, %cusan_isEpochInvalidOrPtr732, !dbg !45
  br i1 %cusan_isInvalidOrEpoch748, label %cusan_warn749, label %mem.cont750, !dbg !45, !prof !19

mem.cont750:                                      ; preds = %cusan_warn749, %61
  %62 = load i64, ptr %cusan_rawPtr723, align 8, !dbg !45, !tbaa !27, !cusan_instrumented !14
  %63 = getelementptr inbounds %struct.knode, ptr %1, i64 %62, !dbg !46
  %cusan_origPtrInt182 = ptrtoint ptr %1 to i64, !dbg !47
  %cusan_gepPtrInt183 = ptrtoint ptr %63 to i64, !dbg !47
  %cusan_isLocalShifted184 = lshr i64 %cusan_origPtrInt182, 48, !dbg !47
  %cusan_isLocal185 = and i64 %cusan_isLocalShifted184, 1, !dbg !47
  %cusan_dynOff186 = mul i64 %cusan_isLocal185, 8, !dbg !47
  %cusan_dynOff187 = add i64 %cusan_dynOff186, 41, !dbg !47
  %cusan_tagPart188 = lshr i64 %cusan_origPtrInt182, %cusan_dynOff187, !dbg !47
  %cusan_tag189 = and i64 %cusan_tagPart188, 63, !dbg !47
  %cusan_shiftBaseSize190 = add i64 %cusan_tag189, 3, !dbg !47
  %cusan_leastBits191 = xor i64 %cusan_origPtrInt182, %cusan_gepPtrInt183, !dbg !47
  %cusan_isInvalid192 = lshr i64 %cusan_leastBits191, %cusan_shiftBaseSize190, !dbg !47
  %cusan_isInvalidCmp193 = icmp ugt i64 %cusan_isInvalid192, 0, !dbg !47
  %cusan_isInvalidZExt194 = zext i1 %cusan_isInvalidCmp193 to i64, !dbg !47
  %cusan_isInvalidShifted195 = shl i64 %cusan_isInvalidZExt194, 63, !dbg !47
  %cusan_newGEPInt196 = or i64 %cusan_gepPtrInt183, %cusan_isInvalidShifted195, !dbg !47
  %cusan_newGEP197 = inttoptr i64 %cusan_newGEPInt196 to ptr, !dbg !47
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 1032, !dbg !47
  %cusan_origPtrInt198 = ptrtoint ptr %63 to i64, !dbg !46
  %cusan_gepPtrInt199 = ptrtoint ptr %64 to i64, !dbg !46
  %cusan_isLocalShifted200 = lshr i64 %cusan_origPtrInt198, 48, !dbg !46
  %cusan_isLocal201 = and i64 %cusan_isLocalShifted200, 1, !dbg !46
  %cusan_dynOff202 = mul i64 %cusan_isLocal201, 8, !dbg !46
  %cusan_dynOff203 = add i64 %cusan_dynOff202, 41, !dbg !46
  %cusan_tagPart204 = lshr i64 %cusan_origPtrInt198, %cusan_dynOff203, !dbg !46
  %cusan_tag205 = and i64 %cusan_tagPart204, 63, !dbg !46
  %cusan_shiftBaseSize206 = add i64 %cusan_tag205, 3, !dbg !46
  %cusan_leastBits207 = xor i64 %cusan_origPtrInt198, %cusan_gepPtrInt199, !dbg !46
  %cusan_isInvalid208 = lshr i64 %cusan_leastBits207, %cusan_shiftBaseSize206, !dbg !46
  %cusan_isInvalidCmp209 = icmp ugt i64 %cusan_isInvalid208, 0, !dbg !46
  %cusan_isInvalidZExt210 = zext i1 %cusan_isInvalidCmp209 to i64, !dbg !46
  %cusan_isInvalidShifted211 = shl i64 %cusan_isInvalidZExt210, 63, !dbg !46
  %cusan_newGEPInt212 = or i64 %cusan_gepPtrInt199, %cusan_isInvalidShifted211, !dbg !46
  %cusan_newGEP213 = inttoptr i64 %cusan_newGEPInt212 to ptr, !dbg !46
  %65 = getelementptr inbounds nuw [257 x i32], ptr %64, i64 0, i64 %32, !dbg !46
  %cusan_origPtrInt214 = ptrtoint ptr %64 to i64, !dbg !46
  %cusan_gepPtrInt215 = ptrtoint ptr %65 to i64, !dbg !46
  %cusan_isLocalShifted216 = lshr i64 %cusan_origPtrInt214, 48, !dbg !46
  %cusan_isLocal217 = and i64 %cusan_isLocalShifted216, 1, !dbg !46
  %cusan_dynOff218 = mul i64 %cusan_isLocal217, 8, !dbg !46
  %cusan_dynOff219 = add i64 %cusan_dynOff218, 41, !dbg !46
  %cusan_tagPart220 = lshr i64 %cusan_origPtrInt214, %cusan_dynOff219, !dbg !46
  %cusan_tag221 = and i64 %cusan_tagPart220, 63, !dbg !46
  %cusan_shiftBaseSize222 = add i64 %cusan_tag221, 3, !dbg !46
  %cusan_leastBits223 = xor i64 %cusan_origPtrInt214, %cusan_gepPtrInt215, !dbg !46
  %cusan_isInvalid224 = lshr i64 %cusan_leastBits223, %cusan_shiftBaseSize222, !dbg !46
  %cusan_isInvalidCmp225 = icmp ugt i64 %cusan_isInvalid224, 0, !dbg !46
  %cusan_isInvalidZExt226 = zext i1 %cusan_isInvalidCmp225 to i64, !dbg !46
  %cusan_isInvalidShifted227 = shl i64 %cusan_isInvalidZExt226, 63, !dbg !46
  %cusan_newGEPInt228 = or i64 %cusan_gepPtrInt215, %cusan_isInvalidShifted227, !dbg !46
  %cusan_newGEP229 = inttoptr i64 %cusan_newGEPInt228 to ptr, !dbg !46
  %cusan_ptrInt751 = ptrtoint ptr %cusan_newGEP229 to i64, !dbg !46
  %cusan_isInvalidPtr752 = icmp uge i64 %cusan_ptrInt751, -9223372036854775808, !dbg !46
  %cusan_rawPtrInt753 = and i64 %cusan_ptrInt751, -1152640029630136321, !dbg !46
  %cusan_rawPtr754 = inttoptr i64 %cusan_rawPtrInt753 to ptr, !dbg !46
  %cusan_isLocalShifted755 = lshr i64 %cusan_ptrInt751, 48, !dbg !46
  %cusan_isLocal756 = and i64 %cusan_isLocalShifted755, 1, !dbg !46
  %cusan_dynOff757 = mul i64 %cusan_isLocal756, 8, !dbg !46
  %cusan_dynOff758 = add i64 %cusan_dynOff757, 41, !dbg !46
  %cusan_ptrEpoch759 = lshr i64 %cusan_ptrInt751, 54, !dbg !46
  %cusan_ptrEpochCast760 = trunc i64 %cusan_ptrEpoch759 to i8, !dbg !46
  %cusan_isEpochInvalid761 = icmp ugt i8 %cusan_ptrEpochCast760, %cusan_epochRem, !dbg !46
  %cusan_isLocali1762 = trunc i64 %cusan_isLocal756 to i1, !dbg !46
  %cusan_isEpochInvalidOrPtr763 = and i1 %cusan_isEpochInvalid761, %cusan_isLocali1762, !dbg !46
  %cusan_tagPart764 = lshr i64 %cusan_ptrInt751, %cusan_dynOff758, !dbg !46
  %cusan_tag765 = and i64 %cusan_tagPart764, 63, !dbg !46
  %cusan_alignMask766 = shl i64 8, %cusan_tag765, !dbg !46
  %cusan_alignMask767 = sub i64 %cusan_alignMask766, 1, !dbg !46
  %cusan_alignMask768 = xor i64 %cusan_alignMask767, -1, !dbg !46
  %cusan_alignedPtrInt769 = and i64 %cusan_rawPtrInt753, %cusan_alignMask768, !dbg !46
  %cusan_alignedPtr770 = inttoptr i64 %cusan_alignedPtrInt769 to ptr, !dbg !46
  %cusan_exactSize771 = load i64, ptr %cusan_alignedPtr770, align 8, !dbg !46
  %cusan_bound772 = add i64 %cusan_rawPtrInt753, 4, !dbg !46
  %cusan_sizeBound773 = add i64 %cusan_alignedPtrInt769, %cusan_exactSize771, !dbg !46
  %cusan_isInvalid774 = icmp ugt i64 %cusan_bound772, %cusan_sizeBound773, !dbg !46
  %cusan_accessOff775 = sub i64 %cusan_rawPtrInt753, %cusan_alignedPtrInt769, !dbg !46
  %cusan_isInvalidLeft776 = icmp slt i64 %cusan_accessOff775, 8, !dbg !46
  %cusan_isInvalid777 = or i1 %cusan_isInvalid774, %cusan_isInvalidLeft776, !dbg !46
  %cusan_isInvalidFinal778 = or i1 %cusan_isInvalid777, %cusan_isInvalidPtr752, !dbg !46
  %cusan_isInvalidOrEpoch779 = or i1 %cusan_isInvalidFinal778, %cusan_isEpochInvalidOrPtr763, !dbg !46
  br i1 %cusan_isInvalidOrEpoch779, label %cusan_warn780, label %mem.cont781, !dbg !46, !prof !19

mem.cont781:                                      ; preds = %cusan_warn780, %mem.cont750
  %66 = load i32, ptr %cusan_rawPtr754, align 4, !dbg !46, !tbaa !33, !cusan_instrumented !14
  %cusan_ptrInt782 = ptrtoint ptr %cusan_newGEP69 to i64, !dbg !48
  %cusan_isInvalidPtr783 = icmp uge i64 %cusan_ptrInt782, -9223372036854775808, !dbg !48
  %cusan_rawPtrInt784 = and i64 %cusan_ptrInt782, -1152640029630136321, !dbg !48
  %cusan_rawPtr785 = inttoptr i64 %cusan_rawPtrInt784 to ptr, !dbg !48
  %cusan_isLocalShifted786 = lshr i64 %cusan_ptrInt782, 48, !dbg !48
  %cusan_isLocal787 = and i64 %cusan_isLocalShifted786, 1, !dbg !48
  %cusan_dynOff788 = mul i64 %cusan_isLocal787, 8, !dbg !48
  %cusan_dynOff789 = add i64 %cusan_dynOff788, 41, !dbg !48
  %cusan_ptrEpoch790 = lshr i64 %cusan_ptrInt782, 54, !dbg !48
  %cusan_ptrEpochCast791 = trunc i64 %cusan_ptrEpoch790 to i8, !dbg !48
  %cusan_isEpochInvalid792 = icmp ugt i8 %cusan_ptrEpochCast791, %cusan_epochRem, !dbg !48
  %cusan_isLocali1793 = trunc i64 %cusan_isLocal787 to i1, !dbg !48
  %cusan_isEpochInvalidOrPtr794 = and i1 %cusan_isEpochInvalid792, %cusan_isLocali1793, !dbg !48
  %cusan_tagPart795 = lshr i64 %cusan_ptrInt782, %cusan_dynOff789, !dbg !48
  %cusan_tag796 = and i64 %cusan_tagPart795, 63, !dbg !48
  %cusan_alignMask797 = shl i64 8, %cusan_tag796, !dbg !48
  %cusan_alignMask798 = sub i64 %cusan_alignMask797, 1, !dbg !48
  %cusan_alignMask799 = xor i64 %cusan_alignMask798, -1, !dbg !48
  %cusan_alignedPtrInt800 = and i64 %cusan_rawPtrInt784, %cusan_alignMask799, !dbg !48
  %cusan_alignedPtr801 = inttoptr i64 %cusan_alignedPtrInt800 to ptr, !dbg !48
  %cusan_exactSize802 = load i64, ptr %cusan_alignedPtr801, align 8, !dbg !48
  %cusan_bound803 = add i64 %cusan_rawPtrInt784, 4, !dbg !48
  %cusan_sizeBound804 = add i64 %cusan_alignedPtrInt800, %cusan_exactSize802, !dbg !48
  %cusan_isInvalid805 = icmp ugt i64 %cusan_bound803, %cusan_sizeBound804, !dbg !48
  %cusan_accessOff806 = sub i64 %cusan_rawPtrInt784, %cusan_alignedPtrInt800, !dbg !48
  %cusan_isInvalidLeft807 = icmp slt i64 %cusan_accessOff806, 8, !dbg !48
  %cusan_isInvalid808 = or i1 %cusan_isInvalid805, %cusan_isInvalidLeft807, !dbg !48
  %cusan_isInvalidFinal809 = or i1 %cusan_isInvalid808, %cusan_isInvalidPtr783, !dbg !48
  %cusan_isInvalidOrEpoch810 = or i1 %cusan_isInvalidFinal809, %cusan_isEpochInvalidOrPtr794, !dbg !48
  br i1 %cusan_isInvalidOrEpoch810, label %cusan_warn811, label %mem.cont812, !dbg !48, !prof !19

mem.cont812:                                      ; preds = %cusan_warn811, %mem.cont781
  %67 = load i32, ptr %cusan_rawPtr785, align 4, !dbg !48, !tbaa !33, !cusan_instrumented !14
  %68 = icmp sgt i32 %66, %67, !dbg !49
  br i1 %68, label %80, label %69, !dbg !50

69:                                               ; preds = %mem.cont812
  %70 = getelementptr inbounds nuw [257 x i32], ptr %cusan_newGEP213, i64 0, i64 %35, !dbg !51
  %cusan_origPtrInt230 = ptrtoint ptr %cusan_newGEP213 to i64, !dbg !51
  %cusan_gepPtrInt231 = ptrtoint ptr %70 to i64, !dbg !51
  %cusan_isLocalShifted232 = lshr i64 %cusan_origPtrInt230, 48, !dbg !51
  %cusan_isLocal233 = and i64 %cusan_isLocalShifted232, 1, !dbg !51
  %cusan_dynOff234 = mul i64 %cusan_isLocal233, 8, !dbg !51
  %cusan_dynOff235 = add i64 %cusan_dynOff234, 41, !dbg !51
  %cusan_tagPart236 = lshr i64 %cusan_origPtrInt230, %cusan_dynOff235, !dbg !51
  %cusan_tag237 = and i64 %cusan_tagPart236, 63, !dbg !51
  %cusan_shiftBaseSize238 = add i64 %cusan_tag237, 3, !dbg !51
  %cusan_leastBits239 = xor i64 %cusan_origPtrInt230, %cusan_gepPtrInt231, !dbg !51
  %cusan_isInvalid240 = lshr i64 %cusan_leastBits239, %cusan_shiftBaseSize238, !dbg !51
  %cusan_isInvalidCmp241 = icmp ugt i64 %cusan_isInvalid240, 0, !dbg !51
  %cusan_isInvalidZExt242 = zext i1 %cusan_isInvalidCmp241 to i64, !dbg !51
  %cusan_isInvalidShifted243 = shl i64 %cusan_isInvalidZExt242, 63, !dbg !51
  %cusan_newGEPInt244 = or i64 %cusan_gepPtrInt231, %cusan_isInvalidShifted243, !dbg !51
  %cusan_newGEP245 = inttoptr i64 %cusan_newGEPInt244 to ptr, !dbg !51
  %cusan_ptrInt813 = ptrtoint ptr %cusan_newGEP245 to i64, !dbg !51
  %cusan_isInvalidPtr814 = icmp uge i64 %cusan_ptrInt813, -9223372036854775808, !dbg !51
  %cusan_rawPtrInt815 = and i64 %cusan_ptrInt813, -1152640029630136321, !dbg !51
  %cusan_rawPtr816 = inttoptr i64 %cusan_rawPtrInt815 to ptr, !dbg !51
  %cusan_isLocalShifted817 = lshr i64 %cusan_ptrInt813, 48, !dbg !51
  %cusan_isLocal818 = and i64 %cusan_isLocalShifted817, 1, !dbg !51
  %cusan_dynOff819 = mul i64 %cusan_isLocal818, 8, !dbg !51
  %cusan_dynOff820 = add i64 %cusan_dynOff819, 41, !dbg !51
  %cusan_ptrEpoch821 = lshr i64 %cusan_ptrInt813, 54, !dbg !51
  %cusan_ptrEpochCast822 = trunc i64 %cusan_ptrEpoch821 to i8, !dbg !51
  %cusan_isEpochInvalid823 = icmp ugt i8 %cusan_ptrEpochCast822, %cusan_epochRem, !dbg !51
  %cusan_isLocali1824 = trunc i64 %cusan_isLocal818 to i1, !dbg !51
  %cusan_isEpochInvalidOrPtr825 = and i1 %cusan_isEpochInvalid823, %cusan_isLocali1824, !dbg !51
  %cusan_tagPart826 = lshr i64 %cusan_ptrInt813, %cusan_dynOff820, !dbg !51
  %cusan_tag827 = and i64 %cusan_tagPart826, 63, !dbg !51
  %cusan_alignMask828 = shl i64 8, %cusan_tag827, !dbg !51
  %cusan_alignMask829 = sub i64 %cusan_alignMask828, 1, !dbg !51
  %cusan_alignMask830 = xor i64 %cusan_alignMask829, -1, !dbg !51
  %cusan_alignedPtrInt831 = and i64 %cusan_rawPtrInt815, %cusan_alignMask830, !dbg !51
  %cusan_alignedPtr832 = inttoptr i64 %cusan_alignedPtrInt831 to ptr, !dbg !51
  %cusan_exactSize833 = load i64, ptr %cusan_alignedPtr832, align 8, !dbg !51
  %cusan_bound834 = add i64 %cusan_rawPtrInt815, 4, !dbg !51
  %cusan_sizeBound835 = add i64 %cusan_alignedPtrInt831, %cusan_exactSize833, !dbg !51
  %cusan_isInvalid836 = icmp ugt i64 %cusan_bound834, %cusan_sizeBound835, !dbg !51
  %cusan_accessOff837 = sub i64 %cusan_rawPtrInt815, %cusan_alignedPtrInt831, !dbg !51
  %cusan_isInvalidLeft838 = icmp slt i64 %cusan_accessOff837, 8, !dbg !51
  %cusan_isInvalid839 = or i1 %cusan_isInvalid836, %cusan_isInvalidLeft838, !dbg !51
  %cusan_isInvalidFinal840 = or i1 %cusan_isInvalid839, %cusan_isInvalidPtr814, !dbg !51
  %cusan_isInvalidOrEpoch841 = or i1 %cusan_isInvalidFinal840, %cusan_isEpochInvalidOrPtr825, !dbg !51
  br i1 %cusan_isInvalidOrEpoch841, label %cusan_warn842, label %mem.cont843, !dbg !51, !prof !19

mem.cont843:                                      ; preds = %cusan_warn842, %69
  %71 = load i32, ptr %cusan_rawPtr816, align 4, !dbg !51, !tbaa !33, !cusan_instrumented !14
  %72 = icmp sgt i32 %71, %67, !dbg !52
  br i1 %72, label %73, label %80, !dbg !50

73:                                               ; preds = %mem.cont843
  %74 = getelementptr inbounds nuw i8, ptr %cusan_newGEP197, i64 4, !dbg !53
  %cusan_origPtrInt246 = ptrtoint ptr %cusan_newGEP197 to i64, !dbg !54
  %cusan_gepPtrInt247 = ptrtoint ptr %74 to i64, !dbg !54
  %cusan_isLocalShifted248 = lshr i64 %cusan_origPtrInt246, 48, !dbg !54
  %cusan_isLocal249 = and i64 %cusan_isLocalShifted248, 1, !dbg !54
  %cusan_dynOff250 = mul i64 %cusan_isLocal249, 8, !dbg !54
  %cusan_dynOff251 = add i64 %cusan_dynOff250, 41, !dbg !54
  %cusan_tagPart252 = lshr i64 %cusan_origPtrInt246, %cusan_dynOff251, !dbg !54
  %cusan_tag253 = and i64 %cusan_tagPart252, 63, !dbg !54
  %cusan_shiftBaseSize254 = add i64 %cusan_tag253, 3, !dbg !54
  %cusan_leastBits255 = xor i64 %cusan_origPtrInt246, %cusan_gepPtrInt247, !dbg !54
  %cusan_isInvalid256 = lshr i64 %cusan_leastBits255, %cusan_shiftBaseSize254, !dbg !54
  %cusan_isInvalidCmp257 = icmp ugt i64 %cusan_isInvalid256, 0, !dbg !54
  %cusan_isInvalidZExt258 = zext i1 %cusan_isInvalidCmp257 to i64, !dbg !54
  %cusan_isInvalidShifted259 = shl i64 %cusan_isInvalidZExt258, 63, !dbg !54
  %cusan_newGEPInt260 = or i64 %cusan_gepPtrInt247, %cusan_isInvalidShifted259, !dbg !54
  %cusan_newGEP261 = inttoptr i64 %cusan_newGEPInt260 to ptr, !dbg !54
  %75 = getelementptr inbounds nuw [257 x i32], ptr %cusan_newGEP261, i64 0, i64 %32, !dbg !54
  %cusan_origPtrInt262 = ptrtoint ptr %cusan_newGEP261 to i64, !dbg !54
  %cusan_gepPtrInt263 = ptrtoint ptr %75 to i64, !dbg !54
  %cusan_isLocalShifted264 = lshr i64 %cusan_origPtrInt262, 48, !dbg !54
  %cusan_isLocal265 = and i64 %cusan_isLocalShifted264, 1, !dbg !54
  %cusan_dynOff266 = mul i64 %cusan_isLocal265, 8, !dbg !54
  %cusan_dynOff267 = add i64 %cusan_dynOff266, 41, !dbg !54
  %cusan_tagPart268 = lshr i64 %cusan_origPtrInt262, %cusan_dynOff267, !dbg !54
  %cusan_tag269 = and i64 %cusan_tagPart268, 63, !dbg !54
  %cusan_shiftBaseSize270 = add i64 %cusan_tag269, 3, !dbg !54
  %cusan_leastBits271 = xor i64 %cusan_origPtrInt262, %cusan_gepPtrInt263, !dbg !54
  %cusan_isInvalid272 = lshr i64 %cusan_leastBits271, %cusan_shiftBaseSize270, !dbg !54
  %cusan_isInvalidCmp273 = icmp ugt i64 %cusan_isInvalid272, 0, !dbg !54
  %cusan_isInvalidZExt274 = zext i1 %cusan_isInvalidCmp273 to i64, !dbg !54
  %cusan_isInvalidShifted275 = shl i64 %cusan_isInvalidZExt274, 63, !dbg !54
  %cusan_newGEPInt276 = or i64 %cusan_gepPtrInt263, %cusan_isInvalidShifted275, !dbg !54
  %cusan_newGEP277 = inttoptr i64 %cusan_newGEPInt276 to ptr, !dbg !54
  %cusan_ptrInt844 = ptrtoint ptr %cusan_newGEP277 to i64, !dbg !54
  %cusan_isInvalidPtr845 = icmp uge i64 %cusan_ptrInt844, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt846 = and i64 %cusan_ptrInt844, -1152640029630136321, !dbg !54
  %cusan_rawPtr847 = inttoptr i64 %cusan_rawPtrInt846 to ptr, !dbg !54
  %cusan_isLocalShifted848 = lshr i64 %cusan_ptrInt844, 48, !dbg !54
  %cusan_isLocal849 = and i64 %cusan_isLocalShifted848, 1, !dbg !54
  %cusan_dynOff850 = mul i64 %cusan_isLocal849, 8, !dbg !54
  %cusan_dynOff851 = add i64 %cusan_dynOff850, 41, !dbg !54
  %cusan_ptrEpoch852 = lshr i64 %cusan_ptrInt844, 54, !dbg !54
  %cusan_ptrEpochCast853 = trunc i64 %cusan_ptrEpoch852 to i8, !dbg !54
  %cusan_isEpochInvalid854 = icmp ugt i8 %cusan_ptrEpochCast853, %cusan_epochRem, !dbg !54
  %cusan_isLocali1855 = trunc i64 %cusan_isLocal849 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr856 = and i1 %cusan_isEpochInvalid854, %cusan_isLocali1855, !dbg !54
  %cusan_tagPart857 = lshr i64 %cusan_ptrInt844, %cusan_dynOff851, !dbg !54
  %cusan_tag858 = and i64 %cusan_tagPart857, 63, !dbg !54
  %cusan_alignMask859 = shl i64 8, %cusan_tag858, !dbg !54
  %cusan_alignMask860 = sub i64 %cusan_alignMask859, 1, !dbg !54
  %cusan_alignMask861 = xor i64 %cusan_alignMask860, -1, !dbg !54
  %cusan_alignedPtrInt862 = and i64 %cusan_rawPtrInt846, %cusan_alignMask861, !dbg !54
  %cusan_alignedPtr863 = inttoptr i64 %cusan_alignedPtrInt862 to ptr, !dbg !54
  %cusan_exactSize864 = load i64, ptr %cusan_alignedPtr863, align 8, !dbg !54
  %cusan_bound865 = add i64 %cusan_rawPtrInt846, 4, !dbg !54
  %cusan_sizeBound866 = add i64 %cusan_alignedPtrInt862, %cusan_exactSize864, !dbg !54
  %cusan_isInvalid867 = icmp ugt i64 %cusan_bound865, %cusan_sizeBound866, !dbg !54
  %cusan_accessOff868 = sub i64 %cusan_rawPtrInt846, %cusan_alignedPtrInt862, !dbg !54
  %cusan_isInvalidLeft869 = icmp slt i64 %cusan_accessOff868, 8, !dbg !54
  %cusan_isInvalid870 = or i1 %cusan_isInvalid867, %cusan_isInvalidLeft869, !dbg !54
  %cusan_isInvalidFinal871 = or i1 %cusan_isInvalid870, %cusan_isInvalidPtr845, !dbg !54
  %cusan_isInvalidOrEpoch872 = or i1 %cusan_isInvalidFinal871, %cusan_isEpochInvalidOrPtr856, !dbg !54
  br i1 %cusan_isInvalidOrEpoch872, label %cusan_warn873, label %mem.cont874, !dbg !54, !prof !19

mem.cont874:                                      ; preds = %cusan_warn873, %73
  %76 = load i32, ptr %cusan_rawPtr847, align 4, !dbg !54, !tbaa !33, !cusan_instrumented !14
  %77 = sext i32 %76 to i64, !dbg !54
  %78 = icmp sgt i64 %2, %77, !dbg !55
  br i1 %78, label %79, label %80, !dbg !55

79:                                               ; preds = %mem.cont874
  %cusan_ptrInt875 = ptrtoint ptr %39 to i64, !dbg !56
  %cusan_isInvalidPtr876 = icmp uge i64 %cusan_ptrInt875, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt877 = and i64 %cusan_ptrInt875, -1152640029630136321, !dbg !56
  %cusan_rawPtr878 = inttoptr i64 %cusan_rawPtrInt877 to ptr, !dbg !56
  %cusan_isLocalShifted879 = lshr i64 %cusan_ptrInt875, 48, !dbg !56
  %cusan_isLocal880 = and i64 %cusan_isLocalShifted879, 1, !dbg !56
  %cusan_dynOff881 = mul i64 %cusan_isLocal880, 8, !dbg !56
  %cusan_dynOff882 = add i64 %cusan_dynOff881, 41, !dbg !56
  %cusan_ptrEpoch883 = lshr i64 %cusan_ptrInt875, 54, !dbg !56
  %cusan_ptrEpochCast884 = trunc i64 %cusan_ptrEpoch883 to i8, !dbg !56
  %cusan_isEpochInvalid885 = icmp ugt i8 %cusan_ptrEpochCast884, %cusan_epochRem, !dbg !56
  %cusan_isLocali1886 = trunc i64 %cusan_isLocal880 to i1, !dbg !56
  %cusan_isEpochInvalidOrPtr887 = and i1 %cusan_isEpochInvalid885, %cusan_isLocali1886, !dbg !56
  %cusan_tagPart888 = lshr i64 %cusan_ptrInt875, %cusan_dynOff882, !dbg !56
  %cusan_tag889 = and i64 %cusan_tagPart888, 63, !dbg !56
  %cusan_alignMask890 = shl i64 8, %cusan_tag889, !dbg !56
  %cusan_alignMask891 = sub i64 %cusan_alignMask890, 1, !dbg !56
  %cusan_alignMask892 = xor i64 %cusan_alignMask891, -1, !dbg !56
  %cusan_alignedPtrInt893 = and i64 %cusan_rawPtrInt877, %cusan_alignMask892, !dbg !56
  %cusan_alignedPtr894 = inttoptr i64 %cusan_alignedPtrInt893 to ptr, !dbg !56
  %cusan_exactSize895 = load i64, ptr %cusan_alignedPtr894, align 8, !dbg !56
  %cusan_bound896 = add i64 %cusan_rawPtrInt877, 8, !dbg !56
  %cusan_sizeBound897 = add i64 %cusan_alignedPtrInt893, %cusan_exactSize895, !dbg !56
  %cusan_isInvalid898 = icmp ugt i64 %cusan_bound896, %cusan_sizeBound897, !dbg !56
  %cusan_accessOff899 = sub i64 %cusan_rawPtrInt877, %cusan_alignedPtrInt893, !dbg !56
  %cusan_isInvalidLeft900 = icmp slt i64 %cusan_accessOff899, 8, !dbg !56
  %cusan_isInvalid901 = or i1 %cusan_isInvalid898, %cusan_isInvalidLeft900, !dbg !56
  %cusan_isInvalidFinal902 = or i1 %cusan_isInvalid901, %cusan_isInvalidPtr876, !dbg !56
  %cusan_isInvalidOrEpoch903 = or i1 %cusan_isInvalidFinal902, %cusan_isEpochInvalidOrPtr887, !dbg !56
  br i1 %cusan_isInvalidOrEpoch903, label %cusan_warn904, label %mem.cont905, !dbg !56, !prof !19

mem.cont905:                                      ; preds = %cusan_warn904, %79
  store i64 %77, ptr %cusan_rawPtr878, align 8, !dbg !56, !tbaa !27, !cusan_instrumented !14
  br label %80, !dbg !57

80:                                               ; preds = %mem.cont905, %mem.cont874, %mem.cont843, %mem.cont812
  tail call void @llvm.nvvm.barrier0(), !dbg !58
  br i1 %40, label %81, label %84, !dbg !59

81:                                               ; preds = %80
  %cusan_ptrInt906 = ptrtoint ptr %cusan_newGEP37 to i64, !dbg !60
  %cusan_isInvalidPtr907 = icmp uge i64 %cusan_ptrInt906, -9223372036854775808, !dbg !60
  %cusan_rawPtrInt908 = and i64 %cusan_ptrInt906, -1152640029630136321, !dbg !60
  %cusan_rawPtr909 = inttoptr i64 %cusan_rawPtrInt908 to ptr, !dbg !60
  %cusan_isLocalShifted910 = lshr i64 %cusan_ptrInt906, 48, !dbg !60
  %cusan_isLocal911 = and i64 %cusan_isLocalShifted910, 1, !dbg !60
  %cusan_dynOff912 = mul i64 %cusan_isLocal911, 8, !dbg !60
  %cusan_dynOff913 = add i64 %cusan_dynOff912, 41, !dbg !60
  %cusan_ptrEpoch914 = lshr i64 %cusan_ptrInt906, 54, !dbg !60
  %cusan_ptrEpochCast915 = trunc i64 %cusan_ptrEpoch914 to i8, !dbg !60
  %cusan_isEpochInvalid916 = icmp ugt i8 %cusan_ptrEpochCast915, %cusan_epochRem, !dbg !60
  %cusan_isLocali1917 = trunc i64 %cusan_isLocal911 to i1, !dbg !60
  %cusan_isEpochInvalidOrPtr918 = and i1 %cusan_isEpochInvalid916, %cusan_isLocali1917, !dbg !60
  %cusan_tagPart919 = lshr i64 %cusan_ptrInt906, %cusan_dynOff913, !dbg !60
  %cusan_tag920 = and i64 %cusan_tagPart919, 63, !dbg !60
  %cusan_alignMask921 = shl i64 8, %cusan_tag920, !dbg !60
  %cusan_alignMask922 = sub i64 %cusan_alignMask921, 1, !dbg !60
  %cusan_alignMask923 = xor i64 %cusan_alignMask922, -1, !dbg !60
  %cusan_alignedPtrInt924 = and i64 %cusan_rawPtrInt908, %cusan_alignMask923, !dbg !60
  %cusan_alignedPtr925 = inttoptr i64 %cusan_alignedPtrInt924 to ptr, !dbg !60
  %cusan_exactSize926 = load i64, ptr %cusan_alignedPtr925, align 8, !dbg !60
  %cusan_bound927 = add i64 %cusan_rawPtrInt908, 8, !dbg !60
  %cusan_sizeBound928 = add i64 %cusan_alignedPtrInt924, %cusan_exactSize926, !dbg !60
  %cusan_isInvalid929 = icmp ugt i64 %cusan_bound927, %cusan_sizeBound928, !dbg !60
  %cusan_accessOff930 = sub i64 %cusan_rawPtrInt908, %cusan_alignedPtrInt924, !dbg !60
  %cusan_isInvalidLeft931 = icmp slt i64 %cusan_accessOff930, 8, !dbg !60
  %cusan_isInvalid932 = or i1 %cusan_isInvalid929, %cusan_isInvalidLeft931, !dbg !60
  %cusan_isInvalidFinal933 = or i1 %cusan_isInvalid932, %cusan_isInvalidPtr907, !dbg !60
  %cusan_isInvalidOrEpoch934 = or i1 %cusan_isInvalidFinal933, %cusan_isEpochInvalidOrPtr918, !dbg !60
  br i1 %cusan_isInvalidOrEpoch934, label %cusan_warn935, label %mem.cont936, !dbg !60, !prof !19

mem.cont936:                                      ; preds = %cusan_warn935, %81
  %82 = load i64, ptr %cusan_rawPtr909, align 8, !dbg !60, !tbaa !27, !cusan_instrumented !14
  %cusan_ptrInt937 = ptrtoint ptr %cusan_newGEP to i64, !dbg !61
  %cusan_isInvalidPtr938 = icmp uge i64 %cusan_ptrInt937, -9223372036854775808, !dbg !61
  %cusan_rawPtrInt939 = and i64 %cusan_ptrInt937, -1152640029630136321, !dbg !61
  %cusan_rawPtr940 = inttoptr i64 %cusan_rawPtrInt939 to ptr, !dbg !61
  %cusan_isLocalShifted941 = lshr i64 %cusan_ptrInt937, 48, !dbg !61
  %cusan_isLocal942 = and i64 %cusan_isLocalShifted941, 1, !dbg !61
  %cusan_dynOff943 = mul i64 %cusan_isLocal942, 8, !dbg !61
  %cusan_dynOff944 = add i64 %cusan_dynOff943, 41, !dbg !61
  %cusan_ptrEpoch945 = lshr i64 %cusan_ptrInt937, 54, !dbg !61
  %cusan_ptrEpochCast946 = trunc i64 %cusan_ptrEpoch945 to i8, !dbg !61
  %cusan_isEpochInvalid947 = icmp ugt i8 %cusan_ptrEpochCast946, %cusan_epochRem, !dbg !61
  %cusan_isLocali1948 = trunc i64 %cusan_isLocal942 to i1, !dbg !61
  %cusan_isEpochInvalidOrPtr949 = and i1 %cusan_isEpochInvalid947, %cusan_isLocali1948, !dbg !61
  %cusan_tagPart950 = lshr i64 %cusan_ptrInt937, %cusan_dynOff944, !dbg !61
  %cusan_tag951 = and i64 %cusan_tagPart950, 63, !dbg !61
  %cusan_alignMask952 = shl i64 8, %cusan_tag951, !dbg !61
  %cusan_alignMask953 = sub i64 %cusan_alignMask952, 1, !dbg !61
  %cusan_alignMask954 = xor i64 %cusan_alignMask953, -1, !dbg !61
  %cusan_alignedPtrInt955 = and i64 %cusan_rawPtrInt939, %cusan_alignMask954, !dbg !61
  %cusan_alignedPtr956 = inttoptr i64 %cusan_alignedPtrInt955 to ptr, !dbg !61
  %cusan_exactSize957 = load i64, ptr %cusan_alignedPtr956, align 8, !dbg !61
  %cusan_bound958 = add i64 %cusan_rawPtrInt939, 8, !dbg !61
  %cusan_sizeBound959 = add i64 %cusan_alignedPtrInt955, %cusan_exactSize957, !dbg !61
  %cusan_isInvalid960 = icmp ugt i64 %cusan_bound958, %cusan_sizeBound959, !dbg !61
  %cusan_accessOff961 = sub i64 %cusan_rawPtrInt939, %cusan_alignedPtrInt955, !dbg !61
  %cusan_isInvalidLeft962 = icmp slt i64 %cusan_accessOff961, 8, !dbg !61
  %cusan_isInvalid963 = or i1 %cusan_isInvalid960, %cusan_isInvalidLeft962, !dbg !61
  %cusan_isInvalidFinal964 = or i1 %cusan_isInvalid963, %cusan_isInvalidPtr938, !dbg !61
  %cusan_isInvalidOrEpoch965 = or i1 %cusan_isInvalidFinal964, %cusan_isEpochInvalidOrPtr949, !dbg !61
  br i1 %cusan_isInvalidOrEpoch965, label %cusan_warn966, label %mem.cont967, !dbg !61, !prof !19

mem.cont967:                                      ; preds = %cusan_warn966, %mem.cont936
  store i64 %82, ptr %cusan_rawPtr940, align 8, !dbg !61, !tbaa !27, !cusan_instrumented !14
  %cusan_ptrInt968 = ptrtoint ptr %cusan_newGEP85 to i64, !dbg !62
  %cusan_isInvalidPtr969 = icmp uge i64 %cusan_ptrInt968, -9223372036854775808, !dbg !62
  %cusan_rawPtrInt970 = and i64 %cusan_ptrInt968, -1152640029630136321, !dbg !62
  %cusan_rawPtr971 = inttoptr i64 %cusan_rawPtrInt970 to ptr, !dbg !62
  %cusan_isLocalShifted972 = lshr i64 %cusan_ptrInt968, 48, !dbg !62
  %cusan_isLocal973 = and i64 %cusan_isLocalShifted972, 1, !dbg !62
  %cusan_dynOff974 = mul i64 %cusan_isLocal973, 8, !dbg !62
  %cusan_dynOff975 = add i64 %cusan_dynOff974, 41, !dbg !62
  %cusan_ptrEpoch976 = lshr i64 %cusan_ptrInt968, 54, !dbg !62
  %cusan_ptrEpochCast977 = trunc i64 %cusan_ptrEpoch976 to i8, !dbg !62
  %cusan_isEpochInvalid978 = icmp ugt i8 %cusan_ptrEpochCast977, %cusan_epochRem, !dbg !62
  %cusan_isLocali1979 = trunc i64 %cusan_isLocal973 to i1, !dbg !62
  %cusan_isEpochInvalidOrPtr980 = and i1 %cusan_isEpochInvalid978, %cusan_isLocali1979, !dbg !62
  %cusan_tagPart981 = lshr i64 %cusan_ptrInt968, %cusan_dynOff975, !dbg !62
  %cusan_tag982 = and i64 %cusan_tagPart981, 63, !dbg !62
  %cusan_alignMask983 = shl i64 8, %cusan_tag982, !dbg !62
  %cusan_alignMask984 = sub i64 %cusan_alignMask983, 1, !dbg !62
  %cusan_alignMask985 = xor i64 %cusan_alignMask984, -1, !dbg !62
  %cusan_alignedPtrInt986 = and i64 %cusan_rawPtrInt970, %cusan_alignMask985, !dbg !62
  %cusan_alignedPtr987 = inttoptr i64 %cusan_alignedPtrInt986 to ptr, !dbg !62
  %cusan_exactSize988 = load i64, ptr %cusan_alignedPtr987, align 8, !dbg !62
  %cusan_bound989 = add i64 %cusan_rawPtrInt970, 8, !dbg !62
  %cusan_sizeBound990 = add i64 %cusan_alignedPtrInt986, %cusan_exactSize988, !dbg !62
  %cusan_isInvalid991 = icmp ugt i64 %cusan_bound989, %cusan_sizeBound990, !dbg !62
  %cusan_accessOff992 = sub i64 %cusan_rawPtrInt970, %cusan_alignedPtrInt986, !dbg !62
  %cusan_isInvalidLeft993 = icmp slt i64 %cusan_accessOff992, 8, !dbg !62
  %cusan_isInvalid994 = or i1 %cusan_isInvalid991, %cusan_isInvalidLeft993, !dbg !62
  %cusan_isInvalidFinal995 = or i1 %cusan_isInvalid994, %cusan_isInvalidPtr969, !dbg !62
  %cusan_isInvalidOrEpoch996 = or i1 %cusan_isInvalidFinal995, %cusan_isEpochInvalidOrPtr980, !dbg !62
  br i1 %cusan_isInvalidOrEpoch996, label %cusan_warn997, label %mem.cont998, !dbg !62, !prof !19

mem.cont998:                                      ; preds = %cusan_warn997, %mem.cont967
  %83 = load i64, ptr %cusan_rawPtr971, align 8, !dbg !62, !tbaa !27, !cusan_instrumented !14
  %cusan_ptrInt999 = ptrtoint ptr %cusan_newGEP53 to i64, !dbg !63
  %cusan_isInvalidPtr1000 = icmp uge i64 %cusan_ptrInt999, -9223372036854775808, !dbg !63
  %cusan_rawPtrInt1001 = and i64 %cusan_ptrInt999, -1152640029630136321, !dbg !63
  %cusan_rawPtr1002 = inttoptr i64 %cusan_rawPtrInt1001 to ptr, !dbg !63
  %cusan_isLocalShifted1003 = lshr i64 %cusan_ptrInt999, 48, !dbg !63
  %cusan_isLocal1004 = and i64 %cusan_isLocalShifted1003, 1, !dbg !63
  %cusan_dynOff1005 = mul i64 %cusan_isLocal1004, 8, !dbg !63
  %cusan_dynOff1006 = add i64 %cusan_dynOff1005, 41, !dbg !63
  %cusan_ptrEpoch1007 = lshr i64 %cusan_ptrInt999, 54, !dbg !63
  %cusan_ptrEpochCast1008 = trunc i64 %cusan_ptrEpoch1007 to i8, !dbg !63
  %cusan_isEpochInvalid1009 = icmp ugt i8 %cusan_ptrEpochCast1008, %cusan_epochRem, !dbg !63
  %cusan_isLocali11010 = trunc i64 %cusan_isLocal1004 to i1, !dbg !63
  %cusan_isEpochInvalidOrPtr1011 = and i1 %cusan_isEpochInvalid1009, %cusan_isLocali11010, !dbg !63
  %cusan_tagPart1012 = lshr i64 %cusan_ptrInt999, %cusan_dynOff1006, !dbg !63
  %cusan_tag1013 = and i64 %cusan_tagPart1012, 63, !dbg !63
  %cusan_alignMask1014 = shl i64 8, %cusan_tag1013, !dbg !63
  %cusan_alignMask1015 = sub i64 %cusan_alignMask1014, 1, !dbg !63
  %cusan_alignMask1016 = xor i64 %cusan_alignMask1015, -1, !dbg !63
  %cusan_alignedPtrInt1017 = and i64 %cusan_rawPtrInt1001, %cusan_alignMask1016, !dbg !63
  %cusan_alignedPtr1018 = inttoptr i64 %cusan_alignedPtrInt1017 to ptr, !dbg !63
  %cusan_exactSize1019 = load i64, ptr %cusan_alignedPtr1018, align 8, !dbg !63
  %cusan_bound1020 = add i64 %cusan_rawPtrInt1001, 8, !dbg !63
  %cusan_sizeBound1021 = add i64 %cusan_alignedPtrInt1017, %cusan_exactSize1019, !dbg !63
  %cusan_isInvalid1022 = icmp ugt i64 %cusan_bound1020, %cusan_sizeBound1021, !dbg !63
  %cusan_accessOff1023 = sub i64 %cusan_rawPtrInt1001, %cusan_alignedPtrInt1017, !dbg !63
  %cusan_isInvalidLeft1024 = icmp slt i64 %cusan_accessOff1023, 8, !dbg !63
  %cusan_isInvalid1025 = or i1 %cusan_isInvalid1022, %cusan_isInvalidLeft1024, !dbg !63
  %cusan_isInvalidFinal1026 = or i1 %cusan_isInvalid1025, %cusan_isInvalidPtr1000, !dbg !63
  %cusan_isInvalidOrEpoch1027 = or i1 %cusan_isInvalidFinal1026, %cusan_isEpochInvalidOrPtr1011, !dbg !63
  br i1 %cusan_isInvalidOrEpoch1027, label %cusan_warn1028, label %mem.cont1029, !dbg !63, !prof !19

mem.cont1029:                                     ; preds = %cusan_warn1028, %mem.cont998
  store i64 %83, ptr %cusan_rawPtr1002, align 8, !dbg !63, !tbaa !27, !cusan_instrumented !14
  br label %84, !dbg !64

84:                                               ; preds = %mem.cont1029, %80
  tail call void @llvm.nvvm.barrier0(), !dbg !65
  %85 = add nuw nsw i32 %42, 1, !dbg !66
  %86 = zext nneg i32 %85 to i64, !dbg !67
  %87 = icmp samesign ugt i64 %0, %86, !dbg !23
  br i1 %87, label %41, label %.loopexit.loopexit, !dbg !24, !llvm.loop !68

.loopexit.loopexit:                               ; preds = %84
  br label %.loopexit, !dbg !71

.loopexit:                                        ; preds = %.loopexit.loopexit, %28
  %88 = phi i64 [ %29, %28 ], [ %32, %.loopexit.loopexit ], !dbg !25
  %89 = getelementptr inbounds nuw i64, ptr %3, i64 %27, !dbg !71
  %cusan_origPtrInt278 = ptrtoint ptr %3 to i64, !dbg !71
  %cusan_gepPtrInt279 = ptrtoint ptr %89 to i64, !dbg !71
  %cusan_isLocalShifted280 = lshr i64 %cusan_origPtrInt278, 48, !dbg !71
  %cusan_isLocal281 = and i64 %cusan_isLocalShifted280, 1, !dbg !71
  %cusan_dynOff282 = mul i64 %cusan_isLocal281, 8, !dbg !71
  %cusan_dynOff283 = add i64 %cusan_dynOff282, 41, !dbg !71
  %cusan_tagPart284 = lshr i64 %cusan_origPtrInt278, %cusan_dynOff283, !dbg !71
  %cusan_tag285 = and i64 %cusan_tagPart284, 63, !dbg !71
  %cusan_shiftBaseSize286 = add i64 %cusan_tag285, 3, !dbg !71
  %cusan_leastBits287 = xor i64 %cusan_origPtrInt278, %cusan_gepPtrInt279, !dbg !71
  %cusan_isInvalid288 = lshr i64 %cusan_leastBits287, %cusan_shiftBaseSize286, !dbg !71
  %cusan_isInvalidCmp289 = icmp ugt i64 %cusan_isInvalid288, 0, !dbg !71
  %cusan_isInvalidZExt290 = zext i1 %cusan_isInvalidCmp289 to i64, !dbg !71
  %cusan_isInvalidShifted291 = shl i64 %cusan_isInvalidZExt290, 63, !dbg !71
  %cusan_newGEPInt292 = or i64 %cusan_gepPtrInt279, %cusan_isInvalidShifted291, !dbg !71
  %cusan_newGEP293 = inttoptr i64 %cusan_newGEPInt292 to ptr, !dbg !71
  %cusan_ptrInt1030 = ptrtoint ptr %cusan_newGEP293 to i64, !dbg !71
  %cusan_isInvalidPtr1031 = icmp uge i64 %cusan_ptrInt1030, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt1032 = and i64 %cusan_ptrInt1030, -1152640029630136321, !dbg !71
  %cusan_rawPtr1033 = inttoptr i64 %cusan_rawPtrInt1032 to ptr, !dbg !71
  %cusan_isLocalShifted1034 = lshr i64 %cusan_ptrInt1030, 48, !dbg !71
  %cusan_isLocal1035 = and i64 %cusan_isLocalShifted1034, 1, !dbg !71
  %cusan_dynOff1036 = mul i64 %cusan_isLocal1035, 8, !dbg !71
  %cusan_dynOff1037 = add i64 %cusan_dynOff1036, 41, !dbg !71
  %cusan_ptrEpoch1038 = lshr i64 %cusan_ptrInt1030, 54, !dbg !71
  %cusan_ptrEpochCast1039 = trunc i64 %cusan_ptrEpoch1038 to i8, !dbg !71
  %cusan_isEpochInvalid1040 = icmp ugt i8 %cusan_ptrEpochCast1039, %cusan_epochRem, !dbg !71
  %cusan_isLocali11041 = trunc i64 %cusan_isLocal1035 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr1042 = and i1 %cusan_isEpochInvalid1040, %cusan_isLocali11041, !dbg !71
  %cusan_tagPart1043 = lshr i64 %cusan_ptrInt1030, %cusan_dynOff1037, !dbg !71
  %cusan_tag1044 = and i64 %cusan_tagPart1043, 63, !dbg !71
  %cusan_alignMask1045 = shl i64 8, %cusan_tag1044, !dbg !71
  %cusan_alignMask1046 = sub i64 %cusan_alignMask1045, 1, !dbg !71
  %cusan_alignMask1047 = xor i64 %cusan_alignMask1046, -1, !dbg !71
  %cusan_alignedPtrInt1048 = and i64 %cusan_rawPtrInt1032, %cusan_alignMask1047, !dbg !71
  %cusan_alignedPtr1049 = inttoptr i64 %cusan_alignedPtrInt1048 to ptr, !dbg !71
  %cusan_exactSize1050 = load i64, ptr %cusan_alignedPtr1049, align 8, !dbg !71
  %cusan_bound1051 = add i64 %cusan_rawPtrInt1032, 8, !dbg !71
  %cusan_sizeBound1052 = add i64 %cusan_alignedPtrInt1048, %cusan_exactSize1050, !dbg !71
  %cusan_isInvalid1053 = icmp ugt i64 %cusan_bound1051, %cusan_sizeBound1052, !dbg !71
  %cusan_accessOff1054 = sub i64 %cusan_rawPtrInt1032, %cusan_alignedPtrInt1048, !dbg !71
  %cusan_isInvalidLeft1055 = icmp slt i64 %cusan_accessOff1054, 8, !dbg !71
  %cusan_isInvalid1056 = or i1 %cusan_isInvalid1053, %cusan_isInvalidLeft1055, !dbg !71
  %cusan_isInvalidFinal1057 = or i1 %cusan_isInvalid1056, %cusan_isInvalidPtr1031, !dbg !71
  %cusan_isInvalidOrEpoch1058 = or i1 %cusan_isInvalidFinal1057, %cusan_isEpochInvalidOrPtr1042, !dbg !71
  br i1 %cusan_isInvalidOrEpoch1058, label %cusan_warn1059, label %mem.cont1060, !dbg !71, !prof !19

mem.cont1060:                                     ; preds = %cusan_warn1059, %.loopexit
  %90 = load i64, ptr %cusan_rawPtr1033, align 8, !dbg !71, !tbaa !27, !cusan_instrumented !14
  %91 = getelementptr inbounds %struct.knode, ptr %1, i64 %90, !dbg !25
  %cusan_origPtrInt294 = ptrtoint ptr %1 to i64, !dbg !72
  %cusan_gepPtrInt295 = ptrtoint ptr %91 to i64, !dbg !72
  %cusan_isLocalShifted296 = lshr i64 %cusan_origPtrInt294, 48, !dbg !72
  %cusan_isLocal297 = and i64 %cusan_isLocalShifted296, 1, !dbg !72
  %cusan_dynOff298 = mul i64 %cusan_isLocal297, 8, !dbg !72
  %cusan_dynOff299 = add i64 %cusan_dynOff298, 41, !dbg !72
  %cusan_tagPart300 = lshr i64 %cusan_origPtrInt294, %cusan_dynOff299, !dbg !72
  %cusan_tag301 = and i64 %cusan_tagPart300, 63, !dbg !72
  %cusan_shiftBaseSize302 = add i64 %cusan_tag301, 3, !dbg !72
  %cusan_leastBits303 = xor i64 %cusan_origPtrInt294, %cusan_gepPtrInt295, !dbg !72
  %cusan_isInvalid304 = lshr i64 %cusan_leastBits303, %cusan_shiftBaseSize302, !dbg !72
  %cusan_isInvalidCmp305 = icmp ugt i64 %cusan_isInvalid304, 0, !dbg !72
  %cusan_isInvalidZExt306 = zext i1 %cusan_isInvalidCmp305 to i64, !dbg !72
  %cusan_isInvalidShifted307 = shl i64 %cusan_isInvalidZExt306, 63, !dbg !72
  %cusan_newGEPInt308 = or i64 %cusan_gepPtrInt295, %cusan_isInvalidShifted307, !dbg !72
  %cusan_newGEP309 = inttoptr i64 %cusan_newGEPInt308 to ptr, !dbg !72
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 1032, !dbg !72
  %cusan_origPtrInt310 = ptrtoint ptr %91 to i64, !dbg !25
  %cusan_gepPtrInt311 = ptrtoint ptr %92 to i64, !dbg !25
  %cusan_isLocalShifted312 = lshr i64 %cusan_origPtrInt310, 48, !dbg !25
  %cusan_isLocal313 = and i64 %cusan_isLocalShifted312, 1, !dbg !25
  %cusan_dynOff314 = mul i64 %cusan_isLocal313, 8, !dbg !25
  %cusan_dynOff315 = add i64 %cusan_dynOff314, 41, !dbg !25
  %cusan_tagPart316 = lshr i64 %cusan_origPtrInt310, %cusan_dynOff315, !dbg !25
  %cusan_tag317 = and i64 %cusan_tagPart316, 63, !dbg !25
  %cusan_shiftBaseSize318 = add i64 %cusan_tag317, 3, !dbg !25
  %cusan_leastBits319 = xor i64 %cusan_origPtrInt310, %cusan_gepPtrInt311, !dbg !25
  %cusan_isInvalid320 = lshr i64 %cusan_leastBits319, %cusan_shiftBaseSize318, !dbg !25
  %cusan_isInvalidCmp321 = icmp ugt i64 %cusan_isInvalid320, 0, !dbg !25
  %cusan_isInvalidZExt322 = zext i1 %cusan_isInvalidCmp321 to i64, !dbg !25
  %cusan_isInvalidShifted323 = shl i64 %cusan_isInvalidZExt322, 63, !dbg !25
  %cusan_newGEPInt324 = or i64 %cusan_gepPtrInt311, %cusan_isInvalidShifted323, !dbg !25
  %cusan_newGEP325 = inttoptr i64 %cusan_newGEPInt324 to ptr, !dbg !25
  %93 = getelementptr inbounds nuw [257 x i32], ptr %cusan_newGEP325, i64 0, i64 %88, !dbg !25
  %cusan_origPtrInt326 = ptrtoint ptr %cusan_newGEP325 to i64, !dbg !25
  %cusan_gepPtrInt327 = ptrtoint ptr %93 to i64, !dbg !25
  %cusan_isLocalShifted328 = lshr i64 %cusan_origPtrInt326, 48, !dbg !25
  %cusan_isLocal329 = and i64 %cusan_isLocalShifted328, 1, !dbg !25
  %cusan_dynOff330 = mul i64 %cusan_isLocal329, 8, !dbg !25
  %cusan_dynOff331 = add i64 %cusan_dynOff330, 41, !dbg !25
  %cusan_tagPart332 = lshr i64 %cusan_origPtrInt326, %cusan_dynOff331, !dbg !25
  %cusan_tag333 = and i64 %cusan_tagPart332, 63, !dbg !25
  %cusan_shiftBaseSize334 = add i64 %cusan_tag333, 3, !dbg !25
  %cusan_leastBits335 = xor i64 %cusan_origPtrInt326, %cusan_gepPtrInt327, !dbg !25
  %cusan_isInvalid336 = lshr i64 %cusan_leastBits335, %cusan_shiftBaseSize334, !dbg !25
  %cusan_isInvalidCmp337 = icmp ugt i64 %cusan_isInvalid336, 0, !dbg !25
  %cusan_isInvalidZExt338 = zext i1 %cusan_isInvalidCmp337 to i64, !dbg !25
  %cusan_isInvalidShifted339 = shl i64 %cusan_isInvalidZExt338, 63, !dbg !25
  %cusan_newGEPInt340 = or i64 %cusan_gepPtrInt327, %cusan_isInvalidShifted339, !dbg !25
  %cusan_newGEP341 = inttoptr i64 %cusan_newGEPInt340 to ptr, !dbg !25
  %cusan_ptrInt1061 = ptrtoint ptr %cusan_newGEP341 to i64, !dbg !25
  %cusan_isInvalidPtr1062 = icmp uge i64 %cusan_ptrInt1061, -9223372036854775808, !dbg !25
  %cusan_rawPtrInt1063 = and i64 %cusan_ptrInt1061, -1152640029630136321, !dbg !25
  %cusan_rawPtr1064 = inttoptr i64 %cusan_rawPtrInt1063 to ptr, !dbg !25
  %cusan_isLocalShifted1065 = lshr i64 %cusan_ptrInt1061, 48, !dbg !25
  %cusan_isLocal1066 = and i64 %cusan_isLocalShifted1065, 1, !dbg !25
  %cusan_dynOff1067 = mul i64 %cusan_isLocal1066, 8, !dbg !25
  %cusan_dynOff1068 = add i64 %cusan_dynOff1067, 41, !dbg !25
  %cusan_ptrEpoch1069 = lshr i64 %cusan_ptrInt1061, 54, !dbg !25
  %cusan_ptrEpochCast1070 = trunc i64 %cusan_ptrEpoch1069 to i8, !dbg !25
  %cusan_isEpochInvalid1071 = icmp ugt i8 %cusan_ptrEpochCast1070, %cusan_epochRem, !dbg !25
  %cusan_isLocali11072 = trunc i64 %cusan_isLocal1066 to i1, !dbg !25
  %cusan_isEpochInvalidOrPtr1073 = and i1 %cusan_isEpochInvalid1071, %cusan_isLocali11072, !dbg !25
  %cusan_tagPart1074 = lshr i64 %cusan_ptrInt1061, %cusan_dynOff1068, !dbg !25
  %cusan_tag1075 = and i64 %cusan_tagPart1074, 63, !dbg !25
  %cusan_alignMask1076 = shl i64 8, %cusan_tag1075, !dbg !25
  %cusan_alignMask1077 = sub i64 %cusan_alignMask1076, 1, !dbg !25
  %cusan_alignMask1078 = xor i64 %cusan_alignMask1077, -1, !dbg !25
  %cusan_alignedPtrInt1079 = and i64 %cusan_rawPtrInt1063, %cusan_alignMask1078, !dbg !25
  %cusan_alignedPtr1080 = inttoptr i64 %cusan_alignedPtrInt1079 to ptr, !dbg !25
  %cusan_exactSize1081 = load i64, ptr %cusan_alignedPtr1080, align 8, !dbg !25
  %cusan_bound1082 = add i64 %cusan_rawPtrInt1063, 4, !dbg !25
  %cusan_sizeBound1083 = add i64 %cusan_alignedPtrInt1079, %cusan_exactSize1081, !dbg !25
  %cusan_isInvalid1084 = icmp ugt i64 %cusan_bound1082, %cusan_sizeBound1083, !dbg !25
  %cusan_accessOff1085 = sub i64 %cusan_rawPtrInt1063, %cusan_alignedPtrInt1079, !dbg !25
  %cusan_isInvalidLeft1086 = icmp slt i64 %cusan_accessOff1085, 8, !dbg !25
  %cusan_isInvalid1087 = or i1 %cusan_isInvalid1084, %cusan_isInvalidLeft1086, !dbg !25
  %cusan_isInvalidFinal1088 = or i1 %cusan_isInvalid1087, %cusan_isInvalidPtr1062, !dbg !25
  %cusan_isInvalidOrEpoch1089 = or i1 %cusan_isInvalidFinal1088, %cusan_isEpochInvalidOrPtr1073, !dbg !25
  br i1 %cusan_isInvalidOrEpoch1089, label %cusan_warn1090, label %mem.cont1091, !dbg !25, !prof !19

mem.cont1091:                                     ; preds = %cusan_warn1090, %mem.cont1060
  %94 = load i32, ptr %cusan_rawPtr1064, align 4, !dbg !25, !tbaa !33, !cusan_instrumented !14
  %95 = getelementptr inbounds nuw i32, ptr %7, i64 %27, !dbg !73
  %cusan_origPtrInt342 = ptrtoint ptr %7 to i64, !dbg !73
  %cusan_gepPtrInt343 = ptrtoint ptr %95 to i64, !dbg !73
  %cusan_isLocalShifted344 = lshr i64 %cusan_origPtrInt342, 48, !dbg !73
  %cusan_isLocal345 = and i64 %cusan_isLocalShifted344, 1, !dbg !73
  %cusan_dynOff346 = mul i64 %cusan_isLocal345, 8, !dbg !73
  %cusan_dynOff347 = add i64 %cusan_dynOff346, 41, !dbg !73
  %cusan_tagPart348 = lshr i64 %cusan_origPtrInt342, %cusan_dynOff347, !dbg !73
  %cusan_tag349 = and i64 %cusan_tagPart348, 63, !dbg !73
  %cusan_shiftBaseSize350 = add i64 %cusan_tag349, 3, !dbg !73
  %cusan_leastBits351 = xor i64 %cusan_origPtrInt342, %cusan_gepPtrInt343, !dbg !73
  %cusan_isInvalid352 = lshr i64 %cusan_leastBits351, %cusan_shiftBaseSize350, !dbg !73
  %cusan_isInvalidCmp353 = icmp ugt i64 %cusan_isInvalid352, 0, !dbg !73
  %cusan_isInvalidZExt354 = zext i1 %cusan_isInvalidCmp353 to i64, !dbg !73
  %cusan_isInvalidShifted355 = shl i64 %cusan_isInvalidZExt354, 63, !dbg !73
  %cusan_newGEPInt356 = or i64 %cusan_gepPtrInt343, %cusan_isInvalidShifted355, !dbg !73
  %cusan_newGEP357 = inttoptr i64 %cusan_newGEPInt356 to ptr, !dbg !73
  %cusan_ptrInt1092 = ptrtoint ptr %cusan_newGEP357 to i64, !dbg !73
  %cusan_isInvalidPtr1093 = icmp uge i64 %cusan_ptrInt1092, -9223372036854775808, !dbg !73
  %cusan_rawPtrInt1094 = and i64 %cusan_ptrInt1092, -1152640029630136321, !dbg !73
  %cusan_rawPtr1095 = inttoptr i64 %cusan_rawPtrInt1094 to ptr, !dbg !73
  %cusan_isLocalShifted1096 = lshr i64 %cusan_ptrInt1092, 48, !dbg !73
  %cusan_isLocal1097 = and i64 %cusan_isLocalShifted1096, 1, !dbg !73
  %cusan_dynOff1098 = mul i64 %cusan_isLocal1097, 8, !dbg !73
  %cusan_dynOff1099 = add i64 %cusan_dynOff1098, 41, !dbg !73
  %cusan_ptrEpoch1100 = lshr i64 %cusan_ptrInt1092, 54, !dbg !73
  %cusan_ptrEpochCast1101 = trunc i64 %cusan_ptrEpoch1100 to i8, !dbg !73
  %cusan_isEpochInvalid1102 = icmp ugt i8 %cusan_ptrEpochCast1101, %cusan_epochRem, !dbg !73
  %cusan_isLocali11103 = trunc i64 %cusan_isLocal1097 to i1, !dbg !73
  %cusan_isEpochInvalidOrPtr1104 = and i1 %cusan_isEpochInvalid1102, %cusan_isLocali11103, !dbg !73
  %cusan_tagPart1105 = lshr i64 %cusan_ptrInt1092, %cusan_dynOff1099, !dbg !73
  %cusan_tag1106 = and i64 %cusan_tagPart1105, 63, !dbg !73
  %cusan_alignMask1107 = shl i64 8, %cusan_tag1106, !dbg !73
  %cusan_alignMask1108 = sub i64 %cusan_alignMask1107, 1, !dbg !73
  %cusan_alignMask1109 = xor i64 %cusan_alignMask1108, -1, !dbg !73
  %cusan_alignedPtrInt1110 = and i64 %cusan_rawPtrInt1094, %cusan_alignMask1109, !dbg !73
  %cusan_alignedPtr1111 = inttoptr i64 %cusan_alignedPtrInt1110 to ptr, !dbg !73
  %cusan_exactSize1112 = load i64, ptr %cusan_alignedPtr1111, align 8, !dbg !73
  %cusan_bound1113 = add i64 %cusan_rawPtrInt1094, 4, !dbg !73
  %cusan_sizeBound1114 = add i64 %cusan_alignedPtrInt1110, %cusan_exactSize1112, !dbg !73
  %cusan_isInvalid1115 = icmp ugt i64 %cusan_bound1113, %cusan_sizeBound1114, !dbg !73
  %cusan_accessOff1116 = sub i64 %cusan_rawPtrInt1094, %cusan_alignedPtrInt1110, !dbg !73
  %cusan_isInvalidLeft1117 = icmp slt i64 %cusan_accessOff1116, 8, !dbg !73
  %cusan_isInvalid1118 = or i1 %cusan_isInvalid1115, %cusan_isInvalidLeft1117, !dbg !73
  %cusan_isInvalidFinal1119 = or i1 %cusan_isInvalid1118, %cusan_isInvalidPtr1093, !dbg !73
  %cusan_isInvalidOrEpoch1120 = or i1 %cusan_isInvalidFinal1119, %cusan_isEpochInvalidOrPtr1104, !dbg !73
  br i1 %cusan_isInvalidOrEpoch1120, label %cusan_warn1121, label %mem.cont1122, !dbg !73, !prof !19

mem.cont1122:                                     ; preds = %cusan_warn1121, %mem.cont1091
  %96 = load i32, ptr %cusan_rawPtr1095, align 4, !dbg !73, !tbaa !33, !cusan_instrumented !14
  %97 = icmp eq i32 %94, %96, !dbg !74
  br i1 %97, label %98, label %103, !dbg !74

98:                                               ; preds = %mem.cont1122
  %99 = getelementptr inbounds nuw i32, ptr %9, i64 %27
  %cusan_origPtrInt358 = ptrtoint ptr %9 to i64
  %cusan_gepPtrInt359 = ptrtoint ptr %99 to i64
  %cusan_isLocalShifted360 = lshr i64 %cusan_origPtrInt358, 48
  %cusan_isLocal361 = and i64 %cusan_isLocalShifted360, 1
  %cusan_dynOff362 = mul i64 %cusan_isLocal361, 8
  %cusan_dynOff363 = add i64 %cusan_dynOff362, 41
  %cusan_tagPart364 = lshr i64 %cusan_origPtrInt358, %cusan_dynOff363
  %cusan_tag365 = and i64 %cusan_tagPart364, 63
  %cusan_shiftBaseSize366 = add i64 %cusan_tag365, 3
  %cusan_leastBits367 = xor i64 %cusan_origPtrInt358, %cusan_gepPtrInt359
  %cusan_isInvalid368 = lshr i64 %cusan_leastBits367, %cusan_shiftBaseSize366
  %cusan_isInvalidCmp369 = icmp ugt i64 %cusan_isInvalid368, 0
  %cusan_isInvalidZExt370 = zext i1 %cusan_isInvalidCmp369 to i64
  %cusan_isInvalidShifted371 = shl i64 %cusan_isInvalidZExt370, 63
  %cusan_newGEPInt372 = or i64 %cusan_gepPtrInt359, %cusan_isInvalidShifted371
  %cusan_newGEP373 = inttoptr i64 %cusan_newGEPInt372 to ptr
  %100 = getelementptr inbounds nuw i8, ptr %cusan_newGEP309, i64 4
  %cusan_origPtrInt374 = ptrtoint ptr %cusan_newGEP309 to i64
  %cusan_gepPtrInt375 = ptrtoint ptr %100 to i64
  %cusan_isLocalShifted376 = lshr i64 %cusan_origPtrInt374, 48
  %cusan_isLocal377 = and i64 %cusan_isLocalShifted376, 1
  %cusan_dynOff378 = mul i64 %cusan_isLocal377, 8
  %cusan_dynOff379 = add i64 %cusan_dynOff378, 41
  %cusan_tagPart380 = lshr i64 %cusan_origPtrInt374, %cusan_dynOff379
  %cusan_tag381 = and i64 %cusan_tagPart380, 63
  %cusan_shiftBaseSize382 = add i64 %cusan_tag381, 3
  %cusan_leastBits383 = xor i64 %cusan_origPtrInt374, %cusan_gepPtrInt375
  %cusan_isInvalid384 = lshr i64 %cusan_leastBits383, %cusan_shiftBaseSize382
  %cusan_isInvalidCmp385 = icmp ugt i64 %cusan_isInvalid384, 0
  %cusan_isInvalidZExt386 = zext i1 %cusan_isInvalidCmp385 to i64
  %cusan_isInvalidShifted387 = shl i64 %cusan_isInvalidZExt386, 63
  %cusan_newGEPInt388 = or i64 %cusan_gepPtrInt375, %cusan_isInvalidShifted387
  %cusan_newGEP389 = inttoptr i64 %cusan_newGEPInt388 to ptr
  %101 = getelementptr inbounds nuw [257 x i32], ptr %cusan_newGEP389, i64 0, i64 %88
  %cusan_origPtrInt390 = ptrtoint ptr %cusan_newGEP389 to i64, !dbg !75
  %cusan_gepPtrInt391 = ptrtoint ptr %101 to i64, !dbg !75
  %cusan_isLocalShifted392 = lshr i64 %cusan_origPtrInt390, 48, !dbg !75
  %cusan_isLocal393 = and i64 %cusan_isLocalShifted392, 1, !dbg !75
  %cusan_dynOff394 = mul i64 %cusan_isLocal393, 8, !dbg !75
  %cusan_dynOff395 = add i64 %cusan_dynOff394, 41, !dbg !75
  %cusan_tagPart396 = lshr i64 %cusan_origPtrInt390, %cusan_dynOff395, !dbg !75
  %cusan_tag397 = and i64 %cusan_tagPart396, 63, !dbg !75
  %cusan_shiftBaseSize398 = add i64 %cusan_tag397, 3, !dbg !75
  %cusan_leastBits399 = xor i64 %cusan_origPtrInt390, %cusan_gepPtrInt391, !dbg !75
  %cusan_isInvalid400 = lshr i64 %cusan_leastBits399, %cusan_shiftBaseSize398, !dbg !75
  %cusan_isInvalidCmp401 = icmp ugt i64 %cusan_isInvalid400, 0, !dbg !75
  %cusan_isInvalidZExt402 = zext i1 %cusan_isInvalidCmp401 to i64, !dbg !75
  %cusan_isInvalidShifted403 = shl i64 %cusan_isInvalidZExt402, 63, !dbg !75
  %cusan_newGEPInt404 = or i64 %cusan_gepPtrInt391, %cusan_isInvalidShifted403, !dbg !75
  %cusan_newGEP405 = inttoptr i64 %cusan_newGEPInt404 to ptr, !dbg !75
  %cusan_ptrInt1123 = ptrtoint ptr %cusan_newGEP405 to i64, !dbg !75
  %cusan_isInvalidPtr1124 = icmp uge i64 %cusan_ptrInt1123, -9223372036854775808, !dbg !75
  %cusan_rawPtrInt1125 = and i64 %cusan_ptrInt1123, -1152640029630136321, !dbg !75
  %cusan_rawPtr1126 = inttoptr i64 %cusan_rawPtrInt1125 to ptr, !dbg !75
  %cusan_isLocalShifted1127 = lshr i64 %cusan_ptrInt1123, 48, !dbg !75
  %cusan_isLocal1128 = and i64 %cusan_isLocalShifted1127, 1, !dbg !75
  %cusan_dynOff1129 = mul i64 %cusan_isLocal1128, 8, !dbg !75
  %cusan_dynOff1130 = add i64 %cusan_dynOff1129, 41, !dbg !75
  %cusan_ptrEpoch1131 = lshr i64 %cusan_ptrInt1123, 54, !dbg !75
  %cusan_ptrEpochCast1132 = trunc i64 %cusan_ptrEpoch1131 to i8, !dbg !75
  %cusan_isEpochInvalid1133 = icmp ugt i8 %cusan_ptrEpochCast1132, %cusan_epochRem, !dbg !75
  %cusan_isLocali11134 = trunc i64 %cusan_isLocal1128 to i1, !dbg !75
  %cusan_isEpochInvalidOrPtr1135 = and i1 %cusan_isEpochInvalid1133, %cusan_isLocali11134, !dbg !75
  %cusan_tagPart1136 = lshr i64 %cusan_ptrInt1123, %cusan_dynOff1130, !dbg !75
  %cusan_tag1137 = and i64 %cusan_tagPart1136, 63, !dbg !75
  %cusan_alignMask1138 = shl i64 8, %cusan_tag1137, !dbg !75
  %cusan_alignMask1139 = sub i64 %cusan_alignMask1138, 1, !dbg !75
  %cusan_alignMask1140 = xor i64 %cusan_alignMask1139, -1, !dbg !75
  %cusan_alignedPtrInt1141 = and i64 %cusan_rawPtrInt1125, %cusan_alignMask1140, !dbg !75
  %cusan_alignedPtr1142 = inttoptr i64 %cusan_alignedPtrInt1141 to ptr, !dbg !75
  %cusan_exactSize1143 = load i64, ptr %cusan_alignedPtr1142, align 8, !dbg !75
  %cusan_bound1144 = add i64 %cusan_rawPtrInt1125, 4, !dbg !75
  %cusan_sizeBound1145 = add i64 %cusan_alignedPtrInt1141, %cusan_exactSize1143, !dbg !75
  %cusan_isInvalid1146 = icmp ugt i64 %cusan_bound1144, %cusan_sizeBound1145, !dbg !75
  %cusan_accessOff1147 = sub i64 %cusan_rawPtrInt1125, %cusan_alignedPtrInt1141, !dbg !75
  %cusan_isInvalidLeft1148 = icmp slt i64 %cusan_accessOff1147, 8, !dbg !75
  %cusan_isInvalid1149 = or i1 %cusan_isInvalid1146, %cusan_isInvalidLeft1148, !dbg !75
  %cusan_isInvalidFinal1150 = or i1 %cusan_isInvalid1149, %cusan_isInvalidPtr1124, !dbg !75
  %cusan_isInvalidOrEpoch1151 = or i1 %cusan_isInvalidFinal1150, %cusan_isEpochInvalidOrPtr1135, !dbg !75
  br i1 %cusan_isInvalidOrEpoch1151, label %cusan_warn1152, label %mem.cont1153, !dbg !75, !prof !19

mem.cont1153:                                     ; preds = %cusan_warn1152, %98
  %102 = load i32, ptr %cusan_rawPtr1126, align 4, !dbg !75, !tbaa !33, !cusan_instrumented !14
  %cusan_ptrInt1154 = ptrtoint ptr %cusan_newGEP373 to i64, !dbg !76
  %cusan_isInvalidPtr1155 = icmp uge i64 %cusan_ptrInt1154, -9223372036854775808, !dbg !76
  %cusan_rawPtrInt1156 = and i64 %cusan_ptrInt1154, -1152640029630136321, !dbg !76
  %cusan_rawPtr1157 = inttoptr i64 %cusan_rawPtrInt1156 to ptr, !dbg !76
  %cusan_isLocalShifted1158 = lshr i64 %cusan_ptrInt1154, 48, !dbg !76
  %cusan_isLocal1159 = and i64 %cusan_isLocalShifted1158, 1, !dbg !76
  %cusan_dynOff1160 = mul i64 %cusan_isLocal1159, 8, !dbg !76
  %cusan_dynOff1161 = add i64 %cusan_dynOff1160, 41, !dbg !76
  %cusan_ptrEpoch1162 = lshr i64 %cusan_ptrInt1154, 54, !dbg !76
  %cusan_ptrEpochCast1163 = trunc i64 %cusan_ptrEpoch1162 to i8, !dbg !76
  %cusan_isEpochInvalid1164 = icmp ugt i8 %cusan_ptrEpochCast1163, %cusan_epochRem, !dbg !76
  %cusan_isLocali11165 = trunc i64 %cusan_isLocal1159 to i1, !dbg !76
  %cusan_isEpochInvalidOrPtr1166 = and i1 %cusan_isEpochInvalid1164, %cusan_isLocali11165, !dbg !76
  %cusan_tagPart1167 = lshr i64 %cusan_ptrInt1154, %cusan_dynOff1161, !dbg !76
  %cusan_tag1168 = and i64 %cusan_tagPart1167, 63, !dbg !76
  %cusan_alignMask1169 = shl i64 8, %cusan_tag1168, !dbg !76
  %cusan_alignMask1170 = sub i64 %cusan_alignMask1169, 1, !dbg !76
  %cusan_alignMask1171 = xor i64 %cusan_alignMask1170, -1, !dbg !76
  %cusan_alignedPtrInt1172 = and i64 %cusan_rawPtrInt1156, %cusan_alignMask1171, !dbg !76
  %cusan_alignedPtr1173 = inttoptr i64 %cusan_alignedPtrInt1172 to ptr, !dbg !76
  %cusan_exactSize1174 = load i64, ptr %cusan_alignedPtr1173, align 8, !dbg !76
  %cusan_bound1175 = add i64 %cusan_rawPtrInt1156, 4, !dbg !76
  %cusan_sizeBound1176 = add i64 %cusan_alignedPtrInt1172, %cusan_exactSize1174, !dbg !76
  %cusan_isInvalid1177 = icmp ugt i64 %cusan_bound1175, %cusan_sizeBound1176, !dbg !76
  %cusan_accessOff1178 = sub i64 %cusan_rawPtrInt1156, %cusan_alignedPtrInt1172, !dbg !76
  %cusan_isInvalidLeft1179 = icmp slt i64 %cusan_accessOff1178, 8, !dbg !76
  %cusan_isInvalid1180 = or i1 %cusan_isInvalid1177, %cusan_isInvalidLeft1179, !dbg !76
  %cusan_isInvalidFinal1181 = or i1 %cusan_isInvalid1180, %cusan_isInvalidPtr1155, !dbg !76
  %cusan_isInvalidOrEpoch1182 = or i1 %cusan_isInvalidFinal1181, %cusan_isEpochInvalidOrPtr1166, !dbg !76
  br i1 %cusan_isInvalidOrEpoch1182, label %cusan_warn1183, label %mem.cont1184, !dbg !76, !prof !19

mem.cont1184:                                     ; preds = %cusan_warn1183, %mem.cont1153
  store i32 %102, ptr %cusan_rawPtr1157, align 4, !dbg !76, !tbaa !33, !cusan_instrumented !14
  br label %103, !dbg !77

103:                                              ; preds = %mem.cont1184, %mem.cont1122
  tail call void @llvm.nvvm.barrier0(), !dbg !78
  %104 = getelementptr inbounds nuw i64, ptr %5, i64 %27, !dbg !79
  %cusan_origPtrInt406 = ptrtoint ptr %5 to i64, !dbg !79
  %cusan_gepPtrInt407 = ptrtoint ptr %104 to i64, !dbg !79
  %cusan_isLocalShifted408 = lshr i64 %cusan_origPtrInt406, 48, !dbg !79
  %cusan_isLocal409 = and i64 %cusan_isLocalShifted408, 1, !dbg !79
  %cusan_dynOff410 = mul i64 %cusan_isLocal409, 8, !dbg !79
  %cusan_dynOff411 = add i64 %cusan_dynOff410, 41, !dbg !79
  %cusan_tagPart412 = lshr i64 %cusan_origPtrInt406, %cusan_dynOff411, !dbg !79
  %cusan_tag413 = and i64 %cusan_tagPart412, 63, !dbg !79
  %cusan_shiftBaseSize414 = add i64 %cusan_tag413, 3, !dbg !79
  %cusan_leastBits415 = xor i64 %cusan_origPtrInt406, %cusan_gepPtrInt407, !dbg !79
  %cusan_isInvalid416 = lshr i64 %cusan_leastBits415, %cusan_shiftBaseSize414, !dbg !79
  %cusan_isInvalidCmp417 = icmp ugt i64 %cusan_isInvalid416, 0, !dbg !79
  %cusan_isInvalidZExt418 = zext i1 %cusan_isInvalidCmp417 to i64, !dbg !79
  %cusan_isInvalidShifted419 = shl i64 %cusan_isInvalidZExt418, 63, !dbg !79
  %cusan_newGEPInt420 = or i64 %cusan_gepPtrInt407, %cusan_isInvalidShifted419, !dbg !79
  %cusan_newGEP421 = inttoptr i64 %cusan_newGEPInt420 to ptr, !dbg !79
  %cusan_ptrInt1185 = ptrtoint ptr %cusan_newGEP421 to i64, !dbg !79
  %cusan_isInvalidPtr1186 = icmp uge i64 %cusan_ptrInt1185, -9223372036854775808, !dbg !79
  %cusan_rawPtrInt1187 = and i64 %cusan_ptrInt1185, -1152640029630136321, !dbg !79
  %cusan_rawPtr1188 = inttoptr i64 %cusan_rawPtrInt1187 to ptr, !dbg !79
  %cusan_isLocalShifted1189 = lshr i64 %cusan_ptrInt1185, 48, !dbg !79
  %cusan_isLocal1190 = and i64 %cusan_isLocalShifted1189, 1, !dbg !79
  %cusan_dynOff1191 = mul i64 %cusan_isLocal1190, 8, !dbg !79
  %cusan_dynOff1192 = add i64 %cusan_dynOff1191, 41, !dbg !79
  %cusan_ptrEpoch1193 = lshr i64 %cusan_ptrInt1185, 54, !dbg !79
  %cusan_ptrEpochCast1194 = trunc i64 %cusan_ptrEpoch1193 to i8, !dbg !79
  %cusan_isEpochInvalid1195 = icmp ugt i8 %cusan_ptrEpochCast1194, %cusan_epochRem, !dbg !79
  %cusan_isLocali11196 = trunc i64 %cusan_isLocal1190 to i1, !dbg !79
  %cusan_isEpochInvalidOrPtr1197 = and i1 %cusan_isEpochInvalid1195, %cusan_isLocali11196, !dbg !79
  %cusan_tagPart1198 = lshr i64 %cusan_ptrInt1185, %cusan_dynOff1192, !dbg !79
  %cusan_tag1199 = and i64 %cusan_tagPart1198, 63, !dbg !79
  %cusan_alignMask1200 = shl i64 8, %cusan_tag1199, !dbg !79
  %cusan_alignMask1201 = sub i64 %cusan_alignMask1200, 1, !dbg !79
  %cusan_alignMask1202 = xor i64 %cusan_alignMask1201, -1, !dbg !79
  %cusan_alignedPtrInt1203 = and i64 %cusan_rawPtrInt1187, %cusan_alignMask1202, !dbg !79
  %cusan_alignedPtr1204 = inttoptr i64 %cusan_alignedPtrInt1203 to ptr, !dbg !79
  %cusan_exactSize1205 = load i64, ptr %cusan_alignedPtr1204, align 8, !dbg !79
  %cusan_bound1206 = add i64 %cusan_rawPtrInt1187, 8, !dbg !79
  %cusan_sizeBound1207 = add i64 %cusan_alignedPtrInt1203, %cusan_exactSize1205, !dbg !79
  %cusan_isInvalid1208 = icmp ugt i64 %cusan_bound1206, %cusan_sizeBound1207, !dbg !79
  %cusan_accessOff1209 = sub i64 %cusan_rawPtrInt1187, %cusan_alignedPtrInt1203, !dbg !79
  %cusan_isInvalidLeft1210 = icmp slt i64 %cusan_accessOff1209, 8, !dbg !79
  %cusan_isInvalid1211 = or i1 %cusan_isInvalid1208, %cusan_isInvalidLeft1210, !dbg !79
  %cusan_isInvalidFinal1212 = or i1 %cusan_isInvalid1211, %cusan_isInvalidPtr1186, !dbg !79
  %cusan_isInvalidOrEpoch1213 = or i1 %cusan_isInvalidFinal1212, %cusan_isEpochInvalidOrPtr1197, !dbg !79
  br i1 %cusan_isInvalidOrEpoch1213, label %cusan_warn1214, label %mem.cont1215, !dbg !79, !prof !19

mem.cont1215:                                     ; preds = %cusan_warn1214, %103
  %105 = load i64, ptr %cusan_rawPtr1188, align 8, !dbg !79, !tbaa !27, !cusan_instrumented !14
  %106 = getelementptr inbounds %struct.knode, ptr %1, i64 %105, !dbg !80
  %cusan_origPtrInt422 = ptrtoint ptr %1 to i64, !dbg !81
  %cusan_gepPtrInt423 = ptrtoint ptr %106 to i64, !dbg !81
  %cusan_isLocalShifted424 = lshr i64 %cusan_origPtrInt422, 48, !dbg !81
  %cusan_isLocal425 = and i64 %cusan_isLocalShifted424, 1, !dbg !81
  %cusan_dynOff426 = mul i64 %cusan_isLocal425, 8, !dbg !81
  %cusan_dynOff427 = add i64 %cusan_dynOff426, 41, !dbg !81
  %cusan_tagPart428 = lshr i64 %cusan_origPtrInt422, %cusan_dynOff427, !dbg !81
  %cusan_tag429 = and i64 %cusan_tagPart428, 63, !dbg !81
  %cusan_shiftBaseSize430 = add i64 %cusan_tag429, 3, !dbg !81
  %cusan_leastBits431 = xor i64 %cusan_origPtrInt422, %cusan_gepPtrInt423, !dbg !81
  %cusan_isInvalid432 = lshr i64 %cusan_leastBits431, %cusan_shiftBaseSize430, !dbg !81
  %cusan_isInvalidCmp433 = icmp ugt i64 %cusan_isInvalid432, 0, !dbg !81
  %cusan_isInvalidZExt434 = zext i1 %cusan_isInvalidCmp433 to i64, !dbg !81
  %cusan_isInvalidShifted435 = shl i64 %cusan_isInvalidZExt434, 63, !dbg !81
  %cusan_newGEPInt436 = or i64 %cusan_gepPtrInt423, %cusan_isInvalidShifted435, !dbg !81
  %cusan_newGEP437 = inttoptr i64 %cusan_newGEPInt436 to ptr, !dbg !81
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 1032, !dbg !81
  %cusan_origPtrInt438 = ptrtoint ptr %106 to i64, !dbg !80
  %cusan_gepPtrInt439 = ptrtoint ptr %107 to i64, !dbg !80
  %cusan_isLocalShifted440 = lshr i64 %cusan_origPtrInt438, 48, !dbg !80
  %cusan_isLocal441 = and i64 %cusan_isLocalShifted440, 1, !dbg !80
  %cusan_dynOff442 = mul i64 %cusan_isLocal441, 8, !dbg !80
  %cusan_dynOff443 = add i64 %cusan_dynOff442, 41, !dbg !80
  %cusan_tagPart444 = lshr i64 %cusan_origPtrInt438, %cusan_dynOff443, !dbg !80
  %cusan_tag445 = and i64 %cusan_tagPart444, 63, !dbg !80
  %cusan_shiftBaseSize446 = add i64 %cusan_tag445, 3, !dbg !80
  %cusan_leastBits447 = xor i64 %cusan_origPtrInt438, %cusan_gepPtrInt439, !dbg !80
  %cusan_isInvalid448 = lshr i64 %cusan_leastBits447, %cusan_shiftBaseSize446, !dbg !80
  %cusan_isInvalidCmp449 = icmp ugt i64 %cusan_isInvalid448, 0, !dbg !80
  %cusan_isInvalidZExt450 = zext i1 %cusan_isInvalidCmp449 to i64, !dbg !80
  %cusan_isInvalidShifted451 = shl i64 %cusan_isInvalidZExt450, 63, !dbg !80
  %cusan_newGEPInt452 = or i64 %cusan_gepPtrInt439, %cusan_isInvalidShifted451, !dbg !80
  %cusan_newGEP453 = inttoptr i64 %cusan_newGEPInt452 to ptr, !dbg !80
  %108 = getelementptr inbounds nuw [257 x i32], ptr %cusan_newGEP453, i64 0, i64 %88, !dbg !80
  %cusan_origPtrInt454 = ptrtoint ptr %cusan_newGEP453 to i64, !dbg !80
  %cusan_gepPtrInt455 = ptrtoint ptr %108 to i64, !dbg !80
  %cusan_isLocalShifted456 = lshr i64 %cusan_origPtrInt454, 48, !dbg !80
  %cusan_isLocal457 = and i64 %cusan_isLocalShifted456, 1, !dbg !80
  %cusan_dynOff458 = mul i64 %cusan_isLocal457, 8, !dbg !80
  %cusan_dynOff459 = add i64 %cusan_dynOff458, 41, !dbg !80
  %cusan_tagPart460 = lshr i64 %cusan_origPtrInt454, %cusan_dynOff459, !dbg !80
  %cusan_tag461 = and i64 %cusan_tagPart460, 63, !dbg !80
  %cusan_shiftBaseSize462 = add i64 %cusan_tag461, 3, !dbg !80
  %cusan_leastBits463 = xor i64 %cusan_origPtrInt454, %cusan_gepPtrInt455, !dbg !80
  %cusan_isInvalid464 = lshr i64 %cusan_leastBits463, %cusan_shiftBaseSize462, !dbg !80
  %cusan_isInvalidCmp465 = icmp ugt i64 %cusan_isInvalid464, 0, !dbg !80
  %cusan_isInvalidZExt466 = zext i1 %cusan_isInvalidCmp465 to i64, !dbg !80
  %cusan_isInvalidShifted467 = shl i64 %cusan_isInvalidZExt466, 63, !dbg !80
  %cusan_newGEPInt468 = or i64 %cusan_gepPtrInt455, %cusan_isInvalidShifted467, !dbg !80
  %cusan_newGEP469 = inttoptr i64 %cusan_newGEPInt468 to ptr, !dbg !80
  %cusan_ptrInt1216 = ptrtoint ptr %cusan_newGEP469 to i64, !dbg !80
  %cusan_isInvalidPtr1217 = icmp uge i64 %cusan_ptrInt1216, -9223372036854775808, !dbg !80
  %cusan_rawPtrInt1218 = and i64 %cusan_ptrInt1216, -1152640029630136321, !dbg !80
  %cusan_rawPtr1219 = inttoptr i64 %cusan_rawPtrInt1218 to ptr, !dbg !80
  %cusan_isLocalShifted1220 = lshr i64 %cusan_ptrInt1216, 48, !dbg !80
  %cusan_isLocal1221 = and i64 %cusan_isLocalShifted1220, 1, !dbg !80
  %cusan_dynOff1222 = mul i64 %cusan_isLocal1221, 8, !dbg !80
  %cusan_dynOff1223 = add i64 %cusan_dynOff1222, 41, !dbg !80
  %cusan_ptrEpoch1224 = lshr i64 %cusan_ptrInt1216, 54, !dbg !80
  %cusan_ptrEpochCast1225 = trunc i64 %cusan_ptrEpoch1224 to i8, !dbg !80
  %cusan_isEpochInvalid1226 = icmp ugt i8 %cusan_ptrEpochCast1225, %cusan_epochRem, !dbg !80
  %cusan_isLocali11227 = trunc i64 %cusan_isLocal1221 to i1, !dbg !80
  %cusan_isEpochInvalidOrPtr1228 = and i1 %cusan_isEpochInvalid1226, %cusan_isLocali11227, !dbg !80
  %cusan_tagPart1229 = lshr i64 %cusan_ptrInt1216, %cusan_dynOff1223, !dbg !80
  %cusan_tag1230 = and i64 %cusan_tagPart1229, 63, !dbg !80
  %cusan_alignMask1231 = shl i64 8, %cusan_tag1230, !dbg !80
  %cusan_alignMask1232 = sub i64 %cusan_alignMask1231, 1, !dbg !80
  %cusan_alignMask1233 = xor i64 %cusan_alignMask1232, -1, !dbg !80
  %cusan_alignedPtrInt1234 = and i64 %cusan_rawPtrInt1218, %cusan_alignMask1233, !dbg !80
  %cusan_alignedPtr1235 = inttoptr i64 %cusan_alignedPtrInt1234 to ptr, !dbg !80
  %cusan_exactSize1236 = load i64, ptr %cusan_alignedPtr1235, align 8, !dbg !80
  %cusan_bound1237 = add i64 %cusan_rawPtrInt1218, 4, !dbg !80
  %cusan_sizeBound1238 = add i64 %cusan_alignedPtrInt1234, %cusan_exactSize1236, !dbg !80
  %cusan_isInvalid1239 = icmp ugt i64 %cusan_bound1237, %cusan_sizeBound1238, !dbg !80
  %cusan_accessOff1240 = sub i64 %cusan_rawPtrInt1218, %cusan_alignedPtrInt1234, !dbg !80
  %cusan_isInvalidLeft1241 = icmp slt i64 %cusan_accessOff1240, 8, !dbg !80
  %cusan_isInvalid1242 = or i1 %cusan_isInvalid1239, %cusan_isInvalidLeft1241, !dbg !80
  %cusan_isInvalidFinal1243 = or i1 %cusan_isInvalid1242, %cusan_isInvalidPtr1217, !dbg !80
  %cusan_isInvalidOrEpoch1244 = or i1 %cusan_isInvalidFinal1243, %cusan_isEpochInvalidOrPtr1228, !dbg !80
  br i1 %cusan_isInvalidOrEpoch1244, label %cusan_warn1245, label %mem.cont1246, !dbg !80, !prof !19

mem.cont1246:                                     ; preds = %cusan_warn1245, %mem.cont1215
  %109 = load i32, ptr %cusan_rawPtr1219, align 4, !dbg !80, !tbaa !33, !cusan_instrumented !14
  %110 = getelementptr inbounds nuw i32, ptr %8, i64 %27, !dbg !82
  %cusan_origPtrInt470 = ptrtoint ptr %8 to i64, !dbg !82
  %cusan_gepPtrInt471 = ptrtoint ptr %110 to i64, !dbg !82
  %cusan_isLocalShifted472 = lshr i64 %cusan_origPtrInt470, 48, !dbg !82
  %cusan_isLocal473 = and i64 %cusan_isLocalShifted472, 1, !dbg !82
  %cusan_dynOff474 = mul i64 %cusan_isLocal473, 8, !dbg !82
  %cusan_dynOff475 = add i64 %cusan_dynOff474, 41, !dbg !82
  %cusan_tagPart476 = lshr i64 %cusan_origPtrInt470, %cusan_dynOff475, !dbg !82
  %cusan_tag477 = and i64 %cusan_tagPart476, 63, !dbg !82
  %cusan_shiftBaseSize478 = add i64 %cusan_tag477, 3, !dbg !82
  %cusan_leastBits479 = xor i64 %cusan_origPtrInt470, %cusan_gepPtrInt471, !dbg !82
  %cusan_isInvalid480 = lshr i64 %cusan_leastBits479, %cusan_shiftBaseSize478, !dbg !82
  %cusan_isInvalidCmp481 = icmp ugt i64 %cusan_isInvalid480, 0, !dbg !82
  %cusan_isInvalidZExt482 = zext i1 %cusan_isInvalidCmp481 to i64, !dbg !82
  %cusan_isInvalidShifted483 = shl i64 %cusan_isInvalidZExt482, 63, !dbg !82
  %cusan_newGEPInt484 = or i64 %cusan_gepPtrInt471, %cusan_isInvalidShifted483, !dbg !82
  %cusan_newGEP485 = inttoptr i64 %cusan_newGEPInt484 to ptr, !dbg !82
  %cusan_ptrInt1247 = ptrtoint ptr %cusan_newGEP485 to i64, !dbg !82
  %cusan_isInvalidPtr1248 = icmp uge i64 %cusan_ptrInt1247, -9223372036854775808, !dbg !82
  %cusan_rawPtrInt1249 = and i64 %cusan_ptrInt1247, -1152640029630136321, !dbg !82
  %cusan_rawPtr1250 = inttoptr i64 %cusan_rawPtrInt1249 to ptr, !dbg !82
  %cusan_isLocalShifted1251 = lshr i64 %cusan_ptrInt1247, 48, !dbg !82
  %cusan_isLocal1252 = and i64 %cusan_isLocalShifted1251, 1, !dbg !82
  %cusan_dynOff1253 = mul i64 %cusan_isLocal1252, 8, !dbg !82
  %cusan_dynOff1254 = add i64 %cusan_dynOff1253, 41, !dbg !82
  %cusan_ptrEpoch1255 = lshr i64 %cusan_ptrInt1247, 54, !dbg !82
  %cusan_ptrEpochCast1256 = trunc i64 %cusan_ptrEpoch1255 to i8, !dbg !82
  %cusan_isEpochInvalid1257 = icmp ugt i8 %cusan_ptrEpochCast1256, %cusan_epochRem, !dbg !82
  %cusan_isLocali11258 = trunc i64 %cusan_isLocal1252 to i1, !dbg !82
  %cusan_isEpochInvalidOrPtr1259 = and i1 %cusan_isEpochInvalid1257, %cusan_isLocali11258, !dbg !82
  %cusan_tagPart1260 = lshr i64 %cusan_ptrInt1247, %cusan_dynOff1254, !dbg !82
  %cusan_tag1261 = and i64 %cusan_tagPart1260, 63, !dbg !82
  %cusan_alignMask1262 = shl i64 8, %cusan_tag1261, !dbg !82
  %cusan_alignMask1263 = sub i64 %cusan_alignMask1262, 1, !dbg !82
  %cusan_alignMask1264 = xor i64 %cusan_alignMask1263, -1, !dbg !82
  %cusan_alignedPtrInt1265 = and i64 %cusan_rawPtrInt1249, %cusan_alignMask1264, !dbg !82
  %cusan_alignedPtr1266 = inttoptr i64 %cusan_alignedPtrInt1265 to ptr, !dbg !82
  %cusan_exactSize1267 = load i64, ptr %cusan_alignedPtr1266, align 8, !dbg !82
  %cusan_bound1268 = add i64 %cusan_rawPtrInt1249, 4, !dbg !82
  %cusan_sizeBound1269 = add i64 %cusan_alignedPtrInt1265, %cusan_exactSize1267, !dbg !82
  %cusan_isInvalid1270 = icmp ugt i64 %cusan_bound1268, %cusan_sizeBound1269, !dbg !82
  %cusan_accessOff1271 = sub i64 %cusan_rawPtrInt1249, %cusan_alignedPtrInt1265, !dbg !82
  %cusan_isInvalidLeft1272 = icmp slt i64 %cusan_accessOff1271, 8, !dbg !82
  %cusan_isInvalid1273 = or i1 %cusan_isInvalid1270, %cusan_isInvalidLeft1272, !dbg !82
  %cusan_isInvalidFinal1274 = or i1 %cusan_isInvalid1273, %cusan_isInvalidPtr1248, !dbg !82
  %cusan_isInvalidOrEpoch1275 = or i1 %cusan_isInvalidFinal1274, %cusan_isEpochInvalidOrPtr1259, !dbg !82
  br i1 %cusan_isInvalidOrEpoch1275, label %cusan_warn1276, label %mem.cont1277, !dbg !82, !prof !19

mem.cont1277:                                     ; preds = %cusan_warn1276, %mem.cont1246
  %111 = load i32, ptr %cusan_rawPtr1250, align 4, !dbg !82, !tbaa !33, !cusan_instrumented !14
  %112 = icmp eq i32 %109, %111, !dbg !83
  br i1 %112, label %113, label %122, !dbg !83

113:                                              ; preds = %mem.cont1277
  %114 = getelementptr inbounds nuw i8, ptr %cusan_newGEP437, i64 4, !dbg !84
  %cusan_origPtrInt486 = ptrtoint ptr %cusan_newGEP437 to i64, !dbg !85
  %cusan_gepPtrInt487 = ptrtoint ptr %114 to i64, !dbg !85
  %cusan_isLocalShifted488 = lshr i64 %cusan_origPtrInt486, 48, !dbg !85
  %cusan_isLocal489 = and i64 %cusan_isLocalShifted488, 1, !dbg !85
  %cusan_dynOff490 = mul i64 %cusan_isLocal489, 8, !dbg !85
  %cusan_dynOff491 = add i64 %cusan_dynOff490, 41, !dbg !85
  %cusan_tagPart492 = lshr i64 %cusan_origPtrInt486, %cusan_dynOff491, !dbg !85
  %cusan_tag493 = and i64 %cusan_tagPart492, 63, !dbg !85
  %cusan_shiftBaseSize494 = add i64 %cusan_tag493, 3, !dbg !85
  %cusan_leastBits495 = xor i64 %cusan_origPtrInt486, %cusan_gepPtrInt487, !dbg !85
  %cusan_isInvalid496 = lshr i64 %cusan_leastBits495, %cusan_shiftBaseSize494, !dbg !85
  %cusan_isInvalidCmp497 = icmp ugt i64 %cusan_isInvalid496, 0, !dbg !85
  %cusan_isInvalidZExt498 = zext i1 %cusan_isInvalidCmp497 to i64, !dbg !85
  %cusan_isInvalidShifted499 = shl i64 %cusan_isInvalidZExt498, 63, !dbg !85
  %cusan_newGEPInt500 = or i64 %cusan_gepPtrInt487, %cusan_isInvalidShifted499, !dbg !85
  %cusan_newGEP501 = inttoptr i64 %cusan_newGEPInt500 to ptr, !dbg !85
  %115 = getelementptr inbounds nuw [257 x i32], ptr %cusan_newGEP501, i64 0, i64 %88, !dbg !85
  %cusan_origPtrInt502 = ptrtoint ptr %cusan_newGEP501 to i64, !dbg !85
  %cusan_gepPtrInt503 = ptrtoint ptr %115 to i64, !dbg !85
  %cusan_isLocalShifted504 = lshr i64 %cusan_origPtrInt502, 48, !dbg !85
  %cusan_isLocal505 = and i64 %cusan_isLocalShifted504, 1, !dbg !85
  %cusan_dynOff506 = mul i64 %cusan_isLocal505, 8, !dbg !85
  %cusan_dynOff507 = add i64 %cusan_dynOff506, 41, !dbg !85
  %cusan_tagPart508 = lshr i64 %cusan_origPtrInt502, %cusan_dynOff507, !dbg !85
  %cusan_tag509 = and i64 %cusan_tagPart508, 63, !dbg !85
  %cusan_shiftBaseSize510 = add i64 %cusan_tag509, 3, !dbg !85
  %cusan_leastBits511 = xor i64 %cusan_origPtrInt502, %cusan_gepPtrInt503, !dbg !85
  %cusan_isInvalid512 = lshr i64 %cusan_leastBits511, %cusan_shiftBaseSize510, !dbg !85
  %cusan_isInvalidCmp513 = icmp ugt i64 %cusan_isInvalid512, 0, !dbg !85
  %cusan_isInvalidZExt514 = zext i1 %cusan_isInvalidCmp513 to i64, !dbg !85
  %cusan_isInvalidShifted515 = shl i64 %cusan_isInvalidZExt514, 63, !dbg !85
  %cusan_newGEPInt516 = or i64 %cusan_gepPtrInt503, %cusan_isInvalidShifted515, !dbg !85
  %cusan_newGEP517 = inttoptr i64 %cusan_newGEPInt516 to ptr, !dbg !85
  %cusan_ptrInt1278 = ptrtoint ptr %cusan_newGEP517 to i64, !dbg !85
  %cusan_isInvalidPtr1279 = icmp uge i64 %cusan_ptrInt1278, -9223372036854775808, !dbg !85
  %cusan_rawPtrInt1280 = and i64 %cusan_ptrInt1278, -1152640029630136321, !dbg !85
  %cusan_rawPtr1281 = inttoptr i64 %cusan_rawPtrInt1280 to ptr, !dbg !85
  %cusan_isLocalShifted1282 = lshr i64 %cusan_ptrInt1278, 48, !dbg !85
  %cusan_isLocal1283 = and i64 %cusan_isLocalShifted1282, 1, !dbg !85
  %cusan_dynOff1284 = mul i64 %cusan_isLocal1283, 8, !dbg !85
  %cusan_dynOff1285 = add i64 %cusan_dynOff1284, 41, !dbg !85
  %cusan_ptrEpoch1286 = lshr i64 %cusan_ptrInt1278, 54, !dbg !85
  %cusan_ptrEpochCast1287 = trunc i64 %cusan_ptrEpoch1286 to i8, !dbg !85
  %cusan_isEpochInvalid1288 = icmp ugt i8 %cusan_ptrEpochCast1287, %cusan_epochRem, !dbg !85
  %cusan_isLocali11289 = trunc i64 %cusan_isLocal1283 to i1, !dbg !85
  %cusan_isEpochInvalidOrPtr1290 = and i1 %cusan_isEpochInvalid1288, %cusan_isLocali11289, !dbg !85
  %cusan_tagPart1291 = lshr i64 %cusan_ptrInt1278, %cusan_dynOff1285, !dbg !85
  %cusan_tag1292 = and i64 %cusan_tagPart1291, 63, !dbg !85
  %cusan_alignMask1293 = shl i64 8, %cusan_tag1292, !dbg !85
  %cusan_alignMask1294 = sub i64 %cusan_alignMask1293, 1, !dbg !85
  %cusan_alignMask1295 = xor i64 %cusan_alignMask1294, -1, !dbg !85
  %cusan_alignedPtrInt1296 = and i64 %cusan_rawPtrInt1280, %cusan_alignMask1295, !dbg !85
  %cusan_alignedPtr1297 = inttoptr i64 %cusan_alignedPtrInt1296 to ptr, !dbg !85
  %cusan_exactSize1298 = load i64, ptr %cusan_alignedPtr1297, align 8, !dbg !85
  %cusan_bound1299 = add i64 %cusan_rawPtrInt1280, 4, !dbg !85
  %cusan_sizeBound1300 = add i64 %cusan_alignedPtrInt1296, %cusan_exactSize1298, !dbg !85
  %cusan_isInvalid1301 = icmp ugt i64 %cusan_bound1299, %cusan_sizeBound1300, !dbg !85
  %cusan_accessOff1302 = sub i64 %cusan_rawPtrInt1280, %cusan_alignedPtrInt1296, !dbg !85
  %cusan_isInvalidLeft1303 = icmp slt i64 %cusan_accessOff1302, 8, !dbg !85
  %cusan_isInvalid1304 = or i1 %cusan_isInvalid1301, %cusan_isInvalidLeft1303, !dbg !85
  %cusan_isInvalidFinal1305 = or i1 %cusan_isInvalid1304, %cusan_isInvalidPtr1279, !dbg !85
  %cusan_isInvalidOrEpoch1306 = or i1 %cusan_isInvalidFinal1305, %cusan_isEpochInvalidOrPtr1290, !dbg !85
  br i1 %cusan_isInvalidOrEpoch1306, label %cusan_warn1307, label %mem.cont1308, !dbg !85, !prof !19

mem.cont1308:                                     ; preds = %cusan_warn1307, %113
  %116 = load i32, ptr %cusan_rawPtr1281, align 4, !dbg !85, !tbaa !33, !cusan_instrumented !14
  %117 = getelementptr inbounds nuw i32, ptr %9, i64 %27, !dbg !86
  %cusan_origPtrInt518 = ptrtoint ptr %9 to i64, !dbg !86
  %cusan_gepPtrInt519 = ptrtoint ptr %117 to i64, !dbg !86
  %cusan_isLocalShifted520 = lshr i64 %cusan_origPtrInt518, 48, !dbg !86
  %cusan_isLocal521 = and i64 %cusan_isLocalShifted520, 1, !dbg !86
  %cusan_dynOff522 = mul i64 %cusan_isLocal521, 8, !dbg !86
  %cusan_dynOff523 = add i64 %cusan_dynOff522, 41, !dbg !86
  %cusan_tagPart524 = lshr i64 %cusan_origPtrInt518, %cusan_dynOff523, !dbg !86
  %cusan_tag525 = and i64 %cusan_tagPart524, 63, !dbg !86
  %cusan_shiftBaseSize526 = add i64 %cusan_tag525, 3, !dbg !86
  %cusan_leastBits527 = xor i64 %cusan_origPtrInt518, %cusan_gepPtrInt519, !dbg !86
  %cusan_isInvalid528 = lshr i64 %cusan_leastBits527, %cusan_shiftBaseSize526, !dbg !86
  %cusan_isInvalidCmp529 = icmp ugt i64 %cusan_isInvalid528, 0, !dbg !86
  %cusan_isInvalidZExt530 = zext i1 %cusan_isInvalidCmp529 to i64, !dbg !86
  %cusan_isInvalidShifted531 = shl i64 %cusan_isInvalidZExt530, 63, !dbg !86
  %cusan_newGEPInt532 = or i64 %cusan_gepPtrInt519, %cusan_isInvalidShifted531, !dbg !86
  %cusan_newGEP533 = inttoptr i64 %cusan_newGEPInt532 to ptr, !dbg !86
  %cusan_ptrInt1309 = ptrtoint ptr %cusan_newGEP533 to i64, !dbg !86
  %cusan_isInvalidPtr1310 = icmp uge i64 %cusan_ptrInt1309, -9223372036854775808, !dbg !86
  %cusan_rawPtrInt1311 = and i64 %cusan_ptrInt1309, -1152640029630136321, !dbg !86
  %cusan_rawPtr1312 = inttoptr i64 %cusan_rawPtrInt1311 to ptr, !dbg !86
  %cusan_isLocalShifted1313 = lshr i64 %cusan_ptrInt1309, 48, !dbg !86
  %cusan_isLocal1314 = and i64 %cusan_isLocalShifted1313, 1, !dbg !86
  %cusan_dynOff1315 = mul i64 %cusan_isLocal1314, 8, !dbg !86
  %cusan_dynOff1316 = add i64 %cusan_dynOff1315, 41, !dbg !86
  %cusan_ptrEpoch1317 = lshr i64 %cusan_ptrInt1309, 54, !dbg !86
  %cusan_ptrEpochCast1318 = trunc i64 %cusan_ptrEpoch1317 to i8, !dbg !86
  %cusan_isEpochInvalid1319 = icmp ugt i8 %cusan_ptrEpochCast1318, %cusan_epochRem, !dbg !86
  %cusan_isLocali11320 = trunc i64 %cusan_isLocal1314 to i1, !dbg !86
  %cusan_isEpochInvalidOrPtr1321 = and i1 %cusan_isEpochInvalid1319, %cusan_isLocali11320, !dbg !86
  %cusan_tagPart1322 = lshr i64 %cusan_ptrInt1309, %cusan_dynOff1316, !dbg !86
  %cusan_tag1323 = and i64 %cusan_tagPart1322, 63, !dbg !86
  %cusan_alignMask1324 = shl i64 8, %cusan_tag1323, !dbg !86
  %cusan_alignMask1325 = sub i64 %cusan_alignMask1324, 1, !dbg !86
  %cusan_alignMask1326 = xor i64 %cusan_alignMask1325, -1, !dbg !86
  %cusan_alignedPtrInt1327 = and i64 %cusan_rawPtrInt1311, %cusan_alignMask1326, !dbg !86
  %cusan_alignedPtr1328 = inttoptr i64 %cusan_alignedPtrInt1327 to ptr, !dbg !86
  %cusan_exactSize1329 = load i64, ptr %cusan_alignedPtr1328, align 8, !dbg !86
  %cusan_bound1330 = add i64 %cusan_rawPtrInt1311, 4, !dbg !86
  %cusan_sizeBound1331 = add i64 %cusan_alignedPtrInt1327, %cusan_exactSize1329, !dbg !86
  %cusan_isInvalid1332 = icmp ugt i64 %cusan_bound1330, %cusan_sizeBound1331, !dbg !86
  %cusan_accessOff1333 = sub i64 %cusan_rawPtrInt1311, %cusan_alignedPtrInt1327, !dbg !86
  %cusan_isInvalidLeft1334 = icmp slt i64 %cusan_accessOff1333, 8, !dbg !86
  %cusan_isInvalid1335 = or i1 %cusan_isInvalid1332, %cusan_isInvalidLeft1334, !dbg !86
  %cusan_isInvalidFinal1336 = or i1 %cusan_isInvalid1335, %cusan_isInvalidPtr1310, !dbg !86
  %cusan_isInvalidOrEpoch1337 = or i1 %cusan_isInvalidFinal1336, %cusan_isEpochInvalidOrPtr1321, !dbg !86
  br i1 %cusan_isInvalidOrEpoch1337, label %cusan_warn1338, label %mem.cont1339, !dbg !86, !prof !19

mem.cont1339:                                     ; preds = %cusan_warn1338, %mem.cont1308
  %118 = load i32, ptr %cusan_rawPtr1312, align 4, !dbg !86, !tbaa !33, !cusan_instrumented !14
  %119 = add i32 %116, 1, !dbg !87
  %120 = sub i32 %119, %118, !dbg !88
  %121 = getelementptr inbounds nuw i32, ptr %10, i64 %27, !dbg !89
  %cusan_origPtrInt534 = ptrtoint ptr %10 to i64, !dbg !90
  %cusan_gepPtrInt535 = ptrtoint ptr %121 to i64, !dbg !90
  %cusan_isLocalShifted536 = lshr i64 %cusan_origPtrInt534, 48, !dbg !90
  %cusan_isLocal537 = and i64 %cusan_isLocalShifted536, 1, !dbg !90
  %cusan_dynOff538 = mul i64 %cusan_isLocal537, 8, !dbg !90
  %cusan_dynOff539 = add i64 %cusan_dynOff538, 41, !dbg !90
  %cusan_tagPart540 = lshr i64 %cusan_origPtrInt534, %cusan_dynOff539, !dbg !90
  %cusan_tag541 = and i64 %cusan_tagPart540, 63, !dbg !90
  %cusan_shiftBaseSize542 = add i64 %cusan_tag541, 3, !dbg !90
  %cusan_leastBits543 = xor i64 %cusan_origPtrInt534, %cusan_gepPtrInt535, !dbg !90
  %cusan_isInvalid544 = lshr i64 %cusan_leastBits543, %cusan_shiftBaseSize542, !dbg !90
  %cusan_isInvalidCmp545 = icmp ugt i64 %cusan_isInvalid544, 0, !dbg !90
  %cusan_isInvalidZExt546 = zext i1 %cusan_isInvalidCmp545 to i64, !dbg !90
  %cusan_isInvalidShifted547 = shl i64 %cusan_isInvalidZExt546, 63, !dbg !90
  %cusan_newGEPInt548 = or i64 %cusan_gepPtrInt535, %cusan_isInvalidShifted547, !dbg !90
  %cusan_newGEP549 = inttoptr i64 %cusan_newGEPInt548 to ptr, !dbg !90
  %cusan_ptrInt1340 = ptrtoint ptr %cusan_newGEP549 to i64, !dbg !90
  %cusan_isInvalidPtr1341 = icmp uge i64 %cusan_ptrInt1340, -9223372036854775808, !dbg !90
  %cusan_rawPtrInt1342 = and i64 %cusan_ptrInt1340, -1152640029630136321, !dbg !90
  %cusan_rawPtr1343 = inttoptr i64 %cusan_rawPtrInt1342 to ptr, !dbg !90
  %cusan_isLocalShifted1344 = lshr i64 %cusan_ptrInt1340, 48, !dbg !90
  %cusan_isLocal1345 = and i64 %cusan_isLocalShifted1344, 1, !dbg !90
  %cusan_dynOff1346 = mul i64 %cusan_isLocal1345, 8, !dbg !90
  %cusan_dynOff1347 = add i64 %cusan_dynOff1346, 41, !dbg !90
  %cusan_ptrEpoch1348 = lshr i64 %cusan_ptrInt1340, 54, !dbg !90
  %cusan_ptrEpochCast1349 = trunc i64 %cusan_ptrEpoch1348 to i8, !dbg !90
  %cusan_isEpochInvalid1350 = icmp ugt i8 %cusan_ptrEpochCast1349, %cusan_epochRem, !dbg !90
  %cusan_isLocali11351 = trunc i64 %cusan_isLocal1345 to i1, !dbg !90
  %cusan_isEpochInvalidOrPtr1352 = and i1 %cusan_isEpochInvalid1350, %cusan_isLocali11351, !dbg !90
  %cusan_tagPart1353 = lshr i64 %cusan_ptrInt1340, %cusan_dynOff1347, !dbg !90
  %cusan_tag1354 = and i64 %cusan_tagPart1353, 63, !dbg !90
  %cusan_alignMask1355 = shl i64 8, %cusan_tag1354, !dbg !90
  %cusan_alignMask1356 = sub i64 %cusan_alignMask1355, 1, !dbg !90
  %cusan_alignMask1357 = xor i64 %cusan_alignMask1356, -1, !dbg !90
  %cusan_alignedPtrInt1358 = and i64 %cusan_rawPtrInt1342, %cusan_alignMask1357, !dbg !90
  %cusan_alignedPtr1359 = inttoptr i64 %cusan_alignedPtrInt1358 to ptr, !dbg !90
  %cusan_exactSize1360 = load i64, ptr %cusan_alignedPtr1359, align 8, !dbg !90
  %cusan_bound1361 = add i64 %cusan_rawPtrInt1342, 4, !dbg !90
  %cusan_sizeBound1362 = add i64 %cusan_alignedPtrInt1358, %cusan_exactSize1360, !dbg !90
  %cusan_isInvalid1363 = icmp ugt i64 %cusan_bound1361, %cusan_sizeBound1362, !dbg !90
  %cusan_accessOff1364 = sub i64 %cusan_rawPtrInt1342, %cusan_alignedPtrInt1358, !dbg !90
  %cusan_isInvalidLeft1365 = icmp slt i64 %cusan_accessOff1364, 8, !dbg !90
  %cusan_isInvalid1366 = or i1 %cusan_isInvalid1363, %cusan_isInvalidLeft1365, !dbg !90
  %cusan_isInvalidFinal1367 = or i1 %cusan_isInvalid1366, %cusan_isInvalidPtr1341, !dbg !90
  %cusan_isInvalidOrEpoch1368 = or i1 %cusan_isInvalidFinal1367, %cusan_isEpochInvalidOrPtr1352, !dbg !90
  br i1 %cusan_isInvalidOrEpoch1368, label %cusan_warn1369, label %mem.cont1370, !dbg !90, !prof !19

mem.cont1370:                                     ; preds = %cusan_warn1369, %mem.cont1339
  store i32 %120, ptr %cusan_rawPtr1343, align 4, !dbg !90, !tbaa !33, !cusan_instrumented !14
  br label %122, !dbg !91

122:                                              ; preds = %mem.cont1370, %mem.cont1277
  ret void, !dbg !92

cusan_warn:                                       ; preds = %11
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !15, !cusan_instrumented !14
  br label %mem.cont, !dbg !15

cusan_warn563:                                    ; preds = %41
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !26, !cusan_instrumented !14
  br label %mem.cont564, !dbg !26

cusan_warn594:                                    ; preds = %mem.cont564
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !31, !cusan_instrumented !14
  br label %mem.cont595, !dbg !31

cusan_warn625:                                    ; preds = %mem.cont595
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !35, !cusan_instrumented !14
  br label %mem.cont626, !dbg !35

cusan_warn656:                                    ; preds = %50
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !38, !cusan_instrumented !14
  br label %mem.cont657, !dbg !38

cusan_warn687:                                    ; preds = %54
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !41, !cusan_instrumented !14
  br label %mem.cont688, !dbg !41

cusan_warn718:                                    ; preds = %60
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !14
  br label %mem.cont719, !dbg !43

cusan_warn749:                                    ; preds = %61
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !14
  br label %mem.cont750, !dbg !45

cusan_warn780:                                    ; preds = %mem.cont750
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !46, !cusan_instrumented !14
  br label %mem.cont781, !dbg !46

cusan_warn811:                                    ; preds = %mem.cont781
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !48, !cusan_instrumented !14
  br label %mem.cont812, !dbg !48

cusan_warn842:                                    ; preds = %69
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !14
  br label %mem.cont843, !dbg !51

cusan_warn873:                                    ; preds = %73
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !14
  br label %mem.cont874, !dbg !54

cusan_warn904:                                    ; preds = %79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !56, !cusan_instrumented !14
  br label %mem.cont905, !dbg !56

cusan_warn935:                                    ; preds = %81
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !60, !cusan_instrumented !14
  br label %mem.cont936, !dbg !60

cusan_warn966:                                    ; preds = %mem.cont936
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !61, !cusan_instrumented !14
  br label %mem.cont967, !dbg !61

cusan_warn997:                                    ; preds = %mem.cont967
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !62, !cusan_instrumented !14
  br label %mem.cont998, !dbg !62

cusan_warn1028:                                   ; preds = %mem.cont998
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !14
  br label %mem.cont1029, !dbg !63

cusan_warn1059:                                   ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !14
  br label %mem.cont1060, !dbg !71

cusan_warn1090:                                   ; preds = %mem.cont1060
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !25, !cusan_instrumented !14
  br label %mem.cont1091, !dbg !25

cusan_warn1121:                                   ; preds = %mem.cont1091
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !73, !cusan_instrumented !14
  br label %mem.cont1122, !dbg !73

cusan_warn1152:                                   ; preds = %98
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !75, !cusan_instrumented !14
  br label %mem.cont1153, !dbg !75

cusan_warn1183:                                   ; preds = %mem.cont1153
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !76, !cusan_instrumented !14
  br label %mem.cont1184, !dbg !76

cusan_warn1214:                                   ; preds = %103
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !79, !cusan_instrumented !14
  br label %mem.cont1215, !dbg !79

cusan_warn1245:                                   ; preds = %mem.cont1215
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !80, !cusan_instrumented !14
  br label %mem.cont1246, !dbg !80

cusan_warn1276:                                   ; preds = %mem.cont1246
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !82, !cusan_instrumented !14
  br label %mem.cont1277, !dbg !82

cusan_warn1307:                                   ; preds = %113
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !14
  br label %mem.cont1308, !dbg !85

cusan_warn1338:                                   ; preds = %mem.cont1308
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont1339, !dbg !86

cusan_warn1369:                                   ; preds = %mem.cont1339
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !14
  br label %mem.cont1370, !dbg !90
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
!7 = !DIFile(filename: "kernel/kernel_gpu_cuda_wrapper_2.cu", directory: "/home/john/nvidia/rodinia/cuda/b+tree")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "findRangeK", scope: !12, file: !12, line: 6, type: !13, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "kernel/./kernel_gpu_cuda_2.cu", directory: "/home/john/nvidia/rodinia/cuda/b+tree")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 53, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 22, column: 13, scope: !11)
!19 = !{!"branch_weights", i32 0, i32 1}
!20 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 23, column: 12, scope: !11)
!23 = !DILocation(line: 27, column: 15, scope: !11)
!24 = !DILocation(line: 27, column: 2, scope: !11)
!25 = !DILocation(line: 56, column: 5, scope: !11)
!26 = !DILocation(line: 29, column: 15, scope: !11)
!27 = !{!28, !28, i64 0}
!28 = !{!"long", !29, i64 0}
!29 = !{!"omnipotent char", !30, i64 0}
!30 = !{!"Simple C++ TBAA"}
!31 = !DILocation(line: 29, column: 7, scope: !11)
!32 = !DILocation(line: 29, column: 32, scope: !11)
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !29, i64 0}
!35 = !DILocation(line: 29, column: 46, scope: !11)
!36 = !DILocation(line: 29, column: 43, scope: !11)
!37 = !DILocation(line: 29, column: 59, scope: !11)
!38 = !DILocation(line: 29, column: 63, scope: !11)
!39 = !DILocation(line: 29, column: 101, scope: !11)
!40 = !DILocation(line: 33, column: 32, scope: !11)
!41 = !DILocation(line: 33, column: 7, scope: !11)
!42 = !DILocation(line: 33, column: 46, scope: !11)
!43 = !DILocation(line: 34, column: 18, scope: !11)
!44 = !DILocation(line: 35, column: 4, scope: !11)
!45 = !DILocation(line: 37, column: 15, scope: !11)
!46 = !DILocation(line: 37, column: 7, scope: !11)
!47 = !DILocation(line: 37, column: 32, scope: !11)
!48 = !DILocation(line: 37, column: 46, scope: !11)
!49 = !DILocation(line: 37, column: 43, scope: !11)
!50 = !DILocation(line: 37, column: 57, scope: !11)
!51 = !DILocation(line: 37, column: 61, scope: !11)
!52 = !DILocation(line: 37, column: 99, scope: !11)
!53 = !DILocation(line: 41, column: 32, scope: !11)
!54 = !DILocation(line: 41, column: 7, scope: !11)
!55 = !DILocation(line: 41, column: 46, scope: !11)
!56 = !DILocation(line: 42, column: 20, scope: !11)
!57 = !DILocation(line: 43, column: 4, scope: !11)
!58 = !DILocation(line: 45, column: 3, scope: !11)
!59 = !DILocation(line: 48, column: 10, scope: !11)
!60 = !DILocation(line: 49, column: 22, scope: !11)
!61 = !DILocation(line: 49, column: 20, scope: !11)
!62 = !DILocation(line: 50, column: 22, scope: !11)
!63 = !DILocation(line: 50, column: 20, scope: !11)
!64 = !DILocation(line: 51, column: 3, scope: !11)
!65 = !DILocation(line: 52, column: 3, scope: !11)
!66 = !DILocation(line: 27, column: 26, scope: !11)
!67 = !DILocation(line: 27, column: 13, scope: !11)
!68 = distinct !{!68, !24, !69, !70}
!69 = !DILocation(line: 53, column: 2, scope: !11)
!70 = !{!"llvm.loop.mustprogress"}
!71 = !DILocation(line: 56, column: 13, scope: !11)
!72 = !DILocation(line: 56, column: 30, scope: !11)
!73 = !DILocation(line: 56, column: 44, scope: !11)
!74 = !DILocation(line: 56, column: 41, scope: !11)
!75 = !DILocation(line: 57, column: 20, scope: !11)
!76 = !DILocation(line: 57, column: 18, scope: !11)
!77 = !DILocation(line: 58, column: 2, scope: !11)
!78 = !DILocation(line: 59, column: 2, scope: !11)
!79 = !DILocation(line: 62, column: 13, scope: !11)
!80 = !DILocation(line: 62, column: 5, scope: !11)
!81 = !DILocation(line: 62, column: 30, scope: !11)
!82 = !DILocation(line: 62, column: 44, scope: !11)
!83 = !DILocation(line: 62, column: 41, scope: !11)
!84 = !DILocation(line: 63, column: 43, scope: !11)
!85 = !DILocation(line: 63, column: 18, scope: !11)
!86 = !DILocation(line: 63, column: 59, scope: !11)
!87 = !DILocation(line: 63, column: 57, scope: !11)
!88 = !DILocation(line: 63, column: 73, scope: !11)
!89 = !DILocation(line: 63, column: 3, scope: !11)
!90 = !DILocation(line: 63, column: 16, scope: !11)
!91 = !DILocation(line: 64, column: 2, scope: !11)
!92 = !DILocation(line: 66, column: 1, scope: !11)
