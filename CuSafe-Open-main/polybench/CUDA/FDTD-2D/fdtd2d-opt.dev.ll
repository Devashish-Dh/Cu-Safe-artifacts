; ModuleID = 'fdtd2d.dev.ll'
source_filename = "fdtd2d.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17fdtd_step1_kerneliiPfS_S_S_i(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readnone captures(none) %3, ptr noundef captures(none) %4, ptr noundef readonly captures(none) %5, i32 noundef %6) local_unnamed_addr #0 !dbg !11 {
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
  %8 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %9 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %10 = add i32 %9, %8, !dbg !14
  %11 = add i32 %cusan_tid_x, %10, !dbg !14
  %12 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %13 = mul i32 %cusan_blk_z, %12, !dbg !14
  %14 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %15 = add i32 %14, %13, !dbg !14
  %16 = add i32 %cusan_blk_x, %15, !dbg !14
  %17 = mul i32 %16, %blockSize, !dbg !14
  %18 = add i32 %11, %17, !dbg !14
  %cusan_epochIdx = urem i32 %18, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %19 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %19, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid67 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid67, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %7
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %22 = mul i32 %20, %21, !dbg !22
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %24 = add i32 %22, %23, !dbg !26
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !27
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !30
  %27 = mul nuw nsw i32 %25, %26, !dbg !33
  %28 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !34
  %29 = add nuw nsw i32 %27, %28, !dbg !37
  %30 = icmp slt i32 %29, %0, !dbg !38
  %31 = icmp slt i32 %24, %1
  %32 = and i1 %30, %31, !dbg !39
  br i1 %32, label %33, label %57, !dbg !39

33:                                               ; preds = %mem.cont
  %34 = icmp eq i32 %29, 0, !dbg !40
  br i1 %34, label %35, label %41, !dbg !40

35:                                               ; preds = %33
  %36 = sext i32 %6 to i64, !dbg !41
  %37 = getelementptr inbounds float, ptr %2, i64 %36, !dbg !41
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !41
  %cusan_gepPtrInt = ptrtoint ptr %37 to i64, !dbg !41
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !41
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !41
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !41
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !41
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !41
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !41
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !41
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !41
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !41
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !41
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !41
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !41
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !41
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !41
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !41
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !41
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !41
  %cusan_isLocalShifted68 = lshr i64 %cusan_ptrInt, 48, !dbg !41
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !41
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !41
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !41
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !41
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !41
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !41
  %cusan_isLocali1 = trunc i64 %cusan_isLocal69 to i1, !dbg !41
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !41
  %cusan_tagPart72 = lshr i64 %cusan_ptrInt, %cusan_dynOff71, !dbg !41
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !41
  %cusan_alignMask = shl i64 8, %cusan_tag73, !dbg !41
  %cusan_alignMask74 = sub i64 %cusan_alignMask, 1, !dbg !41
  %cusan_alignMask75 = xor i64 %cusan_alignMask74, -1, !dbg !41
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask75, !dbg !41
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !41
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !41
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !41
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !41
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !41
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !41
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !41
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !41
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr, !dbg !41
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !41
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn80, label %mem.cont81, !dbg !41, !prof !18

mem.cont81:                                       ; preds = %cusan_warn80, %35
  %38 = load float, ptr %cusan_rawPtr, align 4, !dbg !41, !tbaa !42, !cusan_instrumented !13
  %39 = sext i32 %24 to i64, !dbg !46
  %40 = getelementptr inbounds float, ptr %4, i64 %39, !dbg !46
  %cusan_origPtrInt3 = ptrtoint ptr %4 to i64, !dbg !47
  %cusan_gepPtrInt4 = ptrtoint ptr %40 to i64, !dbg !47
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !47
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !47
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !47
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !47
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !47
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !47
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !47
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !47
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !47
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !47
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !47
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !47
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !47
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !47
  %cusan_ptrInt82 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !47
  %cusan_isInvalidPtr83 = icmp uge i64 %cusan_ptrInt82, -9223372036854775808, !dbg !47
  %cusan_rawPtrInt84 = and i64 %cusan_ptrInt82, -1152640029630136321, !dbg !47
  %cusan_rawPtr85 = inttoptr i64 %cusan_rawPtrInt84 to ptr, !dbg !47
  %cusan_isLocalShifted86 = lshr i64 %cusan_ptrInt82, 48, !dbg !47
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1, !dbg !47
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8, !dbg !47
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41, !dbg !47
  %cusan_ptrEpoch90 = lshr i64 %cusan_ptrInt82, 54, !dbg !47
  %cusan_ptrEpochCast91 = trunc i64 %cusan_ptrEpoch90 to i8, !dbg !47
  %cusan_isEpochInvalid92 = icmp ugt i8 %cusan_ptrEpochCast91, %cusan_epochRem, !dbg !47
  %cusan_isLocali193 = trunc i64 %cusan_isLocal87 to i1, !dbg !47
  %cusan_isEpochInvalidOrPtr94 = and i1 %cusan_isEpochInvalid92, %cusan_isLocali193, !dbg !47
  %cusan_tagPart95 = lshr i64 %cusan_ptrInt82, %cusan_dynOff89, !dbg !47
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !47
  %cusan_alignMask97 = shl i64 8, %cusan_tag96, !dbg !47
  %cusan_alignMask98 = sub i64 %cusan_alignMask97, 1, !dbg !47
  %cusan_alignMask99 = xor i64 %cusan_alignMask98, -1, !dbg !47
  %cusan_alignedPtrInt100 = and i64 %cusan_rawPtrInt84, %cusan_alignMask99, !dbg !47
  %cusan_alignedPtr101 = inttoptr i64 %cusan_alignedPtrInt100 to ptr, !dbg !47
  %cusan_exactSize102 = load i64, ptr %cusan_alignedPtr101, align 8, !dbg !47
  %cusan_bound103 = add i64 %cusan_rawPtrInt84, 4, !dbg !47
  %cusan_sizeBound104 = add i64 %cusan_alignedPtrInt100, %cusan_exactSize102, !dbg !47
  %cusan_isInvalid105 = icmp ugt i64 %cusan_bound103, %cusan_sizeBound104, !dbg !47
  %cusan_accessOff106 = sub i64 %cusan_rawPtrInt84, %cusan_alignedPtrInt100, !dbg !47
  %cusan_isInvalidLeft107 = icmp slt i64 %cusan_accessOff106, 8, !dbg !47
  %cusan_isInvalid108 = or i1 %cusan_isInvalid105, %cusan_isInvalidLeft107, !dbg !47
  %cusan_isInvalidFinal109 = or i1 %cusan_isInvalid108, %cusan_isInvalidPtr83, !dbg !47
  %cusan_isInvalidOrEpoch110 = or i1 %cusan_isInvalidFinal109, %cusan_isEpochInvalidOrPtr94, !dbg !47
  br i1 %cusan_isInvalidOrEpoch110, label %cusan_warn111, label %mem.cont112, !dbg !47, !prof !18

mem.cont112:                                      ; preds = %cusan_warn111, %mem.cont81
  store float %38, ptr %cusan_rawPtr85, align 4, !dbg !47, !tbaa !42, !cusan_instrumented !13
  br label %57, !dbg !48

41:                                               ; preds = %33
  %42 = mul nuw nsw i32 %29, 20480, !dbg !49
  %43 = add nsw i32 %42, %24, !dbg !50
  %44 = sext i32 %43 to i64, !dbg !51
  %45 = getelementptr inbounds float, ptr %4, i64 %44, !dbg !51
  %cusan_origPtrInt19 = ptrtoint ptr %4 to i64, !dbg !51
  %cusan_gepPtrInt20 = ptrtoint ptr %45 to i64, !dbg !51
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !51
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !51
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !51
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !51
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !51
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !51
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !51
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !51
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !51
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !51
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !51
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !51
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !51
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !51
  %cusan_ptrInt113 = ptrtoint ptr %45 to i64, !dbg !51
  %cusan_isInvalidPtr114 = icmp uge i64 %cusan_ptrInt113, -9223372036854775808, !dbg !51
  %cusan_rawPtrInt115 = and i64 %cusan_ptrInt113, -1152640029630136321, !dbg !51
  %cusan_rawPtr116 = inttoptr i64 %cusan_rawPtrInt115 to ptr, !dbg !51
  %cusan_isLocalShifted117 = lshr i64 %cusan_ptrInt113, 48, !dbg !51
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !51
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !51
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !51
  %cusan_ptrEpoch121 = lshr i64 %cusan_ptrInt113, 54, !dbg !51
  %cusan_ptrEpochCast122 = trunc i64 %cusan_ptrEpoch121 to i8, !dbg !51
  %cusan_isEpochInvalid123 = icmp ugt i8 %cusan_ptrEpochCast122, %cusan_epochRem, !dbg !51
  %cusan_isLocali1124 = trunc i64 %cusan_isLocal118 to i1, !dbg !51
  %cusan_isEpochInvalidOrPtr125 = and i1 %cusan_isEpochInvalid123, %cusan_isLocali1124, !dbg !51
  %cusan_tagPart126 = lshr i64 %cusan_ptrInt113, %cusan_dynOff120, !dbg !51
  %cusan_tag127 = and i64 %cusan_tagPart126, 63, !dbg !51
  %cusan_alignMask128 = shl i64 8, %cusan_tag127, !dbg !51
  %cusan_alignMask129 = sub i64 %cusan_alignMask128, 1, !dbg !51
  %cusan_alignMask130 = xor i64 %cusan_alignMask129, -1, !dbg !51
  %cusan_alignedPtrInt131 = and i64 %cusan_rawPtrInt115, %cusan_alignMask130, !dbg !51
  %cusan_alignedPtr132 = inttoptr i64 %cusan_alignedPtrInt131 to ptr, !dbg !51
  %cusan_exactSize133 = load i64, ptr %cusan_alignedPtr132, align 8, !dbg !51
  %cusan_bound134 = add i64 %cusan_rawPtrInt115, 4, !dbg !51
  %cusan_sizeBound135 = add i64 %cusan_alignedPtrInt131, %cusan_exactSize133, !dbg !51
  %cusan_isInvalid136 = icmp ugt i64 %cusan_bound134, %cusan_sizeBound135, !dbg !51
  %cusan_accessOff137 = sub i64 %cusan_rawPtrInt115, %cusan_alignedPtrInt131, !dbg !51
  %cusan_isInvalidLeft138 = icmp slt i64 %cusan_accessOff137, 8, !dbg !51
  %cusan_isInvalid139 = or i1 %cusan_isInvalid136, %cusan_isInvalidLeft138, !dbg !51
  %cusan_isInvalidFinal140 = or i1 %cusan_isInvalid139, %cusan_isInvalidPtr114, !dbg !51
  %cusan_isInvalidOrEpoch141 = or i1 %cusan_isInvalidFinal140, %cusan_isEpochInvalidOrPtr125, !dbg !51
  br i1 %cusan_isInvalidOrEpoch141, label %cusan_warn142, label %mem.cont143, !dbg !51, !prof !18

mem.cont143:                                      ; preds = %cusan_warn142, %41
  %46 = load float, ptr %cusan_rawPtr116, align 4, !dbg !51, !tbaa !42, !cusan_instrumented !13
  %47 = getelementptr inbounds float, ptr %5, i64 %44, !dbg !52
  %cusan_origPtrInt35 = ptrtoint ptr %5 to i64, !dbg !52
  %cusan_gepPtrInt36 = ptrtoint ptr %47 to i64, !dbg !52
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !52
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !52
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !52
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !52
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !52
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !52
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !52
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !52
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !52
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !52
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !52
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !52
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !52
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !52
  %cusan_ptrInt144 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !52
  %cusan_isInvalidPtr145 = icmp uge i64 %cusan_ptrInt144, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt146 = and i64 %cusan_ptrInt144, -1152640029630136321, !dbg !52
  %cusan_rawPtr147 = inttoptr i64 %cusan_rawPtrInt146 to ptr, !dbg !52
  %cusan_isLocalShifted148 = lshr i64 %cusan_ptrInt144, 48, !dbg !52
  %cusan_isLocal149 = and i64 %cusan_isLocalShifted148, 1, !dbg !52
  %cusan_dynOff150 = mul i64 %cusan_isLocal149, 8, !dbg !52
  %cusan_dynOff151 = add i64 %cusan_dynOff150, 41, !dbg !52
  %cusan_ptrEpoch152 = lshr i64 %cusan_ptrInt144, 54, !dbg !52
  %cusan_ptrEpochCast153 = trunc i64 %cusan_ptrEpoch152 to i8, !dbg !52
  %cusan_isEpochInvalid154 = icmp ugt i8 %cusan_ptrEpochCast153, %cusan_epochRem, !dbg !52
  %cusan_isLocali1155 = trunc i64 %cusan_isLocal149 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr156 = and i1 %cusan_isEpochInvalid154, %cusan_isLocali1155, !dbg !52
  %cusan_tagPart157 = lshr i64 %cusan_ptrInt144, %cusan_dynOff151, !dbg !52
  %cusan_tag158 = and i64 %cusan_tagPart157, 63, !dbg !52
  %cusan_alignMask159 = shl i64 8, %cusan_tag158, !dbg !52
  %cusan_alignMask160 = sub i64 %cusan_alignMask159, 1, !dbg !52
  %cusan_alignMask161 = xor i64 %cusan_alignMask160, -1, !dbg !52
  %cusan_alignedPtrInt162 = and i64 %cusan_rawPtrInt146, %cusan_alignMask161, !dbg !52
  %cusan_alignedPtr163 = inttoptr i64 %cusan_alignedPtrInt162 to ptr, !dbg !52
  %cusan_exactSize164 = load i64, ptr %cusan_alignedPtr163, align 8, !dbg !52
  %cusan_bound165 = add i64 %cusan_rawPtrInt146, 4, !dbg !52
  %cusan_sizeBound166 = add i64 %cusan_alignedPtrInt162, %cusan_exactSize164, !dbg !52
  %cusan_isInvalid167 = icmp ugt i64 %cusan_bound165, %cusan_sizeBound166, !dbg !52
  %cusan_accessOff168 = sub i64 %cusan_rawPtrInt146, %cusan_alignedPtrInt162, !dbg !52
  %cusan_isInvalidLeft169 = icmp slt i64 %cusan_accessOff168, 8, !dbg !52
  %cusan_isInvalid170 = or i1 %cusan_isInvalid167, %cusan_isInvalidLeft169, !dbg !52
  %cusan_isInvalidFinal171 = or i1 %cusan_isInvalid170, %cusan_isInvalidPtr145, !dbg !52
  %cusan_isInvalidOrEpoch172 = or i1 %cusan_isInvalidFinal171, %cusan_isEpochInvalidOrPtr156, !dbg !52
  br i1 %cusan_isInvalidOrEpoch172, label %cusan_warn173, label %mem.cont174, !dbg !52, !prof !18

mem.cont174:                                      ; preds = %cusan_warn173, %mem.cont143
  %48 = load float, ptr %cusan_rawPtr147, align 4, !dbg !52, !tbaa !42, !cusan_instrumented !13
  %49 = add i32 %24, -20480, !dbg !53
  %50 = add i32 %49, %42, !dbg !54
  %51 = sext i32 %50 to i64, !dbg !55
  %52 = getelementptr inbounds float, ptr %5, i64 %51, !dbg !55
  %cusan_origPtrInt51 = ptrtoint ptr %5 to i64, !dbg !55
  %cusan_gepPtrInt52 = ptrtoint ptr %52 to i64, !dbg !55
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !55
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !55
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !55
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !55
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !55
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !55
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !55
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !55
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !55
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !55
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !55
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !55
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !55
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !55
  %cusan_ptrInt175 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !55
  %cusan_isInvalidPtr176 = icmp uge i64 %cusan_ptrInt175, -9223372036854775808, !dbg !55
  %cusan_rawPtrInt177 = and i64 %cusan_ptrInt175, -1152640029630136321, !dbg !55
  %cusan_rawPtr178 = inttoptr i64 %cusan_rawPtrInt177 to ptr, !dbg !55
  %cusan_isLocalShifted179 = lshr i64 %cusan_ptrInt175, 48, !dbg !55
  %cusan_isLocal180 = and i64 %cusan_isLocalShifted179, 1, !dbg !55
  %cusan_dynOff181 = mul i64 %cusan_isLocal180, 8, !dbg !55
  %cusan_dynOff182 = add i64 %cusan_dynOff181, 41, !dbg !55
  %cusan_ptrEpoch183 = lshr i64 %cusan_ptrInt175, 54, !dbg !55
  %cusan_ptrEpochCast184 = trunc i64 %cusan_ptrEpoch183 to i8, !dbg !55
  %cusan_isEpochInvalid185 = icmp ugt i8 %cusan_ptrEpochCast184, %cusan_epochRem, !dbg !55
  %cusan_isLocali1186 = trunc i64 %cusan_isLocal180 to i1, !dbg !55
  %cusan_isEpochInvalidOrPtr187 = and i1 %cusan_isEpochInvalid185, %cusan_isLocali1186, !dbg !55
  %cusan_tagPart188 = lshr i64 %cusan_ptrInt175, %cusan_dynOff182, !dbg !55
  %cusan_tag189 = and i64 %cusan_tagPart188, 63, !dbg !55
  %cusan_alignMask190 = shl i64 8, %cusan_tag189, !dbg !55
  %cusan_alignMask191 = sub i64 %cusan_alignMask190, 1, !dbg !55
  %cusan_alignMask192 = xor i64 %cusan_alignMask191, -1, !dbg !55
  %cusan_alignedPtrInt193 = and i64 %cusan_rawPtrInt177, %cusan_alignMask192, !dbg !55
  %cusan_alignedPtr194 = inttoptr i64 %cusan_alignedPtrInt193 to ptr, !dbg !55
  %cusan_exactSize195 = load i64, ptr %cusan_alignedPtr194, align 8, !dbg !55
  %cusan_bound196 = add i64 %cusan_rawPtrInt177, 4, !dbg !55
  %cusan_sizeBound197 = add i64 %cusan_alignedPtrInt193, %cusan_exactSize195, !dbg !55
  %cusan_isInvalid198 = icmp ugt i64 %cusan_bound196, %cusan_sizeBound197, !dbg !55
  %cusan_accessOff199 = sub i64 %cusan_rawPtrInt177, %cusan_alignedPtrInt193, !dbg !55
  %cusan_isInvalidLeft200 = icmp slt i64 %cusan_accessOff199, 8, !dbg !55
  %cusan_isInvalid201 = or i1 %cusan_isInvalid198, %cusan_isInvalidLeft200, !dbg !55
  %cusan_isInvalidFinal202 = or i1 %cusan_isInvalid201, %cusan_isInvalidPtr176, !dbg !55
  %cusan_isInvalidOrEpoch203 = or i1 %cusan_isInvalidFinal202, %cusan_isEpochInvalidOrPtr187, !dbg !55
  br i1 %cusan_isInvalidOrEpoch203, label %cusan_warn204, label %mem.cont205, !dbg !55, !prof !18

mem.cont205:                                      ; preds = %cusan_warn204, %mem.cont174
  %53 = load float, ptr %cusan_rawPtr178, align 4, !dbg !55, !tbaa !42, !cusan_instrumented !13
  %54 = fsub contract float %48, %53, !dbg !56
  %55 = fmul contract float %54, 5.000000e-01, !dbg !57
  %56 = fsub contract float %46, %55, !dbg !58
  %cusan_ptrInt206 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !59
  %cusan_isInvalidPtr207 = icmp uge i64 %cusan_ptrInt206, -9223372036854775808, !dbg !59
  %cusan_rawPtrInt208 = and i64 %cusan_ptrInt206, -1152640029630136321, !dbg !59
  %cusan_rawPtr209 = inttoptr i64 %cusan_rawPtrInt208 to ptr, !dbg !59
  %cusan_isLocalShifted210 = lshr i64 %cusan_ptrInt206, 48, !dbg !59
  %cusan_isLocal211 = and i64 %cusan_isLocalShifted210, 1, !dbg !59
  %cusan_dynOff212 = mul i64 %cusan_isLocal211, 8, !dbg !59
  %cusan_dynOff213 = add i64 %cusan_dynOff212, 41, !dbg !59
  %cusan_ptrEpoch214 = lshr i64 %cusan_ptrInt206, 54, !dbg !59
  %cusan_ptrEpochCast215 = trunc i64 %cusan_ptrEpoch214 to i8, !dbg !59
  %cusan_isEpochInvalid216 = icmp ugt i8 %cusan_ptrEpochCast215, %cusan_epochRem, !dbg !59
  %cusan_isLocali1217 = trunc i64 %cusan_isLocal211 to i1, !dbg !59
  %cusan_isEpochInvalidOrPtr218 = and i1 %cusan_isEpochInvalid216, %cusan_isLocali1217, !dbg !59
  %cusan_tagPart219 = lshr i64 %cusan_ptrInt206, %cusan_dynOff213, !dbg !59
  %cusan_tag220 = and i64 %cusan_tagPart219, 63, !dbg !59
  %cusan_alignMask221 = shl i64 8, %cusan_tag220, !dbg !59
  %cusan_alignMask222 = sub i64 %cusan_alignMask221, 1, !dbg !59
  %cusan_alignMask223 = xor i64 %cusan_alignMask222, -1, !dbg !59
  %cusan_alignedPtrInt224 = and i64 %cusan_rawPtrInt208, %cusan_alignMask223, !dbg !59
  %cusan_alignedPtr225 = inttoptr i64 %cusan_alignedPtrInt224 to ptr, !dbg !59
  %cusan_exactSize226 = load i64, ptr %cusan_alignedPtr225, align 8, !dbg !59
  %cusan_bound227 = add i64 %cusan_rawPtrInt208, 4, !dbg !59
  %cusan_sizeBound228 = add i64 %cusan_alignedPtrInt224, %cusan_exactSize226, !dbg !59
  %cusan_isInvalid229 = icmp ugt i64 %cusan_bound227, %cusan_sizeBound228, !dbg !59
  %cusan_accessOff230 = sub i64 %cusan_rawPtrInt208, %cusan_alignedPtrInt224, !dbg !59
  %cusan_isInvalidLeft231 = icmp slt i64 %cusan_accessOff230, 8, !dbg !59
  %cusan_isInvalid232 = or i1 %cusan_isInvalid229, %cusan_isInvalidLeft231, !dbg !59
  %cusan_isInvalidFinal233 = or i1 %cusan_isInvalid232, %cusan_isInvalidPtr207, !dbg !59
  %cusan_isInvalidOrEpoch234 = or i1 %cusan_isInvalidFinal233, %cusan_isEpochInvalidOrPtr218, !dbg !59
  br i1 %cusan_isInvalidOrEpoch234, label %cusan_warn235, label %mem.cont236, !dbg !59, !prof !18

mem.cont236:                                      ; preds = %cusan_warn235, %mem.cont205
  store float %56, ptr %cusan_rawPtr209, align 4, !dbg !59, !tbaa !42, !cusan_instrumented !13
  br label %57

57:                                               ; preds = %mem.cont236, %mem.cont112, %mem.cont
  ret void, !dbg !60

cusan_warn:                                       ; preds = %7
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn80:                                     ; preds = %35
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !41, !cusan_instrumented !13
  br label %mem.cont81, !dbg !41

cusan_warn111:                                    ; preds = %mem.cont81
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !47, !cusan_instrumented !13
  br label %mem.cont112, !dbg !47

cusan_warn142:                                    ; preds = %41
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !13
  br label %mem.cont143, !dbg !51

cusan_warn173:                                    ; preds = %mem.cont143
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !13
  br label %mem.cont174, !dbg !52

cusan_warn204:                                    ; preds = %mem.cont174
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !55, !cusan_instrumented !13
  br label %mem.cont205, !dbg !55

cusan_warn235:                                    ; preds = %mem.cont205
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !13
  br label %mem.cont236, !dbg !59
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17fdtd_step2_kerneliiPfS_S_i(i32 noundef %0, i32 noundef %1, ptr noundef captures(none) %2, ptr noundef readnone captures(none) %3, ptr noundef readonly captures(none) %4, i32 noundef %5) local_unnamed_addr #0 !dbg !61 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !62
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !62
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !62
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !62
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !62
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !62
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !62
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !62
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !62
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !62
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !62
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !62
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !62
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !62
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !62
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !62
  %9 = add i32 %8, %7, !dbg !62
  %10 = add i32 %cusan_tid_x, %9, !dbg !62
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !62
  %12 = mul i32 %cusan_blk_z, %11, !dbg !62
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !62
  %14 = add i32 %13, %12, !dbg !62
  %15 = add i32 %cusan_blk_x, %14, !dbg !62
  %16 = mul i32 %15, %blockSize, !dbg !62
  %17 = add i32 %10, %16, !dbg !62
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !62
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !62
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !62
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !62
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !62
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !62
  %18 = add i64 %cusan_lowerV, 1, !dbg !62
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !62
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !62
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !62
  %cusan_isInvalid35 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !62
  br i1 %cusan_isInvalid35, label %cusan_warn, label %mem.cont, !dbg !62, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !62
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !62
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !62
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !62
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !64
  %21 = mul i32 %19, %20, !dbg !66
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !67
  %23 = add i32 %21, %22, !dbg !69
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !70
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !72
  %26 = mul nuw nsw i32 %24, %25, !dbg !74
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !75
  %28 = add nuw nsw i32 %26, %27, !dbg !77
  %29 = icmp slt i32 %28, %0, !dbg !78
  br i1 %29, label %30, label %50, !dbg !79

30:                                               ; preds = %mem.cont
  %31 = icmp slt i32 %23, %1, !dbg !80
  %32 = icmp sgt i32 %23, 0
  %33 = and i1 %32, %31, !dbg !81
  br i1 %33, label %34, label %50, !dbg !81

34:                                               ; preds = %30
  %35 = mul nuw nsw i32 %28, 20480, !dbg !82
  %36 = add nuw nsw i32 %35, %23, !dbg !83
  %37 = zext nneg i32 %36 to i64, !dbg !84
  %38 = getelementptr inbounds nuw float, ptr %2, i64 %37, !dbg !84
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !84
  %cusan_gepPtrInt = ptrtoint ptr %38 to i64, !dbg !84
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !84
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !84
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !84
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !84
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !84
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
  %cusan_isLocalShifted36 = lshr i64 %cusan_ptrInt, 48, !dbg !84
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !84
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !84
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !84
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !84
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !84
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !84
  %cusan_isLocali1 = trunc i64 %cusan_isLocal37 to i1, !dbg !84
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !84
  %cusan_tagPart40 = lshr i64 %cusan_ptrInt, %cusan_dynOff39, !dbg !84
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !84
  %cusan_alignMask = shl i64 8, %cusan_tag41, !dbg !84
  %cusan_alignMask42 = sub i64 %cusan_alignMask, 1, !dbg !84
  %cusan_alignMask43 = xor i64 %cusan_alignMask42, -1, !dbg !84
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask43, !dbg !84
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !84
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !84
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !84
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !84
  %cusan_isInvalid44 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !84
  %cusan_accessOff45 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !84
  %cusan_isInvalidLeft46 = icmp slt i64 %cusan_accessOff45, 8, !dbg !84
  %cusan_isInvalid47 = or i1 %cusan_isInvalid44, %cusan_isInvalidLeft46, !dbg !84
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid47, %cusan_isInvalidPtr, !dbg !84
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !84
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn48, label %mem.cont49, !dbg !84, !prof !18

mem.cont49:                                       ; preds = %cusan_warn48, %34
  %39 = load float, ptr %cusan_rawPtr, align 4, !dbg !84, !tbaa !42, !cusan_instrumented !13
  %40 = getelementptr inbounds nuw float, ptr %4, i64 %37, !dbg !85
  %cusan_origPtrInt3 = ptrtoint ptr %4 to i64, !dbg !85
  %cusan_gepPtrInt4 = ptrtoint ptr %40 to i64, !dbg !85
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !85
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !85
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !85
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !85
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !85
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !85
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !85
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !85
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !85
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !85
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !85
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !85
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !85
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !85
  %cusan_ptrInt50 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !85
  %cusan_isInvalidPtr51 = icmp uge i64 %cusan_ptrInt50, -9223372036854775808, !dbg !85
  %cusan_rawPtrInt52 = and i64 %cusan_ptrInt50, -1152640029630136321, !dbg !85
  %cusan_rawPtr53 = inttoptr i64 %cusan_rawPtrInt52 to ptr, !dbg !85
  %cusan_isLocalShifted54 = lshr i64 %cusan_ptrInt50, 48, !dbg !85
  %cusan_isLocal55 = and i64 %cusan_isLocalShifted54, 1, !dbg !85
  %cusan_dynOff56 = mul i64 %cusan_isLocal55, 8, !dbg !85
  %cusan_dynOff57 = add i64 %cusan_dynOff56, 41, !dbg !85
  %cusan_ptrEpoch58 = lshr i64 %cusan_ptrInt50, 54, !dbg !85
  %cusan_ptrEpochCast59 = trunc i64 %cusan_ptrEpoch58 to i8, !dbg !85
  %cusan_isEpochInvalid60 = icmp ugt i8 %cusan_ptrEpochCast59, %cusan_epochRem, !dbg !85
  %cusan_isLocali161 = trunc i64 %cusan_isLocal55 to i1, !dbg !85
  %cusan_isEpochInvalidOrPtr62 = and i1 %cusan_isEpochInvalid60, %cusan_isLocali161, !dbg !85
  %cusan_tagPart63 = lshr i64 %cusan_ptrInt50, %cusan_dynOff57, !dbg !85
  %cusan_tag64 = and i64 %cusan_tagPart63, 63, !dbg !85
  %cusan_alignMask65 = shl i64 8, %cusan_tag64, !dbg !85
  %cusan_alignMask66 = sub i64 %cusan_alignMask65, 1, !dbg !85
  %cusan_alignMask67 = xor i64 %cusan_alignMask66, -1, !dbg !85
  %cusan_alignedPtrInt68 = and i64 %cusan_rawPtrInt52, %cusan_alignMask67, !dbg !85
  %cusan_alignedPtr69 = inttoptr i64 %cusan_alignedPtrInt68 to ptr, !dbg !85
  %cusan_exactSize70 = load i64, ptr %cusan_alignedPtr69, align 8, !dbg !85
  %cusan_bound71 = add i64 %cusan_rawPtrInt52, 4, !dbg !85
  %cusan_sizeBound72 = add i64 %cusan_alignedPtrInt68, %cusan_exactSize70, !dbg !85
  %cusan_isInvalid73 = icmp ugt i64 %cusan_bound71, %cusan_sizeBound72, !dbg !85
  %cusan_accessOff74 = sub i64 %cusan_rawPtrInt52, %cusan_alignedPtrInt68, !dbg !85
  %cusan_isInvalidLeft75 = icmp slt i64 %cusan_accessOff74, 8, !dbg !85
  %cusan_isInvalid76 = or i1 %cusan_isInvalid73, %cusan_isInvalidLeft75, !dbg !85
  %cusan_isInvalidFinal77 = or i1 %cusan_isInvalid76, %cusan_isInvalidPtr51, !dbg !85
  %cusan_isInvalidOrEpoch78 = or i1 %cusan_isInvalidFinal77, %cusan_isEpochInvalidOrPtr62, !dbg !85
  br i1 %cusan_isInvalidOrEpoch78, label %cusan_warn79, label %mem.cont80, !dbg !85, !prof !18

mem.cont80:                                       ; preds = %cusan_warn79, %mem.cont49
  %41 = load float, ptr %cusan_rawPtr53, align 4, !dbg !85, !tbaa !42, !cusan_instrumented !13
  %42 = add nsw i32 %23, -1, !dbg !86
  %43 = add nuw nsw i32 %42, %35, !dbg !87
  %44 = zext nneg i32 %43 to i64, !dbg !88
  %45 = getelementptr inbounds nuw float, ptr %4, i64 %44, !dbg !88
  %cusan_origPtrInt19 = ptrtoint ptr %4 to i64, !dbg !88
  %cusan_gepPtrInt20 = ptrtoint ptr %45 to i64, !dbg !88
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !88
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !88
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !88
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !88
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !88
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !88
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !88
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !88
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !88
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !88
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !88
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !88
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !88
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !88
  %cusan_ptrInt81 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !88
  %cusan_isInvalidPtr82 = icmp uge i64 %cusan_ptrInt81, -9223372036854775808, !dbg !88
  %cusan_rawPtrInt83 = and i64 %cusan_ptrInt81, -1152640029630136321, !dbg !88
  %cusan_rawPtr84 = inttoptr i64 %cusan_rawPtrInt83 to ptr, !dbg !88
  %cusan_isLocalShifted85 = lshr i64 %cusan_ptrInt81, 48, !dbg !88
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !88
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !88
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !88
  %cusan_ptrEpoch89 = lshr i64 %cusan_ptrInt81, 54, !dbg !88
  %cusan_ptrEpochCast90 = trunc i64 %cusan_ptrEpoch89 to i8, !dbg !88
  %cusan_isEpochInvalid91 = icmp ugt i8 %cusan_ptrEpochCast90, %cusan_epochRem, !dbg !88
  %cusan_isLocali192 = trunc i64 %cusan_isLocal86 to i1, !dbg !88
  %cusan_isEpochInvalidOrPtr93 = and i1 %cusan_isEpochInvalid91, %cusan_isLocali192, !dbg !88
  %cusan_tagPart94 = lshr i64 %cusan_ptrInt81, %cusan_dynOff88, !dbg !88
  %cusan_tag95 = and i64 %cusan_tagPart94, 63, !dbg !88
  %cusan_alignMask96 = shl i64 8, %cusan_tag95, !dbg !88
  %cusan_alignMask97 = sub i64 %cusan_alignMask96, 1, !dbg !88
  %cusan_alignMask98 = xor i64 %cusan_alignMask97, -1, !dbg !88
  %cusan_alignedPtrInt99 = and i64 %cusan_rawPtrInt83, %cusan_alignMask98, !dbg !88
  %cusan_alignedPtr100 = inttoptr i64 %cusan_alignedPtrInt99 to ptr, !dbg !88
  %cusan_exactSize101 = load i64, ptr %cusan_alignedPtr100, align 8, !dbg !88
  %cusan_bound102 = add i64 %cusan_rawPtrInt83, 4, !dbg !88
  %cusan_sizeBound103 = add i64 %cusan_alignedPtrInt99, %cusan_exactSize101, !dbg !88
  %cusan_isInvalid104 = icmp ugt i64 %cusan_bound102, %cusan_sizeBound103, !dbg !88
  %cusan_accessOff105 = sub i64 %cusan_rawPtrInt83, %cusan_alignedPtrInt99, !dbg !88
  %cusan_isInvalidLeft106 = icmp slt i64 %cusan_accessOff105, 8, !dbg !88
  %cusan_isInvalid107 = or i1 %cusan_isInvalid104, %cusan_isInvalidLeft106, !dbg !88
  %cusan_isInvalidFinal108 = or i1 %cusan_isInvalid107, %cusan_isInvalidPtr82, !dbg !88
  %cusan_isInvalidOrEpoch109 = or i1 %cusan_isInvalidFinal108, %cusan_isEpochInvalidOrPtr93, !dbg !88
  br i1 %cusan_isInvalidOrEpoch109, label %cusan_warn110, label %mem.cont111, !dbg !88, !prof !18

mem.cont111:                                      ; preds = %cusan_warn110, %mem.cont80
  %46 = load float, ptr %cusan_rawPtr84, align 4, !dbg !88, !tbaa !42, !cusan_instrumented !13
  %47 = fsub contract float %41, %46, !dbg !89
  %48 = fmul contract float %47, 5.000000e-01, !dbg !90
  %49 = fsub contract float %39, %48, !dbg !91
  %cusan_ptrInt112 = ptrtoint ptr %cusan_newGEP to i64, !dbg !92
  %cusan_isInvalidPtr113 = icmp uge i64 %cusan_ptrInt112, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt114 = and i64 %cusan_ptrInt112, -1152640029630136321, !dbg !92
  %cusan_rawPtr115 = inttoptr i64 %cusan_rawPtrInt114 to ptr, !dbg !92
  %cusan_isLocalShifted116 = lshr i64 %cusan_ptrInt112, 48, !dbg !92
  %cusan_isLocal117 = and i64 %cusan_isLocalShifted116, 1, !dbg !92
  %cusan_dynOff118 = mul i64 %cusan_isLocal117, 8, !dbg !92
  %cusan_dynOff119 = add i64 %cusan_dynOff118, 41, !dbg !92
  %cusan_ptrEpoch120 = lshr i64 %cusan_ptrInt112, 54, !dbg !92
  %cusan_ptrEpochCast121 = trunc i64 %cusan_ptrEpoch120 to i8, !dbg !92
  %cusan_isEpochInvalid122 = icmp ugt i8 %cusan_ptrEpochCast121, %cusan_epochRem, !dbg !92
  %cusan_isLocali1123 = trunc i64 %cusan_isLocal117 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr124 = and i1 %cusan_isEpochInvalid122, %cusan_isLocali1123, !dbg !92
  %cusan_tagPart125 = lshr i64 %cusan_ptrInt112, %cusan_dynOff119, !dbg !92
  %cusan_tag126 = and i64 %cusan_tagPart125, 63, !dbg !92
  %cusan_alignMask127 = shl i64 8, %cusan_tag126, !dbg !92
  %cusan_alignMask128 = sub i64 %cusan_alignMask127, 1, !dbg !92
  %cusan_alignMask129 = xor i64 %cusan_alignMask128, -1, !dbg !92
  %cusan_alignedPtrInt130 = and i64 %cusan_rawPtrInt114, %cusan_alignMask129, !dbg !92
  %cusan_alignedPtr131 = inttoptr i64 %cusan_alignedPtrInt130 to ptr, !dbg !92
  %cusan_exactSize132 = load i64, ptr %cusan_alignedPtr131, align 8, !dbg !92
  %cusan_bound133 = add i64 %cusan_rawPtrInt114, 4, !dbg !92
  %cusan_sizeBound134 = add i64 %cusan_alignedPtrInt130, %cusan_exactSize132, !dbg !92
  %cusan_isInvalid135 = icmp ugt i64 %cusan_bound133, %cusan_sizeBound134, !dbg !92
  %cusan_accessOff136 = sub i64 %cusan_rawPtrInt114, %cusan_alignedPtrInt130, !dbg !92
  %cusan_isInvalidLeft137 = icmp slt i64 %cusan_accessOff136, 8, !dbg !92
  %cusan_isInvalid138 = or i1 %cusan_isInvalid135, %cusan_isInvalidLeft137, !dbg !92
  %cusan_isInvalidFinal139 = or i1 %cusan_isInvalid138, %cusan_isInvalidPtr113, !dbg !92
  %cusan_isInvalidOrEpoch140 = or i1 %cusan_isInvalidFinal139, %cusan_isEpochInvalidOrPtr124, !dbg !92
  br i1 %cusan_isInvalidOrEpoch140, label %cusan_warn141, label %mem.cont142, !dbg !92, !prof !18

mem.cont142:                                      ; preds = %cusan_warn141, %mem.cont111
  store float %49, ptr %cusan_rawPtr115, align 4, !dbg !92, !tbaa !42, !cusan_instrumented !13
  br label %50, !dbg !93

50:                                               ; preds = %mem.cont142, %30, %mem.cont
  ret void, !dbg !94

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !62, !cusan_instrumented !13
  br label %mem.cont, !dbg !62

cusan_warn48:                                     ; preds = %34
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont49, !dbg !84

cusan_warn79:                                     ; preds = %mem.cont49
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont80, !dbg !85

cusan_warn110:                                    ; preds = %mem.cont80
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !13
  br label %mem.cont111, !dbg !88

cusan_warn141:                                    ; preds = %mem.cont111
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont142, !dbg !92
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17fdtd_step3_kerneliiPfS_S_i(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef captures(none) %4, i32 noundef %5) local_unnamed_addr #0 !dbg !95 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !96
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !96
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !96
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !96
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !96
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !96
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !96
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !96
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !96
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !96
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !96
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !96
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !96
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !96
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !96
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !96
  %9 = add i32 %8, %7, !dbg !96
  %10 = add i32 %cusan_tid_x, %9, !dbg !96
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !96
  %12 = mul i32 %cusan_blk_z, %11, !dbg !96
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !96
  %14 = add i32 %13, %12, !dbg !96
  %15 = add i32 %cusan_blk_x, %14, !dbg !96
  %16 = mul i32 %15, %blockSize, !dbg !96
  %17 = add i32 %10, %16, !dbg !96
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !96
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !96
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !96
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !96
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !96
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !96
  %18 = add i64 %cusan_lowerV, 1, !dbg !96
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !96
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !96
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !96
  %cusan_isInvalid67 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !96
  br i1 %cusan_isInvalid67, label %cusan_warn, label %mem.cont, !dbg !96, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !96
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !96
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !96
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !96
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !98
  %21 = mul i32 %19, %20, !dbg !100
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !101
  %23 = add i32 %21, %22, !dbg !103
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !104
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !106
  %26 = mul nuw nsw i32 %24, %25, !dbg !108
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !109
  %28 = add nuw nsw i32 %26, %27, !dbg !111
  %29 = add nsw i32 %0, -1, !dbg !112
  %30 = icmp slt i32 %28, %29, !dbg !113
  %31 = add nsw i32 %1, -1
  %32 = icmp slt i32 %23, %31
  %33 = select i1 %30, i1 %32, i1 false, !dbg !114
  br i1 %33, label %34, label %59, !dbg !114

34:                                               ; preds = %mem.cont
  %35 = mul nuw nsw i32 %28, 20480, !dbg !115
  %36 = add nsw i32 %35, %23, !dbg !116
  %37 = sext i32 %36 to i64, !dbg !117
  %38 = getelementptr inbounds float, ptr %4, i64 %37, !dbg !117
  %cusan_origPtrInt = ptrtoint ptr %4 to i64, !dbg !117
  %cusan_gepPtrInt = ptrtoint ptr %38 to i64, !dbg !117
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !117
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !117
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !117
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !117
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !117
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !117
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !117
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !117
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !117
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !117
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !117
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !117
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !117
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !117
  %cusan_ptrInt = ptrtoint ptr %38 to i64, !dbg !117
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !117
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !117
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !117
  %cusan_isLocalShifted68 = lshr i64 %cusan_ptrInt, 48, !dbg !117
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !117
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !117
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !117
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !117
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !117
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !117
  %cusan_isLocali1 = trunc i64 %cusan_isLocal69 to i1, !dbg !117
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !117
  %cusan_tagPart72 = lshr i64 %cusan_ptrInt, %cusan_dynOff71, !dbg !117
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !117
  %cusan_alignMask = shl i64 8, %cusan_tag73, !dbg !117
  %cusan_alignMask74 = sub i64 %cusan_alignMask, 1, !dbg !117
  %cusan_alignMask75 = xor i64 %cusan_alignMask74, -1, !dbg !117
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask75, !dbg !117
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !117
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !117
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !117
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !117
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !117
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !117
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !117
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !117
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr, !dbg !117
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !117
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn80, label %mem.cont81, !dbg !117, !prof !18

mem.cont81:                                       ; preds = %cusan_warn80, %34
  %39 = load float, ptr %cusan_rawPtr, align 4, !dbg !117, !tbaa !42, !cusan_instrumented !13
  %40 = add nsw i32 %23, 1, !dbg !118
  %41 = add nsw i32 %40, %35, !dbg !119
  %42 = sext i32 %41 to i64, !dbg !120
  %43 = getelementptr inbounds float, ptr %2, i64 %42, !dbg !120
  %cusan_origPtrInt3 = ptrtoint ptr %2 to i64, !dbg !120
  %cusan_gepPtrInt4 = ptrtoint ptr %43 to i64, !dbg !120
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !120
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !120
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !120
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !120
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !120
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !120
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !120
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !120
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !120
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !120
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !120
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !120
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !120
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !120
  %cusan_ptrInt82 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !120
  %cusan_isInvalidPtr83 = icmp uge i64 %cusan_ptrInt82, -9223372036854775808, !dbg !120
  %cusan_rawPtrInt84 = and i64 %cusan_ptrInt82, -1152640029630136321, !dbg !120
  %cusan_rawPtr85 = inttoptr i64 %cusan_rawPtrInt84 to ptr, !dbg !120
  %cusan_isLocalShifted86 = lshr i64 %cusan_ptrInt82, 48, !dbg !120
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1, !dbg !120
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8, !dbg !120
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41, !dbg !120
  %cusan_ptrEpoch90 = lshr i64 %cusan_ptrInt82, 54, !dbg !120
  %cusan_ptrEpochCast91 = trunc i64 %cusan_ptrEpoch90 to i8, !dbg !120
  %cusan_isEpochInvalid92 = icmp ugt i8 %cusan_ptrEpochCast91, %cusan_epochRem, !dbg !120
  %cusan_isLocali193 = trunc i64 %cusan_isLocal87 to i1, !dbg !120
  %cusan_isEpochInvalidOrPtr94 = and i1 %cusan_isEpochInvalid92, %cusan_isLocali193, !dbg !120
  %cusan_tagPart95 = lshr i64 %cusan_ptrInt82, %cusan_dynOff89, !dbg !120
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !120
  %cusan_alignMask97 = shl i64 8, %cusan_tag96, !dbg !120
  %cusan_alignMask98 = sub i64 %cusan_alignMask97, 1, !dbg !120
  %cusan_alignMask99 = xor i64 %cusan_alignMask98, -1, !dbg !120
  %cusan_alignedPtrInt100 = and i64 %cusan_rawPtrInt84, %cusan_alignMask99, !dbg !120
  %cusan_alignedPtr101 = inttoptr i64 %cusan_alignedPtrInt100 to ptr, !dbg !120
  %cusan_exactSize102 = load i64, ptr %cusan_alignedPtr101, align 8, !dbg !120
  %cusan_bound103 = add i64 %cusan_rawPtrInt84, 4, !dbg !120
  %cusan_sizeBound104 = add i64 %cusan_alignedPtrInt100, %cusan_exactSize102, !dbg !120
  %cusan_isInvalid105 = icmp ugt i64 %cusan_bound103, %cusan_sizeBound104, !dbg !120
  %cusan_accessOff106 = sub i64 %cusan_rawPtrInt84, %cusan_alignedPtrInt100, !dbg !120
  %cusan_isInvalidLeft107 = icmp slt i64 %cusan_accessOff106, 8, !dbg !120
  %cusan_isInvalid108 = or i1 %cusan_isInvalid105, %cusan_isInvalidLeft107, !dbg !120
  %cusan_isInvalidFinal109 = or i1 %cusan_isInvalid108, %cusan_isInvalidPtr83, !dbg !120
  %cusan_isInvalidOrEpoch110 = or i1 %cusan_isInvalidFinal109, %cusan_isEpochInvalidOrPtr94, !dbg !120
  br i1 %cusan_isInvalidOrEpoch110, label %cusan_warn111, label %mem.cont112, !dbg !120, !prof !18

mem.cont112:                                      ; preds = %cusan_warn111, %mem.cont81
  %44 = load float, ptr %cusan_rawPtr85, align 4, !dbg !120, !tbaa !42, !cusan_instrumented !13
  %45 = getelementptr inbounds float, ptr %2, i64 %37, !dbg !121
  %cusan_origPtrInt19 = ptrtoint ptr %2 to i64, !dbg !121
  %cusan_gepPtrInt20 = ptrtoint ptr %45 to i64, !dbg !121
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !121
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !121
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !121
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !121
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !121
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !121
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !121
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !121
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !121
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !121
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !121
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !121
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !121
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !121
  %cusan_ptrInt113 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !121
  %cusan_isInvalidPtr114 = icmp uge i64 %cusan_ptrInt113, -9223372036854775808, !dbg !121
  %cusan_rawPtrInt115 = and i64 %cusan_ptrInt113, -1152640029630136321, !dbg !121
  %cusan_rawPtr116 = inttoptr i64 %cusan_rawPtrInt115 to ptr, !dbg !121
  %cusan_isLocalShifted117 = lshr i64 %cusan_ptrInt113, 48, !dbg !121
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !121
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !121
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !121
  %cusan_ptrEpoch121 = lshr i64 %cusan_ptrInt113, 54, !dbg !121
  %cusan_ptrEpochCast122 = trunc i64 %cusan_ptrEpoch121 to i8, !dbg !121
  %cusan_isEpochInvalid123 = icmp ugt i8 %cusan_ptrEpochCast122, %cusan_epochRem, !dbg !121
  %cusan_isLocali1124 = trunc i64 %cusan_isLocal118 to i1, !dbg !121
  %cusan_isEpochInvalidOrPtr125 = and i1 %cusan_isEpochInvalid123, %cusan_isLocali1124, !dbg !121
  %cusan_tagPart126 = lshr i64 %cusan_ptrInt113, %cusan_dynOff120, !dbg !121
  %cusan_tag127 = and i64 %cusan_tagPart126, 63, !dbg !121
  %cusan_alignMask128 = shl i64 8, %cusan_tag127, !dbg !121
  %cusan_alignMask129 = sub i64 %cusan_alignMask128, 1, !dbg !121
  %cusan_alignMask130 = xor i64 %cusan_alignMask129, -1, !dbg !121
  %cusan_alignedPtrInt131 = and i64 %cusan_rawPtrInt115, %cusan_alignMask130, !dbg !121
  %cusan_alignedPtr132 = inttoptr i64 %cusan_alignedPtrInt131 to ptr, !dbg !121
  %cusan_exactSize133 = load i64, ptr %cusan_alignedPtr132, align 8, !dbg !121
  %cusan_bound134 = add i64 %cusan_rawPtrInt115, 4, !dbg !121
  %cusan_sizeBound135 = add i64 %cusan_alignedPtrInt131, %cusan_exactSize133, !dbg !121
  %cusan_isInvalid136 = icmp ugt i64 %cusan_bound134, %cusan_sizeBound135, !dbg !121
  %cusan_accessOff137 = sub i64 %cusan_rawPtrInt115, %cusan_alignedPtrInt131, !dbg !121
  %cusan_isInvalidLeft138 = icmp slt i64 %cusan_accessOff137, 8, !dbg !121
  %cusan_isInvalid139 = or i1 %cusan_isInvalid136, %cusan_isInvalidLeft138, !dbg !121
  %cusan_isInvalidFinal140 = or i1 %cusan_isInvalid139, %cusan_isInvalidPtr114, !dbg !121
  %cusan_isInvalidOrEpoch141 = or i1 %cusan_isInvalidFinal140, %cusan_isEpochInvalidOrPtr125, !dbg !121
  br i1 %cusan_isInvalidOrEpoch141, label %cusan_warn142, label %mem.cont143, !dbg !121, !prof !18

mem.cont143:                                      ; preds = %cusan_warn142, %mem.cont112
  %46 = load float, ptr %cusan_rawPtr116, align 4, !dbg !121, !tbaa !42, !cusan_instrumented !13
  %47 = fsub contract float %44, %46, !dbg !122
  %48 = add i32 %23, 20480, !dbg !123
  %49 = add i32 %48, %35, !dbg !124
  %50 = sext i32 %49 to i64, !dbg !125
  %51 = getelementptr inbounds float, ptr %3, i64 %50, !dbg !125
  %cusan_origPtrInt35 = ptrtoint ptr %3 to i64, !dbg !125
  %cusan_gepPtrInt36 = ptrtoint ptr %51 to i64, !dbg !125
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !125
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !125
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !125
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !125
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !125
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !125
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !125
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !125
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !125
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !125
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !125
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !125
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !125
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !125
  %cusan_ptrInt144 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !125
  %cusan_isInvalidPtr145 = icmp uge i64 %cusan_ptrInt144, -9223372036854775808, !dbg !125
  %cusan_rawPtrInt146 = and i64 %cusan_ptrInt144, -1152640029630136321, !dbg !125
  %cusan_rawPtr147 = inttoptr i64 %cusan_rawPtrInt146 to ptr, !dbg !125
  %cusan_isLocalShifted148 = lshr i64 %cusan_ptrInt144, 48, !dbg !125
  %cusan_isLocal149 = and i64 %cusan_isLocalShifted148, 1, !dbg !125
  %cusan_dynOff150 = mul i64 %cusan_isLocal149, 8, !dbg !125
  %cusan_dynOff151 = add i64 %cusan_dynOff150, 41, !dbg !125
  %cusan_ptrEpoch152 = lshr i64 %cusan_ptrInt144, 54, !dbg !125
  %cusan_ptrEpochCast153 = trunc i64 %cusan_ptrEpoch152 to i8, !dbg !125
  %cusan_isEpochInvalid154 = icmp ugt i8 %cusan_ptrEpochCast153, %cusan_epochRem, !dbg !125
  %cusan_isLocali1155 = trunc i64 %cusan_isLocal149 to i1, !dbg !125
  %cusan_isEpochInvalidOrPtr156 = and i1 %cusan_isEpochInvalid154, %cusan_isLocali1155, !dbg !125
  %cusan_tagPart157 = lshr i64 %cusan_ptrInt144, %cusan_dynOff151, !dbg !125
  %cusan_tag158 = and i64 %cusan_tagPart157, 63, !dbg !125
  %cusan_alignMask159 = shl i64 8, %cusan_tag158, !dbg !125
  %cusan_alignMask160 = sub i64 %cusan_alignMask159, 1, !dbg !125
  %cusan_alignMask161 = xor i64 %cusan_alignMask160, -1, !dbg !125
  %cusan_alignedPtrInt162 = and i64 %cusan_rawPtrInt146, %cusan_alignMask161, !dbg !125
  %cusan_alignedPtr163 = inttoptr i64 %cusan_alignedPtrInt162 to ptr, !dbg !125
  %cusan_exactSize164 = load i64, ptr %cusan_alignedPtr163, align 8, !dbg !125
  %cusan_bound165 = add i64 %cusan_rawPtrInt146, 4, !dbg !125
  %cusan_sizeBound166 = add i64 %cusan_alignedPtrInt162, %cusan_exactSize164, !dbg !125
  %cusan_isInvalid167 = icmp ugt i64 %cusan_bound165, %cusan_sizeBound166, !dbg !125
  %cusan_accessOff168 = sub i64 %cusan_rawPtrInt146, %cusan_alignedPtrInt162, !dbg !125
  %cusan_isInvalidLeft169 = icmp slt i64 %cusan_accessOff168, 8, !dbg !125
  %cusan_isInvalid170 = or i1 %cusan_isInvalid167, %cusan_isInvalidLeft169, !dbg !125
  %cusan_isInvalidFinal171 = or i1 %cusan_isInvalid170, %cusan_isInvalidPtr145, !dbg !125
  %cusan_isInvalidOrEpoch172 = or i1 %cusan_isInvalidFinal171, %cusan_isEpochInvalidOrPtr156, !dbg !125
  br i1 %cusan_isInvalidOrEpoch172, label %cusan_warn173, label %mem.cont174, !dbg !125, !prof !18

mem.cont174:                                      ; preds = %cusan_warn173, %mem.cont143
  %52 = load float, ptr %cusan_rawPtr147, align 4, !dbg !125, !tbaa !42, !cusan_instrumented !13
  %53 = fadd contract float %47, %52, !dbg !126
  %54 = getelementptr inbounds float, ptr %3, i64 %37, !dbg !127
  %cusan_origPtrInt51 = ptrtoint ptr %3 to i64, !dbg !127
  %cusan_gepPtrInt52 = ptrtoint ptr %54 to i64, !dbg !127
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !127
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !127
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !127
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !127
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !127
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !127
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !127
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !127
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !127
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !127
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !127
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !127
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !127
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !127
  %cusan_ptrInt175 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !127
  %cusan_isInvalidPtr176 = icmp uge i64 %cusan_ptrInt175, -9223372036854775808, !dbg !127
  %cusan_rawPtrInt177 = and i64 %cusan_ptrInt175, -1152640029630136321, !dbg !127
  %cusan_rawPtr178 = inttoptr i64 %cusan_rawPtrInt177 to ptr, !dbg !127
  %cusan_isLocalShifted179 = lshr i64 %cusan_ptrInt175, 48, !dbg !127
  %cusan_isLocal180 = and i64 %cusan_isLocalShifted179, 1, !dbg !127
  %cusan_dynOff181 = mul i64 %cusan_isLocal180, 8, !dbg !127
  %cusan_dynOff182 = add i64 %cusan_dynOff181, 41, !dbg !127
  %cusan_ptrEpoch183 = lshr i64 %cusan_ptrInt175, 54, !dbg !127
  %cusan_ptrEpochCast184 = trunc i64 %cusan_ptrEpoch183 to i8, !dbg !127
  %cusan_isEpochInvalid185 = icmp ugt i8 %cusan_ptrEpochCast184, %cusan_epochRem, !dbg !127
  %cusan_isLocali1186 = trunc i64 %cusan_isLocal180 to i1, !dbg !127
  %cusan_isEpochInvalidOrPtr187 = and i1 %cusan_isEpochInvalid185, %cusan_isLocali1186, !dbg !127
  %cusan_tagPart188 = lshr i64 %cusan_ptrInt175, %cusan_dynOff182, !dbg !127
  %cusan_tag189 = and i64 %cusan_tagPart188, 63, !dbg !127
  %cusan_alignMask190 = shl i64 8, %cusan_tag189, !dbg !127
  %cusan_alignMask191 = sub i64 %cusan_alignMask190, 1, !dbg !127
  %cusan_alignMask192 = xor i64 %cusan_alignMask191, -1, !dbg !127
  %cusan_alignedPtrInt193 = and i64 %cusan_rawPtrInt177, %cusan_alignMask192, !dbg !127
  %cusan_alignedPtr194 = inttoptr i64 %cusan_alignedPtrInt193 to ptr, !dbg !127
  %cusan_exactSize195 = load i64, ptr %cusan_alignedPtr194, align 8, !dbg !127
  %cusan_bound196 = add i64 %cusan_rawPtrInt177, 4, !dbg !127
  %cusan_sizeBound197 = add i64 %cusan_alignedPtrInt193, %cusan_exactSize195, !dbg !127
  %cusan_isInvalid198 = icmp ugt i64 %cusan_bound196, %cusan_sizeBound197, !dbg !127
  %cusan_accessOff199 = sub i64 %cusan_rawPtrInt177, %cusan_alignedPtrInt193, !dbg !127
  %cusan_isInvalidLeft200 = icmp slt i64 %cusan_accessOff199, 8, !dbg !127
  %cusan_isInvalid201 = or i1 %cusan_isInvalid198, %cusan_isInvalidLeft200, !dbg !127
  %cusan_isInvalidFinal202 = or i1 %cusan_isInvalid201, %cusan_isInvalidPtr176, !dbg !127
  %cusan_isInvalidOrEpoch203 = or i1 %cusan_isInvalidFinal202, %cusan_isEpochInvalidOrPtr187, !dbg !127
  br i1 %cusan_isInvalidOrEpoch203, label %cusan_warn204, label %mem.cont205, !dbg !127, !prof !18

mem.cont205:                                      ; preds = %cusan_warn204, %mem.cont174
  %55 = load float, ptr %cusan_rawPtr178, align 4, !dbg !127, !tbaa !42, !cusan_instrumented !13
  %56 = fsub contract float %53, %55, !dbg !128
  %57 = fmul contract float %56, 0x3FE6666660000000, !dbg !129
  %58 = fsub contract float %39, %57, !dbg !130
  %cusan_ptrInt206 = ptrtoint ptr %cusan_newGEP to i64, !dbg !131
  %cusan_isInvalidPtr207 = icmp uge i64 %cusan_ptrInt206, -9223372036854775808, !dbg !131
  %cusan_rawPtrInt208 = and i64 %cusan_ptrInt206, -1152640029630136321, !dbg !131
  %cusan_rawPtr209 = inttoptr i64 %cusan_rawPtrInt208 to ptr, !dbg !131
  %cusan_isLocalShifted210 = lshr i64 %cusan_ptrInt206, 48, !dbg !131
  %cusan_isLocal211 = and i64 %cusan_isLocalShifted210, 1, !dbg !131
  %cusan_dynOff212 = mul i64 %cusan_isLocal211, 8, !dbg !131
  %cusan_dynOff213 = add i64 %cusan_dynOff212, 41, !dbg !131
  %cusan_ptrEpoch214 = lshr i64 %cusan_ptrInt206, 54, !dbg !131
  %cusan_ptrEpochCast215 = trunc i64 %cusan_ptrEpoch214 to i8, !dbg !131
  %cusan_isEpochInvalid216 = icmp ugt i8 %cusan_ptrEpochCast215, %cusan_epochRem, !dbg !131
  %cusan_isLocali1217 = trunc i64 %cusan_isLocal211 to i1, !dbg !131
  %cusan_isEpochInvalidOrPtr218 = and i1 %cusan_isEpochInvalid216, %cusan_isLocali1217, !dbg !131
  %cusan_tagPart219 = lshr i64 %cusan_ptrInt206, %cusan_dynOff213, !dbg !131
  %cusan_tag220 = and i64 %cusan_tagPart219, 63, !dbg !131
  %cusan_alignMask221 = shl i64 8, %cusan_tag220, !dbg !131
  %cusan_alignMask222 = sub i64 %cusan_alignMask221, 1, !dbg !131
  %cusan_alignMask223 = xor i64 %cusan_alignMask222, -1, !dbg !131
  %cusan_alignedPtrInt224 = and i64 %cusan_rawPtrInt208, %cusan_alignMask223, !dbg !131
  %cusan_alignedPtr225 = inttoptr i64 %cusan_alignedPtrInt224 to ptr, !dbg !131
  %cusan_exactSize226 = load i64, ptr %cusan_alignedPtr225, align 8, !dbg !131
  %cusan_bound227 = add i64 %cusan_rawPtrInt208, 4, !dbg !131
  %cusan_sizeBound228 = add i64 %cusan_alignedPtrInt224, %cusan_exactSize226, !dbg !131
  %cusan_isInvalid229 = icmp ugt i64 %cusan_bound227, %cusan_sizeBound228, !dbg !131
  %cusan_accessOff230 = sub i64 %cusan_rawPtrInt208, %cusan_alignedPtrInt224, !dbg !131
  %cusan_isInvalidLeft231 = icmp slt i64 %cusan_accessOff230, 8, !dbg !131
  %cusan_isInvalid232 = or i1 %cusan_isInvalid229, %cusan_isInvalidLeft231, !dbg !131
  %cusan_isInvalidFinal233 = or i1 %cusan_isInvalid232, %cusan_isInvalidPtr207, !dbg !131
  %cusan_isInvalidOrEpoch234 = or i1 %cusan_isInvalidFinal233, %cusan_isEpochInvalidOrPtr218, !dbg !131
  br i1 %cusan_isInvalidOrEpoch234, label %cusan_warn235, label %mem.cont236, !dbg !131, !prof !18

mem.cont236:                                      ; preds = %cusan_warn235, %mem.cont205
  store float %58, ptr %cusan_rawPtr209, align 4, !dbg !131, !tbaa !42, !cusan_instrumented !13
  br label %59, !dbg !132

59:                                               ; preds = %mem.cont236, %mem.cont
  ret void, !dbg !133

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !96, !cusan_instrumented !13
  br label %mem.cont, !dbg !96

cusan_warn80:                                     ; preds = %34
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !117, !cusan_instrumented !13
  br label %mem.cont81, !dbg !117

cusan_warn111:                                    ; preds = %mem.cont81
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !120, !cusan_instrumented !13
  br label %mem.cont112, !dbg !120

cusan_warn142:                                    ; preds = %mem.cont112
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !13
  br label %mem.cont143, !dbg !121

cusan_warn173:                                    ; preds = %mem.cont143
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !125, !cusan_instrumented !13
  br label %mem.cont174, !dbg !125

cusan_warn204:                                    ; preds = %mem.cont174
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !127, !cusan_instrumented !13
  br label %mem.cont205, !dbg !127

cusan_warn235:                                    ; preds = %mem.cont205
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !131, !cusan_instrumented !13
  br label %mem.cont236, !dbg !131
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
!7 = !DIFile(filename: "fdtd2d.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/FDTD-2D")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "fdtd_step1_kernel", scope: !7, file: !7, line: 111, type: !12, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 114, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 114, column: 24, scope: !11)
!22 = !DILocation(line: 114, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 114, column: 37, scope: !11)
!26 = !DILocation(line: 114, column: 35, scope: !11)
!27 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 115, column: 11, scope: !11)
!30 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 115, column: 24, scope: !11)
!33 = !DILocation(line: 115, column: 22, scope: !11)
!34 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 115, column: 37, scope: !11)
!37 = !DILocation(line: 115, column: 35, scope: !11)
!38 = !DILocation(line: 117, column: 10, scope: !11)
!39 = !DILocation(line: 117, column: 20, scope: !11)
!40 = !DILocation(line: 118, column: 11, scope: !11)
!41 = !DILocation(line: 119, column: 24, scope: !11)
!42 = !{!43, !43, i64 0}
!43 = !{!"float", !44, i64 0}
!44 = !{!"omnipotent char", !45, i64 0}
!45 = !{!"Simple C++ TBAA"}
!46 = !DILocation(line: 119, column: 7, scope: !11)
!47 = !DILocation(line: 119, column: 22, scope: !11)
!48 = !DILocation(line: 120, column: 5, scope: !11)
!49 = !DILocation(line: 122, column: 16, scope: !11)
!50 = !DILocation(line: 122, column: 21, scope: !11)
!51 = !DILocation(line: 122, column: 11, scope: !11)
!52 = !DILocation(line: 122, column: 36, scope: !11)
!53 = !DILocation(line: 122, column: 64, scope: !11)
!54 = !DILocation(line: 122, column: 69, scope: !11)
!55 = !DILocation(line: 122, column: 53, scope: !11)
!56 = !DILocation(line: 122, column: 51, scope: !11)
!57 = !DILocation(line: 122, column: 33, scope: !11)
!58 = !DILocation(line: 122, column: 26, scope: !11)
!59 = !DILocation(line: 121, column: 22, scope: !11)
!60 = !DILocation(line: 125, column: 1, scope: !11)
!61 = distinct !DISubprogram(name: "fdtd_step2_kernel", scope: !7, file: !7, line: 127, type: !12, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!62 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !63)
!63 = distinct !DILocation(line: 129, column: 11, scope: !61)
!64 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !65)
!65 = distinct !DILocation(line: 129, column: 24, scope: !61)
!66 = !DILocation(line: 129, column: 22, scope: !61)
!67 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !68)
!68 = distinct !DILocation(line: 129, column: 37, scope: !61)
!69 = !DILocation(line: 129, column: 35, scope: !61)
!70 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !71)
!71 = distinct !DILocation(line: 130, column: 11, scope: !61)
!72 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !73)
!73 = distinct !DILocation(line: 130, column: 24, scope: !61)
!74 = !DILocation(line: 130, column: 22, scope: !61)
!75 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !76)
!76 = distinct !DILocation(line: 130, column: 37, scope: !61)
!77 = !DILocation(line: 130, column: 35, scope: !61)
!78 = !DILocation(line: 132, column: 10, scope: !61)
!79 = !DILocation(line: 132, column: 20, scope: !61)
!80 = !DILocation(line: 132, column: 26, scope: !61)
!81 = !DILocation(line: 132, column: 36, scope: !61)
!82 = !DILocation(line: 134, column: 14, scope: !61)
!83 = !DILocation(line: 134, column: 19, scope: !61)
!84 = !DILocation(line: 134, column: 9, scope: !61)
!85 = !DILocation(line: 134, column: 34, scope: !61)
!86 = !DILocation(line: 134, column: 66, scope: !61)
!87 = !DILocation(line: 134, column: 61, scope: !61)
!88 = !DILocation(line: 134, column: 51, scope: !61)
!89 = !DILocation(line: 134, column: 49, scope: !61)
!90 = !DILocation(line: 134, column: 31, scope: !61)
!91 = !DILocation(line: 134, column: 24, scope: !61)
!92 = !DILocation(line: 133, column: 20, scope: !61)
!93 = !DILocation(line: 135, column: 3, scope: !61)
!94 = !DILocation(line: 136, column: 1, scope: !61)
!95 = distinct !DISubprogram(name: "fdtd_step3_kernel", scope: !7, file: !7, line: 138, type: !12, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!96 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !97)
!97 = distinct !DILocation(line: 140, column: 11, scope: !95)
!98 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !99)
!99 = distinct !DILocation(line: 140, column: 24, scope: !95)
!100 = !DILocation(line: 140, column: 22, scope: !95)
!101 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !102)
!102 = distinct !DILocation(line: 140, column: 37, scope: !95)
!103 = !DILocation(line: 140, column: 35, scope: !95)
!104 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !105)
!105 = distinct !DILocation(line: 141, column: 11, scope: !95)
!106 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !107)
!107 = distinct !DILocation(line: 141, column: 24, scope: !95)
!108 = !DILocation(line: 141, column: 22, scope: !95)
!109 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !110)
!110 = distinct !DILocation(line: 141, column: 37, scope: !95)
!111 = !DILocation(line: 141, column: 35, scope: !95)
!112 = !DILocation(line: 143, column: 20, scope: !95)
!113 = !DILocation(line: 143, column: 10, scope: !95)
!114 = !DILocation(line: 143, column: 26, scope: !95)
!115 = !DILocation(line: 145, column: 14, scope: !95)
!116 = !DILocation(line: 145, column: 19, scope: !95)
!117 = !DILocation(line: 145, column: 9, scope: !95)
!118 = !DILocation(line: 145, column: 49, scope: !95)
!119 = !DILocation(line: 145, column: 44, scope: !95)
!120 = !DILocation(line: 145, column: 34, scope: !95)
!121 = !DILocation(line: 145, column: 57, scope: !95)
!122 = !DILocation(line: 145, column: 55, scope: !95)
!123 = !DILocation(line: 146, column: 45, scope: !95)
!124 = !DILocation(line: 146, column: 50, scope: !95)
!125 = !DILocation(line: 146, column: 34, scope: !95)
!126 = !DILocation(line: 145, column: 72, scope: !95)
!127 = !DILocation(line: 146, column: 57, scope: !95)
!128 = !DILocation(line: 146, column: 55, scope: !95)
!129 = !DILocation(line: 145, column: 31, scope: !95)
!130 = !DILocation(line: 145, column: 24, scope: !95)
!131 = !DILocation(line: 144, column: 20, scope: !95)
!132 = !DILocation(line: 147, column: 3, scope: !95)
!133 = !DILocation(line: 148, column: 1, scope: !95)
