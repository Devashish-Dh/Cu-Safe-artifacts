; ModuleID = 'kernel/kernel_gpu_cuda_wrapper.dev.ll'
source_filename = "kernel/kernel_gpu_cuda_wrapper.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.FOUR_VECTOR = type { double, double, double, double }
%struct.par_str = type { double }
%struct.dim_str = type { i32, i32, i32, i32, i64, i64, i64, i64, i64 }
%struct.box_str = type { i32, i32, i32, i32, i64, i32, [26 x %struct.nei_str] }
%struct.nei_str = type { i32, i32, i32, i32, i64 }

@_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared = internal unnamed_addr addrspace(3) global [100 x %struct.FOUR_VECTOR] undef, align 8
@_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared = internal unnamed_addr addrspace(3) global [100 x %struct.FOUR_VECTOR] undef, align 8
@_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9qB_shared = internal unnamed_addr addrspace(3) global [100 x double] undef, align 8
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_(ptr noundef readonly byval(%struct.par_str) align 8 captures(none) %0, ptr noundef readonly byval(%struct.dim_str) align 8 captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef captures(none) %5) local_unnamed_addr #0 !dbg !11 {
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
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !15
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !15
  %9 = add i32 %8, %7, !dbg !15
  %10 = add i32 %cusan_tid_x, %9, !dbg !15
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !15
  %12 = mul i32 %cusan_blk_z, %11, !dbg !15
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !15
  %14 = add i32 %13, %12, !dbg !15
  %15 = add i32 %cusan_blk_x, %14, !dbg !15
  %16 = mul i32 %15, %blockSize, !dbg !15
  %17 = add i32 %10, %16, !dbg !15
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !15
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !15
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !15
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !15
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !15
  %18 = add i64 %cusan_lowerV, 1, !dbg !15
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !15
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !15
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !15
  %cusan_isInvalid280 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !15
  br i1 %cusan_isInvalid280, label %cusan_warn, label %mem.cont, !dbg !15, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !15
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !15
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !20
  %21 = zext nneg i32 %19 to i64, !dbg !23
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !24
  %23 = load i64, ptr %22, align 8, !dbg !24, !tbaa !25
  %24 = icmp sgt i64 %23, %21, !dbg !31
  br i1 %24, label %25, label %.loopexit, !dbg !31

25:                                               ; preds = %mem.cont
  %26 = load double, ptr %0, align 8, !dbg !32, !tbaa !33
  %27 = fmul contract double %26, 2.000000e+00, !dbg !36
  %28 = fmul contract double %26, %27, !dbg !37
  %29 = getelementptr inbounds nuw %struct.box_str, ptr %2, i64 %21, !dbg !38
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !39
  %cusan_gepPtrInt = ptrtoint ptr %29 to i64, !dbg !39
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !39
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !39
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !39
  %cusan_dynOff23 = add i64 %cusan_dynOff, 41, !dbg !39
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff23, !dbg !39
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !39
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !39
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !39
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !39
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !39
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !39
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !39
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !39
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !39
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16, !dbg !39
  %cusan_origPtrInt24 = ptrtoint ptr %29 to i64, !dbg !39
  %cusan_gepPtrInt25 = ptrtoint ptr %30 to i64, !dbg !39
  %cusan_isLocalShifted26 = lshr i64 %cusan_origPtrInt24, 48, !dbg !39
  %cusan_isLocal27 = and i64 %cusan_isLocalShifted26, 1, !dbg !39
  %cusan_dynOff28 = mul i64 %cusan_isLocal27, 8, !dbg !39
  %cusan_dynOff29 = add i64 %cusan_dynOff28, 41, !dbg !39
  %cusan_tagPart30 = lshr i64 %cusan_origPtrInt24, %cusan_dynOff29, !dbg !39
  %cusan_tag31 = and i64 %cusan_tagPart30, 63, !dbg !39
  %cusan_shiftBaseSize32 = add i64 %cusan_tag31, 3, !dbg !39
  %cusan_leastBits33 = xor i64 %cusan_origPtrInt24, %cusan_gepPtrInt25, !dbg !39
  %cusan_isInvalid34 = lshr i64 %cusan_leastBits33, %cusan_shiftBaseSize32, !dbg !39
  %cusan_isInvalidCmp35 = icmp ugt i64 %cusan_isInvalid34, 0, !dbg !39
  %cusan_isInvalidZExt36 = zext i1 %cusan_isInvalidCmp35 to i64, !dbg !39
  %cusan_isInvalidShifted37 = shl i64 %cusan_isInvalidZExt36, 63, !dbg !39
  %cusan_newGEPInt38 = or i64 %cusan_gepPtrInt25, %cusan_isInvalidShifted37, !dbg !39
  %cusan_newGEP39 = inttoptr i64 %cusan_newGEPInt38 to ptr, !dbg !39
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP39 to i64, !dbg !39
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !39
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !39
  %cusan_isLocalShifted281 = lshr i64 %cusan_ptrInt, 48, !dbg !39
  %cusan_isLocal282 = and i64 %cusan_isLocalShifted281, 1, !dbg !39
  %cusan_dynOff283 = mul i64 %cusan_isLocal282, 8, !dbg !39
  %cusan_dynOff284 = add i64 %cusan_dynOff283, 41, !dbg !39
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !39
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !39
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !39
  %cusan_isLocali1 = trunc i64 %cusan_isLocal282 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !39
  %cusan_tagPart285 = lshr i64 %cusan_ptrInt, %cusan_dynOff284, !dbg !39
  %cusan_tag286 = and i64 %cusan_tagPart285, 63, !dbg !39
  %cusan_alignMask = shl i64 8, %cusan_tag286, !dbg !39
  %cusan_alignMask287 = sub i64 %cusan_alignMask, 1, !dbg !39
  %cusan_alignMask288 = xor i64 %cusan_alignMask287, -1, !dbg !39
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask288, !dbg !39
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !39
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !39
  %cusan_bound = add i64 %cusan_rawPtrInt, 8, !dbg !39
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !39
  %cusan_isInvalid289 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !39
  %cusan_accessOff290 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !39
  %cusan_isInvalidLeft291 = icmp slt i64 %cusan_accessOff290, 8, !dbg !39
  %cusan_isInvalid292 = or i1 %cusan_isInvalid289, %cusan_isInvalidLeft291, !dbg !39
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid292, %cusan_isInvalidPtr, !dbg !39
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !39
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn293, label %mem.cont294, !dbg !39, !prof !19

mem.cont294:                                      ; preds = %cusan_warn293, %25
  %31 = load i64, ptr %cusan_rawPtr, align 8, !dbg !39, !tbaa !40, !cusan_instrumented !14
  %32 = shl i64 %31, 32, !dbg !42
  %33 = ashr exact i64 %32, 32, !dbg !42
  %34 = getelementptr inbounds %struct.FOUR_VECTOR, ptr %5, i64 %33, !dbg !43
  %cusan_origPtrInt40 = ptrtoint ptr %5 to i64, !dbg !44
  %cusan_gepPtrInt41 = ptrtoint ptr %34 to i64, !dbg !44
  %cusan_isLocalShifted42 = lshr i64 %cusan_origPtrInt40, 48, !dbg !44
  %cusan_isLocal43 = and i64 %cusan_isLocalShifted42, 1, !dbg !44
  %cusan_dynOff44 = mul i64 %cusan_isLocal43, 8, !dbg !44
  %cusan_dynOff45 = add i64 %cusan_dynOff44, 41, !dbg !44
  %cusan_tagPart46 = lshr i64 %cusan_origPtrInt40, %cusan_dynOff45, !dbg !44
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !44
  %cusan_shiftBaseSize48 = add i64 %cusan_tag47, 3, !dbg !44
  %cusan_leastBits49 = xor i64 %cusan_origPtrInt40, %cusan_gepPtrInt41, !dbg !44
  %cusan_isInvalid50 = lshr i64 %cusan_leastBits49, %cusan_shiftBaseSize48, !dbg !44
  %cusan_isInvalidCmp51 = icmp ugt i64 %cusan_isInvalid50, 0, !dbg !44
  %cusan_isInvalidZExt52 = zext i1 %cusan_isInvalidCmp51 to i64, !dbg !44
  %cusan_isInvalidShifted53 = shl i64 %cusan_isInvalidZExt52, 63, !dbg !44
  %cusan_newGEPInt54 = or i64 %cusan_gepPtrInt41, %cusan_isInvalidShifted53, !dbg !44
  %cusan_newGEP55 = inttoptr i64 %cusan_newGEPInt54 to ptr, !dbg !44
  %35 = icmp samesign ult i32 %20, 100, !dbg !44
  br i1 %35, label %36, label %41, !dbg !45

36:                                               ; preds = %mem.cont294
  %37 = getelementptr inbounds %struct.FOUR_VECTOR, ptr %3, i64 %33, !dbg !42
  %cusan_origPtrInt56 = ptrtoint ptr %3 to i64, !dbg !46
  %cusan_gepPtrInt57 = ptrtoint ptr %37 to i64, !dbg !46
  %cusan_isLocalShifted58 = lshr i64 %cusan_origPtrInt56, 48, !dbg !46
  %cusan_isLocal59 = and i64 %cusan_isLocalShifted58, 1, !dbg !46
  %cusan_dynOff60 = mul i64 %cusan_isLocal59, 8, !dbg !46
  %cusan_dynOff61 = add i64 %cusan_dynOff60, 41, !dbg !46
  %cusan_tagPart62 = lshr i64 %cusan_origPtrInt56, %cusan_dynOff61, !dbg !46
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !46
  %cusan_shiftBaseSize64 = add i64 %cusan_tag63, 3, !dbg !46
  %cusan_leastBits65 = xor i64 %cusan_origPtrInt56, %cusan_gepPtrInt57, !dbg !46
  %cusan_isInvalid66 = lshr i64 %cusan_leastBits65, %cusan_shiftBaseSize64, !dbg !46
  %cusan_isInvalidCmp67 = icmp ugt i64 %cusan_isInvalid66, 0, !dbg !46
  %cusan_isInvalidZExt68 = zext i1 %cusan_isInvalidCmp67 to i64, !dbg !46
  %cusan_isInvalidShifted69 = shl i64 %cusan_isInvalidZExt68, 63, !dbg !46
  %cusan_newGEPInt70 = or i64 %cusan_gepPtrInt57, %cusan_isInvalidShifted69, !dbg !46
  %cusan_newGEP71 = inttoptr i64 %cusan_newGEPInt70 to ptr, !dbg !46
  %38 = zext nneg i32 %20 to i64, !dbg !46
  %39 = getelementptr inbounds nuw %struct.FOUR_VECTOR, ptr %cusan_newGEP71, i64 %38, !dbg !46
  %cusan_origPtrInt72 = ptrtoint ptr %cusan_newGEP71 to i64, !dbg !47
  %cusan_gepPtrInt73 = ptrtoint ptr %39 to i64, !dbg !47
  %cusan_isLocalShifted74 = lshr i64 %cusan_origPtrInt72, 48, !dbg !47
  %cusan_isLocal75 = and i64 %cusan_isLocalShifted74, 1, !dbg !47
  %cusan_dynOff76 = mul i64 %cusan_isLocal75, 8, !dbg !47
  %cusan_dynOff77 = add i64 %cusan_dynOff76, 41, !dbg !47
  %cusan_tagPart78 = lshr i64 %cusan_origPtrInt72, %cusan_dynOff77, !dbg !47
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !47
  %cusan_shiftBaseSize80 = add i64 %cusan_tag79, 3, !dbg !47
  %cusan_leastBits81 = xor i64 %cusan_origPtrInt72, %cusan_gepPtrInt73, !dbg !47
  %cusan_isInvalid82 = lshr i64 %cusan_leastBits81, %cusan_shiftBaseSize80, !dbg !47
  %cusan_isInvalidCmp83 = icmp ugt i64 %cusan_isInvalid82, 0, !dbg !47
  %cusan_isInvalidZExt84 = zext i1 %cusan_isInvalidCmp83 to i64, !dbg !47
  %cusan_isInvalidShifted85 = shl i64 %cusan_isInvalidZExt84, 63, !dbg !47
  %cusan_newGEPInt86 = or i64 %cusan_gepPtrInt73, %cusan_isInvalidShifted85, !dbg !47
  %cusan_newGEP87 = inttoptr i64 %cusan_newGEPInt86 to ptr, !dbg !47
  %40 = getelementptr inbounds nuw [100 x %struct.FOUR_VECTOR], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr), i64 0, i64 %38, !dbg !47
  %cusan_argPtrInt = ptrtoint ptr %40 to i64, !dbg !48
  %cusan_rawArgPtrInt = and i64 %cusan_argPtrInt, -1152640029630136321, !dbg !48
  %cusan_rawArgPtr = inttoptr i64 %cusan_rawArgPtrInt to ptr, !dbg !48
  %cusan_argPtrInt768 = ptrtoint ptr %cusan_newGEP87 to i64, !dbg !48
  %cusan_rawArgPtrInt769 = and i64 %cusan_argPtrInt768, -1152640029630136321, !dbg !48
  %cusan_rawArgPtr770 = inttoptr i64 %cusan_rawArgPtrInt769 to ptr, !dbg !48
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %cusan_rawArgPtr, ptr noundef nonnull align 8 dereferenceable(32) %cusan_rawArgPtr770, i64 32, i1 false), !dbg !48, !tbaa.struct !49
  br label %41, !dbg !51

41:                                               ; preds = %36, %mem.cont294
  tail call void @llvm.nvvm.barrier0(), !dbg !51
  %42 = getelementptr inbounds nuw i8, ptr %29, i64 24
  %cusan_origPtrInt88 = ptrtoint ptr %29 to i64, !dbg !52
  %cusan_gepPtrInt89 = ptrtoint ptr %42 to i64, !dbg !52
  %cusan_isLocalShifted90 = lshr i64 %cusan_origPtrInt88, 48, !dbg !52
  %cusan_isLocal91 = and i64 %cusan_isLocalShifted90, 1, !dbg !52
  %cusan_dynOff92 = mul i64 %cusan_isLocal91, 8, !dbg !52
  %cusan_dynOff93 = add i64 %cusan_dynOff92, 41, !dbg !52
  %cusan_tagPart94 = lshr i64 %cusan_origPtrInt88, %cusan_dynOff93, !dbg !52
  %cusan_tag95 = and i64 %cusan_tagPart94, 63, !dbg !52
  %cusan_shiftBaseSize96 = add i64 %cusan_tag95, 3, !dbg !52
  %cusan_leastBits97 = xor i64 %cusan_origPtrInt88, %cusan_gepPtrInt89, !dbg !52
  %cusan_isInvalid98 = lshr i64 %cusan_leastBits97, %cusan_shiftBaseSize96, !dbg !52
  %cusan_isInvalidCmp99 = icmp ugt i64 %cusan_isInvalid98, 0, !dbg !52
  %cusan_isInvalidZExt100 = zext i1 %cusan_isInvalidCmp99 to i64, !dbg !52
  %cusan_isInvalidShifted101 = shl i64 %cusan_isInvalidZExt100, 63, !dbg !52
  %cusan_newGEPInt102 = or i64 %cusan_gepPtrInt89, %cusan_isInvalidShifted101, !dbg !52
  %cusan_newGEP103 = inttoptr i64 %cusan_newGEPInt102 to ptr, !dbg !52
  %cusan_ptrInt295 = ptrtoint ptr %42 to i64, !dbg !52
  %cusan_isInvalidPtr296 = icmp uge i64 %cusan_ptrInt295, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt297 = and i64 %cusan_ptrInt295, -1152640029630136321, !dbg !52
  %cusan_rawPtr298 = inttoptr i64 %cusan_rawPtrInt297 to ptr, !dbg !52
  %cusan_isLocalShifted299 = lshr i64 %cusan_ptrInt295, 48, !dbg !52
  %cusan_isLocal300 = and i64 %cusan_isLocalShifted299, 1, !dbg !52
  %cusan_dynOff301 = mul i64 %cusan_isLocal300, 8, !dbg !52
  %cusan_dynOff302 = add i64 %cusan_dynOff301, 41, !dbg !52
  %cusan_ptrEpoch303 = lshr i64 %cusan_ptrInt295, 54, !dbg !52
  %cusan_ptrEpochCast304 = trunc i64 %cusan_ptrEpoch303 to i8, !dbg !52
  %cusan_isEpochInvalid305 = icmp ugt i8 %cusan_ptrEpochCast304, %cusan_epochRem, !dbg !52
  %cusan_isLocali1306 = trunc i64 %cusan_isLocal300 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr307 = and i1 %cusan_isEpochInvalid305, %cusan_isLocali1306, !dbg !52
  %cusan_tagPart308 = lshr i64 %cusan_ptrInt295, %cusan_dynOff302, !dbg !52
  %cusan_tag309 = and i64 %cusan_tagPart308, 63, !dbg !52
  %cusan_alignMask310 = shl i64 8, %cusan_tag309, !dbg !52
  %cusan_alignMask311 = sub i64 %cusan_alignMask310, 1, !dbg !52
  %cusan_alignMask312 = xor i64 %cusan_alignMask311, -1, !dbg !52
  %cusan_alignedPtrInt313 = and i64 %cusan_rawPtrInt297, %cusan_alignMask312, !dbg !52
  %cusan_alignedPtr314 = inttoptr i64 %cusan_alignedPtrInt313 to ptr, !dbg !52
  %cusan_exactSize315 = load i64, ptr %cusan_alignedPtr314, align 8, !dbg !52
  %cusan_bound316 = add i64 %cusan_rawPtrInt297, 4, !dbg !52
  %cusan_sizeBound317 = add i64 %cusan_alignedPtrInt313, %cusan_exactSize315, !dbg !52
  %cusan_isInvalid318 = icmp ugt i64 %cusan_bound316, %cusan_sizeBound317, !dbg !52
  %cusan_accessOff319 = sub i64 %cusan_rawPtrInt297, %cusan_alignedPtrInt313, !dbg !52
  %cusan_isInvalidLeft320 = icmp slt i64 %cusan_accessOff319, 8, !dbg !52
  %cusan_isInvalid321 = or i1 %cusan_isInvalid318, %cusan_isInvalidLeft320, !dbg !52
  %cusan_isInvalidFinal322 = or i1 %cusan_isInvalid321, %cusan_isInvalidPtr296, !dbg !52
  %cusan_isInvalidOrEpoch323 = or i1 %cusan_isInvalidFinal322, %cusan_isEpochInvalidOrPtr307, !dbg !52
  br i1 %cusan_isInvalidOrEpoch323, label %cusan_warn324, label %mem.cont325, !dbg !52, !prof !19

mem.cont325:                                      ; preds = %cusan_warn324, %41
  %43 = load i32, ptr %cusan_rawPtr298, align 8, !dbg !52, !tbaa !53, !cusan_instrumented !14
  %44 = icmp slt i32 %43, 0, !dbg !54
  br i1 %44, label %.loopexit, label %45, !dbg !55

45:                                               ; preds = %mem.cont325
  %46 = getelementptr i8, ptr %cusan_newGEP, i64 44
  %cusan_origPtrInt104 = ptrtoint ptr %cusan_newGEP to i64
  %cusan_gepPtrInt105 = ptrtoint ptr %46 to i64
  %cusan_isLocalShifted106 = lshr i64 %cusan_origPtrInt104, 48
  %cusan_isLocal107 = and i64 %cusan_isLocalShifted106, 1
  %cusan_dynOff108 = mul i64 %cusan_isLocal107, 8
  %cusan_dynOff109 = add i64 %cusan_dynOff108, 41
  %cusan_tagPart110 = lshr i64 %cusan_origPtrInt104, %cusan_dynOff109
  %cusan_tag111 = and i64 %cusan_tagPart110, 63
  %cusan_shiftBaseSize112 = add i64 %cusan_tag111, 3
  %cusan_leastBits113 = xor i64 %cusan_origPtrInt104, %cusan_gepPtrInt105
  %cusan_isInvalid114 = lshr i64 %cusan_leastBits113, %cusan_shiftBaseSize112
  %cusan_isInvalidCmp115 = icmp ugt i64 %cusan_isInvalid114, 0
  %cusan_isInvalidZExt116 = zext i1 %cusan_isInvalidCmp115 to i64
  %cusan_isInvalidShifted117 = shl i64 %cusan_isInvalidZExt116, 63
  %cusan_newGEPInt118 = or i64 %cusan_gepPtrInt105, %cusan_isInvalidShifted117
  %cusan_newGEP119 = inttoptr i64 %cusan_newGEPInt118 to ptr
  %47 = zext nneg i32 %20 to i64
  %48 = getelementptr %struct.FOUR_VECTOR, ptr %3, i64 %47, !dbg !55
  %cusan_origPtrInt120 = ptrtoint ptr %3 to i64
  %cusan_gepPtrInt121 = ptrtoint ptr %48 to i64
  %cusan_isLocalShifted122 = lshr i64 %cusan_origPtrInt120, 48
  %cusan_isLocal123 = and i64 %cusan_isLocalShifted122, 1
  %cusan_dynOff124 = mul i64 %cusan_isLocal123, 8
  %cusan_dynOff125 = add i64 %cusan_dynOff124, 41
  %cusan_tagPart126 = lshr i64 %cusan_origPtrInt120, %cusan_dynOff125
  %cusan_tag127 = and i64 %cusan_tagPart126, 63
  %cusan_shiftBaseSize128 = add i64 %cusan_tag127, 3
  %cusan_leastBits129 = xor i64 %cusan_origPtrInt120, %cusan_gepPtrInt121
  %cusan_isInvalid130 = lshr i64 %cusan_leastBits129, %cusan_shiftBaseSize128
  %cusan_isInvalidCmp131 = icmp ugt i64 %cusan_isInvalid130, 0
  %cusan_isInvalidZExt132 = zext i1 %cusan_isInvalidCmp131 to i64
  %cusan_isInvalidShifted133 = shl i64 %cusan_isInvalidZExt132, 63
  %cusan_newGEPInt134 = or i64 %cusan_gepPtrInt121, %cusan_isInvalidShifted133
  %cusan_newGEP135 = inttoptr i64 %cusan_newGEPInt134 to ptr
  %49 = getelementptr inbounds nuw [100 x %struct.FOUR_VECTOR], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr), i64 0, i64 %47
  %50 = getelementptr double, ptr %4, i64 %47, !dbg !55
  %cusan_origPtrInt136 = ptrtoint ptr %4 to i64
  %cusan_gepPtrInt137 = ptrtoint ptr %50 to i64
  %cusan_isLocalShifted138 = lshr i64 %cusan_origPtrInt136, 48
  %cusan_isLocal139 = and i64 %cusan_isLocalShifted138, 1
  %cusan_dynOff140 = mul i64 %cusan_isLocal139, 8
  %cusan_dynOff141 = add i64 %cusan_dynOff140, 41
  %cusan_tagPart142 = lshr i64 %cusan_origPtrInt136, %cusan_dynOff141
  %cusan_tag143 = and i64 %cusan_tagPart142, 63
  %cusan_shiftBaseSize144 = add i64 %cusan_tag143, 3
  %cusan_leastBits145 = xor i64 %cusan_origPtrInt136, %cusan_gepPtrInt137
  %cusan_isInvalid146 = lshr i64 %cusan_leastBits145, %cusan_shiftBaseSize144
  %cusan_isInvalidCmp147 = icmp ugt i64 %cusan_isInvalid146, 0
  %cusan_isInvalidZExt148 = zext i1 %cusan_isInvalidCmp147 to i64
  %cusan_isInvalidShifted149 = shl i64 %cusan_isInvalidZExt148, 63
  %cusan_newGEPInt150 = or i64 %cusan_gepPtrInt137, %cusan_isInvalidShifted149
  %cusan_newGEP151 = inttoptr i64 %cusan_newGEPInt150 to ptr
  %51 = getelementptr inbounds nuw [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9qB_shared to ptr), i64 0, i64 %47
  %52 = getelementptr inbounds nuw [100 x %struct.FOUR_VECTOR], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr), i64 0, i64 %47
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 8
  %54 = getelementptr inbounds nuw i8, ptr %52, i64 16
  %55 = getelementptr inbounds nuw i8, ptr %52, i64 24
  %56 = getelementptr inbounds nuw %struct.FOUR_VECTOR, ptr %cusan_newGEP55, i64 %47
  %cusan_origPtrInt152 = ptrtoint ptr %cusan_newGEP55 to i64
  %cusan_gepPtrInt153 = ptrtoint ptr %56 to i64
  %cusan_isLocalShifted154 = lshr i64 %cusan_origPtrInt152, 48
  %cusan_isLocal155 = and i64 %cusan_isLocalShifted154, 1
  %cusan_dynOff156 = mul i64 %cusan_isLocal155, 8
  %cusan_dynOff157 = add i64 %cusan_dynOff156, 41
  %cusan_tagPart158 = lshr i64 %cusan_origPtrInt152, %cusan_dynOff157
  %cusan_tag159 = and i64 %cusan_tagPart158, 63
  %cusan_shiftBaseSize160 = add i64 %cusan_tag159, 3
  %cusan_leastBits161 = xor i64 %cusan_origPtrInt152, %cusan_gepPtrInt153
  %cusan_isInvalid162 = lshr i64 %cusan_leastBits161, %cusan_shiftBaseSize160
  %cusan_isInvalidCmp163 = icmp ugt i64 %cusan_isInvalid162, 0
  %cusan_isInvalidZExt164 = zext i1 %cusan_isInvalidCmp163 to i64
  %cusan_isInvalidShifted165 = shl i64 %cusan_isInvalidZExt164, 63
  %cusan_newGEPInt166 = or i64 %cusan_gepPtrInt153, %cusan_isInvalidShifted165
  %cusan_newGEP167 = inttoptr i64 %cusan_newGEPInt166 to ptr
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 8
  %cusan_origPtrInt168 = ptrtoint ptr %56 to i64
  %cusan_gepPtrInt169 = ptrtoint ptr %57 to i64
  %cusan_isLocalShifted170 = lshr i64 %cusan_origPtrInt168, 48
  %cusan_isLocal171 = and i64 %cusan_isLocalShifted170, 1
  %cusan_dynOff172 = mul i64 %cusan_isLocal171, 8
  %cusan_dynOff173 = add i64 %cusan_dynOff172, 41
  %cusan_tagPart174 = lshr i64 %cusan_origPtrInt168, %cusan_dynOff173
  %cusan_tag175 = and i64 %cusan_tagPart174, 63
  %cusan_shiftBaseSize176 = add i64 %cusan_tag175, 3
  %cusan_leastBits177 = xor i64 %cusan_origPtrInt168, %cusan_gepPtrInt169
  %cusan_isInvalid178 = lshr i64 %cusan_leastBits177, %cusan_shiftBaseSize176
  %cusan_isInvalidCmp179 = icmp ugt i64 %cusan_isInvalid178, 0
  %cusan_isInvalidZExt180 = zext i1 %cusan_isInvalidCmp179 to i64
  %cusan_isInvalidShifted181 = shl i64 %cusan_isInvalidZExt180, 63
  %cusan_newGEPInt182 = or i64 %cusan_gepPtrInt169, %cusan_isInvalidShifted181
  %cusan_newGEP183 = inttoptr i64 %cusan_newGEPInt182 to ptr
  %58 = getelementptr inbounds nuw i8, ptr %56, i64 16
  %cusan_origPtrInt184 = ptrtoint ptr %56 to i64
  %cusan_gepPtrInt185 = ptrtoint ptr %58 to i64
  %cusan_isLocalShifted186 = lshr i64 %cusan_origPtrInt184, 48
  %cusan_isLocal187 = and i64 %cusan_isLocalShifted186, 1
  %cusan_dynOff188 = mul i64 %cusan_isLocal187, 8
  %cusan_dynOff189 = add i64 %cusan_dynOff188, 41
  %cusan_tagPart190 = lshr i64 %cusan_origPtrInt184, %cusan_dynOff189
  %cusan_tag191 = and i64 %cusan_tagPart190, 63
  %cusan_shiftBaseSize192 = add i64 %cusan_tag191, 3
  %cusan_leastBits193 = xor i64 %cusan_origPtrInt184, %cusan_gepPtrInt185
  %cusan_isInvalid194 = lshr i64 %cusan_leastBits193, %cusan_shiftBaseSize192
  %cusan_isInvalidCmp195 = icmp ugt i64 %cusan_isInvalid194, 0
  %cusan_isInvalidZExt196 = zext i1 %cusan_isInvalidCmp195 to i64
  %cusan_isInvalidShifted197 = shl i64 %cusan_isInvalidZExt196, 63
  %cusan_newGEPInt198 = or i64 %cusan_gepPtrInt185, %cusan_isInvalidShifted197
  %cusan_newGEP199 = inttoptr i64 %cusan_newGEPInt198 to ptr
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 24
  %cusan_origPtrInt200 = ptrtoint ptr %56 to i64, !dbg !55
  %cusan_gepPtrInt201 = ptrtoint ptr %59 to i64, !dbg !55
  %cusan_isLocalShifted202 = lshr i64 %cusan_origPtrInt200, 48, !dbg !55
  %cusan_isLocal203 = and i64 %cusan_isLocalShifted202, 1, !dbg !55
  %cusan_dynOff204 = mul i64 %cusan_isLocal203, 8, !dbg !55
  %cusan_dynOff205 = add i64 %cusan_dynOff204, 41, !dbg !55
  %cusan_tagPart206 = lshr i64 %cusan_origPtrInt200, %cusan_dynOff205, !dbg !55
  %cusan_tag207 = and i64 %cusan_tagPart206, 63, !dbg !55
  %cusan_shiftBaseSize208 = add i64 %cusan_tag207, 3, !dbg !55
  %cusan_leastBits209 = xor i64 %cusan_origPtrInt200, %cusan_gepPtrInt201, !dbg !55
  %cusan_isInvalid210 = lshr i64 %cusan_leastBits209, %cusan_shiftBaseSize208, !dbg !55
  %cusan_isInvalidCmp211 = icmp ugt i64 %cusan_isInvalid210, 0, !dbg !55
  %cusan_isInvalidZExt212 = zext i1 %cusan_isInvalidCmp211 to i64, !dbg !55
  %cusan_isInvalidShifted213 = shl i64 %cusan_isInvalidZExt212, 63, !dbg !55
  %cusan_newGEPInt214 = or i64 %cusan_gepPtrInt201, %cusan_isInvalidShifted213, !dbg !55
  %cusan_newGEP215 = inttoptr i64 %cusan_newGEPInt214 to ptr, !dbg !55
  br label %60, !dbg !55

60:                                               ; preds = %mem.cont767, %45
  %61 = phi i32 [ 0, %45 ], [ %187, %mem.cont767 ]
  %62 = icmp eq i32 %61, 0, !dbg !56
  br i1 %62, label %69, label %63, !dbg !56

63:                                               ; preds = %60
  %64 = add nsw i32 %61, -1
  %65 = sext i32 %64 to i64
  %66 = mul nsw i64 %65, 24
  %67 = getelementptr i8, ptr %cusan_newGEP119, i64 %66
  %cusan_origPtrInt216 = ptrtoint ptr %cusan_newGEP119 to i64, !dbg !57
  %cusan_gepPtrInt217 = ptrtoint ptr %67 to i64, !dbg !57
  %cusan_isLocalShifted218 = lshr i64 %cusan_origPtrInt216, 48, !dbg !57
  %cusan_isLocal219 = and i64 %cusan_isLocalShifted218, 1, !dbg !57
  %cusan_dynOff220 = mul i64 %cusan_isLocal219, 8, !dbg !57
  %cusan_dynOff221 = add i64 %cusan_dynOff220, 41, !dbg !57
  %cusan_tagPart222 = lshr i64 %cusan_origPtrInt216, %cusan_dynOff221, !dbg !57
  %cusan_tag223 = and i64 %cusan_tagPart222, 63, !dbg !57
  %cusan_shiftBaseSize224 = add i64 %cusan_tag223, 3, !dbg !57
  %cusan_leastBits225 = xor i64 %cusan_origPtrInt216, %cusan_gepPtrInt217, !dbg !57
  %cusan_isInvalid226 = lshr i64 %cusan_leastBits225, %cusan_shiftBaseSize224, !dbg !57
  %cusan_isInvalidCmp227 = icmp ugt i64 %cusan_isInvalid226, 0, !dbg !57
  %cusan_isInvalidZExt228 = zext i1 %cusan_isInvalidCmp227 to i64, !dbg !57
  %cusan_isInvalidShifted229 = shl i64 %cusan_isInvalidZExt228, 63, !dbg !57
  %cusan_newGEPInt230 = or i64 %cusan_gepPtrInt217, %cusan_isInvalidShifted229, !dbg !57
  %cusan_newGEP231 = inttoptr i64 %cusan_newGEPInt230 to ptr, !dbg !57
  %cusan_ptrInt326 = ptrtoint ptr %cusan_newGEP231 to i64, !dbg !57
  %cusan_isInvalidPtr327 = icmp uge i64 %cusan_ptrInt326, -9223372036854775808, !dbg !57
  %cusan_rawPtrInt328 = and i64 %cusan_ptrInt326, -1152640029630136321, !dbg !57
  %cusan_rawPtr329 = inttoptr i64 %cusan_rawPtrInt328 to ptr, !dbg !57
  %cusan_isLocalShifted330 = lshr i64 %cusan_ptrInt326, 48, !dbg !57
  %cusan_isLocal331 = and i64 %cusan_isLocalShifted330, 1, !dbg !57
  %cusan_dynOff332 = mul i64 %cusan_isLocal331, 8, !dbg !57
  %cusan_dynOff333 = add i64 %cusan_dynOff332, 41, !dbg !57
  %cusan_ptrEpoch334 = lshr i64 %cusan_ptrInt326, 54, !dbg !57
  %cusan_ptrEpochCast335 = trunc i64 %cusan_ptrEpoch334 to i8, !dbg !57
  %cusan_isEpochInvalid336 = icmp ugt i8 %cusan_ptrEpochCast335, %cusan_epochRem, !dbg !57
  %cusan_isLocali1337 = trunc i64 %cusan_isLocal331 to i1, !dbg !57
  %cusan_isEpochInvalidOrPtr338 = and i1 %cusan_isEpochInvalid336, %cusan_isLocali1337, !dbg !57
  %cusan_tagPart339 = lshr i64 %cusan_ptrInt326, %cusan_dynOff333, !dbg !57
  %cusan_tag340 = and i64 %cusan_tagPart339, 63, !dbg !57
  %cusan_alignMask341 = shl i64 8, %cusan_tag340, !dbg !57
  %cusan_alignMask342 = sub i64 %cusan_alignMask341, 1, !dbg !57
  %cusan_alignMask343 = xor i64 %cusan_alignMask342, -1, !dbg !57
  %cusan_alignedPtrInt344 = and i64 %cusan_rawPtrInt328, %cusan_alignMask343, !dbg !57
  %cusan_alignedPtr345 = inttoptr i64 %cusan_alignedPtrInt344 to ptr, !dbg !57
  %cusan_exactSize346 = load i64, ptr %cusan_alignedPtr345, align 8, !dbg !57
  %cusan_bound347 = add i64 %cusan_rawPtrInt328, 4, !dbg !57
  %cusan_sizeBound348 = add i64 %cusan_alignedPtrInt344, %cusan_exactSize346, !dbg !57
  %cusan_isInvalid349 = icmp ugt i64 %cusan_bound347, %cusan_sizeBound348, !dbg !57
  %cusan_accessOff350 = sub i64 %cusan_rawPtrInt328, %cusan_alignedPtrInt344, !dbg !57
  %cusan_isInvalidLeft351 = icmp slt i64 %cusan_accessOff350, 8, !dbg !57
  %cusan_isInvalid352 = or i1 %cusan_isInvalid349, %cusan_isInvalidLeft351, !dbg !57
  %cusan_isInvalidFinal353 = or i1 %cusan_isInvalid352, %cusan_isInvalidPtr327, !dbg !57
  %cusan_isInvalidOrEpoch354 = or i1 %cusan_isInvalidFinal353, %cusan_isEpochInvalidOrPtr338, !dbg !57
  br i1 %cusan_isInvalidOrEpoch354, label %cusan_warn355, label %mem.cont356, !dbg !57, !prof !19

mem.cont356:                                      ; preds = %cusan_warn355, %63
  %68 = load i32, ptr %cusan_rawPtr329, align 4, !dbg !57, !tbaa !58, !cusan_instrumented !14
  br label %69

69:                                               ; preds = %mem.cont356, %60
  %70 = phi i32 [ %68, %mem.cont356 ], [ %19, %60 ], !dbg !60
  br i1 %35, label %71, label %81, !dbg !61

71:                                               ; preds = %69
  %72 = sext i32 %70 to i64, !dbg !62
  %73 = getelementptr inbounds %struct.box_str, ptr %2, i64 %72, i32 4, !dbg !63
  %cusan_origPtrInt232 = ptrtoint ptr %2 to i64, !dbg !63
  %cusan_gepPtrInt233 = ptrtoint ptr %73 to i64, !dbg !63
  %cusan_isLocalShifted234 = lshr i64 %cusan_origPtrInt232, 48, !dbg !63
  %cusan_isLocal235 = and i64 %cusan_isLocalShifted234, 1, !dbg !63
  %cusan_dynOff236 = mul i64 %cusan_isLocal235, 8, !dbg !63
  %cusan_dynOff237 = add i64 %cusan_dynOff236, 41, !dbg !63
  %cusan_tagPart238 = lshr i64 %cusan_origPtrInt232, %cusan_dynOff237, !dbg !63
  %cusan_tag239 = and i64 %cusan_tagPart238, 63, !dbg !63
  %cusan_shiftBaseSize240 = add i64 %cusan_tag239, 3, !dbg !63
  %cusan_leastBits241 = xor i64 %cusan_origPtrInt232, %cusan_gepPtrInt233, !dbg !63
  %cusan_isInvalid242 = lshr i64 %cusan_leastBits241, %cusan_shiftBaseSize240, !dbg !63
  %cusan_isInvalidCmp243 = icmp ugt i64 %cusan_isInvalid242, 0, !dbg !63
  %cusan_isInvalidZExt244 = zext i1 %cusan_isInvalidCmp243 to i64, !dbg !63
  %cusan_isInvalidShifted245 = shl i64 %cusan_isInvalidZExt244, 63, !dbg !63
  %cusan_newGEPInt246 = or i64 %cusan_gepPtrInt233, %cusan_isInvalidShifted245, !dbg !63
  %cusan_newGEP247 = inttoptr i64 %cusan_newGEPInt246 to ptr, !dbg !63
  %cusan_ptrInt357 = ptrtoint ptr %cusan_newGEP247 to i64, !dbg !63
  %cusan_isInvalidPtr358 = icmp uge i64 %cusan_ptrInt357, -9223372036854775808, !dbg !63
  %cusan_rawPtrInt359 = and i64 %cusan_ptrInt357, -1152640029630136321, !dbg !63
  %cusan_rawPtr360 = inttoptr i64 %cusan_rawPtrInt359 to ptr, !dbg !63
  %cusan_isLocalShifted361 = lshr i64 %cusan_ptrInt357, 48, !dbg !63
  %cusan_isLocal362 = and i64 %cusan_isLocalShifted361, 1, !dbg !63
  %cusan_dynOff363 = mul i64 %cusan_isLocal362, 8, !dbg !63
  %cusan_dynOff364 = add i64 %cusan_dynOff363, 41, !dbg !63
  %cusan_ptrEpoch365 = lshr i64 %cusan_ptrInt357, 54, !dbg !63
  %cusan_ptrEpochCast366 = trunc i64 %cusan_ptrEpoch365 to i8, !dbg !63
  %cusan_isEpochInvalid367 = icmp ugt i8 %cusan_ptrEpochCast366, %cusan_epochRem, !dbg !63
  %cusan_isLocali1368 = trunc i64 %cusan_isLocal362 to i1, !dbg !63
  %cusan_isEpochInvalidOrPtr369 = and i1 %cusan_isEpochInvalid367, %cusan_isLocali1368, !dbg !63
  %cusan_tagPart370 = lshr i64 %cusan_ptrInt357, %cusan_dynOff364, !dbg !63
  %cusan_tag371 = and i64 %cusan_tagPart370, 63, !dbg !63
  %cusan_alignMask372 = shl i64 8, %cusan_tag371, !dbg !63
  %cusan_alignMask373 = sub i64 %cusan_alignMask372, 1, !dbg !63
  %cusan_alignMask374 = xor i64 %cusan_alignMask373, -1, !dbg !63
  %cusan_alignedPtrInt375 = and i64 %cusan_rawPtrInt359, %cusan_alignMask374, !dbg !63
  %cusan_alignedPtr376 = inttoptr i64 %cusan_alignedPtrInt375 to ptr, !dbg !63
  %cusan_exactSize377 = load i64, ptr %cusan_alignedPtr376, align 8, !dbg !63
  %cusan_bound378 = add i64 %cusan_rawPtrInt359, 8, !dbg !63
  %cusan_sizeBound379 = add i64 %cusan_alignedPtrInt375, %cusan_exactSize377, !dbg !63
  %cusan_isInvalid380 = icmp ugt i64 %cusan_bound378, %cusan_sizeBound379, !dbg !63
  %cusan_accessOff381 = sub i64 %cusan_rawPtrInt359, %cusan_alignedPtrInt375, !dbg !63
  %cusan_isInvalidLeft382 = icmp slt i64 %cusan_accessOff381, 8, !dbg !63
  %cusan_isInvalid383 = or i1 %cusan_isInvalid380, %cusan_isInvalidLeft382, !dbg !63
  %cusan_isInvalidFinal384 = or i1 %cusan_isInvalid383, %cusan_isInvalidPtr358, !dbg !63
  %cusan_isInvalidOrEpoch385 = or i1 %cusan_isInvalidFinal384, %cusan_isEpochInvalidOrPtr369, !dbg !63
  br i1 %cusan_isInvalidOrEpoch385, label %cusan_warn386, label %mem.cont387, !dbg !63, !prof !19

mem.cont387:                                      ; preds = %cusan_warn386, %71
  %74 = load i64, ptr %cusan_rawPtr360, align 8, !dbg !63, !tbaa !40, !cusan_instrumented !14
  %75 = shl i64 %74, 32, !dbg !64
  %76 = ashr exact i64 %75, 32, !dbg !64
  %77 = getelementptr %struct.FOUR_VECTOR, ptr %cusan_newGEP135, i64 %76, !dbg !65
  %cusan_origPtrInt248 = ptrtoint ptr %cusan_newGEP135 to i64, !dbg !66
  %cusan_gepPtrInt249 = ptrtoint ptr %77 to i64, !dbg !66
  %cusan_isLocalShifted250 = lshr i64 %cusan_origPtrInt248, 48, !dbg !66
  %cusan_isLocal251 = and i64 %cusan_isLocalShifted250, 1, !dbg !66
  %cusan_dynOff252 = mul i64 %cusan_isLocal251, 8, !dbg !66
  %cusan_dynOff253 = add i64 %cusan_dynOff252, 41, !dbg !66
  %cusan_tagPart254 = lshr i64 %cusan_origPtrInt248, %cusan_dynOff253, !dbg !66
  %cusan_tag255 = and i64 %cusan_tagPart254, 63, !dbg !66
  %cusan_shiftBaseSize256 = add i64 %cusan_tag255, 3, !dbg !66
  %cusan_leastBits257 = xor i64 %cusan_origPtrInt248, %cusan_gepPtrInt249, !dbg !66
  %cusan_isInvalid258 = lshr i64 %cusan_leastBits257, %cusan_shiftBaseSize256, !dbg !66
  %cusan_isInvalidCmp259 = icmp ugt i64 %cusan_isInvalid258, 0, !dbg !66
  %cusan_isInvalidZExt260 = zext i1 %cusan_isInvalidCmp259 to i64, !dbg !66
  %cusan_isInvalidShifted261 = shl i64 %cusan_isInvalidZExt260, 63, !dbg !66
  %cusan_newGEPInt262 = or i64 %cusan_gepPtrInt249, %cusan_isInvalidShifted261, !dbg !66
  %cusan_newGEP263 = inttoptr i64 %cusan_newGEPInt262 to ptr, !dbg !66
  %cusan_argPtrInt771 = ptrtoint ptr %49 to i64, !dbg !66
  %cusan_rawArgPtrInt772 = and i64 %cusan_argPtrInt771, -1152640029630136321, !dbg !66
  %cusan_rawArgPtr773 = inttoptr i64 %cusan_rawArgPtrInt772 to ptr, !dbg !66
  %cusan_argPtrInt774 = ptrtoint ptr %cusan_newGEP263 to i64, !dbg !66
  %cusan_rawArgPtrInt775 = and i64 %cusan_argPtrInt774, -1152640029630136321, !dbg !66
  %cusan_rawArgPtr776 = inttoptr i64 %cusan_rawArgPtrInt775 to ptr, !dbg !66
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %cusan_rawArgPtr773, ptr noundef nonnull align 8 dereferenceable(32) %cusan_rawArgPtr776, i64 32, i1 false), !dbg !66, !tbaa.struct !49
  %78 = getelementptr double, ptr %cusan_newGEP151, i64 %76, !dbg !67
  %cusan_origPtrInt264 = ptrtoint ptr %cusan_newGEP151 to i64, !dbg !67
  %cusan_gepPtrInt265 = ptrtoint ptr %78 to i64, !dbg !67
  %cusan_isLocalShifted266 = lshr i64 %cusan_origPtrInt264, 48, !dbg !67
  %cusan_isLocal267 = and i64 %cusan_isLocalShifted266, 1, !dbg !67
  %cusan_dynOff268 = mul i64 %cusan_isLocal267, 8, !dbg !67
  %cusan_dynOff269 = add i64 %cusan_dynOff268, 41, !dbg !67
  %cusan_tagPart270 = lshr i64 %cusan_origPtrInt264, %cusan_dynOff269, !dbg !67
  %cusan_tag271 = and i64 %cusan_tagPart270, 63, !dbg !67
  %cusan_shiftBaseSize272 = add i64 %cusan_tag271, 3, !dbg !67
  %cusan_leastBits273 = xor i64 %cusan_origPtrInt264, %cusan_gepPtrInt265, !dbg !67
  %cusan_isInvalid274 = lshr i64 %cusan_leastBits273, %cusan_shiftBaseSize272, !dbg !67
  %cusan_isInvalidCmp275 = icmp ugt i64 %cusan_isInvalid274, 0, !dbg !67
  %cusan_isInvalidZExt276 = zext i1 %cusan_isInvalidCmp275 to i64, !dbg !67
  %cusan_isInvalidShifted277 = shl i64 %cusan_isInvalidZExt276, 63, !dbg !67
  %cusan_newGEPInt278 = or i64 %cusan_gepPtrInt265, %cusan_isInvalidShifted277, !dbg !67
  %cusan_newGEP279 = inttoptr i64 %cusan_newGEPInt278 to ptr, !dbg !67
  %cusan_ptrInt388 = ptrtoint ptr %cusan_newGEP279 to i64, !dbg !67
  %cusan_isInvalidPtr389 = icmp uge i64 %cusan_ptrInt388, -9223372036854775808, !dbg !67
  %cusan_rawPtrInt390 = and i64 %cusan_ptrInt388, -1152640029630136321, !dbg !67
  %cusan_rawPtr391 = inttoptr i64 %cusan_rawPtrInt390 to ptr, !dbg !67
  %cusan_isLocalShifted392 = lshr i64 %cusan_ptrInt388, 48, !dbg !67
  %cusan_isLocal393 = and i64 %cusan_isLocalShifted392, 1, !dbg !67
  %cusan_dynOff394 = mul i64 %cusan_isLocal393, 8, !dbg !67
  %cusan_dynOff395 = add i64 %cusan_dynOff394, 41, !dbg !67
  %cusan_ptrEpoch396 = lshr i64 %cusan_ptrInt388, 54, !dbg !67
  %cusan_ptrEpochCast397 = trunc i64 %cusan_ptrEpoch396 to i8, !dbg !67
  %cusan_isEpochInvalid398 = icmp ugt i8 %cusan_ptrEpochCast397, %cusan_epochRem, !dbg !67
  %cusan_isLocali1399 = trunc i64 %cusan_isLocal393 to i1, !dbg !67
  %cusan_isEpochInvalidOrPtr400 = and i1 %cusan_isEpochInvalid398, %cusan_isLocali1399, !dbg !67
  %cusan_tagPart401 = lshr i64 %cusan_ptrInt388, %cusan_dynOff395, !dbg !67
  %cusan_tag402 = and i64 %cusan_tagPart401, 63, !dbg !67
  %cusan_alignMask403 = shl i64 8, %cusan_tag402, !dbg !67
  %cusan_alignMask404 = sub i64 %cusan_alignMask403, 1, !dbg !67
  %cusan_alignMask405 = xor i64 %cusan_alignMask404, -1, !dbg !67
  %cusan_alignedPtrInt406 = and i64 %cusan_rawPtrInt390, %cusan_alignMask405, !dbg !67
  %cusan_alignedPtr407 = inttoptr i64 %cusan_alignedPtrInt406 to ptr, !dbg !67
  %cusan_exactSize408 = load i64, ptr %cusan_alignedPtr407, align 8, !dbg !67
  %cusan_bound409 = add i64 %cusan_rawPtrInt390, 8, !dbg !67
  %cusan_sizeBound410 = add i64 %cusan_alignedPtrInt406, %cusan_exactSize408, !dbg !67
  %cusan_isInvalid411 = icmp ugt i64 %cusan_bound409, %cusan_sizeBound410, !dbg !67
  %cusan_accessOff412 = sub i64 %cusan_rawPtrInt390, %cusan_alignedPtrInt406, !dbg !67
  %cusan_isInvalidLeft413 = icmp slt i64 %cusan_accessOff412, 8, !dbg !67
  %cusan_isInvalid414 = or i1 %cusan_isInvalid411, %cusan_isInvalidLeft413, !dbg !67
  %cusan_isInvalidFinal415 = or i1 %cusan_isInvalid414, %cusan_isInvalidPtr389, !dbg !67
  %cusan_isInvalidOrEpoch416 = or i1 %cusan_isInvalidFinal415, %cusan_isEpochInvalidOrPtr400, !dbg !67
  br i1 %cusan_isInvalidOrEpoch416, label %cusan_warn417, label %mem.cont418, !dbg !67, !prof !19

mem.cont418:                                      ; preds = %cusan_warn417, %mem.cont387
  %79 = load double, ptr %cusan_rawPtr391, align 8, !dbg !67, !tbaa !50, !cusan_instrumented !14
  %cusan_lowerV419 = ptrtoint ptr %51 to i64, !dbg !68
  %80 = add i64 %cusan_lowerV419, 8, !dbg !68
  %cusan_isInvalidRight420 = icmp ugt i64 %80, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9qB_shared to ptr) to i64), i64 800), !dbg !68
  %cusan_accessOff421 = sub i64 %cusan_lowerV419, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9qB_shared to ptr) to i64), !dbg !68
  %cusan_isInvalidLeft422 = icmp slt i64 %cusan_accessOff421, 0, !dbg !68
  %cusan_isInvalid423 = or i1 %cusan_isInvalidRight420, %cusan_isInvalidLeft422, !dbg !68
  br i1 %cusan_isInvalid423, label %cusan_warn424, label %mem.cont425, !dbg !68, !prof !19

mem.cont425:                                      ; preds = %cusan_warn424, %mem.cont418
  store double %79, ptr %51, align 8, !dbg !68, !tbaa !50
  br label %81, !dbg !61

81:                                               ; preds = %mem.cont425, %69
  tail call void @llvm.nvvm.barrier0(), !dbg !69
  br i1 %35, label %82, label %186, !dbg !70

82:                                               ; preds = %81
  %cusan_lowerV426 = ptrtoint ptr %52 to i64
  %83 = add i64 %cusan_lowerV426, 8
  %cusan_isInvalidRight427 = icmp ugt i64 %83, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr) to i64), i64 3200)
  %cusan_accessOff428 = sub i64 %cusan_lowerV426, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr) to i64)
  %cusan_isInvalidLeft429 = icmp slt i64 %cusan_accessOff428, 0
  %cusan_isInvalid430 = or i1 %cusan_isInvalidRight427, %cusan_isInvalidLeft429
  br i1 %cusan_isInvalid430, label %cusan_warn431, label %mem.cont432, !prof !19

mem.cont432:                                      ; preds = %cusan_warn431, %82
  %84 = load double, ptr %52, align 8, !tbaa !71
  %cusan_lowerV433 = ptrtoint ptr %53 to i64
  %85 = add i64 %cusan_lowerV433, 8
  %cusan_isInvalidRight434 = icmp ugt i64 %85, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr) to i64), i64 3200)
  %cusan_accessOff435 = sub i64 %cusan_lowerV433, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr) to i64)
  %cusan_isInvalidLeft436 = icmp slt i64 %cusan_accessOff435, 0
  %cusan_isInvalid437 = or i1 %cusan_isInvalidRight434, %cusan_isInvalidLeft436
  br i1 %cusan_isInvalid437, label %cusan_warn438, label %mem.cont439, !prof !19

mem.cont439:                                      ; preds = %cusan_warn438, %mem.cont432
  %86 = load double, ptr %53, align 8, !tbaa !73
  %cusan_lowerV440 = ptrtoint ptr %54 to i64
  %87 = add i64 %cusan_lowerV440, 8
  %cusan_isInvalidRight441 = icmp ugt i64 %87, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr) to i64), i64 3200)
  %cusan_accessOff442 = sub i64 %cusan_lowerV440, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr) to i64)
  %cusan_isInvalidLeft443 = icmp slt i64 %cusan_accessOff442, 0
  %cusan_isInvalid444 = or i1 %cusan_isInvalidRight441, %cusan_isInvalidLeft443
  br i1 %cusan_isInvalid444, label %cusan_warn445, label %mem.cont446, !prof !19

mem.cont446:                                      ; preds = %cusan_warn445, %mem.cont439
  %88 = load double, ptr %54, align 8, !tbaa !74
  %cusan_lowerV447 = ptrtoint ptr %55 to i64
  %89 = add i64 %cusan_lowerV447, 8
  %cusan_isInvalidRight448 = icmp ugt i64 %89, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr) to i64), i64 3200)
  %cusan_accessOff449 = sub i64 %cusan_lowerV447, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr) to i64)
  %cusan_isInvalidLeft450 = icmp slt i64 %cusan_accessOff449, 0
  %cusan_isInvalid451 = or i1 %cusan_isInvalidRight448, %cusan_isInvalidLeft450
  br i1 %cusan_isInvalid451, label %cusan_warn452, label %mem.cont453, !prof !19

mem.cont453:                                      ; preds = %cusan_warn452, %mem.cont446
  %90 = load double, ptr %55, align 8, !tbaa !75
  %cusan_ptrInt454 = ptrtoint ptr %56 to i64
  %cusan_isInvalidPtr455 = icmp uge i64 %cusan_ptrInt454, -9223372036854775808
  %cusan_rawPtrInt456 = and i64 %cusan_ptrInt454, -1152640029630136321
  %cusan_rawPtr457 = inttoptr i64 %cusan_rawPtrInt456 to ptr
  %cusan_isLocalShifted458 = lshr i64 %cusan_ptrInt454, 48
  %cusan_isLocal459 = and i64 %cusan_isLocalShifted458, 1
  %cusan_dynOff460 = mul i64 %cusan_isLocal459, 8
  %cusan_dynOff461 = add i64 %cusan_dynOff460, 41
  %cusan_ptrEpoch462 = lshr i64 %cusan_ptrInt454, 54
  %cusan_ptrEpochCast463 = trunc i64 %cusan_ptrEpoch462 to i8
  %cusan_isEpochInvalid464 = icmp ugt i8 %cusan_ptrEpochCast463, %cusan_epochRem
  %cusan_isLocali1465 = trunc i64 %cusan_isLocal459 to i1
  %cusan_isEpochInvalidOrPtr466 = and i1 %cusan_isEpochInvalid464, %cusan_isLocali1465
  %cusan_tagPart467 = lshr i64 %cusan_ptrInt454, %cusan_dynOff461
  %cusan_tag468 = and i64 %cusan_tagPart467, 63
  %cusan_alignMask469 = shl i64 8, %cusan_tag468
  %cusan_alignMask470 = sub i64 %cusan_alignMask469, 1
  %cusan_alignMask471 = xor i64 %cusan_alignMask470, -1
  %cusan_alignedPtrInt472 = and i64 %cusan_rawPtrInt456, %cusan_alignMask471
  %cusan_alignedPtr473 = inttoptr i64 %cusan_alignedPtrInt472 to ptr
  %cusan_exactSize474 = load i64, ptr %cusan_alignedPtr473, align 8
  %cusan_bound475 = add i64 %cusan_rawPtrInt456, 8
  %cusan_sizeBound476 = add i64 %cusan_alignedPtrInt472, %cusan_exactSize474
  %cusan_isInvalid477 = icmp ugt i64 %cusan_bound475, %cusan_sizeBound476
  %cusan_accessOff478 = sub i64 %cusan_rawPtrInt456, %cusan_alignedPtrInt472
  %cusan_isInvalidLeft479 = icmp slt i64 %cusan_accessOff478, 8
  %cusan_isInvalid480 = or i1 %cusan_isInvalid477, %cusan_isInvalidLeft479
  %cusan_isInvalidFinal481 = or i1 %cusan_isInvalid480, %cusan_isInvalidPtr455
  %cusan_isInvalidOrEpoch482 = or i1 %cusan_isInvalidFinal481, %cusan_isEpochInvalidOrPtr466
  br i1 %cusan_isInvalidOrEpoch482, label %cusan_warn483, label %mem.cont484, !prof !19

mem.cont484:                                      ; preds = %cusan_warn483, %mem.cont453
  %91 = load double, ptr %cusan_rawPtr457, align 8, !tbaa !71, !cusan_instrumented !14
  %cusan_ptrInt485 = ptrtoint ptr %57 to i64
  %cusan_isInvalidPtr486 = icmp uge i64 %cusan_ptrInt485, -9223372036854775808
  %cusan_rawPtrInt487 = and i64 %cusan_ptrInt485, -1152640029630136321
  %cusan_rawPtr488 = inttoptr i64 %cusan_rawPtrInt487 to ptr
  %cusan_isLocalShifted489 = lshr i64 %cusan_ptrInt485, 48
  %cusan_isLocal490 = and i64 %cusan_isLocalShifted489, 1
  %cusan_dynOff491 = mul i64 %cusan_isLocal490, 8
  %cusan_dynOff492 = add i64 %cusan_dynOff491, 41
  %cusan_ptrEpoch493 = lshr i64 %cusan_ptrInt485, 54
  %cusan_ptrEpochCast494 = trunc i64 %cusan_ptrEpoch493 to i8
  %cusan_isEpochInvalid495 = icmp ugt i8 %cusan_ptrEpochCast494, %cusan_epochRem
  %cusan_isLocali1496 = trunc i64 %cusan_isLocal490 to i1
  %cusan_isEpochInvalidOrPtr497 = and i1 %cusan_isEpochInvalid495, %cusan_isLocali1496
  %cusan_tagPart498 = lshr i64 %cusan_ptrInt485, %cusan_dynOff492
  %cusan_tag499 = and i64 %cusan_tagPart498, 63
  %cusan_alignMask500 = shl i64 8, %cusan_tag499
  %cusan_alignMask501 = sub i64 %cusan_alignMask500, 1
  %cusan_alignMask502 = xor i64 %cusan_alignMask501, -1
  %cusan_alignedPtrInt503 = and i64 %cusan_rawPtrInt487, %cusan_alignMask502
  %cusan_alignedPtr504 = inttoptr i64 %cusan_alignedPtrInt503 to ptr
  %cusan_exactSize505 = load i64, ptr %cusan_alignedPtr504, align 8
  %cusan_bound506 = add i64 %cusan_rawPtrInt487, 8
  %cusan_sizeBound507 = add i64 %cusan_alignedPtrInt503, %cusan_exactSize505
  %cusan_isInvalid508 = icmp ugt i64 %cusan_bound506, %cusan_sizeBound507
  %cusan_accessOff509 = sub i64 %cusan_rawPtrInt487, %cusan_alignedPtrInt503
  %cusan_isInvalidLeft510 = icmp slt i64 %cusan_accessOff509, 8
  %cusan_isInvalid511 = or i1 %cusan_isInvalid508, %cusan_isInvalidLeft510
  %cusan_isInvalidFinal512 = or i1 %cusan_isInvalid511, %cusan_isInvalidPtr486
  %cusan_isInvalidOrEpoch513 = or i1 %cusan_isInvalidFinal512, %cusan_isEpochInvalidOrPtr497
  br i1 %cusan_isInvalidOrEpoch513, label %cusan_warn514, label %mem.cont515, !prof !19

mem.cont515:                                      ; preds = %cusan_warn514, %mem.cont484
  %92 = load double, ptr %cusan_rawPtr488, align 8, !tbaa !73, !cusan_instrumented !14
  %cusan_ptrInt516 = ptrtoint ptr %58 to i64
  %cusan_isInvalidPtr517 = icmp uge i64 %cusan_ptrInt516, -9223372036854775808
  %cusan_rawPtrInt518 = and i64 %cusan_ptrInt516, -1152640029630136321
  %cusan_rawPtr519 = inttoptr i64 %cusan_rawPtrInt518 to ptr
  %cusan_isLocalShifted520 = lshr i64 %cusan_ptrInt516, 48
  %cusan_isLocal521 = and i64 %cusan_isLocalShifted520, 1
  %cusan_dynOff522 = mul i64 %cusan_isLocal521, 8
  %cusan_dynOff523 = add i64 %cusan_dynOff522, 41
  %cusan_ptrEpoch524 = lshr i64 %cusan_ptrInt516, 54
  %cusan_ptrEpochCast525 = trunc i64 %cusan_ptrEpoch524 to i8
  %cusan_isEpochInvalid526 = icmp ugt i8 %cusan_ptrEpochCast525, %cusan_epochRem
  %cusan_isLocali1527 = trunc i64 %cusan_isLocal521 to i1
  %cusan_isEpochInvalidOrPtr528 = and i1 %cusan_isEpochInvalid526, %cusan_isLocali1527
  %cusan_tagPart529 = lshr i64 %cusan_ptrInt516, %cusan_dynOff523
  %cusan_tag530 = and i64 %cusan_tagPart529, 63
  %cusan_alignMask531 = shl i64 8, %cusan_tag530
  %cusan_alignMask532 = sub i64 %cusan_alignMask531, 1
  %cusan_alignMask533 = xor i64 %cusan_alignMask532, -1
  %cusan_alignedPtrInt534 = and i64 %cusan_rawPtrInt518, %cusan_alignMask533
  %cusan_alignedPtr535 = inttoptr i64 %cusan_alignedPtrInt534 to ptr
  %cusan_exactSize536 = load i64, ptr %cusan_alignedPtr535, align 8
  %cusan_bound537 = add i64 %cusan_rawPtrInt518, 8
  %cusan_sizeBound538 = add i64 %cusan_alignedPtrInt534, %cusan_exactSize536
  %cusan_isInvalid539 = icmp ugt i64 %cusan_bound537, %cusan_sizeBound538
  %cusan_accessOff540 = sub i64 %cusan_rawPtrInt518, %cusan_alignedPtrInt534
  %cusan_isInvalidLeft541 = icmp slt i64 %cusan_accessOff540, 8
  %cusan_isInvalid542 = or i1 %cusan_isInvalid539, %cusan_isInvalidLeft541
  %cusan_isInvalidFinal543 = or i1 %cusan_isInvalid542, %cusan_isInvalidPtr517
  %cusan_isInvalidOrEpoch544 = or i1 %cusan_isInvalidFinal543, %cusan_isEpochInvalidOrPtr528
  br i1 %cusan_isInvalidOrEpoch544, label %cusan_warn545, label %mem.cont546, !prof !19

mem.cont546:                                      ; preds = %cusan_warn545, %mem.cont515
  %93 = load double, ptr %cusan_rawPtr519, align 8, !tbaa !74, !cusan_instrumented !14
  %cusan_ptrInt547 = ptrtoint ptr %59 to i64
  %cusan_isInvalidPtr548 = icmp uge i64 %cusan_ptrInt547, -9223372036854775808
  %cusan_rawPtrInt549 = and i64 %cusan_ptrInt547, -1152640029630136321
  %cusan_rawPtr550 = inttoptr i64 %cusan_rawPtrInt549 to ptr
  %cusan_isLocalShifted551 = lshr i64 %cusan_ptrInt547, 48
  %cusan_isLocal552 = and i64 %cusan_isLocalShifted551, 1
  %cusan_dynOff553 = mul i64 %cusan_isLocal552, 8
  %cusan_dynOff554 = add i64 %cusan_dynOff553, 41
  %cusan_ptrEpoch555 = lshr i64 %cusan_ptrInt547, 54
  %cusan_ptrEpochCast556 = trunc i64 %cusan_ptrEpoch555 to i8
  %cusan_isEpochInvalid557 = icmp ugt i8 %cusan_ptrEpochCast556, %cusan_epochRem
  %cusan_isLocali1558 = trunc i64 %cusan_isLocal552 to i1
  %cusan_isEpochInvalidOrPtr559 = and i1 %cusan_isEpochInvalid557, %cusan_isLocali1558
  %cusan_tagPart560 = lshr i64 %cusan_ptrInt547, %cusan_dynOff554
  %cusan_tag561 = and i64 %cusan_tagPart560, 63
  %cusan_alignMask562 = shl i64 8, %cusan_tag561
  %cusan_alignMask563 = sub i64 %cusan_alignMask562, 1
  %cusan_alignMask564 = xor i64 %cusan_alignMask563, -1
  %cusan_alignedPtrInt565 = and i64 %cusan_rawPtrInt549, %cusan_alignMask564
  %cusan_alignedPtr566 = inttoptr i64 %cusan_alignedPtrInt565 to ptr
  %cusan_exactSize567 = load i64, ptr %cusan_alignedPtr566, align 8
  %cusan_bound568 = add i64 %cusan_rawPtrInt549, 8
  %cusan_sizeBound569 = add i64 %cusan_alignedPtrInt565, %cusan_exactSize567
  %cusan_isInvalid570 = icmp ugt i64 %cusan_bound568, %cusan_sizeBound569
  %cusan_accessOff571 = sub i64 %cusan_rawPtrInt549, %cusan_alignedPtrInt565
  %cusan_isInvalidLeft572 = icmp slt i64 %cusan_accessOff571, 8
  %cusan_isInvalid573 = or i1 %cusan_isInvalid570, %cusan_isInvalidLeft572
  %cusan_isInvalidFinal574 = or i1 %cusan_isInvalid573, %cusan_isInvalidPtr548
  %cusan_isInvalidOrEpoch575 = or i1 %cusan_isInvalidFinal574, %cusan_isEpochInvalidOrPtr559
  br i1 %cusan_isInvalidOrEpoch575, label %cusan_warn576, label %mem.cont577, !prof !19

mem.cont577:                                      ; preds = %cusan_warn576, %mem.cont546
  %94 = load double, ptr %cusan_rawPtr550, align 8, !tbaa !75, !cusan_instrumented !14
  br label %95, !dbg !76

95:                                               ; preds = %mem.cont612, %mem.cont577
  %96 = phi i32 [ 0, %mem.cont577 ], [ %183, %mem.cont612 ]
  %97 = phi double [ %91, %mem.cont577 ], [ %176, %mem.cont612 ]
  %98 = phi double [ %92, %mem.cont577 ], [ %178, %mem.cont612 ]
  %99 = phi double [ %93, %mem.cont577 ], [ %180, %mem.cont612 ]
  %100 = phi double [ %94, %mem.cont577 ], [ %182, %mem.cont612 ]
  %101 = zext nneg i32 %96 to i64, !dbg !77
  %102 = getelementptr inbounds nuw [100 x %struct.FOUR_VECTOR], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr), i64 0, i64 %101, !dbg !77
  %cusan_lowerV578 = ptrtoint ptr %102 to i64, !dbg !78
  %103 = add i64 %cusan_lowerV578, 8, !dbg !78
  %cusan_isInvalidRight579 = icmp ugt i64 %103, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr) to i64), i64 3200), !dbg !78
  %cusan_accessOff580 = sub i64 %cusan_lowerV578, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr) to i64), !dbg !78
  %cusan_isInvalidLeft581 = icmp slt i64 %cusan_accessOff580, 0, !dbg !78
  %cusan_isInvalid582 = or i1 %cusan_isInvalidRight579, %cusan_isInvalidLeft581, !dbg !78
  br i1 %cusan_isInvalid582, label %cusan_warn583, label %mem.cont584, !dbg !78, !prof !19

mem.cont584:                                      ; preds = %cusan_warn583, %95
  %104 = load double, ptr %102, align 8, !dbg !78, !tbaa !71
  %105 = fadd contract double %84, %104, !dbg !79
  %106 = getelementptr inbounds nuw i8, ptr %102, i64 8, !dbg !80
  %cusan_lowerV585 = ptrtoint ptr %106 to i64, !dbg !80
  %107 = add i64 %cusan_lowerV585, 8, !dbg !80
  %cusan_isInvalidRight586 = icmp ugt i64 %107, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr) to i64), i64 3200), !dbg !80
  %cusan_accessOff587 = sub i64 %cusan_lowerV585, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr) to i64), !dbg !80
  %cusan_isInvalidLeft588 = icmp slt i64 %cusan_accessOff587, 0, !dbg !80
  %cusan_isInvalid589 = or i1 %cusan_isInvalidRight586, %cusan_isInvalidLeft588, !dbg !80
  br i1 %cusan_isInvalid589, label %cusan_warn590, label %mem.cont591, !dbg !80, !prof !19

mem.cont591:                                      ; preds = %cusan_warn590, %mem.cont584
  %108 = load double, ptr %106, align 8, !dbg !80, !tbaa !73
  %109 = fmul contract double %86, %108, !dbg !80
  %110 = getelementptr inbounds nuw i8, ptr %102, i64 16, !dbg !80
  %cusan_lowerV592 = ptrtoint ptr %110 to i64, !dbg !80
  %111 = add i64 %cusan_lowerV592, 8, !dbg !80
  %cusan_isInvalidRight593 = icmp ugt i64 %111, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr) to i64), i64 3200), !dbg !80
  %cusan_accessOff594 = sub i64 %cusan_lowerV592, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr) to i64), !dbg !80
  %cusan_isInvalidLeft595 = icmp slt i64 %cusan_accessOff594, 0, !dbg !80
  %cusan_isInvalid596 = or i1 %cusan_isInvalidRight593, %cusan_isInvalidLeft595, !dbg !80
  br i1 %cusan_isInvalid596, label %cusan_warn597, label %mem.cont598, !dbg !80, !prof !19

mem.cont598:                                      ; preds = %cusan_warn597, %mem.cont591
  %112 = load double, ptr %110, align 8, !dbg !80, !tbaa !74
  %113 = fmul contract double %88, %112, !dbg !80
  %114 = fadd contract double %109, %113, !dbg !80
  %115 = getelementptr inbounds nuw i8, ptr %102, i64 24, !dbg !80
  %cusan_lowerV599 = ptrtoint ptr %115 to i64, !dbg !80
  %116 = add i64 %cusan_lowerV599, 8, !dbg !80
  %cusan_isInvalidRight600 = icmp ugt i64 %116, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr) to i64), i64 3200), !dbg !80
  %cusan_accessOff601 = sub i64 %cusan_lowerV599, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr) to i64), !dbg !80
  %cusan_isInvalidLeft602 = icmp slt i64 %cusan_accessOff601, 0, !dbg !80
  %cusan_isInvalid603 = or i1 %cusan_isInvalidRight600, %cusan_isInvalidLeft602, !dbg !80
  br i1 %cusan_isInvalid603, label %cusan_warn604, label %mem.cont605, !dbg !80, !prof !19

mem.cont605:                                      ; preds = %cusan_warn604, %mem.cont598
  %117 = load double, ptr %115, align 8, !dbg !80, !tbaa !75
  %118 = fmul contract double %90, %117, !dbg !80
  %119 = fadd contract double %114, %118, !dbg !80
  %120 = fsub contract double %105, %119, !dbg !81
  %121 = fneg contract double %120, !dbg !82
  %122 = fmul contract double %28, %121, !dbg !82
  %123 = tail call double @llvm.fma.f64(double %122, double 0x3FF71547652B82FE, double 0x4338000000000000), !dbg !83
  %124 = tail call i32 @llvm.nvvm.d2i.lo(double %123) #6, !dbg !83
  %125 = tail call double @llvm.nvvm.add.rn.d(double %123, double 0xC338000000000000) #6, !dbg !83
  %126 = tail call double @llvm.fma.f64(double %125, double 0xBFE62E42FEFA39EF, double %122), !dbg !83
  %127 = tail call double @llvm.fma.f64(double %125, double 0xBC7ABC9E3B39803F, double %126), !dbg !83
  %128 = tail call double @llvm.fma.f64(double %127, double 0x3E5ADE1569CE2BDF, double 0x3E928AF3FCA213EA), !dbg !83
  %129 = tail call double @llvm.fma.f64(double %128, double %127, double 0x3EC71DEE62401315), !dbg !83
  %130 = tail call double @llvm.fma.f64(double %129, double %127, double 0x3EFA01997C89EB71), !dbg !83
  %131 = tail call double @llvm.fma.f64(double %130, double %127, double 0x3F2A01A014761F65), !dbg !83
  %132 = tail call double @llvm.fma.f64(double %131, double %127, double 0x3F56C16C1852B7AF), !dbg !83
  %133 = tail call double @llvm.fma.f64(double %132, double %127, double 0x3F81111111122322), !dbg !83
  %134 = tail call double @llvm.fma.f64(double %133, double %127, double 0x3FA55555555502A1), !dbg !83
  %135 = tail call double @llvm.fma.f64(double %134, double %127, double 0x3FC5555555555511), !dbg !83
  %136 = tail call double @llvm.fma.f64(double %135, double %127, double 0x3FE000000000000B), !dbg !83
  %137 = tail call double @llvm.fma.f64(double %136, double %127, double 1.000000e+00), !dbg !83
  %138 = tail call double @llvm.fma.f64(double %137, double %127, double 1.000000e+00), !dbg !83
  %139 = tail call i32 @llvm.nvvm.d2i.lo(double %138) #6, !dbg !83
  %140 = tail call i32 @llvm.nvvm.d2i.hi(double %138) #6, !dbg !83
  %141 = shl i32 %124, 20, !dbg !83
  %142 = add i32 %140, %141, !dbg !83
  %143 = tail call double @llvm.nvvm.lohi.i2d(i32 %139, i32 %142) #6, !dbg !83
  %144 = tail call i32 @llvm.nvvm.d2i.hi(double %122) #6, !dbg !83
  %145 = bitcast i32 %144 to float, !dbg !83
  %146 = tail call float @llvm.nvvm.fabs.f32(float %145), !dbg !83
  %147 = fcmp olt float %146, 0x4010C46560000000, !dbg !83
  br i1 %147, label %163, label %148, !dbg !83

148:                                              ; preds = %mem.cont605
  %149 = fcmp olt double %122, 0.000000e+00, !dbg !83
  %150 = fadd double %122, 0x7FF0000000000000, !dbg !83
  %151 = select i1 %149, double 0.000000e+00, double %150, !dbg !83
  %152 = fcmp olt float %146, 0x4010E90000000000, !dbg !83
  br i1 %152, label %153, label %163, !dbg !83

153:                                              ; preds = %148
  %154 = sdiv i32 %124, 2, !dbg !83
  %155 = shl i32 %154, 20, !dbg !83
  %156 = add i32 %140, %155, !dbg !83
  %157 = tail call double @llvm.nvvm.lohi.i2d(i32 %139, i32 %156) #6, !dbg !83
  %158 = sub nsw i32 %124, %154, !dbg !83
  %159 = shl i32 %158, 20, !dbg !83
  %160 = add nsw i32 %159, 1072693248, !dbg !83
  %161 = tail call double @llvm.nvvm.lohi.i2d(i32 0, i32 %160) #6, !dbg !83
  %162 = fmul double %161, %157, !dbg !83
  br label %163, !dbg !83

163:                                              ; preds = %153, %148, %mem.cont605
  %164 = phi double [ %143, %mem.cont605 ], [ %162, %153 ], [ %151, %148 ], !dbg !83
  %165 = fmul contract double %164, 2.000000e+00, !dbg !87
  %166 = fsub contract double %86, %108, !dbg !88
  %167 = fmul contract double %166, %165, !dbg !89
  %168 = fsub contract double %88, %112, !dbg !90
  %169 = fmul contract double %168, %165, !dbg !91
  %170 = fsub contract double %90, %117, !dbg !92
  %171 = fmul contract double %170, %165, !dbg !93
  %172 = getelementptr inbounds nuw [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9qB_shared to ptr), i64 0, i64 %101, !dbg !94
  %cusan_lowerV606 = ptrtoint ptr %172 to i64, !dbg !94
  %173 = add i64 %cusan_lowerV606, 8, !dbg !94
  %cusan_isInvalidRight607 = icmp ugt i64 %173, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9qB_shared to ptr) to i64), i64 800), !dbg !94
  %cusan_accessOff608 = sub i64 %cusan_lowerV606, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9qB_shared to ptr) to i64), !dbg !94
  %cusan_isInvalidLeft609 = icmp slt i64 %cusan_accessOff608, 0, !dbg !94
  %cusan_isInvalid610 = or i1 %cusan_isInvalidRight607, %cusan_isInvalidLeft609, !dbg !94
  br i1 %cusan_isInvalid610, label %cusan_warn611, label %mem.cont612, !dbg !94, !prof !19

mem.cont612:                                      ; preds = %cusan_warn611, %163
  %174 = load double, ptr %172, align 8, !dbg !94, !tbaa !50
  %175 = fmul contract double %164, %174, !dbg !95
  %176 = fadd contract double %97, %175, !dbg !96
  %177 = fmul contract double %174, %167, !dbg !97
  %178 = fadd contract double %98, %177, !dbg !98
  %179 = fmul contract double %174, %169, !dbg !99
  %180 = fadd contract double %99, %179, !dbg !100
  %181 = fmul contract double %174, %171, !dbg !101
  %182 = fadd contract double %100, %181, !dbg !102
  %183 = add nuw nsw i32 %96, 1, !dbg !103
  %184 = icmp eq i32 %183, 100, !dbg !104
  br i1 %184, label %185, label %95, !dbg !76, !llvm.loop !105

185:                                              ; preds = %mem.cont612
  %.lcssa22 = phi double [ %176, %mem.cont612 ], !dbg !96
  %.lcssa21 = phi double [ %178, %mem.cont612 ], !dbg !98
  %.lcssa20 = phi double [ %180, %mem.cont612 ], !dbg !100
  %.lcssa = phi double [ %182, %mem.cont612 ], !dbg !102
  %cusan_ptrInt613 = ptrtoint ptr %cusan_newGEP167 to i64, !dbg !96
  %cusan_isInvalidPtr614 = icmp uge i64 %cusan_ptrInt613, -9223372036854775808, !dbg !96
  %cusan_rawPtrInt615 = and i64 %cusan_ptrInt613, -1152640029630136321, !dbg !96
  %cusan_rawPtr616 = inttoptr i64 %cusan_rawPtrInt615 to ptr, !dbg !96
  %cusan_isLocalShifted617 = lshr i64 %cusan_ptrInt613, 48, !dbg !96
  %cusan_isLocal618 = and i64 %cusan_isLocalShifted617, 1, !dbg !96
  %cusan_dynOff619 = mul i64 %cusan_isLocal618, 8, !dbg !96
  %cusan_dynOff620 = add i64 %cusan_dynOff619, 41, !dbg !96
  %cusan_ptrEpoch621 = lshr i64 %cusan_ptrInt613, 54, !dbg !96
  %cusan_ptrEpochCast622 = trunc i64 %cusan_ptrEpoch621 to i8, !dbg !96
  %cusan_isEpochInvalid623 = icmp ugt i8 %cusan_ptrEpochCast622, %cusan_epochRem, !dbg !96
  %cusan_isLocali1624 = trunc i64 %cusan_isLocal618 to i1, !dbg !96
  %cusan_isEpochInvalidOrPtr625 = and i1 %cusan_isEpochInvalid623, %cusan_isLocali1624, !dbg !96
  %cusan_tagPart626 = lshr i64 %cusan_ptrInt613, %cusan_dynOff620, !dbg !96
  %cusan_tag627 = and i64 %cusan_tagPart626, 63, !dbg !96
  %cusan_alignMask628 = shl i64 8, %cusan_tag627, !dbg !96
  %cusan_alignMask629 = sub i64 %cusan_alignMask628, 1, !dbg !96
  %cusan_alignMask630 = xor i64 %cusan_alignMask629, -1, !dbg !96
  %cusan_alignedPtrInt631 = and i64 %cusan_rawPtrInt615, %cusan_alignMask630, !dbg !96
  %cusan_alignedPtr632 = inttoptr i64 %cusan_alignedPtrInt631 to ptr, !dbg !96
  %cusan_exactSize633 = load i64, ptr %cusan_alignedPtr632, align 8, !dbg !96
  %cusan_bound634 = add i64 %cusan_rawPtrInt615, 8, !dbg !96
  %cusan_sizeBound635 = add i64 %cusan_alignedPtrInt631, %cusan_exactSize633, !dbg !96
  %cusan_isInvalid636 = icmp ugt i64 %cusan_bound634, %cusan_sizeBound635, !dbg !96
  %cusan_accessOff637 = sub i64 %cusan_rawPtrInt615, %cusan_alignedPtrInt631, !dbg !96
  %cusan_isInvalidLeft638 = icmp slt i64 %cusan_accessOff637, 8, !dbg !96
  %cusan_isInvalid639 = or i1 %cusan_isInvalid636, %cusan_isInvalidLeft638, !dbg !96
  %cusan_isInvalidFinal640 = or i1 %cusan_isInvalid639, %cusan_isInvalidPtr614, !dbg !96
  %cusan_isInvalidOrEpoch641 = or i1 %cusan_isInvalidFinal640, %cusan_isEpochInvalidOrPtr625, !dbg !96
  br i1 %cusan_isInvalidOrEpoch641, label %cusan_warn642, label %mem.cont643, !dbg !96, !prof !19

mem.cont643:                                      ; preds = %cusan_warn642, %185
  store double %.lcssa22, ptr %cusan_rawPtr616, align 8, !dbg !96, !tbaa !71, !cusan_instrumented !14
  %cusan_ptrInt644 = ptrtoint ptr %cusan_newGEP183 to i64, !dbg !98
  %cusan_isInvalidPtr645 = icmp uge i64 %cusan_ptrInt644, -9223372036854775808, !dbg !98
  %cusan_rawPtrInt646 = and i64 %cusan_ptrInt644, -1152640029630136321, !dbg !98
  %cusan_rawPtr647 = inttoptr i64 %cusan_rawPtrInt646 to ptr, !dbg !98
  %cusan_isLocalShifted648 = lshr i64 %cusan_ptrInt644, 48, !dbg !98
  %cusan_isLocal649 = and i64 %cusan_isLocalShifted648, 1, !dbg !98
  %cusan_dynOff650 = mul i64 %cusan_isLocal649, 8, !dbg !98
  %cusan_dynOff651 = add i64 %cusan_dynOff650, 41, !dbg !98
  %cusan_ptrEpoch652 = lshr i64 %cusan_ptrInt644, 54, !dbg !98
  %cusan_ptrEpochCast653 = trunc i64 %cusan_ptrEpoch652 to i8, !dbg !98
  %cusan_isEpochInvalid654 = icmp ugt i8 %cusan_ptrEpochCast653, %cusan_epochRem, !dbg !98
  %cusan_isLocali1655 = trunc i64 %cusan_isLocal649 to i1, !dbg !98
  %cusan_isEpochInvalidOrPtr656 = and i1 %cusan_isEpochInvalid654, %cusan_isLocali1655, !dbg !98
  %cusan_tagPart657 = lshr i64 %cusan_ptrInt644, %cusan_dynOff651, !dbg !98
  %cusan_tag658 = and i64 %cusan_tagPart657, 63, !dbg !98
  %cusan_alignMask659 = shl i64 8, %cusan_tag658, !dbg !98
  %cusan_alignMask660 = sub i64 %cusan_alignMask659, 1, !dbg !98
  %cusan_alignMask661 = xor i64 %cusan_alignMask660, -1, !dbg !98
  %cusan_alignedPtrInt662 = and i64 %cusan_rawPtrInt646, %cusan_alignMask661, !dbg !98
  %cusan_alignedPtr663 = inttoptr i64 %cusan_alignedPtrInt662 to ptr, !dbg !98
  %cusan_exactSize664 = load i64, ptr %cusan_alignedPtr663, align 8, !dbg !98
  %cusan_bound665 = add i64 %cusan_rawPtrInt646, 8, !dbg !98
  %cusan_sizeBound666 = add i64 %cusan_alignedPtrInt662, %cusan_exactSize664, !dbg !98
  %cusan_isInvalid667 = icmp ugt i64 %cusan_bound665, %cusan_sizeBound666, !dbg !98
  %cusan_accessOff668 = sub i64 %cusan_rawPtrInt646, %cusan_alignedPtrInt662, !dbg !98
  %cusan_isInvalidLeft669 = icmp slt i64 %cusan_accessOff668, 8, !dbg !98
  %cusan_isInvalid670 = or i1 %cusan_isInvalid667, %cusan_isInvalidLeft669, !dbg !98
  %cusan_isInvalidFinal671 = or i1 %cusan_isInvalid670, %cusan_isInvalidPtr645, !dbg !98
  %cusan_isInvalidOrEpoch672 = or i1 %cusan_isInvalidFinal671, %cusan_isEpochInvalidOrPtr656, !dbg !98
  br i1 %cusan_isInvalidOrEpoch672, label %cusan_warn673, label %mem.cont674, !dbg !98, !prof !19

mem.cont674:                                      ; preds = %cusan_warn673, %mem.cont643
  store double %.lcssa21, ptr %cusan_rawPtr647, align 8, !dbg !98, !tbaa !73, !cusan_instrumented !14
  %cusan_ptrInt675 = ptrtoint ptr %cusan_newGEP199 to i64, !dbg !100
  %cusan_isInvalidPtr676 = icmp uge i64 %cusan_ptrInt675, -9223372036854775808, !dbg !100
  %cusan_rawPtrInt677 = and i64 %cusan_ptrInt675, -1152640029630136321, !dbg !100
  %cusan_rawPtr678 = inttoptr i64 %cusan_rawPtrInt677 to ptr, !dbg !100
  %cusan_isLocalShifted679 = lshr i64 %cusan_ptrInt675, 48, !dbg !100
  %cusan_isLocal680 = and i64 %cusan_isLocalShifted679, 1, !dbg !100
  %cusan_dynOff681 = mul i64 %cusan_isLocal680, 8, !dbg !100
  %cusan_dynOff682 = add i64 %cusan_dynOff681, 41, !dbg !100
  %cusan_ptrEpoch683 = lshr i64 %cusan_ptrInt675, 54, !dbg !100
  %cusan_ptrEpochCast684 = trunc i64 %cusan_ptrEpoch683 to i8, !dbg !100
  %cusan_isEpochInvalid685 = icmp ugt i8 %cusan_ptrEpochCast684, %cusan_epochRem, !dbg !100
  %cusan_isLocali1686 = trunc i64 %cusan_isLocal680 to i1, !dbg !100
  %cusan_isEpochInvalidOrPtr687 = and i1 %cusan_isEpochInvalid685, %cusan_isLocali1686, !dbg !100
  %cusan_tagPart688 = lshr i64 %cusan_ptrInt675, %cusan_dynOff682, !dbg !100
  %cusan_tag689 = and i64 %cusan_tagPart688, 63, !dbg !100
  %cusan_alignMask690 = shl i64 8, %cusan_tag689, !dbg !100
  %cusan_alignMask691 = sub i64 %cusan_alignMask690, 1, !dbg !100
  %cusan_alignMask692 = xor i64 %cusan_alignMask691, -1, !dbg !100
  %cusan_alignedPtrInt693 = and i64 %cusan_rawPtrInt677, %cusan_alignMask692, !dbg !100
  %cusan_alignedPtr694 = inttoptr i64 %cusan_alignedPtrInt693 to ptr, !dbg !100
  %cusan_exactSize695 = load i64, ptr %cusan_alignedPtr694, align 8, !dbg !100
  %cusan_bound696 = add i64 %cusan_rawPtrInt677, 8, !dbg !100
  %cusan_sizeBound697 = add i64 %cusan_alignedPtrInt693, %cusan_exactSize695, !dbg !100
  %cusan_isInvalid698 = icmp ugt i64 %cusan_bound696, %cusan_sizeBound697, !dbg !100
  %cusan_accessOff699 = sub i64 %cusan_rawPtrInt677, %cusan_alignedPtrInt693, !dbg !100
  %cusan_isInvalidLeft700 = icmp slt i64 %cusan_accessOff699, 8, !dbg !100
  %cusan_isInvalid701 = or i1 %cusan_isInvalid698, %cusan_isInvalidLeft700, !dbg !100
  %cusan_isInvalidFinal702 = or i1 %cusan_isInvalid701, %cusan_isInvalidPtr676, !dbg !100
  %cusan_isInvalidOrEpoch703 = or i1 %cusan_isInvalidFinal702, %cusan_isEpochInvalidOrPtr687, !dbg !100
  br i1 %cusan_isInvalidOrEpoch703, label %cusan_warn704, label %mem.cont705, !dbg !100, !prof !19

mem.cont705:                                      ; preds = %cusan_warn704, %mem.cont674
  store double %.lcssa20, ptr %cusan_rawPtr678, align 8, !dbg !100, !tbaa !74, !cusan_instrumented !14
  %cusan_ptrInt706 = ptrtoint ptr %cusan_newGEP215 to i64, !dbg !102
  %cusan_isInvalidPtr707 = icmp uge i64 %cusan_ptrInt706, -9223372036854775808, !dbg !102
  %cusan_rawPtrInt708 = and i64 %cusan_ptrInt706, -1152640029630136321, !dbg !102
  %cusan_rawPtr709 = inttoptr i64 %cusan_rawPtrInt708 to ptr, !dbg !102
  %cusan_isLocalShifted710 = lshr i64 %cusan_ptrInt706, 48, !dbg !102
  %cusan_isLocal711 = and i64 %cusan_isLocalShifted710, 1, !dbg !102
  %cusan_dynOff712 = mul i64 %cusan_isLocal711, 8, !dbg !102
  %cusan_dynOff713 = add i64 %cusan_dynOff712, 41, !dbg !102
  %cusan_ptrEpoch714 = lshr i64 %cusan_ptrInt706, 54, !dbg !102
  %cusan_ptrEpochCast715 = trunc i64 %cusan_ptrEpoch714 to i8, !dbg !102
  %cusan_isEpochInvalid716 = icmp ugt i8 %cusan_ptrEpochCast715, %cusan_epochRem, !dbg !102
  %cusan_isLocali1717 = trunc i64 %cusan_isLocal711 to i1, !dbg !102
  %cusan_isEpochInvalidOrPtr718 = and i1 %cusan_isEpochInvalid716, %cusan_isLocali1717, !dbg !102
  %cusan_tagPart719 = lshr i64 %cusan_ptrInt706, %cusan_dynOff713, !dbg !102
  %cusan_tag720 = and i64 %cusan_tagPart719, 63, !dbg !102
  %cusan_alignMask721 = shl i64 8, %cusan_tag720, !dbg !102
  %cusan_alignMask722 = sub i64 %cusan_alignMask721, 1, !dbg !102
  %cusan_alignMask723 = xor i64 %cusan_alignMask722, -1, !dbg !102
  %cusan_alignedPtrInt724 = and i64 %cusan_rawPtrInt708, %cusan_alignMask723, !dbg !102
  %cusan_alignedPtr725 = inttoptr i64 %cusan_alignedPtrInt724 to ptr, !dbg !102
  %cusan_exactSize726 = load i64, ptr %cusan_alignedPtr725, align 8, !dbg !102
  %cusan_bound727 = add i64 %cusan_rawPtrInt708, 8, !dbg !102
  %cusan_sizeBound728 = add i64 %cusan_alignedPtrInt724, %cusan_exactSize726, !dbg !102
  %cusan_isInvalid729 = icmp ugt i64 %cusan_bound727, %cusan_sizeBound728, !dbg !102
  %cusan_accessOff730 = sub i64 %cusan_rawPtrInt708, %cusan_alignedPtrInt724, !dbg !102
  %cusan_isInvalidLeft731 = icmp slt i64 %cusan_accessOff730, 8, !dbg !102
  %cusan_isInvalid732 = or i1 %cusan_isInvalid729, %cusan_isInvalidLeft731, !dbg !102
  %cusan_isInvalidFinal733 = or i1 %cusan_isInvalid732, %cusan_isInvalidPtr707, !dbg !102
  %cusan_isInvalidOrEpoch734 = or i1 %cusan_isInvalidFinal733, %cusan_isEpochInvalidOrPtr718, !dbg !102
  br i1 %cusan_isInvalidOrEpoch734, label %cusan_warn735, label %mem.cont736, !dbg !102, !prof !19

mem.cont736:                                      ; preds = %cusan_warn735, %mem.cont705
  store double %.lcssa, ptr %cusan_rawPtr709, align 8, !dbg !102, !tbaa !75, !cusan_instrumented !14
  br label %186, !dbg !70

186:                                              ; preds = %mem.cont736, %81
  tail call void @llvm.nvvm.barrier0(), !dbg !108
  %187 = add nuw nsw i32 %61, 1, !dbg !109
  %cusan_ptrInt737 = ptrtoint ptr %cusan_newGEP103 to i64, !dbg !52
  %cusan_isInvalidPtr738 = icmp uge i64 %cusan_ptrInt737, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt739 = and i64 %cusan_ptrInt737, -1152640029630136321, !dbg !52
  %cusan_rawPtr740 = inttoptr i64 %cusan_rawPtrInt739 to ptr, !dbg !52
  %cusan_isLocalShifted741 = lshr i64 %cusan_ptrInt737, 48, !dbg !52
  %cusan_isLocal742 = and i64 %cusan_isLocalShifted741, 1, !dbg !52
  %cusan_dynOff743 = mul i64 %cusan_isLocal742, 8, !dbg !52
  %cusan_dynOff744 = add i64 %cusan_dynOff743, 41, !dbg !52
  %cusan_ptrEpoch745 = lshr i64 %cusan_ptrInt737, 54, !dbg !52
  %cusan_ptrEpochCast746 = trunc i64 %cusan_ptrEpoch745 to i8, !dbg !52
  %cusan_isEpochInvalid747 = icmp ugt i8 %cusan_ptrEpochCast746, %cusan_epochRem, !dbg !52
  %cusan_isLocali1748 = trunc i64 %cusan_isLocal742 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr749 = and i1 %cusan_isEpochInvalid747, %cusan_isLocali1748, !dbg !52
  %cusan_tagPart750 = lshr i64 %cusan_ptrInt737, %cusan_dynOff744, !dbg !52
  %cusan_tag751 = and i64 %cusan_tagPart750, 63, !dbg !52
  %cusan_alignMask752 = shl i64 8, %cusan_tag751, !dbg !52
  %cusan_alignMask753 = sub i64 %cusan_alignMask752, 1, !dbg !52
  %cusan_alignMask754 = xor i64 %cusan_alignMask753, -1, !dbg !52
  %cusan_alignedPtrInt755 = and i64 %cusan_rawPtrInt739, %cusan_alignMask754, !dbg !52
  %cusan_alignedPtr756 = inttoptr i64 %cusan_alignedPtrInt755 to ptr, !dbg !52
  %cusan_exactSize757 = load i64, ptr %cusan_alignedPtr756, align 8, !dbg !52
  %cusan_bound758 = add i64 %cusan_rawPtrInt739, 4, !dbg !52
  %cusan_sizeBound759 = add i64 %cusan_alignedPtrInt755, %cusan_exactSize757, !dbg !52
  %cusan_isInvalid760 = icmp ugt i64 %cusan_bound758, %cusan_sizeBound759, !dbg !52
  %cusan_accessOff761 = sub i64 %cusan_rawPtrInt739, %cusan_alignedPtrInt755, !dbg !52
  %cusan_isInvalidLeft762 = icmp slt i64 %cusan_accessOff761, 8, !dbg !52
  %cusan_isInvalid763 = or i1 %cusan_isInvalid760, %cusan_isInvalidLeft762, !dbg !52
  %cusan_isInvalidFinal764 = or i1 %cusan_isInvalid763, %cusan_isInvalidPtr738, !dbg !52
  %cusan_isInvalidOrEpoch765 = or i1 %cusan_isInvalidFinal764, %cusan_isEpochInvalidOrPtr749, !dbg !52
  br i1 %cusan_isInvalidOrEpoch765, label %cusan_warn766, label %mem.cont767, !dbg !52, !prof !19

mem.cont767:                                      ; preds = %cusan_warn766, %186
  %188 = load i32, ptr %cusan_rawPtr740, align 8, !dbg !52, !tbaa !53, !cusan_instrumented !14
  %189 = icmp slt i32 %61, %188, !dbg !54
  br i1 %189, label %60, label %.loopexit.loopexit, !dbg !55, !llvm.loop !110

.loopexit.loopexit:                               ; preds = %mem.cont767
  br label %.loopexit, !dbg !112

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont325, %mem.cont
  ret void, !dbg !112

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !15, !cusan_instrumented !14
  br label %mem.cont, !dbg !15

cusan_warn293:                                    ; preds = %25
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !14
  br label %mem.cont294, !dbg !39

cusan_warn324:                                    ; preds = %41
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !14
  br label %mem.cont325, !dbg !52

cusan_warn355:                                    ; preds = %63
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !14
  br label %mem.cont356, !dbg !57

cusan_warn386:                                    ; preds = %71
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !14
  br label %mem.cont387, !dbg !63

cusan_warn417:                                    ; preds = %mem.cont387
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !67, !cusan_instrumented !14
  br label %mem.cont418, !dbg !67

cusan_warn424:                                    ; preds = %mem.cont418
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !68, !cusan_instrumented !14
  br label %mem.cont425, !dbg !68

cusan_warn431:                                    ; preds = %82
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont432

cusan_warn438:                                    ; preds = %mem.cont432
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont439

cusan_warn445:                                    ; preds = %mem.cont439
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont446

cusan_warn452:                                    ; preds = %mem.cont446
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont453

cusan_warn483:                                    ; preds = %mem.cont453
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont484

cusan_warn514:                                    ; preds = %mem.cont484
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont515

cusan_warn545:                                    ; preds = %mem.cont515
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont546

cusan_warn576:                                    ; preds = %mem.cont546
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont577

cusan_warn583:                                    ; preds = %95
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !78, !cusan_instrumented !14
  br label %mem.cont584, !dbg !78

cusan_warn590:                                    ; preds = %mem.cont584
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !80, !cusan_instrumented !14
  br label %mem.cont591, !dbg !80

cusan_warn597:                                    ; preds = %mem.cont591
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !80, !cusan_instrumented !14
  br label %mem.cont598, !dbg !80

cusan_warn604:                                    ; preds = %mem.cont598
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !80, !cusan_instrumented !14
  br label %mem.cont605, !dbg !80

cusan_warn611:                                    ; preds = %163
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !14
  br label %mem.cont612, !dbg !94

cusan_warn642:                                    ; preds = %185
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !96, !cusan_instrumented !14
  br label %mem.cont643, !dbg !96

cusan_warn673:                                    ; preds = %mem.cont643
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !98, !cusan_instrumented !14
  br label %mem.cont674, !dbg !98

cusan_warn704:                                    ; preds = %mem.cont674
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !14
  br label %mem.cont705, !dbg !100

cusan_warn735:                                    ; preds = %mem.cont705
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !14
  br label %mem.cont736, !dbg !102

cusan_warn766:                                    ; preds = %186
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !14
  br label %mem.cont767, !dbg !52
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.lo(double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.add.rn.d(double, double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.hi(double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.lohi.i2d(i32, i32) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fma.f64(double, double, double) #3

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

attributes #0 = { convergent norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { alwaysinline }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nounwind }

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
!7 = !DIFile(filename: "kernel/kernel_gpu_cuda_wrapper.cu", directory: "/home/john/nvidia/rodinia/cuda/lavaMD")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "kernel_gpu_cuda", scope: !12, file: !12, line: 5, type: !13, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "kernel/./kernel_gpu_cuda.cu", directory: "/home/john/nvidia/rodinia/cuda/lavaMD")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 17, column: 11, scope: !11)
!19 = !{!"branch_weights", i32 0, i32 1}
!20 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 18, column: 11, scope: !11)
!23 = !DILocation(line: 27, column: 5, scope: !11)
!24 = !DILocation(line: 27, column: 18, scope: !11)
!25 = !{!26, !30, i64 16}
!26 = !{!"_ZTS7dim_str", !27, i64 0, !27, i64 4, !27, i64 8, !27, i64 12, !30, i64 16, !30, i64 24, !30, i64 32, !30, i64 40, !30, i64 48}
!27 = !{!"int", !28, i64 0}
!28 = !{!"omnipotent char", !29, i64 0}
!29 = !{!"Simple C++ TBAA"}
!30 = !{!"long", !28, i64 0}
!31 = !DILocation(line: 27, column: 7, scope: !11)
!32 = !DILocation(line: 35, column: 25, scope: !11)
!33 = !{!34, !35, i64 0}
!34 = !{!"_ZTS7par_str", !35, i64 0}
!35 = !{!"double", !28, i64 0}
!36 = !DILocation(line: 35, column: 14, scope: !11)
!37 = !DILocation(line: 35, column: 30, scope: !11)
!38 = !DILocation(line: 72, column: 13, scope: !11)
!39 = !DILocation(line: 72, column: 27, scope: !11)
!40 = !{!41, !30, i64 16}
!41 = !{!"_ZTS7box_str", !27, i64 0, !27, i64 4, !27, i64 8, !27, i64 12, !30, i64 16, !27, i64 24, !28, i64 32}
!42 = !DILocation(line: 75, column: 9, scope: !11)
!43 = !DILocation(line: 76, column: 9, scope: !11)
!44 = !DILocation(line: 83, column: 12, scope: !11)
!45 = !DILocation(line: 83, column: 3, scope: !11)
!46 = !DILocation(line: 84, column: 21, scope: !11)
!47 = !DILocation(line: 84, column: 4, scope: !11)
!48 = !DILocation(line: 84, column: 19, scope: !11)
!49 = !{i64 0, i64 8, !50, i64 8, i64 8, !50, i64 16, i64 8, !50, i64 24, i64 8, !50}
!50 = !{!35, !35, i64 0}
!51 = !DILocation(line: 90, column: 3, scope: !11)
!52 = !DILocation(line: 97, column: 32, scope: !11)
!53 = !{!41, !27, i64 24}
!54 = !DILocation(line: 97, column: 14, scope: !11)
!55 = !DILocation(line: 97, column: 3, scope: !11)
!56 = !DILocation(line: 103, column: 8, scope: !11)
!57 = !DILocation(line: 107, column: 38, scope: !11)
!58 = !{!59, !27, i64 12}
!59 = !{!"_ZTS7nei_str", !27, i64 0, !27, i64 4, !27, i64 8, !27, i64 12, !30, i64 16}
!60 = !DILocation(line: 0, scope: !11)
!61 = !DILocation(line: 126, column: 4, scope: !11)
!62 = !DILocation(line: 115, column: 14, scope: !11)
!63 = !DILocation(line: 115, column: 33, scope: !11)
!64 = !DILocation(line: 118, column: 10, scope: !11)
!65 = !DILocation(line: 127, column: 22, scope: !11)
!66 = !DILocation(line: 127, column: 20, scope: !11)
!67 = !DILocation(line: 128, column: 22, scope: !11)
!68 = !DILocation(line: 128, column: 20, scope: !11)
!69 = !DILocation(line: 134, column: 4, scope: !11)
!70 = !DILocation(line: 142, column: 4, scope: !11)
!71 = !{!72, !35, i64 0}
!72 = !{!"_ZTS11FOUR_VECTOR", !35, i64 0, !35, i64 8, !35, i64 16, !35, i64 24}
!73 = !{!72, !35, i64 8}
!74 = !{!72, !35, i64 16}
!75 = !{!72, !35, i64 24}
!76 = !DILocation(line: 145, column: 5, scope: !11)
!77 = !DILocation(line: 166, column: 38, scope: !11)
!78 = !DILocation(line: 166, column: 51, scope: !11)
!79 = !DILocation(line: 166, column: 32, scope: !11)
!80 = !DILocation(line: 166, column: 55, scope: !11)
!81 = !DILocation(line: 166, column: 53, scope: !11)
!82 = !DILocation(line: 168, column: 15, scope: !11)
!83 = !DILocation(line: 108, column: 44, scope: !84, inlinedAt: !86)
!84 = distinct !DISubprogram(name: "exp", scope: !85, file: !85, line: 108, type: !13, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!85 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!86 = distinct !DILocation(line: 168, column: 11, scope: !11)
!87 = !DILocation(line: 169, column: 12, scope: !11)
!88 = !DILocation(line: 171, column: 34, scope: !11)
!89 = !DILocation(line: 172, column: 13, scope: !11)
!90 = !DILocation(line: 173, column: 34, scope: !11)
!91 = !DILocation(line: 174, column: 13, scope: !11)
!92 = !DILocation(line: 175, column: 34, scope: !11)
!93 = !DILocation(line: 176, column: 13, scope: !11)
!94 = !DILocation(line: 178, column: 33, scope: !11)
!95 = !DILocation(line: 178, column: 45, scope: !11)
!96 = !DILocation(line: 178, column: 16, scope: !11)
!97 = !DILocation(line: 179, column: 45, scope: !11)
!98 = !DILocation(line: 179, column: 16, scope: !11)
!99 = !DILocation(line: 180, column: 45, scope: !11)
!100 = !DILocation(line: 180, column: 16, scope: !11)
!101 = !DILocation(line: 181, column: 45, scope: !11)
!102 = !DILocation(line: 181, column: 16, scope: !11)
!103 = !DILocation(line: 145, column: 38, scope: !11)
!104 = !DILocation(line: 145, column: 16, scope: !11)
!105 = distinct !{!105, !76, !106, !107}
!106 = !DILocation(line: 183, column: 5, scope: !11)
!107 = !{!"llvm.loop.mustprogress"}
!108 = !DILocation(line: 194, column: 4, scope: !11)
!109 = !DILocation(line: 97, column: 38, scope: !11)
!110 = distinct !{!110, !55, !111, !107}
!111 = !DILocation(line: 200, column: 3, scope: !11)
!112 = !DILocation(line: 214, column: 1, scope: !11)
