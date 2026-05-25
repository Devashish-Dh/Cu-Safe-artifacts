; ModuleID = 'doitgen.dev.ll'
source_filename = "doitgen.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z15doitgen_kernel1PfS_S_i(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid67 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid67, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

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
  %27 = icmp slt i32 %21, 1280, !dbg !38
  %28 = icmp samesign ult i32 %26, 1280
  %29 = and i1 %27, %28, !dbg !39
  br i1 %29, label %30, label %.loopexit, !dbg !39

30:                                               ; preds = %mem.cont
  %31 = mul nsw i32 %3, 1638400, !dbg !40
  %32 = mul nuw nsw i32 %26, 1280, !dbg !41
  %33 = add nsw i32 %31, %32, !dbg !42
  %34 = add nsw i32 %33, %21, !dbg !43
  %35 = sext i32 %34 to i64, !dbg !44
  %36 = getelementptr inbounds float, ptr %0, i64 %35, !dbg !44
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !45
  %cusan_gepPtrInt = ptrtoint ptr %36 to i64, !dbg !45
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !45
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !45
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !45
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !45
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !45
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !45
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !45
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !45
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !45
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !45
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !45
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !45
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !45
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !45
  %cusan_ptrInt = ptrtoint ptr %36 to i64, !dbg !45
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !45
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !45
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !45
  %cusan_isLocalShifted68 = lshr i64 %cusan_ptrInt, 48, !dbg !45
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !45
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !45
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !45
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !45
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !45
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !45
  %cusan_isLocali1 = trunc i64 %cusan_isLocal69 to i1, !dbg !45
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !45
  %cusan_tagPart72 = lshr i64 %cusan_ptrInt, %cusan_dynOff71, !dbg !45
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !45
  %cusan_alignMask = shl i64 8, %cusan_tag73, !dbg !45
  %cusan_alignMask74 = sub i64 %cusan_alignMask, 1, !dbg !45
  %cusan_alignMask75 = xor i64 %cusan_alignMask74, -1, !dbg !45
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask75, !dbg !45
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !45
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !45
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !45
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !45
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !45
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !45
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !45
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !45
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr, !dbg !45
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !45
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn80, label %mem.cont81, !dbg !45, !prof !18

mem.cont81:                                       ; preds = %cusan_warn80, %30
  store float 0.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !45, !tbaa !46, !cusan_instrumented !13
  br label %37, !dbg !50

37:                                               ; preds = %mem.cont267, %mem.cont81
  %38 = phi i32 [ 0, %mem.cont81 ], [ %63, %mem.cont267 ]
  %39 = phi float [ 0.000000e+00, %mem.cont81 ], [ %62, %mem.cont267 ]
  %40 = add nsw i32 %38, %33, !dbg !51
  %41 = sext i32 %40 to i64, !dbg !52
  %42 = getelementptr inbounds float, ptr %1, i64 %41, !dbg !52
  %cusan_origPtrInt3 = ptrtoint ptr %1 to i64, !dbg !52
  %cusan_gepPtrInt4 = ptrtoint ptr %42 to i64, !dbg !52
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !52
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !52
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !52
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !52
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !52
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !52
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !52
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !52
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !52
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !52
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !52
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !52
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !52
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !52
  %cusan_ptrInt82 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !52
  %cusan_isInvalidPtr83 = icmp uge i64 %cusan_ptrInt82, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt84 = and i64 %cusan_ptrInt82, -1152640029630136321, !dbg !52
  %cusan_rawPtr85 = inttoptr i64 %cusan_rawPtrInt84 to ptr, !dbg !52
  %cusan_isLocalShifted86 = lshr i64 %cusan_ptrInt82, 48, !dbg !52
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1, !dbg !52
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8, !dbg !52
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41, !dbg !52
  %cusan_ptrEpoch90 = lshr i64 %cusan_ptrInt82, 54, !dbg !52
  %cusan_ptrEpochCast91 = trunc i64 %cusan_ptrEpoch90 to i8, !dbg !52
  %cusan_isEpochInvalid92 = icmp ugt i8 %cusan_ptrEpochCast91, %cusan_epochRem, !dbg !52
  %cusan_isLocali193 = trunc i64 %cusan_isLocal87 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr94 = and i1 %cusan_isEpochInvalid92, %cusan_isLocali193, !dbg !52
  %cusan_tagPart95 = lshr i64 %cusan_ptrInt82, %cusan_dynOff89, !dbg !52
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !52
  %cusan_alignMask97 = shl i64 8, %cusan_tag96, !dbg !52
  %cusan_alignMask98 = sub i64 %cusan_alignMask97, 1, !dbg !52
  %cusan_alignMask99 = xor i64 %cusan_alignMask98, -1, !dbg !52
  %cusan_alignedPtrInt100 = and i64 %cusan_rawPtrInt84, %cusan_alignMask99, !dbg !52
  %cusan_alignedPtr101 = inttoptr i64 %cusan_alignedPtrInt100 to ptr, !dbg !52
  %cusan_exactSize102 = load i64, ptr %cusan_alignedPtr101, align 8, !dbg !52
  %cusan_bound103 = add i64 %cusan_rawPtrInt84, 4, !dbg !52
  %cusan_sizeBound104 = add i64 %cusan_alignedPtrInt100, %cusan_exactSize102, !dbg !52
  %cusan_isInvalid105 = icmp ugt i64 %cusan_bound103, %cusan_sizeBound104, !dbg !52
  %cusan_accessOff106 = sub i64 %cusan_rawPtrInt84, %cusan_alignedPtrInt100, !dbg !52
  %cusan_isInvalidLeft107 = icmp slt i64 %cusan_accessOff106, 8, !dbg !52
  %cusan_isInvalid108 = or i1 %cusan_isInvalid105, %cusan_isInvalidLeft107, !dbg !52
  %cusan_isInvalidFinal109 = or i1 %cusan_isInvalid108, %cusan_isInvalidPtr83, !dbg !52
  %cusan_isInvalidOrEpoch110 = or i1 %cusan_isInvalidFinal109, %cusan_isEpochInvalidOrPtr94, !dbg !52
  br i1 %cusan_isInvalidOrEpoch110, label %cusan_warn111, label %mem.cont112, !dbg !52, !prof !18

mem.cont112:                                      ; preds = %cusan_warn111, %37
  %43 = load float, ptr %cusan_rawPtr85, align 4, !dbg !52, !tbaa !46, !cusan_instrumented !13
  %44 = mul nuw nsw i32 %38, 1280, !dbg !53
  %45 = add nsw i32 %44, %21, !dbg !54
  %46 = sext i32 %45 to i64, !dbg !55
  %47 = getelementptr inbounds float, ptr %2, i64 %46, !dbg !55
  %cusan_origPtrInt19 = ptrtoint ptr %2 to i64, !dbg !55
  %cusan_gepPtrInt20 = ptrtoint ptr %47 to i64, !dbg !55
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !55
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !55
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !55
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !55
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !55
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !55
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !55
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !55
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !55
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !55
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !55
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !55
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !55
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !55
  %cusan_ptrInt113 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !55
  %cusan_isInvalidPtr114 = icmp uge i64 %cusan_ptrInt113, -9223372036854775808, !dbg !55
  %cusan_rawPtrInt115 = and i64 %cusan_ptrInt113, -1152640029630136321, !dbg !55
  %cusan_rawPtr116 = inttoptr i64 %cusan_rawPtrInt115 to ptr, !dbg !55
  %cusan_isLocalShifted117 = lshr i64 %cusan_ptrInt113, 48, !dbg !55
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !55
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !55
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !55
  %cusan_ptrEpoch121 = lshr i64 %cusan_ptrInt113, 54, !dbg !55
  %cusan_ptrEpochCast122 = trunc i64 %cusan_ptrEpoch121 to i8, !dbg !55
  %cusan_isEpochInvalid123 = icmp ugt i8 %cusan_ptrEpochCast122, %cusan_epochRem, !dbg !55
  %cusan_isLocali1124 = trunc i64 %cusan_isLocal118 to i1, !dbg !55
  %cusan_isEpochInvalidOrPtr125 = and i1 %cusan_isEpochInvalid123, %cusan_isLocali1124, !dbg !55
  %cusan_tagPart126 = lshr i64 %cusan_ptrInt113, %cusan_dynOff120, !dbg !55
  %cusan_tag127 = and i64 %cusan_tagPart126, 63, !dbg !55
  %cusan_alignMask128 = shl i64 8, %cusan_tag127, !dbg !55
  %cusan_alignMask129 = sub i64 %cusan_alignMask128, 1, !dbg !55
  %cusan_alignMask130 = xor i64 %cusan_alignMask129, -1, !dbg !55
  %cusan_alignedPtrInt131 = and i64 %cusan_rawPtrInt115, %cusan_alignMask130, !dbg !55
  %cusan_alignedPtr132 = inttoptr i64 %cusan_alignedPtrInt131 to ptr, !dbg !55
  %cusan_exactSize133 = load i64, ptr %cusan_alignedPtr132, align 8, !dbg !55
  %cusan_bound134 = add i64 %cusan_rawPtrInt115, 4, !dbg !55
  %cusan_sizeBound135 = add i64 %cusan_alignedPtrInt131, %cusan_exactSize133, !dbg !55
  %cusan_isInvalid136 = icmp ugt i64 %cusan_bound134, %cusan_sizeBound135, !dbg !55
  %cusan_accessOff137 = sub i64 %cusan_rawPtrInt115, %cusan_alignedPtrInt131, !dbg !55
  %cusan_isInvalidLeft138 = icmp slt i64 %cusan_accessOff137, 8, !dbg !55
  %cusan_isInvalid139 = or i1 %cusan_isInvalid136, %cusan_isInvalidLeft138, !dbg !55
  %cusan_isInvalidFinal140 = or i1 %cusan_isInvalid139, %cusan_isInvalidPtr114, !dbg !55
  %cusan_isInvalidOrEpoch141 = or i1 %cusan_isInvalidFinal140, %cusan_isEpochInvalidOrPtr125, !dbg !55
  br i1 %cusan_isInvalidOrEpoch141, label %cusan_warn142, label %mem.cont143, !dbg !55, !prof !18

mem.cont143:                                      ; preds = %cusan_warn142, %mem.cont112
  %48 = load float, ptr %cusan_rawPtr116, align 4, !dbg !55, !tbaa !46, !cusan_instrumented !13
  %49 = fmul contract float %43, %48, !dbg !56
  %50 = fadd contract float %39, %49, !dbg !57
  %cusan_ptrInt144 = ptrtoint ptr %36 to i64, !dbg !58
  %cusan_isInvalidPtr145 = icmp uge i64 %cusan_ptrInt144, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt146 = and i64 %cusan_ptrInt144, -1152640029630136321, !dbg !58
  %cusan_rawPtr147 = inttoptr i64 %cusan_rawPtrInt146 to ptr, !dbg !58
  %cusan_isLocalShifted148 = lshr i64 %cusan_ptrInt144, 48, !dbg !58
  %cusan_isLocal149 = and i64 %cusan_isLocalShifted148, 1, !dbg !58
  %cusan_dynOff150 = mul i64 %cusan_isLocal149, 8, !dbg !58
  %cusan_dynOff151 = add i64 %cusan_dynOff150, 41, !dbg !58
  %cusan_ptrEpoch152 = lshr i64 %cusan_ptrInt144, 54, !dbg !58
  %cusan_ptrEpochCast153 = trunc i64 %cusan_ptrEpoch152 to i8, !dbg !58
  %cusan_isEpochInvalid154 = icmp ugt i8 %cusan_ptrEpochCast153, %cusan_epochRem, !dbg !58
  %cusan_isLocali1155 = trunc i64 %cusan_isLocal149 to i1, !dbg !58
  %cusan_isEpochInvalidOrPtr156 = and i1 %cusan_isEpochInvalid154, %cusan_isLocali1155, !dbg !58
  %cusan_tagPart157 = lshr i64 %cusan_ptrInt144, %cusan_dynOff151, !dbg !58
  %cusan_tag158 = and i64 %cusan_tagPart157, 63, !dbg !58
  %cusan_alignMask159 = shl i64 8, %cusan_tag158, !dbg !58
  %cusan_alignMask160 = sub i64 %cusan_alignMask159, 1, !dbg !58
  %cusan_alignMask161 = xor i64 %cusan_alignMask160, -1, !dbg !58
  %cusan_alignedPtrInt162 = and i64 %cusan_rawPtrInt146, %cusan_alignMask161, !dbg !58
  %cusan_alignedPtr163 = inttoptr i64 %cusan_alignedPtrInt162 to ptr, !dbg !58
  %cusan_exactSize164 = load i64, ptr %cusan_alignedPtr163, align 8, !dbg !58
  %cusan_bound165 = add i64 %cusan_rawPtrInt146, 4, !dbg !58
  %cusan_sizeBound166 = add i64 %cusan_alignedPtrInt162, %cusan_exactSize164, !dbg !58
  %cusan_isInvalid167 = icmp ugt i64 %cusan_bound165, %cusan_sizeBound166, !dbg !58
  %cusan_accessOff168 = sub i64 %cusan_rawPtrInt146, %cusan_alignedPtrInt162, !dbg !58
  %cusan_isInvalidLeft169 = icmp slt i64 %cusan_accessOff168, 8, !dbg !58
  %cusan_isInvalid170 = or i1 %cusan_isInvalid167, %cusan_isInvalidLeft169, !dbg !58
  %cusan_isInvalidFinal171 = or i1 %cusan_isInvalid170, %cusan_isInvalidPtr145, !dbg !58
  %cusan_isInvalidOrEpoch172 = or i1 %cusan_isInvalidFinal171, %cusan_isEpochInvalidOrPtr156, !dbg !58
  br i1 %cusan_isInvalidOrEpoch172, label %cusan_warn173, label %mem.cont174, !dbg !58, !prof !18

mem.cont174:                                      ; preds = %cusan_warn173, %mem.cont143
  store float %50, ptr %cusan_rawPtr147, align 4, !dbg !58, !tbaa !46, !cusan_instrumented !13
  %51 = or disjoint i32 %38, 1, !dbg !59
  %52 = add nsw i32 %51, %33, !dbg !51
  %53 = sext i32 %52 to i64, !dbg !52
  %54 = getelementptr inbounds float, ptr %1, i64 %53, !dbg !52
  %cusan_origPtrInt35 = ptrtoint ptr %1 to i64, !dbg !52
  %cusan_gepPtrInt36 = ptrtoint ptr %54 to i64, !dbg !52
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !52
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !52
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !52
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !52
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !52
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !52
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !52
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !52
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !52
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !52
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !52
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !52
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !52
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !52
  %cusan_ptrInt175 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !52
  %cusan_isInvalidPtr176 = icmp uge i64 %cusan_ptrInt175, -9223372036854775808, !dbg !52
  %cusan_rawPtrInt177 = and i64 %cusan_ptrInt175, -1152640029630136321, !dbg !52
  %cusan_rawPtr178 = inttoptr i64 %cusan_rawPtrInt177 to ptr, !dbg !52
  %cusan_isLocalShifted179 = lshr i64 %cusan_ptrInt175, 48, !dbg !52
  %cusan_isLocal180 = and i64 %cusan_isLocalShifted179, 1, !dbg !52
  %cusan_dynOff181 = mul i64 %cusan_isLocal180, 8, !dbg !52
  %cusan_dynOff182 = add i64 %cusan_dynOff181, 41, !dbg !52
  %cusan_ptrEpoch183 = lshr i64 %cusan_ptrInt175, 54, !dbg !52
  %cusan_ptrEpochCast184 = trunc i64 %cusan_ptrEpoch183 to i8, !dbg !52
  %cusan_isEpochInvalid185 = icmp ugt i8 %cusan_ptrEpochCast184, %cusan_epochRem, !dbg !52
  %cusan_isLocali1186 = trunc i64 %cusan_isLocal180 to i1, !dbg !52
  %cusan_isEpochInvalidOrPtr187 = and i1 %cusan_isEpochInvalid185, %cusan_isLocali1186, !dbg !52
  %cusan_tagPart188 = lshr i64 %cusan_ptrInt175, %cusan_dynOff182, !dbg !52
  %cusan_tag189 = and i64 %cusan_tagPart188, 63, !dbg !52
  %cusan_alignMask190 = shl i64 8, %cusan_tag189, !dbg !52
  %cusan_alignMask191 = sub i64 %cusan_alignMask190, 1, !dbg !52
  %cusan_alignMask192 = xor i64 %cusan_alignMask191, -1, !dbg !52
  %cusan_alignedPtrInt193 = and i64 %cusan_rawPtrInt177, %cusan_alignMask192, !dbg !52
  %cusan_alignedPtr194 = inttoptr i64 %cusan_alignedPtrInt193 to ptr, !dbg !52
  %cusan_exactSize195 = load i64, ptr %cusan_alignedPtr194, align 8, !dbg !52
  %cusan_bound196 = add i64 %cusan_rawPtrInt177, 4, !dbg !52
  %cusan_sizeBound197 = add i64 %cusan_alignedPtrInt193, %cusan_exactSize195, !dbg !52
  %cusan_isInvalid198 = icmp ugt i64 %cusan_bound196, %cusan_sizeBound197, !dbg !52
  %cusan_accessOff199 = sub i64 %cusan_rawPtrInt177, %cusan_alignedPtrInt193, !dbg !52
  %cusan_isInvalidLeft200 = icmp slt i64 %cusan_accessOff199, 8, !dbg !52
  %cusan_isInvalid201 = or i1 %cusan_isInvalid198, %cusan_isInvalidLeft200, !dbg !52
  %cusan_isInvalidFinal202 = or i1 %cusan_isInvalid201, %cusan_isInvalidPtr176, !dbg !52
  %cusan_isInvalidOrEpoch203 = or i1 %cusan_isInvalidFinal202, %cusan_isEpochInvalidOrPtr187, !dbg !52
  br i1 %cusan_isInvalidOrEpoch203, label %cusan_warn204, label %mem.cont205, !dbg !52, !prof !18

mem.cont205:                                      ; preds = %cusan_warn204, %mem.cont174
  %55 = load float, ptr %cusan_rawPtr178, align 4, !dbg !52, !tbaa !46, !cusan_instrumented !13
  %56 = mul nuw nsw i32 %51, 1280, !dbg !53
  %57 = add nsw i32 %56, %21, !dbg !54
  %58 = sext i32 %57 to i64, !dbg !55
  %59 = getelementptr inbounds float, ptr %2, i64 %58, !dbg !55
  %cusan_origPtrInt51 = ptrtoint ptr %2 to i64, !dbg !55
  %cusan_gepPtrInt52 = ptrtoint ptr %59 to i64, !dbg !55
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !55
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !55
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !55
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !55
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !55
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !55
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !55
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !55
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !55
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !55
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !55
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !55
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !55
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !55
  %cusan_ptrInt206 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !55
  %cusan_isInvalidPtr207 = icmp uge i64 %cusan_ptrInt206, -9223372036854775808, !dbg !55
  %cusan_rawPtrInt208 = and i64 %cusan_ptrInt206, -1152640029630136321, !dbg !55
  %cusan_rawPtr209 = inttoptr i64 %cusan_rawPtrInt208 to ptr, !dbg !55
  %cusan_isLocalShifted210 = lshr i64 %cusan_ptrInt206, 48, !dbg !55
  %cusan_isLocal211 = and i64 %cusan_isLocalShifted210, 1, !dbg !55
  %cusan_dynOff212 = mul i64 %cusan_isLocal211, 8, !dbg !55
  %cusan_dynOff213 = add i64 %cusan_dynOff212, 41, !dbg !55
  %cusan_ptrEpoch214 = lshr i64 %cusan_ptrInt206, 54, !dbg !55
  %cusan_ptrEpochCast215 = trunc i64 %cusan_ptrEpoch214 to i8, !dbg !55
  %cusan_isEpochInvalid216 = icmp ugt i8 %cusan_ptrEpochCast215, %cusan_epochRem, !dbg !55
  %cusan_isLocali1217 = trunc i64 %cusan_isLocal211 to i1, !dbg !55
  %cusan_isEpochInvalidOrPtr218 = and i1 %cusan_isEpochInvalid216, %cusan_isLocali1217, !dbg !55
  %cusan_tagPart219 = lshr i64 %cusan_ptrInt206, %cusan_dynOff213, !dbg !55
  %cusan_tag220 = and i64 %cusan_tagPart219, 63, !dbg !55
  %cusan_alignMask221 = shl i64 8, %cusan_tag220, !dbg !55
  %cusan_alignMask222 = sub i64 %cusan_alignMask221, 1, !dbg !55
  %cusan_alignMask223 = xor i64 %cusan_alignMask222, -1, !dbg !55
  %cusan_alignedPtrInt224 = and i64 %cusan_rawPtrInt208, %cusan_alignMask223, !dbg !55
  %cusan_alignedPtr225 = inttoptr i64 %cusan_alignedPtrInt224 to ptr, !dbg !55
  %cusan_exactSize226 = load i64, ptr %cusan_alignedPtr225, align 8, !dbg !55
  %cusan_bound227 = add i64 %cusan_rawPtrInt208, 4, !dbg !55
  %cusan_sizeBound228 = add i64 %cusan_alignedPtrInt224, %cusan_exactSize226, !dbg !55
  %cusan_isInvalid229 = icmp ugt i64 %cusan_bound227, %cusan_sizeBound228, !dbg !55
  %cusan_accessOff230 = sub i64 %cusan_rawPtrInt208, %cusan_alignedPtrInt224, !dbg !55
  %cusan_isInvalidLeft231 = icmp slt i64 %cusan_accessOff230, 8, !dbg !55
  %cusan_isInvalid232 = or i1 %cusan_isInvalid229, %cusan_isInvalidLeft231, !dbg !55
  %cusan_isInvalidFinal233 = or i1 %cusan_isInvalid232, %cusan_isInvalidPtr207, !dbg !55
  %cusan_isInvalidOrEpoch234 = or i1 %cusan_isInvalidFinal233, %cusan_isEpochInvalidOrPtr218, !dbg !55
  br i1 %cusan_isInvalidOrEpoch234, label %cusan_warn235, label %mem.cont236, !dbg !55, !prof !18

mem.cont236:                                      ; preds = %cusan_warn235, %mem.cont205
  %60 = load float, ptr %cusan_rawPtr209, align 4, !dbg !55, !tbaa !46, !cusan_instrumented !13
  %61 = fmul contract float %55, %60, !dbg !56
  %62 = fadd contract float %50, %61, !dbg !57
  %cusan_ptrInt237 = ptrtoint ptr %cusan_newGEP to i64, !dbg !58
  %cusan_isInvalidPtr238 = icmp uge i64 %cusan_ptrInt237, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt239 = and i64 %cusan_ptrInt237, -1152640029630136321, !dbg !58
  %cusan_rawPtr240 = inttoptr i64 %cusan_rawPtrInt239 to ptr, !dbg !58
  %cusan_isLocalShifted241 = lshr i64 %cusan_ptrInt237, 48, !dbg !58
  %cusan_isLocal242 = and i64 %cusan_isLocalShifted241, 1, !dbg !58
  %cusan_dynOff243 = mul i64 %cusan_isLocal242, 8, !dbg !58
  %cusan_dynOff244 = add i64 %cusan_dynOff243, 41, !dbg !58
  %cusan_ptrEpoch245 = lshr i64 %cusan_ptrInt237, 54, !dbg !58
  %cusan_ptrEpochCast246 = trunc i64 %cusan_ptrEpoch245 to i8, !dbg !58
  %cusan_isEpochInvalid247 = icmp ugt i8 %cusan_ptrEpochCast246, %cusan_epochRem, !dbg !58
  %cusan_isLocali1248 = trunc i64 %cusan_isLocal242 to i1, !dbg !58
  %cusan_isEpochInvalidOrPtr249 = and i1 %cusan_isEpochInvalid247, %cusan_isLocali1248, !dbg !58
  %cusan_tagPart250 = lshr i64 %cusan_ptrInt237, %cusan_dynOff244, !dbg !58
  %cusan_tag251 = and i64 %cusan_tagPart250, 63, !dbg !58
  %cusan_alignMask252 = shl i64 8, %cusan_tag251, !dbg !58
  %cusan_alignMask253 = sub i64 %cusan_alignMask252, 1, !dbg !58
  %cusan_alignMask254 = xor i64 %cusan_alignMask253, -1, !dbg !58
  %cusan_alignedPtrInt255 = and i64 %cusan_rawPtrInt239, %cusan_alignMask254, !dbg !58
  %cusan_alignedPtr256 = inttoptr i64 %cusan_alignedPtrInt255 to ptr, !dbg !58
  %cusan_exactSize257 = load i64, ptr %cusan_alignedPtr256, align 8, !dbg !58
  %cusan_bound258 = add i64 %cusan_rawPtrInt239, 4, !dbg !58
  %cusan_sizeBound259 = add i64 %cusan_alignedPtrInt255, %cusan_exactSize257, !dbg !58
  %cusan_isInvalid260 = icmp ugt i64 %cusan_bound258, %cusan_sizeBound259, !dbg !58
  %cusan_accessOff261 = sub i64 %cusan_rawPtrInt239, %cusan_alignedPtrInt255, !dbg !58
  %cusan_isInvalidLeft262 = icmp slt i64 %cusan_accessOff261, 8, !dbg !58
  %cusan_isInvalid263 = or i1 %cusan_isInvalid260, %cusan_isInvalidLeft262, !dbg !58
  %cusan_isInvalidFinal264 = or i1 %cusan_isInvalid263, %cusan_isInvalidPtr238, !dbg !58
  %cusan_isInvalidOrEpoch265 = or i1 %cusan_isInvalidFinal264, %cusan_isEpochInvalidOrPtr249, !dbg !58
  br i1 %cusan_isInvalidOrEpoch265, label %cusan_warn266, label %mem.cont267, !dbg !58, !prof !18

mem.cont267:                                      ; preds = %cusan_warn266, %mem.cont236
  store float %62, ptr %cusan_rawPtr240, align 4, !dbg !58, !tbaa !46, !cusan_instrumented !13
  %63 = add nuw nsw i32 %38, 2, !dbg !59
  %64 = icmp eq i32 %63, 1280, !dbg !60
  br i1 %64, label %.loopexit.loopexit, label %37, !dbg !50, !llvm.loop !61

.loopexit.loopexit:                               ; preds = %mem.cont267
  br label %.loopexit, !dbg !64

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont
  ret void, !dbg !64

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn80:                                     ; preds = %30
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !13
  br label %mem.cont81, !dbg !45

cusan_warn111:                                    ; preds = %37
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !13
  br label %mem.cont112, !dbg !52

cusan_warn142:                                    ; preds = %mem.cont112
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !55, !cusan_instrumented !13
  br label %mem.cont143, !dbg !55

cusan_warn173:                                    ; preds = %mem.cont143
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !13
  br label %mem.cont174, !dbg !58

cusan_warn204:                                    ; preds = %mem.cont174
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !13
  br label %mem.cont205, !dbg !52

cusan_warn235:                                    ; preds = %mem.cont205
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !55, !cusan_instrumented !13
  br label %mem.cont236, !dbg !55

cusan_warn266:                                    ; preds = %mem.cont236
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !13
  br label %mem.cont267, !dbg !58
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z15doitgen_kernel2PfS_S_i(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readnone captures(none) %2, i32 noundef %3) local_unnamed_addr #1 !dbg !65 {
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
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !66
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !66
  %7 = add i32 %6, %5, !dbg !66
  %8 = add i32 %cusan_tid_x, %7, !dbg !66
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !66
  %10 = mul i32 %cusan_blk_z, %9, !dbg !66
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !66
  %12 = add i32 %11, %10, !dbg !66
  %13 = add i32 %cusan_blk_x, %12, !dbg !66
  %14 = mul i32 %13, %blockSize, !dbg !66
  %15 = add i32 %8, %14, !dbg !66
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !66
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !66
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !66
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !66
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !66
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !66
  %16 = add i64 %cusan_lowerV, 1, !dbg !66
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !66
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !66
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !66
  %cusan_isInvalid19 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !66
  br i1 %cusan_isInvalid19, label %cusan_warn, label %mem.cont, !dbg !66, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !66
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !66
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !66
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !66
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !68
  %19 = mul i32 %17, %18, !dbg !70
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !71
  %21 = add i32 %19, %20, !dbg !73
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !74
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !76
  %24 = mul nuw nsw i32 %22, %23, !dbg !78
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !79
  %26 = add nuw nsw i32 %24, %25, !dbg !81
  %27 = icmp slt i32 %21, 1280, !dbg !82
  %28 = icmp samesign ult i32 %26, 1280
  %29 = and i1 %27, %28, !dbg !83
  br i1 %29, label %30, label %39, !dbg !83

30:                                               ; preds = %mem.cont
  %31 = mul nsw i32 %3, 1638400
  %32 = mul nuw nsw i32 %26, 1280
  %33 = add nsw i32 %32, %21
  %34 = add i32 %33, %31
  %35 = sext i32 %34 to i64
  %36 = getelementptr inbounds float, ptr %1, i64 %35
  %cusan_origPtrInt = ptrtoint ptr %1 to i64
  %cusan_gepPtrInt = ptrtoint ptr %36 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %37 = getelementptr inbounds float, ptr %0, i64 %35
  %cusan_origPtrInt3 = ptrtoint ptr %0 to i64, !dbg !84
  %cusan_gepPtrInt4 = ptrtoint ptr %37 to i64, !dbg !84
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !84
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !84
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !84
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !84
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !84
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !84
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !84
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !84
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !84
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !84
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !84
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !84
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !84
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !84
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !84
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !84
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !84
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !84
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt, 48, !dbg !84
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !84
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !84
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !84
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !84
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !84
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !84
  %cusan_isLocali1 = trunc i64 %cusan_isLocal21 to i1, !dbg !84
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !84
  %cusan_tagPart24 = lshr i64 %cusan_ptrInt, %cusan_dynOff23, !dbg !84
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !84
  %cusan_alignMask = shl i64 8, %cusan_tag25, !dbg !84
  %cusan_alignMask26 = sub i64 %cusan_alignMask, 1, !dbg !84
  %cusan_alignMask27 = xor i64 %cusan_alignMask26, -1, !dbg !84
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask27, !dbg !84
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !84
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !84
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !84
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !84
  %cusan_isInvalid28 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !84
  %cusan_accessOff29 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !84
  %cusan_isInvalidLeft30 = icmp slt i64 %cusan_accessOff29, 8, !dbg !84
  %cusan_isInvalid31 = or i1 %cusan_isInvalid28, %cusan_isInvalidLeft30, !dbg !84
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid31, %cusan_isInvalidPtr, !dbg !84
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !84
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn32, label %mem.cont33, !dbg !84, !prof !18

mem.cont33:                                       ; preds = %cusan_warn32, %30
  %38 = load float, ptr %cusan_rawPtr, align 4, !dbg !84, !tbaa !46, !cusan_instrumented !13
  %cusan_ptrInt34 = ptrtoint ptr %cusan_newGEP to i64, !dbg !85
  %cusan_isInvalidPtr35 = icmp uge i64 %cusan_ptrInt34, -9223372036854775808, !dbg !85
  %cusan_rawPtrInt36 = and i64 %cusan_ptrInt34, -1152640029630136321, !dbg !85
  %cusan_rawPtr37 = inttoptr i64 %cusan_rawPtrInt36 to ptr, !dbg !85
  %cusan_isLocalShifted38 = lshr i64 %cusan_ptrInt34, 48, !dbg !85
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !85
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !85
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !85
  %cusan_ptrEpoch42 = lshr i64 %cusan_ptrInt34, 54, !dbg !85
  %cusan_ptrEpochCast43 = trunc i64 %cusan_ptrEpoch42 to i8, !dbg !85
  %cusan_isEpochInvalid44 = icmp ugt i8 %cusan_ptrEpochCast43, %cusan_epochRem, !dbg !85
  %cusan_isLocali145 = trunc i64 %cusan_isLocal39 to i1, !dbg !85
  %cusan_isEpochInvalidOrPtr46 = and i1 %cusan_isEpochInvalid44, %cusan_isLocali145, !dbg !85
  %cusan_tagPart47 = lshr i64 %cusan_ptrInt34, %cusan_dynOff41, !dbg !85
  %cusan_tag48 = and i64 %cusan_tagPart47, 63, !dbg !85
  %cusan_alignMask49 = shl i64 8, %cusan_tag48, !dbg !85
  %cusan_alignMask50 = sub i64 %cusan_alignMask49, 1, !dbg !85
  %cusan_alignMask51 = xor i64 %cusan_alignMask50, -1, !dbg !85
  %cusan_alignedPtrInt52 = and i64 %cusan_rawPtrInt36, %cusan_alignMask51, !dbg !85
  %cusan_alignedPtr53 = inttoptr i64 %cusan_alignedPtrInt52 to ptr, !dbg !85
  %cusan_exactSize54 = load i64, ptr %cusan_alignedPtr53, align 8, !dbg !85
  %cusan_bound55 = add i64 %cusan_rawPtrInt36, 4, !dbg !85
  %cusan_sizeBound56 = add i64 %cusan_alignedPtrInt52, %cusan_exactSize54, !dbg !85
  %cusan_isInvalid57 = icmp ugt i64 %cusan_bound55, %cusan_sizeBound56, !dbg !85
  %cusan_accessOff58 = sub i64 %cusan_rawPtrInt36, %cusan_alignedPtrInt52, !dbg !85
  %cusan_isInvalidLeft59 = icmp slt i64 %cusan_accessOff58, 8, !dbg !85
  %cusan_isInvalid60 = or i1 %cusan_isInvalid57, %cusan_isInvalidLeft59, !dbg !85
  %cusan_isInvalidFinal61 = or i1 %cusan_isInvalid60, %cusan_isInvalidPtr35, !dbg !85
  %cusan_isInvalidOrEpoch62 = or i1 %cusan_isInvalidFinal61, %cusan_isEpochInvalidOrPtr46, !dbg !85
  br i1 %cusan_isInvalidOrEpoch62, label %cusan_warn63, label %mem.cont64, !dbg !85, !prof !18

mem.cont64:                                       ; preds = %cusan_warn63, %mem.cont33
  store float %38, ptr %cusan_rawPtr37, align 4, !dbg !85, !tbaa !46, !cusan_instrumented !13
  br label %39, !dbg !86

39:                                               ; preds = %mem.cont64, %mem.cont
  ret void, !dbg !87

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !66, !cusan_instrumented !13
  br label %mem.cont, !dbg !66

cusan_warn32:                                     ; preds = %30
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !84, !cusan_instrumented !13
  br label %mem.cont33, !dbg !84

cusan_warn63:                                     ; preds = %mem.cont33
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !85, !cusan_instrumented !13
  br label %mem.cont64, !dbg !85
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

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
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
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
!7 = !DIFile(filename: "doitgen.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/DOITGEN")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "doitgen_kernel1", scope: !7, file: !7, line: 106, type: !12, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 108, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 108, column: 24, scope: !11)
!22 = !DILocation(line: 108, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 108, column: 37, scope: !11)
!26 = !DILocation(line: 108, column: 35, scope: !11)
!27 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 109, column: 11, scope: !11)
!30 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 80, type: !12, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 109, column: 24, scope: !11)
!33 = !DILocation(line: 109, column: 22, scope: !11)
!34 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 109, column: 37, scope: !11)
!37 = !DILocation(line: 109, column: 35, scope: !11)
!38 = !DILocation(line: 111, column: 10, scope: !11)
!39 = !DILocation(line: 111, column: 16, scope: !11)
!40 = !DILocation(line: 113, column: 11, scope: !11)
!41 = !DILocation(line: 113, column: 27, scope: !11)
!42 = !DILocation(line: 113, column: 23, scope: !11)
!43 = !DILocation(line: 113, column: 32, scope: !11)
!44 = !DILocation(line: 113, column: 5, scope: !11)
!45 = !DILocation(line: 113, column: 37, scope: !11)
!46 = !{!47, !47, i64 0}
!47 = !{!"float", !48, i64 0}
!48 = !{!"omnipotent char", !49, i64 0}
!49 = !{!"Simple C++ TBAA"}
!50 = !DILocation(line: 115, column: 5, scope: !11)
!51 = !DILocation(line: 118, column: 36, scope: !11)
!52 = !DILocation(line: 118, column: 11, scope: !11)
!53 = !DILocation(line: 118, column: 48, scope: !11)
!54 = !DILocation(line: 118, column: 53, scope: !11)
!55 = !DILocation(line: 118, column: 43, scope: !11)
!56 = !DILocation(line: 118, column: 41, scope: !11)
!57 = !DILocation(line: 117, column: 43, scope: !11)
!58 = !DILocation(line: 116, column: 39, scope: !11)
!59 = !DILocation(line: 115, column: 30, scope: !11)
!60 = !DILocation(line: 115, column: 23, scope: !11)
!61 = distinct !{!61, !50, !62, !63}
!62 = !DILocation(line: 119, column: 5, scope: !11)
!63 = !{!"llvm.loop.mustprogress"}
!64 = !DILocation(line: 121, column: 1, scope: !11)
!65 = distinct !DISubprogram(name: "doitgen_kernel2", scope: !7, file: !7, line: 123, type: !12, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!66 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !67)
!67 = distinct !DILocation(line: 125, column: 11, scope: !65)
!68 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !69)
!69 = distinct !DILocation(line: 125, column: 24, scope: !65)
!70 = !DILocation(line: 125, column: 22, scope: !65)
!71 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !72)
!72 = distinct !DILocation(line: 125, column: 37, scope: !65)
!73 = !DILocation(line: 125, column: 35, scope: !65)
!74 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !75)
!75 = distinct !DILocation(line: 126, column: 11, scope: !65)
!76 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !77)
!77 = distinct !DILocation(line: 126, column: 24, scope: !65)
!78 = !DILocation(line: 126, column: 22, scope: !65)
!79 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !80)
!80 = distinct !DILocation(line: 126, column: 37, scope: !65)
!81 = !DILocation(line: 126, column: 35, scope: !65)
!82 = !DILocation(line: 128, column: 10, scope: !65)
!83 = !DILocation(line: 128, column: 16, scope: !65)
!84 = !DILocation(line: 129, column: 37, scope: !65)
!85 = !DILocation(line: 129, column: 35, scope: !65)
!86 = !DILocation(line: 130, column: 3, scope: !65)
!87 = !DILocation(line: 131, column: 1, scope: !65)
