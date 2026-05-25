; ModuleID = 'srad.dev.ll'
source_filename = "srad.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5north = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5south = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4east = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4west = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE7south_c = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE6east_c = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE13c_cuda_result = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE4temp = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z11srad_cuda_1PfS_S_S_S_S_iif(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef writeonly captures(none) %5, i32 noundef %6, i32 noundef %7, float noundef %8) local_unnamed_addr #0 !dbg !11 {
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
  %10 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !15
  %11 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !15
  %12 = add i32 %11, %10, !dbg !15
  %13 = add i32 %cusan_tid_x, %12, !dbg !15
  %14 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !15
  %15 = mul i32 %cusan_blk_z, %14, !dbg !15
  %16 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !15
  %17 = add i32 %16, %15, !dbg !15
  %18 = add i32 %cusan_blk_x, %17, !dbg !15
  %19 = mul i32 %18, %blockSize, !dbg !15
  %20 = add i32 %13, %19, !dbg !15
  %cusan_epochIdx = urem i32 %20, 524288, !dbg !15
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !15
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !15
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !15
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !15
  %21 = add i64 %cusan_lowerV, 1, !dbg !15
  %cusan_isInvalidRight = icmp ugt i64 %21, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !15
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !15
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !15
  %cusan_isInvalid230 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !15
  br i1 %cusan_isInvalid230, label %cusan_warn, label %mem.cont, !dbg !15, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %9
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !15
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !15
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !20
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !26
  %26 = shl nsw i32 %6, 4, !dbg !29
  %27 = mul i32 %26, %23, !dbg !30
  %28 = shl nsw i32 %22, 4, !dbg !31
  %29 = add nsw i32 %27, %28, !dbg !32
  %30 = mul nsw i32 %6, %25, !dbg !33
  %31 = add nsw i32 %29, %30, !dbg !34
  %32 = add nsw i32 %31, %24, !dbg !35
  %33 = add i32 %29, %24, !dbg !36
  %34 = sub i32 %33, %6, !dbg !37
  %35 = add i32 %33, %26, !dbg !38
  %36 = sext i32 %34 to i64, !dbg !39
  %37 = getelementptr inbounds float, ptr %4, i64 %36, !dbg !39
  %cusan_origPtrInt = ptrtoint ptr %4 to i64, !dbg !39
  %cusan_gepPtrInt = ptrtoint ptr %37 to i64, !dbg !39
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !39
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !39
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !39
  %cusan_dynOff5 = add i64 %cusan_dynOff, 41, !dbg !39
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff5, !dbg !39
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !39
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !39
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !39
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !39
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !39
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !39
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !39
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !39
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !39
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !39
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !39
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !39
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !39
  %cusan_isLocalShifted231 = lshr i64 %cusan_ptrInt, 48, !dbg !39
  %cusan_isLocal232 = and i64 %cusan_isLocalShifted231, 1, !dbg !39
  %cusan_dynOff233 = mul i64 %cusan_isLocal232, 8, !dbg !39
  %cusan_dynOff234 = add i64 %cusan_dynOff233, 41, !dbg !39
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !39
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !39
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !39
  %cusan_isLocali1 = trunc i64 %cusan_isLocal232 to i1, !dbg !39
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !39
  %cusan_tagPart235 = lshr i64 %cusan_ptrInt, %cusan_dynOff234, !dbg !39
  %cusan_tag236 = and i64 %cusan_tagPart235, 63, !dbg !39
  %cusan_alignMask = shl i64 8, %cusan_tag236, !dbg !39
  %cusan_alignMask237 = sub i64 %cusan_alignMask, 1, !dbg !39
  %cusan_alignMask238 = xor i64 %cusan_alignMask237, -1, !dbg !39
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask238, !dbg !39
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !39
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !39
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !39
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !39
  %cusan_isInvalid239 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !39
  %cusan_accessOff240 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !39
  %cusan_isInvalidLeft241 = icmp slt i64 %cusan_accessOff240, 8, !dbg !39
  %cusan_isInvalid242 = or i1 %cusan_isInvalid239, %cusan_isInvalidLeft241, !dbg !39
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid242, %cusan_isInvalidPtr, !dbg !39
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !39
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn243, label %mem.cont244, !dbg !39, !prof !19

mem.cont244:                                      ; preds = %cusan_warn243, %mem.cont
  %38 = load float, ptr %cusan_rawPtr, align 4, !dbg !39, !tbaa !40, !cusan_instrumented !14
  %39 = zext nneg i32 %25 to i64, !dbg !44
  %40 = zext nneg i32 %24 to i64, !dbg !44
  %41 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5north to ptr), i64 0, i64 %39, i64 %40, !dbg !44
  %cusan_lowerV245 = ptrtoint ptr %41 to i64, !dbg !45
  %42 = add i64 %cusan_lowerV245, 4, !dbg !45
  %cusan_isInvalidRight246 = icmp ugt i64 %42, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5north to ptr) to i64), i64 1024), !dbg !45
  %cusan_accessOff247 = sub i64 %cusan_lowerV245, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5north to ptr) to i64), !dbg !45
  %cusan_isInvalidLeft248 = icmp slt i64 %cusan_accessOff247, 0, !dbg !45
  %cusan_isInvalid249 = or i1 %cusan_isInvalidRight246, %cusan_isInvalidLeft248, !dbg !45
  br i1 %cusan_isInvalid249, label %cusan_warn250, label %mem.cont251, !dbg !45, !prof !19

mem.cont251:                                      ; preds = %cusan_warn250, %mem.cont244
  store float %38, ptr %41, align 4, !dbg !45, !tbaa !40
  %43 = sext i32 %35 to i64, !dbg !46
  %44 = getelementptr inbounds float, ptr %4, i64 %43, !dbg !46
  %cusan_origPtrInt6 = ptrtoint ptr %4 to i64, !dbg !46
  %cusan_gepPtrInt7 = ptrtoint ptr %44 to i64, !dbg !46
  %cusan_isLocalShifted8 = lshr i64 %cusan_origPtrInt6, 48, !dbg !46
  %cusan_isLocal9 = and i64 %cusan_isLocalShifted8, 1, !dbg !46
  %cusan_dynOff10 = mul i64 %cusan_isLocal9, 8, !dbg !46
  %cusan_dynOff11 = add i64 %cusan_dynOff10, 41, !dbg !46
  %cusan_tagPart12 = lshr i64 %cusan_origPtrInt6, %cusan_dynOff11, !dbg !46
  %cusan_tag13 = and i64 %cusan_tagPart12, 63, !dbg !46
  %cusan_shiftBaseSize14 = add i64 %cusan_tag13, 3, !dbg !46
  %cusan_leastBits15 = xor i64 %cusan_origPtrInt6, %cusan_gepPtrInt7, !dbg !46
  %cusan_isInvalid16 = lshr i64 %cusan_leastBits15, %cusan_shiftBaseSize14, !dbg !46
  %cusan_isInvalidCmp17 = icmp ugt i64 %cusan_isInvalid16, 0, !dbg !46
  %cusan_isInvalidZExt18 = zext i1 %cusan_isInvalidCmp17 to i64, !dbg !46
  %cusan_isInvalidShifted19 = shl i64 %cusan_isInvalidZExt18, 63, !dbg !46
  %cusan_newGEPInt20 = or i64 %cusan_gepPtrInt7, %cusan_isInvalidShifted19, !dbg !46
  %cusan_newGEP21 = inttoptr i64 %cusan_newGEPInt20 to ptr, !dbg !46
  %cusan_ptrInt252 = ptrtoint ptr %cusan_newGEP21 to i64, !dbg !46
  %cusan_isInvalidPtr253 = icmp uge i64 %cusan_ptrInt252, -9223372036854775808, !dbg !46
  %cusan_rawPtrInt254 = and i64 %cusan_ptrInt252, -1152640029630136321, !dbg !46
  %cusan_rawPtr255 = inttoptr i64 %cusan_rawPtrInt254 to ptr, !dbg !46
  %cusan_isLocalShifted256 = lshr i64 %cusan_ptrInt252, 48, !dbg !46
  %cusan_isLocal257 = and i64 %cusan_isLocalShifted256, 1, !dbg !46
  %cusan_dynOff258 = mul i64 %cusan_isLocal257, 8, !dbg !46
  %cusan_dynOff259 = add i64 %cusan_dynOff258, 41, !dbg !46
  %cusan_ptrEpoch260 = lshr i64 %cusan_ptrInt252, 54, !dbg !46
  %cusan_ptrEpochCast261 = trunc i64 %cusan_ptrEpoch260 to i8, !dbg !46
  %cusan_isEpochInvalid262 = icmp ugt i8 %cusan_ptrEpochCast261, %cusan_epochRem, !dbg !46
  %cusan_isLocali1263 = trunc i64 %cusan_isLocal257 to i1, !dbg !46
  %cusan_isEpochInvalidOrPtr264 = and i1 %cusan_isEpochInvalid262, %cusan_isLocali1263, !dbg !46
  %cusan_tagPart265 = lshr i64 %cusan_ptrInt252, %cusan_dynOff259, !dbg !46
  %cusan_tag266 = and i64 %cusan_tagPart265, 63, !dbg !46
  %cusan_alignMask267 = shl i64 8, %cusan_tag266, !dbg !46
  %cusan_alignMask268 = sub i64 %cusan_alignMask267, 1, !dbg !46
  %cusan_alignMask269 = xor i64 %cusan_alignMask268, -1, !dbg !46
  %cusan_alignedPtrInt270 = and i64 %cusan_rawPtrInt254, %cusan_alignMask269, !dbg !46
  %cusan_alignedPtr271 = inttoptr i64 %cusan_alignedPtrInt270 to ptr, !dbg !46
  %cusan_exactSize272 = load i64, ptr %cusan_alignedPtr271, align 8, !dbg !46
  %cusan_bound273 = add i64 %cusan_rawPtrInt254, 4, !dbg !46
  %cusan_sizeBound274 = add i64 %cusan_alignedPtrInt270, %cusan_exactSize272, !dbg !46
  %cusan_isInvalid275 = icmp ugt i64 %cusan_bound273, %cusan_sizeBound274, !dbg !46
  %cusan_accessOff276 = sub i64 %cusan_rawPtrInt254, %cusan_alignedPtrInt270, !dbg !46
  %cusan_isInvalidLeft277 = icmp slt i64 %cusan_accessOff276, 8, !dbg !46
  %cusan_isInvalid278 = or i1 %cusan_isInvalid275, %cusan_isInvalidLeft277, !dbg !46
  %cusan_isInvalidFinal279 = or i1 %cusan_isInvalid278, %cusan_isInvalidPtr253, !dbg !46
  %cusan_isInvalidOrEpoch280 = or i1 %cusan_isInvalidFinal279, %cusan_isEpochInvalidOrPtr264, !dbg !46
  br i1 %cusan_isInvalidOrEpoch280, label %cusan_warn281, label %mem.cont282, !dbg !46, !prof !19

mem.cont282:                                      ; preds = %cusan_warn281, %mem.cont251
  %45 = load float, ptr %cusan_rawPtr255, align 4, !dbg !46, !tbaa !40, !cusan_instrumented !14
  %46 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5south to ptr), i64 0, i64 %39, i64 %40, !dbg !47
  %cusan_lowerV283 = ptrtoint ptr %46 to i64, !dbg !48
  %47 = add i64 %cusan_lowerV283, 4, !dbg !48
  %cusan_isInvalidRight284 = icmp ugt i64 %47, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5south to ptr) to i64), i64 1024), !dbg !48
  %cusan_accessOff285 = sub i64 %cusan_lowerV283, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5south to ptr) to i64), !dbg !48
  %cusan_isInvalidLeft286 = icmp slt i64 %cusan_accessOff285, 0, !dbg !48
  %cusan_isInvalid287 = or i1 %cusan_isInvalidRight284, %cusan_isInvalidLeft286, !dbg !48
  br i1 %cusan_isInvalid287, label %cusan_warn288, label %mem.cont289, !dbg !48, !prof !19

mem.cont289:                                      ; preds = %cusan_warn288, %mem.cont282
  store float %45, ptr %46, align 4, !dbg !48, !tbaa !40
  %48 = icmp eq i32 %23, 0, !dbg !49
  br i1 %48, label %49, label %55, !dbg !49

49:                                               ; preds = %mem.cont289
  %50 = add nuw nsw i32 %28, %24, !dbg !50
  %51 = zext nneg i32 %50 to i64, !dbg !51
  %52 = getelementptr inbounds nuw float, ptr %4, i64 %51, !dbg !51
  %cusan_origPtrInt22 = ptrtoint ptr %4 to i64, !dbg !51
  %cusan_gepPtrInt23 = ptrtoint ptr %52 to i64, !dbg !51
  %cusan_isLocalShifted24 = lshr i64 %cusan_origPtrInt22, 48, !dbg !51
  %cusan_isLocal25 = and i64 %cusan_isLocalShifted24, 1, !dbg !51
  %cusan_dynOff26 = mul i64 %cusan_isLocal25, 8, !dbg !51
  %cusan_dynOff27 = add i64 %cusan_dynOff26, 41, !dbg !51
  %cusan_tagPart28 = lshr i64 %cusan_origPtrInt22, %cusan_dynOff27, !dbg !51
  %cusan_tag29 = and i64 %cusan_tagPart28, 63, !dbg !51
  %cusan_shiftBaseSize30 = add i64 %cusan_tag29, 3, !dbg !51
  %cusan_leastBits31 = xor i64 %cusan_origPtrInt22, %cusan_gepPtrInt23, !dbg !51
  %cusan_isInvalid32 = lshr i64 %cusan_leastBits31, %cusan_shiftBaseSize30, !dbg !51
  %cusan_isInvalidCmp33 = icmp ugt i64 %cusan_isInvalid32, 0, !dbg !51
  %cusan_isInvalidZExt34 = zext i1 %cusan_isInvalidCmp33 to i64, !dbg !51
  %cusan_isInvalidShifted35 = shl i64 %cusan_isInvalidZExt34, 63, !dbg !51
  %cusan_newGEPInt36 = or i64 %cusan_gepPtrInt23, %cusan_isInvalidShifted35, !dbg !51
  %cusan_newGEP37 = inttoptr i64 %cusan_newGEPInt36 to ptr, !dbg !51
  %cusan_ptrInt290 = ptrtoint ptr %cusan_newGEP37 to i64, !dbg !51
  %cusan_isInvalidPtr291 = icmp uge i64 %cusan_ptrInt290, -9223372036854775808, !dbg !51
  %cusan_rawPtrInt292 = and i64 %cusan_ptrInt290, -1152640029630136321, !dbg !51
  %cusan_rawPtr293 = inttoptr i64 %cusan_rawPtrInt292 to ptr, !dbg !51
  %cusan_isLocalShifted294 = lshr i64 %cusan_ptrInt290, 48, !dbg !51
  %cusan_isLocal295 = and i64 %cusan_isLocalShifted294, 1, !dbg !51
  %cusan_dynOff296 = mul i64 %cusan_isLocal295, 8, !dbg !51
  %cusan_dynOff297 = add i64 %cusan_dynOff296, 41, !dbg !51
  %cusan_ptrEpoch298 = lshr i64 %cusan_ptrInt290, 54, !dbg !51
  %cusan_ptrEpochCast299 = trunc i64 %cusan_ptrEpoch298 to i8, !dbg !51
  %cusan_isEpochInvalid300 = icmp ugt i8 %cusan_ptrEpochCast299, %cusan_epochRem, !dbg !51
  %cusan_isLocali1301 = trunc i64 %cusan_isLocal295 to i1, !dbg !51
  %cusan_isEpochInvalidOrPtr302 = and i1 %cusan_isEpochInvalid300, %cusan_isLocali1301, !dbg !51
  %cusan_tagPart303 = lshr i64 %cusan_ptrInt290, %cusan_dynOff297, !dbg !51
  %cusan_tag304 = and i64 %cusan_tagPart303, 63, !dbg !51
  %cusan_alignMask305 = shl i64 8, %cusan_tag304, !dbg !51
  %cusan_alignMask306 = sub i64 %cusan_alignMask305, 1, !dbg !51
  %cusan_alignMask307 = xor i64 %cusan_alignMask306, -1, !dbg !51
  %cusan_alignedPtrInt308 = and i64 %cusan_rawPtrInt292, %cusan_alignMask307, !dbg !51
  %cusan_alignedPtr309 = inttoptr i64 %cusan_alignedPtrInt308 to ptr, !dbg !51
  %cusan_exactSize310 = load i64, ptr %cusan_alignedPtr309, align 8, !dbg !51
  %cusan_bound311 = add i64 %cusan_rawPtrInt292, 4, !dbg !51
  %cusan_sizeBound312 = add i64 %cusan_alignedPtrInt308, %cusan_exactSize310, !dbg !51
  %cusan_isInvalid313 = icmp ugt i64 %cusan_bound311, %cusan_sizeBound312, !dbg !51
  %cusan_accessOff314 = sub i64 %cusan_rawPtrInt292, %cusan_alignedPtrInt308, !dbg !51
  %cusan_isInvalidLeft315 = icmp slt i64 %cusan_accessOff314, 8, !dbg !51
  %cusan_isInvalid316 = or i1 %cusan_isInvalid313, %cusan_isInvalidLeft315, !dbg !51
  %cusan_isInvalidFinal317 = or i1 %cusan_isInvalid316, %cusan_isInvalidPtr291, !dbg !51
  %cusan_isInvalidOrEpoch318 = or i1 %cusan_isInvalidFinal317, %cusan_isEpochInvalidOrPtr302, !dbg !51
  br i1 %cusan_isInvalidOrEpoch318, label %cusan_warn319, label %mem.cont320, !dbg !51, !prof !19

mem.cont320:                                      ; preds = %cusan_warn319, %49
  %53 = load float, ptr %cusan_rawPtr293, align 4, !dbg !51, !tbaa !40, !cusan_instrumented !14
  %cusan_lowerV321 = ptrtoint ptr %41 to i64, !dbg !52
  %54 = add i64 %cusan_lowerV321, 4, !dbg !52
  %cusan_isInvalidRight322 = icmp ugt i64 %54, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5north to ptr) to i64), i64 1024), !dbg !52
  %cusan_accessOff323 = sub i64 %cusan_lowerV321, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5north to ptr) to i64), !dbg !52
  %cusan_isInvalidLeft324 = icmp slt i64 %cusan_accessOff323, 0, !dbg !52
  %cusan_isInvalid325 = or i1 %cusan_isInvalidRight322, %cusan_isInvalidLeft324, !dbg !52
  br i1 %cusan_isInvalid325, label %cusan_warn326, label %mem.cont327, !dbg !52, !prof !19

mem.cont327:                                      ; preds = %cusan_warn326, %mem.cont320
  store float %53, ptr %41, align 4, !dbg !52, !tbaa !40
  br label %68, !dbg !53

55:                                               ; preds = %mem.cont289
  %56 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !54
  %57 = add nsw i32 %56, -1, !dbg !57
  %58 = icmp eq i32 %23, %57, !dbg !58
  br i1 %58, label %59, label %68, !dbg !58

59:                                               ; preds = %55
  %60 = mul nsw i32 %6, 15
  %61 = add nuw i32 %28, %24
  %62 = add i32 %61, %60
  %63 = add i32 %62, %27
  %64 = zext i32 %63 to i64
  %65 = getelementptr inbounds nuw float, ptr %4, i64 %64
  %cusan_origPtrInt38 = ptrtoint ptr %4 to i64, !dbg !59
  %cusan_gepPtrInt39 = ptrtoint ptr %65 to i64, !dbg !59
  %cusan_isLocalShifted40 = lshr i64 %cusan_origPtrInt38, 48, !dbg !59
  %cusan_isLocal41 = and i64 %cusan_isLocalShifted40, 1, !dbg !59
  %cusan_dynOff42 = mul i64 %cusan_isLocal41, 8, !dbg !59
  %cusan_dynOff43 = add i64 %cusan_dynOff42, 41, !dbg !59
  %cusan_tagPart44 = lshr i64 %cusan_origPtrInt38, %cusan_dynOff43, !dbg !59
  %cusan_tag45 = and i64 %cusan_tagPart44, 63, !dbg !59
  %cusan_shiftBaseSize46 = add i64 %cusan_tag45, 3, !dbg !59
  %cusan_leastBits47 = xor i64 %cusan_origPtrInt38, %cusan_gepPtrInt39, !dbg !59
  %cusan_isInvalid48 = lshr i64 %cusan_leastBits47, %cusan_shiftBaseSize46, !dbg !59
  %cusan_isInvalidCmp49 = icmp ugt i64 %cusan_isInvalid48, 0, !dbg !59
  %cusan_isInvalidZExt50 = zext i1 %cusan_isInvalidCmp49 to i64, !dbg !59
  %cusan_isInvalidShifted51 = shl i64 %cusan_isInvalidZExt50, 63, !dbg !59
  %cusan_newGEPInt52 = or i64 %cusan_gepPtrInt39, %cusan_isInvalidShifted51, !dbg !59
  %cusan_newGEP53 = inttoptr i64 %cusan_newGEPInt52 to ptr, !dbg !59
  %cusan_ptrInt328 = ptrtoint ptr %cusan_newGEP53 to i64, !dbg !59
  %cusan_isInvalidPtr329 = icmp uge i64 %cusan_ptrInt328, -9223372036854775808, !dbg !59
  %cusan_rawPtrInt330 = and i64 %cusan_ptrInt328, -1152640029630136321, !dbg !59
  %cusan_rawPtr331 = inttoptr i64 %cusan_rawPtrInt330 to ptr, !dbg !59
  %cusan_isLocalShifted332 = lshr i64 %cusan_ptrInt328, 48, !dbg !59
  %cusan_isLocal333 = and i64 %cusan_isLocalShifted332, 1, !dbg !59
  %cusan_dynOff334 = mul i64 %cusan_isLocal333, 8, !dbg !59
  %cusan_dynOff335 = add i64 %cusan_dynOff334, 41, !dbg !59
  %cusan_ptrEpoch336 = lshr i64 %cusan_ptrInt328, 54, !dbg !59
  %cusan_ptrEpochCast337 = trunc i64 %cusan_ptrEpoch336 to i8, !dbg !59
  %cusan_isEpochInvalid338 = icmp ugt i8 %cusan_ptrEpochCast337, %cusan_epochRem, !dbg !59
  %cusan_isLocali1339 = trunc i64 %cusan_isLocal333 to i1, !dbg !59
  %cusan_isEpochInvalidOrPtr340 = and i1 %cusan_isEpochInvalid338, %cusan_isLocali1339, !dbg !59
  %cusan_tagPart341 = lshr i64 %cusan_ptrInt328, %cusan_dynOff335, !dbg !59
  %cusan_tag342 = and i64 %cusan_tagPart341, 63, !dbg !59
  %cusan_alignMask343 = shl i64 8, %cusan_tag342, !dbg !59
  %cusan_alignMask344 = sub i64 %cusan_alignMask343, 1, !dbg !59
  %cusan_alignMask345 = xor i64 %cusan_alignMask344, -1, !dbg !59
  %cusan_alignedPtrInt346 = and i64 %cusan_rawPtrInt330, %cusan_alignMask345, !dbg !59
  %cusan_alignedPtr347 = inttoptr i64 %cusan_alignedPtrInt346 to ptr, !dbg !59
  %cusan_exactSize348 = load i64, ptr %cusan_alignedPtr347, align 8, !dbg !59
  %cusan_bound349 = add i64 %cusan_rawPtrInt330, 4, !dbg !59
  %cusan_sizeBound350 = add i64 %cusan_alignedPtrInt346, %cusan_exactSize348, !dbg !59
  %cusan_isInvalid351 = icmp ugt i64 %cusan_bound349, %cusan_sizeBound350, !dbg !59
  %cusan_accessOff352 = sub i64 %cusan_rawPtrInt330, %cusan_alignedPtrInt346, !dbg !59
  %cusan_isInvalidLeft353 = icmp slt i64 %cusan_accessOff352, 8, !dbg !59
  %cusan_isInvalid354 = or i1 %cusan_isInvalid351, %cusan_isInvalidLeft353, !dbg !59
  %cusan_isInvalidFinal355 = or i1 %cusan_isInvalid354, %cusan_isInvalidPtr329, !dbg !59
  %cusan_isInvalidOrEpoch356 = or i1 %cusan_isInvalidFinal355, %cusan_isEpochInvalidOrPtr340, !dbg !59
  br i1 %cusan_isInvalidOrEpoch356, label %cusan_warn357, label %mem.cont358, !dbg !59, !prof !19

mem.cont358:                                      ; preds = %cusan_warn357, %59
  %66 = load float, ptr %cusan_rawPtr331, align 4, !dbg !59, !tbaa !40, !cusan_instrumented !14
  %cusan_lowerV359 = ptrtoint ptr %46 to i64, !dbg !60
  %67 = add i64 %cusan_lowerV359, 4, !dbg !60
  %cusan_isInvalidRight360 = icmp ugt i64 %67, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5south to ptr) to i64), i64 1024), !dbg !60
  %cusan_accessOff361 = sub i64 %cusan_lowerV359, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5south to ptr) to i64), !dbg !60
  %cusan_isInvalidLeft362 = icmp slt i64 %cusan_accessOff361, 0, !dbg !60
  %cusan_isInvalid363 = or i1 %cusan_isInvalidRight360, %cusan_isInvalidLeft362, !dbg !60
  br i1 %cusan_isInvalid363, label %cusan_warn364, label %mem.cont365, !dbg !60, !prof !19

mem.cont365:                                      ; preds = %cusan_warn364, %mem.cont358
  store float %66, ptr %46, align 4, !dbg !60, !tbaa !40
  br label %68, !dbg !61

68:                                               ; preds = %mem.cont365, %55, %mem.cont327
  tail call void @llvm.nvvm.barrier0(), !dbg !62
  %69 = sext i32 %31 to i64, !dbg !63
  %70 = getelementptr float, ptr %4, i64 %69, !dbg !63
  %cusan_origPtrInt54 = ptrtoint ptr %4 to i64, !dbg !63
  %cusan_gepPtrInt55 = ptrtoint ptr %70 to i64, !dbg !63
  %cusan_isLocalShifted56 = lshr i64 %cusan_origPtrInt54, 48, !dbg !63
  %cusan_isLocal57 = and i64 %cusan_isLocalShifted56, 1, !dbg !63
  %cusan_dynOff58 = mul i64 %cusan_isLocal57, 8, !dbg !63
  %cusan_dynOff59 = add i64 %cusan_dynOff58, 41, !dbg !63
  %cusan_tagPart60 = lshr i64 %cusan_origPtrInt54, %cusan_dynOff59, !dbg !63
  %cusan_tag61 = and i64 %cusan_tagPart60, 63, !dbg !63
  %cusan_shiftBaseSize62 = add i64 %cusan_tag61, 3, !dbg !63
  %cusan_leastBits63 = xor i64 %cusan_origPtrInt54, %cusan_gepPtrInt55, !dbg !63
  %cusan_isInvalid64 = lshr i64 %cusan_leastBits63, %cusan_shiftBaseSize62, !dbg !63
  %cusan_isInvalidCmp65 = icmp ugt i64 %cusan_isInvalid64, 0, !dbg !63
  %cusan_isInvalidZExt66 = zext i1 %cusan_isInvalidCmp65 to i64, !dbg !63
  %cusan_isInvalidShifted67 = shl i64 %cusan_isInvalidZExt66, 63, !dbg !63
  %cusan_newGEPInt68 = or i64 %cusan_gepPtrInt55, %cusan_isInvalidShifted67, !dbg !63
  %cusan_newGEP69 = inttoptr i64 %cusan_newGEPInt68 to ptr, !dbg !63
  %71 = getelementptr i8, ptr %70, i64 -4, !dbg !63
  %cusan_origPtrInt70 = ptrtoint ptr %70 to i64, !dbg !63
  %cusan_gepPtrInt71 = ptrtoint ptr %71 to i64, !dbg !63
  %cusan_isLocalShifted72 = lshr i64 %cusan_origPtrInt70, 48, !dbg !63
  %cusan_isLocal73 = and i64 %cusan_isLocalShifted72, 1, !dbg !63
  %cusan_dynOff74 = mul i64 %cusan_isLocal73, 8, !dbg !63
  %cusan_dynOff75 = add i64 %cusan_dynOff74, 41, !dbg !63
  %cusan_tagPart76 = lshr i64 %cusan_origPtrInt70, %cusan_dynOff75, !dbg !63
  %cusan_tag77 = and i64 %cusan_tagPart76, 63, !dbg !63
  %cusan_shiftBaseSize78 = add i64 %cusan_tag77, 3, !dbg !63
  %cusan_leastBits79 = xor i64 %cusan_origPtrInt70, %cusan_gepPtrInt71, !dbg !63
  %cusan_isInvalid80 = lshr i64 %cusan_leastBits79, %cusan_shiftBaseSize78, !dbg !63
  %cusan_isInvalidCmp81 = icmp ugt i64 %cusan_isInvalid80, 0, !dbg !63
  %cusan_isInvalidZExt82 = zext i1 %cusan_isInvalidCmp81 to i64, !dbg !63
  %cusan_isInvalidShifted83 = shl i64 %cusan_isInvalidZExt82, 63, !dbg !63
  %cusan_newGEPInt84 = or i64 %cusan_gepPtrInt71, %cusan_isInvalidShifted83, !dbg !63
  %cusan_newGEP85 = inttoptr i64 %cusan_newGEPInt84 to ptr, !dbg !63
  %cusan_ptrInt366 = ptrtoint ptr %cusan_newGEP85 to i64, !dbg !63
  %cusan_isInvalidPtr367 = icmp uge i64 %cusan_ptrInt366, -9223372036854775808, !dbg !63
  %cusan_rawPtrInt368 = and i64 %cusan_ptrInt366, -1152640029630136321, !dbg !63
  %cusan_rawPtr369 = inttoptr i64 %cusan_rawPtrInt368 to ptr, !dbg !63
  %cusan_isLocalShifted370 = lshr i64 %cusan_ptrInt366, 48, !dbg !63
  %cusan_isLocal371 = and i64 %cusan_isLocalShifted370, 1, !dbg !63
  %cusan_dynOff372 = mul i64 %cusan_isLocal371, 8, !dbg !63
  %cusan_dynOff373 = add i64 %cusan_dynOff372, 41, !dbg !63
  %cusan_ptrEpoch374 = lshr i64 %cusan_ptrInt366, 54, !dbg !63
  %cusan_ptrEpochCast375 = trunc i64 %cusan_ptrEpoch374 to i8, !dbg !63
  %cusan_isEpochInvalid376 = icmp ugt i8 %cusan_ptrEpochCast375, %cusan_epochRem, !dbg !63
  %cusan_isLocali1377 = trunc i64 %cusan_isLocal371 to i1, !dbg !63
  %cusan_isEpochInvalidOrPtr378 = and i1 %cusan_isEpochInvalid376, %cusan_isLocali1377, !dbg !63
  %cusan_tagPart379 = lshr i64 %cusan_ptrInt366, %cusan_dynOff373, !dbg !63
  %cusan_tag380 = and i64 %cusan_tagPart379, 63, !dbg !63
  %cusan_alignMask381 = shl i64 8, %cusan_tag380, !dbg !63
  %cusan_alignMask382 = sub i64 %cusan_alignMask381, 1, !dbg !63
  %cusan_alignMask383 = xor i64 %cusan_alignMask382, -1, !dbg !63
  %cusan_alignedPtrInt384 = and i64 %cusan_rawPtrInt368, %cusan_alignMask383, !dbg !63
  %cusan_alignedPtr385 = inttoptr i64 %cusan_alignedPtrInt384 to ptr, !dbg !63
  %cusan_exactSize386 = load i64, ptr %cusan_alignedPtr385, align 8, !dbg !63
  %cusan_bound387 = add i64 %cusan_rawPtrInt368, 4, !dbg !63
  %cusan_sizeBound388 = add i64 %cusan_alignedPtrInt384, %cusan_exactSize386, !dbg !63
  %cusan_isInvalid389 = icmp ugt i64 %cusan_bound387, %cusan_sizeBound388, !dbg !63
  %cusan_accessOff390 = sub i64 %cusan_rawPtrInt368, %cusan_alignedPtrInt384, !dbg !63
  %cusan_isInvalidLeft391 = icmp slt i64 %cusan_accessOff390, 8, !dbg !63
  %cusan_isInvalid392 = or i1 %cusan_isInvalid389, %cusan_isInvalidLeft391, !dbg !63
  %cusan_isInvalidFinal393 = or i1 %cusan_isInvalid392, %cusan_isInvalidPtr367, !dbg !63
  %cusan_isInvalidOrEpoch394 = or i1 %cusan_isInvalidFinal393, %cusan_isEpochInvalidOrPtr378, !dbg !63
  br i1 %cusan_isInvalidOrEpoch394, label %cusan_warn395, label %mem.cont396, !dbg !63, !prof !19

mem.cont396:                                      ; preds = %cusan_warn395, %68
  %72 = load float, ptr %cusan_rawPtr369, align 4, !dbg !63, !tbaa !40, !cusan_instrumented !14
  %73 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4west to ptr), i64 0, i64 %39, i64 %40, !dbg !64
  %cusan_lowerV397 = ptrtoint ptr %73 to i64, !dbg !65
  %74 = add i64 %cusan_lowerV397, 4, !dbg !65
  %cusan_isInvalidRight398 = icmp ugt i64 %74, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4west to ptr) to i64), i64 1024), !dbg !65
  %cusan_accessOff399 = sub i64 %cusan_lowerV397, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4west to ptr) to i64), !dbg !65
  %cusan_isInvalidLeft400 = icmp slt i64 %cusan_accessOff399, 0, !dbg !65
  %cusan_isInvalid401 = or i1 %cusan_isInvalidRight398, %cusan_isInvalidLeft400, !dbg !65
  br i1 %cusan_isInvalid401, label %cusan_warn402, label %mem.cont403, !dbg !65, !prof !19

mem.cont403:                                      ; preds = %cusan_warn402, %mem.cont396
  store float %72, ptr %73, align 4, !dbg !65, !tbaa !40
  %75 = getelementptr i8, ptr %cusan_newGEP69, i64 64, !dbg !66
  %cusan_origPtrInt86 = ptrtoint ptr %cusan_newGEP69 to i64, !dbg !66
  %cusan_gepPtrInt87 = ptrtoint ptr %75 to i64, !dbg !66
  %cusan_isLocalShifted88 = lshr i64 %cusan_origPtrInt86, 48, !dbg !66
  %cusan_isLocal89 = and i64 %cusan_isLocalShifted88, 1, !dbg !66
  %cusan_dynOff90 = mul i64 %cusan_isLocal89, 8, !dbg !66
  %cusan_dynOff91 = add i64 %cusan_dynOff90, 41, !dbg !66
  %cusan_tagPart92 = lshr i64 %cusan_origPtrInt86, %cusan_dynOff91, !dbg !66
  %cusan_tag93 = and i64 %cusan_tagPart92, 63, !dbg !66
  %cusan_shiftBaseSize94 = add i64 %cusan_tag93, 3, !dbg !66
  %cusan_leastBits95 = xor i64 %cusan_origPtrInt86, %cusan_gepPtrInt87, !dbg !66
  %cusan_isInvalid96 = lshr i64 %cusan_leastBits95, %cusan_shiftBaseSize94, !dbg !66
  %cusan_isInvalidCmp97 = icmp ugt i64 %cusan_isInvalid96, 0, !dbg !66
  %cusan_isInvalidZExt98 = zext i1 %cusan_isInvalidCmp97 to i64, !dbg !66
  %cusan_isInvalidShifted99 = shl i64 %cusan_isInvalidZExt98, 63, !dbg !66
  %cusan_newGEPInt100 = or i64 %cusan_gepPtrInt87, %cusan_isInvalidShifted99, !dbg !66
  %cusan_newGEP101 = inttoptr i64 %cusan_newGEPInt100 to ptr, !dbg !66
  %cusan_ptrInt404 = ptrtoint ptr %cusan_newGEP101 to i64, !dbg !66
  %cusan_isInvalidPtr405 = icmp uge i64 %cusan_ptrInt404, -9223372036854775808, !dbg !66
  %cusan_rawPtrInt406 = and i64 %cusan_ptrInt404, -1152640029630136321, !dbg !66
  %cusan_rawPtr407 = inttoptr i64 %cusan_rawPtrInt406 to ptr, !dbg !66
  %cusan_isLocalShifted408 = lshr i64 %cusan_ptrInt404, 48, !dbg !66
  %cusan_isLocal409 = and i64 %cusan_isLocalShifted408, 1, !dbg !66
  %cusan_dynOff410 = mul i64 %cusan_isLocal409, 8, !dbg !66
  %cusan_dynOff411 = add i64 %cusan_dynOff410, 41, !dbg !66
  %cusan_ptrEpoch412 = lshr i64 %cusan_ptrInt404, 54, !dbg !66
  %cusan_ptrEpochCast413 = trunc i64 %cusan_ptrEpoch412 to i8, !dbg !66
  %cusan_isEpochInvalid414 = icmp ugt i8 %cusan_ptrEpochCast413, %cusan_epochRem, !dbg !66
  %cusan_isLocali1415 = trunc i64 %cusan_isLocal409 to i1, !dbg !66
  %cusan_isEpochInvalidOrPtr416 = and i1 %cusan_isEpochInvalid414, %cusan_isLocali1415, !dbg !66
  %cusan_tagPart417 = lshr i64 %cusan_ptrInt404, %cusan_dynOff411, !dbg !66
  %cusan_tag418 = and i64 %cusan_tagPart417, 63, !dbg !66
  %cusan_alignMask419 = shl i64 8, %cusan_tag418, !dbg !66
  %cusan_alignMask420 = sub i64 %cusan_alignMask419, 1, !dbg !66
  %cusan_alignMask421 = xor i64 %cusan_alignMask420, -1, !dbg !66
  %cusan_alignedPtrInt422 = and i64 %cusan_rawPtrInt406, %cusan_alignMask421, !dbg !66
  %cusan_alignedPtr423 = inttoptr i64 %cusan_alignedPtrInt422 to ptr, !dbg !66
  %cusan_exactSize424 = load i64, ptr %cusan_alignedPtr423, align 8, !dbg !66
  %cusan_bound425 = add i64 %cusan_rawPtrInt406, 4, !dbg !66
  %cusan_sizeBound426 = add i64 %cusan_alignedPtrInt422, %cusan_exactSize424, !dbg !66
  %cusan_isInvalid427 = icmp ugt i64 %cusan_bound425, %cusan_sizeBound426, !dbg !66
  %cusan_accessOff428 = sub i64 %cusan_rawPtrInt406, %cusan_alignedPtrInt422, !dbg !66
  %cusan_isInvalidLeft429 = icmp slt i64 %cusan_accessOff428, 8, !dbg !66
  %cusan_isInvalid430 = or i1 %cusan_isInvalid427, %cusan_isInvalidLeft429, !dbg !66
  %cusan_isInvalidFinal431 = or i1 %cusan_isInvalid430, %cusan_isInvalidPtr405, !dbg !66
  %cusan_isInvalidOrEpoch432 = or i1 %cusan_isInvalidFinal431, %cusan_isEpochInvalidOrPtr416, !dbg !66
  br i1 %cusan_isInvalidOrEpoch432, label %cusan_warn433, label %mem.cont434, !dbg !66, !prof !19

mem.cont434:                                      ; preds = %cusan_warn433, %mem.cont403
  %76 = load float, ptr %cusan_rawPtr407, align 4, !dbg !66, !tbaa !40, !cusan_instrumented !14
  %77 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4east to ptr), i64 0, i64 %39, i64 %40, !dbg !67
  %cusan_lowerV435 = ptrtoint ptr %77 to i64, !dbg !68
  %78 = add i64 %cusan_lowerV435, 4, !dbg !68
  %cusan_isInvalidRight436 = icmp ugt i64 %78, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4east to ptr) to i64), i64 1024), !dbg !68
  %cusan_accessOff437 = sub i64 %cusan_lowerV435, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4east to ptr) to i64), !dbg !68
  %cusan_isInvalidLeft438 = icmp slt i64 %cusan_accessOff437, 0, !dbg !68
  %cusan_isInvalid439 = or i1 %cusan_isInvalidRight436, %cusan_isInvalidLeft438, !dbg !68
  br i1 %cusan_isInvalid439, label %cusan_warn440, label %mem.cont441, !dbg !68, !prof !19

mem.cont441:                                      ; preds = %cusan_warn440, %mem.cont434
  store float %76, ptr %77, align 4, !dbg !68, !tbaa !40
  %79 = icmp eq i32 %22, 0, !dbg !69
  br i1 %79, label %80, label %86, !dbg !69

80:                                               ; preds = %mem.cont441
  %81 = add nsw i32 %27, %30, !dbg !70
  %82 = sext i32 %81 to i64, !dbg !71
  %83 = getelementptr inbounds float, ptr %4, i64 %82, !dbg !71
  %cusan_origPtrInt102 = ptrtoint ptr %4 to i64, !dbg !71
  %cusan_gepPtrInt103 = ptrtoint ptr %83 to i64, !dbg !71
  %cusan_isLocalShifted104 = lshr i64 %cusan_origPtrInt102, 48, !dbg !71
  %cusan_isLocal105 = and i64 %cusan_isLocalShifted104, 1, !dbg !71
  %cusan_dynOff106 = mul i64 %cusan_isLocal105, 8, !dbg !71
  %cusan_dynOff107 = add i64 %cusan_dynOff106, 41, !dbg !71
  %cusan_tagPart108 = lshr i64 %cusan_origPtrInt102, %cusan_dynOff107, !dbg !71
  %cusan_tag109 = and i64 %cusan_tagPart108, 63, !dbg !71
  %cusan_shiftBaseSize110 = add i64 %cusan_tag109, 3, !dbg !71
  %cusan_leastBits111 = xor i64 %cusan_origPtrInt102, %cusan_gepPtrInt103, !dbg !71
  %cusan_isInvalid112 = lshr i64 %cusan_leastBits111, %cusan_shiftBaseSize110, !dbg !71
  %cusan_isInvalidCmp113 = icmp ugt i64 %cusan_isInvalid112, 0, !dbg !71
  %cusan_isInvalidZExt114 = zext i1 %cusan_isInvalidCmp113 to i64, !dbg !71
  %cusan_isInvalidShifted115 = shl i64 %cusan_isInvalidZExt114, 63, !dbg !71
  %cusan_newGEPInt116 = or i64 %cusan_gepPtrInt103, %cusan_isInvalidShifted115, !dbg !71
  %cusan_newGEP117 = inttoptr i64 %cusan_newGEPInt116 to ptr, !dbg !71
  %cusan_ptrInt442 = ptrtoint ptr %cusan_newGEP117 to i64, !dbg !71
  %cusan_isInvalidPtr443 = icmp uge i64 %cusan_ptrInt442, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt444 = and i64 %cusan_ptrInt442, -1152640029630136321, !dbg !71
  %cusan_rawPtr445 = inttoptr i64 %cusan_rawPtrInt444 to ptr, !dbg !71
  %cusan_isLocalShifted446 = lshr i64 %cusan_ptrInt442, 48, !dbg !71
  %cusan_isLocal447 = and i64 %cusan_isLocalShifted446, 1, !dbg !71
  %cusan_dynOff448 = mul i64 %cusan_isLocal447, 8, !dbg !71
  %cusan_dynOff449 = add i64 %cusan_dynOff448, 41, !dbg !71
  %cusan_ptrEpoch450 = lshr i64 %cusan_ptrInt442, 54, !dbg !71
  %cusan_ptrEpochCast451 = trunc i64 %cusan_ptrEpoch450 to i8, !dbg !71
  %cusan_isEpochInvalid452 = icmp ugt i8 %cusan_ptrEpochCast451, %cusan_epochRem, !dbg !71
  %cusan_isLocali1453 = trunc i64 %cusan_isLocal447 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr454 = and i1 %cusan_isEpochInvalid452, %cusan_isLocali1453, !dbg !71
  %cusan_tagPart455 = lshr i64 %cusan_ptrInt442, %cusan_dynOff449, !dbg !71
  %cusan_tag456 = and i64 %cusan_tagPart455, 63, !dbg !71
  %cusan_alignMask457 = shl i64 8, %cusan_tag456, !dbg !71
  %cusan_alignMask458 = sub i64 %cusan_alignMask457, 1, !dbg !71
  %cusan_alignMask459 = xor i64 %cusan_alignMask458, -1, !dbg !71
  %cusan_alignedPtrInt460 = and i64 %cusan_rawPtrInt444, %cusan_alignMask459, !dbg !71
  %cusan_alignedPtr461 = inttoptr i64 %cusan_alignedPtrInt460 to ptr, !dbg !71
  %cusan_exactSize462 = load i64, ptr %cusan_alignedPtr461, align 8, !dbg !71
  %cusan_bound463 = add i64 %cusan_rawPtrInt444, 4, !dbg !71
  %cusan_sizeBound464 = add i64 %cusan_alignedPtrInt460, %cusan_exactSize462, !dbg !71
  %cusan_isInvalid465 = icmp ugt i64 %cusan_bound463, %cusan_sizeBound464, !dbg !71
  %cusan_accessOff466 = sub i64 %cusan_rawPtrInt444, %cusan_alignedPtrInt460, !dbg !71
  %cusan_isInvalidLeft467 = icmp slt i64 %cusan_accessOff466, 8, !dbg !71
  %cusan_isInvalid468 = or i1 %cusan_isInvalid465, %cusan_isInvalidLeft467, !dbg !71
  %cusan_isInvalidFinal469 = or i1 %cusan_isInvalid468, %cusan_isInvalidPtr443, !dbg !71
  %cusan_isInvalidOrEpoch470 = or i1 %cusan_isInvalidFinal469, %cusan_isEpochInvalidOrPtr454, !dbg !71
  br i1 %cusan_isInvalidOrEpoch470, label %cusan_warn471, label %mem.cont472, !dbg !71, !prof !19

mem.cont472:                                      ; preds = %cusan_warn471, %80
  %84 = load float, ptr %cusan_rawPtr445, align 4, !dbg !71, !tbaa !40, !cusan_instrumented !14
  %cusan_lowerV473 = ptrtoint ptr %73 to i64, !dbg !72
  %85 = add i64 %cusan_lowerV473, 4, !dbg !72
  %cusan_isInvalidRight474 = icmp ugt i64 %85, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4west to ptr) to i64), i64 1024), !dbg !72
  %cusan_accessOff475 = sub i64 %cusan_lowerV473, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4west to ptr) to i64), !dbg !72
  %cusan_isInvalidLeft476 = icmp slt i64 %cusan_accessOff475, 0, !dbg !72
  %cusan_isInvalid477 = or i1 %cusan_isInvalidRight474, %cusan_isInvalidLeft476, !dbg !72
  br i1 %cusan_isInvalid477, label %cusan_warn478, label %mem.cont479, !dbg !72, !prof !19

mem.cont479:                                      ; preds = %cusan_warn478, %mem.cont472
  store float %84, ptr %73, align 4, !dbg !72, !tbaa !40
  br label %99, !dbg !73

86:                                               ; preds = %mem.cont441
  %87 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !74
  %88 = add nsw i32 %87, -1, !dbg !77
  %89 = icmp eq i32 %22, %88, !dbg !78
  br i1 %89, label %90, label %99, !dbg !78

90:                                               ; preds = %86
  %91 = shl i32 %87, 4
  %92 = add i32 %91, -1
  %93 = add i32 %92, %30
  %94 = add i32 %93, %27
  %95 = zext i32 %94 to i64
  %96 = getelementptr inbounds nuw float, ptr %4, i64 %95
  %cusan_origPtrInt118 = ptrtoint ptr %4 to i64, !dbg !79
  %cusan_gepPtrInt119 = ptrtoint ptr %96 to i64, !dbg !79
  %cusan_isLocalShifted120 = lshr i64 %cusan_origPtrInt118, 48, !dbg !79
  %cusan_isLocal121 = and i64 %cusan_isLocalShifted120, 1, !dbg !79
  %cusan_dynOff122 = mul i64 %cusan_isLocal121, 8, !dbg !79
  %cusan_dynOff123 = add i64 %cusan_dynOff122, 41, !dbg !79
  %cusan_tagPart124 = lshr i64 %cusan_origPtrInt118, %cusan_dynOff123, !dbg !79
  %cusan_tag125 = and i64 %cusan_tagPart124, 63, !dbg !79
  %cusan_shiftBaseSize126 = add i64 %cusan_tag125, 3, !dbg !79
  %cusan_leastBits127 = xor i64 %cusan_origPtrInt118, %cusan_gepPtrInt119, !dbg !79
  %cusan_isInvalid128 = lshr i64 %cusan_leastBits127, %cusan_shiftBaseSize126, !dbg !79
  %cusan_isInvalidCmp129 = icmp ugt i64 %cusan_isInvalid128, 0, !dbg !79
  %cusan_isInvalidZExt130 = zext i1 %cusan_isInvalidCmp129 to i64, !dbg !79
  %cusan_isInvalidShifted131 = shl i64 %cusan_isInvalidZExt130, 63, !dbg !79
  %cusan_newGEPInt132 = or i64 %cusan_gepPtrInt119, %cusan_isInvalidShifted131, !dbg !79
  %cusan_newGEP133 = inttoptr i64 %cusan_newGEPInt132 to ptr, !dbg !79
  %cusan_ptrInt480 = ptrtoint ptr %cusan_newGEP133 to i64, !dbg !79
  %cusan_isInvalidPtr481 = icmp uge i64 %cusan_ptrInt480, -9223372036854775808, !dbg !79
  %cusan_rawPtrInt482 = and i64 %cusan_ptrInt480, -1152640029630136321, !dbg !79
  %cusan_rawPtr483 = inttoptr i64 %cusan_rawPtrInt482 to ptr, !dbg !79
  %cusan_isLocalShifted484 = lshr i64 %cusan_ptrInt480, 48, !dbg !79
  %cusan_isLocal485 = and i64 %cusan_isLocalShifted484, 1, !dbg !79
  %cusan_dynOff486 = mul i64 %cusan_isLocal485, 8, !dbg !79
  %cusan_dynOff487 = add i64 %cusan_dynOff486, 41, !dbg !79
  %cusan_ptrEpoch488 = lshr i64 %cusan_ptrInt480, 54, !dbg !79
  %cusan_ptrEpochCast489 = trunc i64 %cusan_ptrEpoch488 to i8, !dbg !79
  %cusan_isEpochInvalid490 = icmp ugt i8 %cusan_ptrEpochCast489, %cusan_epochRem, !dbg !79
  %cusan_isLocali1491 = trunc i64 %cusan_isLocal485 to i1, !dbg !79
  %cusan_isEpochInvalidOrPtr492 = and i1 %cusan_isEpochInvalid490, %cusan_isLocali1491, !dbg !79
  %cusan_tagPart493 = lshr i64 %cusan_ptrInt480, %cusan_dynOff487, !dbg !79
  %cusan_tag494 = and i64 %cusan_tagPart493, 63, !dbg !79
  %cusan_alignMask495 = shl i64 8, %cusan_tag494, !dbg !79
  %cusan_alignMask496 = sub i64 %cusan_alignMask495, 1, !dbg !79
  %cusan_alignMask497 = xor i64 %cusan_alignMask496, -1, !dbg !79
  %cusan_alignedPtrInt498 = and i64 %cusan_rawPtrInt482, %cusan_alignMask497, !dbg !79
  %cusan_alignedPtr499 = inttoptr i64 %cusan_alignedPtrInt498 to ptr, !dbg !79
  %cusan_exactSize500 = load i64, ptr %cusan_alignedPtr499, align 8, !dbg !79
  %cusan_bound501 = add i64 %cusan_rawPtrInt482, 4, !dbg !79
  %cusan_sizeBound502 = add i64 %cusan_alignedPtrInt498, %cusan_exactSize500, !dbg !79
  %cusan_isInvalid503 = icmp ugt i64 %cusan_bound501, %cusan_sizeBound502, !dbg !79
  %cusan_accessOff504 = sub i64 %cusan_rawPtrInt482, %cusan_alignedPtrInt498, !dbg !79
  %cusan_isInvalidLeft505 = icmp slt i64 %cusan_accessOff504, 8, !dbg !79
  %cusan_isInvalid506 = or i1 %cusan_isInvalid503, %cusan_isInvalidLeft505, !dbg !79
  %cusan_isInvalidFinal507 = or i1 %cusan_isInvalid506, %cusan_isInvalidPtr481, !dbg !79
  %cusan_isInvalidOrEpoch508 = or i1 %cusan_isInvalidFinal507, %cusan_isEpochInvalidOrPtr492, !dbg !79
  br i1 %cusan_isInvalidOrEpoch508, label %cusan_warn509, label %mem.cont510, !dbg !79, !prof !19

mem.cont510:                                      ; preds = %cusan_warn509, %90
  %97 = load float, ptr %cusan_rawPtr483, align 4, !dbg !79, !tbaa !40, !cusan_instrumented !14
  %cusan_lowerV511 = ptrtoint ptr %77 to i64, !dbg !80
  %98 = add i64 %cusan_lowerV511, 4, !dbg !80
  %cusan_isInvalidRight512 = icmp ugt i64 %98, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4east to ptr) to i64), i64 1024), !dbg !80
  %cusan_accessOff513 = sub i64 %cusan_lowerV511, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4east to ptr) to i64), !dbg !80
  %cusan_isInvalidLeft514 = icmp slt i64 %cusan_accessOff513, 0, !dbg !80
  %cusan_isInvalid515 = or i1 %cusan_isInvalidRight512, %cusan_isInvalidLeft514, !dbg !80
  br i1 %cusan_isInvalid515, label %cusan_warn516, label %mem.cont517, !dbg !80, !prof !19

mem.cont517:                                      ; preds = %cusan_warn516, %mem.cont510
  store float %97, ptr %77, align 4, !dbg !80, !tbaa !40
  br label %99, !dbg !81

99:                                               ; preds = %mem.cont517, %86, %mem.cont479
  tail call void @llvm.nvvm.barrier0(), !dbg !82
  %100 = sext i32 %32 to i64, !dbg !83
  %101 = getelementptr inbounds float, ptr %4, i64 %100, !dbg !83
  %cusan_origPtrInt134 = ptrtoint ptr %4 to i64, !dbg !83
  %cusan_gepPtrInt135 = ptrtoint ptr %101 to i64, !dbg !83
  %cusan_isLocalShifted136 = lshr i64 %cusan_origPtrInt134, 48, !dbg !83
  %cusan_isLocal137 = and i64 %cusan_isLocalShifted136, 1, !dbg !83
  %cusan_dynOff138 = mul i64 %cusan_isLocal137, 8, !dbg !83
  %cusan_dynOff139 = add i64 %cusan_dynOff138, 41, !dbg !83
  %cusan_tagPart140 = lshr i64 %cusan_origPtrInt134, %cusan_dynOff139, !dbg !83
  %cusan_tag141 = and i64 %cusan_tagPart140, 63, !dbg !83
  %cusan_shiftBaseSize142 = add i64 %cusan_tag141, 3, !dbg !83
  %cusan_leastBits143 = xor i64 %cusan_origPtrInt134, %cusan_gepPtrInt135, !dbg !83
  %cusan_isInvalid144 = lshr i64 %cusan_leastBits143, %cusan_shiftBaseSize142, !dbg !83
  %cusan_isInvalidCmp145 = icmp ugt i64 %cusan_isInvalid144, 0, !dbg !83
  %cusan_isInvalidZExt146 = zext i1 %cusan_isInvalidCmp145 to i64, !dbg !83
  %cusan_isInvalidShifted147 = shl i64 %cusan_isInvalidZExt146, 63, !dbg !83
  %cusan_newGEPInt148 = or i64 %cusan_gepPtrInt135, %cusan_isInvalidShifted147, !dbg !83
  %cusan_newGEP149 = inttoptr i64 %cusan_newGEPInt148 to ptr, !dbg !83
  %cusan_ptrInt518 = ptrtoint ptr %cusan_newGEP149 to i64, !dbg !83
  %cusan_isInvalidPtr519 = icmp uge i64 %cusan_ptrInt518, -9223372036854775808, !dbg !83
  %cusan_rawPtrInt520 = and i64 %cusan_ptrInt518, -1152640029630136321, !dbg !83
  %cusan_rawPtr521 = inttoptr i64 %cusan_rawPtrInt520 to ptr, !dbg !83
  %cusan_isLocalShifted522 = lshr i64 %cusan_ptrInt518, 48, !dbg !83
  %cusan_isLocal523 = and i64 %cusan_isLocalShifted522, 1, !dbg !83
  %cusan_dynOff524 = mul i64 %cusan_isLocal523, 8, !dbg !83
  %cusan_dynOff525 = add i64 %cusan_dynOff524, 41, !dbg !83
  %cusan_ptrEpoch526 = lshr i64 %cusan_ptrInt518, 54, !dbg !83
  %cusan_ptrEpochCast527 = trunc i64 %cusan_ptrEpoch526 to i8, !dbg !83
  %cusan_isEpochInvalid528 = icmp ugt i8 %cusan_ptrEpochCast527, %cusan_epochRem, !dbg !83
  %cusan_isLocali1529 = trunc i64 %cusan_isLocal523 to i1, !dbg !83
  %cusan_isEpochInvalidOrPtr530 = and i1 %cusan_isEpochInvalid528, %cusan_isLocali1529, !dbg !83
  %cusan_tagPart531 = lshr i64 %cusan_ptrInt518, %cusan_dynOff525, !dbg !83
  %cusan_tag532 = and i64 %cusan_tagPart531, 63, !dbg !83
  %cusan_alignMask533 = shl i64 8, %cusan_tag532, !dbg !83
  %cusan_alignMask534 = sub i64 %cusan_alignMask533, 1, !dbg !83
  %cusan_alignMask535 = xor i64 %cusan_alignMask534, -1, !dbg !83
  %cusan_alignedPtrInt536 = and i64 %cusan_rawPtrInt520, %cusan_alignMask535, !dbg !83
  %cusan_alignedPtr537 = inttoptr i64 %cusan_alignedPtrInt536 to ptr, !dbg !83
  %cusan_exactSize538 = load i64, ptr %cusan_alignedPtr537, align 8, !dbg !83
  %cusan_bound539 = add i64 %cusan_rawPtrInt520, 4, !dbg !83
  %cusan_sizeBound540 = add i64 %cusan_alignedPtrInt536, %cusan_exactSize538, !dbg !83
  %cusan_isInvalid541 = icmp ugt i64 %cusan_bound539, %cusan_sizeBound540, !dbg !83
  %cusan_accessOff542 = sub i64 %cusan_rawPtrInt520, %cusan_alignedPtrInt536, !dbg !83
  %cusan_isInvalidLeft543 = icmp slt i64 %cusan_accessOff542, 8, !dbg !83
  %cusan_isInvalid544 = or i1 %cusan_isInvalid541, %cusan_isInvalidLeft543, !dbg !83
  %cusan_isInvalidFinal545 = or i1 %cusan_isInvalid544, %cusan_isInvalidPtr519, !dbg !83
  %cusan_isInvalidOrEpoch546 = or i1 %cusan_isInvalidFinal545, %cusan_isEpochInvalidOrPtr530, !dbg !83
  br i1 %cusan_isInvalidOrEpoch546, label %cusan_warn547, label %mem.cont548, !dbg !83, !prof !19

mem.cont548:                                      ; preds = %cusan_warn547, %99
  %102 = load float, ptr %cusan_rawPtr521, align 4, !dbg !83, !tbaa !40, !cusan_instrumented !14
  %103 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %39, !dbg !84
  %104 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %39, i64 %40, !dbg !84
  %cusan_lowerV549 = ptrtoint ptr %104 to i64, !dbg !85
  %105 = add i64 %cusan_lowerV549, 4, !dbg !85
  %cusan_isInvalidRight550 = icmp ugt i64 %105, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr) to i64), i64 1024), !dbg !85
  %cusan_accessOff551 = sub i64 %cusan_lowerV549, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft552 = icmp slt i64 %cusan_accessOff551, 0, !dbg !85
  %cusan_isInvalid553 = or i1 %cusan_isInvalidRight550, %cusan_isInvalidLeft552, !dbg !85
  br i1 %cusan_isInvalid553, label %cusan_warn554, label %mem.cont555, !dbg !85, !prof !19

mem.cont555:                                      ; preds = %cusan_warn554, %mem.cont548
  store float %102, ptr %104, align 4, !dbg !85, !tbaa !40
  tail call void @llvm.nvvm.barrier0(), !dbg !86
  %cusan_lowerV556 = ptrtoint ptr %104 to i64, !dbg !87
  %106 = add i64 %cusan_lowerV556, 4, !dbg !87
  %cusan_isInvalidRight557 = icmp ugt i64 %106, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr) to i64), i64 1024), !dbg !87
  %cusan_accessOff558 = sub i64 %cusan_lowerV556, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr) to i64), !dbg !87
  %cusan_isInvalidLeft559 = icmp slt i64 %cusan_accessOff558, 0, !dbg !87
  %cusan_isInvalid560 = or i1 %cusan_isInvalidRight557, %cusan_isInvalidLeft559, !dbg !87
  br i1 %cusan_isInvalid560, label %cusan_warn561, label %mem.cont562, !dbg !87, !prof !19

mem.cont562:                                      ; preds = %cusan_warn561, %mem.cont555
  %107 = load float, ptr %104, align 4, !dbg !87, !tbaa !40
  %108 = icmp eq i32 %25, 0, !dbg !88
  %109 = icmp eq i32 %24, 0
  %110 = or i32 %25, %24, !dbg !89
  %111 = icmp eq i32 %110, 0, !dbg !89
  br i1 %111, label %112, label %115, !dbg !89

112:                                              ; preds = %mem.cont562
  %113 = getelementptr inbounds nuw [16 x float], ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 64), i64 0, i64 %40, !dbg !90
  %114 = getelementptr inbounds nuw i8, ptr %103, i64 4, !dbg !91
  br label %175, !dbg !92

115:                                              ; preds = %mem.cont562
  %116 = icmp eq i32 %24, 15
  %117 = and i1 %108, %116, !dbg !93
  br i1 %117, label %118, label %121, !dbg !93

118:                                              ; preds = %115
  %119 = getelementptr inbounds nuw [16 x float], ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 64), i64 0, i64 %40, !dbg !94
  %120 = getelementptr inbounds nuw i8, ptr %103, i64 56, !dbg !95
  br label %175, !dbg !96

121:                                              ; preds = %115
  %122 = icmp eq i32 %25, 15, !dbg !97
  %123 = and i1 %122, %116, !dbg !98
  br i1 %123, label %124, label %127, !dbg !98

124:                                              ; preds = %121
  %125 = getelementptr inbounds nuw [16 x float], ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 896), i64 0, i64 %40, !dbg !99
  %126 = getelementptr inbounds nuw i8, ptr %103, i64 56, !dbg !100
  br label %175, !dbg !101

127:                                              ; preds = %121
  %128 = and i1 %122, %109, !dbg !102
  br i1 %128, label %129, label %132, !dbg !102

129:                                              ; preds = %127
  %130 = getelementptr inbounds nuw [16 x float], ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 896), i64 0, i64 %40, !dbg !103
  %131 = getelementptr inbounds nuw i8, ptr %103, i64 4, !dbg !104
  br label %175, !dbg !105

132:                                              ; preds = %127
  br i1 %108, label %133, label %141, !dbg !106

133:                                              ; preds = %132
  %134 = getelementptr inbounds nuw [16 x float], ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 64), i64 0, i64 %40, !dbg !107
  %135 = add nsw i32 %24, -1, !dbg !108
  %136 = sext i32 %135 to i64, !dbg !109
  %137 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %39, i64 %136, !dbg !109
  %138 = add nuw nsw i32 %24, 1, !dbg !110
  %139 = zext nneg i32 %138 to i64, !dbg !111
  %140 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %39, i64 %139, !dbg !111
  br label %175, !dbg !112

141:                                              ; preds = %132
  br i1 %116, label %142, label %150, !dbg !113

142:                                              ; preds = %141
  %143 = add nsw i32 %25, -1, !dbg !114
  %144 = zext nneg i32 %143 to i64, !dbg !115
  %145 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %144, i64 %40, !dbg !115
  %146 = add nuw nsw i32 %25, 1, !dbg !116
  %147 = zext nneg i32 %146 to i64, !dbg !117
  %148 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %147, i64 %40, !dbg !117
  %149 = getelementptr inbounds nuw i8, ptr %103, i64 56, !dbg !118
  br label %175, !dbg !119

150:                                              ; preds = %141
  br i1 %122, label %151, label %159, !dbg !120

151:                                              ; preds = %150
  %152 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 14, i64 %40, !dbg !121
  %153 = add nsw i32 %24, -1, !dbg !122
  %154 = sext i32 %153 to i64, !dbg !123
  %155 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %39, i64 %154, !dbg !123
  %156 = add nuw nsw i32 %24, 1, !dbg !124
  %157 = zext nneg i32 %156 to i64, !dbg !125
  %158 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %39, i64 %157, !dbg !125
  br label %175, !dbg !126

159:                                              ; preds = %150
  %160 = add nsw i32 %25, -1, !dbg !127
  %161 = zext nneg i32 %160 to i64, !dbg !127
  %162 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %161, i64 %40, !dbg !127
  %163 = add nuw nsw i32 %25, 1, !dbg !127
  %164 = zext nneg i32 %163 to i64, !dbg !127
  %165 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %164, i64 %40, !dbg !127
  br i1 %109, label %166, label %168, !dbg !128

166:                                              ; preds = %159
  %167 = getelementptr inbounds nuw i8, ptr %103, i64 4, !dbg !129
  br label %175, !dbg !130

168:                                              ; preds = %159
  %169 = add nsw i32 %24, -1, !dbg !131
  %170 = zext nneg i32 %169 to i64, !dbg !132
  %171 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %39, i64 %170, !dbg !132
  %172 = add nuw nsw i32 %24, 1, !dbg !133
  %173 = zext nneg i32 %172 to i64, !dbg !134
  %174 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %39, i64 %173, !dbg !134
  br label %175

175:                                              ; preds = %168, %166, %151, %142, %133, %129, %124, %118, %112
  %176 = phi ptr [ %113, %112 ], [ %119, %118 ], [ %46, %124 ], [ %46, %129 ], [ %134, %133 ], [ %148, %142 ], [ %46, %151 ], [ %165, %166 ], [ %165, %168 ]
  %177 = phi ptr [ %114, %112 ], [ %77, %118 ], [ %77, %124 ], [ %131, %129 ], [ %140, %133 ], [ %77, %142 ], [ %158, %151 ], [ %167, %166 ], [ %174, %168 ]
  %178 = phi ptr [ %73, %112 ], [ %120, %118 ], [ %126, %124 ], [ %73, %129 ], [ %137, %133 ], [ %149, %142 ], [ %155, %151 ], [ %73, %166 ], [ %171, %168 ]
  %179 = phi ptr [ %41, %112 ], [ %41, %118 ], [ %125, %124 ], [ %130, %129 ], [ %41, %133 ], [ %145, %142 ], [ %152, %151 ], [ %162, %166 ], [ %162, %168 ]
  %cusan_ptrInt563 = ptrtoint ptr %179 to i64, !dbg !127
  %cusan_isInvalidPtr564 = icmp uge i64 %cusan_ptrInt563, -9223372036854775808, !dbg !127
  %cusan_rawPtrInt565 = and i64 %cusan_ptrInt563, -1152640029630136321, !dbg !127
  %cusan_rawPtr566 = inttoptr i64 %cusan_rawPtrInt565 to ptr, !dbg !127
  %cusan_isLocalShifted567 = lshr i64 %cusan_ptrInt563, 48, !dbg !127
  %cusan_isLocal568 = and i64 %cusan_isLocalShifted567, 1, !dbg !127
  %cusan_dynOff569 = mul i64 %cusan_isLocal568, 8, !dbg !127
  %cusan_dynOff570 = add i64 %cusan_dynOff569, 41, !dbg !127
  %cusan_ptrEpoch571 = lshr i64 %cusan_ptrInt563, 54, !dbg !127
  %cusan_ptrEpochCast572 = trunc i64 %cusan_ptrEpoch571 to i8, !dbg !127
  %cusan_isEpochInvalid573 = icmp ugt i8 %cusan_ptrEpochCast572, %cusan_epochRem, !dbg !127
  %cusan_isLocali1574 = trunc i64 %cusan_isLocal568 to i1, !dbg !127
  %cusan_isEpochInvalidOrPtr575 = and i1 %cusan_isEpochInvalid573, %cusan_isLocali1574, !dbg !127
  %cusan_tagPart576 = lshr i64 %cusan_ptrInt563, %cusan_dynOff570, !dbg !127
  %cusan_tag577 = and i64 %cusan_tagPart576, 63, !dbg !127
  %cusan_alignMask578 = shl i64 8, %cusan_tag577, !dbg !127
  %cusan_alignMask579 = sub i64 %cusan_alignMask578, 1, !dbg !127
  %cusan_alignMask580 = xor i64 %cusan_alignMask579, -1, !dbg !127
  %cusan_alignedPtrInt581 = and i64 %cusan_rawPtrInt565, %cusan_alignMask580, !dbg !127
  %cusan_alignedPtr582 = inttoptr i64 %cusan_alignedPtrInt581 to ptr, !dbg !127
  %cusan_exactSize583 = load i64, ptr %cusan_alignedPtr582, align 8, !dbg !127
  %cusan_bound584 = add i64 %cusan_rawPtrInt565, 4, !dbg !127
  %cusan_sizeBound585 = add i64 %cusan_alignedPtrInt581, %cusan_exactSize583, !dbg !127
  %cusan_isInvalid586 = icmp ugt i64 %cusan_bound584, %cusan_sizeBound585, !dbg !127
  %cusan_accessOff587 = sub i64 %cusan_rawPtrInt565, %cusan_alignedPtrInt581, !dbg !127
  %cusan_isInvalidLeft588 = icmp slt i64 %cusan_accessOff587, 8, !dbg !127
  %cusan_isInvalid589 = or i1 %cusan_isInvalid586, %cusan_isInvalidLeft588, !dbg !127
  %cusan_isInvalidFinal590 = or i1 %cusan_isInvalid589, %cusan_isInvalidPtr564, !dbg !127
  %cusan_isInvalidOrEpoch591 = or i1 %cusan_isInvalidFinal590, %cusan_isEpochInvalidOrPtr575, !dbg !127
  br i1 %cusan_isInvalidOrEpoch591, label %cusan_warn592, label %mem.cont593, !dbg !127, !prof !19

mem.cont593:                                      ; preds = %cusan_warn592, %175
  %180 = load float, ptr %cusan_rawPtr566, align 4, !dbg !127, !tbaa !40, !cusan_instrumented !14
  %181 = fsub contract float %180, %107, !dbg !127
  %cusan_ptrInt594 = ptrtoint ptr %178 to i64, !dbg !127
  %cusan_isInvalidPtr595 = icmp uge i64 %cusan_ptrInt594, -9223372036854775808, !dbg !127
  %cusan_rawPtrInt596 = and i64 %cusan_ptrInt594, -1152640029630136321, !dbg !127
  %cusan_rawPtr597 = inttoptr i64 %cusan_rawPtrInt596 to ptr, !dbg !127
  %cusan_isLocalShifted598 = lshr i64 %cusan_ptrInt594, 48, !dbg !127
  %cusan_isLocal599 = and i64 %cusan_isLocalShifted598, 1, !dbg !127
  %cusan_dynOff600 = mul i64 %cusan_isLocal599, 8, !dbg !127
  %cusan_dynOff601 = add i64 %cusan_dynOff600, 41, !dbg !127
  %cusan_ptrEpoch602 = lshr i64 %cusan_ptrInt594, 54, !dbg !127
  %cusan_ptrEpochCast603 = trunc i64 %cusan_ptrEpoch602 to i8, !dbg !127
  %cusan_isEpochInvalid604 = icmp ugt i8 %cusan_ptrEpochCast603, %cusan_epochRem, !dbg !127
  %cusan_isLocali1605 = trunc i64 %cusan_isLocal599 to i1, !dbg !127
  %cusan_isEpochInvalidOrPtr606 = and i1 %cusan_isEpochInvalid604, %cusan_isLocali1605, !dbg !127
  %cusan_tagPart607 = lshr i64 %cusan_ptrInt594, %cusan_dynOff601, !dbg !127
  %cusan_tag608 = and i64 %cusan_tagPart607, 63, !dbg !127
  %cusan_alignMask609 = shl i64 8, %cusan_tag608, !dbg !127
  %cusan_alignMask610 = sub i64 %cusan_alignMask609, 1, !dbg !127
  %cusan_alignMask611 = xor i64 %cusan_alignMask610, -1, !dbg !127
  %cusan_alignedPtrInt612 = and i64 %cusan_rawPtrInt596, %cusan_alignMask611, !dbg !127
  %cusan_alignedPtr613 = inttoptr i64 %cusan_alignedPtrInt612 to ptr, !dbg !127
  %cusan_exactSize614 = load i64, ptr %cusan_alignedPtr613, align 8, !dbg !127
  %cusan_bound615 = add i64 %cusan_rawPtrInt596, 4, !dbg !127
  %cusan_sizeBound616 = add i64 %cusan_alignedPtrInt612, %cusan_exactSize614, !dbg !127
  %cusan_isInvalid617 = icmp ugt i64 %cusan_bound615, %cusan_sizeBound616, !dbg !127
  %cusan_accessOff618 = sub i64 %cusan_rawPtrInt596, %cusan_alignedPtrInt612, !dbg !127
  %cusan_isInvalidLeft619 = icmp slt i64 %cusan_accessOff618, 8, !dbg !127
  %cusan_isInvalid620 = or i1 %cusan_isInvalid617, %cusan_isInvalidLeft619, !dbg !127
  %cusan_isInvalidFinal621 = or i1 %cusan_isInvalid620, %cusan_isInvalidPtr595, !dbg !127
  %cusan_isInvalidOrEpoch622 = or i1 %cusan_isInvalidFinal621, %cusan_isEpochInvalidOrPtr606, !dbg !127
  br i1 %cusan_isInvalidOrEpoch622, label %cusan_warn623, label %mem.cont624, !dbg !127, !prof !19

mem.cont624:                                      ; preds = %cusan_warn623, %mem.cont593
  %182 = load float, ptr %cusan_rawPtr597, align 4, !dbg !127, !tbaa !40, !cusan_instrumented !14
  %183 = fsub contract float %182, %107, !dbg !127
  %cusan_ptrInt625 = ptrtoint ptr %177 to i64, !dbg !127
  %cusan_isInvalidPtr626 = icmp uge i64 %cusan_ptrInt625, -9223372036854775808, !dbg !127
  %cusan_rawPtrInt627 = and i64 %cusan_ptrInt625, -1152640029630136321, !dbg !127
  %cusan_rawPtr628 = inttoptr i64 %cusan_rawPtrInt627 to ptr, !dbg !127
  %cusan_isLocalShifted629 = lshr i64 %cusan_ptrInt625, 48, !dbg !127
  %cusan_isLocal630 = and i64 %cusan_isLocalShifted629, 1, !dbg !127
  %cusan_dynOff631 = mul i64 %cusan_isLocal630, 8, !dbg !127
  %cusan_dynOff632 = add i64 %cusan_dynOff631, 41, !dbg !127
  %cusan_ptrEpoch633 = lshr i64 %cusan_ptrInt625, 54, !dbg !127
  %cusan_ptrEpochCast634 = trunc i64 %cusan_ptrEpoch633 to i8, !dbg !127
  %cusan_isEpochInvalid635 = icmp ugt i8 %cusan_ptrEpochCast634, %cusan_epochRem, !dbg !127
  %cusan_isLocali1636 = trunc i64 %cusan_isLocal630 to i1, !dbg !127
  %cusan_isEpochInvalidOrPtr637 = and i1 %cusan_isEpochInvalid635, %cusan_isLocali1636, !dbg !127
  %cusan_tagPart638 = lshr i64 %cusan_ptrInt625, %cusan_dynOff632, !dbg !127
  %cusan_tag639 = and i64 %cusan_tagPart638, 63, !dbg !127
  %cusan_alignMask640 = shl i64 8, %cusan_tag639, !dbg !127
  %cusan_alignMask641 = sub i64 %cusan_alignMask640, 1, !dbg !127
  %cusan_alignMask642 = xor i64 %cusan_alignMask641, -1, !dbg !127
  %cusan_alignedPtrInt643 = and i64 %cusan_rawPtrInt627, %cusan_alignMask642, !dbg !127
  %cusan_alignedPtr644 = inttoptr i64 %cusan_alignedPtrInt643 to ptr, !dbg !127
  %cusan_exactSize645 = load i64, ptr %cusan_alignedPtr644, align 8, !dbg !127
  %cusan_bound646 = add i64 %cusan_rawPtrInt627, 4, !dbg !127
  %cusan_sizeBound647 = add i64 %cusan_alignedPtrInt643, %cusan_exactSize645, !dbg !127
  %cusan_isInvalid648 = icmp ugt i64 %cusan_bound646, %cusan_sizeBound647, !dbg !127
  %cusan_accessOff649 = sub i64 %cusan_rawPtrInt627, %cusan_alignedPtrInt643, !dbg !127
  %cusan_isInvalidLeft650 = icmp slt i64 %cusan_accessOff649, 8, !dbg !127
  %cusan_isInvalid651 = or i1 %cusan_isInvalid648, %cusan_isInvalidLeft650, !dbg !127
  %cusan_isInvalidFinal652 = or i1 %cusan_isInvalid651, %cusan_isInvalidPtr626, !dbg !127
  %cusan_isInvalidOrEpoch653 = or i1 %cusan_isInvalidFinal652, %cusan_isEpochInvalidOrPtr637, !dbg !127
  br i1 %cusan_isInvalidOrEpoch653, label %cusan_warn654, label %mem.cont655, !dbg !127, !prof !19

mem.cont655:                                      ; preds = %cusan_warn654, %mem.cont624
  %184 = load float, ptr %cusan_rawPtr628, align 4, !dbg !127, !tbaa !40, !cusan_instrumented !14
  %185 = fsub contract float %184, %107, !dbg !127
  %cusan_ptrInt656 = ptrtoint ptr %176 to i64, !dbg !127
  %cusan_isInvalidPtr657 = icmp uge i64 %cusan_ptrInt656, -9223372036854775808, !dbg !127
  %cusan_rawPtrInt658 = and i64 %cusan_ptrInt656, -1152640029630136321, !dbg !127
  %cusan_rawPtr659 = inttoptr i64 %cusan_rawPtrInt658 to ptr, !dbg !127
  %cusan_isLocalShifted660 = lshr i64 %cusan_ptrInt656, 48, !dbg !127
  %cusan_isLocal661 = and i64 %cusan_isLocalShifted660, 1, !dbg !127
  %cusan_dynOff662 = mul i64 %cusan_isLocal661, 8, !dbg !127
  %cusan_dynOff663 = add i64 %cusan_dynOff662, 41, !dbg !127
  %cusan_ptrEpoch664 = lshr i64 %cusan_ptrInt656, 54, !dbg !127
  %cusan_ptrEpochCast665 = trunc i64 %cusan_ptrEpoch664 to i8, !dbg !127
  %cusan_isEpochInvalid666 = icmp ugt i8 %cusan_ptrEpochCast665, %cusan_epochRem, !dbg !127
  %cusan_isLocali1667 = trunc i64 %cusan_isLocal661 to i1, !dbg !127
  %cusan_isEpochInvalidOrPtr668 = and i1 %cusan_isEpochInvalid666, %cusan_isLocali1667, !dbg !127
  %cusan_tagPart669 = lshr i64 %cusan_ptrInt656, %cusan_dynOff663, !dbg !127
  %cusan_tag670 = and i64 %cusan_tagPart669, 63, !dbg !127
  %cusan_alignMask671 = shl i64 8, %cusan_tag670, !dbg !127
  %cusan_alignMask672 = sub i64 %cusan_alignMask671, 1, !dbg !127
  %cusan_alignMask673 = xor i64 %cusan_alignMask672, -1, !dbg !127
  %cusan_alignedPtrInt674 = and i64 %cusan_rawPtrInt658, %cusan_alignMask673, !dbg !127
  %cusan_alignedPtr675 = inttoptr i64 %cusan_alignedPtrInt674 to ptr, !dbg !127
  %cusan_exactSize676 = load i64, ptr %cusan_alignedPtr675, align 8, !dbg !127
  %cusan_bound677 = add i64 %cusan_rawPtrInt658, 4, !dbg !127
  %cusan_sizeBound678 = add i64 %cusan_alignedPtrInt674, %cusan_exactSize676, !dbg !127
  %cusan_isInvalid679 = icmp ugt i64 %cusan_bound677, %cusan_sizeBound678, !dbg !127
  %cusan_accessOff680 = sub i64 %cusan_rawPtrInt658, %cusan_alignedPtrInt674, !dbg !127
  %cusan_isInvalidLeft681 = icmp slt i64 %cusan_accessOff680, 8, !dbg !127
  %cusan_isInvalid682 = or i1 %cusan_isInvalid679, %cusan_isInvalidLeft681, !dbg !127
  %cusan_isInvalidFinal683 = or i1 %cusan_isInvalid682, %cusan_isInvalidPtr657, !dbg !127
  %cusan_isInvalidOrEpoch684 = or i1 %cusan_isInvalidFinal683, %cusan_isEpochInvalidOrPtr668, !dbg !127
  br i1 %cusan_isInvalidOrEpoch684, label %cusan_warn685, label %mem.cont686, !dbg !127, !prof !19

mem.cont686:                                      ; preds = %cusan_warn685, %mem.cont655
  %186 = load float, ptr %cusan_rawPtr659, align 4, !dbg !127, !tbaa !40, !cusan_instrumented !14
  %187 = fsub contract float %186, %107, !dbg !127
  %188 = fmul contract float %181, %181, !dbg !135
  %189 = fmul contract float %187, %187, !dbg !136
  %190 = fadd contract float %188, %189, !dbg !137
  %191 = fmul contract float %183, %183, !dbg !138
  %192 = fadd contract float %191, %190, !dbg !139
  %193 = fmul contract float %185, %185, !dbg !140
  %194 = fadd contract float %193, %192, !dbg !141
  %195 = fmul contract float %107, %107, !dbg !142
  %196 = fdiv contract float %194, %195, !dbg !143
  %197 = fadd contract float %181, %187, !dbg !144
  %198 = fadd contract float %183, %197, !dbg !145
  %199 = fadd contract float %185, %198, !dbg !146
  %200 = fdiv contract float %199, %107, !dbg !147
  %201 = fpext contract float %196 to double, !dbg !148
  %202 = fmul contract double %201, 5.000000e-01, !dbg !149
  %203 = fmul contract float %200, %200, !dbg !150
  %204 = fpext contract float %203 to double, !dbg !151
  %205 = fmul contract double %204, 6.250000e-02, !dbg !152
  %206 = fsub contract double %202, %205, !dbg !153
  %207 = fptrunc contract double %206 to float, !dbg !154
  %208 = fpext contract float %200 to double, !dbg !155
  %209 = fmul contract double %208, 2.500000e-01, !dbg !156
  %210 = fadd contract double %209, 1.000000e+00, !dbg !157
  %211 = fptrunc contract double %210 to float, !dbg !158
  %212 = fmul contract float %211, %211, !dbg !159
  %213 = fdiv contract float %207, %212, !dbg !160
  %214 = fsub contract float %213, %8, !dbg !161
  %215 = fadd contract float %8, 1.000000e+00, !dbg !162
  %216 = fmul contract float %8, %215, !dbg !163
  %217 = fdiv contract float %214, %216, !dbg !164
  %218 = fpext contract float %217 to double, !dbg !165
  %219 = fadd contract double %218, 1.000000e+00, !dbg !166
  %220 = fdiv contract double 1.000000e+00, %219, !dbg !167
  %221 = fptrunc contract double %220 to float, !dbg !168
  %222 = fcmp contract olt float %221, 0.000000e+00, !dbg !169
  br i1 %222, label %223, label %226, !dbg !169

223:                                              ; preds = %mem.cont686
  %224 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr), i64 0, i64 %39, i64 %40, !dbg !170
  %cusan_lowerV687 = ptrtoint ptr %224 to i64, !dbg !171
  %225 = add i64 %cusan_lowerV687, 4, !dbg !171
  %cusan_isInvalidRight688 = icmp ugt i64 %225, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr) to i64), i64 1024), !dbg !171
  %cusan_accessOff689 = sub i64 %cusan_lowerV687, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr) to i64), !dbg !171
  %cusan_isInvalidLeft690 = icmp slt i64 %cusan_accessOff689, 0, !dbg !171
  %cusan_isInvalid691 = or i1 %cusan_isInvalidRight688, %cusan_isInvalidLeft690, !dbg !171
  br i1 %cusan_isInvalid691, label %cusan_warn692, label %mem.cont693, !dbg !171, !prof !19

mem.cont693:                                      ; preds = %cusan_warn692, %223
  store float 0.000000e+00, ptr %224, align 4, !dbg !171, !tbaa !40
  br label %233, !dbg !172

226:                                              ; preds = %mem.cont686
  %227 = fcmp contract ogt float %221, 1.000000e+00, !dbg !173
  %228 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr), i64 0, i64 %39, i64 %40, !dbg !127
  br i1 %227, label %229, label %231, !dbg !173

229:                                              ; preds = %226
  %cusan_lowerV694 = ptrtoint ptr %228 to i64, !dbg !174
  %230 = add i64 %cusan_lowerV694, 4, !dbg !174
  %cusan_isInvalidRight695 = icmp ugt i64 %230, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr) to i64), i64 1024), !dbg !174
  %cusan_accessOff696 = sub i64 %cusan_lowerV694, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr) to i64), !dbg !174
  %cusan_isInvalidLeft697 = icmp slt i64 %cusan_accessOff696, 0, !dbg !174
  %cusan_isInvalid698 = or i1 %cusan_isInvalidRight695, %cusan_isInvalidLeft697, !dbg !174
  br i1 %cusan_isInvalid698, label %cusan_warn699, label %mem.cont700, !dbg !174, !prof !19

mem.cont700:                                      ; preds = %cusan_warn699, %229
  store float 1.000000e+00, ptr %228, align 4, !dbg !174, !tbaa !40
  br label %233, !dbg !175

231:                                              ; preds = %226
  %cusan_lowerV701 = ptrtoint ptr %228 to i64, !dbg !176
  %232 = add i64 %cusan_lowerV701, 4, !dbg !176
  %cusan_isInvalidRight702 = icmp ugt i64 %232, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr) to i64), i64 1024), !dbg !176
  %cusan_accessOff703 = sub i64 %cusan_lowerV701, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr) to i64), !dbg !176
  %cusan_isInvalidLeft704 = icmp slt i64 %cusan_accessOff703, 0, !dbg !176
  %cusan_isInvalid705 = or i1 %cusan_isInvalidRight702, %cusan_isInvalidLeft704, !dbg !176
  br i1 %cusan_isInvalid705, label %cusan_warn706, label %mem.cont707, !dbg !176, !prof !19

mem.cont707:                                      ; preds = %cusan_warn706, %231
  store float %221, ptr %228, align 4, !dbg !176, !tbaa !40
  br label %233

233:                                              ; preds = %mem.cont707, %mem.cont700, %mem.cont693
  tail call void @llvm.nvvm.barrier0(), !dbg !177
  %234 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr), i64 0, i64 %39, i64 %40, !dbg !178
  %cusan_lowerV708 = ptrtoint ptr %234 to i64, !dbg !178
  %235 = add i64 %cusan_lowerV708, 4, !dbg !178
  %cusan_isInvalidRight709 = icmp ugt i64 %235, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr) to i64), i64 1024), !dbg !178
  %cusan_accessOff710 = sub i64 %cusan_lowerV708, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr) to i64), !dbg !178
  %cusan_isInvalidLeft711 = icmp slt i64 %cusan_accessOff710, 0, !dbg !178
  %cusan_isInvalid712 = or i1 %cusan_isInvalidRight709, %cusan_isInvalidLeft711, !dbg !178
  br i1 %cusan_isInvalid712, label %cusan_warn713, label %mem.cont714, !dbg !178, !prof !19

mem.cont714:                                      ; preds = %cusan_warn713, %233
  %236 = load float, ptr %234, align 4, !dbg !178, !tbaa !40
  %237 = getelementptr inbounds float, ptr %5, i64 %100, !dbg !179
  %cusan_origPtrInt150 = ptrtoint ptr %5 to i64, !dbg !180
  %cusan_gepPtrInt151 = ptrtoint ptr %237 to i64, !dbg !180
  %cusan_isLocalShifted152 = lshr i64 %cusan_origPtrInt150, 48, !dbg !180
  %cusan_isLocal153 = and i64 %cusan_isLocalShifted152, 1, !dbg !180
  %cusan_dynOff154 = mul i64 %cusan_isLocal153, 8, !dbg !180
  %cusan_dynOff155 = add i64 %cusan_dynOff154, 41, !dbg !180
  %cusan_tagPart156 = lshr i64 %cusan_origPtrInt150, %cusan_dynOff155, !dbg !180
  %cusan_tag157 = and i64 %cusan_tagPart156, 63, !dbg !180
  %cusan_shiftBaseSize158 = add i64 %cusan_tag157, 3, !dbg !180
  %cusan_leastBits159 = xor i64 %cusan_origPtrInt150, %cusan_gepPtrInt151, !dbg !180
  %cusan_isInvalid160 = lshr i64 %cusan_leastBits159, %cusan_shiftBaseSize158, !dbg !180
  %cusan_isInvalidCmp161 = icmp ugt i64 %cusan_isInvalid160, 0, !dbg !180
  %cusan_isInvalidZExt162 = zext i1 %cusan_isInvalidCmp161 to i64, !dbg !180
  %cusan_isInvalidShifted163 = shl i64 %cusan_isInvalidZExt162, 63, !dbg !180
  %cusan_newGEPInt164 = or i64 %cusan_gepPtrInt151, %cusan_isInvalidShifted163, !dbg !180
  %cusan_newGEP165 = inttoptr i64 %cusan_newGEPInt164 to ptr, !dbg !180
  %cusan_ptrInt715 = ptrtoint ptr %cusan_newGEP165 to i64, !dbg !180
  %cusan_isInvalidPtr716 = icmp uge i64 %cusan_ptrInt715, -9223372036854775808, !dbg !180
  %cusan_rawPtrInt717 = and i64 %cusan_ptrInt715, -1152640029630136321, !dbg !180
  %cusan_rawPtr718 = inttoptr i64 %cusan_rawPtrInt717 to ptr, !dbg !180
  %cusan_isLocalShifted719 = lshr i64 %cusan_ptrInt715, 48, !dbg !180
  %cusan_isLocal720 = and i64 %cusan_isLocalShifted719, 1, !dbg !180
  %cusan_dynOff721 = mul i64 %cusan_isLocal720, 8, !dbg !180
  %cusan_dynOff722 = add i64 %cusan_dynOff721, 41, !dbg !180
  %cusan_ptrEpoch723 = lshr i64 %cusan_ptrInt715, 54, !dbg !180
  %cusan_ptrEpochCast724 = trunc i64 %cusan_ptrEpoch723 to i8, !dbg !180
  %cusan_isEpochInvalid725 = icmp ugt i8 %cusan_ptrEpochCast724, %cusan_epochRem, !dbg !180
  %cusan_isLocali1726 = trunc i64 %cusan_isLocal720 to i1, !dbg !180
  %cusan_isEpochInvalidOrPtr727 = and i1 %cusan_isEpochInvalid725, %cusan_isLocali1726, !dbg !180
  %cusan_tagPart728 = lshr i64 %cusan_ptrInt715, %cusan_dynOff722, !dbg !180
  %cusan_tag729 = and i64 %cusan_tagPart728, 63, !dbg !180
  %cusan_alignMask730 = shl i64 8, %cusan_tag729, !dbg !180
  %cusan_alignMask731 = sub i64 %cusan_alignMask730, 1, !dbg !180
  %cusan_alignMask732 = xor i64 %cusan_alignMask731, -1, !dbg !180
  %cusan_alignedPtrInt733 = and i64 %cusan_rawPtrInt717, %cusan_alignMask732, !dbg !180
  %cusan_alignedPtr734 = inttoptr i64 %cusan_alignedPtrInt733 to ptr, !dbg !180
  %cusan_exactSize735 = load i64, ptr %cusan_alignedPtr734, align 8, !dbg !180
  %cusan_bound736 = add i64 %cusan_rawPtrInt717, 4, !dbg !180
  %cusan_sizeBound737 = add i64 %cusan_alignedPtrInt733, %cusan_exactSize735, !dbg !180
  %cusan_isInvalid738 = icmp ugt i64 %cusan_bound736, %cusan_sizeBound737, !dbg !180
  %cusan_accessOff739 = sub i64 %cusan_rawPtrInt717, %cusan_alignedPtrInt733, !dbg !180
  %cusan_isInvalidLeft740 = icmp slt i64 %cusan_accessOff739, 8, !dbg !180
  %cusan_isInvalid741 = or i1 %cusan_isInvalid738, %cusan_isInvalidLeft740, !dbg !180
  %cusan_isInvalidFinal742 = or i1 %cusan_isInvalid741, %cusan_isInvalidPtr716, !dbg !180
  %cusan_isInvalidOrEpoch743 = or i1 %cusan_isInvalidFinal742, %cusan_isEpochInvalidOrPtr727, !dbg !180
  br i1 %cusan_isInvalidOrEpoch743, label %cusan_warn744, label %mem.cont745, !dbg !180, !prof !19

mem.cont745:                                      ; preds = %cusan_warn744, %mem.cont714
  store float %236, ptr %cusan_rawPtr718, align 4, !dbg !180, !tbaa !40, !cusan_instrumented !14
  %238 = getelementptr inbounds float, ptr %0, i64 %100, !dbg !181
  %cusan_origPtrInt166 = ptrtoint ptr %0 to i64, !dbg !182
  %cusan_gepPtrInt167 = ptrtoint ptr %238 to i64, !dbg !182
  %cusan_isLocalShifted168 = lshr i64 %cusan_origPtrInt166, 48, !dbg !182
  %cusan_isLocal169 = and i64 %cusan_isLocalShifted168, 1, !dbg !182
  %cusan_dynOff170 = mul i64 %cusan_isLocal169, 8, !dbg !182
  %cusan_dynOff171 = add i64 %cusan_dynOff170, 41, !dbg !182
  %cusan_tagPart172 = lshr i64 %cusan_origPtrInt166, %cusan_dynOff171, !dbg !182
  %cusan_tag173 = and i64 %cusan_tagPart172, 63, !dbg !182
  %cusan_shiftBaseSize174 = add i64 %cusan_tag173, 3, !dbg !182
  %cusan_leastBits175 = xor i64 %cusan_origPtrInt166, %cusan_gepPtrInt167, !dbg !182
  %cusan_isInvalid176 = lshr i64 %cusan_leastBits175, %cusan_shiftBaseSize174, !dbg !182
  %cusan_isInvalidCmp177 = icmp ugt i64 %cusan_isInvalid176, 0, !dbg !182
  %cusan_isInvalidZExt178 = zext i1 %cusan_isInvalidCmp177 to i64, !dbg !182
  %cusan_isInvalidShifted179 = shl i64 %cusan_isInvalidZExt178, 63, !dbg !182
  %cusan_newGEPInt180 = or i64 %cusan_gepPtrInt167, %cusan_isInvalidShifted179, !dbg !182
  %cusan_newGEP181 = inttoptr i64 %cusan_newGEPInt180 to ptr, !dbg !182
  %cusan_ptrInt746 = ptrtoint ptr %cusan_newGEP181 to i64, !dbg !182
  %cusan_isInvalidPtr747 = icmp uge i64 %cusan_ptrInt746, -9223372036854775808, !dbg !182
  %cusan_rawPtrInt748 = and i64 %cusan_ptrInt746, -1152640029630136321, !dbg !182
  %cusan_rawPtr749 = inttoptr i64 %cusan_rawPtrInt748 to ptr, !dbg !182
  %cusan_isLocalShifted750 = lshr i64 %cusan_ptrInt746, 48, !dbg !182
  %cusan_isLocal751 = and i64 %cusan_isLocalShifted750, 1, !dbg !182
  %cusan_dynOff752 = mul i64 %cusan_isLocal751, 8, !dbg !182
  %cusan_dynOff753 = add i64 %cusan_dynOff752, 41, !dbg !182
  %cusan_ptrEpoch754 = lshr i64 %cusan_ptrInt746, 54, !dbg !182
  %cusan_ptrEpochCast755 = trunc i64 %cusan_ptrEpoch754 to i8, !dbg !182
  %cusan_isEpochInvalid756 = icmp ugt i8 %cusan_ptrEpochCast755, %cusan_epochRem, !dbg !182
  %cusan_isLocali1757 = trunc i64 %cusan_isLocal751 to i1, !dbg !182
  %cusan_isEpochInvalidOrPtr758 = and i1 %cusan_isEpochInvalid756, %cusan_isLocali1757, !dbg !182
  %cusan_tagPart759 = lshr i64 %cusan_ptrInt746, %cusan_dynOff753, !dbg !182
  %cusan_tag760 = and i64 %cusan_tagPart759, 63, !dbg !182
  %cusan_alignMask761 = shl i64 8, %cusan_tag760, !dbg !182
  %cusan_alignMask762 = sub i64 %cusan_alignMask761, 1, !dbg !182
  %cusan_alignMask763 = xor i64 %cusan_alignMask762, -1, !dbg !182
  %cusan_alignedPtrInt764 = and i64 %cusan_rawPtrInt748, %cusan_alignMask763, !dbg !182
  %cusan_alignedPtr765 = inttoptr i64 %cusan_alignedPtrInt764 to ptr, !dbg !182
  %cusan_exactSize766 = load i64, ptr %cusan_alignedPtr765, align 8, !dbg !182
  %cusan_bound767 = add i64 %cusan_rawPtrInt748, 4, !dbg !182
  %cusan_sizeBound768 = add i64 %cusan_alignedPtrInt764, %cusan_exactSize766, !dbg !182
  %cusan_isInvalid769 = icmp ugt i64 %cusan_bound767, %cusan_sizeBound768, !dbg !182
  %cusan_accessOff770 = sub i64 %cusan_rawPtrInt748, %cusan_alignedPtrInt764, !dbg !182
  %cusan_isInvalidLeft771 = icmp slt i64 %cusan_accessOff770, 8, !dbg !182
  %cusan_isInvalid772 = or i1 %cusan_isInvalid769, %cusan_isInvalidLeft771, !dbg !182
  %cusan_isInvalidFinal773 = or i1 %cusan_isInvalid772, %cusan_isInvalidPtr747, !dbg !182
  %cusan_isInvalidOrEpoch774 = or i1 %cusan_isInvalidFinal773, %cusan_isEpochInvalidOrPtr758, !dbg !182
  br i1 %cusan_isInvalidOrEpoch774, label %cusan_warn775, label %mem.cont776, !dbg !182, !prof !19

mem.cont776:                                      ; preds = %cusan_warn775, %mem.cont745
  store float %185, ptr %cusan_rawPtr749, align 4, !dbg !182, !tbaa !40, !cusan_instrumented !14
  %239 = getelementptr inbounds float, ptr %1, i64 %100, !dbg !183
  %cusan_origPtrInt182 = ptrtoint ptr %1 to i64, !dbg !184
  %cusan_gepPtrInt183 = ptrtoint ptr %239 to i64, !dbg !184
  %cusan_isLocalShifted184 = lshr i64 %cusan_origPtrInt182, 48, !dbg !184
  %cusan_isLocal185 = and i64 %cusan_isLocalShifted184, 1, !dbg !184
  %cusan_dynOff186 = mul i64 %cusan_isLocal185, 8, !dbg !184
  %cusan_dynOff187 = add i64 %cusan_dynOff186, 41, !dbg !184
  %cusan_tagPart188 = lshr i64 %cusan_origPtrInt182, %cusan_dynOff187, !dbg !184
  %cusan_tag189 = and i64 %cusan_tagPart188, 63, !dbg !184
  %cusan_shiftBaseSize190 = add i64 %cusan_tag189, 3, !dbg !184
  %cusan_leastBits191 = xor i64 %cusan_origPtrInt182, %cusan_gepPtrInt183, !dbg !184
  %cusan_isInvalid192 = lshr i64 %cusan_leastBits191, %cusan_shiftBaseSize190, !dbg !184
  %cusan_isInvalidCmp193 = icmp ugt i64 %cusan_isInvalid192, 0, !dbg !184
  %cusan_isInvalidZExt194 = zext i1 %cusan_isInvalidCmp193 to i64, !dbg !184
  %cusan_isInvalidShifted195 = shl i64 %cusan_isInvalidZExt194, 63, !dbg !184
  %cusan_newGEPInt196 = or i64 %cusan_gepPtrInt183, %cusan_isInvalidShifted195, !dbg !184
  %cusan_newGEP197 = inttoptr i64 %cusan_newGEPInt196 to ptr, !dbg !184
  %cusan_ptrInt777 = ptrtoint ptr %cusan_newGEP197 to i64, !dbg !184
  %cusan_isInvalidPtr778 = icmp uge i64 %cusan_ptrInt777, -9223372036854775808, !dbg !184
  %cusan_rawPtrInt779 = and i64 %cusan_ptrInt777, -1152640029630136321, !dbg !184
  %cusan_rawPtr780 = inttoptr i64 %cusan_rawPtrInt779 to ptr, !dbg !184
  %cusan_isLocalShifted781 = lshr i64 %cusan_ptrInt777, 48, !dbg !184
  %cusan_isLocal782 = and i64 %cusan_isLocalShifted781, 1, !dbg !184
  %cusan_dynOff783 = mul i64 %cusan_isLocal782, 8, !dbg !184
  %cusan_dynOff784 = add i64 %cusan_dynOff783, 41, !dbg !184
  %cusan_ptrEpoch785 = lshr i64 %cusan_ptrInt777, 54, !dbg !184
  %cusan_ptrEpochCast786 = trunc i64 %cusan_ptrEpoch785 to i8, !dbg !184
  %cusan_isEpochInvalid787 = icmp ugt i8 %cusan_ptrEpochCast786, %cusan_epochRem, !dbg !184
  %cusan_isLocali1788 = trunc i64 %cusan_isLocal782 to i1, !dbg !184
  %cusan_isEpochInvalidOrPtr789 = and i1 %cusan_isEpochInvalid787, %cusan_isLocali1788, !dbg !184
  %cusan_tagPart790 = lshr i64 %cusan_ptrInt777, %cusan_dynOff784, !dbg !184
  %cusan_tag791 = and i64 %cusan_tagPart790, 63, !dbg !184
  %cusan_alignMask792 = shl i64 8, %cusan_tag791, !dbg !184
  %cusan_alignMask793 = sub i64 %cusan_alignMask792, 1, !dbg !184
  %cusan_alignMask794 = xor i64 %cusan_alignMask793, -1, !dbg !184
  %cusan_alignedPtrInt795 = and i64 %cusan_rawPtrInt779, %cusan_alignMask794, !dbg !184
  %cusan_alignedPtr796 = inttoptr i64 %cusan_alignedPtrInt795 to ptr, !dbg !184
  %cusan_exactSize797 = load i64, ptr %cusan_alignedPtr796, align 8, !dbg !184
  %cusan_bound798 = add i64 %cusan_rawPtrInt779, 4, !dbg !184
  %cusan_sizeBound799 = add i64 %cusan_alignedPtrInt795, %cusan_exactSize797, !dbg !184
  %cusan_isInvalid800 = icmp ugt i64 %cusan_bound798, %cusan_sizeBound799, !dbg !184
  %cusan_accessOff801 = sub i64 %cusan_rawPtrInt779, %cusan_alignedPtrInt795, !dbg !184
  %cusan_isInvalidLeft802 = icmp slt i64 %cusan_accessOff801, 8, !dbg !184
  %cusan_isInvalid803 = or i1 %cusan_isInvalid800, %cusan_isInvalidLeft802, !dbg !184
  %cusan_isInvalidFinal804 = or i1 %cusan_isInvalid803, %cusan_isInvalidPtr778, !dbg !184
  %cusan_isInvalidOrEpoch805 = or i1 %cusan_isInvalidFinal804, %cusan_isEpochInvalidOrPtr789, !dbg !184
  br i1 %cusan_isInvalidOrEpoch805, label %cusan_warn806, label %mem.cont807, !dbg !184, !prof !19

mem.cont807:                                      ; preds = %cusan_warn806, %mem.cont776
  store float %183, ptr %cusan_rawPtr780, align 4, !dbg !184, !tbaa !40, !cusan_instrumented !14
  %240 = getelementptr inbounds float, ptr %3, i64 %100, !dbg !185
  %cusan_origPtrInt198 = ptrtoint ptr %3 to i64, !dbg !186
  %cusan_gepPtrInt199 = ptrtoint ptr %240 to i64, !dbg !186
  %cusan_isLocalShifted200 = lshr i64 %cusan_origPtrInt198, 48, !dbg !186
  %cusan_isLocal201 = and i64 %cusan_isLocalShifted200, 1, !dbg !186
  %cusan_dynOff202 = mul i64 %cusan_isLocal201, 8, !dbg !186
  %cusan_dynOff203 = add i64 %cusan_dynOff202, 41, !dbg !186
  %cusan_tagPart204 = lshr i64 %cusan_origPtrInt198, %cusan_dynOff203, !dbg !186
  %cusan_tag205 = and i64 %cusan_tagPart204, 63, !dbg !186
  %cusan_shiftBaseSize206 = add i64 %cusan_tag205, 3, !dbg !186
  %cusan_leastBits207 = xor i64 %cusan_origPtrInt198, %cusan_gepPtrInt199, !dbg !186
  %cusan_isInvalid208 = lshr i64 %cusan_leastBits207, %cusan_shiftBaseSize206, !dbg !186
  %cusan_isInvalidCmp209 = icmp ugt i64 %cusan_isInvalid208, 0, !dbg !186
  %cusan_isInvalidZExt210 = zext i1 %cusan_isInvalidCmp209 to i64, !dbg !186
  %cusan_isInvalidShifted211 = shl i64 %cusan_isInvalidZExt210, 63, !dbg !186
  %cusan_newGEPInt212 = or i64 %cusan_gepPtrInt199, %cusan_isInvalidShifted211, !dbg !186
  %cusan_newGEP213 = inttoptr i64 %cusan_newGEPInt212 to ptr, !dbg !186
  %cusan_ptrInt808 = ptrtoint ptr %cusan_newGEP213 to i64, !dbg !186
  %cusan_isInvalidPtr809 = icmp uge i64 %cusan_ptrInt808, -9223372036854775808, !dbg !186
  %cusan_rawPtrInt810 = and i64 %cusan_ptrInt808, -1152640029630136321, !dbg !186
  %cusan_rawPtr811 = inttoptr i64 %cusan_rawPtrInt810 to ptr, !dbg !186
  %cusan_isLocalShifted812 = lshr i64 %cusan_ptrInt808, 48, !dbg !186
  %cusan_isLocal813 = and i64 %cusan_isLocalShifted812, 1, !dbg !186
  %cusan_dynOff814 = mul i64 %cusan_isLocal813, 8, !dbg !186
  %cusan_dynOff815 = add i64 %cusan_dynOff814, 41, !dbg !186
  %cusan_ptrEpoch816 = lshr i64 %cusan_ptrInt808, 54, !dbg !186
  %cusan_ptrEpochCast817 = trunc i64 %cusan_ptrEpoch816 to i8, !dbg !186
  %cusan_isEpochInvalid818 = icmp ugt i8 %cusan_ptrEpochCast817, %cusan_epochRem, !dbg !186
  %cusan_isLocali1819 = trunc i64 %cusan_isLocal813 to i1, !dbg !186
  %cusan_isEpochInvalidOrPtr820 = and i1 %cusan_isEpochInvalid818, %cusan_isLocali1819, !dbg !186
  %cusan_tagPart821 = lshr i64 %cusan_ptrInt808, %cusan_dynOff815, !dbg !186
  %cusan_tag822 = and i64 %cusan_tagPart821, 63, !dbg !186
  %cusan_alignMask823 = shl i64 8, %cusan_tag822, !dbg !186
  %cusan_alignMask824 = sub i64 %cusan_alignMask823, 1, !dbg !186
  %cusan_alignMask825 = xor i64 %cusan_alignMask824, -1, !dbg !186
  %cusan_alignedPtrInt826 = and i64 %cusan_rawPtrInt810, %cusan_alignMask825, !dbg !186
  %cusan_alignedPtr827 = inttoptr i64 %cusan_alignedPtrInt826 to ptr, !dbg !186
  %cusan_exactSize828 = load i64, ptr %cusan_alignedPtr827, align 8, !dbg !186
  %cusan_bound829 = add i64 %cusan_rawPtrInt810, 4, !dbg !186
  %cusan_sizeBound830 = add i64 %cusan_alignedPtrInt826, %cusan_exactSize828, !dbg !186
  %cusan_isInvalid831 = icmp ugt i64 %cusan_bound829, %cusan_sizeBound830, !dbg !186
  %cusan_accessOff832 = sub i64 %cusan_rawPtrInt810, %cusan_alignedPtrInt826, !dbg !186
  %cusan_isInvalidLeft833 = icmp slt i64 %cusan_accessOff832, 8, !dbg !186
  %cusan_isInvalid834 = or i1 %cusan_isInvalid831, %cusan_isInvalidLeft833, !dbg !186
  %cusan_isInvalidFinal835 = or i1 %cusan_isInvalid834, %cusan_isInvalidPtr809, !dbg !186
  %cusan_isInvalidOrEpoch836 = or i1 %cusan_isInvalidFinal835, %cusan_isEpochInvalidOrPtr820, !dbg !186
  br i1 %cusan_isInvalidOrEpoch836, label %cusan_warn837, label %mem.cont838, !dbg !186, !prof !19

mem.cont838:                                      ; preds = %cusan_warn837, %mem.cont807
  store float %187, ptr %cusan_rawPtr811, align 4, !dbg !186, !tbaa !40, !cusan_instrumented !14
  %241 = getelementptr inbounds float, ptr %2, i64 %100, !dbg !187
  %cusan_origPtrInt214 = ptrtoint ptr %2 to i64, !dbg !188
  %cusan_gepPtrInt215 = ptrtoint ptr %241 to i64, !dbg !188
  %cusan_isLocalShifted216 = lshr i64 %cusan_origPtrInt214, 48, !dbg !188
  %cusan_isLocal217 = and i64 %cusan_isLocalShifted216, 1, !dbg !188
  %cusan_dynOff218 = mul i64 %cusan_isLocal217, 8, !dbg !188
  %cusan_dynOff219 = add i64 %cusan_dynOff218, 41, !dbg !188
  %cusan_tagPart220 = lshr i64 %cusan_origPtrInt214, %cusan_dynOff219, !dbg !188
  %cusan_tag221 = and i64 %cusan_tagPart220, 63, !dbg !188
  %cusan_shiftBaseSize222 = add i64 %cusan_tag221, 3, !dbg !188
  %cusan_leastBits223 = xor i64 %cusan_origPtrInt214, %cusan_gepPtrInt215, !dbg !188
  %cusan_isInvalid224 = lshr i64 %cusan_leastBits223, %cusan_shiftBaseSize222, !dbg !188
  %cusan_isInvalidCmp225 = icmp ugt i64 %cusan_isInvalid224, 0, !dbg !188
  %cusan_isInvalidZExt226 = zext i1 %cusan_isInvalidCmp225 to i64, !dbg !188
  %cusan_isInvalidShifted227 = shl i64 %cusan_isInvalidZExt226, 63, !dbg !188
  %cusan_newGEPInt228 = or i64 %cusan_gepPtrInt215, %cusan_isInvalidShifted227, !dbg !188
  %cusan_newGEP229 = inttoptr i64 %cusan_newGEPInt228 to ptr, !dbg !188
  %cusan_ptrInt839 = ptrtoint ptr %cusan_newGEP229 to i64, !dbg !188
  %cusan_isInvalidPtr840 = icmp uge i64 %cusan_ptrInt839, -9223372036854775808, !dbg !188
  %cusan_rawPtrInt841 = and i64 %cusan_ptrInt839, -1152640029630136321, !dbg !188
  %cusan_rawPtr842 = inttoptr i64 %cusan_rawPtrInt841 to ptr, !dbg !188
  %cusan_isLocalShifted843 = lshr i64 %cusan_ptrInt839, 48, !dbg !188
  %cusan_isLocal844 = and i64 %cusan_isLocalShifted843, 1, !dbg !188
  %cusan_dynOff845 = mul i64 %cusan_isLocal844, 8, !dbg !188
  %cusan_dynOff846 = add i64 %cusan_dynOff845, 41, !dbg !188
  %cusan_ptrEpoch847 = lshr i64 %cusan_ptrInt839, 54, !dbg !188
  %cusan_ptrEpochCast848 = trunc i64 %cusan_ptrEpoch847 to i8, !dbg !188
  %cusan_isEpochInvalid849 = icmp ugt i8 %cusan_ptrEpochCast848, %cusan_epochRem, !dbg !188
  %cusan_isLocali1850 = trunc i64 %cusan_isLocal844 to i1, !dbg !188
  %cusan_isEpochInvalidOrPtr851 = and i1 %cusan_isEpochInvalid849, %cusan_isLocali1850, !dbg !188
  %cusan_tagPart852 = lshr i64 %cusan_ptrInt839, %cusan_dynOff846, !dbg !188
  %cusan_tag853 = and i64 %cusan_tagPart852, 63, !dbg !188
  %cusan_alignMask854 = shl i64 8, %cusan_tag853, !dbg !188
  %cusan_alignMask855 = sub i64 %cusan_alignMask854, 1, !dbg !188
  %cusan_alignMask856 = xor i64 %cusan_alignMask855, -1, !dbg !188
  %cusan_alignedPtrInt857 = and i64 %cusan_rawPtrInt841, %cusan_alignMask856, !dbg !188
  %cusan_alignedPtr858 = inttoptr i64 %cusan_alignedPtrInt857 to ptr, !dbg !188
  %cusan_exactSize859 = load i64, ptr %cusan_alignedPtr858, align 8, !dbg !188
  %cusan_bound860 = add i64 %cusan_rawPtrInt841, 4, !dbg !188
  %cusan_sizeBound861 = add i64 %cusan_alignedPtrInt857, %cusan_exactSize859, !dbg !188
  %cusan_isInvalid862 = icmp ugt i64 %cusan_bound860, %cusan_sizeBound861, !dbg !188
  %cusan_accessOff863 = sub i64 %cusan_rawPtrInt841, %cusan_alignedPtrInt857, !dbg !188
  %cusan_isInvalidLeft864 = icmp slt i64 %cusan_accessOff863, 8, !dbg !188
  %cusan_isInvalid865 = or i1 %cusan_isInvalid862, %cusan_isInvalidLeft864, !dbg !188
  %cusan_isInvalidFinal866 = or i1 %cusan_isInvalid865, %cusan_isInvalidPtr840, !dbg !188
  %cusan_isInvalidOrEpoch867 = or i1 %cusan_isInvalidFinal866, %cusan_isEpochInvalidOrPtr851, !dbg !188
  br i1 %cusan_isInvalidOrEpoch867, label %cusan_warn868, label %mem.cont869, !dbg !188, !prof !19

mem.cont869:                                      ; preds = %cusan_warn868, %mem.cont838
  store float %181, ptr %cusan_rawPtr842, align 4, !dbg !188, !tbaa !40, !cusan_instrumented !14
  ret void, !dbg !189

cusan_warn:                                       ; preds = %9
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !15, !cusan_instrumented !14
  br label %mem.cont, !dbg !15

cusan_warn243:                                    ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !39, !cusan_instrumented !14
  br label %mem.cont244, !dbg !39

cusan_warn250:                                    ; preds = %mem.cont244
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !14
  br label %mem.cont251, !dbg !45

cusan_warn281:                                    ; preds = %mem.cont251
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !46, !cusan_instrumented !14
  br label %mem.cont282, !dbg !46

cusan_warn288:                                    ; preds = %mem.cont282
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !48, !cusan_instrumented !14
  br label %mem.cont289, !dbg !48

cusan_warn319:                                    ; preds = %49
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !14
  br label %mem.cont320, !dbg !51

cusan_warn326:                                    ; preds = %mem.cont320
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !14
  br label %mem.cont327, !dbg !52

cusan_warn357:                                    ; preds = %59
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !14
  br label %mem.cont358, !dbg !59

cusan_warn364:                                    ; preds = %mem.cont358
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !60, !cusan_instrumented !14
  br label %mem.cont365, !dbg !60

cusan_warn395:                                    ; preds = %68
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !14
  br label %mem.cont396, !dbg !63

cusan_warn402:                                    ; preds = %mem.cont396
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !65, !cusan_instrumented !14
  br label %mem.cont403, !dbg !65

cusan_warn433:                                    ; preds = %mem.cont403
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !66, !cusan_instrumented !14
  br label %mem.cont434, !dbg !66

cusan_warn440:                                    ; preds = %mem.cont434
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !68, !cusan_instrumented !14
  br label %mem.cont441, !dbg !68

cusan_warn471:                                    ; preds = %80
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !14
  br label %mem.cont472, !dbg !71

cusan_warn478:                                    ; preds = %mem.cont472
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !72, !cusan_instrumented !14
  br label %mem.cont479, !dbg !72

cusan_warn509:                                    ; preds = %90
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !79, !cusan_instrumented !14
  br label %mem.cont510, !dbg !79

cusan_warn516:                                    ; preds = %mem.cont510
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !80, !cusan_instrumented !14
  br label %mem.cont517, !dbg !80

cusan_warn547:                                    ; preds = %99
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !83, !cusan_instrumented !14
  br label %mem.cont548, !dbg !83

cusan_warn554:                                    ; preds = %mem.cont548
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !14
  br label %mem.cont555, !dbg !85

cusan_warn561:                                    ; preds = %mem.cont555
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !87, !cusan_instrumented !14
  br label %mem.cont562, !dbg !87

cusan_warn592:                                    ; preds = %175
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !127, !cusan_instrumented !14
  br label %mem.cont593, !dbg !127

cusan_warn623:                                    ; preds = %mem.cont593
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !127, !cusan_instrumented !14
  br label %mem.cont624, !dbg !127

cusan_warn654:                                    ; preds = %mem.cont624
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !127, !cusan_instrumented !14
  br label %mem.cont655, !dbg !127

cusan_warn685:                                    ; preds = %mem.cont655
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !127, !cusan_instrumented !14
  br label %mem.cont686, !dbg !127

cusan_warn692:                                    ; preds = %223
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !171, !cusan_instrumented !14
  br label %mem.cont693, !dbg !171

cusan_warn699:                                    ; preds = %229
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !174, !cusan_instrumented !14
  br label %mem.cont700, !dbg !174

cusan_warn706:                                    ; preds = %231
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !176, !cusan_instrumented !14
  br label %mem.cont707, !dbg !176

cusan_warn713:                                    ; preds = %233
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !178, !cusan_instrumented !14
  br label %mem.cont714, !dbg !178

cusan_warn744:                                    ; preds = %mem.cont714
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !180, !cusan_instrumented !14
  br label %mem.cont745, !dbg !180

cusan_warn775:                                    ; preds = %mem.cont745
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !14
  br label %mem.cont776, !dbg !182

cusan_warn806:                                    ; preds = %mem.cont776
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !184, !cusan_instrumented !14
  br label %mem.cont807, !dbg !184

cusan_warn837:                                    ; preds = %mem.cont807
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !186, !cusan_instrumented !14
  br label %mem.cont838, !dbg !186

cusan_warn868:                                    ; preds = %mem.cont838
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !188, !cusan_instrumented !14
  br label %mem.cont869, !dbg !188
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z11srad_cuda_2PfS_S_S_S_S_iiff(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef captures(none) %4, ptr noundef readonly captures(none) %5, i32 noundef %6, i32 noundef %7, float noundef %8, float noundef %9) local_unnamed_addr #0 !dbg !190 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !191
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !191
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !191
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !191
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !191
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !191
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !191
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !191
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !191
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !191
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !191
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !191
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !191
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !191
  %11 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !191
  %12 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !191
  %13 = add i32 %12, %11, !dbg !191
  %14 = add i32 %cusan_tid_x, %13, !dbg !191
  %15 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !191
  %16 = mul i32 %cusan_blk_z, %15, !dbg !191
  %17 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !191
  %18 = add i32 %17, %16, !dbg !191
  %19 = add i32 %cusan_blk_x, %18, !dbg !191
  %20 = mul i32 %19, %blockSize, !dbg !191
  %21 = add i32 %14, %20, !dbg !191
  %cusan_epochIdx = urem i32 %21, 524288, !dbg !191
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !191
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !191
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !191
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !191
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !191
  %22 = add i64 %cusan_lowerV, 1, !dbg !191
  %cusan_isInvalidRight = icmp ugt i64 %22, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !191
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !191
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !191
  %cusan_isInvalid163 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !191
  br i1 %cusan_isInvalid163, label %cusan_warn, label %mem.cont, !dbg !191, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %10
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !191
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !191
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !191
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !191
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !193
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !195
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !197
  %27 = shl nsw i32 %6, 4, !dbg !199
  %28 = mul i32 %27, %24, !dbg !200
  %29 = shl nsw i32 %23, 4, !dbg !201
  %30 = add nsw i32 %28, %29, !dbg !202
  %31 = mul nsw i32 %6, %26, !dbg !203
  %32 = add nsw i32 %30, %31, !dbg !204
  %33 = add nsw i32 %32, %25, !dbg !205
  %34 = add i32 %27, %25, !dbg !206
  %35 = add i32 %34, %30, !dbg !207
  %36 = sext i32 %33 to i64, !dbg !208
  %37 = getelementptr inbounds float, ptr %4, i64 %36, !dbg !208
  %cusan_origPtrInt = ptrtoint ptr %4 to i64, !dbg !208
  %cusan_gepPtrInt = ptrtoint ptr %37 to i64, !dbg !208
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !208
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !208
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !208
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !208
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !208
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !208
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !208
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !208
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !208
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !208
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !208
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !208
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !208
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !208
  %cusan_ptrInt = ptrtoint ptr %37 to i64, !dbg !208
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !208
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !208
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !208
  %cusan_isLocalShifted164 = lshr i64 %cusan_ptrInt, 48, !dbg !208
  %cusan_isLocal165 = and i64 %cusan_isLocalShifted164, 1, !dbg !208
  %cusan_dynOff166 = mul i64 %cusan_isLocal165, 8, !dbg !208
  %cusan_dynOff167 = add i64 %cusan_dynOff166, 41, !dbg !208
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !208
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !208
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !208
  %cusan_isLocali1 = trunc i64 %cusan_isLocal165 to i1, !dbg !208
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !208
  %cusan_tagPart168 = lshr i64 %cusan_ptrInt, %cusan_dynOff167, !dbg !208
  %cusan_tag169 = and i64 %cusan_tagPart168, 63, !dbg !208
  %cusan_alignMask = shl i64 8, %cusan_tag169, !dbg !208
  %cusan_alignMask170 = sub i64 %cusan_alignMask, 1, !dbg !208
  %cusan_alignMask171 = xor i64 %cusan_alignMask170, -1, !dbg !208
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask171, !dbg !208
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !208
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !208
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !208
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !208
  %cusan_isInvalid172 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !208
  %cusan_accessOff173 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !208
  %cusan_isInvalidLeft174 = icmp slt i64 %cusan_accessOff173, 8, !dbg !208
  %cusan_isInvalid175 = or i1 %cusan_isInvalid172, %cusan_isInvalidLeft174, !dbg !208
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid175, %cusan_isInvalidPtr, !dbg !208
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !208
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn176, label %mem.cont177, !dbg !208, !prof !19

mem.cont177:                                      ; preds = %cusan_warn176, %mem.cont
  %38 = load float, ptr %cusan_rawPtr, align 4, !dbg !208, !tbaa !40, !cusan_instrumented !14
  %39 = zext nneg i32 %26 to i64, !dbg !209
  %40 = zext nneg i32 %25 to i64, !dbg !209
  %41 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE4temp to ptr), i64 0, i64 %39, i64 %40, !dbg !209
  %cusan_lowerV178 = ptrtoint ptr %41 to i64, !dbg !210
  %42 = add i64 %cusan_lowerV178, 4, !dbg !210
  %cusan_isInvalidRight179 = icmp ugt i64 %42, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE4temp to ptr) to i64), i64 1024), !dbg !210
  %cusan_accessOff180 = sub i64 %cusan_lowerV178, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE4temp to ptr) to i64), !dbg !210
  %cusan_isInvalidLeft181 = icmp slt i64 %cusan_accessOff180, 0, !dbg !210
  %cusan_isInvalid182 = or i1 %cusan_isInvalidRight179, %cusan_isInvalidLeft181, !dbg !210
  br i1 %cusan_isInvalid182, label %cusan_warn183, label %mem.cont184, !dbg !210, !prof !19

mem.cont184:                                      ; preds = %cusan_warn183, %mem.cont177
  store float %38, ptr %41, align 4, !dbg !210, !tbaa !40
  tail call void @llvm.nvvm.barrier0(), !dbg !211
  %43 = sext i32 %35 to i64, !dbg !212
  %44 = getelementptr inbounds float, ptr %5, i64 %43, !dbg !212
  %cusan_origPtrInt3 = ptrtoint ptr %5 to i64, !dbg !212
  %cusan_gepPtrInt4 = ptrtoint ptr %44 to i64, !dbg !212
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !212
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !212
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !212
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !212
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !212
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !212
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !212
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !212
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !212
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !212
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !212
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !212
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !212
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !212
  %cusan_ptrInt185 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !212
  %cusan_isInvalidPtr186 = icmp uge i64 %cusan_ptrInt185, -9223372036854775808, !dbg !212
  %cusan_rawPtrInt187 = and i64 %cusan_ptrInt185, -1152640029630136321, !dbg !212
  %cusan_rawPtr188 = inttoptr i64 %cusan_rawPtrInt187 to ptr, !dbg !212
  %cusan_isLocalShifted189 = lshr i64 %cusan_ptrInt185, 48, !dbg !212
  %cusan_isLocal190 = and i64 %cusan_isLocalShifted189, 1, !dbg !212
  %cusan_dynOff191 = mul i64 %cusan_isLocal190, 8, !dbg !212
  %cusan_dynOff192 = add i64 %cusan_dynOff191, 41, !dbg !212
  %cusan_ptrEpoch193 = lshr i64 %cusan_ptrInt185, 54, !dbg !212
  %cusan_ptrEpochCast194 = trunc i64 %cusan_ptrEpoch193 to i8, !dbg !212
  %cusan_isEpochInvalid195 = icmp ugt i8 %cusan_ptrEpochCast194, %cusan_epochRem, !dbg !212
  %cusan_isLocali1196 = trunc i64 %cusan_isLocal190 to i1, !dbg !212
  %cusan_isEpochInvalidOrPtr197 = and i1 %cusan_isEpochInvalid195, %cusan_isLocali1196, !dbg !212
  %cusan_tagPart198 = lshr i64 %cusan_ptrInt185, %cusan_dynOff192, !dbg !212
  %cusan_tag199 = and i64 %cusan_tagPart198, 63, !dbg !212
  %cusan_alignMask200 = shl i64 8, %cusan_tag199, !dbg !212
  %cusan_alignMask201 = sub i64 %cusan_alignMask200, 1, !dbg !212
  %cusan_alignMask202 = xor i64 %cusan_alignMask201, -1, !dbg !212
  %cusan_alignedPtrInt203 = and i64 %cusan_rawPtrInt187, %cusan_alignMask202, !dbg !212
  %cusan_alignedPtr204 = inttoptr i64 %cusan_alignedPtrInt203 to ptr, !dbg !212
  %cusan_exactSize205 = load i64, ptr %cusan_alignedPtr204, align 8, !dbg !212
  %cusan_bound206 = add i64 %cusan_rawPtrInt187, 4, !dbg !212
  %cusan_sizeBound207 = add i64 %cusan_alignedPtrInt203, %cusan_exactSize205, !dbg !212
  %cusan_isInvalid208 = icmp ugt i64 %cusan_bound206, %cusan_sizeBound207, !dbg !212
  %cusan_accessOff209 = sub i64 %cusan_rawPtrInt187, %cusan_alignedPtrInt203, !dbg !212
  %cusan_isInvalidLeft210 = icmp slt i64 %cusan_accessOff209, 8, !dbg !212
  %cusan_isInvalid211 = or i1 %cusan_isInvalid208, %cusan_isInvalidLeft210, !dbg !212
  %cusan_isInvalidFinal212 = or i1 %cusan_isInvalid211, %cusan_isInvalidPtr186, !dbg !212
  %cusan_isInvalidOrEpoch213 = or i1 %cusan_isInvalidFinal212, %cusan_isEpochInvalidOrPtr197, !dbg !212
  br i1 %cusan_isInvalidOrEpoch213, label %cusan_warn214, label %mem.cont215, !dbg !212, !prof !19

mem.cont215:                                      ; preds = %cusan_warn214, %mem.cont184
  %45 = load float, ptr %cusan_rawPtr188, align 4, !dbg !212, !tbaa !40, !cusan_instrumented !14
  %46 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE7south_c to ptr), i64 0, i64 %39, i64 %40, !dbg !213
  %cusan_lowerV216 = ptrtoint ptr %46 to i64, !dbg !214
  %47 = add i64 %cusan_lowerV216, 4, !dbg !214
  %cusan_isInvalidRight217 = icmp ugt i64 %47, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE7south_c to ptr) to i64), i64 1024), !dbg !214
  %cusan_accessOff218 = sub i64 %cusan_lowerV216, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE7south_c to ptr) to i64), !dbg !214
  %cusan_isInvalidLeft219 = icmp slt i64 %cusan_accessOff218, 0, !dbg !214
  %cusan_isInvalid220 = or i1 %cusan_isInvalidRight217, %cusan_isInvalidLeft219, !dbg !214
  br i1 %cusan_isInvalid220, label %cusan_warn221, label %mem.cont222, !dbg !214, !prof !19

mem.cont222:                                      ; preds = %cusan_warn221, %mem.cont215
  store float %45, ptr %46, align 4, !dbg !214, !tbaa !40
  %48 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !215
  %49 = add nsw i32 %48, -1, !dbg !217
  %50 = icmp eq i32 %24, %49, !dbg !218
  br i1 %50, label %51, label %60, !dbg !218

51:                                               ; preds = %mem.cont222
  %52 = mul nsw i32 %6, 15
  %53 = add nuw i32 %29, %25
  %54 = add i32 %53, %52
  %55 = add i32 %54, %28
  %56 = zext i32 %55 to i64
  %57 = getelementptr inbounds nuw float, ptr %5, i64 %56
  %cusan_origPtrInt19 = ptrtoint ptr %5 to i64, !dbg !219
  %cusan_gepPtrInt20 = ptrtoint ptr %57 to i64, !dbg !219
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !219
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !219
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !219
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !219
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !219
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !219
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !219
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !219
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !219
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !219
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !219
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !219
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !219
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !219
  %cusan_ptrInt223 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !219
  %cusan_isInvalidPtr224 = icmp uge i64 %cusan_ptrInt223, -9223372036854775808, !dbg !219
  %cusan_rawPtrInt225 = and i64 %cusan_ptrInt223, -1152640029630136321, !dbg !219
  %cusan_rawPtr226 = inttoptr i64 %cusan_rawPtrInt225 to ptr, !dbg !219
  %cusan_isLocalShifted227 = lshr i64 %cusan_ptrInt223, 48, !dbg !219
  %cusan_isLocal228 = and i64 %cusan_isLocalShifted227, 1, !dbg !219
  %cusan_dynOff229 = mul i64 %cusan_isLocal228, 8, !dbg !219
  %cusan_dynOff230 = add i64 %cusan_dynOff229, 41, !dbg !219
  %cusan_ptrEpoch231 = lshr i64 %cusan_ptrInt223, 54, !dbg !219
  %cusan_ptrEpochCast232 = trunc i64 %cusan_ptrEpoch231 to i8, !dbg !219
  %cusan_isEpochInvalid233 = icmp ugt i8 %cusan_ptrEpochCast232, %cusan_epochRem, !dbg !219
  %cusan_isLocali1234 = trunc i64 %cusan_isLocal228 to i1, !dbg !219
  %cusan_isEpochInvalidOrPtr235 = and i1 %cusan_isEpochInvalid233, %cusan_isLocali1234, !dbg !219
  %cusan_tagPart236 = lshr i64 %cusan_ptrInt223, %cusan_dynOff230, !dbg !219
  %cusan_tag237 = and i64 %cusan_tagPart236, 63, !dbg !219
  %cusan_alignMask238 = shl i64 8, %cusan_tag237, !dbg !219
  %cusan_alignMask239 = sub i64 %cusan_alignMask238, 1, !dbg !219
  %cusan_alignMask240 = xor i64 %cusan_alignMask239, -1, !dbg !219
  %cusan_alignedPtrInt241 = and i64 %cusan_rawPtrInt225, %cusan_alignMask240, !dbg !219
  %cusan_alignedPtr242 = inttoptr i64 %cusan_alignedPtrInt241 to ptr, !dbg !219
  %cusan_exactSize243 = load i64, ptr %cusan_alignedPtr242, align 8, !dbg !219
  %cusan_bound244 = add i64 %cusan_rawPtrInt225, 4, !dbg !219
  %cusan_sizeBound245 = add i64 %cusan_alignedPtrInt241, %cusan_exactSize243, !dbg !219
  %cusan_isInvalid246 = icmp ugt i64 %cusan_bound244, %cusan_sizeBound245, !dbg !219
  %cusan_accessOff247 = sub i64 %cusan_rawPtrInt225, %cusan_alignedPtrInt241, !dbg !219
  %cusan_isInvalidLeft248 = icmp slt i64 %cusan_accessOff247, 8, !dbg !219
  %cusan_isInvalid249 = or i1 %cusan_isInvalid246, %cusan_isInvalidLeft248, !dbg !219
  %cusan_isInvalidFinal250 = or i1 %cusan_isInvalid249, %cusan_isInvalidPtr224, !dbg !219
  %cusan_isInvalidOrEpoch251 = or i1 %cusan_isInvalidFinal250, %cusan_isEpochInvalidOrPtr235, !dbg !219
  br i1 %cusan_isInvalidOrEpoch251, label %cusan_warn252, label %mem.cont253, !dbg !219, !prof !19

mem.cont253:                                      ; preds = %cusan_warn252, %51
  %58 = load float, ptr %cusan_rawPtr226, align 4, !dbg !219, !tbaa !40, !cusan_instrumented !14
  %cusan_lowerV254 = ptrtoint ptr %46 to i64, !dbg !220
  %59 = add i64 %cusan_lowerV254, 4, !dbg !220
  %cusan_isInvalidRight255 = icmp ugt i64 %59, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE7south_c to ptr) to i64), i64 1024), !dbg !220
  %cusan_accessOff256 = sub i64 %cusan_lowerV254, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE7south_c to ptr) to i64), !dbg !220
  %cusan_isInvalidLeft257 = icmp slt i64 %cusan_accessOff256, 0, !dbg !220
  %cusan_isInvalid258 = or i1 %cusan_isInvalidRight255, %cusan_isInvalidLeft257, !dbg !220
  br i1 %cusan_isInvalid258, label %cusan_warn259, label %mem.cont260, !dbg !220, !prof !19

mem.cont260:                                      ; preds = %cusan_warn259, %mem.cont253
  store float %58, ptr %46, align 4, !dbg !220, !tbaa !40
  br label %60, !dbg !221

60:                                               ; preds = %mem.cont260, %mem.cont222
  tail call void @llvm.nvvm.barrier0(), !dbg !222
  %61 = sext i32 %32 to i64, !dbg !223
  %62 = getelementptr float, ptr %5, i64 %61, !dbg !223
  %cusan_origPtrInt35 = ptrtoint ptr %5 to i64, !dbg !223
  %cusan_gepPtrInt36 = ptrtoint ptr %62 to i64, !dbg !223
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !223
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !223
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !223
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !223
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !223
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !223
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !223
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !223
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !223
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !223
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !223
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !223
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !223
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !223
  %63 = getelementptr i8, ptr %cusan_newGEP50, i64 64, !dbg !223
  %cusan_origPtrInt51 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !223
  %cusan_gepPtrInt52 = ptrtoint ptr %63 to i64, !dbg !223
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !223
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !223
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !223
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !223
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !223
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !223
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !223
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !223
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !223
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !223
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !223
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !223
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !223
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !223
  %cusan_ptrInt261 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !223
  %cusan_isInvalidPtr262 = icmp uge i64 %cusan_ptrInt261, -9223372036854775808, !dbg !223
  %cusan_rawPtrInt263 = and i64 %cusan_ptrInt261, -1152640029630136321, !dbg !223
  %cusan_rawPtr264 = inttoptr i64 %cusan_rawPtrInt263 to ptr, !dbg !223
  %cusan_isLocalShifted265 = lshr i64 %cusan_ptrInt261, 48, !dbg !223
  %cusan_isLocal266 = and i64 %cusan_isLocalShifted265, 1, !dbg !223
  %cusan_dynOff267 = mul i64 %cusan_isLocal266, 8, !dbg !223
  %cusan_dynOff268 = add i64 %cusan_dynOff267, 41, !dbg !223
  %cusan_ptrEpoch269 = lshr i64 %cusan_ptrInt261, 54, !dbg !223
  %cusan_ptrEpochCast270 = trunc i64 %cusan_ptrEpoch269 to i8, !dbg !223
  %cusan_isEpochInvalid271 = icmp ugt i8 %cusan_ptrEpochCast270, %cusan_epochRem, !dbg !223
  %cusan_isLocali1272 = trunc i64 %cusan_isLocal266 to i1, !dbg !223
  %cusan_isEpochInvalidOrPtr273 = and i1 %cusan_isEpochInvalid271, %cusan_isLocali1272, !dbg !223
  %cusan_tagPart274 = lshr i64 %cusan_ptrInt261, %cusan_dynOff268, !dbg !223
  %cusan_tag275 = and i64 %cusan_tagPart274, 63, !dbg !223
  %cusan_alignMask276 = shl i64 8, %cusan_tag275, !dbg !223
  %cusan_alignMask277 = sub i64 %cusan_alignMask276, 1, !dbg !223
  %cusan_alignMask278 = xor i64 %cusan_alignMask277, -1, !dbg !223
  %cusan_alignedPtrInt279 = and i64 %cusan_rawPtrInt263, %cusan_alignMask278, !dbg !223
  %cusan_alignedPtr280 = inttoptr i64 %cusan_alignedPtrInt279 to ptr, !dbg !223
  %cusan_exactSize281 = load i64, ptr %cusan_alignedPtr280, align 8, !dbg !223
  %cusan_bound282 = add i64 %cusan_rawPtrInt263, 4, !dbg !223
  %cusan_sizeBound283 = add i64 %cusan_alignedPtrInt279, %cusan_exactSize281, !dbg !223
  %cusan_isInvalid284 = icmp ugt i64 %cusan_bound282, %cusan_sizeBound283, !dbg !223
  %cusan_accessOff285 = sub i64 %cusan_rawPtrInt263, %cusan_alignedPtrInt279, !dbg !223
  %cusan_isInvalidLeft286 = icmp slt i64 %cusan_accessOff285, 8, !dbg !223
  %cusan_isInvalid287 = or i1 %cusan_isInvalid284, %cusan_isInvalidLeft286, !dbg !223
  %cusan_isInvalidFinal288 = or i1 %cusan_isInvalid287, %cusan_isInvalidPtr262, !dbg !223
  %cusan_isInvalidOrEpoch289 = or i1 %cusan_isInvalidFinal288, %cusan_isEpochInvalidOrPtr273, !dbg !223
  br i1 %cusan_isInvalidOrEpoch289, label %cusan_warn290, label %mem.cont291, !dbg !223, !prof !19

mem.cont291:                                      ; preds = %cusan_warn290, %60
  %64 = load float, ptr %cusan_rawPtr264, align 4, !dbg !223, !tbaa !40, !cusan_instrumented !14
  %65 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE6east_c to ptr), i64 0, i64 %39, i64 %40, !dbg !224
  %cusan_lowerV292 = ptrtoint ptr %65 to i64, !dbg !225
  %66 = add i64 %cusan_lowerV292, 4, !dbg !225
  %cusan_isInvalidRight293 = icmp ugt i64 %66, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE6east_c to ptr) to i64), i64 1024), !dbg !225
  %cusan_accessOff294 = sub i64 %cusan_lowerV292, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE6east_c to ptr) to i64), !dbg !225
  %cusan_isInvalidLeft295 = icmp slt i64 %cusan_accessOff294, 0, !dbg !225
  %cusan_isInvalid296 = or i1 %cusan_isInvalidRight293, %cusan_isInvalidLeft295, !dbg !225
  br i1 %cusan_isInvalid296, label %cusan_warn297, label %mem.cont298, !dbg !225, !prof !19

mem.cont298:                                      ; preds = %cusan_warn297, %mem.cont291
  store float %64, ptr %65, align 4, !dbg !225, !tbaa !40
  %67 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !226
  %68 = add nsw i32 %67, -1, !dbg !228
  %69 = icmp eq i32 %23, %68, !dbg !229
  br i1 %69, label %70, label %79, !dbg !229

70:                                               ; preds = %mem.cont298
  %71 = shl i32 %67, 4
  %72 = add i32 %71, -1
  %73 = add i32 %72, %31
  %74 = add i32 %73, %28
  %75 = zext i32 %74 to i64
  %76 = getelementptr inbounds nuw float, ptr %5, i64 %75
  %cusan_origPtrInt67 = ptrtoint ptr %5 to i64, !dbg !230
  %cusan_gepPtrInt68 = ptrtoint ptr %76 to i64, !dbg !230
  %cusan_isLocalShifted69 = lshr i64 %cusan_origPtrInt67, 48, !dbg !230
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !230
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !230
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !230
  %cusan_tagPart73 = lshr i64 %cusan_origPtrInt67, %cusan_dynOff72, !dbg !230
  %cusan_tag74 = and i64 %cusan_tagPart73, 63, !dbg !230
  %cusan_shiftBaseSize75 = add i64 %cusan_tag74, 3, !dbg !230
  %cusan_leastBits76 = xor i64 %cusan_origPtrInt67, %cusan_gepPtrInt68, !dbg !230
  %cusan_isInvalid77 = lshr i64 %cusan_leastBits76, %cusan_shiftBaseSize75, !dbg !230
  %cusan_isInvalidCmp78 = icmp ugt i64 %cusan_isInvalid77, 0, !dbg !230
  %cusan_isInvalidZExt79 = zext i1 %cusan_isInvalidCmp78 to i64, !dbg !230
  %cusan_isInvalidShifted80 = shl i64 %cusan_isInvalidZExt79, 63, !dbg !230
  %cusan_newGEPInt81 = or i64 %cusan_gepPtrInt68, %cusan_isInvalidShifted80, !dbg !230
  %cusan_newGEP82 = inttoptr i64 %cusan_newGEPInt81 to ptr, !dbg !230
  %cusan_ptrInt299 = ptrtoint ptr %cusan_newGEP82 to i64, !dbg !230
  %cusan_isInvalidPtr300 = icmp uge i64 %cusan_ptrInt299, -9223372036854775808, !dbg !230
  %cusan_rawPtrInt301 = and i64 %cusan_ptrInt299, -1152640029630136321, !dbg !230
  %cusan_rawPtr302 = inttoptr i64 %cusan_rawPtrInt301 to ptr, !dbg !230
  %cusan_isLocalShifted303 = lshr i64 %cusan_ptrInt299, 48, !dbg !230
  %cusan_isLocal304 = and i64 %cusan_isLocalShifted303, 1, !dbg !230
  %cusan_dynOff305 = mul i64 %cusan_isLocal304, 8, !dbg !230
  %cusan_dynOff306 = add i64 %cusan_dynOff305, 41, !dbg !230
  %cusan_ptrEpoch307 = lshr i64 %cusan_ptrInt299, 54, !dbg !230
  %cusan_ptrEpochCast308 = trunc i64 %cusan_ptrEpoch307 to i8, !dbg !230
  %cusan_isEpochInvalid309 = icmp ugt i8 %cusan_ptrEpochCast308, %cusan_epochRem, !dbg !230
  %cusan_isLocali1310 = trunc i64 %cusan_isLocal304 to i1, !dbg !230
  %cusan_isEpochInvalidOrPtr311 = and i1 %cusan_isEpochInvalid309, %cusan_isLocali1310, !dbg !230
  %cusan_tagPart312 = lshr i64 %cusan_ptrInt299, %cusan_dynOff306, !dbg !230
  %cusan_tag313 = and i64 %cusan_tagPart312, 63, !dbg !230
  %cusan_alignMask314 = shl i64 8, %cusan_tag313, !dbg !230
  %cusan_alignMask315 = sub i64 %cusan_alignMask314, 1, !dbg !230
  %cusan_alignMask316 = xor i64 %cusan_alignMask315, -1, !dbg !230
  %cusan_alignedPtrInt317 = and i64 %cusan_rawPtrInt301, %cusan_alignMask316, !dbg !230
  %cusan_alignedPtr318 = inttoptr i64 %cusan_alignedPtrInt317 to ptr, !dbg !230
  %cusan_exactSize319 = load i64, ptr %cusan_alignedPtr318, align 8, !dbg !230
  %cusan_bound320 = add i64 %cusan_rawPtrInt301, 4, !dbg !230
  %cusan_sizeBound321 = add i64 %cusan_alignedPtrInt317, %cusan_exactSize319, !dbg !230
  %cusan_isInvalid322 = icmp ugt i64 %cusan_bound320, %cusan_sizeBound321, !dbg !230
  %cusan_accessOff323 = sub i64 %cusan_rawPtrInt301, %cusan_alignedPtrInt317, !dbg !230
  %cusan_isInvalidLeft324 = icmp slt i64 %cusan_accessOff323, 8, !dbg !230
  %cusan_isInvalid325 = or i1 %cusan_isInvalid322, %cusan_isInvalidLeft324, !dbg !230
  %cusan_isInvalidFinal326 = or i1 %cusan_isInvalid325, %cusan_isInvalidPtr300, !dbg !230
  %cusan_isInvalidOrEpoch327 = or i1 %cusan_isInvalidFinal326, %cusan_isEpochInvalidOrPtr311, !dbg !230
  br i1 %cusan_isInvalidOrEpoch327, label %cusan_warn328, label %mem.cont329, !dbg !230, !prof !19

mem.cont329:                                      ; preds = %cusan_warn328, %70
  %77 = load float, ptr %cusan_rawPtr302, align 4, !dbg !230, !tbaa !40, !cusan_instrumented !14
  %cusan_lowerV330 = ptrtoint ptr %65 to i64, !dbg !231
  %78 = add i64 %cusan_lowerV330, 4, !dbg !231
  %cusan_isInvalidRight331 = icmp ugt i64 %78, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE6east_c to ptr) to i64), i64 1024), !dbg !231
  %cusan_accessOff332 = sub i64 %cusan_lowerV330, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE6east_c to ptr) to i64), !dbg !231
  %cusan_isInvalidLeft333 = icmp slt i64 %cusan_accessOff332, 0, !dbg !231
  %cusan_isInvalid334 = or i1 %cusan_isInvalidRight331, %cusan_isInvalidLeft333, !dbg !231
  br i1 %cusan_isInvalid334, label %cusan_warn335, label %mem.cont336, !dbg !231, !prof !19

mem.cont336:                                      ; preds = %cusan_warn335, %mem.cont329
  store float %77, ptr %65, align 4, !dbg !231, !tbaa !40
  br label %79, !dbg !232

79:                                               ; preds = %mem.cont336, %mem.cont298
  tail call void @llvm.nvvm.barrier0(), !dbg !233
  %80 = getelementptr inbounds float, ptr %5, i64 %36, !dbg !234
  %cusan_origPtrInt83 = ptrtoint ptr %5 to i64, !dbg !234
  %cusan_gepPtrInt84 = ptrtoint ptr %80 to i64, !dbg !234
  %cusan_isLocalShifted85 = lshr i64 %cusan_origPtrInt83, 48, !dbg !234
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !234
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !234
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !234
  %cusan_tagPart89 = lshr i64 %cusan_origPtrInt83, %cusan_dynOff88, !dbg !234
  %cusan_tag90 = and i64 %cusan_tagPart89, 63, !dbg !234
  %cusan_shiftBaseSize91 = add i64 %cusan_tag90, 3, !dbg !234
  %cusan_leastBits92 = xor i64 %cusan_origPtrInt83, %cusan_gepPtrInt84, !dbg !234
  %cusan_isInvalid93 = lshr i64 %cusan_leastBits92, %cusan_shiftBaseSize91, !dbg !234
  %cusan_isInvalidCmp94 = icmp ugt i64 %cusan_isInvalid93, 0, !dbg !234
  %cusan_isInvalidZExt95 = zext i1 %cusan_isInvalidCmp94 to i64, !dbg !234
  %cusan_isInvalidShifted96 = shl i64 %cusan_isInvalidZExt95, 63, !dbg !234
  %cusan_newGEPInt97 = or i64 %cusan_gepPtrInt84, %cusan_isInvalidShifted96, !dbg !234
  %cusan_newGEP98 = inttoptr i64 %cusan_newGEPInt97 to ptr, !dbg !234
  %cusan_ptrInt337 = ptrtoint ptr %cusan_newGEP98 to i64, !dbg !234
  %cusan_isInvalidPtr338 = icmp uge i64 %cusan_ptrInt337, -9223372036854775808, !dbg !234
  %cusan_rawPtrInt339 = and i64 %cusan_ptrInt337, -1152640029630136321, !dbg !234
  %cusan_rawPtr340 = inttoptr i64 %cusan_rawPtrInt339 to ptr, !dbg !234
  %cusan_isLocalShifted341 = lshr i64 %cusan_ptrInt337, 48, !dbg !234
  %cusan_isLocal342 = and i64 %cusan_isLocalShifted341, 1, !dbg !234
  %cusan_dynOff343 = mul i64 %cusan_isLocal342, 8, !dbg !234
  %cusan_dynOff344 = add i64 %cusan_dynOff343, 41, !dbg !234
  %cusan_ptrEpoch345 = lshr i64 %cusan_ptrInt337, 54, !dbg !234
  %cusan_ptrEpochCast346 = trunc i64 %cusan_ptrEpoch345 to i8, !dbg !234
  %cusan_isEpochInvalid347 = icmp ugt i8 %cusan_ptrEpochCast346, %cusan_epochRem, !dbg !234
  %cusan_isLocali1348 = trunc i64 %cusan_isLocal342 to i1, !dbg !234
  %cusan_isEpochInvalidOrPtr349 = and i1 %cusan_isEpochInvalid347, %cusan_isLocali1348, !dbg !234
  %cusan_tagPart350 = lshr i64 %cusan_ptrInt337, %cusan_dynOff344, !dbg !234
  %cusan_tag351 = and i64 %cusan_tagPart350, 63, !dbg !234
  %cusan_alignMask352 = shl i64 8, %cusan_tag351, !dbg !234
  %cusan_alignMask353 = sub i64 %cusan_alignMask352, 1, !dbg !234
  %cusan_alignMask354 = xor i64 %cusan_alignMask353, -1, !dbg !234
  %cusan_alignedPtrInt355 = and i64 %cusan_rawPtrInt339, %cusan_alignMask354, !dbg !234
  %cusan_alignedPtr356 = inttoptr i64 %cusan_alignedPtrInt355 to ptr, !dbg !234
  %cusan_exactSize357 = load i64, ptr %cusan_alignedPtr356, align 8, !dbg !234
  %cusan_bound358 = add i64 %cusan_rawPtrInt339, 4, !dbg !234
  %cusan_sizeBound359 = add i64 %cusan_alignedPtrInt355, %cusan_exactSize357, !dbg !234
  %cusan_isInvalid360 = icmp ugt i64 %cusan_bound358, %cusan_sizeBound359, !dbg !234
  %cusan_accessOff361 = sub i64 %cusan_rawPtrInt339, %cusan_alignedPtrInt355, !dbg !234
  %cusan_isInvalidLeft362 = icmp slt i64 %cusan_accessOff361, 8, !dbg !234
  %cusan_isInvalid363 = or i1 %cusan_isInvalid360, %cusan_isInvalidLeft362, !dbg !234
  %cusan_isInvalidFinal364 = or i1 %cusan_isInvalid363, %cusan_isInvalidPtr338, !dbg !234
  %cusan_isInvalidOrEpoch365 = or i1 %cusan_isInvalidFinal364, %cusan_isEpochInvalidOrPtr349, !dbg !234
  br i1 %cusan_isInvalidOrEpoch365, label %cusan_warn366, label %mem.cont367, !dbg !234, !prof !19

mem.cont367:                                      ; preds = %cusan_warn366, %79
  %81 = load float, ptr %cusan_rawPtr340, align 4, !dbg !234, !tbaa !40, !cusan_instrumented !14
  %82 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr), i64 0, i64 %39, i64 %40, !dbg !235
  %cusan_lowerV368 = ptrtoint ptr %82 to i64, !dbg !236
  %83 = add i64 %cusan_lowerV368, 4, !dbg !236
  %cusan_isInvalidRight369 = icmp ugt i64 %83, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr) to i64), i64 1024), !dbg !236
  %cusan_accessOff370 = sub i64 %cusan_lowerV368, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr) to i64), !dbg !236
  %cusan_isInvalidLeft371 = icmp slt i64 %cusan_accessOff370, 0, !dbg !236
  %cusan_isInvalid372 = or i1 %cusan_isInvalidRight369, %cusan_isInvalidLeft371, !dbg !236
  br i1 %cusan_isInvalid372, label %cusan_warn373, label %mem.cont374, !dbg !236, !prof !19

mem.cont374:                                      ; preds = %cusan_warn373, %mem.cont367
  store float %81, ptr %82, align 4, !dbg !236, !tbaa !40
  tail call void @llvm.nvvm.barrier0(), !dbg !237
  %cusan_lowerV375 = ptrtoint ptr %82 to i64, !dbg !238
  %84 = add i64 %cusan_lowerV375, 4, !dbg !238
  %cusan_isInvalidRight376 = icmp ugt i64 %84, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr) to i64), i64 1024), !dbg !238
  %cusan_accessOff377 = sub i64 %cusan_lowerV375, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr) to i64), !dbg !238
  %cusan_isInvalidLeft378 = icmp slt i64 %cusan_accessOff377, 0, !dbg !238
  %cusan_isInvalid379 = or i1 %cusan_isInvalidRight376, %cusan_isInvalidLeft378, !dbg !238
  br i1 %cusan_isInvalid379, label %cusan_warn380, label %mem.cont381, !dbg !238, !prof !19

mem.cont381:                                      ; preds = %cusan_warn380, %mem.cont374
  %85 = load float, ptr %82, align 4, !dbg !238, !tbaa !40
  %86 = icmp eq i32 %26, 15, !dbg !239
  %87 = icmp eq i32 %25, 15
  %88 = and i1 %86, %87, !dbg !240
  br i1 %88, label %106, label %89, !dbg !240

89:                                               ; preds = %mem.cont381
  br i1 %87, label %90, label %94, !dbg !241

90:                                               ; preds = %89
  %91 = add nuw nsw i32 %26, 1, !dbg !242
  %92 = zext nneg i32 %91 to i64, !dbg !243
  %93 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr), i64 0, i64 %92, i64 %40, !dbg !243
  br label %106, !dbg !244

94:                                               ; preds = %89
  br i1 %86, label %95, label %99, !dbg !245

95:                                               ; preds = %94
  %96 = add nuw nsw i32 %25, 1, !dbg !246
  %97 = zext nneg i32 %96 to i64, !dbg !247
  %98 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr), i64 0, i64 %39, i64 %97, !dbg !247
  br label %106, !dbg !248

99:                                               ; preds = %94
  %100 = add nuw nsw i32 %26, 1, !dbg !249
  %101 = zext nneg i32 %100 to i64, !dbg !250
  %102 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr), i64 0, i64 %101, i64 %40, !dbg !250
  %103 = add nuw nsw i32 %25, 1, !dbg !251
  %104 = zext nneg i32 %103 to i64, !dbg !252
  %105 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr), i64 0, i64 %39, i64 %104, !dbg !252
  br label %106

106:                                              ; preds = %99, %95, %90, %mem.cont381
  %107 = phi ptr [ %93, %90 ], [ %46, %95 ], [ %102, %99 ], [ %46, %mem.cont381 ]
  %108 = phi ptr [ %65, %90 ], [ %98, %95 ], [ %105, %99 ], [ %65, %mem.cont381 ]
  %cusan_ptrInt382 = ptrtoint ptr %108 to i64, !dbg !253
  %cusan_isInvalidPtr383 = icmp uge i64 %cusan_ptrInt382, -9223372036854775808, !dbg !253
  %cusan_rawPtrInt384 = and i64 %cusan_ptrInt382, -1152640029630136321, !dbg !253
  %cusan_rawPtr385 = inttoptr i64 %cusan_rawPtrInt384 to ptr, !dbg !253
  %cusan_isLocalShifted386 = lshr i64 %cusan_ptrInt382, 48, !dbg !253
  %cusan_isLocal387 = and i64 %cusan_isLocalShifted386, 1, !dbg !253
  %cusan_dynOff388 = mul i64 %cusan_isLocal387, 8, !dbg !253
  %cusan_dynOff389 = add i64 %cusan_dynOff388, 41, !dbg !253
  %cusan_ptrEpoch390 = lshr i64 %cusan_ptrInt382, 54, !dbg !253
  %cusan_ptrEpochCast391 = trunc i64 %cusan_ptrEpoch390 to i8, !dbg !253
  %cusan_isEpochInvalid392 = icmp ugt i8 %cusan_ptrEpochCast391, %cusan_epochRem, !dbg !253
  %cusan_isLocali1393 = trunc i64 %cusan_isLocal387 to i1, !dbg !253
  %cusan_isEpochInvalidOrPtr394 = and i1 %cusan_isEpochInvalid392, %cusan_isLocali1393, !dbg !253
  %cusan_tagPart395 = lshr i64 %cusan_ptrInt382, %cusan_dynOff389, !dbg !253
  %cusan_tag396 = and i64 %cusan_tagPart395, 63, !dbg !253
  %cusan_alignMask397 = shl i64 8, %cusan_tag396, !dbg !253
  %cusan_alignMask398 = sub i64 %cusan_alignMask397, 1, !dbg !253
  %cusan_alignMask399 = xor i64 %cusan_alignMask398, -1, !dbg !253
  %cusan_alignedPtrInt400 = and i64 %cusan_rawPtrInt384, %cusan_alignMask399, !dbg !253
  %cusan_alignedPtr401 = inttoptr i64 %cusan_alignedPtrInt400 to ptr, !dbg !253
  %cusan_exactSize402 = load i64, ptr %cusan_alignedPtr401, align 8, !dbg !253
  %cusan_bound403 = add i64 %cusan_rawPtrInt384, 4, !dbg !253
  %cusan_sizeBound404 = add i64 %cusan_alignedPtrInt400, %cusan_exactSize402, !dbg !253
  %cusan_isInvalid405 = icmp ugt i64 %cusan_bound403, %cusan_sizeBound404, !dbg !253
  %cusan_accessOff406 = sub i64 %cusan_rawPtrInt384, %cusan_alignedPtrInt400, !dbg !253
  %cusan_isInvalidLeft407 = icmp slt i64 %cusan_accessOff406, 8, !dbg !253
  %cusan_isInvalid408 = or i1 %cusan_isInvalid405, %cusan_isInvalidLeft407, !dbg !253
  %cusan_isInvalidFinal409 = or i1 %cusan_isInvalid408, %cusan_isInvalidPtr383, !dbg !253
  %cusan_isInvalidOrEpoch410 = or i1 %cusan_isInvalidFinal409, %cusan_isEpochInvalidOrPtr394, !dbg !253
  br i1 %cusan_isInvalidOrEpoch410, label %cusan_warn411, label %mem.cont412, !dbg !253, !prof !19

mem.cont412:                                      ; preds = %cusan_warn411, %106
  %109 = load float, ptr %cusan_rawPtr385, align 4, !dbg !253, !tbaa !40, !cusan_instrumented !14
  %cusan_ptrInt413 = ptrtoint ptr %107 to i64, !dbg !253
  %cusan_isInvalidPtr414 = icmp uge i64 %cusan_ptrInt413, -9223372036854775808, !dbg !253
  %cusan_rawPtrInt415 = and i64 %cusan_ptrInt413, -1152640029630136321, !dbg !253
  %cusan_rawPtr416 = inttoptr i64 %cusan_rawPtrInt415 to ptr, !dbg !253
  %cusan_isLocalShifted417 = lshr i64 %cusan_ptrInt413, 48, !dbg !253
  %cusan_isLocal418 = and i64 %cusan_isLocalShifted417, 1, !dbg !253
  %cusan_dynOff419 = mul i64 %cusan_isLocal418, 8, !dbg !253
  %cusan_dynOff420 = add i64 %cusan_dynOff419, 41, !dbg !253
  %cusan_ptrEpoch421 = lshr i64 %cusan_ptrInt413, 54, !dbg !253
  %cusan_ptrEpochCast422 = trunc i64 %cusan_ptrEpoch421 to i8, !dbg !253
  %cusan_isEpochInvalid423 = icmp ugt i8 %cusan_ptrEpochCast422, %cusan_epochRem, !dbg !253
  %cusan_isLocali1424 = trunc i64 %cusan_isLocal418 to i1, !dbg !253
  %cusan_isEpochInvalidOrPtr425 = and i1 %cusan_isEpochInvalid423, %cusan_isLocali1424, !dbg !253
  %cusan_tagPart426 = lshr i64 %cusan_ptrInt413, %cusan_dynOff420, !dbg !253
  %cusan_tag427 = and i64 %cusan_tagPart426, 63, !dbg !253
  %cusan_alignMask428 = shl i64 8, %cusan_tag427, !dbg !253
  %cusan_alignMask429 = sub i64 %cusan_alignMask428, 1, !dbg !253
  %cusan_alignMask430 = xor i64 %cusan_alignMask429, -1, !dbg !253
  %cusan_alignedPtrInt431 = and i64 %cusan_rawPtrInt415, %cusan_alignMask430, !dbg !253
  %cusan_alignedPtr432 = inttoptr i64 %cusan_alignedPtrInt431 to ptr, !dbg !253
  %cusan_exactSize433 = load i64, ptr %cusan_alignedPtr432, align 8, !dbg !253
  %cusan_bound434 = add i64 %cusan_rawPtrInt415, 4, !dbg !253
  %cusan_sizeBound435 = add i64 %cusan_alignedPtrInt431, %cusan_exactSize433, !dbg !253
  %cusan_isInvalid436 = icmp ugt i64 %cusan_bound434, %cusan_sizeBound435, !dbg !253
  %cusan_accessOff437 = sub i64 %cusan_rawPtrInt415, %cusan_alignedPtrInt431, !dbg !253
  %cusan_isInvalidLeft438 = icmp slt i64 %cusan_accessOff437, 8, !dbg !253
  %cusan_isInvalid439 = or i1 %cusan_isInvalid436, %cusan_isInvalidLeft438, !dbg !253
  %cusan_isInvalidFinal440 = or i1 %cusan_isInvalid439, %cusan_isInvalidPtr414, !dbg !253
  %cusan_isInvalidOrEpoch441 = or i1 %cusan_isInvalidFinal440, %cusan_isEpochInvalidOrPtr425, !dbg !253
  br i1 %cusan_isInvalidOrEpoch441, label %cusan_warn442, label %mem.cont443, !dbg !253, !prof !19

mem.cont443:                                      ; preds = %cusan_warn442, %mem.cont412
  %110 = load float, ptr %cusan_rawPtr416, align 4, !dbg !253, !tbaa !40, !cusan_instrumented !14
  %111 = getelementptr inbounds float, ptr %2, i64 %36, !dbg !254
  %cusan_origPtrInt99 = ptrtoint ptr %2 to i64, !dbg !254
  %cusan_gepPtrInt100 = ptrtoint ptr %111 to i64, !dbg !254
  %cusan_isLocalShifted101 = lshr i64 %cusan_origPtrInt99, 48, !dbg !254
  %cusan_isLocal102 = and i64 %cusan_isLocalShifted101, 1, !dbg !254
  %cusan_dynOff103 = mul i64 %cusan_isLocal102, 8, !dbg !254
  %cusan_dynOff104 = add i64 %cusan_dynOff103, 41, !dbg !254
  %cusan_tagPart105 = lshr i64 %cusan_origPtrInt99, %cusan_dynOff104, !dbg !254
  %cusan_tag106 = and i64 %cusan_tagPart105, 63, !dbg !254
  %cusan_shiftBaseSize107 = add i64 %cusan_tag106, 3, !dbg !254
  %cusan_leastBits108 = xor i64 %cusan_origPtrInt99, %cusan_gepPtrInt100, !dbg !254
  %cusan_isInvalid109 = lshr i64 %cusan_leastBits108, %cusan_shiftBaseSize107, !dbg !254
  %cusan_isInvalidCmp110 = icmp ugt i64 %cusan_isInvalid109, 0, !dbg !254
  %cusan_isInvalidZExt111 = zext i1 %cusan_isInvalidCmp110 to i64, !dbg !254
  %cusan_isInvalidShifted112 = shl i64 %cusan_isInvalidZExt111, 63, !dbg !254
  %cusan_newGEPInt113 = or i64 %cusan_gepPtrInt100, %cusan_isInvalidShifted112, !dbg !254
  %cusan_newGEP114 = inttoptr i64 %cusan_newGEPInt113 to ptr, !dbg !254
  %cusan_ptrInt444 = ptrtoint ptr %cusan_newGEP114 to i64, !dbg !254
  %cusan_isInvalidPtr445 = icmp uge i64 %cusan_ptrInt444, -9223372036854775808, !dbg !254
  %cusan_rawPtrInt446 = and i64 %cusan_ptrInt444, -1152640029630136321, !dbg !254
  %cusan_rawPtr447 = inttoptr i64 %cusan_rawPtrInt446 to ptr, !dbg !254
  %cusan_isLocalShifted448 = lshr i64 %cusan_ptrInt444, 48, !dbg !254
  %cusan_isLocal449 = and i64 %cusan_isLocalShifted448, 1, !dbg !254
  %cusan_dynOff450 = mul i64 %cusan_isLocal449, 8, !dbg !254
  %cusan_dynOff451 = add i64 %cusan_dynOff450, 41, !dbg !254
  %cusan_ptrEpoch452 = lshr i64 %cusan_ptrInt444, 54, !dbg !254
  %cusan_ptrEpochCast453 = trunc i64 %cusan_ptrEpoch452 to i8, !dbg !254
  %cusan_isEpochInvalid454 = icmp ugt i8 %cusan_ptrEpochCast453, %cusan_epochRem, !dbg !254
  %cusan_isLocali1455 = trunc i64 %cusan_isLocal449 to i1, !dbg !254
  %cusan_isEpochInvalidOrPtr456 = and i1 %cusan_isEpochInvalid454, %cusan_isLocali1455, !dbg !254
  %cusan_tagPart457 = lshr i64 %cusan_ptrInt444, %cusan_dynOff451, !dbg !254
  %cusan_tag458 = and i64 %cusan_tagPart457, 63, !dbg !254
  %cusan_alignMask459 = shl i64 8, %cusan_tag458, !dbg !254
  %cusan_alignMask460 = sub i64 %cusan_alignMask459, 1, !dbg !254
  %cusan_alignMask461 = xor i64 %cusan_alignMask460, -1, !dbg !254
  %cusan_alignedPtrInt462 = and i64 %cusan_rawPtrInt446, %cusan_alignMask461, !dbg !254
  %cusan_alignedPtr463 = inttoptr i64 %cusan_alignedPtrInt462 to ptr, !dbg !254
  %cusan_exactSize464 = load i64, ptr %cusan_alignedPtr463, align 8, !dbg !254
  %cusan_bound465 = add i64 %cusan_rawPtrInt446, 4, !dbg !254
  %cusan_sizeBound466 = add i64 %cusan_alignedPtrInt462, %cusan_exactSize464, !dbg !254
  %cusan_isInvalid467 = icmp ugt i64 %cusan_bound465, %cusan_sizeBound466, !dbg !254
  %cusan_accessOff468 = sub i64 %cusan_rawPtrInt446, %cusan_alignedPtrInt462, !dbg !254
  %cusan_isInvalidLeft469 = icmp slt i64 %cusan_accessOff468, 8, !dbg !254
  %cusan_isInvalid470 = or i1 %cusan_isInvalid467, %cusan_isInvalidLeft469, !dbg !254
  %cusan_isInvalidFinal471 = or i1 %cusan_isInvalid470, %cusan_isInvalidPtr445, !dbg !254
  %cusan_isInvalidOrEpoch472 = or i1 %cusan_isInvalidFinal471, %cusan_isEpochInvalidOrPtr456, !dbg !254
  br i1 %cusan_isInvalidOrEpoch472, label %cusan_warn473, label %mem.cont474, !dbg !254, !prof !19

mem.cont474:                                      ; preds = %cusan_warn473, %mem.cont443
  %112 = load float, ptr %cusan_rawPtr447, align 4, !dbg !254, !tbaa !40, !cusan_instrumented !14
  %113 = fmul contract float %85, %112, !dbg !255
  %114 = getelementptr inbounds float, ptr %3, i64 %36, !dbg !256
  %cusan_origPtrInt115 = ptrtoint ptr %3 to i64, !dbg !256
  %cusan_gepPtrInt116 = ptrtoint ptr %114 to i64, !dbg !256
  %cusan_isLocalShifted117 = lshr i64 %cusan_origPtrInt115, 48, !dbg !256
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !256
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !256
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !256
  %cusan_tagPart121 = lshr i64 %cusan_origPtrInt115, %cusan_dynOff120, !dbg !256
  %cusan_tag122 = and i64 %cusan_tagPart121, 63, !dbg !256
  %cusan_shiftBaseSize123 = add i64 %cusan_tag122, 3, !dbg !256
  %cusan_leastBits124 = xor i64 %cusan_origPtrInt115, %cusan_gepPtrInt116, !dbg !256
  %cusan_isInvalid125 = lshr i64 %cusan_leastBits124, %cusan_shiftBaseSize123, !dbg !256
  %cusan_isInvalidCmp126 = icmp ugt i64 %cusan_isInvalid125, 0, !dbg !256
  %cusan_isInvalidZExt127 = zext i1 %cusan_isInvalidCmp126 to i64, !dbg !256
  %cusan_isInvalidShifted128 = shl i64 %cusan_isInvalidZExt127, 63, !dbg !256
  %cusan_newGEPInt129 = or i64 %cusan_gepPtrInt116, %cusan_isInvalidShifted128, !dbg !256
  %cusan_newGEP130 = inttoptr i64 %cusan_newGEPInt129 to ptr, !dbg !256
  %cusan_ptrInt475 = ptrtoint ptr %cusan_newGEP130 to i64, !dbg !256
  %cusan_isInvalidPtr476 = icmp uge i64 %cusan_ptrInt475, -9223372036854775808, !dbg !256
  %cusan_rawPtrInt477 = and i64 %cusan_ptrInt475, -1152640029630136321, !dbg !256
  %cusan_rawPtr478 = inttoptr i64 %cusan_rawPtrInt477 to ptr, !dbg !256
  %cusan_isLocalShifted479 = lshr i64 %cusan_ptrInt475, 48, !dbg !256
  %cusan_isLocal480 = and i64 %cusan_isLocalShifted479, 1, !dbg !256
  %cusan_dynOff481 = mul i64 %cusan_isLocal480, 8, !dbg !256
  %cusan_dynOff482 = add i64 %cusan_dynOff481, 41, !dbg !256
  %cusan_ptrEpoch483 = lshr i64 %cusan_ptrInt475, 54, !dbg !256
  %cusan_ptrEpochCast484 = trunc i64 %cusan_ptrEpoch483 to i8, !dbg !256
  %cusan_isEpochInvalid485 = icmp ugt i8 %cusan_ptrEpochCast484, %cusan_epochRem, !dbg !256
  %cusan_isLocali1486 = trunc i64 %cusan_isLocal480 to i1, !dbg !256
  %cusan_isEpochInvalidOrPtr487 = and i1 %cusan_isEpochInvalid485, %cusan_isLocali1486, !dbg !256
  %cusan_tagPart488 = lshr i64 %cusan_ptrInt475, %cusan_dynOff482, !dbg !256
  %cusan_tag489 = and i64 %cusan_tagPart488, 63, !dbg !256
  %cusan_alignMask490 = shl i64 8, %cusan_tag489, !dbg !256
  %cusan_alignMask491 = sub i64 %cusan_alignMask490, 1, !dbg !256
  %cusan_alignMask492 = xor i64 %cusan_alignMask491, -1, !dbg !256
  %cusan_alignedPtrInt493 = and i64 %cusan_rawPtrInt477, %cusan_alignMask492, !dbg !256
  %cusan_alignedPtr494 = inttoptr i64 %cusan_alignedPtrInt493 to ptr, !dbg !256
  %cusan_exactSize495 = load i64, ptr %cusan_alignedPtr494, align 8, !dbg !256
  %cusan_bound496 = add i64 %cusan_rawPtrInt477, 4, !dbg !256
  %cusan_sizeBound497 = add i64 %cusan_alignedPtrInt493, %cusan_exactSize495, !dbg !256
  %cusan_isInvalid498 = icmp ugt i64 %cusan_bound496, %cusan_sizeBound497, !dbg !256
  %cusan_accessOff499 = sub i64 %cusan_rawPtrInt477, %cusan_alignedPtrInt493, !dbg !256
  %cusan_isInvalidLeft500 = icmp slt i64 %cusan_accessOff499, 8, !dbg !256
  %cusan_isInvalid501 = or i1 %cusan_isInvalid498, %cusan_isInvalidLeft500, !dbg !256
  %cusan_isInvalidFinal502 = or i1 %cusan_isInvalid501, %cusan_isInvalidPtr476, !dbg !256
  %cusan_isInvalidOrEpoch503 = or i1 %cusan_isInvalidFinal502, %cusan_isEpochInvalidOrPtr487, !dbg !256
  br i1 %cusan_isInvalidOrEpoch503, label %cusan_warn504, label %mem.cont505, !dbg !256, !prof !19

mem.cont505:                                      ; preds = %cusan_warn504, %mem.cont474
  %115 = load float, ptr %cusan_rawPtr478, align 4, !dbg !256, !tbaa !40, !cusan_instrumented !14
  %116 = fmul contract float %110, %115, !dbg !257
  %117 = fadd contract float %113, %116, !dbg !258
  %118 = getelementptr inbounds float, ptr %1, i64 %36, !dbg !259
  %cusan_origPtrInt131 = ptrtoint ptr %1 to i64, !dbg !259
  %cusan_gepPtrInt132 = ptrtoint ptr %118 to i64, !dbg !259
  %cusan_isLocalShifted133 = lshr i64 %cusan_origPtrInt131, 48, !dbg !259
  %cusan_isLocal134 = and i64 %cusan_isLocalShifted133, 1, !dbg !259
  %cusan_dynOff135 = mul i64 %cusan_isLocal134, 8, !dbg !259
  %cusan_dynOff136 = add i64 %cusan_dynOff135, 41, !dbg !259
  %cusan_tagPart137 = lshr i64 %cusan_origPtrInt131, %cusan_dynOff136, !dbg !259
  %cusan_tag138 = and i64 %cusan_tagPart137, 63, !dbg !259
  %cusan_shiftBaseSize139 = add i64 %cusan_tag138, 3, !dbg !259
  %cusan_leastBits140 = xor i64 %cusan_origPtrInt131, %cusan_gepPtrInt132, !dbg !259
  %cusan_isInvalid141 = lshr i64 %cusan_leastBits140, %cusan_shiftBaseSize139, !dbg !259
  %cusan_isInvalidCmp142 = icmp ugt i64 %cusan_isInvalid141, 0, !dbg !259
  %cusan_isInvalidZExt143 = zext i1 %cusan_isInvalidCmp142 to i64, !dbg !259
  %cusan_isInvalidShifted144 = shl i64 %cusan_isInvalidZExt143, 63, !dbg !259
  %cusan_newGEPInt145 = or i64 %cusan_gepPtrInt132, %cusan_isInvalidShifted144, !dbg !259
  %cusan_newGEP146 = inttoptr i64 %cusan_newGEPInt145 to ptr, !dbg !259
  %cusan_ptrInt506 = ptrtoint ptr %cusan_newGEP146 to i64, !dbg !259
  %cusan_isInvalidPtr507 = icmp uge i64 %cusan_ptrInt506, -9223372036854775808, !dbg !259
  %cusan_rawPtrInt508 = and i64 %cusan_ptrInt506, -1152640029630136321, !dbg !259
  %cusan_rawPtr509 = inttoptr i64 %cusan_rawPtrInt508 to ptr, !dbg !259
  %cusan_isLocalShifted510 = lshr i64 %cusan_ptrInt506, 48, !dbg !259
  %cusan_isLocal511 = and i64 %cusan_isLocalShifted510, 1, !dbg !259
  %cusan_dynOff512 = mul i64 %cusan_isLocal511, 8, !dbg !259
  %cusan_dynOff513 = add i64 %cusan_dynOff512, 41, !dbg !259
  %cusan_ptrEpoch514 = lshr i64 %cusan_ptrInt506, 54, !dbg !259
  %cusan_ptrEpochCast515 = trunc i64 %cusan_ptrEpoch514 to i8, !dbg !259
  %cusan_isEpochInvalid516 = icmp ugt i8 %cusan_ptrEpochCast515, %cusan_epochRem, !dbg !259
  %cusan_isLocali1517 = trunc i64 %cusan_isLocal511 to i1, !dbg !259
  %cusan_isEpochInvalidOrPtr518 = and i1 %cusan_isEpochInvalid516, %cusan_isLocali1517, !dbg !259
  %cusan_tagPart519 = lshr i64 %cusan_ptrInt506, %cusan_dynOff513, !dbg !259
  %cusan_tag520 = and i64 %cusan_tagPart519, 63, !dbg !259
  %cusan_alignMask521 = shl i64 8, %cusan_tag520, !dbg !259
  %cusan_alignMask522 = sub i64 %cusan_alignMask521, 1, !dbg !259
  %cusan_alignMask523 = xor i64 %cusan_alignMask522, -1, !dbg !259
  %cusan_alignedPtrInt524 = and i64 %cusan_rawPtrInt508, %cusan_alignMask523, !dbg !259
  %cusan_alignedPtr525 = inttoptr i64 %cusan_alignedPtrInt524 to ptr, !dbg !259
  %cusan_exactSize526 = load i64, ptr %cusan_alignedPtr525, align 8, !dbg !259
  %cusan_bound527 = add i64 %cusan_rawPtrInt508, 4, !dbg !259
  %cusan_sizeBound528 = add i64 %cusan_alignedPtrInt524, %cusan_exactSize526, !dbg !259
  %cusan_isInvalid529 = icmp ugt i64 %cusan_bound527, %cusan_sizeBound528, !dbg !259
  %cusan_accessOff530 = sub i64 %cusan_rawPtrInt508, %cusan_alignedPtrInt524, !dbg !259
  %cusan_isInvalidLeft531 = icmp slt i64 %cusan_accessOff530, 8, !dbg !259
  %cusan_isInvalid532 = or i1 %cusan_isInvalid529, %cusan_isInvalidLeft531, !dbg !259
  %cusan_isInvalidFinal533 = or i1 %cusan_isInvalid532, %cusan_isInvalidPtr507, !dbg !259
  %cusan_isInvalidOrEpoch534 = or i1 %cusan_isInvalidFinal533, %cusan_isEpochInvalidOrPtr518, !dbg !259
  br i1 %cusan_isInvalidOrEpoch534, label %cusan_warn535, label %mem.cont536, !dbg !259, !prof !19

mem.cont536:                                      ; preds = %cusan_warn535, %mem.cont505
  %119 = load float, ptr %cusan_rawPtr509, align 4, !dbg !259, !tbaa !40, !cusan_instrumented !14
  %120 = fmul contract float %85, %119, !dbg !260
  %121 = fadd contract float %117, %120, !dbg !261
  %122 = getelementptr inbounds float, ptr %0, i64 %36, !dbg !262
  %cusan_origPtrInt147 = ptrtoint ptr %0 to i64, !dbg !262
  %cusan_gepPtrInt148 = ptrtoint ptr %122 to i64, !dbg !262
  %cusan_isLocalShifted149 = lshr i64 %cusan_origPtrInt147, 48, !dbg !262
  %cusan_isLocal150 = and i64 %cusan_isLocalShifted149, 1, !dbg !262
  %cusan_dynOff151 = mul i64 %cusan_isLocal150, 8, !dbg !262
  %cusan_dynOff152 = add i64 %cusan_dynOff151, 41, !dbg !262
  %cusan_tagPart153 = lshr i64 %cusan_origPtrInt147, %cusan_dynOff152, !dbg !262
  %cusan_tag154 = and i64 %cusan_tagPart153, 63, !dbg !262
  %cusan_shiftBaseSize155 = add i64 %cusan_tag154, 3, !dbg !262
  %cusan_leastBits156 = xor i64 %cusan_origPtrInt147, %cusan_gepPtrInt148, !dbg !262
  %cusan_isInvalid157 = lshr i64 %cusan_leastBits156, %cusan_shiftBaseSize155, !dbg !262
  %cusan_isInvalidCmp158 = icmp ugt i64 %cusan_isInvalid157, 0, !dbg !262
  %cusan_isInvalidZExt159 = zext i1 %cusan_isInvalidCmp158 to i64, !dbg !262
  %cusan_isInvalidShifted160 = shl i64 %cusan_isInvalidZExt159, 63, !dbg !262
  %cusan_newGEPInt161 = or i64 %cusan_gepPtrInt148, %cusan_isInvalidShifted160, !dbg !262
  %cusan_newGEP162 = inttoptr i64 %cusan_newGEPInt161 to ptr, !dbg !262
  %cusan_ptrInt537 = ptrtoint ptr %cusan_newGEP162 to i64, !dbg !262
  %cusan_isInvalidPtr538 = icmp uge i64 %cusan_ptrInt537, -9223372036854775808, !dbg !262
  %cusan_rawPtrInt539 = and i64 %cusan_ptrInt537, -1152640029630136321, !dbg !262
  %cusan_rawPtr540 = inttoptr i64 %cusan_rawPtrInt539 to ptr, !dbg !262
  %cusan_isLocalShifted541 = lshr i64 %cusan_ptrInt537, 48, !dbg !262
  %cusan_isLocal542 = and i64 %cusan_isLocalShifted541, 1, !dbg !262
  %cusan_dynOff543 = mul i64 %cusan_isLocal542, 8, !dbg !262
  %cusan_dynOff544 = add i64 %cusan_dynOff543, 41, !dbg !262
  %cusan_ptrEpoch545 = lshr i64 %cusan_ptrInt537, 54, !dbg !262
  %cusan_ptrEpochCast546 = trunc i64 %cusan_ptrEpoch545 to i8, !dbg !262
  %cusan_isEpochInvalid547 = icmp ugt i8 %cusan_ptrEpochCast546, %cusan_epochRem, !dbg !262
  %cusan_isLocali1548 = trunc i64 %cusan_isLocal542 to i1, !dbg !262
  %cusan_isEpochInvalidOrPtr549 = and i1 %cusan_isEpochInvalid547, %cusan_isLocali1548, !dbg !262
  %cusan_tagPart550 = lshr i64 %cusan_ptrInt537, %cusan_dynOff544, !dbg !262
  %cusan_tag551 = and i64 %cusan_tagPart550, 63, !dbg !262
  %cusan_alignMask552 = shl i64 8, %cusan_tag551, !dbg !262
  %cusan_alignMask553 = sub i64 %cusan_alignMask552, 1, !dbg !262
  %cusan_alignMask554 = xor i64 %cusan_alignMask553, -1, !dbg !262
  %cusan_alignedPtrInt555 = and i64 %cusan_rawPtrInt539, %cusan_alignMask554, !dbg !262
  %cusan_alignedPtr556 = inttoptr i64 %cusan_alignedPtrInt555 to ptr, !dbg !262
  %cusan_exactSize557 = load i64, ptr %cusan_alignedPtr556, align 8, !dbg !262
  %cusan_bound558 = add i64 %cusan_rawPtrInt539, 4, !dbg !262
  %cusan_sizeBound559 = add i64 %cusan_alignedPtrInt555, %cusan_exactSize557, !dbg !262
  %cusan_isInvalid560 = icmp ugt i64 %cusan_bound558, %cusan_sizeBound559, !dbg !262
  %cusan_accessOff561 = sub i64 %cusan_rawPtrInt539, %cusan_alignedPtrInt555, !dbg !262
  %cusan_isInvalidLeft562 = icmp slt i64 %cusan_accessOff561, 8, !dbg !262
  %cusan_isInvalid563 = or i1 %cusan_isInvalid560, %cusan_isInvalidLeft562, !dbg !262
  %cusan_isInvalidFinal564 = or i1 %cusan_isInvalid563, %cusan_isInvalidPtr538, !dbg !262
  %cusan_isInvalidOrEpoch565 = or i1 %cusan_isInvalidFinal564, %cusan_isEpochInvalidOrPtr549, !dbg !262
  br i1 %cusan_isInvalidOrEpoch565, label %cusan_warn566, label %mem.cont567, !dbg !262, !prof !19

mem.cont567:                                      ; preds = %cusan_warn566, %mem.cont536
  %123 = load float, ptr %cusan_rawPtr540, align 4, !dbg !262, !tbaa !40, !cusan_instrumented !14
  %124 = fmul contract float %109, %123, !dbg !263
  %125 = fadd contract float %121, %124, !dbg !264
  %cusan_lowerV568 = ptrtoint ptr %41 to i64, !dbg !265
  %126 = add i64 %cusan_lowerV568, 4, !dbg !265
  %cusan_isInvalidRight569 = icmp ugt i64 %126, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE4temp to ptr) to i64), i64 1024), !dbg !265
  %cusan_accessOff570 = sub i64 %cusan_lowerV568, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE4temp to ptr) to i64), !dbg !265
  %cusan_isInvalidLeft571 = icmp slt i64 %cusan_accessOff570, 0, !dbg !265
  %cusan_isInvalid572 = or i1 %cusan_isInvalidRight569, %cusan_isInvalidLeft571, !dbg !265
  br i1 %cusan_isInvalid572, label %cusan_warn573, label %mem.cont574, !dbg !265, !prof !19

mem.cont574:                                      ; preds = %cusan_warn573, %mem.cont567
  %127 = load float, ptr %41, align 4, !dbg !265, !tbaa !40
  %128 = fpext contract float %127 to double, !dbg !265
  %129 = fpext contract float %8 to double, !dbg !266
  %130 = fmul contract double %129, 2.500000e-01, !dbg !267
  %131 = fpext contract float %125 to double, !dbg !268
  %132 = fmul contract double %130, %131, !dbg !269
  %133 = fadd contract double %132, %128, !dbg !270
  %134 = fptrunc contract double %133 to float, !dbg !265
  %135 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE13c_cuda_result to ptr), i64 0, i64 %39, i64 %40, !dbg !271
  %cusan_lowerV575 = ptrtoint ptr %135 to i64, !dbg !272
  %136 = add i64 %cusan_lowerV575, 4, !dbg !272
  %cusan_isInvalidRight576 = icmp ugt i64 %136, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE13c_cuda_result to ptr) to i64), i64 1024), !dbg !272
  %cusan_accessOff577 = sub i64 %cusan_lowerV575, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE13c_cuda_result to ptr) to i64), !dbg !272
  %cusan_isInvalidLeft578 = icmp slt i64 %cusan_accessOff577, 0, !dbg !272
  %cusan_isInvalid579 = or i1 %cusan_isInvalidRight576, %cusan_isInvalidLeft578, !dbg !272
  br i1 %cusan_isInvalid579, label %cusan_warn580, label %mem.cont581, !dbg !272, !prof !19

mem.cont581:                                      ; preds = %cusan_warn580, %mem.cont574
  store float %134, ptr %135, align 4, !dbg !272, !tbaa !40
  tail call void @llvm.nvvm.barrier0(), !dbg !273
  %cusan_lowerV582 = ptrtoint ptr %135 to i64, !dbg !274
  %137 = add i64 %cusan_lowerV582, 4, !dbg !274
  %cusan_isInvalidRight583 = icmp ugt i64 %137, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE13c_cuda_result to ptr) to i64), i64 1024), !dbg !274
  %cusan_accessOff584 = sub i64 %cusan_lowerV582, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE13c_cuda_result to ptr) to i64), !dbg !274
  %cusan_isInvalidLeft585 = icmp slt i64 %cusan_accessOff584, 0, !dbg !274
  %cusan_isInvalid586 = or i1 %cusan_isInvalidRight583, %cusan_isInvalidLeft585, !dbg !274
  br i1 %cusan_isInvalid586, label %cusan_warn587, label %mem.cont588, !dbg !274, !prof !19

mem.cont588:                                      ; preds = %cusan_warn587, %mem.cont581
  %138 = load float, ptr %135, align 4, !dbg !274, !tbaa !40
  %cusan_ptrInt589 = ptrtoint ptr %cusan_newGEP to i64, !dbg !275
  %cusan_isInvalidPtr590 = icmp uge i64 %cusan_ptrInt589, -9223372036854775808, !dbg !275
  %cusan_rawPtrInt591 = and i64 %cusan_ptrInt589, -1152640029630136321, !dbg !275
  %cusan_rawPtr592 = inttoptr i64 %cusan_rawPtrInt591 to ptr, !dbg !275
  %cusan_isLocalShifted593 = lshr i64 %cusan_ptrInt589, 48, !dbg !275
  %cusan_isLocal594 = and i64 %cusan_isLocalShifted593, 1, !dbg !275
  %cusan_dynOff595 = mul i64 %cusan_isLocal594, 8, !dbg !275
  %cusan_dynOff596 = add i64 %cusan_dynOff595, 41, !dbg !275
  %cusan_ptrEpoch597 = lshr i64 %cusan_ptrInt589, 54, !dbg !275
  %cusan_ptrEpochCast598 = trunc i64 %cusan_ptrEpoch597 to i8, !dbg !275
  %cusan_isEpochInvalid599 = icmp ugt i8 %cusan_ptrEpochCast598, %cusan_epochRem, !dbg !275
  %cusan_isLocali1600 = trunc i64 %cusan_isLocal594 to i1, !dbg !275
  %cusan_isEpochInvalidOrPtr601 = and i1 %cusan_isEpochInvalid599, %cusan_isLocali1600, !dbg !275
  %cusan_tagPart602 = lshr i64 %cusan_ptrInt589, %cusan_dynOff596, !dbg !275
  %cusan_tag603 = and i64 %cusan_tagPart602, 63, !dbg !275
  %cusan_alignMask604 = shl i64 8, %cusan_tag603, !dbg !275
  %cusan_alignMask605 = sub i64 %cusan_alignMask604, 1, !dbg !275
  %cusan_alignMask606 = xor i64 %cusan_alignMask605, -1, !dbg !275
  %cusan_alignedPtrInt607 = and i64 %cusan_rawPtrInt591, %cusan_alignMask606, !dbg !275
  %cusan_alignedPtr608 = inttoptr i64 %cusan_alignedPtrInt607 to ptr, !dbg !275
  %cusan_exactSize609 = load i64, ptr %cusan_alignedPtr608, align 8, !dbg !275
  %cusan_bound610 = add i64 %cusan_rawPtrInt591, 4, !dbg !275
  %cusan_sizeBound611 = add i64 %cusan_alignedPtrInt607, %cusan_exactSize609, !dbg !275
  %cusan_isInvalid612 = icmp ugt i64 %cusan_bound610, %cusan_sizeBound611, !dbg !275
  %cusan_accessOff613 = sub i64 %cusan_rawPtrInt591, %cusan_alignedPtrInt607, !dbg !275
  %cusan_isInvalidLeft614 = icmp slt i64 %cusan_accessOff613, 8, !dbg !275
  %cusan_isInvalid615 = or i1 %cusan_isInvalid612, %cusan_isInvalidLeft614, !dbg !275
  %cusan_isInvalidFinal616 = or i1 %cusan_isInvalid615, %cusan_isInvalidPtr590, !dbg !275
  %cusan_isInvalidOrEpoch617 = or i1 %cusan_isInvalidFinal616, %cusan_isEpochInvalidOrPtr601, !dbg !275
  br i1 %cusan_isInvalidOrEpoch617, label %cusan_warn618, label %mem.cont619, !dbg !275, !prof !19

mem.cont619:                                      ; preds = %cusan_warn618, %mem.cont588
  store float %138, ptr %cusan_rawPtr592, align 4, !dbg !275, !tbaa !40, !cusan_instrumented !14
  ret void, !dbg !276

cusan_warn:                                       ; preds = %10
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !191, !cusan_instrumented !14
  br label %mem.cont, !dbg !191

cusan_warn176:                                    ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !208, !cusan_instrumented !14
  br label %mem.cont177, !dbg !208

cusan_warn183:                                    ; preds = %mem.cont177
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !210, !cusan_instrumented !14
  br label %mem.cont184, !dbg !210

cusan_warn214:                                    ; preds = %mem.cont184
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !212, !cusan_instrumented !14
  br label %mem.cont215, !dbg !212

cusan_warn221:                                    ; preds = %mem.cont215
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !214, !cusan_instrumented !14
  br label %mem.cont222, !dbg !214

cusan_warn252:                                    ; preds = %51
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !219, !cusan_instrumented !14
  br label %mem.cont253, !dbg !219

cusan_warn259:                                    ; preds = %mem.cont253
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !220, !cusan_instrumented !14
  br label %mem.cont260, !dbg !220

cusan_warn290:                                    ; preds = %60
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !223, !cusan_instrumented !14
  br label %mem.cont291, !dbg !223

cusan_warn297:                                    ; preds = %mem.cont291
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !225, !cusan_instrumented !14
  br label %mem.cont298, !dbg !225

cusan_warn328:                                    ; preds = %70
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !230, !cusan_instrumented !14
  br label %mem.cont329, !dbg !230

cusan_warn335:                                    ; preds = %mem.cont329
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !231, !cusan_instrumented !14
  br label %mem.cont336, !dbg !231

cusan_warn366:                                    ; preds = %79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !234, !cusan_instrumented !14
  br label %mem.cont367, !dbg !234

cusan_warn373:                                    ; preds = %mem.cont367
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !236, !cusan_instrumented !14
  br label %mem.cont374, !dbg !236

cusan_warn380:                                    ; preds = %mem.cont374
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !238, !cusan_instrumented !14
  br label %mem.cont381, !dbg !238

cusan_warn411:                                    ; preds = %106
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !253, !cusan_instrumented !14
  br label %mem.cont412, !dbg !253

cusan_warn442:                                    ; preds = %mem.cont412
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !253, !cusan_instrumented !14
  br label %mem.cont443, !dbg !253

cusan_warn473:                                    ; preds = %mem.cont443
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !254, !cusan_instrumented !14
  br label %mem.cont474, !dbg !254

cusan_warn504:                                    ; preds = %mem.cont474
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !256, !cusan_instrumented !14
  br label %mem.cont505, !dbg !256

cusan_warn535:                                    ; preds = %mem.cont505
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !259, !cusan_instrumented !14
  br label %mem.cont536, !dbg !259

cusan_warn566:                                    ; preds = %mem.cont536
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !262, !cusan_instrumented !14
  br label %mem.cont567, !dbg !262

cusan_warn573:                                    ; preds = %mem.cont567
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !265, !cusan_instrumented !14
  br label %mem.cont574, !dbg !265

cusan_warn580:                                    ; preds = %mem.cont574
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !272, !cusan_instrumented !14
  br label %mem.cont581, !dbg !272

cusan_warn587:                                    ; preds = %mem.cont581
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !274, !cusan_instrumented !14
  br label %mem.cont588, !dbg !274

cusan_warn618:                                    ; preds = %mem.cont588
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !275, !cusan_instrumented !14
  br label %mem.cont619, !dbg !275
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #2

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
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #4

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
!7 = !DIFile(filename: "srad.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v2")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "srad_cuda_1", scope: !12, file: !12, line: 5, type: !13, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "./srad_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v2")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 19, column: 12, scope: !11)
!19 = !{!"branch_weights", i32 0, i32 1}
!20 = !DILocation(line: 67, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 67, type: !13, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 20, column: 12, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 23, column: 12, scope: !11)
!26 = !DILocation(line: 54, column: 3, scope: !27, inlinedAt: !28)
!27 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 54, type: !13, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!28 = distinct !DILocation(line: 24, column: 12, scope: !11)
!29 = !DILocation(line: 27, column: 22, scope: !11)
!30 = !DILocation(line: 27, column: 35, scope: !11)
!31 = !DILocation(line: 27, column: 53, scope: !11)
!32 = !DILocation(line: 27, column: 40, scope: !11)
!33 = !DILocation(line: 27, column: 65, scope: !11)
!34 = !DILocation(line: 27, column: 58, scope: !11)
!35 = !DILocation(line: 27, column: 70, scope: !11)
!36 = !DILocation(line: 28, column: 58, scope: !11)
!37 = !DILocation(line: 28, column: 63, scope: !11)
!38 = !DILocation(line: 29, column: 78, scope: !11)
!39 = !DILocation(line: 45, column: 19, scope: !11)
!40 = !{!41, !41, i64 0}
!41 = !{!"float", !42, i64 0}
!42 = !{!"omnipotent char", !43, i64 0}
!43 = !{!"Simple C++ TBAA"}
!44 = !DILocation(line: 45, column: 3, scope: !11)
!45 = !DILocation(line: 45, column: 17, scope: !11)
!46 = !DILocation(line: 46, column: 19, scope: !11)
!47 = !DILocation(line: 46, column: 3, scope: !11)
!48 = !DILocation(line: 46, column: 17, scope: !11)
!49 = !DILocation(line: 47, column: 11, scope: !11)
!50 = !DILocation(line: 48, column: 42, scope: !11)
!51 = !DILocation(line: 48, column: 19, scope: !11)
!52 = !DILocation(line: 48, column: 17, scope: !11)
!53 = !DILocation(line: 49, column: 3, scope: !11)
!54 = !DILocation(line: 93, column: 3, scope: !55, inlinedAt: !56)
!55 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 93, type: !13, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!56 = distinct !DILocation(line: 50, column: 19, scope: !11)
!57 = !DILocation(line: 50, column: 29, scope: !11)
!58 = !DILocation(line: 50, column: 16, scope: !11)
!59 = !DILocation(line: 51, column: 19, scope: !11)
!60 = !DILocation(line: 51, column: 17, scope: !11)
!61 = !DILocation(line: 52, column: 3, scope: !11)
!62 = !DILocation(line: 53, column: 4, scope: !11)
!63 = !DILocation(line: 55, column: 18, scope: !11)
!64 = !DILocation(line: 55, column: 3, scope: !11)
!65 = !DILocation(line: 55, column: 16, scope: !11)
!66 = !DILocation(line: 56, column: 18, scope: !11)
!67 = !DILocation(line: 56, column: 3, scope: !11)
!68 = !DILocation(line: 56, column: 16, scope: !11)
!69 = !DILocation(line: 58, column: 11, scope: !11)
!70 = !DILocation(line: 59, column: 48, scope: !11)
!71 = !DILocation(line: 59, column: 18, scope: !11)
!72 = !DILocation(line: 59, column: 16, scope: !11)
!73 = !DILocation(line: 60, column: 3, scope: !11)
!74 = !DILocation(line: 92, column: 3, scope: !75, inlinedAt: !76)
!75 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 92, type: !13, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!76 = distinct !DILocation(line: 61, column: 19, scope: !11)
!77 = !DILocation(line: 61, column: 29, scope: !11)
!78 = !DILocation(line: 61, column: 16, scope: !11)
!79 = !DILocation(line: 62, column: 18, scope: !11)
!80 = !DILocation(line: 62, column: 16, scope: !11)
!81 = !DILocation(line: 63, column: 3, scope: !11)
!82 = !DILocation(line: 65, column: 3, scope: !11)
!83 = !DILocation(line: 69, column: 23, scope: !11)
!84 = !DILocation(line: 69, column: 3, scope: !11)
!85 = !DILocation(line: 69, column: 21, scope: !11)
!86 = !DILocation(line: 71, column: 3, scope: !11)
!87 = !DILocation(line: 73, column: 9, scope: !11)
!88 = !DILocation(line: 75, column: 12, scope: !11)
!89 = !DILocation(line: 75, column: 17, scope: !11)
!90 = !DILocation(line: 77, column: 10, scope: !11)
!91 = !DILocation(line: 79, column: 10, scope: !11)
!92 = !DILocation(line: 80, column: 4, scope: !11)
!93 = !DILocation(line: 81, column: 22, scope: !11)
!94 = !DILocation(line: 83, column: 10, scope: !11)
!95 = !DILocation(line: 84, column: 10, scope: !11)
!96 = !DILocation(line: 86, column: 4, scope: !11)
!97 = !DILocation(line: 87, column: 17, scope: !11)
!98 = !DILocation(line: 87, column: 34, scope: !11)
!99 = !DILocation(line: 88, column: 7, scope: !11)
!100 = !DILocation(line: 90, column: 10, scope: !11)
!101 = !DILocation(line: 92, column: 4, scope: !11)
!102 = !DILocation(line: 93, column: 34, scope: !11)
!103 = !DILocation(line: 94, column: 7, scope: !11)
!104 = !DILocation(line: 97, column: 10, scope: !11)
!105 = !DILocation(line: 98, column: 4, scope: !11)
!106 = !DILocation(line: 100, column: 17, scope: !11)
!107 = !DILocation(line: 102, column: 10, scope: !11)
!108 = !DILocation(line: 103, column: 21, scope: !11)
!109 = !DILocation(line: 103, column: 10, scope: !11)
!110 = !DILocation(line: 104, column: 21, scope: !11)
!111 = !DILocation(line: 104, column: 10, scope: !11)
!112 = !DILocation(line: 105, column: 4, scope: !11)
!113 = !DILocation(line: 106, column: 17, scope: !11)
!114 = !DILocation(line: 107, column: 14, scope: !11)
!115 = !DILocation(line: 107, column: 7, scope: !11)
!116 = !DILocation(line: 108, column: 17, scope: !11)
!117 = !DILocation(line: 108, column: 10, scope: !11)
!118 = !DILocation(line: 109, column: 10, scope: !11)
!119 = !DILocation(line: 111, column: 4, scope: !11)
!120 = !DILocation(line: 112, column: 17, scope: !11)
!121 = !DILocation(line: 113, column: 7, scope: !11)
!122 = !DILocation(line: 115, column: 21, scope: !11)
!123 = !DILocation(line: 115, column: 10, scope: !11)
!124 = !DILocation(line: 116, column: 21, scope: !11)
!125 = !DILocation(line: 116, column: 10, scope: !11)
!126 = !DILocation(line: 117, column: 4, scope: !11)
!127 = !DILocation(line: 0, scope: !11)
!128 = !DILocation(line: 118, column: 17, scope: !11)
!129 = !DILocation(line: 122, column: 10, scope: !11)
!130 = !DILocation(line: 123, column: 4, scope: !11)
!131 = !DILocation(line: 127, column: 21, scope: !11)
!132 = !DILocation(line: 127, column: 10, scope: !11)
!133 = !DILocation(line: 128, column: 21, scope: !11)
!134 = !DILocation(line: 128, column: 10, scope: !11)
!135 = !DILocation(line: 132, column: 14, scope: !11)
!136 = !DILocation(line: 132, column: 22, scope: !11)
!137 = !DILocation(line: 132, column: 18, scope: !11)
!138 = !DILocation(line: 132, column: 30, scope: !11)
!139 = !DILocation(line: 132, column: 26, scope: !11)
!140 = !DILocation(line: 132, column: 38, scope: !11)
!141 = !DILocation(line: 132, column: 34, scope: !11)
!142 = !DILocation(line: 132, column: 50, scope: !11)
!143 = !DILocation(line: 132, column: 44, scope: !11)
!144 = !DILocation(line: 134, column: 13, scope: !11)
!145 = !DILocation(line: 134, column: 17, scope: !11)
!146 = !DILocation(line: 134, column: 21, scope: !11)
!147 = !DILocation(line: 134, column: 27, scope: !11)
!148 = !DILocation(line: 136, column: 14, scope: !11)
!149 = !DILocation(line: 136, column: 13, scope: !11)
!150 = !DILocation(line: 136, column: 34, scope: !11)
!151 = !DILocation(line: 136, column: 32, scope: !11)
!152 = !DILocation(line: 136, column: 31, scope: !11)
!153 = !DILocation(line: 136, column: 18, scope: !11)
!154 = !DILocation(line: 136, column: 9, scope: !11)
!155 = !DILocation(line: 137, column: 18, scope: !11)
!156 = !DILocation(line: 137, column: 17, scope: !11)
!157 = !DILocation(line: 137, column: 11, scope: !11)
!158 = !DILocation(line: 137, column: 9, scope: !11)
!159 = !DILocation(line: 138, column: 17, scope: !11)
!160 = !DILocation(line: 138, column: 12, scope: !11)
!161 = !DILocation(line: 141, column: 13, scope: !11)
!162 = !DILocation(line: 141, column: 34, scope: !11)
!163 = !DILocation(line: 141, column: 30, scope: !11)
!164 = !DILocation(line: 141, column: 21, scope: !11)
!165 = !DILocation(line: 142, column: 17, scope: !11)
!166 = !DILocation(line: 142, column: 16, scope: !11)
!167 = !DILocation(line: 142, column: 10, scope: !11)
!168 = !DILocation(line: 142, column: 6, scope: !11)
!169 = !DILocation(line: 145, column: 8, scope: !11)
!170 = !DILocation(line: 145, column: 13, scope: !11)
!171 = !DILocation(line: 145, column: 33, scope: !11)
!172 = !DILocation(line: 145, column: 37, scope: !11)
!173 = !DILocation(line: 146, column: 13, scope: !11)
!174 = !DILocation(line: 146, column: 39, scope: !11)
!175 = !DILocation(line: 146, column: 43, scope: !11)
!176 = !DILocation(line: 147, column: 28, scope: !11)
!177 = !DILocation(line: 149, column: 5, scope: !11)
!178 = !DILocation(line: 151, column: 21, scope: !11)
!179 = !DILocation(line: 151, column: 5, scope: !11)
!180 = !DILocation(line: 151, column: 19, scope: !11)
!181 = !DILocation(line: 152, column: 2, scope: !11)
!182 = !DILocation(line: 152, column: 13, scope: !11)
!183 = !DILocation(line: 153, column: 2, scope: !11)
!184 = !DILocation(line: 153, column: 13, scope: !11)
!185 = !DILocation(line: 154, column: 2, scope: !11)
!186 = !DILocation(line: 154, column: 13, scope: !11)
!187 = !DILocation(line: 155, column: 2, scope: !11)
!188 = !DILocation(line: 155, column: 13, scope: !11)
!189 = !DILocation(line: 157, column: 1, scope: !11)
!190 = distinct !DISubprogram(name: "srad_cuda_2", scope: !12, file: !12, line: 160, type: !13, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!191 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !192)
!192 = distinct !DILocation(line: 174, column: 11, scope: !190)
!193 = !DILocation(line: 67, column: 3, scope: !21, inlinedAt: !194)
!194 = distinct !DILocation(line: 175, column: 14, scope: !190)
!195 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !196)
!196 = distinct !DILocation(line: 178, column: 14, scope: !190)
!197 = !DILocation(line: 54, column: 3, scope: !27, inlinedAt: !198)
!198 = distinct !DILocation(line: 179, column: 14, scope: !190)
!199 = !DILocation(line: 182, column: 24, scope: !190)
!200 = !DILocation(line: 182, column: 37, scope: !190)
!201 = !DILocation(line: 182, column: 55, scope: !190)
!202 = !DILocation(line: 182, column: 42, scope: !190)
!203 = !DILocation(line: 182, column: 67, scope: !190)
!204 = !DILocation(line: 182, column: 60, scope: !190)
!205 = !DILocation(line: 182, column: 72, scope: !190)
!206 = !DILocation(line: 183, column: 57, scope: !190)
!207 = !DILocation(line: 183, column: 77, scope: !190)
!208 = !DILocation(line: 196, column: 22, scope: !190)
!209 = !DILocation(line: 196, column: 2, scope: !190)
!210 = !DILocation(line: 196, column: 20, scope: !190)
!211 = !DILocation(line: 198, column: 5, scope: !190)
!212 = !DILocation(line: 200, column: 20, scope: !190)
!213 = !DILocation(line: 200, column: 2, scope: !190)
!214 = !DILocation(line: 200, column: 18, scope: !190)
!215 = !DILocation(line: 93, column: 3, scope: !55, inlinedAt: !216)
!216 = distinct !DILocation(line: 202, column: 13, scope: !190)
!217 = !DILocation(line: 202, column: 23, scope: !190)
!218 = !DILocation(line: 202, column: 10, scope: !190)
!219 = !DILocation(line: 203, column: 20, scope: !190)
!220 = !DILocation(line: 203, column: 18, scope: !190)
!221 = !DILocation(line: 204, column: 2, scope: !190)
!222 = !DILocation(line: 205, column: 2, scope: !190)
!223 = !DILocation(line: 208, column: 19, scope: !190)
!224 = !DILocation(line: 208, column: 2, scope: !190)
!225 = !DILocation(line: 208, column: 17, scope: !190)
!226 = !DILocation(line: 92, column: 3, scope: !75, inlinedAt: !227)
!227 = distinct !DILocation(line: 210, column: 13, scope: !190)
!228 = !DILocation(line: 210, column: 23, scope: !190)
!229 = !DILocation(line: 210, column: 10, scope: !190)
!230 = !DILocation(line: 211, column: 19, scope: !190)
!231 = !DILocation(line: 211, column: 17, scope: !190)
!232 = !DILocation(line: 212, column: 2, scope: !190)
!233 = !DILocation(line: 214, column: 5, scope: !190)
!234 = !DILocation(line: 216, column: 32, scope: !190)
!235 = !DILocation(line: 216, column: 5, scope: !190)
!236 = !DILocation(line: 216, column: 30, scope: !190)
!237 = !DILocation(line: 218, column: 5, scope: !190)
!238 = !DILocation(line: 220, column: 7, scope: !190)
!239 = !DILocation(line: 222, column: 12, scope: !190)
!240 = !DILocation(line: 222, column: 29, scope: !190)
!241 = !DILocation(line: 228, column: 17, scope: !190)
!242 = !DILocation(line: 230, column: 25, scope: !190)
!243 = !DILocation(line: 230, column: 11, scope: !190)
!244 = !DILocation(line: 233, column: 4, scope: !190)
!245 = !DILocation(line: 234, column: 17, scope: !190)
!246 = !DILocation(line: 238, column: 29, scope: !190)
!247 = !DILocation(line: 238, column: 11, scope: !190)
!248 = !DILocation(line: 239, column: 4, scope: !190)
!249 = !DILocation(line: 242, column: 25, scope: !190)
!250 = !DILocation(line: 242, column: 11, scope: !190)
!251 = !DILocation(line: 244, column: 29, scope: !190)
!252 = !DILocation(line: 244, column: 11, scope: !190)
!253 = !DILocation(line: 0, scope: !190)
!254 = !DILocation(line: 248, column: 17, scope: !190)
!255 = !DILocation(line: 248, column: 15, scope: !190)
!256 = !DILocation(line: 248, column: 35, scope: !190)
!257 = !DILocation(line: 248, column: 33, scope: !190)
!258 = !DILocation(line: 248, column: 28, scope: !190)
!259 = !DILocation(line: 248, column: 53, scope: !190)
!260 = !DILocation(line: 248, column: 51, scope: !190)
!261 = !DILocation(line: 248, column: 46, scope: !190)
!262 = !DILocation(line: 248, column: 71, scope: !190)
!263 = !DILocation(line: 248, column: 69, scope: !190)
!264 = !DILocation(line: 248, column: 64, scope: !190)
!265 = !DILocation(line: 251, column: 28, scope: !190)
!266 = !DILocation(line: 251, column: 50, scope: !190)
!267 = !DILocation(line: 251, column: 48, scope: !190)
!268 = !DILocation(line: 251, column: 59, scope: !190)
!269 = !DILocation(line: 251, column: 57, scope: !190)
!270 = !DILocation(line: 251, column: 41, scope: !190)
!271 = !DILocation(line: 251, column: 4, scope: !190)
!272 = !DILocation(line: 251, column: 26, scope: !190)
!273 = !DILocation(line: 253, column: 4, scope: !190)
!274 = !DILocation(line: 255, column: 20, scope: !190)
!275 = !DILocation(line: 255, column: 18, scope: !190)
!276 = !DILocation(line: 257, column: 1, scope: !190)
