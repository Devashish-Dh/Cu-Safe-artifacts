; ModuleID = 'lu.dev.ll'
source_filename = "lu.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z10lu_kernel1iPfi(i32 noundef %0, ptr noundef captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !11 {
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
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %6 = add i32 %5, %4, !dbg !14
  %7 = add i32 %cusan_tid_x, %6, !dbg !14
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %9 = mul i32 %cusan_blk_z, %8, !dbg !14
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %11 = add i32 %10, %9, !dbg !14
  %12 = add i32 %cusan_blk_x, %11, !dbg !14
  %13 = mul i32 %12, %blockSize, !dbg !14
  %14 = add i32 %7, %13, !dbg !14
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %15 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid19 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid19, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %18 = mul i32 %16, %17, !dbg !22
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %20 = add i32 %18, %19, !dbg !26
  %21 = icmp sgt i32 %20, %2, !dbg !27
  %22 = icmp slt i32 %20, %0
  %23 = and i1 %22, %21, !dbg !28
  br i1 %23, label %24, label %35, !dbg !28

24:                                               ; preds = %mem.cont
  %25 = mul nsw i32 %2, 20481
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds float, ptr %1, i64 %26
  %cusan_origPtrInt = ptrtoint ptr %1 to i64
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64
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
  %28 = mul nsw i32 %2, 20480
  %29 = add nsw i32 %28, %20
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds float, ptr %1, i64 %30
  %cusan_origPtrInt3 = ptrtoint ptr %1 to i64, !dbg !29
  %cusan_gepPtrInt4 = ptrtoint ptr %31 to i64, !dbg !29
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !29
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !29
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !29
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !29
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !29
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !29
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !29
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !29
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !29
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !29
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !29
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !29
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !29
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !29
  %cusan_ptrInt = ptrtoint ptr %31 to i64, !dbg !29
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !29
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !29
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !29
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt, 48, !dbg !29
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !29
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !29
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !29
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !29
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !29
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !29
  %cusan_isLocali1 = trunc i64 %cusan_isLocal21 to i1, !dbg !29
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !29
  %cusan_tagPart24 = lshr i64 %cusan_ptrInt, %cusan_dynOff23, !dbg !29
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !29
  %cusan_alignMask = shl i64 8, %cusan_tag25, !dbg !29
  %cusan_alignMask26 = sub i64 %cusan_alignMask, 1, !dbg !29
  %cusan_alignMask27 = xor i64 %cusan_alignMask26, -1, !dbg !29
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask27, !dbg !29
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !29
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !29
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !29
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !29
  %cusan_isInvalid28 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !29
  %cusan_accessOff29 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !29
  %cusan_isInvalidLeft30 = icmp slt i64 %cusan_accessOff29, 8, !dbg !29
  %cusan_isInvalid31 = or i1 %cusan_isInvalid28, %cusan_isInvalidLeft30, !dbg !29
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid31, %cusan_isInvalidPtr, !dbg !29
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !29
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn32, label %mem.cont33, !dbg !29, !prof !18

mem.cont33:                                       ; preds = %cusan_warn32, %24
  %32 = load float, ptr %cusan_rawPtr, align 4, !dbg !29, !tbaa !30, !cusan_instrumented !13
  %cusan_ptrInt34 = ptrtoint ptr %cusan_newGEP to i64, !dbg !34
  %cusan_isInvalidPtr35 = icmp uge i64 %cusan_ptrInt34, -9223372036854775808, !dbg !34
  %cusan_rawPtrInt36 = and i64 %cusan_ptrInt34, -1152640029630136321, !dbg !34
  %cusan_rawPtr37 = inttoptr i64 %cusan_rawPtrInt36 to ptr, !dbg !34
  %cusan_isLocalShifted38 = lshr i64 %cusan_ptrInt34, 48, !dbg !34
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !34
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !34
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !34
  %cusan_ptrEpoch42 = lshr i64 %cusan_ptrInt34, 54, !dbg !34
  %cusan_ptrEpochCast43 = trunc i64 %cusan_ptrEpoch42 to i8, !dbg !34
  %cusan_isEpochInvalid44 = icmp ugt i8 %cusan_ptrEpochCast43, %cusan_epochRem, !dbg !34
  %cusan_isLocali145 = trunc i64 %cusan_isLocal39 to i1, !dbg !34
  %cusan_isEpochInvalidOrPtr46 = and i1 %cusan_isEpochInvalid44, %cusan_isLocali145, !dbg !34
  %cusan_tagPart47 = lshr i64 %cusan_ptrInt34, %cusan_dynOff41, !dbg !34
  %cusan_tag48 = and i64 %cusan_tagPart47, 63, !dbg !34
  %cusan_alignMask49 = shl i64 8, %cusan_tag48, !dbg !34
  %cusan_alignMask50 = sub i64 %cusan_alignMask49, 1, !dbg !34
  %cusan_alignMask51 = xor i64 %cusan_alignMask50, -1, !dbg !34
  %cusan_alignedPtrInt52 = and i64 %cusan_rawPtrInt36, %cusan_alignMask51, !dbg !34
  %cusan_alignedPtr53 = inttoptr i64 %cusan_alignedPtrInt52 to ptr, !dbg !34
  %cusan_exactSize54 = load i64, ptr %cusan_alignedPtr53, align 8, !dbg !34
  %cusan_bound55 = add i64 %cusan_rawPtrInt36, 4, !dbg !34
  %cusan_sizeBound56 = add i64 %cusan_alignedPtrInt52, %cusan_exactSize54, !dbg !34
  %cusan_isInvalid57 = icmp ugt i64 %cusan_bound55, %cusan_sizeBound56, !dbg !34
  %cusan_accessOff58 = sub i64 %cusan_rawPtrInt36, %cusan_alignedPtrInt52, !dbg !34
  %cusan_isInvalidLeft59 = icmp slt i64 %cusan_accessOff58, 8, !dbg !34
  %cusan_isInvalid60 = or i1 %cusan_isInvalid57, %cusan_isInvalidLeft59, !dbg !34
  %cusan_isInvalidFinal61 = or i1 %cusan_isInvalid60, %cusan_isInvalidPtr35, !dbg !34
  %cusan_isInvalidOrEpoch62 = or i1 %cusan_isInvalidFinal61, %cusan_isEpochInvalidOrPtr46, !dbg !34
  br i1 %cusan_isInvalidOrEpoch62, label %cusan_warn63, label %mem.cont64, !dbg !34, !prof !18

mem.cont64:                                       ; preds = %cusan_warn63, %mem.cont33
  %33 = load float, ptr %cusan_rawPtr37, align 4, !dbg !34, !tbaa !30, !cusan_instrumented !13
  %34 = fdiv contract float %32, %33, !dbg !35
  %cusan_ptrInt65 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !36
  %cusan_isInvalidPtr66 = icmp uge i64 %cusan_ptrInt65, -9223372036854775808, !dbg !36
  %cusan_rawPtrInt67 = and i64 %cusan_ptrInt65, -1152640029630136321, !dbg !36
  %cusan_rawPtr68 = inttoptr i64 %cusan_rawPtrInt67 to ptr, !dbg !36
  %cusan_isLocalShifted69 = lshr i64 %cusan_ptrInt65, 48, !dbg !36
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !36
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !36
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !36
  %cusan_ptrEpoch73 = lshr i64 %cusan_ptrInt65, 54, !dbg !36
  %cusan_ptrEpochCast74 = trunc i64 %cusan_ptrEpoch73 to i8, !dbg !36
  %cusan_isEpochInvalid75 = icmp ugt i8 %cusan_ptrEpochCast74, %cusan_epochRem, !dbg !36
  %cusan_isLocali176 = trunc i64 %cusan_isLocal70 to i1, !dbg !36
  %cusan_isEpochInvalidOrPtr77 = and i1 %cusan_isEpochInvalid75, %cusan_isLocali176, !dbg !36
  %cusan_tagPart78 = lshr i64 %cusan_ptrInt65, %cusan_dynOff72, !dbg !36
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !36
  %cusan_alignMask80 = shl i64 8, %cusan_tag79, !dbg !36
  %cusan_alignMask81 = sub i64 %cusan_alignMask80, 1, !dbg !36
  %cusan_alignMask82 = xor i64 %cusan_alignMask81, -1, !dbg !36
  %cusan_alignedPtrInt83 = and i64 %cusan_rawPtrInt67, %cusan_alignMask82, !dbg !36
  %cusan_alignedPtr84 = inttoptr i64 %cusan_alignedPtrInt83 to ptr, !dbg !36
  %cusan_exactSize85 = load i64, ptr %cusan_alignedPtr84, align 8, !dbg !36
  %cusan_bound86 = add i64 %cusan_rawPtrInt67, 4, !dbg !36
  %cusan_sizeBound87 = add i64 %cusan_alignedPtrInt83, %cusan_exactSize85, !dbg !36
  %cusan_isInvalid88 = icmp ugt i64 %cusan_bound86, %cusan_sizeBound87, !dbg !36
  %cusan_accessOff89 = sub i64 %cusan_rawPtrInt67, %cusan_alignedPtrInt83, !dbg !36
  %cusan_isInvalidLeft90 = icmp slt i64 %cusan_accessOff89, 8, !dbg !36
  %cusan_isInvalid91 = or i1 %cusan_isInvalid88, %cusan_isInvalidLeft90, !dbg !36
  %cusan_isInvalidFinal92 = or i1 %cusan_isInvalid91, %cusan_isInvalidPtr66, !dbg !36
  %cusan_isInvalidOrEpoch93 = or i1 %cusan_isInvalidFinal92, %cusan_isEpochInvalidOrPtr77, !dbg !36
  br i1 %cusan_isInvalidOrEpoch93, label %cusan_warn94, label %mem.cont95, !dbg !36, !prof !18

mem.cont95:                                       ; preds = %cusan_warn94, %mem.cont64
  store float %34, ptr %cusan_rawPtr68, align 4, !dbg !36, !tbaa !30, !cusan_instrumented !13
  br label %35, !dbg !37

35:                                               ; preds = %mem.cont95, %mem.cont
  ret void, !dbg !38

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn32:                                     ; preds = %24
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !29, !cusan_instrumented !13
  br label %mem.cont33, !dbg !29

cusan_warn63:                                     ; preds = %mem.cont33
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !34, !cusan_instrumented !13
  br label %mem.cont64, !dbg !34

cusan_warn94:                                     ; preds = %mem.cont64
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !36, !cusan_instrumented !13
  br label %mem.cont95, !dbg !36
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z10lu_kernel2iPfi(i32 noundef %0, ptr noundef captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !39 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !40
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !40
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !40
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !40
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !40
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !40
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !40
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !40
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !40
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !40
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !40
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !40
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !40
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !40
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !40
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !40
  %6 = add i32 %5, %4, !dbg !40
  %7 = add i32 %cusan_tid_x, %6, !dbg !40
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !40
  %9 = mul i32 %cusan_blk_z, %8, !dbg !40
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !40
  %11 = add i32 %10, %9, !dbg !40
  %12 = add i32 %cusan_blk_x, %11, !dbg !40
  %13 = mul i32 %12, %blockSize, !dbg !40
  %14 = add i32 %7, %13, !dbg !40
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !40
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !40
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !40
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !40
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !40
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !40
  %15 = add i64 %cusan_lowerV, 1, !dbg !40
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !40
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !40
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !40
  %cusan_isInvalid36 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !40
  br i1 %cusan_isInvalid36, label %cusan_warn, label %mem.cont, !dbg !40, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !40
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !40
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !40
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !40
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !42
  %18 = mul i32 %16, %17, !dbg !44
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !45
  %20 = add i32 %18, %19, !dbg !47
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !48
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !51
  %23 = mul nuw nsw i32 %21, %22, !dbg !54
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !55
  %25 = add nuw nsw i32 %23, %24, !dbg !58
  %26 = icmp sgt i32 %25, %2, !dbg !59
  %27 = icmp sgt i32 %20, %2
  %28 = and i1 %26, %27, !dbg !60
  %29 = icmp slt i32 %25, %0
  %30 = and i1 %29, %28, !dbg !60
  %31 = icmp slt i32 %20, %0
  %32 = and i1 %31, %30, !dbg !60
  br i1 %32, label %33, label %50, !dbg !60

33:                                               ; preds = %mem.cont
  %34 = mul nuw nsw i32 %25, 20480, !dbg !61
  %35 = add nsw i32 %34, %20, !dbg !62
  %36 = sext i32 %35 to i64, !dbg !63
  %37 = getelementptr inbounds float, ptr %1, i64 %36, !dbg !63
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !63
  %cusan_gepPtrInt = ptrtoint ptr %37 to i64, !dbg !63
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !63
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !63
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !63
  %cusan_dynOff3 = add i64 %cusan_dynOff, 41, !dbg !63
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff3, !dbg !63
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !63
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !63
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !63
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !63
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !63
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !63
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !63
  %cusan_ptrInt = ptrtoint ptr %37 to i64, !dbg !63
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !63
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !63
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !63
  %cusan_isLocalShifted37 = lshr i64 %cusan_ptrInt, 48, !dbg !63
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !63
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !63
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !63
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !63
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !63
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !63
  %cusan_isLocali1 = trunc i64 %cusan_isLocal38 to i1, !dbg !63
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !63
  %cusan_tagPart41 = lshr i64 %cusan_ptrInt, %cusan_dynOff40, !dbg !63
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !63
  %cusan_alignMask = shl i64 8, %cusan_tag42, !dbg !63
  %cusan_alignMask43 = sub i64 %cusan_alignMask, 1, !dbg !63
  %cusan_alignMask44 = xor i64 %cusan_alignMask43, -1, !dbg !63
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask44, !dbg !63
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !63
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !63
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !63
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !63
  %cusan_isInvalid45 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !63
  %cusan_accessOff46 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !63
  %cusan_isInvalidLeft47 = icmp slt i64 %cusan_accessOff46, 8, !dbg !63
  %cusan_isInvalid48 = or i1 %cusan_isInvalid45, %cusan_isInvalidLeft47, !dbg !63
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid48, %cusan_isInvalidPtr, !dbg !63
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !63
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn49, label %mem.cont50, !dbg !63, !prof !18

mem.cont50:                                       ; preds = %cusan_warn49, %33
  %38 = load float, ptr %cusan_rawPtr, align 4, !dbg !63, !tbaa !30, !cusan_instrumented !13
  %39 = add nsw i32 %2, %34, !dbg !64
  %40 = sext i32 %39 to i64, !dbg !65
  %41 = getelementptr inbounds float, ptr %1, i64 %40, !dbg !65
  %cusan_origPtrInt4 = ptrtoint ptr %1 to i64, !dbg !65
  %cusan_gepPtrInt5 = ptrtoint ptr %41 to i64, !dbg !65
  %cusan_isLocalShifted6 = lshr i64 %cusan_origPtrInt4, 48, !dbg !65
  %cusan_isLocal7 = and i64 %cusan_isLocalShifted6, 1, !dbg !65
  %cusan_dynOff8 = mul i64 %cusan_isLocal7, 8, !dbg !65
  %cusan_dynOff9 = add i64 %cusan_dynOff8, 41, !dbg !65
  %cusan_tagPart10 = lshr i64 %cusan_origPtrInt4, %cusan_dynOff9, !dbg !65
  %cusan_tag11 = and i64 %cusan_tagPart10, 63, !dbg !65
  %cusan_shiftBaseSize12 = add i64 %cusan_tag11, 3, !dbg !65
  %cusan_leastBits13 = xor i64 %cusan_origPtrInt4, %cusan_gepPtrInt5, !dbg !65
  %cusan_isInvalid14 = lshr i64 %cusan_leastBits13, %cusan_shiftBaseSize12, !dbg !65
  %cusan_isInvalidCmp15 = icmp ugt i64 %cusan_isInvalid14, 0, !dbg !65
  %cusan_isInvalidZExt16 = zext i1 %cusan_isInvalidCmp15 to i64, !dbg !65
  %cusan_isInvalidShifted17 = shl i64 %cusan_isInvalidZExt16, 63, !dbg !65
  %cusan_newGEPInt18 = or i64 %cusan_gepPtrInt5, %cusan_isInvalidShifted17, !dbg !65
  %cusan_newGEP19 = inttoptr i64 %cusan_newGEPInt18 to ptr, !dbg !65
  %cusan_ptrInt51 = ptrtoint ptr %cusan_newGEP19 to i64, !dbg !65
  %cusan_isInvalidPtr52 = icmp uge i64 %cusan_ptrInt51, -9223372036854775808, !dbg !65
  %cusan_rawPtrInt53 = and i64 %cusan_ptrInt51, -1152640029630136321, !dbg !65
  %cusan_rawPtr54 = inttoptr i64 %cusan_rawPtrInt53 to ptr, !dbg !65
  %cusan_isLocalShifted55 = lshr i64 %cusan_ptrInt51, 48, !dbg !65
  %cusan_isLocal56 = and i64 %cusan_isLocalShifted55, 1, !dbg !65
  %cusan_dynOff57 = mul i64 %cusan_isLocal56, 8, !dbg !65
  %cusan_dynOff58 = add i64 %cusan_dynOff57, 41, !dbg !65
  %cusan_ptrEpoch59 = lshr i64 %cusan_ptrInt51, 54, !dbg !65
  %cusan_ptrEpochCast60 = trunc i64 %cusan_ptrEpoch59 to i8, !dbg !65
  %cusan_isEpochInvalid61 = icmp ugt i8 %cusan_ptrEpochCast60, %cusan_epochRem, !dbg !65
  %cusan_isLocali162 = trunc i64 %cusan_isLocal56 to i1, !dbg !65
  %cusan_isEpochInvalidOrPtr63 = and i1 %cusan_isEpochInvalid61, %cusan_isLocali162, !dbg !65
  %cusan_tagPart64 = lshr i64 %cusan_ptrInt51, %cusan_dynOff58, !dbg !65
  %cusan_tag65 = and i64 %cusan_tagPart64, 63, !dbg !65
  %cusan_alignMask66 = shl i64 8, %cusan_tag65, !dbg !65
  %cusan_alignMask67 = sub i64 %cusan_alignMask66, 1, !dbg !65
  %cusan_alignMask68 = xor i64 %cusan_alignMask67, -1, !dbg !65
  %cusan_alignedPtrInt69 = and i64 %cusan_rawPtrInt53, %cusan_alignMask68, !dbg !65
  %cusan_alignedPtr70 = inttoptr i64 %cusan_alignedPtrInt69 to ptr, !dbg !65
  %cusan_exactSize71 = load i64, ptr %cusan_alignedPtr70, align 8, !dbg !65
  %cusan_bound72 = add i64 %cusan_rawPtrInt53, 4, !dbg !65
  %cusan_sizeBound73 = add i64 %cusan_alignedPtrInt69, %cusan_exactSize71, !dbg !65
  %cusan_isInvalid74 = icmp ugt i64 %cusan_bound72, %cusan_sizeBound73, !dbg !65
  %cusan_accessOff75 = sub i64 %cusan_rawPtrInt53, %cusan_alignedPtrInt69, !dbg !65
  %cusan_isInvalidLeft76 = icmp slt i64 %cusan_accessOff75, 8, !dbg !65
  %cusan_isInvalid77 = or i1 %cusan_isInvalid74, %cusan_isInvalidLeft76, !dbg !65
  %cusan_isInvalidFinal78 = or i1 %cusan_isInvalid77, %cusan_isInvalidPtr52, !dbg !65
  %cusan_isInvalidOrEpoch79 = or i1 %cusan_isInvalidFinal78, %cusan_isEpochInvalidOrPtr63, !dbg !65
  br i1 %cusan_isInvalidOrEpoch79, label %cusan_warn80, label %mem.cont81, !dbg !65, !prof !18

mem.cont81:                                       ; preds = %cusan_warn80, %mem.cont50
  %42 = load float, ptr %cusan_rawPtr54, align 4, !dbg !65, !tbaa !30, !cusan_instrumented !13
  %43 = mul nsw i32 %2, 20480, !dbg !66
  %44 = add nsw i32 %43, %20, !dbg !67
  %45 = sext i32 %44 to i64, !dbg !68
  %46 = getelementptr inbounds float, ptr %1, i64 %45, !dbg !68
  %cusan_origPtrInt20 = ptrtoint ptr %1 to i64, !dbg !68
  %cusan_gepPtrInt21 = ptrtoint ptr %46 to i64, !dbg !68
  %cusan_isLocalShifted22 = lshr i64 %cusan_origPtrInt20, 48, !dbg !68
  %cusan_isLocal23 = and i64 %cusan_isLocalShifted22, 1, !dbg !68
  %cusan_dynOff24 = mul i64 %cusan_isLocal23, 8, !dbg !68
  %cusan_dynOff25 = add i64 %cusan_dynOff24, 41, !dbg !68
  %cusan_tagPart26 = lshr i64 %cusan_origPtrInt20, %cusan_dynOff25, !dbg !68
  %cusan_tag27 = and i64 %cusan_tagPart26, 63, !dbg !68
  %cusan_shiftBaseSize28 = add i64 %cusan_tag27, 3, !dbg !68
  %cusan_leastBits29 = xor i64 %cusan_origPtrInt20, %cusan_gepPtrInt21, !dbg !68
  %cusan_isInvalid30 = lshr i64 %cusan_leastBits29, %cusan_shiftBaseSize28, !dbg !68
  %cusan_isInvalidCmp31 = icmp ugt i64 %cusan_isInvalid30, 0, !dbg !68
  %cusan_isInvalidZExt32 = zext i1 %cusan_isInvalidCmp31 to i64, !dbg !68
  %cusan_isInvalidShifted33 = shl i64 %cusan_isInvalidZExt32, 63, !dbg !68
  %cusan_newGEPInt34 = or i64 %cusan_gepPtrInt21, %cusan_isInvalidShifted33, !dbg !68
  %cusan_newGEP35 = inttoptr i64 %cusan_newGEPInt34 to ptr, !dbg !68
  %cusan_ptrInt82 = ptrtoint ptr %cusan_newGEP35 to i64, !dbg !68
  %cusan_isInvalidPtr83 = icmp uge i64 %cusan_ptrInt82, -9223372036854775808, !dbg !68
  %cusan_rawPtrInt84 = and i64 %cusan_ptrInt82, -1152640029630136321, !dbg !68
  %cusan_rawPtr85 = inttoptr i64 %cusan_rawPtrInt84 to ptr, !dbg !68
  %cusan_isLocalShifted86 = lshr i64 %cusan_ptrInt82, 48, !dbg !68
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1, !dbg !68
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8, !dbg !68
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41, !dbg !68
  %cusan_ptrEpoch90 = lshr i64 %cusan_ptrInt82, 54, !dbg !68
  %cusan_ptrEpochCast91 = trunc i64 %cusan_ptrEpoch90 to i8, !dbg !68
  %cusan_isEpochInvalid92 = icmp ugt i8 %cusan_ptrEpochCast91, %cusan_epochRem, !dbg !68
  %cusan_isLocali193 = trunc i64 %cusan_isLocal87 to i1, !dbg !68
  %cusan_isEpochInvalidOrPtr94 = and i1 %cusan_isEpochInvalid92, %cusan_isLocali193, !dbg !68
  %cusan_tagPart95 = lshr i64 %cusan_ptrInt82, %cusan_dynOff89, !dbg !68
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !68
  %cusan_alignMask97 = shl i64 8, %cusan_tag96, !dbg !68
  %cusan_alignMask98 = sub i64 %cusan_alignMask97, 1, !dbg !68
  %cusan_alignMask99 = xor i64 %cusan_alignMask98, -1, !dbg !68
  %cusan_alignedPtrInt100 = and i64 %cusan_rawPtrInt84, %cusan_alignMask99, !dbg !68
  %cusan_alignedPtr101 = inttoptr i64 %cusan_alignedPtrInt100 to ptr, !dbg !68
  %cusan_exactSize102 = load i64, ptr %cusan_alignedPtr101, align 8, !dbg !68
  %cusan_bound103 = add i64 %cusan_rawPtrInt84, 4, !dbg !68
  %cusan_sizeBound104 = add i64 %cusan_alignedPtrInt100, %cusan_exactSize102, !dbg !68
  %cusan_isInvalid105 = icmp ugt i64 %cusan_bound103, %cusan_sizeBound104, !dbg !68
  %cusan_accessOff106 = sub i64 %cusan_rawPtrInt84, %cusan_alignedPtrInt100, !dbg !68
  %cusan_isInvalidLeft107 = icmp slt i64 %cusan_accessOff106, 8, !dbg !68
  %cusan_isInvalid108 = or i1 %cusan_isInvalid105, %cusan_isInvalidLeft107, !dbg !68
  %cusan_isInvalidFinal109 = or i1 %cusan_isInvalid108, %cusan_isInvalidPtr83, !dbg !68
  %cusan_isInvalidOrEpoch110 = or i1 %cusan_isInvalidFinal109, %cusan_isEpochInvalidOrPtr94, !dbg !68
  br i1 %cusan_isInvalidOrEpoch110, label %cusan_warn111, label %mem.cont112, !dbg !68, !prof !18

mem.cont112:                                      ; preds = %cusan_warn111, %mem.cont81
  %47 = load float, ptr %cusan_rawPtr85, align 4, !dbg !68, !tbaa !30, !cusan_instrumented !13
  %48 = fmul contract float %42, %47, !dbg !69
  %49 = fsub contract float %38, %48, !dbg !70
  %cusan_ptrInt113 = ptrtoint ptr %cusan_newGEP to i64, !dbg !71
  %cusan_isInvalidPtr114 = icmp uge i64 %cusan_ptrInt113, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt115 = and i64 %cusan_ptrInt113, -1152640029630136321, !dbg !71
  %cusan_rawPtr116 = inttoptr i64 %cusan_rawPtrInt115 to ptr, !dbg !71
  %cusan_isLocalShifted117 = lshr i64 %cusan_ptrInt113, 48, !dbg !71
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !71
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !71
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !71
  %cusan_ptrEpoch121 = lshr i64 %cusan_ptrInt113, 54, !dbg !71
  %cusan_ptrEpochCast122 = trunc i64 %cusan_ptrEpoch121 to i8, !dbg !71
  %cusan_isEpochInvalid123 = icmp ugt i8 %cusan_ptrEpochCast122, %cusan_epochRem, !dbg !71
  %cusan_isLocali1124 = trunc i64 %cusan_isLocal118 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr125 = and i1 %cusan_isEpochInvalid123, %cusan_isLocali1124, !dbg !71
  %cusan_tagPart126 = lshr i64 %cusan_ptrInt113, %cusan_dynOff120, !dbg !71
  %cusan_tag127 = and i64 %cusan_tagPart126, 63, !dbg !71
  %cusan_alignMask128 = shl i64 8, %cusan_tag127, !dbg !71
  %cusan_alignMask129 = sub i64 %cusan_alignMask128, 1, !dbg !71
  %cusan_alignMask130 = xor i64 %cusan_alignMask129, -1, !dbg !71
  %cusan_alignedPtrInt131 = and i64 %cusan_rawPtrInt115, %cusan_alignMask130, !dbg !71
  %cusan_alignedPtr132 = inttoptr i64 %cusan_alignedPtrInt131 to ptr, !dbg !71
  %cusan_exactSize133 = load i64, ptr %cusan_alignedPtr132, align 8, !dbg !71
  %cusan_bound134 = add i64 %cusan_rawPtrInt115, 4, !dbg !71
  %cusan_sizeBound135 = add i64 %cusan_alignedPtrInt131, %cusan_exactSize133, !dbg !71
  %cusan_isInvalid136 = icmp ugt i64 %cusan_bound134, %cusan_sizeBound135, !dbg !71
  %cusan_accessOff137 = sub i64 %cusan_rawPtrInt115, %cusan_alignedPtrInt131, !dbg !71
  %cusan_isInvalidLeft138 = icmp slt i64 %cusan_accessOff137, 8, !dbg !71
  %cusan_isInvalid139 = or i1 %cusan_isInvalid136, %cusan_isInvalidLeft138, !dbg !71
  %cusan_isInvalidFinal140 = or i1 %cusan_isInvalid139, %cusan_isInvalidPtr114, !dbg !71
  %cusan_isInvalidOrEpoch141 = or i1 %cusan_isInvalidFinal140, %cusan_isEpochInvalidOrPtr125, !dbg !71
  br i1 %cusan_isInvalidOrEpoch141, label %cusan_warn142, label %mem.cont143, !dbg !71, !prof !18

mem.cont143:                                      ; preds = %cusan_warn142, %mem.cont112
  store float %49, ptr %cusan_rawPtr116, align 4, !dbg !71, !tbaa !30, !cusan_instrumented !13
  br label %50, !dbg !72

50:                                               ; preds = %mem.cont143, %mem.cont
  ret void, !dbg !73

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !13
  br label %mem.cont, !dbg !40

cusan_warn49:                                     ; preds = %33
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !13
  br label %mem.cont50, !dbg !63

cusan_warn80:                                     ; preds = %mem.cont50
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !65, !cusan_instrumented !13
  br label %mem.cont81, !dbg !65

cusan_warn111:                                    ; preds = %mem.cont81
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !68, !cusan_instrumented !13
  br label %mem.cont112, !dbg !68

cusan_warn142:                                    ; preds = %mem.cont112
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !13
  br label %mem.cont143, !dbg !71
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

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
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
!7 = !DIFile(filename: "lu.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/LU")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "lu_kernel1", scope: !7, file: !7, line: 84, type: !12, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 85, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 85, column: 24, scope: !11)
!22 = !DILocation(line: 85, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 85, column: 37, scope: !11)
!26 = !DILocation(line: 85, column: 35, scope: !11)
!27 = !DILocation(line: 87, column: 10, scope: !11)
!28 = !DILocation(line: 87, column: 15, scope: !11)
!29 = !DILocation(line: 88, column: 20, scope: !11)
!30 = !{!31, !31, i64 0}
!31 = !{!"float", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !DILocation(line: 88, column: 35, scope: !11)
!35 = !DILocation(line: 88, column: 33, scope: !11)
!36 = !DILocation(line: 88, column: 18, scope: !11)
!37 = !DILocation(line: 89, column: 3, scope: !11)
!38 = !DILocation(line: 90, column: 1, scope: !11)
!39 = distinct !DISubprogram(name: "lu_kernel2", scope: !7, file: !7, line: 92, type: !12, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!40 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !41)
!41 = distinct !DILocation(line: 93, column: 11, scope: !39)
!42 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !43)
!43 = distinct !DILocation(line: 93, column: 24, scope: !39)
!44 = !DILocation(line: 93, column: 22, scope: !39)
!45 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !46)
!46 = distinct !DILocation(line: 93, column: 37, scope: !39)
!47 = !DILocation(line: 93, column: 35, scope: !39)
!48 = !DILocation(line: 67, column: 3, scope: !49, inlinedAt: !50)
!49 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!50 = distinct !DILocation(line: 94, column: 11, scope: !39)
!51 = !DILocation(line: 80, column: 3, scope: !52, inlinedAt: !53)
!52 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!53 = distinct !DILocation(line: 94, column: 24, scope: !39)
!54 = !DILocation(line: 94, column: 22, scope: !39)
!55 = !DILocation(line: 54, column: 3, scope: !56, inlinedAt: !57)
!56 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!57 = distinct !DILocation(line: 94, column: 37, scope: !39)
!58 = !DILocation(line: 94, column: 35, scope: !39)
!59 = !DILocation(line: 96, column: 10, scope: !39)
!60 = !DILocation(line: 96, column: 15, scope: !39)
!61 = !DILocation(line: 97, column: 24, scope: !39)
!62 = !DILocation(line: 97, column: 28, scope: !39)
!63 = !DILocation(line: 97, column: 20, scope: !39)
!64 = !DILocation(line: 97, column: 43, scope: !39)
!65 = !DILocation(line: 97, column: 35, scope: !39)
!66 = !DILocation(line: 97, column: 54, scope: !39)
!67 = !DILocation(line: 97, column: 58, scope: !39)
!68 = !DILocation(line: 97, column: 50, scope: !39)
!69 = !DILocation(line: 97, column: 48, scope: !39)
!70 = !DILocation(line: 97, column: 33, scope: !39)
!71 = !DILocation(line: 97, column: 18, scope: !39)
!72 = !DILocation(line: 98, column: 3, scope: !39)
!73 = !DILocation(line: 99, column: 1, scope: !39)
