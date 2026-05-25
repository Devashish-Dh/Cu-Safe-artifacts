; ModuleID = 'needle.dev.ll'
source_filename = "needle.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ20needle_cuda_shared_1PiS_iiiiE4temp = internal unnamed_addr addrspace(3) global [17 x [17 x i32]] undef, align 4
@_ZZ20needle_cuda_shared_1PiS_iiiiE3ref = internal unnamed_addr addrspace(3) global [16 x [16 x i32]] undef, align 4
@_ZZ20needle_cuda_shared_2PiS_iiiiE4temp = internal unnamed_addr addrspace(3) global [17 x [17 x i32]] undef, align 4
@_ZZ20needle_cuda_shared_2PiS_iiiiE3ref = internal unnamed_addr addrspace(3) global [16 x [16 x i32]] undef, align 4
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local noundef i32 @_Z7maximumiii(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !11 {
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
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x
  %6 = add i32 %5, %4
  %7 = add i32 %cusan_tid_x, %6
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y
  %9 = mul i32 %cusan_blk_z, %8
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x
  %11 = add i32 %10, %9
  %12 = add i32 %cusan_blk_x, %11
  %13 = mul i32 %12, %blockSize
  %14 = add i32 %7, %13
  %cusan_epochIdx = urem i32 %14, 524288
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1
  %cusan_epochInc = add i8 %cusan_epochLoad, 1
  %cusan_epochRem = urem i8 %cusan_epochInc, 64
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64
  %15 = add i64 %cusan_lowerV, 1
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288)
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64)
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0
  %cusan_isInvalid = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft
  br i1 %cusan_isInvalid, label %cusan_warn, label %mem.cont, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %16 = tail call i32 @llvm.smax.i32(i32 %0, i32 %1)
  %17 = tail call i32 @llvm.smax.i32(i32 %16, i32 %2), !dbg !16
  ret i32 %17, !dbg !17

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z20needle_cuda_shared_1PiS_iiii(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !18 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !19
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !19
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !19
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !19
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !19
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !19
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !19
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !19
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !19
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !19
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !19
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !19
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !19
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !19
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !19
  %9 = add i32 %8, %7, !dbg !19
  %10 = add i32 %cusan_tid_x, %9, !dbg !19
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !19
  %12 = mul i32 %cusan_blk_z, %11, !dbg !19
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !19
  %14 = add i32 %13, %12, !dbg !19
  %15 = add i32 %cusan_blk_x, %14, !dbg !19
  %16 = mul i32 %15, %blockSize, !dbg !19
  %17 = add i32 %10, %16, !dbg !19
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !19
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !19
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !19
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !19
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !19
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !19
  %18 = add i64 %cusan_lowerV, 1, !dbg !19
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !19
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !19
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !19
  %cusan_isInvalid565 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !19
  br i1 %cusan_isInvalid565, label %cusan_warn, label %mem.cont, !dbg !19, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !19
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !19
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !19
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !19
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %21 = xor i32 %19, -1, !dbg !26
  %22 = add i32 %4, %21, !dbg !26
  %23 = shl nsw i32 %2, 4, !dbg !27
  %24 = mul nsw i32 %23, %22, !dbg !28
  %25 = shl nsw i32 %19, 4, !dbg !29
  %26 = add nsw i32 %24, %25, !dbg !30
  %27 = add nsw i32 %26, %20, !dbg !31
  %28 = add nsw i32 %2, 1, !dbg !32
  %29 = add nsw i32 %28, %27, !dbg !33
  %30 = icmp eq i32 %20, 0, !dbg !34
  br i1 %30, label %31, label %35, !dbg !34

31:                                               ; preds = %mem.cont
  %32 = sext i32 %26 to i64
  %33 = getelementptr inbounds i32, ptr %1, i64 %32
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !35
  %cusan_gepPtrInt = ptrtoint ptr %33 to i64, !dbg !35
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !35
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !35
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !35
  %cusan_dynOff4 = add i64 %cusan_dynOff, 41, !dbg !35
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff4, !dbg !35
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !35
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !35
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !35
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !35
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !35
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !35
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !35
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !35
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !35
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !35
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !35
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !35
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !35
  %cusan_isLocalShifted566 = lshr i64 %cusan_ptrInt, 48, !dbg !35
  %cusan_isLocal567 = and i64 %cusan_isLocalShifted566, 1, !dbg !35
  %cusan_dynOff568 = mul i64 %cusan_isLocal567, 8, !dbg !35
  %cusan_dynOff569 = add i64 %cusan_dynOff568, 41, !dbg !35
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !35
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !35
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !35
  %cusan_isLocali1 = trunc i64 %cusan_isLocal567 to i1, !dbg !35
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !35
  %cusan_tagPart570 = lshr i64 %cusan_ptrInt, %cusan_dynOff569, !dbg !35
  %cusan_tag571 = and i64 %cusan_tagPart570, 63, !dbg !35
  %cusan_alignMask = shl i64 8, %cusan_tag571, !dbg !35
  %cusan_alignMask572 = sub i64 %cusan_alignMask, 1, !dbg !35
  %cusan_alignMask573 = xor i64 %cusan_alignMask572, -1, !dbg !35
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask573, !dbg !35
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !35
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !35
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !35
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !35
  %cusan_isInvalid574 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !35
  %cusan_accessOff575 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !35
  %cusan_isInvalidLeft576 = icmp slt i64 %cusan_accessOff575, 8, !dbg !35
  %cusan_isInvalid577 = or i1 %cusan_isInvalid574, %cusan_isInvalidLeft576, !dbg !35
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid577, %cusan_isInvalidPtr, !dbg !35
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !35
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn578, label %mem.cont579, !dbg !35, !prof !15

mem.cont579:                                      ; preds = %cusan_warn578, %31
  %34 = load i32, ptr %cusan_rawPtr, align 4, !dbg !35, !tbaa !36, !cusan_instrumented !14
  %cusan_isInvalidRight580 = icmp ugt i64 add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !40
  %cusan_isInvalidLeft581 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64)), 0, !dbg !40
  %cusan_isInvalid582 = or i1 %cusan_isInvalidRight580, %cusan_isInvalidLeft581, !dbg !40
  br i1 %cusan_isInvalid582, label %cusan_warn583, label %mem.cont584, !dbg !40, !prof !15

mem.cont584:                                      ; preds = %cusan_warn583, %mem.cont579
  store i32 %34, ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), align 4, !dbg !40, !tbaa !36
  br label %35, !dbg !41

35:                                               ; preds = %mem.cont584, %mem.cont
  %36 = zext nneg i32 %20 to i64
  %37 = sext i32 %29 to i64, !dbg !42
  %38 = getelementptr inbounds i32, ptr %0, i64 %37, !dbg !42
  %cusan_origPtrInt5 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt6 = ptrtoint ptr %38 to i64, !dbg !42
  %cusan_isLocalShifted7 = lshr i64 %cusan_origPtrInt5, 48, !dbg !42
  %cusan_isLocal8 = and i64 %cusan_isLocalShifted7, 1, !dbg !42
  %cusan_dynOff9 = mul i64 %cusan_isLocal8, 8, !dbg !42
  %cusan_dynOff10 = add i64 %cusan_dynOff9, 41, !dbg !42
  %cusan_tagPart11 = lshr i64 %cusan_origPtrInt5, %cusan_dynOff10, !dbg !42
  %cusan_tag12 = and i64 %cusan_tagPart11, 63, !dbg !42
  %cusan_shiftBaseSize13 = add i64 %cusan_tag12, 3, !dbg !42
  %cusan_leastBits14 = xor i64 %cusan_origPtrInt5, %cusan_gepPtrInt6, !dbg !42
  %cusan_isInvalid15 = lshr i64 %cusan_leastBits14, %cusan_shiftBaseSize13, !dbg !42
  %cusan_isInvalidCmp16 = icmp ugt i64 %cusan_isInvalid15, 0, !dbg !42
  %cusan_isInvalidZExt17 = zext i1 %cusan_isInvalidCmp16 to i64, !dbg !42
  %cusan_isInvalidShifted18 = shl i64 %cusan_isInvalidZExt17, 63, !dbg !42
  %cusan_newGEPInt19 = or i64 %cusan_gepPtrInt6, %cusan_isInvalidShifted18, !dbg !42
  %cusan_newGEP20 = inttoptr i64 %cusan_newGEPInt19 to ptr, !dbg !42
  %cusan_ptrInt585 = ptrtoint ptr %cusan_newGEP20 to i64, !dbg !42
  %cusan_isInvalidPtr586 = icmp uge i64 %cusan_ptrInt585, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt587 = and i64 %cusan_ptrInt585, -1152640029630136321, !dbg !42
  %cusan_rawPtr588 = inttoptr i64 %cusan_rawPtrInt587 to ptr, !dbg !42
  %cusan_isLocalShifted589 = lshr i64 %cusan_ptrInt585, 48, !dbg !42
  %cusan_isLocal590 = and i64 %cusan_isLocalShifted589, 1, !dbg !42
  %cusan_dynOff591 = mul i64 %cusan_isLocal590, 8, !dbg !42
  %cusan_dynOff592 = add i64 %cusan_dynOff591, 41, !dbg !42
  %cusan_ptrEpoch593 = lshr i64 %cusan_ptrInt585, 54, !dbg !42
  %cusan_ptrEpochCast594 = trunc i64 %cusan_ptrEpoch593 to i8, !dbg !42
  %cusan_isEpochInvalid595 = icmp ugt i8 %cusan_ptrEpochCast594, %cusan_epochRem, !dbg !42
  %cusan_isLocali1596 = trunc i64 %cusan_isLocal590 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr597 = and i1 %cusan_isEpochInvalid595, %cusan_isLocali1596, !dbg !42
  %cusan_tagPart598 = lshr i64 %cusan_ptrInt585, %cusan_dynOff592, !dbg !42
  %cusan_tag599 = and i64 %cusan_tagPart598, 63, !dbg !42
  %cusan_alignMask600 = shl i64 8, %cusan_tag599, !dbg !42
  %cusan_alignMask601 = sub i64 %cusan_alignMask600, 1, !dbg !42
  %cusan_alignMask602 = xor i64 %cusan_alignMask601, -1, !dbg !42
  %cusan_alignedPtrInt603 = and i64 %cusan_rawPtrInt587, %cusan_alignMask602, !dbg !42
  %cusan_alignedPtr604 = inttoptr i64 %cusan_alignedPtrInt603 to ptr, !dbg !42
  %cusan_exactSize605 = load i64, ptr %cusan_alignedPtr604, align 8, !dbg !42
  %cusan_bound606 = add i64 %cusan_rawPtrInt587, 4, !dbg !42
  %cusan_sizeBound607 = add i64 %cusan_alignedPtrInt603, %cusan_exactSize605, !dbg !42
  %cusan_isInvalid608 = icmp ugt i64 %cusan_bound606, %cusan_sizeBound607, !dbg !42
  %cusan_accessOff609 = sub i64 %cusan_rawPtrInt587, %cusan_alignedPtrInt603, !dbg !42
  %cusan_isInvalidLeft610 = icmp slt i64 %cusan_accessOff609, 8, !dbg !42
  %cusan_isInvalid611 = or i1 %cusan_isInvalid608, %cusan_isInvalidLeft610, !dbg !42
  %cusan_isInvalidFinal612 = or i1 %cusan_isInvalid611, %cusan_isInvalidPtr586, !dbg !42
  %cusan_isInvalidOrEpoch613 = or i1 %cusan_isInvalidFinal612, %cusan_isEpochInvalidOrPtr597, !dbg !42
  br i1 %cusan_isInvalidOrEpoch613, label %cusan_warn614, label %mem.cont615, !dbg !42, !prof !15

mem.cont615:                                      ; preds = %cusan_warn614, %35
  %39 = load i32, ptr %cusan_rawPtr588, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %40 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 0, i64 %36, !dbg !43
  %cusan_lowerV616 = ptrtoint ptr %40 to i64, !dbg !44
  %41 = add i64 %cusan_lowerV616, 4, !dbg !44
  %cusan_isInvalidRight617 = icmp ugt i64 %41, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff618 = sub i64 %cusan_lowerV616, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft619 = icmp slt i64 %cusan_accessOff618, 0, !dbg !44
  %cusan_isInvalid620 = or i1 %cusan_isInvalidRight617, %cusan_isInvalidLeft619, !dbg !44
  br i1 %cusan_isInvalid620, label %cusan_warn621, label %mem.cont622, !dbg !44, !prof !15

mem.cont622:                                      ; preds = %cusan_warn621, %mem.cont615
  store i32 %39, ptr %40, align 4, !dbg !44, !tbaa !36
  %42 = add nsw i32 %29, %2, !dbg !45
  %43 = sext i32 %42 to i64, !dbg !42
  %44 = getelementptr inbounds i32, ptr %0, i64 %43, !dbg !42
  %cusan_origPtrInt21 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt22 = ptrtoint ptr %44 to i64, !dbg !42
  %cusan_isLocalShifted23 = lshr i64 %cusan_origPtrInt21, 48, !dbg !42
  %cusan_isLocal24 = and i64 %cusan_isLocalShifted23, 1, !dbg !42
  %cusan_dynOff25 = mul i64 %cusan_isLocal24, 8, !dbg !42
  %cusan_dynOff26 = add i64 %cusan_dynOff25, 41, !dbg !42
  %cusan_tagPart27 = lshr i64 %cusan_origPtrInt21, %cusan_dynOff26, !dbg !42
  %cusan_tag28 = and i64 %cusan_tagPart27, 63, !dbg !42
  %cusan_shiftBaseSize29 = add i64 %cusan_tag28, 3, !dbg !42
  %cusan_leastBits30 = xor i64 %cusan_origPtrInt21, %cusan_gepPtrInt22, !dbg !42
  %cusan_isInvalid31 = lshr i64 %cusan_leastBits30, %cusan_shiftBaseSize29, !dbg !42
  %cusan_isInvalidCmp32 = icmp ugt i64 %cusan_isInvalid31, 0, !dbg !42
  %cusan_isInvalidZExt33 = zext i1 %cusan_isInvalidCmp32 to i64, !dbg !42
  %cusan_isInvalidShifted34 = shl i64 %cusan_isInvalidZExt33, 63, !dbg !42
  %cusan_newGEPInt35 = or i64 %cusan_gepPtrInt22, %cusan_isInvalidShifted34, !dbg !42
  %cusan_newGEP36 = inttoptr i64 %cusan_newGEPInt35 to ptr, !dbg !42
  %cusan_ptrInt623 = ptrtoint ptr %cusan_newGEP36 to i64, !dbg !42
  %cusan_isInvalidPtr624 = icmp uge i64 %cusan_ptrInt623, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt625 = and i64 %cusan_ptrInt623, -1152640029630136321, !dbg !42
  %cusan_rawPtr626 = inttoptr i64 %cusan_rawPtrInt625 to ptr, !dbg !42
  %cusan_isLocalShifted627 = lshr i64 %cusan_ptrInt623, 48, !dbg !42
  %cusan_isLocal628 = and i64 %cusan_isLocalShifted627, 1, !dbg !42
  %cusan_dynOff629 = mul i64 %cusan_isLocal628, 8, !dbg !42
  %cusan_dynOff630 = add i64 %cusan_dynOff629, 41, !dbg !42
  %cusan_ptrEpoch631 = lshr i64 %cusan_ptrInt623, 54, !dbg !42
  %cusan_ptrEpochCast632 = trunc i64 %cusan_ptrEpoch631 to i8, !dbg !42
  %cusan_isEpochInvalid633 = icmp ugt i8 %cusan_ptrEpochCast632, %cusan_epochRem, !dbg !42
  %cusan_isLocali1634 = trunc i64 %cusan_isLocal628 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr635 = and i1 %cusan_isEpochInvalid633, %cusan_isLocali1634, !dbg !42
  %cusan_tagPart636 = lshr i64 %cusan_ptrInt623, %cusan_dynOff630, !dbg !42
  %cusan_tag637 = and i64 %cusan_tagPart636, 63, !dbg !42
  %cusan_alignMask638 = shl i64 8, %cusan_tag637, !dbg !42
  %cusan_alignMask639 = sub i64 %cusan_alignMask638, 1, !dbg !42
  %cusan_alignMask640 = xor i64 %cusan_alignMask639, -1, !dbg !42
  %cusan_alignedPtrInt641 = and i64 %cusan_rawPtrInt625, %cusan_alignMask640, !dbg !42
  %cusan_alignedPtr642 = inttoptr i64 %cusan_alignedPtrInt641 to ptr, !dbg !42
  %cusan_exactSize643 = load i64, ptr %cusan_alignedPtr642, align 8, !dbg !42
  %cusan_bound644 = add i64 %cusan_rawPtrInt625, 4, !dbg !42
  %cusan_sizeBound645 = add i64 %cusan_alignedPtrInt641, %cusan_exactSize643, !dbg !42
  %cusan_isInvalid646 = icmp ugt i64 %cusan_bound644, %cusan_sizeBound645, !dbg !42
  %cusan_accessOff647 = sub i64 %cusan_rawPtrInt625, %cusan_alignedPtrInt641, !dbg !42
  %cusan_isInvalidLeft648 = icmp slt i64 %cusan_accessOff647, 8, !dbg !42
  %cusan_isInvalid649 = or i1 %cusan_isInvalid646, %cusan_isInvalidLeft648, !dbg !42
  %cusan_isInvalidFinal650 = or i1 %cusan_isInvalid649, %cusan_isInvalidPtr624, !dbg !42
  %cusan_isInvalidOrEpoch651 = or i1 %cusan_isInvalidFinal650, %cusan_isEpochInvalidOrPtr635, !dbg !42
  br i1 %cusan_isInvalidOrEpoch651, label %cusan_warn652, label %mem.cont653, !dbg !42, !prof !15

mem.cont653:                                      ; preds = %cusan_warn652, %mem.cont622
  %45 = load i32, ptr %cusan_rawPtr626, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %46 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 1, i64 %36, !dbg !43
  %cusan_lowerV654 = ptrtoint ptr %46 to i64, !dbg !44
  %47 = add i64 %cusan_lowerV654, 4, !dbg !44
  %cusan_isInvalidRight655 = icmp ugt i64 %47, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff656 = sub i64 %cusan_lowerV654, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft657 = icmp slt i64 %cusan_accessOff656, 0, !dbg !44
  %cusan_isInvalid658 = or i1 %cusan_isInvalidRight655, %cusan_isInvalidLeft657, !dbg !44
  br i1 %cusan_isInvalid658, label %cusan_warn659, label %mem.cont660, !dbg !44, !prof !15

mem.cont660:                                      ; preds = %cusan_warn659, %mem.cont653
  store i32 %45, ptr %46, align 4, !dbg !44, !tbaa !36
  %48 = shl nsw i32 %2, 1, !dbg !46
  %49 = add nsw i32 %29, %48, !dbg !45
  %50 = sext i32 %49 to i64, !dbg !42
  %51 = getelementptr inbounds i32, ptr %0, i64 %50, !dbg !42
  %cusan_origPtrInt37 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt38 = ptrtoint ptr %51 to i64, !dbg !42
  %cusan_isLocalShifted39 = lshr i64 %cusan_origPtrInt37, 48, !dbg !42
  %cusan_isLocal40 = and i64 %cusan_isLocalShifted39, 1, !dbg !42
  %cusan_dynOff41 = mul i64 %cusan_isLocal40, 8, !dbg !42
  %cusan_dynOff42 = add i64 %cusan_dynOff41, 41, !dbg !42
  %cusan_tagPart43 = lshr i64 %cusan_origPtrInt37, %cusan_dynOff42, !dbg !42
  %cusan_tag44 = and i64 %cusan_tagPart43, 63, !dbg !42
  %cusan_shiftBaseSize45 = add i64 %cusan_tag44, 3, !dbg !42
  %cusan_leastBits46 = xor i64 %cusan_origPtrInt37, %cusan_gepPtrInt38, !dbg !42
  %cusan_isInvalid47 = lshr i64 %cusan_leastBits46, %cusan_shiftBaseSize45, !dbg !42
  %cusan_isInvalidCmp48 = icmp ugt i64 %cusan_isInvalid47, 0, !dbg !42
  %cusan_isInvalidZExt49 = zext i1 %cusan_isInvalidCmp48 to i64, !dbg !42
  %cusan_isInvalidShifted50 = shl i64 %cusan_isInvalidZExt49, 63, !dbg !42
  %cusan_newGEPInt51 = or i64 %cusan_gepPtrInt38, %cusan_isInvalidShifted50, !dbg !42
  %cusan_newGEP52 = inttoptr i64 %cusan_newGEPInt51 to ptr, !dbg !42
  %cusan_ptrInt661 = ptrtoint ptr %cusan_newGEP52 to i64, !dbg !42
  %cusan_isInvalidPtr662 = icmp uge i64 %cusan_ptrInt661, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt663 = and i64 %cusan_ptrInt661, -1152640029630136321, !dbg !42
  %cusan_rawPtr664 = inttoptr i64 %cusan_rawPtrInt663 to ptr, !dbg !42
  %cusan_isLocalShifted665 = lshr i64 %cusan_ptrInt661, 48, !dbg !42
  %cusan_isLocal666 = and i64 %cusan_isLocalShifted665, 1, !dbg !42
  %cusan_dynOff667 = mul i64 %cusan_isLocal666, 8, !dbg !42
  %cusan_dynOff668 = add i64 %cusan_dynOff667, 41, !dbg !42
  %cusan_ptrEpoch669 = lshr i64 %cusan_ptrInt661, 54, !dbg !42
  %cusan_ptrEpochCast670 = trunc i64 %cusan_ptrEpoch669 to i8, !dbg !42
  %cusan_isEpochInvalid671 = icmp ugt i8 %cusan_ptrEpochCast670, %cusan_epochRem, !dbg !42
  %cusan_isLocali1672 = trunc i64 %cusan_isLocal666 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr673 = and i1 %cusan_isEpochInvalid671, %cusan_isLocali1672, !dbg !42
  %cusan_tagPart674 = lshr i64 %cusan_ptrInt661, %cusan_dynOff668, !dbg !42
  %cusan_tag675 = and i64 %cusan_tagPart674, 63, !dbg !42
  %cusan_alignMask676 = shl i64 8, %cusan_tag675, !dbg !42
  %cusan_alignMask677 = sub i64 %cusan_alignMask676, 1, !dbg !42
  %cusan_alignMask678 = xor i64 %cusan_alignMask677, -1, !dbg !42
  %cusan_alignedPtrInt679 = and i64 %cusan_rawPtrInt663, %cusan_alignMask678, !dbg !42
  %cusan_alignedPtr680 = inttoptr i64 %cusan_alignedPtrInt679 to ptr, !dbg !42
  %cusan_exactSize681 = load i64, ptr %cusan_alignedPtr680, align 8, !dbg !42
  %cusan_bound682 = add i64 %cusan_rawPtrInt663, 4, !dbg !42
  %cusan_sizeBound683 = add i64 %cusan_alignedPtrInt679, %cusan_exactSize681, !dbg !42
  %cusan_isInvalid684 = icmp ugt i64 %cusan_bound682, %cusan_sizeBound683, !dbg !42
  %cusan_accessOff685 = sub i64 %cusan_rawPtrInt663, %cusan_alignedPtrInt679, !dbg !42
  %cusan_isInvalidLeft686 = icmp slt i64 %cusan_accessOff685, 8, !dbg !42
  %cusan_isInvalid687 = or i1 %cusan_isInvalid684, %cusan_isInvalidLeft686, !dbg !42
  %cusan_isInvalidFinal688 = or i1 %cusan_isInvalid687, %cusan_isInvalidPtr662, !dbg !42
  %cusan_isInvalidOrEpoch689 = or i1 %cusan_isInvalidFinal688, %cusan_isEpochInvalidOrPtr673, !dbg !42
  br i1 %cusan_isInvalidOrEpoch689, label %cusan_warn690, label %mem.cont691, !dbg !42, !prof !15

mem.cont691:                                      ; preds = %cusan_warn690, %mem.cont660
  %52 = load i32, ptr %cusan_rawPtr664, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %53 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 2, i64 %36, !dbg !43
  %cusan_lowerV692 = ptrtoint ptr %53 to i64, !dbg !44
  %54 = add i64 %cusan_lowerV692, 4, !dbg !44
  %cusan_isInvalidRight693 = icmp ugt i64 %54, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff694 = sub i64 %cusan_lowerV692, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft695 = icmp slt i64 %cusan_accessOff694, 0, !dbg !44
  %cusan_isInvalid696 = or i1 %cusan_isInvalidRight693, %cusan_isInvalidLeft695, !dbg !44
  br i1 %cusan_isInvalid696, label %cusan_warn697, label %mem.cont698, !dbg !44, !prof !15

mem.cont698:                                      ; preds = %cusan_warn697, %mem.cont691
  store i32 %52, ptr %53, align 4, !dbg !44, !tbaa !36
  %55 = mul nsw i32 %2, 3, !dbg !46
  %56 = add nsw i32 %29, %55, !dbg !45
  %57 = sext i32 %56 to i64, !dbg !42
  %58 = getelementptr inbounds i32, ptr %0, i64 %57, !dbg !42
  %cusan_origPtrInt53 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt54 = ptrtoint ptr %58 to i64, !dbg !42
  %cusan_isLocalShifted55 = lshr i64 %cusan_origPtrInt53, 48, !dbg !42
  %cusan_isLocal56 = and i64 %cusan_isLocalShifted55, 1, !dbg !42
  %cusan_dynOff57 = mul i64 %cusan_isLocal56, 8, !dbg !42
  %cusan_dynOff58 = add i64 %cusan_dynOff57, 41, !dbg !42
  %cusan_tagPart59 = lshr i64 %cusan_origPtrInt53, %cusan_dynOff58, !dbg !42
  %cusan_tag60 = and i64 %cusan_tagPart59, 63, !dbg !42
  %cusan_shiftBaseSize61 = add i64 %cusan_tag60, 3, !dbg !42
  %cusan_leastBits62 = xor i64 %cusan_origPtrInt53, %cusan_gepPtrInt54, !dbg !42
  %cusan_isInvalid63 = lshr i64 %cusan_leastBits62, %cusan_shiftBaseSize61, !dbg !42
  %cusan_isInvalidCmp64 = icmp ugt i64 %cusan_isInvalid63, 0, !dbg !42
  %cusan_isInvalidZExt65 = zext i1 %cusan_isInvalidCmp64 to i64, !dbg !42
  %cusan_isInvalidShifted66 = shl i64 %cusan_isInvalidZExt65, 63, !dbg !42
  %cusan_newGEPInt67 = or i64 %cusan_gepPtrInt54, %cusan_isInvalidShifted66, !dbg !42
  %cusan_newGEP68 = inttoptr i64 %cusan_newGEPInt67 to ptr, !dbg !42
  %cusan_ptrInt699 = ptrtoint ptr %cusan_newGEP68 to i64, !dbg !42
  %cusan_isInvalidPtr700 = icmp uge i64 %cusan_ptrInt699, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt701 = and i64 %cusan_ptrInt699, -1152640029630136321, !dbg !42
  %cusan_rawPtr702 = inttoptr i64 %cusan_rawPtrInt701 to ptr, !dbg !42
  %cusan_isLocalShifted703 = lshr i64 %cusan_ptrInt699, 48, !dbg !42
  %cusan_isLocal704 = and i64 %cusan_isLocalShifted703, 1, !dbg !42
  %cusan_dynOff705 = mul i64 %cusan_isLocal704, 8, !dbg !42
  %cusan_dynOff706 = add i64 %cusan_dynOff705, 41, !dbg !42
  %cusan_ptrEpoch707 = lshr i64 %cusan_ptrInt699, 54, !dbg !42
  %cusan_ptrEpochCast708 = trunc i64 %cusan_ptrEpoch707 to i8, !dbg !42
  %cusan_isEpochInvalid709 = icmp ugt i8 %cusan_ptrEpochCast708, %cusan_epochRem, !dbg !42
  %cusan_isLocali1710 = trunc i64 %cusan_isLocal704 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr711 = and i1 %cusan_isEpochInvalid709, %cusan_isLocali1710, !dbg !42
  %cusan_tagPart712 = lshr i64 %cusan_ptrInt699, %cusan_dynOff706, !dbg !42
  %cusan_tag713 = and i64 %cusan_tagPart712, 63, !dbg !42
  %cusan_alignMask714 = shl i64 8, %cusan_tag713, !dbg !42
  %cusan_alignMask715 = sub i64 %cusan_alignMask714, 1, !dbg !42
  %cusan_alignMask716 = xor i64 %cusan_alignMask715, -1, !dbg !42
  %cusan_alignedPtrInt717 = and i64 %cusan_rawPtrInt701, %cusan_alignMask716, !dbg !42
  %cusan_alignedPtr718 = inttoptr i64 %cusan_alignedPtrInt717 to ptr, !dbg !42
  %cusan_exactSize719 = load i64, ptr %cusan_alignedPtr718, align 8, !dbg !42
  %cusan_bound720 = add i64 %cusan_rawPtrInt701, 4, !dbg !42
  %cusan_sizeBound721 = add i64 %cusan_alignedPtrInt717, %cusan_exactSize719, !dbg !42
  %cusan_isInvalid722 = icmp ugt i64 %cusan_bound720, %cusan_sizeBound721, !dbg !42
  %cusan_accessOff723 = sub i64 %cusan_rawPtrInt701, %cusan_alignedPtrInt717, !dbg !42
  %cusan_isInvalidLeft724 = icmp slt i64 %cusan_accessOff723, 8, !dbg !42
  %cusan_isInvalid725 = or i1 %cusan_isInvalid722, %cusan_isInvalidLeft724, !dbg !42
  %cusan_isInvalidFinal726 = or i1 %cusan_isInvalid725, %cusan_isInvalidPtr700, !dbg !42
  %cusan_isInvalidOrEpoch727 = or i1 %cusan_isInvalidFinal726, %cusan_isEpochInvalidOrPtr711, !dbg !42
  br i1 %cusan_isInvalidOrEpoch727, label %cusan_warn728, label %mem.cont729, !dbg !42, !prof !15

mem.cont729:                                      ; preds = %cusan_warn728, %mem.cont698
  %59 = load i32, ptr %cusan_rawPtr702, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %60 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 3, i64 %36, !dbg !43
  %cusan_lowerV730 = ptrtoint ptr %60 to i64, !dbg !44
  %61 = add i64 %cusan_lowerV730, 4, !dbg !44
  %cusan_isInvalidRight731 = icmp ugt i64 %61, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff732 = sub i64 %cusan_lowerV730, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft733 = icmp slt i64 %cusan_accessOff732, 0, !dbg !44
  %cusan_isInvalid734 = or i1 %cusan_isInvalidRight731, %cusan_isInvalidLeft733, !dbg !44
  br i1 %cusan_isInvalid734, label %cusan_warn735, label %mem.cont736, !dbg !44, !prof !15

mem.cont736:                                      ; preds = %cusan_warn735, %mem.cont729
  store i32 %59, ptr %60, align 4, !dbg !44, !tbaa !36
  %62 = shl nsw i32 %2, 2, !dbg !46
  %63 = add nsw i32 %29, %62, !dbg !45
  %64 = sext i32 %63 to i64, !dbg !42
  %65 = getelementptr inbounds i32, ptr %0, i64 %64, !dbg !42
  %cusan_origPtrInt69 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt70 = ptrtoint ptr %65 to i64, !dbg !42
  %cusan_isLocalShifted71 = lshr i64 %cusan_origPtrInt69, 48, !dbg !42
  %cusan_isLocal72 = and i64 %cusan_isLocalShifted71, 1, !dbg !42
  %cusan_dynOff73 = mul i64 %cusan_isLocal72, 8, !dbg !42
  %cusan_dynOff74 = add i64 %cusan_dynOff73, 41, !dbg !42
  %cusan_tagPart75 = lshr i64 %cusan_origPtrInt69, %cusan_dynOff74, !dbg !42
  %cusan_tag76 = and i64 %cusan_tagPart75, 63, !dbg !42
  %cusan_shiftBaseSize77 = add i64 %cusan_tag76, 3, !dbg !42
  %cusan_leastBits78 = xor i64 %cusan_origPtrInt69, %cusan_gepPtrInt70, !dbg !42
  %cusan_isInvalid79 = lshr i64 %cusan_leastBits78, %cusan_shiftBaseSize77, !dbg !42
  %cusan_isInvalidCmp80 = icmp ugt i64 %cusan_isInvalid79, 0, !dbg !42
  %cusan_isInvalidZExt81 = zext i1 %cusan_isInvalidCmp80 to i64, !dbg !42
  %cusan_isInvalidShifted82 = shl i64 %cusan_isInvalidZExt81, 63, !dbg !42
  %cusan_newGEPInt83 = or i64 %cusan_gepPtrInt70, %cusan_isInvalidShifted82, !dbg !42
  %cusan_newGEP84 = inttoptr i64 %cusan_newGEPInt83 to ptr, !dbg !42
  %cusan_ptrInt737 = ptrtoint ptr %cusan_newGEP84 to i64, !dbg !42
  %cusan_isInvalidPtr738 = icmp uge i64 %cusan_ptrInt737, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt739 = and i64 %cusan_ptrInt737, -1152640029630136321, !dbg !42
  %cusan_rawPtr740 = inttoptr i64 %cusan_rawPtrInt739 to ptr, !dbg !42
  %cusan_isLocalShifted741 = lshr i64 %cusan_ptrInt737, 48, !dbg !42
  %cusan_isLocal742 = and i64 %cusan_isLocalShifted741, 1, !dbg !42
  %cusan_dynOff743 = mul i64 %cusan_isLocal742, 8, !dbg !42
  %cusan_dynOff744 = add i64 %cusan_dynOff743, 41, !dbg !42
  %cusan_ptrEpoch745 = lshr i64 %cusan_ptrInt737, 54, !dbg !42
  %cusan_ptrEpochCast746 = trunc i64 %cusan_ptrEpoch745 to i8, !dbg !42
  %cusan_isEpochInvalid747 = icmp ugt i8 %cusan_ptrEpochCast746, %cusan_epochRem, !dbg !42
  %cusan_isLocali1748 = trunc i64 %cusan_isLocal742 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr749 = and i1 %cusan_isEpochInvalid747, %cusan_isLocali1748, !dbg !42
  %cusan_tagPart750 = lshr i64 %cusan_ptrInt737, %cusan_dynOff744, !dbg !42
  %cusan_tag751 = and i64 %cusan_tagPart750, 63, !dbg !42
  %cusan_alignMask752 = shl i64 8, %cusan_tag751, !dbg !42
  %cusan_alignMask753 = sub i64 %cusan_alignMask752, 1, !dbg !42
  %cusan_alignMask754 = xor i64 %cusan_alignMask753, -1, !dbg !42
  %cusan_alignedPtrInt755 = and i64 %cusan_rawPtrInt739, %cusan_alignMask754, !dbg !42
  %cusan_alignedPtr756 = inttoptr i64 %cusan_alignedPtrInt755 to ptr, !dbg !42
  %cusan_exactSize757 = load i64, ptr %cusan_alignedPtr756, align 8, !dbg !42
  %cusan_bound758 = add i64 %cusan_rawPtrInt739, 4, !dbg !42
  %cusan_sizeBound759 = add i64 %cusan_alignedPtrInt755, %cusan_exactSize757, !dbg !42
  %cusan_isInvalid760 = icmp ugt i64 %cusan_bound758, %cusan_sizeBound759, !dbg !42
  %cusan_accessOff761 = sub i64 %cusan_rawPtrInt739, %cusan_alignedPtrInt755, !dbg !42
  %cusan_isInvalidLeft762 = icmp slt i64 %cusan_accessOff761, 8, !dbg !42
  %cusan_isInvalid763 = or i1 %cusan_isInvalid760, %cusan_isInvalidLeft762, !dbg !42
  %cusan_isInvalidFinal764 = or i1 %cusan_isInvalid763, %cusan_isInvalidPtr738, !dbg !42
  %cusan_isInvalidOrEpoch765 = or i1 %cusan_isInvalidFinal764, %cusan_isEpochInvalidOrPtr749, !dbg !42
  br i1 %cusan_isInvalidOrEpoch765, label %cusan_warn766, label %mem.cont767, !dbg !42, !prof !15

mem.cont767:                                      ; preds = %cusan_warn766, %mem.cont736
  %66 = load i32, ptr %cusan_rawPtr740, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %67 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 4, i64 %36, !dbg !43
  %cusan_lowerV768 = ptrtoint ptr %67 to i64, !dbg !44
  %68 = add i64 %cusan_lowerV768, 4, !dbg !44
  %cusan_isInvalidRight769 = icmp ugt i64 %68, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff770 = sub i64 %cusan_lowerV768, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft771 = icmp slt i64 %cusan_accessOff770, 0, !dbg !44
  %cusan_isInvalid772 = or i1 %cusan_isInvalidRight769, %cusan_isInvalidLeft771, !dbg !44
  br i1 %cusan_isInvalid772, label %cusan_warn773, label %mem.cont774, !dbg !44, !prof !15

mem.cont774:                                      ; preds = %cusan_warn773, %mem.cont767
  store i32 %66, ptr %67, align 4, !dbg !44, !tbaa !36
  %69 = mul nsw i32 %2, 5, !dbg !46
  %70 = add nsw i32 %29, %69, !dbg !45
  %71 = sext i32 %70 to i64, !dbg !42
  %72 = getelementptr inbounds i32, ptr %0, i64 %71, !dbg !42
  %cusan_origPtrInt85 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt86 = ptrtoint ptr %72 to i64, !dbg !42
  %cusan_isLocalShifted87 = lshr i64 %cusan_origPtrInt85, 48, !dbg !42
  %cusan_isLocal88 = and i64 %cusan_isLocalShifted87, 1, !dbg !42
  %cusan_dynOff89 = mul i64 %cusan_isLocal88, 8, !dbg !42
  %cusan_dynOff90 = add i64 %cusan_dynOff89, 41, !dbg !42
  %cusan_tagPart91 = lshr i64 %cusan_origPtrInt85, %cusan_dynOff90, !dbg !42
  %cusan_tag92 = and i64 %cusan_tagPart91, 63, !dbg !42
  %cusan_shiftBaseSize93 = add i64 %cusan_tag92, 3, !dbg !42
  %cusan_leastBits94 = xor i64 %cusan_origPtrInt85, %cusan_gepPtrInt86, !dbg !42
  %cusan_isInvalid95 = lshr i64 %cusan_leastBits94, %cusan_shiftBaseSize93, !dbg !42
  %cusan_isInvalidCmp96 = icmp ugt i64 %cusan_isInvalid95, 0, !dbg !42
  %cusan_isInvalidZExt97 = zext i1 %cusan_isInvalidCmp96 to i64, !dbg !42
  %cusan_isInvalidShifted98 = shl i64 %cusan_isInvalidZExt97, 63, !dbg !42
  %cusan_newGEPInt99 = or i64 %cusan_gepPtrInt86, %cusan_isInvalidShifted98, !dbg !42
  %cusan_newGEP100 = inttoptr i64 %cusan_newGEPInt99 to ptr, !dbg !42
  %cusan_ptrInt775 = ptrtoint ptr %cusan_newGEP100 to i64, !dbg !42
  %cusan_isInvalidPtr776 = icmp uge i64 %cusan_ptrInt775, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt777 = and i64 %cusan_ptrInt775, -1152640029630136321, !dbg !42
  %cusan_rawPtr778 = inttoptr i64 %cusan_rawPtrInt777 to ptr, !dbg !42
  %cusan_isLocalShifted779 = lshr i64 %cusan_ptrInt775, 48, !dbg !42
  %cusan_isLocal780 = and i64 %cusan_isLocalShifted779, 1, !dbg !42
  %cusan_dynOff781 = mul i64 %cusan_isLocal780, 8, !dbg !42
  %cusan_dynOff782 = add i64 %cusan_dynOff781, 41, !dbg !42
  %cusan_ptrEpoch783 = lshr i64 %cusan_ptrInt775, 54, !dbg !42
  %cusan_ptrEpochCast784 = trunc i64 %cusan_ptrEpoch783 to i8, !dbg !42
  %cusan_isEpochInvalid785 = icmp ugt i8 %cusan_ptrEpochCast784, %cusan_epochRem, !dbg !42
  %cusan_isLocali1786 = trunc i64 %cusan_isLocal780 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr787 = and i1 %cusan_isEpochInvalid785, %cusan_isLocali1786, !dbg !42
  %cusan_tagPart788 = lshr i64 %cusan_ptrInt775, %cusan_dynOff782, !dbg !42
  %cusan_tag789 = and i64 %cusan_tagPart788, 63, !dbg !42
  %cusan_alignMask790 = shl i64 8, %cusan_tag789, !dbg !42
  %cusan_alignMask791 = sub i64 %cusan_alignMask790, 1, !dbg !42
  %cusan_alignMask792 = xor i64 %cusan_alignMask791, -1, !dbg !42
  %cusan_alignedPtrInt793 = and i64 %cusan_rawPtrInt777, %cusan_alignMask792, !dbg !42
  %cusan_alignedPtr794 = inttoptr i64 %cusan_alignedPtrInt793 to ptr, !dbg !42
  %cusan_exactSize795 = load i64, ptr %cusan_alignedPtr794, align 8, !dbg !42
  %cusan_bound796 = add i64 %cusan_rawPtrInt777, 4, !dbg !42
  %cusan_sizeBound797 = add i64 %cusan_alignedPtrInt793, %cusan_exactSize795, !dbg !42
  %cusan_isInvalid798 = icmp ugt i64 %cusan_bound796, %cusan_sizeBound797, !dbg !42
  %cusan_accessOff799 = sub i64 %cusan_rawPtrInt777, %cusan_alignedPtrInt793, !dbg !42
  %cusan_isInvalidLeft800 = icmp slt i64 %cusan_accessOff799, 8, !dbg !42
  %cusan_isInvalid801 = or i1 %cusan_isInvalid798, %cusan_isInvalidLeft800, !dbg !42
  %cusan_isInvalidFinal802 = or i1 %cusan_isInvalid801, %cusan_isInvalidPtr776, !dbg !42
  %cusan_isInvalidOrEpoch803 = or i1 %cusan_isInvalidFinal802, %cusan_isEpochInvalidOrPtr787, !dbg !42
  br i1 %cusan_isInvalidOrEpoch803, label %cusan_warn804, label %mem.cont805, !dbg !42, !prof !15

mem.cont805:                                      ; preds = %cusan_warn804, %mem.cont774
  %73 = load i32, ptr %cusan_rawPtr778, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %74 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 5, i64 %36, !dbg !43
  %cusan_lowerV806 = ptrtoint ptr %74 to i64, !dbg !44
  %75 = add i64 %cusan_lowerV806, 4, !dbg !44
  %cusan_isInvalidRight807 = icmp ugt i64 %75, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff808 = sub i64 %cusan_lowerV806, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft809 = icmp slt i64 %cusan_accessOff808, 0, !dbg !44
  %cusan_isInvalid810 = or i1 %cusan_isInvalidRight807, %cusan_isInvalidLeft809, !dbg !44
  br i1 %cusan_isInvalid810, label %cusan_warn811, label %mem.cont812, !dbg !44, !prof !15

mem.cont812:                                      ; preds = %cusan_warn811, %mem.cont805
  store i32 %73, ptr %74, align 4, !dbg !44, !tbaa !36
  %76 = mul nsw i32 %2, 6, !dbg !46
  %77 = add nsw i32 %29, %76, !dbg !45
  %78 = sext i32 %77 to i64, !dbg !42
  %79 = getelementptr inbounds i32, ptr %0, i64 %78, !dbg !42
  %cusan_origPtrInt101 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt102 = ptrtoint ptr %79 to i64, !dbg !42
  %cusan_isLocalShifted103 = lshr i64 %cusan_origPtrInt101, 48, !dbg !42
  %cusan_isLocal104 = and i64 %cusan_isLocalShifted103, 1, !dbg !42
  %cusan_dynOff105 = mul i64 %cusan_isLocal104, 8, !dbg !42
  %cusan_dynOff106 = add i64 %cusan_dynOff105, 41, !dbg !42
  %cusan_tagPart107 = lshr i64 %cusan_origPtrInt101, %cusan_dynOff106, !dbg !42
  %cusan_tag108 = and i64 %cusan_tagPart107, 63, !dbg !42
  %cusan_shiftBaseSize109 = add i64 %cusan_tag108, 3, !dbg !42
  %cusan_leastBits110 = xor i64 %cusan_origPtrInt101, %cusan_gepPtrInt102, !dbg !42
  %cusan_isInvalid111 = lshr i64 %cusan_leastBits110, %cusan_shiftBaseSize109, !dbg !42
  %cusan_isInvalidCmp112 = icmp ugt i64 %cusan_isInvalid111, 0, !dbg !42
  %cusan_isInvalidZExt113 = zext i1 %cusan_isInvalidCmp112 to i64, !dbg !42
  %cusan_isInvalidShifted114 = shl i64 %cusan_isInvalidZExt113, 63, !dbg !42
  %cusan_newGEPInt115 = or i64 %cusan_gepPtrInt102, %cusan_isInvalidShifted114, !dbg !42
  %cusan_newGEP116 = inttoptr i64 %cusan_newGEPInt115 to ptr, !dbg !42
  %cusan_ptrInt813 = ptrtoint ptr %cusan_newGEP116 to i64, !dbg !42
  %cusan_isInvalidPtr814 = icmp uge i64 %cusan_ptrInt813, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt815 = and i64 %cusan_ptrInt813, -1152640029630136321, !dbg !42
  %cusan_rawPtr816 = inttoptr i64 %cusan_rawPtrInt815 to ptr, !dbg !42
  %cusan_isLocalShifted817 = lshr i64 %cusan_ptrInt813, 48, !dbg !42
  %cusan_isLocal818 = and i64 %cusan_isLocalShifted817, 1, !dbg !42
  %cusan_dynOff819 = mul i64 %cusan_isLocal818, 8, !dbg !42
  %cusan_dynOff820 = add i64 %cusan_dynOff819, 41, !dbg !42
  %cusan_ptrEpoch821 = lshr i64 %cusan_ptrInt813, 54, !dbg !42
  %cusan_ptrEpochCast822 = trunc i64 %cusan_ptrEpoch821 to i8, !dbg !42
  %cusan_isEpochInvalid823 = icmp ugt i8 %cusan_ptrEpochCast822, %cusan_epochRem, !dbg !42
  %cusan_isLocali1824 = trunc i64 %cusan_isLocal818 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr825 = and i1 %cusan_isEpochInvalid823, %cusan_isLocali1824, !dbg !42
  %cusan_tagPart826 = lshr i64 %cusan_ptrInt813, %cusan_dynOff820, !dbg !42
  %cusan_tag827 = and i64 %cusan_tagPart826, 63, !dbg !42
  %cusan_alignMask828 = shl i64 8, %cusan_tag827, !dbg !42
  %cusan_alignMask829 = sub i64 %cusan_alignMask828, 1, !dbg !42
  %cusan_alignMask830 = xor i64 %cusan_alignMask829, -1, !dbg !42
  %cusan_alignedPtrInt831 = and i64 %cusan_rawPtrInt815, %cusan_alignMask830, !dbg !42
  %cusan_alignedPtr832 = inttoptr i64 %cusan_alignedPtrInt831 to ptr, !dbg !42
  %cusan_exactSize833 = load i64, ptr %cusan_alignedPtr832, align 8, !dbg !42
  %cusan_bound834 = add i64 %cusan_rawPtrInt815, 4, !dbg !42
  %cusan_sizeBound835 = add i64 %cusan_alignedPtrInt831, %cusan_exactSize833, !dbg !42
  %cusan_isInvalid836 = icmp ugt i64 %cusan_bound834, %cusan_sizeBound835, !dbg !42
  %cusan_accessOff837 = sub i64 %cusan_rawPtrInt815, %cusan_alignedPtrInt831, !dbg !42
  %cusan_isInvalidLeft838 = icmp slt i64 %cusan_accessOff837, 8, !dbg !42
  %cusan_isInvalid839 = or i1 %cusan_isInvalid836, %cusan_isInvalidLeft838, !dbg !42
  %cusan_isInvalidFinal840 = or i1 %cusan_isInvalid839, %cusan_isInvalidPtr814, !dbg !42
  %cusan_isInvalidOrEpoch841 = or i1 %cusan_isInvalidFinal840, %cusan_isEpochInvalidOrPtr825, !dbg !42
  br i1 %cusan_isInvalidOrEpoch841, label %cusan_warn842, label %mem.cont843, !dbg !42, !prof !15

mem.cont843:                                      ; preds = %cusan_warn842, %mem.cont812
  %80 = load i32, ptr %cusan_rawPtr816, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %81 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 6, i64 %36, !dbg !43
  %cusan_lowerV844 = ptrtoint ptr %81 to i64, !dbg !44
  %82 = add i64 %cusan_lowerV844, 4, !dbg !44
  %cusan_isInvalidRight845 = icmp ugt i64 %82, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff846 = sub i64 %cusan_lowerV844, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft847 = icmp slt i64 %cusan_accessOff846, 0, !dbg !44
  %cusan_isInvalid848 = or i1 %cusan_isInvalidRight845, %cusan_isInvalidLeft847, !dbg !44
  br i1 %cusan_isInvalid848, label %cusan_warn849, label %mem.cont850, !dbg !44, !prof !15

mem.cont850:                                      ; preds = %cusan_warn849, %mem.cont843
  store i32 %80, ptr %81, align 4, !dbg !44, !tbaa !36
  %83 = mul nsw i32 %2, 7, !dbg !46
  %84 = add nsw i32 %29, %83, !dbg !45
  %85 = sext i32 %84 to i64, !dbg !42
  %86 = getelementptr inbounds i32, ptr %0, i64 %85, !dbg !42
  %cusan_origPtrInt117 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt118 = ptrtoint ptr %86 to i64, !dbg !42
  %cusan_isLocalShifted119 = lshr i64 %cusan_origPtrInt117, 48, !dbg !42
  %cusan_isLocal120 = and i64 %cusan_isLocalShifted119, 1, !dbg !42
  %cusan_dynOff121 = mul i64 %cusan_isLocal120, 8, !dbg !42
  %cusan_dynOff122 = add i64 %cusan_dynOff121, 41, !dbg !42
  %cusan_tagPart123 = lshr i64 %cusan_origPtrInt117, %cusan_dynOff122, !dbg !42
  %cusan_tag124 = and i64 %cusan_tagPart123, 63, !dbg !42
  %cusan_shiftBaseSize125 = add i64 %cusan_tag124, 3, !dbg !42
  %cusan_leastBits126 = xor i64 %cusan_origPtrInt117, %cusan_gepPtrInt118, !dbg !42
  %cusan_isInvalid127 = lshr i64 %cusan_leastBits126, %cusan_shiftBaseSize125, !dbg !42
  %cusan_isInvalidCmp128 = icmp ugt i64 %cusan_isInvalid127, 0, !dbg !42
  %cusan_isInvalidZExt129 = zext i1 %cusan_isInvalidCmp128 to i64, !dbg !42
  %cusan_isInvalidShifted130 = shl i64 %cusan_isInvalidZExt129, 63, !dbg !42
  %cusan_newGEPInt131 = or i64 %cusan_gepPtrInt118, %cusan_isInvalidShifted130, !dbg !42
  %cusan_newGEP132 = inttoptr i64 %cusan_newGEPInt131 to ptr, !dbg !42
  %cusan_ptrInt851 = ptrtoint ptr %cusan_newGEP132 to i64, !dbg !42
  %cusan_isInvalidPtr852 = icmp uge i64 %cusan_ptrInt851, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt853 = and i64 %cusan_ptrInt851, -1152640029630136321, !dbg !42
  %cusan_rawPtr854 = inttoptr i64 %cusan_rawPtrInt853 to ptr, !dbg !42
  %cusan_isLocalShifted855 = lshr i64 %cusan_ptrInt851, 48, !dbg !42
  %cusan_isLocal856 = and i64 %cusan_isLocalShifted855, 1, !dbg !42
  %cusan_dynOff857 = mul i64 %cusan_isLocal856, 8, !dbg !42
  %cusan_dynOff858 = add i64 %cusan_dynOff857, 41, !dbg !42
  %cusan_ptrEpoch859 = lshr i64 %cusan_ptrInt851, 54, !dbg !42
  %cusan_ptrEpochCast860 = trunc i64 %cusan_ptrEpoch859 to i8, !dbg !42
  %cusan_isEpochInvalid861 = icmp ugt i8 %cusan_ptrEpochCast860, %cusan_epochRem, !dbg !42
  %cusan_isLocali1862 = trunc i64 %cusan_isLocal856 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr863 = and i1 %cusan_isEpochInvalid861, %cusan_isLocali1862, !dbg !42
  %cusan_tagPart864 = lshr i64 %cusan_ptrInt851, %cusan_dynOff858, !dbg !42
  %cusan_tag865 = and i64 %cusan_tagPart864, 63, !dbg !42
  %cusan_alignMask866 = shl i64 8, %cusan_tag865, !dbg !42
  %cusan_alignMask867 = sub i64 %cusan_alignMask866, 1, !dbg !42
  %cusan_alignMask868 = xor i64 %cusan_alignMask867, -1, !dbg !42
  %cusan_alignedPtrInt869 = and i64 %cusan_rawPtrInt853, %cusan_alignMask868, !dbg !42
  %cusan_alignedPtr870 = inttoptr i64 %cusan_alignedPtrInt869 to ptr, !dbg !42
  %cusan_exactSize871 = load i64, ptr %cusan_alignedPtr870, align 8, !dbg !42
  %cusan_bound872 = add i64 %cusan_rawPtrInt853, 4, !dbg !42
  %cusan_sizeBound873 = add i64 %cusan_alignedPtrInt869, %cusan_exactSize871, !dbg !42
  %cusan_isInvalid874 = icmp ugt i64 %cusan_bound872, %cusan_sizeBound873, !dbg !42
  %cusan_accessOff875 = sub i64 %cusan_rawPtrInt853, %cusan_alignedPtrInt869, !dbg !42
  %cusan_isInvalidLeft876 = icmp slt i64 %cusan_accessOff875, 8, !dbg !42
  %cusan_isInvalid877 = or i1 %cusan_isInvalid874, %cusan_isInvalidLeft876, !dbg !42
  %cusan_isInvalidFinal878 = or i1 %cusan_isInvalid877, %cusan_isInvalidPtr852, !dbg !42
  %cusan_isInvalidOrEpoch879 = or i1 %cusan_isInvalidFinal878, %cusan_isEpochInvalidOrPtr863, !dbg !42
  br i1 %cusan_isInvalidOrEpoch879, label %cusan_warn880, label %mem.cont881, !dbg !42, !prof !15

mem.cont881:                                      ; preds = %cusan_warn880, %mem.cont850
  %87 = load i32, ptr %cusan_rawPtr854, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %88 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 7, i64 %36, !dbg !43
  %cusan_lowerV882 = ptrtoint ptr %88 to i64, !dbg !44
  %89 = add i64 %cusan_lowerV882, 4, !dbg !44
  %cusan_isInvalidRight883 = icmp ugt i64 %89, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff884 = sub i64 %cusan_lowerV882, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft885 = icmp slt i64 %cusan_accessOff884, 0, !dbg !44
  %cusan_isInvalid886 = or i1 %cusan_isInvalidRight883, %cusan_isInvalidLeft885, !dbg !44
  br i1 %cusan_isInvalid886, label %cusan_warn887, label %mem.cont888, !dbg !44, !prof !15

mem.cont888:                                      ; preds = %cusan_warn887, %mem.cont881
  store i32 %87, ptr %88, align 4, !dbg !44, !tbaa !36
  %90 = shl nsw i32 %2, 3, !dbg !46
  %91 = add nsw i32 %29, %90, !dbg !45
  %92 = sext i32 %91 to i64, !dbg !42
  %93 = getelementptr inbounds i32, ptr %0, i64 %92, !dbg !42
  %cusan_origPtrInt133 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt134 = ptrtoint ptr %93 to i64, !dbg !42
  %cusan_isLocalShifted135 = lshr i64 %cusan_origPtrInt133, 48, !dbg !42
  %cusan_isLocal136 = and i64 %cusan_isLocalShifted135, 1, !dbg !42
  %cusan_dynOff137 = mul i64 %cusan_isLocal136, 8, !dbg !42
  %cusan_dynOff138 = add i64 %cusan_dynOff137, 41, !dbg !42
  %cusan_tagPart139 = lshr i64 %cusan_origPtrInt133, %cusan_dynOff138, !dbg !42
  %cusan_tag140 = and i64 %cusan_tagPart139, 63, !dbg !42
  %cusan_shiftBaseSize141 = add i64 %cusan_tag140, 3, !dbg !42
  %cusan_leastBits142 = xor i64 %cusan_origPtrInt133, %cusan_gepPtrInt134, !dbg !42
  %cusan_isInvalid143 = lshr i64 %cusan_leastBits142, %cusan_shiftBaseSize141, !dbg !42
  %cusan_isInvalidCmp144 = icmp ugt i64 %cusan_isInvalid143, 0, !dbg !42
  %cusan_isInvalidZExt145 = zext i1 %cusan_isInvalidCmp144 to i64, !dbg !42
  %cusan_isInvalidShifted146 = shl i64 %cusan_isInvalidZExt145, 63, !dbg !42
  %cusan_newGEPInt147 = or i64 %cusan_gepPtrInt134, %cusan_isInvalidShifted146, !dbg !42
  %cusan_newGEP148 = inttoptr i64 %cusan_newGEPInt147 to ptr, !dbg !42
  %cusan_ptrInt889 = ptrtoint ptr %cusan_newGEP148 to i64, !dbg !42
  %cusan_isInvalidPtr890 = icmp uge i64 %cusan_ptrInt889, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt891 = and i64 %cusan_ptrInt889, -1152640029630136321, !dbg !42
  %cusan_rawPtr892 = inttoptr i64 %cusan_rawPtrInt891 to ptr, !dbg !42
  %cusan_isLocalShifted893 = lshr i64 %cusan_ptrInt889, 48, !dbg !42
  %cusan_isLocal894 = and i64 %cusan_isLocalShifted893, 1, !dbg !42
  %cusan_dynOff895 = mul i64 %cusan_isLocal894, 8, !dbg !42
  %cusan_dynOff896 = add i64 %cusan_dynOff895, 41, !dbg !42
  %cusan_ptrEpoch897 = lshr i64 %cusan_ptrInt889, 54, !dbg !42
  %cusan_ptrEpochCast898 = trunc i64 %cusan_ptrEpoch897 to i8, !dbg !42
  %cusan_isEpochInvalid899 = icmp ugt i8 %cusan_ptrEpochCast898, %cusan_epochRem, !dbg !42
  %cusan_isLocali1900 = trunc i64 %cusan_isLocal894 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr901 = and i1 %cusan_isEpochInvalid899, %cusan_isLocali1900, !dbg !42
  %cusan_tagPart902 = lshr i64 %cusan_ptrInt889, %cusan_dynOff896, !dbg !42
  %cusan_tag903 = and i64 %cusan_tagPart902, 63, !dbg !42
  %cusan_alignMask904 = shl i64 8, %cusan_tag903, !dbg !42
  %cusan_alignMask905 = sub i64 %cusan_alignMask904, 1, !dbg !42
  %cusan_alignMask906 = xor i64 %cusan_alignMask905, -1, !dbg !42
  %cusan_alignedPtrInt907 = and i64 %cusan_rawPtrInt891, %cusan_alignMask906, !dbg !42
  %cusan_alignedPtr908 = inttoptr i64 %cusan_alignedPtrInt907 to ptr, !dbg !42
  %cusan_exactSize909 = load i64, ptr %cusan_alignedPtr908, align 8, !dbg !42
  %cusan_bound910 = add i64 %cusan_rawPtrInt891, 4, !dbg !42
  %cusan_sizeBound911 = add i64 %cusan_alignedPtrInt907, %cusan_exactSize909, !dbg !42
  %cusan_isInvalid912 = icmp ugt i64 %cusan_bound910, %cusan_sizeBound911, !dbg !42
  %cusan_accessOff913 = sub i64 %cusan_rawPtrInt891, %cusan_alignedPtrInt907, !dbg !42
  %cusan_isInvalidLeft914 = icmp slt i64 %cusan_accessOff913, 8, !dbg !42
  %cusan_isInvalid915 = or i1 %cusan_isInvalid912, %cusan_isInvalidLeft914, !dbg !42
  %cusan_isInvalidFinal916 = or i1 %cusan_isInvalid915, %cusan_isInvalidPtr890, !dbg !42
  %cusan_isInvalidOrEpoch917 = or i1 %cusan_isInvalidFinal916, %cusan_isEpochInvalidOrPtr901, !dbg !42
  br i1 %cusan_isInvalidOrEpoch917, label %cusan_warn918, label %mem.cont919, !dbg !42, !prof !15

mem.cont919:                                      ; preds = %cusan_warn918, %mem.cont888
  %94 = load i32, ptr %cusan_rawPtr892, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %95 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 8, i64 %36, !dbg !43
  %cusan_lowerV920 = ptrtoint ptr %95 to i64, !dbg !44
  %96 = add i64 %cusan_lowerV920, 4, !dbg !44
  %cusan_isInvalidRight921 = icmp ugt i64 %96, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff922 = sub i64 %cusan_lowerV920, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft923 = icmp slt i64 %cusan_accessOff922, 0, !dbg !44
  %cusan_isInvalid924 = or i1 %cusan_isInvalidRight921, %cusan_isInvalidLeft923, !dbg !44
  br i1 %cusan_isInvalid924, label %cusan_warn925, label %mem.cont926, !dbg !44, !prof !15

mem.cont926:                                      ; preds = %cusan_warn925, %mem.cont919
  store i32 %94, ptr %95, align 4, !dbg !44, !tbaa !36
  %97 = mul nsw i32 %2, 9, !dbg !46
  %98 = add nsw i32 %29, %97, !dbg !45
  %99 = sext i32 %98 to i64, !dbg !42
  %100 = getelementptr inbounds i32, ptr %0, i64 %99, !dbg !42
  %cusan_origPtrInt149 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt150 = ptrtoint ptr %100 to i64, !dbg !42
  %cusan_isLocalShifted151 = lshr i64 %cusan_origPtrInt149, 48, !dbg !42
  %cusan_isLocal152 = and i64 %cusan_isLocalShifted151, 1, !dbg !42
  %cusan_dynOff153 = mul i64 %cusan_isLocal152, 8, !dbg !42
  %cusan_dynOff154 = add i64 %cusan_dynOff153, 41, !dbg !42
  %cusan_tagPart155 = lshr i64 %cusan_origPtrInt149, %cusan_dynOff154, !dbg !42
  %cusan_tag156 = and i64 %cusan_tagPart155, 63, !dbg !42
  %cusan_shiftBaseSize157 = add i64 %cusan_tag156, 3, !dbg !42
  %cusan_leastBits158 = xor i64 %cusan_origPtrInt149, %cusan_gepPtrInt150, !dbg !42
  %cusan_isInvalid159 = lshr i64 %cusan_leastBits158, %cusan_shiftBaseSize157, !dbg !42
  %cusan_isInvalidCmp160 = icmp ugt i64 %cusan_isInvalid159, 0, !dbg !42
  %cusan_isInvalidZExt161 = zext i1 %cusan_isInvalidCmp160 to i64, !dbg !42
  %cusan_isInvalidShifted162 = shl i64 %cusan_isInvalidZExt161, 63, !dbg !42
  %cusan_newGEPInt163 = or i64 %cusan_gepPtrInt150, %cusan_isInvalidShifted162, !dbg !42
  %cusan_newGEP164 = inttoptr i64 %cusan_newGEPInt163 to ptr, !dbg !42
  %cusan_ptrInt927 = ptrtoint ptr %cusan_newGEP164 to i64, !dbg !42
  %cusan_isInvalidPtr928 = icmp uge i64 %cusan_ptrInt927, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt929 = and i64 %cusan_ptrInt927, -1152640029630136321, !dbg !42
  %cusan_rawPtr930 = inttoptr i64 %cusan_rawPtrInt929 to ptr, !dbg !42
  %cusan_isLocalShifted931 = lshr i64 %cusan_ptrInt927, 48, !dbg !42
  %cusan_isLocal932 = and i64 %cusan_isLocalShifted931, 1, !dbg !42
  %cusan_dynOff933 = mul i64 %cusan_isLocal932, 8, !dbg !42
  %cusan_dynOff934 = add i64 %cusan_dynOff933, 41, !dbg !42
  %cusan_ptrEpoch935 = lshr i64 %cusan_ptrInt927, 54, !dbg !42
  %cusan_ptrEpochCast936 = trunc i64 %cusan_ptrEpoch935 to i8, !dbg !42
  %cusan_isEpochInvalid937 = icmp ugt i8 %cusan_ptrEpochCast936, %cusan_epochRem, !dbg !42
  %cusan_isLocali1938 = trunc i64 %cusan_isLocal932 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr939 = and i1 %cusan_isEpochInvalid937, %cusan_isLocali1938, !dbg !42
  %cusan_tagPart940 = lshr i64 %cusan_ptrInt927, %cusan_dynOff934, !dbg !42
  %cusan_tag941 = and i64 %cusan_tagPart940, 63, !dbg !42
  %cusan_alignMask942 = shl i64 8, %cusan_tag941, !dbg !42
  %cusan_alignMask943 = sub i64 %cusan_alignMask942, 1, !dbg !42
  %cusan_alignMask944 = xor i64 %cusan_alignMask943, -1, !dbg !42
  %cusan_alignedPtrInt945 = and i64 %cusan_rawPtrInt929, %cusan_alignMask944, !dbg !42
  %cusan_alignedPtr946 = inttoptr i64 %cusan_alignedPtrInt945 to ptr, !dbg !42
  %cusan_exactSize947 = load i64, ptr %cusan_alignedPtr946, align 8, !dbg !42
  %cusan_bound948 = add i64 %cusan_rawPtrInt929, 4, !dbg !42
  %cusan_sizeBound949 = add i64 %cusan_alignedPtrInt945, %cusan_exactSize947, !dbg !42
  %cusan_isInvalid950 = icmp ugt i64 %cusan_bound948, %cusan_sizeBound949, !dbg !42
  %cusan_accessOff951 = sub i64 %cusan_rawPtrInt929, %cusan_alignedPtrInt945, !dbg !42
  %cusan_isInvalidLeft952 = icmp slt i64 %cusan_accessOff951, 8, !dbg !42
  %cusan_isInvalid953 = or i1 %cusan_isInvalid950, %cusan_isInvalidLeft952, !dbg !42
  %cusan_isInvalidFinal954 = or i1 %cusan_isInvalid953, %cusan_isInvalidPtr928, !dbg !42
  %cusan_isInvalidOrEpoch955 = or i1 %cusan_isInvalidFinal954, %cusan_isEpochInvalidOrPtr939, !dbg !42
  br i1 %cusan_isInvalidOrEpoch955, label %cusan_warn956, label %mem.cont957, !dbg !42, !prof !15

mem.cont957:                                      ; preds = %cusan_warn956, %mem.cont926
  %101 = load i32, ptr %cusan_rawPtr930, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %102 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 9, i64 %36, !dbg !43
  %cusan_lowerV958 = ptrtoint ptr %102 to i64, !dbg !44
  %103 = add i64 %cusan_lowerV958, 4, !dbg !44
  %cusan_isInvalidRight959 = icmp ugt i64 %103, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff960 = sub i64 %cusan_lowerV958, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft961 = icmp slt i64 %cusan_accessOff960, 0, !dbg !44
  %cusan_isInvalid962 = or i1 %cusan_isInvalidRight959, %cusan_isInvalidLeft961, !dbg !44
  br i1 %cusan_isInvalid962, label %cusan_warn963, label %mem.cont964, !dbg !44, !prof !15

mem.cont964:                                      ; preds = %cusan_warn963, %mem.cont957
  store i32 %101, ptr %102, align 4, !dbg !44, !tbaa !36
  %104 = mul nsw i32 %2, 10, !dbg !46
  %105 = add nsw i32 %29, %104, !dbg !45
  %106 = sext i32 %105 to i64, !dbg !42
  %107 = getelementptr inbounds i32, ptr %0, i64 %106, !dbg !42
  %cusan_origPtrInt165 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt166 = ptrtoint ptr %107 to i64, !dbg !42
  %cusan_isLocalShifted167 = lshr i64 %cusan_origPtrInt165, 48, !dbg !42
  %cusan_isLocal168 = and i64 %cusan_isLocalShifted167, 1, !dbg !42
  %cusan_dynOff169 = mul i64 %cusan_isLocal168, 8, !dbg !42
  %cusan_dynOff170 = add i64 %cusan_dynOff169, 41, !dbg !42
  %cusan_tagPart171 = lshr i64 %cusan_origPtrInt165, %cusan_dynOff170, !dbg !42
  %cusan_tag172 = and i64 %cusan_tagPart171, 63, !dbg !42
  %cusan_shiftBaseSize173 = add i64 %cusan_tag172, 3, !dbg !42
  %cusan_leastBits174 = xor i64 %cusan_origPtrInt165, %cusan_gepPtrInt166, !dbg !42
  %cusan_isInvalid175 = lshr i64 %cusan_leastBits174, %cusan_shiftBaseSize173, !dbg !42
  %cusan_isInvalidCmp176 = icmp ugt i64 %cusan_isInvalid175, 0, !dbg !42
  %cusan_isInvalidZExt177 = zext i1 %cusan_isInvalidCmp176 to i64, !dbg !42
  %cusan_isInvalidShifted178 = shl i64 %cusan_isInvalidZExt177, 63, !dbg !42
  %cusan_newGEPInt179 = or i64 %cusan_gepPtrInt166, %cusan_isInvalidShifted178, !dbg !42
  %cusan_newGEP180 = inttoptr i64 %cusan_newGEPInt179 to ptr, !dbg !42
  %cusan_ptrInt965 = ptrtoint ptr %cusan_newGEP180 to i64, !dbg !42
  %cusan_isInvalidPtr966 = icmp uge i64 %cusan_ptrInt965, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt967 = and i64 %cusan_ptrInt965, -1152640029630136321, !dbg !42
  %cusan_rawPtr968 = inttoptr i64 %cusan_rawPtrInt967 to ptr, !dbg !42
  %cusan_isLocalShifted969 = lshr i64 %cusan_ptrInt965, 48, !dbg !42
  %cusan_isLocal970 = and i64 %cusan_isLocalShifted969, 1, !dbg !42
  %cusan_dynOff971 = mul i64 %cusan_isLocal970, 8, !dbg !42
  %cusan_dynOff972 = add i64 %cusan_dynOff971, 41, !dbg !42
  %cusan_ptrEpoch973 = lshr i64 %cusan_ptrInt965, 54, !dbg !42
  %cusan_ptrEpochCast974 = trunc i64 %cusan_ptrEpoch973 to i8, !dbg !42
  %cusan_isEpochInvalid975 = icmp ugt i8 %cusan_ptrEpochCast974, %cusan_epochRem, !dbg !42
  %cusan_isLocali1976 = trunc i64 %cusan_isLocal970 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr977 = and i1 %cusan_isEpochInvalid975, %cusan_isLocali1976, !dbg !42
  %cusan_tagPart978 = lshr i64 %cusan_ptrInt965, %cusan_dynOff972, !dbg !42
  %cusan_tag979 = and i64 %cusan_tagPart978, 63, !dbg !42
  %cusan_alignMask980 = shl i64 8, %cusan_tag979, !dbg !42
  %cusan_alignMask981 = sub i64 %cusan_alignMask980, 1, !dbg !42
  %cusan_alignMask982 = xor i64 %cusan_alignMask981, -1, !dbg !42
  %cusan_alignedPtrInt983 = and i64 %cusan_rawPtrInt967, %cusan_alignMask982, !dbg !42
  %cusan_alignedPtr984 = inttoptr i64 %cusan_alignedPtrInt983 to ptr, !dbg !42
  %cusan_exactSize985 = load i64, ptr %cusan_alignedPtr984, align 8, !dbg !42
  %cusan_bound986 = add i64 %cusan_rawPtrInt967, 4, !dbg !42
  %cusan_sizeBound987 = add i64 %cusan_alignedPtrInt983, %cusan_exactSize985, !dbg !42
  %cusan_isInvalid988 = icmp ugt i64 %cusan_bound986, %cusan_sizeBound987, !dbg !42
  %cusan_accessOff989 = sub i64 %cusan_rawPtrInt967, %cusan_alignedPtrInt983, !dbg !42
  %cusan_isInvalidLeft990 = icmp slt i64 %cusan_accessOff989, 8, !dbg !42
  %cusan_isInvalid991 = or i1 %cusan_isInvalid988, %cusan_isInvalidLeft990, !dbg !42
  %cusan_isInvalidFinal992 = or i1 %cusan_isInvalid991, %cusan_isInvalidPtr966, !dbg !42
  %cusan_isInvalidOrEpoch993 = or i1 %cusan_isInvalidFinal992, %cusan_isEpochInvalidOrPtr977, !dbg !42
  br i1 %cusan_isInvalidOrEpoch993, label %cusan_warn994, label %mem.cont995, !dbg !42, !prof !15

mem.cont995:                                      ; preds = %cusan_warn994, %mem.cont964
  %108 = load i32, ptr %cusan_rawPtr968, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %109 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 10, i64 %36, !dbg !43
  %cusan_lowerV996 = ptrtoint ptr %109 to i64, !dbg !44
  %110 = add i64 %cusan_lowerV996, 4, !dbg !44
  %cusan_isInvalidRight997 = icmp ugt i64 %110, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff998 = sub i64 %cusan_lowerV996, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft999 = icmp slt i64 %cusan_accessOff998, 0, !dbg !44
  %cusan_isInvalid1000 = or i1 %cusan_isInvalidRight997, %cusan_isInvalidLeft999, !dbg !44
  br i1 %cusan_isInvalid1000, label %cusan_warn1001, label %mem.cont1002, !dbg !44, !prof !15

mem.cont1002:                                     ; preds = %cusan_warn1001, %mem.cont995
  store i32 %108, ptr %109, align 4, !dbg !44, !tbaa !36
  %111 = mul nsw i32 %2, 11, !dbg !46
  %112 = add nsw i32 %29, %111, !dbg !45
  %113 = sext i32 %112 to i64, !dbg !42
  %114 = getelementptr inbounds i32, ptr %0, i64 %113, !dbg !42
  %cusan_origPtrInt181 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt182 = ptrtoint ptr %114 to i64, !dbg !42
  %cusan_isLocalShifted183 = lshr i64 %cusan_origPtrInt181, 48, !dbg !42
  %cusan_isLocal184 = and i64 %cusan_isLocalShifted183, 1, !dbg !42
  %cusan_dynOff185 = mul i64 %cusan_isLocal184, 8, !dbg !42
  %cusan_dynOff186 = add i64 %cusan_dynOff185, 41, !dbg !42
  %cusan_tagPart187 = lshr i64 %cusan_origPtrInt181, %cusan_dynOff186, !dbg !42
  %cusan_tag188 = and i64 %cusan_tagPart187, 63, !dbg !42
  %cusan_shiftBaseSize189 = add i64 %cusan_tag188, 3, !dbg !42
  %cusan_leastBits190 = xor i64 %cusan_origPtrInt181, %cusan_gepPtrInt182, !dbg !42
  %cusan_isInvalid191 = lshr i64 %cusan_leastBits190, %cusan_shiftBaseSize189, !dbg !42
  %cusan_isInvalidCmp192 = icmp ugt i64 %cusan_isInvalid191, 0, !dbg !42
  %cusan_isInvalidZExt193 = zext i1 %cusan_isInvalidCmp192 to i64, !dbg !42
  %cusan_isInvalidShifted194 = shl i64 %cusan_isInvalidZExt193, 63, !dbg !42
  %cusan_newGEPInt195 = or i64 %cusan_gepPtrInt182, %cusan_isInvalidShifted194, !dbg !42
  %cusan_newGEP196 = inttoptr i64 %cusan_newGEPInt195 to ptr, !dbg !42
  %cusan_ptrInt1003 = ptrtoint ptr %cusan_newGEP196 to i64, !dbg !42
  %cusan_isInvalidPtr1004 = icmp uge i64 %cusan_ptrInt1003, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt1005 = and i64 %cusan_ptrInt1003, -1152640029630136321, !dbg !42
  %cusan_rawPtr1006 = inttoptr i64 %cusan_rawPtrInt1005 to ptr, !dbg !42
  %cusan_isLocalShifted1007 = lshr i64 %cusan_ptrInt1003, 48, !dbg !42
  %cusan_isLocal1008 = and i64 %cusan_isLocalShifted1007, 1, !dbg !42
  %cusan_dynOff1009 = mul i64 %cusan_isLocal1008, 8, !dbg !42
  %cusan_dynOff1010 = add i64 %cusan_dynOff1009, 41, !dbg !42
  %cusan_ptrEpoch1011 = lshr i64 %cusan_ptrInt1003, 54, !dbg !42
  %cusan_ptrEpochCast1012 = trunc i64 %cusan_ptrEpoch1011 to i8, !dbg !42
  %cusan_isEpochInvalid1013 = icmp ugt i8 %cusan_ptrEpochCast1012, %cusan_epochRem, !dbg !42
  %cusan_isLocali11014 = trunc i64 %cusan_isLocal1008 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr1015 = and i1 %cusan_isEpochInvalid1013, %cusan_isLocali11014, !dbg !42
  %cusan_tagPart1016 = lshr i64 %cusan_ptrInt1003, %cusan_dynOff1010, !dbg !42
  %cusan_tag1017 = and i64 %cusan_tagPart1016, 63, !dbg !42
  %cusan_alignMask1018 = shl i64 8, %cusan_tag1017, !dbg !42
  %cusan_alignMask1019 = sub i64 %cusan_alignMask1018, 1, !dbg !42
  %cusan_alignMask1020 = xor i64 %cusan_alignMask1019, -1, !dbg !42
  %cusan_alignedPtrInt1021 = and i64 %cusan_rawPtrInt1005, %cusan_alignMask1020, !dbg !42
  %cusan_alignedPtr1022 = inttoptr i64 %cusan_alignedPtrInt1021 to ptr, !dbg !42
  %cusan_exactSize1023 = load i64, ptr %cusan_alignedPtr1022, align 8, !dbg !42
  %cusan_bound1024 = add i64 %cusan_rawPtrInt1005, 4, !dbg !42
  %cusan_sizeBound1025 = add i64 %cusan_alignedPtrInt1021, %cusan_exactSize1023, !dbg !42
  %cusan_isInvalid1026 = icmp ugt i64 %cusan_bound1024, %cusan_sizeBound1025, !dbg !42
  %cusan_accessOff1027 = sub i64 %cusan_rawPtrInt1005, %cusan_alignedPtrInt1021, !dbg !42
  %cusan_isInvalidLeft1028 = icmp slt i64 %cusan_accessOff1027, 8, !dbg !42
  %cusan_isInvalid1029 = or i1 %cusan_isInvalid1026, %cusan_isInvalidLeft1028, !dbg !42
  %cusan_isInvalidFinal1030 = or i1 %cusan_isInvalid1029, %cusan_isInvalidPtr1004, !dbg !42
  %cusan_isInvalidOrEpoch1031 = or i1 %cusan_isInvalidFinal1030, %cusan_isEpochInvalidOrPtr1015, !dbg !42
  br i1 %cusan_isInvalidOrEpoch1031, label %cusan_warn1032, label %mem.cont1033, !dbg !42, !prof !15

mem.cont1033:                                     ; preds = %cusan_warn1032, %mem.cont1002
  %115 = load i32, ptr %cusan_rawPtr1006, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %116 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 11, i64 %36, !dbg !43
  %cusan_lowerV1034 = ptrtoint ptr %116 to i64, !dbg !44
  %117 = add i64 %cusan_lowerV1034, 4, !dbg !44
  %cusan_isInvalidRight1035 = icmp ugt i64 %117, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff1036 = sub i64 %cusan_lowerV1034, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft1037 = icmp slt i64 %cusan_accessOff1036, 0, !dbg !44
  %cusan_isInvalid1038 = or i1 %cusan_isInvalidRight1035, %cusan_isInvalidLeft1037, !dbg !44
  br i1 %cusan_isInvalid1038, label %cusan_warn1039, label %mem.cont1040, !dbg !44, !prof !15

mem.cont1040:                                     ; preds = %cusan_warn1039, %mem.cont1033
  store i32 %115, ptr %116, align 4, !dbg !44, !tbaa !36
  %118 = mul nsw i32 %2, 12, !dbg !46
  %119 = add nsw i32 %29, %118, !dbg !45
  %120 = sext i32 %119 to i64, !dbg !42
  %121 = getelementptr inbounds i32, ptr %0, i64 %120, !dbg !42
  %cusan_origPtrInt197 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt198 = ptrtoint ptr %121 to i64, !dbg !42
  %cusan_isLocalShifted199 = lshr i64 %cusan_origPtrInt197, 48, !dbg !42
  %cusan_isLocal200 = and i64 %cusan_isLocalShifted199, 1, !dbg !42
  %cusan_dynOff201 = mul i64 %cusan_isLocal200, 8, !dbg !42
  %cusan_dynOff202 = add i64 %cusan_dynOff201, 41, !dbg !42
  %cusan_tagPart203 = lshr i64 %cusan_origPtrInt197, %cusan_dynOff202, !dbg !42
  %cusan_tag204 = and i64 %cusan_tagPart203, 63, !dbg !42
  %cusan_shiftBaseSize205 = add i64 %cusan_tag204, 3, !dbg !42
  %cusan_leastBits206 = xor i64 %cusan_origPtrInt197, %cusan_gepPtrInt198, !dbg !42
  %cusan_isInvalid207 = lshr i64 %cusan_leastBits206, %cusan_shiftBaseSize205, !dbg !42
  %cusan_isInvalidCmp208 = icmp ugt i64 %cusan_isInvalid207, 0, !dbg !42
  %cusan_isInvalidZExt209 = zext i1 %cusan_isInvalidCmp208 to i64, !dbg !42
  %cusan_isInvalidShifted210 = shl i64 %cusan_isInvalidZExt209, 63, !dbg !42
  %cusan_newGEPInt211 = or i64 %cusan_gepPtrInt198, %cusan_isInvalidShifted210, !dbg !42
  %cusan_newGEP212 = inttoptr i64 %cusan_newGEPInt211 to ptr, !dbg !42
  %cusan_ptrInt1041 = ptrtoint ptr %cusan_newGEP212 to i64, !dbg !42
  %cusan_isInvalidPtr1042 = icmp uge i64 %cusan_ptrInt1041, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt1043 = and i64 %cusan_ptrInt1041, -1152640029630136321, !dbg !42
  %cusan_rawPtr1044 = inttoptr i64 %cusan_rawPtrInt1043 to ptr, !dbg !42
  %cusan_isLocalShifted1045 = lshr i64 %cusan_ptrInt1041, 48, !dbg !42
  %cusan_isLocal1046 = and i64 %cusan_isLocalShifted1045, 1, !dbg !42
  %cusan_dynOff1047 = mul i64 %cusan_isLocal1046, 8, !dbg !42
  %cusan_dynOff1048 = add i64 %cusan_dynOff1047, 41, !dbg !42
  %cusan_ptrEpoch1049 = lshr i64 %cusan_ptrInt1041, 54, !dbg !42
  %cusan_ptrEpochCast1050 = trunc i64 %cusan_ptrEpoch1049 to i8, !dbg !42
  %cusan_isEpochInvalid1051 = icmp ugt i8 %cusan_ptrEpochCast1050, %cusan_epochRem, !dbg !42
  %cusan_isLocali11052 = trunc i64 %cusan_isLocal1046 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr1053 = and i1 %cusan_isEpochInvalid1051, %cusan_isLocali11052, !dbg !42
  %cusan_tagPart1054 = lshr i64 %cusan_ptrInt1041, %cusan_dynOff1048, !dbg !42
  %cusan_tag1055 = and i64 %cusan_tagPart1054, 63, !dbg !42
  %cusan_alignMask1056 = shl i64 8, %cusan_tag1055, !dbg !42
  %cusan_alignMask1057 = sub i64 %cusan_alignMask1056, 1, !dbg !42
  %cusan_alignMask1058 = xor i64 %cusan_alignMask1057, -1, !dbg !42
  %cusan_alignedPtrInt1059 = and i64 %cusan_rawPtrInt1043, %cusan_alignMask1058, !dbg !42
  %cusan_alignedPtr1060 = inttoptr i64 %cusan_alignedPtrInt1059 to ptr, !dbg !42
  %cusan_exactSize1061 = load i64, ptr %cusan_alignedPtr1060, align 8, !dbg !42
  %cusan_bound1062 = add i64 %cusan_rawPtrInt1043, 4, !dbg !42
  %cusan_sizeBound1063 = add i64 %cusan_alignedPtrInt1059, %cusan_exactSize1061, !dbg !42
  %cusan_isInvalid1064 = icmp ugt i64 %cusan_bound1062, %cusan_sizeBound1063, !dbg !42
  %cusan_accessOff1065 = sub i64 %cusan_rawPtrInt1043, %cusan_alignedPtrInt1059, !dbg !42
  %cusan_isInvalidLeft1066 = icmp slt i64 %cusan_accessOff1065, 8, !dbg !42
  %cusan_isInvalid1067 = or i1 %cusan_isInvalid1064, %cusan_isInvalidLeft1066, !dbg !42
  %cusan_isInvalidFinal1068 = or i1 %cusan_isInvalid1067, %cusan_isInvalidPtr1042, !dbg !42
  %cusan_isInvalidOrEpoch1069 = or i1 %cusan_isInvalidFinal1068, %cusan_isEpochInvalidOrPtr1053, !dbg !42
  br i1 %cusan_isInvalidOrEpoch1069, label %cusan_warn1070, label %mem.cont1071, !dbg !42, !prof !15

mem.cont1071:                                     ; preds = %cusan_warn1070, %mem.cont1040
  %122 = load i32, ptr %cusan_rawPtr1044, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %123 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 12, i64 %36, !dbg !43
  %cusan_lowerV1072 = ptrtoint ptr %123 to i64, !dbg !44
  %124 = add i64 %cusan_lowerV1072, 4, !dbg !44
  %cusan_isInvalidRight1073 = icmp ugt i64 %124, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff1074 = sub i64 %cusan_lowerV1072, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft1075 = icmp slt i64 %cusan_accessOff1074, 0, !dbg !44
  %cusan_isInvalid1076 = or i1 %cusan_isInvalidRight1073, %cusan_isInvalidLeft1075, !dbg !44
  br i1 %cusan_isInvalid1076, label %cusan_warn1077, label %mem.cont1078, !dbg !44, !prof !15

mem.cont1078:                                     ; preds = %cusan_warn1077, %mem.cont1071
  store i32 %122, ptr %123, align 4, !dbg !44, !tbaa !36
  %125 = mul nsw i32 %2, 13, !dbg !46
  %126 = add nsw i32 %29, %125, !dbg !45
  %127 = sext i32 %126 to i64, !dbg !42
  %128 = getelementptr inbounds i32, ptr %0, i64 %127, !dbg !42
  %cusan_origPtrInt213 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt214 = ptrtoint ptr %128 to i64, !dbg !42
  %cusan_isLocalShifted215 = lshr i64 %cusan_origPtrInt213, 48, !dbg !42
  %cusan_isLocal216 = and i64 %cusan_isLocalShifted215, 1, !dbg !42
  %cusan_dynOff217 = mul i64 %cusan_isLocal216, 8, !dbg !42
  %cusan_dynOff218 = add i64 %cusan_dynOff217, 41, !dbg !42
  %cusan_tagPart219 = lshr i64 %cusan_origPtrInt213, %cusan_dynOff218, !dbg !42
  %cusan_tag220 = and i64 %cusan_tagPart219, 63, !dbg !42
  %cusan_shiftBaseSize221 = add i64 %cusan_tag220, 3, !dbg !42
  %cusan_leastBits222 = xor i64 %cusan_origPtrInt213, %cusan_gepPtrInt214, !dbg !42
  %cusan_isInvalid223 = lshr i64 %cusan_leastBits222, %cusan_shiftBaseSize221, !dbg !42
  %cusan_isInvalidCmp224 = icmp ugt i64 %cusan_isInvalid223, 0, !dbg !42
  %cusan_isInvalidZExt225 = zext i1 %cusan_isInvalidCmp224 to i64, !dbg !42
  %cusan_isInvalidShifted226 = shl i64 %cusan_isInvalidZExt225, 63, !dbg !42
  %cusan_newGEPInt227 = or i64 %cusan_gepPtrInt214, %cusan_isInvalidShifted226, !dbg !42
  %cusan_newGEP228 = inttoptr i64 %cusan_newGEPInt227 to ptr, !dbg !42
  %cusan_ptrInt1079 = ptrtoint ptr %cusan_newGEP228 to i64, !dbg !42
  %cusan_isInvalidPtr1080 = icmp uge i64 %cusan_ptrInt1079, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt1081 = and i64 %cusan_ptrInt1079, -1152640029630136321, !dbg !42
  %cusan_rawPtr1082 = inttoptr i64 %cusan_rawPtrInt1081 to ptr, !dbg !42
  %cusan_isLocalShifted1083 = lshr i64 %cusan_ptrInt1079, 48, !dbg !42
  %cusan_isLocal1084 = and i64 %cusan_isLocalShifted1083, 1, !dbg !42
  %cusan_dynOff1085 = mul i64 %cusan_isLocal1084, 8, !dbg !42
  %cusan_dynOff1086 = add i64 %cusan_dynOff1085, 41, !dbg !42
  %cusan_ptrEpoch1087 = lshr i64 %cusan_ptrInt1079, 54, !dbg !42
  %cusan_ptrEpochCast1088 = trunc i64 %cusan_ptrEpoch1087 to i8, !dbg !42
  %cusan_isEpochInvalid1089 = icmp ugt i8 %cusan_ptrEpochCast1088, %cusan_epochRem, !dbg !42
  %cusan_isLocali11090 = trunc i64 %cusan_isLocal1084 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr1091 = and i1 %cusan_isEpochInvalid1089, %cusan_isLocali11090, !dbg !42
  %cusan_tagPart1092 = lshr i64 %cusan_ptrInt1079, %cusan_dynOff1086, !dbg !42
  %cusan_tag1093 = and i64 %cusan_tagPart1092, 63, !dbg !42
  %cusan_alignMask1094 = shl i64 8, %cusan_tag1093, !dbg !42
  %cusan_alignMask1095 = sub i64 %cusan_alignMask1094, 1, !dbg !42
  %cusan_alignMask1096 = xor i64 %cusan_alignMask1095, -1, !dbg !42
  %cusan_alignedPtrInt1097 = and i64 %cusan_rawPtrInt1081, %cusan_alignMask1096, !dbg !42
  %cusan_alignedPtr1098 = inttoptr i64 %cusan_alignedPtrInt1097 to ptr, !dbg !42
  %cusan_exactSize1099 = load i64, ptr %cusan_alignedPtr1098, align 8, !dbg !42
  %cusan_bound1100 = add i64 %cusan_rawPtrInt1081, 4, !dbg !42
  %cusan_sizeBound1101 = add i64 %cusan_alignedPtrInt1097, %cusan_exactSize1099, !dbg !42
  %cusan_isInvalid1102 = icmp ugt i64 %cusan_bound1100, %cusan_sizeBound1101, !dbg !42
  %cusan_accessOff1103 = sub i64 %cusan_rawPtrInt1081, %cusan_alignedPtrInt1097, !dbg !42
  %cusan_isInvalidLeft1104 = icmp slt i64 %cusan_accessOff1103, 8, !dbg !42
  %cusan_isInvalid1105 = or i1 %cusan_isInvalid1102, %cusan_isInvalidLeft1104, !dbg !42
  %cusan_isInvalidFinal1106 = or i1 %cusan_isInvalid1105, %cusan_isInvalidPtr1080, !dbg !42
  %cusan_isInvalidOrEpoch1107 = or i1 %cusan_isInvalidFinal1106, %cusan_isEpochInvalidOrPtr1091, !dbg !42
  br i1 %cusan_isInvalidOrEpoch1107, label %cusan_warn1108, label %mem.cont1109, !dbg !42, !prof !15

mem.cont1109:                                     ; preds = %cusan_warn1108, %mem.cont1078
  %129 = load i32, ptr %cusan_rawPtr1082, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %130 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 13, i64 %36, !dbg !43
  %cusan_lowerV1110 = ptrtoint ptr %130 to i64, !dbg !44
  %131 = add i64 %cusan_lowerV1110, 4, !dbg !44
  %cusan_isInvalidRight1111 = icmp ugt i64 %131, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff1112 = sub i64 %cusan_lowerV1110, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft1113 = icmp slt i64 %cusan_accessOff1112, 0, !dbg !44
  %cusan_isInvalid1114 = or i1 %cusan_isInvalidRight1111, %cusan_isInvalidLeft1113, !dbg !44
  br i1 %cusan_isInvalid1114, label %cusan_warn1115, label %mem.cont1116, !dbg !44, !prof !15

mem.cont1116:                                     ; preds = %cusan_warn1115, %mem.cont1109
  store i32 %129, ptr %130, align 4, !dbg !44, !tbaa !36
  %132 = mul nsw i32 %2, 14, !dbg !46
  %133 = add nsw i32 %29, %132, !dbg !45
  %134 = sext i32 %133 to i64, !dbg !42
  %135 = getelementptr inbounds i32, ptr %0, i64 %134, !dbg !42
  %cusan_origPtrInt229 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt230 = ptrtoint ptr %135 to i64, !dbg !42
  %cusan_isLocalShifted231 = lshr i64 %cusan_origPtrInt229, 48, !dbg !42
  %cusan_isLocal232 = and i64 %cusan_isLocalShifted231, 1, !dbg !42
  %cusan_dynOff233 = mul i64 %cusan_isLocal232, 8, !dbg !42
  %cusan_dynOff234 = add i64 %cusan_dynOff233, 41, !dbg !42
  %cusan_tagPart235 = lshr i64 %cusan_origPtrInt229, %cusan_dynOff234, !dbg !42
  %cusan_tag236 = and i64 %cusan_tagPart235, 63, !dbg !42
  %cusan_shiftBaseSize237 = add i64 %cusan_tag236, 3, !dbg !42
  %cusan_leastBits238 = xor i64 %cusan_origPtrInt229, %cusan_gepPtrInt230, !dbg !42
  %cusan_isInvalid239 = lshr i64 %cusan_leastBits238, %cusan_shiftBaseSize237, !dbg !42
  %cusan_isInvalidCmp240 = icmp ugt i64 %cusan_isInvalid239, 0, !dbg !42
  %cusan_isInvalidZExt241 = zext i1 %cusan_isInvalidCmp240 to i64, !dbg !42
  %cusan_isInvalidShifted242 = shl i64 %cusan_isInvalidZExt241, 63, !dbg !42
  %cusan_newGEPInt243 = or i64 %cusan_gepPtrInt230, %cusan_isInvalidShifted242, !dbg !42
  %cusan_newGEP244 = inttoptr i64 %cusan_newGEPInt243 to ptr, !dbg !42
  %cusan_ptrInt1117 = ptrtoint ptr %cusan_newGEP244 to i64, !dbg !42
  %cusan_isInvalidPtr1118 = icmp uge i64 %cusan_ptrInt1117, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt1119 = and i64 %cusan_ptrInt1117, -1152640029630136321, !dbg !42
  %cusan_rawPtr1120 = inttoptr i64 %cusan_rawPtrInt1119 to ptr, !dbg !42
  %cusan_isLocalShifted1121 = lshr i64 %cusan_ptrInt1117, 48, !dbg !42
  %cusan_isLocal1122 = and i64 %cusan_isLocalShifted1121, 1, !dbg !42
  %cusan_dynOff1123 = mul i64 %cusan_isLocal1122, 8, !dbg !42
  %cusan_dynOff1124 = add i64 %cusan_dynOff1123, 41, !dbg !42
  %cusan_ptrEpoch1125 = lshr i64 %cusan_ptrInt1117, 54, !dbg !42
  %cusan_ptrEpochCast1126 = trunc i64 %cusan_ptrEpoch1125 to i8, !dbg !42
  %cusan_isEpochInvalid1127 = icmp ugt i8 %cusan_ptrEpochCast1126, %cusan_epochRem, !dbg !42
  %cusan_isLocali11128 = trunc i64 %cusan_isLocal1122 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr1129 = and i1 %cusan_isEpochInvalid1127, %cusan_isLocali11128, !dbg !42
  %cusan_tagPart1130 = lshr i64 %cusan_ptrInt1117, %cusan_dynOff1124, !dbg !42
  %cusan_tag1131 = and i64 %cusan_tagPart1130, 63, !dbg !42
  %cusan_alignMask1132 = shl i64 8, %cusan_tag1131, !dbg !42
  %cusan_alignMask1133 = sub i64 %cusan_alignMask1132, 1, !dbg !42
  %cusan_alignMask1134 = xor i64 %cusan_alignMask1133, -1, !dbg !42
  %cusan_alignedPtrInt1135 = and i64 %cusan_rawPtrInt1119, %cusan_alignMask1134, !dbg !42
  %cusan_alignedPtr1136 = inttoptr i64 %cusan_alignedPtrInt1135 to ptr, !dbg !42
  %cusan_exactSize1137 = load i64, ptr %cusan_alignedPtr1136, align 8, !dbg !42
  %cusan_bound1138 = add i64 %cusan_rawPtrInt1119, 4, !dbg !42
  %cusan_sizeBound1139 = add i64 %cusan_alignedPtrInt1135, %cusan_exactSize1137, !dbg !42
  %cusan_isInvalid1140 = icmp ugt i64 %cusan_bound1138, %cusan_sizeBound1139, !dbg !42
  %cusan_accessOff1141 = sub i64 %cusan_rawPtrInt1119, %cusan_alignedPtrInt1135, !dbg !42
  %cusan_isInvalidLeft1142 = icmp slt i64 %cusan_accessOff1141, 8, !dbg !42
  %cusan_isInvalid1143 = or i1 %cusan_isInvalid1140, %cusan_isInvalidLeft1142, !dbg !42
  %cusan_isInvalidFinal1144 = or i1 %cusan_isInvalid1143, %cusan_isInvalidPtr1118, !dbg !42
  %cusan_isInvalidOrEpoch1145 = or i1 %cusan_isInvalidFinal1144, %cusan_isEpochInvalidOrPtr1129, !dbg !42
  br i1 %cusan_isInvalidOrEpoch1145, label %cusan_warn1146, label %mem.cont1147, !dbg !42, !prof !15

mem.cont1147:                                     ; preds = %cusan_warn1146, %mem.cont1116
  %136 = load i32, ptr %cusan_rawPtr1120, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %137 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 14, i64 %36, !dbg !43
  %cusan_lowerV1148 = ptrtoint ptr %137 to i64, !dbg !44
  %138 = add i64 %cusan_lowerV1148, 4, !dbg !44
  %cusan_isInvalidRight1149 = icmp ugt i64 %138, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff1150 = sub i64 %cusan_lowerV1148, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft1151 = icmp slt i64 %cusan_accessOff1150, 0, !dbg !44
  %cusan_isInvalid1152 = or i1 %cusan_isInvalidRight1149, %cusan_isInvalidLeft1151, !dbg !44
  br i1 %cusan_isInvalid1152, label %cusan_warn1153, label %mem.cont1154, !dbg !44, !prof !15

mem.cont1154:                                     ; preds = %cusan_warn1153, %mem.cont1147
  store i32 %136, ptr %137, align 4, !dbg !44, !tbaa !36
  %139 = mul nsw i32 %2, 15, !dbg !46
  %140 = add nsw i32 %29, %139, !dbg !45
  %141 = sext i32 %140 to i64, !dbg !42
  %142 = getelementptr inbounds i32, ptr %0, i64 %141, !dbg !42
  %cusan_origPtrInt245 = ptrtoint ptr %0 to i64, !dbg !42
  %cusan_gepPtrInt246 = ptrtoint ptr %142 to i64, !dbg !42
  %cusan_isLocalShifted247 = lshr i64 %cusan_origPtrInt245, 48, !dbg !42
  %cusan_isLocal248 = and i64 %cusan_isLocalShifted247, 1, !dbg !42
  %cusan_dynOff249 = mul i64 %cusan_isLocal248, 8, !dbg !42
  %cusan_dynOff250 = add i64 %cusan_dynOff249, 41, !dbg !42
  %cusan_tagPart251 = lshr i64 %cusan_origPtrInt245, %cusan_dynOff250, !dbg !42
  %cusan_tag252 = and i64 %cusan_tagPart251, 63, !dbg !42
  %cusan_shiftBaseSize253 = add i64 %cusan_tag252, 3, !dbg !42
  %cusan_leastBits254 = xor i64 %cusan_origPtrInt245, %cusan_gepPtrInt246, !dbg !42
  %cusan_isInvalid255 = lshr i64 %cusan_leastBits254, %cusan_shiftBaseSize253, !dbg !42
  %cusan_isInvalidCmp256 = icmp ugt i64 %cusan_isInvalid255, 0, !dbg !42
  %cusan_isInvalidZExt257 = zext i1 %cusan_isInvalidCmp256 to i64, !dbg !42
  %cusan_isInvalidShifted258 = shl i64 %cusan_isInvalidZExt257, 63, !dbg !42
  %cusan_newGEPInt259 = or i64 %cusan_gepPtrInt246, %cusan_isInvalidShifted258, !dbg !42
  %cusan_newGEP260 = inttoptr i64 %cusan_newGEPInt259 to ptr, !dbg !42
  %cusan_ptrInt1155 = ptrtoint ptr %cusan_newGEP260 to i64, !dbg !42
  %cusan_isInvalidPtr1156 = icmp uge i64 %cusan_ptrInt1155, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt1157 = and i64 %cusan_ptrInt1155, -1152640029630136321, !dbg !42
  %cusan_rawPtr1158 = inttoptr i64 %cusan_rawPtrInt1157 to ptr, !dbg !42
  %cusan_isLocalShifted1159 = lshr i64 %cusan_ptrInt1155, 48, !dbg !42
  %cusan_isLocal1160 = and i64 %cusan_isLocalShifted1159, 1, !dbg !42
  %cusan_dynOff1161 = mul i64 %cusan_isLocal1160, 8, !dbg !42
  %cusan_dynOff1162 = add i64 %cusan_dynOff1161, 41, !dbg !42
  %cusan_ptrEpoch1163 = lshr i64 %cusan_ptrInt1155, 54, !dbg !42
  %cusan_ptrEpochCast1164 = trunc i64 %cusan_ptrEpoch1163 to i8, !dbg !42
  %cusan_isEpochInvalid1165 = icmp ugt i8 %cusan_ptrEpochCast1164, %cusan_epochRem, !dbg !42
  %cusan_isLocali11166 = trunc i64 %cusan_isLocal1160 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr1167 = and i1 %cusan_isEpochInvalid1165, %cusan_isLocali11166, !dbg !42
  %cusan_tagPart1168 = lshr i64 %cusan_ptrInt1155, %cusan_dynOff1162, !dbg !42
  %cusan_tag1169 = and i64 %cusan_tagPart1168, 63, !dbg !42
  %cusan_alignMask1170 = shl i64 8, %cusan_tag1169, !dbg !42
  %cusan_alignMask1171 = sub i64 %cusan_alignMask1170, 1, !dbg !42
  %cusan_alignMask1172 = xor i64 %cusan_alignMask1171, -1, !dbg !42
  %cusan_alignedPtrInt1173 = and i64 %cusan_rawPtrInt1157, %cusan_alignMask1172, !dbg !42
  %cusan_alignedPtr1174 = inttoptr i64 %cusan_alignedPtrInt1173 to ptr, !dbg !42
  %cusan_exactSize1175 = load i64, ptr %cusan_alignedPtr1174, align 8, !dbg !42
  %cusan_bound1176 = add i64 %cusan_rawPtrInt1157, 4, !dbg !42
  %cusan_sizeBound1177 = add i64 %cusan_alignedPtrInt1173, %cusan_exactSize1175, !dbg !42
  %cusan_isInvalid1178 = icmp ugt i64 %cusan_bound1176, %cusan_sizeBound1177, !dbg !42
  %cusan_accessOff1179 = sub i64 %cusan_rawPtrInt1157, %cusan_alignedPtrInt1173, !dbg !42
  %cusan_isInvalidLeft1180 = icmp slt i64 %cusan_accessOff1179, 8, !dbg !42
  %cusan_isInvalid1181 = or i1 %cusan_isInvalid1178, %cusan_isInvalidLeft1180, !dbg !42
  %cusan_isInvalidFinal1182 = or i1 %cusan_isInvalid1181, %cusan_isInvalidPtr1156, !dbg !42
  %cusan_isInvalidOrEpoch1183 = or i1 %cusan_isInvalidFinal1182, %cusan_isEpochInvalidOrPtr1167, !dbg !42
  br i1 %cusan_isInvalidOrEpoch1183, label %cusan_warn1184, label %mem.cont1185, !dbg !42, !prof !15

mem.cont1185:                                     ; preds = %cusan_warn1184, %mem.cont1154
  %143 = load i32, ptr %cusan_rawPtr1158, align 4, !dbg !42, !tbaa !36, !cusan_instrumented !14
  %144 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 15, i64 %36, !dbg !43
  %cusan_lowerV1186 = ptrtoint ptr %144 to i64, !dbg !44
  %145 = add i64 %cusan_lowerV1186, 4, !dbg !44
  %cusan_isInvalidRight1187 = icmp ugt i64 %145, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !44
  %cusan_accessOff1188 = sub i64 %cusan_lowerV1186, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !44
  %cusan_isInvalidLeft1189 = icmp slt i64 %cusan_accessOff1188, 0, !dbg !44
  %cusan_isInvalid1190 = or i1 %cusan_isInvalidRight1187, %cusan_isInvalidLeft1189, !dbg !44
  br i1 %cusan_isInvalid1190, label %cusan_warn1191, label %mem.cont1192, !dbg !44, !prof !15

mem.cont1192:                                     ; preds = %cusan_warn1191, %mem.cont1185
  store i32 %143, ptr %144, align 4, !dbg !44, !tbaa !36
  tail call void @llvm.nvvm.barrier0(), !dbg !47
  %146 = add nuw nsw i32 %20, 1, !dbg !48
  %147 = mul i32 %2, %146, !dbg !48
  %148 = add i32 %26, %147, !dbg !49
  %149 = sext i32 %148 to i64, !dbg !50
  %150 = getelementptr inbounds i32, ptr %1, i64 %149, !dbg !50
  %cusan_origPtrInt261 = ptrtoint ptr %1 to i64, !dbg !50
  %cusan_gepPtrInt262 = ptrtoint ptr %150 to i64, !dbg !50
  %cusan_isLocalShifted263 = lshr i64 %cusan_origPtrInt261, 48, !dbg !50
  %cusan_isLocal264 = and i64 %cusan_isLocalShifted263, 1, !dbg !50
  %cusan_dynOff265 = mul i64 %cusan_isLocal264, 8, !dbg !50
  %cusan_dynOff266 = add i64 %cusan_dynOff265, 41, !dbg !50
  %cusan_tagPart267 = lshr i64 %cusan_origPtrInt261, %cusan_dynOff266, !dbg !50
  %cusan_tag268 = and i64 %cusan_tagPart267, 63, !dbg !50
  %cusan_shiftBaseSize269 = add i64 %cusan_tag268, 3, !dbg !50
  %cusan_leastBits270 = xor i64 %cusan_origPtrInt261, %cusan_gepPtrInt262, !dbg !50
  %cusan_isInvalid271 = lshr i64 %cusan_leastBits270, %cusan_shiftBaseSize269, !dbg !50
  %cusan_isInvalidCmp272 = icmp ugt i64 %cusan_isInvalid271, 0, !dbg !50
  %cusan_isInvalidZExt273 = zext i1 %cusan_isInvalidCmp272 to i64, !dbg !50
  %cusan_isInvalidShifted274 = shl i64 %cusan_isInvalidZExt273, 63, !dbg !50
  %cusan_newGEPInt275 = or i64 %cusan_gepPtrInt262, %cusan_isInvalidShifted274, !dbg !50
  %cusan_newGEP276 = inttoptr i64 %cusan_newGEPInt275 to ptr, !dbg !50
  %cusan_ptrInt1193 = ptrtoint ptr %cusan_newGEP276 to i64, !dbg !50
  %cusan_isInvalidPtr1194 = icmp uge i64 %cusan_ptrInt1193, -9223372036854775808, !dbg !50
  %cusan_rawPtrInt1195 = and i64 %cusan_ptrInt1193, -1152640029630136321, !dbg !50
  %cusan_rawPtr1196 = inttoptr i64 %cusan_rawPtrInt1195 to ptr, !dbg !50
  %cusan_isLocalShifted1197 = lshr i64 %cusan_ptrInt1193, 48, !dbg !50
  %cusan_isLocal1198 = and i64 %cusan_isLocalShifted1197, 1, !dbg !50
  %cusan_dynOff1199 = mul i64 %cusan_isLocal1198, 8, !dbg !50
  %cusan_dynOff1200 = add i64 %cusan_dynOff1199, 41, !dbg !50
  %cusan_ptrEpoch1201 = lshr i64 %cusan_ptrInt1193, 54, !dbg !50
  %cusan_ptrEpochCast1202 = trunc i64 %cusan_ptrEpoch1201 to i8, !dbg !50
  %cusan_isEpochInvalid1203 = icmp ugt i8 %cusan_ptrEpochCast1202, %cusan_epochRem, !dbg !50
  %cusan_isLocali11204 = trunc i64 %cusan_isLocal1198 to i1, !dbg !50
  %cusan_isEpochInvalidOrPtr1205 = and i1 %cusan_isEpochInvalid1203, %cusan_isLocali11204, !dbg !50
  %cusan_tagPart1206 = lshr i64 %cusan_ptrInt1193, %cusan_dynOff1200, !dbg !50
  %cusan_tag1207 = and i64 %cusan_tagPart1206, 63, !dbg !50
  %cusan_alignMask1208 = shl i64 8, %cusan_tag1207, !dbg !50
  %cusan_alignMask1209 = sub i64 %cusan_alignMask1208, 1, !dbg !50
  %cusan_alignMask1210 = xor i64 %cusan_alignMask1209, -1, !dbg !50
  %cusan_alignedPtrInt1211 = and i64 %cusan_rawPtrInt1195, %cusan_alignMask1210, !dbg !50
  %cusan_alignedPtr1212 = inttoptr i64 %cusan_alignedPtrInt1211 to ptr, !dbg !50
  %cusan_exactSize1213 = load i64, ptr %cusan_alignedPtr1212, align 8, !dbg !50
  %cusan_bound1214 = add i64 %cusan_rawPtrInt1195, 4, !dbg !50
  %cusan_sizeBound1215 = add i64 %cusan_alignedPtrInt1211, %cusan_exactSize1213, !dbg !50
  %cusan_isInvalid1216 = icmp ugt i64 %cusan_bound1214, %cusan_sizeBound1215, !dbg !50
  %cusan_accessOff1217 = sub i64 %cusan_rawPtrInt1195, %cusan_alignedPtrInt1211, !dbg !50
  %cusan_isInvalidLeft1218 = icmp slt i64 %cusan_accessOff1217, 8, !dbg !50
  %cusan_isInvalid1219 = or i1 %cusan_isInvalid1216, %cusan_isInvalidLeft1218, !dbg !50
  %cusan_isInvalidFinal1220 = or i1 %cusan_isInvalid1219, %cusan_isInvalidPtr1194, !dbg !50
  %cusan_isInvalidOrEpoch1221 = or i1 %cusan_isInvalidFinal1220, %cusan_isEpochInvalidOrPtr1205, !dbg !50
  br i1 %cusan_isInvalidOrEpoch1221, label %cusan_warn1222, label %mem.cont1223, !dbg !50, !prof !15

mem.cont1223:                                     ; preds = %cusan_warn1222, %mem.cont1192
  %151 = load i32, ptr %cusan_rawPtr1196, align 4, !dbg !50, !tbaa !36, !cusan_instrumented !14
  %152 = zext nneg i32 %146 to i64, !dbg !51
  %153 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %152, !dbg !51
  %cusan_lowerV1224 = ptrtoint ptr %153 to i64, !dbg !52
  %154 = add i64 %cusan_lowerV1224, 4, !dbg !52
  %cusan_isInvalidRight1225 = icmp ugt i64 %154, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !52
  %cusan_accessOff1226 = sub i64 %cusan_lowerV1224, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !52
  %cusan_isInvalidLeft1227 = icmp slt i64 %cusan_accessOff1226, 0, !dbg !52
  %cusan_isInvalid1228 = or i1 %cusan_isInvalidRight1225, %cusan_isInvalidLeft1227, !dbg !52
  br i1 %cusan_isInvalid1228, label %cusan_warn1229, label %mem.cont1230, !dbg !52, !prof !15

mem.cont1230:                                     ; preds = %cusan_warn1229, %mem.cont1223
  store i32 %151, ptr %153, align 4, !dbg !52, !tbaa !36
  tail call void @llvm.nvvm.barrier0(), !dbg !53
  %155 = sext i32 %27 to i64, !dbg !54
  %156 = getelementptr i32, ptr %1, i64 %155, !dbg !54
  %cusan_origPtrInt277 = ptrtoint ptr %1 to i64, !dbg !54
  %cusan_gepPtrInt278 = ptrtoint ptr %156 to i64, !dbg !54
  %cusan_isLocalShifted279 = lshr i64 %cusan_origPtrInt277, 48, !dbg !54
  %cusan_isLocal280 = and i64 %cusan_isLocalShifted279, 1, !dbg !54
  %cusan_dynOff281 = mul i64 %cusan_isLocal280, 8, !dbg !54
  %cusan_dynOff282 = add i64 %cusan_dynOff281, 41, !dbg !54
  %cusan_tagPart283 = lshr i64 %cusan_origPtrInt277, %cusan_dynOff282, !dbg !54
  %cusan_tag284 = and i64 %cusan_tagPart283, 63, !dbg !54
  %cusan_shiftBaseSize285 = add i64 %cusan_tag284, 3, !dbg !54
  %cusan_leastBits286 = xor i64 %cusan_origPtrInt277, %cusan_gepPtrInt278, !dbg !54
  %cusan_isInvalid287 = lshr i64 %cusan_leastBits286, %cusan_shiftBaseSize285, !dbg !54
  %cusan_isInvalidCmp288 = icmp ugt i64 %cusan_isInvalid287, 0, !dbg !54
  %cusan_isInvalidZExt289 = zext i1 %cusan_isInvalidCmp288 to i64, !dbg !54
  %cusan_isInvalidShifted290 = shl i64 %cusan_isInvalidZExt289, 63, !dbg !54
  %cusan_newGEPInt291 = or i64 %cusan_gepPtrInt278, %cusan_isInvalidShifted290, !dbg !54
  %cusan_newGEP292 = inttoptr i64 %cusan_newGEPInt291 to ptr, !dbg !54
  %157 = getelementptr i8, ptr %cusan_newGEP292, i64 4, !dbg !54
  %cusan_origPtrInt293 = ptrtoint ptr %cusan_newGEP292 to i64, !dbg !54
  %cusan_gepPtrInt294 = ptrtoint ptr %157 to i64, !dbg !54
  %cusan_isLocalShifted295 = lshr i64 %cusan_origPtrInt293, 48, !dbg !54
  %cusan_isLocal296 = and i64 %cusan_isLocalShifted295, 1, !dbg !54
  %cusan_dynOff297 = mul i64 %cusan_isLocal296, 8, !dbg !54
  %cusan_dynOff298 = add i64 %cusan_dynOff297, 41, !dbg !54
  %cusan_tagPart299 = lshr i64 %cusan_origPtrInt293, %cusan_dynOff298, !dbg !54
  %cusan_tag300 = and i64 %cusan_tagPart299, 63, !dbg !54
  %cusan_shiftBaseSize301 = add i64 %cusan_tag300, 3, !dbg !54
  %cusan_leastBits302 = xor i64 %cusan_origPtrInt293, %cusan_gepPtrInt294, !dbg !54
  %cusan_isInvalid303 = lshr i64 %cusan_leastBits302, %cusan_shiftBaseSize301, !dbg !54
  %cusan_isInvalidCmp304 = icmp ugt i64 %cusan_isInvalid303, 0, !dbg !54
  %cusan_isInvalidZExt305 = zext i1 %cusan_isInvalidCmp304 to i64, !dbg !54
  %cusan_isInvalidShifted306 = shl i64 %cusan_isInvalidZExt305, 63, !dbg !54
  %cusan_newGEPInt307 = or i64 %cusan_gepPtrInt294, %cusan_isInvalidShifted306, !dbg !54
  %cusan_newGEP308 = inttoptr i64 %cusan_newGEPInt307 to ptr, !dbg !54
  %cusan_ptrInt1231 = ptrtoint ptr %cusan_newGEP308 to i64, !dbg !54
  %cusan_isInvalidPtr1232 = icmp uge i64 %cusan_ptrInt1231, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt1233 = and i64 %cusan_ptrInt1231, -1152640029630136321, !dbg !54
  %cusan_rawPtr1234 = inttoptr i64 %cusan_rawPtrInt1233 to ptr, !dbg !54
  %cusan_isLocalShifted1235 = lshr i64 %cusan_ptrInt1231, 48, !dbg !54
  %cusan_isLocal1236 = and i64 %cusan_isLocalShifted1235, 1, !dbg !54
  %cusan_dynOff1237 = mul i64 %cusan_isLocal1236, 8, !dbg !54
  %cusan_dynOff1238 = add i64 %cusan_dynOff1237, 41, !dbg !54
  %cusan_ptrEpoch1239 = lshr i64 %cusan_ptrInt1231, 54, !dbg !54
  %cusan_ptrEpochCast1240 = trunc i64 %cusan_ptrEpoch1239 to i8, !dbg !54
  %cusan_isEpochInvalid1241 = icmp ugt i8 %cusan_ptrEpochCast1240, %cusan_epochRem, !dbg !54
  %cusan_isLocali11242 = trunc i64 %cusan_isLocal1236 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr1243 = and i1 %cusan_isEpochInvalid1241, %cusan_isLocali11242, !dbg !54
  %cusan_tagPart1244 = lshr i64 %cusan_ptrInt1231, %cusan_dynOff1238, !dbg !54
  %cusan_tag1245 = and i64 %cusan_tagPart1244, 63, !dbg !54
  %cusan_alignMask1246 = shl i64 8, %cusan_tag1245, !dbg !54
  %cusan_alignMask1247 = sub i64 %cusan_alignMask1246, 1, !dbg !54
  %cusan_alignMask1248 = xor i64 %cusan_alignMask1247, -1, !dbg !54
  %cusan_alignedPtrInt1249 = and i64 %cusan_rawPtrInt1233, %cusan_alignMask1248, !dbg !54
  %cusan_alignedPtr1250 = inttoptr i64 %cusan_alignedPtrInt1249 to ptr, !dbg !54
  %cusan_exactSize1251 = load i64, ptr %cusan_alignedPtr1250, align 8, !dbg !54
  %cusan_bound1252 = add i64 %cusan_rawPtrInt1233, 4, !dbg !54
  %cusan_sizeBound1253 = add i64 %cusan_alignedPtrInt1249, %cusan_exactSize1251, !dbg !54
  %cusan_isInvalid1254 = icmp ugt i64 %cusan_bound1252, %cusan_sizeBound1253, !dbg !54
  %cusan_accessOff1255 = sub i64 %cusan_rawPtrInt1233, %cusan_alignedPtrInt1249, !dbg !54
  %cusan_isInvalidLeft1256 = icmp slt i64 %cusan_accessOff1255, 8, !dbg !54
  %cusan_isInvalid1257 = or i1 %cusan_isInvalid1254, %cusan_isInvalidLeft1256, !dbg !54
  %cusan_isInvalidFinal1258 = or i1 %cusan_isInvalid1257, %cusan_isInvalidPtr1232, !dbg !54
  %cusan_isInvalidOrEpoch1259 = or i1 %cusan_isInvalidFinal1258, %cusan_isEpochInvalidOrPtr1243, !dbg !54
  br i1 %cusan_isInvalidOrEpoch1259, label %cusan_warn1260, label %mem.cont1261, !dbg !54, !prof !15

mem.cont1261:                                     ; preds = %cusan_warn1260, %mem.cont1230
  %158 = load i32, ptr %cusan_rawPtr1234, align 4, !dbg !54, !tbaa !36, !cusan_instrumented !14
  %159 = getelementptr inbounds nuw [17 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %152, !dbg !55
  %cusan_lowerV1262 = ptrtoint ptr %159 to i64, !dbg !56
  %160 = add i64 %cusan_lowerV1262, 4, !dbg !56
  %cusan_isInvalidRight1263 = icmp ugt i64 %160, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !56
  %cusan_accessOff1264 = sub i64 %cusan_lowerV1262, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !56
  %cusan_isInvalidLeft1265 = icmp slt i64 %cusan_accessOff1264, 0, !dbg !56
  %cusan_isInvalid1266 = or i1 %cusan_isInvalidRight1263, %cusan_isInvalidLeft1265, !dbg !56
  br i1 %cusan_isInvalid1266, label %cusan_warn1267, label %mem.cont1268, !dbg !56, !prof !15

mem.cont1268:                                     ; preds = %cusan_warn1267, %mem.cont1261
  store i32 %158, ptr %159, align 4, !dbg !56, !tbaa !36
  tail call void @llvm.nvvm.barrier0(), !dbg !57
  br label %168, !dbg !58

161:                                              ; preds = %195
  %162 = add nuw nsw i32 %20, 16
  %163 = sub nsw i32 16, %20
  %164 = sub nsw i32 15, %20
  %165 = sext i32 %164 to i64
  %166 = add nuw nsw i32 %20, 15, !dbg !59
  %167 = sext i32 %163 to i64
  br label %198, !dbg !59

168:                                              ; preds = %195, %mem.cont1268
  %169 = phi i32 [ 0, %mem.cont1268 ], [ %196, %195 ]
  %170 = icmp samesign ugt i32 %20, %169, !dbg !60
  br i1 %170, label %195, label %171, !dbg !60

171:                                              ; preds = %168
  %172 = sub nuw nsw i32 %169, %20, !dbg !61
  %173 = add nuw nsw i32 %172, 1, !dbg !62
  %174 = zext nneg i32 %172 to i64, !dbg !63
  %175 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %174, i64 %36, !dbg !63
  %cusan_lowerV1269 = ptrtoint ptr %175 to i64, !dbg !63
  %176 = add i64 %cusan_lowerV1269, 4, !dbg !63
  %cusan_isInvalidRight1270 = icmp ugt i64 %176, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !63
  %cusan_accessOff1271 = sub i64 %cusan_lowerV1269, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !63
  %cusan_isInvalidLeft1272 = icmp slt i64 %cusan_accessOff1271, 0, !dbg !63
  %cusan_isInvalid1273 = or i1 %cusan_isInvalidRight1270, %cusan_isInvalidLeft1272, !dbg !63
  br i1 %cusan_isInvalid1273, label %cusan_warn1274, label %mem.cont1275, !dbg !63, !prof !15

mem.cont1275:                                     ; preds = %cusan_warn1274, %171
  %177 = load i32, ptr %175, align 4, !dbg !63, !tbaa !36
  %178 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 %174, i64 %36, !dbg !64
  %cusan_lowerV1276 = ptrtoint ptr %178 to i64, !dbg !64
  %179 = add i64 %cusan_lowerV1276, 4, !dbg !64
  %cusan_isInvalidRight1277 = icmp ugt i64 %179, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !64
  %cusan_accessOff1278 = sub i64 %cusan_lowerV1276, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !64
  %cusan_isInvalidLeft1279 = icmp slt i64 %cusan_accessOff1278, 0, !dbg !64
  %cusan_isInvalid1280 = or i1 %cusan_isInvalidRight1277, %cusan_isInvalidLeft1279, !dbg !64
  br i1 %cusan_isInvalid1280, label %cusan_warn1281, label %mem.cont1282, !dbg !64, !prof !15

mem.cont1282:                                     ; preds = %cusan_warn1281, %mem.cont1275
  %180 = load i32, ptr %178, align 4, !dbg !64, !tbaa !36
  %181 = add nsw i32 %180, %177, !dbg !65
  %182 = zext nneg i32 %173 to i64, !dbg !66
  %183 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %182, i64 %36, !dbg !66
  %cusan_lowerV1283 = ptrtoint ptr %183 to i64, !dbg !66
  %184 = add i64 %cusan_lowerV1283, 4, !dbg !66
  %cusan_isInvalidRight1284 = icmp ugt i64 %184, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !66
  %cusan_accessOff1285 = sub i64 %cusan_lowerV1283, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !66
  %cusan_isInvalidLeft1286 = icmp slt i64 %cusan_accessOff1285, 0, !dbg !66
  %cusan_isInvalid1287 = or i1 %cusan_isInvalidRight1284, %cusan_isInvalidLeft1286, !dbg !66
  br i1 %cusan_isInvalid1287, label %cusan_warn1288, label %mem.cont1289, !dbg !66, !prof !15

mem.cont1289:                                     ; preds = %cusan_warn1288, %mem.cont1282
  %185 = load i32, ptr %183, align 4, !dbg !66, !tbaa !36
  %186 = sub nsw i32 %185, %3, !dbg !67
  %187 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %174, i64 %152, !dbg !68
  %cusan_lowerV1290 = ptrtoint ptr %187 to i64, !dbg !68
  %188 = add i64 %cusan_lowerV1290, 4, !dbg !68
  %cusan_isInvalidRight1291 = icmp ugt i64 %188, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !68
  %cusan_accessOff1292 = sub i64 %cusan_lowerV1290, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !68
  %cusan_isInvalidLeft1293 = icmp slt i64 %cusan_accessOff1292, 0, !dbg !68
  %cusan_isInvalid1294 = or i1 %cusan_isInvalidRight1291, %cusan_isInvalidLeft1293, !dbg !68
  br i1 %cusan_isInvalid1294, label %cusan_warn1295, label %mem.cont1296, !dbg !68, !prof !15

mem.cont1296:                                     ; preds = %cusan_warn1295, %mem.cont1289
  %189 = load i32, ptr %187, align 4, !dbg !68, !tbaa !36
  %190 = sub nsw i32 %189, %3, !dbg !69
  %191 = tail call i32 @llvm.smax.i32(i32 %181, i32 %186)
  %192 = tail call noundef i32 @llvm.smax.i32(i32 %191, i32 %190), !dbg !70
  %193 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %182, i64 %152, !dbg !72
  %cusan_lowerV1297 = ptrtoint ptr %193 to i64, !dbg !73
  %194 = add i64 %cusan_lowerV1297, 4, !dbg !73
  %cusan_isInvalidRight1298 = icmp ugt i64 %194, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !73
  %cusan_accessOff1299 = sub i64 %cusan_lowerV1297, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !73
  %cusan_isInvalidLeft1300 = icmp slt i64 %cusan_accessOff1299, 0, !dbg !73
  %cusan_isInvalid1301 = or i1 %cusan_isInvalidRight1298, %cusan_isInvalidLeft1300, !dbg !73
  br i1 %cusan_isInvalid1301, label %cusan_warn1302, label %mem.cont1303, !dbg !73, !prof !15

mem.cont1303:                                     ; preds = %cusan_warn1302, %mem.cont1296
  store i32 %192, ptr %193, align 4, !dbg !73, !tbaa !36
  br label %195, !dbg !74

195:                                              ; preds = %mem.cont1303, %168
  tail call void @llvm.nvvm.barrier0(), !dbg !75
  %196 = add nuw nsw i32 %169, 1, !dbg !76
  %197 = icmp eq i32 %196, 16, !dbg !77
  br i1 %197, label %161, label %168, !dbg !58, !llvm.loop !78

198:                                              ; preds = %225, %161
  %199 = phi i32 [ 14, %161 ], [ %226, %225 ]
  %200 = icmp samesign ugt i32 %20, %199, !dbg !81
  br i1 %200, label %225, label %201, !dbg !81

201:                                              ; preds = %198
  %202 = sub nuw nsw i32 %162, %199, !dbg !82
  %203 = sub nuw nsw i32 %166, %199
  %204 = zext nneg i32 %203 to i64, !dbg !83
  %205 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %165, i64 %204, !dbg !83
  %cusan_lowerV1304 = ptrtoint ptr %205 to i64, !dbg !83
  %206 = add i64 %cusan_lowerV1304, 4, !dbg !83
  %cusan_isInvalidRight1305 = icmp ugt i64 %206, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !83
  %cusan_accessOff1306 = sub i64 %cusan_lowerV1304, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !83
  %cusan_isInvalidLeft1307 = icmp slt i64 %cusan_accessOff1306, 0, !dbg !83
  %cusan_isInvalid1308 = or i1 %cusan_isInvalidRight1305, %cusan_isInvalidLeft1307, !dbg !83
  br i1 %cusan_isInvalid1308, label %cusan_warn1309, label %mem.cont1310, !dbg !83, !prof !15

mem.cont1310:                                     ; preds = %cusan_warn1309, %201
  %207 = load i32, ptr %205, align 4, !dbg !83, !tbaa !36
  %208 = getelementptr inbounds [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 %165, i64 %204, !dbg !84
  %cusan_lowerV1311 = ptrtoint ptr %208 to i64, !dbg !84
  %209 = add i64 %cusan_lowerV1311, 4, !dbg !84
  %cusan_isInvalidRight1312 = icmp ugt i64 %209, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !84
  %cusan_accessOff1313 = sub i64 %cusan_lowerV1311, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft1314 = icmp slt i64 %cusan_accessOff1313, 0, !dbg !84
  %cusan_isInvalid1315 = or i1 %cusan_isInvalidRight1312, %cusan_isInvalidLeft1314, !dbg !84
  br i1 %cusan_isInvalid1315, label %cusan_warn1316, label %mem.cont1317, !dbg !84, !prof !15

mem.cont1317:                                     ; preds = %cusan_warn1316, %mem.cont1310
  %210 = load i32, ptr %208, align 4, !dbg !84, !tbaa !36
  %211 = add nsw i32 %210, %207, !dbg !85
  %212 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %167, i64 %204, !dbg !86
  %cusan_lowerV1318 = ptrtoint ptr %212 to i64, !dbg !86
  %213 = add i64 %cusan_lowerV1318, 4, !dbg !86
  %cusan_isInvalidRight1319 = icmp ugt i64 %213, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !86
  %cusan_accessOff1320 = sub i64 %cusan_lowerV1318, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft1321 = icmp slt i64 %cusan_accessOff1320, 0, !dbg !86
  %cusan_isInvalid1322 = or i1 %cusan_isInvalidRight1319, %cusan_isInvalidLeft1321, !dbg !86
  br i1 %cusan_isInvalid1322, label %cusan_warn1323, label %mem.cont1324, !dbg !86, !prof !15

mem.cont1324:                                     ; preds = %cusan_warn1323, %mem.cont1317
  %214 = load i32, ptr %212, align 4, !dbg !86, !tbaa !36
  %215 = sub nsw i32 %214, %3, !dbg !87
  %216 = zext nneg i32 %202 to i64, !dbg !88
  %217 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %165, i64 %216, !dbg !88
  %cusan_lowerV1325 = ptrtoint ptr %217 to i64, !dbg !88
  %218 = add i64 %cusan_lowerV1325, 4, !dbg !88
  %cusan_isInvalidRight1326 = icmp ugt i64 %218, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !88
  %cusan_accessOff1327 = sub i64 %cusan_lowerV1325, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !88
  %cusan_isInvalidLeft1328 = icmp slt i64 %cusan_accessOff1327, 0, !dbg !88
  %cusan_isInvalid1329 = or i1 %cusan_isInvalidRight1326, %cusan_isInvalidLeft1328, !dbg !88
  br i1 %cusan_isInvalid1329, label %cusan_warn1330, label %mem.cont1331, !dbg !88, !prof !15

mem.cont1331:                                     ; preds = %cusan_warn1330, %mem.cont1324
  %219 = load i32, ptr %217, align 4, !dbg !88, !tbaa !36
  %220 = sub nsw i32 %219, %3, !dbg !89
  %221 = tail call i32 @llvm.smax.i32(i32 %211, i32 %215)
  %222 = tail call noundef i32 @llvm.smax.i32(i32 %221, i32 %220), !dbg !90
  %223 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %167, i64 %216, !dbg !92
  %cusan_lowerV1332 = ptrtoint ptr %223 to i64, !dbg !93
  %224 = add i64 %cusan_lowerV1332, 4, !dbg !93
  %cusan_isInvalidRight1333 = icmp ugt i64 %224, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !93
  %cusan_accessOff1334 = sub i64 %cusan_lowerV1332, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !93
  %cusan_isInvalidLeft1335 = icmp slt i64 %cusan_accessOff1334, 0, !dbg !93
  %cusan_isInvalid1336 = or i1 %cusan_isInvalidRight1333, %cusan_isInvalidLeft1335, !dbg !93
  br i1 %cusan_isInvalid1336, label %cusan_warn1337, label %mem.cont1338, !dbg !93, !prof !15

mem.cont1338:                                     ; preds = %cusan_warn1337, %mem.cont1331
  store i32 %222, ptr %223, align 4, !dbg !93, !tbaa !36
  br label %225, !dbg !94

225:                                              ; preds = %mem.cont1338, %198
  tail call void @llvm.nvvm.barrier0(), !dbg !95
  %226 = add nsw i32 %199, -1, !dbg !96
  %227 = icmp eq i32 %199, 0, !dbg !97
  br i1 %227, label %228, label %198, !dbg !59, !llvm.loop !98

228:                                              ; preds = %225
  %229 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 1, i64 %152, !dbg !100
  %cusan_lowerV1339 = ptrtoint ptr %229 to i64, !dbg !100
  %230 = add i64 %cusan_lowerV1339, 4, !dbg !100
  %cusan_isInvalidRight1340 = icmp ugt i64 %230, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1341 = sub i64 %cusan_lowerV1339, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1342 = icmp slt i64 %cusan_accessOff1341, 0, !dbg !100
  %cusan_isInvalid1343 = or i1 %cusan_isInvalidRight1340, %cusan_isInvalidLeft1342, !dbg !100
  br i1 %cusan_isInvalid1343, label %cusan_warn1344, label %mem.cont1345, !dbg !100, !prof !15

mem.cont1345:                                     ; preds = %cusan_warn1344, %228
  %231 = load i32, ptr %229, align 4, !dbg !100, !tbaa !36
  %232 = getelementptr inbounds i32, ptr %1, i64 %37, !dbg !101
  %cusan_origPtrInt309 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt310 = ptrtoint ptr %232 to i64, !dbg !102
  %cusan_isLocalShifted311 = lshr i64 %cusan_origPtrInt309, 48, !dbg !102
  %cusan_isLocal312 = and i64 %cusan_isLocalShifted311, 1, !dbg !102
  %cusan_dynOff313 = mul i64 %cusan_isLocal312, 8, !dbg !102
  %cusan_dynOff314 = add i64 %cusan_dynOff313, 41, !dbg !102
  %cusan_tagPart315 = lshr i64 %cusan_origPtrInt309, %cusan_dynOff314, !dbg !102
  %cusan_tag316 = and i64 %cusan_tagPart315, 63, !dbg !102
  %cusan_shiftBaseSize317 = add i64 %cusan_tag316, 3, !dbg !102
  %cusan_leastBits318 = xor i64 %cusan_origPtrInt309, %cusan_gepPtrInt310, !dbg !102
  %cusan_isInvalid319 = lshr i64 %cusan_leastBits318, %cusan_shiftBaseSize317, !dbg !102
  %cusan_isInvalidCmp320 = icmp ugt i64 %cusan_isInvalid319, 0, !dbg !102
  %cusan_isInvalidZExt321 = zext i1 %cusan_isInvalidCmp320 to i64, !dbg !102
  %cusan_isInvalidShifted322 = shl i64 %cusan_isInvalidZExt321, 63, !dbg !102
  %cusan_newGEPInt323 = or i64 %cusan_gepPtrInt310, %cusan_isInvalidShifted322, !dbg !102
  %cusan_newGEP324 = inttoptr i64 %cusan_newGEPInt323 to ptr, !dbg !102
  %cusan_ptrInt1346 = ptrtoint ptr %cusan_newGEP324 to i64, !dbg !102
  %cusan_isInvalidPtr1347 = icmp uge i64 %cusan_ptrInt1346, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1348 = and i64 %cusan_ptrInt1346, -1152640029630136321, !dbg !102
  %cusan_rawPtr1349 = inttoptr i64 %cusan_rawPtrInt1348 to ptr, !dbg !102
  %cusan_isLocalShifted1350 = lshr i64 %cusan_ptrInt1346, 48, !dbg !102
  %cusan_isLocal1351 = and i64 %cusan_isLocalShifted1350, 1, !dbg !102
  %cusan_dynOff1352 = mul i64 %cusan_isLocal1351, 8, !dbg !102
  %cusan_dynOff1353 = add i64 %cusan_dynOff1352, 41, !dbg !102
  %cusan_ptrEpoch1354 = lshr i64 %cusan_ptrInt1346, 54, !dbg !102
  %cusan_ptrEpochCast1355 = trunc i64 %cusan_ptrEpoch1354 to i8, !dbg !102
  %cusan_isEpochInvalid1356 = icmp ugt i8 %cusan_ptrEpochCast1355, %cusan_epochRem, !dbg !102
  %cusan_isLocali11357 = trunc i64 %cusan_isLocal1351 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1358 = and i1 %cusan_isEpochInvalid1356, %cusan_isLocali11357, !dbg !102
  %cusan_tagPart1359 = lshr i64 %cusan_ptrInt1346, %cusan_dynOff1353, !dbg !102
  %cusan_tag1360 = and i64 %cusan_tagPart1359, 63, !dbg !102
  %cusan_alignMask1361 = shl i64 8, %cusan_tag1360, !dbg !102
  %cusan_alignMask1362 = sub i64 %cusan_alignMask1361, 1, !dbg !102
  %cusan_alignMask1363 = xor i64 %cusan_alignMask1362, -1, !dbg !102
  %cusan_alignedPtrInt1364 = and i64 %cusan_rawPtrInt1348, %cusan_alignMask1363, !dbg !102
  %cusan_alignedPtr1365 = inttoptr i64 %cusan_alignedPtrInt1364 to ptr, !dbg !102
  %cusan_exactSize1366 = load i64, ptr %cusan_alignedPtr1365, align 8, !dbg !102
  %cusan_bound1367 = add i64 %cusan_rawPtrInt1348, 4, !dbg !102
  %cusan_sizeBound1368 = add i64 %cusan_alignedPtrInt1364, %cusan_exactSize1366, !dbg !102
  %cusan_isInvalid1369 = icmp ugt i64 %cusan_bound1367, %cusan_sizeBound1368, !dbg !102
  %cusan_accessOff1370 = sub i64 %cusan_rawPtrInt1348, %cusan_alignedPtrInt1364, !dbg !102
  %cusan_isInvalidLeft1371 = icmp slt i64 %cusan_accessOff1370, 8, !dbg !102
  %cusan_isInvalid1372 = or i1 %cusan_isInvalid1369, %cusan_isInvalidLeft1371, !dbg !102
  %cusan_isInvalidFinal1373 = or i1 %cusan_isInvalid1372, %cusan_isInvalidPtr1347, !dbg !102
  %cusan_isInvalidOrEpoch1374 = or i1 %cusan_isInvalidFinal1373, %cusan_isEpochInvalidOrPtr1358, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1374, label %cusan_warn1375, label %mem.cont1376, !dbg !102, !prof !15

mem.cont1376:                                     ; preds = %cusan_warn1375, %mem.cont1345
  store i32 %231, ptr %cusan_rawPtr1349, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %233 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 2, i64 %152, !dbg !100
  %cusan_lowerV1377 = ptrtoint ptr %233 to i64, !dbg !100
  %234 = add i64 %cusan_lowerV1377, 4, !dbg !100
  %cusan_isInvalidRight1378 = icmp ugt i64 %234, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1379 = sub i64 %cusan_lowerV1377, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1380 = icmp slt i64 %cusan_accessOff1379, 0, !dbg !100
  %cusan_isInvalid1381 = or i1 %cusan_isInvalidRight1378, %cusan_isInvalidLeft1380, !dbg !100
  br i1 %cusan_isInvalid1381, label %cusan_warn1382, label %mem.cont1383, !dbg !100, !prof !15

mem.cont1383:                                     ; preds = %cusan_warn1382, %mem.cont1376
  %235 = load i32, ptr %233, align 4, !dbg !100, !tbaa !36
  %236 = getelementptr inbounds i32, ptr %1, i64 %43, !dbg !101
  %cusan_origPtrInt325 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt326 = ptrtoint ptr %236 to i64, !dbg !102
  %cusan_isLocalShifted327 = lshr i64 %cusan_origPtrInt325, 48, !dbg !102
  %cusan_isLocal328 = and i64 %cusan_isLocalShifted327, 1, !dbg !102
  %cusan_dynOff329 = mul i64 %cusan_isLocal328, 8, !dbg !102
  %cusan_dynOff330 = add i64 %cusan_dynOff329, 41, !dbg !102
  %cusan_tagPart331 = lshr i64 %cusan_origPtrInt325, %cusan_dynOff330, !dbg !102
  %cusan_tag332 = and i64 %cusan_tagPart331, 63, !dbg !102
  %cusan_shiftBaseSize333 = add i64 %cusan_tag332, 3, !dbg !102
  %cusan_leastBits334 = xor i64 %cusan_origPtrInt325, %cusan_gepPtrInt326, !dbg !102
  %cusan_isInvalid335 = lshr i64 %cusan_leastBits334, %cusan_shiftBaseSize333, !dbg !102
  %cusan_isInvalidCmp336 = icmp ugt i64 %cusan_isInvalid335, 0, !dbg !102
  %cusan_isInvalidZExt337 = zext i1 %cusan_isInvalidCmp336 to i64, !dbg !102
  %cusan_isInvalidShifted338 = shl i64 %cusan_isInvalidZExt337, 63, !dbg !102
  %cusan_newGEPInt339 = or i64 %cusan_gepPtrInt326, %cusan_isInvalidShifted338, !dbg !102
  %cusan_newGEP340 = inttoptr i64 %cusan_newGEPInt339 to ptr, !dbg !102
  %cusan_ptrInt1384 = ptrtoint ptr %cusan_newGEP340 to i64, !dbg !102
  %cusan_isInvalidPtr1385 = icmp uge i64 %cusan_ptrInt1384, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1386 = and i64 %cusan_ptrInt1384, -1152640029630136321, !dbg !102
  %cusan_rawPtr1387 = inttoptr i64 %cusan_rawPtrInt1386 to ptr, !dbg !102
  %cusan_isLocalShifted1388 = lshr i64 %cusan_ptrInt1384, 48, !dbg !102
  %cusan_isLocal1389 = and i64 %cusan_isLocalShifted1388, 1, !dbg !102
  %cusan_dynOff1390 = mul i64 %cusan_isLocal1389, 8, !dbg !102
  %cusan_dynOff1391 = add i64 %cusan_dynOff1390, 41, !dbg !102
  %cusan_ptrEpoch1392 = lshr i64 %cusan_ptrInt1384, 54, !dbg !102
  %cusan_ptrEpochCast1393 = trunc i64 %cusan_ptrEpoch1392 to i8, !dbg !102
  %cusan_isEpochInvalid1394 = icmp ugt i8 %cusan_ptrEpochCast1393, %cusan_epochRem, !dbg !102
  %cusan_isLocali11395 = trunc i64 %cusan_isLocal1389 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1396 = and i1 %cusan_isEpochInvalid1394, %cusan_isLocali11395, !dbg !102
  %cusan_tagPart1397 = lshr i64 %cusan_ptrInt1384, %cusan_dynOff1391, !dbg !102
  %cusan_tag1398 = and i64 %cusan_tagPart1397, 63, !dbg !102
  %cusan_alignMask1399 = shl i64 8, %cusan_tag1398, !dbg !102
  %cusan_alignMask1400 = sub i64 %cusan_alignMask1399, 1, !dbg !102
  %cusan_alignMask1401 = xor i64 %cusan_alignMask1400, -1, !dbg !102
  %cusan_alignedPtrInt1402 = and i64 %cusan_rawPtrInt1386, %cusan_alignMask1401, !dbg !102
  %cusan_alignedPtr1403 = inttoptr i64 %cusan_alignedPtrInt1402 to ptr, !dbg !102
  %cusan_exactSize1404 = load i64, ptr %cusan_alignedPtr1403, align 8, !dbg !102
  %cusan_bound1405 = add i64 %cusan_rawPtrInt1386, 4, !dbg !102
  %cusan_sizeBound1406 = add i64 %cusan_alignedPtrInt1402, %cusan_exactSize1404, !dbg !102
  %cusan_isInvalid1407 = icmp ugt i64 %cusan_bound1405, %cusan_sizeBound1406, !dbg !102
  %cusan_accessOff1408 = sub i64 %cusan_rawPtrInt1386, %cusan_alignedPtrInt1402, !dbg !102
  %cusan_isInvalidLeft1409 = icmp slt i64 %cusan_accessOff1408, 8, !dbg !102
  %cusan_isInvalid1410 = or i1 %cusan_isInvalid1407, %cusan_isInvalidLeft1409, !dbg !102
  %cusan_isInvalidFinal1411 = or i1 %cusan_isInvalid1410, %cusan_isInvalidPtr1385, !dbg !102
  %cusan_isInvalidOrEpoch1412 = or i1 %cusan_isInvalidFinal1411, %cusan_isEpochInvalidOrPtr1396, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1412, label %cusan_warn1413, label %mem.cont1414, !dbg !102, !prof !15

mem.cont1414:                                     ; preds = %cusan_warn1413, %mem.cont1383
  store i32 %235, ptr %cusan_rawPtr1387, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %237 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 3, i64 %152, !dbg !100
  %cusan_lowerV1415 = ptrtoint ptr %237 to i64, !dbg !100
  %238 = add i64 %cusan_lowerV1415, 4, !dbg !100
  %cusan_isInvalidRight1416 = icmp ugt i64 %238, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1417 = sub i64 %cusan_lowerV1415, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1418 = icmp slt i64 %cusan_accessOff1417, 0, !dbg !100
  %cusan_isInvalid1419 = or i1 %cusan_isInvalidRight1416, %cusan_isInvalidLeft1418, !dbg !100
  br i1 %cusan_isInvalid1419, label %cusan_warn1420, label %mem.cont1421, !dbg !100, !prof !15

mem.cont1421:                                     ; preds = %cusan_warn1420, %mem.cont1414
  %239 = load i32, ptr %237, align 4, !dbg !100, !tbaa !36
  %240 = getelementptr inbounds i32, ptr %1, i64 %50, !dbg !101
  %cusan_origPtrInt341 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt342 = ptrtoint ptr %240 to i64, !dbg !102
  %cusan_isLocalShifted343 = lshr i64 %cusan_origPtrInt341, 48, !dbg !102
  %cusan_isLocal344 = and i64 %cusan_isLocalShifted343, 1, !dbg !102
  %cusan_dynOff345 = mul i64 %cusan_isLocal344, 8, !dbg !102
  %cusan_dynOff346 = add i64 %cusan_dynOff345, 41, !dbg !102
  %cusan_tagPart347 = lshr i64 %cusan_origPtrInt341, %cusan_dynOff346, !dbg !102
  %cusan_tag348 = and i64 %cusan_tagPart347, 63, !dbg !102
  %cusan_shiftBaseSize349 = add i64 %cusan_tag348, 3, !dbg !102
  %cusan_leastBits350 = xor i64 %cusan_origPtrInt341, %cusan_gepPtrInt342, !dbg !102
  %cusan_isInvalid351 = lshr i64 %cusan_leastBits350, %cusan_shiftBaseSize349, !dbg !102
  %cusan_isInvalidCmp352 = icmp ugt i64 %cusan_isInvalid351, 0, !dbg !102
  %cusan_isInvalidZExt353 = zext i1 %cusan_isInvalidCmp352 to i64, !dbg !102
  %cusan_isInvalidShifted354 = shl i64 %cusan_isInvalidZExt353, 63, !dbg !102
  %cusan_newGEPInt355 = or i64 %cusan_gepPtrInt342, %cusan_isInvalidShifted354, !dbg !102
  %cusan_newGEP356 = inttoptr i64 %cusan_newGEPInt355 to ptr, !dbg !102
  %cusan_ptrInt1422 = ptrtoint ptr %cusan_newGEP356 to i64, !dbg !102
  %cusan_isInvalidPtr1423 = icmp uge i64 %cusan_ptrInt1422, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1424 = and i64 %cusan_ptrInt1422, -1152640029630136321, !dbg !102
  %cusan_rawPtr1425 = inttoptr i64 %cusan_rawPtrInt1424 to ptr, !dbg !102
  %cusan_isLocalShifted1426 = lshr i64 %cusan_ptrInt1422, 48, !dbg !102
  %cusan_isLocal1427 = and i64 %cusan_isLocalShifted1426, 1, !dbg !102
  %cusan_dynOff1428 = mul i64 %cusan_isLocal1427, 8, !dbg !102
  %cusan_dynOff1429 = add i64 %cusan_dynOff1428, 41, !dbg !102
  %cusan_ptrEpoch1430 = lshr i64 %cusan_ptrInt1422, 54, !dbg !102
  %cusan_ptrEpochCast1431 = trunc i64 %cusan_ptrEpoch1430 to i8, !dbg !102
  %cusan_isEpochInvalid1432 = icmp ugt i8 %cusan_ptrEpochCast1431, %cusan_epochRem, !dbg !102
  %cusan_isLocali11433 = trunc i64 %cusan_isLocal1427 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1434 = and i1 %cusan_isEpochInvalid1432, %cusan_isLocali11433, !dbg !102
  %cusan_tagPart1435 = lshr i64 %cusan_ptrInt1422, %cusan_dynOff1429, !dbg !102
  %cusan_tag1436 = and i64 %cusan_tagPart1435, 63, !dbg !102
  %cusan_alignMask1437 = shl i64 8, %cusan_tag1436, !dbg !102
  %cusan_alignMask1438 = sub i64 %cusan_alignMask1437, 1, !dbg !102
  %cusan_alignMask1439 = xor i64 %cusan_alignMask1438, -1, !dbg !102
  %cusan_alignedPtrInt1440 = and i64 %cusan_rawPtrInt1424, %cusan_alignMask1439, !dbg !102
  %cusan_alignedPtr1441 = inttoptr i64 %cusan_alignedPtrInt1440 to ptr, !dbg !102
  %cusan_exactSize1442 = load i64, ptr %cusan_alignedPtr1441, align 8, !dbg !102
  %cusan_bound1443 = add i64 %cusan_rawPtrInt1424, 4, !dbg !102
  %cusan_sizeBound1444 = add i64 %cusan_alignedPtrInt1440, %cusan_exactSize1442, !dbg !102
  %cusan_isInvalid1445 = icmp ugt i64 %cusan_bound1443, %cusan_sizeBound1444, !dbg !102
  %cusan_accessOff1446 = sub i64 %cusan_rawPtrInt1424, %cusan_alignedPtrInt1440, !dbg !102
  %cusan_isInvalidLeft1447 = icmp slt i64 %cusan_accessOff1446, 8, !dbg !102
  %cusan_isInvalid1448 = or i1 %cusan_isInvalid1445, %cusan_isInvalidLeft1447, !dbg !102
  %cusan_isInvalidFinal1449 = or i1 %cusan_isInvalid1448, %cusan_isInvalidPtr1423, !dbg !102
  %cusan_isInvalidOrEpoch1450 = or i1 %cusan_isInvalidFinal1449, %cusan_isEpochInvalidOrPtr1434, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1450, label %cusan_warn1451, label %mem.cont1452, !dbg !102, !prof !15

mem.cont1452:                                     ; preds = %cusan_warn1451, %mem.cont1421
  store i32 %239, ptr %cusan_rawPtr1425, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %241 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 4, i64 %152, !dbg !100
  %cusan_lowerV1453 = ptrtoint ptr %241 to i64, !dbg !100
  %242 = add i64 %cusan_lowerV1453, 4, !dbg !100
  %cusan_isInvalidRight1454 = icmp ugt i64 %242, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1455 = sub i64 %cusan_lowerV1453, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1456 = icmp slt i64 %cusan_accessOff1455, 0, !dbg !100
  %cusan_isInvalid1457 = or i1 %cusan_isInvalidRight1454, %cusan_isInvalidLeft1456, !dbg !100
  br i1 %cusan_isInvalid1457, label %cusan_warn1458, label %mem.cont1459, !dbg !100, !prof !15

mem.cont1459:                                     ; preds = %cusan_warn1458, %mem.cont1452
  %243 = load i32, ptr %241, align 4, !dbg !100, !tbaa !36
  %244 = getelementptr inbounds i32, ptr %1, i64 %57, !dbg !101
  %cusan_origPtrInt357 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt358 = ptrtoint ptr %244 to i64, !dbg !102
  %cusan_isLocalShifted359 = lshr i64 %cusan_origPtrInt357, 48, !dbg !102
  %cusan_isLocal360 = and i64 %cusan_isLocalShifted359, 1, !dbg !102
  %cusan_dynOff361 = mul i64 %cusan_isLocal360, 8, !dbg !102
  %cusan_dynOff362 = add i64 %cusan_dynOff361, 41, !dbg !102
  %cusan_tagPart363 = lshr i64 %cusan_origPtrInt357, %cusan_dynOff362, !dbg !102
  %cusan_tag364 = and i64 %cusan_tagPart363, 63, !dbg !102
  %cusan_shiftBaseSize365 = add i64 %cusan_tag364, 3, !dbg !102
  %cusan_leastBits366 = xor i64 %cusan_origPtrInt357, %cusan_gepPtrInt358, !dbg !102
  %cusan_isInvalid367 = lshr i64 %cusan_leastBits366, %cusan_shiftBaseSize365, !dbg !102
  %cusan_isInvalidCmp368 = icmp ugt i64 %cusan_isInvalid367, 0, !dbg !102
  %cusan_isInvalidZExt369 = zext i1 %cusan_isInvalidCmp368 to i64, !dbg !102
  %cusan_isInvalidShifted370 = shl i64 %cusan_isInvalidZExt369, 63, !dbg !102
  %cusan_newGEPInt371 = or i64 %cusan_gepPtrInt358, %cusan_isInvalidShifted370, !dbg !102
  %cusan_newGEP372 = inttoptr i64 %cusan_newGEPInt371 to ptr, !dbg !102
  %cusan_ptrInt1460 = ptrtoint ptr %cusan_newGEP372 to i64, !dbg !102
  %cusan_isInvalidPtr1461 = icmp uge i64 %cusan_ptrInt1460, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1462 = and i64 %cusan_ptrInt1460, -1152640029630136321, !dbg !102
  %cusan_rawPtr1463 = inttoptr i64 %cusan_rawPtrInt1462 to ptr, !dbg !102
  %cusan_isLocalShifted1464 = lshr i64 %cusan_ptrInt1460, 48, !dbg !102
  %cusan_isLocal1465 = and i64 %cusan_isLocalShifted1464, 1, !dbg !102
  %cusan_dynOff1466 = mul i64 %cusan_isLocal1465, 8, !dbg !102
  %cusan_dynOff1467 = add i64 %cusan_dynOff1466, 41, !dbg !102
  %cusan_ptrEpoch1468 = lshr i64 %cusan_ptrInt1460, 54, !dbg !102
  %cusan_ptrEpochCast1469 = trunc i64 %cusan_ptrEpoch1468 to i8, !dbg !102
  %cusan_isEpochInvalid1470 = icmp ugt i8 %cusan_ptrEpochCast1469, %cusan_epochRem, !dbg !102
  %cusan_isLocali11471 = trunc i64 %cusan_isLocal1465 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1472 = and i1 %cusan_isEpochInvalid1470, %cusan_isLocali11471, !dbg !102
  %cusan_tagPart1473 = lshr i64 %cusan_ptrInt1460, %cusan_dynOff1467, !dbg !102
  %cusan_tag1474 = and i64 %cusan_tagPart1473, 63, !dbg !102
  %cusan_alignMask1475 = shl i64 8, %cusan_tag1474, !dbg !102
  %cusan_alignMask1476 = sub i64 %cusan_alignMask1475, 1, !dbg !102
  %cusan_alignMask1477 = xor i64 %cusan_alignMask1476, -1, !dbg !102
  %cusan_alignedPtrInt1478 = and i64 %cusan_rawPtrInt1462, %cusan_alignMask1477, !dbg !102
  %cusan_alignedPtr1479 = inttoptr i64 %cusan_alignedPtrInt1478 to ptr, !dbg !102
  %cusan_exactSize1480 = load i64, ptr %cusan_alignedPtr1479, align 8, !dbg !102
  %cusan_bound1481 = add i64 %cusan_rawPtrInt1462, 4, !dbg !102
  %cusan_sizeBound1482 = add i64 %cusan_alignedPtrInt1478, %cusan_exactSize1480, !dbg !102
  %cusan_isInvalid1483 = icmp ugt i64 %cusan_bound1481, %cusan_sizeBound1482, !dbg !102
  %cusan_accessOff1484 = sub i64 %cusan_rawPtrInt1462, %cusan_alignedPtrInt1478, !dbg !102
  %cusan_isInvalidLeft1485 = icmp slt i64 %cusan_accessOff1484, 8, !dbg !102
  %cusan_isInvalid1486 = or i1 %cusan_isInvalid1483, %cusan_isInvalidLeft1485, !dbg !102
  %cusan_isInvalidFinal1487 = or i1 %cusan_isInvalid1486, %cusan_isInvalidPtr1461, !dbg !102
  %cusan_isInvalidOrEpoch1488 = or i1 %cusan_isInvalidFinal1487, %cusan_isEpochInvalidOrPtr1472, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1488, label %cusan_warn1489, label %mem.cont1490, !dbg !102, !prof !15

mem.cont1490:                                     ; preds = %cusan_warn1489, %mem.cont1459
  store i32 %243, ptr %cusan_rawPtr1463, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %245 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 5, i64 %152, !dbg !100
  %cusan_lowerV1491 = ptrtoint ptr %245 to i64, !dbg !100
  %246 = add i64 %cusan_lowerV1491, 4, !dbg !100
  %cusan_isInvalidRight1492 = icmp ugt i64 %246, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1493 = sub i64 %cusan_lowerV1491, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1494 = icmp slt i64 %cusan_accessOff1493, 0, !dbg !100
  %cusan_isInvalid1495 = or i1 %cusan_isInvalidRight1492, %cusan_isInvalidLeft1494, !dbg !100
  br i1 %cusan_isInvalid1495, label %cusan_warn1496, label %mem.cont1497, !dbg !100, !prof !15

mem.cont1497:                                     ; preds = %cusan_warn1496, %mem.cont1490
  %247 = load i32, ptr %245, align 4, !dbg !100, !tbaa !36
  %248 = getelementptr inbounds i32, ptr %1, i64 %64, !dbg !101
  %cusan_origPtrInt373 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt374 = ptrtoint ptr %248 to i64, !dbg !102
  %cusan_isLocalShifted375 = lshr i64 %cusan_origPtrInt373, 48, !dbg !102
  %cusan_isLocal376 = and i64 %cusan_isLocalShifted375, 1, !dbg !102
  %cusan_dynOff377 = mul i64 %cusan_isLocal376, 8, !dbg !102
  %cusan_dynOff378 = add i64 %cusan_dynOff377, 41, !dbg !102
  %cusan_tagPart379 = lshr i64 %cusan_origPtrInt373, %cusan_dynOff378, !dbg !102
  %cusan_tag380 = and i64 %cusan_tagPart379, 63, !dbg !102
  %cusan_shiftBaseSize381 = add i64 %cusan_tag380, 3, !dbg !102
  %cusan_leastBits382 = xor i64 %cusan_origPtrInt373, %cusan_gepPtrInt374, !dbg !102
  %cusan_isInvalid383 = lshr i64 %cusan_leastBits382, %cusan_shiftBaseSize381, !dbg !102
  %cusan_isInvalidCmp384 = icmp ugt i64 %cusan_isInvalid383, 0, !dbg !102
  %cusan_isInvalidZExt385 = zext i1 %cusan_isInvalidCmp384 to i64, !dbg !102
  %cusan_isInvalidShifted386 = shl i64 %cusan_isInvalidZExt385, 63, !dbg !102
  %cusan_newGEPInt387 = or i64 %cusan_gepPtrInt374, %cusan_isInvalidShifted386, !dbg !102
  %cusan_newGEP388 = inttoptr i64 %cusan_newGEPInt387 to ptr, !dbg !102
  %cusan_ptrInt1498 = ptrtoint ptr %cusan_newGEP388 to i64, !dbg !102
  %cusan_isInvalidPtr1499 = icmp uge i64 %cusan_ptrInt1498, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1500 = and i64 %cusan_ptrInt1498, -1152640029630136321, !dbg !102
  %cusan_rawPtr1501 = inttoptr i64 %cusan_rawPtrInt1500 to ptr, !dbg !102
  %cusan_isLocalShifted1502 = lshr i64 %cusan_ptrInt1498, 48, !dbg !102
  %cusan_isLocal1503 = and i64 %cusan_isLocalShifted1502, 1, !dbg !102
  %cusan_dynOff1504 = mul i64 %cusan_isLocal1503, 8, !dbg !102
  %cusan_dynOff1505 = add i64 %cusan_dynOff1504, 41, !dbg !102
  %cusan_ptrEpoch1506 = lshr i64 %cusan_ptrInt1498, 54, !dbg !102
  %cusan_ptrEpochCast1507 = trunc i64 %cusan_ptrEpoch1506 to i8, !dbg !102
  %cusan_isEpochInvalid1508 = icmp ugt i8 %cusan_ptrEpochCast1507, %cusan_epochRem, !dbg !102
  %cusan_isLocali11509 = trunc i64 %cusan_isLocal1503 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1510 = and i1 %cusan_isEpochInvalid1508, %cusan_isLocali11509, !dbg !102
  %cusan_tagPart1511 = lshr i64 %cusan_ptrInt1498, %cusan_dynOff1505, !dbg !102
  %cusan_tag1512 = and i64 %cusan_tagPart1511, 63, !dbg !102
  %cusan_alignMask1513 = shl i64 8, %cusan_tag1512, !dbg !102
  %cusan_alignMask1514 = sub i64 %cusan_alignMask1513, 1, !dbg !102
  %cusan_alignMask1515 = xor i64 %cusan_alignMask1514, -1, !dbg !102
  %cusan_alignedPtrInt1516 = and i64 %cusan_rawPtrInt1500, %cusan_alignMask1515, !dbg !102
  %cusan_alignedPtr1517 = inttoptr i64 %cusan_alignedPtrInt1516 to ptr, !dbg !102
  %cusan_exactSize1518 = load i64, ptr %cusan_alignedPtr1517, align 8, !dbg !102
  %cusan_bound1519 = add i64 %cusan_rawPtrInt1500, 4, !dbg !102
  %cusan_sizeBound1520 = add i64 %cusan_alignedPtrInt1516, %cusan_exactSize1518, !dbg !102
  %cusan_isInvalid1521 = icmp ugt i64 %cusan_bound1519, %cusan_sizeBound1520, !dbg !102
  %cusan_accessOff1522 = sub i64 %cusan_rawPtrInt1500, %cusan_alignedPtrInt1516, !dbg !102
  %cusan_isInvalidLeft1523 = icmp slt i64 %cusan_accessOff1522, 8, !dbg !102
  %cusan_isInvalid1524 = or i1 %cusan_isInvalid1521, %cusan_isInvalidLeft1523, !dbg !102
  %cusan_isInvalidFinal1525 = or i1 %cusan_isInvalid1524, %cusan_isInvalidPtr1499, !dbg !102
  %cusan_isInvalidOrEpoch1526 = or i1 %cusan_isInvalidFinal1525, %cusan_isEpochInvalidOrPtr1510, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1526, label %cusan_warn1527, label %mem.cont1528, !dbg !102, !prof !15

mem.cont1528:                                     ; preds = %cusan_warn1527, %mem.cont1497
  store i32 %247, ptr %cusan_rawPtr1501, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %249 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 6, i64 %152, !dbg !100
  %cusan_lowerV1529 = ptrtoint ptr %249 to i64, !dbg !100
  %250 = add i64 %cusan_lowerV1529, 4, !dbg !100
  %cusan_isInvalidRight1530 = icmp ugt i64 %250, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1531 = sub i64 %cusan_lowerV1529, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1532 = icmp slt i64 %cusan_accessOff1531, 0, !dbg !100
  %cusan_isInvalid1533 = or i1 %cusan_isInvalidRight1530, %cusan_isInvalidLeft1532, !dbg !100
  br i1 %cusan_isInvalid1533, label %cusan_warn1534, label %mem.cont1535, !dbg !100, !prof !15

mem.cont1535:                                     ; preds = %cusan_warn1534, %mem.cont1528
  %251 = load i32, ptr %249, align 4, !dbg !100, !tbaa !36
  %252 = getelementptr inbounds i32, ptr %1, i64 %71, !dbg !101
  %cusan_origPtrInt389 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt390 = ptrtoint ptr %252 to i64, !dbg !102
  %cusan_isLocalShifted391 = lshr i64 %cusan_origPtrInt389, 48, !dbg !102
  %cusan_isLocal392 = and i64 %cusan_isLocalShifted391, 1, !dbg !102
  %cusan_dynOff393 = mul i64 %cusan_isLocal392, 8, !dbg !102
  %cusan_dynOff394 = add i64 %cusan_dynOff393, 41, !dbg !102
  %cusan_tagPart395 = lshr i64 %cusan_origPtrInt389, %cusan_dynOff394, !dbg !102
  %cusan_tag396 = and i64 %cusan_tagPart395, 63, !dbg !102
  %cusan_shiftBaseSize397 = add i64 %cusan_tag396, 3, !dbg !102
  %cusan_leastBits398 = xor i64 %cusan_origPtrInt389, %cusan_gepPtrInt390, !dbg !102
  %cusan_isInvalid399 = lshr i64 %cusan_leastBits398, %cusan_shiftBaseSize397, !dbg !102
  %cusan_isInvalidCmp400 = icmp ugt i64 %cusan_isInvalid399, 0, !dbg !102
  %cusan_isInvalidZExt401 = zext i1 %cusan_isInvalidCmp400 to i64, !dbg !102
  %cusan_isInvalidShifted402 = shl i64 %cusan_isInvalidZExt401, 63, !dbg !102
  %cusan_newGEPInt403 = or i64 %cusan_gepPtrInt390, %cusan_isInvalidShifted402, !dbg !102
  %cusan_newGEP404 = inttoptr i64 %cusan_newGEPInt403 to ptr, !dbg !102
  %cusan_ptrInt1536 = ptrtoint ptr %cusan_newGEP404 to i64, !dbg !102
  %cusan_isInvalidPtr1537 = icmp uge i64 %cusan_ptrInt1536, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1538 = and i64 %cusan_ptrInt1536, -1152640029630136321, !dbg !102
  %cusan_rawPtr1539 = inttoptr i64 %cusan_rawPtrInt1538 to ptr, !dbg !102
  %cusan_isLocalShifted1540 = lshr i64 %cusan_ptrInt1536, 48, !dbg !102
  %cusan_isLocal1541 = and i64 %cusan_isLocalShifted1540, 1, !dbg !102
  %cusan_dynOff1542 = mul i64 %cusan_isLocal1541, 8, !dbg !102
  %cusan_dynOff1543 = add i64 %cusan_dynOff1542, 41, !dbg !102
  %cusan_ptrEpoch1544 = lshr i64 %cusan_ptrInt1536, 54, !dbg !102
  %cusan_ptrEpochCast1545 = trunc i64 %cusan_ptrEpoch1544 to i8, !dbg !102
  %cusan_isEpochInvalid1546 = icmp ugt i8 %cusan_ptrEpochCast1545, %cusan_epochRem, !dbg !102
  %cusan_isLocali11547 = trunc i64 %cusan_isLocal1541 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1548 = and i1 %cusan_isEpochInvalid1546, %cusan_isLocali11547, !dbg !102
  %cusan_tagPart1549 = lshr i64 %cusan_ptrInt1536, %cusan_dynOff1543, !dbg !102
  %cusan_tag1550 = and i64 %cusan_tagPart1549, 63, !dbg !102
  %cusan_alignMask1551 = shl i64 8, %cusan_tag1550, !dbg !102
  %cusan_alignMask1552 = sub i64 %cusan_alignMask1551, 1, !dbg !102
  %cusan_alignMask1553 = xor i64 %cusan_alignMask1552, -1, !dbg !102
  %cusan_alignedPtrInt1554 = and i64 %cusan_rawPtrInt1538, %cusan_alignMask1553, !dbg !102
  %cusan_alignedPtr1555 = inttoptr i64 %cusan_alignedPtrInt1554 to ptr, !dbg !102
  %cusan_exactSize1556 = load i64, ptr %cusan_alignedPtr1555, align 8, !dbg !102
  %cusan_bound1557 = add i64 %cusan_rawPtrInt1538, 4, !dbg !102
  %cusan_sizeBound1558 = add i64 %cusan_alignedPtrInt1554, %cusan_exactSize1556, !dbg !102
  %cusan_isInvalid1559 = icmp ugt i64 %cusan_bound1557, %cusan_sizeBound1558, !dbg !102
  %cusan_accessOff1560 = sub i64 %cusan_rawPtrInt1538, %cusan_alignedPtrInt1554, !dbg !102
  %cusan_isInvalidLeft1561 = icmp slt i64 %cusan_accessOff1560, 8, !dbg !102
  %cusan_isInvalid1562 = or i1 %cusan_isInvalid1559, %cusan_isInvalidLeft1561, !dbg !102
  %cusan_isInvalidFinal1563 = or i1 %cusan_isInvalid1562, %cusan_isInvalidPtr1537, !dbg !102
  %cusan_isInvalidOrEpoch1564 = or i1 %cusan_isInvalidFinal1563, %cusan_isEpochInvalidOrPtr1548, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1564, label %cusan_warn1565, label %mem.cont1566, !dbg !102, !prof !15

mem.cont1566:                                     ; preds = %cusan_warn1565, %mem.cont1535
  store i32 %251, ptr %cusan_rawPtr1539, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %253 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 7, i64 %152, !dbg !100
  %cusan_lowerV1567 = ptrtoint ptr %253 to i64, !dbg !100
  %254 = add i64 %cusan_lowerV1567, 4, !dbg !100
  %cusan_isInvalidRight1568 = icmp ugt i64 %254, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1569 = sub i64 %cusan_lowerV1567, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1570 = icmp slt i64 %cusan_accessOff1569, 0, !dbg !100
  %cusan_isInvalid1571 = or i1 %cusan_isInvalidRight1568, %cusan_isInvalidLeft1570, !dbg !100
  br i1 %cusan_isInvalid1571, label %cusan_warn1572, label %mem.cont1573, !dbg !100, !prof !15

mem.cont1573:                                     ; preds = %cusan_warn1572, %mem.cont1566
  %255 = load i32, ptr %253, align 4, !dbg !100, !tbaa !36
  %256 = getelementptr inbounds i32, ptr %1, i64 %78, !dbg !101
  %cusan_origPtrInt405 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt406 = ptrtoint ptr %256 to i64, !dbg !102
  %cusan_isLocalShifted407 = lshr i64 %cusan_origPtrInt405, 48, !dbg !102
  %cusan_isLocal408 = and i64 %cusan_isLocalShifted407, 1, !dbg !102
  %cusan_dynOff409 = mul i64 %cusan_isLocal408, 8, !dbg !102
  %cusan_dynOff410 = add i64 %cusan_dynOff409, 41, !dbg !102
  %cusan_tagPart411 = lshr i64 %cusan_origPtrInt405, %cusan_dynOff410, !dbg !102
  %cusan_tag412 = and i64 %cusan_tagPart411, 63, !dbg !102
  %cusan_shiftBaseSize413 = add i64 %cusan_tag412, 3, !dbg !102
  %cusan_leastBits414 = xor i64 %cusan_origPtrInt405, %cusan_gepPtrInt406, !dbg !102
  %cusan_isInvalid415 = lshr i64 %cusan_leastBits414, %cusan_shiftBaseSize413, !dbg !102
  %cusan_isInvalidCmp416 = icmp ugt i64 %cusan_isInvalid415, 0, !dbg !102
  %cusan_isInvalidZExt417 = zext i1 %cusan_isInvalidCmp416 to i64, !dbg !102
  %cusan_isInvalidShifted418 = shl i64 %cusan_isInvalidZExt417, 63, !dbg !102
  %cusan_newGEPInt419 = or i64 %cusan_gepPtrInt406, %cusan_isInvalidShifted418, !dbg !102
  %cusan_newGEP420 = inttoptr i64 %cusan_newGEPInt419 to ptr, !dbg !102
  %cusan_ptrInt1574 = ptrtoint ptr %cusan_newGEP420 to i64, !dbg !102
  %cusan_isInvalidPtr1575 = icmp uge i64 %cusan_ptrInt1574, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1576 = and i64 %cusan_ptrInt1574, -1152640029630136321, !dbg !102
  %cusan_rawPtr1577 = inttoptr i64 %cusan_rawPtrInt1576 to ptr, !dbg !102
  %cusan_isLocalShifted1578 = lshr i64 %cusan_ptrInt1574, 48, !dbg !102
  %cusan_isLocal1579 = and i64 %cusan_isLocalShifted1578, 1, !dbg !102
  %cusan_dynOff1580 = mul i64 %cusan_isLocal1579, 8, !dbg !102
  %cusan_dynOff1581 = add i64 %cusan_dynOff1580, 41, !dbg !102
  %cusan_ptrEpoch1582 = lshr i64 %cusan_ptrInt1574, 54, !dbg !102
  %cusan_ptrEpochCast1583 = trunc i64 %cusan_ptrEpoch1582 to i8, !dbg !102
  %cusan_isEpochInvalid1584 = icmp ugt i8 %cusan_ptrEpochCast1583, %cusan_epochRem, !dbg !102
  %cusan_isLocali11585 = trunc i64 %cusan_isLocal1579 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1586 = and i1 %cusan_isEpochInvalid1584, %cusan_isLocali11585, !dbg !102
  %cusan_tagPart1587 = lshr i64 %cusan_ptrInt1574, %cusan_dynOff1581, !dbg !102
  %cusan_tag1588 = and i64 %cusan_tagPart1587, 63, !dbg !102
  %cusan_alignMask1589 = shl i64 8, %cusan_tag1588, !dbg !102
  %cusan_alignMask1590 = sub i64 %cusan_alignMask1589, 1, !dbg !102
  %cusan_alignMask1591 = xor i64 %cusan_alignMask1590, -1, !dbg !102
  %cusan_alignedPtrInt1592 = and i64 %cusan_rawPtrInt1576, %cusan_alignMask1591, !dbg !102
  %cusan_alignedPtr1593 = inttoptr i64 %cusan_alignedPtrInt1592 to ptr, !dbg !102
  %cusan_exactSize1594 = load i64, ptr %cusan_alignedPtr1593, align 8, !dbg !102
  %cusan_bound1595 = add i64 %cusan_rawPtrInt1576, 4, !dbg !102
  %cusan_sizeBound1596 = add i64 %cusan_alignedPtrInt1592, %cusan_exactSize1594, !dbg !102
  %cusan_isInvalid1597 = icmp ugt i64 %cusan_bound1595, %cusan_sizeBound1596, !dbg !102
  %cusan_accessOff1598 = sub i64 %cusan_rawPtrInt1576, %cusan_alignedPtrInt1592, !dbg !102
  %cusan_isInvalidLeft1599 = icmp slt i64 %cusan_accessOff1598, 8, !dbg !102
  %cusan_isInvalid1600 = or i1 %cusan_isInvalid1597, %cusan_isInvalidLeft1599, !dbg !102
  %cusan_isInvalidFinal1601 = or i1 %cusan_isInvalid1600, %cusan_isInvalidPtr1575, !dbg !102
  %cusan_isInvalidOrEpoch1602 = or i1 %cusan_isInvalidFinal1601, %cusan_isEpochInvalidOrPtr1586, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1602, label %cusan_warn1603, label %mem.cont1604, !dbg !102, !prof !15

mem.cont1604:                                     ; preds = %cusan_warn1603, %mem.cont1573
  store i32 %255, ptr %cusan_rawPtr1577, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %257 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 8, i64 %152, !dbg !100
  %cusan_lowerV1605 = ptrtoint ptr %257 to i64, !dbg !100
  %258 = add i64 %cusan_lowerV1605, 4, !dbg !100
  %cusan_isInvalidRight1606 = icmp ugt i64 %258, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1607 = sub i64 %cusan_lowerV1605, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1608 = icmp slt i64 %cusan_accessOff1607, 0, !dbg !100
  %cusan_isInvalid1609 = or i1 %cusan_isInvalidRight1606, %cusan_isInvalidLeft1608, !dbg !100
  br i1 %cusan_isInvalid1609, label %cusan_warn1610, label %mem.cont1611, !dbg !100, !prof !15

mem.cont1611:                                     ; preds = %cusan_warn1610, %mem.cont1604
  %259 = load i32, ptr %257, align 4, !dbg !100, !tbaa !36
  %260 = getelementptr inbounds i32, ptr %1, i64 %85, !dbg !101
  %cusan_origPtrInt421 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt422 = ptrtoint ptr %260 to i64, !dbg !102
  %cusan_isLocalShifted423 = lshr i64 %cusan_origPtrInt421, 48, !dbg !102
  %cusan_isLocal424 = and i64 %cusan_isLocalShifted423, 1, !dbg !102
  %cusan_dynOff425 = mul i64 %cusan_isLocal424, 8, !dbg !102
  %cusan_dynOff426 = add i64 %cusan_dynOff425, 41, !dbg !102
  %cusan_tagPart427 = lshr i64 %cusan_origPtrInt421, %cusan_dynOff426, !dbg !102
  %cusan_tag428 = and i64 %cusan_tagPart427, 63, !dbg !102
  %cusan_shiftBaseSize429 = add i64 %cusan_tag428, 3, !dbg !102
  %cusan_leastBits430 = xor i64 %cusan_origPtrInt421, %cusan_gepPtrInt422, !dbg !102
  %cusan_isInvalid431 = lshr i64 %cusan_leastBits430, %cusan_shiftBaseSize429, !dbg !102
  %cusan_isInvalidCmp432 = icmp ugt i64 %cusan_isInvalid431, 0, !dbg !102
  %cusan_isInvalidZExt433 = zext i1 %cusan_isInvalidCmp432 to i64, !dbg !102
  %cusan_isInvalidShifted434 = shl i64 %cusan_isInvalidZExt433, 63, !dbg !102
  %cusan_newGEPInt435 = or i64 %cusan_gepPtrInt422, %cusan_isInvalidShifted434, !dbg !102
  %cusan_newGEP436 = inttoptr i64 %cusan_newGEPInt435 to ptr, !dbg !102
  %cusan_ptrInt1612 = ptrtoint ptr %cusan_newGEP436 to i64, !dbg !102
  %cusan_isInvalidPtr1613 = icmp uge i64 %cusan_ptrInt1612, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1614 = and i64 %cusan_ptrInt1612, -1152640029630136321, !dbg !102
  %cusan_rawPtr1615 = inttoptr i64 %cusan_rawPtrInt1614 to ptr, !dbg !102
  %cusan_isLocalShifted1616 = lshr i64 %cusan_ptrInt1612, 48, !dbg !102
  %cusan_isLocal1617 = and i64 %cusan_isLocalShifted1616, 1, !dbg !102
  %cusan_dynOff1618 = mul i64 %cusan_isLocal1617, 8, !dbg !102
  %cusan_dynOff1619 = add i64 %cusan_dynOff1618, 41, !dbg !102
  %cusan_ptrEpoch1620 = lshr i64 %cusan_ptrInt1612, 54, !dbg !102
  %cusan_ptrEpochCast1621 = trunc i64 %cusan_ptrEpoch1620 to i8, !dbg !102
  %cusan_isEpochInvalid1622 = icmp ugt i8 %cusan_ptrEpochCast1621, %cusan_epochRem, !dbg !102
  %cusan_isLocali11623 = trunc i64 %cusan_isLocal1617 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1624 = and i1 %cusan_isEpochInvalid1622, %cusan_isLocali11623, !dbg !102
  %cusan_tagPart1625 = lshr i64 %cusan_ptrInt1612, %cusan_dynOff1619, !dbg !102
  %cusan_tag1626 = and i64 %cusan_tagPart1625, 63, !dbg !102
  %cusan_alignMask1627 = shl i64 8, %cusan_tag1626, !dbg !102
  %cusan_alignMask1628 = sub i64 %cusan_alignMask1627, 1, !dbg !102
  %cusan_alignMask1629 = xor i64 %cusan_alignMask1628, -1, !dbg !102
  %cusan_alignedPtrInt1630 = and i64 %cusan_rawPtrInt1614, %cusan_alignMask1629, !dbg !102
  %cusan_alignedPtr1631 = inttoptr i64 %cusan_alignedPtrInt1630 to ptr, !dbg !102
  %cusan_exactSize1632 = load i64, ptr %cusan_alignedPtr1631, align 8, !dbg !102
  %cusan_bound1633 = add i64 %cusan_rawPtrInt1614, 4, !dbg !102
  %cusan_sizeBound1634 = add i64 %cusan_alignedPtrInt1630, %cusan_exactSize1632, !dbg !102
  %cusan_isInvalid1635 = icmp ugt i64 %cusan_bound1633, %cusan_sizeBound1634, !dbg !102
  %cusan_accessOff1636 = sub i64 %cusan_rawPtrInt1614, %cusan_alignedPtrInt1630, !dbg !102
  %cusan_isInvalidLeft1637 = icmp slt i64 %cusan_accessOff1636, 8, !dbg !102
  %cusan_isInvalid1638 = or i1 %cusan_isInvalid1635, %cusan_isInvalidLeft1637, !dbg !102
  %cusan_isInvalidFinal1639 = or i1 %cusan_isInvalid1638, %cusan_isInvalidPtr1613, !dbg !102
  %cusan_isInvalidOrEpoch1640 = or i1 %cusan_isInvalidFinal1639, %cusan_isEpochInvalidOrPtr1624, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1640, label %cusan_warn1641, label %mem.cont1642, !dbg !102, !prof !15

mem.cont1642:                                     ; preds = %cusan_warn1641, %mem.cont1611
  store i32 %259, ptr %cusan_rawPtr1615, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %261 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 9, i64 %152, !dbg !100
  %cusan_lowerV1643 = ptrtoint ptr %261 to i64, !dbg !100
  %262 = add i64 %cusan_lowerV1643, 4, !dbg !100
  %cusan_isInvalidRight1644 = icmp ugt i64 %262, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1645 = sub i64 %cusan_lowerV1643, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1646 = icmp slt i64 %cusan_accessOff1645, 0, !dbg !100
  %cusan_isInvalid1647 = or i1 %cusan_isInvalidRight1644, %cusan_isInvalidLeft1646, !dbg !100
  br i1 %cusan_isInvalid1647, label %cusan_warn1648, label %mem.cont1649, !dbg !100, !prof !15

mem.cont1649:                                     ; preds = %cusan_warn1648, %mem.cont1642
  %263 = load i32, ptr %261, align 4, !dbg !100, !tbaa !36
  %264 = getelementptr inbounds i32, ptr %1, i64 %92, !dbg !101
  %cusan_origPtrInt437 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt438 = ptrtoint ptr %264 to i64, !dbg !102
  %cusan_isLocalShifted439 = lshr i64 %cusan_origPtrInt437, 48, !dbg !102
  %cusan_isLocal440 = and i64 %cusan_isLocalShifted439, 1, !dbg !102
  %cusan_dynOff441 = mul i64 %cusan_isLocal440, 8, !dbg !102
  %cusan_dynOff442 = add i64 %cusan_dynOff441, 41, !dbg !102
  %cusan_tagPart443 = lshr i64 %cusan_origPtrInt437, %cusan_dynOff442, !dbg !102
  %cusan_tag444 = and i64 %cusan_tagPart443, 63, !dbg !102
  %cusan_shiftBaseSize445 = add i64 %cusan_tag444, 3, !dbg !102
  %cusan_leastBits446 = xor i64 %cusan_origPtrInt437, %cusan_gepPtrInt438, !dbg !102
  %cusan_isInvalid447 = lshr i64 %cusan_leastBits446, %cusan_shiftBaseSize445, !dbg !102
  %cusan_isInvalidCmp448 = icmp ugt i64 %cusan_isInvalid447, 0, !dbg !102
  %cusan_isInvalidZExt449 = zext i1 %cusan_isInvalidCmp448 to i64, !dbg !102
  %cusan_isInvalidShifted450 = shl i64 %cusan_isInvalidZExt449, 63, !dbg !102
  %cusan_newGEPInt451 = or i64 %cusan_gepPtrInt438, %cusan_isInvalidShifted450, !dbg !102
  %cusan_newGEP452 = inttoptr i64 %cusan_newGEPInt451 to ptr, !dbg !102
  %cusan_ptrInt1650 = ptrtoint ptr %cusan_newGEP452 to i64, !dbg !102
  %cusan_isInvalidPtr1651 = icmp uge i64 %cusan_ptrInt1650, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1652 = and i64 %cusan_ptrInt1650, -1152640029630136321, !dbg !102
  %cusan_rawPtr1653 = inttoptr i64 %cusan_rawPtrInt1652 to ptr, !dbg !102
  %cusan_isLocalShifted1654 = lshr i64 %cusan_ptrInt1650, 48, !dbg !102
  %cusan_isLocal1655 = and i64 %cusan_isLocalShifted1654, 1, !dbg !102
  %cusan_dynOff1656 = mul i64 %cusan_isLocal1655, 8, !dbg !102
  %cusan_dynOff1657 = add i64 %cusan_dynOff1656, 41, !dbg !102
  %cusan_ptrEpoch1658 = lshr i64 %cusan_ptrInt1650, 54, !dbg !102
  %cusan_ptrEpochCast1659 = trunc i64 %cusan_ptrEpoch1658 to i8, !dbg !102
  %cusan_isEpochInvalid1660 = icmp ugt i8 %cusan_ptrEpochCast1659, %cusan_epochRem, !dbg !102
  %cusan_isLocali11661 = trunc i64 %cusan_isLocal1655 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1662 = and i1 %cusan_isEpochInvalid1660, %cusan_isLocali11661, !dbg !102
  %cusan_tagPart1663 = lshr i64 %cusan_ptrInt1650, %cusan_dynOff1657, !dbg !102
  %cusan_tag1664 = and i64 %cusan_tagPart1663, 63, !dbg !102
  %cusan_alignMask1665 = shl i64 8, %cusan_tag1664, !dbg !102
  %cusan_alignMask1666 = sub i64 %cusan_alignMask1665, 1, !dbg !102
  %cusan_alignMask1667 = xor i64 %cusan_alignMask1666, -1, !dbg !102
  %cusan_alignedPtrInt1668 = and i64 %cusan_rawPtrInt1652, %cusan_alignMask1667, !dbg !102
  %cusan_alignedPtr1669 = inttoptr i64 %cusan_alignedPtrInt1668 to ptr, !dbg !102
  %cusan_exactSize1670 = load i64, ptr %cusan_alignedPtr1669, align 8, !dbg !102
  %cusan_bound1671 = add i64 %cusan_rawPtrInt1652, 4, !dbg !102
  %cusan_sizeBound1672 = add i64 %cusan_alignedPtrInt1668, %cusan_exactSize1670, !dbg !102
  %cusan_isInvalid1673 = icmp ugt i64 %cusan_bound1671, %cusan_sizeBound1672, !dbg !102
  %cusan_accessOff1674 = sub i64 %cusan_rawPtrInt1652, %cusan_alignedPtrInt1668, !dbg !102
  %cusan_isInvalidLeft1675 = icmp slt i64 %cusan_accessOff1674, 8, !dbg !102
  %cusan_isInvalid1676 = or i1 %cusan_isInvalid1673, %cusan_isInvalidLeft1675, !dbg !102
  %cusan_isInvalidFinal1677 = or i1 %cusan_isInvalid1676, %cusan_isInvalidPtr1651, !dbg !102
  %cusan_isInvalidOrEpoch1678 = or i1 %cusan_isInvalidFinal1677, %cusan_isEpochInvalidOrPtr1662, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1678, label %cusan_warn1679, label %mem.cont1680, !dbg !102, !prof !15

mem.cont1680:                                     ; preds = %cusan_warn1679, %mem.cont1649
  store i32 %263, ptr %cusan_rawPtr1653, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %265 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 10, i64 %152, !dbg !100
  %cusan_lowerV1681 = ptrtoint ptr %265 to i64, !dbg !100
  %266 = add i64 %cusan_lowerV1681, 4, !dbg !100
  %cusan_isInvalidRight1682 = icmp ugt i64 %266, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1683 = sub i64 %cusan_lowerV1681, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1684 = icmp slt i64 %cusan_accessOff1683, 0, !dbg !100
  %cusan_isInvalid1685 = or i1 %cusan_isInvalidRight1682, %cusan_isInvalidLeft1684, !dbg !100
  br i1 %cusan_isInvalid1685, label %cusan_warn1686, label %mem.cont1687, !dbg !100, !prof !15

mem.cont1687:                                     ; preds = %cusan_warn1686, %mem.cont1680
  %267 = load i32, ptr %265, align 4, !dbg !100, !tbaa !36
  %268 = getelementptr inbounds i32, ptr %1, i64 %99, !dbg !101
  %cusan_origPtrInt453 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt454 = ptrtoint ptr %268 to i64, !dbg !102
  %cusan_isLocalShifted455 = lshr i64 %cusan_origPtrInt453, 48, !dbg !102
  %cusan_isLocal456 = and i64 %cusan_isLocalShifted455, 1, !dbg !102
  %cusan_dynOff457 = mul i64 %cusan_isLocal456, 8, !dbg !102
  %cusan_dynOff458 = add i64 %cusan_dynOff457, 41, !dbg !102
  %cusan_tagPart459 = lshr i64 %cusan_origPtrInt453, %cusan_dynOff458, !dbg !102
  %cusan_tag460 = and i64 %cusan_tagPart459, 63, !dbg !102
  %cusan_shiftBaseSize461 = add i64 %cusan_tag460, 3, !dbg !102
  %cusan_leastBits462 = xor i64 %cusan_origPtrInt453, %cusan_gepPtrInt454, !dbg !102
  %cusan_isInvalid463 = lshr i64 %cusan_leastBits462, %cusan_shiftBaseSize461, !dbg !102
  %cusan_isInvalidCmp464 = icmp ugt i64 %cusan_isInvalid463, 0, !dbg !102
  %cusan_isInvalidZExt465 = zext i1 %cusan_isInvalidCmp464 to i64, !dbg !102
  %cusan_isInvalidShifted466 = shl i64 %cusan_isInvalidZExt465, 63, !dbg !102
  %cusan_newGEPInt467 = or i64 %cusan_gepPtrInt454, %cusan_isInvalidShifted466, !dbg !102
  %cusan_newGEP468 = inttoptr i64 %cusan_newGEPInt467 to ptr, !dbg !102
  %cusan_ptrInt1688 = ptrtoint ptr %cusan_newGEP468 to i64, !dbg !102
  %cusan_isInvalidPtr1689 = icmp uge i64 %cusan_ptrInt1688, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1690 = and i64 %cusan_ptrInt1688, -1152640029630136321, !dbg !102
  %cusan_rawPtr1691 = inttoptr i64 %cusan_rawPtrInt1690 to ptr, !dbg !102
  %cusan_isLocalShifted1692 = lshr i64 %cusan_ptrInt1688, 48, !dbg !102
  %cusan_isLocal1693 = and i64 %cusan_isLocalShifted1692, 1, !dbg !102
  %cusan_dynOff1694 = mul i64 %cusan_isLocal1693, 8, !dbg !102
  %cusan_dynOff1695 = add i64 %cusan_dynOff1694, 41, !dbg !102
  %cusan_ptrEpoch1696 = lshr i64 %cusan_ptrInt1688, 54, !dbg !102
  %cusan_ptrEpochCast1697 = trunc i64 %cusan_ptrEpoch1696 to i8, !dbg !102
  %cusan_isEpochInvalid1698 = icmp ugt i8 %cusan_ptrEpochCast1697, %cusan_epochRem, !dbg !102
  %cusan_isLocali11699 = trunc i64 %cusan_isLocal1693 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1700 = and i1 %cusan_isEpochInvalid1698, %cusan_isLocali11699, !dbg !102
  %cusan_tagPart1701 = lshr i64 %cusan_ptrInt1688, %cusan_dynOff1695, !dbg !102
  %cusan_tag1702 = and i64 %cusan_tagPart1701, 63, !dbg !102
  %cusan_alignMask1703 = shl i64 8, %cusan_tag1702, !dbg !102
  %cusan_alignMask1704 = sub i64 %cusan_alignMask1703, 1, !dbg !102
  %cusan_alignMask1705 = xor i64 %cusan_alignMask1704, -1, !dbg !102
  %cusan_alignedPtrInt1706 = and i64 %cusan_rawPtrInt1690, %cusan_alignMask1705, !dbg !102
  %cusan_alignedPtr1707 = inttoptr i64 %cusan_alignedPtrInt1706 to ptr, !dbg !102
  %cusan_exactSize1708 = load i64, ptr %cusan_alignedPtr1707, align 8, !dbg !102
  %cusan_bound1709 = add i64 %cusan_rawPtrInt1690, 4, !dbg !102
  %cusan_sizeBound1710 = add i64 %cusan_alignedPtrInt1706, %cusan_exactSize1708, !dbg !102
  %cusan_isInvalid1711 = icmp ugt i64 %cusan_bound1709, %cusan_sizeBound1710, !dbg !102
  %cusan_accessOff1712 = sub i64 %cusan_rawPtrInt1690, %cusan_alignedPtrInt1706, !dbg !102
  %cusan_isInvalidLeft1713 = icmp slt i64 %cusan_accessOff1712, 8, !dbg !102
  %cusan_isInvalid1714 = or i1 %cusan_isInvalid1711, %cusan_isInvalidLeft1713, !dbg !102
  %cusan_isInvalidFinal1715 = or i1 %cusan_isInvalid1714, %cusan_isInvalidPtr1689, !dbg !102
  %cusan_isInvalidOrEpoch1716 = or i1 %cusan_isInvalidFinal1715, %cusan_isEpochInvalidOrPtr1700, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1716, label %cusan_warn1717, label %mem.cont1718, !dbg !102, !prof !15

mem.cont1718:                                     ; preds = %cusan_warn1717, %mem.cont1687
  store i32 %267, ptr %cusan_rawPtr1691, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %269 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 11, i64 %152, !dbg !100
  %cusan_lowerV1719 = ptrtoint ptr %269 to i64, !dbg !100
  %270 = add i64 %cusan_lowerV1719, 4, !dbg !100
  %cusan_isInvalidRight1720 = icmp ugt i64 %270, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1721 = sub i64 %cusan_lowerV1719, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1722 = icmp slt i64 %cusan_accessOff1721, 0, !dbg !100
  %cusan_isInvalid1723 = or i1 %cusan_isInvalidRight1720, %cusan_isInvalidLeft1722, !dbg !100
  br i1 %cusan_isInvalid1723, label %cusan_warn1724, label %mem.cont1725, !dbg !100, !prof !15

mem.cont1725:                                     ; preds = %cusan_warn1724, %mem.cont1718
  %271 = load i32, ptr %269, align 4, !dbg !100, !tbaa !36
  %272 = getelementptr inbounds i32, ptr %1, i64 %106, !dbg !101
  %cusan_origPtrInt469 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt470 = ptrtoint ptr %272 to i64, !dbg !102
  %cusan_isLocalShifted471 = lshr i64 %cusan_origPtrInt469, 48, !dbg !102
  %cusan_isLocal472 = and i64 %cusan_isLocalShifted471, 1, !dbg !102
  %cusan_dynOff473 = mul i64 %cusan_isLocal472, 8, !dbg !102
  %cusan_dynOff474 = add i64 %cusan_dynOff473, 41, !dbg !102
  %cusan_tagPart475 = lshr i64 %cusan_origPtrInt469, %cusan_dynOff474, !dbg !102
  %cusan_tag476 = and i64 %cusan_tagPart475, 63, !dbg !102
  %cusan_shiftBaseSize477 = add i64 %cusan_tag476, 3, !dbg !102
  %cusan_leastBits478 = xor i64 %cusan_origPtrInt469, %cusan_gepPtrInt470, !dbg !102
  %cusan_isInvalid479 = lshr i64 %cusan_leastBits478, %cusan_shiftBaseSize477, !dbg !102
  %cusan_isInvalidCmp480 = icmp ugt i64 %cusan_isInvalid479, 0, !dbg !102
  %cusan_isInvalidZExt481 = zext i1 %cusan_isInvalidCmp480 to i64, !dbg !102
  %cusan_isInvalidShifted482 = shl i64 %cusan_isInvalidZExt481, 63, !dbg !102
  %cusan_newGEPInt483 = or i64 %cusan_gepPtrInt470, %cusan_isInvalidShifted482, !dbg !102
  %cusan_newGEP484 = inttoptr i64 %cusan_newGEPInt483 to ptr, !dbg !102
  %cusan_ptrInt1726 = ptrtoint ptr %cusan_newGEP484 to i64, !dbg !102
  %cusan_isInvalidPtr1727 = icmp uge i64 %cusan_ptrInt1726, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1728 = and i64 %cusan_ptrInt1726, -1152640029630136321, !dbg !102
  %cusan_rawPtr1729 = inttoptr i64 %cusan_rawPtrInt1728 to ptr, !dbg !102
  %cusan_isLocalShifted1730 = lshr i64 %cusan_ptrInt1726, 48, !dbg !102
  %cusan_isLocal1731 = and i64 %cusan_isLocalShifted1730, 1, !dbg !102
  %cusan_dynOff1732 = mul i64 %cusan_isLocal1731, 8, !dbg !102
  %cusan_dynOff1733 = add i64 %cusan_dynOff1732, 41, !dbg !102
  %cusan_ptrEpoch1734 = lshr i64 %cusan_ptrInt1726, 54, !dbg !102
  %cusan_ptrEpochCast1735 = trunc i64 %cusan_ptrEpoch1734 to i8, !dbg !102
  %cusan_isEpochInvalid1736 = icmp ugt i8 %cusan_ptrEpochCast1735, %cusan_epochRem, !dbg !102
  %cusan_isLocali11737 = trunc i64 %cusan_isLocal1731 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1738 = and i1 %cusan_isEpochInvalid1736, %cusan_isLocali11737, !dbg !102
  %cusan_tagPart1739 = lshr i64 %cusan_ptrInt1726, %cusan_dynOff1733, !dbg !102
  %cusan_tag1740 = and i64 %cusan_tagPart1739, 63, !dbg !102
  %cusan_alignMask1741 = shl i64 8, %cusan_tag1740, !dbg !102
  %cusan_alignMask1742 = sub i64 %cusan_alignMask1741, 1, !dbg !102
  %cusan_alignMask1743 = xor i64 %cusan_alignMask1742, -1, !dbg !102
  %cusan_alignedPtrInt1744 = and i64 %cusan_rawPtrInt1728, %cusan_alignMask1743, !dbg !102
  %cusan_alignedPtr1745 = inttoptr i64 %cusan_alignedPtrInt1744 to ptr, !dbg !102
  %cusan_exactSize1746 = load i64, ptr %cusan_alignedPtr1745, align 8, !dbg !102
  %cusan_bound1747 = add i64 %cusan_rawPtrInt1728, 4, !dbg !102
  %cusan_sizeBound1748 = add i64 %cusan_alignedPtrInt1744, %cusan_exactSize1746, !dbg !102
  %cusan_isInvalid1749 = icmp ugt i64 %cusan_bound1747, %cusan_sizeBound1748, !dbg !102
  %cusan_accessOff1750 = sub i64 %cusan_rawPtrInt1728, %cusan_alignedPtrInt1744, !dbg !102
  %cusan_isInvalidLeft1751 = icmp slt i64 %cusan_accessOff1750, 8, !dbg !102
  %cusan_isInvalid1752 = or i1 %cusan_isInvalid1749, %cusan_isInvalidLeft1751, !dbg !102
  %cusan_isInvalidFinal1753 = or i1 %cusan_isInvalid1752, %cusan_isInvalidPtr1727, !dbg !102
  %cusan_isInvalidOrEpoch1754 = or i1 %cusan_isInvalidFinal1753, %cusan_isEpochInvalidOrPtr1738, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1754, label %cusan_warn1755, label %mem.cont1756, !dbg !102, !prof !15

mem.cont1756:                                     ; preds = %cusan_warn1755, %mem.cont1725
  store i32 %271, ptr %cusan_rawPtr1729, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %273 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 12, i64 %152, !dbg !100
  %cusan_lowerV1757 = ptrtoint ptr %273 to i64, !dbg !100
  %274 = add i64 %cusan_lowerV1757, 4, !dbg !100
  %cusan_isInvalidRight1758 = icmp ugt i64 %274, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1759 = sub i64 %cusan_lowerV1757, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1760 = icmp slt i64 %cusan_accessOff1759, 0, !dbg !100
  %cusan_isInvalid1761 = or i1 %cusan_isInvalidRight1758, %cusan_isInvalidLeft1760, !dbg !100
  br i1 %cusan_isInvalid1761, label %cusan_warn1762, label %mem.cont1763, !dbg !100, !prof !15

mem.cont1763:                                     ; preds = %cusan_warn1762, %mem.cont1756
  %275 = load i32, ptr %273, align 4, !dbg !100, !tbaa !36
  %276 = getelementptr inbounds i32, ptr %1, i64 %113, !dbg !101
  %cusan_origPtrInt485 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt486 = ptrtoint ptr %276 to i64, !dbg !102
  %cusan_isLocalShifted487 = lshr i64 %cusan_origPtrInt485, 48, !dbg !102
  %cusan_isLocal488 = and i64 %cusan_isLocalShifted487, 1, !dbg !102
  %cusan_dynOff489 = mul i64 %cusan_isLocal488, 8, !dbg !102
  %cusan_dynOff490 = add i64 %cusan_dynOff489, 41, !dbg !102
  %cusan_tagPart491 = lshr i64 %cusan_origPtrInt485, %cusan_dynOff490, !dbg !102
  %cusan_tag492 = and i64 %cusan_tagPart491, 63, !dbg !102
  %cusan_shiftBaseSize493 = add i64 %cusan_tag492, 3, !dbg !102
  %cusan_leastBits494 = xor i64 %cusan_origPtrInt485, %cusan_gepPtrInt486, !dbg !102
  %cusan_isInvalid495 = lshr i64 %cusan_leastBits494, %cusan_shiftBaseSize493, !dbg !102
  %cusan_isInvalidCmp496 = icmp ugt i64 %cusan_isInvalid495, 0, !dbg !102
  %cusan_isInvalidZExt497 = zext i1 %cusan_isInvalidCmp496 to i64, !dbg !102
  %cusan_isInvalidShifted498 = shl i64 %cusan_isInvalidZExt497, 63, !dbg !102
  %cusan_newGEPInt499 = or i64 %cusan_gepPtrInt486, %cusan_isInvalidShifted498, !dbg !102
  %cusan_newGEP500 = inttoptr i64 %cusan_newGEPInt499 to ptr, !dbg !102
  %cusan_ptrInt1764 = ptrtoint ptr %cusan_newGEP500 to i64, !dbg !102
  %cusan_isInvalidPtr1765 = icmp uge i64 %cusan_ptrInt1764, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1766 = and i64 %cusan_ptrInt1764, -1152640029630136321, !dbg !102
  %cusan_rawPtr1767 = inttoptr i64 %cusan_rawPtrInt1766 to ptr, !dbg !102
  %cusan_isLocalShifted1768 = lshr i64 %cusan_ptrInt1764, 48, !dbg !102
  %cusan_isLocal1769 = and i64 %cusan_isLocalShifted1768, 1, !dbg !102
  %cusan_dynOff1770 = mul i64 %cusan_isLocal1769, 8, !dbg !102
  %cusan_dynOff1771 = add i64 %cusan_dynOff1770, 41, !dbg !102
  %cusan_ptrEpoch1772 = lshr i64 %cusan_ptrInt1764, 54, !dbg !102
  %cusan_ptrEpochCast1773 = trunc i64 %cusan_ptrEpoch1772 to i8, !dbg !102
  %cusan_isEpochInvalid1774 = icmp ugt i8 %cusan_ptrEpochCast1773, %cusan_epochRem, !dbg !102
  %cusan_isLocali11775 = trunc i64 %cusan_isLocal1769 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1776 = and i1 %cusan_isEpochInvalid1774, %cusan_isLocali11775, !dbg !102
  %cusan_tagPart1777 = lshr i64 %cusan_ptrInt1764, %cusan_dynOff1771, !dbg !102
  %cusan_tag1778 = and i64 %cusan_tagPart1777, 63, !dbg !102
  %cusan_alignMask1779 = shl i64 8, %cusan_tag1778, !dbg !102
  %cusan_alignMask1780 = sub i64 %cusan_alignMask1779, 1, !dbg !102
  %cusan_alignMask1781 = xor i64 %cusan_alignMask1780, -1, !dbg !102
  %cusan_alignedPtrInt1782 = and i64 %cusan_rawPtrInt1766, %cusan_alignMask1781, !dbg !102
  %cusan_alignedPtr1783 = inttoptr i64 %cusan_alignedPtrInt1782 to ptr, !dbg !102
  %cusan_exactSize1784 = load i64, ptr %cusan_alignedPtr1783, align 8, !dbg !102
  %cusan_bound1785 = add i64 %cusan_rawPtrInt1766, 4, !dbg !102
  %cusan_sizeBound1786 = add i64 %cusan_alignedPtrInt1782, %cusan_exactSize1784, !dbg !102
  %cusan_isInvalid1787 = icmp ugt i64 %cusan_bound1785, %cusan_sizeBound1786, !dbg !102
  %cusan_accessOff1788 = sub i64 %cusan_rawPtrInt1766, %cusan_alignedPtrInt1782, !dbg !102
  %cusan_isInvalidLeft1789 = icmp slt i64 %cusan_accessOff1788, 8, !dbg !102
  %cusan_isInvalid1790 = or i1 %cusan_isInvalid1787, %cusan_isInvalidLeft1789, !dbg !102
  %cusan_isInvalidFinal1791 = or i1 %cusan_isInvalid1790, %cusan_isInvalidPtr1765, !dbg !102
  %cusan_isInvalidOrEpoch1792 = or i1 %cusan_isInvalidFinal1791, %cusan_isEpochInvalidOrPtr1776, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1792, label %cusan_warn1793, label %mem.cont1794, !dbg !102, !prof !15

mem.cont1794:                                     ; preds = %cusan_warn1793, %mem.cont1763
  store i32 %275, ptr %cusan_rawPtr1767, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %277 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 13, i64 %152, !dbg !100
  %cusan_lowerV1795 = ptrtoint ptr %277 to i64, !dbg !100
  %278 = add i64 %cusan_lowerV1795, 4, !dbg !100
  %cusan_isInvalidRight1796 = icmp ugt i64 %278, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1797 = sub i64 %cusan_lowerV1795, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1798 = icmp slt i64 %cusan_accessOff1797, 0, !dbg !100
  %cusan_isInvalid1799 = or i1 %cusan_isInvalidRight1796, %cusan_isInvalidLeft1798, !dbg !100
  br i1 %cusan_isInvalid1799, label %cusan_warn1800, label %mem.cont1801, !dbg !100, !prof !15

mem.cont1801:                                     ; preds = %cusan_warn1800, %mem.cont1794
  %279 = load i32, ptr %277, align 4, !dbg !100, !tbaa !36
  %280 = getelementptr inbounds i32, ptr %1, i64 %120, !dbg !101
  %cusan_origPtrInt501 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt502 = ptrtoint ptr %280 to i64, !dbg !102
  %cusan_isLocalShifted503 = lshr i64 %cusan_origPtrInt501, 48, !dbg !102
  %cusan_isLocal504 = and i64 %cusan_isLocalShifted503, 1, !dbg !102
  %cusan_dynOff505 = mul i64 %cusan_isLocal504, 8, !dbg !102
  %cusan_dynOff506 = add i64 %cusan_dynOff505, 41, !dbg !102
  %cusan_tagPart507 = lshr i64 %cusan_origPtrInt501, %cusan_dynOff506, !dbg !102
  %cusan_tag508 = and i64 %cusan_tagPart507, 63, !dbg !102
  %cusan_shiftBaseSize509 = add i64 %cusan_tag508, 3, !dbg !102
  %cusan_leastBits510 = xor i64 %cusan_origPtrInt501, %cusan_gepPtrInt502, !dbg !102
  %cusan_isInvalid511 = lshr i64 %cusan_leastBits510, %cusan_shiftBaseSize509, !dbg !102
  %cusan_isInvalidCmp512 = icmp ugt i64 %cusan_isInvalid511, 0, !dbg !102
  %cusan_isInvalidZExt513 = zext i1 %cusan_isInvalidCmp512 to i64, !dbg !102
  %cusan_isInvalidShifted514 = shl i64 %cusan_isInvalidZExt513, 63, !dbg !102
  %cusan_newGEPInt515 = or i64 %cusan_gepPtrInt502, %cusan_isInvalidShifted514, !dbg !102
  %cusan_newGEP516 = inttoptr i64 %cusan_newGEPInt515 to ptr, !dbg !102
  %cusan_ptrInt1802 = ptrtoint ptr %cusan_newGEP516 to i64, !dbg !102
  %cusan_isInvalidPtr1803 = icmp uge i64 %cusan_ptrInt1802, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1804 = and i64 %cusan_ptrInt1802, -1152640029630136321, !dbg !102
  %cusan_rawPtr1805 = inttoptr i64 %cusan_rawPtrInt1804 to ptr, !dbg !102
  %cusan_isLocalShifted1806 = lshr i64 %cusan_ptrInt1802, 48, !dbg !102
  %cusan_isLocal1807 = and i64 %cusan_isLocalShifted1806, 1, !dbg !102
  %cusan_dynOff1808 = mul i64 %cusan_isLocal1807, 8, !dbg !102
  %cusan_dynOff1809 = add i64 %cusan_dynOff1808, 41, !dbg !102
  %cusan_ptrEpoch1810 = lshr i64 %cusan_ptrInt1802, 54, !dbg !102
  %cusan_ptrEpochCast1811 = trunc i64 %cusan_ptrEpoch1810 to i8, !dbg !102
  %cusan_isEpochInvalid1812 = icmp ugt i8 %cusan_ptrEpochCast1811, %cusan_epochRem, !dbg !102
  %cusan_isLocali11813 = trunc i64 %cusan_isLocal1807 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1814 = and i1 %cusan_isEpochInvalid1812, %cusan_isLocali11813, !dbg !102
  %cusan_tagPart1815 = lshr i64 %cusan_ptrInt1802, %cusan_dynOff1809, !dbg !102
  %cusan_tag1816 = and i64 %cusan_tagPart1815, 63, !dbg !102
  %cusan_alignMask1817 = shl i64 8, %cusan_tag1816, !dbg !102
  %cusan_alignMask1818 = sub i64 %cusan_alignMask1817, 1, !dbg !102
  %cusan_alignMask1819 = xor i64 %cusan_alignMask1818, -1, !dbg !102
  %cusan_alignedPtrInt1820 = and i64 %cusan_rawPtrInt1804, %cusan_alignMask1819, !dbg !102
  %cusan_alignedPtr1821 = inttoptr i64 %cusan_alignedPtrInt1820 to ptr, !dbg !102
  %cusan_exactSize1822 = load i64, ptr %cusan_alignedPtr1821, align 8, !dbg !102
  %cusan_bound1823 = add i64 %cusan_rawPtrInt1804, 4, !dbg !102
  %cusan_sizeBound1824 = add i64 %cusan_alignedPtrInt1820, %cusan_exactSize1822, !dbg !102
  %cusan_isInvalid1825 = icmp ugt i64 %cusan_bound1823, %cusan_sizeBound1824, !dbg !102
  %cusan_accessOff1826 = sub i64 %cusan_rawPtrInt1804, %cusan_alignedPtrInt1820, !dbg !102
  %cusan_isInvalidLeft1827 = icmp slt i64 %cusan_accessOff1826, 8, !dbg !102
  %cusan_isInvalid1828 = or i1 %cusan_isInvalid1825, %cusan_isInvalidLeft1827, !dbg !102
  %cusan_isInvalidFinal1829 = or i1 %cusan_isInvalid1828, %cusan_isInvalidPtr1803, !dbg !102
  %cusan_isInvalidOrEpoch1830 = or i1 %cusan_isInvalidFinal1829, %cusan_isEpochInvalidOrPtr1814, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1830, label %cusan_warn1831, label %mem.cont1832, !dbg !102, !prof !15

mem.cont1832:                                     ; preds = %cusan_warn1831, %mem.cont1801
  store i32 %279, ptr %cusan_rawPtr1805, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %281 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 14, i64 %152, !dbg !100
  %cusan_lowerV1833 = ptrtoint ptr %281 to i64, !dbg !100
  %282 = add i64 %cusan_lowerV1833, 4, !dbg !100
  %cusan_isInvalidRight1834 = icmp ugt i64 %282, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1835 = sub i64 %cusan_lowerV1833, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1836 = icmp slt i64 %cusan_accessOff1835, 0, !dbg !100
  %cusan_isInvalid1837 = or i1 %cusan_isInvalidRight1834, %cusan_isInvalidLeft1836, !dbg !100
  br i1 %cusan_isInvalid1837, label %cusan_warn1838, label %mem.cont1839, !dbg !100, !prof !15

mem.cont1839:                                     ; preds = %cusan_warn1838, %mem.cont1832
  %283 = load i32, ptr %281, align 4, !dbg !100, !tbaa !36
  %284 = getelementptr inbounds i32, ptr %1, i64 %127, !dbg !101
  %cusan_origPtrInt517 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt518 = ptrtoint ptr %284 to i64, !dbg !102
  %cusan_isLocalShifted519 = lshr i64 %cusan_origPtrInt517, 48, !dbg !102
  %cusan_isLocal520 = and i64 %cusan_isLocalShifted519, 1, !dbg !102
  %cusan_dynOff521 = mul i64 %cusan_isLocal520, 8, !dbg !102
  %cusan_dynOff522 = add i64 %cusan_dynOff521, 41, !dbg !102
  %cusan_tagPart523 = lshr i64 %cusan_origPtrInt517, %cusan_dynOff522, !dbg !102
  %cusan_tag524 = and i64 %cusan_tagPart523, 63, !dbg !102
  %cusan_shiftBaseSize525 = add i64 %cusan_tag524, 3, !dbg !102
  %cusan_leastBits526 = xor i64 %cusan_origPtrInt517, %cusan_gepPtrInt518, !dbg !102
  %cusan_isInvalid527 = lshr i64 %cusan_leastBits526, %cusan_shiftBaseSize525, !dbg !102
  %cusan_isInvalidCmp528 = icmp ugt i64 %cusan_isInvalid527, 0, !dbg !102
  %cusan_isInvalidZExt529 = zext i1 %cusan_isInvalidCmp528 to i64, !dbg !102
  %cusan_isInvalidShifted530 = shl i64 %cusan_isInvalidZExt529, 63, !dbg !102
  %cusan_newGEPInt531 = or i64 %cusan_gepPtrInt518, %cusan_isInvalidShifted530, !dbg !102
  %cusan_newGEP532 = inttoptr i64 %cusan_newGEPInt531 to ptr, !dbg !102
  %cusan_ptrInt1840 = ptrtoint ptr %cusan_newGEP532 to i64, !dbg !102
  %cusan_isInvalidPtr1841 = icmp uge i64 %cusan_ptrInt1840, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1842 = and i64 %cusan_ptrInt1840, -1152640029630136321, !dbg !102
  %cusan_rawPtr1843 = inttoptr i64 %cusan_rawPtrInt1842 to ptr, !dbg !102
  %cusan_isLocalShifted1844 = lshr i64 %cusan_ptrInt1840, 48, !dbg !102
  %cusan_isLocal1845 = and i64 %cusan_isLocalShifted1844, 1, !dbg !102
  %cusan_dynOff1846 = mul i64 %cusan_isLocal1845, 8, !dbg !102
  %cusan_dynOff1847 = add i64 %cusan_dynOff1846, 41, !dbg !102
  %cusan_ptrEpoch1848 = lshr i64 %cusan_ptrInt1840, 54, !dbg !102
  %cusan_ptrEpochCast1849 = trunc i64 %cusan_ptrEpoch1848 to i8, !dbg !102
  %cusan_isEpochInvalid1850 = icmp ugt i8 %cusan_ptrEpochCast1849, %cusan_epochRem, !dbg !102
  %cusan_isLocali11851 = trunc i64 %cusan_isLocal1845 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1852 = and i1 %cusan_isEpochInvalid1850, %cusan_isLocali11851, !dbg !102
  %cusan_tagPart1853 = lshr i64 %cusan_ptrInt1840, %cusan_dynOff1847, !dbg !102
  %cusan_tag1854 = and i64 %cusan_tagPart1853, 63, !dbg !102
  %cusan_alignMask1855 = shl i64 8, %cusan_tag1854, !dbg !102
  %cusan_alignMask1856 = sub i64 %cusan_alignMask1855, 1, !dbg !102
  %cusan_alignMask1857 = xor i64 %cusan_alignMask1856, -1, !dbg !102
  %cusan_alignedPtrInt1858 = and i64 %cusan_rawPtrInt1842, %cusan_alignMask1857, !dbg !102
  %cusan_alignedPtr1859 = inttoptr i64 %cusan_alignedPtrInt1858 to ptr, !dbg !102
  %cusan_exactSize1860 = load i64, ptr %cusan_alignedPtr1859, align 8, !dbg !102
  %cusan_bound1861 = add i64 %cusan_rawPtrInt1842, 4, !dbg !102
  %cusan_sizeBound1862 = add i64 %cusan_alignedPtrInt1858, %cusan_exactSize1860, !dbg !102
  %cusan_isInvalid1863 = icmp ugt i64 %cusan_bound1861, %cusan_sizeBound1862, !dbg !102
  %cusan_accessOff1864 = sub i64 %cusan_rawPtrInt1842, %cusan_alignedPtrInt1858, !dbg !102
  %cusan_isInvalidLeft1865 = icmp slt i64 %cusan_accessOff1864, 8, !dbg !102
  %cusan_isInvalid1866 = or i1 %cusan_isInvalid1863, %cusan_isInvalidLeft1865, !dbg !102
  %cusan_isInvalidFinal1867 = or i1 %cusan_isInvalid1866, %cusan_isInvalidPtr1841, !dbg !102
  %cusan_isInvalidOrEpoch1868 = or i1 %cusan_isInvalidFinal1867, %cusan_isEpochInvalidOrPtr1852, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1868, label %cusan_warn1869, label %mem.cont1870, !dbg !102, !prof !15

mem.cont1870:                                     ; preds = %cusan_warn1869, %mem.cont1839
  store i32 %283, ptr %cusan_rawPtr1843, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %285 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 15, i64 %152, !dbg !100
  %cusan_lowerV1871 = ptrtoint ptr %285 to i64, !dbg !100
  %286 = add i64 %cusan_lowerV1871, 4, !dbg !100
  %cusan_isInvalidRight1872 = icmp ugt i64 %286, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1873 = sub i64 %cusan_lowerV1871, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1874 = icmp slt i64 %cusan_accessOff1873, 0, !dbg !100
  %cusan_isInvalid1875 = or i1 %cusan_isInvalidRight1872, %cusan_isInvalidLeft1874, !dbg !100
  br i1 %cusan_isInvalid1875, label %cusan_warn1876, label %mem.cont1877, !dbg !100, !prof !15

mem.cont1877:                                     ; preds = %cusan_warn1876, %mem.cont1870
  %287 = load i32, ptr %285, align 4, !dbg !100, !tbaa !36
  %288 = getelementptr inbounds i32, ptr %1, i64 %134, !dbg !101
  %cusan_origPtrInt533 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt534 = ptrtoint ptr %288 to i64, !dbg !102
  %cusan_isLocalShifted535 = lshr i64 %cusan_origPtrInt533, 48, !dbg !102
  %cusan_isLocal536 = and i64 %cusan_isLocalShifted535, 1, !dbg !102
  %cusan_dynOff537 = mul i64 %cusan_isLocal536, 8, !dbg !102
  %cusan_dynOff538 = add i64 %cusan_dynOff537, 41, !dbg !102
  %cusan_tagPart539 = lshr i64 %cusan_origPtrInt533, %cusan_dynOff538, !dbg !102
  %cusan_tag540 = and i64 %cusan_tagPart539, 63, !dbg !102
  %cusan_shiftBaseSize541 = add i64 %cusan_tag540, 3, !dbg !102
  %cusan_leastBits542 = xor i64 %cusan_origPtrInt533, %cusan_gepPtrInt534, !dbg !102
  %cusan_isInvalid543 = lshr i64 %cusan_leastBits542, %cusan_shiftBaseSize541, !dbg !102
  %cusan_isInvalidCmp544 = icmp ugt i64 %cusan_isInvalid543, 0, !dbg !102
  %cusan_isInvalidZExt545 = zext i1 %cusan_isInvalidCmp544 to i64, !dbg !102
  %cusan_isInvalidShifted546 = shl i64 %cusan_isInvalidZExt545, 63, !dbg !102
  %cusan_newGEPInt547 = or i64 %cusan_gepPtrInt534, %cusan_isInvalidShifted546, !dbg !102
  %cusan_newGEP548 = inttoptr i64 %cusan_newGEPInt547 to ptr, !dbg !102
  %cusan_ptrInt1878 = ptrtoint ptr %cusan_newGEP548 to i64, !dbg !102
  %cusan_isInvalidPtr1879 = icmp uge i64 %cusan_ptrInt1878, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1880 = and i64 %cusan_ptrInt1878, -1152640029630136321, !dbg !102
  %cusan_rawPtr1881 = inttoptr i64 %cusan_rawPtrInt1880 to ptr, !dbg !102
  %cusan_isLocalShifted1882 = lshr i64 %cusan_ptrInt1878, 48, !dbg !102
  %cusan_isLocal1883 = and i64 %cusan_isLocalShifted1882, 1, !dbg !102
  %cusan_dynOff1884 = mul i64 %cusan_isLocal1883, 8, !dbg !102
  %cusan_dynOff1885 = add i64 %cusan_dynOff1884, 41, !dbg !102
  %cusan_ptrEpoch1886 = lshr i64 %cusan_ptrInt1878, 54, !dbg !102
  %cusan_ptrEpochCast1887 = trunc i64 %cusan_ptrEpoch1886 to i8, !dbg !102
  %cusan_isEpochInvalid1888 = icmp ugt i8 %cusan_ptrEpochCast1887, %cusan_epochRem, !dbg !102
  %cusan_isLocali11889 = trunc i64 %cusan_isLocal1883 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1890 = and i1 %cusan_isEpochInvalid1888, %cusan_isLocali11889, !dbg !102
  %cusan_tagPart1891 = lshr i64 %cusan_ptrInt1878, %cusan_dynOff1885, !dbg !102
  %cusan_tag1892 = and i64 %cusan_tagPart1891, 63, !dbg !102
  %cusan_alignMask1893 = shl i64 8, %cusan_tag1892, !dbg !102
  %cusan_alignMask1894 = sub i64 %cusan_alignMask1893, 1, !dbg !102
  %cusan_alignMask1895 = xor i64 %cusan_alignMask1894, -1, !dbg !102
  %cusan_alignedPtrInt1896 = and i64 %cusan_rawPtrInt1880, %cusan_alignMask1895, !dbg !102
  %cusan_alignedPtr1897 = inttoptr i64 %cusan_alignedPtrInt1896 to ptr, !dbg !102
  %cusan_exactSize1898 = load i64, ptr %cusan_alignedPtr1897, align 8, !dbg !102
  %cusan_bound1899 = add i64 %cusan_rawPtrInt1880, 4, !dbg !102
  %cusan_sizeBound1900 = add i64 %cusan_alignedPtrInt1896, %cusan_exactSize1898, !dbg !102
  %cusan_isInvalid1901 = icmp ugt i64 %cusan_bound1899, %cusan_sizeBound1900, !dbg !102
  %cusan_accessOff1902 = sub i64 %cusan_rawPtrInt1880, %cusan_alignedPtrInt1896, !dbg !102
  %cusan_isInvalidLeft1903 = icmp slt i64 %cusan_accessOff1902, 8, !dbg !102
  %cusan_isInvalid1904 = or i1 %cusan_isInvalid1901, %cusan_isInvalidLeft1903, !dbg !102
  %cusan_isInvalidFinal1905 = or i1 %cusan_isInvalid1904, %cusan_isInvalidPtr1879, !dbg !102
  %cusan_isInvalidOrEpoch1906 = or i1 %cusan_isInvalidFinal1905, %cusan_isEpochInvalidOrPtr1890, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1906, label %cusan_warn1907, label %mem.cont1908, !dbg !102, !prof !15

mem.cont1908:                                     ; preds = %cusan_warn1907, %mem.cont1877
  store i32 %287, ptr %cusan_rawPtr1881, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  %289 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 16, i64 %152, !dbg !100
  %cusan_lowerV1909 = ptrtoint ptr %289 to i64, !dbg !100
  %290 = add i64 %cusan_lowerV1909, 4, !dbg !100
  %cusan_isInvalidRight1910 = icmp ugt i64 %290, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !100
  %cusan_accessOff1911 = sub i64 %cusan_lowerV1909, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr) to i64), !dbg !100
  %cusan_isInvalidLeft1912 = icmp slt i64 %cusan_accessOff1911, 0, !dbg !100
  %cusan_isInvalid1913 = or i1 %cusan_isInvalidRight1910, %cusan_isInvalidLeft1912, !dbg !100
  br i1 %cusan_isInvalid1913, label %cusan_warn1914, label %mem.cont1915, !dbg !100, !prof !15

mem.cont1915:                                     ; preds = %cusan_warn1914, %mem.cont1908
  %291 = load i32, ptr %289, align 4, !dbg !100, !tbaa !36
  %292 = getelementptr inbounds i32, ptr %1, i64 %141, !dbg !101
  %cusan_origPtrInt549 = ptrtoint ptr %1 to i64, !dbg !102
  %cusan_gepPtrInt550 = ptrtoint ptr %292 to i64, !dbg !102
  %cusan_isLocalShifted551 = lshr i64 %cusan_origPtrInt549, 48, !dbg !102
  %cusan_isLocal552 = and i64 %cusan_isLocalShifted551, 1, !dbg !102
  %cusan_dynOff553 = mul i64 %cusan_isLocal552, 8, !dbg !102
  %cusan_dynOff554 = add i64 %cusan_dynOff553, 41, !dbg !102
  %cusan_tagPart555 = lshr i64 %cusan_origPtrInt549, %cusan_dynOff554, !dbg !102
  %cusan_tag556 = and i64 %cusan_tagPart555, 63, !dbg !102
  %cusan_shiftBaseSize557 = add i64 %cusan_tag556, 3, !dbg !102
  %cusan_leastBits558 = xor i64 %cusan_origPtrInt549, %cusan_gepPtrInt550, !dbg !102
  %cusan_isInvalid559 = lshr i64 %cusan_leastBits558, %cusan_shiftBaseSize557, !dbg !102
  %cusan_isInvalidCmp560 = icmp ugt i64 %cusan_isInvalid559, 0, !dbg !102
  %cusan_isInvalidZExt561 = zext i1 %cusan_isInvalidCmp560 to i64, !dbg !102
  %cusan_isInvalidShifted562 = shl i64 %cusan_isInvalidZExt561, 63, !dbg !102
  %cusan_newGEPInt563 = or i64 %cusan_gepPtrInt550, %cusan_isInvalidShifted562, !dbg !102
  %cusan_newGEP564 = inttoptr i64 %cusan_newGEPInt563 to ptr, !dbg !102
  %cusan_ptrInt1916 = ptrtoint ptr %cusan_newGEP564 to i64, !dbg !102
  %cusan_isInvalidPtr1917 = icmp uge i64 %cusan_ptrInt1916, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt1918 = and i64 %cusan_ptrInt1916, -1152640029630136321, !dbg !102
  %cusan_rawPtr1919 = inttoptr i64 %cusan_rawPtrInt1918 to ptr, !dbg !102
  %cusan_isLocalShifted1920 = lshr i64 %cusan_ptrInt1916, 48, !dbg !102
  %cusan_isLocal1921 = and i64 %cusan_isLocalShifted1920, 1, !dbg !102
  %cusan_dynOff1922 = mul i64 %cusan_isLocal1921, 8, !dbg !102
  %cusan_dynOff1923 = add i64 %cusan_dynOff1922, 41, !dbg !102
  %cusan_ptrEpoch1924 = lshr i64 %cusan_ptrInt1916, 54, !dbg !102
  %cusan_ptrEpochCast1925 = trunc i64 %cusan_ptrEpoch1924 to i8, !dbg !102
  %cusan_isEpochInvalid1926 = icmp ugt i8 %cusan_ptrEpochCast1925, %cusan_epochRem, !dbg !102
  %cusan_isLocali11927 = trunc i64 %cusan_isLocal1921 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr1928 = and i1 %cusan_isEpochInvalid1926, %cusan_isLocali11927, !dbg !102
  %cusan_tagPart1929 = lshr i64 %cusan_ptrInt1916, %cusan_dynOff1923, !dbg !102
  %cusan_tag1930 = and i64 %cusan_tagPart1929, 63, !dbg !102
  %cusan_alignMask1931 = shl i64 8, %cusan_tag1930, !dbg !102
  %cusan_alignMask1932 = sub i64 %cusan_alignMask1931, 1, !dbg !102
  %cusan_alignMask1933 = xor i64 %cusan_alignMask1932, -1, !dbg !102
  %cusan_alignedPtrInt1934 = and i64 %cusan_rawPtrInt1918, %cusan_alignMask1933, !dbg !102
  %cusan_alignedPtr1935 = inttoptr i64 %cusan_alignedPtrInt1934 to ptr, !dbg !102
  %cusan_exactSize1936 = load i64, ptr %cusan_alignedPtr1935, align 8, !dbg !102
  %cusan_bound1937 = add i64 %cusan_rawPtrInt1918, 4, !dbg !102
  %cusan_sizeBound1938 = add i64 %cusan_alignedPtrInt1934, %cusan_exactSize1936, !dbg !102
  %cusan_isInvalid1939 = icmp ugt i64 %cusan_bound1937, %cusan_sizeBound1938, !dbg !102
  %cusan_accessOff1940 = sub i64 %cusan_rawPtrInt1918, %cusan_alignedPtrInt1934, !dbg !102
  %cusan_isInvalidLeft1941 = icmp slt i64 %cusan_accessOff1940, 8, !dbg !102
  %cusan_isInvalid1942 = or i1 %cusan_isInvalid1939, %cusan_isInvalidLeft1941, !dbg !102
  %cusan_isInvalidFinal1943 = or i1 %cusan_isInvalid1942, %cusan_isInvalidPtr1917, !dbg !102
  %cusan_isInvalidOrEpoch1944 = or i1 %cusan_isInvalidFinal1943, %cusan_isEpochInvalidOrPtr1928, !dbg !102
  br i1 %cusan_isInvalidOrEpoch1944, label %cusan_warn1945, label %mem.cont1946, !dbg !102, !prof !15

mem.cont1946:                                     ; preds = %cusan_warn1945, %mem.cont1915
  store i32 %291, ptr %cusan_rawPtr1919, align 4, !dbg !102, !tbaa !36, !cusan_instrumented !14
  ret void, !dbg !103

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !19, !cusan_instrumented !14
  br label %mem.cont, !dbg !19

cusan_warn578:                                    ; preds = %31
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !35, !cusan_instrumented !14
  br label %mem.cont579, !dbg !35

cusan_warn583:                                    ; preds = %mem.cont579
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !14
  br label %mem.cont584, !dbg !40

cusan_warn614:                                    ; preds = %35
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont615, !dbg !42

cusan_warn621:                                    ; preds = %mem.cont615
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont622, !dbg !44

cusan_warn652:                                    ; preds = %mem.cont622
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont653, !dbg !42

cusan_warn659:                                    ; preds = %mem.cont653
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont660, !dbg !44

cusan_warn690:                                    ; preds = %mem.cont660
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont691, !dbg !42

cusan_warn697:                                    ; preds = %mem.cont691
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont698, !dbg !44

cusan_warn728:                                    ; preds = %mem.cont698
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont729, !dbg !42

cusan_warn735:                                    ; preds = %mem.cont729
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont736, !dbg !44

cusan_warn766:                                    ; preds = %mem.cont736
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont767, !dbg !42

cusan_warn773:                                    ; preds = %mem.cont767
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont774, !dbg !44

cusan_warn804:                                    ; preds = %mem.cont774
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont805, !dbg !42

cusan_warn811:                                    ; preds = %mem.cont805
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont812, !dbg !44

cusan_warn842:                                    ; preds = %mem.cont812
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont843, !dbg !42

cusan_warn849:                                    ; preds = %mem.cont843
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont850, !dbg !44

cusan_warn880:                                    ; preds = %mem.cont850
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont881, !dbg !42

cusan_warn887:                                    ; preds = %mem.cont881
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont888, !dbg !44

cusan_warn918:                                    ; preds = %mem.cont888
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont919, !dbg !42

cusan_warn925:                                    ; preds = %mem.cont919
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont926, !dbg !44

cusan_warn956:                                    ; preds = %mem.cont926
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont957, !dbg !42

cusan_warn963:                                    ; preds = %mem.cont957
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont964, !dbg !44

cusan_warn994:                                    ; preds = %mem.cont964
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont995, !dbg !42

cusan_warn1001:                                   ; preds = %mem.cont995
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont1002, !dbg !44

cusan_warn1032:                                   ; preds = %mem.cont1002
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont1033, !dbg !42

cusan_warn1039:                                   ; preds = %mem.cont1033
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont1040, !dbg !44

cusan_warn1070:                                   ; preds = %mem.cont1040
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont1071, !dbg !42

cusan_warn1077:                                   ; preds = %mem.cont1071
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont1078, !dbg !44

cusan_warn1108:                                   ; preds = %mem.cont1078
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont1109, !dbg !42

cusan_warn1115:                                   ; preds = %mem.cont1109
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont1116, !dbg !44

cusan_warn1146:                                   ; preds = %mem.cont1116
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont1147, !dbg !42

cusan_warn1153:                                   ; preds = %mem.cont1147
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont1154, !dbg !44

cusan_warn1184:                                   ; preds = %mem.cont1154
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont1185, !dbg !42

cusan_warn1191:                                   ; preds = %mem.cont1185
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !14
  br label %mem.cont1192, !dbg !44

cusan_warn1222:                                   ; preds = %mem.cont1192
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !50, !cusan_instrumented !14
  br label %mem.cont1223, !dbg !50

cusan_warn1229:                                   ; preds = %mem.cont1223
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !14
  br label %mem.cont1230, !dbg !52

cusan_warn1260:                                   ; preds = %mem.cont1230
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !14
  br label %mem.cont1261, !dbg !54

cusan_warn1267:                                   ; preds = %mem.cont1261
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !56, !cusan_instrumented !14
  br label %mem.cont1268, !dbg !56

cusan_warn1274:                                   ; preds = %171
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !14
  br label %mem.cont1275, !dbg !63

cusan_warn1281:                                   ; preds = %mem.cont1275
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !64, !cusan_instrumented !14
  br label %mem.cont1282, !dbg !64

cusan_warn1288:                                   ; preds = %mem.cont1282
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !66, !cusan_instrumented !14
  br label %mem.cont1289, !dbg !66

cusan_warn1295:                                   ; preds = %mem.cont1289
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !68, !cusan_instrumented !14
  br label %mem.cont1296, !dbg !68

cusan_warn1302:                                   ; preds = %mem.cont1296
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !73, !cusan_instrumented !14
  br label %mem.cont1303, !dbg !73

cusan_warn1309:                                   ; preds = %201
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !83, !cusan_instrumented !14
  br label %mem.cont1310, !dbg !83

cusan_warn1316:                                   ; preds = %mem.cont1310
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !14
  br label %mem.cont1317, !dbg !84

cusan_warn1323:                                   ; preds = %mem.cont1317
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont1324, !dbg !86

cusan_warn1330:                                   ; preds = %mem.cont1324
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont1331, !dbg !88

cusan_warn1337:                                   ; preds = %mem.cont1331
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !93, !cusan_instrumented !14
  br label %mem.cont1338, !dbg !93

cusan_warn1344:                                   ; preds = %228
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1345, !dbg !100

cusan_warn1375:                                   ; preds = %mem.cont1345
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1376, !dbg !102

cusan_warn1382:                                   ; preds = %mem.cont1376
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1383, !dbg !100

cusan_warn1413:                                   ; preds = %mem.cont1383
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1414, !dbg !102

cusan_warn1420:                                   ; preds = %mem.cont1414
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1421, !dbg !100

cusan_warn1451:                                   ; preds = %mem.cont1421
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1452, !dbg !102

cusan_warn1458:                                   ; preds = %mem.cont1452
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1459, !dbg !100

cusan_warn1489:                                   ; preds = %mem.cont1459
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1490, !dbg !102

cusan_warn1496:                                   ; preds = %mem.cont1490
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1497, !dbg !100

cusan_warn1527:                                   ; preds = %mem.cont1497
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1528, !dbg !102

cusan_warn1534:                                   ; preds = %mem.cont1528
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1535, !dbg !100

cusan_warn1565:                                   ; preds = %mem.cont1535
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1566, !dbg !102

cusan_warn1572:                                   ; preds = %mem.cont1566
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1573, !dbg !100

cusan_warn1603:                                   ; preds = %mem.cont1573
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1604, !dbg !102

cusan_warn1610:                                   ; preds = %mem.cont1604
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1611, !dbg !100

cusan_warn1641:                                   ; preds = %mem.cont1611
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1642, !dbg !102

cusan_warn1648:                                   ; preds = %mem.cont1642
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1649, !dbg !100

cusan_warn1679:                                   ; preds = %mem.cont1649
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1680, !dbg !102

cusan_warn1686:                                   ; preds = %mem.cont1680
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1687, !dbg !100

cusan_warn1717:                                   ; preds = %mem.cont1687
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1718, !dbg !102

cusan_warn1724:                                   ; preds = %mem.cont1718
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1725, !dbg !100

cusan_warn1755:                                   ; preds = %mem.cont1725
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1756, !dbg !102

cusan_warn1762:                                   ; preds = %mem.cont1756
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1763, !dbg !100

cusan_warn1793:                                   ; preds = %mem.cont1763
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1794, !dbg !102

cusan_warn1800:                                   ; preds = %mem.cont1794
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1801, !dbg !100

cusan_warn1831:                                   ; preds = %mem.cont1801
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1832, !dbg !102

cusan_warn1838:                                   ; preds = %mem.cont1832
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1839, !dbg !100

cusan_warn1869:                                   ; preds = %mem.cont1839
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1870, !dbg !102

cusan_warn1876:                                   ; preds = %mem.cont1870
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1877, !dbg !100

cusan_warn1907:                                   ; preds = %mem.cont1877
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1908, !dbg !102

cusan_warn1914:                                   ; preds = %mem.cont1908
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont1915, !dbg !100

cusan_warn1945:                                   ; preds = %mem.cont1915
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont1946, !dbg !102
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z20needle_cuda_shared_2PiS_iiii(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !104 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !105
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !105
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !105
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !105
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !105
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !105
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !105
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !105
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !105
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !105
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !105
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !105
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !105
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !105
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !105
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !105
  %9 = add i32 %8, %7, !dbg !105
  %10 = add i32 %cusan_tid_x, %9, !dbg !105
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !105
  %12 = mul i32 %cusan_blk_z, %11, !dbg !105
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !105
  %14 = add i32 %13, %12, !dbg !105
  %15 = add i32 %cusan_blk_x, %14, !dbg !105
  %16 = mul i32 %15, %blockSize, !dbg !105
  %17 = add i32 %10, %16, !dbg !105
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !105
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !105
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !105
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !105
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !105
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !105
  %18 = add i64 %cusan_lowerV, 1, !dbg !105
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !105
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !105
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !105
  %cusan_isInvalid566 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !105
  br i1 %cusan_isInvalid566, label %cusan_warn, label %mem.cont, !dbg !105, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !105
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !105
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !105
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !105
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !107
  %21 = sub i32 %19, %4, !dbg !109
  %22 = add i32 %21, %5, !dbg !110
  %23 = xor i32 %19, -1, !dbg !111
  %24 = add i32 %5, %23, !dbg !111
  %25 = shl nsw i32 %2, 4, !dbg !112
  %26 = mul nsw i32 %25, %24, !dbg !113
  %27 = shl nsw i32 %22, 4, !dbg !114
  %28 = add nsw i32 %26, %27, !dbg !115
  %29 = add nsw i32 %28, %20, !dbg !116
  %30 = add nsw i32 %2, 1, !dbg !117
  %31 = add nsw i32 %30, %29, !dbg !118
  %32 = zext nneg i32 %20 to i64
  %33 = sext i32 %31 to i64, !dbg !119
  %34 = getelementptr inbounds i32, ptr %0, i64 %33, !dbg !119
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt = ptrtoint ptr %34 to i64, !dbg !119
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !119
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !119
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !119
  %cusan_dynOff5 = add i64 %cusan_dynOff, 41, !dbg !119
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff5, !dbg !119
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !119
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !119
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !119
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !119
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !119
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !119
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !119
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !119
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !119
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !119
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !119
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !119
  %cusan_isLocalShifted567 = lshr i64 %cusan_ptrInt, 48, !dbg !119
  %cusan_isLocal568 = and i64 %cusan_isLocalShifted567, 1, !dbg !119
  %cusan_dynOff569 = mul i64 %cusan_isLocal568, 8, !dbg !119
  %cusan_dynOff570 = add i64 %cusan_dynOff569, 41, !dbg !119
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !119
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !119
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !119
  %cusan_isLocali1 = trunc i64 %cusan_isLocal568 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !119
  %cusan_tagPart571 = lshr i64 %cusan_ptrInt, %cusan_dynOff570, !dbg !119
  %cusan_tag572 = and i64 %cusan_tagPart571, 63, !dbg !119
  %cusan_alignMask = shl i64 8, %cusan_tag572, !dbg !119
  %cusan_alignMask573 = sub i64 %cusan_alignMask, 1, !dbg !119
  %cusan_alignMask574 = xor i64 %cusan_alignMask573, -1, !dbg !119
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask574, !dbg !119
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !119
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !119
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !119
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !119
  %cusan_isInvalid575 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !119
  %cusan_accessOff576 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !119
  %cusan_isInvalidLeft577 = icmp slt i64 %cusan_accessOff576, 8, !dbg !119
  %cusan_isInvalid578 = or i1 %cusan_isInvalid575, %cusan_isInvalidLeft577, !dbg !119
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid578, %cusan_isInvalidPtr, !dbg !119
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !119
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn579, label %mem.cont580, !dbg !119, !prof !15

mem.cont580:                                      ; preds = %cusan_warn579, %mem.cont
  %35 = load i32, ptr %cusan_rawPtr, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %36 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 0, i64 %32, !dbg !120
  %cusan_lowerV581 = ptrtoint ptr %36 to i64, !dbg !121
  %37 = add i64 %cusan_lowerV581, 4, !dbg !121
  %cusan_isInvalidRight582 = icmp ugt i64 %37, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff583 = sub i64 %cusan_lowerV581, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft584 = icmp slt i64 %cusan_accessOff583, 0, !dbg !121
  %cusan_isInvalid585 = or i1 %cusan_isInvalidRight582, %cusan_isInvalidLeft584, !dbg !121
  br i1 %cusan_isInvalid585, label %cusan_warn586, label %mem.cont587, !dbg !121, !prof !15

mem.cont587:                                      ; preds = %cusan_warn586, %mem.cont580
  store i32 %35, ptr %36, align 4, !dbg !121, !tbaa !36
  %38 = add nsw i32 %31, %2, !dbg !122
  %39 = sext i32 %38 to i64, !dbg !119
  %40 = getelementptr inbounds i32, ptr %0, i64 %39, !dbg !119
  %cusan_origPtrInt6 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt7 = ptrtoint ptr %40 to i64, !dbg !119
  %cusan_isLocalShifted8 = lshr i64 %cusan_origPtrInt6, 48, !dbg !119
  %cusan_isLocal9 = and i64 %cusan_isLocalShifted8, 1, !dbg !119
  %cusan_dynOff10 = mul i64 %cusan_isLocal9, 8, !dbg !119
  %cusan_dynOff11 = add i64 %cusan_dynOff10, 41, !dbg !119
  %cusan_tagPart12 = lshr i64 %cusan_origPtrInt6, %cusan_dynOff11, !dbg !119
  %cusan_tag13 = and i64 %cusan_tagPart12, 63, !dbg !119
  %cusan_shiftBaseSize14 = add i64 %cusan_tag13, 3, !dbg !119
  %cusan_leastBits15 = xor i64 %cusan_origPtrInt6, %cusan_gepPtrInt7, !dbg !119
  %cusan_isInvalid16 = lshr i64 %cusan_leastBits15, %cusan_shiftBaseSize14, !dbg !119
  %cusan_isInvalidCmp17 = icmp ugt i64 %cusan_isInvalid16, 0, !dbg !119
  %cusan_isInvalidZExt18 = zext i1 %cusan_isInvalidCmp17 to i64, !dbg !119
  %cusan_isInvalidShifted19 = shl i64 %cusan_isInvalidZExt18, 63, !dbg !119
  %cusan_newGEPInt20 = or i64 %cusan_gepPtrInt7, %cusan_isInvalidShifted19, !dbg !119
  %cusan_newGEP21 = inttoptr i64 %cusan_newGEPInt20 to ptr, !dbg !119
  %cusan_ptrInt588 = ptrtoint ptr %cusan_newGEP21 to i64, !dbg !119
  %cusan_isInvalidPtr589 = icmp uge i64 %cusan_ptrInt588, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt590 = and i64 %cusan_ptrInt588, -1152640029630136321, !dbg !119
  %cusan_rawPtr591 = inttoptr i64 %cusan_rawPtrInt590 to ptr, !dbg !119
  %cusan_isLocalShifted592 = lshr i64 %cusan_ptrInt588, 48, !dbg !119
  %cusan_isLocal593 = and i64 %cusan_isLocalShifted592, 1, !dbg !119
  %cusan_dynOff594 = mul i64 %cusan_isLocal593, 8, !dbg !119
  %cusan_dynOff595 = add i64 %cusan_dynOff594, 41, !dbg !119
  %cusan_ptrEpoch596 = lshr i64 %cusan_ptrInt588, 54, !dbg !119
  %cusan_ptrEpochCast597 = trunc i64 %cusan_ptrEpoch596 to i8, !dbg !119
  %cusan_isEpochInvalid598 = icmp ugt i8 %cusan_ptrEpochCast597, %cusan_epochRem, !dbg !119
  %cusan_isLocali1599 = trunc i64 %cusan_isLocal593 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr600 = and i1 %cusan_isEpochInvalid598, %cusan_isLocali1599, !dbg !119
  %cusan_tagPart601 = lshr i64 %cusan_ptrInt588, %cusan_dynOff595, !dbg !119
  %cusan_tag602 = and i64 %cusan_tagPart601, 63, !dbg !119
  %cusan_alignMask603 = shl i64 8, %cusan_tag602, !dbg !119
  %cusan_alignMask604 = sub i64 %cusan_alignMask603, 1, !dbg !119
  %cusan_alignMask605 = xor i64 %cusan_alignMask604, -1, !dbg !119
  %cusan_alignedPtrInt606 = and i64 %cusan_rawPtrInt590, %cusan_alignMask605, !dbg !119
  %cusan_alignedPtr607 = inttoptr i64 %cusan_alignedPtrInt606 to ptr, !dbg !119
  %cusan_exactSize608 = load i64, ptr %cusan_alignedPtr607, align 8, !dbg !119
  %cusan_bound609 = add i64 %cusan_rawPtrInt590, 4, !dbg !119
  %cusan_sizeBound610 = add i64 %cusan_alignedPtrInt606, %cusan_exactSize608, !dbg !119
  %cusan_isInvalid611 = icmp ugt i64 %cusan_bound609, %cusan_sizeBound610, !dbg !119
  %cusan_accessOff612 = sub i64 %cusan_rawPtrInt590, %cusan_alignedPtrInt606, !dbg !119
  %cusan_isInvalidLeft613 = icmp slt i64 %cusan_accessOff612, 8, !dbg !119
  %cusan_isInvalid614 = or i1 %cusan_isInvalid611, %cusan_isInvalidLeft613, !dbg !119
  %cusan_isInvalidFinal615 = or i1 %cusan_isInvalid614, %cusan_isInvalidPtr589, !dbg !119
  %cusan_isInvalidOrEpoch616 = or i1 %cusan_isInvalidFinal615, %cusan_isEpochInvalidOrPtr600, !dbg !119
  br i1 %cusan_isInvalidOrEpoch616, label %cusan_warn617, label %mem.cont618, !dbg !119, !prof !15

mem.cont618:                                      ; preds = %cusan_warn617, %mem.cont587
  %41 = load i32, ptr %cusan_rawPtr591, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %42 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 1, i64 %32, !dbg !120
  %cusan_lowerV619 = ptrtoint ptr %42 to i64, !dbg !121
  %43 = add i64 %cusan_lowerV619, 4, !dbg !121
  %cusan_isInvalidRight620 = icmp ugt i64 %43, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff621 = sub i64 %cusan_lowerV619, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft622 = icmp slt i64 %cusan_accessOff621, 0, !dbg !121
  %cusan_isInvalid623 = or i1 %cusan_isInvalidRight620, %cusan_isInvalidLeft622, !dbg !121
  br i1 %cusan_isInvalid623, label %cusan_warn624, label %mem.cont625, !dbg !121, !prof !15

mem.cont625:                                      ; preds = %cusan_warn624, %mem.cont618
  store i32 %41, ptr %42, align 4, !dbg !121, !tbaa !36
  %44 = shl nsw i32 %2, 1, !dbg !123
  %45 = add nsw i32 %31, %44, !dbg !122
  %46 = sext i32 %45 to i64, !dbg !119
  %47 = getelementptr inbounds i32, ptr %0, i64 %46, !dbg !119
  %cusan_origPtrInt22 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt23 = ptrtoint ptr %47 to i64, !dbg !119
  %cusan_isLocalShifted24 = lshr i64 %cusan_origPtrInt22, 48, !dbg !119
  %cusan_isLocal25 = and i64 %cusan_isLocalShifted24, 1, !dbg !119
  %cusan_dynOff26 = mul i64 %cusan_isLocal25, 8, !dbg !119
  %cusan_dynOff27 = add i64 %cusan_dynOff26, 41, !dbg !119
  %cusan_tagPart28 = lshr i64 %cusan_origPtrInt22, %cusan_dynOff27, !dbg !119
  %cusan_tag29 = and i64 %cusan_tagPart28, 63, !dbg !119
  %cusan_shiftBaseSize30 = add i64 %cusan_tag29, 3, !dbg !119
  %cusan_leastBits31 = xor i64 %cusan_origPtrInt22, %cusan_gepPtrInt23, !dbg !119
  %cusan_isInvalid32 = lshr i64 %cusan_leastBits31, %cusan_shiftBaseSize30, !dbg !119
  %cusan_isInvalidCmp33 = icmp ugt i64 %cusan_isInvalid32, 0, !dbg !119
  %cusan_isInvalidZExt34 = zext i1 %cusan_isInvalidCmp33 to i64, !dbg !119
  %cusan_isInvalidShifted35 = shl i64 %cusan_isInvalidZExt34, 63, !dbg !119
  %cusan_newGEPInt36 = or i64 %cusan_gepPtrInt23, %cusan_isInvalidShifted35, !dbg !119
  %cusan_newGEP37 = inttoptr i64 %cusan_newGEPInt36 to ptr, !dbg !119
  %cusan_ptrInt626 = ptrtoint ptr %cusan_newGEP37 to i64, !dbg !119
  %cusan_isInvalidPtr627 = icmp uge i64 %cusan_ptrInt626, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt628 = and i64 %cusan_ptrInt626, -1152640029630136321, !dbg !119
  %cusan_rawPtr629 = inttoptr i64 %cusan_rawPtrInt628 to ptr, !dbg !119
  %cusan_isLocalShifted630 = lshr i64 %cusan_ptrInt626, 48, !dbg !119
  %cusan_isLocal631 = and i64 %cusan_isLocalShifted630, 1, !dbg !119
  %cusan_dynOff632 = mul i64 %cusan_isLocal631, 8, !dbg !119
  %cusan_dynOff633 = add i64 %cusan_dynOff632, 41, !dbg !119
  %cusan_ptrEpoch634 = lshr i64 %cusan_ptrInt626, 54, !dbg !119
  %cusan_ptrEpochCast635 = trunc i64 %cusan_ptrEpoch634 to i8, !dbg !119
  %cusan_isEpochInvalid636 = icmp ugt i8 %cusan_ptrEpochCast635, %cusan_epochRem, !dbg !119
  %cusan_isLocali1637 = trunc i64 %cusan_isLocal631 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr638 = and i1 %cusan_isEpochInvalid636, %cusan_isLocali1637, !dbg !119
  %cusan_tagPart639 = lshr i64 %cusan_ptrInt626, %cusan_dynOff633, !dbg !119
  %cusan_tag640 = and i64 %cusan_tagPart639, 63, !dbg !119
  %cusan_alignMask641 = shl i64 8, %cusan_tag640, !dbg !119
  %cusan_alignMask642 = sub i64 %cusan_alignMask641, 1, !dbg !119
  %cusan_alignMask643 = xor i64 %cusan_alignMask642, -1, !dbg !119
  %cusan_alignedPtrInt644 = and i64 %cusan_rawPtrInt628, %cusan_alignMask643, !dbg !119
  %cusan_alignedPtr645 = inttoptr i64 %cusan_alignedPtrInt644 to ptr, !dbg !119
  %cusan_exactSize646 = load i64, ptr %cusan_alignedPtr645, align 8, !dbg !119
  %cusan_bound647 = add i64 %cusan_rawPtrInt628, 4, !dbg !119
  %cusan_sizeBound648 = add i64 %cusan_alignedPtrInt644, %cusan_exactSize646, !dbg !119
  %cusan_isInvalid649 = icmp ugt i64 %cusan_bound647, %cusan_sizeBound648, !dbg !119
  %cusan_accessOff650 = sub i64 %cusan_rawPtrInt628, %cusan_alignedPtrInt644, !dbg !119
  %cusan_isInvalidLeft651 = icmp slt i64 %cusan_accessOff650, 8, !dbg !119
  %cusan_isInvalid652 = or i1 %cusan_isInvalid649, %cusan_isInvalidLeft651, !dbg !119
  %cusan_isInvalidFinal653 = or i1 %cusan_isInvalid652, %cusan_isInvalidPtr627, !dbg !119
  %cusan_isInvalidOrEpoch654 = or i1 %cusan_isInvalidFinal653, %cusan_isEpochInvalidOrPtr638, !dbg !119
  br i1 %cusan_isInvalidOrEpoch654, label %cusan_warn655, label %mem.cont656, !dbg !119, !prof !15

mem.cont656:                                      ; preds = %cusan_warn655, %mem.cont625
  %48 = load i32, ptr %cusan_rawPtr629, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %49 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 2, i64 %32, !dbg !120
  %cusan_lowerV657 = ptrtoint ptr %49 to i64, !dbg !121
  %50 = add i64 %cusan_lowerV657, 4, !dbg !121
  %cusan_isInvalidRight658 = icmp ugt i64 %50, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff659 = sub i64 %cusan_lowerV657, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft660 = icmp slt i64 %cusan_accessOff659, 0, !dbg !121
  %cusan_isInvalid661 = or i1 %cusan_isInvalidRight658, %cusan_isInvalidLeft660, !dbg !121
  br i1 %cusan_isInvalid661, label %cusan_warn662, label %mem.cont663, !dbg !121, !prof !15

mem.cont663:                                      ; preds = %cusan_warn662, %mem.cont656
  store i32 %48, ptr %49, align 4, !dbg !121, !tbaa !36
  %51 = mul nsw i32 %2, 3, !dbg !123
  %52 = add nsw i32 %31, %51, !dbg !122
  %53 = sext i32 %52 to i64, !dbg !119
  %54 = getelementptr inbounds i32, ptr %0, i64 %53, !dbg !119
  %cusan_origPtrInt38 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt39 = ptrtoint ptr %54 to i64, !dbg !119
  %cusan_isLocalShifted40 = lshr i64 %cusan_origPtrInt38, 48, !dbg !119
  %cusan_isLocal41 = and i64 %cusan_isLocalShifted40, 1, !dbg !119
  %cusan_dynOff42 = mul i64 %cusan_isLocal41, 8, !dbg !119
  %cusan_dynOff43 = add i64 %cusan_dynOff42, 41, !dbg !119
  %cusan_tagPart44 = lshr i64 %cusan_origPtrInt38, %cusan_dynOff43, !dbg !119
  %cusan_tag45 = and i64 %cusan_tagPart44, 63, !dbg !119
  %cusan_shiftBaseSize46 = add i64 %cusan_tag45, 3, !dbg !119
  %cusan_leastBits47 = xor i64 %cusan_origPtrInt38, %cusan_gepPtrInt39, !dbg !119
  %cusan_isInvalid48 = lshr i64 %cusan_leastBits47, %cusan_shiftBaseSize46, !dbg !119
  %cusan_isInvalidCmp49 = icmp ugt i64 %cusan_isInvalid48, 0, !dbg !119
  %cusan_isInvalidZExt50 = zext i1 %cusan_isInvalidCmp49 to i64, !dbg !119
  %cusan_isInvalidShifted51 = shl i64 %cusan_isInvalidZExt50, 63, !dbg !119
  %cusan_newGEPInt52 = or i64 %cusan_gepPtrInt39, %cusan_isInvalidShifted51, !dbg !119
  %cusan_newGEP53 = inttoptr i64 %cusan_newGEPInt52 to ptr, !dbg !119
  %cusan_ptrInt664 = ptrtoint ptr %cusan_newGEP53 to i64, !dbg !119
  %cusan_isInvalidPtr665 = icmp uge i64 %cusan_ptrInt664, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt666 = and i64 %cusan_ptrInt664, -1152640029630136321, !dbg !119
  %cusan_rawPtr667 = inttoptr i64 %cusan_rawPtrInt666 to ptr, !dbg !119
  %cusan_isLocalShifted668 = lshr i64 %cusan_ptrInt664, 48, !dbg !119
  %cusan_isLocal669 = and i64 %cusan_isLocalShifted668, 1, !dbg !119
  %cusan_dynOff670 = mul i64 %cusan_isLocal669, 8, !dbg !119
  %cusan_dynOff671 = add i64 %cusan_dynOff670, 41, !dbg !119
  %cusan_ptrEpoch672 = lshr i64 %cusan_ptrInt664, 54, !dbg !119
  %cusan_ptrEpochCast673 = trunc i64 %cusan_ptrEpoch672 to i8, !dbg !119
  %cusan_isEpochInvalid674 = icmp ugt i8 %cusan_ptrEpochCast673, %cusan_epochRem, !dbg !119
  %cusan_isLocali1675 = trunc i64 %cusan_isLocal669 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr676 = and i1 %cusan_isEpochInvalid674, %cusan_isLocali1675, !dbg !119
  %cusan_tagPart677 = lshr i64 %cusan_ptrInt664, %cusan_dynOff671, !dbg !119
  %cusan_tag678 = and i64 %cusan_tagPart677, 63, !dbg !119
  %cusan_alignMask679 = shl i64 8, %cusan_tag678, !dbg !119
  %cusan_alignMask680 = sub i64 %cusan_alignMask679, 1, !dbg !119
  %cusan_alignMask681 = xor i64 %cusan_alignMask680, -1, !dbg !119
  %cusan_alignedPtrInt682 = and i64 %cusan_rawPtrInt666, %cusan_alignMask681, !dbg !119
  %cusan_alignedPtr683 = inttoptr i64 %cusan_alignedPtrInt682 to ptr, !dbg !119
  %cusan_exactSize684 = load i64, ptr %cusan_alignedPtr683, align 8, !dbg !119
  %cusan_bound685 = add i64 %cusan_rawPtrInt666, 4, !dbg !119
  %cusan_sizeBound686 = add i64 %cusan_alignedPtrInt682, %cusan_exactSize684, !dbg !119
  %cusan_isInvalid687 = icmp ugt i64 %cusan_bound685, %cusan_sizeBound686, !dbg !119
  %cusan_accessOff688 = sub i64 %cusan_rawPtrInt666, %cusan_alignedPtrInt682, !dbg !119
  %cusan_isInvalidLeft689 = icmp slt i64 %cusan_accessOff688, 8, !dbg !119
  %cusan_isInvalid690 = or i1 %cusan_isInvalid687, %cusan_isInvalidLeft689, !dbg !119
  %cusan_isInvalidFinal691 = or i1 %cusan_isInvalid690, %cusan_isInvalidPtr665, !dbg !119
  %cusan_isInvalidOrEpoch692 = or i1 %cusan_isInvalidFinal691, %cusan_isEpochInvalidOrPtr676, !dbg !119
  br i1 %cusan_isInvalidOrEpoch692, label %cusan_warn693, label %mem.cont694, !dbg !119, !prof !15

mem.cont694:                                      ; preds = %cusan_warn693, %mem.cont663
  %55 = load i32, ptr %cusan_rawPtr667, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %56 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 3, i64 %32, !dbg !120
  %cusan_lowerV695 = ptrtoint ptr %56 to i64, !dbg !121
  %57 = add i64 %cusan_lowerV695, 4, !dbg !121
  %cusan_isInvalidRight696 = icmp ugt i64 %57, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff697 = sub i64 %cusan_lowerV695, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft698 = icmp slt i64 %cusan_accessOff697, 0, !dbg !121
  %cusan_isInvalid699 = or i1 %cusan_isInvalidRight696, %cusan_isInvalidLeft698, !dbg !121
  br i1 %cusan_isInvalid699, label %cusan_warn700, label %mem.cont701, !dbg !121, !prof !15

mem.cont701:                                      ; preds = %cusan_warn700, %mem.cont694
  store i32 %55, ptr %56, align 4, !dbg !121, !tbaa !36
  %58 = shl nsw i32 %2, 2, !dbg !123
  %59 = add nsw i32 %31, %58, !dbg !122
  %60 = sext i32 %59 to i64, !dbg !119
  %61 = getelementptr inbounds i32, ptr %0, i64 %60, !dbg !119
  %cusan_origPtrInt54 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt55 = ptrtoint ptr %61 to i64, !dbg !119
  %cusan_isLocalShifted56 = lshr i64 %cusan_origPtrInt54, 48, !dbg !119
  %cusan_isLocal57 = and i64 %cusan_isLocalShifted56, 1, !dbg !119
  %cusan_dynOff58 = mul i64 %cusan_isLocal57, 8, !dbg !119
  %cusan_dynOff59 = add i64 %cusan_dynOff58, 41, !dbg !119
  %cusan_tagPart60 = lshr i64 %cusan_origPtrInt54, %cusan_dynOff59, !dbg !119
  %cusan_tag61 = and i64 %cusan_tagPart60, 63, !dbg !119
  %cusan_shiftBaseSize62 = add i64 %cusan_tag61, 3, !dbg !119
  %cusan_leastBits63 = xor i64 %cusan_origPtrInt54, %cusan_gepPtrInt55, !dbg !119
  %cusan_isInvalid64 = lshr i64 %cusan_leastBits63, %cusan_shiftBaseSize62, !dbg !119
  %cusan_isInvalidCmp65 = icmp ugt i64 %cusan_isInvalid64, 0, !dbg !119
  %cusan_isInvalidZExt66 = zext i1 %cusan_isInvalidCmp65 to i64, !dbg !119
  %cusan_isInvalidShifted67 = shl i64 %cusan_isInvalidZExt66, 63, !dbg !119
  %cusan_newGEPInt68 = or i64 %cusan_gepPtrInt55, %cusan_isInvalidShifted67, !dbg !119
  %cusan_newGEP69 = inttoptr i64 %cusan_newGEPInt68 to ptr, !dbg !119
  %cusan_ptrInt702 = ptrtoint ptr %cusan_newGEP69 to i64, !dbg !119
  %cusan_isInvalidPtr703 = icmp uge i64 %cusan_ptrInt702, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt704 = and i64 %cusan_ptrInt702, -1152640029630136321, !dbg !119
  %cusan_rawPtr705 = inttoptr i64 %cusan_rawPtrInt704 to ptr, !dbg !119
  %cusan_isLocalShifted706 = lshr i64 %cusan_ptrInt702, 48, !dbg !119
  %cusan_isLocal707 = and i64 %cusan_isLocalShifted706, 1, !dbg !119
  %cusan_dynOff708 = mul i64 %cusan_isLocal707, 8, !dbg !119
  %cusan_dynOff709 = add i64 %cusan_dynOff708, 41, !dbg !119
  %cusan_ptrEpoch710 = lshr i64 %cusan_ptrInt702, 54, !dbg !119
  %cusan_ptrEpochCast711 = trunc i64 %cusan_ptrEpoch710 to i8, !dbg !119
  %cusan_isEpochInvalid712 = icmp ugt i8 %cusan_ptrEpochCast711, %cusan_epochRem, !dbg !119
  %cusan_isLocali1713 = trunc i64 %cusan_isLocal707 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr714 = and i1 %cusan_isEpochInvalid712, %cusan_isLocali1713, !dbg !119
  %cusan_tagPart715 = lshr i64 %cusan_ptrInt702, %cusan_dynOff709, !dbg !119
  %cusan_tag716 = and i64 %cusan_tagPart715, 63, !dbg !119
  %cusan_alignMask717 = shl i64 8, %cusan_tag716, !dbg !119
  %cusan_alignMask718 = sub i64 %cusan_alignMask717, 1, !dbg !119
  %cusan_alignMask719 = xor i64 %cusan_alignMask718, -1, !dbg !119
  %cusan_alignedPtrInt720 = and i64 %cusan_rawPtrInt704, %cusan_alignMask719, !dbg !119
  %cusan_alignedPtr721 = inttoptr i64 %cusan_alignedPtrInt720 to ptr, !dbg !119
  %cusan_exactSize722 = load i64, ptr %cusan_alignedPtr721, align 8, !dbg !119
  %cusan_bound723 = add i64 %cusan_rawPtrInt704, 4, !dbg !119
  %cusan_sizeBound724 = add i64 %cusan_alignedPtrInt720, %cusan_exactSize722, !dbg !119
  %cusan_isInvalid725 = icmp ugt i64 %cusan_bound723, %cusan_sizeBound724, !dbg !119
  %cusan_accessOff726 = sub i64 %cusan_rawPtrInt704, %cusan_alignedPtrInt720, !dbg !119
  %cusan_isInvalidLeft727 = icmp slt i64 %cusan_accessOff726, 8, !dbg !119
  %cusan_isInvalid728 = or i1 %cusan_isInvalid725, %cusan_isInvalidLeft727, !dbg !119
  %cusan_isInvalidFinal729 = or i1 %cusan_isInvalid728, %cusan_isInvalidPtr703, !dbg !119
  %cusan_isInvalidOrEpoch730 = or i1 %cusan_isInvalidFinal729, %cusan_isEpochInvalidOrPtr714, !dbg !119
  br i1 %cusan_isInvalidOrEpoch730, label %cusan_warn731, label %mem.cont732, !dbg !119, !prof !15

mem.cont732:                                      ; preds = %cusan_warn731, %mem.cont701
  %62 = load i32, ptr %cusan_rawPtr705, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %63 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 4, i64 %32, !dbg !120
  %cusan_lowerV733 = ptrtoint ptr %63 to i64, !dbg !121
  %64 = add i64 %cusan_lowerV733, 4, !dbg !121
  %cusan_isInvalidRight734 = icmp ugt i64 %64, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff735 = sub i64 %cusan_lowerV733, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft736 = icmp slt i64 %cusan_accessOff735, 0, !dbg !121
  %cusan_isInvalid737 = or i1 %cusan_isInvalidRight734, %cusan_isInvalidLeft736, !dbg !121
  br i1 %cusan_isInvalid737, label %cusan_warn738, label %mem.cont739, !dbg !121, !prof !15

mem.cont739:                                      ; preds = %cusan_warn738, %mem.cont732
  store i32 %62, ptr %63, align 4, !dbg !121, !tbaa !36
  %65 = mul nsw i32 %2, 5, !dbg !123
  %66 = add nsw i32 %31, %65, !dbg !122
  %67 = sext i32 %66 to i64, !dbg !119
  %68 = getelementptr inbounds i32, ptr %0, i64 %67, !dbg !119
  %cusan_origPtrInt70 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt71 = ptrtoint ptr %68 to i64, !dbg !119
  %cusan_isLocalShifted72 = lshr i64 %cusan_origPtrInt70, 48, !dbg !119
  %cusan_isLocal73 = and i64 %cusan_isLocalShifted72, 1, !dbg !119
  %cusan_dynOff74 = mul i64 %cusan_isLocal73, 8, !dbg !119
  %cusan_dynOff75 = add i64 %cusan_dynOff74, 41, !dbg !119
  %cusan_tagPart76 = lshr i64 %cusan_origPtrInt70, %cusan_dynOff75, !dbg !119
  %cusan_tag77 = and i64 %cusan_tagPart76, 63, !dbg !119
  %cusan_shiftBaseSize78 = add i64 %cusan_tag77, 3, !dbg !119
  %cusan_leastBits79 = xor i64 %cusan_origPtrInt70, %cusan_gepPtrInt71, !dbg !119
  %cusan_isInvalid80 = lshr i64 %cusan_leastBits79, %cusan_shiftBaseSize78, !dbg !119
  %cusan_isInvalidCmp81 = icmp ugt i64 %cusan_isInvalid80, 0, !dbg !119
  %cusan_isInvalidZExt82 = zext i1 %cusan_isInvalidCmp81 to i64, !dbg !119
  %cusan_isInvalidShifted83 = shl i64 %cusan_isInvalidZExt82, 63, !dbg !119
  %cusan_newGEPInt84 = or i64 %cusan_gepPtrInt71, %cusan_isInvalidShifted83, !dbg !119
  %cusan_newGEP85 = inttoptr i64 %cusan_newGEPInt84 to ptr, !dbg !119
  %cusan_ptrInt740 = ptrtoint ptr %cusan_newGEP85 to i64, !dbg !119
  %cusan_isInvalidPtr741 = icmp uge i64 %cusan_ptrInt740, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt742 = and i64 %cusan_ptrInt740, -1152640029630136321, !dbg !119
  %cusan_rawPtr743 = inttoptr i64 %cusan_rawPtrInt742 to ptr, !dbg !119
  %cusan_isLocalShifted744 = lshr i64 %cusan_ptrInt740, 48, !dbg !119
  %cusan_isLocal745 = and i64 %cusan_isLocalShifted744, 1, !dbg !119
  %cusan_dynOff746 = mul i64 %cusan_isLocal745, 8, !dbg !119
  %cusan_dynOff747 = add i64 %cusan_dynOff746, 41, !dbg !119
  %cusan_ptrEpoch748 = lshr i64 %cusan_ptrInt740, 54, !dbg !119
  %cusan_ptrEpochCast749 = trunc i64 %cusan_ptrEpoch748 to i8, !dbg !119
  %cusan_isEpochInvalid750 = icmp ugt i8 %cusan_ptrEpochCast749, %cusan_epochRem, !dbg !119
  %cusan_isLocali1751 = trunc i64 %cusan_isLocal745 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr752 = and i1 %cusan_isEpochInvalid750, %cusan_isLocali1751, !dbg !119
  %cusan_tagPart753 = lshr i64 %cusan_ptrInt740, %cusan_dynOff747, !dbg !119
  %cusan_tag754 = and i64 %cusan_tagPart753, 63, !dbg !119
  %cusan_alignMask755 = shl i64 8, %cusan_tag754, !dbg !119
  %cusan_alignMask756 = sub i64 %cusan_alignMask755, 1, !dbg !119
  %cusan_alignMask757 = xor i64 %cusan_alignMask756, -1, !dbg !119
  %cusan_alignedPtrInt758 = and i64 %cusan_rawPtrInt742, %cusan_alignMask757, !dbg !119
  %cusan_alignedPtr759 = inttoptr i64 %cusan_alignedPtrInt758 to ptr, !dbg !119
  %cusan_exactSize760 = load i64, ptr %cusan_alignedPtr759, align 8, !dbg !119
  %cusan_bound761 = add i64 %cusan_rawPtrInt742, 4, !dbg !119
  %cusan_sizeBound762 = add i64 %cusan_alignedPtrInt758, %cusan_exactSize760, !dbg !119
  %cusan_isInvalid763 = icmp ugt i64 %cusan_bound761, %cusan_sizeBound762, !dbg !119
  %cusan_accessOff764 = sub i64 %cusan_rawPtrInt742, %cusan_alignedPtrInt758, !dbg !119
  %cusan_isInvalidLeft765 = icmp slt i64 %cusan_accessOff764, 8, !dbg !119
  %cusan_isInvalid766 = or i1 %cusan_isInvalid763, %cusan_isInvalidLeft765, !dbg !119
  %cusan_isInvalidFinal767 = or i1 %cusan_isInvalid766, %cusan_isInvalidPtr741, !dbg !119
  %cusan_isInvalidOrEpoch768 = or i1 %cusan_isInvalidFinal767, %cusan_isEpochInvalidOrPtr752, !dbg !119
  br i1 %cusan_isInvalidOrEpoch768, label %cusan_warn769, label %mem.cont770, !dbg !119, !prof !15

mem.cont770:                                      ; preds = %cusan_warn769, %mem.cont739
  %69 = load i32, ptr %cusan_rawPtr743, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %70 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 5, i64 %32, !dbg !120
  %cusan_lowerV771 = ptrtoint ptr %70 to i64, !dbg !121
  %71 = add i64 %cusan_lowerV771, 4, !dbg !121
  %cusan_isInvalidRight772 = icmp ugt i64 %71, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff773 = sub i64 %cusan_lowerV771, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft774 = icmp slt i64 %cusan_accessOff773, 0, !dbg !121
  %cusan_isInvalid775 = or i1 %cusan_isInvalidRight772, %cusan_isInvalidLeft774, !dbg !121
  br i1 %cusan_isInvalid775, label %cusan_warn776, label %mem.cont777, !dbg !121, !prof !15

mem.cont777:                                      ; preds = %cusan_warn776, %mem.cont770
  store i32 %69, ptr %70, align 4, !dbg !121, !tbaa !36
  %72 = mul nsw i32 %2, 6, !dbg !123
  %73 = add nsw i32 %31, %72, !dbg !122
  %74 = sext i32 %73 to i64, !dbg !119
  %75 = getelementptr inbounds i32, ptr %0, i64 %74, !dbg !119
  %cusan_origPtrInt86 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt87 = ptrtoint ptr %75 to i64, !dbg !119
  %cusan_isLocalShifted88 = lshr i64 %cusan_origPtrInt86, 48, !dbg !119
  %cusan_isLocal89 = and i64 %cusan_isLocalShifted88, 1, !dbg !119
  %cusan_dynOff90 = mul i64 %cusan_isLocal89, 8, !dbg !119
  %cusan_dynOff91 = add i64 %cusan_dynOff90, 41, !dbg !119
  %cusan_tagPart92 = lshr i64 %cusan_origPtrInt86, %cusan_dynOff91, !dbg !119
  %cusan_tag93 = and i64 %cusan_tagPart92, 63, !dbg !119
  %cusan_shiftBaseSize94 = add i64 %cusan_tag93, 3, !dbg !119
  %cusan_leastBits95 = xor i64 %cusan_origPtrInt86, %cusan_gepPtrInt87, !dbg !119
  %cusan_isInvalid96 = lshr i64 %cusan_leastBits95, %cusan_shiftBaseSize94, !dbg !119
  %cusan_isInvalidCmp97 = icmp ugt i64 %cusan_isInvalid96, 0, !dbg !119
  %cusan_isInvalidZExt98 = zext i1 %cusan_isInvalidCmp97 to i64, !dbg !119
  %cusan_isInvalidShifted99 = shl i64 %cusan_isInvalidZExt98, 63, !dbg !119
  %cusan_newGEPInt100 = or i64 %cusan_gepPtrInt87, %cusan_isInvalidShifted99, !dbg !119
  %cusan_newGEP101 = inttoptr i64 %cusan_newGEPInt100 to ptr, !dbg !119
  %cusan_ptrInt778 = ptrtoint ptr %cusan_newGEP101 to i64, !dbg !119
  %cusan_isInvalidPtr779 = icmp uge i64 %cusan_ptrInt778, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt780 = and i64 %cusan_ptrInt778, -1152640029630136321, !dbg !119
  %cusan_rawPtr781 = inttoptr i64 %cusan_rawPtrInt780 to ptr, !dbg !119
  %cusan_isLocalShifted782 = lshr i64 %cusan_ptrInt778, 48, !dbg !119
  %cusan_isLocal783 = and i64 %cusan_isLocalShifted782, 1, !dbg !119
  %cusan_dynOff784 = mul i64 %cusan_isLocal783, 8, !dbg !119
  %cusan_dynOff785 = add i64 %cusan_dynOff784, 41, !dbg !119
  %cusan_ptrEpoch786 = lshr i64 %cusan_ptrInt778, 54, !dbg !119
  %cusan_ptrEpochCast787 = trunc i64 %cusan_ptrEpoch786 to i8, !dbg !119
  %cusan_isEpochInvalid788 = icmp ugt i8 %cusan_ptrEpochCast787, %cusan_epochRem, !dbg !119
  %cusan_isLocali1789 = trunc i64 %cusan_isLocal783 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr790 = and i1 %cusan_isEpochInvalid788, %cusan_isLocali1789, !dbg !119
  %cusan_tagPart791 = lshr i64 %cusan_ptrInt778, %cusan_dynOff785, !dbg !119
  %cusan_tag792 = and i64 %cusan_tagPart791, 63, !dbg !119
  %cusan_alignMask793 = shl i64 8, %cusan_tag792, !dbg !119
  %cusan_alignMask794 = sub i64 %cusan_alignMask793, 1, !dbg !119
  %cusan_alignMask795 = xor i64 %cusan_alignMask794, -1, !dbg !119
  %cusan_alignedPtrInt796 = and i64 %cusan_rawPtrInt780, %cusan_alignMask795, !dbg !119
  %cusan_alignedPtr797 = inttoptr i64 %cusan_alignedPtrInt796 to ptr, !dbg !119
  %cusan_exactSize798 = load i64, ptr %cusan_alignedPtr797, align 8, !dbg !119
  %cusan_bound799 = add i64 %cusan_rawPtrInt780, 4, !dbg !119
  %cusan_sizeBound800 = add i64 %cusan_alignedPtrInt796, %cusan_exactSize798, !dbg !119
  %cusan_isInvalid801 = icmp ugt i64 %cusan_bound799, %cusan_sizeBound800, !dbg !119
  %cusan_accessOff802 = sub i64 %cusan_rawPtrInt780, %cusan_alignedPtrInt796, !dbg !119
  %cusan_isInvalidLeft803 = icmp slt i64 %cusan_accessOff802, 8, !dbg !119
  %cusan_isInvalid804 = or i1 %cusan_isInvalid801, %cusan_isInvalidLeft803, !dbg !119
  %cusan_isInvalidFinal805 = or i1 %cusan_isInvalid804, %cusan_isInvalidPtr779, !dbg !119
  %cusan_isInvalidOrEpoch806 = or i1 %cusan_isInvalidFinal805, %cusan_isEpochInvalidOrPtr790, !dbg !119
  br i1 %cusan_isInvalidOrEpoch806, label %cusan_warn807, label %mem.cont808, !dbg !119, !prof !15

mem.cont808:                                      ; preds = %cusan_warn807, %mem.cont777
  %76 = load i32, ptr %cusan_rawPtr781, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %77 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 6, i64 %32, !dbg !120
  %cusan_lowerV809 = ptrtoint ptr %77 to i64, !dbg !121
  %78 = add i64 %cusan_lowerV809, 4, !dbg !121
  %cusan_isInvalidRight810 = icmp ugt i64 %78, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff811 = sub i64 %cusan_lowerV809, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft812 = icmp slt i64 %cusan_accessOff811, 0, !dbg !121
  %cusan_isInvalid813 = or i1 %cusan_isInvalidRight810, %cusan_isInvalidLeft812, !dbg !121
  br i1 %cusan_isInvalid813, label %cusan_warn814, label %mem.cont815, !dbg !121, !prof !15

mem.cont815:                                      ; preds = %cusan_warn814, %mem.cont808
  store i32 %76, ptr %77, align 4, !dbg !121, !tbaa !36
  %79 = mul nsw i32 %2, 7, !dbg !123
  %80 = add nsw i32 %31, %79, !dbg !122
  %81 = sext i32 %80 to i64, !dbg !119
  %82 = getelementptr inbounds i32, ptr %0, i64 %81, !dbg !119
  %cusan_origPtrInt102 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt103 = ptrtoint ptr %82 to i64, !dbg !119
  %cusan_isLocalShifted104 = lshr i64 %cusan_origPtrInt102, 48, !dbg !119
  %cusan_isLocal105 = and i64 %cusan_isLocalShifted104, 1, !dbg !119
  %cusan_dynOff106 = mul i64 %cusan_isLocal105, 8, !dbg !119
  %cusan_dynOff107 = add i64 %cusan_dynOff106, 41, !dbg !119
  %cusan_tagPart108 = lshr i64 %cusan_origPtrInt102, %cusan_dynOff107, !dbg !119
  %cusan_tag109 = and i64 %cusan_tagPart108, 63, !dbg !119
  %cusan_shiftBaseSize110 = add i64 %cusan_tag109, 3, !dbg !119
  %cusan_leastBits111 = xor i64 %cusan_origPtrInt102, %cusan_gepPtrInt103, !dbg !119
  %cusan_isInvalid112 = lshr i64 %cusan_leastBits111, %cusan_shiftBaseSize110, !dbg !119
  %cusan_isInvalidCmp113 = icmp ugt i64 %cusan_isInvalid112, 0, !dbg !119
  %cusan_isInvalidZExt114 = zext i1 %cusan_isInvalidCmp113 to i64, !dbg !119
  %cusan_isInvalidShifted115 = shl i64 %cusan_isInvalidZExt114, 63, !dbg !119
  %cusan_newGEPInt116 = or i64 %cusan_gepPtrInt103, %cusan_isInvalidShifted115, !dbg !119
  %cusan_newGEP117 = inttoptr i64 %cusan_newGEPInt116 to ptr, !dbg !119
  %cusan_ptrInt816 = ptrtoint ptr %cusan_newGEP117 to i64, !dbg !119
  %cusan_isInvalidPtr817 = icmp uge i64 %cusan_ptrInt816, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt818 = and i64 %cusan_ptrInt816, -1152640029630136321, !dbg !119
  %cusan_rawPtr819 = inttoptr i64 %cusan_rawPtrInt818 to ptr, !dbg !119
  %cusan_isLocalShifted820 = lshr i64 %cusan_ptrInt816, 48, !dbg !119
  %cusan_isLocal821 = and i64 %cusan_isLocalShifted820, 1, !dbg !119
  %cusan_dynOff822 = mul i64 %cusan_isLocal821, 8, !dbg !119
  %cusan_dynOff823 = add i64 %cusan_dynOff822, 41, !dbg !119
  %cusan_ptrEpoch824 = lshr i64 %cusan_ptrInt816, 54, !dbg !119
  %cusan_ptrEpochCast825 = trunc i64 %cusan_ptrEpoch824 to i8, !dbg !119
  %cusan_isEpochInvalid826 = icmp ugt i8 %cusan_ptrEpochCast825, %cusan_epochRem, !dbg !119
  %cusan_isLocali1827 = trunc i64 %cusan_isLocal821 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr828 = and i1 %cusan_isEpochInvalid826, %cusan_isLocali1827, !dbg !119
  %cusan_tagPart829 = lshr i64 %cusan_ptrInt816, %cusan_dynOff823, !dbg !119
  %cusan_tag830 = and i64 %cusan_tagPart829, 63, !dbg !119
  %cusan_alignMask831 = shl i64 8, %cusan_tag830, !dbg !119
  %cusan_alignMask832 = sub i64 %cusan_alignMask831, 1, !dbg !119
  %cusan_alignMask833 = xor i64 %cusan_alignMask832, -1, !dbg !119
  %cusan_alignedPtrInt834 = and i64 %cusan_rawPtrInt818, %cusan_alignMask833, !dbg !119
  %cusan_alignedPtr835 = inttoptr i64 %cusan_alignedPtrInt834 to ptr, !dbg !119
  %cusan_exactSize836 = load i64, ptr %cusan_alignedPtr835, align 8, !dbg !119
  %cusan_bound837 = add i64 %cusan_rawPtrInt818, 4, !dbg !119
  %cusan_sizeBound838 = add i64 %cusan_alignedPtrInt834, %cusan_exactSize836, !dbg !119
  %cusan_isInvalid839 = icmp ugt i64 %cusan_bound837, %cusan_sizeBound838, !dbg !119
  %cusan_accessOff840 = sub i64 %cusan_rawPtrInt818, %cusan_alignedPtrInt834, !dbg !119
  %cusan_isInvalidLeft841 = icmp slt i64 %cusan_accessOff840, 8, !dbg !119
  %cusan_isInvalid842 = or i1 %cusan_isInvalid839, %cusan_isInvalidLeft841, !dbg !119
  %cusan_isInvalidFinal843 = or i1 %cusan_isInvalid842, %cusan_isInvalidPtr817, !dbg !119
  %cusan_isInvalidOrEpoch844 = or i1 %cusan_isInvalidFinal843, %cusan_isEpochInvalidOrPtr828, !dbg !119
  br i1 %cusan_isInvalidOrEpoch844, label %cusan_warn845, label %mem.cont846, !dbg !119, !prof !15

mem.cont846:                                      ; preds = %cusan_warn845, %mem.cont815
  %83 = load i32, ptr %cusan_rawPtr819, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %84 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 7, i64 %32, !dbg !120
  %cusan_lowerV847 = ptrtoint ptr %84 to i64, !dbg !121
  %85 = add i64 %cusan_lowerV847, 4, !dbg !121
  %cusan_isInvalidRight848 = icmp ugt i64 %85, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff849 = sub i64 %cusan_lowerV847, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft850 = icmp slt i64 %cusan_accessOff849, 0, !dbg !121
  %cusan_isInvalid851 = or i1 %cusan_isInvalidRight848, %cusan_isInvalidLeft850, !dbg !121
  br i1 %cusan_isInvalid851, label %cusan_warn852, label %mem.cont853, !dbg !121, !prof !15

mem.cont853:                                      ; preds = %cusan_warn852, %mem.cont846
  store i32 %83, ptr %84, align 4, !dbg !121, !tbaa !36
  %86 = shl nsw i32 %2, 3, !dbg !123
  %87 = add nsw i32 %31, %86, !dbg !122
  %88 = sext i32 %87 to i64, !dbg !119
  %89 = getelementptr inbounds i32, ptr %0, i64 %88, !dbg !119
  %cusan_origPtrInt118 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt119 = ptrtoint ptr %89 to i64, !dbg !119
  %cusan_isLocalShifted120 = lshr i64 %cusan_origPtrInt118, 48, !dbg !119
  %cusan_isLocal121 = and i64 %cusan_isLocalShifted120, 1, !dbg !119
  %cusan_dynOff122 = mul i64 %cusan_isLocal121, 8, !dbg !119
  %cusan_dynOff123 = add i64 %cusan_dynOff122, 41, !dbg !119
  %cusan_tagPart124 = lshr i64 %cusan_origPtrInt118, %cusan_dynOff123, !dbg !119
  %cusan_tag125 = and i64 %cusan_tagPart124, 63, !dbg !119
  %cusan_shiftBaseSize126 = add i64 %cusan_tag125, 3, !dbg !119
  %cusan_leastBits127 = xor i64 %cusan_origPtrInt118, %cusan_gepPtrInt119, !dbg !119
  %cusan_isInvalid128 = lshr i64 %cusan_leastBits127, %cusan_shiftBaseSize126, !dbg !119
  %cusan_isInvalidCmp129 = icmp ugt i64 %cusan_isInvalid128, 0, !dbg !119
  %cusan_isInvalidZExt130 = zext i1 %cusan_isInvalidCmp129 to i64, !dbg !119
  %cusan_isInvalidShifted131 = shl i64 %cusan_isInvalidZExt130, 63, !dbg !119
  %cusan_newGEPInt132 = or i64 %cusan_gepPtrInt119, %cusan_isInvalidShifted131, !dbg !119
  %cusan_newGEP133 = inttoptr i64 %cusan_newGEPInt132 to ptr, !dbg !119
  %cusan_ptrInt854 = ptrtoint ptr %cusan_newGEP133 to i64, !dbg !119
  %cusan_isInvalidPtr855 = icmp uge i64 %cusan_ptrInt854, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt856 = and i64 %cusan_ptrInt854, -1152640029630136321, !dbg !119
  %cusan_rawPtr857 = inttoptr i64 %cusan_rawPtrInt856 to ptr, !dbg !119
  %cusan_isLocalShifted858 = lshr i64 %cusan_ptrInt854, 48, !dbg !119
  %cusan_isLocal859 = and i64 %cusan_isLocalShifted858, 1, !dbg !119
  %cusan_dynOff860 = mul i64 %cusan_isLocal859, 8, !dbg !119
  %cusan_dynOff861 = add i64 %cusan_dynOff860, 41, !dbg !119
  %cusan_ptrEpoch862 = lshr i64 %cusan_ptrInt854, 54, !dbg !119
  %cusan_ptrEpochCast863 = trunc i64 %cusan_ptrEpoch862 to i8, !dbg !119
  %cusan_isEpochInvalid864 = icmp ugt i8 %cusan_ptrEpochCast863, %cusan_epochRem, !dbg !119
  %cusan_isLocali1865 = trunc i64 %cusan_isLocal859 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr866 = and i1 %cusan_isEpochInvalid864, %cusan_isLocali1865, !dbg !119
  %cusan_tagPart867 = lshr i64 %cusan_ptrInt854, %cusan_dynOff861, !dbg !119
  %cusan_tag868 = and i64 %cusan_tagPart867, 63, !dbg !119
  %cusan_alignMask869 = shl i64 8, %cusan_tag868, !dbg !119
  %cusan_alignMask870 = sub i64 %cusan_alignMask869, 1, !dbg !119
  %cusan_alignMask871 = xor i64 %cusan_alignMask870, -1, !dbg !119
  %cusan_alignedPtrInt872 = and i64 %cusan_rawPtrInt856, %cusan_alignMask871, !dbg !119
  %cusan_alignedPtr873 = inttoptr i64 %cusan_alignedPtrInt872 to ptr, !dbg !119
  %cusan_exactSize874 = load i64, ptr %cusan_alignedPtr873, align 8, !dbg !119
  %cusan_bound875 = add i64 %cusan_rawPtrInt856, 4, !dbg !119
  %cusan_sizeBound876 = add i64 %cusan_alignedPtrInt872, %cusan_exactSize874, !dbg !119
  %cusan_isInvalid877 = icmp ugt i64 %cusan_bound875, %cusan_sizeBound876, !dbg !119
  %cusan_accessOff878 = sub i64 %cusan_rawPtrInt856, %cusan_alignedPtrInt872, !dbg !119
  %cusan_isInvalidLeft879 = icmp slt i64 %cusan_accessOff878, 8, !dbg !119
  %cusan_isInvalid880 = or i1 %cusan_isInvalid877, %cusan_isInvalidLeft879, !dbg !119
  %cusan_isInvalidFinal881 = or i1 %cusan_isInvalid880, %cusan_isInvalidPtr855, !dbg !119
  %cusan_isInvalidOrEpoch882 = or i1 %cusan_isInvalidFinal881, %cusan_isEpochInvalidOrPtr866, !dbg !119
  br i1 %cusan_isInvalidOrEpoch882, label %cusan_warn883, label %mem.cont884, !dbg !119, !prof !15

mem.cont884:                                      ; preds = %cusan_warn883, %mem.cont853
  %90 = load i32, ptr %cusan_rawPtr857, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %91 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 8, i64 %32, !dbg !120
  %cusan_lowerV885 = ptrtoint ptr %91 to i64, !dbg !121
  %92 = add i64 %cusan_lowerV885, 4, !dbg !121
  %cusan_isInvalidRight886 = icmp ugt i64 %92, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff887 = sub i64 %cusan_lowerV885, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft888 = icmp slt i64 %cusan_accessOff887, 0, !dbg !121
  %cusan_isInvalid889 = or i1 %cusan_isInvalidRight886, %cusan_isInvalidLeft888, !dbg !121
  br i1 %cusan_isInvalid889, label %cusan_warn890, label %mem.cont891, !dbg !121, !prof !15

mem.cont891:                                      ; preds = %cusan_warn890, %mem.cont884
  store i32 %90, ptr %91, align 4, !dbg !121, !tbaa !36
  %93 = mul nsw i32 %2, 9, !dbg !123
  %94 = add nsw i32 %31, %93, !dbg !122
  %95 = sext i32 %94 to i64, !dbg !119
  %96 = getelementptr inbounds i32, ptr %0, i64 %95, !dbg !119
  %cusan_origPtrInt134 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt135 = ptrtoint ptr %96 to i64, !dbg !119
  %cusan_isLocalShifted136 = lshr i64 %cusan_origPtrInt134, 48, !dbg !119
  %cusan_isLocal137 = and i64 %cusan_isLocalShifted136, 1, !dbg !119
  %cusan_dynOff138 = mul i64 %cusan_isLocal137, 8, !dbg !119
  %cusan_dynOff139 = add i64 %cusan_dynOff138, 41, !dbg !119
  %cusan_tagPart140 = lshr i64 %cusan_origPtrInt134, %cusan_dynOff139, !dbg !119
  %cusan_tag141 = and i64 %cusan_tagPart140, 63, !dbg !119
  %cusan_shiftBaseSize142 = add i64 %cusan_tag141, 3, !dbg !119
  %cusan_leastBits143 = xor i64 %cusan_origPtrInt134, %cusan_gepPtrInt135, !dbg !119
  %cusan_isInvalid144 = lshr i64 %cusan_leastBits143, %cusan_shiftBaseSize142, !dbg !119
  %cusan_isInvalidCmp145 = icmp ugt i64 %cusan_isInvalid144, 0, !dbg !119
  %cusan_isInvalidZExt146 = zext i1 %cusan_isInvalidCmp145 to i64, !dbg !119
  %cusan_isInvalidShifted147 = shl i64 %cusan_isInvalidZExt146, 63, !dbg !119
  %cusan_newGEPInt148 = or i64 %cusan_gepPtrInt135, %cusan_isInvalidShifted147, !dbg !119
  %cusan_newGEP149 = inttoptr i64 %cusan_newGEPInt148 to ptr, !dbg !119
  %cusan_ptrInt892 = ptrtoint ptr %cusan_newGEP149 to i64, !dbg !119
  %cusan_isInvalidPtr893 = icmp uge i64 %cusan_ptrInt892, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt894 = and i64 %cusan_ptrInt892, -1152640029630136321, !dbg !119
  %cusan_rawPtr895 = inttoptr i64 %cusan_rawPtrInt894 to ptr, !dbg !119
  %cusan_isLocalShifted896 = lshr i64 %cusan_ptrInt892, 48, !dbg !119
  %cusan_isLocal897 = and i64 %cusan_isLocalShifted896, 1, !dbg !119
  %cusan_dynOff898 = mul i64 %cusan_isLocal897, 8, !dbg !119
  %cusan_dynOff899 = add i64 %cusan_dynOff898, 41, !dbg !119
  %cusan_ptrEpoch900 = lshr i64 %cusan_ptrInt892, 54, !dbg !119
  %cusan_ptrEpochCast901 = trunc i64 %cusan_ptrEpoch900 to i8, !dbg !119
  %cusan_isEpochInvalid902 = icmp ugt i8 %cusan_ptrEpochCast901, %cusan_epochRem, !dbg !119
  %cusan_isLocali1903 = trunc i64 %cusan_isLocal897 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr904 = and i1 %cusan_isEpochInvalid902, %cusan_isLocali1903, !dbg !119
  %cusan_tagPart905 = lshr i64 %cusan_ptrInt892, %cusan_dynOff899, !dbg !119
  %cusan_tag906 = and i64 %cusan_tagPart905, 63, !dbg !119
  %cusan_alignMask907 = shl i64 8, %cusan_tag906, !dbg !119
  %cusan_alignMask908 = sub i64 %cusan_alignMask907, 1, !dbg !119
  %cusan_alignMask909 = xor i64 %cusan_alignMask908, -1, !dbg !119
  %cusan_alignedPtrInt910 = and i64 %cusan_rawPtrInt894, %cusan_alignMask909, !dbg !119
  %cusan_alignedPtr911 = inttoptr i64 %cusan_alignedPtrInt910 to ptr, !dbg !119
  %cusan_exactSize912 = load i64, ptr %cusan_alignedPtr911, align 8, !dbg !119
  %cusan_bound913 = add i64 %cusan_rawPtrInt894, 4, !dbg !119
  %cusan_sizeBound914 = add i64 %cusan_alignedPtrInt910, %cusan_exactSize912, !dbg !119
  %cusan_isInvalid915 = icmp ugt i64 %cusan_bound913, %cusan_sizeBound914, !dbg !119
  %cusan_accessOff916 = sub i64 %cusan_rawPtrInt894, %cusan_alignedPtrInt910, !dbg !119
  %cusan_isInvalidLeft917 = icmp slt i64 %cusan_accessOff916, 8, !dbg !119
  %cusan_isInvalid918 = or i1 %cusan_isInvalid915, %cusan_isInvalidLeft917, !dbg !119
  %cusan_isInvalidFinal919 = or i1 %cusan_isInvalid918, %cusan_isInvalidPtr893, !dbg !119
  %cusan_isInvalidOrEpoch920 = or i1 %cusan_isInvalidFinal919, %cusan_isEpochInvalidOrPtr904, !dbg !119
  br i1 %cusan_isInvalidOrEpoch920, label %cusan_warn921, label %mem.cont922, !dbg !119, !prof !15

mem.cont922:                                      ; preds = %cusan_warn921, %mem.cont891
  %97 = load i32, ptr %cusan_rawPtr895, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %98 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 9, i64 %32, !dbg !120
  %cusan_lowerV923 = ptrtoint ptr %98 to i64, !dbg !121
  %99 = add i64 %cusan_lowerV923, 4, !dbg !121
  %cusan_isInvalidRight924 = icmp ugt i64 %99, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff925 = sub i64 %cusan_lowerV923, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft926 = icmp slt i64 %cusan_accessOff925, 0, !dbg !121
  %cusan_isInvalid927 = or i1 %cusan_isInvalidRight924, %cusan_isInvalidLeft926, !dbg !121
  br i1 %cusan_isInvalid927, label %cusan_warn928, label %mem.cont929, !dbg !121, !prof !15

mem.cont929:                                      ; preds = %cusan_warn928, %mem.cont922
  store i32 %97, ptr %98, align 4, !dbg !121, !tbaa !36
  %100 = mul nsw i32 %2, 10, !dbg !123
  %101 = add nsw i32 %31, %100, !dbg !122
  %102 = sext i32 %101 to i64, !dbg !119
  %103 = getelementptr inbounds i32, ptr %0, i64 %102, !dbg !119
  %cusan_origPtrInt150 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt151 = ptrtoint ptr %103 to i64, !dbg !119
  %cusan_isLocalShifted152 = lshr i64 %cusan_origPtrInt150, 48, !dbg !119
  %cusan_isLocal153 = and i64 %cusan_isLocalShifted152, 1, !dbg !119
  %cusan_dynOff154 = mul i64 %cusan_isLocal153, 8, !dbg !119
  %cusan_dynOff155 = add i64 %cusan_dynOff154, 41, !dbg !119
  %cusan_tagPart156 = lshr i64 %cusan_origPtrInt150, %cusan_dynOff155, !dbg !119
  %cusan_tag157 = and i64 %cusan_tagPart156, 63, !dbg !119
  %cusan_shiftBaseSize158 = add i64 %cusan_tag157, 3, !dbg !119
  %cusan_leastBits159 = xor i64 %cusan_origPtrInt150, %cusan_gepPtrInt151, !dbg !119
  %cusan_isInvalid160 = lshr i64 %cusan_leastBits159, %cusan_shiftBaseSize158, !dbg !119
  %cusan_isInvalidCmp161 = icmp ugt i64 %cusan_isInvalid160, 0, !dbg !119
  %cusan_isInvalidZExt162 = zext i1 %cusan_isInvalidCmp161 to i64, !dbg !119
  %cusan_isInvalidShifted163 = shl i64 %cusan_isInvalidZExt162, 63, !dbg !119
  %cusan_newGEPInt164 = or i64 %cusan_gepPtrInt151, %cusan_isInvalidShifted163, !dbg !119
  %cusan_newGEP165 = inttoptr i64 %cusan_newGEPInt164 to ptr, !dbg !119
  %cusan_ptrInt930 = ptrtoint ptr %cusan_newGEP165 to i64, !dbg !119
  %cusan_isInvalidPtr931 = icmp uge i64 %cusan_ptrInt930, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt932 = and i64 %cusan_ptrInt930, -1152640029630136321, !dbg !119
  %cusan_rawPtr933 = inttoptr i64 %cusan_rawPtrInt932 to ptr, !dbg !119
  %cusan_isLocalShifted934 = lshr i64 %cusan_ptrInt930, 48, !dbg !119
  %cusan_isLocal935 = and i64 %cusan_isLocalShifted934, 1, !dbg !119
  %cusan_dynOff936 = mul i64 %cusan_isLocal935, 8, !dbg !119
  %cusan_dynOff937 = add i64 %cusan_dynOff936, 41, !dbg !119
  %cusan_ptrEpoch938 = lshr i64 %cusan_ptrInt930, 54, !dbg !119
  %cusan_ptrEpochCast939 = trunc i64 %cusan_ptrEpoch938 to i8, !dbg !119
  %cusan_isEpochInvalid940 = icmp ugt i8 %cusan_ptrEpochCast939, %cusan_epochRem, !dbg !119
  %cusan_isLocali1941 = trunc i64 %cusan_isLocal935 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr942 = and i1 %cusan_isEpochInvalid940, %cusan_isLocali1941, !dbg !119
  %cusan_tagPart943 = lshr i64 %cusan_ptrInt930, %cusan_dynOff937, !dbg !119
  %cusan_tag944 = and i64 %cusan_tagPart943, 63, !dbg !119
  %cusan_alignMask945 = shl i64 8, %cusan_tag944, !dbg !119
  %cusan_alignMask946 = sub i64 %cusan_alignMask945, 1, !dbg !119
  %cusan_alignMask947 = xor i64 %cusan_alignMask946, -1, !dbg !119
  %cusan_alignedPtrInt948 = and i64 %cusan_rawPtrInt932, %cusan_alignMask947, !dbg !119
  %cusan_alignedPtr949 = inttoptr i64 %cusan_alignedPtrInt948 to ptr, !dbg !119
  %cusan_exactSize950 = load i64, ptr %cusan_alignedPtr949, align 8, !dbg !119
  %cusan_bound951 = add i64 %cusan_rawPtrInt932, 4, !dbg !119
  %cusan_sizeBound952 = add i64 %cusan_alignedPtrInt948, %cusan_exactSize950, !dbg !119
  %cusan_isInvalid953 = icmp ugt i64 %cusan_bound951, %cusan_sizeBound952, !dbg !119
  %cusan_accessOff954 = sub i64 %cusan_rawPtrInt932, %cusan_alignedPtrInt948, !dbg !119
  %cusan_isInvalidLeft955 = icmp slt i64 %cusan_accessOff954, 8, !dbg !119
  %cusan_isInvalid956 = or i1 %cusan_isInvalid953, %cusan_isInvalidLeft955, !dbg !119
  %cusan_isInvalidFinal957 = or i1 %cusan_isInvalid956, %cusan_isInvalidPtr931, !dbg !119
  %cusan_isInvalidOrEpoch958 = or i1 %cusan_isInvalidFinal957, %cusan_isEpochInvalidOrPtr942, !dbg !119
  br i1 %cusan_isInvalidOrEpoch958, label %cusan_warn959, label %mem.cont960, !dbg !119, !prof !15

mem.cont960:                                      ; preds = %cusan_warn959, %mem.cont929
  %104 = load i32, ptr %cusan_rawPtr933, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %105 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 10, i64 %32, !dbg !120
  %cusan_lowerV961 = ptrtoint ptr %105 to i64, !dbg !121
  %106 = add i64 %cusan_lowerV961, 4, !dbg !121
  %cusan_isInvalidRight962 = icmp ugt i64 %106, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff963 = sub i64 %cusan_lowerV961, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft964 = icmp slt i64 %cusan_accessOff963, 0, !dbg !121
  %cusan_isInvalid965 = or i1 %cusan_isInvalidRight962, %cusan_isInvalidLeft964, !dbg !121
  br i1 %cusan_isInvalid965, label %cusan_warn966, label %mem.cont967, !dbg !121, !prof !15

mem.cont967:                                      ; preds = %cusan_warn966, %mem.cont960
  store i32 %104, ptr %105, align 4, !dbg !121, !tbaa !36
  %107 = mul nsw i32 %2, 11, !dbg !123
  %108 = add nsw i32 %31, %107, !dbg !122
  %109 = sext i32 %108 to i64, !dbg !119
  %110 = getelementptr inbounds i32, ptr %0, i64 %109, !dbg !119
  %cusan_origPtrInt166 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt167 = ptrtoint ptr %110 to i64, !dbg !119
  %cusan_isLocalShifted168 = lshr i64 %cusan_origPtrInt166, 48, !dbg !119
  %cusan_isLocal169 = and i64 %cusan_isLocalShifted168, 1, !dbg !119
  %cusan_dynOff170 = mul i64 %cusan_isLocal169, 8, !dbg !119
  %cusan_dynOff171 = add i64 %cusan_dynOff170, 41, !dbg !119
  %cusan_tagPart172 = lshr i64 %cusan_origPtrInt166, %cusan_dynOff171, !dbg !119
  %cusan_tag173 = and i64 %cusan_tagPart172, 63, !dbg !119
  %cusan_shiftBaseSize174 = add i64 %cusan_tag173, 3, !dbg !119
  %cusan_leastBits175 = xor i64 %cusan_origPtrInt166, %cusan_gepPtrInt167, !dbg !119
  %cusan_isInvalid176 = lshr i64 %cusan_leastBits175, %cusan_shiftBaseSize174, !dbg !119
  %cusan_isInvalidCmp177 = icmp ugt i64 %cusan_isInvalid176, 0, !dbg !119
  %cusan_isInvalidZExt178 = zext i1 %cusan_isInvalidCmp177 to i64, !dbg !119
  %cusan_isInvalidShifted179 = shl i64 %cusan_isInvalidZExt178, 63, !dbg !119
  %cusan_newGEPInt180 = or i64 %cusan_gepPtrInt167, %cusan_isInvalidShifted179, !dbg !119
  %cusan_newGEP181 = inttoptr i64 %cusan_newGEPInt180 to ptr, !dbg !119
  %cusan_ptrInt968 = ptrtoint ptr %cusan_newGEP181 to i64, !dbg !119
  %cusan_isInvalidPtr969 = icmp uge i64 %cusan_ptrInt968, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt970 = and i64 %cusan_ptrInt968, -1152640029630136321, !dbg !119
  %cusan_rawPtr971 = inttoptr i64 %cusan_rawPtrInt970 to ptr, !dbg !119
  %cusan_isLocalShifted972 = lshr i64 %cusan_ptrInt968, 48, !dbg !119
  %cusan_isLocal973 = and i64 %cusan_isLocalShifted972, 1, !dbg !119
  %cusan_dynOff974 = mul i64 %cusan_isLocal973, 8, !dbg !119
  %cusan_dynOff975 = add i64 %cusan_dynOff974, 41, !dbg !119
  %cusan_ptrEpoch976 = lshr i64 %cusan_ptrInt968, 54, !dbg !119
  %cusan_ptrEpochCast977 = trunc i64 %cusan_ptrEpoch976 to i8, !dbg !119
  %cusan_isEpochInvalid978 = icmp ugt i8 %cusan_ptrEpochCast977, %cusan_epochRem, !dbg !119
  %cusan_isLocali1979 = trunc i64 %cusan_isLocal973 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr980 = and i1 %cusan_isEpochInvalid978, %cusan_isLocali1979, !dbg !119
  %cusan_tagPart981 = lshr i64 %cusan_ptrInt968, %cusan_dynOff975, !dbg !119
  %cusan_tag982 = and i64 %cusan_tagPart981, 63, !dbg !119
  %cusan_alignMask983 = shl i64 8, %cusan_tag982, !dbg !119
  %cusan_alignMask984 = sub i64 %cusan_alignMask983, 1, !dbg !119
  %cusan_alignMask985 = xor i64 %cusan_alignMask984, -1, !dbg !119
  %cusan_alignedPtrInt986 = and i64 %cusan_rawPtrInt970, %cusan_alignMask985, !dbg !119
  %cusan_alignedPtr987 = inttoptr i64 %cusan_alignedPtrInt986 to ptr, !dbg !119
  %cusan_exactSize988 = load i64, ptr %cusan_alignedPtr987, align 8, !dbg !119
  %cusan_bound989 = add i64 %cusan_rawPtrInt970, 4, !dbg !119
  %cusan_sizeBound990 = add i64 %cusan_alignedPtrInt986, %cusan_exactSize988, !dbg !119
  %cusan_isInvalid991 = icmp ugt i64 %cusan_bound989, %cusan_sizeBound990, !dbg !119
  %cusan_accessOff992 = sub i64 %cusan_rawPtrInt970, %cusan_alignedPtrInt986, !dbg !119
  %cusan_isInvalidLeft993 = icmp slt i64 %cusan_accessOff992, 8, !dbg !119
  %cusan_isInvalid994 = or i1 %cusan_isInvalid991, %cusan_isInvalidLeft993, !dbg !119
  %cusan_isInvalidFinal995 = or i1 %cusan_isInvalid994, %cusan_isInvalidPtr969, !dbg !119
  %cusan_isInvalidOrEpoch996 = or i1 %cusan_isInvalidFinal995, %cusan_isEpochInvalidOrPtr980, !dbg !119
  br i1 %cusan_isInvalidOrEpoch996, label %cusan_warn997, label %mem.cont998, !dbg !119, !prof !15

mem.cont998:                                      ; preds = %cusan_warn997, %mem.cont967
  %111 = load i32, ptr %cusan_rawPtr971, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %112 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 11, i64 %32, !dbg !120
  %cusan_lowerV999 = ptrtoint ptr %112 to i64, !dbg !121
  %113 = add i64 %cusan_lowerV999, 4, !dbg !121
  %cusan_isInvalidRight1000 = icmp ugt i64 %113, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff1001 = sub i64 %cusan_lowerV999, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft1002 = icmp slt i64 %cusan_accessOff1001, 0, !dbg !121
  %cusan_isInvalid1003 = or i1 %cusan_isInvalidRight1000, %cusan_isInvalidLeft1002, !dbg !121
  br i1 %cusan_isInvalid1003, label %cusan_warn1004, label %mem.cont1005, !dbg !121, !prof !15

mem.cont1005:                                     ; preds = %cusan_warn1004, %mem.cont998
  store i32 %111, ptr %112, align 4, !dbg !121, !tbaa !36
  %114 = mul nsw i32 %2, 12, !dbg !123
  %115 = add nsw i32 %31, %114, !dbg !122
  %116 = sext i32 %115 to i64, !dbg !119
  %117 = getelementptr inbounds i32, ptr %0, i64 %116, !dbg !119
  %cusan_origPtrInt182 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt183 = ptrtoint ptr %117 to i64, !dbg !119
  %cusan_isLocalShifted184 = lshr i64 %cusan_origPtrInt182, 48, !dbg !119
  %cusan_isLocal185 = and i64 %cusan_isLocalShifted184, 1, !dbg !119
  %cusan_dynOff186 = mul i64 %cusan_isLocal185, 8, !dbg !119
  %cusan_dynOff187 = add i64 %cusan_dynOff186, 41, !dbg !119
  %cusan_tagPart188 = lshr i64 %cusan_origPtrInt182, %cusan_dynOff187, !dbg !119
  %cusan_tag189 = and i64 %cusan_tagPart188, 63, !dbg !119
  %cusan_shiftBaseSize190 = add i64 %cusan_tag189, 3, !dbg !119
  %cusan_leastBits191 = xor i64 %cusan_origPtrInt182, %cusan_gepPtrInt183, !dbg !119
  %cusan_isInvalid192 = lshr i64 %cusan_leastBits191, %cusan_shiftBaseSize190, !dbg !119
  %cusan_isInvalidCmp193 = icmp ugt i64 %cusan_isInvalid192, 0, !dbg !119
  %cusan_isInvalidZExt194 = zext i1 %cusan_isInvalidCmp193 to i64, !dbg !119
  %cusan_isInvalidShifted195 = shl i64 %cusan_isInvalidZExt194, 63, !dbg !119
  %cusan_newGEPInt196 = or i64 %cusan_gepPtrInt183, %cusan_isInvalidShifted195, !dbg !119
  %cusan_newGEP197 = inttoptr i64 %cusan_newGEPInt196 to ptr, !dbg !119
  %cusan_ptrInt1006 = ptrtoint ptr %cusan_newGEP197 to i64, !dbg !119
  %cusan_isInvalidPtr1007 = icmp uge i64 %cusan_ptrInt1006, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt1008 = and i64 %cusan_ptrInt1006, -1152640029630136321, !dbg !119
  %cusan_rawPtr1009 = inttoptr i64 %cusan_rawPtrInt1008 to ptr, !dbg !119
  %cusan_isLocalShifted1010 = lshr i64 %cusan_ptrInt1006, 48, !dbg !119
  %cusan_isLocal1011 = and i64 %cusan_isLocalShifted1010, 1, !dbg !119
  %cusan_dynOff1012 = mul i64 %cusan_isLocal1011, 8, !dbg !119
  %cusan_dynOff1013 = add i64 %cusan_dynOff1012, 41, !dbg !119
  %cusan_ptrEpoch1014 = lshr i64 %cusan_ptrInt1006, 54, !dbg !119
  %cusan_ptrEpochCast1015 = trunc i64 %cusan_ptrEpoch1014 to i8, !dbg !119
  %cusan_isEpochInvalid1016 = icmp ugt i8 %cusan_ptrEpochCast1015, %cusan_epochRem, !dbg !119
  %cusan_isLocali11017 = trunc i64 %cusan_isLocal1011 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr1018 = and i1 %cusan_isEpochInvalid1016, %cusan_isLocali11017, !dbg !119
  %cusan_tagPart1019 = lshr i64 %cusan_ptrInt1006, %cusan_dynOff1013, !dbg !119
  %cusan_tag1020 = and i64 %cusan_tagPart1019, 63, !dbg !119
  %cusan_alignMask1021 = shl i64 8, %cusan_tag1020, !dbg !119
  %cusan_alignMask1022 = sub i64 %cusan_alignMask1021, 1, !dbg !119
  %cusan_alignMask1023 = xor i64 %cusan_alignMask1022, -1, !dbg !119
  %cusan_alignedPtrInt1024 = and i64 %cusan_rawPtrInt1008, %cusan_alignMask1023, !dbg !119
  %cusan_alignedPtr1025 = inttoptr i64 %cusan_alignedPtrInt1024 to ptr, !dbg !119
  %cusan_exactSize1026 = load i64, ptr %cusan_alignedPtr1025, align 8, !dbg !119
  %cusan_bound1027 = add i64 %cusan_rawPtrInt1008, 4, !dbg !119
  %cusan_sizeBound1028 = add i64 %cusan_alignedPtrInt1024, %cusan_exactSize1026, !dbg !119
  %cusan_isInvalid1029 = icmp ugt i64 %cusan_bound1027, %cusan_sizeBound1028, !dbg !119
  %cusan_accessOff1030 = sub i64 %cusan_rawPtrInt1008, %cusan_alignedPtrInt1024, !dbg !119
  %cusan_isInvalidLeft1031 = icmp slt i64 %cusan_accessOff1030, 8, !dbg !119
  %cusan_isInvalid1032 = or i1 %cusan_isInvalid1029, %cusan_isInvalidLeft1031, !dbg !119
  %cusan_isInvalidFinal1033 = or i1 %cusan_isInvalid1032, %cusan_isInvalidPtr1007, !dbg !119
  %cusan_isInvalidOrEpoch1034 = or i1 %cusan_isInvalidFinal1033, %cusan_isEpochInvalidOrPtr1018, !dbg !119
  br i1 %cusan_isInvalidOrEpoch1034, label %cusan_warn1035, label %mem.cont1036, !dbg !119, !prof !15

mem.cont1036:                                     ; preds = %cusan_warn1035, %mem.cont1005
  %118 = load i32, ptr %cusan_rawPtr1009, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %119 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 12, i64 %32, !dbg !120
  %cusan_lowerV1037 = ptrtoint ptr %119 to i64, !dbg !121
  %120 = add i64 %cusan_lowerV1037, 4, !dbg !121
  %cusan_isInvalidRight1038 = icmp ugt i64 %120, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff1039 = sub i64 %cusan_lowerV1037, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft1040 = icmp slt i64 %cusan_accessOff1039, 0, !dbg !121
  %cusan_isInvalid1041 = or i1 %cusan_isInvalidRight1038, %cusan_isInvalidLeft1040, !dbg !121
  br i1 %cusan_isInvalid1041, label %cusan_warn1042, label %mem.cont1043, !dbg !121, !prof !15

mem.cont1043:                                     ; preds = %cusan_warn1042, %mem.cont1036
  store i32 %118, ptr %119, align 4, !dbg !121, !tbaa !36
  %121 = mul nsw i32 %2, 13, !dbg !123
  %122 = add nsw i32 %31, %121, !dbg !122
  %123 = sext i32 %122 to i64, !dbg !119
  %124 = getelementptr inbounds i32, ptr %0, i64 %123, !dbg !119
  %cusan_origPtrInt198 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt199 = ptrtoint ptr %124 to i64, !dbg !119
  %cusan_isLocalShifted200 = lshr i64 %cusan_origPtrInt198, 48, !dbg !119
  %cusan_isLocal201 = and i64 %cusan_isLocalShifted200, 1, !dbg !119
  %cusan_dynOff202 = mul i64 %cusan_isLocal201, 8, !dbg !119
  %cusan_dynOff203 = add i64 %cusan_dynOff202, 41, !dbg !119
  %cusan_tagPart204 = lshr i64 %cusan_origPtrInt198, %cusan_dynOff203, !dbg !119
  %cusan_tag205 = and i64 %cusan_tagPart204, 63, !dbg !119
  %cusan_shiftBaseSize206 = add i64 %cusan_tag205, 3, !dbg !119
  %cusan_leastBits207 = xor i64 %cusan_origPtrInt198, %cusan_gepPtrInt199, !dbg !119
  %cusan_isInvalid208 = lshr i64 %cusan_leastBits207, %cusan_shiftBaseSize206, !dbg !119
  %cusan_isInvalidCmp209 = icmp ugt i64 %cusan_isInvalid208, 0, !dbg !119
  %cusan_isInvalidZExt210 = zext i1 %cusan_isInvalidCmp209 to i64, !dbg !119
  %cusan_isInvalidShifted211 = shl i64 %cusan_isInvalidZExt210, 63, !dbg !119
  %cusan_newGEPInt212 = or i64 %cusan_gepPtrInt199, %cusan_isInvalidShifted211, !dbg !119
  %cusan_newGEP213 = inttoptr i64 %cusan_newGEPInt212 to ptr, !dbg !119
  %cusan_ptrInt1044 = ptrtoint ptr %cusan_newGEP213 to i64, !dbg !119
  %cusan_isInvalidPtr1045 = icmp uge i64 %cusan_ptrInt1044, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt1046 = and i64 %cusan_ptrInt1044, -1152640029630136321, !dbg !119
  %cusan_rawPtr1047 = inttoptr i64 %cusan_rawPtrInt1046 to ptr, !dbg !119
  %cusan_isLocalShifted1048 = lshr i64 %cusan_ptrInt1044, 48, !dbg !119
  %cusan_isLocal1049 = and i64 %cusan_isLocalShifted1048, 1, !dbg !119
  %cusan_dynOff1050 = mul i64 %cusan_isLocal1049, 8, !dbg !119
  %cusan_dynOff1051 = add i64 %cusan_dynOff1050, 41, !dbg !119
  %cusan_ptrEpoch1052 = lshr i64 %cusan_ptrInt1044, 54, !dbg !119
  %cusan_ptrEpochCast1053 = trunc i64 %cusan_ptrEpoch1052 to i8, !dbg !119
  %cusan_isEpochInvalid1054 = icmp ugt i8 %cusan_ptrEpochCast1053, %cusan_epochRem, !dbg !119
  %cusan_isLocali11055 = trunc i64 %cusan_isLocal1049 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr1056 = and i1 %cusan_isEpochInvalid1054, %cusan_isLocali11055, !dbg !119
  %cusan_tagPart1057 = lshr i64 %cusan_ptrInt1044, %cusan_dynOff1051, !dbg !119
  %cusan_tag1058 = and i64 %cusan_tagPart1057, 63, !dbg !119
  %cusan_alignMask1059 = shl i64 8, %cusan_tag1058, !dbg !119
  %cusan_alignMask1060 = sub i64 %cusan_alignMask1059, 1, !dbg !119
  %cusan_alignMask1061 = xor i64 %cusan_alignMask1060, -1, !dbg !119
  %cusan_alignedPtrInt1062 = and i64 %cusan_rawPtrInt1046, %cusan_alignMask1061, !dbg !119
  %cusan_alignedPtr1063 = inttoptr i64 %cusan_alignedPtrInt1062 to ptr, !dbg !119
  %cusan_exactSize1064 = load i64, ptr %cusan_alignedPtr1063, align 8, !dbg !119
  %cusan_bound1065 = add i64 %cusan_rawPtrInt1046, 4, !dbg !119
  %cusan_sizeBound1066 = add i64 %cusan_alignedPtrInt1062, %cusan_exactSize1064, !dbg !119
  %cusan_isInvalid1067 = icmp ugt i64 %cusan_bound1065, %cusan_sizeBound1066, !dbg !119
  %cusan_accessOff1068 = sub i64 %cusan_rawPtrInt1046, %cusan_alignedPtrInt1062, !dbg !119
  %cusan_isInvalidLeft1069 = icmp slt i64 %cusan_accessOff1068, 8, !dbg !119
  %cusan_isInvalid1070 = or i1 %cusan_isInvalid1067, %cusan_isInvalidLeft1069, !dbg !119
  %cusan_isInvalidFinal1071 = or i1 %cusan_isInvalid1070, %cusan_isInvalidPtr1045, !dbg !119
  %cusan_isInvalidOrEpoch1072 = or i1 %cusan_isInvalidFinal1071, %cusan_isEpochInvalidOrPtr1056, !dbg !119
  br i1 %cusan_isInvalidOrEpoch1072, label %cusan_warn1073, label %mem.cont1074, !dbg !119, !prof !15

mem.cont1074:                                     ; preds = %cusan_warn1073, %mem.cont1043
  %125 = load i32, ptr %cusan_rawPtr1047, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %126 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 13, i64 %32, !dbg !120
  %cusan_lowerV1075 = ptrtoint ptr %126 to i64, !dbg !121
  %127 = add i64 %cusan_lowerV1075, 4, !dbg !121
  %cusan_isInvalidRight1076 = icmp ugt i64 %127, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff1077 = sub i64 %cusan_lowerV1075, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft1078 = icmp slt i64 %cusan_accessOff1077, 0, !dbg !121
  %cusan_isInvalid1079 = or i1 %cusan_isInvalidRight1076, %cusan_isInvalidLeft1078, !dbg !121
  br i1 %cusan_isInvalid1079, label %cusan_warn1080, label %mem.cont1081, !dbg !121, !prof !15

mem.cont1081:                                     ; preds = %cusan_warn1080, %mem.cont1074
  store i32 %125, ptr %126, align 4, !dbg !121, !tbaa !36
  %128 = mul nsw i32 %2, 14, !dbg !123
  %129 = add nsw i32 %31, %128, !dbg !122
  %130 = sext i32 %129 to i64, !dbg !119
  %131 = getelementptr inbounds i32, ptr %0, i64 %130, !dbg !119
  %cusan_origPtrInt214 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt215 = ptrtoint ptr %131 to i64, !dbg !119
  %cusan_isLocalShifted216 = lshr i64 %cusan_origPtrInt214, 48, !dbg !119
  %cusan_isLocal217 = and i64 %cusan_isLocalShifted216, 1, !dbg !119
  %cusan_dynOff218 = mul i64 %cusan_isLocal217, 8, !dbg !119
  %cusan_dynOff219 = add i64 %cusan_dynOff218, 41, !dbg !119
  %cusan_tagPart220 = lshr i64 %cusan_origPtrInt214, %cusan_dynOff219, !dbg !119
  %cusan_tag221 = and i64 %cusan_tagPart220, 63, !dbg !119
  %cusan_shiftBaseSize222 = add i64 %cusan_tag221, 3, !dbg !119
  %cusan_leastBits223 = xor i64 %cusan_origPtrInt214, %cusan_gepPtrInt215, !dbg !119
  %cusan_isInvalid224 = lshr i64 %cusan_leastBits223, %cusan_shiftBaseSize222, !dbg !119
  %cusan_isInvalidCmp225 = icmp ugt i64 %cusan_isInvalid224, 0, !dbg !119
  %cusan_isInvalidZExt226 = zext i1 %cusan_isInvalidCmp225 to i64, !dbg !119
  %cusan_isInvalidShifted227 = shl i64 %cusan_isInvalidZExt226, 63, !dbg !119
  %cusan_newGEPInt228 = or i64 %cusan_gepPtrInt215, %cusan_isInvalidShifted227, !dbg !119
  %cusan_newGEP229 = inttoptr i64 %cusan_newGEPInt228 to ptr, !dbg !119
  %cusan_ptrInt1082 = ptrtoint ptr %cusan_newGEP229 to i64, !dbg !119
  %cusan_isInvalidPtr1083 = icmp uge i64 %cusan_ptrInt1082, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt1084 = and i64 %cusan_ptrInt1082, -1152640029630136321, !dbg !119
  %cusan_rawPtr1085 = inttoptr i64 %cusan_rawPtrInt1084 to ptr, !dbg !119
  %cusan_isLocalShifted1086 = lshr i64 %cusan_ptrInt1082, 48, !dbg !119
  %cusan_isLocal1087 = and i64 %cusan_isLocalShifted1086, 1, !dbg !119
  %cusan_dynOff1088 = mul i64 %cusan_isLocal1087, 8, !dbg !119
  %cusan_dynOff1089 = add i64 %cusan_dynOff1088, 41, !dbg !119
  %cusan_ptrEpoch1090 = lshr i64 %cusan_ptrInt1082, 54, !dbg !119
  %cusan_ptrEpochCast1091 = trunc i64 %cusan_ptrEpoch1090 to i8, !dbg !119
  %cusan_isEpochInvalid1092 = icmp ugt i8 %cusan_ptrEpochCast1091, %cusan_epochRem, !dbg !119
  %cusan_isLocali11093 = trunc i64 %cusan_isLocal1087 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr1094 = and i1 %cusan_isEpochInvalid1092, %cusan_isLocali11093, !dbg !119
  %cusan_tagPart1095 = lshr i64 %cusan_ptrInt1082, %cusan_dynOff1089, !dbg !119
  %cusan_tag1096 = and i64 %cusan_tagPart1095, 63, !dbg !119
  %cusan_alignMask1097 = shl i64 8, %cusan_tag1096, !dbg !119
  %cusan_alignMask1098 = sub i64 %cusan_alignMask1097, 1, !dbg !119
  %cusan_alignMask1099 = xor i64 %cusan_alignMask1098, -1, !dbg !119
  %cusan_alignedPtrInt1100 = and i64 %cusan_rawPtrInt1084, %cusan_alignMask1099, !dbg !119
  %cusan_alignedPtr1101 = inttoptr i64 %cusan_alignedPtrInt1100 to ptr, !dbg !119
  %cusan_exactSize1102 = load i64, ptr %cusan_alignedPtr1101, align 8, !dbg !119
  %cusan_bound1103 = add i64 %cusan_rawPtrInt1084, 4, !dbg !119
  %cusan_sizeBound1104 = add i64 %cusan_alignedPtrInt1100, %cusan_exactSize1102, !dbg !119
  %cusan_isInvalid1105 = icmp ugt i64 %cusan_bound1103, %cusan_sizeBound1104, !dbg !119
  %cusan_accessOff1106 = sub i64 %cusan_rawPtrInt1084, %cusan_alignedPtrInt1100, !dbg !119
  %cusan_isInvalidLeft1107 = icmp slt i64 %cusan_accessOff1106, 8, !dbg !119
  %cusan_isInvalid1108 = or i1 %cusan_isInvalid1105, %cusan_isInvalidLeft1107, !dbg !119
  %cusan_isInvalidFinal1109 = or i1 %cusan_isInvalid1108, %cusan_isInvalidPtr1083, !dbg !119
  %cusan_isInvalidOrEpoch1110 = or i1 %cusan_isInvalidFinal1109, %cusan_isEpochInvalidOrPtr1094, !dbg !119
  br i1 %cusan_isInvalidOrEpoch1110, label %cusan_warn1111, label %mem.cont1112, !dbg !119, !prof !15

mem.cont1112:                                     ; preds = %cusan_warn1111, %mem.cont1081
  %132 = load i32, ptr %cusan_rawPtr1085, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %133 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 14, i64 %32, !dbg !120
  %cusan_lowerV1113 = ptrtoint ptr %133 to i64, !dbg !121
  %134 = add i64 %cusan_lowerV1113, 4, !dbg !121
  %cusan_isInvalidRight1114 = icmp ugt i64 %134, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff1115 = sub i64 %cusan_lowerV1113, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft1116 = icmp slt i64 %cusan_accessOff1115, 0, !dbg !121
  %cusan_isInvalid1117 = or i1 %cusan_isInvalidRight1114, %cusan_isInvalidLeft1116, !dbg !121
  br i1 %cusan_isInvalid1117, label %cusan_warn1118, label %mem.cont1119, !dbg !121, !prof !15

mem.cont1119:                                     ; preds = %cusan_warn1118, %mem.cont1112
  store i32 %132, ptr %133, align 4, !dbg !121, !tbaa !36
  %135 = mul nsw i32 %2, 15, !dbg !123
  %136 = add nsw i32 %31, %135, !dbg !122
  %137 = sext i32 %136 to i64, !dbg !119
  %138 = getelementptr inbounds i32, ptr %0, i64 %137, !dbg !119
  %cusan_origPtrInt230 = ptrtoint ptr %0 to i64, !dbg !119
  %cusan_gepPtrInt231 = ptrtoint ptr %138 to i64, !dbg !119
  %cusan_isLocalShifted232 = lshr i64 %cusan_origPtrInt230, 48, !dbg !119
  %cusan_isLocal233 = and i64 %cusan_isLocalShifted232, 1, !dbg !119
  %cusan_dynOff234 = mul i64 %cusan_isLocal233, 8, !dbg !119
  %cusan_dynOff235 = add i64 %cusan_dynOff234, 41, !dbg !119
  %cusan_tagPart236 = lshr i64 %cusan_origPtrInt230, %cusan_dynOff235, !dbg !119
  %cusan_tag237 = and i64 %cusan_tagPart236, 63, !dbg !119
  %cusan_shiftBaseSize238 = add i64 %cusan_tag237, 3, !dbg !119
  %cusan_leastBits239 = xor i64 %cusan_origPtrInt230, %cusan_gepPtrInt231, !dbg !119
  %cusan_isInvalid240 = lshr i64 %cusan_leastBits239, %cusan_shiftBaseSize238, !dbg !119
  %cusan_isInvalidCmp241 = icmp ugt i64 %cusan_isInvalid240, 0, !dbg !119
  %cusan_isInvalidZExt242 = zext i1 %cusan_isInvalidCmp241 to i64, !dbg !119
  %cusan_isInvalidShifted243 = shl i64 %cusan_isInvalidZExt242, 63, !dbg !119
  %cusan_newGEPInt244 = or i64 %cusan_gepPtrInt231, %cusan_isInvalidShifted243, !dbg !119
  %cusan_newGEP245 = inttoptr i64 %cusan_newGEPInt244 to ptr, !dbg !119
  %cusan_ptrInt1120 = ptrtoint ptr %cusan_newGEP245 to i64, !dbg !119
  %cusan_isInvalidPtr1121 = icmp uge i64 %cusan_ptrInt1120, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt1122 = and i64 %cusan_ptrInt1120, -1152640029630136321, !dbg !119
  %cusan_rawPtr1123 = inttoptr i64 %cusan_rawPtrInt1122 to ptr, !dbg !119
  %cusan_isLocalShifted1124 = lshr i64 %cusan_ptrInt1120, 48, !dbg !119
  %cusan_isLocal1125 = and i64 %cusan_isLocalShifted1124, 1, !dbg !119
  %cusan_dynOff1126 = mul i64 %cusan_isLocal1125, 8, !dbg !119
  %cusan_dynOff1127 = add i64 %cusan_dynOff1126, 41, !dbg !119
  %cusan_ptrEpoch1128 = lshr i64 %cusan_ptrInt1120, 54, !dbg !119
  %cusan_ptrEpochCast1129 = trunc i64 %cusan_ptrEpoch1128 to i8, !dbg !119
  %cusan_isEpochInvalid1130 = icmp ugt i8 %cusan_ptrEpochCast1129, %cusan_epochRem, !dbg !119
  %cusan_isLocali11131 = trunc i64 %cusan_isLocal1125 to i1, !dbg !119
  %cusan_isEpochInvalidOrPtr1132 = and i1 %cusan_isEpochInvalid1130, %cusan_isLocali11131, !dbg !119
  %cusan_tagPart1133 = lshr i64 %cusan_ptrInt1120, %cusan_dynOff1127, !dbg !119
  %cusan_tag1134 = and i64 %cusan_tagPart1133, 63, !dbg !119
  %cusan_alignMask1135 = shl i64 8, %cusan_tag1134, !dbg !119
  %cusan_alignMask1136 = sub i64 %cusan_alignMask1135, 1, !dbg !119
  %cusan_alignMask1137 = xor i64 %cusan_alignMask1136, -1, !dbg !119
  %cusan_alignedPtrInt1138 = and i64 %cusan_rawPtrInt1122, %cusan_alignMask1137, !dbg !119
  %cusan_alignedPtr1139 = inttoptr i64 %cusan_alignedPtrInt1138 to ptr, !dbg !119
  %cusan_exactSize1140 = load i64, ptr %cusan_alignedPtr1139, align 8, !dbg !119
  %cusan_bound1141 = add i64 %cusan_rawPtrInt1122, 4, !dbg !119
  %cusan_sizeBound1142 = add i64 %cusan_alignedPtrInt1138, %cusan_exactSize1140, !dbg !119
  %cusan_isInvalid1143 = icmp ugt i64 %cusan_bound1141, %cusan_sizeBound1142, !dbg !119
  %cusan_accessOff1144 = sub i64 %cusan_rawPtrInt1122, %cusan_alignedPtrInt1138, !dbg !119
  %cusan_isInvalidLeft1145 = icmp slt i64 %cusan_accessOff1144, 8, !dbg !119
  %cusan_isInvalid1146 = or i1 %cusan_isInvalid1143, %cusan_isInvalidLeft1145, !dbg !119
  %cusan_isInvalidFinal1147 = or i1 %cusan_isInvalid1146, %cusan_isInvalidPtr1121, !dbg !119
  %cusan_isInvalidOrEpoch1148 = or i1 %cusan_isInvalidFinal1147, %cusan_isEpochInvalidOrPtr1132, !dbg !119
  br i1 %cusan_isInvalidOrEpoch1148, label %cusan_warn1149, label %mem.cont1150, !dbg !119, !prof !15

mem.cont1150:                                     ; preds = %cusan_warn1149, %mem.cont1119
  %139 = load i32, ptr %cusan_rawPtr1123, align 4, !dbg !119, !tbaa !36, !cusan_instrumented !14
  %140 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 15, i64 %32, !dbg !120
  %cusan_lowerV1151 = ptrtoint ptr %140 to i64, !dbg !121
  %141 = add i64 %cusan_lowerV1151, 4, !dbg !121
  %cusan_isInvalidRight1152 = icmp ugt i64 %141, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !121
  %cusan_accessOff1153 = sub i64 %cusan_lowerV1151, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !121
  %cusan_isInvalidLeft1154 = icmp slt i64 %cusan_accessOff1153, 0, !dbg !121
  %cusan_isInvalid1155 = or i1 %cusan_isInvalidRight1152, %cusan_isInvalidLeft1154, !dbg !121
  br i1 %cusan_isInvalid1155, label %cusan_warn1156, label %mem.cont1157, !dbg !121, !prof !15

mem.cont1157:                                     ; preds = %cusan_warn1156, %mem.cont1150
  store i32 %139, ptr %140, align 4, !dbg !121, !tbaa !36
  tail call void @llvm.nvvm.barrier0(), !dbg !124
  %142 = icmp eq i32 %20, 0, !dbg !125
  br i1 %142, label %143, label %147, !dbg !125

143:                                              ; preds = %mem.cont1157
  %144 = sext i32 %28 to i64
  %145 = getelementptr inbounds i32, ptr %1, i64 %144
  %cusan_origPtrInt246 = ptrtoint ptr %1 to i64, !dbg !126
  %cusan_gepPtrInt247 = ptrtoint ptr %145 to i64, !dbg !126
  %cusan_isLocalShifted248 = lshr i64 %cusan_origPtrInt246, 48, !dbg !126
  %cusan_isLocal249 = and i64 %cusan_isLocalShifted248, 1, !dbg !126
  %cusan_dynOff250 = mul i64 %cusan_isLocal249, 8, !dbg !126
  %cusan_dynOff251 = add i64 %cusan_dynOff250, 41, !dbg !126
  %cusan_tagPart252 = lshr i64 %cusan_origPtrInt246, %cusan_dynOff251, !dbg !126
  %cusan_tag253 = and i64 %cusan_tagPart252, 63, !dbg !126
  %cusan_shiftBaseSize254 = add i64 %cusan_tag253, 3, !dbg !126
  %cusan_leastBits255 = xor i64 %cusan_origPtrInt246, %cusan_gepPtrInt247, !dbg !126
  %cusan_isInvalid256 = lshr i64 %cusan_leastBits255, %cusan_shiftBaseSize254, !dbg !126
  %cusan_isInvalidCmp257 = icmp ugt i64 %cusan_isInvalid256, 0, !dbg !126
  %cusan_isInvalidZExt258 = zext i1 %cusan_isInvalidCmp257 to i64, !dbg !126
  %cusan_isInvalidShifted259 = shl i64 %cusan_isInvalidZExt258, 63, !dbg !126
  %cusan_newGEPInt260 = or i64 %cusan_gepPtrInt247, %cusan_isInvalidShifted259, !dbg !126
  %cusan_newGEP261 = inttoptr i64 %cusan_newGEPInt260 to ptr, !dbg !126
  %cusan_ptrInt1158 = ptrtoint ptr %cusan_newGEP261 to i64, !dbg !126
  %cusan_isInvalidPtr1159 = icmp uge i64 %cusan_ptrInt1158, -9223372036854775808, !dbg !126
  %cusan_rawPtrInt1160 = and i64 %cusan_ptrInt1158, -1152640029630136321, !dbg !126
  %cusan_rawPtr1161 = inttoptr i64 %cusan_rawPtrInt1160 to ptr, !dbg !126
  %cusan_isLocalShifted1162 = lshr i64 %cusan_ptrInt1158, 48, !dbg !126
  %cusan_isLocal1163 = and i64 %cusan_isLocalShifted1162, 1, !dbg !126
  %cusan_dynOff1164 = mul i64 %cusan_isLocal1163, 8, !dbg !126
  %cusan_dynOff1165 = add i64 %cusan_dynOff1164, 41, !dbg !126
  %cusan_ptrEpoch1166 = lshr i64 %cusan_ptrInt1158, 54, !dbg !126
  %cusan_ptrEpochCast1167 = trunc i64 %cusan_ptrEpoch1166 to i8, !dbg !126
  %cusan_isEpochInvalid1168 = icmp ugt i8 %cusan_ptrEpochCast1167, %cusan_epochRem, !dbg !126
  %cusan_isLocali11169 = trunc i64 %cusan_isLocal1163 to i1, !dbg !126
  %cusan_isEpochInvalidOrPtr1170 = and i1 %cusan_isEpochInvalid1168, %cusan_isLocali11169, !dbg !126
  %cusan_tagPart1171 = lshr i64 %cusan_ptrInt1158, %cusan_dynOff1165, !dbg !126
  %cusan_tag1172 = and i64 %cusan_tagPart1171, 63, !dbg !126
  %cusan_alignMask1173 = shl i64 8, %cusan_tag1172, !dbg !126
  %cusan_alignMask1174 = sub i64 %cusan_alignMask1173, 1, !dbg !126
  %cusan_alignMask1175 = xor i64 %cusan_alignMask1174, -1, !dbg !126
  %cusan_alignedPtrInt1176 = and i64 %cusan_rawPtrInt1160, %cusan_alignMask1175, !dbg !126
  %cusan_alignedPtr1177 = inttoptr i64 %cusan_alignedPtrInt1176 to ptr, !dbg !126
  %cusan_exactSize1178 = load i64, ptr %cusan_alignedPtr1177, align 8, !dbg !126
  %cusan_bound1179 = add i64 %cusan_rawPtrInt1160, 4, !dbg !126
  %cusan_sizeBound1180 = add i64 %cusan_alignedPtrInt1176, %cusan_exactSize1178, !dbg !126
  %cusan_isInvalid1181 = icmp ugt i64 %cusan_bound1179, %cusan_sizeBound1180, !dbg !126
  %cusan_accessOff1182 = sub i64 %cusan_rawPtrInt1160, %cusan_alignedPtrInt1176, !dbg !126
  %cusan_isInvalidLeft1183 = icmp slt i64 %cusan_accessOff1182, 8, !dbg !126
  %cusan_isInvalid1184 = or i1 %cusan_isInvalid1181, %cusan_isInvalidLeft1183, !dbg !126
  %cusan_isInvalidFinal1185 = or i1 %cusan_isInvalid1184, %cusan_isInvalidPtr1159, !dbg !126
  %cusan_isInvalidOrEpoch1186 = or i1 %cusan_isInvalidFinal1185, %cusan_isEpochInvalidOrPtr1170, !dbg !126
  br i1 %cusan_isInvalidOrEpoch1186, label %cusan_warn1187, label %mem.cont1188, !dbg !126, !prof !15

mem.cont1188:                                     ; preds = %cusan_warn1187, %143
  %146 = load i32, ptr %cusan_rawPtr1161, align 4, !dbg !126, !tbaa !36, !cusan_instrumented !14
  %cusan_isInvalidRight1189 = icmp ugt i64 add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !127
  %cusan_isInvalidLeft1190 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64)), 0, !dbg !127
  %cusan_isInvalid1191 = or i1 %cusan_isInvalidRight1189, %cusan_isInvalidLeft1190, !dbg !127
  br i1 %cusan_isInvalid1191, label %cusan_warn1192, label %mem.cont1193, !dbg !127, !prof !15

mem.cont1193:                                     ; preds = %cusan_warn1192, %mem.cont1188
  store i32 %146, ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), align 4, !dbg !127, !tbaa !36
  br label %147, !dbg !128

147:                                              ; preds = %mem.cont1193, %mem.cont1157
  %148 = add nuw nsw i32 %20, 1, !dbg !129
  %149 = mul i32 %2, %148, !dbg !129
  %150 = add i32 %28, %149, !dbg !130
  %151 = sext i32 %150 to i64, !dbg !131
  %152 = getelementptr inbounds i32, ptr %1, i64 %151, !dbg !131
  %cusan_origPtrInt262 = ptrtoint ptr %1 to i64, !dbg !131
  %cusan_gepPtrInt263 = ptrtoint ptr %152 to i64, !dbg !131
  %cusan_isLocalShifted264 = lshr i64 %cusan_origPtrInt262, 48, !dbg !131
  %cusan_isLocal265 = and i64 %cusan_isLocalShifted264, 1, !dbg !131
  %cusan_dynOff266 = mul i64 %cusan_isLocal265, 8, !dbg !131
  %cusan_dynOff267 = add i64 %cusan_dynOff266, 41, !dbg !131
  %cusan_tagPart268 = lshr i64 %cusan_origPtrInt262, %cusan_dynOff267, !dbg !131
  %cusan_tag269 = and i64 %cusan_tagPart268, 63, !dbg !131
  %cusan_shiftBaseSize270 = add i64 %cusan_tag269, 3, !dbg !131
  %cusan_leastBits271 = xor i64 %cusan_origPtrInt262, %cusan_gepPtrInt263, !dbg !131
  %cusan_isInvalid272 = lshr i64 %cusan_leastBits271, %cusan_shiftBaseSize270, !dbg !131
  %cusan_isInvalidCmp273 = icmp ugt i64 %cusan_isInvalid272, 0, !dbg !131
  %cusan_isInvalidZExt274 = zext i1 %cusan_isInvalidCmp273 to i64, !dbg !131
  %cusan_isInvalidShifted275 = shl i64 %cusan_isInvalidZExt274, 63, !dbg !131
  %cusan_newGEPInt276 = or i64 %cusan_gepPtrInt263, %cusan_isInvalidShifted275, !dbg !131
  %cusan_newGEP277 = inttoptr i64 %cusan_newGEPInt276 to ptr, !dbg !131
  %cusan_ptrInt1194 = ptrtoint ptr %cusan_newGEP277 to i64, !dbg !131
  %cusan_isInvalidPtr1195 = icmp uge i64 %cusan_ptrInt1194, -9223372036854775808, !dbg !131
  %cusan_rawPtrInt1196 = and i64 %cusan_ptrInt1194, -1152640029630136321, !dbg !131
  %cusan_rawPtr1197 = inttoptr i64 %cusan_rawPtrInt1196 to ptr, !dbg !131
  %cusan_isLocalShifted1198 = lshr i64 %cusan_ptrInt1194, 48, !dbg !131
  %cusan_isLocal1199 = and i64 %cusan_isLocalShifted1198, 1, !dbg !131
  %cusan_dynOff1200 = mul i64 %cusan_isLocal1199, 8, !dbg !131
  %cusan_dynOff1201 = add i64 %cusan_dynOff1200, 41, !dbg !131
  %cusan_ptrEpoch1202 = lshr i64 %cusan_ptrInt1194, 54, !dbg !131
  %cusan_ptrEpochCast1203 = trunc i64 %cusan_ptrEpoch1202 to i8, !dbg !131
  %cusan_isEpochInvalid1204 = icmp ugt i8 %cusan_ptrEpochCast1203, %cusan_epochRem, !dbg !131
  %cusan_isLocali11205 = trunc i64 %cusan_isLocal1199 to i1, !dbg !131
  %cusan_isEpochInvalidOrPtr1206 = and i1 %cusan_isEpochInvalid1204, %cusan_isLocali11205, !dbg !131
  %cusan_tagPart1207 = lshr i64 %cusan_ptrInt1194, %cusan_dynOff1201, !dbg !131
  %cusan_tag1208 = and i64 %cusan_tagPart1207, 63, !dbg !131
  %cusan_alignMask1209 = shl i64 8, %cusan_tag1208, !dbg !131
  %cusan_alignMask1210 = sub i64 %cusan_alignMask1209, 1, !dbg !131
  %cusan_alignMask1211 = xor i64 %cusan_alignMask1210, -1, !dbg !131
  %cusan_alignedPtrInt1212 = and i64 %cusan_rawPtrInt1196, %cusan_alignMask1211, !dbg !131
  %cusan_alignedPtr1213 = inttoptr i64 %cusan_alignedPtrInt1212 to ptr, !dbg !131
  %cusan_exactSize1214 = load i64, ptr %cusan_alignedPtr1213, align 8, !dbg !131
  %cusan_bound1215 = add i64 %cusan_rawPtrInt1196, 4, !dbg !131
  %cusan_sizeBound1216 = add i64 %cusan_alignedPtrInt1212, %cusan_exactSize1214, !dbg !131
  %cusan_isInvalid1217 = icmp ugt i64 %cusan_bound1215, %cusan_sizeBound1216, !dbg !131
  %cusan_accessOff1218 = sub i64 %cusan_rawPtrInt1196, %cusan_alignedPtrInt1212, !dbg !131
  %cusan_isInvalidLeft1219 = icmp slt i64 %cusan_accessOff1218, 8, !dbg !131
  %cusan_isInvalid1220 = or i1 %cusan_isInvalid1217, %cusan_isInvalidLeft1219, !dbg !131
  %cusan_isInvalidFinal1221 = or i1 %cusan_isInvalid1220, %cusan_isInvalidPtr1195, !dbg !131
  %cusan_isInvalidOrEpoch1222 = or i1 %cusan_isInvalidFinal1221, %cusan_isEpochInvalidOrPtr1206, !dbg !131
  br i1 %cusan_isInvalidOrEpoch1222, label %cusan_warn1223, label %mem.cont1224, !dbg !131, !prof !15

mem.cont1224:                                     ; preds = %cusan_warn1223, %147
  %153 = load i32, ptr %cusan_rawPtr1197, align 4, !dbg !131, !tbaa !36, !cusan_instrumented !14
  %154 = zext nneg i32 %148 to i64, !dbg !132
  %155 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %154, !dbg !132
  %cusan_lowerV1225 = ptrtoint ptr %155 to i64, !dbg !133
  %156 = add i64 %cusan_lowerV1225, 4, !dbg !133
  %cusan_isInvalidRight1226 = icmp ugt i64 %156, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !133
  %cusan_accessOff1227 = sub i64 %cusan_lowerV1225, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !133
  %cusan_isInvalidLeft1228 = icmp slt i64 %cusan_accessOff1227, 0, !dbg !133
  %cusan_isInvalid1229 = or i1 %cusan_isInvalidRight1226, %cusan_isInvalidLeft1228, !dbg !133
  br i1 %cusan_isInvalid1229, label %cusan_warn1230, label %mem.cont1231, !dbg !133, !prof !15

mem.cont1231:                                     ; preds = %cusan_warn1230, %mem.cont1224
  store i32 %153, ptr %155, align 4, !dbg !133, !tbaa !36
  tail call void @llvm.nvvm.barrier0(), !dbg !134
  %157 = sext i32 %29 to i64, !dbg !135
  %158 = getelementptr i32, ptr %1, i64 %157, !dbg !135
  %cusan_origPtrInt278 = ptrtoint ptr %1 to i64, !dbg !135
  %cusan_gepPtrInt279 = ptrtoint ptr %158 to i64, !dbg !135
  %cusan_isLocalShifted280 = lshr i64 %cusan_origPtrInt278, 48, !dbg !135
  %cusan_isLocal281 = and i64 %cusan_isLocalShifted280, 1, !dbg !135
  %cusan_dynOff282 = mul i64 %cusan_isLocal281, 8, !dbg !135
  %cusan_dynOff283 = add i64 %cusan_dynOff282, 41, !dbg !135
  %cusan_tagPart284 = lshr i64 %cusan_origPtrInt278, %cusan_dynOff283, !dbg !135
  %cusan_tag285 = and i64 %cusan_tagPart284, 63, !dbg !135
  %cusan_shiftBaseSize286 = add i64 %cusan_tag285, 3, !dbg !135
  %cusan_leastBits287 = xor i64 %cusan_origPtrInt278, %cusan_gepPtrInt279, !dbg !135
  %cusan_isInvalid288 = lshr i64 %cusan_leastBits287, %cusan_shiftBaseSize286, !dbg !135
  %cusan_isInvalidCmp289 = icmp ugt i64 %cusan_isInvalid288, 0, !dbg !135
  %cusan_isInvalidZExt290 = zext i1 %cusan_isInvalidCmp289 to i64, !dbg !135
  %cusan_isInvalidShifted291 = shl i64 %cusan_isInvalidZExt290, 63, !dbg !135
  %cusan_newGEPInt292 = or i64 %cusan_gepPtrInt279, %cusan_isInvalidShifted291, !dbg !135
  %cusan_newGEP293 = inttoptr i64 %cusan_newGEPInt292 to ptr, !dbg !135
  %159 = getelementptr i8, ptr %cusan_newGEP293, i64 4, !dbg !135
  %cusan_origPtrInt294 = ptrtoint ptr %cusan_newGEP293 to i64, !dbg !135
  %cusan_gepPtrInt295 = ptrtoint ptr %159 to i64, !dbg !135
  %cusan_isLocalShifted296 = lshr i64 %cusan_origPtrInt294, 48, !dbg !135
  %cusan_isLocal297 = and i64 %cusan_isLocalShifted296, 1, !dbg !135
  %cusan_dynOff298 = mul i64 %cusan_isLocal297, 8, !dbg !135
  %cusan_dynOff299 = add i64 %cusan_dynOff298, 41, !dbg !135
  %cusan_tagPart300 = lshr i64 %cusan_origPtrInt294, %cusan_dynOff299, !dbg !135
  %cusan_tag301 = and i64 %cusan_tagPart300, 63, !dbg !135
  %cusan_shiftBaseSize302 = add i64 %cusan_tag301, 3, !dbg !135
  %cusan_leastBits303 = xor i64 %cusan_origPtrInt294, %cusan_gepPtrInt295, !dbg !135
  %cusan_isInvalid304 = lshr i64 %cusan_leastBits303, %cusan_shiftBaseSize302, !dbg !135
  %cusan_isInvalidCmp305 = icmp ugt i64 %cusan_isInvalid304, 0, !dbg !135
  %cusan_isInvalidZExt306 = zext i1 %cusan_isInvalidCmp305 to i64, !dbg !135
  %cusan_isInvalidShifted307 = shl i64 %cusan_isInvalidZExt306, 63, !dbg !135
  %cusan_newGEPInt308 = or i64 %cusan_gepPtrInt295, %cusan_isInvalidShifted307, !dbg !135
  %cusan_newGEP309 = inttoptr i64 %cusan_newGEPInt308 to ptr, !dbg !135
  %cusan_ptrInt1232 = ptrtoint ptr %cusan_newGEP309 to i64, !dbg !135
  %cusan_isInvalidPtr1233 = icmp uge i64 %cusan_ptrInt1232, -9223372036854775808, !dbg !135
  %cusan_rawPtrInt1234 = and i64 %cusan_ptrInt1232, -1152640029630136321, !dbg !135
  %cusan_rawPtr1235 = inttoptr i64 %cusan_rawPtrInt1234 to ptr, !dbg !135
  %cusan_isLocalShifted1236 = lshr i64 %cusan_ptrInt1232, 48, !dbg !135
  %cusan_isLocal1237 = and i64 %cusan_isLocalShifted1236, 1, !dbg !135
  %cusan_dynOff1238 = mul i64 %cusan_isLocal1237, 8, !dbg !135
  %cusan_dynOff1239 = add i64 %cusan_dynOff1238, 41, !dbg !135
  %cusan_ptrEpoch1240 = lshr i64 %cusan_ptrInt1232, 54, !dbg !135
  %cusan_ptrEpochCast1241 = trunc i64 %cusan_ptrEpoch1240 to i8, !dbg !135
  %cusan_isEpochInvalid1242 = icmp ugt i8 %cusan_ptrEpochCast1241, %cusan_epochRem, !dbg !135
  %cusan_isLocali11243 = trunc i64 %cusan_isLocal1237 to i1, !dbg !135
  %cusan_isEpochInvalidOrPtr1244 = and i1 %cusan_isEpochInvalid1242, %cusan_isLocali11243, !dbg !135
  %cusan_tagPart1245 = lshr i64 %cusan_ptrInt1232, %cusan_dynOff1239, !dbg !135
  %cusan_tag1246 = and i64 %cusan_tagPart1245, 63, !dbg !135
  %cusan_alignMask1247 = shl i64 8, %cusan_tag1246, !dbg !135
  %cusan_alignMask1248 = sub i64 %cusan_alignMask1247, 1, !dbg !135
  %cusan_alignMask1249 = xor i64 %cusan_alignMask1248, -1, !dbg !135
  %cusan_alignedPtrInt1250 = and i64 %cusan_rawPtrInt1234, %cusan_alignMask1249, !dbg !135
  %cusan_alignedPtr1251 = inttoptr i64 %cusan_alignedPtrInt1250 to ptr, !dbg !135
  %cusan_exactSize1252 = load i64, ptr %cusan_alignedPtr1251, align 8, !dbg !135
  %cusan_bound1253 = add i64 %cusan_rawPtrInt1234, 4, !dbg !135
  %cusan_sizeBound1254 = add i64 %cusan_alignedPtrInt1250, %cusan_exactSize1252, !dbg !135
  %cusan_isInvalid1255 = icmp ugt i64 %cusan_bound1253, %cusan_sizeBound1254, !dbg !135
  %cusan_accessOff1256 = sub i64 %cusan_rawPtrInt1234, %cusan_alignedPtrInt1250, !dbg !135
  %cusan_isInvalidLeft1257 = icmp slt i64 %cusan_accessOff1256, 8, !dbg !135
  %cusan_isInvalid1258 = or i1 %cusan_isInvalid1255, %cusan_isInvalidLeft1257, !dbg !135
  %cusan_isInvalidFinal1259 = or i1 %cusan_isInvalid1258, %cusan_isInvalidPtr1233, !dbg !135
  %cusan_isInvalidOrEpoch1260 = or i1 %cusan_isInvalidFinal1259, %cusan_isEpochInvalidOrPtr1244, !dbg !135
  br i1 %cusan_isInvalidOrEpoch1260, label %cusan_warn1261, label %mem.cont1262, !dbg !135, !prof !15

mem.cont1262:                                     ; preds = %cusan_warn1261, %mem.cont1231
  %160 = load i32, ptr %cusan_rawPtr1235, align 4, !dbg !135, !tbaa !36, !cusan_instrumented !14
  %161 = getelementptr inbounds nuw [17 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %154, !dbg !136
  %cusan_lowerV1263 = ptrtoint ptr %161 to i64, !dbg !137
  %162 = add i64 %cusan_lowerV1263, 4, !dbg !137
  %cusan_isInvalidRight1264 = icmp ugt i64 %162, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !137
  %cusan_accessOff1265 = sub i64 %cusan_lowerV1263, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !137
  %cusan_isInvalidLeft1266 = icmp slt i64 %cusan_accessOff1265, 0, !dbg !137
  %cusan_isInvalid1267 = or i1 %cusan_isInvalidRight1264, %cusan_isInvalidLeft1266, !dbg !137
  br i1 %cusan_isInvalid1267, label %cusan_warn1268, label %mem.cont1269, !dbg !137, !prof !15

mem.cont1269:                                     ; preds = %cusan_warn1268, %mem.cont1262
  store i32 %160, ptr %161, align 4, !dbg !137, !tbaa !36
  tail call void @llvm.nvvm.barrier0(), !dbg !138
  br label %170, !dbg !139

163:                                              ; preds = %197
  %164 = add nuw nsw i32 %20, 16
  %165 = sub nsw i32 16, %20
  %166 = sub nsw i32 15, %20
  %167 = sext i32 %166 to i64
  %168 = add nuw nsw i32 %20, 15, !dbg !140
  %169 = sext i32 %165 to i64
  br label %200, !dbg !140

170:                                              ; preds = %197, %mem.cont1269
  %171 = phi i32 [ 0, %mem.cont1269 ], [ %198, %197 ]
  %172 = icmp samesign ugt i32 %20, %171, !dbg !141
  br i1 %172, label %197, label %173, !dbg !141

173:                                              ; preds = %170
  %174 = sub nuw nsw i32 %171, %20, !dbg !142
  %175 = add nuw nsw i32 %174, 1, !dbg !143
  %176 = zext nneg i32 %174 to i64, !dbg !144
  %177 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %176, i64 %32, !dbg !144
  %cusan_lowerV1270 = ptrtoint ptr %177 to i64, !dbg !144
  %178 = add i64 %cusan_lowerV1270, 4, !dbg !144
  %cusan_isInvalidRight1271 = icmp ugt i64 %178, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !144
  %cusan_accessOff1272 = sub i64 %cusan_lowerV1270, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !144
  %cusan_isInvalidLeft1273 = icmp slt i64 %cusan_accessOff1272, 0, !dbg !144
  %cusan_isInvalid1274 = or i1 %cusan_isInvalidRight1271, %cusan_isInvalidLeft1273, !dbg !144
  br i1 %cusan_isInvalid1274, label %cusan_warn1275, label %mem.cont1276, !dbg !144, !prof !15

mem.cont1276:                                     ; preds = %cusan_warn1275, %173
  %179 = load i32, ptr %177, align 4, !dbg !144, !tbaa !36
  %180 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 %176, i64 %32, !dbg !145
  %cusan_lowerV1277 = ptrtoint ptr %180 to i64, !dbg !145
  %181 = add i64 %cusan_lowerV1277, 4, !dbg !145
  %cusan_isInvalidRight1278 = icmp ugt i64 %181, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !145
  %cusan_accessOff1279 = sub i64 %cusan_lowerV1277, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !145
  %cusan_isInvalidLeft1280 = icmp slt i64 %cusan_accessOff1279, 0, !dbg !145
  %cusan_isInvalid1281 = or i1 %cusan_isInvalidRight1278, %cusan_isInvalidLeft1280, !dbg !145
  br i1 %cusan_isInvalid1281, label %cusan_warn1282, label %mem.cont1283, !dbg !145, !prof !15

mem.cont1283:                                     ; preds = %cusan_warn1282, %mem.cont1276
  %182 = load i32, ptr %180, align 4, !dbg !145, !tbaa !36
  %183 = add nsw i32 %182, %179, !dbg !146
  %184 = zext nneg i32 %175 to i64, !dbg !147
  %185 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %184, i64 %32, !dbg !147
  %cusan_lowerV1284 = ptrtoint ptr %185 to i64, !dbg !147
  %186 = add i64 %cusan_lowerV1284, 4, !dbg !147
  %cusan_isInvalidRight1285 = icmp ugt i64 %186, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !147
  %cusan_accessOff1286 = sub i64 %cusan_lowerV1284, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !147
  %cusan_isInvalidLeft1287 = icmp slt i64 %cusan_accessOff1286, 0, !dbg !147
  %cusan_isInvalid1288 = or i1 %cusan_isInvalidRight1285, %cusan_isInvalidLeft1287, !dbg !147
  br i1 %cusan_isInvalid1288, label %cusan_warn1289, label %mem.cont1290, !dbg !147, !prof !15

mem.cont1290:                                     ; preds = %cusan_warn1289, %mem.cont1283
  %187 = load i32, ptr %185, align 4, !dbg !147, !tbaa !36
  %188 = sub nsw i32 %187, %3, !dbg !148
  %189 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %176, i64 %154, !dbg !149
  %cusan_lowerV1291 = ptrtoint ptr %189 to i64, !dbg !149
  %190 = add i64 %cusan_lowerV1291, 4, !dbg !149
  %cusan_isInvalidRight1292 = icmp ugt i64 %190, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !149
  %cusan_accessOff1293 = sub i64 %cusan_lowerV1291, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !149
  %cusan_isInvalidLeft1294 = icmp slt i64 %cusan_accessOff1293, 0, !dbg !149
  %cusan_isInvalid1295 = or i1 %cusan_isInvalidRight1292, %cusan_isInvalidLeft1294, !dbg !149
  br i1 %cusan_isInvalid1295, label %cusan_warn1296, label %mem.cont1297, !dbg !149, !prof !15

mem.cont1297:                                     ; preds = %cusan_warn1296, %mem.cont1290
  %191 = load i32, ptr %189, align 4, !dbg !149, !tbaa !36
  %192 = sub nsw i32 %191, %3, !dbg !150
  %193 = tail call i32 @llvm.smax.i32(i32 %183, i32 %188)
  %194 = tail call noundef i32 @llvm.smax.i32(i32 %193, i32 %192), !dbg !151
  %195 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %184, i64 %154, !dbg !153
  %cusan_lowerV1298 = ptrtoint ptr %195 to i64, !dbg !154
  %196 = add i64 %cusan_lowerV1298, 4, !dbg !154
  %cusan_isInvalidRight1299 = icmp ugt i64 %196, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !154
  %cusan_accessOff1300 = sub i64 %cusan_lowerV1298, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !154
  %cusan_isInvalidLeft1301 = icmp slt i64 %cusan_accessOff1300, 0, !dbg !154
  %cusan_isInvalid1302 = or i1 %cusan_isInvalidRight1299, %cusan_isInvalidLeft1301, !dbg !154
  br i1 %cusan_isInvalid1302, label %cusan_warn1303, label %mem.cont1304, !dbg !154, !prof !15

mem.cont1304:                                     ; preds = %cusan_warn1303, %mem.cont1297
  store i32 %194, ptr %195, align 4, !dbg !154, !tbaa !36
  br label %197, !dbg !155

197:                                              ; preds = %mem.cont1304, %170
  tail call void @llvm.nvvm.barrier0(), !dbg !156
  %198 = add nuw nsw i32 %171, 1, !dbg !157
  %199 = icmp eq i32 %198, 16, !dbg !158
  br i1 %199, label %163, label %170, !dbg !139, !llvm.loop !159

200:                                              ; preds = %227, %163
  %201 = phi i32 [ 14, %163 ], [ %228, %227 ]
  %202 = icmp samesign ugt i32 %20, %201, !dbg !161
  br i1 %202, label %227, label %203, !dbg !161

203:                                              ; preds = %200
  %204 = sub nuw nsw i32 %164, %201, !dbg !162
  %205 = sub nuw nsw i32 %168, %201
  %206 = zext nneg i32 %205 to i64, !dbg !163
  %207 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %167, i64 %206, !dbg !163
  %cusan_lowerV1305 = ptrtoint ptr %207 to i64, !dbg !163
  %208 = add i64 %cusan_lowerV1305, 4, !dbg !163
  %cusan_isInvalidRight1306 = icmp ugt i64 %208, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !163
  %cusan_accessOff1307 = sub i64 %cusan_lowerV1305, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !163
  %cusan_isInvalidLeft1308 = icmp slt i64 %cusan_accessOff1307, 0, !dbg !163
  %cusan_isInvalid1309 = or i1 %cusan_isInvalidRight1306, %cusan_isInvalidLeft1308, !dbg !163
  br i1 %cusan_isInvalid1309, label %cusan_warn1310, label %mem.cont1311, !dbg !163, !prof !15

mem.cont1311:                                     ; preds = %cusan_warn1310, %203
  %209 = load i32, ptr %207, align 4, !dbg !163, !tbaa !36
  %210 = getelementptr inbounds [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 %167, i64 %206, !dbg !164
  %cusan_lowerV1312 = ptrtoint ptr %210 to i64, !dbg !164
  %211 = add i64 %cusan_lowerV1312, 4, !dbg !164
  %cusan_isInvalidRight1313 = icmp ugt i64 %211, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), i64 1024), !dbg !164
  %cusan_accessOff1314 = sub i64 %cusan_lowerV1312, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr) to i64), !dbg !164
  %cusan_isInvalidLeft1315 = icmp slt i64 %cusan_accessOff1314, 0, !dbg !164
  %cusan_isInvalid1316 = or i1 %cusan_isInvalidRight1313, %cusan_isInvalidLeft1315, !dbg !164
  br i1 %cusan_isInvalid1316, label %cusan_warn1317, label %mem.cont1318, !dbg !164, !prof !15

mem.cont1318:                                     ; preds = %cusan_warn1317, %mem.cont1311
  %212 = load i32, ptr %210, align 4, !dbg !164, !tbaa !36
  %213 = add nsw i32 %212, %209, !dbg !165
  %214 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %169, i64 %206, !dbg !166
  %cusan_lowerV1319 = ptrtoint ptr %214 to i64, !dbg !166
  %215 = add i64 %cusan_lowerV1319, 4, !dbg !166
  %cusan_isInvalidRight1320 = icmp ugt i64 %215, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !166
  %cusan_accessOff1321 = sub i64 %cusan_lowerV1319, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !166
  %cusan_isInvalidLeft1322 = icmp slt i64 %cusan_accessOff1321, 0, !dbg !166
  %cusan_isInvalid1323 = or i1 %cusan_isInvalidRight1320, %cusan_isInvalidLeft1322, !dbg !166
  br i1 %cusan_isInvalid1323, label %cusan_warn1324, label %mem.cont1325, !dbg !166, !prof !15

mem.cont1325:                                     ; preds = %cusan_warn1324, %mem.cont1318
  %216 = load i32, ptr %214, align 4, !dbg !166, !tbaa !36
  %217 = sub nsw i32 %216, %3, !dbg !167
  %218 = zext nneg i32 %204 to i64, !dbg !168
  %219 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %167, i64 %218, !dbg !168
  %cusan_lowerV1326 = ptrtoint ptr %219 to i64, !dbg !168
  %220 = add i64 %cusan_lowerV1326, 4, !dbg !168
  %cusan_isInvalidRight1327 = icmp ugt i64 %220, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !168
  %cusan_accessOff1328 = sub i64 %cusan_lowerV1326, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !168
  %cusan_isInvalidLeft1329 = icmp slt i64 %cusan_accessOff1328, 0, !dbg !168
  %cusan_isInvalid1330 = or i1 %cusan_isInvalidRight1327, %cusan_isInvalidLeft1329, !dbg !168
  br i1 %cusan_isInvalid1330, label %cusan_warn1331, label %mem.cont1332, !dbg !168, !prof !15

mem.cont1332:                                     ; preds = %cusan_warn1331, %mem.cont1325
  %221 = load i32, ptr %219, align 4, !dbg !168, !tbaa !36
  %222 = sub nsw i32 %221, %3, !dbg !169
  %223 = tail call i32 @llvm.smax.i32(i32 %213, i32 %217)
  %224 = tail call noundef i32 @llvm.smax.i32(i32 %223, i32 %222), !dbg !170
  %225 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %169, i64 %218, !dbg !172
  %cusan_lowerV1333 = ptrtoint ptr %225 to i64, !dbg !173
  %226 = add i64 %cusan_lowerV1333, 4, !dbg !173
  %cusan_isInvalidRight1334 = icmp ugt i64 %226, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !173
  %cusan_accessOff1335 = sub i64 %cusan_lowerV1333, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !173
  %cusan_isInvalidLeft1336 = icmp slt i64 %cusan_accessOff1335, 0, !dbg !173
  %cusan_isInvalid1337 = or i1 %cusan_isInvalidRight1334, %cusan_isInvalidLeft1336, !dbg !173
  br i1 %cusan_isInvalid1337, label %cusan_warn1338, label %mem.cont1339, !dbg !173, !prof !15

mem.cont1339:                                     ; preds = %cusan_warn1338, %mem.cont1332
  store i32 %224, ptr %225, align 4, !dbg !173, !tbaa !36
  br label %227, !dbg !174

227:                                              ; preds = %mem.cont1339, %200
  tail call void @llvm.nvvm.barrier0(), !dbg !175
  %228 = add nsw i32 %201, -1, !dbg !176
  %229 = icmp eq i32 %201, 0, !dbg !177
  br i1 %229, label %230, label %200, !dbg !140, !llvm.loop !178

230:                                              ; preds = %227
  %231 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 1, i64 %154, !dbg !180
  %cusan_lowerV1340 = ptrtoint ptr %231 to i64, !dbg !180
  %232 = add i64 %cusan_lowerV1340, 4, !dbg !180
  %cusan_isInvalidRight1341 = icmp ugt i64 %232, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1342 = sub i64 %cusan_lowerV1340, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1343 = icmp slt i64 %cusan_accessOff1342, 0, !dbg !180
  %cusan_isInvalid1344 = or i1 %cusan_isInvalidRight1341, %cusan_isInvalidLeft1343, !dbg !180
  br i1 %cusan_isInvalid1344, label %cusan_warn1345, label %mem.cont1346, !dbg !180, !prof !15

mem.cont1346:                                     ; preds = %cusan_warn1345, %230
  %233 = load i32, ptr %231, align 4, !dbg !180, !tbaa !36
  %234 = getelementptr inbounds i32, ptr %1, i64 %33, !dbg !181
  %cusan_origPtrInt310 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt311 = ptrtoint ptr %234 to i64, !dbg !182
  %cusan_isLocalShifted312 = lshr i64 %cusan_origPtrInt310, 48, !dbg !182
  %cusan_isLocal313 = and i64 %cusan_isLocalShifted312, 1, !dbg !182
  %cusan_dynOff314 = mul i64 %cusan_isLocal313, 8, !dbg !182
  %cusan_dynOff315 = add i64 %cusan_dynOff314, 41, !dbg !182
  %cusan_tagPart316 = lshr i64 %cusan_origPtrInt310, %cusan_dynOff315, !dbg !182
  %cusan_tag317 = and i64 %cusan_tagPart316, 63, !dbg !182
  %cusan_shiftBaseSize318 = add i64 %cusan_tag317, 3, !dbg !182
  %cusan_leastBits319 = xor i64 %cusan_origPtrInt310, %cusan_gepPtrInt311, !dbg !182
  %cusan_isInvalid320 = lshr i64 %cusan_leastBits319, %cusan_shiftBaseSize318, !dbg !182
  %cusan_isInvalidCmp321 = icmp ugt i64 %cusan_isInvalid320, 0, !dbg !182
  %cusan_isInvalidZExt322 = zext i1 %cusan_isInvalidCmp321 to i64, !dbg !182
  %cusan_isInvalidShifted323 = shl i64 %cusan_isInvalidZExt322, 63, !dbg !182
  %cusan_newGEPInt324 = or i64 %cusan_gepPtrInt311, %cusan_isInvalidShifted323, !dbg !182
  %cusan_newGEP325 = inttoptr i64 %cusan_newGEPInt324 to ptr, !dbg !182
  %cusan_ptrInt1347 = ptrtoint ptr %cusan_newGEP325 to i64, !dbg !182
  %cusan_isInvalidPtr1348 = icmp uge i64 %cusan_ptrInt1347, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1349 = and i64 %cusan_ptrInt1347, -1152640029630136321, !dbg !182
  %cusan_rawPtr1350 = inttoptr i64 %cusan_rawPtrInt1349 to ptr, !dbg !182
  %cusan_isLocalShifted1351 = lshr i64 %cusan_ptrInt1347, 48, !dbg !182
  %cusan_isLocal1352 = and i64 %cusan_isLocalShifted1351, 1, !dbg !182
  %cusan_dynOff1353 = mul i64 %cusan_isLocal1352, 8, !dbg !182
  %cusan_dynOff1354 = add i64 %cusan_dynOff1353, 41, !dbg !182
  %cusan_ptrEpoch1355 = lshr i64 %cusan_ptrInt1347, 54, !dbg !182
  %cusan_ptrEpochCast1356 = trunc i64 %cusan_ptrEpoch1355 to i8, !dbg !182
  %cusan_isEpochInvalid1357 = icmp ugt i8 %cusan_ptrEpochCast1356, %cusan_epochRem, !dbg !182
  %cusan_isLocali11358 = trunc i64 %cusan_isLocal1352 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1359 = and i1 %cusan_isEpochInvalid1357, %cusan_isLocali11358, !dbg !182
  %cusan_tagPart1360 = lshr i64 %cusan_ptrInt1347, %cusan_dynOff1354, !dbg !182
  %cusan_tag1361 = and i64 %cusan_tagPart1360, 63, !dbg !182
  %cusan_alignMask1362 = shl i64 8, %cusan_tag1361, !dbg !182
  %cusan_alignMask1363 = sub i64 %cusan_alignMask1362, 1, !dbg !182
  %cusan_alignMask1364 = xor i64 %cusan_alignMask1363, -1, !dbg !182
  %cusan_alignedPtrInt1365 = and i64 %cusan_rawPtrInt1349, %cusan_alignMask1364, !dbg !182
  %cusan_alignedPtr1366 = inttoptr i64 %cusan_alignedPtrInt1365 to ptr, !dbg !182
  %cusan_exactSize1367 = load i64, ptr %cusan_alignedPtr1366, align 8, !dbg !182
  %cusan_bound1368 = add i64 %cusan_rawPtrInt1349, 4, !dbg !182
  %cusan_sizeBound1369 = add i64 %cusan_alignedPtrInt1365, %cusan_exactSize1367, !dbg !182
  %cusan_isInvalid1370 = icmp ugt i64 %cusan_bound1368, %cusan_sizeBound1369, !dbg !182
  %cusan_accessOff1371 = sub i64 %cusan_rawPtrInt1349, %cusan_alignedPtrInt1365, !dbg !182
  %cusan_isInvalidLeft1372 = icmp slt i64 %cusan_accessOff1371, 8, !dbg !182
  %cusan_isInvalid1373 = or i1 %cusan_isInvalid1370, %cusan_isInvalidLeft1372, !dbg !182
  %cusan_isInvalidFinal1374 = or i1 %cusan_isInvalid1373, %cusan_isInvalidPtr1348, !dbg !182
  %cusan_isInvalidOrEpoch1375 = or i1 %cusan_isInvalidFinal1374, %cusan_isEpochInvalidOrPtr1359, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1375, label %cusan_warn1376, label %mem.cont1377, !dbg !182, !prof !15

mem.cont1377:                                     ; preds = %cusan_warn1376, %mem.cont1346
  store i32 %233, ptr %cusan_rawPtr1350, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %235 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 2, i64 %154, !dbg !180
  %cusan_lowerV1378 = ptrtoint ptr %235 to i64, !dbg !180
  %236 = add i64 %cusan_lowerV1378, 4, !dbg !180
  %cusan_isInvalidRight1379 = icmp ugt i64 %236, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1380 = sub i64 %cusan_lowerV1378, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1381 = icmp slt i64 %cusan_accessOff1380, 0, !dbg !180
  %cusan_isInvalid1382 = or i1 %cusan_isInvalidRight1379, %cusan_isInvalidLeft1381, !dbg !180
  br i1 %cusan_isInvalid1382, label %cusan_warn1383, label %mem.cont1384, !dbg !180, !prof !15

mem.cont1384:                                     ; preds = %cusan_warn1383, %mem.cont1377
  %237 = load i32, ptr %235, align 4, !dbg !180, !tbaa !36
  %238 = getelementptr inbounds i32, ptr %1, i64 %39, !dbg !181
  %cusan_origPtrInt326 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt327 = ptrtoint ptr %238 to i64, !dbg !182
  %cusan_isLocalShifted328 = lshr i64 %cusan_origPtrInt326, 48, !dbg !182
  %cusan_isLocal329 = and i64 %cusan_isLocalShifted328, 1, !dbg !182
  %cusan_dynOff330 = mul i64 %cusan_isLocal329, 8, !dbg !182
  %cusan_dynOff331 = add i64 %cusan_dynOff330, 41, !dbg !182
  %cusan_tagPart332 = lshr i64 %cusan_origPtrInt326, %cusan_dynOff331, !dbg !182
  %cusan_tag333 = and i64 %cusan_tagPart332, 63, !dbg !182
  %cusan_shiftBaseSize334 = add i64 %cusan_tag333, 3, !dbg !182
  %cusan_leastBits335 = xor i64 %cusan_origPtrInt326, %cusan_gepPtrInt327, !dbg !182
  %cusan_isInvalid336 = lshr i64 %cusan_leastBits335, %cusan_shiftBaseSize334, !dbg !182
  %cusan_isInvalidCmp337 = icmp ugt i64 %cusan_isInvalid336, 0, !dbg !182
  %cusan_isInvalidZExt338 = zext i1 %cusan_isInvalidCmp337 to i64, !dbg !182
  %cusan_isInvalidShifted339 = shl i64 %cusan_isInvalidZExt338, 63, !dbg !182
  %cusan_newGEPInt340 = or i64 %cusan_gepPtrInt327, %cusan_isInvalidShifted339, !dbg !182
  %cusan_newGEP341 = inttoptr i64 %cusan_newGEPInt340 to ptr, !dbg !182
  %cusan_ptrInt1385 = ptrtoint ptr %cusan_newGEP341 to i64, !dbg !182
  %cusan_isInvalidPtr1386 = icmp uge i64 %cusan_ptrInt1385, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1387 = and i64 %cusan_ptrInt1385, -1152640029630136321, !dbg !182
  %cusan_rawPtr1388 = inttoptr i64 %cusan_rawPtrInt1387 to ptr, !dbg !182
  %cusan_isLocalShifted1389 = lshr i64 %cusan_ptrInt1385, 48, !dbg !182
  %cusan_isLocal1390 = and i64 %cusan_isLocalShifted1389, 1, !dbg !182
  %cusan_dynOff1391 = mul i64 %cusan_isLocal1390, 8, !dbg !182
  %cusan_dynOff1392 = add i64 %cusan_dynOff1391, 41, !dbg !182
  %cusan_ptrEpoch1393 = lshr i64 %cusan_ptrInt1385, 54, !dbg !182
  %cusan_ptrEpochCast1394 = trunc i64 %cusan_ptrEpoch1393 to i8, !dbg !182
  %cusan_isEpochInvalid1395 = icmp ugt i8 %cusan_ptrEpochCast1394, %cusan_epochRem, !dbg !182
  %cusan_isLocali11396 = trunc i64 %cusan_isLocal1390 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1397 = and i1 %cusan_isEpochInvalid1395, %cusan_isLocali11396, !dbg !182
  %cusan_tagPart1398 = lshr i64 %cusan_ptrInt1385, %cusan_dynOff1392, !dbg !182
  %cusan_tag1399 = and i64 %cusan_tagPart1398, 63, !dbg !182
  %cusan_alignMask1400 = shl i64 8, %cusan_tag1399, !dbg !182
  %cusan_alignMask1401 = sub i64 %cusan_alignMask1400, 1, !dbg !182
  %cusan_alignMask1402 = xor i64 %cusan_alignMask1401, -1, !dbg !182
  %cusan_alignedPtrInt1403 = and i64 %cusan_rawPtrInt1387, %cusan_alignMask1402, !dbg !182
  %cusan_alignedPtr1404 = inttoptr i64 %cusan_alignedPtrInt1403 to ptr, !dbg !182
  %cusan_exactSize1405 = load i64, ptr %cusan_alignedPtr1404, align 8, !dbg !182
  %cusan_bound1406 = add i64 %cusan_rawPtrInt1387, 4, !dbg !182
  %cusan_sizeBound1407 = add i64 %cusan_alignedPtrInt1403, %cusan_exactSize1405, !dbg !182
  %cusan_isInvalid1408 = icmp ugt i64 %cusan_bound1406, %cusan_sizeBound1407, !dbg !182
  %cusan_accessOff1409 = sub i64 %cusan_rawPtrInt1387, %cusan_alignedPtrInt1403, !dbg !182
  %cusan_isInvalidLeft1410 = icmp slt i64 %cusan_accessOff1409, 8, !dbg !182
  %cusan_isInvalid1411 = or i1 %cusan_isInvalid1408, %cusan_isInvalidLeft1410, !dbg !182
  %cusan_isInvalidFinal1412 = or i1 %cusan_isInvalid1411, %cusan_isInvalidPtr1386, !dbg !182
  %cusan_isInvalidOrEpoch1413 = or i1 %cusan_isInvalidFinal1412, %cusan_isEpochInvalidOrPtr1397, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1413, label %cusan_warn1414, label %mem.cont1415, !dbg !182, !prof !15

mem.cont1415:                                     ; preds = %cusan_warn1414, %mem.cont1384
  store i32 %237, ptr %cusan_rawPtr1388, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %239 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 3, i64 %154, !dbg !180
  %cusan_lowerV1416 = ptrtoint ptr %239 to i64, !dbg !180
  %240 = add i64 %cusan_lowerV1416, 4, !dbg !180
  %cusan_isInvalidRight1417 = icmp ugt i64 %240, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1418 = sub i64 %cusan_lowerV1416, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1419 = icmp slt i64 %cusan_accessOff1418, 0, !dbg !180
  %cusan_isInvalid1420 = or i1 %cusan_isInvalidRight1417, %cusan_isInvalidLeft1419, !dbg !180
  br i1 %cusan_isInvalid1420, label %cusan_warn1421, label %mem.cont1422, !dbg !180, !prof !15

mem.cont1422:                                     ; preds = %cusan_warn1421, %mem.cont1415
  %241 = load i32, ptr %239, align 4, !dbg !180, !tbaa !36
  %242 = getelementptr inbounds i32, ptr %1, i64 %46, !dbg !181
  %cusan_origPtrInt342 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt343 = ptrtoint ptr %242 to i64, !dbg !182
  %cusan_isLocalShifted344 = lshr i64 %cusan_origPtrInt342, 48, !dbg !182
  %cusan_isLocal345 = and i64 %cusan_isLocalShifted344, 1, !dbg !182
  %cusan_dynOff346 = mul i64 %cusan_isLocal345, 8, !dbg !182
  %cusan_dynOff347 = add i64 %cusan_dynOff346, 41, !dbg !182
  %cusan_tagPart348 = lshr i64 %cusan_origPtrInt342, %cusan_dynOff347, !dbg !182
  %cusan_tag349 = and i64 %cusan_tagPart348, 63, !dbg !182
  %cusan_shiftBaseSize350 = add i64 %cusan_tag349, 3, !dbg !182
  %cusan_leastBits351 = xor i64 %cusan_origPtrInt342, %cusan_gepPtrInt343, !dbg !182
  %cusan_isInvalid352 = lshr i64 %cusan_leastBits351, %cusan_shiftBaseSize350, !dbg !182
  %cusan_isInvalidCmp353 = icmp ugt i64 %cusan_isInvalid352, 0, !dbg !182
  %cusan_isInvalidZExt354 = zext i1 %cusan_isInvalidCmp353 to i64, !dbg !182
  %cusan_isInvalidShifted355 = shl i64 %cusan_isInvalidZExt354, 63, !dbg !182
  %cusan_newGEPInt356 = or i64 %cusan_gepPtrInt343, %cusan_isInvalidShifted355, !dbg !182
  %cusan_newGEP357 = inttoptr i64 %cusan_newGEPInt356 to ptr, !dbg !182
  %cusan_ptrInt1423 = ptrtoint ptr %cusan_newGEP357 to i64, !dbg !182
  %cusan_isInvalidPtr1424 = icmp uge i64 %cusan_ptrInt1423, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1425 = and i64 %cusan_ptrInt1423, -1152640029630136321, !dbg !182
  %cusan_rawPtr1426 = inttoptr i64 %cusan_rawPtrInt1425 to ptr, !dbg !182
  %cusan_isLocalShifted1427 = lshr i64 %cusan_ptrInt1423, 48, !dbg !182
  %cusan_isLocal1428 = and i64 %cusan_isLocalShifted1427, 1, !dbg !182
  %cusan_dynOff1429 = mul i64 %cusan_isLocal1428, 8, !dbg !182
  %cusan_dynOff1430 = add i64 %cusan_dynOff1429, 41, !dbg !182
  %cusan_ptrEpoch1431 = lshr i64 %cusan_ptrInt1423, 54, !dbg !182
  %cusan_ptrEpochCast1432 = trunc i64 %cusan_ptrEpoch1431 to i8, !dbg !182
  %cusan_isEpochInvalid1433 = icmp ugt i8 %cusan_ptrEpochCast1432, %cusan_epochRem, !dbg !182
  %cusan_isLocali11434 = trunc i64 %cusan_isLocal1428 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1435 = and i1 %cusan_isEpochInvalid1433, %cusan_isLocali11434, !dbg !182
  %cusan_tagPart1436 = lshr i64 %cusan_ptrInt1423, %cusan_dynOff1430, !dbg !182
  %cusan_tag1437 = and i64 %cusan_tagPart1436, 63, !dbg !182
  %cusan_alignMask1438 = shl i64 8, %cusan_tag1437, !dbg !182
  %cusan_alignMask1439 = sub i64 %cusan_alignMask1438, 1, !dbg !182
  %cusan_alignMask1440 = xor i64 %cusan_alignMask1439, -1, !dbg !182
  %cusan_alignedPtrInt1441 = and i64 %cusan_rawPtrInt1425, %cusan_alignMask1440, !dbg !182
  %cusan_alignedPtr1442 = inttoptr i64 %cusan_alignedPtrInt1441 to ptr, !dbg !182
  %cusan_exactSize1443 = load i64, ptr %cusan_alignedPtr1442, align 8, !dbg !182
  %cusan_bound1444 = add i64 %cusan_rawPtrInt1425, 4, !dbg !182
  %cusan_sizeBound1445 = add i64 %cusan_alignedPtrInt1441, %cusan_exactSize1443, !dbg !182
  %cusan_isInvalid1446 = icmp ugt i64 %cusan_bound1444, %cusan_sizeBound1445, !dbg !182
  %cusan_accessOff1447 = sub i64 %cusan_rawPtrInt1425, %cusan_alignedPtrInt1441, !dbg !182
  %cusan_isInvalidLeft1448 = icmp slt i64 %cusan_accessOff1447, 8, !dbg !182
  %cusan_isInvalid1449 = or i1 %cusan_isInvalid1446, %cusan_isInvalidLeft1448, !dbg !182
  %cusan_isInvalidFinal1450 = or i1 %cusan_isInvalid1449, %cusan_isInvalidPtr1424, !dbg !182
  %cusan_isInvalidOrEpoch1451 = or i1 %cusan_isInvalidFinal1450, %cusan_isEpochInvalidOrPtr1435, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1451, label %cusan_warn1452, label %mem.cont1453, !dbg !182, !prof !15

mem.cont1453:                                     ; preds = %cusan_warn1452, %mem.cont1422
  store i32 %241, ptr %cusan_rawPtr1426, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %243 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 4, i64 %154, !dbg !180
  %cusan_lowerV1454 = ptrtoint ptr %243 to i64, !dbg !180
  %244 = add i64 %cusan_lowerV1454, 4, !dbg !180
  %cusan_isInvalidRight1455 = icmp ugt i64 %244, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1456 = sub i64 %cusan_lowerV1454, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1457 = icmp slt i64 %cusan_accessOff1456, 0, !dbg !180
  %cusan_isInvalid1458 = or i1 %cusan_isInvalidRight1455, %cusan_isInvalidLeft1457, !dbg !180
  br i1 %cusan_isInvalid1458, label %cusan_warn1459, label %mem.cont1460, !dbg !180, !prof !15

mem.cont1460:                                     ; preds = %cusan_warn1459, %mem.cont1453
  %245 = load i32, ptr %243, align 4, !dbg !180, !tbaa !36
  %246 = getelementptr inbounds i32, ptr %1, i64 %53, !dbg !181
  %cusan_origPtrInt358 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt359 = ptrtoint ptr %246 to i64, !dbg !182
  %cusan_isLocalShifted360 = lshr i64 %cusan_origPtrInt358, 48, !dbg !182
  %cusan_isLocal361 = and i64 %cusan_isLocalShifted360, 1, !dbg !182
  %cusan_dynOff362 = mul i64 %cusan_isLocal361, 8, !dbg !182
  %cusan_dynOff363 = add i64 %cusan_dynOff362, 41, !dbg !182
  %cusan_tagPart364 = lshr i64 %cusan_origPtrInt358, %cusan_dynOff363, !dbg !182
  %cusan_tag365 = and i64 %cusan_tagPart364, 63, !dbg !182
  %cusan_shiftBaseSize366 = add i64 %cusan_tag365, 3, !dbg !182
  %cusan_leastBits367 = xor i64 %cusan_origPtrInt358, %cusan_gepPtrInt359, !dbg !182
  %cusan_isInvalid368 = lshr i64 %cusan_leastBits367, %cusan_shiftBaseSize366, !dbg !182
  %cusan_isInvalidCmp369 = icmp ugt i64 %cusan_isInvalid368, 0, !dbg !182
  %cusan_isInvalidZExt370 = zext i1 %cusan_isInvalidCmp369 to i64, !dbg !182
  %cusan_isInvalidShifted371 = shl i64 %cusan_isInvalidZExt370, 63, !dbg !182
  %cusan_newGEPInt372 = or i64 %cusan_gepPtrInt359, %cusan_isInvalidShifted371, !dbg !182
  %cusan_newGEP373 = inttoptr i64 %cusan_newGEPInt372 to ptr, !dbg !182
  %cusan_ptrInt1461 = ptrtoint ptr %cusan_newGEP373 to i64, !dbg !182
  %cusan_isInvalidPtr1462 = icmp uge i64 %cusan_ptrInt1461, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1463 = and i64 %cusan_ptrInt1461, -1152640029630136321, !dbg !182
  %cusan_rawPtr1464 = inttoptr i64 %cusan_rawPtrInt1463 to ptr, !dbg !182
  %cusan_isLocalShifted1465 = lshr i64 %cusan_ptrInt1461, 48, !dbg !182
  %cusan_isLocal1466 = and i64 %cusan_isLocalShifted1465, 1, !dbg !182
  %cusan_dynOff1467 = mul i64 %cusan_isLocal1466, 8, !dbg !182
  %cusan_dynOff1468 = add i64 %cusan_dynOff1467, 41, !dbg !182
  %cusan_ptrEpoch1469 = lshr i64 %cusan_ptrInt1461, 54, !dbg !182
  %cusan_ptrEpochCast1470 = trunc i64 %cusan_ptrEpoch1469 to i8, !dbg !182
  %cusan_isEpochInvalid1471 = icmp ugt i8 %cusan_ptrEpochCast1470, %cusan_epochRem, !dbg !182
  %cusan_isLocali11472 = trunc i64 %cusan_isLocal1466 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1473 = and i1 %cusan_isEpochInvalid1471, %cusan_isLocali11472, !dbg !182
  %cusan_tagPart1474 = lshr i64 %cusan_ptrInt1461, %cusan_dynOff1468, !dbg !182
  %cusan_tag1475 = and i64 %cusan_tagPart1474, 63, !dbg !182
  %cusan_alignMask1476 = shl i64 8, %cusan_tag1475, !dbg !182
  %cusan_alignMask1477 = sub i64 %cusan_alignMask1476, 1, !dbg !182
  %cusan_alignMask1478 = xor i64 %cusan_alignMask1477, -1, !dbg !182
  %cusan_alignedPtrInt1479 = and i64 %cusan_rawPtrInt1463, %cusan_alignMask1478, !dbg !182
  %cusan_alignedPtr1480 = inttoptr i64 %cusan_alignedPtrInt1479 to ptr, !dbg !182
  %cusan_exactSize1481 = load i64, ptr %cusan_alignedPtr1480, align 8, !dbg !182
  %cusan_bound1482 = add i64 %cusan_rawPtrInt1463, 4, !dbg !182
  %cusan_sizeBound1483 = add i64 %cusan_alignedPtrInt1479, %cusan_exactSize1481, !dbg !182
  %cusan_isInvalid1484 = icmp ugt i64 %cusan_bound1482, %cusan_sizeBound1483, !dbg !182
  %cusan_accessOff1485 = sub i64 %cusan_rawPtrInt1463, %cusan_alignedPtrInt1479, !dbg !182
  %cusan_isInvalidLeft1486 = icmp slt i64 %cusan_accessOff1485, 8, !dbg !182
  %cusan_isInvalid1487 = or i1 %cusan_isInvalid1484, %cusan_isInvalidLeft1486, !dbg !182
  %cusan_isInvalidFinal1488 = or i1 %cusan_isInvalid1487, %cusan_isInvalidPtr1462, !dbg !182
  %cusan_isInvalidOrEpoch1489 = or i1 %cusan_isInvalidFinal1488, %cusan_isEpochInvalidOrPtr1473, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1489, label %cusan_warn1490, label %mem.cont1491, !dbg !182, !prof !15

mem.cont1491:                                     ; preds = %cusan_warn1490, %mem.cont1460
  store i32 %245, ptr %cusan_rawPtr1464, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %247 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 5, i64 %154, !dbg !180
  %cusan_lowerV1492 = ptrtoint ptr %247 to i64, !dbg !180
  %248 = add i64 %cusan_lowerV1492, 4, !dbg !180
  %cusan_isInvalidRight1493 = icmp ugt i64 %248, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1494 = sub i64 %cusan_lowerV1492, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1495 = icmp slt i64 %cusan_accessOff1494, 0, !dbg !180
  %cusan_isInvalid1496 = or i1 %cusan_isInvalidRight1493, %cusan_isInvalidLeft1495, !dbg !180
  br i1 %cusan_isInvalid1496, label %cusan_warn1497, label %mem.cont1498, !dbg !180, !prof !15

mem.cont1498:                                     ; preds = %cusan_warn1497, %mem.cont1491
  %249 = load i32, ptr %247, align 4, !dbg !180, !tbaa !36
  %250 = getelementptr inbounds i32, ptr %1, i64 %60, !dbg !181
  %cusan_origPtrInt374 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt375 = ptrtoint ptr %250 to i64, !dbg !182
  %cusan_isLocalShifted376 = lshr i64 %cusan_origPtrInt374, 48, !dbg !182
  %cusan_isLocal377 = and i64 %cusan_isLocalShifted376, 1, !dbg !182
  %cusan_dynOff378 = mul i64 %cusan_isLocal377, 8, !dbg !182
  %cusan_dynOff379 = add i64 %cusan_dynOff378, 41, !dbg !182
  %cusan_tagPart380 = lshr i64 %cusan_origPtrInt374, %cusan_dynOff379, !dbg !182
  %cusan_tag381 = and i64 %cusan_tagPart380, 63, !dbg !182
  %cusan_shiftBaseSize382 = add i64 %cusan_tag381, 3, !dbg !182
  %cusan_leastBits383 = xor i64 %cusan_origPtrInt374, %cusan_gepPtrInt375, !dbg !182
  %cusan_isInvalid384 = lshr i64 %cusan_leastBits383, %cusan_shiftBaseSize382, !dbg !182
  %cusan_isInvalidCmp385 = icmp ugt i64 %cusan_isInvalid384, 0, !dbg !182
  %cusan_isInvalidZExt386 = zext i1 %cusan_isInvalidCmp385 to i64, !dbg !182
  %cusan_isInvalidShifted387 = shl i64 %cusan_isInvalidZExt386, 63, !dbg !182
  %cusan_newGEPInt388 = or i64 %cusan_gepPtrInt375, %cusan_isInvalidShifted387, !dbg !182
  %cusan_newGEP389 = inttoptr i64 %cusan_newGEPInt388 to ptr, !dbg !182
  %cusan_ptrInt1499 = ptrtoint ptr %cusan_newGEP389 to i64, !dbg !182
  %cusan_isInvalidPtr1500 = icmp uge i64 %cusan_ptrInt1499, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1501 = and i64 %cusan_ptrInt1499, -1152640029630136321, !dbg !182
  %cusan_rawPtr1502 = inttoptr i64 %cusan_rawPtrInt1501 to ptr, !dbg !182
  %cusan_isLocalShifted1503 = lshr i64 %cusan_ptrInt1499, 48, !dbg !182
  %cusan_isLocal1504 = and i64 %cusan_isLocalShifted1503, 1, !dbg !182
  %cusan_dynOff1505 = mul i64 %cusan_isLocal1504, 8, !dbg !182
  %cusan_dynOff1506 = add i64 %cusan_dynOff1505, 41, !dbg !182
  %cusan_ptrEpoch1507 = lshr i64 %cusan_ptrInt1499, 54, !dbg !182
  %cusan_ptrEpochCast1508 = trunc i64 %cusan_ptrEpoch1507 to i8, !dbg !182
  %cusan_isEpochInvalid1509 = icmp ugt i8 %cusan_ptrEpochCast1508, %cusan_epochRem, !dbg !182
  %cusan_isLocali11510 = trunc i64 %cusan_isLocal1504 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1511 = and i1 %cusan_isEpochInvalid1509, %cusan_isLocali11510, !dbg !182
  %cusan_tagPart1512 = lshr i64 %cusan_ptrInt1499, %cusan_dynOff1506, !dbg !182
  %cusan_tag1513 = and i64 %cusan_tagPart1512, 63, !dbg !182
  %cusan_alignMask1514 = shl i64 8, %cusan_tag1513, !dbg !182
  %cusan_alignMask1515 = sub i64 %cusan_alignMask1514, 1, !dbg !182
  %cusan_alignMask1516 = xor i64 %cusan_alignMask1515, -1, !dbg !182
  %cusan_alignedPtrInt1517 = and i64 %cusan_rawPtrInt1501, %cusan_alignMask1516, !dbg !182
  %cusan_alignedPtr1518 = inttoptr i64 %cusan_alignedPtrInt1517 to ptr, !dbg !182
  %cusan_exactSize1519 = load i64, ptr %cusan_alignedPtr1518, align 8, !dbg !182
  %cusan_bound1520 = add i64 %cusan_rawPtrInt1501, 4, !dbg !182
  %cusan_sizeBound1521 = add i64 %cusan_alignedPtrInt1517, %cusan_exactSize1519, !dbg !182
  %cusan_isInvalid1522 = icmp ugt i64 %cusan_bound1520, %cusan_sizeBound1521, !dbg !182
  %cusan_accessOff1523 = sub i64 %cusan_rawPtrInt1501, %cusan_alignedPtrInt1517, !dbg !182
  %cusan_isInvalidLeft1524 = icmp slt i64 %cusan_accessOff1523, 8, !dbg !182
  %cusan_isInvalid1525 = or i1 %cusan_isInvalid1522, %cusan_isInvalidLeft1524, !dbg !182
  %cusan_isInvalidFinal1526 = or i1 %cusan_isInvalid1525, %cusan_isInvalidPtr1500, !dbg !182
  %cusan_isInvalidOrEpoch1527 = or i1 %cusan_isInvalidFinal1526, %cusan_isEpochInvalidOrPtr1511, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1527, label %cusan_warn1528, label %mem.cont1529, !dbg !182, !prof !15

mem.cont1529:                                     ; preds = %cusan_warn1528, %mem.cont1498
  store i32 %249, ptr %cusan_rawPtr1502, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %251 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 6, i64 %154, !dbg !180
  %cusan_lowerV1530 = ptrtoint ptr %251 to i64, !dbg !180
  %252 = add i64 %cusan_lowerV1530, 4, !dbg !180
  %cusan_isInvalidRight1531 = icmp ugt i64 %252, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1532 = sub i64 %cusan_lowerV1530, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1533 = icmp slt i64 %cusan_accessOff1532, 0, !dbg !180
  %cusan_isInvalid1534 = or i1 %cusan_isInvalidRight1531, %cusan_isInvalidLeft1533, !dbg !180
  br i1 %cusan_isInvalid1534, label %cusan_warn1535, label %mem.cont1536, !dbg !180, !prof !15

mem.cont1536:                                     ; preds = %cusan_warn1535, %mem.cont1529
  %253 = load i32, ptr %251, align 4, !dbg !180, !tbaa !36
  %254 = getelementptr inbounds i32, ptr %1, i64 %67, !dbg !181
  %cusan_origPtrInt390 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt391 = ptrtoint ptr %254 to i64, !dbg !182
  %cusan_isLocalShifted392 = lshr i64 %cusan_origPtrInt390, 48, !dbg !182
  %cusan_isLocal393 = and i64 %cusan_isLocalShifted392, 1, !dbg !182
  %cusan_dynOff394 = mul i64 %cusan_isLocal393, 8, !dbg !182
  %cusan_dynOff395 = add i64 %cusan_dynOff394, 41, !dbg !182
  %cusan_tagPart396 = lshr i64 %cusan_origPtrInt390, %cusan_dynOff395, !dbg !182
  %cusan_tag397 = and i64 %cusan_tagPart396, 63, !dbg !182
  %cusan_shiftBaseSize398 = add i64 %cusan_tag397, 3, !dbg !182
  %cusan_leastBits399 = xor i64 %cusan_origPtrInt390, %cusan_gepPtrInt391, !dbg !182
  %cusan_isInvalid400 = lshr i64 %cusan_leastBits399, %cusan_shiftBaseSize398, !dbg !182
  %cusan_isInvalidCmp401 = icmp ugt i64 %cusan_isInvalid400, 0, !dbg !182
  %cusan_isInvalidZExt402 = zext i1 %cusan_isInvalidCmp401 to i64, !dbg !182
  %cusan_isInvalidShifted403 = shl i64 %cusan_isInvalidZExt402, 63, !dbg !182
  %cusan_newGEPInt404 = or i64 %cusan_gepPtrInt391, %cusan_isInvalidShifted403, !dbg !182
  %cusan_newGEP405 = inttoptr i64 %cusan_newGEPInt404 to ptr, !dbg !182
  %cusan_ptrInt1537 = ptrtoint ptr %cusan_newGEP405 to i64, !dbg !182
  %cusan_isInvalidPtr1538 = icmp uge i64 %cusan_ptrInt1537, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1539 = and i64 %cusan_ptrInt1537, -1152640029630136321, !dbg !182
  %cusan_rawPtr1540 = inttoptr i64 %cusan_rawPtrInt1539 to ptr, !dbg !182
  %cusan_isLocalShifted1541 = lshr i64 %cusan_ptrInt1537, 48, !dbg !182
  %cusan_isLocal1542 = and i64 %cusan_isLocalShifted1541, 1, !dbg !182
  %cusan_dynOff1543 = mul i64 %cusan_isLocal1542, 8, !dbg !182
  %cusan_dynOff1544 = add i64 %cusan_dynOff1543, 41, !dbg !182
  %cusan_ptrEpoch1545 = lshr i64 %cusan_ptrInt1537, 54, !dbg !182
  %cusan_ptrEpochCast1546 = trunc i64 %cusan_ptrEpoch1545 to i8, !dbg !182
  %cusan_isEpochInvalid1547 = icmp ugt i8 %cusan_ptrEpochCast1546, %cusan_epochRem, !dbg !182
  %cusan_isLocali11548 = trunc i64 %cusan_isLocal1542 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1549 = and i1 %cusan_isEpochInvalid1547, %cusan_isLocali11548, !dbg !182
  %cusan_tagPart1550 = lshr i64 %cusan_ptrInt1537, %cusan_dynOff1544, !dbg !182
  %cusan_tag1551 = and i64 %cusan_tagPart1550, 63, !dbg !182
  %cusan_alignMask1552 = shl i64 8, %cusan_tag1551, !dbg !182
  %cusan_alignMask1553 = sub i64 %cusan_alignMask1552, 1, !dbg !182
  %cusan_alignMask1554 = xor i64 %cusan_alignMask1553, -1, !dbg !182
  %cusan_alignedPtrInt1555 = and i64 %cusan_rawPtrInt1539, %cusan_alignMask1554, !dbg !182
  %cusan_alignedPtr1556 = inttoptr i64 %cusan_alignedPtrInt1555 to ptr, !dbg !182
  %cusan_exactSize1557 = load i64, ptr %cusan_alignedPtr1556, align 8, !dbg !182
  %cusan_bound1558 = add i64 %cusan_rawPtrInt1539, 4, !dbg !182
  %cusan_sizeBound1559 = add i64 %cusan_alignedPtrInt1555, %cusan_exactSize1557, !dbg !182
  %cusan_isInvalid1560 = icmp ugt i64 %cusan_bound1558, %cusan_sizeBound1559, !dbg !182
  %cusan_accessOff1561 = sub i64 %cusan_rawPtrInt1539, %cusan_alignedPtrInt1555, !dbg !182
  %cusan_isInvalidLeft1562 = icmp slt i64 %cusan_accessOff1561, 8, !dbg !182
  %cusan_isInvalid1563 = or i1 %cusan_isInvalid1560, %cusan_isInvalidLeft1562, !dbg !182
  %cusan_isInvalidFinal1564 = or i1 %cusan_isInvalid1563, %cusan_isInvalidPtr1538, !dbg !182
  %cusan_isInvalidOrEpoch1565 = or i1 %cusan_isInvalidFinal1564, %cusan_isEpochInvalidOrPtr1549, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1565, label %cusan_warn1566, label %mem.cont1567, !dbg !182, !prof !15

mem.cont1567:                                     ; preds = %cusan_warn1566, %mem.cont1536
  store i32 %253, ptr %cusan_rawPtr1540, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %255 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 7, i64 %154, !dbg !180
  %cusan_lowerV1568 = ptrtoint ptr %255 to i64, !dbg !180
  %256 = add i64 %cusan_lowerV1568, 4, !dbg !180
  %cusan_isInvalidRight1569 = icmp ugt i64 %256, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1570 = sub i64 %cusan_lowerV1568, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1571 = icmp slt i64 %cusan_accessOff1570, 0, !dbg !180
  %cusan_isInvalid1572 = or i1 %cusan_isInvalidRight1569, %cusan_isInvalidLeft1571, !dbg !180
  br i1 %cusan_isInvalid1572, label %cusan_warn1573, label %mem.cont1574, !dbg !180, !prof !15

mem.cont1574:                                     ; preds = %cusan_warn1573, %mem.cont1567
  %257 = load i32, ptr %255, align 4, !dbg !180, !tbaa !36
  %258 = getelementptr inbounds i32, ptr %1, i64 %74, !dbg !181
  %cusan_origPtrInt406 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt407 = ptrtoint ptr %258 to i64, !dbg !182
  %cusan_isLocalShifted408 = lshr i64 %cusan_origPtrInt406, 48, !dbg !182
  %cusan_isLocal409 = and i64 %cusan_isLocalShifted408, 1, !dbg !182
  %cusan_dynOff410 = mul i64 %cusan_isLocal409, 8, !dbg !182
  %cusan_dynOff411 = add i64 %cusan_dynOff410, 41, !dbg !182
  %cusan_tagPart412 = lshr i64 %cusan_origPtrInt406, %cusan_dynOff411, !dbg !182
  %cusan_tag413 = and i64 %cusan_tagPart412, 63, !dbg !182
  %cusan_shiftBaseSize414 = add i64 %cusan_tag413, 3, !dbg !182
  %cusan_leastBits415 = xor i64 %cusan_origPtrInt406, %cusan_gepPtrInt407, !dbg !182
  %cusan_isInvalid416 = lshr i64 %cusan_leastBits415, %cusan_shiftBaseSize414, !dbg !182
  %cusan_isInvalidCmp417 = icmp ugt i64 %cusan_isInvalid416, 0, !dbg !182
  %cusan_isInvalidZExt418 = zext i1 %cusan_isInvalidCmp417 to i64, !dbg !182
  %cusan_isInvalidShifted419 = shl i64 %cusan_isInvalidZExt418, 63, !dbg !182
  %cusan_newGEPInt420 = or i64 %cusan_gepPtrInt407, %cusan_isInvalidShifted419, !dbg !182
  %cusan_newGEP421 = inttoptr i64 %cusan_newGEPInt420 to ptr, !dbg !182
  %cusan_ptrInt1575 = ptrtoint ptr %cusan_newGEP421 to i64, !dbg !182
  %cusan_isInvalidPtr1576 = icmp uge i64 %cusan_ptrInt1575, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1577 = and i64 %cusan_ptrInt1575, -1152640029630136321, !dbg !182
  %cusan_rawPtr1578 = inttoptr i64 %cusan_rawPtrInt1577 to ptr, !dbg !182
  %cusan_isLocalShifted1579 = lshr i64 %cusan_ptrInt1575, 48, !dbg !182
  %cusan_isLocal1580 = and i64 %cusan_isLocalShifted1579, 1, !dbg !182
  %cusan_dynOff1581 = mul i64 %cusan_isLocal1580, 8, !dbg !182
  %cusan_dynOff1582 = add i64 %cusan_dynOff1581, 41, !dbg !182
  %cusan_ptrEpoch1583 = lshr i64 %cusan_ptrInt1575, 54, !dbg !182
  %cusan_ptrEpochCast1584 = trunc i64 %cusan_ptrEpoch1583 to i8, !dbg !182
  %cusan_isEpochInvalid1585 = icmp ugt i8 %cusan_ptrEpochCast1584, %cusan_epochRem, !dbg !182
  %cusan_isLocali11586 = trunc i64 %cusan_isLocal1580 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1587 = and i1 %cusan_isEpochInvalid1585, %cusan_isLocali11586, !dbg !182
  %cusan_tagPart1588 = lshr i64 %cusan_ptrInt1575, %cusan_dynOff1582, !dbg !182
  %cusan_tag1589 = and i64 %cusan_tagPart1588, 63, !dbg !182
  %cusan_alignMask1590 = shl i64 8, %cusan_tag1589, !dbg !182
  %cusan_alignMask1591 = sub i64 %cusan_alignMask1590, 1, !dbg !182
  %cusan_alignMask1592 = xor i64 %cusan_alignMask1591, -1, !dbg !182
  %cusan_alignedPtrInt1593 = and i64 %cusan_rawPtrInt1577, %cusan_alignMask1592, !dbg !182
  %cusan_alignedPtr1594 = inttoptr i64 %cusan_alignedPtrInt1593 to ptr, !dbg !182
  %cusan_exactSize1595 = load i64, ptr %cusan_alignedPtr1594, align 8, !dbg !182
  %cusan_bound1596 = add i64 %cusan_rawPtrInt1577, 4, !dbg !182
  %cusan_sizeBound1597 = add i64 %cusan_alignedPtrInt1593, %cusan_exactSize1595, !dbg !182
  %cusan_isInvalid1598 = icmp ugt i64 %cusan_bound1596, %cusan_sizeBound1597, !dbg !182
  %cusan_accessOff1599 = sub i64 %cusan_rawPtrInt1577, %cusan_alignedPtrInt1593, !dbg !182
  %cusan_isInvalidLeft1600 = icmp slt i64 %cusan_accessOff1599, 8, !dbg !182
  %cusan_isInvalid1601 = or i1 %cusan_isInvalid1598, %cusan_isInvalidLeft1600, !dbg !182
  %cusan_isInvalidFinal1602 = or i1 %cusan_isInvalid1601, %cusan_isInvalidPtr1576, !dbg !182
  %cusan_isInvalidOrEpoch1603 = or i1 %cusan_isInvalidFinal1602, %cusan_isEpochInvalidOrPtr1587, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1603, label %cusan_warn1604, label %mem.cont1605, !dbg !182, !prof !15

mem.cont1605:                                     ; preds = %cusan_warn1604, %mem.cont1574
  store i32 %257, ptr %cusan_rawPtr1578, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %259 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 8, i64 %154, !dbg !180
  %cusan_lowerV1606 = ptrtoint ptr %259 to i64, !dbg !180
  %260 = add i64 %cusan_lowerV1606, 4, !dbg !180
  %cusan_isInvalidRight1607 = icmp ugt i64 %260, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1608 = sub i64 %cusan_lowerV1606, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1609 = icmp slt i64 %cusan_accessOff1608, 0, !dbg !180
  %cusan_isInvalid1610 = or i1 %cusan_isInvalidRight1607, %cusan_isInvalidLeft1609, !dbg !180
  br i1 %cusan_isInvalid1610, label %cusan_warn1611, label %mem.cont1612, !dbg !180, !prof !15

mem.cont1612:                                     ; preds = %cusan_warn1611, %mem.cont1605
  %261 = load i32, ptr %259, align 4, !dbg !180, !tbaa !36
  %262 = getelementptr inbounds i32, ptr %1, i64 %81, !dbg !181
  %cusan_origPtrInt422 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt423 = ptrtoint ptr %262 to i64, !dbg !182
  %cusan_isLocalShifted424 = lshr i64 %cusan_origPtrInt422, 48, !dbg !182
  %cusan_isLocal425 = and i64 %cusan_isLocalShifted424, 1, !dbg !182
  %cusan_dynOff426 = mul i64 %cusan_isLocal425, 8, !dbg !182
  %cusan_dynOff427 = add i64 %cusan_dynOff426, 41, !dbg !182
  %cusan_tagPart428 = lshr i64 %cusan_origPtrInt422, %cusan_dynOff427, !dbg !182
  %cusan_tag429 = and i64 %cusan_tagPart428, 63, !dbg !182
  %cusan_shiftBaseSize430 = add i64 %cusan_tag429, 3, !dbg !182
  %cusan_leastBits431 = xor i64 %cusan_origPtrInt422, %cusan_gepPtrInt423, !dbg !182
  %cusan_isInvalid432 = lshr i64 %cusan_leastBits431, %cusan_shiftBaseSize430, !dbg !182
  %cusan_isInvalidCmp433 = icmp ugt i64 %cusan_isInvalid432, 0, !dbg !182
  %cusan_isInvalidZExt434 = zext i1 %cusan_isInvalidCmp433 to i64, !dbg !182
  %cusan_isInvalidShifted435 = shl i64 %cusan_isInvalidZExt434, 63, !dbg !182
  %cusan_newGEPInt436 = or i64 %cusan_gepPtrInt423, %cusan_isInvalidShifted435, !dbg !182
  %cusan_newGEP437 = inttoptr i64 %cusan_newGEPInt436 to ptr, !dbg !182
  %cusan_ptrInt1613 = ptrtoint ptr %cusan_newGEP437 to i64, !dbg !182
  %cusan_isInvalidPtr1614 = icmp uge i64 %cusan_ptrInt1613, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1615 = and i64 %cusan_ptrInt1613, -1152640029630136321, !dbg !182
  %cusan_rawPtr1616 = inttoptr i64 %cusan_rawPtrInt1615 to ptr, !dbg !182
  %cusan_isLocalShifted1617 = lshr i64 %cusan_ptrInt1613, 48, !dbg !182
  %cusan_isLocal1618 = and i64 %cusan_isLocalShifted1617, 1, !dbg !182
  %cusan_dynOff1619 = mul i64 %cusan_isLocal1618, 8, !dbg !182
  %cusan_dynOff1620 = add i64 %cusan_dynOff1619, 41, !dbg !182
  %cusan_ptrEpoch1621 = lshr i64 %cusan_ptrInt1613, 54, !dbg !182
  %cusan_ptrEpochCast1622 = trunc i64 %cusan_ptrEpoch1621 to i8, !dbg !182
  %cusan_isEpochInvalid1623 = icmp ugt i8 %cusan_ptrEpochCast1622, %cusan_epochRem, !dbg !182
  %cusan_isLocali11624 = trunc i64 %cusan_isLocal1618 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1625 = and i1 %cusan_isEpochInvalid1623, %cusan_isLocali11624, !dbg !182
  %cusan_tagPart1626 = lshr i64 %cusan_ptrInt1613, %cusan_dynOff1620, !dbg !182
  %cusan_tag1627 = and i64 %cusan_tagPart1626, 63, !dbg !182
  %cusan_alignMask1628 = shl i64 8, %cusan_tag1627, !dbg !182
  %cusan_alignMask1629 = sub i64 %cusan_alignMask1628, 1, !dbg !182
  %cusan_alignMask1630 = xor i64 %cusan_alignMask1629, -1, !dbg !182
  %cusan_alignedPtrInt1631 = and i64 %cusan_rawPtrInt1615, %cusan_alignMask1630, !dbg !182
  %cusan_alignedPtr1632 = inttoptr i64 %cusan_alignedPtrInt1631 to ptr, !dbg !182
  %cusan_exactSize1633 = load i64, ptr %cusan_alignedPtr1632, align 8, !dbg !182
  %cusan_bound1634 = add i64 %cusan_rawPtrInt1615, 4, !dbg !182
  %cusan_sizeBound1635 = add i64 %cusan_alignedPtrInt1631, %cusan_exactSize1633, !dbg !182
  %cusan_isInvalid1636 = icmp ugt i64 %cusan_bound1634, %cusan_sizeBound1635, !dbg !182
  %cusan_accessOff1637 = sub i64 %cusan_rawPtrInt1615, %cusan_alignedPtrInt1631, !dbg !182
  %cusan_isInvalidLeft1638 = icmp slt i64 %cusan_accessOff1637, 8, !dbg !182
  %cusan_isInvalid1639 = or i1 %cusan_isInvalid1636, %cusan_isInvalidLeft1638, !dbg !182
  %cusan_isInvalidFinal1640 = or i1 %cusan_isInvalid1639, %cusan_isInvalidPtr1614, !dbg !182
  %cusan_isInvalidOrEpoch1641 = or i1 %cusan_isInvalidFinal1640, %cusan_isEpochInvalidOrPtr1625, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1641, label %cusan_warn1642, label %mem.cont1643, !dbg !182, !prof !15

mem.cont1643:                                     ; preds = %cusan_warn1642, %mem.cont1612
  store i32 %261, ptr %cusan_rawPtr1616, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %263 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 9, i64 %154, !dbg !180
  %cusan_lowerV1644 = ptrtoint ptr %263 to i64, !dbg !180
  %264 = add i64 %cusan_lowerV1644, 4, !dbg !180
  %cusan_isInvalidRight1645 = icmp ugt i64 %264, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1646 = sub i64 %cusan_lowerV1644, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1647 = icmp slt i64 %cusan_accessOff1646, 0, !dbg !180
  %cusan_isInvalid1648 = or i1 %cusan_isInvalidRight1645, %cusan_isInvalidLeft1647, !dbg !180
  br i1 %cusan_isInvalid1648, label %cusan_warn1649, label %mem.cont1650, !dbg !180, !prof !15

mem.cont1650:                                     ; preds = %cusan_warn1649, %mem.cont1643
  %265 = load i32, ptr %263, align 4, !dbg !180, !tbaa !36
  %266 = getelementptr inbounds i32, ptr %1, i64 %88, !dbg !181
  %cusan_origPtrInt438 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt439 = ptrtoint ptr %266 to i64, !dbg !182
  %cusan_isLocalShifted440 = lshr i64 %cusan_origPtrInt438, 48, !dbg !182
  %cusan_isLocal441 = and i64 %cusan_isLocalShifted440, 1, !dbg !182
  %cusan_dynOff442 = mul i64 %cusan_isLocal441, 8, !dbg !182
  %cusan_dynOff443 = add i64 %cusan_dynOff442, 41, !dbg !182
  %cusan_tagPart444 = lshr i64 %cusan_origPtrInt438, %cusan_dynOff443, !dbg !182
  %cusan_tag445 = and i64 %cusan_tagPart444, 63, !dbg !182
  %cusan_shiftBaseSize446 = add i64 %cusan_tag445, 3, !dbg !182
  %cusan_leastBits447 = xor i64 %cusan_origPtrInt438, %cusan_gepPtrInt439, !dbg !182
  %cusan_isInvalid448 = lshr i64 %cusan_leastBits447, %cusan_shiftBaseSize446, !dbg !182
  %cusan_isInvalidCmp449 = icmp ugt i64 %cusan_isInvalid448, 0, !dbg !182
  %cusan_isInvalidZExt450 = zext i1 %cusan_isInvalidCmp449 to i64, !dbg !182
  %cusan_isInvalidShifted451 = shl i64 %cusan_isInvalidZExt450, 63, !dbg !182
  %cusan_newGEPInt452 = or i64 %cusan_gepPtrInt439, %cusan_isInvalidShifted451, !dbg !182
  %cusan_newGEP453 = inttoptr i64 %cusan_newGEPInt452 to ptr, !dbg !182
  %cusan_ptrInt1651 = ptrtoint ptr %cusan_newGEP453 to i64, !dbg !182
  %cusan_isInvalidPtr1652 = icmp uge i64 %cusan_ptrInt1651, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1653 = and i64 %cusan_ptrInt1651, -1152640029630136321, !dbg !182
  %cusan_rawPtr1654 = inttoptr i64 %cusan_rawPtrInt1653 to ptr, !dbg !182
  %cusan_isLocalShifted1655 = lshr i64 %cusan_ptrInt1651, 48, !dbg !182
  %cusan_isLocal1656 = and i64 %cusan_isLocalShifted1655, 1, !dbg !182
  %cusan_dynOff1657 = mul i64 %cusan_isLocal1656, 8, !dbg !182
  %cusan_dynOff1658 = add i64 %cusan_dynOff1657, 41, !dbg !182
  %cusan_ptrEpoch1659 = lshr i64 %cusan_ptrInt1651, 54, !dbg !182
  %cusan_ptrEpochCast1660 = trunc i64 %cusan_ptrEpoch1659 to i8, !dbg !182
  %cusan_isEpochInvalid1661 = icmp ugt i8 %cusan_ptrEpochCast1660, %cusan_epochRem, !dbg !182
  %cusan_isLocali11662 = trunc i64 %cusan_isLocal1656 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1663 = and i1 %cusan_isEpochInvalid1661, %cusan_isLocali11662, !dbg !182
  %cusan_tagPart1664 = lshr i64 %cusan_ptrInt1651, %cusan_dynOff1658, !dbg !182
  %cusan_tag1665 = and i64 %cusan_tagPart1664, 63, !dbg !182
  %cusan_alignMask1666 = shl i64 8, %cusan_tag1665, !dbg !182
  %cusan_alignMask1667 = sub i64 %cusan_alignMask1666, 1, !dbg !182
  %cusan_alignMask1668 = xor i64 %cusan_alignMask1667, -1, !dbg !182
  %cusan_alignedPtrInt1669 = and i64 %cusan_rawPtrInt1653, %cusan_alignMask1668, !dbg !182
  %cusan_alignedPtr1670 = inttoptr i64 %cusan_alignedPtrInt1669 to ptr, !dbg !182
  %cusan_exactSize1671 = load i64, ptr %cusan_alignedPtr1670, align 8, !dbg !182
  %cusan_bound1672 = add i64 %cusan_rawPtrInt1653, 4, !dbg !182
  %cusan_sizeBound1673 = add i64 %cusan_alignedPtrInt1669, %cusan_exactSize1671, !dbg !182
  %cusan_isInvalid1674 = icmp ugt i64 %cusan_bound1672, %cusan_sizeBound1673, !dbg !182
  %cusan_accessOff1675 = sub i64 %cusan_rawPtrInt1653, %cusan_alignedPtrInt1669, !dbg !182
  %cusan_isInvalidLeft1676 = icmp slt i64 %cusan_accessOff1675, 8, !dbg !182
  %cusan_isInvalid1677 = or i1 %cusan_isInvalid1674, %cusan_isInvalidLeft1676, !dbg !182
  %cusan_isInvalidFinal1678 = or i1 %cusan_isInvalid1677, %cusan_isInvalidPtr1652, !dbg !182
  %cusan_isInvalidOrEpoch1679 = or i1 %cusan_isInvalidFinal1678, %cusan_isEpochInvalidOrPtr1663, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1679, label %cusan_warn1680, label %mem.cont1681, !dbg !182, !prof !15

mem.cont1681:                                     ; preds = %cusan_warn1680, %mem.cont1650
  store i32 %265, ptr %cusan_rawPtr1654, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %267 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 10, i64 %154, !dbg !180
  %cusan_lowerV1682 = ptrtoint ptr %267 to i64, !dbg !180
  %268 = add i64 %cusan_lowerV1682, 4, !dbg !180
  %cusan_isInvalidRight1683 = icmp ugt i64 %268, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1684 = sub i64 %cusan_lowerV1682, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1685 = icmp slt i64 %cusan_accessOff1684, 0, !dbg !180
  %cusan_isInvalid1686 = or i1 %cusan_isInvalidRight1683, %cusan_isInvalidLeft1685, !dbg !180
  br i1 %cusan_isInvalid1686, label %cusan_warn1687, label %mem.cont1688, !dbg !180, !prof !15

mem.cont1688:                                     ; preds = %cusan_warn1687, %mem.cont1681
  %269 = load i32, ptr %267, align 4, !dbg !180, !tbaa !36
  %270 = getelementptr inbounds i32, ptr %1, i64 %95, !dbg !181
  %cusan_origPtrInt454 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt455 = ptrtoint ptr %270 to i64, !dbg !182
  %cusan_isLocalShifted456 = lshr i64 %cusan_origPtrInt454, 48, !dbg !182
  %cusan_isLocal457 = and i64 %cusan_isLocalShifted456, 1, !dbg !182
  %cusan_dynOff458 = mul i64 %cusan_isLocal457, 8, !dbg !182
  %cusan_dynOff459 = add i64 %cusan_dynOff458, 41, !dbg !182
  %cusan_tagPart460 = lshr i64 %cusan_origPtrInt454, %cusan_dynOff459, !dbg !182
  %cusan_tag461 = and i64 %cusan_tagPart460, 63, !dbg !182
  %cusan_shiftBaseSize462 = add i64 %cusan_tag461, 3, !dbg !182
  %cusan_leastBits463 = xor i64 %cusan_origPtrInt454, %cusan_gepPtrInt455, !dbg !182
  %cusan_isInvalid464 = lshr i64 %cusan_leastBits463, %cusan_shiftBaseSize462, !dbg !182
  %cusan_isInvalidCmp465 = icmp ugt i64 %cusan_isInvalid464, 0, !dbg !182
  %cusan_isInvalidZExt466 = zext i1 %cusan_isInvalidCmp465 to i64, !dbg !182
  %cusan_isInvalidShifted467 = shl i64 %cusan_isInvalidZExt466, 63, !dbg !182
  %cusan_newGEPInt468 = or i64 %cusan_gepPtrInt455, %cusan_isInvalidShifted467, !dbg !182
  %cusan_newGEP469 = inttoptr i64 %cusan_newGEPInt468 to ptr, !dbg !182
  %cusan_ptrInt1689 = ptrtoint ptr %cusan_newGEP469 to i64, !dbg !182
  %cusan_isInvalidPtr1690 = icmp uge i64 %cusan_ptrInt1689, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1691 = and i64 %cusan_ptrInt1689, -1152640029630136321, !dbg !182
  %cusan_rawPtr1692 = inttoptr i64 %cusan_rawPtrInt1691 to ptr, !dbg !182
  %cusan_isLocalShifted1693 = lshr i64 %cusan_ptrInt1689, 48, !dbg !182
  %cusan_isLocal1694 = and i64 %cusan_isLocalShifted1693, 1, !dbg !182
  %cusan_dynOff1695 = mul i64 %cusan_isLocal1694, 8, !dbg !182
  %cusan_dynOff1696 = add i64 %cusan_dynOff1695, 41, !dbg !182
  %cusan_ptrEpoch1697 = lshr i64 %cusan_ptrInt1689, 54, !dbg !182
  %cusan_ptrEpochCast1698 = trunc i64 %cusan_ptrEpoch1697 to i8, !dbg !182
  %cusan_isEpochInvalid1699 = icmp ugt i8 %cusan_ptrEpochCast1698, %cusan_epochRem, !dbg !182
  %cusan_isLocali11700 = trunc i64 %cusan_isLocal1694 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1701 = and i1 %cusan_isEpochInvalid1699, %cusan_isLocali11700, !dbg !182
  %cusan_tagPart1702 = lshr i64 %cusan_ptrInt1689, %cusan_dynOff1696, !dbg !182
  %cusan_tag1703 = and i64 %cusan_tagPart1702, 63, !dbg !182
  %cusan_alignMask1704 = shl i64 8, %cusan_tag1703, !dbg !182
  %cusan_alignMask1705 = sub i64 %cusan_alignMask1704, 1, !dbg !182
  %cusan_alignMask1706 = xor i64 %cusan_alignMask1705, -1, !dbg !182
  %cusan_alignedPtrInt1707 = and i64 %cusan_rawPtrInt1691, %cusan_alignMask1706, !dbg !182
  %cusan_alignedPtr1708 = inttoptr i64 %cusan_alignedPtrInt1707 to ptr, !dbg !182
  %cusan_exactSize1709 = load i64, ptr %cusan_alignedPtr1708, align 8, !dbg !182
  %cusan_bound1710 = add i64 %cusan_rawPtrInt1691, 4, !dbg !182
  %cusan_sizeBound1711 = add i64 %cusan_alignedPtrInt1707, %cusan_exactSize1709, !dbg !182
  %cusan_isInvalid1712 = icmp ugt i64 %cusan_bound1710, %cusan_sizeBound1711, !dbg !182
  %cusan_accessOff1713 = sub i64 %cusan_rawPtrInt1691, %cusan_alignedPtrInt1707, !dbg !182
  %cusan_isInvalidLeft1714 = icmp slt i64 %cusan_accessOff1713, 8, !dbg !182
  %cusan_isInvalid1715 = or i1 %cusan_isInvalid1712, %cusan_isInvalidLeft1714, !dbg !182
  %cusan_isInvalidFinal1716 = or i1 %cusan_isInvalid1715, %cusan_isInvalidPtr1690, !dbg !182
  %cusan_isInvalidOrEpoch1717 = or i1 %cusan_isInvalidFinal1716, %cusan_isEpochInvalidOrPtr1701, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1717, label %cusan_warn1718, label %mem.cont1719, !dbg !182, !prof !15

mem.cont1719:                                     ; preds = %cusan_warn1718, %mem.cont1688
  store i32 %269, ptr %cusan_rawPtr1692, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %271 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 11, i64 %154, !dbg !180
  %cusan_lowerV1720 = ptrtoint ptr %271 to i64, !dbg !180
  %272 = add i64 %cusan_lowerV1720, 4, !dbg !180
  %cusan_isInvalidRight1721 = icmp ugt i64 %272, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1722 = sub i64 %cusan_lowerV1720, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1723 = icmp slt i64 %cusan_accessOff1722, 0, !dbg !180
  %cusan_isInvalid1724 = or i1 %cusan_isInvalidRight1721, %cusan_isInvalidLeft1723, !dbg !180
  br i1 %cusan_isInvalid1724, label %cusan_warn1725, label %mem.cont1726, !dbg !180, !prof !15

mem.cont1726:                                     ; preds = %cusan_warn1725, %mem.cont1719
  %273 = load i32, ptr %271, align 4, !dbg !180, !tbaa !36
  %274 = getelementptr inbounds i32, ptr %1, i64 %102, !dbg !181
  %cusan_origPtrInt470 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt471 = ptrtoint ptr %274 to i64, !dbg !182
  %cusan_isLocalShifted472 = lshr i64 %cusan_origPtrInt470, 48, !dbg !182
  %cusan_isLocal473 = and i64 %cusan_isLocalShifted472, 1, !dbg !182
  %cusan_dynOff474 = mul i64 %cusan_isLocal473, 8, !dbg !182
  %cusan_dynOff475 = add i64 %cusan_dynOff474, 41, !dbg !182
  %cusan_tagPart476 = lshr i64 %cusan_origPtrInt470, %cusan_dynOff475, !dbg !182
  %cusan_tag477 = and i64 %cusan_tagPart476, 63, !dbg !182
  %cusan_shiftBaseSize478 = add i64 %cusan_tag477, 3, !dbg !182
  %cusan_leastBits479 = xor i64 %cusan_origPtrInt470, %cusan_gepPtrInt471, !dbg !182
  %cusan_isInvalid480 = lshr i64 %cusan_leastBits479, %cusan_shiftBaseSize478, !dbg !182
  %cusan_isInvalidCmp481 = icmp ugt i64 %cusan_isInvalid480, 0, !dbg !182
  %cusan_isInvalidZExt482 = zext i1 %cusan_isInvalidCmp481 to i64, !dbg !182
  %cusan_isInvalidShifted483 = shl i64 %cusan_isInvalidZExt482, 63, !dbg !182
  %cusan_newGEPInt484 = or i64 %cusan_gepPtrInt471, %cusan_isInvalidShifted483, !dbg !182
  %cusan_newGEP485 = inttoptr i64 %cusan_newGEPInt484 to ptr, !dbg !182
  %cusan_ptrInt1727 = ptrtoint ptr %cusan_newGEP485 to i64, !dbg !182
  %cusan_isInvalidPtr1728 = icmp uge i64 %cusan_ptrInt1727, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1729 = and i64 %cusan_ptrInt1727, -1152640029630136321, !dbg !182
  %cusan_rawPtr1730 = inttoptr i64 %cusan_rawPtrInt1729 to ptr, !dbg !182
  %cusan_isLocalShifted1731 = lshr i64 %cusan_ptrInt1727, 48, !dbg !182
  %cusan_isLocal1732 = and i64 %cusan_isLocalShifted1731, 1, !dbg !182
  %cusan_dynOff1733 = mul i64 %cusan_isLocal1732, 8, !dbg !182
  %cusan_dynOff1734 = add i64 %cusan_dynOff1733, 41, !dbg !182
  %cusan_ptrEpoch1735 = lshr i64 %cusan_ptrInt1727, 54, !dbg !182
  %cusan_ptrEpochCast1736 = trunc i64 %cusan_ptrEpoch1735 to i8, !dbg !182
  %cusan_isEpochInvalid1737 = icmp ugt i8 %cusan_ptrEpochCast1736, %cusan_epochRem, !dbg !182
  %cusan_isLocali11738 = trunc i64 %cusan_isLocal1732 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1739 = and i1 %cusan_isEpochInvalid1737, %cusan_isLocali11738, !dbg !182
  %cusan_tagPart1740 = lshr i64 %cusan_ptrInt1727, %cusan_dynOff1734, !dbg !182
  %cusan_tag1741 = and i64 %cusan_tagPart1740, 63, !dbg !182
  %cusan_alignMask1742 = shl i64 8, %cusan_tag1741, !dbg !182
  %cusan_alignMask1743 = sub i64 %cusan_alignMask1742, 1, !dbg !182
  %cusan_alignMask1744 = xor i64 %cusan_alignMask1743, -1, !dbg !182
  %cusan_alignedPtrInt1745 = and i64 %cusan_rawPtrInt1729, %cusan_alignMask1744, !dbg !182
  %cusan_alignedPtr1746 = inttoptr i64 %cusan_alignedPtrInt1745 to ptr, !dbg !182
  %cusan_exactSize1747 = load i64, ptr %cusan_alignedPtr1746, align 8, !dbg !182
  %cusan_bound1748 = add i64 %cusan_rawPtrInt1729, 4, !dbg !182
  %cusan_sizeBound1749 = add i64 %cusan_alignedPtrInt1745, %cusan_exactSize1747, !dbg !182
  %cusan_isInvalid1750 = icmp ugt i64 %cusan_bound1748, %cusan_sizeBound1749, !dbg !182
  %cusan_accessOff1751 = sub i64 %cusan_rawPtrInt1729, %cusan_alignedPtrInt1745, !dbg !182
  %cusan_isInvalidLeft1752 = icmp slt i64 %cusan_accessOff1751, 8, !dbg !182
  %cusan_isInvalid1753 = or i1 %cusan_isInvalid1750, %cusan_isInvalidLeft1752, !dbg !182
  %cusan_isInvalidFinal1754 = or i1 %cusan_isInvalid1753, %cusan_isInvalidPtr1728, !dbg !182
  %cusan_isInvalidOrEpoch1755 = or i1 %cusan_isInvalidFinal1754, %cusan_isEpochInvalidOrPtr1739, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1755, label %cusan_warn1756, label %mem.cont1757, !dbg !182, !prof !15

mem.cont1757:                                     ; preds = %cusan_warn1756, %mem.cont1726
  store i32 %273, ptr %cusan_rawPtr1730, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %275 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 12, i64 %154, !dbg !180
  %cusan_lowerV1758 = ptrtoint ptr %275 to i64, !dbg !180
  %276 = add i64 %cusan_lowerV1758, 4, !dbg !180
  %cusan_isInvalidRight1759 = icmp ugt i64 %276, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1760 = sub i64 %cusan_lowerV1758, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1761 = icmp slt i64 %cusan_accessOff1760, 0, !dbg !180
  %cusan_isInvalid1762 = or i1 %cusan_isInvalidRight1759, %cusan_isInvalidLeft1761, !dbg !180
  br i1 %cusan_isInvalid1762, label %cusan_warn1763, label %mem.cont1764, !dbg !180, !prof !15

mem.cont1764:                                     ; preds = %cusan_warn1763, %mem.cont1757
  %277 = load i32, ptr %275, align 4, !dbg !180, !tbaa !36
  %278 = getelementptr inbounds i32, ptr %1, i64 %109, !dbg !181
  %cusan_origPtrInt486 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt487 = ptrtoint ptr %278 to i64, !dbg !182
  %cusan_isLocalShifted488 = lshr i64 %cusan_origPtrInt486, 48, !dbg !182
  %cusan_isLocal489 = and i64 %cusan_isLocalShifted488, 1, !dbg !182
  %cusan_dynOff490 = mul i64 %cusan_isLocal489, 8, !dbg !182
  %cusan_dynOff491 = add i64 %cusan_dynOff490, 41, !dbg !182
  %cusan_tagPart492 = lshr i64 %cusan_origPtrInt486, %cusan_dynOff491, !dbg !182
  %cusan_tag493 = and i64 %cusan_tagPart492, 63, !dbg !182
  %cusan_shiftBaseSize494 = add i64 %cusan_tag493, 3, !dbg !182
  %cusan_leastBits495 = xor i64 %cusan_origPtrInt486, %cusan_gepPtrInt487, !dbg !182
  %cusan_isInvalid496 = lshr i64 %cusan_leastBits495, %cusan_shiftBaseSize494, !dbg !182
  %cusan_isInvalidCmp497 = icmp ugt i64 %cusan_isInvalid496, 0, !dbg !182
  %cusan_isInvalidZExt498 = zext i1 %cusan_isInvalidCmp497 to i64, !dbg !182
  %cusan_isInvalidShifted499 = shl i64 %cusan_isInvalidZExt498, 63, !dbg !182
  %cusan_newGEPInt500 = or i64 %cusan_gepPtrInt487, %cusan_isInvalidShifted499, !dbg !182
  %cusan_newGEP501 = inttoptr i64 %cusan_newGEPInt500 to ptr, !dbg !182
  %cusan_ptrInt1765 = ptrtoint ptr %cusan_newGEP501 to i64, !dbg !182
  %cusan_isInvalidPtr1766 = icmp uge i64 %cusan_ptrInt1765, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1767 = and i64 %cusan_ptrInt1765, -1152640029630136321, !dbg !182
  %cusan_rawPtr1768 = inttoptr i64 %cusan_rawPtrInt1767 to ptr, !dbg !182
  %cusan_isLocalShifted1769 = lshr i64 %cusan_ptrInt1765, 48, !dbg !182
  %cusan_isLocal1770 = and i64 %cusan_isLocalShifted1769, 1, !dbg !182
  %cusan_dynOff1771 = mul i64 %cusan_isLocal1770, 8, !dbg !182
  %cusan_dynOff1772 = add i64 %cusan_dynOff1771, 41, !dbg !182
  %cusan_ptrEpoch1773 = lshr i64 %cusan_ptrInt1765, 54, !dbg !182
  %cusan_ptrEpochCast1774 = trunc i64 %cusan_ptrEpoch1773 to i8, !dbg !182
  %cusan_isEpochInvalid1775 = icmp ugt i8 %cusan_ptrEpochCast1774, %cusan_epochRem, !dbg !182
  %cusan_isLocali11776 = trunc i64 %cusan_isLocal1770 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1777 = and i1 %cusan_isEpochInvalid1775, %cusan_isLocali11776, !dbg !182
  %cusan_tagPart1778 = lshr i64 %cusan_ptrInt1765, %cusan_dynOff1772, !dbg !182
  %cusan_tag1779 = and i64 %cusan_tagPart1778, 63, !dbg !182
  %cusan_alignMask1780 = shl i64 8, %cusan_tag1779, !dbg !182
  %cusan_alignMask1781 = sub i64 %cusan_alignMask1780, 1, !dbg !182
  %cusan_alignMask1782 = xor i64 %cusan_alignMask1781, -1, !dbg !182
  %cusan_alignedPtrInt1783 = and i64 %cusan_rawPtrInt1767, %cusan_alignMask1782, !dbg !182
  %cusan_alignedPtr1784 = inttoptr i64 %cusan_alignedPtrInt1783 to ptr, !dbg !182
  %cusan_exactSize1785 = load i64, ptr %cusan_alignedPtr1784, align 8, !dbg !182
  %cusan_bound1786 = add i64 %cusan_rawPtrInt1767, 4, !dbg !182
  %cusan_sizeBound1787 = add i64 %cusan_alignedPtrInt1783, %cusan_exactSize1785, !dbg !182
  %cusan_isInvalid1788 = icmp ugt i64 %cusan_bound1786, %cusan_sizeBound1787, !dbg !182
  %cusan_accessOff1789 = sub i64 %cusan_rawPtrInt1767, %cusan_alignedPtrInt1783, !dbg !182
  %cusan_isInvalidLeft1790 = icmp slt i64 %cusan_accessOff1789, 8, !dbg !182
  %cusan_isInvalid1791 = or i1 %cusan_isInvalid1788, %cusan_isInvalidLeft1790, !dbg !182
  %cusan_isInvalidFinal1792 = or i1 %cusan_isInvalid1791, %cusan_isInvalidPtr1766, !dbg !182
  %cusan_isInvalidOrEpoch1793 = or i1 %cusan_isInvalidFinal1792, %cusan_isEpochInvalidOrPtr1777, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1793, label %cusan_warn1794, label %mem.cont1795, !dbg !182, !prof !15

mem.cont1795:                                     ; preds = %cusan_warn1794, %mem.cont1764
  store i32 %277, ptr %cusan_rawPtr1768, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %279 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 13, i64 %154, !dbg !180
  %cusan_lowerV1796 = ptrtoint ptr %279 to i64, !dbg !180
  %280 = add i64 %cusan_lowerV1796, 4, !dbg !180
  %cusan_isInvalidRight1797 = icmp ugt i64 %280, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1798 = sub i64 %cusan_lowerV1796, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1799 = icmp slt i64 %cusan_accessOff1798, 0, !dbg !180
  %cusan_isInvalid1800 = or i1 %cusan_isInvalidRight1797, %cusan_isInvalidLeft1799, !dbg !180
  br i1 %cusan_isInvalid1800, label %cusan_warn1801, label %mem.cont1802, !dbg !180, !prof !15

mem.cont1802:                                     ; preds = %cusan_warn1801, %mem.cont1795
  %281 = load i32, ptr %279, align 4, !dbg !180, !tbaa !36
  %282 = getelementptr inbounds i32, ptr %1, i64 %116, !dbg !181
  %cusan_origPtrInt502 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt503 = ptrtoint ptr %282 to i64, !dbg !182
  %cusan_isLocalShifted504 = lshr i64 %cusan_origPtrInt502, 48, !dbg !182
  %cusan_isLocal505 = and i64 %cusan_isLocalShifted504, 1, !dbg !182
  %cusan_dynOff506 = mul i64 %cusan_isLocal505, 8, !dbg !182
  %cusan_dynOff507 = add i64 %cusan_dynOff506, 41, !dbg !182
  %cusan_tagPart508 = lshr i64 %cusan_origPtrInt502, %cusan_dynOff507, !dbg !182
  %cusan_tag509 = and i64 %cusan_tagPart508, 63, !dbg !182
  %cusan_shiftBaseSize510 = add i64 %cusan_tag509, 3, !dbg !182
  %cusan_leastBits511 = xor i64 %cusan_origPtrInt502, %cusan_gepPtrInt503, !dbg !182
  %cusan_isInvalid512 = lshr i64 %cusan_leastBits511, %cusan_shiftBaseSize510, !dbg !182
  %cusan_isInvalidCmp513 = icmp ugt i64 %cusan_isInvalid512, 0, !dbg !182
  %cusan_isInvalidZExt514 = zext i1 %cusan_isInvalidCmp513 to i64, !dbg !182
  %cusan_isInvalidShifted515 = shl i64 %cusan_isInvalidZExt514, 63, !dbg !182
  %cusan_newGEPInt516 = or i64 %cusan_gepPtrInt503, %cusan_isInvalidShifted515, !dbg !182
  %cusan_newGEP517 = inttoptr i64 %cusan_newGEPInt516 to ptr, !dbg !182
  %cusan_ptrInt1803 = ptrtoint ptr %cusan_newGEP517 to i64, !dbg !182
  %cusan_isInvalidPtr1804 = icmp uge i64 %cusan_ptrInt1803, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1805 = and i64 %cusan_ptrInt1803, -1152640029630136321, !dbg !182
  %cusan_rawPtr1806 = inttoptr i64 %cusan_rawPtrInt1805 to ptr, !dbg !182
  %cusan_isLocalShifted1807 = lshr i64 %cusan_ptrInt1803, 48, !dbg !182
  %cusan_isLocal1808 = and i64 %cusan_isLocalShifted1807, 1, !dbg !182
  %cusan_dynOff1809 = mul i64 %cusan_isLocal1808, 8, !dbg !182
  %cusan_dynOff1810 = add i64 %cusan_dynOff1809, 41, !dbg !182
  %cusan_ptrEpoch1811 = lshr i64 %cusan_ptrInt1803, 54, !dbg !182
  %cusan_ptrEpochCast1812 = trunc i64 %cusan_ptrEpoch1811 to i8, !dbg !182
  %cusan_isEpochInvalid1813 = icmp ugt i8 %cusan_ptrEpochCast1812, %cusan_epochRem, !dbg !182
  %cusan_isLocali11814 = trunc i64 %cusan_isLocal1808 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1815 = and i1 %cusan_isEpochInvalid1813, %cusan_isLocali11814, !dbg !182
  %cusan_tagPart1816 = lshr i64 %cusan_ptrInt1803, %cusan_dynOff1810, !dbg !182
  %cusan_tag1817 = and i64 %cusan_tagPart1816, 63, !dbg !182
  %cusan_alignMask1818 = shl i64 8, %cusan_tag1817, !dbg !182
  %cusan_alignMask1819 = sub i64 %cusan_alignMask1818, 1, !dbg !182
  %cusan_alignMask1820 = xor i64 %cusan_alignMask1819, -1, !dbg !182
  %cusan_alignedPtrInt1821 = and i64 %cusan_rawPtrInt1805, %cusan_alignMask1820, !dbg !182
  %cusan_alignedPtr1822 = inttoptr i64 %cusan_alignedPtrInt1821 to ptr, !dbg !182
  %cusan_exactSize1823 = load i64, ptr %cusan_alignedPtr1822, align 8, !dbg !182
  %cusan_bound1824 = add i64 %cusan_rawPtrInt1805, 4, !dbg !182
  %cusan_sizeBound1825 = add i64 %cusan_alignedPtrInt1821, %cusan_exactSize1823, !dbg !182
  %cusan_isInvalid1826 = icmp ugt i64 %cusan_bound1824, %cusan_sizeBound1825, !dbg !182
  %cusan_accessOff1827 = sub i64 %cusan_rawPtrInt1805, %cusan_alignedPtrInt1821, !dbg !182
  %cusan_isInvalidLeft1828 = icmp slt i64 %cusan_accessOff1827, 8, !dbg !182
  %cusan_isInvalid1829 = or i1 %cusan_isInvalid1826, %cusan_isInvalidLeft1828, !dbg !182
  %cusan_isInvalidFinal1830 = or i1 %cusan_isInvalid1829, %cusan_isInvalidPtr1804, !dbg !182
  %cusan_isInvalidOrEpoch1831 = or i1 %cusan_isInvalidFinal1830, %cusan_isEpochInvalidOrPtr1815, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1831, label %cusan_warn1832, label %mem.cont1833, !dbg !182, !prof !15

mem.cont1833:                                     ; preds = %cusan_warn1832, %mem.cont1802
  store i32 %281, ptr %cusan_rawPtr1806, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %283 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 14, i64 %154, !dbg !180
  %cusan_lowerV1834 = ptrtoint ptr %283 to i64, !dbg !180
  %284 = add i64 %cusan_lowerV1834, 4, !dbg !180
  %cusan_isInvalidRight1835 = icmp ugt i64 %284, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1836 = sub i64 %cusan_lowerV1834, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1837 = icmp slt i64 %cusan_accessOff1836, 0, !dbg !180
  %cusan_isInvalid1838 = or i1 %cusan_isInvalidRight1835, %cusan_isInvalidLeft1837, !dbg !180
  br i1 %cusan_isInvalid1838, label %cusan_warn1839, label %mem.cont1840, !dbg !180, !prof !15

mem.cont1840:                                     ; preds = %cusan_warn1839, %mem.cont1833
  %285 = load i32, ptr %283, align 4, !dbg !180, !tbaa !36
  %286 = getelementptr inbounds i32, ptr %1, i64 %123, !dbg !181
  %cusan_origPtrInt518 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt519 = ptrtoint ptr %286 to i64, !dbg !182
  %cusan_isLocalShifted520 = lshr i64 %cusan_origPtrInt518, 48, !dbg !182
  %cusan_isLocal521 = and i64 %cusan_isLocalShifted520, 1, !dbg !182
  %cusan_dynOff522 = mul i64 %cusan_isLocal521, 8, !dbg !182
  %cusan_dynOff523 = add i64 %cusan_dynOff522, 41, !dbg !182
  %cusan_tagPart524 = lshr i64 %cusan_origPtrInt518, %cusan_dynOff523, !dbg !182
  %cusan_tag525 = and i64 %cusan_tagPart524, 63, !dbg !182
  %cusan_shiftBaseSize526 = add i64 %cusan_tag525, 3, !dbg !182
  %cusan_leastBits527 = xor i64 %cusan_origPtrInt518, %cusan_gepPtrInt519, !dbg !182
  %cusan_isInvalid528 = lshr i64 %cusan_leastBits527, %cusan_shiftBaseSize526, !dbg !182
  %cusan_isInvalidCmp529 = icmp ugt i64 %cusan_isInvalid528, 0, !dbg !182
  %cusan_isInvalidZExt530 = zext i1 %cusan_isInvalidCmp529 to i64, !dbg !182
  %cusan_isInvalidShifted531 = shl i64 %cusan_isInvalidZExt530, 63, !dbg !182
  %cusan_newGEPInt532 = or i64 %cusan_gepPtrInt519, %cusan_isInvalidShifted531, !dbg !182
  %cusan_newGEP533 = inttoptr i64 %cusan_newGEPInt532 to ptr, !dbg !182
  %cusan_ptrInt1841 = ptrtoint ptr %cusan_newGEP533 to i64, !dbg !182
  %cusan_isInvalidPtr1842 = icmp uge i64 %cusan_ptrInt1841, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1843 = and i64 %cusan_ptrInt1841, -1152640029630136321, !dbg !182
  %cusan_rawPtr1844 = inttoptr i64 %cusan_rawPtrInt1843 to ptr, !dbg !182
  %cusan_isLocalShifted1845 = lshr i64 %cusan_ptrInt1841, 48, !dbg !182
  %cusan_isLocal1846 = and i64 %cusan_isLocalShifted1845, 1, !dbg !182
  %cusan_dynOff1847 = mul i64 %cusan_isLocal1846, 8, !dbg !182
  %cusan_dynOff1848 = add i64 %cusan_dynOff1847, 41, !dbg !182
  %cusan_ptrEpoch1849 = lshr i64 %cusan_ptrInt1841, 54, !dbg !182
  %cusan_ptrEpochCast1850 = trunc i64 %cusan_ptrEpoch1849 to i8, !dbg !182
  %cusan_isEpochInvalid1851 = icmp ugt i8 %cusan_ptrEpochCast1850, %cusan_epochRem, !dbg !182
  %cusan_isLocali11852 = trunc i64 %cusan_isLocal1846 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1853 = and i1 %cusan_isEpochInvalid1851, %cusan_isLocali11852, !dbg !182
  %cusan_tagPart1854 = lshr i64 %cusan_ptrInt1841, %cusan_dynOff1848, !dbg !182
  %cusan_tag1855 = and i64 %cusan_tagPart1854, 63, !dbg !182
  %cusan_alignMask1856 = shl i64 8, %cusan_tag1855, !dbg !182
  %cusan_alignMask1857 = sub i64 %cusan_alignMask1856, 1, !dbg !182
  %cusan_alignMask1858 = xor i64 %cusan_alignMask1857, -1, !dbg !182
  %cusan_alignedPtrInt1859 = and i64 %cusan_rawPtrInt1843, %cusan_alignMask1858, !dbg !182
  %cusan_alignedPtr1860 = inttoptr i64 %cusan_alignedPtrInt1859 to ptr, !dbg !182
  %cusan_exactSize1861 = load i64, ptr %cusan_alignedPtr1860, align 8, !dbg !182
  %cusan_bound1862 = add i64 %cusan_rawPtrInt1843, 4, !dbg !182
  %cusan_sizeBound1863 = add i64 %cusan_alignedPtrInt1859, %cusan_exactSize1861, !dbg !182
  %cusan_isInvalid1864 = icmp ugt i64 %cusan_bound1862, %cusan_sizeBound1863, !dbg !182
  %cusan_accessOff1865 = sub i64 %cusan_rawPtrInt1843, %cusan_alignedPtrInt1859, !dbg !182
  %cusan_isInvalidLeft1866 = icmp slt i64 %cusan_accessOff1865, 8, !dbg !182
  %cusan_isInvalid1867 = or i1 %cusan_isInvalid1864, %cusan_isInvalidLeft1866, !dbg !182
  %cusan_isInvalidFinal1868 = or i1 %cusan_isInvalid1867, %cusan_isInvalidPtr1842, !dbg !182
  %cusan_isInvalidOrEpoch1869 = or i1 %cusan_isInvalidFinal1868, %cusan_isEpochInvalidOrPtr1853, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1869, label %cusan_warn1870, label %mem.cont1871, !dbg !182, !prof !15

mem.cont1871:                                     ; preds = %cusan_warn1870, %mem.cont1840
  store i32 %285, ptr %cusan_rawPtr1844, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %287 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 15, i64 %154, !dbg !180
  %cusan_lowerV1872 = ptrtoint ptr %287 to i64, !dbg !180
  %288 = add i64 %cusan_lowerV1872, 4, !dbg !180
  %cusan_isInvalidRight1873 = icmp ugt i64 %288, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1874 = sub i64 %cusan_lowerV1872, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1875 = icmp slt i64 %cusan_accessOff1874, 0, !dbg !180
  %cusan_isInvalid1876 = or i1 %cusan_isInvalidRight1873, %cusan_isInvalidLeft1875, !dbg !180
  br i1 %cusan_isInvalid1876, label %cusan_warn1877, label %mem.cont1878, !dbg !180, !prof !15

mem.cont1878:                                     ; preds = %cusan_warn1877, %mem.cont1871
  %289 = load i32, ptr %287, align 4, !dbg !180, !tbaa !36
  %290 = getelementptr inbounds i32, ptr %1, i64 %130, !dbg !181
  %cusan_origPtrInt534 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt535 = ptrtoint ptr %290 to i64, !dbg !182
  %cusan_isLocalShifted536 = lshr i64 %cusan_origPtrInt534, 48, !dbg !182
  %cusan_isLocal537 = and i64 %cusan_isLocalShifted536, 1, !dbg !182
  %cusan_dynOff538 = mul i64 %cusan_isLocal537, 8, !dbg !182
  %cusan_dynOff539 = add i64 %cusan_dynOff538, 41, !dbg !182
  %cusan_tagPart540 = lshr i64 %cusan_origPtrInt534, %cusan_dynOff539, !dbg !182
  %cusan_tag541 = and i64 %cusan_tagPart540, 63, !dbg !182
  %cusan_shiftBaseSize542 = add i64 %cusan_tag541, 3, !dbg !182
  %cusan_leastBits543 = xor i64 %cusan_origPtrInt534, %cusan_gepPtrInt535, !dbg !182
  %cusan_isInvalid544 = lshr i64 %cusan_leastBits543, %cusan_shiftBaseSize542, !dbg !182
  %cusan_isInvalidCmp545 = icmp ugt i64 %cusan_isInvalid544, 0, !dbg !182
  %cusan_isInvalidZExt546 = zext i1 %cusan_isInvalidCmp545 to i64, !dbg !182
  %cusan_isInvalidShifted547 = shl i64 %cusan_isInvalidZExt546, 63, !dbg !182
  %cusan_newGEPInt548 = or i64 %cusan_gepPtrInt535, %cusan_isInvalidShifted547, !dbg !182
  %cusan_newGEP549 = inttoptr i64 %cusan_newGEPInt548 to ptr, !dbg !182
  %cusan_ptrInt1879 = ptrtoint ptr %cusan_newGEP549 to i64, !dbg !182
  %cusan_isInvalidPtr1880 = icmp uge i64 %cusan_ptrInt1879, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1881 = and i64 %cusan_ptrInt1879, -1152640029630136321, !dbg !182
  %cusan_rawPtr1882 = inttoptr i64 %cusan_rawPtrInt1881 to ptr, !dbg !182
  %cusan_isLocalShifted1883 = lshr i64 %cusan_ptrInt1879, 48, !dbg !182
  %cusan_isLocal1884 = and i64 %cusan_isLocalShifted1883, 1, !dbg !182
  %cusan_dynOff1885 = mul i64 %cusan_isLocal1884, 8, !dbg !182
  %cusan_dynOff1886 = add i64 %cusan_dynOff1885, 41, !dbg !182
  %cusan_ptrEpoch1887 = lshr i64 %cusan_ptrInt1879, 54, !dbg !182
  %cusan_ptrEpochCast1888 = trunc i64 %cusan_ptrEpoch1887 to i8, !dbg !182
  %cusan_isEpochInvalid1889 = icmp ugt i8 %cusan_ptrEpochCast1888, %cusan_epochRem, !dbg !182
  %cusan_isLocali11890 = trunc i64 %cusan_isLocal1884 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1891 = and i1 %cusan_isEpochInvalid1889, %cusan_isLocali11890, !dbg !182
  %cusan_tagPart1892 = lshr i64 %cusan_ptrInt1879, %cusan_dynOff1886, !dbg !182
  %cusan_tag1893 = and i64 %cusan_tagPart1892, 63, !dbg !182
  %cusan_alignMask1894 = shl i64 8, %cusan_tag1893, !dbg !182
  %cusan_alignMask1895 = sub i64 %cusan_alignMask1894, 1, !dbg !182
  %cusan_alignMask1896 = xor i64 %cusan_alignMask1895, -1, !dbg !182
  %cusan_alignedPtrInt1897 = and i64 %cusan_rawPtrInt1881, %cusan_alignMask1896, !dbg !182
  %cusan_alignedPtr1898 = inttoptr i64 %cusan_alignedPtrInt1897 to ptr, !dbg !182
  %cusan_exactSize1899 = load i64, ptr %cusan_alignedPtr1898, align 8, !dbg !182
  %cusan_bound1900 = add i64 %cusan_rawPtrInt1881, 4, !dbg !182
  %cusan_sizeBound1901 = add i64 %cusan_alignedPtrInt1897, %cusan_exactSize1899, !dbg !182
  %cusan_isInvalid1902 = icmp ugt i64 %cusan_bound1900, %cusan_sizeBound1901, !dbg !182
  %cusan_accessOff1903 = sub i64 %cusan_rawPtrInt1881, %cusan_alignedPtrInt1897, !dbg !182
  %cusan_isInvalidLeft1904 = icmp slt i64 %cusan_accessOff1903, 8, !dbg !182
  %cusan_isInvalid1905 = or i1 %cusan_isInvalid1902, %cusan_isInvalidLeft1904, !dbg !182
  %cusan_isInvalidFinal1906 = or i1 %cusan_isInvalid1905, %cusan_isInvalidPtr1880, !dbg !182
  %cusan_isInvalidOrEpoch1907 = or i1 %cusan_isInvalidFinal1906, %cusan_isEpochInvalidOrPtr1891, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1907, label %cusan_warn1908, label %mem.cont1909, !dbg !182, !prof !15

mem.cont1909:                                     ; preds = %cusan_warn1908, %mem.cont1878
  store i32 %289, ptr %cusan_rawPtr1882, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  %291 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 16, i64 %154, !dbg !180
  %cusan_lowerV1910 = ptrtoint ptr %291 to i64, !dbg !180
  %292 = add i64 %cusan_lowerV1910, 4, !dbg !180
  %cusan_isInvalidRight1911 = icmp ugt i64 %292, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), i64 1156), !dbg !180
  %cusan_accessOff1912 = sub i64 %cusan_lowerV1910, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr) to i64), !dbg !180
  %cusan_isInvalidLeft1913 = icmp slt i64 %cusan_accessOff1912, 0, !dbg !180
  %cusan_isInvalid1914 = or i1 %cusan_isInvalidRight1911, %cusan_isInvalidLeft1913, !dbg !180
  br i1 %cusan_isInvalid1914, label %cusan_warn1915, label %mem.cont1916, !dbg !180, !prof !15

mem.cont1916:                                     ; preds = %cusan_warn1915, %mem.cont1909
  %293 = load i32, ptr %291, align 4, !dbg !180, !tbaa !36
  %294 = getelementptr inbounds i32, ptr %1, i64 %137, !dbg !181
  %cusan_origPtrInt550 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt551 = ptrtoint ptr %294 to i64, !dbg !182
  %cusan_isLocalShifted552 = lshr i64 %cusan_origPtrInt550, 48, !dbg !182
  %cusan_isLocal553 = and i64 %cusan_isLocalShifted552, 1, !dbg !182
  %cusan_dynOff554 = mul i64 %cusan_isLocal553, 8, !dbg !182
  %cusan_dynOff555 = add i64 %cusan_dynOff554, 41, !dbg !182
  %cusan_tagPart556 = lshr i64 %cusan_origPtrInt550, %cusan_dynOff555, !dbg !182
  %cusan_tag557 = and i64 %cusan_tagPart556, 63, !dbg !182
  %cusan_shiftBaseSize558 = add i64 %cusan_tag557, 3, !dbg !182
  %cusan_leastBits559 = xor i64 %cusan_origPtrInt550, %cusan_gepPtrInt551, !dbg !182
  %cusan_isInvalid560 = lshr i64 %cusan_leastBits559, %cusan_shiftBaseSize558, !dbg !182
  %cusan_isInvalidCmp561 = icmp ugt i64 %cusan_isInvalid560, 0, !dbg !182
  %cusan_isInvalidZExt562 = zext i1 %cusan_isInvalidCmp561 to i64, !dbg !182
  %cusan_isInvalidShifted563 = shl i64 %cusan_isInvalidZExt562, 63, !dbg !182
  %cusan_newGEPInt564 = or i64 %cusan_gepPtrInt551, %cusan_isInvalidShifted563, !dbg !182
  %cusan_newGEP565 = inttoptr i64 %cusan_newGEPInt564 to ptr, !dbg !182
  %cusan_ptrInt1917 = ptrtoint ptr %cusan_newGEP565 to i64, !dbg !182
  %cusan_isInvalidPtr1918 = icmp uge i64 %cusan_ptrInt1917, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt1919 = and i64 %cusan_ptrInt1917, -1152640029630136321, !dbg !182
  %cusan_rawPtr1920 = inttoptr i64 %cusan_rawPtrInt1919 to ptr, !dbg !182
  %cusan_isLocalShifted1921 = lshr i64 %cusan_ptrInt1917, 48, !dbg !182
  %cusan_isLocal1922 = and i64 %cusan_isLocalShifted1921, 1, !dbg !182
  %cusan_dynOff1923 = mul i64 %cusan_isLocal1922, 8, !dbg !182
  %cusan_dynOff1924 = add i64 %cusan_dynOff1923, 41, !dbg !182
  %cusan_ptrEpoch1925 = lshr i64 %cusan_ptrInt1917, 54, !dbg !182
  %cusan_ptrEpochCast1926 = trunc i64 %cusan_ptrEpoch1925 to i8, !dbg !182
  %cusan_isEpochInvalid1927 = icmp ugt i8 %cusan_ptrEpochCast1926, %cusan_epochRem, !dbg !182
  %cusan_isLocali11928 = trunc i64 %cusan_isLocal1922 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr1929 = and i1 %cusan_isEpochInvalid1927, %cusan_isLocali11928, !dbg !182
  %cusan_tagPart1930 = lshr i64 %cusan_ptrInt1917, %cusan_dynOff1924, !dbg !182
  %cusan_tag1931 = and i64 %cusan_tagPart1930, 63, !dbg !182
  %cusan_alignMask1932 = shl i64 8, %cusan_tag1931, !dbg !182
  %cusan_alignMask1933 = sub i64 %cusan_alignMask1932, 1, !dbg !182
  %cusan_alignMask1934 = xor i64 %cusan_alignMask1933, -1, !dbg !182
  %cusan_alignedPtrInt1935 = and i64 %cusan_rawPtrInt1919, %cusan_alignMask1934, !dbg !182
  %cusan_alignedPtr1936 = inttoptr i64 %cusan_alignedPtrInt1935 to ptr, !dbg !182
  %cusan_exactSize1937 = load i64, ptr %cusan_alignedPtr1936, align 8, !dbg !182
  %cusan_bound1938 = add i64 %cusan_rawPtrInt1919, 4, !dbg !182
  %cusan_sizeBound1939 = add i64 %cusan_alignedPtrInt1935, %cusan_exactSize1937, !dbg !182
  %cusan_isInvalid1940 = icmp ugt i64 %cusan_bound1938, %cusan_sizeBound1939, !dbg !182
  %cusan_accessOff1941 = sub i64 %cusan_rawPtrInt1919, %cusan_alignedPtrInt1935, !dbg !182
  %cusan_isInvalidLeft1942 = icmp slt i64 %cusan_accessOff1941, 8, !dbg !182
  %cusan_isInvalid1943 = or i1 %cusan_isInvalid1940, %cusan_isInvalidLeft1942, !dbg !182
  %cusan_isInvalidFinal1944 = or i1 %cusan_isInvalid1943, %cusan_isInvalidPtr1918, !dbg !182
  %cusan_isInvalidOrEpoch1945 = or i1 %cusan_isInvalidFinal1944, %cusan_isEpochInvalidOrPtr1929, !dbg !182
  br i1 %cusan_isInvalidOrEpoch1945, label %cusan_warn1946, label %mem.cont1947, !dbg !182, !prof !15

mem.cont1947:                                     ; preds = %cusan_warn1946, %mem.cont1916
  store i32 %293, ptr %cusan_rawPtr1920, align 4, !dbg !182, !tbaa !36, !cusan_instrumented !14
  ret void, !dbg !183

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !105, !cusan_instrumented !14
  br label %mem.cont, !dbg !105

cusan_warn579:                                    ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont580, !dbg !119

cusan_warn586:                                    ; preds = %mem.cont580
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont587, !dbg !121

cusan_warn617:                                    ; preds = %mem.cont587
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont618, !dbg !119

cusan_warn624:                                    ; preds = %mem.cont618
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont625, !dbg !121

cusan_warn655:                                    ; preds = %mem.cont625
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont656, !dbg !119

cusan_warn662:                                    ; preds = %mem.cont656
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont663, !dbg !121

cusan_warn693:                                    ; preds = %mem.cont663
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont694, !dbg !119

cusan_warn700:                                    ; preds = %mem.cont694
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont701, !dbg !121

cusan_warn731:                                    ; preds = %mem.cont701
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont732, !dbg !119

cusan_warn738:                                    ; preds = %mem.cont732
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont739, !dbg !121

cusan_warn769:                                    ; preds = %mem.cont739
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont770, !dbg !119

cusan_warn776:                                    ; preds = %mem.cont770
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont777, !dbg !121

cusan_warn807:                                    ; preds = %mem.cont777
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont808, !dbg !119

cusan_warn814:                                    ; preds = %mem.cont808
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont815, !dbg !121

cusan_warn845:                                    ; preds = %mem.cont815
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont846, !dbg !119

cusan_warn852:                                    ; preds = %mem.cont846
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont853, !dbg !121

cusan_warn883:                                    ; preds = %mem.cont853
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont884, !dbg !119

cusan_warn890:                                    ; preds = %mem.cont884
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont891, !dbg !121

cusan_warn921:                                    ; preds = %mem.cont891
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont922, !dbg !119

cusan_warn928:                                    ; preds = %mem.cont922
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont929, !dbg !121

cusan_warn959:                                    ; preds = %mem.cont929
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont960, !dbg !119

cusan_warn966:                                    ; preds = %mem.cont960
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont967, !dbg !121

cusan_warn997:                                    ; preds = %mem.cont967
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont998, !dbg !119

cusan_warn1004:                                   ; preds = %mem.cont998
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont1005, !dbg !121

cusan_warn1035:                                   ; preds = %mem.cont1005
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont1036, !dbg !119

cusan_warn1042:                                   ; preds = %mem.cont1036
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont1043, !dbg !121

cusan_warn1073:                                   ; preds = %mem.cont1043
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont1074, !dbg !119

cusan_warn1080:                                   ; preds = %mem.cont1074
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont1081, !dbg !121

cusan_warn1111:                                   ; preds = %mem.cont1081
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont1112, !dbg !119

cusan_warn1118:                                   ; preds = %mem.cont1112
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont1119, !dbg !121

cusan_warn1149:                                   ; preds = %mem.cont1119
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont1150, !dbg !119

cusan_warn1156:                                   ; preds = %mem.cont1150
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont1157, !dbg !121

cusan_warn1187:                                   ; preds = %143
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !126, !cusan_instrumented !14
  br label %mem.cont1188, !dbg !126

cusan_warn1192:                                   ; preds = %mem.cont1188
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !127, !cusan_instrumented !14
  br label %mem.cont1193, !dbg !127

cusan_warn1223:                                   ; preds = %147
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !131, !cusan_instrumented !14
  br label %mem.cont1224, !dbg !131

cusan_warn1230:                                   ; preds = %mem.cont1224
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !133, !cusan_instrumented !14
  br label %mem.cont1231, !dbg !133

cusan_warn1261:                                   ; preds = %mem.cont1231
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !135, !cusan_instrumented !14
  br label %mem.cont1262, !dbg !135

cusan_warn1268:                                   ; preds = %mem.cont1262
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !137, !cusan_instrumented !14
  br label %mem.cont1269, !dbg !137

cusan_warn1275:                                   ; preds = %173
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !144, !cusan_instrumented !14
  br label %mem.cont1276, !dbg !144

cusan_warn1282:                                   ; preds = %mem.cont1276
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !14
  br label %mem.cont1283, !dbg !145

cusan_warn1289:                                   ; preds = %mem.cont1283
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !147, !cusan_instrumented !14
  br label %mem.cont1290, !dbg !147

cusan_warn1296:                                   ; preds = %mem.cont1290
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !149, !cusan_instrumented !14
  br label %mem.cont1297, !dbg !149

cusan_warn1303:                                   ; preds = %mem.cont1297
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !154, !cusan_instrumented !14
  br label %mem.cont1304, !dbg !154

cusan_warn1310:                                   ; preds = %203
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !163, !cusan_instrumented !14
  br label %mem.cont1311, !dbg !163

cusan_warn1317:                                   ; preds = %mem.cont1311
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !164, !cusan_instrumented !14
  br label %mem.cont1318, !dbg !164

cusan_warn1324:                                   ; preds = %mem.cont1318
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !166, !cusan_instrumented !14
  br label %mem.cont1325, !dbg !166

cusan_warn1331:                                   ; preds = %mem.cont1325
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !168, !cusan_instrumented !14
  br label %mem.cont1332, !dbg !168

cusan_warn1338:                                   ; preds = %mem.cont1332
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !173, !cusan_instrumented !14
  br label %mem.cont1339, !dbg !173

cusan_warn1345:                                   ; preds = %230
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1346, !dbg !180

cusan_warn1376:                                   ; preds = %mem.cont1346
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1377, !dbg !182

cusan_warn1383:                                   ; preds = %mem.cont1377
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1384, !dbg !180

cusan_warn1414:                                   ; preds = %mem.cont1384
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1415, !dbg !182

cusan_warn1421:                                   ; preds = %mem.cont1415
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1422, !dbg !180

cusan_warn1452:                                   ; preds = %mem.cont1422
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1453, !dbg !182

cusan_warn1459:                                   ; preds = %mem.cont1453
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1460, !dbg !180

cusan_warn1490:                                   ; preds = %mem.cont1460
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1491, !dbg !182

cusan_warn1497:                                   ; preds = %mem.cont1491
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1498, !dbg !180

cusan_warn1528:                                   ; preds = %mem.cont1498
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1529, !dbg !182

cusan_warn1535:                                   ; preds = %mem.cont1529
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1536, !dbg !180

cusan_warn1566:                                   ; preds = %mem.cont1536
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1567, !dbg !182

cusan_warn1573:                                   ; preds = %mem.cont1567
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1574, !dbg !180

cusan_warn1604:                                   ; preds = %mem.cont1574
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1605, !dbg !182

cusan_warn1611:                                   ; preds = %mem.cont1605
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1612, !dbg !180

cusan_warn1642:                                   ; preds = %mem.cont1612
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1643, !dbg !182

cusan_warn1649:                                   ; preds = %mem.cont1643
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1650, !dbg !180

cusan_warn1680:                                   ; preds = %mem.cont1650
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1681, !dbg !182

cusan_warn1687:                                   ; preds = %mem.cont1681
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1688, !dbg !180

cusan_warn1718:                                   ; preds = %mem.cont1688
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1719, !dbg !182

cusan_warn1725:                                   ; preds = %mem.cont1719
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1726, !dbg !180

cusan_warn1756:                                   ; preds = %mem.cont1726
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1757, !dbg !182

cusan_warn1763:                                   ; preds = %mem.cont1757
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1764, !dbg !180

cusan_warn1794:                                   ; preds = %mem.cont1764
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1795, !dbg !182

cusan_warn1801:                                   ; preds = %mem.cont1795
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1802, !dbg !180

cusan_warn1832:                                   ; preds = %mem.cont1802
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1833, !dbg !182

cusan_warn1839:                                   ; preds = %mem.cont1833
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1840, !dbg !180

cusan_warn1870:                                   ; preds = %mem.cont1840
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1871, !dbg !182

cusan_warn1877:                                   ; preds = %mem.cont1871
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1878, !dbg !180

cusan_warn1908:                                   ; preds = %mem.cont1878
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1909, !dbg !182

cusan_warn1915:                                   ; preds = %mem.cont1909
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont1916, !dbg !180

cusan_warn1946:                                   ; preds = %mem.cont1916
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont1947, !dbg !182
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #3

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #4 {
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
define void @cusan_dummy_warning() local_unnamed_addr #4 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #5

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #1 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { alwaysinline }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "needle.cu", directory: "/home/john/nvidia/rodinia/cuda/nw")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "maximum", scope: !12, file: !12, line: 9, type: !13, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "./needle_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/nw")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !{!"branch_weights", i32 0, i32 1}
!16 = !DILocation(line: 19, column: 7, scope: !11)
!17 = !DILocation(line: 24, column: 1, scope: !11)
!18 = distinct !DISubprogram(name: "needle_cuda_shared_1", scope: !12, file: !12, line: 27, type: !13, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!19 = !DILocation(line: 66, column: 3, scope: !20, inlinedAt: !22)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !21, file: !21, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!22 = distinct !DILocation(line: 34, column: 12, scope: !18)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !21, file: !21, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 35, column: 12, scope: !18)
!26 = !DILocation(line: 38, column: 25, scope: !18)
!27 = !DILocation(line: 40, column: 22, scope: !18)
!28 = !DILocation(line: 40, column: 35, scope: !18)
!29 = !DILocation(line: 40, column: 60, scope: !18)
!30 = !DILocation(line: 40, column: 47, scope: !18)
!31 = !DILocation(line: 40, column: 72, scope: !18)
!32 = !DILocation(line: 40, column: 86, scope: !18)
!33 = !DILocation(line: 40, column: 77, scope: !18)
!34 = !DILocation(line: 48, column: 11, scope: !18)
!35 = !DILocation(line: 49, column: 19, scope: !18)
!36 = !{!37, !37, i64 0}
!37 = !{!"int", !38, i64 0}
!38 = !{!"omnipotent char", !39, i64 0}
!39 = !{!"Simple C++ TBAA"}
!40 = !DILocation(line: 49, column: 17, scope: !18)
!41 = !DILocation(line: 49, column: 5, scope: !18)
!42 = !DILocation(line: 53, column: 17, scope: !18)
!43 = !DILocation(line: 53, column: 3, scope: !18)
!44 = !DILocation(line: 53, column: 15, scope: !18)
!45 = !DILocation(line: 53, column: 34, scope: !18)
!46 = !DILocation(line: 53, column: 41, scope: !18)
!47 = !DILocation(line: 55, column: 3, scope: !18)
!48 = !DILocation(line: 42, column: 74, scope: !18)
!49 = !DILocation(line: 57, column: 41, scope: !18)
!50 = !DILocation(line: 57, column: 21, scope: !18)
!51 = !DILocation(line: 57, column: 3, scope: !18)
!52 = !DILocation(line: 57, column: 19, scope: !18)
!53 = !DILocation(line: 59, column: 3, scope: !18)
!54 = !DILocation(line: 61, column: 21, scope: !18)
!55 = !DILocation(line: 61, column: 3, scope: !18)
!56 = !DILocation(line: 61, column: 19, scope: !18)
!57 = !DILocation(line: 63, column: 3, scope: !18)
!58 = !DILocation(line: 66, column: 3, scope: !18)
!59 = !DILocation(line: 85, column: 2, scope: !18)
!60 = !DILocation(line: 68, column: 12, scope: !18)
!61 = !DILocation(line: 71, column: 24, scope: !18)
!62 = !DILocation(line: 71, column: 29, scope: !18)
!63 = !DILocation(line: 73, column: 49, scope: !18)
!64 = !DILocation(line: 73, column: 82, scope: !18)
!65 = !DILocation(line: 73, column: 80, scope: !18)
!66 = !DILocation(line: 74, column: 43, scope: !18)
!67 = !DILocation(line: 74, column: 73, scope: !18)
!68 = !DILocation(line: 75, column: 13, scope: !18)
!69 = !DILocation(line: 75, column: 43, scope: !18)
!70 = !DILocation(line: 19, column: 7, scope: !11, inlinedAt: !71)
!71 = distinct !DILocation(line: 73, column: 40, scope: !18)
!72 = !DILocation(line: 73, column: 11, scope: !18)
!73 = !DILocation(line: 73, column: 38, scope: !18)
!74 = !DILocation(line: 79, column: 4, scope: !18)
!75 = !DILocation(line: 81, column: 4, scope: !18)
!76 = !DILocation(line: 66, column: 38, scope: !18)
!77 = !DILocation(line: 66, column: 22, scope: !18)
!78 = distinct !{!78, !58, !79, !80}
!79 = !DILocation(line: 83, column: 5, scope: !18)
!80 = !{!"llvm.loop.mustprogress"}
!81 = !DILocation(line: 87, column: 12, scope: !18)
!82 = !DILocation(line: 89, column: 38, scope: !18)
!83 = !DILocation(line: 92, column: 49, scope: !18)
!84 = !DILocation(line: 92, column: 82, scope: !18)
!85 = !DILocation(line: 92, column: 80, scope: !18)
!86 = !DILocation(line: 93, column: 43, scope: !18)
!87 = !DILocation(line: 93, column: 73, scope: !18)
!88 = !DILocation(line: 94, column: 13, scope: !18)
!89 = !DILocation(line: 94, column: 43, scope: !18)
!90 = !DILocation(line: 19, column: 7, scope: !11, inlinedAt: !91)
!91 = distinct !DILocation(line: 92, column: 40, scope: !18)
!92 = !DILocation(line: 92, column: 11, scope: !18)
!93 = !DILocation(line: 92, column: 38, scope: !18)
!94 = !DILocation(line: 96, column: 4, scope: !18)
!95 = !DILocation(line: 98, column: 4, scope: !18)
!96 = !DILocation(line: 85, column: 41, scope: !18)
!97 = !DILocation(line: 85, column: 34, scope: !18)
!98 = distinct !{!98, !59, !99, !80}
!99 = !DILocation(line: 99, column: 3, scope: !18)
!100 = !DILocation(line: 102, column: 36, scope: !18)
!101 = !DILocation(line: 102, column: 3, scope: !18)
!102 = !DILocation(line: 102, column: 34, scope: !18)
!103 = !DILocation(line: 104, column: 1, scope: !18)
!104 = distinct !DISubprogram(name: "needle_cuda_shared_2", scope: !12, file: !12, line: 108, type: !13, scopeLine: 115, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!105 = !DILocation(line: 66, column: 3, scope: !20, inlinedAt: !106)
!106 = distinct !DILocation(line: 117, column: 12, scope: !104)
!107 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !108)
!108 = distinct !DILocation(line: 118, column: 12, scope: !104)
!109 = !DILocation(line: 120, column: 22, scope: !104)
!110 = !DILocation(line: 120, column: 36, scope: !104)
!111 = !DILocation(line: 121, column: 36, scope: !104)
!112 = !DILocation(line: 123, column: 22, scope: !104)
!113 = !DILocation(line: 123, column: 35, scope: !104)
!114 = !DILocation(line: 123, column: 60, scope: !104)
!115 = !DILocation(line: 123, column: 47, scope: !104)
!116 = !DILocation(line: 123, column: 72, scope: !104)
!117 = !DILocation(line: 123, column: 86, scope: !104)
!118 = !DILocation(line: 123, column: 77, scope: !104)
!119 = !DILocation(line: 132, column: 17, scope: !104)
!120 = !DILocation(line: 132, column: 3, scope: !104)
!121 = !DILocation(line: 132, column: 15, scope: !104)
!122 = !DILocation(line: 132, column: 34, scope: !104)
!123 = !DILocation(line: 132, column: 41, scope: !104)
!124 = !DILocation(line: 134, column: 3, scope: !104)
!125 = !DILocation(line: 136, column: 11, scope: !104)
!126 = !DILocation(line: 137, column: 19, scope: !104)
!127 = !DILocation(line: 137, column: 17, scope: !104)
!128 = !DILocation(line: 137, column: 5, scope: !104)
!129 = !DILocation(line: 125, column: 74, scope: !104)
!130 = !DILocation(line: 140, column: 41, scope: !104)
!131 = !DILocation(line: 140, column: 21, scope: !104)
!132 = !DILocation(line: 140, column: 3, scope: !104)
!133 = !DILocation(line: 140, column: 19, scope: !104)
!134 = !DILocation(line: 142, column: 3, scope: !104)
!135 = !DILocation(line: 144, column: 21, scope: !104)
!136 = !DILocation(line: 144, column: 3, scope: !104)
!137 = !DILocation(line: 144, column: 19, scope: !104)
!138 = !DILocation(line: 146, column: 3, scope: !104)
!139 = !DILocation(line: 149, column: 3, scope: !104)
!140 = !DILocation(line: 167, column: 2, scope: !104)
!141 = !DILocation(line: 151, column: 12, scope: !104)
!142 = !DILocation(line: 154, column: 24, scope: !104)
!143 = !DILocation(line: 154, column: 29, scope: !104)
!144 = !DILocation(line: 156, column: 49, scope: !104)
!145 = !DILocation(line: 156, column: 82, scope: !104)
!146 = !DILocation(line: 156, column: 80, scope: !104)
!147 = !DILocation(line: 157, column: 43, scope: !104)
!148 = !DILocation(line: 157, column: 73, scope: !104)
!149 = !DILocation(line: 158, column: 13, scope: !104)
!150 = !DILocation(line: 158, column: 43, scope: !104)
!151 = !DILocation(line: 19, column: 7, scope: !11, inlinedAt: !152)
!152 = distinct !DILocation(line: 156, column: 40, scope: !104)
!153 = !DILocation(line: 156, column: 11, scope: !104)
!154 = !DILocation(line: 156, column: 38, scope: !104)
!155 = !DILocation(line: 160, column: 4, scope: !104)
!156 = !DILocation(line: 162, column: 4, scope: !104)
!157 = !DILocation(line: 149, column: 38, scope: !104)
!158 = !DILocation(line: 149, column: 22, scope: !104)
!159 = distinct !{!159, !139, !160, !80}
!160 = !DILocation(line: 164, column: 5, scope: !104)
!161 = !DILocation(line: 169, column: 12, scope: !104)
!162 = !DILocation(line: 171, column: 38, scope: !104)
!163 = !DILocation(line: 174, column: 49, scope: !104)
!164 = !DILocation(line: 174, column: 82, scope: !104)
!165 = !DILocation(line: 174, column: 80, scope: !104)
!166 = !DILocation(line: 175, column: 43, scope: !104)
!167 = !DILocation(line: 175, column: 73, scope: !104)
!168 = !DILocation(line: 176, column: 13, scope: !104)
!169 = !DILocation(line: 176, column: 43, scope: !104)
!170 = !DILocation(line: 19, column: 7, scope: !11, inlinedAt: !171)
!171 = distinct !DILocation(line: 174, column: 40, scope: !104)
!172 = !DILocation(line: 174, column: 11, scope: !104)
!173 = !DILocation(line: 174, column: 38, scope: !104)
!174 = !DILocation(line: 179, column: 4, scope: !104)
!175 = !DILocation(line: 181, column: 4, scope: !104)
!176 = !DILocation(line: 167, column: 41, scope: !104)
!177 = !DILocation(line: 167, column: 34, scope: !104)
!178 = distinct !{!178, !140, !179, !80}
!179 = !DILocation(line: 182, column: 3, scope: !104)
!180 = !DILocation(line: 186, column: 36, scope: !104)
!181 = !DILocation(line: 186, column: 3, scope: !104)
!182 = !DILocation(line: 186, column: 34, scope: !104)
!183 = !DILocation(line: 188, column: 1, scope: !104)
