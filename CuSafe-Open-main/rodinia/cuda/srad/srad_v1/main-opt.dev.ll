; ModuleID = 'main.dev.ll'
source_filename = "main.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ6reduceliiPfS_E6d_psum = internal unnamed_addr addrspace(3) global [512 x float] undef, align 4
@_ZZ6reduceliiPfS_E7d_psum2 = internal unnamed_addr addrspace(3) global [512 x float] undef, align 4
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z7extractlPf(i64 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !11 {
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
  %3 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !15
  %4 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !15
  %5 = add i32 %4, %3, !dbg !15
  %6 = add i32 %cusan_tid_x, %5, !dbg !15
  %7 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !15
  %8 = mul i32 %cusan_blk_z, %7, !dbg !15
  %9 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !15
  %10 = add i32 %9, %8, !dbg !15
  %11 = add i32 %cusan_blk_x, %10, !dbg !15
  %12 = mul i32 %11, %blockSize, !dbg !15
  %13 = add i32 %6, %12, !dbg !15
  %cusan_epochIdx = urem i32 %13, 524288, !dbg !15
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !15
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !15
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !15
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !15
  %14 = add i64 %cusan_lowerV, 1, !dbg !15
  %cusan_isInvalidRight = icmp ugt i64 %14, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !15
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !15
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !15
  %cusan_isInvalid2 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !15
  br i1 %cusan_isInvalid2, label %cusan_warn, label %mem.cont, !dbg !15, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %2
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !15
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !15
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !20
  %17 = shl nsw i32 %15, 9, !dbg !23
  %18 = add nuw nsw i32 %17, %16, !dbg !24
  %19 = zext nneg i32 %18 to i64, !dbg !25
  %20 = icmp sgt i64 %0, %19, !dbg !26
  br i1 %20, label %21, label %37, !dbg !26

21:                                               ; preds = %mem.cont
  %22 = getelementptr inbounds nuw float, ptr %1, i64 %19, !dbg !27
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !27
  %cusan_gepPtrInt = ptrtoint ptr %22 to i64, !dbg !27
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !27
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !27
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !27
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !27
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !27
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !27
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !27
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !27
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !27
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !27
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !27
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !27
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !27
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !27
  %cusan_ptrInt = ptrtoint ptr %22 to i64, !dbg !27
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !27
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !27
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !27
  %cusan_isLocalShifted3 = lshr i64 %cusan_ptrInt, 48, !dbg !27
  %cusan_isLocal4 = and i64 %cusan_isLocalShifted3, 1, !dbg !27
  %cusan_dynOff5 = mul i64 %cusan_isLocal4, 8, !dbg !27
  %cusan_dynOff6 = add i64 %cusan_dynOff5, 41, !dbg !27
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !27
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !27
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !27
  %cusan_isLocali1 = trunc i64 %cusan_isLocal4 to i1, !dbg !27
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !27
  %cusan_tagPart7 = lshr i64 %cusan_ptrInt, %cusan_dynOff6, !dbg !27
  %cusan_tag8 = and i64 %cusan_tagPart7, 63, !dbg !27
  %cusan_alignMask = shl i64 8, %cusan_tag8, !dbg !27
  %cusan_alignMask9 = sub i64 %cusan_alignMask, 1, !dbg !27
  %cusan_alignMask10 = xor i64 %cusan_alignMask9, -1, !dbg !27
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask10, !dbg !27
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !27
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !27
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !27
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !27
  %cusan_isInvalid11 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !27
  %cusan_accessOff12 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !27
  %cusan_isInvalidLeft13 = icmp slt i64 %cusan_accessOff12, 8, !dbg !27
  %cusan_isInvalid14 = or i1 %cusan_isInvalid11, %cusan_isInvalidLeft13, !dbg !27
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid14, %cusan_isInvalidPtr, !dbg !27
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !27
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn15, label %mem.cont16, !dbg !27, !prof !19

mem.cont16:                                       ; preds = %cusan_warn15, %21
  %23 = load float, ptr %cusan_rawPtr, align 4, !dbg !27, !tbaa !28, !cusan_instrumented !14
  %24 = fdiv contract float %23, 2.550000e+02, !dbg !32
  %25 = tail call float @llvm.fma.f32(float %24, float 0x3F777313A0000000, float 5.000000e-01), !dbg !33
  %26 = tail call float @llvm.nvvm.saturate.f(float %25) #7, !dbg !33
  %27 = tail call float @llvm.nvvm.fma.rm.f(float %26, float 2.520000e+02, float 0x4168000020000000) #7, !dbg !33
  %28 = fadd float %27, 0xC168000FE0000000, !dbg !33
  %29 = fneg float %28, !dbg !33
  %30 = tail call float @llvm.fma.f32(float %24, float 0x3FF7154760000000, float %29), !dbg !33
  %31 = tail call float @llvm.fma.f32(float %24, float 0x3E54AE0C00000000, float %30), !dbg !33
  %32 = bitcast float %27 to i32, !dbg !33
  %33 = shl i32 %32, 23, !dbg !33
  %34 = bitcast i32 %33 to float, !dbg !33
  %35 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %31) #7, !dbg !33
  %36 = fmul float %35, %34, !dbg !33
  %cusan_ptrInt17 = ptrtoint ptr %cusan_newGEP to i64, !dbg !40
  %cusan_isInvalidPtr18 = icmp uge i64 %cusan_ptrInt17, -9223372036854775808, !dbg !40
  %cusan_rawPtrInt19 = and i64 %cusan_ptrInt17, -1152640029630136321, !dbg !40
  %cusan_rawPtr20 = inttoptr i64 %cusan_rawPtrInt19 to ptr, !dbg !40
  %cusan_isLocalShifted21 = lshr i64 %cusan_ptrInt17, 48, !dbg !40
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !40
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !40
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !40
  %cusan_ptrEpoch25 = lshr i64 %cusan_ptrInt17, 54, !dbg !40
  %cusan_ptrEpochCast26 = trunc i64 %cusan_ptrEpoch25 to i8, !dbg !40
  %cusan_isEpochInvalid27 = icmp ugt i8 %cusan_ptrEpochCast26, %cusan_epochRem, !dbg !40
  %cusan_isLocali128 = trunc i64 %cusan_isLocal22 to i1, !dbg !40
  %cusan_isEpochInvalidOrPtr29 = and i1 %cusan_isEpochInvalid27, %cusan_isLocali128, !dbg !40
  %cusan_tagPart30 = lshr i64 %cusan_ptrInt17, %cusan_dynOff24, !dbg !40
  %cusan_tag31 = and i64 %cusan_tagPart30, 63, !dbg !40
  %cusan_alignMask32 = shl i64 8, %cusan_tag31, !dbg !40
  %cusan_alignMask33 = sub i64 %cusan_alignMask32, 1, !dbg !40
  %cusan_alignMask34 = xor i64 %cusan_alignMask33, -1, !dbg !40
  %cusan_alignedPtrInt35 = and i64 %cusan_rawPtrInt19, %cusan_alignMask34, !dbg !40
  %cusan_alignedPtr36 = inttoptr i64 %cusan_alignedPtrInt35 to ptr, !dbg !40
  %cusan_exactSize37 = load i64, ptr %cusan_alignedPtr36, align 8, !dbg !40
  %cusan_bound38 = add i64 %cusan_rawPtrInt19, 4, !dbg !40
  %cusan_sizeBound39 = add i64 %cusan_alignedPtrInt35, %cusan_exactSize37, !dbg !40
  %cusan_isInvalid40 = icmp ugt i64 %cusan_bound38, %cusan_sizeBound39, !dbg !40
  %cusan_accessOff41 = sub i64 %cusan_rawPtrInt19, %cusan_alignedPtrInt35, !dbg !40
  %cusan_isInvalidLeft42 = icmp slt i64 %cusan_accessOff41, 8, !dbg !40
  %cusan_isInvalid43 = or i1 %cusan_isInvalid40, %cusan_isInvalidLeft42, !dbg !40
  %cusan_isInvalidFinal44 = or i1 %cusan_isInvalid43, %cusan_isInvalidPtr18, !dbg !40
  %cusan_isInvalidOrEpoch45 = or i1 %cusan_isInvalidFinal44, %cusan_isEpochInvalidOrPtr29, !dbg !40
  br i1 %cusan_isInvalidOrEpoch45, label %cusan_warn46, label %mem.cont47, !dbg !40, !prof !19

mem.cont47:                                       ; preds = %cusan_warn46, %mem.cont16
  store float %36, ptr %cusan_rawPtr20, align 4, !dbg !40, !tbaa !28, !cusan_instrumented !14
  br label %37, !dbg !41

37:                                               ; preds = %mem.cont47, %mem.cont
  ret void, !dbg !42

cusan_warn:                                       ; preds = %2
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !15, !cusan_instrumented !14
  br label %mem.cont, !dbg !15

cusan_warn15:                                     ; preds = %21
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !27, !cusan_instrumented !14
  br label %mem.cont16, !dbg !27

cusan_warn46:                                     ; preds = %mem.cont16
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !14
  br label %mem.cont47, !dbg !40
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z7preparelPfS_S_(i64 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #0 !dbg !43 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !45
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !45
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !45
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !45
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !45
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !45
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !45
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !45
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !45
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !45
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !45
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !45
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !45
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !45
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !45
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !45
  %7 = add i32 %6, %5, !dbg !45
  %8 = add i32 %cusan_tid_x, %7, !dbg !45
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !45
  %10 = mul i32 %cusan_blk_z, %9, !dbg !45
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !45
  %12 = add i32 %11, %10, !dbg !45
  %13 = add i32 %cusan_blk_x, %12, !dbg !45
  %14 = mul i32 %13, %blockSize, !dbg !45
  %15 = add i32 %8, %14, !dbg !45
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !45
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !45
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !45
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !45
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !45
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !45
  %16 = add i64 %cusan_lowerV, 1, !dbg !45
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !45
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !45
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !45
  %cusan_isInvalid34 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !45
  br i1 %cusan_isInvalid34, label %cusan_warn, label %mem.cont, !dbg !45, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !45
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !45
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !45
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !45
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !47
  %19 = shl nsw i32 %17, 9, !dbg !49
  %20 = add nuw nsw i32 %19, %18, !dbg !50
  %21 = zext nneg i32 %20 to i64, !dbg !51
  %22 = icmp sgt i64 %0, %21, !dbg !52
  br i1 %22, label %23, label %29, !dbg !52

23:                                               ; preds = %mem.cont
  %24 = getelementptr inbounds nuw float, ptr %1, i64 %21, !dbg !53
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !53
  %cusan_gepPtrInt = ptrtoint ptr %24 to i64, !dbg !53
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !53
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !53
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !53
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !53
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !53
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !53
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !53
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !53
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !53
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !53
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !53
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !53
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !53
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !53
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !53
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !53
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !53
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !53
  %cusan_isLocalShifted35 = lshr i64 %cusan_ptrInt, 48, !dbg !53
  %cusan_isLocal36 = and i64 %cusan_isLocalShifted35, 1, !dbg !53
  %cusan_dynOff37 = mul i64 %cusan_isLocal36, 8, !dbg !53
  %cusan_dynOff38 = add i64 %cusan_dynOff37, 41, !dbg !53
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !53
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !53
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !53
  %cusan_isLocali1 = trunc i64 %cusan_isLocal36 to i1, !dbg !53
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !53
  %cusan_tagPart39 = lshr i64 %cusan_ptrInt, %cusan_dynOff38, !dbg !53
  %cusan_tag40 = and i64 %cusan_tagPart39, 63, !dbg !53
  %cusan_alignMask = shl i64 8, %cusan_tag40, !dbg !53
  %cusan_alignMask41 = sub i64 %cusan_alignMask, 1, !dbg !53
  %cusan_alignMask42 = xor i64 %cusan_alignMask41, -1, !dbg !53
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask42, !dbg !53
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !53
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !53
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !53
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !53
  %cusan_isInvalid43 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !53
  %cusan_accessOff44 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !53
  %cusan_isInvalidLeft45 = icmp slt i64 %cusan_accessOff44, 8, !dbg !53
  %cusan_isInvalid46 = or i1 %cusan_isInvalid43, %cusan_isInvalidLeft45, !dbg !53
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid46, %cusan_isInvalidPtr, !dbg !53
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !53
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn47, label %mem.cont48, !dbg !53, !prof !19

mem.cont48:                                       ; preds = %cusan_warn47, %23
  %25 = load float, ptr %cusan_rawPtr, align 4, !dbg !53, !tbaa !28, !cusan_instrumented !14
  %26 = getelementptr inbounds nuw float, ptr %2, i64 %21, !dbg !54
  %cusan_origPtrInt2 = ptrtoint ptr %2 to i64, !dbg !55
  %cusan_gepPtrInt3 = ptrtoint ptr %26 to i64, !dbg !55
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !55
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !55
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !55
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !55
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !55
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !55
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !55
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !55
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !55
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !55
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !55
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !55
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !55
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !55
  %cusan_ptrInt49 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !55
  %cusan_isInvalidPtr50 = icmp uge i64 %cusan_ptrInt49, -9223372036854775808, !dbg !55
  %cusan_rawPtrInt51 = and i64 %cusan_ptrInt49, -1152640029630136321, !dbg !55
  %cusan_rawPtr52 = inttoptr i64 %cusan_rawPtrInt51 to ptr, !dbg !55
  %cusan_isLocalShifted53 = lshr i64 %cusan_ptrInt49, 48, !dbg !55
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !55
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !55
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !55
  %cusan_ptrEpoch57 = lshr i64 %cusan_ptrInt49, 54, !dbg !55
  %cusan_ptrEpochCast58 = trunc i64 %cusan_ptrEpoch57 to i8, !dbg !55
  %cusan_isEpochInvalid59 = icmp ugt i8 %cusan_ptrEpochCast58, %cusan_epochRem, !dbg !55
  %cusan_isLocali160 = trunc i64 %cusan_isLocal54 to i1, !dbg !55
  %cusan_isEpochInvalidOrPtr61 = and i1 %cusan_isEpochInvalid59, %cusan_isLocali160, !dbg !55
  %cusan_tagPart62 = lshr i64 %cusan_ptrInt49, %cusan_dynOff56, !dbg !55
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !55
  %cusan_alignMask64 = shl i64 8, %cusan_tag63, !dbg !55
  %cusan_alignMask65 = sub i64 %cusan_alignMask64, 1, !dbg !55
  %cusan_alignMask66 = xor i64 %cusan_alignMask65, -1, !dbg !55
  %cusan_alignedPtrInt67 = and i64 %cusan_rawPtrInt51, %cusan_alignMask66, !dbg !55
  %cusan_alignedPtr68 = inttoptr i64 %cusan_alignedPtrInt67 to ptr, !dbg !55
  %cusan_exactSize69 = load i64, ptr %cusan_alignedPtr68, align 8, !dbg !55
  %cusan_bound70 = add i64 %cusan_rawPtrInt51, 4, !dbg !55
  %cusan_sizeBound71 = add i64 %cusan_alignedPtrInt67, %cusan_exactSize69, !dbg !55
  %cusan_isInvalid72 = icmp ugt i64 %cusan_bound70, %cusan_sizeBound71, !dbg !55
  %cusan_accessOff73 = sub i64 %cusan_rawPtrInt51, %cusan_alignedPtrInt67, !dbg !55
  %cusan_isInvalidLeft74 = icmp slt i64 %cusan_accessOff73, 8, !dbg !55
  %cusan_isInvalid75 = or i1 %cusan_isInvalid72, %cusan_isInvalidLeft74, !dbg !55
  %cusan_isInvalidFinal76 = or i1 %cusan_isInvalid75, %cusan_isInvalidPtr50, !dbg !55
  %cusan_isInvalidOrEpoch77 = or i1 %cusan_isInvalidFinal76, %cusan_isEpochInvalidOrPtr61, !dbg !55
  br i1 %cusan_isInvalidOrEpoch77, label %cusan_warn78, label %mem.cont79, !dbg !55, !prof !19

mem.cont79:                                       ; preds = %cusan_warn78, %mem.cont48
  store float %25, ptr %cusan_rawPtr52, align 4, !dbg !55, !tbaa !28, !cusan_instrumented !14
  %27 = fmul contract float %25, %25, !dbg !56
  %28 = getelementptr inbounds nuw float, ptr %3, i64 %21, !dbg !57
  %cusan_origPtrInt18 = ptrtoint ptr %3 to i64, !dbg !58
  %cusan_gepPtrInt19 = ptrtoint ptr %28 to i64, !dbg !58
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !58
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !58
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !58
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !58
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !58
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !58
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !58
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !58
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !58
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !58
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !58
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !58
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !58
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !58
  %cusan_ptrInt80 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !58
  %cusan_isInvalidPtr81 = icmp uge i64 %cusan_ptrInt80, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt82 = and i64 %cusan_ptrInt80, -1152640029630136321, !dbg !58
  %cusan_rawPtr83 = inttoptr i64 %cusan_rawPtrInt82 to ptr, !dbg !58
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt80, 48, !dbg !58
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !58
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !58
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !58
  %cusan_ptrEpoch88 = lshr i64 %cusan_ptrInt80, 54, !dbg !58
  %cusan_ptrEpochCast89 = trunc i64 %cusan_ptrEpoch88 to i8, !dbg !58
  %cusan_isEpochInvalid90 = icmp ugt i8 %cusan_ptrEpochCast89, %cusan_epochRem, !dbg !58
  %cusan_isLocali191 = trunc i64 %cusan_isLocal85 to i1, !dbg !58
  %cusan_isEpochInvalidOrPtr92 = and i1 %cusan_isEpochInvalid90, %cusan_isLocali191, !dbg !58
  %cusan_tagPart93 = lshr i64 %cusan_ptrInt80, %cusan_dynOff87, !dbg !58
  %cusan_tag94 = and i64 %cusan_tagPart93, 63, !dbg !58
  %cusan_alignMask95 = shl i64 8, %cusan_tag94, !dbg !58
  %cusan_alignMask96 = sub i64 %cusan_alignMask95, 1, !dbg !58
  %cusan_alignMask97 = xor i64 %cusan_alignMask96, -1, !dbg !58
  %cusan_alignedPtrInt98 = and i64 %cusan_rawPtrInt82, %cusan_alignMask97, !dbg !58
  %cusan_alignedPtr99 = inttoptr i64 %cusan_alignedPtrInt98 to ptr, !dbg !58
  %cusan_exactSize100 = load i64, ptr %cusan_alignedPtr99, align 8, !dbg !58
  %cusan_bound101 = add i64 %cusan_rawPtrInt82, 4, !dbg !58
  %cusan_sizeBound102 = add i64 %cusan_alignedPtrInt98, %cusan_exactSize100, !dbg !58
  %cusan_isInvalid103 = icmp ugt i64 %cusan_bound101, %cusan_sizeBound102, !dbg !58
  %cusan_accessOff104 = sub i64 %cusan_rawPtrInt82, %cusan_alignedPtrInt98, !dbg !58
  %cusan_isInvalidLeft105 = icmp slt i64 %cusan_accessOff104, 8, !dbg !58
  %cusan_isInvalid106 = or i1 %cusan_isInvalid103, %cusan_isInvalidLeft105, !dbg !58
  %cusan_isInvalidFinal107 = or i1 %cusan_isInvalid106, %cusan_isInvalidPtr81, !dbg !58
  %cusan_isInvalidOrEpoch108 = or i1 %cusan_isInvalidFinal107, %cusan_isEpochInvalidOrPtr92, !dbg !58
  br i1 %cusan_isInvalidOrEpoch108, label %cusan_warn109, label %mem.cont110, !dbg !58, !prof !19

mem.cont110:                                      ; preds = %cusan_warn109, %mem.cont79
  store float %27, ptr %cusan_rawPtr83, align 4, !dbg !58, !tbaa !28, !cusan_instrumented !14
  br label %29, !dbg !59

29:                                               ; preds = %mem.cont110, %mem.cont
  ret void, !dbg !60

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !14
  br label %mem.cont, !dbg !45

cusan_warn47:                                     ; preds = %23
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !53, !cusan_instrumented !14
  br label %mem.cont48, !dbg !53

cusan_warn78:                                     ; preds = %mem.cont48
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !55, !cusan_instrumented !14
  br label %mem.cont79, !dbg !55

cusan_warn109:                                    ; preds = %mem.cont79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !14
  br label %mem.cont110, !dbg !58
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z6reduceliiPfS_(i64 noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef captures(none) %3, ptr noundef captures(none) %4) local_unnamed_addr #1 !dbg !61 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !63
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !63
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !63
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !63
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !63
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !63
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !63
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !63
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !63
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !63
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !63
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !63
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !63
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !63
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !63
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !63
  %8 = add i32 %7, %6, !dbg !63
  %9 = add i32 %cusan_tid_x, %8, !dbg !63
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !63
  %11 = mul i32 %cusan_blk_z, %10, !dbg !63
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !63
  %13 = add i32 %12, %11, !dbg !63
  %14 = add i32 %cusan_blk_x, %13, !dbg !63
  %15 = mul i32 %14, %blockSize, !dbg !63
  %16 = add i32 %9, %15, !dbg !63
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !63
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !63
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !63
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !63
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !63
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !63
  %17 = add i64 %cusan_lowerV, 1, !dbg !63
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !63
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !63
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !63
  %cusan_isInvalid158 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !63
  br i1 %cusan_isInvalid158, label %cusan_warn, label %mem.cont, !dbg !63, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !63
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !63
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !63
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !63
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !65
  %20 = shl nsw i32 %18, 9, !dbg !67
  %21 = add nuw nsw i32 %20, %19, !dbg !68
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !69
  %23 = shl i32 %22, 9, !dbg !72
  %24 = sub i32 %1, %23, !dbg !73
  %25 = add i32 %24, 512, !dbg !74
  %26 = icmp slt i32 %21, %1, !dbg !75
  br i1 %26, label %27, label %39, !dbg !75

27:                                               ; preds = %mem.cont
  %28 = zext nneg i32 %19 to i64
  %29 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %28
  %30 = mul nsw i32 %2, %21
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds float, ptr %4, i64 %31
  %cusan_origPtrInt = ptrtoint ptr %4 to i64
  %cusan_gepPtrInt = ptrtoint ptr %32 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff13 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff13
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %33 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %28
  %34 = getelementptr inbounds float, ptr %3, i64 %31
  %cusan_origPtrInt14 = ptrtoint ptr %3 to i64, !dbg !76
  %cusan_gepPtrInt15 = ptrtoint ptr %34 to i64, !dbg !76
  %cusan_isLocalShifted16 = lshr i64 %cusan_origPtrInt14, 48, !dbg !76
  %cusan_isLocal17 = and i64 %cusan_isLocalShifted16, 1, !dbg !76
  %cusan_dynOff18 = mul i64 %cusan_isLocal17, 8, !dbg !76
  %cusan_dynOff19 = add i64 %cusan_dynOff18, 41, !dbg !76
  %cusan_tagPart20 = lshr i64 %cusan_origPtrInt14, %cusan_dynOff19, !dbg !76
  %cusan_tag21 = and i64 %cusan_tagPart20, 63, !dbg !76
  %cusan_shiftBaseSize22 = add i64 %cusan_tag21, 3, !dbg !76
  %cusan_leastBits23 = xor i64 %cusan_origPtrInt14, %cusan_gepPtrInt15, !dbg !76
  %cusan_isInvalid24 = lshr i64 %cusan_leastBits23, %cusan_shiftBaseSize22, !dbg !76
  %cusan_isInvalidCmp25 = icmp ugt i64 %cusan_isInvalid24, 0, !dbg !76
  %cusan_isInvalidZExt26 = zext i1 %cusan_isInvalidCmp25 to i64, !dbg !76
  %cusan_isInvalidShifted27 = shl i64 %cusan_isInvalidZExt26, 63, !dbg !76
  %cusan_newGEPInt28 = or i64 %cusan_gepPtrInt15, %cusan_isInvalidShifted27, !dbg !76
  %cusan_newGEP29 = inttoptr i64 %cusan_newGEPInt28 to ptr, !dbg !76
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP29 to i64, !dbg !76
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !76
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !76
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !76
  %cusan_isLocalShifted159 = lshr i64 %cusan_ptrInt, 48, !dbg !76
  %cusan_isLocal160 = and i64 %cusan_isLocalShifted159, 1, !dbg !76
  %cusan_dynOff161 = mul i64 %cusan_isLocal160, 8, !dbg !76
  %cusan_dynOff162 = add i64 %cusan_dynOff161, 41, !dbg !76
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !76
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !76
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !76
  %cusan_isLocali1 = trunc i64 %cusan_isLocal160 to i1, !dbg !76
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !76
  %cusan_tagPart163 = lshr i64 %cusan_ptrInt, %cusan_dynOff162, !dbg !76
  %cusan_tag164 = and i64 %cusan_tagPart163, 63, !dbg !76
  %cusan_alignMask = shl i64 8, %cusan_tag164, !dbg !76
  %cusan_alignMask165 = sub i64 %cusan_alignMask, 1, !dbg !76
  %cusan_alignMask166 = xor i64 %cusan_alignMask165, -1, !dbg !76
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask166, !dbg !76
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !76
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !76
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !76
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !76
  %cusan_isInvalid167 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !76
  %cusan_accessOff168 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !76
  %cusan_isInvalidLeft169 = icmp slt i64 %cusan_accessOff168, 8, !dbg !76
  %cusan_isInvalid170 = or i1 %cusan_isInvalid167, %cusan_isInvalidLeft169, !dbg !76
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid170, %cusan_isInvalidPtr, !dbg !76
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !76
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn171, label %mem.cont172, !dbg !76, !prof !19

mem.cont172:                                      ; preds = %cusan_warn171, %27
  %35 = load float, ptr %cusan_rawPtr, align 4, !dbg !76, !tbaa !28, !cusan_instrumented !14
  %cusan_lowerV173 = ptrtoint ptr %33 to i64, !dbg !77
  %36 = add i64 %cusan_lowerV173, 4, !dbg !77
  %cusan_isInvalidRight174 = icmp ugt i64 %36, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !77
  %cusan_accessOff175 = sub i64 %cusan_lowerV173, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !77
  %cusan_isInvalidLeft176 = icmp slt i64 %cusan_accessOff175, 0, !dbg !77
  %cusan_isInvalid177 = or i1 %cusan_isInvalidRight174, %cusan_isInvalidLeft176, !dbg !77
  br i1 %cusan_isInvalid177, label %cusan_warn178, label %mem.cont179, !dbg !77, !prof !19

mem.cont179:                                      ; preds = %cusan_warn178, %mem.cont172
  store float %35, ptr %33, align 4, !dbg !77, !tbaa !28
  %cusan_ptrInt180 = ptrtoint ptr %cusan_newGEP to i64, !dbg !78
  %cusan_isInvalidPtr181 = icmp uge i64 %cusan_ptrInt180, -9223372036854775808, !dbg !78
  %cusan_rawPtrInt182 = and i64 %cusan_ptrInt180, -1152640029630136321, !dbg !78
  %cusan_rawPtr183 = inttoptr i64 %cusan_rawPtrInt182 to ptr, !dbg !78
  %cusan_isLocalShifted184 = lshr i64 %cusan_ptrInt180, 48, !dbg !78
  %cusan_isLocal185 = and i64 %cusan_isLocalShifted184, 1, !dbg !78
  %cusan_dynOff186 = mul i64 %cusan_isLocal185, 8, !dbg !78
  %cusan_dynOff187 = add i64 %cusan_dynOff186, 41, !dbg !78
  %cusan_ptrEpoch188 = lshr i64 %cusan_ptrInt180, 54, !dbg !78
  %cusan_ptrEpochCast189 = trunc i64 %cusan_ptrEpoch188 to i8, !dbg !78
  %cusan_isEpochInvalid190 = icmp ugt i8 %cusan_ptrEpochCast189, %cusan_epochRem, !dbg !78
  %cusan_isLocali1191 = trunc i64 %cusan_isLocal185 to i1, !dbg !78
  %cusan_isEpochInvalidOrPtr192 = and i1 %cusan_isEpochInvalid190, %cusan_isLocali1191, !dbg !78
  %cusan_tagPart193 = lshr i64 %cusan_ptrInt180, %cusan_dynOff187, !dbg !78
  %cusan_tag194 = and i64 %cusan_tagPart193, 63, !dbg !78
  %cusan_alignMask195 = shl i64 8, %cusan_tag194, !dbg !78
  %cusan_alignMask196 = sub i64 %cusan_alignMask195, 1, !dbg !78
  %cusan_alignMask197 = xor i64 %cusan_alignMask196, -1, !dbg !78
  %cusan_alignedPtrInt198 = and i64 %cusan_rawPtrInt182, %cusan_alignMask197, !dbg !78
  %cusan_alignedPtr199 = inttoptr i64 %cusan_alignedPtrInt198 to ptr, !dbg !78
  %cusan_exactSize200 = load i64, ptr %cusan_alignedPtr199, align 8, !dbg !78
  %cusan_bound201 = add i64 %cusan_rawPtrInt182, 4, !dbg !78
  %cusan_sizeBound202 = add i64 %cusan_alignedPtrInt198, %cusan_exactSize200, !dbg !78
  %cusan_isInvalid203 = icmp ugt i64 %cusan_bound201, %cusan_sizeBound202, !dbg !78
  %cusan_accessOff204 = sub i64 %cusan_rawPtrInt182, %cusan_alignedPtrInt198, !dbg !78
  %cusan_isInvalidLeft205 = icmp slt i64 %cusan_accessOff204, 8, !dbg !78
  %cusan_isInvalid206 = or i1 %cusan_isInvalid203, %cusan_isInvalidLeft205, !dbg !78
  %cusan_isInvalidFinal207 = or i1 %cusan_isInvalid206, %cusan_isInvalidPtr181, !dbg !78
  %cusan_isInvalidOrEpoch208 = or i1 %cusan_isInvalidFinal207, %cusan_isEpochInvalidOrPtr192, !dbg !78
  br i1 %cusan_isInvalidOrEpoch208, label %cusan_warn209, label %mem.cont210, !dbg !78, !prof !19

mem.cont210:                                      ; preds = %cusan_warn209, %mem.cont179
  %37 = load float, ptr %cusan_rawPtr183, align 4, !dbg !78, !tbaa !28, !cusan_instrumented !14
  %cusan_lowerV211 = ptrtoint ptr %29 to i64, !dbg !79
  %38 = add i64 %cusan_lowerV211, 4, !dbg !79
  %cusan_isInvalidRight212 = icmp ugt i64 %38, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !79
  %cusan_accessOff213 = sub i64 %cusan_lowerV211, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !79
  %cusan_isInvalidLeft214 = icmp slt i64 %cusan_accessOff213, 0, !dbg !79
  %cusan_isInvalid215 = or i1 %cusan_isInvalidRight212, %cusan_isInvalidLeft214, !dbg !79
  br i1 %cusan_isInvalid215, label %cusan_warn216, label %mem.cont217, !dbg !79, !prof !19

mem.cont217:                                      ; preds = %cusan_warn216, %mem.cont210
  store float %37, ptr %29, align 4, !dbg !79, !tbaa !28
  br label %39, !dbg !80

39:                                               ; preds = %mem.cont217, %mem.cont
  tail call void @llvm.nvvm.barrier0(), !dbg !81
  %40 = icmp eq i32 %1, %23, !dbg !82
  br i1 %40, label %41, label %235, !dbg !82

41:                                               ; preds = %39
  %42 = add nuw nsw i32 %19, 1
  %43 = zext nneg i32 %19 to i64
  %44 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %43
  %45 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %43
  %46 = and i32 %19, 1, !dbg !83
  %47 = icmp eq i32 %46, 0, !dbg !83
  br i1 %47, label %65, label %48, !dbg !83

48:                                               ; preds = %41
  %cusan_lowerV218 = ptrtoint ptr %44 to i64, !dbg !84
  %49 = add i64 %cusan_lowerV218, 4, !dbg !84
  %cusan_isInvalidRight219 = icmp ugt i64 %49, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !84
  %cusan_accessOff220 = sub i64 %cusan_lowerV218, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft221 = icmp slt i64 %cusan_accessOff220, 0, !dbg !84
  %cusan_isInvalid222 = or i1 %cusan_isInvalidRight219, %cusan_isInvalidLeft221, !dbg !84
  br i1 %cusan_isInvalid222, label %cusan_warn223, label %mem.cont224, !dbg !84, !prof !19

mem.cont224:                                      ; preds = %cusan_warn223, %48
  %50 = load float, ptr %44, align 4, !dbg !84, !tbaa !28
  %51 = add nsw i32 %19, -1, !dbg !85
  %52 = zext nneg i32 %51 to i64, !dbg !86
  %53 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %52, !dbg !86
  %cusan_lowerV225 = ptrtoint ptr %53 to i64, !dbg !86
  %54 = add i64 %cusan_lowerV225, 4, !dbg !86
  %cusan_isInvalidRight226 = icmp ugt i64 %54, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !86
  %cusan_accessOff227 = sub i64 %cusan_lowerV225, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft228 = icmp slt i64 %cusan_accessOff227, 0, !dbg !86
  %cusan_isInvalid229 = or i1 %cusan_isInvalidRight226, %cusan_isInvalidLeft228, !dbg !86
  br i1 %cusan_isInvalid229, label %cusan_warn230, label %mem.cont231, !dbg !86, !prof !19

mem.cont231:                                      ; preds = %cusan_warn230, %mem.cont224
  %55 = load float, ptr %53, align 4, !dbg !86, !tbaa !28
  %56 = fadd contract float %50, %55, !dbg !87
  %cusan_lowerV232 = ptrtoint ptr %44 to i64, !dbg !88
  %57 = add i64 %cusan_lowerV232, 4, !dbg !88
  %cusan_isInvalidRight233 = icmp ugt i64 %57, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !88
  %cusan_accessOff234 = sub i64 %cusan_lowerV232, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !88
  %cusan_isInvalidLeft235 = icmp slt i64 %cusan_accessOff234, 0, !dbg !88
  %cusan_isInvalid236 = or i1 %cusan_isInvalidRight233, %cusan_isInvalidLeft235, !dbg !88
  br i1 %cusan_isInvalid236, label %cusan_warn237, label %mem.cont238, !dbg !88, !prof !19

mem.cont238:                                      ; preds = %cusan_warn237, %mem.cont231
  store float %56, ptr %44, align 4, !dbg !88, !tbaa !28
  %cusan_lowerV239 = ptrtoint ptr %45 to i64, !dbg !89
  %58 = add i64 %cusan_lowerV239, 4, !dbg !89
  %cusan_isInvalidRight240 = icmp ugt i64 %58, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !89
  %cusan_accessOff241 = sub i64 %cusan_lowerV239, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !89
  %cusan_isInvalidLeft242 = icmp slt i64 %cusan_accessOff241, 0, !dbg !89
  %cusan_isInvalid243 = or i1 %cusan_isInvalidRight240, %cusan_isInvalidLeft242, !dbg !89
  br i1 %cusan_isInvalid243, label %cusan_warn244, label %mem.cont245, !dbg !89, !prof !19

mem.cont245:                                      ; preds = %cusan_warn244, %mem.cont238
  %59 = load float, ptr %45, align 4, !dbg !89, !tbaa !28
  %60 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %52, !dbg !90
  %cusan_lowerV246 = ptrtoint ptr %60 to i64, !dbg !90
  %61 = add i64 %cusan_lowerV246, 4, !dbg !90
  %cusan_isInvalidRight247 = icmp ugt i64 %61, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !90
  %cusan_accessOff248 = sub i64 %cusan_lowerV246, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !90
  %cusan_isInvalidLeft249 = icmp slt i64 %cusan_accessOff248, 0, !dbg !90
  %cusan_isInvalid250 = or i1 %cusan_isInvalidRight247, %cusan_isInvalidLeft249, !dbg !90
  br i1 %cusan_isInvalid250, label %cusan_warn251, label %mem.cont252, !dbg !90, !prof !19

mem.cont252:                                      ; preds = %cusan_warn251, %mem.cont245
  %62 = load float, ptr %60, align 4, !dbg !90, !tbaa !28
  %63 = fadd contract float %59, %62, !dbg !91
  %cusan_lowerV253 = ptrtoint ptr %45 to i64, !dbg !92
  %64 = add i64 %cusan_lowerV253, 4, !dbg !92
  %cusan_isInvalidRight254 = icmp ugt i64 %64, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !92
  %cusan_accessOff255 = sub i64 %cusan_lowerV253, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !92
  %cusan_isInvalidLeft256 = icmp slt i64 %cusan_accessOff255, 0, !dbg !92
  %cusan_isInvalid257 = or i1 %cusan_isInvalidRight254, %cusan_isInvalidLeft256, !dbg !92
  br i1 %cusan_isInvalid257, label %cusan_warn258, label %mem.cont259, !dbg !92, !prof !19

mem.cont259:                                      ; preds = %cusan_warn258, %mem.cont252
  store float %63, ptr %45, align 4, !dbg !92, !tbaa !28
  br label %65, !dbg !93

65:                                               ; preds = %mem.cont259, %41
  tail call void @llvm.nvvm.barrier0(), !dbg !94
  %66 = and i32 %42, 3, !dbg !83
  %67 = icmp eq i32 %66, 0, !dbg !83
  br i1 %67, label %68, label %85, !dbg !83

68:                                               ; preds = %65
  %cusan_lowerV260 = ptrtoint ptr %44 to i64, !dbg !84
  %69 = add i64 %cusan_lowerV260, 4, !dbg !84
  %cusan_isInvalidRight261 = icmp ugt i64 %69, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !84
  %cusan_accessOff262 = sub i64 %cusan_lowerV260, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft263 = icmp slt i64 %cusan_accessOff262, 0, !dbg !84
  %cusan_isInvalid264 = or i1 %cusan_isInvalidRight261, %cusan_isInvalidLeft263, !dbg !84
  br i1 %cusan_isInvalid264, label %cusan_warn265, label %mem.cont266, !dbg !84, !prof !19

mem.cont266:                                      ; preds = %cusan_warn265, %68
  %70 = load float, ptr %44, align 4, !dbg !84, !tbaa !28
  %71 = add nsw i32 %19, -2, !dbg !85
  %72 = sext i32 %71 to i64, !dbg !86
  %73 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %72, !dbg !86
  %cusan_lowerV267 = ptrtoint ptr %73 to i64, !dbg !86
  %74 = add i64 %cusan_lowerV267, 4, !dbg !86
  %cusan_isInvalidRight268 = icmp ugt i64 %74, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !86
  %cusan_accessOff269 = sub i64 %cusan_lowerV267, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft270 = icmp slt i64 %cusan_accessOff269, 0, !dbg !86
  %cusan_isInvalid271 = or i1 %cusan_isInvalidRight268, %cusan_isInvalidLeft270, !dbg !86
  br i1 %cusan_isInvalid271, label %cusan_warn272, label %mem.cont273, !dbg !86, !prof !19

mem.cont273:                                      ; preds = %cusan_warn272, %mem.cont266
  %75 = load float, ptr %73, align 4, !dbg !86, !tbaa !28
  %76 = fadd contract float %70, %75, !dbg !87
  %cusan_lowerV274 = ptrtoint ptr %44 to i64, !dbg !88
  %77 = add i64 %cusan_lowerV274, 4, !dbg !88
  %cusan_isInvalidRight275 = icmp ugt i64 %77, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !88
  %cusan_accessOff276 = sub i64 %cusan_lowerV274, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !88
  %cusan_isInvalidLeft277 = icmp slt i64 %cusan_accessOff276, 0, !dbg !88
  %cusan_isInvalid278 = or i1 %cusan_isInvalidRight275, %cusan_isInvalidLeft277, !dbg !88
  br i1 %cusan_isInvalid278, label %cusan_warn279, label %mem.cont280, !dbg !88, !prof !19

mem.cont280:                                      ; preds = %cusan_warn279, %mem.cont273
  store float %76, ptr %44, align 4, !dbg !88, !tbaa !28
  %cusan_lowerV281 = ptrtoint ptr %45 to i64, !dbg !89
  %78 = add i64 %cusan_lowerV281, 4, !dbg !89
  %cusan_isInvalidRight282 = icmp ugt i64 %78, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !89
  %cusan_accessOff283 = sub i64 %cusan_lowerV281, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !89
  %cusan_isInvalidLeft284 = icmp slt i64 %cusan_accessOff283, 0, !dbg !89
  %cusan_isInvalid285 = or i1 %cusan_isInvalidRight282, %cusan_isInvalidLeft284, !dbg !89
  br i1 %cusan_isInvalid285, label %cusan_warn286, label %mem.cont287, !dbg !89, !prof !19

mem.cont287:                                      ; preds = %cusan_warn286, %mem.cont280
  %79 = load float, ptr %45, align 4, !dbg !89, !tbaa !28
  %80 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %72, !dbg !90
  %cusan_lowerV288 = ptrtoint ptr %80 to i64, !dbg !90
  %81 = add i64 %cusan_lowerV288, 4, !dbg !90
  %cusan_isInvalidRight289 = icmp ugt i64 %81, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !90
  %cusan_accessOff290 = sub i64 %cusan_lowerV288, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !90
  %cusan_isInvalidLeft291 = icmp slt i64 %cusan_accessOff290, 0, !dbg !90
  %cusan_isInvalid292 = or i1 %cusan_isInvalidRight289, %cusan_isInvalidLeft291, !dbg !90
  br i1 %cusan_isInvalid292, label %cusan_warn293, label %mem.cont294, !dbg !90, !prof !19

mem.cont294:                                      ; preds = %cusan_warn293, %mem.cont287
  %82 = load float, ptr %80, align 4, !dbg !90, !tbaa !28
  %83 = fadd contract float %79, %82, !dbg !91
  %cusan_lowerV295 = ptrtoint ptr %45 to i64, !dbg !92
  %84 = add i64 %cusan_lowerV295, 4, !dbg !92
  %cusan_isInvalidRight296 = icmp ugt i64 %84, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !92
  %cusan_accessOff297 = sub i64 %cusan_lowerV295, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !92
  %cusan_isInvalidLeft298 = icmp slt i64 %cusan_accessOff297, 0, !dbg !92
  %cusan_isInvalid299 = or i1 %cusan_isInvalidRight296, %cusan_isInvalidLeft298, !dbg !92
  br i1 %cusan_isInvalid299, label %cusan_warn300, label %mem.cont301, !dbg !92, !prof !19

mem.cont301:                                      ; preds = %cusan_warn300, %mem.cont294
  store float %83, ptr %45, align 4, !dbg !92, !tbaa !28
  br label %85, !dbg !93

85:                                               ; preds = %mem.cont301, %65
  tail call void @llvm.nvvm.barrier0(), !dbg !94
  %86 = and i32 %42, 7, !dbg !83
  %87 = icmp eq i32 %86, 0, !dbg !83
  br i1 %87, label %88, label %105, !dbg !83

88:                                               ; preds = %85
  %cusan_lowerV302 = ptrtoint ptr %44 to i64, !dbg !84
  %89 = add i64 %cusan_lowerV302, 4, !dbg !84
  %cusan_isInvalidRight303 = icmp ugt i64 %89, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !84
  %cusan_accessOff304 = sub i64 %cusan_lowerV302, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft305 = icmp slt i64 %cusan_accessOff304, 0, !dbg !84
  %cusan_isInvalid306 = or i1 %cusan_isInvalidRight303, %cusan_isInvalidLeft305, !dbg !84
  br i1 %cusan_isInvalid306, label %cusan_warn307, label %mem.cont308, !dbg !84, !prof !19

mem.cont308:                                      ; preds = %cusan_warn307, %88
  %90 = load float, ptr %44, align 4, !dbg !84, !tbaa !28
  %91 = add nsw i32 %19, -4, !dbg !85
  %92 = sext i32 %91 to i64, !dbg !86
  %93 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %92, !dbg !86
  %cusan_lowerV309 = ptrtoint ptr %93 to i64, !dbg !86
  %94 = add i64 %cusan_lowerV309, 4, !dbg !86
  %cusan_isInvalidRight310 = icmp ugt i64 %94, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !86
  %cusan_accessOff311 = sub i64 %cusan_lowerV309, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft312 = icmp slt i64 %cusan_accessOff311, 0, !dbg !86
  %cusan_isInvalid313 = or i1 %cusan_isInvalidRight310, %cusan_isInvalidLeft312, !dbg !86
  br i1 %cusan_isInvalid313, label %cusan_warn314, label %mem.cont315, !dbg !86, !prof !19

mem.cont315:                                      ; preds = %cusan_warn314, %mem.cont308
  %95 = load float, ptr %93, align 4, !dbg !86, !tbaa !28
  %96 = fadd contract float %90, %95, !dbg !87
  %cusan_lowerV316 = ptrtoint ptr %44 to i64, !dbg !88
  %97 = add i64 %cusan_lowerV316, 4, !dbg !88
  %cusan_isInvalidRight317 = icmp ugt i64 %97, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !88
  %cusan_accessOff318 = sub i64 %cusan_lowerV316, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !88
  %cusan_isInvalidLeft319 = icmp slt i64 %cusan_accessOff318, 0, !dbg !88
  %cusan_isInvalid320 = or i1 %cusan_isInvalidRight317, %cusan_isInvalidLeft319, !dbg !88
  br i1 %cusan_isInvalid320, label %cusan_warn321, label %mem.cont322, !dbg !88, !prof !19

mem.cont322:                                      ; preds = %cusan_warn321, %mem.cont315
  store float %96, ptr %44, align 4, !dbg !88, !tbaa !28
  %cusan_lowerV323 = ptrtoint ptr %45 to i64, !dbg !89
  %98 = add i64 %cusan_lowerV323, 4, !dbg !89
  %cusan_isInvalidRight324 = icmp ugt i64 %98, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !89
  %cusan_accessOff325 = sub i64 %cusan_lowerV323, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !89
  %cusan_isInvalidLeft326 = icmp slt i64 %cusan_accessOff325, 0, !dbg !89
  %cusan_isInvalid327 = or i1 %cusan_isInvalidRight324, %cusan_isInvalidLeft326, !dbg !89
  br i1 %cusan_isInvalid327, label %cusan_warn328, label %mem.cont329, !dbg !89, !prof !19

mem.cont329:                                      ; preds = %cusan_warn328, %mem.cont322
  %99 = load float, ptr %45, align 4, !dbg !89, !tbaa !28
  %100 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %92, !dbg !90
  %cusan_lowerV330 = ptrtoint ptr %100 to i64, !dbg !90
  %101 = add i64 %cusan_lowerV330, 4, !dbg !90
  %cusan_isInvalidRight331 = icmp ugt i64 %101, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !90
  %cusan_accessOff332 = sub i64 %cusan_lowerV330, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !90
  %cusan_isInvalidLeft333 = icmp slt i64 %cusan_accessOff332, 0, !dbg !90
  %cusan_isInvalid334 = or i1 %cusan_isInvalidRight331, %cusan_isInvalidLeft333, !dbg !90
  br i1 %cusan_isInvalid334, label %cusan_warn335, label %mem.cont336, !dbg !90, !prof !19

mem.cont336:                                      ; preds = %cusan_warn335, %mem.cont329
  %102 = load float, ptr %100, align 4, !dbg !90, !tbaa !28
  %103 = fadd contract float %99, %102, !dbg !91
  %cusan_lowerV337 = ptrtoint ptr %45 to i64, !dbg !92
  %104 = add i64 %cusan_lowerV337, 4, !dbg !92
  %cusan_isInvalidRight338 = icmp ugt i64 %104, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !92
  %cusan_accessOff339 = sub i64 %cusan_lowerV337, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !92
  %cusan_isInvalidLeft340 = icmp slt i64 %cusan_accessOff339, 0, !dbg !92
  %cusan_isInvalid341 = or i1 %cusan_isInvalidRight338, %cusan_isInvalidLeft340, !dbg !92
  br i1 %cusan_isInvalid341, label %cusan_warn342, label %mem.cont343, !dbg !92, !prof !19

mem.cont343:                                      ; preds = %cusan_warn342, %mem.cont336
  store float %103, ptr %45, align 4, !dbg !92, !tbaa !28
  br label %105, !dbg !93

105:                                              ; preds = %mem.cont343, %85
  tail call void @llvm.nvvm.barrier0(), !dbg !94
  %106 = and i32 %42, 15, !dbg !83
  %107 = icmp eq i32 %106, 0, !dbg !83
  br i1 %107, label %108, label %125, !dbg !83

108:                                              ; preds = %105
  %cusan_lowerV344 = ptrtoint ptr %44 to i64, !dbg !84
  %109 = add i64 %cusan_lowerV344, 4, !dbg !84
  %cusan_isInvalidRight345 = icmp ugt i64 %109, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !84
  %cusan_accessOff346 = sub i64 %cusan_lowerV344, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft347 = icmp slt i64 %cusan_accessOff346, 0, !dbg !84
  %cusan_isInvalid348 = or i1 %cusan_isInvalidRight345, %cusan_isInvalidLeft347, !dbg !84
  br i1 %cusan_isInvalid348, label %cusan_warn349, label %mem.cont350, !dbg !84, !prof !19

mem.cont350:                                      ; preds = %cusan_warn349, %108
  %110 = load float, ptr %44, align 4, !dbg !84, !tbaa !28
  %111 = add nsw i32 %19, -8, !dbg !85
  %112 = sext i32 %111 to i64, !dbg !86
  %113 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %112, !dbg !86
  %cusan_lowerV351 = ptrtoint ptr %113 to i64, !dbg !86
  %114 = add i64 %cusan_lowerV351, 4, !dbg !86
  %cusan_isInvalidRight352 = icmp ugt i64 %114, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !86
  %cusan_accessOff353 = sub i64 %cusan_lowerV351, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft354 = icmp slt i64 %cusan_accessOff353, 0, !dbg !86
  %cusan_isInvalid355 = or i1 %cusan_isInvalidRight352, %cusan_isInvalidLeft354, !dbg !86
  br i1 %cusan_isInvalid355, label %cusan_warn356, label %mem.cont357, !dbg !86, !prof !19

mem.cont357:                                      ; preds = %cusan_warn356, %mem.cont350
  %115 = load float, ptr %113, align 4, !dbg !86, !tbaa !28
  %116 = fadd contract float %110, %115, !dbg !87
  %cusan_lowerV358 = ptrtoint ptr %44 to i64, !dbg !88
  %117 = add i64 %cusan_lowerV358, 4, !dbg !88
  %cusan_isInvalidRight359 = icmp ugt i64 %117, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !88
  %cusan_accessOff360 = sub i64 %cusan_lowerV358, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !88
  %cusan_isInvalidLeft361 = icmp slt i64 %cusan_accessOff360, 0, !dbg !88
  %cusan_isInvalid362 = or i1 %cusan_isInvalidRight359, %cusan_isInvalidLeft361, !dbg !88
  br i1 %cusan_isInvalid362, label %cusan_warn363, label %mem.cont364, !dbg !88, !prof !19

mem.cont364:                                      ; preds = %cusan_warn363, %mem.cont357
  store float %116, ptr %44, align 4, !dbg !88, !tbaa !28
  %cusan_lowerV365 = ptrtoint ptr %45 to i64, !dbg !89
  %118 = add i64 %cusan_lowerV365, 4, !dbg !89
  %cusan_isInvalidRight366 = icmp ugt i64 %118, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !89
  %cusan_accessOff367 = sub i64 %cusan_lowerV365, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !89
  %cusan_isInvalidLeft368 = icmp slt i64 %cusan_accessOff367, 0, !dbg !89
  %cusan_isInvalid369 = or i1 %cusan_isInvalidRight366, %cusan_isInvalidLeft368, !dbg !89
  br i1 %cusan_isInvalid369, label %cusan_warn370, label %mem.cont371, !dbg !89, !prof !19

mem.cont371:                                      ; preds = %cusan_warn370, %mem.cont364
  %119 = load float, ptr %45, align 4, !dbg !89, !tbaa !28
  %120 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %112, !dbg !90
  %cusan_lowerV372 = ptrtoint ptr %120 to i64, !dbg !90
  %121 = add i64 %cusan_lowerV372, 4, !dbg !90
  %cusan_isInvalidRight373 = icmp ugt i64 %121, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !90
  %cusan_accessOff374 = sub i64 %cusan_lowerV372, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !90
  %cusan_isInvalidLeft375 = icmp slt i64 %cusan_accessOff374, 0, !dbg !90
  %cusan_isInvalid376 = or i1 %cusan_isInvalidRight373, %cusan_isInvalidLeft375, !dbg !90
  br i1 %cusan_isInvalid376, label %cusan_warn377, label %mem.cont378, !dbg !90, !prof !19

mem.cont378:                                      ; preds = %cusan_warn377, %mem.cont371
  %122 = load float, ptr %120, align 4, !dbg !90, !tbaa !28
  %123 = fadd contract float %119, %122, !dbg !91
  %cusan_lowerV379 = ptrtoint ptr %45 to i64, !dbg !92
  %124 = add i64 %cusan_lowerV379, 4, !dbg !92
  %cusan_isInvalidRight380 = icmp ugt i64 %124, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !92
  %cusan_accessOff381 = sub i64 %cusan_lowerV379, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !92
  %cusan_isInvalidLeft382 = icmp slt i64 %cusan_accessOff381, 0, !dbg !92
  %cusan_isInvalid383 = or i1 %cusan_isInvalidRight380, %cusan_isInvalidLeft382, !dbg !92
  br i1 %cusan_isInvalid383, label %cusan_warn384, label %mem.cont385, !dbg !92, !prof !19

mem.cont385:                                      ; preds = %cusan_warn384, %mem.cont378
  store float %123, ptr %45, align 4, !dbg !92, !tbaa !28
  br label %125, !dbg !93

125:                                              ; preds = %mem.cont385, %105
  tail call void @llvm.nvvm.barrier0(), !dbg !94
  %126 = and i32 %42, 31, !dbg !83
  %127 = icmp eq i32 %126, 0, !dbg !83
  br i1 %127, label %128, label %145, !dbg !83

128:                                              ; preds = %125
  %cusan_lowerV386 = ptrtoint ptr %44 to i64, !dbg !84
  %129 = add i64 %cusan_lowerV386, 4, !dbg !84
  %cusan_isInvalidRight387 = icmp ugt i64 %129, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !84
  %cusan_accessOff388 = sub i64 %cusan_lowerV386, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft389 = icmp slt i64 %cusan_accessOff388, 0, !dbg !84
  %cusan_isInvalid390 = or i1 %cusan_isInvalidRight387, %cusan_isInvalidLeft389, !dbg !84
  br i1 %cusan_isInvalid390, label %cusan_warn391, label %mem.cont392, !dbg !84, !prof !19

mem.cont392:                                      ; preds = %cusan_warn391, %128
  %130 = load float, ptr %44, align 4, !dbg !84, !tbaa !28
  %131 = add nsw i32 %19, -16, !dbg !85
  %132 = sext i32 %131 to i64, !dbg !86
  %133 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %132, !dbg !86
  %cusan_lowerV393 = ptrtoint ptr %133 to i64, !dbg !86
  %134 = add i64 %cusan_lowerV393, 4, !dbg !86
  %cusan_isInvalidRight394 = icmp ugt i64 %134, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !86
  %cusan_accessOff395 = sub i64 %cusan_lowerV393, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft396 = icmp slt i64 %cusan_accessOff395, 0, !dbg !86
  %cusan_isInvalid397 = or i1 %cusan_isInvalidRight394, %cusan_isInvalidLeft396, !dbg !86
  br i1 %cusan_isInvalid397, label %cusan_warn398, label %mem.cont399, !dbg !86, !prof !19

mem.cont399:                                      ; preds = %cusan_warn398, %mem.cont392
  %135 = load float, ptr %133, align 4, !dbg !86, !tbaa !28
  %136 = fadd contract float %130, %135, !dbg !87
  %cusan_lowerV400 = ptrtoint ptr %44 to i64, !dbg !88
  %137 = add i64 %cusan_lowerV400, 4, !dbg !88
  %cusan_isInvalidRight401 = icmp ugt i64 %137, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !88
  %cusan_accessOff402 = sub i64 %cusan_lowerV400, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !88
  %cusan_isInvalidLeft403 = icmp slt i64 %cusan_accessOff402, 0, !dbg !88
  %cusan_isInvalid404 = or i1 %cusan_isInvalidRight401, %cusan_isInvalidLeft403, !dbg !88
  br i1 %cusan_isInvalid404, label %cusan_warn405, label %mem.cont406, !dbg !88, !prof !19

mem.cont406:                                      ; preds = %cusan_warn405, %mem.cont399
  store float %136, ptr %44, align 4, !dbg !88, !tbaa !28
  %cusan_lowerV407 = ptrtoint ptr %45 to i64, !dbg !89
  %138 = add i64 %cusan_lowerV407, 4, !dbg !89
  %cusan_isInvalidRight408 = icmp ugt i64 %138, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !89
  %cusan_accessOff409 = sub i64 %cusan_lowerV407, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !89
  %cusan_isInvalidLeft410 = icmp slt i64 %cusan_accessOff409, 0, !dbg !89
  %cusan_isInvalid411 = or i1 %cusan_isInvalidRight408, %cusan_isInvalidLeft410, !dbg !89
  br i1 %cusan_isInvalid411, label %cusan_warn412, label %mem.cont413, !dbg !89, !prof !19

mem.cont413:                                      ; preds = %cusan_warn412, %mem.cont406
  %139 = load float, ptr %45, align 4, !dbg !89, !tbaa !28
  %140 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %132, !dbg !90
  %cusan_lowerV414 = ptrtoint ptr %140 to i64, !dbg !90
  %141 = add i64 %cusan_lowerV414, 4, !dbg !90
  %cusan_isInvalidRight415 = icmp ugt i64 %141, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !90
  %cusan_accessOff416 = sub i64 %cusan_lowerV414, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !90
  %cusan_isInvalidLeft417 = icmp slt i64 %cusan_accessOff416, 0, !dbg !90
  %cusan_isInvalid418 = or i1 %cusan_isInvalidRight415, %cusan_isInvalidLeft417, !dbg !90
  br i1 %cusan_isInvalid418, label %cusan_warn419, label %mem.cont420, !dbg !90, !prof !19

mem.cont420:                                      ; preds = %cusan_warn419, %mem.cont413
  %142 = load float, ptr %140, align 4, !dbg !90, !tbaa !28
  %143 = fadd contract float %139, %142, !dbg !91
  %cusan_lowerV421 = ptrtoint ptr %45 to i64, !dbg !92
  %144 = add i64 %cusan_lowerV421, 4, !dbg !92
  %cusan_isInvalidRight422 = icmp ugt i64 %144, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !92
  %cusan_accessOff423 = sub i64 %cusan_lowerV421, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !92
  %cusan_isInvalidLeft424 = icmp slt i64 %cusan_accessOff423, 0, !dbg !92
  %cusan_isInvalid425 = or i1 %cusan_isInvalidRight422, %cusan_isInvalidLeft424, !dbg !92
  br i1 %cusan_isInvalid425, label %cusan_warn426, label %mem.cont427, !dbg !92, !prof !19

mem.cont427:                                      ; preds = %cusan_warn426, %mem.cont420
  store float %143, ptr %45, align 4, !dbg !92, !tbaa !28
  br label %145, !dbg !93

145:                                              ; preds = %mem.cont427, %125
  tail call void @llvm.nvvm.barrier0(), !dbg !94
  %146 = and i32 %42, 63, !dbg !83
  %147 = icmp eq i32 %146, 0, !dbg !83
  br i1 %147, label %148, label %165, !dbg !83

148:                                              ; preds = %145
  %cusan_lowerV428 = ptrtoint ptr %44 to i64, !dbg !84
  %149 = add i64 %cusan_lowerV428, 4, !dbg !84
  %cusan_isInvalidRight429 = icmp ugt i64 %149, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !84
  %cusan_accessOff430 = sub i64 %cusan_lowerV428, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft431 = icmp slt i64 %cusan_accessOff430, 0, !dbg !84
  %cusan_isInvalid432 = or i1 %cusan_isInvalidRight429, %cusan_isInvalidLeft431, !dbg !84
  br i1 %cusan_isInvalid432, label %cusan_warn433, label %mem.cont434, !dbg !84, !prof !19

mem.cont434:                                      ; preds = %cusan_warn433, %148
  %150 = load float, ptr %44, align 4, !dbg !84, !tbaa !28
  %151 = add nsw i32 %19, -32, !dbg !85
  %152 = sext i32 %151 to i64, !dbg !86
  %153 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %152, !dbg !86
  %cusan_lowerV435 = ptrtoint ptr %153 to i64, !dbg !86
  %154 = add i64 %cusan_lowerV435, 4, !dbg !86
  %cusan_isInvalidRight436 = icmp ugt i64 %154, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !86
  %cusan_accessOff437 = sub i64 %cusan_lowerV435, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft438 = icmp slt i64 %cusan_accessOff437, 0, !dbg !86
  %cusan_isInvalid439 = or i1 %cusan_isInvalidRight436, %cusan_isInvalidLeft438, !dbg !86
  br i1 %cusan_isInvalid439, label %cusan_warn440, label %mem.cont441, !dbg !86, !prof !19

mem.cont441:                                      ; preds = %cusan_warn440, %mem.cont434
  %155 = load float, ptr %153, align 4, !dbg !86, !tbaa !28
  %156 = fadd contract float %150, %155, !dbg !87
  %cusan_lowerV442 = ptrtoint ptr %44 to i64, !dbg !88
  %157 = add i64 %cusan_lowerV442, 4, !dbg !88
  %cusan_isInvalidRight443 = icmp ugt i64 %157, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !88
  %cusan_accessOff444 = sub i64 %cusan_lowerV442, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !88
  %cusan_isInvalidLeft445 = icmp slt i64 %cusan_accessOff444, 0, !dbg !88
  %cusan_isInvalid446 = or i1 %cusan_isInvalidRight443, %cusan_isInvalidLeft445, !dbg !88
  br i1 %cusan_isInvalid446, label %cusan_warn447, label %mem.cont448, !dbg !88, !prof !19

mem.cont448:                                      ; preds = %cusan_warn447, %mem.cont441
  store float %156, ptr %44, align 4, !dbg !88, !tbaa !28
  %cusan_lowerV449 = ptrtoint ptr %45 to i64, !dbg !89
  %158 = add i64 %cusan_lowerV449, 4, !dbg !89
  %cusan_isInvalidRight450 = icmp ugt i64 %158, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !89
  %cusan_accessOff451 = sub i64 %cusan_lowerV449, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !89
  %cusan_isInvalidLeft452 = icmp slt i64 %cusan_accessOff451, 0, !dbg !89
  %cusan_isInvalid453 = or i1 %cusan_isInvalidRight450, %cusan_isInvalidLeft452, !dbg !89
  br i1 %cusan_isInvalid453, label %cusan_warn454, label %mem.cont455, !dbg !89, !prof !19

mem.cont455:                                      ; preds = %cusan_warn454, %mem.cont448
  %159 = load float, ptr %45, align 4, !dbg !89, !tbaa !28
  %160 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %152, !dbg !90
  %cusan_lowerV456 = ptrtoint ptr %160 to i64, !dbg !90
  %161 = add i64 %cusan_lowerV456, 4, !dbg !90
  %cusan_isInvalidRight457 = icmp ugt i64 %161, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !90
  %cusan_accessOff458 = sub i64 %cusan_lowerV456, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !90
  %cusan_isInvalidLeft459 = icmp slt i64 %cusan_accessOff458, 0, !dbg !90
  %cusan_isInvalid460 = or i1 %cusan_isInvalidRight457, %cusan_isInvalidLeft459, !dbg !90
  br i1 %cusan_isInvalid460, label %cusan_warn461, label %mem.cont462, !dbg !90, !prof !19

mem.cont462:                                      ; preds = %cusan_warn461, %mem.cont455
  %162 = load float, ptr %160, align 4, !dbg !90, !tbaa !28
  %163 = fadd contract float %159, %162, !dbg !91
  %cusan_lowerV463 = ptrtoint ptr %45 to i64, !dbg !92
  %164 = add i64 %cusan_lowerV463, 4, !dbg !92
  %cusan_isInvalidRight464 = icmp ugt i64 %164, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !92
  %cusan_accessOff465 = sub i64 %cusan_lowerV463, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !92
  %cusan_isInvalidLeft466 = icmp slt i64 %cusan_accessOff465, 0, !dbg !92
  %cusan_isInvalid467 = or i1 %cusan_isInvalidRight464, %cusan_isInvalidLeft466, !dbg !92
  br i1 %cusan_isInvalid467, label %cusan_warn468, label %mem.cont469, !dbg !92, !prof !19

mem.cont469:                                      ; preds = %cusan_warn468, %mem.cont462
  store float %163, ptr %45, align 4, !dbg !92, !tbaa !28
  br label %165, !dbg !93

165:                                              ; preds = %mem.cont469, %145
  tail call void @llvm.nvvm.barrier0(), !dbg !94
  %166 = and i32 %42, 127, !dbg !83
  %167 = icmp eq i32 %166, 0, !dbg !83
  br i1 %167, label %168, label %185, !dbg !83

168:                                              ; preds = %165
  %cusan_lowerV470 = ptrtoint ptr %44 to i64, !dbg !84
  %169 = add i64 %cusan_lowerV470, 4, !dbg !84
  %cusan_isInvalidRight471 = icmp ugt i64 %169, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !84
  %cusan_accessOff472 = sub i64 %cusan_lowerV470, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft473 = icmp slt i64 %cusan_accessOff472, 0, !dbg !84
  %cusan_isInvalid474 = or i1 %cusan_isInvalidRight471, %cusan_isInvalidLeft473, !dbg !84
  br i1 %cusan_isInvalid474, label %cusan_warn475, label %mem.cont476, !dbg !84, !prof !19

mem.cont476:                                      ; preds = %cusan_warn475, %168
  %170 = load float, ptr %44, align 4, !dbg !84, !tbaa !28
  %171 = add nsw i32 %19, -64, !dbg !85
  %172 = sext i32 %171 to i64, !dbg !86
  %173 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %172, !dbg !86
  %cusan_lowerV477 = ptrtoint ptr %173 to i64, !dbg !86
  %174 = add i64 %cusan_lowerV477, 4, !dbg !86
  %cusan_isInvalidRight478 = icmp ugt i64 %174, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !86
  %cusan_accessOff479 = sub i64 %cusan_lowerV477, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft480 = icmp slt i64 %cusan_accessOff479, 0, !dbg !86
  %cusan_isInvalid481 = or i1 %cusan_isInvalidRight478, %cusan_isInvalidLeft480, !dbg !86
  br i1 %cusan_isInvalid481, label %cusan_warn482, label %mem.cont483, !dbg !86, !prof !19

mem.cont483:                                      ; preds = %cusan_warn482, %mem.cont476
  %175 = load float, ptr %173, align 4, !dbg !86, !tbaa !28
  %176 = fadd contract float %170, %175, !dbg !87
  %cusan_lowerV484 = ptrtoint ptr %44 to i64, !dbg !88
  %177 = add i64 %cusan_lowerV484, 4, !dbg !88
  %cusan_isInvalidRight485 = icmp ugt i64 %177, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !88
  %cusan_accessOff486 = sub i64 %cusan_lowerV484, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !88
  %cusan_isInvalidLeft487 = icmp slt i64 %cusan_accessOff486, 0, !dbg !88
  %cusan_isInvalid488 = or i1 %cusan_isInvalidRight485, %cusan_isInvalidLeft487, !dbg !88
  br i1 %cusan_isInvalid488, label %cusan_warn489, label %mem.cont490, !dbg !88, !prof !19

mem.cont490:                                      ; preds = %cusan_warn489, %mem.cont483
  store float %176, ptr %44, align 4, !dbg !88, !tbaa !28
  %cusan_lowerV491 = ptrtoint ptr %45 to i64, !dbg !89
  %178 = add i64 %cusan_lowerV491, 4, !dbg !89
  %cusan_isInvalidRight492 = icmp ugt i64 %178, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !89
  %cusan_accessOff493 = sub i64 %cusan_lowerV491, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !89
  %cusan_isInvalidLeft494 = icmp slt i64 %cusan_accessOff493, 0, !dbg !89
  %cusan_isInvalid495 = or i1 %cusan_isInvalidRight492, %cusan_isInvalidLeft494, !dbg !89
  br i1 %cusan_isInvalid495, label %cusan_warn496, label %mem.cont497, !dbg !89, !prof !19

mem.cont497:                                      ; preds = %cusan_warn496, %mem.cont490
  %179 = load float, ptr %45, align 4, !dbg !89, !tbaa !28
  %180 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %172, !dbg !90
  %cusan_lowerV498 = ptrtoint ptr %180 to i64, !dbg !90
  %181 = add i64 %cusan_lowerV498, 4, !dbg !90
  %cusan_isInvalidRight499 = icmp ugt i64 %181, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !90
  %cusan_accessOff500 = sub i64 %cusan_lowerV498, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !90
  %cusan_isInvalidLeft501 = icmp slt i64 %cusan_accessOff500, 0, !dbg !90
  %cusan_isInvalid502 = or i1 %cusan_isInvalidRight499, %cusan_isInvalidLeft501, !dbg !90
  br i1 %cusan_isInvalid502, label %cusan_warn503, label %mem.cont504, !dbg !90, !prof !19

mem.cont504:                                      ; preds = %cusan_warn503, %mem.cont497
  %182 = load float, ptr %180, align 4, !dbg !90, !tbaa !28
  %183 = fadd contract float %179, %182, !dbg !91
  %cusan_lowerV505 = ptrtoint ptr %45 to i64, !dbg !92
  %184 = add i64 %cusan_lowerV505, 4, !dbg !92
  %cusan_isInvalidRight506 = icmp ugt i64 %184, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !92
  %cusan_accessOff507 = sub i64 %cusan_lowerV505, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !92
  %cusan_isInvalidLeft508 = icmp slt i64 %cusan_accessOff507, 0, !dbg !92
  %cusan_isInvalid509 = or i1 %cusan_isInvalidRight506, %cusan_isInvalidLeft508, !dbg !92
  br i1 %cusan_isInvalid509, label %cusan_warn510, label %mem.cont511, !dbg !92, !prof !19

mem.cont511:                                      ; preds = %cusan_warn510, %mem.cont504
  store float %183, ptr %45, align 4, !dbg !92, !tbaa !28
  br label %185, !dbg !93

185:                                              ; preds = %mem.cont511, %165
  tail call void @llvm.nvvm.barrier0(), !dbg !94
  %186 = and i32 %42, 255, !dbg !83
  %187 = icmp eq i32 %186, 0, !dbg !83
  br i1 %187, label %188, label %205, !dbg !83

188:                                              ; preds = %185
  %cusan_lowerV512 = ptrtoint ptr %44 to i64, !dbg !84
  %189 = add i64 %cusan_lowerV512, 4, !dbg !84
  %cusan_isInvalidRight513 = icmp ugt i64 %189, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !84
  %cusan_accessOff514 = sub i64 %cusan_lowerV512, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft515 = icmp slt i64 %cusan_accessOff514, 0, !dbg !84
  %cusan_isInvalid516 = or i1 %cusan_isInvalidRight513, %cusan_isInvalidLeft515, !dbg !84
  br i1 %cusan_isInvalid516, label %cusan_warn517, label %mem.cont518, !dbg !84, !prof !19

mem.cont518:                                      ; preds = %cusan_warn517, %188
  %190 = load float, ptr %44, align 4, !dbg !84, !tbaa !28
  %191 = add nsw i32 %19, -128, !dbg !85
  %192 = sext i32 %191 to i64, !dbg !86
  %193 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %192, !dbg !86
  %cusan_lowerV519 = ptrtoint ptr %193 to i64, !dbg !86
  %194 = add i64 %cusan_lowerV519, 4, !dbg !86
  %cusan_isInvalidRight520 = icmp ugt i64 %194, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !86
  %cusan_accessOff521 = sub i64 %cusan_lowerV519, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft522 = icmp slt i64 %cusan_accessOff521, 0, !dbg !86
  %cusan_isInvalid523 = or i1 %cusan_isInvalidRight520, %cusan_isInvalidLeft522, !dbg !86
  br i1 %cusan_isInvalid523, label %cusan_warn524, label %mem.cont525, !dbg !86, !prof !19

mem.cont525:                                      ; preds = %cusan_warn524, %mem.cont518
  %195 = load float, ptr %193, align 4, !dbg !86, !tbaa !28
  %196 = fadd contract float %190, %195, !dbg !87
  %cusan_lowerV526 = ptrtoint ptr %44 to i64, !dbg !88
  %197 = add i64 %cusan_lowerV526, 4, !dbg !88
  %cusan_isInvalidRight527 = icmp ugt i64 %197, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !88
  %cusan_accessOff528 = sub i64 %cusan_lowerV526, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !88
  %cusan_isInvalidLeft529 = icmp slt i64 %cusan_accessOff528, 0, !dbg !88
  %cusan_isInvalid530 = or i1 %cusan_isInvalidRight527, %cusan_isInvalidLeft529, !dbg !88
  br i1 %cusan_isInvalid530, label %cusan_warn531, label %mem.cont532, !dbg !88, !prof !19

mem.cont532:                                      ; preds = %cusan_warn531, %mem.cont525
  store float %196, ptr %44, align 4, !dbg !88, !tbaa !28
  %cusan_lowerV533 = ptrtoint ptr %45 to i64, !dbg !89
  %198 = add i64 %cusan_lowerV533, 4, !dbg !89
  %cusan_isInvalidRight534 = icmp ugt i64 %198, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !89
  %cusan_accessOff535 = sub i64 %cusan_lowerV533, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !89
  %cusan_isInvalidLeft536 = icmp slt i64 %cusan_accessOff535, 0, !dbg !89
  %cusan_isInvalid537 = or i1 %cusan_isInvalidRight534, %cusan_isInvalidLeft536, !dbg !89
  br i1 %cusan_isInvalid537, label %cusan_warn538, label %mem.cont539, !dbg !89, !prof !19

mem.cont539:                                      ; preds = %cusan_warn538, %mem.cont532
  %199 = load float, ptr %45, align 4, !dbg !89, !tbaa !28
  %200 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %192, !dbg !90
  %cusan_lowerV540 = ptrtoint ptr %200 to i64, !dbg !90
  %201 = add i64 %cusan_lowerV540, 4, !dbg !90
  %cusan_isInvalidRight541 = icmp ugt i64 %201, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !90
  %cusan_accessOff542 = sub i64 %cusan_lowerV540, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !90
  %cusan_isInvalidLeft543 = icmp slt i64 %cusan_accessOff542, 0, !dbg !90
  %cusan_isInvalid544 = or i1 %cusan_isInvalidRight541, %cusan_isInvalidLeft543, !dbg !90
  br i1 %cusan_isInvalid544, label %cusan_warn545, label %mem.cont546, !dbg !90, !prof !19

mem.cont546:                                      ; preds = %cusan_warn545, %mem.cont539
  %202 = load float, ptr %200, align 4, !dbg !90, !tbaa !28
  %203 = fadd contract float %199, %202, !dbg !91
  %cusan_lowerV547 = ptrtoint ptr %45 to i64, !dbg !92
  %204 = add i64 %cusan_lowerV547, 4, !dbg !92
  %cusan_isInvalidRight548 = icmp ugt i64 %204, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !92
  %cusan_accessOff549 = sub i64 %cusan_lowerV547, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !92
  %cusan_isInvalidLeft550 = icmp slt i64 %cusan_accessOff549, 0, !dbg !92
  %cusan_isInvalid551 = or i1 %cusan_isInvalidRight548, %cusan_isInvalidLeft550, !dbg !92
  br i1 %cusan_isInvalid551, label %cusan_warn552, label %mem.cont553, !dbg !92, !prof !19

mem.cont553:                                      ; preds = %cusan_warn552, %mem.cont546
  store float %203, ptr %45, align 4, !dbg !92, !tbaa !28
  br label %205, !dbg !93

205:                                              ; preds = %mem.cont553, %185
  tail call void @llvm.nvvm.barrier0(), !dbg !94
  %206 = and i32 %42, 511, !dbg !83
  %207 = icmp eq i32 %206, 0, !dbg !83
  br i1 %207, label %208, label %225, !dbg !83

208:                                              ; preds = %205
  %cusan_lowerV554 = ptrtoint ptr %44 to i64, !dbg !84
  %209 = add i64 %cusan_lowerV554, 4, !dbg !84
  %cusan_isInvalidRight555 = icmp ugt i64 %209, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !84
  %cusan_accessOff556 = sub i64 %cusan_lowerV554, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft557 = icmp slt i64 %cusan_accessOff556, 0, !dbg !84
  %cusan_isInvalid558 = or i1 %cusan_isInvalidRight555, %cusan_isInvalidLeft557, !dbg !84
  br i1 %cusan_isInvalid558, label %cusan_warn559, label %mem.cont560, !dbg !84, !prof !19

mem.cont560:                                      ; preds = %cusan_warn559, %208
  %210 = load float, ptr %44, align 4, !dbg !84, !tbaa !28
  %211 = add nsw i32 %19, -256, !dbg !85
  %212 = sext i32 %211 to i64, !dbg !86
  %213 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %212, !dbg !86
  %cusan_lowerV561 = ptrtoint ptr %213 to i64, !dbg !86
  %214 = add i64 %cusan_lowerV561, 4, !dbg !86
  %cusan_isInvalidRight562 = icmp ugt i64 %214, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !86
  %cusan_accessOff563 = sub i64 %cusan_lowerV561, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft564 = icmp slt i64 %cusan_accessOff563, 0, !dbg !86
  %cusan_isInvalid565 = or i1 %cusan_isInvalidRight562, %cusan_isInvalidLeft564, !dbg !86
  br i1 %cusan_isInvalid565, label %cusan_warn566, label %mem.cont567, !dbg !86, !prof !19

mem.cont567:                                      ; preds = %cusan_warn566, %mem.cont560
  %215 = load float, ptr %213, align 4, !dbg !86, !tbaa !28
  %216 = fadd contract float %210, %215, !dbg !87
  %cusan_lowerV568 = ptrtoint ptr %44 to i64, !dbg !88
  %217 = add i64 %cusan_lowerV568, 4, !dbg !88
  %cusan_isInvalidRight569 = icmp ugt i64 %217, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !88
  %cusan_accessOff570 = sub i64 %cusan_lowerV568, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !88
  %cusan_isInvalidLeft571 = icmp slt i64 %cusan_accessOff570, 0, !dbg !88
  %cusan_isInvalid572 = or i1 %cusan_isInvalidRight569, %cusan_isInvalidLeft571, !dbg !88
  br i1 %cusan_isInvalid572, label %cusan_warn573, label %mem.cont574, !dbg !88, !prof !19

mem.cont574:                                      ; preds = %cusan_warn573, %mem.cont567
  store float %216, ptr %44, align 4, !dbg !88, !tbaa !28
  %cusan_lowerV575 = ptrtoint ptr %45 to i64, !dbg !89
  %218 = add i64 %cusan_lowerV575, 4, !dbg !89
  %cusan_isInvalidRight576 = icmp ugt i64 %218, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !89
  %cusan_accessOff577 = sub i64 %cusan_lowerV575, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !89
  %cusan_isInvalidLeft578 = icmp slt i64 %cusan_accessOff577, 0, !dbg !89
  %cusan_isInvalid579 = or i1 %cusan_isInvalidRight576, %cusan_isInvalidLeft578, !dbg !89
  br i1 %cusan_isInvalid579, label %cusan_warn580, label %mem.cont581, !dbg !89, !prof !19

mem.cont581:                                      ; preds = %cusan_warn580, %mem.cont574
  %219 = load float, ptr %45, align 4, !dbg !89, !tbaa !28
  %220 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %212, !dbg !90
  %cusan_lowerV582 = ptrtoint ptr %220 to i64, !dbg !90
  %221 = add i64 %cusan_lowerV582, 4, !dbg !90
  %cusan_isInvalidRight583 = icmp ugt i64 %221, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !90
  %cusan_accessOff584 = sub i64 %cusan_lowerV582, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !90
  %cusan_isInvalidLeft585 = icmp slt i64 %cusan_accessOff584, 0, !dbg !90
  %cusan_isInvalid586 = or i1 %cusan_isInvalidRight583, %cusan_isInvalidLeft585, !dbg !90
  br i1 %cusan_isInvalid586, label %cusan_warn587, label %mem.cont588, !dbg !90, !prof !19

mem.cont588:                                      ; preds = %cusan_warn587, %mem.cont581
  %222 = load float, ptr %220, align 4, !dbg !90, !tbaa !28
  %223 = fadd contract float %219, %222, !dbg !91
  %cusan_lowerV589 = ptrtoint ptr %45 to i64, !dbg !92
  %224 = add i64 %cusan_lowerV589, 4, !dbg !92
  %cusan_isInvalidRight590 = icmp ugt i64 %224, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !92
  %cusan_accessOff591 = sub i64 %cusan_lowerV589, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !92
  %cusan_isInvalidLeft592 = icmp slt i64 %cusan_accessOff591, 0, !dbg !92
  %cusan_isInvalid593 = or i1 %cusan_isInvalidRight590, %cusan_isInvalidLeft592, !dbg !92
  br i1 %cusan_isInvalid593, label %cusan_warn594, label %mem.cont595, !dbg !92, !prof !19

mem.cont595:                                      ; preds = %cusan_warn594, %mem.cont588
  store float %223, ptr %45, align 4, !dbg !92, !tbaa !28
  br label %225, !dbg !93

225:                                              ; preds = %mem.cont595, %205
  tail call void @llvm.nvvm.barrier0(), !dbg !94
  %226 = icmp eq i32 %19, 511, !dbg !95
  br i1 %226, label %227, label %531, !dbg !95

227:                                              ; preds = %225
  %228 = mul nsw i32 %2, %18
  %229 = shl nsw i32 %228, 9
  %230 = sext i32 %229 to i64
  %231 = getelementptr inbounds float, ptr %4, i64 %230
  %cusan_origPtrInt30 = ptrtoint ptr %4 to i64
  %cusan_gepPtrInt31 = ptrtoint ptr %231 to i64
  %cusan_isLocalShifted32 = lshr i64 %cusan_origPtrInt30, 48
  %cusan_isLocal33 = and i64 %cusan_isLocalShifted32, 1
  %cusan_dynOff34 = mul i64 %cusan_isLocal33, 8
  %cusan_dynOff35 = add i64 %cusan_dynOff34, 41
  %cusan_tagPart36 = lshr i64 %cusan_origPtrInt30, %cusan_dynOff35
  %cusan_tag37 = and i64 %cusan_tagPart36, 63
  %cusan_shiftBaseSize38 = add i64 %cusan_tag37, 3
  %cusan_leastBits39 = xor i64 %cusan_origPtrInt30, %cusan_gepPtrInt31
  %cusan_isInvalid40 = lshr i64 %cusan_leastBits39, %cusan_shiftBaseSize38
  %cusan_isInvalidCmp41 = icmp ugt i64 %cusan_isInvalid40, 0
  %cusan_isInvalidZExt42 = zext i1 %cusan_isInvalidCmp41 to i64
  %cusan_isInvalidShifted43 = shl i64 %cusan_isInvalidZExt42, 63
  %cusan_newGEPInt44 = or i64 %cusan_gepPtrInt31, %cusan_isInvalidShifted43
  %cusan_newGEP45 = inttoptr i64 %cusan_newGEPInt44 to ptr
  %232 = getelementptr inbounds float, ptr %3, i64 %230
  %cusan_origPtrInt46 = ptrtoint ptr %3 to i64, !dbg !96
  %cusan_gepPtrInt47 = ptrtoint ptr %232 to i64, !dbg !96
  %cusan_isLocalShifted48 = lshr i64 %cusan_origPtrInt46, 48, !dbg !96
  %cusan_isLocal49 = and i64 %cusan_isLocalShifted48, 1, !dbg !96
  %cusan_dynOff50 = mul i64 %cusan_isLocal49, 8, !dbg !96
  %cusan_dynOff51 = add i64 %cusan_dynOff50, 41, !dbg !96
  %cusan_tagPart52 = lshr i64 %cusan_origPtrInt46, %cusan_dynOff51, !dbg !96
  %cusan_tag53 = and i64 %cusan_tagPart52, 63, !dbg !96
  %cusan_shiftBaseSize54 = add i64 %cusan_tag53, 3, !dbg !96
  %cusan_leastBits55 = xor i64 %cusan_origPtrInt46, %cusan_gepPtrInt47, !dbg !96
  %cusan_isInvalid56 = lshr i64 %cusan_leastBits55, %cusan_shiftBaseSize54, !dbg !96
  %cusan_isInvalidCmp57 = icmp ugt i64 %cusan_isInvalid56, 0, !dbg !96
  %cusan_isInvalidZExt58 = zext i1 %cusan_isInvalidCmp57 to i64, !dbg !96
  %cusan_isInvalidShifted59 = shl i64 %cusan_isInvalidZExt58, 63, !dbg !96
  %cusan_newGEPInt60 = or i64 %cusan_gepPtrInt47, %cusan_isInvalidShifted59, !dbg !96
  %cusan_newGEP61 = inttoptr i64 %cusan_newGEPInt60 to ptr, !dbg !96
  %cusan_isInvalidRight596 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 2044) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !96
  %cusan_isInvalidLeft597 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 2044) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64)), 0, !dbg !96
  %cusan_isInvalid598 = or i1 %cusan_isInvalidRight596, %cusan_isInvalidLeft597, !dbg !96
  br i1 %cusan_isInvalid598, label %cusan_warn599, label %mem.cont600, !dbg !96, !prof !19

mem.cont600:                                      ; preds = %cusan_warn599, %227
  %233 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 2044), align 4, !dbg !96, !tbaa !28
  %cusan_ptrInt601 = ptrtoint ptr %cusan_newGEP61 to i64, !dbg !97
  %cusan_isInvalidPtr602 = icmp uge i64 %cusan_ptrInt601, -9223372036854775808, !dbg !97
  %cusan_rawPtrInt603 = and i64 %cusan_ptrInt601, -1152640029630136321, !dbg !97
  %cusan_rawPtr604 = inttoptr i64 %cusan_rawPtrInt603 to ptr, !dbg !97
  %cusan_isLocalShifted605 = lshr i64 %cusan_ptrInt601, 48, !dbg !97
  %cusan_isLocal606 = and i64 %cusan_isLocalShifted605, 1, !dbg !97
  %cusan_dynOff607 = mul i64 %cusan_isLocal606, 8, !dbg !97
  %cusan_dynOff608 = add i64 %cusan_dynOff607, 41, !dbg !97
  %cusan_ptrEpoch609 = lshr i64 %cusan_ptrInt601, 54, !dbg !97
  %cusan_ptrEpochCast610 = trunc i64 %cusan_ptrEpoch609 to i8, !dbg !97
  %cusan_isEpochInvalid611 = icmp ugt i8 %cusan_ptrEpochCast610, %cusan_epochRem, !dbg !97
  %cusan_isLocali1612 = trunc i64 %cusan_isLocal606 to i1, !dbg !97
  %cusan_isEpochInvalidOrPtr613 = and i1 %cusan_isEpochInvalid611, %cusan_isLocali1612, !dbg !97
  %cusan_tagPart614 = lshr i64 %cusan_ptrInt601, %cusan_dynOff608, !dbg !97
  %cusan_tag615 = and i64 %cusan_tagPart614, 63, !dbg !97
  %cusan_alignMask616 = shl i64 8, %cusan_tag615, !dbg !97
  %cusan_alignMask617 = sub i64 %cusan_alignMask616, 1, !dbg !97
  %cusan_alignMask618 = xor i64 %cusan_alignMask617, -1, !dbg !97
  %cusan_alignedPtrInt619 = and i64 %cusan_rawPtrInt603, %cusan_alignMask618, !dbg !97
  %cusan_alignedPtr620 = inttoptr i64 %cusan_alignedPtrInt619 to ptr, !dbg !97
  %cusan_exactSize621 = load i64, ptr %cusan_alignedPtr620, align 8, !dbg !97
  %cusan_bound622 = add i64 %cusan_rawPtrInt603, 4, !dbg !97
  %cusan_sizeBound623 = add i64 %cusan_alignedPtrInt619, %cusan_exactSize621, !dbg !97
  %cusan_isInvalid624 = icmp ugt i64 %cusan_bound622, %cusan_sizeBound623, !dbg !97
  %cusan_accessOff625 = sub i64 %cusan_rawPtrInt603, %cusan_alignedPtrInt619, !dbg !97
  %cusan_isInvalidLeft626 = icmp slt i64 %cusan_accessOff625, 8, !dbg !97
  %cusan_isInvalid627 = or i1 %cusan_isInvalid624, %cusan_isInvalidLeft626, !dbg !97
  %cusan_isInvalidFinal628 = or i1 %cusan_isInvalid627, %cusan_isInvalidPtr602, !dbg !97
  %cusan_isInvalidOrEpoch629 = or i1 %cusan_isInvalidFinal628, %cusan_isEpochInvalidOrPtr613, !dbg !97
  br i1 %cusan_isInvalidOrEpoch629, label %cusan_warn630, label %mem.cont631, !dbg !97, !prof !19

mem.cont631:                                      ; preds = %cusan_warn630, %mem.cont600
  store float %233, ptr %cusan_rawPtr604, align 4, !dbg !97, !tbaa !28, !cusan_instrumented !14
  %cusan_isInvalidRight632 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 2044) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !98
  %cusan_isInvalidLeft633 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 2044) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64)), 0, !dbg !98
  %cusan_isInvalid634 = or i1 %cusan_isInvalidRight632, %cusan_isInvalidLeft633, !dbg !98
  br i1 %cusan_isInvalid634, label %cusan_warn635, label %mem.cont636, !dbg !98, !prof !19

mem.cont636:                                      ; preds = %cusan_warn635, %mem.cont631
  %234 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 2044), align 4, !dbg !98, !tbaa !28
  %cusan_ptrInt637 = ptrtoint ptr %cusan_newGEP45 to i64, !dbg !99
  %cusan_isInvalidPtr638 = icmp uge i64 %cusan_ptrInt637, -9223372036854775808, !dbg !99
  %cusan_rawPtrInt639 = and i64 %cusan_ptrInt637, -1152640029630136321, !dbg !99
  %cusan_rawPtr640 = inttoptr i64 %cusan_rawPtrInt639 to ptr, !dbg !99
  %cusan_isLocalShifted641 = lshr i64 %cusan_ptrInt637, 48, !dbg !99
  %cusan_isLocal642 = and i64 %cusan_isLocalShifted641, 1, !dbg !99
  %cusan_dynOff643 = mul i64 %cusan_isLocal642, 8, !dbg !99
  %cusan_dynOff644 = add i64 %cusan_dynOff643, 41, !dbg !99
  %cusan_ptrEpoch645 = lshr i64 %cusan_ptrInt637, 54, !dbg !99
  %cusan_ptrEpochCast646 = trunc i64 %cusan_ptrEpoch645 to i8, !dbg !99
  %cusan_isEpochInvalid647 = icmp ugt i8 %cusan_ptrEpochCast646, %cusan_epochRem, !dbg !99
  %cusan_isLocali1648 = trunc i64 %cusan_isLocal642 to i1, !dbg !99
  %cusan_isEpochInvalidOrPtr649 = and i1 %cusan_isEpochInvalid647, %cusan_isLocali1648, !dbg !99
  %cusan_tagPart650 = lshr i64 %cusan_ptrInt637, %cusan_dynOff644, !dbg !99
  %cusan_tag651 = and i64 %cusan_tagPart650, 63, !dbg !99
  %cusan_alignMask652 = shl i64 8, %cusan_tag651, !dbg !99
  %cusan_alignMask653 = sub i64 %cusan_alignMask652, 1, !dbg !99
  %cusan_alignMask654 = xor i64 %cusan_alignMask653, -1, !dbg !99
  %cusan_alignedPtrInt655 = and i64 %cusan_rawPtrInt639, %cusan_alignMask654, !dbg !99
  %cusan_alignedPtr656 = inttoptr i64 %cusan_alignedPtrInt655 to ptr, !dbg !99
  %cusan_exactSize657 = load i64, ptr %cusan_alignedPtr656, align 8, !dbg !99
  %cusan_bound658 = add i64 %cusan_rawPtrInt639, 4, !dbg !99
  %cusan_sizeBound659 = add i64 %cusan_alignedPtrInt655, %cusan_exactSize657, !dbg !99
  %cusan_isInvalid660 = icmp ugt i64 %cusan_bound658, %cusan_sizeBound659, !dbg !99
  %cusan_accessOff661 = sub i64 %cusan_rawPtrInt639, %cusan_alignedPtrInt655, !dbg !99
  %cusan_isInvalidLeft662 = icmp slt i64 %cusan_accessOff661, 8, !dbg !99
  %cusan_isInvalid663 = or i1 %cusan_isInvalid660, %cusan_isInvalidLeft662, !dbg !99
  %cusan_isInvalidFinal664 = or i1 %cusan_isInvalid663, %cusan_isInvalidPtr638, !dbg !99
  %cusan_isInvalidOrEpoch665 = or i1 %cusan_isInvalidFinal664, %cusan_isEpochInvalidOrPtr649, !dbg !99
  br i1 %cusan_isInvalidOrEpoch665, label %cusan_warn666, label %mem.cont667, !dbg !99, !prof !19

mem.cont667:                                      ; preds = %cusan_warn666, %mem.cont636
  store float %234, ptr %cusan_rawPtr640, align 4, !dbg !99, !tbaa !28, !cusan_instrumented !14
  br label %531, !dbg !100

235:                                              ; preds = %39
  %236 = add nsw i32 %22, -1, !dbg !101
  %237 = icmp eq i32 %18, %236, !dbg !102
  br i1 %237, label %238, label %258, !dbg !102

238:                                              ; preds = %235
  %239 = icmp slt i32 %25, 2, !dbg !103
  %240 = select i1 %239, i32 0, i32 2, !dbg !103
  %241 = icmp slt i32 %25, 4, !dbg !103
  %242 = select i1 %241, i32 %240, i32 4, !dbg !103
  %243 = icmp slt i32 %25, 8, !dbg !103
  %244 = select i1 %243, i32 %242, i32 8, !dbg !103
  %245 = icmp slt i32 %25, 16, !dbg !103
  %246 = select i1 %245, i32 %244, i32 16, !dbg !103
  %247 = icmp slt i32 %25, 32, !dbg !103
  %248 = select i1 %247, i32 %246, i32 32, !dbg !103
  %249 = icmp slt i32 %25, 64, !dbg !103
  %250 = select i1 %249, i32 %248, i32 64, !dbg !103
  %251 = icmp slt i32 %25, 128, !dbg !103
  %252 = select i1 %251, i32 %250, i32 128, !dbg !103
  %253 = icmp slt i32 %25, 256, !dbg !103
  %254 = select i1 %253, i32 %252, i32 256, !dbg !103
  %255 = icmp ugt i32 %24, 2147483135, !dbg !103
  %256 = select i1 %255, i32 %254, i32 512, !dbg !103
  %257 = icmp eq i32 %256, 0, !dbg !104
  br i1 %257, label %.loopexit, label %452, !dbg !105

258:                                              ; preds = %235
  %259 = add nuw nsw i32 %19, 1
  %260 = zext nneg i32 %19 to i64
  %261 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %260
  %262 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %260
  %263 = and i32 %19, 1, !dbg !106
  %264 = icmp eq i32 %263, 0, !dbg !106
  br i1 %264, label %282, label %265, !dbg !106

265:                                              ; preds = %258
  %cusan_lowerV668 = ptrtoint ptr %261 to i64, !dbg !107
  %266 = add i64 %cusan_lowerV668, 4, !dbg !107
  %cusan_isInvalidRight669 = icmp ugt i64 %266, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !107
  %cusan_accessOff670 = sub i64 %cusan_lowerV668, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !107
  %cusan_isInvalidLeft671 = icmp slt i64 %cusan_accessOff670, 0, !dbg !107
  %cusan_isInvalid672 = or i1 %cusan_isInvalidRight669, %cusan_isInvalidLeft671, !dbg !107
  br i1 %cusan_isInvalid672, label %cusan_warn673, label %mem.cont674, !dbg !107, !prof !19

mem.cont674:                                      ; preds = %cusan_warn673, %265
  %267 = load float, ptr %261, align 4, !dbg !107, !tbaa !28
  %268 = add nsw i32 %19, -1, !dbg !108
  %269 = zext nneg i32 %268 to i64, !dbg !109
  %270 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %269, !dbg !109
  %cusan_lowerV675 = ptrtoint ptr %270 to i64, !dbg !109
  %271 = add i64 %cusan_lowerV675, 4, !dbg !109
  %cusan_isInvalidRight676 = icmp ugt i64 %271, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !109
  %cusan_accessOff677 = sub i64 %cusan_lowerV675, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !109
  %cusan_isInvalidLeft678 = icmp slt i64 %cusan_accessOff677, 0, !dbg !109
  %cusan_isInvalid679 = or i1 %cusan_isInvalidRight676, %cusan_isInvalidLeft678, !dbg !109
  br i1 %cusan_isInvalid679, label %cusan_warn680, label %mem.cont681, !dbg !109, !prof !19

mem.cont681:                                      ; preds = %cusan_warn680, %mem.cont674
  %272 = load float, ptr %270, align 4, !dbg !109, !tbaa !28
  %273 = fadd contract float %267, %272, !dbg !110
  %cusan_lowerV682 = ptrtoint ptr %261 to i64, !dbg !111
  %274 = add i64 %cusan_lowerV682, 4, !dbg !111
  %cusan_isInvalidRight683 = icmp ugt i64 %274, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !111
  %cusan_accessOff684 = sub i64 %cusan_lowerV682, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft685 = icmp slt i64 %cusan_accessOff684, 0, !dbg !111
  %cusan_isInvalid686 = or i1 %cusan_isInvalidRight683, %cusan_isInvalidLeft685, !dbg !111
  br i1 %cusan_isInvalid686, label %cusan_warn687, label %mem.cont688, !dbg !111, !prof !19

mem.cont688:                                      ; preds = %cusan_warn687, %mem.cont681
  store float %273, ptr %261, align 4, !dbg !111, !tbaa !28
  %cusan_lowerV689 = ptrtoint ptr %262 to i64, !dbg !112
  %275 = add i64 %cusan_lowerV689, 4, !dbg !112
  %cusan_isInvalidRight690 = icmp ugt i64 %275, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !112
  %cusan_accessOff691 = sub i64 %cusan_lowerV689, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !112
  %cusan_isInvalidLeft692 = icmp slt i64 %cusan_accessOff691, 0, !dbg !112
  %cusan_isInvalid693 = or i1 %cusan_isInvalidRight690, %cusan_isInvalidLeft692, !dbg !112
  br i1 %cusan_isInvalid693, label %cusan_warn694, label %mem.cont695, !dbg !112, !prof !19

mem.cont695:                                      ; preds = %cusan_warn694, %mem.cont688
  %276 = load float, ptr %262, align 4, !dbg !112, !tbaa !28
  %277 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %269, !dbg !113
  %cusan_lowerV696 = ptrtoint ptr %277 to i64, !dbg !113
  %278 = add i64 %cusan_lowerV696, 4, !dbg !113
  %cusan_isInvalidRight697 = icmp ugt i64 %278, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !113
  %cusan_accessOff698 = sub i64 %cusan_lowerV696, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft699 = icmp slt i64 %cusan_accessOff698, 0, !dbg !113
  %cusan_isInvalid700 = or i1 %cusan_isInvalidRight697, %cusan_isInvalidLeft699, !dbg !113
  br i1 %cusan_isInvalid700, label %cusan_warn701, label %mem.cont702, !dbg !113, !prof !19

mem.cont702:                                      ; preds = %cusan_warn701, %mem.cont695
  %279 = load float, ptr %277, align 4, !dbg !113, !tbaa !28
  %280 = fadd contract float %276, %279, !dbg !114
  %cusan_lowerV703 = ptrtoint ptr %262 to i64, !dbg !115
  %281 = add i64 %cusan_lowerV703, 4, !dbg !115
  %cusan_isInvalidRight704 = icmp ugt i64 %281, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !115
  %cusan_accessOff705 = sub i64 %cusan_lowerV703, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !115
  %cusan_isInvalidLeft706 = icmp slt i64 %cusan_accessOff705, 0, !dbg !115
  %cusan_isInvalid707 = or i1 %cusan_isInvalidRight704, %cusan_isInvalidLeft706, !dbg !115
  br i1 %cusan_isInvalid707, label %cusan_warn708, label %mem.cont709, !dbg !115, !prof !19

mem.cont709:                                      ; preds = %cusan_warn708, %mem.cont702
  store float %280, ptr %262, align 4, !dbg !115, !tbaa !28
  br label %282, !dbg !116

282:                                              ; preds = %mem.cont709, %258
  tail call void @llvm.nvvm.barrier0(), !dbg !117
  %283 = and i32 %259, 3, !dbg !106
  %284 = icmp eq i32 %283, 0, !dbg !106
  br i1 %284, label %285, label %302, !dbg !106

285:                                              ; preds = %282
  %cusan_lowerV710 = ptrtoint ptr %261 to i64, !dbg !107
  %286 = add i64 %cusan_lowerV710, 4, !dbg !107
  %cusan_isInvalidRight711 = icmp ugt i64 %286, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !107
  %cusan_accessOff712 = sub i64 %cusan_lowerV710, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !107
  %cusan_isInvalidLeft713 = icmp slt i64 %cusan_accessOff712, 0, !dbg !107
  %cusan_isInvalid714 = or i1 %cusan_isInvalidRight711, %cusan_isInvalidLeft713, !dbg !107
  br i1 %cusan_isInvalid714, label %cusan_warn715, label %mem.cont716, !dbg !107, !prof !19

mem.cont716:                                      ; preds = %cusan_warn715, %285
  %287 = load float, ptr %261, align 4, !dbg !107, !tbaa !28
  %288 = add nsw i32 %19, -2, !dbg !108
  %289 = sext i32 %288 to i64, !dbg !109
  %290 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %289, !dbg !109
  %cusan_lowerV717 = ptrtoint ptr %290 to i64, !dbg !109
  %291 = add i64 %cusan_lowerV717, 4, !dbg !109
  %cusan_isInvalidRight718 = icmp ugt i64 %291, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !109
  %cusan_accessOff719 = sub i64 %cusan_lowerV717, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !109
  %cusan_isInvalidLeft720 = icmp slt i64 %cusan_accessOff719, 0, !dbg !109
  %cusan_isInvalid721 = or i1 %cusan_isInvalidRight718, %cusan_isInvalidLeft720, !dbg !109
  br i1 %cusan_isInvalid721, label %cusan_warn722, label %mem.cont723, !dbg !109, !prof !19

mem.cont723:                                      ; preds = %cusan_warn722, %mem.cont716
  %292 = load float, ptr %290, align 4, !dbg !109, !tbaa !28
  %293 = fadd contract float %287, %292, !dbg !110
  %cusan_lowerV724 = ptrtoint ptr %261 to i64, !dbg !111
  %294 = add i64 %cusan_lowerV724, 4, !dbg !111
  %cusan_isInvalidRight725 = icmp ugt i64 %294, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !111
  %cusan_accessOff726 = sub i64 %cusan_lowerV724, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft727 = icmp slt i64 %cusan_accessOff726, 0, !dbg !111
  %cusan_isInvalid728 = or i1 %cusan_isInvalidRight725, %cusan_isInvalidLeft727, !dbg !111
  br i1 %cusan_isInvalid728, label %cusan_warn729, label %mem.cont730, !dbg !111, !prof !19

mem.cont730:                                      ; preds = %cusan_warn729, %mem.cont723
  store float %293, ptr %261, align 4, !dbg !111, !tbaa !28
  %cusan_lowerV731 = ptrtoint ptr %262 to i64, !dbg !112
  %295 = add i64 %cusan_lowerV731, 4, !dbg !112
  %cusan_isInvalidRight732 = icmp ugt i64 %295, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !112
  %cusan_accessOff733 = sub i64 %cusan_lowerV731, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !112
  %cusan_isInvalidLeft734 = icmp slt i64 %cusan_accessOff733, 0, !dbg !112
  %cusan_isInvalid735 = or i1 %cusan_isInvalidRight732, %cusan_isInvalidLeft734, !dbg !112
  br i1 %cusan_isInvalid735, label %cusan_warn736, label %mem.cont737, !dbg !112, !prof !19

mem.cont737:                                      ; preds = %cusan_warn736, %mem.cont730
  %296 = load float, ptr %262, align 4, !dbg !112, !tbaa !28
  %297 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %289, !dbg !113
  %cusan_lowerV738 = ptrtoint ptr %297 to i64, !dbg !113
  %298 = add i64 %cusan_lowerV738, 4, !dbg !113
  %cusan_isInvalidRight739 = icmp ugt i64 %298, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !113
  %cusan_accessOff740 = sub i64 %cusan_lowerV738, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft741 = icmp slt i64 %cusan_accessOff740, 0, !dbg !113
  %cusan_isInvalid742 = or i1 %cusan_isInvalidRight739, %cusan_isInvalidLeft741, !dbg !113
  br i1 %cusan_isInvalid742, label %cusan_warn743, label %mem.cont744, !dbg !113, !prof !19

mem.cont744:                                      ; preds = %cusan_warn743, %mem.cont737
  %299 = load float, ptr %297, align 4, !dbg !113, !tbaa !28
  %300 = fadd contract float %296, %299, !dbg !114
  %cusan_lowerV745 = ptrtoint ptr %262 to i64, !dbg !115
  %301 = add i64 %cusan_lowerV745, 4, !dbg !115
  %cusan_isInvalidRight746 = icmp ugt i64 %301, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !115
  %cusan_accessOff747 = sub i64 %cusan_lowerV745, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !115
  %cusan_isInvalidLeft748 = icmp slt i64 %cusan_accessOff747, 0, !dbg !115
  %cusan_isInvalid749 = or i1 %cusan_isInvalidRight746, %cusan_isInvalidLeft748, !dbg !115
  br i1 %cusan_isInvalid749, label %cusan_warn750, label %mem.cont751, !dbg !115, !prof !19

mem.cont751:                                      ; preds = %cusan_warn750, %mem.cont744
  store float %300, ptr %262, align 4, !dbg !115, !tbaa !28
  br label %302, !dbg !116

302:                                              ; preds = %mem.cont751, %282
  tail call void @llvm.nvvm.barrier0(), !dbg !117
  %303 = and i32 %259, 7, !dbg !106
  %304 = icmp eq i32 %303, 0, !dbg !106
  br i1 %304, label %305, label %322, !dbg !106

305:                                              ; preds = %302
  %cusan_lowerV752 = ptrtoint ptr %261 to i64, !dbg !107
  %306 = add i64 %cusan_lowerV752, 4, !dbg !107
  %cusan_isInvalidRight753 = icmp ugt i64 %306, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !107
  %cusan_accessOff754 = sub i64 %cusan_lowerV752, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !107
  %cusan_isInvalidLeft755 = icmp slt i64 %cusan_accessOff754, 0, !dbg !107
  %cusan_isInvalid756 = or i1 %cusan_isInvalidRight753, %cusan_isInvalidLeft755, !dbg !107
  br i1 %cusan_isInvalid756, label %cusan_warn757, label %mem.cont758, !dbg !107, !prof !19

mem.cont758:                                      ; preds = %cusan_warn757, %305
  %307 = load float, ptr %261, align 4, !dbg !107, !tbaa !28
  %308 = add nsw i32 %19, -4, !dbg !108
  %309 = sext i32 %308 to i64, !dbg !109
  %310 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %309, !dbg !109
  %cusan_lowerV759 = ptrtoint ptr %310 to i64, !dbg !109
  %311 = add i64 %cusan_lowerV759, 4, !dbg !109
  %cusan_isInvalidRight760 = icmp ugt i64 %311, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !109
  %cusan_accessOff761 = sub i64 %cusan_lowerV759, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !109
  %cusan_isInvalidLeft762 = icmp slt i64 %cusan_accessOff761, 0, !dbg !109
  %cusan_isInvalid763 = or i1 %cusan_isInvalidRight760, %cusan_isInvalidLeft762, !dbg !109
  br i1 %cusan_isInvalid763, label %cusan_warn764, label %mem.cont765, !dbg !109, !prof !19

mem.cont765:                                      ; preds = %cusan_warn764, %mem.cont758
  %312 = load float, ptr %310, align 4, !dbg !109, !tbaa !28
  %313 = fadd contract float %307, %312, !dbg !110
  %cusan_lowerV766 = ptrtoint ptr %261 to i64, !dbg !111
  %314 = add i64 %cusan_lowerV766, 4, !dbg !111
  %cusan_isInvalidRight767 = icmp ugt i64 %314, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !111
  %cusan_accessOff768 = sub i64 %cusan_lowerV766, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft769 = icmp slt i64 %cusan_accessOff768, 0, !dbg !111
  %cusan_isInvalid770 = or i1 %cusan_isInvalidRight767, %cusan_isInvalidLeft769, !dbg !111
  br i1 %cusan_isInvalid770, label %cusan_warn771, label %mem.cont772, !dbg !111, !prof !19

mem.cont772:                                      ; preds = %cusan_warn771, %mem.cont765
  store float %313, ptr %261, align 4, !dbg !111, !tbaa !28
  %cusan_lowerV773 = ptrtoint ptr %262 to i64, !dbg !112
  %315 = add i64 %cusan_lowerV773, 4, !dbg !112
  %cusan_isInvalidRight774 = icmp ugt i64 %315, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !112
  %cusan_accessOff775 = sub i64 %cusan_lowerV773, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !112
  %cusan_isInvalidLeft776 = icmp slt i64 %cusan_accessOff775, 0, !dbg !112
  %cusan_isInvalid777 = or i1 %cusan_isInvalidRight774, %cusan_isInvalidLeft776, !dbg !112
  br i1 %cusan_isInvalid777, label %cusan_warn778, label %mem.cont779, !dbg !112, !prof !19

mem.cont779:                                      ; preds = %cusan_warn778, %mem.cont772
  %316 = load float, ptr %262, align 4, !dbg !112, !tbaa !28
  %317 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %309, !dbg !113
  %cusan_lowerV780 = ptrtoint ptr %317 to i64, !dbg !113
  %318 = add i64 %cusan_lowerV780, 4, !dbg !113
  %cusan_isInvalidRight781 = icmp ugt i64 %318, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !113
  %cusan_accessOff782 = sub i64 %cusan_lowerV780, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft783 = icmp slt i64 %cusan_accessOff782, 0, !dbg !113
  %cusan_isInvalid784 = or i1 %cusan_isInvalidRight781, %cusan_isInvalidLeft783, !dbg !113
  br i1 %cusan_isInvalid784, label %cusan_warn785, label %mem.cont786, !dbg !113, !prof !19

mem.cont786:                                      ; preds = %cusan_warn785, %mem.cont779
  %319 = load float, ptr %317, align 4, !dbg !113, !tbaa !28
  %320 = fadd contract float %316, %319, !dbg !114
  %cusan_lowerV787 = ptrtoint ptr %262 to i64, !dbg !115
  %321 = add i64 %cusan_lowerV787, 4, !dbg !115
  %cusan_isInvalidRight788 = icmp ugt i64 %321, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !115
  %cusan_accessOff789 = sub i64 %cusan_lowerV787, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !115
  %cusan_isInvalidLeft790 = icmp slt i64 %cusan_accessOff789, 0, !dbg !115
  %cusan_isInvalid791 = or i1 %cusan_isInvalidRight788, %cusan_isInvalidLeft790, !dbg !115
  br i1 %cusan_isInvalid791, label %cusan_warn792, label %mem.cont793, !dbg !115, !prof !19

mem.cont793:                                      ; preds = %cusan_warn792, %mem.cont786
  store float %320, ptr %262, align 4, !dbg !115, !tbaa !28
  br label %322, !dbg !116

322:                                              ; preds = %mem.cont793, %302
  tail call void @llvm.nvvm.barrier0(), !dbg !117
  %323 = and i32 %259, 15, !dbg !106
  %324 = icmp eq i32 %323, 0, !dbg !106
  br i1 %324, label %325, label %342, !dbg !106

325:                                              ; preds = %322
  %cusan_lowerV794 = ptrtoint ptr %261 to i64, !dbg !107
  %326 = add i64 %cusan_lowerV794, 4, !dbg !107
  %cusan_isInvalidRight795 = icmp ugt i64 %326, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !107
  %cusan_accessOff796 = sub i64 %cusan_lowerV794, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !107
  %cusan_isInvalidLeft797 = icmp slt i64 %cusan_accessOff796, 0, !dbg !107
  %cusan_isInvalid798 = or i1 %cusan_isInvalidRight795, %cusan_isInvalidLeft797, !dbg !107
  br i1 %cusan_isInvalid798, label %cusan_warn799, label %mem.cont800, !dbg !107, !prof !19

mem.cont800:                                      ; preds = %cusan_warn799, %325
  %327 = load float, ptr %261, align 4, !dbg !107, !tbaa !28
  %328 = add nsw i32 %19, -8, !dbg !108
  %329 = sext i32 %328 to i64, !dbg !109
  %330 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %329, !dbg !109
  %cusan_lowerV801 = ptrtoint ptr %330 to i64, !dbg !109
  %331 = add i64 %cusan_lowerV801, 4, !dbg !109
  %cusan_isInvalidRight802 = icmp ugt i64 %331, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !109
  %cusan_accessOff803 = sub i64 %cusan_lowerV801, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !109
  %cusan_isInvalidLeft804 = icmp slt i64 %cusan_accessOff803, 0, !dbg !109
  %cusan_isInvalid805 = or i1 %cusan_isInvalidRight802, %cusan_isInvalidLeft804, !dbg !109
  br i1 %cusan_isInvalid805, label %cusan_warn806, label %mem.cont807, !dbg !109, !prof !19

mem.cont807:                                      ; preds = %cusan_warn806, %mem.cont800
  %332 = load float, ptr %330, align 4, !dbg !109, !tbaa !28
  %333 = fadd contract float %327, %332, !dbg !110
  %cusan_lowerV808 = ptrtoint ptr %261 to i64, !dbg !111
  %334 = add i64 %cusan_lowerV808, 4, !dbg !111
  %cusan_isInvalidRight809 = icmp ugt i64 %334, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !111
  %cusan_accessOff810 = sub i64 %cusan_lowerV808, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft811 = icmp slt i64 %cusan_accessOff810, 0, !dbg !111
  %cusan_isInvalid812 = or i1 %cusan_isInvalidRight809, %cusan_isInvalidLeft811, !dbg !111
  br i1 %cusan_isInvalid812, label %cusan_warn813, label %mem.cont814, !dbg !111, !prof !19

mem.cont814:                                      ; preds = %cusan_warn813, %mem.cont807
  store float %333, ptr %261, align 4, !dbg !111, !tbaa !28
  %cusan_lowerV815 = ptrtoint ptr %262 to i64, !dbg !112
  %335 = add i64 %cusan_lowerV815, 4, !dbg !112
  %cusan_isInvalidRight816 = icmp ugt i64 %335, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !112
  %cusan_accessOff817 = sub i64 %cusan_lowerV815, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !112
  %cusan_isInvalidLeft818 = icmp slt i64 %cusan_accessOff817, 0, !dbg !112
  %cusan_isInvalid819 = or i1 %cusan_isInvalidRight816, %cusan_isInvalidLeft818, !dbg !112
  br i1 %cusan_isInvalid819, label %cusan_warn820, label %mem.cont821, !dbg !112, !prof !19

mem.cont821:                                      ; preds = %cusan_warn820, %mem.cont814
  %336 = load float, ptr %262, align 4, !dbg !112, !tbaa !28
  %337 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %329, !dbg !113
  %cusan_lowerV822 = ptrtoint ptr %337 to i64, !dbg !113
  %338 = add i64 %cusan_lowerV822, 4, !dbg !113
  %cusan_isInvalidRight823 = icmp ugt i64 %338, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !113
  %cusan_accessOff824 = sub i64 %cusan_lowerV822, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft825 = icmp slt i64 %cusan_accessOff824, 0, !dbg !113
  %cusan_isInvalid826 = or i1 %cusan_isInvalidRight823, %cusan_isInvalidLeft825, !dbg !113
  br i1 %cusan_isInvalid826, label %cusan_warn827, label %mem.cont828, !dbg !113, !prof !19

mem.cont828:                                      ; preds = %cusan_warn827, %mem.cont821
  %339 = load float, ptr %337, align 4, !dbg !113, !tbaa !28
  %340 = fadd contract float %336, %339, !dbg !114
  %cusan_lowerV829 = ptrtoint ptr %262 to i64, !dbg !115
  %341 = add i64 %cusan_lowerV829, 4, !dbg !115
  %cusan_isInvalidRight830 = icmp ugt i64 %341, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !115
  %cusan_accessOff831 = sub i64 %cusan_lowerV829, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !115
  %cusan_isInvalidLeft832 = icmp slt i64 %cusan_accessOff831, 0, !dbg !115
  %cusan_isInvalid833 = or i1 %cusan_isInvalidRight830, %cusan_isInvalidLeft832, !dbg !115
  br i1 %cusan_isInvalid833, label %cusan_warn834, label %mem.cont835, !dbg !115, !prof !19

mem.cont835:                                      ; preds = %cusan_warn834, %mem.cont828
  store float %340, ptr %262, align 4, !dbg !115, !tbaa !28
  br label %342, !dbg !116

342:                                              ; preds = %mem.cont835, %322
  tail call void @llvm.nvvm.barrier0(), !dbg !117
  %343 = and i32 %259, 31, !dbg !106
  %344 = icmp eq i32 %343, 0, !dbg !106
  br i1 %344, label %345, label %362, !dbg !106

345:                                              ; preds = %342
  %cusan_lowerV836 = ptrtoint ptr %261 to i64, !dbg !107
  %346 = add i64 %cusan_lowerV836, 4, !dbg !107
  %cusan_isInvalidRight837 = icmp ugt i64 %346, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !107
  %cusan_accessOff838 = sub i64 %cusan_lowerV836, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !107
  %cusan_isInvalidLeft839 = icmp slt i64 %cusan_accessOff838, 0, !dbg !107
  %cusan_isInvalid840 = or i1 %cusan_isInvalidRight837, %cusan_isInvalidLeft839, !dbg !107
  br i1 %cusan_isInvalid840, label %cusan_warn841, label %mem.cont842, !dbg !107, !prof !19

mem.cont842:                                      ; preds = %cusan_warn841, %345
  %347 = load float, ptr %261, align 4, !dbg !107, !tbaa !28
  %348 = add nsw i32 %19, -16, !dbg !108
  %349 = sext i32 %348 to i64, !dbg !109
  %350 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %349, !dbg !109
  %cusan_lowerV843 = ptrtoint ptr %350 to i64, !dbg !109
  %351 = add i64 %cusan_lowerV843, 4, !dbg !109
  %cusan_isInvalidRight844 = icmp ugt i64 %351, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !109
  %cusan_accessOff845 = sub i64 %cusan_lowerV843, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !109
  %cusan_isInvalidLeft846 = icmp slt i64 %cusan_accessOff845, 0, !dbg !109
  %cusan_isInvalid847 = or i1 %cusan_isInvalidRight844, %cusan_isInvalidLeft846, !dbg !109
  br i1 %cusan_isInvalid847, label %cusan_warn848, label %mem.cont849, !dbg !109, !prof !19

mem.cont849:                                      ; preds = %cusan_warn848, %mem.cont842
  %352 = load float, ptr %350, align 4, !dbg !109, !tbaa !28
  %353 = fadd contract float %347, %352, !dbg !110
  %cusan_lowerV850 = ptrtoint ptr %261 to i64, !dbg !111
  %354 = add i64 %cusan_lowerV850, 4, !dbg !111
  %cusan_isInvalidRight851 = icmp ugt i64 %354, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !111
  %cusan_accessOff852 = sub i64 %cusan_lowerV850, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft853 = icmp slt i64 %cusan_accessOff852, 0, !dbg !111
  %cusan_isInvalid854 = or i1 %cusan_isInvalidRight851, %cusan_isInvalidLeft853, !dbg !111
  br i1 %cusan_isInvalid854, label %cusan_warn855, label %mem.cont856, !dbg !111, !prof !19

mem.cont856:                                      ; preds = %cusan_warn855, %mem.cont849
  store float %353, ptr %261, align 4, !dbg !111, !tbaa !28
  %cusan_lowerV857 = ptrtoint ptr %262 to i64, !dbg !112
  %355 = add i64 %cusan_lowerV857, 4, !dbg !112
  %cusan_isInvalidRight858 = icmp ugt i64 %355, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !112
  %cusan_accessOff859 = sub i64 %cusan_lowerV857, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !112
  %cusan_isInvalidLeft860 = icmp slt i64 %cusan_accessOff859, 0, !dbg !112
  %cusan_isInvalid861 = or i1 %cusan_isInvalidRight858, %cusan_isInvalidLeft860, !dbg !112
  br i1 %cusan_isInvalid861, label %cusan_warn862, label %mem.cont863, !dbg !112, !prof !19

mem.cont863:                                      ; preds = %cusan_warn862, %mem.cont856
  %356 = load float, ptr %262, align 4, !dbg !112, !tbaa !28
  %357 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %349, !dbg !113
  %cusan_lowerV864 = ptrtoint ptr %357 to i64, !dbg !113
  %358 = add i64 %cusan_lowerV864, 4, !dbg !113
  %cusan_isInvalidRight865 = icmp ugt i64 %358, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !113
  %cusan_accessOff866 = sub i64 %cusan_lowerV864, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft867 = icmp slt i64 %cusan_accessOff866, 0, !dbg !113
  %cusan_isInvalid868 = or i1 %cusan_isInvalidRight865, %cusan_isInvalidLeft867, !dbg !113
  br i1 %cusan_isInvalid868, label %cusan_warn869, label %mem.cont870, !dbg !113, !prof !19

mem.cont870:                                      ; preds = %cusan_warn869, %mem.cont863
  %359 = load float, ptr %357, align 4, !dbg !113, !tbaa !28
  %360 = fadd contract float %356, %359, !dbg !114
  %cusan_lowerV871 = ptrtoint ptr %262 to i64, !dbg !115
  %361 = add i64 %cusan_lowerV871, 4, !dbg !115
  %cusan_isInvalidRight872 = icmp ugt i64 %361, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !115
  %cusan_accessOff873 = sub i64 %cusan_lowerV871, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !115
  %cusan_isInvalidLeft874 = icmp slt i64 %cusan_accessOff873, 0, !dbg !115
  %cusan_isInvalid875 = or i1 %cusan_isInvalidRight872, %cusan_isInvalidLeft874, !dbg !115
  br i1 %cusan_isInvalid875, label %cusan_warn876, label %mem.cont877, !dbg !115, !prof !19

mem.cont877:                                      ; preds = %cusan_warn876, %mem.cont870
  store float %360, ptr %262, align 4, !dbg !115, !tbaa !28
  br label %362, !dbg !116

362:                                              ; preds = %mem.cont877, %342
  tail call void @llvm.nvvm.barrier0(), !dbg !117
  %363 = and i32 %259, 63, !dbg !106
  %364 = icmp eq i32 %363, 0, !dbg !106
  br i1 %364, label %365, label %382, !dbg !106

365:                                              ; preds = %362
  %cusan_lowerV878 = ptrtoint ptr %261 to i64, !dbg !107
  %366 = add i64 %cusan_lowerV878, 4, !dbg !107
  %cusan_isInvalidRight879 = icmp ugt i64 %366, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !107
  %cusan_accessOff880 = sub i64 %cusan_lowerV878, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !107
  %cusan_isInvalidLeft881 = icmp slt i64 %cusan_accessOff880, 0, !dbg !107
  %cusan_isInvalid882 = or i1 %cusan_isInvalidRight879, %cusan_isInvalidLeft881, !dbg !107
  br i1 %cusan_isInvalid882, label %cusan_warn883, label %mem.cont884, !dbg !107, !prof !19

mem.cont884:                                      ; preds = %cusan_warn883, %365
  %367 = load float, ptr %261, align 4, !dbg !107, !tbaa !28
  %368 = add nsw i32 %19, -32, !dbg !108
  %369 = sext i32 %368 to i64, !dbg !109
  %370 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %369, !dbg !109
  %cusan_lowerV885 = ptrtoint ptr %370 to i64, !dbg !109
  %371 = add i64 %cusan_lowerV885, 4, !dbg !109
  %cusan_isInvalidRight886 = icmp ugt i64 %371, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !109
  %cusan_accessOff887 = sub i64 %cusan_lowerV885, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !109
  %cusan_isInvalidLeft888 = icmp slt i64 %cusan_accessOff887, 0, !dbg !109
  %cusan_isInvalid889 = or i1 %cusan_isInvalidRight886, %cusan_isInvalidLeft888, !dbg !109
  br i1 %cusan_isInvalid889, label %cusan_warn890, label %mem.cont891, !dbg !109, !prof !19

mem.cont891:                                      ; preds = %cusan_warn890, %mem.cont884
  %372 = load float, ptr %370, align 4, !dbg !109, !tbaa !28
  %373 = fadd contract float %367, %372, !dbg !110
  %cusan_lowerV892 = ptrtoint ptr %261 to i64, !dbg !111
  %374 = add i64 %cusan_lowerV892, 4, !dbg !111
  %cusan_isInvalidRight893 = icmp ugt i64 %374, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !111
  %cusan_accessOff894 = sub i64 %cusan_lowerV892, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft895 = icmp slt i64 %cusan_accessOff894, 0, !dbg !111
  %cusan_isInvalid896 = or i1 %cusan_isInvalidRight893, %cusan_isInvalidLeft895, !dbg !111
  br i1 %cusan_isInvalid896, label %cusan_warn897, label %mem.cont898, !dbg !111, !prof !19

mem.cont898:                                      ; preds = %cusan_warn897, %mem.cont891
  store float %373, ptr %261, align 4, !dbg !111, !tbaa !28
  %cusan_lowerV899 = ptrtoint ptr %262 to i64, !dbg !112
  %375 = add i64 %cusan_lowerV899, 4, !dbg !112
  %cusan_isInvalidRight900 = icmp ugt i64 %375, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !112
  %cusan_accessOff901 = sub i64 %cusan_lowerV899, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !112
  %cusan_isInvalidLeft902 = icmp slt i64 %cusan_accessOff901, 0, !dbg !112
  %cusan_isInvalid903 = or i1 %cusan_isInvalidRight900, %cusan_isInvalidLeft902, !dbg !112
  br i1 %cusan_isInvalid903, label %cusan_warn904, label %mem.cont905, !dbg !112, !prof !19

mem.cont905:                                      ; preds = %cusan_warn904, %mem.cont898
  %376 = load float, ptr %262, align 4, !dbg !112, !tbaa !28
  %377 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %369, !dbg !113
  %cusan_lowerV906 = ptrtoint ptr %377 to i64, !dbg !113
  %378 = add i64 %cusan_lowerV906, 4, !dbg !113
  %cusan_isInvalidRight907 = icmp ugt i64 %378, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !113
  %cusan_accessOff908 = sub i64 %cusan_lowerV906, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft909 = icmp slt i64 %cusan_accessOff908, 0, !dbg !113
  %cusan_isInvalid910 = or i1 %cusan_isInvalidRight907, %cusan_isInvalidLeft909, !dbg !113
  br i1 %cusan_isInvalid910, label %cusan_warn911, label %mem.cont912, !dbg !113, !prof !19

mem.cont912:                                      ; preds = %cusan_warn911, %mem.cont905
  %379 = load float, ptr %377, align 4, !dbg !113, !tbaa !28
  %380 = fadd contract float %376, %379, !dbg !114
  %cusan_lowerV913 = ptrtoint ptr %262 to i64, !dbg !115
  %381 = add i64 %cusan_lowerV913, 4, !dbg !115
  %cusan_isInvalidRight914 = icmp ugt i64 %381, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !115
  %cusan_accessOff915 = sub i64 %cusan_lowerV913, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !115
  %cusan_isInvalidLeft916 = icmp slt i64 %cusan_accessOff915, 0, !dbg !115
  %cusan_isInvalid917 = or i1 %cusan_isInvalidRight914, %cusan_isInvalidLeft916, !dbg !115
  br i1 %cusan_isInvalid917, label %cusan_warn918, label %mem.cont919, !dbg !115, !prof !19

mem.cont919:                                      ; preds = %cusan_warn918, %mem.cont912
  store float %380, ptr %262, align 4, !dbg !115, !tbaa !28
  br label %382, !dbg !116

382:                                              ; preds = %mem.cont919, %362
  tail call void @llvm.nvvm.barrier0(), !dbg !117
  %383 = and i32 %259, 127, !dbg !106
  %384 = icmp eq i32 %383, 0, !dbg !106
  br i1 %384, label %385, label %402, !dbg !106

385:                                              ; preds = %382
  %cusan_lowerV920 = ptrtoint ptr %261 to i64, !dbg !107
  %386 = add i64 %cusan_lowerV920, 4, !dbg !107
  %cusan_isInvalidRight921 = icmp ugt i64 %386, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !107
  %cusan_accessOff922 = sub i64 %cusan_lowerV920, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !107
  %cusan_isInvalidLeft923 = icmp slt i64 %cusan_accessOff922, 0, !dbg !107
  %cusan_isInvalid924 = or i1 %cusan_isInvalidRight921, %cusan_isInvalidLeft923, !dbg !107
  br i1 %cusan_isInvalid924, label %cusan_warn925, label %mem.cont926, !dbg !107, !prof !19

mem.cont926:                                      ; preds = %cusan_warn925, %385
  %387 = load float, ptr %261, align 4, !dbg !107, !tbaa !28
  %388 = add nsw i32 %19, -64, !dbg !108
  %389 = sext i32 %388 to i64, !dbg !109
  %390 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %389, !dbg !109
  %cusan_lowerV927 = ptrtoint ptr %390 to i64, !dbg !109
  %391 = add i64 %cusan_lowerV927, 4, !dbg !109
  %cusan_isInvalidRight928 = icmp ugt i64 %391, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !109
  %cusan_accessOff929 = sub i64 %cusan_lowerV927, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !109
  %cusan_isInvalidLeft930 = icmp slt i64 %cusan_accessOff929, 0, !dbg !109
  %cusan_isInvalid931 = or i1 %cusan_isInvalidRight928, %cusan_isInvalidLeft930, !dbg !109
  br i1 %cusan_isInvalid931, label %cusan_warn932, label %mem.cont933, !dbg !109, !prof !19

mem.cont933:                                      ; preds = %cusan_warn932, %mem.cont926
  %392 = load float, ptr %390, align 4, !dbg !109, !tbaa !28
  %393 = fadd contract float %387, %392, !dbg !110
  %cusan_lowerV934 = ptrtoint ptr %261 to i64, !dbg !111
  %394 = add i64 %cusan_lowerV934, 4, !dbg !111
  %cusan_isInvalidRight935 = icmp ugt i64 %394, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !111
  %cusan_accessOff936 = sub i64 %cusan_lowerV934, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft937 = icmp slt i64 %cusan_accessOff936, 0, !dbg !111
  %cusan_isInvalid938 = or i1 %cusan_isInvalidRight935, %cusan_isInvalidLeft937, !dbg !111
  br i1 %cusan_isInvalid938, label %cusan_warn939, label %mem.cont940, !dbg !111, !prof !19

mem.cont940:                                      ; preds = %cusan_warn939, %mem.cont933
  store float %393, ptr %261, align 4, !dbg !111, !tbaa !28
  %cusan_lowerV941 = ptrtoint ptr %262 to i64, !dbg !112
  %395 = add i64 %cusan_lowerV941, 4, !dbg !112
  %cusan_isInvalidRight942 = icmp ugt i64 %395, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !112
  %cusan_accessOff943 = sub i64 %cusan_lowerV941, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !112
  %cusan_isInvalidLeft944 = icmp slt i64 %cusan_accessOff943, 0, !dbg !112
  %cusan_isInvalid945 = or i1 %cusan_isInvalidRight942, %cusan_isInvalidLeft944, !dbg !112
  br i1 %cusan_isInvalid945, label %cusan_warn946, label %mem.cont947, !dbg !112, !prof !19

mem.cont947:                                      ; preds = %cusan_warn946, %mem.cont940
  %396 = load float, ptr %262, align 4, !dbg !112, !tbaa !28
  %397 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %389, !dbg !113
  %cusan_lowerV948 = ptrtoint ptr %397 to i64, !dbg !113
  %398 = add i64 %cusan_lowerV948, 4, !dbg !113
  %cusan_isInvalidRight949 = icmp ugt i64 %398, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !113
  %cusan_accessOff950 = sub i64 %cusan_lowerV948, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft951 = icmp slt i64 %cusan_accessOff950, 0, !dbg !113
  %cusan_isInvalid952 = or i1 %cusan_isInvalidRight949, %cusan_isInvalidLeft951, !dbg !113
  br i1 %cusan_isInvalid952, label %cusan_warn953, label %mem.cont954, !dbg !113, !prof !19

mem.cont954:                                      ; preds = %cusan_warn953, %mem.cont947
  %399 = load float, ptr %397, align 4, !dbg !113, !tbaa !28
  %400 = fadd contract float %396, %399, !dbg !114
  %cusan_lowerV955 = ptrtoint ptr %262 to i64, !dbg !115
  %401 = add i64 %cusan_lowerV955, 4, !dbg !115
  %cusan_isInvalidRight956 = icmp ugt i64 %401, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !115
  %cusan_accessOff957 = sub i64 %cusan_lowerV955, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !115
  %cusan_isInvalidLeft958 = icmp slt i64 %cusan_accessOff957, 0, !dbg !115
  %cusan_isInvalid959 = or i1 %cusan_isInvalidRight956, %cusan_isInvalidLeft958, !dbg !115
  br i1 %cusan_isInvalid959, label %cusan_warn960, label %mem.cont961, !dbg !115, !prof !19

mem.cont961:                                      ; preds = %cusan_warn960, %mem.cont954
  store float %400, ptr %262, align 4, !dbg !115, !tbaa !28
  br label %402, !dbg !116

402:                                              ; preds = %mem.cont961, %382
  tail call void @llvm.nvvm.barrier0(), !dbg !117
  %403 = and i32 %259, 255, !dbg !106
  %404 = icmp eq i32 %403, 0, !dbg !106
  br i1 %404, label %405, label %422, !dbg !106

405:                                              ; preds = %402
  %cusan_lowerV962 = ptrtoint ptr %261 to i64, !dbg !107
  %406 = add i64 %cusan_lowerV962, 4, !dbg !107
  %cusan_isInvalidRight963 = icmp ugt i64 %406, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !107
  %cusan_accessOff964 = sub i64 %cusan_lowerV962, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !107
  %cusan_isInvalidLeft965 = icmp slt i64 %cusan_accessOff964, 0, !dbg !107
  %cusan_isInvalid966 = or i1 %cusan_isInvalidRight963, %cusan_isInvalidLeft965, !dbg !107
  br i1 %cusan_isInvalid966, label %cusan_warn967, label %mem.cont968, !dbg !107, !prof !19

mem.cont968:                                      ; preds = %cusan_warn967, %405
  %407 = load float, ptr %261, align 4, !dbg !107, !tbaa !28
  %408 = add nsw i32 %19, -128, !dbg !108
  %409 = sext i32 %408 to i64, !dbg !109
  %410 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %409, !dbg !109
  %cusan_lowerV969 = ptrtoint ptr %410 to i64, !dbg !109
  %411 = add i64 %cusan_lowerV969, 4, !dbg !109
  %cusan_isInvalidRight970 = icmp ugt i64 %411, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !109
  %cusan_accessOff971 = sub i64 %cusan_lowerV969, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !109
  %cusan_isInvalidLeft972 = icmp slt i64 %cusan_accessOff971, 0, !dbg !109
  %cusan_isInvalid973 = or i1 %cusan_isInvalidRight970, %cusan_isInvalidLeft972, !dbg !109
  br i1 %cusan_isInvalid973, label %cusan_warn974, label %mem.cont975, !dbg !109, !prof !19

mem.cont975:                                      ; preds = %cusan_warn974, %mem.cont968
  %412 = load float, ptr %410, align 4, !dbg !109, !tbaa !28
  %413 = fadd contract float %407, %412, !dbg !110
  %cusan_lowerV976 = ptrtoint ptr %261 to i64, !dbg !111
  %414 = add i64 %cusan_lowerV976, 4, !dbg !111
  %cusan_isInvalidRight977 = icmp ugt i64 %414, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !111
  %cusan_accessOff978 = sub i64 %cusan_lowerV976, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft979 = icmp slt i64 %cusan_accessOff978, 0, !dbg !111
  %cusan_isInvalid980 = or i1 %cusan_isInvalidRight977, %cusan_isInvalidLeft979, !dbg !111
  br i1 %cusan_isInvalid980, label %cusan_warn981, label %mem.cont982, !dbg !111, !prof !19

mem.cont982:                                      ; preds = %cusan_warn981, %mem.cont975
  store float %413, ptr %261, align 4, !dbg !111, !tbaa !28
  %cusan_lowerV983 = ptrtoint ptr %262 to i64, !dbg !112
  %415 = add i64 %cusan_lowerV983, 4, !dbg !112
  %cusan_isInvalidRight984 = icmp ugt i64 %415, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !112
  %cusan_accessOff985 = sub i64 %cusan_lowerV983, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !112
  %cusan_isInvalidLeft986 = icmp slt i64 %cusan_accessOff985, 0, !dbg !112
  %cusan_isInvalid987 = or i1 %cusan_isInvalidRight984, %cusan_isInvalidLeft986, !dbg !112
  br i1 %cusan_isInvalid987, label %cusan_warn988, label %mem.cont989, !dbg !112, !prof !19

mem.cont989:                                      ; preds = %cusan_warn988, %mem.cont982
  %416 = load float, ptr %262, align 4, !dbg !112, !tbaa !28
  %417 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %409, !dbg !113
  %cusan_lowerV990 = ptrtoint ptr %417 to i64, !dbg !113
  %418 = add i64 %cusan_lowerV990, 4, !dbg !113
  %cusan_isInvalidRight991 = icmp ugt i64 %418, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !113
  %cusan_accessOff992 = sub i64 %cusan_lowerV990, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft993 = icmp slt i64 %cusan_accessOff992, 0, !dbg !113
  %cusan_isInvalid994 = or i1 %cusan_isInvalidRight991, %cusan_isInvalidLeft993, !dbg !113
  br i1 %cusan_isInvalid994, label %cusan_warn995, label %mem.cont996, !dbg !113, !prof !19

mem.cont996:                                      ; preds = %cusan_warn995, %mem.cont989
  %419 = load float, ptr %417, align 4, !dbg !113, !tbaa !28
  %420 = fadd contract float %416, %419, !dbg !114
  %cusan_lowerV997 = ptrtoint ptr %262 to i64, !dbg !115
  %421 = add i64 %cusan_lowerV997, 4, !dbg !115
  %cusan_isInvalidRight998 = icmp ugt i64 %421, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !115
  %cusan_accessOff999 = sub i64 %cusan_lowerV997, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !115
  %cusan_isInvalidLeft1000 = icmp slt i64 %cusan_accessOff999, 0, !dbg !115
  %cusan_isInvalid1001 = or i1 %cusan_isInvalidRight998, %cusan_isInvalidLeft1000, !dbg !115
  br i1 %cusan_isInvalid1001, label %cusan_warn1002, label %mem.cont1003, !dbg !115, !prof !19

mem.cont1003:                                     ; preds = %cusan_warn1002, %mem.cont996
  store float %420, ptr %262, align 4, !dbg !115, !tbaa !28
  br label %422, !dbg !116

422:                                              ; preds = %mem.cont1003, %402
  tail call void @llvm.nvvm.barrier0(), !dbg !117
  %423 = and i32 %259, 511, !dbg !106
  %424 = icmp eq i32 %423, 0, !dbg !106
  br i1 %424, label %425, label %442, !dbg !106

425:                                              ; preds = %422
  %cusan_lowerV1004 = ptrtoint ptr %261 to i64, !dbg !107
  %426 = add i64 %cusan_lowerV1004, 4, !dbg !107
  %cusan_isInvalidRight1005 = icmp ugt i64 %426, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !107
  %cusan_accessOff1006 = sub i64 %cusan_lowerV1004, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !107
  %cusan_isInvalidLeft1007 = icmp slt i64 %cusan_accessOff1006, 0, !dbg !107
  %cusan_isInvalid1008 = or i1 %cusan_isInvalidRight1005, %cusan_isInvalidLeft1007, !dbg !107
  br i1 %cusan_isInvalid1008, label %cusan_warn1009, label %mem.cont1010, !dbg !107, !prof !19

mem.cont1010:                                     ; preds = %cusan_warn1009, %425
  %427 = load float, ptr %261, align 4, !dbg !107, !tbaa !28
  %428 = add nsw i32 %19, -256, !dbg !108
  %429 = sext i32 %428 to i64, !dbg !109
  %430 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %429, !dbg !109
  %cusan_lowerV1011 = ptrtoint ptr %430 to i64, !dbg !109
  %431 = add i64 %cusan_lowerV1011, 4, !dbg !109
  %cusan_isInvalidRight1012 = icmp ugt i64 %431, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !109
  %cusan_accessOff1013 = sub i64 %cusan_lowerV1011, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !109
  %cusan_isInvalidLeft1014 = icmp slt i64 %cusan_accessOff1013, 0, !dbg !109
  %cusan_isInvalid1015 = or i1 %cusan_isInvalidRight1012, %cusan_isInvalidLeft1014, !dbg !109
  br i1 %cusan_isInvalid1015, label %cusan_warn1016, label %mem.cont1017, !dbg !109, !prof !19

mem.cont1017:                                     ; preds = %cusan_warn1016, %mem.cont1010
  %432 = load float, ptr %430, align 4, !dbg !109, !tbaa !28
  %433 = fadd contract float %427, %432, !dbg !110
  %cusan_lowerV1018 = ptrtoint ptr %261 to i64, !dbg !111
  %434 = add i64 %cusan_lowerV1018, 4, !dbg !111
  %cusan_isInvalidRight1019 = icmp ugt i64 %434, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !111
  %cusan_accessOff1020 = sub i64 %cusan_lowerV1018, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft1021 = icmp slt i64 %cusan_accessOff1020, 0, !dbg !111
  %cusan_isInvalid1022 = or i1 %cusan_isInvalidRight1019, %cusan_isInvalidLeft1021, !dbg !111
  br i1 %cusan_isInvalid1022, label %cusan_warn1023, label %mem.cont1024, !dbg !111, !prof !19

mem.cont1024:                                     ; preds = %cusan_warn1023, %mem.cont1017
  store float %433, ptr %261, align 4, !dbg !111, !tbaa !28
  %cusan_lowerV1025 = ptrtoint ptr %262 to i64, !dbg !112
  %435 = add i64 %cusan_lowerV1025, 4, !dbg !112
  %cusan_isInvalidRight1026 = icmp ugt i64 %435, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !112
  %cusan_accessOff1027 = sub i64 %cusan_lowerV1025, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !112
  %cusan_isInvalidLeft1028 = icmp slt i64 %cusan_accessOff1027, 0, !dbg !112
  %cusan_isInvalid1029 = or i1 %cusan_isInvalidRight1026, %cusan_isInvalidLeft1028, !dbg !112
  br i1 %cusan_isInvalid1029, label %cusan_warn1030, label %mem.cont1031, !dbg !112, !prof !19

mem.cont1031:                                     ; preds = %cusan_warn1030, %mem.cont1024
  %436 = load float, ptr %262, align 4, !dbg !112, !tbaa !28
  %437 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %429, !dbg !113
  %cusan_lowerV1032 = ptrtoint ptr %437 to i64, !dbg !113
  %438 = add i64 %cusan_lowerV1032, 4, !dbg !113
  %cusan_isInvalidRight1033 = icmp ugt i64 %438, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !113
  %cusan_accessOff1034 = sub i64 %cusan_lowerV1032, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft1035 = icmp slt i64 %cusan_accessOff1034, 0, !dbg !113
  %cusan_isInvalid1036 = or i1 %cusan_isInvalidRight1033, %cusan_isInvalidLeft1035, !dbg !113
  br i1 %cusan_isInvalid1036, label %cusan_warn1037, label %mem.cont1038, !dbg !113, !prof !19

mem.cont1038:                                     ; preds = %cusan_warn1037, %mem.cont1031
  %439 = load float, ptr %437, align 4, !dbg !113, !tbaa !28
  %440 = fadd contract float %436, %439, !dbg !114
  %cusan_lowerV1039 = ptrtoint ptr %262 to i64, !dbg !115
  %441 = add i64 %cusan_lowerV1039, 4, !dbg !115
  %cusan_isInvalidRight1040 = icmp ugt i64 %441, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !115
  %cusan_accessOff1041 = sub i64 %cusan_lowerV1039, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !115
  %cusan_isInvalidLeft1042 = icmp slt i64 %cusan_accessOff1041, 0, !dbg !115
  %cusan_isInvalid1043 = or i1 %cusan_isInvalidRight1040, %cusan_isInvalidLeft1042, !dbg !115
  br i1 %cusan_isInvalid1043, label %cusan_warn1044, label %mem.cont1045, !dbg !115, !prof !19

mem.cont1045:                                     ; preds = %cusan_warn1044, %mem.cont1038
  store float %440, ptr %262, align 4, !dbg !115, !tbaa !28
  br label %442, !dbg !116

442:                                              ; preds = %mem.cont1045, %422
  tail call void @llvm.nvvm.barrier0(), !dbg !117
  %443 = icmp eq i32 %19, 511, !dbg !118
  br i1 %443, label %444, label %531, !dbg !118

444:                                              ; preds = %442
  %445 = mul nsw i32 %2, %18
  %446 = shl nsw i32 %445, 9
  %447 = sext i32 %446 to i64
  %448 = getelementptr inbounds float, ptr %4, i64 %447
  %cusan_origPtrInt62 = ptrtoint ptr %4 to i64
  %cusan_gepPtrInt63 = ptrtoint ptr %448 to i64
  %cusan_isLocalShifted64 = lshr i64 %cusan_origPtrInt62, 48
  %cusan_isLocal65 = and i64 %cusan_isLocalShifted64, 1
  %cusan_dynOff66 = mul i64 %cusan_isLocal65, 8
  %cusan_dynOff67 = add i64 %cusan_dynOff66, 41
  %cusan_tagPart68 = lshr i64 %cusan_origPtrInt62, %cusan_dynOff67
  %cusan_tag69 = and i64 %cusan_tagPart68, 63
  %cusan_shiftBaseSize70 = add i64 %cusan_tag69, 3
  %cusan_leastBits71 = xor i64 %cusan_origPtrInt62, %cusan_gepPtrInt63
  %cusan_isInvalid72 = lshr i64 %cusan_leastBits71, %cusan_shiftBaseSize70
  %cusan_isInvalidCmp73 = icmp ugt i64 %cusan_isInvalid72, 0
  %cusan_isInvalidZExt74 = zext i1 %cusan_isInvalidCmp73 to i64
  %cusan_isInvalidShifted75 = shl i64 %cusan_isInvalidZExt74, 63
  %cusan_newGEPInt76 = or i64 %cusan_gepPtrInt63, %cusan_isInvalidShifted75
  %cusan_newGEP77 = inttoptr i64 %cusan_newGEPInt76 to ptr
  %449 = getelementptr inbounds float, ptr %3, i64 %447
  %cusan_origPtrInt78 = ptrtoint ptr %3 to i64, !dbg !119
  %cusan_gepPtrInt79 = ptrtoint ptr %449 to i64, !dbg !119
  %cusan_isLocalShifted80 = lshr i64 %cusan_origPtrInt78, 48, !dbg !119
  %cusan_isLocal81 = and i64 %cusan_isLocalShifted80, 1, !dbg !119
  %cusan_dynOff82 = mul i64 %cusan_isLocal81, 8, !dbg !119
  %cusan_dynOff83 = add i64 %cusan_dynOff82, 41, !dbg !119
  %cusan_tagPart84 = lshr i64 %cusan_origPtrInt78, %cusan_dynOff83, !dbg !119
  %cusan_tag85 = and i64 %cusan_tagPart84, 63, !dbg !119
  %cusan_shiftBaseSize86 = add i64 %cusan_tag85, 3, !dbg !119
  %cusan_leastBits87 = xor i64 %cusan_origPtrInt78, %cusan_gepPtrInt79, !dbg !119
  %cusan_isInvalid88 = lshr i64 %cusan_leastBits87, %cusan_shiftBaseSize86, !dbg !119
  %cusan_isInvalidCmp89 = icmp ugt i64 %cusan_isInvalid88, 0, !dbg !119
  %cusan_isInvalidZExt90 = zext i1 %cusan_isInvalidCmp89 to i64, !dbg !119
  %cusan_isInvalidShifted91 = shl i64 %cusan_isInvalidZExt90, 63, !dbg !119
  %cusan_newGEPInt92 = or i64 %cusan_gepPtrInt79, %cusan_isInvalidShifted91, !dbg !119
  %cusan_newGEP93 = inttoptr i64 %cusan_newGEPInt92 to ptr, !dbg !119
  %cusan_isInvalidRight1046 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 2044) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !119
  %cusan_isInvalidLeft1047 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 2044) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64)), 0, !dbg !119
  %cusan_isInvalid1048 = or i1 %cusan_isInvalidRight1046, %cusan_isInvalidLeft1047, !dbg !119
  br i1 %cusan_isInvalid1048, label %cusan_warn1049, label %mem.cont1050, !dbg !119, !prof !19

mem.cont1050:                                     ; preds = %cusan_warn1049, %444
  %450 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 2044), align 4, !dbg !119, !tbaa !28
  %cusan_ptrInt1051 = ptrtoint ptr %cusan_newGEP93 to i64, !dbg !120
  %cusan_isInvalidPtr1052 = icmp uge i64 %cusan_ptrInt1051, -9223372036854775808, !dbg !120
  %cusan_rawPtrInt1053 = and i64 %cusan_ptrInt1051, -1152640029630136321, !dbg !120
  %cusan_rawPtr1054 = inttoptr i64 %cusan_rawPtrInt1053 to ptr, !dbg !120
  %cusan_isLocalShifted1055 = lshr i64 %cusan_ptrInt1051, 48, !dbg !120
  %cusan_isLocal1056 = and i64 %cusan_isLocalShifted1055, 1, !dbg !120
  %cusan_dynOff1057 = mul i64 %cusan_isLocal1056, 8, !dbg !120
  %cusan_dynOff1058 = add i64 %cusan_dynOff1057, 41, !dbg !120
  %cusan_ptrEpoch1059 = lshr i64 %cusan_ptrInt1051, 54, !dbg !120
  %cusan_ptrEpochCast1060 = trunc i64 %cusan_ptrEpoch1059 to i8, !dbg !120
  %cusan_isEpochInvalid1061 = icmp ugt i8 %cusan_ptrEpochCast1060, %cusan_epochRem, !dbg !120
  %cusan_isLocali11062 = trunc i64 %cusan_isLocal1056 to i1, !dbg !120
  %cusan_isEpochInvalidOrPtr1063 = and i1 %cusan_isEpochInvalid1061, %cusan_isLocali11062, !dbg !120
  %cusan_tagPart1064 = lshr i64 %cusan_ptrInt1051, %cusan_dynOff1058, !dbg !120
  %cusan_tag1065 = and i64 %cusan_tagPart1064, 63, !dbg !120
  %cusan_alignMask1066 = shl i64 8, %cusan_tag1065, !dbg !120
  %cusan_alignMask1067 = sub i64 %cusan_alignMask1066, 1, !dbg !120
  %cusan_alignMask1068 = xor i64 %cusan_alignMask1067, -1, !dbg !120
  %cusan_alignedPtrInt1069 = and i64 %cusan_rawPtrInt1053, %cusan_alignMask1068, !dbg !120
  %cusan_alignedPtr1070 = inttoptr i64 %cusan_alignedPtrInt1069 to ptr, !dbg !120
  %cusan_exactSize1071 = load i64, ptr %cusan_alignedPtr1070, align 8, !dbg !120
  %cusan_bound1072 = add i64 %cusan_rawPtrInt1053, 4, !dbg !120
  %cusan_sizeBound1073 = add i64 %cusan_alignedPtrInt1069, %cusan_exactSize1071, !dbg !120
  %cusan_isInvalid1074 = icmp ugt i64 %cusan_bound1072, %cusan_sizeBound1073, !dbg !120
  %cusan_accessOff1075 = sub i64 %cusan_rawPtrInt1053, %cusan_alignedPtrInt1069, !dbg !120
  %cusan_isInvalidLeft1076 = icmp slt i64 %cusan_accessOff1075, 8, !dbg !120
  %cusan_isInvalid1077 = or i1 %cusan_isInvalid1074, %cusan_isInvalidLeft1076, !dbg !120
  %cusan_isInvalidFinal1078 = or i1 %cusan_isInvalid1077, %cusan_isInvalidPtr1052, !dbg !120
  %cusan_isInvalidOrEpoch1079 = or i1 %cusan_isInvalidFinal1078, %cusan_isEpochInvalidOrPtr1063, !dbg !120
  br i1 %cusan_isInvalidOrEpoch1079, label %cusan_warn1080, label %mem.cont1081, !dbg !120, !prof !19

mem.cont1081:                                     ; preds = %cusan_warn1080, %mem.cont1050
  store float %450, ptr %cusan_rawPtr1054, align 4, !dbg !120, !tbaa !28, !cusan_instrumented !14
  %cusan_isInvalidRight1082 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 2044) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !121
  %cusan_isInvalidLeft1083 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 2044) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64)), 0, !dbg !121
  %cusan_isInvalid1084 = or i1 %cusan_isInvalidRight1082, %cusan_isInvalidLeft1083, !dbg !121
  br i1 %cusan_isInvalid1084, label %cusan_warn1085, label %mem.cont1086, !dbg !121, !prof !19

mem.cont1086:                                     ; preds = %cusan_warn1085, %mem.cont1081
  %451 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 2044), align 4, !dbg !121, !tbaa !28
  %cusan_ptrInt1087 = ptrtoint ptr %cusan_newGEP77 to i64, !dbg !122
  %cusan_isInvalidPtr1088 = icmp uge i64 %cusan_ptrInt1087, -9223372036854775808, !dbg !122
  %cusan_rawPtrInt1089 = and i64 %cusan_ptrInt1087, -1152640029630136321, !dbg !122
  %cusan_rawPtr1090 = inttoptr i64 %cusan_rawPtrInt1089 to ptr, !dbg !122
  %cusan_isLocalShifted1091 = lshr i64 %cusan_ptrInt1087, 48, !dbg !122
  %cusan_isLocal1092 = and i64 %cusan_isLocalShifted1091, 1, !dbg !122
  %cusan_dynOff1093 = mul i64 %cusan_isLocal1092, 8, !dbg !122
  %cusan_dynOff1094 = add i64 %cusan_dynOff1093, 41, !dbg !122
  %cusan_ptrEpoch1095 = lshr i64 %cusan_ptrInt1087, 54, !dbg !122
  %cusan_ptrEpochCast1096 = trunc i64 %cusan_ptrEpoch1095 to i8, !dbg !122
  %cusan_isEpochInvalid1097 = icmp ugt i8 %cusan_ptrEpochCast1096, %cusan_epochRem, !dbg !122
  %cusan_isLocali11098 = trunc i64 %cusan_isLocal1092 to i1, !dbg !122
  %cusan_isEpochInvalidOrPtr1099 = and i1 %cusan_isEpochInvalid1097, %cusan_isLocali11098, !dbg !122
  %cusan_tagPart1100 = lshr i64 %cusan_ptrInt1087, %cusan_dynOff1094, !dbg !122
  %cusan_tag1101 = and i64 %cusan_tagPart1100, 63, !dbg !122
  %cusan_alignMask1102 = shl i64 8, %cusan_tag1101, !dbg !122
  %cusan_alignMask1103 = sub i64 %cusan_alignMask1102, 1, !dbg !122
  %cusan_alignMask1104 = xor i64 %cusan_alignMask1103, -1, !dbg !122
  %cusan_alignedPtrInt1105 = and i64 %cusan_rawPtrInt1089, %cusan_alignMask1104, !dbg !122
  %cusan_alignedPtr1106 = inttoptr i64 %cusan_alignedPtrInt1105 to ptr, !dbg !122
  %cusan_exactSize1107 = load i64, ptr %cusan_alignedPtr1106, align 8, !dbg !122
  %cusan_bound1108 = add i64 %cusan_rawPtrInt1089, 4, !dbg !122
  %cusan_sizeBound1109 = add i64 %cusan_alignedPtrInt1105, %cusan_exactSize1107, !dbg !122
  %cusan_isInvalid1110 = icmp ugt i64 %cusan_bound1108, %cusan_sizeBound1109, !dbg !122
  %cusan_accessOff1111 = sub i64 %cusan_rawPtrInt1089, %cusan_alignedPtrInt1105, !dbg !122
  %cusan_isInvalidLeft1112 = icmp slt i64 %cusan_accessOff1111, 8, !dbg !122
  %cusan_isInvalid1113 = or i1 %cusan_isInvalid1110, %cusan_isInvalidLeft1112, !dbg !122
  %cusan_isInvalidFinal1114 = or i1 %cusan_isInvalid1113, %cusan_isInvalidPtr1088, !dbg !122
  %cusan_isInvalidOrEpoch1115 = or i1 %cusan_isInvalidFinal1114, %cusan_isEpochInvalidOrPtr1099, !dbg !122
  br i1 %cusan_isInvalidOrEpoch1115, label %cusan_warn1116, label %mem.cont1117, !dbg !122, !prof !19

mem.cont1117:                                     ; preds = %cusan_warn1116, %mem.cont1086
  store float %451, ptr %cusan_rawPtr1090, align 4, !dbg !122, !tbaa !28, !cusan_instrumented !14
  br label %531, !dbg !123

452:                                              ; preds = %238
  %453 = add nuw nsw i32 %19, 1
  %454 = icmp samesign ult i32 %19, %256
  %455 = zext nneg i32 %19 to i64
  %456 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %455
  %457 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %455
  br label %458, !dbg !105

458:                                              ; preds = %482, %452
  %459 = phi i32 [ 2, %452 ], [ %483, %482 ]
  %460 = add i32 %459, 2047, !dbg !124
  %461 = and i32 %460, %453, !dbg !124
  %462 = icmp eq i32 %461, 0, !dbg !124
  %463 = and i1 %454, %462, !dbg !125
  br i1 %463, label %464, label %482, !dbg !125

464:                                              ; preds = %458
  %cusan_lowerV1118 = ptrtoint ptr %456 to i64, !dbg !126
  %465 = add i64 %cusan_lowerV1118, 4, !dbg !126
  %cusan_isInvalidRight1119 = icmp ugt i64 %465, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !126
  %cusan_accessOff1120 = sub i64 %cusan_lowerV1118, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !126
  %cusan_isInvalidLeft1121 = icmp slt i64 %cusan_accessOff1120, 0, !dbg !126
  %cusan_isInvalid1122 = or i1 %cusan_isInvalidRight1119, %cusan_isInvalidLeft1121, !dbg !126
  br i1 %cusan_isInvalid1122, label %cusan_warn1123, label %mem.cont1124, !dbg !126, !prof !19

mem.cont1124:                                     ; preds = %cusan_warn1123, %464
  %466 = load float, ptr %456, align 4, !dbg !126, !tbaa !28
  %467 = lshr exact i32 %459, 1, !dbg !127
  %468 = sub nsw i32 %19, %467, !dbg !128
  %469 = sext i32 %468 to i64, !dbg !129
  %470 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %469, !dbg !129
  %cusan_lowerV1125 = ptrtoint ptr %470 to i64, !dbg !129
  %471 = add i64 %cusan_lowerV1125, 4, !dbg !129
  %cusan_isInvalidRight1126 = icmp ugt i64 %471, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !129
  %cusan_accessOff1127 = sub i64 %cusan_lowerV1125, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !129
  %cusan_isInvalidLeft1128 = icmp slt i64 %cusan_accessOff1127, 0, !dbg !129
  %cusan_isInvalid1129 = or i1 %cusan_isInvalidRight1126, %cusan_isInvalidLeft1128, !dbg !129
  br i1 %cusan_isInvalid1129, label %cusan_warn1130, label %mem.cont1131, !dbg !129, !prof !19

mem.cont1131:                                     ; preds = %cusan_warn1130, %mem.cont1124
  %472 = load float, ptr %470, align 4, !dbg !129, !tbaa !28
  %473 = fadd contract float %466, %472, !dbg !130
  %cusan_lowerV1132 = ptrtoint ptr %456 to i64, !dbg !131
  %474 = add i64 %cusan_lowerV1132, 4, !dbg !131
  %cusan_isInvalidRight1133 = icmp ugt i64 %474, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !131
  %cusan_accessOff1134 = sub i64 %cusan_lowerV1132, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !131
  %cusan_isInvalidLeft1135 = icmp slt i64 %cusan_accessOff1134, 0, !dbg !131
  %cusan_isInvalid1136 = or i1 %cusan_isInvalidRight1133, %cusan_isInvalidLeft1135, !dbg !131
  br i1 %cusan_isInvalid1136, label %cusan_warn1137, label %mem.cont1138, !dbg !131, !prof !19

mem.cont1138:                                     ; preds = %cusan_warn1137, %mem.cont1131
  store float %473, ptr %456, align 4, !dbg !131, !tbaa !28
  %cusan_lowerV1139 = ptrtoint ptr %457 to i64, !dbg !132
  %475 = add i64 %cusan_lowerV1139, 4, !dbg !132
  %cusan_isInvalidRight1140 = icmp ugt i64 %475, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !132
  %cusan_accessOff1141 = sub i64 %cusan_lowerV1139, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !132
  %cusan_isInvalidLeft1142 = icmp slt i64 %cusan_accessOff1141, 0, !dbg !132
  %cusan_isInvalid1143 = or i1 %cusan_isInvalidRight1140, %cusan_isInvalidLeft1142, !dbg !132
  br i1 %cusan_isInvalid1143, label %cusan_warn1144, label %mem.cont1145, !dbg !132, !prof !19

mem.cont1145:                                     ; preds = %cusan_warn1144, %mem.cont1138
  %476 = load float, ptr %457, align 4, !dbg !132, !tbaa !28
  %477 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %469, !dbg !133
  %cusan_lowerV1146 = ptrtoint ptr %477 to i64, !dbg !133
  %478 = add i64 %cusan_lowerV1146, 4, !dbg !133
  %cusan_isInvalidRight1147 = icmp ugt i64 %478, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !133
  %cusan_accessOff1148 = sub i64 %cusan_lowerV1146, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !133
  %cusan_isInvalidLeft1149 = icmp slt i64 %cusan_accessOff1148, 0, !dbg !133
  %cusan_isInvalid1150 = or i1 %cusan_isInvalidRight1147, %cusan_isInvalidLeft1149, !dbg !133
  br i1 %cusan_isInvalid1150, label %cusan_warn1151, label %mem.cont1152, !dbg !133, !prof !19

mem.cont1152:                                     ; preds = %cusan_warn1151, %mem.cont1145
  %479 = load float, ptr %477, align 4, !dbg !133, !tbaa !28
  %480 = fadd contract float %476, %479, !dbg !134
  %cusan_lowerV1153 = ptrtoint ptr %457 to i64, !dbg !135
  %481 = add i64 %cusan_lowerV1153, 4, !dbg !135
  %cusan_isInvalidRight1154 = icmp ugt i64 %481, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !135
  %cusan_accessOff1155 = sub i64 %cusan_lowerV1153, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !135
  %cusan_isInvalidLeft1156 = icmp slt i64 %cusan_accessOff1155, 0, !dbg !135
  %cusan_isInvalid1157 = or i1 %cusan_isInvalidRight1154, %cusan_isInvalidLeft1156, !dbg !135
  br i1 %cusan_isInvalid1157, label %cusan_warn1158, label %mem.cont1159, !dbg !135, !prof !19

mem.cont1159:                                     ; preds = %cusan_warn1158, %mem.cont1152
  store float %480, ptr %457, align 4, !dbg !135, !tbaa !28
  br label %482, !dbg !136

482:                                              ; preds = %mem.cont1159, %458
  tail call void @llvm.nvvm.barrier0(), !dbg !137
  %483 = shl nsw i32 %459, 1, !dbg !138
  %484 = icmp samesign ugt i32 %483, %256, !dbg !104
  br i1 %484, label %.loopexit.loopexit, label %458, !dbg !105, !llvm.loop !139

.loopexit.loopexit:                               ; preds = %482
  br label %.loopexit, !dbg !142

.loopexit:                                        ; preds = %.loopexit.loopexit, %238
  %485 = add nsw i32 %256, -1, !dbg !142
  %486 = icmp eq i32 %19, %485, !dbg !143
  br i1 %486, label %487, label %531, !dbg !143

487:                                              ; preds = %.loopexit
  %488 = add nsw i32 %25, %20
  %489 = icmp slt i32 %256, %25, !dbg !144
  br i1 %489, label %498, label %490, !dbg !145

490:                                              ; preds = %487
  %491 = zext nneg i32 %19 to i64
  %492 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %491
  %cusan_lowerV1160 = ptrtoint ptr %492 to i64, !dbg !146
  %493 = add i64 %cusan_lowerV1160, 4, !dbg !146
  %cusan_isInvalidRight1161 = icmp ugt i64 %493, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !146
  %cusan_accessOff1162 = sub i64 %cusan_lowerV1160, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !146
  %cusan_isInvalidLeft1163 = icmp slt i64 %cusan_accessOff1162, 0, !dbg !146
  %cusan_isInvalid1164 = or i1 %cusan_isInvalidRight1161, %cusan_isInvalidLeft1163, !dbg !146
  br i1 %cusan_isInvalid1164, label %cusan_warn1165, label %mem.cont1166, !dbg !146, !prof !19

mem.cont1166:                                     ; preds = %cusan_warn1165, %490
  %494 = load float, ptr %492, align 4, !dbg !146, !tbaa !28
  %495 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %491
  %cusan_lowerV1167 = ptrtoint ptr %495 to i64, !dbg !147
  %496 = add i64 %cusan_lowerV1167, 4, !dbg !147
  %cusan_isInvalidRight1168 = icmp ugt i64 %496, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !147
  %cusan_accessOff1169 = sub i64 %cusan_lowerV1167, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !147
  %cusan_isInvalidLeft1170 = icmp slt i64 %cusan_accessOff1169, 0, !dbg !147
  %cusan_isInvalid1171 = or i1 %cusan_isInvalidRight1168, %cusan_isInvalidLeft1170, !dbg !147
  br i1 %cusan_isInvalid1171, label %cusan_warn1172, label %mem.cont1173, !dbg !147, !prof !19

mem.cont1173:                                     ; preds = %cusan_warn1172, %mem.cont1166
  %497 = load float, ptr %495, align 4, !dbg !147, !tbaa !28
  br label %523, !dbg !145

498:                                              ; preds = %487
  %499 = add nuw nsw i32 %256, %20, !dbg !148
  %500 = zext nneg i32 %19 to i64
  %501 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %500
  %502 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %500
  %cusan_lowerV1174 = ptrtoint ptr %501 to i64
  %503 = add i64 %cusan_lowerV1174, 4
  %cusan_isInvalidRight1175 = icmp ugt i64 %503, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048)
  %cusan_accessOff1176 = sub i64 %cusan_lowerV1174, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64)
  %cusan_isInvalidLeft1177 = icmp slt i64 %cusan_accessOff1176, 0
  %cusan_isInvalid1178 = or i1 %cusan_isInvalidRight1175, %cusan_isInvalidLeft1177
  br i1 %cusan_isInvalid1178, label %cusan_warn1179, label %mem.cont1180, !prof !19

mem.cont1180:                                     ; preds = %cusan_warn1179, %498
  %504 = load float, ptr %501, align 4, !tbaa !28
  %cusan_lowerV1181 = ptrtoint ptr %502 to i64
  %505 = add i64 %cusan_lowerV1181, 4
  %cusan_isInvalidRight1182 = icmp ugt i64 %505, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048)
  %cusan_accessOff1183 = sub i64 %cusan_lowerV1181, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64)
  %cusan_isInvalidLeft1184 = icmp slt i64 %cusan_accessOff1183, 0
  %cusan_isInvalid1185 = or i1 %cusan_isInvalidRight1182, %cusan_isInvalidLeft1184
  br i1 %cusan_isInvalid1185, label %cusan_warn1186, label %mem.cont1187, !prof !19

mem.cont1187:                                     ; preds = %cusan_warn1186, %mem.cont1180
  %506 = load float, ptr %502, align 4, !tbaa !28
  br label %507, !dbg !145

507:                                              ; preds = %mem.cont1249, %mem.cont1187
  %508 = phi float [ %506, %mem.cont1187 ], [ %517, %mem.cont1249 ], !dbg !149
  %509 = phi float [ %504, %mem.cont1187 ], [ %514, %mem.cont1249 ], !dbg !150
  %510 = phi i32 [ %499, %mem.cont1187 ], [ %518, %mem.cont1249 ]
  %511 = zext nneg i32 %510 to i64, !dbg !149
  %512 = getelementptr inbounds nuw float, ptr %3, i64 %511, !dbg !149
  %cusan_origPtrInt94 = ptrtoint ptr %3 to i64, !dbg !149
  %cusan_gepPtrInt95 = ptrtoint ptr %512 to i64, !dbg !149
  %cusan_isLocalShifted96 = lshr i64 %cusan_origPtrInt94, 48, !dbg !149
  %cusan_isLocal97 = and i64 %cusan_isLocalShifted96, 1, !dbg !149
  %cusan_dynOff98 = mul i64 %cusan_isLocal97, 8, !dbg !149
  %cusan_dynOff99 = add i64 %cusan_dynOff98, 41, !dbg !149
  %cusan_tagPart100 = lshr i64 %cusan_origPtrInt94, %cusan_dynOff99, !dbg !149
  %cusan_tag101 = and i64 %cusan_tagPart100, 63, !dbg !149
  %cusan_shiftBaseSize102 = add i64 %cusan_tag101, 3, !dbg !149
  %cusan_leastBits103 = xor i64 %cusan_origPtrInt94, %cusan_gepPtrInt95, !dbg !149
  %cusan_isInvalid104 = lshr i64 %cusan_leastBits103, %cusan_shiftBaseSize102, !dbg !149
  %cusan_isInvalidCmp105 = icmp ugt i64 %cusan_isInvalid104, 0, !dbg !149
  %cusan_isInvalidZExt106 = zext i1 %cusan_isInvalidCmp105 to i64, !dbg !149
  %cusan_isInvalidShifted107 = shl i64 %cusan_isInvalidZExt106, 63, !dbg !149
  %cusan_newGEPInt108 = or i64 %cusan_gepPtrInt95, %cusan_isInvalidShifted107, !dbg !149
  %cusan_newGEP109 = inttoptr i64 %cusan_newGEPInt108 to ptr, !dbg !149
  %cusan_ptrInt1188 = ptrtoint ptr %cusan_newGEP109 to i64, !dbg !149
  %cusan_isInvalidPtr1189 = icmp uge i64 %cusan_ptrInt1188, -9223372036854775808, !dbg !149
  %cusan_rawPtrInt1190 = and i64 %cusan_ptrInt1188, -1152640029630136321, !dbg !149
  %cusan_rawPtr1191 = inttoptr i64 %cusan_rawPtrInt1190 to ptr, !dbg !149
  %cusan_isLocalShifted1192 = lshr i64 %cusan_ptrInt1188, 48, !dbg !149
  %cusan_isLocal1193 = and i64 %cusan_isLocalShifted1192, 1, !dbg !149
  %cusan_dynOff1194 = mul i64 %cusan_isLocal1193, 8, !dbg !149
  %cusan_dynOff1195 = add i64 %cusan_dynOff1194, 41, !dbg !149
  %cusan_ptrEpoch1196 = lshr i64 %cusan_ptrInt1188, 54, !dbg !149
  %cusan_ptrEpochCast1197 = trunc i64 %cusan_ptrEpoch1196 to i8, !dbg !149
  %cusan_isEpochInvalid1198 = icmp ugt i8 %cusan_ptrEpochCast1197, %cusan_epochRem, !dbg !149
  %cusan_isLocali11199 = trunc i64 %cusan_isLocal1193 to i1, !dbg !149
  %cusan_isEpochInvalidOrPtr1200 = and i1 %cusan_isEpochInvalid1198, %cusan_isLocali11199, !dbg !149
  %cusan_tagPart1201 = lshr i64 %cusan_ptrInt1188, %cusan_dynOff1195, !dbg !149
  %cusan_tag1202 = and i64 %cusan_tagPart1201, 63, !dbg !149
  %cusan_alignMask1203 = shl i64 8, %cusan_tag1202, !dbg !149
  %cusan_alignMask1204 = sub i64 %cusan_alignMask1203, 1, !dbg !149
  %cusan_alignMask1205 = xor i64 %cusan_alignMask1204, -1, !dbg !149
  %cusan_alignedPtrInt1206 = and i64 %cusan_rawPtrInt1190, %cusan_alignMask1205, !dbg !149
  %cusan_alignedPtr1207 = inttoptr i64 %cusan_alignedPtrInt1206 to ptr, !dbg !149
  %cusan_exactSize1208 = load i64, ptr %cusan_alignedPtr1207, align 8, !dbg !149
  %cusan_bound1209 = add i64 %cusan_rawPtrInt1190, 4, !dbg !149
  %cusan_sizeBound1210 = add i64 %cusan_alignedPtrInt1206, %cusan_exactSize1208, !dbg !149
  %cusan_isInvalid1211 = icmp ugt i64 %cusan_bound1209, %cusan_sizeBound1210, !dbg !149
  %cusan_accessOff1212 = sub i64 %cusan_rawPtrInt1190, %cusan_alignedPtrInt1206, !dbg !149
  %cusan_isInvalidLeft1213 = icmp slt i64 %cusan_accessOff1212, 8, !dbg !149
  %cusan_isInvalid1214 = or i1 %cusan_isInvalid1211, %cusan_isInvalidLeft1213, !dbg !149
  %cusan_isInvalidFinal1215 = or i1 %cusan_isInvalid1214, %cusan_isInvalidPtr1189, !dbg !149
  %cusan_isInvalidOrEpoch1216 = or i1 %cusan_isInvalidFinal1215, %cusan_isEpochInvalidOrPtr1200, !dbg !149
  br i1 %cusan_isInvalidOrEpoch1216, label %cusan_warn1217, label %mem.cont1218, !dbg !149, !prof !19

mem.cont1218:                                     ; preds = %cusan_warn1217, %507
  %513 = load float, ptr %cusan_rawPtr1191, align 4, !dbg !149, !tbaa !28, !cusan_instrumented !14
  %514 = fadd contract float %509, %513, !dbg !151
  %515 = getelementptr inbounds nuw float, ptr %4, i64 %511, !dbg !152
  %cusan_origPtrInt110 = ptrtoint ptr %4 to i64, !dbg !152
  %cusan_gepPtrInt111 = ptrtoint ptr %515 to i64, !dbg !152
  %cusan_isLocalShifted112 = lshr i64 %cusan_origPtrInt110, 48, !dbg !152
  %cusan_isLocal113 = and i64 %cusan_isLocalShifted112, 1, !dbg !152
  %cusan_dynOff114 = mul i64 %cusan_isLocal113, 8, !dbg !152
  %cusan_dynOff115 = add i64 %cusan_dynOff114, 41, !dbg !152
  %cusan_tagPart116 = lshr i64 %cusan_origPtrInt110, %cusan_dynOff115, !dbg !152
  %cusan_tag117 = and i64 %cusan_tagPart116, 63, !dbg !152
  %cusan_shiftBaseSize118 = add i64 %cusan_tag117, 3, !dbg !152
  %cusan_leastBits119 = xor i64 %cusan_origPtrInt110, %cusan_gepPtrInt111, !dbg !152
  %cusan_isInvalid120 = lshr i64 %cusan_leastBits119, %cusan_shiftBaseSize118, !dbg !152
  %cusan_isInvalidCmp121 = icmp ugt i64 %cusan_isInvalid120, 0, !dbg !152
  %cusan_isInvalidZExt122 = zext i1 %cusan_isInvalidCmp121 to i64, !dbg !152
  %cusan_isInvalidShifted123 = shl i64 %cusan_isInvalidZExt122, 63, !dbg !152
  %cusan_newGEPInt124 = or i64 %cusan_gepPtrInt111, %cusan_isInvalidShifted123, !dbg !152
  %cusan_newGEP125 = inttoptr i64 %cusan_newGEPInt124 to ptr, !dbg !152
  %cusan_ptrInt1219 = ptrtoint ptr %cusan_newGEP125 to i64, !dbg !152
  %cusan_isInvalidPtr1220 = icmp uge i64 %cusan_ptrInt1219, -9223372036854775808, !dbg !152
  %cusan_rawPtrInt1221 = and i64 %cusan_ptrInt1219, -1152640029630136321, !dbg !152
  %cusan_rawPtr1222 = inttoptr i64 %cusan_rawPtrInt1221 to ptr, !dbg !152
  %cusan_isLocalShifted1223 = lshr i64 %cusan_ptrInt1219, 48, !dbg !152
  %cusan_isLocal1224 = and i64 %cusan_isLocalShifted1223, 1, !dbg !152
  %cusan_dynOff1225 = mul i64 %cusan_isLocal1224, 8, !dbg !152
  %cusan_dynOff1226 = add i64 %cusan_dynOff1225, 41, !dbg !152
  %cusan_ptrEpoch1227 = lshr i64 %cusan_ptrInt1219, 54, !dbg !152
  %cusan_ptrEpochCast1228 = trunc i64 %cusan_ptrEpoch1227 to i8, !dbg !152
  %cusan_isEpochInvalid1229 = icmp ugt i8 %cusan_ptrEpochCast1228, %cusan_epochRem, !dbg !152
  %cusan_isLocali11230 = trunc i64 %cusan_isLocal1224 to i1, !dbg !152
  %cusan_isEpochInvalidOrPtr1231 = and i1 %cusan_isEpochInvalid1229, %cusan_isLocali11230, !dbg !152
  %cusan_tagPart1232 = lshr i64 %cusan_ptrInt1219, %cusan_dynOff1226, !dbg !152
  %cusan_tag1233 = and i64 %cusan_tagPart1232, 63, !dbg !152
  %cusan_alignMask1234 = shl i64 8, %cusan_tag1233, !dbg !152
  %cusan_alignMask1235 = sub i64 %cusan_alignMask1234, 1, !dbg !152
  %cusan_alignMask1236 = xor i64 %cusan_alignMask1235, -1, !dbg !152
  %cusan_alignedPtrInt1237 = and i64 %cusan_rawPtrInt1221, %cusan_alignMask1236, !dbg !152
  %cusan_alignedPtr1238 = inttoptr i64 %cusan_alignedPtrInt1237 to ptr, !dbg !152
  %cusan_exactSize1239 = load i64, ptr %cusan_alignedPtr1238, align 8, !dbg !152
  %cusan_bound1240 = add i64 %cusan_rawPtrInt1221, 4, !dbg !152
  %cusan_sizeBound1241 = add i64 %cusan_alignedPtrInt1237, %cusan_exactSize1239, !dbg !152
  %cusan_isInvalid1242 = icmp ugt i64 %cusan_bound1240, %cusan_sizeBound1241, !dbg !152
  %cusan_accessOff1243 = sub i64 %cusan_rawPtrInt1221, %cusan_alignedPtrInt1237, !dbg !152
  %cusan_isInvalidLeft1244 = icmp slt i64 %cusan_accessOff1243, 8, !dbg !152
  %cusan_isInvalid1245 = or i1 %cusan_isInvalid1242, %cusan_isInvalidLeft1244, !dbg !152
  %cusan_isInvalidFinal1246 = or i1 %cusan_isInvalid1245, %cusan_isInvalidPtr1220, !dbg !152
  %cusan_isInvalidOrEpoch1247 = or i1 %cusan_isInvalidFinal1246, %cusan_isEpochInvalidOrPtr1231, !dbg !152
  br i1 %cusan_isInvalidOrEpoch1247, label %cusan_warn1248, label %mem.cont1249, !dbg !152, !prof !19

mem.cont1249:                                     ; preds = %cusan_warn1248, %mem.cont1218
  %516 = load float, ptr %cusan_rawPtr1222, align 4, !dbg !152, !tbaa !28, !cusan_instrumented !14
  %517 = fadd contract float %508, %516, !dbg !153
  %518 = add nuw nsw i32 %510, 1, !dbg !154
  %519 = icmp slt i32 %518, %488, !dbg !144
  br i1 %519, label %507, label %520, !dbg !145, !llvm.loop !155

520:                                              ; preds = %mem.cont1249
  %.lcssa12 = phi float [ %514, %mem.cont1249 ], !dbg !151
  %.lcssa = phi float [ %517, %mem.cont1249 ], !dbg !153
  %cusan_lowerV1250 = ptrtoint ptr %501 to i64, !dbg !157
  %521 = add i64 %cusan_lowerV1250, 4, !dbg !157
  %cusan_isInvalidRight1251 = icmp ugt i64 %521, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), i64 2048), !dbg !157
  %cusan_accessOff1252 = sub i64 %cusan_lowerV1250, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr) to i64), !dbg !157
  %cusan_isInvalidLeft1253 = icmp slt i64 %cusan_accessOff1252, 0, !dbg !157
  %cusan_isInvalid1254 = or i1 %cusan_isInvalidRight1251, %cusan_isInvalidLeft1253, !dbg !157
  br i1 %cusan_isInvalid1254, label %cusan_warn1255, label %mem.cont1256, !dbg !157, !prof !19

mem.cont1256:                                     ; preds = %cusan_warn1255, %520
  store float %.lcssa12, ptr %501, align 4, !dbg !157, !tbaa !28
  %cusan_lowerV1257 = ptrtoint ptr %502 to i64, !dbg !158
  %522 = add i64 %cusan_lowerV1257, 4, !dbg !158
  %cusan_isInvalidRight1258 = icmp ugt i64 %522, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), i64 2048), !dbg !158
  %cusan_accessOff1259 = sub i64 %cusan_lowerV1257, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr) to i64), !dbg !158
  %cusan_isInvalidLeft1260 = icmp slt i64 %cusan_accessOff1259, 0, !dbg !158
  %cusan_isInvalid1261 = or i1 %cusan_isInvalidRight1258, %cusan_isInvalidLeft1260, !dbg !158
  br i1 %cusan_isInvalid1261, label %cusan_warn1262, label %mem.cont1263, !dbg !158, !prof !19

mem.cont1263:                                     ; preds = %cusan_warn1262, %mem.cont1256
  store float %.lcssa, ptr %502, align 4, !dbg !158, !tbaa !28
  br label %523, !dbg !145

523:                                              ; preds = %mem.cont1263, %mem.cont1173
  %524 = phi float [ %497, %mem.cont1173 ], [ %.lcssa, %mem.cont1263 ], !dbg !147
  %525 = phi float [ %494, %mem.cont1173 ], [ %.lcssa12, %mem.cont1263 ], !dbg !146
  %526 = mul nsw i32 %2, %18, !dbg !159
  %527 = shl nsw i32 %526, 9, !dbg !160
  %528 = sext i32 %527 to i64, !dbg !161
  %529 = getelementptr inbounds float, ptr %3, i64 %528, !dbg !161
  %cusan_origPtrInt126 = ptrtoint ptr %3 to i64, !dbg !162
  %cusan_gepPtrInt127 = ptrtoint ptr %529 to i64, !dbg !162
  %cusan_isLocalShifted128 = lshr i64 %cusan_origPtrInt126, 48, !dbg !162
  %cusan_isLocal129 = and i64 %cusan_isLocalShifted128, 1, !dbg !162
  %cusan_dynOff130 = mul i64 %cusan_isLocal129, 8, !dbg !162
  %cusan_dynOff131 = add i64 %cusan_dynOff130, 41, !dbg !162
  %cusan_tagPart132 = lshr i64 %cusan_origPtrInt126, %cusan_dynOff131, !dbg !162
  %cusan_tag133 = and i64 %cusan_tagPart132, 63, !dbg !162
  %cusan_shiftBaseSize134 = add i64 %cusan_tag133, 3, !dbg !162
  %cusan_leastBits135 = xor i64 %cusan_origPtrInt126, %cusan_gepPtrInt127, !dbg !162
  %cusan_isInvalid136 = lshr i64 %cusan_leastBits135, %cusan_shiftBaseSize134, !dbg !162
  %cusan_isInvalidCmp137 = icmp ugt i64 %cusan_isInvalid136, 0, !dbg !162
  %cusan_isInvalidZExt138 = zext i1 %cusan_isInvalidCmp137 to i64, !dbg !162
  %cusan_isInvalidShifted139 = shl i64 %cusan_isInvalidZExt138, 63, !dbg !162
  %cusan_newGEPInt140 = or i64 %cusan_gepPtrInt127, %cusan_isInvalidShifted139, !dbg !162
  %cusan_newGEP141 = inttoptr i64 %cusan_newGEPInt140 to ptr, !dbg !162
  %cusan_ptrInt1264 = ptrtoint ptr %cusan_newGEP141 to i64, !dbg !162
  %cusan_isInvalidPtr1265 = icmp uge i64 %cusan_ptrInt1264, -9223372036854775808, !dbg !162
  %cusan_rawPtrInt1266 = and i64 %cusan_ptrInt1264, -1152640029630136321, !dbg !162
  %cusan_rawPtr1267 = inttoptr i64 %cusan_rawPtrInt1266 to ptr, !dbg !162
  %cusan_isLocalShifted1268 = lshr i64 %cusan_ptrInt1264, 48, !dbg !162
  %cusan_isLocal1269 = and i64 %cusan_isLocalShifted1268, 1, !dbg !162
  %cusan_dynOff1270 = mul i64 %cusan_isLocal1269, 8, !dbg !162
  %cusan_dynOff1271 = add i64 %cusan_dynOff1270, 41, !dbg !162
  %cusan_ptrEpoch1272 = lshr i64 %cusan_ptrInt1264, 54, !dbg !162
  %cusan_ptrEpochCast1273 = trunc i64 %cusan_ptrEpoch1272 to i8, !dbg !162
  %cusan_isEpochInvalid1274 = icmp ugt i8 %cusan_ptrEpochCast1273, %cusan_epochRem, !dbg !162
  %cusan_isLocali11275 = trunc i64 %cusan_isLocal1269 to i1, !dbg !162
  %cusan_isEpochInvalidOrPtr1276 = and i1 %cusan_isEpochInvalid1274, %cusan_isLocali11275, !dbg !162
  %cusan_tagPart1277 = lshr i64 %cusan_ptrInt1264, %cusan_dynOff1271, !dbg !162
  %cusan_tag1278 = and i64 %cusan_tagPart1277, 63, !dbg !162
  %cusan_alignMask1279 = shl i64 8, %cusan_tag1278, !dbg !162
  %cusan_alignMask1280 = sub i64 %cusan_alignMask1279, 1, !dbg !162
  %cusan_alignMask1281 = xor i64 %cusan_alignMask1280, -1, !dbg !162
  %cusan_alignedPtrInt1282 = and i64 %cusan_rawPtrInt1266, %cusan_alignMask1281, !dbg !162
  %cusan_alignedPtr1283 = inttoptr i64 %cusan_alignedPtrInt1282 to ptr, !dbg !162
  %cusan_exactSize1284 = load i64, ptr %cusan_alignedPtr1283, align 8, !dbg !162
  %cusan_bound1285 = add i64 %cusan_rawPtrInt1266, 4, !dbg !162
  %cusan_sizeBound1286 = add i64 %cusan_alignedPtrInt1282, %cusan_exactSize1284, !dbg !162
  %cusan_isInvalid1287 = icmp ugt i64 %cusan_bound1285, %cusan_sizeBound1286, !dbg !162
  %cusan_accessOff1288 = sub i64 %cusan_rawPtrInt1266, %cusan_alignedPtrInt1282, !dbg !162
  %cusan_isInvalidLeft1289 = icmp slt i64 %cusan_accessOff1288, 8, !dbg !162
  %cusan_isInvalid1290 = or i1 %cusan_isInvalid1287, %cusan_isInvalidLeft1289, !dbg !162
  %cusan_isInvalidFinal1291 = or i1 %cusan_isInvalid1290, %cusan_isInvalidPtr1265, !dbg !162
  %cusan_isInvalidOrEpoch1292 = or i1 %cusan_isInvalidFinal1291, %cusan_isEpochInvalidOrPtr1276, !dbg !162
  br i1 %cusan_isInvalidOrEpoch1292, label %cusan_warn1293, label %mem.cont1294, !dbg !162, !prof !19

mem.cont1294:                                     ; preds = %cusan_warn1293, %523
  store float %525, ptr %cusan_rawPtr1267, align 4, !dbg !162, !tbaa !28, !cusan_instrumented !14
  %530 = getelementptr inbounds float, ptr %4, i64 %528, !dbg !163
  %cusan_origPtrInt142 = ptrtoint ptr %4 to i64, !dbg !164
  %cusan_gepPtrInt143 = ptrtoint ptr %530 to i64, !dbg !164
  %cusan_isLocalShifted144 = lshr i64 %cusan_origPtrInt142, 48, !dbg !164
  %cusan_isLocal145 = and i64 %cusan_isLocalShifted144, 1, !dbg !164
  %cusan_dynOff146 = mul i64 %cusan_isLocal145, 8, !dbg !164
  %cusan_dynOff147 = add i64 %cusan_dynOff146, 41, !dbg !164
  %cusan_tagPart148 = lshr i64 %cusan_origPtrInt142, %cusan_dynOff147, !dbg !164
  %cusan_tag149 = and i64 %cusan_tagPart148, 63, !dbg !164
  %cusan_shiftBaseSize150 = add i64 %cusan_tag149, 3, !dbg !164
  %cusan_leastBits151 = xor i64 %cusan_origPtrInt142, %cusan_gepPtrInt143, !dbg !164
  %cusan_isInvalid152 = lshr i64 %cusan_leastBits151, %cusan_shiftBaseSize150, !dbg !164
  %cusan_isInvalidCmp153 = icmp ugt i64 %cusan_isInvalid152, 0, !dbg !164
  %cusan_isInvalidZExt154 = zext i1 %cusan_isInvalidCmp153 to i64, !dbg !164
  %cusan_isInvalidShifted155 = shl i64 %cusan_isInvalidZExt154, 63, !dbg !164
  %cusan_newGEPInt156 = or i64 %cusan_gepPtrInt143, %cusan_isInvalidShifted155, !dbg !164
  %cusan_newGEP157 = inttoptr i64 %cusan_newGEPInt156 to ptr, !dbg !164
  %cusan_ptrInt1295 = ptrtoint ptr %cusan_newGEP157 to i64, !dbg !164
  %cusan_isInvalidPtr1296 = icmp uge i64 %cusan_ptrInt1295, -9223372036854775808, !dbg !164
  %cusan_rawPtrInt1297 = and i64 %cusan_ptrInt1295, -1152640029630136321, !dbg !164
  %cusan_rawPtr1298 = inttoptr i64 %cusan_rawPtrInt1297 to ptr, !dbg !164
  %cusan_isLocalShifted1299 = lshr i64 %cusan_ptrInt1295, 48, !dbg !164
  %cusan_isLocal1300 = and i64 %cusan_isLocalShifted1299, 1, !dbg !164
  %cusan_dynOff1301 = mul i64 %cusan_isLocal1300, 8, !dbg !164
  %cusan_dynOff1302 = add i64 %cusan_dynOff1301, 41, !dbg !164
  %cusan_ptrEpoch1303 = lshr i64 %cusan_ptrInt1295, 54, !dbg !164
  %cusan_ptrEpochCast1304 = trunc i64 %cusan_ptrEpoch1303 to i8, !dbg !164
  %cusan_isEpochInvalid1305 = icmp ugt i8 %cusan_ptrEpochCast1304, %cusan_epochRem, !dbg !164
  %cusan_isLocali11306 = trunc i64 %cusan_isLocal1300 to i1, !dbg !164
  %cusan_isEpochInvalidOrPtr1307 = and i1 %cusan_isEpochInvalid1305, %cusan_isLocali11306, !dbg !164
  %cusan_tagPart1308 = lshr i64 %cusan_ptrInt1295, %cusan_dynOff1302, !dbg !164
  %cusan_tag1309 = and i64 %cusan_tagPart1308, 63, !dbg !164
  %cusan_alignMask1310 = shl i64 8, %cusan_tag1309, !dbg !164
  %cusan_alignMask1311 = sub i64 %cusan_alignMask1310, 1, !dbg !164
  %cusan_alignMask1312 = xor i64 %cusan_alignMask1311, -1, !dbg !164
  %cusan_alignedPtrInt1313 = and i64 %cusan_rawPtrInt1297, %cusan_alignMask1312, !dbg !164
  %cusan_alignedPtr1314 = inttoptr i64 %cusan_alignedPtrInt1313 to ptr, !dbg !164
  %cusan_exactSize1315 = load i64, ptr %cusan_alignedPtr1314, align 8, !dbg !164
  %cusan_bound1316 = add i64 %cusan_rawPtrInt1297, 4, !dbg !164
  %cusan_sizeBound1317 = add i64 %cusan_alignedPtrInt1313, %cusan_exactSize1315, !dbg !164
  %cusan_isInvalid1318 = icmp ugt i64 %cusan_bound1316, %cusan_sizeBound1317, !dbg !164
  %cusan_accessOff1319 = sub i64 %cusan_rawPtrInt1297, %cusan_alignedPtrInt1313, !dbg !164
  %cusan_isInvalidLeft1320 = icmp slt i64 %cusan_accessOff1319, 8, !dbg !164
  %cusan_isInvalid1321 = or i1 %cusan_isInvalid1318, %cusan_isInvalidLeft1320, !dbg !164
  %cusan_isInvalidFinal1322 = or i1 %cusan_isInvalid1321, %cusan_isInvalidPtr1296, !dbg !164
  %cusan_isInvalidOrEpoch1323 = or i1 %cusan_isInvalidFinal1322, %cusan_isEpochInvalidOrPtr1307, !dbg !164
  br i1 %cusan_isInvalidOrEpoch1323, label %cusan_warn1324, label %mem.cont1325, !dbg !164, !prof !19

mem.cont1325:                                     ; preds = %cusan_warn1324, %mem.cont1294
  store float %524, ptr %cusan_rawPtr1298, align 4, !dbg !164, !tbaa !28, !cusan_instrumented !14
  br label %531, !dbg !165

531:                                              ; preds = %mem.cont1325, %.loopexit, %mem.cont1117, %442, %mem.cont667, %225
  ret void, !dbg !166

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !14
  br label %mem.cont, !dbg !63

cusan_warn171:                                    ; preds = %27
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !76, !cusan_instrumented !14
  br label %mem.cont172, !dbg !76

cusan_warn178:                                    ; preds = %mem.cont172
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !77, !cusan_instrumented !14
  br label %mem.cont179, !dbg !77

cusan_warn209:                                    ; preds = %mem.cont179
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !78, !cusan_instrumented !14
  br label %mem.cont210, !dbg !78

cusan_warn216:                                    ; preds = %mem.cont210
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !79, !cusan_instrumented !14
  br label %mem.cont217, !dbg !79

cusan_warn223:                                    ; preds = %48
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !14
  br label %mem.cont224, !dbg !84

cusan_warn230:                                    ; preds = %mem.cont224
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont231, !dbg !86

cusan_warn237:                                    ; preds = %mem.cont231
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont238, !dbg !88

cusan_warn244:                                    ; preds = %mem.cont238
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !14
  br label %mem.cont245, !dbg !89

cusan_warn251:                                    ; preds = %mem.cont245
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !14
  br label %mem.cont252, !dbg !90

cusan_warn258:                                    ; preds = %mem.cont252
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !14
  br label %mem.cont259, !dbg !92

cusan_warn265:                                    ; preds = %68
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !14
  br label %mem.cont266, !dbg !84

cusan_warn272:                                    ; preds = %mem.cont266
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont273, !dbg !86

cusan_warn279:                                    ; preds = %mem.cont273
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont280, !dbg !88

cusan_warn286:                                    ; preds = %mem.cont280
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !14
  br label %mem.cont287, !dbg !89

cusan_warn293:                                    ; preds = %mem.cont287
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !14
  br label %mem.cont294, !dbg !90

cusan_warn300:                                    ; preds = %mem.cont294
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !14
  br label %mem.cont301, !dbg !92

cusan_warn307:                                    ; preds = %88
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !14
  br label %mem.cont308, !dbg !84

cusan_warn314:                                    ; preds = %mem.cont308
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont315, !dbg !86

cusan_warn321:                                    ; preds = %mem.cont315
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont322, !dbg !88

cusan_warn328:                                    ; preds = %mem.cont322
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !14
  br label %mem.cont329, !dbg !89

cusan_warn335:                                    ; preds = %mem.cont329
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !14
  br label %mem.cont336, !dbg !90

cusan_warn342:                                    ; preds = %mem.cont336
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !14
  br label %mem.cont343, !dbg !92

cusan_warn349:                                    ; preds = %108
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !14
  br label %mem.cont350, !dbg !84

cusan_warn356:                                    ; preds = %mem.cont350
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont357, !dbg !86

cusan_warn363:                                    ; preds = %mem.cont357
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont364, !dbg !88

cusan_warn370:                                    ; preds = %mem.cont364
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !14
  br label %mem.cont371, !dbg !89

cusan_warn377:                                    ; preds = %mem.cont371
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !14
  br label %mem.cont378, !dbg !90

cusan_warn384:                                    ; preds = %mem.cont378
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !14
  br label %mem.cont385, !dbg !92

cusan_warn391:                                    ; preds = %128
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !14
  br label %mem.cont392, !dbg !84

cusan_warn398:                                    ; preds = %mem.cont392
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont399, !dbg !86

cusan_warn405:                                    ; preds = %mem.cont399
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont406, !dbg !88

cusan_warn412:                                    ; preds = %mem.cont406
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !14
  br label %mem.cont413, !dbg !89

cusan_warn419:                                    ; preds = %mem.cont413
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !14
  br label %mem.cont420, !dbg !90

cusan_warn426:                                    ; preds = %mem.cont420
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !14
  br label %mem.cont427, !dbg !92

cusan_warn433:                                    ; preds = %148
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !14
  br label %mem.cont434, !dbg !84

cusan_warn440:                                    ; preds = %mem.cont434
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont441, !dbg !86

cusan_warn447:                                    ; preds = %mem.cont441
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont448, !dbg !88

cusan_warn454:                                    ; preds = %mem.cont448
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !14
  br label %mem.cont455, !dbg !89

cusan_warn461:                                    ; preds = %mem.cont455
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !14
  br label %mem.cont462, !dbg !90

cusan_warn468:                                    ; preds = %mem.cont462
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !14
  br label %mem.cont469, !dbg !92

cusan_warn475:                                    ; preds = %168
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !14
  br label %mem.cont476, !dbg !84

cusan_warn482:                                    ; preds = %mem.cont476
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont483, !dbg !86

cusan_warn489:                                    ; preds = %mem.cont483
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont490, !dbg !88

cusan_warn496:                                    ; preds = %mem.cont490
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !14
  br label %mem.cont497, !dbg !89

cusan_warn503:                                    ; preds = %mem.cont497
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !14
  br label %mem.cont504, !dbg !90

cusan_warn510:                                    ; preds = %mem.cont504
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !14
  br label %mem.cont511, !dbg !92

cusan_warn517:                                    ; preds = %188
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !14
  br label %mem.cont518, !dbg !84

cusan_warn524:                                    ; preds = %mem.cont518
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont525, !dbg !86

cusan_warn531:                                    ; preds = %mem.cont525
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont532, !dbg !88

cusan_warn538:                                    ; preds = %mem.cont532
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !14
  br label %mem.cont539, !dbg !89

cusan_warn545:                                    ; preds = %mem.cont539
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !14
  br label %mem.cont546, !dbg !90

cusan_warn552:                                    ; preds = %mem.cont546
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !14
  br label %mem.cont553, !dbg !92

cusan_warn559:                                    ; preds = %208
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !14
  br label %mem.cont560, !dbg !84

cusan_warn566:                                    ; preds = %mem.cont560
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont567, !dbg !86

cusan_warn573:                                    ; preds = %mem.cont567
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont574, !dbg !88

cusan_warn580:                                    ; preds = %mem.cont574
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !14
  br label %mem.cont581, !dbg !89

cusan_warn587:                                    ; preds = %mem.cont581
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !14
  br label %mem.cont588, !dbg !90

cusan_warn594:                                    ; preds = %mem.cont588
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !14
  br label %mem.cont595, !dbg !92

cusan_warn599:                                    ; preds = %227
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !96, !cusan_instrumented !14
  br label %mem.cont600, !dbg !96

cusan_warn630:                                    ; preds = %mem.cont600
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !97, !cusan_instrumented !14
  br label %mem.cont631, !dbg !97

cusan_warn635:                                    ; preds = %mem.cont631
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !98, !cusan_instrumented !14
  br label %mem.cont636, !dbg !98

cusan_warn666:                                    ; preds = %mem.cont636
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !99, !cusan_instrumented !14
  br label %mem.cont667, !dbg !99

cusan_warn673:                                    ; preds = %265
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !14
  br label %mem.cont674, !dbg !107

cusan_warn680:                                    ; preds = %mem.cont674
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !109, !cusan_instrumented !14
  br label %mem.cont681, !dbg !109

cusan_warn687:                                    ; preds = %mem.cont681
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !14
  br label %mem.cont688, !dbg !111

cusan_warn694:                                    ; preds = %mem.cont688
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !14
  br label %mem.cont695, !dbg !112

cusan_warn701:                                    ; preds = %mem.cont695
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !14
  br label %mem.cont702, !dbg !113

cusan_warn708:                                    ; preds = %mem.cont702
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont709, !dbg !115

cusan_warn715:                                    ; preds = %285
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !14
  br label %mem.cont716, !dbg !107

cusan_warn722:                                    ; preds = %mem.cont716
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !109, !cusan_instrumented !14
  br label %mem.cont723, !dbg !109

cusan_warn729:                                    ; preds = %mem.cont723
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !14
  br label %mem.cont730, !dbg !111

cusan_warn736:                                    ; preds = %mem.cont730
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !14
  br label %mem.cont737, !dbg !112

cusan_warn743:                                    ; preds = %mem.cont737
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !14
  br label %mem.cont744, !dbg !113

cusan_warn750:                                    ; preds = %mem.cont744
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont751, !dbg !115

cusan_warn757:                                    ; preds = %305
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !14
  br label %mem.cont758, !dbg !107

cusan_warn764:                                    ; preds = %mem.cont758
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !109, !cusan_instrumented !14
  br label %mem.cont765, !dbg !109

cusan_warn771:                                    ; preds = %mem.cont765
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !14
  br label %mem.cont772, !dbg !111

cusan_warn778:                                    ; preds = %mem.cont772
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !14
  br label %mem.cont779, !dbg !112

cusan_warn785:                                    ; preds = %mem.cont779
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !14
  br label %mem.cont786, !dbg !113

cusan_warn792:                                    ; preds = %mem.cont786
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont793, !dbg !115

cusan_warn799:                                    ; preds = %325
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !14
  br label %mem.cont800, !dbg !107

cusan_warn806:                                    ; preds = %mem.cont800
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !109, !cusan_instrumented !14
  br label %mem.cont807, !dbg !109

cusan_warn813:                                    ; preds = %mem.cont807
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !14
  br label %mem.cont814, !dbg !111

cusan_warn820:                                    ; preds = %mem.cont814
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !14
  br label %mem.cont821, !dbg !112

cusan_warn827:                                    ; preds = %mem.cont821
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !14
  br label %mem.cont828, !dbg !113

cusan_warn834:                                    ; preds = %mem.cont828
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont835, !dbg !115

cusan_warn841:                                    ; preds = %345
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !14
  br label %mem.cont842, !dbg !107

cusan_warn848:                                    ; preds = %mem.cont842
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !109, !cusan_instrumented !14
  br label %mem.cont849, !dbg !109

cusan_warn855:                                    ; preds = %mem.cont849
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !14
  br label %mem.cont856, !dbg !111

cusan_warn862:                                    ; preds = %mem.cont856
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !14
  br label %mem.cont863, !dbg !112

cusan_warn869:                                    ; preds = %mem.cont863
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !14
  br label %mem.cont870, !dbg !113

cusan_warn876:                                    ; preds = %mem.cont870
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont877, !dbg !115

cusan_warn883:                                    ; preds = %365
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !14
  br label %mem.cont884, !dbg !107

cusan_warn890:                                    ; preds = %mem.cont884
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !109, !cusan_instrumented !14
  br label %mem.cont891, !dbg !109

cusan_warn897:                                    ; preds = %mem.cont891
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !14
  br label %mem.cont898, !dbg !111

cusan_warn904:                                    ; preds = %mem.cont898
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !14
  br label %mem.cont905, !dbg !112

cusan_warn911:                                    ; preds = %mem.cont905
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !14
  br label %mem.cont912, !dbg !113

cusan_warn918:                                    ; preds = %mem.cont912
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont919, !dbg !115

cusan_warn925:                                    ; preds = %385
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !14
  br label %mem.cont926, !dbg !107

cusan_warn932:                                    ; preds = %mem.cont926
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !109, !cusan_instrumented !14
  br label %mem.cont933, !dbg !109

cusan_warn939:                                    ; preds = %mem.cont933
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !14
  br label %mem.cont940, !dbg !111

cusan_warn946:                                    ; preds = %mem.cont940
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !14
  br label %mem.cont947, !dbg !112

cusan_warn953:                                    ; preds = %mem.cont947
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !14
  br label %mem.cont954, !dbg !113

cusan_warn960:                                    ; preds = %mem.cont954
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont961, !dbg !115

cusan_warn967:                                    ; preds = %405
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !14
  br label %mem.cont968, !dbg !107

cusan_warn974:                                    ; preds = %mem.cont968
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !109, !cusan_instrumented !14
  br label %mem.cont975, !dbg !109

cusan_warn981:                                    ; preds = %mem.cont975
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !14
  br label %mem.cont982, !dbg !111

cusan_warn988:                                    ; preds = %mem.cont982
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !14
  br label %mem.cont989, !dbg !112

cusan_warn995:                                    ; preds = %mem.cont989
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !14
  br label %mem.cont996, !dbg !113

cusan_warn1002:                                   ; preds = %mem.cont996
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont1003, !dbg !115

cusan_warn1009:                                   ; preds = %425
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !14
  br label %mem.cont1010, !dbg !107

cusan_warn1016:                                   ; preds = %mem.cont1010
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !109, !cusan_instrumented !14
  br label %mem.cont1017, !dbg !109

cusan_warn1023:                                   ; preds = %mem.cont1017
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !14
  br label %mem.cont1024, !dbg !111

cusan_warn1030:                                   ; preds = %mem.cont1024
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !14
  br label %mem.cont1031, !dbg !112

cusan_warn1037:                                   ; preds = %mem.cont1031
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !14
  br label %mem.cont1038, !dbg !113

cusan_warn1044:                                   ; preds = %mem.cont1038
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont1045, !dbg !115

cusan_warn1049:                                   ; preds = %444
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !119, !cusan_instrumented !14
  br label %mem.cont1050, !dbg !119

cusan_warn1080:                                   ; preds = %mem.cont1050
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !120, !cusan_instrumented !14
  br label %mem.cont1081, !dbg !120

cusan_warn1085:                                   ; preds = %mem.cont1081
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !14
  br label %mem.cont1086, !dbg !121

cusan_warn1116:                                   ; preds = %mem.cont1086
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !122, !cusan_instrumented !14
  br label %mem.cont1117, !dbg !122

cusan_warn1123:                                   ; preds = %464
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !126, !cusan_instrumented !14
  br label %mem.cont1124, !dbg !126

cusan_warn1130:                                   ; preds = %mem.cont1124
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !129, !cusan_instrumented !14
  br label %mem.cont1131, !dbg !129

cusan_warn1137:                                   ; preds = %mem.cont1131
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !131, !cusan_instrumented !14
  br label %mem.cont1138, !dbg !131

cusan_warn1144:                                   ; preds = %mem.cont1138
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !132, !cusan_instrumented !14
  br label %mem.cont1145, !dbg !132

cusan_warn1151:                                   ; preds = %mem.cont1145
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !133, !cusan_instrumented !14
  br label %mem.cont1152, !dbg !133

cusan_warn1158:                                   ; preds = %mem.cont1152
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !135, !cusan_instrumented !14
  br label %mem.cont1159, !dbg !135

cusan_warn1165:                                   ; preds = %490
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !14
  br label %mem.cont1166, !dbg !146

cusan_warn1172:                                   ; preds = %mem.cont1166
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !147, !cusan_instrumented !14
  br label %mem.cont1173, !dbg !147

cusan_warn1179:                                   ; preds = %498
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont1180

cusan_warn1186:                                   ; preds = %mem.cont1180
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont1187

cusan_warn1217:                                   ; preds = %507
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !149, !cusan_instrumented !14
  br label %mem.cont1218, !dbg !149

cusan_warn1248:                                   ; preds = %mem.cont1218
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !152, !cusan_instrumented !14
  br label %mem.cont1249, !dbg !152

cusan_warn1255:                                   ; preds = %520
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !157, !cusan_instrumented !14
  br label %mem.cont1256, !dbg !157

cusan_warn1262:                                   ; preds = %mem.cont1256
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !158, !cusan_instrumented !14
  br label %mem.cont1263, !dbg !158

cusan_warn1293:                                   ; preds = %523
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !162, !cusan_instrumented !14
  br label %mem.cont1294, !dbg !162

cusan_warn1324:                                   ; preds = %mem.cont1294
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !164, !cusan_instrumented !14
  br label %mem.cont1325, !dbg !164
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z4sradfiilPiS_S_S_PfS0_S0_S0_fS0_S0_(float noundef %0, i32 noundef %1, i32 noundef %2, i64 noundef %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef writeonly captures(none) %8, ptr noundef writeonly captures(none) %9, ptr noundef writeonly captures(none) %10, ptr noundef writeonly captures(none) %11, float noundef %12, ptr noundef writeonly captures(none) %13, ptr noundef readonly captures(none) %14) local_unnamed_addr #0 !dbg !167 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !169
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !169
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !169
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !169
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !169
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !169
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !169
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !169
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !169
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !169
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !169
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !169
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !169
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !169
  %16 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !169
  %17 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !169
  %18 = add i32 %17, %16, !dbg !169
  %19 = add i32 %cusan_tid_x, %18, !dbg !169
  %20 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !169
  %21 = mul i32 %cusan_blk_z, %20, !dbg !169
  %22 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !169
  %23 = add i32 %22, %21, !dbg !169
  %24 = add i32 %cusan_blk_x, %23, !dbg !169
  %25 = mul i32 %24, %blockSize, !dbg !169
  %26 = add i32 %19, %25, !dbg !169
  %cusan_epochIdx = urem i32 %26, 524288, !dbg !169
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !169
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !169
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !169
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !169
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !169
  %27 = add i64 %cusan_lowerV, 1, !dbg !169
  %cusan_isInvalidRight = icmp ugt i64 %27, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !169
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !169
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !169
  %cusan_isInvalid211 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !169
  br i1 %cusan_isInvalid211, label %cusan_warn, label %mem.cont, !dbg !169, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %15
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !169
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !169
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !169
  %28 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !169
  %29 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !171
  %30 = shl nsw i32 %28, 9, !dbg !173
  %31 = add nuw nsw i32 %30, %29, !dbg !174
  %32 = zext nneg i32 %31 to i64, !dbg !175
  %33 = icmp sgt i64 %3, %32, !dbg !176
  br i1 %33, label %34, label %124, !dbg !176

34:                                               ; preds = %mem.cont
  %35 = add nuw nsw i32 %31, 1, !dbg !177
  %36 = sdiv i32 %35, %1, !dbg !178
  %37 = mul i32 %36, %1, !dbg !179
  %38 = sub i32 %35, %37, !dbg !179
  %39 = icmp eq i32 %35, %37, !dbg !180
  %40 = select i1 %39, i32 %1, i32 %38, !dbg !180
  %41 = sext i1 %39 to i32, !dbg !180
  %42 = add nsw i32 %36, %41, !dbg !180
  %43 = add nsw i32 %40, -1, !dbg !181
  %44 = getelementptr inbounds nuw float, ptr %14, i64 %32, !dbg !182
  %cusan_origPtrInt = ptrtoint ptr %14 to i64, !dbg !182
  %cusan_gepPtrInt = ptrtoint ptr %44 to i64, !dbg !182
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !182
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !182
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !182
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !182
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !182
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !182
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !182
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !182
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !182
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !182
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !182
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !182
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !182
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !182
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !182
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !182
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !182
  %cusan_isLocalShifted212 = lshr i64 %cusan_ptrInt, 48, !dbg !182
  %cusan_isLocal213 = and i64 %cusan_isLocalShifted212, 1, !dbg !182
  %cusan_dynOff214 = mul i64 %cusan_isLocal213, 8, !dbg !182
  %cusan_dynOff215 = add i64 %cusan_dynOff214, 41, !dbg !182
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !182
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !182
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !182
  %cusan_isLocali1 = trunc i64 %cusan_isLocal213 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !182
  %cusan_tagPart216 = lshr i64 %cusan_ptrInt, %cusan_dynOff215, !dbg !182
  %cusan_tag217 = and i64 %cusan_tagPart216, 63, !dbg !182
  %cusan_alignMask = shl i64 8, %cusan_tag217, !dbg !182
  %cusan_alignMask218 = sub i64 %cusan_alignMask, 1, !dbg !182
  %cusan_alignMask219 = xor i64 %cusan_alignMask218, -1, !dbg !182
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask219, !dbg !182
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !182
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !182
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !182
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !182
  %cusan_isInvalid220 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !182
  %cusan_accessOff221 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !182
  %cusan_isInvalidLeft222 = icmp slt i64 %cusan_accessOff221, 8, !dbg !182
  %cusan_isInvalid223 = or i1 %cusan_isInvalid220, %cusan_isInvalidLeft222, !dbg !182
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid223, %cusan_isInvalidPtr, !dbg !182
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !182
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn224, label %mem.cont225, !dbg !182, !prof !19

mem.cont225:                                      ; preds = %cusan_warn224, %34
  %45 = load float, ptr %cusan_rawPtr, align 4, !dbg !182, !tbaa !28, !cusan_instrumented !14
  %46 = sext i32 %43 to i64, !dbg !183
  %47 = getelementptr inbounds i32, ptr %4, i64 %46, !dbg !183
  %cusan_origPtrInt3 = ptrtoint ptr %4 to i64, !dbg !183
  %cusan_gepPtrInt4 = ptrtoint ptr %47 to i64, !dbg !183
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !183
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !183
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !183
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !183
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !183
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !183
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !183
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !183
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !183
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !183
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !183
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !183
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !183
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !183
  %cusan_ptrInt226 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !183
  %cusan_isInvalidPtr227 = icmp uge i64 %cusan_ptrInt226, -9223372036854775808, !dbg !183
  %cusan_rawPtrInt228 = and i64 %cusan_ptrInt226, -1152640029630136321, !dbg !183
  %cusan_rawPtr229 = inttoptr i64 %cusan_rawPtrInt228 to ptr, !dbg !183
  %cusan_isLocalShifted230 = lshr i64 %cusan_ptrInt226, 48, !dbg !183
  %cusan_isLocal231 = and i64 %cusan_isLocalShifted230, 1, !dbg !183
  %cusan_dynOff232 = mul i64 %cusan_isLocal231, 8, !dbg !183
  %cusan_dynOff233 = add i64 %cusan_dynOff232, 41, !dbg !183
  %cusan_ptrEpoch234 = lshr i64 %cusan_ptrInt226, 54, !dbg !183
  %cusan_ptrEpochCast235 = trunc i64 %cusan_ptrEpoch234 to i8, !dbg !183
  %cusan_isEpochInvalid236 = icmp ugt i8 %cusan_ptrEpochCast235, %cusan_epochRem, !dbg !183
  %cusan_isLocali1237 = trunc i64 %cusan_isLocal231 to i1, !dbg !183
  %cusan_isEpochInvalidOrPtr238 = and i1 %cusan_isEpochInvalid236, %cusan_isLocali1237, !dbg !183
  %cusan_tagPart239 = lshr i64 %cusan_ptrInt226, %cusan_dynOff233, !dbg !183
  %cusan_tag240 = and i64 %cusan_tagPart239, 63, !dbg !183
  %cusan_alignMask241 = shl i64 8, %cusan_tag240, !dbg !183
  %cusan_alignMask242 = sub i64 %cusan_alignMask241, 1, !dbg !183
  %cusan_alignMask243 = xor i64 %cusan_alignMask242, -1, !dbg !183
  %cusan_alignedPtrInt244 = and i64 %cusan_rawPtrInt228, %cusan_alignMask243, !dbg !183
  %cusan_alignedPtr245 = inttoptr i64 %cusan_alignedPtrInt244 to ptr, !dbg !183
  %cusan_exactSize246 = load i64, ptr %cusan_alignedPtr245, align 8, !dbg !183
  %cusan_bound247 = add i64 %cusan_rawPtrInt228, 4, !dbg !183
  %cusan_sizeBound248 = add i64 %cusan_alignedPtrInt244, %cusan_exactSize246, !dbg !183
  %cusan_isInvalid249 = icmp ugt i64 %cusan_bound247, %cusan_sizeBound248, !dbg !183
  %cusan_accessOff250 = sub i64 %cusan_rawPtrInt228, %cusan_alignedPtrInt244, !dbg !183
  %cusan_isInvalidLeft251 = icmp slt i64 %cusan_accessOff250, 8, !dbg !183
  %cusan_isInvalid252 = or i1 %cusan_isInvalid249, %cusan_isInvalidLeft251, !dbg !183
  %cusan_isInvalidFinal253 = or i1 %cusan_isInvalid252, %cusan_isInvalidPtr227, !dbg !183
  %cusan_isInvalidOrEpoch254 = or i1 %cusan_isInvalidFinal253, %cusan_isEpochInvalidOrPtr238, !dbg !183
  br i1 %cusan_isInvalidOrEpoch254, label %cusan_warn255, label %mem.cont256, !dbg !183, !prof !19

mem.cont256:                                      ; preds = %cusan_warn255, %mem.cont225
  %48 = load i32, ptr %cusan_rawPtr229, align 4, !dbg !183, !tbaa !184, !cusan_instrumented !14
  %49 = mul nsw i32 %42, %1, !dbg !186
  %50 = add nsw i32 %49, %48, !dbg !187
  %51 = sext i32 %50 to i64, !dbg !188
  %52 = getelementptr inbounds float, ptr %14, i64 %51, !dbg !188
  %cusan_origPtrInt19 = ptrtoint ptr %14 to i64, !dbg !188
  %cusan_gepPtrInt20 = ptrtoint ptr %52 to i64, !dbg !188
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !188
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !188
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !188
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !188
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !188
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !188
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !188
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !188
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !188
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !188
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !188
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !188
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !188
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !188
  %cusan_ptrInt257 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !188
  %cusan_isInvalidPtr258 = icmp uge i64 %cusan_ptrInt257, -9223372036854775808, !dbg !188
  %cusan_rawPtrInt259 = and i64 %cusan_ptrInt257, -1152640029630136321, !dbg !188
  %cusan_rawPtr260 = inttoptr i64 %cusan_rawPtrInt259 to ptr, !dbg !188
  %cusan_isLocalShifted261 = lshr i64 %cusan_ptrInt257, 48, !dbg !188
  %cusan_isLocal262 = and i64 %cusan_isLocalShifted261, 1, !dbg !188
  %cusan_dynOff263 = mul i64 %cusan_isLocal262, 8, !dbg !188
  %cusan_dynOff264 = add i64 %cusan_dynOff263, 41, !dbg !188
  %cusan_ptrEpoch265 = lshr i64 %cusan_ptrInt257, 54, !dbg !188
  %cusan_ptrEpochCast266 = trunc i64 %cusan_ptrEpoch265 to i8, !dbg !188
  %cusan_isEpochInvalid267 = icmp ugt i8 %cusan_ptrEpochCast266, %cusan_epochRem, !dbg !188
  %cusan_isLocali1268 = trunc i64 %cusan_isLocal262 to i1, !dbg !188
  %cusan_isEpochInvalidOrPtr269 = and i1 %cusan_isEpochInvalid267, %cusan_isLocali1268, !dbg !188
  %cusan_tagPart270 = lshr i64 %cusan_ptrInt257, %cusan_dynOff264, !dbg !188
  %cusan_tag271 = and i64 %cusan_tagPart270, 63, !dbg !188
  %cusan_alignMask272 = shl i64 8, %cusan_tag271, !dbg !188
  %cusan_alignMask273 = sub i64 %cusan_alignMask272, 1, !dbg !188
  %cusan_alignMask274 = xor i64 %cusan_alignMask273, -1, !dbg !188
  %cusan_alignedPtrInt275 = and i64 %cusan_rawPtrInt259, %cusan_alignMask274, !dbg !188
  %cusan_alignedPtr276 = inttoptr i64 %cusan_alignedPtrInt275 to ptr, !dbg !188
  %cusan_exactSize277 = load i64, ptr %cusan_alignedPtr276, align 8, !dbg !188
  %cusan_bound278 = add i64 %cusan_rawPtrInt259, 4, !dbg !188
  %cusan_sizeBound279 = add i64 %cusan_alignedPtrInt275, %cusan_exactSize277, !dbg !188
  %cusan_isInvalid280 = icmp ugt i64 %cusan_bound278, %cusan_sizeBound279, !dbg !188
  %cusan_accessOff281 = sub i64 %cusan_rawPtrInt259, %cusan_alignedPtrInt275, !dbg !188
  %cusan_isInvalidLeft282 = icmp slt i64 %cusan_accessOff281, 8, !dbg !188
  %cusan_isInvalid283 = or i1 %cusan_isInvalid280, %cusan_isInvalidLeft282, !dbg !188
  %cusan_isInvalidFinal284 = or i1 %cusan_isInvalid283, %cusan_isInvalidPtr258, !dbg !188
  %cusan_isInvalidOrEpoch285 = or i1 %cusan_isInvalidFinal284, %cusan_isEpochInvalidOrPtr269, !dbg !188
  br i1 %cusan_isInvalidOrEpoch285, label %cusan_warn286, label %mem.cont287, !dbg !188, !prof !19

mem.cont287:                                      ; preds = %cusan_warn286, %mem.cont256
  %53 = load float, ptr %cusan_rawPtr260, align 4, !dbg !188, !tbaa !28, !cusan_instrumented !14
  %54 = fsub contract float %53, %45, !dbg !189
  %55 = getelementptr inbounds i32, ptr %5, i64 %46, !dbg !190
  %cusan_origPtrInt35 = ptrtoint ptr %5 to i64, !dbg !190
  %cusan_gepPtrInt36 = ptrtoint ptr %55 to i64, !dbg !190
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !190
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !190
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !190
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !190
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !190
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !190
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !190
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !190
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !190
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !190
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !190
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !190
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !190
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !190
  %cusan_ptrInt288 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !190
  %cusan_isInvalidPtr289 = icmp uge i64 %cusan_ptrInt288, -9223372036854775808, !dbg !190
  %cusan_rawPtrInt290 = and i64 %cusan_ptrInt288, -1152640029630136321, !dbg !190
  %cusan_rawPtr291 = inttoptr i64 %cusan_rawPtrInt290 to ptr, !dbg !190
  %cusan_isLocalShifted292 = lshr i64 %cusan_ptrInt288, 48, !dbg !190
  %cusan_isLocal293 = and i64 %cusan_isLocalShifted292, 1, !dbg !190
  %cusan_dynOff294 = mul i64 %cusan_isLocal293, 8, !dbg !190
  %cusan_dynOff295 = add i64 %cusan_dynOff294, 41, !dbg !190
  %cusan_ptrEpoch296 = lshr i64 %cusan_ptrInt288, 54, !dbg !190
  %cusan_ptrEpochCast297 = trunc i64 %cusan_ptrEpoch296 to i8, !dbg !190
  %cusan_isEpochInvalid298 = icmp ugt i8 %cusan_ptrEpochCast297, %cusan_epochRem, !dbg !190
  %cusan_isLocali1299 = trunc i64 %cusan_isLocal293 to i1, !dbg !190
  %cusan_isEpochInvalidOrPtr300 = and i1 %cusan_isEpochInvalid298, %cusan_isLocali1299, !dbg !190
  %cusan_tagPart301 = lshr i64 %cusan_ptrInt288, %cusan_dynOff295, !dbg !190
  %cusan_tag302 = and i64 %cusan_tagPart301, 63, !dbg !190
  %cusan_alignMask303 = shl i64 8, %cusan_tag302, !dbg !190
  %cusan_alignMask304 = sub i64 %cusan_alignMask303, 1, !dbg !190
  %cusan_alignMask305 = xor i64 %cusan_alignMask304, -1, !dbg !190
  %cusan_alignedPtrInt306 = and i64 %cusan_rawPtrInt290, %cusan_alignMask305, !dbg !190
  %cusan_alignedPtr307 = inttoptr i64 %cusan_alignedPtrInt306 to ptr, !dbg !190
  %cusan_exactSize308 = load i64, ptr %cusan_alignedPtr307, align 8, !dbg !190
  %cusan_bound309 = add i64 %cusan_rawPtrInt290, 4, !dbg !190
  %cusan_sizeBound310 = add i64 %cusan_alignedPtrInt306, %cusan_exactSize308, !dbg !190
  %cusan_isInvalid311 = icmp ugt i64 %cusan_bound309, %cusan_sizeBound310, !dbg !190
  %cusan_accessOff312 = sub i64 %cusan_rawPtrInt290, %cusan_alignedPtrInt306, !dbg !190
  %cusan_isInvalidLeft313 = icmp slt i64 %cusan_accessOff312, 8, !dbg !190
  %cusan_isInvalid314 = or i1 %cusan_isInvalid311, %cusan_isInvalidLeft313, !dbg !190
  %cusan_isInvalidFinal315 = or i1 %cusan_isInvalid314, %cusan_isInvalidPtr289, !dbg !190
  %cusan_isInvalidOrEpoch316 = or i1 %cusan_isInvalidFinal315, %cusan_isEpochInvalidOrPtr300, !dbg !190
  br i1 %cusan_isInvalidOrEpoch316, label %cusan_warn317, label %mem.cont318, !dbg !190, !prof !19

mem.cont318:                                      ; preds = %cusan_warn317, %mem.cont287
  %56 = load i32, ptr %cusan_rawPtr291, align 4, !dbg !190, !tbaa !184, !cusan_instrumented !14
  %57 = add nsw i32 %49, %56, !dbg !191
  %58 = sext i32 %57 to i64, !dbg !192
  %59 = getelementptr inbounds float, ptr %14, i64 %58, !dbg !192
  %cusan_origPtrInt51 = ptrtoint ptr %14 to i64, !dbg !192
  %cusan_gepPtrInt52 = ptrtoint ptr %59 to i64, !dbg !192
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !192
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !192
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !192
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !192
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !192
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !192
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !192
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !192
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !192
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !192
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !192
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !192
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !192
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !192
  %cusan_ptrInt319 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !192
  %cusan_isInvalidPtr320 = icmp uge i64 %cusan_ptrInt319, -9223372036854775808, !dbg !192
  %cusan_rawPtrInt321 = and i64 %cusan_ptrInt319, -1152640029630136321, !dbg !192
  %cusan_rawPtr322 = inttoptr i64 %cusan_rawPtrInt321 to ptr, !dbg !192
  %cusan_isLocalShifted323 = lshr i64 %cusan_ptrInt319, 48, !dbg !192
  %cusan_isLocal324 = and i64 %cusan_isLocalShifted323, 1, !dbg !192
  %cusan_dynOff325 = mul i64 %cusan_isLocal324, 8, !dbg !192
  %cusan_dynOff326 = add i64 %cusan_dynOff325, 41, !dbg !192
  %cusan_ptrEpoch327 = lshr i64 %cusan_ptrInt319, 54, !dbg !192
  %cusan_ptrEpochCast328 = trunc i64 %cusan_ptrEpoch327 to i8, !dbg !192
  %cusan_isEpochInvalid329 = icmp ugt i8 %cusan_ptrEpochCast328, %cusan_epochRem, !dbg !192
  %cusan_isLocali1330 = trunc i64 %cusan_isLocal324 to i1, !dbg !192
  %cusan_isEpochInvalidOrPtr331 = and i1 %cusan_isEpochInvalid329, %cusan_isLocali1330, !dbg !192
  %cusan_tagPart332 = lshr i64 %cusan_ptrInt319, %cusan_dynOff326, !dbg !192
  %cusan_tag333 = and i64 %cusan_tagPart332, 63, !dbg !192
  %cusan_alignMask334 = shl i64 8, %cusan_tag333, !dbg !192
  %cusan_alignMask335 = sub i64 %cusan_alignMask334, 1, !dbg !192
  %cusan_alignMask336 = xor i64 %cusan_alignMask335, -1, !dbg !192
  %cusan_alignedPtrInt337 = and i64 %cusan_rawPtrInt321, %cusan_alignMask336, !dbg !192
  %cusan_alignedPtr338 = inttoptr i64 %cusan_alignedPtrInt337 to ptr, !dbg !192
  %cusan_exactSize339 = load i64, ptr %cusan_alignedPtr338, align 8, !dbg !192
  %cusan_bound340 = add i64 %cusan_rawPtrInt321, 4, !dbg !192
  %cusan_sizeBound341 = add i64 %cusan_alignedPtrInt337, %cusan_exactSize339, !dbg !192
  %cusan_isInvalid342 = icmp ugt i64 %cusan_bound340, %cusan_sizeBound341, !dbg !192
  %cusan_accessOff343 = sub i64 %cusan_rawPtrInt321, %cusan_alignedPtrInt337, !dbg !192
  %cusan_isInvalidLeft344 = icmp slt i64 %cusan_accessOff343, 8, !dbg !192
  %cusan_isInvalid345 = or i1 %cusan_isInvalid342, %cusan_isInvalidLeft344, !dbg !192
  %cusan_isInvalidFinal346 = or i1 %cusan_isInvalid345, %cusan_isInvalidPtr320, !dbg !192
  %cusan_isInvalidOrEpoch347 = or i1 %cusan_isInvalidFinal346, %cusan_isEpochInvalidOrPtr331, !dbg !192
  br i1 %cusan_isInvalidOrEpoch347, label %cusan_warn348, label %mem.cont349, !dbg !192, !prof !19

mem.cont349:                                      ; preds = %cusan_warn348, %mem.cont318
  %60 = load float, ptr %cusan_rawPtr322, align 4, !dbg !192, !tbaa !28, !cusan_instrumented !14
  %61 = fsub contract float %60, %45, !dbg !193
  %62 = sext i32 %42 to i64, !dbg !194
  %63 = getelementptr inbounds i32, ptr %7, i64 %62, !dbg !194
  %cusan_origPtrInt67 = ptrtoint ptr %7 to i64, !dbg !194
  %cusan_gepPtrInt68 = ptrtoint ptr %63 to i64, !dbg !194
  %cusan_isLocalShifted69 = lshr i64 %cusan_origPtrInt67, 48, !dbg !194
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !194
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !194
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !194
  %cusan_tagPart73 = lshr i64 %cusan_origPtrInt67, %cusan_dynOff72, !dbg !194
  %cusan_tag74 = and i64 %cusan_tagPart73, 63, !dbg !194
  %cusan_shiftBaseSize75 = add i64 %cusan_tag74, 3, !dbg !194
  %cusan_leastBits76 = xor i64 %cusan_origPtrInt67, %cusan_gepPtrInt68, !dbg !194
  %cusan_isInvalid77 = lshr i64 %cusan_leastBits76, %cusan_shiftBaseSize75, !dbg !194
  %cusan_isInvalidCmp78 = icmp ugt i64 %cusan_isInvalid77, 0, !dbg !194
  %cusan_isInvalidZExt79 = zext i1 %cusan_isInvalidCmp78 to i64, !dbg !194
  %cusan_isInvalidShifted80 = shl i64 %cusan_isInvalidZExt79, 63, !dbg !194
  %cusan_newGEPInt81 = or i64 %cusan_gepPtrInt68, %cusan_isInvalidShifted80, !dbg !194
  %cusan_newGEP82 = inttoptr i64 %cusan_newGEPInt81 to ptr, !dbg !194
  %cusan_ptrInt350 = ptrtoint ptr %cusan_newGEP82 to i64, !dbg !194
  %cusan_isInvalidPtr351 = icmp uge i64 %cusan_ptrInt350, -9223372036854775808, !dbg !194
  %cusan_rawPtrInt352 = and i64 %cusan_ptrInt350, -1152640029630136321, !dbg !194
  %cusan_rawPtr353 = inttoptr i64 %cusan_rawPtrInt352 to ptr, !dbg !194
  %cusan_isLocalShifted354 = lshr i64 %cusan_ptrInt350, 48, !dbg !194
  %cusan_isLocal355 = and i64 %cusan_isLocalShifted354, 1, !dbg !194
  %cusan_dynOff356 = mul i64 %cusan_isLocal355, 8, !dbg !194
  %cusan_dynOff357 = add i64 %cusan_dynOff356, 41, !dbg !194
  %cusan_ptrEpoch358 = lshr i64 %cusan_ptrInt350, 54, !dbg !194
  %cusan_ptrEpochCast359 = trunc i64 %cusan_ptrEpoch358 to i8, !dbg !194
  %cusan_isEpochInvalid360 = icmp ugt i8 %cusan_ptrEpochCast359, %cusan_epochRem, !dbg !194
  %cusan_isLocali1361 = trunc i64 %cusan_isLocal355 to i1, !dbg !194
  %cusan_isEpochInvalidOrPtr362 = and i1 %cusan_isEpochInvalid360, %cusan_isLocali1361, !dbg !194
  %cusan_tagPart363 = lshr i64 %cusan_ptrInt350, %cusan_dynOff357, !dbg !194
  %cusan_tag364 = and i64 %cusan_tagPart363, 63, !dbg !194
  %cusan_alignMask365 = shl i64 8, %cusan_tag364, !dbg !194
  %cusan_alignMask366 = sub i64 %cusan_alignMask365, 1, !dbg !194
  %cusan_alignMask367 = xor i64 %cusan_alignMask366, -1, !dbg !194
  %cusan_alignedPtrInt368 = and i64 %cusan_rawPtrInt352, %cusan_alignMask367, !dbg !194
  %cusan_alignedPtr369 = inttoptr i64 %cusan_alignedPtrInt368 to ptr, !dbg !194
  %cusan_exactSize370 = load i64, ptr %cusan_alignedPtr369, align 8, !dbg !194
  %cusan_bound371 = add i64 %cusan_rawPtrInt352, 4, !dbg !194
  %cusan_sizeBound372 = add i64 %cusan_alignedPtrInt368, %cusan_exactSize370, !dbg !194
  %cusan_isInvalid373 = icmp ugt i64 %cusan_bound371, %cusan_sizeBound372, !dbg !194
  %cusan_accessOff374 = sub i64 %cusan_rawPtrInt352, %cusan_alignedPtrInt368, !dbg !194
  %cusan_isInvalidLeft375 = icmp slt i64 %cusan_accessOff374, 8, !dbg !194
  %cusan_isInvalid376 = or i1 %cusan_isInvalid373, %cusan_isInvalidLeft375, !dbg !194
  %cusan_isInvalidFinal377 = or i1 %cusan_isInvalid376, %cusan_isInvalidPtr351, !dbg !194
  %cusan_isInvalidOrEpoch378 = or i1 %cusan_isInvalidFinal377, %cusan_isEpochInvalidOrPtr362, !dbg !194
  br i1 %cusan_isInvalidOrEpoch378, label %cusan_warn379, label %mem.cont380, !dbg !194, !prof !19

mem.cont380:                                      ; preds = %cusan_warn379, %mem.cont349
  %64 = load i32, ptr %cusan_rawPtr353, align 4, !dbg !194, !tbaa !184, !cusan_instrumented !14
  %65 = mul nsw i32 %64, %1, !dbg !195
  %66 = add nsw i32 %65, %43, !dbg !196
  %67 = sext i32 %66 to i64, !dbg !197
  %68 = getelementptr inbounds float, ptr %14, i64 %67, !dbg !197
  %cusan_origPtrInt83 = ptrtoint ptr %14 to i64, !dbg !197
  %cusan_gepPtrInt84 = ptrtoint ptr %68 to i64, !dbg !197
  %cusan_isLocalShifted85 = lshr i64 %cusan_origPtrInt83, 48, !dbg !197
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !197
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !197
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !197
  %cusan_tagPart89 = lshr i64 %cusan_origPtrInt83, %cusan_dynOff88, !dbg !197
  %cusan_tag90 = and i64 %cusan_tagPart89, 63, !dbg !197
  %cusan_shiftBaseSize91 = add i64 %cusan_tag90, 3, !dbg !197
  %cusan_leastBits92 = xor i64 %cusan_origPtrInt83, %cusan_gepPtrInt84, !dbg !197
  %cusan_isInvalid93 = lshr i64 %cusan_leastBits92, %cusan_shiftBaseSize91, !dbg !197
  %cusan_isInvalidCmp94 = icmp ugt i64 %cusan_isInvalid93, 0, !dbg !197
  %cusan_isInvalidZExt95 = zext i1 %cusan_isInvalidCmp94 to i64, !dbg !197
  %cusan_isInvalidShifted96 = shl i64 %cusan_isInvalidZExt95, 63, !dbg !197
  %cusan_newGEPInt97 = or i64 %cusan_gepPtrInt84, %cusan_isInvalidShifted96, !dbg !197
  %cusan_newGEP98 = inttoptr i64 %cusan_newGEPInt97 to ptr, !dbg !197
  %cusan_ptrInt381 = ptrtoint ptr %cusan_newGEP98 to i64, !dbg !197
  %cusan_isInvalidPtr382 = icmp uge i64 %cusan_ptrInt381, -9223372036854775808, !dbg !197
  %cusan_rawPtrInt383 = and i64 %cusan_ptrInt381, -1152640029630136321, !dbg !197
  %cusan_rawPtr384 = inttoptr i64 %cusan_rawPtrInt383 to ptr, !dbg !197
  %cusan_isLocalShifted385 = lshr i64 %cusan_ptrInt381, 48, !dbg !197
  %cusan_isLocal386 = and i64 %cusan_isLocalShifted385, 1, !dbg !197
  %cusan_dynOff387 = mul i64 %cusan_isLocal386, 8, !dbg !197
  %cusan_dynOff388 = add i64 %cusan_dynOff387, 41, !dbg !197
  %cusan_ptrEpoch389 = lshr i64 %cusan_ptrInt381, 54, !dbg !197
  %cusan_ptrEpochCast390 = trunc i64 %cusan_ptrEpoch389 to i8, !dbg !197
  %cusan_isEpochInvalid391 = icmp ugt i8 %cusan_ptrEpochCast390, %cusan_epochRem, !dbg !197
  %cusan_isLocali1392 = trunc i64 %cusan_isLocal386 to i1, !dbg !197
  %cusan_isEpochInvalidOrPtr393 = and i1 %cusan_isEpochInvalid391, %cusan_isLocali1392, !dbg !197
  %cusan_tagPart394 = lshr i64 %cusan_ptrInt381, %cusan_dynOff388, !dbg !197
  %cusan_tag395 = and i64 %cusan_tagPart394, 63, !dbg !197
  %cusan_alignMask396 = shl i64 8, %cusan_tag395, !dbg !197
  %cusan_alignMask397 = sub i64 %cusan_alignMask396, 1, !dbg !197
  %cusan_alignMask398 = xor i64 %cusan_alignMask397, -1, !dbg !197
  %cusan_alignedPtrInt399 = and i64 %cusan_rawPtrInt383, %cusan_alignMask398, !dbg !197
  %cusan_alignedPtr400 = inttoptr i64 %cusan_alignedPtrInt399 to ptr, !dbg !197
  %cusan_exactSize401 = load i64, ptr %cusan_alignedPtr400, align 8, !dbg !197
  %cusan_bound402 = add i64 %cusan_rawPtrInt383, 4, !dbg !197
  %cusan_sizeBound403 = add i64 %cusan_alignedPtrInt399, %cusan_exactSize401, !dbg !197
  %cusan_isInvalid404 = icmp ugt i64 %cusan_bound402, %cusan_sizeBound403, !dbg !197
  %cusan_accessOff405 = sub i64 %cusan_rawPtrInt383, %cusan_alignedPtrInt399, !dbg !197
  %cusan_isInvalidLeft406 = icmp slt i64 %cusan_accessOff405, 8, !dbg !197
  %cusan_isInvalid407 = or i1 %cusan_isInvalid404, %cusan_isInvalidLeft406, !dbg !197
  %cusan_isInvalidFinal408 = or i1 %cusan_isInvalid407, %cusan_isInvalidPtr382, !dbg !197
  %cusan_isInvalidOrEpoch409 = or i1 %cusan_isInvalidFinal408, %cusan_isEpochInvalidOrPtr393, !dbg !197
  br i1 %cusan_isInvalidOrEpoch409, label %cusan_warn410, label %mem.cont411, !dbg !197, !prof !19

mem.cont411:                                      ; preds = %cusan_warn410, %mem.cont380
  %69 = load float, ptr %cusan_rawPtr384, align 4, !dbg !197, !tbaa !28, !cusan_instrumented !14
  %70 = fsub contract float %69, %45, !dbg !198
  %71 = getelementptr inbounds i32, ptr %6, i64 %62, !dbg !199
  %cusan_origPtrInt99 = ptrtoint ptr %6 to i64, !dbg !199
  %cusan_gepPtrInt100 = ptrtoint ptr %71 to i64, !dbg !199
  %cusan_isLocalShifted101 = lshr i64 %cusan_origPtrInt99, 48, !dbg !199
  %cusan_isLocal102 = and i64 %cusan_isLocalShifted101, 1, !dbg !199
  %cusan_dynOff103 = mul i64 %cusan_isLocal102, 8, !dbg !199
  %cusan_dynOff104 = add i64 %cusan_dynOff103, 41, !dbg !199
  %cusan_tagPart105 = lshr i64 %cusan_origPtrInt99, %cusan_dynOff104, !dbg !199
  %cusan_tag106 = and i64 %cusan_tagPart105, 63, !dbg !199
  %cusan_shiftBaseSize107 = add i64 %cusan_tag106, 3, !dbg !199
  %cusan_leastBits108 = xor i64 %cusan_origPtrInt99, %cusan_gepPtrInt100, !dbg !199
  %cusan_isInvalid109 = lshr i64 %cusan_leastBits108, %cusan_shiftBaseSize107, !dbg !199
  %cusan_isInvalidCmp110 = icmp ugt i64 %cusan_isInvalid109, 0, !dbg !199
  %cusan_isInvalidZExt111 = zext i1 %cusan_isInvalidCmp110 to i64, !dbg !199
  %cusan_isInvalidShifted112 = shl i64 %cusan_isInvalidZExt111, 63, !dbg !199
  %cusan_newGEPInt113 = or i64 %cusan_gepPtrInt100, %cusan_isInvalidShifted112, !dbg !199
  %cusan_newGEP114 = inttoptr i64 %cusan_newGEPInt113 to ptr, !dbg !199
  %cusan_ptrInt412 = ptrtoint ptr %cusan_newGEP114 to i64, !dbg !199
  %cusan_isInvalidPtr413 = icmp uge i64 %cusan_ptrInt412, -9223372036854775808, !dbg !199
  %cusan_rawPtrInt414 = and i64 %cusan_ptrInt412, -1152640029630136321, !dbg !199
  %cusan_rawPtr415 = inttoptr i64 %cusan_rawPtrInt414 to ptr, !dbg !199
  %cusan_isLocalShifted416 = lshr i64 %cusan_ptrInt412, 48, !dbg !199
  %cusan_isLocal417 = and i64 %cusan_isLocalShifted416, 1, !dbg !199
  %cusan_dynOff418 = mul i64 %cusan_isLocal417, 8, !dbg !199
  %cusan_dynOff419 = add i64 %cusan_dynOff418, 41, !dbg !199
  %cusan_ptrEpoch420 = lshr i64 %cusan_ptrInt412, 54, !dbg !199
  %cusan_ptrEpochCast421 = trunc i64 %cusan_ptrEpoch420 to i8, !dbg !199
  %cusan_isEpochInvalid422 = icmp ugt i8 %cusan_ptrEpochCast421, %cusan_epochRem, !dbg !199
  %cusan_isLocali1423 = trunc i64 %cusan_isLocal417 to i1, !dbg !199
  %cusan_isEpochInvalidOrPtr424 = and i1 %cusan_isEpochInvalid422, %cusan_isLocali1423, !dbg !199
  %cusan_tagPart425 = lshr i64 %cusan_ptrInt412, %cusan_dynOff419, !dbg !199
  %cusan_tag426 = and i64 %cusan_tagPart425, 63, !dbg !199
  %cusan_alignMask427 = shl i64 8, %cusan_tag426, !dbg !199
  %cusan_alignMask428 = sub i64 %cusan_alignMask427, 1, !dbg !199
  %cusan_alignMask429 = xor i64 %cusan_alignMask428, -1, !dbg !199
  %cusan_alignedPtrInt430 = and i64 %cusan_rawPtrInt414, %cusan_alignMask429, !dbg !199
  %cusan_alignedPtr431 = inttoptr i64 %cusan_alignedPtrInt430 to ptr, !dbg !199
  %cusan_exactSize432 = load i64, ptr %cusan_alignedPtr431, align 8, !dbg !199
  %cusan_bound433 = add i64 %cusan_rawPtrInt414, 4, !dbg !199
  %cusan_sizeBound434 = add i64 %cusan_alignedPtrInt430, %cusan_exactSize432, !dbg !199
  %cusan_isInvalid435 = icmp ugt i64 %cusan_bound433, %cusan_sizeBound434, !dbg !199
  %cusan_accessOff436 = sub i64 %cusan_rawPtrInt414, %cusan_alignedPtrInt430, !dbg !199
  %cusan_isInvalidLeft437 = icmp slt i64 %cusan_accessOff436, 8, !dbg !199
  %cusan_isInvalid438 = or i1 %cusan_isInvalid435, %cusan_isInvalidLeft437, !dbg !199
  %cusan_isInvalidFinal439 = or i1 %cusan_isInvalid438, %cusan_isInvalidPtr413, !dbg !199
  %cusan_isInvalidOrEpoch440 = or i1 %cusan_isInvalidFinal439, %cusan_isEpochInvalidOrPtr424, !dbg !199
  br i1 %cusan_isInvalidOrEpoch440, label %cusan_warn441, label %mem.cont442, !dbg !199, !prof !19

mem.cont442:                                      ; preds = %cusan_warn441, %mem.cont411
  %72 = load i32, ptr %cusan_rawPtr415, align 4, !dbg !199, !tbaa !184, !cusan_instrumented !14
  %73 = mul nsw i32 %72, %1, !dbg !200
  %74 = add nsw i32 %73, %43, !dbg !201
  %75 = sext i32 %74 to i64, !dbg !202
  %76 = getelementptr inbounds float, ptr %14, i64 %75, !dbg !202
  %cusan_origPtrInt115 = ptrtoint ptr %14 to i64, !dbg !202
  %cusan_gepPtrInt116 = ptrtoint ptr %76 to i64, !dbg !202
  %cusan_isLocalShifted117 = lshr i64 %cusan_origPtrInt115, 48, !dbg !202
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !202
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !202
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !202
  %cusan_tagPart121 = lshr i64 %cusan_origPtrInt115, %cusan_dynOff120, !dbg !202
  %cusan_tag122 = and i64 %cusan_tagPart121, 63, !dbg !202
  %cusan_shiftBaseSize123 = add i64 %cusan_tag122, 3, !dbg !202
  %cusan_leastBits124 = xor i64 %cusan_origPtrInt115, %cusan_gepPtrInt116, !dbg !202
  %cusan_isInvalid125 = lshr i64 %cusan_leastBits124, %cusan_shiftBaseSize123, !dbg !202
  %cusan_isInvalidCmp126 = icmp ugt i64 %cusan_isInvalid125, 0, !dbg !202
  %cusan_isInvalidZExt127 = zext i1 %cusan_isInvalidCmp126 to i64, !dbg !202
  %cusan_isInvalidShifted128 = shl i64 %cusan_isInvalidZExt127, 63, !dbg !202
  %cusan_newGEPInt129 = or i64 %cusan_gepPtrInt116, %cusan_isInvalidShifted128, !dbg !202
  %cusan_newGEP130 = inttoptr i64 %cusan_newGEPInt129 to ptr, !dbg !202
  %cusan_ptrInt443 = ptrtoint ptr %cusan_newGEP130 to i64, !dbg !202
  %cusan_isInvalidPtr444 = icmp uge i64 %cusan_ptrInt443, -9223372036854775808, !dbg !202
  %cusan_rawPtrInt445 = and i64 %cusan_ptrInt443, -1152640029630136321, !dbg !202
  %cusan_rawPtr446 = inttoptr i64 %cusan_rawPtrInt445 to ptr, !dbg !202
  %cusan_isLocalShifted447 = lshr i64 %cusan_ptrInt443, 48, !dbg !202
  %cusan_isLocal448 = and i64 %cusan_isLocalShifted447, 1, !dbg !202
  %cusan_dynOff449 = mul i64 %cusan_isLocal448, 8, !dbg !202
  %cusan_dynOff450 = add i64 %cusan_dynOff449, 41, !dbg !202
  %cusan_ptrEpoch451 = lshr i64 %cusan_ptrInt443, 54, !dbg !202
  %cusan_ptrEpochCast452 = trunc i64 %cusan_ptrEpoch451 to i8, !dbg !202
  %cusan_isEpochInvalid453 = icmp ugt i8 %cusan_ptrEpochCast452, %cusan_epochRem, !dbg !202
  %cusan_isLocali1454 = trunc i64 %cusan_isLocal448 to i1, !dbg !202
  %cusan_isEpochInvalidOrPtr455 = and i1 %cusan_isEpochInvalid453, %cusan_isLocali1454, !dbg !202
  %cusan_tagPart456 = lshr i64 %cusan_ptrInt443, %cusan_dynOff450, !dbg !202
  %cusan_tag457 = and i64 %cusan_tagPart456, 63, !dbg !202
  %cusan_alignMask458 = shl i64 8, %cusan_tag457, !dbg !202
  %cusan_alignMask459 = sub i64 %cusan_alignMask458, 1, !dbg !202
  %cusan_alignMask460 = xor i64 %cusan_alignMask459, -1, !dbg !202
  %cusan_alignedPtrInt461 = and i64 %cusan_rawPtrInt445, %cusan_alignMask460, !dbg !202
  %cusan_alignedPtr462 = inttoptr i64 %cusan_alignedPtrInt461 to ptr, !dbg !202
  %cusan_exactSize463 = load i64, ptr %cusan_alignedPtr462, align 8, !dbg !202
  %cusan_bound464 = add i64 %cusan_rawPtrInt445, 4, !dbg !202
  %cusan_sizeBound465 = add i64 %cusan_alignedPtrInt461, %cusan_exactSize463, !dbg !202
  %cusan_isInvalid466 = icmp ugt i64 %cusan_bound464, %cusan_sizeBound465, !dbg !202
  %cusan_accessOff467 = sub i64 %cusan_rawPtrInt445, %cusan_alignedPtrInt461, !dbg !202
  %cusan_isInvalidLeft468 = icmp slt i64 %cusan_accessOff467, 8, !dbg !202
  %cusan_isInvalid469 = or i1 %cusan_isInvalid466, %cusan_isInvalidLeft468, !dbg !202
  %cusan_isInvalidFinal470 = or i1 %cusan_isInvalid469, %cusan_isInvalidPtr444, !dbg !202
  %cusan_isInvalidOrEpoch471 = or i1 %cusan_isInvalidFinal470, %cusan_isEpochInvalidOrPtr455, !dbg !202
  br i1 %cusan_isInvalidOrEpoch471, label %cusan_warn472, label %mem.cont473, !dbg !202, !prof !19

mem.cont473:                                      ; preds = %cusan_warn472, %mem.cont442
  %77 = load float, ptr %cusan_rawPtr446, align 4, !dbg !202, !tbaa !28, !cusan_instrumented !14
  %78 = fsub contract float %77, %45, !dbg !203
  %79 = fmul contract float %54, %54, !dbg !204
  %80 = fmul contract float %61, %61, !dbg !205
  %81 = fadd contract float %79, %80, !dbg !206
  %82 = fmul contract float %70, %70, !dbg !207
  %83 = fadd contract float %81, %82, !dbg !208
  %84 = fmul contract float %78, %78, !dbg !209
  %85 = fadd contract float %83, %84, !dbg !210
  %86 = fmul contract float %45, %45, !dbg !211
  %87 = fdiv contract float %85, %86, !dbg !212
  %88 = fadd contract float %54, %61, !dbg !213
  %89 = fadd contract float %88, %70, !dbg !214
  %90 = fadd contract float %89, %78, !dbg !215
  %91 = fdiv contract float %90, %45, !dbg !216
  %92 = fpext contract float %87 to double, !dbg !217
  %93 = fmul contract double %92, 5.000000e-01, !dbg !218
  %94 = fmul contract float %91, %91, !dbg !219
  %95 = fpext contract float %94 to double, !dbg !220
  %96 = fmul contract double %95, 6.250000e-02, !dbg !221
  %97 = fsub contract double %93, %96, !dbg !222
  %98 = fptrunc contract double %97 to float, !dbg !223
  %99 = fpext contract float %91 to double, !dbg !224
  %100 = fmul contract double %99, 2.500000e-01, !dbg !225
  %101 = fadd contract double %100, 1.000000e+00, !dbg !226
  %102 = fptrunc contract double %101 to float, !dbg !227
  %103 = fmul contract float %102, %102, !dbg !228
  %104 = fdiv contract float %98, %103, !dbg !229
  %105 = fsub contract float %104, %12, !dbg !230
  %106 = fadd contract float %12, 1.000000e+00, !dbg !231
  %107 = fmul contract float %12, %106, !dbg !232
  %108 = fdiv contract float %105, %107, !dbg !233
  %109 = fpext contract float %108 to double, !dbg !234
  %110 = fadd contract double %109, 1.000000e+00, !dbg !235
  %111 = fdiv contract double 1.000000e+00, %110, !dbg !236
  %112 = fptrunc contract double %111 to float, !dbg !237
  %113 = fcmp contract olt float %112, 0.000000e+00, !dbg !238
  br i1 %113, label %117, label %114, !dbg !238

114:                                              ; preds = %mem.cont473
  %115 = fcmp contract ogt float %112, 1.000000e+00, !dbg !239
  br i1 %115, label %116, label %117, !dbg !239

116:                                              ; preds = %114
  br label %117, !dbg !240

117:                                              ; preds = %116, %114, %mem.cont473
  %118 = phi float [ 1.000000e+00, %116 ], [ %112, %114 ], [ 0.000000e+00, %mem.cont473 ], !dbg !181
  %119 = getelementptr inbounds nuw float, ptr %8, i64 %32, !dbg !241
  %cusan_origPtrInt131 = ptrtoint ptr %8 to i64, !dbg !242
  %cusan_gepPtrInt132 = ptrtoint ptr %119 to i64, !dbg !242
  %cusan_isLocalShifted133 = lshr i64 %cusan_origPtrInt131, 48, !dbg !242
  %cusan_isLocal134 = and i64 %cusan_isLocalShifted133, 1, !dbg !242
  %cusan_dynOff135 = mul i64 %cusan_isLocal134, 8, !dbg !242
  %cusan_dynOff136 = add i64 %cusan_dynOff135, 41, !dbg !242
  %cusan_tagPart137 = lshr i64 %cusan_origPtrInt131, %cusan_dynOff136, !dbg !242
  %cusan_tag138 = and i64 %cusan_tagPart137, 63, !dbg !242
  %cusan_shiftBaseSize139 = add i64 %cusan_tag138, 3, !dbg !242
  %cusan_leastBits140 = xor i64 %cusan_origPtrInt131, %cusan_gepPtrInt132, !dbg !242
  %cusan_isInvalid141 = lshr i64 %cusan_leastBits140, %cusan_shiftBaseSize139, !dbg !242
  %cusan_isInvalidCmp142 = icmp ugt i64 %cusan_isInvalid141, 0, !dbg !242
  %cusan_isInvalidZExt143 = zext i1 %cusan_isInvalidCmp142 to i64, !dbg !242
  %cusan_isInvalidShifted144 = shl i64 %cusan_isInvalidZExt143, 63, !dbg !242
  %cusan_newGEPInt145 = or i64 %cusan_gepPtrInt132, %cusan_isInvalidShifted144, !dbg !242
  %cusan_newGEP146 = inttoptr i64 %cusan_newGEPInt145 to ptr, !dbg !242
  %cusan_ptrInt474 = ptrtoint ptr %cusan_newGEP146 to i64, !dbg !242
  %cusan_isInvalidPtr475 = icmp uge i64 %cusan_ptrInt474, -9223372036854775808, !dbg !242
  %cusan_rawPtrInt476 = and i64 %cusan_ptrInt474, -1152640029630136321, !dbg !242
  %cusan_rawPtr477 = inttoptr i64 %cusan_rawPtrInt476 to ptr, !dbg !242
  %cusan_isLocalShifted478 = lshr i64 %cusan_ptrInt474, 48, !dbg !242
  %cusan_isLocal479 = and i64 %cusan_isLocalShifted478, 1, !dbg !242
  %cusan_dynOff480 = mul i64 %cusan_isLocal479, 8, !dbg !242
  %cusan_dynOff481 = add i64 %cusan_dynOff480, 41, !dbg !242
  %cusan_ptrEpoch482 = lshr i64 %cusan_ptrInt474, 54, !dbg !242
  %cusan_ptrEpochCast483 = trunc i64 %cusan_ptrEpoch482 to i8, !dbg !242
  %cusan_isEpochInvalid484 = icmp ugt i8 %cusan_ptrEpochCast483, %cusan_epochRem, !dbg !242
  %cusan_isLocali1485 = trunc i64 %cusan_isLocal479 to i1, !dbg !242
  %cusan_isEpochInvalidOrPtr486 = and i1 %cusan_isEpochInvalid484, %cusan_isLocali1485, !dbg !242
  %cusan_tagPart487 = lshr i64 %cusan_ptrInt474, %cusan_dynOff481, !dbg !242
  %cusan_tag488 = and i64 %cusan_tagPart487, 63, !dbg !242
  %cusan_alignMask489 = shl i64 8, %cusan_tag488, !dbg !242
  %cusan_alignMask490 = sub i64 %cusan_alignMask489, 1, !dbg !242
  %cusan_alignMask491 = xor i64 %cusan_alignMask490, -1, !dbg !242
  %cusan_alignedPtrInt492 = and i64 %cusan_rawPtrInt476, %cusan_alignMask491, !dbg !242
  %cusan_alignedPtr493 = inttoptr i64 %cusan_alignedPtrInt492 to ptr, !dbg !242
  %cusan_exactSize494 = load i64, ptr %cusan_alignedPtr493, align 8, !dbg !242
  %cusan_bound495 = add i64 %cusan_rawPtrInt476, 4, !dbg !242
  %cusan_sizeBound496 = add i64 %cusan_alignedPtrInt492, %cusan_exactSize494, !dbg !242
  %cusan_isInvalid497 = icmp ugt i64 %cusan_bound495, %cusan_sizeBound496, !dbg !242
  %cusan_accessOff498 = sub i64 %cusan_rawPtrInt476, %cusan_alignedPtrInt492, !dbg !242
  %cusan_isInvalidLeft499 = icmp slt i64 %cusan_accessOff498, 8, !dbg !242
  %cusan_isInvalid500 = or i1 %cusan_isInvalid497, %cusan_isInvalidLeft499, !dbg !242
  %cusan_isInvalidFinal501 = or i1 %cusan_isInvalid500, %cusan_isInvalidPtr475, !dbg !242
  %cusan_isInvalidOrEpoch502 = or i1 %cusan_isInvalidFinal501, %cusan_isEpochInvalidOrPtr486, !dbg !242
  br i1 %cusan_isInvalidOrEpoch502, label %cusan_warn503, label %mem.cont504, !dbg !242, !prof !19

mem.cont504:                                      ; preds = %cusan_warn503, %117
  store float %54, ptr %cusan_rawPtr477, align 4, !dbg !242, !tbaa !28, !cusan_instrumented !14
  %120 = getelementptr inbounds nuw float, ptr %9, i64 %32, !dbg !243
  %cusan_origPtrInt147 = ptrtoint ptr %9 to i64, !dbg !244
  %cusan_gepPtrInt148 = ptrtoint ptr %120 to i64, !dbg !244
  %cusan_isLocalShifted149 = lshr i64 %cusan_origPtrInt147, 48, !dbg !244
  %cusan_isLocal150 = and i64 %cusan_isLocalShifted149, 1, !dbg !244
  %cusan_dynOff151 = mul i64 %cusan_isLocal150, 8, !dbg !244
  %cusan_dynOff152 = add i64 %cusan_dynOff151, 41, !dbg !244
  %cusan_tagPart153 = lshr i64 %cusan_origPtrInt147, %cusan_dynOff152, !dbg !244
  %cusan_tag154 = and i64 %cusan_tagPart153, 63, !dbg !244
  %cusan_shiftBaseSize155 = add i64 %cusan_tag154, 3, !dbg !244
  %cusan_leastBits156 = xor i64 %cusan_origPtrInt147, %cusan_gepPtrInt148, !dbg !244
  %cusan_isInvalid157 = lshr i64 %cusan_leastBits156, %cusan_shiftBaseSize155, !dbg !244
  %cusan_isInvalidCmp158 = icmp ugt i64 %cusan_isInvalid157, 0, !dbg !244
  %cusan_isInvalidZExt159 = zext i1 %cusan_isInvalidCmp158 to i64, !dbg !244
  %cusan_isInvalidShifted160 = shl i64 %cusan_isInvalidZExt159, 63, !dbg !244
  %cusan_newGEPInt161 = or i64 %cusan_gepPtrInt148, %cusan_isInvalidShifted160, !dbg !244
  %cusan_newGEP162 = inttoptr i64 %cusan_newGEPInt161 to ptr, !dbg !244
  %cusan_ptrInt505 = ptrtoint ptr %cusan_newGEP162 to i64, !dbg !244
  %cusan_isInvalidPtr506 = icmp uge i64 %cusan_ptrInt505, -9223372036854775808, !dbg !244
  %cusan_rawPtrInt507 = and i64 %cusan_ptrInt505, -1152640029630136321, !dbg !244
  %cusan_rawPtr508 = inttoptr i64 %cusan_rawPtrInt507 to ptr, !dbg !244
  %cusan_isLocalShifted509 = lshr i64 %cusan_ptrInt505, 48, !dbg !244
  %cusan_isLocal510 = and i64 %cusan_isLocalShifted509, 1, !dbg !244
  %cusan_dynOff511 = mul i64 %cusan_isLocal510, 8, !dbg !244
  %cusan_dynOff512 = add i64 %cusan_dynOff511, 41, !dbg !244
  %cusan_ptrEpoch513 = lshr i64 %cusan_ptrInt505, 54, !dbg !244
  %cusan_ptrEpochCast514 = trunc i64 %cusan_ptrEpoch513 to i8, !dbg !244
  %cusan_isEpochInvalid515 = icmp ugt i8 %cusan_ptrEpochCast514, %cusan_epochRem, !dbg !244
  %cusan_isLocali1516 = trunc i64 %cusan_isLocal510 to i1, !dbg !244
  %cusan_isEpochInvalidOrPtr517 = and i1 %cusan_isEpochInvalid515, %cusan_isLocali1516, !dbg !244
  %cusan_tagPart518 = lshr i64 %cusan_ptrInt505, %cusan_dynOff512, !dbg !244
  %cusan_tag519 = and i64 %cusan_tagPart518, 63, !dbg !244
  %cusan_alignMask520 = shl i64 8, %cusan_tag519, !dbg !244
  %cusan_alignMask521 = sub i64 %cusan_alignMask520, 1, !dbg !244
  %cusan_alignMask522 = xor i64 %cusan_alignMask521, -1, !dbg !244
  %cusan_alignedPtrInt523 = and i64 %cusan_rawPtrInt507, %cusan_alignMask522, !dbg !244
  %cusan_alignedPtr524 = inttoptr i64 %cusan_alignedPtrInt523 to ptr, !dbg !244
  %cusan_exactSize525 = load i64, ptr %cusan_alignedPtr524, align 8, !dbg !244
  %cusan_bound526 = add i64 %cusan_rawPtrInt507, 4, !dbg !244
  %cusan_sizeBound527 = add i64 %cusan_alignedPtrInt523, %cusan_exactSize525, !dbg !244
  %cusan_isInvalid528 = icmp ugt i64 %cusan_bound526, %cusan_sizeBound527, !dbg !244
  %cusan_accessOff529 = sub i64 %cusan_rawPtrInt507, %cusan_alignedPtrInt523, !dbg !244
  %cusan_isInvalidLeft530 = icmp slt i64 %cusan_accessOff529, 8, !dbg !244
  %cusan_isInvalid531 = or i1 %cusan_isInvalid528, %cusan_isInvalidLeft530, !dbg !244
  %cusan_isInvalidFinal532 = or i1 %cusan_isInvalid531, %cusan_isInvalidPtr506, !dbg !244
  %cusan_isInvalidOrEpoch533 = or i1 %cusan_isInvalidFinal532, %cusan_isEpochInvalidOrPtr517, !dbg !244
  br i1 %cusan_isInvalidOrEpoch533, label %cusan_warn534, label %mem.cont535, !dbg !244, !prof !19

mem.cont535:                                      ; preds = %cusan_warn534, %mem.cont504
  store float %61, ptr %cusan_rawPtr508, align 4, !dbg !244, !tbaa !28, !cusan_instrumented !14
  %121 = getelementptr inbounds nuw float, ptr %11, i64 %32, !dbg !245
  %cusan_origPtrInt163 = ptrtoint ptr %11 to i64, !dbg !246
  %cusan_gepPtrInt164 = ptrtoint ptr %121 to i64, !dbg !246
  %cusan_isLocalShifted165 = lshr i64 %cusan_origPtrInt163, 48, !dbg !246
  %cusan_isLocal166 = and i64 %cusan_isLocalShifted165, 1, !dbg !246
  %cusan_dynOff167 = mul i64 %cusan_isLocal166, 8, !dbg !246
  %cusan_dynOff168 = add i64 %cusan_dynOff167, 41, !dbg !246
  %cusan_tagPart169 = lshr i64 %cusan_origPtrInt163, %cusan_dynOff168, !dbg !246
  %cusan_tag170 = and i64 %cusan_tagPart169, 63, !dbg !246
  %cusan_shiftBaseSize171 = add i64 %cusan_tag170, 3, !dbg !246
  %cusan_leastBits172 = xor i64 %cusan_origPtrInt163, %cusan_gepPtrInt164, !dbg !246
  %cusan_isInvalid173 = lshr i64 %cusan_leastBits172, %cusan_shiftBaseSize171, !dbg !246
  %cusan_isInvalidCmp174 = icmp ugt i64 %cusan_isInvalid173, 0, !dbg !246
  %cusan_isInvalidZExt175 = zext i1 %cusan_isInvalidCmp174 to i64, !dbg !246
  %cusan_isInvalidShifted176 = shl i64 %cusan_isInvalidZExt175, 63, !dbg !246
  %cusan_newGEPInt177 = or i64 %cusan_gepPtrInt164, %cusan_isInvalidShifted176, !dbg !246
  %cusan_newGEP178 = inttoptr i64 %cusan_newGEPInt177 to ptr, !dbg !246
  %cusan_ptrInt536 = ptrtoint ptr %cusan_newGEP178 to i64, !dbg !246
  %cusan_isInvalidPtr537 = icmp uge i64 %cusan_ptrInt536, -9223372036854775808, !dbg !246
  %cusan_rawPtrInt538 = and i64 %cusan_ptrInt536, -1152640029630136321, !dbg !246
  %cusan_rawPtr539 = inttoptr i64 %cusan_rawPtrInt538 to ptr, !dbg !246
  %cusan_isLocalShifted540 = lshr i64 %cusan_ptrInt536, 48, !dbg !246
  %cusan_isLocal541 = and i64 %cusan_isLocalShifted540, 1, !dbg !246
  %cusan_dynOff542 = mul i64 %cusan_isLocal541, 8, !dbg !246
  %cusan_dynOff543 = add i64 %cusan_dynOff542, 41, !dbg !246
  %cusan_ptrEpoch544 = lshr i64 %cusan_ptrInt536, 54, !dbg !246
  %cusan_ptrEpochCast545 = trunc i64 %cusan_ptrEpoch544 to i8, !dbg !246
  %cusan_isEpochInvalid546 = icmp ugt i8 %cusan_ptrEpochCast545, %cusan_epochRem, !dbg !246
  %cusan_isLocali1547 = trunc i64 %cusan_isLocal541 to i1, !dbg !246
  %cusan_isEpochInvalidOrPtr548 = and i1 %cusan_isEpochInvalid546, %cusan_isLocali1547, !dbg !246
  %cusan_tagPart549 = lshr i64 %cusan_ptrInt536, %cusan_dynOff543, !dbg !246
  %cusan_tag550 = and i64 %cusan_tagPart549, 63, !dbg !246
  %cusan_alignMask551 = shl i64 8, %cusan_tag550, !dbg !246
  %cusan_alignMask552 = sub i64 %cusan_alignMask551, 1, !dbg !246
  %cusan_alignMask553 = xor i64 %cusan_alignMask552, -1, !dbg !246
  %cusan_alignedPtrInt554 = and i64 %cusan_rawPtrInt538, %cusan_alignMask553, !dbg !246
  %cusan_alignedPtr555 = inttoptr i64 %cusan_alignedPtrInt554 to ptr, !dbg !246
  %cusan_exactSize556 = load i64, ptr %cusan_alignedPtr555, align 8, !dbg !246
  %cusan_bound557 = add i64 %cusan_rawPtrInt538, 4, !dbg !246
  %cusan_sizeBound558 = add i64 %cusan_alignedPtrInt554, %cusan_exactSize556, !dbg !246
  %cusan_isInvalid559 = icmp ugt i64 %cusan_bound557, %cusan_sizeBound558, !dbg !246
  %cusan_accessOff560 = sub i64 %cusan_rawPtrInt538, %cusan_alignedPtrInt554, !dbg !246
  %cusan_isInvalidLeft561 = icmp slt i64 %cusan_accessOff560, 8, !dbg !246
  %cusan_isInvalid562 = or i1 %cusan_isInvalid559, %cusan_isInvalidLeft561, !dbg !246
  %cusan_isInvalidFinal563 = or i1 %cusan_isInvalid562, %cusan_isInvalidPtr537, !dbg !246
  %cusan_isInvalidOrEpoch564 = or i1 %cusan_isInvalidFinal563, %cusan_isEpochInvalidOrPtr548, !dbg !246
  br i1 %cusan_isInvalidOrEpoch564, label %cusan_warn565, label %mem.cont566, !dbg !246, !prof !19

mem.cont566:                                      ; preds = %cusan_warn565, %mem.cont535
  store float %70, ptr %cusan_rawPtr539, align 4, !dbg !246, !tbaa !28, !cusan_instrumented !14
  %122 = getelementptr inbounds nuw float, ptr %10, i64 %32, !dbg !247
  %cusan_origPtrInt179 = ptrtoint ptr %10 to i64, !dbg !248
  %cusan_gepPtrInt180 = ptrtoint ptr %122 to i64, !dbg !248
  %cusan_isLocalShifted181 = lshr i64 %cusan_origPtrInt179, 48, !dbg !248
  %cusan_isLocal182 = and i64 %cusan_isLocalShifted181, 1, !dbg !248
  %cusan_dynOff183 = mul i64 %cusan_isLocal182, 8, !dbg !248
  %cusan_dynOff184 = add i64 %cusan_dynOff183, 41, !dbg !248
  %cusan_tagPart185 = lshr i64 %cusan_origPtrInt179, %cusan_dynOff184, !dbg !248
  %cusan_tag186 = and i64 %cusan_tagPart185, 63, !dbg !248
  %cusan_shiftBaseSize187 = add i64 %cusan_tag186, 3, !dbg !248
  %cusan_leastBits188 = xor i64 %cusan_origPtrInt179, %cusan_gepPtrInt180, !dbg !248
  %cusan_isInvalid189 = lshr i64 %cusan_leastBits188, %cusan_shiftBaseSize187, !dbg !248
  %cusan_isInvalidCmp190 = icmp ugt i64 %cusan_isInvalid189, 0, !dbg !248
  %cusan_isInvalidZExt191 = zext i1 %cusan_isInvalidCmp190 to i64, !dbg !248
  %cusan_isInvalidShifted192 = shl i64 %cusan_isInvalidZExt191, 63, !dbg !248
  %cusan_newGEPInt193 = or i64 %cusan_gepPtrInt180, %cusan_isInvalidShifted192, !dbg !248
  %cusan_newGEP194 = inttoptr i64 %cusan_newGEPInt193 to ptr, !dbg !248
  %cusan_ptrInt567 = ptrtoint ptr %cusan_newGEP194 to i64, !dbg !248
  %cusan_isInvalidPtr568 = icmp uge i64 %cusan_ptrInt567, -9223372036854775808, !dbg !248
  %cusan_rawPtrInt569 = and i64 %cusan_ptrInt567, -1152640029630136321, !dbg !248
  %cusan_rawPtr570 = inttoptr i64 %cusan_rawPtrInt569 to ptr, !dbg !248
  %cusan_isLocalShifted571 = lshr i64 %cusan_ptrInt567, 48, !dbg !248
  %cusan_isLocal572 = and i64 %cusan_isLocalShifted571, 1, !dbg !248
  %cusan_dynOff573 = mul i64 %cusan_isLocal572, 8, !dbg !248
  %cusan_dynOff574 = add i64 %cusan_dynOff573, 41, !dbg !248
  %cusan_ptrEpoch575 = lshr i64 %cusan_ptrInt567, 54, !dbg !248
  %cusan_ptrEpochCast576 = trunc i64 %cusan_ptrEpoch575 to i8, !dbg !248
  %cusan_isEpochInvalid577 = icmp ugt i8 %cusan_ptrEpochCast576, %cusan_epochRem, !dbg !248
  %cusan_isLocali1578 = trunc i64 %cusan_isLocal572 to i1, !dbg !248
  %cusan_isEpochInvalidOrPtr579 = and i1 %cusan_isEpochInvalid577, %cusan_isLocali1578, !dbg !248
  %cusan_tagPart580 = lshr i64 %cusan_ptrInt567, %cusan_dynOff574, !dbg !248
  %cusan_tag581 = and i64 %cusan_tagPart580, 63, !dbg !248
  %cusan_alignMask582 = shl i64 8, %cusan_tag581, !dbg !248
  %cusan_alignMask583 = sub i64 %cusan_alignMask582, 1, !dbg !248
  %cusan_alignMask584 = xor i64 %cusan_alignMask583, -1, !dbg !248
  %cusan_alignedPtrInt585 = and i64 %cusan_rawPtrInt569, %cusan_alignMask584, !dbg !248
  %cusan_alignedPtr586 = inttoptr i64 %cusan_alignedPtrInt585 to ptr, !dbg !248
  %cusan_exactSize587 = load i64, ptr %cusan_alignedPtr586, align 8, !dbg !248
  %cusan_bound588 = add i64 %cusan_rawPtrInt569, 4, !dbg !248
  %cusan_sizeBound589 = add i64 %cusan_alignedPtrInt585, %cusan_exactSize587, !dbg !248
  %cusan_isInvalid590 = icmp ugt i64 %cusan_bound588, %cusan_sizeBound589, !dbg !248
  %cusan_accessOff591 = sub i64 %cusan_rawPtrInt569, %cusan_alignedPtrInt585, !dbg !248
  %cusan_isInvalidLeft592 = icmp slt i64 %cusan_accessOff591, 8, !dbg !248
  %cusan_isInvalid593 = or i1 %cusan_isInvalid590, %cusan_isInvalidLeft592, !dbg !248
  %cusan_isInvalidFinal594 = or i1 %cusan_isInvalid593, %cusan_isInvalidPtr568, !dbg !248
  %cusan_isInvalidOrEpoch595 = or i1 %cusan_isInvalidFinal594, %cusan_isEpochInvalidOrPtr579, !dbg !248
  br i1 %cusan_isInvalidOrEpoch595, label %cusan_warn596, label %mem.cont597, !dbg !248, !prof !19

mem.cont597:                                      ; preds = %cusan_warn596, %mem.cont566
  store float %78, ptr %cusan_rawPtr570, align 4, !dbg !248, !tbaa !28, !cusan_instrumented !14
  %123 = getelementptr inbounds nuw float, ptr %13, i64 %32, !dbg !249
  %cusan_origPtrInt195 = ptrtoint ptr %13 to i64, !dbg !250
  %cusan_gepPtrInt196 = ptrtoint ptr %123 to i64, !dbg !250
  %cusan_isLocalShifted197 = lshr i64 %cusan_origPtrInt195, 48, !dbg !250
  %cusan_isLocal198 = and i64 %cusan_isLocalShifted197, 1, !dbg !250
  %cusan_dynOff199 = mul i64 %cusan_isLocal198, 8, !dbg !250
  %cusan_dynOff200 = add i64 %cusan_dynOff199, 41, !dbg !250
  %cusan_tagPart201 = lshr i64 %cusan_origPtrInt195, %cusan_dynOff200, !dbg !250
  %cusan_tag202 = and i64 %cusan_tagPart201, 63, !dbg !250
  %cusan_shiftBaseSize203 = add i64 %cusan_tag202, 3, !dbg !250
  %cusan_leastBits204 = xor i64 %cusan_origPtrInt195, %cusan_gepPtrInt196, !dbg !250
  %cusan_isInvalid205 = lshr i64 %cusan_leastBits204, %cusan_shiftBaseSize203, !dbg !250
  %cusan_isInvalidCmp206 = icmp ugt i64 %cusan_isInvalid205, 0, !dbg !250
  %cusan_isInvalidZExt207 = zext i1 %cusan_isInvalidCmp206 to i64, !dbg !250
  %cusan_isInvalidShifted208 = shl i64 %cusan_isInvalidZExt207, 63, !dbg !250
  %cusan_newGEPInt209 = or i64 %cusan_gepPtrInt196, %cusan_isInvalidShifted208, !dbg !250
  %cusan_newGEP210 = inttoptr i64 %cusan_newGEPInt209 to ptr, !dbg !250
  %cusan_ptrInt598 = ptrtoint ptr %cusan_newGEP210 to i64, !dbg !250
  %cusan_isInvalidPtr599 = icmp uge i64 %cusan_ptrInt598, -9223372036854775808, !dbg !250
  %cusan_rawPtrInt600 = and i64 %cusan_ptrInt598, -1152640029630136321, !dbg !250
  %cusan_rawPtr601 = inttoptr i64 %cusan_rawPtrInt600 to ptr, !dbg !250
  %cusan_isLocalShifted602 = lshr i64 %cusan_ptrInt598, 48, !dbg !250
  %cusan_isLocal603 = and i64 %cusan_isLocalShifted602, 1, !dbg !250
  %cusan_dynOff604 = mul i64 %cusan_isLocal603, 8, !dbg !250
  %cusan_dynOff605 = add i64 %cusan_dynOff604, 41, !dbg !250
  %cusan_ptrEpoch606 = lshr i64 %cusan_ptrInt598, 54, !dbg !250
  %cusan_ptrEpochCast607 = trunc i64 %cusan_ptrEpoch606 to i8, !dbg !250
  %cusan_isEpochInvalid608 = icmp ugt i8 %cusan_ptrEpochCast607, %cusan_epochRem, !dbg !250
  %cusan_isLocali1609 = trunc i64 %cusan_isLocal603 to i1, !dbg !250
  %cusan_isEpochInvalidOrPtr610 = and i1 %cusan_isEpochInvalid608, %cusan_isLocali1609, !dbg !250
  %cusan_tagPart611 = lshr i64 %cusan_ptrInt598, %cusan_dynOff605, !dbg !250
  %cusan_tag612 = and i64 %cusan_tagPart611, 63, !dbg !250
  %cusan_alignMask613 = shl i64 8, %cusan_tag612, !dbg !250
  %cusan_alignMask614 = sub i64 %cusan_alignMask613, 1, !dbg !250
  %cusan_alignMask615 = xor i64 %cusan_alignMask614, -1, !dbg !250
  %cusan_alignedPtrInt616 = and i64 %cusan_rawPtrInt600, %cusan_alignMask615, !dbg !250
  %cusan_alignedPtr617 = inttoptr i64 %cusan_alignedPtrInt616 to ptr, !dbg !250
  %cusan_exactSize618 = load i64, ptr %cusan_alignedPtr617, align 8, !dbg !250
  %cusan_bound619 = add i64 %cusan_rawPtrInt600, 4, !dbg !250
  %cusan_sizeBound620 = add i64 %cusan_alignedPtrInt616, %cusan_exactSize618, !dbg !250
  %cusan_isInvalid621 = icmp ugt i64 %cusan_bound619, %cusan_sizeBound620, !dbg !250
  %cusan_accessOff622 = sub i64 %cusan_rawPtrInt600, %cusan_alignedPtrInt616, !dbg !250
  %cusan_isInvalidLeft623 = icmp slt i64 %cusan_accessOff622, 8, !dbg !250
  %cusan_isInvalid624 = or i1 %cusan_isInvalid621, %cusan_isInvalidLeft623, !dbg !250
  %cusan_isInvalidFinal625 = or i1 %cusan_isInvalid624, %cusan_isInvalidPtr599, !dbg !250
  %cusan_isInvalidOrEpoch626 = or i1 %cusan_isInvalidFinal625, %cusan_isEpochInvalidOrPtr610, !dbg !250
  br i1 %cusan_isInvalidOrEpoch626, label %cusan_warn627, label %mem.cont628, !dbg !250, !prof !19

mem.cont628:                                      ; preds = %cusan_warn627, %mem.cont597
  store float %118, ptr %cusan_rawPtr601, align 4, !dbg !250, !tbaa !28, !cusan_instrumented !14
  br label %124, !dbg !251

124:                                              ; preds = %mem.cont628, %mem.cont
  ret void, !dbg !252

cusan_warn:                                       ; preds = %15
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !169, !cusan_instrumented !14
  br label %mem.cont, !dbg !169

cusan_warn224:                                    ; preds = %34
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont225, !dbg !182

cusan_warn255:                                    ; preds = %mem.cont225
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !183, !cusan_instrumented !14
  br label %mem.cont256, !dbg !183

cusan_warn286:                                    ; preds = %mem.cont256
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !188, !cusan_instrumented !14
  br label %mem.cont287, !dbg !188

cusan_warn317:                                    ; preds = %mem.cont287
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !190, !cusan_instrumented !14
  br label %mem.cont318, !dbg !190

cusan_warn348:                                    ; preds = %mem.cont318
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !192, !cusan_instrumented !14
  br label %mem.cont349, !dbg !192

cusan_warn379:                                    ; preds = %mem.cont349
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !194, !cusan_instrumented !14
  br label %mem.cont380, !dbg !194

cusan_warn410:                                    ; preds = %mem.cont380
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !197, !cusan_instrumented !14
  br label %mem.cont411, !dbg !197

cusan_warn441:                                    ; preds = %mem.cont411
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !199, !cusan_instrumented !14
  br label %mem.cont442, !dbg !199

cusan_warn472:                                    ; preds = %mem.cont442
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !202, !cusan_instrumented !14
  br label %mem.cont473, !dbg !202

cusan_warn503:                                    ; preds = %117
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !242, !cusan_instrumented !14
  br label %mem.cont504, !dbg !242

cusan_warn534:                                    ; preds = %mem.cont504
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !244, !cusan_instrumented !14
  br label %mem.cont535, !dbg !244

cusan_warn565:                                    ; preds = %mem.cont535
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !246, !cusan_instrumented !14
  br label %mem.cont566, !dbg !246

cusan_warn596:                                    ; preds = %mem.cont566
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !248, !cusan_instrumented !14
  br label %mem.cont597, !dbg !248

cusan_warn627:                                    ; preds = %mem.cont597
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !250, !cusan_instrumented !14
  br label %mem.cont628, !dbg !250
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z5srad2fiilPiS_S_S_PfS0_S0_S0_S0_S0_(float noundef %0, i32 noundef %1, i32 noundef %2, i64 noundef %3, ptr noundef readnone captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readnone captures(none) %7, ptr noundef readonly captures(none) %8, ptr noundef readonly captures(none) %9, ptr noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, ptr noundef readonly captures(none) %12, ptr noundef captures(none) %13) local_unnamed_addr #0 !dbg !253 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !255
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !255
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !255
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !255
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !255
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !255
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !255
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !255
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !255
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !255
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !255
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !255
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !255
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !255
  %15 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !255
  %16 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !255
  %17 = add i32 %16, %15, !dbg !255
  %18 = add i32 %cusan_tid_x, %17, !dbg !255
  %19 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !255
  %20 = mul i32 %cusan_blk_z, %19, !dbg !255
  %21 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !255
  %22 = add i32 %21, %20, !dbg !255
  %23 = add i32 %cusan_blk_x, %22, !dbg !255
  %24 = mul i32 %23, %blockSize, !dbg !255
  %25 = add i32 %18, %24, !dbg !255
  %cusan_epochIdx = urem i32 %25, 524288, !dbg !255
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !255
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !255
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !255
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !255
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !255
  %26 = add i64 %cusan_lowerV, 1, !dbg !255
  %cusan_isInvalidRight = icmp ugt i64 %26, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !255
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !255
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !255
  %cusan_isInvalid146 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !255
  br i1 %cusan_isInvalid146, label %cusan_warn, label %mem.cont, !dbg !255, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %14
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !255
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !255
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !255
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !255
  %28 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !257
  %29 = shl nsw i32 %27, 9, !dbg !259
  %30 = add nuw nsw i32 %29, %28, !dbg !260
  %31 = zext nneg i32 %30 to i64, !dbg !261
  %32 = icmp sgt i64 %3, %31, !dbg !262
  br i1 %32, label %33, label %85, !dbg !262

33:                                               ; preds = %mem.cont
  %34 = add nuw nsw i32 %30, 1, !dbg !263
  %35 = sdiv i32 %34, %1, !dbg !264
  %36 = mul i32 %35, %1, !dbg !265
  %37 = sub i32 %34, %36, !dbg !265
  %38 = icmp eq i32 %34, %36, !dbg !266
  %39 = select i1 %38, i32 %1, i32 %37, !dbg !266
  %40 = sext i1 %38 to i32, !dbg !266
  %41 = add nsw i32 %35, %40, !dbg !266
  %42 = add nsw i32 %39, -1, !dbg !267
  %43 = getelementptr inbounds nuw float, ptr %12, i64 %31, !dbg !268
  %cusan_origPtrInt = ptrtoint ptr %12 to i64, !dbg !268
  %cusan_gepPtrInt = ptrtoint ptr %43 to i64, !dbg !268
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !268
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !268
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !268
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !268
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !268
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !268
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !268
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !268
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !268
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !268
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !268
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !268
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !268
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !268
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !268
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !268
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !268
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !268
  %cusan_isLocalShifted147 = lshr i64 %cusan_ptrInt, 48, !dbg !268
  %cusan_isLocal148 = and i64 %cusan_isLocalShifted147, 1, !dbg !268
  %cusan_dynOff149 = mul i64 %cusan_isLocal148, 8, !dbg !268
  %cusan_dynOff150 = add i64 %cusan_dynOff149, 41, !dbg !268
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !268
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !268
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !268
  %cusan_isLocali1 = trunc i64 %cusan_isLocal148 to i1, !dbg !268
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !268
  %cusan_tagPart151 = lshr i64 %cusan_ptrInt, %cusan_dynOff150, !dbg !268
  %cusan_tag152 = and i64 %cusan_tagPart151, 63, !dbg !268
  %cusan_alignMask = shl i64 8, %cusan_tag152, !dbg !268
  %cusan_alignMask153 = sub i64 %cusan_alignMask, 1, !dbg !268
  %cusan_alignMask154 = xor i64 %cusan_alignMask153, -1, !dbg !268
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask154, !dbg !268
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !268
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !268
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !268
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !268
  %cusan_isInvalid155 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !268
  %cusan_accessOff156 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !268
  %cusan_isInvalidLeft157 = icmp slt i64 %cusan_accessOff156, 8, !dbg !268
  %cusan_isInvalid158 = or i1 %cusan_isInvalid155, %cusan_isInvalidLeft157, !dbg !268
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid158, %cusan_isInvalidPtr, !dbg !268
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !268
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn159, label %mem.cont160, !dbg !268, !prof !19

mem.cont160:                                      ; preds = %cusan_warn159, %33
  %44 = load float, ptr %cusan_rawPtr, align 4, !dbg !268, !tbaa !28, !cusan_instrumented !14
  %45 = sext i32 %42 to i64, !dbg !269
  %46 = getelementptr inbounds i32, ptr %5, i64 %45, !dbg !269
  %cusan_origPtrInt2 = ptrtoint ptr %5 to i64, !dbg !269
  %cusan_gepPtrInt3 = ptrtoint ptr %46 to i64, !dbg !269
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !269
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !269
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !269
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !269
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !269
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !269
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !269
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !269
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !269
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !269
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !269
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !269
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !269
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !269
  %cusan_ptrInt161 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !269
  %cusan_isInvalidPtr162 = icmp uge i64 %cusan_ptrInt161, -9223372036854775808, !dbg !269
  %cusan_rawPtrInt163 = and i64 %cusan_ptrInt161, -1152640029630136321, !dbg !269
  %cusan_rawPtr164 = inttoptr i64 %cusan_rawPtrInt163 to ptr, !dbg !269
  %cusan_isLocalShifted165 = lshr i64 %cusan_ptrInt161, 48, !dbg !269
  %cusan_isLocal166 = and i64 %cusan_isLocalShifted165, 1, !dbg !269
  %cusan_dynOff167 = mul i64 %cusan_isLocal166, 8, !dbg !269
  %cusan_dynOff168 = add i64 %cusan_dynOff167, 41, !dbg !269
  %cusan_ptrEpoch169 = lshr i64 %cusan_ptrInt161, 54, !dbg !269
  %cusan_ptrEpochCast170 = trunc i64 %cusan_ptrEpoch169 to i8, !dbg !269
  %cusan_isEpochInvalid171 = icmp ugt i8 %cusan_ptrEpochCast170, %cusan_epochRem, !dbg !269
  %cusan_isLocali1172 = trunc i64 %cusan_isLocal166 to i1, !dbg !269
  %cusan_isEpochInvalidOrPtr173 = and i1 %cusan_isEpochInvalid171, %cusan_isLocali1172, !dbg !269
  %cusan_tagPart174 = lshr i64 %cusan_ptrInt161, %cusan_dynOff168, !dbg !269
  %cusan_tag175 = and i64 %cusan_tagPart174, 63, !dbg !269
  %cusan_alignMask176 = shl i64 8, %cusan_tag175, !dbg !269
  %cusan_alignMask177 = sub i64 %cusan_alignMask176, 1, !dbg !269
  %cusan_alignMask178 = xor i64 %cusan_alignMask177, -1, !dbg !269
  %cusan_alignedPtrInt179 = and i64 %cusan_rawPtrInt163, %cusan_alignMask178, !dbg !269
  %cusan_alignedPtr180 = inttoptr i64 %cusan_alignedPtrInt179 to ptr, !dbg !269
  %cusan_exactSize181 = load i64, ptr %cusan_alignedPtr180, align 8, !dbg !269
  %cusan_bound182 = add i64 %cusan_rawPtrInt163, 4, !dbg !269
  %cusan_sizeBound183 = add i64 %cusan_alignedPtrInt179, %cusan_exactSize181, !dbg !269
  %cusan_isInvalid184 = icmp ugt i64 %cusan_bound182, %cusan_sizeBound183, !dbg !269
  %cusan_accessOff185 = sub i64 %cusan_rawPtrInt163, %cusan_alignedPtrInt179, !dbg !269
  %cusan_isInvalidLeft186 = icmp slt i64 %cusan_accessOff185, 8, !dbg !269
  %cusan_isInvalid187 = or i1 %cusan_isInvalid184, %cusan_isInvalidLeft186, !dbg !269
  %cusan_isInvalidFinal188 = or i1 %cusan_isInvalid187, %cusan_isInvalidPtr162, !dbg !269
  %cusan_isInvalidOrEpoch189 = or i1 %cusan_isInvalidFinal188, %cusan_isEpochInvalidOrPtr173, !dbg !269
  br i1 %cusan_isInvalidOrEpoch189, label %cusan_warn190, label %mem.cont191, !dbg !269, !prof !19

mem.cont191:                                      ; preds = %cusan_warn190, %mem.cont160
  %47 = load i32, ptr %cusan_rawPtr164, align 4, !dbg !269, !tbaa !184, !cusan_instrumented !14
  %48 = mul nsw i32 %41, %1, !dbg !270
  %49 = add nsw i32 %48, %47, !dbg !271
  %50 = sext i32 %49 to i64, !dbg !272
  %51 = getelementptr inbounds float, ptr %12, i64 %50, !dbg !272
  %cusan_origPtrInt18 = ptrtoint ptr %12 to i64, !dbg !272
  %cusan_gepPtrInt19 = ptrtoint ptr %51 to i64, !dbg !272
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !272
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !272
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !272
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !272
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !272
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !272
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !272
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !272
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !272
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !272
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !272
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !272
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !272
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !272
  %cusan_ptrInt192 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !272
  %cusan_isInvalidPtr193 = icmp uge i64 %cusan_ptrInt192, -9223372036854775808, !dbg !272
  %cusan_rawPtrInt194 = and i64 %cusan_ptrInt192, -1152640029630136321, !dbg !272
  %cusan_rawPtr195 = inttoptr i64 %cusan_rawPtrInt194 to ptr, !dbg !272
  %cusan_isLocalShifted196 = lshr i64 %cusan_ptrInt192, 48, !dbg !272
  %cusan_isLocal197 = and i64 %cusan_isLocalShifted196, 1, !dbg !272
  %cusan_dynOff198 = mul i64 %cusan_isLocal197, 8, !dbg !272
  %cusan_dynOff199 = add i64 %cusan_dynOff198, 41, !dbg !272
  %cusan_ptrEpoch200 = lshr i64 %cusan_ptrInt192, 54, !dbg !272
  %cusan_ptrEpochCast201 = trunc i64 %cusan_ptrEpoch200 to i8, !dbg !272
  %cusan_isEpochInvalid202 = icmp ugt i8 %cusan_ptrEpochCast201, %cusan_epochRem, !dbg !272
  %cusan_isLocali1203 = trunc i64 %cusan_isLocal197 to i1, !dbg !272
  %cusan_isEpochInvalidOrPtr204 = and i1 %cusan_isEpochInvalid202, %cusan_isLocali1203, !dbg !272
  %cusan_tagPart205 = lshr i64 %cusan_ptrInt192, %cusan_dynOff199, !dbg !272
  %cusan_tag206 = and i64 %cusan_tagPart205, 63, !dbg !272
  %cusan_alignMask207 = shl i64 8, %cusan_tag206, !dbg !272
  %cusan_alignMask208 = sub i64 %cusan_alignMask207, 1, !dbg !272
  %cusan_alignMask209 = xor i64 %cusan_alignMask208, -1, !dbg !272
  %cusan_alignedPtrInt210 = and i64 %cusan_rawPtrInt194, %cusan_alignMask209, !dbg !272
  %cusan_alignedPtr211 = inttoptr i64 %cusan_alignedPtrInt210 to ptr, !dbg !272
  %cusan_exactSize212 = load i64, ptr %cusan_alignedPtr211, align 8, !dbg !272
  %cusan_bound213 = add i64 %cusan_rawPtrInt194, 4, !dbg !272
  %cusan_sizeBound214 = add i64 %cusan_alignedPtrInt210, %cusan_exactSize212, !dbg !272
  %cusan_isInvalid215 = icmp ugt i64 %cusan_bound213, %cusan_sizeBound214, !dbg !272
  %cusan_accessOff216 = sub i64 %cusan_rawPtrInt194, %cusan_alignedPtrInt210, !dbg !272
  %cusan_isInvalidLeft217 = icmp slt i64 %cusan_accessOff216, 8, !dbg !272
  %cusan_isInvalid218 = or i1 %cusan_isInvalid215, %cusan_isInvalidLeft217, !dbg !272
  %cusan_isInvalidFinal219 = or i1 %cusan_isInvalid218, %cusan_isInvalidPtr193, !dbg !272
  %cusan_isInvalidOrEpoch220 = or i1 %cusan_isInvalidFinal219, %cusan_isEpochInvalidOrPtr204, !dbg !272
  br i1 %cusan_isInvalidOrEpoch220, label %cusan_warn221, label %mem.cont222, !dbg !272, !prof !19

mem.cont222:                                      ; preds = %cusan_warn221, %mem.cont191
  %52 = load float, ptr %cusan_rawPtr195, align 4, !dbg !272, !tbaa !28, !cusan_instrumented !14
  %53 = sext i32 %41 to i64, !dbg !273
  %54 = getelementptr inbounds i32, ptr %6, i64 %53, !dbg !273
  %cusan_origPtrInt34 = ptrtoint ptr %6 to i64, !dbg !273
  %cusan_gepPtrInt35 = ptrtoint ptr %54 to i64, !dbg !273
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !273
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !273
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !273
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !273
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !273
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !273
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !273
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !273
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !273
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !273
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !273
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !273
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !273
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !273
  %cusan_ptrInt223 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !273
  %cusan_isInvalidPtr224 = icmp uge i64 %cusan_ptrInt223, -9223372036854775808, !dbg !273
  %cusan_rawPtrInt225 = and i64 %cusan_ptrInt223, -1152640029630136321, !dbg !273
  %cusan_rawPtr226 = inttoptr i64 %cusan_rawPtrInt225 to ptr, !dbg !273
  %cusan_isLocalShifted227 = lshr i64 %cusan_ptrInt223, 48, !dbg !273
  %cusan_isLocal228 = and i64 %cusan_isLocalShifted227, 1, !dbg !273
  %cusan_dynOff229 = mul i64 %cusan_isLocal228, 8, !dbg !273
  %cusan_dynOff230 = add i64 %cusan_dynOff229, 41, !dbg !273
  %cusan_ptrEpoch231 = lshr i64 %cusan_ptrInt223, 54, !dbg !273
  %cusan_ptrEpochCast232 = trunc i64 %cusan_ptrEpoch231 to i8, !dbg !273
  %cusan_isEpochInvalid233 = icmp ugt i8 %cusan_ptrEpochCast232, %cusan_epochRem, !dbg !273
  %cusan_isLocali1234 = trunc i64 %cusan_isLocal228 to i1, !dbg !273
  %cusan_isEpochInvalidOrPtr235 = and i1 %cusan_isEpochInvalid233, %cusan_isLocali1234, !dbg !273
  %cusan_tagPart236 = lshr i64 %cusan_ptrInt223, %cusan_dynOff230, !dbg !273
  %cusan_tag237 = and i64 %cusan_tagPart236, 63, !dbg !273
  %cusan_alignMask238 = shl i64 8, %cusan_tag237, !dbg !273
  %cusan_alignMask239 = sub i64 %cusan_alignMask238, 1, !dbg !273
  %cusan_alignMask240 = xor i64 %cusan_alignMask239, -1, !dbg !273
  %cusan_alignedPtrInt241 = and i64 %cusan_rawPtrInt225, %cusan_alignMask240, !dbg !273
  %cusan_alignedPtr242 = inttoptr i64 %cusan_alignedPtrInt241 to ptr, !dbg !273
  %cusan_exactSize243 = load i64, ptr %cusan_alignedPtr242, align 8, !dbg !273
  %cusan_bound244 = add i64 %cusan_rawPtrInt225, 4, !dbg !273
  %cusan_sizeBound245 = add i64 %cusan_alignedPtrInt241, %cusan_exactSize243, !dbg !273
  %cusan_isInvalid246 = icmp ugt i64 %cusan_bound244, %cusan_sizeBound245, !dbg !273
  %cusan_accessOff247 = sub i64 %cusan_rawPtrInt225, %cusan_alignedPtrInt241, !dbg !273
  %cusan_isInvalidLeft248 = icmp slt i64 %cusan_accessOff247, 8, !dbg !273
  %cusan_isInvalid249 = or i1 %cusan_isInvalid246, %cusan_isInvalidLeft248, !dbg !273
  %cusan_isInvalidFinal250 = or i1 %cusan_isInvalid249, %cusan_isInvalidPtr224, !dbg !273
  %cusan_isInvalidOrEpoch251 = or i1 %cusan_isInvalidFinal250, %cusan_isEpochInvalidOrPtr235, !dbg !273
  br i1 %cusan_isInvalidOrEpoch251, label %cusan_warn252, label %mem.cont253, !dbg !273, !prof !19

mem.cont253:                                      ; preds = %cusan_warn252, %mem.cont222
  %55 = load i32, ptr %cusan_rawPtr226, align 4, !dbg !273, !tbaa !184, !cusan_instrumented !14
  %56 = mul nsw i32 %55, %1, !dbg !274
  %57 = add nsw i32 %56, %42, !dbg !275
  %58 = sext i32 %57 to i64, !dbg !276
  %59 = getelementptr inbounds float, ptr %12, i64 %58, !dbg !276
  %cusan_origPtrInt50 = ptrtoint ptr %12 to i64, !dbg !276
  %cusan_gepPtrInt51 = ptrtoint ptr %59 to i64, !dbg !276
  %cusan_isLocalShifted52 = lshr i64 %cusan_origPtrInt50, 48, !dbg !276
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !276
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !276
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !276
  %cusan_tagPart56 = lshr i64 %cusan_origPtrInt50, %cusan_dynOff55, !dbg !276
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !276
  %cusan_shiftBaseSize58 = add i64 %cusan_tag57, 3, !dbg !276
  %cusan_leastBits59 = xor i64 %cusan_origPtrInt50, %cusan_gepPtrInt51, !dbg !276
  %cusan_isInvalid60 = lshr i64 %cusan_leastBits59, %cusan_shiftBaseSize58, !dbg !276
  %cusan_isInvalidCmp61 = icmp ugt i64 %cusan_isInvalid60, 0, !dbg !276
  %cusan_isInvalidZExt62 = zext i1 %cusan_isInvalidCmp61 to i64, !dbg !276
  %cusan_isInvalidShifted63 = shl i64 %cusan_isInvalidZExt62, 63, !dbg !276
  %cusan_newGEPInt64 = or i64 %cusan_gepPtrInt51, %cusan_isInvalidShifted63, !dbg !276
  %cusan_newGEP65 = inttoptr i64 %cusan_newGEPInt64 to ptr, !dbg !276
  %cusan_ptrInt254 = ptrtoint ptr %cusan_newGEP65 to i64, !dbg !276
  %cusan_isInvalidPtr255 = icmp uge i64 %cusan_ptrInt254, -9223372036854775808, !dbg !276
  %cusan_rawPtrInt256 = and i64 %cusan_ptrInt254, -1152640029630136321, !dbg !276
  %cusan_rawPtr257 = inttoptr i64 %cusan_rawPtrInt256 to ptr, !dbg !276
  %cusan_isLocalShifted258 = lshr i64 %cusan_ptrInt254, 48, !dbg !276
  %cusan_isLocal259 = and i64 %cusan_isLocalShifted258, 1, !dbg !276
  %cusan_dynOff260 = mul i64 %cusan_isLocal259, 8, !dbg !276
  %cusan_dynOff261 = add i64 %cusan_dynOff260, 41, !dbg !276
  %cusan_ptrEpoch262 = lshr i64 %cusan_ptrInt254, 54, !dbg !276
  %cusan_ptrEpochCast263 = trunc i64 %cusan_ptrEpoch262 to i8, !dbg !276
  %cusan_isEpochInvalid264 = icmp ugt i8 %cusan_ptrEpochCast263, %cusan_epochRem, !dbg !276
  %cusan_isLocali1265 = trunc i64 %cusan_isLocal259 to i1, !dbg !276
  %cusan_isEpochInvalidOrPtr266 = and i1 %cusan_isEpochInvalid264, %cusan_isLocali1265, !dbg !276
  %cusan_tagPart267 = lshr i64 %cusan_ptrInt254, %cusan_dynOff261, !dbg !276
  %cusan_tag268 = and i64 %cusan_tagPart267, 63, !dbg !276
  %cusan_alignMask269 = shl i64 8, %cusan_tag268, !dbg !276
  %cusan_alignMask270 = sub i64 %cusan_alignMask269, 1, !dbg !276
  %cusan_alignMask271 = xor i64 %cusan_alignMask270, -1, !dbg !276
  %cusan_alignedPtrInt272 = and i64 %cusan_rawPtrInt256, %cusan_alignMask271, !dbg !276
  %cusan_alignedPtr273 = inttoptr i64 %cusan_alignedPtrInt272 to ptr, !dbg !276
  %cusan_exactSize274 = load i64, ptr %cusan_alignedPtr273, align 8, !dbg !276
  %cusan_bound275 = add i64 %cusan_rawPtrInt256, 4, !dbg !276
  %cusan_sizeBound276 = add i64 %cusan_alignedPtrInt272, %cusan_exactSize274, !dbg !276
  %cusan_isInvalid277 = icmp ugt i64 %cusan_bound275, %cusan_sizeBound276, !dbg !276
  %cusan_accessOff278 = sub i64 %cusan_rawPtrInt256, %cusan_alignedPtrInt272, !dbg !276
  %cusan_isInvalidLeft279 = icmp slt i64 %cusan_accessOff278, 8, !dbg !276
  %cusan_isInvalid280 = or i1 %cusan_isInvalid277, %cusan_isInvalidLeft279, !dbg !276
  %cusan_isInvalidFinal281 = or i1 %cusan_isInvalid280, %cusan_isInvalidPtr255, !dbg !276
  %cusan_isInvalidOrEpoch282 = or i1 %cusan_isInvalidFinal281, %cusan_isEpochInvalidOrPtr266, !dbg !276
  br i1 %cusan_isInvalidOrEpoch282, label %cusan_warn283, label %mem.cont284, !dbg !276, !prof !19

mem.cont284:                                      ; preds = %cusan_warn283, %mem.cont253
  %60 = load float, ptr %cusan_rawPtr257, align 4, !dbg !276, !tbaa !28, !cusan_instrumented !14
  %61 = getelementptr inbounds nuw float, ptr %8, i64 %31, !dbg !277
  %cusan_origPtrInt66 = ptrtoint ptr %8 to i64, !dbg !277
  %cusan_gepPtrInt67 = ptrtoint ptr %61 to i64, !dbg !277
  %cusan_isLocalShifted68 = lshr i64 %cusan_origPtrInt66, 48, !dbg !277
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !277
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !277
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !277
  %cusan_tagPart72 = lshr i64 %cusan_origPtrInt66, %cusan_dynOff71, !dbg !277
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !277
  %cusan_shiftBaseSize74 = add i64 %cusan_tag73, 3, !dbg !277
  %cusan_leastBits75 = xor i64 %cusan_origPtrInt66, %cusan_gepPtrInt67, !dbg !277
  %cusan_isInvalid76 = lshr i64 %cusan_leastBits75, %cusan_shiftBaseSize74, !dbg !277
  %cusan_isInvalidCmp77 = icmp ugt i64 %cusan_isInvalid76, 0, !dbg !277
  %cusan_isInvalidZExt78 = zext i1 %cusan_isInvalidCmp77 to i64, !dbg !277
  %cusan_isInvalidShifted79 = shl i64 %cusan_isInvalidZExt78, 63, !dbg !277
  %cusan_newGEPInt80 = or i64 %cusan_gepPtrInt67, %cusan_isInvalidShifted79, !dbg !277
  %cusan_newGEP81 = inttoptr i64 %cusan_newGEPInt80 to ptr, !dbg !277
  %cusan_ptrInt285 = ptrtoint ptr %cusan_newGEP81 to i64, !dbg !277
  %cusan_isInvalidPtr286 = icmp uge i64 %cusan_ptrInt285, -9223372036854775808, !dbg !277
  %cusan_rawPtrInt287 = and i64 %cusan_ptrInt285, -1152640029630136321, !dbg !277
  %cusan_rawPtr288 = inttoptr i64 %cusan_rawPtrInt287 to ptr, !dbg !277
  %cusan_isLocalShifted289 = lshr i64 %cusan_ptrInt285, 48, !dbg !277
  %cusan_isLocal290 = and i64 %cusan_isLocalShifted289, 1, !dbg !277
  %cusan_dynOff291 = mul i64 %cusan_isLocal290, 8, !dbg !277
  %cusan_dynOff292 = add i64 %cusan_dynOff291, 41, !dbg !277
  %cusan_ptrEpoch293 = lshr i64 %cusan_ptrInt285, 54, !dbg !277
  %cusan_ptrEpochCast294 = trunc i64 %cusan_ptrEpoch293 to i8, !dbg !277
  %cusan_isEpochInvalid295 = icmp ugt i8 %cusan_ptrEpochCast294, %cusan_epochRem, !dbg !277
  %cusan_isLocali1296 = trunc i64 %cusan_isLocal290 to i1, !dbg !277
  %cusan_isEpochInvalidOrPtr297 = and i1 %cusan_isEpochInvalid295, %cusan_isLocali1296, !dbg !277
  %cusan_tagPart298 = lshr i64 %cusan_ptrInt285, %cusan_dynOff292, !dbg !277
  %cusan_tag299 = and i64 %cusan_tagPart298, 63, !dbg !277
  %cusan_alignMask300 = shl i64 8, %cusan_tag299, !dbg !277
  %cusan_alignMask301 = sub i64 %cusan_alignMask300, 1, !dbg !277
  %cusan_alignMask302 = xor i64 %cusan_alignMask301, -1, !dbg !277
  %cusan_alignedPtrInt303 = and i64 %cusan_rawPtrInt287, %cusan_alignMask302, !dbg !277
  %cusan_alignedPtr304 = inttoptr i64 %cusan_alignedPtrInt303 to ptr, !dbg !277
  %cusan_exactSize305 = load i64, ptr %cusan_alignedPtr304, align 8, !dbg !277
  %cusan_bound306 = add i64 %cusan_rawPtrInt287, 4, !dbg !277
  %cusan_sizeBound307 = add i64 %cusan_alignedPtrInt303, %cusan_exactSize305, !dbg !277
  %cusan_isInvalid308 = icmp ugt i64 %cusan_bound306, %cusan_sizeBound307, !dbg !277
  %cusan_accessOff309 = sub i64 %cusan_rawPtrInt287, %cusan_alignedPtrInt303, !dbg !277
  %cusan_isInvalidLeft310 = icmp slt i64 %cusan_accessOff309, 8, !dbg !277
  %cusan_isInvalid311 = or i1 %cusan_isInvalid308, %cusan_isInvalidLeft310, !dbg !277
  %cusan_isInvalidFinal312 = or i1 %cusan_isInvalid311, %cusan_isInvalidPtr286, !dbg !277
  %cusan_isInvalidOrEpoch313 = or i1 %cusan_isInvalidFinal312, %cusan_isEpochInvalidOrPtr297, !dbg !277
  br i1 %cusan_isInvalidOrEpoch313, label %cusan_warn314, label %mem.cont315, !dbg !277, !prof !19

mem.cont315:                                      ; preds = %cusan_warn314, %mem.cont284
  %62 = load float, ptr %cusan_rawPtr288, align 4, !dbg !277, !tbaa !28, !cusan_instrumented !14
  %63 = fmul contract float %44, %62, !dbg !278
  %64 = getelementptr inbounds nuw float, ptr %9, i64 %31, !dbg !279
  %cusan_origPtrInt82 = ptrtoint ptr %9 to i64, !dbg !279
  %cusan_gepPtrInt83 = ptrtoint ptr %64 to i64, !dbg !279
  %cusan_isLocalShifted84 = lshr i64 %cusan_origPtrInt82, 48, !dbg !279
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !279
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !279
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !279
  %cusan_tagPart88 = lshr i64 %cusan_origPtrInt82, %cusan_dynOff87, !dbg !279
  %cusan_tag89 = and i64 %cusan_tagPart88, 63, !dbg !279
  %cusan_shiftBaseSize90 = add i64 %cusan_tag89, 3, !dbg !279
  %cusan_leastBits91 = xor i64 %cusan_origPtrInt82, %cusan_gepPtrInt83, !dbg !279
  %cusan_isInvalid92 = lshr i64 %cusan_leastBits91, %cusan_shiftBaseSize90, !dbg !279
  %cusan_isInvalidCmp93 = icmp ugt i64 %cusan_isInvalid92, 0, !dbg !279
  %cusan_isInvalidZExt94 = zext i1 %cusan_isInvalidCmp93 to i64, !dbg !279
  %cusan_isInvalidShifted95 = shl i64 %cusan_isInvalidZExt94, 63, !dbg !279
  %cusan_newGEPInt96 = or i64 %cusan_gepPtrInt83, %cusan_isInvalidShifted95, !dbg !279
  %cusan_newGEP97 = inttoptr i64 %cusan_newGEPInt96 to ptr, !dbg !279
  %cusan_ptrInt316 = ptrtoint ptr %cusan_newGEP97 to i64, !dbg !279
  %cusan_isInvalidPtr317 = icmp uge i64 %cusan_ptrInt316, -9223372036854775808, !dbg !279
  %cusan_rawPtrInt318 = and i64 %cusan_ptrInt316, -1152640029630136321, !dbg !279
  %cusan_rawPtr319 = inttoptr i64 %cusan_rawPtrInt318 to ptr, !dbg !279
  %cusan_isLocalShifted320 = lshr i64 %cusan_ptrInt316, 48, !dbg !279
  %cusan_isLocal321 = and i64 %cusan_isLocalShifted320, 1, !dbg !279
  %cusan_dynOff322 = mul i64 %cusan_isLocal321, 8, !dbg !279
  %cusan_dynOff323 = add i64 %cusan_dynOff322, 41, !dbg !279
  %cusan_ptrEpoch324 = lshr i64 %cusan_ptrInt316, 54, !dbg !279
  %cusan_ptrEpochCast325 = trunc i64 %cusan_ptrEpoch324 to i8, !dbg !279
  %cusan_isEpochInvalid326 = icmp ugt i8 %cusan_ptrEpochCast325, %cusan_epochRem, !dbg !279
  %cusan_isLocali1327 = trunc i64 %cusan_isLocal321 to i1, !dbg !279
  %cusan_isEpochInvalidOrPtr328 = and i1 %cusan_isEpochInvalid326, %cusan_isLocali1327, !dbg !279
  %cusan_tagPart329 = lshr i64 %cusan_ptrInt316, %cusan_dynOff323, !dbg !279
  %cusan_tag330 = and i64 %cusan_tagPart329, 63, !dbg !279
  %cusan_alignMask331 = shl i64 8, %cusan_tag330, !dbg !279
  %cusan_alignMask332 = sub i64 %cusan_alignMask331, 1, !dbg !279
  %cusan_alignMask333 = xor i64 %cusan_alignMask332, -1, !dbg !279
  %cusan_alignedPtrInt334 = and i64 %cusan_rawPtrInt318, %cusan_alignMask333, !dbg !279
  %cusan_alignedPtr335 = inttoptr i64 %cusan_alignedPtrInt334 to ptr, !dbg !279
  %cusan_exactSize336 = load i64, ptr %cusan_alignedPtr335, align 8, !dbg !279
  %cusan_bound337 = add i64 %cusan_rawPtrInt318, 4, !dbg !279
  %cusan_sizeBound338 = add i64 %cusan_alignedPtrInt334, %cusan_exactSize336, !dbg !279
  %cusan_isInvalid339 = icmp ugt i64 %cusan_bound337, %cusan_sizeBound338, !dbg !279
  %cusan_accessOff340 = sub i64 %cusan_rawPtrInt318, %cusan_alignedPtrInt334, !dbg !279
  %cusan_isInvalidLeft341 = icmp slt i64 %cusan_accessOff340, 8, !dbg !279
  %cusan_isInvalid342 = or i1 %cusan_isInvalid339, %cusan_isInvalidLeft341, !dbg !279
  %cusan_isInvalidFinal343 = or i1 %cusan_isInvalid342, %cusan_isInvalidPtr317, !dbg !279
  %cusan_isInvalidOrEpoch344 = or i1 %cusan_isInvalidFinal343, %cusan_isEpochInvalidOrPtr328, !dbg !279
  br i1 %cusan_isInvalidOrEpoch344, label %cusan_warn345, label %mem.cont346, !dbg !279, !prof !19

mem.cont346:                                      ; preds = %cusan_warn345, %mem.cont315
  %65 = load float, ptr %cusan_rawPtr319, align 4, !dbg !279, !tbaa !28, !cusan_instrumented !14
  %66 = fmul contract float %52, %65, !dbg !280
  %67 = fadd contract float %63, %66, !dbg !281
  %68 = getelementptr inbounds nuw float, ptr %11, i64 %31, !dbg !282
  %cusan_origPtrInt98 = ptrtoint ptr %11 to i64, !dbg !282
  %cusan_gepPtrInt99 = ptrtoint ptr %68 to i64, !dbg !282
  %cusan_isLocalShifted100 = lshr i64 %cusan_origPtrInt98, 48, !dbg !282
  %cusan_isLocal101 = and i64 %cusan_isLocalShifted100, 1, !dbg !282
  %cusan_dynOff102 = mul i64 %cusan_isLocal101, 8, !dbg !282
  %cusan_dynOff103 = add i64 %cusan_dynOff102, 41, !dbg !282
  %cusan_tagPart104 = lshr i64 %cusan_origPtrInt98, %cusan_dynOff103, !dbg !282
  %cusan_tag105 = and i64 %cusan_tagPart104, 63, !dbg !282
  %cusan_shiftBaseSize106 = add i64 %cusan_tag105, 3, !dbg !282
  %cusan_leastBits107 = xor i64 %cusan_origPtrInt98, %cusan_gepPtrInt99, !dbg !282
  %cusan_isInvalid108 = lshr i64 %cusan_leastBits107, %cusan_shiftBaseSize106, !dbg !282
  %cusan_isInvalidCmp109 = icmp ugt i64 %cusan_isInvalid108, 0, !dbg !282
  %cusan_isInvalidZExt110 = zext i1 %cusan_isInvalidCmp109 to i64, !dbg !282
  %cusan_isInvalidShifted111 = shl i64 %cusan_isInvalidZExt110, 63, !dbg !282
  %cusan_newGEPInt112 = or i64 %cusan_gepPtrInt99, %cusan_isInvalidShifted111, !dbg !282
  %cusan_newGEP113 = inttoptr i64 %cusan_newGEPInt112 to ptr, !dbg !282
  %cusan_ptrInt347 = ptrtoint ptr %cusan_newGEP113 to i64, !dbg !282
  %cusan_isInvalidPtr348 = icmp uge i64 %cusan_ptrInt347, -9223372036854775808, !dbg !282
  %cusan_rawPtrInt349 = and i64 %cusan_ptrInt347, -1152640029630136321, !dbg !282
  %cusan_rawPtr350 = inttoptr i64 %cusan_rawPtrInt349 to ptr, !dbg !282
  %cusan_isLocalShifted351 = lshr i64 %cusan_ptrInt347, 48, !dbg !282
  %cusan_isLocal352 = and i64 %cusan_isLocalShifted351, 1, !dbg !282
  %cusan_dynOff353 = mul i64 %cusan_isLocal352, 8, !dbg !282
  %cusan_dynOff354 = add i64 %cusan_dynOff353, 41, !dbg !282
  %cusan_ptrEpoch355 = lshr i64 %cusan_ptrInt347, 54, !dbg !282
  %cusan_ptrEpochCast356 = trunc i64 %cusan_ptrEpoch355 to i8, !dbg !282
  %cusan_isEpochInvalid357 = icmp ugt i8 %cusan_ptrEpochCast356, %cusan_epochRem, !dbg !282
  %cusan_isLocali1358 = trunc i64 %cusan_isLocal352 to i1, !dbg !282
  %cusan_isEpochInvalidOrPtr359 = and i1 %cusan_isEpochInvalid357, %cusan_isLocali1358, !dbg !282
  %cusan_tagPart360 = lshr i64 %cusan_ptrInt347, %cusan_dynOff354, !dbg !282
  %cusan_tag361 = and i64 %cusan_tagPart360, 63, !dbg !282
  %cusan_alignMask362 = shl i64 8, %cusan_tag361, !dbg !282
  %cusan_alignMask363 = sub i64 %cusan_alignMask362, 1, !dbg !282
  %cusan_alignMask364 = xor i64 %cusan_alignMask363, -1, !dbg !282
  %cusan_alignedPtrInt365 = and i64 %cusan_rawPtrInt349, %cusan_alignMask364, !dbg !282
  %cusan_alignedPtr366 = inttoptr i64 %cusan_alignedPtrInt365 to ptr, !dbg !282
  %cusan_exactSize367 = load i64, ptr %cusan_alignedPtr366, align 8, !dbg !282
  %cusan_bound368 = add i64 %cusan_rawPtrInt349, 4, !dbg !282
  %cusan_sizeBound369 = add i64 %cusan_alignedPtrInt365, %cusan_exactSize367, !dbg !282
  %cusan_isInvalid370 = icmp ugt i64 %cusan_bound368, %cusan_sizeBound369, !dbg !282
  %cusan_accessOff371 = sub i64 %cusan_rawPtrInt349, %cusan_alignedPtrInt365, !dbg !282
  %cusan_isInvalidLeft372 = icmp slt i64 %cusan_accessOff371, 8, !dbg !282
  %cusan_isInvalid373 = or i1 %cusan_isInvalid370, %cusan_isInvalidLeft372, !dbg !282
  %cusan_isInvalidFinal374 = or i1 %cusan_isInvalid373, %cusan_isInvalidPtr348, !dbg !282
  %cusan_isInvalidOrEpoch375 = or i1 %cusan_isInvalidFinal374, %cusan_isEpochInvalidOrPtr359, !dbg !282
  br i1 %cusan_isInvalidOrEpoch375, label %cusan_warn376, label %mem.cont377, !dbg !282, !prof !19

mem.cont377:                                      ; preds = %cusan_warn376, %mem.cont346
  %69 = load float, ptr %cusan_rawPtr350, align 4, !dbg !282, !tbaa !28, !cusan_instrumented !14
  %70 = fmul contract float %44, %69, !dbg !283
  %71 = fadd contract float %67, %70, !dbg !284
  %72 = getelementptr inbounds nuw float, ptr %10, i64 %31, !dbg !285
  %cusan_origPtrInt114 = ptrtoint ptr %10 to i64, !dbg !285
  %cusan_gepPtrInt115 = ptrtoint ptr %72 to i64, !dbg !285
  %cusan_isLocalShifted116 = lshr i64 %cusan_origPtrInt114, 48, !dbg !285
  %cusan_isLocal117 = and i64 %cusan_isLocalShifted116, 1, !dbg !285
  %cusan_dynOff118 = mul i64 %cusan_isLocal117, 8, !dbg !285
  %cusan_dynOff119 = add i64 %cusan_dynOff118, 41, !dbg !285
  %cusan_tagPart120 = lshr i64 %cusan_origPtrInt114, %cusan_dynOff119, !dbg !285
  %cusan_tag121 = and i64 %cusan_tagPart120, 63, !dbg !285
  %cusan_shiftBaseSize122 = add i64 %cusan_tag121, 3, !dbg !285
  %cusan_leastBits123 = xor i64 %cusan_origPtrInt114, %cusan_gepPtrInt115, !dbg !285
  %cusan_isInvalid124 = lshr i64 %cusan_leastBits123, %cusan_shiftBaseSize122, !dbg !285
  %cusan_isInvalidCmp125 = icmp ugt i64 %cusan_isInvalid124, 0, !dbg !285
  %cusan_isInvalidZExt126 = zext i1 %cusan_isInvalidCmp125 to i64, !dbg !285
  %cusan_isInvalidShifted127 = shl i64 %cusan_isInvalidZExt126, 63, !dbg !285
  %cusan_newGEPInt128 = or i64 %cusan_gepPtrInt115, %cusan_isInvalidShifted127, !dbg !285
  %cusan_newGEP129 = inttoptr i64 %cusan_newGEPInt128 to ptr, !dbg !285
  %cusan_ptrInt378 = ptrtoint ptr %cusan_newGEP129 to i64, !dbg !285
  %cusan_isInvalidPtr379 = icmp uge i64 %cusan_ptrInt378, -9223372036854775808, !dbg !285
  %cusan_rawPtrInt380 = and i64 %cusan_ptrInt378, -1152640029630136321, !dbg !285
  %cusan_rawPtr381 = inttoptr i64 %cusan_rawPtrInt380 to ptr, !dbg !285
  %cusan_isLocalShifted382 = lshr i64 %cusan_ptrInt378, 48, !dbg !285
  %cusan_isLocal383 = and i64 %cusan_isLocalShifted382, 1, !dbg !285
  %cusan_dynOff384 = mul i64 %cusan_isLocal383, 8, !dbg !285
  %cusan_dynOff385 = add i64 %cusan_dynOff384, 41, !dbg !285
  %cusan_ptrEpoch386 = lshr i64 %cusan_ptrInt378, 54, !dbg !285
  %cusan_ptrEpochCast387 = trunc i64 %cusan_ptrEpoch386 to i8, !dbg !285
  %cusan_isEpochInvalid388 = icmp ugt i8 %cusan_ptrEpochCast387, %cusan_epochRem, !dbg !285
  %cusan_isLocali1389 = trunc i64 %cusan_isLocal383 to i1, !dbg !285
  %cusan_isEpochInvalidOrPtr390 = and i1 %cusan_isEpochInvalid388, %cusan_isLocali1389, !dbg !285
  %cusan_tagPart391 = lshr i64 %cusan_ptrInt378, %cusan_dynOff385, !dbg !285
  %cusan_tag392 = and i64 %cusan_tagPart391, 63, !dbg !285
  %cusan_alignMask393 = shl i64 8, %cusan_tag392, !dbg !285
  %cusan_alignMask394 = sub i64 %cusan_alignMask393, 1, !dbg !285
  %cusan_alignMask395 = xor i64 %cusan_alignMask394, -1, !dbg !285
  %cusan_alignedPtrInt396 = and i64 %cusan_rawPtrInt380, %cusan_alignMask395, !dbg !285
  %cusan_alignedPtr397 = inttoptr i64 %cusan_alignedPtrInt396 to ptr, !dbg !285
  %cusan_exactSize398 = load i64, ptr %cusan_alignedPtr397, align 8, !dbg !285
  %cusan_bound399 = add i64 %cusan_rawPtrInt380, 4, !dbg !285
  %cusan_sizeBound400 = add i64 %cusan_alignedPtrInt396, %cusan_exactSize398, !dbg !285
  %cusan_isInvalid401 = icmp ugt i64 %cusan_bound399, %cusan_sizeBound400, !dbg !285
  %cusan_accessOff402 = sub i64 %cusan_rawPtrInt380, %cusan_alignedPtrInt396, !dbg !285
  %cusan_isInvalidLeft403 = icmp slt i64 %cusan_accessOff402, 8, !dbg !285
  %cusan_isInvalid404 = or i1 %cusan_isInvalid401, %cusan_isInvalidLeft403, !dbg !285
  %cusan_isInvalidFinal405 = or i1 %cusan_isInvalid404, %cusan_isInvalidPtr379, !dbg !285
  %cusan_isInvalidOrEpoch406 = or i1 %cusan_isInvalidFinal405, %cusan_isEpochInvalidOrPtr390, !dbg !285
  br i1 %cusan_isInvalidOrEpoch406, label %cusan_warn407, label %mem.cont408, !dbg !285, !prof !19

mem.cont408:                                      ; preds = %cusan_warn407, %mem.cont377
  %73 = load float, ptr %cusan_rawPtr381, align 4, !dbg !285, !tbaa !28, !cusan_instrumented !14
  %74 = fmul contract float %60, %73, !dbg !286
  %75 = fadd contract float %71, %74, !dbg !287
  %76 = getelementptr inbounds nuw float, ptr %13, i64 %31, !dbg !288
  %cusan_origPtrInt130 = ptrtoint ptr %13 to i64, !dbg !288
  %cusan_gepPtrInt131 = ptrtoint ptr %76 to i64, !dbg !288
  %cusan_isLocalShifted132 = lshr i64 %cusan_origPtrInt130, 48, !dbg !288
  %cusan_isLocal133 = and i64 %cusan_isLocalShifted132, 1, !dbg !288
  %cusan_dynOff134 = mul i64 %cusan_isLocal133, 8, !dbg !288
  %cusan_dynOff135 = add i64 %cusan_dynOff134, 41, !dbg !288
  %cusan_tagPart136 = lshr i64 %cusan_origPtrInt130, %cusan_dynOff135, !dbg !288
  %cusan_tag137 = and i64 %cusan_tagPart136, 63, !dbg !288
  %cusan_shiftBaseSize138 = add i64 %cusan_tag137, 3, !dbg !288
  %cusan_leastBits139 = xor i64 %cusan_origPtrInt130, %cusan_gepPtrInt131, !dbg !288
  %cusan_isInvalid140 = lshr i64 %cusan_leastBits139, %cusan_shiftBaseSize138, !dbg !288
  %cusan_isInvalidCmp141 = icmp ugt i64 %cusan_isInvalid140, 0, !dbg !288
  %cusan_isInvalidZExt142 = zext i1 %cusan_isInvalidCmp141 to i64, !dbg !288
  %cusan_isInvalidShifted143 = shl i64 %cusan_isInvalidZExt142, 63, !dbg !288
  %cusan_newGEPInt144 = or i64 %cusan_gepPtrInt131, %cusan_isInvalidShifted143, !dbg !288
  %cusan_newGEP145 = inttoptr i64 %cusan_newGEPInt144 to ptr, !dbg !288
  %cusan_ptrInt409 = ptrtoint ptr %76 to i64, !dbg !288
  %cusan_isInvalidPtr410 = icmp uge i64 %cusan_ptrInt409, -9223372036854775808, !dbg !288
  %cusan_rawPtrInt411 = and i64 %cusan_ptrInt409, -1152640029630136321, !dbg !288
  %cusan_rawPtr412 = inttoptr i64 %cusan_rawPtrInt411 to ptr, !dbg !288
  %cusan_isLocalShifted413 = lshr i64 %cusan_ptrInt409, 48, !dbg !288
  %cusan_isLocal414 = and i64 %cusan_isLocalShifted413, 1, !dbg !288
  %cusan_dynOff415 = mul i64 %cusan_isLocal414, 8, !dbg !288
  %cusan_dynOff416 = add i64 %cusan_dynOff415, 41, !dbg !288
  %cusan_ptrEpoch417 = lshr i64 %cusan_ptrInt409, 54, !dbg !288
  %cusan_ptrEpochCast418 = trunc i64 %cusan_ptrEpoch417 to i8, !dbg !288
  %cusan_isEpochInvalid419 = icmp ugt i8 %cusan_ptrEpochCast418, %cusan_epochRem, !dbg !288
  %cusan_isLocali1420 = trunc i64 %cusan_isLocal414 to i1, !dbg !288
  %cusan_isEpochInvalidOrPtr421 = and i1 %cusan_isEpochInvalid419, %cusan_isLocali1420, !dbg !288
  %cusan_tagPart422 = lshr i64 %cusan_ptrInt409, %cusan_dynOff416, !dbg !288
  %cusan_tag423 = and i64 %cusan_tagPart422, 63, !dbg !288
  %cusan_alignMask424 = shl i64 8, %cusan_tag423, !dbg !288
  %cusan_alignMask425 = sub i64 %cusan_alignMask424, 1, !dbg !288
  %cusan_alignMask426 = xor i64 %cusan_alignMask425, -1, !dbg !288
  %cusan_alignedPtrInt427 = and i64 %cusan_rawPtrInt411, %cusan_alignMask426, !dbg !288
  %cusan_alignedPtr428 = inttoptr i64 %cusan_alignedPtrInt427 to ptr, !dbg !288
  %cusan_exactSize429 = load i64, ptr %cusan_alignedPtr428, align 8, !dbg !288
  %cusan_bound430 = add i64 %cusan_rawPtrInt411, 4, !dbg !288
  %cusan_sizeBound431 = add i64 %cusan_alignedPtrInt427, %cusan_exactSize429, !dbg !288
  %cusan_isInvalid432 = icmp ugt i64 %cusan_bound430, %cusan_sizeBound431, !dbg !288
  %cusan_accessOff433 = sub i64 %cusan_rawPtrInt411, %cusan_alignedPtrInt427, !dbg !288
  %cusan_isInvalidLeft434 = icmp slt i64 %cusan_accessOff433, 8, !dbg !288
  %cusan_isInvalid435 = or i1 %cusan_isInvalid432, %cusan_isInvalidLeft434, !dbg !288
  %cusan_isInvalidFinal436 = or i1 %cusan_isInvalid435, %cusan_isInvalidPtr410, !dbg !288
  %cusan_isInvalidOrEpoch437 = or i1 %cusan_isInvalidFinal436, %cusan_isEpochInvalidOrPtr421, !dbg !288
  br i1 %cusan_isInvalidOrEpoch437, label %cusan_warn438, label %mem.cont439, !dbg !288, !prof !19

mem.cont439:                                      ; preds = %cusan_warn438, %mem.cont408
  %77 = load float, ptr %cusan_rawPtr412, align 4, !dbg !288, !tbaa !28, !cusan_instrumented !14
  %78 = fpext contract float %77 to double, !dbg !288
  %79 = fpext contract float %0 to double, !dbg !289
  %80 = fmul contract double %79, 2.500000e-01, !dbg !290
  %81 = fpext contract float %75 to double, !dbg !291
  %82 = fmul contract double %80, %81, !dbg !292
  %83 = fadd contract double %82, %78, !dbg !293
  %84 = fptrunc contract double %83 to float, !dbg !288
  %cusan_ptrInt440 = ptrtoint ptr %cusan_newGEP145 to i64, !dbg !294
  %cusan_isInvalidPtr441 = icmp uge i64 %cusan_ptrInt440, -9223372036854775808, !dbg !294
  %cusan_rawPtrInt442 = and i64 %cusan_ptrInt440, -1152640029630136321, !dbg !294
  %cusan_rawPtr443 = inttoptr i64 %cusan_rawPtrInt442 to ptr, !dbg !294
  %cusan_isLocalShifted444 = lshr i64 %cusan_ptrInt440, 48, !dbg !294
  %cusan_isLocal445 = and i64 %cusan_isLocalShifted444, 1, !dbg !294
  %cusan_dynOff446 = mul i64 %cusan_isLocal445, 8, !dbg !294
  %cusan_dynOff447 = add i64 %cusan_dynOff446, 41, !dbg !294
  %cusan_ptrEpoch448 = lshr i64 %cusan_ptrInt440, 54, !dbg !294
  %cusan_ptrEpochCast449 = trunc i64 %cusan_ptrEpoch448 to i8, !dbg !294
  %cusan_isEpochInvalid450 = icmp ugt i8 %cusan_ptrEpochCast449, %cusan_epochRem, !dbg !294
  %cusan_isLocali1451 = trunc i64 %cusan_isLocal445 to i1, !dbg !294
  %cusan_isEpochInvalidOrPtr452 = and i1 %cusan_isEpochInvalid450, %cusan_isLocali1451, !dbg !294
  %cusan_tagPart453 = lshr i64 %cusan_ptrInt440, %cusan_dynOff447, !dbg !294
  %cusan_tag454 = and i64 %cusan_tagPart453, 63, !dbg !294
  %cusan_alignMask455 = shl i64 8, %cusan_tag454, !dbg !294
  %cusan_alignMask456 = sub i64 %cusan_alignMask455, 1, !dbg !294
  %cusan_alignMask457 = xor i64 %cusan_alignMask456, -1, !dbg !294
  %cusan_alignedPtrInt458 = and i64 %cusan_rawPtrInt442, %cusan_alignMask457, !dbg !294
  %cusan_alignedPtr459 = inttoptr i64 %cusan_alignedPtrInt458 to ptr, !dbg !294
  %cusan_exactSize460 = load i64, ptr %cusan_alignedPtr459, align 8, !dbg !294
  %cusan_bound461 = add i64 %cusan_rawPtrInt442, 4, !dbg !294
  %cusan_sizeBound462 = add i64 %cusan_alignedPtrInt458, %cusan_exactSize460, !dbg !294
  %cusan_isInvalid463 = icmp ugt i64 %cusan_bound461, %cusan_sizeBound462, !dbg !294
  %cusan_accessOff464 = sub i64 %cusan_rawPtrInt442, %cusan_alignedPtrInt458, !dbg !294
  %cusan_isInvalidLeft465 = icmp slt i64 %cusan_accessOff464, 8, !dbg !294
  %cusan_isInvalid466 = or i1 %cusan_isInvalid463, %cusan_isInvalidLeft465, !dbg !294
  %cusan_isInvalidFinal467 = or i1 %cusan_isInvalid466, %cusan_isInvalidPtr441, !dbg !294
  %cusan_isInvalidOrEpoch468 = or i1 %cusan_isInvalidFinal467, %cusan_isEpochInvalidOrPtr452, !dbg !294
  br i1 %cusan_isInvalidOrEpoch468, label %cusan_warn469, label %mem.cont470, !dbg !294, !prof !19

mem.cont470:                                      ; preds = %cusan_warn469, %mem.cont439
  store float %84, ptr %cusan_rawPtr443, align 4, !dbg !294, !tbaa !28, !cusan_instrumented !14
  br label %85, !dbg !295

85:                                               ; preds = %mem.cont470, %mem.cont
  ret void, !dbg !296

cusan_warn:                                       ; preds = %14
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !255, !cusan_instrumented !14
  br label %mem.cont, !dbg !255

cusan_warn159:                                    ; preds = %33
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !268, !cusan_instrumented !14
  br label %mem.cont160, !dbg !268

cusan_warn190:                                    ; preds = %mem.cont160
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !269, !cusan_instrumented !14
  br label %mem.cont191, !dbg !269

cusan_warn221:                                    ; preds = %mem.cont191
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !272, !cusan_instrumented !14
  br label %mem.cont222, !dbg !272

cusan_warn252:                                    ; preds = %mem.cont222
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !273, !cusan_instrumented !14
  br label %mem.cont253, !dbg !273

cusan_warn283:                                    ; preds = %mem.cont253
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !276, !cusan_instrumented !14
  br label %mem.cont284, !dbg !276

cusan_warn314:                                    ; preds = %mem.cont284
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !277, !cusan_instrumented !14
  br label %mem.cont315, !dbg !277

cusan_warn345:                                    ; preds = %mem.cont315
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !279, !cusan_instrumented !14
  br label %mem.cont346, !dbg !279

cusan_warn376:                                    ; preds = %mem.cont346
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !282, !cusan_instrumented !14
  br label %mem.cont377, !dbg !282

cusan_warn407:                                    ; preds = %mem.cont377
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !285, !cusan_instrumented !14
  br label %mem.cont408, !dbg !285

cusan_warn438:                                    ; preds = %mem.cont408
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !288, !cusan_instrumented !14
  br label %mem.cont439, !dbg !288

cusan_warn469:                                    ; preds = %mem.cont439
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !294, !cusan_instrumented !14
  br label %mem.cont470, !dbg !294
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z8compresslPf(i64 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !297 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !299
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !299
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !299
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !299
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !299
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !299
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !299
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !299
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !299
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !299
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !299
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !299
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !299
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !299
  %3 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !299
  %4 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !299
  %5 = add i32 %4, %3, !dbg !299
  %6 = add i32 %cusan_tid_x, %5, !dbg !299
  %7 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !299
  %8 = mul i32 %cusan_blk_z, %7, !dbg !299
  %9 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !299
  %10 = add i32 %9, %8, !dbg !299
  %11 = add i32 %cusan_blk_x, %10, !dbg !299
  %12 = mul i32 %11, %blockSize, !dbg !299
  %13 = add i32 %6, %12, !dbg !299
  %cusan_epochIdx = urem i32 %13, 524288, !dbg !299
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !299
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !299
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !299
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !299
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !299
  %14 = add i64 %cusan_lowerV, 1, !dbg !299
  %cusan_isInvalidRight = icmp ugt i64 %14, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !299
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !299
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !299
  %cusan_isInvalid2 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !299
  br i1 %cusan_isInvalid2, label %cusan_warn, label %mem.cont, !dbg !299, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %2
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !299
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !299
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !299
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !299
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !301
  %17 = shl nsw i32 %15, 9, !dbg !303
  %18 = add nuw nsw i32 %17, %16, !dbg !304
  %19 = zext nneg i32 %18 to i64, !dbg !305
  %20 = icmp sgt i64 %0, %19, !dbg !306
  br i1 %20, label %21, label %53, !dbg !306

21:                                               ; preds = %mem.cont
  %22 = getelementptr inbounds nuw float, ptr %1, i64 %19, !dbg !307
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !307
  %cusan_gepPtrInt = ptrtoint ptr %22 to i64, !dbg !307
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !307
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !307
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !307
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !307
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !307
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !307
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !307
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !307
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !307
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !307
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !307
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !307
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !307
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !307
  %cusan_ptrInt = ptrtoint ptr %22 to i64, !dbg !307
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !307
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !307
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !307
  %cusan_isLocalShifted3 = lshr i64 %cusan_ptrInt, 48, !dbg !307
  %cusan_isLocal4 = and i64 %cusan_isLocalShifted3, 1, !dbg !307
  %cusan_dynOff5 = mul i64 %cusan_isLocal4, 8, !dbg !307
  %cusan_dynOff6 = add i64 %cusan_dynOff5, 41, !dbg !307
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !307
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !307
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !307
  %cusan_isLocali1 = trunc i64 %cusan_isLocal4 to i1, !dbg !307
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !307
  %cusan_tagPart7 = lshr i64 %cusan_ptrInt, %cusan_dynOff6, !dbg !307
  %cusan_tag8 = and i64 %cusan_tagPart7, 63, !dbg !307
  %cusan_alignMask = shl i64 8, %cusan_tag8, !dbg !307
  %cusan_alignMask9 = sub i64 %cusan_alignMask, 1, !dbg !307
  %cusan_alignMask10 = xor i64 %cusan_alignMask9, -1, !dbg !307
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask10, !dbg !307
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !307
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !307
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !307
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !307
  %cusan_isInvalid11 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !307
  %cusan_accessOff12 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !307
  %cusan_isInvalidLeft13 = icmp slt i64 %cusan_accessOff12, 8, !dbg !307
  %cusan_isInvalid14 = or i1 %cusan_isInvalid11, %cusan_isInvalidLeft13, !dbg !307
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid14, %cusan_isInvalidPtr, !dbg !307
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !307
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn15, label %mem.cont16, !dbg !307, !prof !19

mem.cont16:                                       ; preds = %cusan_warn15, %21
  %23 = load float, ptr %cusan_rawPtr, align 4, !dbg !307, !tbaa !28, !cusan_instrumented !14
  %24 = fcmp olt float %23, 0x3810000000000000, !dbg !308
  %25 = fmul float %23, 0x4160000000000000, !dbg !308
  %26 = select i1 %24, float %25, float %23, !dbg !308
  %27 = select i1 %24, float -2.300000e+01, float 0.000000e+00, !dbg !308
  %28 = bitcast float %26 to i32, !dbg !308
  %29 = add i32 %28, -1059760811, !dbg !308
  %30 = and i32 %29, -8388608, !dbg !308
  %31 = sub i32 %28, %30, !dbg !308
  %32 = bitcast i32 %31 to float, !dbg !308
  %33 = sitofp i32 %30 to float, !dbg !308
  %34 = tail call float @llvm.fma.f32(float %33, float 0x3E80000000000000, float %27), !dbg !308
  %35 = fadd float %32, -1.000000e+00, !dbg !308
  %36 = tail call float @llvm.fma.f32(float %35, float 0xBFC0AA04E0000000, float 0x3FC2073EC0000000), !dbg !308
  %37 = tail call float @llvm.fma.f32(float %36, float %35, float 0xBFBF19B980000000), !dbg !308
  %38 = tail call float @llvm.fma.f32(float %37, float %35, float 0x3FC1E52AA0000000), !dbg !308
  %39 = tail call float @llvm.fma.f32(float %38, float %35, float 0xBFC55B1720000000), !dbg !308
  %40 = tail call float @llvm.fma.f32(float %39, float %35, float 0x3FC99DA160000000), !dbg !308
  %41 = tail call float @llvm.fma.f32(float %40, float %35, float 0xBFCFFFE440000000), !dbg !308
  %42 = tail call float @llvm.fma.f32(float %41, float %35, float 0x3FD5554F00000000), !dbg !308
  %43 = tail call float @llvm.fma.f32(float %42, float %35, float -5.000000e-01), !dbg !308
  %44 = fmul float %35, %43, !dbg !308
  %45 = tail call float @llvm.fma.f32(float %44, float %35, float %35), !dbg !308
  %46 = tail call float @llvm.fma.f32(float %34, float 0x3FE62E4300000000, float %45), !dbg !308
  %47 = icmp ugt i32 %28, 2139095039, !dbg !308
  %48 = tail call float @llvm.fma.f32(float %26, float 0x7FF0000000000000, float 0x7FF0000000000000), !dbg !308
  %49 = select i1 %47, float %48, float %46, !dbg !308
  %50 = fcmp oeq float %26, 0.000000e+00, !dbg !308
  %51 = fmul contract float %49, 2.550000e+02, !dbg !313
  %52 = select i1 %50, float 0xFFF0000000000000, float %51, !dbg !308
  %cusan_ptrInt17 = ptrtoint ptr %cusan_newGEP to i64, !dbg !314
  %cusan_isInvalidPtr18 = icmp uge i64 %cusan_ptrInt17, -9223372036854775808, !dbg !314
  %cusan_rawPtrInt19 = and i64 %cusan_ptrInt17, -1152640029630136321, !dbg !314
  %cusan_rawPtr20 = inttoptr i64 %cusan_rawPtrInt19 to ptr, !dbg !314
  %cusan_isLocalShifted21 = lshr i64 %cusan_ptrInt17, 48, !dbg !314
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !314
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !314
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !314
  %cusan_ptrEpoch25 = lshr i64 %cusan_ptrInt17, 54, !dbg !314
  %cusan_ptrEpochCast26 = trunc i64 %cusan_ptrEpoch25 to i8, !dbg !314
  %cusan_isEpochInvalid27 = icmp ugt i8 %cusan_ptrEpochCast26, %cusan_epochRem, !dbg !314
  %cusan_isLocali128 = trunc i64 %cusan_isLocal22 to i1, !dbg !314
  %cusan_isEpochInvalidOrPtr29 = and i1 %cusan_isEpochInvalid27, %cusan_isLocali128, !dbg !314
  %cusan_tagPart30 = lshr i64 %cusan_ptrInt17, %cusan_dynOff24, !dbg !314
  %cusan_tag31 = and i64 %cusan_tagPart30, 63, !dbg !314
  %cusan_alignMask32 = shl i64 8, %cusan_tag31, !dbg !314
  %cusan_alignMask33 = sub i64 %cusan_alignMask32, 1, !dbg !314
  %cusan_alignMask34 = xor i64 %cusan_alignMask33, -1, !dbg !314
  %cusan_alignedPtrInt35 = and i64 %cusan_rawPtrInt19, %cusan_alignMask34, !dbg !314
  %cusan_alignedPtr36 = inttoptr i64 %cusan_alignedPtrInt35 to ptr, !dbg !314
  %cusan_exactSize37 = load i64, ptr %cusan_alignedPtr36, align 8, !dbg !314
  %cusan_bound38 = add i64 %cusan_rawPtrInt19, 4, !dbg !314
  %cusan_sizeBound39 = add i64 %cusan_alignedPtrInt35, %cusan_exactSize37, !dbg !314
  %cusan_isInvalid40 = icmp ugt i64 %cusan_bound38, %cusan_sizeBound39, !dbg !314
  %cusan_accessOff41 = sub i64 %cusan_rawPtrInt19, %cusan_alignedPtrInt35, !dbg !314
  %cusan_isInvalidLeft42 = icmp slt i64 %cusan_accessOff41, 8, !dbg !314
  %cusan_isInvalid43 = or i1 %cusan_isInvalid40, %cusan_isInvalidLeft42, !dbg !314
  %cusan_isInvalidFinal44 = or i1 %cusan_isInvalid43, %cusan_isInvalidPtr18, !dbg !314
  %cusan_isInvalidOrEpoch45 = or i1 %cusan_isInvalidFinal44, %cusan_isEpochInvalidOrPtr29, !dbg !314
  br i1 %cusan_isInvalidOrEpoch45, label %cusan_warn46, label %mem.cont47, !dbg !314, !prof !19

mem.cont47:                                       ; preds = %cusan_warn46, %mem.cont16
  store float %52, ptr %cusan_rawPtr20, align 4, !dbg !314, !tbaa !28, !cusan_instrumented !14
  br label %53, !dbg !315

53:                                               ; preds = %mem.cont47, %mem.cont
  ret void, !dbg !316

cusan_warn:                                       ; preds = %2
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !299, !cusan_instrumented !14
  br label %mem.cont, !dbg !299

cusan_warn15:                                     ; preds = %21
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !307, !cusan_instrumented !14
  br label %mem.cont16, !dbg !307

cusan_warn46:                                     ; preds = %mem.cont16
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !314, !cusan_instrumented !14
  br label %mem.cont47, !dbg !314
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.saturate.f(float) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rm.f(float, float, float) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.ftz.f(float) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #3

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #5 {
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
define void @cusan_dummy_warning() local_unnamed_addr #5 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #6

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { convergent nocallback nounwind }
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
!7 = !DIFile(filename: "main.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "extract", scope: !12, file: !12, line: 2, type: !13, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "./extract_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 6, column: 11, scope: !11)
!19 = !{!"branch_weights", i32 0, i32 1}
!20 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 7, column: 11, scope: !11)
!23 = !DILocation(line: 8, column: 14, scope: !11)
!24 = !DILocation(line: 8, column: 30, scope: !11)
!25 = !DILocation(line: 11, column: 5, scope: !11)
!26 = !DILocation(line: 11, column: 7, scope: !11)
!27 = !DILocation(line: 13, column: 17, scope: !11)
!28 = !{!29, !29, i64 0}
!29 = !{!"float", !30, i64 0}
!30 = !{!"omnipotent char", !31, i64 0}
!31 = !{!"Simple C++ TBAA"}
!32 = !DILocation(line: 13, column: 24, scope: !11)
!33 = !DILocation(line: 113, column: 43, scope: !34, inlinedAt: !36)
!34 = distinct !DISubprogram(name: "expf", scope: !35, file: !35, line: 113, type: !13, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!35 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!36 = distinct !DILocation(line: 52, column: 42, scope: !37, inlinedAt: !39)
!37 = distinct !DISubprogram(name: "exp", scope: !38, file: !38, line: 52, type: !13, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!38 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!39 = distinct !DILocation(line: 13, column: 13, scope: !11)
!40 = !DILocation(line: 13, column: 11, scope: !11)
!41 = !DILocation(line: 15, column: 2, scope: !11)
!42 = !DILocation(line: 17, column: 1, scope: !11)
!43 = distinct !DISubprogram(name: "prepare", scope: !44, file: !44, line: 2, type: !13, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!44 = !DIFile(filename: "./prepare_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!45 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !46)
!46 = distinct !DILocation(line: 8, column: 11, scope: !43)
!47 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !48)
!48 = distinct !DILocation(line: 9, column: 11, scope: !43)
!49 = !DILocation(line: 10, column: 14, scope: !43)
!50 = !DILocation(line: 10, column: 30, scope: !43)
!51 = !DILocation(line: 13, column: 5, scope: !43)
!52 = !DILocation(line: 13, column: 7, scope: !43)
!53 = !DILocation(line: 15, column: 16, scope: !43)
!54 = !DILocation(line: 15, column: 3, scope: !43)
!55 = !DILocation(line: 15, column: 14, scope: !43)
!56 = !DILocation(line: 16, column: 24, scope: !43)
!57 = !DILocation(line: 16, column: 3, scope: !43)
!58 = !DILocation(line: 16, column: 15, scope: !43)
!59 = !DILocation(line: 18, column: 2, scope: !43)
!60 = !DILocation(line: 20, column: 1, scope: !43)
!61 = distinct !DISubprogram(name: "reduce", scope: !62, file: !62, line: 2, type: !13, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!62 = !DIFile(filename: "./reduce_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!63 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !64)
!64 = distinct !DILocation(line: 9, column: 14, scope: !61)
!65 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !66)
!66 = distinct !DILocation(line: 10, column: 11, scope: !61)
!67 = !DILocation(line: 11, column: 14, scope: !61)
!68 = !DILocation(line: 11, column: 30, scope: !61)
!69 = !DILocation(line: 92, column: 3, scope: !70, inlinedAt: !71)
!70 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 92, type: !13, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!71 = distinct !DILocation(line: 12, column: 27, scope: !61)
!72 = !DILocation(line: 12, column: 36, scope: !61)
!73 = !DILocation(line: 12, column: 51, scope: !61)
!74 = !DILocation(line: 12, column: 25, scope: !61)
!75 = !DILocation(line: 23, column: 7, scope: !61)
!76 = !DILocation(line: 25, column: 16, scope: !61)
!77 = !DILocation(line: 25, column: 14, scope: !61)
!78 = !DILocation(line: 26, column: 17, scope: !61)
!79 = !DILocation(line: 26, column: 15, scope: !61)
!80 = !DILocation(line: 28, column: 2, scope: !61)
!81 = !DILocation(line: 31, column: 5, scope: !61)
!82 = !DILocation(line: 35, column: 8, scope: !61)
!83 = !DILocation(line: 39, column: 18, scope: !61)
!84 = !DILocation(line: 40, column: 18, scope: !61)
!85 = !DILocation(line: 40, column: 40, scope: !61)
!86 = !DILocation(line: 40, column: 31, scope: !61)
!87 = !DILocation(line: 40, column: 29, scope: !61)
!88 = !DILocation(line: 40, column: 16, scope: !61)
!89 = !DILocation(line: 41, column: 19, scope: !61)
!90 = !DILocation(line: 41, column: 33, scope: !61)
!91 = !DILocation(line: 41, column: 31, scope: !61)
!92 = !DILocation(line: 41, column: 17, scope: !61)
!93 = !DILocation(line: 42, column: 4, scope: !61)
!94 = !DILocation(line: 44, column: 4, scope: !61)
!95 = !DILocation(line: 47, column: 8, scope: !61)
!96 = !DILocation(line: 48, column: 38, scope: !61)
!97 = !DILocation(line: 48, column: 36, scope: !61)
!98 = !DILocation(line: 49, column: 39, scope: !61)
!99 = !DILocation(line: 49, column: 37, scope: !61)
!100 = !DILocation(line: 50, column: 3, scope: !61)
!101 = !DILocation(line: 55, column: 23, scope: !61)
!102 = !DILocation(line: 55, column: 9, scope: !61)
!103 = !DILocation(line: 76, column: 11, scope: !61)
!104 = !DILocation(line: 81, column: 14, scope: !61)
!105 = !DILocation(line: 81, column: 4, scope: !61)
!106 = !DILocation(line: 59, column: 19, scope: !61)
!107 = !DILocation(line: 60, column: 19, scope: !61)
!108 = !DILocation(line: 60, column: 41, scope: !61)
!109 = !DILocation(line: 60, column: 32, scope: !61)
!110 = !DILocation(line: 60, column: 30, scope: !61)
!111 = !DILocation(line: 60, column: 17, scope: !61)
!112 = !DILocation(line: 61, column: 20, scope: !61)
!113 = !DILocation(line: 61, column: 34, scope: !61)
!114 = !DILocation(line: 61, column: 32, scope: !61)
!115 = !DILocation(line: 61, column: 18, scope: !61)
!116 = !DILocation(line: 62, column: 5, scope: !61)
!117 = !DILocation(line: 64, column: 5, scope: !61)
!118 = !DILocation(line: 67, column: 9, scope: !61)
!119 = !DILocation(line: 68, column: 39, scope: !61)
!120 = !DILocation(line: 68, column: 37, scope: !61)
!121 = !DILocation(line: 69, column: 40, scope: !61)
!122 = !DILocation(line: 69, column: 38, scope: !61)
!123 = !DILocation(line: 70, column: 4, scope: !61)
!124 = !DILocation(line: 83, column: 19, scope: !61)
!125 = !DILocation(line: 83, column: 24, scope: !61)
!126 = !DILocation(line: 84, column: 19, scope: !61)
!127 = !DILocation(line: 84, column: 43, scope: !61)
!128 = !DILocation(line: 84, column: 41, scope: !61)
!129 = !DILocation(line: 84, column: 32, scope: !61)
!130 = !DILocation(line: 84, column: 30, scope: !61)
!131 = !DILocation(line: 84, column: 17, scope: !61)
!132 = !DILocation(line: 85, column: 20, scope: !61)
!133 = !DILocation(line: 85, column: 34, scope: !61)
!134 = !DILocation(line: 85, column: 32, scope: !61)
!135 = !DILocation(line: 85, column: 18, scope: !61)
!136 = !DILocation(line: 86, column: 5, scope: !61)
!137 = !DILocation(line: 88, column: 5, scope: !61)
!138 = !DILocation(line: 81, column: 23, scope: !61)
!139 = distinct !{!139, !105, !140, !141}
!140 = !DILocation(line: 89, column: 4, scope: !61)
!141 = !{!"llvm.loop.mustprogress"}
!142 = !DILocation(line: 91, column: 14, scope: !61)
!143 = !DILocation(line: 91, column: 9, scope: !61)
!144 = !DILocation(line: 93, column: 36, scope: !61)
!145 = !DILocation(line: 93, column: 5, scope: !61)
!146 = !DILocation(line: 98, column: 39, scope: !61)
!147 = !DILocation(line: 99, column: 40, scope: !61)
!148 = !DILocation(line: 93, column: 30, scope: !61)
!149 = !DILocation(line: 94, column: 32, scope: !61)
!150 = !DILocation(line: 94, column: 19, scope: !61)
!151 = !DILocation(line: 94, column: 30, scope: !61)
!152 = !DILocation(line: 95, column: 34, scope: !61)
!153 = !DILocation(line: 95, column: 32, scope: !61)
!154 = !DILocation(line: 93, column: 62, scope: !61)
!155 = distinct !{!155, !145, !156, !141}
!156 = !DILocation(line: 96, column: 5, scope: !61)
!157 = !DILocation(line: 94, scope: !61)
!158 = !DILocation(line: 95, scope: !61)
!159 = !DILocation(line: 98, column: 14, scope: !61)
!160 = !DILocation(line: 98, column: 20, scope: !61)
!161 = !DILocation(line: 98, column: 5, scope: !61)
!162 = !DILocation(line: 98, column: 37, scope: !61)
!163 = !DILocation(line: 99, column: 5, scope: !61)
!164 = !DILocation(line: 99, column: 38, scope: !61)
!165 = !DILocation(line: 100, column: 4, scope: !61)
!166 = !DILocation(line: 104, column: 1, scope: !61)
!167 = distinct !DISubprogram(name: "srad", scope: !168, file: !168, line: 4, type: !13, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!168 = !DIFile(filename: "./srad_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!169 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !170)
!170 = distinct !DILocation(line: 21, column: 14, scope: !167)
!171 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !172)
!172 = distinct !DILocation(line: 22, column: 11, scope: !167)
!173 = !DILocation(line: 23, column: 13, scope: !167)
!174 = !DILocation(line: 23, column: 28, scope: !167)
!175 = !DILocation(line: 41, column: 5, scope: !167)
!176 = !DILocation(line: 41, column: 7, scope: !167)
!177 = !DILocation(line: 34, column: 11, scope: !167)
!178 = !DILocation(line: 35, column: 15, scope: !167)
!179 = !DILocation(line: 34, column: 15, scope: !167)
!180 = !DILocation(line: 36, column: 19, scope: !167)
!181 = !DILocation(line: 0, scope: !167)
!182 = !DILocation(line: 44, column: 10, scope: !167)
!183 = !DILocation(line: 47, column: 18, scope: !167)
!184 = !{!185, !185, i64 0}
!185 = !{!"int", !30, i64 0}
!186 = !DILocation(line: 47, column: 34, scope: !167)
!187 = !DILocation(line: 47, column: 28, scope: !167)
!188 = !DILocation(line: 47, column: 14, scope: !167)
!189 = !DILocation(line: 47, column: 40, scope: !167)
!190 = !DILocation(line: 48, column: 18, scope: !167)
!191 = !DILocation(line: 48, column: 28, scope: !167)
!192 = !DILocation(line: 48, column: 14, scope: !167)
!193 = !DILocation(line: 48, column: 40, scope: !167)
!194 = !DILocation(line: 49, column: 29, scope: !167)
!195 = !DILocation(line: 49, column: 28, scope: !167)
!196 = !DILocation(line: 49, column: 22, scope: !167)
!197 = !DILocation(line: 49, column: 14, scope: !167)
!198 = !DILocation(line: 49, column: 40, scope: !167)
!199 = !DILocation(line: 50, column: 29, scope: !167)
!200 = !DILocation(line: 50, column: 28, scope: !167)
!201 = !DILocation(line: 50, column: 22, scope: !167)
!202 = !DILocation(line: 50, column: 14, scope: !167)
!203 = !DILocation(line: 50, column: 40, scope: !167)
!204 = !DILocation(line: 53, column: 19, scope: !167)
!205 = !DILocation(line: 53, column: 39, scope: !167)
!206 = !DILocation(line: 53, column: 29, scope: !167)
!207 = !DILocation(line: 53, column: 59, scope: !167)
!208 = !DILocation(line: 53, column: 49, scope: !167)
!209 = !DILocation(line: 53, column: 79, scope: !167)
!210 = !DILocation(line: 53, column: 69, scope: !167)
!211 = !DILocation(line: 53, column: 97, scope: !167)
!212 = !DILocation(line: 53, column: 90, scope: !167)
!213 = !DILocation(line: 56, column: 19, scope: !167)
!214 = !DILocation(line: 56, column: 30, scope: !167)
!215 = !DILocation(line: 56, column: 41, scope: !167)
!216 = !DILocation(line: 56, column: 53, scope: !167)
!217 = !DILocation(line: 59, column: 17, scope: !167)
!218 = !DILocation(line: 59, column: 16, scope: !167)
!219 = !DILocation(line: 59, column: 41, scope: !167)
!220 = !DILocation(line: 59, column: 37, scope: !167)
!221 = !DILocation(line: 59, column: 36, scope: !167)
!222 = !DILocation(line: 59, column: 23, scope: !167)
!223 = !DILocation(line: 59, column: 12, scope: !167)
!224 = !DILocation(line: 60, column: 22, scope: !167)
!225 = !DILocation(line: 60, column: 21, scope: !167)
!226 = !DILocation(line: 60, column: 14, scope: !167)
!227 = !DILocation(line: 60, column: 12, scope: !167)
!228 = !DILocation(line: 61, column: 24, scope: !167)
!229 = !DILocation(line: 61, column: 17, scope: !167)
!230 = !DILocation(line: 64, column: 18, scope: !167)
!231 = !DILocation(line: 64, column: 43, scope: !167)
!232 = !DILocation(line: 64, column: 39, scope: !167)
!233 = !DILocation(line: 64, column: 28, scope: !167)
!234 = !DILocation(line: 65, column: 24, scope: !167)
!235 = !DILocation(line: 65, column: 23, scope: !167)
!236 = !DILocation(line: 65, column: 17, scope: !167)
!237 = !DILocation(line: 65, column: 13, scope: !167)
!238 = !DILocation(line: 68, column: 15, scope: !167)
!239 = !DILocation(line: 71, column: 20, scope: !167)
!240 = !DILocation(line: 73, column: 3, scope: !167)
!241 = !DILocation(line: 76, column: 3, scope: !167)
!242 = !DILocation(line: 76, column: 12, scope: !167)
!243 = !DILocation(line: 77, column: 3, scope: !167)
!244 = !DILocation(line: 77, column: 12, scope: !167)
!245 = !DILocation(line: 78, column: 3, scope: !167)
!246 = !DILocation(line: 78, column: 12, scope: !167)
!247 = !DILocation(line: 79, column: 3, scope: !167)
!248 = !DILocation(line: 79, column: 12, scope: !167)
!249 = !DILocation(line: 80, column: 3, scope: !167)
!250 = !DILocation(line: 80, column: 11, scope: !167)
!251 = !DILocation(line: 82, column: 2, scope: !167)
!252 = !DILocation(line: 84, column: 1, scope: !167)
!253 = distinct !DISubprogram(name: "srad2", scope: !254, file: !254, line: 4, type: !13, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!254 = !DIFile(filename: "./srad2_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!255 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !256)
!256 = distinct !DILocation(line: 20, column: 14, scope: !253)
!257 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !258)
!258 = distinct !DILocation(line: 21, column: 11, scope: !253)
!259 = !DILocation(line: 22, column: 13, scope: !253)
!260 = !DILocation(line: 22, column: 28, scope: !253)
!261 = !DILocation(line: 38, column: 5, scope: !253)
!262 = !DILocation(line: 38, column: 7, scope: !253)
!263 = !DILocation(line: 31, column: 11, scope: !253)
!264 = !DILocation(line: 32, column: 15, scope: !253)
!265 = !DILocation(line: 31, column: 15, scope: !253)
!266 = !DILocation(line: 33, column: 19, scope: !253)
!267 = !DILocation(line: 0, scope: !253)
!268 = !DILocation(line: 41, column: 10, scope: !253)
!269 = !DILocation(line: 42, column: 14, scope: !253)
!270 = !DILocation(line: 42, column: 30, scope: !253)
!271 = !DILocation(line: 42, column: 24, scope: !253)
!272 = !DILocation(line: 42, column: 10, scope: !253)
!273 = !DILocation(line: 44, column: 27, scope: !253)
!274 = !DILocation(line: 44, column: 25, scope: !253)
!275 = !DILocation(line: 44, column: 18, scope: !253)
!276 = !DILocation(line: 44, column: 10, scope: !253)
!277 = !DILocation(line: 47, column: 14, scope: !253)
!278 = !DILocation(line: 47, column: 13, scope: !253)
!279 = !DILocation(line: 47, column: 30, scope: !253)
!280 = !DILocation(line: 47, column: 29, scope: !253)
!281 = !DILocation(line: 47, column: 23, scope: !253)
!282 = !DILocation(line: 47, column: 46, scope: !253)
!283 = !DILocation(line: 47, column: 45, scope: !253)
!284 = !DILocation(line: 47, column: 39, scope: !253)
!285 = !DILocation(line: 47, column: 62, scope: !253)
!286 = !DILocation(line: 47, column: 61, scope: !253)
!287 = !DILocation(line: 47, column: 55, scope: !253)
!288 = !DILocation(line: 50, column: 13, scope: !253)
!289 = !DILocation(line: 50, column: 28, scope: !253)
!290 = !DILocation(line: 50, column: 27, scope: !253)
!291 = !DILocation(line: 50, column: 37, scope: !253)
!292 = !DILocation(line: 50, column: 36, scope: !253)
!293 = !DILocation(line: 50, column: 21, scope: !253)
!294 = !DILocation(line: 50, column: 11, scope: !253)
!295 = !DILocation(line: 52, column: 2, scope: !253)
!296 = !DILocation(line: 54, column: 1, scope: !253)
!297 = distinct !DISubprogram(name: "compress", scope: !298, file: !298, line: 2, type: !13, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!298 = !DIFile(filename: "./compress_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!299 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !300)
!300 = distinct !DILocation(line: 6, column: 11, scope: !297)
!301 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !302)
!302 = distinct !DILocation(line: 7, column: 11, scope: !297)
!303 = !DILocation(line: 8, column: 14, scope: !297)
!304 = !DILocation(line: 8, column: 30, scope: !297)
!305 = !DILocation(line: 11, column: 5, scope: !297)
!306 = !DILocation(line: 11, column: 7, scope: !297)
!307 = !DILocation(line: 13, column: 17, scope: !297)
!308 = !DILocation(line: 187, column: 10, scope: !309, inlinedAt: !310)
!309 = distinct !DISubprogram(name: "logf", scope: !35, file: !35, line: 186, type: !13, scopeLine: 186, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!310 = distinct !DILocation(line: 158, column: 42, scope: !311, inlinedAt: !312)
!311 = distinct !DISubprogram(name: "log", scope: !38, file: !38, line: 158, type: !13, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!312 = distinct !DILocation(line: 13, column: 13, scope: !297)
!313 = !DILocation(line: 13, column: 25, scope: !297)
!314 = !DILocation(line: 13, column: 11, scope: !297)
!315 = !DILocation(line: 15, column: 2, scope: !297)
!316 = !DILocation(line: 17, column: 1, scope: !297)
