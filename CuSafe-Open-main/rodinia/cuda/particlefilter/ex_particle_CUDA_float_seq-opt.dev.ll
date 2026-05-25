; ModuleID = 'ex_particle_CUDA_float_seq.dev.ll'
source_filename = "ex_particle_CUDA_float_seq.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ24normalize_weights_kernelPdiS_S_S_PiE2u1 = internal unnamed_addr addrspace(3) global double undef, align 8
@_ZZ24normalize_weights_kernelPdiS_S_S_PiE10sumWeights = internal unnamed_addr addrspace(3) global double undef, align 8
@_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer = internal unnamed_addr addrspace(3) global [512 x double] undef, align 8
@__cudart_i2opi_d = internal unnamed_addr addrspace(1) constant [18 x i64] [i64 7780917995555872008, i64 4397547296490951402, i64 8441921394348257659, i64 5712322887342352941, i64 7869616827067468215, i64 -1211730484530615009, i64 2303758334597371919, i64 -7168499653074671557, i64 4148332274289687028, i64 -1613291254968254911, i64 -1692731182770600828, i64 -135693905287338178, i64 452944820249399836, i64 -5249950069107600672, i64 -121206125134887583, i64 -2638381946312093631, i64 -277156292786332224, i64 -6703182060581546711], align 8
@__cudart_sin_cos_coeffs = internal unnamed_addr addrspace(1) constant [16 x double] [double 0x3DE5DB65F9785EBA, double 0xBE5AE5F12CB0D246, double 0x3EC71DE369ACE392, double 0xBF2A01A019DB62A1, double 0x3F81111111110818, double 0xBFC5555555555554, double 0.000000e+00, double 0.000000e+00, double 0xBDA8FF8320FD8164, double 0x3E21EEA7C1EF8528, double 0xBE927E4F8E06E6D9, double 0x3EFA01A019DDBCE9, double 0xBF56C16C16C15D47, double 0x3FA5555555555551, double -5.000000e-01, double 1.000000e+00], align 8
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local noundef double @_Z17calcLikelihoodSumPhPiii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !11 {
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
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %7 = add i32 %6, %5, !dbg !14
  %8 = add i32 %cusan_tid_x, %7, !dbg !14
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %10 = mul i32 %cusan_blk_z, %9, !dbg !14
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %12 = add i32 %11, %10, !dbg !14
  %13 = add i32 %cusan_blk_x, %12, !dbg !14
  %14 = mul i32 %13, %blockSize, !dbg !14
  %15 = add i32 %8, %14, !dbg !14
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %16 = icmp sgt i32 %2, 0, !dbg !14
  br i1 %16, label %17, label %.loopexit, !dbg !15

17:                                               ; preds = %4
  %18 = mul nsw i32 %3, %2
  br label %19, !dbg !15

19:                                               ; preds = %mem.cont58, %17
  %20 = phi i32 [ 0, %17 ], [ %39, %mem.cont58 ]
  %21 = phi double [ 0.000000e+00, %17 ], [ %38, %mem.cont58 ]
  %22 = add nsw i32 %20, %18, !dbg !16
  %23 = sext i32 %22 to i64, !dbg !17
  %24 = getelementptr inbounds i32, ptr %1, i64 %23, !dbg !17
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !17
  %cusan_gepPtrInt = ptrtoint ptr %24 to i64, !dbg !17
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 47, !dbg !17
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !17
  %cusan_dynOff = mul i64 %cusan_isLocal, 7, !dbg !17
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
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152780767118491649, !dbg !17
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !17
  %cusan_isLocalShifted18 = lshr i64 %cusan_ptrInt, 47, !dbg !17
  %cusan_isLocal19 = and i64 %cusan_isLocalShifted18, 1, !dbg !17
  %cusan_dynOff20 = mul i64 %cusan_isLocal19, 7, !dbg !17
  %cusan_dynOff21 = add i64 %cusan_dynOff20, 41, !dbg !17
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !17
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !17
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !17
  %cusan_isLocali1 = trunc i64 %cusan_isLocal19 to i1, !dbg !17
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !17
  %cusan_tagPart22 = lshr i64 %cusan_ptrInt, %cusan_dynOff21, !dbg !17
  %cusan_tag23 = and i64 %cusan_tagPart22, 63, !dbg !17
  %cusan_alignMask = shl i64 8, %cusan_tag23, !dbg !17
  %cusan_alignMask24 = sub i64 %cusan_alignMask, 1, !dbg !17
  %cusan_alignMask25 = xor i64 %cusan_alignMask24, -1, !dbg !17
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask25, !dbg !17
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !17
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !17
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !17
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !17
  %cusan_isInvalid26 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !17
  %cusan_accessOff = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !17
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 8, !dbg !17
  %cusan_isInvalid27 = or i1 %cusan_isInvalid26, %cusan_isInvalidLeft, !dbg !17
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid27, %cusan_isInvalidPtr, !dbg !17
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !17
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn, label %mem.cont, !dbg !17, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %19
  %25 = load i32, ptr %cusan_rawPtr, align 4, !dbg !17, !tbaa !19, !cusan_instrumented !13
  %26 = sext i32 %25 to i64, !dbg !23
  %27 = getelementptr inbounds i8, ptr %0, i64 %26, !dbg !23
  %cusan_origPtrInt2 = ptrtoint ptr %0 to i64, !dbg !23
  %cusan_gepPtrInt3 = ptrtoint ptr %27 to i64, !dbg !23
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 47, !dbg !23
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !23
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 7, !dbg !23
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !23
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !23
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !23
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !23
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !23
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !23
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !23
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !23
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !23
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !23
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !23
  %cusan_ptrInt28 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !23
  %cusan_isInvalidPtr29 = icmp uge i64 %cusan_ptrInt28, -9223372036854775808, !dbg !23
  %cusan_rawPtrInt30 = and i64 %cusan_ptrInt28, -1152780767118491649, !dbg !23
  %cusan_rawPtr31 = inttoptr i64 %cusan_rawPtrInt30 to ptr, !dbg !23
  %cusan_isLocalShifted32 = lshr i64 %cusan_ptrInt28, 47, !dbg !23
  %cusan_isLocal33 = and i64 %cusan_isLocalShifted32, 1, !dbg !23
  %cusan_dynOff34 = mul i64 %cusan_isLocal33, 7, !dbg !23
  %cusan_dynOff35 = add i64 %cusan_dynOff34, 41, !dbg !23
  %cusan_ptrEpoch36 = lshr i64 %cusan_ptrInt28, 54, !dbg !23
  %cusan_ptrEpochCast37 = trunc i64 %cusan_ptrEpoch36 to i8, !dbg !23
  %cusan_isEpochInvalid38 = icmp ugt i8 %cusan_ptrEpochCast37, %cusan_epochRem, !dbg !23
  %cusan_isLocali139 = trunc i64 %cusan_isLocal33 to i1, !dbg !23
  %cusan_isEpochInvalidOrPtr40 = and i1 %cusan_isEpochInvalid38, %cusan_isLocali139, !dbg !23
  %cusan_tagPart41 = lshr i64 %cusan_ptrInt28, %cusan_dynOff35, !dbg !23
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !23
  %cusan_alignMask43 = shl i64 8, %cusan_tag42, !dbg !23
  %cusan_alignMask44 = sub i64 %cusan_alignMask43, 1, !dbg !23
  %cusan_alignMask45 = xor i64 %cusan_alignMask44, -1, !dbg !23
  %cusan_alignedPtrInt46 = and i64 %cusan_rawPtrInt30, %cusan_alignMask45, !dbg !23
  %cusan_alignedPtr47 = inttoptr i64 %cusan_alignedPtrInt46 to ptr, !dbg !23
  %cusan_exactSize48 = load i64, ptr %cusan_alignedPtr47, align 8, !dbg !23
  %cusan_bound49 = add i64 %cusan_rawPtrInt30, 1, !dbg !23
  %cusan_sizeBound50 = add i64 %cusan_alignedPtrInt46, %cusan_exactSize48, !dbg !23
  %cusan_isInvalid51 = icmp ugt i64 %cusan_bound49, %cusan_sizeBound50, !dbg !23
  %cusan_accessOff52 = sub i64 %cusan_rawPtrInt30, %cusan_alignedPtrInt46, !dbg !23
  %cusan_isInvalidLeft53 = icmp slt i64 %cusan_accessOff52, 8, !dbg !23
  %cusan_isInvalid54 = or i1 %cusan_isInvalid51, %cusan_isInvalidLeft53, !dbg !23
  %cusan_isInvalidFinal55 = or i1 %cusan_isInvalid54, %cusan_isInvalidPtr29, !dbg !23
  %cusan_isInvalidOrEpoch56 = or i1 %cusan_isInvalidFinal55, %cusan_isEpochInvalidOrPtr40, !dbg !23
  br i1 %cusan_isInvalidOrEpoch56, label %cusan_warn57, label %mem.cont58, !dbg !23, !prof !18

mem.cont58:                                       ; preds = %cusan_warn57, %mem.cont
  %28 = load i8, ptr %cusan_rawPtr31, align 1, !dbg !23, !tbaa !24, !cusan_instrumented !13
  %29 = zext i8 %28 to i32, !dbg !23
  %30 = add nsw i32 %29, -100, !dbg !25
  %31 = sitofp i32 %30 to double, !dbg !26
  %32 = fmul double %31, %31, !dbg !27
  %33 = add nsw i32 %29, -228, !dbg !34
  %34 = sitofp i32 %33 to double, !dbg !35
  %35 = fmul double %34, %34, !dbg !36
  %36 = fsub contract double %32, %35, !dbg !39
  %37 = fdiv contract double %36, 5.000000e+01, !dbg !40
  %38 = fadd contract double %21, %37, !dbg !41
  %39 = add nuw nsw i32 %20, 1, !dbg !42
  %40 = icmp eq i32 %39, %2, !dbg !14
  br i1 %40, label %.loopexit.loopexit, label %19, !dbg !15, !llvm.loop !43

.loopexit.loopexit:                               ; preds = %mem.cont58
  br label %.loopexit, !dbg !46

.loopexit:                                        ; preds = %.loopexit.loopexit, %4
  %41 = phi double [ 0.000000e+00, %4 ], [ %38, %.loopexit.loopexit ], !dbg !47
  ret double %41, !dbg !46

cusan_warn:                                       ; preds = %19
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !17, !cusan_instrumented !13
  br label %mem.cont, !dbg !17

cusan_warn57:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !23, !cusan_instrumented !13
  br label %mem.cont58, !dbg !23
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @_Z7cdfCalcPdS_i(ptr noundef writeonly captures(none) initializes((0, 8)) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #1 !dbg !48 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !49
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !49
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !49
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !49
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !49
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !49
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !49
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !49
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !49
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !49
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !49
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !49
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !49
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !49
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !49
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !49
  %6 = add i32 %5, %4, !dbg !49
  %7 = add i32 %cusan_tid_x, %6, !dbg !49
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !49
  %9 = mul i32 %cusan_blk_z, %8, !dbg !49
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !49
  %11 = add i32 %10, %9, !dbg !49
  %12 = add i32 %cusan_blk_x, %11, !dbg !49
  %13 = mul i32 %12, %blockSize, !dbg !49
  %14 = add i32 %7, %13, !dbg !49
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !49
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !49
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !49
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !49
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !49
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !49
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !49
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !49
  %cusan_ptrInt = ptrtoint ptr %1 to i64, !dbg !49
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !49
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152780767118491649, !dbg !49
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !49
  %cusan_isLocalShifted152 = lshr i64 %cusan_ptrInt, 47, !dbg !49
  %cusan_isLocal153 = and i64 %cusan_isLocalShifted152, 1, !dbg !49
  %cusan_dynOff154 = mul i64 %cusan_isLocal153, 7, !dbg !49
  %cusan_dynOff155 = add i64 %cusan_dynOff154, 41, !dbg !49
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !49
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !49
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !49
  %cusan_isLocali1 = trunc i64 %cusan_isLocal153 to i1, !dbg !49
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !49
  %cusan_tagPart156 = lshr i64 %cusan_ptrInt, %cusan_dynOff155, !dbg !49
  %cusan_tag157 = and i64 %cusan_tagPart156, 63, !dbg !49
  %cusan_alignMask = shl i64 8, %cusan_tag157, !dbg !49
  %cusan_alignMask158 = sub i64 %cusan_alignMask, 1, !dbg !49
  %cusan_alignMask159 = xor i64 %cusan_alignMask158, -1, !dbg !49
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask159, !dbg !49
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !49
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !49
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !49
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !49
  %cusan_isInvalid160 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !49
  %cusan_accessOff = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !49
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 8, !dbg !49
  %cusan_isInvalid161 = or i1 %cusan_isInvalid160, %cusan_isInvalidLeft, !dbg !49
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid161, %cusan_isInvalidPtr, !dbg !49
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !49
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn, label %mem.cont, !dbg !49, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  %15 = load double, ptr %cusan_rawPtr, align 8, !dbg !49, !tbaa !50, !cusan_instrumented !13
  %cusan_ptrInt162 = ptrtoint ptr %0 to i64, !dbg !52
  %cusan_isInvalidPtr163 = icmp uge i64 %cusan_ptrInt162, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt164 = and i64 %cusan_ptrInt162, -1152780767118491649, !dbg !52
  %cusan_rawPtr165 = inttoptr i64 %cusan_rawPtrInt164 to ptr, !dbg !52
  %cusan_isLocalShifted166 = lshr i64 %cusan_ptrInt162, 47, !dbg !52
  %cusan_isLocal167 = and i64 %cusan_isLocalShifted166, 1, !dbg !52
  %cusan_dynOff168 = mul i64 %cusan_isLocal167, 7, !dbg !52
  %cusan_dynOff169 = add i64 %cusan_dynOff168, 41, !dbg !52
  %cusan_ptrEpoch170 = lshr i64 %cusan_ptrInt162, 54, !dbg !52
  %cusan_ptrEpochCast171 = trunc i64 %cusan_ptrEpoch170 to i8, !dbg !52
  %cusan_isEpochInvalid172 = icmp ugt i8 %cusan_ptrEpochCast171, %cusan_epochRem, !dbg !52
  %cusan_isLocali1173 = trunc i64 %cusan_isLocal167 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr174 = and i1 %cusan_isEpochInvalid172, %cusan_isLocali1173, !dbg !52
  %cusan_tagPart175 = lshr i64 %cusan_ptrInt162, %cusan_dynOff169, !dbg !52
  %cusan_tag176 = and i64 %cusan_tagPart175, 63, !dbg !52
  %cusan_alignMask177 = shl i64 8, %cusan_tag176, !dbg !52
  %cusan_alignMask178 = sub i64 %cusan_alignMask177, 1, !dbg !52
  %cusan_alignMask179 = xor i64 %cusan_alignMask178, -1, !dbg !52
  %cusan_alignedPtrInt180 = and i64 %cusan_rawPtrInt164, %cusan_alignMask179, !dbg !52
  %cusan_alignedPtr181 = inttoptr i64 %cusan_alignedPtrInt180 to ptr, !dbg !52
  %cusan_exactSize182 = load i64, ptr %cusan_alignedPtr181, align 8, !dbg !52
  %cusan_bound183 = add i64 %cusan_rawPtrInt164, 8, !dbg !52
  %cusan_sizeBound184 = add i64 %cusan_alignedPtrInt180, %cusan_exactSize182, !dbg !52
  %cusan_isInvalid185 = icmp ugt i64 %cusan_bound183, %cusan_sizeBound184, !dbg !52
  %cusan_accessOff186 = sub i64 %cusan_rawPtrInt164, %cusan_alignedPtrInt180, !dbg !52
  %cusan_isInvalidLeft187 = icmp slt i64 %cusan_accessOff186, 8, !dbg !52
  %cusan_isInvalid188 = or i1 %cusan_isInvalid185, %cusan_isInvalidLeft187, !dbg !52
  %cusan_isInvalidFinal189 = or i1 %cusan_isInvalid188, %cusan_isInvalidPtr163, !dbg !52
  %cusan_isInvalidOrEpoch190 = or i1 %cusan_isInvalidFinal189, %cusan_isEpochInvalidOrPtr174, !dbg !52
  br i1 %cusan_isInvalidOrEpoch190, label %cusan_warn191, label %mem.cont192, !dbg !52, !prof !18

mem.cont192:                                      ; preds = %cusan_warn191, %mem.cont
  store double %15, ptr %cusan_rawPtr165, align 8, !dbg !52, !tbaa !50, !cusan_instrumented !13
  %16 = icmp sgt i32 %2, 1, !dbg !53
  br i1 %16, label %17, label %.loopexit, !dbg !54

17:                                               ; preds = %mem.cont192
  %18 = add nsw i32 %2, -1, !dbg !54
  %19 = add nsw i32 %2, -2, !dbg !54
  %20 = and i32 %18, 3, !dbg !54
  %21 = icmp ult i32 %19, 3, !dbg !54
  br i1 %21, label %.loopexit1, label %22, !dbg !54

22:                                               ; preds = %17
  %23 = and i32 %18, -4, !dbg !54
  br label %24, !dbg !54

24:                                               ; preds = %mem.cont278, %22
  %25 = phi double [ %15, %22 ], [ %50, %mem.cont278 ], !dbg !55
  %26 = phi i32 [ 1, %22 ], [ %51, %mem.cont278 ]
  %27 = phi i32 [ 0, %22 ], [ %52, %mem.cont278 ]
  %28 = zext nneg i32 %26 to i64, !dbg !56
  %29 = getelementptr inbounds nuw double, ptr %1, i64 %28, !dbg !56
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !56
  %cusan_gepPtrInt = ptrtoint ptr %29 to i64, !dbg !56
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 47, !dbg !56
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !56
  %cusan_dynOff = mul i64 %cusan_isLocal, 7, !dbg !56
  %cusan_dynOff7 = add i64 %cusan_dynOff, 41, !dbg !56
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff7, !dbg !56
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !56
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !56
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !56
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !56
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !56
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !56
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !56
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !56
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !56
  %cusan_ptrInt193 = ptrtoint ptr %cusan_newGEP to i64, !dbg !56
  %cusan_isInvalidPtr194 = icmp uge i64 %cusan_ptrInt193, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt195 = and i64 %cusan_ptrInt193, -1152780767118491649, !dbg !56
  %cusan_rawPtr196 = inttoptr i64 %cusan_rawPtrInt195 to ptr, !dbg !56
  %30 = load double, ptr %cusan_rawPtr196, align 8, !dbg !56, !tbaa !50
  %31 = getelementptr double, ptr %0, i64 %28, !dbg !55
  %cusan_origPtrInt8 = ptrtoint ptr %0 to i64, !dbg !57
  %cusan_gepPtrInt9 = ptrtoint ptr %31 to i64, !dbg !57
  %cusan_isLocalShifted10 = lshr i64 %cusan_origPtrInt8, 47, !dbg !57
  %cusan_isLocal11 = and i64 %cusan_isLocalShifted10, 1, !dbg !57
  %cusan_dynOff12 = mul i64 %cusan_isLocal11, 7, !dbg !57
  %cusan_dynOff13 = add i64 %cusan_dynOff12, 41, !dbg !57
  %cusan_tagPart14 = lshr i64 %cusan_origPtrInt8, %cusan_dynOff13, !dbg !57
  %cusan_tag15 = and i64 %cusan_tagPart14, 63, !dbg !57
  %cusan_shiftBaseSize16 = add i64 %cusan_tag15, 3, !dbg !57
  %cusan_leastBits17 = xor i64 %cusan_origPtrInt8, %cusan_gepPtrInt9, !dbg !57
  %cusan_isInvalid18 = lshr i64 %cusan_leastBits17, %cusan_shiftBaseSize16, !dbg !57
  %cusan_isInvalidCmp19 = icmp ugt i64 %cusan_isInvalid18, 0, !dbg !57
  %cusan_isInvalidZExt20 = zext i1 %cusan_isInvalidCmp19 to i64, !dbg !57
  %cusan_isInvalidShifted21 = shl i64 %cusan_isInvalidZExt20, 63, !dbg !57
  %cusan_newGEPInt22 = or i64 %cusan_gepPtrInt9, %cusan_isInvalidShifted21, !dbg !57
  %cusan_newGEP23 = inttoptr i64 %cusan_newGEPInt22 to ptr, !dbg !57
  %32 = fadd contract double %25, %30, !dbg !57
  %cusan_ptrInt197 = ptrtoint ptr %cusan_newGEP23 to i64, !dbg !58
  %cusan_isInvalidPtr198 = icmp uge i64 %cusan_ptrInt197, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt199 = and i64 %cusan_ptrInt197, -1152780767118491649, !dbg !58
  %cusan_rawPtr200 = inttoptr i64 %cusan_rawPtrInt199 to ptr, !dbg !58
  store double %32, ptr %cusan_rawPtr200, align 8, !dbg !58, !tbaa !50
  %33 = add nuw nsw i32 %26, 1, !dbg !59
  %34 = zext nneg i32 %33 to i64, !dbg !56
  %35 = getelementptr inbounds nuw double, ptr %1, i64 %34, !dbg !56
  %cusan_origPtrInt24 = ptrtoint ptr %1 to i64, !dbg !56
  %cusan_gepPtrInt25 = ptrtoint ptr %35 to i64, !dbg !56
  %cusan_isLocalShifted26 = lshr i64 %cusan_origPtrInt24, 47, !dbg !56
  %cusan_isLocal27 = and i64 %cusan_isLocalShifted26, 1, !dbg !56
  %cusan_dynOff28 = mul i64 %cusan_isLocal27, 7, !dbg !56
  %cusan_dynOff29 = add i64 %cusan_dynOff28, 41, !dbg !56
  %cusan_tagPart30 = lshr i64 %cusan_origPtrInt24, %cusan_dynOff29, !dbg !56
  %cusan_tag31 = and i64 %cusan_tagPart30, 63, !dbg !56
  %cusan_shiftBaseSize32 = add i64 %cusan_tag31, 3, !dbg !56
  %cusan_leastBits33 = xor i64 %cusan_origPtrInt24, %cusan_gepPtrInt25, !dbg !56
  %cusan_isInvalid34 = lshr i64 %cusan_leastBits33, %cusan_shiftBaseSize32, !dbg !56
  %cusan_isInvalidCmp35 = icmp ugt i64 %cusan_isInvalid34, 0, !dbg !56
  %cusan_isInvalidZExt36 = zext i1 %cusan_isInvalidCmp35 to i64, !dbg !56
  %cusan_isInvalidShifted37 = shl i64 %cusan_isInvalidZExt36, 63, !dbg !56
  %cusan_newGEPInt38 = or i64 %cusan_gepPtrInt25, %cusan_isInvalidShifted37, !dbg !56
  %cusan_newGEP39 = inttoptr i64 %cusan_newGEPInt38 to ptr, !dbg !56
  %cusan_ptrInt201 = ptrtoint ptr %cusan_newGEP39 to i64, !dbg !56
  %cusan_isInvalidPtr202 = icmp uge i64 %cusan_ptrInt201, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt203 = and i64 %cusan_ptrInt201, -1152780767118491649, !dbg !56
  %cusan_rawPtr204 = inttoptr i64 %cusan_rawPtrInt203 to ptr, !dbg !56
  %36 = load double, ptr %cusan_rawPtr204, align 8, !dbg !56, !tbaa !50
  %37 = getelementptr double, ptr %0, i64 %34, !dbg !55
  %cusan_origPtrInt40 = ptrtoint ptr %0 to i64, !dbg !57
  %cusan_gepPtrInt41 = ptrtoint ptr %37 to i64, !dbg !57
  %cusan_isLocalShifted42 = lshr i64 %cusan_origPtrInt40, 47, !dbg !57
  %cusan_isLocal43 = and i64 %cusan_isLocalShifted42, 1, !dbg !57
  %cusan_dynOff44 = mul i64 %cusan_isLocal43, 7, !dbg !57
  %cusan_dynOff45 = add i64 %cusan_dynOff44, 41, !dbg !57
  %cusan_tagPart46 = lshr i64 %cusan_origPtrInt40, %cusan_dynOff45, !dbg !57
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !57
  %cusan_shiftBaseSize48 = add i64 %cusan_tag47, 3, !dbg !57
  %cusan_leastBits49 = xor i64 %cusan_origPtrInt40, %cusan_gepPtrInt41, !dbg !57
  %cusan_isInvalid50 = lshr i64 %cusan_leastBits49, %cusan_shiftBaseSize48, !dbg !57
  %cusan_isInvalidCmp51 = icmp ugt i64 %cusan_isInvalid50, 0, !dbg !57
  %cusan_isInvalidZExt52 = zext i1 %cusan_isInvalidCmp51 to i64, !dbg !57
  %cusan_isInvalidShifted53 = shl i64 %cusan_isInvalidZExt52, 63, !dbg !57
  %cusan_newGEPInt54 = or i64 %cusan_gepPtrInt41, %cusan_isInvalidShifted53, !dbg !57
  %cusan_newGEP55 = inttoptr i64 %cusan_newGEPInt54 to ptr, !dbg !57
  %38 = fadd contract double %32, %36, !dbg !57
  %cusan_ptrInt205 = ptrtoint ptr %cusan_newGEP55 to i64, !dbg !58
  %cusan_isInvalidPtr206 = icmp uge i64 %cusan_ptrInt205, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt207 = and i64 %cusan_ptrInt205, -1152780767118491649, !dbg !58
  %cusan_rawPtr208 = inttoptr i64 %cusan_rawPtrInt207 to ptr, !dbg !58
  store double %38, ptr %cusan_rawPtr208, align 8, !dbg !58, !tbaa !50
  %39 = add nuw nsw i32 %26, 2, !dbg !59
  %40 = zext nneg i32 %39 to i64, !dbg !56
  %41 = getelementptr inbounds nuw double, ptr %1, i64 %40, !dbg !56
  %cusan_origPtrInt56 = ptrtoint ptr %1 to i64, !dbg !56
  %cusan_gepPtrInt57 = ptrtoint ptr %41 to i64, !dbg !56
  %cusan_isLocalShifted58 = lshr i64 %cusan_origPtrInt56, 47, !dbg !56
  %cusan_isLocal59 = and i64 %cusan_isLocalShifted58, 1, !dbg !56
  %cusan_dynOff60 = mul i64 %cusan_isLocal59, 7, !dbg !56
  %cusan_dynOff61 = add i64 %cusan_dynOff60, 41, !dbg !56
  %cusan_tagPart62 = lshr i64 %cusan_origPtrInt56, %cusan_dynOff61, !dbg !56
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !56
  %cusan_shiftBaseSize64 = add i64 %cusan_tag63, 3, !dbg !56
  %cusan_leastBits65 = xor i64 %cusan_origPtrInt56, %cusan_gepPtrInt57, !dbg !56
  %cusan_isInvalid66 = lshr i64 %cusan_leastBits65, %cusan_shiftBaseSize64, !dbg !56
  %cusan_isInvalidCmp67 = icmp ugt i64 %cusan_isInvalid66, 0, !dbg !56
  %cusan_isInvalidZExt68 = zext i1 %cusan_isInvalidCmp67 to i64, !dbg !56
  %cusan_isInvalidShifted69 = shl i64 %cusan_isInvalidZExt68, 63, !dbg !56
  %cusan_newGEPInt70 = or i64 %cusan_gepPtrInt57, %cusan_isInvalidShifted69, !dbg !56
  %cusan_newGEP71 = inttoptr i64 %cusan_newGEPInt70 to ptr, !dbg !56
  %cusan_ptrInt209 = ptrtoint ptr %cusan_newGEP71 to i64, !dbg !56
  %cusan_isInvalidPtr210 = icmp uge i64 %cusan_ptrInt209, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt211 = and i64 %cusan_ptrInt209, -1152780767118491649, !dbg !56
  %cusan_rawPtr212 = inttoptr i64 %cusan_rawPtrInt211 to ptr, !dbg !56
  %42 = load double, ptr %cusan_rawPtr212, align 8, !dbg !56, !tbaa !50
  %43 = getelementptr double, ptr %0, i64 %40, !dbg !55
  %cusan_origPtrInt72 = ptrtoint ptr %0 to i64, !dbg !57
  %cusan_gepPtrInt73 = ptrtoint ptr %43 to i64, !dbg !57
  %cusan_isLocalShifted74 = lshr i64 %cusan_origPtrInt72, 47, !dbg !57
  %cusan_isLocal75 = and i64 %cusan_isLocalShifted74, 1, !dbg !57
  %cusan_dynOff76 = mul i64 %cusan_isLocal75, 7, !dbg !57
  %cusan_dynOff77 = add i64 %cusan_dynOff76, 41, !dbg !57
  %cusan_tagPart78 = lshr i64 %cusan_origPtrInt72, %cusan_dynOff77, !dbg !57
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !57
  %cusan_shiftBaseSize80 = add i64 %cusan_tag79, 3, !dbg !57
  %cusan_leastBits81 = xor i64 %cusan_origPtrInt72, %cusan_gepPtrInt73, !dbg !57
  %cusan_isInvalid82 = lshr i64 %cusan_leastBits81, %cusan_shiftBaseSize80, !dbg !57
  %cusan_isInvalidCmp83 = icmp ugt i64 %cusan_isInvalid82, 0, !dbg !57
  %cusan_isInvalidZExt84 = zext i1 %cusan_isInvalidCmp83 to i64, !dbg !57
  %cusan_isInvalidShifted85 = shl i64 %cusan_isInvalidZExt84, 63, !dbg !57
  %cusan_newGEPInt86 = or i64 %cusan_gepPtrInt73, %cusan_isInvalidShifted85, !dbg !57
  %cusan_newGEP87 = inttoptr i64 %cusan_newGEPInt86 to ptr, !dbg !57
  %44 = fadd contract double %38, %42, !dbg !57
  %cusan_ptrInt213 = ptrtoint ptr %cusan_newGEP87 to i64, !dbg !58
  %cusan_isInvalidPtr214 = icmp uge i64 %cusan_ptrInt213, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt215 = and i64 %cusan_ptrInt213, -1152780767118491649, !dbg !58
  %cusan_rawPtr216 = inttoptr i64 %cusan_rawPtrInt215 to ptr, !dbg !58
  store double %44, ptr %cusan_rawPtr216, align 8, !dbg !58, !tbaa !50
  %45 = add nuw nsw i32 %26, 3, !dbg !59
  %46 = zext nneg i32 %45 to i64, !dbg !56
  %47 = getelementptr inbounds nuw double, ptr %1, i64 %46, !dbg !56
  %cusan_origPtrInt88 = ptrtoint ptr %1 to i64, !dbg !56
  %cusan_gepPtrInt89 = ptrtoint ptr %47 to i64, !dbg !56
  %cusan_isLocalShifted90 = lshr i64 %cusan_origPtrInt88, 47, !dbg !56
  %cusan_isLocal91 = and i64 %cusan_isLocalShifted90, 1, !dbg !56
  %cusan_dynOff92 = mul i64 %cusan_isLocal91, 7, !dbg !56
  %cusan_dynOff93 = add i64 %cusan_dynOff92, 41, !dbg !56
  %cusan_tagPart94 = lshr i64 %cusan_origPtrInt88, %cusan_dynOff93, !dbg !56
  %cusan_tag95 = and i64 %cusan_tagPart94, 63, !dbg !56
  %cusan_shiftBaseSize96 = add i64 %cusan_tag95, 3, !dbg !56
  %cusan_leastBits97 = xor i64 %cusan_origPtrInt88, %cusan_gepPtrInt89, !dbg !56
  %cusan_isInvalid98 = lshr i64 %cusan_leastBits97, %cusan_shiftBaseSize96, !dbg !56
  %cusan_isInvalidCmp99 = icmp ugt i64 %cusan_isInvalid98, 0, !dbg !56
  %cusan_isInvalidZExt100 = zext i1 %cusan_isInvalidCmp99 to i64, !dbg !56
  %cusan_isInvalidShifted101 = shl i64 %cusan_isInvalidZExt100, 63, !dbg !56
  %cusan_newGEPInt102 = or i64 %cusan_gepPtrInt89, %cusan_isInvalidShifted101, !dbg !56
  %cusan_newGEP103 = inttoptr i64 %cusan_newGEPInt102 to ptr, !dbg !56
  %cusan_ptrInt217 = ptrtoint ptr %cusan_newGEP103 to i64, !dbg !56
  %cusan_isInvalidPtr218 = icmp uge i64 %cusan_ptrInt217, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt219 = and i64 %cusan_ptrInt217, -1152780767118491649, !dbg !56
  %cusan_rawPtr220 = inttoptr i64 %cusan_rawPtrInt219 to ptr, !dbg !56
  %cusan_isLocalShifted221 = lshr i64 %cusan_ptrInt217, 47, !dbg !56
  %cusan_isLocal222 = and i64 %cusan_isLocalShifted221, 1, !dbg !56
  %cusan_dynOff223 = mul i64 %cusan_isLocal222, 7, !dbg !56
  %cusan_dynOff224 = add i64 %cusan_dynOff223, 41, !dbg !56
  %cusan_ptrEpoch225 = lshr i64 %cusan_ptrInt217, 54, !dbg !56
  %cusan_ptrEpochCast226 = trunc i64 %cusan_ptrEpoch225 to i8, !dbg !56
  %cusan_isEpochInvalid227 = icmp ugt i8 %cusan_ptrEpochCast226, %cusan_epochRem, !dbg !56
  %cusan_isLocali1228 = trunc i64 %cusan_isLocal222 to i1, !dbg !56
  %cusan_isEpochInvalidOrPtr229 = and i1 %cusan_isEpochInvalid227, %cusan_isLocali1228, !dbg !56
  %cusan_tagPart230 = lshr i64 %cusan_ptrInt217, %cusan_dynOff224, !dbg !56
  %cusan_tag231 = and i64 %cusan_tagPart230, 63, !dbg !56
  %cusan_alignMask232 = shl i64 8, %cusan_tag231, !dbg !56
  %cusan_alignMask233 = sub i64 %cusan_alignMask232, 1, !dbg !56
  %cusan_alignMask234 = xor i64 %cusan_alignMask233, -1, !dbg !56
  %cusan_alignedPtrInt235 = and i64 %cusan_rawPtrInt219, %cusan_alignMask234, !dbg !56
  %cusan_alignedPtr236 = inttoptr i64 %cusan_alignedPtrInt235 to ptr, !dbg !56
  %cusan_exactSize237 = load i64, ptr %cusan_alignedPtr236, align 8, !dbg !56
  %cusan_bound238 = add i64 %cusan_rawPtrInt219, 8, !dbg !56
  %cusan_sizeBound239 = add i64 %cusan_alignedPtrInt235, %cusan_exactSize237, !dbg !56
  %cusan_isInvalid240 = icmp ugt i64 %cusan_bound238, %cusan_sizeBound239, !dbg !56
  %cusan_accessOff241 = sub i64 %cusan_rawPtrInt219, %cusan_alignedPtrInt235, !dbg !56
  %cusan_isInvalidLeft242 = icmp slt i64 %cusan_accessOff241, 8, !dbg !56
  %cusan_isInvalid243 = or i1 %cusan_isInvalid240, %cusan_isInvalidLeft242, !dbg !56
  %cusan_isInvalidFinal244 = or i1 %cusan_isInvalid243, %cusan_isInvalidPtr218, !dbg !56
  %cusan_isInvalidOrEpoch245 = or i1 %cusan_isInvalidFinal244, %cusan_isEpochInvalidOrPtr229, !dbg !56
  br i1 %cusan_isInvalidOrEpoch245, label %cusan_warn246, label %mem.cont247, !dbg !56, !prof !18

mem.cont247:                                      ; preds = %cusan_warn246, %24
  %48 = load double, ptr %cusan_rawPtr220, align 8, !dbg !56, !tbaa !50, !cusan_instrumented !13
  %49 = getelementptr double, ptr %0, i64 %46, !dbg !55
  %cusan_origPtrInt104 = ptrtoint ptr %0 to i64, !dbg !57
  %cusan_gepPtrInt105 = ptrtoint ptr %49 to i64, !dbg !57
  %cusan_isLocalShifted106 = lshr i64 %cusan_origPtrInt104, 47, !dbg !57
  %cusan_isLocal107 = and i64 %cusan_isLocalShifted106, 1, !dbg !57
  %cusan_dynOff108 = mul i64 %cusan_isLocal107, 7, !dbg !57
  %cusan_dynOff109 = add i64 %cusan_dynOff108, 41, !dbg !57
  %cusan_tagPart110 = lshr i64 %cusan_origPtrInt104, %cusan_dynOff109, !dbg !57
  %cusan_tag111 = and i64 %cusan_tagPart110, 63, !dbg !57
  %cusan_shiftBaseSize112 = add i64 %cusan_tag111, 3, !dbg !57
  %cusan_leastBits113 = xor i64 %cusan_origPtrInt104, %cusan_gepPtrInt105, !dbg !57
  %cusan_isInvalid114 = lshr i64 %cusan_leastBits113, %cusan_shiftBaseSize112, !dbg !57
  %cusan_isInvalidCmp115 = icmp ugt i64 %cusan_isInvalid114, 0, !dbg !57
  %cusan_isInvalidZExt116 = zext i1 %cusan_isInvalidCmp115 to i64, !dbg !57
  %cusan_isInvalidShifted117 = shl i64 %cusan_isInvalidZExt116, 63, !dbg !57
  %cusan_newGEPInt118 = or i64 %cusan_gepPtrInt105, %cusan_isInvalidShifted117, !dbg !57
  %cusan_newGEP119 = inttoptr i64 %cusan_newGEPInt118 to ptr, !dbg !57
  %50 = fadd contract double %44, %48, !dbg !57
  %cusan_ptrInt248 = ptrtoint ptr %cusan_newGEP119 to i64, !dbg !58
  %cusan_isInvalidPtr249 = icmp uge i64 %cusan_ptrInt248, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt250 = and i64 %cusan_ptrInt248, -1152780767118491649, !dbg !58
  %cusan_rawPtr251 = inttoptr i64 %cusan_rawPtrInt250 to ptr, !dbg !58
  %cusan_isLocalShifted252 = lshr i64 %cusan_ptrInt248, 47, !dbg !58
  %cusan_isLocal253 = and i64 %cusan_isLocalShifted252, 1, !dbg !58
  %cusan_dynOff254 = mul i64 %cusan_isLocal253, 7, !dbg !58
  %cusan_dynOff255 = add i64 %cusan_dynOff254, 41, !dbg !58
  %cusan_ptrEpoch256 = lshr i64 %cusan_ptrInt248, 54, !dbg !58
  %cusan_ptrEpochCast257 = trunc i64 %cusan_ptrEpoch256 to i8, !dbg !58
  %cusan_isEpochInvalid258 = icmp ugt i8 %cusan_ptrEpochCast257, %cusan_epochRem, !dbg !58
  %cusan_isLocali1259 = trunc i64 %cusan_isLocal253 to i1, !dbg !58
  %cusan_isEpochInvalidOrPtr260 = and i1 %cusan_isEpochInvalid258, %cusan_isLocali1259, !dbg !58
  %cusan_tagPart261 = lshr i64 %cusan_ptrInt248, %cusan_dynOff255, !dbg !58
  %cusan_tag262 = and i64 %cusan_tagPart261, 63, !dbg !58
  %cusan_alignMask263 = shl i64 8, %cusan_tag262, !dbg !58
  %cusan_alignMask264 = sub i64 %cusan_alignMask263, 1, !dbg !58
  %cusan_alignMask265 = xor i64 %cusan_alignMask264, -1, !dbg !58
  %cusan_alignedPtrInt266 = and i64 %cusan_rawPtrInt250, %cusan_alignMask265, !dbg !58
  %cusan_alignedPtr267 = inttoptr i64 %cusan_alignedPtrInt266 to ptr, !dbg !58
  %cusan_exactSize268 = load i64, ptr %cusan_alignedPtr267, align 8, !dbg !58
  %cusan_bound269 = add i64 %cusan_rawPtrInt250, 8, !dbg !58
  %cusan_sizeBound270 = add i64 %cusan_alignedPtrInt266, %cusan_exactSize268, !dbg !58
  %cusan_isInvalid271 = icmp ugt i64 %cusan_bound269, %cusan_sizeBound270, !dbg !58
  %cusan_accessOff272 = sub i64 %cusan_rawPtrInt250, %cusan_alignedPtrInt266, !dbg !58
  %cusan_isInvalidLeft273 = icmp slt i64 %cusan_accessOff272, 8, !dbg !58
  %cusan_isInvalid274 = or i1 %cusan_isInvalid271, %cusan_isInvalidLeft273, !dbg !58
  %cusan_isInvalidFinal275 = or i1 %cusan_isInvalid274, %cusan_isInvalidPtr249, !dbg !58
  %cusan_isInvalidOrEpoch276 = or i1 %cusan_isInvalidFinal275, %cusan_isEpochInvalidOrPtr260, !dbg !58
  br i1 %cusan_isInvalidOrEpoch276, label %cusan_warn277, label %mem.cont278, !dbg !58, !prof !18

mem.cont278:                                      ; preds = %cusan_warn277, %mem.cont247
  store double %50, ptr %cusan_rawPtr251, align 8, !dbg !58, !tbaa !50, !cusan_instrumented !13
  %51 = add nuw nsw i32 %26, 4, !dbg !59
  %52 = add nuw i32 %27, 4, !dbg !54
  %53 = icmp eq i32 %52, %23, !dbg !54
  br i1 %53, label %.loopexit1.loopexit, label %24, !dbg !54, !llvm.loop !60

.loopexit1.loopexit:                              ; preds = %mem.cont278
  br label %.loopexit1, !dbg !54

.loopexit1:                                       ; preds = %.loopexit1.loopexit, %17
  %54 = phi double [ %15, %17 ], [ %50, %.loopexit1.loopexit ]
  %55 = phi i32 [ 1, %17 ], [ %51, %.loopexit1.loopexit ]
  %56 = icmp eq i32 %20, 0, !dbg !54
  br i1 %56, label %.loopexit, label %.preheader.preheader, !dbg !54

.preheader.preheader:                             ; preds = %.loopexit1
  br label %.preheader, !dbg !54

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont340
  %57 = phi double [ %64, %mem.cont340 ], [ %54, %.preheader.preheader ], !dbg !55
  %58 = phi i32 [ %65, %mem.cont340 ], [ %55, %.preheader.preheader ]
  %59 = phi i32 [ %66, %mem.cont340 ], [ 0, %.preheader.preheader ]
  %60 = zext nneg i32 %58 to i64, !dbg !56
  %61 = getelementptr inbounds nuw double, ptr %1, i64 %60, !dbg !56
  %cusan_origPtrInt120 = ptrtoint ptr %1 to i64, !dbg !56
  %cusan_gepPtrInt121 = ptrtoint ptr %61 to i64, !dbg !56
  %cusan_isLocalShifted122 = lshr i64 %cusan_origPtrInt120, 47, !dbg !56
  %cusan_isLocal123 = and i64 %cusan_isLocalShifted122, 1, !dbg !56
  %cusan_dynOff124 = mul i64 %cusan_isLocal123, 7, !dbg !56
  %cusan_dynOff125 = add i64 %cusan_dynOff124, 41, !dbg !56
  %cusan_tagPart126 = lshr i64 %cusan_origPtrInt120, %cusan_dynOff125, !dbg !56
  %cusan_tag127 = and i64 %cusan_tagPart126, 63, !dbg !56
  %cusan_shiftBaseSize128 = add i64 %cusan_tag127, 3, !dbg !56
  %cusan_leastBits129 = xor i64 %cusan_origPtrInt120, %cusan_gepPtrInt121, !dbg !56
  %cusan_isInvalid130 = lshr i64 %cusan_leastBits129, %cusan_shiftBaseSize128, !dbg !56
  %cusan_isInvalidCmp131 = icmp ugt i64 %cusan_isInvalid130, 0, !dbg !56
  %cusan_isInvalidZExt132 = zext i1 %cusan_isInvalidCmp131 to i64, !dbg !56
  %cusan_isInvalidShifted133 = shl i64 %cusan_isInvalidZExt132, 63, !dbg !56
  %cusan_newGEPInt134 = or i64 %cusan_gepPtrInt121, %cusan_isInvalidShifted133, !dbg !56
  %cusan_newGEP135 = inttoptr i64 %cusan_newGEPInt134 to ptr, !dbg !56
  %cusan_ptrInt279 = ptrtoint ptr %cusan_newGEP135 to i64, !dbg !56
  %cusan_isInvalidPtr280 = icmp uge i64 %cusan_ptrInt279, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt281 = and i64 %cusan_ptrInt279, -1152780767118491649, !dbg !56
  %cusan_rawPtr282 = inttoptr i64 %cusan_rawPtrInt281 to ptr, !dbg !56
  %cusan_isLocalShifted283 = lshr i64 %cusan_ptrInt279, 47, !dbg !56
  %cusan_isLocal284 = and i64 %cusan_isLocalShifted283, 1, !dbg !56
  %cusan_dynOff285 = mul i64 %cusan_isLocal284, 7, !dbg !56
  %cusan_dynOff286 = add i64 %cusan_dynOff285, 41, !dbg !56
  %cusan_ptrEpoch287 = lshr i64 %cusan_ptrInt279, 54, !dbg !56
  %cusan_ptrEpochCast288 = trunc i64 %cusan_ptrEpoch287 to i8, !dbg !56
  %cusan_isEpochInvalid289 = icmp ugt i8 %cusan_ptrEpochCast288, %cusan_epochRem, !dbg !56
  %cusan_isLocali1290 = trunc i64 %cusan_isLocal284 to i1, !dbg !56
  %cusan_isEpochInvalidOrPtr291 = and i1 %cusan_isEpochInvalid289, %cusan_isLocali1290, !dbg !56
  %cusan_tagPart292 = lshr i64 %cusan_ptrInt279, %cusan_dynOff286, !dbg !56
  %cusan_tag293 = and i64 %cusan_tagPart292, 63, !dbg !56
  %cusan_alignMask294 = shl i64 8, %cusan_tag293, !dbg !56
  %cusan_alignMask295 = sub i64 %cusan_alignMask294, 1, !dbg !56
  %cusan_alignMask296 = xor i64 %cusan_alignMask295, -1, !dbg !56
  %cusan_alignedPtrInt297 = and i64 %cusan_rawPtrInt281, %cusan_alignMask296, !dbg !56
  %cusan_alignedPtr298 = inttoptr i64 %cusan_alignedPtrInt297 to ptr, !dbg !56
  %cusan_exactSize299 = load i64, ptr %cusan_alignedPtr298, align 8, !dbg !56
  %cusan_bound300 = add i64 %cusan_rawPtrInt281, 8, !dbg !56
  %cusan_sizeBound301 = add i64 %cusan_alignedPtrInt297, %cusan_exactSize299, !dbg !56
  %cusan_isInvalid302 = icmp ugt i64 %cusan_bound300, %cusan_sizeBound301, !dbg !56
  %cusan_accessOff303 = sub i64 %cusan_rawPtrInt281, %cusan_alignedPtrInt297, !dbg !56
  %cusan_isInvalidLeft304 = icmp slt i64 %cusan_accessOff303, 8, !dbg !56
  %cusan_isInvalid305 = or i1 %cusan_isInvalid302, %cusan_isInvalidLeft304, !dbg !56
  %cusan_isInvalidFinal306 = or i1 %cusan_isInvalid305, %cusan_isInvalidPtr280, !dbg !56
  %cusan_isInvalidOrEpoch307 = or i1 %cusan_isInvalidFinal306, %cusan_isEpochInvalidOrPtr291, !dbg !56
  br i1 %cusan_isInvalidOrEpoch307, label %cusan_warn308, label %mem.cont309, !dbg !56, !prof !18

mem.cont309:                                      ; preds = %cusan_warn308, %.preheader
  %62 = load double, ptr %cusan_rawPtr282, align 8, !dbg !56, !tbaa !50, !cusan_instrumented !13
  %63 = getelementptr double, ptr %0, i64 %60, !dbg !55
  %cusan_origPtrInt136 = ptrtoint ptr %0 to i64, !dbg !57
  %cusan_gepPtrInt137 = ptrtoint ptr %63 to i64, !dbg !57
  %cusan_isLocalShifted138 = lshr i64 %cusan_origPtrInt136, 47, !dbg !57
  %cusan_isLocal139 = and i64 %cusan_isLocalShifted138, 1, !dbg !57
  %cusan_dynOff140 = mul i64 %cusan_isLocal139, 7, !dbg !57
  %cusan_dynOff141 = add i64 %cusan_dynOff140, 41, !dbg !57
  %cusan_tagPart142 = lshr i64 %cusan_origPtrInt136, %cusan_dynOff141, !dbg !57
  %cusan_tag143 = and i64 %cusan_tagPart142, 63, !dbg !57
  %cusan_shiftBaseSize144 = add i64 %cusan_tag143, 3, !dbg !57
  %cusan_leastBits145 = xor i64 %cusan_origPtrInt136, %cusan_gepPtrInt137, !dbg !57
  %cusan_isInvalid146 = lshr i64 %cusan_leastBits145, %cusan_shiftBaseSize144, !dbg !57
  %cusan_isInvalidCmp147 = icmp ugt i64 %cusan_isInvalid146, 0, !dbg !57
  %cusan_isInvalidZExt148 = zext i1 %cusan_isInvalidCmp147 to i64, !dbg !57
  %cusan_isInvalidShifted149 = shl i64 %cusan_isInvalidZExt148, 63, !dbg !57
  %cusan_newGEPInt150 = or i64 %cusan_gepPtrInt137, %cusan_isInvalidShifted149, !dbg !57
  %cusan_newGEP151 = inttoptr i64 %cusan_newGEPInt150 to ptr, !dbg !57
  %64 = fadd contract double %57, %62, !dbg !57
  %cusan_ptrInt310 = ptrtoint ptr %cusan_newGEP151 to i64, !dbg !58
  %cusan_isInvalidPtr311 = icmp uge i64 %cusan_ptrInt310, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt312 = and i64 %cusan_ptrInt310, -1152780767118491649, !dbg !58
  %cusan_rawPtr313 = inttoptr i64 %cusan_rawPtrInt312 to ptr, !dbg !58
  %cusan_isLocalShifted314 = lshr i64 %cusan_ptrInt310, 47, !dbg !58
  %cusan_isLocal315 = and i64 %cusan_isLocalShifted314, 1, !dbg !58
  %cusan_dynOff316 = mul i64 %cusan_isLocal315, 7, !dbg !58
  %cusan_dynOff317 = add i64 %cusan_dynOff316, 41, !dbg !58
  %cusan_ptrEpoch318 = lshr i64 %cusan_ptrInt310, 54, !dbg !58
  %cusan_ptrEpochCast319 = trunc i64 %cusan_ptrEpoch318 to i8, !dbg !58
  %cusan_isEpochInvalid320 = icmp ugt i8 %cusan_ptrEpochCast319, %cusan_epochRem, !dbg !58
  %cusan_isLocali1321 = trunc i64 %cusan_isLocal315 to i1, !dbg !58
  %cusan_isEpochInvalidOrPtr322 = and i1 %cusan_isEpochInvalid320, %cusan_isLocali1321, !dbg !58
  %cusan_tagPart323 = lshr i64 %cusan_ptrInt310, %cusan_dynOff317, !dbg !58
  %cusan_tag324 = and i64 %cusan_tagPart323, 63, !dbg !58
  %cusan_alignMask325 = shl i64 8, %cusan_tag324, !dbg !58
  %cusan_alignMask326 = sub i64 %cusan_alignMask325, 1, !dbg !58
  %cusan_alignMask327 = xor i64 %cusan_alignMask326, -1, !dbg !58
  %cusan_alignedPtrInt328 = and i64 %cusan_rawPtrInt312, %cusan_alignMask327, !dbg !58
  %cusan_alignedPtr329 = inttoptr i64 %cusan_alignedPtrInt328 to ptr, !dbg !58
  %cusan_exactSize330 = load i64, ptr %cusan_alignedPtr329, align 8, !dbg !58
  %cusan_bound331 = add i64 %cusan_rawPtrInt312, 8, !dbg !58
  %cusan_sizeBound332 = add i64 %cusan_alignedPtrInt328, %cusan_exactSize330, !dbg !58
  %cusan_isInvalid333 = icmp ugt i64 %cusan_bound331, %cusan_sizeBound332, !dbg !58
  %cusan_accessOff334 = sub i64 %cusan_rawPtrInt312, %cusan_alignedPtrInt328, !dbg !58
  %cusan_isInvalidLeft335 = icmp slt i64 %cusan_accessOff334, 8, !dbg !58
  %cusan_isInvalid336 = or i1 %cusan_isInvalid333, %cusan_isInvalidLeft335, !dbg !58
  %cusan_isInvalidFinal337 = or i1 %cusan_isInvalid336, %cusan_isInvalidPtr311, !dbg !58
  %cusan_isInvalidOrEpoch338 = or i1 %cusan_isInvalidFinal337, %cusan_isEpochInvalidOrPtr322, !dbg !58
  br i1 %cusan_isInvalidOrEpoch338, label %cusan_warn339, label %mem.cont340, !dbg !58, !prof !18

mem.cont340:                                      ; preds = %cusan_warn339, %mem.cont309
  store double %64, ptr %cusan_rawPtr313, align 8, !dbg !58, !tbaa !50, !cusan_instrumented !13
  %65 = add nuw nsw i32 %58, 1, !dbg !59
  %66 = add nuw nsw i32 %59, 1, !dbg !54
  %67 = icmp eq i32 %66, %20, !dbg !54
  br i1 %67, label %.loopexit.loopexit, label %.preheader, !dbg !54, !llvm.loop !62

.loopexit.loopexit:                               ; preds = %mem.cont340
  br label %.loopexit, !dbg !64

.loopexit:                                        ; preds = %.loopexit.loopexit, %.loopexit1, %mem.cont192
  ret void, !dbg !64

cusan_warn:                                       ; preds = %3
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !49, !cusan_instrumented !13
  br label %mem.cont, !dbg !49

cusan_warn191:                                    ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !13
  br label %mem.cont192, !dbg !52

cusan_warn246:                                    ; preds = %24
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !56, !cusan_instrumented !13
  br label %mem.cont247, !dbg !56

cusan_warn277:                                    ; preds = %mem.cont247
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !13
  br label %mem.cont278, !dbg !58

cusan_warn308:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !56, !cusan_instrumented !13
  br label %mem.cont309, !dbg !56

cusan_warn339:                                    ; preds = %mem.cont309
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !13
  br label %mem.cont340, !dbg !58
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local noundef double @_Z7d_randuPii(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !65 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !66
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !66
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !66
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !66
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !66
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !66
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !66
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !66
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !66
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !66
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !66
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !66
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !66
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !66
  %3 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !66
  %4 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !66
  %5 = add i32 %4, %3, !dbg !66
  %6 = add i32 %cusan_tid_x, %5, !dbg !66
  %7 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !66
  %8 = mul i32 %cusan_blk_z, %7, !dbg !66
  %9 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !66
  %10 = add i32 %9, %8, !dbg !66
  %11 = add i32 %cusan_blk_x, %10, !dbg !66
  %12 = mul i32 %11, %blockSize, !dbg !66
  %13 = add i32 %6, %12, !dbg !66
  %cusan_epochIdx = urem i32 %13, 524288, !dbg !66
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !66
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !66
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !66
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !66
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !66
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !66
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !66
  %14 = sext i32 %1 to i64, !dbg !66
  %15 = getelementptr inbounds i32, ptr %0, i64 %14, !dbg !66
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !66
  %cusan_gepPtrInt = ptrtoint ptr %15 to i64, !dbg !66
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 47, !dbg !66
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !66
  %cusan_dynOff = mul i64 %cusan_isLocal, 7, !dbg !66
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !66
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !66
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !66
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !66
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !66
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !66
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !66
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !66
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !66
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !66
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !66
  %cusan_ptrInt = ptrtoint ptr %15 to i64, !dbg !66
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !66
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152780767118491649, !dbg !66
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !66
  %cusan_isLocalShifted2 = lshr i64 %cusan_ptrInt, 47, !dbg !66
  %cusan_isLocal3 = and i64 %cusan_isLocalShifted2, 1, !dbg !66
  %cusan_dynOff4 = mul i64 %cusan_isLocal3, 7, !dbg !66
  %cusan_dynOff5 = add i64 %cusan_dynOff4, 41, !dbg !66
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !66
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !66
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !66
  %cusan_isLocali1 = trunc i64 %cusan_isLocal3 to i1, !dbg !66
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !66
  %cusan_tagPart6 = lshr i64 %cusan_ptrInt, %cusan_dynOff5, !dbg !66
  %cusan_tag7 = and i64 %cusan_tagPart6, 63, !dbg !66
  %cusan_alignMask = shl i64 8, %cusan_tag7, !dbg !66
  %cusan_alignMask8 = sub i64 %cusan_alignMask, 1, !dbg !66
  %cusan_alignMask9 = xor i64 %cusan_alignMask8, -1, !dbg !66
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask9, !dbg !66
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !66
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !66
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !66
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !66
  %cusan_isInvalid10 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !66
  %cusan_accessOff = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !66
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 8, !dbg !66
  %cusan_isInvalid11 = or i1 %cusan_isInvalid10, %cusan_isInvalidLeft, !dbg !66
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid11, %cusan_isInvalidPtr, !dbg !66
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !66
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn, label %mem.cont, !dbg !66, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %2
  %16 = load i32, ptr %cusan_rawPtr, align 4, !dbg !66, !tbaa !19, !cusan_instrumented !13
  %17 = mul nsw i32 %16, 1103515245, !dbg !67
  %18 = add nsw i32 %17, 12345, !dbg !68
  %19 = srem i32 %18, 2147483647, !dbg !69
  %cusan_ptrInt12 = ptrtoint ptr %cusan_newGEP to i64, !dbg !70
  %cusan_isInvalidPtr13 = icmp uge i64 %cusan_ptrInt12, -9223372036854775808, !dbg !70
  %cusan_rawPtrInt14 = and i64 %cusan_ptrInt12, -1152780767118491649, !dbg !70
  %cusan_rawPtr15 = inttoptr i64 %cusan_rawPtrInt14 to ptr, !dbg !70
  store i32 %19, ptr %cusan_rawPtr15, align 4, !dbg !70, !tbaa !19
  %20 = sitofp i32 %19 to double, !dbg !71
  %21 = fdiv contract double %20, 0x41DFFFFFFFC00000, !dbg !72
  %22 = tail call noundef double @llvm.nvvm.fabs.f64(double %21), !dbg !73
  ret double %22, !dbg !76

cusan_warn:                                       ; preds = %2
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !66, !cusan_instrumented !13
  br label %mem.cont, !dbg !66
}

; Function Attrs: nounwind memory(argmem: readwrite)
define dso_local noundef double @_Z7d_randnPii(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !77 {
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
  %3 = mul i32 %cusan_tid_z, %ntidx_ntidy
  %4 = mul i32 %cusan_tid_y, %cusan_ntid_x
  %5 = add i32 %4, %3
  %6 = add i32 %cusan_tid_x, %5
  %7 = mul i32 %cusan_nblk_x, %cusan_nblk_y
  %8 = mul i32 %cusan_blk_z, %7
  %9 = mul i32 %cusan_blk_y, %cusan_nblk_x
  %10 = add i32 %9, %8
  %11 = add i32 %cusan_blk_x, %10
  %12 = mul i32 %11, %blockSize
  %13 = add i32 %6, %12
  %cusan_epochIdx = urem i32 %13, 524288
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1
  %cusan_epochInc = add i8 %cusan_epochLoad, 1
  %cusan_epochRem = urem i8 %cusan_epochInc, 64
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %14 = alloca [12 x i8], align 16
  store i64 12, ptr %14, align 8, !dbg !78, !cusan_inserted !13
  %cusan_allocaTagInt = or i64 %cusan_epochShifted, 422212465065984, !dbg !78
  %cusan_allocaPtrInt = ptrtoint ptr %14 to i64, !dbg !78
  %cusan_allocaShiftedPtrInt = add i64 %cusan_allocaPtrInt, 8, !dbg !78
  %cusan_allocaShiftedPtr = inttoptr i64 %cusan_allocaShiftedPtrInt to ptr, !dbg !78
  %cusan_allocaTaggedShiftedInt = or i64 %cusan_allocaShiftedPtrInt, %cusan_allocaTagInt, !dbg !78
  %cusan_allocaTaggedShiftedPtr = inttoptr i64 %cusan_allocaTaggedShiftedInt to ptr, !dbg !78
  %15 = sext i32 %1 to i64, !dbg !78
  %16 = getelementptr inbounds i32, ptr %0, i64 %15, !dbg !78
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !78
  %cusan_gepPtrInt = ptrtoint ptr %16 to i64, !dbg !78
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 47, !dbg !78
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !78
  %cusan_dynOff = mul i64 %cusan_isLocal, 7, !dbg !78
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !78
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !78
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !78
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !78
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !78
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !78
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !78
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !78
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !78
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !78
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !78
  %cusan_ptrInt = ptrtoint ptr %16 to i64, !dbg !78
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !78
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152780767118491649, !dbg !78
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !78
  %cusan_isLocalShifted2 = lshr i64 %cusan_ptrInt, 47, !dbg !78
  %cusan_isLocal3 = and i64 %cusan_isLocalShifted2, 1, !dbg !78
  %cusan_dynOff4 = mul i64 %cusan_isLocal3, 7, !dbg !78
  %cusan_dynOff5 = add i64 %cusan_dynOff4, 41, !dbg !78
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !78
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !78
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !78
  %cusan_isLocali1 = trunc i64 %cusan_isLocal3 to i1, !dbg !78
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !78
  %cusan_tagPart6 = lshr i64 %cusan_ptrInt, %cusan_dynOff5, !dbg !78
  %cusan_tag7 = and i64 %cusan_tagPart6, 63, !dbg !78
  %cusan_alignMask = shl i64 8, %cusan_tag7, !dbg !78
  %cusan_alignMask8 = sub i64 %cusan_alignMask, 1, !dbg !78
  %cusan_alignMask9 = xor i64 %cusan_alignMask8, -1, !dbg !78
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask9, !dbg !78
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !78
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !78
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !78
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !78
  %cusan_isInvalid10 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !78
  %cusan_accessOff = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !78
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 8, !dbg !78
  %cusan_isInvalid11 = or i1 %cusan_isInvalid10, %cusan_isInvalidLeft, !dbg !78
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid11, %cusan_isInvalidPtr, !dbg !78
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !78
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn, label %mem.cont, !dbg !78, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %2
  %17 = load i32, ptr %cusan_rawPtr, align 4, !dbg !78, !tbaa !19, !cusan_instrumented !13
  %18 = mul nsw i32 %17, 1103515245, !dbg !80
  %19 = add nsw i32 %18, 12345, !dbg !81
  %20 = srem i32 %19, 2147483647, !dbg !82
  %21 = sitofp i32 %20 to double, !dbg !83
  %22 = fdiv contract double %21, 0x41DFFFFFFFC00000, !dbg !84
  %23 = tail call noundef double @llvm.nvvm.fabs.f64(double %22), !dbg !85
  %24 = mul nsw i32 %20, 1103515245, !dbg !87
  %25 = add nsw i32 %24, 12345, !dbg !89
  %26 = srem i32 %25, 2147483647, !dbg !90
  %cusan_ptrInt12 = ptrtoint ptr %cusan_newGEP to i64, !dbg !91
  %cusan_isInvalidPtr13 = icmp uge i64 %cusan_ptrInt12, -9223372036854775808, !dbg !91
  %cusan_rawPtrInt14 = and i64 %cusan_ptrInt12, -1152780767118491649, !dbg !91
  %cusan_rawPtr15 = inttoptr i64 %cusan_rawPtrInt14 to ptr, !dbg !91
  store i32 %26, ptr %cusan_rawPtr15, align 4, !dbg !91, !tbaa !19
  %27 = sitofp i32 %26 to double, !dbg !92
  %28 = fdiv contract double %27, 0x41DFFFFFFFC00000, !dbg !93
  %29 = tail call noundef double @llvm.nvvm.fabs.f64(double %28), !dbg !94
  %30 = fmul contract double %29, 0x401921FB54442D18, !dbg !96
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %14), !dbg !97, !origUse1 !100
  %31 = tail call i32 @llvm.nvvm.d2i.lo(double %30) #17, !dbg !97
  %32 = tail call i32 @llvm.nvvm.d2i.hi(double %30) #17, !dbg !97
  %33 = and i32 %32, 2147483647, !dbg !97
  %34 = icmp eq i32 %33, 2146435072, !dbg !97
  %35 = icmp eq i32 %31, 0, !dbg !97
  %36 = select i1 %34, i1 %35, i1 false, !dbg !97
  br i1 %36, label %37, label %39, !dbg !97

37:                                               ; preds = %mem.cont
  %38 = tail call double @llvm.nvvm.mul.rn.d(double %30, double 0.000000e+00) #17, !dbg !97
  br label %56, !dbg !97

39:                                               ; preds = %mem.cont
  %40 = fmul double %30, 0x3FE45F306DC9C883, !dbg !97
  %41 = tail call i32 @llvm.nvvm.d2i.rn(double %40) #17, !dbg !97
  %cusan_ptrInt16 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !97
  %cusan_isInvalidPtr17 = icmp uge i64 %cusan_ptrInt16, -9223372036854775808, !dbg !97
  %cusan_rawPtrInt18 = and i64 %cusan_ptrInt16, -1152780767118491649, !dbg !97
  %cusan_rawPtr19 = inttoptr i64 %cusan_rawPtrInt18 to ptr, !dbg !97
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt16, 47, !dbg !97
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !97
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 7, !dbg !97
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !97
  %cusan_ptrEpoch24 = lshr i64 %cusan_ptrInt16, 54, !dbg !97
  %cusan_ptrEpochCast25 = trunc i64 %cusan_ptrEpoch24 to i8, !dbg !97
  %cusan_isEpochInvalid26 = icmp ugt i8 %cusan_ptrEpochCast25, %cusan_epochRem, !dbg !97
  %cusan_isLocali127 = trunc i64 %cusan_isLocal21 to i1, !dbg !97
  %cusan_isEpochInvalidOrPtr28 = and i1 %cusan_isEpochInvalid26, %cusan_isLocali127, !dbg !97
  %cusan_tagPart29 = lshr i64 %cusan_ptrInt16, %cusan_dynOff23, !dbg !97
  %cusan_tag30 = and i64 %cusan_tagPart29, 63, !dbg !97
  %cusan_alignMask31 = shl i64 8, %cusan_tag30, !dbg !97
  %cusan_alignMask32 = sub i64 %cusan_alignMask31, 1, !dbg !97
  %cusan_alignMask33 = xor i64 %cusan_alignMask32, -1, !dbg !97
  %cusan_alignedPtrInt34 = and i64 %cusan_rawPtrInt18, %cusan_alignMask33, !dbg !97
  %cusan_alignedPtr35 = inttoptr i64 %cusan_alignedPtrInt34 to ptr, !dbg !97
  %cusan_exactSize36 = load i64, ptr %cusan_alignedPtr35, align 8, !dbg !97
  %cusan_bound37 = add i64 %cusan_rawPtrInt18, 4, !dbg !97
  %cusan_sizeBound38 = add i64 %cusan_alignedPtrInt34, %cusan_exactSize36, !dbg !97
  %cusan_isInvalid39 = icmp ugt i64 %cusan_bound37, %cusan_sizeBound38, !dbg !97
  %cusan_accessOff40 = sub i64 %cusan_rawPtrInt18, %cusan_alignedPtrInt34, !dbg !97
  %cusan_isInvalidLeft41 = icmp slt i64 %cusan_accessOff40, 8, !dbg !97
  %cusan_isInvalid42 = or i1 %cusan_isInvalid39, %cusan_isInvalidLeft41, !dbg !97
  %cusan_isInvalidFinal43 = or i1 %cusan_isInvalid42, %cusan_isInvalidPtr17, !dbg !97
  %cusan_isInvalidOrEpoch44 = or i1 %cusan_isInvalidFinal43, %cusan_isEpochInvalidOrPtr28, !dbg !97
  br i1 %cusan_isInvalidOrEpoch44, label %cusan_warn45, label %mem.cont46, !dbg !97, !prof !18

mem.cont46:                                       ; preds = %cusan_warn45, %39
  store i32 %41, ptr %cusan_rawPtr19, align 4, !dbg !97, !origUse1 !100, !cusan_instrumented !13
  %42 = sitofp i32 %41 to double, !dbg !97
  %43 = fneg double %42, !dbg !97
  %44 = tail call double @llvm.fma.f64(double %43, double 0x3FF921FB54442D18, double %30), !dbg !97
  %45 = tail call double @llvm.fma.f64(double %43, double 0x3C91A62633145C00, double %44), !dbg !97
  %46 = tail call double @llvm.fma.f64(double %43, double 0x397B839A252049C0, double %45), !dbg !97
  %47 = tail call double @llvm.nvvm.fabs.f64(double %30), !dbg !97
  %48 = fcmp ult double %47, 0x41E0000000000000, !dbg !97
  br i1 %48, label %52, label %49, !dbg !97

49:                                               ; preds = %mem.cont46
  %50 = call fastcc double @__internal_trig_reduction_slowpathd(double %30, ptr %cusan_allocaTaggedShiftedPtr) #17, !dbg !97, !origUse1 !100
  %cusan_ptrInt47 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !97
  %cusan_isInvalidPtr48 = icmp uge i64 %cusan_ptrInt47, -9223372036854775808, !dbg !97
  %cusan_rawPtrInt49 = and i64 %cusan_ptrInt47, -1152780767118491649, !dbg !97
  %cusan_rawPtr50 = inttoptr i64 %cusan_rawPtrInt49 to ptr, !dbg !97
  %51 = load i32, ptr %cusan_rawPtr50, align 4, !dbg !97, !origUse0 !100
  br label %52, !dbg !97

52:                                               ; preds = %49, %mem.cont46
  %53 = phi i32 [ %51, %49 ], [ %41, %mem.cont46 ], !dbg !97
  %54 = phi double [ %50, %49 ], [ %46, %mem.cont46 ], !dbg !97
  %55 = add nsw i32 %53, 1, !dbg !97
  br label %56, !dbg !97

56:                                               ; preds = %52, %37
  %57 = phi i32 [ 1, %37 ], [ %55, %52 ], !dbg !97
  %58 = phi double [ %38, %37 ], [ %54, %52 ], !dbg !97
  %59 = and i32 %57, 1, !dbg !97
  %60 = shl nuw nsw i32 %59, 3, !dbg !97
  %61 = zext nneg i32 %60 to i64, !dbg !97
  %62 = getelementptr inbounds nuw double, ptr addrspace(1) @__cudart_sin_cos_coeffs, i64 %61, !dbg !97
  %63 = getelementptr inbounds nuw i8, ptr addrspace(1) %62, i64 8, !dbg !97
  %cusan_lowerV = ptrtoint ptr addrspace(1) %63 to i64, !dbg !97
  %64 = add i64 %cusan_lowerV, 8, !dbg !97
  %cusan_isInvalidRight = icmp ugt i64 %64, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), i64 128), !dbg !97
  %cusan_accessOff51 = sub i64 %cusan_lowerV, ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), !dbg !97
  %cusan_isInvalidLeft52 = icmp slt i64 %cusan_accessOff51, 0, !dbg !97
  %cusan_isInvalid53 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft52, !dbg !97
  br i1 %cusan_isInvalid53, label %cusan_warn54, label %mem.cont55, !dbg !97, !prof !18

mem.cont55:                                       ; preds = %cusan_warn54, %56
  %65 = load double, ptr addrspace(1) %63, align 8, !dbg !97
  %66 = getelementptr inbounds nuw i8, ptr addrspace(1) %62, i64 16, !dbg !97
  %67 = load double, ptr addrspace(1) %66, align 8, !dbg !97
  %68 = getelementptr inbounds nuw i8, ptr addrspace(1) %62, i64 24, !dbg !97
  %69 = load double, ptr addrspace(1) %68, align 8, !dbg !97
  %70 = getelementptr inbounds nuw i8, ptr addrspace(1) %62, i64 32, !dbg !97
  %71 = load double, ptr addrspace(1) %70, align 8, !dbg !97
  %72 = getelementptr inbounds nuw i8, ptr addrspace(1) %62, i64 40, !dbg !97
  %73 = load double, ptr addrspace(1) %72, align 8, !dbg !97
  %74 = getelementptr inbounds nuw i8, ptr addrspace(1) %62, i64 48, !dbg !97
  %cusan_lowerV56 = ptrtoint ptr addrspace(1) %74 to i64, !dbg !97
  %75 = add i64 %cusan_lowerV56, 8, !dbg !97
  %cusan_isInvalidRight57 = icmp ugt i64 %75, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), i64 128), !dbg !97
  %cusan_accessOff58 = sub i64 %cusan_lowerV56, ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), !dbg !97
  %cusan_isInvalidLeft59 = icmp slt i64 %cusan_accessOff58, 0, !dbg !97
  %cusan_isInvalid60 = or i1 %cusan_isInvalidRight57, %cusan_isInvalidLeft59, !dbg !97
  br i1 %cusan_isInvalid60, label %cusan_warn61, label %mem.cont62, !dbg !97, !prof !18

mem.cont62:                                       ; preds = %cusan_warn61, %mem.cont55
  %76 = load double, ptr addrspace(1) %74, align 8, !dbg !97
  store volatile i64 0, ptr %14, align 8, !dbg !97
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %14), !dbg !97, !origUse1 !100
  %77 = tail call i32 @llvm.nvvm.d2i.hi(double %23) #17, !dbg !101
  %78 = tail call i32 @llvm.nvvm.d2i.lo(double %23) #17, !dbg !101
  %79 = icmp slt i32 %77, 1048576, !dbg !101
  br i1 %79, label %80, label %84, !dbg !101

80:                                               ; preds = %mem.cont62
  %81 = fmul double %23, 0x4350000000000000
  %82 = tail call i32 @llvm.nvvm.d2i.lo(double %81) #17
  %83 = tail call i32 @llvm.nvvm.d2i.hi(double %81) #17
  br label %84, !dbg !101

84:                                               ; preds = %80, %mem.cont62
  %85 = phi double [ %81, %80 ], [ %23, %mem.cont62 ], !dbg !101
  %86 = phi i32 [ %83, %80 ], [ %77, %mem.cont62 ], !dbg !101
  %87 = phi i32 [ %82, %80 ], [ %78, %mem.cont62 ], !dbg !101
  %88 = phi i32 [ -1077, %80 ], [ -1023, %mem.cont62 ], !dbg !101
  %89 = add i32 %86, -1, !dbg !101
  %90 = icmp ult i32 %89, 2146435071, !dbg !101
  br i1 %90, label %91, label %140, !dbg !101

91:                                               ; preds = %84
  %92 = lshr i32 %86, 20, !dbg !101
  %93 = add nsw i32 %88, %92, !dbg !101
  %94 = and i32 %86, 1048575, !dbg !101
  %95 = or disjoint i32 %94, 1072693248, !dbg !101
  %96 = tail call double @llvm.nvvm.lohi.i2d(i32 %87, i32 %95) #17, !dbg !101
  %97 = icmp samesign ugt i32 %95, 1073127582, !dbg !101
  %98 = tail call i32 @llvm.nvvm.d2i.lo(double %96) #17
  %99 = tail call i32 @llvm.nvvm.d2i.hi(double %96) #17
  %100 = add i32 %99, -1048576
  %101 = tail call double @llvm.nvvm.lohi.i2d(i32 %98, i32 %100) #17
  %102 = select i1 %97, double %101, double %96, !dbg !101
  %103 = zext i1 %97 to i32, !dbg !101
  %104 = add nsw i32 %93, %103, !dbg !101
  %105 = fadd double %102, -1.000000e+00, !dbg !101
  %106 = fadd double %102, 1.000000e+00, !dbg !101
  %107 = tail call double @llvm.nvvm.rcp.approx.ftz.d(double %106) #17, !dbg !101
  %108 = fneg double %106, !dbg !101
  %109 = tail call double @llvm.fma.f64(double %108, double %107, double 1.000000e+00), !dbg !101
  %110 = tail call double @llvm.fma.f64(double %109, double %109, double %109), !dbg !101
  %111 = tail call double @llvm.fma.f64(double %110, double %107, double %107), !dbg !101
  %112 = fmul double %105, %111, !dbg !101
  %113 = fadd double %112, %112, !dbg !101
  %114 = fmul double %113, %113, !dbg !101
  %115 = tail call double @llvm.fma.f64(double %114, double 0x3EB1380B3AE80F1E, double 0x3ED0EE258B7A8B04), !dbg !101
  %116 = tail call double @llvm.fma.f64(double %115, double %114, double 0x3EF3B2669F02676F), !dbg !101
  %117 = tail call double @llvm.fma.f64(double %116, double %114, double 0x3F1745CBA9AB0956), !dbg !101
  %118 = tail call double @llvm.fma.f64(double %117, double %114, double 0x3F3C71C72D1B5154), !dbg !101
  %119 = tail call double @llvm.fma.f64(double %118, double %114, double 0x3F624924923BE72D), !dbg !101
  %120 = tail call double @llvm.fma.f64(double %119, double %114, double 0x3F8999999999A3C4), !dbg !101
  %121 = tail call double @llvm.fma.f64(double %120, double %114, double 0x3FB5555555555554), !dbg !101
  %122 = fsub double %105, %113, !dbg !101
  %123 = fmul double %122, 2.000000e+00, !dbg !101
  %124 = fneg double %113, !dbg !101
  %125 = tail call double @llvm.fma.f64(double %124, double %105, double %123), !dbg !101
  %126 = fmul double %111, %125, !dbg !101
  %127 = fmul double %114, %121, !dbg !101
  %128 = tail call double @llvm.fma.f64(double %127, double %113, double %126), !dbg !101
  %129 = xor i32 %104, -2147483648, !dbg !101
  %130 = tail call double @llvm.nvvm.lohi.i2d(i32 %129, i32 1127219200) #17, !dbg !101
  %131 = tail call double @llvm.nvvm.lohi.i2d(i32 -2147483648, i32 1127219200) #17, !dbg !101
  %132 = fsub double %130, %131, !dbg !101
  %133 = tail call double @llvm.fma.f64(double %132, double 0x3FE62E42FEFA39EF, double %113), !dbg !101
  %134 = fneg double %132, !dbg !101
  %135 = tail call double @llvm.fma.f64(double %134, double 0x3FE62E42FEFA39EF, double %133), !dbg !101
  %136 = fsub double %135, %113, !dbg !101
  %137 = fsub double %128, %136, !dbg !101
  %138 = tail call double @llvm.fma.f64(double %132, double 0x3C7ABC9E3B39803F, double %137), !dbg !101
  %139 = fadd double %133, %138, !dbg !101
  br label %146, !dbg !101

140:                                              ; preds = %84
  %141 = tail call double @llvm.fma.f64(double %85, double 0x7FF0000000000000, double 0x7FF0000000000000), !dbg !101
  %142 = tail call i32 @llvm.nvvm.d2i.hi(double %85) #17, !dbg !101
  %143 = and i32 %142, 2147483647, !dbg !101
  %144 = icmp eq i32 %143, 0, !dbg !101
  %145 = select i1 %144, double 0xFFF0000000000000, double %141, !dbg !101
  br label %146, !dbg !101

146:                                              ; preds = %140, %91
  %147 = phi double [ %139, %91 ], [ %145, %140 ], !dbg !101
  %148 = and i32 %57, 2, !dbg !97
  %149 = icmp eq i32 %148, 0, !dbg !97
  %150 = icmp eq i32 %59, 0, !dbg !97
  %151 = select i1 %150, double 0x3DE5DB65F9785EBA, double 0xBDA8FF8320FD8164, !dbg !97
  %152 = tail call double @llvm.nvvm.mul.rn.d(double %58, double %58) #17, !dbg !97
  %153 = tail call double @llvm.fma.f64(double %151, double %152, double %65), !dbg !97
  %154 = tail call double @llvm.fma.f64(double %153, double %152, double %67), !dbg !97
  %155 = tail call double @llvm.fma.f64(double %154, double %152, double %69), !dbg !97
  %156 = tail call double @llvm.fma.f64(double %155, double %152, double %71), !dbg !97
  %157 = tail call double @llvm.fma.f64(double %156, double %152, double %73), !dbg !97
  %158 = tail call double @llvm.fma.f64(double %157, double %152, double %76), !dbg !97
  %159 = tail call double @llvm.fma.f64(double %158, double %58, double %58), !dbg !97
  %160 = tail call double @llvm.fma.f64(double %158, double %152, double 1.000000e+00), !dbg !97
  %161 = select i1 %150, double %159, double %160, !dbg !97
  %162 = fsub double 0.000000e+00, %161, !dbg !97
  %163 = select i1 %149, double %161, double %162, !dbg !97
  %164 = fmul contract double %147, -2.000000e+00, !dbg !104
  %165 = tail call noundef double @llvm.sqrt.f64(double %164), !dbg !105
  %166 = fmul contract double %163, %165, !dbg !108
  ret double %166, !dbg !109

cusan_warn:                                       ; preds = %2
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !78, !cusan_instrumented !13
  br label %mem.cont, !dbg !78

cusan_warn45:                                     ; preds = %39
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !97, !cusan_instrumented !13
  br label %mem.cont46, !dbg !97

cusan_warn54:                                     ; preds = %56
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !97, !cusan_instrumented !13
  br label %mem.cont55, !dbg !97

cusan_warn61:                                     ; preds = %mem.cont55
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !97, !cusan_instrumented !13
  br label %mem.cont62, !dbg !97
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local noundef double @_Z13updateWeightsPdS_i(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #4 !dbg !110 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !111
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !111
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !111
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !111
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !111
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !111
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !111
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !111
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !111
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !111
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !111
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !111
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !111
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !111
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !111
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !111
  %6 = add i32 %5, %4, !dbg !111
  %7 = add i32 %cusan_tid_x, %6, !dbg !111
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !111
  %9 = mul i32 %cusan_blk_z, %8, !dbg !111
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !111
  %11 = add i32 %10, %9, !dbg !111
  %12 = add i32 %cusan_blk_x, %11, !dbg !111
  %13 = mul i32 %12, %blockSize, !dbg !111
  %14 = add i32 %7, %13, !dbg !111
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !111
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !111
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !111
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !111
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !111
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !111
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !111
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !111
  %15 = icmp sgt i32 %2, 0, !dbg !111
  br i1 %15, label %.preheader.preheader, label %.loopexit, !dbg !112

.preheader.preheader:                             ; preds = %3
  br label %.preheader, !dbg !112

.preheader:                                       ; preds = %.preheader.preheader, %63
  %16 = phi double [ %66, %63 ], [ 0.000000e+00, %.preheader.preheader ]
  %17 = phi i32 [ %67, %63 ], [ 0, %.preheader.preheader ]
  %18 = zext nneg i32 %17 to i64, !dbg !113
  %19 = getelementptr inbounds nuw double, ptr %0, i64 %18, !dbg !113
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !113
  %cusan_gepPtrInt = ptrtoint ptr %19 to i64, !dbg !113
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 47, !dbg !113
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !113
  %cusan_dynOff = mul i64 %cusan_isLocal, 7, !dbg !113
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !113
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !113
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !113
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !113
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !113
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !113
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !113
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !113
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !113
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !113
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !113
  %cusan_ptrInt = ptrtoint ptr %19 to i64, !dbg !113
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !113
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152780767118491649, !dbg !113
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !113
  %cusan_isLocalShifted19 = lshr i64 %cusan_ptrInt, 47, !dbg !113
  %cusan_isLocal20 = and i64 %cusan_isLocalShifted19, 1, !dbg !113
  %cusan_dynOff21 = mul i64 %cusan_isLocal20, 7, !dbg !113
  %cusan_dynOff22 = add i64 %cusan_dynOff21, 41, !dbg !113
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !113
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !113
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !113
  %cusan_isLocali1 = trunc i64 %cusan_isLocal20 to i1, !dbg !113
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !113
  %cusan_tagPart23 = lshr i64 %cusan_ptrInt, %cusan_dynOff22, !dbg !113
  %cusan_tag24 = and i64 %cusan_tagPart23, 63, !dbg !113
  %cusan_alignMask = shl i64 8, %cusan_tag24, !dbg !113
  %cusan_alignMask25 = sub i64 %cusan_alignMask, 1, !dbg !113
  %cusan_alignMask26 = xor i64 %cusan_alignMask25, -1, !dbg !113
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask26, !dbg !113
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !113
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !113
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !113
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !113
  %cusan_isInvalid27 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !113
  %cusan_accessOff = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !113
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 8, !dbg !113
  %cusan_isInvalid28 = or i1 %cusan_isInvalid27, %cusan_isInvalidLeft, !dbg !113
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid28, %cusan_isInvalidPtr, !dbg !113
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !113
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn, label %mem.cont, !dbg !113, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %.preheader
  %20 = load double, ptr %cusan_rawPtr, align 8, !dbg !113, !tbaa !50, !cusan_instrumented !13
  %21 = getelementptr inbounds nuw double, ptr %1, i64 %18, !dbg !114
  %cusan_origPtrInt3 = ptrtoint ptr %1 to i64, !dbg !114
  %cusan_gepPtrInt4 = ptrtoint ptr %21 to i64, !dbg !114
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 47, !dbg !114
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !114
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 7, !dbg !114
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !114
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !114
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !114
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !114
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !114
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !114
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !114
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !114
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !114
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !114
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !114
  %cusan_ptrInt29 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !114
  %cusan_isInvalidPtr30 = icmp uge i64 %cusan_ptrInt29, -9223372036854775808, !dbg !114
  %cusan_rawPtrInt31 = and i64 %cusan_ptrInt29, -1152780767118491649, !dbg !114
  %cusan_rawPtr32 = inttoptr i64 %cusan_rawPtrInt31 to ptr, !dbg !114
  %cusan_isLocalShifted33 = lshr i64 %cusan_ptrInt29, 47, !dbg !114
  %cusan_isLocal34 = and i64 %cusan_isLocalShifted33, 1, !dbg !114
  %cusan_dynOff35 = mul i64 %cusan_isLocal34, 7, !dbg !114
  %cusan_dynOff36 = add i64 %cusan_dynOff35, 41, !dbg !114
  %cusan_ptrEpoch37 = lshr i64 %cusan_ptrInt29, 54, !dbg !114
  %cusan_ptrEpochCast38 = trunc i64 %cusan_ptrEpoch37 to i8, !dbg !114
  %cusan_isEpochInvalid39 = icmp ugt i8 %cusan_ptrEpochCast38, %cusan_epochRem, !dbg !114
  %cusan_isLocali140 = trunc i64 %cusan_isLocal34 to i1, !dbg !114
  %cusan_isEpochInvalidOrPtr41 = and i1 %cusan_isEpochInvalid39, %cusan_isLocali140, !dbg !114
  %cusan_tagPart42 = lshr i64 %cusan_ptrInt29, %cusan_dynOff36, !dbg !114
  %cusan_tag43 = and i64 %cusan_tagPart42, 63, !dbg !114
  %cusan_alignMask44 = shl i64 8, %cusan_tag43, !dbg !114
  %cusan_alignMask45 = sub i64 %cusan_alignMask44, 1, !dbg !114
  %cusan_alignMask46 = xor i64 %cusan_alignMask45, -1, !dbg !114
  %cusan_alignedPtrInt47 = and i64 %cusan_rawPtrInt31, %cusan_alignMask46, !dbg !114
  %cusan_alignedPtr48 = inttoptr i64 %cusan_alignedPtrInt47 to ptr, !dbg !114
  %cusan_exactSize49 = load i64, ptr %cusan_alignedPtr48, align 8, !dbg !114
  %cusan_bound50 = add i64 %cusan_rawPtrInt31, 8, !dbg !114
  %cusan_sizeBound51 = add i64 %cusan_alignedPtrInt47, %cusan_exactSize49, !dbg !114
  %cusan_isInvalid52 = icmp ugt i64 %cusan_bound50, %cusan_sizeBound51, !dbg !114
  %cusan_accessOff53 = sub i64 %cusan_rawPtrInt31, %cusan_alignedPtrInt47, !dbg !114
  %cusan_isInvalidLeft54 = icmp slt i64 %cusan_accessOff53, 8, !dbg !114
  %cusan_isInvalid55 = or i1 %cusan_isInvalid52, %cusan_isInvalidLeft54, !dbg !114
  %cusan_isInvalidFinal56 = or i1 %cusan_isInvalid55, %cusan_isInvalidPtr30, !dbg !114
  %cusan_isInvalidOrEpoch57 = or i1 %cusan_isInvalidFinal56, %cusan_isEpochInvalidOrPtr41, !dbg !114
  br i1 %cusan_isInvalidOrEpoch57, label %cusan_warn58, label %mem.cont59, !dbg !114, !prof !18

mem.cont59:                                       ; preds = %cusan_warn58, %mem.cont
  %22 = load double, ptr %cusan_rawPtr32, align 8, !dbg !114, !tbaa !50, !cusan_instrumented !13
  %23 = tail call double @llvm.fma.f64(double %22, double 0x3FF71547652B82FE, double 0x4338000000000000), !dbg !115
  %24 = tail call i32 @llvm.nvvm.d2i.lo(double %23) #17, !dbg !115
  %25 = tail call double @llvm.nvvm.add.rn.d(double %23, double 0xC338000000000000) #17, !dbg !115
  %26 = tail call double @llvm.fma.f64(double %25, double 0xBFE62E42FEFA39EF, double %22), !dbg !115
  %27 = tail call double @llvm.fma.f64(double %25, double 0xBC7ABC9E3B39803F, double %26), !dbg !115
  %28 = tail call double @llvm.fma.f64(double %27, double 0x3E5ADE1569CE2BDF, double 0x3E928AF3FCA213EA), !dbg !115
  %29 = tail call double @llvm.fma.f64(double %28, double %27, double 0x3EC71DEE62401315), !dbg !115
  %30 = tail call double @llvm.fma.f64(double %29, double %27, double 0x3EFA01997C89EB71), !dbg !115
  %31 = tail call double @llvm.fma.f64(double %30, double %27, double 0x3F2A01A014761F65), !dbg !115
  %32 = tail call double @llvm.fma.f64(double %31, double %27, double 0x3F56C16C1852B7AF), !dbg !115
  %33 = tail call double @llvm.fma.f64(double %32, double %27, double 0x3F81111111122322), !dbg !115
  %34 = tail call double @llvm.fma.f64(double %33, double %27, double 0x3FA55555555502A1), !dbg !115
  %35 = tail call double @llvm.fma.f64(double %34, double %27, double 0x3FC5555555555511), !dbg !115
  %36 = tail call double @llvm.fma.f64(double %35, double %27, double 0x3FE000000000000B), !dbg !115
  %37 = tail call double @llvm.fma.f64(double %36, double %27, double 1.000000e+00), !dbg !115
  %38 = tail call double @llvm.fma.f64(double %37, double %27, double 1.000000e+00), !dbg !115
  %39 = tail call i32 @llvm.nvvm.d2i.lo(double %38) #17, !dbg !115
  %40 = tail call i32 @llvm.nvvm.d2i.hi(double %38) #17, !dbg !115
  %41 = shl i32 %24, 20, !dbg !115
  %42 = add i32 %40, %41, !dbg !115
  %43 = tail call double @llvm.nvvm.lohi.i2d(i32 %39, i32 %42) #17, !dbg !115
  %44 = tail call i32 @llvm.nvvm.d2i.hi(double %22) #17, !dbg !115
  %45 = bitcast i32 %44 to float, !dbg !115
  %46 = tail call float @llvm.nvvm.fabs.f32(float %45), !dbg !115
  %47 = fcmp olt float %46, 0x4010C46560000000, !dbg !115
  br i1 %47, label %63, label %48, !dbg !115

48:                                               ; preds = %mem.cont59
  %49 = fcmp olt double %22, 0.000000e+00, !dbg !115
  %50 = fadd double %22, 0x7FF0000000000000, !dbg !115
  %51 = select i1 %49, double 0.000000e+00, double %50, !dbg !115
  %52 = fcmp olt float %46, 0x4010E90000000000, !dbg !115
  br i1 %52, label %53, label %63, !dbg !115

53:                                               ; preds = %48
  %54 = sdiv i32 %24, 2, !dbg !115
  %55 = shl i32 %54, 20, !dbg !115
  %56 = add i32 %40, %55, !dbg !115
  %57 = tail call double @llvm.nvvm.lohi.i2d(i32 %39, i32 %56) #17, !dbg !115
  %58 = sub nsw i32 %24, %54, !dbg !115
  %59 = shl i32 %58, 20, !dbg !115
  %60 = add nsw i32 %59, 1072693248, !dbg !115
  %61 = tail call double @llvm.nvvm.lohi.i2d(i32 0, i32 %60) #17, !dbg !115
  %62 = fmul double %61, %57, !dbg !115
  br label %63, !dbg !115

63:                                               ; preds = %53, %48, %mem.cont59
  %64 = phi double [ %43, %mem.cont59 ], [ %62, %53 ], [ %51, %48 ], !dbg !115
  %65 = fmul contract double %20, %64, !dbg !118
  %cusan_ptrInt60 = ptrtoint ptr %cusan_newGEP to i64, !dbg !119
  %cusan_isInvalidPtr61 = icmp uge i64 %cusan_ptrInt60, -9223372036854775808, !dbg !119
  %cusan_rawPtrInt62 = and i64 %cusan_ptrInt60, -1152780767118491649, !dbg !119
  %cusan_rawPtr63 = inttoptr i64 %cusan_rawPtrInt62 to ptr, !dbg !119
  store double %65, ptr %cusan_rawPtr63, align 8, !dbg !119, !tbaa !50
  %66 = fadd contract double %16, %65, !dbg !120
  %67 = add nuw nsw i32 %17, 1, !dbg !121
  %68 = icmp eq i32 %67, %2, !dbg !111
  br i1 %68, label %.loopexit.loopexit, label %.preheader, !dbg !112, !llvm.loop !122

.loopexit.loopexit:                               ; preds = %63
  br label %.loopexit, !dbg !124

.loopexit:                                        ; preds = %.loopexit.loopexit, %3
  %69 = phi double [ 0.000000e+00, %3 ], [ %66, %.loopexit.loopexit ], !dbg !125
  ret double %69, !dbg !124

cusan_warn:                                       ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !13
  br label %mem.cont, !dbg !113

cusan_warn58:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !114, !cusan_instrumented !13
  br label %mem.cont59, !dbg !114
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local noundef i32 @_Z12findIndexBinPdiid(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, double noundef %3) local_unnamed_addr #5 !dbg !126 {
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
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %16 = icmp sgt i32 %2, %1
  br i1 %16, label %.preheader7.preheader, label %.loopexit, !dbg !127

.preheader7.preheader:                            ; preds = %4
  br label %.preheader7, !dbg !128

.preheader7:                                      ; preds = %.preheader7.preheader, %44
  %17 = phi i32 [ %49, %44 ], [ %2, %.preheader7.preheader ]
  %18 = phi i32 [ %48, %44 ], [ %1, %.preheader7.preheader ]
  %19 = sub nsw i32 %17, %18, !dbg !129
  %20 = sdiv i32 %19, 2, !dbg !130
  %21 = add nsw i32 %20, %18, !dbg !131
  %22 = sext i32 %21 to i64, !dbg !132
  %23 = getelementptr inbounds double, ptr %0, i64 %22, !dbg !132
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !132
  %cusan_gepPtrInt = ptrtoint ptr %23 to i64, !dbg !132
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 47, !dbg !132
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !132
  %cusan_dynOff = mul i64 %cusan_isLocal, 7, !dbg !132
  %cusan_dynOff18 = add i64 %cusan_dynOff, 41, !dbg !132
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff18, !dbg !132
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !132
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !132
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !132
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !132
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !132
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !132
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !132
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !132
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !132
  %cusan_ptrInt = ptrtoint ptr %23 to i64, !dbg !132
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !132
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152780767118491649, !dbg !132
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !132
  %cusan_isLocalShifted51 = lshr i64 %cusan_ptrInt, 47, !dbg !132
  %cusan_isLocal52 = and i64 %cusan_isLocalShifted51, 1, !dbg !132
  %cusan_dynOff53 = mul i64 %cusan_isLocal52, 7, !dbg !132
  %cusan_dynOff54 = add i64 %cusan_dynOff53, 41, !dbg !132
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !132
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !132
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !132
  %cusan_isLocali1 = trunc i64 %cusan_isLocal52 to i1, !dbg !132
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !132
  %cusan_tagPart55 = lshr i64 %cusan_ptrInt, %cusan_dynOff54, !dbg !132
  %cusan_tag56 = and i64 %cusan_tagPart55, 63, !dbg !132
  %cusan_alignMask = shl i64 8, %cusan_tag56, !dbg !132
  %cusan_alignMask57 = sub i64 %cusan_alignMask, 1, !dbg !132
  %cusan_alignMask58 = xor i64 %cusan_alignMask57, -1, !dbg !132
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask58, !dbg !132
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !132
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !132
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !132
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !132
  %cusan_isInvalid59 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !132
  %cusan_accessOff = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !132
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 8, !dbg !132
  %cusan_isInvalid60 = or i1 %cusan_isInvalid59, %cusan_isInvalidLeft, !dbg !132
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid60, %cusan_isInvalidPtr, !dbg !132
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !132
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn, label %mem.cont, !dbg !132, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %.preheader7
  %24 = load double, ptr %cusan_rawPtr, align 8, !dbg !132, !tbaa !50, !cusan_instrumented !13
  %25 = fcmp contract ult double %24, %3, !dbg !133
  br i1 %25, label %44, label %26, !dbg !133

26:                                               ; preds = %mem.cont
  %27 = icmp eq i32 %21, 0, !dbg !134
  br i1 %27, label %.loopexit.loopexit, label %28, !dbg !134

28:                                               ; preds = %26
  %29 = getelementptr i8, ptr %cusan_newGEP, i64 -8, !dbg !135
  %cusan_origPtrInt19 = ptrtoint ptr %cusan_newGEP to i64, !dbg !135
  %cusan_gepPtrInt20 = ptrtoint ptr %29 to i64, !dbg !135
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 47, !dbg !135
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !135
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 7, !dbg !135
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !135
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !135
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !135
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !135
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !135
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !135
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !135
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !135
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !135
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !135
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !135
  %cusan_ptrInt61 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !135
  %cusan_isInvalidPtr62 = icmp uge i64 %cusan_ptrInt61, -9223372036854775808, !dbg !135
  %cusan_rawPtrInt63 = and i64 %cusan_ptrInt61, -1152780767118491649, !dbg !135
  %cusan_rawPtr64 = inttoptr i64 %cusan_rawPtrInt63 to ptr, !dbg !135
  %cusan_isLocalShifted65 = lshr i64 %cusan_ptrInt61, 47, !dbg !135
  %cusan_isLocal66 = and i64 %cusan_isLocalShifted65, 1, !dbg !135
  %cusan_dynOff67 = mul i64 %cusan_isLocal66, 7, !dbg !135
  %cusan_dynOff68 = add i64 %cusan_dynOff67, 41, !dbg !135
  %cusan_ptrEpoch69 = lshr i64 %cusan_ptrInt61, 54, !dbg !135
  %cusan_ptrEpochCast70 = trunc i64 %cusan_ptrEpoch69 to i8, !dbg !135
  %cusan_isEpochInvalid71 = icmp ugt i8 %cusan_ptrEpochCast70, %cusan_epochRem, !dbg !135
  %cusan_isLocali172 = trunc i64 %cusan_isLocal66 to i1, !dbg !135
  %cusan_isEpochInvalidOrPtr73 = and i1 %cusan_isEpochInvalid71, %cusan_isLocali172, !dbg !135
  %cusan_tagPart74 = lshr i64 %cusan_ptrInt61, %cusan_dynOff68, !dbg !135
  %cusan_tag75 = and i64 %cusan_tagPart74, 63, !dbg !135
  %cusan_alignMask76 = shl i64 8, %cusan_tag75, !dbg !135
  %cusan_alignMask77 = sub i64 %cusan_alignMask76, 1, !dbg !135
  %cusan_alignMask78 = xor i64 %cusan_alignMask77, -1, !dbg !135
  %cusan_alignedPtrInt79 = and i64 %cusan_rawPtrInt63, %cusan_alignMask78, !dbg !135
  %cusan_alignedPtr80 = inttoptr i64 %cusan_alignedPtrInt79 to ptr, !dbg !135
  %cusan_exactSize81 = load i64, ptr %cusan_alignedPtr80, align 8, !dbg !135
  %cusan_bound82 = add i64 %cusan_rawPtrInt63, 8, !dbg !135
  %cusan_sizeBound83 = add i64 %cusan_alignedPtrInt79, %cusan_exactSize81, !dbg !135
  %cusan_isInvalid84 = icmp ugt i64 %cusan_bound82, %cusan_sizeBound83, !dbg !135
  %cusan_accessOff85 = sub i64 %cusan_rawPtrInt63, %cusan_alignedPtrInt79, !dbg !135
  %cusan_isInvalidLeft86 = icmp slt i64 %cusan_accessOff85, 8, !dbg !135
  %cusan_isInvalid87 = or i1 %cusan_isInvalid84, %cusan_isInvalidLeft86, !dbg !135
  %cusan_isInvalidFinal88 = or i1 %cusan_isInvalid87, %cusan_isInvalidPtr62, !dbg !135
  %cusan_isInvalidOrEpoch89 = or i1 %cusan_isInvalidFinal88, %cusan_isEpochInvalidOrPtr73, !dbg !135
  br i1 %cusan_isInvalidOrEpoch89, label %cusan_warn90, label %mem.cont91, !dbg !135, !prof !18

mem.cont91:                                       ; preds = %cusan_warn90, %28
  %30 = load double, ptr %cusan_rawPtr64, align 8, !dbg !135, !tbaa !50, !cusan_instrumented !13
  %31 = fcmp contract olt double %30, %3, !dbg !136
  br i1 %31, label %.loopexit.loopexit, label %32, !dbg !136

32:                                               ; preds = %mem.cont91
  %33 = fcmp contract oeq double %30, %3, !dbg !137
  br i1 %33, label %.preheader.preheader, label %44, !dbg !137

.preheader.preheader:                             ; preds = %32
  br label %.preheader, !dbg !138

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont122
  %34 = phi i32 [ %41, %mem.cont122 ], [ %21, %.preheader.preheader ], !dbg !139
  %35 = sext i32 %34 to i64, !dbg !140
  %36 = getelementptr inbounds double, ptr %0, i64 %35, !dbg !140
  %cusan_origPtrInt35 = ptrtoint ptr %0 to i64, !dbg !140
  %cusan_gepPtrInt36 = ptrtoint ptr %36 to i64, !dbg !140
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 47, !dbg !140
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !140
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 7, !dbg !140
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !140
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !140
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !140
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !140
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !140
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !140
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !140
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !140
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !140
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !140
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !140
  %cusan_ptrInt92 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !140
  %cusan_isInvalidPtr93 = icmp uge i64 %cusan_ptrInt92, -9223372036854775808, !dbg !140
  %cusan_rawPtrInt94 = and i64 %cusan_ptrInt92, -1152780767118491649, !dbg !140
  %cusan_rawPtr95 = inttoptr i64 %cusan_rawPtrInt94 to ptr, !dbg !140
  %cusan_isLocalShifted96 = lshr i64 %cusan_ptrInt92, 47, !dbg !140
  %cusan_isLocal97 = and i64 %cusan_isLocalShifted96, 1, !dbg !140
  %cusan_dynOff98 = mul i64 %cusan_isLocal97, 7, !dbg !140
  %cusan_dynOff99 = add i64 %cusan_dynOff98, 41, !dbg !140
  %cusan_ptrEpoch100 = lshr i64 %cusan_ptrInt92, 54, !dbg !140
  %cusan_ptrEpochCast101 = trunc i64 %cusan_ptrEpoch100 to i8, !dbg !140
  %cusan_isEpochInvalid102 = icmp ugt i8 %cusan_ptrEpochCast101, %cusan_epochRem, !dbg !140
  %cusan_isLocali1103 = trunc i64 %cusan_isLocal97 to i1, !dbg !140
  %cusan_isEpochInvalidOrPtr104 = and i1 %cusan_isEpochInvalid102, %cusan_isLocali1103, !dbg !140
  %cusan_tagPart105 = lshr i64 %cusan_ptrInt92, %cusan_dynOff99, !dbg !140
  %cusan_tag106 = and i64 %cusan_tagPart105, 63, !dbg !140
  %cusan_alignMask107 = shl i64 8, %cusan_tag106, !dbg !140
  %cusan_alignMask108 = sub i64 %cusan_alignMask107, 1, !dbg !140
  %cusan_alignMask109 = xor i64 %cusan_alignMask108, -1, !dbg !140
  %cusan_alignedPtrInt110 = and i64 %cusan_rawPtrInt94, %cusan_alignMask109, !dbg !140
  %cusan_alignedPtr111 = inttoptr i64 %cusan_alignedPtrInt110 to ptr, !dbg !140
  %cusan_exactSize112 = load i64, ptr %cusan_alignedPtr111, align 8, !dbg !140
  %cusan_bound113 = add i64 %cusan_rawPtrInt94, 8, !dbg !140
  %cusan_sizeBound114 = add i64 %cusan_alignedPtrInt110, %cusan_exactSize112, !dbg !140
  %cusan_isInvalid115 = icmp ugt i64 %cusan_bound113, %cusan_sizeBound114, !dbg !140
  %cusan_accessOff116 = sub i64 %cusan_rawPtrInt94, %cusan_alignedPtrInt110, !dbg !140
  %cusan_isInvalidLeft117 = icmp slt i64 %cusan_accessOff116, 8, !dbg !140
  %cusan_isInvalid118 = or i1 %cusan_isInvalid115, %cusan_isInvalidLeft117, !dbg !140
  %cusan_isInvalidFinal119 = or i1 %cusan_isInvalid118, %cusan_isInvalidPtr93, !dbg !140
  %cusan_isInvalidOrEpoch120 = or i1 %cusan_isInvalidFinal119, %cusan_isEpochInvalidOrPtr104, !dbg !140
  br i1 %cusan_isInvalidOrEpoch120, label %cusan_warn121, label %mem.cont122, !dbg !140, !prof !18

mem.cont122:                                      ; preds = %cusan_warn121, %.preheader
  %37 = load double, ptr %cusan_rawPtr95, align 8, !dbg !140, !tbaa !50, !cusan_instrumented !13
  %38 = fcmp contract oeq double %37, %3, !dbg !141
  %39 = icmp sgt i32 %34, -1, !dbg !142
  %40 = and i1 %39, %38, !dbg !142
  %41 = add nsw i32 %34, -1, !dbg !143
  br i1 %40, label %.preheader, label %42, !dbg !138, !llvm.loop !144

42:                                               ; preds = %mem.cont122
  %.lcssa = phi i32 [ %34, %mem.cont122 ], !dbg !139
  %43 = add nsw i32 %.lcssa, 1, !dbg !145
  br label %.loopexit, !dbg !146

44:                                               ; preds = %32, %mem.cont
  %45 = fcmp contract ogt double %24, %3, !dbg !147
  %46 = add nsw i32 %21, -1, !dbg !147
  %47 = add nsw i32 %21, 1, !dbg !147
  %48 = select i1 %45, i32 %18, i32 %47, !dbg !147
  %49 = select i1 %45, i32 %46, i32 %17, !dbg !147
  %50 = icmp sgt i32 %49, %48, !dbg !148
  br i1 %50, label %.preheader7, label %.loopexit.loopexit, !dbg !128, !llvm.loop !149

.loopexit.loopexit:                               ; preds = %26, %mem.cont91, %44
  %.ph = phi i32 [ -1, %44 ], [ %21, %mem.cont91 ], [ 0, %26 ]
  br label %.loopexit, !dbg !151

.loopexit:                                        ; preds = %.loopexit.loopexit, %42, %4
  %51 = phi i32 [ -1, %4 ], [ %43, %42 ], [ %.ph, %.loopexit.loopexit ], !dbg !139
  ret i32 %51, !dbg !151

cusan_warn:                                       ; preds = %.preheader7
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !132, !cusan_instrumented !13
  br label %mem.cont, !dbg !132

cusan_warn90:                                     ; preds = %28
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !135, !cusan_instrumented !13
  br label %mem.cont91, !dbg !135

cusan_warn121:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !140, !cusan_instrumented !13
  br label %mem.cont122, !dbg !140
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local noundef double @_Z16dev_round_doubled(double noundef %0) local_unnamed_addr #6 !dbg !152 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !153
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !153
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !153
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !153
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !153
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !153
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !153
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !153
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !153
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !153
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !153
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !153
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !153
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !153
  %2 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !153
  %3 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !153
  %4 = add i32 %3, %2, !dbg !153
  %5 = add i32 %cusan_tid_x, %4, !dbg !153
  %6 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !153
  %7 = mul i32 %cusan_blk_z, %6, !dbg !153
  %8 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !153
  %9 = add i32 %8, %7, !dbg !153
  %10 = add i32 %cusan_blk_x, %9, !dbg !153
  %11 = mul i32 %10, %blockSize, !dbg !153
  %12 = add i32 %5, %11, !dbg !153
  %cusan_epochIdx = urem i32 %12, 524288, !dbg !153
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !153
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !153
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !153
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !153
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !153
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !153
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !153
  %13 = fptosi double %0 to i32, !dbg !153
  %14 = sitofp i32 %13 to double, !dbg !154
  ret double %14, !dbg !155
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z17find_index_kernelPdS_S_S_S_S_S_i(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4, ptr noundef writeonly captures(none) %5, ptr noundef readnone captures(none) %6, i32 noundef %7) local_unnamed_addr #7 !dbg !156 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !157
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !157
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !157
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !157
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !157
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !157
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !157
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !157
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !157
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !157
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !157
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !157
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !157
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !157
  %9 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !157
  %10 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !157
  %11 = add i32 %10, %9, !dbg !157
  %12 = add i32 %cusan_tid_x, %11, !dbg !157
  %13 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !157
  %14 = mul i32 %cusan_blk_z, %13, !dbg !157
  %15 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !157
  %16 = add i32 %15, %14, !dbg !157
  %17 = add i32 %cusan_blk_x, %16, !dbg !157
  %18 = mul i32 %17, %blockSize, !dbg !157
  %19 = add i32 %12, %18, !dbg !157
  %cusan_epochIdx = urem i32 %19, 524288, !dbg !157
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !157
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !157
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !157
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !157
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !157
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !157
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !157
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !157
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !161
  %22 = mul i32 %21, %20, !dbg !164
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !165
  %24 = add i32 %22, %23, !dbg !168
  %25 = icmp slt i32 %24, %7, !dbg !169
  br i1 %25, label %26, label %52, !dbg !169

26:                                               ; preds = %8
  %27 = icmp sgt i32 %7, 0, !dbg !170
  %28 = sext i32 %24 to i64
  br i1 %27, label %29, label %.loopexit, !dbg !171

29:                                               ; preds = %26
  %30 = getelementptr inbounds double, ptr %3, i64 %28
  %cusan_origPtrInt = ptrtoint ptr %3 to i64
  %cusan_gepPtrInt = ptrtoint ptr %30 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 47
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 7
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
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152780767118491649
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt, 47
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 7
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem
  %cusan_isLocali1 = trunc i64 %cusan_isLocal85 to i1
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1
  %cusan_tagPart88 = lshr i64 %cusan_ptrInt, %cusan_dynOff87
  %cusan_tag89 = and i64 %cusan_tagPart88, 63
  %cusan_alignMask = shl i64 8, %cusan_tag89
  %cusan_alignMask90 = sub i64 %cusan_alignMask, 1
  %cusan_alignMask91 = xor i64 %cusan_alignMask90, -1
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask91
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8
  %cusan_bound = add i64 %cusan_rawPtrInt, 8
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize
  %cusan_isInvalid92 = icmp ugt i64 %cusan_bound, %cusan_sizeBound
  %cusan_accessOff = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 8
  %cusan_isInvalid93 = or i1 %cusan_isInvalid92, %cusan_isInvalidLeft
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid93, %cusan_isInvalidPtr
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn, label %mem.cont, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %29
  %31 = load double, ptr %cusan_rawPtr, align 8, !tbaa !50, !cusan_instrumented !13
  br label %32, !dbg !171

32:                                               ; preds = %38, %mem.cont
  %33 = phi i32 [ 0, %mem.cont ], [ %39, %38 ]
  %34 = zext nneg i32 %33 to i64, !dbg !172
  %35 = getelementptr inbounds nuw double, ptr %2, i64 %34, !dbg !172
  %cusan_origPtrInt4 = ptrtoint ptr %2 to i64, !dbg !172
  %cusan_gepPtrInt5 = ptrtoint ptr %35 to i64, !dbg !172
  %cusan_isLocalShifted6 = lshr i64 %cusan_origPtrInt4, 47, !dbg !172
  %cusan_isLocal7 = and i64 %cusan_isLocalShifted6, 1, !dbg !172
  %cusan_dynOff8 = mul i64 %cusan_isLocal7, 7, !dbg !172
  %cusan_dynOff9 = add i64 %cusan_dynOff8, 41, !dbg !172
  %cusan_tagPart10 = lshr i64 %cusan_origPtrInt4, %cusan_dynOff9, !dbg !172
  %cusan_tag11 = and i64 %cusan_tagPart10, 63, !dbg !172
  %cusan_shiftBaseSize12 = add i64 %cusan_tag11, 3, !dbg !172
  %cusan_leastBits13 = xor i64 %cusan_origPtrInt4, %cusan_gepPtrInt5, !dbg !172
  %cusan_isInvalid14 = lshr i64 %cusan_leastBits13, %cusan_shiftBaseSize12, !dbg !172
  %cusan_isInvalidCmp15 = icmp ugt i64 %cusan_isInvalid14, 0, !dbg !172
  %cusan_isInvalidZExt16 = zext i1 %cusan_isInvalidCmp15 to i64, !dbg !172
  %cusan_isInvalidShifted17 = shl i64 %cusan_isInvalidZExt16, 63, !dbg !172
  %cusan_newGEPInt18 = or i64 %cusan_gepPtrInt5, %cusan_isInvalidShifted17, !dbg !172
  %cusan_newGEP19 = inttoptr i64 %cusan_newGEPInt18 to ptr, !dbg !172
  %cusan_ptrInt94 = ptrtoint ptr %cusan_newGEP19 to i64, !dbg !172
  %cusan_isInvalidPtr95 = icmp uge i64 %cusan_ptrInt94, -9223372036854775808, !dbg !172
  %cusan_rawPtrInt96 = and i64 %cusan_ptrInt94, -1152780767118491649, !dbg !172
  %cusan_rawPtr97 = inttoptr i64 %cusan_rawPtrInt96 to ptr, !dbg !172
  %cusan_isLocalShifted98 = lshr i64 %cusan_ptrInt94, 47, !dbg !172
  %cusan_isLocal99 = and i64 %cusan_isLocalShifted98, 1, !dbg !172
  %cusan_dynOff100 = mul i64 %cusan_isLocal99, 7, !dbg !172
  %cusan_dynOff101 = add i64 %cusan_dynOff100, 41, !dbg !172
  %cusan_ptrEpoch102 = lshr i64 %cusan_ptrInt94, 54, !dbg !172
  %cusan_ptrEpochCast103 = trunc i64 %cusan_ptrEpoch102 to i8, !dbg !172
  %cusan_isEpochInvalid104 = icmp ugt i8 %cusan_ptrEpochCast103, %cusan_epochRem, !dbg !172
  %cusan_isLocali1105 = trunc i64 %cusan_isLocal99 to i1, !dbg !172
  %cusan_isEpochInvalidOrPtr106 = and i1 %cusan_isEpochInvalid104, %cusan_isLocali1105, !dbg !172
  %cusan_tagPart107 = lshr i64 %cusan_ptrInt94, %cusan_dynOff101, !dbg !172
  %cusan_tag108 = and i64 %cusan_tagPart107, 63, !dbg !172
  %cusan_alignMask109 = shl i64 8, %cusan_tag108, !dbg !172
  %cusan_alignMask110 = sub i64 %cusan_alignMask109, 1, !dbg !172
  %cusan_alignMask111 = xor i64 %cusan_alignMask110, -1, !dbg !172
  %cusan_alignedPtrInt112 = and i64 %cusan_rawPtrInt96, %cusan_alignMask111, !dbg !172
  %cusan_alignedPtr113 = inttoptr i64 %cusan_alignedPtrInt112 to ptr, !dbg !172
  %cusan_exactSize114 = load i64, ptr %cusan_alignedPtr113, align 8, !dbg !172
  %cusan_bound115 = add i64 %cusan_rawPtrInt96, 8, !dbg !172
  %cusan_sizeBound116 = add i64 %cusan_alignedPtrInt112, %cusan_exactSize114, !dbg !172
  %cusan_isInvalid117 = icmp ugt i64 %cusan_bound115, %cusan_sizeBound116, !dbg !172
  %cusan_accessOff118 = sub i64 %cusan_rawPtrInt96, %cusan_alignedPtrInt112, !dbg !172
  %cusan_isInvalidLeft119 = icmp slt i64 %cusan_accessOff118, 8, !dbg !172
  %cusan_isInvalid120 = or i1 %cusan_isInvalid117, %cusan_isInvalidLeft119, !dbg !172
  %cusan_isInvalidFinal121 = or i1 %cusan_isInvalid120, %cusan_isInvalidPtr95, !dbg !172
  %cusan_isInvalidOrEpoch122 = or i1 %cusan_isInvalidFinal121, %cusan_isEpochInvalidOrPtr106, !dbg !172
  br i1 %cusan_isInvalidOrEpoch122, label %cusan_warn123, label %mem.cont124, !dbg !172, !prof !18

mem.cont124:                                      ; preds = %cusan_warn123, %32
  %36 = load double, ptr %cusan_rawPtr97, align 8, !dbg !172, !tbaa !50, !cusan_instrumented !13
  %37 = fcmp contract ult double %36, %31, !dbg !173
  br i1 %37, label %38, label %.loopexit.loopexit, !dbg !173

38:                                               ; preds = %mem.cont124
  %39 = add nuw nsw i32 %33, 1, !dbg !174
  %40 = icmp eq i32 %39, %7, !dbg !170
  br i1 %40, label %.loopexit.loopexit, label %32, !dbg !171, !llvm.loop !175

.loopexit.loopexit:                               ; preds = %mem.cont124, %38
  %.ph = phi i32 [ %33, %mem.cont124 ], [ -1, %38 ]
  br label %.loopexit, !dbg !177

.loopexit:                                        ; preds = %.loopexit.loopexit, %26
  %41 = phi i32 [ -1, %26 ], [ %.ph, %.loopexit.loopexit ], !dbg !178
  %42 = icmp eq i32 %41, -1, !dbg !177
  %43 = add nsw i32 %7, -1
  %44 = select i1 %42, i32 %43, i32 %41, !dbg !177
  %45 = sext i32 %44 to i64, !dbg !179
  %46 = getelementptr inbounds double, ptr %0, i64 %45, !dbg !179
  %cusan_origPtrInt20 = ptrtoint ptr %0 to i64, !dbg !179
  %cusan_gepPtrInt21 = ptrtoint ptr %46 to i64, !dbg !179
  %cusan_isLocalShifted22 = lshr i64 %cusan_origPtrInt20, 47, !dbg !179
  %cusan_isLocal23 = and i64 %cusan_isLocalShifted22, 1, !dbg !179
  %cusan_dynOff24 = mul i64 %cusan_isLocal23, 7, !dbg !179
  %cusan_dynOff25 = add i64 %cusan_dynOff24, 41, !dbg !179
  %cusan_tagPart26 = lshr i64 %cusan_origPtrInt20, %cusan_dynOff25, !dbg !179
  %cusan_tag27 = and i64 %cusan_tagPart26, 63, !dbg !179
  %cusan_shiftBaseSize28 = add i64 %cusan_tag27, 3, !dbg !179
  %cusan_leastBits29 = xor i64 %cusan_origPtrInt20, %cusan_gepPtrInt21, !dbg !179
  %cusan_isInvalid30 = lshr i64 %cusan_leastBits29, %cusan_shiftBaseSize28, !dbg !179
  %cusan_isInvalidCmp31 = icmp ugt i64 %cusan_isInvalid30, 0, !dbg !179
  %cusan_isInvalidZExt32 = zext i1 %cusan_isInvalidCmp31 to i64, !dbg !179
  %cusan_isInvalidShifted33 = shl i64 %cusan_isInvalidZExt32, 63, !dbg !179
  %cusan_newGEPInt34 = or i64 %cusan_gepPtrInt21, %cusan_isInvalidShifted33, !dbg !179
  %cusan_newGEP35 = inttoptr i64 %cusan_newGEPInt34 to ptr, !dbg !179
  %cusan_ptrInt125 = ptrtoint ptr %cusan_newGEP35 to i64, !dbg !179
  %cusan_isInvalidPtr126 = icmp uge i64 %cusan_ptrInt125, -9223372036854775808, !dbg !179
  %cusan_rawPtrInt127 = and i64 %cusan_ptrInt125, -1152780767118491649, !dbg !179
  %cusan_rawPtr128 = inttoptr i64 %cusan_rawPtrInt127 to ptr, !dbg !179
  %cusan_isLocalShifted129 = lshr i64 %cusan_ptrInt125, 47, !dbg !179
  %cusan_isLocal130 = and i64 %cusan_isLocalShifted129, 1, !dbg !179
  %cusan_dynOff131 = mul i64 %cusan_isLocal130, 7, !dbg !179
  %cusan_dynOff132 = add i64 %cusan_dynOff131, 41, !dbg !179
  %cusan_ptrEpoch133 = lshr i64 %cusan_ptrInt125, 54, !dbg !179
  %cusan_ptrEpochCast134 = trunc i64 %cusan_ptrEpoch133 to i8, !dbg !179
  %cusan_isEpochInvalid135 = icmp ugt i8 %cusan_ptrEpochCast134, %cusan_epochRem, !dbg !179
  %cusan_isLocali1136 = trunc i64 %cusan_isLocal130 to i1, !dbg !179
  %cusan_isEpochInvalidOrPtr137 = and i1 %cusan_isEpochInvalid135, %cusan_isLocali1136, !dbg !179
  %cusan_tagPart138 = lshr i64 %cusan_ptrInt125, %cusan_dynOff132, !dbg !179
  %cusan_tag139 = and i64 %cusan_tagPart138, 63, !dbg !179
  %cusan_alignMask140 = shl i64 8, %cusan_tag139, !dbg !179
  %cusan_alignMask141 = sub i64 %cusan_alignMask140, 1, !dbg !179
  %cusan_alignMask142 = xor i64 %cusan_alignMask141, -1, !dbg !179
  %cusan_alignedPtrInt143 = and i64 %cusan_rawPtrInt127, %cusan_alignMask142, !dbg !179
  %cusan_alignedPtr144 = inttoptr i64 %cusan_alignedPtrInt143 to ptr, !dbg !179
  %cusan_exactSize145 = load i64, ptr %cusan_alignedPtr144, align 8, !dbg !179
  %cusan_bound146 = add i64 %cusan_rawPtrInt127, 8, !dbg !179
  %cusan_sizeBound147 = add i64 %cusan_alignedPtrInt143, %cusan_exactSize145, !dbg !179
  %cusan_isInvalid148 = icmp ugt i64 %cusan_bound146, %cusan_sizeBound147, !dbg !179
  %cusan_accessOff149 = sub i64 %cusan_rawPtrInt127, %cusan_alignedPtrInt143, !dbg !179
  %cusan_isInvalidLeft150 = icmp slt i64 %cusan_accessOff149, 8, !dbg !179
  %cusan_isInvalid151 = or i1 %cusan_isInvalid148, %cusan_isInvalidLeft150, !dbg !179
  %cusan_isInvalidFinal152 = or i1 %cusan_isInvalid151, %cusan_isInvalidPtr126, !dbg !179
  %cusan_isInvalidOrEpoch153 = or i1 %cusan_isInvalidFinal152, %cusan_isEpochInvalidOrPtr137, !dbg !179
  br i1 %cusan_isInvalidOrEpoch153, label %cusan_warn154, label %mem.cont155, !dbg !179, !prof !18

mem.cont155:                                      ; preds = %cusan_warn154, %.loopexit
  %47 = load double, ptr %cusan_rawPtr128, align 8, !dbg !179, !tbaa !50, !cusan_instrumented !13
  %48 = getelementptr inbounds double, ptr %4, i64 %28, !dbg !180
  %cusan_origPtrInt36 = ptrtoint ptr %4 to i64, !dbg !181
  %cusan_gepPtrInt37 = ptrtoint ptr %48 to i64, !dbg !181
  %cusan_isLocalShifted38 = lshr i64 %cusan_origPtrInt36, 47, !dbg !181
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !181
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 7, !dbg !181
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !181
  %cusan_tagPart42 = lshr i64 %cusan_origPtrInt36, %cusan_dynOff41, !dbg !181
  %cusan_tag43 = and i64 %cusan_tagPart42, 63, !dbg !181
  %cusan_shiftBaseSize44 = add i64 %cusan_tag43, 3, !dbg !181
  %cusan_leastBits45 = xor i64 %cusan_origPtrInt36, %cusan_gepPtrInt37, !dbg !181
  %cusan_isInvalid46 = lshr i64 %cusan_leastBits45, %cusan_shiftBaseSize44, !dbg !181
  %cusan_isInvalidCmp47 = icmp ugt i64 %cusan_isInvalid46, 0, !dbg !181
  %cusan_isInvalidZExt48 = zext i1 %cusan_isInvalidCmp47 to i64, !dbg !181
  %cusan_isInvalidShifted49 = shl i64 %cusan_isInvalidZExt48, 63, !dbg !181
  %cusan_newGEPInt50 = or i64 %cusan_gepPtrInt37, %cusan_isInvalidShifted49, !dbg !181
  %cusan_newGEP51 = inttoptr i64 %cusan_newGEPInt50 to ptr, !dbg !181
  %cusan_ptrInt156 = ptrtoint ptr %cusan_newGEP51 to i64, !dbg !181
  %cusan_isInvalidPtr157 = icmp uge i64 %cusan_ptrInt156, -9223372036854775808, !dbg !181
  %cusan_rawPtrInt158 = and i64 %cusan_ptrInt156, -1152780767118491649, !dbg !181
  %cusan_rawPtr159 = inttoptr i64 %cusan_rawPtrInt158 to ptr, !dbg !181
  %cusan_isLocalShifted160 = lshr i64 %cusan_ptrInt156, 47, !dbg !181
  %cusan_isLocal161 = and i64 %cusan_isLocalShifted160, 1, !dbg !181
  %cusan_dynOff162 = mul i64 %cusan_isLocal161, 7, !dbg !181
  %cusan_dynOff163 = add i64 %cusan_dynOff162, 41, !dbg !181
  %cusan_ptrEpoch164 = lshr i64 %cusan_ptrInt156, 54, !dbg !181
  %cusan_ptrEpochCast165 = trunc i64 %cusan_ptrEpoch164 to i8, !dbg !181
  %cusan_isEpochInvalid166 = icmp ugt i8 %cusan_ptrEpochCast165, %cusan_epochRem, !dbg !181
  %cusan_isLocali1167 = trunc i64 %cusan_isLocal161 to i1, !dbg !181
  %cusan_isEpochInvalidOrPtr168 = and i1 %cusan_isEpochInvalid166, %cusan_isLocali1167, !dbg !181
  %cusan_tagPart169 = lshr i64 %cusan_ptrInt156, %cusan_dynOff163, !dbg !181
  %cusan_tag170 = and i64 %cusan_tagPart169, 63, !dbg !181
  %cusan_alignMask171 = shl i64 8, %cusan_tag170, !dbg !181
  %cusan_alignMask172 = sub i64 %cusan_alignMask171, 1, !dbg !181
  %cusan_alignMask173 = xor i64 %cusan_alignMask172, -1, !dbg !181
  %cusan_alignedPtrInt174 = and i64 %cusan_rawPtrInt158, %cusan_alignMask173, !dbg !181
  %cusan_alignedPtr175 = inttoptr i64 %cusan_alignedPtrInt174 to ptr, !dbg !181
  %cusan_exactSize176 = load i64, ptr %cusan_alignedPtr175, align 8, !dbg !181
  %cusan_bound177 = add i64 %cusan_rawPtrInt158, 8, !dbg !181
  %cusan_sizeBound178 = add i64 %cusan_alignedPtrInt174, %cusan_exactSize176, !dbg !181
  %cusan_isInvalid179 = icmp ugt i64 %cusan_bound177, %cusan_sizeBound178, !dbg !181
  %cusan_accessOff180 = sub i64 %cusan_rawPtrInt158, %cusan_alignedPtrInt174, !dbg !181
  %cusan_isInvalidLeft181 = icmp slt i64 %cusan_accessOff180, 8, !dbg !181
  %cusan_isInvalid182 = or i1 %cusan_isInvalid179, %cusan_isInvalidLeft181, !dbg !181
  %cusan_isInvalidFinal183 = or i1 %cusan_isInvalid182, %cusan_isInvalidPtr157, !dbg !181
  %cusan_isInvalidOrEpoch184 = or i1 %cusan_isInvalidFinal183, %cusan_isEpochInvalidOrPtr168, !dbg !181
  br i1 %cusan_isInvalidOrEpoch184, label %cusan_warn185, label %mem.cont186, !dbg !181, !prof !18

mem.cont186:                                      ; preds = %cusan_warn185, %mem.cont155
  store double %47, ptr %cusan_rawPtr159, align 8, !dbg !181, !tbaa !50, !cusan_instrumented !13
  %49 = getelementptr inbounds double, ptr %1, i64 %45, !dbg !182
  %cusan_origPtrInt52 = ptrtoint ptr %1 to i64, !dbg !182
  %cusan_gepPtrInt53 = ptrtoint ptr %49 to i64, !dbg !182
  %cusan_isLocalShifted54 = lshr i64 %cusan_origPtrInt52, 47, !dbg !182
  %cusan_isLocal55 = and i64 %cusan_isLocalShifted54, 1, !dbg !182
  %cusan_dynOff56 = mul i64 %cusan_isLocal55, 7, !dbg !182
  %cusan_dynOff57 = add i64 %cusan_dynOff56, 41, !dbg !182
  %cusan_tagPart58 = lshr i64 %cusan_origPtrInt52, %cusan_dynOff57, !dbg !182
  %cusan_tag59 = and i64 %cusan_tagPart58, 63, !dbg !182
  %cusan_shiftBaseSize60 = add i64 %cusan_tag59, 3, !dbg !182
  %cusan_leastBits61 = xor i64 %cusan_origPtrInt52, %cusan_gepPtrInt53, !dbg !182
  %cusan_isInvalid62 = lshr i64 %cusan_leastBits61, %cusan_shiftBaseSize60, !dbg !182
  %cusan_isInvalidCmp63 = icmp ugt i64 %cusan_isInvalid62, 0, !dbg !182
  %cusan_isInvalidZExt64 = zext i1 %cusan_isInvalidCmp63 to i64, !dbg !182
  %cusan_isInvalidShifted65 = shl i64 %cusan_isInvalidZExt64, 63, !dbg !182
  %cusan_newGEPInt66 = or i64 %cusan_gepPtrInt53, %cusan_isInvalidShifted65, !dbg !182
  %cusan_newGEP67 = inttoptr i64 %cusan_newGEPInt66 to ptr, !dbg !182
  %cusan_ptrInt187 = ptrtoint ptr %cusan_newGEP67 to i64, !dbg !182
  %cusan_isInvalidPtr188 = icmp uge i64 %cusan_ptrInt187, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt189 = and i64 %cusan_ptrInt187, -1152780767118491649, !dbg !182
  %cusan_rawPtr190 = inttoptr i64 %cusan_rawPtrInt189 to ptr, !dbg !182
  %cusan_isLocalShifted191 = lshr i64 %cusan_ptrInt187, 47, !dbg !182
  %cusan_isLocal192 = and i64 %cusan_isLocalShifted191, 1, !dbg !182
  %cusan_dynOff193 = mul i64 %cusan_isLocal192, 7, !dbg !182
  %cusan_dynOff194 = add i64 %cusan_dynOff193, 41, !dbg !182
  %cusan_ptrEpoch195 = lshr i64 %cusan_ptrInt187, 54, !dbg !182
  %cusan_ptrEpochCast196 = trunc i64 %cusan_ptrEpoch195 to i8, !dbg !182
  %cusan_isEpochInvalid197 = icmp ugt i8 %cusan_ptrEpochCast196, %cusan_epochRem, !dbg !182
  %cusan_isLocali1198 = trunc i64 %cusan_isLocal192 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr199 = and i1 %cusan_isEpochInvalid197, %cusan_isLocali1198, !dbg !182
  %cusan_tagPart200 = lshr i64 %cusan_ptrInt187, %cusan_dynOff194, !dbg !182
  %cusan_tag201 = and i64 %cusan_tagPart200, 63, !dbg !182
  %cusan_alignMask202 = shl i64 8, %cusan_tag201, !dbg !182
  %cusan_alignMask203 = sub i64 %cusan_alignMask202, 1, !dbg !182
  %cusan_alignMask204 = xor i64 %cusan_alignMask203, -1, !dbg !182
  %cusan_alignedPtrInt205 = and i64 %cusan_rawPtrInt189, %cusan_alignMask204, !dbg !182
  %cusan_alignedPtr206 = inttoptr i64 %cusan_alignedPtrInt205 to ptr, !dbg !182
  %cusan_exactSize207 = load i64, ptr %cusan_alignedPtr206, align 8, !dbg !182
  %cusan_bound208 = add i64 %cusan_rawPtrInt189, 8, !dbg !182
  %cusan_sizeBound209 = add i64 %cusan_alignedPtrInt205, %cusan_exactSize207, !dbg !182
  %cusan_isInvalid210 = icmp ugt i64 %cusan_bound208, %cusan_sizeBound209, !dbg !182
  %cusan_accessOff211 = sub i64 %cusan_rawPtrInt189, %cusan_alignedPtrInt205, !dbg !182
  %cusan_isInvalidLeft212 = icmp slt i64 %cusan_accessOff211, 8, !dbg !182
  %cusan_isInvalid213 = or i1 %cusan_isInvalid210, %cusan_isInvalidLeft212, !dbg !182
  %cusan_isInvalidFinal214 = or i1 %cusan_isInvalid213, %cusan_isInvalidPtr188, !dbg !182
  %cusan_isInvalidOrEpoch215 = or i1 %cusan_isInvalidFinal214, %cusan_isEpochInvalidOrPtr199, !dbg !182
  br i1 %cusan_isInvalidOrEpoch215, label %cusan_warn216, label %mem.cont217, !dbg !182, !prof !18

mem.cont217:                                      ; preds = %cusan_warn216, %mem.cont186
  %50 = load double, ptr %cusan_rawPtr190, align 8, !dbg !182, !tbaa !50, !cusan_instrumented !13
  %51 = getelementptr inbounds double, ptr %5, i64 %28, !dbg !183
  %cusan_origPtrInt68 = ptrtoint ptr %5 to i64, !dbg !184
  %cusan_gepPtrInt69 = ptrtoint ptr %51 to i64, !dbg !184
  %cusan_isLocalShifted70 = lshr i64 %cusan_origPtrInt68, 47, !dbg !184
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !184
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 7, !dbg !184
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !184
  %cusan_tagPart74 = lshr i64 %cusan_origPtrInt68, %cusan_dynOff73, !dbg !184
  %cusan_tag75 = and i64 %cusan_tagPart74, 63, !dbg !184
  %cusan_shiftBaseSize76 = add i64 %cusan_tag75, 3, !dbg !184
  %cusan_leastBits77 = xor i64 %cusan_origPtrInt68, %cusan_gepPtrInt69, !dbg !184
  %cusan_isInvalid78 = lshr i64 %cusan_leastBits77, %cusan_shiftBaseSize76, !dbg !184
  %cusan_isInvalidCmp79 = icmp ugt i64 %cusan_isInvalid78, 0, !dbg !184
  %cusan_isInvalidZExt80 = zext i1 %cusan_isInvalidCmp79 to i64, !dbg !184
  %cusan_isInvalidShifted81 = shl i64 %cusan_isInvalidZExt80, 63, !dbg !184
  %cusan_newGEPInt82 = or i64 %cusan_gepPtrInt69, %cusan_isInvalidShifted81, !dbg !184
  %cusan_newGEP83 = inttoptr i64 %cusan_newGEPInt82 to ptr, !dbg !184
  %cusan_ptrInt218 = ptrtoint ptr %cusan_newGEP83 to i64, !dbg !184
  %cusan_isInvalidPtr219 = icmp uge i64 %cusan_ptrInt218, -9223372036854775808, !dbg !184
  %cusan_rawPtrInt220 = and i64 %cusan_ptrInt218, -1152780767118491649, !dbg !184
  %cusan_rawPtr221 = inttoptr i64 %cusan_rawPtrInt220 to ptr, !dbg !184
  %cusan_isLocalShifted222 = lshr i64 %cusan_ptrInt218, 47, !dbg !184
  %cusan_isLocal223 = and i64 %cusan_isLocalShifted222, 1, !dbg !184
  %cusan_dynOff224 = mul i64 %cusan_isLocal223, 7, !dbg !184
  %cusan_dynOff225 = add i64 %cusan_dynOff224, 41, !dbg !184
  %cusan_ptrEpoch226 = lshr i64 %cusan_ptrInt218, 54, !dbg !184
  %cusan_ptrEpochCast227 = trunc i64 %cusan_ptrEpoch226 to i8, !dbg !184
  %cusan_isEpochInvalid228 = icmp ugt i8 %cusan_ptrEpochCast227, %cusan_epochRem, !dbg !184
  %cusan_isLocali1229 = trunc i64 %cusan_isLocal223 to i1, !dbg !184
  %cusan_isEpochInvalidOrPtr230 = and i1 %cusan_isEpochInvalid228, %cusan_isLocali1229, !dbg !184
  %cusan_tagPart231 = lshr i64 %cusan_ptrInt218, %cusan_dynOff225, !dbg !184
  %cusan_tag232 = and i64 %cusan_tagPart231, 63, !dbg !184
  %cusan_alignMask233 = shl i64 8, %cusan_tag232, !dbg !184
  %cusan_alignMask234 = sub i64 %cusan_alignMask233, 1, !dbg !184
  %cusan_alignMask235 = xor i64 %cusan_alignMask234, -1, !dbg !184
  %cusan_alignedPtrInt236 = and i64 %cusan_rawPtrInt220, %cusan_alignMask235, !dbg !184
  %cusan_alignedPtr237 = inttoptr i64 %cusan_alignedPtrInt236 to ptr, !dbg !184
  %cusan_exactSize238 = load i64, ptr %cusan_alignedPtr237, align 8, !dbg !184
  %cusan_bound239 = add i64 %cusan_rawPtrInt220, 8, !dbg !184
  %cusan_sizeBound240 = add i64 %cusan_alignedPtrInt236, %cusan_exactSize238, !dbg !184
  %cusan_isInvalid241 = icmp ugt i64 %cusan_bound239, %cusan_sizeBound240, !dbg !184
  %cusan_accessOff242 = sub i64 %cusan_rawPtrInt220, %cusan_alignedPtrInt236, !dbg !184
  %cusan_isInvalidLeft243 = icmp slt i64 %cusan_accessOff242, 8, !dbg !184
  %cusan_isInvalid244 = or i1 %cusan_isInvalid241, %cusan_isInvalidLeft243, !dbg !184
  %cusan_isInvalidFinal245 = or i1 %cusan_isInvalid244, %cusan_isInvalidPtr219, !dbg !184
  %cusan_isInvalidOrEpoch246 = or i1 %cusan_isInvalidFinal245, %cusan_isEpochInvalidOrPtr230, !dbg !184
  br i1 %cusan_isInvalidOrEpoch246, label %cusan_warn247, label %mem.cont248, !dbg !184, !prof !18

mem.cont248:                                      ; preds = %cusan_warn247, %mem.cont217
  store double %50, ptr %cusan_rawPtr221, align 8, !dbg !184, !tbaa !50, !cusan_instrumented !13
  br label %52, !dbg !185

52:                                               ; preds = %mem.cont248, %8
  tail call void @llvm.nvvm.barrier0(), !dbg !186
  ret void, !dbg !187

cusan_warn:                                       ; preds = %29
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont

cusan_warn123:                                    ; preds = %32
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !172, !cusan_instrumented !13
  br label %mem.cont124, !dbg !172

cusan_warn154:                                    ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !179, !cusan_instrumented !13
  br label %mem.cont155, !dbg !179

cusan_warn185:                                    ; preds = %mem.cont155
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont186, !dbg !181

cusan_warn216:                                    ; preds = %mem.cont186
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont217, !dbg !182

cusan_warn247:                                    ; preds = %mem.cont217
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !184, !cusan_instrumented !13
  br label %mem.cont248, !dbg !184
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #8

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z24normalize_weights_kernelPdiS_S_S_Pi(ptr noundef captures(none) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, ptr noundef captures(none) %4, ptr noundef captures(none) %5) local_unnamed_addr #7 !dbg !188 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !189
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !189
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !189
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !189
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !189
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !189
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !189
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !189
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !189
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !189
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !189
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !189
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !189
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !189
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !189
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !189
  %9 = add i32 %8, %7, !dbg !189
  %10 = add i32 %cusan_tid_x, %9, !dbg !189
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !189
  %12 = mul i32 %cusan_blk_z, %11, !dbg !189
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !189
  %14 = add i32 %13, %12, !dbg !189
  %15 = add i32 %cusan_blk_x, %14, !dbg !189
  %16 = mul i32 %15, %blockSize, !dbg !189
  %17 = add i32 %10, %16, !dbg !189
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !189
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !189
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !189
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !189
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !189
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !189
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !189
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !189
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !189
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !191
  %20 = mul i32 %19, %18, !dbg !193
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !194
  %22 = add i32 %20, %21, !dbg !196
  %23 = icmp eq i32 %21, 0, !dbg !197
  br i1 %23, label %24, label %26, !dbg !197

24:                                               ; preds = %6
  %cusan_ptrInt = ptrtoint ptr %2 to i64, !dbg !198
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !198
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152780767118491649, !dbg !198
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !198
  %cusan_isLocalShifted186 = lshr i64 %cusan_ptrInt, 47, !dbg !198
  %cusan_isLocal187 = and i64 %cusan_isLocalShifted186, 1, !dbg !198
  %cusan_dynOff188 = mul i64 %cusan_isLocal187, 7, !dbg !198
  %cusan_dynOff189 = add i64 %cusan_dynOff188, 41, !dbg !198
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !198
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !198
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !198
  %cusan_isLocali1 = trunc i64 %cusan_isLocal187 to i1, !dbg !198
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !198
  %cusan_tagPart190 = lshr i64 %cusan_ptrInt, %cusan_dynOff189, !dbg !198
  %cusan_tag191 = and i64 %cusan_tagPart190, 63, !dbg !198
  %cusan_alignMask = shl i64 8, %cusan_tag191, !dbg !198
  %cusan_alignMask192 = sub i64 %cusan_alignMask, 1, !dbg !198
  %cusan_alignMask193 = xor i64 %cusan_alignMask192, -1, !dbg !198
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask193, !dbg !198
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !198
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !198
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !198
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !198
  %cusan_isInvalid194 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !198
  %cusan_accessOff = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !198
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 8, !dbg !198
  %cusan_isInvalid195 = or i1 %cusan_isInvalid194, %cusan_isInvalidLeft, !dbg !198
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid195, %cusan_isInvalidPtr, !dbg !198
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !198
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn, label %mem.cont, !dbg !198, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %24
  %25 = load double, ptr %cusan_rawPtr, align 8, !dbg !198, !tbaa !50, !cusan_instrumented !13
  %cusan_isInvalidLeft196 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE10sumWeights to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE10sumWeights to ptr) to i64)), 0, !dbg !199
  %cusan_isInvalid197 = or i1 false, %cusan_isInvalidLeft196, !dbg !199
  br i1 %cusan_isInvalid197, label %cusan_warn198, label %mem.cont199, !dbg !199, !prof !18

mem.cont199:                                      ; preds = %cusan_warn198, %mem.cont
  store double %25, ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE10sumWeights to ptr), align 8, !dbg !199, !tbaa !50
  br label %26, !dbg !200

26:                                               ; preds = %mem.cont199, %6
  tail call void @llvm.nvvm.barrier0(), !dbg !201
  %27 = icmp slt i32 %22, %1, !dbg !202
  br i1 %27, label %28, label %34, !dbg !202

28:                                               ; preds = %26
  %29 = sext i32 %22 to i64
  %30 = getelementptr inbounds double, ptr %0, i64 %29
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !203
  %cusan_gepPtrInt = ptrtoint ptr %30 to i64, !dbg !203
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 47, !dbg !203
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !203
  %cusan_dynOff = mul i64 %cusan_isLocal, 7, !dbg !203
  %cusan_dynOff9 = add i64 %cusan_dynOff, 41, !dbg !203
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff9, !dbg !203
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !203
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !203
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !203
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !203
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !203
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !203
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !203
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !203
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !203
  %cusan_ptrInt200 = ptrtoint ptr %30 to i64, !dbg !203
  %cusan_isInvalidPtr201 = icmp uge i64 %cusan_ptrInt200, -9223372036854775808, !dbg !203
  %cusan_rawPtrInt202 = and i64 %cusan_ptrInt200, -1152780767118491649, !dbg !203
  %cusan_rawPtr203 = inttoptr i64 %cusan_rawPtrInt202 to ptr, !dbg !203
  %cusan_isLocalShifted204 = lshr i64 %cusan_ptrInt200, 47, !dbg !203
  %cusan_isLocal205 = and i64 %cusan_isLocalShifted204, 1, !dbg !203
  %cusan_dynOff206 = mul i64 %cusan_isLocal205, 7, !dbg !203
  %cusan_dynOff207 = add i64 %cusan_dynOff206, 41, !dbg !203
  %cusan_ptrEpoch208 = lshr i64 %cusan_ptrInt200, 54, !dbg !203
  %cusan_ptrEpochCast209 = trunc i64 %cusan_ptrEpoch208 to i8, !dbg !203
  %cusan_isEpochInvalid210 = icmp ugt i8 %cusan_ptrEpochCast209, %cusan_epochRem, !dbg !203
  %cusan_isLocali1211 = trunc i64 %cusan_isLocal205 to i1, !dbg !203
  %cusan_isEpochInvalidOrPtr212 = and i1 %cusan_isEpochInvalid210, %cusan_isLocali1211, !dbg !203
  %cusan_tagPart213 = lshr i64 %cusan_ptrInt200, %cusan_dynOff207, !dbg !203
  %cusan_tag214 = and i64 %cusan_tagPart213, 63, !dbg !203
  %cusan_alignMask215 = shl i64 8, %cusan_tag214, !dbg !203
  %cusan_alignMask216 = sub i64 %cusan_alignMask215, 1, !dbg !203
  %cusan_alignMask217 = xor i64 %cusan_alignMask216, -1, !dbg !203
  %cusan_alignedPtrInt218 = and i64 %cusan_rawPtrInt202, %cusan_alignMask217, !dbg !203
  %cusan_alignedPtr219 = inttoptr i64 %cusan_alignedPtrInt218 to ptr, !dbg !203
  %cusan_exactSize220 = load i64, ptr %cusan_alignedPtr219, align 8, !dbg !203
  %cusan_bound221 = add i64 %cusan_rawPtrInt202, 8, !dbg !203
  %cusan_sizeBound222 = add i64 %cusan_alignedPtrInt218, %cusan_exactSize220, !dbg !203
  %cusan_isInvalid223 = icmp ugt i64 %cusan_bound221, %cusan_sizeBound222, !dbg !203
  %cusan_accessOff224 = sub i64 %cusan_rawPtrInt202, %cusan_alignedPtrInt218, !dbg !203
  %cusan_isInvalidLeft225 = icmp slt i64 %cusan_accessOff224, 8, !dbg !203
  %cusan_isInvalid226 = or i1 %cusan_isInvalid223, %cusan_isInvalidLeft225, !dbg !203
  %cusan_isInvalidFinal227 = or i1 %cusan_isInvalid226, %cusan_isInvalidPtr201, !dbg !203
  %cusan_isInvalidOrEpoch228 = or i1 %cusan_isInvalidFinal227, %cusan_isEpochInvalidOrPtr212, !dbg !203
  br i1 %cusan_isInvalidOrEpoch228, label %cusan_warn229, label %mem.cont230, !dbg !203, !prof !18

mem.cont230:                                      ; preds = %cusan_warn229, %28
  %31 = load double, ptr %cusan_rawPtr203, align 8, !dbg !203, !tbaa !50, !cusan_instrumented !13
  %cusan_isInvalidLeft231 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE10sumWeights to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE10sumWeights to ptr) to i64)), 0, !dbg !204
  %cusan_isInvalid232 = or i1 false, %cusan_isInvalidLeft231, !dbg !204
  br i1 %cusan_isInvalid232, label %cusan_warn233, label %mem.cont234, !dbg !204, !prof !18

mem.cont234:                                      ; preds = %cusan_warn233, %mem.cont230
  %32 = load double, ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE10sumWeights to ptr), align 8, !dbg !204, !tbaa !50
  %33 = fdiv contract double %31, %32, !dbg !205
  %cusan_ptrInt235 = ptrtoint ptr %cusan_newGEP to i64, !dbg !206
  %cusan_isInvalidPtr236 = icmp uge i64 %cusan_ptrInt235, -9223372036854775808, !dbg !206
  %cusan_rawPtrInt237 = and i64 %cusan_ptrInt235, -1152780767118491649, !dbg !206
  %cusan_rawPtr238 = inttoptr i64 %cusan_rawPtrInt237 to ptr, !dbg !206
  store double %33, ptr %cusan_rawPtr238, align 8, !dbg !206, !tbaa !50
  br label %34, !dbg !207

34:                                               ; preds = %mem.cont234, %26
  tail call void @llvm.nvvm.barrier0(), !dbg !208
  %35 = icmp eq i32 %22, 0, !dbg !209
  br i1 %35, label %36, label %100, !dbg !209

36:                                               ; preds = %34
  %cusan_ptrInt239 = ptrtoint ptr %0 to i64, !dbg !210
  %cusan_isInvalidPtr240 = icmp uge i64 %cusan_ptrInt239, -9223372036854775808, !dbg !210
  %cusan_rawPtrInt241 = and i64 %cusan_ptrInt239, -1152780767118491649, !dbg !210
  %cusan_rawPtr242 = inttoptr i64 %cusan_rawPtrInt241 to ptr, !dbg !210
  %cusan_isLocalShifted243 = lshr i64 %cusan_ptrInt239, 47, !dbg !210
  %cusan_isLocal244 = and i64 %cusan_isLocalShifted243, 1, !dbg !210
  %cusan_dynOff245 = mul i64 %cusan_isLocal244, 7, !dbg !210
  %cusan_dynOff246 = add i64 %cusan_dynOff245, 41, !dbg !210
  %cusan_ptrEpoch247 = lshr i64 %cusan_ptrInt239, 54, !dbg !210
  %cusan_ptrEpochCast248 = trunc i64 %cusan_ptrEpoch247 to i8, !dbg !210
  %cusan_isEpochInvalid249 = icmp ugt i8 %cusan_ptrEpochCast248, %cusan_epochRem, !dbg !210
  %cusan_isLocali1250 = trunc i64 %cusan_isLocal244 to i1, !dbg !210
  %cusan_isEpochInvalidOrPtr251 = and i1 %cusan_isEpochInvalid249, %cusan_isLocali1250, !dbg !210
  %cusan_tagPart252 = lshr i64 %cusan_ptrInt239, %cusan_dynOff246, !dbg !210
  %cusan_tag253 = and i64 %cusan_tagPart252, 63, !dbg !210
  %cusan_alignMask254 = shl i64 8, %cusan_tag253, !dbg !210
  %cusan_alignMask255 = sub i64 %cusan_alignMask254, 1, !dbg !210
  %cusan_alignMask256 = xor i64 %cusan_alignMask255, -1, !dbg !210
  %cusan_alignedPtrInt257 = and i64 %cusan_rawPtrInt241, %cusan_alignMask256, !dbg !210
  %cusan_alignedPtr258 = inttoptr i64 %cusan_alignedPtrInt257 to ptr, !dbg !210
  %cusan_exactSize259 = load i64, ptr %cusan_alignedPtr258, align 8, !dbg !210
  %cusan_bound260 = add i64 %cusan_rawPtrInt241, 8, !dbg !210
  %cusan_sizeBound261 = add i64 %cusan_alignedPtrInt257, %cusan_exactSize259, !dbg !210
  %cusan_isInvalid262 = icmp ugt i64 %cusan_bound260, %cusan_sizeBound261, !dbg !210
  %cusan_accessOff263 = sub i64 %cusan_rawPtrInt241, %cusan_alignedPtrInt257, !dbg !210
  %cusan_isInvalidLeft264 = icmp slt i64 %cusan_accessOff263, 8, !dbg !210
  %cusan_isInvalid265 = or i1 %cusan_isInvalid262, %cusan_isInvalidLeft264, !dbg !210
  %cusan_isInvalidFinal266 = or i1 %cusan_isInvalid265, %cusan_isInvalidPtr240, !dbg !210
  %cusan_isInvalidOrEpoch267 = or i1 %cusan_isInvalidFinal266, %cusan_isEpochInvalidOrPtr251, !dbg !210
  br i1 %cusan_isInvalidOrEpoch267, label %cusan_warn268, label %mem.cont269, !dbg !210, !prof !18

mem.cont269:                                      ; preds = %cusan_warn268, %36
  %37 = load double, ptr %cusan_rawPtr242, align 8, !dbg !210, !tbaa !50, !cusan_instrumented !13
  %cusan_ptrInt270 = ptrtoint ptr %3 to i64, !dbg !212
  %cusan_isInvalidPtr271 = icmp uge i64 %cusan_ptrInt270, -9223372036854775808, !dbg !212
  %cusan_rawPtrInt272 = and i64 %cusan_ptrInt270, -1152780767118491649, !dbg !212
  %cusan_rawPtr273 = inttoptr i64 %cusan_rawPtrInt272 to ptr, !dbg !212
  %cusan_isLocalShifted274 = lshr i64 %cusan_ptrInt270, 47, !dbg !212
  %cusan_isLocal275 = and i64 %cusan_isLocalShifted274, 1, !dbg !212
  %cusan_dynOff276 = mul i64 %cusan_isLocal275, 7, !dbg !212
  %cusan_dynOff277 = add i64 %cusan_dynOff276, 41, !dbg !212
  %cusan_ptrEpoch278 = lshr i64 %cusan_ptrInt270, 54, !dbg !212
  %cusan_ptrEpochCast279 = trunc i64 %cusan_ptrEpoch278 to i8, !dbg !212
  %cusan_isEpochInvalid280 = icmp ugt i8 %cusan_ptrEpochCast279, %cusan_epochRem, !dbg !212
  %cusan_isLocali1281 = trunc i64 %cusan_isLocal275 to i1, !dbg !212
  %cusan_isEpochInvalidOrPtr282 = and i1 %cusan_isEpochInvalid280, %cusan_isLocali1281, !dbg !212
  %cusan_tagPart283 = lshr i64 %cusan_ptrInt270, %cusan_dynOff277, !dbg !212
  %cusan_tag284 = and i64 %cusan_tagPart283, 63, !dbg !212
  %cusan_alignMask285 = shl i64 8, %cusan_tag284, !dbg !212
  %cusan_alignMask286 = sub i64 %cusan_alignMask285, 1, !dbg !212
  %cusan_alignMask287 = xor i64 %cusan_alignMask286, -1, !dbg !212
  %cusan_alignedPtrInt288 = and i64 %cusan_rawPtrInt272, %cusan_alignMask287, !dbg !212
  %cusan_alignedPtr289 = inttoptr i64 %cusan_alignedPtrInt288 to ptr, !dbg !212
  %cusan_exactSize290 = load i64, ptr %cusan_alignedPtr289, align 8, !dbg !212
  %cusan_bound291 = add i64 %cusan_rawPtrInt272, 8, !dbg !212
  %cusan_sizeBound292 = add i64 %cusan_alignedPtrInt288, %cusan_exactSize290, !dbg !212
  %cusan_isInvalid293 = icmp ugt i64 %cusan_bound291, %cusan_sizeBound292, !dbg !212
  %cusan_accessOff294 = sub i64 %cusan_rawPtrInt272, %cusan_alignedPtrInt288, !dbg !212
  %cusan_isInvalidLeft295 = icmp slt i64 %cusan_accessOff294, 8, !dbg !212
  %cusan_isInvalid296 = or i1 %cusan_isInvalid293, %cusan_isInvalidLeft295, !dbg !212
  %cusan_isInvalidFinal297 = or i1 %cusan_isInvalid296, %cusan_isInvalidPtr271, !dbg !212
  %cusan_isInvalidOrEpoch298 = or i1 %cusan_isInvalidFinal297, %cusan_isEpochInvalidOrPtr282, !dbg !212
  br i1 %cusan_isInvalidOrEpoch298, label %cusan_warn299, label %mem.cont300, !dbg !212, !prof !18

mem.cont300:                                      ; preds = %cusan_warn299, %mem.cont269
  store double %37, ptr %cusan_rawPtr273, align 8, !dbg !212, !tbaa !50, !cusan_instrumented !13
  %38 = icmp sgt i32 %1, 1, !dbg !213
  br i1 %38, label %39, label %.loopexit, !dbg !214

39:                                               ; preds = %mem.cont300
  %40 = add nsw i32 %1, -1, !dbg !214
  %41 = add nsw i32 %1, -2, !dbg !214
  %42 = and i32 %40, 3, !dbg !214
  %43 = icmp ult i32 %41, 3, !dbg !214
  br i1 %43, label %.loopexit3, label %44, !dbg !214

44:                                               ; preds = %39
  %45 = and i32 %40, -4, !dbg !214
  br label %46, !dbg !214

46:                                               ; preds = %mem.cont386, %44
  %47 = phi double [ %37, %44 ], [ %72, %mem.cont386 ], !dbg !215
  %48 = phi i32 [ 1, %44 ], [ %73, %mem.cont386 ]
  %49 = phi i32 [ 0, %44 ], [ %74, %mem.cont386 ]
  %50 = zext nneg i32 %48 to i64, !dbg !216
  %51 = getelementptr inbounds nuw double, ptr %0, i64 %50, !dbg !216
  %cusan_origPtrInt10 = ptrtoint ptr %0 to i64, !dbg !216
  %cusan_gepPtrInt11 = ptrtoint ptr %51 to i64, !dbg !216
  %cusan_isLocalShifted12 = lshr i64 %cusan_origPtrInt10, 47, !dbg !216
  %cusan_isLocal13 = and i64 %cusan_isLocalShifted12, 1, !dbg !216
  %cusan_dynOff14 = mul i64 %cusan_isLocal13, 7, !dbg !216
  %cusan_dynOff15 = add i64 %cusan_dynOff14, 41, !dbg !216
  %cusan_tagPart16 = lshr i64 %cusan_origPtrInt10, %cusan_dynOff15, !dbg !216
  %cusan_tag17 = and i64 %cusan_tagPart16, 63, !dbg !216
  %cusan_shiftBaseSize18 = add i64 %cusan_tag17, 3, !dbg !216
  %cusan_leastBits19 = xor i64 %cusan_origPtrInt10, %cusan_gepPtrInt11, !dbg !216
  %cusan_isInvalid20 = lshr i64 %cusan_leastBits19, %cusan_shiftBaseSize18, !dbg !216
  %cusan_isInvalidCmp21 = icmp ugt i64 %cusan_isInvalid20, 0, !dbg !216
  %cusan_isInvalidZExt22 = zext i1 %cusan_isInvalidCmp21 to i64, !dbg !216
  %cusan_isInvalidShifted23 = shl i64 %cusan_isInvalidZExt22, 63, !dbg !216
  %cusan_newGEPInt24 = or i64 %cusan_gepPtrInt11, %cusan_isInvalidShifted23, !dbg !216
  %cusan_newGEP25 = inttoptr i64 %cusan_newGEPInt24 to ptr, !dbg !216
  %cusan_ptrInt301 = ptrtoint ptr %cusan_newGEP25 to i64, !dbg !216
  %cusan_isInvalidPtr302 = icmp uge i64 %cusan_ptrInt301, -9223372036854775808, !dbg !216
  %cusan_rawPtrInt303 = and i64 %cusan_ptrInt301, -1152780767118491649, !dbg !216
  %cusan_rawPtr304 = inttoptr i64 %cusan_rawPtrInt303 to ptr, !dbg !216
  %52 = load double, ptr %cusan_rawPtr304, align 8, !dbg !216, !tbaa !50
  %53 = getelementptr double, ptr %3, i64 %50, !dbg !215
  %cusan_origPtrInt26 = ptrtoint ptr %3 to i64, !dbg !217
  %cusan_gepPtrInt27 = ptrtoint ptr %53 to i64, !dbg !217
  %cusan_isLocalShifted28 = lshr i64 %cusan_origPtrInt26, 47, !dbg !217
  %cusan_isLocal29 = and i64 %cusan_isLocalShifted28, 1, !dbg !217
  %cusan_dynOff30 = mul i64 %cusan_isLocal29, 7, !dbg !217
  %cusan_dynOff31 = add i64 %cusan_dynOff30, 41, !dbg !217
  %cusan_tagPart32 = lshr i64 %cusan_origPtrInt26, %cusan_dynOff31, !dbg !217
  %cusan_tag33 = and i64 %cusan_tagPart32, 63, !dbg !217
  %cusan_shiftBaseSize34 = add i64 %cusan_tag33, 3, !dbg !217
  %cusan_leastBits35 = xor i64 %cusan_origPtrInt26, %cusan_gepPtrInt27, !dbg !217
  %cusan_isInvalid36 = lshr i64 %cusan_leastBits35, %cusan_shiftBaseSize34, !dbg !217
  %cusan_isInvalidCmp37 = icmp ugt i64 %cusan_isInvalid36, 0, !dbg !217
  %cusan_isInvalidZExt38 = zext i1 %cusan_isInvalidCmp37 to i64, !dbg !217
  %cusan_isInvalidShifted39 = shl i64 %cusan_isInvalidZExt38, 63, !dbg !217
  %cusan_newGEPInt40 = or i64 %cusan_gepPtrInt27, %cusan_isInvalidShifted39, !dbg !217
  %cusan_newGEP41 = inttoptr i64 %cusan_newGEPInt40 to ptr, !dbg !217
  %54 = fadd contract double %47, %52, !dbg !217
  %cusan_ptrInt305 = ptrtoint ptr %cusan_newGEP41 to i64, !dbg !218
  %cusan_isInvalidPtr306 = icmp uge i64 %cusan_ptrInt305, -9223372036854775808, !dbg !218
  %cusan_rawPtrInt307 = and i64 %cusan_ptrInt305, -1152780767118491649, !dbg !218
  %cusan_rawPtr308 = inttoptr i64 %cusan_rawPtrInt307 to ptr, !dbg !218
  store double %54, ptr %cusan_rawPtr308, align 8, !dbg !218, !tbaa !50
  %55 = add nuw nsw i32 %48, 1, !dbg !219
  %56 = zext nneg i32 %55 to i64, !dbg !216
  %57 = getelementptr inbounds nuw double, ptr %0, i64 %56, !dbg !216
  %cusan_origPtrInt42 = ptrtoint ptr %0 to i64, !dbg !216
  %cusan_gepPtrInt43 = ptrtoint ptr %57 to i64, !dbg !216
  %cusan_isLocalShifted44 = lshr i64 %cusan_origPtrInt42, 47, !dbg !216
  %cusan_isLocal45 = and i64 %cusan_isLocalShifted44, 1, !dbg !216
  %cusan_dynOff46 = mul i64 %cusan_isLocal45, 7, !dbg !216
  %cusan_dynOff47 = add i64 %cusan_dynOff46, 41, !dbg !216
  %cusan_tagPart48 = lshr i64 %cusan_origPtrInt42, %cusan_dynOff47, !dbg !216
  %cusan_tag49 = and i64 %cusan_tagPart48, 63, !dbg !216
  %cusan_shiftBaseSize50 = add i64 %cusan_tag49, 3, !dbg !216
  %cusan_leastBits51 = xor i64 %cusan_origPtrInt42, %cusan_gepPtrInt43, !dbg !216
  %cusan_isInvalid52 = lshr i64 %cusan_leastBits51, %cusan_shiftBaseSize50, !dbg !216
  %cusan_isInvalidCmp53 = icmp ugt i64 %cusan_isInvalid52, 0, !dbg !216
  %cusan_isInvalidZExt54 = zext i1 %cusan_isInvalidCmp53 to i64, !dbg !216
  %cusan_isInvalidShifted55 = shl i64 %cusan_isInvalidZExt54, 63, !dbg !216
  %cusan_newGEPInt56 = or i64 %cusan_gepPtrInt43, %cusan_isInvalidShifted55, !dbg !216
  %cusan_newGEP57 = inttoptr i64 %cusan_newGEPInt56 to ptr, !dbg !216
  %cusan_ptrInt309 = ptrtoint ptr %cusan_newGEP57 to i64, !dbg !216
  %cusan_isInvalidPtr310 = icmp uge i64 %cusan_ptrInt309, -9223372036854775808, !dbg !216
  %cusan_rawPtrInt311 = and i64 %cusan_ptrInt309, -1152780767118491649, !dbg !216
  %cusan_rawPtr312 = inttoptr i64 %cusan_rawPtrInt311 to ptr, !dbg !216
  %58 = load double, ptr %cusan_rawPtr312, align 8, !dbg !216, !tbaa !50
  %59 = getelementptr double, ptr %3, i64 %56, !dbg !215
  %cusan_origPtrInt58 = ptrtoint ptr %3 to i64, !dbg !217
  %cusan_gepPtrInt59 = ptrtoint ptr %59 to i64, !dbg !217
  %cusan_isLocalShifted60 = lshr i64 %cusan_origPtrInt58, 47, !dbg !217
  %cusan_isLocal61 = and i64 %cusan_isLocalShifted60, 1, !dbg !217
  %cusan_dynOff62 = mul i64 %cusan_isLocal61, 7, !dbg !217
  %cusan_dynOff63 = add i64 %cusan_dynOff62, 41, !dbg !217
  %cusan_tagPart64 = lshr i64 %cusan_origPtrInt58, %cusan_dynOff63, !dbg !217
  %cusan_tag65 = and i64 %cusan_tagPart64, 63, !dbg !217
  %cusan_shiftBaseSize66 = add i64 %cusan_tag65, 3, !dbg !217
  %cusan_leastBits67 = xor i64 %cusan_origPtrInt58, %cusan_gepPtrInt59, !dbg !217
  %cusan_isInvalid68 = lshr i64 %cusan_leastBits67, %cusan_shiftBaseSize66, !dbg !217
  %cusan_isInvalidCmp69 = icmp ugt i64 %cusan_isInvalid68, 0, !dbg !217
  %cusan_isInvalidZExt70 = zext i1 %cusan_isInvalidCmp69 to i64, !dbg !217
  %cusan_isInvalidShifted71 = shl i64 %cusan_isInvalidZExt70, 63, !dbg !217
  %cusan_newGEPInt72 = or i64 %cusan_gepPtrInt59, %cusan_isInvalidShifted71, !dbg !217
  %cusan_newGEP73 = inttoptr i64 %cusan_newGEPInt72 to ptr, !dbg !217
  %60 = fadd contract double %54, %58, !dbg !217
  %cusan_ptrInt313 = ptrtoint ptr %cusan_newGEP73 to i64, !dbg !218
  %cusan_isInvalidPtr314 = icmp uge i64 %cusan_ptrInt313, -9223372036854775808, !dbg !218
  %cusan_rawPtrInt315 = and i64 %cusan_ptrInt313, -1152780767118491649, !dbg !218
  %cusan_rawPtr316 = inttoptr i64 %cusan_rawPtrInt315 to ptr, !dbg !218
  store double %60, ptr %cusan_rawPtr316, align 8, !dbg !218, !tbaa !50
  %61 = add nuw nsw i32 %48, 2, !dbg !219
  %62 = zext nneg i32 %61 to i64, !dbg !216
  %63 = getelementptr inbounds nuw double, ptr %0, i64 %62, !dbg !216
  %cusan_origPtrInt74 = ptrtoint ptr %0 to i64, !dbg !216
  %cusan_gepPtrInt75 = ptrtoint ptr %63 to i64, !dbg !216
  %cusan_isLocalShifted76 = lshr i64 %cusan_origPtrInt74, 47, !dbg !216
  %cusan_isLocal77 = and i64 %cusan_isLocalShifted76, 1, !dbg !216
  %cusan_dynOff78 = mul i64 %cusan_isLocal77, 7, !dbg !216
  %cusan_dynOff79 = add i64 %cusan_dynOff78, 41, !dbg !216
  %cusan_tagPart80 = lshr i64 %cusan_origPtrInt74, %cusan_dynOff79, !dbg !216
  %cusan_tag81 = and i64 %cusan_tagPart80, 63, !dbg !216
  %cusan_shiftBaseSize82 = add i64 %cusan_tag81, 3, !dbg !216
  %cusan_leastBits83 = xor i64 %cusan_origPtrInt74, %cusan_gepPtrInt75, !dbg !216
  %cusan_isInvalid84 = lshr i64 %cusan_leastBits83, %cusan_shiftBaseSize82, !dbg !216
  %cusan_isInvalidCmp85 = icmp ugt i64 %cusan_isInvalid84, 0, !dbg !216
  %cusan_isInvalidZExt86 = zext i1 %cusan_isInvalidCmp85 to i64, !dbg !216
  %cusan_isInvalidShifted87 = shl i64 %cusan_isInvalidZExt86, 63, !dbg !216
  %cusan_newGEPInt88 = or i64 %cusan_gepPtrInt75, %cusan_isInvalidShifted87, !dbg !216
  %cusan_newGEP89 = inttoptr i64 %cusan_newGEPInt88 to ptr, !dbg !216
  %cusan_ptrInt317 = ptrtoint ptr %cusan_newGEP89 to i64, !dbg !216
  %cusan_isInvalidPtr318 = icmp uge i64 %cusan_ptrInt317, -9223372036854775808, !dbg !216
  %cusan_rawPtrInt319 = and i64 %cusan_ptrInt317, -1152780767118491649, !dbg !216
  %cusan_rawPtr320 = inttoptr i64 %cusan_rawPtrInt319 to ptr, !dbg !216
  %64 = load double, ptr %cusan_rawPtr320, align 8, !dbg !216, !tbaa !50
  %65 = getelementptr double, ptr %3, i64 %62, !dbg !215
  %cusan_origPtrInt90 = ptrtoint ptr %3 to i64, !dbg !217
  %cusan_gepPtrInt91 = ptrtoint ptr %65 to i64, !dbg !217
  %cusan_isLocalShifted92 = lshr i64 %cusan_origPtrInt90, 47, !dbg !217
  %cusan_isLocal93 = and i64 %cusan_isLocalShifted92, 1, !dbg !217
  %cusan_dynOff94 = mul i64 %cusan_isLocal93, 7, !dbg !217
  %cusan_dynOff95 = add i64 %cusan_dynOff94, 41, !dbg !217
  %cusan_tagPart96 = lshr i64 %cusan_origPtrInt90, %cusan_dynOff95, !dbg !217
  %cusan_tag97 = and i64 %cusan_tagPart96, 63, !dbg !217
  %cusan_shiftBaseSize98 = add i64 %cusan_tag97, 3, !dbg !217
  %cusan_leastBits99 = xor i64 %cusan_origPtrInt90, %cusan_gepPtrInt91, !dbg !217
  %cusan_isInvalid100 = lshr i64 %cusan_leastBits99, %cusan_shiftBaseSize98, !dbg !217
  %cusan_isInvalidCmp101 = icmp ugt i64 %cusan_isInvalid100, 0, !dbg !217
  %cusan_isInvalidZExt102 = zext i1 %cusan_isInvalidCmp101 to i64, !dbg !217
  %cusan_isInvalidShifted103 = shl i64 %cusan_isInvalidZExt102, 63, !dbg !217
  %cusan_newGEPInt104 = or i64 %cusan_gepPtrInt91, %cusan_isInvalidShifted103, !dbg !217
  %cusan_newGEP105 = inttoptr i64 %cusan_newGEPInt104 to ptr, !dbg !217
  %66 = fadd contract double %60, %64, !dbg !217
  %cusan_ptrInt321 = ptrtoint ptr %cusan_newGEP105 to i64, !dbg !218
  %cusan_isInvalidPtr322 = icmp uge i64 %cusan_ptrInt321, -9223372036854775808, !dbg !218
  %cusan_rawPtrInt323 = and i64 %cusan_ptrInt321, -1152780767118491649, !dbg !218
  %cusan_rawPtr324 = inttoptr i64 %cusan_rawPtrInt323 to ptr, !dbg !218
  store double %66, ptr %cusan_rawPtr324, align 8, !dbg !218, !tbaa !50
  %67 = add nuw nsw i32 %48, 3, !dbg !219
  %68 = zext nneg i32 %67 to i64, !dbg !216
  %69 = getelementptr inbounds nuw double, ptr %0, i64 %68, !dbg !216
  %cusan_origPtrInt106 = ptrtoint ptr %0 to i64, !dbg !216
  %cusan_gepPtrInt107 = ptrtoint ptr %69 to i64, !dbg !216
  %cusan_isLocalShifted108 = lshr i64 %cusan_origPtrInt106, 47, !dbg !216
  %cusan_isLocal109 = and i64 %cusan_isLocalShifted108, 1, !dbg !216
  %cusan_dynOff110 = mul i64 %cusan_isLocal109, 7, !dbg !216
  %cusan_dynOff111 = add i64 %cusan_dynOff110, 41, !dbg !216
  %cusan_tagPart112 = lshr i64 %cusan_origPtrInt106, %cusan_dynOff111, !dbg !216
  %cusan_tag113 = and i64 %cusan_tagPart112, 63, !dbg !216
  %cusan_shiftBaseSize114 = add i64 %cusan_tag113, 3, !dbg !216
  %cusan_leastBits115 = xor i64 %cusan_origPtrInt106, %cusan_gepPtrInt107, !dbg !216
  %cusan_isInvalid116 = lshr i64 %cusan_leastBits115, %cusan_shiftBaseSize114, !dbg !216
  %cusan_isInvalidCmp117 = icmp ugt i64 %cusan_isInvalid116, 0, !dbg !216
  %cusan_isInvalidZExt118 = zext i1 %cusan_isInvalidCmp117 to i64, !dbg !216
  %cusan_isInvalidShifted119 = shl i64 %cusan_isInvalidZExt118, 63, !dbg !216
  %cusan_newGEPInt120 = or i64 %cusan_gepPtrInt107, %cusan_isInvalidShifted119, !dbg !216
  %cusan_newGEP121 = inttoptr i64 %cusan_newGEPInt120 to ptr, !dbg !216
  %cusan_ptrInt325 = ptrtoint ptr %cusan_newGEP121 to i64, !dbg !216
  %cusan_isInvalidPtr326 = icmp uge i64 %cusan_ptrInt325, -9223372036854775808, !dbg !216
  %cusan_rawPtrInt327 = and i64 %cusan_ptrInt325, -1152780767118491649, !dbg !216
  %cusan_rawPtr328 = inttoptr i64 %cusan_rawPtrInt327 to ptr, !dbg !216
  %cusan_isLocalShifted329 = lshr i64 %cusan_ptrInt325, 47, !dbg !216
  %cusan_isLocal330 = and i64 %cusan_isLocalShifted329, 1, !dbg !216
  %cusan_dynOff331 = mul i64 %cusan_isLocal330, 7, !dbg !216
  %cusan_dynOff332 = add i64 %cusan_dynOff331, 41, !dbg !216
  %cusan_ptrEpoch333 = lshr i64 %cusan_ptrInt325, 54, !dbg !216
  %cusan_ptrEpochCast334 = trunc i64 %cusan_ptrEpoch333 to i8, !dbg !216
  %cusan_isEpochInvalid335 = icmp ugt i8 %cusan_ptrEpochCast334, %cusan_epochRem, !dbg !216
  %cusan_isLocali1336 = trunc i64 %cusan_isLocal330 to i1, !dbg !216
  %cusan_isEpochInvalidOrPtr337 = and i1 %cusan_isEpochInvalid335, %cusan_isLocali1336, !dbg !216
  %cusan_tagPart338 = lshr i64 %cusan_ptrInt325, %cusan_dynOff332, !dbg !216
  %cusan_tag339 = and i64 %cusan_tagPart338, 63, !dbg !216
  %cusan_alignMask340 = shl i64 8, %cusan_tag339, !dbg !216
  %cusan_alignMask341 = sub i64 %cusan_alignMask340, 1, !dbg !216
  %cusan_alignMask342 = xor i64 %cusan_alignMask341, -1, !dbg !216
  %cusan_alignedPtrInt343 = and i64 %cusan_rawPtrInt327, %cusan_alignMask342, !dbg !216
  %cusan_alignedPtr344 = inttoptr i64 %cusan_alignedPtrInt343 to ptr, !dbg !216
  %cusan_exactSize345 = load i64, ptr %cusan_alignedPtr344, align 8, !dbg !216
  %cusan_bound346 = add i64 %cusan_rawPtrInt327, 8, !dbg !216
  %cusan_sizeBound347 = add i64 %cusan_alignedPtrInt343, %cusan_exactSize345, !dbg !216
  %cusan_isInvalid348 = icmp ugt i64 %cusan_bound346, %cusan_sizeBound347, !dbg !216
  %cusan_accessOff349 = sub i64 %cusan_rawPtrInt327, %cusan_alignedPtrInt343, !dbg !216
  %cusan_isInvalidLeft350 = icmp slt i64 %cusan_accessOff349, 8, !dbg !216
  %cusan_isInvalid351 = or i1 %cusan_isInvalid348, %cusan_isInvalidLeft350, !dbg !216
  %cusan_isInvalidFinal352 = or i1 %cusan_isInvalid351, %cusan_isInvalidPtr326, !dbg !216
  %cusan_isInvalidOrEpoch353 = or i1 %cusan_isInvalidFinal352, %cusan_isEpochInvalidOrPtr337, !dbg !216
  br i1 %cusan_isInvalidOrEpoch353, label %cusan_warn354, label %mem.cont355, !dbg !216, !prof !18

mem.cont355:                                      ; preds = %cusan_warn354, %46
  %70 = load double, ptr %cusan_rawPtr328, align 8, !dbg !216, !tbaa !50, !cusan_instrumented !13
  %71 = getelementptr double, ptr %3, i64 %68, !dbg !215
  %cusan_origPtrInt122 = ptrtoint ptr %3 to i64, !dbg !217
  %cusan_gepPtrInt123 = ptrtoint ptr %71 to i64, !dbg !217
  %cusan_isLocalShifted124 = lshr i64 %cusan_origPtrInt122, 47, !dbg !217
  %cusan_isLocal125 = and i64 %cusan_isLocalShifted124, 1, !dbg !217
  %cusan_dynOff126 = mul i64 %cusan_isLocal125, 7, !dbg !217
  %cusan_dynOff127 = add i64 %cusan_dynOff126, 41, !dbg !217
  %cusan_tagPart128 = lshr i64 %cusan_origPtrInt122, %cusan_dynOff127, !dbg !217
  %cusan_tag129 = and i64 %cusan_tagPart128, 63, !dbg !217
  %cusan_shiftBaseSize130 = add i64 %cusan_tag129, 3, !dbg !217
  %cusan_leastBits131 = xor i64 %cusan_origPtrInt122, %cusan_gepPtrInt123, !dbg !217
  %cusan_isInvalid132 = lshr i64 %cusan_leastBits131, %cusan_shiftBaseSize130, !dbg !217
  %cusan_isInvalidCmp133 = icmp ugt i64 %cusan_isInvalid132, 0, !dbg !217
  %cusan_isInvalidZExt134 = zext i1 %cusan_isInvalidCmp133 to i64, !dbg !217
  %cusan_isInvalidShifted135 = shl i64 %cusan_isInvalidZExt134, 63, !dbg !217
  %cusan_newGEPInt136 = or i64 %cusan_gepPtrInt123, %cusan_isInvalidShifted135, !dbg !217
  %cusan_newGEP137 = inttoptr i64 %cusan_newGEPInt136 to ptr, !dbg !217
  %72 = fadd contract double %66, %70, !dbg !217
  %cusan_ptrInt356 = ptrtoint ptr %cusan_newGEP137 to i64, !dbg !218
  %cusan_isInvalidPtr357 = icmp uge i64 %cusan_ptrInt356, -9223372036854775808, !dbg !218
  %cusan_rawPtrInt358 = and i64 %cusan_ptrInt356, -1152780767118491649, !dbg !218
  %cusan_rawPtr359 = inttoptr i64 %cusan_rawPtrInt358 to ptr, !dbg !218
  %cusan_isLocalShifted360 = lshr i64 %cusan_ptrInt356, 47, !dbg !218
  %cusan_isLocal361 = and i64 %cusan_isLocalShifted360, 1, !dbg !218
  %cusan_dynOff362 = mul i64 %cusan_isLocal361, 7, !dbg !218
  %cusan_dynOff363 = add i64 %cusan_dynOff362, 41, !dbg !218
  %cusan_ptrEpoch364 = lshr i64 %cusan_ptrInt356, 54, !dbg !218
  %cusan_ptrEpochCast365 = trunc i64 %cusan_ptrEpoch364 to i8, !dbg !218
  %cusan_isEpochInvalid366 = icmp ugt i8 %cusan_ptrEpochCast365, %cusan_epochRem, !dbg !218
  %cusan_isLocali1367 = trunc i64 %cusan_isLocal361 to i1, !dbg !218
  %cusan_isEpochInvalidOrPtr368 = and i1 %cusan_isEpochInvalid366, %cusan_isLocali1367, !dbg !218
  %cusan_tagPart369 = lshr i64 %cusan_ptrInt356, %cusan_dynOff363, !dbg !218
  %cusan_tag370 = and i64 %cusan_tagPart369, 63, !dbg !218
  %cusan_alignMask371 = shl i64 8, %cusan_tag370, !dbg !218
  %cusan_alignMask372 = sub i64 %cusan_alignMask371, 1, !dbg !218
  %cusan_alignMask373 = xor i64 %cusan_alignMask372, -1, !dbg !218
  %cusan_alignedPtrInt374 = and i64 %cusan_rawPtrInt358, %cusan_alignMask373, !dbg !218
  %cusan_alignedPtr375 = inttoptr i64 %cusan_alignedPtrInt374 to ptr, !dbg !218
  %cusan_exactSize376 = load i64, ptr %cusan_alignedPtr375, align 8, !dbg !218
  %cusan_bound377 = add i64 %cusan_rawPtrInt358, 8, !dbg !218
  %cusan_sizeBound378 = add i64 %cusan_alignedPtrInt374, %cusan_exactSize376, !dbg !218
  %cusan_isInvalid379 = icmp ugt i64 %cusan_bound377, %cusan_sizeBound378, !dbg !218
  %cusan_accessOff380 = sub i64 %cusan_rawPtrInt358, %cusan_alignedPtrInt374, !dbg !218
  %cusan_isInvalidLeft381 = icmp slt i64 %cusan_accessOff380, 8, !dbg !218
  %cusan_isInvalid382 = or i1 %cusan_isInvalid379, %cusan_isInvalidLeft381, !dbg !218
  %cusan_isInvalidFinal383 = or i1 %cusan_isInvalid382, %cusan_isInvalidPtr357, !dbg !218
  %cusan_isInvalidOrEpoch384 = or i1 %cusan_isInvalidFinal383, %cusan_isEpochInvalidOrPtr368, !dbg !218
  br i1 %cusan_isInvalidOrEpoch384, label %cusan_warn385, label %mem.cont386, !dbg !218, !prof !18

mem.cont386:                                      ; preds = %cusan_warn385, %mem.cont355
  store double %72, ptr %cusan_rawPtr359, align 8, !dbg !218, !tbaa !50, !cusan_instrumented !13
  %73 = add nuw nsw i32 %48, 4, !dbg !219
  %74 = add nuw i32 %49, 4, !dbg !214
  %75 = icmp eq i32 %74, %45, !dbg !214
  br i1 %75, label %.loopexit3.loopexit, label %46, !dbg !214, !llvm.loop !220

.loopexit3.loopexit:                              ; preds = %mem.cont386
  br label %.loopexit3, !dbg !214

.loopexit3:                                       ; preds = %.loopexit3.loopexit, %39
  %76 = phi double [ %37, %39 ], [ %72, %.loopexit3.loopexit ]
  %77 = phi i32 [ 1, %39 ], [ %73, %.loopexit3.loopexit ]
  %78 = icmp eq i32 %42, 0, !dbg !214
  br i1 %78, label %.loopexit, label %.preheader.preheader, !dbg !214

.preheader.preheader:                             ; preds = %.loopexit3
  br label %.preheader, !dbg !214

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont448
  %79 = phi double [ %86, %mem.cont448 ], [ %76, %.preheader.preheader ], !dbg !215
  %80 = phi i32 [ %87, %mem.cont448 ], [ %77, %.preheader.preheader ]
  %81 = phi i32 [ %88, %mem.cont448 ], [ 0, %.preheader.preheader ]
  %82 = zext nneg i32 %80 to i64, !dbg !216
  %83 = getelementptr inbounds nuw double, ptr %0, i64 %82, !dbg !216
  %cusan_origPtrInt138 = ptrtoint ptr %0 to i64, !dbg !216
  %cusan_gepPtrInt139 = ptrtoint ptr %83 to i64, !dbg !216
  %cusan_isLocalShifted140 = lshr i64 %cusan_origPtrInt138, 47, !dbg !216
  %cusan_isLocal141 = and i64 %cusan_isLocalShifted140, 1, !dbg !216
  %cusan_dynOff142 = mul i64 %cusan_isLocal141, 7, !dbg !216
  %cusan_dynOff143 = add i64 %cusan_dynOff142, 41, !dbg !216
  %cusan_tagPart144 = lshr i64 %cusan_origPtrInt138, %cusan_dynOff143, !dbg !216
  %cusan_tag145 = and i64 %cusan_tagPart144, 63, !dbg !216
  %cusan_shiftBaseSize146 = add i64 %cusan_tag145, 3, !dbg !216
  %cusan_leastBits147 = xor i64 %cusan_origPtrInt138, %cusan_gepPtrInt139, !dbg !216
  %cusan_isInvalid148 = lshr i64 %cusan_leastBits147, %cusan_shiftBaseSize146, !dbg !216
  %cusan_isInvalidCmp149 = icmp ugt i64 %cusan_isInvalid148, 0, !dbg !216
  %cusan_isInvalidZExt150 = zext i1 %cusan_isInvalidCmp149 to i64, !dbg !216
  %cusan_isInvalidShifted151 = shl i64 %cusan_isInvalidZExt150, 63, !dbg !216
  %cusan_newGEPInt152 = or i64 %cusan_gepPtrInt139, %cusan_isInvalidShifted151, !dbg !216
  %cusan_newGEP153 = inttoptr i64 %cusan_newGEPInt152 to ptr, !dbg !216
  %cusan_ptrInt387 = ptrtoint ptr %cusan_newGEP153 to i64, !dbg !216
  %cusan_isInvalidPtr388 = icmp uge i64 %cusan_ptrInt387, -9223372036854775808, !dbg !216
  %cusan_rawPtrInt389 = and i64 %cusan_ptrInt387, -1152780767118491649, !dbg !216
  %cusan_rawPtr390 = inttoptr i64 %cusan_rawPtrInt389 to ptr, !dbg !216
  %cusan_isLocalShifted391 = lshr i64 %cusan_ptrInt387, 47, !dbg !216
  %cusan_isLocal392 = and i64 %cusan_isLocalShifted391, 1, !dbg !216
  %cusan_dynOff393 = mul i64 %cusan_isLocal392, 7, !dbg !216
  %cusan_dynOff394 = add i64 %cusan_dynOff393, 41, !dbg !216
  %cusan_ptrEpoch395 = lshr i64 %cusan_ptrInt387, 54, !dbg !216
  %cusan_ptrEpochCast396 = trunc i64 %cusan_ptrEpoch395 to i8, !dbg !216
  %cusan_isEpochInvalid397 = icmp ugt i8 %cusan_ptrEpochCast396, %cusan_epochRem, !dbg !216
  %cusan_isLocali1398 = trunc i64 %cusan_isLocal392 to i1, !dbg !216
  %cusan_isEpochInvalidOrPtr399 = and i1 %cusan_isEpochInvalid397, %cusan_isLocali1398, !dbg !216
  %cusan_tagPart400 = lshr i64 %cusan_ptrInt387, %cusan_dynOff394, !dbg !216
  %cusan_tag401 = and i64 %cusan_tagPart400, 63, !dbg !216
  %cusan_alignMask402 = shl i64 8, %cusan_tag401, !dbg !216
  %cusan_alignMask403 = sub i64 %cusan_alignMask402, 1, !dbg !216
  %cusan_alignMask404 = xor i64 %cusan_alignMask403, -1, !dbg !216
  %cusan_alignedPtrInt405 = and i64 %cusan_rawPtrInt389, %cusan_alignMask404, !dbg !216
  %cusan_alignedPtr406 = inttoptr i64 %cusan_alignedPtrInt405 to ptr, !dbg !216
  %cusan_exactSize407 = load i64, ptr %cusan_alignedPtr406, align 8, !dbg !216
  %cusan_bound408 = add i64 %cusan_rawPtrInt389, 8, !dbg !216
  %cusan_sizeBound409 = add i64 %cusan_alignedPtrInt405, %cusan_exactSize407, !dbg !216
  %cusan_isInvalid410 = icmp ugt i64 %cusan_bound408, %cusan_sizeBound409, !dbg !216
  %cusan_accessOff411 = sub i64 %cusan_rawPtrInt389, %cusan_alignedPtrInt405, !dbg !216
  %cusan_isInvalidLeft412 = icmp slt i64 %cusan_accessOff411, 8, !dbg !216
  %cusan_isInvalid413 = or i1 %cusan_isInvalid410, %cusan_isInvalidLeft412, !dbg !216
  %cusan_isInvalidFinal414 = or i1 %cusan_isInvalid413, %cusan_isInvalidPtr388, !dbg !216
  %cusan_isInvalidOrEpoch415 = or i1 %cusan_isInvalidFinal414, %cusan_isEpochInvalidOrPtr399, !dbg !216
  br i1 %cusan_isInvalidOrEpoch415, label %cusan_warn416, label %mem.cont417, !dbg !216, !prof !18

mem.cont417:                                      ; preds = %cusan_warn416, %.preheader
  %84 = load double, ptr %cusan_rawPtr390, align 8, !dbg !216, !tbaa !50, !cusan_instrumented !13
  %85 = getelementptr double, ptr %3, i64 %82, !dbg !215
  %cusan_origPtrInt154 = ptrtoint ptr %3 to i64, !dbg !217
  %cusan_gepPtrInt155 = ptrtoint ptr %85 to i64, !dbg !217
  %cusan_isLocalShifted156 = lshr i64 %cusan_origPtrInt154, 47, !dbg !217
  %cusan_isLocal157 = and i64 %cusan_isLocalShifted156, 1, !dbg !217
  %cusan_dynOff158 = mul i64 %cusan_isLocal157, 7, !dbg !217
  %cusan_dynOff159 = add i64 %cusan_dynOff158, 41, !dbg !217
  %cusan_tagPart160 = lshr i64 %cusan_origPtrInt154, %cusan_dynOff159, !dbg !217
  %cusan_tag161 = and i64 %cusan_tagPart160, 63, !dbg !217
  %cusan_shiftBaseSize162 = add i64 %cusan_tag161, 3, !dbg !217
  %cusan_leastBits163 = xor i64 %cusan_origPtrInt154, %cusan_gepPtrInt155, !dbg !217
  %cusan_isInvalid164 = lshr i64 %cusan_leastBits163, %cusan_shiftBaseSize162, !dbg !217
  %cusan_isInvalidCmp165 = icmp ugt i64 %cusan_isInvalid164, 0, !dbg !217
  %cusan_isInvalidZExt166 = zext i1 %cusan_isInvalidCmp165 to i64, !dbg !217
  %cusan_isInvalidShifted167 = shl i64 %cusan_isInvalidZExt166, 63, !dbg !217
  %cusan_newGEPInt168 = or i64 %cusan_gepPtrInt155, %cusan_isInvalidShifted167, !dbg !217
  %cusan_newGEP169 = inttoptr i64 %cusan_newGEPInt168 to ptr, !dbg !217
  %86 = fadd contract double %79, %84, !dbg !217
  %cusan_ptrInt418 = ptrtoint ptr %cusan_newGEP169 to i64, !dbg !218
  %cusan_isInvalidPtr419 = icmp uge i64 %cusan_ptrInt418, -9223372036854775808, !dbg !218
  %cusan_rawPtrInt420 = and i64 %cusan_ptrInt418, -1152780767118491649, !dbg !218
  %cusan_rawPtr421 = inttoptr i64 %cusan_rawPtrInt420 to ptr, !dbg !218
  %cusan_isLocalShifted422 = lshr i64 %cusan_ptrInt418, 47, !dbg !218
  %cusan_isLocal423 = and i64 %cusan_isLocalShifted422, 1, !dbg !218
  %cusan_dynOff424 = mul i64 %cusan_isLocal423, 7, !dbg !218
  %cusan_dynOff425 = add i64 %cusan_dynOff424, 41, !dbg !218
  %cusan_ptrEpoch426 = lshr i64 %cusan_ptrInt418, 54, !dbg !218
  %cusan_ptrEpochCast427 = trunc i64 %cusan_ptrEpoch426 to i8, !dbg !218
  %cusan_isEpochInvalid428 = icmp ugt i8 %cusan_ptrEpochCast427, %cusan_epochRem, !dbg !218
  %cusan_isLocali1429 = trunc i64 %cusan_isLocal423 to i1, !dbg !218
  %cusan_isEpochInvalidOrPtr430 = and i1 %cusan_isEpochInvalid428, %cusan_isLocali1429, !dbg !218
  %cusan_tagPart431 = lshr i64 %cusan_ptrInt418, %cusan_dynOff425, !dbg !218
  %cusan_tag432 = and i64 %cusan_tagPart431, 63, !dbg !218
  %cusan_alignMask433 = shl i64 8, %cusan_tag432, !dbg !218
  %cusan_alignMask434 = sub i64 %cusan_alignMask433, 1, !dbg !218
  %cusan_alignMask435 = xor i64 %cusan_alignMask434, -1, !dbg !218
  %cusan_alignedPtrInt436 = and i64 %cusan_rawPtrInt420, %cusan_alignMask435, !dbg !218
  %cusan_alignedPtr437 = inttoptr i64 %cusan_alignedPtrInt436 to ptr, !dbg !218
  %cusan_exactSize438 = load i64, ptr %cusan_alignedPtr437, align 8, !dbg !218
  %cusan_bound439 = add i64 %cusan_rawPtrInt420, 8, !dbg !218
  %cusan_sizeBound440 = add i64 %cusan_alignedPtrInt436, %cusan_exactSize438, !dbg !218
  %cusan_isInvalid441 = icmp ugt i64 %cusan_bound439, %cusan_sizeBound440, !dbg !218
  %cusan_accessOff442 = sub i64 %cusan_rawPtrInt420, %cusan_alignedPtrInt436, !dbg !218
  %cusan_isInvalidLeft443 = icmp slt i64 %cusan_accessOff442, 8, !dbg !218
  %cusan_isInvalid444 = or i1 %cusan_isInvalid441, %cusan_isInvalidLeft443, !dbg !218
  %cusan_isInvalidFinal445 = or i1 %cusan_isInvalid444, %cusan_isInvalidPtr419, !dbg !218
  %cusan_isInvalidOrEpoch446 = or i1 %cusan_isInvalidFinal445, %cusan_isEpochInvalidOrPtr430, !dbg !218
  br i1 %cusan_isInvalidOrEpoch446, label %cusan_warn447, label %mem.cont448, !dbg !218, !prof !18

mem.cont448:                                      ; preds = %cusan_warn447, %mem.cont417
  store double %86, ptr %cusan_rawPtr421, align 8, !dbg !218, !tbaa !50, !cusan_instrumented !13
  %87 = add nuw nsw i32 %80, 1, !dbg !219
  %88 = add nuw nsw i32 %81, 1, !dbg !214
  %89 = icmp eq i32 %88, %42, !dbg !214
  br i1 %89, label %.loopexit.loopexit, label %.preheader, !dbg !214, !llvm.loop !222

.loopexit.loopexit:                               ; preds = %mem.cont448
  br label %.loopexit, !dbg !223

.loopexit:                                        ; preds = %.loopexit.loopexit, %.loopexit3, %mem.cont300
  %90 = sitofp i32 %1 to double, !dbg !223
  %91 = fdiv contract double 1.000000e+00, %90, !dbg !224
  %cusan_ptrInt449 = ptrtoint ptr %5 to i64, !dbg !225
  %cusan_isInvalidPtr450 = icmp uge i64 %cusan_ptrInt449, -9223372036854775808, !dbg !225
  %cusan_rawPtrInt451 = and i64 %cusan_ptrInt449, -1152780767118491649, !dbg !225
  %cusan_rawPtr452 = inttoptr i64 %cusan_rawPtrInt451 to ptr, !dbg !225
  %cusan_isLocalShifted453 = lshr i64 %cusan_ptrInt449, 47, !dbg !225
  %cusan_isLocal454 = and i64 %cusan_isLocalShifted453, 1, !dbg !225
  %cusan_dynOff455 = mul i64 %cusan_isLocal454, 7, !dbg !225
  %cusan_dynOff456 = add i64 %cusan_dynOff455, 41, !dbg !225
  %cusan_ptrEpoch457 = lshr i64 %cusan_ptrInt449, 54, !dbg !225
  %cusan_ptrEpochCast458 = trunc i64 %cusan_ptrEpoch457 to i8, !dbg !225
  %cusan_isEpochInvalid459 = icmp ugt i8 %cusan_ptrEpochCast458, %cusan_epochRem, !dbg !225
  %cusan_isLocali1460 = trunc i64 %cusan_isLocal454 to i1, !dbg !225
  %cusan_isEpochInvalidOrPtr461 = and i1 %cusan_isEpochInvalid459, %cusan_isLocali1460, !dbg !225
  %cusan_tagPart462 = lshr i64 %cusan_ptrInt449, %cusan_dynOff456, !dbg !225
  %cusan_tag463 = and i64 %cusan_tagPart462, 63, !dbg !225
  %cusan_alignMask464 = shl i64 8, %cusan_tag463, !dbg !225
  %cusan_alignMask465 = sub i64 %cusan_alignMask464, 1, !dbg !225
  %cusan_alignMask466 = xor i64 %cusan_alignMask465, -1, !dbg !225
  %cusan_alignedPtrInt467 = and i64 %cusan_rawPtrInt451, %cusan_alignMask466, !dbg !225
  %cusan_alignedPtr468 = inttoptr i64 %cusan_alignedPtrInt467 to ptr, !dbg !225
  %cusan_exactSize469 = load i64, ptr %cusan_alignedPtr468, align 8, !dbg !225
  %cusan_bound470 = add i64 %cusan_rawPtrInt451, 4, !dbg !225
  %cusan_sizeBound471 = add i64 %cusan_alignedPtrInt467, %cusan_exactSize469, !dbg !225
  %cusan_isInvalid472 = icmp ugt i64 %cusan_bound470, %cusan_sizeBound471, !dbg !225
  %cusan_accessOff473 = sub i64 %cusan_rawPtrInt451, %cusan_alignedPtrInt467, !dbg !225
  %cusan_isInvalidLeft474 = icmp slt i64 %cusan_accessOff473, 8, !dbg !225
  %cusan_isInvalid475 = or i1 %cusan_isInvalid472, %cusan_isInvalidLeft474, !dbg !225
  %cusan_isInvalidFinal476 = or i1 %cusan_isInvalid475, %cusan_isInvalidPtr450, !dbg !225
  %cusan_isInvalidOrEpoch477 = or i1 %cusan_isInvalidFinal476, %cusan_isEpochInvalidOrPtr461, !dbg !225
  br i1 %cusan_isInvalidOrEpoch477, label %cusan_warn478, label %mem.cont479, !dbg !225, !prof !18

mem.cont479:                                      ; preds = %cusan_warn478, %.loopexit
  %92 = load i32, ptr %cusan_rawPtr452, align 4, !dbg !225, !tbaa !19, !cusan_instrumented !13
  %93 = mul nsw i32 %92, 1103515245, !dbg !227
  %94 = add nsw i32 %93, 12345, !dbg !228
  %95 = srem i32 %94, 2147483647, !dbg !229
  %cusan_ptrInt480 = ptrtoint ptr %5 to i64, !dbg !230
  %cusan_isInvalidPtr481 = icmp uge i64 %cusan_ptrInt480, -9223372036854775808, !dbg !230
  %cusan_rawPtrInt482 = and i64 %cusan_ptrInt480, -1152780767118491649, !dbg !230
  %cusan_rawPtr483 = inttoptr i64 %cusan_rawPtrInt482 to ptr, !dbg !230
  store i32 %95, ptr %cusan_rawPtr483, align 4, !dbg !230, !tbaa !19
  %96 = sitofp i32 %95 to double, !dbg !231
  %97 = fdiv contract double %96, 0x41DFFFFFFFC00000, !dbg !232
  %98 = tail call noundef double @llvm.nvvm.fabs.f64(double %97), !dbg !233
  %99 = fmul contract double %91, %98, !dbg !235
  %cusan_ptrInt484 = ptrtoint ptr %4 to i64, !dbg !236
  %cusan_isInvalidPtr485 = icmp uge i64 %cusan_ptrInt484, -9223372036854775808, !dbg !236
  %cusan_rawPtrInt486 = and i64 %cusan_ptrInt484, -1152780767118491649, !dbg !236
  %cusan_rawPtr487 = inttoptr i64 %cusan_rawPtrInt486 to ptr, !dbg !236
  %cusan_isLocalShifted488 = lshr i64 %cusan_ptrInt484, 47, !dbg !236
  %cusan_isLocal489 = and i64 %cusan_isLocalShifted488, 1, !dbg !236
  %cusan_dynOff490 = mul i64 %cusan_isLocal489, 7, !dbg !236
  %cusan_dynOff491 = add i64 %cusan_dynOff490, 41, !dbg !236
  %cusan_ptrEpoch492 = lshr i64 %cusan_ptrInt484, 54, !dbg !236
  %cusan_ptrEpochCast493 = trunc i64 %cusan_ptrEpoch492 to i8, !dbg !236
  %cusan_isEpochInvalid494 = icmp ugt i8 %cusan_ptrEpochCast493, %cusan_epochRem, !dbg !236
  %cusan_isLocali1495 = trunc i64 %cusan_isLocal489 to i1, !dbg !236
  %cusan_isEpochInvalidOrPtr496 = and i1 %cusan_isEpochInvalid494, %cusan_isLocali1495, !dbg !236
  %cusan_tagPart497 = lshr i64 %cusan_ptrInt484, %cusan_dynOff491, !dbg !236
  %cusan_tag498 = and i64 %cusan_tagPart497, 63, !dbg !236
  %cusan_alignMask499 = shl i64 8, %cusan_tag498, !dbg !236
  %cusan_alignMask500 = sub i64 %cusan_alignMask499, 1, !dbg !236
  %cusan_alignMask501 = xor i64 %cusan_alignMask500, -1, !dbg !236
  %cusan_alignedPtrInt502 = and i64 %cusan_rawPtrInt486, %cusan_alignMask501, !dbg !236
  %cusan_alignedPtr503 = inttoptr i64 %cusan_alignedPtrInt502 to ptr, !dbg !236
  %cusan_exactSize504 = load i64, ptr %cusan_alignedPtr503, align 8, !dbg !236
  %cusan_bound505 = add i64 %cusan_rawPtrInt486, 8, !dbg !236
  %cusan_sizeBound506 = add i64 %cusan_alignedPtrInt502, %cusan_exactSize504, !dbg !236
  %cusan_isInvalid507 = icmp ugt i64 %cusan_bound505, %cusan_sizeBound506, !dbg !236
  %cusan_accessOff508 = sub i64 %cusan_rawPtrInt486, %cusan_alignedPtrInt502, !dbg !236
  %cusan_isInvalidLeft509 = icmp slt i64 %cusan_accessOff508, 8, !dbg !236
  %cusan_isInvalid510 = or i1 %cusan_isInvalid507, %cusan_isInvalidLeft509, !dbg !236
  %cusan_isInvalidFinal511 = or i1 %cusan_isInvalid510, %cusan_isInvalidPtr485, !dbg !236
  %cusan_isInvalidOrEpoch512 = or i1 %cusan_isInvalidFinal511, %cusan_isEpochInvalidOrPtr496, !dbg !236
  br i1 %cusan_isInvalidOrEpoch512, label %cusan_warn513, label %mem.cont514, !dbg !236, !prof !18

mem.cont514:                                      ; preds = %cusan_warn513, %mem.cont479
  store double %99, ptr %cusan_rawPtr487, align 8, !dbg !236, !tbaa !50, !cusan_instrumented !13
  br label %100, !dbg !237

100:                                              ; preds = %mem.cont514, %34
  tail call void @llvm.nvvm.barrier0(), !dbg !238
  br i1 %23, label %101, label %103, !dbg !239

101:                                              ; preds = %100
  %cusan_ptrInt515 = ptrtoint ptr %4 to i64, !dbg !240
  %cusan_isInvalidPtr516 = icmp uge i64 %cusan_ptrInt515, -9223372036854775808, !dbg !240
  %cusan_rawPtrInt517 = and i64 %cusan_ptrInt515, -1152780767118491649, !dbg !240
  %cusan_rawPtr518 = inttoptr i64 %cusan_rawPtrInt517 to ptr, !dbg !240
  %cusan_isLocalShifted519 = lshr i64 %cusan_ptrInt515, 47, !dbg !240
  %cusan_isLocal520 = and i64 %cusan_isLocalShifted519, 1, !dbg !240
  %cusan_dynOff521 = mul i64 %cusan_isLocal520, 7, !dbg !240
  %cusan_dynOff522 = add i64 %cusan_dynOff521, 41, !dbg !240
  %cusan_ptrEpoch523 = lshr i64 %cusan_ptrInt515, 54, !dbg !240
  %cusan_ptrEpochCast524 = trunc i64 %cusan_ptrEpoch523 to i8, !dbg !240
  %cusan_isEpochInvalid525 = icmp ugt i8 %cusan_ptrEpochCast524, %cusan_epochRem, !dbg !240
  %cusan_isLocali1526 = trunc i64 %cusan_isLocal520 to i1, !dbg !240
  %cusan_isEpochInvalidOrPtr527 = and i1 %cusan_isEpochInvalid525, %cusan_isLocali1526, !dbg !240
  %cusan_tagPart528 = lshr i64 %cusan_ptrInt515, %cusan_dynOff522, !dbg !240
  %cusan_tag529 = and i64 %cusan_tagPart528, 63, !dbg !240
  %cusan_alignMask530 = shl i64 8, %cusan_tag529, !dbg !240
  %cusan_alignMask531 = sub i64 %cusan_alignMask530, 1, !dbg !240
  %cusan_alignMask532 = xor i64 %cusan_alignMask531, -1, !dbg !240
  %cusan_alignedPtrInt533 = and i64 %cusan_rawPtrInt517, %cusan_alignMask532, !dbg !240
  %cusan_alignedPtr534 = inttoptr i64 %cusan_alignedPtrInt533 to ptr, !dbg !240
  %cusan_exactSize535 = load i64, ptr %cusan_alignedPtr534, align 8, !dbg !240
  %cusan_bound536 = add i64 %cusan_rawPtrInt517, 8, !dbg !240
  %cusan_sizeBound537 = add i64 %cusan_alignedPtrInt533, %cusan_exactSize535, !dbg !240
  %cusan_isInvalid538 = icmp ugt i64 %cusan_bound536, %cusan_sizeBound537, !dbg !240
  %cusan_accessOff539 = sub i64 %cusan_rawPtrInt517, %cusan_alignedPtrInt533, !dbg !240
  %cusan_isInvalidLeft540 = icmp slt i64 %cusan_accessOff539, 8, !dbg !240
  %cusan_isInvalid541 = or i1 %cusan_isInvalid538, %cusan_isInvalidLeft540, !dbg !240
  %cusan_isInvalidFinal542 = or i1 %cusan_isInvalid541, %cusan_isInvalidPtr516, !dbg !240
  %cusan_isInvalidOrEpoch543 = or i1 %cusan_isInvalidFinal542, %cusan_isEpochInvalidOrPtr527, !dbg !240
  br i1 %cusan_isInvalidOrEpoch543, label %cusan_warn544, label %mem.cont545, !dbg !240, !prof !18

mem.cont545:                                      ; preds = %cusan_warn544, %101
  %102 = load double, ptr %cusan_rawPtr518, align 8, !dbg !240, !tbaa !50, !cusan_instrumented !13
  %cusan_isInvalidLeft546 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE2u1 to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE2u1 to ptr) to i64)), 0, !dbg !241
  %cusan_isInvalid547 = or i1 false, %cusan_isInvalidLeft546, !dbg !241
  br i1 %cusan_isInvalid547, label %cusan_warn548, label %mem.cont549, !dbg !241, !prof !18

mem.cont549:                                      ; preds = %cusan_warn548, %mem.cont545
  store double %102, ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE2u1 to ptr), align 8, !dbg !241, !tbaa !50
  br label %103, !dbg !242

103:                                              ; preds = %mem.cont549, %100
  tail call void @llvm.nvvm.barrier0(), !dbg !243
  br i1 %27, label %104, label %112, !dbg !244

104:                                              ; preds = %103
  %cusan_isInvalidLeft550 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE2u1 to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE2u1 to ptr) to i64)), 0, !dbg !245
  %cusan_isInvalid551 = or i1 false, %cusan_isInvalidLeft550, !dbg !245
  br i1 %cusan_isInvalid551, label %cusan_warn552, label %mem.cont553, !dbg !245, !prof !18

mem.cont553:                                      ; preds = %cusan_warn552, %104
  %105 = load double, ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE2u1 to ptr), align 8, !dbg !245, !tbaa !50
  %106 = sitofp i32 %22 to double, !dbg !246
  %107 = sitofp i32 %1 to double, !dbg !247
  %108 = fdiv contract double %106, %107, !dbg !248
  %109 = fadd contract double %108, %105, !dbg !249
  %110 = sext i32 %22 to i64, !dbg !250
  %111 = getelementptr inbounds double, ptr %4, i64 %110, !dbg !250
  %cusan_origPtrInt170 = ptrtoint ptr %4 to i64, !dbg !251
  %cusan_gepPtrInt171 = ptrtoint ptr %111 to i64, !dbg !251
  %cusan_isLocalShifted172 = lshr i64 %cusan_origPtrInt170, 47, !dbg !251
  %cusan_isLocal173 = and i64 %cusan_isLocalShifted172, 1, !dbg !251
  %cusan_dynOff174 = mul i64 %cusan_isLocal173, 7, !dbg !251
  %cusan_dynOff175 = add i64 %cusan_dynOff174, 41, !dbg !251
  %cusan_tagPart176 = lshr i64 %cusan_origPtrInt170, %cusan_dynOff175, !dbg !251
  %cusan_tag177 = and i64 %cusan_tagPart176, 63, !dbg !251
  %cusan_shiftBaseSize178 = add i64 %cusan_tag177, 3, !dbg !251
  %cusan_leastBits179 = xor i64 %cusan_origPtrInt170, %cusan_gepPtrInt171, !dbg !251
  %cusan_isInvalid180 = lshr i64 %cusan_leastBits179, %cusan_shiftBaseSize178, !dbg !251
  %cusan_isInvalidCmp181 = icmp ugt i64 %cusan_isInvalid180, 0, !dbg !251
  %cusan_isInvalidZExt182 = zext i1 %cusan_isInvalidCmp181 to i64, !dbg !251
  %cusan_isInvalidShifted183 = shl i64 %cusan_isInvalidZExt182, 63, !dbg !251
  %cusan_newGEPInt184 = or i64 %cusan_gepPtrInt171, %cusan_isInvalidShifted183, !dbg !251
  %cusan_newGEP185 = inttoptr i64 %cusan_newGEPInt184 to ptr, !dbg !251
  %cusan_ptrInt554 = ptrtoint ptr %cusan_newGEP185 to i64, !dbg !251
  %cusan_isInvalidPtr555 = icmp uge i64 %cusan_ptrInt554, -9223372036854775808, !dbg !251
  %cusan_rawPtrInt556 = and i64 %cusan_ptrInt554, -1152780767118491649, !dbg !251
  %cusan_rawPtr557 = inttoptr i64 %cusan_rawPtrInt556 to ptr, !dbg !251
  %cusan_isLocalShifted558 = lshr i64 %cusan_ptrInt554, 47, !dbg !251
  %cusan_isLocal559 = and i64 %cusan_isLocalShifted558, 1, !dbg !251
  %cusan_dynOff560 = mul i64 %cusan_isLocal559, 7, !dbg !251
  %cusan_dynOff561 = add i64 %cusan_dynOff560, 41, !dbg !251
  %cusan_ptrEpoch562 = lshr i64 %cusan_ptrInt554, 54, !dbg !251
  %cusan_ptrEpochCast563 = trunc i64 %cusan_ptrEpoch562 to i8, !dbg !251
  %cusan_isEpochInvalid564 = icmp ugt i8 %cusan_ptrEpochCast563, %cusan_epochRem, !dbg !251
  %cusan_isLocali1565 = trunc i64 %cusan_isLocal559 to i1, !dbg !251
  %cusan_isEpochInvalidOrPtr566 = and i1 %cusan_isEpochInvalid564, %cusan_isLocali1565, !dbg !251
  %cusan_tagPart567 = lshr i64 %cusan_ptrInt554, %cusan_dynOff561, !dbg !251
  %cusan_tag568 = and i64 %cusan_tagPart567, 63, !dbg !251
  %cusan_alignMask569 = shl i64 8, %cusan_tag568, !dbg !251
  %cusan_alignMask570 = sub i64 %cusan_alignMask569, 1, !dbg !251
  %cusan_alignMask571 = xor i64 %cusan_alignMask570, -1, !dbg !251
  %cusan_alignedPtrInt572 = and i64 %cusan_rawPtrInt556, %cusan_alignMask571, !dbg !251
  %cusan_alignedPtr573 = inttoptr i64 %cusan_alignedPtrInt572 to ptr, !dbg !251
  %cusan_exactSize574 = load i64, ptr %cusan_alignedPtr573, align 8, !dbg !251
  %cusan_bound575 = add i64 %cusan_rawPtrInt556, 8, !dbg !251
  %cusan_sizeBound576 = add i64 %cusan_alignedPtrInt572, %cusan_exactSize574, !dbg !251
  %cusan_isInvalid577 = icmp ugt i64 %cusan_bound575, %cusan_sizeBound576, !dbg !251
  %cusan_accessOff578 = sub i64 %cusan_rawPtrInt556, %cusan_alignedPtrInt572, !dbg !251
  %cusan_isInvalidLeft579 = icmp slt i64 %cusan_accessOff578, 8, !dbg !251
  %cusan_isInvalid580 = or i1 %cusan_isInvalid577, %cusan_isInvalidLeft579, !dbg !251
  %cusan_isInvalidFinal581 = or i1 %cusan_isInvalid580, %cusan_isInvalidPtr555, !dbg !251
  %cusan_isInvalidOrEpoch582 = or i1 %cusan_isInvalidFinal581, %cusan_isEpochInvalidOrPtr566, !dbg !251
  br i1 %cusan_isInvalidOrEpoch582, label %cusan_warn583, label %mem.cont584, !dbg !251, !prof !18

mem.cont584:                                      ; preds = %cusan_warn583, %mem.cont553
  store double %109, ptr %cusan_rawPtr557, align 8, !dbg !251, !tbaa !50, !cusan_instrumented !13
  br label %112, !dbg !252

112:                                              ; preds = %mem.cont584, %103
  ret void, !dbg !253

cusan_warn:                                       ; preds = %24
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !198, !cusan_instrumented !13
  br label %mem.cont, !dbg !198

cusan_warn198:                                    ; preds = %mem.cont
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !199, !cusan_instrumented !13
  br label %mem.cont199, !dbg !199

cusan_warn229:                                    ; preds = %28
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !203, !cusan_instrumented !13
  br label %mem.cont230, !dbg !203

cusan_warn233:                                    ; preds = %mem.cont230
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !204, !cusan_instrumented !13
  br label %mem.cont234, !dbg !204

cusan_warn268:                                    ; preds = %36
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !210, !cusan_instrumented !13
  br label %mem.cont269, !dbg !210

cusan_warn299:                                    ; preds = %mem.cont269
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !212, !cusan_instrumented !13
  br label %mem.cont300, !dbg !212

cusan_warn354:                                    ; preds = %46
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !216, !cusan_instrumented !13
  br label %mem.cont355, !dbg !216

cusan_warn385:                                    ; preds = %mem.cont355
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !218, !cusan_instrumented !13
  br label %mem.cont386, !dbg !218

cusan_warn416:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !216, !cusan_instrumented !13
  br label %mem.cont417, !dbg !216

cusan_warn447:                                    ; preds = %mem.cont417
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !218, !cusan_instrumented !13
  br label %mem.cont448, !dbg !218

cusan_warn478:                                    ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !225, !cusan_instrumented !13
  br label %mem.cont479, !dbg !225

cusan_warn513:                                    ; preds = %mem.cont479
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !236, !cusan_instrumented !13
  br label %mem.cont514, !dbg !236

cusan_warn544:                                    ; preds = %101
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !240, !cusan_instrumented !13
  br label %mem.cont545, !dbg !240

cusan_warn548:                                    ; preds = %mem.cont545
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !241, !cusan_instrumented !13
  br label %mem.cont549, !dbg !241

cusan_warn552:                                    ; preds = %104
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !245, !cusan_instrumented !13
  br label %mem.cont553, !dbg !245

cusan_warn583:                                    ; preds = %mem.cont553
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !251, !cusan_instrumented !13
  br label %mem.cont584, !dbg !251
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z10sum_kernelPdi(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #9 !dbg !254 {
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
  %3 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !255
  %4 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !255
  %5 = add i32 %4, %3, !dbg !255
  %6 = add i32 %cusan_tid_x, %5, !dbg !255
  %7 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !255
  %8 = mul i32 %cusan_blk_z, %7, !dbg !255
  %9 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !255
  %10 = add i32 %9, %8, !dbg !255
  %11 = add i32 %cusan_blk_x, %10, !dbg !255
  %12 = mul i32 %11, %blockSize, !dbg !255
  %13 = add i32 %6, %12, !dbg !255
  %cusan_epochIdx = urem i32 %13, 524288, !dbg !255
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !255
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !255
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !255
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !255
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !255
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !255
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !255
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !255
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !257
  %16 = mul i32 %15, %14, !dbg !259
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !260
  %18 = sub nsw i32 0, %17, !dbg !262
  %19 = icmp eq i32 %16, %18, !dbg !262
  br i1 %19, label %20, label %98, !dbg !262

20:                                               ; preds = %2
  %21 = sitofp i32 %1 to double, !dbg !263
  %22 = fmul contract double %21, 0x3F60000000000000, !dbg !264
  %23 = tail call noundef double @llvm.ceil.f64(double %22), !dbg !265
  %24 = fptosi double %23 to i32, !dbg !268
  %25 = icmp sgt i32 %24, 0, !dbg !269
  br i1 %25, label %26, label %.loopexit, !dbg !270

26:                                               ; preds = %20
  %27 = and i32 %24, 3, !dbg !270
  %28 = icmp ult i32 %24, 4, !dbg !270
  br i1 %28, label %.loopexit1, label %29, !dbg !270

29:                                               ; preds = %26
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !270
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !270
  %cusan_gepPtrInt = ptrtoint ptr %30 to i64, !dbg !270
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 47, !dbg !270
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !270
  %cusan_dynOff = mul i64 %cusan_isLocal, 7, !dbg !270
  %cusan_dynOff13 = add i64 %cusan_dynOff, 41, !dbg !270
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff13, !dbg !270
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !270
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !270
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !270
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !270
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !270
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !270
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !270
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !270
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !270
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !270
  %cusan_origPtrInt14 = ptrtoint ptr %0 to i64, !dbg !270
  %cusan_gepPtrInt15 = ptrtoint ptr %31 to i64, !dbg !270
  %cusan_isLocalShifted16 = lshr i64 %cusan_origPtrInt14, 47, !dbg !270
  %cusan_isLocal17 = and i64 %cusan_isLocalShifted16, 1, !dbg !270
  %cusan_dynOff18 = mul i64 %cusan_isLocal17, 7, !dbg !270
  %cusan_dynOff19 = add i64 %cusan_dynOff18, 41, !dbg !270
  %cusan_tagPart20 = lshr i64 %cusan_origPtrInt14, %cusan_dynOff19, !dbg !270
  %cusan_tag21 = and i64 %cusan_tagPart20, 63, !dbg !270
  %cusan_shiftBaseSize22 = add i64 %cusan_tag21, 3, !dbg !270
  %cusan_leastBits23 = xor i64 %cusan_origPtrInt14, %cusan_gepPtrInt15, !dbg !270
  %cusan_isInvalid24 = lshr i64 %cusan_leastBits23, %cusan_shiftBaseSize22, !dbg !270
  %cusan_isInvalidCmp25 = icmp ugt i64 %cusan_isInvalid24, 0, !dbg !270
  %cusan_isInvalidZExt26 = zext i1 %cusan_isInvalidCmp25 to i64, !dbg !270
  %cusan_isInvalidShifted27 = shl i64 %cusan_isInvalidZExt26, 63, !dbg !270
  %cusan_newGEPInt28 = or i64 %cusan_gepPtrInt15, %cusan_isInvalidShifted27, !dbg !270
  %cusan_newGEP29 = inttoptr i64 %cusan_newGEPInt28 to ptr, !dbg !270
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !270
  %cusan_origPtrInt30 = ptrtoint ptr %0 to i64, !dbg !270
  %cusan_gepPtrInt31 = ptrtoint ptr %32 to i64, !dbg !270
  %cusan_isLocalShifted32 = lshr i64 %cusan_origPtrInt30, 47, !dbg !270
  %cusan_isLocal33 = and i64 %cusan_isLocalShifted32, 1, !dbg !270
  %cusan_dynOff34 = mul i64 %cusan_isLocal33, 7, !dbg !270
  %cusan_dynOff35 = add i64 %cusan_dynOff34, 41, !dbg !270
  %cusan_tagPart36 = lshr i64 %cusan_origPtrInt30, %cusan_dynOff35, !dbg !270
  %cusan_tag37 = and i64 %cusan_tagPart36, 63, !dbg !270
  %cusan_shiftBaseSize38 = add i64 %cusan_tag37, 3, !dbg !270
  %cusan_leastBits39 = xor i64 %cusan_origPtrInt30, %cusan_gepPtrInt31, !dbg !270
  %cusan_isInvalid40 = lshr i64 %cusan_leastBits39, %cusan_shiftBaseSize38, !dbg !270
  %cusan_isInvalidCmp41 = icmp ugt i64 %cusan_isInvalid40, 0, !dbg !270
  %cusan_isInvalidZExt42 = zext i1 %cusan_isInvalidCmp41 to i64, !dbg !270
  %cusan_isInvalidShifted43 = shl i64 %cusan_isInvalidZExt42, 63, !dbg !270
  %cusan_newGEPInt44 = or i64 %cusan_gepPtrInt31, %cusan_isInvalidShifted43, !dbg !270
  %cusan_newGEP45 = inttoptr i64 %cusan_newGEPInt44 to ptr, !dbg !270
  %33 = add nsw i32 %24, -4, !dbg !270
  %34 = icmp ult i32 %33, 4, !dbg !270
  br i1 %34, label %.loopexit1.loopexit.unr-lcssa, label %.new, !dbg !270

.new:                                             ; preds = %29
  %35 = lshr i32 %33, 2, !dbg !270
  %36 = add nuw nsw i32 %35, 1, !dbg !270
  %unroll_iter = and i32 %36, 2147483646, !dbg !270
  br label %37, !dbg !270

37:                                               ; preds = %mem.cont318, %.new
  %38 = phi i32 [ 0, %.new ], [ %67, %mem.cont318 ]
  %39 = phi double [ 0.000000e+00, %.new ], [ %66, %mem.cont318 ]
  %niter = phi i32 [ 0, %.new ], [ %niter.next.1, %mem.cont318 ]
  %40 = zext nneg i32 %38 to i64, !dbg !271
  %41 = getelementptr inbounds nuw double, ptr %0, i64 %40, !dbg !271
  %cusan_origPtrInt46 = ptrtoint ptr %0 to i64, !dbg !271
  %cusan_gepPtrInt47 = ptrtoint ptr %41 to i64, !dbg !271
  %cusan_isLocalShifted48 = lshr i64 %cusan_origPtrInt46, 47, !dbg !271
  %cusan_isLocal49 = and i64 %cusan_isLocalShifted48, 1, !dbg !271
  %cusan_dynOff50 = mul i64 %cusan_isLocal49, 7, !dbg !271
  %cusan_dynOff51 = add i64 %cusan_dynOff50, 41, !dbg !271
  %cusan_tagPart52 = lshr i64 %cusan_origPtrInt46, %cusan_dynOff51, !dbg !271
  %cusan_tag53 = and i64 %cusan_tagPart52, 63, !dbg !271
  %cusan_shiftBaseSize54 = add i64 %cusan_tag53, 3, !dbg !271
  %cusan_leastBits55 = xor i64 %cusan_origPtrInt46, %cusan_gepPtrInt47, !dbg !271
  %cusan_isInvalid56 = lshr i64 %cusan_leastBits55, %cusan_shiftBaseSize54, !dbg !271
  %cusan_isInvalidCmp57 = icmp ugt i64 %cusan_isInvalid56, 0, !dbg !271
  %cusan_isInvalidZExt58 = zext i1 %cusan_isInvalidCmp57 to i64, !dbg !271
  %cusan_isInvalidShifted59 = shl i64 %cusan_isInvalidZExt58, 63, !dbg !271
  %cusan_newGEPInt60 = or i64 %cusan_gepPtrInt47, %cusan_isInvalidShifted59, !dbg !271
  %cusan_newGEP61 = inttoptr i64 %cusan_newGEPInt60 to ptr, !dbg !271
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP61 to i64, !dbg !271
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152780767118491649, !dbg !271
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !271
  %cusan_isLocalShifted254 = lshr i64 %cusan_ptrInt, 47, !dbg !271
  %cusan_isLocal255 = and i64 %cusan_isLocalShifted254, 1, !dbg !271
  %cusan_dynOff256 = mul i64 %cusan_isLocal255, 7, !dbg !271
  %cusan_dynOff257 = add i64 %cusan_dynOff256, 41, !dbg !271
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !271
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !271
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !271
  %cusan_isLocali1 = trunc i64 %cusan_isLocal255 to i1, !dbg !271
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !271
  %cusan_tagPart258 = lshr i64 %cusan_ptrInt, %cusan_dynOff257, !dbg !271
  %cusan_tag259 = and i64 %cusan_tagPart258, 63, !dbg !271
  %cusan_alignMask = shl i64 8, %cusan_tag259, !dbg !271
  %cusan_alignMask260 = sub i64 %cusan_alignMask, 1, !dbg !271
  %cusan_alignMask261 = xor i64 %cusan_alignMask260, -1, !dbg !271
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask261, !dbg !271
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !271
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !271
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !271
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !271
  %cusan_isInvalid262 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !271
  %cusan_accessOff = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !271
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 8, !dbg !271
  %cusan_isInvalid263 = or i1 %cusan_isInvalid262, %cusan_isInvalidLeft, !dbg !271
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid263, %cusan_isInvalidPtr, !dbg !271
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !271
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn, label %mem.cont, !dbg !271, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %37
  %42 = load double, ptr %cusan_rawPtr, align 8, !dbg !271, !tbaa !50, !cusan_instrumented !13
  %43 = fadd contract double %39, %42, !dbg !272
  %44 = getelementptr inbounds nuw double, ptr %30, i64 %40, !dbg !271
  %cusan_origPtrInt62 = ptrtoint ptr %30 to i64, !dbg !271
  %cusan_gepPtrInt63 = ptrtoint ptr %44 to i64, !dbg !271
  %cusan_isLocalShifted64 = lshr i64 %cusan_origPtrInt62, 47, !dbg !271
  %cusan_isLocal65 = and i64 %cusan_isLocalShifted64, 1, !dbg !271
  %cusan_dynOff66 = mul i64 %cusan_isLocal65, 7, !dbg !271
  %cusan_dynOff67 = add i64 %cusan_dynOff66, 41, !dbg !271
  %cusan_tagPart68 = lshr i64 %cusan_origPtrInt62, %cusan_dynOff67, !dbg !271
  %cusan_tag69 = and i64 %cusan_tagPart68, 63, !dbg !271
  %cusan_shiftBaseSize70 = add i64 %cusan_tag69, 3, !dbg !271
  %cusan_leastBits71 = xor i64 %cusan_origPtrInt62, %cusan_gepPtrInt63, !dbg !271
  %cusan_isInvalid72 = lshr i64 %cusan_leastBits71, %cusan_shiftBaseSize70, !dbg !271
  %cusan_isInvalidCmp73 = icmp ugt i64 %cusan_isInvalid72, 0, !dbg !271
  %cusan_isInvalidZExt74 = zext i1 %cusan_isInvalidCmp73 to i64, !dbg !271
  %cusan_isInvalidShifted75 = shl i64 %cusan_isInvalidZExt74, 63, !dbg !271
  %cusan_newGEPInt76 = or i64 %cusan_gepPtrInt63, %cusan_isInvalidShifted75, !dbg !271
  %cusan_newGEP77 = inttoptr i64 %cusan_newGEPInt76 to ptr, !dbg !271
  %cusan_ptrInt264 = ptrtoint ptr %cusan_newGEP77 to i64, !dbg !271
  %cusan_isInvalidPtr265 = icmp uge i64 %cusan_ptrInt264, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt266 = and i64 %cusan_ptrInt264, -1152780767118491649, !dbg !271
  %cusan_rawPtr267 = inttoptr i64 %cusan_rawPtrInt266 to ptr, !dbg !271
  %45 = load double, ptr %cusan_rawPtr267, align 8, !dbg !271, !tbaa !50
  %46 = fadd contract double %43, %45, !dbg !272
  %47 = getelementptr inbounds nuw double, ptr %31, i64 %40, !dbg !271
  %cusan_origPtrInt78 = ptrtoint ptr %31 to i64, !dbg !271
  %cusan_gepPtrInt79 = ptrtoint ptr %47 to i64, !dbg !271
  %cusan_isLocalShifted80 = lshr i64 %cusan_origPtrInt78, 47, !dbg !271
  %cusan_isLocal81 = and i64 %cusan_isLocalShifted80, 1, !dbg !271
  %cusan_dynOff82 = mul i64 %cusan_isLocal81, 7, !dbg !271
  %cusan_dynOff83 = add i64 %cusan_dynOff82, 41, !dbg !271
  %cusan_tagPart84 = lshr i64 %cusan_origPtrInt78, %cusan_dynOff83, !dbg !271
  %cusan_tag85 = and i64 %cusan_tagPart84, 63, !dbg !271
  %cusan_shiftBaseSize86 = add i64 %cusan_tag85, 3, !dbg !271
  %cusan_leastBits87 = xor i64 %cusan_origPtrInt78, %cusan_gepPtrInt79, !dbg !271
  %cusan_isInvalid88 = lshr i64 %cusan_leastBits87, %cusan_shiftBaseSize86, !dbg !271
  %cusan_isInvalidCmp89 = icmp ugt i64 %cusan_isInvalid88, 0, !dbg !271
  %cusan_isInvalidZExt90 = zext i1 %cusan_isInvalidCmp89 to i64, !dbg !271
  %cusan_isInvalidShifted91 = shl i64 %cusan_isInvalidZExt90, 63, !dbg !271
  %cusan_newGEPInt92 = or i64 %cusan_gepPtrInt79, %cusan_isInvalidShifted91, !dbg !271
  %cusan_newGEP93 = inttoptr i64 %cusan_newGEPInt92 to ptr, !dbg !271
  %cusan_ptrInt268 = ptrtoint ptr %cusan_newGEP93 to i64, !dbg !271
  %cusan_isInvalidPtr269 = icmp uge i64 %cusan_ptrInt268, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt270 = and i64 %cusan_ptrInt268, -1152780767118491649, !dbg !271
  %cusan_rawPtr271 = inttoptr i64 %cusan_rawPtrInt270 to ptr, !dbg !271
  %48 = load double, ptr %cusan_rawPtr271, align 8, !dbg !271, !tbaa !50
  %49 = fadd contract double %46, %48, !dbg !272
  %50 = getelementptr inbounds nuw double, ptr %32, i64 %40, !dbg !271
  %cusan_origPtrInt94 = ptrtoint ptr %32 to i64, !dbg !271
  %cusan_gepPtrInt95 = ptrtoint ptr %50 to i64, !dbg !271
  %cusan_isLocalShifted96 = lshr i64 %cusan_origPtrInt94, 47, !dbg !271
  %cusan_isLocal97 = and i64 %cusan_isLocalShifted96, 1, !dbg !271
  %cusan_dynOff98 = mul i64 %cusan_isLocal97, 7, !dbg !271
  %cusan_dynOff99 = add i64 %cusan_dynOff98, 41, !dbg !271
  %cusan_tagPart100 = lshr i64 %cusan_origPtrInt94, %cusan_dynOff99, !dbg !271
  %cusan_tag101 = and i64 %cusan_tagPart100, 63, !dbg !271
  %cusan_shiftBaseSize102 = add i64 %cusan_tag101, 3, !dbg !271
  %cusan_leastBits103 = xor i64 %cusan_origPtrInt94, %cusan_gepPtrInt95, !dbg !271
  %cusan_isInvalid104 = lshr i64 %cusan_leastBits103, %cusan_shiftBaseSize102, !dbg !271
  %cusan_isInvalidCmp105 = icmp ugt i64 %cusan_isInvalid104, 0, !dbg !271
  %cusan_isInvalidZExt106 = zext i1 %cusan_isInvalidCmp105 to i64, !dbg !271
  %cusan_isInvalidShifted107 = shl i64 %cusan_isInvalidZExt106, 63, !dbg !271
  %cusan_newGEPInt108 = or i64 %cusan_gepPtrInt95, %cusan_isInvalidShifted107, !dbg !271
  %cusan_newGEP109 = inttoptr i64 %cusan_newGEPInt108 to ptr, !dbg !271
  %cusan_ptrInt272 = ptrtoint ptr %cusan_newGEP109 to i64, !dbg !271
  %cusan_isInvalidPtr273 = icmp uge i64 %cusan_ptrInt272, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt274 = and i64 %cusan_ptrInt272, -1152780767118491649, !dbg !271
  %cusan_rawPtr275 = inttoptr i64 %cusan_rawPtrInt274 to ptr, !dbg !271
  %51 = load double, ptr %cusan_rawPtr275, align 8, !dbg !271, !tbaa !50
  %52 = fadd contract double %49, %51, !dbg !272
  %53 = or disjoint i32 %38, 4, !dbg !273
  %54 = zext nneg i32 %53 to i64, !dbg !271
  %55 = getelementptr inbounds nuw double, ptr %0, i64 %54, !dbg !271
  %cusan_origPtrInt110 = ptrtoint ptr %0 to i64, !dbg !271
  %cusan_gepPtrInt111 = ptrtoint ptr %55 to i64, !dbg !271
  %cusan_isLocalShifted112 = lshr i64 %cusan_origPtrInt110, 47, !dbg !271
  %cusan_isLocal113 = and i64 %cusan_isLocalShifted112, 1, !dbg !271
  %cusan_dynOff114 = mul i64 %cusan_isLocal113, 7, !dbg !271
  %cusan_dynOff115 = add i64 %cusan_dynOff114, 41, !dbg !271
  %cusan_tagPart116 = lshr i64 %cusan_origPtrInt110, %cusan_dynOff115, !dbg !271
  %cusan_tag117 = and i64 %cusan_tagPart116, 63, !dbg !271
  %cusan_shiftBaseSize118 = add i64 %cusan_tag117, 3, !dbg !271
  %cusan_leastBits119 = xor i64 %cusan_origPtrInt110, %cusan_gepPtrInt111, !dbg !271
  %cusan_isInvalid120 = lshr i64 %cusan_leastBits119, %cusan_shiftBaseSize118, !dbg !271
  %cusan_isInvalidCmp121 = icmp ugt i64 %cusan_isInvalid120, 0, !dbg !271
  %cusan_isInvalidZExt122 = zext i1 %cusan_isInvalidCmp121 to i64, !dbg !271
  %cusan_isInvalidShifted123 = shl i64 %cusan_isInvalidZExt122, 63, !dbg !271
  %cusan_newGEPInt124 = or i64 %cusan_gepPtrInt111, %cusan_isInvalidShifted123, !dbg !271
  %cusan_newGEP125 = inttoptr i64 %cusan_newGEPInt124 to ptr, !dbg !271
  %cusan_ptrInt276 = ptrtoint ptr %cusan_newGEP125 to i64, !dbg !271
  %cusan_isInvalidPtr277 = icmp uge i64 %cusan_ptrInt276, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt278 = and i64 %cusan_ptrInt276, -1152780767118491649, !dbg !271
  %cusan_rawPtr279 = inttoptr i64 %cusan_rawPtrInt278 to ptr, !dbg !271
  %56 = load double, ptr %cusan_rawPtr279, align 8, !dbg !271, !tbaa !50
  %57 = fadd contract double %52, %56, !dbg !272
  %58 = getelementptr inbounds nuw double, ptr %cusan_newGEP, i64 %54, !dbg !271
  %cusan_origPtrInt126 = ptrtoint ptr %cusan_newGEP to i64, !dbg !271
  %cusan_gepPtrInt127 = ptrtoint ptr %58 to i64, !dbg !271
  %cusan_isLocalShifted128 = lshr i64 %cusan_origPtrInt126, 47, !dbg !271
  %cusan_isLocal129 = and i64 %cusan_isLocalShifted128, 1, !dbg !271
  %cusan_dynOff130 = mul i64 %cusan_isLocal129, 7, !dbg !271
  %cusan_dynOff131 = add i64 %cusan_dynOff130, 41, !dbg !271
  %cusan_tagPart132 = lshr i64 %cusan_origPtrInt126, %cusan_dynOff131, !dbg !271
  %cusan_tag133 = and i64 %cusan_tagPart132, 63, !dbg !271
  %cusan_shiftBaseSize134 = add i64 %cusan_tag133, 3, !dbg !271
  %cusan_leastBits135 = xor i64 %cusan_origPtrInt126, %cusan_gepPtrInt127, !dbg !271
  %cusan_isInvalid136 = lshr i64 %cusan_leastBits135, %cusan_shiftBaseSize134, !dbg !271
  %cusan_isInvalidCmp137 = icmp ugt i64 %cusan_isInvalid136, 0, !dbg !271
  %cusan_isInvalidZExt138 = zext i1 %cusan_isInvalidCmp137 to i64, !dbg !271
  %cusan_isInvalidShifted139 = shl i64 %cusan_isInvalidZExt138, 63, !dbg !271
  %cusan_newGEPInt140 = or i64 %cusan_gepPtrInt127, %cusan_isInvalidShifted139, !dbg !271
  %cusan_newGEP141 = inttoptr i64 %cusan_newGEPInt140 to ptr, !dbg !271
  %cusan_ptrInt280 = ptrtoint ptr %cusan_newGEP141 to i64, !dbg !271
  %cusan_isInvalidPtr281 = icmp uge i64 %cusan_ptrInt280, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt282 = and i64 %cusan_ptrInt280, -1152780767118491649, !dbg !271
  %cusan_rawPtr283 = inttoptr i64 %cusan_rawPtrInt282 to ptr, !dbg !271
  %59 = load double, ptr %cusan_rawPtr283, align 8, !dbg !271, !tbaa !50
  %60 = fadd contract double %57, %59, !dbg !272
  %61 = getelementptr inbounds nuw double, ptr %cusan_newGEP29, i64 %54, !dbg !271
  %cusan_origPtrInt142 = ptrtoint ptr %cusan_newGEP29 to i64, !dbg !271
  %cusan_gepPtrInt143 = ptrtoint ptr %61 to i64, !dbg !271
  %cusan_isLocalShifted144 = lshr i64 %cusan_origPtrInt142, 47, !dbg !271
  %cusan_isLocal145 = and i64 %cusan_isLocalShifted144, 1, !dbg !271
  %cusan_dynOff146 = mul i64 %cusan_isLocal145, 7, !dbg !271
  %cusan_dynOff147 = add i64 %cusan_dynOff146, 41, !dbg !271
  %cusan_tagPart148 = lshr i64 %cusan_origPtrInt142, %cusan_dynOff147, !dbg !271
  %cusan_tag149 = and i64 %cusan_tagPart148, 63, !dbg !271
  %cusan_shiftBaseSize150 = add i64 %cusan_tag149, 3, !dbg !271
  %cusan_leastBits151 = xor i64 %cusan_origPtrInt142, %cusan_gepPtrInt143, !dbg !271
  %cusan_isInvalid152 = lshr i64 %cusan_leastBits151, %cusan_shiftBaseSize150, !dbg !271
  %cusan_isInvalidCmp153 = icmp ugt i64 %cusan_isInvalid152, 0, !dbg !271
  %cusan_isInvalidZExt154 = zext i1 %cusan_isInvalidCmp153 to i64, !dbg !271
  %cusan_isInvalidShifted155 = shl i64 %cusan_isInvalidZExt154, 63, !dbg !271
  %cusan_newGEPInt156 = or i64 %cusan_gepPtrInt143, %cusan_isInvalidShifted155, !dbg !271
  %cusan_newGEP157 = inttoptr i64 %cusan_newGEPInt156 to ptr, !dbg !271
  %cusan_ptrInt284 = ptrtoint ptr %cusan_newGEP157 to i64, !dbg !271
  %cusan_isInvalidPtr285 = icmp uge i64 %cusan_ptrInt284, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt286 = and i64 %cusan_ptrInt284, -1152780767118491649, !dbg !271
  %cusan_rawPtr287 = inttoptr i64 %cusan_rawPtrInt286 to ptr, !dbg !271
  %62 = load double, ptr %cusan_rawPtr287, align 8, !dbg !271, !tbaa !50
  %63 = fadd contract double %60, %62, !dbg !272
  %64 = getelementptr inbounds nuw double, ptr %cusan_newGEP45, i64 %54, !dbg !271
  %cusan_origPtrInt158 = ptrtoint ptr %cusan_newGEP45 to i64, !dbg !271
  %cusan_gepPtrInt159 = ptrtoint ptr %64 to i64, !dbg !271
  %cusan_isLocalShifted160 = lshr i64 %cusan_origPtrInt158, 47, !dbg !271
  %cusan_isLocal161 = and i64 %cusan_isLocalShifted160, 1, !dbg !271
  %cusan_dynOff162 = mul i64 %cusan_isLocal161, 7, !dbg !271
  %cusan_dynOff163 = add i64 %cusan_dynOff162, 41, !dbg !271
  %cusan_tagPart164 = lshr i64 %cusan_origPtrInt158, %cusan_dynOff163, !dbg !271
  %cusan_tag165 = and i64 %cusan_tagPart164, 63, !dbg !271
  %cusan_shiftBaseSize166 = add i64 %cusan_tag165, 3, !dbg !271
  %cusan_leastBits167 = xor i64 %cusan_origPtrInt158, %cusan_gepPtrInt159, !dbg !271
  %cusan_isInvalid168 = lshr i64 %cusan_leastBits167, %cusan_shiftBaseSize166, !dbg !271
  %cusan_isInvalidCmp169 = icmp ugt i64 %cusan_isInvalid168, 0, !dbg !271
  %cusan_isInvalidZExt170 = zext i1 %cusan_isInvalidCmp169 to i64, !dbg !271
  %cusan_isInvalidShifted171 = shl i64 %cusan_isInvalidZExt170, 63, !dbg !271
  %cusan_newGEPInt172 = or i64 %cusan_gepPtrInt159, %cusan_isInvalidShifted171, !dbg !271
  %cusan_newGEP173 = inttoptr i64 %cusan_newGEPInt172 to ptr, !dbg !271
  %cusan_ptrInt288 = ptrtoint ptr %cusan_newGEP173 to i64, !dbg !271
  %cusan_isInvalidPtr289 = icmp uge i64 %cusan_ptrInt288, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt290 = and i64 %cusan_ptrInt288, -1152780767118491649, !dbg !271
  %cusan_rawPtr291 = inttoptr i64 %cusan_rawPtrInt290 to ptr, !dbg !271
  %cusan_isLocalShifted292 = lshr i64 %cusan_ptrInt288, 47, !dbg !271
  %cusan_isLocal293 = and i64 %cusan_isLocalShifted292, 1, !dbg !271
  %cusan_dynOff294 = mul i64 %cusan_isLocal293, 7, !dbg !271
  %cusan_dynOff295 = add i64 %cusan_dynOff294, 41, !dbg !271
  %cusan_ptrEpoch296 = lshr i64 %cusan_ptrInt288, 54, !dbg !271
  %cusan_ptrEpochCast297 = trunc i64 %cusan_ptrEpoch296 to i8, !dbg !271
  %cusan_isEpochInvalid298 = icmp ugt i8 %cusan_ptrEpochCast297, %cusan_epochRem, !dbg !271
  %cusan_isLocali1299 = trunc i64 %cusan_isLocal293 to i1, !dbg !271
  %cusan_isEpochInvalidOrPtr300 = and i1 %cusan_isEpochInvalid298, %cusan_isLocali1299, !dbg !271
  %cusan_tagPart301 = lshr i64 %cusan_ptrInt288, %cusan_dynOff295, !dbg !271
  %cusan_tag302 = and i64 %cusan_tagPart301, 63, !dbg !271
  %cusan_alignMask303 = shl i64 8, %cusan_tag302, !dbg !271
  %cusan_alignMask304 = sub i64 %cusan_alignMask303, 1, !dbg !271
  %cusan_alignMask305 = xor i64 %cusan_alignMask304, -1, !dbg !271
  %cusan_alignedPtrInt306 = and i64 %cusan_rawPtrInt290, %cusan_alignMask305, !dbg !271
  %cusan_alignedPtr307 = inttoptr i64 %cusan_alignedPtrInt306 to ptr, !dbg !271
  %cusan_exactSize308 = load i64, ptr %cusan_alignedPtr307, align 8, !dbg !271
  %cusan_bound309 = add i64 %cusan_rawPtrInt290, 8, !dbg !271
  %cusan_sizeBound310 = add i64 %cusan_alignedPtrInt306, %cusan_exactSize308, !dbg !271
  %cusan_isInvalid311 = icmp ugt i64 %cusan_bound309, %cusan_sizeBound310, !dbg !271
  %cusan_accessOff312 = sub i64 %cusan_rawPtrInt290, %cusan_alignedPtrInt306, !dbg !271
  %cusan_isInvalidLeft313 = icmp slt i64 %cusan_accessOff312, 8, !dbg !271
  %cusan_isInvalid314 = or i1 %cusan_isInvalid311, %cusan_isInvalidLeft313, !dbg !271
  %cusan_isInvalidFinal315 = or i1 %cusan_isInvalid314, %cusan_isInvalidPtr289, !dbg !271
  %cusan_isInvalidOrEpoch316 = or i1 %cusan_isInvalidFinal315, %cusan_isEpochInvalidOrPtr300, !dbg !271
  br i1 %cusan_isInvalidOrEpoch316, label %cusan_warn317, label %mem.cont318, !dbg !271, !prof !18

mem.cont318:                                      ; preds = %cusan_warn317, %mem.cont
  %65 = load double, ptr %cusan_rawPtr291, align 8, !dbg !271, !tbaa !50, !cusan_instrumented !13
  %66 = fadd contract double %63, %65, !dbg !272
  %67 = add nuw nsw i32 %38, 8, !dbg !273
  %niter.next.1 = add i32 %niter, 2, !dbg !270
  %niter.ncmp.1 = icmp eq i32 %niter.next.1, %unroll_iter, !dbg !270
  br i1 %niter.ncmp.1, label %.loopexit1.loopexit.unr-lcssa.loopexit, label %37, !dbg !270, !llvm.loop !274

.loopexit1.loopexit.unr-lcssa.loopexit:           ; preds = %mem.cont318
  %.lcssa12 = phi double [ %66, %mem.cont318 ], !dbg !272
  %.lcssa = phi i32 [ %67, %mem.cont318 ], !dbg !273
  %68 = zext nneg i32 %.lcssa to i64, !dbg !271
  br label %.loopexit1.loopexit.unr-lcssa, !dbg !270

.loopexit1.loopexit.unr-lcssa:                    ; preds = %.loopexit1.loopexit.unr-lcssa.loopexit, %29
  %.lcssa7.ph = phi double [ poison, %29 ], [ %.lcssa12, %.loopexit1.loopexit.unr-lcssa.loopexit ]
  %.unr = phi i64 [ 0, %29 ], [ %68, %.loopexit1.loopexit.unr-lcssa.loopexit ]
  %.unr8 = phi double [ 0.000000e+00, %29 ], [ %.lcssa12, %.loopexit1.loopexit.unr-lcssa.loopexit ]
  %69 = and i32 %33, 4, !dbg !270
  %lcmp.mod.not.not = icmp eq i32 %69, 0, !dbg !270
  br i1 %lcmp.mod.not.not, label %.loopexit1.loopexit.epilog-lcssa, label %.loopexit1.loopexit, !dbg !270

.loopexit1.loopexit.epilog-lcssa:                 ; preds = %.loopexit1.loopexit.unr-lcssa
  %70 = getelementptr inbounds nuw double, ptr %0, i64 %.unr, !dbg !271
  %cusan_origPtrInt174 = ptrtoint ptr %0 to i64, !dbg !271
  %cusan_gepPtrInt175 = ptrtoint ptr %70 to i64, !dbg !271
  %cusan_isLocalShifted176 = lshr i64 %cusan_origPtrInt174, 47, !dbg !271
  %cusan_isLocal177 = and i64 %cusan_isLocalShifted176, 1, !dbg !271
  %cusan_dynOff178 = mul i64 %cusan_isLocal177, 7, !dbg !271
  %cusan_dynOff179 = add i64 %cusan_dynOff178, 41, !dbg !271
  %cusan_tagPart180 = lshr i64 %cusan_origPtrInt174, %cusan_dynOff179, !dbg !271
  %cusan_tag181 = and i64 %cusan_tagPart180, 63, !dbg !271
  %cusan_shiftBaseSize182 = add i64 %cusan_tag181, 3, !dbg !271
  %cusan_leastBits183 = xor i64 %cusan_origPtrInt174, %cusan_gepPtrInt175, !dbg !271
  %cusan_isInvalid184 = lshr i64 %cusan_leastBits183, %cusan_shiftBaseSize182, !dbg !271
  %cusan_isInvalidCmp185 = icmp ugt i64 %cusan_isInvalid184, 0, !dbg !271
  %cusan_isInvalidZExt186 = zext i1 %cusan_isInvalidCmp185 to i64, !dbg !271
  %cusan_isInvalidShifted187 = shl i64 %cusan_isInvalidZExt186, 63, !dbg !271
  %cusan_newGEPInt188 = or i64 %cusan_gepPtrInt175, %cusan_isInvalidShifted187, !dbg !271
  %cusan_newGEP189 = inttoptr i64 %cusan_newGEPInt188 to ptr, !dbg !271
  %cusan_ptrInt319 = ptrtoint ptr %cusan_newGEP189 to i64, !dbg !271
  %cusan_isInvalidPtr320 = icmp uge i64 %cusan_ptrInt319, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt321 = and i64 %cusan_ptrInt319, -1152780767118491649, !dbg !271
  %cusan_rawPtr322 = inttoptr i64 %cusan_rawPtrInt321 to ptr, !dbg !271
  %cusan_isLocalShifted323 = lshr i64 %cusan_ptrInt319, 47, !dbg !271
  %cusan_isLocal324 = and i64 %cusan_isLocalShifted323, 1, !dbg !271
  %cusan_dynOff325 = mul i64 %cusan_isLocal324, 7, !dbg !271
  %cusan_dynOff326 = add i64 %cusan_dynOff325, 41, !dbg !271
  %cusan_ptrEpoch327 = lshr i64 %cusan_ptrInt319, 54, !dbg !271
  %cusan_ptrEpochCast328 = trunc i64 %cusan_ptrEpoch327 to i8, !dbg !271
  %cusan_isEpochInvalid329 = icmp ugt i8 %cusan_ptrEpochCast328, %cusan_epochRem, !dbg !271
  %cusan_isLocali1330 = trunc i64 %cusan_isLocal324 to i1, !dbg !271
  %cusan_isEpochInvalidOrPtr331 = and i1 %cusan_isEpochInvalid329, %cusan_isLocali1330, !dbg !271
  %cusan_tagPart332 = lshr i64 %cusan_ptrInt319, %cusan_dynOff326, !dbg !271
  %cusan_tag333 = and i64 %cusan_tagPart332, 63, !dbg !271
  %cusan_alignMask334 = shl i64 8, %cusan_tag333, !dbg !271
  %cusan_alignMask335 = sub i64 %cusan_alignMask334, 1, !dbg !271
  %cusan_alignMask336 = xor i64 %cusan_alignMask335, -1, !dbg !271
  %cusan_alignedPtrInt337 = and i64 %cusan_rawPtrInt321, %cusan_alignMask336, !dbg !271
  %cusan_alignedPtr338 = inttoptr i64 %cusan_alignedPtrInt337 to ptr, !dbg !271
  %cusan_exactSize339 = load i64, ptr %cusan_alignedPtr338, align 8, !dbg !271
  %cusan_bound340 = add i64 %cusan_rawPtrInt321, 8, !dbg !271
  %cusan_sizeBound341 = add i64 %cusan_alignedPtrInt337, %cusan_exactSize339, !dbg !271
  %cusan_isInvalid342 = icmp ugt i64 %cusan_bound340, %cusan_sizeBound341, !dbg !271
  %cusan_accessOff343 = sub i64 %cusan_rawPtrInt321, %cusan_alignedPtrInt337, !dbg !271
  %cusan_isInvalidLeft344 = icmp slt i64 %cusan_accessOff343, 8, !dbg !271
  %cusan_isInvalid345 = or i1 %cusan_isInvalid342, %cusan_isInvalidLeft344, !dbg !271
  %cusan_isInvalidFinal346 = or i1 %cusan_isInvalid345, %cusan_isInvalidPtr320, !dbg !271
  %cusan_isInvalidOrEpoch347 = or i1 %cusan_isInvalidFinal346, %cusan_isEpochInvalidOrPtr331, !dbg !271
  br i1 %cusan_isInvalidOrEpoch347, label %cusan_warn348, label %mem.cont349, !dbg !271, !prof !18

mem.cont349:                                      ; preds = %cusan_warn348, %.loopexit1.loopexit.epilog-lcssa
  %71 = load double, ptr %cusan_rawPtr322, align 8, !dbg !271, !tbaa !50, !cusan_instrumented !13
  %72 = fadd contract double %.unr8, %71, !dbg !272
  %73 = getelementptr inbounds nuw double, ptr %30, i64 %.unr, !dbg !271
  %cusan_origPtrInt190 = ptrtoint ptr %30 to i64, !dbg !271
  %cusan_gepPtrInt191 = ptrtoint ptr %73 to i64, !dbg !271
  %cusan_isLocalShifted192 = lshr i64 %cusan_origPtrInt190, 47, !dbg !271
  %cusan_isLocal193 = and i64 %cusan_isLocalShifted192, 1, !dbg !271
  %cusan_dynOff194 = mul i64 %cusan_isLocal193, 7, !dbg !271
  %cusan_dynOff195 = add i64 %cusan_dynOff194, 41, !dbg !271
  %cusan_tagPart196 = lshr i64 %cusan_origPtrInt190, %cusan_dynOff195, !dbg !271
  %cusan_tag197 = and i64 %cusan_tagPart196, 63, !dbg !271
  %cusan_shiftBaseSize198 = add i64 %cusan_tag197, 3, !dbg !271
  %cusan_leastBits199 = xor i64 %cusan_origPtrInt190, %cusan_gepPtrInt191, !dbg !271
  %cusan_isInvalid200 = lshr i64 %cusan_leastBits199, %cusan_shiftBaseSize198, !dbg !271
  %cusan_isInvalidCmp201 = icmp ugt i64 %cusan_isInvalid200, 0, !dbg !271
  %cusan_isInvalidZExt202 = zext i1 %cusan_isInvalidCmp201 to i64, !dbg !271
  %cusan_isInvalidShifted203 = shl i64 %cusan_isInvalidZExt202, 63, !dbg !271
  %cusan_newGEPInt204 = or i64 %cusan_gepPtrInt191, %cusan_isInvalidShifted203, !dbg !271
  %cusan_newGEP205 = inttoptr i64 %cusan_newGEPInt204 to ptr, !dbg !271
  %cusan_ptrInt350 = ptrtoint ptr %cusan_newGEP205 to i64, !dbg !271
  %cusan_isInvalidPtr351 = icmp uge i64 %cusan_ptrInt350, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt352 = and i64 %cusan_ptrInt350, -1152780767118491649, !dbg !271
  %cusan_rawPtr353 = inttoptr i64 %cusan_rawPtrInt352 to ptr, !dbg !271
  %74 = load double, ptr %cusan_rawPtr353, align 8, !dbg !271, !tbaa !50
  %75 = fadd contract double %72, %74, !dbg !272
  %76 = getelementptr inbounds nuw double, ptr %31, i64 %.unr, !dbg !271
  %cusan_origPtrInt206 = ptrtoint ptr %31 to i64, !dbg !271
  %cusan_gepPtrInt207 = ptrtoint ptr %76 to i64, !dbg !271
  %cusan_isLocalShifted208 = lshr i64 %cusan_origPtrInt206, 47, !dbg !271
  %cusan_isLocal209 = and i64 %cusan_isLocalShifted208, 1, !dbg !271
  %cusan_dynOff210 = mul i64 %cusan_isLocal209, 7, !dbg !271
  %cusan_dynOff211 = add i64 %cusan_dynOff210, 41, !dbg !271
  %cusan_tagPart212 = lshr i64 %cusan_origPtrInt206, %cusan_dynOff211, !dbg !271
  %cusan_tag213 = and i64 %cusan_tagPart212, 63, !dbg !271
  %cusan_shiftBaseSize214 = add i64 %cusan_tag213, 3, !dbg !271
  %cusan_leastBits215 = xor i64 %cusan_origPtrInt206, %cusan_gepPtrInt207, !dbg !271
  %cusan_isInvalid216 = lshr i64 %cusan_leastBits215, %cusan_shiftBaseSize214, !dbg !271
  %cusan_isInvalidCmp217 = icmp ugt i64 %cusan_isInvalid216, 0, !dbg !271
  %cusan_isInvalidZExt218 = zext i1 %cusan_isInvalidCmp217 to i64, !dbg !271
  %cusan_isInvalidShifted219 = shl i64 %cusan_isInvalidZExt218, 63, !dbg !271
  %cusan_newGEPInt220 = or i64 %cusan_gepPtrInt207, %cusan_isInvalidShifted219, !dbg !271
  %cusan_newGEP221 = inttoptr i64 %cusan_newGEPInt220 to ptr, !dbg !271
  %cusan_ptrInt354 = ptrtoint ptr %cusan_newGEP221 to i64, !dbg !271
  %cusan_isInvalidPtr355 = icmp uge i64 %cusan_ptrInt354, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt356 = and i64 %cusan_ptrInt354, -1152780767118491649, !dbg !271
  %cusan_rawPtr357 = inttoptr i64 %cusan_rawPtrInt356 to ptr, !dbg !271
  %77 = load double, ptr %cusan_rawPtr357, align 8, !dbg !271, !tbaa !50
  %78 = fadd contract double %75, %77, !dbg !272
  %79 = getelementptr inbounds nuw double, ptr %32, i64 %.unr, !dbg !271
  %cusan_origPtrInt222 = ptrtoint ptr %32 to i64, !dbg !271
  %cusan_gepPtrInt223 = ptrtoint ptr %79 to i64, !dbg !271
  %cusan_isLocalShifted224 = lshr i64 %cusan_origPtrInt222, 47, !dbg !271
  %cusan_isLocal225 = and i64 %cusan_isLocalShifted224, 1, !dbg !271
  %cusan_dynOff226 = mul i64 %cusan_isLocal225, 7, !dbg !271
  %cusan_dynOff227 = add i64 %cusan_dynOff226, 41, !dbg !271
  %cusan_tagPart228 = lshr i64 %cusan_origPtrInt222, %cusan_dynOff227, !dbg !271
  %cusan_tag229 = and i64 %cusan_tagPart228, 63, !dbg !271
  %cusan_shiftBaseSize230 = add i64 %cusan_tag229, 3, !dbg !271
  %cusan_leastBits231 = xor i64 %cusan_origPtrInt222, %cusan_gepPtrInt223, !dbg !271
  %cusan_isInvalid232 = lshr i64 %cusan_leastBits231, %cusan_shiftBaseSize230, !dbg !271
  %cusan_isInvalidCmp233 = icmp ugt i64 %cusan_isInvalid232, 0, !dbg !271
  %cusan_isInvalidZExt234 = zext i1 %cusan_isInvalidCmp233 to i64, !dbg !271
  %cusan_isInvalidShifted235 = shl i64 %cusan_isInvalidZExt234, 63, !dbg !271
  %cusan_newGEPInt236 = or i64 %cusan_gepPtrInt223, %cusan_isInvalidShifted235, !dbg !271
  %cusan_newGEP237 = inttoptr i64 %cusan_newGEPInt236 to ptr, !dbg !271
  %cusan_ptrInt358 = ptrtoint ptr %cusan_newGEP237 to i64, !dbg !271
  %cusan_isInvalidPtr359 = icmp uge i64 %cusan_ptrInt358, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt360 = and i64 %cusan_ptrInt358, -1152780767118491649, !dbg !271
  %cusan_rawPtr361 = inttoptr i64 %cusan_rawPtrInt360 to ptr, !dbg !271
  %cusan_isLocalShifted362 = lshr i64 %cusan_ptrInt358, 47, !dbg !271
  %cusan_isLocal363 = and i64 %cusan_isLocalShifted362, 1, !dbg !271
  %cusan_dynOff364 = mul i64 %cusan_isLocal363, 7, !dbg !271
  %cusan_dynOff365 = add i64 %cusan_dynOff364, 41, !dbg !271
  %cusan_ptrEpoch366 = lshr i64 %cusan_ptrInt358, 54, !dbg !271
  %cusan_ptrEpochCast367 = trunc i64 %cusan_ptrEpoch366 to i8, !dbg !271
  %cusan_isEpochInvalid368 = icmp ugt i8 %cusan_ptrEpochCast367, %cusan_epochRem, !dbg !271
  %cusan_isLocali1369 = trunc i64 %cusan_isLocal363 to i1, !dbg !271
  %cusan_isEpochInvalidOrPtr370 = and i1 %cusan_isEpochInvalid368, %cusan_isLocali1369, !dbg !271
  %cusan_tagPart371 = lshr i64 %cusan_ptrInt358, %cusan_dynOff365, !dbg !271
  %cusan_tag372 = and i64 %cusan_tagPart371, 63, !dbg !271
  %cusan_alignMask373 = shl i64 8, %cusan_tag372, !dbg !271
  %cusan_alignMask374 = sub i64 %cusan_alignMask373, 1, !dbg !271
  %cusan_alignMask375 = xor i64 %cusan_alignMask374, -1, !dbg !271
  %cusan_alignedPtrInt376 = and i64 %cusan_rawPtrInt360, %cusan_alignMask375, !dbg !271
  %cusan_alignedPtr377 = inttoptr i64 %cusan_alignedPtrInt376 to ptr, !dbg !271
  %cusan_exactSize378 = load i64, ptr %cusan_alignedPtr377, align 8, !dbg !271
  %cusan_bound379 = add i64 %cusan_rawPtrInt360, 8, !dbg !271
  %cusan_sizeBound380 = add i64 %cusan_alignedPtrInt376, %cusan_exactSize378, !dbg !271
  %cusan_isInvalid381 = icmp ugt i64 %cusan_bound379, %cusan_sizeBound380, !dbg !271
  %cusan_accessOff382 = sub i64 %cusan_rawPtrInt360, %cusan_alignedPtrInt376, !dbg !271
  %cusan_isInvalidLeft383 = icmp slt i64 %cusan_accessOff382, 8, !dbg !271
  %cusan_isInvalid384 = or i1 %cusan_isInvalid381, %cusan_isInvalidLeft383, !dbg !271
  %cusan_isInvalidFinal385 = or i1 %cusan_isInvalid384, %cusan_isInvalidPtr359, !dbg !271
  %cusan_isInvalidOrEpoch386 = or i1 %cusan_isInvalidFinal385, %cusan_isEpochInvalidOrPtr370, !dbg !271
  br i1 %cusan_isInvalidOrEpoch386, label %cusan_warn387, label %mem.cont388, !dbg !271, !prof !18

mem.cont388:                                      ; preds = %cusan_warn387, %mem.cont349
  %80 = load double, ptr %cusan_rawPtr361, align 8, !dbg !271, !tbaa !50, !cusan_instrumented !13
  %81 = fadd contract double %78, %80, !dbg !272
  br label %.loopexit1.loopexit, !dbg !270

.loopexit1.loopexit:                              ; preds = %.loopexit1.loopexit.unr-lcssa, %mem.cont388
  %.lcssa7 = phi double [ %.lcssa7.ph, %.loopexit1.loopexit.unr-lcssa ], [ %81, %mem.cont388 ], !dbg !272
  %82 = and i32 %24, 2147483644, !dbg !270
  br label %.loopexit1, !dbg !270

.loopexit1:                                       ; preds = %.loopexit1.loopexit, %26
  %83 = phi double [ poison, %26 ], [ %.lcssa7, %.loopexit1.loopexit ]
  %84 = phi i32 [ 0, %26 ], [ %82, %.loopexit1.loopexit ]
  %85 = phi double [ 0.000000e+00, %26 ], [ %.lcssa7, %.loopexit1.loopexit ]
  %86 = icmp eq i32 %27, 0, !dbg !270
  br i1 %86, label %.loopexit, label %.preheader.preheader, !dbg !270

.preheader.preheader:                             ; preds = %.loopexit1
  br label %.preheader, !dbg !270

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont419
  %87 = phi i32 [ %94, %mem.cont419 ], [ %84, %.preheader.preheader ]
  %88 = phi double [ %93, %mem.cont419 ], [ %85, %.preheader.preheader ]
  %89 = phi i32 [ %95, %mem.cont419 ], [ 0, %.preheader.preheader ]
  %90 = zext nneg i32 %87 to i64, !dbg !271
  %91 = getelementptr inbounds nuw double, ptr %0, i64 %90, !dbg !271
  %cusan_origPtrInt238 = ptrtoint ptr %0 to i64, !dbg !271
  %cusan_gepPtrInt239 = ptrtoint ptr %91 to i64, !dbg !271
  %cusan_isLocalShifted240 = lshr i64 %cusan_origPtrInt238, 47, !dbg !271
  %cusan_isLocal241 = and i64 %cusan_isLocalShifted240, 1, !dbg !271
  %cusan_dynOff242 = mul i64 %cusan_isLocal241, 7, !dbg !271
  %cusan_dynOff243 = add i64 %cusan_dynOff242, 41, !dbg !271
  %cusan_tagPart244 = lshr i64 %cusan_origPtrInt238, %cusan_dynOff243, !dbg !271
  %cusan_tag245 = and i64 %cusan_tagPart244, 63, !dbg !271
  %cusan_shiftBaseSize246 = add i64 %cusan_tag245, 3, !dbg !271
  %cusan_leastBits247 = xor i64 %cusan_origPtrInt238, %cusan_gepPtrInt239, !dbg !271
  %cusan_isInvalid248 = lshr i64 %cusan_leastBits247, %cusan_shiftBaseSize246, !dbg !271
  %cusan_isInvalidCmp249 = icmp ugt i64 %cusan_isInvalid248, 0, !dbg !271
  %cusan_isInvalidZExt250 = zext i1 %cusan_isInvalidCmp249 to i64, !dbg !271
  %cusan_isInvalidShifted251 = shl i64 %cusan_isInvalidZExt250, 63, !dbg !271
  %cusan_newGEPInt252 = or i64 %cusan_gepPtrInt239, %cusan_isInvalidShifted251, !dbg !271
  %cusan_newGEP253 = inttoptr i64 %cusan_newGEPInt252 to ptr, !dbg !271
  %cusan_ptrInt389 = ptrtoint ptr %cusan_newGEP253 to i64, !dbg !271
  %cusan_isInvalidPtr390 = icmp uge i64 %cusan_ptrInt389, -9223372036854775808, !dbg !271
  %cusan_rawPtrInt391 = and i64 %cusan_ptrInt389, -1152780767118491649, !dbg !271
  %cusan_rawPtr392 = inttoptr i64 %cusan_rawPtrInt391 to ptr, !dbg !271
  %cusan_isLocalShifted393 = lshr i64 %cusan_ptrInt389, 47, !dbg !271
  %cusan_isLocal394 = and i64 %cusan_isLocalShifted393, 1, !dbg !271
  %cusan_dynOff395 = mul i64 %cusan_isLocal394, 7, !dbg !271
  %cusan_dynOff396 = add i64 %cusan_dynOff395, 41, !dbg !271
  %cusan_ptrEpoch397 = lshr i64 %cusan_ptrInt389, 54, !dbg !271
  %cusan_ptrEpochCast398 = trunc i64 %cusan_ptrEpoch397 to i8, !dbg !271
  %cusan_isEpochInvalid399 = icmp ugt i8 %cusan_ptrEpochCast398, %cusan_epochRem, !dbg !271
  %cusan_isLocali1400 = trunc i64 %cusan_isLocal394 to i1, !dbg !271
  %cusan_isEpochInvalidOrPtr401 = and i1 %cusan_isEpochInvalid399, %cusan_isLocali1400, !dbg !271
  %cusan_tagPart402 = lshr i64 %cusan_ptrInt389, %cusan_dynOff396, !dbg !271
  %cusan_tag403 = and i64 %cusan_tagPart402, 63, !dbg !271
  %cusan_alignMask404 = shl i64 8, %cusan_tag403, !dbg !271
  %cusan_alignMask405 = sub i64 %cusan_alignMask404, 1, !dbg !271
  %cusan_alignMask406 = xor i64 %cusan_alignMask405, -1, !dbg !271
  %cusan_alignedPtrInt407 = and i64 %cusan_rawPtrInt391, %cusan_alignMask406, !dbg !271
  %cusan_alignedPtr408 = inttoptr i64 %cusan_alignedPtrInt407 to ptr, !dbg !271
  %cusan_exactSize409 = load i64, ptr %cusan_alignedPtr408, align 8, !dbg !271
  %cusan_bound410 = add i64 %cusan_rawPtrInt391, 8, !dbg !271
  %cusan_sizeBound411 = add i64 %cusan_alignedPtrInt407, %cusan_exactSize409, !dbg !271
  %cusan_isInvalid412 = icmp ugt i64 %cusan_bound410, %cusan_sizeBound411, !dbg !271
  %cusan_accessOff413 = sub i64 %cusan_rawPtrInt391, %cusan_alignedPtrInt407, !dbg !271
  %cusan_isInvalidLeft414 = icmp slt i64 %cusan_accessOff413, 8, !dbg !271
  %cusan_isInvalid415 = or i1 %cusan_isInvalid412, %cusan_isInvalidLeft414, !dbg !271
  %cusan_isInvalidFinal416 = or i1 %cusan_isInvalid415, %cusan_isInvalidPtr390, !dbg !271
  %cusan_isInvalidOrEpoch417 = or i1 %cusan_isInvalidFinal416, %cusan_isEpochInvalidOrPtr401, !dbg !271
  br i1 %cusan_isInvalidOrEpoch417, label %cusan_warn418, label %mem.cont419, !dbg !271, !prof !18

mem.cont419:                                      ; preds = %cusan_warn418, %.preheader
  %92 = load double, ptr %cusan_rawPtr392, align 8, !dbg !271, !tbaa !50, !cusan_instrumented !13
  %93 = fadd contract double %88, %92, !dbg !272
  %94 = add nuw nsw i32 %87, 1, !dbg !273
  %95 = add nuw nsw i32 %89, 1, !dbg !270
  %96 = icmp eq i32 %95, %27, !dbg !270
  br i1 %96, label %.loopexit.loopexit, label %.preheader, !dbg !270, !llvm.loop !276

.loopexit.loopexit:                               ; preds = %mem.cont419
  br label %.loopexit, !dbg !277

.loopexit:                                        ; preds = %.loopexit.loopexit, %.loopexit1, %20
  %97 = phi double [ 0.000000e+00, %20 ], [ %83, %.loopexit1 ], [ %93, %.loopexit.loopexit ], !dbg !278
  %cusan_ptrInt420 = ptrtoint ptr %0 to i64, !dbg !277
  %cusan_isInvalidPtr421 = icmp uge i64 %cusan_ptrInt420, -9223372036854775808, !dbg !277
  %cusan_rawPtrInt422 = and i64 %cusan_ptrInt420, -1152780767118491649, !dbg !277
  %cusan_rawPtr423 = inttoptr i64 %cusan_rawPtrInt422 to ptr, !dbg !277
  store double %97, ptr %cusan_rawPtr423, align 8, !dbg !277, !tbaa !50
  br label %98, !dbg !279

98:                                               ; preds = %.loopexit, %2
  ret void, !dbg !280

cusan_warn:                                       ; preds = %37
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !271, !cusan_instrumented !13
  br label %mem.cont, !dbg !271

cusan_warn317:                                    ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !271, !cusan_instrumented !13
  br label %mem.cont318, !dbg !271

cusan_warn348:                                    ; preds = %.loopexit1.loopexit.epilog-lcssa
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !271, !cusan_instrumented !13
  br label %mem.cont349, !dbg !271

cusan_warn387:                                    ; preds = %mem.cont349
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !271, !cusan_instrumented !13
  br label %mem.cont388, !dbg !271

cusan_warn418:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !271, !cusan_instrumented !13
  br label %mem.cont419, !dbg !271
}

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_(ptr noundef captures(none) %0, ptr noundef captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readnone captures(none) %4, ptr noundef captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef writeonly captures(none) %7, ptr noundef readonly captures(none) %8, ptr noundef readnone captures(none) %9, ptr noundef captures(none) %10, i32 noundef %11, i32 noundef %12, i32 noundef %13, i32 noundef %14, i32 noundef %15, i32 noundef %16, ptr noundef captures(none) %17, ptr noundef writeonly captures(none) %18) local_unnamed_addr #10 !dbg !281 {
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
  %20 = mul i32 %cusan_tid_z, %ntidx_ntidy
  %21 = mul i32 %cusan_tid_y, %cusan_ntid_x
  %22 = add i32 %21, %20
  %23 = add i32 %cusan_tid_x, %22
  %24 = mul i32 %cusan_nblk_x, %cusan_nblk_y
  %25 = mul i32 %cusan_blk_z, %24
  %26 = mul i32 %cusan_blk_y, %cusan_nblk_x
  %27 = add i32 %26, %25
  %28 = add i32 %cusan_blk_x, %27
  %29 = mul i32 %28, %blockSize
  %30 = add i32 %23, %29
  %cusan_epochIdx = urem i32 %30, 524288
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1
  %cusan_epochInc = add i8 %cusan_epochLoad, 1
  %cusan_epochRem = urem i8 %cusan_epochInc, 64
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %31 = alloca [12 x i8], align 16
  store i64 12, ptr %31, align 8, !cusan_inserted !13
  %cusan_allocaTagInt = or i64 %cusan_epochShifted, 422212465065984
  %cusan_allocaPtrInt = ptrtoint ptr %31 to i64
  %cusan_allocaShiftedPtrInt = add i64 %cusan_allocaPtrInt, 8
  %cusan_allocaShiftedPtr = inttoptr i64 %cusan_allocaShiftedPtrInt to ptr
  %cusan_allocaTaggedShiftedInt = or i64 %cusan_allocaShiftedPtrInt, %cusan_allocaTagInt
  %cusan_allocaTaggedShiftedPtr = inttoptr i64 %cusan_allocaTaggedShiftedInt to ptr
  %32 = alloca [12 x i8], align 16
  store i64 12, ptr %32, align 8, !dbg !282, !cusan_inserted !13
  %cusan_allocaTagInt11 = or i64 %cusan_epochShifted, 422212465065984, !dbg !282
  %cusan_allocaPtrInt12 = ptrtoint ptr %32 to i64, !dbg !282
  %cusan_allocaShiftedPtrInt13 = add i64 %cusan_allocaPtrInt12, 8, !dbg !282
  %cusan_allocaShiftedPtr14 = inttoptr i64 %cusan_allocaShiftedPtrInt13 to ptr, !dbg !282
  %cusan_allocaTaggedShiftedInt15 = or i64 %cusan_allocaShiftedPtrInt13, %cusan_allocaTagInt11, !dbg !282
  %cusan_allocaTaggedShiftedPtr16 = inttoptr i64 %cusan_allocaTaggedShiftedInt15 to ptr, !dbg !282
  %33 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !282
  %34 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !284
  %35 = mul i32 %34, %33, !dbg !286
  %36 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !287
  %37 = add i32 %35, %36, !dbg !289
  %38 = icmp slt i32 %37, %11, !dbg !290
  br i1 %38, label %39, label %358, !dbg !290

39:                                               ; preds = %19
  %40 = sext i32 %37 to i64, !dbg !291
  %41 = getelementptr inbounds double, ptr %2, i64 %40, !dbg !291
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !291
  %cusan_gepPtrInt = ptrtoint ptr %41 to i64, !dbg !291
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 47, !dbg !291
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !291
  %cusan_dynOff = mul i64 %cusan_isLocal, 7, !dbg !291
  %cusan_dynOff17 = add i64 %cusan_dynOff, 41, !dbg !291
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff17, !dbg !291
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !291
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !291
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !291
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !291
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !291
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !291
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !291
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !291
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !291
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !291
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !291
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152780767118491649, !dbg !291
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !291
  %cusan_isLocalShifted274 = lshr i64 %cusan_ptrInt, 47, !dbg !291
  %cusan_isLocal275 = and i64 %cusan_isLocalShifted274, 1, !dbg !291
  %cusan_dynOff276 = mul i64 %cusan_isLocal275, 7, !dbg !291
  %cusan_dynOff277 = add i64 %cusan_dynOff276, 41, !dbg !291
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !291
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !291
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !291
  %cusan_isLocali1 = trunc i64 %cusan_isLocal275 to i1, !dbg !291
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !291
  %cusan_tagPart278 = lshr i64 %cusan_ptrInt, %cusan_dynOff277, !dbg !291
  %cusan_tag279 = and i64 %cusan_tagPart278, 63, !dbg !291
  %cusan_alignMask = shl i64 8, %cusan_tag279, !dbg !291
  %cusan_alignMask280 = sub i64 %cusan_alignMask, 1, !dbg !291
  %cusan_alignMask281 = xor i64 %cusan_alignMask280, -1, !dbg !291
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask281, !dbg !291
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !291
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !291
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !291
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !291
  %cusan_isInvalid282 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !291
  %cusan_accessOff = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !291
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 8, !dbg !291
  %cusan_isInvalid283 = or i1 %cusan_isInvalid282, %cusan_isInvalidLeft, !dbg !291
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid283, %cusan_isInvalidPtr, !dbg !291
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !291
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn, label %mem.cont, !dbg !291, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %39
  %42 = load double, ptr %cusan_rawPtr, align 8, !dbg !291, !tbaa !50, !cusan_instrumented !13
  %43 = getelementptr inbounds double, ptr %0, i64 %40, !dbg !292
  %cusan_origPtrInt18 = ptrtoint ptr %0 to i64, !dbg !293
  %cusan_gepPtrInt19 = ptrtoint ptr %43 to i64, !dbg !293
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 47, !dbg !293
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !293
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 7, !dbg !293
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !293
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !293
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !293
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !293
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !293
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !293
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !293
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !293
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !293
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !293
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !293
  %cusan_ptrInt284 = ptrtoint ptr %43 to i64, !dbg !293
  %cusan_isInvalidPtr285 = icmp uge i64 %cusan_ptrInt284, -9223372036854775808, !dbg !293
  %cusan_rawPtrInt286 = and i64 %cusan_ptrInt284, -1152780767118491649, !dbg !293
  %cusan_rawPtr287 = inttoptr i64 %cusan_rawPtrInt286 to ptr, !dbg !293
  %cusan_isLocalShifted288 = lshr i64 %cusan_ptrInt284, 47, !dbg !293
  %cusan_isLocal289 = and i64 %cusan_isLocalShifted288, 1, !dbg !293
  %cusan_dynOff290 = mul i64 %cusan_isLocal289, 7, !dbg !293
  %cusan_dynOff291 = add i64 %cusan_dynOff290, 41, !dbg !293
  %cusan_ptrEpoch292 = lshr i64 %cusan_ptrInt284, 54, !dbg !293
  %cusan_ptrEpochCast293 = trunc i64 %cusan_ptrEpoch292 to i8, !dbg !293
  %cusan_isEpochInvalid294 = icmp ugt i8 %cusan_ptrEpochCast293, %cusan_epochRem, !dbg !293
  %cusan_isLocali1295 = trunc i64 %cusan_isLocal289 to i1, !dbg !293
  %cusan_isEpochInvalidOrPtr296 = and i1 %cusan_isEpochInvalid294, %cusan_isLocali1295, !dbg !293
  %cusan_tagPart297 = lshr i64 %cusan_ptrInt284, %cusan_dynOff291, !dbg !293
  %cusan_tag298 = and i64 %cusan_tagPart297, 63, !dbg !293
  %cusan_alignMask299 = shl i64 8, %cusan_tag298, !dbg !293
  %cusan_alignMask300 = sub i64 %cusan_alignMask299, 1, !dbg !293
  %cusan_alignMask301 = xor i64 %cusan_alignMask300, -1, !dbg !293
  %cusan_alignedPtrInt302 = and i64 %cusan_rawPtrInt286, %cusan_alignMask301, !dbg !293
  %cusan_alignedPtr303 = inttoptr i64 %cusan_alignedPtrInt302 to ptr, !dbg !293
  %cusan_exactSize304 = load i64, ptr %cusan_alignedPtr303, align 8, !dbg !293
  %cusan_bound305 = add i64 %cusan_rawPtrInt286, 8, !dbg !293
  %cusan_sizeBound306 = add i64 %cusan_alignedPtrInt302, %cusan_exactSize304, !dbg !293
  %cusan_isInvalid307 = icmp ugt i64 %cusan_bound305, %cusan_sizeBound306, !dbg !293
  %cusan_accessOff308 = sub i64 %cusan_rawPtrInt286, %cusan_alignedPtrInt302, !dbg !293
  %cusan_isInvalidLeft309 = icmp slt i64 %cusan_accessOff308, 8, !dbg !293
  %cusan_isInvalid310 = or i1 %cusan_isInvalid307, %cusan_isInvalidLeft309, !dbg !293
  %cusan_isInvalidFinal311 = or i1 %cusan_isInvalid310, %cusan_isInvalidPtr285, !dbg !293
  %cusan_isInvalidOrEpoch312 = or i1 %cusan_isInvalidFinal311, %cusan_isEpochInvalidOrPtr296, !dbg !293
  br i1 %cusan_isInvalidOrEpoch312, label %cusan_warn313, label %mem.cont314, !dbg !293, !prof !18

mem.cont314:                                      ; preds = %cusan_warn313, %mem.cont
  store double %42, ptr %cusan_rawPtr287, align 8, !dbg !293, !tbaa !50, !cusan_instrumented !13
  %44 = getelementptr inbounds double, ptr %3, i64 %40, !dbg !294
  %cusan_origPtrInt34 = ptrtoint ptr %3 to i64, !dbg !294
  %cusan_gepPtrInt35 = ptrtoint ptr %44 to i64, !dbg !294
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 47, !dbg !294
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !294
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 7, !dbg !294
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !294
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !294
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !294
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !294
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !294
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !294
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !294
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !294
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !294
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !294
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !294
  %cusan_ptrInt315 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !294
  %cusan_isInvalidPtr316 = icmp uge i64 %cusan_ptrInt315, -9223372036854775808, !dbg !294
  %cusan_rawPtrInt317 = and i64 %cusan_ptrInt315, -1152780767118491649, !dbg !294
  %cusan_rawPtr318 = inttoptr i64 %cusan_rawPtrInt317 to ptr, !dbg !294
  %cusan_isLocalShifted319 = lshr i64 %cusan_ptrInt315, 47, !dbg !294
  %cusan_isLocal320 = and i64 %cusan_isLocalShifted319, 1, !dbg !294
  %cusan_dynOff321 = mul i64 %cusan_isLocal320, 7, !dbg !294
  %cusan_dynOff322 = add i64 %cusan_dynOff321, 41, !dbg !294
  %cusan_ptrEpoch323 = lshr i64 %cusan_ptrInt315, 54, !dbg !294
  %cusan_ptrEpochCast324 = trunc i64 %cusan_ptrEpoch323 to i8, !dbg !294
  %cusan_isEpochInvalid325 = icmp ugt i8 %cusan_ptrEpochCast324, %cusan_epochRem, !dbg !294
  %cusan_isLocali1326 = trunc i64 %cusan_isLocal320 to i1, !dbg !294
  %cusan_isEpochInvalidOrPtr327 = and i1 %cusan_isEpochInvalid325, %cusan_isLocali1326, !dbg !294
  %cusan_tagPart328 = lshr i64 %cusan_ptrInt315, %cusan_dynOff322, !dbg !294
  %cusan_tag329 = and i64 %cusan_tagPart328, 63, !dbg !294
  %cusan_alignMask330 = shl i64 8, %cusan_tag329, !dbg !294
  %cusan_alignMask331 = sub i64 %cusan_alignMask330, 1, !dbg !294
  %cusan_alignMask332 = xor i64 %cusan_alignMask331, -1, !dbg !294
  %cusan_alignedPtrInt333 = and i64 %cusan_rawPtrInt317, %cusan_alignMask332, !dbg !294
  %cusan_alignedPtr334 = inttoptr i64 %cusan_alignedPtrInt333 to ptr, !dbg !294
  %cusan_exactSize335 = load i64, ptr %cusan_alignedPtr334, align 8, !dbg !294
  %cusan_bound336 = add i64 %cusan_rawPtrInt317, 8, !dbg !294
  %cusan_sizeBound337 = add i64 %cusan_alignedPtrInt333, %cusan_exactSize335, !dbg !294
  %cusan_isInvalid338 = icmp ugt i64 %cusan_bound336, %cusan_sizeBound337, !dbg !294
  %cusan_accessOff339 = sub i64 %cusan_rawPtrInt317, %cusan_alignedPtrInt333, !dbg !294
  %cusan_isInvalidLeft340 = icmp slt i64 %cusan_accessOff339, 8, !dbg !294
  %cusan_isInvalid341 = or i1 %cusan_isInvalid338, %cusan_isInvalidLeft340, !dbg !294
  %cusan_isInvalidFinal342 = or i1 %cusan_isInvalid341, %cusan_isInvalidPtr316, !dbg !294
  %cusan_isInvalidOrEpoch343 = or i1 %cusan_isInvalidFinal342, %cusan_isEpochInvalidOrPtr327, !dbg !294
  br i1 %cusan_isInvalidOrEpoch343, label %cusan_warn344, label %mem.cont345, !dbg !294, !prof !18

mem.cont345:                                      ; preds = %cusan_warn344, %mem.cont314
  %45 = load double, ptr %cusan_rawPtr318, align 8, !dbg !294, !tbaa !50, !cusan_instrumented !13
  %46 = getelementptr inbounds double, ptr %1, i64 %40, !dbg !295
  %cusan_origPtrInt50 = ptrtoint ptr %1 to i64, !dbg !296
  %cusan_gepPtrInt51 = ptrtoint ptr %46 to i64, !dbg !296
  %cusan_isLocalShifted52 = lshr i64 %cusan_origPtrInt50, 47, !dbg !296
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !296
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 7, !dbg !296
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !296
  %cusan_tagPart56 = lshr i64 %cusan_origPtrInt50, %cusan_dynOff55, !dbg !296
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !296
  %cusan_shiftBaseSize58 = add i64 %cusan_tag57, 3, !dbg !296
  %cusan_leastBits59 = xor i64 %cusan_origPtrInt50, %cusan_gepPtrInt51, !dbg !296
  %cusan_isInvalid60 = lshr i64 %cusan_leastBits59, %cusan_shiftBaseSize58, !dbg !296
  %cusan_isInvalidCmp61 = icmp ugt i64 %cusan_isInvalid60, 0, !dbg !296
  %cusan_isInvalidZExt62 = zext i1 %cusan_isInvalidCmp61 to i64, !dbg !296
  %cusan_isInvalidShifted63 = shl i64 %cusan_isInvalidZExt62, 63, !dbg !296
  %cusan_newGEPInt64 = or i64 %cusan_gepPtrInt51, %cusan_isInvalidShifted63, !dbg !296
  %cusan_newGEP65 = inttoptr i64 %cusan_newGEPInt64 to ptr, !dbg !296
  %cusan_ptrInt346 = ptrtoint ptr %46 to i64, !dbg !296
  %cusan_isInvalidPtr347 = icmp uge i64 %cusan_ptrInt346, -9223372036854775808, !dbg !296
  %cusan_rawPtrInt348 = and i64 %cusan_ptrInt346, -1152780767118491649, !dbg !296
  %cusan_rawPtr349 = inttoptr i64 %cusan_rawPtrInt348 to ptr, !dbg !296
  %cusan_isLocalShifted350 = lshr i64 %cusan_ptrInt346, 47, !dbg !296
  %cusan_isLocal351 = and i64 %cusan_isLocalShifted350, 1, !dbg !296
  %cusan_dynOff352 = mul i64 %cusan_isLocal351, 7, !dbg !296
  %cusan_dynOff353 = add i64 %cusan_dynOff352, 41, !dbg !296
  %cusan_ptrEpoch354 = lshr i64 %cusan_ptrInt346, 54, !dbg !296
  %cusan_ptrEpochCast355 = trunc i64 %cusan_ptrEpoch354 to i8, !dbg !296
  %cusan_isEpochInvalid356 = icmp ugt i8 %cusan_ptrEpochCast355, %cusan_epochRem, !dbg !296
  %cusan_isLocali1357 = trunc i64 %cusan_isLocal351 to i1, !dbg !296
  %cusan_isEpochInvalidOrPtr358 = and i1 %cusan_isEpochInvalid356, %cusan_isLocali1357, !dbg !296
  %cusan_tagPart359 = lshr i64 %cusan_ptrInt346, %cusan_dynOff353, !dbg !296
  %cusan_tag360 = and i64 %cusan_tagPart359, 63, !dbg !296
  %cusan_alignMask361 = shl i64 8, %cusan_tag360, !dbg !296
  %cusan_alignMask362 = sub i64 %cusan_alignMask361, 1, !dbg !296
  %cusan_alignMask363 = xor i64 %cusan_alignMask362, -1, !dbg !296
  %cusan_alignedPtrInt364 = and i64 %cusan_rawPtrInt348, %cusan_alignMask363, !dbg !296
  %cusan_alignedPtr365 = inttoptr i64 %cusan_alignedPtrInt364 to ptr, !dbg !296
  %cusan_exactSize366 = load i64, ptr %cusan_alignedPtr365, align 8, !dbg !296
  %cusan_bound367 = add i64 %cusan_rawPtrInt348, 8, !dbg !296
  %cusan_sizeBound368 = add i64 %cusan_alignedPtrInt364, %cusan_exactSize366, !dbg !296
  %cusan_isInvalid369 = icmp ugt i64 %cusan_bound367, %cusan_sizeBound368, !dbg !296
  %cusan_accessOff370 = sub i64 %cusan_rawPtrInt348, %cusan_alignedPtrInt364, !dbg !296
  %cusan_isInvalidLeft371 = icmp slt i64 %cusan_accessOff370, 8, !dbg !296
  %cusan_isInvalid372 = or i1 %cusan_isInvalid369, %cusan_isInvalidLeft371, !dbg !296
  %cusan_isInvalidFinal373 = or i1 %cusan_isInvalid372, %cusan_isInvalidPtr347, !dbg !296
  %cusan_isInvalidOrEpoch374 = or i1 %cusan_isInvalidFinal373, %cusan_isEpochInvalidOrPtr358, !dbg !296
  br i1 %cusan_isInvalidOrEpoch374, label %cusan_warn375, label %mem.cont376, !dbg !296, !prof !18

mem.cont376:                                      ; preds = %cusan_warn375, %mem.cont345
  store double %45, ptr %cusan_rawPtr349, align 8, !dbg !296, !tbaa !50, !cusan_instrumented !13
  %47 = sitofp i32 %11 to double, !dbg !297
  %48 = fdiv contract double 1.000000e+00, %47, !dbg !298
  %49 = getelementptr inbounds double, ptr %10, i64 %40, !dbg !299
  %cusan_origPtrInt66 = ptrtoint ptr %10 to i64, !dbg !300
  %cusan_gepPtrInt67 = ptrtoint ptr %49 to i64, !dbg !300
  %cusan_isLocalShifted68 = lshr i64 %cusan_origPtrInt66, 47, !dbg !300
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !300
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 7, !dbg !300
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !300
  %cusan_tagPart72 = lshr i64 %cusan_origPtrInt66, %cusan_dynOff71, !dbg !300
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !300
  %cusan_shiftBaseSize74 = add i64 %cusan_tag73, 3, !dbg !300
  %cusan_leastBits75 = xor i64 %cusan_origPtrInt66, %cusan_gepPtrInt67, !dbg !300
  %cusan_isInvalid76 = lshr i64 %cusan_leastBits75, %cusan_shiftBaseSize74, !dbg !300
  %cusan_isInvalidCmp77 = icmp ugt i64 %cusan_isInvalid76, 0, !dbg !300
  %cusan_isInvalidZExt78 = zext i1 %cusan_isInvalidCmp77 to i64, !dbg !300
  %cusan_isInvalidShifted79 = shl i64 %cusan_isInvalidZExt78, 63, !dbg !300
  %cusan_newGEPInt80 = or i64 %cusan_gepPtrInt67, %cusan_isInvalidShifted79, !dbg !300
  %cusan_newGEP81 = inttoptr i64 %cusan_newGEPInt80 to ptr, !dbg !300
  %cusan_ptrInt377 = ptrtoint ptr %cusan_newGEP81 to i64, !dbg !300
  %cusan_isInvalidPtr378 = icmp uge i64 %cusan_ptrInt377, -9223372036854775808, !dbg !300
  %cusan_rawPtrInt379 = and i64 %cusan_ptrInt377, -1152780767118491649, !dbg !300
  %cusan_rawPtr380 = inttoptr i64 %cusan_rawPtrInt379 to ptr, !dbg !300
  %cusan_isLocalShifted381 = lshr i64 %cusan_ptrInt377, 47, !dbg !300
  %cusan_isLocal382 = and i64 %cusan_isLocalShifted381, 1, !dbg !300
  %cusan_dynOff383 = mul i64 %cusan_isLocal382, 7, !dbg !300
  %cusan_dynOff384 = add i64 %cusan_dynOff383, 41, !dbg !300
  %cusan_ptrEpoch385 = lshr i64 %cusan_ptrInt377, 54, !dbg !300
  %cusan_ptrEpochCast386 = trunc i64 %cusan_ptrEpoch385 to i8, !dbg !300
  %cusan_isEpochInvalid387 = icmp ugt i8 %cusan_ptrEpochCast386, %cusan_epochRem, !dbg !300
  %cusan_isLocali1388 = trunc i64 %cusan_isLocal382 to i1, !dbg !300
  %cusan_isEpochInvalidOrPtr389 = and i1 %cusan_isEpochInvalid387, %cusan_isLocali1388, !dbg !300
  %cusan_tagPart390 = lshr i64 %cusan_ptrInt377, %cusan_dynOff384, !dbg !300
  %cusan_tag391 = and i64 %cusan_tagPart390, 63, !dbg !300
  %cusan_alignMask392 = shl i64 8, %cusan_tag391, !dbg !300
  %cusan_alignMask393 = sub i64 %cusan_alignMask392, 1, !dbg !300
  %cusan_alignMask394 = xor i64 %cusan_alignMask393, -1, !dbg !300
  %cusan_alignedPtrInt395 = and i64 %cusan_rawPtrInt379, %cusan_alignMask394, !dbg !300
  %cusan_alignedPtr396 = inttoptr i64 %cusan_alignedPtrInt395 to ptr, !dbg !300
  %cusan_exactSize397 = load i64, ptr %cusan_alignedPtr396, align 8, !dbg !300
  %cusan_bound398 = add i64 %cusan_rawPtrInt379, 8, !dbg !300
  %cusan_sizeBound399 = add i64 %cusan_alignedPtrInt395, %cusan_exactSize397, !dbg !300
  %cusan_isInvalid400 = icmp ugt i64 %cusan_bound398, %cusan_sizeBound399, !dbg !300
  %cusan_accessOff401 = sub i64 %cusan_rawPtrInt379, %cusan_alignedPtrInt395, !dbg !300
  %cusan_isInvalidLeft402 = icmp slt i64 %cusan_accessOff401, 8, !dbg !300
  %cusan_isInvalid403 = or i1 %cusan_isInvalid400, %cusan_isInvalidLeft402, !dbg !300
  %cusan_isInvalidFinal404 = or i1 %cusan_isInvalid403, %cusan_isInvalidPtr378, !dbg !300
  %cusan_isInvalidOrEpoch405 = or i1 %cusan_isInvalidFinal404, %cusan_isEpochInvalidOrPtr389, !dbg !300
  br i1 %cusan_isInvalidOrEpoch405, label %cusan_warn406, label %mem.cont407, !dbg !300, !prof !18

mem.cont407:                                      ; preds = %cusan_warn406, %mem.cont376
  store double %48, ptr %cusan_rawPtr380, align 8, !dbg !300, !tbaa !50, !cusan_instrumented !13
  %cusan_ptrInt408 = ptrtoint ptr %43 to i64, !dbg !301
  %cusan_isInvalidPtr409 = icmp uge i64 %cusan_ptrInt408, -9223372036854775808, !dbg !301
  %cusan_rawPtrInt410 = and i64 %cusan_ptrInt408, -1152780767118491649, !dbg !301
  %cusan_rawPtr411 = inttoptr i64 %cusan_rawPtrInt410 to ptr, !dbg !301
  %50 = load double, ptr %cusan_rawPtr411, align 8, !dbg !301, !tbaa !50
  %51 = fadd contract double %50, 1.000000e+00, !dbg !302
  %52 = getelementptr inbounds i32, ptr %17, i64 %40, !dbg !303
  %cusan_origPtrInt82 = ptrtoint ptr %17 to i64, !dbg !303
  %cusan_gepPtrInt83 = ptrtoint ptr %52 to i64, !dbg !303
  %cusan_isLocalShifted84 = lshr i64 %cusan_origPtrInt82, 47, !dbg !303
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !303
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 7, !dbg !303
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !303
  %cusan_tagPart88 = lshr i64 %cusan_origPtrInt82, %cusan_dynOff87, !dbg !303
  %cusan_tag89 = and i64 %cusan_tagPart88, 63, !dbg !303
  %cusan_shiftBaseSize90 = add i64 %cusan_tag89, 3, !dbg !303
  %cusan_leastBits91 = xor i64 %cusan_origPtrInt82, %cusan_gepPtrInt83, !dbg !303
  %cusan_isInvalid92 = lshr i64 %cusan_leastBits91, %cusan_shiftBaseSize90, !dbg !303
  %cusan_isInvalidCmp93 = icmp ugt i64 %cusan_isInvalid92, 0, !dbg !303
  %cusan_isInvalidZExt94 = zext i1 %cusan_isInvalidCmp93 to i64, !dbg !303
  %cusan_isInvalidShifted95 = shl i64 %cusan_isInvalidZExt94, 63, !dbg !303
  %cusan_newGEPInt96 = or i64 %cusan_gepPtrInt83, %cusan_isInvalidShifted95, !dbg !303
  %cusan_newGEP97 = inttoptr i64 %cusan_newGEPInt96 to ptr, !dbg !303
  %cusan_ptrInt412 = ptrtoint ptr %52 to i64, !dbg !303
  %cusan_isInvalidPtr413 = icmp uge i64 %cusan_ptrInt412, -9223372036854775808, !dbg !303
  %cusan_rawPtrInt414 = and i64 %cusan_ptrInt412, -1152780767118491649, !dbg !303
  %cusan_rawPtr415 = inttoptr i64 %cusan_rawPtrInt414 to ptr, !dbg !303
  %cusan_isLocalShifted416 = lshr i64 %cusan_ptrInt412, 47, !dbg !303
  %cusan_isLocal417 = and i64 %cusan_isLocalShifted416, 1, !dbg !303
  %cusan_dynOff418 = mul i64 %cusan_isLocal417, 7, !dbg !303
  %cusan_dynOff419 = add i64 %cusan_dynOff418, 41, !dbg !303
  %cusan_ptrEpoch420 = lshr i64 %cusan_ptrInt412, 54, !dbg !303
  %cusan_ptrEpochCast421 = trunc i64 %cusan_ptrEpoch420 to i8, !dbg !303
  %cusan_isEpochInvalid422 = icmp ugt i8 %cusan_ptrEpochCast421, %cusan_epochRem, !dbg !303
  %cusan_isLocali1423 = trunc i64 %cusan_isLocal417 to i1, !dbg !303
  %cusan_isEpochInvalidOrPtr424 = and i1 %cusan_isEpochInvalid422, %cusan_isLocali1423, !dbg !303
  %cusan_tagPart425 = lshr i64 %cusan_ptrInt412, %cusan_dynOff419, !dbg !303
  %cusan_tag426 = and i64 %cusan_tagPart425, 63, !dbg !303
  %cusan_alignMask427 = shl i64 8, %cusan_tag426, !dbg !303
  %cusan_alignMask428 = sub i64 %cusan_alignMask427, 1, !dbg !303
  %cusan_alignMask429 = xor i64 %cusan_alignMask428, -1, !dbg !303
  %cusan_alignedPtrInt430 = and i64 %cusan_rawPtrInt414, %cusan_alignMask429, !dbg !303
  %cusan_alignedPtr431 = inttoptr i64 %cusan_alignedPtrInt430 to ptr, !dbg !303
  %cusan_exactSize432 = load i64, ptr %cusan_alignedPtr431, align 8, !dbg !303
  %cusan_bound433 = add i64 %cusan_rawPtrInt414, 4, !dbg !303
  %cusan_sizeBound434 = add i64 %cusan_alignedPtrInt430, %cusan_exactSize432, !dbg !303
  %cusan_isInvalid435 = icmp ugt i64 %cusan_bound433, %cusan_sizeBound434, !dbg !303
  %cusan_accessOff436 = sub i64 %cusan_rawPtrInt414, %cusan_alignedPtrInt430, !dbg !303
  %cusan_isInvalidLeft437 = icmp slt i64 %cusan_accessOff436, 8, !dbg !303
  %cusan_isInvalid438 = or i1 %cusan_isInvalid435, %cusan_isInvalidLeft437, !dbg !303
  %cusan_isInvalidFinal439 = or i1 %cusan_isInvalid438, %cusan_isInvalidPtr413, !dbg !303
  %cusan_isInvalidOrEpoch440 = or i1 %cusan_isInvalidFinal439, %cusan_isEpochInvalidOrPtr424, !dbg !303
  br i1 %cusan_isInvalidOrEpoch440, label %cusan_warn441, label %mem.cont442, !dbg !303, !prof !18

mem.cont442:                                      ; preds = %cusan_warn441, %mem.cont407
  %53 = load i32, ptr %cusan_rawPtr415, align 4, !dbg !303, !tbaa !19, !cusan_instrumented !13
  %54 = mul nsw i32 %53, 1103515245, !dbg !306
  %55 = add nsw i32 %54, 12345, !dbg !307
  %56 = srem i32 %55, 2147483647, !dbg !308
  %57 = sitofp i32 %56 to double, !dbg !309
  %58 = fdiv contract double %57, 0x41DFFFFFFFC00000, !dbg !310
  %59 = tail call noundef double @llvm.nvvm.fabs.f64(double %58), !dbg !311
  %60 = mul nsw i32 %56, 1103515245, !dbg !313
  %61 = add nsw i32 %60, 12345, !dbg !315
  %62 = srem i32 %61, 2147483647, !dbg !316
  %63 = sitofp i32 %62 to double, !dbg !317
  %64 = fdiv contract double %63, 0x41DFFFFFFFC00000, !dbg !318
  %65 = tail call noundef double @llvm.nvvm.fabs.f64(double %64), !dbg !319
  %66 = fmul contract double %65, 0x401921FB54442D18, !dbg !321
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %32), !dbg !322, !origUse1 !324
  %67 = tail call i32 @llvm.nvvm.d2i.lo(double %66) #17, !dbg !322
  %68 = tail call i32 @llvm.nvvm.d2i.hi(double %66) #17, !dbg !322
  %69 = and i32 %68, 2147483647, !dbg !322
  %70 = icmp eq i32 %69, 2146435072, !dbg !322
  %71 = icmp eq i32 %67, 0, !dbg !322
  %72 = select i1 %70, i1 %71, i1 false, !dbg !322
  br i1 %72, label %73, label %75, !dbg !322

73:                                               ; preds = %mem.cont442
  %74 = tail call double @llvm.nvvm.mul.rn.d(double %66, double 0.000000e+00) #17, !dbg !322
  br label %92, !dbg !322

75:                                               ; preds = %mem.cont442
  %76 = fmul double %66, 0x3FE45F306DC9C883, !dbg !322
  %77 = tail call i32 @llvm.nvvm.d2i.rn(double %76) #17, !dbg !322
  %cusan_ptrInt443 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr16 to i64, !dbg !322
  %cusan_isInvalidPtr444 = icmp uge i64 %cusan_ptrInt443, -9223372036854775808, !dbg !322
  %cusan_rawPtrInt445 = and i64 %cusan_ptrInt443, -1152780767118491649, !dbg !322
  %cusan_rawPtr446 = inttoptr i64 %cusan_rawPtrInt445 to ptr, !dbg !322
  %cusan_isLocalShifted447 = lshr i64 %cusan_ptrInt443, 47, !dbg !322
  %cusan_isLocal448 = and i64 %cusan_isLocalShifted447, 1, !dbg !322
  %cusan_dynOff449 = mul i64 %cusan_isLocal448, 7, !dbg !322
  %cusan_dynOff450 = add i64 %cusan_dynOff449, 41, !dbg !322
  %cusan_ptrEpoch451 = lshr i64 %cusan_ptrInt443, 54, !dbg !322
  %cusan_ptrEpochCast452 = trunc i64 %cusan_ptrEpoch451 to i8, !dbg !322
  %cusan_isEpochInvalid453 = icmp ugt i8 %cusan_ptrEpochCast452, %cusan_epochRem, !dbg !322
  %cusan_isLocali1454 = trunc i64 %cusan_isLocal448 to i1, !dbg !322
  %cusan_isEpochInvalidOrPtr455 = and i1 %cusan_isEpochInvalid453, %cusan_isLocali1454, !dbg !322
  %cusan_tagPart456 = lshr i64 %cusan_ptrInt443, %cusan_dynOff450, !dbg !322
  %cusan_tag457 = and i64 %cusan_tagPart456, 63, !dbg !322
  %cusan_alignMask458 = shl i64 8, %cusan_tag457, !dbg !322
  %cusan_alignMask459 = sub i64 %cusan_alignMask458, 1, !dbg !322
  %cusan_alignMask460 = xor i64 %cusan_alignMask459, -1, !dbg !322
  %cusan_alignedPtrInt461 = and i64 %cusan_rawPtrInt445, %cusan_alignMask460, !dbg !322
  %cusan_alignedPtr462 = inttoptr i64 %cusan_alignedPtrInt461 to ptr, !dbg !322
  %cusan_exactSize463 = load i64, ptr %cusan_alignedPtr462, align 8, !dbg !322
  %cusan_bound464 = add i64 %cusan_rawPtrInt445, 4, !dbg !322
  %cusan_sizeBound465 = add i64 %cusan_alignedPtrInt461, %cusan_exactSize463, !dbg !322
  %cusan_isInvalid466 = icmp ugt i64 %cusan_bound464, %cusan_sizeBound465, !dbg !322
  %cusan_accessOff467 = sub i64 %cusan_rawPtrInt445, %cusan_alignedPtrInt461, !dbg !322
  %cusan_isInvalidLeft468 = icmp slt i64 %cusan_accessOff467, 8, !dbg !322
  %cusan_isInvalid469 = or i1 %cusan_isInvalid466, %cusan_isInvalidLeft468, !dbg !322
  %cusan_isInvalidFinal470 = or i1 %cusan_isInvalid469, %cusan_isInvalidPtr444, !dbg !322
  %cusan_isInvalidOrEpoch471 = or i1 %cusan_isInvalidFinal470, %cusan_isEpochInvalidOrPtr455, !dbg !322
  br i1 %cusan_isInvalidOrEpoch471, label %cusan_warn472, label %mem.cont473, !dbg !322, !prof !18

mem.cont473:                                      ; preds = %cusan_warn472, %75
  store i32 %77, ptr %cusan_rawPtr446, align 4, !dbg !322, !origUse1 !324, !cusan_instrumented !13
  %78 = sitofp i32 %77 to double, !dbg !322
  %79 = fneg double %78, !dbg !322
  %80 = tail call double @llvm.fma.f64(double %79, double 0x3FF921FB54442D18, double %66), !dbg !322
  %81 = tail call double @llvm.fma.f64(double %79, double 0x3C91A62633145C00, double %80), !dbg !322
  %82 = tail call double @llvm.fma.f64(double %79, double 0x397B839A252049C0, double %81), !dbg !322
  %83 = tail call double @llvm.nvvm.fabs.f64(double %66), !dbg !322
  %84 = fcmp ult double %83, 0x41E0000000000000, !dbg !322
  br i1 %84, label %88, label %85, !dbg !322

85:                                               ; preds = %mem.cont473
  %86 = call fastcc double @__internal_trig_reduction_slowpathd(double %66, ptr %cusan_allocaTaggedShiftedPtr16) #17, !dbg !322, !origUse1 !324
  %cusan_ptrInt474 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr16 to i64, !dbg !322
  %cusan_isInvalidPtr475 = icmp uge i64 %cusan_ptrInt474, -9223372036854775808, !dbg !322
  %cusan_rawPtrInt476 = and i64 %cusan_ptrInt474, -1152780767118491649, !dbg !322
  %cusan_rawPtr477 = inttoptr i64 %cusan_rawPtrInt476 to ptr, !dbg !322
  %87 = load i32, ptr %cusan_rawPtr477, align 4, !dbg !322, !origUse0 !324
  br label %88, !dbg !322

88:                                               ; preds = %85, %mem.cont473
  %89 = phi i32 [ %87, %85 ], [ %77, %mem.cont473 ], !dbg !322
  %90 = phi double [ %86, %85 ], [ %82, %mem.cont473 ], !dbg !322
  %91 = add nsw i32 %89, 1, !dbg !322
  br label %92, !dbg !322

92:                                               ; preds = %88, %73
  %93 = phi i32 [ 1, %73 ], [ %91, %88 ], !dbg !322
  %94 = phi double [ %74, %73 ], [ %90, %88 ], !dbg !322
  %95 = and i32 %93, 1, !dbg !322
  %96 = shl nuw nsw i32 %95, 3, !dbg !322
  %97 = zext nneg i32 %96 to i64, !dbg !322
  %98 = getelementptr inbounds nuw double, ptr addrspace(1) @__cudart_sin_cos_coeffs, i64 %97, !dbg !322
  %99 = getelementptr inbounds nuw i8, ptr addrspace(1) %98, i64 8, !dbg !322
  %cusan_lowerV = ptrtoint ptr addrspace(1) %99 to i64, !dbg !322
  %100 = add i64 %cusan_lowerV, 8, !dbg !322
  %cusan_isInvalidRight = icmp ugt i64 %100, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), i64 128), !dbg !322
  %cusan_accessOff478 = sub i64 %cusan_lowerV, ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), !dbg !322
  %cusan_isInvalidLeft479 = icmp slt i64 %cusan_accessOff478, 0, !dbg !322
  %cusan_isInvalid480 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft479, !dbg !322
  br i1 %cusan_isInvalid480, label %cusan_warn481, label %mem.cont482, !dbg !322, !prof !18

mem.cont482:                                      ; preds = %cusan_warn481, %92
  %101 = load double, ptr addrspace(1) %99, align 8, !dbg !322
  %102 = getelementptr inbounds nuw i8, ptr addrspace(1) %98, i64 16, !dbg !322
  %103 = load double, ptr addrspace(1) %102, align 8, !dbg !322
  %104 = getelementptr inbounds nuw i8, ptr addrspace(1) %98, i64 24, !dbg !322
  %105 = load double, ptr addrspace(1) %104, align 8, !dbg !322
  %106 = getelementptr inbounds nuw i8, ptr addrspace(1) %98, i64 32, !dbg !322
  %107 = load double, ptr addrspace(1) %106, align 8, !dbg !322
  %108 = getelementptr inbounds nuw i8, ptr addrspace(1) %98, i64 40, !dbg !322
  %109 = load double, ptr addrspace(1) %108, align 8, !dbg !322
  %110 = getelementptr inbounds nuw i8, ptr addrspace(1) %98, i64 48, !dbg !322
  %cusan_lowerV483 = ptrtoint ptr addrspace(1) %110 to i64, !dbg !322
  %111 = add i64 %cusan_lowerV483, 8, !dbg !322
  %cusan_isInvalidRight484 = icmp ugt i64 %111, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), i64 128), !dbg !322
  %cusan_accessOff485 = sub i64 %cusan_lowerV483, ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), !dbg !322
  %cusan_isInvalidLeft486 = icmp slt i64 %cusan_accessOff485, 0, !dbg !322
  %cusan_isInvalid487 = or i1 %cusan_isInvalidRight484, %cusan_isInvalidLeft486, !dbg !322
  br i1 %cusan_isInvalid487, label %cusan_warn488, label %mem.cont489, !dbg !322, !prof !18

mem.cont489:                                      ; preds = %cusan_warn488, %mem.cont482
  %112 = load double, ptr addrspace(1) %110, align 8, !dbg !322
  store volatile i64 0, ptr %32, align 8, !dbg !322
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %32), !dbg !322, !origUse1 !324
  %113 = tail call i32 @llvm.nvvm.d2i.hi(double %59) #17, !dbg !325
  %114 = tail call i32 @llvm.nvvm.d2i.lo(double %59) #17, !dbg !325
  %115 = icmp slt i32 %113, 1048576, !dbg !325
  br i1 %115, label %116, label %120, !dbg !325

116:                                              ; preds = %mem.cont489
  %117 = fmul double %59, 0x4350000000000000
  %118 = tail call i32 @llvm.nvvm.d2i.hi(double %117) #17
  %119 = tail call i32 @llvm.nvvm.d2i.lo(double %117) #17
  br label %120, !dbg !325

120:                                              ; preds = %116, %mem.cont489
  %121 = phi double [ %117, %116 ], [ %59, %mem.cont489 ], !dbg !325
  %122 = phi i32 [ %118, %116 ], [ %113, %mem.cont489 ], !dbg !325
  %123 = phi i32 [ %119, %116 ], [ %114, %mem.cont489 ], !dbg !325
  %124 = phi i32 [ -1077, %116 ], [ -1023, %mem.cont489 ], !dbg !325
  %125 = add i32 %122, -1, !dbg !325
  %126 = icmp ult i32 %125, 2146435071, !dbg !325
  br i1 %126, label %127, label %176, !dbg !325

127:                                              ; preds = %120
  %128 = lshr i32 %122, 20, !dbg !325
  %129 = add nsw i32 %124, %128, !dbg !325
  %130 = and i32 %122, 1048575, !dbg !325
  %131 = or disjoint i32 %130, 1072693248, !dbg !325
  %132 = tail call double @llvm.nvvm.lohi.i2d(i32 %123, i32 %131) #17, !dbg !325
  %133 = icmp samesign ugt i32 %131, 1073127582, !dbg !325
  %134 = tail call i32 @llvm.nvvm.d2i.lo(double %132) #17
  %135 = tail call i32 @llvm.nvvm.d2i.hi(double %132) #17
  %136 = add i32 %135, -1048576
  %137 = tail call double @llvm.nvvm.lohi.i2d(i32 %134, i32 %136) #17
  %138 = select i1 %133, double %137, double %132, !dbg !325
  %139 = zext i1 %133 to i32, !dbg !325
  %140 = add nsw i32 %129, %139, !dbg !325
  %141 = fadd double %138, -1.000000e+00, !dbg !325
  %142 = fadd double %138, 1.000000e+00, !dbg !325
  %143 = tail call double @llvm.nvvm.rcp.approx.ftz.d(double %142) #17, !dbg !325
  %144 = fneg double %142, !dbg !325
  %145 = tail call double @llvm.fma.f64(double %144, double %143, double 1.000000e+00), !dbg !325
  %146 = tail call double @llvm.fma.f64(double %145, double %145, double %145), !dbg !325
  %147 = tail call double @llvm.fma.f64(double %146, double %143, double %143), !dbg !325
  %148 = fmul double %141, %147, !dbg !325
  %149 = fadd double %148, %148, !dbg !325
  %150 = fmul double %149, %149, !dbg !325
  %151 = tail call double @llvm.fma.f64(double %150, double 0x3EB1380B3AE80F1E, double 0x3ED0EE258B7A8B04), !dbg !325
  %152 = tail call double @llvm.fma.f64(double %151, double %150, double 0x3EF3B2669F02676F), !dbg !325
  %153 = tail call double @llvm.fma.f64(double %152, double %150, double 0x3F1745CBA9AB0956), !dbg !325
  %154 = tail call double @llvm.fma.f64(double %153, double %150, double 0x3F3C71C72D1B5154), !dbg !325
  %155 = tail call double @llvm.fma.f64(double %154, double %150, double 0x3F624924923BE72D), !dbg !325
  %156 = tail call double @llvm.fma.f64(double %155, double %150, double 0x3F8999999999A3C4), !dbg !325
  %157 = tail call double @llvm.fma.f64(double %156, double %150, double 0x3FB5555555555554), !dbg !325
  %158 = fsub double %141, %149, !dbg !325
  %159 = fmul double %158, 2.000000e+00, !dbg !325
  %160 = fneg double %149, !dbg !325
  %161 = tail call double @llvm.fma.f64(double %160, double %141, double %159), !dbg !325
  %162 = fmul double %147, %161, !dbg !325
  %163 = fmul double %150, %157, !dbg !325
  %164 = tail call double @llvm.fma.f64(double %163, double %149, double %162), !dbg !325
  %165 = xor i32 %140, -2147483648, !dbg !325
  %166 = tail call double @llvm.nvvm.lohi.i2d(i32 %165, i32 1127219200) #17, !dbg !325
  %167 = tail call double @llvm.nvvm.lohi.i2d(i32 -2147483648, i32 1127219200) #17, !dbg !325
  %168 = fsub double %166, %167, !dbg !325
  %169 = tail call double @llvm.fma.f64(double %168, double 0x3FE62E42FEFA39EF, double %149), !dbg !325
  %170 = fneg double %168, !dbg !325
  %171 = tail call double @llvm.fma.f64(double %170, double 0x3FE62E42FEFA39EF, double %169), !dbg !325
  %172 = fsub double %171, %149, !dbg !325
  %173 = fsub double %164, %172, !dbg !325
  %174 = tail call double @llvm.fma.f64(double %168, double 0x3C7ABC9E3B39803F, double %173), !dbg !325
  %175 = fadd double %169, %174, !dbg !325
  br label %182, !dbg !325

176:                                              ; preds = %120
  %177 = tail call double @llvm.fma.f64(double %121, double 0x7FF0000000000000, double 0x7FF0000000000000), !dbg !325
  %178 = tail call i32 @llvm.nvvm.d2i.hi(double %121) #17, !dbg !325
  %179 = and i32 %178, 2147483647, !dbg !325
  %180 = icmp eq i32 %179, 0, !dbg !325
  %181 = select i1 %180, double 0xFFF0000000000000, double %177, !dbg !325
  br label %182, !dbg !325

182:                                              ; preds = %176, %127
  %183 = phi double [ %175, %127 ], [ %181, %176 ], !dbg !325
  %184 = and i32 %93, 2, !dbg !322
  %185 = icmp eq i32 %184, 0, !dbg !322
  %186 = icmp eq i32 %95, 0, !dbg !322
  %187 = select i1 %186, double 0x3DE5DB65F9785EBA, double 0xBDA8FF8320FD8164, !dbg !322
  %188 = tail call double @llvm.nvvm.mul.rn.d(double %94, double %94) #17, !dbg !322
  %189 = tail call double @llvm.fma.f64(double %187, double %188, double %101), !dbg !322
  %190 = tail call double @llvm.fma.f64(double %189, double %188, double %103), !dbg !322
  %191 = tail call double @llvm.fma.f64(double %190, double %188, double %105), !dbg !322
  %192 = tail call double @llvm.fma.f64(double %191, double %188, double %107), !dbg !322
  %193 = tail call double @llvm.fma.f64(double %192, double %188, double %109), !dbg !322
  %194 = tail call double @llvm.fma.f64(double %193, double %188, double %112), !dbg !322
  %195 = tail call double @llvm.fma.f64(double %194, double %94, double %94), !dbg !322
  %196 = tail call double @llvm.fma.f64(double %194, double %188, double 1.000000e+00), !dbg !322
  %197 = select i1 %186, double %195, double %196, !dbg !322
  %198 = fsub double 0.000000e+00, %197, !dbg !322
  %199 = select i1 %185, double %197, double %198, !dbg !322
  %200 = fmul contract double %183, -2.000000e+00, !dbg !327
  %201 = tail call noundef double @llvm.sqrt.f64(double %200), !dbg !328
  %202 = fmul contract double %199, %201, !dbg !330
  %203 = fmul contract double %202, 5.000000e+00, !dbg !331
  %204 = fadd contract double %51, %203, !dbg !332
  %cusan_ptrInt490 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !333
  %cusan_isInvalidPtr491 = icmp uge i64 %cusan_ptrInt490, -9223372036854775808, !dbg !333
  %cusan_rawPtrInt492 = and i64 %cusan_ptrInt490, -1152780767118491649, !dbg !333
  %cusan_rawPtr493 = inttoptr i64 %cusan_rawPtrInt492 to ptr, !dbg !333
  store double %204, ptr %cusan_rawPtr493, align 8, !dbg !333, !tbaa !50
  %cusan_ptrInt494 = ptrtoint ptr %46 to i64, !dbg !334
  %cusan_isInvalidPtr495 = icmp uge i64 %cusan_ptrInt494, -9223372036854775808, !dbg !334
  %cusan_rawPtrInt496 = and i64 %cusan_ptrInt494, -1152780767118491649, !dbg !334
  %cusan_rawPtr497 = inttoptr i64 %cusan_rawPtrInt496 to ptr, !dbg !334
  %205 = load double, ptr %cusan_rawPtr497, align 8, !dbg !334, !tbaa !50
  %206 = fadd contract double %205, -2.000000e+00, !dbg !335
  %207 = mul nsw i32 %62, 1103515245, !dbg !336
  %208 = add nsw i32 %207, 12345, !dbg !339
  %209 = srem i32 %208, 2147483647, !dbg !340
  %210 = sitofp i32 %209 to double, !dbg !341
  %211 = fdiv contract double %210, 0x41DFFFFFFFC00000, !dbg !342
  %212 = tail call noundef double @llvm.nvvm.fabs.f64(double %211), !dbg !343
  %213 = mul nsw i32 %209, 1103515245, !dbg !345
  %214 = add nsw i32 %213, 12345, !dbg !347
  %215 = srem i32 %214, 2147483647, !dbg !348
  %cusan_ptrInt498 = ptrtoint ptr %cusan_newGEP97 to i64, !dbg !349
  %cusan_isInvalidPtr499 = icmp uge i64 %cusan_ptrInt498, -9223372036854775808, !dbg !349
  %cusan_rawPtrInt500 = and i64 %cusan_ptrInt498, -1152780767118491649, !dbg !349
  %cusan_rawPtr501 = inttoptr i64 %cusan_rawPtrInt500 to ptr, !dbg !349
  store i32 %215, ptr %cusan_rawPtr501, align 4, !dbg !349, !tbaa !19
  %216 = sitofp i32 %215 to double, !dbg !350
  %217 = fdiv contract double %216, 0x41DFFFFFFFC00000, !dbg !351
  %218 = tail call noundef double @llvm.nvvm.fabs.f64(double %217), !dbg !352
  %219 = fmul contract double %218, 0x401921FB54442D18, !dbg !354
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %31), !dbg !355, !origUse1 !357
  %220 = tail call i32 @llvm.nvvm.d2i.lo(double %219) #17, !dbg !355
  %221 = tail call i32 @llvm.nvvm.d2i.hi(double %219) #17, !dbg !355
  %222 = and i32 %221, 2147483647, !dbg !355
  %223 = icmp eq i32 %222, 2146435072, !dbg !355
  %224 = icmp eq i32 %220, 0, !dbg !355
  %225 = select i1 %223, i1 %224, i1 false, !dbg !355
  br i1 %225, label %226, label %228, !dbg !355

226:                                              ; preds = %182
  %227 = tail call double @llvm.nvvm.mul.rn.d(double %219, double 0.000000e+00) #17, !dbg !355
  br label %245, !dbg !355

228:                                              ; preds = %182
  %229 = fmul double %219, 0x3FE45F306DC9C883, !dbg !355
  %230 = tail call i32 @llvm.nvvm.d2i.rn(double %229) #17, !dbg !355
  %cusan_ptrInt502 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !355
  %cusan_isInvalidPtr503 = icmp uge i64 %cusan_ptrInt502, -9223372036854775808, !dbg !355
  %cusan_rawPtrInt504 = and i64 %cusan_ptrInt502, -1152780767118491649, !dbg !355
  %cusan_rawPtr505 = inttoptr i64 %cusan_rawPtrInt504 to ptr, !dbg !355
  %cusan_isLocalShifted506 = lshr i64 %cusan_ptrInt502, 47, !dbg !355
  %cusan_isLocal507 = and i64 %cusan_isLocalShifted506, 1, !dbg !355
  %cusan_dynOff508 = mul i64 %cusan_isLocal507, 7, !dbg !355
  %cusan_dynOff509 = add i64 %cusan_dynOff508, 41, !dbg !355
  %cusan_ptrEpoch510 = lshr i64 %cusan_ptrInt502, 54, !dbg !355
  %cusan_ptrEpochCast511 = trunc i64 %cusan_ptrEpoch510 to i8, !dbg !355
  %cusan_isEpochInvalid512 = icmp ugt i8 %cusan_ptrEpochCast511, %cusan_epochRem, !dbg !355
  %cusan_isLocali1513 = trunc i64 %cusan_isLocal507 to i1, !dbg !355
  %cusan_isEpochInvalidOrPtr514 = and i1 %cusan_isEpochInvalid512, %cusan_isLocali1513, !dbg !355
  %cusan_tagPart515 = lshr i64 %cusan_ptrInt502, %cusan_dynOff509, !dbg !355
  %cusan_tag516 = and i64 %cusan_tagPart515, 63, !dbg !355
  %cusan_alignMask517 = shl i64 8, %cusan_tag516, !dbg !355
  %cusan_alignMask518 = sub i64 %cusan_alignMask517, 1, !dbg !355
  %cusan_alignMask519 = xor i64 %cusan_alignMask518, -1, !dbg !355
  %cusan_alignedPtrInt520 = and i64 %cusan_rawPtrInt504, %cusan_alignMask519, !dbg !355
  %cusan_alignedPtr521 = inttoptr i64 %cusan_alignedPtrInt520 to ptr, !dbg !355
  %cusan_exactSize522 = load i64, ptr %cusan_alignedPtr521, align 8, !dbg !355
  %cusan_bound523 = add i64 %cusan_rawPtrInt504, 4, !dbg !355
  %cusan_sizeBound524 = add i64 %cusan_alignedPtrInt520, %cusan_exactSize522, !dbg !355
  %cusan_isInvalid525 = icmp ugt i64 %cusan_bound523, %cusan_sizeBound524, !dbg !355
  %cusan_accessOff526 = sub i64 %cusan_rawPtrInt504, %cusan_alignedPtrInt520, !dbg !355
  %cusan_isInvalidLeft527 = icmp slt i64 %cusan_accessOff526, 8, !dbg !355
  %cusan_isInvalid528 = or i1 %cusan_isInvalid525, %cusan_isInvalidLeft527, !dbg !355
  %cusan_isInvalidFinal529 = or i1 %cusan_isInvalid528, %cusan_isInvalidPtr503, !dbg !355
  %cusan_isInvalidOrEpoch530 = or i1 %cusan_isInvalidFinal529, %cusan_isEpochInvalidOrPtr514, !dbg !355
  br i1 %cusan_isInvalidOrEpoch530, label %cusan_warn531, label %mem.cont532, !dbg !355, !prof !18

mem.cont532:                                      ; preds = %cusan_warn531, %228
  store i32 %230, ptr %cusan_rawPtr505, align 4, !dbg !355, !origUse1 !357, !cusan_instrumented !13
  %231 = sitofp i32 %230 to double, !dbg !355
  %232 = fneg double %231, !dbg !355
  %233 = tail call double @llvm.fma.f64(double %232, double 0x3FF921FB54442D18, double %219), !dbg !355
  %234 = tail call double @llvm.fma.f64(double %232, double 0x3C91A62633145C00, double %233), !dbg !355
  %235 = tail call double @llvm.fma.f64(double %232, double 0x397B839A252049C0, double %234), !dbg !355
  %236 = tail call double @llvm.nvvm.fabs.f64(double %219), !dbg !355
  %237 = fcmp ult double %236, 0x41E0000000000000, !dbg !355
  br i1 %237, label %241, label %238, !dbg !355

238:                                              ; preds = %mem.cont532
  %239 = call fastcc double @__internal_trig_reduction_slowpathd(double %219, ptr %cusan_allocaTaggedShiftedPtr) #17, !dbg !355, !origUse1 !357
  %cusan_ptrInt533 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !355
  %cusan_isInvalidPtr534 = icmp uge i64 %cusan_ptrInt533, -9223372036854775808, !dbg !355
  %cusan_rawPtrInt535 = and i64 %cusan_ptrInt533, -1152780767118491649, !dbg !355
  %cusan_rawPtr536 = inttoptr i64 %cusan_rawPtrInt535 to ptr, !dbg !355
  %240 = load i32, ptr %cusan_rawPtr536, align 4, !dbg !355, !origUse0 !357
  br label %241, !dbg !355

241:                                              ; preds = %238, %mem.cont532
  %242 = phi i32 [ %240, %238 ], [ %230, %mem.cont532 ], !dbg !355
  %243 = phi double [ %239, %238 ], [ %235, %mem.cont532 ], !dbg !355
  %244 = add nsw i32 %242, 1, !dbg !355
  br label %245, !dbg !355

245:                                              ; preds = %241, %226
  %246 = phi i32 [ 1, %226 ], [ %244, %241 ], !dbg !355
  %247 = phi double [ %227, %226 ], [ %243, %241 ], !dbg !355
  %248 = and i32 %246, 1, !dbg !355
  %249 = shl nuw nsw i32 %248, 3, !dbg !355
  %250 = zext nneg i32 %249 to i64, !dbg !355
  %251 = getelementptr inbounds nuw double, ptr addrspace(1) @__cudart_sin_cos_coeffs, i64 %250, !dbg !355
  %252 = getelementptr inbounds nuw i8, ptr addrspace(1) %251, i64 8, !dbg !355
  %cusan_lowerV537 = ptrtoint ptr addrspace(1) %252 to i64, !dbg !355
  %253 = add i64 %cusan_lowerV537, 8, !dbg !355
  %cusan_isInvalidRight538 = icmp ugt i64 %253, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), i64 128), !dbg !355
  %cusan_accessOff539 = sub i64 %cusan_lowerV537, ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), !dbg !355
  %cusan_isInvalidLeft540 = icmp slt i64 %cusan_accessOff539, 0, !dbg !355
  %cusan_isInvalid541 = or i1 %cusan_isInvalidRight538, %cusan_isInvalidLeft540, !dbg !355
  br i1 %cusan_isInvalid541, label %cusan_warn542, label %mem.cont543, !dbg !355, !prof !18

mem.cont543:                                      ; preds = %cusan_warn542, %245
  %254 = load double, ptr addrspace(1) %252, align 8, !dbg !355
  %255 = getelementptr inbounds nuw i8, ptr addrspace(1) %251, i64 16, !dbg !355
  %256 = load double, ptr addrspace(1) %255, align 8, !dbg !355
  %257 = getelementptr inbounds nuw i8, ptr addrspace(1) %251, i64 24, !dbg !355
  %258 = load double, ptr addrspace(1) %257, align 8, !dbg !355
  %259 = getelementptr inbounds nuw i8, ptr addrspace(1) %251, i64 32, !dbg !355
  %260 = load double, ptr addrspace(1) %259, align 8, !dbg !355
  %261 = getelementptr inbounds nuw i8, ptr addrspace(1) %251, i64 40, !dbg !355
  %262 = load double, ptr addrspace(1) %261, align 8, !dbg !355
  %263 = getelementptr inbounds nuw i8, ptr addrspace(1) %251, i64 48, !dbg !355
  %cusan_lowerV544 = ptrtoint ptr addrspace(1) %263 to i64, !dbg !355
  %264 = add i64 %cusan_lowerV544, 8, !dbg !355
  %cusan_isInvalidRight545 = icmp ugt i64 %264, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), i64 128), !dbg !355
  %cusan_accessOff546 = sub i64 %cusan_lowerV544, ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_sin_cos_coeffs to ptr) to i64), !dbg !355
  %cusan_isInvalidLeft547 = icmp slt i64 %cusan_accessOff546, 0, !dbg !355
  %cusan_isInvalid548 = or i1 %cusan_isInvalidRight545, %cusan_isInvalidLeft547, !dbg !355
  br i1 %cusan_isInvalid548, label %cusan_warn549, label %mem.cont550, !dbg !355, !prof !18

mem.cont550:                                      ; preds = %cusan_warn549, %mem.cont543
  %265 = load double, ptr addrspace(1) %263, align 8, !dbg !355
  store volatile i64 0, ptr %31, align 8, !dbg !355
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %31), !dbg !355, !origUse1 !357
  %266 = tail call i32 @llvm.nvvm.d2i.hi(double %212) #17, !dbg !358
  %267 = tail call i32 @llvm.nvvm.d2i.lo(double %212) #17, !dbg !358
  %268 = icmp slt i32 %266, 1048576, !dbg !358
  br i1 %268, label %269, label %273, !dbg !358

269:                                              ; preds = %mem.cont550
  %270 = fmul double %212, 0x4350000000000000
  %271 = tail call i32 @llvm.nvvm.d2i.hi(double %270) #17
  %272 = tail call i32 @llvm.nvvm.d2i.lo(double %270) #17
  br label %273, !dbg !358

273:                                              ; preds = %269, %mem.cont550
  %274 = phi double [ %270, %269 ], [ %212, %mem.cont550 ], !dbg !358
  %275 = phi i32 [ %271, %269 ], [ %266, %mem.cont550 ], !dbg !358
  %276 = phi i32 [ %272, %269 ], [ %267, %mem.cont550 ], !dbg !358
  %277 = phi i32 [ -1077, %269 ], [ -1023, %mem.cont550 ], !dbg !358
  %278 = add i32 %275, -1, !dbg !358
  %279 = icmp ult i32 %278, 2146435071, !dbg !358
  br i1 %279, label %280, label %329, !dbg !358

280:                                              ; preds = %273
  %281 = lshr i32 %275, 20, !dbg !358
  %282 = add nsw i32 %277, %281, !dbg !358
  %283 = and i32 %275, 1048575, !dbg !358
  %284 = or disjoint i32 %283, 1072693248, !dbg !358
  %285 = tail call double @llvm.nvvm.lohi.i2d(i32 %276, i32 %284) #17, !dbg !358
  %286 = icmp samesign ugt i32 %284, 1073127582, !dbg !358
  %287 = tail call i32 @llvm.nvvm.d2i.lo(double %285) #17
  %288 = tail call i32 @llvm.nvvm.d2i.hi(double %285) #17
  %289 = add i32 %288, -1048576
  %290 = tail call double @llvm.nvvm.lohi.i2d(i32 %287, i32 %289) #17
  %291 = select i1 %286, double %290, double %285, !dbg !358
  %292 = zext i1 %286 to i32, !dbg !358
  %293 = add nsw i32 %282, %292, !dbg !358
  %294 = fadd double %291, -1.000000e+00, !dbg !358
  %295 = fadd double %291, 1.000000e+00, !dbg !358
  %296 = tail call double @llvm.nvvm.rcp.approx.ftz.d(double %295) #17, !dbg !358
  %297 = fneg double %295, !dbg !358
  %298 = tail call double @llvm.fma.f64(double %297, double %296, double 1.000000e+00), !dbg !358
  %299 = tail call double @llvm.fma.f64(double %298, double %298, double %298), !dbg !358
  %300 = tail call double @llvm.fma.f64(double %299, double %296, double %296), !dbg !358
  %301 = fmul double %294, %300, !dbg !358
  %302 = fadd double %301, %301, !dbg !358
  %303 = fmul double %302, %302, !dbg !358
  %304 = tail call double @llvm.fma.f64(double %303, double 0x3EB1380B3AE80F1E, double 0x3ED0EE258B7A8B04), !dbg !358
  %305 = tail call double @llvm.fma.f64(double %304, double %303, double 0x3EF3B2669F02676F), !dbg !358
  %306 = tail call double @llvm.fma.f64(double %305, double %303, double 0x3F1745CBA9AB0956), !dbg !358
  %307 = tail call double @llvm.fma.f64(double %306, double %303, double 0x3F3C71C72D1B5154), !dbg !358
  %308 = tail call double @llvm.fma.f64(double %307, double %303, double 0x3F624924923BE72D), !dbg !358
  %309 = tail call double @llvm.fma.f64(double %308, double %303, double 0x3F8999999999A3C4), !dbg !358
  %310 = tail call double @llvm.fma.f64(double %309, double %303, double 0x3FB5555555555554), !dbg !358
  %311 = fsub double %294, %302, !dbg !358
  %312 = fmul double %311, 2.000000e+00, !dbg !358
  %313 = fneg double %302, !dbg !358
  %314 = tail call double @llvm.fma.f64(double %313, double %294, double %312), !dbg !358
  %315 = fmul double %300, %314, !dbg !358
  %316 = fmul double %303, %310, !dbg !358
  %317 = tail call double @llvm.fma.f64(double %316, double %302, double %315), !dbg !358
  %318 = xor i32 %293, -2147483648, !dbg !358
  %319 = tail call double @llvm.nvvm.lohi.i2d(i32 %318, i32 1127219200) #17, !dbg !358
  %320 = tail call double @llvm.nvvm.lohi.i2d(i32 -2147483648, i32 1127219200) #17, !dbg !358
  %321 = fsub double %319, %320, !dbg !358
  %322 = tail call double @llvm.fma.f64(double %321, double 0x3FE62E42FEFA39EF, double %302), !dbg !358
  %323 = fneg double %321, !dbg !358
  %324 = tail call double @llvm.fma.f64(double %323, double 0x3FE62E42FEFA39EF, double %322), !dbg !358
  %325 = fsub double %324, %302, !dbg !358
  %326 = fsub double %317, %325, !dbg !358
  %327 = tail call double @llvm.fma.f64(double %321, double 0x3C7ABC9E3B39803F, double %326), !dbg !358
  %328 = fadd double %322, %327, !dbg !358
  br label %335, !dbg !358

329:                                              ; preds = %273
  %330 = tail call double @llvm.fma.f64(double %274, double 0x7FF0000000000000, double 0x7FF0000000000000), !dbg !358
  %331 = tail call i32 @llvm.nvvm.d2i.hi(double %274) #17, !dbg !358
  %332 = and i32 %331, 2147483647, !dbg !358
  %333 = icmp eq i32 %332, 0, !dbg !358
  %334 = select i1 %333, double 0xFFF0000000000000, double %330, !dbg !358
  br label %335, !dbg !358

335:                                              ; preds = %329, %280
  %336 = phi double [ %328, %280 ], [ %334, %329 ], !dbg !358
  %337 = and i32 %246, 2, !dbg !355
  %338 = icmp eq i32 %337, 0, !dbg !355
  %339 = icmp eq i32 %248, 0, !dbg !355
  %340 = select i1 %339, double 0x3DE5DB65F9785EBA, double 0xBDA8FF8320FD8164, !dbg !355
  %341 = tail call double @llvm.nvvm.mul.rn.d(double %247, double %247) #17, !dbg !355
  %342 = tail call double @llvm.fma.f64(double %340, double %341, double %254), !dbg !355
  %343 = tail call double @llvm.fma.f64(double %342, double %341, double %256), !dbg !355
  %344 = tail call double @llvm.fma.f64(double %343, double %341, double %258), !dbg !355
  %345 = tail call double @llvm.fma.f64(double %344, double %341, double %260), !dbg !355
  %346 = tail call double @llvm.fma.f64(double %345, double %341, double %262), !dbg !355
  %347 = tail call double @llvm.fma.f64(double %346, double %341, double %265), !dbg !355
  %348 = tail call double @llvm.fma.f64(double %347, double %247, double %247), !dbg !355
  %349 = tail call double @llvm.fma.f64(double %347, double %341, double 1.000000e+00), !dbg !355
  %350 = select i1 %339, double %348, double %349, !dbg !355
  %351 = fsub double 0.000000e+00, %350, !dbg !355
  %352 = select i1 %338, double %350, double %351, !dbg !355
  %353 = fmul contract double %336, -2.000000e+00, !dbg !360
  %354 = tail call noundef double @llvm.sqrt.f64(double %353), !dbg !361
  %355 = fmul contract double %352, %354, !dbg !363
  %356 = fmul contract double %355, 2.000000e+00, !dbg !364
  %357 = fadd contract double %206, %356, !dbg !365
  %cusan_ptrInt551 = ptrtoint ptr %cusan_newGEP65 to i64, !dbg !366
  %cusan_isInvalidPtr552 = icmp uge i64 %cusan_ptrInt551, -9223372036854775808, !dbg !366
  %cusan_rawPtrInt553 = and i64 %cusan_ptrInt551, -1152780767118491649, !dbg !366
  %cusan_rawPtr554 = inttoptr i64 %cusan_rawPtrInt553 to ptr, !dbg !366
  store double %357, ptr %cusan_rawPtr554, align 8, !dbg !366, !tbaa !50
  br label %358, !dbg !367

358:                                              ; preds = %335, %19
  tail call void @llvm.nvvm.barrier0(), !dbg !368
  br i1 %38, label %359, label %463, !dbg !369

359:                                              ; preds = %358
  %360 = icmp sgt i32 %12, 0, !dbg !370
  br i1 %360, label %361, label %.loopexit10, !dbg !371

361:                                              ; preds = %359
  %362 = sext i32 %37 to i64
  %363 = getelementptr inbounds double, ptr %0, i64 %362
  %cusan_origPtrInt98 = ptrtoint ptr %0 to i64
  %cusan_gepPtrInt99 = ptrtoint ptr %363 to i64
  %cusan_isLocalShifted100 = lshr i64 %cusan_origPtrInt98, 47
  %cusan_isLocal101 = and i64 %cusan_isLocalShifted100, 1
  %cusan_dynOff102 = mul i64 %cusan_isLocal101, 7
  %cusan_dynOff103 = add i64 %cusan_dynOff102, 41
  %cusan_tagPart104 = lshr i64 %cusan_origPtrInt98, %cusan_dynOff103
  %cusan_tag105 = and i64 %cusan_tagPart104, 63
  %cusan_shiftBaseSize106 = add i64 %cusan_tag105, 3
  %cusan_leastBits107 = xor i64 %cusan_origPtrInt98, %cusan_gepPtrInt99
  %cusan_isInvalid108 = lshr i64 %cusan_leastBits107, %cusan_shiftBaseSize106
  %cusan_isInvalidCmp109 = icmp ugt i64 %cusan_isInvalid108, 0
  %cusan_isInvalidZExt110 = zext i1 %cusan_isInvalidCmp109 to i64
  %cusan_isInvalidShifted111 = shl i64 %cusan_isInvalidZExt110, 63
  %cusan_newGEPInt112 = or i64 %cusan_gepPtrInt99, %cusan_isInvalidShifted111
  %cusan_newGEP113 = inttoptr i64 %cusan_newGEPInt112 to ptr
  %cusan_ptrInt555 = ptrtoint ptr %cusan_newGEP113 to i64
  %cusan_isInvalidPtr556 = icmp uge i64 %cusan_ptrInt555, -9223372036854775808
  %cusan_rawPtrInt557 = and i64 %cusan_ptrInt555, -1152780767118491649
  %cusan_rawPtr558 = inttoptr i64 %cusan_rawPtrInt557 to ptr
  %cusan_isLocalShifted559 = lshr i64 %cusan_ptrInt555, 47
  %cusan_isLocal560 = and i64 %cusan_isLocalShifted559, 1
  %cusan_dynOff561 = mul i64 %cusan_isLocal560, 7
  %cusan_dynOff562 = add i64 %cusan_dynOff561, 41
  %cusan_ptrEpoch563 = lshr i64 %cusan_ptrInt555, 54
  %cusan_ptrEpochCast564 = trunc i64 %cusan_ptrEpoch563 to i8
  %cusan_isEpochInvalid565 = icmp ugt i8 %cusan_ptrEpochCast564, %cusan_epochRem
  %cusan_isLocali1566 = trunc i64 %cusan_isLocal560 to i1
  %cusan_isEpochInvalidOrPtr567 = and i1 %cusan_isEpochInvalid565, %cusan_isLocali1566
  %cusan_tagPart568 = lshr i64 %cusan_ptrInt555, %cusan_dynOff562
  %cusan_tag569 = and i64 %cusan_tagPart568, 63
  %cusan_alignMask570 = shl i64 8, %cusan_tag569
  %cusan_alignMask571 = sub i64 %cusan_alignMask570, 1
  %cusan_alignMask572 = xor i64 %cusan_alignMask571, -1
  %cusan_alignedPtrInt573 = and i64 %cusan_rawPtrInt557, %cusan_alignMask572
  %cusan_alignedPtr574 = inttoptr i64 %cusan_alignedPtrInt573 to ptr
  %cusan_exactSize575 = load i64, ptr %cusan_alignedPtr574, align 8
  %cusan_bound576 = add i64 %cusan_rawPtrInt557, 8
  %cusan_sizeBound577 = add i64 %cusan_alignedPtrInt573, %cusan_exactSize575
  %cusan_isInvalid578 = icmp ugt i64 %cusan_bound576, %cusan_sizeBound577
  %cusan_accessOff579 = sub i64 %cusan_rawPtrInt557, %cusan_alignedPtrInt573
  %cusan_isInvalidLeft580 = icmp slt i64 %cusan_accessOff579, 8
  %cusan_isInvalid581 = or i1 %cusan_isInvalid578, %cusan_isInvalidLeft580
  %cusan_isInvalidFinal582 = or i1 %cusan_isInvalid581, %cusan_isInvalidPtr556
  %cusan_isInvalidOrEpoch583 = or i1 %cusan_isInvalidFinal582, %cusan_isEpochInvalidOrPtr567
  br i1 %cusan_isInvalidOrEpoch583, label %cusan_warn584, label %mem.cont585, !prof !18

mem.cont585:                                      ; preds = %cusan_warn584, %361
  %364 = load double, ptr %cusan_rawPtr558, align 8, !tbaa !50, !cusan_instrumented !13
  %365 = fptosi double %364 to i32
  %366 = getelementptr inbounds double, ptr %1, i64 %362
  %cusan_origPtrInt114 = ptrtoint ptr %1 to i64
  %cusan_gepPtrInt115 = ptrtoint ptr %366 to i64
  %cusan_isLocalShifted116 = lshr i64 %cusan_origPtrInt114, 47
  %cusan_isLocal117 = and i64 %cusan_isLocalShifted116, 1
  %cusan_dynOff118 = mul i64 %cusan_isLocal117, 7
  %cusan_dynOff119 = add i64 %cusan_dynOff118, 41
  %cusan_tagPart120 = lshr i64 %cusan_origPtrInt114, %cusan_dynOff119
  %cusan_tag121 = and i64 %cusan_tagPart120, 63
  %cusan_shiftBaseSize122 = add i64 %cusan_tag121, 3
  %cusan_leastBits123 = xor i64 %cusan_origPtrInt114, %cusan_gepPtrInt115
  %cusan_isInvalid124 = lshr i64 %cusan_leastBits123, %cusan_shiftBaseSize122
  %cusan_isInvalidCmp125 = icmp ugt i64 %cusan_isInvalid124, 0
  %cusan_isInvalidZExt126 = zext i1 %cusan_isInvalidCmp125 to i64
  %cusan_isInvalidShifted127 = shl i64 %cusan_isInvalidZExt126, 63
  %cusan_newGEPInt128 = or i64 %cusan_gepPtrInt115, %cusan_isInvalidShifted127
  %cusan_newGEP129 = inttoptr i64 %cusan_newGEPInt128 to ptr
  %cusan_ptrInt586 = ptrtoint ptr %cusan_newGEP129 to i64
  %cusan_isInvalidPtr587 = icmp uge i64 %cusan_ptrInt586, -9223372036854775808
  %cusan_rawPtrInt588 = and i64 %cusan_ptrInt586, -1152780767118491649
  %cusan_rawPtr589 = inttoptr i64 %cusan_rawPtrInt588 to ptr
  %cusan_isLocalShifted590 = lshr i64 %cusan_ptrInt586, 47
  %cusan_isLocal591 = and i64 %cusan_isLocalShifted590, 1
  %cusan_dynOff592 = mul i64 %cusan_isLocal591, 7
  %cusan_dynOff593 = add i64 %cusan_dynOff592, 41
  %cusan_ptrEpoch594 = lshr i64 %cusan_ptrInt586, 54
  %cusan_ptrEpochCast595 = trunc i64 %cusan_ptrEpoch594 to i8
  %cusan_isEpochInvalid596 = icmp ugt i8 %cusan_ptrEpochCast595, %cusan_epochRem
  %cusan_isLocali1597 = trunc i64 %cusan_isLocal591 to i1
  %cusan_isEpochInvalidOrPtr598 = and i1 %cusan_isEpochInvalid596, %cusan_isLocali1597
  %cusan_tagPart599 = lshr i64 %cusan_ptrInt586, %cusan_dynOff593
  %cusan_tag600 = and i64 %cusan_tagPart599, 63
  %cusan_alignMask601 = shl i64 8, %cusan_tag600
  %cusan_alignMask602 = sub i64 %cusan_alignMask601, 1
  %cusan_alignMask603 = xor i64 %cusan_alignMask602, -1
  %cusan_alignedPtrInt604 = and i64 %cusan_rawPtrInt588, %cusan_alignMask603
  %cusan_alignedPtr605 = inttoptr i64 %cusan_alignedPtrInt604 to ptr
  %cusan_exactSize606 = load i64, ptr %cusan_alignedPtr605, align 8
  %cusan_bound607 = add i64 %cusan_rawPtrInt588, 8
  %cusan_sizeBound608 = add i64 %cusan_alignedPtrInt604, %cusan_exactSize606
  %cusan_isInvalid609 = icmp ugt i64 %cusan_bound607, %cusan_sizeBound608
  %cusan_accessOff610 = sub i64 %cusan_rawPtrInt588, %cusan_alignedPtrInt604
  %cusan_isInvalidLeft611 = icmp slt i64 %cusan_accessOff610, 8
  %cusan_isInvalid612 = or i1 %cusan_isInvalid609, %cusan_isInvalidLeft611
  %cusan_isInvalidFinal613 = or i1 %cusan_isInvalid612, %cusan_isInvalidPtr587
  %cusan_isInvalidOrEpoch614 = or i1 %cusan_isInvalidFinal613, %cusan_isEpochInvalidOrPtr598
  br i1 %cusan_isInvalidOrEpoch614, label %cusan_warn615, label %mem.cont616, !prof !18

mem.cont616:                                      ; preds = %cusan_warn615, %mem.cont585
  %367 = load double, ptr %cusan_rawPtr589, align 8, !tbaa !50, !cusan_instrumented !13
  %368 = fptosi double %367 to i32
  %369 = mul nsw i32 %12, %37
  br label %370, !dbg !371

370:                                              ; preds = %mem.cont709, %mem.cont616
  %371 = phi i32 [ 0, %mem.cont616 ], [ %390, %mem.cont709 ]
  %372 = shl nuw nsw i32 %371, 1, !dbg !372
  %373 = zext nneg i32 %372 to i64, !dbg !373
  %374 = getelementptr inbounds nuw i32, ptr %6, i64 %373, !dbg !373
  %cusan_origPtrInt130 = ptrtoint ptr %6 to i64, !dbg !373
  %cusan_gepPtrInt131 = ptrtoint ptr %374 to i64, !dbg !373
  %cusan_isLocalShifted132 = lshr i64 %cusan_origPtrInt130, 47, !dbg !373
  %cusan_isLocal133 = and i64 %cusan_isLocalShifted132, 1, !dbg !373
  %cusan_dynOff134 = mul i64 %cusan_isLocal133, 7, !dbg !373
  %cusan_dynOff135 = add i64 %cusan_dynOff134, 41, !dbg !373
  %cusan_tagPart136 = lshr i64 %cusan_origPtrInt130, %cusan_dynOff135, !dbg !373
  %cusan_tag137 = and i64 %cusan_tagPart136, 63, !dbg !373
  %cusan_shiftBaseSize138 = add i64 %cusan_tag137, 3, !dbg !373
  %cusan_leastBits139 = xor i64 %cusan_origPtrInt130, %cusan_gepPtrInt131, !dbg !373
  %cusan_isInvalid140 = lshr i64 %cusan_leastBits139, %cusan_shiftBaseSize138, !dbg !373
  %cusan_isInvalidCmp141 = icmp ugt i64 %cusan_isInvalid140, 0, !dbg !373
  %cusan_isInvalidZExt142 = zext i1 %cusan_isInvalidCmp141 to i64, !dbg !373
  %cusan_isInvalidShifted143 = shl i64 %cusan_isInvalidZExt142, 63, !dbg !373
  %cusan_newGEPInt144 = or i64 %cusan_gepPtrInt131, %cusan_isInvalidShifted143, !dbg !373
  %cusan_newGEP145 = inttoptr i64 %cusan_newGEPInt144 to ptr, !dbg !373
  %375 = getelementptr inbounds nuw i8, ptr %374, i64 4, !dbg !373
  %cusan_origPtrInt146 = ptrtoint ptr %374 to i64, !dbg !373
  %cusan_gepPtrInt147 = ptrtoint ptr %375 to i64, !dbg !373
  %cusan_isLocalShifted148 = lshr i64 %cusan_origPtrInt146, 47, !dbg !373
  %cusan_isLocal149 = and i64 %cusan_isLocalShifted148, 1, !dbg !373
  %cusan_dynOff150 = mul i64 %cusan_isLocal149, 7, !dbg !373
  %cusan_dynOff151 = add i64 %cusan_dynOff150, 41, !dbg !373
  %cusan_tagPart152 = lshr i64 %cusan_origPtrInt146, %cusan_dynOff151, !dbg !373
  %cusan_tag153 = and i64 %cusan_tagPart152, 63, !dbg !373
  %cusan_shiftBaseSize154 = add i64 %cusan_tag153, 3, !dbg !373
  %cusan_leastBits155 = xor i64 %cusan_origPtrInt146, %cusan_gepPtrInt147, !dbg !373
  %cusan_isInvalid156 = lshr i64 %cusan_leastBits155, %cusan_shiftBaseSize154, !dbg !373
  %cusan_isInvalidCmp157 = icmp ugt i64 %cusan_isInvalid156, 0, !dbg !373
  %cusan_isInvalidZExt158 = zext i1 %cusan_isInvalidCmp157 to i64, !dbg !373
  %cusan_isInvalidShifted159 = shl i64 %cusan_isInvalidZExt158, 63, !dbg !373
  %cusan_newGEPInt160 = or i64 %cusan_gepPtrInt147, %cusan_isInvalidShifted159, !dbg !373
  %cusan_newGEP161 = inttoptr i64 %cusan_newGEPInt160 to ptr, !dbg !373
  %cusan_ptrInt617 = ptrtoint ptr %cusan_newGEP161 to i64, !dbg !373
  %cusan_isInvalidPtr618 = icmp uge i64 %cusan_ptrInt617, -9223372036854775808, !dbg !373
  %cusan_rawPtrInt619 = and i64 %cusan_ptrInt617, -1152780767118491649, !dbg !373
  %cusan_rawPtr620 = inttoptr i64 %cusan_rawPtrInt619 to ptr, !dbg !373
  %cusan_isLocalShifted621 = lshr i64 %cusan_ptrInt617, 47, !dbg !373
  %cusan_isLocal622 = and i64 %cusan_isLocalShifted621, 1, !dbg !373
  %cusan_dynOff623 = mul i64 %cusan_isLocal622, 7, !dbg !373
  %cusan_dynOff624 = add i64 %cusan_dynOff623, 41, !dbg !373
  %cusan_ptrEpoch625 = lshr i64 %cusan_ptrInt617, 54, !dbg !373
  %cusan_ptrEpochCast626 = trunc i64 %cusan_ptrEpoch625 to i8, !dbg !373
  %cusan_isEpochInvalid627 = icmp ugt i8 %cusan_ptrEpochCast626, %cusan_epochRem, !dbg !373
  %cusan_isLocali1628 = trunc i64 %cusan_isLocal622 to i1, !dbg !373
  %cusan_isEpochInvalidOrPtr629 = and i1 %cusan_isEpochInvalid627, %cusan_isLocali1628, !dbg !373
  %cusan_tagPart630 = lshr i64 %cusan_ptrInt617, %cusan_dynOff624, !dbg !373
  %cusan_tag631 = and i64 %cusan_tagPart630, 63, !dbg !373
  %cusan_alignMask632 = shl i64 8, %cusan_tag631, !dbg !373
  %cusan_alignMask633 = sub i64 %cusan_alignMask632, 1, !dbg !373
  %cusan_alignMask634 = xor i64 %cusan_alignMask633, -1, !dbg !373
  %cusan_alignedPtrInt635 = and i64 %cusan_rawPtrInt619, %cusan_alignMask634, !dbg !373
  %cusan_alignedPtr636 = inttoptr i64 %cusan_alignedPtrInt635 to ptr, !dbg !373
  %cusan_exactSize637 = load i64, ptr %cusan_alignedPtr636, align 8, !dbg !373
  %cusan_bound638 = add i64 %cusan_rawPtrInt619, 4, !dbg !373
  %cusan_sizeBound639 = add i64 %cusan_alignedPtrInt635, %cusan_exactSize637, !dbg !373
  %cusan_isInvalid640 = icmp ugt i64 %cusan_bound638, %cusan_sizeBound639, !dbg !373
  %cusan_accessOff641 = sub i64 %cusan_rawPtrInt619, %cusan_alignedPtrInt635, !dbg !373
  %cusan_isInvalidLeft642 = icmp slt i64 %cusan_accessOff641, 8, !dbg !373
  %cusan_isInvalid643 = or i1 %cusan_isInvalid640, %cusan_isInvalidLeft642, !dbg !373
  %cusan_isInvalidFinal644 = or i1 %cusan_isInvalid643, %cusan_isInvalidPtr618, !dbg !373
  %cusan_isInvalidOrEpoch645 = or i1 %cusan_isInvalidFinal644, %cusan_isEpochInvalidOrPtr629, !dbg !373
  br i1 %cusan_isInvalidOrEpoch645, label %cusan_warn646, label %mem.cont647, !dbg !373, !prof !18

mem.cont647:                                      ; preds = %cusan_warn646, %370
  %376 = load i32, ptr %cusan_rawPtr620, align 4, !dbg !373, !tbaa !19, !cusan_instrumented !13
  %377 = add i32 %376, %365, !dbg !374
  %cusan_ptrInt648 = ptrtoint ptr %cusan_newGEP145 to i64, !dbg !375
  %cusan_isInvalidPtr649 = icmp uge i64 %cusan_ptrInt648, -9223372036854775808, !dbg !375
  %cusan_rawPtrInt650 = and i64 %cusan_ptrInt648, -1152780767118491649, !dbg !375
  %cusan_rawPtr651 = inttoptr i64 %cusan_rawPtrInt650 to ptr, !dbg !375
  %cusan_isLocalShifted652 = lshr i64 %cusan_ptrInt648, 47, !dbg !375
  %cusan_isLocal653 = and i64 %cusan_isLocalShifted652, 1, !dbg !375
  %cusan_dynOff654 = mul i64 %cusan_isLocal653, 7, !dbg !375
  %cusan_dynOff655 = add i64 %cusan_dynOff654, 41, !dbg !375
  %cusan_ptrEpoch656 = lshr i64 %cusan_ptrInt648, 54, !dbg !375
  %cusan_ptrEpochCast657 = trunc i64 %cusan_ptrEpoch656 to i8, !dbg !375
  %cusan_isEpochInvalid658 = icmp ugt i8 %cusan_ptrEpochCast657, %cusan_epochRem, !dbg !375
  %cusan_isLocali1659 = trunc i64 %cusan_isLocal653 to i1, !dbg !375
  %cusan_isEpochInvalidOrPtr660 = and i1 %cusan_isEpochInvalid658, %cusan_isLocali1659, !dbg !375
  %cusan_tagPart661 = lshr i64 %cusan_ptrInt648, %cusan_dynOff655, !dbg !375
  %cusan_tag662 = and i64 %cusan_tagPart661, 63, !dbg !375
  %cusan_alignMask663 = shl i64 8, %cusan_tag662, !dbg !375
  %cusan_alignMask664 = sub i64 %cusan_alignMask663, 1, !dbg !375
  %cusan_alignMask665 = xor i64 %cusan_alignMask664, -1, !dbg !375
  %cusan_alignedPtrInt666 = and i64 %cusan_rawPtrInt650, %cusan_alignMask665, !dbg !375
  %cusan_alignedPtr667 = inttoptr i64 %cusan_alignedPtrInt666 to ptr, !dbg !375
  %cusan_exactSize668 = load i64, ptr %cusan_alignedPtr667, align 8, !dbg !375
  %cusan_bound669 = add i64 %cusan_rawPtrInt650, 4, !dbg !375
  %cusan_sizeBound670 = add i64 %cusan_alignedPtrInt666, %cusan_exactSize668, !dbg !375
  %cusan_isInvalid671 = icmp ugt i64 %cusan_bound669, %cusan_sizeBound670, !dbg !375
  %cusan_accessOff672 = sub i64 %cusan_rawPtrInt650, %cusan_alignedPtrInt666, !dbg !375
  %cusan_isInvalidLeft673 = icmp slt i64 %cusan_accessOff672, 8, !dbg !375
  %cusan_isInvalid674 = or i1 %cusan_isInvalid671, %cusan_isInvalidLeft673, !dbg !375
  %cusan_isInvalidFinal675 = or i1 %cusan_isInvalid674, %cusan_isInvalidPtr649, !dbg !375
  %cusan_isInvalidOrEpoch676 = or i1 %cusan_isInvalidFinal675, %cusan_isEpochInvalidOrPtr660, !dbg !375
  br i1 %cusan_isInvalidOrEpoch676, label %cusan_warn677, label %mem.cont678, !dbg !375, !prof !18

mem.cont678:                                      ; preds = %cusan_warn677, %mem.cont647
  %378 = load i32, ptr %cusan_rawPtr651, align 4, !dbg !375, !tbaa !19, !cusan_instrumented !13
  %379 = add i32 %378, %368, !dbg !376
  %380 = mul nsw i32 %377, %15, !dbg !377
  %381 = add i32 %379, %380, !dbg !378
  %382 = mul i32 %381, %16, !dbg !378
  %383 = add nsw i32 %382, %14, !dbg !379
  %384 = tail call noundef i32 @llvm.abs.i32(i32 %383, i1 false), !dbg !380
  %385 = add nsw i32 %371, %369, !dbg !383
  %386 = sext i32 %385 to i64, !dbg !384
  %387 = getelementptr inbounds i32, ptr %5, i64 %386, !dbg !384
  %cusan_origPtrInt162 = ptrtoint ptr %5 to i64, !dbg !385
  %cusan_gepPtrInt163 = ptrtoint ptr %387 to i64, !dbg !385
  %cusan_isLocalShifted164 = lshr i64 %cusan_origPtrInt162, 47, !dbg !385
  %cusan_isLocal165 = and i64 %cusan_isLocalShifted164, 1, !dbg !385
  %cusan_dynOff166 = mul i64 %cusan_isLocal165, 7, !dbg !385
  %cusan_dynOff167 = add i64 %cusan_dynOff166, 41, !dbg !385
  %cusan_tagPart168 = lshr i64 %cusan_origPtrInt162, %cusan_dynOff167, !dbg !385
  %cusan_tag169 = and i64 %cusan_tagPart168, 63, !dbg !385
  %cusan_shiftBaseSize170 = add i64 %cusan_tag169, 3, !dbg !385
  %cusan_leastBits171 = xor i64 %cusan_origPtrInt162, %cusan_gepPtrInt163, !dbg !385
  %cusan_isInvalid172 = lshr i64 %cusan_leastBits171, %cusan_shiftBaseSize170, !dbg !385
  %cusan_isInvalidCmp173 = icmp ugt i64 %cusan_isInvalid172, 0, !dbg !385
  %cusan_isInvalidZExt174 = zext i1 %cusan_isInvalidCmp173 to i64, !dbg !385
  %cusan_isInvalidShifted175 = shl i64 %cusan_isInvalidZExt174, 63, !dbg !385
  %cusan_newGEPInt176 = or i64 %cusan_gepPtrInt163, %cusan_isInvalidShifted175, !dbg !385
  %cusan_newGEP177 = inttoptr i64 %cusan_newGEPInt176 to ptr, !dbg !385
  %388 = icmp slt i32 %384, %13, !dbg !385
  %389 = select i1 %388, i32 %384, i32 0, !dbg !385
  %cusan_ptrInt679 = ptrtoint ptr %cusan_newGEP177 to i64, !dbg !386
  %cusan_isInvalidPtr680 = icmp uge i64 %cusan_ptrInt679, -9223372036854775808, !dbg !386
  %cusan_rawPtrInt681 = and i64 %cusan_ptrInt679, -1152780767118491649, !dbg !386
  %cusan_rawPtr682 = inttoptr i64 %cusan_rawPtrInt681 to ptr, !dbg !386
  %cusan_isLocalShifted683 = lshr i64 %cusan_ptrInt679, 47, !dbg !386
  %cusan_isLocal684 = and i64 %cusan_isLocalShifted683, 1, !dbg !386
  %cusan_dynOff685 = mul i64 %cusan_isLocal684, 7, !dbg !386
  %cusan_dynOff686 = add i64 %cusan_dynOff685, 41, !dbg !386
  %cusan_ptrEpoch687 = lshr i64 %cusan_ptrInt679, 54, !dbg !386
  %cusan_ptrEpochCast688 = trunc i64 %cusan_ptrEpoch687 to i8, !dbg !386
  %cusan_isEpochInvalid689 = icmp ugt i8 %cusan_ptrEpochCast688, %cusan_epochRem, !dbg !386
  %cusan_isLocali1690 = trunc i64 %cusan_isLocal684 to i1, !dbg !386
  %cusan_isEpochInvalidOrPtr691 = and i1 %cusan_isEpochInvalid689, %cusan_isLocali1690, !dbg !386
  %cusan_tagPart692 = lshr i64 %cusan_ptrInt679, %cusan_dynOff686, !dbg !386
  %cusan_tag693 = and i64 %cusan_tagPart692, 63, !dbg !386
  %cusan_alignMask694 = shl i64 8, %cusan_tag693, !dbg !386
  %cusan_alignMask695 = sub i64 %cusan_alignMask694, 1, !dbg !386
  %cusan_alignMask696 = xor i64 %cusan_alignMask695, -1, !dbg !386
  %cusan_alignedPtrInt697 = and i64 %cusan_rawPtrInt681, %cusan_alignMask696, !dbg !386
  %cusan_alignedPtr698 = inttoptr i64 %cusan_alignedPtrInt697 to ptr, !dbg !386
  %cusan_exactSize699 = load i64, ptr %cusan_alignedPtr698, align 8, !dbg !386
  %cusan_bound700 = add i64 %cusan_rawPtrInt681, 4, !dbg !386
  %cusan_sizeBound701 = add i64 %cusan_alignedPtrInt697, %cusan_exactSize699, !dbg !386
  %cusan_isInvalid702 = icmp ugt i64 %cusan_bound700, %cusan_sizeBound701, !dbg !386
  %cusan_accessOff703 = sub i64 %cusan_rawPtrInt681, %cusan_alignedPtrInt697, !dbg !386
  %cusan_isInvalidLeft704 = icmp slt i64 %cusan_accessOff703, 8, !dbg !386
  %cusan_isInvalid705 = or i1 %cusan_isInvalid702, %cusan_isInvalidLeft704, !dbg !386
  %cusan_isInvalidFinal706 = or i1 %cusan_isInvalid705, %cusan_isInvalidPtr680, !dbg !386
  %cusan_isInvalidOrEpoch707 = or i1 %cusan_isInvalidFinal706, %cusan_isEpochInvalidOrPtr691, !dbg !386
  br i1 %cusan_isInvalidOrEpoch707, label %cusan_warn708, label %mem.cont709, !dbg !386, !prof !18

mem.cont709:                                      ; preds = %cusan_warn708, %mem.cont678
  store i32 %389, ptr %cusan_rawPtr682, align 4, !dbg !386, !tbaa !19, !cusan_instrumented !13
  %390 = add nuw nsw i32 %371, 1, !dbg !387
  %391 = icmp eq i32 %390, %12, !dbg !370
  br i1 %391, label %.preheader9.preheader, label %370, !dbg !371, !llvm.loop !388

.preheader9.preheader:                            ; preds = %mem.cont709
  br label %.preheader9, !dbg !390

.preheader9:                                      ; preds = %.preheader9.preheader, %mem.cont771
  %392 = phi i32 [ %411, %mem.cont771 ], [ 0, %.preheader9.preheader ]
  %393 = phi double [ %410, %mem.cont771 ], [ 0.000000e+00, %.preheader9.preheader ]
  %394 = add nsw i32 %392, %369, !dbg !392
  %395 = sext i32 %394 to i64, !dbg !393
  %396 = getelementptr inbounds i32, ptr %5, i64 %395, !dbg !393
  %cusan_origPtrInt178 = ptrtoint ptr %5 to i64, !dbg !393
  %cusan_gepPtrInt179 = ptrtoint ptr %396 to i64, !dbg !393
  %cusan_isLocalShifted180 = lshr i64 %cusan_origPtrInt178, 47, !dbg !393
  %cusan_isLocal181 = and i64 %cusan_isLocalShifted180, 1, !dbg !393
  %cusan_dynOff182 = mul i64 %cusan_isLocal181, 7, !dbg !393
  %cusan_dynOff183 = add i64 %cusan_dynOff182, 41, !dbg !393
  %cusan_tagPart184 = lshr i64 %cusan_origPtrInt178, %cusan_dynOff183, !dbg !393
  %cusan_tag185 = and i64 %cusan_tagPart184, 63, !dbg !393
  %cusan_shiftBaseSize186 = add i64 %cusan_tag185, 3, !dbg !393
  %cusan_leastBits187 = xor i64 %cusan_origPtrInt178, %cusan_gepPtrInt179, !dbg !393
  %cusan_isInvalid188 = lshr i64 %cusan_leastBits187, %cusan_shiftBaseSize186, !dbg !393
  %cusan_isInvalidCmp189 = icmp ugt i64 %cusan_isInvalid188, 0, !dbg !393
  %cusan_isInvalidZExt190 = zext i1 %cusan_isInvalidCmp189 to i64, !dbg !393
  %cusan_isInvalidShifted191 = shl i64 %cusan_isInvalidZExt190, 63, !dbg !393
  %cusan_newGEPInt192 = or i64 %cusan_gepPtrInt179, %cusan_isInvalidShifted191, !dbg !393
  %cusan_newGEP193 = inttoptr i64 %cusan_newGEPInt192 to ptr, !dbg !393
  %cusan_ptrInt710 = ptrtoint ptr %cusan_newGEP193 to i64, !dbg !393
  %cusan_isInvalidPtr711 = icmp uge i64 %cusan_ptrInt710, -9223372036854775808, !dbg !393
  %cusan_rawPtrInt712 = and i64 %cusan_ptrInt710, -1152780767118491649, !dbg !393
  %cusan_rawPtr713 = inttoptr i64 %cusan_rawPtrInt712 to ptr, !dbg !393
  %cusan_isLocalShifted714 = lshr i64 %cusan_ptrInt710, 47, !dbg !393
  %cusan_isLocal715 = and i64 %cusan_isLocalShifted714, 1, !dbg !393
  %cusan_dynOff716 = mul i64 %cusan_isLocal715, 7, !dbg !393
  %cusan_dynOff717 = add i64 %cusan_dynOff716, 41, !dbg !393
  %cusan_ptrEpoch718 = lshr i64 %cusan_ptrInt710, 54, !dbg !393
  %cusan_ptrEpochCast719 = trunc i64 %cusan_ptrEpoch718 to i8, !dbg !393
  %cusan_isEpochInvalid720 = icmp ugt i8 %cusan_ptrEpochCast719, %cusan_epochRem, !dbg !393
  %cusan_isLocali1721 = trunc i64 %cusan_isLocal715 to i1, !dbg !393
  %cusan_isEpochInvalidOrPtr722 = and i1 %cusan_isEpochInvalid720, %cusan_isLocali1721, !dbg !393
  %cusan_tagPart723 = lshr i64 %cusan_ptrInt710, %cusan_dynOff717, !dbg !393
  %cusan_tag724 = and i64 %cusan_tagPart723, 63, !dbg !393
  %cusan_alignMask725 = shl i64 8, %cusan_tag724, !dbg !393
  %cusan_alignMask726 = sub i64 %cusan_alignMask725, 1, !dbg !393
  %cusan_alignMask727 = xor i64 %cusan_alignMask726, -1, !dbg !393
  %cusan_alignedPtrInt728 = and i64 %cusan_rawPtrInt712, %cusan_alignMask727, !dbg !393
  %cusan_alignedPtr729 = inttoptr i64 %cusan_alignedPtrInt728 to ptr, !dbg !393
  %cusan_exactSize730 = load i64, ptr %cusan_alignedPtr729, align 8, !dbg !393
  %cusan_bound731 = add i64 %cusan_rawPtrInt712, 4, !dbg !393
  %cusan_sizeBound732 = add i64 %cusan_alignedPtrInt728, %cusan_exactSize730, !dbg !393
  %cusan_isInvalid733 = icmp ugt i64 %cusan_bound731, %cusan_sizeBound732, !dbg !393
  %cusan_accessOff734 = sub i64 %cusan_rawPtrInt712, %cusan_alignedPtrInt728, !dbg !393
  %cusan_isInvalidLeft735 = icmp slt i64 %cusan_accessOff734, 8, !dbg !393
  %cusan_isInvalid736 = or i1 %cusan_isInvalid733, %cusan_isInvalidLeft735, !dbg !393
  %cusan_isInvalidFinal737 = or i1 %cusan_isInvalid736, %cusan_isInvalidPtr711, !dbg !393
  %cusan_isInvalidOrEpoch738 = or i1 %cusan_isInvalidFinal737, %cusan_isEpochInvalidOrPtr722, !dbg !393
  br i1 %cusan_isInvalidOrEpoch738, label %cusan_warn739, label %mem.cont740, !dbg !393, !prof !18

mem.cont740:                                      ; preds = %cusan_warn739, %.preheader9
  %397 = load i32, ptr %cusan_rawPtr713, align 4, !dbg !393, !tbaa !19, !cusan_instrumented !13
  %398 = sext i32 %397 to i64, !dbg !394
  %399 = getelementptr inbounds i8, ptr %8, i64 %398, !dbg !394
  %cusan_origPtrInt194 = ptrtoint ptr %8 to i64, !dbg !394
  %cusan_gepPtrInt195 = ptrtoint ptr %399 to i64, !dbg !394
  %cusan_isLocalShifted196 = lshr i64 %cusan_origPtrInt194, 47, !dbg !394
  %cusan_isLocal197 = and i64 %cusan_isLocalShifted196, 1, !dbg !394
  %cusan_dynOff198 = mul i64 %cusan_isLocal197, 7, !dbg !394
  %cusan_dynOff199 = add i64 %cusan_dynOff198, 41, !dbg !394
  %cusan_tagPart200 = lshr i64 %cusan_origPtrInt194, %cusan_dynOff199, !dbg !394
  %cusan_tag201 = and i64 %cusan_tagPart200, 63, !dbg !394
  %cusan_shiftBaseSize202 = add i64 %cusan_tag201, 3, !dbg !394
  %cusan_leastBits203 = xor i64 %cusan_origPtrInt194, %cusan_gepPtrInt195, !dbg !394
  %cusan_isInvalid204 = lshr i64 %cusan_leastBits203, %cusan_shiftBaseSize202, !dbg !394
  %cusan_isInvalidCmp205 = icmp ugt i64 %cusan_isInvalid204, 0, !dbg !394
  %cusan_isInvalidZExt206 = zext i1 %cusan_isInvalidCmp205 to i64, !dbg !394
  %cusan_isInvalidShifted207 = shl i64 %cusan_isInvalidZExt206, 63, !dbg !394
  %cusan_newGEPInt208 = or i64 %cusan_gepPtrInt195, %cusan_isInvalidShifted207, !dbg !394
  %cusan_newGEP209 = inttoptr i64 %cusan_newGEPInt208 to ptr, !dbg !394
  %cusan_ptrInt741 = ptrtoint ptr %cusan_newGEP209 to i64, !dbg !394
  %cusan_isInvalidPtr742 = icmp uge i64 %cusan_ptrInt741, -9223372036854775808, !dbg !394
  %cusan_rawPtrInt743 = and i64 %cusan_ptrInt741, -1152780767118491649, !dbg !394
  %cusan_rawPtr744 = inttoptr i64 %cusan_rawPtrInt743 to ptr, !dbg !394
  %cusan_isLocalShifted745 = lshr i64 %cusan_ptrInt741, 47, !dbg !394
  %cusan_isLocal746 = and i64 %cusan_isLocalShifted745, 1, !dbg !394
  %cusan_dynOff747 = mul i64 %cusan_isLocal746, 7, !dbg !394
  %cusan_dynOff748 = add i64 %cusan_dynOff747, 41, !dbg !394
  %cusan_ptrEpoch749 = lshr i64 %cusan_ptrInt741, 54, !dbg !394
  %cusan_ptrEpochCast750 = trunc i64 %cusan_ptrEpoch749 to i8, !dbg !394
  %cusan_isEpochInvalid751 = icmp ugt i8 %cusan_ptrEpochCast750, %cusan_epochRem, !dbg !394
  %cusan_isLocali1752 = trunc i64 %cusan_isLocal746 to i1, !dbg !394
  %cusan_isEpochInvalidOrPtr753 = and i1 %cusan_isEpochInvalid751, %cusan_isLocali1752, !dbg !394
  %cusan_tagPart754 = lshr i64 %cusan_ptrInt741, %cusan_dynOff748, !dbg !394
  %cusan_tag755 = and i64 %cusan_tagPart754, 63, !dbg !394
  %cusan_alignMask756 = shl i64 8, %cusan_tag755, !dbg !394
  %cusan_alignMask757 = sub i64 %cusan_alignMask756, 1, !dbg !394
  %cusan_alignMask758 = xor i64 %cusan_alignMask757, -1, !dbg !394
  %cusan_alignedPtrInt759 = and i64 %cusan_rawPtrInt743, %cusan_alignMask758, !dbg !394
  %cusan_alignedPtr760 = inttoptr i64 %cusan_alignedPtrInt759 to ptr, !dbg !394
  %cusan_exactSize761 = load i64, ptr %cusan_alignedPtr760, align 8, !dbg !394
  %cusan_bound762 = add i64 %cusan_rawPtrInt743, 1, !dbg !394
  %cusan_sizeBound763 = add i64 %cusan_alignedPtrInt759, %cusan_exactSize761, !dbg !394
  %cusan_isInvalid764 = icmp ugt i64 %cusan_bound762, %cusan_sizeBound763, !dbg !394
  %cusan_accessOff765 = sub i64 %cusan_rawPtrInt743, %cusan_alignedPtrInt759, !dbg !394
  %cusan_isInvalidLeft766 = icmp slt i64 %cusan_accessOff765, 8, !dbg !394
  %cusan_isInvalid767 = or i1 %cusan_isInvalid764, %cusan_isInvalidLeft766, !dbg !394
  %cusan_isInvalidFinal768 = or i1 %cusan_isInvalid767, %cusan_isInvalidPtr742, !dbg !394
  %cusan_isInvalidOrEpoch769 = or i1 %cusan_isInvalidFinal768, %cusan_isEpochInvalidOrPtr753, !dbg !394
  br i1 %cusan_isInvalidOrEpoch769, label %cusan_warn770, label %mem.cont771, !dbg !394, !prof !18

mem.cont771:                                      ; preds = %cusan_warn770, %mem.cont740
  %400 = load i8, ptr %cusan_rawPtr744, align 1, !dbg !394, !tbaa !24, !cusan_instrumented !13
  %401 = zext i8 %400 to i32, !dbg !394
  %402 = add nsw i32 %401, -100, !dbg !395
  %403 = sitofp i32 %402 to double, !dbg !396
  %404 = fmul double %403, %403, !dbg !397
  %405 = add nsw i32 %401, -228, !dbg !400
  %406 = sitofp i32 %405 to double, !dbg !401
  %407 = fmul double %406, %406, !dbg !402
  %408 = fsub contract double %404, %407, !dbg !405
  %409 = fdiv contract double %408, 5.000000e+01, !dbg !406
  %410 = fadd contract double %393, %409, !dbg !407
  %411 = add nuw nsw i32 %392, 1, !dbg !408
  %412 = icmp eq i32 %411, %12, !dbg !409
  br i1 %412, label %.loopexit10.loopexit, label %.preheader9, !dbg !390, !llvm.loop !410

.loopexit10.loopexit:                             ; preds = %mem.cont771
  br label %.loopexit10, !dbg !412

.loopexit10:                                      ; preds = %.loopexit10.loopexit, %359
  %413 = phi double [ 0.000000e+00, %359 ], [ %410, %.loopexit10.loopexit ], !dbg !413
  %414 = sext i32 %37 to i64, !dbg !412
  %415 = getelementptr inbounds double, ptr %7, i64 %414, !dbg !412
  %cusan_origPtrInt210 = ptrtoint ptr %7 to i64, !dbg !414
  %cusan_gepPtrInt211 = ptrtoint ptr %415 to i64, !dbg !414
  %cusan_isLocalShifted212 = lshr i64 %cusan_origPtrInt210, 47, !dbg !414
  %cusan_isLocal213 = and i64 %cusan_isLocalShifted212, 1, !dbg !414
  %cusan_dynOff214 = mul i64 %cusan_isLocal213, 7, !dbg !414
  %cusan_dynOff215 = add i64 %cusan_dynOff214, 41, !dbg !414
  %cusan_tagPart216 = lshr i64 %cusan_origPtrInt210, %cusan_dynOff215, !dbg !414
  %cusan_tag217 = and i64 %cusan_tagPart216, 63, !dbg !414
  %cusan_shiftBaseSize218 = add i64 %cusan_tag217, 3, !dbg !414
  %cusan_leastBits219 = xor i64 %cusan_origPtrInt210, %cusan_gepPtrInt211, !dbg !414
  %cusan_isInvalid220 = lshr i64 %cusan_leastBits219, %cusan_shiftBaseSize218, !dbg !414
  %cusan_isInvalidCmp221 = icmp ugt i64 %cusan_isInvalid220, 0, !dbg !414
  %cusan_isInvalidZExt222 = zext i1 %cusan_isInvalidCmp221 to i64, !dbg !414
  %cusan_isInvalidShifted223 = shl i64 %cusan_isInvalidZExt222, 63, !dbg !414
  %cusan_newGEPInt224 = or i64 %cusan_gepPtrInt211, %cusan_isInvalidShifted223, !dbg !414
  %cusan_newGEP225 = inttoptr i64 %cusan_newGEPInt224 to ptr, !dbg !414
  %416 = sitofp i32 %12 to double, !dbg !414
  %417 = fdiv contract double %413, %416, !dbg !415
  %cusan_ptrInt772 = ptrtoint ptr %cusan_newGEP225 to i64, !dbg !416
  %cusan_isInvalidPtr773 = icmp uge i64 %cusan_ptrInt772, -9223372036854775808, !dbg !416
  %cusan_rawPtrInt774 = and i64 %cusan_ptrInt772, -1152780767118491649, !dbg !416
  %cusan_rawPtr775 = inttoptr i64 %cusan_rawPtrInt774 to ptr, !dbg !416
  %cusan_isLocalShifted776 = lshr i64 %cusan_ptrInt772, 47, !dbg !416
  %cusan_isLocal777 = and i64 %cusan_isLocalShifted776, 1, !dbg !416
  %cusan_dynOff778 = mul i64 %cusan_isLocal777, 7, !dbg !416
  %cusan_dynOff779 = add i64 %cusan_dynOff778, 41, !dbg !416
  %cusan_ptrEpoch780 = lshr i64 %cusan_ptrInt772, 54, !dbg !416
  %cusan_ptrEpochCast781 = trunc i64 %cusan_ptrEpoch780 to i8, !dbg !416
  %cusan_isEpochInvalid782 = icmp ugt i8 %cusan_ptrEpochCast781, %cusan_epochRem, !dbg !416
  %cusan_isLocali1783 = trunc i64 %cusan_isLocal777 to i1, !dbg !416
  %cusan_isEpochInvalidOrPtr784 = and i1 %cusan_isEpochInvalid782, %cusan_isLocali1783, !dbg !416
  %cusan_tagPart785 = lshr i64 %cusan_ptrInt772, %cusan_dynOff779, !dbg !416
  %cusan_tag786 = and i64 %cusan_tagPart785, 63, !dbg !416
  %cusan_alignMask787 = shl i64 8, %cusan_tag786, !dbg !416
  %cusan_alignMask788 = sub i64 %cusan_alignMask787, 1, !dbg !416
  %cusan_alignMask789 = xor i64 %cusan_alignMask788, -1, !dbg !416
  %cusan_alignedPtrInt790 = and i64 %cusan_rawPtrInt774, %cusan_alignMask789, !dbg !416
  %cusan_alignedPtr791 = inttoptr i64 %cusan_alignedPtrInt790 to ptr, !dbg !416
  %cusan_exactSize792 = load i64, ptr %cusan_alignedPtr791, align 8, !dbg !416
  %cusan_bound793 = add i64 %cusan_rawPtrInt774, 8, !dbg !416
  %cusan_sizeBound794 = add i64 %cusan_alignedPtrInt790, %cusan_exactSize792, !dbg !416
  %cusan_isInvalid795 = icmp ugt i64 %cusan_bound793, %cusan_sizeBound794, !dbg !416
  %cusan_accessOff796 = sub i64 %cusan_rawPtrInt774, %cusan_alignedPtrInt790, !dbg !416
  %cusan_isInvalidLeft797 = icmp slt i64 %cusan_accessOff796, 8, !dbg !416
  %cusan_isInvalid798 = or i1 %cusan_isInvalid795, %cusan_isInvalidLeft797, !dbg !416
  %cusan_isInvalidFinal799 = or i1 %cusan_isInvalid798, %cusan_isInvalidPtr773, !dbg !416
  %cusan_isInvalidOrEpoch800 = or i1 %cusan_isInvalidFinal799, %cusan_isEpochInvalidOrPtr784, !dbg !416
  br i1 %cusan_isInvalidOrEpoch800, label %cusan_warn801, label %mem.cont802, !dbg !416, !prof !18

mem.cont802:                                      ; preds = %cusan_warn801, %.loopexit10
  store double %417, ptr %cusan_rawPtr775, align 8, !dbg !416, !tbaa !50, !cusan_instrumented !13
  %418 = getelementptr inbounds double, ptr %10, i64 %414, !dbg !417
  %cusan_origPtrInt226 = ptrtoint ptr %10 to i64, !dbg !417
  %cusan_gepPtrInt227 = ptrtoint ptr %418 to i64, !dbg !417
  %cusan_isLocalShifted228 = lshr i64 %cusan_origPtrInt226, 47, !dbg !417
  %cusan_isLocal229 = and i64 %cusan_isLocalShifted228, 1, !dbg !417
  %cusan_dynOff230 = mul i64 %cusan_isLocal229, 7, !dbg !417
  %cusan_dynOff231 = add i64 %cusan_dynOff230, 41, !dbg !417
  %cusan_tagPart232 = lshr i64 %cusan_origPtrInt226, %cusan_dynOff231, !dbg !417
  %cusan_tag233 = and i64 %cusan_tagPart232, 63, !dbg !417
  %cusan_shiftBaseSize234 = add i64 %cusan_tag233, 3, !dbg !417
  %cusan_leastBits235 = xor i64 %cusan_origPtrInt226, %cusan_gepPtrInt227, !dbg !417
  %cusan_isInvalid236 = lshr i64 %cusan_leastBits235, %cusan_shiftBaseSize234, !dbg !417
  %cusan_isInvalidCmp237 = icmp ugt i64 %cusan_isInvalid236, 0, !dbg !417
  %cusan_isInvalidZExt238 = zext i1 %cusan_isInvalidCmp237 to i64, !dbg !417
  %cusan_isInvalidShifted239 = shl i64 %cusan_isInvalidZExt238, 63, !dbg !417
  %cusan_newGEPInt240 = or i64 %cusan_gepPtrInt227, %cusan_isInvalidShifted239, !dbg !417
  %cusan_newGEP241 = inttoptr i64 %cusan_newGEPInt240 to ptr, !dbg !417
  %cusan_ptrInt803 = ptrtoint ptr %418 to i64, !dbg !417
  %cusan_isInvalidPtr804 = icmp uge i64 %cusan_ptrInt803, -9223372036854775808, !dbg !417
  %cusan_rawPtrInt805 = and i64 %cusan_ptrInt803, -1152780767118491649, !dbg !417
  %cusan_rawPtr806 = inttoptr i64 %cusan_rawPtrInt805 to ptr, !dbg !417
  %cusan_isLocalShifted807 = lshr i64 %cusan_ptrInt803, 47, !dbg !417
  %cusan_isLocal808 = and i64 %cusan_isLocalShifted807, 1, !dbg !417
  %cusan_dynOff809 = mul i64 %cusan_isLocal808, 7, !dbg !417
  %cusan_dynOff810 = add i64 %cusan_dynOff809, 41, !dbg !417
  %cusan_ptrEpoch811 = lshr i64 %cusan_ptrInt803, 54, !dbg !417
  %cusan_ptrEpochCast812 = trunc i64 %cusan_ptrEpoch811 to i8, !dbg !417
  %cusan_isEpochInvalid813 = icmp ugt i8 %cusan_ptrEpochCast812, %cusan_epochRem, !dbg !417
  %cusan_isLocali1814 = trunc i64 %cusan_isLocal808 to i1, !dbg !417
  %cusan_isEpochInvalidOrPtr815 = and i1 %cusan_isEpochInvalid813, %cusan_isLocali1814, !dbg !417
  %cusan_tagPart816 = lshr i64 %cusan_ptrInt803, %cusan_dynOff810, !dbg !417
  %cusan_tag817 = and i64 %cusan_tagPart816, 63, !dbg !417
  %cusan_alignMask818 = shl i64 8, %cusan_tag817, !dbg !417
  %cusan_alignMask819 = sub i64 %cusan_alignMask818, 1, !dbg !417
  %cusan_alignMask820 = xor i64 %cusan_alignMask819, -1, !dbg !417
  %cusan_alignedPtrInt821 = and i64 %cusan_rawPtrInt805, %cusan_alignMask820, !dbg !417
  %cusan_alignedPtr822 = inttoptr i64 %cusan_alignedPtrInt821 to ptr, !dbg !417
  %cusan_exactSize823 = load i64, ptr %cusan_alignedPtr822, align 8, !dbg !417
  %cusan_bound824 = add i64 %cusan_rawPtrInt805, 8, !dbg !417
  %cusan_sizeBound825 = add i64 %cusan_alignedPtrInt821, %cusan_exactSize823, !dbg !417
  %cusan_isInvalid826 = icmp ugt i64 %cusan_bound824, %cusan_sizeBound825, !dbg !417
  %cusan_accessOff827 = sub i64 %cusan_rawPtrInt805, %cusan_alignedPtrInt821, !dbg !417
  %cusan_isInvalidLeft828 = icmp slt i64 %cusan_accessOff827, 8, !dbg !417
  %cusan_isInvalid829 = or i1 %cusan_isInvalid826, %cusan_isInvalidLeft828, !dbg !417
  %cusan_isInvalidFinal830 = or i1 %cusan_isInvalid829, %cusan_isInvalidPtr804, !dbg !417
  %cusan_isInvalidOrEpoch831 = or i1 %cusan_isInvalidFinal830, %cusan_isEpochInvalidOrPtr815, !dbg !417
  br i1 %cusan_isInvalidOrEpoch831, label %cusan_warn832, label %mem.cont833, !dbg !417, !prof !18

mem.cont833:                                      ; preds = %cusan_warn832, %mem.cont802
  %419 = load double, ptr %cusan_rawPtr806, align 8, !dbg !417, !tbaa !50, !cusan_instrumented !13
  %420 = tail call double @llvm.fma.f64(double %417, double 0x3FF71547652B82FE, double 0x4338000000000000), !dbg !418
  %421 = tail call i32 @llvm.nvvm.d2i.lo(double %420) #17, !dbg !418
  %422 = tail call double @llvm.nvvm.add.rn.d(double %420, double 0xC338000000000000) #17, !dbg !418
  %423 = tail call double @llvm.fma.f64(double %422, double 0xBFE62E42FEFA39EF, double %417), !dbg !418
  %424 = tail call double @llvm.fma.f64(double %422, double 0xBC7ABC9E3B39803F, double %423), !dbg !418
  %425 = tail call double @llvm.fma.f64(double %424, double 0x3E5ADE1569CE2BDF, double 0x3E928AF3FCA213EA), !dbg !418
  %426 = tail call double @llvm.fma.f64(double %425, double %424, double 0x3EC71DEE62401315), !dbg !418
  %427 = tail call double @llvm.fma.f64(double %426, double %424, double 0x3EFA01997C89EB71), !dbg !418
  %428 = tail call double @llvm.fma.f64(double %427, double %424, double 0x3F2A01A014761F65), !dbg !418
  %429 = tail call double @llvm.fma.f64(double %428, double %424, double 0x3F56C16C1852B7AF), !dbg !418
  %430 = tail call double @llvm.fma.f64(double %429, double %424, double 0x3F81111111122322), !dbg !418
  %431 = tail call double @llvm.fma.f64(double %430, double %424, double 0x3FA55555555502A1), !dbg !418
  %432 = tail call double @llvm.fma.f64(double %431, double %424, double 0x3FC5555555555511), !dbg !418
  %433 = tail call double @llvm.fma.f64(double %432, double %424, double 0x3FE000000000000B), !dbg !418
  %434 = tail call double @llvm.fma.f64(double %433, double %424, double 1.000000e+00), !dbg !418
  %435 = tail call double @llvm.fma.f64(double %434, double %424, double 1.000000e+00), !dbg !418
  %436 = tail call i32 @llvm.nvvm.d2i.lo(double %435) #17, !dbg !418
  %437 = tail call i32 @llvm.nvvm.d2i.hi(double %435) #17, !dbg !418
  %438 = shl i32 %421, 20, !dbg !418
  %439 = add i32 %437, %438, !dbg !418
  %440 = tail call double @llvm.nvvm.lohi.i2d(i32 %436, i32 %439) #17, !dbg !418
  %441 = tail call i32 @llvm.nvvm.d2i.hi(double %417) #17, !dbg !418
  %442 = bitcast i32 %441 to float, !dbg !418
  %443 = tail call float @llvm.nvvm.fabs.f32(float %442), !dbg !418
  %444 = fcmp olt float %443, 0x4010C46560000000, !dbg !418
  br i1 %444, label %460, label %445, !dbg !418

445:                                              ; preds = %mem.cont833
  %446 = fcmp olt double %417, 0.000000e+00, !dbg !418
  %447 = fadd double %417, 0x7FF0000000000000, !dbg !418
  %448 = select i1 %446, double 0.000000e+00, double %447, !dbg !418
  %449 = fcmp olt float %443, 0x4010E90000000000, !dbg !418
  br i1 %449, label %450, label %460, !dbg !418

450:                                              ; preds = %445
  %451 = sdiv i32 %421, 2, !dbg !418
  %452 = shl i32 %451, 20, !dbg !418
  %453 = add i32 %437, %452, !dbg !418
  %454 = tail call double @llvm.nvvm.lohi.i2d(i32 %436, i32 %453) #17, !dbg !418
  %455 = sub nsw i32 %421, %451, !dbg !418
  %456 = shl i32 %455, 20, !dbg !418
  %457 = add nsw i32 %456, 1072693248, !dbg !418
  %458 = tail call double @llvm.nvvm.lohi.i2d(i32 0, i32 %457) #17, !dbg !418
  %459 = fmul double %458, %454, !dbg !418
  br label %460, !dbg !418

460:                                              ; preds = %450, %445, %mem.cont833
  %461 = phi double [ %440, %mem.cont833 ], [ %459, %450 ], [ %448, %445 ], !dbg !418
  %462 = fmul contract double %419, %461, !dbg !420
  %cusan_ptrInt834 = ptrtoint ptr %cusan_newGEP241 to i64, !dbg !421
  %cusan_isInvalidPtr835 = icmp uge i64 %cusan_ptrInt834, -9223372036854775808, !dbg !421
  %cusan_rawPtrInt836 = and i64 %cusan_ptrInt834, -1152780767118491649, !dbg !421
  %cusan_rawPtr837 = inttoptr i64 %cusan_rawPtrInt836 to ptr, !dbg !421
  store double %462, ptr %cusan_rawPtr837, align 8, !dbg !421, !tbaa !50
  br label %463, !dbg !422

463:                                              ; preds = %460, %358
  %464 = zext nneg i32 %36 to i64, !dbg !423
  %465 = getelementptr inbounds nuw [512 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr), i64 0, i64 %464, !dbg !423
  %cusan_lowerV838 = ptrtoint ptr %465 to i64, !dbg !424
  %466 = add i64 %cusan_lowerV838, 8, !dbg !424
  %cusan_isInvalidRight839 = icmp ugt i64 %466, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr) to i64), i64 4096), !dbg !424
  %cusan_accessOff840 = sub i64 %cusan_lowerV838, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr) to i64), !dbg !424
  %cusan_isInvalidLeft841 = icmp slt i64 %cusan_accessOff840, 0, !dbg !424
  %cusan_isInvalid842 = or i1 %cusan_isInvalidRight839, %cusan_isInvalidLeft841, !dbg !424
  br i1 %cusan_isInvalid842, label %cusan_warn843, label %mem.cont844, !dbg !424, !prof !18

mem.cont844:                                      ; preds = %cusan_warn843, %463
  store double 0.000000e+00, ptr %465, align 8, !dbg !424, !tbaa !50
  tail call void @llvm.nvvm.barrier0(), !dbg !425
  br i1 %38, label %467, label %471, !dbg !426

467:                                              ; preds = %mem.cont844
  %468 = sext i32 %37 to i64
  %469 = getelementptr inbounds double, ptr %10, i64 %468
  %cusan_origPtrInt242 = ptrtoint ptr %10 to i64, !dbg !427
  %cusan_gepPtrInt243 = ptrtoint ptr %469 to i64, !dbg !427
  %cusan_isLocalShifted244 = lshr i64 %cusan_origPtrInt242, 47, !dbg !427
  %cusan_isLocal245 = and i64 %cusan_isLocalShifted244, 1, !dbg !427
  %cusan_dynOff246 = mul i64 %cusan_isLocal245, 7, !dbg !427
  %cusan_dynOff247 = add i64 %cusan_dynOff246, 41, !dbg !427
  %cusan_tagPart248 = lshr i64 %cusan_origPtrInt242, %cusan_dynOff247, !dbg !427
  %cusan_tag249 = and i64 %cusan_tagPart248, 63, !dbg !427
  %cusan_shiftBaseSize250 = add i64 %cusan_tag249, 3, !dbg !427
  %cusan_leastBits251 = xor i64 %cusan_origPtrInt242, %cusan_gepPtrInt243, !dbg !427
  %cusan_isInvalid252 = lshr i64 %cusan_leastBits251, %cusan_shiftBaseSize250, !dbg !427
  %cusan_isInvalidCmp253 = icmp ugt i64 %cusan_isInvalid252, 0, !dbg !427
  %cusan_isInvalidZExt254 = zext i1 %cusan_isInvalidCmp253 to i64, !dbg !427
  %cusan_isInvalidShifted255 = shl i64 %cusan_isInvalidZExt254, 63, !dbg !427
  %cusan_newGEPInt256 = or i64 %cusan_gepPtrInt243, %cusan_isInvalidShifted255, !dbg !427
  %cusan_newGEP257 = inttoptr i64 %cusan_newGEPInt256 to ptr, !dbg !427
  %cusan_ptrInt845 = ptrtoint ptr %cusan_newGEP257 to i64, !dbg !427
  %cusan_isInvalidPtr846 = icmp uge i64 %cusan_ptrInt845, -9223372036854775808, !dbg !427
  %cusan_rawPtrInt847 = and i64 %cusan_ptrInt845, -1152780767118491649, !dbg !427
  %cusan_rawPtr848 = inttoptr i64 %cusan_rawPtrInt847 to ptr, !dbg !427
  %cusan_isLocalShifted849 = lshr i64 %cusan_ptrInt845, 47, !dbg !427
  %cusan_isLocal850 = and i64 %cusan_isLocalShifted849, 1, !dbg !427
  %cusan_dynOff851 = mul i64 %cusan_isLocal850, 7, !dbg !427
  %cusan_dynOff852 = add i64 %cusan_dynOff851, 41, !dbg !427
  %cusan_ptrEpoch853 = lshr i64 %cusan_ptrInt845, 54, !dbg !427
  %cusan_ptrEpochCast854 = trunc i64 %cusan_ptrEpoch853 to i8, !dbg !427
  %cusan_isEpochInvalid855 = icmp ugt i8 %cusan_ptrEpochCast854, %cusan_epochRem, !dbg !427
  %cusan_isLocali1856 = trunc i64 %cusan_isLocal850 to i1, !dbg !427
  %cusan_isEpochInvalidOrPtr857 = and i1 %cusan_isEpochInvalid855, %cusan_isLocali1856, !dbg !427
  %cusan_tagPart858 = lshr i64 %cusan_ptrInt845, %cusan_dynOff852, !dbg !427
  %cusan_tag859 = and i64 %cusan_tagPart858, 63, !dbg !427
  %cusan_alignMask860 = shl i64 8, %cusan_tag859, !dbg !427
  %cusan_alignMask861 = sub i64 %cusan_alignMask860, 1, !dbg !427
  %cusan_alignMask862 = xor i64 %cusan_alignMask861, -1, !dbg !427
  %cusan_alignedPtrInt863 = and i64 %cusan_rawPtrInt847, %cusan_alignMask862, !dbg !427
  %cusan_alignedPtr864 = inttoptr i64 %cusan_alignedPtrInt863 to ptr, !dbg !427
  %cusan_exactSize865 = load i64, ptr %cusan_alignedPtr864, align 8, !dbg !427
  %cusan_bound866 = add i64 %cusan_rawPtrInt847, 8, !dbg !427
  %cusan_sizeBound867 = add i64 %cusan_alignedPtrInt863, %cusan_exactSize865, !dbg !427
  %cusan_isInvalid868 = icmp ugt i64 %cusan_bound866, %cusan_sizeBound867, !dbg !427
  %cusan_accessOff869 = sub i64 %cusan_rawPtrInt847, %cusan_alignedPtrInt863, !dbg !427
  %cusan_isInvalidLeft870 = icmp slt i64 %cusan_accessOff869, 8, !dbg !427
  %cusan_isInvalid871 = or i1 %cusan_isInvalid868, %cusan_isInvalidLeft870, !dbg !427
  %cusan_isInvalidFinal872 = or i1 %cusan_isInvalid871, %cusan_isInvalidPtr846, !dbg !427
  %cusan_isInvalidOrEpoch873 = or i1 %cusan_isInvalidFinal872, %cusan_isEpochInvalidOrPtr857, !dbg !427
  br i1 %cusan_isInvalidOrEpoch873, label %cusan_warn874, label %mem.cont875, !dbg !427, !prof !18

mem.cont875:                                      ; preds = %cusan_warn874, %467
  %470 = load double, ptr %cusan_rawPtr848, align 8, !dbg !427, !tbaa !50, !cusan_instrumented !13
  store double %470, ptr %465, align 8, !dbg !428, !tbaa !50
  br label %471, !dbg !429

471:                                              ; preds = %mem.cont875, %mem.cont844
  tail call void @llvm.nvvm.barrier0(), !dbg !430
  %472 = icmp samesign ult i32 %34, 2, !dbg !431
  br i1 %472, label %.loopexit, label %.preheader.preheader, !dbg !432

.preheader.preheader:                             ; preds = %471
  br label %.preheader, !dbg !432

.loopexit.loopexit:                               ; preds = %485
  br label %.loopexit, !dbg !433

.loopexit:                                        ; preds = %.loopexit.loopexit, %471
  %473 = icmp eq i32 %36, 0, !dbg !433
  br i1 %473, label %487, label %491, !dbg !433

.preheader:                                       ; preds = %.preheader.preheader, %485
  %474 = phi i32 [ %475, %485 ], [ %34, %.preheader.preheader ]
  %475 = lshr i32 %474, 1, !dbg !434
  %476 = icmp samesign ult i32 %36, %475, !dbg !435
  br i1 %476, label %477, label %485, !dbg !435

477:                                              ; preds = %.preheader
  %478 = add nuw nsw i32 %475, %36
  %479 = zext nneg i32 %478 to i64
  %480 = getelementptr inbounds nuw [512 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr), i64 0, i64 %479
  %cusan_lowerV876 = ptrtoint ptr %480 to i64, !dbg !436
  %481 = add i64 %cusan_lowerV876, 8, !dbg !436
  %cusan_isInvalidRight877 = icmp ugt i64 %481, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr) to i64), i64 4096), !dbg !436
  %cusan_accessOff878 = sub i64 %cusan_lowerV876, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr) to i64), !dbg !436
  %cusan_isInvalidLeft879 = icmp slt i64 %cusan_accessOff878, 0, !dbg !436
  %cusan_isInvalid880 = or i1 %cusan_isInvalidRight877, %cusan_isInvalidLeft879, !dbg !436
  br i1 %cusan_isInvalid880, label %cusan_warn881, label %mem.cont882, !dbg !436, !prof !18

mem.cont882:                                      ; preds = %cusan_warn881, %477
  %482 = load double, ptr %480, align 8, !dbg !436, !tbaa !50
  %483 = load double, ptr %465, align 8, !dbg !437, !tbaa !50
  %484 = fadd contract double %482, %483, !dbg !437
  store double %484, ptr %465, align 8, !dbg !437, !tbaa !50
  br label %485, !dbg !438

485:                                              ; preds = %mem.cont882, %.preheader
  tail call void @llvm.nvvm.barrier0(), !dbg !439
  %486 = icmp samesign ult i32 %474, 4, !dbg !431
  br i1 %486, label %.loopexit.loopexit, label %.preheader, !dbg !432, !llvm.loop !440

487:                                              ; preds = %.loopexit
  %488 = zext nneg i32 %33 to i64
  %489 = getelementptr inbounds nuw double, ptr %18, i64 %488
  %cusan_origPtrInt258 = ptrtoint ptr %18 to i64, !dbg !442
  %cusan_gepPtrInt259 = ptrtoint ptr %489 to i64, !dbg !442
  %cusan_isLocalShifted260 = lshr i64 %cusan_origPtrInt258, 47, !dbg !442
  %cusan_isLocal261 = and i64 %cusan_isLocalShifted260, 1, !dbg !442
  %cusan_dynOff262 = mul i64 %cusan_isLocal261, 7, !dbg !442
  %cusan_dynOff263 = add i64 %cusan_dynOff262, 41, !dbg !442
  %cusan_tagPart264 = lshr i64 %cusan_origPtrInt258, %cusan_dynOff263, !dbg !442
  %cusan_tag265 = and i64 %cusan_tagPart264, 63, !dbg !442
  %cusan_shiftBaseSize266 = add i64 %cusan_tag265, 3, !dbg !442
  %cusan_leastBits267 = xor i64 %cusan_origPtrInt258, %cusan_gepPtrInt259, !dbg !442
  %cusan_isInvalid268 = lshr i64 %cusan_leastBits267, %cusan_shiftBaseSize266, !dbg !442
  %cusan_isInvalidCmp269 = icmp ugt i64 %cusan_isInvalid268, 0, !dbg !442
  %cusan_isInvalidZExt270 = zext i1 %cusan_isInvalidCmp269 to i64, !dbg !442
  %cusan_isInvalidShifted271 = shl i64 %cusan_isInvalidZExt270, 63, !dbg !442
  %cusan_newGEPInt272 = or i64 %cusan_gepPtrInt259, %cusan_isInvalidShifted271, !dbg !442
  %cusan_newGEP273 = inttoptr i64 %cusan_newGEPInt272 to ptr, !dbg !442
  %cusan_isInvalidRight883 = icmp ugt i64 add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr) to i64), i64 8), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr) to i64), i64 4096), !dbg !442
  %cusan_isInvalidLeft884 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr) to i64)), 0, !dbg !442
  %cusan_isInvalid885 = or i1 %cusan_isInvalidRight883, %cusan_isInvalidLeft884, !dbg !442
  br i1 %cusan_isInvalid885, label %cusan_warn886, label %mem.cont887, !dbg !442, !prof !18

mem.cont887:                                      ; preds = %cusan_warn886, %487
  %490 = load double, ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr), align 8, !dbg !442, !tbaa !50
  %cusan_ptrInt888 = ptrtoint ptr %cusan_newGEP273 to i64, !dbg !443
  %cusan_isInvalidPtr889 = icmp uge i64 %cusan_ptrInt888, -9223372036854775808, !dbg !443
  %cusan_rawPtrInt890 = and i64 %cusan_ptrInt888, -1152780767118491649, !dbg !443
  %cusan_rawPtr891 = inttoptr i64 %cusan_rawPtrInt890 to ptr, !dbg !443
  %cusan_isLocalShifted892 = lshr i64 %cusan_ptrInt888, 47, !dbg !443
  %cusan_isLocal893 = and i64 %cusan_isLocalShifted892, 1, !dbg !443
  %cusan_dynOff894 = mul i64 %cusan_isLocal893, 7, !dbg !443
  %cusan_dynOff895 = add i64 %cusan_dynOff894, 41, !dbg !443
  %cusan_ptrEpoch896 = lshr i64 %cusan_ptrInt888, 54, !dbg !443
  %cusan_ptrEpochCast897 = trunc i64 %cusan_ptrEpoch896 to i8, !dbg !443
  %cusan_isEpochInvalid898 = icmp ugt i8 %cusan_ptrEpochCast897, %cusan_epochRem, !dbg !443
  %cusan_isLocali1899 = trunc i64 %cusan_isLocal893 to i1, !dbg !443
  %cusan_isEpochInvalidOrPtr900 = and i1 %cusan_isEpochInvalid898, %cusan_isLocali1899, !dbg !443
  %cusan_tagPart901 = lshr i64 %cusan_ptrInt888, %cusan_dynOff895, !dbg !443
  %cusan_tag902 = and i64 %cusan_tagPart901, 63, !dbg !443
  %cusan_alignMask903 = shl i64 8, %cusan_tag902, !dbg !443
  %cusan_alignMask904 = sub i64 %cusan_alignMask903, 1, !dbg !443
  %cusan_alignMask905 = xor i64 %cusan_alignMask904, -1, !dbg !443
  %cusan_alignedPtrInt906 = and i64 %cusan_rawPtrInt890, %cusan_alignMask905, !dbg !443
  %cusan_alignedPtr907 = inttoptr i64 %cusan_alignedPtrInt906 to ptr, !dbg !443
  %cusan_exactSize908 = load i64, ptr %cusan_alignedPtr907, align 8, !dbg !443
  %cusan_bound909 = add i64 %cusan_rawPtrInt890, 8, !dbg !443
  %cusan_sizeBound910 = add i64 %cusan_alignedPtrInt906, %cusan_exactSize908, !dbg !443
  %cusan_isInvalid911 = icmp ugt i64 %cusan_bound909, %cusan_sizeBound910, !dbg !443
  %cusan_accessOff912 = sub i64 %cusan_rawPtrInt890, %cusan_alignedPtrInt906, !dbg !443
  %cusan_isInvalidLeft913 = icmp slt i64 %cusan_accessOff912, 8, !dbg !443
  %cusan_isInvalid914 = or i1 %cusan_isInvalid911, %cusan_isInvalidLeft913, !dbg !443
  %cusan_isInvalidFinal915 = or i1 %cusan_isInvalid914, %cusan_isInvalidPtr889, !dbg !443
  %cusan_isInvalidOrEpoch916 = or i1 %cusan_isInvalidFinal915, %cusan_isEpochInvalidOrPtr900, !dbg !443
  br i1 %cusan_isInvalidOrEpoch916, label %cusan_warn917, label %mem.cont918, !dbg !443, !prof !18

mem.cont918:                                      ; preds = %cusan_warn917, %mem.cont887
  store double %490, ptr %cusan_rawPtr891, align 8, !dbg !443, !tbaa !50, !cusan_instrumented !13
  br label %491, !dbg !444

491:                                              ; preds = %mem.cont918, %.loopexit
  tail call void @llvm.nvvm.barrier0(), !dbg !445
  ret void, !dbg !446

cusan_warn:                                       ; preds = %39
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !291, !cusan_instrumented !13
  br label %mem.cont, !dbg !291

cusan_warn313:                                    ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !293, !cusan_instrumented !13
  br label %mem.cont314, !dbg !293

cusan_warn344:                                    ; preds = %mem.cont314
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !294, !cusan_instrumented !13
  br label %mem.cont345, !dbg !294

cusan_warn375:                                    ; preds = %mem.cont345
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !296, !cusan_instrumented !13
  br label %mem.cont376, !dbg !296

cusan_warn406:                                    ; preds = %mem.cont376
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !300, !cusan_instrumented !13
  br label %mem.cont407, !dbg !300

cusan_warn441:                                    ; preds = %mem.cont407
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !303, !cusan_instrumented !13
  br label %mem.cont442, !dbg !303

cusan_warn472:                                    ; preds = %75
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !322, !cusan_instrumented !13
  br label %mem.cont473, !dbg !322

cusan_warn481:                                    ; preds = %92
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !322, !cusan_instrumented !13
  br label %mem.cont482, !dbg !322

cusan_warn488:                                    ; preds = %mem.cont482
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !322, !cusan_instrumented !13
  br label %mem.cont489, !dbg !322

cusan_warn531:                                    ; preds = %228
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !355, !cusan_instrumented !13
  br label %mem.cont532, !dbg !355

cusan_warn542:                                    ; preds = %245
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !355, !cusan_instrumented !13
  br label %mem.cont543, !dbg !355

cusan_warn549:                                    ; preds = %mem.cont543
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !355, !cusan_instrumented !13
  br label %mem.cont550, !dbg !355

cusan_warn584:                                    ; preds = %361
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont585

cusan_warn615:                                    ; preds = %mem.cont585
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont616

cusan_warn646:                                    ; preds = %370
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !373, !cusan_instrumented !13
  br label %mem.cont647, !dbg !373

cusan_warn677:                                    ; preds = %mem.cont647
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !375, !cusan_instrumented !13
  br label %mem.cont678, !dbg !375

cusan_warn708:                                    ; preds = %mem.cont678
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !386, !cusan_instrumented !13
  br label %mem.cont709, !dbg !386

cusan_warn739:                                    ; preds = %.preheader9
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !393, !cusan_instrumented !13
  br label %mem.cont740, !dbg !393

cusan_warn770:                                    ; preds = %mem.cont740
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !394, !cusan_instrumented !13
  br label %mem.cont771, !dbg !394

cusan_warn801:                                    ; preds = %.loopexit10
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !416, !cusan_instrumented !13
  br label %mem.cont802, !dbg !416

cusan_warn832:                                    ; preds = %mem.cont802
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !417, !cusan_instrumented !13
  br label %mem.cont833, !dbg !417

cusan_warn843:                                    ; preds = %463
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !424, !cusan_instrumented !13
  br label %mem.cont844, !dbg !424

cusan_warn874:                                    ; preds = %467
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !427, !cusan_instrumented !13
  br label %mem.cont875, !dbg !427

cusan_warn881:                                    ; preds = %477
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !436, !cusan_instrumented !13
  br label %mem.cont882, !dbg !436

cusan_warn886:                                    ; preds = %487
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !442, !cusan_instrumented !13
  br label %mem.cont887, !dbg !442

cusan_warn917:                                    ; preds = %mem.cont887
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !443, !cusan_instrumented !13
  br label %mem.cont918, !dbg !443
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.fabs.f64(double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.lo(double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.hi(double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.mul.rn.d(double, double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.rn(double) #11

; Function Attrs: noinline nounwind memory(argmem: write)
define internal fastcc double @__internal_trig_reduction_slowpathd(double %0, ptr nonnull writeonly captures(none) %1) unnamed_addr #12 {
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
  %3 = mul i32 %cusan_tid_z, %ntidx_ntidy
  %4 = mul i32 %cusan_tid_y, %cusan_ntid_x
  %5 = add i32 %4, %3
  %6 = add i32 %cusan_tid_x, %5
  %7 = mul i32 %cusan_nblk_x, %cusan_nblk_y
  %8 = mul i32 %cusan_blk_z, %7
  %9 = mul i32 %cusan_blk_y, %cusan_nblk_x
  %10 = add i32 %9, %8
  %11 = add i32 %cusan_blk_x, %10
  %12 = mul i32 %11, %blockSize
  %13 = add i32 %6, %12
  %cusan_epochIdx = urem i32 %13, 524288
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1
  %cusan_epochInc = add i8 %cusan_epochLoad, 1
  %cusan_epochRem = urem i8 %cusan_epochInc, 64
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %14 = alloca [48 x i8], align 64
  store i64 48, ptr %14, align 8, !cusan_inserted !13
  %cusan_allocaTagInt = or i64 %cusan_epochShifted, 985162418487296
  %cusan_allocaPtrInt = ptrtoint ptr %14 to i64
  %cusan_allocaShiftedPtrInt = add i64 %cusan_allocaPtrInt, 8
  %cusan_allocaShiftedPtr = inttoptr i64 %cusan_allocaShiftedPtrInt to ptr
  %cusan_allocaTaggedShiftedInt = or i64 %cusan_allocaShiftedPtrInt, %cusan_allocaTagInt
  %cusan_allocaTaggedShiftedPtr = inttoptr i64 %cusan_allocaTaggedShiftedInt to ptr
  %15 = tail call i32 @llvm.nvvm.d2i.hi(double %0) #17
  %16 = and i32 %15, -2147483648
  %17 = lshr i32 %15, 20
  %18 = and i32 %17, 2047
  %19 = icmp eq i32 %18, 2047
  br i1 %19, label %115, label %20

20:                                               ; preds = %2
  %21 = add nsw i32 %18, -1024
  %22 = bitcast double %0 to i64
  %23 = shl i64 %22, 11
  %24 = or i64 %23, -9223372036854775808
  %25 = lshr i32 %21, 6
  %26 = sub nsw i32 15, %25
  %27 = sub nsw i32 19, %25
  %28 = icmp ult i32 %21, 128
  %29 = select i1 %28, i32 18, i32 %27
  %30 = icmp slt i32 %26, %29
  br i1 %30, label %.preheader.preheader, label %.loopexit

.preheader.preheader:                             ; preds = %20
  br label %.preheader

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont91
  %31 = phi i32 [ %43, %mem.cont91 ], [ %26, %.preheader.preheader ]
  %32 = phi i64 [ %39, %mem.cont91 ], [ 0, %.preheader.preheader ]
  %33 = sext i32 %31 to i64
  %34 = getelementptr inbounds [18 x i64], ptr addrspace(1) @__cudart_i2opi_d, i64 0, i64 %33
  %cusan_lowerV = ptrtoint ptr addrspace(1) %34 to i64
  %35 = add i64 %cusan_lowerV, 8
  %cusan_isInvalidRight = icmp ugt i64 %35, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_i2opi_d to ptr) to i64), i64 144)
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_i2opi_d to ptr) to i64)
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0
  %cusan_isInvalid77 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft
  br i1 %cusan_isInvalid77, label %cusan_warn, label %mem.cont, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %.preheader
  %36 = load i64, ptr addrspace(1) %34, align 8
  %37 = tail call { i64, i64 } asm "{\0A\09.reg .u32 r0, r1, r2, r3, alo, ahi, blo, bhi, clo, chi;\0A\09mov.b64         {alo,ahi}, $2;    \0A\09mov.b64         {blo,bhi}, $3;    \0A\09mov.b64         {clo,chi}, $4;    \0A\09mad.lo.cc.u32   r0, alo, blo, clo;\0A\09madc.hi.cc.u32  r1, alo, blo, chi;\0A\09madc.hi.u32     r2, alo, bhi,   0;\0A\09mad.lo.cc.u32   r1, alo, bhi,  r1;\0A\09madc.hi.cc.u32  r2, ahi, blo,  r2;\0A\09madc.hi.u32     r3, ahi, bhi,   0;\0A\09mad.lo.cc.u32   r1, ahi, blo,  r1;\0A\09madc.lo.cc.u32  r2, ahi, bhi,  r2;\0A\09addc.u32        r3,  r3,   0;     \0A\09mov.b64         $0, {r0,r1};      \0A\09mov.b64         $1, {r2,r3};      \0A\09}", "=l,=l,l,l,l"(i64 %36, i64 %24, i64 %32) #18, !srcloc !447
  %38 = extractvalue { i64, i64 } %37, 0
  %39 = extractvalue { i64, i64 } %37, 1
  %40 = sub nsw i32 %31, %26
  %41 = sext i32 %40 to i64
  %42 = getelementptr inbounds [5 x i64], ptr %cusan_allocaTaggedShiftedPtr, i64 0, i64 %41, !origUse0 !448
  %cusan_origPtrInt = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64
  %cusan_gepPtrInt = ptrtoint ptr %42 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 47
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 7
  %cusan_dynOff12 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff12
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
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152780767118491649
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr
  %cusan_isLocalShifted78 = lshr i64 %cusan_ptrInt, 47
  %cusan_isLocal79 = and i64 %cusan_isLocalShifted78, 1
  %cusan_dynOff80 = mul i64 %cusan_isLocal79, 7
  %cusan_dynOff81 = add i64 %cusan_dynOff80, 41
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem
  %cusan_isLocali1 = trunc i64 %cusan_isLocal79 to i1
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1
  %cusan_tagPart82 = lshr i64 %cusan_ptrInt, %cusan_dynOff81
  %cusan_tag83 = and i64 %cusan_tagPart82, 63
  %cusan_alignMask = shl i64 8, %cusan_tag83
  %cusan_alignMask84 = sub i64 %cusan_alignMask, 1
  %cusan_alignMask85 = xor i64 %cusan_alignMask84, -1
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask85
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8
  %cusan_bound = add i64 %cusan_rawPtrInt, 8
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize
  %cusan_isInvalid86 = icmp ugt i64 %cusan_bound, %cusan_sizeBound
  %cusan_accessOff87 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt
  %cusan_isInvalidLeft88 = icmp slt i64 %cusan_accessOff87, 8
  %cusan_isInvalid89 = or i1 %cusan_isInvalid86, %cusan_isInvalidLeft88
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid89, %cusan_isInvalidPtr
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn90, label %mem.cont91, !prof !18

mem.cont91:                                       ; preds = %cusan_warn90, %mem.cont
  store i64 %38, ptr %cusan_rawPtr, align 8, !cusan_instrumented !13
  %43 = add nsw i32 %31, 1
  %44 = icmp eq i32 %43, %29
  br i1 %44, label %.loopexit.loopexit, label %.preheader, !llvm.loop !449

.loopexit.loopexit:                               ; preds = %mem.cont91
  br label %.loopexit

.loopexit:                                        ; preds = %.loopexit.loopexit, %20
  %45 = phi i64 [ 0, %20 ], [ %39, %.loopexit.loopexit ]
  %46 = phi i32 [ %26, %20 ], [ %29, %.loopexit.loopexit ]
  %47 = sub nsw i32 %46, %26
  %48 = sext i32 %47 to i64
  %49 = getelementptr inbounds [5 x i64], ptr %cusan_allocaTaggedShiftedPtr, i64 0, i64 %48, !origUse0 !448
  %cusan_origPtrInt13 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64
  %cusan_gepPtrInt14 = ptrtoint ptr %49 to i64
  %cusan_isLocalShifted15 = lshr i64 %cusan_origPtrInt13, 47
  %cusan_isLocal16 = and i64 %cusan_isLocalShifted15, 1
  %cusan_dynOff17 = mul i64 %cusan_isLocal16, 7
  %cusan_dynOff18 = add i64 %cusan_dynOff17, 41
  %cusan_tagPart19 = lshr i64 %cusan_origPtrInt13, %cusan_dynOff18
  %cusan_tag20 = and i64 %cusan_tagPart19, 63
  %cusan_shiftBaseSize21 = add i64 %cusan_tag20, 3
  %cusan_leastBits22 = xor i64 %cusan_origPtrInt13, %cusan_gepPtrInt14
  %cusan_isInvalid23 = lshr i64 %cusan_leastBits22, %cusan_shiftBaseSize21
  %cusan_isInvalidCmp24 = icmp ugt i64 %cusan_isInvalid23, 0
  %cusan_isInvalidZExt25 = zext i1 %cusan_isInvalidCmp24 to i64
  %cusan_isInvalidShifted26 = shl i64 %cusan_isInvalidZExt25, 63
  %cusan_newGEPInt27 = or i64 %cusan_gepPtrInt14, %cusan_isInvalidShifted26
  %cusan_newGEP28 = inttoptr i64 %cusan_newGEPInt27 to ptr
  %cusan_ptrInt92 = ptrtoint ptr %cusan_newGEP28 to i64
  %cusan_isInvalidPtr93 = icmp uge i64 %cusan_ptrInt92, -9223372036854775808
  %cusan_rawPtrInt94 = and i64 %cusan_ptrInt92, -1152780767118491649
  %cusan_rawPtr95 = inttoptr i64 %cusan_rawPtrInt94 to ptr
  %cusan_isLocalShifted96 = lshr i64 %cusan_ptrInt92, 47
  %cusan_isLocal97 = and i64 %cusan_isLocalShifted96, 1
  %cusan_dynOff98 = mul i64 %cusan_isLocal97, 7
  %cusan_dynOff99 = add i64 %cusan_dynOff98, 41
  %cusan_ptrEpoch100 = lshr i64 %cusan_ptrInt92, 54
  %cusan_ptrEpochCast101 = trunc i64 %cusan_ptrEpoch100 to i8
  %cusan_isEpochInvalid102 = icmp ugt i8 %cusan_ptrEpochCast101, %cusan_epochRem
  %cusan_isLocali1103 = trunc i64 %cusan_isLocal97 to i1
  %cusan_isEpochInvalidOrPtr104 = and i1 %cusan_isEpochInvalid102, %cusan_isLocali1103
  %cusan_tagPart105 = lshr i64 %cusan_ptrInt92, %cusan_dynOff99
  %cusan_tag106 = and i64 %cusan_tagPart105, 63
  %cusan_alignMask107 = shl i64 8, %cusan_tag106
  %cusan_alignMask108 = sub i64 %cusan_alignMask107, 1
  %cusan_alignMask109 = xor i64 %cusan_alignMask108, -1
  %cusan_alignedPtrInt110 = and i64 %cusan_rawPtrInt94, %cusan_alignMask109
  %cusan_alignedPtr111 = inttoptr i64 %cusan_alignedPtrInt110 to ptr
  %cusan_exactSize112 = load i64, ptr %cusan_alignedPtr111, align 8
  %cusan_bound113 = add i64 %cusan_rawPtrInt94, 8
  %cusan_sizeBound114 = add i64 %cusan_alignedPtrInt110, %cusan_exactSize112
  %cusan_isInvalid115 = icmp ugt i64 %cusan_bound113, %cusan_sizeBound114
  %cusan_accessOff116 = sub i64 %cusan_rawPtrInt94, %cusan_alignedPtrInt110
  %cusan_isInvalidLeft117 = icmp slt i64 %cusan_accessOff116, 8
  %cusan_isInvalid118 = or i1 %cusan_isInvalid115, %cusan_isInvalidLeft117
  %cusan_isInvalidFinal119 = or i1 %cusan_isInvalid118, %cusan_isInvalidPtr93
  %cusan_isInvalidOrEpoch120 = or i1 %cusan_isInvalidFinal119, %cusan_isEpochInvalidOrPtr104
  br i1 %cusan_isInvalidOrEpoch120, label %cusan_warn121, label %mem.cont122, !prof !18

mem.cont122:                                      ; preds = %cusan_warn121, %.loopexit
  store i64 %45, ptr %cusan_rawPtr95, align 8, !cusan_instrumented !13
  %50 = and i32 %17, 63
  %51 = getelementptr inbounds nuw i8, ptr %cusan_allocaTaggedShiftedPtr, i64 16, !origUse0 !448
  %cusan_origPtrInt29 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64
  %cusan_gepPtrInt30 = ptrtoint ptr %51 to i64
  %cusan_isLocalShifted31 = lshr i64 %cusan_origPtrInt29, 47
  %cusan_isLocal32 = and i64 %cusan_isLocalShifted31, 1
  %cusan_dynOff33 = mul i64 %cusan_isLocal32, 7
  %cusan_dynOff34 = add i64 %cusan_dynOff33, 41
  %cusan_tagPart35 = lshr i64 %cusan_origPtrInt29, %cusan_dynOff34
  %cusan_tag36 = and i64 %cusan_tagPart35, 63
  %cusan_shiftBaseSize37 = add i64 %cusan_tag36, 3
  %cusan_leastBits38 = xor i64 %cusan_origPtrInt29, %cusan_gepPtrInt30
  %cusan_isInvalid39 = lshr i64 %cusan_leastBits38, %cusan_shiftBaseSize37
  %cusan_isInvalidCmp40 = icmp ugt i64 %cusan_isInvalid39, 0
  %cusan_isInvalidZExt41 = zext i1 %cusan_isInvalidCmp40 to i64
  %cusan_isInvalidShifted42 = shl i64 %cusan_isInvalidZExt41, 63
  %cusan_newGEPInt43 = or i64 %cusan_gepPtrInt30, %cusan_isInvalidShifted42
  %cusan_newGEP44 = inttoptr i64 %cusan_newGEPInt43 to ptr
  %cusan_ptrInt123 = ptrtoint ptr %cusan_newGEP44 to i64
  %cusan_isInvalidPtr124 = icmp uge i64 %cusan_ptrInt123, -9223372036854775808
  %cusan_rawPtrInt125 = and i64 %cusan_ptrInt123, -1152780767118491649
  %cusan_rawPtr126 = inttoptr i64 %cusan_rawPtrInt125 to ptr
  %cusan_isLocalShifted127 = lshr i64 %cusan_ptrInt123, 47
  %cusan_isLocal128 = and i64 %cusan_isLocalShifted127, 1
  %cusan_dynOff129 = mul i64 %cusan_isLocal128, 7
  %cusan_dynOff130 = add i64 %cusan_dynOff129, 41
  %cusan_ptrEpoch131 = lshr i64 %cusan_ptrInt123, 54
  %cusan_ptrEpochCast132 = trunc i64 %cusan_ptrEpoch131 to i8
  %cusan_isEpochInvalid133 = icmp ugt i8 %cusan_ptrEpochCast132, %cusan_epochRem
  %cusan_isLocali1134 = trunc i64 %cusan_isLocal128 to i1
  %cusan_isEpochInvalidOrPtr135 = and i1 %cusan_isEpochInvalid133, %cusan_isLocali1134
  %cusan_tagPart136 = lshr i64 %cusan_ptrInt123, %cusan_dynOff130
  %cusan_tag137 = and i64 %cusan_tagPart136, 63
  %cusan_alignMask138 = shl i64 8, %cusan_tag137
  %cusan_alignMask139 = sub i64 %cusan_alignMask138, 1
  %cusan_alignMask140 = xor i64 %cusan_alignMask139, -1
  %cusan_alignedPtrInt141 = and i64 %cusan_rawPtrInt125, %cusan_alignMask140
  %cusan_alignedPtr142 = inttoptr i64 %cusan_alignedPtrInt141 to ptr
  %cusan_exactSize143 = load i64, ptr %cusan_alignedPtr142, align 8
  %cusan_bound144 = add i64 %cusan_rawPtrInt125, 8
  %cusan_sizeBound145 = add i64 %cusan_alignedPtrInt141, %cusan_exactSize143
  %cusan_isInvalid146 = icmp ugt i64 %cusan_bound144, %cusan_sizeBound145
  %cusan_accessOff147 = sub i64 %cusan_rawPtrInt125, %cusan_alignedPtrInt141
  %cusan_isInvalidLeft148 = icmp slt i64 %cusan_accessOff147, 8
  %cusan_isInvalid149 = or i1 %cusan_isInvalid146, %cusan_isInvalidLeft148
  %cusan_isInvalidFinal150 = or i1 %cusan_isInvalid149, %cusan_isInvalidPtr124
  %cusan_isInvalidOrEpoch151 = or i1 %cusan_isInvalidFinal150, %cusan_isEpochInvalidOrPtr135
  br i1 %cusan_isInvalidOrEpoch151, label %cusan_warn152, label %mem.cont153, !prof !18

mem.cont153:                                      ; preds = %cusan_warn152, %mem.cont122
  %52 = load i64, ptr %cusan_rawPtr126, align 8, !cusan_instrumented !13
  %53 = getelementptr inbounds nuw i8, ptr %cusan_allocaTaggedShiftedPtr, i64 24, !origUse0 !448
  %cusan_origPtrInt45 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64
  %cusan_gepPtrInt46 = ptrtoint ptr %53 to i64
  %cusan_isLocalShifted47 = lshr i64 %cusan_origPtrInt45, 47
  %cusan_isLocal48 = and i64 %cusan_isLocalShifted47, 1
  %cusan_dynOff49 = mul i64 %cusan_isLocal48, 7
  %cusan_dynOff50 = add i64 %cusan_dynOff49, 41
  %cusan_tagPart51 = lshr i64 %cusan_origPtrInt45, %cusan_dynOff50
  %cusan_tag52 = and i64 %cusan_tagPart51, 63
  %cusan_shiftBaseSize53 = add i64 %cusan_tag52, 3
  %cusan_leastBits54 = xor i64 %cusan_origPtrInt45, %cusan_gepPtrInt46
  %cusan_isInvalid55 = lshr i64 %cusan_leastBits54, %cusan_shiftBaseSize53
  %cusan_isInvalidCmp56 = icmp ugt i64 %cusan_isInvalid55, 0
  %cusan_isInvalidZExt57 = zext i1 %cusan_isInvalidCmp56 to i64
  %cusan_isInvalidShifted58 = shl i64 %cusan_isInvalidZExt57, 63
  %cusan_newGEPInt59 = or i64 %cusan_gepPtrInt46, %cusan_isInvalidShifted58
  %cusan_newGEP60 = inttoptr i64 %cusan_newGEPInt59 to ptr
  %cusan_ptrInt154 = ptrtoint ptr %cusan_newGEP60 to i64
  %cusan_isInvalidPtr155 = icmp uge i64 %cusan_ptrInt154, -9223372036854775808
  %cusan_rawPtrInt156 = and i64 %cusan_ptrInt154, -1152780767118491649
  %cusan_rawPtr157 = inttoptr i64 %cusan_rawPtrInt156 to ptr
  %cusan_isLocalShifted158 = lshr i64 %cusan_ptrInt154, 47
  %cusan_isLocal159 = and i64 %cusan_isLocalShifted158, 1
  %cusan_dynOff160 = mul i64 %cusan_isLocal159, 7
  %cusan_dynOff161 = add i64 %cusan_dynOff160, 41
  %cusan_ptrEpoch162 = lshr i64 %cusan_ptrInt154, 54
  %cusan_ptrEpochCast163 = trunc i64 %cusan_ptrEpoch162 to i8
  %cusan_isEpochInvalid164 = icmp ugt i8 %cusan_ptrEpochCast163, %cusan_epochRem
  %cusan_isLocali1165 = trunc i64 %cusan_isLocal159 to i1
  %cusan_isEpochInvalidOrPtr166 = and i1 %cusan_isEpochInvalid164, %cusan_isLocali1165
  %cusan_tagPart167 = lshr i64 %cusan_ptrInt154, %cusan_dynOff161
  %cusan_tag168 = and i64 %cusan_tagPart167, 63
  %cusan_alignMask169 = shl i64 8, %cusan_tag168
  %cusan_alignMask170 = sub i64 %cusan_alignMask169, 1
  %cusan_alignMask171 = xor i64 %cusan_alignMask170, -1
  %cusan_alignedPtrInt172 = and i64 %cusan_rawPtrInt156, %cusan_alignMask171
  %cusan_alignedPtr173 = inttoptr i64 %cusan_alignedPtrInt172 to ptr
  %cusan_exactSize174 = load i64, ptr %cusan_alignedPtr173, align 8
  %cusan_bound175 = add i64 %cusan_rawPtrInt156, 8
  %cusan_sizeBound176 = add i64 %cusan_alignedPtrInt172, %cusan_exactSize174
  %cusan_isInvalid177 = icmp ugt i64 %cusan_bound175, %cusan_sizeBound176
  %cusan_accessOff178 = sub i64 %cusan_rawPtrInt156, %cusan_alignedPtrInt172
  %cusan_isInvalidLeft179 = icmp slt i64 %cusan_accessOff178, 8
  %cusan_isInvalid180 = or i1 %cusan_isInvalid177, %cusan_isInvalidLeft179
  %cusan_isInvalidFinal181 = or i1 %cusan_isInvalid180, %cusan_isInvalidPtr155
  %cusan_isInvalidOrEpoch182 = or i1 %cusan_isInvalidFinal181, %cusan_isEpochInvalidOrPtr166
  br i1 %cusan_isInvalidOrEpoch182, label %cusan_warn183, label %mem.cont184, !prof !18

mem.cont184:                                      ; preds = %cusan_warn183, %mem.cont153
  %54 = load i64, ptr %cusan_rawPtr157, align 8, !cusan_instrumented !13
  %55 = icmp eq i32 %50, 0
  br i1 %55, label %68, label %56

56:                                               ; preds = %mem.cont184
  %57 = sub nuw nsw i32 64, %50
  %58 = zext nneg i32 %50 to i64
  %59 = shl i64 %54, %58
  %60 = zext nneg i32 %57 to i64
  %61 = lshr i64 %52, %60
  %62 = or i64 %59, %61
  %63 = shl i64 %52, %58
  %64 = getelementptr inbounds nuw i8, ptr %cusan_allocaTaggedShiftedPtr, i64 8, !origUse0 !448
  %cusan_origPtrInt61 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64
  %cusan_gepPtrInt62 = ptrtoint ptr %64 to i64
  %cusan_isLocalShifted63 = lshr i64 %cusan_origPtrInt61, 47
  %cusan_isLocal64 = and i64 %cusan_isLocalShifted63, 1
  %cusan_dynOff65 = mul i64 %cusan_isLocal64, 7
  %cusan_dynOff66 = add i64 %cusan_dynOff65, 41
  %cusan_tagPart67 = lshr i64 %cusan_origPtrInt61, %cusan_dynOff66
  %cusan_tag68 = and i64 %cusan_tagPart67, 63
  %cusan_shiftBaseSize69 = add i64 %cusan_tag68, 3
  %cusan_leastBits70 = xor i64 %cusan_origPtrInt61, %cusan_gepPtrInt62
  %cusan_isInvalid71 = lshr i64 %cusan_leastBits70, %cusan_shiftBaseSize69
  %cusan_isInvalidCmp72 = icmp ugt i64 %cusan_isInvalid71, 0
  %cusan_isInvalidZExt73 = zext i1 %cusan_isInvalidCmp72 to i64
  %cusan_isInvalidShifted74 = shl i64 %cusan_isInvalidZExt73, 63
  %cusan_newGEPInt75 = or i64 %cusan_gepPtrInt62, %cusan_isInvalidShifted74
  %cusan_newGEP76 = inttoptr i64 %cusan_newGEPInt75 to ptr
  %cusan_ptrInt185 = ptrtoint ptr %cusan_newGEP76 to i64
  %cusan_isInvalidPtr186 = icmp uge i64 %cusan_ptrInt185, -9223372036854775808
  %cusan_rawPtrInt187 = and i64 %cusan_ptrInt185, -1152780767118491649
  %cusan_rawPtr188 = inttoptr i64 %cusan_rawPtrInt187 to ptr
  %cusan_isLocalShifted189 = lshr i64 %cusan_ptrInt185, 47
  %cusan_isLocal190 = and i64 %cusan_isLocalShifted189, 1
  %cusan_dynOff191 = mul i64 %cusan_isLocal190, 7
  %cusan_dynOff192 = add i64 %cusan_dynOff191, 41
  %cusan_ptrEpoch193 = lshr i64 %cusan_ptrInt185, 54
  %cusan_ptrEpochCast194 = trunc i64 %cusan_ptrEpoch193 to i8
  %cusan_isEpochInvalid195 = icmp ugt i8 %cusan_ptrEpochCast194, %cusan_epochRem
  %cusan_isLocali1196 = trunc i64 %cusan_isLocal190 to i1
  %cusan_isEpochInvalidOrPtr197 = and i1 %cusan_isEpochInvalid195, %cusan_isLocali1196
  %cusan_tagPart198 = lshr i64 %cusan_ptrInt185, %cusan_dynOff192
  %cusan_tag199 = and i64 %cusan_tagPart198, 63
  %cusan_alignMask200 = shl i64 8, %cusan_tag199
  %cusan_alignMask201 = sub i64 %cusan_alignMask200, 1
  %cusan_alignMask202 = xor i64 %cusan_alignMask201, -1
  %cusan_alignedPtrInt203 = and i64 %cusan_rawPtrInt187, %cusan_alignMask202
  %cusan_alignedPtr204 = inttoptr i64 %cusan_alignedPtrInt203 to ptr
  %cusan_exactSize205 = load i64, ptr %cusan_alignedPtr204, align 8
  %cusan_bound206 = add i64 %cusan_rawPtrInt187, 8
  %cusan_sizeBound207 = add i64 %cusan_alignedPtrInt203, %cusan_exactSize205
  %cusan_isInvalid208 = icmp ugt i64 %cusan_bound206, %cusan_sizeBound207
  %cusan_accessOff209 = sub i64 %cusan_rawPtrInt187, %cusan_alignedPtrInt203
  %cusan_isInvalidLeft210 = icmp slt i64 %cusan_accessOff209, 8
  %cusan_isInvalid211 = or i1 %cusan_isInvalid208, %cusan_isInvalidLeft210
  %cusan_isInvalidFinal212 = or i1 %cusan_isInvalid211, %cusan_isInvalidPtr186
  %cusan_isInvalidOrEpoch213 = or i1 %cusan_isInvalidFinal212, %cusan_isEpochInvalidOrPtr197
  br i1 %cusan_isInvalidOrEpoch213, label %cusan_warn214, label %mem.cont215, !prof !18

mem.cont215:                                      ; preds = %cusan_warn214, %56
  %65 = load i64, ptr %cusan_rawPtr188, align 8, !cusan_instrumented !13
  %66 = lshr i64 %65, %60
  %67 = or i64 %66, %63
  br label %68

68:                                               ; preds = %mem.cont215, %mem.cont184
  %69 = phi i64 [ %62, %mem.cont215 ], [ %54, %mem.cont184 ]
  %70 = phi i64 [ %67, %mem.cont215 ], [ %52, %mem.cont184 ]
  %71 = lshr i64 %69, 62
  %72 = trunc nuw nsw i64 %71 to i32
  %73 = tail call i64 @llvm.fshl.i64(i64 %69, i64 %70, i64 2)
  %74 = shl i64 %70, 2
  %75 = lshr i64 %73, 63
  %76 = trunc nuw nsw i64 %75 to i32
  %77 = add nuw nsw i32 %76, %72
  %78 = icmp eq i32 %16, 0
  %79 = sub nsw i32 0, %77
  %80 = select i1 %78, i32 %77, i32 %79
  %cusan_ptrInt216 = ptrtoint ptr %1 to i64
  %cusan_isInvalidPtr217 = icmp uge i64 %cusan_ptrInt216, -9223372036854775808
  %cusan_rawPtrInt218 = and i64 %cusan_ptrInt216, -1152780767118491649
  %cusan_rawPtr219 = inttoptr i64 %cusan_rawPtrInt218 to ptr
  %cusan_isLocalShifted220 = lshr i64 %cusan_ptrInt216, 47
  %cusan_isLocal221 = and i64 %cusan_isLocalShifted220, 1
  %cusan_dynOff222 = mul i64 %cusan_isLocal221, 7
  %cusan_dynOff223 = add i64 %cusan_dynOff222, 41
  %cusan_ptrEpoch224 = lshr i64 %cusan_ptrInt216, 54
  %cusan_ptrEpochCast225 = trunc i64 %cusan_ptrEpoch224 to i8
  %cusan_isEpochInvalid226 = icmp ugt i8 %cusan_ptrEpochCast225, %cusan_epochRem
  %cusan_isLocali1227 = trunc i64 %cusan_isLocal221 to i1
  %cusan_isEpochInvalidOrPtr228 = and i1 %cusan_isEpochInvalid226, %cusan_isLocali1227
  %cusan_tagPart229 = lshr i64 %cusan_ptrInt216, %cusan_dynOff223
  %cusan_tag230 = and i64 %cusan_tagPart229, 63
  %cusan_alignMask231 = shl i64 8, %cusan_tag230
  %cusan_alignMask232 = sub i64 %cusan_alignMask231, 1
  %cusan_alignMask233 = xor i64 %cusan_alignMask232, -1
  %cusan_alignedPtrInt234 = and i64 %cusan_rawPtrInt218, %cusan_alignMask233
  %cusan_alignedPtr235 = inttoptr i64 %cusan_alignedPtrInt234 to ptr
  %cusan_exactSize236 = load i64, ptr %cusan_alignedPtr235, align 8
  %cusan_bound237 = add i64 %cusan_rawPtrInt218, 4
  %cusan_sizeBound238 = add i64 %cusan_alignedPtrInt234, %cusan_exactSize236
  %cusan_isInvalid239 = icmp ugt i64 %cusan_bound237, %cusan_sizeBound238
  %cusan_accessOff240 = sub i64 %cusan_rawPtrInt218, %cusan_alignedPtrInt234
  %cusan_isInvalidLeft241 = icmp slt i64 %cusan_accessOff240, 8
  %cusan_isInvalid242 = or i1 %cusan_isInvalid239, %cusan_isInvalidLeft241
  %cusan_isInvalidFinal243 = or i1 %cusan_isInvalid242, %cusan_isInvalidPtr217
  %cusan_isInvalidOrEpoch244 = or i1 %cusan_isInvalidFinal243, %cusan_isEpochInvalidOrPtr228
  br i1 %cusan_isInvalidOrEpoch244, label %cusan_warn245, label %mem.cont246, !prof !18

mem.cont246:                                      ; preds = %cusan_warn245, %68
  store i32 %80, ptr %cusan_rawPtr219, align 4, !cusan_instrumented !13
  %81 = icmp sgt i64 %73, -1
  br i1 %81, label %87, label %82

82:                                               ; preds = %mem.cont246
  %83 = xor i32 %16, -2147483648
  %84 = tail call { i64, i64 } asm "{\0A\09.reg .u32 r0, r1, r2, r3, a0, a1, a2, a3, b0, b1, b2, b3;\0A\09mov.b64         {a0,a1}, $2;\0A\09mov.b64         {a2,a3}, $3;\0A\09mov.b64         {b0,b1}, $4;\0A\09mov.b64         {b2,b3}, $5;\0A\09sub.cc.u32      r0, a0, b0; \0A\09subc.cc.u32     r1, a1, b1; \0A\09subc.cc.u32     r2, a2, b2; \0A\09subc.u32        r3, a3, b3; \0A\09mov.b64         $0, {r0,r1};\0A\09mov.b64         $1, {r2,r3};\0A\09}", "=l,=l,l,l,l,l"(i64 0, i64 0, i64 %74, i64 %73) #18, !srcloc !451
  %85 = extractvalue { i64, i64 } %84, 0
  %86 = extractvalue { i64, i64 } %84, 1
  br label %87

87:                                               ; preds = %82, %mem.cont246
  %88 = phi i64 [ %86, %82 ], [ %73, %mem.cont246 ]
  %89 = phi i64 [ %85, %82 ], [ %74, %mem.cont246 ]
  %90 = phi i32 [ %83, %82 ], [ %16, %mem.cont246 ]
  %91 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %88, i1 false)
  %92 = freeze i64 %89
  %93 = tail call i64 @llvm.fshl.i64(i64 %88, i64 %92, i64 %91)
  %94 = tail call { i64, i64 } asm "{\0A\09.reg .u32 r0, r1, r2, r3, alo, ahi, blo, bhi;\0A\09mov.b64         {alo,ahi}, $2;   \0A\09mov.b64         {blo,bhi}, $3;   \0A\09mul.lo.u32      r0, alo, blo;    \0A\09mul.hi.u32      r1, alo, blo;    \0A\09mad.lo.cc.u32   r1, alo, bhi, r1;\0A\09madc.hi.u32     r2, alo, bhi,  0;\0A\09mad.lo.cc.u32   r1, ahi, blo, r1;\0A\09madc.hi.cc.u32  r2, ahi, blo, r2;\0A\09madc.hi.u32     r3, ahi, bhi,  0;\0A\09mad.lo.cc.u32   r2, ahi, bhi, r2;\0A\09addc.u32        r3, r3,  0;      \0A\09mov.b64         $0, {r0,r1};     \0A\09mov.b64         $1, {r2,r3};     \0A\09}", "=l,=l,l,l"(i64 %93, i64 -3958705157555305931) #18, !srcloc !452
  %95 = extractvalue { i64, i64 } %94, 1
  %96 = icmp sgt i64 %95, 0
  br i1 %96, label %97, label %102

97:                                               ; preds = %87
  %98 = add nuw nsw i64 %91, 1
  %99 = extractvalue { i64, i64 } %94, 0
  %100 = tail call { i64, i64 } asm "{\0A\09.reg .u32 r0, r1, r2, r3, a0, a1, a2, a3, b0, b1, b2, b3;\0A\09mov.b64         {a0,a1}, $2;\0A\09mov.b64         {a2,a3}, $3;\0A\09mov.b64         {b0,b1}, $4;\0A\09mov.b64         {b2,b3}, $5;\0A\09add.cc.u32      r0, a0, b0; \0A\09addc.cc.u32     r1, a1, b1; \0A\09addc.cc.u32     r2, a2, b2; \0A\09addc.u32        r3, a3, b3; \0A\09mov.b64         $0, {r0,r1};\0A\09mov.b64         $1, {r2,r3};\0A\09}", "=l,=l,l,l,l,l"(i64 %99, i64 %95, i64 %99, i64 %95) #18, !srcloc !453
  %101 = extractvalue { i64, i64 } %100, 1
  br label %102

102:                                              ; preds = %97, %87
  %103 = phi i64 [ %101, %97 ], [ %95, %87 ]
  %104 = phi i64 [ %98, %97 ], [ %91, %87 ]
  %105 = zext i32 %90 to i64
  %106 = shl nuw i64 %105, 32
  %107 = add i64 %103, 1
  %108 = lshr i64 %107, 10
  %109 = add nuw nsw i64 %108, 1
  %110 = lshr i64 %109, 1
  %111 = shl nuw nsw i64 %104, 52
  %reass.sub = sub nsw i64 %110, %111
  %112 = add nsw i64 %reass.sub, 4602678819172646912
  %113 = or i64 %112, %106
  %114 = bitcast i64 %113 to double
  br label %115

115:                                              ; preds = %102, %2
  %116 = phi double [ %114, %102 ], [ %0, %2 ]
  ret double %116

cusan_warn:                                       ; preds = %.preheader
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont

cusan_warn90:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont91

cusan_warn121:                                    ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont122

cusan_warn152:                                    ; preds = %mem.cont122
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont153

cusan_warn183:                                    ; preds = %mem.cont153
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont184

cusan_warn214:                                    ; preds = %56
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont215

cusan_warn245:                                    ; preds = %68
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont246
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.lohi.i2d(i32, i32) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctlz.i64(i64, i1 immarg) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare double @llvm.nvvm.rcp.approx.ftz.d(double) #13

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.add.rn.d(double, double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fma.f64(double, double, double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #14

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #14

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #15 {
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
define void @cusan_dummy_warning() local_unnamed_addr #15 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #16

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #16

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #16

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #16

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #16

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #16

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #16

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #16

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #16

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #3 = { nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #4 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #7 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #8 = { convergent nocallback nounwind }
attributes #9 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #10 = { convergent norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { noinline nounwind memory(argmem: write) "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #13 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #14 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #15 = { alwaysinline }
attributes #16 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #17 = { nounwind }
attributes #18 = { nounwind memory(none) }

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
!7 = !DIFile(filename: "ex_particle_CUDA_float_seq.cu", directory: "/home/john/nvidia/rodinia/cuda/particlefilter")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "calcLikelihoodSum", scope: !7, file: !7, line: 85, type: !12, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 88, column: 19, scope: !11)
!15 = !DILocation(line: 88, column: 5, scope: !11)
!16 = !DILocation(line: 89, column: 63, scope: !11)
!17 = !DILocation(line: 89, column: 43, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !{!20, !20, i64 0}
!20 = !{!"int", !21, i64 0}
!21 = !{!"omnipotent char", !22, i64 0}
!22 = !{!"Simple C++ TBAA"}
!23 = !DILocation(line: 89, column: 41, scope: !11)
!24 = !{!21, !21, i64 0}
!25 = !DILocation(line: 89, column: 69, scope: !11)
!26 = !DILocation(line: 89, column: 40, scope: !11)
!27 = !DILocation(line: 236, column: 54, scope: !28, inlinedAt: !30)
!28 = distinct !DISubprogram(name: "powi", scope: !29, file: !29, line: 236, type: !12, scopeLine: 236, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!30 = distinct !DILocation(line: 168, column: 10, scope: !31, inlinedAt: !33)
!31 = distinct !DISubprogram(name: "pow", scope: !32, file: !32, line: 167, type: !12, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!33 = distinct !DILocation(line: 89, column: 27, scope: !11)
!34 = !DILocation(line: 89, column: 124, scope: !11)
!35 = !DILocation(line: 89, column: 95, scope: !11)
!36 = !DILocation(line: 236, column: 54, scope: !28, inlinedAt: !37)
!37 = distinct !DILocation(line: 168, column: 10, scope: !31, inlinedAt: !38)
!38 = distinct !DILocation(line: 89, column: 82, scope: !11)
!39 = !DILocation(line: 89, column: 80, scope: !11)
!40 = !DILocation(line: 89, column: 136, scope: !11)
!41 = !DILocation(line: 89, column: 23, scope: !11)
!42 = !DILocation(line: 88, column: 31, scope: !11)
!43 = distinct !{!43, !15, !44, !45}
!44 = !DILocation(line: 89, column: 138, scope: !11)
!45 = !{!"llvm.loop.mustprogress"}
!46 = !DILocation(line: 90, column: 5, scope: !11)
!47 = !DILocation(line: 0, scope: !11)
!48 = distinct !DISubprogram(name: "cdfCalc", scope: !7, file: !7, line: 100, type: !12, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!49 = !DILocation(line: 102, column: 14, scope: !48)
!50 = !{!51, !51, i64 0}
!51 = !{!"double", !21, i64 0}
!52 = !DILocation(line: 102, column: 12, scope: !48)
!53 = !DILocation(line: 103, column: 19, scope: !48)
!54 = !DILocation(line: 103, column: 5, scope: !48)
!55 = !DILocation(line: 104, column: 31, scope: !48)
!56 = !DILocation(line: 104, column: 18, scope: !48)
!57 = !DILocation(line: 104, column: 29, scope: !48)
!58 = !DILocation(line: 104, column: 16, scope: !48)
!59 = !DILocation(line: 103, column: 34, scope: !48)
!60 = distinct !{!60, !54, !61, !45}
!61 = !DILocation(line: 105, column: 5, scope: !48)
!62 = distinct !{!62, !63}
!63 = !{!"llvm.loop.unroll.disable"}
!64 = !DILocation(line: 106, column: 1, scope: !48)
!65 = distinct !DISubprogram(name: "d_randu", scope: !7, file: !7, line: 113, type: !12, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!66 = !DILocation(line: 118, column: 19, scope: !65)
!67 = !DILocation(line: 118, column: 17, scope: !65)
!68 = !DILocation(line: 118, column: 31, scope: !65)
!69 = !DILocation(line: 119, column: 23, scope: !65)
!70 = !DILocation(line: 119, column: 17, scope: !65)
!71 = !DILocation(line: 121, column: 17, scope: !65)
!72 = !DILocation(line: 121, column: 29, scope: !65)
!73 = !DILocation(line: 61, column: 45, scope: !74, inlinedAt: !75)
!74 = distinct !DISubprogram(name: "fabs", scope: !29, file: !29, line: 61, type: !12, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!75 = distinct !DILocation(line: 121, column: 12, scope: !65)
!76 = !DILocation(line: 121, column: 5, scope: !65)
!77 = distinct !DISubprogram(name: "d_randn", scope: !7, file: !7, line: 164, type: !12, scopeLine: 164, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!78 = !DILocation(line: 118, column: 19, scope: !65, inlinedAt: !79)
!79 = distinct !DILocation(line: 167, column: 16, scope: !77)
!80 = !DILocation(line: 118, column: 17, scope: !65, inlinedAt: !79)
!81 = !DILocation(line: 118, column: 31, scope: !65, inlinedAt: !79)
!82 = !DILocation(line: 119, column: 23, scope: !65, inlinedAt: !79)
!83 = !DILocation(line: 121, column: 17, scope: !65, inlinedAt: !79)
!84 = !DILocation(line: 121, column: 29, scope: !65, inlinedAt: !79)
!85 = !DILocation(line: 61, column: 45, scope: !74, inlinedAt: !86)
!86 = distinct !DILocation(line: 121, column: 12, scope: !65, inlinedAt: !79)
!87 = !DILocation(line: 118, column: 17, scope: !65, inlinedAt: !88)
!88 = distinct !DILocation(line: 168, column: 16, scope: !77)
!89 = !DILocation(line: 118, column: 31, scope: !65, inlinedAt: !88)
!90 = !DILocation(line: 119, column: 23, scope: !65, inlinedAt: !88)
!91 = !DILocation(line: 119, column: 17, scope: !65, inlinedAt: !88)
!92 = !DILocation(line: 121, column: 17, scope: !65, inlinedAt: !88)
!93 = !DILocation(line: 121, column: 29, scope: !65, inlinedAt: !88)
!94 = !DILocation(line: 61, column: 45, scope: !74, inlinedAt: !95)
!95 = distinct !DILocation(line: 121, column: 12, scope: !65, inlinedAt: !88)
!96 = !DILocation(line: 169, column: 32, scope: !77)
!97 = !DILocation(line: 86, column: 44, scope: !98, inlinedAt: !99)
!98 = distinct !DISubprogram(name: "cos", scope: !29, file: !29, line: 86, type: !12, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!99 = distinct !DILocation(line: 169, column: 21, scope: !77)
!100 = !{i64 94162843755552}
!101 = !DILocation(line: 175, column: 44, scope: !102, inlinedAt: !103)
!102 = distinct !DISubprogram(name: "log", scope: !29, file: !29, line: 175, type: !12, scopeLine: 175, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!103 = distinct !DILocation(line: 170, column: 22, scope: !77)
!104 = !DILocation(line: 170, column: 20, scope: !77)
!105 = !DILocation(line: 317, column: 45, scope: !106, inlinedAt: !107)
!106 = distinct !DISubprogram(name: "sqrt", scope: !29, file: !29, line: 317, type: !12, scopeLine: 317, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!107 = distinct !DILocation(line: 171, column: 12, scope: !77)
!108 = !DILocation(line: 171, column: 21, scope: !77)
!109 = !DILocation(line: 171, column: 5, scope: !77)
!110 = distinct !DISubprogram(name: "updateWeights", scope: !7, file: !7, line: 181, type: !12, scopeLine: 181, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!111 = !DILocation(line: 184, column: 19, scope: !110)
!112 = !DILocation(line: 184, column: 5, scope: !110)
!113 = !DILocation(line: 185, column: 22, scope: !110)
!114 = !DILocation(line: 185, column: 39, scope: !110)
!115 = !DILocation(line: 108, column: 44, scope: !116, inlinedAt: !117)
!116 = distinct !DISubprogram(name: "exp", scope: !29, file: !29, line: 108, type: !12, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!117 = distinct !DILocation(line: 185, column: 35, scope: !110)
!118 = !DILocation(line: 185, column: 33, scope: !110)
!119 = !DILocation(line: 185, column: 20, scope: !110)
!120 = !DILocation(line: 186, column: 13, scope: !110)
!121 = !DILocation(line: 184, column: 34, scope: !110)
!122 = distinct !{!122, !112, !123, !45}
!123 = !DILocation(line: 187, column: 5, scope: !110)
!124 = !DILocation(line: 188, column: 5, scope: !110)
!125 = !DILocation(line: 0, scope: !110)
!126 = distinct !DISubprogram(name: "findIndexBin", scope: !7, file: !7, line: 191, type: !12, scopeLine: 191, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!127 = !DILocation(line: 192, column: 18, scope: !126)
!128 = !DILocation(line: 195, column: 5, scope: !126)
!129 = !DILocation(line: 196, column: 47, scope: !126)
!130 = !DILocation(line: 196, column: 61, scope: !126)
!131 = !DILocation(line: 196, column: 34, scope: !126)
!132 = !DILocation(line: 197, column: 13, scope: !126)
!133 = !DILocation(line: 197, column: 30, scope: !126)
!134 = !DILocation(line: 198, column: 29, scope: !126)
!135 = !DILocation(line: 200, column: 22, scope: !126)
!136 = !DILocation(line: 200, column: 43, scope: !126)
!137 = !DILocation(line: 202, column: 43, scope: !126)
!138 = !DILocation(line: 203, column: 17, scope: !126)
!139 = !DILocation(line: 0, scope: !126)
!140 = !DILocation(line: 203, column: 24, scope: !126)
!141 = !DILocation(line: 203, column: 41, scope: !126)
!142 = !DILocation(line: 203, column: 50, scope: !126)
!143 = !DILocation(line: 204, column: 32, scope: !126)
!144 = distinct !{!144, !138, !143, !45}
!145 = !DILocation(line: 205, column: 28, scope: !126)
!146 = !DILocation(line: 206, column: 17, scope: !126)
!147 = !DILocation(line: 209, column: 30, scope: !126)
!148 = !DILocation(line: 195, column: 21, scope: !126)
!149 = distinct !{!149, !128, !150, !45}
!150 = !DILocation(line: 213, column: 5, scope: !126)
!151 = !DILocation(line: 215, column: 1, scope: !126)
!152 = distinct !DISubprogram(name: "dev_round_double", scope: !7, file: !7, line: 221, type: !12, scopeLine: 221, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!153 = !DILocation(line: 222, column: 26, scope: !152)
!154 = !DILocation(line: 223, column: 17, scope: !152)
!155 = !DILocation(line: 227, column: 1, scope: !152)
!156 = distinct !DISubprogram(name: "find_index_kernel", scope: !7, file: !7, line: 240, type: !12, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!157 = !DILocation(line: 66, column: 3, scope: !158, inlinedAt: !160)
!158 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !159, file: !159, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!159 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!160 = distinct !DILocation(line: 241, column: 20, scope: !156)
!161 = !DILocation(line: 79, column: 3, scope: !162, inlinedAt: !163)
!162 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !159, file: !159, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!163 = distinct !DILocation(line: 242, column: 13, scope: !156)
!164 = !DILocation(line: 242, column: 24, scope: !156)
!165 = !DILocation(line: 53, column: 3, scope: !166, inlinedAt: !167)
!166 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !159, file: !159, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!167 = distinct !DILocation(line: 242, column: 37, scope: !156)
!168 = !DILocation(line: 242, column: 35, scope: !156)
!169 = !DILocation(line: 244, column: 11, scope: !156)
!170 = !DILocation(line: 249, column: 23, scope: !156)
!171 = !DILocation(line: 249, column: 9, scope: !156)
!172 = !DILocation(line: 250, column: 17, scope: !156)
!173 = !DILocation(line: 250, column: 24, scope: !156)
!174 = !DILocation(line: 249, column: 38, scope: !156)
!175 = distinct !{!175, !171, !176, !45}
!176 = !DILocation(line: 254, column: 9, scope: !156)
!177 = !DILocation(line: 255, column: 19, scope: !156)
!178 = !DILocation(line: 0, scope: !156)
!179 = !DILocation(line: 259, column: 17, scope: !156)
!180 = !DILocation(line: 259, column: 9, scope: !156)
!181 = !DILocation(line: 259, column: 15, scope: !156)
!182 = !DILocation(line: 260, column: 17, scope: !156)
!183 = !DILocation(line: 260, column: 9, scope: !156)
!184 = !DILocation(line: 260, column: 15, scope: !156)
!185 = !DILocation(line: 264, column: 5, scope: !156)
!186 = !DILocation(line: 265, column: 5, scope: !156)
!187 = !DILocation(line: 266, column: 1, scope: !156)
!188 = distinct !DISubprogram(name: "normalize_weights_kernel", scope: !7, file: !7, line: 268, type: !12, scopeLine: 268, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!189 = !DILocation(line: 66, column: 3, scope: !158, inlinedAt: !190)
!190 = distinct !DILocation(line: 269, column: 20, scope: !188)
!191 = !DILocation(line: 79, column: 3, scope: !162, inlinedAt: !192)
!192 = distinct !DILocation(line: 270, column: 13, scope: !188)
!193 = !DILocation(line: 270, column: 24, scope: !188)
!194 = !DILocation(line: 53, column: 3, scope: !166, inlinedAt: !195)
!195 = distinct !DILocation(line: 270, column: 37, scope: !188)
!196 = !DILocation(line: 270, column: 35, scope: !188)
!197 = !DILocation(line: 273, column: 10, scope: !188)
!198 = !DILocation(line: 274, column: 22, scope: !188)
!199 = !DILocation(line: 274, column: 20, scope: !188)
!200 = !DILocation(line: 274, column: 9, scope: !188)
!201 = !DILocation(line: 276, column: 5, scope: !188)
!202 = !DILocation(line: 278, column: 11, scope: !188)
!203 = !DILocation(line: 279, column: 22, scope: !188)
!204 = !DILocation(line: 279, column: 35, scope: !188)
!205 = !DILocation(line: 279, column: 33, scope: !188)
!206 = !DILocation(line: 279, column: 20, scope: !188)
!207 = !DILocation(line: 280, column: 5, scope: !188)
!208 = !DILocation(line: 282, column: 5, scope: !188)
!209 = !DILocation(line: 284, column: 11, scope: !188)
!210 = !DILocation(line: 102, column: 14, scope: !48, inlinedAt: !211)
!211 = distinct !DILocation(line: 285, column: 9, scope: !188)
!212 = !DILocation(line: 102, column: 12, scope: !48, inlinedAt: !211)
!213 = !DILocation(line: 103, column: 19, scope: !48, inlinedAt: !211)
!214 = !DILocation(line: 103, column: 5, scope: !48, inlinedAt: !211)
!215 = !DILocation(line: 104, column: 31, scope: !48, inlinedAt: !211)
!216 = !DILocation(line: 104, column: 18, scope: !48, inlinedAt: !211)
!217 = !DILocation(line: 104, column: 29, scope: !48, inlinedAt: !211)
!218 = !DILocation(line: 104, column: 16, scope: !48, inlinedAt: !211)
!219 = !DILocation(line: 103, column: 34, scope: !48, inlinedAt: !211)
!220 = distinct !{!220, !214, !221, !45}
!221 = !DILocation(line: 105, column: 5, scope: !48, inlinedAt: !211)
!222 = distinct !{!222, !63}
!223 = !DILocation(line: 286, column: 31, scope: !188)
!224 = !DILocation(line: 286, column: 19, scope: !188)
!225 = !DILocation(line: 118, column: 19, scope: !65, inlinedAt: !226)
!226 = distinct !DILocation(line: 286, column: 48, scope: !188)
!227 = !DILocation(line: 118, column: 17, scope: !65, inlinedAt: !226)
!228 = !DILocation(line: 118, column: 31, scope: !65, inlinedAt: !226)
!229 = !DILocation(line: 119, column: 23, scope: !65, inlinedAt: !226)
!230 = !DILocation(line: 119, column: 17, scope: !65, inlinedAt: !226)
!231 = !DILocation(line: 121, column: 17, scope: !65, inlinedAt: !226)
!232 = !DILocation(line: 121, column: 29, scope: !65, inlinedAt: !226)
!233 = !DILocation(line: 61, column: 45, scope: !74, inlinedAt: !234)
!234 = distinct !DILocation(line: 121, column: 12, scope: !65, inlinedAt: !226)
!235 = !DILocation(line: 286, column: 46, scope: !188)
!236 = !DILocation(line: 286, column: 14, scope: !188)
!237 = !DILocation(line: 287, column: 5, scope: !188)
!238 = !DILocation(line: 289, column: 5, scope: !188)
!239 = !DILocation(line: 291, column: 10, scope: !188)
!240 = !DILocation(line: 292, column: 14, scope: !188)
!241 = !DILocation(line: 292, column: 12, scope: !188)
!242 = !DILocation(line: 292, column: 9, scope: !188)
!243 = !DILocation(line: 294, column: 5, scope: !188)
!244 = !DILocation(line: 296, column: 11, scope: !188)
!245 = !DILocation(line: 297, column: 16, scope: !188)
!246 = !DILocation(line: 297, column: 21, scope: !188)
!247 = !DILocation(line: 297, column: 35, scope: !188)
!248 = !DILocation(line: 297, column: 23, scope: !188)
!249 = !DILocation(line: 297, column: 19, scope: !188)
!250 = !DILocation(line: 297, column: 9, scope: !188)
!251 = !DILocation(line: 297, column: 14, scope: !188)
!252 = !DILocation(line: 298, column: 5, scope: !188)
!253 = !DILocation(line: 299, column: 1, scope: !188)
!254 = distinct !DISubprogram(name: "sum_kernel", scope: !7, file: !7, line: 301, type: !12, scopeLine: 301, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!255 = !DILocation(line: 66, column: 3, scope: !158, inlinedAt: !256)
!256 = distinct !DILocation(line: 302, column: 20, scope: !254)
!257 = !DILocation(line: 79, column: 3, scope: !162, inlinedAt: !258)
!258 = distinct !DILocation(line: 303, column: 13, scope: !254)
!259 = !DILocation(line: 303, column: 24, scope: !254)
!260 = !DILocation(line: 53, column: 3, scope: !166, inlinedAt: !261)
!261 = distinct !DILocation(line: 303, column: 37, scope: !254)
!262 = !DILocation(line: 305, column: 11, scope: !254)
!263 = !DILocation(line: 308, column: 40, scope: !254)
!264 = !DILocation(line: 308, column: 51, scope: !254)
!265 = !DILocation(line: 78, column: 45, scope: !266, inlinedAt: !267)
!266 = distinct !DISubprogram(name: "ceil", scope: !29, file: !29, line: 78, type: !12, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!267 = distinct !DILocation(line: 308, column: 26, scope: !254)
!268 = !DILocation(line: 308, column: 26, scope: !254)
!269 = !DILocation(line: 309, column: 23, scope: !254)
!270 = !DILocation(line: 309, column: 9, scope: !254)
!271 = !DILocation(line: 310, column: 20, scope: !254)
!272 = !DILocation(line: 310, column: 17, scope: !254)
!273 = !DILocation(line: 309, column: 38, scope: !254)
!274 = distinct !{!274, !270, !275, !45}
!275 = !DILocation(line: 311, column: 9, scope: !254)
!276 = distinct !{!276, !63}
!277 = !DILocation(line: 312, column: 25, scope: !254)
!278 = !DILocation(line: 0, scope: !254)
!279 = !DILocation(line: 313, column: 5, scope: !254)
!280 = !DILocation(line: 314, column: 1, scope: !254)
!281 = distinct !DISubprogram(name: "likelihood_kernel", scope: !7, file: !7, line: 334, type: !12, scopeLine: 334, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!282 = !DILocation(line: 66, column: 3, scope: !158, inlinedAt: !283)
!283 = distinct !DILocation(line: 335, column: 20, scope: !281)
!284 = !DILocation(line: 79, column: 3, scope: !162, inlinedAt: !285)
!285 = distinct !DILocation(line: 336, column: 13, scope: !281)
!286 = !DILocation(line: 336, column: 24, scope: !281)
!287 = !DILocation(line: 53, column: 3, scope: !166, inlinedAt: !288)
!288 = distinct !DILocation(line: 336, column: 37, scope: !281)
!289 = !DILocation(line: 336, column: 35, scope: !281)
!290 = !DILocation(line: 341, column: 11, scope: !281)
!291 = !DILocation(line: 342, column: 21, scope: !281)
!292 = !DILocation(line: 342, column: 9, scope: !281)
!293 = !DILocation(line: 342, column: 19, scope: !281)
!294 = !DILocation(line: 343, column: 21, scope: !281)
!295 = !DILocation(line: 343, column: 9, scope: !281)
!296 = !DILocation(line: 343, column: 19, scope: !281)
!297 = !DILocation(line: 345, column: 36, scope: !281)
!298 = !DILocation(line: 345, column: 24, scope: !281)
!299 = !DILocation(line: 345, column: 9, scope: !281)
!300 = !DILocation(line: 345, column: 20, scope: !281)
!301 = !DILocation(line: 347, column: 21, scope: !281)
!302 = !DILocation(line: 347, column: 31, scope: !281)
!303 = !DILocation(line: 118, column: 19, scope: !65, inlinedAt: !304)
!304 = distinct !DILocation(line: 167, column: 16, scope: !77, inlinedAt: !305)
!305 = distinct !DILocation(line: 347, column: 45, scope: !281)
!306 = !DILocation(line: 118, column: 17, scope: !65, inlinedAt: !304)
!307 = !DILocation(line: 118, column: 31, scope: !65, inlinedAt: !304)
!308 = !DILocation(line: 119, column: 23, scope: !65, inlinedAt: !304)
!309 = !DILocation(line: 121, column: 17, scope: !65, inlinedAt: !304)
!310 = !DILocation(line: 121, column: 29, scope: !65, inlinedAt: !304)
!311 = !DILocation(line: 61, column: 45, scope: !74, inlinedAt: !312)
!312 = distinct !DILocation(line: 121, column: 12, scope: !65, inlinedAt: !304)
!313 = !DILocation(line: 118, column: 17, scope: !65, inlinedAt: !314)
!314 = distinct !DILocation(line: 168, column: 16, scope: !77, inlinedAt: !305)
!315 = !DILocation(line: 118, column: 31, scope: !65, inlinedAt: !314)
!316 = !DILocation(line: 119, column: 23, scope: !65, inlinedAt: !314)
!317 = !DILocation(line: 121, column: 17, scope: !65, inlinedAt: !314)
!318 = !DILocation(line: 121, column: 29, scope: !65, inlinedAt: !314)
!319 = !DILocation(line: 61, column: 45, scope: !74, inlinedAt: !320)
!320 = distinct !DILocation(line: 121, column: 12, scope: !65, inlinedAt: !314)
!321 = !DILocation(line: 169, column: 32, scope: !77, inlinedAt: !305)
!322 = !DILocation(line: 86, column: 44, scope: !98, inlinedAt: !323)
!323 = distinct !DILocation(line: 169, column: 21, scope: !77, inlinedAt: !305)
!324 = !{i64 94162843994816}
!325 = !DILocation(line: 175, column: 44, scope: !102, inlinedAt: !326)
!326 = distinct !DILocation(line: 170, column: 22, scope: !77, inlinedAt: !305)
!327 = !DILocation(line: 170, column: 20, scope: !77, inlinedAt: !305)
!328 = !DILocation(line: 317, column: 45, scope: !106, inlinedAt: !329)
!329 = distinct !DILocation(line: 171, column: 12, scope: !77, inlinedAt: !305)
!330 = !DILocation(line: 171, column: 21, scope: !77, inlinedAt: !305)
!331 = !DILocation(line: 347, column: 43, scope: !281)
!332 = !DILocation(line: 347, column: 37, scope: !281)
!333 = !DILocation(line: 347, column: 19, scope: !281)
!334 = !DILocation(line: 348, column: 21, scope: !281)
!335 = !DILocation(line: 348, column: 31, scope: !281)
!336 = !DILocation(line: 118, column: 17, scope: !65, inlinedAt: !337)
!337 = distinct !DILocation(line: 167, column: 16, scope: !77, inlinedAt: !338)
!338 = distinct !DILocation(line: 348, column: 45, scope: !281)
!339 = !DILocation(line: 118, column: 31, scope: !65, inlinedAt: !337)
!340 = !DILocation(line: 119, column: 23, scope: !65, inlinedAt: !337)
!341 = !DILocation(line: 121, column: 17, scope: !65, inlinedAt: !337)
!342 = !DILocation(line: 121, column: 29, scope: !65, inlinedAt: !337)
!343 = !DILocation(line: 61, column: 45, scope: !74, inlinedAt: !344)
!344 = distinct !DILocation(line: 121, column: 12, scope: !65, inlinedAt: !337)
!345 = !DILocation(line: 118, column: 17, scope: !65, inlinedAt: !346)
!346 = distinct !DILocation(line: 168, column: 16, scope: !77, inlinedAt: !338)
!347 = !DILocation(line: 118, column: 31, scope: !65, inlinedAt: !346)
!348 = !DILocation(line: 119, column: 23, scope: !65, inlinedAt: !346)
!349 = !DILocation(line: 119, column: 17, scope: !65, inlinedAt: !346)
!350 = !DILocation(line: 121, column: 17, scope: !65, inlinedAt: !346)
!351 = !DILocation(line: 121, column: 29, scope: !65, inlinedAt: !346)
!352 = !DILocation(line: 61, column: 45, scope: !74, inlinedAt: !353)
!353 = distinct !DILocation(line: 121, column: 12, scope: !65, inlinedAt: !346)
!354 = !DILocation(line: 169, column: 32, scope: !77, inlinedAt: !338)
!355 = !DILocation(line: 86, column: 44, scope: !98, inlinedAt: !356)
!356 = distinct !DILocation(line: 169, column: 21, scope: !77, inlinedAt: !338)
!357 = !{i64 94162843994688}
!358 = !DILocation(line: 175, column: 44, scope: !102, inlinedAt: !359)
!359 = distinct !DILocation(line: 170, column: 22, scope: !77, inlinedAt: !338)
!360 = !DILocation(line: 170, column: 20, scope: !77, inlinedAt: !338)
!361 = !DILocation(line: 317, column: 45, scope: !106, inlinedAt: !362)
!362 = distinct !DILocation(line: 171, column: 12, scope: !77, inlinedAt: !338)
!363 = !DILocation(line: 171, column: 21, scope: !77, inlinedAt: !338)
!364 = !DILocation(line: 348, column: 43, scope: !281)
!365 = !DILocation(line: 348, column: 37, scope: !281)
!366 = !DILocation(line: 348, column: 19, scope: !281)
!367 = !DILocation(line: 350, column: 5, scope: !281)
!368 = !DILocation(line: 352, column: 5, scope: !281)
!369 = !DILocation(line: 354, column: 11, scope: !281)
!370 = !DILocation(line: 355, column: 23, scope: !281)
!371 = !DILocation(line: 355, column: 9, scope: !281)
!372 = !DILocation(line: 357, column: 58, scope: !281)
!373 = !DILocation(line: 357, column: 50, scope: !281)
!374 = !DILocation(line: 357, column: 48, scope: !281)
!375 = !DILocation(line: 358, column: 50, scope: !281)
!376 = !DILocation(line: 358, column: 48, scope: !281)
!377 = !DILocation(line: 360, column: 47, scope: !281)
!378 = !DILocation(line: 360, column: 60, scope: !281)
!379 = !DILocation(line: 360, column: 73, scope: !281)
!380 = !DILocation(line: 60, column: 38, scope: !381, inlinedAt: !382)
!381 = distinct !DISubprogram(name: "abs", scope: !29, file: !29, line: 60, type: !12, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!382 = distinct !DILocation(line: 360, column: 38, scope: !281)
!383 = !DILocation(line: 360, column: 31, scope: !281)
!384 = !DILocation(line: 360, column: 13, scope: !281)
!385 = !DILocation(line: 361, column: 40, scope: !281)
!386 = !DILocation(line: 0, scope: !281)
!387 = !DILocation(line: 355, column: 37, scope: !281)
!388 = distinct !{!388, !371, !389, !45}
!389 = !DILocation(line: 363, column: 9, scope: !281)
!390 = !DILocation(line: 88, column: 5, scope: !11, inlinedAt: !391)
!391 = distinct !DILocation(line: 364, column: 25, scope: !281)
!392 = !DILocation(line: 89, column: 63, scope: !11, inlinedAt: !391)
!393 = !DILocation(line: 89, column: 43, scope: !11, inlinedAt: !391)
!394 = !DILocation(line: 89, column: 41, scope: !11, inlinedAt: !391)
!395 = !DILocation(line: 89, column: 69, scope: !11, inlinedAt: !391)
!396 = !DILocation(line: 89, column: 40, scope: !11, inlinedAt: !391)
!397 = !DILocation(line: 236, column: 54, scope: !28, inlinedAt: !398)
!398 = distinct !DILocation(line: 168, column: 10, scope: !31, inlinedAt: !399)
!399 = distinct !DILocation(line: 89, column: 27, scope: !11, inlinedAt: !391)
!400 = !DILocation(line: 89, column: 124, scope: !11, inlinedAt: !391)
!401 = !DILocation(line: 89, column: 95, scope: !11, inlinedAt: !391)
!402 = !DILocation(line: 236, column: 54, scope: !28, inlinedAt: !403)
!403 = distinct !DILocation(line: 168, column: 10, scope: !31, inlinedAt: !404)
!404 = distinct !DILocation(line: 89, column: 82, scope: !11, inlinedAt: !391)
!405 = !DILocation(line: 89, column: 80, scope: !11, inlinedAt: !391)
!406 = !DILocation(line: 89, column: 136, scope: !11, inlinedAt: !391)
!407 = !DILocation(line: 89, column: 23, scope: !11, inlinedAt: !391)
!408 = !DILocation(line: 88, column: 31, scope: !11, inlinedAt: !391)
!409 = !DILocation(line: 88, column: 19, scope: !11, inlinedAt: !391)
!410 = distinct !{!410, !390, !411, !45}
!411 = !DILocation(line: 89, column: 138, scope: !11, inlinedAt: !391)
!412 = !DILocation(line: 364, column: 9, scope: !281)
!413 = !DILocation(line: 0, scope: !11, inlinedAt: !391)
!414 = !DILocation(line: 366, column: 41, scope: !281)
!415 = !DILocation(line: 366, column: 39, scope: !281)
!416 = !DILocation(line: 366, column: 23, scope: !281)
!417 = !DILocation(line: 368, column: 22, scope: !281)
!418 = !DILocation(line: 108, column: 44, scope: !116, inlinedAt: !419)
!419 = distinct !DILocation(line: 368, column: 35, scope: !281)
!420 = !DILocation(line: 368, column: 33, scope: !281)
!421 = !DILocation(line: 368, column: 20, scope: !281)
!422 = !DILocation(line: 370, column: 5, scope: !281)
!423 = !DILocation(line: 372, column: 5, scope: !281)
!424 = !DILocation(line: 372, column: 25, scope: !281)
!425 = !DILocation(line: 374, column: 5, scope: !281)
!426 = !DILocation(line: 376, column: 11, scope: !281)
!427 = !DILocation(line: 378, column: 31, scope: !281)
!428 = !DILocation(line: 378, column: 29, scope: !281)
!429 = !DILocation(line: 379, column: 5, scope: !281)
!430 = !DILocation(line: 381, column: 5, scope: !281)
!431 = !DILocation(line: 384, column: 45, scope: !281)
!432 = !DILocation(line: 384, column: 5, scope: !281)
!433 = !DILocation(line: 392, column: 21, scope: !281)
!434 = !DILocation(line: 384, scope: !281)
!435 = !DILocation(line: 385, column: 25, scope: !281)
!436 = !DILocation(line: 386, column: 36, scope: !281)
!437 = !DILocation(line: 386, column: 33, scope: !281)
!438 = !DILocation(line: 387, column: 9, scope: !281)
!439 = !DILocation(line: 389, column: 9, scope: !281)
!440 = distinct !{!440, !432, !441, !45}
!441 = !DILocation(line: 391, column: 5, scope: !281)
!442 = !DILocation(line: 393, column: 36, scope: !281)
!443 = !DILocation(line: 393, column: 34, scope: !281)
!444 = !DILocation(line: 394, column: 5, scope: !281)
!445 = !DILocation(line: 396, column: 5, scope: !281)
!446 = !DILocation(line: 399, column: 1, scope: !281)
!447 = !{i32 157615, i32 157619, i32 157688, i32 157736, i32 157784, i32 157832, i32 157880, i32 157928, i32 157976, i32 158024, i32 158072, i32 158120, i32 158168, i32 158216, i32 158264, i32 158312, i32 158360}
!448 = !{i64 94162843769760}
!449 = distinct !{!449, !450}
!450 = !{!"llvm.loop.unroll.count", i32 1}
!451 = !{i32 155349, i32 155353, i32 155424, i32 155466, i32 155508, i32 155550, i32 155592, i32 155634, i32 155676, i32 155718, i32 155760, i32 155802, i32 155844}
!452 = !{i32 156390, i32 156394, i32 156453, i32 156500, i32 156547, i32 156594, i32 156641, i32 156688, i32 156735, i32 156782, i32 156829, i32 156876, i32 156923, i32 156970, i32 157017, i32 157064}
!453 = !{i32 154151, i32 154155, i32 154226, i32 154268, i32 154310, i32 154352, i32 154394, i32 154436, i32 154478, i32 154520, i32 154562, i32 154604, i32 154646}
