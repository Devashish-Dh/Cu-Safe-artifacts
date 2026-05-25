; ModuleID = 'gaussian.dev.ll'
source_filename = "gaussian.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z4Fan1PfS_ii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid82 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid82, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !14
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !19
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !22
  %20 = mul i32 %18, %19, !dbg !25
  %21 = add i32 %20, %17, !dbg !26
  %22 = xor i32 %3, -1, !dbg !27
  %23 = add i32 %2, %22, !dbg !27
  %24 = icmp ult i32 %21, %23, !dbg !28
  br i1 %24, label %25, label %42, !dbg !28

25:                                               ; preds = %mem.cont
  %26 = add nuw i32 %21, 1, !dbg !29
  %27 = add i32 %26, %3, !dbg !30
  %28 = mul i32 %27, %2, !dbg !31
  %29 = zext i32 %28 to i64, !dbg !32
  %30 = getelementptr inbounds nuw float, ptr %1, i64 %29, !dbg !32
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !33
  %cusan_gepPtrInt = ptrtoint ptr %30 to i64, !dbg !33
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !33
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !33
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !33
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !33
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !33
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !33
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !33
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !33
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !33
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !33
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !33
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !33
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !33
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !33
  %31 = sext i32 %3 to i64, !dbg !33
  %32 = getelementptr inbounds float, ptr %cusan_newGEP, i64 %31, !dbg !33
  %cusan_origPtrInt2 = ptrtoint ptr %cusan_newGEP to i64, !dbg !34
  %cusan_gepPtrInt3 = ptrtoint ptr %32 to i64, !dbg !34
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !34
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !34
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !34
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !34
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !34
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !34
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !34
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !34
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !34
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !34
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !34
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !34
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !34
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !34
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !34
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !34
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !34
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !34
  %cusan_isLocalShifted83 = lshr i64 %cusan_ptrInt, 48, !dbg !34
  %cusan_isLocal84 = and i64 %cusan_isLocalShifted83, 1, !dbg !34
  %cusan_dynOff85 = mul i64 %cusan_isLocal84, 8, !dbg !34
  %cusan_dynOff86 = add i64 %cusan_dynOff85, 41, !dbg !34
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !34
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !34
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !34
  %cusan_isLocali1 = trunc i64 %cusan_isLocal84 to i1, !dbg !34
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !34
  %cusan_tagPart87 = lshr i64 %cusan_ptrInt, %cusan_dynOff86, !dbg !34
  %cusan_tag88 = and i64 %cusan_tagPart87, 63, !dbg !34
  %cusan_alignMask = shl i64 8, %cusan_tag88, !dbg !34
  %cusan_alignMask89 = sub i64 %cusan_alignMask, 1, !dbg !34
  %cusan_alignMask90 = xor i64 %cusan_alignMask89, -1, !dbg !34
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask90, !dbg !34
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !34
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !34
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !34
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !34
  %cusan_isInvalid91 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !34
  %cusan_accessOff92 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !34
  %cusan_isInvalidLeft93 = icmp slt i64 %cusan_accessOff92, 8, !dbg !34
  %cusan_isInvalid94 = or i1 %cusan_isInvalid91, %cusan_isInvalidLeft93, !dbg !34
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid94, %cusan_isInvalidPtr, !dbg !34
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !34
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn95, label %mem.cont96, !dbg !34, !prof !18

mem.cont96:                                       ; preds = %cusan_warn95, %25
  %33 = load float, ptr %cusan_rawPtr, align 4, !dbg !34, !tbaa !35, !cusan_instrumented !13
  %34 = mul nsw i32 %3, %2, !dbg !39
  %35 = sext i32 %34 to i64, !dbg !40
  %36 = getelementptr inbounds float, ptr %1, i64 %35, !dbg !40
  %cusan_origPtrInt18 = ptrtoint ptr %1 to i64, !dbg !41
  %cusan_gepPtrInt19 = ptrtoint ptr %36 to i64, !dbg !41
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !41
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !41
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !41
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !41
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !41
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !41
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !41
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !41
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !41
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !41
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !41
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !41
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !41
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !41
  %37 = getelementptr inbounds float, ptr %cusan_newGEP33, i64 %31, !dbg !41
  %cusan_origPtrInt34 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !42
  %cusan_gepPtrInt35 = ptrtoint ptr %37 to i64, !dbg !42
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !42
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !42
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !42
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !42
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !42
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !42
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !42
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !42
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !42
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !42
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !42
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !42
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !42
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !42
  %cusan_ptrInt97 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !42
  %cusan_isInvalidPtr98 = icmp uge i64 %cusan_ptrInt97, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt99 = and i64 %cusan_ptrInt97, -1152640029630136321, !dbg !42
  %cusan_rawPtr100 = inttoptr i64 %cusan_rawPtrInt99 to ptr, !dbg !42
  %cusan_isLocalShifted101 = lshr i64 %cusan_ptrInt97, 48, !dbg !42
  %cusan_isLocal102 = and i64 %cusan_isLocalShifted101, 1, !dbg !42
  %cusan_dynOff103 = mul i64 %cusan_isLocal102, 8, !dbg !42
  %cusan_dynOff104 = add i64 %cusan_dynOff103, 41, !dbg !42
  %cusan_ptrEpoch105 = lshr i64 %cusan_ptrInt97, 54, !dbg !42
  %cusan_ptrEpochCast106 = trunc i64 %cusan_ptrEpoch105 to i8, !dbg !42
  %cusan_isEpochInvalid107 = icmp ugt i8 %cusan_ptrEpochCast106, %cusan_epochRem, !dbg !42
  %cusan_isLocali1108 = trunc i64 %cusan_isLocal102 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr109 = and i1 %cusan_isEpochInvalid107, %cusan_isLocali1108, !dbg !42
  %cusan_tagPart110 = lshr i64 %cusan_ptrInt97, %cusan_dynOff104, !dbg !42
  %cusan_tag111 = and i64 %cusan_tagPart110, 63, !dbg !42
  %cusan_alignMask112 = shl i64 8, %cusan_tag111, !dbg !42
  %cusan_alignMask113 = sub i64 %cusan_alignMask112, 1, !dbg !42
  %cusan_alignMask114 = xor i64 %cusan_alignMask113, -1, !dbg !42
  %cusan_alignedPtrInt115 = and i64 %cusan_rawPtrInt99, %cusan_alignMask114, !dbg !42
  %cusan_alignedPtr116 = inttoptr i64 %cusan_alignedPtrInt115 to ptr, !dbg !42
  %cusan_exactSize117 = load i64, ptr %cusan_alignedPtr116, align 8, !dbg !42
  %cusan_bound118 = add i64 %cusan_rawPtrInt99, 4, !dbg !42
  %cusan_sizeBound119 = add i64 %cusan_alignedPtrInt115, %cusan_exactSize117, !dbg !42
  %cusan_isInvalid120 = icmp ugt i64 %cusan_bound118, %cusan_sizeBound119, !dbg !42
  %cusan_accessOff121 = sub i64 %cusan_rawPtrInt99, %cusan_alignedPtrInt115, !dbg !42
  %cusan_isInvalidLeft122 = icmp slt i64 %cusan_accessOff121, 8, !dbg !42
  %cusan_isInvalid123 = or i1 %cusan_isInvalid120, %cusan_isInvalidLeft122, !dbg !42
  %cusan_isInvalidFinal124 = or i1 %cusan_isInvalid123, %cusan_isInvalidPtr98, !dbg !42
  %cusan_isInvalidOrEpoch125 = or i1 %cusan_isInvalidFinal124, %cusan_isEpochInvalidOrPtr109, !dbg !42
  br i1 %cusan_isInvalidOrEpoch125, label %cusan_warn126, label %mem.cont127, !dbg !42, !prof !18

mem.cont127:                                      ; preds = %cusan_warn126, %mem.cont96
  %38 = load float, ptr %cusan_rawPtr100, align 4, !dbg !42, !tbaa !35, !cusan_instrumented !13
  %39 = fdiv contract float %33, %38, !dbg !43
  %40 = getelementptr inbounds nuw float, ptr %0, i64 %29, !dbg !44
  %cusan_origPtrInt50 = ptrtoint ptr %0 to i64, !dbg !45
  %cusan_gepPtrInt51 = ptrtoint ptr %40 to i64, !dbg !45
  %cusan_isLocalShifted52 = lshr i64 %cusan_origPtrInt50, 48, !dbg !45
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !45
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !45
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !45
  %cusan_tagPart56 = lshr i64 %cusan_origPtrInt50, %cusan_dynOff55, !dbg !45
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !45
  %cusan_shiftBaseSize58 = add i64 %cusan_tag57, 3, !dbg !45
  %cusan_leastBits59 = xor i64 %cusan_origPtrInt50, %cusan_gepPtrInt51, !dbg !45
  %cusan_isInvalid60 = lshr i64 %cusan_leastBits59, %cusan_shiftBaseSize58, !dbg !45
  %cusan_isInvalidCmp61 = icmp ugt i64 %cusan_isInvalid60, 0, !dbg !45
  %cusan_isInvalidZExt62 = zext i1 %cusan_isInvalidCmp61 to i64, !dbg !45
  %cusan_isInvalidShifted63 = shl i64 %cusan_isInvalidZExt62, 63, !dbg !45
  %cusan_newGEPInt64 = or i64 %cusan_gepPtrInt51, %cusan_isInvalidShifted63, !dbg !45
  %cusan_newGEP65 = inttoptr i64 %cusan_newGEPInt64 to ptr, !dbg !45
  %41 = getelementptr inbounds float, ptr %cusan_newGEP65, i64 %31, !dbg !45
  %cusan_origPtrInt66 = ptrtoint ptr %cusan_newGEP65 to i64, !dbg !46
  %cusan_gepPtrInt67 = ptrtoint ptr %41 to i64, !dbg !46
  %cusan_isLocalShifted68 = lshr i64 %cusan_origPtrInt66, 48, !dbg !46
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !46
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !46
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !46
  %cusan_tagPart72 = lshr i64 %cusan_origPtrInt66, %cusan_dynOff71, !dbg !46
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !46
  %cusan_shiftBaseSize74 = add i64 %cusan_tag73, 3, !dbg !46
  %cusan_leastBits75 = xor i64 %cusan_origPtrInt66, %cusan_gepPtrInt67, !dbg !46
  %cusan_isInvalid76 = lshr i64 %cusan_leastBits75, %cusan_shiftBaseSize74, !dbg !46
  %cusan_isInvalidCmp77 = icmp ugt i64 %cusan_isInvalid76, 0, !dbg !46
  %cusan_isInvalidZExt78 = zext i1 %cusan_isInvalidCmp77 to i64, !dbg !46
  %cusan_isInvalidShifted79 = shl i64 %cusan_isInvalidZExt78, 63, !dbg !46
  %cusan_newGEPInt80 = or i64 %cusan_gepPtrInt67, %cusan_isInvalidShifted79, !dbg !46
  %cusan_newGEP81 = inttoptr i64 %cusan_newGEPInt80 to ptr, !dbg !46
  %cusan_ptrInt128 = ptrtoint ptr %cusan_newGEP81 to i64, !dbg !46
  %cusan_isInvalidPtr129 = icmp uge i64 %cusan_ptrInt128, -9223372036854775808, !dbg !46
  %cusan_rawPtrInt130 = and i64 %cusan_ptrInt128, -1152640029630136321, !dbg !46
  %cusan_rawPtr131 = inttoptr i64 %cusan_rawPtrInt130 to ptr, !dbg !46
  %cusan_isLocalShifted132 = lshr i64 %cusan_ptrInt128, 48, !dbg !46
  %cusan_isLocal133 = and i64 %cusan_isLocalShifted132, 1, !dbg !46
  %cusan_dynOff134 = mul i64 %cusan_isLocal133, 8, !dbg !46
  %cusan_dynOff135 = add i64 %cusan_dynOff134, 41, !dbg !46
  %cusan_ptrEpoch136 = lshr i64 %cusan_ptrInt128, 54, !dbg !46
  %cusan_ptrEpochCast137 = trunc i64 %cusan_ptrEpoch136 to i8, !dbg !46
  %cusan_isEpochInvalid138 = icmp ugt i8 %cusan_ptrEpochCast137, %cusan_epochRem, !dbg !46
  %cusan_isLocali1139 = trunc i64 %cusan_isLocal133 to i1, !dbg !46
  %cusan_isEpochInvalidOrPtr140 = and i1 %cusan_isEpochInvalid138, %cusan_isLocali1139, !dbg !46
  %cusan_tagPart141 = lshr i64 %cusan_ptrInt128, %cusan_dynOff135, !dbg !46
  %cusan_tag142 = and i64 %cusan_tagPart141, 63, !dbg !46
  %cusan_alignMask143 = shl i64 8, %cusan_tag142, !dbg !46
  %cusan_alignMask144 = sub i64 %cusan_alignMask143, 1, !dbg !46
  %cusan_alignMask145 = xor i64 %cusan_alignMask144, -1, !dbg !46
  %cusan_alignedPtrInt146 = and i64 %cusan_rawPtrInt130, %cusan_alignMask145, !dbg !46
  %cusan_alignedPtr147 = inttoptr i64 %cusan_alignedPtrInt146 to ptr, !dbg !46
  %cusan_exactSize148 = load i64, ptr %cusan_alignedPtr147, align 8, !dbg !46
  %cusan_bound149 = add i64 %cusan_rawPtrInt130, 4, !dbg !46
  %cusan_sizeBound150 = add i64 %cusan_alignedPtrInt146, %cusan_exactSize148, !dbg !46
  %cusan_isInvalid151 = icmp ugt i64 %cusan_bound149, %cusan_sizeBound150, !dbg !46
  %cusan_accessOff152 = sub i64 %cusan_rawPtrInt130, %cusan_alignedPtrInt146, !dbg !46
  %cusan_isInvalidLeft153 = icmp slt i64 %cusan_accessOff152, 8, !dbg !46
  %cusan_isInvalid154 = or i1 %cusan_isInvalid151, %cusan_isInvalidLeft153, !dbg !46
  %cusan_isInvalidFinal155 = or i1 %cusan_isInvalid154, %cusan_isInvalidPtr129, !dbg !46
  %cusan_isInvalidOrEpoch156 = or i1 %cusan_isInvalidFinal155, %cusan_isEpochInvalidOrPtr140, !dbg !46
  br i1 %cusan_isInvalidOrEpoch156, label %cusan_warn157, label %mem.cont158, !dbg !46, !prof !18

mem.cont158:                                      ; preds = %cusan_warn157, %mem.cont127
  store float %39, ptr %cusan_rawPtr131, align 4, !dbg !46, !tbaa !35, !cusan_instrumented !13
  br label %42, !dbg !47

42:                                               ; preds = %mem.cont158, %mem.cont
  ret void, !dbg !47

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn95:                                     ; preds = %25
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !34, !cusan_instrumented !13
  br label %mem.cont96, !dbg !34

cusan_warn126:                                    ; preds = %mem.cont96
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !13
  br label %mem.cont127, !dbg !42

cusan_warn157:                                    ; preds = %mem.cont127
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !46, !cusan_instrumented !13
  br label %mem.cont158, !dbg !46
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z4Fan2PfS_S_iii(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, ptr noundef captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !48 {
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
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !49
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !49
  %9 = add i32 %8, %7, !dbg !49
  %10 = add i32 %cusan_tid_x, %9, !dbg !49
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !49
  %12 = mul i32 %cusan_blk_z, %11, !dbg !49
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !49
  %14 = add i32 %13, %12, !dbg !49
  %15 = add i32 %cusan_blk_x, %14, !dbg !49
  %16 = mul i32 %15, %blockSize, !dbg !49
  %17 = add i32 %10, %16, !dbg !49
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !49
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !49
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !49
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !49
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !49
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !49
  %18 = add i64 %cusan_lowerV, 1, !dbg !49
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !49
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !49
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !49
  %cusan_isInvalid83 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !49
  br i1 %cusan_isInvalid83, label %cusan_warn, label %mem.cont, !dbg !49, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !49
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !49
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !49
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !49
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !51
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !53
  %22 = mul i32 %20, %21, !dbg !55
  %23 = add i32 %22, %19, !dbg !56
  %24 = xor i32 %5, -1, !dbg !57
  %25 = add i32 %3, %24, !dbg !57
  %26 = icmp ult i32 %23, %25, !dbg !58
  br i1 %26, label %27, label %67, !dbg !58

27:                                               ; preds = %mem.cont
  %28 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !59
  %29 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !62
  %30 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !65
  %31 = mul nuw nsw i32 %29, %30, !dbg !68
  %32 = add nuw nsw i32 %31, %28, !dbg !69
  %33 = sub nsw i32 %3, %5, !dbg !70
  %34 = icmp ult i32 %32, %33, !dbg !71
  br i1 %34, label %35, label %67, !dbg !71

35:                                               ; preds = %27
  %36 = add nuw nsw i32 %23, 1, !dbg !72
  %37 = add nsw i32 %36, %5, !dbg !73
  %38 = mul nsw i32 %37, %3, !dbg !74
  %39 = add nsw i32 %38, %5, !dbg !75
  %40 = sext i32 %39 to i64, !dbg !76
  %41 = getelementptr inbounds float, ptr %0, i64 %40, !dbg !76
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !76
  %cusan_gepPtrInt = ptrtoint ptr %41 to i64, !dbg !76
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !76
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !76
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !76
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !76
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !76
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !76
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !76
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !76
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !76
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !76
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !76
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !76
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !76
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !76
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !76
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !76
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !76
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !76
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt, 48, !dbg !76
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !76
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !76
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !76
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !76
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !76
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !76
  %cusan_isLocali1 = trunc i64 %cusan_isLocal85 to i1, !dbg !76
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !76
  %cusan_tagPart88 = lshr i64 %cusan_ptrInt, %cusan_dynOff87, !dbg !76
  %cusan_tag89 = and i64 %cusan_tagPart88, 63, !dbg !76
  %cusan_alignMask = shl i64 8, %cusan_tag89, !dbg !76
  %cusan_alignMask90 = sub i64 %cusan_alignMask, 1, !dbg !76
  %cusan_alignMask91 = xor i64 %cusan_alignMask90, -1, !dbg !76
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask91, !dbg !76
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !76
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !76
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !76
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !76
  %cusan_isInvalid92 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !76
  %cusan_accessOff93 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !76
  %cusan_isInvalidLeft94 = icmp slt i64 %cusan_accessOff93, 8, !dbg !76
  %cusan_isInvalid95 = or i1 %cusan_isInvalid92, %cusan_isInvalidLeft94, !dbg !76
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid95, %cusan_isInvalidPtr, !dbg !76
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !76
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn96, label %mem.cont97, !dbg !76, !prof !18

mem.cont97:                                       ; preds = %cusan_warn96, %35
  %42 = load float, ptr %cusan_rawPtr, align 4, !dbg !76, !tbaa !35, !cusan_instrumented !13
  %43 = mul nsw i32 %5, %3, !dbg !77
  %44 = add nsw i32 %5, %32, !dbg !78
  %45 = add nsw i32 %43, %44, !dbg !79
  %46 = sext i32 %45 to i64, !dbg !80
  %47 = getelementptr inbounds float, ptr %1, i64 %46, !dbg !80
  %cusan_origPtrInt3 = ptrtoint ptr %1 to i64, !dbg !80
  %cusan_gepPtrInt4 = ptrtoint ptr %47 to i64, !dbg !80
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !80
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !80
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !80
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !80
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !80
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !80
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !80
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !80
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !80
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !80
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !80
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !80
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !80
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !80
  %cusan_ptrInt98 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !80
  %cusan_isInvalidPtr99 = icmp uge i64 %cusan_ptrInt98, -9223372036854775808, !dbg !80
  %cusan_rawPtrInt100 = and i64 %cusan_ptrInt98, -1152640029630136321, !dbg !80
  %cusan_rawPtr101 = inttoptr i64 %cusan_rawPtrInt100 to ptr, !dbg !80
  %cusan_isLocalShifted102 = lshr i64 %cusan_ptrInt98, 48, !dbg !80
  %cusan_isLocal103 = and i64 %cusan_isLocalShifted102, 1, !dbg !80
  %cusan_dynOff104 = mul i64 %cusan_isLocal103, 8, !dbg !80
  %cusan_dynOff105 = add i64 %cusan_dynOff104, 41, !dbg !80
  %cusan_ptrEpoch106 = lshr i64 %cusan_ptrInt98, 54, !dbg !80
  %cusan_ptrEpochCast107 = trunc i64 %cusan_ptrEpoch106 to i8, !dbg !80
  %cusan_isEpochInvalid108 = icmp ugt i8 %cusan_ptrEpochCast107, %cusan_epochRem, !dbg !80
  %cusan_isLocali1109 = trunc i64 %cusan_isLocal103 to i1, !dbg !80
  %cusan_isEpochInvalidOrPtr110 = and i1 %cusan_isEpochInvalid108, %cusan_isLocali1109, !dbg !80
  %cusan_tagPart111 = lshr i64 %cusan_ptrInt98, %cusan_dynOff105, !dbg !80
  %cusan_tag112 = and i64 %cusan_tagPart111, 63, !dbg !80
  %cusan_alignMask113 = shl i64 8, %cusan_tag112, !dbg !80
  %cusan_alignMask114 = sub i64 %cusan_alignMask113, 1, !dbg !80
  %cusan_alignMask115 = xor i64 %cusan_alignMask114, -1, !dbg !80
  %cusan_alignedPtrInt116 = and i64 %cusan_rawPtrInt100, %cusan_alignMask115, !dbg !80
  %cusan_alignedPtr117 = inttoptr i64 %cusan_alignedPtrInt116 to ptr, !dbg !80
  %cusan_exactSize118 = load i64, ptr %cusan_alignedPtr117, align 8, !dbg !80
  %cusan_bound119 = add i64 %cusan_rawPtrInt100, 4, !dbg !80
  %cusan_sizeBound120 = add i64 %cusan_alignedPtrInt116, %cusan_exactSize118, !dbg !80
  %cusan_isInvalid121 = icmp ugt i64 %cusan_bound119, %cusan_sizeBound120, !dbg !80
  %cusan_accessOff122 = sub i64 %cusan_rawPtrInt100, %cusan_alignedPtrInt116, !dbg !80
  %cusan_isInvalidLeft123 = icmp slt i64 %cusan_accessOff122, 8, !dbg !80
  %cusan_isInvalid124 = or i1 %cusan_isInvalid121, %cusan_isInvalidLeft123, !dbg !80
  %cusan_isInvalidFinal125 = or i1 %cusan_isInvalid124, %cusan_isInvalidPtr99, !dbg !80
  %cusan_isInvalidOrEpoch126 = or i1 %cusan_isInvalidFinal125, %cusan_isEpochInvalidOrPtr110, !dbg !80
  br i1 %cusan_isInvalidOrEpoch126, label %cusan_warn127, label %mem.cont128, !dbg !80, !prof !18

mem.cont128:                                      ; preds = %cusan_warn127, %mem.cont97
  %48 = load float, ptr %cusan_rawPtr101, align 4, !dbg !80, !tbaa !35, !cusan_instrumented !13
  %49 = fmul contract float %42, %48, !dbg !81
  %50 = add nsw i32 %38, %44, !dbg !82
  %51 = sext i32 %50 to i64, !dbg !83
  %52 = getelementptr inbounds float, ptr %1, i64 %51, !dbg !83
  %cusan_origPtrInt19 = ptrtoint ptr %1 to i64, !dbg !84
  %cusan_gepPtrInt20 = ptrtoint ptr %52 to i64, !dbg !84
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !84
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !84
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !84
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !84
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !84
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !84
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !84
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !84
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !84
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !84
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !84
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !84
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !84
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !84
  %cusan_ptrInt129 = ptrtoint ptr %52 to i64, !dbg !84
  %cusan_isInvalidPtr130 = icmp uge i64 %cusan_ptrInt129, -9223372036854775808, !dbg !84
  %cusan_rawPtrInt131 = and i64 %cusan_ptrInt129, -1152640029630136321, !dbg !84
  %cusan_rawPtr132 = inttoptr i64 %cusan_rawPtrInt131 to ptr, !dbg !84
  %cusan_isLocalShifted133 = lshr i64 %cusan_ptrInt129, 48, !dbg !84
  %cusan_isLocal134 = and i64 %cusan_isLocalShifted133, 1, !dbg !84
  %cusan_dynOff135 = mul i64 %cusan_isLocal134, 8, !dbg !84
  %cusan_dynOff136 = add i64 %cusan_dynOff135, 41, !dbg !84
  %cusan_ptrEpoch137 = lshr i64 %cusan_ptrInt129, 54, !dbg !84
  %cusan_ptrEpochCast138 = trunc i64 %cusan_ptrEpoch137 to i8, !dbg !84
  %cusan_isEpochInvalid139 = icmp ugt i8 %cusan_ptrEpochCast138, %cusan_epochRem, !dbg !84
  %cusan_isLocali1140 = trunc i64 %cusan_isLocal134 to i1, !dbg !84
  %cusan_isEpochInvalidOrPtr141 = and i1 %cusan_isEpochInvalid139, %cusan_isLocali1140, !dbg !84
  %cusan_tagPart142 = lshr i64 %cusan_ptrInt129, %cusan_dynOff136, !dbg !84
  %cusan_tag143 = and i64 %cusan_tagPart142, 63, !dbg !84
  %cusan_alignMask144 = shl i64 8, %cusan_tag143, !dbg !84
  %cusan_alignMask145 = sub i64 %cusan_alignMask144, 1, !dbg !84
  %cusan_alignMask146 = xor i64 %cusan_alignMask145, -1, !dbg !84
  %cusan_alignedPtrInt147 = and i64 %cusan_rawPtrInt131, %cusan_alignMask146, !dbg !84
  %cusan_alignedPtr148 = inttoptr i64 %cusan_alignedPtrInt147 to ptr, !dbg !84
  %cusan_exactSize149 = load i64, ptr %cusan_alignedPtr148, align 8, !dbg !84
  %cusan_bound150 = add i64 %cusan_rawPtrInt131, 4, !dbg !84
  %cusan_sizeBound151 = add i64 %cusan_alignedPtrInt147, %cusan_exactSize149, !dbg !84
  %cusan_isInvalid152 = icmp ugt i64 %cusan_bound150, %cusan_sizeBound151, !dbg !84
  %cusan_accessOff153 = sub i64 %cusan_rawPtrInt131, %cusan_alignedPtrInt147, !dbg !84
  %cusan_isInvalidLeft154 = icmp slt i64 %cusan_accessOff153, 8, !dbg !84
  %cusan_isInvalid155 = or i1 %cusan_isInvalid152, %cusan_isInvalidLeft154, !dbg !84
  %cusan_isInvalidFinal156 = or i1 %cusan_isInvalid155, %cusan_isInvalidPtr130, !dbg !84
  %cusan_isInvalidOrEpoch157 = or i1 %cusan_isInvalidFinal156, %cusan_isEpochInvalidOrPtr141, !dbg !84
  br i1 %cusan_isInvalidOrEpoch157, label %cusan_warn158, label %mem.cont159, !dbg !84, !prof !18

mem.cont159:                                      ; preds = %cusan_warn158, %mem.cont128
  %53 = load float, ptr %cusan_rawPtr132, align 4, !dbg !84, !tbaa !35, !cusan_instrumented !13
  %54 = fsub contract float %53, %49, !dbg !84
  %cusan_ptrInt160 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !84
  %cusan_isInvalidPtr161 = icmp uge i64 %cusan_ptrInt160, -9223372036854775808, !dbg !84
  %cusan_rawPtrInt162 = and i64 %cusan_ptrInt160, -1152640029630136321, !dbg !84
  %cusan_rawPtr163 = inttoptr i64 %cusan_rawPtrInt162 to ptr, !dbg !84
  %cusan_isLocalShifted164 = lshr i64 %cusan_ptrInt160, 48, !dbg !84
  %cusan_isLocal165 = and i64 %cusan_isLocalShifted164, 1, !dbg !84
  %cusan_dynOff166 = mul i64 %cusan_isLocal165, 8, !dbg !84
  %cusan_dynOff167 = add i64 %cusan_dynOff166, 41, !dbg !84
  %cusan_ptrEpoch168 = lshr i64 %cusan_ptrInt160, 54, !dbg !84
  %cusan_ptrEpochCast169 = trunc i64 %cusan_ptrEpoch168 to i8, !dbg !84
  %cusan_isEpochInvalid170 = icmp ugt i8 %cusan_ptrEpochCast169, %cusan_epochRem, !dbg !84
  %cusan_isLocali1171 = trunc i64 %cusan_isLocal165 to i1, !dbg !84
  %cusan_isEpochInvalidOrPtr172 = and i1 %cusan_isEpochInvalid170, %cusan_isLocali1171, !dbg !84
  %cusan_tagPart173 = lshr i64 %cusan_ptrInt160, %cusan_dynOff167, !dbg !84
  %cusan_tag174 = and i64 %cusan_tagPart173, 63, !dbg !84
  %cusan_alignMask175 = shl i64 8, %cusan_tag174, !dbg !84
  %cusan_alignMask176 = sub i64 %cusan_alignMask175, 1, !dbg !84
  %cusan_alignMask177 = xor i64 %cusan_alignMask176, -1, !dbg !84
  %cusan_alignedPtrInt178 = and i64 %cusan_rawPtrInt162, %cusan_alignMask177, !dbg !84
  %cusan_alignedPtr179 = inttoptr i64 %cusan_alignedPtrInt178 to ptr, !dbg !84
  %cusan_exactSize180 = load i64, ptr %cusan_alignedPtr179, align 8, !dbg !84
  %cusan_bound181 = add i64 %cusan_rawPtrInt162, 4, !dbg !84
  %cusan_sizeBound182 = add i64 %cusan_alignedPtrInt178, %cusan_exactSize180, !dbg !84
  %cusan_isInvalid183 = icmp ugt i64 %cusan_bound181, %cusan_sizeBound182, !dbg !84
  %cusan_accessOff184 = sub i64 %cusan_rawPtrInt162, %cusan_alignedPtrInt178, !dbg !84
  %cusan_isInvalidLeft185 = icmp slt i64 %cusan_accessOff184, 8, !dbg !84
  %cusan_isInvalid186 = or i1 %cusan_isInvalid183, %cusan_isInvalidLeft185, !dbg !84
  %cusan_isInvalidFinal187 = or i1 %cusan_isInvalid186, %cusan_isInvalidPtr161, !dbg !84
  %cusan_isInvalidOrEpoch188 = or i1 %cusan_isInvalidFinal187, %cusan_isEpochInvalidOrPtr172, !dbg !84
  br i1 %cusan_isInvalidOrEpoch188, label %cusan_warn189, label %mem.cont190, !dbg !84, !prof !18

mem.cont190:                                      ; preds = %cusan_warn189, %mem.cont159
  store float %54, ptr %cusan_rawPtr163, align 4, !dbg !84, !tbaa !35, !cusan_instrumented !13
  %55 = icmp eq i32 %32, 0, !dbg !85
  br i1 %55, label %56, label %67, !dbg !85

56:                                               ; preds = %mem.cont190
  %57 = getelementptr inbounds float, ptr %0, i64 %51, !dbg !86
  %cusan_origPtrInt35 = ptrtoint ptr %0 to i64, !dbg !86
  %cusan_gepPtrInt36 = ptrtoint ptr %57 to i64, !dbg !86
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !86
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !86
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !86
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !86
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !86
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !86
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !86
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !86
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !86
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !86
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !86
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !86
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !86
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !86
  %cusan_ptrInt191 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !86
  %cusan_isInvalidPtr192 = icmp uge i64 %cusan_ptrInt191, -9223372036854775808, !dbg !86
  %cusan_rawPtrInt193 = and i64 %cusan_ptrInt191, -1152640029630136321, !dbg !86
  %cusan_rawPtr194 = inttoptr i64 %cusan_rawPtrInt193 to ptr, !dbg !86
  %cusan_isLocalShifted195 = lshr i64 %cusan_ptrInt191, 48, !dbg !86
  %cusan_isLocal196 = and i64 %cusan_isLocalShifted195, 1, !dbg !86
  %cusan_dynOff197 = mul i64 %cusan_isLocal196, 8, !dbg !86
  %cusan_dynOff198 = add i64 %cusan_dynOff197, 41, !dbg !86
  %cusan_ptrEpoch199 = lshr i64 %cusan_ptrInt191, 54, !dbg !86
  %cusan_ptrEpochCast200 = trunc i64 %cusan_ptrEpoch199 to i8, !dbg !86
  %cusan_isEpochInvalid201 = icmp ugt i8 %cusan_ptrEpochCast200, %cusan_epochRem, !dbg !86
  %cusan_isLocali1202 = trunc i64 %cusan_isLocal196 to i1, !dbg !86
  %cusan_isEpochInvalidOrPtr203 = and i1 %cusan_isEpochInvalid201, %cusan_isLocali1202, !dbg !86
  %cusan_tagPart204 = lshr i64 %cusan_ptrInt191, %cusan_dynOff198, !dbg !86
  %cusan_tag205 = and i64 %cusan_tagPart204, 63, !dbg !86
  %cusan_alignMask206 = shl i64 8, %cusan_tag205, !dbg !86
  %cusan_alignMask207 = sub i64 %cusan_alignMask206, 1, !dbg !86
  %cusan_alignMask208 = xor i64 %cusan_alignMask207, -1, !dbg !86
  %cusan_alignedPtrInt209 = and i64 %cusan_rawPtrInt193, %cusan_alignMask208, !dbg !86
  %cusan_alignedPtr210 = inttoptr i64 %cusan_alignedPtrInt209 to ptr, !dbg !86
  %cusan_exactSize211 = load i64, ptr %cusan_alignedPtr210, align 8, !dbg !86
  %cusan_bound212 = add i64 %cusan_rawPtrInt193, 4, !dbg !86
  %cusan_sizeBound213 = add i64 %cusan_alignedPtrInt209, %cusan_exactSize211, !dbg !86
  %cusan_isInvalid214 = icmp ugt i64 %cusan_bound212, %cusan_sizeBound213, !dbg !86
  %cusan_accessOff215 = sub i64 %cusan_rawPtrInt193, %cusan_alignedPtrInt209, !dbg !86
  %cusan_isInvalidLeft216 = icmp slt i64 %cusan_accessOff215, 8, !dbg !86
  %cusan_isInvalid217 = or i1 %cusan_isInvalid214, %cusan_isInvalidLeft216, !dbg !86
  %cusan_isInvalidFinal218 = or i1 %cusan_isInvalid217, %cusan_isInvalidPtr192, !dbg !86
  %cusan_isInvalidOrEpoch219 = or i1 %cusan_isInvalidFinal218, %cusan_isEpochInvalidOrPtr203, !dbg !86
  br i1 %cusan_isInvalidOrEpoch219, label %cusan_warn220, label %mem.cont221, !dbg !86, !prof !18

mem.cont221:                                      ; preds = %cusan_warn220, %56
  %58 = load float, ptr %cusan_rawPtr194, align 4, !dbg !86, !tbaa !35, !cusan_instrumented !13
  %59 = sext i32 %5 to i64, !dbg !87
  %60 = getelementptr inbounds float, ptr %2, i64 %59, !dbg !87
  %cusan_origPtrInt51 = ptrtoint ptr %2 to i64, !dbg !87
  %cusan_gepPtrInt52 = ptrtoint ptr %60 to i64, !dbg !87
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !87
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !87
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !87
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !87
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !87
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !87
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !87
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !87
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !87
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !87
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !87
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !87
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !87
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !87
  %cusan_ptrInt222 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !87
  %cusan_isInvalidPtr223 = icmp uge i64 %cusan_ptrInt222, -9223372036854775808, !dbg !87
  %cusan_rawPtrInt224 = and i64 %cusan_ptrInt222, -1152640029630136321, !dbg !87
  %cusan_rawPtr225 = inttoptr i64 %cusan_rawPtrInt224 to ptr, !dbg !87
  %cusan_isLocalShifted226 = lshr i64 %cusan_ptrInt222, 48, !dbg !87
  %cusan_isLocal227 = and i64 %cusan_isLocalShifted226, 1, !dbg !87
  %cusan_dynOff228 = mul i64 %cusan_isLocal227, 8, !dbg !87
  %cusan_dynOff229 = add i64 %cusan_dynOff228, 41, !dbg !87
  %cusan_ptrEpoch230 = lshr i64 %cusan_ptrInt222, 54, !dbg !87
  %cusan_ptrEpochCast231 = trunc i64 %cusan_ptrEpoch230 to i8, !dbg !87
  %cusan_isEpochInvalid232 = icmp ugt i8 %cusan_ptrEpochCast231, %cusan_epochRem, !dbg !87
  %cusan_isLocali1233 = trunc i64 %cusan_isLocal227 to i1, !dbg !87
  %cusan_isEpochInvalidOrPtr234 = and i1 %cusan_isEpochInvalid232, %cusan_isLocali1233, !dbg !87
  %cusan_tagPart235 = lshr i64 %cusan_ptrInt222, %cusan_dynOff229, !dbg !87
  %cusan_tag236 = and i64 %cusan_tagPart235, 63, !dbg !87
  %cusan_alignMask237 = shl i64 8, %cusan_tag236, !dbg !87
  %cusan_alignMask238 = sub i64 %cusan_alignMask237, 1, !dbg !87
  %cusan_alignMask239 = xor i64 %cusan_alignMask238, -1, !dbg !87
  %cusan_alignedPtrInt240 = and i64 %cusan_rawPtrInt224, %cusan_alignMask239, !dbg !87
  %cusan_alignedPtr241 = inttoptr i64 %cusan_alignedPtrInt240 to ptr, !dbg !87
  %cusan_exactSize242 = load i64, ptr %cusan_alignedPtr241, align 8, !dbg !87
  %cusan_bound243 = add i64 %cusan_rawPtrInt224, 4, !dbg !87
  %cusan_sizeBound244 = add i64 %cusan_alignedPtrInt240, %cusan_exactSize242, !dbg !87
  %cusan_isInvalid245 = icmp ugt i64 %cusan_bound243, %cusan_sizeBound244, !dbg !87
  %cusan_accessOff246 = sub i64 %cusan_rawPtrInt224, %cusan_alignedPtrInt240, !dbg !87
  %cusan_isInvalidLeft247 = icmp slt i64 %cusan_accessOff246, 8, !dbg !87
  %cusan_isInvalid248 = or i1 %cusan_isInvalid245, %cusan_isInvalidLeft247, !dbg !87
  %cusan_isInvalidFinal249 = or i1 %cusan_isInvalid248, %cusan_isInvalidPtr223, !dbg !87
  %cusan_isInvalidOrEpoch250 = or i1 %cusan_isInvalidFinal249, %cusan_isEpochInvalidOrPtr234, !dbg !87
  br i1 %cusan_isInvalidOrEpoch250, label %cusan_warn251, label %mem.cont252, !dbg !87, !prof !18

mem.cont252:                                      ; preds = %cusan_warn251, %mem.cont221
  %61 = load float, ptr %cusan_rawPtr225, align 4, !dbg !87, !tbaa !35, !cusan_instrumented !13
  %62 = fmul contract float %58, %61, !dbg !88
  %63 = sext i32 %37 to i64, !dbg !89
  %64 = getelementptr inbounds float, ptr %2, i64 %63, !dbg !89
  %cusan_origPtrInt67 = ptrtoint ptr %2 to i64, !dbg !90
  %cusan_gepPtrInt68 = ptrtoint ptr %64 to i64, !dbg !90
  %cusan_isLocalShifted69 = lshr i64 %cusan_origPtrInt67, 48, !dbg !90
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !90
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !90
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !90
  %cusan_tagPart73 = lshr i64 %cusan_origPtrInt67, %cusan_dynOff72, !dbg !90
  %cusan_tag74 = and i64 %cusan_tagPart73, 63, !dbg !90
  %cusan_shiftBaseSize75 = add i64 %cusan_tag74, 3, !dbg !90
  %cusan_leastBits76 = xor i64 %cusan_origPtrInt67, %cusan_gepPtrInt68, !dbg !90
  %cusan_isInvalid77 = lshr i64 %cusan_leastBits76, %cusan_shiftBaseSize75, !dbg !90
  %cusan_isInvalidCmp78 = icmp ugt i64 %cusan_isInvalid77, 0, !dbg !90
  %cusan_isInvalidZExt79 = zext i1 %cusan_isInvalidCmp78 to i64, !dbg !90
  %cusan_isInvalidShifted80 = shl i64 %cusan_isInvalidZExt79, 63, !dbg !90
  %cusan_newGEPInt81 = or i64 %cusan_gepPtrInt68, %cusan_isInvalidShifted80, !dbg !90
  %cusan_newGEP82 = inttoptr i64 %cusan_newGEPInt81 to ptr, !dbg !90
  %cusan_ptrInt253 = ptrtoint ptr %64 to i64, !dbg !90
  %cusan_isInvalidPtr254 = icmp uge i64 %cusan_ptrInt253, -9223372036854775808, !dbg !90
  %cusan_rawPtrInt255 = and i64 %cusan_ptrInt253, -1152640029630136321, !dbg !90
  %cusan_rawPtr256 = inttoptr i64 %cusan_rawPtrInt255 to ptr, !dbg !90
  %cusan_isLocalShifted257 = lshr i64 %cusan_ptrInt253, 48, !dbg !90
  %cusan_isLocal258 = and i64 %cusan_isLocalShifted257, 1, !dbg !90
  %cusan_dynOff259 = mul i64 %cusan_isLocal258, 8, !dbg !90
  %cusan_dynOff260 = add i64 %cusan_dynOff259, 41, !dbg !90
  %cusan_ptrEpoch261 = lshr i64 %cusan_ptrInt253, 54, !dbg !90
  %cusan_ptrEpochCast262 = trunc i64 %cusan_ptrEpoch261 to i8, !dbg !90
  %cusan_isEpochInvalid263 = icmp ugt i8 %cusan_ptrEpochCast262, %cusan_epochRem, !dbg !90
  %cusan_isLocali1264 = trunc i64 %cusan_isLocal258 to i1, !dbg !90
  %cusan_isEpochInvalidOrPtr265 = and i1 %cusan_isEpochInvalid263, %cusan_isLocali1264, !dbg !90
  %cusan_tagPart266 = lshr i64 %cusan_ptrInt253, %cusan_dynOff260, !dbg !90
  %cusan_tag267 = and i64 %cusan_tagPart266, 63, !dbg !90
  %cusan_alignMask268 = shl i64 8, %cusan_tag267, !dbg !90
  %cusan_alignMask269 = sub i64 %cusan_alignMask268, 1, !dbg !90
  %cusan_alignMask270 = xor i64 %cusan_alignMask269, -1, !dbg !90
  %cusan_alignedPtrInt271 = and i64 %cusan_rawPtrInt255, %cusan_alignMask270, !dbg !90
  %cusan_alignedPtr272 = inttoptr i64 %cusan_alignedPtrInt271 to ptr, !dbg !90
  %cusan_exactSize273 = load i64, ptr %cusan_alignedPtr272, align 8, !dbg !90
  %cusan_bound274 = add i64 %cusan_rawPtrInt255, 4, !dbg !90
  %cusan_sizeBound275 = add i64 %cusan_alignedPtrInt271, %cusan_exactSize273, !dbg !90
  %cusan_isInvalid276 = icmp ugt i64 %cusan_bound274, %cusan_sizeBound275, !dbg !90
  %cusan_accessOff277 = sub i64 %cusan_rawPtrInt255, %cusan_alignedPtrInt271, !dbg !90
  %cusan_isInvalidLeft278 = icmp slt i64 %cusan_accessOff277, 8, !dbg !90
  %cusan_isInvalid279 = or i1 %cusan_isInvalid276, %cusan_isInvalidLeft278, !dbg !90
  %cusan_isInvalidFinal280 = or i1 %cusan_isInvalid279, %cusan_isInvalidPtr254, !dbg !90
  %cusan_isInvalidOrEpoch281 = or i1 %cusan_isInvalidFinal280, %cusan_isEpochInvalidOrPtr265, !dbg !90
  br i1 %cusan_isInvalidOrEpoch281, label %cusan_warn282, label %mem.cont283, !dbg !90, !prof !18

mem.cont283:                                      ; preds = %cusan_warn282, %mem.cont252
  %65 = load float, ptr %cusan_rawPtr256, align 4, !dbg !90, !tbaa !35, !cusan_instrumented !13
  %66 = fsub contract float %65, %62, !dbg !90
  %cusan_ptrInt284 = ptrtoint ptr %cusan_newGEP82 to i64, !dbg !90
  %cusan_isInvalidPtr285 = icmp uge i64 %cusan_ptrInt284, -9223372036854775808, !dbg !90
  %cusan_rawPtrInt286 = and i64 %cusan_ptrInt284, -1152640029630136321, !dbg !90
  %cusan_rawPtr287 = inttoptr i64 %cusan_rawPtrInt286 to ptr, !dbg !90
  %cusan_isLocalShifted288 = lshr i64 %cusan_ptrInt284, 48, !dbg !90
  %cusan_isLocal289 = and i64 %cusan_isLocalShifted288, 1, !dbg !90
  %cusan_dynOff290 = mul i64 %cusan_isLocal289, 8, !dbg !90
  %cusan_dynOff291 = add i64 %cusan_dynOff290, 41, !dbg !90
  %cusan_ptrEpoch292 = lshr i64 %cusan_ptrInt284, 54, !dbg !90
  %cusan_ptrEpochCast293 = trunc i64 %cusan_ptrEpoch292 to i8, !dbg !90
  %cusan_isEpochInvalid294 = icmp ugt i8 %cusan_ptrEpochCast293, %cusan_epochRem, !dbg !90
  %cusan_isLocali1295 = trunc i64 %cusan_isLocal289 to i1, !dbg !90
  %cusan_isEpochInvalidOrPtr296 = and i1 %cusan_isEpochInvalid294, %cusan_isLocali1295, !dbg !90
  %cusan_tagPart297 = lshr i64 %cusan_ptrInt284, %cusan_dynOff291, !dbg !90
  %cusan_tag298 = and i64 %cusan_tagPart297, 63, !dbg !90
  %cusan_alignMask299 = shl i64 8, %cusan_tag298, !dbg !90
  %cusan_alignMask300 = sub i64 %cusan_alignMask299, 1, !dbg !90
  %cusan_alignMask301 = xor i64 %cusan_alignMask300, -1, !dbg !90
  %cusan_alignedPtrInt302 = and i64 %cusan_rawPtrInt286, %cusan_alignMask301, !dbg !90
  %cusan_alignedPtr303 = inttoptr i64 %cusan_alignedPtrInt302 to ptr, !dbg !90
  %cusan_exactSize304 = load i64, ptr %cusan_alignedPtr303, align 8, !dbg !90
  %cusan_bound305 = add i64 %cusan_rawPtrInt286, 4, !dbg !90
  %cusan_sizeBound306 = add i64 %cusan_alignedPtrInt302, %cusan_exactSize304, !dbg !90
  %cusan_isInvalid307 = icmp ugt i64 %cusan_bound305, %cusan_sizeBound306, !dbg !90
  %cusan_accessOff308 = sub i64 %cusan_rawPtrInt286, %cusan_alignedPtrInt302, !dbg !90
  %cusan_isInvalidLeft309 = icmp slt i64 %cusan_accessOff308, 8, !dbg !90
  %cusan_isInvalid310 = or i1 %cusan_isInvalid307, %cusan_isInvalidLeft309, !dbg !90
  %cusan_isInvalidFinal311 = or i1 %cusan_isInvalid310, %cusan_isInvalidPtr285, !dbg !90
  %cusan_isInvalidOrEpoch312 = or i1 %cusan_isInvalidFinal311, %cusan_isEpochInvalidOrPtr296, !dbg !90
  br i1 %cusan_isInvalidOrEpoch312, label %cusan_warn313, label %mem.cont314, !dbg !90, !prof !18

mem.cont314:                                      ; preds = %cusan_warn313, %mem.cont283
  store float %66, ptr %cusan_rawPtr287, align 4, !dbg !90, !tbaa !35, !cusan_instrumented !13
  br label %67, !dbg !91

67:                                               ; preds = %mem.cont314, %mem.cont190, %27, %mem.cont
  ret void, !dbg !92

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !49, !cusan_instrumented !13
  br label %mem.cont, !dbg !49

cusan_warn96:                                     ; preds = %35
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !76, !cusan_instrumented !13
  br label %mem.cont97, !dbg !76

cusan_warn127:                                    ; preds = %mem.cont97
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !80, !cusan_instrumented !13
  br label %mem.cont128, !dbg !80

cusan_warn158:                                    ; preds = %mem.cont128
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont159, !dbg !84

cusan_warn189:                                    ; preds = %mem.cont159
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont190, !dbg !84

cusan_warn220:                                    ; preds = %56
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !13
  br label %mem.cont221, !dbg !86

cusan_warn251:                                    ; preds = %mem.cont221
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !87, !cusan_instrumented !13
  br label %mem.cont252, !dbg !87

cusan_warn282:                                    ; preds = %mem.cont252
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !13
  br label %mem.cont283, !dbg !90

cusan_warn313:                                    ; preds = %mem.cont283
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !13
  br label %mem.cont314, !dbg !90
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #1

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
!7 = !DIFile(filename: "gaussian.cu", directory: "/home/john/nvidia/rodinia/cuda/gaussian")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "Fan1", scope: !7, file: !7, line: 309, type: !12, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 53, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 314, column: 5, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 66, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 314, column: 19, scope: !11)
!22 = !DILocation(line: 79, column: 3, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!24 = distinct !DILocation(line: 314, column: 32, scope: !11)
!25 = !DILocation(line: 314, column: 30, scope: !11)
!26 = !DILocation(line: 314, column: 17, scope: !11)
!27 = !DILocation(line: 314, column: 52, scope: !11)
!28 = !DILocation(line: 314, column: 43, scope: !11)
!29 = !DILocation(line: 315, column: 109, scope: !11)
!30 = !DILocation(line: 315, column: 111, scope: !11)
!31 = !DILocation(line: 315, column: 74, scope: !11)
!32 = !DILocation(line: 315, column: 69, scope: !11)
!33 = !DILocation(line: 315, column: 114, scope: !11)
!34 = !DILocation(line: 315, column: 61, scope: !11)
!35 = !{!36, !36, i64 0}
!36 = !{!"float", !37, i64 0}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !DILocation(line: 315, column: 133, scope: !11)
!40 = !DILocation(line: 315, column: 128, scope: !11)
!41 = !DILocation(line: 315, column: 135, scope: !11)
!42 = !DILocation(line: 315, column: 120, scope: !11)
!43 = !DILocation(line: 315, column: 118, scope: !11)
!44 = !DILocation(line: 315, column: 10, scope: !11)
!45 = !DILocation(line: 315, column: 55, scope: !11)
!46 = !DILocation(line: 315, column: 59, scope: !11)
!47 = !DILocation(line: 316, column: 1, scope: !11)
!48 = distinct !DISubprogram(name: "Fan2", scope: !7, file: !7, line: 323, type: !12, scopeLine: 324, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!49 = !DILocation(line: 53, column: 3, scope: !15, inlinedAt: !50)
!50 = distinct !DILocation(line: 325, column: 5, scope: !48)
!51 = !DILocation(line: 66, column: 3, scope: !20, inlinedAt: !52)
!52 = distinct !DILocation(line: 325, column: 19, scope: !48)
!53 = !DILocation(line: 79, column: 3, scope: !23, inlinedAt: !54)
!54 = distinct !DILocation(line: 325, column: 32, scope: !48)
!55 = !DILocation(line: 325, column: 30, scope: !48)
!56 = !DILocation(line: 325, column: 17, scope: !48)
!57 = !DILocation(line: 325, column: 52, scope: !48)
!58 = !DILocation(line: 325, column: 43, scope: !48)
!59 = !DILocation(line: 54, column: 3, scope: !60, inlinedAt: !61)
!60 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!61 = distinct !DILocation(line: 326, column: 5, scope: !48)
!62 = !DILocation(line: 67, column: 3, scope: !63, inlinedAt: !64)
!63 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!64 = distinct !DILocation(line: 326, column: 19, scope: !48)
!65 = !DILocation(line: 80, column: 3, scope: !66, inlinedAt: !67)
!66 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!67 = distinct !DILocation(line: 326, column: 32, scope: !48)
!68 = !DILocation(line: 326, column: 30, scope: !48)
!69 = !DILocation(line: 326, column: 17, scope: !48)
!70 = !DILocation(line: 326, column: 50, scope: !48)
!71 = !DILocation(line: 326, column: 43, scope: !48)
!72 = !DILocation(line: 332, column: 55, scope: !48)
!73 = !DILocation(line: 332, column: 57, scope: !48)
!74 = !DILocation(line: 332, column: 49, scope: !48)
!75 = !DILocation(line: 332, column: 60, scope: !48)
!76 = !DILocation(line: 332, column: 38, scope: !48)
!77 = !DILocation(line: 332, column: 77, scope: !48)
!78 = !DILocation(line: 332, column: 85, scope: !48)
!79 = !DILocation(line: 332, column: 79, scope: !48)
!80 = !DILocation(line: 332, column: 66, scope: !48)
!81 = !DILocation(line: 332, column: 64, scope: !48)
!82 = !DILocation(line: 332, column: 24, scope: !48)
!83 = !DILocation(line: 332, column: 2, scope: !48)
!84 = !DILocation(line: 332, column: 35, scope: !48)
!85 = !DILocation(line: 334, column: 10, scope: !48)
!86 = !DILocation(line: 337, column: 23, scope: !48)
!87 = !DILocation(line: 337, column: 58, scope: !48)
!88 = !DILocation(line: 337, column: 56, scope: !48)
!89 = !DILocation(line: 337, column: 3, scope: !48)
!90 = !DILocation(line: 337, column: 20, scope: !48)
!91 = !DILocation(line: 338, column: 2, scope: !48)
!92 = !DILocation(line: 339, column: 1, scope: !48)
