; ModuleID = '3DConvolution.dev.ll'
source_filename = "3DConvolution.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z20convolution3D_kerneliiiPfS_i(i32 noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4, i32 noundef %5) local_unnamed_addr #0 !dbg !11 {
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
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %9 = add i32 %8, %7, !dbg !14
  %10 = add i32 %cusan_tid_x, %9, !dbg !14
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %12 = mul i32 %cusan_blk_z, %11, !dbg !14
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %14 = add i32 %13, %12, !dbg !14
  %15 = add i32 %cusan_blk_x, %14, !dbg !14
  %16 = mul i32 %15, %blockSize, !dbg !14
  %17 = add i32 %10, %16, !dbg !14
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %18 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid180 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid180, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %21 = mul i32 %19, %20, !dbg !22
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %23 = add i32 %21, %22, !dbg !26
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !27
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !30
  %26 = mul nuw nsw i32 %24, %25, !dbg !33
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !34
  %28 = add nuw nsw i32 %26, %27, !dbg !37
  %29 = add nsw i32 %0, -1, !dbg !38
  %30 = icmp slt i32 %5, %29, !dbg !39
  %31 = add nsw i32 %1, -1
  %32 = icmp slt i32 %28, %31
  %33 = select i1 %30, i1 %32, i1 false, !dbg !40
  br i1 %33, label %34, label %131, !dbg !40

34:                                               ; preds = %mem.cont
  %35 = add nsw i32 %2, -1, !dbg !41
  %36 = icmp slt i32 %23, %35, !dbg !42
  %37 = icmp sgt i32 %5, 0
  %38 = and i1 %36, %37, !dbg !43
  %39 = icmp ne i32 %28, 0
  %40 = and i1 %39, %38, !dbg !43
  %41 = icmp sgt i32 %23, 0
  %42 = and i1 %41, %40, !dbg !43
  br i1 %42, label %43, label %131, !dbg !43

43:                                               ; preds = %34
  %44 = mul i32 %5, 655360, !dbg !44
  %45 = add i32 %44, -655360, !dbg !44
  %46 = shl i32 %28, 8, !dbg !45
  %47 = add i32 %46, -256, !dbg !45
  %48 = add nuw nsw i32 %45, %47, !dbg !46
  %49 = add nsw i32 %23, -1, !dbg !47
  %50 = add nuw nsw i32 %48, %49, !dbg !48
  %51 = zext nneg i32 %50 to i64, !dbg !49
  %52 = getelementptr inbounds nuw float, ptr %3, i64 %51, !dbg !49
  %cusan_origPtrInt = ptrtoint ptr %3 to i64, !dbg !49
  %cusan_gepPtrInt = ptrtoint ptr %52 to i64, !dbg !49
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !49
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !49
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !49
  %cusan_dynOff3 = add i64 %cusan_dynOff, 41, !dbg !49
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff3, !dbg !49
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !49
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !49
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !49
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !49
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !49
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !49
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !49
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !49
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !49
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !49
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !49
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !49
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !49
  %cusan_isLocalShifted181 = lshr i64 %cusan_ptrInt, 48, !dbg !49
  %cusan_isLocal182 = and i64 %cusan_isLocalShifted181, 1, !dbg !49
  %cusan_dynOff183 = mul i64 %cusan_isLocal182, 8, !dbg !49
  %cusan_dynOff184 = add i64 %cusan_dynOff183, 41, !dbg !49
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !49
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !49
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !49
  %cusan_isLocali1 = trunc i64 %cusan_isLocal182 to i1, !dbg !49
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !49
  %cusan_tagPart185 = lshr i64 %cusan_ptrInt, %cusan_dynOff184, !dbg !49
  %cusan_tag186 = and i64 %cusan_tagPart185, 63, !dbg !49
  %cusan_alignMask = shl i64 8, %cusan_tag186, !dbg !49
  %cusan_alignMask187 = sub i64 %cusan_alignMask, 1, !dbg !49
  %cusan_alignMask188 = xor i64 %cusan_alignMask187, -1, !dbg !49
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask188, !dbg !49
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !49
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !49
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !49
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !49
  %cusan_isInvalid189 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !49
  %cusan_accessOff190 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !49
  %cusan_isInvalidLeft191 = icmp slt i64 %cusan_accessOff190, 8, !dbg !49
  %cusan_isInvalid192 = or i1 %cusan_isInvalid189, %cusan_isInvalidLeft191, !dbg !49
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid192, %cusan_isInvalidPtr, !dbg !49
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !49
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn193, label %mem.cont194, !dbg !49, !prof !18

mem.cont194:                                      ; preds = %cusan_warn193, %43
  %53 = load float, ptr %cusan_rawPtr, align 4, !dbg !49, !tbaa !50, !cusan_instrumented !13
  %54 = fmul contract float %53, 2.000000e+00, !dbg !54
  %55 = add i32 %44, 655360, !dbg !55
  %56 = add nuw nsw i32 %55, %47, !dbg !56
  %57 = add nuw nsw i32 %56, %49, !dbg !57
  %58 = zext nneg i32 %57 to i64, !dbg !58
  %59 = getelementptr inbounds nuw float, ptr %3, i64 %58, !dbg !58
  %cusan_origPtrInt4 = ptrtoint ptr %3 to i64, !dbg !58
  %cusan_gepPtrInt5 = ptrtoint ptr %59 to i64, !dbg !58
  %cusan_isLocalShifted6 = lshr i64 %cusan_origPtrInt4, 48, !dbg !58
  %cusan_isLocal7 = and i64 %cusan_isLocalShifted6, 1, !dbg !58
  %cusan_dynOff8 = mul i64 %cusan_isLocal7, 8, !dbg !58
  %cusan_dynOff9 = add i64 %cusan_dynOff8, 41, !dbg !58
  %cusan_tagPart10 = lshr i64 %cusan_origPtrInt4, %cusan_dynOff9, !dbg !58
  %cusan_tag11 = and i64 %cusan_tagPart10, 63, !dbg !58
  %cusan_shiftBaseSize12 = add i64 %cusan_tag11, 3, !dbg !58
  %cusan_leastBits13 = xor i64 %cusan_origPtrInt4, %cusan_gepPtrInt5, !dbg !58
  %cusan_isInvalid14 = lshr i64 %cusan_leastBits13, %cusan_shiftBaseSize12, !dbg !58
  %cusan_isInvalidCmp15 = icmp ugt i64 %cusan_isInvalid14, 0, !dbg !58
  %cusan_isInvalidZExt16 = zext i1 %cusan_isInvalidCmp15 to i64, !dbg !58
  %cusan_isInvalidShifted17 = shl i64 %cusan_isInvalidZExt16, 63, !dbg !58
  %cusan_newGEPInt18 = or i64 %cusan_gepPtrInt5, %cusan_isInvalidShifted17, !dbg !58
  %cusan_newGEP19 = inttoptr i64 %cusan_newGEPInt18 to ptr, !dbg !58
  %cusan_ptrInt195 = ptrtoint ptr %cusan_newGEP19 to i64, !dbg !58
  %cusan_isInvalidPtr196 = icmp uge i64 %cusan_ptrInt195, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt197 = and i64 %cusan_ptrInt195, -1152640029630136321, !dbg !58
  %cusan_rawPtr198 = inttoptr i64 %cusan_rawPtrInt197 to ptr, !dbg !58
  %cusan_isLocalShifted199 = lshr i64 %cusan_ptrInt195, 48, !dbg !58
  %cusan_isLocal200 = and i64 %cusan_isLocalShifted199, 1, !dbg !58
  %cusan_dynOff201 = mul i64 %cusan_isLocal200, 8, !dbg !58
  %cusan_dynOff202 = add i64 %cusan_dynOff201, 41, !dbg !58
  %cusan_ptrEpoch203 = lshr i64 %cusan_ptrInt195, 54, !dbg !58
  %cusan_ptrEpochCast204 = trunc i64 %cusan_ptrEpoch203 to i8, !dbg !58
  %cusan_isEpochInvalid205 = icmp ugt i8 %cusan_ptrEpochCast204, %cusan_epochRem, !dbg !58
  %cusan_isLocali1206 = trunc i64 %cusan_isLocal200 to i1, !dbg !58
  %cusan_isEpochInvalidOrPtr207 = and i1 %cusan_isEpochInvalid205, %cusan_isLocali1206, !dbg !58
  %cusan_tagPart208 = lshr i64 %cusan_ptrInt195, %cusan_dynOff202, !dbg !58
  %cusan_tag209 = and i64 %cusan_tagPart208, 63, !dbg !58
  %cusan_alignMask210 = shl i64 8, %cusan_tag209, !dbg !58
  %cusan_alignMask211 = sub i64 %cusan_alignMask210, 1, !dbg !58
  %cusan_alignMask212 = xor i64 %cusan_alignMask211, -1, !dbg !58
  %cusan_alignedPtrInt213 = and i64 %cusan_rawPtrInt197, %cusan_alignMask212, !dbg !58
  %cusan_alignedPtr214 = inttoptr i64 %cusan_alignedPtrInt213 to ptr, !dbg !58
  %cusan_exactSize215 = load i64, ptr %cusan_alignedPtr214, align 8, !dbg !58
  %cusan_bound216 = add i64 %cusan_rawPtrInt197, 4, !dbg !58
  %cusan_sizeBound217 = add i64 %cusan_alignedPtrInt213, %cusan_exactSize215, !dbg !58
  %cusan_isInvalid218 = icmp ugt i64 %cusan_bound216, %cusan_sizeBound217, !dbg !58
  %cusan_accessOff219 = sub i64 %cusan_rawPtrInt197, %cusan_alignedPtrInt213, !dbg !58
  %cusan_isInvalidLeft220 = icmp slt i64 %cusan_accessOff219, 8, !dbg !58
  %cusan_isInvalid221 = or i1 %cusan_isInvalid218, %cusan_isInvalidLeft220, !dbg !58
  %cusan_isInvalidFinal222 = or i1 %cusan_isInvalid221, %cusan_isInvalidPtr196, !dbg !58
  %cusan_isInvalidOrEpoch223 = or i1 %cusan_isInvalidFinal222, %cusan_isEpochInvalidOrPtr207, !dbg !58
  br i1 %cusan_isInvalidOrEpoch223, label %cusan_warn224, label %mem.cont225, !dbg !58, !prof !18

mem.cont225:                                      ; preds = %cusan_warn224, %mem.cont194
  %60 = load float, ptr %cusan_rawPtr198, align 4, !dbg !58, !tbaa !50, !cusan_instrumented !13
  %61 = fmul contract float %60, 4.000000e+00, !dbg !59
  %62 = fadd contract float %54, %61, !dbg !60
  %63 = fmul contract float %53, 5.000000e+00, !dbg !61
  %64 = fadd contract float %63, %62, !dbg !62
  %65 = fmul contract float %60, 7.000000e+00, !dbg !63
  %66 = fadd contract float %65, %64, !dbg !64
  %67 = fmul contract float %53, 8.000000e+00, !dbg !65
  %68 = fsub contract float %66, %67, !dbg !66
  %69 = fmul contract float %60, 1.000000e+01, !dbg !67
  %70 = fadd contract float %69, %68, !dbg !68
  %71 = add nuw nsw i32 %44, %23, !dbg !69
  %72 = add nuw nsw i32 %71, %47, !dbg !70
  %73 = zext nneg i32 %72 to i64, !dbg !71
  %74 = getelementptr inbounds nuw float, ptr %3, i64 %73, !dbg !71
  %cusan_origPtrInt20 = ptrtoint ptr %3 to i64, !dbg !71
  %cusan_gepPtrInt21 = ptrtoint ptr %74 to i64, !dbg !71
  %cusan_isLocalShifted22 = lshr i64 %cusan_origPtrInt20, 48, !dbg !71
  %cusan_isLocal23 = and i64 %cusan_isLocalShifted22, 1, !dbg !71
  %cusan_dynOff24 = mul i64 %cusan_isLocal23, 8, !dbg !71
  %cusan_dynOff25 = add i64 %cusan_dynOff24, 41, !dbg !71
  %cusan_tagPart26 = lshr i64 %cusan_origPtrInt20, %cusan_dynOff25, !dbg !71
  %cusan_tag27 = and i64 %cusan_tagPart26, 63, !dbg !71
  %cusan_shiftBaseSize28 = add i64 %cusan_tag27, 3, !dbg !71
  %cusan_leastBits29 = xor i64 %cusan_origPtrInt20, %cusan_gepPtrInt21, !dbg !71
  %cusan_isInvalid30 = lshr i64 %cusan_leastBits29, %cusan_shiftBaseSize28, !dbg !71
  %cusan_isInvalidCmp31 = icmp ugt i64 %cusan_isInvalid30, 0, !dbg !71
  %cusan_isInvalidZExt32 = zext i1 %cusan_isInvalidCmp31 to i64, !dbg !71
  %cusan_isInvalidShifted33 = shl i64 %cusan_isInvalidZExt32, 63, !dbg !71
  %cusan_newGEPInt34 = or i64 %cusan_gepPtrInt21, %cusan_isInvalidShifted33, !dbg !71
  %cusan_newGEP35 = inttoptr i64 %cusan_newGEPInt34 to ptr, !dbg !71
  %cusan_ptrInt226 = ptrtoint ptr %cusan_newGEP35 to i64, !dbg !71
  %cusan_isInvalidPtr227 = icmp uge i64 %cusan_ptrInt226, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt228 = and i64 %cusan_ptrInt226, -1152640029630136321, !dbg !71
  %cusan_rawPtr229 = inttoptr i64 %cusan_rawPtrInt228 to ptr, !dbg !71
  %cusan_isLocalShifted230 = lshr i64 %cusan_ptrInt226, 48, !dbg !71
  %cusan_isLocal231 = and i64 %cusan_isLocalShifted230, 1, !dbg !71
  %cusan_dynOff232 = mul i64 %cusan_isLocal231, 8, !dbg !71
  %cusan_dynOff233 = add i64 %cusan_dynOff232, 41, !dbg !71
  %cusan_ptrEpoch234 = lshr i64 %cusan_ptrInt226, 54, !dbg !71
  %cusan_ptrEpochCast235 = trunc i64 %cusan_ptrEpoch234 to i8, !dbg !71
  %cusan_isEpochInvalid236 = icmp ugt i8 %cusan_ptrEpochCast235, %cusan_epochRem, !dbg !71
  %cusan_isLocali1237 = trunc i64 %cusan_isLocal231 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr238 = and i1 %cusan_isEpochInvalid236, %cusan_isLocali1237, !dbg !71
  %cusan_tagPart239 = lshr i64 %cusan_ptrInt226, %cusan_dynOff233, !dbg !71
  %cusan_tag240 = and i64 %cusan_tagPart239, 63, !dbg !71
  %cusan_alignMask241 = shl i64 8, %cusan_tag240, !dbg !71
  %cusan_alignMask242 = sub i64 %cusan_alignMask241, 1, !dbg !71
  %cusan_alignMask243 = xor i64 %cusan_alignMask242, -1, !dbg !71
  %cusan_alignedPtrInt244 = and i64 %cusan_rawPtrInt228, %cusan_alignMask243, !dbg !71
  %cusan_alignedPtr245 = inttoptr i64 %cusan_alignedPtrInt244 to ptr, !dbg !71
  %cusan_exactSize246 = load i64, ptr %cusan_alignedPtr245, align 8, !dbg !71
  %cusan_bound247 = add i64 %cusan_rawPtrInt228, 4, !dbg !71
  %cusan_sizeBound248 = add i64 %cusan_alignedPtrInt244, %cusan_exactSize246, !dbg !71
  %cusan_isInvalid249 = icmp ugt i64 %cusan_bound247, %cusan_sizeBound248, !dbg !71
  %cusan_accessOff250 = sub i64 %cusan_rawPtrInt228, %cusan_alignedPtrInt244, !dbg !71
  %cusan_isInvalidLeft251 = icmp slt i64 %cusan_accessOff250, 8, !dbg !71
  %cusan_isInvalid252 = or i1 %cusan_isInvalid249, %cusan_isInvalidLeft251, !dbg !71
  %cusan_isInvalidFinal253 = or i1 %cusan_isInvalid252, %cusan_isInvalidPtr227, !dbg !71
  %cusan_isInvalidOrEpoch254 = or i1 %cusan_isInvalidFinal253, %cusan_isEpochInvalidOrPtr238, !dbg !71
  br i1 %cusan_isInvalidOrEpoch254, label %cusan_warn255, label %mem.cont256, !dbg !71, !prof !18

mem.cont256:                                      ; preds = %cusan_warn255, %mem.cont225
  %75 = load float, ptr %cusan_rawPtr229, align 4, !dbg !71, !tbaa !50, !cusan_instrumented !13
  %76 = fmul contract float %75, 3.000000e+00, !dbg !72
  %77 = fsub contract float %70, %76, !dbg !73
  %78 = add nuw nsw i32 %71, %46, !dbg !74
  %79 = zext nneg i32 %78 to i64, !dbg !75
  %80 = getelementptr inbounds nuw float, ptr %3, i64 %79, !dbg !75
  %cusan_origPtrInt36 = ptrtoint ptr %3 to i64, !dbg !75
  %cusan_gepPtrInt37 = ptrtoint ptr %80 to i64, !dbg !75
  %cusan_isLocalShifted38 = lshr i64 %cusan_origPtrInt36, 48, !dbg !75
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !75
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !75
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !75
  %cusan_tagPart42 = lshr i64 %cusan_origPtrInt36, %cusan_dynOff41, !dbg !75
  %cusan_tag43 = and i64 %cusan_tagPart42, 63, !dbg !75
  %cusan_shiftBaseSize44 = add i64 %cusan_tag43, 3, !dbg !75
  %cusan_leastBits45 = xor i64 %cusan_origPtrInt36, %cusan_gepPtrInt37, !dbg !75
  %cusan_isInvalid46 = lshr i64 %cusan_leastBits45, %cusan_shiftBaseSize44, !dbg !75
  %cusan_isInvalidCmp47 = icmp ugt i64 %cusan_isInvalid46, 0, !dbg !75
  %cusan_isInvalidZExt48 = zext i1 %cusan_isInvalidCmp47 to i64, !dbg !75
  %cusan_isInvalidShifted49 = shl i64 %cusan_isInvalidZExt48, 63, !dbg !75
  %cusan_newGEPInt50 = or i64 %cusan_gepPtrInt37, %cusan_isInvalidShifted49, !dbg !75
  %cusan_newGEP51 = inttoptr i64 %cusan_newGEPInt50 to ptr, !dbg !75
  %cusan_ptrInt257 = ptrtoint ptr %cusan_newGEP51 to i64, !dbg !75
  %cusan_isInvalidPtr258 = icmp uge i64 %cusan_ptrInt257, -9223372036854775808, !dbg !75
  %cusan_rawPtrInt259 = and i64 %cusan_ptrInt257, -1152640029630136321, !dbg !75
  %cusan_rawPtr260 = inttoptr i64 %cusan_rawPtrInt259 to ptr, !dbg !75
  %cusan_isLocalShifted261 = lshr i64 %cusan_ptrInt257, 48, !dbg !75
  %cusan_isLocal262 = and i64 %cusan_isLocalShifted261, 1, !dbg !75
  %cusan_dynOff263 = mul i64 %cusan_isLocal262, 8, !dbg !75
  %cusan_dynOff264 = add i64 %cusan_dynOff263, 41, !dbg !75
  %cusan_ptrEpoch265 = lshr i64 %cusan_ptrInt257, 54, !dbg !75
  %cusan_ptrEpochCast266 = trunc i64 %cusan_ptrEpoch265 to i8, !dbg !75
  %cusan_isEpochInvalid267 = icmp ugt i8 %cusan_ptrEpochCast266, %cusan_epochRem, !dbg !75
  %cusan_isLocali1268 = trunc i64 %cusan_isLocal262 to i1, !dbg !75
  %cusan_isEpochInvalidOrPtr269 = and i1 %cusan_isEpochInvalid267, %cusan_isLocali1268, !dbg !75
  %cusan_tagPart270 = lshr i64 %cusan_ptrInt257, %cusan_dynOff264, !dbg !75
  %cusan_tag271 = and i64 %cusan_tagPart270, 63, !dbg !75
  %cusan_alignMask272 = shl i64 8, %cusan_tag271, !dbg !75
  %cusan_alignMask273 = sub i64 %cusan_alignMask272, 1, !dbg !75
  %cusan_alignMask274 = xor i64 %cusan_alignMask273, -1, !dbg !75
  %cusan_alignedPtrInt275 = and i64 %cusan_rawPtrInt259, %cusan_alignMask274, !dbg !75
  %cusan_alignedPtr276 = inttoptr i64 %cusan_alignedPtrInt275 to ptr, !dbg !75
  %cusan_exactSize277 = load i64, ptr %cusan_alignedPtr276, align 8, !dbg !75
  %cusan_bound278 = add i64 %cusan_rawPtrInt259, 4, !dbg !75
  %cusan_sizeBound279 = add i64 %cusan_alignedPtrInt275, %cusan_exactSize277, !dbg !75
  %cusan_isInvalid280 = icmp ugt i64 %cusan_bound278, %cusan_sizeBound279, !dbg !75
  %cusan_accessOff281 = sub i64 %cusan_rawPtrInt259, %cusan_alignedPtrInt275, !dbg !75
  %cusan_isInvalidLeft282 = icmp slt i64 %cusan_accessOff281, 8, !dbg !75
  %cusan_isInvalid283 = or i1 %cusan_isInvalid280, %cusan_isInvalidLeft282, !dbg !75
  %cusan_isInvalidFinal284 = or i1 %cusan_isInvalid283, %cusan_isInvalidPtr258, !dbg !75
  %cusan_isInvalidOrEpoch285 = or i1 %cusan_isInvalidFinal284, %cusan_isEpochInvalidOrPtr269, !dbg !75
  br i1 %cusan_isInvalidOrEpoch285, label %cusan_warn286, label %mem.cont287, !dbg !75, !prof !18

mem.cont287:                                      ; preds = %cusan_warn286, %mem.cont256
  %81 = load float, ptr %cusan_rawPtr260, align 4, !dbg !75, !tbaa !50, !cusan_instrumented !13
  %82 = fmul contract float %81, 6.000000e+00, !dbg !76
  %83 = fadd contract float %82, %77, !dbg !77
  %84 = add i32 %46, 256, !dbg !78
  %85 = add nuw nsw i32 %71, %84, !dbg !79
  %86 = zext nneg i32 %85 to i64, !dbg !80
  %87 = getelementptr inbounds nuw float, ptr %3, i64 %86, !dbg !80
  %cusan_origPtrInt52 = ptrtoint ptr %3 to i64, !dbg !80
  %cusan_gepPtrInt53 = ptrtoint ptr %87 to i64, !dbg !80
  %cusan_isLocalShifted54 = lshr i64 %cusan_origPtrInt52, 48, !dbg !80
  %cusan_isLocal55 = and i64 %cusan_isLocalShifted54, 1, !dbg !80
  %cusan_dynOff56 = mul i64 %cusan_isLocal55, 8, !dbg !80
  %cusan_dynOff57 = add i64 %cusan_dynOff56, 41, !dbg !80
  %cusan_tagPart58 = lshr i64 %cusan_origPtrInt52, %cusan_dynOff57, !dbg !80
  %cusan_tag59 = and i64 %cusan_tagPart58, 63, !dbg !80
  %cusan_shiftBaseSize60 = add i64 %cusan_tag59, 3, !dbg !80
  %cusan_leastBits61 = xor i64 %cusan_origPtrInt52, %cusan_gepPtrInt53, !dbg !80
  %cusan_isInvalid62 = lshr i64 %cusan_leastBits61, %cusan_shiftBaseSize60, !dbg !80
  %cusan_isInvalidCmp63 = icmp ugt i64 %cusan_isInvalid62, 0, !dbg !80
  %cusan_isInvalidZExt64 = zext i1 %cusan_isInvalidCmp63 to i64, !dbg !80
  %cusan_isInvalidShifted65 = shl i64 %cusan_isInvalidZExt64, 63, !dbg !80
  %cusan_newGEPInt66 = or i64 %cusan_gepPtrInt53, %cusan_isInvalidShifted65, !dbg !80
  %cusan_newGEP67 = inttoptr i64 %cusan_newGEPInt66 to ptr, !dbg !80
  %cusan_ptrInt288 = ptrtoint ptr %cusan_newGEP67 to i64, !dbg !80
  %cusan_isInvalidPtr289 = icmp uge i64 %cusan_ptrInt288, -9223372036854775808, !dbg !80
  %cusan_rawPtrInt290 = and i64 %cusan_ptrInt288, -1152640029630136321, !dbg !80
  %cusan_rawPtr291 = inttoptr i64 %cusan_rawPtrInt290 to ptr, !dbg !80
  %cusan_isLocalShifted292 = lshr i64 %cusan_ptrInt288, 48, !dbg !80
  %cusan_isLocal293 = and i64 %cusan_isLocalShifted292, 1, !dbg !80
  %cusan_dynOff294 = mul i64 %cusan_isLocal293, 8, !dbg !80
  %cusan_dynOff295 = add i64 %cusan_dynOff294, 41, !dbg !80
  %cusan_ptrEpoch296 = lshr i64 %cusan_ptrInt288, 54, !dbg !80
  %cusan_ptrEpochCast297 = trunc i64 %cusan_ptrEpoch296 to i8, !dbg !80
  %cusan_isEpochInvalid298 = icmp ugt i8 %cusan_ptrEpochCast297, %cusan_epochRem, !dbg !80
  %cusan_isLocali1299 = trunc i64 %cusan_isLocal293 to i1, !dbg !80
  %cusan_isEpochInvalidOrPtr300 = and i1 %cusan_isEpochInvalid298, %cusan_isLocali1299, !dbg !80
  %cusan_tagPart301 = lshr i64 %cusan_ptrInt288, %cusan_dynOff295, !dbg !80
  %cusan_tag302 = and i64 %cusan_tagPart301, 63, !dbg !80
  %cusan_alignMask303 = shl i64 8, %cusan_tag302, !dbg !80
  %cusan_alignMask304 = sub i64 %cusan_alignMask303, 1, !dbg !80
  %cusan_alignMask305 = xor i64 %cusan_alignMask304, -1, !dbg !80
  %cusan_alignedPtrInt306 = and i64 %cusan_rawPtrInt290, %cusan_alignMask305, !dbg !80
  %cusan_alignedPtr307 = inttoptr i64 %cusan_alignedPtrInt306 to ptr, !dbg !80
  %cusan_exactSize308 = load i64, ptr %cusan_alignedPtr307, align 8, !dbg !80
  %cusan_bound309 = add i64 %cusan_rawPtrInt290, 4, !dbg !80
  %cusan_sizeBound310 = add i64 %cusan_alignedPtrInt306, %cusan_exactSize308, !dbg !80
  %cusan_isInvalid311 = icmp ugt i64 %cusan_bound309, %cusan_sizeBound310, !dbg !80
  %cusan_accessOff312 = sub i64 %cusan_rawPtrInt290, %cusan_alignedPtrInt306, !dbg !80
  %cusan_isInvalidLeft313 = icmp slt i64 %cusan_accessOff312, 8, !dbg !80
  %cusan_isInvalid314 = or i1 %cusan_isInvalid311, %cusan_isInvalidLeft313, !dbg !80
  %cusan_isInvalidFinal315 = or i1 %cusan_isInvalid314, %cusan_isInvalidPtr289, !dbg !80
  %cusan_isInvalidOrEpoch316 = or i1 %cusan_isInvalidFinal315, %cusan_isEpochInvalidOrPtr300, !dbg !80
  br i1 %cusan_isInvalidOrEpoch316, label %cusan_warn317, label %mem.cont318, !dbg !80, !prof !18

mem.cont318:                                      ; preds = %cusan_warn317, %mem.cont287
  %88 = load float, ptr %cusan_rawPtr291, align 4, !dbg !80, !tbaa !50, !cusan_instrumented !13
  %89 = fmul contract float %88, 9.000000e+00, !dbg !81
  %90 = fsub contract float %83, %89, !dbg !82
  %91 = add nuw nsw i32 %23, 1, !dbg !83
  %92 = add nuw nsw i32 %48, %91, !dbg !84
  %93 = zext nneg i32 %92 to i64, !dbg !85
  %94 = getelementptr inbounds nuw float, ptr %3, i64 %93, !dbg !85
  %cusan_origPtrInt68 = ptrtoint ptr %3 to i64, !dbg !85
  %cusan_gepPtrInt69 = ptrtoint ptr %94 to i64, !dbg !85
  %cusan_isLocalShifted70 = lshr i64 %cusan_origPtrInt68, 48, !dbg !85
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !85
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 8, !dbg !85
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !85
  %cusan_tagPart74 = lshr i64 %cusan_origPtrInt68, %cusan_dynOff73, !dbg !85
  %cusan_tag75 = and i64 %cusan_tagPart74, 63, !dbg !85
  %cusan_shiftBaseSize76 = add i64 %cusan_tag75, 3, !dbg !85
  %cusan_leastBits77 = xor i64 %cusan_origPtrInt68, %cusan_gepPtrInt69, !dbg !85
  %cusan_isInvalid78 = lshr i64 %cusan_leastBits77, %cusan_shiftBaseSize76, !dbg !85
  %cusan_isInvalidCmp79 = icmp ugt i64 %cusan_isInvalid78, 0, !dbg !85
  %cusan_isInvalidZExt80 = zext i1 %cusan_isInvalidCmp79 to i64, !dbg !85
  %cusan_isInvalidShifted81 = shl i64 %cusan_isInvalidZExt80, 63, !dbg !85
  %cusan_newGEPInt82 = or i64 %cusan_gepPtrInt69, %cusan_isInvalidShifted81, !dbg !85
  %cusan_newGEP83 = inttoptr i64 %cusan_newGEPInt82 to ptr, !dbg !85
  %cusan_ptrInt319 = ptrtoint ptr %cusan_newGEP83 to i64, !dbg !85
  %cusan_isInvalidPtr320 = icmp uge i64 %cusan_ptrInt319, -9223372036854775808, !dbg !85
  %cusan_rawPtrInt321 = and i64 %cusan_ptrInt319, -1152640029630136321, !dbg !85
  %cusan_rawPtr322 = inttoptr i64 %cusan_rawPtrInt321 to ptr, !dbg !85
  %cusan_isLocalShifted323 = lshr i64 %cusan_ptrInt319, 48, !dbg !85
  %cusan_isLocal324 = and i64 %cusan_isLocalShifted323, 1, !dbg !85
  %cusan_dynOff325 = mul i64 %cusan_isLocal324, 8, !dbg !85
  %cusan_dynOff326 = add i64 %cusan_dynOff325, 41, !dbg !85
  %cusan_ptrEpoch327 = lshr i64 %cusan_ptrInt319, 54, !dbg !85
  %cusan_ptrEpochCast328 = trunc i64 %cusan_ptrEpoch327 to i8, !dbg !85
  %cusan_isEpochInvalid329 = icmp ugt i8 %cusan_ptrEpochCast328, %cusan_epochRem, !dbg !85
  %cusan_isLocali1330 = trunc i64 %cusan_isLocal324 to i1, !dbg !85
  %cusan_isEpochInvalidOrPtr331 = and i1 %cusan_isEpochInvalid329, %cusan_isLocali1330, !dbg !85
  %cusan_tagPart332 = lshr i64 %cusan_ptrInt319, %cusan_dynOff326, !dbg !85
  %cusan_tag333 = and i64 %cusan_tagPart332, 63, !dbg !85
  %cusan_alignMask334 = shl i64 8, %cusan_tag333, !dbg !85
  %cusan_alignMask335 = sub i64 %cusan_alignMask334, 1, !dbg !85
  %cusan_alignMask336 = xor i64 %cusan_alignMask335, -1, !dbg !85
  %cusan_alignedPtrInt337 = and i64 %cusan_rawPtrInt321, %cusan_alignMask336, !dbg !85
  %cusan_alignedPtr338 = inttoptr i64 %cusan_alignedPtrInt337 to ptr, !dbg !85
  %cusan_exactSize339 = load i64, ptr %cusan_alignedPtr338, align 8, !dbg !85
  %cusan_bound340 = add i64 %cusan_rawPtrInt321, 4, !dbg !85
  %cusan_sizeBound341 = add i64 %cusan_alignedPtrInt337, %cusan_exactSize339, !dbg !85
  %cusan_isInvalid342 = icmp ugt i64 %cusan_bound340, %cusan_sizeBound341, !dbg !85
  %cusan_accessOff343 = sub i64 %cusan_rawPtrInt321, %cusan_alignedPtrInt337, !dbg !85
  %cusan_isInvalidLeft344 = icmp slt i64 %cusan_accessOff343, 8, !dbg !85
  %cusan_isInvalid345 = or i1 %cusan_isInvalid342, %cusan_isInvalidLeft344, !dbg !85
  %cusan_isInvalidFinal346 = or i1 %cusan_isInvalid345, %cusan_isInvalidPtr320, !dbg !85
  %cusan_isInvalidOrEpoch347 = or i1 %cusan_isInvalidFinal346, %cusan_isEpochInvalidOrPtr331, !dbg !85
  br i1 %cusan_isInvalidOrEpoch347, label %cusan_warn348, label %mem.cont349, !dbg !85, !prof !18

mem.cont349:                                      ; preds = %cusan_warn348, %mem.cont318
  %95 = load float, ptr %cusan_rawPtr322, align 4, !dbg !85, !tbaa !50, !cusan_instrumented !13
  %96 = fmul contract float %95, 2.000000e+00, !dbg !86
  %97 = fadd contract float %96, %90, !dbg !87
  %98 = add nuw nsw i32 %56, %91, !dbg !88
  %99 = zext nneg i32 %98 to i64, !dbg !89
  %100 = getelementptr inbounds nuw float, ptr %3, i64 %99, !dbg !89
  %cusan_origPtrInt84 = ptrtoint ptr %3 to i64, !dbg !89
  %cusan_gepPtrInt85 = ptrtoint ptr %100 to i64, !dbg !89
  %cusan_isLocalShifted86 = lshr i64 %cusan_origPtrInt84, 48, !dbg !89
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1, !dbg !89
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8, !dbg !89
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41, !dbg !89
  %cusan_tagPart90 = lshr i64 %cusan_origPtrInt84, %cusan_dynOff89, !dbg !89
  %cusan_tag91 = and i64 %cusan_tagPart90, 63, !dbg !89
  %cusan_shiftBaseSize92 = add i64 %cusan_tag91, 3, !dbg !89
  %cusan_leastBits93 = xor i64 %cusan_origPtrInt84, %cusan_gepPtrInt85, !dbg !89
  %cusan_isInvalid94 = lshr i64 %cusan_leastBits93, %cusan_shiftBaseSize92, !dbg !89
  %cusan_isInvalidCmp95 = icmp ugt i64 %cusan_isInvalid94, 0, !dbg !89
  %cusan_isInvalidZExt96 = zext i1 %cusan_isInvalidCmp95 to i64, !dbg !89
  %cusan_isInvalidShifted97 = shl i64 %cusan_isInvalidZExt96, 63, !dbg !89
  %cusan_newGEPInt98 = or i64 %cusan_gepPtrInt85, %cusan_isInvalidShifted97, !dbg !89
  %cusan_newGEP99 = inttoptr i64 %cusan_newGEPInt98 to ptr, !dbg !89
  %cusan_ptrInt350 = ptrtoint ptr %cusan_newGEP99 to i64, !dbg !89
  %cusan_isInvalidPtr351 = icmp uge i64 %cusan_ptrInt350, -9223372036854775808, !dbg !89
  %cusan_rawPtrInt352 = and i64 %cusan_ptrInt350, -1152640029630136321, !dbg !89
  %cusan_rawPtr353 = inttoptr i64 %cusan_rawPtrInt352 to ptr, !dbg !89
  %cusan_isLocalShifted354 = lshr i64 %cusan_ptrInt350, 48, !dbg !89
  %cusan_isLocal355 = and i64 %cusan_isLocalShifted354, 1, !dbg !89
  %cusan_dynOff356 = mul i64 %cusan_isLocal355, 8, !dbg !89
  %cusan_dynOff357 = add i64 %cusan_dynOff356, 41, !dbg !89
  %cusan_ptrEpoch358 = lshr i64 %cusan_ptrInt350, 54, !dbg !89
  %cusan_ptrEpochCast359 = trunc i64 %cusan_ptrEpoch358 to i8, !dbg !89
  %cusan_isEpochInvalid360 = icmp ugt i8 %cusan_ptrEpochCast359, %cusan_epochRem, !dbg !89
  %cusan_isLocali1361 = trunc i64 %cusan_isLocal355 to i1, !dbg !89
  %cusan_isEpochInvalidOrPtr362 = and i1 %cusan_isEpochInvalid360, %cusan_isLocali1361, !dbg !89
  %cusan_tagPart363 = lshr i64 %cusan_ptrInt350, %cusan_dynOff357, !dbg !89
  %cusan_tag364 = and i64 %cusan_tagPart363, 63, !dbg !89
  %cusan_alignMask365 = shl i64 8, %cusan_tag364, !dbg !89
  %cusan_alignMask366 = sub i64 %cusan_alignMask365, 1, !dbg !89
  %cusan_alignMask367 = xor i64 %cusan_alignMask366, -1, !dbg !89
  %cusan_alignedPtrInt368 = and i64 %cusan_rawPtrInt352, %cusan_alignMask367, !dbg !89
  %cusan_alignedPtr369 = inttoptr i64 %cusan_alignedPtrInt368 to ptr, !dbg !89
  %cusan_exactSize370 = load i64, ptr %cusan_alignedPtr369, align 8, !dbg !89
  %cusan_bound371 = add i64 %cusan_rawPtrInt352, 4, !dbg !89
  %cusan_sizeBound372 = add i64 %cusan_alignedPtrInt368, %cusan_exactSize370, !dbg !89
  %cusan_isInvalid373 = icmp ugt i64 %cusan_bound371, %cusan_sizeBound372, !dbg !89
  %cusan_accessOff374 = sub i64 %cusan_rawPtrInt352, %cusan_alignedPtrInt368, !dbg !89
  %cusan_isInvalidLeft375 = icmp slt i64 %cusan_accessOff374, 8, !dbg !89
  %cusan_isInvalid376 = or i1 %cusan_isInvalid373, %cusan_isInvalidLeft375, !dbg !89
  %cusan_isInvalidFinal377 = or i1 %cusan_isInvalid376, %cusan_isInvalidPtr351, !dbg !89
  %cusan_isInvalidOrEpoch378 = or i1 %cusan_isInvalidFinal377, %cusan_isEpochInvalidOrPtr362, !dbg !89
  br i1 %cusan_isInvalidOrEpoch378, label %cusan_warn379, label %mem.cont380, !dbg !89, !prof !18

mem.cont380:                                      ; preds = %cusan_warn379, %mem.cont349
  %101 = load float, ptr %cusan_rawPtr353, align 4, !dbg !89, !tbaa !50, !cusan_instrumented !13
  %102 = fmul contract float %101, 4.000000e+00, !dbg !90
  %103 = fadd contract float %102, %97, !dbg !91
  %104 = add nuw nsw i32 %91, %46, !dbg !92
  %105 = add nuw nsw i32 %45, %104, !dbg !93
  %106 = zext nneg i32 %105 to i64, !dbg !94
  %107 = getelementptr inbounds nuw float, ptr %3, i64 %106, !dbg !94
  %cusan_origPtrInt100 = ptrtoint ptr %3 to i64, !dbg !94
  %cusan_gepPtrInt101 = ptrtoint ptr %107 to i64, !dbg !94
  %cusan_isLocalShifted102 = lshr i64 %cusan_origPtrInt100, 48, !dbg !94
  %cusan_isLocal103 = and i64 %cusan_isLocalShifted102, 1, !dbg !94
  %cusan_dynOff104 = mul i64 %cusan_isLocal103, 8, !dbg !94
  %cusan_dynOff105 = add i64 %cusan_dynOff104, 41, !dbg !94
  %cusan_tagPart106 = lshr i64 %cusan_origPtrInt100, %cusan_dynOff105, !dbg !94
  %cusan_tag107 = and i64 %cusan_tagPart106, 63, !dbg !94
  %cusan_shiftBaseSize108 = add i64 %cusan_tag107, 3, !dbg !94
  %cusan_leastBits109 = xor i64 %cusan_origPtrInt100, %cusan_gepPtrInt101, !dbg !94
  %cusan_isInvalid110 = lshr i64 %cusan_leastBits109, %cusan_shiftBaseSize108, !dbg !94
  %cusan_isInvalidCmp111 = icmp ugt i64 %cusan_isInvalid110, 0, !dbg !94
  %cusan_isInvalidZExt112 = zext i1 %cusan_isInvalidCmp111 to i64, !dbg !94
  %cusan_isInvalidShifted113 = shl i64 %cusan_isInvalidZExt112, 63, !dbg !94
  %cusan_newGEPInt114 = or i64 %cusan_gepPtrInt101, %cusan_isInvalidShifted113, !dbg !94
  %cusan_newGEP115 = inttoptr i64 %cusan_newGEPInt114 to ptr, !dbg !94
  %cusan_ptrInt381 = ptrtoint ptr %cusan_newGEP115 to i64, !dbg !94
  %cusan_isInvalidPtr382 = icmp uge i64 %cusan_ptrInt381, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt383 = and i64 %cusan_ptrInt381, -1152640029630136321, !dbg !94
  %cusan_rawPtr384 = inttoptr i64 %cusan_rawPtrInt383 to ptr, !dbg !94
  %cusan_isLocalShifted385 = lshr i64 %cusan_ptrInt381, 48, !dbg !94
  %cusan_isLocal386 = and i64 %cusan_isLocalShifted385, 1, !dbg !94
  %cusan_dynOff387 = mul i64 %cusan_isLocal386, 8, !dbg !94
  %cusan_dynOff388 = add i64 %cusan_dynOff387, 41, !dbg !94
  %cusan_ptrEpoch389 = lshr i64 %cusan_ptrInt381, 54, !dbg !94
  %cusan_ptrEpochCast390 = trunc i64 %cusan_ptrEpoch389 to i8, !dbg !94
  %cusan_isEpochInvalid391 = icmp ugt i8 %cusan_ptrEpochCast390, %cusan_epochRem, !dbg !94
  %cusan_isLocali1392 = trunc i64 %cusan_isLocal386 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr393 = and i1 %cusan_isEpochInvalid391, %cusan_isLocali1392, !dbg !94
  %cusan_tagPart394 = lshr i64 %cusan_ptrInt381, %cusan_dynOff388, !dbg !94
  %cusan_tag395 = and i64 %cusan_tagPart394, 63, !dbg !94
  %cusan_alignMask396 = shl i64 8, %cusan_tag395, !dbg !94
  %cusan_alignMask397 = sub i64 %cusan_alignMask396, 1, !dbg !94
  %cusan_alignMask398 = xor i64 %cusan_alignMask397, -1, !dbg !94
  %cusan_alignedPtrInt399 = and i64 %cusan_rawPtrInt383, %cusan_alignMask398, !dbg !94
  %cusan_alignedPtr400 = inttoptr i64 %cusan_alignedPtrInt399 to ptr, !dbg !94
  %cusan_exactSize401 = load i64, ptr %cusan_alignedPtr400, align 8, !dbg !94
  %cusan_bound402 = add i64 %cusan_rawPtrInt383, 4, !dbg !94
  %cusan_sizeBound403 = add i64 %cusan_alignedPtrInt399, %cusan_exactSize401, !dbg !94
  %cusan_isInvalid404 = icmp ugt i64 %cusan_bound402, %cusan_sizeBound403, !dbg !94
  %cusan_accessOff405 = sub i64 %cusan_rawPtrInt383, %cusan_alignedPtrInt399, !dbg !94
  %cusan_isInvalidLeft406 = icmp slt i64 %cusan_accessOff405, 8, !dbg !94
  %cusan_isInvalid407 = or i1 %cusan_isInvalid404, %cusan_isInvalidLeft406, !dbg !94
  %cusan_isInvalidFinal408 = or i1 %cusan_isInvalid407, %cusan_isInvalidPtr382, !dbg !94
  %cusan_isInvalidOrEpoch409 = or i1 %cusan_isInvalidFinal408, %cusan_isEpochInvalidOrPtr393, !dbg !94
  br i1 %cusan_isInvalidOrEpoch409, label %cusan_warn410, label %mem.cont411, !dbg !94, !prof !18

mem.cont411:                                      ; preds = %cusan_warn410, %mem.cont380
  %108 = load float, ptr %cusan_rawPtr384, align 4, !dbg !94, !tbaa !50, !cusan_instrumented !13
  %109 = fmul contract float %108, 5.000000e+00, !dbg !95
  %110 = fadd contract float %109, %103, !dbg !96
  %111 = add nuw nsw i32 %55, %104, !dbg !97
  %112 = zext nneg i32 %111 to i64, !dbg !98
  %113 = getelementptr inbounds nuw float, ptr %3, i64 %112, !dbg !98
  %cusan_origPtrInt116 = ptrtoint ptr %3 to i64, !dbg !98
  %cusan_gepPtrInt117 = ptrtoint ptr %113 to i64, !dbg !98
  %cusan_isLocalShifted118 = lshr i64 %cusan_origPtrInt116, 48, !dbg !98
  %cusan_isLocal119 = and i64 %cusan_isLocalShifted118, 1, !dbg !98
  %cusan_dynOff120 = mul i64 %cusan_isLocal119, 8, !dbg !98
  %cusan_dynOff121 = add i64 %cusan_dynOff120, 41, !dbg !98
  %cusan_tagPart122 = lshr i64 %cusan_origPtrInt116, %cusan_dynOff121, !dbg !98
  %cusan_tag123 = and i64 %cusan_tagPart122, 63, !dbg !98
  %cusan_shiftBaseSize124 = add i64 %cusan_tag123, 3, !dbg !98
  %cusan_leastBits125 = xor i64 %cusan_origPtrInt116, %cusan_gepPtrInt117, !dbg !98
  %cusan_isInvalid126 = lshr i64 %cusan_leastBits125, %cusan_shiftBaseSize124, !dbg !98
  %cusan_isInvalidCmp127 = icmp ugt i64 %cusan_isInvalid126, 0, !dbg !98
  %cusan_isInvalidZExt128 = zext i1 %cusan_isInvalidCmp127 to i64, !dbg !98
  %cusan_isInvalidShifted129 = shl i64 %cusan_isInvalidZExt128, 63, !dbg !98
  %cusan_newGEPInt130 = or i64 %cusan_gepPtrInt117, %cusan_isInvalidShifted129, !dbg !98
  %cusan_newGEP131 = inttoptr i64 %cusan_newGEPInt130 to ptr, !dbg !98
  %cusan_ptrInt412 = ptrtoint ptr %cusan_newGEP131 to i64, !dbg !98
  %cusan_isInvalidPtr413 = icmp uge i64 %cusan_ptrInt412, -9223372036854775808, !dbg !98
  %cusan_rawPtrInt414 = and i64 %cusan_ptrInt412, -1152640029630136321, !dbg !98
  %cusan_rawPtr415 = inttoptr i64 %cusan_rawPtrInt414 to ptr, !dbg !98
  %cusan_isLocalShifted416 = lshr i64 %cusan_ptrInt412, 48, !dbg !98
  %cusan_isLocal417 = and i64 %cusan_isLocalShifted416, 1, !dbg !98
  %cusan_dynOff418 = mul i64 %cusan_isLocal417, 8, !dbg !98
  %cusan_dynOff419 = add i64 %cusan_dynOff418, 41, !dbg !98
  %cusan_ptrEpoch420 = lshr i64 %cusan_ptrInt412, 54, !dbg !98
  %cusan_ptrEpochCast421 = trunc i64 %cusan_ptrEpoch420 to i8, !dbg !98
  %cusan_isEpochInvalid422 = icmp ugt i8 %cusan_ptrEpochCast421, %cusan_epochRem, !dbg !98
  %cusan_isLocali1423 = trunc i64 %cusan_isLocal417 to i1, !dbg !98
  %cusan_isEpochInvalidOrPtr424 = and i1 %cusan_isEpochInvalid422, %cusan_isLocali1423, !dbg !98
  %cusan_tagPart425 = lshr i64 %cusan_ptrInt412, %cusan_dynOff419, !dbg !98
  %cusan_tag426 = and i64 %cusan_tagPart425, 63, !dbg !98
  %cusan_alignMask427 = shl i64 8, %cusan_tag426, !dbg !98
  %cusan_alignMask428 = sub i64 %cusan_alignMask427, 1, !dbg !98
  %cusan_alignMask429 = xor i64 %cusan_alignMask428, -1, !dbg !98
  %cusan_alignedPtrInt430 = and i64 %cusan_rawPtrInt414, %cusan_alignMask429, !dbg !98
  %cusan_alignedPtr431 = inttoptr i64 %cusan_alignedPtrInt430 to ptr, !dbg !98
  %cusan_exactSize432 = load i64, ptr %cusan_alignedPtr431, align 8, !dbg !98
  %cusan_bound433 = add i64 %cusan_rawPtrInt414, 4, !dbg !98
  %cusan_sizeBound434 = add i64 %cusan_alignedPtrInt430, %cusan_exactSize432, !dbg !98
  %cusan_isInvalid435 = icmp ugt i64 %cusan_bound433, %cusan_sizeBound434, !dbg !98
  %cusan_accessOff436 = sub i64 %cusan_rawPtrInt414, %cusan_alignedPtrInt430, !dbg !98
  %cusan_isInvalidLeft437 = icmp slt i64 %cusan_accessOff436, 8, !dbg !98
  %cusan_isInvalid438 = or i1 %cusan_isInvalid435, %cusan_isInvalidLeft437, !dbg !98
  %cusan_isInvalidFinal439 = or i1 %cusan_isInvalid438, %cusan_isInvalidPtr413, !dbg !98
  %cusan_isInvalidOrEpoch440 = or i1 %cusan_isInvalidFinal439, %cusan_isEpochInvalidOrPtr424, !dbg !98
  br i1 %cusan_isInvalidOrEpoch440, label %cusan_warn441, label %mem.cont442, !dbg !98, !prof !18

mem.cont442:                                      ; preds = %cusan_warn441, %mem.cont411
  %114 = load float, ptr %cusan_rawPtr415, align 4, !dbg !98, !tbaa !50, !cusan_instrumented !13
  %115 = fmul contract float %114, 7.000000e+00, !dbg !99
  %116 = fadd contract float %115, %110, !dbg !100
  %117 = add nuw nsw i32 %84, %91, !dbg !101
  %118 = add nuw nsw i32 %45, %117, !dbg !102
  %119 = zext nneg i32 %118 to i64, !dbg !103
  %120 = getelementptr inbounds nuw float, ptr %3, i64 %119, !dbg !103
  %cusan_origPtrInt132 = ptrtoint ptr %3 to i64, !dbg !103
  %cusan_gepPtrInt133 = ptrtoint ptr %120 to i64, !dbg !103
  %cusan_isLocalShifted134 = lshr i64 %cusan_origPtrInt132, 48, !dbg !103
  %cusan_isLocal135 = and i64 %cusan_isLocalShifted134, 1, !dbg !103
  %cusan_dynOff136 = mul i64 %cusan_isLocal135, 8, !dbg !103
  %cusan_dynOff137 = add i64 %cusan_dynOff136, 41, !dbg !103
  %cusan_tagPart138 = lshr i64 %cusan_origPtrInt132, %cusan_dynOff137, !dbg !103
  %cusan_tag139 = and i64 %cusan_tagPart138, 63, !dbg !103
  %cusan_shiftBaseSize140 = add i64 %cusan_tag139, 3, !dbg !103
  %cusan_leastBits141 = xor i64 %cusan_origPtrInt132, %cusan_gepPtrInt133, !dbg !103
  %cusan_isInvalid142 = lshr i64 %cusan_leastBits141, %cusan_shiftBaseSize140, !dbg !103
  %cusan_isInvalidCmp143 = icmp ugt i64 %cusan_isInvalid142, 0, !dbg !103
  %cusan_isInvalidZExt144 = zext i1 %cusan_isInvalidCmp143 to i64, !dbg !103
  %cusan_isInvalidShifted145 = shl i64 %cusan_isInvalidZExt144, 63, !dbg !103
  %cusan_newGEPInt146 = or i64 %cusan_gepPtrInt133, %cusan_isInvalidShifted145, !dbg !103
  %cusan_newGEP147 = inttoptr i64 %cusan_newGEPInt146 to ptr, !dbg !103
  %cusan_ptrInt443 = ptrtoint ptr %cusan_newGEP147 to i64, !dbg !103
  %cusan_isInvalidPtr444 = icmp uge i64 %cusan_ptrInt443, -9223372036854775808, !dbg !103
  %cusan_rawPtrInt445 = and i64 %cusan_ptrInt443, -1152640029630136321, !dbg !103
  %cusan_rawPtr446 = inttoptr i64 %cusan_rawPtrInt445 to ptr, !dbg !103
  %cusan_isLocalShifted447 = lshr i64 %cusan_ptrInt443, 48, !dbg !103
  %cusan_isLocal448 = and i64 %cusan_isLocalShifted447, 1, !dbg !103
  %cusan_dynOff449 = mul i64 %cusan_isLocal448, 8, !dbg !103
  %cusan_dynOff450 = add i64 %cusan_dynOff449, 41, !dbg !103
  %cusan_ptrEpoch451 = lshr i64 %cusan_ptrInt443, 54, !dbg !103
  %cusan_ptrEpochCast452 = trunc i64 %cusan_ptrEpoch451 to i8, !dbg !103
  %cusan_isEpochInvalid453 = icmp ugt i8 %cusan_ptrEpochCast452, %cusan_epochRem, !dbg !103
  %cusan_isLocali1454 = trunc i64 %cusan_isLocal448 to i1, !dbg !103
  %cusan_isEpochInvalidOrPtr455 = and i1 %cusan_isEpochInvalid453, %cusan_isLocali1454, !dbg !103
  %cusan_tagPart456 = lshr i64 %cusan_ptrInt443, %cusan_dynOff450, !dbg !103
  %cusan_tag457 = and i64 %cusan_tagPart456, 63, !dbg !103
  %cusan_alignMask458 = shl i64 8, %cusan_tag457, !dbg !103
  %cusan_alignMask459 = sub i64 %cusan_alignMask458, 1, !dbg !103
  %cusan_alignMask460 = xor i64 %cusan_alignMask459, -1, !dbg !103
  %cusan_alignedPtrInt461 = and i64 %cusan_rawPtrInt445, %cusan_alignMask460, !dbg !103
  %cusan_alignedPtr462 = inttoptr i64 %cusan_alignedPtrInt461 to ptr, !dbg !103
  %cusan_exactSize463 = load i64, ptr %cusan_alignedPtr462, align 8, !dbg !103
  %cusan_bound464 = add i64 %cusan_rawPtrInt445, 4, !dbg !103
  %cusan_sizeBound465 = add i64 %cusan_alignedPtrInt461, %cusan_exactSize463, !dbg !103
  %cusan_isInvalid466 = icmp ugt i64 %cusan_bound464, %cusan_sizeBound465, !dbg !103
  %cusan_accessOff467 = sub i64 %cusan_rawPtrInt445, %cusan_alignedPtrInt461, !dbg !103
  %cusan_isInvalidLeft468 = icmp slt i64 %cusan_accessOff467, 8, !dbg !103
  %cusan_isInvalid469 = or i1 %cusan_isInvalid466, %cusan_isInvalidLeft468, !dbg !103
  %cusan_isInvalidFinal470 = or i1 %cusan_isInvalid469, %cusan_isInvalidPtr444, !dbg !103
  %cusan_isInvalidOrEpoch471 = or i1 %cusan_isInvalidFinal470, %cusan_isEpochInvalidOrPtr455, !dbg !103
  br i1 %cusan_isInvalidOrEpoch471, label %cusan_warn472, label %mem.cont473, !dbg !103, !prof !18

mem.cont473:                                      ; preds = %cusan_warn472, %mem.cont442
  %121 = load float, ptr %cusan_rawPtr446, align 4, !dbg !103, !tbaa !50, !cusan_instrumented !13
  %122 = fmul contract float %121, 8.000000e+00, !dbg !104
  %123 = fsub contract float %116, %122, !dbg !105
  %124 = add nuw nsw i32 %55, %117, !dbg !106
  %125 = zext nneg i32 %124 to i64, !dbg !107
  %126 = getelementptr inbounds nuw float, ptr %3, i64 %125, !dbg !107
  %cusan_origPtrInt148 = ptrtoint ptr %3 to i64, !dbg !107
  %cusan_gepPtrInt149 = ptrtoint ptr %126 to i64, !dbg !107
  %cusan_isLocalShifted150 = lshr i64 %cusan_origPtrInt148, 48, !dbg !107
  %cusan_isLocal151 = and i64 %cusan_isLocalShifted150, 1, !dbg !107
  %cusan_dynOff152 = mul i64 %cusan_isLocal151, 8, !dbg !107
  %cusan_dynOff153 = add i64 %cusan_dynOff152, 41, !dbg !107
  %cusan_tagPart154 = lshr i64 %cusan_origPtrInt148, %cusan_dynOff153, !dbg !107
  %cusan_tag155 = and i64 %cusan_tagPart154, 63, !dbg !107
  %cusan_shiftBaseSize156 = add i64 %cusan_tag155, 3, !dbg !107
  %cusan_leastBits157 = xor i64 %cusan_origPtrInt148, %cusan_gepPtrInt149, !dbg !107
  %cusan_isInvalid158 = lshr i64 %cusan_leastBits157, %cusan_shiftBaseSize156, !dbg !107
  %cusan_isInvalidCmp159 = icmp ugt i64 %cusan_isInvalid158, 0, !dbg !107
  %cusan_isInvalidZExt160 = zext i1 %cusan_isInvalidCmp159 to i64, !dbg !107
  %cusan_isInvalidShifted161 = shl i64 %cusan_isInvalidZExt160, 63, !dbg !107
  %cusan_newGEPInt162 = or i64 %cusan_gepPtrInt149, %cusan_isInvalidShifted161, !dbg !107
  %cusan_newGEP163 = inttoptr i64 %cusan_newGEPInt162 to ptr, !dbg !107
  %cusan_ptrInt474 = ptrtoint ptr %cusan_newGEP163 to i64, !dbg !107
  %cusan_isInvalidPtr475 = icmp uge i64 %cusan_ptrInt474, -9223372036854775808, !dbg !107
  %cusan_rawPtrInt476 = and i64 %cusan_ptrInt474, -1152640029630136321, !dbg !107
  %cusan_rawPtr477 = inttoptr i64 %cusan_rawPtrInt476 to ptr, !dbg !107
  %cusan_isLocalShifted478 = lshr i64 %cusan_ptrInt474, 48, !dbg !107
  %cusan_isLocal479 = and i64 %cusan_isLocalShifted478, 1, !dbg !107
  %cusan_dynOff480 = mul i64 %cusan_isLocal479, 8, !dbg !107
  %cusan_dynOff481 = add i64 %cusan_dynOff480, 41, !dbg !107
  %cusan_ptrEpoch482 = lshr i64 %cusan_ptrInt474, 54, !dbg !107
  %cusan_ptrEpochCast483 = trunc i64 %cusan_ptrEpoch482 to i8, !dbg !107
  %cusan_isEpochInvalid484 = icmp ugt i8 %cusan_ptrEpochCast483, %cusan_epochRem, !dbg !107
  %cusan_isLocali1485 = trunc i64 %cusan_isLocal479 to i1, !dbg !107
  %cusan_isEpochInvalidOrPtr486 = and i1 %cusan_isEpochInvalid484, %cusan_isLocali1485, !dbg !107
  %cusan_tagPart487 = lshr i64 %cusan_ptrInt474, %cusan_dynOff481, !dbg !107
  %cusan_tag488 = and i64 %cusan_tagPart487, 63, !dbg !107
  %cusan_alignMask489 = shl i64 8, %cusan_tag488, !dbg !107
  %cusan_alignMask490 = sub i64 %cusan_alignMask489, 1, !dbg !107
  %cusan_alignMask491 = xor i64 %cusan_alignMask490, -1, !dbg !107
  %cusan_alignedPtrInt492 = and i64 %cusan_rawPtrInt476, %cusan_alignMask491, !dbg !107
  %cusan_alignedPtr493 = inttoptr i64 %cusan_alignedPtrInt492 to ptr, !dbg !107
  %cusan_exactSize494 = load i64, ptr %cusan_alignedPtr493, align 8, !dbg !107
  %cusan_bound495 = add i64 %cusan_rawPtrInt476, 4, !dbg !107
  %cusan_sizeBound496 = add i64 %cusan_alignedPtrInt492, %cusan_exactSize494, !dbg !107
  %cusan_isInvalid497 = icmp ugt i64 %cusan_bound495, %cusan_sizeBound496, !dbg !107
  %cusan_accessOff498 = sub i64 %cusan_rawPtrInt476, %cusan_alignedPtrInt492, !dbg !107
  %cusan_isInvalidLeft499 = icmp slt i64 %cusan_accessOff498, 8, !dbg !107
  %cusan_isInvalid500 = or i1 %cusan_isInvalid497, %cusan_isInvalidLeft499, !dbg !107
  %cusan_isInvalidFinal501 = or i1 %cusan_isInvalid500, %cusan_isInvalidPtr475, !dbg !107
  %cusan_isInvalidOrEpoch502 = or i1 %cusan_isInvalidFinal501, %cusan_isEpochInvalidOrPtr486, !dbg !107
  br i1 %cusan_isInvalidOrEpoch502, label %cusan_warn503, label %mem.cont504, !dbg !107, !prof !18

mem.cont504:                                      ; preds = %cusan_warn503, %mem.cont473
  %127 = load float, ptr %cusan_rawPtr477, align 4, !dbg !107, !tbaa !50, !cusan_instrumented !13
  %128 = fmul contract float %127, 1.000000e+01, !dbg !108
  %129 = fadd contract float %128, %123, !dbg !109
  %130 = getelementptr inbounds nuw float, ptr %4, i64 %79, !dbg !110
  %cusan_origPtrInt164 = ptrtoint ptr %4 to i64, !dbg !111
  %cusan_gepPtrInt165 = ptrtoint ptr %130 to i64, !dbg !111
  %cusan_isLocalShifted166 = lshr i64 %cusan_origPtrInt164, 48, !dbg !111
  %cusan_isLocal167 = and i64 %cusan_isLocalShifted166, 1, !dbg !111
  %cusan_dynOff168 = mul i64 %cusan_isLocal167, 8, !dbg !111
  %cusan_dynOff169 = add i64 %cusan_dynOff168, 41, !dbg !111
  %cusan_tagPart170 = lshr i64 %cusan_origPtrInt164, %cusan_dynOff169, !dbg !111
  %cusan_tag171 = and i64 %cusan_tagPart170, 63, !dbg !111
  %cusan_shiftBaseSize172 = add i64 %cusan_tag171, 3, !dbg !111
  %cusan_leastBits173 = xor i64 %cusan_origPtrInt164, %cusan_gepPtrInt165, !dbg !111
  %cusan_isInvalid174 = lshr i64 %cusan_leastBits173, %cusan_shiftBaseSize172, !dbg !111
  %cusan_isInvalidCmp175 = icmp ugt i64 %cusan_isInvalid174, 0, !dbg !111
  %cusan_isInvalidZExt176 = zext i1 %cusan_isInvalidCmp175 to i64, !dbg !111
  %cusan_isInvalidShifted177 = shl i64 %cusan_isInvalidZExt176, 63, !dbg !111
  %cusan_newGEPInt178 = or i64 %cusan_gepPtrInt165, %cusan_isInvalidShifted177, !dbg !111
  %cusan_newGEP179 = inttoptr i64 %cusan_newGEPInt178 to ptr, !dbg !111
  %cusan_ptrInt505 = ptrtoint ptr %cusan_newGEP179 to i64, !dbg !111
  %cusan_isInvalidPtr506 = icmp uge i64 %cusan_ptrInt505, -9223372036854775808, !dbg !111
  %cusan_rawPtrInt507 = and i64 %cusan_ptrInt505, -1152640029630136321, !dbg !111
  %cusan_rawPtr508 = inttoptr i64 %cusan_rawPtrInt507 to ptr, !dbg !111
  %cusan_isLocalShifted509 = lshr i64 %cusan_ptrInt505, 48, !dbg !111
  %cusan_isLocal510 = and i64 %cusan_isLocalShifted509, 1, !dbg !111
  %cusan_dynOff511 = mul i64 %cusan_isLocal510, 8, !dbg !111
  %cusan_dynOff512 = add i64 %cusan_dynOff511, 41, !dbg !111
  %cusan_ptrEpoch513 = lshr i64 %cusan_ptrInt505, 54, !dbg !111
  %cusan_ptrEpochCast514 = trunc i64 %cusan_ptrEpoch513 to i8, !dbg !111
  %cusan_isEpochInvalid515 = icmp ugt i8 %cusan_ptrEpochCast514, %cusan_epochRem, !dbg !111
  %cusan_isLocali1516 = trunc i64 %cusan_isLocal510 to i1, !dbg !111
  %cusan_isEpochInvalidOrPtr517 = and i1 %cusan_isEpochInvalid515, %cusan_isLocali1516, !dbg !111
  %cusan_tagPart518 = lshr i64 %cusan_ptrInt505, %cusan_dynOff512, !dbg !111
  %cusan_tag519 = and i64 %cusan_tagPart518, 63, !dbg !111
  %cusan_alignMask520 = shl i64 8, %cusan_tag519, !dbg !111
  %cusan_alignMask521 = sub i64 %cusan_alignMask520, 1, !dbg !111
  %cusan_alignMask522 = xor i64 %cusan_alignMask521, -1, !dbg !111
  %cusan_alignedPtrInt523 = and i64 %cusan_rawPtrInt507, %cusan_alignMask522, !dbg !111
  %cusan_alignedPtr524 = inttoptr i64 %cusan_alignedPtrInt523 to ptr, !dbg !111
  %cusan_exactSize525 = load i64, ptr %cusan_alignedPtr524, align 8, !dbg !111
  %cusan_bound526 = add i64 %cusan_rawPtrInt507, 4, !dbg !111
  %cusan_sizeBound527 = add i64 %cusan_alignedPtrInt523, %cusan_exactSize525, !dbg !111
  %cusan_isInvalid528 = icmp ugt i64 %cusan_bound526, %cusan_sizeBound527, !dbg !111
  %cusan_accessOff529 = sub i64 %cusan_rawPtrInt507, %cusan_alignedPtrInt523, !dbg !111
  %cusan_isInvalidLeft530 = icmp slt i64 %cusan_accessOff529, 8, !dbg !111
  %cusan_isInvalid531 = or i1 %cusan_isInvalid528, %cusan_isInvalidLeft530, !dbg !111
  %cusan_isInvalidFinal532 = or i1 %cusan_isInvalid531, %cusan_isInvalidPtr506, !dbg !111
  %cusan_isInvalidOrEpoch533 = or i1 %cusan_isInvalidFinal532, %cusan_isEpochInvalidOrPtr517, !dbg !111
  br i1 %cusan_isInvalidOrEpoch533, label %cusan_warn534, label %mem.cont535, !dbg !111, !prof !18

mem.cont535:                                      ; preds = %cusan_warn534, %mem.cont504
  store float %129, ptr %cusan_rawPtr508, align 4, !dbg !111, !tbaa !50, !cusan_instrumented !13
  br label %131, !dbg !112

131:                                              ; preds = %mem.cont535, %34, %mem.cont
  ret void, !dbg !113

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn193:                                    ; preds = %43
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !49, !cusan_instrumented !13
  br label %mem.cont194, !dbg !49

cusan_warn224:                                    ; preds = %mem.cont194
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !13
  br label %mem.cont225, !dbg !58

cusan_warn255:                                    ; preds = %mem.cont225
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !13
  br label %mem.cont256, !dbg !71

cusan_warn286:                                    ; preds = %mem.cont256
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !75, !cusan_instrumented !13
  br label %mem.cont287, !dbg !75

cusan_warn317:                                    ; preds = %mem.cont287
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !80, !cusan_instrumented !13
  br label %mem.cont318, !dbg !80

cusan_warn348:                                    ; preds = %mem.cont318
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont349, !dbg !85

cusan_warn379:                                    ; preds = %mem.cont349
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !13
  br label %mem.cont380, !dbg !89

cusan_warn410:                                    ; preds = %mem.cont380
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont411, !dbg !94

cusan_warn441:                                    ; preds = %mem.cont411
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !98, !cusan_instrumented !13
  br label %mem.cont442, !dbg !98

cusan_warn472:                                    ; preds = %mem.cont442
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !103, !cusan_instrumented !13
  br label %mem.cont473, !dbg !103

cusan_warn503:                                    ; preds = %mem.cont473
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !13
  br label %mem.cont504, !dbg !107

cusan_warn534:                                    ; preds = %mem.cont504
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !13
  br label %mem.cont535, !dbg !111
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
!7 = !DIFile(filename: "3DConvolution.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/3DCONV")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "convolution3D_kernel", scope: !7, file: !7, line: 123, type: !12, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 125, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 125, column: 24, scope: !11)
!22 = !DILocation(line: 125, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 125, column: 37, scope: !11)
!26 = !DILocation(line: 125, column: 35, scope: !11)
!27 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 126, column: 11, scope: !11)
!30 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 126, column: 24, scope: !11)
!33 = !DILocation(line: 126, column: 22, scope: !11)
!34 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 126, column: 37, scope: !11)
!37 = !DILocation(line: 126, column: 35, scope: !11)
!38 = !DILocation(line: 140, column: 20, scope: !11)
!39 = !DILocation(line: 140, column: 10, scope: !11)
!40 = !DILocation(line: 140, column: 26, scope: !11)
!41 = !DILocation(line: 140, column: 64, scope: !11)
!42 = !DILocation(line: 140, column: 54, scope: !11)
!43 = !DILocation(line: 140, column: 70, scope: !11)
!44 = !DILocation(line: 143, column: 25, scope: !11)
!45 = !DILocation(line: 143, column: 47, scope: !11)
!46 = !DILocation(line: 143, column: 37, scope: !11)
!47 = !DILocation(line: 143, column: 57, scope: !11)
!48 = !DILocation(line: 143, column: 52, scope: !11)
!49 = !DILocation(line: 143, column: 15, scope: !11)
!50 = !{!51, !51, i64 0}
!51 = !{!"float", !52, i64 0}
!52 = !{!"omnipotent char", !53, i64 0}
!53 = !{!"Simple C++ TBAA"}
!54 = !DILocation(line: 143, column: 13, scope: !11)
!55 = !DILocation(line: 144, column: 25, scope: !11)
!56 = !DILocation(line: 144, column: 37, scope: !11)
!57 = !DILocation(line: 144, column: 52, scope: !11)
!58 = !DILocation(line: 144, column: 15, scope: !11)
!59 = !DILocation(line: 144, column: 13, scope: !11)
!60 = !DILocation(line: 143, column: 63, scope: !11)
!61 = !DILocation(line: 145, column: 13, scope: !11)
!62 = !DILocation(line: 144, column: 63, scope: !11)
!63 = !DILocation(line: 146, column: 13, scope: !11)
!64 = !DILocation(line: 145, column: 63, scope: !11)
!65 = !DILocation(line: 147, column: 13, scope: !11)
!66 = !DILocation(line: 146, column: 63, scope: !11)
!67 = !DILocation(line: 148, column: 13, scope: !11)
!68 = !DILocation(line: 147, column: 63, scope: !11)
!69 = !DILocation(line: 149, column: 37, scope: !11)
!70 = !DILocation(line: 149, column: 52, scope: !11)
!71 = !DILocation(line: 149, column: 15, scope: !11)
!72 = !DILocation(line: 149, column: 13, scope: !11)
!73 = !DILocation(line: 148, column: 63, scope: !11)
!74 = !DILocation(line: 150, column: 52, scope: !11)
!75 = !DILocation(line: 150, column: 15, scope: !11)
!76 = !DILocation(line: 150, column: 13, scope: !11)
!77 = !DILocation(line: 149, column: 63, scope: !11)
!78 = !DILocation(line: 151, column: 47, scope: !11)
!79 = !DILocation(line: 151, column: 52, scope: !11)
!80 = !DILocation(line: 151, column: 15, scope: !11)
!81 = !DILocation(line: 151, column: 13, scope: !11)
!82 = !DILocation(line: 150, column: 63, scope: !11)
!83 = !DILocation(line: 152, column: 57, scope: !11)
!84 = !DILocation(line: 152, column: 52, scope: !11)
!85 = !DILocation(line: 152, column: 15, scope: !11)
!86 = !DILocation(line: 152, column: 13, scope: !11)
!87 = !DILocation(line: 151, column: 63, scope: !11)
!88 = !DILocation(line: 153, column: 52, scope: !11)
!89 = !DILocation(line: 153, column: 15, scope: !11)
!90 = !DILocation(line: 153, column: 13, scope: !11)
!91 = !DILocation(line: 152, column: 63, scope: !11)
!92 = !DILocation(line: 154, column: 37, scope: !11)
!93 = !DILocation(line: 154, column: 52, scope: !11)
!94 = !DILocation(line: 154, column: 15, scope: !11)
!95 = !DILocation(line: 154, column: 13, scope: !11)
!96 = !DILocation(line: 153, column: 63, scope: !11)
!97 = !DILocation(line: 155, column: 52, scope: !11)
!98 = !DILocation(line: 155, column: 15, scope: !11)
!99 = !DILocation(line: 155, column: 13, scope: !11)
!100 = !DILocation(line: 154, column: 63, scope: !11)
!101 = !DILocation(line: 156, column: 37, scope: !11)
!102 = !DILocation(line: 156, column: 52, scope: !11)
!103 = !DILocation(line: 156, column: 15, scope: !11)
!104 = !DILocation(line: 156, column: 13, scope: !11)
!105 = !DILocation(line: 155, column: 63, scope: !11)
!106 = !DILocation(line: 157, column: 52, scope: !11)
!107 = !DILocation(line: 157, column: 15, scope: !11)
!108 = !DILocation(line: 157, column: 13, scope: !11)
!109 = !DILocation(line: 156, column: 63, scope: !11)
!110 = !DILocation(line: 142, column: 5, scope: !11)
!111 = !DILocation(line: 142, column: 35, scope: !11)
!112 = !DILocation(line: 158, column: 3, scope: !11)
!113 = !DILocation(line: 159, column: 1, scope: !11)
