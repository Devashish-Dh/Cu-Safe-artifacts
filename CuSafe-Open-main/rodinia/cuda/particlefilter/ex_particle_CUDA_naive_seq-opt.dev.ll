; ModuleID = 'ex_particle_CUDA_naive_seq.dev.ll'
source_filename = "ex_particle_CUDA_naive_seq.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local noundef range(i32 -2147483648, 2147483647) i32 @_Z12findIndexSeqPdid(ptr noundef readonly captures(none) %0, i32 noundef %1, double noundef %2) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid2 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid2, label %cusan_warn, label %mem.cont, !dbg !14, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %16 = icmp sgt i32 %1, 0, !dbg !14
  br i1 %16, label %.preheader.preheader, label %.loopexit, !dbg !16

.preheader.preheader:                             ; preds = %mem.cont
  br label %.preheader, !dbg !16

.preheader:                                       ; preds = %.preheader.preheader, %22
  %17 = phi i32 [ %23, %22 ], [ 0, %.preheader.preheader ]
  %18 = zext nneg i32 %17 to i64, !dbg !17
  %19 = getelementptr inbounds nuw double, ptr %0, i64 %18, !dbg !17
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !17
  %cusan_gepPtrInt = ptrtoint ptr %19 to i64, !dbg !17
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !17
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !17
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !17
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !17
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !17
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !17
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !17
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !17
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !17
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !17
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !17
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !17
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !17
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !17
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !17
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !17
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !17
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !17
  %cusan_isLocalShifted3 = lshr i64 %cusan_ptrInt, 48, !dbg !17
  %cusan_isLocal4 = and i64 %cusan_isLocalShifted3, 1, !dbg !17
  %cusan_dynOff5 = mul i64 %cusan_isLocal4, 8, !dbg !17
  %cusan_dynOff6 = add i64 %cusan_dynOff5, 41, !dbg !17
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !17
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !17
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !17
  %cusan_isLocali1 = trunc i64 %cusan_isLocal4 to i1, !dbg !17
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !17
  %cusan_tagPart7 = lshr i64 %cusan_ptrInt, %cusan_dynOff6, !dbg !17
  %cusan_tag8 = and i64 %cusan_tagPart7, 63, !dbg !17
  %cusan_alignMask = shl i64 8, %cusan_tag8, !dbg !17
  %cusan_alignMask9 = sub i64 %cusan_alignMask, 1, !dbg !17
  %cusan_alignMask10 = xor i64 %cusan_alignMask9, -1, !dbg !17
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask10, !dbg !17
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !17
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !17
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !17
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !17
  %cusan_isInvalid11 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !17
  %cusan_accessOff12 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !17
  %cusan_isInvalidLeft13 = icmp slt i64 %cusan_accessOff12, 8, !dbg !17
  %cusan_isInvalid14 = or i1 %cusan_isInvalid11, %cusan_isInvalidLeft13, !dbg !17
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid14, %cusan_isInvalidPtr, !dbg !17
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !17
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn15, label %mem.cont16, !dbg !17, !prof !15

mem.cont16:                                       ; preds = %cusan_warn15, %.preheader
  %20 = load double, ptr %cusan_rawPtr, align 8, !dbg !17, !tbaa !18, !cusan_instrumented !13
  %21 = fcmp contract ult double %20, %2, !dbg !22
  br i1 %21, label %22, label %.loopexit.loopexit, !dbg !22

22:                                               ; preds = %mem.cont16
  %23 = add nuw nsw i32 %17, 1, !dbg !23
  %24 = icmp eq i32 %23, %1, !dbg !14
  br i1 %24, label %.loopexit.loopexit, label %.preheader, !dbg !16, !llvm.loop !24

.loopexit.loopexit:                               ; preds = %mem.cont16, %22
  %.ph = phi i32 [ %17, %mem.cont16 ], [ -1, %22 ]
  br label %.loopexit, !dbg !27

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont
  %25 = phi i32 [ -1, %mem.cont ], [ %.ph, %.loopexit.loopexit ], !dbg !28
  %26 = icmp eq i32 %25, -1, !dbg !27
  %27 = add nsw i32 %1, -1, !dbg !27
  %28 = select i1 %26, i32 %27, i32 %25, !dbg !27
  ret i32 %28, !dbg !29

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn15:                                     ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !17, !cusan_instrumented !13
  br label %mem.cont16, !dbg !17
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local noundef i32 @_Z12findIndexBinPdiid(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, double noundef %3) local_unnamed_addr #0 !dbg !30 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x()
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y()
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z()
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x()
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y()
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z()
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x()
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y()
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z()
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x()
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y()
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z()
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x
  %7 = add i32 %6, %5
  %8 = add i32 %cusan_tid_x, %7
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y
  %10 = mul i32 %cusan_blk_z, %9
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x
  %12 = add i32 %11, %10
  %13 = add i32 %cusan_blk_x, %12
  %14 = mul i32 %13, %blockSize
  %15 = add i32 %8, %14
  %cusan_epochIdx = urem i32 %15, 524288
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1
  %cusan_epochInc = add i8 %cusan_epochLoad, 1
  %cusan_epochRem = urem i8 %cusan_epochInc, 64
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64
  %16 = add i64 %cusan_lowerV, 1
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288)
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64)
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0
  %cusan_isInvalid51 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft
  br i1 %cusan_isInvalid51, label %cusan_warn, label %mem.cont, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %17 = icmp sgt i32 %2, %1
  br i1 %17, label %.preheader7.preheader, label %.loopexit, !dbg !31

.preheader7.preheader:                            ; preds = %mem.cont
  br label %.preheader7, !dbg !32

.preheader7:                                      ; preds = %.preheader7.preheader, %45
  %18 = phi i32 [ %50, %45 ], [ %2, %.preheader7.preheader ]
  %19 = phi i32 [ %49, %45 ], [ %1, %.preheader7.preheader ]
  %20 = sub nsw i32 %18, %19, !dbg !33
  %21 = sdiv i32 %20, 2, !dbg !34
  %22 = add nsw i32 %21, %19, !dbg !35
  %23 = sext i32 %22 to i64, !dbg !36
  %24 = getelementptr inbounds double, ptr %0, i64 %23, !dbg !36
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !36
  %cusan_gepPtrInt = ptrtoint ptr %24 to i64, !dbg !36
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !36
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !36
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !36
  %cusan_dynOff18 = add i64 %cusan_dynOff, 41, !dbg !36
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff18, !dbg !36
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !36
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !36
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !36
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !36
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !36
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !36
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !36
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !36
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !36
  %cusan_ptrInt = ptrtoint ptr %24 to i64, !dbg !36
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !36
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !36
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !36
  %cusan_isLocalShifted52 = lshr i64 %cusan_ptrInt, 48, !dbg !36
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !36
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !36
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !36
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !36
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !36
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !36
  %cusan_isLocali1 = trunc i64 %cusan_isLocal53 to i1, !dbg !36
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !36
  %cusan_tagPart56 = lshr i64 %cusan_ptrInt, %cusan_dynOff55, !dbg !36
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !36
  %cusan_alignMask = shl i64 8, %cusan_tag57, !dbg !36
  %cusan_alignMask58 = sub i64 %cusan_alignMask, 1, !dbg !36
  %cusan_alignMask59 = xor i64 %cusan_alignMask58, -1, !dbg !36
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask59, !dbg !36
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !36
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !36
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !36
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !36
  %cusan_isInvalid60 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !36
  %cusan_accessOff61 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !36
  %cusan_isInvalidLeft62 = icmp slt i64 %cusan_accessOff61, 8, !dbg !36
  %cusan_isInvalid63 = or i1 %cusan_isInvalid60, %cusan_isInvalidLeft62, !dbg !36
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid63, %cusan_isInvalidPtr, !dbg !36
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !36
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn64, label %mem.cont65, !dbg !36, !prof !15

mem.cont65:                                       ; preds = %cusan_warn64, %.preheader7
  %25 = load double, ptr %cusan_rawPtr, align 8, !dbg !36, !tbaa !18, !cusan_instrumented !13
  %26 = fcmp contract ult double %25, %3, !dbg !37
  br i1 %26, label %45, label %27, !dbg !37

27:                                               ; preds = %mem.cont65
  %28 = icmp eq i32 %22, 0, !dbg !38
  br i1 %28, label %.loopexit.loopexit, label %29, !dbg !38

29:                                               ; preds = %27
  %30 = getelementptr i8, ptr %cusan_newGEP, i64 -8, !dbg !39
  %cusan_origPtrInt19 = ptrtoint ptr %cusan_newGEP to i64, !dbg !39
  %cusan_gepPtrInt20 = ptrtoint ptr %30 to i64, !dbg !39
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !39
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !39
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !39
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !39
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !39
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !39
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !39
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !39
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !39
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !39
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !39
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !39
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !39
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !39
  %cusan_ptrInt66 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !39
  %cusan_isInvalidPtr67 = icmp uge i64 %cusan_ptrInt66, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt68 = and i64 %cusan_ptrInt66, -1152640029630136321, !dbg !39
  %cusan_rawPtr69 = inttoptr i64 %cusan_rawPtrInt68 to ptr, !dbg !39
  %cusan_isLocalShifted70 = lshr i64 %cusan_ptrInt66, 48, !dbg !39
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !39
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 8, !dbg !39
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !39
  %cusan_ptrEpoch74 = lshr i64 %cusan_ptrInt66, 54, !dbg !39
  %cusan_ptrEpochCast75 = trunc i64 %cusan_ptrEpoch74 to i8, !dbg !39
  %cusan_isEpochInvalid76 = icmp ugt i8 %cusan_ptrEpochCast75, %cusan_epochRem, !dbg !39
  %cusan_isLocali177 = trunc i64 %cusan_isLocal71 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr78 = and i1 %cusan_isEpochInvalid76, %cusan_isLocali177, !dbg !39
  %cusan_tagPart79 = lshr i64 %cusan_ptrInt66, %cusan_dynOff73, !dbg !39
  %cusan_tag80 = and i64 %cusan_tagPart79, 63, !dbg !39
  %cusan_alignMask81 = shl i64 8, %cusan_tag80, !dbg !39
  %cusan_alignMask82 = sub i64 %cusan_alignMask81, 1, !dbg !39
  %cusan_alignMask83 = xor i64 %cusan_alignMask82, -1, !dbg !39
  %cusan_alignedPtrInt84 = and i64 %cusan_rawPtrInt68, %cusan_alignMask83, !dbg !39
  %cusan_alignedPtr85 = inttoptr i64 %cusan_alignedPtrInt84 to ptr, !dbg !39
  %cusan_exactSize86 = load i64, ptr %cusan_alignedPtr85, align 8, !dbg !39
  %cusan_bound87 = add i64 %cusan_rawPtrInt68, 8, !dbg !39
  %cusan_sizeBound88 = add i64 %cusan_alignedPtrInt84, %cusan_exactSize86, !dbg !39
  %cusan_isInvalid89 = icmp ugt i64 %cusan_bound87, %cusan_sizeBound88, !dbg !39
  %cusan_accessOff90 = sub i64 %cusan_rawPtrInt68, %cusan_alignedPtrInt84, !dbg !39
  %cusan_isInvalidLeft91 = icmp slt i64 %cusan_accessOff90, 8, !dbg !39
  %cusan_isInvalid92 = or i1 %cusan_isInvalid89, %cusan_isInvalidLeft91, !dbg !39
  %cusan_isInvalidFinal93 = or i1 %cusan_isInvalid92, %cusan_isInvalidPtr67, !dbg !39
  %cusan_isInvalidOrEpoch94 = or i1 %cusan_isInvalidFinal93, %cusan_isEpochInvalidOrPtr78, !dbg !39
  br i1 %cusan_isInvalidOrEpoch94, label %cusan_warn95, label %mem.cont96, !dbg !39, !prof !15

mem.cont96:                                       ; preds = %cusan_warn95, %29
  %31 = load double, ptr %cusan_rawPtr69, align 8, !dbg !39, !tbaa !18, !cusan_instrumented !13
  %32 = fcmp contract olt double %31, %3, !dbg !40
  br i1 %32, label %.loopexit.loopexit, label %33, !dbg !40

33:                                               ; preds = %mem.cont96
  %34 = fcmp contract oeq double %31, %3, !dbg !41
  br i1 %34, label %.preheader.preheader, label %45, !dbg !41

.preheader.preheader:                             ; preds = %33
  br label %.preheader, !dbg !42

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont127
  %35 = phi i32 [ %42, %mem.cont127 ], [ %22, %.preheader.preheader ], !dbg !43
  %36 = sext i32 %35 to i64, !dbg !44
  %37 = getelementptr inbounds double, ptr %0, i64 %36, !dbg !44
  %cusan_origPtrInt35 = ptrtoint ptr %0 to i64, !dbg !44
  %cusan_gepPtrInt36 = ptrtoint ptr %37 to i64, !dbg !44
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !44
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !44
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !44
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !44
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !44
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !44
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !44
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !44
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !44
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !44
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !44
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !44
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !44
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !44
  %cusan_ptrInt97 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !44
  %cusan_isInvalidPtr98 = icmp uge i64 %cusan_ptrInt97, -9223372036854775808, !dbg !44
  %cusan_rawPtrInt99 = and i64 %cusan_ptrInt97, -1152640029630136321, !dbg !44
  %cusan_rawPtr100 = inttoptr i64 %cusan_rawPtrInt99 to ptr, !dbg !44
  %cusan_isLocalShifted101 = lshr i64 %cusan_ptrInt97, 48, !dbg !44
  %cusan_isLocal102 = and i64 %cusan_isLocalShifted101, 1, !dbg !44
  %cusan_dynOff103 = mul i64 %cusan_isLocal102, 8, !dbg !44
  %cusan_dynOff104 = add i64 %cusan_dynOff103, 41, !dbg !44
  %cusan_ptrEpoch105 = lshr i64 %cusan_ptrInt97, 54, !dbg !44
  %cusan_ptrEpochCast106 = trunc i64 %cusan_ptrEpoch105 to i8, !dbg !44
  %cusan_isEpochInvalid107 = icmp ugt i8 %cusan_ptrEpochCast106, %cusan_epochRem, !dbg !44
  %cusan_isLocali1108 = trunc i64 %cusan_isLocal102 to i1, !dbg !44
  %cusan_isEpochInvalidOrPtr109 = and i1 %cusan_isEpochInvalid107, %cusan_isLocali1108, !dbg !44
  %cusan_tagPart110 = lshr i64 %cusan_ptrInt97, %cusan_dynOff104, !dbg !44
  %cusan_tag111 = and i64 %cusan_tagPart110, 63, !dbg !44
  %cusan_alignMask112 = shl i64 8, %cusan_tag111, !dbg !44
  %cusan_alignMask113 = sub i64 %cusan_alignMask112, 1, !dbg !44
  %cusan_alignMask114 = xor i64 %cusan_alignMask113, -1, !dbg !44
  %cusan_alignedPtrInt115 = and i64 %cusan_rawPtrInt99, %cusan_alignMask114, !dbg !44
  %cusan_alignedPtr116 = inttoptr i64 %cusan_alignedPtrInt115 to ptr, !dbg !44
  %cusan_exactSize117 = load i64, ptr %cusan_alignedPtr116, align 8, !dbg !44
  %cusan_bound118 = add i64 %cusan_rawPtrInt99, 8, !dbg !44
  %cusan_sizeBound119 = add i64 %cusan_alignedPtrInt115, %cusan_exactSize117, !dbg !44
  %cusan_isInvalid120 = icmp ugt i64 %cusan_bound118, %cusan_sizeBound119, !dbg !44
  %cusan_accessOff121 = sub i64 %cusan_rawPtrInt99, %cusan_alignedPtrInt115, !dbg !44
  %cusan_isInvalidLeft122 = icmp slt i64 %cusan_accessOff121, 8, !dbg !44
  %cusan_isInvalid123 = or i1 %cusan_isInvalid120, %cusan_isInvalidLeft122, !dbg !44
  %cusan_isInvalidFinal124 = or i1 %cusan_isInvalid123, %cusan_isInvalidPtr98, !dbg !44
  %cusan_isInvalidOrEpoch125 = or i1 %cusan_isInvalidFinal124, %cusan_isEpochInvalidOrPtr109, !dbg !44
  br i1 %cusan_isInvalidOrEpoch125, label %cusan_warn126, label %mem.cont127, !dbg !44, !prof !15

mem.cont127:                                      ; preds = %cusan_warn126, %.preheader
  %38 = load double, ptr %cusan_rawPtr100, align 8, !dbg !44, !tbaa !18, !cusan_instrumented !13
  %39 = fcmp contract oeq double %38, %3, !dbg !45
  %40 = icmp sgt i32 %35, -1, !dbg !46
  %41 = and i1 %40, %39, !dbg !46
  %42 = add nsw i32 %35, -1, !dbg !47
  br i1 %41, label %.preheader, label %43, !dbg !42, !llvm.loop !48

43:                                               ; preds = %mem.cont127
  %.lcssa = phi i32 [ %35, %mem.cont127 ], !dbg !43
  %44 = add nsw i32 %.lcssa, 1, !dbg !49
  br label %.loopexit, !dbg !50

45:                                               ; preds = %33, %mem.cont65
  %46 = fcmp contract ogt double %25, %3, !dbg !51
  %47 = add nsw i32 %22, -1, !dbg !51
  %48 = add nsw i32 %22, 1, !dbg !51
  %49 = select i1 %46, i32 %19, i32 %48, !dbg !51
  %50 = select i1 %46, i32 %47, i32 %18, !dbg !51
  %51 = icmp sgt i32 %50, %49, !dbg !52
  br i1 %51, label %.preheader7, label %.loopexit.loopexit, !dbg !32, !llvm.loop !53

.loopexit.loopexit:                               ; preds = %27, %mem.cont96, %45
  %.ph = phi i32 [ -1, %45 ], [ %22, %mem.cont96 ], [ 0, %27 ]
  br label %.loopexit, !dbg !55

.loopexit:                                        ; preds = %.loopexit.loopexit, %43, %mem.cont
  %52 = phi i32 [ -1, %mem.cont ], [ %44, %43 ], [ %.ph, %.loopexit.loopexit ], !dbg !43
  ret i32 %52, !dbg !55

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont

cusan_warn64:                                     ; preds = %.preheader7
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !36, !cusan_instrumented !13
  br label %mem.cont65, !dbg !36

cusan_warn95:                                     ; preds = %29
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !13
  br label %mem.cont96, !dbg !39

cusan_warn126:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !13
  br label %mem.cont127, !dbg !44
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z6kernelPdS_S_S_S_S_i(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4, ptr noundef writeonly captures(none) %5, i32 noundef %6) local_unnamed_addr #1 !dbg !56 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !57
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !57
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !57
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !57
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !57
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !57
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !57
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !57
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !57
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !57
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !57
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !57
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !57
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !57
  %8 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !57
  %9 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !57
  %10 = add i32 %9, %8, !dbg !57
  %11 = add i32 %cusan_tid_x, %10, !dbg !57
  %12 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !57
  %13 = mul i32 %cusan_blk_z, %12, !dbg !57
  %14 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !57
  %15 = add i32 %14, %13, !dbg !57
  %16 = add i32 %cusan_blk_x, %15, !dbg !57
  %17 = mul i32 %16, %blockSize, !dbg !57
  %18 = add i32 %11, %17, !dbg !57
  %cusan_epochIdx = urem i32 %18, 524288, !dbg !57
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !57
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !57
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !57
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !57
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !57
  %19 = add i64 %cusan_lowerV, 1, !dbg !57
  %cusan_isInvalidRight = icmp ugt i64 %19, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !57
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !57
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !57
  %cusan_isInvalid84 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !57
  br i1 %cusan_isInvalid84, label %cusan_warn, label %mem.cont, !dbg !57, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %7
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !57
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !57
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !57
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !57
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !61
  %22 = mul i32 %21, %20, !dbg !64
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !65
  %24 = add i32 %22, %23, !dbg !68
  %25 = icmp slt i32 %24, %6, !dbg !69
  br i1 %25, label %26, label %52, !dbg !69

26:                                               ; preds = %mem.cont
  %27 = icmp sgt i32 %6, 0, !dbg !70
  %28 = sext i32 %24 to i64
  br i1 %27, label %29, label %.loopexit, !dbg !71

29:                                               ; preds = %26
  %30 = getelementptr inbounds double, ptr %3, i64 %28
  %cusan_origPtrInt = ptrtoint ptr %3 to i64
  %cusan_gepPtrInt = ptrtoint ptr %30 to i64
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
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr
  %cusan_isLocalShifted85 = lshr i64 %cusan_ptrInt, 48
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem
  %cusan_isLocali1 = trunc i64 %cusan_isLocal86 to i1
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1
  %cusan_tagPart89 = lshr i64 %cusan_ptrInt, %cusan_dynOff88
  %cusan_tag90 = and i64 %cusan_tagPart89, 63
  %cusan_alignMask = shl i64 8, %cusan_tag90
  %cusan_alignMask91 = sub i64 %cusan_alignMask, 1
  %cusan_alignMask92 = xor i64 %cusan_alignMask91, -1
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask92
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8
  %cusan_bound = add i64 %cusan_rawPtrInt, 8
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize
  %cusan_isInvalid93 = icmp ugt i64 %cusan_bound, %cusan_sizeBound
  %cusan_accessOff94 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt
  %cusan_isInvalidLeft95 = icmp slt i64 %cusan_accessOff94, 8
  %cusan_isInvalid96 = or i1 %cusan_isInvalid93, %cusan_isInvalidLeft95
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid96, %cusan_isInvalidPtr
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn97, label %mem.cont98, !prof !15

mem.cont98:                                       ; preds = %cusan_warn97, %29
  %31 = load double, ptr %cusan_rawPtr, align 8, !tbaa !18, !cusan_instrumented !13
  br label %32, !dbg !71

32:                                               ; preds = %38, %mem.cont98
  %33 = phi i32 [ 0, %mem.cont98 ], [ %39, %38 ]
  %34 = zext nneg i32 %33 to i64, !dbg !72
  %35 = getelementptr inbounds nuw double, ptr %2, i64 %34, !dbg !72
  %cusan_origPtrInt4 = ptrtoint ptr %2 to i64, !dbg !72
  %cusan_gepPtrInt5 = ptrtoint ptr %35 to i64, !dbg !72
  %cusan_isLocalShifted6 = lshr i64 %cusan_origPtrInt4, 48, !dbg !72
  %cusan_isLocal7 = and i64 %cusan_isLocalShifted6, 1, !dbg !72
  %cusan_dynOff8 = mul i64 %cusan_isLocal7, 8, !dbg !72
  %cusan_dynOff9 = add i64 %cusan_dynOff8, 41, !dbg !72
  %cusan_tagPart10 = lshr i64 %cusan_origPtrInt4, %cusan_dynOff9, !dbg !72
  %cusan_tag11 = and i64 %cusan_tagPart10, 63, !dbg !72
  %cusan_shiftBaseSize12 = add i64 %cusan_tag11, 3, !dbg !72
  %cusan_leastBits13 = xor i64 %cusan_origPtrInt4, %cusan_gepPtrInt5, !dbg !72
  %cusan_isInvalid14 = lshr i64 %cusan_leastBits13, %cusan_shiftBaseSize12, !dbg !72
  %cusan_isInvalidCmp15 = icmp ugt i64 %cusan_isInvalid14, 0, !dbg !72
  %cusan_isInvalidZExt16 = zext i1 %cusan_isInvalidCmp15 to i64, !dbg !72
  %cusan_isInvalidShifted17 = shl i64 %cusan_isInvalidZExt16, 63, !dbg !72
  %cusan_newGEPInt18 = or i64 %cusan_gepPtrInt5, %cusan_isInvalidShifted17, !dbg !72
  %cusan_newGEP19 = inttoptr i64 %cusan_newGEPInt18 to ptr, !dbg !72
  %cusan_ptrInt99 = ptrtoint ptr %cusan_newGEP19 to i64, !dbg !72
  %cusan_isInvalidPtr100 = icmp uge i64 %cusan_ptrInt99, -9223372036854775808, !dbg !72
  %cusan_rawPtrInt101 = and i64 %cusan_ptrInt99, -1152640029630136321, !dbg !72
  %cusan_rawPtr102 = inttoptr i64 %cusan_rawPtrInt101 to ptr, !dbg !72
  %cusan_isLocalShifted103 = lshr i64 %cusan_ptrInt99, 48, !dbg !72
  %cusan_isLocal104 = and i64 %cusan_isLocalShifted103, 1, !dbg !72
  %cusan_dynOff105 = mul i64 %cusan_isLocal104, 8, !dbg !72
  %cusan_dynOff106 = add i64 %cusan_dynOff105, 41, !dbg !72
  %cusan_ptrEpoch107 = lshr i64 %cusan_ptrInt99, 54, !dbg !72
  %cusan_ptrEpochCast108 = trunc i64 %cusan_ptrEpoch107 to i8, !dbg !72
  %cusan_isEpochInvalid109 = icmp ugt i8 %cusan_ptrEpochCast108, %cusan_epochRem, !dbg !72
  %cusan_isLocali1110 = trunc i64 %cusan_isLocal104 to i1, !dbg !72
  %cusan_isEpochInvalidOrPtr111 = and i1 %cusan_isEpochInvalid109, %cusan_isLocali1110, !dbg !72
  %cusan_tagPart112 = lshr i64 %cusan_ptrInt99, %cusan_dynOff106, !dbg !72
  %cusan_tag113 = and i64 %cusan_tagPart112, 63, !dbg !72
  %cusan_alignMask114 = shl i64 8, %cusan_tag113, !dbg !72
  %cusan_alignMask115 = sub i64 %cusan_alignMask114, 1, !dbg !72
  %cusan_alignMask116 = xor i64 %cusan_alignMask115, -1, !dbg !72
  %cusan_alignedPtrInt117 = and i64 %cusan_rawPtrInt101, %cusan_alignMask116, !dbg !72
  %cusan_alignedPtr118 = inttoptr i64 %cusan_alignedPtrInt117 to ptr, !dbg !72
  %cusan_exactSize119 = load i64, ptr %cusan_alignedPtr118, align 8, !dbg !72
  %cusan_bound120 = add i64 %cusan_rawPtrInt101, 8, !dbg !72
  %cusan_sizeBound121 = add i64 %cusan_alignedPtrInt117, %cusan_exactSize119, !dbg !72
  %cusan_isInvalid122 = icmp ugt i64 %cusan_bound120, %cusan_sizeBound121, !dbg !72
  %cusan_accessOff123 = sub i64 %cusan_rawPtrInt101, %cusan_alignedPtrInt117, !dbg !72
  %cusan_isInvalidLeft124 = icmp slt i64 %cusan_accessOff123, 8, !dbg !72
  %cusan_isInvalid125 = or i1 %cusan_isInvalid122, %cusan_isInvalidLeft124, !dbg !72
  %cusan_isInvalidFinal126 = or i1 %cusan_isInvalid125, %cusan_isInvalidPtr100, !dbg !72
  %cusan_isInvalidOrEpoch127 = or i1 %cusan_isInvalidFinal126, %cusan_isEpochInvalidOrPtr111, !dbg !72
  br i1 %cusan_isInvalidOrEpoch127, label %cusan_warn128, label %mem.cont129, !dbg !72, !prof !15

mem.cont129:                                      ; preds = %cusan_warn128, %32
  %36 = load double, ptr %cusan_rawPtr102, align 8, !dbg !72, !tbaa !18, !cusan_instrumented !13
  %37 = fcmp contract ult double %36, %31, !dbg !73
  br i1 %37, label %38, label %.loopexit.loopexit, !dbg !73

38:                                               ; preds = %mem.cont129
  %39 = add nuw nsw i32 %33, 1, !dbg !74
  %40 = icmp eq i32 %39, %6, !dbg !70
  br i1 %40, label %.loopexit.loopexit, label %32, !dbg !71, !llvm.loop !75

.loopexit.loopexit:                               ; preds = %mem.cont129, %38
  %.ph = phi i32 [ %33, %mem.cont129 ], [ -1, %38 ]
  br label %.loopexit, !dbg !77

.loopexit:                                        ; preds = %.loopexit.loopexit, %26
  %41 = phi i32 [ -1, %26 ], [ %.ph, %.loopexit.loopexit ], !dbg !78
  %42 = icmp eq i32 %41, -1, !dbg !77
  %43 = add nsw i32 %6, -1
  %44 = select i1 %42, i32 %43, i32 %41, !dbg !77
  %45 = sext i32 %44 to i64, !dbg !79
  %46 = getelementptr inbounds double, ptr %0, i64 %45, !dbg !79
  %cusan_origPtrInt20 = ptrtoint ptr %0 to i64, !dbg !79
  %cusan_gepPtrInt21 = ptrtoint ptr %46 to i64, !dbg !79
  %cusan_isLocalShifted22 = lshr i64 %cusan_origPtrInt20, 48, !dbg !79
  %cusan_isLocal23 = and i64 %cusan_isLocalShifted22, 1, !dbg !79
  %cusan_dynOff24 = mul i64 %cusan_isLocal23, 8, !dbg !79
  %cusan_dynOff25 = add i64 %cusan_dynOff24, 41, !dbg !79
  %cusan_tagPart26 = lshr i64 %cusan_origPtrInt20, %cusan_dynOff25, !dbg !79
  %cusan_tag27 = and i64 %cusan_tagPart26, 63, !dbg !79
  %cusan_shiftBaseSize28 = add i64 %cusan_tag27, 3, !dbg !79
  %cusan_leastBits29 = xor i64 %cusan_origPtrInt20, %cusan_gepPtrInt21, !dbg !79
  %cusan_isInvalid30 = lshr i64 %cusan_leastBits29, %cusan_shiftBaseSize28, !dbg !79
  %cusan_isInvalidCmp31 = icmp ugt i64 %cusan_isInvalid30, 0, !dbg !79
  %cusan_isInvalidZExt32 = zext i1 %cusan_isInvalidCmp31 to i64, !dbg !79
  %cusan_isInvalidShifted33 = shl i64 %cusan_isInvalidZExt32, 63, !dbg !79
  %cusan_newGEPInt34 = or i64 %cusan_gepPtrInt21, %cusan_isInvalidShifted33, !dbg !79
  %cusan_newGEP35 = inttoptr i64 %cusan_newGEPInt34 to ptr, !dbg !79
  %cusan_ptrInt130 = ptrtoint ptr %cusan_newGEP35 to i64, !dbg !79
  %cusan_isInvalidPtr131 = icmp uge i64 %cusan_ptrInt130, -9223372036854775808, !dbg !79
  %cusan_rawPtrInt132 = and i64 %cusan_ptrInt130, -1152640029630136321, !dbg !79
  %cusan_rawPtr133 = inttoptr i64 %cusan_rawPtrInt132 to ptr, !dbg !79
  %cusan_isLocalShifted134 = lshr i64 %cusan_ptrInt130, 48, !dbg !79
  %cusan_isLocal135 = and i64 %cusan_isLocalShifted134, 1, !dbg !79
  %cusan_dynOff136 = mul i64 %cusan_isLocal135, 8, !dbg !79
  %cusan_dynOff137 = add i64 %cusan_dynOff136, 41, !dbg !79
  %cusan_ptrEpoch138 = lshr i64 %cusan_ptrInt130, 54, !dbg !79
  %cusan_ptrEpochCast139 = trunc i64 %cusan_ptrEpoch138 to i8, !dbg !79
  %cusan_isEpochInvalid140 = icmp ugt i8 %cusan_ptrEpochCast139, %cusan_epochRem, !dbg !79
  %cusan_isLocali1141 = trunc i64 %cusan_isLocal135 to i1, !dbg !79
  %cusan_isEpochInvalidOrPtr142 = and i1 %cusan_isEpochInvalid140, %cusan_isLocali1141, !dbg !79
  %cusan_tagPart143 = lshr i64 %cusan_ptrInt130, %cusan_dynOff137, !dbg !79
  %cusan_tag144 = and i64 %cusan_tagPart143, 63, !dbg !79
  %cusan_alignMask145 = shl i64 8, %cusan_tag144, !dbg !79
  %cusan_alignMask146 = sub i64 %cusan_alignMask145, 1, !dbg !79
  %cusan_alignMask147 = xor i64 %cusan_alignMask146, -1, !dbg !79
  %cusan_alignedPtrInt148 = and i64 %cusan_rawPtrInt132, %cusan_alignMask147, !dbg !79
  %cusan_alignedPtr149 = inttoptr i64 %cusan_alignedPtrInt148 to ptr, !dbg !79
  %cusan_exactSize150 = load i64, ptr %cusan_alignedPtr149, align 8, !dbg !79
  %cusan_bound151 = add i64 %cusan_rawPtrInt132, 8, !dbg !79
  %cusan_sizeBound152 = add i64 %cusan_alignedPtrInt148, %cusan_exactSize150, !dbg !79
  %cusan_isInvalid153 = icmp ugt i64 %cusan_bound151, %cusan_sizeBound152, !dbg !79
  %cusan_accessOff154 = sub i64 %cusan_rawPtrInt132, %cusan_alignedPtrInt148, !dbg !79
  %cusan_isInvalidLeft155 = icmp slt i64 %cusan_accessOff154, 8, !dbg !79
  %cusan_isInvalid156 = or i1 %cusan_isInvalid153, %cusan_isInvalidLeft155, !dbg !79
  %cusan_isInvalidFinal157 = or i1 %cusan_isInvalid156, %cusan_isInvalidPtr131, !dbg !79
  %cusan_isInvalidOrEpoch158 = or i1 %cusan_isInvalidFinal157, %cusan_isEpochInvalidOrPtr142, !dbg !79
  br i1 %cusan_isInvalidOrEpoch158, label %cusan_warn159, label %mem.cont160, !dbg !79, !prof !15

mem.cont160:                                      ; preds = %cusan_warn159, %.loopexit
  %47 = load double, ptr %cusan_rawPtr133, align 8, !dbg !79, !tbaa !18, !cusan_instrumented !13
  %48 = getelementptr inbounds double, ptr %4, i64 %28, !dbg !80
  %cusan_origPtrInt36 = ptrtoint ptr %4 to i64, !dbg !81
  %cusan_gepPtrInt37 = ptrtoint ptr %48 to i64, !dbg !81
  %cusan_isLocalShifted38 = lshr i64 %cusan_origPtrInt36, 48, !dbg !81
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !81
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !81
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !81
  %cusan_tagPart42 = lshr i64 %cusan_origPtrInt36, %cusan_dynOff41, !dbg !81
  %cusan_tag43 = and i64 %cusan_tagPart42, 63, !dbg !81
  %cusan_shiftBaseSize44 = add i64 %cusan_tag43, 3, !dbg !81
  %cusan_leastBits45 = xor i64 %cusan_origPtrInt36, %cusan_gepPtrInt37, !dbg !81
  %cusan_isInvalid46 = lshr i64 %cusan_leastBits45, %cusan_shiftBaseSize44, !dbg !81
  %cusan_isInvalidCmp47 = icmp ugt i64 %cusan_isInvalid46, 0, !dbg !81
  %cusan_isInvalidZExt48 = zext i1 %cusan_isInvalidCmp47 to i64, !dbg !81
  %cusan_isInvalidShifted49 = shl i64 %cusan_isInvalidZExt48, 63, !dbg !81
  %cusan_newGEPInt50 = or i64 %cusan_gepPtrInt37, %cusan_isInvalidShifted49, !dbg !81
  %cusan_newGEP51 = inttoptr i64 %cusan_newGEPInt50 to ptr, !dbg !81
  %cusan_ptrInt161 = ptrtoint ptr %cusan_newGEP51 to i64, !dbg !81
  %cusan_isInvalidPtr162 = icmp uge i64 %cusan_ptrInt161, -9223372036854775808, !dbg !81
  %cusan_rawPtrInt163 = and i64 %cusan_ptrInt161, -1152640029630136321, !dbg !81
  %cusan_rawPtr164 = inttoptr i64 %cusan_rawPtrInt163 to ptr, !dbg !81
  %cusan_isLocalShifted165 = lshr i64 %cusan_ptrInt161, 48, !dbg !81
  %cusan_isLocal166 = and i64 %cusan_isLocalShifted165, 1, !dbg !81
  %cusan_dynOff167 = mul i64 %cusan_isLocal166, 8, !dbg !81
  %cusan_dynOff168 = add i64 %cusan_dynOff167, 41, !dbg !81
  %cusan_ptrEpoch169 = lshr i64 %cusan_ptrInt161, 54, !dbg !81
  %cusan_ptrEpochCast170 = trunc i64 %cusan_ptrEpoch169 to i8, !dbg !81
  %cusan_isEpochInvalid171 = icmp ugt i8 %cusan_ptrEpochCast170, %cusan_epochRem, !dbg !81
  %cusan_isLocali1172 = trunc i64 %cusan_isLocal166 to i1, !dbg !81
  %cusan_isEpochInvalidOrPtr173 = and i1 %cusan_isEpochInvalid171, %cusan_isLocali1172, !dbg !81
  %cusan_tagPart174 = lshr i64 %cusan_ptrInt161, %cusan_dynOff168, !dbg !81
  %cusan_tag175 = and i64 %cusan_tagPart174, 63, !dbg !81
  %cusan_alignMask176 = shl i64 8, %cusan_tag175, !dbg !81
  %cusan_alignMask177 = sub i64 %cusan_alignMask176, 1, !dbg !81
  %cusan_alignMask178 = xor i64 %cusan_alignMask177, -1, !dbg !81
  %cusan_alignedPtrInt179 = and i64 %cusan_rawPtrInt163, %cusan_alignMask178, !dbg !81
  %cusan_alignedPtr180 = inttoptr i64 %cusan_alignedPtrInt179 to ptr, !dbg !81
  %cusan_exactSize181 = load i64, ptr %cusan_alignedPtr180, align 8, !dbg !81
  %cusan_bound182 = add i64 %cusan_rawPtrInt163, 8, !dbg !81
  %cusan_sizeBound183 = add i64 %cusan_alignedPtrInt179, %cusan_exactSize181, !dbg !81
  %cusan_isInvalid184 = icmp ugt i64 %cusan_bound182, %cusan_sizeBound183, !dbg !81
  %cusan_accessOff185 = sub i64 %cusan_rawPtrInt163, %cusan_alignedPtrInt179, !dbg !81
  %cusan_isInvalidLeft186 = icmp slt i64 %cusan_accessOff185, 8, !dbg !81
  %cusan_isInvalid187 = or i1 %cusan_isInvalid184, %cusan_isInvalidLeft186, !dbg !81
  %cusan_isInvalidFinal188 = or i1 %cusan_isInvalid187, %cusan_isInvalidPtr162, !dbg !81
  %cusan_isInvalidOrEpoch189 = or i1 %cusan_isInvalidFinal188, %cusan_isEpochInvalidOrPtr173, !dbg !81
  br i1 %cusan_isInvalidOrEpoch189, label %cusan_warn190, label %mem.cont191, !dbg !81, !prof !15

mem.cont191:                                      ; preds = %cusan_warn190, %mem.cont160
  store double %47, ptr %cusan_rawPtr164, align 8, !dbg !81, !tbaa !18, !cusan_instrumented !13
  %49 = getelementptr inbounds double, ptr %1, i64 %45, !dbg !82
  %cusan_origPtrInt52 = ptrtoint ptr %1 to i64, !dbg !82
  %cusan_gepPtrInt53 = ptrtoint ptr %49 to i64, !dbg !82
  %cusan_isLocalShifted54 = lshr i64 %cusan_origPtrInt52, 48, !dbg !82
  %cusan_isLocal55 = and i64 %cusan_isLocalShifted54, 1, !dbg !82
  %cusan_dynOff56 = mul i64 %cusan_isLocal55, 8, !dbg !82
  %cusan_dynOff57 = add i64 %cusan_dynOff56, 41, !dbg !82
  %cusan_tagPart58 = lshr i64 %cusan_origPtrInt52, %cusan_dynOff57, !dbg !82
  %cusan_tag59 = and i64 %cusan_tagPart58, 63, !dbg !82
  %cusan_shiftBaseSize60 = add i64 %cusan_tag59, 3, !dbg !82
  %cusan_leastBits61 = xor i64 %cusan_origPtrInt52, %cusan_gepPtrInt53, !dbg !82
  %cusan_isInvalid62 = lshr i64 %cusan_leastBits61, %cusan_shiftBaseSize60, !dbg !82
  %cusan_isInvalidCmp63 = icmp ugt i64 %cusan_isInvalid62, 0, !dbg !82
  %cusan_isInvalidZExt64 = zext i1 %cusan_isInvalidCmp63 to i64, !dbg !82
  %cusan_isInvalidShifted65 = shl i64 %cusan_isInvalidZExt64, 63, !dbg !82
  %cusan_newGEPInt66 = or i64 %cusan_gepPtrInt53, %cusan_isInvalidShifted65, !dbg !82
  %cusan_newGEP67 = inttoptr i64 %cusan_newGEPInt66 to ptr, !dbg !82
  %cusan_ptrInt192 = ptrtoint ptr %cusan_newGEP67 to i64, !dbg !82
  %cusan_isInvalidPtr193 = icmp uge i64 %cusan_ptrInt192, -9223372036854775808, !dbg !82
  %cusan_rawPtrInt194 = and i64 %cusan_ptrInt192, -1152640029630136321, !dbg !82
  %cusan_rawPtr195 = inttoptr i64 %cusan_rawPtrInt194 to ptr, !dbg !82
  %cusan_isLocalShifted196 = lshr i64 %cusan_ptrInt192, 48, !dbg !82
  %cusan_isLocal197 = and i64 %cusan_isLocalShifted196, 1, !dbg !82
  %cusan_dynOff198 = mul i64 %cusan_isLocal197, 8, !dbg !82
  %cusan_dynOff199 = add i64 %cusan_dynOff198, 41, !dbg !82
  %cusan_ptrEpoch200 = lshr i64 %cusan_ptrInt192, 54, !dbg !82
  %cusan_ptrEpochCast201 = trunc i64 %cusan_ptrEpoch200 to i8, !dbg !82
  %cusan_isEpochInvalid202 = icmp ugt i8 %cusan_ptrEpochCast201, %cusan_epochRem, !dbg !82
  %cusan_isLocali1203 = trunc i64 %cusan_isLocal197 to i1, !dbg !82
  %cusan_isEpochInvalidOrPtr204 = and i1 %cusan_isEpochInvalid202, %cusan_isLocali1203, !dbg !82
  %cusan_tagPart205 = lshr i64 %cusan_ptrInt192, %cusan_dynOff199, !dbg !82
  %cusan_tag206 = and i64 %cusan_tagPart205, 63, !dbg !82
  %cusan_alignMask207 = shl i64 8, %cusan_tag206, !dbg !82
  %cusan_alignMask208 = sub i64 %cusan_alignMask207, 1, !dbg !82
  %cusan_alignMask209 = xor i64 %cusan_alignMask208, -1, !dbg !82
  %cusan_alignedPtrInt210 = and i64 %cusan_rawPtrInt194, %cusan_alignMask209, !dbg !82
  %cusan_alignedPtr211 = inttoptr i64 %cusan_alignedPtrInt210 to ptr, !dbg !82
  %cusan_exactSize212 = load i64, ptr %cusan_alignedPtr211, align 8, !dbg !82
  %cusan_bound213 = add i64 %cusan_rawPtrInt194, 8, !dbg !82
  %cusan_sizeBound214 = add i64 %cusan_alignedPtrInt210, %cusan_exactSize212, !dbg !82
  %cusan_isInvalid215 = icmp ugt i64 %cusan_bound213, %cusan_sizeBound214, !dbg !82
  %cusan_accessOff216 = sub i64 %cusan_rawPtrInt194, %cusan_alignedPtrInt210, !dbg !82
  %cusan_isInvalidLeft217 = icmp slt i64 %cusan_accessOff216, 8, !dbg !82
  %cusan_isInvalid218 = or i1 %cusan_isInvalid215, %cusan_isInvalidLeft217, !dbg !82
  %cusan_isInvalidFinal219 = or i1 %cusan_isInvalid218, %cusan_isInvalidPtr193, !dbg !82
  %cusan_isInvalidOrEpoch220 = or i1 %cusan_isInvalidFinal219, %cusan_isEpochInvalidOrPtr204, !dbg !82
  br i1 %cusan_isInvalidOrEpoch220, label %cusan_warn221, label %mem.cont222, !dbg !82, !prof !15

mem.cont222:                                      ; preds = %cusan_warn221, %mem.cont191
  %50 = load double, ptr %cusan_rawPtr195, align 8, !dbg !82, !tbaa !18, !cusan_instrumented !13
  %51 = getelementptr inbounds double, ptr %5, i64 %28, !dbg !83
  %cusan_origPtrInt68 = ptrtoint ptr %5 to i64, !dbg !84
  %cusan_gepPtrInt69 = ptrtoint ptr %51 to i64, !dbg !84
  %cusan_isLocalShifted70 = lshr i64 %cusan_origPtrInt68, 48, !dbg !84
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !84
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 8, !dbg !84
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !84
  %cusan_tagPart74 = lshr i64 %cusan_origPtrInt68, %cusan_dynOff73, !dbg !84
  %cusan_tag75 = and i64 %cusan_tagPart74, 63, !dbg !84
  %cusan_shiftBaseSize76 = add i64 %cusan_tag75, 3, !dbg !84
  %cusan_leastBits77 = xor i64 %cusan_origPtrInt68, %cusan_gepPtrInt69, !dbg !84
  %cusan_isInvalid78 = lshr i64 %cusan_leastBits77, %cusan_shiftBaseSize76, !dbg !84
  %cusan_isInvalidCmp79 = icmp ugt i64 %cusan_isInvalid78, 0, !dbg !84
  %cusan_isInvalidZExt80 = zext i1 %cusan_isInvalidCmp79 to i64, !dbg !84
  %cusan_isInvalidShifted81 = shl i64 %cusan_isInvalidZExt80, 63, !dbg !84
  %cusan_newGEPInt82 = or i64 %cusan_gepPtrInt69, %cusan_isInvalidShifted81, !dbg !84
  %cusan_newGEP83 = inttoptr i64 %cusan_newGEPInt82 to ptr, !dbg !84
  %cusan_ptrInt223 = ptrtoint ptr %cusan_newGEP83 to i64, !dbg !84
  %cusan_isInvalidPtr224 = icmp uge i64 %cusan_ptrInt223, -9223372036854775808, !dbg !84
  %cusan_rawPtrInt225 = and i64 %cusan_ptrInt223, -1152640029630136321, !dbg !84
  %cusan_rawPtr226 = inttoptr i64 %cusan_rawPtrInt225 to ptr, !dbg !84
  %cusan_isLocalShifted227 = lshr i64 %cusan_ptrInt223, 48, !dbg !84
  %cusan_isLocal228 = and i64 %cusan_isLocalShifted227, 1, !dbg !84
  %cusan_dynOff229 = mul i64 %cusan_isLocal228, 8, !dbg !84
  %cusan_dynOff230 = add i64 %cusan_dynOff229, 41, !dbg !84
  %cusan_ptrEpoch231 = lshr i64 %cusan_ptrInt223, 54, !dbg !84
  %cusan_ptrEpochCast232 = trunc i64 %cusan_ptrEpoch231 to i8, !dbg !84
  %cusan_isEpochInvalid233 = icmp ugt i8 %cusan_ptrEpochCast232, %cusan_epochRem, !dbg !84
  %cusan_isLocali1234 = trunc i64 %cusan_isLocal228 to i1, !dbg !84
  %cusan_isEpochInvalidOrPtr235 = and i1 %cusan_isEpochInvalid233, %cusan_isLocali1234, !dbg !84
  %cusan_tagPart236 = lshr i64 %cusan_ptrInt223, %cusan_dynOff230, !dbg !84
  %cusan_tag237 = and i64 %cusan_tagPart236, 63, !dbg !84
  %cusan_alignMask238 = shl i64 8, %cusan_tag237, !dbg !84
  %cusan_alignMask239 = sub i64 %cusan_alignMask238, 1, !dbg !84
  %cusan_alignMask240 = xor i64 %cusan_alignMask239, -1, !dbg !84
  %cusan_alignedPtrInt241 = and i64 %cusan_rawPtrInt225, %cusan_alignMask240, !dbg !84
  %cusan_alignedPtr242 = inttoptr i64 %cusan_alignedPtrInt241 to ptr, !dbg !84
  %cusan_exactSize243 = load i64, ptr %cusan_alignedPtr242, align 8, !dbg !84
  %cusan_bound244 = add i64 %cusan_rawPtrInt225, 8, !dbg !84
  %cusan_sizeBound245 = add i64 %cusan_alignedPtrInt241, %cusan_exactSize243, !dbg !84
  %cusan_isInvalid246 = icmp ugt i64 %cusan_bound244, %cusan_sizeBound245, !dbg !84
  %cusan_accessOff247 = sub i64 %cusan_rawPtrInt225, %cusan_alignedPtrInt241, !dbg !84
  %cusan_isInvalidLeft248 = icmp slt i64 %cusan_accessOff247, 8, !dbg !84
  %cusan_isInvalid249 = or i1 %cusan_isInvalid246, %cusan_isInvalidLeft248, !dbg !84
  %cusan_isInvalidFinal250 = or i1 %cusan_isInvalid249, %cusan_isInvalidPtr224, !dbg !84
  %cusan_isInvalidOrEpoch251 = or i1 %cusan_isInvalidFinal250, %cusan_isEpochInvalidOrPtr235, !dbg !84
  br i1 %cusan_isInvalidOrEpoch251, label %cusan_warn252, label %mem.cont253, !dbg !84, !prof !15

mem.cont253:                                      ; preds = %cusan_warn252, %mem.cont222
  store double %50, ptr %cusan_rawPtr226, align 8, !dbg !84, !tbaa !18, !cusan_instrumented !13
  br label %52, !dbg !85

52:                                               ; preds = %mem.cont253, %mem.cont
  ret void, !dbg !86

cusan_warn:                                       ; preds = %7
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !13
  br label %mem.cont, !dbg !57

cusan_warn97:                                     ; preds = %29
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont98

cusan_warn128:                                    ; preds = %32
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !72, !cusan_instrumented !13
  br label %mem.cont129, !dbg !72

cusan_warn159:                                    ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !79, !cusan_instrumented !13
  br label %mem.cont160, !dbg !79

cusan_warn190:                                    ; preds = %mem.cont160
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !81, !cusan_instrumented !13
  br label %mem.cont191, !dbg !81

cusan_warn221:                                    ; preds = %mem.cont191
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !82, !cusan_instrumented !13
  br label %mem.cont222, !dbg !82

cusan_warn252:                                    ; preds = %mem.cont222
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont253, !dbg !84
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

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
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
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
!7 = !DIFile(filename: "ex_particle_CUDA_naive_seq.cu", directory: "/home/john/nvidia/rodinia/cuda/particlefilter")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "findIndexSeq", scope: !7, file: !7, line: 59, type: !12, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 63, column: 15, scope: !11)
!15 = !{!"branch_weights", i32 0, i32 1}
!16 = !DILocation(line: 63, column: 2, scope: !11)
!17 = !DILocation(line: 65, column: 6, scope: !11)
!18 = !{!19, !19, i64 0}
!19 = !{!"double", !20, i64 0}
!20 = !{!"omnipotent char", !21, i64 0}
!21 = !{!"Simple C++ TBAA"}
!22 = !DILocation(line: 65, column: 13, scope: !11)
!23 = !DILocation(line: 63, column: 29, scope: !11)
!24 = distinct !{!24, !16, !25, !26}
!25 = !DILocation(line: 70, column: 2, scope: !11)
!26 = !{!"llvm.loop.mustprogress"}
!27 = !DILocation(line: 71, column: 11, scope: !11)
!28 = !DILocation(line: 0, scope: !11)
!29 = !DILocation(line: 74, column: 1, scope: !11)
!30 = distinct !DISubprogram(name: "findIndexBin", scope: !7, file: !7, line: 75, type: !12, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!31 = !DILocation(line: 77, column: 14, scope: !30)
!32 = !DILocation(line: 80, column: 2, scope: !30)
!33 = !DILocation(line: 82, column: 40, scope: !30)
!34 = !DILocation(line: 82, column: 52, scope: !30)
!35 = !DILocation(line: 82, column: 28, scope: !30)
!36 = !DILocation(line: 83, column: 6, scope: !30)
!37 = !DILocation(line: 83, column: 23, scope: !30)
!38 = !DILocation(line: 85, column: 19, scope: !30)
!39 = !DILocation(line: 87, column: 12, scope: !30)
!40 = !DILocation(line: 87, column: 31, scope: !30)
!41 = !DILocation(line: 89, column: 31, scope: !30)
!42 = !DILocation(line: 91, column: 5, scope: !30)
!43 = !DILocation(line: 0, scope: !30)
!44 = !DILocation(line: 91, column: 11, scope: !30)
!45 = !DILocation(line: 91, column: 28, scope: !30)
!46 = !DILocation(line: 91, column: 37, scope: !30)
!47 = !DILocation(line: 92, column: 17, scope: !30)
!48 = distinct !{!48, !42, !47, !26}
!49 = !DILocation(line: 93, column: 16, scope: !30)
!50 = !DILocation(line: 94, column: 5, scope: !30)
!51 = !DILocation(line: 97, column: 23, scope: !30)
!52 = !DILocation(line: 80, column: 17, scope: !30)
!53 = distinct !{!53, !32, !54, !26}
!54 = !DILocation(line: 101, column: 2, scope: !30)
!55 = !DILocation(line: 103, column: 1, scope: !30)
!56 = distinct !DISubprogram(name: "kernel", scope: !7, file: !7, line: 114, type: !12, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!57 = !DILocation(line: 66, column: 3, scope: !58, inlinedAt: !60)
!58 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !59, file: !59, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!59 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!60 = distinct !DILocation(line: 115, column: 17, scope: !56)
!61 = !DILocation(line: 79, column: 3, scope: !62, inlinedAt: !63)
!62 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !59, file: !59, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!63 = distinct !DILocation(line: 116, column: 10, scope: !56)
!64 = !DILocation(line: 116, column: 21, scope: !56)
!65 = !DILocation(line: 53, column: 3, scope: !66, inlinedAt: !67)
!66 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !59, file: !59, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!67 = distinct !DILocation(line: 116, column: 34, scope: !56)
!68 = !DILocation(line: 116, column: 32, scope: !56)
!69 = !DILocation(line: 118, column: 7, scope: !56)
!70 = !DILocation(line: 123, column: 16, scope: !56)
!71 = !DILocation(line: 123, column: 3, scope: !56)
!72 = !DILocation(line: 124, column: 7, scope: !56)
!73 = !DILocation(line: 124, column: 14, scope: !56)
!74 = !DILocation(line: 123, column: 31, scope: !56)
!75 = distinct !{!75, !71, !76, !26}
!76 = !DILocation(line: 128, column: 3, scope: !56)
!77 = !DILocation(line: 129, column: 12, scope: !56)
!78 = !DILocation(line: 0, scope: !56)
!79 = !DILocation(line: 133, column: 11, scope: !56)
!80 = !DILocation(line: 133, column: 3, scope: !56)
!81 = !DILocation(line: 133, column: 9, scope: !56)
!82 = !DILocation(line: 134, column: 11, scope: !56)
!83 = !DILocation(line: 134, column: 3, scope: !56)
!84 = !DILocation(line: 134, column: 9, scope: !56)
!85 = !DILocation(line: 136, column: 2, scope: !56)
!86 = !DILocation(line: 137, column: 1, scope: !56)
