; ModuleID = 'src/inference/inference.dev.ll'
source_filename = "src/inference/inference.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.__half2 = type { %struct.__half, %struct.__half }
%struct.__half = type { i16 }
%struct.c_half4 = type { %struct.__half, %struct.__half, %struct.__half, %struct.__half }

@_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem = internal unnamed_addr addrspace(3) global [1024 x float] undef, align 4
@_shared_mem = external dso_local local_unnamed_addr addrspace(3) global [0 x %struct.__half2], align 4
@shared_mem = external dso_local local_unnamed_addr addrspace(3) global [0 x float], align 4
@__cudart_i2opi_f = internal unnamed_addr addrspace(1) constant [6 x i32] [i32 1011060801, i32 -614296167, i32 -181084736, i32 -64530479, i32 1313084713, i32 -1560706194], align 4
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z27kernel_tokens_to_embeddingsP6__halfPiS0_i(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid51 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid51, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %19 = mul i32 %17, %18, !dbg !22
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %21 = add i32 %19, %20, !dbg !26
  %22 = shl nsw i32 %3, 12, !dbg !27
  %23 = icmp slt i32 %21, %22, !dbg !28
  br i1 %23, label %24, label %39, !dbg !28

24:                                               ; preds = %mem.cont
  %25 = sdiv i32 %21, 4096, !dbg !29
  %26 = shl nsw i32 %25, 12, !dbg !30
  %27 = sub i32 %21, %26, !dbg !30
  %28 = sext i32 %25 to i64, !dbg !31
  %29 = getelementptr i32, ptr %1, i64 %28, !dbg !31
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !31
  %cusan_gepPtrInt = ptrtoint ptr %29 to i64, !dbg !31
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !31
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !31
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !31
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !31
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !31
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !31
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !31
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !31
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !31
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !31
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !31
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !31
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !31
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !31
  %30 = getelementptr i8, ptr %cusan_newGEP, i64 4, !dbg !31
  %cusan_origPtrInt3 = ptrtoint ptr %cusan_newGEP to i64, !dbg !31
  %cusan_gepPtrInt4 = ptrtoint ptr %30 to i64, !dbg !31
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !31
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !31
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !31
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !31
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !31
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !31
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !31
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !31
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !31
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !31
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !31
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !31
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !31
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !31
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !31
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !31
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !31
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !31
  %cusan_isLocalShifted52 = lshr i64 %cusan_ptrInt, 48, !dbg !31
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !31
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !31
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !31
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !31
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !31
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !31
  %cusan_isLocali1 = trunc i64 %cusan_isLocal53 to i1, !dbg !31
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !31
  %cusan_tagPart56 = lshr i64 %cusan_ptrInt, %cusan_dynOff55, !dbg !31
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !31
  %cusan_alignMask = shl i64 8, %cusan_tag57, !dbg !31
  %cusan_alignMask58 = sub i64 %cusan_alignMask, 1, !dbg !31
  %cusan_alignMask59 = xor i64 %cusan_alignMask58, -1, !dbg !31
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask59, !dbg !31
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !31
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !31
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !31
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !31
  %cusan_isInvalid60 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !31
  %cusan_accessOff61 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !31
  %cusan_isInvalidLeft62 = icmp slt i64 %cusan_accessOff61, 8, !dbg !31
  %cusan_isInvalid63 = or i1 %cusan_isInvalid60, %cusan_isInvalidLeft62, !dbg !31
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid63, %cusan_isInvalidPtr, !dbg !31
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !31
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn64, label %mem.cont65, !dbg !31, !prof !18

mem.cont65:                                       ; preds = %cusan_warn64, %24
  %31 = load i32, ptr %cusan_rawPtr, align 4, !dbg !31, !tbaa !32, !cusan_instrumented !13
  %32 = shl nsw i32 %31, 12, !dbg !36
  %33 = add nsw i32 %27, %32, !dbg !37
  %34 = sext i32 %33 to i64, !dbg !38
  %35 = getelementptr inbounds %struct.__half, ptr %2, i64 %34, !dbg !38
  %cusan_origPtrInt19 = ptrtoint ptr %2 to i64, !dbg !39
  %cusan_gepPtrInt20 = ptrtoint ptr %35 to i64, !dbg !39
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
  %36 = sext i32 %21 to i64, !dbg !39
  %37 = getelementptr inbounds %struct.__half, ptr %0, i64 %36, !dbg !39
  %cusan_origPtrInt35 = ptrtoint ptr %0 to i64, !dbg !40
  %cusan_gepPtrInt36 = ptrtoint ptr %37 to i64, !dbg !40
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !40
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !40
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !40
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !40
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !40
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !40
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !40
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !40
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !40
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !40
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !40
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !40
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !40
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !40
  %cusan_ptrInt66 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !40
  %cusan_isInvalidPtr67 = icmp uge i64 %cusan_ptrInt66, -9223372036854775808, !dbg !40
  %cusan_rawPtrInt68 = and i64 %cusan_ptrInt66, -1152640029630136321, !dbg !40
  %cusan_rawPtr69 = inttoptr i64 %cusan_rawPtrInt68 to ptr, !dbg !40
  %cusan_isLocalShifted70 = lshr i64 %cusan_ptrInt66, 48, !dbg !40
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !40
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 8, !dbg !40
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !40
  %cusan_ptrEpoch74 = lshr i64 %cusan_ptrInt66, 54, !dbg !40
  %cusan_ptrEpochCast75 = trunc i64 %cusan_ptrEpoch74 to i8, !dbg !40
  %cusan_isEpochInvalid76 = icmp ugt i8 %cusan_ptrEpochCast75, %cusan_epochRem, !dbg !40
  %cusan_isLocali177 = trunc i64 %cusan_isLocal71 to i1, !dbg !40
  %cusan_isEpochInvalidOrPtr78 = and i1 %cusan_isEpochInvalid76, %cusan_isLocali177, !dbg !40
  %cusan_tagPart79 = lshr i64 %cusan_ptrInt66, %cusan_dynOff73, !dbg !40
  %cusan_tag80 = and i64 %cusan_tagPart79, 63, !dbg !40
  %cusan_alignMask81 = shl i64 8, %cusan_tag80, !dbg !40
  %cusan_alignMask82 = sub i64 %cusan_alignMask81, 1, !dbg !40
  %cusan_alignMask83 = xor i64 %cusan_alignMask82, -1, !dbg !40
  %cusan_alignedPtrInt84 = and i64 %cusan_rawPtrInt68, %cusan_alignMask83, !dbg !40
  %cusan_alignedPtr85 = inttoptr i64 %cusan_alignedPtrInt84 to ptr, !dbg !40
  %cusan_exactSize86 = load i64, ptr %cusan_alignedPtr85, align 8, !dbg !40
  %cusan_bound87 = add i64 %cusan_rawPtrInt68, 2, !dbg !40
  %cusan_sizeBound88 = add i64 %cusan_alignedPtrInt84, %cusan_exactSize86, !dbg !40
  %cusan_isInvalid89 = icmp ugt i64 %cusan_bound87, %cusan_sizeBound88, !dbg !40
  %cusan_accessOff90 = sub i64 %cusan_rawPtrInt68, %cusan_alignedPtrInt84, !dbg !40
  %cusan_isInvalidLeft91 = icmp slt i64 %cusan_accessOff90, 8, !dbg !40
  %cusan_isInvalid92 = or i1 %cusan_isInvalid89, %cusan_isInvalidLeft91, !dbg !40
  %cusan_isInvalidFinal93 = or i1 %cusan_isInvalid92, %cusan_isInvalidPtr67, !dbg !40
  %cusan_isInvalidOrEpoch94 = or i1 %cusan_isInvalidFinal93, %cusan_isEpochInvalidOrPtr78, !dbg !40
  br i1 %cusan_isInvalidOrEpoch94, label %cusan_warn95, label %mem.cont96, !dbg !40, !prof !18

mem.cont96:                                       ; preds = %cusan_warn95, %mem.cont65
  %38 = load i16, ptr %cusan_rawPtr69, align 2, !dbg !40, !tbaa !41, !cusan_instrumented !13
  %cusan_ptrInt97 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !40
  %cusan_isInvalidPtr98 = icmp uge i64 %cusan_ptrInt97, -9223372036854775808, !dbg !40
  %cusan_rawPtrInt99 = and i64 %cusan_ptrInt97, -1152640029630136321, !dbg !40
  %cusan_rawPtr100 = inttoptr i64 %cusan_rawPtrInt99 to ptr, !dbg !40
  %cusan_isLocalShifted101 = lshr i64 %cusan_ptrInt97, 48, !dbg !40
  %cusan_isLocal102 = and i64 %cusan_isLocalShifted101, 1, !dbg !40
  %cusan_dynOff103 = mul i64 %cusan_isLocal102, 8, !dbg !40
  %cusan_dynOff104 = add i64 %cusan_dynOff103, 41, !dbg !40
  %cusan_ptrEpoch105 = lshr i64 %cusan_ptrInt97, 54, !dbg !40
  %cusan_ptrEpochCast106 = trunc i64 %cusan_ptrEpoch105 to i8, !dbg !40
  %cusan_isEpochInvalid107 = icmp ugt i8 %cusan_ptrEpochCast106, %cusan_epochRem, !dbg !40
  %cusan_isLocali1108 = trunc i64 %cusan_isLocal102 to i1, !dbg !40
  %cusan_isEpochInvalidOrPtr109 = and i1 %cusan_isEpochInvalid107, %cusan_isLocali1108, !dbg !40
  %cusan_tagPart110 = lshr i64 %cusan_ptrInt97, %cusan_dynOff104, !dbg !40
  %cusan_tag111 = and i64 %cusan_tagPart110, 63, !dbg !40
  %cusan_alignMask112 = shl i64 8, %cusan_tag111, !dbg !40
  %cusan_alignMask113 = sub i64 %cusan_alignMask112, 1, !dbg !40
  %cusan_alignMask114 = xor i64 %cusan_alignMask113, -1, !dbg !40
  %cusan_alignedPtrInt115 = and i64 %cusan_rawPtrInt99, %cusan_alignMask114, !dbg !40
  %cusan_alignedPtr116 = inttoptr i64 %cusan_alignedPtrInt115 to ptr, !dbg !40
  %cusan_exactSize117 = load i64, ptr %cusan_alignedPtr116, align 8, !dbg !40
  %cusan_bound118 = add i64 %cusan_rawPtrInt99, 2, !dbg !40
  %cusan_sizeBound119 = add i64 %cusan_alignedPtrInt115, %cusan_exactSize117, !dbg !40
  %cusan_isInvalid120 = icmp ugt i64 %cusan_bound118, %cusan_sizeBound119, !dbg !40
  %cusan_accessOff121 = sub i64 %cusan_rawPtrInt99, %cusan_alignedPtrInt115, !dbg !40
  %cusan_isInvalidLeft122 = icmp slt i64 %cusan_accessOff121, 8, !dbg !40
  %cusan_isInvalid123 = or i1 %cusan_isInvalid120, %cusan_isInvalidLeft122, !dbg !40
  %cusan_isInvalidFinal124 = or i1 %cusan_isInvalid123, %cusan_isInvalidPtr98, !dbg !40
  %cusan_isInvalidOrEpoch125 = or i1 %cusan_isInvalidFinal124, %cusan_isEpochInvalidOrPtr109, !dbg !40
  br i1 %cusan_isInvalidOrEpoch125, label %cusan_warn126, label %mem.cont127, !dbg !40, !prof !18

mem.cont127:                                      ; preds = %cusan_warn126, %mem.cont96
  store i16 %38, ptr %cusan_rawPtr100, align 2, !dbg !40, !tbaa !41, !cusan_instrumented !13
  br label %39

39:                                               ; preds = %mem.cont127, %mem.cont
  ret void, !dbg !43

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn64:                                     ; preds = %24
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !31, !cusan_instrumented !13
  br label %mem.cont65, !dbg !31

cusan_warn95:                                     ; preds = %mem.cont65
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !13
  br label %mem.cont96, !dbg !40

cusan_warn126:                                    ; preds = %mem.cont96
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !13
  br label %mem.cont127, !dbg !40
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z23kernel_compute_rms_normP6__halfS0_i(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #2 !dbg !44 {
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
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !45
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !45
  %6 = add i32 %5, %4, !dbg !45
  %7 = add i32 %cusan_tid_x, %6, !dbg !45
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !45
  %9 = mul i32 %cusan_blk_z, %8, !dbg !45
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !45
  %11 = add i32 %10, %9, !dbg !45
  %12 = add i32 %cusan_blk_x, %11, !dbg !45
  %13 = mul i32 %12, %blockSize, !dbg !45
  %14 = add i32 %7, %13, !dbg !45
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !45
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !45
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !45
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !45
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !45
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !45
  %15 = add i64 %cusan_lowerV, 1, !dbg !45
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !45
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !45
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !45
  %cusan_isInvalid67 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !45
  br i1 %cusan_isInvalid67, label %cusan_warn, label %mem.cont, !dbg !45, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !45
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !45
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !45
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !45
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !47
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !50
  %19 = mul nuw nsw i32 %17, %18, !dbg !52
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !53
  %21 = add nuw nsw i32 %19, %20, !dbg !55
  %22 = icmp sge i32 %16, %2, !dbg !56
  %23 = icmp samesign ugt i32 %21, 1023
  %24 = or i1 %23, %22, !dbg !56
  br i1 %24, label %162, label %25, !dbg !56

25:                                               ; preds = %mem.cont
  %26 = shl nsw i32 %16, 10, !dbg !57
  %27 = or disjoint i32 %21, %26, !dbg !58
  %28 = zext nneg i32 %27 to i64, !dbg !59
  %29 = getelementptr inbounds nuw %struct.c_half4, ptr %0, i64 %28, !dbg !59
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !59
  %cusan_gepPtrInt = ptrtoint ptr %29 to i64, !dbg !59
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !59
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !59
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !59
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !59
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !59
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !59
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !59
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !59
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !59
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !59
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !59
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !59
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !59
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !59
  %cusan_ptrInt = ptrtoint ptr %29 to i64, !dbg !59
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !59
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !59
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !59
  %cusan_isLocalShifted68 = lshr i64 %cusan_ptrInt, 48, !dbg !59
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !59
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !59
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !59
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !59
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !59
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !59
  %cusan_isLocali1 = trunc i64 %cusan_isLocal69 to i1, !dbg !59
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !59
  %cusan_tagPart72 = lshr i64 %cusan_ptrInt, %cusan_dynOff71, !dbg !59
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !59
  %cusan_alignMask = shl i64 8, %cusan_tag73, !dbg !59
  %cusan_alignMask74 = sub i64 %cusan_alignMask, 1, !dbg !59
  %cusan_alignMask75 = xor i64 %cusan_alignMask74, -1, !dbg !59
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask75, !dbg !59
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !59
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !59
  %cusan_bound = add i64 %cusan_rawPtrInt, 2, !dbg !59
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !59
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !59
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !59
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !59
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !59
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr, !dbg !59
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !59
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn80, label %mem.cont81, !dbg !59, !prof !18

mem.cont81:                                       ; preds = %cusan_warn80, %25
  %30 = load i16, ptr %cusan_rawPtr, align 2, !dbg !59, !tbaa !41, !cusan_instrumented !13
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 2, !dbg !59
  %cusan_origPtrInt3 = ptrtoint ptr %29 to i64, !dbg !59
  %cusan_gepPtrInt4 = ptrtoint ptr %31 to i64, !dbg !59
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !59
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !59
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !59
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !59
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !59
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !59
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !59
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !59
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !59
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !59
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !59
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !59
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !59
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !59
  %cusan_ptrInt82 = ptrtoint ptr %31 to i64, !dbg !59
  %cusan_isInvalidPtr83 = icmp uge i64 %cusan_ptrInt82, -9223372036854775808, !dbg !59
  %cusan_rawPtrInt84 = and i64 %cusan_ptrInt82, -1152640029630136321, !dbg !59
  %cusan_rawPtr85 = inttoptr i64 %cusan_rawPtrInt84 to ptr, !dbg !59
  %cusan_isLocalShifted86 = lshr i64 %cusan_ptrInt82, 48, !dbg !59
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1, !dbg !59
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8, !dbg !59
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41, !dbg !59
  %cusan_ptrEpoch90 = lshr i64 %cusan_ptrInt82, 54, !dbg !59
  %cusan_ptrEpochCast91 = trunc i64 %cusan_ptrEpoch90 to i8, !dbg !59
  %cusan_isEpochInvalid92 = icmp ugt i8 %cusan_ptrEpochCast91, %cusan_epochRem, !dbg !59
  %cusan_isLocali193 = trunc i64 %cusan_isLocal87 to i1, !dbg !59
  %cusan_isEpochInvalidOrPtr94 = and i1 %cusan_isEpochInvalid92, %cusan_isLocali193, !dbg !59
  %cusan_tagPart95 = lshr i64 %cusan_ptrInt82, %cusan_dynOff89, !dbg !59
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !59
  %cusan_alignMask97 = shl i64 8, %cusan_tag96, !dbg !59
  %cusan_alignMask98 = sub i64 %cusan_alignMask97, 1, !dbg !59
  %cusan_alignMask99 = xor i64 %cusan_alignMask98, -1, !dbg !59
  %cusan_alignedPtrInt100 = and i64 %cusan_rawPtrInt84, %cusan_alignMask99, !dbg !59
  %cusan_alignedPtr101 = inttoptr i64 %cusan_alignedPtrInt100 to ptr, !dbg !59
  %cusan_exactSize102 = load i64, ptr %cusan_alignedPtr101, align 8, !dbg !59
  %cusan_bound103 = add i64 %cusan_rawPtrInt84, 2, !dbg !59
  %cusan_sizeBound104 = add i64 %cusan_alignedPtrInt100, %cusan_exactSize102, !dbg !59
  %cusan_isInvalid105 = icmp ugt i64 %cusan_bound103, %cusan_sizeBound104, !dbg !59
  %cusan_accessOff106 = sub i64 %cusan_rawPtrInt84, %cusan_alignedPtrInt100, !dbg !59
  %cusan_isInvalidLeft107 = icmp slt i64 %cusan_accessOff106, 8, !dbg !59
  %cusan_isInvalid108 = or i1 %cusan_isInvalid105, %cusan_isInvalidLeft107, !dbg !59
  %cusan_isInvalidFinal109 = or i1 %cusan_isInvalid108, %cusan_isInvalidPtr83, !dbg !59
  %cusan_isInvalidOrEpoch110 = or i1 %cusan_isInvalidFinal109, %cusan_isEpochInvalidOrPtr94, !dbg !59
  br i1 %cusan_isInvalidOrEpoch110, label %cusan_warn111, label %mem.cont112, !dbg !59, !prof !18

mem.cont112:                                      ; preds = %cusan_warn111, %mem.cont81
  %32 = load i16, ptr %cusan_rawPtr85, align 2, !dbg !59, !tbaa !41, !cusan_instrumented !13
  %33 = getelementptr inbounds nuw i8, ptr %29, i64 4, !dbg !59
  %cusan_origPtrInt19 = ptrtoint ptr %29 to i64, !dbg !59
  %cusan_gepPtrInt20 = ptrtoint ptr %33 to i64, !dbg !59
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
  %cusan_ptrInt113 = ptrtoint ptr %33 to i64, !dbg !59
  %cusan_isInvalidPtr114 = icmp uge i64 %cusan_ptrInt113, -9223372036854775808, !dbg !59
  %cusan_rawPtrInt115 = and i64 %cusan_ptrInt113, -1152640029630136321, !dbg !59
  %cusan_rawPtr116 = inttoptr i64 %cusan_rawPtrInt115 to ptr, !dbg !59
  %cusan_isLocalShifted117 = lshr i64 %cusan_ptrInt113, 48, !dbg !59
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !59
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !59
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !59
  %cusan_ptrEpoch121 = lshr i64 %cusan_ptrInt113, 54, !dbg !59
  %cusan_ptrEpochCast122 = trunc i64 %cusan_ptrEpoch121 to i8, !dbg !59
  %cusan_isEpochInvalid123 = icmp ugt i8 %cusan_ptrEpochCast122, %cusan_epochRem, !dbg !59
  %cusan_isLocali1124 = trunc i64 %cusan_isLocal118 to i1, !dbg !59
  %cusan_isEpochInvalidOrPtr125 = and i1 %cusan_isEpochInvalid123, %cusan_isLocali1124, !dbg !59
  %cusan_tagPart126 = lshr i64 %cusan_ptrInt113, %cusan_dynOff120, !dbg !59
  %cusan_tag127 = and i64 %cusan_tagPart126, 63, !dbg !59
  %cusan_alignMask128 = shl i64 8, %cusan_tag127, !dbg !59
  %cusan_alignMask129 = sub i64 %cusan_alignMask128, 1, !dbg !59
  %cusan_alignMask130 = xor i64 %cusan_alignMask129, -1, !dbg !59
  %cusan_alignedPtrInt131 = and i64 %cusan_rawPtrInt115, %cusan_alignMask130, !dbg !59
  %cusan_alignedPtr132 = inttoptr i64 %cusan_alignedPtrInt131 to ptr, !dbg !59
  %cusan_exactSize133 = load i64, ptr %cusan_alignedPtr132, align 8, !dbg !59
  %cusan_bound134 = add i64 %cusan_rawPtrInt115, 2, !dbg !59
  %cusan_sizeBound135 = add i64 %cusan_alignedPtrInt131, %cusan_exactSize133, !dbg !59
  %cusan_isInvalid136 = icmp ugt i64 %cusan_bound134, %cusan_sizeBound135, !dbg !59
  %cusan_accessOff137 = sub i64 %cusan_rawPtrInt115, %cusan_alignedPtrInt131, !dbg !59
  %cusan_isInvalidLeft138 = icmp slt i64 %cusan_accessOff137, 8, !dbg !59
  %cusan_isInvalid139 = or i1 %cusan_isInvalid136, %cusan_isInvalidLeft138, !dbg !59
  %cusan_isInvalidFinal140 = or i1 %cusan_isInvalid139, %cusan_isInvalidPtr114, !dbg !59
  %cusan_isInvalidOrEpoch141 = or i1 %cusan_isInvalidFinal140, %cusan_isEpochInvalidOrPtr125, !dbg !59
  br i1 %cusan_isInvalidOrEpoch141, label %cusan_warn142, label %mem.cont143, !dbg !59, !prof !18

mem.cont143:                                      ; preds = %cusan_warn142, %mem.cont112
  %34 = load i16, ptr %cusan_rawPtr116, align 2, !dbg !59, !tbaa !41, !cusan_instrumented !13
  %35 = getelementptr inbounds nuw i8, ptr %29, i64 6, !dbg !59
  %cusan_origPtrInt35 = ptrtoint ptr %29 to i64, !dbg !59
  %cusan_gepPtrInt36 = ptrtoint ptr %35 to i64, !dbg !59
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !59
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !59
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !59
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !59
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !59
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !59
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !59
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !59
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !59
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !59
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !59
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !59
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !59
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !59
  %cusan_ptrInt144 = ptrtoint ptr %35 to i64, !dbg !59
  %cusan_isInvalidPtr145 = icmp uge i64 %cusan_ptrInt144, -9223372036854775808, !dbg !59
  %cusan_rawPtrInt146 = and i64 %cusan_ptrInt144, -1152640029630136321, !dbg !59
  %cusan_rawPtr147 = inttoptr i64 %cusan_rawPtrInt146 to ptr, !dbg !59
  %cusan_isLocalShifted148 = lshr i64 %cusan_ptrInt144, 48, !dbg !59
  %cusan_isLocal149 = and i64 %cusan_isLocalShifted148, 1, !dbg !59
  %cusan_dynOff150 = mul i64 %cusan_isLocal149, 8, !dbg !59
  %cusan_dynOff151 = add i64 %cusan_dynOff150, 41, !dbg !59
  %cusan_ptrEpoch152 = lshr i64 %cusan_ptrInt144, 54, !dbg !59
  %cusan_ptrEpochCast153 = trunc i64 %cusan_ptrEpoch152 to i8, !dbg !59
  %cusan_isEpochInvalid154 = icmp ugt i8 %cusan_ptrEpochCast153, %cusan_epochRem, !dbg !59
  %cusan_isLocali1155 = trunc i64 %cusan_isLocal149 to i1, !dbg !59
  %cusan_isEpochInvalidOrPtr156 = and i1 %cusan_isEpochInvalid154, %cusan_isLocali1155, !dbg !59
  %cusan_tagPart157 = lshr i64 %cusan_ptrInt144, %cusan_dynOff151, !dbg !59
  %cusan_tag158 = and i64 %cusan_tagPart157, 63, !dbg !59
  %cusan_alignMask159 = shl i64 8, %cusan_tag158, !dbg !59
  %cusan_alignMask160 = sub i64 %cusan_alignMask159, 1, !dbg !59
  %cusan_alignMask161 = xor i64 %cusan_alignMask160, -1, !dbg !59
  %cusan_alignedPtrInt162 = and i64 %cusan_rawPtrInt146, %cusan_alignMask161, !dbg !59
  %cusan_alignedPtr163 = inttoptr i64 %cusan_alignedPtrInt162 to ptr, !dbg !59
  %cusan_exactSize164 = load i64, ptr %cusan_alignedPtr163, align 8, !dbg !59
  %cusan_bound165 = add i64 %cusan_rawPtrInt146, 2, !dbg !59
  %cusan_sizeBound166 = add i64 %cusan_alignedPtrInt162, %cusan_exactSize164, !dbg !59
  %cusan_isInvalid167 = icmp ugt i64 %cusan_bound165, %cusan_sizeBound166, !dbg !59
  %cusan_accessOff168 = sub i64 %cusan_rawPtrInt146, %cusan_alignedPtrInt162, !dbg !59
  %cusan_isInvalidLeft169 = icmp slt i64 %cusan_accessOff168, 8, !dbg !59
  %cusan_isInvalid170 = or i1 %cusan_isInvalid167, %cusan_isInvalidLeft169, !dbg !59
  %cusan_isInvalidFinal171 = or i1 %cusan_isInvalid170, %cusan_isInvalidPtr145, !dbg !59
  %cusan_isInvalidOrEpoch172 = or i1 %cusan_isInvalidFinal171, %cusan_isEpochInvalidOrPtr156, !dbg !59
  br i1 %cusan_isInvalidOrEpoch172, label %cusan_warn173, label %mem.cont174, !dbg !59, !prof !18

mem.cont174:                                      ; preds = %cusan_warn173, %mem.cont143
  %36 = load i16, ptr %cusan_rawPtr147, align 2, !dbg !59, !tbaa !41, !cusan_instrumented !13
  %37 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %30) #13, !dbg !60, !srcloc !64
  %38 = fmul contract float %37, %37, !dbg !65
  %39 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %32) #13, !dbg !66, !srcloc !64
  %40 = fmul contract float %39, %39, !dbg !68
  %41 = fadd contract float %38, %40, !dbg !69
  %42 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %34) #13, !dbg !70, !srcloc !64
  %43 = fmul contract float %42, %42, !dbg !72
  %44 = fadd contract float %41, %43, !dbg !73
  %45 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %36) #13, !dbg !74, !srcloc !64
  %46 = fmul contract float %45, %45, !dbg !76
  %47 = fadd contract float %44, %46, !dbg !77
  %48 = zext nneg i32 %21 to i64, !dbg !78
  %49 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %48, !dbg !78
  %cusan_lowerV175 = ptrtoint ptr %49 to i64, !dbg !79
  %50 = add i64 %cusan_lowerV175, 4, !dbg !79
  %cusan_isInvalidRight176 = icmp ugt i64 %50, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !79
  %cusan_accessOff177 = sub i64 %cusan_lowerV175, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !79
  %cusan_isInvalidLeft178 = icmp slt i64 %cusan_accessOff177, 0, !dbg !79
  %cusan_isInvalid179 = or i1 %cusan_isInvalidRight176, %cusan_isInvalidLeft178, !dbg !79
  br i1 %cusan_isInvalid179, label %cusan_warn180, label %mem.cont181, !dbg !79, !prof !18

mem.cont181:                                      ; preds = %cusan_warn180, %mem.cont174
  store float %47, ptr %49, align 4, !dbg !79, !tbaa !80
  tail call void @llvm.nvvm.barrier0(), !dbg !82
  %51 = icmp samesign ult i32 %21, 512, !dbg !83
  br i1 %51, label %52, label %62, !dbg !83

52:                                               ; preds = %mem.cont181
  %53 = or disjoint i32 %21, 512
  %54 = zext nneg i32 %53 to i64
  %55 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %54
  %cusan_lowerV182 = ptrtoint ptr %55 to i64, !dbg !84
  %56 = add i64 %cusan_lowerV182, 4, !dbg !84
  %cusan_isInvalidRight183 = icmp ugt i64 %56, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !84
  %cusan_accessOff184 = sub i64 %cusan_lowerV182, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft185 = icmp slt i64 %cusan_accessOff184, 0, !dbg !84
  %cusan_isInvalid186 = or i1 %cusan_isInvalidRight183, %cusan_isInvalidLeft185, !dbg !84
  br i1 %cusan_isInvalid186, label %cusan_warn187, label %mem.cont188, !dbg !84, !prof !18

mem.cont188:                                      ; preds = %cusan_warn187, %52
  %57 = load float, ptr %55, align 4, !dbg !84, !tbaa !80
  %cusan_lowerV189 = ptrtoint ptr %49 to i64, !dbg !85
  %58 = add i64 %cusan_lowerV189, 4, !dbg !85
  %cusan_isInvalidRight190 = icmp ugt i64 %58, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !85
  %cusan_accessOff191 = sub i64 %cusan_lowerV189, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft192 = icmp slt i64 %cusan_accessOff191, 0, !dbg !85
  %cusan_isInvalid193 = or i1 %cusan_isInvalidRight190, %cusan_isInvalidLeft192, !dbg !85
  br i1 %cusan_isInvalid193, label %cusan_warn194, label %mem.cont195, !dbg !85, !prof !18

mem.cont195:                                      ; preds = %cusan_warn194, %mem.cont188
  %59 = load float, ptr %49, align 4, !dbg !85, !tbaa !80
  %60 = fadd contract float %57, %59, !dbg !85
  %cusan_lowerV196 = ptrtoint ptr %49 to i64, !dbg !85
  %61 = add i64 %cusan_lowerV196, 4, !dbg !85
  %cusan_isInvalidRight197 = icmp ugt i64 %61, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !85
  %cusan_accessOff198 = sub i64 %cusan_lowerV196, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft199 = icmp slt i64 %cusan_accessOff198, 0, !dbg !85
  %cusan_isInvalid200 = or i1 %cusan_isInvalidRight197, %cusan_isInvalidLeft199, !dbg !85
  br i1 %cusan_isInvalid200, label %cusan_warn201, label %mem.cont202, !dbg !85, !prof !18

mem.cont202:                                      ; preds = %cusan_warn201, %mem.cont195
  store float %60, ptr %49, align 4, !dbg !85, !tbaa !80
  br label %62, !dbg !86

62:                                               ; preds = %mem.cont202, %mem.cont181
  tail call void @llvm.nvvm.barrier0(), !dbg !87
  %63 = icmp samesign ult i32 %21, 256, !dbg !83
  br i1 %63, label %64, label %74, !dbg !83

64:                                               ; preds = %62
  %65 = or disjoint i32 %21, 256
  %66 = zext nneg i32 %65 to i64
  %67 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %66
  %cusan_lowerV203 = ptrtoint ptr %67 to i64, !dbg !84
  %68 = add i64 %cusan_lowerV203, 4, !dbg !84
  %cusan_isInvalidRight204 = icmp ugt i64 %68, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !84
  %cusan_accessOff205 = sub i64 %cusan_lowerV203, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft206 = icmp slt i64 %cusan_accessOff205, 0, !dbg !84
  %cusan_isInvalid207 = or i1 %cusan_isInvalidRight204, %cusan_isInvalidLeft206, !dbg !84
  br i1 %cusan_isInvalid207, label %cusan_warn208, label %mem.cont209, !dbg !84, !prof !18

mem.cont209:                                      ; preds = %cusan_warn208, %64
  %69 = load float, ptr %67, align 4, !dbg !84, !tbaa !80
  %cusan_lowerV210 = ptrtoint ptr %49 to i64, !dbg !85
  %70 = add i64 %cusan_lowerV210, 4, !dbg !85
  %cusan_isInvalidRight211 = icmp ugt i64 %70, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !85
  %cusan_accessOff212 = sub i64 %cusan_lowerV210, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft213 = icmp slt i64 %cusan_accessOff212, 0, !dbg !85
  %cusan_isInvalid214 = or i1 %cusan_isInvalidRight211, %cusan_isInvalidLeft213, !dbg !85
  br i1 %cusan_isInvalid214, label %cusan_warn215, label %mem.cont216, !dbg !85, !prof !18

mem.cont216:                                      ; preds = %cusan_warn215, %mem.cont209
  %71 = load float, ptr %49, align 4, !dbg !85, !tbaa !80
  %72 = fadd contract float %69, %71, !dbg !85
  %cusan_lowerV217 = ptrtoint ptr %49 to i64, !dbg !85
  %73 = add i64 %cusan_lowerV217, 4, !dbg !85
  %cusan_isInvalidRight218 = icmp ugt i64 %73, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !85
  %cusan_accessOff219 = sub i64 %cusan_lowerV217, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft220 = icmp slt i64 %cusan_accessOff219, 0, !dbg !85
  %cusan_isInvalid221 = or i1 %cusan_isInvalidRight218, %cusan_isInvalidLeft220, !dbg !85
  br i1 %cusan_isInvalid221, label %cusan_warn222, label %mem.cont223, !dbg !85, !prof !18

mem.cont223:                                      ; preds = %cusan_warn222, %mem.cont216
  store float %72, ptr %49, align 4, !dbg !85, !tbaa !80
  br label %74, !dbg !86

74:                                               ; preds = %mem.cont223, %62
  tail call void @llvm.nvvm.barrier0(), !dbg !87
  %75 = icmp samesign ult i32 %21, 128, !dbg !83
  br i1 %75, label %76, label %86, !dbg !83

76:                                               ; preds = %74
  %77 = or disjoint i32 %21, 128
  %78 = zext nneg i32 %77 to i64
  %79 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %78
  %cusan_lowerV224 = ptrtoint ptr %79 to i64, !dbg !84
  %80 = add i64 %cusan_lowerV224, 4, !dbg !84
  %cusan_isInvalidRight225 = icmp ugt i64 %80, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !84
  %cusan_accessOff226 = sub i64 %cusan_lowerV224, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft227 = icmp slt i64 %cusan_accessOff226, 0, !dbg !84
  %cusan_isInvalid228 = or i1 %cusan_isInvalidRight225, %cusan_isInvalidLeft227, !dbg !84
  br i1 %cusan_isInvalid228, label %cusan_warn229, label %mem.cont230, !dbg !84, !prof !18

mem.cont230:                                      ; preds = %cusan_warn229, %76
  %81 = load float, ptr %79, align 4, !dbg !84, !tbaa !80
  %cusan_lowerV231 = ptrtoint ptr %49 to i64, !dbg !85
  %82 = add i64 %cusan_lowerV231, 4, !dbg !85
  %cusan_isInvalidRight232 = icmp ugt i64 %82, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !85
  %cusan_accessOff233 = sub i64 %cusan_lowerV231, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft234 = icmp slt i64 %cusan_accessOff233, 0, !dbg !85
  %cusan_isInvalid235 = or i1 %cusan_isInvalidRight232, %cusan_isInvalidLeft234, !dbg !85
  br i1 %cusan_isInvalid235, label %cusan_warn236, label %mem.cont237, !dbg !85, !prof !18

mem.cont237:                                      ; preds = %cusan_warn236, %mem.cont230
  %83 = load float, ptr %49, align 4, !dbg !85, !tbaa !80
  %84 = fadd contract float %81, %83, !dbg !85
  %cusan_lowerV238 = ptrtoint ptr %49 to i64, !dbg !85
  %85 = add i64 %cusan_lowerV238, 4, !dbg !85
  %cusan_isInvalidRight239 = icmp ugt i64 %85, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !85
  %cusan_accessOff240 = sub i64 %cusan_lowerV238, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft241 = icmp slt i64 %cusan_accessOff240, 0, !dbg !85
  %cusan_isInvalid242 = or i1 %cusan_isInvalidRight239, %cusan_isInvalidLeft241, !dbg !85
  br i1 %cusan_isInvalid242, label %cusan_warn243, label %mem.cont244, !dbg !85, !prof !18

mem.cont244:                                      ; preds = %cusan_warn243, %mem.cont237
  store float %84, ptr %49, align 4, !dbg !85, !tbaa !80
  br label %86, !dbg !86

86:                                               ; preds = %mem.cont244, %74
  tail call void @llvm.nvvm.barrier0(), !dbg !87
  %87 = icmp samesign ult i32 %21, 64, !dbg !83
  br i1 %87, label %88, label %98, !dbg !83

88:                                               ; preds = %86
  %89 = or disjoint i32 %21, 64
  %90 = zext nneg i32 %89 to i64
  %91 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %90
  %cusan_lowerV245 = ptrtoint ptr %91 to i64, !dbg !84
  %92 = add i64 %cusan_lowerV245, 4, !dbg !84
  %cusan_isInvalidRight246 = icmp ugt i64 %92, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !84
  %cusan_accessOff247 = sub i64 %cusan_lowerV245, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft248 = icmp slt i64 %cusan_accessOff247, 0, !dbg !84
  %cusan_isInvalid249 = or i1 %cusan_isInvalidRight246, %cusan_isInvalidLeft248, !dbg !84
  br i1 %cusan_isInvalid249, label %cusan_warn250, label %mem.cont251, !dbg !84, !prof !18

mem.cont251:                                      ; preds = %cusan_warn250, %88
  %93 = load float, ptr %91, align 4, !dbg !84, !tbaa !80
  %cusan_lowerV252 = ptrtoint ptr %49 to i64, !dbg !85
  %94 = add i64 %cusan_lowerV252, 4, !dbg !85
  %cusan_isInvalidRight253 = icmp ugt i64 %94, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !85
  %cusan_accessOff254 = sub i64 %cusan_lowerV252, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft255 = icmp slt i64 %cusan_accessOff254, 0, !dbg !85
  %cusan_isInvalid256 = or i1 %cusan_isInvalidRight253, %cusan_isInvalidLeft255, !dbg !85
  br i1 %cusan_isInvalid256, label %cusan_warn257, label %mem.cont258, !dbg !85, !prof !18

mem.cont258:                                      ; preds = %cusan_warn257, %mem.cont251
  %95 = load float, ptr %49, align 4, !dbg !85, !tbaa !80
  %96 = fadd contract float %93, %95, !dbg !85
  %cusan_lowerV259 = ptrtoint ptr %49 to i64, !dbg !85
  %97 = add i64 %cusan_lowerV259, 4, !dbg !85
  %cusan_isInvalidRight260 = icmp ugt i64 %97, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !85
  %cusan_accessOff261 = sub i64 %cusan_lowerV259, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft262 = icmp slt i64 %cusan_accessOff261, 0, !dbg !85
  %cusan_isInvalid263 = or i1 %cusan_isInvalidRight260, %cusan_isInvalidLeft262, !dbg !85
  br i1 %cusan_isInvalid263, label %cusan_warn264, label %mem.cont265, !dbg !85, !prof !18

mem.cont265:                                      ; preds = %cusan_warn264, %mem.cont258
  store float %96, ptr %49, align 4, !dbg !85, !tbaa !80
  br label %98, !dbg !86

98:                                               ; preds = %mem.cont265, %86
  tail call void @llvm.nvvm.barrier0(), !dbg !87
  %99 = icmp samesign ult i32 %21, 32, !dbg !83
  br i1 %99, label %100, label %110, !dbg !83

100:                                              ; preds = %98
  %101 = or disjoint i32 %21, 32
  %102 = zext nneg i32 %101 to i64
  %103 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %102
  %cusan_lowerV266 = ptrtoint ptr %103 to i64, !dbg !84
  %104 = add i64 %cusan_lowerV266, 4, !dbg !84
  %cusan_isInvalidRight267 = icmp ugt i64 %104, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !84
  %cusan_accessOff268 = sub i64 %cusan_lowerV266, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !84
  %cusan_isInvalidLeft269 = icmp slt i64 %cusan_accessOff268, 0, !dbg !84
  %cusan_isInvalid270 = or i1 %cusan_isInvalidRight267, %cusan_isInvalidLeft269, !dbg !84
  br i1 %cusan_isInvalid270, label %cusan_warn271, label %mem.cont272, !dbg !84, !prof !18

mem.cont272:                                      ; preds = %cusan_warn271, %100
  %105 = load float, ptr %103, align 4, !dbg !84, !tbaa !80
  %cusan_lowerV273 = ptrtoint ptr %49 to i64, !dbg !85
  %106 = add i64 %cusan_lowerV273, 4, !dbg !85
  %cusan_isInvalidRight274 = icmp ugt i64 %106, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !85
  %cusan_accessOff275 = sub i64 %cusan_lowerV273, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft276 = icmp slt i64 %cusan_accessOff275, 0, !dbg !85
  %cusan_isInvalid277 = or i1 %cusan_isInvalidRight274, %cusan_isInvalidLeft276, !dbg !85
  br i1 %cusan_isInvalid277, label %cusan_warn278, label %mem.cont279, !dbg !85, !prof !18

mem.cont279:                                      ; preds = %cusan_warn278, %mem.cont272
  %107 = load float, ptr %49, align 4, !dbg !85, !tbaa !80
  %108 = fadd contract float %105, %107, !dbg !85
  %cusan_lowerV280 = ptrtoint ptr %49 to i64, !dbg !85
  %109 = add i64 %cusan_lowerV280, 4, !dbg !85
  %cusan_isInvalidRight281 = icmp ugt i64 %109, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !85
  %cusan_accessOff282 = sub i64 %cusan_lowerV280, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !85
  %cusan_isInvalidLeft283 = icmp slt i64 %cusan_accessOff282, 0, !dbg !85
  %cusan_isInvalid284 = or i1 %cusan_isInvalidRight281, %cusan_isInvalidLeft283, !dbg !85
  br i1 %cusan_isInvalid284, label %cusan_warn285, label %mem.cont286, !dbg !85, !prof !18

mem.cont286:                                      ; preds = %cusan_warn285, %mem.cont279
  store float %108, ptr %49, align 4, !dbg !85, !tbaa !80
  br label %110, !dbg !86

110:                                              ; preds = %mem.cont286, %98
  tail call void @llvm.nvvm.barrier0(), !dbg !87
  br i1 %99, label %111, label %126, !dbg !88

111:                                              ; preds = %110
  %cusan_lowerV287 = ptrtoint ptr %49 to i64, !dbg !89
  %112 = add i64 %cusan_lowerV287, 4, !dbg !89
  %cusan_isInvalidRight288 = icmp ugt i64 %112, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !89
  %cusan_accessOff289 = sub i64 %cusan_lowerV287, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), !dbg !89
  %cusan_isInvalidLeft290 = icmp slt i64 %cusan_accessOff289, 0, !dbg !89
  %cusan_isInvalid291 = or i1 %cusan_isInvalidRight288, %cusan_isInvalidLeft290, !dbg !89
  br i1 %cusan_isInvalid291, label %cusan_warn292, label %mem.cont293, !dbg !89, !prof !18

mem.cont293:                                      ; preds = %cusan_warn292, %111
  %113 = load float, ptr %49, align 4, !dbg !89, !tbaa !80
  %114 = tail call contract noundef float @llvm.nvvm.shfl.sync.down.f32(i32 -1, float %113, i32 16, i32 31), !dbg !90
  %115 = fadd contract float %113, %114, !dbg !94
  %116 = tail call contract noundef float @llvm.nvvm.shfl.sync.down.f32(i32 -1, float %115, i32 8, i32 31), !dbg !90
  %117 = fadd contract float %115, %116, !dbg !94
  %118 = tail call contract noundef float @llvm.nvvm.shfl.sync.down.f32(i32 -1, float %117, i32 4, i32 31), !dbg !90
  %119 = fadd contract float %117, %118, !dbg !94
  %120 = tail call contract noundef float @llvm.nvvm.shfl.sync.down.f32(i32 -1, float %119, i32 2, i32 31), !dbg !90
  %121 = fadd contract float %119, %120, !dbg !94
  %122 = tail call contract noundef float @llvm.nvvm.shfl.sync.down.f32(i32 -1, float %121, i32 1, i32 31), !dbg !90
  %123 = icmp eq i32 %21, 0, !dbg !95
  br i1 %123, label %124, label %126, !dbg !95

124:                                              ; preds = %mem.cont293
  %125 = fadd contract float %121, %122, !dbg !94
  %cusan_isInvalidRight294 = icmp ugt i64 add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !96
  %cusan_isInvalidLeft295 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64)), 0, !dbg !96
  %cusan_isInvalid296 = or i1 %cusan_isInvalidRight294, %cusan_isInvalidLeft295, !dbg !96
  br i1 %cusan_isInvalid296, label %cusan_warn297, label %mem.cont298, !dbg !96, !prof !18

mem.cont298:                                      ; preds = %cusan_warn297, %124
  store float %125, ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), align 4, !dbg !96, !tbaa !80
  br label %126, !dbg !97

126:                                              ; preds = %mem.cont298, %mem.cont293, %110
  tail call void @llvm.nvvm.barrier0(), !dbg !98
  %cusan_isInvalidRight299 = icmp ugt i64 add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 4096), !dbg !99
  %cusan_isInvalidLeft300 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr) to i64)), 0, !dbg !99
  %cusan_isInvalid301 = or i1 %cusan_isInvalidRight299, %cusan_isInvalidLeft300, !dbg !99
  br i1 %cusan_isInvalid301, label %cusan_warn302, label %mem.cont303, !dbg !99, !prof !18

mem.cont303:                                      ; preds = %cusan_warn302, %126
  %127 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), align 4, !dbg !99, !tbaa !80
  %128 = fmul contract float %127, 0x3F30000000000000, !dbg !100
  %129 = fpext contract float %128 to double, !dbg !101
  %130 = fadd contract double %129, 1.000000e-05, !dbg !102
  %131 = fptrunc contract double %130 to float, !dbg !103
  %132 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %131) #14, !dbg !104
  %133 = getelementptr inbounds nuw %struct.c_half4, ptr %1, i64 %48, !dbg !108
  %cusan_origPtrInt51 = ptrtoint ptr %1 to i64, !dbg !108
  %cusan_gepPtrInt52 = ptrtoint ptr %133 to i64, !dbg !108
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !108
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !108
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !108
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !108
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !108
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !108
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !108
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !108
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !108
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !108
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !108
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !108
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !108
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !108
  %cusan_ptrInt304 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !108
  %cusan_isInvalidPtr305 = icmp uge i64 %cusan_ptrInt304, -9223372036854775808, !dbg !108
  %cusan_rawPtrInt306 = and i64 %cusan_ptrInt304, -1152640029630136321, !dbg !108
  %cusan_rawPtr307 = inttoptr i64 %cusan_rawPtrInt306 to ptr, !dbg !108
  %cusan_isLocalShifted308 = lshr i64 %cusan_ptrInt304, 48, !dbg !108
  %cusan_isLocal309 = and i64 %cusan_isLocalShifted308, 1, !dbg !108
  %cusan_dynOff310 = mul i64 %cusan_isLocal309, 8, !dbg !108
  %cusan_dynOff311 = add i64 %cusan_dynOff310, 41, !dbg !108
  %cusan_ptrEpoch312 = lshr i64 %cusan_ptrInt304, 54, !dbg !108
  %cusan_ptrEpochCast313 = trunc i64 %cusan_ptrEpoch312 to i8, !dbg !108
  %cusan_isEpochInvalid314 = icmp ugt i8 %cusan_ptrEpochCast313, %cusan_epochRem, !dbg !108
  %cusan_isLocali1315 = trunc i64 %cusan_isLocal309 to i1, !dbg !108
  %cusan_isEpochInvalidOrPtr316 = and i1 %cusan_isEpochInvalid314, %cusan_isLocali1315, !dbg !108
  %cusan_tagPart317 = lshr i64 %cusan_ptrInt304, %cusan_dynOff311, !dbg !108
  %cusan_tag318 = and i64 %cusan_tagPart317, 63, !dbg !108
  %cusan_alignMask319 = shl i64 8, %cusan_tag318, !dbg !108
  %cusan_alignMask320 = sub i64 %cusan_alignMask319, 1, !dbg !108
  %cusan_alignMask321 = xor i64 %cusan_alignMask320, -1, !dbg !108
  %cusan_alignedPtrInt322 = and i64 %cusan_rawPtrInt306, %cusan_alignMask321, !dbg !108
  %cusan_alignedPtr323 = inttoptr i64 %cusan_alignedPtrInt322 to ptr, !dbg !108
  %cusan_exactSize324 = load i64, ptr %cusan_alignedPtr323, align 8, !dbg !108
  %cusan_bound325 = add i64 %cusan_rawPtrInt306, 8, !dbg !108
  %cusan_sizeBound326 = add i64 %cusan_alignedPtrInt322, %cusan_exactSize324, !dbg !108
  %cusan_isInvalid327 = icmp ugt i64 %cusan_bound325, %cusan_sizeBound326, !dbg !108
  %cusan_accessOff328 = sub i64 %cusan_rawPtrInt306, %cusan_alignedPtrInt322, !dbg !108
  %cusan_isInvalidLeft329 = icmp slt i64 %cusan_accessOff328, 8, !dbg !108
  %cusan_isInvalid330 = or i1 %cusan_isInvalid327, %cusan_isInvalidLeft329, !dbg !108
  %cusan_isInvalidFinal331 = or i1 %cusan_isInvalid330, %cusan_isInvalidPtr305, !dbg !108
  %cusan_isInvalidOrEpoch332 = or i1 %cusan_isInvalidFinal331, %cusan_isEpochInvalidOrPtr316, !dbg !108
  br i1 %cusan_isInvalidOrEpoch332, label %cusan_warn333, label %mem.cont334, !dbg !108, !prof !18

mem.cont334:                                      ; preds = %cusan_warn333, %mem.cont303
  %134 = load i64, ptr %cusan_rawPtr307, align 2, !dbg !108, !cusan_instrumented !13
  %135 = trunc i64 %134 to i16, !dbg !108
  %136 = lshr i64 %134, 16, !dbg !108
  %137 = trunc i64 %136 to i16, !dbg !108
  %138 = lshr i64 %134, 32, !dbg !108
  %139 = trunc i64 %138 to i16, !dbg !108
  %140 = lshr i64 %134, 48, !dbg !108
  %141 = trunc nuw i64 %140 to i16, !dbg !108
  %142 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %30) #13, !dbg !109, !srcloc !64
  %143 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %135) #13, !dbg !111, !srcloc !64
  %144 = fmul contract float %142, %143, !dbg !113
  %145 = fdiv contract float %144, %132, !dbg !114
  %146 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %145) #13, !dbg !115, !srcloc !118
  %147 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %32) #13, !dbg !119, !srcloc !64
  %148 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %137) #13, !dbg !121, !srcloc !64
  %149 = fmul contract float %147, %148, !dbg !123
  %150 = fdiv contract float %149, %132, !dbg !124
  %151 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %150) #13, !dbg !125, !srcloc !118
  %152 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %34) #13, !dbg !127, !srcloc !64
  %153 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %139) #13, !dbg !129, !srcloc !64
  %154 = fmul contract float %152, %153, !dbg !131
  %155 = fdiv contract float %154, %132, !dbg !132
  %156 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %155) #13, !dbg !133, !srcloc !118
  %157 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %36) #13, !dbg !135, !srcloc !64
  %158 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %141) #13, !dbg !137, !srcloc !64
  %159 = fmul contract float %157, %158, !dbg !139
  %160 = fdiv contract float %159, %132, !dbg !140
  %161 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %160) #13, !dbg !141, !srcloc !118
  %cusan_ptrInt335 = ptrtoint ptr %cusan_newGEP to i64, !dbg !143
  %cusan_isInvalidPtr336 = icmp uge i64 %cusan_ptrInt335, -9223372036854775808, !dbg !143
  %cusan_rawPtrInt337 = and i64 %cusan_ptrInt335, -1152640029630136321, !dbg !143
  %cusan_rawPtr338 = inttoptr i64 %cusan_rawPtrInt337 to ptr, !dbg !143
  %cusan_isLocalShifted339 = lshr i64 %cusan_ptrInt335, 48, !dbg !143
  %cusan_isLocal340 = and i64 %cusan_isLocalShifted339, 1, !dbg !143
  %cusan_dynOff341 = mul i64 %cusan_isLocal340, 8, !dbg !143
  %cusan_dynOff342 = add i64 %cusan_dynOff341, 41, !dbg !143
  %cusan_ptrEpoch343 = lshr i64 %cusan_ptrInt335, 54, !dbg !143
  %cusan_ptrEpochCast344 = trunc i64 %cusan_ptrEpoch343 to i8, !dbg !143
  %cusan_isEpochInvalid345 = icmp ugt i8 %cusan_ptrEpochCast344, %cusan_epochRem, !dbg !143
  %cusan_isLocali1346 = trunc i64 %cusan_isLocal340 to i1, !dbg !143
  %cusan_isEpochInvalidOrPtr347 = and i1 %cusan_isEpochInvalid345, %cusan_isLocali1346, !dbg !143
  %cusan_tagPart348 = lshr i64 %cusan_ptrInt335, %cusan_dynOff342, !dbg !143
  %cusan_tag349 = and i64 %cusan_tagPart348, 63, !dbg !143
  %cusan_alignMask350 = shl i64 8, %cusan_tag349, !dbg !143
  %cusan_alignMask351 = sub i64 %cusan_alignMask350, 1, !dbg !143
  %cusan_alignMask352 = xor i64 %cusan_alignMask351, -1, !dbg !143
  %cusan_alignedPtrInt353 = and i64 %cusan_rawPtrInt337, %cusan_alignMask352, !dbg !143
  %cusan_alignedPtr354 = inttoptr i64 %cusan_alignedPtrInt353 to ptr, !dbg !143
  %cusan_exactSize355 = load i64, ptr %cusan_alignedPtr354, align 8, !dbg !143
  %cusan_bound356 = add i64 %cusan_rawPtrInt337, 2, !dbg !143
  %cusan_sizeBound357 = add i64 %cusan_alignedPtrInt353, %cusan_exactSize355, !dbg !143
  %cusan_isInvalid358 = icmp ugt i64 %cusan_bound356, %cusan_sizeBound357, !dbg !143
  %cusan_accessOff359 = sub i64 %cusan_rawPtrInt337, %cusan_alignedPtrInt353, !dbg !143
  %cusan_isInvalidLeft360 = icmp slt i64 %cusan_accessOff359, 8, !dbg !143
  %cusan_isInvalid361 = or i1 %cusan_isInvalid358, %cusan_isInvalidLeft360, !dbg !143
  %cusan_isInvalidFinal362 = or i1 %cusan_isInvalid361, %cusan_isInvalidPtr336, !dbg !143
  %cusan_isInvalidOrEpoch363 = or i1 %cusan_isInvalidFinal362, %cusan_isEpochInvalidOrPtr347, !dbg !143
  br i1 %cusan_isInvalidOrEpoch363, label %cusan_warn364, label %mem.cont365, !dbg !143, !prof !18

mem.cont365:                                      ; preds = %cusan_warn364, %mem.cont334
  store i16 %146, ptr %cusan_rawPtr338, align 2, !dbg !143, !tbaa !41, !cusan_instrumented !13
  %cusan_ptrInt366 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !143
  %cusan_isInvalidPtr367 = icmp uge i64 %cusan_ptrInt366, -9223372036854775808, !dbg !143
  %cusan_rawPtrInt368 = and i64 %cusan_ptrInt366, -1152640029630136321, !dbg !143
  %cusan_rawPtr369 = inttoptr i64 %cusan_rawPtrInt368 to ptr, !dbg !143
  %cusan_isLocalShifted370 = lshr i64 %cusan_ptrInt366, 48, !dbg !143
  %cusan_isLocal371 = and i64 %cusan_isLocalShifted370, 1, !dbg !143
  %cusan_dynOff372 = mul i64 %cusan_isLocal371, 8, !dbg !143
  %cusan_dynOff373 = add i64 %cusan_dynOff372, 41, !dbg !143
  %cusan_ptrEpoch374 = lshr i64 %cusan_ptrInt366, 54, !dbg !143
  %cusan_ptrEpochCast375 = trunc i64 %cusan_ptrEpoch374 to i8, !dbg !143
  %cusan_isEpochInvalid376 = icmp ugt i8 %cusan_ptrEpochCast375, %cusan_epochRem, !dbg !143
  %cusan_isLocali1377 = trunc i64 %cusan_isLocal371 to i1, !dbg !143
  %cusan_isEpochInvalidOrPtr378 = and i1 %cusan_isEpochInvalid376, %cusan_isLocali1377, !dbg !143
  %cusan_tagPart379 = lshr i64 %cusan_ptrInt366, %cusan_dynOff373, !dbg !143
  %cusan_tag380 = and i64 %cusan_tagPart379, 63, !dbg !143
  %cusan_alignMask381 = shl i64 8, %cusan_tag380, !dbg !143
  %cusan_alignMask382 = sub i64 %cusan_alignMask381, 1, !dbg !143
  %cusan_alignMask383 = xor i64 %cusan_alignMask382, -1, !dbg !143
  %cusan_alignedPtrInt384 = and i64 %cusan_rawPtrInt368, %cusan_alignMask383, !dbg !143
  %cusan_alignedPtr385 = inttoptr i64 %cusan_alignedPtrInt384 to ptr, !dbg !143
  %cusan_exactSize386 = load i64, ptr %cusan_alignedPtr385, align 8, !dbg !143
  %cusan_bound387 = add i64 %cusan_rawPtrInt368, 2, !dbg !143
  %cusan_sizeBound388 = add i64 %cusan_alignedPtrInt384, %cusan_exactSize386, !dbg !143
  %cusan_isInvalid389 = icmp ugt i64 %cusan_bound387, %cusan_sizeBound388, !dbg !143
  %cusan_accessOff390 = sub i64 %cusan_rawPtrInt368, %cusan_alignedPtrInt384, !dbg !143
  %cusan_isInvalidLeft391 = icmp slt i64 %cusan_accessOff390, 8, !dbg !143
  %cusan_isInvalid392 = or i1 %cusan_isInvalid389, %cusan_isInvalidLeft391, !dbg !143
  %cusan_isInvalidFinal393 = or i1 %cusan_isInvalid392, %cusan_isInvalidPtr367, !dbg !143
  %cusan_isInvalidOrEpoch394 = or i1 %cusan_isInvalidFinal393, %cusan_isEpochInvalidOrPtr378, !dbg !143
  br i1 %cusan_isInvalidOrEpoch394, label %cusan_warn395, label %mem.cont396, !dbg !143, !prof !18

mem.cont396:                                      ; preds = %cusan_warn395, %mem.cont365
  store i16 %151, ptr %cusan_rawPtr369, align 2, !dbg !143, !tbaa !41, !cusan_instrumented !13
  %cusan_ptrInt397 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !143
  %cusan_isInvalidPtr398 = icmp uge i64 %cusan_ptrInt397, -9223372036854775808, !dbg !143
  %cusan_rawPtrInt399 = and i64 %cusan_ptrInt397, -1152640029630136321, !dbg !143
  %cusan_rawPtr400 = inttoptr i64 %cusan_rawPtrInt399 to ptr, !dbg !143
  %cusan_isLocalShifted401 = lshr i64 %cusan_ptrInt397, 48, !dbg !143
  %cusan_isLocal402 = and i64 %cusan_isLocalShifted401, 1, !dbg !143
  %cusan_dynOff403 = mul i64 %cusan_isLocal402, 8, !dbg !143
  %cusan_dynOff404 = add i64 %cusan_dynOff403, 41, !dbg !143
  %cusan_ptrEpoch405 = lshr i64 %cusan_ptrInt397, 54, !dbg !143
  %cusan_ptrEpochCast406 = trunc i64 %cusan_ptrEpoch405 to i8, !dbg !143
  %cusan_isEpochInvalid407 = icmp ugt i8 %cusan_ptrEpochCast406, %cusan_epochRem, !dbg !143
  %cusan_isLocali1408 = trunc i64 %cusan_isLocal402 to i1, !dbg !143
  %cusan_isEpochInvalidOrPtr409 = and i1 %cusan_isEpochInvalid407, %cusan_isLocali1408, !dbg !143
  %cusan_tagPart410 = lshr i64 %cusan_ptrInt397, %cusan_dynOff404, !dbg !143
  %cusan_tag411 = and i64 %cusan_tagPart410, 63, !dbg !143
  %cusan_alignMask412 = shl i64 8, %cusan_tag411, !dbg !143
  %cusan_alignMask413 = sub i64 %cusan_alignMask412, 1, !dbg !143
  %cusan_alignMask414 = xor i64 %cusan_alignMask413, -1, !dbg !143
  %cusan_alignedPtrInt415 = and i64 %cusan_rawPtrInt399, %cusan_alignMask414, !dbg !143
  %cusan_alignedPtr416 = inttoptr i64 %cusan_alignedPtrInt415 to ptr, !dbg !143
  %cusan_exactSize417 = load i64, ptr %cusan_alignedPtr416, align 8, !dbg !143
  %cusan_bound418 = add i64 %cusan_rawPtrInt399, 2, !dbg !143
  %cusan_sizeBound419 = add i64 %cusan_alignedPtrInt415, %cusan_exactSize417, !dbg !143
  %cusan_isInvalid420 = icmp ugt i64 %cusan_bound418, %cusan_sizeBound419, !dbg !143
  %cusan_accessOff421 = sub i64 %cusan_rawPtrInt399, %cusan_alignedPtrInt415, !dbg !143
  %cusan_isInvalidLeft422 = icmp slt i64 %cusan_accessOff421, 8, !dbg !143
  %cusan_isInvalid423 = or i1 %cusan_isInvalid420, %cusan_isInvalidLeft422, !dbg !143
  %cusan_isInvalidFinal424 = or i1 %cusan_isInvalid423, %cusan_isInvalidPtr398, !dbg !143
  %cusan_isInvalidOrEpoch425 = or i1 %cusan_isInvalidFinal424, %cusan_isEpochInvalidOrPtr409, !dbg !143
  br i1 %cusan_isInvalidOrEpoch425, label %cusan_warn426, label %mem.cont427, !dbg !143, !prof !18

mem.cont427:                                      ; preds = %cusan_warn426, %mem.cont396
  store i16 %156, ptr %cusan_rawPtr400, align 2, !dbg !143, !tbaa !41, !cusan_instrumented !13
  %cusan_ptrInt428 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !143
  %cusan_isInvalidPtr429 = icmp uge i64 %cusan_ptrInt428, -9223372036854775808, !dbg !143
  %cusan_rawPtrInt430 = and i64 %cusan_ptrInt428, -1152640029630136321, !dbg !143
  %cusan_rawPtr431 = inttoptr i64 %cusan_rawPtrInt430 to ptr, !dbg !143
  %cusan_isLocalShifted432 = lshr i64 %cusan_ptrInt428, 48, !dbg !143
  %cusan_isLocal433 = and i64 %cusan_isLocalShifted432, 1, !dbg !143
  %cusan_dynOff434 = mul i64 %cusan_isLocal433, 8, !dbg !143
  %cusan_dynOff435 = add i64 %cusan_dynOff434, 41, !dbg !143
  %cusan_ptrEpoch436 = lshr i64 %cusan_ptrInt428, 54, !dbg !143
  %cusan_ptrEpochCast437 = trunc i64 %cusan_ptrEpoch436 to i8, !dbg !143
  %cusan_isEpochInvalid438 = icmp ugt i8 %cusan_ptrEpochCast437, %cusan_epochRem, !dbg !143
  %cusan_isLocali1439 = trunc i64 %cusan_isLocal433 to i1, !dbg !143
  %cusan_isEpochInvalidOrPtr440 = and i1 %cusan_isEpochInvalid438, %cusan_isLocali1439, !dbg !143
  %cusan_tagPart441 = lshr i64 %cusan_ptrInt428, %cusan_dynOff435, !dbg !143
  %cusan_tag442 = and i64 %cusan_tagPart441, 63, !dbg !143
  %cusan_alignMask443 = shl i64 8, %cusan_tag442, !dbg !143
  %cusan_alignMask444 = sub i64 %cusan_alignMask443, 1, !dbg !143
  %cusan_alignMask445 = xor i64 %cusan_alignMask444, -1, !dbg !143
  %cusan_alignedPtrInt446 = and i64 %cusan_rawPtrInt430, %cusan_alignMask445, !dbg !143
  %cusan_alignedPtr447 = inttoptr i64 %cusan_alignedPtrInt446 to ptr, !dbg !143
  %cusan_exactSize448 = load i64, ptr %cusan_alignedPtr447, align 8, !dbg !143
  %cusan_bound449 = add i64 %cusan_rawPtrInt430, 2, !dbg !143
  %cusan_sizeBound450 = add i64 %cusan_alignedPtrInt446, %cusan_exactSize448, !dbg !143
  %cusan_isInvalid451 = icmp ugt i64 %cusan_bound449, %cusan_sizeBound450, !dbg !143
  %cusan_accessOff452 = sub i64 %cusan_rawPtrInt430, %cusan_alignedPtrInt446, !dbg !143
  %cusan_isInvalidLeft453 = icmp slt i64 %cusan_accessOff452, 8, !dbg !143
  %cusan_isInvalid454 = or i1 %cusan_isInvalid451, %cusan_isInvalidLeft453, !dbg !143
  %cusan_isInvalidFinal455 = or i1 %cusan_isInvalid454, %cusan_isInvalidPtr429, !dbg !143
  %cusan_isInvalidOrEpoch456 = or i1 %cusan_isInvalidFinal455, %cusan_isEpochInvalidOrPtr440, !dbg !143
  br i1 %cusan_isInvalidOrEpoch456, label %cusan_warn457, label %mem.cont458, !dbg !143, !prof !18

mem.cont458:                                      ; preds = %cusan_warn457, %mem.cont427
  store i16 %161, ptr %cusan_rawPtr431, align 2, !dbg !143, !tbaa !41, !cusan_instrumented !13
  br label %162

162:                                              ; preds = %mem.cont458, %mem.cont
  ret void, !dbg !144

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !13
  br label %mem.cont, !dbg !45

cusan_warn80:                                     ; preds = %25
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !13
  br label %mem.cont81, !dbg !59

cusan_warn111:                                    ; preds = %mem.cont81
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !13
  br label %mem.cont112, !dbg !59

cusan_warn142:                                    ; preds = %mem.cont112
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !13
  br label %mem.cont143, !dbg !59

cusan_warn173:                                    ; preds = %mem.cont143
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !13
  br label %mem.cont174, !dbg !59

cusan_warn180:                                    ; preds = %mem.cont174
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !79, !cusan_instrumented !13
  br label %mem.cont181, !dbg !79

cusan_warn187:                                    ; preds = %52
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont188, !dbg !84

cusan_warn194:                                    ; preds = %mem.cont188
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont195, !dbg !85

cusan_warn201:                                    ; preds = %mem.cont195
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont202, !dbg !85

cusan_warn208:                                    ; preds = %64
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont209, !dbg !84

cusan_warn215:                                    ; preds = %mem.cont209
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont216, !dbg !85

cusan_warn222:                                    ; preds = %mem.cont216
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont223, !dbg !85

cusan_warn229:                                    ; preds = %76
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont230, !dbg !84

cusan_warn236:                                    ; preds = %mem.cont230
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont237, !dbg !85

cusan_warn243:                                    ; preds = %mem.cont237
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont244, !dbg !85

cusan_warn250:                                    ; preds = %88
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont251, !dbg !84

cusan_warn257:                                    ; preds = %mem.cont251
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont258, !dbg !85

cusan_warn264:                                    ; preds = %mem.cont258
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont265, !dbg !85

cusan_warn271:                                    ; preds = %100
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont272, !dbg !84

cusan_warn278:                                    ; preds = %mem.cont272
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont279, !dbg !85

cusan_warn285:                                    ; preds = %mem.cont279
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont286, !dbg !85

cusan_warn292:                                    ; preds = %111
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !13
  br label %mem.cont293, !dbg !89

cusan_warn297:                                    ; preds = %124
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !96, !cusan_instrumented !13
  br label %mem.cont298, !dbg !96

cusan_warn302:                                    ; preds = %126
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !99, !cusan_instrumented !13
  br label %mem.cont303, !dbg !99

cusan_warn333:                                    ; preds = %mem.cont303
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !108, !cusan_instrumented !13
  br label %mem.cont334, !dbg !108

cusan_warn364:                                    ; preds = %mem.cont334
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !143, !cusan_instrumented !13
  br label %mem.cont365, !dbg !143

cusan_warn395:                                    ; preds = %mem.cont365
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !143, !cusan_instrumented !13
  br label %mem.cont396, !dbg !143

cusan_warn426:                                    ; preds = %mem.cont396
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !143, !cusan_instrumented !13
  br label %mem.cont427, !dbg !143

cusan_warn457:                                    ; preds = %mem.cont427
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !143, !cusan_instrumented !13
  br label %mem.cont458, !dbg !143
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #3

; Function Attrs: convergent mustprogress norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z15kernel_add_normP6__halfS0_i(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #4 !dbg !145 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !146
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !146
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !146
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !146
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !146
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !146
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !146
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !146
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !146
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !146
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !146
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !146
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !146
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !146
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !146
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !146
  %6 = add i32 %5, %4, !dbg !146
  %7 = add i32 %cusan_tid_x, %6, !dbg !146
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !146
  %9 = mul i32 %cusan_blk_z, %8, !dbg !146
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !146
  %11 = add i32 %10, %9, !dbg !146
  %12 = add i32 %cusan_blk_x, %11, !dbg !146
  %13 = mul i32 %12, %blockSize, !dbg !146
  %14 = add i32 %7, %13, !dbg !146
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !146
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !146
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !146
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !146
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !146
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !146
  %15 = add i64 %cusan_lowerV, 1, !dbg !146
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !146
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !146
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !146
  %cusan_isInvalid19 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !146
  br i1 %cusan_isInvalid19, label %cusan_warn, label %mem.cont, !dbg !146, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !146
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !146
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !146
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !146
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !149
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !151
  %19 = mul i32 %17, %18, !dbg !153
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !154
  %21 = add i32 %19, %20, !dbg !156
  %22 = icmp sge i32 %16, %2, !dbg !157
  %23 = icmp sgt i32 %21, 4095
  %24 = or i1 %23, %22, !dbg !157
  br i1 %24, label %37, label %25, !dbg !157

25:                                               ; preds = %mem.cont
  %26 = shl nuw nsw i32 %16, 12, !dbg !158
  %27 = add nsw i32 %21, %26, !dbg !159
  %28 = sext i32 %27 to i64, !dbg !160
  %29 = getelementptr inbounds %struct.__half, ptr %0, i64 %28, !dbg !160
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !160
  %cusan_gepPtrInt = ptrtoint ptr %29 to i64, !dbg !160
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !160
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !160
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !160
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !160
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !160
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !160
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !160
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !160
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !160
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !160
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !160
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !160
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !160
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !160
  %cusan_ptrInt = ptrtoint ptr %29 to i64, !dbg !160
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !160
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !160
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !160
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt, 48, !dbg !160
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !160
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !160
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !160
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !160
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !160
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !160
  %cusan_isLocali1 = trunc i64 %cusan_isLocal21 to i1, !dbg !160
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !160
  %cusan_tagPart24 = lshr i64 %cusan_ptrInt, %cusan_dynOff23, !dbg !160
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !160
  %cusan_alignMask = shl i64 8, %cusan_tag25, !dbg !160
  %cusan_alignMask26 = sub i64 %cusan_alignMask, 1, !dbg !160
  %cusan_alignMask27 = xor i64 %cusan_alignMask26, -1, !dbg !160
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask27, !dbg !160
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !160
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !160
  %cusan_bound = add i64 %cusan_rawPtrInt, 2, !dbg !160
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !160
  %cusan_isInvalid28 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !160
  %cusan_accessOff29 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !160
  %cusan_isInvalidLeft30 = icmp slt i64 %cusan_accessOff29, 8, !dbg !160
  %cusan_isInvalid31 = or i1 %cusan_isInvalid28, %cusan_isInvalidLeft30, !dbg !160
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid31, %cusan_isInvalidPtr, !dbg !160
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !160
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn32, label %mem.cont33, !dbg !160, !prof !18

mem.cont33:                                       ; preds = %cusan_warn32, %25
  %30 = load i16, ptr %cusan_rawPtr, align 2, !dbg !160, !tbaa !41, !cusan_instrumented !13
  %31 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %30) #13, !dbg !161, !srcloc !64
  %32 = getelementptr inbounds %struct.__half, ptr %1, i64 %28, !dbg !163
  %cusan_origPtrInt3 = ptrtoint ptr %1 to i64, !dbg !163
  %cusan_gepPtrInt4 = ptrtoint ptr %32 to i64, !dbg !163
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !163
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !163
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !163
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !163
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !163
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !163
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !163
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !163
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !163
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !163
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !163
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !163
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !163
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !163
  %cusan_ptrInt34 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !163
  %cusan_isInvalidPtr35 = icmp uge i64 %cusan_ptrInt34, -9223372036854775808, !dbg !163
  %cusan_rawPtrInt36 = and i64 %cusan_ptrInt34, -1152640029630136321, !dbg !163
  %cusan_rawPtr37 = inttoptr i64 %cusan_rawPtrInt36 to ptr, !dbg !163
  %cusan_isLocalShifted38 = lshr i64 %cusan_ptrInt34, 48, !dbg !163
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !163
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !163
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !163
  %cusan_ptrEpoch42 = lshr i64 %cusan_ptrInt34, 54, !dbg !163
  %cusan_ptrEpochCast43 = trunc i64 %cusan_ptrEpoch42 to i8, !dbg !163
  %cusan_isEpochInvalid44 = icmp ugt i8 %cusan_ptrEpochCast43, %cusan_epochRem, !dbg !163
  %cusan_isLocali145 = trunc i64 %cusan_isLocal39 to i1, !dbg !163
  %cusan_isEpochInvalidOrPtr46 = and i1 %cusan_isEpochInvalid44, %cusan_isLocali145, !dbg !163
  %cusan_tagPart47 = lshr i64 %cusan_ptrInt34, %cusan_dynOff41, !dbg !163
  %cusan_tag48 = and i64 %cusan_tagPart47, 63, !dbg !163
  %cusan_alignMask49 = shl i64 8, %cusan_tag48, !dbg !163
  %cusan_alignMask50 = sub i64 %cusan_alignMask49, 1, !dbg !163
  %cusan_alignMask51 = xor i64 %cusan_alignMask50, -1, !dbg !163
  %cusan_alignedPtrInt52 = and i64 %cusan_rawPtrInt36, %cusan_alignMask51, !dbg !163
  %cusan_alignedPtr53 = inttoptr i64 %cusan_alignedPtrInt52 to ptr, !dbg !163
  %cusan_exactSize54 = load i64, ptr %cusan_alignedPtr53, align 8, !dbg !163
  %cusan_bound55 = add i64 %cusan_rawPtrInt36, 2, !dbg !163
  %cusan_sizeBound56 = add i64 %cusan_alignedPtrInt52, %cusan_exactSize54, !dbg !163
  %cusan_isInvalid57 = icmp ugt i64 %cusan_bound55, %cusan_sizeBound56, !dbg !163
  %cusan_accessOff58 = sub i64 %cusan_rawPtrInt36, %cusan_alignedPtrInt52, !dbg !163
  %cusan_isInvalidLeft59 = icmp slt i64 %cusan_accessOff58, 8, !dbg !163
  %cusan_isInvalid60 = or i1 %cusan_isInvalid57, %cusan_isInvalidLeft59, !dbg !163
  %cusan_isInvalidFinal61 = or i1 %cusan_isInvalid60, %cusan_isInvalidPtr35, !dbg !163
  %cusan_isInvalidOrEpoch62 = or i1 %cusan_isInvalidFinal61, %cusan_isEpochInvalidOrPtr46, !dbg !163
  br i1 %cusan_isInvalidOrEpoch62, label %cusan_warn63, label %mem.cont64, !dbg !163, !prof !18

mem.cont64:                                       ; preds = %cusan_warn63, %mem.cont33
  %33 = load i16, ptr %cusan_rawPtr37, align 2, !dbg !163, !tbaa !41, !cusan_instrumented !13
  %34 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %33) #13, !dbg !164, !srcloc !64
  %35 = fadd contract float %31, %34, !dbg !166
  %36 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %35) #13, !dbg !167, !srcloc !118
  %cusan_ptrInt65 = ptrtoint ptr %cusan_newGEP to i64, !dbg !169
  %cusan_isInvalidPtr66 = icmp uge i64 %cusan_ptrInt65, -9223372036854775808, !dbg !169
  %cusan_rawPtrInt67 = and i64 %cusan_ptrInt65, -1152640029630136321, !dbg !169
  %cusan_rawPtr68 = inttoptr i64 %cusan_rawPtrInt67 to ptr, !dbg !169
  %cusan_isLocalShifted69 = lshr i64 %cusan_ptrInt65, 48, !dbg !169
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !169
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !169
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !169
  %cusan_ptrEpoch73 = lshr i64 %cusan_ptrInt65, 54, !dbg !169
  %cusan_ptrEpochCast74 = trunc i64 %cusan_ptrEpoch73 to i8, !dbg !169
  %cusan_isEpochInvalid75 = icmp ugt i8 %cusan_ptrEpochCast74, %cusan_epochRem, !dbg !169
  %cusan_isLocali176 = trunc i64 %cusan_isLocal70 to i1, !dbg !169
  %cusan_isEpochInvalidOrPtr77 = and i1 %cusan_isEpochInvalid75, %cusan_isLocali176, !dbg !169
  %cusan_tagPart78 = lshr i64 %cusan_ptrInt65, %cusan_dynOff72, !dbg !169
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !169
  %cusan_alignMask80 = shl i64 8, %cusan_tag79, !dbg !169
  %cusan_alignMask81 = sub i64 %cusan_alignMask80, 1, !dbg !169
  %cusan_alignMask82 = xor i64 %cusan_alignMask81, -1, !dbg !169
  %cusan_alignedPtrInt83 = and i64 %cusan_rawPtrInt67, %cusan_alignMask82, !dbg !169
  %cusan_alignedPtr84 = inttoptr i64 %cusan_alignedPtrInt83 to ptr, !dbg !169
  %cusan_exactSize85 = load i64, ptr %cusan_alignedPtr84, align 8, !dbg !169
  %cusan_bound86 = add i64 %cusan_rawPtrInt67, 2, !dbg !169
  %cusan_sizeBound87 = add i64 %cusan_alignedPtrInt83, %cusan_exactSize85, !dbg !169
  %cusan_isInvalid88 = icmp ugt i64 %cusan_bound86, %cusan_sizeBound87, !dbg !169
  %cusan_accessOff89 = sub i64 %cusan_rawPtrInt67, %cusan_alignedPtrInt83, !dbg !169
  %cusan_isInvalidLeft90 = icmp slt i64 %cusan_accessOff89, 8, !dbg !169
  %cusan_isInvalid91 = or i1 %cusan_isInvalid88, %cusan_isInvalidLeft90, !dbg !169
  %cusan_isInvalidFinal92 = or i1 %cusan_isInvalid91, %cusan_isInvalidPtr66, !dbg !169
  %cusan_isInvalidOrEpoch93 = or i1 %cusan_isInvalidFinal92, %cusan_isEpochInvalidOrPtr77, !dbg !169
  br i1 %cusan_isInvalidOrEpoch93, label %cusan_warn94, label %mem.cont95, !dbg !169, !prof !18

mem.cont95:                                       ; preds = %cusan_warn94, %mem.cont64
  store i16 %36, ptr %cusan_rawPtr68, align 2, !dbg !169, !tbaa !41, !cusan_instrumented !13
  br label %37

37:                                               ; preds = %mem.cont95, %mem.cont
  ret void, !dbg !170

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont, !dbg !146

cusan_warn32:                                     ; preds = %25
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !160, !cusan_instrumented !13
  br label %mem.cont33, !dbg !160

cusan_warn63:                                     ; preds = %mem.cont33
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !163, !cusan_instrumented !13
  br label %mem.cont64, !dbg !163

cusan_warn94:                                     ; preds = %mem.cont64
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !169, !cusan_instrumented !13
  br label %mem.cont95, !dbg !169
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z26kernel_standard_tiled_gemmP6__halfS0_S0_iiii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #5 !dbg !171 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !172
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !172
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !172
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !172
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !172
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !172
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !172
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !172
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !172
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !172
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !172
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !172
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !172
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !172
  %8 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !172
  %9 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !172
  %10 = add i32 %9, %8, !dbg !172
  %11 = add i32 %cusan_tid_x, %10, !dbg !172
  %12 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !172
  %13 = mul i32 %cusan_blk_z, %12, !dbg !172
  %14 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !172
  %15 = add i32 %14, %13, !dbg !172
  %16 = add i32 %cusan_blk_x, %15, !dbg !172
  %17 = mul i32 %16, %blockSize, !dbg !172
  %18 = add i32 %11, %17, !dbg !172
  %cusan_epochIdx = urem i32 %18, 524288, !dbg !172
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !172
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !172
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !172
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !172
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !172
  %19 = add i64 %cusan_lowerV, 1, !dbg !172
  %cusan_isInvalidRight = icmp ugt i64 %19, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !172
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !172
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !172
  %cusan_isInvalid44 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !172
  br i1 %cusan_isInvalid44, label %cusan_warn, label %mem.cont, !dbg !172, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %7
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !172
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !172
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !172
  %20 = mul nsw i32 %6, %6, !dbg !172
  %21 = zext nneg i32 %20 to i64, !dbg !173
  %22 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %21, !dbg !173
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !174
  %24 = mul i32 %6, %23, !dbg !176
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !177
  %26 = add i32 %24, %25, !dbg !179
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !180
  %28 = mul i32 %6, %27, !dbg !182
  %29 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !183
  %30 = add i32 %28, %29, !dbg !185
  %31 = add nsw i32 %5, 1, !dbg !186
  %32 = sdiv i32 %31, 2, !dbg !187
  %33 = add i32 %6, -1
  %34 = add i32 %33, %32
  %35 = sdiv i32 %34, %6
  %36 = icmp sgt i32 %35, 0, !dbg !188
  br i1 %36, label %37, label %.loopexit5, !dbg !189

37:                                               ; preds = %mem.cont
  %38 = add i32 %28, %25, !dbg !190
  %39 = icmp slt i32 %26, %3
  %40 = mul i32 %6, %25
  %41 = add i32 %40, %29
  %42 = zext i32 %41 to i64
  %43 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %42
  %44 = mul nsw i32 %26, %32
  %45 = add i32 %44, %29
  %46 = icmp slt i32 %30, %4
  %47 = mul i32 %6, %29
  %48 = add i32 %47, %25
  %49 = zext i32 %48 to i64
  %50 = getelementptr inbounds nuw %struct.__half2, ptr %22, i64 %49
  %51 = mul nsw i32 %38, %32
  %52 = add i32 %51, %29
  %53 = icmp sgt i32 %6, 0
  br label %58, !dbg !189

.loopexit5.loopexit:                              ; preds = %.loopexit
  br label %.loopexit5, !dbg !191

.loopexit5:                                       ; preds = %.loopexit5.loopexit, %mem.cont
  %54 = phi float [ 0.000000e+00, %mem.cont ], [ %83, %.loopexit5.loopexit ], !dbg !192
  %55 = icmp slt i32 %26, %3, !dbg !191
  %56 = icmp slt i32 %30, %4
  %57 = and i1 %55, %56, !dbg !193
  br i1 %57, label %113, label %119, !dbg !193

58:                                               ; preds = %.loopexit, %37
  %59 = phi float [ 0.000000e+00, %37 ], [ %83, %.loopexit ]
  %60 = phi i32 [ 0, %37 ], [ %84, %.loopexit ]
  br i1 %39, label %61, label %67, !dbg !194

61:                                               ; preds = %58
  %62 = mul nsw i32 %60, %6, !dbg !195
  %63 = add i32 %45, %62, !dbg !196
  %64 = sext i32 %63 to i64, !dbg !197
  %65 = getelementptr inbounds %struct.__half2, ptr %1, i64 %64, !dbg !197
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !198
  %cusan_gepPtrInt = ptrtoint ptr %65 to i64, !dbg !198
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !198
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !198
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !198
  %cusan_dynOff11 = add i64 %cusan_dynOff, 41, !dbg !198
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff11, !dbg !198
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !198
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !198
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !198
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !198
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !198
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !198
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !198
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !198
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !198
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !198
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !198
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !198
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !198
  %cusan_isLocalShifted45 = lshr i64 %cusan_ptrInt, 48, !dbg !198
  %cusan_isLocal46 = and i64 %cusan_isLocalShifted45, 1, !dbg !198
  %cusan_dynOff47 = mul i64 %cusan_isLocal46, 8, !dbg !198
  %cusan_dynOff48 = add i64 %cusan_dynOff47, 41, !dbg !198
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !198
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !198
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !198
  %cusan_isLocali1 = trunc i64 %cusan_isLocal46 to i1, !dbg !198
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !198
  %cusan_tagPart49 = lshr i64 %cusan_ptrInt, %cusan_dynOff48, !dbg !198
  %cusan_tag50 = and i64 %cusan_tagPart49, 63, !dbg !198
  %cusan_alignMask = shl i64 8, %cusan_tag50, !dbg !198
  %cusan_alignMask51 = sub i64 %cusan_alignMask, 1, !dbg !198
  %cusan_alignMask52 = xor i64 %cusan_alignMask51, -1, !dbg !198
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask52, !dbg !198
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !198
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !198
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !198
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !198
  %cusan_isInvalid53 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !198
  %cusan_accessOff54 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !198
  %cusan_isInvalidLeft55 = icmp slt i64 %cusan_accessOff54, 8, !dbg !198
  %cusan_isInvalid56 = or i1 %cusan_isInvalid53, %cusan_isInvalidLeft55, !dbg !198
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid56, %cusan_isInvalidPtr, !dbg !198
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !198
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn57, label %mem.cont58, !dbg !198, !prof !18

mem.cont58:                                       ; preds = %cusan_warn57, %61
  %66 = load i32, ptr %cusan_rawPtr, align 4, !dbg !198, !tbaa !32, !cusan_instrumented !13
  br label %69, !dbg !201

67:                                               ; preds = %58
  %68 = tail call i32 asm "{.reg .f16 low;\0A  cvt.rn.f16.f32 low, $1;\0A  mov.b32 $0, {low,low};}\0A", "=r,f"(float 0.000000e+00) #13, !dbg !202, !srcloc !205
  br label %69

69:                                               ; preds = %67, %mem.cont58
  %70 = phi i32 [ %68, %67 ], [ %66, %mem.cont58 ], !dbg !206
  %cusan_lowerV59 = ptrtoint ptr %43 to i64, !dbg !206
  %71 = add i64 %cusan_lowerV59, 4, !dbg !206
  store i32 %70, ptr %43, align 4, !dbg !206, !tbaa !32
  br i1 %46, label %72, label %78, !dbg !207

72:                                               ; preds = %69
  %73 = mul nsw i32 %60, %6, !dbg !208
  %74 = add i32 %52, %73, !dbg !209
  %75 = sext i32 %74 to i64, !dbg !210
  %76 = getelementptr inbounds %struct.__half2, ptr %2, i64 %75, !dbg !210
  %cusan_origPtrInt12 = ptrtoint ptr %2 to i64, !dbg !211
  %cusan_gepPtrInt13 = ptrtoint ptr %76 to i64, !dbg !211
  %cusan_isLocalShifted14 = lshr i64 %cusan_origPtrInt12, 48, !dbg !211
  %cusan_isLocal15 = and i64 %cusan_isLocalShifted14, 1, !dbg !211
  %cusan_dynOff16 = mul i64 %cusan_isLocal15, 8, !dbg !211
  %cusan_dynOff17 = add i64 %cusan_dynOff16, 41, !dbg !211
  %cusan_tagPart18 = lshr i64 %cusan_origPtrInt12, %cusan_dynOff17, !dbg !211
  %cusan_tag19 = and i64 %cusan_tagPart18, 63, !dbg !211
  %cusan_shiftBaseSize20 = add i64 %cusan_tag19, 3, !dbg !211
  %cusan_leastBits21 = xor i64 %cusan_origPtrInt12, %cusan_gepPtrInt13, !dbg !211
  %cusan_isInvalid22 = lshr i64 %cusan_leastBits21, %cusan_shiftBaseSize20, !dbg !211
  %cusan_isInvalidCmp23 = icmp ugt i64 %cusan_isInvalid22, 0, !dbg !211
  %cusan_isInvalidZExt24 = zext i1 %cusan_isInvalidCmp23 to i64, !dbg !211
  %cusan_isInvalidShifted25 = shl i64 %cusan_isInvalidZExt24, 63, !dbg !211
  %cusan_newGEPInt26 = or i64 %cusan_gepPtrInt13, %cusan_isInvalidShifted25, !dbg !211
  %cusan_newGEP27 = inttoptr i64 %cusan_newGEPInt26 to ptr, !dbg !211
  %cusan_ptrInt60 = ptrtoint ptr %cusan_newGEP27 to i64, !dbg !211
  %cusan_isInvalidPtr61 = icmp uge i64 %cusan_ptrInt60, -9223372036854775808, !dbg !211
  %cusan_rawPtrInt62 = and i64 %cusan_ptrInt60, -1152640029630136321, !dbg !211
  %cusan_rawPtr63 = inttoptr i64 %cusan_rawPtrInt62 to ptr, !dbg !211
  %cusan_isLocalShifted64 = lshr i64 %cusan_ptrInt60, 48, !dbg !211
  %cusan_isLocal65 = and i64 %cusan_isLocalShifted64, 1, !dbg !211
  %cusan_dynOff66 = mul i64 %cusan_isLocal65, 8, !dbg !211
  %cusan_dynOff67 = add i64 %cusan_dynOff66, 41, !dbg !211
  %cusan_ptrEpoch68 = lshr i64 %cusan_ptrInt60, 54, !dbg !211
  %cusan_ptrEpochCast69 = trunc i64 %cusan_ptrEpoch68 to i8, !dbg !211
  %cusan_isEpochInvalid70 = icmp ugt i8 %cusan_ptrEpochCast69, %cusan_epochRem, !dbg !211
  %cusan_isLocali171 = trunc i64 %cusan_isLocal65 to i1, !dbg !211
  %cusan_isEpochInvalidOrPtr72 = and i1 %cusan_isEpochInvalid70, %cusan_isLocali171, !dbg !211
  %cusan_tagPart73 = lshr i64 %cusan_ptrInt60, %cusan_dynOff67, !dbg !211
  %cusan_tag74 = and i64 %cusan_tagPart73, 63, !dbg !211
  %cusan_alignMask75 = shl i64 8, %cusan_tag74, !dbg !211
  %cusan_alignMask76 = sub i64 %cusan_alignMask75, 1, !dbg !211
  %cusan_alignMask77 = xor i64 %cusan_alignMask76, -1, !dbg !211
  %cusan_alignedPtrInt78 = and i64 %cusan_rawPtrInt62, %cusan_alignMask77, !dbg !211
  %cusan_alignedPtr79 = inttoptr i64 %cusan_alignedPtrInt78 to ptr, !dbg !211
  %cusan_exactSize80 = load i64, ptr %cusan_alignedPtr79, align 8, !dbg !211
  %cusan_bound81 = add i64 %cusan_rawPtrInt62, 4, !dbg !211
  %cusan_sizeBound82 = add i64 %cusan_alignedPtrInt78, %cusan_exactSize80, !dbg !211
  %cusan_isInvalid83 = icmp ugt i64 %cusan_bound81, %cusan_sizeBound82, !dbg !211
  %cusan_accessOff84 = sub i64 %cusan_rawPtrInt62, %cusan_alignedPtrInt78, !dbg !211
  %cusan_isInvalidLeft85 = icmp slt i64 %cusan_accessOff84, 8, !dbg !211
  %cusan_isInvalid86 = or i1 %cusan_isInvalid83, %cusan_isInvalidLeft85, !dbg !211
  %cusan_isInvalidFinal87 = or i1 %cusan_isInvalid86, %cusan_isInvalidPtr61, !dbg !211
  %cusan_isInvalidOrEpoch88 = or i1 %cusan_isInvalidFinal87, %cusan_isEpochInvalidOrPtr72, !dbg !211
  br i1 %cusan_isInvalidOrEpoch88, label %cusan_warn89, label %mem.cont90, !dbg !211, !prof !18

mem.cont90:                                       ; preds = %cusan_warn89, %72
  %77 = load i32, ptr %cusan_rawPtr63, align 4, !dbg !211, !tbaa !32, !cusan_instrumented !13
  br label %80, !dbg !213

78:                                               ; preds = %69
  %79 = tail call i32 asm "{.reg .f16 low;\0A  cvt.rn.f16.f32 low, $1;\0A  mov.b32 $0, {low,low};}\0A", "=r,f"(float 0.000000e+00) #13, !dbg !214, !srcloc !205
  br label %80

80:                                               ; preds = %78, %mem.cont90
  %81 = phi i32 [ %79, %78 ], [ %77, %mem.cont90 ], !dbg !206
  %cusan_lowerV91 = ptrtoint ptr %50 to i64, !dbg !206
  %82 = add i64 %cusan_lowerV91, 4, !dbg !206
  store i32 %81, ptr %50, align 4, !dbg !206, !tbaa !32
  tail call void @llvm.nvvm.barrier0(), !dbg !216
  br i1 %53, label %.preheader.preheader, label %.loopexit, !dbg !217

.preheader.preheader:                             ; preds = %80
  br label %.preheader, !dbg !217

.loopexit.loopexit:                               ; preds = %.preheader
  br label %.loopexit, !dbg !218

.loopexit:                                        ; preds = %.loopexit.loopexit, %80
  %83 = phi float [ %59, %80 ], [ %110, %.loopexit.loopexit ], !dbg !206
  tail call void @llvm.nvvm.barrier0(), !dbg !218
  %84 = add nuw nsw i32 %60, 1, !dbg !219
  %85 = icmp eq i32 %84, %35, !dbg !188
  br i1 %85, label %.loopexit5.loopexit, label %58, !dbg !189, !llvm.loop !220

.preheader:                                       ; preds = %.preheader.preheader, %.preheader
  %86 = phi float [ %110, %.preheader ], [ %59, %.preheader.preheader ]
  %87 = phi i32 [ %111, %.preheader ], [ 0, %.preheader.preheader ]
  %88 = add i32 %87, %40, !dbg !223
  %89 = zext i32 %88 to i64, !dbg !224
  %90 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %89, !dbg !224
  %cusan_lowerV92 = ptrtoint ptr %90 to i64, !dbg !225
  %91 = add i64 %cusan_lowerV92, 4, !dbg !225
  %92 = load i32, ptr %90, align 4, !dbg !225, !tbaa !32
  %93 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %92) #13, !dbg !231, !srcloc !234
  %94 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %93) #13, !dbg !235, !srcloc !64
  %95 = mul nuw nsw i32 %87, %6, !dbg !237
  %96 = add nuw i32 %95, %29, !dbg !238
  %97 = zext i32 %96 to i64, !dbg !239
  %98 = getelementptr inbounds nuw %struct.__half2, ptr %22, i64 %97, !dbg !239
  %cusan_lowerV93 = ptrtoint ptr %98 to i64, !dbg !240
  %99 = add i64 %cusan_lowerV93, 4, !dbg !240
  %100 = load i32, ptr %98, align 4, !dbg !240, !tbaa !32
  %101 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %100) #13, !dbg !243, !srcloc !234
  %102 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %101) #13, !dbg !245, !srcloc !64
  %103 = fmul contract float %94, %102, !dbg !247
  %104 = fadd contract float %86, %103, !dbg !248
  %105 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %92) #13, !dbg !249, !srcloc !252
  %106 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %105) #13, !dbg !253, !srcloc !64
  %107 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %100) #13, !dbg !255, !srcloc !252
  %108 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %107) #13, !dbg !257, !srcloc !64
  %109 = fmul contract float %106, %108, !dbg !259
  %110 = fadd contract float %104, %109, !dbg !260
  %111 = add nuw nsw i32 %87, 1, !dbg !261
  %112 = icmp eq i32 %111, %6, !dbg !262
  br i1 %112, label %.loopexit.loopexit, label %.preheader, !dbg !217, !llvm.loop !263

113:                                              ; preds = %.loopexit5
  %114 = mul nsw i32 %26, %4
  %115 = add nsw i32 %114, %30
  %116 = sext i32 %115 to i64
  %117 = getelementptr inbounds %struct.__half, ptr %0, i64 %116
  %cusan_origPtrInt28 = ptrtoint ptr %0 to i64, !dbg !265
  %cusan_gepPtrInt29 = ptrtoint ptr %117 to i64, !dbg !265
  %cusan_isLocalShifted30 = lshr i64 %cusan_origPtrInt28, 48, !dbg !265
  %cusan_isLocal31 = and i64 %cusan_isLocalShifted30, 1, !dbg !265
  %cusan_dynOff32 = mul i64 %cusan_isLocal31, 8, !dbg !265
  %cusan_dynOff33 = add i64 %cusan_dynOff32, 41, !dbg !265
  %cusan_tagPart34 = lshr i64 %cusan_origPtrInt28, %cusan_dynOff33, !dbg !265
  %cusan_tag35 = and i64 %cusan_tagPart34, 63, !dbg !265
  %cusan_shiftBaseSize36 = add i64 %cusan_tag35, 3, !dbg !265
  %cusan_leastBits37 = xor i64 %cusan_origPtrInt28, %cusan_gepPtrInt29, !dbg !265
  %cusan_isInvalid38 = lshr i64 %cusan_leastBits37, %cusan_shiftBaseSize36, !dbg !265
  %cusan_isInvalidCmp39 = icmp ugt i64 %cusan_isInvalid38, 0, !dbg !265
  %cusan_isInvalidZExt40 = zext i1 %cusan_isInvalidCmp39 to i64, !dbg !265
  %cusan_isInvalidShifted41 = shl i64 %cusan_isInvalidZExt40, 63, !dbg !265
  %cusan_newGEPInt42 = or i64 %cusan_gepPtrInt29, %cusan_isInvalidShifted41, !dbg !265
  %cusan_newGEP43 = inttoptr i64 %cusan_newGEPInt42 to ptr, !dbg !265
  %118 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %54) #13, !dbg !265, !srcloc !118
  %cusan_ptrInt94 = ptrtoint ptr %cusan_newGEP43 to i64, !dbg !267
  %cusan_isInvalidPtr95 = icmp uge i64 %cusan_ptrInt94, -9223372036854775808, !dbg !267
  %cusan_rawPtrInt96 = and i64 %cusan_ptrInt94, -1152640029630136321, !dbg !267
  %cusan_rawPtr97 = inttoptr i64 %cusan_rawPtrInt96 to ptr, !dbg !267
  %cusan_isLocalShifted98 = lshr i64 %cusan_ptrInt94, 48, !dbg !267
  %cusan_isLocal99 = and i64 %cusan_isLocalShifted98, 1, !dbg !267
  %cusan_dynOff100 = mul i64 %cusan_isLocal99, 8, !dbg !267
  %cusan_dynOff101 = add i64 %cusan_dynOff100, 41, !dbg !267
  %cusan_ptrEpoch102 = lshr i64 %cusan_ptrInt94, 54, !dbg !267
  %cusan_ptrEpochCast103 = trunc i64 %cusan_ptrEpoch102 to i8, !dbg !267
  %cusan_isEpochInvalid104 = icmp ugt i8 %cusan_ptrEpochCast103, %cusan_epochRem, !dbg !267
  %cusan_isLocali1105 = trunc i64 %cusan_isLocal99 to i1, !dbg !267
  %cusan_isEpochInvalidOrPtr106 = and i1 %cusan_isEpochInvalid104, %cusan_isLocali1105, !dbg !267
  %cusan_tagPart107 = lshr i64 %cusan_ptrInt94, %cusan_dynOff101, !dbg !267
  %cusan_tag108 = and i64 %cusan_tagPart107, 63, !dbg !267
  %cusan_alignMask109 = shl i64 8, %cusan_tag108, !dbg !267
  %cusan_alignMask110 = sub i64 %cusan_alignMask109, 1, !dbg !267
  %cusan_alignMask111 = xor i64 %cusan_alignMask110, -1, !dbg !267
  %cusan_alignedPtrInt112 = and i64 %cusan_rawPtrInt96, %cusan_alignMask111, !dbg !267
  %cusan_alignedPtr113 = inttoptr i64 %cusan_alignedPtrInt112 to ptr, !dbg !267
  %cusan_exactSize114 = load i64, ptr %cusan_alignedPtr113, align 8, !dbg !267
  %cusan_bound115 = add i64 %cusan_rawPtrInt96, 2, !dbg !267
  %cusan_sizeBound116 = add i64 %cusan_alignedPtrInt112, %cusan_exactSize114, !dbg !267
  %cusan_isInvalid117 = icmp ugt i64 %cusan_bound115, %cusan_sizeBound116, !dbg !267
  %cusan_accessOff118 = sub i64 %cusan_rawPtrInt96, %cusan_alignedPtrInt112, !dbg !267
  %cusan_isInvalidLeft119 = icmp slt i64 %cusan_accessOff118, 8, !dbg !267
  %cusan_isInvalid120 = or i1 %cusan_isInvalid117, %cusan_isInvalidLeft119, !dbg !267
  %cusan_isInvalidFinal121 = or i1 %cusan_isInvalid120, %cusan_isInvalidPtr95, !dbg !267
  %cusan_isInvalidOrEpoch122 = or i1 %cusan_isInvalidFinal121, %cusan_isEpochInvalidOrPtr106, !dbg !267
  br i1 %cusan_isInvalidOrEpoch122, label %cusan_warn123, label %mem.cont124, !dbg !267, !prof !18

mem.cont124:                                      ; preds = %cusan_warn123, %113
  store i16 %118, ptr %cusan_rawPtr97, align 2, !dbg !267, !tbaa !41, !cusan_instrumented !13
  br label %119, !dbg !268

119:                                              ; preds = %mem.cont124, %.loopexit5
  ret void, !dbg !269

cusan_warn:                                       ; preds = %7
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !172, !cusan_instrumented !13
  br label %mem.cont, !dbg !172

cusan_warn57:                                     ; preds = %61
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !198, !cusan_instrumented !13
  br label %mem.cont58, !dbg !198

cusan_warn89:                                     ; preds = %72
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !211, !cusan_instrumented !13
  br label %mem.cont90, !dbg !211

cusan_warn123:                                    ; preds = %113
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !267, !cusan_instrumented !13
  br label %mem.cont124, !dbg !267
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local noundef float @_Z4SiLUf(float noundef %0) local_unnamed_addr #6 !dbg !270 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !271
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !271
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !271
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !271
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !271
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !271
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !271
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !271
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !271
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !271
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !271
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !271
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !271
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !271
  %2 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !271
  %3 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !271
  %4 = add i32 %3, %2, !dbg !271
  %5 = add i32 %cusan_tid_x, %4, !dbg !271
  %6 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !271
  %7 = mul i32 %cusan_blk_z, %6, !dbg !271
  %8 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !271
  %9 = add i32 %8, %7, !dbg !271
  %10 = add i32 %cusan_blk_x, %9, !dbg !271
  %11 = mul i32 %10, %blockSize, !dbg !271
  %12 = add i32 %5, %11, !dbg !271
  %cusan_epochIdx = urem i32 %12, 524288, !dbg !271
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !271
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !271
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !271
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !271
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !271
  %13 = add i64 %cusan_lowerV, 1, !dbg !271
  %cusan_isInvalidRight = icmp ugt i64 %13, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !271
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !271
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !271
  %cusan_isInvalid = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !271
  br i1 %cusan_isInvalid, label %cusan_warn, label %mem.cont, !dbg !271, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %1
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !271
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !271
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !271
  %14 = fneg contract float %0, !dbg !271
  %15 = tail call float @llvm.fma.f32(float %14, float 0x3F777313A0000000, float 5.000000e-01), !dbg !272
  %16 = tail call float @llvm.nvvm.saturate.f(float %15) #14, !dbg !272
  %17 = tail call float @llvm.nvvm.fma.rm.f(float %16, float 2.520000e+02, float 0x4168000020000000) #14, !dbg !272
  %18 = fadd float %17, 0xC168000FE0000000, !dbg !272
  %19 = fneg float %18, !dbg !272
  %20 = tail call float @llvm.fma.f32(float %14, float 0x3FF7154760000000, float %19), !dbg !272
  %21 = tail call float @llvm.fma.f32(float %14, float 0x3E54AE0C00000000, float %20), !dbg !272
  %22 = bitcast float %17 to i32, !dbg !272
  %23 = shl i32 %22, 23, !dbg !272
  %24 = bitcast i32 %23 to float, !dbg !272
  %25 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %21) #14, !dbg !272
  %26 = fmul float %25, %24, !dbg !272
  %27 = fadd contract float %26, 1.000000e+00, !dbg !275
  %28 = fdiv contract float %0, %27, !dbg !276
  ret float %28, !dbg !277

cusan_warn:                                       ; preds = %1
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !271, !cusan_instrumented !13
  br label %mem.cont, !dbg !271
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z37kernel_standard_tiled_gemm_ffn_swigluP6__halfS0_S0_S0_iiii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #5 !dbg !278 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !279
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !279
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !279
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !279
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !279
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !279
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !279
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !279
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !279
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !279
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !279
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !279
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !279
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !279
  %9 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !279
  %10 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !279
  %11 = add i32 %10, %9, !dbg !279
  %12 = add i32 %cusan_tid_x, %11, !dbg !279
  %13 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !279
  %14 = mul i32 %cusan_blk_z, %13, !dbg !279
  %15 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !279
  %16 = add i32 %15, %14, !dbg !279
  %17 = add i32 %cusan_blk_x, %16, !dbg !279
  %18 = mul i32 %17, %blockSize, !dbg !279
  %19 = add i32 %12, %18, !dbg !279
  %cusan_epochIdx = urem i32 %19, 524288, !dbg !279
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !279
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !279
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !279
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !279
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !279
  %20 = add i64 %cusan_lowerV, 1, !dbg !279
  %cusan_isInvalidRight = icmp ugt i64 %20, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !279
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !279
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !279
  %cusan_isInvalid70 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !279
  br i1 %cusan_isInvalid70, label %cusan_warn, label %mem.cont, !dbg !279, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %8
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !279
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !279
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !279
  %21 = mul nsw i32 %7, %7, !dbg !279
  %22 = zext nneg i32 %21 to i64, !dbg !280
  %23 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %22, !dbg !280
  %24 = shl nsw i32 %7, 1, !dbg !281
  %25 = mul nsw i32 %24, %7, !dbg !282
  %26 = sext i32 %25 to i64, !dbg !283
  %27 = getelementptr inbounds %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %26, !dbg !283
  %28 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !284
  %29 = mul i32 %7, %28, !dbg !286
  %30 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !287
  %31 = add i32 %29, %30, !dbg !289
  %32 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !290
  %33 = mul i32 %7, %32, !dbg !292
  %34 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !293
  %35 = add i32 %33, %34, !dbg !295
  %36 = add nsw i32 %6, 1, !dbg !296
  %37 = sdiv i32 %36, 2, !dbg !297
  %38 = add i32 %7, -1
  %39 = add i32 %38, %37
  %40 = sdiv i32 %39, %7
  %41 = icmp sgt i32 %40, 0, !dbg !298
  br i1 %41, label %42, label %.loopexit5, !dbg !299

42:                                               ; preds = %mem.cont
  %43 = add i32 %33, %30, !dbg !300
  %44 = icmp slt i32 %31, %4
  %45 = mul i32 %7, %30
  %46 = add i32 %45, %34
  %47 = zext i32 %46 to i64
  %48 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %47
  %49 = mul nsw i32 %31, %37
  %50 = add i32 %49, %34
  %51 = icmp slt i32 %35, %5
  %52 = mul i32 %7, %34
  %53 = add i32 %52, %30
  %54 = zext i32 %53 to i64
  %55 = getelementptr inbounds nuw %struct.__half2, ptr %23, i64 %54
  %56 = getelementptr inbounds nuw %struct.__half2, ptr %27, i64 %54
  %57 = mul nsw i32 %43, %37
  %58 = add i32 %57, %34
  %59 = icmp sgt i32 %7, 0
  br label %65, !dbg !299

.loopexit5.loopexit:                              ; preds = %.loopexit
  br label %.loopexit5, !dbg !301

.loopexit5:                                       ; preds = %.loopexit5.loopexit, %mem.cont
  %60 = phi float [ 0.000000e+00, %mem.cont ], [ %95, %.loopexit5.loopexit ], !dbg !302
  %61 = phi float [ 0.000000e+00, %mem.cont ], [ %96, %.loopexit5.loopexit ], !dbg !303
  %62 = icmp slt i32 %31, %4, !dbg !301
  %63 = icmp slt i32 %35, %5
  %64 = and i1 %62, %63, !dbg !304
  br i1 %64, label %138, label %160, !dbg !304

65:                                               ; preds = %.loopexit, %42
  %66 = phi float [ 0.000000e+00, %42 ], [ %96, %.loopexit ]
  %67 = phi float [ 0.000000e+00, %42 ], [ %95, %.loopexit ]
  %68 = phi i32 [ 0, %42 ], [ %97, %.loopexit ]
  br i1 %44, label %69, label %75, !dbg !305

69:                                               ; preds = %65
  %70 = mul nsw i32 %68, %7, !dbg !306
  %71 = add i32 %50, %70, !dbg !307
  %72 = sext i32 %71 to i64, !dbg !308
  %73 = getelementptr inbounds %struct.__half2, ptr %1, i64 %72, !dbg !308
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !309
  %cusan_gepPtrInt = ptrtoint ptr %73 to i64, !dbg !309
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !309
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !309
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !309
  %cusan_dynOff21 = add i64 %cusan_dynOff, 41, !dbg !309
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff21, !dbg !309
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !309
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !309
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !309
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !309
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !309
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !309
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !309
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !309
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !309
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !309
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !309
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !309
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !309
  %cusan_isLocalShifted71 = lshr i64 %cusan_ptrInt, 48, !dbg !309
  %cusan_isLocal72 = and i64 %cusan_isLocalShifted71, 1, !dbg !309
  %cusan_dynOff73 = mul i64 %cusan_isLocal72, 8, !dbg !309
  %cusan_dynOff74 = add i64 %cusan_dynOff73, 41, !dbg !309
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !309
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !309
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !309
  %cusan_isLocali1 = trunc i64 %cusan_isLocal72 to i1, !dbg !309
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !309
  %cusan_tagPart75 = lshr i64 %cusan_ptrInt, %cusan_dynOff74, !dbg !309
  %cusan_tag76 = and i64 %cusan_tagPart75, 63, !dbg !309
  %cusan_alignMask = shl i64 8, %cusan_tag76, !dbg !309
  %cusan_alignMask77 = sub i64 %cusan_alignMask, 1, !dbg !309
  %cusan_alignMask78 = xor i64 %cusan_alignMask77, -1, !dbg !309
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask78, !dbg !309
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !309
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !309
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !309
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !309
  %cusan_isInvalid79 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !309
  %cusan_accessOff80 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !309
  %cusan_isInvalidLeft81 = icmp slt i64 %cusan_accessOff80, 8, !dbg !309
  %cusan_isInvalid82 = or i1 %cusan_isInvalid79, %cusan_isInvalidLeft81, !dbg !309
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid82, %cusan_isInvalidPtr, !dbg !309
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !309
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn83, label %mem.cont84, !dbg !309, !prof !18

mem.cont84:                                       ; preds = %cusan_warn83, %69
  %74 = load i32, ptr %cusan_rawPtr, align 4, !dbg !309, !tbaa !32, !cusan_instrumented !13
  br label %77, !dbg !311

75:                                               ; preds = %65
  %76 = tail call i32 asm "{.reg .f16 low;\0A  cvt.rn.f16.f32 low, $1;\0A  mov.b32 $0, {low,low};}\0A", "=r,f"(float 0.000000e+00) #13, !dbg !312, !srcloc !205
  br label %77

77:                                               ; preds = %75, %mem.cont84
  %78 = phi i32 [ %76, %75 ], [ %74, %mem.cont84 ], !dbg !314
  %cusan_lowerV85 = ptrtoint ptr %48 to i64, !dbg !314
  %79 = add i64 %cusan_lowerV85, 4, !dbg !314
  store i32 %78, ptr %48, align 4, !dbg !314, !tbaa !32
  br i1 %51, label %80, label %89, !dbg !315

80:                                               ; preds = %77
  %81 = mul nsw i32 %68, %7, !dbg !316
  %82 = add i32 %58, %81, !dbg !317
  %83 = sext i32 %82 to i64, !dbg !318
  %84 = getelementptr inbounds %struct.__half2, ptr %2, i64 %83, !dbg !318
  %cusan_origPtrInt22 = ptrtoint ptr %2 to i64, !dbg !319
  %cusan_gepPtrInt23 = ptrtoint ptr %84 to i64, !dbg !319
  %cusan_isLocalShifted24 = lshr i64 %cusan_origPtrInt22, 48, !dbg !319
  %cusan_isLocal25 = and i64 %cusan_isLocalShifted24, 1, !dbg !319
  %cusan_dynOff26 = mul i64 %cusan_isLocal25, 8, !dbg !319
  %cusan_dynOff27 = add i64 %cusan_dynOff26, 41, !dbg !319
  %cusan_tagPart28 = lshr i64 %cusan_origPtrInt22, %cusan_dynOff27, !dbg !319
  %cusan_tag29 = and i64 %cusan_tagPart28, 63, !dbg !319
  %cusan_shiftBaseSize30 = add i64 %cusan_tag29, 3, !dbg !319
  %cusan_leastBits31 = xor i64 %cusan_origPtrInt22, %cusan_gepPtrInt23, !dbg !319
  %cusan_isInvalid32 = lshr i64 %cusan_leastBits31, %cusan_shiftBaseSize30, !dbg !319
  %cusan_isInvalidCmp33 = icmp ugt i64 %cusan_isInvalid32, 0, !dbg !319
  %cusan_isInvalidZExt34 = zext i1 %cusan_isInvalidCmp33 to i64, !dbg !319
  %cusan_isInvalidShifted35 = shl i64 %cusan_isInvalidZExt34, 63, !dbg !319
  %cusan_newGEPInt36 = or i64 %cusan_gepPtrInt23, %cusan_isInvalidShifted35, !dbg !319
  %cusan_newGEP37 = inttoptr i64 %cusan_newGEPInt36 to ptr, !dbg !319
  %cusan_ptrInt86 = ptrtoint ptr %cusan_newGEP37 to i64, !dbg !319
  %cusan_isInvalidPtr87 = icmp uge i64 %cusan_ptrInt86, -9223372036854775808, !dbg !319
  %cusan_rawPtrInt88 = and i64 %cusan_ptrInt86, -1152640029630136321, !dbg !319
  %cusan_rawPtr89 = inttoptr i64 %cusan_rawPtrInt88 to ptr, !dbg !319
  %cusan_isLocalShifted90 = lshr i64 %cusan_ptrInt86, 48, !dbg !319
  %cusan_isLocal91 = and i64 %cusan_isLocalShifted90, 1, !dbg !319
  %cusan_dynOff92 = mul i64 %cusan_isLocal91, 8, !dbg !319
  %cusan_dynOff93 = add i64 %cusan_dynOff92, 41, !dbg !319
  %cusan_ptrEpoch94 = lshr i64 %cusan_ptrInt86, 54, !dbg !319
  %cusan_ptrEpochCast95 = trunc i64 %cusan_ptrEpoch94 to i8, !dbg !319
  %cusan_isEpochInvalid96 = icmp ugt i8 %cusan_ptrEpochCast95, %cusan_epochRem, !dbg !319
  %cusan_isLocali197 = trunc i64 %cusan_isLocal91 to i1, !dbg !319
  %cusan_isEpochInvalidOrPtr98 = and i1 %cusan_isEpochInvalid96, %cusan_isLocali197, !dbg !319
  %cusan_tagPart99 = lshr i64 %cusan_ptrInt86, %cusan_dynOff93, !dbg !319
  %cusan_tag100 = and i64 %cusan_tagPart99, 63, !dbg !319
  %cusan_alignMask101 = shl i64 8, %cusan_tag100, !dbg !319
  %cusan_alignMask102 = sub i64 %cusan_alignMask101, 1, !dbg !319
  %cusan_alignMask103 = xor i64 %cusan_alignMask102, -1, !dbg !319
  %cusan_alignedPtrInt104 = and i64 %cusan_rawPtrInt88, %cusan_alignMask103, !dbg !319
  %cusan_alignedPtr105 = inttoptr i64 %cusan_alignedPtrInt104 to ptr, !dbg !319
  %cusan_exactSize106 = load i64, ptr %cusan_alignedPtr105, align 8, !dbg !319
  %cusan_bound107 = add i64 %cusan_rawPtrInt88, 4, !dbg !319
  %cusan_sizeBound108 = add i64 %cusan_alignedPtrInt104, %cusan_exactSize106, !dbg !319
  %cusan_isInvalid109 = icmp ugt i64 %cusan_bound107, %cusan_sizeBound108, !dbg !319
  %cusan_accessOff110 = sub i64 %cusan_rawPtrInt88, %cusan_alignedPtrInt104, !dbg !319
  %cusan_isInvalidLeft111 = icmp slt i64 %cusan_accessOff110, 8, !dbg !319
  %cusan_isInvalid112 = or i1 %cusan_isInvalid109, %cusan_isInvalidLeft111, !dbg !319
  %cusan_isInvalidFinal113 = or i1 %cusan_isInvalid112, %cusan_isInvalidPtr87, !dbg !319
  %cusan_isInvalidOrEpoch114 = or i1 %cusan_isInvalidFinal113, %cusan_isEpochInvalidOrPtr98, !dbg !319
  br i1 %cusan_isInvalidOrEpoch114, label %cusan_warn115, label %mem.cont116, !dbg !319, !prof !18

mem.cont116:                                      ; preds = %cusan_warn115, %80
  %85 = load i32, ptr %cusan_rawPtr89, align 4, !dbg !319, !tbaa !32, !cusan_instrumented !13
  %cusan_lowerV117 = ptrtoint ptr %55 to i64, !dbg !319
  %86 = add i64 %cusan_lowerV117, 4, !dbg !319
  store i32 %85, ptr %55, align 4, !dbg !319, !tbaa !32
  %87 = getelementptr inbounds %struct.__half2, ptr %3, i64 %83, !dbg !321
  %cusan_origPtrInt38 = ptrtoint ptr %3 to i64, !dbg !322
  %cusan_gepPtrInt39 = ptrtoint ptr %87 to i64, !dbg !322
  %cusan_isLocalShifted40 = lshr i64 %cusan_origPtrInt38, 48, !dbg !322
  %cusan_isLocal41 = and i64 %cusan_isLocalShifted40, 1, !dbg !322
  %cusan_dynOff42 = mul i64 %cusan_isLocal41, 8, !dbg !322
  %cusan_dynOff43 = add i64 %cusan_dynOff42, 41, !dbg !322
  %cusan_tagPart44 = lshr i64 %cusan_origPtrInt38, %cusan_dynOff43, !dbg !322
  %cusan_tag45 = and i64 %cusan_tagPart44, 63, !dbg !322
  %cusan_shiftBaseSize46 = add i64 %cusan_tag45, 3, !dbg !322
  %cusan_leastBits47 = xor i64 %cusan_origPtrInt38, %cusan_gepPtrInt39, !dbg !322
  %cusan_isInvalid48 = lshr i64 %cusan_leastBits47, %cusan_shiftBaseSize46, !dbg !322
  %cusan_isInvalidCmp49 = icmp ugt i64 %cusan_isInvalid48, 0, !dbg !322
  %cusan_isInvalidZExt50 = zext i1 %cusan_isInvalidCmp49 to i64, !dbg !322
  %cusan_isInvalidShifted51 = shl i64 %cusan_isInvalidZExt50, 63, !dbg !322
  %cusan_newGEPInt52 = or i64 %cusan_gepPtrInt39, %cusan_isInvalidShifted51, !dbg !322
  %cusan_newGEP53 = inttoptr i64 %cusan_newGEPInt52 to ptr, !dbg !322
  %cusan_ptrInt118 = ptrtoint ptr %cusan_newGEP53 to i64, !dbg !322
  %cusan_isInvalidPtr119 = icmp uge i64 %cusan_ptrInt118, -9223372036854775808, !dbg !322
  %cusan_rawPtrInt120 = and i64 %cusan_ptrInt118, -1152640029630136321, !dbg !322
  %cusan_rawPtr121 = inttoptr i64 %cusan_rawPtrInt120 to ptr, !dbg !322
  %cusan_isLocalShifted122 = lshr i64 %cusan_ptrInt118, 48, !dbg !322
  %cusan_isLocal123 = and i64 %cusan_isLocalShifted122, 1, !dbg !322
  %cusan_dynOff124 = mul i64 %cusan_isLocal123, 8, !dbg !322
  %cusan_dynOff125 = add i64 %cusan_dynOff124, 41, !dbg !322
  %cusan_ptrEpoch126 = lshr i64 %cusan_ptrInt118, 54, !dbg !322
  %cusan_ptrEpochCast127 = trunc i64 %cusan_ptrEpoch126 to i8, !dbg !322
  %cusan_isEpochInvalid128 = icmp ugt i8 %cusan_ptrEpochCast127, %cusan_epochRem, !dbg !322
  %cusan_isLocali1129 = trunc i64 %cusan_isLocal123 to i1, !dbg !322
  %cusan_isEpochInvalidOrPtr130 = and i1 %cusan_isEpochInvalid128, %cusan_isLocali1129, !dbg !322
  %cusan_tagPart131 = lshr i64 %cusan_ptrInt118, %cusan_dynOff125, !dbg !322
  %cusan_tag132 = and i64 %cusan_tagPart131, 63, !dbg !322
  %cusan_alignMask133 = shl i64 8, %cusan_tag132, !dbg !322
  %cusan_alignMask134 = sub i64 %cusan_alignMask133, 1, !dbg !322
  %cusan_alignMask135 = xor i64 %cusan_alignMask134, -1, !dbg !322
  %cusan_alignedPtrInt136 = and i64 %cusan_rawPtrInt120, %cusan_alignMask135, !dbg !322
  %cusan_alignedPtr137 = inttoptr i64 %cusan_alignedPtrInt136 to ptr, !dbg !322
  %cusan_exactSize138 = load i64, ptr %cusan_alignedPtr137, align 8, !dbg !322
  %cusan_bound139 = add i64 %cusan_rawPtrInt120, 4, !dbg !322
  %cusan_sizeBound140 = add i64 %cusan_alignedPtrInt136, %cusan_exactSize138, !dbg !322
  %cusan_isInvalid141 = icmp ugt i64 %cusan_bound139, %cusan_sizeBound140, !dbg !322
  %cusan_accessOff142 = sub i64 %cusan_rawPtrInt120, %cusan_alignedPtrInt136, !dbg !322
  %cusan_isInvalidLeft143 = icmp slt i64 %cusan_accessOff142, 8, !dbg !322
  %cusan_isInvalid144 = or i1 %cusan_isInvalid141, %cusan_isInvalidLeft143, !dbg !322
  %cusan_isInvalidFinal145 = or i1 %cusan_isInvalid144, %cusan_isInvalidPtr119, !dbg !322
  %cusan_isInvalidOrEpoch146 = or i1 %cusan_isInvalidFinal145, %cusan_isEpochInvalidOrPtr130, !dbg !322
  br i1 %cusan_isInvalidOrEpoch146, label %cusan_warn147, label %mem.cont148, !dbg !322, !prof !18

mem.cont148:                                      ; preds = %cusan_warn147, %mem.cont116
  %88 = load i32, ptr %cusan_rawPtr121, align 4, !dbg !322, !tbaa !32, !cusan_instrumented !13
  br label %92, !dbg !324

89:                                               ; preds = %77
  %90 = tail call i32 asm "{.reg .f16 low;\0A  cvt.rn.f16.f32 low, $1;\0A  mov.b32 $0, {low,low};}\0A", "=r,f"(float 0.000000e+00) #13, !dbg !325, !srcloc !205
  %cusan_lowerV149 = ptrtoint ptr %55 to i64, !dbg !327
  %91 = add i64 %cusan_lowerV149, 4, !dbg !327
  store i32 %90, ptr %55, align 4, !dbg !327, !tbaa !32
  br label %92

92:                                               ; preds = %89, %mem.cont148
  %93 = phi i32 [ %90, %89 ], [ %88, %mem.cont148 ], !dbg !314
  %cusan_lowerV150 = ptrtoint ptr %56 to i64, !dbg !314
  %94 = add i64 %cusan_lowerV150, 4, !dbg !314
  store i32 %93, ptr %56, align 4, !dbg !314, !tbaa !32
  tail call void @llvm.nvvm.barrier0(), !dbg !330
  br i1 %59, label %.preheader.preheader, label %.loopexit, !dbg !331

.preheader.preheader:                             ; preds = %92
  br label %.preheader, !dbg !331

.loopexit.loopexit:                               ; preds = %.preheader
  br label %.loopexit, !dbg !332

.loopexit:                                        ; preds = %.loopexit.loopexit, %92
  %95 = phi float [ %67, %92 ], [ %135, %.loopexit.loopexit ], !dbg !314
  %96 = phi float [ %66, %92 ], [ %124, %.loopexit.loopexit ], !dbg !314
  tail call void @llvm.nvvm.barrier0(), !dbg !332
  %97 = add nuw nsw i32 %68, 1, !dbg !333
  %98 = icmp eq i32 %97, %40, !dbg !298
  br i1 %98, label %.loopexit5.loopexit, label %65, !dbg !299, !llvm.loop !334

.preheader:                                       ; preds = %.preheader.preheader, %.preheader
  %99 = phi float [ %124, %.preheader ], [ %66, %.preheader.preheader ]
  %100 = phi i32 [ %136, %.preheader ], [ 0, %.preheader.preheader ]
  %101 = phi float [ %135, %.preheader ], [ %67, %.preheader.preheader ]
  %102 = add i32 %100, %45, !dbg !336
  %103 = zext i32 %102 to i64, !dbg !337
  %104 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %103, !dbg !337
  %cusan_lowerV151 = ptrtoint ptr %104 to i64, !dbg !338
  %105 = add i64 %cusan_lowerV151, 4, !dbg !338
  %106 = load i32, ptr %104, align 4, !dbg !338, !tbaa !32
  %107 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %106) #13, !dbg !341, !srcloc !234
  %108 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %107) #13, !dbg !343, !srcloc !64
  %109 = mul nuw nsw i32 %100, %7, !dbg !345
  %110 = add nuw i32 %109, %34, !dbg !346
  %111 = zext i32 %110 to i64, !dbg !347
  %112 = getelementptr inbounds nuw %struct.__half2, ptr %23, i64 %111, !dbg !347
  %cusan_lowerV152 = ptrtoint ptr %112 to i64, !dbg !348
  %113 = add i64 %cusan_lowerV152, 4, !dbg !348
  %114 = load i32, ptr %112, align 4, !dbg !348, !tbaa !32
  %115 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %114) #13, !dbg !351, !srcloc !234
  %116 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %115) #13, !dbg !353, !srcloc !64
  %117 = fmul contract float %108, %116, !dbg !355
  %118 = fadd contract float %99, %117, !dbg !356
  %119 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %106) #13, !dbg !357, !srcloc !252
  %120 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %119) #13, !dbg !359, !srcloc !64
  %121 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %114) #13, !dbg !361, !srcloc !252
  %122 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %121) #13, !dbg !363, !srcloc !64
  %123 = fmul contract float %120, %122, !dbg !365
  %124 = fadd contract float %118, %123, !dbg !366
  %125 = getelementptr inbounds nuw %struct.__half2, ptr %27, i64 %111, !dbg !367
  %cusan_lowerV153 = ptrtoint ptr %125 to i64, !dbg !368
  %126 = add i64 %cusan_lowerV153, 4, !dbg !368
  %127 = load i32, ptr %125, align 4, !dbg !368, !tbaa !32
  %128 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %127) #13, !dbg !371, !srcloc !234
  %129 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %128) #13, !dbg !373, !srcloc !64
  %130 = fmul contract float %108, %129, !dbg !375
  %131 = fadd contract float %101, %130, !dbg !376
  %132 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %127) #13, !dbg !377, !srcloc !252
  %133 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %132) #13, !dbg !379, !srcloc !64
  %134 = fmul contract float %120, %133, !dbg !381
  %135 = fadd contract float %131, %134, !dbg !382
  %136 = add nuw nsw i32 %100, 1, !dbg !383
  %137 = icmp eq i32 %136, %7, !dbg !384
  br i1 %137, label %.loopexit.loopexit, label %.preheader, !dbg !331, !llvm.loop !385

138:                                              ; preds = %.loopexit5
  %139 = fneg contract float %60, !dbg !387
  %140 = tail call float @llvm.fma.f32(float %139, float 0x3F777313A0000000, float 5.000000e-01), !dbg !389
  %141 = tail call float @llvm.nvvm.saturate.f(float %140) #14, !dbg !389
  %142 = tail call float @llvm.nvvm.fma.rm.f(float %141, float 2.520000e+02, float 0x4168000020000000) #14, !dbg !389
  %143 = fadd float %142, 0xC168000FE0000000, !dbg !389
  %144 = fneg float %143, !dbg !389
  %145 = tail call float @llvm.fma.f32(float %139, float 0x3FF7154760000000, float %144), !dbg !389
  %146 = tail call float @llvm.fma.f32(float %139, float 0x3E54AE0C00000000, float %145), !dbg !389
  %147 = bitcast float %142 to i32, !dbg !389
  %148 = shl i32 %147, 23, !dbg !389
  %149 = bitcast i32 %148 to float, !dbg !389
  %150 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %146) #14, !dbg !389
  %151 = fmul float %150, %149, !dbg !389
  %152 = fadd contract float %151, 1.000000e+00, !dbg !391
  %153 = fdiv contract float %60, %152, !dbg !392
  %154 = fmul contract float %61, %153, !dbg !393
  %155 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %154) #13, !dbg !394, !srcloc !118
  %156 = mul nsw i32 %31, %5, !dbg !396
  %157 = add nsw i32 %156, %35, !dbg !397
  %158 = sext i32 %157 to i64, !dbg !398
  %159 = getelementptr inbounds %struct.__half, ptr %0, i64 %158, !dbg !398
  %cusan_origPtrInt54 = ptrtoint ptr %0 to i64, !dbg !399
  %cusan_gepPtrInt55 = ptrtoint ptr %159 to i64, !dbg !399
  %cusan_isLocalShifted56 = lshr i64 %cusan_origPtrInt54, 48, !dbg !399
  %cusan_isLocal57 = and i64 %cusan_isLocalShifted56, 1, !dbg !399
  %cusan_dynOff58 = mul i64 %cusan_isLocal57, 8, !dbg !399
  %cusan_dynOff59 = add i64 %cusan_dynOff58, 41, !dbg !399
  %cusan_tagPart60 = lshr i64 %cusan_origPtrInt54, %cusan_dynOff59, !dbg !399
  %cusan_tag61 = and i64 %cusan_tagPart60, 63, !dbg !399
  %cusan_shiftBaseSize62 = add i64 %cusan_tag61, 3, !dbg !399
  %cusan_leastBits63 = xor i64 %cusan_origPtrInt54, %cusan_gepPtrInt55, !dbg !399
  %cusan_isInvalid64 = lshr i64 %cusan_leastBits63, %cusan_shiftBaseSize62, !dbg !399
  %cusan_isInvalidCmp65 = icmp ugt i64 %cusan_isInvalid64, 0, !dbg !399
  %cusan_isInvalidZExt66 = zext i1 %cusan_isInvalidCmp65 to i64, !dbg !399
  %cusan_isInvalidShifted67 = shl i64 %cusan_isInvalidZExt66, 63, !dbg !399
  %cusan_newGEPInt68 = or i64 %cusan_gepPtrInt55, %cusan_isInvalidShifted67, !dbg !399
  %cusan_newGEP69 = inttoptr i64 %cusan_newGEPInt68 to ptr, !dbg !399
  %cusan_ptrInt154 = ptrtoint ptr %cusan_newGEP69 to i64, !dbg !399
  %cusan_isInvalidPtr155 = icmp uge i64 %cusan_ptrInt154, -9223372036854775808, !dbg !399
  %cusan_rawPtrInt156 = and i64 %cusan_ptrInt154, -1152640029630136321, !dbg !399
  %cusan_rawPtr157 = inttoptr i64 %cusan_rawPtrInt156 to ptr, !dbg !399
  %cusan_isLocalShifted158 = lshr i64 %cusan_ptrInt154, 48, !dbg !399
  %cusan_isLocal159 = and i64 %cusan_isLocalShifted158, 1, !dbg !399
  %cusan_dynOff160 = mul i64 %cusan_isLocal159, 8, !dbg !399
  %cusan_dynOff161 = add i64 %cusan_dynOff160, 41, !dbg !399
  %cusan_ptrEpoch162 = lshr i64 %cusan_ptrInt154, 54, !dbg !399
  %cusan_ptrEpochCast163 = trunc i64 %cusan_ptrEpoch162 to i8, !dbg !399
  %cusan_isEpochInvalid164 = icmp ugt i8 %cusan_ptrEpochCast163, %cusan_epochRem, !dbg !399
  %cusan_isLocali1165 = trunc i64 %cusan_isLocal159 to i1, !dbg !399
  %cusan_isEpochInvalidOrPtr166 = and i1 %cusan_isEpochInvalid164, %cusan_isLocali1165, !dbg !399
  %cusan_tagPart167 = lshr i64 %cusan_ptrInt154, %cusan_dynOff161, !dbg !399
  %cusan_tag168 = and i64 %cusan_tagPart167, 63, !dbg !399
  %cusan_alignMask169 = shl i64 8, %cusan_tag168, !dbg !399
  %cusan_alignMask170 = sub i64 %cusan_alignMask169, 1, !dbg !399
  %cusan_alignMask171 = xor i64 %cusan_alignMask170, -1, !dbg !399
  %cusan_alignedPtrInt172 = and i64 %cusan_rawPtrInt156, %cusan_alignMask171, !dbg !399
  %cusan_alignedPtr173 = inttoptr i64 %cusan_alignedPtrInt172 to ptr, !dbg !399
  %cusan_exactSize174 = load i64, ptr %cusan_alignedPtr173, align 8, !dbg !399
  %cusan_bound175 = add i64 %cusan_rawPtrInt156, 2, !dbg !399
  %cusan_sizeBound176 = add i64 %cusan_alignedPtrInt172, %cusan_exactSize174, !dbg !399
  %cusan_isInvalid177 = icmp ugt i64 %cusan_bound175, %cusan_sizeBound176, !dbg !399
  %cusan_accessOff178 = sub i64 %cusan_rawPtrInt156, %cusan_alignedPtrInt172, !dbg !399
  %cusan_isInvalidLeft179 = icmp slt i64 %cusan_accessOff178, 8, !dbg !399
  %cusan_isInvalid180 = or i1 %cusan_isInvalid177, %cusan_isInvalidLeft179, !dbg !399
  %cusan_isInvalidFinal181 = or i1 %cusan_isInvalid180, %cusan_isInvalidPtr155, !dbg !399
  %cusan_isInvalidOrEpoch182 = or i1 %cusan_isInvalidFinal181, %cusan_isEpochInvalidOrPtr166, !dbg !399
  br i1 %cusan_isInvalidOrEpoch182, label %cusan_warn183, label %mem.cont184, !dbg !399, !prof !18

mem.cont184:                                      ; preds = %cusan_warn183, %138
  store i16 %155, ptr %cusan_rawPtr157, align 2, !dbg !399, !tbaa !41, !cusan_instrumented !13
  br label %160, !dbg !400

160:                                              ; preds = %mem.cont184, %.loopexit5
  ret void, !dbg !401

cusan_warn:                                       ; preds = %8
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !279, !cusan_instrumented !13
  br label %mem.cont, !dbg !279

cusan_warn83:                                     ; preds = %69
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !309, !cusan_instrumented !13
  br label %mem.cont84, !dbg !309

cusan_warn115:                                    ; preds = %80
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !319, !cusan_instrumented !13
  br label %mem.cont116, !dbg !319

cusan_warn147:                                    ; preds = %mem.cont116
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !322, !cusan_instrumented !13
  br label %mem.cont148, !dbg !322

cusan_warn183:                                    ; preds = %138
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !399, !cusan_instrumented !13
  br label %mem.cont184, !dbg !399
}

; Function Attrs: convergent norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z19kernel_rope_scalingP6__halfii(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #7 !dbg !402 {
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
  %cusan_isInvalid179 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft
  br i1 %cusan_isInvalid179, label %cusan_warn, label %mem.cont, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %16 = alloca [36 x i8], align 64
  store i64 36, ptr %16, align 8, !cusan_inserted !13
  %cusan_allocaTagInt = or i64 %cusan_epochShifted, 1970324836974592
  %cusan_allocaPtrInt = ptrtoint ptr %16 to i64
  %cusan_allocaShiftedPtrInt = add i64 %cusan_allocaPtrInt, 8
  %cusan_allocaShiftedPtr = inttoptr i64 %cusan_allocaShiftedPtrInt to ptr
  %cusan_allocaTaggedShiftedInt = or i64 %cusan_allocaShiftedPtrInt, %cusan_allocaTagInt
  %cusan_allocaTaggedShiftedPtr = inttoptr i64 %cusan_allocaTaggedShiftedInt to ptr
  %17 = alloca [36 x i8], align 64
  store i64 36, ptr %17, align 8, !dbg !403, !cusan_inserted !13
  %cusan_allocaTagInt12 = or i64 %cusan_epochShifted, 1970324836974592, !dbg !403
  %cusan_allocaPtrInt13 = ptrtoint ptr %17 to i64, !dbg !403
  %cusan_allocaShiftedPtrInt14 = add i64 %cusan_allocaPtrInt13, 8, !dbg !403
  %cusan_allocaShiftedPtr15 = inttoptr i64 %cusan_allocaShiftedPtrInt14 to ptr, !dbg !403
  %cusan_allocaTaggedShiftedInt16 = or i64 %cusan_allocaShiftedPtrInt14, %cusan_allocaTagInt12, !dbg !403
  %cusan_allocaTaggedShiftedPtr17 = inttoptr i64 %cusan_allocaTaggedShiftedInt16 to ptr, !dbg !403
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !403
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !405
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !407
  %21 = mul i32 %19, %20, !dbg !409
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !410
  %23 = add i32 %21, %22, !dbg !412
  %24 = icmp slt i32 %23, %1, !dbg !413
  %25 = icmp slt i32 %18, %2
  %26 = and i1 %24, %25, !dbg !413
  br i1 %26, label %27, label %321, !dbg !413

27:                                               ; preds = %mem.cont
  %28 = mul nsw i32 %1, %18, !dbg !414
  %29 = add nsw i32 %28, %23, !dbg !415
  %30 = sext i32 %29 to i64, !dbg !416
  %31 = getelementptr inbounds %struct.__half2, ptr %0, i64 %30, !dbg !416
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !417
  %cusan_gepPtrInt = ptrtoint ptr %31 to i64, !dbg !417
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !417
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !417
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !417
  %cusan_dynOff18 = add i64 %cusan_dynOff, 41, !dbg !417
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff18, !dbg !417
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !417
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !417
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !417
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !417
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !417
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !417
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !417
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !417
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !417
  %cusan_ptrInt = ptrtoint ptr %31 to i64, !dbg !417
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !417
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !417
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !417
  %cusan_isLocalShifted180 = lshr i64 %cusan_ptrInt, 48, !dbg !417
  %cusan_isLocal181 = and i64 %cusan_isLocalShifted180, 1, !dbg !417
  %cusan_dynOff182 = mul i64 %cusan_isLocal181, 8, !dbg !417
  %cusan_dynOff183 = add i64 %cusan_dynOff182, 41, !dbg !417
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !417
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !417
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !417
  %cusan_isLocali1 = trunc i64 %cusan_isLocal181 to i1, !dbg !417
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !417
  %cusan_tagPart184 = lshr i64 %cusan_ptrInt, %cusan_dynOff183, !dbg !417
  %cusan_tag185 = and i64 %cusan_tagPart184, 63, !dbg !417
  %cusan_alignMask = shl i64 8, %cusan_tag185, !dbg !417
  %cusan_alignMask186 = sub i64 %cusan_alignMask, 1, !dbg !417
  %cusan_alignMask187 = xor i64 %cusan_alignMask186, -1, !dbg !417
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask187, !dbg !417
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !417
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !417
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !417
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !417
  %cusan_isInvalid188 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !417
  %cusan_accessOff189 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !417
  %cusan_isInvalidLeft190 = icmp slt i64 %cusan_accessOff189, 8, !dbg !417
  %cusan_isInvalid191 = or i1 %cusan_isInvalid188, %cusan_isInvalidLeft190, !dbg !417
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid191, %cusan_isInvalidPtr, !dbg !417
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !417
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn192, label %mem.cont193, !dbg !417, !prof !18

mem.cont193:                                      ; preds = %cusan_warn192, %27
  %32 = load i32, ptr %cusan_rawPtr, align 4, !dbg !417, !tbaa !32, !cusan_instrumented !13
  %33 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %32) #13, !dbg !420, !srcloc !234
  %34 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %32) #13, !dbg !422, !srcloc !252
  %35 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %33) #13, !dbg !424, !srcloc !64
  %36 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %34) #13, !dbg !426, !srcloc !64
  %37 = srem i32 %23, 64, !dbg !428
  %38 = sitofp i32 %37 to float, !dbg !429
  %39 = fmul contract float %38, 2.000000e+00, !dbg !430
  %40 = fmul contract float %39, 7.812500e-03, !dbg !431
  %41 = tail call float @llvm.nvvm.fabs.f32(float 5.000000e+05), !dbg !432
  %42 = fcmp olt float %41, 0x3810000000000000, !dbg !432
  %43 = fmul float %41, 0x4170000000000000, !dbg !432
  %44 = select i1 %42, float %43, float %41, !dbg !432
  %45 = select i1 %42, float -2.400000e+01, float 0.000000e+00, !dbg !432
  %46 = bitcast float %44 to i32, !dbg !432
  %47 = add i32 %46, -1060439283, !dbg !432
  %48 = and i32 %47, -8388608, !dbg !432
  %49 = sub i32 %46, %48, !dbg !432
  %50 = bitcast i32 %49 to float, !dbg !432
  %51 = sitofp i32 %48 to float, !dbg !432
  %52 = tail call float @llvm.fma.f32(float %51, float 0x3E80000000000000, float %45), !dbg !432
  %53 = fadd float %50, -1.000000e+00, !dbg !432
  %54 = fadd float %50, 1.000000e+00, !dbg !432
  %55 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %54) #15, !dbg !432, !srcloc !435
  %56 = fmul float %53, 2.000000e+00, !dbg !432
  %57 = fmul float %56, %55, !dbg !432
  %58 = fmul float %57, %57, !dbg !432
  %59 = fsub float %53, %57, !dbg !432
  %60 = fmul float %59, 2.000000e+00, !dbg !432
  %61 = fneg float %57, !dbg !432
  %62 = tail call float @llvm.fma.f32(float %61, float %53, float %60), !dbg !432
  %63 = tail call float @llvm.nvvm.mul.rn.f(float %55, float %62) #14, !dbg !432
  %64 = tail call float @llvm.fma.f32(float %58, float 0x3F45865C80000000, float 0x3F6A5CFB60000000), !dbg !432
  %65 = tail call float @llvm.fma.f32(float %64, float %58, float 0x3F92776E60000000), !dbg !432
  %66 = tail call float @llvm.fma.f32(float %65, float %58, float 0x3FBEC709E0000000), !dbg !432
  %67 = tail call float @llvm.nvvm.mul.rn.f(float %66, float %58) #14, !dbg !432
  %68 = tail call float @llvm.fma.f32(float %57, float 0x3FF7154760000000, float %52), !dbg !432
  %69 = fsub float %52, %68, !dbg !432
  %70 = tail call float @llvm.fma.f32(float %57, float 0x3FF7154760000000, float %69), !dbg !432
  %71 = tail call float @llvm.fma.f32(float %63, float 0x3FF7154760000000, float %70), !dbg !432
  %72 = tail call float @llvm.fma.f32(float %57, float 0x3E54ABC680000000, float %71), !dbg !432
  %73 = fmul float %67, 3.000000e+00, !dbg !432
  %74 = tail call float @llvm.fma.f32(float %73, float %63, float %72), !dbg !432
  %75 = tail call float @llvm.fma.f32(float %67, float %57, float %74), !dbg !432
  %76 = tail call float @llvm.nvvm.add.rn.f(float %68, float %75) #14, !dbg !432
  %77 = fneg float %68, !dbg !432
  %78 = tail call float @llvm.nvvm.add.rn.f(float %76, float %77) #14, !dbg !432
  %79 = fneg float %78, !dbg !432
  %80 = tail call float @llvm.nvvm.add.rn.f(float %75, float %79) #14, !dbg !432
  %81 = tail call float @llvm.nvvm.mul.rn.f(float %76, float %40) #14, !dbg !432
  %82 = fneg float %81, !dbg !432
  %83 = tail call float @llvm.fma.f32(float %76, float %40, float %82), !dbg !432
  %84 = tail call float @llvm.fma.f32(float %80, float %40, float %83), !dbg !432
  %85 = tail call float @llvm.nvvm.round.f(float %81) #14, !dbg !432
  %86 = fsub float %81, %85, !dbg !432
  %87 = fadd float %86, %84, !dbg !432
  %88 = tail call float @llvm.fma.f32(float %87, float 0x3F23F971C0000000, float 0x3F55F0BDA0000000), !dbg !432
  %89 = tail call float @llvm.fma.f32(float %88, float %87, float 0x3F83B30AC0000000), !dbg !432
  %90 = tail call float @llvm.fma.f32(float %89, float %87, float 0x3FAC6AF760000000), !dbg !432
  %91 = tail call float @llvm.fma.f32(float %90, float %87, float 0x3FCEBFBD80000000), !dbg !432
  %92 = tail call float @llvm.fma.f32(float %91, float %87, float 0x3FE62E4300000000), !dbg !432
  %93 = tail call float @llvm.fma.f32(float %92, float %87, float 1.000000e+00), !dbg !432
  %94 = fptosi float %85 to i32, !dbg !432
  %95 = fcmp ogt float %85, 0.000000e+00, !dbg !432
  %96 = select i1 %95, i32 0, i32 -2097152000, !dbg !432
  %97 = add nsw i32 %96, 2130706432, !dbg !432
  %98 = bitcast i32 %97 to float, !dbg !432
  %99 = fmul float %93, %98, !dbg !432
  %100 = shl i32 %94, 23, !dbg !432
  %101 = sub i32 %100, %96, !dbg !432
  %102 = bitcast i32 %101 to float, !dbg !432
  %103 = fmul float %99, %102, !dbg !432
  %104 = tail call float @llvm.nvvm.fabs.f32(float %81), !dbg !432
  %105 = fcmp ogt float %104, 1.520000e+02, !dbg !432
  %106 = fcmp olt float %81, 0.000000e+00, !dbg !432
  %107 = select i1 %106, float 0.000000e+00, float 0x7FF0000000000000, !dbg !432
  %108 = select i1 %105, float %107, float %103, !dbg !432
  %109 = fcmp oeq float %40, 0.000000e+00, !dbg !432
  br i1 %109, label %122, label %110, !dbg !432

110:                                              ; preds = %mem.cont193
  %111 = fcmp uno float %41, 0.000000e+00, !dbg !432
  %112 = tail call float @llvm.nvvm.fabs.f32(float %40), !dbg !432
  %113 = fcmp uno float %112, 0.000000e+00, !dbg !432
  %114 = select i1 %111, i1 true, i1 %113, !dbg !432
  br i1 %114, label %115, label %117, !dbg !432

115:                                              ; preds = %110
  %116 = tail call float @llvm.nvvm.add.rn.f(float 5.000000e+05, float %40) #14, !dbg !432
  br label %122, !dbg !432

117:                                              ; preds = %110
  %118 = fcmp oeq float %41, 0x7FF0000000000000, !dbg !432
  br i1 %118, label %119, label %122, !dbg !432

119:                                              ; preds = %117
  %120 = fcmp olt float %40, 0.000000e+00
  %121 = select i1 %120, float 0x3EDE848000000000, float 1.000000e+06
  br label %122, !dbg !432

122:                                              ; preds = %119, %117, %115, %mem.cont193
  %123 = phi float [ 1.000000e+00, %mem.cont193 ], [ %116, %115 ], [ %121, %119 ], [ %108, %117 ], !dbg !432
  %124 = fdiv contract float 1.000000e+00, %123, !dbg !436
  %125 = uitofp nneg i32 %18 to float, !dbg !437
  %126 = fmul contract float %124, %125, !dbg !438
  call void @llvm.lifetime.start.p0(i64 28, ptr nonnull %16), !dbg !439, !origUse1 !442
  %127 = fmul float %126, 0x3FE45F3060000000, !dbg !439
  %128 = tail call i32 @llvm.nvvm.f2i.rn(float %127) #14, !dbg !439
  %129 = sitofp i32 %128 to float, !dbg !439
  %130 = tail call float @llvm.fma.f32(float %129, float 0xBFF921FB40000000, float %126), !dbg !439
  %131 = tail call float @llvm.fma.f32(float %129, float 0xBE74442D00000000, float %130), !dbg !439
  %132 = tail call float @llvm.fma.f32(float %129, float 0xBCF84698A0000000, float %131), !dbg !439
  %133 = tail call float @llvm.nvvm.fabs.f32(float %126), !dbg !439
  %134 = fcmp ult float %133, 1.056150e+05, !dbg !439
  br i1 %134, label %204, label %135, !dbg !439

135:                                              ; preds = %122
  %136 = fcmp oeq float %133, 0x7FF0000000000000, !dbg !439
  br i1 %136, label %137, label %139, !dbg !439

137:                                              ; preds = %135
  %138 = tail call float @llvm.nvvm.mul.rn.f(float %126, float 0.000000e+00) #14, !dbg !439
  br label %204, !dbg !439

139:                                              ; preds = %135
  %140 = bitcast float %126 to i32, !dbg !439
  %141 = shl i32 %140, 8, !dbg !439
  %142 = or i32 %141, -2147483648, !dbg !439
  br label %143, !dbg !439

143:                                              ; preds = %mem.cont231, %139
  %144 = phi i32 [ 0, %139 ], [ %154, %mem.cont231 ]
  %145 = phi i32 [ 0, %139 ], [ %152, %mem.cont231 ]
  %146 = zext nneg i32 %144 to i64, !dbg !439
  %147 = getelementptr inbounds nuw [6 x i32], ptr addrspace(1) @__cudart_i2opi_f, i64 0, i64 %146, !dbg !439
  %cusan_lowerV194 = ptrtoint ptr addrspace(1) %147 to i64, !dbg !439
  %148 = add i64 %cusan_lowerV194, 4, !dbg !439
  %cusan_isInvalidRight195 = icmp ugt i64 %148, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_i2opi_f to ptr) to i64), i64 24), !dbg !439
  %cusan_accessOff196 = sub i64 %cusan_lowerV194, ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_i2opi_f to ptr) to i64), !dbg !439
  %cusan_isInvalidLeft197 = icmp slt i64 %cusan_accessOff196, 0, !dbg !439
  %cusan_isInvalid198 = or i1 %cusan_isInvalidRight195, %cusan_isInvalidLeft197, !dbg !439
  br i1 %cusan_isInvalid198, label %cusan_warn199, label %mem.cont200, !dbg !439, !prof !18

mem.cont200:                                      ; preds = %cusan_warn199, %143
  %149 = load i32, ptr addrspace(1) %147, align 4, !dbg !439
  %150 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 %149, i32 %142, i32 %145) #15, !dbg !439, !srcloc !443
  %151 = extractvalue { i32, i32 } %150, 0, !dbg !439
  %152 = extractvalue { i32, i32 } %150, 1, !dbg !439
  %153 = getelementptr inbounds nuw [7 x i32], ptr %cusan_allocaTaggedShiftedPtr, i64 0, i64 %146, !dbg !439, !origUse0 !442
  %cusan_origPtrInt19 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !439
  %cusan_gepPtrInt20 = ptrtoint ptr %153 to i64, !dbg !439
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !439
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !439
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !439
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !439
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !439
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !439
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !439
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !439
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !439
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !439
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !439
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !439
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !439
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !439
  %cusan_ptrInt201 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !439
  %cusan_isInvalidPtr202 = icmp uge i64 %cusan_ptrInt201, -9223372036854775808, !dbg !439
  %cusan_rawPtrInt203 = and i64 %cusan_ptrInt201, -1152640029630136321, !dbg !439
  %cusan_rawPtr204 = inttoptr i64 %cusan_rawPtrInt203 to ptr, !dbg !439
  %cusan_isLocalShifted205 = lshr i64 %cusan_ptrInt201, 48, !dbg !439
  %cusan_isLocal206 = and i64 %cusan_isLocalShifted205, 1, !dbg !439
  %cusan_dynOff207 = mul i64 %cusan_isLocal206, 8, !dbg !439
  %cusan_dynOff208 = add i64 %cusan_dynOff207, 41, !dbg !439
  %cusan_ptrEpoch209 = lshr i64 %cusan_ptrInt201, 54, !dbg !439
  %cusan_ptrEpochCast210 = trunc i64 %cusan_ptrEpoch209 to i8, !dbg !439
  %cusan_isEpochInvalid211 = icmp ugt i8 %cusan_ptrEpochCast210, %cusan_epochRem, !dbg !439
  %cusan_isLocali1212 = trunc i64 %cusan_isLocal206 to i1, !dbg !439
  %cusan_isEpochInvalidOrPtr213 = and i1 %cusan_isEpochInvalid211, %cusan_isLocali1212, !dbg !439
  %cusan_tagPart214 = lshr i64 %cusan_ptrInt201, %cusan_dynOff208, !dbg !439
  %cusan_tag215 = and i64 %cusan_tagPart214, 63, !dbg !439
  %cusan_alignMask216 = shl i64 8, %cusan_tag215, !dbg !439
  %cusan_alignMask217 = sub i64 %cusan_alignMask216, 1, !dbg !439
  %cusan_alignMask218 = xor i64 %cusan_alignMask217, -1, !dbg !439
  %cusan_alignedPtrInt219 = and i64 %cusan_rawPtrInt203, %cusan_alignMask218, !dbg !439
  %cusan_alignedPtr220 = inttoptr i64 %cusan_alignedPtrInt219 to ptr, !dbg !439
  %cusan_exactSize221 = load i64, ptr %cusan_alignedPtr220, align 8, !dbg !439
  %cusan_bound222 = add i64 %cusan_rawPtrInt203, 4, !dbg !439
  %cusan_sizeBound223 = add i64 %cusan_alignedPtrInt219, %cusan_exactSize221, !dbg !439
  %cusan_isInvalid224 = icmp ugt i64 %cusan_bound222, %cusan_sizeBound223, !dbg !439
  %cusan_accessOff225 = sub i64 %cusan_rawPtrInt203, %cusan_alignedPtrInt219, !dbg !439
  %cusan_isInvalidLeft226 = icmp slt i64 %cusan_accessOff225, 8, !dbg !439
  %cusan_isInvalid227 = or i1 %cusan_isInvalid224, %cusan_isInvalidLeft226, !dbg !439
  %cusan_isInvalidFinal228 = or i1 %cusan_isInvalid227, %cusan_isInvalidPtr202, !dbg !439
  %cusan_isInvalidOrEpoch229 = or i1 %cusan_isInvalidFinal228, %cusan_isEpochInvalidOrPtr213, !dbg !439
  br i1 %cusan_isInvalidOrEpoch229, label %cusan_warn230, label %mem.cont231, !dbg !439, !prof !18

mem.cont231:                                      ; preds = %cusan_warn230, %mem.cont200
  store i32 %151, ptr %cusan_rawPtr204, align 4, !dbg !439, !cusan_instrumented !13
  %154 = add nuw nsw i32 %144, 1, !dbg !439
  %155 = icmp eq i32 %154, 6, !dbg !439
  br i1 %155, label %156, label %143, !dbg !439, !llvm.loop !444

156:                                              ; preds = %mem.cont231
  %.lcssa11 = phi i32 [ %152, %mem.cont231 ], !dbg !439
  %157 = lshr i32 %140, 23, !dbg !439
  %158 = and i32 %157, 224, !dbg !439
  %159 = add nsw i32 %158, -128, !dbg !439
  %160 = lshr exact i32 %159, 5, !dbg !439
  %161 = getelementptr inbounds nuw i8, ptr %cusan_allocaTaggedShiftedPtr, i64 24, !dbg !439, !origUse0 !442
  %cusan_origPtrInt35 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !439
  %cusan_gepPtrInt36 = ptrtoint ptr %161 to i64, !dbg !439
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !439
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !439
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !439
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !439
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !439
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !439
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !439
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !439
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !439
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !439
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !439
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !439
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !439
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !439
  %cusan_ptrInt232 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !439
  %cusan_isInvalidPtr233 = icmp uge i64 %cusan_ptrInt232, -9223372036854775808, !dbg !439
  %cusan_rawPtrInt234 = and i64 %cusan_ptrInt232, -1152640029630136321, !dbg !439
  %cusan_rawPtr235 = inttoptr i64 %cusan_rawPtrInt234 to ptr, !dbg !439
  %cusan_isLocalShifted236 = lshr i64 %cusan_ptrInt232, 48, !dbg !439
  %cusan_isLocal237 = and i64 %cusan_isLocalShifted236, 1, !dbg !439
  %cusan_dynOff238 = mul i64 %cusan_isLocal237, 8, !dbg !439
  %cusan_dynOff239 = add i64 %cusan_dynOff238, 41, !dbg !439
  %cusan_ptrEpoch240 = lshr i64 %cusan_ptrInt232, 54, !dbg !439
  %cusan_ptrEpochCast241 = trunc i64 %cusan_ptrEpoch240 to i8, !dbg !439
  %cusan_isEpochInvalid242 = icmp ugt i8 %cusan_ptrEpochCast241, %cusan_epochRem, !dbg !439
  %cusan_isLocali1243 = trunc i64 %cusan_isLocal237 to i1, !dbg !439
  %cusan_isEpochInvalidOrPtr244 = and i1 %cusan_isEpochInvalid242, %cusan_isLocali1243, !dbg !439
  %cusan_tagPart245 = lshr i64 %cusan_ptrInt232, %cusan_dynOff239, !dbg !439
  %cusan_tag246 = and i64 %cusan_tagPart245, 63, !dbg !439
  %cusan_alignMask247 = shl i64 8, %cusan_tag246, !dbg !439
  %cusan_alignMask248 = sub i64 %cusan_alignMask247, 1, !dbg !439
  %cusan_alignMask249 = xor i64 %cusan_alignMask248, -1, !dbg !439
  %cusan_alignedPtrInt250 = and i64 %cusan_rawPtrInt234, %cusan_alignMask249, !dbg !439
  %cusan_alignedPtr251 = inttoptr i64 %cusan_alignedPtrInt250 to ptr, !dbg !439
  %cusan_exactSize252 = load i64, ptr %cusan_alignedPtr251, align 8, !dbg !439
  %cusan_bound253 = add i64 %cusan_rawPtrInt234, 4, !dbg !439
  %cusan_sizeBound254 = add i64 %cusan_alignedPtrInt250, %cusan_exactSize252, !dbg !439
  %cusan_isInvalid255 = icmp ugt i64 %cusan_bound253, %cusan_sizeBound254, !dbg !439
  %cusan_accessOff256 = sub i64 %cusan_rawPtrInt234, %cusan_alignedPtrInt250, !dbg !439
  %cusan_isInvalidLeft257 = icmp slt i64 %cusan_accessOff256, 8, !dbg !439
  %cusan_isInvalid258 = or i1 %cusan_isInvalid255, %cusan_isInvalidLeft257, !dbg !439
  %cusan_isInvalidFinal259 = or i1 %cusan_isInvalid258, %cusan_isInvalidPtr233, !dbg !439
  %cusan_isInvalidOrEpoch260 = or i1 %cusan_isInvalidFinal259, %cusan_isEpochInvalidOrPtr244, !dbg !439
  br i1 %cusan_isInvalidOrEpoch260, label %cusan_warn261, label %mem.cont262, !dbg !439, !prof !18

mem.cont262:                                      ; preds = %cusan_warn261, %156
  store i32 %.lcssa11, ptr %cusan_rawPtr235, align 4, !dbg !439, !cusan_instrumented !13
  %162 = sub nsw i32 6, %160, !dbg !439
  %163 = sext i32 %162 to i64, !dbg !439
  %164 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr, i64 0, i64 %163, !dbg !439, !origUse0 !442
  %cusan_origPtrInt51 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !439
  %cusan_gepPtrInt52 = ptrtoint ptr %164 to i64, !dbg !439
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !439
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !439
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !439
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !439
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !439
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !439
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !439
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !439
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !439
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !439
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !439
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !439
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !439
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !439
  %cusan_ptrInt263 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !439
  %cusan_isInvalidPtr264 = icmp uge i64 %cusan_ptrInt263, -9223372036854775808, !dbg !439
  %cusan_rawPtrInt265 = and i64 %cusan_ptrInt263, -1152640029630136321, !dbg !439
  %cusan_rawPtr266 = inttoptr i64 %cusan_rawPtrInt265 to ptr, !dbg !439
  %cusan_isLocalShifted267 = lshr i64 %cusan_ptrInt263, 48, !dbg !439
  %cusan_isLocal268 = and i64 %cusan_isLocalShifted267, 1, !dbg !439
  %cusan_dynOff269 = mul i64 %cusan_isLocal268, 8, !dbg !439
  %cusan_dynOff270 = add i64 %cusan_dynOff269, 41, !dbg !439
  %cusan_ptrEpoch271 = lshr i64 %cusan_ptrInt263, 54, !dbg !439
  %cusan_ptrEpochCast272 = trunc i64 %cusan_ptrEpoch271 to i8, !dbg !439
  %cusan_isEpochInvalid273 = icmp ugt i8 %cusan_ptrEpochCast272, %cusan_epochRem, !dbg !439
  %cusan_isLocali1274 = trunc i64 %cusan_isLocal268 to i1, !dbg !439
  %cusan_isEpochInvalidOrPtr275 = and i1 %cusan_isEpochInvalid273, %cusan_isLocali1274, !dbg !439
  %cusan_tagPart276 = lshr i64 %cusan_ptrInt263, %cusan_dynOff270, !dbg !439
  %cusan_tag277 = and i64 %cusan_tagPart276, 63, !dbg !439
  %cusan_alignMask278 = shl i64 8, %cusan_tag277, !dbg !439
  %cusan_alignMask279 = sub i64 %cusan_alignMask278, 1, !dbg !439
  %cusan_alignMask280 = xor i64 %cusan_alignMask279, -1, !dbg !439
  %cusan_alignedPtrInt281 = and i64 %cusan_rawPtrInt265, %cusan_alignMask280, !dbg !439
  %cusan_alignedPtr282 = inttoptr i64 %cusan_alignedPtrInt281 to ptr, !dbg !439
  %cusan_exactSize283 = load i64, ptr %cusan_alignedPtr282, align 8, !dbg !439
  %cusan_bound284 = add i64 %cusan_rawPtrInt265, 4, !dbg !439
  %cusan_sizeBound285 = add i64 %cusan_alignedPtrInt281, %cusan_exactSize283, !dbg !439
  %cusan_isInvalid286 = icmp ugt i64 %cusan_bound284, %cusan_sizeBound285, !dbg !439
  %cusan_accessOff287 = sub i64 %cusan_rawPtrInt265, %cusan_alignedPtrInt281, !dbg !439
  %cusan_isInvalidLeft288 = icmp slt i64 %cusan_accessOff287, 8, !dbg !439
  %cusan_isInvalid289 = or i1 %cusan_isInvalid286, %cusan_isInvalidLeft288, !dbg !439
  %cusan_isInvalidFinal290 = or i1 %cusan_isInvalid289, %cusan_isInvalidPtr264, !dbg !439
  %cusan_isInvalidOrEpoch291 = or i1 %cusan_isInvalidFinal290, %cusan_isEpochInvalidOrPtr275, !dbg !439
  br i1 %cusan_isInvalidOrEpoch291, label %cusan_warn292, label %mem.cont293, !dbg !439, !prof !18

mem.cont293:                                      ; preds = %cusan_warn292, %mem.cont262
  %165 = load i32, ptr %cusan_rawPtr266, align 4, !dbg !439, !cusan_instrumented !13
  %166 = sub nsw i32 5, %160, !dbg !439
  %167 = sext i32 %166 to i64, !dbg !439
  %168 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr, i64 0, i64 %167, !dbg !439, !origUse0 !442
  %cusan_origPtrInt67 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !439
  %cusan_gepPtrInt68 = ptrtoint ptr %168 to i64, !dbg !439
  %cusan_isLocalShifted69 = lshr i64 %cusan_origPtrInt67, 48, !dbg !439
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !439
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !439
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !439
  %cusan_tagPart73 = lshr i64 %cusan_origPtrInt67, %cusan_dynOff72, !dbg !439
  %cusan_tag74 = and i64 %cusan_tagPart73, 63, !dbg !439
  %cusan_shiftBaseSize75 = add i64 %cusan_tag74, 3, !dbg !439
  %cusan_leastBits76 = xor i64 %cusan_origPtrInt67, %cusan_gepPtrInt68, !dbg !439
  %cusan_isInvalid77 = lshr i64 %cusan_leastBits76, %cusan_shiftBaseSize75, !dbg !439
  %cusan_isInvalidCmp78 = icmp ugt i64 %cusan_isInvalid77, 0, !dbg !439
  %cusan_isInvalidZExt79 = zext i1 %cusan_isInvalidCmp78 to i64, !dbg !439
  %cusan_isInvalidShifted80 = shl i64 %cusan_isInvalidZExt79, 63, !dbg !439
  %cusan_newGEPInt81 = or i64 %cusan_gepPtrInt68, %cusan_isInvalidShifted80, !dbg !439
  %cusan_newGEP82 = inttoptr i64 %cusan_newGEPInt81 to ptr, !dbg !439
  %cusan_ptrInt294 = ptrtoint ptr %cusan_newGEP82 to i64, !dbg !439
  %cusan_isInvalidPtr295 = icmp uge i64 %cusan_ptrInt294, -9223372036854775808, !dbg !439
  %cusan_rawPtrInt296 = and i64 %cusan_ptrInt294, -1152640029630136321, !dbg !439
  %cusan_rawPtr297 = inttoptr i64 %cusan_rawPtrInt296 to ptr, !dbg !439
  %cusan_isLocalShifted298 = lshr i64 %cusan_ptrInt294, 48, !dbg !439
  %cusan_isLocal299 = and i64 %cusan_isLocalShifted298, 1, !dbg !439
  %cusan_dynOff300 = mul i64 %cusan_isLocal299, 8, !dbg !439
  %cusan_dynOff301 = add i64 %cusan_dynOff300, 41, !dbg !439
  %cusan_ptrEpoch302 = lshr i64 %cusan_ptrInt294, 54, !dbg !439
  %cusan_ptrEpochCast303 = trunc i64 %cusan_ptrEpoch302 to i8, !dbg !439
  %cusan_isEpochInvalid304 = icmp ugt i8 %cusan_ptrEpochCast303, %cusan_epochRem, !dbg !439
  %cusan_isLocali1305 = trunc i64 %cusan_isLocal299 to i1, !dbg !439
  %cusan_isEpochInvalidOrPtr306 = and i1 %cusan_isEpochInvalid304, %cusan_isLocali1305, !dbg !439
  %cusan_tagPart307 = lshr i64 %cusan_ptrInt294, %cusan_dynOff301, !dbg !439
  %cusan_tag308 = and i64 %cusan_tagPart307, 63, !dbg !439
  %cusan_alignMask309 = shl i64 8, %cusan_tag308, !dbg !439
  %cusan_alignMask310 = sub i64 %cusan_alignMask309, 1, !dbg !439
  %cusan_alignMask311 = xor i64 %cusan_alignMask310, -1, !dbg !439
  %cusan_alignedPtrInt312 = and i64 %cusan_rawPtrInt296, %cusan_alignMask311, !dbg !439
  %cusan_alignedPtr313 = inttoptr i64 %cusan_alignedPtrInt312 to ptr, !dbg !439
  %cusan_exactSize314 = load i64, ptr %cusan_alignedPtr313, align 8, !dbg !439
  %cusan_bound315 = add i64 %cusan_rawPtrInt296, 4, !dbg !439
  %cusan_sizeBound316 = add i64 %cusan_alignedPtrInt312, %cusan_exactSize314, !dbg !439
  %cusan_isInvalid317 = icmp ugt i64 %cusan_bound315, %cusan_sizeBound316, !dbg !439
  %cusan_accessOff318 = sub i64 %cusan_rawPtrInt296, %cusan_alignedPtrInt312, !dbg !439
  %cusan_isInvalidLeft319 = icmp slt i64 %cusan_accessOff318, 8, !dbg !439
  %cusan_isInvalid320 = or i1 %cusan_isInvalid317, %cusan_isInvalidLeft319, !dbg !439
  %cusan_isInvalidFinal321 = or i1 %cusan_isInvalid320, %cusan_isInvalidPtr295, !dbg !439
  %cusan_isInvalidOrEpoch322 = or i1 %cusan_isInvalidFinal321, %cusan_isEpochInvalidOrPtr306, !dbg !439
  br i1 %cusan_isInvalidOrEpoch322, label %cusan_warn323, label %mem.cont324, !dbg !439, !prof !18

mem.cont324:                                      ; preds = %cusan_warn323, %mem.cont293
  %169 = load i32, ptr %cusan_rawPtr297, align 4, !dbg !439, !cusan_instrumented !13
  %170 = freeze i32 %169, !dbg !439
  %171 = and i32 %140, 260046848, !dbg !439
  %172 = icmp eq i32 %171, 0, !dbg !439
  br i1 %172, label %179, label %173, !dbg !439

173:                                              ; preds = %mem.cont324
  %174 = sub nsw i32 4, %160, !dbg !439
  %175 = sext i32 %174 to i64
  %176 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr, i64 0, i64 %175, !origUse0 !442
  %cusan_origPtrInt83 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !439
  %cusan_gepPtrInt84 = ptrtoint ptr %176 to i64, !dbg !439
  %cusan_isLocalShifted85 = lshr i64 %cusan_origPtrInt83, 48, !dbg !439
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !439
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !439
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !439
  %cusan_tagPart89 = lshr i64 %cusan_origPtrInt83, %cusan_dynOff88, !dbg !439
  %cusan_tag90 = and i64 %cusan_tagPart89, 63, !dbg !439
  %cusan_shiftBaseSize91 = add i64 %cusan_tag90, 3, !dbg !439
  %cusan_leastBits92 = xor i64 %cusan_origPtrInt83, %cusan_gepPtrInt84, !dbg !439
  %cusan_isInvalid93 = lshr i64 %cusan_leastBits92, %cusan_shiftBaseSize91, !dbg !439
  %cusan_isInvalidCmp94 = icmp ugt i64 %cusan_isInvalid93, 0, !dbg !439
  %cusan_isInvalidZExt95 = zext i1 %cusan_isInvalidCmp94 to i64, !dbg !439
  %cusan_isInvalidShifted96 = shl i64 %cusan_isInvalidZExt95, 63, !dbg !439
  %cusan_newGEPInt97 = or i64 %cusan_gepPtrInt84, %cusan_isInvalidShifted96, !dbg !439
  %cusan_newGEP98 = inttoptr i64 %cusan_newGEPInt97 to ptr, !dbg !439
  %cusan_ptrInt325 = ptrtoint ptr %cusan_newGEP98 to i64, !dbg !439
  %cusan_isInvalidPtr326 = icmp uge i64 %cusan_ptrInt325, -9223372036854775808, !dbg !439
  %cusan_rawPtrInt327 = and i64 %cusan_ptrInt325, -1152640029630136321, !dbg !439
  %cusan_rawPtr328 = inttoptr i64 %cusan_rawPtrInt327 to ptr, !dbg !439
  %cusan_isLocalShifted329 = lshr i64 %cusan_ptrInt325, 48, !dbg !439
  %cusan_isLocal330 = and i64 %cusan_isLocalShifted329, 1, !dbg !439
  %cusan_dynOff331 = mul i64 %cusan_isLocal330, 8, !dbg !439
  %cusan_dynOff332 = add i64 %cusan_dynOff331, 41, !dbg !439
  %cusan_ptrEpoch333 = lshr i64 %cusan_ptrInt325, 54, !dbg !439
  %cusan_ptrEpochCast334 = trunc i64 %cusan_ptrEpoch333 to i8, !dbg !439
  %cusan_isEpochInvalid335 = icmp ugt i8 %cusan_ptrEpochCast334, %cusan_epochRem, !dbg !439
  %cusan_isLocali1336 = trunc i64 %cusan_isLocal330 to i1, !dbg !439
  %cusan_isEpochInvalidOrPtr337 = and i1 %cusan_isEpochInvalid335, %cusan_isLocali1336, !dbg !439
  %cusan_tagPart338 = lshr i64 %cusan_ptrInt325, %cusan_dynOff332, !dbg !439
  %cusan_tag339 = and i64 %cusan_tagPart338, 63, !dbg !439
  %cusan_alignMask340 = shl i64 8, %cusan_tag339, !dbg !439
  %cusan_alignMask341 = sub i64 %cusan_alignMask340, 1, !dbg !439
  %cusan_alignMask342 = xor i64 %cusan_alignMask341, -1, !dbg !439
  %cusan_alignedPtrInt343 = and i64 %cusan_rawPtrInt327, %cusan_alignMask342, !dbg !439
  %cusan_alignedPtr344 = inttoptr i64 %cusan_alignedPtrInt343 to ptr, !dbg !439
  %cusan_exactSize345 = load i64, ptr %cusan_alignedPtr344, align 8, !dbg !439
  %cusan_bound346 = add i64 %cusan_rawPtrInt327, 4, !dbg !439
  %cusan_sizeBound347 = add i64 %cusan_alignedPtrInt343, %cusan_exactSize345, !dbg !439
  %cusan_isInvalid348 = icmp ugt i64 %cusan_bound346, %cusan_sizeBound347, !dbg !439
  %cusan_accessOff349 = sub i64 %cusan_rawPtrInt327, %cusan_alignedPtrInt343, !dbg !439
  %cusan_isInvalidLeft350 = icmp slt i64 %cusan_accessOff349, 8, !dbg !439
  %cusan_isInvalid351 = or i1 %cusan_isInvalid348, %cusan_isInvalidLeft350, !dbg !439
  %cusan_isInvalidFinal352 = or i1 %cusan_isInvalid351, %cusan_isInvalidPtr326, !dbg !439
  %cusan_isInvalidOrEpoch353 = or i1 %cusan_isInvalidFinal352, %cusan_isEpochInvalidOrPtr337, !dbg !439
  br i1 %cusan_isInvalidOrEpoch353, label %cusan_warn354, label %mem.cont355, !dbg !439, !prof !18

mem.cont355:                                      ; preds = %cusan_warn354, %173
  %177 = load i32, ptr %cusan_rawPtr328, align 4, !dbg !439, !cusan_instrumented !13
  %178 = tail call i32 @llvm.fshl.i32(i32 %170, i32 %177, i32 %157), !dbg !439
  br label %179, !dbg !439

179:                                              ; preds = %mem.cont355, %mem.cont324
  %180 = phi i32 [ %178, %mem.cont355 ], [ %170, %mem.cont324 ], !dbg !439
  %181 = tail call i32 @llvm.fshl.i32(i32 %165, i32 %170, i32 %157), !dbg !439
  %182 = lshr i32 %181, 30, !dbg !439
  %183 = tail call i32 @llvm.fshl.i32(i32 %181, i32 %180, i32 2), !dbg !439
  %184 = shl i32 %180, 2, !dbg !439
  %185 = lshr i32 %183, 31, !dbg !439
  %186 = add nuw nsw i32 %185, %182, !dbg !439
  %187 = sub nsw i32 0, %186, !dbg !439
  %188 = icmp slt i32 %140, 0, !dbg !439
  %189 = select i1 %188, i32 %187, i32 %186, !dbg !439
  %190 = xor i32 %183, %140, !dbg !439
  %191 = ashr i32 %183, 31, !dbg !439
  %192 = xor i32 %191, %183, !dbg !439
  %193 = xor i32 %191, %184, !dbg !439
  %194 = zext i32 %192 to i64, !dbg !439
  %195 = shl nuw i64 %194, 32, !dbg !439
  %196 = zext i32 %193 to i64, !dbg !439
  %197 = or disjoint i64 %195, %196, !dbg !439
  %198 = sitofp i64 %197 to double, !dbg !439
  %199 = fmul double %198, 0x3BF921FB54442D19, !dbg !439
  %200 = fptrunc double %199 to float, !dbg !439
  %201 = fneg float %200, !dbg !439
  %202 = icmp slt i32 %190, 0, !dbg !439
  %203 = select i1 %202, float %201, float %200, !dbg !439
  br label %204, !dbg !439

204:                                              ; preds = %179, %137, %122
  %205 = phi i32 [ %128, %122 ], [ 0, %137 ], [ %189, %179 ], !dbg !439
  %206 = phi float [ %132, %122 ], [ %138, %137 ], [ %203, %179 ], !dbg !439
  %207 = add i32 %205, 1, !dbg !439
  %208 = tail call float @llvm.nvvm.mul.rn.f(float %206, float %206) #14, !dbg !439
  %209 = and i32 %205, 1, !dbg !439
  %210 = icmp eq i32 %209, 0, !dbg !439
  %211 = select i1 %210, float 1.000000e+00, float %206, !dbg !439
  %212 = tail call float @llvm.fma.f32(float %208, float %211, float 0.000000e+00), !dbg !439
  %213 = tail call float @llvm.fma.f32(float %208, float 0x3EF9758000000000, float 0xBF56C0FDA0000000), !dbg !439
  %214 = select i1 %210, float %213, float 0xBF29A82A60000000, !dbg !439
  %215 = select i1 %210, float 0x3FA5555760000000, float 0x3F8110BC80000000, !dbg !439
  %216 = tail call float @llvm.fma.f32(float %214, float %208, float %215), !dbg !439
  %217 = select i1 %210, float 0xBFDFFFFFE0000000, float 0xBFC5555500000000, !dbg !439
  %218 = tail call float @llvm.fma.f32(float %216, float %208, float %217), !dbg !439
  %219 = tail call float @llvm.fma.f32(float %218, float %212, float %211), !dbg !439
  %220 = and i32 %207, 2, !dbg !439
  %221 = icmp eq i32 %220, 0, !dbg !439
  %222 = fsub float 0.000000e+00, %219, !dbg !439
  %223 = select i1 %221, float %219, float %222, !dbg !439
  store volatile i64 0, ptr %16, align 8, !dbg !439
  call void @llvm.lifetime.end.p0(i64 28, ptr nonnull %16), !dbg !439, !origUse1 !442
  call void @llvm.lifetime.start.p0(i64 28, ptr nonnull %17), !dbg !446, !origUse1 !449
  br i1 %134, label %293, label %224, !dbg !446

224:                                              ; preds = %204
  %225 = fcmp oeq float %133, 0x7FF0000000000000, !dbg !446
  br i1 %225, label %226, label %228, !dbg !446

226:                                              ; preds = %224
  %227 = tail call float @llvm.nvvm.mul.rn.f(float %126, float 0.000000e+00) #14, !dbg !446
  br label %293, !dbg !446

228:                                              ; preds = %224
  %229 = bitcast float %126 to i32, !dbg !446
  %230 = shl i32 %229, 8, !dbg !446
  %231 = or i32 %230, -2147483648, !dbg !446
  br label %232, !dbg !446

232:                                              ; preds = %mem.cont393, %228
  %233 = phi i32 [ 0, %228 ], [ %243, %mem.cont393 ]
  %234 = phi i32 [ 0, %228 ], [ %241, %mem.cont393 ]
  %235 = zext nneg i32 %233 to i64, !dbg !446
  %236 = getelementptr inbounds nuw [6 x i32], ptr addrspace(1) @__cudart_i2opi_f, i64 0, i64 %235, !dbg !446
  %cusan_lowerV356 = ptrtoint ptr addrspace(1) %236 to i64, !dbg !446
  %237 = add i64 %cusan_lowerV356, 4, !dbg !446
  %cusan_isInvalidRight357 = icmp ugt i64 %237, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_i2opi_f to ptr) to i64), i64 24), !dbg !446
  %cusan_accessOff358 = sub i64 %cusan_lowerV356, ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_i2opi_f to ptr) to i64), !dbg !446
  %cusan_isInvalidLeft359 = icmp slt i64 %cusan_accessOff358, 0, !dbg !446
  %cusan_isInvalid360 = or i1 %cusan_isInvalidRight357, %cusan_isInvalidLeft359, !dbg !446
  br i1 %cusan_isInvalid360, label %cusan_warn361, label %mem.cont362, !dbg !446, !prof !18

mem.cont362:                                      ; preds = %cusan_warn361, %232
  %238 = load i32, ptr addrspace(1) %236, align 4, !dbg !446
  %239 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 %238, i32 %231, i32 %234) #15, !dbg !446, !srcloc !443
  %240 = extractvalue { i32, i32 } %239, 0, !dbg !446
  %241 = extractvalue { i32, i32 } %239, 1, !dbg !446
  %242 = getelementptr inbounds nuw [7 x i32], ptr %cusan_allocaTaggedShiftedPtr17, i64 0, i64 %235, !dbg !446, !origUse0 !449
  %cusan_origPtrInt99 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr17 to i64, !dbg !446
  %cusan_gepPtrInt100 = ptrtoint ptr %242 to i64, !dbg !446
  %cusan_isLocalShifted101 = lshr i64 %cusan_origPtrInt99, 48, !dbg !446
  %cusan_isLocal102 = and i64 %cusan_isLocalShifted101, 1, !dbg !446
  %cusan_dynOff103 = mul i64 %cusan_isLocal102, 8, !dbg !446
  %cusan_dynOff104 = add i64 %cusan_dynOff103, 41, !dbg !446
  %cusan_tagPart105 = lshr i64 %cusan_origPtrInt99, %cusan_dynOff104, !dbg !446
  %cusan_tag106 = and i64 %cusan_tagPart105, 63, !dbg !446
  %cusan_shiftBaseSize107 = add i64 %cusan_tag106, 3, !dbg !446
  %cusan_leastBits108 = xor i64 %cusan_origPtrInt99, %cusan_gepPtrInt100, !dbg !446
  %cusan_isInvalid109 = lshr i64 %cusan_leastBits108, %cusan_shiftBaseSize107, !dbg !446
  %cusan_isInvalidCmp110 = icmp ugt i64 %cusan_isInvalid109, 0, !dbg !446
  %cusan_isInvalidZExt111 = zext i1 %cusan_isInvalidCmp110 to i64, !dbg !446
  %cusan_isInvalidShifted112 = shl i64 %cusan_isInvalidZExt111, 63, !dbg !446
  %cusan_newGEPInt113 = or i64 %cusan_gepPtrInt100, %cusan_isInvalidShifted112, !dbg !446
  %cusan_newGEP114 = inttoptr i64 %cusan_newGEPInt113 to ptr, !dbg !446
  %cusan_ptrInt363 = ptrtoint ptr %cusan_newGEP114 to i64, !dbg !446
  %cusan_isInvalidPtr364 = icmp uge i64 %cusan_ptrInt363, -9223372036854775808, !dbg !446
  %cusan_rawPtrInt365 = and i64 %cusan_ptrInt363, -1152640029630136321, !dbg !446
  %cusan_rawPtr366 = inttoptr i64 %cusan_rawPtrInt365 to ptr, !dbg !446
  %cusan_isLocalShifted367 = lshr i64 %cusan_ptrInt363, 48, !dbg !446
  %cusan_isLocal368 = and i64 %cusan_isLocalShifted367, 1, !dbg !446
  %cusan_dynOff369 = mul i64 %cusan_isLocal368, 8, !dbg !446
  %cusan_dynOff370 = add i64 %cusan_dynOff369, 41, !dbg !446
  %cusan_ptrEpoch371 = lshr i64 %cusan_ptrInt363, 54, !dbg !446
  %cusan_ptrEpochCast372 = trunc i64 %cusan_ptrEpoch371 to i8, !dbg !446
  %cusan_isEpochInvalid373 = icmp ugt i8 %cusan_ptrEpochCast372, %cusan_epochRem, !dbg !446
  %cusan_isLocali1374 = trunc i64 %cusan_isLocal368 to i1, !dbg !446
  %cusan_isEpochInvalidOrPtr375 = and i1 %cusan_isEpochInvalid373, %cusan_isLocali1374, !dbg !446
  %cusan_tagPart376 = lshr i64 %cusan_ptrInt363, %cusan_dynOff370, !dbg !446
  %cusan_tag377 = and i64 %cusan_tagPart376, 63, !dbg !446
  %cusan_alignMask378 = shl i64 8, %cusan_tag377, !dbg !446
  %cusan_alignMask379 = sub i64 %cusan_alignMask378, 1, !dbg !446
  %cusan_alignMask380 = xor i64 %cusan_alignMask379, -1, !dbg !446
  %cusan_alignedPtrInt381 = and i64 %cusan_rawPtrInt365, %cusan_alignMask380, !dbg !446
  %cusan_alignedPtr382 = inttoptr i64 %cusan_alignedPtrInt381 to ptr, !dbg !446
  %cusan_exactSize383 = load i64, ptr %cusan_alignedPtr382, align 8, !dbg !446
  %cusan_bound384 = add i64 %cusan_rawPtrInt365, 4, !dbg !446
  %cusan_sizeBound385 = add i64 %cusan_alignedPtrInt381, %cusan_exactSize383, !dbg !446
  %cusan_isInvalid386 = icmp ugt i64 %cusan_bound384, %cusan_sizeBound385, !dbg !446
  %cusan_accessOff387 = sub i64 %cusan_rawPtrInt365, %cusan_alignedPtrInt381, !dbg !446
  %cusan_isInvalidLeft388 = icmp slt i64 %cusan_accessOff387, 8, !dbg !446
  %cusan_isInvalid389 = or i1 %cusan_isInvalid386, %cusan_isInvalidLeft388, !dbg !446
  %cusan_isInvalidFinal390 = or i1 %cusan_isInvalid389, %cusan_isInvalidPtr364, !dbg !446
  %cusan_isInvalidOrEpoch391 = or i1 %cusan_isInvalidFinal390, %cusan_isEpochInvalidOrPtr375, !dbg !446
  br i1 %cusan_isInvalidOrEpoch391, label %cusan_warn392, label %mem.cont393, !dbg !446, !prof !18

mem.cont393:                                      ; preds = %cusan_warn392, %mem.cont362
  store i32 %240, ptr %cusan_rawPtr366, align 4, !dbg !446, !cusan_instrumented !13
  %243 = add nuw nsw i32 %233, 1, !dbg !446
  %244 = icmp eq i32 %243, 6, !dbg !446
  br i1 %244, label %245, label %232, !dbg !446, !llvm.loop !450

245:                                              ; preds = %mem.cont393
  %.lcssa = phi i32 [ %241, %mem.cont393 ], !dbg !446
  %246 = lshr i32 %229, 23, !dbg !446
  %247 = and i32 %246, 224, !dbg !446
  %248 = add nsw i32 %247, -128, !dbg !446
  %249 = lshr exact i32 %248, 5, !dbg !446
  %250 = getelementptr inbounds nuw i8, ptr %cusan_allocaTaggedShiftedPtr17, i64 24, !dbg !446, !origUse0 !449
  %cusan_origPtrInt115 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr17 to i64, !dbg !446
  %cusan_gepPtrInt116 = ptrtoint ptr %250 to i64, !dbg !446
  %cusan_isLocalShifted117 = lshr i64 %cusan_origPtrInt115, 48, !dbg !446
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !446
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !446
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !446
  %cusan_tagPart121 = lshr i64 %cusan_origPtrInt115, %cusan_dynOff120, !dbg !446
  %cusan_tag122 = and i64 %cusan_tagPart121, 63, !dbg !446
  %cusan_shiftBaseSize123 = add i64 %cusan_tag122, 3, !dbg !446
  %cusan_leastBits124 = xor i64 %cusan_origPtrInt115, %cusan_gepPtrInt116, !dbg !446
  %cusan_isInvalid125 = lshr i64 %cusan_leastBits124, %cusan_shiftBaseSize123, !dbg !446
  %cusan_isInvalidCmp126 = icmp ugt i64 %cusan_isInvalid125, 0, !dbg !446
  %cusan_isInvalidZExt127 = zext i1 %cusan_isInvalidCmp126 to i64, !dbg !446
  %cusan_isInvalidShifted128 = shl i64 %cusan_isInvalidZExt127, 63, !dbg !446
  %cusan_newGEPInt129 = or i64 %cusan_gepPtrInt116, %cusan_isInvalidShifted128, !dbg !446
  %cusan_newGEP130 = inttoptr i64 %cusan_newGEPInt129 to ptr, !dbg !446
  %cusan_ptrInt394 = ptrtoint ptr %cusan_newGEP130 to i64, !dbg !446
  %cusan_isInvalidPtr395 = icmp uge i64 %cusan_ptrInt394, -9223372036854775808, !dbg !446
  %cusan_rawPtrInt396 = and i64 %cusan_ptrInt394, -1152640029630136321, !dbg !446
  %cusan_rawPtr397 = inttoptr i64 %cusan_rawPtrInt396 to ptr, !dbg !446
  %cusan_isLocalShifted398 = lshr i64 %cusan_ptrInt394, 48, !dbg !446
  %cusan_isLocal399 = and i64 %cusan_isLocalShifted398, 1, !dbg !446
  %cusan_dynOff400 = mul i64 %cusan_isLocal399, 8, !dbg !446
  %cusan_dynOff401 = add i64 %cusan_dynOff400, 41, !dbg !446
  %cusan_ptrEpoch402 = lshr i64 %cusan_ptrInt394, 54, !dbg !446
  %cusan_ptrEpochCast403 = trunc i64 %cusan_ptrEpoch402 to i8, !dbg !446
  %cusan_isEpochInvalid404 = icmp ugt i8 %cusan_ptrEpochCast403, %cusan_epochRem, !dbg !446
  %cusan_isLocali1405 = trunc i64 %cusan_isLocal399 to i1, !dbg !446
  %cusan_isEpochInvalidOrPtr406 = and i1 %cusan_isEpochInvalid404, %cusan_isLocali1405, !dbg !446
  %cusan_tagPart407 = lshr i64 %cusan_ptrInt394, %cusan_dynOff401, !dbg !446
  %cusan_tag408 = and i64 %cusan_tagPart407, 63, !dbg !446
  %cusan_alignMask409 = shl i64 8, %cusan_tag408, !dbg !446
  %cusan_alignMask410 = sub i64 %cusan_alignMask409, 1, !dbg !446
  %cusan_alignMask411 = xor i64 %cusan_alignMask410, -1, !dbg !446
  %cusan_alignedPtrInt412 = and i64 %cusan_rawPtrInt396, %cusan_alignMask411, !dbg !446
  %cusan_alignedPtr413 = inttoptr i64 %cusan_alignedPtrInt412 to ptr, !dbg !446
  %cusan_exactSize414 = load i64, ptr %cusan_alignedPtr413, align 8, !dbg !446
  %cusan_bound415 = add i64 %cusan_rawPtrInt396, 4, !dbg !446
  %cusan_sizeBound416 = add i64 %cusan_alignedPtrInt412, %cusan_exactSize414, !dbg !446
  %cusan_isInvalid417 = icmp ugt i64 %cusan_bound415, %cusan_sizeBound416, !dbg !446
  %cusan_accessOff418 = sub i64 %cusan_rawPtrInt396, %cusan_alignedPtrInt412, !dbg !446
  %cusan_isInvalidLeft419 = icmp slt i64 %cusan_accessOff418, 8, !dbg !446
  %cusan_isInvalid420 = or i1 %cusan_isInvalid417, %cusan_isInvalidLeft419, !dbg !446
  %cusan_isInvalidFinal421 = or i1 %cusan_isInvalid420, %cusan_isInvalidPtr395, !dbg !446
  %cusan_isInvalidOrEpoch422 = or i1 %cusan_isInvalidFinal421, %cusan_isEpochInvalidOrPtr406, !dbg !446
  br i1 %cusan_isInvalidOrEpoch422, label %cusan_warn423, label %mem.cont424, !dbg !446, !prof !18

mem.cont424:                                      ; preds = %cusan_warn423, %245
  store i32 %.lcssa, ptr %cusan_rawPtr397, align 4, !dbg !446, !cusan_instrumented !13
  %251 = sub nsw i32 6, %249, !dbg !446
  %252 = sext i32 %251 to i64, !dbg !446
  %253 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr17, i64 0, i64 %252, !dbg !446, !origUse0 !449
  %cusan_origPtrInt131 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr17 to i64, !dbg !446
  %cusan_gepPtrInt132 = ptrtoint ptr %253 to i64, !dbg !446
  %cusan_isLocalShifted133 = lshr i64 %cusan_origPtrInt131, 48, !dbg !446
  %cusan_isLocal134 = and i64 %cusan_isLocalShifted133, 1, !dbg !446
  %cusan_dynOff135 = mul i64 %cusan_isLocal134, 8, !dbg !446
  %cusan_dynOff136 = add i64 %cusan_dynOff135, 41, !dbg !446
  %cusan_tagPart137 = lshr i64 %cusan_origPtrInt131, %cusan_dynOff136, !dbg !446
  %cusan_tag138 = and i64 %cusan_tagPart137, 63, !dbg !446
  %cusan_shiftBaseSize139 = add i64 %cusan_tag138, 3, !dbg !446
  %cusan_leastBits140 = xor i64 %cusan_origPtrInt131, %cusan_gepPtrInt132, !dbg !446
  %cusan_isInvalid141 = lshr i64 %cusan_leastBits140, %cusan_shiftBaseSize139, !dbg !446
  %cusan_isInvalidCmp142 = icmp ugt i64 %cusan_isInvalid141, 0, !dbg !446
  %cusan_isInvalidZExt143 = zext i1 %cusan_isInvalidCmp142 to i64, !dbg !446
  %cusan_isInvalidShifted144 = shl i64 %cusan_isInvalidZExt143, 63, !dbg !446
  %cusan_newGEPInt145 = or i64 %cusan_gepPtrInt132, %cusan_isInvalidShifted144, !dbg !446
  %cusan_newGEP146 = inttoptr i64 %cusan_newGEPInt145 to ptr, !dbg !446
  %cusan_ptrInt425 = ptrtoint ptr %cusan_newGEP146 to i64, !dbg !446
  %cusan_isInvalidPtr426 = icmp uge i64 %cusan_ptrInt425, -9223372036854775808, !dbg !446
  %cusan_rawPtrInt427 = and i64 %cusan_ptrInt425, -1152640029630136321, !dbg !446
  %cusan_rawPtr428 = inttoptr i64 %cusan_rawPtrInt427 to ptr, !dbg !446
  %cusan_isLocalShifted429 = lshr i64 %cusan_ptrInt425, 48, !dbg !446
  %cusan_isLocal430 = and i64 %cusan_isLocalShifted429, 1, !dbg !446
  %cusan_dynOff431 = mul i64 %cusan_isLocal430, 8, !dbg !446
  %cusan_dynOff432 = add i64 %cusan_dynOff431, 41, !dbg !446
  %cusan_ptrEpoch433 = lshr i64 %cusan_ptrInt425, 54, !dbg !446
  %cusan_ptrEpochCast434 = trunc i64 %cusan_ptrEpoch433 to i8, !dbg !446
  %cusan_isEpochInvalid435 = icmp ugt i8 %cusan_ptrEpochCast434, %cusan_epochRem, !dbg !446
  %cusan_isLocali1436 = trunc i64 %cusan_isLocal430 to i1, !dbg !446
  %cusan_isEpochInvalidOrPtr437 = and i1 %cusan_isEpochInvalid435, %cusan_isLocali1436, !dbg !446
  %cusan_tagPart438 = lshr i64 %cusan_ptrInt425, %cusan_dynOff432, !dbg !446
  %cusan_tag439 = and i64 %cusan_tagPart438, 63, !dbg !446
  %cusan_alignMask440 = shl i64 8, %cusan_tag439, !dbg !446
  %cusan_alignMask441 = sub i64 %cusan_alignMask440, 1, !dbg !446
  %cusan_alignMask442 = xor i64 %cusan_alignMask441, -1, !dbg !446
  %cusan_alignedPtrInt443 = and i64 %cusan_rawPtrInt427, %cusan_alignMask442, !dbg !446
  %cusan_alignedPtr444 = inttoptr i64 %cusan_alignedPtrInt443 to ptr, !dbg !446
  %cusan_exactSize445 = load i64, ptr %cusan_alignedPtr444, align 8, !dbg !446
  %cusan_bound446 = add i64 %cusan_rawPtrInt427, 4, !dbg !446
  %cusan_sizeBound447 = add i64 %cusan_alignedPtrInt443, %cusan_exactSize445, !dbg !446
  %cusan_isInvalid448 = icmp ugt i64 %cusan_bound446, %cusan_sizeBound447, !dbg !446
  %cusan_accessOff449 = sub i64 %cusan_rawPtrInt427, %cusan_alignedPtrInt443, !dbg !446
  %cusan_isInvalidLeft450 = icmp slt i64 %cusan_accessOff449, 8, !dbg !446
  %cusan_isInvalid451 = or i1 %cusan_isInvalid448, %cusan_isInvalidLeft450, !dbg !446
  %cusan_isInvalidFinal452 = or i1 %cusan_isInvalid451, %cusan_isInvalidPtr426, !dbg !446
  %cusan_isInvalidOrEpoch453 = or i1 %cusan_isInvalidFinal452, %cusan_isEpochInvalidOrPtr437, !dbg !446
  br i1 %cusan_isInvalidOrEpoch453, label %cusan_warn454, label %mem.cont455, !dbg !446, !prof !18

mem.cont455:                                      ; preds = %cusan_warn454, %mem.cont424
  %254 = load i32, ptr %cusan_rawPtr428, align 4, !dbg !446, !cusan_instrumented !13
  %255 = sub nsw i32 5, %249, !dbg !446
  %256 = sext i32 %255 to i64, !dbg !446
  %257 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr17, i64 0, i64 %256, !dbg !446, !origUse0 !449
  %cusan_origPtrInt147 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr17 to i64, !dbg !446
  %cusan_gepPtrInt148 = ptrtoint ptr %257 to i64, !dbg !446
  %cusan_isLocalShifted149 = lshr i64 %cusan_origPtrInt147, 48, !dbg !446
  %cusan_isLocal150 = and i64 %cusan_isLocalShifted149, 1, !dbg !446
  %cusan_dynOff151 = mul i64 %cusan_isLocal150, 8, !dbg !446
  %cusan_dynOff152 = add i64 %cusan_dynOff151, 41, !dbg !446
  %cusan_tagPart153 = lshr i64 %cusan_origPtrInt147, %cusan_dynOff152, !dbg !446
  %cusan_tag154 = and i64 %cusan_tagPart153, 63, !dbg !446
  %cusan_shiftBaseSize155 = add i64 %cusan_tag154, 3, !dbg !446
  %cusan_leastBits156 = xor i64 %cusan_origPtrInt147, %cusan_gepPtrInt148, !dbg !446
  %cusan_isInvalid157 = lshr i64 %cusan_leastBits156, %cusan_shiftBaseSize155, !dbg !446
  %cusan_isInvalidCmp158 = icmp ugt i64 %cusan_isInvalid157, 0, !dbg !446
  %cusan_isInvalidZExt159 = zext i1 %cusan_isInvalidCmp158 to i64, !dbg !446
  %cusan_isInvalidShifted160 = shl i64 %cusan_isInvalidZExt159, 63, !dbg !446
  %cusan_newGEPInt161 = or i64 %cusan_gepPtrInt148, %cusan_isInvalidShifted160, !dbg !446
  %cusan_newGEP162 = inttoptr i64 %cusan_newGEPInt161 to ptr, !dbg !446
  %cusan_ptrInt456 = ptrtoint ptr %cusan_newGEP162 to i64, !dbg !446
  %cusan_isInvalidPtr457 = icmp uge i64 %cusan_ptrInt456, -9223372036854775808, !dbg !446
  %cusan_rawPtrInt458 = and i64 %cusan_ptrInt456, -1152640029630136321, !dbg !446
  %cusan_rawPtr459 = inttoptr i64 %cusan_rawPtrInt458 to ptr, !dbg !446
  %cusan_isLocalShifted460 = lshr i64 %cusan_ptrInt456, 48, !dbg !446
  %cusan_isLocal461 = and i64 %cusan_isLocalShifted460, 1, !dbg !446
  %cusan_dynOff462 = mul i64 %cusan_isLocal461, 8, !dbg !446
  %cusan_dynOff463 = add i64 %cusan_dynOff462, 41, !dbg !446
  %cusan_ptrEpoch464 = lshr i64 %cusan_ptrInt456, 54, !dbg !446
  %cusan_ptrEpochCast465 = trunc i64 %cusan_ptrEpoch464 to i8, !dbg !446
  %cusan_isEpochInvalid466 = icmp ugt i8 %cusan_ptrEpochCast465, %cusan_epochRem, !dbg !446
  %cusan_isLocali1467 = trunc i64 %cusan_isLocal461 to i1, !dbg !446
  %cusan_isEpochInvalidOrPtr468 = and i1 %cusan_isEpochInvalid466, %cusan_isLocali1467, !dbg !446
  %cusan_tagPart469 = lshr i64 %cusan_ptrInt456, %cusan_dynOff463, !dbg !446
  %cusan_tag470 = and i64 %cusan_tagPart469, 63, !dbg !446
  %cusan_alignMask471 = shl i64 8, %cusan_tag470, !dbg !446
  %cusan_alignMask472 = sub i64 %cusan_alignMask471, 1, !dbg !446
  %cusan_alignMask473 = xor i64 %cusan_alignMask472, -1, !dbg !446
  %cusan_alignedPtrInt474 = and i64 %cusan_rawPtrInt458, %cusan_alignMask473, !dbg !446
  %cusan_alignedPtr475 = inttoptr i64 %cusan_alignedPtrInt474 to ptr, !dbg !446
  %cusan_exactSize476 = load i64, ptr %cusan_alignedPtr475, align 8, !dbg !446
  %cusan_bound477 = add i64 %cusan_rawPtrInt458, 4, !dbg !446
  %cusan_sizeBound478 = add i64 %cusan_alignedPtrInt474, %cusan_exactSize476, !dbg !446
  %cusan_isInvalid479 = icmp ugt i64 %cusan_bound477, %cusan_sizeBound478, !dbg !446
  %cusan_accessOff480 = sub i64 %cusan_rawPtrInt458, %cusan_alignedPtrInt474, !dbg !446
  %cusan_isInvalidLeft481 = icmp slt i64 %cusan_accessOff480, 8, !dbg !446
  %cusan_isInvalid482 = or i1 %cusan_isInvalid479, %cusan_isInvalidLeft481, !dbg !446
  %cusan_isInvalidFinal483 = or i1 %cusan_isInvalid482, %cusan_isInvalidPtr457, !dbg !446
  %cusan_isInvalidOrEpoch484 = or i1 %cusan_isInvalidFinal483, %cusan_isEpochInvalidOrPtr468, !dbg !446
  br i1 %cusan_isInvalidOrEpoch484, label %cusan_warn485, label %mem.cont486, !dbg !446, !prof !18

mem.cont486:                                      ; preds = %cusan_warn485, %mem.cont455
  %258 = load i32, ptr %cusan_rawPtr459, align 4, !dbg !446, !cusan_instrumented !13
  %259 = freeze i32 %258, !dbg !446
  %260 = and i32 %229, 260046848, !dbg !446
  %261 = icmp eq i32 %260, 0, !dbg !446
  br i1 %261, label %268, label %262, !dbg !446

262:                                              ; preds = %mem.cont486
  %263 = sub nsw i32 4, %249, !dbg !446
  %264 = sext i32 %263 to i64
  %265 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr17, i64 0, i64 %264, !origUse0 !449
  %cusan_origPtrInt163 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr17 to i64, !dbg !446
  %cusan_gepPtrInt164 = ptrtoint ptr %265 to i64, !dbg !446
  %cusan_isLocalShifted165 = lshr i64 %cusan_origPtrInt163, 48, !dbg !446
  %cusan_isLocal166 = and i64 %cusan_isLocalShifted165, 1, !dbg !446
  %cusan_dynOff167 = mul i64 %cusan_isLocal166, 8, !dbg !446
  %cusan_dynOff168 = add i64 %cusan_dynOff167, 41, !dbg !446
  %cusan_tagPart169 = lshr i64 %cusan_origPtrInt163, %cusan_dynOff168, !dbg !446
  %cusan_tag170 = and i64 %cusan_tagPart169, 63, !dbg !446
  %cusan_shiftBaseSize171 = add i64 %cusan_tag170, 3, !dbg !446
  %cusan_leastBits172 = xor i64 %cusan_origPtrInt163, %cusan_gepPtrInt164, !dbg !446
  %cusan_isInvalid173 = lshr i64 %cusan_leastBits172, %cusan_shiftBaseSize171, !dbg !446
  %cusan_isInvalidCmp174 = icmp ugt i64 %cusan_isInvalid173, 0, !dbg !446
  %cusan_isInvalidZExt175 = zext i1 %cusan_isInvalidCmp174 to i64, !dbg !446
  %cusan_isInvalidShifted176 = shl i64 %cusan_isInvalidZExt175, 63, !dbg !446
  %cusan_newGEPInt177 = or i64 %cusan_gepPtrInt164, %cusan_isInvalidShifted176, !dbg !446
  %cusan_newGEP178 = inttoptr i64 %cusan_newGEPInt177 to ptr, !dbg !446
  %cusan_ptrInt487 = ptrtoint ptr %cusan_newGEP178 to i64, !dbg !446
  %cusan_isInvalidPtr488 = icmp uge i64 %cusan_ptrInt487, -9223372036854775808, !dbg !446
  %cusan_rawPtrInt489 = and i64 %cusan_ptrInt487, -1152640029630136321, !dbg !446
  %cusan_rawPtr490 = inttoptr i64 %cusan_rawPtrInt489 to ptr, !dbg !446
  %cusan_isLocalShifted491 = lshr i64 %cusan_ptrInt487, 48, !dbg !446
  %cusan_isLocal492 = and i64 %cusan_isLocalShifted491, 1, !dbg !446
  %cusan_dynOff493 = mul i64 %cusan_isLocal492, 8, !dbg !446
  %cusan_dynOff494 = add i64 %cusan_dynOff493, 41, !dbg !446
  %cusan_ptrEpoch495 = lshr i64 %cusan_ptrInt487, 54, !dbg !446
  %cusan_ptrEpochCast496 = trunc i64 %cusan_ptrEpoch495 to i8, !dbg !446
  %cusan_isEpochInvalid497 = icmp ugt i8 %cusan_ptrEpochCast496, %cusan_epochRem, !dbg !446
  %cusan_isLocali1498 = trunc i64 %cusan_isLocal492 to i1, !dbg !446
  %cusan_isEpochInvalidOrPtr499 = and i1 %cusan_isEpochInvalid497, %cusan_isLocali1498, !dbg !446
  %cusan_tagPart500 = lshr i64 %cusan_ptrInt487, %cusan_dynOff494, !dbg !446
  %cusan_tag501 = and i64 %cusan_tagPart500, 63, !dbg !446
  %cusan_alignMask502 = shl i64 8, %cusan_tag501, !dbg !446
  %cusan_alignMask503 = sub i64 %cusan_alignMask502, 1, !dbg !446
  %cusan_alignMask504 = xor i64 %cusan_alignMask503, -1, !dbg !446
  %cusan_alignedPtrInt505 = and i64 %cusan_rawPtrInt489, %cusan_alignMask504, !dbg !446
  %cusan_alignedPtr506 = inttoptr i64 %cusan_alignedPtrInt505 to ptr, !dbg !446
  %cusan_exactSize507 = load i64, ptr %cusan_alignedPtr506, align 8, !dbg !446
  %cusan_bound508 = add i64 %cusan_rawPtrInt489, 4, !dbg !446
  %cusan_sizeBound509 = add i64 %cusan_alignedPtrInt505, %cusan_exactSize507, !dbg !446
  %cusan_isInvalid510 = icmp ugt i64 %cusan_bound508, %cusan_sizeBound509, !dbg !446
  %cusan_accessOff511 = sub i64 %cusan_rawPtrInt489, %cusan_alignedPtrInt505, !dbg !446
  %cusan_isInvalidLeft512 = icmp slt i64 %cusan_accessOff511, 8, !dbg !446
  %cusan_isInvalid513 = or i1 %cusan_isInvalid510, %cusan_isInvalidLeft512, !dbg !446
  %cusan_isInvalidFinal514 = or i1 %cusan_isInvalid513, %cusan_isInvalidPtr488, !dbg !446
  %cusan_isInvalidOrEpoch515 = or i1 %cusan_isInvalidFinal514, %cusan_isEpochInvalidOrPtr499, !dbg !446
  br i1 %cusan_isInvalidOrEpoch515, label %cusan_warn516, label %mem.cont517, !dbg !446, !prof !18

mem.cont517:                                      ; preds = %cusan_warn516, %262
  %266 = load i32, ptr %cusan_rawPtr490, align 4, !dbg !446, !cusan_instrumented !13
  %267 = tail call i32 @llvm.fshl.i32(i32 %259, i32 %266, i32 %246), !dbg !446
  br label %268, !dbg !446

268:                                              ; preds = %mem.cont517, %mem.cont486
  %269 = phi i32 [ %267, %mem.cont517 ], [ %259, %mem.cont486 ], !dbg !446
  %270 = tail call i32 @llvm.fshl.i32(i32 %254, i32 %259, i32 %246), !dbg !446
  %271 = lshr i32 %270, 30, !dbg !446
  %272 = tail call i32 @llvm.fshl.i32(i32 %270, i32 %269, i32 2), !dbg !446
  %273 = shl i32 %269, 2, !dbg !446
  %274 = lshr i32 %272, 31, !dbg !446
  %275 = add nuw nsw i32 %274, %271, !dbg !446
  %276 = sub nsw i32 0, %275, !dbg !446
  %277 = icmp slt i32 %229, 0, !dbg !446
  %278 = select i1 %277, i32 %276, i32 %275, !dbg !446
  %279 = xor i32 %272, %229, !dbg !446
  %280 = ashr i32 %272, 31, !dbg !446
  %281 = xor i32 %280, %272, !dbg !446
  %282 = xor i32 %280, %273, !dbg !446
  %283 = zext i32 %281 to i64, !dbg !446
  %284 = shl nuw i64 %283, 32, !dbg !446
  %285 = zext i32 %282 to i64, !dbg !446
  %286 = or disjoint i64 %284, %285, !dbg !446
  %287 = sitofp i64 %286 to double, !dbg !446
  %288 = fmul double %287, 0x3BF921FB54442D19, !dbg !446
  %289 = fptrunc double %288 to float, !dbg !446
  %290 = fneg float %289, !dbg !446
  %291 = icmp slt i32 %279, 0, !dbg !446
  %292 = select i1 %291, float %290, float %289, !dbg !446
  br label %293, !dbg !446

293:                                              ; preds = %268, %226, %204
  %294 = phi i32 [ %128, %204 ], [ 0, %226 ], [ %278, %268 ], !dbg !446
  %295 = phi float [ %132, %204 ], [ %227, %226 ], [ %292, %268 ], !dbg !446
  %296 = tail call float @llvm.nvvm.mul.rn.f(float %295, float %295) #14, !dbg !446
  %297 = and i32 %294, 1, !dbg !446
  %298 = icmp eq i32 %297, 0, !dbg !446
  %299 = select i1 %298, float %295, float 1.000000e+00, !dbg !446
  %300 = tail call float @llvm.fma.f32(float %296, float %299, float 0.000000e+00), !dbg !446
  %301 = tail call float @llvm.fma.f32(float %296, float 0x3EF9758000000000, float 0xBF56C0FDA0000000), !dbg !446
  %302 = select i1 %298, float 0xBF29A82A60000000, float %301, !dbg !446
  %303 = select i1 %298, float 0x3F8110BC80000000, float 0x3FA5555760000000, !dbg !446
  %304 = tail call float @llvm.fma.f32(float %302, float %296, float %303), !dbg !446
  %305 = select i1 %298, float 0xBFC5555500000000, float 0xBFDFFFFFE0000000, !dbg !446
  %306 = tail call float @llvm.fma.f32(float %304, float %296, float %305), !dbg !446
  %307 = tail call float @llvm.fma.f32(float %306, float %300, float %299), !dbg !446
  %308 = and i32 %294, 2, !dbg !446
  %309 = icmp eq i32 %308, 0, !dbg !446
  %310 = fsub float 0.000000e+00, %307, !dbg !446
  %311 = select i1 %309, float %307, float %310, !dbg !446
  store volatile i64 0, ptr %17, align 8, !dbg !446
  call void @llvm.lifetime.end.p0(i64 28, ptr nonnull %17), !dbg !446, !origUse1 !449
  %312 = fmul contract float %35, %223, !dbg !451
  %313 = fmul contract float %36, %311, !dbg !452
  %314 = fsub contract float %312, %313, !dbg !453
  %315 = fmul contract float %35, %311, !dbg !454
  %316 = fmul contract float %36, %223, !dbg !455
  %317 = fadd contract float %316, %315, !dbg !456
  %318 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %314) #13, !dbg !457, !srcloc !118
  %319 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %317) #13, !dbg !459, !srcloc !118
  %320 = tail call i32 asm "{  mov.b32 $0, {$1,$2};}\0A", "=r,h,h"(i16 %318, i16 %319) #13, !dbg !461, !srcloc !464
  %cusan_ptrInt518 = ptrtoint ptr %cusan_newGEP to i64, !dbg !465
  %cusan_isInvalidPtr519 = icmp uge i64 %cusan_ptrInt518, -9223372036854775808, !dbg !465
  %cusan_rawPtrInt520 = and i64 %cusan_ptrInt518, -1152640029630136321, !dbg !465
  %cusan_rawPtr521 = inttoptr i64 %cusan_rawPtrInt520 to ptr, !dbg !465
  %cusan_isLocalShifted522 = lshr i64 %cusan_ptrInt518, 48, !dbg !465
  %cusan_isLocal523 = and i64 %cusan_isLocalShifted522, 1, !dbg !465
  %cusan_dynOff524 = mul i64 %cusan_isLocal523, 8, !dbg !465
  %cusan_dynOff525 = add i64 %cusan_dynOff524, 41, !dbg !465
  %cusan_ptrEpoch526 = lshr i64 %cusan_ptrInt518, 54, !dbg !465
  %cusan_ptrEpochCast527 = trunc i64 %cusan_ptrEpoch526 to i8, !dbg !465
  %cusan_isEpochInvalid528 = icmp ugt i8 %cusan_ptrEpochCast527, %cusan_epochRem, !dbg !465
  %cusan_isLocali1529 = trunc i64 %cusan_isLocal523 to i1, !dbg !465
  %cusan_isEpochInvalidOrPtr530 = and i1 %cusan_isEpochInvalid528, %cusan_isLocali1529, !dbg !465
  %cusan_tagPart531 = lshr i64 %cusan_ptrInt518, %cusan_dynOff525, !dbg !465
  %cusan_tag532 = and i64 %cusan_tagPart531, 63, !dbg !465
  %cusan_alignMask533 = shl i64 8, %cusan_tag532, !dbg !465
  %cusan_alignMask534 = sub i64 %cusan_alignMask533, 1, !dbg !465
  %cusan_alignMask535 = xor i64 %cusan_alignMask534, -1, !dbg !465
  %cusan_alignedPtrInt536 = and i64 %cusan_rawPtrInt520, %cusan_alignMask535, !dbg !465
  %cusan_alignedPtr537 = inttoptr i64 %cusan_alignedPtrInt536 to ptr, !dbg !465
  %cusan_exactSize538 = load i64, ptr %cusan_alignedPtr537, align 8, !dbg !465
  %cusan_bound539 = add i64 %cusan_rawPtrInt520, 4, !dbg !465
  %cusan_sizeBound540 = add i64 %cusan_alignedPtrInt536, %cusan_exactSize538, !dbg !465
  %cusan_isInvalid541 = icmp ugt i64 %cusan_bound539, %cusan_sizeBound540, !dbg !465
  %cusan_accessOff542 = sub i64 %cusan_rawPtrInt520, %cusan_alignedPtrInt536, !dbg !465
  %cusan_isInvalidLeft543 = icmp slt i64 %cusan_accessOff542, 8, !dbg !465
  %cusan_isInvalid544 = or i1 %cusan_isInvalid541, %cusan_isInvalidLeft543, !dbg !465
  %cusan_isInvalidFinal545 = or i1 %cusan_isInvalid544, %cusan_isInvalidPtr519, !dbg !465
  %cusan_isInvalidOrEpoch546 = or i1 %cusan_isInvalidFinal545, %cusan_isEpochInvalidOrPtr530, !dbg !465
  br i1 %cusan_isInvalidOrEpoch546, label %cusan_warn547, label %mem.cont548, !dbg !465, !prof !18

mem.cont548:                                      ; preds = %cusan_warn547, %293
  store i32 %320, ptr %cusan_rawPtr521, align 4, !dbg !465, !tbaa !32, !cusan_instrumented !13
  br label %321

321:                                              ; preds = %mem.cont548, %mem.cont
  ret void, !dbg !467

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont

cusan_warn192:                                    ; preds = %27
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !417, !cusan_instrumented !13
  br label %mem.cont193, !dbg !417

cusan_warn199:                                    ; preds = %143
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !439, !cusan_instrumented !13
  br label %mem.cont200, !dbg !439

cusan_warn230:                                    ; preds = %mem.cont200
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !439, !cusan_instrumented !13
  br label %mem.cont231, !dbg !439

cusan_warn261:                                    ; preds = %156
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !439, !cusan_instrumented !13
  br label %mem.cont262, !dbg !439

cusan_warn292:                                    ; preds = %mem.cont262
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !439, !cusan_instrumented !13
  br label %mem.cont293, !dbg !439

cusan_warn323:                                    ; preds = %mem.cont293
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !439, !cusan_instrumented !13
  br label %mem.cont324, !dbg !439

cusan_warn354:                                    ; preds = %173
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !439, !cusan_instrumented !13
  br label %mem.cont355, !dbg !439

cusan_warn361:                                    ; preds = %232
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !446, !cusan_instrumented !13
  br label %mem.cont362, !dbg !446

cusan_warn392:                                    ; preds = %mem.cont362
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !446, !cusan_instrumented !13
  br label %mem.cont393, !dbg !446

cusan_warn423:                                    ; preds = %245
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !446, !cusan_instrumented !13
  br label %mem.cont424, !dbg !446

cusan_warn454:                                    ; preds = %mem.cont424
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !446, !cusan_instrumented !13
  br label %mem.cont455, !dbg !446

cusan_warn485:                                    ; preds = %mem.cont455
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !446, !cusan_instrumented !13
  br label %mem.cont486, !dbg !446

cusan_warn516:                                    ; preds = %262
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !446, !cusan_instrumented !13
  br label %mem.cont517, !dbg !446

cusan_warn547:                                    ; preds = %293
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !465, !cusan_instrumented !13
  br label %mem.cont548, !dbg !465
}

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z55kernel_compute_masked_gmq_attention_scores_tiled_matmulPfP6__halfS1_iiiii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #2 !dbg !468 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !469
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !469
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !469
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !469
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !469
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !469
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !469
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !469
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !469
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !469
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !469
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !469
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !469
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !469
  %9 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !469
  %10 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !469
  %11 = add i32 %10, %9, !dbg !469
  %12 = add i32 %cusan_tid_x, %11, !dbg !469
  %13 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !469
  %14 = mul i32 %cusan_blk_z, %13, !dbg !469
  %15 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !469
  %16 = add i32 %15, %14, !dbg !469
  %17 = add i32 %cusan_blk_x, %16, !dbg !469
  %18 = mul i32 %17, %blockSize, !dbg !469
  %19 = add i32 %12, %18, !dbg !469
  %cusan_epochIdx = urem i32 %19, 524288, !dbg !469
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !469
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !469
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !469
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !469
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !469
  %20 = add i64 %cusan_lowerV, 1, !dbg !469
  %cusan_isInvalidRight = icmp ugt i64 %20, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !469
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !469
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !469
  %cusan_isInvalid48 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !469
  br i1 %cusan_isInvalid48, label %cusan_warn, label %mem.cont, !dbg !469, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %8
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !469
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !469
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !469
  %21 = mul nsw i32 %6, %6, !dbg !469
  %22 = zext nneg i32 %21 to i64, !dbg !470
  %23 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %22, !dbg !470
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !471
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !474
  %26 = mul i32 %6, %25, !dbg !476
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !477
  %28 = add i32 %26, %27, !dbg !479
  %29 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !480
  %30 = mul i32 %6, %29, !dbg !482
  %31 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !483
  %32 = add i32 %30, %31, !dbg !485
  %33 = add i32 %5, -1
  %34 = add i32 %33, %6
  %35 = sdiv i32 %34, %6
  %36 = icmp sgt i32 %35, 0, !dbg !486
  br i1 %36, label %37, label %.loopexit7, !dbg !487

37:                                               ; preds = %mem.cont
  %38 = sdiv i32 %7, 4, !dbg !488
  %39 = lshr i32 %24, 2, !dbg !489
  %40 = icmp slt i32 %28, %3
  %41 = mul i32 %6, %27
  %42 = add i32 %41, %31
  %43 = zext i32 %42 to i64
  %44 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %43
  %45 = mul i32 %28, %7
  %46 = add i32 %45, %24
  %47 = mul i32 %46, %5
  %48 = add i32 %47, %31
  %49 = icmp slt i32 %32, %4
  %50 = getelementptr inbounds nuw float, ptr %23, i64 %43
  %51 = mul i32 %32, %38
  %52 = add i32 %51, %39
  %53 = mul i32 %52, %5
  %54 = add i32 %53, %27
  %55 = icmp sgt i32 %6, 0
  %56 = and i32 %6, 1
  %57 = icmp eq i32 %6, 1
  %58 = and i32 %6, 2147483646
  %59 = icmp eq i32 %56, 0
  br label %64, !dbg !487

.loopexit7.loopexit:                              ; preds = %111
  br label %.loopexit7, !dbg !490

.loopexit7:                                       ; preds = %.loopexit7.loopexit, %mem.cont
  %60 = phi float [ 0.000000e+00, %mem.cont ], [ %112, %.loopexit7.loopexit ], !dbg !491
  %61 = icmp slt i32 %28, %3, !dbg !490
  %62 = icmp slt i32 %32, %4
  %63 = and i1 %61, %62, !dbg !492
  br i1 %63, label %146, label %156, !dbg !492

64:                                               ; preds = %111, %37
  %65 = phi float [ 0.000000e+00, %37 ], [ %112, %111 ]
  %66 = phi i32 [ 0, %37 ], [ %113, %111 ]
  br i1 %40, label %67, label %77, !dbg !493

67:                                               ; preds = %64
  %68 = mul nsw i32 %66, %6, !dbg !494
  %69 = add i32 %68, %31, !dbg !495
  %70 = icmp ult i32 %69, %5, !dbg !496
  br i1 %70, label %71, label %77, !dbg !493

71:                                               ; preds = %67
  %72 = add i32 %48, %68, !dbg !497
  %73 = sext i32 %72 to i64, !dbg !498
  %74 = getelementptr inbounds %struct.__half, ptr %1, i64 %73, !dbg !498
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !498
  %cusan_gepPtrInt = ptrtoint ptr %74 to i64, !dbg !498
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !498
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !498
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !498
  %cusan_dynOff15 = add i64 %cusan_dynOff, 41, !dbg !498
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff15, !dbg !498
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !498
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !498
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !498
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !498
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !498
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !498
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !498
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !498
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !498
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !498
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !498
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !498
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !498
  %cusan_isLocalShifted49 = lshr i64 %cusan_ptrInt, 48, !dbg !498
  %cusan_isLocal50 = and i64 %cusan_isLocalShifted49, 1, !dbg !498
  %cusan_dynOff51 = mul i64 %cusan_isLocal50, 8, !dbg !498
  %cusan_dynOff52 = add i64 %cusan_dynOff51, 41, !dbg !498
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !498
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !498
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !498
  %cusan_isLocali1 = trunc i64 %cusan_isLocal50 to i1, !dbg !498
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !498
  %cusan_tagPart53 = lshr i64 %cusan_ptrInt, %cusan_dynOff52, !dbg !498
  %cusan_tag54 = and i64 %cusan_tagPart53, 63, !dbg !498
  %cusan_alignMask = shl i64 8, %cusan_tag54, !dbg !498
  %cusan_alignMask55 = sub i64 %cusan_alignMask, 1, !dbg !498
  %cusan_alignMask56 = xor i64 %cusan_alignMask55, -1, !dbg !498
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask56, !dbg !498
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !498
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !498
  %cusan_bound = add i64 %cusan_rawPtrInt, 2, !dbg !498
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !498
  %cusan_isInvalid57 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !498
  %cusan_accessOff58 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !498
  %cusan_isInvalidLeft59 = icmp slt i64 %cusan_accessOff58, 8, !dbg !498
  %cusan_isInvalid60 = or i1 %cusan_isInvalid57, %cusan_isInvalidLeft59, !dbg !498
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid60, %cusan_isInvalidPtr, !dbg !498
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !498
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn61, label %mem.cont62, !dbg !498, !prof !18

mem.cont62:                                       ; preds = %cusan_warn61, %71
  %75 = load i16, ptr %cusan_rawPtr, align 2, !dbg !498, !tbaa !41, !cusan_instrumented !13
  %76 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %75) #13, !dbg !499, !srcloc !64
  br label %77, !dbg !501

77:                                               ; preds = %mem.cont62, %67, %64
  %78 = phi float [ %76, %mem.cont62 ], [ 0.000000e+00, %67 ], [ 0.000000e+00, %64 ], !dbg !502
  %cusan_lowerV63 = ptrtoint ptr %44 to i64, !dbg !502
  %79 = add i64 %cusan_lowerV63, 4, !dbg !502
  store float %78, ptr %44, align 4, !dbg !502, !tbaa !80
  br i1 %49, label %80, label %90, !dbg !503

80:                                               ; preds = %77
  %81 = mul nsw i32 %66, %6, !dbg !504
  %82 = add i32 %81, %27, !dbg !505
  %83 = icmp ult i32 %82, %5, !dbg !506
  br i1 %83, label %84, label %90, !dbg !503

84:                                               ; preds = %80
  %85 = add i32 %54, %81, !dbg !507
  %86 = sext i32 %85 to i64, !dbg !508
  %87 = getelementptr inbounds %struct.__half, ptr %2, i64 %86, !dbg !508
  %cusan_origPtrInt16 = ptrtoint ptr %2 to i64, !dbg !508
  %cusan_gepPtrInt17 = ptrtoint ptr %87 to i64, !dbg !508
  %cusan_isLocalShifted18 = lshr i64 %cusan_origPtrInt16, 48, !dbg !508
  %cusan_isLocal19 = and i64 %cusan_isLocalShifted18, 1, !dbg !508
  %cusan_dynOff20 = mul i64 %cusan_isLocal19, 8, !dbg !508
  %cusan_dynOff21 = add i64 %cusan_dynOff20, 41, !dbg !508
  %cusan_tagPart22 = lshr i64 %cusan_origPtrInt16, %cusan_dynOff21, !dbg !508
  %cusan_tag23 = and i64 %cusan_tagPart22, 63, !dbg !508
  %cusan_shiftBaseSize24 = add i64 %cusan_tag23, 3, !dbg !508
  %cusan_leastBits25 = xor i64 %cusan_origPtrInt16, %cusan_gepPtrInt17, !dbg !508
  %cusan_isInvalid26 = lshr i64 %cusan_leastBits25, %cusan_shiftBaseSize24, !dbg !508
  %cusan_isInvalidCmp27 = icmp ugt i64 %cusan_isInvalid26, 0, !dbg !508
  %cusan_isInvalidZExt28 = zext i1 %cusan_isInvalidCmp27 to i64, !dbg !508
  %cusan_isInvalidShifted29 = shl i64 %cusan_isInvalidZExt28, 63, !dbg !508
  %cusan_newGEPInt30 = or i64 %cusan_gepPtrInt17, %cusan_isInvalidShifted29, !dbg !508
  %cusan_newGEP31 = inttoptr i64 %cusan_newGEPInt30 to ptr, !dbg !508
  %cusan_ptrInt64 = ptrtoint ptr %cusan_newGEP31 to i64, !dbg !508
  %cusan_isInvalidPtr65 = icmp uge i64 %cusan_ptrInt64, -9223372036854775808, !dbg !508
  %cusan_rawPtrInt66 = and i64 %cusan_ptrInt64, -1152640029630136321, !dbg !508
  %cusan_rawPtr67 = inttoptr i64 %cusan_rawPtrInt66 to ptr, !dbg !508
  %cusan_isLocalShifted68 = lshr i64 %cusan_ptrInt64, 48, !dbg !508
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !508
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !508
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !508
  %cusan_ptrEpoch72 = lshr i64 %cusan_ptrInt64, 54, !dbg !508
  %cusan_ptrEpochCast73 = trunc i64 %cusan_ptrEpoch72 to i8, !dbg !508
  %cusan_isEpochInvalid74 = icmp ugt i8 %cusan_ptrEpochCast73, %cusan_epochRem, !dbg !508
  %cusan_isLocali175 = trunc i64 %cusan_isLocal69 to i1, !dbg !508
  %cusan_isEpochInvalidOrPtr76 = and i1 %cusan_isEpochInvalid74, %cusan_isLocali175, !dbg !508
  %cusan_tagPart77 = lshr i64 %cusan_ptrInt64, %cusan_dynOff71, !dbg !508
  %cusan_tag78 = and i64 %cusan_tagPart77, 63, !dbg !508
  %cusan_alignMask79 = shl i64 8, %cusan_tag78, !dbg !508
  %cusan_alignMask80 = sub i64 %cusan_alignMask79, 1, !dbg !508
  %cusan_alignMask81 = xor i64 %cusan_alignMask80, -1, !dbg !508
  %cusan_alignedPtrInt82 = and i64 %cusan_rawPtrInt66, %cusan_alignMask81, !dbg !508
  %cusan_alignedPtr83 = inttoptr i64 %cusan_alignedPtrInt82 to ptr, !dbg !508
  %cusan_exactSize84 = load i64, ptr %cusan_alignedPtr83, align 8, !dbg !508
  %cusan_bound85 = add i64 %cusan_rawPtrInt66, 2, !dbg !508
  %cusan_sizeBound86 = add i64 %cusan_alignedPtrInt82, %cusan_exactSize84, !dbg !508
  %cusan_isInvalid87 = icmp ugt i64 %cusan_bound85, %cusan_sizeBound86, !dbg !508
  %cusan_accessOff88 = sub i64 %cusan_rawPtrInt66, %cusan_alignedPtrInt82, !dbg !508
  %cusan_isInvalidLeft89 = icmp slt i64 %cusan_accessOff88, 8, !dbg !508
  %cusan_isInvalid90 = or i1 %cusan_isInvalid87, %cusan_isInvalidLeft89, !dbg !508
  %cusan_isInvalidFinal91 = or i1 %cusan_isInvalid90, %cusan_isInvalidPtr65, !dbg !508
  %cusan_isInvalidOrEpoch92 = or i1 %cusan_isInvalidFinal91, %cusan_isEpochInvalidOrPtr76, !dbg !508
  br i1 %cusan_isInvalidOrEpoch92, label %cusan_warn93, label %mem.cont94, !dbg !508, !prof !18

mem.cont94:                                       ; preds = %cusan_warn93, %84
  %88 = load i16, ptr %cusan_rawPtr67, align 2, !dbg !508, !tbaa !41, !cusan_instrumented !13
  %89 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %88) #13, !dbg !509, !srcloc !64
  br label %90, !dbg !511

90:                                               ; preds = %mem.cont94, %80, %77
  %91 = phi float [ %89, %mem.cont94 ], [ 0.000000e+00, %80 ], [ 0.000000e+00, %77 ], !dbg !502
  %cusan_lowerV95 = ptrtoint ptr %50 to i64, !dbg !502
  %92 = add i64 %cusan_lowerV95, 4, !dbg !502
  store float %91, ptr %50, align 4, !dbg !502, !tbaa !80
  tail call void @llvm.nvvm.barrier0(), !dbg !512
  br i1 %55, label %93, label %111, !dbg !513

93:                                               ; preds = %90
  br i1 %57, label %.loopexit, label %.preheader.preheader, !dbg !513

.preheader.preheader:                             ; preds = %93
  br label %.preheader, !dbg !513

.loopexit.loopexit:                               ; preds = %.preheader
  br label %.loopexit, !dbg !513

.loopexit:                                        ; preds = %.loopexit.loopexit, %93
  %94 = phi float [ poison, %93 ], [ %143, %.loopexit.loopexit ]
  %95 = phi i32 [ 0, %93 ], [ %58, %.loopexit.loopexit ]
  %96 = phi float [ %65, %93 ], [ %143, %.loopexit.loopexit ]
  br i1 %59, label %111, label %97, !dbg !513

97:                                               ; preds = %.loopexit
  %98 = add i32 %95, %41, !dbg !514
  %99 = zext i32 %98 to i64, !dbg !515
  %100 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %99, !dbg !515
  %cusan_lowerV96 = ptrtoint ptr %100 to i64, !dbg !515
  %101 = add i64 %cusan_lowerV96, 4, !dbg !515
  %102 = load float, ptr %100, align 4, !dbg !515, !tbaa !80
  %103 = mul nuw nsw i32 %95, %6, !dbg !516
  %104 = add nuw i32 %103, %31, !dbg !517
  %105 = zext i32 %104 to i64, !dbg !518
  %106 = getelementptr inbounds nuw float, ptr %23, i64 %105, !dbg !518
  %cusan_lowerV97 = ptrtoint ptr %106 to i64, !dbg !518
  %107 = add i64 %cusan_lowerV97, 4, !dbg !518
  %108 = load float, ptr %106, align 4, !dbg !518, !tbaa !80
  %109 = fmul contract float %102, %108, !dbg !519
  %110 = fadd contract float %96, %109, !dbg !520
  br label %111, !dbg !521

111:                                              ; preds = %97, %.loopexit, %90
  %112 = phi float [ %65, %90 ], [ %94, %.loopexit ], [ %110, %97 ], !dbg !502
  tail call void @llvm.nvvm.barrier0(), !dbg !521
  %113 = add nuw nsw i32 %66, 1, !dbg !522
  %114 = icmp eq i32 %113, %35, !dbg !486
  br i1 %114, label %.loopexit7.loopexit, label %64, !dbg !487, !llvm.loop !523

.preheader:                                       ; preds = %.preheader.preheader, %.preheader
  %115 = phi i32 [ %144, %.preheader ], [ 0, %.preheader.preheader ]
  %116 = phi float [ %143, %.preheader ], [ %65, %.preheader.preheader ]
  %117 = add i32 %115, %41, !dbg !514
  %118 = zext i32 %117 to i64, !dbg !515
  %119 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %118, !dbg !515
  %cusan_lowerV98 = ptrtoint ptr %119 to i64, !dbg !515
  %120 = add i64 %cusan_lowerV98, 4, !dbg !515
  %121 = load float, ptr %119, align 4, !dbg !515, !tbaa !80
  %122 = mul nuw nsw i32 %115, %6, !dbg !516
  %123 = add nuw i32 %122, %31, !dbg !517
  %124 = zext i32 %123 to i64, !dbg !518
  %125 = getelementptr inbounds nuw float, ptr %23, i64 %124, !dbg !518
  %cusan_lowerV99 = ptrtoint ptr %125 to i64, !dbg !518
  %126 = add i64 %cusan_lowerV99, 4, !dbg !518
  %127 = load float, ptr %125, align 4, !dbg !518, !tbaa !80
  %128 = fmul contract float %121, %127, !dbg !519
  %129 = fadd contract float %116, %128, !dbg !520
  %130 = or disjoint i32 %115, 1, !dbg !525
  %131 = add i32 %130, %41, !dbg !514
  %132 = zext i32 %131 to i64, !dbg !515
  %133 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %132, !dbg !515
  %cusan_lowerV100 = ptrtoint ptr %133 to i64, !dbg !515
  %134 = add i64 %cusan_lowerV100, 4, !dbg !515
  %135 = load float, ptr %133, align 4, !dbg !515, !tbaa !80
  %136 = mul nuw nsw i32 %130, %6, !dbg !516
  %137 = add nuw i32 %136, %31, !dbg !517
  %138 = zext i32 %137 to i64, !dbg !518
  %139 = getelementptr inbounds nuw float, ptr %23, i64 %138, !dbg !518
  %cusan_lowerV101 = ptrtoint ptr %139 to i64, !dbg !518
  %140 = add i64 %cusan_lowerV101, 4, !dbg !518
  %141 = load float, ptr %139, align 4, !dbg !518, !tbaa !80
  %142 = fmul contract float %135, %141, !dbg !519
  %143 = fadd contract float %129, %142, !dbg !520
  %144 = add nuw i32 %115, 2, !dbg !525
  %145 = icmp eq i32 %144, %58, !dbg !513
  br i1 %145, label %.loopexit.loopexit, label %.preheader, !dbg !513, !llvm.loop !526

146:                                              ; preds = %.loopexit7
  %147 = mul nsw i32 %3, %24
  %148 = add i32 %28, %147
  %149 = mul i32 %148, %4
  %150 = add nsw i32 %149, %32
  %151 = sext i32 %150 to i64
  %152 = getelementptr inbounds float, ptr %0, i64 %151
  %cusan_origPtrInt32 = ptrtoint ptr %0 to i64
  %cusan_gepPtrInt33 = ptrtoint ptr %152 to i64
  %cusan_isLocalShifted34 = lshr i64 %cusan_origPtrInt32, 48
  %cusan_isLocal35 = and i64 %cusan_isLocalShifted34, 1
  %cusan_dynOff36 = mul i64 %cusan_isLocal35, 8
  %cusan_dynOff37 = add i64 %cusan_dynOff36, 41
  %cusan_tagPart38 = lshr i64 %cusan_origPtrInt32, %cusan_dynOff37
  %cusan_tag39 = and i64 %cusan_tagPart38, 63
  %cusan_shiftBaseSize40 = add i64 %cusan_tag39, 3
  %cusan_leastBits41 = xor i64 %cusan_origPtrInt32, %cusan_gepPtrInt33
  %cusan_isInvalid42 = lshr i64 %cusan_leastBits41, %cusan_shiftBaseSize40
  %cusan_isInvalidCmp43 = icmp ugt i64 %cusan_isInvalid42, 0
  %cusan_isInvalidZExt44 = zext i1 %cusan_isInvalidCmp43 to i64
  %cusan_isInvalidShifted45 = shl i64 %cusan_isInvalidZExt44, 63
  %cusan_newGEPInt46 = or i64 %cusan_gepPtrInt33, %cusan_isInvalidShifted45
  %cusan_newGEP47 = inttoptr i64 %cusan_newGEPInt46 to ptr
  %153 = sitofp i32 %5 to float
  %154 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %153) #14, !dbg !528
  %155 = fdiv contract float %60, %154, !dbg !530
  %cusan_ptrInt102 = ptrtoint ptr %cusan_newGEP47 to i64, !dbg !531
  %cusan_isInvalidPtr103 = icmp uge i64 %cusan_ptrInt102, -9223372036854775808, !dbg !531
  %cusan_rawPtrInt104 = and i64 %cusan_ptrInt102, -1152640029630136321, !dbg !531
  %cusan_rawPtr105 = inttoptr i64 %cusan_rawPtrInt104 to ptr, !dbg !531
  %cusan_isLocalShifted106 = lshr i64 %cusan_ptrInt102, 48, !dbg !531
  %cusan_isLocal107 = and i64 %cusan_isLocalShifted106, 1, !dbg !531
  %cusan_dynOff108 = mul i64 %cusan_isLocal107, 8, !dbg !531
  %cusan_dynOff109 = add i64 %cusan_dynOff108, 41, !dbg !531
  %cusan_ptrEpoch110 = lshr i64 %cusan_ptrInt102, 54, !dbg !531
  %cusan_ptrEpochCast111 = trunc i64 %cusan_ptrEpoch110 to i8, !dbg !531
  %cusan_isEpochInvalid112 = icmp ugt i8 %cusan_ptrEpochCast111, %cusan_epochRem, !dbg !531
  %cusan_isLocali1113 = trunc i64 %cusan_isLocal107 to i1, !dbg !531
  %cusan_isEpochInvalidOrPtr114 = and i1 %cusan_isEpochInvalid112, %cusan_isLocali1113, !dbg !531
  %cusan_tagPart115 = lshr i64 %cusan_ptrInt102, %cusan_dynOff109, !dbg !531
  %cusan_tag116 = and i64 %cusan_tagPart115, 63, !dbg !531
  %cusan_alignMask117 = shl i64 8, %cusan_tag116, !dbg !531
  %cusan_alignMask118 = sub i64 %cusan_alignMask117, 1, !dbg !531
  %cusan_alignMask119 = xor i64 %cusan_alignMask118, -1, !dbg !531
  %cusan_alignedPtrInt120 = and i64 %cusan_rawPtrInt104, %cusan_alignMask119, !dbg !531
  %cusan_alignedPtr121 = inttoptr i64 %cusan_alignedPtrInt120 to ptr, !dbg !531
  %cusan_exactSize122 = load i64, ptr %cusan_alignedPtr121, align 8, !dbg !531
  %cusan_bound123 = add i64 %cusan_rawPtrInt104, 4, !dbg !531
  %cusan_sizeBound124 = add i64 %cusan_alignedPtrInt120, %cusan_exactSize122, !dbg !531
  %cusan_isInvalid125 = icmp ugt i64 %cusan_bound123, %cusan_sizeBound124, !dbg !531
  %cusan_accessOff126 = sub i64 %cusan_rawPtrInt104, %cusan_alignedPtrInt120, !dbg !531
  %cusan_isInvalidLeft127 = icmp slt i64 %cusan_accessOff126, 8, !dbg !531
  %cusan_isInvalid128 = or i1 %cusan_isInvalid125, %cusan_isInvalidLeft127, !dbg !531
  %cusan_isInvalidFinal129 = or i1 %cusan_isInvalid128, %cusan_isInvalidPtr103, !dbg !531
  %cusan_isInvalidOrEpoch130 = or i1 %cusan_isInvalidFinal129, %cusan_isEpochInvalidOrPtr114, !dbg !531
  br i1 %cusan_isInvalidOrEpoch130, label %cusan_warn131, label %mem.cont132, !dbg !531, !prof !18

mem.cont132:                                      ; preds = %cusan_warn131, %146
  store float %155, ptr %cusan_rawPtr105, align 4, !dbg !531, !tbaa !80, !cusan_instrumented !13
  br label %156, !dbg !532

156:                                              ; preds = %mem.cont132, %.loopexit7
  ret void, !dbg !533

cusan_warn:                                       ; preds = %8
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !469, !cusan_instrumented !13
  br label %mem.cont, !dbg !469

cusan_warn61:                                     ; preds = %71
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !498, !cusan_instrumented !13
  br label %mem.cont62, !dbg !498

cusan_warn93:                                     ; preds = %84
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !508, !cusan_instrumented !13
  br label %mem.cont94, !dbg !508

cusan_warn131:                                    ; preds = %146
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !531, !cusan_instrumented !13
  br label %mem.cont132, !dbg !531
}

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z22kernel_masking_softmaxPfi(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !534 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !535
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !535
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !535
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !535
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !535
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !535
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !535
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !535
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !535
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !535
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !535
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !535
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !535
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !535
  %3 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !535
  %4 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !535
  %5 = add i32 %4, %3, !dbg !535
  %6 = add i32 %cusan_tid_x, %5, !dbg !535
  %7 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !535
  %8 = mul i32 %cusan_blk_z, %7, !dbg !535
  %9 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !535
  %10 = add i32 %9, %8, !dbg !535
  %11 = add i32 %cusan_blk_x, %10, !dbg !535
  %12 = mul i32 %11, %blockSize, !dbg !535
  %13 = add i32 %6, %12, !dbg !535
  %cusan_epochIdx = urem i32 %13, 524288, !dbg !535
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !535
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !535
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !535
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !535
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !535
  %14 = add i64 %cusan_lowerV, 1, !dbg !535
  %cusan_isInvalidRight = icmp ugt i64 %14, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !535
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !535
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !535
  %cusan_isInvalid43 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !535
  br i1 %cusan_isInvalid43, label %cusan_warn, label %mem.cont, !dbg !535, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %2
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !535
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !535
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !535
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !535
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !537
  %17 = icmp sge i32 %15, %1, !dbg !539
  %18 = icmp samesign ugt i32 %16, 31
  %19 = or i1 %18, %17, !dbg !539
  br i1 %19, label %.loopexit, label %20, !dbg !539

20:                                               ; preds = %mem.cont
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x()
  %22 = add nsw i32 %21, -1
  %23 = add nuw i32 %22, %1
  %24 = udiv i32 %23, %21
  %25 = icmp ugt i32 %21, %23, !dbg !540
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x()
  br i1 %25, label %.loopexit20, label %27, !dbg !541

27:                                               ; preds = %20
  %28 = mul nsw i32 %1, %16
  %29 = add nuw i32 %28, %15
  %30 = mul i32 %29, %1
  %31 = tail call i32 @llvm.umax.i32(i32 %24, i32 1)
  br label %37, !dbg !541

.loopexit20.loopexit:                             ; preds = %63
  br label %.loopexit20, !dbg !542

.loopexit20:                                      ; preds = %.loopexit20.loopexit, %20
  %32 = phi float [ 0xC7EFFFFFE0000000, %20 ], [ %64, %.loopexit20.loopexit ], !dbg !543
  %33 = zext nneg i32 %26 to i64, !dbg !542
  %34 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 8192), i64 %33, !dbg !542
  %cusan_lowerV44 = ptrtoint ptr %34 to i64, !dbg !544
  %35 = add i64 %cusan_lowerV44, 4, !dbg !544
  store float %32, ptr %34, align 4, !dbg !544, !tbaa !80
  tail call void @llvm.nvvm.barrier0(), !dbg !545
  %36 = icmp samesign ult i32 %21, 2, !dbg !546
  br i1 %36, label %.loopexit19, label %.preheader18.preheader, !dbg !547

.preheader18.preheader:                           ; preds = %.loopexit20
  br label %.preheader18, !dbg !547

37:                                               ; preds = %63, %27
  %38 = phi float [ 0xC7EFFFFFE0000000, %27 ], [ %64, %63 ]
  %39 = phi i32 [ 0, %27 ], [ %65, %63 ]
  %40 = mul i32 %39, %21, !dbg !548
  %41 = add i32 %40, %26, !dbg !549
  %42 = icmp slt i32 %41, %1, !dbg !550
  br i1 %42, label %43, label %59, !dbg !550

43:                                               ; preds = %37
  %44 = icmp sgt i32 %41, %15, !dbg !551
  br i1 %44, label %55, label %45, !dbg !551

45:                                               ; preds = %43
  %46 = add nsw i32 %41, %30, !dbg !552
  %47 = sext i32 %46 to i64, !dbg !553
  %48 = getelementptr inbounds float, ptr %0, i64 %47, !dbg !553
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !553
  %cusan_gepPtrInt = ptrtoint ptr %48 to i64, !dbg !553
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !553
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !553
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !553
  %cusan_dynOff26 = add i64 %cusan_dynOff, 41, !dbg !553
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff26, !dbg !553
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !553
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !553
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !553
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !553
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !553
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !553
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !553
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !553
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !553
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !553
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !553
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !553
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !553
  %cusan_isLocalShifted45 = lshr i64 %cusan_ptrInt, 48, !dbg !553
  %cusan_isLocal46 = and i64 %cusan_isLocalShifted45, 1, !dbg !553
  %cusan_dynOff47 = mul i64 %cusan_isLocal46, 8, !dbg !553
  %cusan_dynOff48 = add i64 %cusan_dynOff47, 41, !dbg !553
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !553
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !553
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !553
  %cusan_isLocali1 = trunc i64 %cusan_isLocal46 to i1, !dbg !553
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !553
  %cusan_tagPart49 = lshr i64 %cusan_ptrInt, %cusan_dynOff48, !dbg !553
  %cusan_tag50 = and i64 %cusan_tagPart49, 63, !dbg !553
  %cusan_alignMask = shl i64 8, %cusan_tag50, !dbg !553
  %cusan_alignMask51 = sub i64 %cusan_alignMask, 1, !dbg !553
  %cusan_alignMask52 = xor i64 %cusan_alignMask51, -1, !dbg !553
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask52, !dbg !553
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !553
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !553
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !553
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !553
  %cusan_isInvalid53 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !553
  %cusan_accessOff54 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !553
  %cusan_isInvalidLeft55 = icmp slt i64 %cusan_accessOff54, 8, !dbg !553
  %cusan_isInvalid56 = or i1 %cusan_isInvalid53, %cusan_isInvalidLeft55, !dbg !553
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid56, %cusan_isInvalidPtr, !dbg !553
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !553
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn57, label %mem.cont58, !dbg !553, !prof !18

mem.cont58:                                       ; preds = %cusan_warn57, %45
  %49 = load float, ptr %cusan_rawPtr, align 4, !dbg !553, !tbaa !80, !cusan_instrumented !13
  %50 = sext i32 %41 to i64, !dbg !554
  %51 = getelementptr inbounds float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %50, !dbg !554
  %cusan_lowerV59 = ptrtoint ptr %51 to i64, !dbg !555
  %52 = add i64 %cusan_lowerV59, 4, !dbg !555
  store float %49, ptr %51, align 4, !dbg !555, !tbaa !80
  %53 = fcmp contract ogt float %49, %38, !dbg !556
  %54 = select i1 %53, float %49, float %38, !dbg !556
  br label %63, !dbg !557

55:                                               ; preds = %43
  %56 = zext nneg i32 %41 to i64, !dbg !558
  %57 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %56, !dbg !558
  %cusan_lowerV60 = ptrtoint ptr %57 to i64, !dbg !559
  %58 = add i64 %cusan_lowerV60, 4, !dbg !559
  store float 0xC7EFFFFFE0000000, ptr %57, align 4, !dbg !559, !tbaa !80
  br label %63

59:                                               ; preds = %37
  %60 = zext nneg i32 %41 to i64, !dbg !560
  %61 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %60, !dbg !560
  %cusan_lowerV61 = ptrtoint ptr %61 to i64, !dbg !561
  %62 = add i64 %cusan_lowerV61, 4, !dbg !561
  store float 0xC7EFFFFFE0000000, ptr %61, align 4, !dbg !561, !tbaa !80
  br label %63

63:                                               ; preds = %59, %55, %mem.cont58
  %64 = phi float [ %54, %mem.cont58 ], [ %38, %55 ], [ %38, %59 ], !dbg !543
  tail call void @llvm.nvvm.barrier0(), !dbg !562
  %65 = add nuw i32 %39, 1, !dbg !563
  %66 = icmp eq i32 %65, %31, !dbg !540
  br i1 %66, label %.loopexit20.loopexit, label %37, !dbg !541, !llvm.loop !564

.loopexit19.loopexit:                             ; preds = %83
  br label %.loopexit19, !dbg !566

.loopexit19:                                      ; preds = %.loopexit19.loopexit, %.loopexit20
  %67 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 8192), align 4, !dbg !566, !tbaa !80
  tail call void @llvm.nvvm.barrier0(), !dbg !567
  br i1 %25, label %.loopexit17, label %68, !dbg !568

68:                                               ; preds = %.loopexit19
  %69 = tail call i32 @llvm.umax.i32(i32 %24, i32 1)
  br label %87, !dbg !568

.preheader18:                                     ; preds = %.preheader18.preheader, %83
  %70 = phi i32 [ %71, %83 ], [ %21, %.preheader18.preheader ]
  %71 = lshr i32 %70, 1, !dbg !569
  %72 = icmp samesign ult i32 %26, %71, !dbg !570
  br i1 %72, label %73, label %83, !dbg !570

73:                                               ; preds = %.preheader18
  %74 = add nuw nsw i32 %71, %26
  %75 = zext nneg i32 %74 to i64
  %76 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 8192), i64 %75
  %cusan_lowerV62 = ptrtoint ptr %34 to i64, !dbg !571
  %77 = add i64 %cusan_lowerV62, 4, !dbg !571
  %78 = load float, ptr %34, align 4, !dbg !571, !tbaa !80
  %cusan_lowerV63 = ptrtoint ptr %76 to i64, !dbg !572
  %79 = add i64 %cusan_lowerV63, 4, !dbg !572
  %80 = load float, ptr %76, align 4, !dbg !572, !tbaa !80
  %81 = tail call noundef float @llvm.maxnum.f32(float %78, float %80), !dbg !573
  %cusan_lowerV64 = ptrtoint ptr %34 to i64, !dbg !576
  %82 = add i64 %cusan_lowerV64, 4, !dbg !576
  store float %81, ptr %34, align 4, !dbg !576, !tbaa !80
  br label %83, !dbg !577

83:                                               ; preds = %73, %.preheader18
  tail call void @llvm.nvvm.barrier0(), !dbg !578
  %84 = icmp samesign ult i32 %70, 4, !dbg !546
  br i1 %84, label %.loopexit19.loopexit, label %.preheader18, !dbg !547, !llvm.loop !579

.loopexit17.loopexit:                             ; preds = %121
  br label %.loopexit17, !dbg !581

.loopexit17:                                      ; preds = %.loopexit17.loopexit, %.loopexit19
  %85 = phi float [ 0.000000e+00, %.loopexit19 ], [ %122, %.loopexit17.loopexit ], !dbg !543
  %cusan_lowerV65 = ptrtoint ptr %34 to i64, !dbg !581
  %86 = add i64 %cusan_lowerV65, 4, !dbg !581
  store float %85, ptr %34, align 4, !dbg !581, !tbaa !80
  tail call void @llvm.nvvm.barrier0(), !dbg !582
  br i1 %36, label %.loopexit16, label %.preheader.preheader, !dbg !583

.preheader.preheader:                             ; preds = %.loopexit17
  br label %.preheader, !dbg !583

87:                                               ; preds = %121, %68
  %88 = phi i32 [ %123, %121 ], [ 0, %68 ]
  %89 = phi float [ %122, %121 ], [ 0.000000e+00, %68 ]
  %90 = mul i32 %88, %21, !dbg !584
  %91 = add i32 %90, %26, !dbg !585
  %92 = icmp slt i32 %91, %1, !dbg !586
  br i1 %92, label %93, label %117, !dbg !586

93:                                               ; preds = %87
  %94 = icmp sgt i32 %91, %15, !dbg !587
  %95 = sext i32 %91 to i64, !dbg !543
  %96 = getelementptr inbounds float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %95, !dbg !543
  br i1 %94, label %115, label %97, !dbg !587

97:                                               ; preds = %93
  %cusan_lowerV66 = ptrtoint ptr %96 to i64, !dbg !588
  %98 = add i64 %cusan_lowerV66, 4, !dbg !588
  %99 = load float, ptr %96, align 4, !dbg !588, !tbaa !80
  %100 = fsub contract float %99, %67, !dbg !589
  %101 = tail call float @llvm.fma.f32(float %100, float 0x3F777313A0000000, float 5.000000e-01), !dbg !590
  %102 = tail call float @llvm.nvvm.saturate.f(float %101) #14, !dbg !590
  %103 = tail call float @llvm.nvvm.fma.rm.f(float %102, float 2.520000e+02, float 0x4168000020000000) #14, !dbg !590
  %104 = fadd float %103, 0xC168000FE0000000, !dbg !590
  %105 = fneg float %104, !dbg !590
  %106 = tail call float @llvm.fma.f32(float %100, float 0x3FF7154760000000, float %105), !dbg !590
  %107 = tail call float @llvm.fma.f32(float %100, float 0x3E54AE0C00000000, float %106), !dbg !590
  %108 = bitcast float %103 to i32, !dbg !590
  %109 = shl i32 %108, 23, !dbg !590
  %110 = bitcast i32 %109 to float, !dbg !590
  %111 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %107) #14, !dbg !590
  %112 = fmul float %111, %110, !dbg !590
  %cusan_lowerV67 = ptrtoint ptr %96 to i64, !dbg !592
  %113 = add i64 %cusan_lowerV67, 4, !dbg !592
  store float %112, ptr %96, align 4, !dbg !592, !tbaa !80
  %114 = fadd contract float %89, %112, !dbg !593
  br label %121, !dbg !594

115:                                              ; preds = %93
  %cusan_lowerV68 = ptrtoint ptr %96 to i64, !dbg !595
  %116 = add i64 %cusan_lowerV68, 4, !dbg !595
  store float 0.000000e+00, ptr %96, align 4, !dbg !595, !tbaa !80
  br label %121

117:                                              ; preds = %87
  %118 = zext nneg i32 %91 to i64, !dbg !596
  %119 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %118, !dbg !596
  %cusan_lowerV69 = ptrtoint ptr %119 to i64, !dbg !597
  %120 = add i64 %cusan_lowerV69, 4, !dbg !597
  store float 0.000000e+00, ptr %119, align 4, !dbg !597, !tbaa !80
  br label %121

121:                                              ; preds = %117, %115, %97
  %122 = phi float [ %114, %97 ], [ %89, %115 ], [ %89, %117 ], !dbg !543
  tail call void @llvm.nvvm.barrier0(), !dbg !598
  %123 = add nuw i32 %88, 1, !dbg !599
  %124 = icmp eq i32 %123, %69, !dbg !600
  br i1 %124, label %.loopexit17.loopexit, label %87, !dbg !568, !llvm.loop !601

.loopexit16.loopexit:                             ; preds = %144
  br label %.loopexit16, !dbg !603

.loopexit16:                                      ; preds = %.loopexit16.loopexit, %.loopexit17
  %125 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 8192), align 4, !dbg !603, !tbaa !80
  tail call void @llvm.nvvm.barrier0(), !dbg !604
  br i1 %25, label %.loopexit, label %126, !dbg !605

126:                                              ; preds = %.loopexit16
  %127 = mul nsw i32 %1, %16
  %128 = add nuw i32 %127, %15
  %129 = mul i32 %128, %1
  %130 = tail call i32 @llvm.umax.i32(i32 %24, i32 1)
  br label %146, !dbg !605

.preheader:                                       ; preds = %.preheader.preheader, %144
  %131 = phi i32 [ %132, %144 ], [ %21, %.preheader.preheader ]
  %132 = lshr i32 %131, 1, !dbg !606
  %133 = icmp samesign ult i32 %26, %132, !dbg !607
  br i1 %133, label %134, label %144, !dbg !607

134:                                              ; preds = %.preheader
  %135 = add nuw nsw i32 %132, %26
  %136 = zext nneg i32 %135 to i64
  %137 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 8192), i64 %136
  %cusan_lowerV70 = ptrtoint ptr %137 to i64, !dbg !608
  %138 = add i64 %cusan_lowerV70, 4, !dbg !608
  %139 = load float, ptr %137, align 4, !dbg !608, !tbaa !80
  %cusan_lowerV71 = ptrtoint ptr %34 to i64, !dbg !609
  %140 = add i64 %cusan_lowerV71, 4, !dbg !609
  %141 = load float, ptr %34, align 4, !dbg !609, !tbaa !80
  %142 = fadd contract float %139, %141, !dbg !609
  %cusan_lowerV72 = ptrtoint ptr %34 to i64, !dbg !609
  %143 = add i64 %cusan_lowerV72, 4, !dbg !609
  store float %142, ptr %34, align 4, !dbg !609, !tbaa !80
  br label %144, !dbg !610

144:                                              ; preds = %134, %.preheader
  tail call void @llvm.nvvm.barrier0(), !dbg !611
  %145 = icmp samesign ult i32 %131, 4, !dbg !612
  br i1 %145, label %.loopexit16.loopexit, label %.preheader, !dbg !583, !llvm.loop !613

146:                                              ; preds = %164, %126
  %147 = phi i32 [ 0, %126 ], [ %165, %164 ]
  %148 = mul i32 %147, %21, !dbg !615
  %149 = add i32 %148, %26, !dbg !616
  %150 = icmp slt i32 %149, %1, !dbg !617
  br i1 %150, label %151, label %164, !dbg !617

151:                                              ; preds = %146
  %152 = icmp sgt i32 %149, %15, !dbg !618
  br i1 %152, label %159, label %153, !dbg !618

153:                                              ; preds = %151
  %154 = sext i32 %149 to i64, !dbg !619
  %155 = getelementptr inbounds float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %154, !dbg !619
  %cusan_lowerV73 = ptrtoint ptr %155 to i64, !dbg !619
  %156 = add i64 %cusan_lowerV73, 4, !dbg !619
  %157 = load float, ptr %155, align 4, !dbg !619, !tbaa !80
  %158 = fdiv contract float %157, %125, !dbg !620
  br label %159, !dbg !621

159:                                              ; preds = %153, %151
  %160 = phi float [ %158, %153 ], [ 0.000000e+00, %151 ]
  %161 = add nsw i32 %149, %129, !dbg !543
  %162 = sext i32 %161 to i64, !dbg !543
  %163 = getelementptr inbounds float, ptr %0, i64 %162, !dbg !543
  %cusan_origPtrInt27 = ptrtoint ptr %0 to i64, !dbg !543
  %cusan_gepPtrInt28 = ptrtoint ptr %163 to i64, !dbg !543
  %cusan_isLocalShifted29 = lshr i64 %cusan_origPtrInt27, 48, !dbg !543
  %cusan_isLocal30 = and i64 %cusan_isLocalShifted29, 1, !dbg !543
  %cusan_dynOff31 = mul i64 %cusan_isLocal30, 8, !dbg !543
  %cusan_dynOff32 = add i64 %cusan_dynOff31, 41, !dbg !543
  %cusan_tagPart33 = lshr i64 %cusan_origPtrInt27, %cusan_dynOff32, !dbg !543
  %cusan_tag34 = and i64 %cusan_tagPart33, 63, !dbg !543
  %cusan_shiftBaseSize35 = add i64 %cusan_tag34, 3, !dbg !543
  %cusan_leastBits36 = xor i64 %cusan_origPtrInt27, %cusan_gepPtrInt28, !dbg !543
  %cusan_isInvalid37 = lshr i64 %cusan_leastBits36, %cusan_shiftBaseSize35, !dbg !543
  %cusan_isInvalidCmp38 = icmp ugt i64 %cusan_isInvalid37, 0, !dbg !543
  %cusan_isInvalidZExt39 = zext i1 %cusan_isInvalidCmp38 to i64, !dbg !543
  %cusan_isInvalidShifted40 = shl i64 %cusan_isInvalidZExt39, 63, !dbg !543
  %cusan_newGEPInt41 = or i64 %cusan_gepPtrInt28, %cusan_isInvalidShifted40, !dbg !543
  %cusan_newGEP42 = inttoptr i64 %cusan_newGEPInt41 to ptr, !dbg !543
  %cusan_ptrInt74 = ptrtoint ptr %cusan_newGEP42 to i64, !dbg !543
  %cusan_isInvalidPtr75 = icmp uge i64 %cusan_ptrInt74, -9223372036854775808, !dbg !543
  %cusan_rawPtrInt76 = and i64 %cusan_ptrInt74, -1152640029630136321, !dbg !543
  %cusan_rawPtr77 = inttoptr i64 %cusan_rawPtrInt76 to ptr, !dbg !543
  %cusan_isLocalShifted78 = lshr i64 %cusan_ptrInt74, 48, !dbg !543
  %cusan_isLocal79 = and i64 %cusan_isLocalShifted78, 1, !dbg !543
  %cusan_dynOff80 = mul i64 %cusan_isLocal79, 8, !dbg !543
  %cusan_dynOff81 = add i64 %cusan_dynOff80, 41, !dbg !543
  %cusan_ptrEpoch82 = lshr i64 %cusan_ptrInt74, 54, !dbg !543
  %cusan_ptrEpochCast83 = trunc i64 %cusan_ptrEpoch82 to i8, !dbg !543
  %cusan_isEpochInvalid84 = icmp ugt i8 %cusan_ptrEpochCast83, %cusan_epochRem, !dbg !543
  %cusan_isLocali185 = trunc i64 %cusan_isLocal79 to i1, !dbg !543
  %cusan_isEpochInvalidOrPtr86 = and i1 %cusan_isEpochInvalid84, %cusan_isLocali185, !dbg !543
  %cusan_tagPart87 = lshr i64 %cusan_ptrInt74, %cusan_dynOff81, !dbg !543
  %cusan_tag88 = and i64 %cusan_tagPart87, 63, !dbg !543
  %cusan_alignMask89 = shl i64 8, %cusan_tag88, !dbg !543
  %cusan_alignMask90 = sub i64 %cusan_alignMask89, 1, !dbg !543
  %cusan_alignMask91 = xor i64 %cusan_alignMask90, -1, !dbg !543
  %cusan_alignedPtrInt92 = and i64 %cusan_rawPtrInt76, %cusan_alignMask91, !dbg !543
  %cusan_alignedPtr93 = inttoptr i64 %cusan_alignedPtrInt92 to ptr, !dbg !543
  %cusan_exactSize94 = load i64, ptr %cusan_alignedPtr93, align 8, !dbg !543
  %cusan_bound95 = add i64 %cusan_rawPtrInt76, 4, !dbg !543
  %cusan_sizeBound96 = add i64 %cusan_alignedPtrInt92, %cusan_exactSize94, !dbg !543
  %cusan_isInvalid97 = icmp ugt i64 %cusan_bound95, %cusan_sizeBound96, !dbg !543
  %cusan_accessOff98 = sub i64 %cusan_rawPtrInt76, %cusan_alignedPtrInt92, !dbg !543
  %cusan_isInvalidLeft99 = icmp slt i64 %cusan_accessOff98, 8, !dbg !543
  %cusan_isInvalid100 = or i1 %cusan_isInvalid97, %cusan_isInvalidLeft99, !dbg !543
  %cusan_isInvalidFinal101 = or i1 %cusan_isInvalid100, %cusan_isInvalidPtr75, !dbg !543
  %cusan_isInvalidOrEpoch102 = or i1 %cusan_isInvalidFinal101, %cusan_isEpochInvalidOrPtr86, !dbg !543
  br i1 %cusan_isInvalidOrEpoch102, label %cusan_warn103, label %mem.cont104, !dbg !543, !prof !18

mem.cont104:                                      ; preds = %cusan_warn103, %159
  store float %160, ptr %cusan_rawPtr77, align 4, !dbg !543, !tbaa !80, !cusan_instrumented !13
  br label %164, !dbg !622

164:                                              ; preds = %mem.cont104, %146
  tail call void @llvm.nvvm.barrier0(), !dbg !622
  %165 = add nuw i32 %147, 1, !dbg !623
  %166 = icmp eq i32 %165, %130, !dbg !624
  br i1 %166, label %.loopexit.loopexit, label %146, !dbg !605, !llvm.loop !625

.loopexit.loopexit:                               ; preds = %164
  br label %.loopexit, !dbg !627

.loopexit:                                        ; preds = %.loopexit.loopexit, %.loopexit16, %mem.cont
  ret void, !dbg !627

cusan_warn:                                       ; preds = %2
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !535, !cusan_instrumented !13
  br label %mem.cont, !dbg !535

cusan_warn57:                                     ; preds = %45
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !553, !cusan_instrumented !13
  br label %mem.cont58, !dbg !553

cusan_warn103:                                    ; preds = %159
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !543, !cusan_instrumented !13
  br label %mem.cont104, !dbg !543
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z63kernel_compute_resolved_value_from_attention_score_tiled_matmulP6__halfPfS0_iiiii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #5 !dbg !628 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !629
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !629
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !629
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !629
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !629
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !629
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !629
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !629
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !629
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !629
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !629
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !629
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !629
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !629
  %9 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !629
  %10 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !629
  %11 = add i32 %10, %9, !dbg !629
  %12 = add i32 %cusan_tid_x, %11, !dbg !629
  %13 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !629
  %14 = mul i32 %cusan_blk_z, %13, !dbg !629
  %15 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !629
  %16 = add i32 %15, %14, !dbg !629
  %17 = add i32 %cusan_blk_x, %16, !dbg !629
  %18 = mul i32 %17, %blockSize, !dbg !629
  %19 = add i32 %12, %18, !dbg !629
  %cusan_epochIdx = urem i32 %19, 524288, !dbg !629
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !629
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !629
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !629
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !629
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !629
  %20 = add i64 %cusan_lowerV, 1, !dbg !629
  %cusan_isInvalidRight = icmp ugt i64 %20, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !629
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !629
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !629
  %cusan_isInvalid50 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !629
  br i1 %cusan_isInvalid50, label %cusan_warn, label %mem.cont, !dbg !629, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %8
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !629
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !629
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !629
  %21 = mul nsw i32 %7, %7, !dbg !629
  %22 = zext nneg i32 %21 to i64, !dbg !630
  %23 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %22, !dbg !630
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !631
  %25 = lshr i32 %24, 2, !dbg !633
  %26 = sdiv i32 %6, 4, !dbg !634
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !635
  %28 = mul i32 %7, %27, !dbg !637
  %29 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !638
  %30 = add i32 %28, %29, !dbg !640
  %31 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !641
  %32 = mul i32 %7, %31, !dbg !643
  %33 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !644
  %34 = add i32 %32, %33, !dbg !646
  %35 = add i32 %5, -1
  %36 = add i32 %35, %7
  %37 = sdiv i32 %36, %7
  %38 = icmp sgt i32 %37, 0, !dbg !647
  br i1 %38, label %39, label %.loopexit9, !dbg !648

39:                                               ; preds = %mem.cont
  %40 = icmp slt i32 %30, %3
  %41 = mul i32 %7, %29
  %42 = add i32 %41, %33
  %43 = zext i32 %42 to i64
  %44 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %43
  %45 = mul nsw i32 %3, %24
  %46 = add i32 %30, %45
  %47 = mul i32 %46, %5
  %48 = add i32 %47, %33, !dbg !648
  %49 = icmp slt i32 %34, %4
  %50 = getelementptr inbounds nuw float, ptr %23, i64 %43
  %51 = icmp sgt i32 %7, 0
  %52 = and i32 %7, 1
  %53 = icmp eq i32 %7, 1
  %54 = and i32 %7, 2147483646
  %55 = icmp eq i32 %52, 0
  br label %60, !dbg !648

.loopexit9.loopexit:                              ; preds = %113
  br label %.loopexit9, !dbg !649

.loopexit9:                                       ; preds = %.loopexit9.loopexit, %mem.cont
  %56 = phi float [ 0.000000e+00, %mem.cont ], [ %114, %.loopexit9.loopexit ], !dbg !650
  %57 = icmp slt i32 %30, %3, !dbg !649
  %58 = icmp slt i32 %34, %4
  %59 = and i1 %57, %58, !dbg !651
  br i1 %59, label %158, label %166, !dbg !651

60:                                               ; preds = %113, %39
  %61 = phi float [ 0.000000e+00, %39 ], [ %114, %113 ]
  %62 = phi i32 [ 0, %39 ], [ %115, %113 ]
  br i1 %40, label %63, label %72, !dbg !652

63:                                               ; preds = %60
  %64 = mul nsw i32 %62, %7, !dbg !653
  %65 = add i32 %64, %33, !dbg !654
  %66 = icmp ult i32 %65, %5, !dbg !655
  br i1 %66, label %67, label %72, !dbg !652

67:                                               ; preds = %63
  %68 = add i32 %48, %64
  %69 = sext i32 %68 to i64, !dbg !656
  %70 = getelementptr inbounds float, ptr %1, i64 %69, !dbg !656
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !656
  %cusan_gepPtrInt = ptrtoint ptr %70 to i64, !dbg !656
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !656
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !656
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !656
  %cusan_dynOff17 = add i64 %cusan_dynOff, 41, !dbg !656
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff17, !dbg !656
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !656
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !656
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !656
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !656
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !656
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !656
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !656
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !656
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !656
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !656
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !656
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !656
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !656
  %cusan_isLocalShifted51 = lshr i64 %cusan_ptrInt, 48, !dbg !656
  %cusan_isLocal52 = and i64 %cusan_isLocalShifted51, 1, !dbg !656
  %cusan_dynOff53 = mul i64 %cusan_isLocal52, 8, !dbg !656
  %cusan_dynOff54 = add i64 %cusan_dynOff53, 41, !dbg !656
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !656
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !656
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !656
  %cusan_isLocali1 = trunc i64 %cusan_isLocal52 to i1, !dbg !656
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !656
  %cusan_tagPart55 = lshr i64 %cusan_ptrInt, %cusan_dynOff54, !dbg !656
  %cusan_tag56 = and i64 %cusan_tagPart55, 63, !dbg !656
  %cusan_alignMask = shl i64 8, %cusan_tag56, !dbg !656
  %cusan_alignMask57 = sub i64 %cusan_alignMask, 1, !dbg !656
  %cusan_alignMask58 = xor i64 %cusan_alignMask57, -1, !dbg !656
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask58, !dbg !656
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !656
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !656
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !656
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !656
  %cusan_isInvalid59 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !656
  %cusan_accessOff60 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !656
  %cusan_isInvalidLeft61 = icmp slt i64 %cusan_accessOff60, 8, !dbg !656
  %cusan_isInvalid62 = or i1 %cusan_isInvalid59, %cusan_isInvalidLeft61, !dbg !656
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid62, %cusan_isInvalidPtr, !dbg !656
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !656
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn63, label %mem.cont64, !dbg !656, !prof !18

mem.cont64:                                       ; preds = %cusan_warn63, %67
  %71 = load float, ptr %cusan_rawPtr, align 4, !dbg !656, !tbaa !80, !cusan_instrumented !13
  br label %72, !dbg !657

72:                                               ; preds = %mem.cont64, %63, %60
  %73 = phi float [ %71, %mem.cont64 ], [ 0.000000e+00, %63 ], [ 0.000000e+00, %60 ], !dbg !658
  %cusan_lowerV65 = ptrtoint ptr %44 to i64, !dbg !658
  %74 = add i64 %cusan_lowerV65, 4, !dbg !658
  store float %73, ptr %44, align 4, !dbg !658, !tbaa !80
  br i1 %49, label %75, label %88, !dbg !659

75:                                               ; preds = %72
  %76 = mul nsw i32 %62, %7, !dbg !660
  %77 = add i32 %76, %29, !dbg !661
  %78 = icmp ult i32 %77, %5, !dbg !662
  br i1 %78, label %79, label %88, !dbg !659

79:                                               ; preds = %75
  %80 = mul i32 %77, %26, !dbg !663
  %81 = add i32 %80, %25, !dbg !664
  %82 = mul i32 %81, %4, !dbg !664
  %83 = add i32 %82, %34, !dbg !664
  %84 = sext i32 %83 to i64, !dbg !665
  %85 = getelementptr inbounds %struct.__half, ptr %2, i64 %84, !dbg !665
  %cusan_origPtrInt18 = ptrtoint ptr %2 to i64, !dbg !665
  %cusan_gepPtrInt19 = ptrtoint ptr %85 to i64, !dbg !665
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !665
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !665
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !665
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !665
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !665
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !665
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !665
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !665
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !665
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !665
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !665
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !665
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !665
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !665
  %cusan_ptrInt66 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !665
  %cusan_isInvalidPtr67 = icmp uge i64 %cusan_ptrInt66, -9223372036854775808, !dbg !665
  %cusan_rawPtrInt68 = and i64 %cusan_ptrInt66, -1152640029630136321, !dbg !665
  %cusan_rawPtr69 = inttoptr i64 %cusan_rawPtrInt68 to ptr, !dbg !665
  %cusan_isLocalShifted70 = lshr i64 %cusan_ptrInt66, 48, !dbg !665
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !665
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 8, !dbg !665
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !665
  %cusan_ptrEpoch74 = lshr i64 %cusan_ptrInt66, 54, !dbg !665
  %cusan_ptrEpochCast75 = trunc i64 %cusan_ptrEpoch74 to i8, !dbg !665
  %cusan_isEpochInvalid76 = icmp ugt i8 %cusan_ptrEpochCast75, %cusan_epochRem, !dbg !665
  %cusan_isLocali177 = trunc i64 %cusan_isLocal71 to i1, !dbg !665
  %cusan_isEpochInvalidOrPtr78 = and i1 %cusan_isEpochInvalid76, %cusan_isLocali177, !dbg !665
  %cusan_tagPart79 = lshr i64 %cusan_ptrInt66, %cusan_dynOff73, !dbg !665
  %cusan_tag80 = and i64 %cusan_tagPart79, 63, !dbg !665
  %cusan_alignMask81 = shl i64 8, %cusan_tag80, !dbg !665
  %cusan_alignMask82 = sub i64 %cusan_alignMask81, 1, !dbg !665
  %cusan_alignMask83 = xor i64 %cusan_alignMask82, -1, !dbg !665
  %cusan_alignedPtrInt84 = and i64 %cusan_rawPtrInt68, %cusan_alignMask83, !dbg !665
  %cusan_alignedPtr85 = inttoptr i64 %cusan_alignedPtrInt84 to ptr, !dbg !665
  %cusan_exactSize86 = load i64, ptr %cusan_alignedPtr85, align 8, !dbg !665
  %cusan_bound87 = add i64 %cusan_rawPtrInt68, 2, !dbg !665
  %cusan_sizeBound88 = add i64 %cusan_alignedPtrInt84, %cusan_exactSize86, !dbg !665
  %cusan_isInvalid89 = icmp ugt i64 %cusan_bound87, %cusan_sizeBound88, !dbg !665
  %cusan_accessOff90 = sub i64 %cusan_rawPtrInt68, %cusan_alignedPtrInt84, !dbg !665
  %cusan_isInvalidLeft91 = icmp slt i64 %cusan_accessOff90, 8, !dbg !665
  %cusan_isInvalid92 = or i1 %cusan_isInvalid89, %cusan_isInvalidLeft91, !dbg !665
  %cusan_isInvalidFinal93 = or i1 %cusan_isInvalid92, %cusan_isInvalidPtr67, !dbg !665
  %cusan_isInvalidOrEpoch94 = or i1 %cusan_isInvalidFinal93, %cusan_isEpochInvalidOrPtr78, !dbg !665
  br i1 %cusan_isInvalidOrEpoch94, label %cusan_warn95, label %mem.cont96, !dbg !665, !prof !18

mem.cont96:                                       ; preds = %cusan_warn95, %79
  %86 = load i16, ptr %cusan_rawPtr69, align 2, !dbg !665, !tbaa !41, !cusan_instrumented !13
  %87 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %86) #13, !dbg !666, !srcloc !64
  br label %88, !dbg !668

88:                                               ; preds = %mem.cont96, %75, %72
  %89 = phi float [ %87, %mem.cont96 ], [ 0.000000e+00, %75 ], [ 0.000000e+00, %72 ], !dbg !658
  %cusan_lowerV97 = ptrtoint ptr %50 to i64, !dbg !658
  %90 = add i64 %cusan_lowerV97, 4, !dbg !658
  store float %89, ptr %50, align 4, !dbg !658, !tbaa !80
  tail call void @llvm.nvvm.barrier0(), !dbg !669
  br i1 %51, label %91, label %113, !dbg !670

91:                                               ; preds = %88
  %92 = mul nuw nsw i32 %62, %7
  br i1 %53, label %.loopexit, label %.preheader.preheader, !dbg !670

.preheader.preheader:                             ; preds = %91
  br label %.preheader, !dbg !670

.loopexit.loopexit:                               ; preds = %154
  br label %.loopexit, !dbg !671

.loopexit:                                        ; preds = %.loopexit.loopexit, %91
  %93 = phi float [ poison, %91 ], [ %155, %.loopexit.loopexit ]
  %94 = phi float [ %61, %91 ], [ %155, %.loopexit.loopexit ]
  %95 = phi i32 [ 0, %91 ], [ %54, %.loopexit.loopexit ]
  br i1 %55, label %113, label %96, !dbg !671

96:                                               ; preds = %.loopexit
  %97 = add nuw nsw i32 %95, %92, !dbg !672
  %98 = icmp slt i32 %97, %5, !dbg !671
  br i1 %98, label %99, label %113, !dbg !671

99:                                               ; preds = %96
  %100 = add i32 %95, %41, !dbg !673
  %101 = zext i32 %100 to i64, !dbg !674
  %102 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %101, !dbg !674
  %cusan_lowerV98 = ptrtoint ptr %102 to i64, !dbg !674
  %103 = add i64 %cusan_lowerV98, 4, !dbg !674
  %104 = load float, ptr %102, align 4, !dbg !674, !tbaa !80
  %105 = mul nuw nsw i32 %95, %7, !dbg !675
  %106 = add nuw i32 %105, %33, !dbg !676
  %107 = zext i32 %106 to i64, !dbg !677
  %108 = getelementptr inbounds nuw float, ptr %23, i64 %107, !dbg !677
  %cusan_lowerV99 = ptrtoint ptr %108 to i64, !dbg !677
  %109 = add i64 %cusan_lowerV99, 4, !dbg !677
  %110 = load float, ptr %108, align 4, !dbg !677, !tbaa !80
  %111 = fmul contract float %104, %110, !dbg !678
  %112 = fadd contract float %94, %111, !dbg !679
  br label %113, !dbg !680

113:                                              ; preds = %99, %96, %.loopexit, %88
  %114 = phi float [ %61, %88 ], [ %93, %.loopexit ], [ %112, %99 ], [ %94, %96 ], !dbg !658
  tail call void @llvm.nvvm.barrier0(), !dbg !681
  %115 = add nuw nsw i32 %62, 1, !dbg !682
  %116 = icmp eq i32 %115, %37, !dbg !647
  br i1 %116, label %.loopexit9.loopexit, label %60, !dbg !648, !llvm.loop !683

.preheader:                                       ; preds = %.preheader.preheader, %154
  %117 = phi float [ %155, %154 ], [ %61, %.preheader.preheader ]
  %118 = phi i32 [ %156, %154 ], [ 0, %.preheader.preheader ]
  %119 = add nuw nsw i32 %118, %92, !dbg !672
  %120 = icmp slt i32 %119, %5, !dbg !671
  br i1 %120, label %121, label %135, !dbg !671

121:                                              ; preds = %.preheader
  %122 = add i32 %118, %41, !dbg !673
  %123 = zext i32 %122 to i64, !dbg !674
  %124 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %123, !dbg !674
  %cusan_lowerV100 = ptrtoint ptr %124 to i64, !dbg !674
  %125 = add i64 %cusan_lowerV100, 4, !dbg !674
  %126 = load float, ptr %124, align 4, !dbg !674, !tbaa !80
  %127 = mul nuw nsw i32 %118, %7, !dbg !675
  %128 = add nuw i32 %127, %33, !dbg !676
  %129 = zext i32 %128 to i64, !dbg !677
  %130 = getelementptr inbounds nuw float, ptr %23, i64 %129, !dbg !677
  %cusan_lowerV101 = ptrtoint ptr %130 to i64, !dbg !677
  %131 = add i64 %cusan_lowerV101, 4, !dbg !677
  %132 = load float, ptr %130, align 4, !dbg !677, !tbaa !80
  %133 = fmul contract float %126, %132, !dbg !678
  %134 = fadd contract float %117, %133, !dbg !679
  br label %135, !dbg !680

135:                                              ; preds = %121, %.preheader
  %136 = phi float [ %134, %121 ], [ %117, %.preheader ], !dbg !658
  %137 = or disjoint i32 %118, 1, !dbg !685
  %138 = add nuw nsw i32 %137, %92, !dbg !672
  %139 = icmp slt i32 %138, %5, !dbg !671
  br i1 %139, label %140, label %154, !dbg !671

140:                                              ; preds = %135
  %141 = add i32 %137, %41, !dbg !673
  %142 = zext i32 %141 to i64, !dbg !674
  %143 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %142, !dbg !674
  %cusan_lowerV102 = ptrtoint ptr %143 to i64, !dbg !674
  %144 = add i64 %cusan_lowerV102, 4, !dbg !674
  %145 = load float, ptr %143, align 4, !dbg !674, !tbaa !80
  %146 = mul nuw nsw i32 %137, %7, !dbg !675
  %147 = add nuw i32 %146, %33, !dbg !676
  %148 = zext i32 %147 to i64, !dbg !677
  %149 = getelementptr inbounds nuw float, ptr %23, i64 %148, !dbg !677
  %cusan_lowerV103 = ptrtoint ptr %149 to i64, !dbg !677
  %150 = add i64 %cusan_lowerV103, 4, !dbg !677
  %151 = load float, ptr %149, align 4, !dbg !677, !tbaa !80
  %152 = fmul contract float %145, %151, !dbg !678
  %153 = fadd contract float %136, %152, !dbg !679
  br label %154, !dbg !680

154:                                              ; preds = %140, %135
  %155 = phi float [ %153, %140 ], [ %136, %135 ], !dbg !658
  %156 = add nuw i32 %118, 2, !dbg !685
  %157 = icmp eq i32 %156, %54, !dbg !670
  br i1 %157, label %.loopexit.loopexit, label %.preheader, !dbg !670, !llvm.loop !686

158:                                              ; preds = %.loopexit9
  %159 = mul nsw i32 %30, %6
  %160 = add i32 %159, %24
  %161 = mul i32 %160, %4
  %162 = add nsw i32 %161, %34
  %163 = sext i32 %162 to i64
  %164 = getelementptr inbounds %struct.__half, ptr %0, i64 %163
  %cusan_origPtrInt34 = ptrtoint ptr %0 to i64, !dbg !688
  %cusan_gepPtrInt35 = ptrtoint ptr %164 to i64, !dbg !688
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !688
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !688
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !688
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !688
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !688
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !688
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !688
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !688
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !688
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !688
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !688
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !688
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !688
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !688
  %165 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %56) #13, !dbg !688, !srcloc !118
  %cusan_ptrInt104 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !690
  %cusan_isInvalidPtr105 = icmp uge i64 %cusan_ptrInt104, -9223372036854775808, !dbg !690
  %cusan_rawPtrInt106 = and i64 %cusan_ptrInt104, -1152640029630136321, !dbg !690
  %cusan_rawPtr107 = inttoptr i64 %cusan_rawPtrInt106 to ptr, !dbg !690
  %cusan_isLocalShifted108 = lshr i64 %cusan_ptrInt104, 48, !dbg !690
  %cusan_isLocal109 = and i64 %cusan_isLocalShifted108, 1, !dbg !690
  %cusan_dynOff110 = mul i64 %cusan_isLocal109, 8, !dbg !690
  %cusan_dynOff111 = add i64 %cusan_dynOff110, 41, !dbg !690
  %cusan_ptrEpoch112 = lshr i64 %cusan_ptrInt104, 54, !dbg !690
  %cusan_ptrEpochCast113 = trunc i64 %cusan_ptrEpoch112 to i8, !dbg !690
  %cusan_isEpochInvalid114 = icmp ugt i8 %cusan_ptrEpochCast113, %cusan_epochRem, !dbg !690
  %cusan_isLocali1115 = trunc i64 %cusan_isLocal109 to i1, !dbg !690
  %cusan_isEpochInvalidOrPtr116 = and i1 %cusan_isEpochInvalid114, %cusan_isLocali1115, !dbg !690
  %cusan_tagPart117 = lshr i64 %cusan_ptrInt104, %cusan_dynOff111, !dbg !690
  %cusan_tag118 = and i64 %cusan_tagPart117, 63, !dbg !690
  %cusan_alignMask119 = shl i64 8, %cusan_tag118, !dbg !690
  %cusan_alignMask120 = sub i64 %cusan_alignMask119, 1, !dbg !690
  %cusan_alignMask121 = xor i64 %cusan_alignMask120, -1, !dbg !690
  %cusan_alignedPtrInt122 = and i64 %cusan_rawPtrInt106, %cusan_alignMask121, !dbg !690
  %cusan_alignedPtr123 = inttoptr i64 %cusan_alignedPtrInt122 to ptr, !dbg !690
  %cusan_exactSize124 = load i64, ptr %cusan_alignedPtr123, align 8, !dbg !690
  %cusan_bound125 = add i64 %cusan_rawPtrInt106, 2, !dbg !690
  %cusan_sizeBound126 = add i64 %cusan_alignedPtrInt122, %cusan_exactSize124, !dbg !690
  %cusan_isInvalid127 = icmp ugt i64 %cusan_bound125, %cusan_sizeBound126, !dbg !690
  %cusan_accessOff128 = sub i64 %cusan_rawPtrInt106, %cusan_alignedPtrInt122, !dbg !690
  %cusan_isInvalidLeft129 = icmp slt i64 %cusan_accessOff128, 8, !dbg !690
  %cusan_isInvalid130 = or i1 %cusan_isInvalid127, %cusan_isInvalidLeft129, !dbg !690
  %cusan_isInvalidFinal131 = or i1 %cusan_isInvalid130, %cusan_isInvalidPtr105, !dbg !690
  %cusan_isInvalidOrEpoch132 = or i1 %cusan_isInvalidFinal131, %cusan_isEpochInvalidOrPtr116, !dbg !690
  br i1 %cusan_isInvalidOrEpoch132, label %cusan_warn133, label %mem.cont134, !dbg !690, !prof !18

mem.cont134:                                      ; preds = %cusan_warn133, %158
  store i16 %165, ptr %cusan_rawPtr107, align 2, !dbg !690, !tbaa !41, !cusan_instrumented !13
  br label %166, !dbg !691

166:                                              ; preds = %mem.cont134, %.loopexit9
  ret void, !dbg !692

cusan_warn:                                       ; preds = %8
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !629, !cusan_instrumented !13
  br label %mem.cont, !dbg !629

cusan_warn63:                                     ; preds = %67
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !656, !cusan_instrumented !13
  br label %mem.cont64, !dbg !656

cusan_warn95:                                     ; preds = %79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !665, !cusan_instrumented !13
  br label %mem.cont96, !dbg !665

cusan_warn133:                                    ; preds = %158
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !690, !cusan_instrumented !13
  br label %mem.cont134, !dbg !690
}

; Function Attrs: convergent mustprogress norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21kernel_compute_swigluP6__halfS0_S0_ii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #4 !dbg !693 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !694
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !694
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !694
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !694
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !694
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !694
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !694
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !694
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !694
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !694
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !694
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !694
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !694
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !694
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !694
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !694
  %8 = add i32 %7, %6, !dbg !694
  %9 = add i32 %cusan_tid_x, %8, !dbg !694
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !694
  %11 = mul i32 %cusan_blk_z, %10, !dbg !694
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !694
  %13 = add i32 %12, %11, !dbg !694
  %14 = add i32 %cusan_blk_x, %13, !dbg !694
  %15 = mul i32 %14, %blockSize, !dbg !694
  %16 = add i32 %9, %15, !dbg !694
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !694
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !694
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !694
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !694
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !694
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !694
  %17 = add i64 %cusan_lowerV, 1, !dbg !694
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !694
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !694
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !694
  %cusan_isInvalid36 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !694
  br i1 %cusan_isInvalid36, label %cusan_warn, label %mem.cont, !dbg !694, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !694
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !694
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !694
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !694
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !696
  %20 = mul i32 %18, %19, !dbg !698
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !699
  %22 = add i32 %20, %21, !dbg !701
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !702
  %24 = icmp slt i32 %23, %4, !dbg !704
  %25 = icmp slt i32 %22, %3
  %26 = and i1 %25, %24, !dbg !704
  br i1 %26, label %27, label %55, !dbg !704

27:                                               ; preds = %mem.cont
  %28 = mul nsw i32 %3, %23, !dbg !705
  %29 = add nsw i32 %28, %22, !dbg !706
  %30 = sext i32 %29 to i64, !dbg !707
  %31 = getelementptr inbounds %struct.__half, ptr %1, i64 %30, !dbg !707
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !707
  %cusan_gepPtrInt = ptrtoint ptr %31 to i64, !dbg !707
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !707
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !707
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !707
  %cusan_dynOff3 = add i64 %cusan_dynOff, 41, !dbg !707
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff3, !dbg !707
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !707
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !707
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !707
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !707
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !707
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !707
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !707
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !707
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !707
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !707
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !707
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !707
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !707
  %cusan_isLocalShifted37 = lshr i64 %cusan_ptrInt, 48, !dbg !707
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !707
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !707
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !707
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !707
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !707
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !707
  %cusan_isLocali1 = trunc i64 %cusan_isLocal38 to i1, !dbg !707
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !707
  %cusan_tagPart41 = lshr i64 %cusan_ptrInt, %cusan_dynOff40, !dbg !707
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !707
  %cusan_alignMask = shl i64 8, %cusan_tag42, !dbg !707
  %cusan_alignMask43 = sub i64 %cusan_alignMask, 1, !dbg !707
  %cusan_alignMask44 = xor i64 %cusan_alignMask43, -1, !dbg !707
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask44, !dbg !707
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !707
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !707
  %cusan_bound = add i64 %cusan_rawPtrInt, 2, !dbg !707
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !707
  %cusan_isInvalid45 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !707
  %cusan_accessOff46 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !707
  %cusan_isInvalidLeft47 = icmp slt i64 %cusan_accessOff46, 8, !dbg !707
  %cusan_isInvalid48 = or i1 %cusan_isInvalid45, %cusan_isInvalidLeft47, !dbg !707
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid48, %cusan_isInvalidPtr, !dbg !707
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !707
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn49, label %mem.cont50, !dbg !707, !prof !18

mem.cont50:                                       ; preds = %cusan_warn49, %27
  %32 = load i16, ptr %cusan_rawPtr, align 2, !dbg !707, !tbaa !41, !cusan_instrumented !13
  %33 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %32) #13, !dbg !708, !srcloc !64
  %34 = getelementptr inbounds %struct.__half, ptr %2, i64 %30, !dbg !710
  %cusan_origPtrInt4 = ptrtoint ptr %2 to i64, !dbg !710
  %cusan_gepPtrInt5 = ptrtoint ptr %34 to i64, !dbg !710
  %cusan_isLocalShifted6 = lshr i64 %cusan_origPtrInt4, 48, !dbg !710
  %cusan_isLocal7 = and i64 %cusan_isLocalShifted6, 1, !dbg !710
  %cusan_dynOff8 = mul i64 %cusan_isLocal7, 8, !dbg !710
  %cusan_dynOff9 = add i64 %cusan_dynOff8, 41, !dbg !710
  %cusan_tagPart10 = lshr i64 %cusan_origPtrInt4, %cusan_dynOff9, !dbg !710
  %cusan_tag11 = and i64 %cusan_tagPart10, 63, !dbg !710
  %cusan_shiftBaseSize12 = add i64 %cusan_tag11, 3, !dbg !710
  %cusan_leastBits13 = xor i64 %cusan_origPtrInt4, %cusan_gepPtrInt5, !dbg !710
  %cusan_isInvalid14 = lshr i64 %cusan_leastBits13, %cusan_shiftBaseSize12, !dbg !710
  %cusan_isInvalidCmp15 = icmp ugt i64 %cusan_isInvalid14, 0, !dbg !710
  %cusan_isInvalidZExt16 = zext i1 %cusan_isInvalidCmp15 to i64, !dbg !710
  %cusan_isInvalidShifted17 = shl i64 %cusan_isInvalidZExt16, 63, !dbg !710
  %cusan_newGEPInt18 = or i64 %cusan_gepPtrInt5, %cusan_isInvalidShifted17, !dbg !710
  %cusan_newGEP19 = inttoptr i64 %cusan_newGEPInt18 to ptr, !dbg !710
  %cusan_ptrInt51 = ptrtoint ptr %cusan_newGEP19 to i64, !dbg !710
  %cusan_isInvalidPtr52 = icmp uge i64 %cusan_ptrInt51, -9223372036854775808, !dbg !710
  %cusan_rawPtrInt53 = and i64 %cusan_ptrInt51, -1152640029630136321, !dbg !710
  %cusan_rawPtr54 = inttoptr i64 %cusan_rawPtrInt53 to ptr, !dbg !710
  %cusan_isLocalShifted55 = lshr i64 %cusan_ptrInt51, 48, !dbg !710
  %cusan_isLocal56 = and i64 %cusan_isLocalShifted55, 1, !dbg !710
  %cusan_dynOff57 = mul i64 %cusan_isLocal56, 8, !dbg !710
  %cusan_dynOff58 = add i64 %cusan_dynOff57, 41, !dbg !710
  %cusan_ptrEpoch59 = lshr i64 %cusan_ptrInt51, 54, !dbg !710
  %cusan_ptrEpochCast60 = trunc i64 %cusan_ptrEpoch59 to i8, !dbg !710
  %cusan_isEpochInvalid61 = icmp ugt i8 %cusan_ptrEpochCast60, %cusan_epochRem, !dbg !710
  %cusan_isLocali162 = trunc i64 %cusan_isLocal56 to i1, !dbg !710
  %cusan_isEpochInvalidOrPtr63 = and i1 %cusan_isEpochInvalid61, %cusan_isLocali162, !dbg !710
  %cusan_tagPart64 = lshr i64 %cusan_ptrInt51, %cusan_dynOff58, !dbg !710
  %cusan_tag65 = and i64 %cusan_tagPart64, 63, !dbg !710
  %cusan_alignMask66 = shl i64 8, %cusan_tag65, !dbg !710
  %cusan_alignMask67 = sub i64 %cusan_alignMask66, 1, !dbg !710
  %cusan_alignMask68 = xor i64 %cusan_alignMask67, -1, !dbg !710
  %cusan_alignedPtrInt69 = and i64 %cusan_rawPtrInt53, %cusan_alignMask68, !dbg !710
  %cusan_alignedPtr70 = inttoptr i64 %cusan_alignedPtrInt69 to ptr, !dbg !710
  %cusan_exactSize71 = load i64, ptr %cusan_alignedPtr70, align 8, !dbg !710
  %cusan_bound72 = add i64 %cusan_rawPtrInt53, 2, !dbg !710
  %cusan_sizeBound73 = add i64 %cusan_alignedPtrInt69, %cusan_exactSize71, !dbg !710
  %cusan_isInvalid74 = icmp ugt i64 %cusan_bound72, %cusan_sizeBound73, !dbg !710
  %cusan_accessOff75 = sub i64 %cusan_rawPtrInt53, %cusan_alignedPtrInt69, !dbg !710
  %cusan_isInvalidLeft76 = icmp slt i64 %cusan_accessOff75, 8, !dbg !710
  %cusan_isInvalid77 = or i1 %cusan_isInvalid74, %cusan_isInvalidLeft76, !dbg !710
  %cusan_isInvalidFinal78 = or i1 %cusan_isInvalid77, %cusan_isInvalidPtr52, !dbg !710
  %cusan_isInvalidOrEpoch79 = or i1 %cusan_isInvalidFinal78, %cusan_isEpochInvalidOrPtr63, !dbg !710
  br i1 %cusan_isInvalidOrEpoch79, label %cusan_warn80, label %mem.cont81, !dbg !710, !prof !18

mem.cont81:                                       ; preds = %cusan_warn80, %mem.cont50
  %35 = load i16, ptr %cusan_rawPtr54, align 2, !dbg !710, !tbaa !41, !cusan_instrumented !13
  %36 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %35) #13, !dbg !711, !srcloc !64
  %37 = fneg contract float %33, !dbg !713
  %38 = tail call float @llvm.fma.f32(float %37, float 0x3F777313A0000000, float 5.000000e-01), !dbg !715
  %39 = tail call float @llvm.nvvm.saturate.f(float %38) #14, !dbg !715
  %40 = tail call float @llvm.nvvm.fma.rm.f(float %39, float 2.520000e+02, float 0x4168000020000000) #14, !dbg !715
  %41 = fadd float %40, 0xC168000FE0000000, !dbg !715
  %42 = fneg float %41, !dbg !715
  %43 = tail call float @llvm.fma.f32(float %37, float 0x3FF7154760000000, float %42), !dbg !715
  %44 = tail call float @llvm.fma.f32(float %37, float 0x3E54AE0C00000000, float %43), !dbg !715
  %45 = bitcast float %40 to i32, !dbg !715
  %46 = shl i32 %45, 23, !dbg !715
  %47 = bitcast i32 %46 to float, !dbg !715
  %48 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %44) #14, !dbg !715
  %49 = fmul float %48, %47, !dbg !715
  %50 = fadd contract float %49, 1.000000e+00, !dbg !717
  %51 = fdiv contract float %33, %50, !dbg !718
  %52 = fmul contract float %36, %51, !dbg !719
  %53 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %52) #13, !dbg !720, !srcloc !118
  %54 = getelementptr inbounds %struct.__half, ptr %0, i64 %30, !dbg !722
  %cusan_origPtrInt20 = ptrtoint ptr %0 to i64, !dbg !723
  %cusan_gepPtrInt21 = ptrtoint ptr %54 to i64, !dbg !723
  %cusan_isLocalShifted22 = lshr i64 %cusan_origPtrInt20, 48, !dbg !723
  %cusan_isLocal23 = and i64 %cusan_isLocalShifted22, 1, !dbg !723
  %cusan_dynOff24 = mul i64 %cusan_isLocal23, 8, !dbg !723
  %cusan_dynOff25 = add i64 %cusan_dynOff24, 41, !dbg !723
  %cusan_tagPart26 = lshr i64 %cusan_origPtrInt20, %cusan_dynOff25, !dbg !723
  %cusan_tag27 = and i64 %cusan_tagPart26, 63, !dbg !723
  %cusan_shiftBaseSize28 = add i64 %cusan_tag27, 3, !dbg !723
  %cusan_leastBits29 = xor i64 %cusan_origPtrInt20, %cusan_gepPtrInt21, !dbg !723
  %cusan_isInvalid30 = lshr i64 %cusan_leastBits29, %cusan_shiftBaseSize28, !dbg !723
  %cusan_isInvalidCmp31 = icmp ugt i64 %cusan_isInvalid30, 0, !dbg !723
  %cusan_isInvalidZExt32 = zext i1 %cusan_isInvalidCmp31 to i64, !dbg !723
  %cusan_isInvalidShifted33 = shl i64 %cusan_isInvalidZExt32, 63, !dbg !723
  %cusan_newGEPInt34 = or i64 %cusan_gepPtrInt21, %cusan_isInvalidShifted33, !dbg !723
  %cusan_newGEP35 = inttoptr i64 %cusan_newGEPInt34 to ptr, !dbg !723
  %cusan_ptrInt82 = ptrtoint ptr %cusan_newGEP35 to i64, !dbg !723
  %cusan_isInvalidPtr83 = icmp uge i64 %cusan_ptrInt82, -9223372036854775808, !dbg !723
  %cusan_rawPtrInt84 = and i64 %cusan_ptrInt82, -1152640029630136321, !dbg !723
  %cusan_rawPtr85 = inttoptr i64 %cusan_rawPtrInt84 to ptr, !dbg !723
  %cusan_isLocalShifted86 = lshr i64 %cusan_ptrInt82, 48, !dbg !723
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1, !dbg !723
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8, !dbg !723
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41, !dbg !723
  %cusan_ptrEpoch90 = lshr i64 %cusan_ptrInt82, 54, !dbg !723
  %cusan_ptrEpochCast91 = trunc i64 %cusan_ptrEpoch90 to i8, !dbg !723
  %cusan_isEpochInvalid92 = icmp ugt i8 %cusan_ptrEpochCast91, %cusan_epochRem, !dbg !723
  %cusan_isLocali193 = trunc i64 %cusan_isLocal87 to i1, !dbg !723
  %cusan_isEpochInvalidOrPtr94 = and i1 %cusan_isEpochInvalid92, %cusan_isLocali193, !dbg !723
  %cusan_tagPart95 = lshr i64 %cusan_ptrInt82, %cusan_dynOff89, !dbg !723
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !723
  %cusan_alignMask97 = shl i64 8, %cusan_tag96, !dbg !723
  %cusan_alignMask98 = sub i64 %cusan_alignMask97, 1, !dbg !723
  %cusan_alignMask99 = xor i64 %cusan_alignMask98, -1, !dbg !723
  %cusan_alignedPtrInt100 = and i64 %cusan_rawPtrInt84, %cusan_alignMask99, !dbg !723
  %cusan_alignedPtr101 = inttoptr i64 %cusan_alignedPtrInt100 to ptr, !dbg !723
  %cusan_exactSize102 = load i64, ptr %cusan_alignedPtr101, align 8, !dbg !723
  %cusan_bound103 = add i64 %cusan_rawPtrInt84, 2, !dbg !723
  %cusan_sizeBound104 = add i64 %cusan_alignedPtrInt100, %cusan_exactSize102, !dbg !723
  %cusan_isInvalid105 = icmp ugt i64 %cusan_bound103, %cusan_sizeBound104, !dbg !723
  %cusan_accessOff106 = sub i64 %cusan_rawPtrInt84, %cusan_alignedPtrInt100, !dbg !723
  %cusan_isInvalidLeft107 = icmp slt i64 %cusan_accessOff106, 8, !dbg !723
  %cusan_isInvalid108 = or i1 %cusan_isInvalid105, %cusan_isInvalidLeft107, !dbg !723
  %cusan_isInvalidFinal109 = or i1 %cusan_isInvalid108, %cusan_isInvalidPtr83, !dbg !723
  %cusan_isInvalidOrEpoch110 = or i1 %cusan_isInvalidFinal109, %cusan_isEpochInvalidOrPtr94, !dbg !723
  br i1 %cusan_isInvalidOrEpoch110, label %cusan_warn111, label %mem.cont112, !dbg !723, !prof !18

mem.cont112:                                      ; preds = %cusan_warn111, %mem.cont81
  store i16 %53, ptr %cusan_rawPtr85, align 2, !dbg !723, !tbaa !41, !cusan_instrumented !13
  br label %55

55:                                               ; preds = %mem.cont112, %mem.cont
  ret void, !dbg !724

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !694, !cusan_instrumented !13
  br label %mem.cont, !dbg !694

cusan_warn49:                                     ; preds = %27
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !707, !cusan_instrumented !13
  br label %mem.cont50, !dbg !707

cusan_warn80:                                     ; preds = %mem.cont50
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !710, !cusan_instrumented !13
  br label %mem.cont81, !dbg !710

cusan_warn111:                                    ; preds = %mem.cont81
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !723, !cusan_instrumented !13
  br label %mem.cont112, !dbg !723
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #8

; Function Attrs: convergent nocallback nounwind memory(inaccessiblemem: readwrite)
declare float @llvm.nvvm.shfl.sync.down.f32(i32, float, i32, i32) #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.f(float) #10

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.f2i.rn(float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.mul.rn.f(float, float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.saturate.f(float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rm.f(float, float, float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.ftz.f(float) #10

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.add.rn.f(float, float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.round.f(float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.maxnum.f32(float, float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #8

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #11 {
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
define void @cusan_dummy_warning() local_unnamed_addr #11 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #12

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { convergent norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #3 = { convergent nocallback nounwind }
attributes #4 = { convergent mustprogress norecurse nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #5 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #7 = { convergent norecurse nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { convergent nocallback nounwind memory(inaccessiblemem: readwrite) }
attributes #10 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #11 = { alwaysinline }
attributes #12 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { convergent nounwind memory(none) }
attributes #14 = { nounwind }
attributes #15 = { nounwind memory(none) }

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
!7 = !DIFile(filename: "src/inference/inference.cu", directory: "/home/john/nvidia/llama3.cu")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "kernel_tokens_to_embeddings", scope: !7, file: !7, line: 208, type: !12, scopeLine: 208, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 209, column: 15, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 209, column: 28, scope: !11)
!22 = !DILocation(line: 209, column: 26, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 209, column: 41, scope: !11)
!26 = !DILocation(line: 209, column: 39, scope: !11)
!27 = !DILocation(line: 211, column: 37, scope: !11)
!28 = !DILocation(line: 213, column: 13, scope: !11)
!29 = !DILocation(line: 215, column: 25, scope: !11)
!30 = !DILocation(line: 216, column: 25, scope: !11)
!31 = !DILocation(line: 219, column: 16, scope: !11)
!32 = !{!33, !33, i64 0}
!33 = !{!"int", !34, i64 0}
!34 = !{!"omnipotent char", !35, i64 0}
!35 = !{!"Simple C++ TBAA"}
!36 = !DILocation(line: 219, column: 38, scope: !11)
!37 = !DILocation(line: 219, column: 46, scope: !11)
!38 = !DILocation(line: 219, column: 9, scope: !11)
!39 = !DILocation(line: 218, column: 5, scope: !11)
!40 = !DILocation(line: 218, column: 39, scope: !11)
!41 = !{!42, !42, i64 0}
!42 = !{!"short", !34, i64 0}
!43 = !DILocation(line: 222, column: 1, scope: !11)
!44 = distinct !DISubprogram(name: "kernel_compute_rms_norm", scope: !7, file: !7, line: 291, type: !12, scopeLine: 291, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!45 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !46)
!46 = distinct !DILocation(line: 294, column: 21, scope: !44)
!47 = !DILocation(line: 54, column: 3, scope: !48, inlinedAt: !49)
!48 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!49 = distinct !DILocation(line: 295, column: 24, scope: !44)
!50 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !51)
!51 = distinct !DILocation(line: 295, column: 38, scope: !44)
!52 = !DILocation(line: 295, column: 36, scope: !44)
!53 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !54)
!54 = distinct !DILocation(line: 295, column: 51, scope: !44)
!55 = !DILocation(line: 295, column: 49, scope: !44)
!56 = !DILocation(line: 297, column: 19, scope: !44)
!57 = !DILocation(line: 307, column: 45, scope: !44)
!58 = !DILocation(line: 307, column: 52, scope: !44)
!59 = !DILocation(line: 307, column: 20, scope: !44)
!60 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !63)
!61 = distinct !DISubprogram(name: "__half2float", scope: !62, file: !62, line: 705, type: !12, scopeLine: 706, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!62 = !DIFile(filename: "/opt/cuda/include/cuda_fp16.hpp", directory: "")
!63 = distinct !DILocation(line: 308, column: 32, scope: !44)
!64 = !{i64 2156907311}
!65 = !DILocation(line: 308, column: 53, scope: !44)
!66 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !67)
!67 = distinct !DILocation(line: 309, column: 32, scope: !44)
!68 = !DILocation(line: 309, column: 53, scope: !44)
!69 = !DILocation(line: 308, column: 76, scope: !44)
!70 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !71)
!71 = distinct !DILocation(line: 310, column: 32, scope: !44)
!72 = !DILocation(line: 310, column: 53, scope: !44)
!73 = !DILocation(line: 309, column: 76, scope: !44)
!74 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !75)
!75 = distinct !DILocation(line: 311, column: 32, scope: !44)
!76 = !DILocation(line: 311, column: 53, scope: !44)
!77 = !DILocation(line: 310, column: 76, scope: !44)
!78 = !DILocation(line: 308, column: 5, scope: !44)
!79 = !DILocation(line: 308, column: 30, scope: !44)
!80 = !{!81, !81, i64 0}
!81 = !{!"float", !34, i64 0}
!82 = !DILocation(line: 312, column: 5, scope: !44)
!83 = !DILocation(line: 320, column: 26, scope: !44)
!84 = !DILocation(line: 321, column: 41, scope: !44)
!85 = !DILocation(line: 321, column: 38, scope: !44)
!86 = !DILocation(line: 322, column: 9, scope: !44)
!87 = !DILocation(line: 323, column: 9, scope: !44)
!88 = !DILocation(line: 336, column: 22, scope: !44)
!89 = !DILocation(line: 337, column: 21, scope: !44)
!90 = !DILocation(line: 179, column: 1, scope: !91, inlinedAt: !93)
!91 = distinct !DISubprogram(name: "__shfl_down_sync", scope: !92, file: !92, line: 179, type: !12, scopeLine: 179, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!92 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_intrinsics.h", directory: "/home/john")
!93 = distinct !DILocation(line: 339, column: 20, scope: !44)
!94 = !DILocation(line: 339, column: 17, scope: !44)
!95 = !DILocation(line: 341, column: 26, scope: !44)
!96 = !DILocation(line: 341, column: 46, scope: !44)
!97 = !DILocation(line: 341, column: 32, scope: !44)
!98 = !DILocation(line: 343, column: 5, scope: !44)
!99 = !DILocation(line: 349, column: 31, scope: !44)
!100 = !DILocation(line: 349, column: 45, scope: !44)
!101 = !DILocation(line: 349, column: 30, scope: !44)
!102 = !DILocation(line: 349, column: 28, scope: !44)
!103 = !DILocation(line: 349, column: 23, scope: !44)
!104 = !DILocation(line: 318, column: 44, scope: !105, inlinedAt: !107)
!105 = distinct !DISubprogram(name: "sqrtf", scope: !106, file: !106, line: 318, type: !12, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!106 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!107 = distinct !DILocation(line: 349, column: 17, scope: !44)
!108 = !DILocation(line: 350, column: 25, scope: !44)
!109 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !110)
!110 = distinct !DILocation(line: 353, column: 27, scope: !44)
!111 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !112)
!112 = distinct !DILocation(line: 353, column: 50, scope: !44)
!113 = !DILocation(line: 353, column: 48, scope: !44)
!114 = !DILocation(line: 353, column: 76, scope: !44)
!115 = !DILocation(line: 549, column: 1, scope: !116, inlinedAt: !117)
!116 = distinct !DISubprogram(name: "__float2half", scope: !62, file: !62, line: 546, type: !12, scopeLine: 547, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!117 = distinct !DILocation(line: 353, column: 14, scope: !44)
!118 = !{i64 2156842571}
!119 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !120)
!120 = distinct !DILocation(line: 354, column: 27, scope: !44)
!121 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !122)
!122 = distinct !DILocation(line: 354, column: 50, scope: !44)
!123 = !DILocation(line: 354, column: 48, scope: !44)
!124 = !DILocation(line: 354, column: 76, scope: !44)
!125 = !DILocation(line: 549, column: 1, scope: !116, inlinedAt: !126)
!126 = distinct !DILocation(line: 354, column: 14, scope: !44)
!127 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !128)
!128 = distinct !DILocation(line: 355, column: 27, scope: !44)
!129 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !130)
!130 = distinct !DILocation(line: 355, column: 50, scope: !44)
!131 = !DILocation(line: 355, column: 48, scope: !44)
!132 = !DILocation(line: 355, column: 76, scope: !44)
!133 = !DILocation(line: 549, column: 1, scope: !116, inlinedAt: !134)
!134 = distinct !DILocation(line: 355, column: 14, scope: !44)
!135 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !136)
!136 = distinct !DILocation(line: 356, column: 27, scope: !44)
!137 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !138)
!138 = distinct !DILocation(line: 356, column: 50, scope: !44)
!139 = !DILocation(line: 356, column: 48, scope: !44)
!140 = !DILocation(line: 356, column: 76, scope: !44)
!141 = !DILocation(line: 549, column: 1, scope: !116, inlinedAt: !142)
!142 = distinct !DILocation(line: 356, column: 14, scope: !44)
!143 = !DILocation(line: 358, column: 53, scope: !44)
!144 = !DILocation(line: 361, column: 1, scope: !44)
!145 = distinct !DISubprogram(name: "kernel_add_norm", scope: !7, file: !7, line: 374, type: !12, scopeLine: 374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!146 = !DILocation(line: 67, column: 3, scope: !147, inlinedAt: !148)
!147 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!148 = distinct !DILocation(line: 375, column: 21, scope: !145)
!149 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !150)
!150 = distinct !DILocation(line: 376, column: 21, scope: !145)
!151 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !152)
!152 = distinct !DILocation(line: 376, column: 34, scope: !145)
!153 = !DILocation(line: 376, column: 32, scope: !145)
!154 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !155)
!155 = distinct !DILocation(line: 376, column: 47, scope: !145)
!156 = !DILocation(line: 376, column: 45, scope: !145)
!157 = !DILocation(line: 378, column: 19, scope: !145)
!158 = !DILocation(line: 381, column: 28, scope: !145)
!159 = !DILocation(line: 381, column: 35, scope: !145)
!160 = !DILocation(line: 382, column: 28, scope: !145)
!161 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !162)
!162 = distinct !DILocation(line: 382, column: 15, scope: !145)
!163 = !DILocation(line: 383, column: 28, scope: !145)
!164 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !165)
!165 = distinct !DILocation(line: 383, column: 15, scope: !145)
!166 = !DILocation(line: 384, column: 32, scope: !145)
!167 = !DILocation(line: 549, column: 1, scope: !116, inlinedAt: !168)
!168 = distinct !DILocation(line: 384, column: 17, scope: !145)
!169 = !DILocation(line: 384, column: 15, scope: !145)
!170 = !DILocation(line: 387, column: 1, scope: !145)
!171 = distinct !DISubprogram(name: "kernel_standard_tiled_gemm", scope: !7, file: !7, line: 390, type: !12, scopeLine: 391, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!172 = !DILocation(line: 405, column: 46, scope: !171)
!173 = !DILocation(line: 405, column: 34, scope: !171)
!174 = !DILocation(line: 67, column: 3, scope: !147, inlinedAt: !175)
!175 = distinct !DILocation(line: 407, column: 15, scope: !171)
!176 = !DILocation(line: 407, column: 26, scope: !171)
!177 = !DILocation(line: 54, column: 3, scope: !48, inlinedAt: !178)
!178 = distinct !DILocation(line: 407, column: 40, scope: !171)
!179 = !DILocation(line: 407, column: 38, scope: !171)
!180 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !181)
!181 = distinct !DILocation(line: 408, column: 15, scope: !171)
!182 = !DILocation(line: 408, column: 26, scope: !171)
!183 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !184)
!184 = distinct !DILocation(line: 408, column: 40, scope: !171)
!185 = !DILocation(line: 408, column: 38, scope: !171)
!186 = !DILocation(line: 414, column: 22, scope: !171)
!187 = !DILocation(line: 414, column: 27, scope: !171)
!188 = !DILocation(line: 415, column: 23, scope: !171)
!189 = !DILocation(line: 415, column: 5, scope: !171)
!190 = !DILocation(line: 410, column: 52, scope: !171)
!191 = !DILocation(line: 441, column: 13, scope: !171)
!192 = !DILocation(line: 413, column: 11, scope: !171)
!193 = !DILocation(line: 441, column: 17, scope: !171)
!194 = !DILocation(line: 417, column: 17, scope: !171)
!195 = !DILocation(line: 418, column: 43, scope: !171)
!196 = !DILocation(line: 418, column: 55, scope: !171)
!197 = !DILocation(line: 419, column: 62, scope: !171)
!198 = !DILocation(line: 274, column: 1, scope: !199, inlinedAt: !200)
!199 = distinct !DISubprogram(name: "operator=", scope: !62, file: !62, line: 273, type: !12, scopeLine: 273, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!200 = distinct !DILocation(line: 419, column: 60, scope: !171)
!201 = !DILocation(line: 420, column: 9, scope: !171)
!202 = !DILocation(line: 631, column: 1, scope: !203, inlinedAt: !204)
!203 = distinct !DISubprogram(name: "__float2half2_rn", scope: !62, file: !62, line: 628, type: !12, scopeLine: 629, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!204 = distinct !DILocation(line: 421, column: 62, scope: !171)
!205 = !{i64 2156885843, i64 2156885872, i64 2156885910}
!206 = !DILocation(line: 0, scope: !171)
!207 = !DILocation(line: 425, column: 17, scope: !171)
!208 = !DILocation(line: 426, column: 57, scope: !171)
!209 = !DILocation(line: 426, column: 69, scope: !171)
!210 = !DILocation(line: 427, column: 62, scope: !171)
!211 = !DILocation(line: 274, column: 1, scope: !199, inlinedAt: !212)
!212 = distinct !DILocation(line: 427, column: 60, scope: !171)
!213 = !DILocation(line: 428, column: 9, scope: !171)
!214 = !DILocation(line: 631, column: 1, scope: !203, inlinedAt: !215)
!215 = distinct !DILocation(line: 429, column: 62, scope: !171)
!216 = !DILocation(line: 431, column: 9, scope: !171)
!217 = !DILocation(line: 433, column: 9, scope: !171)
!218 = !DILocation(line: 437, column: 9, scope: !171)
!219 = !DILocation(line: 415, column: 64, scope: !171)
!220 = distinct !{!220, !189, !221, !222}
!221 = !DILocation(line: 438, column: 5, scope: !171)
!222 = !{!"llvm.loop.mustprogress"}
!223 = !DILocation(line: 434, column: 78, scope: !171)
!224 = !DILocation(line: 434, column: 46, scope: !171)
!225 = !DILocation(line: 5122, column: 1, scope: !226, inlinedAt: !228)
!226 = distinct !DISubprogram(name: "__half2", scope: !227, file: !227, line: 5121, type: !12, scopeLine: 5121, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!227 = !DIFile(filename: "/opt/cuda/include/cuda_fp16.h", directory: "")
!228 = distinct !DILocation(line: 5121, column: 53, scope: !229, inlinedAt: !230)
!229 = distinct !DISubprogram(name: "__half2", scope: !227, file: !227, line: 5121, type: !12, scopeLine: 5121, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!230 = distinct !DILocation(line: 434, column: 46, scope: !171)
!231 = !DILocation(line: 1492, column: 1, scope: !232, inlinedAt: !233)
!232 = distinct !DISubprogram(name: "__low2half", scope: !62, file: !62, line: 1489, type: !12, scopeLine: 1490, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!233 = distinct !DILocation(line: 434, column: 35, scope: !171)
!234 = !{i64 2157269731, i64 2157269765, i64 2157269802}
!235 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !236)
!236 = distinct !DILocation(line: 434, column: 22, scope: !171)
!237 = !DILocation(line: 434, column: 121, scope: !171)
!238 = !DILocation(line: 434, column: 133, scope: !171)
!239 = !DILocation(line: 434, column: 111, scope: !171)
!240 = !DILocation(line: 5122, column: 1, scope: !226, inlinedAt: !241)
!241 = distinct !DILocation(line: 5121, column: 53, scope: !229, inlinedAt: !242)
!242 = distinct !DILocation(line: 434, column: 111, scope: !171)
!243 = !DILocation(line: 1492, column: 1, scope: !232, inlinedAt: !244)
!244 = distinct !DILocation(line: 434, column: 100, scope: !171)
!245 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !246)
!246 = distinct !DILocation(line: 434, column: 87, scope: !171)
!247 = !DILocation(line: 434, column: 85, scope: !171)
!248 = !DILocation(line: 434, column: 19, scope: !171)
!249 = !DILocation(line: 1543, column: 1, scope: !250, inlinedAt: !251)
!250 = distinct !DISubprogram(name: "__high2half", scope: !62, file: !62, line: 1540, type: !12, scopeLine: 1541, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!251 = distinct !DILocation(line: 435, column: 35, scope: !171)
!252 = !{i64 2157306165, i64 2157306199, i64 2157306236}
!253 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !254)
!254 = distinct !DILocation(line: 435, column: 22, scope: !171)
!255 = !DILocation(line: 1543, column: 1, scope: !250, inlinedAt: !256)
!256 = distinct !DILocation(line: 435, column: 101, scope: !171)
!257 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !258)
!258 = distinct !DILocation(line: 435, column: 88, scope: !171)
!259 = !DILocation(line: 435, column: 86, scope: !171)
!260 = !DILocation(line: 435, column: 19, scope: !171)
!261 = !DILocation(line: 433, column: 40, scope: !171)
!262 = !DILocation(line: 433, column: 27, scope: !171)
!263 = distinct !{!263, !217, !264, !222}
!264 = !DILocation(line: 436, column: 9, scope: !171)
!265 = !DILocation(line: 549, column: 1, scope: !116, inlinedAt: !266)
!266 = distinct !DILocation(line: 442, column: 28, scope: !171)
!267 = !DILocation(line: 442, column: 26, scope: !171)
!268 = !DILocation(line: 443, column: 5, scope: !171)
!269 = !DILocation(line: 446, column: 1, scope: !171)
!270 = distinct !DISubprogram(name: "SiLU", scope: !7, file: !7, line: 448, type: !12, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!271 = !DILocation(line: 449, column: 26, scope: !270)
!272 = !DILocation(line: 113, column: 43, scope: !273, inlinedAt: !274)
!273 = distinct !DISubprogram(name: "expf", scope: !106, file: !106, line: 113, type: !12, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!274 = distinct !DILocation(line: 449, column: 21, scope: !270)
!275 = !DILocation(line: 449, column: 19, scope: !270)
!276 = !DILocation(line: 449, column: 14, scope: !270)
!277 = !DILocation(line: 449, column: 5, scope: !270)
!278 = distinct !DISubprogram(name: "kernel_standard_tiled_gemm_ffn_swiglu", scope: !7, file: !7, line: 452, type: !12, scopeLine: 453, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!279 = !DILocation(line: 467, column: 47, scope: !278)
!280 = !DILocation(line: 467, column: 35, scope: !278)
!281 = !DILocation(line: 468, column: 41, scope: !278)
!282 = !DILocation(line: 468, column: 53, scope: !278)
!283 = !DILocation(line: 468, column: 37, scope: !278)
!284 = !DILocation(line: 67, column: 3, scope: !147, inlinedAt: !285)
!285 = distinct !DILocation(line: 470, column: 15, scope: !278)
!286 = !DILocation(line: 470, column: 26, scope: !278)
!287 = !DILocation(line: 54, column: 3, scope: !48, inlinedAt: !288)
!288 = distinct !DILocation(line: 470, column: 40, scope: !278)
!289 = !DILocation(line: 470, column: 38, scope: !278)
!290 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !291)
!291 = distinct !DILocation(line: 471, column: 15, scope: !278)
!292 = !DILocation(line: 471, column: 26, scope: !278)
!293 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !294)
!294 = distinct !DILocation(line: 471, column: 40, scope: !278)
!295 = !DILocation(line: 471, column: 38, scope: !278)
!296 = !DILocation(line: 478, column: 22, scope: !278)
!297 = !DILocation(line: 478, column: 27, scope: !278)
!298 = !DILocation(line: 479, column: 23, scope: !278)
!299 = !DILocation(line: 479, column: 5, scope: !278)
!300 = !DILocation(line: 473, column: 52, scope: !278)
!301 = !DILocation(line: 511, column: 13, scope: !278)
!302 = !DILocation(line: 477, column: 11, scope: !278)
!303 = !DILocation(line: 476, column: 11, scope: !278)
!304 = !DILocation(line: 511, column: 17, scope: !278)
!305 = !DILocation(line: 481, column: 17, scope: !278)
!306 = !DILocation(line: 482, column: 43, scope: !278)
!307 = !DILocation(line: 482, column: 55, scope: !278)
!308 = !DILocation(line: 483, column: 62, scope: !278)
!309 = !DILocation(line: 274, column: 1, scope: !199, inlinedAt: !310)
!310 = distinct !DILocation(line: 483, column: 60, scope: !278)
!311 = !DILocation(line: 484, column: 9, scope: !278)
!312 = !DILocation(line: 631, column: 1, scope: !203, inlinedAt: !313)
!313 = distinct !DILocation(line: 485, column: 62, scope: !278)
!314 = !DILocation(line: 0, scope: !278)
!315 = !DILocation(line: 489, column: 17, scope: !278)
!316 = !DILocation(line: 490, column: 57, scope: !278)
!317 = !DILocation(line: 490, column: 69, scope: !278)
!318 = !DILocation(line: 492, column: 63, scope: !278)
!319 = !DILocation(line: 274, column: 1, scope: !199, inlinedAt: !320)
!320 = distinct !DILocation(line: 492, column: 61, scope: !278)
!321 = !DILocation(line: 493, column: 65, scope: !278)
!322 = !DILocation(line: 274, column: 1, scope: !199, inlinedAt: !323)
!323 = distinct !DILocation(line: 493, column: 63, scope: !278)
!324 = !DILocation(line: 494, column: 9, scope: !278)
!325 = !DILocation(line: 631, column: 1, scope: !203, inlinedAt: !326)
!326 = distinct !DILocation(line: 495, column: 63, scope: !278)
!327 = !DILocation(line: 264, column: 1, scope: !328, inlinedAt: !329)
!328 = distinct !DISubprogram(name: "operator=", scope: !62, file: !62, line: 263, type: !12, scopeLine: 263, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!329 = distinct !DILocation(line: 495, column: 61, scope: !278)
!330 = !DILocation(line: 498, column: 9, scope: !278)
!331 = !DILocation(line: 500, column: 9, scope: !278)
!332 = !DILocation(line: 507, column: 9, scope: !278)
!333 = !DILocation(line: 479, column: 64, scope: !278)
!334 = distinct !{!334, !299, !335, !222}
!335 = !DILocation(line: 508, column: 5, scope: !278)
!336 = !DILocation(line: 501, column: 81, scope: !278)
!337 = !DILocation(line: 501, column: 49, scope: !278)
!338 = !DILocation(line: 5122, column: 1, scope: !226, inlinedAt: !339)
!339 = distinct !DILocation(line: 5121, column: 53, scope: !229, inlinedAt: !340)
!340 = distinct !DILocation(line: 501, column: 49, scope: !278)
!341 = !DILocation(line: 1492, column: 1, scope: !232, inlinedAt: !342)
!342 = distinct !DILocation(line: 501, column: 38, scope: !278)
!343 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !344)
!344 = distinct !DILocation(line: 501, column: 25, scope: !278)
!345 = !DILocation(line: 501, column: 125, scope: !278)
!346 = !DILocation(line: 501, column: 137, scope: !278)
!347 = !DILocation(line: 501, column: 114, scope: !278)
!348 = !DILocation(line: 5122, column: 1, scope: !226, inlinedAt: !349)
!349 = distinct !DILocation(line: 5121, column: 53, scope: !229, inlinedAt: !350)
!350 = distinct !DILocation(line: 501, column: 114, scope: !278)
!351 = !DILocation(line: 1492, column: 1, scope: !232, inlinedAt: !352)
!352 = distinct !DILocation(line: 501, column: 103, scope: !278)
!353 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !354)
!354 = distinct !DILocation(line: 501, column: 90, scope: !278)
!355 = !DILocation(line: 501, column: 88, scope: !278)
!356 = !DILocation(line: 501, column: 22, scope: !278)
!357 = !DILocation(line: 1543, column: 1, scope: !250, inlinedAt: !358)
!358 = distinct !DILocation(line: 502, column: 38, scope: !278)
!359 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !360)
!360 = distinct !DILocation(line: 502, column: 25, scope: !278)
!361 = !DILocation(line: 1543, column: 1, scope: !250, inlinedAt: !362)
!362 = distinct !DILocation(line: 502, column: 104, scope: !278)
!363 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !364)
!364 = distinct !DILocation(line: 502, column: 91, scope: !278)
!365 = !DILocation(line: 502, column: 89, scope: !278)
!366 = !DILocation(line: 502, column: 22, scope: !278)
!367 = !DILocation(line: 504, column: 116, scope: !278)
!368 = !DILocation(line: 5122, column: 1, scope: !226, inlinedAt: !369)
!369 = distinct !DILocation(line: 5121, column: 53, scope: !229, inlinedAt: !370)
!370 = distinct !DILocation(line: 504, column: 116, scope: !278)
!371 = !DILocation(line: 1492, column: 1, scope: !232, inlinedAt: !372)
!372 = distinct !DILocation(line: 504, column: 105, scope: !278)
!373 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !374)
!374 = distinct !DILocation(line: 504, column: 92, scope: !278)
!375 = !DILocation(line: 504, column: 90, scope: !278)
!376 = !DILocation(line: 504, column: 24, scope: !278)
!377 = !DILocation(line: 1543, column: 1, scope: !250, inlinedAt: !378)
!378 = distinct !DILocation(line: 505, column: 106, scope: !278)
!379 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !380)
!380 = distinct !DILocation(line: 505, column: 93, scope: !278)
!381 = !DILocation(line: 505, column: 91, scope: !278)
!382 = !DILocation(line: 505, column: 24, scope: !278)
!383 = !DILocation(line: 500, column: 40, scope: !278)
!384 = !DILocation(line: 500, column: 27, scope: !278)
!385 = distinct !{!385, !331, !386, !222}
!386 = !DILocation(line: 506, column: 9, scope: !278)
!387 = !DILocation(line: 449, column: 26, scope: !270, inlinedAt: !388)
!388 = distinct !DILocation(line: 512, column: 41, scope: !278)
!389 = !DILocation(line: 113, column: 43, scope: !273, inlinedAt: !390)
!390 = distinct !DILocation(line: 449, column: 21, scope: !270, inlinedAt: !388)
!391 = !DILocation(line: 449, column: 19, scope: !270, inlinedAt: !388)
!392 = !DILocation(line: 449, column: 14, scope: !270, inlinedAt: !388)
!393 = !DILocation(line: 512, column: 58, scope: !278)
!394 = !DILocation(line: 549, column: 1, scope: !116, inlinedAt: !395)
!395 = distinct !DILocation(line: 512, column: 28, scope: !278)
!396 = !DILocation(line: 512, column: 15, scope: !278)
!397 = !DILocation(line: 512, column: 19, scope: !278)
!398 = !DILocation(line: 512, column: 9, scope: !278)
!399 = !DILocation(line: 512, column: 26, scope: !278)
!400 = !DILocation(line: 513, column: 5, scope: !278)
!401 = !DILocation(line: 516, column: 1, scope: !278)
!402 = distinct !DISubprogram(name: "kernel_rope_scaling", scope: !7, file: !7, line: 633, type: !12, scopeLine: 633, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!403 = !DILocation(line: 67, column: 3, scope: !147, inlinedAt: !404)
!404 = distinct !DILocation(line: 644, column: 21, scope: !402)
!405 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !406)
!406 = distinct !DILocation(line: 645, column: 21, scope: !402)
!407 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !408)
!408 = distinct !DILocation(line: 645, column: 34, scope: !402)
!409 = !DILocation(line: 645, column: 32, scope: !402)
!410 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !411)
!411 = distinct !DILocation(line: 645, column: 47, scope: !402)
!412 = !DILocation(line: 645, column: 45, scope: !402)
!413 = !DILocation(line: 648, column: 19, scope: !402)
!414 = !DILocation(line: 655, column: 45, scope: !402)
!415 = !DILocation(line: 655, column: 70, scope: !402)
!416 = !DILocation(line: 655, column: 22, scope: !402)
!417 = !DILocation(line: 5122, column: 1, scope: !226, inlinedAt: !418)
!418 = distinct !DILocation(line: 5121, column: 53, scope: !229, inlinedAt: !419)
!419 = distinct !DILocation(line: 655, column: 22, scope: !402)
!420 = !DILocation(line: 1492, column: 1, scope: !232, inlinedAt: !421)
!421 = distinct !DILocation(line: 658, column: 21, scope: !402)
!422 = !DILocation(line: 1543, column: 1, scope: !250, inlinedAt: !423)
!423 = distinct !DILocation(line: 659, column: 20, scope: !402)
!424 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !425)
!425 = distinct !DILocation(line: 662, column: 18, scope: !402)
!426 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !427)
!427 = distinct !DILocation(line: 663, column: 17, scope: !402)
!428 = !DILocation(line: 666, column: 66, scope: !402)
!429 = !DILocation(line: 666, column: 55, scope: !402)
!430 = !DILocation(line: 666, column: 46, scope: !402)
!431 = !DILocation(line: 666, column: 72, scope: !402)
!432 = !DILocation(line: 235, column: 54, scope: !433, inlinedAt: !434)
!433 = distinct !DISubprogram(name: "powf", scope: !106, file: !106, line: 235, type: !12, scopeLine: 235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!434 = distinct !DILocation(line: 666, column: 25, scope: !402)
!435 = !{i32 21684}
!436 = !DILocation(line: 666, column: 23, scope: !402)
!437 = !DILocation(line: 667, column: 26, scope: !402)
!438 = !DILocation(line: 667, column: 36, scope: !402)
!439 = !DILocation(line: 88, column: 10, scope: !440, inlinedAt: !441)
!440 = distinct !DISubprogram(name: "cosf", scope: !106, file: !106, line: 87, type: !12, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!441 = distinct !DILocation(line: 670, column: 22, scope: !402)
!442 = !{i64 94645755586368}
!443 = !{i32 33516, i32 33520, i32 33565, i32 33610}
!444 = distinct !{!444, !445}
!445 = !{!"llvm.loop.unroll.count", i32 1}
!446 = !DILocation(line: 311, column: 10, scope: !447, inlinedAt: !448)
!447 = distinct !DISubprogram(name: "sinf", scope: !106, file: !106, line: 310, type: !12, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!448 = distinct !DILocation(line: 671, column: 22, scope: !402)
!449 = !{i64 94645755586496}
!450 = distinct !{!450, !445}
!451 = !DILocation(line: 674, column: 32, scope: !402)
!452 = !DILocation(line: 674, column: 52, scope: !402)
!453 = !DILocation(line: 674, column: 40, scope: !402)
!454 = !DILocation(line: 675, column: 31, scope: !402)
!455 = !DILocation(line: 675, column: 51, scope: !402)
!456 = !DILocation(line: 675, column: 39, scope: !402)
!457 = !DILocation(line: 549, column: 1, scope: !116, inlinedAt: !458)
!458 = distinct !DILocation(line: 678, column: 25, scope: !402)
!459 = !DILocation(line: 549, column: 1, scope: !116, inlinedAt: !460)
!460 = distinct !DILocation(line: 679, column: 24, scope: !402)
!461 = !DILocation(line: 1555, column: 1, scope: !462, inlinedAt: !463)
!462 = distinct !DISubprogram(name: "__halves2half2", scope: !62, file: !62, line: 1552, type: !12, scopeLine: 1553, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!463 = distinct !DILocation(line: 682, column: 25, scope: !402)
!464 = !{i64 2157318307}
!465 = !DILocation(line: 274, column: 1, scope: !199, inlinedAt: !466)
!466 = distinct !DILocation(line: 685, column: 66, scope: !402)
!467 = !DILocation(line: 688, column: 1, scope: !402)
!468 = distinct !DISubprogram(name: "kernel_compute_masked_gmq_attention_scores_tiled_matmul", scope: !7, file: !7, line: 726, type: !12, scopeLine: 728, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!469 = !DILocation(line: 739, column: 46, scope: !468)
!470 = !DILocation(line: 739, column: 33, scope: !468)
!471 = !DILocation(line: 68, column: 3, scope: !472, inlinedAt: !473)
!472 = distinct !DISubprogram(name: "__fetch_builtin_z", scope: !16, file: !16, line: 68, type: !12, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!473 = distinct !DILocation(line: 741, column: 22, scope: !468)
!474 = !DILocation(line: 67, column: 3, scope: !147, inlinedAt: !475)
!475 = distinct !DILocation(line: 745, column: 15, scope: !468)
!476 = !DILocation(line: 745, column: 26, scope: !468)
!477 = !DILocation(line: 54, column: 3, scope: !48, inlinedAt: !478)
!478 = distinct !DILocation(line: 745, column: 40, scope: !468)
!479 = !DILocation(line: 745, column: 38, scope: !468)
!480 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !481)
!481 = distinct !DILocation(line: 746, column: 15, scope: !468)
!482 = !DILocation(line: 746, column: 26, scope: !468)
!483 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !484)
!484 = distinct !DILocation(line: 746, column: 40, scope: !468)
!485 = !DILocation(line: 746, column: 38, scope: !468)
!486 = !DILocation(line: 749, column: 23, scope: !468)
!487 = !DILocation(line: 749, column: 5, scope: !468)
!488 = !DILocation(line: 743, column: 27, scope: !468)
!489 = !DILocation(line: 742, column: 34, scope: !468)
!490 = !DILocation(line: 773, column: 13, scope: !468)
!491 = !DILocation(line: 748, column: 11, scope: !468)
!492 = !DILocation(line: 773, column: 17, scope: !468)
!493 = !DILocation(line: 750, column: 21, scope: !468)
!494 = !DILocation(line: 750, column: 27, scope: !468)
!495 = !DILocation(line: 750, column: 39, scope: !468)
!496 = !DILocation(line: 750, column: 54, scope: !468)
!497 = !DILocation(line: 751, column: 79, scope: !468)
!498 = !DILocation(line: 752, column: 75, scope: !468)
!499 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !500)
!500 = distinct !DILocation(line: 752, column: 62, scope: !468)
!501 = !DILocation(line: 753, column: 9, scope: !468)
!502 = !DILocation(line: 0, scope: !468)
!503 = !DILocation(line: 757, column: 21, scope: !468)
!504 = !DILocation(line: 757, column: 27, scope: !468)
!505 = !DILocation(line: 757, column: 39, scope: !468)
!506 = !DILocation(line: 757, column: 54, scope: !468)
!507 = !DILocation(line: 758, column: 82, scope: !468)
!508 = !DILocation(line: 759, column: 75, scope: !468)
!509 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !510)
!510 = distinct !DILocation(line: 759, column: 62, scope: !468)
!511 = !DILocation(line: 760, column: 9, scope: !468)
!512 = !DILocation(line: 763, column: 9, scope: !468)
!513 = !DILocation(line: 766, column: 9, scope: !468)
!514 = !DILocation(line: 767, column: 54, scope: !468)
!515 = !DILocation(line: 767, column: 22, scope: !468)
!516 = !DILocation(line: 767, column: 71, scope: !468)
!517 = !DILocation(line: 767, column: 83, scope: !468)
!518 = !DILocation(line: 767, column: 61, scope: !468)
!519 = !DILocation(line: 767, column: 59, scope: !468)
!520 = !DILocation(line: 767, column: 19, scope: !468)
!521 = !DILocation(line: 769, column: 9, scope: !468)
!522 = !DILocation(line: 749, column: 58, scope: !468)
!523 = distinct !{!523, !487, !524, !222}
!524 = !DILocation(line: 770, column: 5, scope: !468)
!525 = !DILocation(line: 766, column: 40, scope: !468)
!526 = distinct !{!526, !513, !527, !222}
!527 = !DILocation(line: 768, column: 9, scope: !468)
!528 = !DILocation(line: 318, column: 44, scope: !105, inlinedAt: !529)
!529 = distinct !DILocation(line: 774, column: 72, scope: !468)
!530 = !DILocation(line: 774, column: 70, scope: !468)
!531 = !DILocation(line: 774, column: 62, scope: !468)
!532 = !DILocation(line: 775, column: 5, scope: !468)
!533 = !DILocation(line: 778, column: 1, scope: !468)
!534 = distinct !DISubprogram(name: "kernel_masking_softmax", scope: !7, file: !7, line: 780, type: !12, scopeLine: 780, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!535 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !536)
!536 = distinct !DILocation(line: 785, column: 23, scope: !534)
!537 = !DILocation(line: 67, column: 3, scope: !147, inlinedAt: !538)
!538 = distinct !DILocation(line: 786, column: 20, scope: !534)
!539 = !DILocation(line: 788, column: 21, scope: !534)
!540 = !DILocation(line: 794, column: 23, scope: !534)
!541 = !DILocation(line: 794, column: 5, scope: !534)
!542 = !DILocation(line: 816, column: 5, scope: !534)
!543 = !DILocation(line: 0, scope: !534)
!544 = !DILocation(line: 816, column: 25, scope: !534)
!545 = !DILocation(line: 817, column: 5, scope: !534)
!546 = !DILocation(line: 819, column: 46, scope: !534)
!547 = !DILocation(line: 819, column: 5, scope: !534)
!548 = !DILocation(line: 795, column: 25, scope: !534)
!549 = !DILocation(line: 795, column: 38, scope: !534)
!550 = !DILocation(line: 797, column: 25, scope: !534)
!551 = !DILocation(line: 798, column: 29, scope: !534)
!552 = !DILocation(line: 800, column: 75, scope: !534)
!553 = !DILocation(line: 799, column: 31, scope: !534)
!554 = !DILocation(line: 802, column: 17, scope: !534)
!555 = !DILocation(line: 802, column: 34, scope: !534)
!556 = !DILocation(line: 804, column: 27, scope: !534)
!557 = !DILocation(line: 807, column: 13, scope: !534)
!558 = !DILocation(line: 808, column: 17, scope: !534)
!559 = !DILocation(line: 808, column: 34, scope: !534)
!560 = !DILocation(line: 811, column: 13, scope: !534)
!561 = !DILocation(line: 811, column: 30, scope: !534)
!562 = !DILocation(line: 813, column: 9, scope: !534)
!563 = !DILocation(line: 794, column: 69, scope: !534)
!564 = distinct !{!564, !541, !565, !222}
!565 = !DILocation(line: 814, column: 5, scope: !534)
!566 = !DILocation(line: 826, column: 24, scope: !534)
!567 = !DILocation(line: 827, column: 5, scope: !534)
!568 = !DILocation(line: 830, column: 5, scope: !534)
!569 = !DILocation(line: 819, scope: !534)
!570 = !DILocation(line: 820, column: 25, scope: !534)
!571 = !DILocation(line: 821, column: 41, scope: !534)
!572 = !DILocation(line: 821, column: 62, scope: !534)
!573 = !DILocation(line: 136, column: 55, scope: !574, inlinedAt: !575)
!574 = distinct !DISubprogram(name: "fmaxf", scope: !106, file: !106, line: 136, type: !12, scopeLine: 136, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!575 = distinct !DILocation(line: 821, column: 35, scope: !534)
!576 = !DILocation(line: 821, column: 33, scope: !534)
!577 = !DILocation(line: 822, column: 9, scope: !534)
!578 = !DILocation(line: 823, column: 9, scope: !534)
!579 = distinct !{!579, !547, !580, !222}
!580 = !DILocation(line: 824, column: 5, scope: !534)
!581 = !DILocation(line: 849, column: 25, scope: !534)
!582 = !DILocation(line: 850, column: 5, scope: !534)
!583 = !DILocation(line: 852, column: 5, scope: !534)
!584 = !DILocation(line: 831, column: 25, scope: !534)
!585 = !DILocation(line: 831, column: 38, scope: !534)
!586 = !DILocation(line: 833, column: 25, scope: !534)
!587 = !DILocation(line: 834, column: 29, scope: !534)
!588 = !DILocation(line: 836, column: 42, scope: !534)
!589 = !DILocation(line: 836, column: 59, scope: !534)
!590 = !DILocation(line: 113, column: 43, scope: !273, inlinedAt: !591)
!591 = distinct !DILocation(line: 837, column: 35, scope: !534)
!592 = !DILocation(line: 838, column: 34, scope: !534)
!593 = !DILocation(line: 839, column: 25, scope: !534)
!594 = !DILocation(line: 840, column: 13, scope: !534)
!595 = !DILocation(line: 841, column: 34, scope: !534)
!596 = !DILocation(line: 844, column: 13, scope: !534)
!597 = !DILocation(line: 844, column: 30, scope: !534)
!598 = !DILocation(line: 846, column: 9, scope: !534)
!599 = !DILocation(line: 830, column: 69, scope: !534)
!600 = !DILocation(line: 830, column: 23, scope: !534)
!601 = distinct !{!601, !568, !602, !222}
!602 = !DILocation(line: 847, column: 5, scope: !534)
!603 = !DILocation(line: 859, column: 25, scope: !534)
!604 = !DILocation(line: 860, column: 5, scope: !534)
!605 = !DILocation(line: 862, column: 5, scope: !534)
!606 = !DILocation(line: 852, scope: !534)
!607 = !DILocation(line: 853, column: 25, scope: !534)
!608 = !DILocation(line: 854, column: 36, scope: !534)
!609 = !DILocation(line: 854, column: 33, scope: !534)
!610 = !DILocation(line: 855, column: 9, scope: !534)
!611 = !DILocation(line: 856, column: 9, scope: !534)
!612 = !DILocation(line: 852, column: 46, scope: !534)
!613 = distinct !{!613, !583, !614, !222}
!614 = !DILocation(line: 857, column: 5, scope: !534)
!615 = !DILocation(line: 863, column: 25, scope: !534)
!616 = !DILocation(line: 863, column: 38, scope: !534)
!617 = !DILocation(line: 865, column: 25, scope: !534)
!618 = !DILocation(line: 866, column: 29, scope: !534)
!619 = !DILocation(line: 869, column: 49, scope: !534)
!620 = !DILocation(line: 869, column: 66, scope: !534)
!621 = !DILocation(line: 870, column: 13, scope: !534)
!622 = !DILocation(line: 876, column: 9, scope: !534)
!623 = !DILocation(line: 862, column: 69, scope: !534)
!624 = !DILocation(line: 862, column: 23, scope: !534)
!625 = distinct !{!625, !605, !626, !222}
!626 = !DILocation(line: 877, column: 5, scope: !534)
!627 = !DILocation(line: 880, column: 1, scope: !534)
!628 = distinct !DISubprogram(name: "kernel_compute_resolved_value_from_attention_score_tiled_matmul", scope: !7, file: !7, line: 882, type: !12, scopeLine: 884, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!629 = !DILocation(line: 895, column: 45, scope: !628)
!630 = !DILocation(line: 895, column: 33, scope: !628)
!631 = !DILocation(line: 68, column: 3, scope: !472, inlinedAt: !632)
!632 = distinct !DILocation(line: 897, column: 22, scope: !628)
!633 = !DILocation(line: 898, column: 34, scope: !628)
!634 = !DILocation(line: 899, column: 27, scope: !628)
!635 = !DILocation(line: 67, column: 3, scope: !147, inlinedAt: !636)
!636 = distinct !DILocation(line: 901, column: 15, scope: !628)
!637 = !DILocation(line: 901, column: 26, scope: !628)
!638 = !DILocation(line: 54, column: 3, scope: !48, inlinedAt: !639)
!639 = distinct !DILocation(line: 901, column: 40, scope: !628)
!640 = !DILocation(line: 901, column: 38, scope: !628)
!641 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !642)
!642 = distinct !DILocation(line: 902, column: 15, scope: !628)
!643 = !DILocation(line: 902, column: 26, scope: !628)
!644 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !645)
!645 = distinct !DILocation(line: 902, column: 40, scope: !628)
!646 = !DILocation(line: 902, column: 38, scope: !628)
!647 = !DILocation(line: 905, column: 23, scope: !628)
!648 = !DILocation(line: 905, column: 5, scope: !628)
!649 = !DILocation(line: 933, column: 13, scope: !628)
!650 = !DILocation(line: 904, column: 11, scope: !628)
!651 = !DILocation(line: 933, column: 17, scope: !628)
!652 = !DILocation(line: 907, column: 21, scope: !628)
!653 = !DILocation(line: 907, column: 27, scope: !628)
!654 = !DILocation(line: 907, column: 39, scope: !628)
!655 = !DILocation(line: 907, column: 54, scope: !628)
!656 = !DILocation(line: 909, column: 70, scope: !628)
!657 = !DILocation(line: 910, column: 9, scope: !628)
!658 = !DILocation(line: 0, scope: !628)
!659 = !DILocation(line: 915, column: 21, scope: !628)
!660 = !DILocation(line: 915, column: 27, scope: !628)
!661 = !DILocation(line: 915, column: 39, scope: !628)
!662 = !DILocation(line: 915, column: 54, scope: !628)
!663 = !DILocation(line: 916, column: 56, scope: !628)
!664 = !DILocation(line: 916, column: 105, scope: !628)
!665 = !DILocation(line: 917, column: 75, scope: !628)
!666 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !667)
!667 = distinct !DILocation(line: 917, column: 62, scope: !628)
!668 = !DILocation(line: 918, column: 9, scope: !628)
!669 = !DILocation(line: 921, column: 9, scope: !628)
!670 = !DILocation(line: 924, column: 9, scope: !628)
!671 = !DILocation(line: 925, column: 37, scope: !628)
!672 = !DILocation(line: 925, column: 32, scope: !628)
!673 = !DILocation(line: 926, column: 66, scope: !628)
!674 = !DILocation(line: 926, column: 26, scope: !628)
!675 = !DILocation(line: 926, column: 83, scope: !628)
!676 = !DILocation(line: 926, column: 95, scope: !628)
!677 = !DILocation(line: 926, column: 73, scope: !628)
!678 = !DILocation(line: 926, column: 71, scope: !628)
!679 = !DILocation(line: 926, column: 23, scope: !628)
!680 = !DILocation(line: 927, column: 13, scope: !628)
!681 = !DILocation(line: 929, column: 9, scope: !628)
!682 = !DILocation(line: 905, column: 58, scope: !628)
!683 = distinct !{!683, !648, !684, !222}
!684 = !DILocation(line: 930, column: 5, scope: !628)
!685 = !DILocation(line: 924, column: 40, scope: !628)
!686 = distinct !{!686, !670, !687, !222}
!687 = !DILocation(line: 928, column: 9, scope: !628)
!688 = !DILocation(line: 549, column: 1, scope: !116, inlinedAt: !689)
!689 = distinct !DILocation(line: 935, column: 30, scope: !628)
!690 = !DILocation(line: 935, column: 28, scope: !628)
!691 = !DILocation(line: 936, column: 5, scope: !628)
!692 = !DILocation(line: 937, column: 1, scope: !628)
!693 = distinct !DISubprogram(name: "kernel_compute_swiglu", scope: !7, file: !7, line: 969, type: !12, scopeLine: 971, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!694 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !695)
!695 = distinct !DILocation(line: 974, column: 21, scope: !693)
!696 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !697)
!697 = distinct !DILocation(line: 974, column: 34, scope: !693)
!698 = !DILocation(line: 974, column: 32, scope: !693)
!699 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !700)
!700 = distinct !DILocation(line: 974, column: 47, scope: !693)
!701 = !DILocation(line: 974, column: 45, scope: !693)
!702 = !DILocation(line: 67, column: 3, scope: !147, inlinedAt: !703)
!703 = distinct !DILocation(line: 975, column: 21, scope: !693)
!704 = !DILocation(line: 977, column: 19, scope: !693)
!705 = !DILocation(line: 980, column: 27, scope: !693)
!706 = !DILocation(line: 980, column: 39, scope: !693)
!707 = !DILocation(line: 982, column: 35, scope: !693)
!708 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !709)
!709 = distinct !DILocation(line: 982, column: 22, scope: !693)
!710 = !DILocation(line: 983, column: 33, scope: !693)
!711 = !DILocation(line: 708, column: 1, scope: !61, inlinedAt: !712)
!712 = distinct !DILocation(line: 983, column: 20, scope: !693)
!713 = !DILocation(line: 449, column: 26, scope: !270, inlinedAt: !714)
!714 = distinct !DILocation(line: 985, column: 34, scope: !693)
!715 = !DILocation(line: 113, column: 43, scope: !273, inlinedAt: !716)
!716 = distinct !DILocation(line: 449, column: 21, scope: !270, inlinedAt: !714)
!717 = !DILocation(line: 449, column: 19, scope: !270, inlinedAt: !714)
!718 = !DILocation(line: 449, column: 14, scope: !270, inlinedAt: !714)
!719 = !DILocation(line: 985, column: 49, scope: !693)
!720 = !DILocation(line: 549, column: 1, scope: !116, inlinedAt: !721)
!721 = distinct !DILocation(line: 985, column: 21, scope: !693)
!722 = !DILocation(line: 985, column: 5, scope: !693)
!723 = !DILocation(line: 985, column: 19, scope: !693)
!724 = !DILocation(line: 988, column: 1, scope: !693)
