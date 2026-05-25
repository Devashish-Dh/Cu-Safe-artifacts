; ModuleID = '2DConvolution.dev.ll'
source_filename = "2DConvolution.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z20convolution2D_kerneliiPfS_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %16 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid147 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid147, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %19 = mul i32 %17, %18, !dbg !22
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %21 = add i32 %19, %20, !dbg !26
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !27
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !30
  %24 = mul nuw nsw i32 %22, %23, !dbg !33
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !34
  %26 = add nuw nsw i32 %24, %25, !dbg !37
  %27 = add nsw i32 %0, -1, !dbg !38
  %28 = icmp slt i32 %26, %27, !dbg !39
  br i1 %28, label %29, label %96, !dbg !40

29:                                               ; preds = %mem.cont
  %30 = add nsw i32 %1, -1, !dbg !41
  %31 = icmp slt i32 %21, %30, !dbg !42
  %32 = icmp ne i32 %26, 0
  %33 = and i1 %32, %31, !dbg !43
  %34 = icmp sgt i32 %21, 0
  %35 = and i1 %34, %33, !dbg !43
  br i1 %35, label %36, label %96, !dbg !43

36:                                               ; preds = %29
  %37 = mul i32 %26, 40960, !dbg !44
  %38 = add i32 %37, -40960, !dbg !44
  %39 = add nsw i32 %21, -1, !dbg !45
  %40 = add nuw nsw i32 %38, %39, !dbg !46
  %41 = zext nneg i32 %40 to i64, !dbg !47
  %42 = getelementptr inbounds nuw float, ptr %2, i64 %41, !dbg !47
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !47
  %cusan_gepPtrInt = ptrtoint ptr %42 to i64, !dbg !47
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !47
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !47
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !47
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !47
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !47
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !47
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !47
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !47
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !47
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !47
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !47
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !47
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !47
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !47
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !47
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !47
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !47
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !47
  %cusan_isLocalShifted148 = lshr i64 %cusan_ptrInt, 48, !dbg !47
  %cusan_isLocal149 = and i64 %cusan_isLocalShifted148, 1, !dbg !47
  %cusan_dynOff150 = mul i64 %cusan_isLocal149, 8, !dbg !47
  %cusan_dynOff151 = add i64 %cusan_dynOff150, 41, !dbg !47
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !47
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !47
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !47
  %cusan_isLocali1 = trunc i64 %cusan_isLocal149 to i1, !dbg !47
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !47
  %cusan_tagPart152 = lshr i64 %cusan_ptrInt, %cusan_dynOff151, !dbg !47
  %cusan_tag153 = and i64 %cusan_tagPart152, 63, !dbg !47
  %cusan_alignMask = shl i64 8, %cusan_tag153, !dbg !47
  %cusan_alignMask154 = sub i64 %cusan_alignMask, 1, !dbg !47
  %cusan_alignMask155 = xor i64 %cusan_alignMask154, -1, !dbg !47
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask155, !dbg !47
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !47
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !47
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !47
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !47
  %cusan_isInvalid156 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !47
  %cusan_accessOff157 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !47
  %cusan_isInvalidLeft158 = icmp slt i64 %cusan_accessOff157, 8, !dbg !47
  %cusan_isInvalid159 = or i1 %cusan_isInvalid156, %cusan_isInvalidLeft158, !dbg !47
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid159, %cusan_isInvalidPtr, !dbg !47
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !47
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn160, label %mem.cont161, !dbg !47, !prof !18

mem.cont161:                                      ; preds = %cusan_warn160, %36
  %43 = load float, ptr %cusan_rawPtr, align 4, !dbg !47, !tbaa !48, !cusan_instrumented !13
  %44 = fmul contract float %43, 0x3FC99999A0000000, !dbg !52
  %45 = add nuw nsw i32 %38, %21, !dbg !53
  %46 = zext nneg i32 %45 to i64, !dbg !54
  %47 = getelementptr inbounds nuw float, ptr %2, i64 %46, !dbg !54
  %cusan_origPtrInt3 = ptrtoint ptr %2 to i64, !dbg !54
  %cusan_gepPtrInt4 = ptrtoint ptr %47 to i64, !dbg !54
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !54
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !54
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !54
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !54
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !54
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !54
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !54
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !54
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !54
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !54
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !54
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !54
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !54
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !54
  %cusan_ptrInt162 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !54
  %cusan_isInvalidPtr163 = icmp uge i64 %cusan_ptrInt162, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt164 = and i64 %cusan_ptrInt162, -1152640029630136321, !dbg !54
  %cusan_rawPtr165 = inttoptr i64 %cusan_rawPtrInt164 to ptr, !dbg !54
  %cusan_isLocalShifted166 = lshr i64 %cusan_ptrInt162, 48, !dbg !54
  %cusan_isLocal167 = and i64 %cusan_isLocalShifted166, 1, !dbg !54
  %cusan_dynOff168 = mul i64 %cusan_isLocal167, 8, !dbg !54
  %cusan_dynOff169 = add i64 %cusan_dynOff168, 41, !dbg !54
  %cusan_ptrEpoch170 = lshr i64 %cusan_ptrInt162, 54, !dbg !54
  %cusan_ptrEpochCast171 = trunc i64 %cusan_ptrEpoch170 to i8, !dbg !54
  %cusan_isEpochInvalid172 = icmp ugt i8 %cusan_ptrEpochCast171, %cusan_epochRem, !dbg !54
  %cusan_isLocali1173 = trunc i64 %cusan_isLocal167 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr174 = and i1 %cusan_isEpochInvalid172, %cusan_isLocali1173, !dbg !54
  %cusan_tagPart175 = lshr i64 %cusan_ptrInt162, %cusan_dynOff169, !dbg !54
  %cusan_tag176 = and i64 %cusan_tagPart175, 63, !dbg !54
  %cusan_alignMask177 = shl i64 8, %cusan_tag176, !dbg !54
  %cusan_alignMask178 = sub i64 %cusan_alignMask177, 1, !dbg !54
  %cusan_alignMask179 = xor i64 %cusan_alignMask178, -1, !dbg !54
  %cusan_alignedPtrInt180 = and i64 %cusan_rawPtrInt164, %cusan_alignMask179, !dbg !54
  %cusan_alignedPtr181 = inttoptr i64 %cusan_alignedPtrInt180 to ptr, !dbg !54
  %cusan_exactSize182 = load i64, ptr %cusan_alignedPtr181, align 8, !dbg !54
  %cusan_bound183 = add i64 %cusan_rawPtrInt164, 4, !dbg !54
  %cusan_sizeBound184 = add i64 %cusan_alignedPtrInt180, %cusan_exactSize182, !dbg !54
  %cusan_isInvalid185 = icmp ugt i64 %cusan_bound183, %cusan_sizeBound184, !dbg !54
  %cusan_accessOff186 = sub i64 %cusan_rawPtrInt164, %cusan_alignedPtrInt180, !dbg !54
  %cusan_isInvalidLeft187 = icmp slt i64 %cusan_accessOff186, 8, !dbg !54
  %cusan_isInvalid188 = or i1 %cusan_isInvalid185, %cusan_isInvalidLeft187, !dbg !54
  %cusan_isInvalidFinal189 = or i1 %cusan_isInvalid188, %cusan_isInvalidPtr163, !dbg !54
  %cusan_isInvalidOrEpoch190 = or i1 %cusan_isInvalidFinal189, %cusan_isEpochInvalidOrPtr174, !dbg !54
  br i1 %cusan_isInvalidOrEpoch190, label %cusan_warn191, label %mem.cont192, !dbg !54, !prof !18

mem.cont192:                                      ; preds = %cusan_warn191, %mem.cont161
  %48 = load float, ptr %cusan_rawPtr165, align 4, !dbg !54, !tbaa !48, !cusan_instrumented !13
  %49 = fmul contract float %48, 5.000000e-01, !dbg !55
  %50 = fadd contract float %44, %49, !dbg !56
  %51 = add nuw nsw i32 %21, 1, !dbg !57
  %52 = add nuw nsw i32 %38, %51, !dbg !58
  %53 = zext nneg i32 %52 to i64, !dbg !59
  %54 = getelementptr inbounds nuw float, ptr %2, i64 %53, !dbg !59
  %cusan_origPtrInt19 = ptrtoint ptr %2 to i64, !dbg !59
  %cusan_gepPtrInt20 = ptrtoint ptr %54 to i64, !dbg !59
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !59
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !59
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !59
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !59
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !59
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !59
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !59
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !59
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !59
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !59
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !59
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !59
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !59
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !59
  %cusan_ptrInt193 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !59
  %cusan_isInvalidPtr194 = icmp uge i64 %cusan_ptrInt193, -9223372036854775808, !dbg !59
  %cusan_rawPtrInt195 = and i64 %cusan_ptrInt193, -1152640029630136321, !dbg !59
  %cusan_rawPtr196 = inttoptr i64 %cusan_rawPtrInt195 to ptr, !dbg !59
  %cusan_isLocalShifted197 = lshr i64 %cusan_ptrInt193, 48, !dbg !59
  %cusan_isLocal198 = and i64 %cusan_isLocalShifted197, 1, !dbg !59
  %cusan_dynOff199 = mul i64 %cusan_isLocal198, 8, !dbg !59
  %cusan_dynOff200 = add i64 %cusan_dynOff199, 41, !dbg !59
  %cusan_ptrEpoch201 = lshr i64 %cusan_ptrInt193, 54, !dbg !59
  %cusan_ptrEpochCast202 = trunc i64 %cusan_ptrEpoch201 to i8, !dbg !59
  %cusan_isEpochInvalid203 = icmp ugt i8 %cusan_ptrEpochCast202, %cusan_epochRem, !dbg !59
  %cusan_isLocali1204 = trunc i64 %cusan_isLocal198 to i1, !dbg !59
  %cusan_isEpochInvalidOrPtr205 = and i1 %cusan_isEpochInvalid203, %cusan_isLocali1204, !dbg !59
  %cusan_tagPart206 = lshr i64 %cusan_ptrInt193, %cusan_dynOff200, !dbg !59
  %cusan_tag207 = and i64 %cusan_tagPart206, 63, !dbg !59
  %cusan_alignMask208 = shl i64 8, %cusan_tag207, !dbg !59
  %cusan_alignMask209 = sub i64 %cusan_alignMask208, 1, !dbg !59
  %cusan_alignMask210 = xor i64 %cusan_alignMask209, -1, !dbg !59
  %cusan_alignedPtrInt211 = and i64 %cusan_rawPtrInt195, %cusan_alignMask210, !dbg !59
  %cusan_alignedPtr212 = inttoptr i64 %cusan_alignedPtrInt211 to ptr, !dbg !59
  %cusan_exactSize213 = load i64, ptr %cusan_alignedPtr212, align 8, !dbg !59
  %cusan_bound214 = add i64 %cusan_rawPtrInt195, 4, !dbg !59
  %cusan_sizeBound215 = add i64 %cusan_alignedPtrInt211, %cusan_exactSize213, !dbg !59
  %cusan_isInvalid216 = icmp ugt i64 %cusan_bound214, %cusan_sizeBound215, !dbg !59
  %cusan_accessOff217 = sub i64 %cusan_rawPtrInt195, %cusan_alignedPtrInt211, !dbg !59
  %cusan_isInvalidLeft218 = icmp slt i64 %cusan_accessOff217, 8, !dbg !59
  %cusan_isInvalid219 = or i1 %cusan_isInvalid216, %cusan_isInvalidLeft218, !dbg !59
  %cusan_isInvalidFinal220 = or i1 %cusan_isInvalid219, %cusan_isInvalidPtr194, !dbg !59
  %cusan_isInvalidOrEpoch221 = or i1 %cusan_isInvalidFinal220, %cusan_isEpochInvalidOrPtr205, !dbg !59
  br i1 %cusan_isInvalidOrEpoch221, label %cusan_warn222, label %mem.cont223, !dbg !59, !prof !18

mem.cont223:                                      ; preds = %cusan_warn222, %mem.cont192
  %55 = load float, ptr %cusan_rawPtr196, align 4, !dbg !59, !tbaa !48, !cusan_instrumented !13
  %56 = fmul contract float %55, 0x3FE99999A0000000, !dbg !60
  %57 = fsub contract float %50, %56, !dbg !61
  %58 = add nuw nsw i32 %37, %39, !dbg !62
  %59 = zext nneg i32 %58 to i64, !dbg !63
  %60 = getelementptr inbounds nuw float, ptr %2, i64 %59, !dbg !63
  %cusan_origPtrInt35 = ptrtoint ptr %2 to i64, !dbg !63
  %cusan_gepPtrInt36 = ptrtoint ptr %60 to i64, !dbg !63
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !63
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !63
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !63
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !63
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !63
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !63
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !63
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !63
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !63
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !63
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !63
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !63
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !63
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !63
  %cusan_ptrInt224 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !63
  %cusan_isInvalidPtr225 = icmp uge i64 %cusan_ptrInt224, -9223372036854775808, !dbg !63
  %cusan_rawPtrInt226 = and i64 %cusan_ptrInt224, -1152640029630136321, !dbg !63
  %cusan_rawPtr227 = inttoptr i64 %cusan_rawPtrInt226 to ptr, !dbg !63
  %cusan_isLocalShifted228 = lshr i64 %cusan_ptrInt224, 48, !dbg !63
  %cusan_isLocal229 = and i64 %cusan_isLocalShifted228, 1, !dbg !63
  %cusan_dynOff230 = mul i64 %cusan_isLocal229, 8, !dbg !63
  %cusan_dynOff231 = add i64 %cusan_dynOff230, 41, !dbg !63
  %cusan_ptrEpoch232 = lshr i64 %cusan_ptrInt224, 54, !dbg !63
  %cusan_ptrEpochCast233 = trunc i64 %cusan_ptrEpoch232 to i8, !dbg !63
  %cusan_isEpochInvalid234 = icmp ugt i8 %cusan_ptrEpochCast233, %cusan_epochRem, !dbg !63
  %cusan_isLocali1235 = trunc i64 %cusan_isLocal229 to i1, !dbg !63
  %cusan_isEpochInvalidOrPtr236 = and i1 %cusan_isEpochInvalid234, %cusan_isLocali1235, !dbg !63
  %cusan_tagPart237 = lshr i64 %cusan_ptrInt224, %cusan_dynOff231, !dbg !63
  %cusan_tag238 = and i64 %cusan_tagPart237, 63, !dbg !63
  %cusan_alignMask239 = shl i64 8, %cusan_tag238, !dbg !63
  %cusan_alignMask240 = sub i64 %cusan_alignMask239, 1, !dbg !63
  %cusan_alignMask241 = xor i64 %cusan_alignMask240, -1, !dbg !63
  %cusan_alignedPtrInt242 = and i64 %cusan_rawPtrInt226, %cusan_alignMask241, !dbg !63
  %cusan_alignedPtr243 = inttoptr i64 %cusan_alignedPtrInt242 to ptr, !dbg !63
  %cusan_exactSize244 = load i64, ptr %cusan_alignedPtr243, align 8, !dbg !63
  %cusan_bound245 = add i64 %cusan_rawPtrInt226, 4, !dbg !63
  %cusan_sizeBound246 = add i64 %cusan_alignedPtrInt242, %cusan_exactSize244, !dbg !63
  %cusan_isInvalid247 = icmp ugt i64 %cusan_bound245, %cusan_sizeBound246, !dbg !63
  %cusan_accessOff248 = sub i64 %cusan_rawPtrInt226, %cusan_alignedPtrInt242, !dbg !63
  %cusan_isInvalidLeft249 = icmp slt i64 %cusan_accessOff248, 8, !dbg !63
  %cusan_isInvalid250 = or i1 %cusan_isInvalid247, %cusan_isInvalidLeft249, !dbg !63
  %cusan_isInvalidFinal251 = or i1 %cusan_isInvalid250, %cusan_isInvalidPtr225, !dbg !63
  %cusan_isInvalidOrEpoch252 = or i1 %cusan_isInvalidFinal251, %cusan_isEpochInvalidOrPtr236, !dbg !63
  br i1 %cusan_isInvalidOrEpoch252, label %cusan_warn253, label %mem.cont254, !dbg !63, !prof !18

mem.cont254:                                      ; preds = %cusan_warn253, %mem.cont223
  %61 = load float, ptr %cusan_rawPtr227, align 4, !dbg !63, !tbaa !48, !cusan_instrumented !13
  %62 = fmul contract float %61, 0x3FD3333340000000, !dbg !64
  %63 = fsub contract float %57, %62, !dbg !65
  %64 = add nuw nsw i32 %37, %21, !dbg !66
  %65 = zext nneg i32 %64 to i64, !dbg !67
  %66 = getelementptr inbounds nuw float, ptr %2, i64 %65, !dbg !67
  %cusan_origPtrInt51 = ptrtoint ptr %2 to i64, !dbg !67
  %cusan_gepPtrInt52 = ptrtoint ptr %66 to i64, !dbg !67
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !67
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !67
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !67
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !67
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !67
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !67
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !67
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !67
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !67
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !67
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !67
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !67
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !67
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !67
  %cusan_ptrInt255 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !67
  %cusan_isInvalidPtr256 = icmp uge i64 %cusan_ptrInt255, -9223372036854775808, !dbg !67
  %cusan_rawPtrInt257 = and i64 %cusan_ptrInt255, -1152640029630136321, !dbg !67
  %cusan_rawPtr258 = inttoptr i64 %cusan_rawPtrInt257 to ptr, !dbg !67
  %cusan_isLocalShifted259 = lshr i64 %cusan_ptrInt255, 48, !dbg !67
  %cusan_isLocal260 = and i64 %cusan_isLocalShifted259, 1, !dbg !67
  %cusan_dynOff261 = mul i64 %cusan_isLocal260, 8, !dbg !67
  %cusan_dynOff262 = add i64 %cusan_dynOff261, 41, !dbg !67
  %cusan_ptrEpoch263 = lshr i64 %cusan_ptrInt255, 54, !dbg !67
  %cusan_ptrEpochCast264 = trunc i64 %cusan_ptrEpoch263 to i8, !dbg !67
  %cusan_isEpochInvalid265 = icmp ugt i8 %cusan_ptrEpochCast264, %cusan_epochRem, !dbg !67
  %cusan_isLocali1266 = trunc i64 %cusan_isLocal260 to i1, !dbg !67
  %cusan_isEpochInvalidOrPtr267 = and i1 %cusan_isEpochInvalid265, %cusan_isLocali1266, !dbg !67
  %cusan_tagPart268 = lshr i64 %cusan_ptrInt255, %cusan_dynOff262, !dbg !67
  %cusan_tag269 = and i64 %cusan_tagPart268, 63, !dbg !67
  %cusan_alignMask270 = shl i64 8, %cusan_tag269, !dbg !67
  %cusan_alignMask271 = sub i64 %cusan_alignMask270, 1, !dbg !67
  %cusan_alignMask272 = xor i64 %cusan_alignMask271, -1, !dbg !67
  %cusan_alignedPtrInt273 = and i64 %cusan_rawPtrInt257, %cusan_alignMask272, !dbg !67
  %cusan_alignedPtr274 = inttoptr i64 %cusan_alignedPtrInt273 to ptr, !dbg !67
  %cusan_exactSize275 = load i64, ptr %cusan_alignedPtr274, align 8, !dbg !67
  %cusan_bound276 = add i64 %cusan_rawPtrInt257, 4, !dbg !67
  %cusan_sizeBound277 = add i64 %cusan_alignedPtrInt273, %cusan_exactSize275, !dbg !67
  %cusan_isInvalid278 = icmp ugt i64 %cusan_bound276, %cusan_sizeBound277, !dbg !67
  %cusan_accessOff279 = sub i64 %cusan_rawPtrInt257, %cusan_alignedPtrInt273, !dbg !67
  %cusan_isInvalidLeft280 = icmp slt i64 %cusan_accessOff279, 8, !dbg !67
  %cusan_isInvalid281 = or i1 %cusan_isInvalid278, %cusan_isInvalidLeft280, !dbg !67
  %cusan_isInvalidFinal282 = or i1 %cusan_isInvalid281, %cusan_isInvalidPtr256, !dbg !67
  %cusan_isInvalidOrEpoch283 = or i1 %cusan_isInvalidFinal282, %cusan_isEpochInvalidOrPtr267, !dbg !67
  br i1 %cusan_isInvalidOrEpoch283, label %cusan_warn284, label %mem.cont285, !dbg !67, !prof !18

mem.cont285:                                      ; preds = %cusan_warn284, %mem.cont254
  %67 = load float, ptr %cusan_rawPtr258, align 4, !dbg !67, !tbaa !48, !cusan_instrumented !13
  %68 = fmul contract float %67, 0x3FE3333340000000, !dbg !68
  %69 = fadd contract float %63, %68, !dbg !69
  %70 = add nuw nsw i32 %37, %51, !dbg !70
  %71 = zext nneg i32 %70 to i64, !dbg !71
  %72 = getelementptr inbounds nuw float, ptr %2, i64 %71, !dbg !71
  %cusan_origPtrInt67 = ptrtoint ptr %2 to i64, !dbg !71
  %cusan_gepPtrInt68 = ptrtoint ptr %72 to i64, !dbg !71
  %cusan_isLocalShifted69 = lshr i64 %cusan_origPtrInt67, 48, !dbg !71
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !71
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !71
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !71
  %cusan_tagPart73 = lshr i64 %cusan_origPtrInt67, %cusan_dynOff72, !dbg !71
  %cusan_tag74 = and i64 %cusan_tagPart73, 63, !dbg !71
  %cusan_shiftBaseSize75 = add i64 %cusan_tag74, 3, !dbg !71
  %cusan_leastBits76 = xor i64 %cusan_origPtrInt67, %cusan_gepPtrInt68, !dbg !71
  %cusan_isInvalid77 = lshr i64 %cusan_leastBits76, %cusan_shiftBaseSize75, !dbg !71
  %cusan_isInvalidCmp78 = icmp ugt i64 %cusan_isInvalid77, 0, !dbg !71
  %cusan_isInvalidZExt79 = zext i1 %cusan_isInvalidCmp78 to i64, !dbg !71
  %cusan_isInvalidShifted80 = shl i64 %cusan_isInvalidZExt79, 63, !dbg !71
  %cusan_newGEPInt81 = or i64 %cusan_gepPtrInt68, %cusan_isInvalidShifted80, !dbg !71
  %cusan_newGEP82 = inttoptr i64 %cusan_newGEPInt81 to ptr, !dbg !71
  %cusan_ptrInt286 = ptrtoint ptr %cusan_newGEP82 to i64, !dbg !71
  %cusan_isInvalidPtr287 = icmp uge i64 %cusan_ptrInt286, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt288 = and i64 %cusan_ptrInt286, -1152640029630136321, !dbg !71
  %cusan_rawPtr289 = inttoptr i64 %cusan_rawPtrInt288 to ptr, !dbg !71
  %cusan_isLocalShifted290 = lshr i64 %cusan_ptrInt286, 48, !dbg !71
  %cusan_isLocal291 = and i64 %cusan_isLocalShifted290, 1, !dbg !71
  %cusan_dynOff292 = mul i64 %cusan_isLocal291, 8, !dbg !71
  %cusan_dynOff293 = add i64 %cusan_dynOff292, 41, !dbg !71
  %cusan_ptrEpoch294 = lshr i64 %cusan_ptrInt286, 54, !dbg !71
  %cusan_ptrEpochCast295 = trunc i64 %cusan_ptrEpoch294 to i8, !dbg !71
  %cusan_isEpochInvalid296 = icmp ugt i8 %cusan_ptrEpochCast295, %cusan_epochRem, !dbg !71
  %cusan_isLocali1297 = trunc i64 %cusan_isLocal291 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr298 = and i1 %cusan_isEpochInvalid296, %cusan_isLocali1297, !dbg !71
  %cusan_tagPart299 = lshr i64 %cusan_ptrInt286, %cusan_dynOff293, !dbg !71
  %cusan_tag300 = and i64 %cusan_tagPart299, 63, !dbg !71
  %cusan_alignMask301 = shl i64 8, %cusan_tag300, !dbg !71
  %cusan_alignMask302 = sub i64 %cusan_alignMask301, 1, !dbg !71
  %cusan_alignMask303 = xor i64 %cusan_alignMask302, -1, !dbg !71
  %cusan_alignedPtrInt304 = and i64 %cusan_rawPtrInt288, %cusan_alignMask303, !dbg !71
  %cusan_alignedPtr305 = inttoptr i64 %cusan_alignedPtrInt304 to ptr, !dbg !71
  %cusan_exactSize306 = load i64, ptr %cusan_alignedPtr305, align 8, !dbg !71
  %cusan_bound307 = add i64 %cusan_rawPtrInt288, 4, !dbg !71
  %cusan_sizeBound308 = add i64 %cusan_alignedPtrInt304, %cusan_exactSize306, !dbg !71
  %cusan_isInvalid309 = icmp ugt i64 %cusan_bound307, %cusan_sizeBound308, !dbg !71
  %cusan_accessOff310 = sub i64 %cusan_rawPtrInt288, %cusan_alignedPtrInt304, !dbg !71
  %cusan_isInvalidLeft311 = icmp slt i64 %cusan_accessOff310, 8, !dbg !71
  %cusan_isInvalid312 = or i1 %cusan_isInvalid309, %cusan_isInvalidLeft311, !dbg !71
  %cusan_isInvalidFinal313 = or i1 %cusan_isInvalid312, %cusan_isInvalidPtr287, !dbg !71
  %cusan_isInvalidOrEpoch314 = or i1 %cusan_isInvalidFinal313, %cusan_isEpochInvalidOrPtr298, !dbg !71
  br i1 %cusan_isInvalidOrEpoch314, label %cusan_warn315, label %mem.cont316, !dbg !71, !prof !18

mem.cont316:                                      ; preds = %cusan_warn315, %mem.cont285
  %73 = load float, ptr %cusan_rawPtr289, align 4, !dbg !71, !tbaa !48, !cusan_instrumented !13
  %74 = fmul contract float %73, 0x3FECCCCCC0000000, !dbg !72
  %75 = fsub contract float %69, %74, !dbg !73
  %76 = add i32 %37, 40960, !dbg !74
  %77 = add nuw nsw i32 %76, %39, !dbg !75
  %78 = zext nneg i32 %77 to i64, !dbg !76
  %79 = getelementptr inbounds nuw float, ptr %2, i64 %78, !dbg !76
  %cusan_origPtrInt83 = ptrtoint ptr %2 to i64, !dbg !76
  %cusan_gepPtrInt84 = ptrtoint ptr %79 to i64, !dbg !76
  %cusan_isLocalShifted85 = lshr i64 %cusan_origPtrInt83, 48, !dbg !76
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !76
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !76
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !76
  %cusan_tagPart89 = lshr i64 %cusan_origPtrInt83, %cusan_dynOff88, !dbg !76
  %cusan_tag90 = and i64 %cusan_tagPart89, 63, !dbg !76
  %cusan_shiftBaseSize91 = add i64 %cusan_tag90, 3, !dbg !76
  %cusan_leastBits92 = xor i64 %cusan_origPtrInt83, %cusan_gepPtrInt84, !dbg !76
  %cusan_isInvalid93 = lshr i64 %cusan_leastBits92, %cusan_shiftBaseSize91, !dbg !76
  %cusan_isInvalidCmp94 = icmp ugt i64 %cusan_isInvalid93, 0, !dbg !76
  %cusan_isInvalidZExt95 = zext i1 %cusan_isInvalidCmp94 to i64, !dbg !76
  %cusan_isInvalidShifted96 = shl i64 %cusan_isInvalidZExt95, 63, !dbg !76
  %cusan_newGEPInt97 = or i64 %cusan_gepPtrInt84, %cusan_isInvalidShifted96, !dbg !76
  %cusan_newGEP98 = inttoptr i64 %cusan_newGEPInt97 to ptr, !dbg !76
  %cusan_ptrInt317 = ptrtoint ptr %cusan_newGEP98 to i64, !dbg !76
  %cusan_isInvalidPtr318 = icmp uge i64 %cusan_ptrInt317, -9223372036854775808, !dbg !76
  %cusan_rawPtrInt319 = and i64 %cusan_ptrInt317, -1152640029630136321, !dbg !76
  %cusan_rawPtr320 = inttoptr i64 %cusan_rawPtrInt319 to ptr, !dbg !76
  %cusan_isLocalShifted321 = lshr i64 %cusan_ptrInt317, 48, !dbg !76
  %cusan_isLocal322 = and i64 %cusan_isLocalShifted321, 1, !dbg !76
  %cusan_dynOff323 = mul i64 %cusan_isLocal322, 8, !dbg !76
  %cusan_dynOff324 = add i64 %cusan_dynOff323, 41, !dbg !76
  %cusan_ptrEpoch325 = lshr i64 %cusan_ptrInt317, 54, !dbg !76
  %cusan_ptrEpochCast326 = trunc i64 %cusan_ptrEpoch325 to i8, !dbg !76
  %cusan_isEpochInvalid327 = icmp ugt i8 %cusan_ptrEpochCast326, %cusan_epochRem, !dbg !76
  %cusan_isLocali1328 = trunc i64 %cusan_isLocal322 to i1, !dbg !76
  %cusan_isEpochInvalidOrPtr329 = and i1 %cusan_isEpochInvalid327, %cusan_isLocali1328, !dbg !76
  %cusan_tagPart330 = lshr i64 %cusan_ptrInt317, %cusan_dynOff324, !dbg !76
  %cusan_tag331 = and i64 %cusan_tagPart330, 63, !dbg !76
  %cusan_alignMask332 = shl i64 8, %cusan_tag331, !dbg !76
  %cusan_alignMask333 = sub i64 %cusan_alignMask332, 1, !dbg !76
  %cusan_alignMask334 = xor i64 %cusan_alignMask333, -1, !dbg !76
  %cusan_alignedPtrInt335 = and i64 %cusan_rawPtrInt319, %cusan_alignMask334, !dbg !76
  %cusan_alignedPtr336 = inttoptr i64 %cusan_alignedPtrInt335 to ptr, !dbg !76
  %cusan_exactSize337 = load i64, ptr %cusan_alignedPtr336, align 8, !dbg !76
  %cusan_bound338 = add i64 %cusan_rawPtrInt319, 4, !dbg !76
  %cusan_sizeBound339 = add i64 %cusan_alignedPtrInt335, %cusan_exactSize337, !dbg !76
  %cusan_isInvalid340 = icmp ugt i64 %cusan_bound338, %cusan_sizeBound339, !dbg !76
  %cusan_accessOff341 = sub i64 %cusan_rawPtrInt319, %cusan_alignedPtrInt335, !dbg !76
  %cusan_isInvalidLeft342 = icmp slt i64 %cusan_accessOff341, 8, !dbg !76
  %cusan_isInvalid343 = or i1 %cusan_isInvalid340, %cusan_isInvalidLeft342, !dbg !76
  %cusan_isInvalidFinal344 = or i1 %cusan_isInvalid343, %cusan_isInvalidPtr318, !dbg !76
  %cusan_isInvalidOrEpoch345 = or i1 %cusan_isInvalidFinal344, %cusan_isEpochInvalidOrPtr329, !dbg !76
  br i1 %cusan_isInvalidOrEpoch345, label %cusan_warn346, label %mem.cont347, !dbg !76, !prof !18

mem.cont347:                                      ; preds = %cusan_warn346, %mem.cont316
  %80 = load float, ptr %cusan_rawPtr320, align 4, !dbg !76, !tbaa !48, !cusan_instrumented !13
  %81 = fmul contract float %80, 0x3FD99999A0000000, !dbg !77
  %82 = fadd contract float %75, %81, !dbg !78
  %83 = add nuw nsw i32 %76, %21, !dbg !79
  %84 = zext nneg i32 %83 to i64, !dbg !80
  %85 = getelementptr inbounds nuw float, ptr %2, i64 %84, !dbg !80
  %cusan_origPtrInt99 = ptrtoint ptr %2 to i64, !dbg !80
  %cusan_gepPtrInt100 = ptrtoint ptr %85 to i64, !dbg !80
  %cusan_isLocalShifted101 = lshr i64 %cusan_origPtrInt99, 48, !dbg !80
  %cusan_isLocal102 = and i64 %cusan_isLocalShifted101, 1, !dbg !80
  %cusan_dynOff103 = mul i64 %cusan_isLocal102, 8, !dbg !80
  %cusan_dynOff104 = add i64 %cusan_dynOff103, 41, !dbg !80
  %cusan_tagPart105 = lshr i64 %cusan_origPtrInt99, %cusan_dynOff104, !dbg !80
  %cusan_tag106 = and i64 %cusan_tagPart105, 63, !dbg !80
  %cusan_shiftBaseSize107 = add i64 %cusan_tag106, 3, !dbg !80
  %cusan_leastBits108 = xor i64 %cusan_origPtrInt99, %cusan_gepPtrInt100, !dbg !80
  %cusan_isInvalid109 = lshr i64 %cusan_leastBits108, %cusan_shiftBaseSize107, !dbg !80
  %cusan_isInvalidCmp110 = icmp ugt i64 %cusan_isInvalid109, 0, !dbg !80
  %cusan_isInvalidZExt111 = zext i1 %cusan_isInvalidCmp110 to i64, !dbg !80
  %cusan_isInvalidShifted112 = shl i64 %cusan_isInvalidZExt111, 63, !dbg !80
  %cusan_newGEPInt113 = or i64 %cusan_gepPtrInt100, %cusan_isInvalidShifted112, !dbg !80
  %cusan_newGEP114 = inttoptr i64 %cusan_newGEPInt113 to ptr, !dbg !80
  %cusan_ptrInt348 = ptrtoint ptr %cusan_newGEP114 to i64, !dbg !80
  %cusan_isInvalidPtr349 = icmp uge i64 %cusan_ptrInt348, -9223372036854775808, !dbg !80
  %cusan_rawPtrInt350 = and i64 %cusan_ptrInt348, -1152640029630136321, !dbg !80
  %cusan_rawPtr351 = inttoptr i64 %cusan_rawPtrInt350 to ptr, !dbg !80
  %cusan_isLocalShifted352 = lshr i64 %cusan_ptrInt348, 48, !dbg !80
  %cusan_isLocal353 = and i64 %cusan_isLocalShifted352, 1, !dbg !80
  %cusan_dynOff354 = mul i64 %cusan_isLocal353, 8, !dbg !80
  %cusan_dynOff355 = add i64 %cusan_dynOff354, 41, !dbg !80
  %cusan_ptrEpoch356 = lshr i64 %cusan_ptrInt348, 54, !dbg !80
  %cusan_ptrEpochCast357 = trunc i64 %cusan_ptrEpoch356 to i8, !dbg !80
  %cusan_isEpochInvalid358 = icmp ugt i8 %cusan_ptrEpochCast357, %cusan_epochRem, !dbg !80
  %cusan_isLocali1359 = trunc i64 %cusan_isLocal353 to i1, !dbg !80
  %cusan_isEpochInvalidOrPtr360 = and i1 %cusan_isEpochInvalid358, %cusan_isLocali1359, !dbg !80
  %cusan_tagPart361 = lshr i64 %cusan_ptrInt348, %cusan_dynOff355, !dbg !80
  %cusan_tag362 = and i64 %cusan_tagPart361, 63, !dbg !80
  %cusan_alignMask363 = shl i64 8, %cusan_tag362, !dbg !80
  %cusan_alignMask364 = sub i64 %cusan_alignMask363, 1, !dbg !80
  %cusan_alignMask365 = xor i64 %cusan_alignMask364, -1, !dbg !80
  %cusan_alignedPtrInt366 = and i64 %cusan_rawPtrInt350, %cusan_alignMask365, !dbg !80
  %cusan_alignedPtr367 = inttoptr i64 %cusan_alignedPtrInt366 to ptr, !dbg !80
  %cusan_exactSize368 = load i64, ptr %cusan_alignedPtr367, align 8, !dbg !80
  %cusan_bound369 = add i64 %cusan_rawPtrInt350, 4, !dbg !80
  %cusan_sizeBound370 = add i64 %cusan_alignedPtrInt366, %cusan_exactSize368, !dbg !80
  %cusan_isInvalid371 = icmp ugt i64 %cusan_bound369, %cusan_sizeBound370, !dbg !80
  %cusan_accessOff372 = sub i64 %cusan_rawPtrInt350, %cusan_alignedPtrInt366, !dbg !80
  %cusan_isInvalidLeft373 = icmp slt i64 %cusan_accessOff372, 8, !dbg !80
  %cusan_isInvalid374 = or i1 %cusan_isInvalid371, %cusan_isInvalidLeft373, !dbg !80
  %cusan_isInvalidFinal375 = or i1 %cusan_isInvalid374, %cusan_isInvalidPtr349, !dbg !80
  %cusan_isInvalidOrEpoch376 = or i1 %cusan_isInvalidFinal375, %cusan_isEpochInvalidOrPtr360, !dbg !80
  br i1 %cusan_isInvalidOrEpoch376, label %cusan_warn377, label %mem.cont378, !dbg !80, !prof !18

mem.cont378:                                      ; preds = %cusan_warn377, %mem.cont347
  %86 = load float, ptr %cusan_rawPtr351, align 4, !dbg !80, !tbaa !48, !cusan_instrumented !13
  %87 = fmul contract float %86, 0x3FE6666660000000, !dbg !81
  %88 = fadd contract float %82, %87, !dbg !82
  %89 = add nuw nsw i32 %76, %51, !dbg !83
  %90 = zext nneg i32 %89 to i64, !dbg !84
  %91 = getelementptr inbounds nuw float, ptr %2, i64 %90, !dbg !84
  %cusan_origPtrInt115 = ptrtoint ptr %2 to i64, !dbg !84
  %cusan_gepPtrInt116 = ptrtoint ptr %91 to i64, !dbg !84
  %cusan_isLocalShifted117 = lshr i64 %cusan_origPtrInt115, 48, !dbg !84
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !84
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !84
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !84
  %cusan_tagPart121 = lshr i64 %cusan_origPtrInt115, %cusan_dynOff120, !dbg !84
  %cusan_tag122 = and i64 %cusan_tagPart121, 63, !dbg !84
  %cusan_shiftBaseSize123 = add i64 %cusan_tag122, 3, !dbg !84
  %cusan_leastBits124 = xor i64 %cusan_origPtrInt115, %cusan_gepPtrInt116, !dbg !84
  %cusan_isInvalid125 = lshr i64 %cusan_leastBits124, %cusan_shiftBaseSize123, !dbg !84
  %cusan_isInvalidCmp126 = icmp ugt i64 %cusan_isInvalid125, 0, !dbg !84
  %cusan_isInvalidZExt127 = zext i1 %cusan_isInvalidCmp126 to i64, !dbg !84
  %cusan_isInvalidShifted128 = shl i64 %cusan_isInvalidZExt127, 63, !dbg !84
  %cusan_newGEPInt129 = or i64 %cusan_gepPtrInt116, %cusan_isInvalidShifted128, !dbg !84
  %cusan_newGEP130 = inttoptr i64 %cusan_newGEPInt129 to ptr, !dbg !84
  %cusan_ptrInt379 = ptrtoint ptr %cusan_newGEP130 to i64, !dbg !84
  %cusan_isInvalidPtr380 = icmp uge i64 %cusan_ptrInt379, -9223372036854775808, !dbg !84
  %cusan_rawPtrInt381 = and i64 %cusan_ptrInt379, -1152640029630136321, !dbg !84
  %cusan_rawPtr382 = inttoptr i64 %cusan_rawPtrInt381 to ptr, !dbg !84
  %cusan_isLocalShifted383 = lshr i64 %cusan_ptrInt379, 48, !dbg !84
  %cusan_isLocal384 = and i64 %cusan_isLocalShifted383, 1, !dbg !84
  %cusan_dynOff385 = mul i64 %cusan_isLocal384, 8, !dbg !84
  %cusan_dynOff386 = add i64 %cusan_dynOff385, 41, !dbg !84
  %cusan_ptrEpoch387 = lshr i64 %cusan_ptrInt379, 54, !dbg !84
  %cusan_ptrEpochCast388 = trunc i64 %cusan_ptrEpoch387 to i8, !dbg !84
  %cusan_isEpochInvalid389 = icmp ugt i8 %cusan_ptrEpochCast388, %cusan_epochRem, !dbg !84
  %cusan_isLocali1390 = trunc i64 %cusan_isLocal384 to i1, !dbg !84
  %cusan_isEpochInvalidOrPtr391 = and i1 %cusan_isEpochInvalid389, %cusan_isLocali1390, !dbg !84
  %cusan_tagPart392 = lshr i64 %cusan_ptrInt379, %cusan_dynOff386, !dbg !84
  %cusan_tag393 = and i64 %cusan_tagPart392, 63, !dbg !84
  %cusan_alignMask394 = shl i64 8, %cusan_tag393, !dbg !84
  %cusan_alignMask395 = sub i64 %cusan_alignMask394, 1, !dbg !84
  %cusan_alignMask396 = xor i64 %cusan_alignMask395, -1, !dbg !84
  %cusan_alignedPtrInt397 = and i64 %cusan_rawPtrInt381, %cusan_alignMask396, !dbg !84
  %cusan_alignedPtr398 = inttoptr i64 %cusan_alignedPtrInt397 to ptr, !dbg !84
  %cusan_exactSize399 = load i64, ptr %cusan_alignedPtr398, align 8, !dbg !84
  %cusan_bound400 = add i64 %cusan_rawPtrInt381, 4, !dbg !84
  %cusan_sizeBound401 = add i64 %cusan_alignedPtrInt397, %cusan_exactSize399, !dbg !84
  %cusan_isInvalid402 = icmp ugt i64 %cusan_bound400, %cusan_sizeBound401, !dbg !84
  %cusan_accessOff403 = sub i64 %cusan_rawPtrInt381, %cusan_alignedPtrInt397, !dbg !84
  %cusan_isInvalidLeft404 = icmp slt i64 %cusan_accessOff403, 8, !dbg !84
  %cusan_isInvalid405 = or i1 %cusan_isInvalid402, %cusan_isInvalidLeft404, !dbg !84
  %cusan_isInvalidFinal406 = or i1 %cusan_isInvalid405, %cusan_isInvalidPtr380, !dbg !84
  %cusan_isInvalidOrEpoch407 = or i1 %cusan_isInvalidFinal406, %cusan_isEpochInvalidOrPtr391, !dbg !84
  br i1 %cusan_isInvalidOrEpoch407, label %cusan_warn408, label %mem.cont409, !dbg !84, !prof !18

mem.cont409:                                      ; preds = %cusan_warn408, %mem.cont378
  %92 = load float, ptr %cusan_rawPtr382, align 4, !dbg !84, !tbaa !48, !cusan_instrumented !13
  %93 = fmul contract float %92, 0x3FB99999A0000000, !dbg !85
  %94 = fadd contract float %88, %93, !dbg !86
  %95 = getelementptr inbounds nuw float, ptr %3, i64 %65, !dbg !87
  %cusan_origPtrInt131 = ptrtoint ptr %3 to i64, !dbg !88
  %cusan_gepPtrInt132 = ptrtoint ptr %95 to i64, !dbg !88
  %cusan_isLocalShifted133 = lshr i64 %cusan_origPtrInt131, 48, !dbg !88
  %cusan_isLocal134 = and i64 %cusan_isLocalShifted133, 1, !dbg !88
  %cusan_dynOff135 = mul i64 %cusan_isLocal134, 8, !dbg !88
  %cusan_dynOff136 = add i64 %cusan_dynOff135, 41, !dbg !88
  %cusan_tagPart137 = lshr i64 %cusan_origPtrInt131, %cusan_dynOff136, !dbg !88
  %cusan_tag138 = and i64 %cusan_tagPart137, 63, !dbg !88
  %cusan_shiftBaseSize139 = add i64 %cusan_tag138, 3, !dbg !88
  %cusan_leastBits140 = xor i64 %cusan_origPtrInt131, %cusan_gepPtrInt132, !dbg !88
  %cusan_isInvalid141 = lshr i64 %cusan_leastBits140, %cusan_shiftBaseSize139, !dbg !88
  %cusan_isInvalidCmp142 = icmp ugt i64 %cusan_isInvalid141, 0, !dbg !88
  %cusan_isInvalidZExt143 = zext i1 %cusan_isInvalidCmp142 to i64, !dbg !88
  %cusan_isInvalidShifted144 = shl i64 %cusan_isInvalidZExt143, 63, !dbg !88
  %cusan_newGEPInt145 = or i64 %cusan_gepPtrInt132, %cusan_isInvalidShifted144, !dbg !88
  %cusan_newGEP146 = inttoptr i64 %cusan_newGEPInt145 to ptr, !dbg !88
  %cusan_ptrInt410 = ptrtoint ptr %cusan_newGEP146 to i64, !dbg !88
  %cusan_isInvalidPtr411 = icmp uge i64 %cusan_ptrInt410, -9223372036854775808, !dbg !88
  %cusan_rawPtrInt412 = and i64 %cusan_ptrInt410, -1152640029630136321, !dbg !88
  %cusan_rawPtr413 = inttoptr i64 %cusan_rawPtrInt412 to ptr, !dbg !88
  %cusan_isLocalShifted414 = lshr i64 %cusan_ptrInt410, 48, !dbg !88
  %cusan_isLocal415 = and i64 %cusan_isLocalShifted414, 1, !dbg !88
  %cusan_dynOff416 = mul i64 %cusan_isLocal415, 8, !dbg !88
  %cusan_dynOff417 = add i64 %cusan_dynOff416, 41, !dbg !88
  %cusan_ptrEpoch418 = lshr i64 %cusan_ptrInt410, 54, !dbg !88
  %cusan_ptrEpochCast419 = trunc i64 %cusan_ptrEpoch418 to i8, !dbg !88
  %cusan_isEpochInvalid420 = icmp ugt i8 %cusan_ptrEpochCast419, %cusan_epochRem, !dbg !88
  %cusan_isLocali1421 = trunc i64 %cusan_isLocal415 to i1, !dbg !88
  %cusan_isEpochInvalidOrPtr422 = and i1 %cusan_isEpochInvalid420, %cusan_isLocali1421, !dbg !88
  %cusan_tagPart423 = lshr i64 %cusan_ptrInt410, %cusan_dynOff417, !dbg !88
  %cusan_tag424 = and i64 %cusan_tagPart423, 63, !dbg !88
  %cusan_alignMask425 = shl i64 8, %cusan_tag424, !dbg !88
  %cusan_alignMask426 = sub i64 %cusan_alignMask425, 1, !dbg !88
  %cusan_alignMask427 = xor i64 %cusan_alignMask426, -1, !dbg !88
  %cusan_alignedPtrInt428 = and i64 %cusan_rawPtrInt412, %cusan_alignMask427, !dbg !88
  %cusan_alignedPtr429 = inttoptr i64 %cusan_alignedPtrInt428 to ptr, !dbg !88
  %cusan_exactSize430 = load i64, ptr %cusan_alignedPtr429, align 8, !dbg !88
  %cusan_bound431 = add i64 %cusan_rawPtrInt412, 4, !dbg !88
  %cusan_sizeBound432 = add i64 %cusan_alignedPtrInt428, %cusan_exactSize430, !dbg !88
  %cusan_isInvalid433 = icmp ugt i64 %cusan_bound431, %cusan_sizeBound432, !dbg !88
  %cusan_accessOff434 = sub i64 %cusan_rawPtrInt412, %cusan_alignedPtrInt428, !dbg !88
  %cusan_isInvalidLeft435 = icmp slt i64 %cusan_accessOff434, 8, !dbg !88
  %cusan_isInvalid436 = or i1 %cusan_isInvalid433, %cusan_isInvalidLeft435, !dbg !88
  %cusan_isInvalidFinal437 = or i1 %cusan_isInvalid436, %cusan_isInvalidPtr411, !dbg !88
  %cusan_isInvalidOrEpoch438 = or i1 %cusan_isInvalidFinal437, %cusan_isEpochInvalidOrPtr422, !dbg !88
  br i1 %cusan_isInvalidOrEpoch438, label %cusan_warn439, label %mem.cont440, !dbg !88, !prof !18

mem.cont440:                                      ; preds = %cusan_warn439, %mem.cont409
  store float %94, ptr %cusan_rawPtr413, align 4, !dbg !88, !tbaa !48, !cusan_instrumented !13
  br label %96, !dbg !89

96:                                               ; preds = %mem.cont440, %29, %mem.cont
  ret void, !dbg !90

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn160:                                    ; preds = %36
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !47, !cusan_instrumented !13
  br label %mem.cont161, !dbg !47

cusan_warn191:                                    ; preds = %mem.cont161
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !13
  br label %mem.cont192, !dbg !54

cusan_warn222:                                    ; preds = %mem.cont192
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !13
  br label %mem.cont223, !dbg !59

cusan_warn253:                                    ; preds = %mem.cont223
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !13
  br label %mem.cont254, !dbg !63

cusan_warn284:                                    ; preds = %mem.cont254
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !67, !cusan_instrumented !13
  br label %mem.cont285, !dbg !67

cusan_warn315:                                    ; preds = %mem.cont285
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !13
  br label %mem.cont316, !dbg !71

cusan_warn346:                                    ; preds = %mem.cont316
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !76, !cusan_instrumented !13
  br label %mem.cont347, !dbg !76

cusan_warn377:                                    ; preds = %mem.cont347
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !80, !cusan_instrumented !13
  br label %mem.cont378, !dbg !80

cusan_warn408:                                    ; preds = %mem.cont378
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont409, !dbg !84

cusan_warn439:                                    ; preds = %mem.cont409
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !13
  br label %mem.cont440, !dbg !88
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
!7 = !DIFile(filename: "2DConvolution.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/2DCONV")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "convolution2D_kernel", scope: !7, file: !7, line: 99, type: !12, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 101, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 101, column: 24, scope: !11)
!22 = !DILocation(line: 101, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 101, column: 37, scope: !11)
!26 = !DILocation(line: 101, column: 35, scope: !11)
!27 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 102, column: 11, scope: !11)
!30 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 102, column: 24, scope: !11)
!33 = !DILocation(line: 102, column: 22, scope: !11)
!34 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 102, column: 37, scope: !11)
!37 = !DILocation(line: 102, column: 35, scope: !11)
!38 = !DILocation(line: 116, column: 19, scope: !11)
!39 = !DILocation(line: 116, column: 10, scope: !11)
!40 = !DILocation(line: 116, column: 24, scope: !11)
!41 = !DILocation(line: 116, column: 39, scope: !11)
!42 = !DILocation(line: 116, column: 30, scope: !11)
!43 = !DILocation(line: 116, column: 44, scope: !11)
!44 = !DILocation(line: 118, column: 25, scope: !11)
!45 = !DILocation(line: 118, column: 35, scope: !11)
!46 = !DILocation(line: 118, column: 30, scope: !11)
!47 = !DILocation(line: 118, column: 15, scope: !11)
!48 = !{!49, !49, i64 0}
!49 = !{!"float", !50, i64 0}
!50 = !{!"omnipotent char", !51, i64 0}
!51 = !{!"Simple C++ TBAA"}
!52 = !DILocation(line: 118, column: 13, scope: !11)
!53 = !DILocation(line: 118, column: 64, scope: !11)
!54 = !DILocation(line: 118, column: 49, scope: !11)
!55 = !DILocation(line: 118, column: 47, scope: !11)
!56 = !DILocation(line: 118, column: 41, scope: !11)
!57 = !DILocation(line: 119, column: 35, scope: !11)
!58 = !DILocation(line: 119, column: 30, scope: !11)
!59 = !DILocation(line: 119, column: 15, scope: !11)
!60 = !DILocation(line: 119, column: 13, scope: !11)
!61 = !DILocation(line: 118, column: 75, scope: !11)
!62 = !DILocation(line: 119, column: 64, scope: !11)
!63 = !DILocation(line: 119, column: 49, scope: !11)
!64 = !DILocation(line: 119, column: 47, scope: !11)
!65 = !DILocation(line: 119, column: 41, scope: !11)
!66 = !DILocation(line: 120, column: 30, scope: !11)
!67 = !DILocation(line: 120, column: 15, scope: !11)
!68 = !DILocation(line: 120, column: 13, scope: !11)
!69 = !DILocation(line: 119, column: 75, scope: !11)
!70 = !DILocation(line: 120, column: 64, scope: !11)
!71 = !DILocation(line: 120, column: 49, scope: !11)
!72 = !DILocation(line: 120, column: 47, scope: !11)
!73 = !DILocation(line: 120, column: 41, scope: !11)
!74 = !DILocation(line: 121, column: 25, scope: !11)
!75 = !DILocation(line: 121, column: 30, scope: !11)
!76 = !DILocation(line: 121, column: 15, scope: !11)
!77 = !DILocation(line: 121, column: 13, scope: !11)
!78 = !DILocation(line: 120, column: 75, scope: !11)
!79 = !DILocation(line: 121, column: 64, scope: !11)
!80 = !DILocation(line: 121, column: 49, scope: !11)
!81 = !DILocation(line: 121, column: 47, scope: !11)
!82 = !DILocation(line: 121, column: 41, scope: !11)
!83 = !DILocation(line: 122, column: 30, scope: !11)
!84 = !DILocation(line: 122, column: 15, scope: !11)
!85 = !DILocation(line: 122, column: 13, scope: !11)
!86 = !DILocation(line: 121, column: 75, scope: !11)
!87 = !DILocation(line: 117, column: 5, scope: !11)
!88 = !DILocation(line: 117, column: 19, scope: !11)
!89 = !DILocation(line: 123, column: 3, scope: !11)
!90 = !DILocation(line: 124, column: 1, scope: !11)
