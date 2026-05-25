; ModuleID = '3D.dev.ll'
source_filename = "3D.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11hotspotOpt1PfS_S_fiiifffffff(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2, float noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, float noundef %7, float noundef %8, float noundef %9, float noundef %10, float noundef %11, float noundef %12, float noundef %13) local_unnamed_addr #0 !dbg !11 {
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
  %15 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !15
  %16 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !15
  %17 = add i32 %16, %15, !dbg !15
  %18 = add i32 %cusan_tid_x, %17, !dbg !15
  %19 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !15
  %20 = mul i32 %cusan_blk_z, %19, !dbg !15
  %21 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !15
  %22 = add i32 %21, %20, !dbg !15
  %23 = add i32 %cusan_blk_x, %22, !dbg !15
  %24 = mul i32 %23, %blockSize, !dbg !15
  %25 = add i32 %18, %24, !dbg !15
  %cusan_epochIdx = urem i32 %25, 524288, !dbg !15
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !15
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !15
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !15
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !15
  %26 = add i64 %cusan_lowerV, 1, !dbg !15
  %cusan_isInvalidRight = icmp ugt i64 %26, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !15
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !15
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !15
  %cusan_isInvalid364 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !15
  br i1 %cusan_isInvalid364, label %cusan_warn, label %mem.cont, !dbg !15, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %14
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !15
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !15
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !15
  %28 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !20
  %29 = mul i32 %27, %28, !dbg !23
  %30 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !24
  %31 = add i32 %29, %30, !dbg !27
  %32 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !28
  %33 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !31
  %34 = mul nuw nsw i32 %32, %33, !dbg !34
  %35 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !35
  %36 = add nuw nsw i32 %34, %35, !dbg !38
  %37 = mul nsw i32 %4, %36, !dbg !39
  %38 = add nsw i32 %37, %31, !dbg !40
  %39 = mul nsw i32 %5, %4, !dbg !41
  %40 = icmp eq i32 %31, 0, !dbg !42
  %41 = add nsw i32 %38, -1, !dbg !43
  %42 = select i1 %40, i32 %37, i32 %41, !dbg !43
  %43 = add nsw i32 %4, -1, !dbg !44
  %44 = icmp ne i32 %31, %43, !dbg !45
  %45 = zext i1 %44 to i32, !dbg !46
  %46 = add nsw i32 %38, %45, !dbg !46
  %47 = icmp eq i32 %36, 0, !dbg !47
  %48 = sub nsw i32 %38, %4, !dbg !48
  %49 = select i1 %47, i32 %31, i32 %48, !dbg !48
  %50 = add nsw i32 %5, -1, !dbg !49
  %51 = icmp eq i32 %36, %50, !dbg !50
  %52 = select i1 %51, i32 0, i32 %4, !dbg !51
  %53 = add nsw i32 %52, %38, !dbg !51
  %54 = sext i32 %38 to i64, !dbg !52
  %55 = getelementptr inbounds float, ptr %1, i64 %54, !dbg !52
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !52
  %cusan_gepPtrInt = ptrtoint ptr %55 to i64, !dbg !52
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !52
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !52
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !52
  %cusan_dynOff43 = add i64 %cusan_dynOff, 41, !dbg !52
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff43, !dbg !52
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !52
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !52
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !52
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !52
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !52
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !52
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !52
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !52
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !52
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !52
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !52
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !52
  %cusan_isLocalShifted365 = lshr i64 %cusan_ptrInt, 48, !dbg !52
  %cusan_isLocal366 = and i64 %cusan_isLocalShifted365, 1, !dbg !52
  %cusan_dynOff367 = mul i64 %cusan_isLocal366, 8, !dbg !52
  %cusan_dynOff368 = add i64 %cusan_dynOff367, 41, !dbg !52
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !52
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !52
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !52
  %cusan_isLocali1 = trunc i64 %cusan_isLocal366 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !52
  %cusan_tagPart369 = lshr i64 %cusan_ptrInt, %cusan_dynOff368, !dbg !52
  %cusan_tag370 = and i64 %cusan_tagPart369, 63, !dbg !52
  %cusan_alignMask = shl i64 8, %cusan_tag370, !dbg !52
  %cusan_alignMask371 = sub i64 %cusan_alignMask, 1, !dbg !52
  %cusan_alignMask372 = xor i64 %cusan_alignMask371, -1, !dbg !52
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask372, !dbg !52
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !52
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !52
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !52
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !52
  %cusan_isInvalid373 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !52
  %cusan_accessOff374 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !52
  %cusan_isInvalidLeft375 = icmp slt i64 %cusan_accessOff374, 8, !dbg !52
  %cusan_isInvalid376 = or i1 %cusan_isInvalid373, %cusan_isInvalidLeft375, !dbg !52
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid376, %cusan_isInvalidPtr, !dbg !52
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !52
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn377, label %mem.cont378, !dbg !52, !prof !19

mem.cont378:                                      ; preds = %cusan_warn377, %mem.cont
  %56 = load float, ptr %cusan_rawPtr, align 4, !dbg !52, !tbaa !53, !cusan_instrumented !14
  %57 = add nsw i32 %38, %39, !dbg !57
  %58 = sext i32 %57 to i64, !dbg !58
  %59 = getelementptr inbounds float, ptr %1, i64 %58, !dbg !58
  %cusan_origPtrInt44 = ptrtoint ptr %1 to i64, !dbg !58
  %cusan_gepPtrInt45 = ptrtoint ptr %59 to i64, !dbg !58
  %cusan_isLocalShifted46 = lshr i64 %cusan_origPtrInt44, 48, !dbg !58
  %cusan_isLocal47 = and i64 %cusan_isLocalShifted46, 1, !dbg !58
  %cusan_dynOff48 = mul i64 %cusan_isLocal47, 8, !dbg !58
  %cusan_dynOff49 = add i64 %cusan_dynOff48, 41, !dbg !58
  %cusan_tagPart50 = lshr i64 %cusan_origPtrInt44, %cusan_dynOff49, !dbg !58
  %cusan_tag51 = and i64 %cusan_tagPart50, 63, !dbg !58
  %cusan_shiftBaseSize52 = add i64 %cusan_tag51, 3, !dbg !58
  %cusan_leastBits53 = xor i64 %cusan_origPtrInt44, %cusan_gepPtrInt45, !dbg !58
  %cusan_isInvalid54 = lshr i64 %cusan_leastBits53, %cusan_shiftBaseSize52, !dbg !58
  %cusan_isInvalidCmp55 = icmp ugt i64 %cusan_isInvalid54, 0, !dbg !58
  %cusan_isInvalidZExt56 = zext i1 %cusan_isInvalidCmp55 to i64, !dbg !58
  %cusan_isInvalidShifted57 = shl i64 %cusan_isInvalidZExt56, 63, !dbg !58
  %cusan_newGEPInt58 = or i64 %cusan_gepPtrInt45, %cusan_isInvalidShifted57, !dbg !58
  %cusan_newGEP59 = inttoptr i64 %cusan_newGEPInt58 to ptr, !dbg !58
  %cusan_ptrInt379 = ptrtoint ptr %cusan_newGEP59 to i64, !dbg !58
  %cusan_isInvalidPtr380 = icmp uge i64 %cusan_ptrInt379, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt381 = and i64 %cusan_ptrInt379, -1152640029630136321, !dbg !58
  %cusan_rawPtr382 = inttoptr i64 %cusan_rawPtrInt381 to ptr, !dbg !58
  %cusan_isLocalShifted383 = lshr i64 %cusan_ptrInt379, 48, !dbg !58
  %cusan_isLocal384 = and i64 %cusan_isLocalShifted383, 1, !dbg !58
  %cusan_dynOff385 = mul i64 %cusan_isLocal384, 8, !dbg !58
  %cusan_dynOff386 = add i64 %cusan_dynOff385, 41, !dbg !58
  %cusan_ptrEpoch387 = lshr i64 %cusan_ptrInt379, 54, !dbg !58
  %cusan_ptrEpochCast388 = trunc i64 %cusan_ptrEpoch387 to i8, !dbg !58
  %cusan_isEpochInvalid389 = icmp ugt i8 %cusan_ptrEpochCast388, %cusan_epochRem, !dbg !58
  %cusan_isLocali1390 = trunc i64 %cusan_isLocal384 to i1, !dbg !58
  %cusan_isEpochInvalidOrPtr391 = and i1 %cusan_isEpochInvalid389, %cusan_isLocali1390, !dbg !58
  %cusan_tagPart392 = lshr i64 %cusan_ptrInt379, %cusan_dynOff386, !dbg !58
  %cusan_tag393 = and i64 %cusan_tagPart392, 63, !dbg !58
  %cusan_alignMask394 = shl i64 8, %cusan_tag393, !dbg !58
  %cusan_alignMask395 = sub i64 %cusan_alignMask394, 1, !dbg !58
  %cusan_alignMask396 = xor i64 %cusan_alignMask395, -1, !dbg !58
  %cusan_alignedPtrInt397 = and i64 %cusan_rawPtrInt381, %cusan_alignMask396, !dbg !58
  %cusan_alignedPtr398 = inttoptr i64 %cusan_alignedPtrInt397 to ptr, !dbg !58
  %cusan_exactSize399 = load i64, ptr %cusan_alignedPtr398, align 8, !dbg !58
  %cusan_bound400 = add i64 %cusan_rawPtrInt381, 4, !dbg !58
  %cusan_sizeBound401 = add i64 %cusan_alignedPtrInt397, %cusan_exactSize399, !dbg !58
  %cusan_isInvalid402 = icmp ugt i64 %cusan_bound400, %cusan_sizeBound401, !dbg !58
  %cusan_accessOff403 = sub i64 %cusan_rawPtrInt381, %cusan_alignedPtrInt397, !dbg !58
  %cusan_isInvalidLeft404 = icmp slt i64 %cusan_accessOff403, 8, !dbg !58
  %cusan_isInvalid405 = or i1 %cusan_isInvalid402, %cusan_isInvalidLeft404, !dbg !58
  %cusan_isInvalidFinal406 = or i1 %cusan_isInvalid405, %cusan_isInvalidPtr380, !dbg !58
  %cusan_isInvalidOrEpoch407 = or i1 %cusan_isInvalidFinal406, %cusan_isEpochInvalidOrPtr391, !dbg !58
  br i1 %cusan_isInvalidOrEpoch407, label %cusan_warn408, label %mem.cont409, !dbg !58, !prof !19

mem.cont409:                                      ; preds = %cusan_warn408, %mem.cont378
  %60 = load float, ptr %cusan_rawPtr382, align 4, !dbg !58, !tbaa !53, !cusan_instrumented !14
  %61 = fmul contract float %13, %56, !dbg !59
  %62 = sext i32 %42 to i64, !dbg !60
  %63 = getelementptr inbounds float, ptr %1, i64 %62, !dbg !60
  %cusan_origPtrInt60 = ptrtoint ptr %1 to i64, !dbg !60
  %cusan_gepPtrInt61 = ptrtoint ptr %63 to i64, !dbg !60
  %cusan_isLocalShifted62 = lshr i64 %cusan_origPtrInt60, 48, !dbg !60
  %cusan_isLocal63 = and i64 %cusan_isLocalShifted62, 1, !dbg !60
  %cusan_dynOff64 = mul i64 %cusan_isLocal63, 8, !dbg !60
  %cusan_dynOff65 = add i64 %cusan_dynOff64, 41, !dbg !60
  %cusan_tagPart66 = lshr i64 %cusan_origPtrInt60, %cusan_dynOff65, !dbg !60
  %cusan_tag67 = and i64 %cusan_tagPart66, 63, !dbg !60
  %cusan_shiftBaseSize68 = add i64 %cusan_tag67, 3, !dbg !60
  %cusan_leastBits69 = xor i64 %cusan_origPtrInt60, %cusan_gepPtrInt61, !dbg !60
  %cusan_isInvalid70 = lshr i64 %cusan_leastBits69, %cusan_shiftBaseSize68, !dbg !60
  %cusan_isInvalidCmp71 = icmp ugt i64 %cusan_isInvalid70, 0, !dbg !60
  %cusan_isInvalidZExt72 = zext i1 %cusan_isInvalidCmp71 to i64, !dbg !60
  %cusan_isInvalidShifted73 = shl i64 %cusan_isInvalidZExt72, 63, !dbg !60
  %cusan_newGEPInt74 = or i64 %cusan_gepPtrInt61, %cusan_isInvalidShifted73, !dbg !60
  %cusan_newGEP75 = inttoptr i64 %cusan_newGEPInt74 to ptr, !dbg !60
  %cusan_ptrInt410 = ptrtoint ptr %cusan_newGEP75 to i64, !dbg !60
  %cusan_isInvalidPtr411 = icmp uge i64 %cusan_ptrInt410, -9223372036854775808, !dbg !60
  %cusan_rawPtrInt412 = and i64 %cusan_ptrInt410, -1152640029630136321, !dbg !60
  %cusan_rawPtr413 = inttoptr i64 %cusan_rawPtrInt412 to ptr, !dbg !60
  %cusan_isLocalShifted414 = lshr i64 %cusan_ptrInt410, 48, !dbg !60
  %cusan_isLocal415 = and i64 %cusan_isLocalShifted414, 1, !dbg !60
  %cusan_dynOff416 = mul i64 %cusan_isLocal415, 8, !dbg !60
  %cusan_dynOff417 = add i64 %cusan_dynOff416, 41, !dbg !60
  %cusan_ptrEpoch418 = lshr i64 %cusan_ptrInt410, 54, !dbg !60
  %cusan_ptrEpochCast419 = trunc i64 %cusan_ptrEpoch418 to i8, !dbg !60
  %cusan_isEpochInvalid420 = icmp ugt i8 %cusan_ptrEpochCast419, %cusan_epochRem, !dbg !60
  %cusan_isLocali1421 = trunc i64 %cusan_isLocal415 to i1, !dbg !60
  %cusan_isEpochInvalidOrPtr422 = and i1 %cusan_isEpochInvalid420, %cusan_isLocali1421, !dbg !60
  %cusan_tagPart423 = lshr i64 %cusan_ptrInt410, %cusan_dynOff417, !dbg !60
  %cusan_tag424 = and i64 %cusan_tagPart423, 63, !dbg !60
  %cusan_alignMask425 = shl i64 8, %cusan_tag424, !dbg !60
  %cusan_alignMask426 = sub i64 %cusan_alignMask425, 1, !dbg !60
  %cusan_alignMask427 = xor i64 %cusan_alignMask426, -1, !dbg !60
  %cusan_alignedPtrInt428 = and i64 %cusan_rawPtrInt412, %cusan_alignMask427, !dbg !60
  %cusan_alignedPtr429 = inttoptr i64 %cusan_alignedPtrInt428 to ptr, !dbg !60
  %cusan_exactSize430 = load i64, ptr %cusan_alignedPtr429, align 8, !dbg !60
  %cusan_bound431 = add i64 %cusan_rawPtrInt412, 4, !dbg !60
  %cusan_sizeBound432 = add i64 %cusan_alignedPtrInt428, %cusan_exactSize430, !dbg !60
  %cusan_isInvalid433 = icmp ugt i64 %cusan_bound431, %cusan_sizeBound432, !dbg !60
  %cusan_accessOff434 = sub i64 %cusan_rawPtrInt412, %cusan_alignedPtrInt428, !dbg !60
  %cusan_isInvalidLeft435 = icmp slt i64 %cusan_accessOff434, 8, !dbg !60
  %cusan_isInvalid436 = or i1 %cusan_isInvalid433, %cusan_isInvalidLeft435, !dbg !60
  %cusan_isInvalidFinal437 = or i1 %cusan_isInvalid436, %cusan_isInvalidPtr411, !dbg !60
  %cusan_isInvalidOrEpoch438 = or i1 %cusan_isInvalidFinal437, %cusan_isEpochInvalidOrPtr422, !dbg !60
  br i1 %cusan_isInvalidOrEpoch438, label %cusan_warn439, label %mem.cont440, !dbg !60, !prof !19

mem.cont440:                                      ; preds = %cusan_warn439, %mem.cont409
  %64 = load float, ptr %cusan_rawPtr413, align 4, !dbg !60, !tbaa !53, !cusan_instrumented !14
  %65 = fmul contract float %8, %64, !dbg !61
  %66 = fadd contract float %61, %65, !dbg !62
  %67 = sext i32 %46 to i64, !dbg !63
  %68 = getelementptr inbounds float, ptr %1, i64 %67, !dbg !63
  %cusan_origPtrInt76 = ptrtoint ptr %1 to i64, !dbg !63
  %cusan_gepPtrInt77 = ptrtoint ptr %68 to i64, !dbg !63
  %cusan_isLocalShifted78 = lshr i64 %cusan_origPtrInt76, 48, !dbg !63
  %cusan_isLocal79 = and i64 %cusan_isLocalShifted78, 1, !dbg !63
  %cusan_dynOff80 = mul i64 %cusan_isLocal79, 8, !dbg !63
  %cusan_dynOff81 = add i64 %cusan_dynOff80, 41, !dbg !63
  %cusan_tagPart82 = lshr i64 %cusan_origPtrInt76, %cusan_dynOff81, !dbg !63
  %cusan_tag83 = and i64 %cusan_tagPart82, 63, !dbg !63
  %cusan_shiftBaseSize84 = add i64 %cusan_tag83, 3, !dbg !63
  %cusan_leastBits85 = xor i64 %cusan_origPtrInt76, %cusan_gepPtrInt77, !dbg !63
  %cusan_isInvalid86 = lshr i64 %cusan_leastBits85, %cusan_shiftBaseSize84, !dbg !63
  %cusan_isInvalidCmp87 = icmp ugt i64 %cusan_isInvalid86, 0, !dbg !63
  %cusan_isInvalidZExt88 = zext i1 %cusan_isInvalidCmp87 to i64, !dbg !63
  %cusan_isInvalidShifted89 = shl i64 %cusan_isInvalidZExt88, 63, !dbg !63
  %cusan_newGEPInt90 = or i64 %cusan_gepPtrInt77, %cusan_isInvalidShifted89, !dbg !63
  %cusan_newGEP91 = inttoptr i64 %cusan_newGEPInt90 to ptr, !dbg !63
  %cusan_ptrInt441 = ptrtoint ptr %cusan_newGEP91 to i64, !dbg !63
  %cusan_isInvalidPtr442 = icmp uge i64 %cusan_ptrInt441, -9223372036854775808, !dbg !63
  %cusan_rawPtrInt443 = and i64 %cusan_ptrInt441, -1152640029630136321, !dbg !63
  %cusan_rawPtr444 = inttoptr i64 %cusan_rawPtrInt443 to ptr, !dbg !63
  %cusan_isLocalShifted445 = lshr i64 %cusan_ptrInt441, 48, !dbg !63
  %cusan_isLocal446 = and i64 %cusan_isLocalShifted445, 1, !dbg !63
  %cusan_dynOff447 = mul i64 %cusan_isLocal446, 8, !dbg !63
  %cusan_dynOff448 = add i64 %cusan_dynOff447, 41, !dbg !63
  %cusan_ptrEpoch449 = lshr i64 %cusan_ptrInt441, 54, !dbg !63
  %cusan_ptrEpochCast450 = trunc i64 %cusan_ptrEpoch449 to i8, !dbg !63
  %cusan_isEpochInvalid451 = icmp ugt i8 %cusan_ptrEpochCast450, %cusan_epochRem, !dbg !63
  %cusan_isLocali1452 = trunc i64 %cusan_isLocal446 to i1, !dbg !63
  %cusan_isEpochInvalidOrPtr453 = and i1 %cusan_isEpochInvalid451, %cusan_isLocali1452, !dbg !63
  %cusan_tagPart454 = lshr i64 %cusan_ptrInt441, %cusan_dynOff448, !dbg !63
  %cusan_tag455 = and i64 %cusan_tagPart454, 63, !dbg !63
  %cusan_alignMask456 = shl i64 8, %cusan_tag455, !dbg !63
  %cusan_alignMask457 = sub i64 %cusan_alignMask456, 1, !dbg !63
  %cusan_alignMask458 = xor i64 %cusan_alignMask457, -1, !dbg !63
  %cusan_alignedPtrInt459 = and i64 %cusan_rawPtrInt443, %cusan_alignMask458, !dbg !63
  %cusan_alignedPtr460 = inttoptr i64 %cusan_alignedPtrInt459 to ptr, !dbg !63
  %cusan_exactSize461 = load i64, ptr %cusan_alignedPtr460, align 8, !dbg !63
  %cusan_bound462 = add i64 %cusan_rawPtrInt443, 4, !dbg !63
  %cusan_sizeBound463 = add i64 %cusan_alignedPtrInt459, %cusan_exactSize461, !dbg !63
  %cusan_isInvalid464 = icmp ugt i64 %cusan_bound462, %cusan_sizeBound463, !dbg !63
  %cusan_accessOff465 = sub i64 %cusan_rawPtrInt443, %cusan_alignedPtrInt459, !dbg !63
  %cusan_isInvalidLeft466 = icmp slt i64 %cusan_accessOff465, 8, !dbg !63
  %cusan_isInvalid467 = or i1 %cusan_isInvalid464, %cusan_isInvalidLeft466, !dbg !63
  %cusan_isInvalidFinal468 = or i1 %cusan_isInvalid467, %cusan_isInvalidPtr442, !dbg !63
  %cusan_isInvalidOrEpoch469 = or i1 %cusan_isInvalidFinal468, %cusan_isEpochInvalidOrPtr453, !dbg !63
  br i1 %cusan_isInvalidOrEpoch469, label %cusan_warn470, label %mem.cont471, !dbg !63, !prof !19

mem.cont471:                                      ; preds = %cusan_warn470, %mem.cont440
  %69 = load float, ptr %cusan_rawPtr444, align 4, !dbg !63, !tbaa !53, !cusan_instrumented !14
  %70 = fmul contract float %7, %69, !dbg !64
  %71 = fadd contract float %66, %70, !dbg !65
  %72 = sext i32 %53 to i64, !dbg !66
  %73 = getelementptr inbounds float, ptr %1, i64 %72, !dbg !66
  %cusan_origPtrInt92 = ptrtoint ptr %1 to i64, !dbg !66
  %cusan_gepPtrInt93 = ptrtoint ptr %73 to i64, !dbg !66
  %cusan_isLocalShifted94 = lshr i64 %cusan_origPtrInt92, 48, !dbg !66
  %cusan_isLocal95 = and i64 %cusan_isLocalShifted94, 1, !dbg !66
  %cusan_dynOff96 = mul i64 %cusan_isLocal95, 8, !dbg !66
  %cusan_dynOff97 = add i64 %cusan_dynOff96, 41, !dbg !66
  %cusan_tagPart98 = lshr i64 %cusan_origPtrInt92, %cusan_dynOff97, !dbg !66
  %cusan_tag99 = and i64 %cusan_tagPart98, 63, !dbg !66
  %cusan_shiftBaseSize100 = add i64 %cusan_tag99, 3, !dbg !66
  %cusan_leastBits101 = xor i64 %cusan_origPtrInt92, %cusan_gepPtrInt93, !dbg !66
  %cusan_isInvalid102 = lshr i64 %cusan_leastBits101, %cusan_shiftBaseSize100, !dbg !66
  %cusan_isInvalidCmp103 = icmp ugt i64 %cusan_isInvalid102, 0, !dbg !66
  %cusan_isInvalidZExt104 = zext i1 %cusan_isInvalidCmp103 to i64, !dbg !66
  %cusan_isInvalidShifted105 = shl i64 %cusan_isInvalidZExt104, 63, !dbg !66
  %cusan_newGEPInt106 = or i64 %cusan_gepPtrInt93, %cusan_isInvalidShifted105, !dbg !66
  %cusan_newGEP107 = inttoptr i64 %cusan_newGEPInt106 to ptr, !dbg !66
  %cusan_ptrInt472 = ptrtoint ptr %cusan_newGEP107 to i64, !dbg !66
  %cusan_isInvalidPtr473 = icmp uge i64 %cusan_ptrInt472, -9223372036854775808, !dbg !66
  %cusan_rawPtrInt474 = and i64 %cusan_ptrInt472, -1152640029630136321, !dbg !66
  %cusan_rawPtr475 = inttoptr i64 %cusan_rawPtrInt474 to ptr, !dbg !66
  %cusan_isLocalShifted476 = lshr i64 %cusan_ptrInt472, 48, !dbg !66
  %cusan_isLocal477 = and i64 %cusan_isLocalShifted476, 1, !dbg !66
  %cusan_dynOff478 = mul i64 %cusan_isLocal477, 8, !dbg !66
  %cusan_dynOff479 = add i64 %cusan_dynOff478, 41, !dbg !66
  %cusan_ptrEpoch480 = lshr i64 %cusan_ptrInt472, 54, !dbg !66
  %cusan_ptrEpochCast481 = trunc i64 %cusan_ptrEpoch480 to i8, !dbg !66
  %cusan_isEpochInvalid482 = icmp ugt i8 %cusan_ptrEpochCast481, %cusan_epochRem, !dbg !66
  %cusan_isLocali1483 = trunc i64 %cusan_isLocal477 to i1, !dbg !66
  %cusan_isEpochInvalidOrPtr484 = and i1 %cusan_isEpochInvalid482, %cusan_isLocali1483, !dbg !66
  %cusan_tagPart485 = lshr i64 %cusan_ptrInt472, %cusan_dynOff479, !dbg !66
  %cusan_tag486 = and i64 %cusan_tagPart485, 63, !dbg !66
  %cusan_alignMask487 = shl i64 8, %cusan_tag486, !dbg !66
  %cusan_alignMask488 = sub i64 %cusan_alignMask487, 1, !dbg !66
  %cusan_alignMask489 = xor i64 %cusan_alignMask488, -1, !dbg !66
  %cusan_alignedPtrInt490 = and i64 %cusan_rawPtrInt474, %cusan_alignMask489, !dbg !66
  %cusan_alignedPtr491 = inttoptr i64 %cusan_alignedPtrInt490 to ptr, !dbg !66
  %cusan_exactSize492 = load i64, ptr %cusan_alignedPtr491, align 8, !dbg !66
  %cusan_bound493 = add i64 %cusan_rawPtrInt474, 4, !dbg !66
  %cusan_sizeBound494 = add i64 %cusan_alignedPtrInt490, %cusan_exactSize492, !dbg !66
  %cusan_isInvalid495 = icmp ugt i64 %cusan_bound493, %cusan_sizeBound494, !dbg !66
  %cusan_accessOff496 = sub i64 %cusan_rawPtrInt474, %cusan_alignedPtrInt490, !dbg !66
  %cusan_isInvalidLeft497 = icmp slt i64 %cusan_accessOff496, 8, !dbg !66
  %cusan_isInvalid498 = or i1 %cusan_isInvalid495, %cusan_isInvalidLeft497, !dbg !66
  %cusan_isInvalidFinal499 = or i1 %cusan_isInvalid498, %cusan_isInvalidPtr473, !dbg !66
  %cusan_isInvalidOrEpoch500 = or i1 %cusan_isInvalidFinal499, %cusan_isEpochInvalidOrPtr484, !dbg !66
  br i1 %cusan_isInvalidOrEpoch500, label %cusan_warn501, label %mem.cont502, !dbg !66, !prof !19

mem.cont502:                                      ; preds = %cusan_warn501, %mem.cont471
  %74 = load float, ptr %cusan_rawPtr475, align 4, !dbg !66, !tbaa !53, !cusan_instrumented !14
  %75 = fmul contract float %10, %74, !dbg !67
  %76 = fadd contract float %71, %75, !dbg !68
  %77 = sext i32 %49 to i64, !dbg !69
  %78 = getelementptr inbounds float, ptr %1, i64 %77, !dbg !69
  %cusan_origPtrInt108 = ptrtoint ptr %1 to i64, !dbg !69
  %cusan_gepPtrInt109 = ptrtoint ptr %78 to i64, !dbg !69
  %cusan_isLocalShifted110 = lshr i64 %cusan_origPtrInt108, 48, !dbg !69
  %cusan_isLocal111 = and i64 %cusan_isLocalShifted110, 1, !dbg !69
  %cusan_dynOff112 = mul i64 %cusan_isLocal111, 8, !dbg !69
  %cusan_dynOff113 = add i64 %cusan_dynOff112, 41, !dbg !69
  %cusan_tagPart114 = lshr i64 %cusan_origPtrInt108, %cusan_dynOff113, !dbg !69
  %cusan_tag115 = and i64 %cusan_tagPart114, 63, !dbg !69
  %cusan_shiftBaseSize116 = add i64 %cusan_tag115, 3, !dbg !69
  %cusan_leastBits117 = xor i64 %cusan_origPtrInt108, %cusan_gepPtrInt109, !dbg !69
  %cusan_isInvalid118 = lshr i64 %cusan_leastBits117, %cusan_shiftBaseSize116, !dbg !69
  %cusan_isInvalidCmp119 = icmp ugt i64 %cusan_isInvalid118, 0, !dbg !69
  %cusan_isInvalidZExt120 = zext i1 %cusan_isInvalidCmp119 to i64, !dbg !69
  %cusan_isInvalidShifted121 = shl i64 %cusan_isInvalidZExt120, 63, !dbg !69
  %cusan_newGEPInt122 = or i64 %cusan_gepPtrInt109, %cusan_isInvalidShifted121, !dbg !69
  %cusan_newGEP123 = inttoptr i64 %cusan_newGEPInt122 to ptr, !dbg !69
  %cusan_ptrInt503 = ptrtoint ptr %cusan_newGEP123 to i64, !dbg !69
  %cusan_isInvalidPtr504 = icmp uge i64 %cusan_ptrInt503, -9223372036854775808, !dbg !69
  %cusan_rawPtrInt505 = and i64 %cusan_ptrInt503, -1152640029630136321, !dbg !69
  %cusan_rawPtr506 = inttoptr i64 %cusan_rawPtrInt505 to ptr, !dbg !69
  %cusan_isLocalShifted507 = lshr i64 %cusan_ptrInt503, 48, !dbg !69
  %cusan_isLocal508 = and i64 %cusan_isLocalShifted507, 1, !dbg !69
  %cusan_dynOff509 = mul i64 %cusan_isLocal508, 8, !dbg !69
  %cusan_dynOff510 = add i64 %cusan_dynOff509, 41, !dbg !69
  %cusan_ptrEpoch511 = lshr i64 %cusan_ptrInt503, 54, !dbg !69
  %cusan_ptrEpochCast512 = trunc i64 %cusan_ptrEpoch511 to i8, !dbg !69
  %cusan_isEpochInvalid513 = icmp ugt i8 %cusan_ptrEpochCast512, %cusan_epochRem, !dbg !69
  %cusan_isLocali1514 = trunc i64 %cusan_isLocal508 to i1, !dbg !69
  %cusan_isEpochInvalidOrPtr515 = and i1 %cusan_isEpochInvalid513, %cusan_isLocali1514, !dbg !69
  %cusan_tagPart516 = lshr i64 %cusan_ptrInt503, %cusan_dynOff510, !dbg !69
  %cusan_tag517 = and i64 %cusan_tagPart516, 63, !dbg !69
  %cusan_alignMask518 = shl i64 8, %cusan_tag517, !dbg !69
  %cusan_alignMask519 = sub i64 %cusan_alignMask518, 1, !dbg !69
  %cusan_alignMask520 = xor i64 %cusan_alignMask519, -1, !dbg !69
  %cusan_alignedPtrInt521 = and i64 %cusan_rawPtrInt505, %cusan_alignMask520, !dbg !69
  %cusan_alignedPtr522 = inttoptr i64 %cusan_alignedPtrInt521 to ptr, !dbg !69
  %cusan_exactSize523 = load i64, ptr %cusan_alignedPtr522, align 8, !dbg !69
  %cusan_bound524 = add i64 %cusan_rawPtrInt505, 4, !dbg !69
  %cusan_sizeBound525 = add i64 %cusan_alignedPtrInt521, %cusan_exactSize523, !dbg !69
  %cusan_isInvalid526 = icmp ugt i64 %cusan_bound524, %cusan_sizeBound525, !dbg !69
  %cusan_accessOff527 = sub i64 %cusan_rawPtrInt505, %cusan_alignedPtrInt521, !dbg !69
  %cusan_isInvalidLeft528 = icmp slt i64 %cusan_accessOff527, 8, !dbg !69
  %cusan_isInvalid529 = or i1 %cusan_isInvalid526, %cusan_isInvalidLeft528, !dbg !69
  %cusan_isInvalidFinal530 = or i1 %cusan_isInvalid529, %cusan_isInvalidPtr504, !dbg !69
  %cusan_isInvalidOrEpoch531 = or i1 %cusan_isInvalidFinal530, %cusan_isEpochInvalidOrPtr515, !dbg !69
  br i1 %cusan_isInvalidOrEpoch531, label %cusan_warn532, label %mem.cont533, !dbg !69, !prof !19

mem.cont533:                                      ; preds = %cusan_warn532, %mem.cont502
  %79 = load float, ptr %cusan_rawPtr506, align 4, !dbg !69, !tbaa !53, !cusan_instrumented !14
  %80 = fmul contract float %9, %79, !dbg !70
  %81 = fadd contract float %76, %80, !dbg !71
  %82 = fmul contract float %12, %56, !dbg !72
  %83 = fadd contract float %82, %81, !dbg !73
  %84 = fmul contract float %11, %60, !dbg !74
  %85 = fadd contract float %84, %83, !dbg !75
  %86 = getelementptr inbounds float, ptr %0, i64 %54, !dbg !76
  %cusan_origPtrInt124 = ptrtoint ptr %0 to i64, !dbg !76
  %cusan_gepPtrInt125 = ptrtoint ptr %86 to i64, !dbg !76
  %cusan_isLocalShifted126 = lshr i64 %cusan_origPtrInt124, 48, !dbg !76
  %cusan_isLocal127 = and i64 %cusan_isLocalShifted126, 1, !dbg !76
  %cusan_dynOff128 = mul i64 %cusan_isLocal127, 8, !dbg !76
  %cusan_dynOff129 = add i64 %cusan_dynOff128, 41, !dbg !76
  %cusan_tagPart130 = lshr i64 %cusan_origPtrInt124, %cusan_dynOff129, !dbg !76
  %cusan_tag131 = and i64 %cusan_tagPart130, 63, !dbg !76
  %cusan_shiftBaseSize132 = add i64 %cusan_tag131, 3, !dbg !76
  %cusan_leastBits133 = xor i64 %cusan_origPtrInt124, %cusan_gepPtrInt125, !dbg !76
  %cusan_isInvalid134 = lshr i64 %cusan_leastBits133, %cusan_shiftBaseSize132, !dbg !76
  %cusan_isInvalidCmp135 = icmp ugt i64 %cusan_isInvalid134, 0, !dbg !76
  %cusan_isInvalidZExt136 = zext i1 %cusan_isInvalidCmp135 to i64, !dbg !76
  %cusan_isInvalidShifted137 = shl i64 %cusan_isInvalidZExt136, 63, !dbg !76
  %cusan_newGEPInt138 = or i64 %cusan_gepPtrInt125, %cusan_isInvalidShifted137, !dbg !76
  %cusan_newGEP139 = inttoptr i64 %cusan_newGEPInt138 to ptr, !dbg !76
  %cusan_ptrInt534 = ptrtoint ptr %cusan_newGEP139 to i64, !dbg !76
  %cusan_isInvalidPtr535 = icmp uge i64 %cusan_ptrInt534, -9223372036854775808, !dbg !76
  %cusan_rawPtrInt536 = and i64 %cusan_ptrInt534, -1152640029630136321, !dbg !76
  %cusan_rawPtr537 = inttoptr i64 %cusan_rawPtrInt536 to ptr, !dbg !76
  %cusan_isLocalShifted538 = lshr i64 %cusan_ptrInt534, 48, !dbg !76
  %cusan_isLocal539 = and i64 %cusan_isLocalShifted538, 1, !dbg !76
  %cusan_dynOff540 = mul i64 %cusan_isLocal539, 8, !dbg !76
  %cusan_dynOff541 = add i64 %cusan_dynOff540, 41, !dbg !76
  %cusan_ptrEpoch542 = lshr i64 %cusan_ptrInt534, 54, !dbg !76
  %cusan_ptrEpochCast543 = trunc i64 %cusan_ptrEpoch542 to i8, !dbg !76
  %cusan_isEpochInvalid544 = icmp ugt i8 %cusan_ptrEpochCast543, %cusan_epochRem, !dbg !76
  %cusan_isLocali1545 = trunc i64 %cusan_isLocal539 to i1, !dbg !76
  %cusan_isEpochInvalidOrPtr546 = and i1 %cusan_isEpochInvalid544, %cusan_isLocali1545, !dbg !76
  %cusan_tagPart547 = lshr i64 %cusan_ptrInt534, %cusan_dynOff541, !dbg !76
  %cusan_tag548 = and i64 %cusan_tagPart547, 63, !dbg !76
  %cusan_alignMask549 = shl i64 8, %cusan_tag548, !dbg !76
  %cusan_alignMask550 = sub i64 %cusan_alignMask549, 1, !dbg !76
  %cusan_alignMask551 = xor i64 %cusan_alignMask550, -1, !dbg !76
  %cusan_alignedPtrInt552 = and i64 %cusan_rawPtrInt536, %cusan_alignMask551, !dbg !76
  %cusan_alignedPtr553 = inttoptr i64 %cusan_alignedPtrInt552 to ptr, !dbg !76
  %cusan_exactSize554 = load i64, ptr %cusan_alignedPtr553, align 8, !dbg !76
  %cusan_bound555 = add i64 %cusan_rawPtrInt536, 4, !dbg !76
  %cusan_sizeBound556 = add i64 %cusan_alignedPtrInt552, %cusan_exactSize554, !dbg !76
  %cusan_isInvalid557 = icmp ugt i64 %cusan_bound555, %cusan_sizeBound556, !dbg !76
  %cusan_accessOff558 = sub i64 %cusan_rawPtrInt536, %cusan_alignedPtrInt552, !dbg !76
  %cusan_isInvalidLeft559 = icmp slt i64 %cusan_accessOff558, 8, !dbg !76
  %cusan_isInvalid560 = or i1 %cusan_isInvalid557, %cusan_isInvalidLeft559, !dbg !76
  %cusan_isInvalidFinal561 = or i1 %cusan_isInvalid560, %cusan_isInvalidPtr535, !dbg !76
  %cusan_isInvalidOrEpoch562 = or i1 %cusan_isInvalidFinal561, %cusan_isEpochInvalidOrPtr546, !dbg !76
  br i1 %cusan_isInvalidOrEpoch562, label %cusan_warn563, label %mem.cont564, !dbg !76, !prof !19

mem.cont564:                                      ; preds = %cusan_warn563, %mem.cont533
  %87 = load float, ptr %cusan_rawPtr537, align 4, !dbg !76, !tbaa !53, !cusan_instrumented !14
  %88 = fmul contract float %3, %87, !dbg !77
  %89 = fadd contract float %88, %85, !dbg !78
  %90 = fmul contract float %11, 8.000000e+01, !dbg !79
  %91 = fadd contract float %90, %89, !dbg !80
  %92 = getelementptr inbounds float, ptr %2, i64 %54, !dbg !81
  %cusan_origPtrInt140 = ptrtoint ptr %2 to i64, !dbg !82
  %cusan_gepPtrInt141 = ptrtoint ptr %92 to i64, !dbg !82
  %cusan_isLocalShifted142 = lshr i64 %cusan_origPtrInt140, 48, !dbg !82
  %cusan_isLocal143 = and i64 %cusan_isLocalShifted142, 1, !dbg !82
  %cusan_dynOff144 = mul i64 %cusan_isLocal143, 8, !dbg !82
  %cusan_dynOff145 = add i64 %cusan_dynOff144, 41, !dbg !82
  %cusan_tagPart146 = lshr i64 %cusan_origPtrInt140, %cusan_dynOff145, !dbg !82
  %cusan_tag147 = and i64 %cusan_tagPart146, 63, !dbg !82
  %cusan_shiftBaseSize148 = add i64 %cusan_tag147, 3, !dbg !82
  %cusan_leastBits149 = xor i64 %cusan_origPtrInt140, %cusan_gepPtrInt141, !dbg !82
  %cusan_isInvalid150 = lshr i64 %cusan_leastBits149, %cusan_shiftBaseSize148, !dbg !82
  %cusan_isInvalidCmp151 = icmp ugt i64 %cusan_isInvalid150, 0, !dbg !82
  %cusan_isInvalidZExt152 = zext i1 %cusan_isInvalidCmp151 to i64, !dbg !82
  %cusan_isInvalidShifted153 = shl i64 %cusan_isInvalidZExt152, 63, !dbg !82
  %cusan_newGEPInt154 = or i64 %cusan_gepPtrInt141, %cusan_isInvalidShifted153, !dbg !82
  %cusan_newGEP155 = inttoptr i64 %cusan_newGEPInt154 to ptr, !dbg !82
  %cusan_ptrInt565 = ptrtoint ptr %cusan_newGEP155 to i64, !dbg !82
  %cusan_isInvalidPtr566 = icmp uge i64 %cusan_ptrInt565, -9223372036854775808, !dbg !82
  %cusan_rawPtrInt567 = and i64 %cusan_ptrInt565, -1152640029630136321, !dbg !82
  %cusan_rawPtr568 = inttoptr i64 %cusan_rawPtrInt567 to ptr, !dbg !82
  %cusan_isLocalShifted569 = lshr i64 %cusan_ptrInt565, 48, !dbg !82
  %cusan_isLocal570 = and i64 %cusan_isLocalShifted569, 1, !dbg !82
  %cusan_dynOff571 = mul i64 %cusan_isLocal570, 8, !dbg !82
  %cusan_dynOff572 = add i64 %cusan_dynOff571, 41, !dbg !82
  %cusan_ptrEpoch573 = lshr i64 %cusan_ptrInt565, 54, !dbg !82
  %cusan_ptrEpochCast574 = trunc i64 %cusan_ptrEpoch573 to i8, !dbg !82
  %cusan_isEpochInvalid575 = icmp ugt i8 %cusan_ptrEpochCast574, %cusan_epochRem, !dbg !82
  %cusan_isLocali1576 = trunc i64 %cusan_isLocal570 to i1, !dbg !82
  %cusan_isEpochInvalidOrPtr577 = and i1 %cusan_isEpochInvalid575, %cusan_isLocali1576, !dbg !82
  %cusan_tagPart578 = lshr i64 %cusan_ptrInt565, %cusan_dynOff572, !dbg !82
  %cusan_tag579 = and i64 %cusan_tagPart578, 63, !dbg !82
  %cusan_alignMask580 = shl i64 8, %cusan_tag579, !dbg !82
  %cusan_alignMask581 = sub i64 %cusan_alignMask580, 1, !dbg !82
  %cusan_alignMask582 = xor i64 %cusan_alignMask581, -1, !dbg !82
  %cusan_alignedPtrInt583 = and i64 %cusan_rawPtrInt567, %cusan_alignMask582, !dbg !82
  %cusan_alignedPtr584 = inttoptr i64 %cusan_alignedPtrInt583 to ptr, !dbg !82
  %cusan_exactSize585 = load i64, ptr %cusan_alignedPtr584, align 8, !dbg !82
  %cusan_bound586 = add i64 %cusan_rawPtrInt567, 4, !dbg !82
  %cusan_sizeBound587 = add i64 %cusan_alignedPtrInt583, %cusan_exactSize585, !dbg !82
  %cusan_isInvalid588 = icmp ugt i64 %cusan_bound586, %cusan_sizeBound587, !dbg !82
  %cusan_accessOff589 = sub i64 %cusan_rawPtrInt567, %cusan_alignedPtrInt583, !dbg !82
  %cusan_isInvalidLeft590 = icmp slt i64 %cusan_accessOff589, 8, !dbg !82
  %cusan_isInvalid591 = or i1 %cusan_isInvalid588, %cusan_isInvalidLeft590, !dbg !82
  %cusan_isInvalidFinal592 = or i1 %cusan_isInvalid591, %cusan_isInvalidPtr566, !dbg !82
  %cusan_isInvalidOrEpoch593 = or i1 %cusan_isInvalidFinal592, %cusan_isEpochInvalidOrPtr577, !dbg !82
  br i1 %cusan_isInvalidOrEpoch593, label %cusan_warn594, label %mem.cont595, !dbg !82, !prof !19

mem.cont595:                                      ; preds = %cusan_warn594, %mem.cont564
  store float %91, ptr %cusan_rawPtr568, align 4, !dbg !82, !tbaa !53, !cusan_instrumented !14
  %93 = add nsw i32 %53, %39, !dbg !83
  %94 = add nsw i32 %49, %39, !dbg !83
  %95 = add nsw i32 %46, %39, !dbg !83
  %96 = add nsw i32 %42, %39, !dbg !83
  %97 = icmp sgt i32 %6, 2, !dbg !84
  br i1 %97, label %98, label %102, !dbg !85

98:                                               ; preds = %mem.cont595
  %99 = add nsw i32 %6, -2
  br label %140, !dbg !85

100:                                              ; preds = %mem.cont998
  %.lcssa42 = phi float [ %146, %mem.cont998 ]
  %.lcssa41 = phi i64 [ %150, %mem.cont998 ], !dbg !86
  %.lcssa40 = phi float [ %152, %mem.cont998 ], !dbg !86
  %.lcssa39 = phi float [ %176, %mem.cont998 ], !dbg !87
  %.lcssa38 = phi i32 [ %186, %mem.cont998 ], !dbg !83
  %.lcssa37 = phi i32 [ %187, %mem.cont998 ], !dbg !83
  %.lcssa36 = phi i32 [ %188, %mem.cont998 ], !dbg !83
  %.lcssa = phi i32 [ %189, %mem.cont998 ], !dbg !83
  %101 = fmul contract float %12, %.lcssa42, !dbg !88
  br label %102, !dbg !89

102:                                              ; preds = %100, %mem.cont595
  %103 = phi float [ %.lcssa39, %100 ], [ %84, %mem.cont595 ], !dbg !90
  %104 = phi float [ %101, %100 ], [ %82, %mem.cont595 ], !dbg !88
  %105 = phi i64 [ %.lcssa41, %100 ], [ %58, %mem.cont595 ], !dbg !91
  %106 = phi float [ %.lcssa40, %100 ], [ %60, %mem.cont595 ], !dbg !83
  %107 = phi i32 [ %.lcssa38, %100 ], [ %93, %mem.cont595 ], !dbg !83
  %108 = phi i32 [ %.lcssa37, %100 ], [ %94, %mem.cont595 ], !dbg !83
  %109 = phi i32 [ %.lcssa36, %100 ], [ %95, %mem.cont595 ], !dbg !83
  %110 = phi i32 [ %.lcssa, %100 ], [ %96, %mem.cont595 ], !dbg !83
  %111 = fmul contract float %13, %106, !dbg !89
  %112 = sext i32 %110 to i64, !dbg !92
  %113 = getelementptr inbounds float, ptr %1, i64 %112, !dbg !92
  %cusan_origPtrInt156 = ptrtoint ptr %1 to i64, !dbg !92
  %cusan_gepPtrInt157 = ptrtoint ptr %113 to i64, !dbg !92
  %cusan_isLocalShifted158 = lshr i64 %cusan_origPtrInt156, 48, !dbg !92
  %cusan_isLocal159 = and i64 %cusan_isLocalShifted158, 1, !dbg !92
  %cusan_dynOff160 = mul i64 %cusan_isLocal159, 8, !dbg !92
  %cusan_dynOff161 = add i64 %cusan_dynOff160, 41, !dbg !92
  %cusan_tagPart162 = lshr i64 %cusan_origPtrInt156, %cusan_dynOff161, !dbg !92
  %cusan_tag163 = and i64 %cusan_tagPart162, 63, !dbg !92
  %cusan_shiftBaseSize164 = add i64 %cusan_tag163, 3, !dbg !92
  %cusan_leastBits165 = xor i64 %cusan_origPtrInt156, %cusan_gepPtrInt157, !dbg !92
  %cusan_isInvalid166 = lshr i64 %cusan_leastBits165, %cusan_shiftBaseSize164, !dbg !92
  %cusan_isInvalidCmp167 = icmp ugt i64 %cusan_isInvalid166, 0, !dbg !92
  %cusan_isInvalidZExt168 = zext i1 %cusan_isInvalidCmp167 to i64, !dbg !92
  %cusan_isInvalidShifted169 = shl i64 %cusan_isInvalidZExt168, 63, !dbg !92
  %cusan_newGEPInt170 = or i64 %cusan_gepPtrInt157, %cusan_isInvalidShifted169, !dbg !92
  %cusan_newGEP171 = inttoptr i64 %cusan_newGEPInt170 to ptr, !dbg !92
  %cusan_ptrInt596 = ptrtoint ptr %cusan_newGEP171 to i64, !dbg !92
  %cusan_isInvalidPtr597 = icmp uge i64 %cusan_ptrInt596, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt598 = and i64 %cusan_ptrInt596, -1152640029630136321, !dbg !92
  %cusan_rawPtr599 = inttoptr i64 %cusan_rawPtrInt598 to ptr, !dbg !92
  %cusan_isLocalShifted600 = lshr i64 %cusan_ptrInt596, 48, !dbg !92
  %cusan_isLocal601 = and i64 %cusan_isLocalShifted600, 1, !dbg !92
  %cusan_dynOff602 = mul i64 %cusan_isLocal601, 8, !dbg !92
  %cusan_dynOff603 = add i64 %cusan_dynOff602, 41, !dbg !92
  %cusan_ptrEpoch604 = lshr i64 %cusan_ptrInt596, 54, !dbg !92
  %cusan_ptrEpochCast605 = trunc i64 %cusan_ptrEpoch604 to i8, !dbg !92
  %cusan_isEpochInvalid606 = icmp ugt i8 %cusan_ptrEpochCast605, %cusan_epochRem, !dbg !92
  %cusan_isLocali1607 = trunc i64 %cusan_isLocal601 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr608 = and i1 %cusan_isEpochInvalid606, %cusan_isLocali1607, !dbg !92
  %cusan_tagPart609 = lshr i64 %cusan_ptrInt596, %cusan_dynOff603, !dbg !92
  %cusan_tag610 = and i64 %cusan_tagPart609, 63, !dbg !92
  %cusan_alignMask611 = shl i64 8, %cusan_tag610, !dbg !92
  %cusan_alignMask612 = sub i64 %cusan_alignMask611, 1, !dbg !92
  %cusan_alignMask613 = xor i64 %cusan_alignMask612, -1, !dbg !92
  %cusan_alignedPtrInt614 = and i64 %cusan_rawPtrInt598, %cusan_alignMask613, !dbg !92
  %cusan_alignedPtr615 = inttoptr i64 %cusan_alignedPtrInt614 to ptr, !dbg !92
  %cusan_exactSize616 = load i64, ptr %cusan_alignedPtr615, align 8, !dbg !92
  %cusan_bound617 = add i64 %cusan_rawPtrInt598, 4, !dbg !92
  %cusan_sizeBound618 = add i64 %cusan_alignedPtrInt614, %cusan_exactSize616, !dbg !92
  %cusan_isInvalid619 = icmp ugt i64 %cusan_bound617, %cusan_sizeBound618, !dbg !92
  %cusan_accessOff620 = sub i64 %cusan_rawPtrInt598, %cusan_alignedPtrInt614, !dbg !92
  %cusan_isInvalidLeft621 = icmp slt i64 %cusan_accessOff620, 8, !dbg !92
  %cusan_isInvalid622 = or i1 %cusan_isInvalid619, %cusan_isInvalidLeft621, !dbg !92
  %cusan_isInvalidFinal623 = or i1 %cusan_isInvalid622, %cusan_isInvalidPtr597, !dbg !92
  %cusan_isInvalidOrEpoch624 = or i1 %cusan_isInvalidFinal623, %cusan_isEpochInvalidOrPtr608, !dbg !92
  br i1 %cusan_isInvalidOrEpoch624, label %cusan_warn625, label %mem.cont626, !dbg !92, !prof !19

mem.cont626:                                      ; preds = %cusan_warn625, %102
  %114 = load float, ptr %cusan_rawPtr599, align 4, !dbg !92, !tbaa !53, !cusan_instrumented !14
  %115 = fmul contract float %8, %114, !dbg !93
  %116 = fadd contract float %111, %115, !dbg !94
  %117 = sext i32 %109 to i64, !dbg !95
  %118 = getelementptr inbounds float, ptr %1, i64 %117, !dbg !95
  %cusan_origPtrInt172 = ptrtoint ptr %1 to i64, !dbg !95
  %cusan_gepPtrInt173 = ptrtoint ptr %118 to i64, !dbg !95
  %cusan_isLocalShifted174 = lshr i64 %cusan_origPtrInt172, 48, !dbg !95
  %cusan_isLocal175 = and i64 %cusan_isLocalShifted174, 1, !dbg !95
  %cusan_dynOff176 = mul i64 %cusan_isLocal175, 8, !dbg !95
  %cusan_dynOff177 = add i64 %cusan_dynOff176, 41, !dbg !95
  %cusan_tagPart178 = lshr i64 %cusan_origPtrInt172, %cusan_dynOff177, !dbg !95
  %cusan_tag179 = and i64 %cusan_tagPart178, 63, !dbg !95
  %cusan_shiftBaseSize180 = add i64 %cusan_tag179, 3, !dbg !95
  %cusan_leastBits181 = xor i64 %cusan_origPtrInt172, %cusan_gepPtrInt173, !dbg !95
  %cusan_isInvalid182 = lshr i64 %cusan_leastBits181, %cusan_shiftBaseSize180, !dbg !95
  %cusan_isInvalidCmp183 = icmp ugt i64 %cusan_isInvalid182, 0, !dbg !95
  %cusan_isInvalidZExt184 = zext i1 %cusan_isInvalidCmp183 to i64, !dbg !95
  %cusan_isInvalidShifted185 = shl i64 %cusan_isInvalidZExt184, 63, !dbg !95
  %cusan_newGEPInt186 = or i64 %cusan_gepPtrInt173, %cusan_isInvalidShifted185, !dbg !95
  %cusan_newGEP187 = inttoptr i64 %cusan_newGEPInt186 to ptr, !dbg !95
  %cusan_ptrInt627 = ptrtoint ptr %cusan_newGEP187 to i64, !dbg !95
  %cusan_isInvalidPtr628 = icmp uge i64 %cusan_ptrInt627, -9223372036854775808, !dbg !95
  %cusan_rawPtrInt629 = and i64 %cusan_ptrInt627, -1152640029630136321, !dbg !95
  %cusan_rawPtr630 = inttoptr i64 %cusan_rawPtrInt629 to ptr, !dbg !95
  %cusan_isLocalShifted631 = lshr i64 %cusan_ptrInt627, 48, !dbg !95
  %cusan_isLocal632 = and i64 %cusan_isLocalShifted631, 1, !dbg !95
  %cusan_dynOff633 = mul i64 %cusan_isLocal632, 8, !dbg !95
  %cusan_dynOff634 = add i64 %cusan_dynOff633, 41, !dbg !95
  %cusan_ptrEpoch635 = lshr i64 %cusan_ptrInt627, 54, !dbg !95
  %cusan_ptrEpochCast636 = trunc i64 %cusan_ptrEpoch635 to i8, !dbg !95
  %cusan_isEpochInvalid637 = icmp ugt i8 %cusan_ptrEpochCast636, %cusan_epochRem, !dbg !95
  %cusan_isLocali1638 = trunc i64 %cusan_isLocal632 to i1, !dbg !95
  %cusan_isEpochInvalidOrPtr639 = and i1 %cusan_isEpochInvalid637, %cusan_isLocali1638, !dbg !95
  %cusan_tagPart640 = lshr i64 %cusan_ptrInt627, %cusan_dynOff634, !dbg !95
  %cusan_tag641 = and i64 %cusan_tagPart640, 63, !dbg !95
  %cusan_alignMask642 = shl i64 8, %cusan_tag641, !dbg !95
  %cusan_alignMask643 = sub i64 %cusan_alignMask642, 1, !dbg !95
  %cusan_alignMask644 = xor i64 %cusan_alignMask643, -1, !dbg !95
  %cusan_alignedPtrInt645 = and i64 %cusan_rawPtrInt629, %cusan_alignMask644, !dbg !95
  %cusan_alignedPtr646 = inttoptr i64 %cusan_alignedPtrInt645 to ptr, !dbg !95
  %cusan_exactSize647 = load i64, ptr %cusan_alignedPtr646, align 8, !dbg !95
  %cusan_bound648 = add i64 %cusan_rawPtrInt629, 4, !dbg !95
  %cusan_sizeBound649 = add i64 %cusan_alignedPtrInt645, %cusan_exactSize647, !dbg !95
  %cusan_isInvalid650 = icmp ugt i64 %cusan_bound648, %cusan_sizeBound649, !dbg !95
  %cusan_accessOff651 = sub i64 %cusan_rawPtrInt629, %cusan_alignedPtrInt645, !dbg !95
  %cusan_isInvalidLeft652 = icmp slt i64 %cusan_accessOff651, 8, !dbg !95
  %cusan_isInvalid653 = or i1 %cusan_isInvalid650, %cusan_isInvalidLeft652, !dbg !95
  %cusan_isInvalidFinal654 = or i1 %cusan_isInvalid653, %cusan_isInvalidPtr628, !dbg !95
  %cusan_isInvalidOrEpoch655 = or i1 %cusan_isInvalidFinal654, %cusan_isEpochInvalidOrPtr639, !dbg !95
  br i1 %cusan_isInvalidOrEpoch655, label %cusan_warn656, label %mem.cont657, !dbg !95, !prof !19

mem.cont657:                                      ; preds = %cusan_warn656, %mem.cont626
  %119 = load float, ptr %cusan_rawPtr630, align 4, !dbg !95, !tbaa !53, !cusan_instrumented !14
  %120 = fmul contract float %7, %119, !dbg !96
  %121 = fadd contract float %116, %120, !dbg !97
  %122 = sext i32 %107 to i64, !dbg !98
  %123 = getelementptr inbounds float, ptr %1, i64 %122, !dbg !98
  %cusan_origPtrInt188 = ptrtoint ptr %1 to i64, !dbg !98
  %cusan_gepPtrInt189 = ptrtoint ptr %123 to i64, !dbg !98
  %cusan_isLocalShifted190 = lshr i64 %cusan_origPtrInt188, 48, !dbg !98
  %cusan_isLocal191 = and i64 %cusan_isLocalShifted190, 1, !dbg !98
  %cusan_dynOff192 = mul i64 %cusan_isLocal191, 8, !dbg !98
  %cusan_dynOff193 = add i64 %cusan_dynOff192, 41, !dbg !98
  %cusan_tagPart194 = lshr i64 %cusan_origPtrInt188, %cusan_dynOff193, !dbg !98
  %cusan_tag195 = and i64 %cusan_tagPart194, 63, !dbg !98
  %cusan_shiftBaseSize196 = add i64 %cusan_tag195, 3, !dbg !98
  %cusan_leastBits197 = xor i64 %cusan_origPtrInt188, %cusan_gepPtrInt189, !dbg !98
  %cusan_isInvalid198 = lshr i64 %cusan_leastBits197, %cusan_shiftBaseSize196, !dbg !98
  %cusan_isInvalidCmp199 = icmp ugt i64 %cusan_isInvalid198, 0, !dbg !98
  %cusan_isInvalidZExt200 = zext i1 %cusan_isInvalidCmp199 to i64, !dbg !98
  %cusan_isInvalidShifted201 = shl i64 %cusan_isInvalidZExt200, 63, !dbg !98
  %cusan_newGEPInt202 = or i64 %cusan_gepPtrInt189, %cusan_isInvalidShifted201, !dbg !98
  %cusan_newGEP203 = inttoptr i64 %cusan_newGEPInt202 to ptr, !dbg !98
  %cusan_ptrInt658 = ptrtoint ptr %cusan_newGEP203 to i64, !dbg !98
  %cusan_isInvalidPtr659 = icmp uge i64 %cusan_ptrInt658, -9223372036854775808, !dbg !98
  %cusan_rawPtrInt660 = and i64 %cusan_ptrInt658, -1152640029630136321, !dbg !98
  %cusan_rawPtr661 = inttoptr i64 %cusan_rawPtrInt660 to ptr, !dbg !98
  %cusan_isLocalShifted662 = lshr i64 %cusan_ptrInt658, 48, !dbg !98
  %cusan_isLocal663 = and i64 %cusan_isLocalShifted662, 1, !dbg !98
  %cusan_dynOff664 = mul i64 %cusan_isLocal663, 8, !dbg !98
  %cusan_dynOff665 = add i64 %cusan_dynOff664, 41, !dbg !98
  %cusan_ptrEpoch666 = lshr i64 %cusan_ptrInt658, 54, !dbg !98
  %cusan_ptrEpochCast667 = trunc i64 %cusan_ptrEpoch666 to i8, !dbg !98
  %cusan_isEpochInvalid668 = icmp ugt i8 %cusan_ptrEpochCast667, %cusan_epochRem, !dbg !98
  %cusan_isLocali1669 = trunc i64 %cusan_isLocal663 to i1, !dbg !98
  %cusan_isEpochInvalidOrPtr670 = and i1 %cusan_isEpochInvalid668, %cusan_isLocali1669, !dbg !98
  %cusan_tagPart671 = lshr i64 %cusan_ptrInt658, %cusan_dynOff665, !dbg !98
  %cusan_tag672 = and i64 %cusan_tagPart671, 63, !dbg !98
  %cusan_alignMask673 = shl i64 8, %cusan_tag672, !dbg !98
  %cusan_alignMask674 = sub i64 %cusan_alignMask673, 1, !dbg !98
  %cusan_alignMask675 = xor i64 %cusan_alignMask674, -1, !dbg !98
  %cusan_alignedPtrInt676 = and i64 %cusan_rawPtrInt660, %cusan_alignMask675, !dbg !98
  %cusan_alignedPtr677 = inttoptr i64 %cusan_alignedPtrInt676 to ptr, !dbg !98
  %cusan_exactSize678 = load i64, ptr %cusan_alignedPtr677, align 8, !dbg !98
  %cusan_bound679 = add i64 %cusan_rawPtrInt660, 4, !dbg !98
  %cusan_sizeBound680 = add i64 %cusan_alignedPtrInt676, %cusan_exactSize678, !dbg !98
  %cusan_isInvalid681 = icmp ugt i64 %cusan_bound679, %cusan_sizeBound680, !dbg !98
  %cusan_accessOff682 = sub i64 %cusan_rawPtrInt660, %cusan_alignedPtrInt676, !dbg !98
  %cusan_isInvalidLeft683 = icmp slt i64 %cusan_accessOff682, 8, !dbg !98
  %cusan_isInvalid684 = or i1 %cusan_isInvalid681, %cusan_isInvalidLeft683, !dbg !98
  %cusan_isInvalidFinal685 = or i1 %cusan_isInvalid684, %cusan_isInvalidPtr659, !dbg !98
  %cusan_isInvalidOrEpoch686 = or i1 %cusan_isInvalidFinal685, %cusan_isEpochInvalidOrPtr670, !dbg !98
  br i1 %cusan_isInvalidOrEpoch686, label %cusan_warn687, label %mem.cont688, !dbg !98, !prof !19

mem.cont688:                                      ; preds = %cusan_warn687, %mem.cont657
  %124 = load float, ptr %cusan_rawPtr661, align 4, !dbg !98, !tbaa !53, !cusan_instrumented !14
  %125 = fmul contract float %10, %124, !dbg !99
  %126 = fadd contract float %121, %125, !dbg !100
  %127 = sext i32 %108 to i64, !dbg !101
  %128 = getelementptr inbounds float, ptr %1, i64 %127, !dbg !101
  %cusan_origPtrInt204 = ptrtoint ptr %1 to i64, !dbg !101
  %cusan_gepPtrInt205 = ptrtoint ptr %128 to i64, !dbg !101
  %cusan_isLocalShifted206 = lshr i64 %cusan_origPtrInt204, 48, !dbg !101
  %cusan_isLocal207 = and i64 %cusan_isLocalShifted206, 1, !dbg !101
  %cusan_dynOff208 = mul i64 %cusan_isLocal207, 8, !dbg !101
  %cusan_dynOff209 = add i64 %cusan_dynOff208, 41, !dbg !101
  %cusan_tagPart210 = lshr i64 %cusan_origPtrInt204, %cusan_dynOff209, !dbg !101
  %cusan_tag211 = and i64 %cusan_tagPart210, 63, !dbg !101
  %cusan_shiftBaseSize212 = add i64 %cusan_tag211, 3, !dbg !101
  %cusan_leastBits213 = xor i64 %cusan_origPtrInt204, %cusan_gepPtrInt205, !dbg !101
  %cusan_isInvalid214 = lshr i64 %cusan_leastBits213, %cusan_shiftBaseSize212, !dbg !101
  %cusan_isInvalidCmp215 = icmp ugt i64 %cusan_isInvalid214, 0, !dbg !101
  %cusan_isInvalidZExt216 = zext i1 %cusan_isInvalidCmp215 to i64, !dbg !101
  %cusan_isInvalidShifted217 = shl i64 %cusan_isInvalidZExt216, 63, !dbg !101
  %cusan_newGEPInt218 = or i64 %cusan_gepPtrInt205, %cusan_isInvalidShifted217, !dbg !101
  %cusan_newGEP219 = inttoptr i64 %cusan_newGEPInt218 to ptr, !dbg !101
  %cusan_ptrInt689 = ptrtoint ptr %cusan_newGEP219 to i64, !dbg !101
  %cusan_isInvalidPtr690 = icmp uge i64 %cusan_ptrInt689, -9223372036854775808, !dbg !101
  %cusan_rawPtrInt691 = and i64 %cusan_ptrInt689, -1152640029630136321, !dbg !101
  %cusan_rawPtr692 = inttoptr i64 %cusan_rawPtrInt691 to ptr, !dbg !101
  %cusan_isLocalShifted693 = lshr i64 %cusan_ptrInt689, 48, !dbg !101
  %cusan_isLocal694 = and i64 %cusan_isLocalShifted693, 1, !dbg !101
  %cusan_dynOff695 = mul i64 %cusan_isLocal694, 8, !dbg !101
  %cusan_dynOff696 = add i64 %cusan_dynOff695, 41, !dbg !101
  %cusan_ptrEpoch697 = lshr i64 %cusan_ptrInt689, 54, !dbg !101
  %cusan_ptrEpochCast698 = trunc i64 %cusan_ptrEpoch697 to i8, !dbg !101
  %cusan_isEpochInvalid699 = icmp ugt i8 %cusan_ptrEpochCast698, %cusan_epochRem, !dbg !101
  %cusan_isLocali1700 = trunc i64 %cusan_isLocal694 to i1, !dbg !101
  %cusan_isEpochInvalidOrPtr701 = and i1 %cusan_isEpochInvalid699, %cusan_isLocali1700, !dbg !101
  %cusan_tagPart702 = lshr i64 %cusan_ptrInt689, %cusan_dynOff696, !dbg !101
  %cusan_tag703 = and i64 %cusan_tagPart702, 63, !dbg !101
  %cusan_alignMask704 = shl i64 8, %cusan_tag703, !dbg !101
  %cusan_alignMask705 = sub i64 %cusan_alignMask704, 1, !dbg !101
  %cusan_alignMask706 = xor i64 %cusan_alignMask705, -1, !dbg !101
  %cusan_alignedPtrInt707 = and i64 %cusan_rawPtrInt691, %cusan_alignMask706, !dbg !101
  %cusan_alignedPtr708 = inttoptr i64 %cusan_alignedPtrInt707 to ptr, !dbg !101
  %cusan_exactSize709 = load i64, ptr %cusan_alignedPtr708, align 8, !dbg !101
  %cusan_bound710 = add i64 %cusan_rawPtrInt691, 4, !dbg !101
  %cusan_sizeBound711 = add i64 %cusan_alignedPtrInt707, %cusan_exactSize709, !dbg !101
  %cusan_isInvalid712 = icmp ugt i64 %cusan_bound710, %cusan_sizeBound711, !dbg !101
  %cusan_accessOff713 = sub i64 %cusan_rawPtrInt691, %cusan_alignedPtrInt707, !dbg !101
  %cusan_isInvalidLeft714 = icmp slt i64 %cusan_accessOff713, 8, !dbg !101
  %cusan_isInvalid715 = or i1 %cusan_isInvalid712, %cusan_isInvalidLeft714, !dbg !101
  %cusan_isInvalidFinal716 = or i1 %cusan_isInvalid715, %cusan_isInvalidPtr690, !dbg !101
  %cusan_isInvalidOrEpoch717 = or i1 %cusan_isInvalidFinal716, %cusan_isEpochInvalidOrPtr701, !dbg !101
  br i1 %cusan_isInvalidOrEpoch717, label %cusan_warn718, label %mem.cont719, !dbg !101, !prof !19

mem.cont719:                                      ; preds = %cusan_warn718, %mem.cont688
  %129 = load float, ptr %cusan_rawPtr692, align 4, !dbg !101, !tbaa !53, !cusan_instrumented !14
  %130 = fmul contract float %9, %129, !dbg !102
  %131 = fadd contract float %126, %130, !dbg !103
  %132 = fadd contract float %104, %131, !dbg !104
  %133 = fadd contract float %103, %132, !dbg !105
  %134 = getelementptr inbounds float, ptr %0, i64 %105, !dbg !91
  %cusan_origPtrInt220 = ptrtoint ptr %0 to i64, !dbg !91
  %cusan_gepPtrInt221 = ptrtoint ptr %134 to i64, !dbg !91
  %cusan_isLocalShifted222 = lshr i64 %cusan_origPtrInt220, 48, !dbg !91
  %cusan_isLocal223 = and i64 %cusan_isLocalShifted222, 1, !dbg !91
  %cusan_dynOff224 = mul i64 %cusan_isLocal223, 8, !dbg !91
  %cusan_dynOff225 = add i64 %cusan_dynOff224, 41, !dbg !91
  %cusan_tagPart226 = lshr i64 %cusan_origPtrInt220, %cusan_dynOff225, !dbg !91
  %cusan_tag227 = and i64 %cusan_tagPart226, 63, !dbg !91
  %cusan_shiftBaseSize228 = add i64 %cusan_tag227, 3, !dbg !91
  %cusan_leastBits229 = xor i64 %cusan_origPtrInt220, %cusan_gepPtrInt221, !dbg !91
  %cusan_isInvalid230 = lshr i64 %cusan_leastBits229, %cusan_shiftBaseSize228, !dbg !91
  %cusan_isInvalidCmp231 = icmp ugt i64 %cusan_isInvalid230, 0, !dbg !91
  %cusan_isInvalidZExt232 = zext i1 %cusan_isInvalidCmp231 to i64, !dbg !91
  %cusan_isInvalidShifted233 = shl i64 %cusan_isInvalidZExt232, 63, !dbg !91
  %cusan_newGEPInt234 = or i64 %cusan_gepPtrInt221, %cusan_isInvalidShifted233, !dbg !91
  %cusan_newGEP235 = inttoptr i64 %cusan_newGEPInt234 to ptr, !dbg !91
  %cusan_ptrInt720 = ptrtoint ptr %cusan_newGEP235 to i64, !dbg !91
  %cusan_isInvalidPtr721 = icmp uge i64 %cusan_ptrInt720, -9223372036854775808, !dbg !91
  %cusan_rawPtrInt722 = and i64 %cusan_ptrInt720, -1152640029630136321, !dbg !91
  %cusan_rawPtr723 = inttoptr i64 %cusan_rawPtrInt722 to ptr, !dbg !91
  %cusan_isLocalShifted724 = lshr i64 %cusan_ptrInt720, 48, !dbg !91
  %cusan_isLocal725 = and i64 %cusan_isLocalShifted724, 1, !dbg !91
  %cusan_dynOff726 = mul i64 %cusan_isLocal725, 8, !dbg !91
  %cusan_dynOff727 = add i64 %cusan_dynOff726, 41, !dbg !91
  %cusan_ptrEpoch728 = lshr i64 %cusan_ptrInt720, 54, !dbg !91
  %cusan_ptrEpochCast729 = trunc i64 %cusan_ptrEpoch728 to i8, !dbg !91
  %cusan_isEpochInvalid730 = icmp ugt i8 %cusan_ptrEpochCast729, %cusan_epochRem, !dbg !91
  %cusan_isLocali1731 = trunc i64 %cusan_isLocal725 to i1, !dbg !91
  %cusan_isEpochInvalidOrPtr732 = and i1 %cusan_isEpochInvalid730, %cusan_isLocali1731, !dbg !91
  %cusan_tagPart733 = lshr i64 %cusan_ptrInt720, %cusan_dynOff727, !dbg !91
  %cusan_tag734 = and i64 %cusan_tagPart733, 63, !dbg !91
  %cusan_alignMask735 = shl i64 8, %cusan_tag734, !dbg !91
  %cusan_alignMask736 = sub i64 %cusan_alignMask735, 1, !dbg !91
  %cusan_alignMask737 = xor i64 %cusan_alignMask736, -1, !dbg !91
  %cusan_alignedPtrInt738 = and i64 %cusan_rawPtrInt722, %cusan_alignMask737, !dbg !91
  %cusan_alignedPtr739 = inttoptr i64 %cusan_alignedPtrInt738 to ptr, !dbg !91
  %cusan_exactSize740 = load i64, ptr %cusan_alignedPtr739, align 8, !dbg !91
  %cusan_bound741 = add i64 %cusan_rawPtrInt722, 4, !dbg !91
  %cusan_sizeBound742 = add i64 %cusan_alignedPtrInt738, %cusan_exactSize740, !dbg !91
  %cusan_isInvalid743 = icmp ugt i64 %cusan_bound741, %cusan_sizeBound742, !dbg !91
  %cusan_accessOff744 = sub i64 %cusan_rawPtrInt722, %cusan_alignedPtrInt738, !dbg !91
  %cusan_isInvalidLeft745 = icmp slt i64 %cusan_accessOff744, 8, !dbg !91
  %cusan_isInvalid746 = or i1 %cusan_isInvalid743, %cusan_isInvalidLeft745, !dbg !91
  %cusan_isInvalidFinal747 = or i1 %cusan_isInvalid746, %cusan_isInvalidPtr721, !dbg !91
  %cusan_isInvalidOrEpoch748 = or i1 %cusan_isInvalidFinal747, %cusan_isEpochInvalidOrPtr732, !dbg !91
  br i1 %cusan_isInvalidOrEpoch748, label %cusan_warn749, label %mem.cont750, !dbg !91, !prof !19

mem.cont750:                                      ; preds = %cusan_warn749, %mem.cont719
  %135 = load float, ptr %cusan_rawPtr723, align 4, !dbg !91, !tbaa !53, !cusan_instrumented !14
  %136 = fmul contract float %3, %135, !dbg !106
  %137 = fadd contract float %136, %133, !dbg !107
  %138 = fadd contract float %90, %137, !dbg !108
  %139 = getelementptr inbounds float, ptr %2, i64 %105, !dbg !109
  %cusan_origPtrInt236 = ptrtoint ptr %2 to i64, !dbg !110
  %cusan_gepPtrInt237 = ptrtoint ptr %139 to i64, !dbg !110
  %cusan_isLocalShifted238 = lshr i64 %cusan_origPtrInt236, 48, !dbg !110
  %cusan_isLocal239 = and i64 %cusan_isLocalShifted238, 1, !dbg !110
  %cusan_dynOff240 = mul i64 %cusan_isLocal239, 8, !dbg !110
  %cusan_dynOff241 = add i64 %cusan_dynOff240, 41, !dbg !110
  %cusan_tagPart242 = lshr i64 %cusan_origPtrInt236, %cusan_dynOff241, !dbg !110
  %cusan_tag243 = and i64 %cusan_tagPart242, 63, !dbg !110
  %cusan_shiftBaseSize244 = add i64 %cusan_tag243, 3, !dbg !110
  %cusan_leastBits245 = xor i64 %cusan_origPtrInt236, %cusan_gepPtrInt237, !dbg !110
  %cusan_isInvalid246 = lshr i64 %cusan_leastBits245, %cusan_shiftBaseSize244, !dbg !110
  %cusan_isInvalidCmp247 = icmp ugt i64 %cusan_isInvalid246, 0, !dbg !110
  %cusan_isInvalidZExt248 = zext i1 %cusan_isInvalidCmp247 to i64, !dbg !110
  %cusan_isInvalidShifted249 = shl i64 %cusan_isInvalidZExt248, 63, !dbg !110
  %cusan_newGEPInt250 = or i64 %cusan_gepPtrInt237, %cusan_isInvalidShifted249, !dbg !110
  %cusan_newGEP251 = inttoptr i64 %cusan_newGEPInt250 to ptr, !dbg !110
  %cusan_ptrInt751 = ptrtoint ptr %cusan_newGEP251 to i64, !dbg !110
  %cusan_isInvalidPtr752 = icmp uge i64 %cusan_ptrInt751, -9223372036854775808, !dbg !110
  %cusan_rawPtrInt753 = and i64 %cusan_ptrInt751, -1152640029630136321, !dbg !110
  %cusan_rawPtr754 = inttoptr i64 %cusan_rawPtrInt753 to ptr, !dbg !110
  %cusan_isLocalShifted755 = lshr i64 %cusan_ptrInt751, 48, !dbg !110
  %cusan_isLocal756 = and i64 %cusan_isLocalShifted755, 1, !dbg !110
  %cusan_dynOff757 = mul i64 %cusan_isLocal756, 8, !dbg !110
  %cusan_dynOff758 = add i64 %cusan_dynOff757, 41, !dbg !110
  %cusan_ptrEpoch759 = lshr i64 %cusan_ptrInt751, 54, !dbg !110
  %cusan_ptrEpochCast760 = trunc i64 %cusan_ptrEpoch759 to i8, !dbg !110
  %cusan_isEpochInvalid761 = icmp ugt i8 %cusan_ptrEpochCast760, %cusan_epochRem, !dbg !110
  %cusan_isLocali1762 = trunc i64 %cusan_isLocal756 to i1, !dbg !110
  %cusan_isEpochInvalidOrPtr763 = and i1 %cusan_isEpochInvalid761, %cusan_isLocali1762, !dbg !110
  %cusan_tagPart764 = lshr i64 %cusan_ptrInt751, %cusan_dynOff758, !dbg !110
  %cusan_tag765 = and i64 %cusan_tagPart764, 63, !dbg !110
  %cusan_alignMask766 = shl i64 8, %cusan_tag765, !dbg !110
  %cusan_alignMask767 = sub i64 %cusan_alignMask766, 1, !dbg !110
  %cusan_alignMask768 = xor i64 %cusan_alignMask767, -1, !dbg !110
  %cusan_alignedPtrInt769 = and i64 %cusan_rawPtrInt753, %cusan_alignMask768, !dbg !110
  %cusan_alignedPtr770 = inttoptr i64 %cusan_alignedPtrInt769 to ptr, !dbg !110
  %cusan_exactSize771 = load i64, ptr %cusan_alignedPtr770, align 8, !dbg !110
  %cusan_bound772 = add i64 %cusan_rawPtrInt753, 4, !dbg !110
  %cusan_sizeBound773 = add i64 %cusan_alignedPtrInt769, %cusan_exactSize771, !dbg !110
  %cusan_isInvalid774 = icmp ugt i64 %cusan_bound772, %cusan_sizeBound773, !dbg !110
  %cusan_accessOff775 = sub i64 %cusan_rawPtrInt753, %cusan_alignedPtrInt769, !dbg !110
  %cusan_isInvalidLeft776 = icmp slt i64 %cusan_accessOff775, 8, !dbg !110
  %cusan_isInvalid777 = or i1 %cusan_isInvalid774, %cusan_isInvalidLeft776, !dbg !110
  %cusan_isInvalidFinal778 = or i1 %cusan_isInvalid777, %cusan_isInvalidPtr752, !dbg !110
  %cusan_isInvalidOrEpoch779 = or i1 %cusan_isInvalidFinal778, %cusan_isEpochInvalidOrPtr763, !dbg !110
  br i1 %cusan_isInvalidOrEpoch779, label %cusan_warn780, label %mem.cont781, !dbg !110, !prof !19

mem.cont781:                                      ; preds = %cusan_warn780, %mem.cont750
  store float %138, ptr %cusan_rawPtr754, align 4, !dbg !110, !tbaa !53, !cusan_instrumented !14
  ret void, !dbg !111

140:                                              ; preds = %mem.cont998, %98
  %141 = phi i32 [ %189, %mem.cont998 ], [ %96, %98 ]
  %142 = phi i32 [ %188, %mem.cont998 ], [ %95, %98 ]
  %143 = phi i32 [ %187, %mem.cont998 ], [ %94, %98 ]
  %144 = phi i32 [ %186, %mem.cont998 ], [ %93, %98 ]
  %145 = phi i32 [ %185, %mem.cont998 ], [ 1, %98 ]
  %146 = phi float [ %152, %mem.cont998 ], [ %60, %98 ]
  %147 = phi float [ %146, %mem.cont998 ], [ %56, %98 ]
  %148 = phi i32 [ %149, %mem.cont998 ], [ %57, %98 ]
  %149 = add nsw i32 %148, %39, !dbg !112
  %150 = sext i32 %149 to i64, !dbg !86
  %151 = getelementptr inbounds float, ptr %1, i64 %150, !dbg !86
  %cusan_origPtrInt252 = ptrtoint ptr %1 to i64, !dbg !86
  %cusan_gepPtrInt253 = ptrtoint ptr %151 to i64, !dbg !86
  %cusan_isLocalShifted254 = lshr i64 %cusan_origPtrInt252, 48, !dbg !86
  %cusan_isLocal255 = and i64 %cusan_isLocalShifted254, 1, !dbg !86
  %cusan_dynOff256 = mul i64 %cusan_isLocal255, 8, !dbg !86
  %cusan_dynOff257 = add i64 %cusan_dynOff256, 41, !dbg !86
  %cusan_tagPart258 = lshr i64 %cusan_origPtrInt252, %cusan_dynOff257, !dbg !86
  %cusan_tag259 = and i64 %cusan_tagPart258, 63, !dbg !86
  %cusan_shiftBaseSize260 = add i64 %cusan_tag259, 3, !dbg !86
  %cusan_leastBits261 = xor i64 %cusan_origPtrInt252, %cusan_gepPtrInt253, !dbg !86
  %cusan_isInvalid262 = lshr i64 %cusan_leastBits261, %cusan_shiftBaseSize260, !dbg !86
  %cusan_isInvalidCmp263 = icmp ugt i64 %cusan_isInvalid262, 0, !dbg !86
  %cusan_isInvalidZExt264 = zext i1 %cusan_isInvalidCmp263 to i64, !dbg !86
  %cusan_isInvalidShifted265 = shl i64 %cusan_isInvalidZExt264, 63, !dbg !86
  %cusan_newGEPInt266 = or i64 %cusan_gepPtrInt253, %cusan_isInvalidShifted265, !dbg !86
  %cusan_newGEP267 = inttoptr i64 %cusan_newGEPInt266 to ptr, !dbg !86
  %cusan_ptrInt782 = ptrtoint ptr %cusan_newGEP267 to i64, !dbg !86
  %cusan_isInvalidPtr783 = icmp uge i64 %cusan_ptrInt782, -9223372036854775808, !dbg !86
  %cusan_rawPtrInt784 = and i64 %cusan_ptrInt782, -1152640029630136321, !dbg !86
  %cusan_rawPtr785 = inttoptr i64 %cusan_rawPtrInt784 to ptr, !dbg !86
  %cusan_isLocalShifted786 = lshr i64 %cusan_ptrInt782, 48, !dbg !86
  %cusan_isLocal787 = and i64 %cusan_isLocalShifted786, 1, !dbg !86
  %cusan_dynOff788 = mul i64 %cusan_isLocal787, 8, !dbg !86
  %cusan_dynOff789 = add i64 %cusan_dynOff788, 41, !dbg !86
  %cusan_ptrEpoch790 = lshr i64 %cusan_ptrInt782, 54, !dbg !86
  %cusan_ptrEpochCast791 = trunc i64 %cusan_ptrEpoch790 to i8, !dbg !86
  %cusan_isEpochInvalid792 = icmp ugt i8 %cusan_ptrEpochCast791, %cusan_epochRem, !dbg !86
  %cusan_isLocali1793 = trunc i64 %cusan_isLocal787 to i1, !dbg !86
  %cusan_isEpochInvalidOrPtr794 = and i1 %cusan_isEpochInvalid792, %cusan_isLocali1793, !dbg !86
  %cusan_tagPart795 = lshr i64 %cusan_ptrInt782, %cusan_dynOff789, !dbg !86
  %cusan_tag796 = and i64 %cusan_tagPart795, 63, !dbg !86
  %cusan_alignMask797 = shl i64 8, %cusan_tag796, !dbg !86
  %cusan_alignMask798 = sub i64 %cusan_alignMask797, 1, !dbg !86
  %cusan_alignMask799 = xor i64 %cusan_alignMask798, -1, !dbg !86
  %cusan_alignedPtrInt800 = and i64 %cusan_rawPtrInt784, %cusan_alignMask799, !dbg !86
  %cusan_alignedPtr801 = inttoptr i64 %cusan_alignedPtrInt800 to ptr, !dbg !86
  %cusan_exactSize802 = load i64, ptr %cusan_alignedPtr801, align 8, !dbg !86
  %cusan_bound803 = add i64 %cusan_rawPtrInt784, 4, !dbg !86
  %cusan_sizeBound804 = add i64 %cusan_alignedPtrInt800, %cusan_exactSize802, !dbg !86
  %cusan_isInvalid805 = icmp ugt i64 %cusan_bound803, %cusan_sizeBound804, !dbg !86
  %cusan_accessOff806 = sub i64 %cusan_rawPtrInt784, %cusan_alignedPtrInt800, !dbg !86
  %cusan_isInvalidLeft807 = icmp slt i64 %cusan_accessOff806, 8, !dbg !86
  %cusan_isInvalid808 = or i1 %cusan_isInvalid805, %cusan_isInvalidLeft807, !dbg !86
  %cusan_isInvalidFinal809 = or i1 %cusan_isInvalid808, %cusan_isInvalidPtr783, !dbg !86
  %cusan_isInvalidOrEpoch810 = or i1 %cusan_isInvalidFinal809, %cusan_isEpochInvalidOrPtr794, !dbg !86
  br i1 %cusan_isInvalidOrEpoch810, label %cusan_warn811, label %mem.cont812, !dbg !86, !prof !19

mem.cont812:                                      ; preds = %cusan_warn811, %140
  %152 = load float, ptr %cusan_rawPtr785, align 4, !dbg !86, !tbaa !53, !cusan_instrumented !14
  %153 = fmul contract float %13, %146, !dbg !113
  %154 = sext i32 %141 to i64, !dbg !114
  %155 = getelementptr inbounds float, ptr %1, i64 %154, !dbg !114
  %cusan_origPtrInt268 = ptrtoint ptr %1 to i64, !dbg !114
  %cusan_gepPtrInt269 = ptrtoint ptr %155 to i64, !dbg !114
  %cusan_isLocalShifted270 = lshr i64 %cusan_origPtrInt268, 48, !dbg !114
  %cusan_isLocal271 = and i64 %cusan_isLocalShifted270, 1, !dbg !114
  %cusan_dynOff272 = mul i64 %cusan_isLocal271, 8, !dbg !114
  %cusan_dynOff273 = add i64 %cusan_dynOff272, 41, !dbg !114
  %cusan_tagPart274 = lshr i64 %cusan_origPtrInt268, %cusan_dynOff273, !dbg !114
  %cusan_tag275 = and i64 %cusan_tagPart274, 63, !dbg !114
  %cusan_shiftBaseSize276 = add i64 %cusan_tag275, 3, !dbg !114
  %cusan_leastBits277 = xor i64 %cusan_origPtrInt268, %cusan_gepPtrInt269, !dbg !114
  %cusan_isInvalid278 = lshr i64 %cusan_leastBits277, %cusan_shiftBaseSize276, !dbg !114
  %cusan_isInvalidCmp279 = icmp ugt i64 %cusan_isInvalid278, 0, !dbg !114
  %cusan_isInvalidZExt280 = zext i1 %cusan_isInvalidCmp279 to i64, !dbg !114
  %cusan_isInvalidShifted281 = shl i64 %cusan_isInvalidZExt280, 63, !dbg !114
  %cusan_newGEPInt282 = or i64 %cusan_gepPtrInt269, %cusan_isInvalidShifted281, !dbg !114
  %cusan_newGEP283 = inttoptr i64 %cusan_newGEPInt282 to ptr, !dbg !114
  %cusan_ptrInt813 = ptrtoint ptr %cusan_newGEP283 to i64, !dbg !114
  %cusan_isInvalidPtr814 = icmp uge i64 %cusan_ptrInt813, -9223372036854775808, !dbg !114
  %cusan_rawPtrInt815 = and i64 %cusan_ptrInt813, -1152640029630136321, !dbg !114
  %cusan_rawPtr816 = inttoptr i64 %cusan_rawPtrInt815 to ptr, !dbg !114
  %cusan_isLocalShifted817 = lshr i64 %cusan_ptrInt813, 48, !dbg !114
  %cusan_isLocal818 = and i64 %cusan_isLocalShifted817, 1, !dbg !114
  %cusan_dynOff819 = mul i64 %cusan_isLocal818, 8, !dbg !114
  %cusan_dynOff820 = add i64 %cusan_dynOff819, 41, !dbg !114
  %cusan_ptrEpoch821 = lshr i64 %cusan_ptrInt813, 54, !dbg !114
  %cusan_ptrEpochCast822 = trunc i64 %cusan_ptrEpoch821 to i8, !dbg !114
  %cusan_isEpochInvalid823 = icmp ugt i8 %cusan_ptrEpochCast822, %cusan_epochRem, !dbg !114
  %cusan_isLocali1824 = trunc i64 %cusan_isLocal818 to i1, !dbg !114
  %cusan_isEpochInvalidOrPtr825 = and i1 %cusan_isEpochInvalid823, %cusan_isLocali1824, !dbg !114
  %cusan_tagPart826 = lshr i64 %cusan_ptrInt813, %cusan_dynOff820, !dbg !114
  %cusan_tag827 = and i64 %cusan_tagPart826, 63, !dbg !114
  %cusan_alignMask828 = shl i64 8, %cusan_tag827, !dbg !114
  %cusan_alignMask829 = sub i64 %cusan_alignMask828, 1, !dbg !114
  %cusan_alignMask830 = xor i64 %cusan_alignMask829, -1, !dbg !114
  %cusan_alignedPtrInt831 = and i64 %cusan_rawPtrInt815, %cusan_alignMask830, !dbg !114
  %cusan_alignedPtr832 = inttoptr i64 %cusan_alignedPtrInt831 to ptr, !dbg !114
  %cusan_exactSize833 = load i64, ptr %cusan_alignedPtr832, align 8, !dbg !114
  %cusan_bound834 = add i64 %cusan_rawPtrInt815, 4, !dbg !114
  %cusan_sizeBound835 = add i64 %cusan_alignedPtrInt831, %cusan_exactSize833, !dbg !114
  %cusan_isInvalid836 = icmp ugt i64 %cusan_bound834, %cusan_sizeBound835, !dbg !114
  %cusan_accessOff837 = sub i64 %cusan_rawPtrInt815, %cusan_alignedPtrInt831, !dbg !114
  %cusan_isInvalidLeft838 = icmp slt i64 %cusan_accessOff837, 8, !dbg !114
  %cusan_isInvalid839 = or i1 %cusan_isInvalid836, %cusan_isInvalidLeft838, !dbg !114
  %cusan_isInvalidFinal840 = or i1 %cusan_isInvalid839, %cusan_isInvalidPtr814, !dbg !114
  %cusan_isInvalidOrEpoch841 = or i1 %cusan_isInvalidFinal840, %cusan_isEpochInvalidOrPtr825, !dbg !114
  br i1 %cusan_isInvalidOrEpoch841, label %cusan_warn842, label %mem.cont843, !dbg !114, !prof !19

mem.cont843:                                      ; preds = %cusan_warn842, %mem.cont812
  %156 = load float, ptr %cusan_rawPtr816, align 4, !dbg !114, !tbaa !53, !cusan_instrumented !14
  %157 = fmul contract float %8, %156, !dbg !115
  %158 = fadd contract float %153, %157, !dbg !116
  %159 = sext i32 %142 to i64, !dbg !117
  %160 = getelementptr inbounds float, ptr %1, i64 %159, !dbg !117
  %cusan_origPtrInt284 = ptrtoint ptr %1 to i64, !dbg !117
  %cusan_gepPtrInt285 = ptrtoint ptr %160 to i64, !dbg !117
  %cusan_isLocalShifted286 = lshr i64 %cusan_origPtrInt284, 48, !dbg !117
  %cusan_isLocal287 = and i64 %cusan_isLocalShifted286, 1, !dbg !117
  %cusan_dynOff288 = mul i64 %cusan_isLocal287, 8, !dbg !117
  %cusan_dynOff289 = add i64 %cusan_dynOff288, 41, !dbg !117
  %cusan_tagPart290 = lshr i64 %cusan_origPtrInt284, %cusan_dynOff289, !dbg !117
  %cusan_tag291 = and i64 %cusan_tagPart290, 63, !dbg !117
  %cusan_shiftBaseSize292 = add i64 %cusan_tag291, 3, !dbg !117
  %cusan_leastBits293 = xor i64 %cusan_origPtrInt284, %cusan_gepPtrInt285, !dbg !117
  %cusan_isInvalid294 = lshr i64 %cusan_leastBits293, %cusan_shiftBaseSize292, !dbg !117
  %cusan_isInvalidCmp295 = icmp ugt i64 %cusan_isInvalid294, 0, !dbg !117
  %cusan_isInvalidZExt296 = zext i1 %cusan_isInvalidCmp295 to i64, !dbg !117
  %cusan_isInvalidShifted297 = shl i64 %cusan_isInvalidZExt296, 63, !dbg !117
  %cusan_newGEPInt298 = or i64 %cusan_gepPtrInt285, %cusan_isInvalidShifted297, !dbg !117
  %cusan_newGEP299 = inttoptr i64 %cusan_newGEPInt298 to ptr, !dbg !117
  %cusan_ptrInt844 = ptrtoint ptr %cusan_newGEP299 to i64, !dbg !117
  %cusan_isInvalidPtr845 = icmp uge i64 %cusan_ptrInt844, -9223372036854775808, !dbg !117
  %cusan_rawPtrInt846 = and i64 %cusan_ptrInt844, -1152640029630136321, !dbg !117
  %cusan_rawPtr847 = inttoptr i64 %cusan_rawPtrInt846 to ptr, !dbg !117
  %cusan_isLocalShifted848 = lshr i64 %cusan_ptrInt844, 48, !dbg !117
  %cusan_isLocal849 = and i64 %cusan_isLocalShifted848, 1, !dbg !117
  %cusan_dynOff850 = mul i64 %cusan_isLocal849, 8, !dbg !117
  %cusan_dynOff851 = add i64 %cusan_dynOff850, 41, !dbg !117
  %cusan_ptrEpoch852 = lshr i64 %cusan_ptrInt844, 54, !dbg !117
  %cusan_ptrEpochCast853 = trunc i64 %cusan_ptrEpoch852 to i8, !dbg !117
  %cusan_isEpochInvalid854 = icmp ugt i8 %cusan_ptrEpochCast853, %cusan_epochRem, !dbg !117
  %cusan_isLocali1855 = trunc i64 %cusan_isLocal849 to i1, !dbg !117
  %cusan_isEpochInvalidOrPtr856 = and i1 %cusan_isEpochInvalid854, %cusan_isLocali1855, !dbg !117
  %cusan_tagPart857 = lshr i64 %cusan_ptrInt844, %cusan_dynOff851, !dbg !117
  %cusan_tag858 = and i64 %cusan_tagPart857, 63, !dbg !117
  %cusan_alignMask859 = shl i64 8, %cusan_tag858, !dbg !117
  %cusan_alignMask860 = sub i64 %cusan_alignMask859, 1, !dbg !117
  %cusan_alignMask861 = xor i64 %cusan_alignMask860, -1, !dbg !117
  %cusan_alignedPtrInt862 = and i64 %cusan_rawPtrInt846, %cusan_alignMask861, !dbg !117
  %cusan_alignedPtr863 = inttoptr i64 %cusan_alignedPtrInt862 to ptr, !dbg !117
  %cusan_exactSize864 = load i64, ptr %cusan_alignedPtr863, align 8, !dbg !117
  %cusan_bound865 = add i64 %cusan_rawPtrInt846, 4, !dbg !117
  %cusan_sizeBound866 = add i64 %cusan_alignedPtrInt862, %cusan_exactSize864, !dbg !117
  %cusan_isInvalid867 = icmp ugt i64 %cusan_bound865, %cusan_sizeBound866, !dbg !117
  %cusan_accessOff868 = sub i64 %cusan_rawPtrInt846, %cusan_alignedPtrInt862, !dbg !117
  %cusan_isInvalidLeft869 = icmp slt i64 %cusan_accessOff868, 8, !dbg !117
  %cusan_isInvalid870 = or i1 %cusan_isInvalid867, %cusan_isInvalidLeft869, !dbg !117
  %cusan_isInvalidFinal871 = or i1 %cusan_isInvalid870, %cusan_isInvalidPtr845, !dbg !117
  %cusan_isInvalidOrEpoch872 = or i1 %cusan_isInvalidFinal871, %cusan_isEpochInvalidOrPtr856, !dbg !117
  br i1 %cusan_isInvalidOrEpoch872, label %cusan_warn873, label %mem.cont874, !dbg !117, !prof !19

mem.cont874:                                      ; preds = %cusan_warn873, %mem.cont843
  %161 = load float, ptr %cusan_rawPtr847, align 4, !dbg !117, !tbaa !53, !cusan_instrumented !14
  %162 = fmul contract float %7, %161, !dbg !118
  %163 = fadd contract float %158, %162, !dbg !119
  %164 = sext i32 %144 to i64, !dbg !120
  %165 = getelementptr inbounds float, ptr %1, i64 %164, !dbg !120
  %cusan_origPtrInt300 = ptrtoint ptr %1 to i64, !dbg !120
  %cusan_gepPtrInt301 = ptrtoint ptr %165 to i64, !dbg !120
  %cusan_isLocalShifted302 = lshr i64 %cusan_origPtrInt300, 48, !dbg !120
  %cusan_isLocal303 = and i64 %cusan_isLocalShifted302, 1, !dbg !120
  %cusan_dynOff304 = mul i64 %cusan_isLocal303, 8, !dbg !120
  %cusan_dynOff305 = add i64 %cusan_dynOff304, 41, !dbg !120
  %cusan_tagPart306 = lshr i64 %cusan_origPtrInt300, %cusan_dynOff305, !dbg !120
  %cusan_tag307 = and i64 %cusan_tagPart306, 63, !dbg !120
  %cusan_shiftBaseSize308 = add i64 %cusan_tag307, 3, !dbg !120
  %cusan_leastBits309 = xor i64 %cusan_origPtrInt300, %cusan_gepPtrInt301, !dbg !120
  %cusan_isInvalid310 = lshr i64 %cusan_leastBits309, %cusan_shiftBaseSize308, !dbg !120
  %cusan_isInvalidCmp311 = icmp ugt i64 %cusan_isInvalid310, 0, !dbg !120
  %cusan_isInvalidZExt312 = zext i1 %cusan_isInvalidCmp311 to i64, !dbg !120
  %cusan_isInvalidShifted313 = shl i64 %cusan_isInvalidZExt312, 63, !dbg !120
  %cusan_newGEPInt314 = or i64 %cusan_gepPtrInt301, %cusan_isInvalidShifted313, !dbg !120
  %cusan_newGEP315 = inttoptr i64 %cusan_newGEPInt314 to ptr, !dbg !120
  %cusan_ptrInt875 = ptrtoint ptr %cusan_newGEP315 to i64, !dbg !120
  %cusan_isInvalidPtr876 = icmp uge i64 %cusan_ptrInt875, -9223372036854775808, !dbg !120
  %cusan_rawPtrInt877 = and i64 %cusan_ptrInt875, -1152640029630136321, !dbg !120
  %cusan_rawPtr878 = inttoptr i64 %cusan_rawPtrInt877 to ptr, !dbg !120
  %cusan_isLocalShifted879 = lshr i64 %cusan_ptrInt875, 48, !dbg !120
  %cusan_isLocal880 = and i64 %cusan_isLocalShifted879, 1, !dbg !120
  %cusan_dynOff881 = mul i64 %cusan_isLocal880, 8, !dbg !120
  %cusan_dynOff882 = add i64 %cusan_dynOff881, 41, !dbg !120
  %cusan_ptrEpoch883 = lshr i64 %cusan_ptrInt875, 54, !dbg !120
  %cusan_ptrEpochCast884 = trunc i64 %cusan_ptrEpoch883 to i8, !dbg !120
  %cusan_isEpochInvalid885 = icmp ugt i8 %cusan_ptrEpochCast884, %cusan_epochRem, !dbg !120
  %cusan_isLocali1886 = trunc i64 %cusan_isLocal880 to i1, !dbg !120
  %cusan_isEpochInvalidOrPtr887 = and i1 %cusan_isEpochInvalid885, %cusan_isLocali1886, !dbg !120
  %cusan_tagPart888 = lshr i64 %cusan_ptrInt875, %cusan_dynOff882, !dbg !120
  %cusan_tag889 = and i64 %cusan_tagPart888, 63, !dbg !120
  %cusan_alignMask890 = shl i64 8, %cusan_tag889, !dbg !120
  %cusan_alignMask891 = sub i64 %cusan_alignMask890, 1, !dbg !120
  %cusan_alignMask892 = xor i64 %cusan_alignMask891, -1, !dbg !120
  %cusan_alignedPtrInt893 = and i64 %cusan_rawPtrInt877, %cusan_alignMask892, !dbg !120
  %cusan_alignedPtr894 = inttoptr i64 %cusan_alignedPtrInt893 to ptr, !dbg !120
  %cusan_exactSize895 = load i64, ptr %cusan_alignedPtr894, align 8, !dbg !120
  %cusan_bound896 = add i64 %cusan_rawPtrInt877, 4, !dbg !120
  %cusan_sizeBound897 = add i64 %cusan_alignedPtrInt893, %cusan_exactSize895, !dbg !120
  %cusan_isInvalid898 = icmp ugt i64 %cusan_bound896, %cusan_sizeBound897, !dbg !120
  %cusan_accessOff899 = sub i64 %cusan_rawPtrInt877, %cusan_alignedPtrInt893, !dbg !120
  %cusan_isInvalidLeft900 = icmp slt i64 %cusan_accessOff899, 8, !dbg !120
  %cusan_isInvalid901 = or i1 %cusan_isInvalid898, %cusan_isInvalidLeft900, !dbg !120
  %cusan_isInvalidFinal902 = or i1 %cusan_isInvalid901, %cusan_isInvalidPtr876, !dbg !120
  %cusan_isInvalidOrEpoch903 = or i1 %cusan_isInvalidFinal902, %cusan_isEpochInvalidOrPtr887, !dbg !120
  br i1 %cusan_isInvalidOrEpoch903, label %cusan_warn904, label %mem.cont905, !dbg !120, !prof !19

mem.cont905:                                      ; preds = %cusan_warn904, %mem.cont874
  %166 = load float, ptr %cusan_rawPtr878, align 4, !dbg !120, !tbaa !53, !cusan_instrumented !14
  %167 = fmul contract float %10, %166, !dbg !121
  %168 = fadd contract float %163, %167, !dbg !122
  %169 = sext i32 %143 to i64, !dbg !123
  %170 = getelementptr inbounds float, ptr %1, i64 %169, !dbg !123
  %cusan_origPtrInt316 = ptrtoint ptr %1 to i64, !dbg !123
  %cusan_gepPtrInt317 = ptrtoint ptr %170 to i64, !dbg !123
  %cusan_isLocalShifted318 = lshr i64 %cusan_origPtrInt316, 48, !dbg !123
  %cusan_isLocal319 = and i64 %cusan_isLocalShifted318, 1, !dbg !123
  %cusan_dynOff320 = mul i64 %cusan_isLocal319, 8, !dbg !123
  %cusan_dynOff321 = add i64 %cusan_dynOff320, 41, !dbg !123
  %cusan_tagPart322 = lshr i64 %cusan_origPtrInt316, %cusan_dynOff321, !dbg !123
  %cusan_tag323 = and i64 %cusan_tagPart322, 63, !dbg !123
  %cusan_shiftBaseSize324 = add i64 %cusan_tag323, 3, !dbg !123
  %cusan_leastBits325 = xor i64 %cusan_origPtrInt316, %cusan_gepPtrInt317, !dbg !123
  %cusan_isInvalid326 = lshr i64 %cusan_leastBits325, %cusan_shiftBaseSize324, !dbg !123
  %cusan_isInvalidCmp327 = icmp ugt i64 %cusan_isInvalid326, 0, !dbg !123
  %cusan_isInvalidZExt328 = zext i1 %cusan_isInvalidCmp327 to i64, !dbg !123
  %cusan_isInvalidShifted329 = shl i64 %cusan_isInvalidZExt328, 63, !dbg !123
  %cusan_newGEPInt330 = or i64 %cusan_gepPtrInt317, %cusan_isInvalidShifted329, !dbg !123
  %cusan_newGEP331 = inttoptr i64 %cusan_newGEPInt330 to ptr, !dbg !123
  %cusan_ptrInt906 = ptrtoint ptr %cusan_newGEP331 to i64, !dbg !123
  %cusan_isInvalidPtr907 = icmp uge i64 %cusan_ptrInt906, -9223372036854775808, !dbg !123
  %cusan_rawPtrInt908 = and i64 %cusan_ptrInt906, -1152640029630136321, !dbg !123
  %cusan_rawPtr909 = inttoptr i64 %cusan_rawPtrInt908 to ptr, !dbg !123
  %cusan_isLocalShifted910 = lshr i64 %cusan_ptrInt906, 48, !dbg !123
  %cusan_isLocal911 = and i64 %cusan_isLocalShifted910, 1, !dbg !123
  %cusan_dynOff912 = mul i64 %cusan_isLocal911, 8, !dbg !123
  %cusan_dynOff913 = add i64 %cusan_dynOff912, 41, !dbg !123
  %cusan_ptrEpoch914 = lshr i64 %cusan_ptrInt906, 54, !dbg !123
  %cusan_ptrEpochCast915 = trunc i64 %cusan_ptrEpoch914 to i8, !dbg !123
  %cusan_isEpochInvalid916 = icmp ugt i8 %cusan_ptrEpochCast915, %cusan_epochRem, !dbg !123
  %cusan_isLocali1917 = trunc i64 %cusan_isLocal911 to i1, !dbg !123
  %cusan_isEpochInvalidOrPtr918 = and i1 %cusan_isEpochInvalid916, %cusan_isLocali1917, !dbg !123
  %cusan_tagPart919 = lshr i64 %cusan_ptrInt906, %cusan_dynOff913, !dbg !123
  %cusan_tag920 = and i64 %cusan_tagPart919, 63, !dbg !123
  %cusan_alignMask921 = shl i64 8, %cusan_tag920, !dbg !123
  %cusan_alignMask922 = sub i64 %cusan_alignMask921, 1, !dbg !123
  %cusan_alignMask923 = xor i64 %cusan_alignMask922, -1, !dbg !123
  %cusan_alignedPtrInt924 = and i64 %cusan_rawPtrInt908, %cusan_alignMask923, !dbg !123
  %cusan_alignedPtr925 = inttoptr i64 %cusan_alignedPtrInt924 to ptr, !dbg !123
  %cusan_exactSize926 = load i64, ptr %cusan_alignedPtr925, align 8, !dbg !123
  %cusan_bound927 = add i64 %cusan_rawPtrInt908, 4, !dbg !123
  %cusan_sizeBound928 = add i64 %cusan_alignedPtrInt924, %cusan_exactSize926, !dbg !123
  %cusan_isInvalid929 = icmp ugt i64 %cusan_bound927, %cusan_sizeBound928, !dbg !123
  %cusan_accessOff930 = sub i64 %cusan_rawPtrInt908, %cusan_alignedPtrInt924, !dbg !123
  %cusan_isInvalidLeft931 = icmp slt i64 %cusan_accessOff930, 8, !dbg !123
  %cusan_isInvalid932 = or i1 %cusan_isInvalid929, %cusan_isInvalidLeft931, !dbg !123
  %cusan_isInvalidFinal933 = or i1 %cusan_isInvalid932, %cusan_isInvalidPtr907, !dbg !123
  %cusan_isInvalidOrEpoch934 = or i1 %cusan_isInvalidFinal933, %cusan_isEpochInvalidOrPtr918, !dbg !123
  br i1 %cusan_isInvalidOrEpoch934, label %cusan_warn935, label %mem.cont936, !dbg !123, !prof !19

mem.cont936:                                      ; preds = %cusan_warn935, %mem.cont905
  %171 = load float, ptr %cusan_rawPtr909, align 4, !dbg !123, !tbaa !53, !cusan_instrumented !14
  %172 = fmul contract float %9, %171, !dbg !124
  %173 = fadd contract float %168, %172, !dbg !125
  %174 = fmul contract float %12, %147, !dbg !126
  %175 = fadd contract float %174, %173, !dbg !127
  %176 = fmul contract float %11, %152, !dbg !87
  %177 = fadd contract float %176, %175, !dbg !128
  %178 = sext i32 %148 to i64, !dbg !129
  %179 = getelementptr inbounds float, ptr %0, i64 %178, !dbg !129
  %cusan_origPtrInt332 = ptrtoint ptr %0 to i64, !dbg !129
  %cusan_gepPtrInt333 = ptrtoint ptr %179 to i64, !dbg !129
  %cusan_isLocalShifted334 = lshr i64 %cusan_origPtrInt332, 48, !dbg !129
  %cusan_isLocal335 = and i64 %cusan_isLocalShifted334, 1, !dbg !129
  %cusan_dynOff336 = mul i64 %cusan_isLocal335, 8, !dbg !129
  %cusan_dynOff337 = add i64 %cusan_dynOff336, 41, !dbg !129
  %cusan_tagPart338 = lshr i64 %cusan_origPtrInt332, %cusan_dynOff337, !dbg !129
  %cusan_tag339 = and i64 %cusan_tagPart338, 63, !dbg !129
  %cusan_shiftBaseSize340 = add i64 %cusan_tag339, 3, !dbg !129
  %cusan_leastBits341 = xor i64 %cusan_origPtrInt332, %cusan_gepPtrInt333, !dbg !129
  %cusan_isInvalid342 = lshr i64 %cusan_leastBits341, %cusan_shiftBaseSize340, !dbg !129
  %cusan_isInvalidCmp343 = icmp ugt i64 %cusan_isInvalid342, 0, !dbg !129
  %cusan_isInvalidZExt344 = zext i1 %cusan_isInvalidCmp343 to i64, !dbg !129
  %cusan_isInvalidShifted345 = shl i64 %cusan_isInvalidZExt344, 63, !dbg !129
  %cusan_newGEPInt346 = or i64 %cusan_gepPtrInt333, %cusan_isInvalidShifted345, !dbg !129
  %cusan_newGEP347 = inttoptr i64 %cusan_newGEPInt346 to ptr, !dbg !129
  %cusan_ptrInt937 = ptrtoint ptr %cusan_newGEP347 to i64, !dbg !129
  %cusan_isInvalidPtr938 = icmp uge i64 %cusan_ptrInt937, -9223372036854775808, !dbg !129
  %cusan_rawPtrInt939 = and i64 %cusan_ptrInt937, -1152640029630136321, !dbg !129
  %cusan_rawPtr940 = inttoptr i64 %cusan_rawPtrInt939 to ptr, !dbg !129
  %cusan_isLocalShifted941 = lshr i64 %cusan_ptrInt937, 48, !dbg !129
  %cusan_isLocal942 = and i64 %cusan_isLocalShifted941, 1, !dbg !129
  %cusan_dynOff943 = mul i64 %cusan_isLocal942, 8, !dbg !129
  %cusan_dynOff944 = add i64 %cusan_dynOff943, 41, !dbg !129
  %cusan_ptrEpoch945 = lshr i64 %cusan_ptrInt937, 54, !dbg !129
  %cusan_ptrEpochCast946 = trunc i64 %cusan_ptrEpoch945 to i8, !dbg !129
  %cusan_isEpochInvalid947 = icmp ugt i8 %cusan_ptrEpochCast946, %cusan_epochRem, !dbg !129
  %cusan_isLocali1948 = trunc i64 %cusan_isLocal942 to i1, !dbg !129
  %cusan_isEpochInvalidOrPtr949 = and i1 %cusan_isEpochInvalid947, %cusan_isLocali1948, !dbg !129
  %cusan_tagPart950 = lshr i64 %cusan_ptrInt937, %cusan_dynOff944, !dbg !129
  %cusan_tag951 = and i64 %cusan_tagPart950, 63, !dbg !129
  %cusan_alignMask952 = shl i64 8, %cusan_tag951, !dbg !129
  %cusan_alignMask953 = sub i64 %cusan_alignMask952, 1, !dbg !129
  %cusan_alignMask954 = xor i64 %cusan_alignMask953, -1, !dbg !129
  %cusan_alignedPtrInt955 = and i64 %cusan_rawPtrInt939, %cusan_alignMask954, !dbg !129
  %cusan_alignedPtr956 = inttoptr i64 %cusan_alignedPtrInt955 to ptr, !dbg !129
  %cusan_exactSize957 = load i64, ptr %cusan_alignedPtr956, align 8, !dbg !129
  %cusan_bound958 = add i64 %cusan_rawPtrInt939, 4, !dbg !129
  %cusan_sizeBound959 = add i64 %cusan_alignedPtrInt955, %cusan_exactSize957, !dbg !129
  %cusan_isInvalid960 = icmp ugt i64 %cusan_bound958, %cusan_sizeBound959, !dbg !129
  %cusan_accessOff961 = sub i64 %cusan_rawPtrInt939, %cusan_alignedPtrInt955, !dbg !129
  %cusan_isInvalidLeft962 = icmp slt i64 %cusan_accessOff961, 8, !dbg !129
  %cusan_isInvalid963 = or i1 %cusan_isInvalid960, %cusan_isInvalidLeft962, !dbg !129
  %cusan_isInvalidFinal964 = or i1 %cusan_isInvalid963, %cusan_isInvalidPtr938, !dbg !129
  %cusan_isInvalidOrEpoch965 = or i1 %cusan_isInvalidFinal964, %cusan_isEpochInvalidOrPtr949, !dbg !129
  br i1 %cusan_isInvalidOrEpoch965, label %cusan_warn966, label %mem.cont967, !dbg !129, !prof !19

mem.cont967:                                      ; preds = %cusan_warn966, %mem.cont936
  %180 = load float, ptr %cusan_rawPtr940, align 4, !dbg !129, !tbaa !53, !cusan_instrumented !14
  %181 = fmul contract float %3, %180, !dbg !130
  %182 = fadd contract float %181, %177, !dbg !131
  %183 = fadd contract float %90, %182, !dbg !132
  %184 = getelementptr inbounds float, ptr %2, i64 %178, !dbg !133
  %cusan_origPtrInt348 = ptrtoint ptr %2 to i64, !dbg !134
  %cusan_gepPtrInt349 = ptrtoint ptr %184 to i64, !dbg !134
  %cusan_isLocalShifted350 = lshr i64 %cusan_origPtrInt348, 48, !dbg !134
  %cusan_isLocal351 = and i64 %cusan_isLocalShifted350, 1, !dbg !134
  %cusan_dynOff352 = mul i64 %cusan_isLocal351, 8, !dbg !134
  %cusan_dynOff353 = add i64 %cusan_dynOff352, 41, !dbg !134
  %cusan_tagPart354 = lshr i64 %cusan_origPtrInt348, %cusan_dynOff353, !dbg !134
  %cusan_tag355 = and i64 %cusan_tagPart354, 63, !dbg !134
  %cusan_shiftBaseSize356 = add i64 %cusan_tag355, 3, !dbg !134
  %cusan_leastBits357 = xor i64 %cusan_origPtrInt348, %cusan_gepPtrInt349, !dbg !134
  %cusan_isInvalid358 = lshr i64 %cusan_leastBits357, %cusan_shiftBaseSize356, !dbg !134
  %cusan_isInvalidCmp359 = icmp ugt i64 %cusan_isInvalid358, 0, !dbg !134
  %cusan_isInvalidZExt360 = zext i1 %cusan_isInvalidCmp359 to i64, !dbg !134
  %cusan_isInvalidShifted361 = shl i64 %cusan_isInvalidZExt360, 63, !dbg !134
  %cusan_newGEPInt362 = or i64 %cusan_gepPtrInt349, %cusan_isInvalidShifted361, !dbg !134
  %cusan_newGEP363 = inttoptr i64 %cusan_newGEPInt362 to ptr, !dbg !134
  %cusan_ptrInt968 = ptrtoint ptr %cusan_newGEP363 to i64, !dbg !134
  %cusan_isInvalidPtr969 = icmp uge i64 %cusan_ptrInt968, -9223372036854775808, !dbg !134
  %cusan_rawPtrInt970 = and i64 %cusan_ptrInt968, -1152640029630136321, !dbg !134
  %cusan_rawPtr971 = inttoptr i64 %cusan_rawPtrInt970 to ptr, !dbg !134
  %cusan_isLocalShifted972 = lshr i64 %cusan_ptrInt968, 48, !dbg !134
  %cusan_isLocal973 = and i64 %cusan_isLocalShifted972, 1, !dbg !134
  %cusan_dynOff974 = mul i64 %cusan_isLocal973, 8, !dbg !134
  %cusan_dynOff975 = add i64 %cusan_dynOff974, 41, !dbg !134
  %cusan_ptrEpoch976 = lshr i64 %cusan_ptrInt968, 54, !dbg !134
  %cusan_ptrEpochCast977 = trunc i64 %cusan_ptrEpoch976 to i8, !dbg !134
  %cusan_isEpochInvalid978 = icmp ugt i8 %cusan_ptrEpochCast977, %cusan_epochRem, !dbg !134
  %cusan_isLocali1979 = trunc i64 %cusan_isLocal973 to i1, !dbg !134
  %cusan_isEpochInvalidOrPtr980 = and i1 %cusan_isEpochInvalid978, %cusan_isLocali1979, !dbg !134
  %cusan_tagPart981 = lshr i64 %cusan_ptrInt968, %cusan_dynOff975, !dbg !134
  %cusan_tag982 = and i64 %cusan_tagPart981, 63, !dbg !134
  %cusan_alignMask983 = shl i64 8, %cusan_tag982, !dbg !134
  %cusan_alignMask984 = sub i64 %cusan_alignMask983, 1, !dbg !134
  %cusan_alignMask985 = xor i64 %cusan_alignMask984, -1, !dbg !134
  %cusan_alignedPtrInt986 = and i64 %cusan_rawPtrInt970, %cusan_alignMask985, !dbg !134
  %cusan_alignedPtr987 = inttoptr i64 %cusan_alignedPtrInt986 to ptr, !dbg !134
  %cusan_exactSize988 = load i64, ptr %cusan_alignedPtr987, align 8, !dbg !134
  %cusan_bound989 = add i64 %cusan_rawPtrInt970, 4, !dbg !134
  %cusan_sizeBound990 = add i64 %cusan_alignedPtrInt986, %cusan_exactSize988, !dbg !134
  %cusan_isInvalid991 = icmp ugt i64 %cusan_bound989, %cusan_sizeBound990, !dbg !134
  %cusan_accessOff992 = sub i64 %cusan_rawPtrInt970, %cusan_alignedPtrInt986, !dbg !134
  %cusan_isInvalidLeft993 = icmp slt i64 %cusan_accessOff992, 8, !dbg !134
  %cusan_isInvalid994 = or i1 %cusan_isInvalid991, %cusan_isInvalidLeft993, !dbg !134
  %cusan_isInvalidFinal995 = or i1 %cusan_isInvalid994, %cusan_isInvalidPtr969, !dbg !134
  %cusan_isInvalidOrEpoch996 = or i1 %cusan_isInvalidFinal995, %cusan_isEpochInvalidOrPtr980, !dbg !134
  br i1 %cusan_isInvalidOrEpoch996, label %cusan_warn997, label %mem.cont998, !dbg !134, !prof !19

mem.cont998:                                      ; preds = %cusan_warn997, %mem.cont967
  store float %183, ptr %cusan_rawPtr971, align 4, !dbg !134, !tbaa !53, !cusan_instrumented !14
  %185 = add nuw nsw i32 %145, 1, !dbg !135
  %186 = add nsw i32 %144, %39, !dbg !83
  %187 = add nsw i32 %143, %39, !dbg !83
  %188 = add nsw i32 %142, %39, !dbg !83
  %189 = add nsw i32 %141, %39, !dbg !83
  %190 = icmp eq i32 %145, %99, !dbg !84
  br i1 %190, label %100, label %140, !dbg !85, !llvm.loop !136

cusan_warn:                                       ; preds = %14
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !15, !cusan_instrumented !14
  br label %mem.cont, !dbg !15

cusan_warn377:                                    ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !14
  br label %mem.cont378, !dbg !52

cusan_warn408:                                    ; preds = %mem.cont378
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !14
  br label %mem.cont409, !dbg !58

cusan_warn439:                                    ; preds = %mem.cont409
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !60, !cusan_instrumented !14
  br label %mem.cont440, !dbg !60

cusan_warn470:                                    ; preds = %mem.cont440
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !63, !cusan_instrumented !14
  br label %mem.cont471, !dbg !63

cusan_warn501:                                    ; preds = %mem.cont471
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !66, !cusan_instrumented !14
  br label %mem.cont502, !dbg !66

cusan_warn532:                                    ; preds = %mem.cont502
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !69, !cusan_instrumented !14
  br label %mem.cont533, !dbg !69

cusan_warn563:                                    ; preds = %mem.cont533
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !76, !cusan_instrumented !14
  br label %mem.cont564, !dbg !76

cusan_warn594:                                    ; preds = %mem.cont564
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !82, !cusan_instrumented !14
  br label %mem.cont595, !dbg !82

cusan_warn625:                                    ; preds = %102
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !14
  br label %mem.cont626, !dbg !92

cusan_warn656:                                    ; preds = %mem.cont626
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !95, !cusan_instrumented !14
  br label %mem.cont657, !dbg !95

cusan_warn687:                                    ; preds = %mem.cont657
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !98, !cusan_instrumented !14
  br label %mem.cont688, !dbg !98

cusan_warn718:                                    ; preds = %mem.cont688
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !101, !cusan_instrumented !14
  br label %mem.cont719, !dbg !101

cusan_warn749:                                    ; preds = %mem.cont719
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !91, !cusan_instrumented !14
  br label %mem.cont750, !dbg !91

cusan_warn780:                                    ; preds = %mem.cont750
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !110, !cusan_instrumented !14
  br label %mem.cont781, !dbg !110

cusan_warn811:                                    ; preds = %140
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont812, !dbg !86

cusan_warn842:                                    ; preds = %mem.cont812
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !114, !cusan_instrumented !14
  br label %mem.cont843, !dbg !114

cusan_warn873:                                    ; preds = %mem.cont843
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !117, !cusan_instrumented !14
  br label %mem.cont874, !dbg !117

cusan_warn904:                                    ; preds = %mem.cont874
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !120, !cusan_instrumented !14
  br label %mem.cont905, !dbg !120

cusan_warn935:                                    ; preds = %mem.cont905
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !123, !cusan_instrumented !14
  br label %mem.cont936, !dbg !123

cusan_warn966:                                    ; preds = %mem.cont936
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !129, !cusan_instrumented !14
  br label %mem.cont967, !dbg !129

cusan_warn997:                                    ; preds = %mem.cont967
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !134, !cusan_instrumented !14
  br label %mem.cont998, !dbg !134
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #1

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #2 {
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

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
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
!7 = !DIFile(filename: "3D.cu", directory: "/home/john/nvidia/rodinia/cuda/hotspot3D")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "hotspotOpt1", scope: !12, file: !12, line: 3, type: !13, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "./opt1.cu", directory: "/home/john/nvidia/rodinia/cuda/hotspot3D")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 79, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 79, type: !13, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 8, column: 11, scope: !11)
!19 = !{!"branch_weights", i32 0, i32 1}
!20 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 8, column: 24, scope: !11)
!23 = !DILocation(line: 8, column: 22, scope: !11)
!24 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 8, column: 37, scope: !11)
!27 = !DILocation(line: 8, column: 35, scope: !11)
!28 = !DILocation(line: 80, column: 3, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 80, type: !13, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!30 = distinct !DILocation(line: 9, column: 11, scope: !11)
!31 = !DILocation(line: 67, column: 3, scope: !32, inlinedAt: !33)
!32 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 67, type: !13, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!33 = distinct !DILocation(line: 9, column: 24, scope: !11)
!34 = !DILocation(line: 9, column: 22, scope: !11)
!35 = !DILocation(line: 54, column: 3, scope: !36, inlinedAt: !37)
!36 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 54, type: !13, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!37 = distinct !DILocation(line: 9, column: 37, scope: !11)
!38 = !DILocation(line: 9, column: 35, scope: !11)
!39 = !DILocation(line: 11, column: 17, scope: !11)
!40 = !DILocation(line: 11, column: 13, scope: !11)
!41 = !DILocation(line: 12, column: 15, scope: !11)
!42 = !DILocation(line: 14, column: 14, scope: !11)
!43 = !DILocation(line: 14, column: 11, scope: !11)
!44 = !DILocation(line: 15, column: 20, scope: !11)
!45 = !DILocation(line: 15, column: 14, scope: !11)
!46 = !DILocation(line: 15, column: 11, scope: !11)
!47 = !DILocation(line: 16, column: 14, scope: !11)
!48 = !DILocation(line: 16, column: 11, scope: !11)
!49 = !DILocation(line: 17, column: 20, scope: !11)
!50 = !DILocation(line: 17, column: 14, scope: !11)
!51 = !DILocation(line: 17, column: 11, scope: !11)
!52 = !DILocation(line: 20, column: 19, scope: !11)
!53 = !{!54, !54, i64 0}
!54 = !{!"float", !55, i64 0}
!55 = !{!"omnipotent char", !56, i64 0}
!56 = !{!"Simple C++ TBAA"}
!57 = !DILocation(line: 21, column: 17, scope: !11)
!58 = !DILocation(line: 21, column: 11, scope: !11)
!59 = !DILocation(line: 22, column: 16, scope: !11)
!60 = !DILocation(line: 22, column: 31, scope: !11)
!61 = !DILocation(line: 22, column: 29, scope: !11)
!62 = !DILocation(line: 22, column: 24, scope: !11)
!63 = !DILocation(line: 22, column: 45, scope: !11)
!64 = !DILocation(line: 22, column: 43, scope: !11)
!65 = !DILocation(line: 22, column: 38, scope: !11)
!66 = !DILocation(line: 22, column: 59, scope: !11)
!67 = !DILocation(line: 22, column: 57, scope: !11)
!68 = !DILocation(line: 22, column: 52, scope: !11)
!69 = !DILocation(line: 22, column: 73, scope: !11)
!70 = !DILocation(line: 22, column: 71, scope: !11)
!71 = !DILocation(line: 22, column: 66, scope: !11)
!72 = !DILocation(line: 23, column: 16, scope: !11)
!73 = !DILocation(line: 22, column: 80, scope: !11)
!74 = !DILocation(line: 23, column: 29, scope: !11)
!75 = !DILocation(line: 23, column: 24, scope: !11)
!76 = !DILocation(line: 23, column: 45, scope: !11)
!77 = !DILocation(line: 23, column: 43, scope: !11)
!78 = !DILocation(line: 23, column: 37, scope: !11)
!79 = !DILocation(line: 23, column: 55, scope: !11)
!80 = !DILocation(line: 23, column: 50, scope: !11)
!81 = !DILocation(line: 22, column: 3, scope: !11)
!82 = !DILocation(line: 22, column: 11, scope: !11)
!83 = !DILocation(line: 0, scope: !11)
!84 = !DILocation(line: 30, column: 21, scope: !11)
!85 = !DILocation(line: 30, column: 3, scope: !11)
!86 = !DILocation(line: 33, column: 13, scope: !11)
!87 = !DILocation(line: 35, column: 45, scope: !11)
!88 = !DILocation(line: 46, column: 16, scope: !11)
!89 = !DILocation(line: 45, column: 16, scope: !11)
!90 = !DILocation(line: 46, column: 29, scope: !11)
!91 = !DILocation(line: 46, column: 45, scope: !11)
!92 = !DILocation(line: 45, column: 31, scope: !11)
!93 = !DILocation(line: 45, column: 29, scope: !11)
!94 = !DILocation(line: 45, column: 24, scope: !11)
!95 = !DILocation(line: 45, column: 45, scope: !11)
!96 = !DILocation(line: 45, column: 43, scope: !11)
!97 = !DILocation(line: 45, column: 38, scope: !11)
!98 = !DILocation(line: 45, column: 59, scope: !11)
!99 = !DILocation(line: 45, column: 57, scope: !11)
!100 = !DILocation(line: 45, column: 52, scope: !11)
!101 = !DILocation(line: 45, column: 73, scope: !11)
!102 = !DILocation(line: 45, column: 71, scope: !11)
!103 = !DILocation(line: 45, column: 66, scope: !11)
!104 = !DILocation(line: 45, column: 80, scope: !11)
!105 = !DILocation(line: 46, column: 24, scope: !11)
!106 = !DILocation(line: 46, column: 43, scope: !11)
!107 = !DILocation(line: 46, column: 37, scope: !11)
!108 = !DILocation(line: 46, column: 50, scope: !11)
!109 = !DILocation(line: 45, column: 3, scope: !11)
!110 = !DILocation(line: 45, column: 11, scope: !11)
!111 = !DILocation(line: 48, column: 1, scope: !11)
!112 = !DILocation(line: 33, column: 19, scope: !11)
!113 = !DILocation(line: 34, column: 18, scope: !11)
!114 = !DILocation(line: 34, column: 33, scope: !11)
!115 = !DILocation(line: 34, column: 31, scope: !11)
!116 = !DILocation(line: 34, column: 26, scope: !11)
!117 = !DILocation(line: 34, column: 47, scope: !11)
!118 = !DILocation(line: 34, column: 45, scope: !11)
!119 = !DILocation(line: 34, column: 40, scope: !11)
!120 = !DILocation(line: 34, column: 61, scope: !11)
!121 = !DILocation(line: 34, column: 59, scope: !11)
!122 = !DILocation(line: 34, column: 54, scope: !11)
!123 = !DILocation(line: 35, column: 20, scope: !11)
!124 = !DILocation(line: 35, column: 18, scope: !11)
!125 = !DILocation(line: 34, column: 68, scope: !11)
!126 = !DILocation(line: 35, column: 32, scope: !11)
!127 = !DILocation(line: 35, column: 27, scope: !11)
!128 = !DILocation(line: 35, column: 40, scope: !11)
!129 = !DILocation(line: 35, column: 61, scope: !11)
!130 = !DILocation(line: 35, column: 59, scope: !11)
!131 = !DILocation(line: 35, column: 53, scope: !11)
!132 = !DILocation(line: 35, column: 66, scope: !11)
!133 = !DILocation(line: 34, column: 5, scope: !11)
!134 = !DILocation(line: 34, column: 13, scope: !11)
!135 = !DILocation(line: 30, column: 31, scope: !11)
!136 = distinct !{!136, !85, !137, !138}
!137 = !DILocation(line: 42, column: 3, scope: !11)
!138 = !{!"llvm.loop.mustprogress"}
