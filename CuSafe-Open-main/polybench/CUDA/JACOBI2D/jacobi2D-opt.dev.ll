; ModuleID = 'jacobi2D.dev.ll'
source_filename = "jacobi2D.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21runJacobiCUDA_kernel1iPfS_(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid83 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid83, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !14
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !19
  %18 = mul nuw nsw i32 %16, %17, !dbg !22
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !23
  %20 = add nuw nsw i32 %18, %19, !dbg !26
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !27
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !30
  %23 = mul i32 %21, %22, !dbg !33
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !34
  %25 = add i32 %23, %24, !dbg !37
  %26 = icmp eq i32 %20, 0, !dbg !38
  br i1 %26, label %66, label %27, !dbg !39

27:                                               ; preds = %mem.cont
  %28 = add nsw i32 %0, -1, !dbg !40
  %29 = icmp slt i32 %20, %28, !dbg !41
  %30 = icmp sgt i32 %25, 0
  %31 = and i1 %30, %29, !dbg !42
  %32 = icmp slt i32 %25, %28
  %33 = and i1 %32, %31, !dbg !42
  br i1 %33, label %34, label %66, !dbg !42

34:                                               ; preds = %27
  %35 = mul nuw nsw i32 %20, 10000, !dbg !43
  %36 = add nuw nsw i32 %35, %25, !dbg !44
  %37 = zext nneg i32 %36 to i64, !dbg !45
  %38 = getelementptr inbounds nuw float, ptr %1, i64 %37, !dbg !45
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !45
  %cusan_gepPtrInt = ptrtoint ptr %38 to i64, !dbg !45
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !45
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !45
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !45
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !45
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !45
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !45
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !45
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !45
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !45
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !45
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !45
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !45
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !45
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !45
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !45
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !45
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !45
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !45
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt, 48, !dbg !45
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !45
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !45
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !45
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !45
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !45
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !45
  %cusan_isLocali1 = trunc i64 %cusan_isLocal85 to i1, !dbg !45
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !45
  %cusan_tagPart88 = lshr i64 %cusan_ptrInt, %cusan_dynOff87, !dbg !45
  %cusan_tag89 = and i64 %cusan_tagPart88, 63, !dbg !45
  %cusan_alignMask = shl i64 8, %cusan_tag89, !dbg !45
  %cusan_alignMask90 = sub i64 %cusan_alignMask, 1, !dbg !45
  %cusan_alignMask91 = xor i64 %cusan_alignMask90, -1, !dbg !45
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask91, !dbg !45
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !45
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !45
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !45
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !45
  %cusan_isInvalid92 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !45
  %cusan_accessOff93 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !45
  %cusan_isInvalidLeft94 = icmp slt i64 %cusan_accessOff93, 8, !dbg !45
  %cusan_isInvalid95 = or i1 %cusan_isInvalid92, %cusan_isInvalidLeft94, !dbg !45
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid95, %cusan_isInvalidPtr, !dbg !45
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !45
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn96, label %mem.cont97, !dbg !45, !prof !18

mem.cont97:                                       ; preds = %cusan_warn96, %34
  %39 = load float, ptr %cusan_rawPtr, align 4, !dbg !45, !tbaa !46, !cusan_instrumented !13
  %40 = add nsw i32 %25, -1, !dbg !50
  %41 = add nuw nsw i32 %40, %35, !dbg !51
  %42 = zext nneg i32 %41 to i64, !dbg !52
  %43 = getelementptr inbounds nuw float, ptr %1, i64 %42, !dbg !52
  %cusan_origPtrInt3 = ptrtoint ptr %1 to i64, !dbg !52
  %cusan_gepPtrInt4 = ptrtoint ptr %43 to i64, !dbg !52
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !52
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !52
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !52
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !52
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !52
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !52
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !52
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !52
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !52
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !52
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !52
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !52
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !52
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !52
  %cusan_ptrInt98 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !52
  %cusan_isInvalidPtr99 = icmp uge i64 %cusan_ptrInt98, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt100 = and i64 %cusan_ptrInt98, -1152640029630136321, !dbg !52
  %cusan_rawPtr101 = inttoptr i64 %cusan_rawPtrInt100 to ptr, !dbg !52
  %cusan_isLocalShifted102 = lshr i64 %cusan_ptrInt98, 48, !dbg !52
  %cusan_isLocal103 = and i64 %cusan_isLocalShifted102, 1, !dbg !52
  %cusan_dynOff104 = mul i64 %cusan_isLocal103, 8, !dbg !52
  %cusan_dynOff105 = add i64 %cusan_dynOff104, 41, !dbg !52
  %cusan_ptrEpoch106 = lshr i64 %cusan_ptrInt98, 54, !dbg !52
  %cusan_ptrEpochCast107 = trunc i64 %cusan_ptrEpoch106 to i8, !dbg !52
  %cusan_isEpochInvalid108 = icmp ugt i8 %cusan_ptrEpochCast107, %cusan_epochRem, !dbg !52
  %cusan_isLocali1109 = trunc i64 %cusan_isLocal103 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr110 = and i1 %cusan_isEpochInvalid108, %cusan_isLocali1109, !dbg !52
  %cusan_tagPart111 = lshr i64 %cusan_ptrInt98, %cusan_dynOff105, !dbg !52
  %cusan_tag112 = and i64 %cusan_tagPart111, 63, !dbg !52
  %cusan_alignMask113 = shl i64 8, %cusan_tag112, !dbg !52
  %cusan_alignMask114 = sub i64 %cusan_alignMask113, 1, !dbg !52
  %cusan_alignMask115 = xor i64 %cusan_alignMask114, -1, !dbg !52
  %cusan_alignedPtrInt116 = and i64 %cusan_rawPtrInt100, %cusan_alignMask115, !dbg !52
  %cusan_alignedPtr117 = inttoptr i64 %cusan_alignedPtrInt116 to ptr, !dbg !52
  %cusan_exactSize118 = load i64, ptr %cusan_alignedPtr117, align 8, !dbg !52
  %cusan_bound119 = add i64 %cusan_rawPtrInt100, 4, !dbg !52
  %cusan_sizeBound120 = add i64 %cusan_alignedPtrInt116, %cusan_exactSize118, !dbg !52
  %cusan_isInvalid121 = icmp ugt i64 %cusan_bound119, %cusan_sizeBound120, !dbg !52
  %cusan_accessOff122 = sub i64 %cusan_rawPtrInt100, %cusan_alignedPtrInt116, !dbg !52
  %cusan_isInvalidLeft123 = icmp slt i64 %cusan_accessOff122, 8, !dbg !52
  %cusan_isInvalid124 = or i1 %cusan_isInvalid121, %cusan_isInvalidLeft123, !dbg !52
  %cusan_isInvalidFinal125 = or i1 %cusan_isInvalid124, %cusan_isInvalidPtr99, !dbg !52
  %cusan_isInvalidOrEpoch126 = or i1 %cusan_isInvalidFinal125, %cusan_isEpochInvalidOrPtr110, !dbg !52
  br i1 %cusan_isInvalidOrEpoch126, label %cusan_warn127, label %mem.cont128, !dbg !52, !prof !18

mem.cont128:                                      ; preds = %cusan_warn127, %mem.cont97
  %44 = load float, ptr %cusan_rawPtr101, align 4, !dbg !52, !tbaa !46, !cusan_instrumented !13
  %45 = fadd contract float %39, %44, !dbg !53
  %46 = add nuw nsw i32 %25, 1, !dbg !54
  %47 = add nuw nsw i32 %46, %35, !dbg !55
  %48 = zext nneg i32 %47 to i64, !dbg !56
  %49 = getelementptr inbounds nuw float, ptr %1, i64 %48, !dbg !56
  %cusan_origPtrInt19 = ptrtoint ptr %1 to i64, !dbg !56
  %cusan_gepPtrInt20 = ptrtoint ptr %49 to i64, !dbg !56
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !56
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !56
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !56
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !56
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !56
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !56
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !56
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !56
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !56
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !56
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !56
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !56
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !56
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !56
  %cusan_ptrInt129 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !56
  %cusan_isInvalidPtr130 = icmp uge i64 %cusan_ptrInt129, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt131 = and i64 %cusan_ptrInt129, -1152640029630136321, !dbg !56
  %cusan_rawPtr132 = inttoptr i64 %cusan_rawPtrInt131 to ptr, !dbg !56
  %cusan_isLocalShifted133 = lshr i64 %cusan_ptrInt129, 48, !dbg !56
  %cusan_isLocal134 = and i64 %cusan_isLocalShifted133, 1, !dbg !56
  %cusan_dynOff135 = mul i64 %cusan_isLocal134, 8, !dbg !56
  %cusan_dynOff136 = add i64 %cusan_dynOff135, 41, !dbg !56
  %cusan_ptrEpoch137 = lshr i64 %cusan_ptrInt129, 54, !dbg !56
  %cusan_ptrEpochCast138 = trunc i64 %cusan_ptrEpoch137 to i8, !dbg !56
  %cusan_isEpochInvalid139 = icmp ugt i8 %cusan_ptrEpochCast138, %cusan_epochRem, !dbg !56
  %cusan_isLocali1140 = trunc i64 %cusan_isLocal134 to i1, !dbg !56
  %cusan_isEpochInvalidOrPtr141 = and i1 %cusan_isEpochInvalid139, %cusan_isLocali1140, !dbg !56
  %cusan_tagPart142 = lshr i64 %cusan_ptrInt129, %cusan_dynOff136, !dbg !56
  %cusan_tag143 = and i64 %cusan_tagPart142, 63, !dbg !56
  %cusan_alignMask144 = shl i64 8, %cusan_tag143, !dbg !56
  %cusan_alignMask145 = sub i64 %cusan_alignMask144, 1, !dbg !56
  %cusan_alignMask146 = xor i64 %cusan_alignMask145, -1, !dbg !56
  %cusan_alignedPtrInt147 = and i64 %cusan_rawPtrInt131, %cusan_alignMask146, !dbg !56
  %cusan_alignedPtr148 = inttoptr i64 %cusan_alignedPtrInt147 to ptr, !dbg !56
  %cusan_exactSize149 = load i64, ptr %cusan_alignedPtr148, align 8, !dbg !56
  %cusan_bound150 = add i64 %cusan_rawPtrInt131, 4, !dbg !56
  %cusan_sizeBound151 = add i64 %cusan_alignedPtrInt147, %cusan_exactSize149, !dbg !56
  %cusan_isInvalid152 = icmp ugt i64 %cusan_bound150, %cusan_sizeBound151, !dbg !56
  %cusan_accessOff153 = sub i64 %cusan_rawPtrInt131, %cusan_alignedPtrInt147, !dbg !56
  %cusan_isInvalidLeft154 = icmp slt i64 %cusan_accessOff153, 8, !dbg !56
  %cusan_isInvalid155 = or i1 %cusan_isInvalid152, %cusan_isInvalidLeft154, !dbg !56
  %cusan_isInvalidFinal156 = or i1 %cusan_isInvalid155, %cusan_isInvalidPtr130, !dbg !56
  %cusan_isInvalidOrEpoch157 = or i1 %cusan_isInvalidFinal156, %cusan_isEpochInvalidOrPtr141, !dbg !56
  br i1 %cusan_isInvalidOrEpoch157, label %cusan_warn158, label %mem.cont159, !dbg !56, !prof !18

mem.cont159:                                      ; preds = %cusan_warn158, %mem.cont128
  %50 = load float, ptr %cusan_rawPtr132, align 4, !dbg !56, !tbaa !46, !cusan_instrumented !13
  %51 = fadd contract float %45, %50, !dbg !57
  %52 = add nuw i32 %25, 10000, !dbg !58
  %53 = add nuw i32 %52, %35, !dbg !59
  %54 = zext nneg i32 %53 to i64, !dbg !60
  %55 = getelementptr inbounds nuw float, ptr %1, i64 %54, !dbg !60
  %cusan_origPtrInt35 = ptrtoint ptr %1 to i64, !dbg !60
  %cusan_gepPtrInt36 = ptrtoint ptr %55 to i64, !dbg !60
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !60
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !60
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !60
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !60
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !60
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !60
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !60
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !60
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !60
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !60
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !60
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !60
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !60
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !60
  %cusan_ptrInt160 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !60
  %cusan_isInvalidPtr161 = icmp uge i64 %cusan_ptrInt160, -9223372036854775808, !dbg !60
  %cusan_rawPtrInt162 = and i64 %cusan_ptrInt160, -1152640029630136321, !dbg !60
  %cusan_rawPtr163 = inttoptr i64 %cusan_rawPtrInt162 to ptr, !dbg !60
  %cusan_isLocalShifted164 = lshr i64 %cusan_ptrInt160, 48, !dbg !60
  %cusan_isLocal165 = and i64 %cusan_isLocalShifted164, 1, !dbg !60
  %cusan_dynOff166 = mul i64 %cusan_isLocal165, 8, !dbg !60
  %cusan_dynOff167 = add i64 %cusan_dynOff166, 41, !dbg !60
  %cusan_ptrEpoch168 = lshr i64 %cusan_ptrInt160, 54, !dbg !60
  %cusan_ptrEpochCast169 = trunc i64 %cusan_ptrEpoch168 to i8, !dbg !60
  %cusan_isEpochInvalid170 = icmp ugt i8 %cusan_ptrEpochCast169, %cusan_epochRem, !dbg !60
  %cusan_isLocali1171 = trunc i64 %cusan_isLocal165 to i1, !dbg !60
  %cusan_isEpochInvalidOrPtr172 = and i1 %cusan_isEpochInvalid170, %cusan_isLocali1171, !dbg !60
  %cusan_tagPart173 = lshr i64 %cusan_ptrInt160, %cusan_dynOff167, !dbg !60
  %cusan_tag174 = and i64 %cusan_tagPart173, 63, !dbg !60
  %cusan_alignMask175 = shl i64 8, %cusan_tag174, !dbg !60
  %cusan_alignMask176 = sub i64 %cusan_alignMask175, 1, !dbg !60
  %cusan_alignMask177 = xor i64 %cusan_alignMask176, -1, !dbg !60
  %cusan_alignedPtrInt178 = and i64 %cusan_rawPtrInt162, %cusan_alignMask177, !dbg !60
  %cusan_alignedPtr179 = inttoptr i64 %cusan_alignedPtrInt178 to ptr, !dbg !60
  %cusan_exactSize180 = load i64, ptr %cusan_alignedPtr179, align 8, !dbg !60
  %cusan_bound181 = add i64 %cusan_rawPtrInt162, 4, !dbg !60
  %cusan_sizeBound182 = add i64 %cusan_alignedPtrInt178, %cusan_exactSize180, !dbg !60
  %cusan_isInvalid183 = icmp ugt i64 %cusan_bound181, %cusan_sizeBound182, !dbg !60
  %cusan_accessOff184 = sub i64 %cusan_rawPtrInt162, %cusan_alignedPtrInt178, !dbg !60
  %cusan_isInvalidLeft185 = icmp slt i64 %cusan_accessOff184, 8, !dbg !60
  %cusan_isInvalid186 = or i1 %cusan_isInvalid183, %cusan_isInvalidLeft185, !dbg !60
  %cusan_isInvalidFinal187 = or i1 %cusan_isInvalid186, %cusan_isInvalidPtr161, !dbg !60
  %cusan_isInvalidOrEpoch188 = or i1 %cusan_isInvalidFinal187, %cusan_isEpochInvalidOrPtr172, !dbg !60
  br i1 %cusan_isInvalidOrEpoch188, label %cusan_warn189, label %mem.cont190, !dbg !60, !prof !18

mem.cont190:                                      ; preds = %cusan_warn189, %mem.cont159
  %56 = load float, ptr %cusan_rawPtr163, align 4, !dbg !60, !tbaa !46, !cusan_instrumented !13
  %57 = fadd contract float %51, %56, !dbg !61
  %58 = add nsw i32 %25, -10000, !dbg !62
  %59 = add i32 %58, %35, !dbg !63
  %60 = zext nneg i32 %59 to i64, !dbg !64
  %61 = getelementptr inbounds nuw float, ptr %1, i64 %60, !dbg !64
  %cusan_origPtrInt51 = ptrtoint ptr %1 to i64, !dbg !64
  %cusan_gepPtrInt52 = ptrtoint ptr %61 to i64, !dbg !64
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !64
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !64
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !64
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !64
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !64
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !64
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !64
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !64
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !64
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !64
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !64
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !64
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !64
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !64
  %cusan_ptrInt191 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !64
  %cusan_isInvalidPtr192 = icmp uge i64 %cusan_ptrInt191, -9223372036854775808, !dbg !64
  %cusan_rawPtrInt193 = and i64 %cusan_ptrInt191, -1152640029630136321, !dbg !64
  %cusan_rawPtr194 = inttoptr i64 %cusan_rawPtrInt193 to ptr, !dbg !64
  %cusan_isLocalShifted195 = lshr i64 %cusan_ptrInt191, 48, !dbg !64
  %cusan_isLocal196 = and i64 %cusan_isLocalShifted195, 1, !dbg !64
  %cusan_dynOff197 = mul i64 %cusan_isLocal196, 8, !dbg !64
  %cusan_dynOff198 = add i64 %cusan_dynOff197, 41, !dbg !64
  %cusan_ptrEpoch199 = lshr i64 %cusan_ptrInt191, 54, !dbg !64
  %cusan_ptrEpochCast200 = trunc i64 %cusan_ptrEpoch199 to i8, !dbg !64
  %cusan_isEpochInvalid201 = icmp ugt i8 %cusan_ptrEpochCast200, %cusan_epochRem, !dbg !64
  %cusan_isLocali1202 = trunc i64 %cusan_isLocal196 to i1, !dbg !64
  %cusan_isEpochInvalidOrPtr203 = and i1 %cusan_isEpochInvalid201, %cusan_isLocali1202, !dbg !64
  %cusan_tagPart204 = lshr i64 %cusan_ptrInt191, %cusan_dynOff198, !dbg !64
  %cusan_tag205 = and i64 %cusan_tagPart204, 63, !dbg !64
  %cusan_alignMask206 = shl i64 8, %cusan_tag205, !dbg !64
  %cusan_alignMask207 = sub i64 %cusan_alignMask206, 1, !dbg !64
  %cusan_alignMask208 = xor i64 %cusan_alignMask207, -1, !dbg !64
  %cusan_alignedPtrInt209 = and i64 %cusan_rawPtrInt193, %cusan_alignMask208, !dbg !64
  %cusan_alignedPtr210 = inttoptr i64 %cusan_alignedPtrInt209 to ptr, !dbg !64
  %cusan_exactSize211 = load i64, ptr %cusan_alignedPtr210, align 8, !dbg !64
  %cusan_bound212 = add i64 %cusan_rawPtrInt193, 4, !dbg !64
  %cusan_sizeBound213 = add i64 %cusan_alignedPtrInt209, %cusan_exactSize211, !dbg !64
  %cusan_isInvalid214 = icmp ugt i64 %cusan_bound212, %cusan_sizeBound213, !dbg !64
  %cusan_accessOff215 = sub i64 %cusan_rawPtrInt193, %cusan_alignedPtrInt209, !dbg !64
  %cusan_isInvalidLeft216 = icmp slt i64 %cusan_accessOff215, 8, !dbg !64
  %cusan_isInvalid217 = or i1 %cusan_isInvalid214, %cusan_isInvalidLeft216, !dbg !64
  %cusan_isInvalidFinal218 = or i1 %cusan_isInvalid217, %cusan_isInvalidPtr192, !dbg !64
  %cusan_isInvalidOrEpoch219 = or i1 %cusan_isInvalidFinal218, %cusan_isEpochInvalidOrPtr203, !dbg !64
  br i1 %cusan_isInvalidOrEpoch219, label %cusan_warn220, label %mem.cont221, !dbg !64, !prof !18

mem.cont221:                                      ; preds = %cusan_warn220, %mem.cont190
  %62 = load float, ptr %cusan_rawPtr194, align 4, !dbg !64, !tbaa !46, !cusan_instrumented !13
  %63 = fadd contract float %57, %62, !dbg !65
  %64 = fmul contract float %63, 0x3FC99999A0000000, !dbg !66
  %65 = getelementptr inbounds nuw float, ptr %2, i64 %37, !dbg !67
  %cusan_origPtrInt67 = ptrtoint ptr %2 to i64, !dbg !68
  %cusan_gepPtrInt68 = ptrtoint ptr %65 to i64, !dbg !68
  %cusan_isLocalShifted69 = lshr i64 %cusan_origPtrInt67, 48, !dbg !68
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !68
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !68
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !68
  %cusan_tagPart73 = lshr i64 %cusan_origPtrInt67, %cusan_dynOff72, !dbg !68
  %cusan_tag74 = and i64 %cusan_tagPart73, 63, !dbg !68
  %cusan_shiftBaseSize75 = add i64 %cusan_tag74, 3, !dbg !68
  %cusan_leastBits76 = xor i64 %cusan_origPtrInt67, %cusan_gepPtrInt68, !dbg !68
  %cusan_isInvalid77 = lshr i64 %cusan_leastBits76, %cusan_shiftBaseSize75, !dbg !68
  %cusan_isInvalidCmp78 = icmp ugt i64 %cusan_isInvalid77, 0, !dbg !68
  %cusan_isInvalidZExt79 = zext i1 %cusan_isInvalidCmp78 to i64, !dbg !68
  %cusan_isInvalidShifted80 = shl i64 %cusan_isInvalidZExt79, 63, !dbg !68
  %cusan_newGEPInt81 = or i64 %cusan_gepPtrInt68, %cusan_isInvalidShifted80, !dbg !68
  %cusan_newGEP82 = inttoptr i64 %cusan_newGEPInt81 to ptr, !dbg !68
  %cusan_ptrInt222 = ptrtoint ptr %cusan_newGEP82 to i64, !dbg !68
  %cusan_isInvalidPtr223 = icmp uge i64 %cusan_ptrInt222, -9223372036854775808, !dbg !68
  %cusan_rawPtrInt224 = and i64 %cusan_ptrInt222, -1152640029630136321, !dbg !68
  %cusan_rawPtr225 = inttoptr i64 %cusan_rawPtrInt224 to ptr, !dbg !68
  %cusan_isLocalShifted226 = lshr i64 %cusan_ptrInt222, 48, !dbg !68
  %cusan_isLocal227 = and i64 %cusan_isLocalShifted226, 1, !dbg !68
  %cusan_dynOff228 = mul i64 %cusan_isLocal227, 8, !dbg !68
  %cusan_dynOff229 = add i64 %cusan_dynOff228, 41, !dbg !68
  %cusan_ptrEpoch230 = lshr i64 %cusan_ptrInt222, 54, !dbg !68
  %cusan_ptrEpochCast231 = trunc i64 %cusan_ptrEpoch230 to i8, !dbg !68
  %cusan_isEpochInvalid232 = icmp ugt i8 %cusan_ptrEpochCast231, %cusan_epochRem, !dbg !68
  %cusan_isLocali1233 = trunc i64 %cusan_isLocal227 to i1, !dbg !68
  %cusan_isEpochInvalidOrPtr234 = and i1 %cusan_isEpochInvalid232, %cusan_isLocali1233, !dbg !68
  %cusan_tagPart235 = lshr i64 %cusan_ptrInt222, %cusan_dynOff229, !dbg !68
  %cusan_tag236 = and i64 %cusan_tagPart235, 63, !dbg !68
  %cusan_alignMask237 = shl i64 8, %cusan_tag236, !dbg !68
  %cusan_alignMask238 = sub i64 %cusan_alignMask237, 1, !dbg !68
  %cusan_alignMask239 = xor i64 %cusan_alignMask238, -1, !dbg !68
  %cusan_alignedPtrInt240 = and i64 %cusan_rawPtrInt224, %cusan_alignMask239, !dbg !68
  %cusan_alignedPtr241 = inttoptr i64 %cusan_alignedPtrInt240 to ptr, !dbg !68
  %cusan_exactSize242 = load i64, ptr %cusan_alignedPtr241, align 8, !dbg !68
  %cusan_bound243 = add i64 %cusan_rawPtrInt224, 4, !dbg !68
  %cusan_sizeBound244 = add i64 %cusan_alignedPtrInt240, %cusan_exactSize242, !dbg !68
  %cusan_isInvalid245 = icmp ugt i64 %cusan_bound243, %cusan_sizeBound244, !dbg !68
  %cusan_accessOff246 = sub i64 %cusan_rawPtrInt224, %cusan_alignedPtrInt240, !dbg !68
  %cusan_isInvalidLeft247 = icmp slt i64 %cusan_accessOff246, 8, !dbg !68
  %cusan_isInvalid248 = or i1 %cusan_isInvalid245, %cusan_isInvalidLeft247, !dbg !68
  %cusan_isInvalidFinal249 = or i1 %cusan_isInvalid248, %cusan_isInvalidPtr223, !dbg !68
  %cusan_isInvalidOrEpoch250 = or i1 %cusan_isInvalidFinal249, %cusan_isEpochInvalidOrPtr234, !dbg !68
  br i1 %cusan_isInvalidOrEpoch250, label %cusan_warn251, label %mem.cont252, !dbg !68, !prof !18

mem.cont252:                                      ; preds = %cusan_warn251, %mem.cont221
  store float %64, ptr %cusan_rawPtr225, align 4, !dbg !68, !tbaa !46, !cusan_instrumented !13
  br label %66, !dbg !69

66:                                               ; preds = %mem.cont252, %27, %mem.cont
  ret void, !dbg !70

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn96:                                     ; preds = %34
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !13
  br label %mem.cont97, !dbg !45

cusan_warn127:                                    ; preds = %mem.cont97
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !13
  br label %mem.cont128, !dbg !52

cusan_warn158:                                    ; preds = %mem.cont128
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !56, !cusan_instrumented !13
  br label %mem.cont159, !dbg !56

cusan_warn189:                                    ; preds = %mem.cont159
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !60, !cusan_instrumented !13
  br label %mem.cont190, !dbg !60

cusan_warn220:                                    ; preds = %mem.cont190
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !64, !cusan_instrumented !13
  br label %mem.cont221, !dbg !64

cusan_warn251:                                    ; preds = %mem.cont221
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !68, !cusan_instrumented !13
  br label %mem.cont252, !dbg !68
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21runJacobiCUDA_kernel2iPfS_(i32 noundef %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !71 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !72
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !72
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !72
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !72
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !72
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !72
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !72
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !72
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !72
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !72
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !72
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !72
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !72
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !72
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !72
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !72
  %6 = add i32 %5, %4, !dbg !72
  %7 = add i32 %cusan_tid_x, %6, !dbg !72
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !72
  %9 = mul i32 %cusan_blk_z, %8, !dbg !72
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !72
  %11 = add i32 %10, %9, !dbg !72
  %12 = add i32 %cusan_blk_x, %11, !dbg !72
  %13 = mul i32 %12, %blockSize, !dbg !72
  %14 = add i32 %7, %13, !dbg !72
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !72
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !72
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !72
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !72
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !72
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !72
  %15 = add i64 %cusan_lowerV, 1, !dbg !72
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !72
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !72
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !72
  %cusan_isInvalid19 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !72
  br i1 %cusan_isInvalid19, label %cusan_warn, label %mem.cont, !dbg !72, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !72
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !72
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !72
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !72
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !74
  %18 = mul nuw nsw i32 %16, %17, !dbg !76
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !77
  %20 = add nuw nsw i32 %18, %19, !dbg !79
  %21 = icmp eq i32 %20, 0, !dbg !80
  br i1 %21, label %41, label %22, !dbg !81

22:                                               ; preds = %mem.cont
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !82
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !84
  %25 = mul i32 %23, %24, !dbg !86
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !87
  %27 = add i32 %25, %26, !dbg !89
  %28 = add nsw i32 %0, -1, !dbg !90
  %29 = icmp slt i32 %20, %28, !dbg !91
  %30 = icmp sgt i32 %27, 0
  %31 = and i1 %30, %29, !dbg !92
  %32 = icmp slt i32 %27, %28
  %33 = and i1 %32, %31, !dbg !92
  br i1 %33, label %34, label %41, !dbg !92

34:                                               ; preds = %22
  %35 = mul nuw nsw i32 %20, 10000
  %36 = add nuw nsw i32 %35, %27
  %37 = zext nneg i32 %36 to i64
  %38 = getelementptr inbounds nuw float, ptr %1, i64 %37
  %cusan_origPtrInt = ptrtoint ptr %1 to i64
  %cusan_gepPtrInt = ptrtoint ptr %38 to i64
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
  %39 = getelementptr inbounds nuw float, ptr %2, i64 %37
  %cusan_origPtrInt3 = ptrtoint ptr %2 to i64, !dbg !93
  %cusan_gepPtrInt4 = ptrtoint ptr %39 to i64, !dbg !93
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !93
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !93
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !93
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !93
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !93
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !93
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !93
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !93
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !93
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !93
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !93
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !93
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !93
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !93
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !93
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !93
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !93
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !93
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt, 48, !dbg !93
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !93
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !93
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !93
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !93
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !93
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !93
  %cusan_isLocali1 = trunc i64 %cusan_isLocal21 to i1, !dbg !93
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !93
  %cusan_tagPart24 = lshr i64 %cusan_ptrInt, %cusan_dynOff23, !dbg !93
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !93
  %cusan_alignMask = shl i64 8, %cusan_tag25, !dbg !93
  %cusan_alignMask26 = sub i64 %cusan_alignMask, 1, !dbg !93
  %cusan_alignMask27 = xor i64 %cusan_alignMask26, -1, !dbg !93
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask27, !dbg !93
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !93
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !93
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !93
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !93
  %cusan_isInvalid28 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !93
  %cusan_accessOff29 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !93
  %cusan_isInvalidLeft30 = icmp slt i64 %cusan_accessOff29, 8, !dbg !93
  %cusan_isInvalid31 = or i1 %cusan_isInvalid28, %cusan_isInvalidLeft30, !dbg !93
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid31, %cusan_isInvalidPtr, !dbg !93
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !93
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn32, label %mem.cont33, !dbg !93, !prof !18

mem.cont33:                                       ; preds = %cusan_warn32, %34
  %40 = load float, ptr %cusan_rawPtr, align 4, !dbg !93, !tbaa !46, !cusan_instrumented !13
  %cusan_ptrInt34 = ptrtoint ptr %cusan_newGEP to i64, !dbg !94
  %cusan_isInvalidPtr35 = icmp uge i64 %cusan_ptrInt34, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt36 = and i64 %cusan_ptrInt34, -1152640029630136321, !dbg !94
  %cusan_rawPtr37 = inttoptr i64 %cusan_rawPtrInt36 to ptr, !dbg !94
  %cusan_isLocalShifted38 = lshr i64 %cusan_ptrInt34, 48, !dbg !94
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !94
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !94
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !94
  %cusan_ptrEpoch42 = lshr i64 %cusan_ptrInt34, 54, !dbg !94
  %cusan_ptrEpochCast43 = trunc i64 %cusan_ptrEpoch42 to i8, !dbg !94
  %cusan_isEpochInvalid44 = icmp ugt i8 %cusan_ptrEpochCast43, %cusan_epochRem, !dbg !94
  %cusan_isLocali145 = trunc i64 %cusan_isLocal39 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr46 = and i1 %cusan_isEpochInvalid44, %cusan_isLocali145, !dbg !94
  %cusan_tagPart47 = lshr i64 %cusan_ptrInt34, %cusan_dynOff41, !dbg !94
  %cusan_tag48 = and i64 %cusan_tagPart47, 63, !dbg !94
  %cusan_alignMask49 = shl i64 8, %cusan_tag48, !dbg !94
  %cusan_alignMask50 = sub i64 %cusan_alignMask49, 1, !dbg !94
  %cusan_alignMask51 = xor i64 %cusan_alignMask50, -1, !dbg !94
  %cusan_alignedPtrInt52 = and i64 %cusan_rawPtrInt36, %cusan_alignMask51, !dbg !94
  %cusan_alignedPtr53 = inttoptr i64 %cusan_alignedPtrInt52 to ptr, !dbg !94
  %cusan_exactSize54 = load i64, ptr %cusan_alignedPtr53, align 8, !dbg !94
  %cusan_bound55 = add i64 %cusan_rawPtrInt36, 4, !dbg !94
  %cusan_sizeBound56 = add i64 %cusan_alignedPtrInt52, %cusan_exactSize54, !dbg !94
  %cusan_isInvalid57 = icmp ugt i64 %cusan_bound55, %cusan_sizeBound56, !dbg !94
  %cusan_accessOff58 = sub i64 %cusan_rawPtrInt36, %cusan_alignedPtrInt52, !dbg !94
  %cusan_isInvalidLeft59 = icmp slt i64 %cusan_accessOff58, 8, !dbg !94
  %cusan_isInvalid60 = or i1 %cusan_isInvalid57, %cusan_isInvalidLeft59, !dbg !94
  %cusan_isInvalidFinal61 = or i1 %cusan_isInvalid60, %cusan_isInvalidPtr35, !dbg !94
  %cusan_isInvalidOrEpoch62 = or i1 %cusan_isInvalidFinal61, %cusan_isEpochInvalidOrPtr46, !dbg !94
  br i1 %cusan_isInvalidOrEpoch62, label %cusan_warn63, label %mem.cont64, !dbg !94, !prof !18

mem.cont64:                                       ; preds = %cusan_warn63, %mem.cont33
  store float %40, ptr %cusan_rawPtr37, align 4, !dbg !94, !tbaa !46, !cusan_instrumented !13
  br label %41, !dbg !95

41:                                               ; preds = %mem.cont64, %22, %mem.cont
  ret void, !dbg !96

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !72, !cusan_instrumented !13
  br label %mem.cont, !dbg !72

cusan_warn32:                                     ; preds = %34
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !93, !cusan_instrumented !13
  br label %mem.cont33, !dbg !93

cusan_warn63:                                     ; preds = %mem.cont33
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont64, !dbg !94
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #1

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
!7 = !DIFile(filename: "jacobi2D.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/JACOBI2D")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "runJacobiCUDA_kernel1", scope: !7, file: !7, line: 65, type: !12, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 67, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 66, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 80, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 66, column: 24, scope: !11)
!22 = !DILocation(line: 66, column: 22, scope: !11)
!23 = !DILocation(line: 54, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 66, column: 37, scope: !11)
!26 = !DILocation(line: 66, column: 35, scope: !11)
!27 = !DILocation(line: 66, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 67, column: 11, scope: !11)
!30 = !DILocation(line: 79, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 67, column: 24, scope: !11)
!33 = !DILocation(line: 67, column: 22, scope: !11)
!34 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 67, column: 37, scope: !11)
!37 = !DILocation(line: 67, column: 35, scope: !11)
!38 = !DILocation(line: 69, column: 10, scope: !11)
!39 = !DILocation(line: 69, column: 16, scope: !11)
!40 = !DILocation(line: 69, column: 31, scope: !11)
!41 = !DILocation(line: 69, column: 22, scope: !11)
!42 = !DILocation(line: 69, column: 37, scope: !11)
!43 = !DILocation(line: 71, column: 21, scope: !11)
!44 = !DILocation(line: 71, column: 25, scope: !11)
!45 = !DILocation(line: 71, column: 17, scope: !11)
!46 = !{!47, !47, i64 0}
!47 = !{!"float", !48, i64 0}
!48 = !{!"omnipotent char", !49, i64 0}
!49 = !{!"Simple C++ TBAA"}
!50 = !DILocation(line: 71, column: 45, scope: !11)
!51 = !DILocation(line: 71, column: 40, scope: !11)
!52 = !DILocation(line: 71, column: 32, scope: !11)
!53 = !DILocation(line: 71, column: 30, scope: !11)
!54 = !DILocation(line: 71, column: 66, scope: !11)
!55 = !DILocation(line: 71, column: 61, scope: !11)
!56 = !DILocation(line: 71, column: 53, scope: !11)
!57 = !DILocation(line: 71, column: 51, scope: !11)
!58 = !DILocation(line: 72, column: 27, scope: !11)
!59 = !DILocation(line: 72, column: 31, scope: !11)
!60 = !DILocation(line: 72, column: 17, scope: !11)
!61 = !DILocation(line: 71, column: 72, scope: !11)
!62 = !DILocation(line: 72, column: 48, scope: !11)
!63 = !DILocation(line: 72, column: 52, scope: !11)
!64 = !DILocation(line: 72, column: 38, scope: !11)
!65 = !DILocation(line: 72, column: 36, scope: !11)
!66 = !DILocation(line: 71, column: 14, scope: !11)
!67 = !DILocation(line: 70, column: 5, scope: !11)
!68 = !DILocation(line: 70, column: 18, scope: !11)
!69 = !DILocation(line: 73, column: 3, scope: !11)
!70 = !DILocation(line: 74, column: 1, scope: !11)
!71 = distinct !DISubprogram(name: "runJacobiCUDA_kernel2", scope: !7, file: !7, line: 76, type: !12, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!72 = !DILocation(line: 67, column: 3, scope: !15, inlinedAt: !73)
!73 = distinct !DILocation(line: 77, column: 11, scope: !71)
!74 = !DILocation(line: 80, column: 3, scope: !20, inlinedAt: !75)
!75 = distinct !DILocation(line: 77, column: 24, scope: !71)
!76 = !DILocation(line: 77, column: 22, scope: !71)
!77 = !DILocation(line: 54, column: 3, scope: !24, inlinedAt: !78)
!78 = distinct !DILocation(line: 77, column: 37, scope: !71)
!79 = !DILocation(line: 77, column: 35, scope: !71)
!80 = !DILocation(line: 80, column: 10, scope: !71)
!81 = !DILocation(line: 80, column: 16, scope: !71)
!82 = !DILocation(line: 66, column: 3, scope: !28, inlinedAt: !83)
!83 = distinct !DILocation(line: 78, column: 11, scope: !71)
!84 = !DILocation(line: 79, column: 3, scope: !31, inlinedAt: !85)
!85 = distinct !DILocation(line: 78, column: 24, scope: !71)
!86 = !DILocation(line: 78, column: 22, scope: !71)
!87 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !88)
!88 = distinct !DILocation(line: 78, column: 37, scope: !71)
!89 = !DILocation(line: 78, column: 35, scope: !71)
!90 = !DILocation(line: 80, column: 31, scope: !71)
!91 = !DILocation(line: 80, column: 22, scope: !71)
!92 = !DILocation(line: 80, column: 37, scope: !71)
!93 = !DILocation(line: 81, column: 20, scope: !71)
!94 = !DILocation(line: 81, column: 18, scope: !71)
!95 = !DILocation(line: 82, column: 3, scope: !71)
!96 = !DILocation(line: 83, column: 1, scope: !71)
