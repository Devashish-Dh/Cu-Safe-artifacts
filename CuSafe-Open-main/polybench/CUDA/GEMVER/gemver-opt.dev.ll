; ModuleID = 'gemver.dev.ll'
source_filename = "gemver.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z14gemver_kernel1iffPfS_S_S_S_(i32 noundef %0, float noundef %1, float noundef %2, ptr noundef captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid67 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid67, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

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
  %32 = icmp slt i32 %25, %0
  %33 = and i1 %31, %32, !dbg !39
  br i1 %33, label %34, label %54, !dbg !39

34:                                               ; preds = %mem.cont
  %35 = zext nneg i32 %30 to i64, !dbg !40
  %36 = getelementptr inbounds nuw float, ptr %6, i64 %35, !dbg !40
  %cusan_origPtrInt = ptrtoint ptr %6 to i64, !dbg !40
  %cusan_gepPtrInt = ptrtoint ptr %36 to i64, !dbg !40
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !40
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !40
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !40
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !40
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !40
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !40
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !40
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !40
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !40
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !40
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !40
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !40
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !40
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !40
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !40
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !40
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !40
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !40
  %cusan_isLocalShifted68 = lshr i64 %cusan_ptrInt, 48, !dbg !40
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !40
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !40
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !40
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !40
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !40
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !40
  %cusan_isLocali1 = trunc i64 %cusan_isLocal69 to i1, !dbg !40
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !40
  %cusan_tagPart72 = lshr i64 %cusan_ptrInt, %cusan_dynOff71, !dbg !40
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !40
  %cusan_alignMask = shl i64 8, %cusan_tag73, !dbg !40
  %cusan_alignMask74 = sub i64 %cusan_alignMask, 1, !dbg !40
  %cusan_alignMask75 = xor i64 %cusan_alignMask74, -1, !dbg !40
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask75, !dbg !40
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !40
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !40
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !40
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !40
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !40
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !40
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !40
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !40
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr, !dbg !40
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !40
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn80, label %mem.cont81, !dbg !40, !prof !18

mem.cont81:                                       ; preds = %cusan_warn80, %34
  %37 = load float, ptr %cusan_rawPtr, align 4, !dbg !40, !tbaa !41, !cusan_instrumented !13
  %38 = sext i32 %25 to i64, !dbg !45
  %39 = getelementptr inbounds float, ptr %4, i64 %38, !dbg !45
  %cusan_origPtrInt3 = ptrtoint ptr %4 to i64, !dbg !45
  %cusan_gepPtrInt4 = ptrtoint ptr %39 to i64, !dbg !45
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !45
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !45
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !45
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !45
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !45
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !45
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !45
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !45
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !45
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !45
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !45
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !45
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !45
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !45
  %cusan_ptrInt82 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !45
  %cusan_isInvalidPtr83 = icmp uge i64 %cusan_ptrInt82, -9223372036854775808, !dbg !45
  %cusan_rawPtrInt84 = and i64 %cusan_ptrInt82, -1152640029630136321, !dbg !45
  %cusan_rawPtr85 = inttoptr i64 %cusan_rawPtrInt84 to ptr, !dbg !45
  %cusan_isLocalShifted86 = lshr i64 %cusan_ptrInt82, 48, !dbg !45
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1, !dbg !45
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8, !dbg !45
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41, !dbg !45
  %cusan_ptrEpoch90 = lshr i64 %cusan_ptrInt82, 54, !dbg !45
  %cusan_ptrEpochCast91 = trunc i64 %cusan_ptrEpoch90 to i8, !dbg !45
  %cusan_isEpochInvalid92 = icmp ugt i8 %cusan_ptrEpochCast91, %cusan_epochRem, !dbg !45
  %cusan_isLocali193 = trunc i64 %cusan_isLocal87 to i1, !dbg !45
  %cusan_isEpochInvalidOrPtr94 = and i1 %cusan_isEpochInvalid92, %cusan_isLocali193, !dbg !45
  %cusan_tagPart95 = lshr i64 %cusan_ptrInt82, %cusan_dynOff89, !dbg !45
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !45
  %cusan_alignMask97 = shl i64 8, %cusan_tag96, !dbg !45
  %cusan_alignMask98 = sub i64 %cusan_alignMask97, 1, !dbg !45
  %cusan_alignMask99 = xor i64 %cusan_alignMask98, -1, !dbg !45
  %cusan_alignedPtrInt100 = and i64 %cusan_rawPtrInt84, %cusan_alignMask99, !dbg !45
  %cusan_alignedPtr101 = inttoptr i64 %cusan_alignedPtrInt100 to ptr, !dbg !45
  %cusan_exactSize102 = load i64, ptr %cusan_alignedPtr101, align 8, !dbg !45
  %cusan_bound103 = add i64 %cusan_rawPtrInt84, 4, !dbg !45
  %cusan_sizeBound104 = add i64 %cusan_alignedPtrInt100, %cusan_exactSize102, !dbg !45
  %cusan_isInvalid105 = icmp ugt i64 %cusan_bound103, %cusan_sizeBound104, !dbg !45
  %cusan_accessOff106 = sub i64 %cusan_rawPtrInt84, %cusan_alignedPtrInt100, !dbg !45
  %cusan_isInvalidLeft107 = icmp slt i64 %cusan_accessOff106, 8, !dbg !45
  %cusan_isInvalid108 = or i1 %cusan_isInvalid105, %cusan_isInvalidLeft107, !dbg !45
  %cusan_isInvalidFinal109 = or i1 %cusan_isInvalid108, %cusan_isInvalidPtr83, !dbg !45
  %cusan_isInvalidOrEpoch110 = or i1 %cusan_isInvalidFinal109, %cusan_isEpochInvalidOrPtr94, !dbg !45
  br i1 %cusan_isInvalidOrEpoch110, label %cusan_warn111, label %mem.cont112, !dbg !45, !prof !18

mem.cont112:                                      ; preds = %cusan_warn111, %mem.cont81
  %40 = load float, ptr %cusan_rawPtr85, align 4, !dbg !45, !tbaa !41, !cusan_instrumented !13
  %41 = fmul contract float %37, %40, !dbg !46
  %42 = getelementptr inbounds nuw float, ptr %7, i64 %35, !dbg !47
  %cusan_origPtrInt19 = ptrtoint ptr %7 to i64, !dbg !47
  %cusan_gepPtrInt20 = ptrtoint ptr %42 to i64, !dbg !47
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !47
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !47
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !47
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !47
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !47
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !47
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !47
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !47
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !47
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !47
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !47
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !47
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !47
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !47
  %cusan_ptrInt113 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !47
  %cusan_isInvalidPtr114 = icmp uge i64 %cusan_ptrInt113, -9223372036854775808, !dbg !47
  %cusan_rawPtrInt115 = and i64 %cusan_ptrInt113, -1152640029630136321, !dbg !47
  %cusan_rawPtr116 = inttoptr i64 %cusan_rawPtrInt115 to ptr, !dbg !47
  %cusan_isLocalShifted117 = lshr i64 %cusan_ptrInt113, 48, !dbg !47
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !47
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !47
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !47
  %cusan_ptrEpoch121 = lshr i64 %cusan_ptrInt113, 54, !dbg !47
  %cusan_ptrEpochCast122 = trunc i64 %cusan_ptrEpoch121 to i8, !dbg !47
  %cusan_isEpochInvalid123 = icmp ugt i8 %cusan_ptrEpochCast122, %cusan_epochRem, !dbg !47
  %cusan_isLocali1124 = trunc i64 %cusan_isLocal118 to i1, !dbg !47
  %cusan_isEpochInvalidOrPtr125 = and i1 %cusan_isEpochInvalid123, %cusan_isLocali1124, !dbg !47
  %cusan_tagPart126 = lshr i64 %cusan_ptrInt113, %cusan_dynOff120, !dbg !47
  %cusan_tag127 = and i64 %cusan_tagPart126, 63, !dbg !47
  %cusan_alignMask128 = shl i64 8, %cusan_tag127, !dbg !47
  %cusan_alignMask129 = sub i64 %cusan_alignMask128, 1, !dbg !47
  %cusan_alignMask130 = xor i64 %cusan_alignMask129, -1, !dbg !47
  %cusan_alignedPtrInt131 = and i64 %cusan_rawPtrInt115, %cusan_alignMask130, !dbg !47
  %cusan_alignedPtr132 = inttoptr i64 %cusan_alignedPtrInt131 to ptr, !dbg !47
  %cusan_exactSize133 = load i64, ptr %cusan_alignedPtr132, align 8, !dbg !47
  %cusan_bound134 = add i64 %cusan_rawPtrInt115, 4, !dbg !47
  %cusan_sizeBound135 = add i64 %cusan_alignedPtrInt131, %cusan_exactSize133, !dbg !47
  %cusan_isInvalid136 = icmp ugt i64 %cusan_bound134, %cusan_sizeBound135, !dbg !47
  %cusan_accessOff137 = sub i64 %cusan_rawPtrInt115, %cusan_alignedPtrInt131, !dbg !47
  %cusan_isInvalidLeft138 = icmp slt i64 %cusan_accessOff137, 8, !dbg !47
  %cusan_isInvalid139 = or i1 %cusan_isInvalid136, %cusan_isInvalidLeft138, !dbg !47
  %cusan_isInvalidFinal140 = or i1 %cusan_isInvalid139, %cusan_isInvalidPtr114, !dbg !47
  %cusan_isInvalidOrEpoch141 = or i1 %cusan_isInvalidFinal140, %cusan_isEpochInvalidOrPtr125, !dbg !47
  br i1 %cusan_isInvalidOrEpoch141, label %cusan_warn142, label %mem.cont143, !dbg !47, !prof !18

mem.cont143:                                      ; preds = %cusan_warn142, %mem.cont112
  %43 = load float, ptr %cusan_rawPtr116, align 4, !dbg !47, !tbaa !41, !cusan_instrumented !13
  %44 = getelementptr inbounds float, ptr %5, i64 %38, !dbg !48
  %cusan_origPtrInt35 = ptrtoint ptr %5 to i64, !dbg !48
  %cusan_gepPtrInt36 = ptrtoint ptr %44 to i64, !dbg !48
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !48
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !48
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !48
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !48
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !48
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !48
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !48
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !48
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !48
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !48
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !48
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !48
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !48
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !48
  %cusan_ptrInt144 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !48
  %cusan_isInvalidPtr145 = icmp uge i64 %cusan_ptrInt144, -9223372036854775808, !dbg !48
  %cusan_rawPtrInt146 = and i64 %cusan_ptrInt144, -1152640029630136321, !dbg !48
  %cusan_rawPtr147 = inttoptr i64 %cusan_rawPtrInt146 to ptr, !dbg !48
  %cusan_isLocalShifted148 = lshr i64 %cusan_ptrInt144, 48, !dbg !48
  %cusan_isLocal149 = and i64 %cusan_isLocalShifted148, 1, !dbg !48
  %cusan_dynOff150 = mul i64 %cusan_isLocal149, 8, !dbg !48
  %cusan_dynOff151 = add i64 %cusan_dynOff150, 41, !dbg !48
  %cusan_ptrEpoch152 = lshr i64 %cusan_ptrInt144, 54, !dbg !48
  %cusan_ptrEpochCast153 = trunc i64 %cusan_ptrEpoch152 to i8, !dbg !48
  %cusan_isEpochInvalid154 = icmp ugt i8 %cusan_ptrEpochCast153, %cusan_epochRem, !dbg !48
  %cusan_isLocali1155 = trunc i64 %cusan_isLocal149 to i1, !dbg !48
  %cusan_isEpochInvalidOrPtr156 = and i1 %cusan_isEpochInvalid154, %cusan_isLocali1155, !dbg !48
  %cusan_tagPart157 = lshr i64 %cusan_ptrInt144, %cusan_dynOff151, !dbg !48
  %cusan_tag158 = and i64 %cusan_tagPart157, 63, !dbg !48
  %cusan_alignMask159 = shl i64 8, %cusan_tag158, !dbg !48
  %cusan_alignMask160 = sub i64 %cusan_alignMask159, 1, !dbg !48
  %cusan_alignMask161 = xor i64 %cusan_alignMask160, -1, !dbg !48
  %cusan_alignedPtrInt162 = and i64 %cusan_rawPtrInt146, %cusan_alignMask161, !dbg !48
  %cusan_alignedPtr163 = inttoptr i64 %cusan_alignedPtrInt162 to ptr, !dbg !48
  %cusan_exactSize164 = load i64, ptr %cusan_alignedPtr163, align 8, !dbg !48
  %cusan_bound165 = add i64 %cusan_rawPtrInt146, 4, !dbg !48
  %cusan_sizeBound166 = add i64 %cusan_alignedPtrInt162, %cusan_exactSize164, !dbg !48
  %cusan_isInvalid167 = icmp ugt i64 %cusan_bound165, %cusan_sizeBound166, !dbg !48
  %cusan_accessOff168 = sub i64 %cusan_rawPtrInt146, %cusan_alignedPtrInt162, !dbg !48
  %cusan_isInvalidLeft169 = icmp slt i64 %cusan_accessOff168, 8, !dbg !48
  %cusan_isInvalid170 = or i1 %cusan_isInvalid167, %cusan_isInvalidLeft169, !dbg !48
  %cusan_isInvalidFinal171 = or i1 %cusan_isInvalid170, %cusan_isInvalidPtr145, !dbg !48
  %cusan_isInvalidOrEpoch172 = or i1 %cusan_isInvalidFinal171, %cusan_isEpochInvalidOrPtr156, !dbg !48
  br i1 %cusan_isInvalidOrEpoch172, label %cusan_warn173, label %mem.cont174, !dbg !48, !prof !18

mem.cont174:                                      ; preds = %cusan_warn173, %mem.cont143
  %45 = load float, ptr %cusan_rawPtr147, align 4, !dbg !48, !tbaa !41, !cusan_instrumented !13
  %46 = fmul contract float %43, %45, !dbg !49
  %47 = fadd contract float %41, %46, !dbg !50
  %48 = mul nuw nsw i32 %30, 40960, !dbg !51
  %49 = add nsw i32 %48, %25, !dbg !52
  %50 = sext i32 %49 to i64, !dbg !53
  %51 = getelementptr inbounds float, ptr %3, i64 %50, !dbg !53
  %cusan_origPtrInt51 = ptrtoint ptr %3 to i64, !dbg !54
  %cusan_gepPtrInt52 = ptrtoint ptr %51 to i64, !dbg !54
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !54
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !54
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !54
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !54
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !54
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !54
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !54
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !54
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !54
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !54
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !54
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !54
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !54
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !54
  %cusan_ptrInt175 = ptrtoint ptr %51 to i64, !dbg !54
  %cusan_isInvalidPtr176 = icmp uge i64 %cusan_ptrInt175, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt177 = and i64 %cusan_ptrInt175, -1152640029630136321, !dbg !54
  %cusan_rawPtr178 = inttoptr i64 %cusan_rawPtrInt177 to ptr, !dbg !54
  %cusan_isLocalShifted179 = lshr i64 %cusan_ptrInt175, 48, !dbg !54
  %cusan_isLocal180 = and i64 %cusan_isLocalShifted179, 1, !dbg !54
  %cusan_dynOff181 = mul i64 %cusan_isLocal180, 8, !dbg !54
  %cusan_dynOff182 = add i64 %cusan_dynOff181, 41, !dbg !54
  %cusan_ptrEpoch183 = lshr i64 %cusan_ptrInt175, 54, !dbg !54
  %cusan_ptrEpochCast184 = trunc i64 %cusan_ptrEpoch183 to i8, !dbg !54
  %cusan_isEpochInvalid185 = icmp ugt i8 %cusan_ptrEpochCast184, %cusan_epochRem, !dbg !54
  %cusan_isLocali1186 = trunc i64 %cusan_isLocal180 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr187 = and i1 %cusan_isEpochInvalid185, %cusan_isLocali1186, !dbg !54
  %cusan_tagPart188 = lshr i64 %cusan_ptrInt175, %cusan_dynOff182, !dbg !54
  %cusan_tag189 = and i64 %cusan_tagPart188, 63, !dbg !54
  %cusan_alignMask190 = shl i64 8, %cusan_tag189, !dbg !54
  %cusan_alignMask191 = sub i64 %cusan_alignMask190, 1, !dbg !54
  %cusan_alignMask192 = xor i64 %cusan_alignMask191, -1, !dbg !54
  %cusan_alignedPtrInt193 = and i64 %cusan_rawPtrInt177, %cusan_alignMask192, !dbg !54
  %cusan_alignedPtr194 = inttoptr i64 %cusan_alignedPtrInt193 to ptr, !dbg !54
  %cusan_exactSize195 = load i64, ptr %cusan_alignedPtr194, align 8, !dbg !54
  %cusan_bound196 = add i64 %cusan_rawPtrInt177, 4, !dbg !54
  %cusan_sizeBound197 = add i64 %cusan_alignedPtrInt193, %cusan_exactSize195, !dbg !54
  %cusan_isInvalid198 = icmp ugt i64 %cusan_bound196, %cusan_sizeBound197, !dbg !54
  %cusan_accessOff199 = sub i64 %cusan_rawPtrInt177, %cusan_alignedPtrInt193, !dbg !54
  %cusan_isInvalidLeft200 = icmp slt i64 %cusan_accessOff199, 8, !dbg !54
  %cusan_isInvalid201 = or i1 %cusan_isInvalid198, %cusan_isInvalidLeft200, !dbg !54
  %cusan_isInvalidFinal202 = or i1 %cusan_isInvalid201, %cusan_isInvalidPtr176, !dbg !54
  %cusan_isInvalidOrEpoch203 = or i1 %cusan_isInvalidFinal202, %cusan_isEpochInvalidOrPtr187, !dbg !54
  br i1 %cusan_isInvalidOrEpoch203, label %cusan_warn204, label %mem.cont205, !dbg !54, !prof !18

mem.cont205:                                      ; preds = %cusan_warn204, %mem.cont174
  %52 = load float, ptr %cusan_rawPtr178, align 4, !dbg !54, !tbaa !41, !cusan_instrumented !13
  %53 = fadd contract float %52, %47, !dbg !54
  %cusan_ptrInt206 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !54
  %cusan_isInvalidPtr207 = icmp uge i64 %cusan_ptrInt206, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt208 = and i64 %cusan_ptrInt206, -1152640029630136321, !dbg !54
  %cusan_rawPtr209 = inttoptr i64 %cusan_rawPtrInt208 to ptr, !dbg !54
  %cusan_isLocalShifted210 = lshr i64 %cusan_ptrInt206, 48, !dbg !54
  %cusan_isLocal211 = and i64 %cusan_isLocalShifted210, 1, !dbg !54
  %cusan_dynOff212 = mul i64 %cusan_isLocal211, 8, !dbg !54
  %cusan_dynOff213 = add i64 %cusan_dynOff212, 41, !dbg !54
  %cusan_ptrEpoch214 = lshr i64 %cusan_ptrInt206, 54, !dbg !54
  %cusan_ptrEpochCast215 = trunc i64 %cusan_ptrEpoch214 to i8, !dbg !54
  %cusan_isEpochInvalid216 = icmp ugt i8 %cusan_ptrEpochCast215, %cusan_epochRem, !dbg !54
  %cusan_isLocali1217 = trunc i64 %cusan_isLocal211 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr218 = and i1 %cusan_isEpochInvalid216, %cusan_isLocali1217, !dbg !54
  %cusan_tagPart219 = lshr i64 %cusan_ptrInt206, %cusan_dynOff213, !dbg !54
  %cusan_tag220 = and i64 %cusan_tagPart219, 63, !dbg !54
  %cusan_alignMask221 = shl i64 8, %cusan_tag220, !dbg !54
  %cusan_alignMask222 = sub i64 %cusan_alignMask221, 1, !dbg !54
  %cusan_alignMask223 = xor i64 %cusan_alignMask222, -1, !dbg !54
  %cusan_alignedPtrInt224 = and i64 %cusan_rawPtrInt208, %cusan_alignMask223, !dbg !54
  %cusan_alignedPtr225 = inttoptr i64 %cusan_alignedPtrInt224 to ptr, !dbg !54
  %cusan_exactSize226 = load i64, ptr %cusan_alignedPtr225, align 8, !dbg !54
  %cusan_bound227 = add i64 %cusan_rawPtrInt208, 4, !dbg !54
  %cusan_sizeBound228 = add i64 %cusan_alignedPtrInt224, %cusan_exactSize226, !dbg !54
  %cusan_isInvalid229 = icmp ugt i64 %cusan_bound227, %cusan_sizeBound228, !dbg !54
  %cusan_accessOff230 = sub i64 %cusan_rawPtrInt208, %cusan_alignedPtrInt224, !dbg !54
  %cusan_isInvalidLeft231 = icmp slt i64 %cusan_accessOff230, 8, !dbg !54
  %cusan_isInvalid232 = or i1 %cusan_isInvalid229, %cusan_isInvalidLeft231, !dbg !54
  %cusan_isInvalidFinal233 = or i1 %cusan_isInvalid232, %cusan_isInvalidPtr207, !dbg !54
  %cusan_isInvalidOrEpoch234 = or i1 %cusan_isInvalidFinal233, %cusan_isEpochInvalidOrPtr218, !dbg !54
  br i1 %cusan_isInvalidOrEpoch234, label %cusan_warn235, label %mem.cont236, !dbg !54, !prof !18

mem.cont236:                                      ; preds = %cusan_warn235, %mem.cont205
  store float %53, ptr %cusan_rawPtr209, align 4, !dbg !54, !tbaa !41, !cusan_instrumented !13
  br label %54, !dbg !55

54:                                               ; preds = %mem.cont236, %mem.cont
  ret void, !dbg !56

cusan_warn:                                       ; preds = %8
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn80:                                     ; preds = %34
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !13
  br label %mem.cont81, !dbg !40

cusan_warn111:                                    ; preds = %mem.cont81
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !13
  br label %mem.cont112, !dbg !45

cusan_warn142:                                    ; preds = %mem.cont112
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !47, !cusan_instrumented !13
  br label %mem.cont143, !dbg !47

cusan_warn173:                                    ; preds = %mem.cont143
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !48, !cusan_instrumented !13
  br label %mem.cont174, !dbg !48

cusan_warn204:                                    ; preds = %mem.cont174
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !13
  br label %mem.cont205, !dbg !54

cusan_warn235:                                    ; preds = %mem.cont205
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !13
  br label %mem.cont236, !dbg !54
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z14gemver_kernel2iffPfS_S_S_(i32 noundef %0, float noundef %1, float noundef %2, ptr noundef readonly captures(none) %3, ptr noundef captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6) local_unnamed_addr #1 !dbg !57 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !58
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !58
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !58
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !58
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !58
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !58
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !58
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !58
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !58
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !58
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !58
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !58
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !58
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !58
  %8 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !58
  %9 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !58
  %10 = add i32 %9, %8, !dbg !58
  %11 = add i32 %cusan_tid_x, %10, !dbg !58
  %12 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !58
  %13 = mul i32 %cusan_blk_z, %12, !dbg !58
  %14 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !58
  %15 = add i32 %14, %13, !dbg !58
  %16 = add i32 %cusan_blk_x, %15, !dbg !58
  %17 = mul i32 %16, %blockSize, !dbg !58
  %18 = add i32 %11, %17, !dbg !58
  %cusan_epochIdx = urem i32 %18, 524288, !dbg !58
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !58
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !58
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !58
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !58
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !58
  %19 = add i64 %cusan_lowerV, 1, !dbg !58
  %cusan_isInvalidRight = icmp ugt i64 %19, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !58
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !58
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !58
  %cusan_isInvalid120 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !58
  br i1 %cusan_isInvalid120, label %cusan_warn, label %mem.cont, !dbg !58, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %7
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !58
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !58
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !58
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !58
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !60
  %22 = mul i32 %20, %21, !dbg !62
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !63
  %24 = add i32 %22, %23, !dbg !65
  %25 = icmp slt i32 %24, %0, !dbg !66
  br i1 %25, label %26, label %85, !dbg !66

26:                                               ; preds = %mem.cont
  %27 = icmp sgt i32 %0, 0, !dbg !67
  %28 = sext i32 %24 to i64
  %29 = getelementptr inbounds float, ptr %4, i64 %28
  %cusan_origPtrInt = ptrtoint ptr %4 to i64
  %cusan_gepPtrInt = ptrtoint ptr %29 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff7 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff7
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %cusan_ptrInt = ptrtoint ptr %29 to i64
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr
  %cusan_isLocalShifted121 = lshr i64 %cusan_ptrInt, 48
  %cusan_isLocal122 = and i64 %cusan_isLocalShifted121, 1
  %cusan_dynOff123 = mul i64 %cusan_isLocal122, 8
  %cusan_dynOff124 = add i64 %cusan_dynOff123, 41
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem
  %cusan_isLocali1 = trunc i64 %cusan_isLocal122 to i1
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1
  %cusan_tagPart125 = lshr i64 %cusan_ptrInt, %cusan_dynOff124
  %cusan_tag126 = and i64 %cusan_tagPart125, 63
  %cusan_alignMask = shl i64 8, %cusan_tag126
  %cusan_alignMask127 = sub i64 %cusan_alignMask, 1
  %cusan_alignMask128 = xor i64 %cusan_alignMask127, -1
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask128
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8
  %cusan_bound = add i64 %cusan_rawPtrInt, 4
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize
  %cusan_isInvalid129 = icmp ugt i64 %cusan_bound, %cusan_sizeBound
  %cusan_accessOff130 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt
  %cusan_isInvalidLeft131 = icmp slt i64 %cusan_accessOff130, 8
  %cusan_isInvalid132 = or i1 %cusan_isInvalid129, %cusan_isInvalidLeft131
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid132, %cusan_isInvalidPtr
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn133, label %mem.cont134, !prof !18

mem.cont134:                                      ; preds = %cusan_warn133, %26
  %30 = load float, ptr %cusan_rawPtr, align 4, !tbaa !41, !cusan_instrumented !13
  br i1 %27, label %31, label %80, !dbg !68

31:                                               ; preds = %mem.cont134
  %32 = and i32 %0, 1, !dbg !68
  %33 = icmp eq i32 %0, 1, !dbg !68
  br i1 %33, label %.loopexit, label %34, !dbg !68

34:                                               ; preds = %31
  %35 = and i32 %0, 2147483646, !dbg !68
  br label %36, !dbg !68

36:                                               ; preds = %mem.cont320, %34
  %37 = phi float [ %30, %34 ], [ %61, %mem.cont320 ], !dbg !69
  %38 = phi i32 [ 0, %34 ], [ %62, %mem.cont320 ]
  %39 = mul nuw nsw i32 %38, 40960, !dbg !69
  %40 = add nsw i32 %39, %24, !dbg !70
  %41 = sext i32 %40 to i64, !dbg !71
  %42 = getelementptr inbounds float, ptr %3, i64 %41, !dbg !71
  %cusan_origPtrInt8 = ptrtoint ptr %3 to i64, !dbg !71
  %cusan_gepPtrInt9 = ptrtoint ptr %42 to i64, !dbg !71
  %cusan_isLocalShifted10 = lshr i64 %cusan_origPtrInt8, 48, !dbg !71
  %cusan_isLocal11 = and i64 %cusan_isLocalShifted10, 1, !dbg !71
  %cusan_dynOff12 = mul i64 %cusan_isLocal11, 8, !dbg !71
  %cusan_dynOff13 = add i64 %cusan_dynOff12, 41, !dbg !71
  %cusan_tagPart14 = lshr i64 %cusan_origPtrInt8, %cusan_dynOff13, !dbg !71
  %cusan_tag15 = and i64 %cusan_tagPart14, 63, !dbg !71
  %cusan_shiftBaseSize16 = add i64 %cusan_tag15, 3, !dbg !71
  %cusan_leastBits17 = xor i64 %cusan_origPtrInt8, %cusan_gepPtrInt9, !dbg !71
  %cusan_isInvalid18 = lshr i64 %cusan_leastBits17, %cusan_shiftBaseSize16, !dbg !71
  %cusan_isInvalidCmp19 = icmp ugt i64 %cusan_isInvalid18, 0, !dbg !71
  %cusan_isInvalidZExt20 = zext i1 %cusan_isInvalidCmp19 to i64, !dbg !71
  %cusan_isInvalidShifted21 = shl i64 %cusan_isInvalidZExt20, 63, !dbg !71
  %cusan_newGEPInt22 = or i64 %cusan_gepPtrInt9, %cusan_isInvalidShifted21, !dbg !71
  %cusan_newGEP23 = inttoptr i64 %cusan_newGEPInt22 to ptr, !dbg !71
  %cusan_ptrInt135 = ptrtoint ptr %cusan_newGEP23 to i64, !dbg !71
  %cusan_isInvalidPtr136 = icmp uge i64 %cusan_ptrInt135, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt137 = and i64 %cusan_ptrInt135, -1152640029630136321, !dbg !71
  %cusan_rawPtr138 = inttoptr i64 %cusan_rawPtrInt137 to ptr, !dbg !71
  %cusan_isLocalShifted139 = lshr i64 %cusan_ptrInt135, 48, !dbg !71
  %cusan_isLocal140 = and i64 %cusan_isLocalShifted139, 1, !dbg !71
  %cusan_dynOff141 = mul i64 %cusan_isLocal140, 8, !dbg !71
  %cusan_dynOff142 = add i64 %cusan_dynOff141, 41, !dbg !71
  %cusan_ptrEpoch143 = lshr i64 %cusan_ptrInt135, 54, !dbg !71
  %cusan_ptrEpochCast144 = trunc i64 %cusan_ptrEpoch143 to i8, !dbg !71
  %cusan_isEpochInvalid145 = icmp ugt i8 %cusan_ptrEpochCast144, %cusan_epochRem, !dbg !71
  %cusan_isLocali1146 = trunc i64 %cusan_isLocal140 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr147 = and i1 %cusan_isEpochInvalid145, %cusan_isLocali1146, !dbg !71
  %cusan_tagPart148 = lshr i64 %cusan_ptrInt135, %cusan_dynOff142, !dbg !71
  %cusan_tag149 = and i64 %cusan_tagPart148, 63, !dbg !71
  %cusan_alignMask150 = shl i64 8, %cusan_tag149, !dbg !71
  %cusan_alignMask151 = sub i64 %cusan_alignMask150, 1, !dbg !71
  %cusan_alignMask152 = xor i64 %cusan_alignMask151, -1, !dbg !71
  %cusan_alignedPtrInt153 = and i64 %cusan_rawPtrInt137, %cusan_alignMask152, !dbg !71
  %cusan_alignedPtr154 = inttoptr i64 %cusan_alignedPtrInt153 to ptr, !dbg !71
  %cusan_exactSize155 = load i64, ptr %cusan_alignedPtr154, align 8, !dbg !71
  %cusan_bound156 = add i64 %cusan_rawPtrInt137, 4, !dbg !71
  %cusan_sizeBound157 = add i64 %cusan_alignedPtrInt153, %cusan_exactSize155, !dbg !71
  %cusan_isInvalid158 = icmp ugt i64 %cusan_bound156, %cusan_sizeBound157, !dbg !71
  %cusan_accessOff159 = sub i64 %cusan_rawPtrInt137, %cusan_alignedPtrInt153, !dbg !71
  %cusan_isInvalidLeft160 = icmp slt i64 %cusan_accessOff159, 8, !dbg !71
  %cusan_isInvalid161 = or i1 %cusan_isInvalid158, %cusan_isInvalidLeft160, !dbg !71
  %cusan_isInvalidFinal162 = or i1 %cusan_isInvalid161, %cusan_isInvalidPtr136, !dbg !71
  %cusan_isInvalidOrEpoch163 = or i1 %cusan_isInvalidFinal162, %cusan_isEpochInvalidOrPtr147, !dbg !71
  br i1 %cusan_isInvalidOrEpoch163, label %cusan_warn164, label %mem.cont165, !dbg !71, !prof !18

mem.cont165:                                      ; preds = %cusan_warn164, %36
  %43 = load float, ptr %cusan_rawPtr138, align 4, !dbg !71, !tbaa !41, !cusan_instrumented !13
  %44 = fmul contract float %2, %43, !dbg !72
  %45 = zext nneg i32 %38 to i64, !dbg !73
  %46 = getelementptr inbounds nuw float, ptr %5, i64 %45, !dbg !73
  %cusan_origPtrInt24 = ptrtoint ptr %5 to i64, !dbg !73
  %cusan_gepPtrInt25 = ptrtoint ptr %46 to i64, !dbg !73
  %cusan_isLocalShifted26 = lshr i64 %cusan_origPtrInt24, 48, !dbg !73
  %cusan_isLocal27 = and i64 %cusan_isLocalShifted26, 1, !dbg !73
  %cusan_dynOff28 = mul i64 %cusan_isLocal27, 8, !dbg !73
  %cusan_dynOff29 = add i64 %cusan_dynOff28, 41, !dbg !73
  %cusan_tagPart30 = lshr i64 %cusan_origPtrInt24, %cusan_dynOff29, !dbg !73
  %cusan_tag31 = and i64 %cusan_tagPart30, 63, !dbg !73
  %cusan_shiftBaseSize32 = add i64 %cusan_tag31, 3, !dbg !73
  %cusan_leastBits33 = xor i64 %cusan_origPtrInt24, %cusan_gepPtrInt25, !dbg !73
  %cusan_isInvalid34 = lshr i64 %cusan_leastBits33, %cusan_shiftBaseSize32, !dbg !73
  %cusan_isInvalidCmp35 = icmp ugt i64 %cusan_isInvalid34, 0, !dbg !73
  %cusan_isInvalidZExt36 = zext i1 %cusan_isInvalidCmp35 to i64, !dbg !73
  %cusan_isInvalidShifted37 = shl i64 %cusan_isInvalidZExt36, 63, !dbg !73
  %cusan_newGEPInt38 = or i64 %cusan_gepPtrInt25, %cusan_isInvalidShifted37, !dbg !73
  %cusan_newGEP39 = inttoptr i64 %cusan_newGEPInt38 to ptr, !dbg !73
  %cusan_ptrInt166 = ptrtoint ptr %cusan_newGEP39 to i64, !dbg !73
  %cusan_isInvalidPtr167 = icmp uge i64 %cusan_ptrInt166, -9223372036854775808, !dbg !73
  %cusan_rawPtrInt168 = and i64 %cusan_ptrInt166, -1152640029630136321, !dbg !73
  %cusan_rawPtr169 = inttoptr i64 %cusan_rawPtrInt168 to ptr, !dbg !73
  %cusan_isLocalShifted170 = lshr i64 %cusan_ptrInt166, 48, !dbg !73
  %cusan_isLocal171 = and i64 %cusan_isLocalShifted170, 1, !dbg !73
  %cusan_dynOff172 = mul i64 %cusan_isLocal171, 8, !dbg !73
  %cusan_dynOff173 = add i64 %cusan_dynOff172, 41, !dbg !73
  %cusan_ptrEpoch174 = lshr i64 %cusan_ptrInt166, 54, !dbg !73
  %cusan_ptrEpochCast175 = trunc i64 %cusan_ptrEpoch174 to i8, !dbg !73
  %cusan_isEpochInvalid176 = icmp ugt i8 %cusan_ptrEpochCast175, %cusan_epochRem, !dbg !73
  %cusan_isLocali1177 = trunc i64 %cusan_isLocal171 to i1, !dbg !73
  %cusan_isEpochInvalidOrPtr178 = and i1 %cusan_isEpochInvalid176, %cusan_isLocali1177, !dbg !73
  %cusan_tagPart179 = lshr i64 %cusan_ptrInt166, %cusan_dynOff173, !dbg !73
  %cusan_tag180 = and i64 %cusan_tagPart179, 63, !dbg !73
  %cusan_alignMask181 = shl i64 8, %cusan_tag180, !dbg !73
  %cusan_alignMask182 = sub i64 %cusan_alignMask181, 1, !dbg !73
  %cusan_alignMask183 = xor i64 %cusan_alignMask182, -1, !dbg !73
  %cusan_alignedPtrInt184 = and i64 %cusan_rawPtrInt168, %cusan_alignMask183, !dbg !73
  %cusan_alignedPtr185 = inttoptr i64 %cusan_alignedPtrInt184 to ptr, !dbg !73
  %cusan_exactSize186 = load i64, ptr %cusan_alignedPtr185, align 8, !dbg !73
  %cusan_bound187 = add i64 %cusan_rawPtrInt168, 4, !dbg !73
  %cusan_sizeBound188 = add i64 %cusan_alignedPtrInt184, %cusan_exactSize186, !dbg !73
  %cusan_isInvalid189 = icmp ugt i64 %cusan_bound187, %cusan_sizeBound188, !dbg !73
  %cusan_accessOff190 = sub i64 %cusan_rawPtrInt168, %cusan_alignedPtrInt184, !dbg !73
  %cusan_isInvalidLeft191 = icmp slt i64 %cusan_accessOff190, 8, !dbg !73
  %cusan_isInvalid192 = or i1 %cusan_isInvalid189, %cusan_isInvalidLeft191, !dbg !73
  %cusan_isInvalidFinal193 = or i1 %cusan_isInvalid192, %cusan_isInvalidPtr167, !dbg !73
  %cusan_isInvalidOrEpoch194 = or i1 %cusan_isInvalidFinal193, %cusan_isEpochInvalidOrPtr178, !dbg !73
  br i1 %cusan_isInvalidOrEpoch194, label %cusan_warn195, label %mem.cont196, !dbg !73, !prof !18

mem.cont196:                                      ; preds = %cusan_warn195, %mem.cont165
  %47 = load float, ptr %cusan_rawPtr169, align 4, !dbg !73, !tbaa !41, !cusan_instrumented !13
  %48 = fmul contract float %44, %47, !dbg !74
  %49 = fadd contract float %37, %48, !dbg !75
  %cusan_ptrInt197 = ptrtoint ptr %29 to i64, !dbg !75
  %cusan_isInvalidPtr198 = icmp uge i64 %cusan_ptrInt197, -9223372036854775808, !dbg !75
  %cusan_rawPtrInt199 = and i64 %cusan_ptrInt197, -1152640029630136321, !dbg !75
  %cusan_rawPtr200 = inttoptr i64 %cusan_rawPtrInt199 to ptr, !dbg !75
  %cusan_isLocalShifted201 = lshr i64 %cusan_ptrInt197, 48, !dbg !75
  %cusan_isLocal202 = and i64 %cusan_isLocalShifted201, 1, !dbg !75
  %cusan_dynOff203 = mul i64 %cusan_isLocal202, 8, !dbg !75
  %cusan_dynOff204 = add i64 %cusan_dynOff203, 41, !dbg !75
  %cusan_ptrEpoch205 = lshr i64 %cusan_ptrInt197, 54, !dbg !75
  %cusan_ptrEpochCast206 = trunc i64 %cusan_ptrEpoch205 to i8, !dbg !75
  %cusan_isEpochInvalid207 = icmp ugt i8 %cusan_ptrEpochCast206, %cusan_epochRem, !dbg !75
  %cusan_isLocali1208 = trunc i64 %cusan_isLocal202 to i1, !dbg !75
  %cusan_isEpochInvalidOrPtr209 = and i1 %cusan_isEpochInvalid207, %cusan_isLocali1208, !dbg !75
  %cusan_tagPart210 = lshr i64 %cusan_ptrInt197, %cusan_dynOff204, !dbg !75
  %cusan_tag211 = and i64 %cusan_tagPart210, 63, !dbg !75
  %cusan_alignMask212 = shl i64 8, %cusan_tag211, !dbg !75
  %cusan_alignMask213 = sub i64 %cusan_alignMask212, 1, !dbg !75
  %cusan_alignMask214 = xor i64 %cusan_alignMask213, -1, !dbg !75
  %cusan_alignedPtrInt215 = and i64 %cusan_rawPtrInt199, %cusan_alignMask214, !dbg !75
  %cusan_alignedPtr216 = inttoptr i64 %cusan_alignedPtrInt215 to ptr, !dbg !75
  %cusan_exactSize217 = load i64, ptr %cusan_alignedPtr216, align 8, !dbg !75
  %cusan_bound218 = add i64 %cusan_rawPtrInt199, 4, !dbg !75
  %cusan_sizeBound219 = add i64 %cusan_alignedPtrInt215, %cusan_exactSize217, !dbg !75
  %cusan_isInvalid220 = icmp ugt i64 %cusan_bound218, %cusan_sizeBound219, !dbg !75
  %cusan_accessOff221 = sub i64 %cusan_rawPtrInt199, %cusan_alignedPtrInt215, !dbg !75
  %cusan_isInvalidLeft222 = icmp slt i64 %cusan_accessOff221, 8, !dbg !75
  %cusan_isInvalid223 = or i1 %cusan_isInvalid220, %cusan_isInvalidLeft222, !dbg !75
  %cusan_isInvalidFinal224 = or i1 %cusan_isInvalid223, %cusan_isInvalidPtr198, !dbg !75
  %cusan_isInvalidOrEpoch225 = or i1 %cusan_isInvalidFinal224, %cusan_isEpochInvalidOrPtr209, !dbg !75
  br i1 %cusan_isInvalidOrEpoch225, label %cusan_warn226, label %mem.cont227, !dbg !75, !prof !18

mem.cont227:                                      ; preds = %cusan_warn226, %mem.cont196
  store float %49, ptr %cusan_rawPtr200, align 4, !dbg !75, !tbaa !41, !cusan_instrumented !13
  %50 = or disjoint i32 %38, 1, !dbg !76
  %51 = mul nuw nsw i32 %50, 40960, !dbg !69
  %52 = add nsw i32 %51, %24, !dbg !70
  %53 = sext i32 %52 to i64, !dbg !71
  %54 = getelementptr inbounds float, ptr %3, i64 %53, !dbg !71
  %cusan_origPtrInt40 = ptrtoint ptr %3 to i64, !dbg !71
  %cusan_gepPtrInt41 = ptrtoint ptr %54 to i64, !dbg !71
  %cusan_isLocalShifted42 = lshr i64 %cusan_origPtrInt40, 48, !dbg !71
  %cusan_isLocal43 = and i64 %cusan_isLocalShifted42, 1, !dbg !71
  %cusan_dynOff44 = mul i64 %cusan_isLocal43, 8, !dbg !71
  %cusan_dynOff45 = add i64 %cusan_dynOff44, 41, !dbg !71
  %cusan_tagPart46 = lshr i64 %cusan_origPtrInt40, %cusan_dynOff45, !dbg !71
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !71
  %cusan_shiftBaseSize48 = add i64 %cusan_tag47, 3, !dbg !71
  %cusan_leastBits49 = xor i64 %cusan_origPtrInt40, %cusan_gepPtrInt41, !dbg !71
  %cusan_isInvalid50 = lshr i64 %cusan_leastBits49, %cusan_shiftBaseSize48, !dbg !71
  %cusan_isInvalidCmp51 = icmp ugt i64 %cusan_isInvalid50, 0, !dbg !71
  %cusan_isInvalidZExt52 = zext i1 %cusan_isInvalidCmp51 to i64, !dbg !71
  %cusan_isInvalidShifted53 = shl i64 %cusan_isInvalidZExt52, 63, !dbg !71
  %cusan_newGEPInt54 = or i64 %cusan_gepPtrInt41, %cusan_isInvalidShifted53, !dbg !71
  %cusan_newGEP55 = inttoptr i64 %cusan_newGEPInt54 to ptr, !dbg !71
  %cusan_ptrInt228 = ptrtoint ptr %cusan_newGEP55 to i64, !dbg !71
  %cusan_isInvalidPtr229 = icmp uge i64 %cusan_ptrInt228, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt230 = and i64 %cusan_ptrInt228, -1152640029630136321, !dbg !71
  %cusan_rawPtr231 = inttoptr i64 %cusan_rawPtrInt230 to ptr, !dbg !71
  %cusan_isLocalShifted232 = lshr i64 %cusan_ptrInt228, 48, !dbg !71
  %cusan_isLocal233 = and i64 %cusan_isLocalShifted232, 1, !dbg !71
  %cusan_dynOff234 = mul i64 %cusan_isLocal233, 8, !dbg !71
  %cusan_dynOff235 = add i64 %cusan_dynOff234, 41, !dbg !71
  %cusan_ptrEpoch236 = lshr i64 %cusan_ptrInt228, 54, !dbg !71
  %cusan_ptrEpochCast237 = trunc i64 %cusan_ptrEpoch236 to i8, !dbg !71
  %cusan_isEpochInvalid238 = icmp ugt i8 %cusan_ptrEpochCast237, %cusan_epochRem, !dbg !71
  %cusan_isLocali1239 = trunc i64 %cusan_isLocal233 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr240 = and i1 %cusan_isEpochInvalid238, %cusan_isLocali1239, !dbg !71
  %cusan_tagPart241 = lshr i64 %cusan_ptrInt228, %cusan_dynOff235, !dbg !71
  %cusan_tag242 = and i64 %cusan_tagPart241, 63, !dbg !71
  %cusan_alignMask243 = shl i64 8, %cusan_tag242, !dbg !71
  %cusan_alignMask244 = sub i64 %cusan_alignMask243, 1, !dbg !71
  %cusan_alignMask245 = xor i64 %cusan_alignMask244, -1, !dbg !71
  %cusan_alignedPtrInt246 = and i64 %cusan_rawPtrInt230, %cusan_alignMask245, !dbg !71
  %cusan_alignedPtr247 = inttoptr i64 %cusan_alignedPtrInt246 to ptr, !dbg !71
  %cusan_exactSize248 = load i64, ptr %cusan_alignedPtr247, align 8, !dbg !71
  %cusan_bound249 = add i64 %cusan_rawPtrInt230, 4, !dbg !71
  %cusan_sizeBound250 = add i64 %cusan_alignedPtrInt246, %cusan_exactSize248, !dbg !71
  %cusan_isInvalid251 = icmp ugt i64 %cusan_bound249, %cusan_sizeBound250, !dbg !71
  %cusan_accessOff252 = sub i64 %cusan_rawPtrInt230, %cusan_alignedPtrInt246, !dbg !71
  %cusan_isInvalidLeft253 = icmp slt i64 %cusan_accessOff252, 8, !dbg !71
  %cusan_isInvalid254 = or i1 %cusan_isInvalid251, %cusan_isInvalidLeft253, !dbg !71
  %cusan_isInvalidFinal255 = or i1 %cusan_isInvalid254, %cusan_isInvalidPtr229, !dbg !71
  %cusan_isInvalidOrEpoch256 = or i1 %cusan_isInvalidFinal255, %cusan_isEpochInvalidOrPtr240, !dbg !71
  br i1 %cusan_isInvalidOrEpoch256, label %cusan_warn257, label %mem.cont258, !dbg !71, !prof !18

mem.cont258:                                      ; preds = %cusan_warn257, %mem.cont227
  %55 = load float, ptr %cusan_rawPtr231, align 4, !dbg !71, !tbaa !41, !cusan_instrumented !13
  %56 = fmul contract float %2, %55, !dbg !72
  %57 = zext nneg i32 %50 to i64, !dbg !73
  %58 = getelementptr inbounds nuw float, ptr %5, i64 %57, !dbg !73
  %cusan_origPtrInt56 = ptrtoint ptr %5 to i64, !dbg !73
  %cusan_gepPtrInt57 = ptrtoint ptr %58 to i64, !dbg !73
  %cusan_isLocalShifted58 = lshr i64 %cusan_origPtrInt56, 48, !dbg !73
  %cusan_isLocal59 = and i64 %cusan_isLocalShifted58, 1, !dbg !73
  %cusan_dynOff60 = mul i64 %cusan_isLocal59, 8, !dbg !73
  %cusan_dynOff61 = add i64 %cusan_dynOff60, 41, !dbg !73
  %cusan_tagPart62 = lshr i64 %cusan_origPtrInt56, %cusan_dynOff61, !dbg !73
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !73
  %cusan_shiftBaseSize64 = add i64 %cusan_tag63, 3, !dbg !73
  %cusan_leastBits65 = xor i64 %cusan_origPtrInt56, %cusan_gepPtrInt57, !dbg !73
  %cusan_isInvalid66 = lshr i64 %cusan_leastBits65, %cusan_shiftBaseSize64, !dbg !73
  %cusan_isInvalidCmp67 = icmp ugt i64 %cusan_isInvalid66, 0, !dbg !73
  %cusan_isInvalidZExt68 = zext i1 %cusan_isInvalidCmp67 to i64, !dbg !73
  %cusan_isInvalidShifted69 = shl i64 %cusan_isInvalidZExt68, 63, !dbg !73
  %cusan_newGEPInt70 = or i64 %cusan_gepPtrInt57, %cusan_isInvalidShifted69, !dbg !73
  %cusan_newGEP71 = inttoptr i64 %cusan_newGEPInt70 to ptr, !dbg !73
  %cusan_ptrInt259 = ptrtoint ptr %cusan_newGEP71 to i64, !dbg !73
  %cusan_isInvalidPtr260 = icmp uge i64 %cusan_ptrInt259, -9223372036854775808, !dbg !73
  %cusan_rawPtrInt261 = and i64 %cusan_ptrInt259, -1152640029630136321, !dbg !73
  %cusan_rawPtr262 = inttoptr i64 %cusan_rawPtrInt261 to ptr, !dbg !73
  %cusan_isLocalShifted263 = lshr i64 %cusan_ptrInt259, 48, !dbg !73
  %cusan_isLocal264 = and i64 %cusan_isLocalShifted263, 1, !dbg !73
  %cusan_dynOff265 = mul i64 %cusan_isLocal264, 8, !dbg !73
  %cusan_dynOff266 = add i64 %cusan_dynOff265, 41, !dbg !73
  %cusan_ptrEpoch267 = lshr i64 %cusan_ptrInt259, 54, !dbg !73
  %cusan_ptrEpochCast268 = trunc i64 %cusan_ptrEpoch267 to i8, !dbg !73
  %cusan_isEpochInvalid269 = icmp ugt i8 %cusan_ptrEpochCast268, %cusan_epochRem, !dbg !73
  %cusan_isLocali1270 = trunc i64 %cusan_isLocal264 to i1, !dbg !73
  %cusan_isEpochInvalidOrPtr271 = and i1 %cusan_isEpochInvalid269, %cusan_isLocali1270, !dbg !73
  %cusan_tagPart272 = lshr i64 %cusan_ptrInt259, %cusan_dynOff266, !dbg !73
  %cusan_tag273 = and i64 %cusan_tagPart272, 63, !dbg !73
  %cusan_alignMask274 = shl i64 8, %cusan_tag273, !dbg !73
  %cusan_alignMask275 = sub i64 %cusan_alignMask274, 1, !dbg !73
  %cusan_alignMask276 = xor i64 %cusan_alignMask275, -1, !dbg !73
  %cusan_alignedPtrInt277 = and i64 %cusan_rawPtrInt261, %cusan_alignMask276, !dbg !73
  %cusan_alignedPtr278 = inttoptr i64 %cusan_alignedPtrInt277 to ptr, !dbg !73
  %cusan_exactSize279 = load i64, ptr %cusan_alignedPtr278, align 8, !dbg !73
  %cusan_bound280 = add i64 %cusan_rawPtrInt261, 4, !dbg !73
  %cusan_sizeBound281 = add i64 %cusan_alignedPtrInt277, %cusan_exactSize279, !dbg !73
  %cusan_isInvalid282 = icmp ugt i64 %cusan_bound280, %cusan_sizeBound281, !dbg !73
  %cusan_accessOff283 = sub i64 %cusan_rawPtrInt261, %cusan_alignedPtrInt277, !dbg !73
  %cusan_isInvalidLeft284 = icmp slt i64 %cusan_accessOff283, 8, !dbg !73
  %cusan_isInvalid285 = or i1 %cusan_isInvalid282, %cusan_isInvalidLeft284, !dbg !73
  %cusan_isInvalidFinal286 = or i1 %cusan_isInvalid285, %cusan_isInvalidPtr260, !dbg !73
  %cusan_isInvalidOrEpoch287 = or i1 %cusan_isInvalidFinal286, %cusan_isEpochInvalidOrPtr271, !dbg !73
  br i1 %cusan_isInvalidOrEpoch287, label %cusan_warn288, label %mem.cont289, !dbg !73, !prof !18

mem.cont289:                                      ; preds = %cusan_warn288, %mem.cont258
  %59 = load float, ptr %cusan_rawPtr262, align 4, !dbg !73, !tbaa !41, !cusan_instrumented !13
  %60 = fmul contract float %56, %59, !dbg !74
  %61 = fadd contract float %49, %60, !dbg !75
  %cusan_ptrInt290 = ptrtoint ptr %29 to i64, !dbg !75
  %cusan_isInvalidPtr291 = icmp uge i64 %cusan_ptrInt290, -9223372036854775808, !dbg !75
  %cusan_rawPtrInt292 = and i64 %cusan_ptrInt290, -1152640029630136321, !dbg !75
  %cusan_rawPtr293 = inttoptr i64 %cusan_rawPtrInt292 to ptr, !dbg !75
  %cusan_isLocalShifted294 = lshr i64 %cusan_ptrInt290, 48, !dbg !75
  %cusan_isLocal295 = and i64 %cusan_isLocalShifted294, 1, !dbg !75
  %cusan_dynOff296 = mul i64 %cusan_isLocal295, 8, !dbg !75
  %cusan_dynOff297 = add i64 %cusan_dynOff296, 41, !dbg !75
  %cusan_ptrEpoch298 = lshr i64 %cusan_ptrInt290, 54, !dbg !75
  %cusan_ptrEpochCast299 = trunc i64 %cusan_ptrEpoch298 to i8, !dbg !75
  %cusan_isEpochInvalid300 = icmp ugt i8 %cusan_ptrEpochCast299, %cusan_epochRem, !dbg !75
  %cusan_isLocali1301 = trunc i64 %cusan_isLocal295 to i1, !dbg !75
  %cusan_isEpochInvalidOrPtr302 = and i1 %cusan_isEpochInvalid300, %cusan_isLocali1301, !dbg !75
  %cusan_tagPart303 = lshr i64 %cusan_ptrInt290, %cusan_dynOff297, !dbg !75
  %cusan_tag304 = and i64 %cusan_tagPart303, 63, !dbg !75
  %cusan_alignMask305 = shl i64 8, %cusan_tag304, !dbg !75
  %cusan_alignMask306 = sub i64 %cusan_alignMask305, 1, !dbg !75
  %cusan_alignMask307 = xor i64 %cusan_alignMask306, -1, !dbg !75
  %cusan_alignedPtrInt308 = and i64 %cusan_rawPtrInt292, %cusan_alignMask307, !dbg !75
  %cusan_alignedPtr309 = inttoptr i64 %cusan_alignedPtrInt308 to ptr, !dbg !75
  %cusan_exactSize310 = load i64, ptr %cusan_alignedPtr309, align 8, !dbg !75
  %cusan_bound311 = add i64 %cusan_rawPtrInt292, 4, !dbg !75
  %cusan_sizeBound312 = add i64 %cusan_alignedPtrInt308, %cusan_exactSize310, !dbg !75
  %cusan_isInvalid313 = icmp ugt i64 %cusan_bound311, %cusan_sizeBound312, !dbg !75
  %cusan_accessOff314 = sub i64 %cusan_rawPtrInt292, %cusan_alignedPtrInt308, !dbg !75
  %cusan_isInvalidLeft315 = icmp slt i64 %cusan_accessOff314, 8, !dbg !75
  %cusan_isInvalid316 = or i1 %cusan_isInvalid313, %cusan_isInvalidLeft315, !dbg !75
  %cusan_isInvalidFinal317 = or i1 %cusan_isInvalid316, %cusan_isInvalidPtr291, !dbg !75
  %cusan_isInvalidOrEpoch318 = or i1 %cusan_isInvalidFinal317, %cusan_isEpochInvalidOrPtr302, !dbg !75
  br i1 %cusan_isInvalidOrEpoch318, label %cusan_warn319, label %mem.cont320, !dbg !75, !prof !18

mem.cont320:                                      ; preds = %cusan_warn319, %mem.cont289
  store float %61, ptr %cusan_rawPtr293, align 4, !dbg !75, !tbaa !41, !cusan_instrumented !13
  %62 = add nuw i32 %38, 2, !dbg !76
  %63 = icmp eq i32 %62, %35, !dbg !68
  br i1 %63, label %.loopexit.loopexit, label %36, !dbg !68, !llvm.loop !77

.loopexit.loopexit:                               ; preds = %mem.cont320
  br label %.loopexit, !dbg !68

.loopexit:                                        ; preds = %.loopexit.loopexit, %31
  %64 = phi float [ poison, %31 ], [ %61, %.loopexit.loopexit ]
  %65 = phi float [ %30, %31 ], [ %61, %.loopexit.loopexit ]
  %66 = phi i32 [ 0, %31 ], [ %62, %.loopexit.loopexit ]
  %67 = icmp eq i32 %32, 0, !dbg !68
  br i1 %67, label %80, label %68, !dbg !68

68:                                               ; preds = %.loopexit
  %69 = mul nuw nsw i32 %66, 40960, !dbg !69
  %70 = add nsw i32 %69, %24, !dbg !70
  %71 = sext i32 %70 to i64, !dbg !71
  %72 = getelementptr inbounds float, ptr %3, i64 %71, !dbg !71
  %cusan_origPtrInt72 = ptrtoint ptr %3 to i64, !dbg !71
  %cusan_gepPtrInt73 = ptrtoint ptr %72 to i64, !dbg !71
  %cusan_isLocalShifted74 = lshr i64 %cusan_origPtrInt72, 48, !dbg !71
  %cusan_isLocal75 = and i64 %cusan_isLocalShifted74, 1, !dbg !71
  %cusan_dynOff76 = mul i64 %cusan_isLocal75, 8, !dbg !71
  %cusan_dynOff77 = add i64 %cusan_dynOff76, 41, !dbg !71
  %cusan_tagPart78 = lshr i64 %cusan_origPtrInt72, %cusan_dynOff77, !dbg !71
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !71
  %cusan_shiftBaseSize80 = add i64 %cusan_tag79, 3, !dbg !71
  %cusan_leastBits81 = xor i64 %cusan_origPtrInt72, %cusan_gepPtrInt73, !dbg !71
  %cusan_isInvalid82 = lshr i64 %cusan_leastBits81, %cusan_shiftBaseSize80, !dbg !71
  %cusan_isInvalidCmp83 = icmp ugt i64 %cusan_isInvalid82, 0, !dbg !71
  %cusan_isInvalidZExt84 = zext i1 %cusan_isInvalidCmp83 to i64, !dbg !71
  %cusan_isInvalidShifted85 = shl i64 %cusan_isInvalidZExt84, 63, !dbg !71
  %cusan_newGEPInt86 = or i64 %cusan_gepPtrInt73, %cusan_isInvalidShifted85, !dbg !71
  %cusan_newGEP87 = inttoptr i64 %cusan_newGEPInt86 to ptr, !dbg !71
  %cusan_ptrInt321 = ptrtoint ptr %cusan_newGEP87 to i64, !dbg !71
  %cusan_isInvalidPtr322 = icmp uge i64 %cusan_ptrInt321, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt323 = and i64 %cusan_ptrInt321, -1152640029630136321, !dbg !71
  %cusan_rawPtr324 = inttoptr i64 %cusan_rawPtrInt323 to ptr, !dbg !71
  %cusan_isLocalShifted325 = lshr i64 %cusan_ptrInt321, 48, !dbg !71
  %cusan_isLocal326 = and i64 %cusan_isLocalShifted325, 1, !dbg !71
  %cusan_dynOff327 = mul i64 %cusan_isLocal326, 8, !dbg !71
  %cusan_dynOff328 = add i64 %cusan_dynOff327, 41, !dbg !71
  %cusan_ptrEpoch329 = lshr i64 %cusan_ptrInt321, 54, !dbg !71
  %cusan_ptrEpochCast330 = trunc i64 %cusan_ptrEpoch329 to i8, !dbg !71
  %cusan_isEpochInvalid331 = icmp ugt i8 %cusan_ptrEpochCast330, %cusan_epochRem, !dbg !71
  %cusan_isLocali1332 = trunc i64 %cusan_isLocal326 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr333 = and i1 %cusan_isEpochInvalid331, %cusan_isLocali1332, !dbg !71
  %cusan_tagPart334 = lshr i64 %cusan_ptrInt321, %cusan_dynOff328, !dbg !71
  %cusan_tag335 = and i64 %cusan_tagPart334, 63, !dbg !71
  %cusan_alignMask336 = shl i64 8, %cusan_tag335, !dbg !71
  %cusan_alignMask337 = sub i64 %cusan_alignMask336, 1, !dbg !71
  %cusan_alignMask338 = xor i64 %cusan_alignMask337, -1, !dbg !71
  %cusan_alignedPtrInt339 = and i64 %cusan_rawPtrInt323, %cusan_alignMask338, !dbg !71
  %cusan_alignedPtr340 = inttoptr i64 %cusan_alignedPtrInt339 to ptr, !dbg !71
  %cusan_exactSize341 = load i64, ptr %cusan_alignedPtr340, align 8, !dbg !71
  %cusan_bound342 = add i64 %cusan_rawPtrInt323, 4, !dbg !71
  %cusan_sizeBound343 = add i64 %cusan_alignedPtrInt339, %cusan_exactSize341, !dbg !71
  %cusan_isInvalid344 = icmp ugt i64 %cusan_bound342, %cusan_sizeBound343, !dbg !71
  %cusan_accessOff345 = sub i64 %cusan_rawPtrInt323, %cusan_alignedPtrInt339, !dbg !71
  %cusan_isInvalidLeft346 = icmp slt i64 %cusan_accessOff345, 8, !dbg !71
  %cusan_isInvalid347 = or i1 %cusan_isInvalid344, %cusan_isInvalidLeft346, !dbg !71
  %cusan_isInvalidFinal348 = or i1 %cusan_isInvalid347, %cusan_isInvalidPtr322, !dbg !71
  %cusan_isInvalidOrEpoch349 = or i1 %cusan_isInvalidFinal348, %cusan_isEpochInvalidOrPtr333, !dbg !71
  br i1 %cusan_isInvalidOrEpoch349, label %cusan_warn350, label %mem.cont351, !dbg !71, !prof !18

mem.cont351:                                      ; preds = %cusan_warn350, %68
  %73 = load float, ptr %cusan_rawPtr324, align 4, !dbg !71, !tbaa !41, !cusan_instrumented !13
  %74 = fmul contract float %2, %73, !dbg !72
  %75 = zext nneg i32 %66 to i64, !dbg !73
  %76 = getelementptr inbounds nuw float, ptr %5, i64 %75, !dbg !73
  %cusan_origPtrInt88 = ptrtoint ptr %5 to i64, !dbg !73
  %cusan_gepPtrInt89 = ptrtoint ptr %76 to i64, !dbg !73
  %cusan_isLocalShifted90 = lshr i64 %cusan_origPtrInt88, 48, !dbg !73
  %cusan_isLocal91 = and i64 %cusan_isLocalShifted90, 1, !dbg !73
  %cusan_dynOff92 = mul i64 %cusan_isLocal91, 8, !dbg !73
  %cusan_dynOff93 = add i64 %cusan_dynOff92, 41, !dbg !73
  %cusan_tagPart94 = lshr i64 %cusan_origPtrInt88, %cusan_dynOff93, !dbg !73
  %cusan_tag95 = and i64 %cusan_tagPart94, 63, !dbg !73
  %cusan_shiftBaseSize96 = add i64 %cusan_tag95, 3, !dbg !73
  %cusan_leastBits97 = xor i64 %cusan_origPtrInt88, %cusan_gepPtrInt89, !dbg !73
  %cusan_isInvalid98 = lshr i64 %cusan_leastBits97, %cusan_shiftBaseSize96, !dbg !73
  %cusan_isInvalidCmp99 = icmp ugt i64 %cusan_isInvalid98, 0, !dbg !73
  %cusan_isInvalidZExt100 = zext i1 %cusan_isInvalidCmp99 to i64, !dbg !73
  %cusan_isInvalidShifted101 = shl i64 %cusan_isInvalidZExt100, 63, !dbg !73
  %cusan_newGEPInt102 = or i64 %cusan_gepPtrInt89, %cusan_isInvalidShifted101, !dbg !73
  %cusan_newGEP103 = inttoptr i64 %cusan_newGEPInt102 to ptr, !dbg !73
  %cusan_ptrInt352 = ptrtoint ptr %cusan_newGEP103 to i64, !dbg !73
  %cusan_isInvalidPtr353 = icmp uge i64 %cusan_ptrInt352, -9223372036854775808, !dbg !73
  %cusan_rawPtrInt354 = and i64 %cusan_ptrInt352, -1152640029630136321, !dbg !73
  %cusan_rawPtr355 = inttoptr i64 %cusan_rawPtrInt354 to ptr, !dbg !73
  %cusan_isLocalShifted356 = lshr i64 %cusan_ptrInt352, 48, !dbg !73
  %cusan_isLocal357 = and i64 %cusan_isLocalShifted356, 1, !dbg !73
  %cusan_dynOff358 = mul i64 %cusan_isLocal357, 8, !dbg !73
  %cusan_dynOff359 = add i64 %cusan_dynOff358, 41, !dbg !73
  %cusan_ptrEpoch360 = lshr i64 %cusan_ptrInt352, 54, !dbg !73
  %cusan_ptrEpochCast361 = trunc i64 %cusan_ptrEpoch360 to i8, !dbg !73
  %cusan_isEpochInvalid362 = icmp ugt i8 %cusan_ptrEpochCast361, %cusan_epochRem, !dbg !73
  %cusan_isLocali1363 = trunc i64 %cusan_isLocal357 to i1, !dbg !73
  %cusan_isEpochInvalidOrPtr364 = and i1 %cusan_isEpochInvalid362, %cusan_isLocali1363, !dbg !73
  %cusan_tagPart365 = lshr i64 %cusan_ptrInt352, %cusan_dynOff359, !dbg !73
  %cusan_tag366 = and i64 %cusan_tagPart365, 63, !dbg !73
  %cusan_alignMask367 = shl i64 8, %cusan_tag366, !dbg !73
  %cusan_alignMask368 = sub i64 %cusan_alignMask367, 1, !dbg !73
  %cusan_alignMask369 = xor i64 %cusan_alignMask368, -1, !dbg !73
  %cusan_alignedPtrInt370 = and i64 %cusan_rawPtrInt354, %cusan_alignMask369, !dbg !73
  %cusan_alignedPtr371 = inttoptr i64 %cusan_alignedPtrInt370 to ptr, !dbg !73
  %cusan_exactSize372 = load i64, ptr %cusan_alignedPtr371, align 8, !dbg !73
  %cusan_bound373 = add i64 %cusan_rawPtrInt354, 4, !dbg !73
  %cusan_sizeBound374 = add i64 %cusan_alignedPtrInt370, %cusan_exactSize372, !dbg !73
  %cusan_isInvalid375 = icmp ugt i64 %cusan_bound373, %cusan_sizeBound374, !dbg !73
  %cusan_accessOff376 = sub i64 %cusan_rawPtrInt354, %cusan_alignedPtrInt370, !dbg !73
  %cusan_isInvalidLeft377 = icmp slt i64 %cusan_accessOff376, 8, !dbg !73
  %cusan_isInvalid378 = or i1 %cusan_isInvalid375, %cusan_isInvalidLeft377, !dbg !73
  %cusan_isInvalidFinal379 = or i1 %cusan_isInvalid378, %cusan_isInvalidPtr353, !dbg !73
  %cusan_isInvalidOrEpoch380 = or i1 %cusan_isInvalidFinal379, %cusan_isEpochInvalidOrPtr364, !dbg !73
  br i1 %cusan_isInvalidOrEpoch380, label %cusan_warn381, label %mem.cont382, !dbg !73, !prof !18

mem.cont382:                                      ; preds = %cusan_warn381, %mem.cont351
  %77 = load float, ptr %cusan_rawPtr355, align 4, !dbg !73, !tbaa !41, !cusan_instrumented !13
  %78 = fmul contract float %74, %77, !dbg !74
  %79 = fadd contract float %65, %78, !dbg !75
  %cusan_ptrInt383 = ptrtoint ptr %29 to i64, !dbg !75
  %cusan_isInvalidPtr384 = icmp uge i64 %cusan_ptrInt383, -9223372036854775808, !dbg !75
  %cusan_rawPtrInt385 = and i64 %cusan_ptrInt383, -1152640029630136321, !dbg !75
  %cusan_rawPtr386 = inttoptr i64 %cusan_rawPtrInt385 to ptr, !dbg !75
  %cusan_isLocalShifted387 = lshr i64 %cusan_ptrInt383, 48, !dbg !75
  %cusan_isLocal388 = and i64 %cusan_isLocalShifted387, 1, !dbg !75
  %cusan_dynOff389 = mul i64 %cusan_isLocal388, 8, !dbg !75
  %cusan_dynOff390 = add i64 %cusan_dynOff389, 41, !dbg !75
  %cusan_ptrEpoch391 = lshr i64 %cusan_ptrInt383, 54, !dbg !75
  %cusan_ptrEpochCast392 = trunc i64 %cusan_ptrEpoch391 to i8, !dbg !75
  %cusan_isEpochInvalid393 = icmp ugt i8 %cusan_ptrEpochCast392, %cusan_epochRem, !dbg !75
  %cusan_isLocali1394 = trunc i64 %cusan_isLocal388 to i1, !dbg !75
  %cusan_isEpochInvalidOrPtr395 = and i1 %cusan_isEpochInvalid393, %cusan_isLocali1394, !dbg !75
  %cusan_tagPart396 = lshr i64 %cusan_ptrInt383, %cusan_dynOff390, !dbg !75
  %cusan_tag397 = and i64 %cusan_tagPart396, 63, !dbg !75
  %cusan_alignMask398 = shl i64 8, %cusan_tag397, !dbg !75
  %cusan_alignMask399 = sub i64 %cusan_alignMask398, 1, !dbg !75
  %cusan_alignMask400 = xor i64 %cusan_alignMask399, -1, !dbg !75
  %cusan_alignedPtrInt401 = and i64 %cusan_rawPtrInt385, %cusan_alignMask400, !dbg !75
  %cusan_alignedPtr402 = inttoptr i64 %cusan_alignedPtrInt401 to ptr, !dbg !75
  %cusan_exactSize403 = load i64, ptr %cusan_alignedPtr402, align 8, !dbg !75
  %cusan_bound404 = add i64 %cusan_rawPtrInt385, 4, !dbg !75
  %cusan_sizeBound405 = add i64 %cusan_alignedPtrInt401, %cusan_exactSize403, !dbg !75
  %cusan_isInvalid406 = icmp ugt i64 %cusan_bound404, %cusan_sizeBound405, !dbg !75
  %cusan_accessOff407 = sub i64 %cusan_rawPtrInt385, %cusan_alignedPtrInt401, !dbg !75
  %cusan_isInvalidLeft408 = icmp slt i64 %cusan_accessOff407, 8, !dbg !75
  %cusan_isInvalid409 = or i1 %cusan_isInvalid406, %cusan_isInvalidLeft408, !dbg !75
  %cusan_isInvalidFinal410 = or i1 %cusan_isInvalid409, %cusan_isInvalidPtr384, !dbg !75
  %cusan_isInvalidOrEpoch411 = or i1 %cusan_isInvalidFinal410, %cusan_isEpochInvalidOrPtr395, !dbg !75
  br i1 %cusan_isInvalidOrEpoch411, label %cusan_warn412, label %mem.cont413, !dbg !75, !prof !18

mem.cont413:                                      ; preds = %cusan_warn412, %mem.cont382
  store float %79, ptr %cusan_rawPtr386, align 4, !dbg !75, !tbaa !41, !cusan_instrumented !13
  br label %80, !dbg !80

80:                                               ; preds = %mem.cont413, %.loopexit, %mem.cont134
  %81 = phi float [ %30, %mem.cont134 ], [ %64, %.loopexit ], [ %79, %mem.cont413 ], !dbg !81
  %82 = getelementptr inbounds float, ptr %6, i64 %28, !dbg !80
  %cusan_origPtrInt104 = ptrtoint ptr %6 to i64, !dbg !80
  %cusan_gepPtrInt105 = ptrtoint ptr %82 to i64, !dbg !80
  %cusan_isLocalShifted106 = lshr i64 %cusan_origPtrInt104, 48, !dbg !80
  %cusan_isLocal107 = and i64 %cusan_isLocalShifted106, 1, !dbg !80
  %cusan_dynOff108 = mul i64 %cusan_isLocal107, 8, !dbg !80
  %cusan_dynOff109 = add i64 %cusan_dynOff108, 41, !dbg !80
  %cusan_tagPart110 = lshr i64 %cusan_origPtrInt104, %cusan_dynOff109, !dbg !80
  %cusan_tag111 = and i64 %cusan_tagPart110, 63, !dbg !80
  %cusan_shiftBaseSize112 = add i64 %cusan_tag111, 3, !dbg !80
  %cusan_leastBits113 = xor i64 %cusan_origPtrInt104, %cusan_gepPtrInt105, !dbg !80
  %cusan_isInvalid114 = lshr i64 %cusan_leastBits113, %cusan_shiftBaseSize112, !dbg !80
  %cusan_isInvalidCmp115 = icmp ugt i64 %cusan_isInvalid114, 0, !dbg !80
  %cusan_isInvalidZExt116 = zext i1 %cusan_isInvalidCmp115 to i64, !dbg !80
  %cusan_isInvalidShifted117 = shl i64 %cusan_isInvalidZExt116, 63, !dbg !80
  %cusan_newGEPInt118 = or i64 %cusan_gepPtrInt105, %cusan_isInvalidShifted117, !dbg !80
  %cusan_newGEP119 = inttoptr i64 %cusan_newGEPInt118 to ptr, !dbg !80
  %cusan_ptrInt414 = ptrtoint ptr %cusan_newGEP119 to i64, !dbg !80
  %cusan_isInvalidPtr415 = icmp uge i64 %cusan_ptrInt414, -9223372036854775808, !dbg !80
  %cusan_rawPtrInt416 = and i64 %cusan_ptrInt414, -1152640029630136321, !dbg !80
  %cusan_rawPtr417 = inttoptr i64 %cusan_rawPtrInt416 to ptr, !dbg !80
  %cusan_isLocalShifted418 = lshr i64 %cusan_ptrInt414, 48, !dbg !80
  %cusan_isLocal419 = and i64 %cusan_isLocalShifted418, 1, !dbg !80
  %cusan_dynOff420 = mul i64 %cusan_isLocal419, 8, !dbg !80
  %cusan_dynOff421 = add i64 %cusan_dynOff420, 41, !dbg !80
  %cusan_ptrEpoch422 = lshr i64 %cusan_ptrInt414, 54, !dbg !80
  %cusan_ptrEpochCast423 = trunc i64 %cusan_ptrEpoch422 to i8, !dbg !80
  %cusan_isEpochInvalid424 = icmp ugt i8 %cusan_ptrEpochCast423, %cusan_epochRem, !dbg !80
  %cusan_isLocali1425 = trunc i64 %cusan_isLocal419 to i1, !dbg !80
  %cusan_isEpochInvalidOrPtr426 = and i1 %cusan_isEpochInvalid424, %cusan_isLocali1425, !dbg !80
  %cusan_tagPart427 = lshr i64 %cusan_ptrInt414, %cusan_dynOff421, !dbg !80
  %cusan_tag428 = and i64 %cusan_tagPart427, 63, !dbg !80
  %cusan_alignMask429 = shl i64 8, %cusan_tag428, !dbg !80
  %cusan_alignMask430 = sub i64 %cusan_alignMask429, 1, !dbg !80
  %cusan_alignMask431 = xor i64 %cusan_alignMask430, -1, !dbg !80
  %cusan_alignedPtrInt432 = and i64 %cusan_rawPtrInt416, %cusan_alignMask431, !dbg !80
  %cusan_alignedPtr433 = inttoptr i64 %cusan_alignedPtrInt432 to ptr, !dbg !80
  %cusan_exactSize434 = load i64, ptr %cusan_alignedPtr433, align 8, !dbg !80
  %cusan_bound435 = add i64 %cusan_rawPtrInt416, 4, !dbg !80
  %cusan_sizeBound436 = add i64 %cusan_alignedPtrInt432, %cusan_exactSize434, !dbg !80
  %cusan_isInvalid437 = icmp ugt i64 %cusan_bound435, %cusan_sizeBound436, !dbg !80
  %cusan_accessOff438 = sub i64 %cusan_rawPtrInt416, %cusan_alignedPtrInt432, !dbg !80
  %cusan_isInvalidLeft439 = icmp slt i64 %cusan_accessOff438, 8, !dbg !80
  %cusan_isInvalid440 = or i1 %cusan_isInvalid437, %cusan_isInvalidLeft439, !dbg !80
  %cusan_isInvalidFinal441 = or i1 %cusan_isInvalid440, %cusan_isInvalidPtr415, !dbg !80
  %cusan_isInvalidOrEpoch442 = or i1 %cusan_isInvalidFinal441, %cusan_isEpochInvalidOrPtr426, !dbg !80
  br i1 %cusan_isInvalidOrEpoch442, label %cusan_warn443, label %mem.cont444, !dbg !80, !prof !18

mem.cont444:                                      ; preds = %cusan_warn443, %80
  %83 = load float, ptr %cusan_rawPtr417, align 4, !dbg !80, !tbaa !41, !cusan_instrumented !13
  %84 = fadd contract float %81, %83, !dbg !81
  %cusan_ptrInt445 = ptrtoint ptr %cusan_newGEP to i64, !dbg !81
  %cusan_isInvalidPtr446 = icmp uge i64 %cusan_ptrInt445, -9223372036854775808, !dbg !81
  %cusan_rawPtrInt447 = and i64 %cusan_ptrInt445, -1152640029630136321, !dbg !81
  %cusan_rawPtr448 = inttoptr i64 %cusan_rawPtrInt447 to ptr, !dbg !81
  %cusan_isLocalShifted449 = lshr i64 %cusan_ptrInt445, 48, !dbg !81
  %cusan_isLocal450 = and i64 %cusan_isLocalShifted449, 1, !dbg !81
  %cusan_dynOff451 = mul i64 %cusan_isLocal450, 8, !dbg !81
  %cusan_dynOff452 = add i64 %cusan_dynOff451, 41, !dbg !81
  %cusan_ptrEpoch453 = lshr i64 %cusan_ptrInt445, 54, !dbg !81
  %cusan_ptrEpochCast454 = trunc i64 %cusan_ptrEpoch453 to i8, !dbg !81
  %cusan_isEpochInvalid455 = icmp ugt i8 %cusan_ptrEpochCast454, %cusan_epochRem, !dbg !81
  %cusan_isLocali1456 = trunc i64 %cusan_isLocal450 to i1, !dbg !81
  %cusan_isEpochInvalidOrPtr457 = and i1 %cusan_isEpochInvalid455, %cusan_isLocali1456, !dbg !81
  %cusan_tagPart458 = lshr i64 %cusan_ptrInt445, %cusan_dynOff452, !dbg !81
  %cusan_tag459 = and i64 %cusan_tagPart458, 63, !dbg !81
  %cusan_alignMask460 = shl i64 8, %cusan_tag459, !dbg !81
  %cusan_alignMask461 = sub i64 %cusan_alignMask460, 1, !dbg !81
  %cusan_alignMask462 = xor i64 %cusan_alignMask461, -1, !dbg !81
  %cusan_alignedPtrInt463 = and i64 %cusan_rawPtrInt447, %cusan_alignMask462, !dbg !81
  %cusan_alignedPtr464 = inttoptr i64 %cusan_alignedPtrInt463 to ptr, !dbg !81
  %cusan_exactSize465 = load i64, ptr %cusan_alignedPtr464, align 8, !dbg !81
  %cusan_bound466 = add i64 %cusan_rawPtrInt447, 4, !dbg !81
  %cusan_sizeBound467 = add i64 %cusan_alignedPtrInt463, %cusan_exactSize465, !dbg !81
  %cusan_isInvalid468 = icmp ugt i64 %cusan_bound466, %cusan_sizeBound467, !dbg !81
  %cusan_accessOff469 = sub i64 %cusan_rawPtrInt447, %cusan_alignedPtrInt463, !dbg !81
  %cusan_isInvalidLeft470 = icmp slt i64 %cusan_accessOff469, 8, !dbg !81
  %cusan_isInvalid471 = or i1 %cusan_isInvalid468, %cusan_isInvalidLeft470, !dbg !81
  %cusan_isInvalidFinal472 = or i1 %cusan_isInvalid471, %cusan_isInvalidPtr446, !dbg !81
  %cusan_isInvalidOrEpoch473 = or i1 %cusan_isInvalidFinal472, %cusan_isEpochInvalidOrPtr457, !dbg !81
  br i1 %cusan_isInvalidOrEpoch473, label %cusan_warn474, label %mem.cont475, !dbg !81, !prof !18

mem.cont475:                                      ; preds = %cusan_warn474, %mem.cont444
  store float %84, ptr %cusan_rawPtr448, align 4, !dbg !81, !tbaa !41, !cusan_instrumented !13
  br label %85, !dbg !82

85:                                               ; preds = %mem.cont475, %mem.cont
  ret void, !dbg !83

cusan_warn:                                       ; preds = %7
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !13
  br label %mem.cont, !dbg !58

cusan_warn133:                                    ; preds = %26
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont134

cusan_warn164:                                    ; preds = %36
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !13
  br label %mem.cont165, !dbg !71

cusan_warn195:                                    ; preds = %mem.cont165
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !73, !cusan_instrumented !13
  br label %mem.cont196, !dbg !73

cusan_warn226:                                    ; preds = %mem.cont196
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !75, !cusan_instrumented !13
  br label %mem.cont227, !dbg !75

cusan_warn257:                                    ; preds = %mem.cont227
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !13
  br label %mem.cont258, !dbg !71

cusan_warn288:                                    ; preds = %mem.cont258
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !73, !cusan_instrumented !13
  br label %mem.cont289, !dbg !73

cusan_warn319:                                    ; preds = %mem.cont289
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !75, !cusan_instrumented !13
  br label %mem.cont320, !dbg !75

cusan_warn350:                                    ; preds = %68
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !13
  br label %mem.cont351, !dbg !71

cusan_warn381:                                    ; preds = %mem.cont351
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !73, !cusan_instrumented !13
  br label %mem.cont382, !dbg !73

cusan_warn412:                                    ; preds = %mem.cont382
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !75, !cusan_instrumented !13
  br label %mem.cont413, !dbg !75

cusan_warn443:                                    ; preds = %80
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !80, !cusan_instrumented !13
  br label %mem.cont444, !dbg !80

cusan_warn474:                                    ; preds = %mem.cont444
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !81, !cusan_instrumented !13
  br label %mem.cont475, !dbg !81
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z14gemver_kernel3iffPfS_S_(i32 noundef %0, float noundef %1, float noundef %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef captures(none) %5) local_unnamed_addr #1 !dbg !84 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !85
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !85
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !85
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !85
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !85
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !85
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !85
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !85
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !85
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !85
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !85
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !85
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !85
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !85
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !85
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !85
  %9 = add i32 %8, %7, !dbg !85
  %10 = add i32 %cusan_tid_x, %9, !dbg !85
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !85
  %12 = mul i32 %cusan_blk_z, %11, !dbg !85
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !85
  %14 = add i32 %13, %12, !dbg !85
  %15 = add i32 %cusan_blk_x, %14, !dbg !85
  %16 = mul i32 %15, %blockSize, !dbg !85
  %17 = add i32 %10, %16, !dbg !85
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !85
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !85
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !85
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !85
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !85
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !85
  %18 = add i64 %cusan_lowerV, 1, !dbg !85
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !85
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !85
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !85
  %cusan_isInvalid104 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !85
  br i1 %cusan_isInvalid104, label %cusan_warn, label %mem.cont, !dbg !85, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !85
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !85
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !85
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !85
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !87
  %21 = mul i32 %19, %20, !dbg !89
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !90
  %23 = add i32 %21, %22, !dbg !92
  %24 = icmp sgt i32 %23, -1, !dbg !93
  %25 = icmp slt i32 %23, %0
  %26 = and i1 %24, %25, !dbg !94
  %27 = icmp sgt i32 %0, 0
  %28 = and i1 %27, %26, !dbg !94
  br i1 %28, label %29, label %78, !dbg !94

29:                                               ; preds = %mem.cont
  %30 = mul nuw nsw i32 %23, 40960
  %31 = zext nneg i32 %23 to i64
  %32 = getelementptr inbounds nuw float, ptr %5, i64 %31
  %cusan_origPtrInt = ptrtoint ptr %5 to i64
  %cusan_gepPtrInt = ptrtoint ptr %32 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff7 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff7
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %cusan_ptrInt = ptrtoint ptr %32 to i64
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr
  %cusan_isLocalShifted105 = lshr i64 %cusan_ptrInt, 48
  %cusan_isLocal106 = and i64 %cusan_isLocalShifted105, 1
  %cusan_dynOff107 = mul i64 %cusan_isLocal106, 8
  %cusan_dynOff108 = add i64 %cusan_dynOff107, 41
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem
  %cusan_isLocali1 = trunc i64 %cusan_isLocal106 to i1
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1
  %cusan_tagPart109 = lshr i64 %cusan_ptrInt, %cusan_dynOff108
  %cusan_tag110 = and i64 %cusan_tagPart109, 63
  %cusan_alignMask = shl i64 8, %cusan_tag110
  %cusan_alignMask111 = sub i64 %cusan_alignMask, 1
  %cusan_alignMask112 = xor i64 %cusan_alignMask111, -1
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask112
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8
  %cusan_bound = add i64 %cusan_rawPtrInt, 4
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize
  %cusan_isInvalid113 = icmp ugt i64 %cusan_bound, %cusan_sizeBound
  %cusan_accessOff114 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt
  %cusan_isInvalidLeft115 = icmp slt i64 %cusan_accessOff114, 8
  %cusan_isInvalid116 = or i1 %cusan_isInvalid113, %cusan_isInvalidLeft115
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid116, %cusan_isInvalidPtr
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn117, label %mem.cont118, !prof !18

mem.cont118:                                      ; preds = %cusan_warn117, %29
  %33 = load float, ptr %cusan_rawPtr, align 4, !tbaa !41, !cusan_instrumented !13
  %34 = and i32 %0, 1, !dbg !95
  %35 = icmp eq i32 %0, 1, !dbg !95
  br i1 %35, label %.loopexit, label %36, !dbg !95

36:                                               ; preds = %mem.cont118
  %37 = and i32 %0, 2147483646, !dbg !95
  br label %38, !dbg !95

38:                                               ; preds = %mem.cont304, %36
  %39 = phi float [ %33, %36 ], [ %61, %mem.cont304 ], !dbg !96
  %40 = phi i32 [ 0, %36 ], [ %62, %mem.cont304 ]
  %41 = add nuw nsw i32 %40, %30, !dbg !96
  %42 = zext nneg i32 %41 to i64, !dbg !97
  %43 = getelementptr inbounds nuw float, ptr %3, i64 %42, !dbg !97
  %cusan_origPtrInt8 = ptrtoint ptr %3 to i64, !dbg !97
  %cusan_gepPtrInt9 = ptrtoint ptr %43 to i64, !dbg !97
  %cusan_isLocalShifted10 = lshr i64 %cusan_origPtrInt8, 48, !dbg !97
  %cusan_isLocal11 = and i64 %cusan_isLocalShifted10, 1, !dbg !97
  %cusan_dynOff12 = mul i64 %cusan_isLocal11, 8, !dbg !97
  %cusan_dynOff13 = add i64 %cusan_dynOff12, 41, !dbg !97
  %cusan_tagPart14 = lshr i64 %cusan_origPtrInt8, %cusan_dynOff13, !dbg !97
  %cusan_tag15 = and i64 %cusan_tagPart14, 63, !dbg !97
  %cusan_shiftBaseSize16 = add i64 %cusan_tag15, 3, !dbg !97
  %cusan_leastBits17 = xor i64 %cusan_origPtrInt8, %cusan_gepPtrInt9, !dbg !97
  %cusan_isInvalid18 = lshr i64 %cusan_leastBits17, %cusan_shiftBaseSize16, !dbg !97
  %cusan_isInvalidCmp19 = icmp ugt i64 %cusan_isInvalid18, 0, !dbg !97
  %cusan_isInvalidZExt20 = zext i1 %cusan_isInvalidCmp19 to i64, !dbg !97
  %cusan_isInvalidShifted21 = shl i64 %cusan_isInvalidZExt20, 63, !dbg !97
  %cusan_newGEPInt22 = or i64 %cusan_gepPtrInt9, %cusan_isInvalidShifted21, !dbg !97
  %cusan_newGEP23 = inttoptr i64 %cusan_newGEPInt22 to ptr, !dbg !97
  %cusan_ptrInt119 = ptrtoint ptr %cusan_newGEP23 to i64, !dbg !97
  %cusan_isInvalidPtr120 = icmp uge i64 %cusan_ptrInt119, -9223372036854775808, !dbg !97
  %cusan_rawPtrInt121 = and i64 %cusan_ptrInt119, -1152640029630136321, !dbg !97
  %cusan_rawPtr122 = inttoptr i64 %cusan_rawPtrInt121 to ptr, !dbg !97
  %cusan_isLocalShifted123 = lshr i64 %cusan_ptrInt119, 48, !dbg !97
  %cusan_isLocal124 = and i64 %cusan_isLocalShifted123, 1, !dbg !97
  %cusan_dynOff125 = mul i64 %cusan_isLocal124, 8, !dbg !97
  %cusan_dynOff126 = add i64 %cusan_dynOff125, 41, !dbg !97
  %cusan_ptrEpoch127 = lshr i64 %cusan_ptrInt119, 54, !dbg !97
  %cusan_ptrEpochCast128 = trunc i64 %cusan_ptrEpoch127 to i8, !dbg !97
  %cusan_isEpochInvalid129 = icmp ugt i8 %cusan_ptrEpochCast128, %cusan_epochRem, !dbg !97
  %cusan_isLocali1130 = trunc i64 %cusan_isLocal124 to i1, !dbg !97
  %cusan_isEpochInvalidOrPtr131 = and i1 %cusan_isEpochInvalid129, %cusan_isLocali1130, !dbg !97
  %cusan_tagPart132 = lshr i64 %cusan_ptrInt119, %cusan_dynOff126, !dbg !97
  %cusan_tag133 = and i64 %cusan_tagPart132, 63, !dbg !97
  %cusan_alignMask134 = shl i64 8, %cusan_tag133, !dbg !97
  %cusan_alignMask135 = sub i64 %cusan_alignMask134, 1, !dbg !97
  %cusan_alignMask136 = xor i64 %cusan_alignMask135, -1, !dbg !97
  %cusan_alignedPtrInt137 = and i64 %cusan_rawPtrInt121, %cusan_alignMask136, !dbg !97
  %cusan_alignedPtr138 = inttoptr i64 %cusan_alignedPtrInt137 to ptr, !dbg !97
  %cusan_exactSize139 = load i64, ptr %cusan_alignedPtr138, align 8, !dbg !97
  %cusan_bound140 = add i64 %cusan_rawPtrInt121, 4, !dbg !97
  %cusan_sizeBound141 = add i64 %cusan_alignedPtrInt137, %cusan_exactSize139, !dbg !97
  %cusan_isInvalid142 = icmp ugt i64 %cusan_bound140, %cusan_sizeBound141, !dbg !97
  %cusan_accessOff143 = sub i64 %cusan_rawPtrInt121, %cusan_alignedPtrInt137, !dbg !97
  %cusan_isInvalidLeft144 = icmp slt i64 %cusan_accessOff143, 8, !dbg !97
  %cusan_isInvalid145 = or i1 %cusan_isInvalid142, %cusan_isInvalidLeft144, !dbg !97
  %cusan_isInvalidFinal146 = or i1 %cusan_isInvalid145, %cusan_isInvalidPtr120, !dbg !97
  %cusan_isInvalidOrEpoch147 = or i1 %cusan_isInvalidFinal146, %cusan_isEpochInvalidOrPtr131, !dbg !97
  br i1 %cusan_isInvalidOrEpoch147, label %cusan_warn148, label %mem.cont149, !dbg !97, !prof !18

mem.cont149:                                      ; preds = %cusan_warn148, %38
  %44 = load float, ptr %cusan_rawPtr122, align 4, !dbg !97, !tbaa !41, !cusan_instrumented !13
  %45 = fmul contract float %1, %44, !dbg !98
  %46 = zext nneg i32 %40 to i64, !dbg !99
  %47 = getelementptr inbounds nuw float, ptr %4, i64 %46, !dbg !99
  %cusan_origPtrInt24 = ptrtoint ptr %4 to i64, !dbg !99
  %cusan_gepPtrInt25 = ptrtoint ptr %47 to i64, !dbg !99
  %cusan_isLocalShifted26 = lshr i64 %cusan_origPtrInt24, 48, !dbg !99
  %cusan_isLocal27 = and i64 %cusan_isLocalShifted26, 1, !dbg !99
  %cusan_dynOff28 = mul i64 %cusan_isLocal27, 8, !dbg !99
  %cusan_dynOff29 = add i64 %cusan_dynOff28, 41, !dbg !99
  %cusan_tagPart30 = lshr i64 %cusan_origPtrInt24, %cusan_dynOff29, !dbg !99
  %cusan_tag31 = and i64 %cusan_tagPart30, 63, !dbg !99
  %cusan_shiftBaseSize32 = add i64 %cusan_tag31, 3, !dbg !99
  %cusan_leastBits33 = xor i64 %cusan_origPtrInt24, %cusan_gepPtrInt25, !dbg !99
  %cusan_isInvalid34 = lshr i64 %cusan_leastBits33, %cusan_shiftBaseSize32, !dbg !99
  %cusan_isInvalidCmp35 = icmp ugt i64 %cusan_isInvalid34, 0, !dbg !99
  %cusan_isInvalidZExt36 = zext i1 %cusan_isInvalidCmp35 to i64, !dbg !99
  %cusan_isInvalidShifted37 = shl i64 %cusan_isInvalidZExt36, 63, !dbg !99
  %cusan_newGEPInt38 = or i64 %cusan_gepPtrInt25, %cusan_isInvalidShifted37, !dbg !99
  %cusan_newGEP39 = inttoptr i64 %cusan_newGEPInt38 to ptr, !dbg !99
  %cusan_ptrInt150 = ptrtoint ptr %cusan_newGEP39 to i64, !dbg !99
  %cusan_isInvalidPtr151 = icmp uge i64 %cusan_ptrInt150, -9223372036854775808, !dbg !99
  %cusan_rawPtrInt152 = and i64 %cusan_ptrInt150, -1152640029630136321, !dbg !99
  %cusan_rawPtr153 = inttoptr i64 %cusan_rawPtrInt152 to ptr, !dbg !99
  %cusan_isLocalShifted154 = lshr i64 %cusan_ptrInt150, 48, !dbg !99
  %cusan_isLocal155 = and i64 %cusan_isLocalShifted154, 1, !dbg !99
  %cusan_dynOff156 = mul i64 %cusan_isLocal155, 8, !dbg !99
  %cusan_dynOff157 = add i64 %cusan_dynOff156, 41, !dbg !99
  %cusan_ptrEpoch158 = lshr i64 %cusan_ptrInt150, 54, !dbg !99
  %cusan_ptrEpochCast159 = trunc i64 %cusan_ptrEpoch158 to i8, !dbg !99
  %cusan_isEpochInvalid160 = icmp ugt i8 %cusan_ptrEpochCast159, %cusan_epochRem, !dbg !99
  %cusan_isLocali1161 = trunc i64 %cusan_isLocal155 to i1, !dbg !99
  %cusan_isEpochInvalidOrPtr162 = and i1 %cusan_isEpochInvalid160, %cusan_isLocali1161, !dbg !99
  %cusan_tagPart163 = lshr i64 %cusan_ptrInt150, %cusan_dynOff157, !dbg !99
  %cusan_tag164 = and i64 %cusan_tagPart163, 63, !dbg !99
  %cusan_alignMask165 = shl i64 8, %cusan_tag164, !dbg !99
  %cusan_alignMask166 = sub i64 %cusan_alignMask165, 1, !dbg !99
  %cusan_alignMask167 = xor i64 %cusan_alignMask166, -1, !dbg !99
  %cusan_alignedPtrInt168 = and i64 %cusan_rawPtrInt152, %cusan_alignMask167, !dbg !99
  %cusan_alignedPtr169 = inttoptr i64 %cusan_alignedPtrInt168 to ptr, !dbg !99
  %cusan_exactSize170 = load i64, ptr %cusan_alignedPtr169, align 8, !dbg !99
  %cusan_bound171 = add i64 %cusan_rawPtrInt152, 4, !dbg !99
  %cusan_sizeBound172 = add i64 %cusan_alignedPtrInt168, %cusan_exactSize170, !dbg !99
  %cusan_isInvalid173 = icmp ugt i64 %cusan_bound171, %cusan_sizeBound172, !dbg !99
  %cusan_accessOff174 = sub i64 %cusan_rawPtrInt152, %cusan_alignedPtrInt168, !dbg !99
  %cusan_isInvalidLeft175 = icmp slt i64 %cusan_accessOff174, 8, !dbg !99
  %cusan_isInvalid176 = or i1 %cusan_isInvalid173, %cusan_isInvalidLeft175, !dbg !99
  %cusan_isInvalidFinal177 = or i1 %cusan_isInvalid176, %cusan_isInvalidPtr151, !dbg !99
  %cusan_isInvalidOrEpoch178 = or i1 %cusan_isInvalidFinal177, %cusan_isEpochInvalidOrPtr162, !dbg !99
  br i1 %cusan_isInvalidOrEpoch178, label %cusan_warn179, label %mem.cont180, !dbg !99, !prof !18

mem.cont180:                                      ; preds = %cusan_warn179, %mem.cont149
  %48 = load float, ptr %cusan_rawPtr153, align 4, !dbg !99, !tbaa !41, !cusan_instrumented !13
  %49 = fmul contract float %45, %48, !dbg !100
  %50 = fadd contract float %39, %49, !dbg !101
  %cusan_ptrInt181 = ptrtoint ptr %32 to i64, !dbg !101
  %cusan_isInvalidPtr182 = icmp uge i64 %cusan_ptrInt181, -9223372036854775808, !dbg !101
  %cusan_rawPtrInt183 = and i64 %cusan_ptrInt181, -1152640029630136321, !dbg !101
  %cusan_rawPtr184 = inttoptr i64 %cusan_rawPtrInt183 to ptr, !dbg !101
  %cusan_isLocalShifted185 = lshr i64 %cusan_ptrInt181, 48, !dbg !101
  %cusan_isLocal186 = and i64 %cusan_isLocalShifted185, 1, !dbg !101
  %cusan_dynOff187 = mul i64 %cusan_isLocal186, 8, !dbg !101
  %cusan_dynOff188 = add i64 %cusan_dynOff187, 41, !dbg !101
  %cusan_ptrEpoch189 = lshr i64 %cusan_ptrInt181, 54, !dbg !101
  %cusan_ptrEpochCast190 = trunc i64 %cusan_ptrEpoch189 to i8, !dbg !101
  %cusan_isEpochInvalid191 = icmp ugt i8 %cusan_ptrEpochCast190, %cusan_epochRem, !dbg !101
  %cusan_isLocali1192 = trunc i64 %cusan_isLocal186 to i1, !dbg !101
  %cusan_isEpochInvalidOrPtr193 = and i1 %cusan_isEpochInvalid191, %cusan_isLocali1192, !dbg !101
  %cusan_tagPart194 = lshr i64 %cusan_ptrInt181, %cusan_dynOff188, !dbg !101
  %cusan_tag195 = and i64 %cusan_tagPart194, 63, !dbg !101
  %cusan_alignMask196 = shl i64 8, %cusan_tag195, !dbg !101
  %cusan_alignMask197 = sub i64 %cusan_alignMask196, 1, !dbg !101
  %cusan_alignMask198 = xor i64 %cusan_alignMask197, -1, !dbg !101
  %cusan_alignedPtrInt199 = and i64 %cusan_rawPtrInt183, %cusan_alignMask198, !dbg !101
  %cusan_alignedPtr200 = inttoptr i64 %cusan_alignedPtrInt199 to ptr, !dbg !101
  %cusan_exactSize201 = load i64, ptr %cusan_alignedPtr200, align 8, !dbg !101
  %cusan_bound202 = add i64 %cusan_rawPtrInt183, 4, !dbg !101
  %cusan_sizeBound203 = add i64 %cusan_alignedPtrInt199, %cusan_exactSize201, !dbg !101
  %cusan_isInvalid204 = icmp ugt i64 %cusan_bound202, %cusan_sizeBound203, !dbg !101
  %cusan_accessOff205 = sub i64 %cusan_rawPtrInt183, %cusan_alignedPtrInt199, !dbg !101
  %cusan_isInvalidLeft206 = icmp slt i64 %cusan_accessOff205, 8, !dbg !101
  %cusan_isInvalid207 = or i1 %cusan_isInvalid204, %cusan_isInvalidLeft206, !dbg !101
  %cusan_isInvalidFinal208 = or i1 %cusan_isInvalid207, %cusan_isInvalidPtr182, !dbg !101
  %cusan_isInvalidOrEpoch209 = or i1 %cusan_isInvalidFinal208, %cusan_isEpochInvalidOrPtr193, !dbg !101
  br i1 %cusan_isInvalidOrEpoch209, label %cusan_warn210, label %mem.cont211, !dbg !101, !prof !18

mem.cont211:                                      ; preds = %cusan_warn210, %mem.cont180
  store float %50, ptr %cusan_rawPtr184, align 4, !dbg !101, !tbaa !41, !cusan_instrumented !13
  %51 = or disjoint i32 %40, 1, !dbg !102
  %52 = add nuw nsw i32 %51, %30, !dbg !96
  %53 = zext nneg i32 %52 to i64, !dbg !97
  %54 = getelementptr inbounds nuw float, ptr %3, i64 %53, !dbg !97
  %cusan_origPtrInt40 = ptrtoint ptr %3 to i64, !dbg !97
  %cusan_gepPtrInt41 = ptrtoint ptr %54 to i64, !dbg !97
  %cusan_isLocalShifted42 = lshr i64 %cusan_origPtrInt40, 48, !dbg !97
  %cusan_isLocal43 = and i64 %cusan_isLocalShifted42, 1, !dbg !97
  %cusan_dynOff44 = mul i64 %cusan_isLocal43, 8, !dbg !97
  %cusan_dynOff45 = add i64 %cusan_dynOff44, 41, !dbg !97
  %cusan_tagPart46 = lshr i64 %cusan_origPtrInt40, %cusan_dynOff45, !dbg !97
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !97
  %cusan_shiftBaseSize48 = add i64 %cusan_tag47, 3, !dbg !97
  %cusan_leastBits49 = xor i64 %cusan_origPtrInt40, %cusan_gepPtrInt41, !dbg !97
  %cusan_isInvalid50 = lshr i64 %cusan_leastBits49, %cusan_shiftBaseSize48, !dbg !97
  %cusan_isInvalidCmp51 = icmp ugt i64 %cusan_isInvalid50, 0, !dbg !97
  %cusan_isInvalidZExt52 = zext i1 %cusan_isInvalidCmp51 to i64, !dbg !97
  %cusan_isInvalidShifted53 = shl i64 %cusan_isInvalidZExt52, 63, !dbg !97
  %cusan_newGEPInt54 = or i64 %cusan_gepPtrInt41, %cusan_isInvalidShifted53, !dbg !97
  %cusan_newGEP55 = inttoptr i64 %cusan_newGEPInt54 to ptr, !dbg !97
  %cusan_ptrInt212 = ptrtoint ptr %cusan_newGEP55 to i64, !dbg !97
  %cusan_isInvalidPtr213 = icmp uge i64 %cusan_ptrInt212, -9223372036854775808, !dbg !97
  %cusan_rawPtrInt214 = and i64 %cusan_ptrInt212, -1152640029630136321, !dbg !97
  %cusan_rawPtr215 = inttoptr i64 %cusan_rawPtrInt214 to ptr, !dbg !97
  %cusan_isLocalShifted216 = lshr i64 %cusan_ptrInt212, 48, !dbg !97
  %cusan_isLocal217 = and i64 %cusan_isLocalShifted216, 1, !dbg !97
  %cusan_dynOff218 = mul i64 %cusan_isLocal217, 8, !dbg !97
  %cusan_dynOff219 = add i64 %cusan_dynOff218, 41, !dbg !97
  %cusan_ptrEpoch220 = lshr i64 %cusan_ptrInt212, 54, !dbg !97
  %cusan_ptrEpochCast221 = trunc i64 %cusan_ptrEpoch220 to i8, !dbg !97
  %cusan_isEpochInvalid222 = icmp ugt i8 %cusan_ptrEpochCast221, %cusan_epochRem, !dbg !97
  %cusan_isLocali1223 = trunc i64 %cusan_isLocal217 to i1, !dbg !97
  %cusan_isEpochInvalidOrPtr224 = and i1 %cusan_isEpochInvalid222, %cusan_isLocali1223, !dbg !97
  %cusan_tagPart225 = lshr i64 %cusan_ptrInt212, %cusan_dynOff219, !dbg !97
  %cusan_tag226 = and i64 %cusan_tagPart225, 63, !dbg !97
  %cusan_alignMask227 = shl i64 8, %cusan_tag226, !dbg !97
  %cusan_alignMask228 = sub i64 %cusan_alignMask227, 1, !dbg !97
  %cusan_alignMask229 = xor i64 %cusan_alignMask228, -1, !dbg !97
  %cusan_alignedPtrInt230 = and i64 %cusan_rawPtrInt214, %cusan_alignMask229, !dbg !97
  %cusan_alignedPtr231 = inttoptr i64 %cusan_alignedPtrInt230 to ptr, !dbg !97
  %cusan_exactSize232 = load i64, ptr %cusan_alignedPtr231, align 8, !dbg !97
  %cusan_bound233 = add i64 %cusan_rawPtrInt214, 4, !dbg !97
  %cusan_sizeBound234 = add i64 %cusan_alignedPtrInt230, %cusan_exactSize232, !dbg !97
  %cusan_isInvalid235 = icmp ugt i64 %cusan_bound233, %cusan_sizeBound234, !dbg !97
  %cusan_accessOff236 = sub i64 %cusan_rawPtrInt214, %cusan_alignedPtrInt230, !dbg !97
  %cusan_isInvalidLeft237 = icmp slt i64 %cusan_accessOff236, 8, !dbg !97
  %cusan_isInvalid238 = or i1 %cusan_isInvalid235, %cusan_isInvalidLeft237, !dbg !97
  %cusan_isInvalidFinal239 = or i1 %cusan_isInvalid238, %cusan_isInvalidPtr213, !dbg !97
  %cusan_isInvalidOrEpoch240 = or i1 %cusan_isInvalidFinal239, %cusan_isEpochInvalidOrPtr224, !dbg !97
  br i1 %cusan_isInvalidOrEpoch240, label %cusan_warn241, label %mem.cont242, !dbg !97, !prof !18

mem.cont242:                                      ; preds = %cusan_warn241, %mem.cont211
  %55 = load float, ptr %cusan_rawPtr215, align 4, !dbg !97, !tbaa !41, !cusan_instrumented !13
  %56 = fmul contract float %1, %55, !dbg !98
  %57 = zext nneg i32 %51 to i64, !dbg !99
  %58 = getelementptr inbounds nuw float, ptr %4, i64 %57, !dbg !99
  %cusan_origPtrInt56 = ptrtoint ptr %4 to i64, !dbg !99
  %cusan_gepPtrInt57 = ptrtoint ptr %58 to i64, !dbg !99
  %cusan_isLocalShifted58 = lshr i64 %cusan_origPtrInt56, 48, !dbg !99
  %cusan_isLocal59 = and i64 %cusan_isLocalShifted58, 1, !dbg !99
  %cusan_dynOff60 = mul i64 %cusan_isLocal59, 8, !dbg !99
  %cusan_dynOff61 = add i64 %cusan_dynOff60, 41, !dbg !99
  %cusan_tagPart62 = lshr i64 %cusan_origPtrInt56, %cusan_dynOff61, !dbg !99
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !99
  %cusan_shiftBaseSize64 = add i64 %cusan_tag63, 3, !dbg !99
  %cusan_leastBits65 = xor i64 %cusan_origPtrInt56, %cusan_gepPtrInt57, !dbg !99
  %cusan_isInvalid66 = lshr i64 %cusan_leastBits65, %cusan_shiftBaseSize64, !dbg !99
  %cusan_isInvalidCmp67 = icmp ugt i64 %cusan_isInvalid66, 0, !dbg !99
  %cusan_isInvalidZExt68 = zext i1 %cusan_isInvalidCmp67 to i64, !dbg !99
  %cusan_isInvalidShifted69 = shl i64 %cusan_isInvalidZExt68, 63, !dbg !99
  %cusan_newGEPInt70 = or i64 %cusan_gepPtrInt57, %cusan_isInvalidShifted69, !dbg !99
  %cusan_newGEP71 = inttoptr i64 %cusan_newGEPInt70 to ptr, !dbg !99
  %cusan_ptrInt243 = ptrtoint ptr %cusan_newGEP71 to i64, !dbg !99
  %cusan_isInvalidPtr244 = icmp uge i64 %cusan_ptrInt243, -9223372036854775808, !dbg !99
  %cusan_rawPtrInt245 = and i64 %cusan_ptrInt243, -1152640029630136321, !dbg !99
  %cusan_rawPtr246 = inttoptr i64 %cusan_rawPtrInt245 to ptr, !dbg !99
  %cusan_isLocalShifted247 = lshr i64 %cusan_ptrInt243, 48, !dbg !99
  %cusan_isLocal248 = and i64 %cusan_isLocalShifted247, 1, !dbg !99
  %cusan_dynOff249 = mul i64 %cusan_isLocal248, 8, !dbg !99
  %cusan_dynOff250 = add i64 %cusan_dynOff249, 41, !dbg !99
  %cusan_ptrEpoch251 = lshr i64 %cusan_ptrInt243, 54, !dbg !99
  %cusan_ptrEpochCast252 = trunc i64 %cusan_ptrEpoch251 to i8, !dbg !99
  %cusan_isEpochInvalid253 = icmp ugt i8 %cusan_ptrEpochCast252, %cusan_epochRem, !dbg !99
  %cusan_isLocali1254 = trunc i64 %cusan_isLocal248 to i1, !dbg !99
  %cusan_isEpochInvalidOrPtr255 = and i1 %cusan_isEpochInvalid253, %cusan_isLocali1254, !dbg !99
  %cusan_tagPart256 = lshr i64 %cusan_ptrInt243, %cusan_dynOff250, !dbg !99
  %cusan_tag257 = and i64 %cusan_tagPart256, 63, !dbg !99
  %cusan_alignMask258 = shl i64 8, %cusan_tag257, !dbg !99
  %cusan_alignMask259 = sub i64 %cusan_alignMask258, 1, !dbg !99
  %cusan_alignMask260 = xor i64 %cusan_alignMask259, -1, !dbg !99
  %cusan_alignedPtrInt261 = and i64 %cusan_rawPtrInt245, %cusan_alignMask260, !dbg !99
  %cusan_alignedPtr262 = inttoptr i64 %cusan_alignedPtrInt261 to ptr, !dbg !99
  %cusan_exactSize263 = load i64, ptr %cusan_alignedPtr262, align 8, !dbg !99
  %cusan_bound264 = add i64 %cusan_rawPtrInt245, 4, !dbg !99
  %cusan_sizeBound265 = add i64 %cusan_alignedPtrInt261, %cusan_exactSize263, !dbg !99
  %cusan_isInvalid266 = icmp ugt i64 %cusan_bound264, %cusan_sizeBound265, !dbg !99
  %cusan_accessOff267 = sub i64 %cusan_rawPtrInt245, %cusan_alignedPtrInt261, !dbg !99
  %cusan_isInvalidLeft268 = icmp slt i64 %cusan_accessOff267, 8, !dbg !99
  %cusan_isInvalid269 = or i1 %cusan_isInvalid266, %cusan_isInvalidLeft268, !dbg !99
  %cusan_isInvalidFinal270 = or i1 %cusan_isInvalid269, %cusan_isInvalidPtr244, !dbg !99
  %cusan_isInvalidOrEpoch271 = or i1 %cusan_isInvalidFinal270, %cusan_isEpochInvalidOrPtr255, !dbg !99
  br i1 %cusan_isInvalidOrEpoch271, label %cusan_warn272, label %mem.cont273, !dbg !99, !prof !18

mem.cont273:                                      ; preds = %cusan_warn272, %mem.cont242
  %59 = load float, ptr %cusan_rawPtr246, align 4, !dbg !99, !tbaa !41, !cusan_instrumented !13
  %60 = fmul contract float %56, %59, !dbg !100
  %61 = fadd contract float %50, %60, !dbg !101
  %cusan_ptrInt274 = ptrtoint ptr %32 to i64, !dbg !101
  %cusan_isInvalidPtr275 = icmp uge i64 %cusan_ptrInt274, -9223372036854775808, !dbg !101
  %cusan_rawPtrInt276 = and i64 %cusan_ptrInt274, -1152640029630136321, !dbg !101
  %cusan_rawPtr277 = inttoptr i64 %cusan_rawPtrInt276 to ptr, !dbg !101
  %cusan_isLocalShifted278 = lshr i64 %cusan_ptrInt274, 48, !dbg !101
  %cusan_isLocal279 = and i64 %cusan_isLocalShifted278, 1, !dbg !101
  %cusan_dynOff280 = mul i64 %cusan_isLocal279, 8, !dbg !101
  %cusan_dynOff281 = add i64 %cusan_dynOff280, 41, !dbg !101
  %cusan_ptrEpoch282 = lshr i64 %cusan_ptrInt274, 54, !dbg !101
  %cusan_ptrEpochCast283 = trunc i64 %cusan_ptrEpoch282 to i8, !dbg !101
  %cusan_isEpochInvalid284 = icmp ugt i8 %cusan_ptrEpochCast283, %cusan_epochRem, !dbg !101
  %cusan_isLocali1285 = trunc i64 %cusan_isLocal279 to i1, !dbg !101
  %cusan_isEpochInvalidOrPtr286 = and i1 %cusan_isEpochInvalid284, %cusan_isLocali1285, !dbg !101
  %cusan_tagPart287 = lshr i64 %cusan_ptrInt274, %cusan_dynOff281, !dbg !101
  %cusan_tag288 = and i64 %cusan_tagPart287, 63, !dbg !101
  %cusan_alignMask289 = shl i64 8, %cusan_tag288, !dbg !101
  %cusan_alignMask290 = sub i64 %cusan_alignMask289, 1, !dbg !101
  %cusan_alignMask291 = xor i64 %cusan_alignMask290, -1, !dbg !101
  %cusan_alignedPtrInt292 = and i64 %cusan_rawPtrInt276, %cusan_alignMask291, !dbg !101
  %cusan_alignedPtr293 = inttoptr i64 %cusan_alignedPtrInt292 to ptr, !dbg !101
  %cusan_exactSize294 = load i64, ptr %cusan_alignedPtr293, align 8, !dbg !101
  %cusan_bound295 = add i64 %cusan_rawPtrInt276, 4, !dbg !101
  %cusan_sizeBound296 = add i64 %cusan_alignedPtrInt292, %cusan_exactSize294, !dbg !101
  %cusan_isInvalid297 = icmp ugt i64 %cusan_bound295, %cusan_sizeBound296, !dbg !101
  %cusan_accessOff298 = sub i64 %cusan_rawPtrInt276, %cusan_alignedPtrInt292, !dbg !101
  %cusan_isInvalidLeft299 = icmp slt i64 %cusan_accessOff298, 8, !dbg !101
  %cusan_isInvalid300 = or i1 %cusan_isInvalid297, %cusan_isInvalidLeft299, !dbg !101
  %cusan_isInvalidFinal301 = or i1 %cusan_isInvalid300, %cusan_isInvalidPtr275, !dbg !101
  %cusan_isInvalidOrEpoch302 = or i1 %cusan_isInvalidFinal301, %cusan_isEpochInvalidOrPtr286, !dbg !101
  br i1 %cusan_isInvalidOrEpoch302, label %cusan_warn303, label %mem.cont304, !dbg !101, !prof !18

mem.cont304:                                      ; preds = %cusan_warn303, %mem.cont273
  store float %61, ptr %cusan_rawPtr277, align 4, !dbg !101, !tbaa !41, !cusan_instrumented !13
  %62 = add nuw i32 %40, 2, !dbg !102
  %63 = icmp eq i32 %62, %37, !dbg !95
  br i1 %63, label %.loopexit.loopexit, label %38, !dbg !95, !llvm.loop !103

.loopexit.loopexit:                               ; preds = %mem.cont304
  br label %.loopexit, !dbg !95

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont118
  %64 = phi float [ %33, %mem.cont118 ], [ %61, %.loopexit.loopexit ]
  %65 = phi i32 [ 0, %mem.cont118 ], [ %62, %.loopexit.loopexit ]
  %66 = icmp eq i32 %34, 0, !dbg !95
  br i1 %66, label %78, label %67, !dbg !95

67:                                               ; preds = %.loopexit
  %68 = add nuw nsw i32 %65, %30, !dbg !96
  %69 = zext nneg i32 %68 to i64, !dbg !97
  %70 = getelementptr inbounds nuw float, ptr %3, i64 %69, !dbg !97
  %cusan_origPtrInt72 = ptrtoint ptr %3 to i64, !dbg !97
  %cusan_gepPtrInt73 = ptrtoint ptr %70 to i64, !dbg !97
  %cusan_isLocalShifted74 = lshr i64 %cusan_origPtrInt72, 48, !dbg !97
  %cusan_isLocal75 = and i64 %cusan_isLocalShifted74, 1, !dbg !97
  %cusan_dynOff76 = mul i64 %cusan_isLocal75, 8, !dbg !97
  %cusan_dynOff77 = add i64 %cusan_dynOff76, 41, !dbg !97
  %cusan_tagPart78 = lshr i64 %cusan_origPtrInt72, %cusan_dynOff77, !dbg !97
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !97
  %cusan_shiftBaseSize80 = add i64 %cusan_tag79, 3, !dbg !97
  %cusan_leastBits81 = xor i64 %cusan_origPtrInt72, %cusan_gepPtrInt73, !dbg !97
  %cusan_isInvalid82 = lshr i64 %cusan_leastBits81, %cusan_shiftBaseSize80, !dbg !97
  %cusan_isInvalidCmp83 = icmp ugt i64 %cusan_isInvalid82, 0, !dbg !97
  %cusan_isInvalidZExt84 = zext i1 %cusan_isInvalidCmp83 to i64, !dbg !97
  %cusan_isInvalidShifted85 = shl i64 %cusan_isInvalidZExt84, 63, !dbg !97
  %cusan_newGEPInt86 = or i64 %cusan_gepPtrInt73, %cusan_isInvalidShifted85, !dbg !97
  %cusan_newGEP87 = inttoptr i64 %cusan_newGEPInt86 to ptr, !dbg !97
  %cusan_ptrInt305 = ptrtoint ptr %cusan_newGEP87 to i64, !dbg !97
  %cusan_isInvalidPtr306 = icmp uge i64 %cusan_ptrInt305, -9223372036854775808, !dbg !97
  %cusan_rawPtrInt307 = and i64 %cusan_ptrInt305, -1152640029630136321, !dbg !97
  %cusan_rawPtr308 = inttoptr i64 %cusan_rawPtrInt307 to ptr, !dbg !97
  %cusan_isLocalShifted309 = lshr i64 %cusan_ptrInt305, 48, !dbg !97
  %cusan_isLocal310 = and i64 %cusan_isLocalShifted309, 1, !dbg !97
  %cusan_dynOff311 = mul i64 %cusan_isLocal310, 8, !dbg !97
  %cusan_dynOff312 = add i64 %cusan_dynOff311, 41, !dbg !97
  %cusan_ptrEpoch313 = lshr i64 %cusan_ptrInt305, 54, !dbg !97
  %cusan_ptrEpochCast314 = trunc i64 %cusan_ptrEpoch313 to i8, !dbg !97
  %cusan_isEpochInvalid315 = icmp ugt i8 %cusan_ptrEpochCast314, %cusan_epochRem, !dbg !97
  %cusan_isLocali1316 = trunc i64 %cusan_isLocal310 to i1, !dbg !97
  %cusan_isEpochInvalidOrPtr317 = and i1 %cusan_isEpochInvalid315, %cusan_isLocali1316, !dbg !97
  %cusan_tagPart318 = lshr i64 %cusan_ptrInt305, %cusan_dynOff312, !dbg !97
  %cusan_tag319 = and i64 %cusan_tagPart318, 63, !dbg !97
  %cusan_alignMask320 = shl i64 8, %cusan_tag319, !dbg !97
  %cusan_alignMask321 = sub i64 %cusan_alignMask320, 1, !dbg !97
  %cusan_alignMask322 = xor i64 %cusan_alignMask321, -1, !dbg !97
  %cusan_alignedPtrInt323 = and i64 %cusan_rawPtrInt307, %cusan_alignMask322, !dbg !97
  %cusan_alignedPtr324 = inttoptr i64 %cusan_alignedPtrInt323 to ptr, !dbg !97
  %cusan_exactSize325 = load i64, ptr %cusan_alignedPtr324, align 8, !dbg !97
  %cusan_bound326 = add i64 %cusan_rawPtrInt307, 4, !dbg !97
  %cusan_sizeBound327 = add i64 %cusan_alignedPtrInt323, %cusan_exactSize325, !dbg !97
  %cusan_isInvalid328 = icmp ugt i64 %cusan_bound326, %cusan_sizeBound327, !dbg !97
  %cusan_accessOff329 = sub i64 %cusan_rawPtrInt307, %cusan_alignedPtrInt323, !dbg !97
  %cusan_isInvalidLeft330 = icmp slt i64 %cusan_accessOff329, 8, !dbg !97
  %cusan_isInvalid331 = or i1 %cusan_isInvalid328, %cusan_isInvalidLeft330, !dbg !97
  %cusan_isInvalidFinal332 = or i1 %cusan_isInvalid331, %cusan_isInvalidPtr306, !dbg !97
  %cusan_isInvalidOrEpoch333 = or i1 %cusan_isInvalidFinal332, %cusan_isEpochInvalidOrPtr317, !dbg !97
  br i1 %cusan_isInvalidOrEpoch333, label %cusan_warn334, label %mem.cont335, !dbg !97, !prof !18

mem.cont335:                                      ; preds = %cusan_warn334, %67
  %71 = load float, ptr %cusan_rawPtr308, align 4, !dbg !97, !tbaa !41, !cusan_instrumented !13
  %72 = fmul contract float %1, %71, !dbg !98
  %73 = zext nneg i32 %65 to i64, !dbg !99
  %74 = getelementptr inbounds nuw float, ptr %4, i64 %73, !dbg !99
  %cusan_origPtrInt88 = ptrtoint ptr %4 to i64, !dbg !99
  %cusan_gepPtrInt89 = ptrtoint ptr %74 to i64, !dbg !99
  %cusan_isLocalShifted90 = lshr i64 %cusan_origPtrInt88, 48, !dbg !99
  %cusan_isLocal91 = and i64 %cusan_isLocalShifted90, 1, !dbg !99
  %cusan_dynOff92 = mul i64 %cusan_isLocal91, 8, !dbg !99
  %cusan_dynOff93 = add i64 %cusan_dynOff92, 41, !dbg !99
  %cusan_tagPart94 = lshr i64 %cusan_origPtrInt88, %cusan_dynOff93, !dbg !99
  %cusan_tag95 = and i64 %cusan_tagPart94, 63, !dbg !99
  %cusan_shiftBaseSize96 = add i64 %cusan_tag95, 3, !dbg !99
  %cusan_leastBits97 = xor i64 %cusan_origPtrInt88, %cusan_gepPtrInt89, !dbg !99
  %cusan_isInvalid98 = lshr i64 %cusan_leastBits97, %cusan_shiftBaseSize96, !dbg !99
  %cusan_isInvalidCmp99 = icmp ugt i64 %cusan_isInvalid98, 0, !dbg !99
  %cusan_isInvalidZExt100 = zext i1 %cusan_isInvalidCmp99 to i64, !dbg !99
  %cusan_isInvalidShifted101 = shl i64 %cusan_isInvalidZExt100, 63, !dbg !99
  %cusan_newGEPInt102 = or i64 %cusan_gepPtrInt89, %cusan_isInvalidShifted101, !dbg !99
  %cusan_newGEP103 = inttoptr i64 %cusan_newGEPInt102 to ptr, !dbg !99
  %cusan_ptrInt336 = ptrtoint ptr %cusan_newGEP103 to i64, !dbg !99
  %cusan_isInvalidPtr337 = icmp uge i64 %cusan_ptrInt336, -9223372036854775808, !dbg !99
  %cusan_rawPtrInt338 = and i64 %cusan_ptrInt336, -1152640029630136321, !dbg !99
  %cusan_rawPtr339 = inttoptr i64 %cusan_rawPtrInt338 to ptr, !dbg !99
  %cusan_isLocalShifted340 = lshr i64 %cusan_ptrInt336, 48, !dbg !99
  %cusan_isLocal341 = and i64 %cusan_isLocalShifted340, 1, !dbg !99
  %cusan_dynOff342 = mul i64 %cusan_isLocal341, 8, !dbg !99
  %cusan_dynOff343 = add i64 %cusan_dynOff342, 41, !dbg !99
  %cusan_ptrEpoch344 = lshr i64 %cusan_ptrInt336, 54, !dbg !99
  %cusan_ptrEpochCast345 = trunc i64 %cusan_ptrEpoch344 to i8, !dbg !99
  %cusan_isEpochInvalid346 = icmp ugt i8 %cusan_ptrEpochCast345, %cusan_epochRem, !dbg !99
  %cusan_isLocali1347 = trunc i64 %cusan_isLocal341 to i1, !dbg !99
  %cusan_isEpochInvalidOrPtr348 = and i1 %cusan_isEpochInvalid346, %cusan_isLocali1347, !dbg !99
  %cusan_tagPart349 = lshr i64 %cusan_ptrInt336, %cusan_dynOff343, !dbg !99
  %cusan_tag350 = and i64 %cusan_tagPart349, 63, !dbg !99
  %cusan_alignMask351 = shl i64 8, %cusan_tag350, !dbg !99
  %cusan_alignMask352 = sub i64 %cusan_alignMask351, 1, !dbg !99
  %cusan_alignMask353 = xor i64 %cusan_alignMask352, -1, !dbg !99
  %cusan_alignedPtrInt354 = and i64 %cusan_rawPtrInt338, %cusan_alignMask353, !dbg !99
  %cusan_alignedPtr355 = inttoptr i64 %cusan_alignedPtrInt354 to ptr, !dbg !99
  %cusan_exactSize356 = load i64, ptr %cusan_alignedPtr355, align 8, !dbg !99
  %cusan_bound357 = add i64 %cusan_rawPtrInt338, 4, !dbg !99
  %cusan_sizeBound358 = add i64 %cusan_alignedPtrInt354, %cusan_exactSize356, !dbg !99
  %cusan_isInvalid359 = icmp ugt i64 %cusan_bound357, %cusan_sizeBound358, !dbg !99
  %cusan_accessOff360 = sub i64 %cusan_rawPtrInt338, %cusan_alignedPtrInt354, !dbg !99
  %cusan_isInvalidLeft361 = icmp slt i64 %cusan_accessOff360, 8, !dbg !99
  %cusan_isInvalid362 = or i1 %cusan_isInvalid359, %cusan_isInvalidLeft361, !dbg !99
  %cusan_isInvalidFinal363 = or i1 %cusan_isInvalid362, %cusan_isInvalidPtr337, !dbg !99
  %cusan_isInvalidOrEpoch364 = or i1 %cusan_isInvalidFinal363, %cusan_isEpochInvalidOrPtr348, !dbg !99
  br i1 %cusan_isInvalidOrEpoch364, label %cusan_warn365, label %mem.cont366, !dbg !99, !prof !18

mem.cont366:                                      ; preds = %cusan_warn365, %mem.cont335
  %75 = load float, ptr %cusan_rawPtr339, align 4, !dbg !99, !tbaa !41, !cusan_instrumented !13
  %76 = fmul contract float %72, %75, !dbg !100
  %77 = fadd contract float %64, %76, !dbg !101
  %cusan_ptrInt367 = ptrtoint ptr %cusan_newGEP to i64, !dbg !101
  %cusan_isInvalidPtr368 = icmp uge i64 %cusan_ptrInt367, -9223372036854775808, !dbg !101
  %cusan_rawPtrInt369 = and i64 %cusan_ptrInt367, -1152640029630136321, !dbg !101
  %cusan_rawPtr370 = inttoptr i64 %cusan_rawPtrInt369 to ptr, !dbg !101
  %cusan_isLocalShifted371 = lshr i64 %cusan_ptrInt367, 48, !dbg !101
  %cusan_isLocal372 = and i64 %cusan_isLocalShifted371, 1, !dbg !101
  %cusan_dynOff373 = mul i64 %cusan_isLocal372, 8, !dbg !101
  %cusan_dynOff374 = add i64 %cusan_dynOff373, 41, !dbg !101
  %cusan_ptrEpoch375 = lshr i64 %cusan_ptrInt367, 54, !dbg !101
  %cusan_ptrEpochCast376 = trunc i64 %cusan_ptrEpoch375 to i8, !dbg !101
  %cusan_isEpochInvalid377 = icmp ugt i8 %cusan_ptrEpochCast376, %cusan_epochRem, !dbg !101
  %cusan_isLocali1378 = trunc i64 %cusan_isLocal372 to i1, !dbg !101
  %cusan_isEpochInvalidOrPtr379 = and i1 %cusan_isEpochInvalid377, %cusan_isLocali1378, !dbg !101
  %cusan_tagPart380 = lshr i64 %cusan_ptrInt367, %cusan_dynOff374, !dbg !101
  %cusan_tag381 = and i64 %cusan_tagPart380, 63, !dbg !101
  %cusan_alignMask382 = shl i64 8, %cusan_tag381, !dbg !101
  %cusan_alignMask383 = sub i64 %cusan_alignMask382, 1, !dbg !101
  %cusan_alignMask384 = xor i64 %cusan_alignMask383, -1, !dbg !101
  %cusan_alignedPtrInt385 = and i64 %cusan_rawPtrInt369, %cusan_alignMask384, !dbg !101
  %cusan_alignedPtr386 = inttoptr i64 %cusan_alignedPtrInt385 to ptr, !dbg !101
  %cusan_exactSize387 = load i64, ptr %cusan_alignedPtr386, align 8, !dbg !101
  %cusan_bound388 = add i64 %cusan_rawPtrInt369, 4, !dbg !101
  %cusan_sizeBound389 = add i64 %cusan_alignedPtrInt385, %cusan_exactSize387, !dbg !101
  %cusan_isInvalid390 = icmp ugt i64 %cusan_bound388, %cusan_sizeBound389, !dbg !101
  %cusan_accessOff391 = sub i64 %cusan_rawPtrInt369, %cusan_alignedPtrInt385, !dbg !101
  %cusan_isInvalidLeft392 = icmp slt i64 %cusan_accessOff391, 8, !dbg !101
  %cusan_isInvalid393 = or i1 %cusan_isInvalid390, %cusan_isInvalidLeft392, !dbg !101
  %cusan_isInvalidFinal394 = or i1 %cusan_isInvalid393, %cusan_isInvalidPtr368, !dbg !101
  %cusan_isInvalidOrEpoch395 = or i1 %cusan_isInvalidFinal394, %cusan_isEpochInvalidOrPtr379, !dbg !101
  br i1 %cusan_isInvalidOrEpoch395, label %cusan_warn396, label %mem.cont397, !dbg !101, !prof !18

mem.cont397:                                      ; preds = %cusan_warn396, %mem.cont366
  store float %77, ptr %cusan_rawPtr370, align 4, !dbg !101, !tbaa !41, !cusan_instrumented !13
  br label %78, !dbg !105

78:                                               ; preds = %mem.cont397, %.loopexit, %mem.cont
  ret void, !dbg !105

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont, !dbg !85

cusan_warn117:                                    ; preds = %29
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont118

cusan_warn148:                                    ; preds = %38
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !97, !cusan_instrumented !13
  br label %mem.cont149, !dbg !97

cusan_warn179:                                    ; preds = %mem.cont149
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !99, !cusan_instrumented !13
  br label %mem.cont180, !dbg !99

cusan_warn210:                                    ; preds = %mem.cont180
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !101, !cusan_instrumented !13
  br label %mem.cont211, !dbg !101

cusan_warn241:                                    ; preds = %mem.cont211
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !97, !cusan_instrumented !13
  br label %mem.cont242, !dbg !97

cusan_warn272:                                    ; preds = %mem.cont242
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !99, !cusan_instrumented !13
  br label %mem.cont273, !dbg !99

cusan_warn303:                                    ; preds = %mem.cont273
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !101, !cusan_instrumented !13
  br label %mem.cont304, !dbg !101

cusan_warn334:                                    ; preds = %67
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !97, !cusan_instrumented !13
  br label %mem.cont335, !dbg !97

cusan_warn365:                                    ; preds = %mem.cont335
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !99, !cusan_instrumented !13
  br label %mem.cont366, !dbg !99

cusan_warn396:                                    ; preds = %mem.cont366
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !101, !cusan_instrumented !13
  br label %mem.cont397, !dbg !101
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

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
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
!7 = !DIFile(filename: "gemver.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/GEMVER")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "gemver_kernel1", scope: !7, file: !7, line: 113, type: !12, scopeLine: 115, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 116, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 116, column: 24, scope: !11)
!22 = !DILocation(line: 116, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 116, column: 37, scope: !11)
!26 = !DILocation(line: 116, column: 35, scope: !11)
!27 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 117, column: 11, scope: !11)
!30 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 117, column: 24, scope: !11)
!33 = !DILocation(line: 117, column: 22, scope: !11)
!34 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 117, column: 37, scope: !11)
!37 = !DILocation(line: 117, column: 35, scope: !11)
!38 = !DILocation(line: 119, column: 10, scope: !11)
!39 = !DILocation(line: 119, column: 19, scope: !11)
!40 = !DILocation(line: 120, column: 21, scope: !11)
!41 = !{!42, !42, i64 0}
!42 = !{!"float", !43, i64 0}
!43 = !{!"omnipotent char", !44, i64 0}
!44 = !{!"Simple C++ TBAA"}
!45 = !DILocation(line: 120, column: 29, scope: !11)
!46 = !DILocation(line: 120, column: 27, scope: !11)
!47 = !DILocation(line: 120, column: 37, scope: !11)
!48 = !DILocation(line: 120, column: 45, scope: !11)
!49 = !DILocation(line: 120, column: 43, scope: !11)
!50 = !DILocation(line: 120, column: 35, scope: !11)
!51 = !DILocation(line: 120, column: 9, scope: !11)
!52 = !DILocation(line: 120, column: 13, scope: !11)
!53 = !DILocation(line: 120, column: 5, scope: !11)
!54 = !DILocation(line: 120, column: 18, scope: !11)
!55 = !DILocation(line: 121, column: 3, scope: !11)
!56 = !DILocation(line: 122, column: 1, scope: !11)
!57 = distinct !DISubprogram(name: "gemver_kernel2", scope: !7, file: !7, line: 124, type: !12, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!58 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !59)
!59 = distinct !DILocation(line: 127, column: 11, scope: !57)
!60 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !61)
!61 = distinct !DILocation(line: 127, column: 24, scope: !57)
!62 = !DILocation(line: 127, column: 22, scope: !57)
!63 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !64)
!64 = distinct !DILocation(line: 127, column: 37, scope: !57)
!65 = !DILocation(line: 127, column: 35, scope: !57)
!66 = !DILocation(line: 129, column: 9, scope: !57)
!67 = !DILocation(line: 131, column: 19, scope: !57)
!68 = !DILocation(line: 131, column: 5, scope: !57)
!69 = !DILocation(line: 132, column: 26, scope: !57)
!70 = !DILocation(line: 132, column: 30, scope: !57)
!71 = !DILocation(line: 132, column: 22, scope: !57)
!72 = !DILocation(line: 132, column: 20, scope: !57)
!73 = !DILocation(line: 132, column: 37, scope: !57)
!74 = !DILocation(line: 132, column: 35, scope: !57)
!75 = !DILocation(line: 132, column: 12, scope: !57)
!76 = !DILocation(line: 131, column: 29, scope: !57)
!77 = distinct !{!77, !68, !78, !79}
!78 = !DILocation(line: 133, column: 5, scope: !57)
!79 = !{!"llvm.loop.mustprogress"}
!80 = !DILocation(line: 134, column: 13, scope: !57)
!81 = !DILocation(line: 134, column: 10, scope: !57)
!82 = !DILocation(line: 135, column: 3, scope: !57)
!83 = !DILocation(line: 136, column: 1, scope: !57)
!84 = distinct !DISubprogram(name: "gemver_kernel3", scope: !7, file: !7, line: 138, type: !12, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!85 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !86)
!86 = distinct !DILocation(line: 140, column: 11, scope: !84)
!87 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !88)
!88 = distinct !DILocation(line: 140, column: 24, scope: !84)
!89 = !DILocation(line: 140, column: 22, scope: !84)
!90 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !91)
!91 = distinct !DILocation(line: 140, column: 37, scope: !84)
!92 = !DILocation(line: 140, column: 35, scope: !84)
!93 = !DILocation(line: 142, column: 10, scope: !84)
!94 = !DILocation(line: 142, column: 16, scope: !84)
!95 = !DILocation(line: 144, column: 5, scope: !84)
!96 = !DILocation(line: 145, column: 31, scope: !84)
!97 = !DILocation(line: 145, column: 23, scope: !84)
!98 = !DILocation(line: 145, column: 21, scope: !84)
!99 = !DILocation(line: 145, column: 38, scope: !84)
!100 = !DILocation(line: 145, column: 36, scope: !84)
!101 = !DILocation(line: 145, column: 12, scope: !84)
!102 = !DILocation(line: 144, column: 29, scope: !84)
!103 = distinct !{!103, !95, !104, !79}
!104 = !DILocation(line: 146, column: 5, scope: !84)
!105 = !DILocation(line: 148, column: 1, scope: !84)
