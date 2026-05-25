; ModuleID = 'hotspot.dev.ll'
source_filename = "hotspot.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ14calculate_tempiPfS_S_iiiiffffffE13power_on_cuda = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z14calculate_tempiPfS_S_iiiiffffff(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, float noundef %8, float noundef %9, float noundef %10, float noundef %11, float noundef %12, float noundef %13) local_unnamed_addr #0 !dbg !11 {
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
  %15 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %16 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %17 = add i32 %16, %15, !dbg !14
  %18 = add i32 %cusan_tid_x, %17, !dbg !14
  %19 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %20 = mul i32 %cusan_blk_z, %19, !dbg !14
  %21 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %22 = add i32 %21, %20, !dbg !14
  %23 = add i32 %cusan_blk_x, %22, !dbg !14
  %24 = mul i32 %23, %blockSize, !dbg !14
  %25 = add i32 %18, %24, !dbg !14
  %cusan_epochIdx = urem i32 %25, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %26 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %26, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid37 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid37, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %14
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %28 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !19
  %29 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !22
  %30 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !25
  %31 = fdiv contract float %12, %8, !dbg !28
  %32 = fdiv contract float 1.000000e+00, %9, !dbg !29
  %33 = fdiv contract float 1.000000e+00, %10, !dbg !30
  %34 = fdiv contract float 1.000000e+00, %11, !dbg !31
  %35 = shl nsw i32 %0, 1, !dbg !32
  %36 = sub nsw i32 16, %35, !dbg !33
  %37 = mul nsw i32 %36, %28, !dbg !34
  %38 = sub nsw i32 %37, %7, !dbg !35
  %39 = mul nsw i32 %36, %27, !dbg !36
  %40 = sub nsw i32 %39, %6, !dbg !37
  %41 = add nsw i32 %38, 15, !dbg !38
  %42 = add nsw i32 %40, 15, !dbg !39
  %43 = add nsw i32 %38, %30, !dbg !40
  %44 = add nsw i32 %40, %29, !dbg !41
  %45 = mul nsw i32 %43, %4, !dbg !42
  %46 = add nsw i32 %45, %44, !dbg !43
  %47 = icmp sgt i32 %43, -1, !dbg !44
  br i1 %47, label %48, label %66, !dbg !44

48:                                               ; preds = %mem.cont
  %49 = icmp slt i32 %43, %5, !dbg !44
  %50 = icmp sgt i32 %44, -1
  %51 = icmp slt i32 %44, %4
  %52 = and i1 %50, %51, !dbg !45
  %53 = select i1 %49, i1 %52, i1 false, !dbg !45
  br i1 %53, label %54, label %66, !dbg !45

54:                                               ; preds = %48
  %55 = zext nneg i32 %30 to i64
  %56 = zext nneg i32 %29 to i64
  %57 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE13power_on_cuda to ptr), i64 0, i64 %55, i64 %56
  %58 = sext i32 %46 to i64
  %59 = getelementptr inbounds float, ptr %1, i64 %58
  %cusan_origPtrInt = ptrtoint ptr %1 to i64
  %cusan_gepPtrInt = ptrtoint ptr %59 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff4 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff4
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %60 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %55, i64 %56
  %61 = getelementptr inbounds float, ptr %2, i64 %58
  %cusan_origPtrInt5 = ptrtoint ptr %2 to i64, !dbg !46
  %cusan_gepPtrInt6 = ptrtoint ptr %61 to i64, !dbg !46
  %cusan_isLocalShifted7 = lshr i64 %cusan_origPtrInt5, 48, !dbg !46
  %cusan_isLocal8 = and i64 %cusan_isLocalShifted7, 1, !dbg !46
  %cusan_dynOff9 = mul i64 %cusan_isLocal8, 8, !dbg !46
  %cusan_dynOff10 = add i64 %cusan_dynOff9, 41, !dbg !46
  %cusan_tagPart11 = lshr i64 %cusan_origPtrInt5, %cusan_dynOff10, !dbg !46
  %cusan_tag12 = and i64 %cusan_tagPart11, 63, !dbg !46
  %cusan_shiftBaseSize13 = add i64 %cusan_tag12, 3, !dbg !46
  %cusan_leastBits14 = xor i64 %cusan_origPtrInt5, %cusan_gepPtrInt6, !dbg !46
  %cusan_isInvalid15 = lshr i64 %cusan_leastBits14, %cusan_shiftBaseSize13, !dbg !46
  %cusan_isInvalidCmp16 = icmp ugt i64 %cusan_isInvalid15, 0, !dbg !46
  %cusan_isInvalidZExt17 = zext i1 %cusan_isInvalidCmp16 to i64, !dbg !46
  %cusan_isInvalidShifted18 = shl i64 %cusan_isInvalidZExt17, 63, !dbg !46
  %cusan_newGEPInt19 = or i64 %cusan_gepPtrInt6, %cusan_isInvalidShifted18, !dbg !46
  %cusan_newGEP20 = inttoptr i64 %cusan_newGEPInt19 to ptr, !dbg !46
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP20 to i64, !dbg !46
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !46
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !46
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !46
  %cusan_isLocalShifted38 = lshr i64 %cusan_ptrInt, 48, !dbg !46
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !46
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !46
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !46
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !46
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !46
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !46
  %cusan_isLocali1 = trunc i64 %cusan_isLocal39 to i1, !dbg !46
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !46
  %cusan_tagPart42 = lshr i64 %cusan_ptrInt, %cusan_dynOff41, !dbg !46
  %cusan_tag43 = and i64 %cusan_tagPart42, 63, !dbg !46
  %cusan_alignMask = shl i64 8, %cusan_tag43, !dbg !46
  %cusan_alignMask44 = sub i64 %cusan_alignMask, 1, !dbg !46
  %cusan_alignMask45 = xor i64 %cusan_alignMask44, -1, !dbg !46
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask45, !dbg !46
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !46
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !46
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !46
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !46
  %cusan_isInvalid46 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !46
  %cusan_accessOff47 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !46
  %cusan_isInvalidLeft48 = icmp slt i64 %cusan_accessOff47, 8, !dbg !46
  %cusan_isInvalid49 = or i1 %cusan_isInvalid46, %cusan_isInvalidLeft48, !dbg !46
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid49, %cusan_isInvalidPtr, !dbg !46
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !46
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn50, label %mem.cont51, !dbg !46, !prof !18

mem.cont51:                                       ; preds = %cusan_warn50, %54
  %62 = load float, ptr %cusan_rawPtr, align 4, !dbg !46, !tbaa !47, !cusan_instrumented !13
  %cusan_lowerV52 = ptrtoint ptr %60 to i64, !dbg !51
  %63 = add i64 %cusan_lowerV52, 4, !dbg !51
  %cusan_isInvalidRight53 = icmp ugt i64 %63, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), i64 1024), !dbg !51
  %cusan_accessOff54 = sub i64 %cusan_lowerV52, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), !dbg !51
  %cusan_isInvalidLeft55 = icmp slt i64 %cusan_accessOff54, 0, !dbg !51
  %cusan_isInvalid56 = or i1 %cusan_isInvalidRight53, %cusan_isInvalidLeft55, !dbg !51
  br i1 %cusan_isInvalid56, label %cusan_warn57, label %mem.cont58, !dbg !51, !prof !18

mem.cont58:                                       ; preds = %cusan_warn57, %mem.cont51
  store float %62, ptr %60, align 4, !dbg !51, !tbaa !47
  %cusan_ptrInt59 = ptrtoint ptr %cusan_newGEP to i64, !dbg !52
  %cusan_isInvalidPtr60 = icmp uge i64 %cusan_ptrInt59, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt61 = and i64 %cusan_ptrInt59, -1152640029630136321, !dbg !52
  %cusan_rawPtr62 = inttoptr i64 %cusan_rawPtrInt61 to ptr, !dbg !52
  %cusan_isLocalShifted63 = lshr i64 %cusan_ptrInt59, 48, !dbg !52
  %cusan_isLocal64 = and i64 %cusan_isLocalShifted63, 1, !dbg !52
  %cusan_dynOff65 = mul i64 %cusan_isLocal64, 8, !dbg !52
  %cusan_dynOff66 = add i64 %cusan_dynOff65, 41, !dbg !52
  %cusan_ptrEpoch67 = lshr i64 %cusan_ptrInt59, 54, !dbg !52
  %cusan_ptrEpochCast68 = trunc i64 %cusan_ptrEpoch67 to i8, !dbg !52
  %cusan_isEpochInvalid69 = icmp ugt i8 %cusan_ptrEpochCast68, %cusan_epochRem, !dbg !52
  %cusan_isLocali170 = trunc i64 %cusan_isLocal64 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr71 = and i1 %cusan_isEpochInvalid69, %cusan_isLocali170, !dbg !52
  %cusan_tagPart72 = lshr i64 %cusan_ptrInt59, %cusan_dynOff66, !dbg !52
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !52
  %cusan_alignMask74 = shl i64 8, %cusan_tag73, !dbg !52
  %cusan_alignMask75 = sub i64 %cusan_alignMask74, 1, !dbg !52
  %cusan_alignMask76 = xor i64 %cusan_alignMask75, -1, !dbg !52
  %cusan_alignedPtrInt77 = and i64 %cusan_rawPtrInt61, %cusan_alignMask76, !dbg !52
  %cusan_alignedPtr78 = inttoptr i64 %cusan_alignedPtrInt77 to ptr, !dbg !52
  %cusan_exactSize79 = load i64, ptr %cusan_alignedPtr78, align 8, !dbg !52
  %cusan_bound80 = add i64 %cusan_rawPtrInt61, 4, !dbg !52
  %cusan_sizeBound81 = add i64 %cusan_alignedPtrInt77, %cusan_exactSize79, !dbg !52
  %cusan_isInvalid82 = icmp ugt i64 %cusan_bound80, %cusan_sizeBound81, !dbg !52
  %cusan_accessOff83 = sub i64 %cusan_rawPtrInt61, %cusan_alignedPtrInt77, !dbg !52
  %cusan_isInvalidLeft84 = icmp slt i64 %cusan_accessOff83, 8, !dbg !52
  %cusan_isInvalid85 = or i1 %cusan_isInvalid82, %cusan_isInvalidLeft84, !dbg !52
  %cusan_isInvalidFinal86 = or i1 %cusan_isInvalid85, %cusan_isInvalidPtr60, !dbg !52
  %cusan_isInvalidOrEpoch87 = or i1 %cusan_isInvalidFinal86, %cusan_isEpochInvalidOrPtr71, !dbg !52
  br i1 %cusan_isInvalidOrEpoch87, label %cusan_warn88, label %mem.cont89, !dbg !52, !prof !18

mem.cont89:                                       ; preds = %cusan_warn88, %mem.cont58
  %64 = load float, ptr %cusan_rawPtr62, align 4, !dbg !52, !tbaa !47, !cusan_instrumented !13
  %cusan_lowerV90 = ptrtoint ptr %57 to i64, !dbg !53
  %65 = add i64 %cusan_lowerV90, 4, !dbg !53
  %cusan_isInvalidRight91 = icmp ugt i64 %65, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE13power_on_cuda to ptr) to i64), i64 1024), !dbg !53
  %cusan_accessOff92 = sub i64 %cusan_lowerV90, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE13power_on_cuda to ptr) to i64), !dbg !53
  %cusan_isInvalidLeft93 = icmp slt i64 %cusan_accessOff92, 0, !dbg !53
  %cusan_isInvalid94 = or i1 %cusan_isInvalidRight91, %cusan_isInvalidLeft93, !dbg !53
  br i1 %cusan_isInvalid94, label %cusan_warn95, label %mem.cont96, !dbg !53, !prof !18

mem.cont96:                                       ; preds = %cusan_warn95, %mem.cont89
  store float %64, ptr %57, align 4, !dbg !53, !tbaa !47
  br label %66, !dbg !54

66:                                               ; preds = %mem.cont96, %48, %mem.cont
  tail call void @llvm.nvvm.barrier0(), !dbg !55
  %67 = icmp sgt i32 %0, 0, !dbg !56
  br i1 %67, label %68, label %.loopexit, !dbg !57

68:                                               ; preds = %66
  %69 = add nuw nsw i32 %29, 1, !dbg !58
  %70 = icmp slt i32 %42, %4, !dbg !59
  %71 = xor i32 %40, -1, !dbg !60
  %72 = add i32 %4, %71, !dbg !60
  %73 = select i1 %70, i32 15, i32 %72, !dbg !60
  %74 = tail call i32 @llvm.smin.i32(i32 %69, i32 %73), !dbg !61
  %75 = add nsw i32 %29, -1, !dbg !62
  %76 = icmp slt i32 %40, 0, !dbg !63
  %77 = sub nsw i32 0, %40, !dbg !64
  %78 = select i1 %76, i32 %77, i32 0, !dbg !64
  %79 = tail call i32 @llvm.smax.i32(i32 %75, i32 %78), !dbg !65
  %80 = add nuw nsw i32 %30, 1, !dbg !66
  %81 = icmp slt i32 %41, %5, !dbg !67
  %82 = xor i32 %38, -1, !dbg !68
  %83 = add i32 %5, %82, !dbg !68
  %84 = select i1 %81, i32 15, i32 %83, !dbg !68
  %85 = tail call i32 @llvm.smin.i32(i32 %80, i32 %84), !dbg !69
  %86 = add nsw i32 %30, -1, !dbg !70
  %87 = icmp slt i32 %38, 0, !dbg !71
  %88 = sub nsw i32 0, %38, !dbg !72
  %89 = select i1 %87, i32 %88, i32 0, !dbg !72
  %90 = tail call i32 @llvm.smax.i32(i32 %86, i32 %89), !dbg !73
  %91 = icmp slt i32 %29, %78
  %92 = icmp sgt i32 %29, %73
  %93 = icmp slt i32 %30, %89
  %94 = icmp sgt i32 %30, %84
  %95 = zext nneg i32 %30 to i64
  %96 = zext nneg i32 %29 to i64
  %97 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %95, i64 %96
  %98 = fpext contract float %31 to double
  %99 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE13power_on_cuda to ptr), i64 0, i64 %95, i64 %96
  %100 = sext i32 %85 to i64
  %101 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %100, i64 %96
  %102 = sext i32 %90 to i64
  %103 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %102, i64 %96
  %104 = fpext contract float %33 to double
  %105 = sext i32 %74 to i64
  %106 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %95, i64 %105
  %107 = sext i32 %79 to i64
  %108 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %95, i64 %107
  %109 = fpext contract float %32 to double
  %110 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t to ptr), i64 0, i64 %95, i64 %96
  %111 = add nsw i32 %0, -1
  br label %112, !dbg !57

112:                                              ; preds = %169, %68
  %113 = phi i32 [ 0, %68 ], [ %114, %169 ]
  %114 = add nuw nsw i32 %113, 1, !dbg !74
  %115 = icmp samesign ugt i32 %29, %113, !dbg !74
  br i1 %115, label %116, label %161, !dbg !74

116:                                              ; preds = %112
  %117 = sub nsw i32 14, %113, !dbg !74
  %118 = icmp sgt i32 %29, %117, !dbg !74
  %119 = icmp samesign ule i32 %30, %113
  %120 = or i1 %119, %118, !dbg !75
  %121 = icmp sgt i32 %30, %117
  %122 = or i1 %121, %120, !dbg !75
  %123 = select i1 %122, i1 true, i1 %91, !dbg !75
  %124 = select i1 %123, i1 true, i1 %92, !dbg !75
  %125 = select i1 %124, i1 true, i1 %93, !dbg !75
  %126 = select i1 %125, i1 true, i1 %94, !dbg !75
  br i1 %126, label %161, label %127, !dbg !75

127:                                              ; preds = %116
  %cusan_lowerV97 = ptrtoint ptr %97 to i64, !dbg !76
  %128 = add i64 %cusan_lowerV97, 4, !dbg !76
  %cusan_isInvalidRight98 = icmp ugt i64 %128, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), i64 1024), !dbg !76
  %cusan_accessOff99 = sub i64 %cusan_lowerV97, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), !dbg !76
  %cusan_isInvalidLeft100 = icmp slt i64 %cusan_accessOff99, 0, !dbg !76
  %cusan_isInvalid101 = or i1 %cusan_isInvalidRight98, %cusan_isInvalidLeft100, !dbg !76
  br i1 %cusan_isInvalid101, label %cusan_warn102, label %mem.cont103, !dbg !76, !prof !18

mem.cont103:                                      ; preds = %cusan_warn102, %127
  %129 = load float, ptr %97, align 4, !dbg !76, !tbaa !47
  %130 = fpext contract float %129 to double, !dbg !76
  %cusan_lowerV104 = ptrtoint ptr %99 to i64, !dbg !77
  %131 = add i64 %cusan_lowerV104, 4, !dbg !77
  %cusan_isInvalidRight105 = icmp ugt i64 %131, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE13power_on_cuda to ptr) to i64), i64 1024), !dbg !77
  %cusan_accessOff106 = sub i64 %cusan_lowerV104, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE13power_on_cuda to ptr) to i64), !dbg !77
  %cusan_isInvalidLeft107 = icmp slt i64 %cusan_accessOff106, 0, !dbg !77
  %cusan_isInvalid108 = or i1 %cusan_isInvalidRight105, %cusan_isInvalidLeft107, !dbg !77
  br i1 %cusan_isInvalid108, label %cusan_warn109, label %mem.cont110, !dbg !77, !prof !18

mem.cont110:                                      ; preds = %cusan_warn109, %mem.cont103
  %132 = load float, ptr %99, align 4, !dbg !77, !tbaa !47
  %133 = fpext contract float %132 to double, !dbg !77
  %cusan_lowerV111 = ptrtoint ptr %101 to i64, !dbg !78
  %134 = add i64 %cusan_lowerV111, 4, !dbg !78
  %cusan_isInvalidRight112 = icmp ugt i64 %134, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), i64 1024), !dbg !78
  %cusan_accessOff113 = sub i64 %cusan_lowerV111, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), !dbg !78
  %cusan_isInvalidLeft114 = icmp slt i64 %cusan_accessOff113, 0, !dbg !78
  %cusan_isInvalid115 = or i1 %cusan_isInvalidRight112, %cusan_isInvalidLeft114, !dbg !78
  br i1 %cusan_isInvalid115, label %cusan_warn116, label %mem.cont117, !dbg !78, !prof !18

mem.cont117:                                      ; preds = %cusan_warn116, %mem.cont110
  %135 = load float, ptr %101, align 4, !dbg !78, !tbaa !47
  %cusan_lowerV118 = ptrtoint ptr %103 to i64, !dbg !79
  %136 = add i64 %cusan_lowerV118, 4, !dbg !79
  %cusan_isInvalidRight119 = icmp ugt i64 %136, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), i64 1024), !dbg !79
  %cusan_accessOff120 = sub i64 %cusan_lowerV118, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), !dbg !79
  %cusan_isInvalidLeft121 = icmp slt i64 %cusan_accessOff120, 0, !dbg !79
  %cusan_isInvalid122 = or i1 %cusan_isInvalidRight119, %cusan_isInvalidLeft121, !dbg !79
  br i1 %cusan_isInvalid122, label %cusan_warn123, label %mem.cont124, !dbg !79, !prof !18

mem.cont124:                                      ; preds = %cusan_warn123, %mem.cont117
  %137 = load float, ptr %103, align 4, !dbg !79, !tbaa !47
  %138 = fadd contract float %135, %137, !dbg !80
  %139 = fpext contract float %138 to double, !dbg !78
  %140 = fmul contract double %130, 2.000000e+00, !dbg !81
  %141 = fsub contract double %139, %140, !dbg !82
  %142 = fmul contract double %141, %104, !dbg !83
  %143 = fadd contract double %142, %133, !dbg !84
  %cusan_lowerV125 = ptrtoint ptr %106 to i64, !dbg !85
  %144 = add i64 %cusan_lowerV125, 4, !dbg !85
  %cusan_isInvalidRight126 = icmp ugt i64 %144, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), i64 1024), !dbg !85
  %cusan_accessOff127 = sub i64 %cusan_lowerV125, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft128 = icmp slt i64 %cusan_accessOff127, 0, !dbg !85
  %cusan_isInvalid129 = or i1 %cusan_isInvalidRight126, %cusan_isInvalidLeft128, !dbg !85
  br i1 %cusan_isInvalid129, label %cusan_warn130, label %mem.cont131, !dbg !85, !prof !18

mem.cont131:                                      ; preds = %cusan_warn130, %mem.cont124
  %145 = load float, ptr %106, align 4, !dbg !85, !tbaa !47
  %cusan_lowerV132 = ptrtoint ptr %108 to i64, !dbg !86
  %146 = add i64 %cusan_lowerV132, 4, !dbg !86
  %cusan_isInvalidRight133 = icmp ugt i64 %146, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), i64 1024), !dbg !86
  %cusan_accessOff134 = sub i64 %cusan_lowerV132, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft135 = icmp slt i64 %cusan_accessOff134, 0, !dbg !86
  %cusan_isInvalid136 = or i1 %cusan_isInvalidRight133, %cusan_isInvalidLeft135, !dbg !86
  br i1 %cusan_isInvalid136, label %cusan_warn137, label %mem.cont138, !dbg !86, !prof !18

mem.cont138:                                      ; preds = %cusan_warn137, %mem.cont131
  %147 = load float, ptr %108, align 4, !dbg !86, !tbaa !47
  %148 = fadd contract float %145, %147, !dbg !87
  %149 = fpext contract float %148 to double, !dbg !85
  %150 = fsub contract double %149, %140, !dbg !88
  %151 = fmul contract double %150, %109, !dbg !89
  %152 = fadd contract double %143, %151, !dbg !90
  %153 = fsub contract float 8.000000e+01, %129, !dbg !91
  %154 = fmul contract float %34, %153, !dbg !92
  %155 = fpext contract float %154 to double, !dbg !93
  %156 = fadd contract double %152, %155, !dbg !94
  %157 = fmul contract double %156, %98, !dbg !95
  %158 = fadd contract double %157, %130, !dbg !96
  %159 = fptrunc contract double %158 to float, !dbg !76
  %cusan_lowerV139 = ptrtoint ptr %110 to i64, !dbg !97
  %160 = add i64 %cusan_lowerV139, 4, !dbg !97
  %cusan_isInvalidRight140 = icmp ugt i64 %160, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t to ptr) to i64), i64 1024), !dbg !97
  %cusan_accessOff141 = sub i64 %cusan_lowerV139, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t to ptr) to i64), !dbg !97
  %cusan_isInvalidLeft142 = icmp slt i64 %cusan_accessOff141, 0, !dbg !97
  %cusan_isInvalid143 = or i1 %cusan_isInvalidRight140, %cusan_isInvalidLeft142, !dbg !97
  br i1 %cusan_isInvalid143, label %cusan_warn144, label %mem.cont145, !dbg !97, !prof !18

mem.cont145:                                      ; preds = %cusan_warn144, %mem.cont138
  store float %159, ptr %110, align 4, !dbg !97, !tbaa !47
  br label %161, !dbg !98

161:                                              ; preds = %mem.cont145, %116, %112
  %162 = phi i1 [ true, %mem.cont145 ], [ false, %116 ], [ false, %112 ]
  tail call void @llvm.nvvm.barrier0(), !dbg !99
  %163 = icmp eq i32 %113, %111, !dbg !100
  br i1 %163, label %.loopexit.loopexit, label %164, !dbg !100

164:                                              ; preds = %161
  br i1 %162, label %165, label %169, !dbg !101

165:                                              ; preds = %164
  %cusan_lowerV146 = ptrtoint ptr %110 to i64, !dbg !102
  %166 = add i64 %cusan_lowerV146, 4, !dbg !102
  %cusan_isInvalidRight147 = icmp ugt i64 %166, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t to ptr) to i64), i64 1024), !dbg !102
  %cusan_accessOff148 = sub i64 %cusan_lowerV146, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t to ptr) to i64), !dbg !102
  %cusan_isInvalidLeft149 = icmp slt i64 %cusan_accessOff148, 0, !dbg !102
  %cusan_isInvalid150 = or i1 %cusan_isInvalidRight147, %cusan_isInvalidLeft149, !dbg !102
  br i1 %cusan_isInvalid150, label %cusan_warn151, label %mem.cont152, !dbg !102, !prof !18

mem.cont152:                                      ; preds = %cusan_warn151, %165
  %167 = load float, ptr %110, align 4, !dbg !102, !tbaa !47
  %cusan_lowerV153 = ptrtoint ptr %97 to i64, !dbg !103
  %168 = add i64 %cusan_lowerV153, 4, !dbg !103
  %cusan_isInvalidRight154 = icmp ugt i64 %168, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), i64 1024), !dbg !103
  %cusan_accessOff155 = sub i64 %cusan_lowerV153, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr) to i64), !dbg !103
  %cusan_isInvalidLeft156 = icmp slt i64 %cusan_accessOff155, 0, !dbg !103
  %cusan_isInvalid157 = or i1 %cusan_isInvalidRight154, %cusan_isInvalidLeft156, !dbg !103
  br i1 %cusan_isInvalid157, label %cusan_warn158, label %mem.cont159, !dbg !103, !prof !18

mem.cont159:                                      ; preds = %cusan_warn158, %mem.cont152
  store float %167, ptr %97, align 4, !dbg !103, !tbaa !47
  br label %169, !dbg !104

169:                                              ; preds = %mem.cont159, %164
  tail call void @llvm.nvvm.barrier0(), !dbg !105
  br label %112, !dbg !57

.loopexit.loopexit:                               ; preds = %161
  br label %.loopexit, !dbg !106

.loopexit:                                        ; preds = %.loopexit.loopexit, %66
  %170 = phi i1 [ undef, %66 ], [ %162, %.loopexit.loopexit ]
  br i1 %170, label %171, label %179, !dbg !106

171:                                              ; preds = %.loopexit
  %172 = sext i32 %46 to i64
  %173 = getelementptr inbounds float, ptr %3, i64 %172
  %cusan_origPtrInt21 = ptrtoint ptr %3 to i64
  %cusan_gepPtrInt22 = ptrtoint ptr %173 to i64
  %cusan_isLocalShifted23 = lshr i64 %cusan_origPtrInt21, 48
  %cusan_isLocal24 = and i64 %cusan_isLocalShifted23, 1
  %cusan_dynOff25 = mul i64 %cusan_isLocal24, 8
  %cusan_dynOff26 = add i64 %cusan_dynOff25, 41
  %cusan_tagPart27 = lshr i64 %cusan_origPtrInt21, %cusan_dynOff26
  %cusan_tag28 = and i64 %cusan_tagPart27, 63
  %cusan_shiftBaseSize29 = add i64 %cusan_tag28, 3
  %cusan_leastBits30 = xor i64 %cusan_origPtrInt21, %cusan_gepPtrInt22
  %cusan_isInvalid31 = lshr i64 %cusan_leastBits30, %cusan_shiftBaseSize29
  %cusan_isInvalidCmp32 = icmp ugt i64 %cusan_isInvalid31, 0
  %cusan_isInvalidZExt33 = zext i1 %cusan_isInvalidCmp32 to i64
  %cusan_isInvalidShifted34 = shl i64 %cusan_isInvalidZExt33, 63
  %cusan_newGEPInt35 = or i64 %cusan_gepPtrInt22, %cusan_isInvalidShifted34
  %cusan_newGEP36 = inttoptr i64 %cusan_newGEPInt35 to ptr
  %174 = zext nneg i32 %30 to i64
  %175 = zext nneg i32 %29 to i64
  %176 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t to ptr), i64 0, i64 %174, i64 %175
  %cusan_lowerV160 = ptrtoint ptr %176 to i64, !dbg !107
  %177 = add i64 %cusan_lowerV160, 4, !dbg !107
  %cusan_isInvalidRight161 = icmp ugt i64 %177, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t to ptr) to i64), i64 1024), !dbg !107
  %cusan_accessOff162 = sub i64 %cusan_lowerV160, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t to ptr) to i64), !dbg !107
  %cusan_isInvalidLeft163 = icmp slt i64 %cusan_accessOff162, 0, !dbg !107
  %cusan_isInvalid164 = or i1 %cusan_isInvalidRight161, %cusan_isInvalidLeft163, !dbg !107
  br i1 %cusan_isInvalid164, label %cusan_warn165, label %mem.cont166, !dbg !107, !prof !18

mem.cont166:                                      ; preds = %cusan_warn165, %171
  %178 = load float, ptr %176, align 4, !dbg !107, !tbaa !47
  %cusan_ptrInt167 = ptrtoint ptr %cusan_newGEP36 to i64, !dbg !108
  %cusan_isInvalidPtr168 = icmp uge i64 %cusan_ptrInt167, -9223372036854775808, !dbg !108
  %cusan_rawPtrInt169 = and i64 %cusan_ptrInt167, -1152640029630136321, !dbg !108
  %cusan_rawPtr170 = inttoptr i64 %cusan_rawPtrInt169 to ptr, !dbg !108
  %cusan_isLocalShifted171 = lshr i64 %cusan_ptrInt167, 48, !dbg !108
  %cusan_isLocal172 = and i64 %cusan_isLocalShifted171, 1, !dbg !108
  %cusan_dynOff173 = mul i64 %cusan_isLocal172, 8, !dbg !108
  %cusan_dynOff174 = add i64 %cusan_dynOff173, 41, !dbg !108
  %cusan_ptrEpoch175 = lshr i64 %cusan_ptrInt167, 54, !dbg !108
  %cusan_ptrEpochCast176 = trunc i64 %cusan_ptrEpoch175 to i8, !dbg !108
  %cusan_isEpochInvalid177 = icmp ugt i8 %cusan_ptrEpochCast176, %cusan_epochRem, !dbg !108
  %cusan_isLocali1178 = trunc i64 %cusan_isLocal172 to i1, !dbg !108
  %cusan_isEpochInvalidOrPtr179 = and i1 %cusan_isEpochInvalid177, %cusan_isLocali1178, !dbg !108
  %cusan_tagPart180 = lshr i64 %cusan_ptrInt167, %cusan_dynOff174, !dbg !108
  %cusan_tag181 = and i64 %cusan_tagPart180, 63, !dbg !108
  %cusan_alignMask182 = shl i64 8, %cusan_tag181, !dbg !108
  %cusan_alignMask183 = sub i64 %cusan_alignMask182, 1, !dbg !108
  %cusan_alignMask184 = xor i64 %cusan_alignMask183, -1, !dbg !108
  %cusan_alignedPtrInt185 = and i64 %cusan_rawPtrInt169, %cusan_alignMask184, !dbg !108
  %cusan_alignedPtr186 = inttoptr i64 %cusan_alignedPtrInt185 to ptr, !dbg !108
  %cusan_exactSize187 = load i64, ptr %cusan_alignedPtr186, align 8, !dbg !108
  %cusan_bound188 = add i64 %cusan_rawPtrInt169, 4, !dbg !108
  %cusan_sizeBound189 = add i64 %cusan_alignedPtrInt185, %cusan_exactSize187, !dbg !108
  %cusan_isInvalid190 = icmp ugt i64 %cusan_bound188, %cusan_sizeBound189, !dbg !108
  %cusan_accessOff191 = sub i64 %cusan_rawPtrInt169, %cusan_alignedPtrInt185, !dbg !108
  %cusan_isInvalidLeft192 = icmp slt i64 %cusan_accessOff191, 8, !dbg !108
  %cusan_isInvalid193 = or i1 %cusan_isInvalid190, %cusan_isInvalidLeft192, !dbg !108
  %cusan_isInvalidFinal194 = or i1 %cusan_isInvalid193, %cusan_isInvalidPtr168, !dbg !108
  %cusan_isInvalidOrEpoch195 = or i1 %cusan_isInvalidFinal194, %cusan_isEpochInvalidOrPtr179, !dbg !108
  br i1 %cusan_isInvalidOrEpoch195, label %cusan_warn196, label %mem.cont197, !dbg !108, !prof !18

mem.cont197:                                      ; preds = %cusan_warn196, %mem.cont166
  store float %178, ptr %cusan_rawPtr170, align 4, !dbg !108, !tbaa !47, !cusan_instrumented !13
  br label %179, !dbg !109

179:                                              ; preds = %mem.cont197, %.loopexit
  ret void, !dbg !110

cusan_warn:                                       ; preds = %14
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn50:                                     ; preds = %54
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !46, !cusan_instrumented !13
  br label %mem.cont51, !dbg !46

cusan_warn57:                                     ; preds = %mem.cont51
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !13
  br label %mem.cont58, !dbg !51

cusan_warn88:                                     ; preds = %mem.cont58
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !13
  br label %mem.cont89, !dbg !52

cusan_warn95:                                     ; preds = %mem.cont89
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !53, !cusan_instrumented !13
  br label %mem.cont96, !dbg !53

cusan_warn102:                                    ; preds = %127
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !76, !cusan_instrumented !13
  br label %mem.cont103, !dbg !76

cusan_warn109:                                    ; preds = %mem.cont103
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !77, !cusan_instrumented !13
  br label %mem.cont110, !dbg !77

cusan_warn116:                                    ; preds = %mem.cont110
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !78, !cusan_instrumented !13
  br label %mem.cont117, !dbg !78

cusan_warn123:                                    ; preds = %mem.cont117
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !79, !cusan_instrumented !13
  br label %mem.cont124, !dbg !79

cusan_warn130:                                    ; preds = %mem.cont124
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont131, !dbg !85

cusan_warn137:                                    ; preds = %mem.cont131
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !13
  br label %mem.cont138, !dbg !86

cusan_warn144:                                    ; preds = %mem.cont138
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !97, !cusan_instrumented !13
  br label %mem.cont145, !dbg !97

cusan_warn151:                                    ; preds = %165
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !102, !cusan_instrumented !13
  br label %mem.cont152, !dbg !102

cusan_warn158:                                    ; preds = %mem.cont152
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !103, !cusan_instrumented !13
  br label %mem.cont159, !dbg !103

cusan_warn165:                                    ; preds = %171
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !13
  br label %mem.cont166, !dbg !107

cusan_warn196:                                    ; preds = %mem.cont166
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !108, !cusan_instrumented !13
  br label %mem.cont197, !dbg !108
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #2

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
!7 = !DIFile(filename: "hotspot.cu", directory: "/home/john/nvidia/rodinia/cuda/hotspot")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "calculate_temp", scope: !7, file: !7, line: 92, type: !12, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 113, column: 12, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 67, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 114, column: 12, scope: !11)
!22 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!24 = distinct !DILocation(line: 116, column: 12, scope: !11)
!25 = !DILocation(line: 54, column: 3, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!27 = distinct !DILocation(line: 117, column: 12, scope: !11)
!28 = !DILocation(line: 119, column: 23, scope: !11)
!29 = !DILocation(line: 121, column: 12, scope: !11)
!30 = !DILocation(line: 122, column: 12, scope: !11)
!31 = !DILocation(line: 123, column: 12, scope: !11)
!32 = !DILocation(line: 131, column: 49, scope: !11)
!33 = !DILocation(line: 131, column: 37, scope: !11)
!34 = !DILocation(line: 136, column: 31, scope: !11)
!35 = !DILocation(line: 136, column: 36, scope: !11)
!36 = !DILocation(line: 137, column: 31, scope: !11)
!37 = !DILocation(line: 137, column: 36, scope: !11)
!38 = !DILocation(line: 138, column: 35, scope: !11)
!39 = !DILocation(line: 139, column: 35, scope: !11)
!40 = !DILocation(line: 142, column: 19, scope: !11)
!41 = !DILocation(line: 143, column: 19, scope: !11)
!42 = !DILocation(line: 147, column: 25, scope: !11)
!43 = !DILocation(line: 147, column: 36, scope: !11)
!44 = !DILocation(line: 149, column: 7, scope: !11)
!45 = !DILocation(line: 149, column: 44, scope: !11)
!46 = !DILocation(line: 151, column: 28, scope: !11)
!47 = !{!48, !48, i64 0}
!48 = !{!"float", !49, i64 0}
!49 = !{!"omnipotent char", !50, i64 0}
!50 = !{!"Simple C++ TBAA"}
!51 = !DILocation(line: 151, column: 26, scope: !11)
!52 = !DILocation(line: 154, column: 9, scope: !11)
!53 = !DILocation(line: 153, column: 27, scope: !11)
!54 = !DILocation(line: 155, column: 3, scope: !11)
!55 = !DILocation(line: 156, column: 3, scope: !11)
!56 = !DILocation(line: 181, column: 21, scope: !11)
!57 = !DILocation(line: 181, column: 3, scope: !11)
!58 = !DILocation(line: 173, column: 14, scope: !11)
!59 = !DILocation(line: 166, column: 28, scope: !11)
!60 = !DILocation(line: 166, column: 19, scope: !11)
!61 = !DILocation(line: 178, column: 7, scope: !11)
!62 = !DILocation(line: 172, column: 14, scope: !11)
!63 = !DILocation(line: 165, column: 25, scope: !11)
!64 = !DILocation(line: 165, column: 19, scope: !11)
!65 = !DILocation(line: 177, column: 7, scope: !11)
!66 = !DILocation(line: 171, column: 14, scope: !11)
!67 = !DILocation(line: 162, column: 28, scope: !11)
!68 = !DILocation(line: 162, column: 19, scope: !11)
!69 = !DILocation(line: 176, column: 7, scope: !11)
!70 = !DILocation(line: 170, column: 14, scope: !11)
!71 = !DILocation(line: 161, column: 25, scope: !11)
!72 = !DILocation(line: 161, column: 19, scope: !11)
!73 = !DILocation(line: 175, column: 7, scope: !11)
!74 = !DILocation(line: 183, column: 9, scope: !11)
!75 = !DILocation(line: 183, column: 49, scope: !11)
!76 = !DILocation(line: 189, column: 11, scope: !11)
!77 = !DILocation(line: 190, column: 27, scope: !11)
!78 = !DILocation(line: 191, column: 28, scope: !11)
!79 = !DILocation(line: 191, column: 50, scope: !11)
!80 = !DILocation(line: 191, column: 48, scope: !11)
!81 = !DILocation(line: 192, column: 32, scope: !11)
!82 = !DILocation(line: 191, column: 70, scope: !11)
!83 = !DILocation(line: 192, column: 56, scope: !11)
!84 = !DILocation(line: 190, column: 49, scope: !11)
!85 = !DILocation(line: 194, column: 28, scope: !11)
!86 = !DILocation(line: 194, column: 50, scope: !11)
!87 = !DILocation(line: 194, column: 48, scope: !11)
!88 = !DILocation(line: 194, column: 70, scope: !11)
!89 = !DILocation(line: 195, column: 56, scope: !11)
!90 = !DILocation(line: 193, column: 36, scope: !11)
!91 = !DILocation(line: 197, column: 37, scope: !11)
!92 = !DILocation(line: 197, column: 61, scope: !11)
!93 = !DILocation(line: 197, column: 27, scope: !11)
!94 = !DILocation(line: 196, column: 36, scope: !11)
!95 = !DILocation(line: 190, column: 24, scope: !11)
!96 = !DILocation(line: 189, column: 32, scope: !11)
!97 = !DILocation(line: 188, column: 22, scope: !11)
!98 = !DILocation(line: 198, column: 5, scope: !11)
!99 = !DILocation(line: 199, column: 5, scope: !11)
!100 = !DILocation(line: 200, column: 11, scope: !11)
!101 = !DILocation(line: 202, column: 9, scope: !11)
!102 = !DILocation(line: 203, column: 30, scope: !11)
!103 = !DILocation(line: 203, column: 28, scope: !11)
!104 = !DILocation(line: 203, column: 7, scope: !11)
!105 = !DILocation(line: 204, column: 5, scope: !11)
!106 = !DILocation(line: 210, column: 7, scope: !11)
!107 = !DILocation(line: 211, column: 23, scope: !11)
!108 = !DILocation(line: 211, column: 21, scope: !11)
!109 = !DILocation(line: 212, column: 3, scope: !11)
!110 = !DILocation(line: 213, column: 1, scope: !11)
