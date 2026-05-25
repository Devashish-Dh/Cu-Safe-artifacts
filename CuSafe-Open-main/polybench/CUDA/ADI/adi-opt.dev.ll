; ModuleID = 'adi.dev.ll'
source_filename = "adi.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel1iPfS_S_(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid272 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid272, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %19 = mul i32 %17, %18, !dbg !22
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %21 = add i32 %19, %20, !dbg !26
  %22 = icmp slt i32 %21, %0, !dbg !27
  %23 = icmp sgt i32 %0, 1
  %24 = and i1 %22, %23, !dbg !28
  br i1 %24, label %25, label %.loopexit, !dbg !28

25:                                               ; preds = %mem.cont
  %26 = shl nsw i32 %21, 10
  %27 = add i32 %26, -1
  %28 = sext i32 %26 to i64, !dbg !29
  %29 = shl nsw i64 %28, 2, !dbg !29
  %30 = getelementptr i8, ptr %3, i64 %29, !dbg !29
  %cusan_origPtrInt = ptrtoint ptr %3 to i64, !dbg !29
  %cusan_gepPtrInt = ptrtoint ptr %30 to i64, !dbg !29
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !29
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !29
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !29
  %cusan_dynOff15 = add i64 %cusan_dynOff, 41, !dbg !29
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff15, !dbg !29
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !29
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !29
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !29
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !29
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !29
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !29
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !29
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !29
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !29
  %31 = add nsw i32 %0, -2, !dbg !29
  %32 = zext nneg i32 %31 to i64, !dbg !29
  %33 = add nsw i64 %28, %32, !dbg !29
  %34 = shl nsw i64 %33, 2, !dbg !29
  %35 = add nsw i64 %34, 8, !dbg !29
  %36 = getelementptr i8, ptr %3, i64 %35, !dbg !29
  %cusan_origPtrInt16 = ptrtoint ptr %3 to i64, !dbg !29
  %cusan_gepPtrInt17 = ptrtoint ptr %36 to i64, !dbg !29
  %cusan_isLocalShifted18 = lshr i64 %cusan_origPtrInt16, 48, !dbg !29
  %cusan_isLocal19 = and i64 %cusan_isLocalShifted18, 1, !dbg !29
  %cusan_dynOff20 = mul i64 %cusan_isLocal19, 8, !dbg !29
  %cusan_dynOff21 = add i64 %cusan_dynOff20, 41, !dbg !29
  %cusan_tagPart22 = lshr i64 %cusan_origPtrInt16, %cusan_dynOff21, !dbg !29
  %cusan_tag23 = and i64 %cusan_tagPart22, 63, !dbg !29
  %cusan_shiftBaseSize24 = add i64 %cusan_tag23, 3, !dbg !29
  %cusan_leastBits25 = xor i64 %cusan_origPtrInt16, %cusan_gepPtrInt17, !dbg !29
  %cusan_isInvalid26 = lshr i64 %cusan_leastBits25, %cusan_shiftBaseSize24, !dbg !29
  %cusan_isInvalidCmp27 = icmp ugt i64 %cusan_isInvalid26, 0, !dbg !29
  %cusan_isInvalidZExt28 = zext i1 %cusan_isInvalidCmp27 to i64, !dbg !29
  %cusan_isInvalidShifted29 = shl i64 %cusan_isInvalidZExt28, 63, !dbg !29
  %cusan_newGEPInt30 = or i64 %cusan_gepPtrInt17, %cusan_isInvalidShifted29, !dbg !29
  %cusan_newGEP31 = inttoptr i64 %cusan_newGEPInt30 to ptr, !dbg !29
  %37 = getelementptr i8, ptr %2, i64 %29, !dbg !29
  %cusan_origPtrInt32 = ptrtoint ptr %2 to i64, !dbg !29
  %cusan_gepPtrInt33 = ptrtoint ptr %37 to i64, !dbg !29
  %cusan_isLocalShifted34 = lshr i64 %cusan_origPtrInt32, 48, !dbg !29
  %cusan_isLocal35 = and i64 %cusan_isLocalShifted34, 1, !dbg !29
  %cusan_dynOff36 = mul i64 %cusan_isLocal35, 8, !dbg !29
  %cusan_dynOff37 = add i64 %cusan_dynOff36, 41, !dbg !29
  %cusan_tagPart38 = lshr i64 %cusan_origPtrInt32, %cusan_dynOff37, !dbg !29
  %cusan_tag39 = and i64 %cusan_tagPart38, 63, !dbg !29
  %cusan_shiftBaseSize40 = add i64 %cusan_tag39, 3, !dbg !29
  %cusan_leastBits41 = xor i64 %cusan_origPtrInt32, %cusan_gepPtrInt33, !dbg !29
  %cusan_isInvalid42 = lshr i64 %cusan_leastBits41, %cusan_shiftBaseSize40, !dbg !29
  %cusan_isInvalidCmp43 = icmp ugt i64 %cusan_isInvalid42, 0, !dbg !29
  %cusan_isInvalidZExt44 = zext i1 %cusan_isInvalidCmp43 to i64, !dbg !29
  %cusan_isInvalidShifted45 = shl i64 %cusan_isInvalidZExt44, 63, !dbg !29
  %cusan_newGEPInt46 = or i64 %cusan_gepPtrInt33, %cusan_isInvalidShifted45, !dbg !29
  %cusan_newGEP47 = inttoptr i64 %cusan_newGEPInt46 to ptr, !dbg !29
  %38 = getelementptr i8, ptr %2, i64 %35, !dbg !29
  %cusan_origPtrInt48 = ptrtoint ptr %2 to i64, !dbg !29
  %cusan_gepPtrInt49 = ptrtoint ptr %38 to i64, !dbg !29
  %cusan_isLocalShifted50 = lshr i64 %cusan_origPtrInt48, 48, !dbg !29
  %cusan_isLocal51 = and i64 %cusan_isLocalShifted50, 1, !dbg !29
  %cusan_dynOff52 = mul i64 %cusan_isLocal51, 8, !dbg !29
  %cusan_dynOff53 = add i64 %cusan_dynOff52, 41, !dbg !29
  %cusan_tagPart54 = lshr i64 %cusan_origPtrInt48, %cusan_dynOff53, !dbg !29
  %cusan_tag55 = and i64 %cusan_tagPart54, 63, !dbg !29
  %cusan_shiftBaseSize56 = add i64 %cusan_tag55, 3, !dbg !29
  %cusan_leastBits57 = xor i64 %cusan_origPtrInt48, %cusan_gepPtrInt49, !dbg !29
  %cusan_isInvalid58 = lshr i64 %cusan_leastBits57, %cusan_shiftBaseSize56, !dbg !29
  %cusan_isInvalidCmp59 = icmp ugt i64 %cusan_isInvalid58, 0, !dbg !29
  %cusan_isInvalidZExt60 = zext i1 %cusan_isInvalidCmp59 to i64, !dbg !29
  %cusan_isInvalidShifted61 = shl i64 %cusan_isInvalidZExt60, 63, !dbg !29
  %cusan_newGEPInt62 = or i64 %cusan_gepPtrInt49, %cusan_isInvalidShifted61, !dbg !29
  %cusan_newGEP63 = inttoptr i64 %cusan_newGEPInt62 to ptr, !dbg !29
  %39 = icmp ult ptr %30, %cusan_newGEP63, !dbg !29
  %40 = icmp ult ptr %37, %cusan_newGEP31, !dbg !29
  %41 = and i1 %39, %40, !dbg !29
  br i1 %41, label %.preheader.lver.check, label %88, !dbg !29

.preheader.lver.check:                            ; preds = %25
  %42 = add nsw i64 %28, %32, !dbg !29
  %43 = shl nsw i64 %42, 2, !dbg !29
  %44 = add nsw i64 %43, 8, !dbg !29
  %scevgep = getelementptr i8, ptr %3, i64 %44, !dbg !29
  %cusan_origPtrInt64 = ptrtoint ptr %3 to i64, !dbg !29
  %cusan_gepPtrInt65 = ptrtoint ptr %scevgep to i64, !dbg !29
  %cusan_isLocalShifted66 = lshr i64 %cusan_origPtrInt64, 48, !dbg !29
  %cusan_isLocal67 = and i64 %cusan_isLocalShifted66, 1, !dbg !29
  %cusan_dynOff68 = mul i64 %cusan_isLocal67, 8, !dbg !29
  %cusan_dynOff69 = add i64 %cusan_dynOff68, 41, !dbg !29
  %cusan_tagPart70 = lshr i64 %cusan_origPtrInt64, %cusan_dynOff69, !dbg !29
  %cusan_tag71 = and i64 %cusan_tagPart70, 63, !dbg !29
  %cusan_shiftBaseSize72 = add i64 %cusan_tag71, 3, !dbg !29
  %cusan_leastBits73 = xor i64 %cusan_origPtrInt64, %cusan_gepPtrInt65, !dbg !29
  %cusan_isInvalid74 = lshr i64 %cusan_leastBits73, %cusan_shiftBaseSize72, !dbg !29
  %cusan_isInvalidCmp75 = icmp ugt i64 %cusan_isInvalid74, 0, !dbg !29
  %cusan_isInvalidZExt76 = zext i1 %cusan_isInvalidCmp75 to i64, !dbg !29
  %cusan_isInvalidShifted77 = shl i64 %cusan_isInvalidZExt76, 63, !dbg !29
  %cusan_newGEPInt78 = or i64 %cusan_gepPtrInt65, %cusan_isInvalidShifted77, !dbg !29
  %cusan_newGEP79 = inttoptr i64 %cusan_newGEPInt78 to ptr, !dbg !29
  %scevgep5 = getelementptr i8, ptr %2, i64 %44, !dbg !29
  %cusan_origPtrInt80 = ptrtoint ptr %2 to i64, !dbg !29
  %cusan_gepPtrInt81 = ptrtoint ptr %scevgep5 to i64, !dbg !29
  %cusan_isLocalShifted82 = lshr i64 %cusan_origPtrInt80, 48, !dbg !29
  %cusan_isLocal83 = and i64 %cusan_isLocalShifted82, 1, !dbg !29
  %cusan_dynOff84 = mul i64 %cusan_isLocal83, 8, !dbg !29
  %cusan_dynOff85 = add i64 %cusan_dynOff84, 41, !dbg !29
  %cusan_tagPart86 = lshr i64 %cusan_origPtrInt80, %cusan_dynOff85, !dbg !29
  %cusan_tag87 = and i64 %cusan_tagPart86, 63, !dbg !29
  %cusan_shiftBaseSize88 = add i64 %cusan_tag87, 3, !dbg !29
  %cusan_leastBits89 = xor i64 %cusan_origPtrInt80, %cusan_gepPtrInt81, !dbg !29
  %cusan_isInvalid90 = lshr i64 %cusan_leastBits89, %cusan_shiftBaseSize88, !dbg !29
  %cusan_isInvalidCmp91 = icmp ugt i64 %cusan_isInvalid90, 0, !dbg !29
  %cusan_isInvalidZExt92 = zext i1 %cusan_isInvalidCmp91 to i64, !dbg !29
  %cusan_isInvalidShifted93 = shl i64 %cusan_isInvalidZExt92, 63, !dbg !29
  %cusan_newGEPInt94 = or i64 %cusan_gepPtrInt81, %cusan_isInvalidShifted93, !dbg !29
  %cusan_newGEP95 = inttoptr i64 %cusan_newGEPInt94 to ptr, !dbg !29
  %bound0 = icmp ult ptr %30, %cusan_newGEP95, !dbg !29
  %bound1 = icmp ult ptr %37, %cusan_newGEP79, !dbg !29
  %found.conflict = and i1 %bound0, %bound1, !dbg !29
  br i1 %found.conflict, label %.preheader.lver.orig.preheader, label %.preheader.ph, !dbg !29

.preheader.lver.orig.preheader:                   ; preds = %.preheader.lver.check
  br label %.preheader.lver.orig, !dbg !29

.preheader.lver.orig:                             ; preds = %.preheader.lver.orig.preheader, %mem.cont534
  %45 = phi i32 [ %68, %mem.cont534 ], [ 1, %.preheader.lver.orig.preheader ]
  %46 = add nsw i32 %45, %26, !dbg !30
  %47 = sext i32 %46 to i64, !dbg !31
  %48 = getelementptr inbounds float, ptr %3, i64 %47, !dbg !31
  %cusan_origPtrInt96 = ptrtoint ptr %3 to i64, !dbg !31
  %cusan_gepPtrInt97 = ptrtoint ptr %48 to i64, !dbg !31
  %cusan_isLocalShifted98 = lshr i64 %cusan_origPtrInt96, 48, !dbg !31
  %cusan_isLocal99 = and i64 %cusan_isLocalShifted98, 1, !dbg !31
  %cusan_dynOff100 = mul i64 %cusan_isLocal99, 8, !dbg !31
  %cusan_dynOff101 = add i64 %cusan_dynOff100, 41, !dbg !31
  %cusan_tagPart102 = lshr i64 %cusan_origPtrInt96, %cusan_dynOff101, !dbg !31
  %cusan_tag103 = and i64 %cusan_tagPart102, 63, !dbg !31
  %cusan_shiftBaseSize104 = add i64 %cusan_tag103, 3, !dbg !31
  %cusan_leastBits105 = xor i64 %cusan_origPtrInt96, %cusan_gepPtrInt97, !dbg !31
  %cusan_isInvalid106 = lshr i64 %cusan_leastBits105, %cusan_shiftBaseSize104, !dbg !31
  %cusan_isInvalidCmp107 = icmp ugt i64 %cusan_isInvalid106, 0, !dbg !31
  %cusan_isInvalidZExt108 = zext i1 %cusan_isInvalidCmp107 to i64, !dbg !31
  %cusan_isInvalidShifted109 = shl i64 %cusan_isInvalidZExt108, 63, !dbg !31
  %cusan_newGEPInt110 = or i64 %cusan_gepPtrInt97, %cusan_isInvalidShifted109, !dbg !31
  %cusan_newGEP111 = inttoptr i64 %cusan_newGEPInt110 to ptr, !dbg !31
  %cusan_ptrInt = ptrtoint ptr %48 to i64, !dbg !31
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !31
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !31
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !31
  %cusan_isLocalShifted273 = lshr i64 %cusan_ptrInt, 48, !dbg !31
  %cusan_isLocal274 = and i64 %cusan_isLocalShifted273, 1, !dbg !31
  %cusan_dynOff275 = mul i64 %cusan_isLocal274, 8, !dbg !31
  %cusan_dynOff276 = add i64 %cusan_dynOff275, 41, !dbg !31
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !31
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !31
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !31
  %cusan_isLocali1 = trunc i64 %cusan_isLocal274 to i1, !dbg !31
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !31
  %cusan_tagPart277 = lshr i64 %cusan_ptrInt, %cusan_dynOff276, !dbg !31
  %cusan_tag278 = and i64 %cusan_tagPart277, 63, !dbg !31
  %cusan_alignMask = shl i64 8, %cusan_tag278, !dbg !31
  %cusan_alignMask279 = sub i64 %cusan_alignMask, 1, !dbg !31
  %cusan_alignMask280 = xor i64 %cusan_alignMask279, -1, !dbg !31
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask280, !dbg !31
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !31
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !31
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !31
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !31
  %cusan_isInvalid281 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !31
  %cusan_accessOff282 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !31
  %cusan_isInvalidLeft283 = icmp slt i64 %cusan_accessOff282, 8, !dbg !31
  %cusan_isInvalid284 = or i1 %cusan_isInvalid281, %cusan_isInvalidLeft283, !dbg !31
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid284, %cusan_isInvalidPtr, !dbg !31
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !31
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn285, label %mem.cont286, !dbg !31, !prof !18

mem.cont286:                                      ; preds = %cusan_warn285, %.preheader.lver.orig
  %49 = load float, ptr %cusan_rawPtr, align 4, !dbg !31, !tbaa !32, !cusan_instrumented !13
  %50 = add i32 %27, %45, !dbg !36
  %51 = sext i32 %50 to i64, !dbg !37
  %52 = getelementptr inbounds float, ptr %3, i64 %51, !dbg !37
  %cusan_origPtrInt112 = ptrtoint ptr %3 to i64, !dbg !37
  %cusan_gepPtrInt113 = ptrtoint ptr %52 to i64, !dbg !37
  %cusan_isLocalShifted114 = lshr i64 %cusan_origPtrInt112, 48, !dbg !37
  %cusan_isLocal115 = and i64 %cusan_isLocalShifted114, 1, !dbg !37
  %cusan_dynOff116 = mul i64 %cusan_isLocal115, 8, !dbg !37
  %cusan_dynOff117 = add i64 %cusan_dynOff116, 41, !dbg !37
  %cusan_tagPart118 = lshr i64 %cusan_origPtrInt112, %cusan_dynOff117, !dbg !37
  %cusan_tag119 = and i64 %cusan_tagPart118, 63, !dbg !37
  %cusan_shiftBaseSize120 = add i64 %cusan_tag119, 3, !dbg !37
  %cusan_leastBits121 = xor i64 %cusan_origPtrInt112, %cusan_gepPtrInt113, !dbg !37
  %cusan_isInvalid122 = lshr i64 %cusan_leastBits121, %cusan_shiftBaseSize120, !dbg !37
  %cusan_isInvalidCmp123 = icmp ugt i64 %cusan_isInvalid122, 0, !dbg !37
  %cusan_isInvalidZExt124 = zext i1 %cusan_isInvalidCmp123 to i64, !dbg !37
  %cusan_isInvalidShifted125 = shl i64 %cusan_isInvalidZExt124, 63, !dbg !37
  %cusan_newGEPInt126 = or i64 %cusan_gepPtrInt113, %cusan_isInvalidShifted125, !dbg !37
  %cusan_newGEP127 = inttoptr i64 %cusan_newGEPInt126 to ptr, !dbg !37
  %cusan_ptrInt287 = ptrtoint ptr %cusan_newGEP127 to i64, !dbg !37
  %cusan_isInvalidPtr288 = icmp uge i64 %cusan_ptrInt287, -9223372036854775808, !dbg !37
  %cusan_rawPtrInt289 = and i64 %cusan_ptrInt287, -1152640029630136321, !dbg !37
  %cusan_rawPtr290 = inttoptr i64 %cusan_rawPtrInt289 to ptr, !dbg !37
  %cusan_isLocalShifted291 = lshr i64 %cusan_ptrInt287, 48, !dbg !37
  %cusan_isLocal292 = and i64 %cusan_isLocalShifted291, 1, !dbg !37
  %cusan_dynOff293 = mul i64 %cusan_isLocal292, 8, !dbg !37
  %cusan_dynOff294 = add i64 %cusan_dynOff293, 41, !dbg !37
  %cusan_ptrEpoch295 = lshr i64 %cusan_ptrInt287, 54, !dbg !37
  %cusan_ptrEpochCast296 = trunc i64 %cusan_ptrEpoch295 to i8, !dbg !37
  %cusan_isEpochInvalid297 = icmp ugt i8 %cusan_ptrEpochCast296, %cusan_epochRem, !dbg !37
  %cusan_isLocali1298 = trunc i64 %cusan_isLocal292 to i1, !dbg !37
  %cusan_isEpochInvalidOrPtr299 = and i1 %cusan_isEpochInvalid297, %cusan_isLocali1298, !dbg !37
  %cusan_tagPart300 = lshr i64 %cusan_ptrInt287, %cusan_dynOff294, !dbg !37
  %cusan_tag301 = and i64 %cusan_tagPart300, 63, !dbg !37
  %cusan_alignMask302 = shl i64 8, %cusan_tag301, !dbg !37
  %cusan_alignMask303 = sub i64 %cusan_alignMask302, 1, !dbg !37
  %cusan_alignMask304 = xor i64 %cusan_alignMask303, -1, !dbg !37
  %cusan_alignedPtrInt305 = and i64 %cusan_rawPtrInt289, %cusan_alignMask304, !dbg !37
  %cusan_alignedPtr306 = inttoptr i64 %cusan_alignedPtrInt305 to ptr, !dbg !37
  %cusan_exactSize307 = load i64, ptr %cusan_alignedPtr306, align 8, !dbg !37
  %cusan_bound308 = add i64 %cusan_rawPtrInt289, 4, !dbg !37
  %cusan_sizeBound309 = add i64 %cusan_alignedPtrInt305, %cusan_exactSize307, !dbg !37
  %cusan_isInvalid310 = icmp ugt i64 %cusan_bound308, %cusan_sizeBound309, !dbg !37
  %cusan_accessOff311 = sub i64 %cusan_rawPtrInt289, %cusan_alignedPtrInt305, !dbg !37
  %cusan_isInvalidLeft312 = icmp slt i64 %cusan_accessOff311, 8, !dbg !37
  %cusan_isInvalid313 = or i1 %cusan_isInvalid310, %cusan_isInvalidLeft312, !dbg !37
  %cusan_isInvalidFinal314 = or i1 %cusan_isInvalid313, %cusan_isInvalidPtr288, !dbg !37
  %cusan_isInvalidOrEpoch315 = or i1 %cusan_isInvalidFinal314, %cusan_isEpochInvalidOrPtr299, !dbg !37
  br i1 %cusan_isInvalidOrEpoch315, label %cusan_warn316, label %mem.cont317, !dbg !37, !prof !18

mem.cont317:                                      ; preds = %cusan_warn316, %mem.cont286
  %53 = load float, ptr %cusan_rawPtr290, align 4, !dbg !37, !tbaa !32, !cusan_instrumented !13
  %54 = getelementptr inbounds float, ptr %1, i64 %47, !dbg !38
  %cusan_origPtrInt128 = ptrtoint ptr %1 to i64, !dbg !38
  %cusan_gepPtrInt129 = ptrtoint ptr %54 to i64, !dbg !38
  %cusan_isLocalShifted130 = lshr i64 %cusan_origPtrInt128, 48, !dbg !38
  %cusan_isLocal131 = and i64 %cusan_isLocalShifted130, 1, !dbg !38
  %cusan_dynOff132 = mul i64 %cusan_isLocal131, 8, !dbg !38
  %cusan_dynOff133 = add i64 %cusan_dynOff132, 41, !dbg !38
  %cusan_tagPart134 = lshr i64 %cusan_origPtrInt128, %cusan_dynOff133, !dbg !38
  %cusan_tag135 = and i64 %cusan_tagPart134, 63, !dbg !38
  %cusan_shiftBaseSize136 = add i64 %cusan_tag135, 3, !dbg !38
  %cusan_leastBits137 = xor i64 %cusan_origPtrInt128, %cusan_gepPtrInt129, !dbg !38
  %cusan_isInvalid138 = lshr i64 %cusan_leastBits137, %cusan_shiftBaseSize136, !dbg !38
  %cusan_isInvalidCmp139 = icmp ugt i64 %cusan_isInvalid138, 0, !dbg !38
  %cusan_isInvalidZExt140 = zext i1 %cusan_isInvalidCmp139 to i64, !dbg !38
  %cusan_isInvalidShifted141 = shl i64 %cusan_isInvalidZExt140, 63, !dbg !38
  %cusan_newGEPInt142 = or i64 %cusan_gepPtrInt129, %cusan_isInvalidShifted141, !dbg !38
  %cusan_newGEP143 = inttoptr i64 %cusan_newGEPInt142 to ptr, !dbg !38
  %cusan_ptrInt318 = ptrtoint ptr %54 to i64, !dbg !38
  %cusan_isInvalidPtr319 = icmp uge i64 %cusan_ptrInt318, -9223372036854775808, !dbg !38
  %cusan_rawPtrInt320 = and i64 %cusan_ptrInt318, -1152640029630136321, !dbg !38
  %cusan_rawPtr321 = inttoptr i64 %cusan_rawPtrInt320 to ptr, !dbg !38
  %cusan_isLocalShifted322 = lshr i64 %cusan_ptrInt318, 48, !dbg !38
  %cusan_isLocal323 = and i64 %cusan_isLocalShifted322, 1, !dbg !38
  %cusan_dynOff324 = mul i64 %cusan_isLocal323, 8, !dbg !38
  %cusan_dynOff325 = add i64 %cusan_dynOff324, 41, !dbg !38
  %cusan_ptrEpoch326 = lshr i64 %cusan_ptrInt318, 54, !dbg !38
  %cusan_ptrEpochCast327 = trunc i64 %cusan_ptrEpoch326 to i8, !dbg !38
  %cusan_isEpochInvalid328 = icmp ugt i8 %cusan_ptrEpochCast327, %cusan_epochRem, !dbg !38
  %cusan_isLocali1329 = trunc i64 %cusan_isLocal323 to i1, !dbg !38
  %cusan_isEpochInvalidOrPtr330 = and i1 %cusan_isEpochInvalid328, %cusan_isLocali1329, !dbg !38
  %cusan_tagPart331 = lshr i64 %cusan_ptrInt318, %cusan_dynOff325, !dbg !38
  %cusan_tag332 = and i64 %cusan_tagPart331, 63, !dbg !38
  %cusan_alignMask333 = shl i64 8, %cusan_tag332, !dbg !38
  %cusan_alignMask334 = sub i64 %cusan_alignMask333, 1, !dbg !38
  %cusan_alignMask335 = xor i64 %cusan_alignMask334, -1, !dbg !38
  %cusan_alignedPtrInt336 = and i64 %cusan_rawPtrInt320, %cusan_alignMask335, !dbg !38
  %cusan_alignedPtr337 = inttoptr i64 %cusan_alignedPtrInt336 to ptr, !dbg !38
  %cusan_exactSize338 = load i64, ptr %cusan_alignedPtr337, align 8, !dbg !38
  %cusan_bound339 = add i64 %cusan_rawPtrInt320, 4, !dbg !38
  %cusan_sizeBound340 = add i64 %cusan_alignedPtrInt336, %cusan_exactSize338, !dbg !38
  %cusan_isInvalid341 = icmp ugt i64 %cusan_bound339, %cusan_sizeBound340, !dbg !38
  %cusan_accessOff342 = sub i64 %cusan_rawPtrInt320, %cusan_alignedPtrInt336, !dbg !38
  %cusan_isInvalidLeft343 = icmp slt i64 %cusan_accessOff342, 8, !dbg !38
  %cusan_isInvalid344 = or i1 %cusan_isInvalid341, %cusan_isInvalidLeft343, !dbg !38
  %cusan_isInvalidFinal345 = or i1 %cusan_isInvalid344, %cusan_isInvalidPtr319, !dbg !38
  %cusan_isInvalidOrEpoch346 = or i1 %cusan_isInvalidFinal345, %cusan_isEpochInvalidOrPtr330, !dbg !38
  br i1 %cusan_isInvalidOrEpoch346, label %cusan_warn347, label %mem.cont348, !dbg !38, !prof !18

mem.cont348:                                      ; preds = %cusan_warn347, %mem.cont317
  %55 = load float, ptr %cusan_rawPtr321, align 4, !dbg !38, !tbaa !32, !cusan_instrumented !13
  %56 = fmul contract float %53, %55, !dbg !39
  %57 = getelementptr inbounds float, ptr %2, i64 %51, !dbg !40
  %cusan_origPtrInt144 = ptrtoint ptr %2 to i64, !dbg !40
  %cusan_gepPtrInt145 = ptrtoint ptr %57 to i64, !dbg !40
  %cusan_isLocalShifted146 = lshr i64 %cusan_origPtrInt144, 48, !dbg !40
  %cusan_isLocal147 = and i64 %cusan_isLocalShifted146, 1, !dbg !40
  %cusan_dynOff148 = mul i64 %cusan_isLocal147, 8, !dbg !40
  %cusan_dynOff149 = add i64 %cusan_dynOff148, 41, !dbg !40
  %cusan_tagPart150 = lshr i64 %cusan_origPtrInt144, %cusan_dynOff149, !dbg !40
  %cusan_tag151 = and i64 %cusan_tagPart150, 63, !dbg !40
  %cusan_shiftBaseSize152 = add i64 %cusan_tag151, 3, !dbg !40
  %cusan_leastBits153 = xor i64 %cusan_origPtrInt144, %cusan_gepPtrInt145, !dbg !40
  %cusan_isInvalid154 = lshr i64 %cusan_leastBits153, %cusan_shiftBaseSize152, !dbg !40
  %cusan_isInvalidCmp155 = icmp ugt i64 %cusan_isInvalid154, 0, !dbg !40
  %cusan_isInvalidZExt156 = zext i1 %cusan_isInvalidCmp155 to i64, !dbg !40
  %cusan_isInvalidShifted157 = shl i64 %cusan_isInvalidZExt156, 63, !dbg !40
  %cusan_newGEPInt158 = or i64 %cusan_gepPtrInt145, %cusan_isInvalidShifted157, !dbg !40
  %cusan_newGEP159 = inttoptr i64 %cusan_newGEPInt158 to ptr, !dbg !40
  %cusan_ptrInt349 = ptrtoint ptr %57 to i64, !dbg !40
  %cusan_isInvalidPtr350 = icmp uge i64 %cusan_ptrInt349, -9223372036854775808, !dbg !40
  %cusan_rawPtrInt351 = and i64 %cusan_ptrInt349, -1152640029630136321, !dbg !40
  %cusan_rawPtr352 = inttoptr i64 %cusan_rawPtrInt351 to ptr, !dbg !40
  %cusan_isLocalShifted353 = lshr i64 %cusan_ptrInt349, 48, !dbg !40
  %cusan_isLocal354 = and i64 %cusan_isLocalShifted353, 1, !dbg !40
  %cusan_dynOff355 = mul i64 %cusan_isLocal354, 8, !dbg !40
  %cusan_dynOff356 = add i64 %cusan_dynOff355, 41, !dbg !40
  %cusan_ptrEpoch357 = lshr i64 %cusan_ptrInt349, 54, !dbg !40
  %cusan_ptrEpochCast358 = trunc i64 %cusan_ptrEpoch357 to i8, !dbg !40
  %cusan_isEpochInvalid359 = icmp ugt i8 %cusan_ptrEpochCast358, %cusan_epochRem, !dbg !40
  %cusan_isLocali1360 = trunc i64 %cusan_isLocal354 to i1, !dbg !40
  %cusan_isEpochInvalidOrPtr361 = and i1 %cusan_isEpochInvalid359, %cusan_isLocali1360, !dbg !40
  %cusan_tagPart362 = lshr i64 %cusan_ptrInt349, %cusan_dynOff356, !dbg !40
  %cusan_tag363 = and i64 %cusan_tagPart362, 63, !dbg !40
  %cusan_alignMask364 = shl i64 8, %cusan_tag363, !dbg !40
  %cusan_alignMask365 = sub i64 %cusan_alignMask364, 1, !dbg !40
  %cusan_alignMask366 = xor i64 %cusan_alignMask365, -1, !dbg !40
  %cusan_alignedPtrInt367 = and i64 %cusan_rawPtrInt351, %cusan_alignMask366, !dbg !40
  %cusan_alignedPtr368 = inttoptr i64 %cusan_alignedPtrInt367 to ptr, !dbg !40
  %cusan_exactSize369 = load i64, ptr %cusan_alignedPtr368, align 8, !dbg !40
  %cusan_bound370 = add i64 %cusan_rawPtrInt351, 4, !dbg !40
  %cusan_sizeBound371 = add i64 %cusan_alignedPtrInt367, %cusan_exactSize369, !dbg !40
  %cusan_isInvalid372 = icmp ugt i64 %cusan_bound370, %cusan_sizeBound371, !dbg !40
  %cusan_accessOff373 = sub i64 %cusan_rawPtrInt351, %cusan_alignedPtrInt367, !dbg !40
  %cusan_isInvalidLeft374 = icmp slt i64 %cusan_accessOff373, 8, !dbg !40
  %cusan_isInvalid375 = or i1 %cusan_isInvalid372, %cusan_isInvalidLeft374, !dbg !40
  %cusan_isInvalidFinal376 = or i1 %cusan_isInvalid375, %cusan_isInvalidPtr350, !dbg !40
  %cusan_isInvalidOrEpoch377 = or i1 %cusan_isInvalidFinal376, %cusan_isEpochInvalidOrPtr361, !dbg !40
  br i1 %cusan_isInvalidOrEpoch377, label %cusan_warn378, label %mem.cont379, !dbg !40, !prof !18

mem.cont379:                                      ; preds = %cusan_warn378, %mem.cont348
  %58 = load float, ptr %cusan_rawPtr352, align 4, !dbg !40, !tbaa !32, !cusan_instrumented !13
  %59 = fdiv contract float %56, %58, !dbg !41
  %60 = fsub contract float %49, %59, !dbg !42
  %cusan_ptrInt380 = ptrtoint ptr %cusan_newGEP111 to i64, !dbg !43
  %cusan_isInvalidPtr381 = icmp uge i64 %cusan_ptrInt380, -9223372036854775808, !dbg !43
  %cusan_rawPtrInt382 = and i64 %cusan_ptrInt380, -1152640029630136321, !dbg !43
  %cusan_rawPtr383 = inttoptr i64 %cusan_rawPtrInt382 to ptr, !dbg !43
  %cusan_isLocalShifted384 = lshr i64 %cusan_ptrInt380, 48, !dbg !43
  %cusan_isLocal385 = and i64 %cusan_isLocalShifted384, 1, !dbg !43
  %cusan_dynOff386 = mul i64 %cusan_isLocal385, 8, !dbg !43
  %cusan_dynOff387 = add i64 %cusan_dynOff386, 41, !dbg !43
  %cusan_ptrEpoch388 = lshr i64 %cusan_ptrInt380, 54, !dbg !43
  %cusan_ptrEpochCast389 = trunc i64 %cusan_ptrEpoch388 to i8, !dbg !43
  %cusan_isEpochInvalid390 = icmp ugt i8 %cusan_ptrEpochCast389, %cusan_epochRem, !dbg !43
  %cusan_isLocali1391 = trunc i64 %cusan_isLocal385 to i1, !dbg !43
  %cusan_isEpochInvalidOrPtr392 = and i1 %cusan_isEpochInvalid390, %cusan_isLocali1391, !dbg !43
  %cusan_tagPart393 = lshr i64 %cusan_ptrInt380, %cusan_dynOff387, !dbg !43
  %cusan_tag394 = and i64 %cusan_tagPart393, 63, !dbg !43
  %cusan_alignMask395 = shl i64 8, %cusan_tag394, !dbg !43
  %cusan_alignMask396 = sub i64 %cusan_alignMask395, 1, !dbg !43
  %cusan_alignMask397 = xor i64 %cusan_alignMask396, -1, !dbg !43
  %cusan_alignedPtrInt398 = and i64 %cusan_rawPtrInt382, %cusan_alignMask397, !dbg !43
  %cusan_alignedPtr399 = inttoptr i64 %cusan_alignedPtrInt398 to ptr, !dbg !43
  %cusan_exactSize400 = load i64, ptr %cusan_alignedPtr399, align 8, !dbg !43
  %cusan_bound401 = add i64 %cusan_rawPtrInt382, 4, !dbg !43
  %cusan_sizeBound402 = add i64 %cusan_alignedPtrInt398, %cusan_exactSize400, !dbg !43
  %cusan_isInvalid403 = icmp ugt i64 %cusan_bound401, %cusan_sizeBound402, !dbg !43
  %cusan_accessOff404 = sub i64 %cusan_rawPtrInt382, %cusan_alignedPtrInt398, !dbg !43
  %cusan_isInvalidLeft405 = icmp slt i64 %cusan_accessOff404, 8, !dbg !43
  %cusan_isInvalid406 = or i1 %cusan_isInvalid403, %cusan_isInvalidLeft405, !dbg !43
  %cusan_isInvalidFinal407 = or i1 %cusan_isInvalid406, %cusan_isInvalidPtr381, !dbg !43
  %cusan_isInvalidOrEpoch408 = or i1 %cusan_isInvalidFinal407, %cusan_isEpochInvalidOrPtr392, !dbg !43
  br i1 %cusan_isInvalidOrEpoch408, label %cusan_warn409, label %mem.cont410, !dbg !43, !prof !18

mem.cont410:                                      ; preds = %cusan_warn409, %mem.cont379
  store float %60, ptr %cusan_rawPtr383, align 4, !dbg !43, !tbaa !32, !cusan_instrumented !13
  %61 = getelementptr inbounds float, ptr %2, i64 %47, !dbg !44
  %cusan_origPtrInt160 = ptrtoint ptr %2 to i64, !dbg !44
  %cusan_gepPtrInt161 = ptrtoint ptr %61 to i64, !dbg !44
  %cusan_isLocalShifted162 = lshr i64 %cusan_origPtrInt160, 48, !dbg !44
  %cusan_isLocal163 = and i64 %cusan_isLocalShifted162, 1, !dbg !44
  %cusan_dynOff164 = mul i64 %cusan_isLocal163, 8, !dbg !44
  %cusan_dynOff165 = add i64 %cusan_dynOff164, 41, !dbg !44
  %cusan_tagPart166 = lshr i64 %cusan_origPtrInt160, %cusan_dynOff165, !dbg !44
  %cusan_tag167 = and i64 %cusan_tagPart166, 63, !dbg !44
  %cusan_shiftBaseSize168 = add i64 %cusan_tag167, 3, !dbg !44
  %cusan_leastBits169 = xor i64 %cusan_origPtrInt160, %cusan_gepPtrInt161, !dbg !44
  %cusan_isInvalid170 = lshr i64 %cusan_leastBits169, %cusan_shiftBaseSize168, !dbg !44
  %cusan_isInvalidCmp171 = icmp ugt i64 %cusan_isInvalid170, 0, !dbg !44
  %cusan_isInvalidZExt172 = zext i1 %cusan_isInvalidCmp171 to i64, !dbg !44
  %cusan_isInvalidShifted173 = shl i64 %cusan_isInvalidZExt172, 63, !dbg !44
  %cusan_newGEPInt174 = or i64 %cusan_gepPtrInt161, %cusan_isInvalidShifted173, !dbg !44
  %cusan_newGEP175 = inttoptr i64 %cusan_newGEPInt174 to ptr, !dbg !44
  %cusan_ptrInt411 = ptrtoint ptr %61 to i64, !dbg !44
  %cusan_isInvalidPtr412 = icmp uge i64 %cusan_ptrInt411, -9223372036854775808, !dbg !44
  %cusan_rawPtrInt413 = and i64 %cusan_ptrInt411, -1152640029630136321, !dbg !44
  %cusan_rawPtr414 = inttoptr i64 %cusan_rawPtrInt413 to ptr, !dbg !44
  %cusan_isLocalShifted415 = lshr i64 %cusan_ptrInt411, 48, !dbg !44
  %cusan_isLocal416 = and i64 %cusan_isLocalShifted415, 1, !dbg !44
  %cusan_dynOff417 = mul i64 %cusan_isLocal416, 8, !dbg !44
  %cusan_dynOff418 = add i64 %cusan_dynOff417, 41, !dbg !44
  %cusan_ptrEpoch419 = lshr i64 %cusan_ptrInt411, 54, !dbg !44
  %cusan_ptrEpochCast420 = trunc i64 %cusan_ptrEpoch419 to i8, !dbg !44
  %cusan_isEpochInvalid421 = icmp ugt i8 %cusan_ptrEpochCast420, %cusan_epochRem, !dbg !44
  %cusan_isLocali1422 = trunc i64 %cusan_isLocal416 to i1, !dbg !44
  %cusan_isEpochInvalidOrPtr423 = and i1 %cusan_isEpochInvalid421, %cusan_isLocali1422, !dbg !44
  %cusan_tagPart424 = lshr i64 %cusan_ptrInt411, %cusan_dynOff418, !dbg !44
  %cusan_tag425 = and i64 %cusan_tagPart424, 63, !dbg !44
  %cusan_alignMask426 = shl i64 8, %cusan_tag425, !dbg !44
  %cusan_alignMask427 = sub i64 %cusan_alignMask426, 1, !dbg !44
  %cusan_alignMask428 = xor i64 %cusan_alignMask427, -1, !dbg !44
  %cusan_alignedPtrInt429 = and i64 %cusan_rawPtrInt413, %cusan_alignMask428, !dbg !44
  %cusan_alignedPtr430 = inttoptr i64 %cusan_alignedPtrInt429 to ptr, !dbg !44
  %cusan_exactSize431 = load i64, ptr %cusan_alignedPtr430, align 8, !dbg !44
  %cusan_bound432 = add i64 %cusan_rawPtrInt413, 4, !dbg !44
  %cusan_sizeBound433 = add i64 %cusan_alignedPtrInt429, %cusan_exactSize431, !dbg !44
  %cusan_isInvalid434 = icmp ugt i64 %cusan_bound432, %cusan_sizeBound433, !dbg !44
  %cusan_accessOff435 = sub i64 %cusan_rawPtrInt413, %cusan_alignedPtrInt429, !dbg !44
  %cusan_isInvalidLeft436 = icmp slt i64 %cusan_accessOff435, 8, !dbg !44
  %cusan_isInvalid437 = or i1 %cusan_isInvalid434, %cusan_isInvalidLeft436, !dbg !44
  %cusan_isInvalidFinal438 = or i1 %cusan_isInvalid437, %cusan_isInvalidPtr412, !dbg !44
  %cusan_isInvalidOrEpoch439 = or i1 %cusan_isInvalidFinal438, %cusan_isEpochInvalidOrPtr423, !dbg !44
  br i1 %cusan_isInvalidOrEpoch439, label %cusan_warn440, label %mem.cont441, !dbg !44, !prof !18

mem.cont441:                                      ; preds = %cusan_warn440, %mem.cont410
  %62 = load float, ptr %cusan_rawPtr414, align 4, !dbg !44, !tbaa !32, !cusan_instrumented !13
  %cusan_ptrInt442 = ptrtoint ptr %cusan_newGEP143 to i64, !dbg !45
  %cusan_isInvalidPtr443 = icmp uge i64 %cusan_ptrInt442, -9223372036854775808, !dbg !45
  %cusan_rawPtrInt444 = and i64 %cusan_ptrInt442, -1152640029630136321, !dbg !45
  %cusan_rawPtr445 = inttoptr i64 %cusan_rawPtrInt444 to ptr, !dbg !45
  %cusan_isLocalShifted446 = lshr i64 %cusan_ptrInt442, 48, !dbg !45
  %cusan_isLocal447 = and i64 %cusan_isLocalShifted446, 1, !dbg !45
  %cusan_dynOff448 = mul i64 %cusan_isLocal447, 8, !dbg !45
  %cusan_dynOff449 = add i64 %cusan_dynOff448, 41, !dbg !45
  %cusan_ptrEpoch450 = lshr i64 %cusan_ptrInt442, 54, !dbg !45
  %cusan_ptrEpochCast451 = trunc i64 %cusan_ptrEpoch450 to i8, !dbg !45
  %cusan_isEpochInvalid452 = icmp ugt i8 %cusan_ptrEpochCast451, %cusan_epochRem, !dbg !45
  %cusan_isLocali1453 = trunc i64 %cusan_isLocal447 to i1, !dbg !45
  %cusan_isEpochInvalidOrPtr454 = and i1 %cusan_isEpochInvalid452, %cusan_isLocali1453, !dbg !45
  %cusan_tagPart455 = lshr i64 %cusan_ptrInt442, %cusan_dynOff449, !dbg !45
  %cusan_tag456 = and i64 %cusan_tagPart455, 63, !dbg !45
  %cusan_alignMask457 = shl i64 8, %cusan_tag456, !dbg !45
  %cusan_alignMask458 = sub i64 %cusan_alignMask457, 1, !dbg !45
  %cusan_alignMask459 = xor i64 %cusan_alignMask458, -1, !dbg !45
  %cusan_alignedPtrInt460 = and i64 %cusan_rawPtrInt444, %cusan_alignMask459, !dbg !45
  %cusan_alignedPtr461 = inttoptr i64 %cusan_alignedPtrInt460 to ptr, !dbg !45
  %cusan_exactSize462 = load i64, ptr %cusan_alignedPtr461, align 8, !dbg !45
  %cusan_bound463 = add i64 %cusan_rawPtrInt444, 4, !dbg !45
  %cusan_sizeBound464 = add i64 %cusan_alignedPtrInt460, %cusan_exactSize462, !dbg !45
  %cusan_isInvalid465 = icmp ugt i64 %cusan_bound463, %cusan_sizeBound464, !dbg !45
  %cusan_accessOff466 = sub i64 %cusan_rawPtrInt444, %cusan_alignedPtrInt460, !dbg !45
  %cusan_isInvalidLeft467 = icmp slt i64 %cusan_accessOff466, 8, !dbg !45
  %cusan_isInvalid468 = or i1 %cusan_isInvalid465, %cusan_isInvalidLeft467, !dbg !45
  %cusan_isInvalidFinal469 = or i1 %cusan_isInvalid468, %cusan_isInvalidPtr443, !dbg !45
  %cusan_isInvalidOrEpoch470 = or i1 %cusan_isInvalidFinal469, %cusan_isEpochInvalidOrPtr454, !dbg !45
  br i1 %cusan_isInvalidOrEpoch470, label %cusan_warn471, label %mem.cont472, !dbg !45, !prof !18

mem.cont472:                                      ; preds = %cusan_warn471, %mem.cont441
  %63 = load float, ptr %cusan_rawPtr445, align 4, !dbg !45, !tbaa !32, !cusan_instrumented !13
  %64 = fmul contract float %63, %63, !dbg !46
  %cusan_ptrInt473 = ptrtoint ptr %cusan_newGEP159 to i64, !dbg !47
  %cusan_isInvalidPtr474 = icmp uge i64 %cusan_ptrInt473, -9223372036854775808, !dbg !47
  %cusan_rawPtrInt475 = and i64 %cusan_ptrInt473, -1152640029630136321, !dbg !47
  %cusan_rawPtr476 = inttoptr i64 %cusan_rawPtrInt475 to ptr, !dbg !47
  %cusan_isLocalShifted477 = lshr i64 %cusan_ptrInt473, 48, !dbg !47
  %cusan_isLocal478 = and i64 %cusan_isLocalShifted477, 1, !dbg !47
  %cusan_dynOff479 = mul i64 %cusan_isLocal478, 8, !dbg !47
  %cusan_dynOff480 = add i64 %cusan_dynOff479, 41, !dbg !47
  %cusan_ptrEpoch481 = lshr i64 %cusan_ptrInt473, 54, !dbg !47
  %cusan_ptrEpochCast482 = trunc i64 %cusan_ptrEpoch481 to i8, !dbg !47
  %cusan_isEpochInvalid483 = icmp ugt i8 %cusan_ptrEpochCast482, %cusan_epochRem, !dbg !47
  %cusan_isLocali1484 = trunc i64 %cusan_isLocal478 to i1, !dbg !47
  %cusan_isEpochInvalidOrPtr485 = and i1 %cusan_isEpochInvalid483, %cusan_isLocali1484, !dbg !47
  %cusan_tagPart486 = lshr i64 %cusan_ptrInt473, %cusan_dynOff480, !dbg !47
  %cusan_tag487 = and i64 %cusan_tagPart486, 63, !dbg !47
  %cusan_alignMask488 = shl i64 8, %cusan_tag487, !dbg !47
  %cusan_alignMask489 = sub i64 %cusan_alignMask488, 1, !dbg !47
  %cusan_alignMask490 = xor i64 %cusan_alignMask489, -1, !dbg !47
  %cusan_alignedPtrInt491 = and i64 %cusan_rawPtrInt475, %cusan_alignMask490, !dbg !47
  %cusan_alignedPtr492 = inttoptr i64 %cusan_alignedPtrInt491 to ptr, !dbg !47
  %cusan_exactSize493 = load i64, ptr %cusan_alignedPtr492, align 8, !dbg !47
  %cusan_bound494 = add i64 %cusan_rawPtrInt475, 4, !dbg !47
  %cusan_sizeBound495 = add i64 %cusan_alignedPtrInt491, %cusan_exactSize493, !dbg !47
  %cusan_isInvalid496 = icmp ugt i64 %cusan_bound494, %cusan_sizeBound495, !dbg !47
  %cusan_accessOff497 = sub i64 %cusan_rawPtrInt475, %cusan_alignedPtrInt491, !dbg !47
  %cusan_isInvalidLeft498 = icmp slt i64 %cusan_accessOff497, 8, !dbg !47
  %cusan_isInvalid499 = or i1 %cusan_isInvalid496, %cusan_isInvalidLeft498, !dbg !47
  %cusan_isInvalidFinal500 = or i1 %cusan_isInvalid499, %cusan_isInvalidPtr474, !dbg !47
  %cusan_isInvalidOrEpoch501 = or i1 %cusan_isInvalidFinal500, %cusan_isEpochInvalidOrPtr485, !dbg !47
  br i1 %cusan_isInvalidOrEpoch501, label %cusan_warn502, label %mem.cont503, !dbg !47, !prof !18

mem.cont503:                                      ; preds = %cusan_warn502, %mem.cont472
  %65 = load float, ptr %cusan_rawPtr476, align 4, !dbg !47, !tbaa !32, !cusan_instrumented !13
  %66 = fdiv contract float %64, %65, !dbg !48
  %67 = fsub contract float %62, %66, !dbg !49
  %cusan_ptrInt504 = ptrtoint ptr %cusan_newGEP175 to i64, !dbg !50
  %cusan_isInvalidPtr505 = icmp uge i64 %cusan_ptrInt504, -9223372036854775808, !dbg !50
  %cusan_rawPtrInt506 = and i64 %cusan_ptrInt504, -1152640029630136321, !dbg !50
  %cusan_rawPtr507 = inttoptr i64 %cusan_rawPtrInt506 to ptr, !dbg !50
  %cusan_isLocalShifted508 = lshr i64 %cusan_ptrInt504, 48, !dbg !50
  %cusan_isLocal509 = and i64 %cusan_isLocalShifted508, 1, !dbg !50
  %cusan_dynOff510 = mul i64 %cusan_isLocal509, 8, !dbg !50
  %cusan_dynOff511 = add i64 %cusan_dynOff510, 41, !dbg !50
  %cusan_ptrEpoch512 = lshr i64 %cusan_ptrInt504, 54, !dbg !50
  %cusan_ptrEpochCast513 = trunc i64 %cusan_ptrEpoch512 to i8, !dbg !50
  %cusan_isEpochInvalid514 = icmp ugt i8 %cusan_ptrEpochCast513, %cusan_epochRem, !dbg !50
  %cusan_isLocali1515 = trunc i64 %cusan_isLocal509 to i1, !dbg !50
  %cusan_isEpochInvalidOrPtr516 = and i1 %cusan_isEpochInvalid514, %cusan_isLocali1515, !dbg !50
  %cusan_tagPart517 = lshr i64 %cusan_ptrInt504, %cusan_dynOff511, !dbg !50
  %cusan_tag518 = and i64 %cusan_tagPart517, 63, !dbg !50
  %cusan_alignMask519 = shl i64 8, %cusan_tag518, !dbg !50
  %cusan_alignMask520 = sub i64 %cusan_alignMask519, 1, !dbg !50
  %cusan_alignMask521 = xor i64 %cusan_alignMask520, -1, !dbg !50
  %cusan_alignedPtrInt522 = and i64 %cusan_rawPtrInt506, %cusan_alignMask521, !dbg !50
  %cusan_alignedPtr523 = inttoptr i64 %cusan_alignedPtrInt522 to ptr, !dbg !50
  %cusan_exactSize524 = load i64, ptr %cusan_alignedPtr523, align 8, !dbg !50
  %cusan_bound525 = add i64 %cusan_rawPtrInt506, 4, !dbg !50
  %cusan_sizeBound526 = add i64 %cusan_alignedPtrInt522, %cusan_exactSize524, !dbg !50
  %cusan_isInvalid527 = icmp ugt i64 %cusan_bound525, %cusan_sizeBound526, !dbg !50
  %cusan_accessOff528 = sub i64 %cusan_rawPtrInt506, %cusan_alignedPtrInt522, !dbg !50
  %cusan_isInvalidLeft529 = icmp slt i64 %cusan_accessOff528, 8, !dbg !50
  %cusan_isInvalid530 = or i1 %cusan_isInvalid527, %cusan_isInvalidLeft529, !dbg !50
  %cusan_isInvalidFinal531 = or i1 %cusan_isInvalid530, %cusan_isInvalidPtr505, !dbg !50
  %cusan_isInvalidOrEpoch532 = or i1 %cusan_isInvalidFinal531, %cusan_isEpochInvalidOrPtr516, !dbg !50
  br i1 %cusan_isInvalidOrEpoch532, label %cusan_warn533, label %mem.cont534, !dbg !50, !prof !18

mem.cont534:                                      ; preds = %cusan_warn533, %mem.cont503
  store float %67, ptr %cusan_rawPtr507, align 4, !dbg !50, !tbaa !32, !cusan_instrumented !13
  %68 = add nuw nsw i32 %45, 1, !dbg !51
  %69 = icmp eq i32 %68, %0, !dbg !52
  br i1 %69, label %.loopexit.loopexit, label %.preheader.lver.orig, !dbg !29, !llvm.loop !53

.preheader.ph:                                    ; preds = %.preheader.lver.check
  %cusan_ptrInt535 = ptrtoint ptr %cusan_newGEP to i64
  %cusan_isInvalidPtr536 = icmp uge i64 %cusan_ptrInt535, -9223372036854775808
  %cusan_rawPtrInt537 = and i64 %cusan_ptrInt535, -1152640029630136321
  %cusan_rawPtr538 = inttoptr i64 %cusan_rawPtrInt537 to ptr
  %cusan_isLocalShifted539 = lshr i64 %cusan_ptrInt535, 48
  %cusan_isLocal540 = and i64 %cusan_isLocalShifted539, 1
  %cusan_dynOff541 = mul i64 %cusan_isLocal540, 8
  %cusan_dynOff542 = add i64 %cusan_dynOff541, 41
  %cusan_ptrEpoch543 = lshr i64 %cusan_ptrInt535, 54
  %cusan_ptrEpochCast544 = trunc i64 %cusan_ptrEpoch543 to i8
  %cusan_isEpochInvalid545 = icmp ugt i8 %cusan_ptrEpochCast544, %cusan_epochRem
  %cusan_isLocali1546 = trunc i64 %cusan_isLocal540 to i1
  %cusan_isEpochInvalidOrPtr547 = and i1 %cusan_isEpochInvalid545, %cusan_isLocali1546
  %cusan_tagPart548 = lshr i64 %cusan_ptrInt535, %cusan_dynOff542
  %cusan_tag549 = and i64 %cusan_tagPart548, 63
  %cusan_alignMask550 = shl i64 8, %cusan_tag549
  %cusan_alignMask551 = sub i64 %cusan_alignMask550, 1
  %cusan_alignMask552 = xor i64 %cusan_alignMask551, -1
  %cusan_alignedPtrInt553 = and i64 %cusan_rawPtrInt537, %cusan_alignMask552
  %cusan_alignedPtr554 = inttoptr i64 %cusan_alignedPtrInt553 to ptr
  %cusan_exactSize555 = load i64, ptr %cusan_alignedPtr554, align 8
  %cusan_bound556 = add i64 %cusan_rawPtrInt537, 4
  %cusan_sizeBound557 = add i64 %cusan_alignedPtrInt553, %cusan_exactSize555
  %cusan_isInvalid558 = icmp ugt i64 %cusan_bound556, %cusan_sizeBound557
  %cusan_accessOff559 = sub i64 %cusan_rawPtrInt537, %cusan_alignedPtrInt553
  %cusan_isInvalidLeft560 = icmp slt i64 %cusan_accessOff559, 8
  %cusan_isInvalid561 = or i1 %cusan_isInvalid558, %cusan_isInvalidLeft560
  %cusan_isInvalidFinal562 = or i1 %cusan_isInvalid561, %cusan_isInvalidPtr536
  %cusan_isInvalidOrEpoch563 = or i1 %cusan_isInvalidFinal562, %cusan_isEpochInvalidOrPtr547
  br i1 %cusan_isInvalidOrEpoch563, label %cusan_warn564, label %mem.cont565, !prof !18

mem.cont565:                                      ; preds = %cusan_warn564, %.preheader.ph
  %load_initial = load float, ptr %cusan_rawPtr538, align 4, !cusan_instrumented !13
  %cusan_ptrInt566 = ptrtoint ptr %cusan_newGEP47 to i64
  %cusan_isInvalidPtr567 = icmp uge i64 %cusan_ptrInt566, -9223372036854775808
  %cusan_rawPtrInt568 = and i64 %cusan_ptrInt566, -1152640029630136321
  %cusan_rawPtr569 = inttoptr i64 %cusan_rawPtrInt568 to ptr
  %cusan_isLocalShifted570 = lshr i64 %cusan_ptrInt566, 48
  %cusan_isLocal571 = and i64 %cusan_isLocalShifted570, 1
  %cusan_dynOff572 = mul i64 %cusan_isLocal571, 8
  %cusan_dynOff573 = add i64 %cusan_dynOff572, 41
  %cusan_ptrEpoch574 = lshr i64 %cusan_ptrInt566, 54
  %cusan_ptrEpochCast575 = trunc i64 %cusan_ptrEpoch574 to i8
  %cusan_isEpochInvalid576 = icmp ugt i8 %cusan_ptrEpochCast575, %cusan_epochRem
  %cusan_isLocali1577 = trunc i64 %cusan_isLocal571 to i1
  %cusan_isEpochInvalidOrPtr578 = and i1 %cusan_isEpochInvalid576, %cusan_isLocali1577
  %cusan_tagPart579 = lshr i64 %cusan_ptrInt566, %cusan_dynOff573
  %cusan_tag580 = and i64 %cusan_tagPart579, 63
  %cusan_alignMask581 = shl i64 8, %cusan_tag580
  %cusan_alignMask582 = sub i64 %cusan_alignMask581, 1
  %cusan_alignMask583 = xor i64 %cusan_alignMask582, -1
  %cusan_alignedPtrInt584 = and i64 %cusan_rawPtrInt568, %cusan_alignMask583
  %cusan_alignedPtr585 = inttoptr i64 %cusan_alignedPtrInt584 to ptr
  %cusan_exactSize586 = load i64, ptr %cusan_alignedPtr585, align 8
  %cusan_bound587 = add i64 %cusan_rawPtrInt568, 4
  %cusan_sizeBound588 = add i64 %cusan_alignedPtrInt584, %cusan_exactSize586
  %cusan_isInvalid589 = icmp ugt i64 %cusan_bound587, %cusan_sizeBound588
  %cusan_accessOff590 = sub i64 %cusan_rawPtrInt568, %cusan_alignedPtrInt584
  %cusan_isInvalidLeft591 = icmp slt i64 %cusan_accessOff590, 8
  %cusan_isInvalid592 = or i1 %cusan_isInvalid589, %cusan_isInvalidLeft591
  %cusan_isInvalidFinal593 = or i1 %cusan_isInvalid592, %cusan_isInvalidPtr567
  %cusan_isInvalidOrEpoch594 = or i1 %cusan_isInvalidFinal593, %cusan_isEpochInvalidOrPtr578
  br i1 %cusan_isInvalidOrEpoch594, label %cusan_warn595, label %mem.cont596, !prof !18

mem.cont596:                                      ; preds = %cusan_warn595, %mem.cont565
  %load_initial7 = load float, ptr %cusan_rawPtr569, align 4, !cusan_instrumented !13
  br label %.preheader, !dbg !29

.preheader:                                       ; preds = %mem.cont596, %mem.cont782
  %store_forwarded8 = phi float [ %load_initial7, %mem.cont596 ], [ %85, %mem.cont782 ], !dbg !47
  %store_forwarded = phi float [ %load_initial, %mem.cont596 ], [ %79, %mem.cont782 ], !dbg !37
  %70 = phi i32 [ 1, %mem.cont596 ], [ %86, %mem.cont782 ]
  %71 = add nsw i32 %70, %26, !dbg !30
  %72 = sext i32 %71 to i64, !dbg !31
  %73 = getelementptr inbounds float, ptr %3, i64 %72, !dbg !31
  %cusan_origPtrInt176 = ptrtoint ptr %3 to i64, !dbg !31
  %cusan_gepPtrInt177 = ptrtoint ptr %73 to i64, !dbg !31
  %cusan_isLocalShifted178 = lshr i64 %cusan_origPtrInt176, 48, !dbg !31
  %cusan_isLocal179 = and i64 %cusan_isLocalShifted178, 1, !dbg !31
  %cusan_dynOff180 = mul i64 %cusan_isLocal179, 8, !dbg !31
  %cusan_dynOff181 = add i64 %cusan_dynOff180, 41, !dbg !31
  %cusan_tagPart182 = lshr i64 %cusan_origPtrInt176, %cusan_dynOff181, !dbg !31
  %cusan_tag183 = and i64 %cusan_tagPart182, 63, !dbg !31
  %cusan_shiftBaseSize184 = add i64 %cusan_tag183, 3, !dbg !31
  %cusan_leastBits185 = xor i64 %cusan_origPtrInt176, %cusan_gepPtrInt177, !dbg !31
  %cusan_isInvalid186 = lshr i64 %cusan_leastBits185, %cusan_shiftBaseSize184, !dbg !31
  %cusan_isInvalidCmp187 = icmp ugt i64 %cusan_isInvalid186, 0, !dbg !31
  %cusan_isInvalidZExt188 = zext i1 %cusan_isInvalidCmp187 to i64, !dbg !31
  %cusan_isInvalidShifted189 = shl i64 %cusan_isInvalidZExt188, 63, !dbg !31
  %cusan_newGEPInt190 = or i64 %cusan_gepPtrInt177, %cusan_isInvalidShifted189, !dbg !31
  %cusan_newGEP191 = inttoptr i64 %cusan_newGEPInt190 to ptr, !dbg !31
  %cusan_ptrInt597 = ptrtoint ptr %73 to i64, !dbg !31
  %cusan_isInvalidPtr598 = icmp uge i64 %cusan_ptrInt597, -9223372036854775808, !dbg !31
  %cusan_rawPtrInt599 = and i64 %cusan_ptrInt597, -1152640029630136321, !dbg !31
  %cusan_rawPtr600 = inttoptr i64 %cusan_rawPtrInt599 to ptr, !dbg !31
  %cusan_isLocalShifted601 = lshr i64 %cusan_ptrInt597, 48, !dbg !31
  %cusan_isLocal602 = and i64 %cusan_isLocalShifted601, 1, !dbg !31
  %cusan_dynOff603 = mul i64 %cusan_isLocal602, 8, !dbg !31
  %cusan_dynOff604 = add i64 %cusan_dynOff603, 41, !dbg !31
  %cusan_ptrEpoch605 = lshr i64 %cusan_ptrInt597, 54, !dbg !31
  %cusan_ptrEpochCast606 = trunc i64 %cusan_ptrEpoch605 to i8, !dbg !31
  %cusan_isEpochInvalid607 = icmp ugt i8 %cusan_ptrEpochCast606, %cusan_epochRem, !dbg !31
  %cusan_isLocali1608 = trunc i64 %cusan_isLocal602 to i1, !dbg !31
  %cusan_isEpochInvalidOrPtr609 = and i1 %cusan_isEpochInvalid607, %cusan_isLocali1608, !dbg !31
  %cusan_tagPart610 = lshr i64 %cusan_ptrInt597, %cusan_dynOff604, !dbg !31
  %cusan_tag611 = and i64 %cusan_tagPart610, 63, !dbg !31
  %cusan_alignMask612 = shl i64 8, %cusan_tag611, !dbg !31
  %cusan_alignMask613 = sub i64 %cusan_alignMask612, 1, !dbg !31
  %cusan_alignMask614 = xor i64 %cusan_alignMask613, -1, !dbg !31
  %cusan_alignedPtrInt615 = and i64 %cusan_rawPtrInt599, %cusan_alignMask614, !dbg !31
  %cusan_alignedPtr616 = inttoptr i64 %cusan_alignedPtrInt615 to ptr, !dbg !31
  %cusan_exactSize617 = load i64, ptr %cusan_alignedPtr616, align 8, !dbg !31
  %cusan_bound618 = add i64 %cusan_rawPtrInt599, 4, !dbg !31
  %cusan_sizeBound619 = add i64 %cusan_alignedPtrInt615, %cusan_exactSize617, !dbg !31
  %cusan_isInvalid620 = icmp ugt i64 %cusan_bound618, %cusan_sizeBound619, !dbg !31
  %cusan_accessOff621 = sub i64 %cusan_rawPtrInt599, %cusan_alignedPtrInt615, !dbg !31
  %cusan_isInvalidLeft622 = icmp slt i64 %cusan_accessOff621, 8, !dbg !31
  %cusan_isInvalid623 = or i1 %cusan_isInvalid620, %cusan_isInvalidLeft622, !dbg !31
  %cusan_isInvalidFinal624 = or i1 %cusan_isInvalid623, %cusan_isInvalidPtr598, !dbg !31
  %cusan_isInvalidOrEpoch625 = or i1 %cusan_isInvalidFinal624, %cusan_isEpochInvalidOrPtr609, !dbg !31
  br i1 %cusan_isInvalidOrEpoch625, label %cusan_warn626, label %mem.cont627, !dbg !31, !prof !18

mem.cont627:                                      ; preds = %cusan_warn626, %.preheader
  %74 = load float, ptr %cusan_rawPtr600, align 4, !dbg !31, !tbaa !32, !cusan_instrumented !13
  %75 = getelementptr inbounds float, ptr %1, i64 %72, !dbg !38
  %cusan_origPtrInt192 = ptrtoint ptr %1 to i64, !dbg !38
  %cusan_gepPtrInt193 = ptrtoint ptr %75 to i64, !dbg !38
  %cusan_isLocalShifted194 = lshr i64 %cusan_origPtrInt192, 48, !dbg !38
  %cusan_isLocal195 = and i64 %cusan_isLocalShifted194, 1, !dbg !38
  %cusan_dynOff196 = mul i64 %cusan_isLocal195, 8, !dbg !38
  %cusan_dynOff197 = add i64 %cusan_dynOff196, 41, !dbg !38
  %cusan_tagPart198 = lshr i64 %cusan_origPtrInt192, %cusan_dynOff197, !dbg !38
  %cusan_tag199 = and i64 %cusan_tagPart198, 63, !dbg !38
  %cusan_shiftBaseSize200 = add i64 %cusan_tag199, 3, !dbg !38
  %cusan_leastBits201 = xor i64 %cusan_origPtrInt192, %cusan_gepPtrInt193, !dbg !38
  %cusan_isInvalid202 = lshr i64 %cusan_leastBits201, %cusan_shiftBaseSize200, !dbg !38
  %cusan_isInvalidCmp203 = icmp ugt i64 %cusan_isInvalid202, 0, !dbg !38
  %cusan_isInvalidZExt204 = zext i1 %cusan_isInvalidCmp203 to i64, !dbg !38
  %cusan_isInvalidShifted205 = shl i64 %cusan_isInvalidZExt204, 63, !dbg !38
  %cusan_newGEPInt206 = or i64 %cusan_gepPtrInt193, %cusan_isInvalidShifted205, !dbg !38
  %cusan_newGEP207 = inttoptr i64 %cusan_newGEPInt206 to ptr, !dbg !38
  %cusan_ptrInt628 = ptrtoint ptr %75 to i64, !dbg !38
  %cusan_isInvalidPtr629 = icmp uge i64 %cusan_ptrInt628, -9223372036854775808, !dbg !38
  %cusan_rawPtrInt630 = and i64 %cusan_ptrInt628, -1152640029630136321, !dbg !38
  %cusan_rawPtr631 = inttoptr i64 %cusan_rawPtrInt630 to ptr, !dbg !38
  %cusan_isLocalShifted632 = lshr i64 %cusan_ptrInt628, 48, !dbg !38
  %cusan_isLocal633 = and i64 %cusan_isLocalShifted632, 1, !dbg !38
  %cusan_dynOff634 = mul i64 %cusan_isLocal633, 8, !dbg !38
  %cusan_dynOff635 = add i64 %cusan_dynOff634, 41, !dbg !38
  %cusan_ptrEpoch636 = lshr i64 %cusan_ptrInt628, 54, !dbg !38
  %cusan_ptrEpochCast637 = trunc i64 %cusan_ptrEpoch636 to i8, !dbg !38
  %cusan_isEpochInvalid638 = icmp ugt i8 %cusan_ptrEpochCast637, %cusan_epochRem, !dbg !38
  %cusan_isLocali1639 = trunc i64 %cusan_isLocal633 to i1, !dbg !38
  %cusan_isEpochInvalidOrPtr640 = and i1 %cusan_isEpochInvalid638, %cusan_isLocali1639, !dbg !38
  %cusan_tagPart641 = lshr i64 %cusan_ptrInt628, %cusan_dynOff635, !dbg !38
  %cusan_tag642 = and i64 %cusan_tagPart641, 63, !dbg !38
  %cusan_alignMask643 = shl i64 8, %cusan_tag642, !dbg !38
  %cusan_alignMask644 = sub i64 %cusan_alignMask643, 1, !dbg !38
  %cusan_alignMask645 = xor i64 %cusan_alignMask644, -1, !dbg !38
  %cusan_alignedPtrInt646 = and i64 %cusan_rawPtrInt630, %cusan_alignMask645, !dbg !38
  %cusan_alignedPtr647 = inttoptr i64 %cusan_alignedPtrInt646 to ptr, !dbg !38
  %cusan_exactSize648 = load i64, ptr %cusan_alignedPtr647, align 8, !dbg !38
  %cusan_bound649 = add i64 %cusan_rawPtrInt630, 4, !dbg !38
  %cusan_sizeBound650 = add i64 %cusan_alignedPtrInt646, %cusan_exactSize648, !dbg !38
  %cusan_isInvalid651 = icmp ugt i64 %cusan_bound649, %cusan_sizeBound650, !dbg !38
  %cusan_accessOff652 = sub i64 %cusan_rawPtrInt630, %cusan_alignedPtrInt646, !dbg !38
  %cusan_isInvalidLeft653 = icmp slt i64 %cusan_accessOff652, 8, !dbg !38
  %cusan_isInvalid654 = or i1 %cusan_isInvalid651, %cusan_isInvalidLeft653, !dbg !38
  %cusan_isInvalidFinal655 = or i1 %cusan_isInvalid654, %cusan_isInvalidPtr629, !dbg !38
  %cusan_isInvalidOrEpoch656 = or i1 %cusan_isInvalidFinal655, %cusan_isEpochInvalidOrPtr640, !dbg !38
  br i1 %cusan_isInvalidOrEpoch656, label %cusan_warn657, label %mem.cont658, !dbg !38, !prof !18

mem.cont658:                                      ; preds = %cusan_warn657, %mem.cont627
  %76 = load float, ptr %cusan_rawPtr631, align 4, !dbg !38, !tbaa !32, !cusan_instrumented !13
  %77 = fmul contract float %store_forwarded, %76, !dbg !39
  %78 = fdiv contract float %77, %store_forwarded8, !dbg !41
  %79 = fsub contract float %74, %78, !dbg !42
  %cusan_ptrInt659 = ptrtoint ptr %cusan_newGEP191 to i64, !dbg !43
  %cusan_isInvalidPtr660 = icmp uge i64 %cusan_ptrInt659, -9223372036854775808, !dbg !43
  %cusan_rawPtrInt661 = and i64 %cusan_ptrInt659, -1152640029630136321, !dbg !43
  %cusan_rawPtr662 = inttoptr i64 %cusan_rawPtrInt661 to ptr, !dbg !43
  %cusan_isLocalShifted663 = lshr i64 %cusan_ptrInt659, 48, !dbg !43
  %cusan_isLocal664 = and i64 %cusan_isLocalShifted663, 1, !dbg !43
  %cusan_dynOff665 = mul i64 %cusan_isLocal664, 8, !dbg !43
  %cusan_dynOff666 = add i64 %cusan_dynOff665, 41, !dbg !43
  %cusan_ptrEpoch667 = lshr i64 %cusan_ptrInt659, 54, !dbg !43
  %cusan_ptrEpochCast668 = trunc i64 %cusan_ptrEpoch667 to i8, !dbg !43
  %cusan_isEpochInvalid669 = icmp ugt i8 %cusan_ptrEpochCast668, %cusan_epochRem, !dbg !43
  %cusan_isLocali1670 = trunc i64 %cusan_isLocal664 to i1, !dbg !43
  %cusan_isEpochInvalidOrPtr671 = and i1 %cusan_isEpochInvalid669, %cusan_isLocali1670, !dbg !43
  %cusan_tagPart672 = lshr i64 %cusan_ptrInt659, %cusan_dynOff666, !dbg !43
  %cusan_tag673 = and i64 %cusan_tagPart672, 63, !dbg !43
  %cusan_alignMask674 = shl i64 8, %cusan_tag673, !dbg !43
  %cusan_alignMask675 = sub i64 %cusan_alignMask674, 1, !dbg !43
  %cusan_alignMask676 = xor i64 %cusan_alignMask675, -1, !dbg !43
  %cusan_alignedPtrInt677 = and i64 %cusan_rawPtrInt661, %cusan_alignMask676, !dbg !43
  %cusan_alignedPtr678 = inttoptr i64 %cusan_alignedPtrInt677 to ptr, !dbg !43
  %cusan_exactSize679 = load i64, ptr %cusan_alignedPtr678, align 8, !dbg !43
  %cusan_bound680 = add i64 %cusan_rawPtrInt661, 4, !dbg !43
  %cusan_sizeBound681 = add i64 %cusan_alignedPtrInt677, %cusan_exactSize679, !dbg !43
  %cusan_isInvalid682 = icmp ugt i64 %cusan_bound680, %cusan_sizeBound681, !dbg !43
  %cusan_accessOff683 = sub i64 %cusan_rawPtrInt661, %cusan_alignedPtrInt677, !dbg !43
  %cusan_isInvalidLeft684 = icmp slt i64 %cusan_accessOff683, 8, !dbg !43
  %cusan_isInvalid685 = or i1 %cusan_isInvalid682, %cusan_isInvalidLeft684, !dbg !43
  %cusan_isInvalidFinal686 = or i1 %cusan_isInvalid685, %cusan_isInvalidPtr660, !dbg !43
  %cusan_isInvalidOrEpoch687 = or i1 %cusan_isInvalidFinal686, %cusan_isEpochInvalidOrPtr671, !dbg !43
  br i1 %cusan_isInvalidOrEpoch687, label %cusan_warn688, label %mem.cont689, !dbg !43, !prof !18

mem.cont689:                                      ; preds = %cusan_warn688, %mem.cont658
  store float %79, ptr %cusan_rawPtr662, align 4, !dbg !43, !tbaa !32, !cusan_instrumented !13
  %80 = getelementptr inbounds float, ptr %2, i64 %72, !dbg !44
  %cusan_origPtrInt208 = ptrtoint ptr %2 to i64, !dbg !44
  %cusan_gepPtrInt209 = ptrtoint ptr %80 to i64, !dbg !44
  %cusan_isLocalShifted210 = lshr i64 %cusan_origPtrInt208, 48, !dbg !44
  %cusan_isLocal211 = and i64 %cusan_isLocalShifted210, 1, !dbg !44
  %cusan_dynOff212 = mul i64 %cusan_isLocal211, 8, !dbg !44
  %cusan_dynOff213 = add i64 %cusan_dynOff212, 41, !dbg !44
  %cusan_tagPart214 = lshr i64 %cusan_origPtrInt208, %cusan_dynOff213, !dbg !44
  %cusan_tag215 = and i64 %cusan_tagPart214, 63, !dbg !44
  %cusan_shiftBaseSize216 = add i64 %cusan_tag215, 3, !dbg !44
  %cusan_leastBits217 = xor i64 %cusan_origPtrInt208, %cusan_gepPtrInt209, !dbg !44
  %cusan_isInvalid218 = lshr i64 %cusan_leastBits217, %cusan_shiftBaseSize216, !dbg !44
  %cusan_isInvalidCmp219 = icmp ugt i64 %cusan_isInvalid218, 0, !dbg !44
  %cusan_isInvalidZExt220 = zext i1 %cusan_isInvalidCmp219 to i64, !dbg !44
  %cusan_isInvalidShifted221 = shl i64 %cusan_isInvalidZExt220, 63, !dbg !44
  %cusan_newGEPInt222 = or i64 %cusan_gepPtrInt209, %cusan_isInvalidShifted221, !dbg !44
  %cusan_newGEP223 = inttoptr i64 %cusan_newGEPInt222 to ptr, !dbg !44
  %cusan_ptrInt690 = ptrtoint ptr %80 to i64, !dbg !44
  %cusan_isInvalidPtr691 = icmp uge i64 %cusan_ptrInt690, -9223372036854775808, !dbg !44
  %cusan_rawPtrInt692 = and i64 %cusan_ptrInt690, -1152640029630136321, !dbg !44
  %cusan_rawPtr693 = inttoptr i64 %cusan_rawPtrInt692 to ptr, !dbg !44
  %cusan_isLocalShifted694 = lshr i64 %cusan_ptrInt690, 48, !dbg !44
  %cusan_isLocal695 = and i64 %cusan_isLocalShifted694, 1, !dbg !44
  %cusan_dynOff696 = mul i64 %cusan_isLocal695, 8, !dbg !44
  %cusan_dynOff697 = add i64 %cusan_dynOff696, 41, !dbg !44
  %cusan_ptrEpoch698 = lshr i64 %cusan_ptrInt690, 54, !dbg !44
  %cusan_ptrEpochCast699 = trunc i64 %cusan_ptrEpoch698 to i8, !dbg !44
  %cusan_isEpochInvalid700 = icmp ugt i8 %cusan_ptrEpochCast699, %cusan_epochRem, !dbg !44
  %cusan_isLocali1701 = trunc i64 %cusan_isLocal695 to i1, !dbg !44
  %cusan_isEpochInvalidOrPtr702 = and i1 %cusan_isEpochInvalid700, %cusan_isLocali1701, !dbg !44
  %cusan_tagPart703 = lshr i64 %cusan_ptrInt690, %cusan_dynOff697, !dbg !44
  %cusan_tag704 = and i64 %cusan_tagPart703, 63, !dbg !44
  %cusan_alignMask705 = shl i64 8, %cusan_tag704, !dbg !44
  %cusan_alignMask706 = sub i64 %cusan_alignMask705, 1, !dbg !44
  %cusan_alignMask707 = xor i64 %cusan_alignMask706, -1, !dbg !44
  %cusan_alignedPtrInt708 = and i64 %cusan_rawPtrInt692, %cusan_alignMask707, !dbg !44
  %cusan_alignedPtr709 = inttoptr i64 %cusan_alignedPtrInt708 to ptr, !dbg !44
  %cusan_exactSize710 = load i64, ptr %cusan_alignedPtr709, align 8, !dbg !44
  %cusan_bound711 = add i64 %cusan_rawPtrInt692, 4, !dbg !44
  %cusan_sizeBound712 = add i64 %cusan_alignedPtrInt708, %cusan_exactSize710, !dbg !44
  %cusan_isInvalid713 = icmp ugt i64 %cusan_bound711, %cusan_sizeBound712, !dbg !44
  %cusan_accessOff714 = sub i64 %cusan_rawPtrInt692, %cusan_alignedPtrInt708, !dbg !44
  %cusan_isInvalidLeft715 = icmp slt i64 %cusan_accessOff714, 8, !dbg !44
  %cusan_isInvalid716 = or i1 %cusan_isInvalid713, %cusan_isInvalidLeft715, !dbg !44
  %cusan_isInvalidFinal717 = or i1 %cusan_isInvalid716, %cusan_isInvalidPtr691, !dbg !44
  %cusan_isInvalidOrEpoch718 = or i1 %cusan_isInvalidFinal717, %cusan_isEpochInvalidOrPtr702, !dbg !44
  br i1 %cusan_isInvalidOrEpoch718, label %cusan_warn719, label %mem.cont720, !dbg !44, !prof !18

mem.cont720:                                      ; preds = %cusan_warn719, %mem.cont689
  %81 = load float, ptr %cusan_rawPtr693, align 4, !dbg !44, !tbaa !32, !cusan_instrumented !13
  %cusan_ptrInt721 = ptrtoint ptr %cusan_newGEP207 to i64, !dbg !45
  %cusan_isInvalidPtr722 = icmp uge i64 %cusan_ptrInt721, -9223372036854775808, !dbg !45
  %cusan_rawPtrInt723 = and i64 %cusan_ptrInt721, -1152640029630136321, !dbg !45
  %cusan_rawPtr724 = inttoptr i64 %cusan_rawPtrInt723 to ptr, !dbg !45
  %cusan_isLocalShifted725 = lshr i64 %cusan_ptrInt721, 48, !dbg !45
  %cusan_isLocal726 = and i64 %cusan_isLocalShifted725, 1, !dbg !45
  %cusan_dynOff727 = mul i64 %cusan_isLocal726, 8, !dbg !45
  %cusan_dynOff728 = add i64 %cusan_dynOff727, 41, !dbg !45
  %cusan_ptrEpoch729 = lshr i64 %cusan_ptrInt721, 54, !dbg !45
  %cusan_ptrEpochCast730 = trunc i64 %cusan_ptrEpoch729 to i8, !dbg !45
  %cusan_isEpochInvalid731 = icmp ugt i8 %cusan_ptrEpochCast730, %cusan_epochRem, !dbg !45
  %cusan_isLocali1732 = trunc i64 %cusan_isLocal726 to i1, !dbg !45
  %cusan_isEpochInvalidOrPtr733 = and i1 %cusan_isEpochInvalid731, %cusan_isLocali1732, !dbg !45
  %cusan_tagPart734 = lshr i64 %cusan_ptrInt721, %cusan_dynOff728, !dbg !45
  %cusan_tag735 = and i64 %cusan_tagPart734, 63, !dbg !45
  %cusan_alignMask736 = shl i64 8, %cusan_tag735, !dbg !45
  %cusan_alignMask737 = sub i64 %cusan_alignMask736, 1, !dbg !45
  %cusan_alignMask738 = xor i64 %cusan_alignMask737, -1, !dbg !45
  %cusan_alignedPtrInt739 = and i64 %cusan_rawPtrInt723, %cusan_alignMask738, !dbg !45
  %cusan_alignedPtr740 = inttoptr i64 %cusan_alignedPtrInt739 to ptr, !dbg !45
  %cusan_exactSize741 = load i64, ptr %cusan_alignedPtr740, align 8, !dbg !45
  %cusan_bound742 = add i64 %cusan_rawPtrInt723, 4, !dbg !45
  %cusan_sizeBound743 = add i64 %cusan_alignedPtrInt739, %cusan_exactSize741, !dbg !45
  %cusan_isInvalid744 = icmp ugt i64 %cusan_bound742, %cusan_sizeBound743, !dbg !45
  %cusan_accessOff745 = sub i64 %cusan_rawPtrInt723, %cusan_alignedPtrInt739, !dbg !45
  %cusan_isInvalidLeft746 = icmp slt i64 %cusan_accessOff745, 8, !dbg !45
  %cusan_isInvalid747 = or i1 %cusan_isInvalid744, %cusan_isInvalidLeft746, !dbg !45
  %cusan_isInvalidFinal748 = or i1 %cusan_isInvalid747, %cusan_isInvalidPtr722, !dbg !45
  %cusan_isInvalidOrEpoch749 = or i1 %cusan_isInvalidFinal748, %cusan_isEpochInvalidOrPtr733, !dbg !45
  br i1 %cusan_isInvalidOrEpoch749, label %cusan_warn750, label %mem.cont751, !dbg !45, !prof !18

mem.cont751:                                      ; preds = %cusan_warn750, %mem.cont720
  %82 = load float, ptr %cusan_rawPtr724, align 4, !dbg !45, !tbaa !32, !cusan_instrumented !13
  %83 = fmul contract float %82, %82, !dbg !46
  %84 = fdiv contract float %83, %store_forwarded8, !dbg !48
  %85 = fsub contract float %81, %84, !dbg !49
  %cusan_ptrInt752 = ptrtoint ptr %cusan_newGEP223 to i64, !dbg !50
  %cusan_isInvalidPtr753 = icmp uge i64 %cusan_ptrInt752, -9223372036854775808, !dbg !50
  %cusan_rawPtrInt754 = and i64 %cusan_ptrInt752, -1152640029630136321, !dbg !50
  %cusan_rawPtr755 = inttoptr i64 %cusan_rawPtrInt754 to ptr, !dbg !50
  %cusan_isLocalShifted756 = lshr i64 %cusan_ptrInt752, 48, !dbg !50
  %cusan_isLocal757 = and i64 %cusan_isLocalShifted756, 1, !dbg !50
  %cusan_dynOff758 = mul i64 %cusan_isLocal757, 8, !dbg !50
  %cusan_dynOff759 = add i64 %cusan_dynOff758, 41, !dbg !50
  %cusan_ptrEpoch760 = lshr i64 %cusan_ptrInt752, 54, !dbg !50
  %cusan_ptrEpochCast761 = trunc i64 %cusan_ptrEpoch760 to i8, !dbg !50
  %cusan_isEpochInvalid762 = icmp ugt i8 %cusan_ptrEpochCast761, %cusan_epochRem, !dbg !50
  %cusan_isLocali1763 = trunc i64 %cusan_isLocal757 to i1, !dbg !50
  %cusan_isEpochInvalidOrPtr764 = and i1 %cusan_isEpochInvalid762, %cusan_isLocali1763, !dbg !50
  %cusan_tagPart765 = lshr i64 %cusan_ptrInt752, %cusan_dynOff759, !dbg !50
  %cusan_tag766 = and i64 %cusan_tagPart765, 63, !dbg !50
  %cusan_alignMask767 = shl i64 8, %cusan_tag766, !dbg !50
  %cusan_alignMask768 = sub i64 %cusan_alignMask767, 1, !dbg !50
  %cusan_alignMask769 = xor i64 %cusan_alignMask768, -1, !dbg !50
  %cusan_alignedPtrInt770 = and i64 %cusan_rawPtrInt754, %cusan_alignMask769, !dbg !50
  %cusan_alignedPtr771 = inttoptr i64 %cusan_alignedPtrInt770 to ptr, !dbg !50
  %cusan_exactSize772 = load i64, ptr %cusan_alignedPtr771, align 8, !dbg !50
  %cusan_bound773 = add i64 %cusan_rawPtrInt754, 4, !dbg !50
  %cusan_sizeBound774 = add i64 %cusan_alignedPtrInt770, %cusan_exactSize772, !dbg !50
  %cusan_isInvalid775 = icmp ugt i64 %cusan_bound773, %cusan_sizeBound774, !dbg !50
  %cusan_accessOff776 = sub i64 %cusan_rawPtrInt754, %cusan_alignedPtrInt770, !dbg !50
  %cusan_isInvalidLeft777 = icmp slt i64 %cusan_accessOff776, 8, !dbg !50
  %cusan_isInvalid778 = or i1 %cusan_isInvalid775, %cusan_isInvalidLeft777, !dbg !50
  %cusan_isInvalidFinal779 = or i1 %cusan_isInvalid778, %cusan_isInvalidPtr753, !dbg !50
  %cusan_isInvalidOrEpoch780 = or i1 %cusan_isInvalidFinal779, %cusan_isEpochInvalidOrPtr764, !dbg !50
  br i1 %cusan_isInvalidOrEpoch780, label %cusan_warn781, label %mem.cont782, !dbg !50, !prof !18

mem.cont782:                                      ; preds = %cusan_warn781, %mem.cont751
  store float %85, ptr %cusan_rawPtr755, align 4, !dbg !50, !tbaa !32, !cusan_instrumented !13
  %86 = add nuw nsw i32 %70, 1, !dbg !51
  %87 = icmp eq i32 %86, %0, !dbg !52
  br i1 %87, label %.loopexit.loopexit13, label %.preheader, !dbg !29, !llvm.loop !53

88:                                               ; preds = %25
  %cusan_ptrInt783 = ptrtoint ptr %30 to i64
  %cusan_isInvalidPtr784 = icmp uge i64 %cusan_ptrInt783, -9223372036854775808
  %cusan_rawPtrInt785 = and i64 %cusan_ptrInt783, -1152640029630136321
  %cusan_rawPtr786 = inttoptr i64 %cusan_rawPtrInt785 to ptr
  %cusan_isLocalShifted787 = lshr i64 %cusan_ptrInt783, 48
  %cusan_isLocal788 = and i64 %cusan_isLocalShifted787, 1
  %cusan_dynOff789 = mul i64 %cusan_isLocal788, 8
  %cusan_dynOff790 = add i64 %cusan_dynOff789, 41
  %cusan_ptrEpoch791 = lshr i64 %cusan_ptrInt783, 54
  %cusan_ptrEpochCast792 = trunc i64 %cusan_ptrEpoch791 to i8
  %cusan_isEpochInvalid793 = icmp ugt i8 %cusan_ptrEpochCast792, %cusan_epochRem
  %cusan_isLocali1794 = trunc i64 %cusan_isLocal788 to i1
  %cusan_isEpochInvalidOrPtr795 = and i1 %cusan_isEpochInvalid793, %cusan_isLocali1794
  %cusan_tagPart796 = lshr i64 %cusan_ptrInt783, %cusan_dynOff790
  %cusan_tag797 = and i64 %cusan_tagPart796, 63
  %cusan_alignMask798 = shl i64 8, %cusan_tag797
  %cusan_alignMask799 = sub i64 %cusan_alignMask798, 1
  %cusan_alignMask800 = xor i64 %cusan_alignMask799, -1
  %cusan_alignedPtrInt801 = and i64 %cusan_rawPtrInt785, %cusan_alignMask800
  %cusan_alignedPtr802 = inttoptr i64 %cusan_alignedPtrInt801 to ptr
  %cusan_exactSize803 = load i64, ptr %cusan_alignedPtr802, align 8
  %cusan_bound804 = add i64 %cusan_rawPtrInt785, 4
  %cusan_sizeBound805 = add i64 %cusan_alignedPtrInt801, %cusan_exactSize803
  %cusan_isInvalid806 = icmp ugt i64 %cusan_bound804, %cusan_sizeBound805
  %cusan_accessOff807 = sub i64 %cusan_rawPtrInt785, %cusan_alignedPtrInt801
  %cusan_isInvalidLeft808 = icmp slt i64 %cusan_accessOff807, 8
  %cusan_isInvalid809 = or i1 %cusan_isInvalid806, %cusan_isInvalidLeft808
  %cusan_isInvalidFinal810 = or i1 %cusan_isInvalid809, %cusan_isInvalidPtr784
  %cusan_isInvalidOrEpoch811 = or i1 %cusan_isInvalidFinal810, %cusan_isEpochInvalidOrPtr795
  br i1 %cusan_isInvalidOrEpoch811, label %cusan_warn812, label %mem.cont813, !prof !18

mem.cont813:                                      ; preds = %cusan_warn812, %88
  %89 = load float, ptr %cusan_rawPtr786, align 4, !cusan_instrumented !13
  %cusan_ptrInt814 = ptrtoint ptr %37 to i64
  %cusan_isInvalidPtr815 = icmp uge i64 %cusan_ptrInt814, -9223372036854775808
  %cusan_rawPtrInt816 = and i64 %cusan_ptrInt814, -1152640029630136321
  %cusan_rawPtr817 = inttoptr i64 %cusan_rawPtrInt816 to ptr
  %cusan_isLocalShifted818 = lshr i64 %cusan_ptrInt814, 48
  %cusan_isLocal819 = and i64 %cusan_isLocalShifted818, 1
  %cusan_dynOff820 = mul i64 %cusan_isLocal819, 8
  %cusan_dynOff821 = add i64 %cusan_dynOff820, 41
  %cusan_ptrEpoch822 = lshr i64 %cusan_ptrInt814, 54
  %cusan_ptrEpochCast823 = trunc i64 %cusan_ptrEpoch822 to i8
  %cusan_isEpochInvalid824 = icmp ugt i8 %cusan_ptrEpochCast823, %cusan_epochRem
  %cusan_isLocali1825 = trunc i64 %cusan_isLocal819 to i1
  %cusan_isEpochInvalidOrPtr826 = and i1 %cusan_isEpochInvalid824, %cusan_isLocali1825
  %cusan_tagPart827 = lshr i64 %cusan_ptrInt814, %cusan_dynOff821
  %cusan_tag828 = and i64 %cusan_tagPart827, 63
  %cusan_alignMask829 = shl i64 8, %cusan_tag828
  %cusan_alignMask830 = sub i64 %cusan_alignMask829, 1
  %cusan_alignMask831 = xor i64 %cusan_alignMask830, -1
  %cusan_alignedPtrInt832 = and i64 %cusan_rawPtrInt816, %cusan_alignMask831
  %cusan_alignedPtr833 = inttoptr i64 %cusan_alignedPtrInt832 to ptr
  %cusan_exactSize834 = load i64, ptr %cusan_alignedPtr833, align 8
  %cusan_bound835 = add i64 %cusan_rawPtrInt816, 4
  %cusan_sizeBound836 = add i64 %cusan_alignedPtrInt832, %cusan_exactSize834
  %cusan_isInvalid837 = icmp ugt i64 %cusan_bound835, %cusan_sizeBound836
  %cusan_accessOff838 = sub i64 %cusan_rawPtrInt816, %cusan_alignedPtrInt832
  %cusan_isInvalidLeft839 = icmp slt i64 %cusan_accessOff838, 8
  %cusan_isInvalid840 = or i1 %cusan_isInvalid837, %cusan_isInvalidLeft839
  %cusan_isInvalidFinal841 = or i1 %cusan_isInvalid840, %cusan_isInvalidPtr815
  %cusan_isInvalidOrEpoch842 = or i1 %cusan_isInvalidFinal841, %cusan_isEpochInvalidOrPtr826
  br i1 %cusan_isInvalidOrEpoch842, label %cusan_warn843, label %mem.cont844, !prof !18

mem.cont844:                                      ; preds = %cusan_warn843, %mem.cont813
  %90 = load float, ptr %cusan_rawPtr817, align 4, !cusan_instrumented !13
  br label %91, !dbg !29

91:                                               ; preds = %mem.cont1030, %mem.cont844
  %92 = phi float [ %90, %mem.cont844 ], [ %109, %mem.cont1030 ], !dbg !47
  %93 = phi float [ %89, %mem.cont844 ], [ %103, %mem.cont1030 ], !dbg !37
  %94 = phi i32 [ 1, %mem.cont844 ], [ %110, %mem.cont1030 ]
  %95 = add nsw i32 %94, %26, !dbg !30
  %96 = sext i32 %95 to i64, !dbg !31
  %97 = getelementptr inbounds float, ptr %3, i64 %96, !dbg !31
  %cusan_origPtrInt224 = ptrtoint ptr %3 to i64, !dbg !31
  %cusan_gepPtrInt225 = ptrtoint ptr %97 to i64, !dbg !31
  %cusan_isLocalShifted226 = lshr i64 %cusan_origPtrInt224, 48, !dbg !31
  %cusan_isLocal227 = and i64 %cusan_isLocalShifted226, 1, !dbg !31
  %cusan_dynOff228 = mul i64 %cusan_isLocal227, 8, !dbg !31
  %cusan_dynOff229 = add i64 %cusan_dynOff228, 41, !dbg !31
  %cusan_tagPart230 = lshr i64 %cusan_origPtrInt224, %cusan_dynOff229, !dbg !31
  %cusan_tag231 = and i64 %cusan_tagPart230, 63, !dbg !31
  %cusan_shiftBaseSize232 = add i64 %cusan_tag231, 3, !dbg !31
  %cusan_leastBits233 = xor i64 %cusan_origPtrInt224, %cusan_gepPtrInt225, !dbg !31
  %cusan_isInvalid234 = lshr i64 %cusan_leastBits233, %cusan_shiftBaseSize232, !dbg !31
  %cusan_isInvalidCmp235 = icmp ugt i64 %cusan_isInvalid234, 0, !dbg !31
  %cusan_isInvalidZExt236 = zext i1 %cusan_isInvalidCmp235 to i64, !dbg !31
  %cusan_isInvalidShifted237 = shl i64 %cusan_isInvalidZExt236, 63, !dbg !31
  %cusan_newGEPInt238 = or i64 %cusan_gepPtrInt225, %cusan_isInvalidShifted237, !dbg !31
  %cusan_newGEP239 = inttoptr i64 %cusan_newGEPInt238 to ptr, !dbg !31
  %cusan_ptrInt845 = ptrtoint ptr %97 to i64, !dbg !31
  %cusan_isInvalidPtr846 = icmp uge i64 %cusan_ptrInt845, -9223372036854775808, !dbg !31
  %cusan_rawPtrInt847 = and i64 %cusan_ptrInt845, -1152640029630136321, !dbg !31
  %cusan_rawPtr848 = inttoptr i64 %cusan_rawPtrInt847 to ptr, !dbg !31
  %cusan_isLocalShifted849 = lshr i64 %cusan_ptrInt845, 48, !dbg !31
  %cusan_isLocal850 = and i64 %cusan_isLocalShifted849, 1, !dbg !31
  %cusan_dynOff851 = mul i64 %cusan_isLocal850, 8, !dbg !31
  %cusan_dynOff852 = add i64 %cusan_dynOff851, 41, !dbg !31
  %cusan_ptrEpoch853 = lshr i64 %cusan_ptrInt845, 54, !dbg !31
  %cusan_ptrEpochCast854 = trunc i64 %cusan_ptrEpoch853 to i8, !dbg !31
  %cusan_isEpochInvalid855 = icmp ugt i8 %cusan_ptrEpochCast854, %cusan_epochRem, !dbg !31
  %cusan_isLocali1856 = trunc i64 %cusan_isLocal850 to i1, !dbg !31
  %cusan_isEpochInvalidOrPtr857 = and i1 %cusan_isEpochInvalid855, %cusan_isLocali1856, !dbg !31
  %cusan_tagPart858 = lshr i64 %cusan_ptrInt845, %cusan_dynOff852, !dbg !31
  %cusan_tag859 = and i64 %cusan_tagPart858, 63, !dbg !31
  %cusan_alignMask860 = shl i64 8, %cusan_tag859, !dbg !31
  %cusan_alignMask861 = sub i64 %cusan_alignMask860, 1, !dbg !31
  %cusan_alignMask862 = xor i64 %cusan_alignMask861, -1, !dbg !31
  %cusan_alignedPtrInt863 = and i64 %cusan_rawPtrInt847, %cusan_alignMask862, !dbg !31
  %cusan_alignedPtr864 = inttoptr i64 %cusan_alignedPtrInt863 to ptr, !dbg !31
  %cusan_exactSize865 = load i64, ptr %cusan_alignedPtr864, align 8, !dbg !31
  %cusan_bound866 = add i64 %cusan_rawPtrInt847, 4, !dbg !31
  %cusan_sizeBound867 = add i64 %cusan_alignedPtrInt863, %cusan_exactSize865, !dbg !31
  %cusan_isInvalid868 = icmp ugt i64 %cusan_bound866, %cusan_sizeBound867, !dbg !31
  %cusan_accessOff869 = sub i64 %cusan_rawPtrInt847, %cusan_alignedPtrInt863, !dbg !31
  %cusan_isInvalidLeft870 = icmp slt i64 %cusan_accessOff869, 8, !dbg !31
  %cusan_isInvalid871 = or i1 %cusan_isInvalid868, %cusan_isInvalidLeft870, !dbg !31
  %cusan_isInvalidFinal872 = or i1 %cusan_isInvalid871, %cusan_isInvalidPtr846, !dbg !31
  %cusan_isInvalidOrEpoch873 = or i1 %cusan_isInvalidFinal872, %cusan_isEpochInvalidOrPtr857, !dbg !31
  br i1 %cusan_isInvalidOrEpoch873, label %cusan_warn874, label %mem.cont875, !dbg !31, !prof !18

mem.cont875:                                      ; preds = %cusan_warn874, %91
  %98 = load float, ptr %cusan_rawPtr848, align 4, !dbg !31, !tbaa !32, !cusan_instrumented !13
  %99 = getelementptr inbounds float, ptr %1, i64 %96, !dbg !38
  %cusan_origPtrInt240 = ptrtoint ptr %1 to i64, !dbg !38
  %cusan_gepPtrInt241 = ptrtoint ptr %99 to i64, !dbg !38
  %cusan_isLocalShifted242 = lshr i64 %cusan_origPtrInt240, 48, !dbg !38
  %cusan_isLocal243 = and i64 %cusan_isLocalShifted242, 1, !dbg !38
  %cusan_dynOff244 = mul i64 %cusan_isLocal243, 8, !dbg !38
  %cusan_dynOff245 = add i64 %cusan_dynOff244, 41, !dbg !38
  %cusan_tagPart246 = lshr i64 %cusan_origPtrInt240, %cusan_dynOff245, !dbg !38
  %cusan_tag247 = and i64 %cusan_tagPart246, 63, !dbg !38
  %cusan_shiftBaseSize248 = add i64 %cusan_tag247, 3, !dbg !38
  %cusan_leastBits249 = xor i64 %cusan_origPtrInt240, %cusan_gepPtrInt241, !dbg !38
  %cusan_isInvalid250 = lshr i64 %cusan_leastBits249, %cusan_shiftBaseSize248, !dbg !38
  %cusan_isInvalidCmp251 = icmp ugt i64 %cusan_isInvalid250, 0, !dbg !38
  %cusan_isInvalidZExt252 = zext i1 %cusan_isInvalidCmp251 to i64, !dbg !38
  %cusan_isInvalidShifted253 = shl i64 %cusan_isInvalidZExt252, 63, !dbg !38
  %cusan_newGEPInt254 = or i64 %cusan_gepPtrInt241, %cusan_isInvalidShifted253, !dbg !38
  %cusan_newGEP255 = inttoptr i64 %cusan_newGEPInt254 to ptr, !dbg !38
  %cusan_ptrInt876 = ptrtoint ptr %99 to i64, !dbg !38
  %cusan_isInvalidPtr877 = icmp uge i64 %cusan_ptrInt876, -9223372036854775808, !dbg !38
  %cusan_rawPtrInt878 = and i64 %cusan_ptrInt876, -1152640029630136321, !dbg !38
  %cusan_rawPtr879 = inttoptr i64 %cusan_rawPtrInt878 to ptr, !dbg !38
  %cusan_isLocalShifted880 = lshr i64 %cusan_ptrInt876, 48, !dbg !38
  %cusan_isLocal881 = and i64 %cusan_isLocalShifted880, 1, !dbg !38
  %cusan_dynOff882 = mul i64 %cusan_isLocal881, 8, !dbg !38
  %cusan_dynOff883 = add i64 %cusan_dynOff882, 41, !dbg !38
  %cusan_ptrEpoch884 = lshr i64 %cusan_ptrInt876, 54, !dbg !38
  %cusan_ptrEpochCast885 = trunc i64 %cusan_ptrEpoch884 to i8, !dbg !38
  %cusan_isEpochInvalid886 = icmp ugt i8 %cusan_ptrEpochCast885, %cusan_epochRem, !dbg !38
  %cusan_isLocali1887 = trunc i64 %cusan_isLocal881 to i1, !dbg !38
  %cusan_isEpochInvalidOrPtr888 = and i1 %cusan_isEpochInvalid886, %cusan_isLocali1887, !dbg !38
  %cusan_tagPart889 = lshr i64 %cusan_ptrInt876, %cusan_dynOff883, !dbg !38
  %cusan_tag890 = and i64 %cusan_tagPart889, 63, !dbg !38
  %cusan_alignMask891 = shl i64 8, %cusan_tag890, !dbg !38
  %cusan_alignMask892 = sub i64 %cusan_alignMask891, 1, !dbg !38
  %cusan_alignMask893 = xor i64 %cusan_alignMask892, -1, !dbg !38
  %cusan_alignedPtrInt894 = and i64 %cusan_rawPtrInt878, %cusan_alignMask893, !dbg !38
  %cusan_alignedPtr895 = inttoptr i64 %cusan_alignedPtrInt894 to ptr, !dbg !38
  %cusan_exactSize896 = load i64, ptr %cusan_alignedPtr895, align 8, !dbg !38
  %cusan_bound897 = add i64 %cusan_rawPtrInt878, 4, !dbg !38
  %cusan_sizeBound898 = add i64 %cusan_alignedPtrInt894, %cusan_exactSize896, !dbg !38
  %cusan_isInvalid899 = icmp ugt i64 %cusan_bound897, %cusan_sizeBound898, !dbg !38
  %cusan_accessOff900 = sub i64 %cusan_rawPtrInt878, %cusan_alignedPtrInt894, !dbg !38
  %cusan_isInvalidLeft901 = icmp slt i64 %cusan_accessOff900, 8, !dbg !38
  %cusan_isInvalid902 = or i1 %cusan_isInvalid899, %cusan_isInvalidLeft901, !dbg !38
  %cusan_isInvalidFinal903 = or i1 %cusan_isInvalid902, %cusan_isInvalidPtr877, !dbg !38
  %cusan_isInvalidOrEpoch904 = or i1 %cusan_isInvalidFinal903, %cusan_isEpochInvalidOrPtr888, !dbg !38
  br i1 %cusan_isInvalidOrEpoch904, label %cusan_warn905, label %mem.cont906, !dbg !38, !prof !18

mem.cont906:                                      ; preds = %cusan_warn905, %mem.cont875
  %100 = load float, ptr %cusan_rawPtr879, align 4, !dbg !38, !tbaa !32, !cusan_instrumented !13
  %101 = fmul contract float %93, %100, !dbg !39
  %102 = fdiv contract float %101, %92, !dbg !41
  %103 = fsub contract float %98, %102, !dbg !42
  %cusan_ptrInt907 = ptrtoint ptr %cusan_newGEP239 to i64, !dbg !43
  %cusan_isInvalidPtr908 = icmp uge i64 %cusan_ptrInt907, -9223372036854775808, !dbg !43
  %cusan_rawPtrInt909 = and i64 %cusan_ptrInt907, -1152640029630136321, !dbg !43
  %cusan_rawPtr910 = inttoptr i64 %cusan_rawPtrInt909 to ptr, !dbg !43
  %cusan_isLocalShifted911 = lshr i64 %cusan_ptrInt907, 48, !dbg !43
  %cusan_isLocal912 = and i64 %cusan_isLocalShifted911, 1, !dbg !43
  %cusan_dynOff913 = mul i64 %cusan_isLocal912, 8, !dbg !43
  %cusan_dynOff914 = add i64 %cusan_dynOff913, 41, !dbg !43
  %cusan_ptrEpoch915 = lshr i64 %cusan_ptrInt907, 54, !dbg !43
  %cusan_ptrEpochCast916 = trunc i64 %cusan_ptrEpoch915 to i8, !dbg !43
  %cusan_isEpochInvalid917 = icmp ugt i8 %cusan_ptrEpochCast916, %cusan_epochRem, !dbg !43
  %cusan_isLocali1918 = trunc i64 %cusan_isLocal912 to i1, !dbg !43
  %cusan_isEpochInvalidOrPtr919 = and i1 %cusan_isEpochInvalid917, %cusan_isLocali1918, !dbg !43
  %cusan_tagPart920 = lshr i64 %cusan_ptrInt907, %cusan_dynOff914, !dbg !43
  %cusan_tag921 = and i64 %cusan_tagPart920, 63, !dbg !43
  %cusan_alignMask922 = shl i64 8, %cusan_tag921, !dbg !43
  %cusan_alignMask923 = sub i64 %cusan_alignMask922, 1, !dbg !43
  %cusan_alignMask924 = xor i64 %cusan_alignMask923, -1, !dbg !43
  %cusan_alignedPtrInt925 = and i64 %cusan_rawPtrInt909, %cusan_alignMask924, !dbg !43
  %cusan_alignedPtr926 = inttoptr i64 %cusan_alignedPtrInt925 to ptr, !dbg !43
  %cusan_exactSize927 = load i64, ptr %cusan_alignedPtr926, align 8, !dbg !43
  %cusan_bound928 = add i64 %cusan_rawPtrInt909, 4, !dbg !43
  %cusan_sizeBound929 = add i64 %cusan_alignedPtrInt925, %cusan_exactSize927, !dbg !43
  %cusan_isInvalid930 = icmp ugt i64 %cusan_bound928, %cusan_sizeBound929, !dbg !43
  %cusan_accessOff931 = sub i64 %cusan_rawPtrInt909, %cusan_alignedPtrInt925, !dbg !43
  %cusan_isInvalidLeft932 = icmp slt i64 %cusan_accessOff931, 8, !dbg !43
  %cusan_isInvalid933 = or i1 %cusan_isInvalid930, %cusan_isInvalidLeft932, !dbg !43
  %cusan_isInvalidFinal934 = or i1 %cusan_isInvalid933, %cusan_isInvalidPtr908, !dbg !43
  %cusan_isInvalidOrEpoch935 = or i1 %cusan_isInvalidFinal934, %cusan_isEpochInvalidOrPtr919, !dbg !43
  br i1 %cusan_isInvalidOrEpoch935, label %cusan_warn936, label %mem.cont937, !dbg !43, !prof !18

mem.cont937:                                      ; preds = %cusan_warn936, %mem.cont906
  store float %103, ptr %cusan_rawPtr910, align 4, !dbg !43, !tbaa !32, !cusan_instrumented !13
  %104 = getelementptr inbounds float, ptr %2, i64 %96, !dbg !44
  %cusan_origPtrInt256 = ptrtoint ptr %2 to i64, !dbg !44
  %cusan_gepPtrInt257 = ptrtoint ptr %104 to i64, !dbg !44
  %cusan_isLocalShifted258 = lshr i64 %cusan_origPtrInt256, 48, !dbg !44
  %cusan_isLocal259 = and i64 %cusan_isLocalShifted258, 1, !dbg !44
  %cusan_dynOff260 = mul i64 %cusan_isLocal259, 8, !dbg !44
  %cusan_dynOff261 = add i64 %cusan_dynOff260, 41, !dbg !44
  %cusan_tagPart262 = lshr i64 %cusan_origPtrInt256, %cusan_dynOff261, !dbg !44
  %cusan_tag263 = and i64 %cusan_tagPart262, 63, !dbg !44
  %cusan_shiftBaseSize264 = add i64 %cusan_tag263, 3, !dbg !44
  %cusan_leastBits265 = xor i64 %cusan_origPtrInt256, %cusan_gepPtrInt257, !dbg !44
  %cusan_isInvalid266 = lshr i64 %cusan_leastBits265, %cusan_shiftBaseSize264, !dbg !44
  %cusan_isInvalidCmp267 = icmp ugt i64 %cusan_isInvalid266, 0, !dbg !44
  %cusan_isInvalidZExt268 = zext i1 %cusan_isInvalidCmp267 to i64, !dbg !44
  %cusan_isInvalidShifted269 = shl i64 %cusan_isInvalidZExt268, 63, !dbg !44
  %cusan_newGEPInt270 = or i64 %cusan_gepPtrInt257, %cusan_isInvalidShifted269, !dbg !44
  %cusan_newGEP271 = inttoptr i64 %cusan_newGEPInt270 to ptr, !dbg !44
  %cusan_ptrInt938 = ptrtoint ptr %104 to i64, !dbg !44
  %cusan_isInvalidPtr939 = icmp uge i64 %cusan_ptrInt938, -9223372036854775808, !dbg !44
  %cusan_rawPtrInt940 = and i64 %cusan_ptrInt938, -1152640029630136321, !dbg !44
  %cusan_rawPtr941 = inttoptr i64 %cusan_rawPtrInt940 to ptr, !dbg !44
  %cusan_isLocalShifted942 = lshr i64 %cusan_ptrInt938, 48, !dbg !44
  %cusan_isLocal943 = and i64 %cusan_isLocalShifted942, 1, !dbg !44
  %cusan_dynOff944 = mul i64 %cusan_isLocal943, 8, !dbg !44
  %cusan_dynOff945 = add i64 %cusan_dynOff944, 41, !dbg !44
  %cusan_ptrEpoch946 = lshr i64 %cusan_ptrInt938, 54, !dbg !44
  %cusan_ptrEpochCast947 = trunc i64 %cusan_ptrEpoch946 to i8, !dbg !44
  %cusan_isEpochInvalid948 = icmp ugt i8 %cusan_ptrEpochCast947, %cusan_epochRem, !dbg !44
  %cusan_isLocali1949 = trunc i64 %cusan_isLocal943 to i1, !dbg !44
  %cusan_isEpochInvalidOrPtr950 = and i1 %cusan_isEpochInvalid948, %cusan_isLocali1949, !dbg !44
  %cusan_tagPart951 = lshr i64 %cusan_ptrInt938, %cusan_dynOff945, !dbg !44
  %cusan_tag952 = and i64 %cusan_tagPart951, 63, !dbg !44
  %cusan_alignMask953 = shl i64 8, %cusan_tag952, !dbg !44
  %cusan_alignMask954 = sub i64 %cusan_alignMask953, 1, !dbg !44
  %cusan_alignMask955 = xor i64 %cusan_alignMask954, -1, !dbg !44
  %cusan_alignedPtrInt956 = and i64 %cusan_rawPtrInt940, %cusan_alignMask955, !dbg !44
  %cusan_alignedPtr957 = inttoptr i64 %cusan_alignedPtrInt956 to ptr, !dbg !44
  %cusan_exactSize958 = load i64, ptr %cusan_alignedPtr957, align 8, !dbg !44
  %cusan_bound959 = add i64 %cusan_rawPtrInt940, 4, !dbg !44
  %cusan_sizeBound960 = add i64 %cusan_alignedPtrInt956, %cusan_exactSize958, !dbg !44
  %cusan_isInvalid961 = icmp ugt i64 %cusan_bound959, %cusan_sizeBound960, !dbg !44
  %cusan_accessOff962 = sub i64 %cusan_rawPtrInt940, %cusan_alignedPtrInt956, !dbg !44
  %cusan_isInvalidLeft963 = icmp slt i64 %cusan_accessOff962, 8, !dbg !44
  %cusan_isInvalid964 = or i1 %cusan_isInvalid961, %cusan_isInvalidLeft963, !dbg !44
  %cusan_isInvalidFinal965 = or i1 %cusan_isInvalid964, %cusan_isInvalidPtr939, !dbg !44
  %cusan_isInvalidOrEpoch966 = or i1 %cusan_isInvalidFinal965, %cusan_isEpochInvalidOrPtr950, !dbg !44
  br i1 %cusan_isInvalidOrEpoch966, label %cusan_warn967, label %mem.cont968, !dbg !44, !prof !18

mem.cont968:                                      ; preds = %cusan_warn967, %mem.cont937
  %105 = load float, ptr %cusan_rawPtr941, align 4, !dbg !44, !tbaa !32, !cusan_instrumented !13
  %cusan_ptrInt969 = ptrtoint ptr %cusan_newGEP255 to i64, !dbg !45
  %cusan_isInvalidPtr970 = icmp uge i64 %cusan_ptrInt969, -9223372036854775808, !dbg !45
  %cusan_rawPtrInt971 = and i64 %cusan_ptrInt969, -1152640029630136321, !dbg !45
  %cusan_rawPtr972 = inttoptr i64 %cusan_rawPtrInt971 to ptr, !dbg !45
  %cusan_isLocalShifted973 = lshr i64 %cusan_ptrInt969, 48, !dbg !45
  %cusan_isLocal974 = and i64 %cusan_isLocalShifted973, 1, !dbg !45
  %cusan_dynOff975 = mul i64 %cusan_isLocal974, 8, !dbg !45
  %cusan_dynOff976 = add i64 %cusan_dynOff975, 41, !dbg !45
  %cusan_ptrEpoch977 = lshr i64 %cusan_ptrInt969, 54, !dbg !45
  %cusan_ptrEpochCast978 = trunc i64 %cusan_ptrEpoch977 to i8, !dbg !45
  %cusan_isEpochInvalid979 = icmp ugt i8 %cusan_ptrEpochCast978, %cusan_epochRem, !dbg !45
  %cusan_isLocali1980 = trunc i64 %cusan_isLocal974 to i1, !dbg !45
  %cusan_isEpochInvalidOrPtr981 = and i1 %cusan_isEpochInvalid979, %cusan_isLocali1980, !dbg !45
  %cusan_tagPart982 = lshr i64 %cusan_ptrInt969, %cusan_dynOff976, !dbg !45
  %cusan_tag983 = and i64 %cusan_tagPart982, 63, !dbg !45
  %cusan_alignMask984 = shl i64 8, %cusan_tag983, !dbg !45
  %cusan_alignMask985 = sub i64 %cusan_alignMask984, 1, !dbg !45
  %cusan_alignMask986 = xor i64 %cusan_alignMask985, -1, !dbg !45
  %cusan_alignedPtrInt987 = and i64 %cusan_rawPtrInt971, %cusan_alignMask986, !dbg !45
  %cusan_alignedPtr988 = inttoptr i64 %cusan_alignedPtrInt987 to ptr, !dbg !45
  %cusan_exactSize989 = load i64, ptr %cusan_alignedPtr988, align 8, !dbg !45
  %cusan_bound990 = add i64 %cusan_rawPtrInt971, 4, !dbg !45
  %cusan_sizeBound991 = add i64 %cusan_alignedPtrInt987, %cusan_exactSize989, !dbg !45
  %cusan_isInvalid992 = icmp ugt i64 %cusan_bound990, %cusan_sizeBound991, !dbg !45
  %cusan_accessOff993 = sub i64 %cusan_rawPtrInt971, %cusan_alignedPtrInt987, !dbg !45
  %cusan_isInvalidLeft994 = icmp slt i64 %cusan_accessOff993, 8, !dbg !45
  %cusan_isInvalid995 = or i1 %cusan_isInvalid992, %cusan_isInvalidLeft994, !dbg !45
  %cusan_isInvalidFinal996 = or i1 %cusan_isInvalid995, %cusan_isInvalidPtr970, !dbg !45
  %cusan_isInvalidOrEpoch997 = or i1 %cusan_isInvalidFinal996, %cusan_isEpochInvalidOrPtr981, !dbg !45
  br i1 %cusan_isInvalidOrEpoch997, label %cusan_warn998, label %mem.cont999, !dbg !45, !prof !18

mem.cont999:                                      ; preds = %cusan_warn998, %mem.cont968
  %106 = load float, ptr %cusan_rawPtr972, align 4, !dbg !45, !tbaa !32, !cusan_instrumented !13
  %107 = fmul contract float %106, %106, !dbg !46
  %108 = fdiv contract float %107, %92, !dbg !48
  %109 = fsub contract float %105, %108, !dbg !49
  %cusan_ptrInt1000 = ptrtoint ptr %cusan_newGEP271 to i64, !dbg !50
  %cusan_isInvalidPtr1001 = icmp uge i64 %cusan_ptrInt1000, -9223372036854775808, !dbg !50
  %cusan_rawPtrInt1002 = and i64 %cusan_ptrInt1000, -1152640029630136321, !dbg !50
  %cusan_rawPtr1003 = inttoptr i64 %cusan_rawPtrInt1002 to ptr, !dbg !50
  %cusan_isLocalShifted1004 = lshr i64 %cusan_ptrInt1000, 48, !dbg !50
  %cusan_isLocal1005 = and i64 %cusan_isLocalShifted1004, 1, !dbg !50
  %cusan_dynOff1006 = mul i64 %cusan_isLocal1005, 8, !dbg !50
  %cusan_dynOff1007 = add i64 %cusan_dynOff1006, 41, !dbg !50
  %cusan_ptrEpoch1008 = lshr i64 %cusan_ptrInt1000, 54, !dbg !50
  %cusan_ptrEpochCast1009 = trunc i64 %cusan_ptrEpoch1008 to i8, !dbg !50
  %cusan_isEpochInvalid1010 = icmp ugt i8 %cusan_ptrEpochCast1009, %cusan_epochRem, !dbg !50
  %cusan_isLocali11011 = trunc i64 %cusan_isLocal1005 to i1, !dbg !50
  %cusan_isEpochInvalidOrPtr1012 = and i1 %cusan_isEpochInvalid1010, %cusan_isLocali11011, !dbg !50
  %cusan_tagPart1013 = lshr i64 %cusan_ptrInt1000, %cusan_dynOff1007, !dbg !50
  %cusan_tag1014 = and i64 %cusan_tagPart1013, 63, !dbg !50
  %cusan_alignMask1015 = shl i64 8, %cusan_tag1014, !dbg !50
  %cusan_alignMask1016 = sub i64 %cusan_alignMask1015, 1, !dbg !50
  %cusan_alignMask1017 = xor i64 %cusan_alignMask1016, -1, !dbg !50
  %cusan_alignedPtrInt1018 = and i64 %cusan_rawPtrInt1002, %cusan_alignMask1017, !dbg !50
  %cusan_alignedPtr1019 = inttoptr i64 %cusan_alignedPtrInt1018 to ptr, !dbg !50
  %cusan_exactSize1020 = load i64, ptr %cusan_alignedPtr1019, align 8, !dbg !50
  %cusan_bound1021 = add i64 %cusan_rawPtrInt1002, 4, !dbg !50
  %cusan_sizeBound1022 = add i64 %cusan_alignedPtrInt1018, %cusan_exactSize1020, !dbg !50
  %cusan_isInvalid1023 = icmp ugt i64 %cusan_bound1021, %cusan_sizeBound1022, !dbg !50
  %cusan_accessOff1024 = sub i64 %cusan_rawPtrInt1002, %cusan_alignedPtrInt1018, !dbg !50
  %cusan_isInvalidLeft1025 = icmp slt i64 %cusan_accessOff1024, 8, !dbg !50
  %cusan_isInvalid1026 = or i1 %cusan_isInvalid1023, %cusan_isInvalidLeft1025, !dbg !50
  %cusan_isInvalidFinal1027 = or i1 %cusan_isInvalid1026, %cusan_isInvalidPtr1001, !dbg !50
  %cusan_isInvalidOrEpoch1028 = or i1 %cusan_isInvalidFinal1027, %cusan_isEpochInvalidOrPtr1012, !dbg !50
  br i1 %cusan_isInvalidOrEpoch1028, label %cusan_warn1029, label %mem.cont1030, !dbg !50, !prof !18

mem.cont1030:                                     ; preds = %cusan_warn1029, %mem.cont999
  store float %109, ptr %cusan_rawPtr1003, align 4, !dbg !50, !tbaa !32, !cusan_instrumented !13
  %110 = add nuw nsw i32 %94, 1, !dbg !51
  %111 = icmp eq i32 %110, %0, !dbg !52
  br i1 %111, label %.loopexit.loopexit14, label %91, !dbg !29, !llvm.loop !53

.loopexit.loopexit:                               ; preds = %mem.cont534
  br label %.loopexit, !dbg !56

.loopexit.loopexit13:                             ; preds = %mem.cont782
  br label %.loopexit, !dbg !56

.loopexit.loopexit14:                             ; preds = %mem.cont1030
  br label %.loopexit, !dbg !56

.loopexit:                                        ; preds = %.loopexit.loopexit14, %.loopexit.loopexit13, %.loopexit.loopexit, %mem.cont
  ret void, !dbg !56

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn285:                                    ; preds = %.preheader.lver.orig
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !31, !cusan_instrumented !13
  br label %mem.cont286, !dbg !31

cusan_warn316:                                    ; preds = %mem.cont286
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !37, !cusan_instrumented !13
  br label %mem.cont317, !dbg !37

cusan_warn347:                                    ; preds = %mem.cont317
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !38, !cusan_instrumented !13
  br label %mem.cont348, !dbg !38

cusan_warn378:                                    ; preds = %mem.cont348
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !13
  br label %mem.cont379, !dbg !40

cusan_warn409:                                    ; preds = %mem.cont379
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !13
  br label %mem.cont410, !dbg !43

cusan_warn440:                                    ; preds = %mem.cont410
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !13
  br label %mem.cont441, !dbg !44

cusan_warn471:                                    ; preds = %mem.cont441
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !13
  br label %mem.cont472, !dbg !45

cusan_warn502:                                    ; preds = %mem.cont472
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !47, !cusan_instrumented !13
  br label %mem.cont503, !dbg !47

cusan_warn533:                                    ; preds = %mem.cont503
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !50, !cusan_instrumented !13
  br label %mem.cont534, !dbg !50

cusan_warn564:                                    ; preds = %.preheader.ph
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont565

cusan_warn595:                                    ; preds = %mem.cont565
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont596

cusan_warn626:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !31, !cusan_instrumented !13
  br label %mem.cont627, !dbg !31

cusan_warn657:                                    ; preds = %mem.cont627
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !38, !cusan_instrumented !13
  br label %mem.cont658, !dbg !38

cusan_warn688:                                    ; preds = %mem.cont658
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !13
  br label %mem.cont689, !dbg !43

cusan_warn719:                                    ; preds = %mem.cont689
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !13
  br label %mem.cont720, !dbg !44

cusan_warn750:                                    ; preds = %mem.cont720
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !13
  br label %mem.cont751, !dbg !45

cusan_warn781:                                    ; preds = %mem.cont751
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !50, !cusan_instrumented !13
  br label %mem.cont782, !dbg !50

cusan_warn812:                                    ; preds = %88
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont813

cusan_warn843:                                    ; preds = %mem.cont813
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont844

cusan_warn874:                                    ; preds = %91
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !31, !cusan_instrumented !13
  br label %mem.cont875, !dbg !31

cusan_warn905:                                    ; preds = %mem.cont875
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !38, !cusan_instrumented !13
  br label %mem.cont906, !dbg !38

cusan_warn936:                                    ; preds = %mem.cont906
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !13
  br label %mem.cont937, !dbg !43

cusan_warn967:                                    ; preds = %mem.cont937
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !13
  br label %mem.cont968, !dbg !44

cusan_warn998:                                    ; preds = %mem.cont968
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !13
  br label %mem.cont999, !dbg !45

cusan_warn1029:                                   ; preds = %mem.cont999
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !50, !cusan_instrumented !13
  br label %mem.cont1030, !dbg !50
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel2iPfS_S_(i32 noundef %0, ptr noundef readnone captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #1 !dbg !57 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !58
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !58
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !58
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !58
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !58
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !58
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !58
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !58
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !58
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !58
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !58
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !58
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !58
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !58
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !58
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !58
  %7 = add i32 %6, %5, !dbg !58
  %8 = add i32 %cusan_tid_x, %7, !dbg !58
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !58
  %10 = mul i32 %cusan_blk_z, %9, !dbg !58
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !58
  %12 = add i32 %11, %10, !dbg !58
  %13 = add i32 %cusan_blk_x, %12, !dbg !58
  %14 = mul i32 %13, %blockSize, !dbg !58
  %15 = add i32 %8, %14, !dbg !58
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !58
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !58
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !58
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !58
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !58
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !58
  %16 = add i64 %cusan_lowerV, 1, !dbg !58
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !58
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !58
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !58
  %cusan_isInvalid18 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !58
  br i1 %cusan_isInvalid18, label %cusan_warn, label %mem.cont, !dbg !58, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !58
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !58
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !58
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !58
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !60
  %19 = mul i32 %17, %18, !dbg !62
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !63
  %21 = add i32 %19, %20, !dbg !65
  %22 = icmp slt i32 %21, %0, !dbg !66
  br i1 %22, label %23, label %32, !dbg !67

23:                                               ; preds = %mem.cont
  %24 = shl nsw i32 %21, 10
  %25 = or disjoint i32 %24, 1023
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds float, ptr %2, i64 %26
  %cusan_origPtrInt = ptrtoint ptr %2 to i64
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %28 = getelementptr inbounds float, ptr %3, i64 %26
  %cusan_origPtrInt2 = ptrtoint ptr %3 to i64, !dbg !68
  %cusan_gepPtrInt3 = ptrtoint ptr %28 to i64, !dbg !68
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !68
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !68
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !68
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !68
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !68
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !68
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !68
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !68
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !68
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !68
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !68
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !68
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !68
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !68
  %cusan_ptrInt = ptrtoint ptr %28 to i64, !dbg !68
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !68
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !68
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !68
  %cusan_isLocalShifted19 = lshr i64 %cusan_ptrInt, 48, !dbg !68
  %cusan_isLocal20 = and i64 %cusan_isLocalShifted19, 1, !dbg !68
  %cusan_dynOff21 = mul i64 %cusan_isLocal20, 8, !dbg !68
  %cusan_dynOff22 = add i64 %cusan_dynOff21, 41, !dbg !68
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !68
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !68
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !68
  %cusan_isLocali1 = trunc i64 %cusan_isLocal20 to i1, !dbg !68
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !68
  %cusan_tagPart23 = lshr i64 %cusan_ptrInt, %cusan_dynOff22, !dbg !68
  %cusan_tag24 = and i64 %cusan_tagPart23, 63, !dbg !68
  %cusan_alignMask = shl i64 8, %cusan_tag24, !dbg !68
  %cusan_alignMask25 = sub i64 %cusan_alignMask, 1, !dbg !68
  %cusan_alignMask26 = xor i64 %cusan_alignMask25, -1, !dbg !68
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask26, !dbg !68
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !68
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !68
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !68
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !68
  %cusan_isInvalid27 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !68
  %cusan_accessOff28 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !68
  %cusan_isInvalidLeft29 = icmp slt i64 %cusan_accessOff28, 8, !dbg !68
  %cusan_isInvalid30 = or i1 %cusan_isInvalid27, %cusan_isInvalidLeft29, !dbg !68
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid30, %cusan_isInvalidPtr, !dbg !68
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !68
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn31, label %mem.cont32, !dbg !68, !prof !18

mem.cont32:                                       ; preds = %cusan_warn31, %23
  %29 = load float, ptr %cusan_rawPtr, align 4, !dbg !68, !tbaa !32, !cusan_instrumented !13
  %cusan_ptrInt33 = ptrtoint ptr %cusan_newGEP to i64, !dbg !69
  %cusan_isInvalidPtr34 = icmp uge i64 %cusan_ptrInt33, -9223372036854775808, !dbg !69
  %cusan_rawPtrInt35 = and i64 %cusan_ptrInt33, -1152640029630136321, !dbg !69
  %cusan_rawPtr36 = inttoptr i64 %cusan_rawPtrInt35 to ptr, !dbg !69
  %cusan_isLocalShifted37 = lshr i64 %cusan_ptrInt33, 48, !dbg !69
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !69
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !69
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !69
  %cusan_ptrEpoch41 = lshr i64 %cusan_ptrInt33, 54, !dbg !69
  %cusan_ptrEpochCast42 = trunc i64 %cusan_ptrEpoch41 to i8, !dbg !69
  %cusan_isEpochInvalid43 = icmp ugt i8 %cusan_ptrEpochCast42, %cusan_epochRem, !dbg !69
  %cusan_isLocali144 = trunc i64 %cusan_isLocal38 to i1, !dbg !69
  %cusan_isEpochInvalidOrPtr45 = and i1 %cusan_isEpochInvalid43, %cusan_isLocali144, !dbg !69
  %cusan_tagPart46 = lshr i64 %cusan_ptrInt33, %cusan_dynOff40, !dbg !69
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !69
  %cusan_alignMask48 = shl i64 8, %cusan_tag47, !dbg !69
  %cusan_alignMask49 = sub i64 %cusan_alignMask48, 1, !dbg !69
  %cusan_alignMask50 = xor i64 %cusan_alignMask49, -1, !dbg !69
  %cusan_alignedPtrInt51 = and i64 %cusan_rawPtrInt35, %cusan_alignMask50, !dbg !69
  %cusan_alignedPtr52 = inttoptr i64 %cusan_alignedPtrInt51 to ptr, !dbg !69
  %cusan_exactSize53 = load i64, ptr %cusan_alignedPtr52, align 8, !dbg !69
  %cusan_bound54 = add i64 %cusan_rawPtrInt35, 4, !dbg !69
  %cusan_sizeBound55 = add i64 %cusan_alignedPtrInt51, %cusan_exactSize53, !dbg !69
  %cusan_isInvalid56 = icmp ugt i64 %cusan_bound54, %cusan_sizeBound55, !dbg !69
  %cusan_accessOff57 = sub i64 %cusan_rawPtrInt35, %cusan_alignedPtrInt51, !dbg !69
  %cusan_isInvalidLeft58 = icmp slt i64 %cusan_accessOff57, 8, !dbg !69
  %cusan_isInvalid59 = or i1 %cusan_isInvalid56, %cusan_isInvalidLeft58, !dbg !69
  %cusan_isInvalidFinal60 = or i1 %cusan_isInvalid59, %cusan_isInvalidPtr34, !dbg !69
  %cusan_isInvalidOrEpoch61 = or i1 %cusan_isInvalidFinal60, %cusan_isEpochInvalidOrPtr45, !dbg !69
  br i1 %cusan_isInvalidOrEpoch61, label %cusan_warn62, label %mem.cont63, !dbg !69, !prof !18

mem.cont63:                                       ; preds = %cusan_warn62, %mem.cont32
  %30 = load float, ptr %cusan_rawPtr36, align 4, !dbg !69, !tbaa !32, !cusan_instrumented !13
  %31 = fdiv contract float %29, %30, !dbg !70
  %cusan_ptrInt64 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !71
  %cusan_isInvalidPtr65 = icmp uge i64 %cusan_ptrInt64, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt66 = and i64 %cusan_ptrInt64, -1152640029630136321, !dbg !71
  %cusan_rawPtr67 = inttoptr i64 %cusan_rawPtrInt66 to ptr, !dbg !71
  %cusan_isLocalShifted68 = lshr i64 %cusan_ptrInt64, 48, !dbg !71
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !71
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !71
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !71
  %cusan_ptrEpoch72 = lshr i64 %cusan_ptrInt64, 54, !dbg !71
  %cusan_ptrEpochCast73 = trunc i64 %cusan_ptrEpoch72 to i8, !dbg !71
  %cusan_isEpochInvalid74 = icmp ugt i8 %cusan_ptrEpochCast73, %cusan_epochRem, !dbg !71
  %cusan_isLocali175 = trunc i64 %cusan_isLocal69 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr76 = and i1 %cusan_isEpochInvalid74, %cusan_isLocali175, !dbg !71
  %cusan_tagPart77 = lshr i64 %cusan_ptrInt64, %cusan_dynOff71, !dbg !71
  %cusan_tag78 = and i64 %cusan_tagPart77, 63, !dbg !71
  %cusan_alignMask79 = shl i64 8, %cusan_tag78, !dbg !71
  %cusan_alignMask80 = sub i64 %cusan_alignMask79, 1, !dbg !71
  %cusan_alignMask81 = xor i64 %cusan_alignMask80, -1, !dbg !71
  %cusan_alignedPtrInt82 = and i64 %cusan_rawPtrInt66, %cusan_alignMask81, !dbg !71
  %cusan_alignedPtr83 = inttoptr i64 %cusan_alignedPtrInt82 to ptr, !dbg !71
  %cusan_exactSize84 = load i64, ptr %cusan_alignedPtr83, align 8, !dbg !71
  %cusan_bound85 = add i64 %cusan_rawPtrInt66, 4, !dbg !71
  %cusan_sizeBound86 = add i64 %cusan_alignedPtrInt82, %cusan_exactSize84, !dbg !71
  %cusan_isInvalid87 = icmp ugt i64 %cusan_bound85, %cusan_sizeBound86, !dbg !71
  %cusan_accessOff88 = sub i64 %cusan_rawPtrInt66, %cusan_alignedPtrInt82, !dbg !71
  %cusan_isInvalidLeft89 = icmp slt i64 %cusan_accessOff88, 8, !dbg !71
  %cusan_isInvalid90 = or i1 %cusan_isInvalid87, %cusan_isInvalidLeft89, !dbg !71
  %cusan_isInvalidFinal91 = or i1 %cusan_isInvalid90, %cusan_isInvalidPtr65, !dbg !71
  %cusan_isInvalidOrEpoch92 = or i1 %cusan_isInvalidFinal91, %cusan_isEpochInvalidOrPtr76, !dbg !71
  br i1 %cusan_isInvalidOrEpoch92, label %cusan_warn93, label %mem.cont94, !dbg !71, !prof !18

mem.cont94:                                       ; preds = %cusan_warn93, %mem.cont63
  store float %31, ptr %cusan_rawPtr67, align 4, !dbg !71, !tbaa !32, !cusan_instrumented !13
  br label %32, !dbg !72

32:                                               ; preds = %mem.cont94, %mem.cont
  ret void, !dbg !73

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !13
  br label %mem.cont, !dbg !58

cusan_warn31:                                     ; preds = %23
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !68, !cusan_instrumented !13
  br label %mem.cont32, !dbg !68

cusan_warn62:                                     ; preds = %mem.cont32
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !69, !cusan_instrumented !13
  br label %mem.cont63, !dbg !69

cusan_warn93:                                     ; preds = %mem.cont63
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !13
  br label %mem.cont94, !dbg !71
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel3iPfS_S_(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #0 !dbg !74 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !75
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !75
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !75
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !75
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !75
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !75
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !75
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !75
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !75
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !75
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !75
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !75
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !75
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !75
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !75
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !75
  %7 = add i32 %6, %5, !dbg !75
  %8 = add i32 %cusan_tid_x, %7, !dbg !75
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !75
  %10 = mul i32 %cusan_blk_z, %9, !dbg !75
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !75
  %12 = add i32 %11, %10, !dbg !75
  %13 = add i32 %cusan_blk_x, %12, !dbg !75
  %14 = mul i32 %13, %blockSize, !dbg !75
  %15 = add i32 %8, %14, !dbg !75
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !75
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !75
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !75
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !75
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !75
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !75
  %16 = add i64 %cusan_lowerV, 1, !dbg !75
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !75
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !75
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !75
  %cusan_isInvalid51 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !75
  br i1 %cusan_isInvalid51, label %cusan_warn, label %mem.cont, !dbg !75, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !75
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !75
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !75
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !75
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !77
  %19 = mul i32 %17, %18, !dbg !79
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !80
  %21 = add i32 %19, %20, !dbg !82
  %22 = icmp slt i32 %21, %0, !dbg !83
  %23 = icmp sgt i32 %0, 2
  %24 = and i1 %22, %23, !dbg !83
  br i1 %24, label %25, label %.loopexit, !dbg !83

25:                                               ; preds = %mem.cont
  %26 = shl nsw i32 %21, 10
  %27 = add nsw i32 %0, -3
  br label %28, !dbg !84

28:                                               ; preds = %mem.cont189, %25
  %29 = phi i32 [ 0, %25 ], [ %46, %mem.cont189 ]
  %30 = sub i32 %26, %29, !dbg !85
  %31 = add i32 %30, 1022, !dbg !85
  %32 = sext i32 %31 to i64, !dbg !86
  %33 = getelementptr inbounds float, ptr %3, i64 %32, !dbg !86
  %cusan_origPtrInt = ptrtoint ptr %3 to i64, !dbg !86
  %cusan_gepPtrInt = ptrtoint ptr %33 to i64, !dbg !86
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !86
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !86
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !86
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !86
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !86
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !86
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !86
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !86
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !86
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !86
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !86
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !86
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !86
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !86
  %cusan_ptrInt = ptrtoint ptr %33 to i64, !dbg !86
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !86
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !86
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !86
  %cusan_isLocalShifted52 = lshr i64 %cusan_ptrInt, 48, !dbg !86
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !86
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !86
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !86
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !86
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !86
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !86
  %cusan_isLocali1 = trunc i64 %cusan_isLocal53 to i1, !dbg !86
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !86
  %cusan_tagPart56 = lshr i64 %cusan_ptrInt, %cusan_dynOff55, !dbg !86
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !86
  %cusan_alignMask = shl i64 8, %cusan_tag57, !dbg !86
  %cusan_alignMask58 = sub i64 %cusan_alignMask, 1, !dbg !86
  %cusan_alignMask59 = xor i64 %cusan_alignMask58, -1, !dbg !86
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask59, !dbg !86
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !86
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !86
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !86
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !86
  %cusan_isInvalid60 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !86
  %cusan_accessOff61 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !86
  %cusan_isInvalidLeft62 = icmp slt i64 %cusan_accessOff61, 8, !dbg !86
  %cusan_isInvalid63 = or i1 %cusan_isInvalid60, %cusan_isInvalidLeft62, !dbg !86
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid63, %cusan_isInvalidPtr, !dbg !86
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !86
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn64, label %mem.cont65, !dbg !86, !prof !18

mem.cont65:                                       ; preds = %cusan_warn64, %28
  %34 = load float, ptr %cusan_rawPtr, align 4, !dbg !86, !tbaa !32, !cusan_instrumented !13
  %35 = add i32 %30, 1021, !dbg !87
  %36 = sext i32 %35 to i64, !dbg !88
  %37 = getelementptr inbounds float, ptr %3, i64 %36, !dbg !88
  %cusan_origPtrInt3 = ptrtoint ptr %3 to i64, !dbg !88
  %cusan_gepPtrInt4 = ptrtoint ptr %37 to i64, !dbg !88
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !88
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !88
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !88
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !88
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !88
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !88
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !88
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !88
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !88
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !88
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !88
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !88
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !88
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !88
  %cusan_ptrInt66 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !88
  %cusan_isInvalidPtr67 = icmp uge i64 %cusan_ptrInt66, -9223372036854775808, !dbg !88
  %cusan_rawPtrInt68 = and i64 %cusan_ptrInt66, -1152640029630136321, !dbg !88
  %cusan_rawPtr69 = inttoptr i64 %cusan_rawPtrInt68 to ptr, !dbg !88
  %cusan_isLocalShifted70 = lshr i64 %cusan_ptrInt66, 48, !dbg !88
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !88
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 8, !dbg !88
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !88
  %cusan_ptrEpoch74 = lshr i64 %cusan_ptrInt66, 54, !dbg !88
  %cusan_ptrEpochCast75 = trunc i64 %cusan_ptrEpoch74 to i8, !dbg !88
  %cusan_isEpochInvalid76 = icmp ugt i8 %cusan_ptrEpochCast75, %cusan_epochRem, !dbg !88
  %cusan_isLocali177 = trunc i64 %cusan_isLocal71 to i1, !dbg !88
  %cusan_isEpochInvalidOrPtr78 = and i1 %cusan_isEpochInvalid76, %cusan_isLocali177, !dbg !88
  %cusan_tagPart79 = lshr i64 %cusan_ptrInt66, %cusan_dynOff73, !dbg !88
  %cusan_tag80 = and i64 %cusan_tagPart79, 63, !dbg !88
  %cusan_alignMask81 = shl i64 8, %cusan_tag80, !dbg !88
  %cusan_alignMask82 = sub i64 %cusan_alignMask81, 1, !dbg !88
  %cusan_alignMask83 = xor i64 %cusan_alignMask82, -1, !dbg !88
  %cusan_alignedPtrInt84 = and i64 %cusan_rawPtrInt68, %cusan_alignMask83, !dbg !88
  %cusan_alignedPtr85 = inttoptr i64 %cusan_alignedPtrInt84 to ptr, !dbg !88
  %cusan_exactSize86 = load i64, ptr %cusan_alignedPtr85, align 8, !dbg !88
  %cusan_bound87 = add i64 %cusan_rawPtrInt68, 4, !dbg !88
  %cusan_sizeBound88 = add i64 %cusan_alignedPtrInt84, %cusan_exactSize86, !dbg !88
  %cusan_isInvalid89 = icmp ugt i64 %cusan_bound87, %cusan_sizeBound88, !dbg !88
  %cusan_accessOff90 = sub i64 %cusan_rawPtrInt68, %cusan_alignedPtrInt84, !dbg !88
  %cusan_isInvalidLeft91 = icmp slt i64 %cusan_accessOff90, 8, !dbg !88
  %cusan_isInvalid92 = or i1 %cusan_isInvalid89, %cusan_isInvalidLeft91, !dbg !88
  %cusan_isInvalidFinal93 = or i1 %cusan_isInvalid92, %cusan_isInvalidPtr67, !dbg !88
  %cusan_isInvalidOrEpoch94 = or i1 %cusan_isInvalidFinal93, %cusan_isEpochInvalidOrPtr78, !dbg !88
  br i1 %cusan_isInvalidOrEpoch94, label %cusan_warn95, label %mem.cont96, !dbg !88, !prof !18

mem.cont96:                                       ; preds = %cusan_warn95, %mem.cont65
  %38 = load float, ptr %cusan_rawPtr69, align 4, !dbg !88, !tbaa !32, !cusan_instrumented !13
  %39 = getelementptr inbounds float, ptr %1, i64 %36, !dbg !89
  %cusan_origPtrInt19 = ptrtoint ptr %1 to i64, !dbg !89
  %cusan_gepPtrInt20 = ptrtoint ptr %39 to i64, !dbg !89
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !89
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !89
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !89
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !89
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !89
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !89
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !89
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !89
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !89
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !89
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !89
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !89
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !89
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !89
  %cusan_ptrInt97 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !89
  %cusan_isInvalidPtr98 = icmp uge i64 %cusan_ptrInt97, -9223372036854775808, !dbg !89
  %cusan_rawPtrInt99 = and i64 %cusan_ptrInt97, -1152640029630136321, !dbg !89
  %cusan_rawPtr100 = inttoptr i64 %cusan_rawPtrInt99 to ptr, !dbg !89
  %cusan_isLocalShifted101 = lshr i64 %cusan_ptrInt97, 48, !dbg !89
  %cusan_isLocal102 = and i64 %cusan_isLocalShifted101, 1, !dbg !89
  %cusan_dynOff103 = mul i64 %cusan_isLocal102, 8, !dbg !89
  %cusan_dynOff104 = add i64 %cusan_dynOff103, 41, !dbg !89
  %cusan_ptrEpoch105 = lshr i64 %cusan_ptrInt97, 54, !dbg !89
  %cusan_ptrEpochCast106 = trunc i64 %cusan_ptrEpoch105 to i8, !dbg !89
  %cusan_isEpochInvalid107 = icmp ugt i8 %cusan_ptrEpochCast106, %cusan_epochRem, !dbg !89
  %cusan_isLocali1108 = trunc i64 %cusan_isLocal102 to i1, !dbg !89
  %cusan_isEpochInvalidOrPtr109 = and i1 %cusan_isEpochInvalid107, %cusan_isLocali1108, !dbg !89
  %cusan_tagPart110 = lshr i64 %cusan_ptrInt97, %cusan_dynOff104, !dbg !89
  %cusan_tag111 = and i64 %cusan_tagPart110, 63, !dbg !89
  %cusan_alignMask112 = shl i64 8, %cusan_tag111, !dbg !89
  %cusan_alignMask113 = sub i64 %cusan_alignMask112, 1, !dbg !89
  %cusan_alignMask114 = xor i64 %cusan_alignMask113, -1, !dbg !89
  %cusan_alignedPtrInt115 = and i64 %cusan_rawPtrInt99, %cusan_alignMask114, !dbg !89
  %cusan_alignedPtr116 = inttoptr i64 %cusan_alignedPtrInt115 to ptr, !dbg !89
  %cusan_exactSize117 = load i64, ptr %cusan_alignedPtr116, align 8, !dbg !89
  %cusan_bound118 = add i64 %cusan_rawPtrInt99, 4, !dbg !89
  %cusan_sizeBound119 = add i64 %cusan_alignedPtrInt115, %cusan_exactSize117, !dbg !89
  %cusan_isInvalid120 = icmp ugt i64 %cusan_bound118, %cusan_sizeBound119, !dbg !89
  %cusan_accessOff121 = sub i64 %cusan_rawPtrInt99, %cusan_alignedPtrInt115, !dbg !89
  %cusan_isInvalidLeft122 = icmp slt i64 %cusan_accessOff121, 8, !dbg !89
  %cusan_isInvalid123 = or i1 %cusan_isInvalid120, %cusan_isInvalidLeft122, !dbg !89
  %cusan_isInvalidFinal124 = or i1 %cusan_isInvalid123, %cusan_isInvalidPtr98, !dbg !89
  %cusan_isInvalidOrEpoch125 = or i1 %cusan_isInvalidFinal124, %cusan_isEpochInvalidOrPtr109, !dbg !89
  br i1 %cusan_isInvalidOrEpoch125, label %cusan_warn126, label %mem.cont127, !dbg !89, !prof !18

mem.cont127:                                      ; preds = %cusan_warn126, %mem.cont96
  %40 = load float, ptr %cusan_rawPtr100, align 4, !dbg !89, !tbaa !32, !cusan_instrumented !13
  %41 = fmul contract float %38, %40, !dbg !90
  %42 = fsub contract float %34, %41, !dbg !91
  %43 = getelementptr inbounds float, ptr %2, i64 %36, !dbg !92
  %cusan_origPtrInt35 = ptrtoint ptr %2 to i64, !dbg !92
  %cusan_gepPtrInt36 = ptrtoint ptr %43 to i64, !dbg !92
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !92
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !92
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !92
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !92
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !92
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !92
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !92
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !92
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !92
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !92
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !92
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !92
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !92
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !92
  %cusan_ptrInt128 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !92
  %cusan_isInvalidPtr129 = icmp uge i64 %cusan_ptrInt128, -9223372036854775808, !dbg !92
  %cusan_rawPtrInt130 = and i64 %cusan_ptrInt128, -1152640029630136321, !dbg !92
  %cusan_rawPtr131 = inttoptr i64 %cusan_rawPtrInt130 to ptr, !dbg !92
  %cusan_isLocalShifted132 = lshr i64 %cusan_ptrInt128, 48, !dbg !92
  %cusan_isLocal133 = and i64 %cusan_isLocalShifted132, 1, !dbg !92
  %cusan_dynOff134 = mul i64 %cusan_isLocal133, 8, !dbg !92
  %cusan_dynOff135 = add i64 %cusan_dynOff134, 41, !dbg !92
  %cusan_ptrEpoch136 = lshr i64 %cusan_ptrInt128, 54, !dbg !92
  %cusan_ptrEpochCast137 = trunc i64 %cusan_ptrEpoch136 to i8, !dbg !92
  %cusan_isEpochInvalid138 = icmp ugt i8 %cusan_ptrEpochCast137, %cusan_epochRem, !dbg !92
  %cusan_isLocali1139 = trunc i64 %cusan_isLocal133 to i1, !dbg !92
  %cusan_isEpochInvalidOrPtr140 = and i1 %cusan_isEpochInvalid138, %cusan_isLocali1139, !dbg !92
  %cusan_tagPart141 = lshr i64 %cusan_ptrInt128, %cusan_dynOff135, !dbg !92
  %cusan_tag142 = and i64 %cusan_tagPart141, 63, !dbg !92
  %cusan_alignMask143 = shl i64 8, %cusan_tag142, !dbg !92
  %cusan_alignMask144 = sub i64 %cusan_alignMask143, 1, !dbg !92
  %cusan_alignMask145 = xor i64 %cusan_alignMask144, -1, !dbg !92
  %cusan_alignedPtrInt146 = and i64 %cusan_rawPtrInt130, %cusan_alignMask145, !dbg !92
  %cusan_alignedPtr147 = inttoptr i64 %cusan_alignedPtrInt146 to ptr, !dbg !92
  %cusan_exactSize148 = load i64, ptr %cusan_alignedPtr147, align 8, !dbg !92
  %cusan_bound149 = add i64 %cusan_rawPtrInt130, 4, !dbg !92
  %cusan_sizeBound150 = add i64 %cusan_alignedPtrInt146, %cusan_exactSize148, !dbg !92
  %cusan_isInvalid151 = icmp ugt i64 %cusan_bound149, %cusan_sizeBound150, !dbg !92
  %cusan_accessOff152 = sub i64 %cusan_rawPtrInt130, %cusan_alignedPtrInt146, !dbg !92
  %cusan_isInvalidLeft153 = icmp slt i64 %cusan_accessOff152, 8, !dbg !92
  %cusan_isInvalid154 = or i1 %cusan_isInvalid151, %cusan_isInvalidLeft153, !dbg !92
  %cusan_isInvalidFinal155 = or i1 %cusan_isInvalid154, %cusan_isInvalidPtr129, !dbg !92
  %cusan_isInvalidOrEpoch156 = or i1 %cusan_isInvalidFinal155, %cusan_isEpochInvalidOrPtr140, !dbg !92
  br i1 %cusan_isInvalidOrEpoch156, label %cusan_warn157, label %mem.cont158, !dbg !92, !prof !18

mem.cont158:                                      ; preds = %cusan_warn157, %mem.cont127
  %44 = load float, ptr %cusan_rawPtr131, align 4, !dbg !92, !tbaa !32, !cusan_instrumented !13
  %45 = fdiv contract float %42, %44, !dbg !93
  %cusan_ptrInt159 = ptrtoint ptr %cusan_newGEP to i64, !dbg !94
  %cusan_isInvalidPtr160 = icmp uge i64 %cusan_ptrInt159, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt161 = and i64 %cusan_ptrInt159, -1152640029630136321, !dbg !94
  %cusan_rawPtr162 = inttoptr i64 %cusan_rawPtrInt161 to ptr, !dbg !94
  %cusan_isLocalShifted163 = lshr i64 %cusan_ptrInt159, 48, !dbg !94
  %cusan_isLocal164 = and i64 %cusan_isLocalShifted163, 1, !dbg !94
  %cusan_dynOff165 = mul i64 %cusan_isLocal164, 8, !dbg !94
  %cusan_dynOff166 = add i64 %cusan_dynOff165, 41, !dbg !94
  %cusan_ptrEpoch167 = lshr i64 %cusan_ptrInt159, 54, !dbg !94
  %cusan_ptrEpochCast168 = trunc i64 %cusan_ptrEpoch167 to i8, !dbg !94
  %cusan_isEpochInvalid169 = icmp ugt i8 %cusan_ptrEpochCast168, %cusan_epochRem, !dbg !94
  %cusan_isLocali1170 = trunc i64 %cusan_isLocal164 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr171 = and i1 %cusan_isEpochInvalid169, %cusan_isLocali1170, !dbg !94
  %cusan_tagPart172 = lshr i64 %cusan_ptrInt159, %cusan_dynOff166, !dbg !94
  %cusan_tag173 = and i64 %cusan_tagPart172, 63, !dbg !94
  %cusan_alignMask174 = shl i64 8, %cusan_tag173, !dbg !94
  %cusan_alignMask175 = sub i64 %cusan_alignMask174, 1, !dbg !94
  %cusan_alignMask176 = xor i64 %cusan_alignMask175, -1, !dbg !94
  %cusan_alignedPtrInt177 = and i64 %cusan_rawPtrInt161, %cusan_alignMask176, !dbg !94
  %cusan_alignedPtr178 = inttoptr i64 %cusan_alignedPtrInt177 to ptr, !dbg !94
  %cusan_exactSize179 = load i64, ptr %cusan_alignedPtr178, align 8, !dbg !94
  %cusan_bound180 = add i64 %cusan_rawPtrInt161, 4, !dbg !94
  %cusan_sizeBound181 = add i64 %cusan_alignedPtrInt177, %cusan_exactSize179, !dbg !94
  %cusan_isInvalid182 = icmp ugt i64 %cusan_bound180, %cusan_sizeBound181, !dbg !94
  %cusan_accessOff183 = sub i64 %cusan_rawPtrInt161, %cusan_alignedPtrInt177, !dbg !94
  %cusan_isInvalidLeft184 = icmp slt i64 %cusan_accessOff183, 8, !dbg !94
  %cusan_isInvalid185 = or i1 %cusan_isInvalid182, %cusan_isInvalidLeft184, !dbg !94
  %cusan_isInvalidFinal186 = or i1 %cusan_isInvalid185, %cusan_isInvalidPtr160, !dbg !94
  %cusan_isInvalidOrEpoch187 = or i1 %cusan_isInvalidFinal186, %cusan_isEpochInvalidOrPtr171, !dbg !94
  br i1 %cusan_isInvalidOrEpoch187, label %cusan_warn188, label %mem.cont189, !dbg !94, !prof !18

mem.cont189:                                      ; preds = %cusan_warn188, %mem.cont158
  store float %45, ptr %cusan_rawPtr162, align 4, !dbg !94, !tbaa !32, !cusan_instrumented !13
  %46 = add nuw nsw i32 %29, 1, !dbg !95
  %47 = icmp eq i32 %29, %27, !dbg !96
  br i1 %47, label %.loopexit.loopexit, label %28, !dbg !84, !llvm.loop !97

.loopexit.loopexit:                               ; preds = %mem.cont189
  br label %.loopexit, !dbg !99

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont
  ret void, !dbg !99

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !75, !cusan_instrumented !13
  br label %mem.cont, !dbg !75

cusan_warn64:                                     ; preds = %28
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !13
  br label %mem.cont65, !dbg !86

cusan_warn95:                                     ; preds = %mem.cont65
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !13
  br label %mem.cont96, !dbg !88

cusan_warn126:                                    ; preds = %mem.cont96
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !13
  br label %mem.cont127, !dbg !89

cusan_warn157:                                    ; preds = %mem.cont127
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !13
  br label %mem.cont158, !dbg !92

cusan_warn188:                                    ; preds = %mem.cont158
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !13
  br label %mem.cont189, !dbg !94
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel4iPfS_S_i(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2, ptr noundef captures(none) %3, i32 noundef %4) local_unnamed_addr #1 !dbg !100 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !101
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !101
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !101
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !101
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !101
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !101
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !101
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !101
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !101
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !101
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !101
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !101
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !101
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !101
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !101
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !101
  %8 = add i32 %7, %6, !dbg !101
  %9 = add i32 %cusan_tid_x, %8, !dbg !101
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !101
  %11 = mul i32 %cusan_blk_z, %10, !dbg !101
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !101
  %13 = add i32 %12, %11, !dbg !101
  %14 = add i32 %cusan_blk_x, %13, !dbg !101
  %15 = mul i32 %14, %blockSize, !dbg !101
  %16 = add i32 %9, %15, !dbg !101
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !101
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !101
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !101
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !101
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !101
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !101
  %17 = add i64 %cusan_lowerV, 1, !dbg !101
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !101
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !101
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !101
  %cusan_isInvalid66 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !101
  br i1 %cusan_isInvalid66, label %cusan_warn, label %mem.cont, !dbg !101, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !101
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !101
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !101
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !101
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !103
  %20 = mul i32 %18, %19, !dbg !105
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !106
  %22 = add i32 %20, %21, !dbg !108
  %23 = icmp slt i32 %22, %0, !dbg !109
  br i1 %23, label %24, label %49, !dbg !109

24:                                               ; preds = %mem.cont
  %25 = shl nsw i32 %4, 10, !dbg !110
  %26 = add nsw i32 %25, %22, !dbg !111
  %27 = sext i32 %26 to i64, !dbg !112
  %28 = getelementptr inbounds float, ptr %3, i64 %27, !dbg !112
  %cusan_origPtrInt = ptrtoint ptr %3 to i64, !dbg !112
  %cusan_gepPtrInt = ptrtoint ptr %28 to i64, !dbg !112
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !112
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !112
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !112
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !112
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !112
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !112
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !112
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !112
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !112
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !112
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !112
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !112
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !112
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !112
  %cusan_ptrInt = ptrtoint ptr %28 to i64, !dbg !112
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !112
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !112
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !112
  %cusan_isLocalShifted67 = lshr i64 %cusan_ptrInt, 48, !dbg !112
  %cusan_isLocal68 = and i64 %cusan_isLocalShifted67, 1, !dbg !112
  %cusan_dynOff69 = mul i64 %cusan_isLocal68, 8, !dbg !112
  %cusan_dynOff70 = add i64 %cusan_dynOff69, 41, !dbg !112
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !112
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !112
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !112
  %cusan_isLocali1 = trunc i64 %cusan_isLocal68 to i1, !dbg !112
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !112
  %cusan_tagPart71 = lshr i64 %cusan_ptrInt, %cusan_dynOff70, !dbg !112
  %cusan_tag72 = and i64 %cusan_tagPart71, 63, !dbg !112
  %cusan_alignMask = shl i64 8, %cusan_tag72, !dbg !112
  %cusan_alignMask73 = sub i64 %cusan_alignMask, 1, !dbg !112
  %cusan_alignMask74 = xor i64 %cusan_alignMask73, -1, !dbg !112
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask74, !dbg !112
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !112
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !112
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !112
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !112
  %cusan_isInvalid75 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !112
  %cusan_accessOff76 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !112
  %cusan_isInvalidLeft77 = icmp slt i64 %cusan_accessOff76, 8, !dbg !112
  %cusan_isInvalid78 = or i1 %cusan_isInvalid75, %cusan_isInvalidLeft77, !dbg !112
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid78, %cusan_isInvalidPtr, !dbg !112
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !112
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn79, label %mem.cont80, !dbg !112, !prof !18

mem.cont80:                                       ; preds = %cusan_warn79, %24
  %29 = load float, ptr %cusan_rawPtr, align 4, !dbg !112, !tbaa !32, !cusan_instrumented !13
  %30 = add i32 %22, -1024, !dbg !113
  %31 = add i32 %30, %25, !dbg !114
  %32 = sext i32 %31 to i64, !dbg !115
  %33 = getelementptr inbounds float, ptr %3, i64 %32, !dbg !115
  %cusan_origPtrInt2 = ptrtoint ptr %3 to i64, !dbg !115
  %cusan_gepPtrInt3 = ptrtoint ptr %33 to i64, !dbg !115
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !115
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !115
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !115
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !115
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !115
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !115
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !115
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !115
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !115
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !115
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !115
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !115
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !115
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !115
  %cusan_ptrInt81 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !115
  %cusan_isInvalidPtr82 = icmp uge i64 %cusan_ptrInt81, -9223372036854775808, !dbg !115
  %cusan_rawPtrInt83 = and i64 %cusan_ptrInt81, -1152640029630136321, !dbg !115
  %cusan_rawPtr84 = inttoptr i64 %cusan_rawPtrInt83 to ptr, !dbg !115
  %cusan_isLocalShifted85 = lshr i64 %cusan_ptrInt81, 48, !dbg !115
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !115
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !115
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !115
  %cusan_ptrEpoch89 = lshr i64 %cusan_ptrInt81, 54, !dbg !115
  %cusan_ptrEpochCast90 = trunc i64 %cusan_ptrEpoch89 to i8, !dbg !115
  %cusan_isEpochInvalid91 = icmp ugt i8 %cusan_ptrEpochCast90, %cusan_epochRem, !dbg !115
  %cusan_isLocali192 = trunc i64 %cusan_isLocal86 to i1, !dbg !115
  %cusan_isEpochInvalidOrPtr93 = and i1 %cusan_isEpochInvalid91, %cusan_isLocali192, !dbg !115
  %cusan_tagPart94 = lshr i64 %cusan_ptrInt81, %cusan_dynOff88, !dbg !115
  %cusan_tag95 = and i64 %cusan_tagPart94, 63, !dbg !115
  %cusan_alignMask96 = shl i64 8, %cusan_tag95, !dbg !115
  %cusan_alignMask97 = sub i64 %cusan_alignMask96, 1, !dbg !115
  %cusan_alignMask98 = xor i64 %cusan_alignMask97, -1, !dbg !115
  %cusan_alignedPtrInt99 = and i64 %cusan_rawPtrInt83, %cusan_alignMask98, !dbg !115
  %cusan_alignedPtr100 = inttoptr i64 %cusan_alignedPtrInt99 to ptr, !dbg !115
  %cusan_exactSize101 = load i64, ptr %cusan_alignedPtr100, align 8, !dbg !115
  %cusan_bound102 = add i64 %cusan_rawPtrInt83, 4, !dbg !115
  %cusan_sizeBound103 = add i64 %cusan_alignedPtrInt99, %cusan_exactSize101, !dbg !115
  %cusan_isInvalid104 = icmp ugt i64 %cusan_bound102, %cusan_sizeBound103, !dbg !115
  %cusan_accessOff105 = sub i64 %cusan_rawPtrInt83, %cusan_alignedPtrInt99, !dbg !115
  %cusan_isInvalidLeft106 = icmp slt i64 %cusan_accessOff105, 8, !dbg !115
  %cusan_isInvalid107 = or i1 %cusan_isInvalid104, %cusan_isInvalidLeft106, !dbg !115
  %cusan_isInvalidFinal108 = or i1 %cusan_isInvalid107, %cusan_isInvalidPtr82, !dbg !115
  %cusan_isInvalidOrEpoch109 = or i1 %cusan_isInvalidFinal108, %cusan_isEpochInvalidOrPtr93, !dbg !115
  br i1 %cusan_isInvalidOrEpoch109, label %cusan_warn110, label %mem.cont111, !dbg !115, !prof !18

mem.cont111:                                      ; preds = %cusan_warn110, %mem.cont80
  %34 = load float, ptr %cusan_rawPtr84, align 4, !dbg !115, !tbaa !32, !cusan_instrumented !13
  %35 = getelementptr inbounds float, ptr %1, i64 %27, !dbg !116
  %cusan_origPtrInt18 = ptrtoint ptr %1 to i64, !dbg !116
  %cusan_gepPtrInt19 = ptrtoint ptr %35 to i64, !dbg !116
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !116
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !116
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !116
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !116
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !116
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !116
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !116
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !116
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !116
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !116
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !116
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !116
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !116
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !116
  %cusan_ptrInt112 = ptrtoint ptr %35 to i64, !dbg !116
  %cusan_isInvalidPtr113 = icmp uge i64 %cusan_ptrInt112, -9223372036854775808, !dbg !116
  %cusan_rawPtrInt114 = and i64 %cusan_ptrInt112, -1152640029630136321, !dbg !116
  %cusan_rawPtr115 = inttoptr i64 %cusan_rawPtrInt114 to ptr, !dbg !116
  %cusan_isLocalShifted116 = lshr i64 %cusan_ptrInt112, 48, !dbg !116
  %cusan_isLocal117 = and i64 %cusan_isLocalShifted116, 1, !dbg !116
  %cusan_dynOff118 = mul i64 %cusan_isLocal117, 8, !dbg !116
  %cusan_dynOff119 = add i64 %cusan_dynOff118, 41, !dbg !116
  %cusan_ptrEpoch120 = lshr i64 %cusan_ptrInt112, 54, !dbg !116
  %cusan_ptrEpochCast121 = trunc i64 %cusan_ptrEpoch120 to i8, !dbg !116
  %cusan_isEpochInvalid122 = icmp ugt i8 %cusan_ptrEpochCast121, %cusan_epochRem, !dbg !116
  %cusan_isLocali1123 = trunc i64 %cusan_isLocal117 to i1, !dbg !116
  %cusan_isEpochInvalidOrPtr124 = and i1 %cusan_isEpochInvalid122, %cusan_isLocali1123, !dbg !116
  %cusan_tagPart125 = lshr i64 %cusan_ptrInt112, %cusan_dynOff119, !dbg !116
  %cusan_tag126 = and i64 %cusan_tagPart125, 63, !dbg !116
  %cusan_alignMask127 = shl i64 8, %cusan_tag126, !dbg !116
  %cusan_alignMask128 = sub i64 %cusan_alignMask127, 1, !dbg !116
  %cusan_alignMask129 = xor i64 %cusan_alignMask128, -1, !dbg !116
  %cusan_alignedPtrInt130 = and i64 %cusan_rawPtrInt114, %cusan_alignMask129, !dbg !116
  %cusan_alignedPtr131 = inttoptr i64 %cusan_alignedPtrInt130 to ptr, !dbg !116
  %cusan_exactSize132 = load i64, ptr %cusan_alignedPtr131, align 8, !dbg !116
  %cusan_bound133 = add i64 %cusan_rawPtrInt114, 4, !dbg !116
  %cusan_sizeBound134 = add i64 %cusan_alignedPtrInt130, %cusan_exactSize132, !dbg !116
  %cusan_isInvalid135 = icmp ugt i64 %cusan_bound133, %cusan_sizeBound134, !dbg !116
  %cusan_accessOff136 = sub i64 %cusan_rawPtrInt114, %cusan_alignedPtrInt130, !dbg !116
  %cusan_isInvalidLeft137 = icmp slt i64 %cusan_accessOff136, 8, !dbg !116
  %cusan_isInvalid138 = or i1 %cusan_isInvalid135, %cusan_isInvalidLeft137, !dbg !116
  %cusan_isInvalidFinal139 = or i1 %cusan_isInvalid138, %cusan_isInvalidPtr113, !dbg !116
  %cusan_isInvalidOrEpoch140 = or i1 %cusan_isInvalidFinal139, %cusan_isEpochInvalidOrPtr124, !dbg !116
  br i1 %cusan_isInvalidOrEpoch140, label %cusan_warn141, label %mem.cont142, !dbg !116, !prof !18

mem.cont142:                                      ; preds = %cusan_warn141, %mem.cont111
  %36 = load float, ptr %cusan_rawPtr115, align 4, !dbg !116, !tbaa !32, !cusan_instrumented !13
  %37 = fmul contract float %34, %36, !dbg !117
  %38 = getelementptr inbounds float, ptr %2, i64 %32, !dbg !118
  %cusan_origPtrInt34 = ptrtoint ptr %2 to i64, !dbg !118
  %cusan_gepPtrInt35 = ptrtoint ptr %38 to i64, !dbg !118
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !118
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !118
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !118
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !118
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !118
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !118
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !118
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !118
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !118
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !118
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !118
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !118
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !118
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !118
  %cusan_ptrInt143 = ptrtoint ptr %38 to i64, !dbg !118
  %cusan_isInvalidPtr144 = icmp uge i64 %cusan_ptrInt143, -9223372036854775808, !dbg !118
  %cusan_rawPtrInt145 = and i64 %cusan_ptrInt143, -1152640029630136321, !dbg !118
  %cusan_rawPtr146 = inttoptr i64 %cusan_rawPtrInt145 to ptr, !dbg !118
  %cusan_isLocalShifted147 = lshr i64 %cusan_ptrInt143, 48, !dbg !118
  %cusan_isLocal148 = and i64 %cusan_isLocalShifted147, 1, !dbg !118
  %cusan_dynOff149 = mul i64 %cusan_isLocal148, 8, !dbg !118
  %cusan_dynOff150 = add i64 %cusan_dynOff149, 41, !dbg !118
  %cusan_ptrEpoch151 = lshr i64 %cusan_ptrInt143, 54, !dbg !118
  %cusan_ptrEpochCast152 = trunc i64 %cusan_ptrEpoch151 to i8, !dbg !118
  %cusan_isEpochInvalid153 = icmp ugt i8 %cusan_ptrEpochCast152, %cusan_epochRem, !dbg !118
  %cusan_isLocali1154 = trunc i64 %cusan_isLocal148 to i1, !dbg !118
  %cusan_isEpochInvalidOrPtr155 = and i1 %cusan_isEpochInvalid153, %cusan_isLocali1154, !dbg !118
  %cusan_tagPart156 = lshr i64 %cusan_ptrInt143, %cusan_dynOff150, !dbg !118
  %cusan_tag157 = and i64 %cusan_tagPart156, 63, !dbg !118
  %cusan_alignMask158 = shl i64 8, %cusan_tag157, !dbg !118
  %cusan_alignMask159 = sub i64 %cusan_alignMask158, 1, !dbg !118
  %cusan_alignMask160 = xor i64 %cusan_alignMask159, -1, !dbg !118
  %cusan_alignedPtrInt161 = and i64 %cusan_rawPtrInt145, %cusan_alignMask160, !dbg !118
  %cusan_alignedPtr162 = inttoptr i64 %cusan_alignedPtrInt161 to ptr, !dbg !118
  %cusan_exactSize163 = load i64, ptr %cusan_alignedPtr162, align 8, !dbg !118
  %cusan_bound164 = add i64 %cusan_rawPtrInt145, 4, !dbg !118
  %cusan_sizeBound165 = add i64 %cusan_alignedPtrInt161, %cusan_exactSize163, !dbg !118
  %cusan_isInvalid166 = icmp ugt i64 %cusan_bound164, %cusan_sizeBound165, !dbg !118
  %cusan_accessOff167 = sub i64 %cusan_rawPtrInt145, %cusan_alignedPtrInt161, !dbg !118
  %cusan_isInvalidLeft168 = icmp slt i64 %cusan_accessOff167, 8, !dbg !118
  %cusan_isInvalid169 = or i1 %cusan_isInvalid166, %cusan_isInvalidLeft168, !dbg !118
  %cusan_isInvalidFinal170 = or i1 %cusan_isInvalid169, %cusan_isInvalidPtr144, !dbg !118
  %cusan_isInvalidOrEpoch171 = or i1 %cusan_isInvalidFinal170, %cusan_isEpochInvalidOrPtr155, !dbg !118
  br i1 %cusan_isInvalidOrEpoch171, label %cusan_warn172, label %mem.cont173, !dbg !118, !prof !18

mem.cont173:                                      ; preds = %cusan_warn172, %mem.cont142
  %39 = load float, ptr %cusan_rawPtr146, align 4, !dbg !118, !tbaa !32, !cusan_instrumented !13
  %40 = fdiv contract float %37, %39, !dbg !119
  %41 = fsub contract float %29, %40, !dbg !120
  %cusan_ptrInt174 = ptrtoint ptr %cusan_newGEP to i64, !dbg !121
  %cusan_isInvalidPtr175 = icmp uge i64 %cusan_ptrInt174, -9223372036854775808, !dbg !121
  %cusan_rawPtrInt176 = and i64 %cusan_ptrInt174, -1152640029630136321, !dbg !121
  %cusan_rawPtr177 = inttoptr i64 %cusan_rawPtrInt176 to ptr, !dbg !121
  %cusan_isLocalShifted178 = lshr i64 %cusan_ptrInt174, 48, !dbg !121
  %cusan_isLocal179 = and i64 %cusan_isLocalShifted178, 1, !dbg !121
  %cusan_dynOff180 = mul i64 %cusan_isLocal179, 8, !dbg !121
  %cusan_dynOff181 = add i64 %cusan_dynOff180, 41, !dbg !121
  %cusan_ptrEpoch182 = lshr i64 %cusan_ptrInt174, 54, !dbg !121
  %cusan_ptrEpochCast183 = trunc i64 %cusan_ptrEpoch182 to i8, !dbg !121
  %cusan_isEpochInvalid184 = icmp ugt i8 %cusan_ptrEpochCast183, %cusan_epochRem, !dbg !121
  %cusan_isLocali1185 = trunc i64 %cusan_isLocal179 to i1, !dbg !121
  %cusan_isEpochInvalidOrPtr186 = and i1 %cusan_isEpochInvalid184, %cusan_isLocali1185, !dbg !121
  %cusan_tagPart187 = lshr i64 %cusan_ptrInt174, %cusan_dynOff181, !dbg !121
  %cusan_tag188 = and i64 %cusan_tagPart187, 63, !dbg !121
  %cusan_alignMask189 = shl i64 8, %cusan_tag188, !dbg !121
  %cusan_alignMask190 = sub i64 %cusan_alignMask189, 1, !dbg !121
  %cusan_alignMask191 = xor i64 %cusan_alignMask190, -1, !dbg !121
  %cusan_alignedPtrInt192 = and i64 %cusan_rawPtrInt176, %cusan_alignMask191, !dbg !121
  %cusan_alignedPtr193 = inttoptr i64 %cusan_alignedPtrInt192 to ptr, !dbg !121
  %cusan_exactSize194 = load i64, ptr %cusan_alignedPtr193, align 8, !dbg !121
  %cusan_bound195 = add i64 %cusan_rawPtrInt176, 4, !dbg !121
  %cusan_sizeBound196 = add i64 %cusan_alignedPtrInt192, %cusan_exactSize194, !dbg !121
  %cusan_isInvalid197 = icmp ugt i64 %cusan_bound195, %cusan_sizeBound196, !dbg !121
  %cusan_accessOff198 = sub i64 %cusan_rawPtrInt176, %cusan_alignedPtrInt192, !dbg !121
  %cusan_isInvalidLeft199 = icmp slt i64 %cusan_accessOff198, 8, !dbg !121
  %cusan_isInvalid200 = or i1 %cusan_isInvalid197, %cusan_isInvalidLeft199, !dbg !121
  %cusan_isInvalidFinal201 = or i1 %cusan_isInvalid200, %cusan_isInvalidPtr175, !dbg !121
  %cusan_isInvalidOrEpoch202 = or i1 %cusan_isInvalidFinal201, %cusan_isEpochInvalidOrPtr186, !dbg !121
  br i1 %cusan_isInvalidOrEpoch202, label %cusan_warn203, label %mem.cont204, !dbg !121, !prof !18

mem.cont204:                                      ; preds = %cusan_warn203, %mem.cont173
  store float %41, ptr %cusan_rawPtr177, align 4, !dbg !121, !tbaa !32, !cusan_instrumented !13
  %42 = getelementptr inbounds float, ptr %2, i64 %27, !dbg !122
  %cusan_origPtrInt50 = ptrtoint ptr %2 to i64, !dbg !122
  %cusan_gepPtrInt51 = ptrtoint ptr %42 to i64, !dbg !122
  %cusan_isLocalShifted52 = lshr i64 %cusan_origPtrInt50, 48, !dbg !122
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !122
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !122
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !122
  %cusan_tagPart56 = lshr i64 %cusan_origPtrInt50, %cusan_dynOff55, !dbg !122
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !122
  %cusan_shiftBaseSize58 = add i64 %cusan_tag57, 3, !dbg !122
  %cusan_leastBits59 = xor i64 %cusan_origPtrInt50, %cusan_gepPtrInt51, !dbg !122
  %cusan_isInvalid60 = lshr i64 %cusan_leastBits59, %cusan_shiftBaseSize58, !dbg !122
  %cusan_isInvalidCmp61 = icmp ugt i64 %cusan_isInvalid60, 0, !dbg !122
  %cusan_isInvalidZExt62 = zext i1 %cusan_isInvalidCmp61 to i64, !dbg !122
  %cusan_isInvalidShifted63 = shl i64 %cusan_isInvalidZExt62, 63, !dbg !122
  %cusan_newGEPInt64 = or i64 %cusan_gepPtrInt51, %cusan_isInvalidShifted63, !dbg !122
  %cusan_newGEP65 = inttoptr i64 %cusan_newGEPInt64 to ptr, !dbg !122
  %cusan_ptrInt205 = ptrtoint ptr %42 to i64, !dbg !122
  %cusan_isInvalidPtr206 = icmp uge i64 %cusan_ptrInt205, -9223372036854775808, !dbg !122
  %cusan_rawPtrInt207 = and i64 %cusan_ptrInt205, -1152640029630136321, !dbg !122
  %cusan_rawPtr208 = inttoptr i64 %cusan_rawPtrInt207 to ptr, !dbg !122
  %cusan_isLocalShifted209 = lshr i64 %cusan_ptrInt205, 48, !dbg !122
  %cusan_isLocal210 = and i64 %cusan_isLocalShifted209, 1, !dbg !122
  %cusan_dynOff211 = mul i64 %cusan_isLocal210, 8, !dbg !122
  %cusan_dynOff212 = add i64 %cusan_dynOff211, 41, !dbg !122
  %cusan_ptrEpoch213 = lshr i64 %cusan_ptrInt205, 54, !dbg !122
  %cusan_ptrEpochCast214 = trunc i64 %cusan_ptrEpoch213 to i8, !dbg !122
  %cusan_isEpochInvalid215 = icmp ugt i8 %cusan_ptrEpochCast214, %cusan_epochRem, !dbg !122
  %cusan_isLocali1216 = trunc i64 %cusan_isLocal210 to i1, !dbg !122
  %cusan_isEpochInvalidOrPtr217 = and i1 %cusan_isEpochInvalid215, %cusan_isLocali1216, !dbg !122
  %cusan_tagPart218 = lshr i64 %cusan_ptrInt205, %cusan_dynOff212, !dbg !122
  %cusan_tag219 = and i64 %cusan_tagPart218, 63, !dbg !122
  %cusan_alignMask220 = shl i64 8, %cusan_tag219, !dbg !122
  %cusan_alignMask221 = sub i64 %cusan_alignMask220, 1, !dbg !122
  %cusan_alignMask222 = xor i64 %cusan_alignMask221, -1, !dbg !122
  %cusan_alignedPtrInt223 = and i64 %cusan_rawPtrInt207, %cusan_alignMask222, !dbg !122
  %cusan_alignedPtr224 = inttoptr i64 %cusan_alignedPtrInt223 to ptr, !dbg !122
  %cusan_exactSize225 = load i64, ptr %cusan_alignedPtr224, align 8, !dbg !122
  %cusan_bound226 = add i64 %cusan_rawPtrInt207, 4, !dbg !122
  %cusan_sizeBound227 = add i64 %cusan_alignedPtrInt223, %cusan_exactSize225, !dbg !122
  %cusan_isInvalid228 = icmp ugt i64 %cusan_bound226, %cusan_sizeBound227, !dbg !122
  %cusan_accessOff229 = sub i64 %cusan_rawPtrInt207, %cusan_alignedPtrInt223, !dbg !122
  %cusan_isInvalidLeft230 = icmp slt i64 %cusan_accessOff229, 8, !dbg !122
  %cusan_isInvalid231 = or i1 %cusan_isInvalid228, %cusan_isInvalidLeft230, !dbg !122
  %cusan_isInvalidFinal232 = or i1 %cusan_isInvalid231, %cusan_isInvalidPtr206, !dbg !122
  %cusan_isInvalidOrEpoch233 = or i1 %cusan_isInvalidFinal232, %cusan_isEpochInvalidOrPtr217, !dbg !122
  br i1 %cusan_isInvalidOrEpoch233, label %cusan_warn234, label %mem.cont235, !dbg !122, !prof !18

mem.cont235:                                      ; preds = %cusan_warn234, %mem.cont204
  %43 = load float, ptr %cusan_rawPtr208, align 4, !dbg !122, !tbaa !32, !cusan_instrumented !13
  %cusan_ptrInt236 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !123
  %cusan_isInvalidPtr237 = icmp uge i64 %cusan_ptrInt236, -9223372036854775808, !dbg !123
  %cusan_rawPtrInt238 = and i64 %cusan_ptrInt236, -1152640029630136321, !dbg !123
  %cusan_rawPtr239 = inttoptr i64 %cusan_rawPtrInt238 to ptr, !dbg !123
  %cusan_isLocalShifted240 = lshr i64 %cusan_ptrInt236, 48, !dbg !123
  %cusan_isLocal241 = and i64 %cusan_isLocalShifted240, 1, !dbg !123
  %cusan_dynOff242 = mul i64 %cusan_isLocal241, 8, !dbg !123
  %cusan_dynOff243 = add i64 %cusan_dynOff242, 41, !dbg !123
  %cusan_ptrEpoch244 = lshr i64 %cusan_ptrInt236, 54, !dbg !123
  %cusan_ptrEpochCast245 = trunc i64 %cusan_ptrEpoch244 to i8, !dbg !123
  %cusan_isEpochInvalid246 = icmp ugt i8 %cusan_ptrEpochCast245, %cusan_epochRem, !dbg !123
  %cusan_isLocali1247 = trunc i64 %cusan_isLocal241 to i1, !dbg !123
  %cusan_isEpochInvalidOrPtr248 = and i1 %cusan_isEpochInvalid246, %cusan_isLocali1247, !dbg !123
  %cusan_tagPart249 = lshr i64 %cusan_ptrInt236, %cusan_dynOff243, !dbg !123
  %cusan_tag250 = and i64 %cusan_tagPart249, 63, !dbg !123
  %cusan_alignMask251 = shl i64 8, %cusan_tag250, !dbg !123
  %cusan_alignMask252 = sub i64 %cusan_alignMask251, 1, !dbg !123
  %cusan_alignMask253 = xor i64 %cusan_alignMask252, -1, !dbg !123
  %cusan_alignedPtrInt254 = and i64 %cusan_rawPtrInt238, %cusan_alignMask253, !dbg !123
  %cusan_alignedPtr255 = inttoptr i64 %cusan_alignedPtrInt254 to ptr, !dbg !123
  %cusan_exactSize256 = load i64, ptr %cusan_alignedPtr255, align 8, !dbg !123
  %cusan_bound257 = add i64 %cusan_rawPtrInt238, 4, !dbg !123
  %cusan_sizeBound258 = add i64 %cusan_alignedPtrInt254, %cusan_exactSize256, !dbg !123
  %cusan_isInvalid259 = icmp ugt i64 %cusan_bound257, %cusan_sizeBound258, !dbg !123
  %cusan_accessOff260 = sub i64 %cusan_rawPtrInt238, %cusan_alignedPtrInt254, !dbg !123
  %cusan_isInvalidLeft261 = icmp slt i64 %cusan_accessOff260, 8, !dbg !123
  %cusan_isInvalid262 = or i1 %cusan_isInvalid259, %cusan_isInvalidLeft261, !dbg !123
  %cusan_isInvalidFinal263 = or i1 %cusan_isInvalid262, %cusan_isInvalidPtr237, !dbg !123
  %cusan_isInvalidOrEpoch264 = or i1 %cusan_isInvalidFinal263, %cusan_isEpochInvalidOrPtr248, !dbg !123
  br i1 %cusan_isInvalidOrEpoch264, label %cusan_warn265, label %mem.cont266, !dbg !123, !prof !18

mem.cont266:                                      ; preds = %cusan_warn265, %mem.cont235
  %44 = load float, ptr %cusan_rawPtr239, align 4, !dbg !123, !tbaa !32, !cusan_instrumented !13
  %45 = fmul contract float %44, %44, !dbg !124
  %cusan_ptrInt267 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !125
  %cusan_isInvalidPtr268 = icmp uge i64 %cusan_ptrInt267, -9223372036854775808, !dbg !125
  %cusan_rawPtrInt269 = and i64 %cusan_ptrInt267, -1152640029630136321, !dbg !125
  %cusan_rawPtr270 = inttoptr i64 %cusan_rawPtrInt269 to ptr, !dbg !125
  %cusan_isLocalShifted271 = lshr i64 %cusan_ptrInt267, 48, !dbg !125
  %cusan_isLocal272 = and i64 %cusan_isLocalShifted271, 1, !dbg !125
  %cusan_dynOff273 = mul i64 %cusan_isLocal272, 8, !dbg !125
  %cusan_dynOff274 = add i64 %cusan_dynOff273, 41, !dbg !125
  %cusan_ptrEpoch275 = lshr i64 %cusan_ptrInt267, 54, !dbg !125
  %cusan_ptrEpochCast276 = trunc i64 %cusan_ptrEpoch275 to i8, !dbg !125
  %cusan_isEpochInvalid277 = icmp ugt i8 %cusan_ptrEpochCast276, %cusan_epochRem, !dbg !125
  %cusan_isLocali1278 = trunc i64 %cusan_isLocal272 to i1, !dbg !125
  %cusan_isEpochInvalidOrPtr279 = and i1 %cusan_isEpochInvalid277, %cusan_isLocali1278, !dbg !125
  %cusan_tagPart280 = lshr i64 %cusan_ptrInt267, %cusan_dynOff274, !dbg !125
  %cusan_tag281 = and i64 %cusan_tagPart280, 63, !dbg !125
  %cusan_alignMask282 = shl i64 8, %cusan_tag281, !dbg !125
  %cusan_alignMask283 = sub i64 %cusan_alignMask282, 1, !dbg !125
  %cusan_alignMask284 = xor i64 %cusan_alignMask283, -1, !dbg !125
  %cusan_alignedPtrInt285 = and i64 %cusan_rawPtrInt269, %cusan_alignMask284, !dbg !125
  %cusan_alignedPtr286 = inttoptr i64 %cusan_alignedPtrInt285 to ptr, !dbg !125
  %cusan_exactSize287 = load i64, ptr %cusan_alignedPtr286, align 8, !dbg !125
  %cusan_bound288 = add i64 %cusan_rawPtrInt269, 4, !dbg !125
  %cusan_sizeBound289 = add i64 %cusan_alignedPtrInt285, %cusan_exactSize287, !dbg !125
  %cusan_isInvalid290 = icmp ugt i64 %cusan_bound288, %cusan_sizeBound289, !dbg !125
  %cusan_accessOff291 = sub i64 %cusan_rawPtrInt269, %cusan_alignedPtrInt285, !dbg !125
  %cusan_isInvalidLeft292 = icmp slt i64 %cusan_accessOff291, 8, !dbg !125
  %cusan_isInvalid293 = or i1 %cusan_isInvalid290, %cusan_isInvalidLeft292, !dbg !125
  %cusan_isInvalidFinal294 = or i1 %cusan_isInvalid293, %cusan_isInvalidPtr268, !dbg !125
  %cusan_isInvalidOrEpoch295 = or i1 %cusan_isInvalidFinal294, %cusan_isEpochInvalidOrPtr279, !dbg !125
  br i1 %cusan_isInvalidOrEpoch295, label %cusan_warn296, label %mem.cont297, !dbg !125, !prof !18

mem.cont297:                                      ; preds = %cusan_warn296, %mem.cont266
  %46 = load float, ptr %cusan_rawPtr270, align 4, !dbg !125, !tbaa !32, !cusan_instrumented !13
  %47 = fdiv contract float %45, %46, !dbg !126
  %48 = fsub contract float %43, %47, !dbg !127
  %cusan_ptrInt298 = ptrtoint ptr %cusan_newGEP65 to i64, !dbg !128
  %cusan_isInvalidPtr299 = icmp uge i64 %cusan_ptrInt298, -9223372036854775808, !dbg !128
  %cusan_rawPtrInt300 = and i64 %cusan_ptrInt298, -1152640029630136321, !dbg !128
  %cusan_rawPtr301 = inttoptr i64 %cusan_rawPtrInt300 to ptr, !dbg !128
  %cusan_isLocalShifted302 = lshr i64 %cusan_ptrInt298, 48, !dbg !128
  %cusan_isLocal303 = and i64 %cusan_isLocalShifted302, 1, !dbg !128
  %cusan_dynOff304 = mul i64 %cusan_isLocal303, 8, !dbg !128
  %cusan_dynOff305 = add i64 %cusan_dynOff304, 41, !dbg !128
  %cusan_ptrEpoch306 = lshr i64 %cusan_ptrInt298, 54, !dbg !128
  %cusan_ptrEpochCast307 = trunc i64 %cusan_ptrEpoch306 to i8, !dbg !128
  %cusan_isEpochInvalid308 = icmp ugt i8 %cusan_ptrEpochCast307, %cusan_epochRem, !dbg !128
  %cusan_isLocali1309 = trunc i64 %cusan_isLocal303 to i1, !dbg !128
  %cusan_isEpochInvalidOrPtr310 = and i1 %cusan_isEpochInvalid308, %cusan_isLocali1309, !dbg !128
  %cusan_tagPart311 = lshr i64 %cusan_ptrInt298, %cusan_dynOff305, !dbg !128
  %cusan_tag312 = and i64 %cusan_tagPart311, 63, !dbg !128
  %cusan_alignMask313 = shl i64 8, %cusan_tag312, !dbg !128
  %cusan_alignMask314 = sub i64 %cusan_alignMask313, 1, !dbg !128
  %cusan_alignMask315 = xor i64 %cusan_alignMask314, -1, !dbg !128
  %cusan_alignedPtrInt316 = and i64 %cusan_rawPtrInt300, %cusan_alignMask315, !dbg !128
  %cusan_alignedPtr317 = inttoptr i64 %cusan_alignedPtrInt316 to ptr, !dbg !128
  %cusan_exactSize318 = load i64, ptr %cusan_alignedPtr317, align 8, !dbg !128
  %cusan_bound319 = add i64 %cusan_rawPtrInt300, 4, !dbg !128
  %cusan_sizeBound320 = add i64 %cusan_alignedPtrInt316, %cusan_exactSize318, !dbg !128
  %cusan_isInvalid321 = icmp ugt i64 %cusan_bound319, %cusan_sizeBound320, !dbg !128
  %cusan_accessOff322 = sub i64 %cusan_rawPtrInt300, %cusan_alignedPtrInt316, !dbg !128
  %cusan_isInvalidLeft323 = icmp slt i64 %cusan_accessOff322, 8, !dbg !128
  %cusan_isInvalid324 = or i1 %cusan_isInvalid321, %cusan_isInvalidLeft323, !dbg !128
  %cusan_isInvalidFinal325 = or i1 %cusan_isInvalid324, %cusan_isInvalidPtr299, !dbg !128
  %cusan_isInvalidOrEpoch326 = or i1 %cusan_isInvalidFinal325, %cusan_isEpochInvalidOrPtr310, !dbg !128
  br i1 %cusan_isInvalidOrEpoch326, label %cusan_warn327, label %mem.cont328, !dbg !128, !prof !18

mem.cont328:                                      ; preds = %cusan_warn327, %mem.cont297
  store float %48, ptr %cusan_rawPtr301, align 4, !dbg !128, !tbaa !32, !cusan_instrumented !13
  br label %49, !dbg !129

49:                                               ; preds = %mem.cont328, %mem.cont
  ret void, !dbg !130

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !101, !cusan_instrumented !13
  br label %mem.cont, !dbg !101

cusan_warn79:                                     ; preds = %24
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !13
  br label %mem.cont80, !dbg !112

cusan_warn110:                                    ; preds = %mem.cont80
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !13
  br label %mem.cont111, !dbg !115

cusan_warn141:                                    ; preds = %mem.cont111
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !116, !cusan_instrumented !13
  br label %mem.cont142, !dbg !116

cusan_warn172:                                    ; preds = %mem.cont142
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !118, !cusan_instrumented !13
  br label %mem.cont173, !dbg !118

cusan_warn203:                                    ; preds = %mem.cont173
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !121, !cusan_instrumented !13
  br label %mem.cont204, !dbg !121

cusan_warn234:                                    ; preds = %mem.cont204
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !122, !cusan_instrumented !13
  br label %mem.cont235, !dbg !122

cusan_warn265:                                    ; preds = %mem.cont235
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !123, !cusan_instrumented !13
  br label %mem.cont266, !dbg !123

cusan_warn296:                                    ; preds = %mem.cont266
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !125, !cusan_instrumented !13
  br label %mem.cont297, !dbg !125

cusan_warn327:                                    ; preds = %mem.cont297
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !128, !cusan_instrumented !13
  br label %mem.cont328, !dbg !128
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel5iPfS_S_(i32 noundef %0, ptr noundef readnone captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #1 !dbg !131 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !132
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !132
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !132
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !132
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !132
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !132
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !132
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !132
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !132
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !132
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !132
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !132
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !132
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !132
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !132
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !132
  %7 = add i32 %6, %5, !dbg !132
  %8 = add i32 %cusan_tid_x, %7, !dbg !132
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !132
  %10 = mul i32 %cusan_blk_z, %9, !dbg !132
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !132
  %12 = add i32 %11, %10, !dbg !132
  %13 = add i32 %cusan_blk_x, %12, !dbg !132
  %14 = mul i32 %13, %blockSize, !dbg !132
  %15 = add i32 %8, %14, !dbg !132
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !132
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !132
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !132
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !132
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !132
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !132
  %16 = add i64 %cusan_lowerV, 1, !dbg !132
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !132
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !132
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !132
  %cusan_isInvalid18 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !132
  br i1 %cusan_isInvalid18, label %cusan_warn, label %mem.cont, !dbg !132, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !132
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !132
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !132
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !132
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !134
  %19 = mul i32 %17, %18, !dbg !136
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !137
  %21 = add i32 %19, %20, !dbg !139
  %22 = icmp slt i32 %21, %0, !dbg !140
  br i1 %22, label %23, label %31, !dbg !140

23:                                               ; preds = %mem.cont
  %24 = add nsw i32 %21, 1047552
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds float, ptr %2, i64 %25
  %cusan_origPtrInt = ptrtoint ptr %2 to i64
  %cusan_gepPtrInt = ptrtoint ptr %26 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %27 = getelementptr inbounds float, ptr %3, i64 %25
  %cusan_origPtrInt2 = ptrtoint ptr %3 to i64, !dbg !141
  %cusan_gepPtrInt3 = ptrtoint ptr %27 to i64, !dbg !141
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !141
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !141
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !141
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !141
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !141
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !141
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !141
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !141
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !141
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !141
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !141
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !141
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !141
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !141
  %cusan_ptrInt = ptrtoint ptr %27 to i64, !dbg !141
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !141
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !141
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !141
  %cusan_isLocalShifted19 = lshr i64 %cusan_ptrInt, 48, !dbg !141
  %cusan_isLocal20 = and i64 %cusan_isLocalShifted19, 1, !dbg !141
  %cusan_dynOff21 = mul i64 %cusan_isLocal20, 8, !dbg !141
  %cusan_dynOff22 = add i64 %cusan_dynOff21, 41, !dbg !141
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !141
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !141
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !141
  %cusan_isLocali1 = trunc i64 %cusan_isLocal20 to i1, !dbg !141
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !141
  %cusan_tagPart23 = lshr i64 %cusan_ptrInt, %cusan_dynOff22, !dbg !141
  %cusan_tag24 = and i64 %cusan_tagPart23, 63, !dbg !141
  %cusan_alignMask = shl i64 8, %cusan_tag24, !dbg !141
  %cusan_alignMask25 = sub i64 %cusan_alignMask, 1, !dbg !141
  %cusan_alignMask26 = xor i64 %cusan_alignMask25, -1, !dbg !141
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask26, !dbg !141
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !141
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !141
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !141
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !141
  %cusan_isInvalid27 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !141
  %cusan_accessOff28 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !141
  %cusan_isInvalidLeft29 = icmp slt i64 %cusan_accessOff28, 8, !dbg !141
  %cusan_isInvalid30 = or i1 %cusan_isInvalid27, %cusan_isInvalidLeft29, !dbg !141
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid30, %cusan_isInvalidPtr, !dbg !141
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !141
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn31, label %mem.cont32, !dbg !141, !prof !18

mem.cont32:                                       ; preds = %cusan_warn31, %23
  %28 = load float, ptr %cusan_rawPtr, align 4, !dbg !141, !tbaa !32, !cusan_instrumented !13
  %cusan_ptrInt33 = ptrtoint ptr %cusan_newGEP to i64, !dbg !142
  %cusan_isInvalidPtr34 = icmp uge i64 %cusan_ptrInt33, -9223372036854775808, !dbg !142
  %cusan_rawPtrInt35 = and i64 %cusan_ptrInt33, -1152640029630136321, !dbg !142
  %cusan_rawPtr36 = inttoptr i64 %cusan_rawPtrInt35 to ptr, !dbg !142
  %cusan_isLocalShifted37 = lshr i64 %cusan_ptrInt33, 48, !dbg !142
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !142
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !142
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !142
  %cusan_ptrEpoch41 = lshr i64 %cusan_ptrInt33, 54, !dbg !142
  %cusan_ptrEpochCast42 = trunc i64 %cusan_ptrEpoch41 to i8, !dbg !142
  %cusan_isEpochInvalid43 = icmp ugt i8 %cusan_ptrEpochCast42, %cusan_epochRem, !dbg !142
  %cusan_isLocali144 = trunc i64 %cusan_isLocal38 to i1, !dbg !142
  %cusan_isEpochInvalidOrPtr45 = and i1 %cusan_isEpochInvalid43, %cusan_isLocali144, !dbg !142
  %cusan_tagPart46 = lshr i64 %cusan_ptrInt33, %cusan_dynOff40, !dbg !142
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !142
  %cusan_alignMask48 = shl i64 8, %cusan_tag47, !dbg !142
  %cusan_alignMask49 = sub i64 %cusan_alignMask48, 1, !dbg !142
  %cusan_alignMask50 = xor i64 %cusan_alignMask49, -1, !dbg !142
  %cusan_alignedPtrInt51 = and i64 %cusan_rawPtrInt35, %cusan_alignMask50, !dbg !142
  %cusan_alignedPtr52 = inttoptr i64 %cusan_alignedPtrInt51 to ptr, !dbg !142
  %cusan_exactSize53 = load i64, ptr %cusan_alignedPtr52, align 8, !dbg !142
  %cusan_bound54 = add i64 %cusan_rawPtrInt35, 4, !dbg !142
  %cusan_sizeBound55 = add i64 %cusan_alignedPtrInt51, %cusan_exactSize53, !dbg !142
  %cusan_isInvalid56 = icmp ugt i64 %cusan_bound54, %cusan_sizeBound55, !dbg !142
  %cusan_accessOff57 = sub i64 %cusan_rawPtrInt35, %cusan_alignedPtrInt51, !dbg !142
  %cusan_isInvalidLeft58 = icmp slt i64 %cusan_accessOff57, 8, !dbg !142
  %cusan_isInvalid59 = or i1 %cusan_isInvalid56, %cusan_isInvalidLeft58, !dbg !142
  %cusan_isInvalidFinal60 = or i1 %cusan_isInvalid59, %cusan_isInvalidPtr34, !dbg !142
  %cusan_isInvalidOrEpoch61 = or i1 %cusan_isInvalidFinal60, %cusan_isEpochInvalidOrPtr45, !dbg !142
  br i1 %cusan_isInvalidOrEpoch61, label %cusan_warn62, label %mem.cont63, !dbg !142, !prof !18

mem.cont63:                                       ; preds = %cusan_warn62, %mem.cont32
  %29 = load float, ptr %cusan_rawPtr36, align 4, !dbg !142, !tbaa !32, !cusan_instrumented !13
  %30 = fdiv contract float %28, %29, !dbg !143
  %cusan_ptrInt64 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !144
  %cusan_isInvalidPtr65 = icmp uge i64 %cusan_ptrInt64, -9223372036854775808, !dbg !144
  %cusan_rawPtrInt66 = and i64 %cusan_ptrInt64, -1152640029630136321, !dbg !144
  %cusan_rawPtr67 = inttoptr i64 %cusan_rawPtrInt66 to ptr, !dbg !144
  %cusan_isLocalShifted68 = lshr i64 %cusan_ptrInt64, 48, !dbg !144
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !144
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !144
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !144
  %cusan_ptrEpoch72 = lshr i64 %cusan_ptrInt64, 54, !dbg !144
  %cusan_ptrEpochCast73 = trunc i64 %cusan_ptrEpoch72 to i8, !dbg !144
  %cusan_isEpochInvalid74 = icmp ugt i8 %cusan_ptrEpochCast73, %cusan_epochRem, !dbg !144
  %cusan_isLocali175 = trunc i64 %cusan_isLocal69 to i1, !dbg !144
  %cusan_isEpochInvalidOrPtr76 = and i1 %cusan_isEpochInvalid74, %cusan_isLocali175, !dbg !144
  %cusan_tagPart77 = lshr i64 %cusan_ptrInt64, %cusan_dynOff71, !dbg !144
  %cusan_tag78 = and i64 %cusan_tagPart77, 63, !dbg !144
  %cusan_alignMask79 = shl i64 8, %cusan_tag78, !dbg !144
  %cusan_alignMask80 = sub i64 %cusan_alignMask79, 1, !dbg !144
  %cusan_alignMask81 = xor i64 %cusan_alignMask80, -1, !dbg !144
  %cusan_alignedPtrInt82 = and i64 %cusan_rawPtrInt66, %cusan_alignMask81, !dbg !144
  %cusan_alignedPtr83 = inttoptr i64 %cusan_alignedPtrInt82 to ptr, !dbg !144
  %cusan_exactSize84 = load i64, ptr %cusan_alignedPtr83, align 8, !dbg !144
  %cusan_bound85 = add i64 %cusan_rawPtrInt66, 4, !dbg !144
  %cusan_sizeBound86 = add i64 %cusan_alignedPtrInt82, %cusan_exactSize84, !dbg !144
  %cusan_isInvalid87 = icmp ugt i64 %cusan_bound85, %cusan_sizeBound86, !dbg !144
  %cusan_accessOff88 = sub i64 %cusan_rawPtrInt66, %cusan_alignedPtrInt82, !dbg !144
  %cusan_isInvalidLeft89 = icmp slt i64 %cusan_accessOff88, 8, !dbg !144
  %cusan_isInvalid90 = or i1 %cusan_isInvalid87, %cusan_isInvalidLeft89, !dbg !144
  %cusan_isInvalidFinal91 = or i1 %cusan_isInvalid90, %cusan_isInvalidPtr65, !dbg !144
  %cusan_isInvalidOrEpoch92 = or i1 %cusan_isInvalidFinal91, %cusan_isEpochInvalidOrPtr76, !dbg !144
  br i1 %cusan_isInvalidOrEpoch92, label %cusan_warn93, label %mem.cont94, !dbg !144, !prof !18

mem.cont94:                                       ; preds = %cusan_warn93, %mem.cont63
  store float %30, ptr %cusan_rawPtr67, align 4, !dbg !144, !tbaa !32, !cusan_instrumented !13
  br label %31, !dbg !145

31:                                               ; preds = %mem.cont94, %mem.cont
  ret void, !dbg !146

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !132, !cusan_instrumented !13
  br label %mem.cont, !dbg !132

cusan_warn31:                                     ; preds = %23
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !141, !cusan_instrumented !13
  br label %mem.cont32, !dbg !141

cusan_warn62:                                     ; preds = %mem.cont32
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !142, !cusan_instrumented !13
  br label %mem.cont63, !dbg !142

cusan_warn93:                                     ; preds = %mem.cont63
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !144, !cusan_instrumented !13
  br label %mem.cont94, !dbg !144
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel6iPfS_S_i(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3, i32 noundef %4) local_unnamed_addr #1 !dbg !147 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !148
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !148
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !148
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !148
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !148
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !148
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !148
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !148
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !148
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !148
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !148
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !148
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !148
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !148
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !148
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !148
  %8 = add i32 %7, %6, !dbg !148
  %9 = add i32 %cusan_tid_x, %8, !dbg !148
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !148
  %11 = mul i32 %cusan_blk_z, %10, !dbg !148
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !148
  %13 = add i32 %12, %11, !dbg !148
  %14 = add i32 %cusan_blk_x, %13, !dbg !148
  %15 = mul i32 %14, %blockSize, !dbg !148
  %16 = add i32 %9, %15, !dbg !148
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !148
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !148
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !148
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !148
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !148
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !148
  %17 = add i64 %cusan_lowerV, 1, !dbg !148
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !148
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !148
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !148
  %cusan_isInvalid50 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !148
  br i1 %cusan_isInvalid50, label %cusan_warn, label %mem.cont, !dbg !148, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !148
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !148
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !148
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !148
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !150
  %20 = mul i32 %18, %19, !dbg !152
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !153
  %22 = add i32 %20, %21, !dbg !155
  %23 = icmp slt i32 %22, %0, !dbg !156
  br i1 %23, label %24, label %42, !dbg !156

24:                                               ; preds = %mem.cont
  %25 = shl i32 %4, 10, !dbg !157
  %26 = sub i32 %22, %25, !dbg !158
  %27 = add i32 %26, 1046528, !dbg !158
  %28 = sext i32 %27 to i64, !dbg !159
  %29 = getelementptr inbounds float, ptr %3, i64 %28, !dbg !159
  %cusan_origPtrInt = ptrtoint ptr %3 to i64, !dbg !159
  %cusan_gepPtrInt = ptrtoint ptr %29 to i64, !dbg !159
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !159
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !159
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !159
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !159
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !159
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !159
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !159
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !159
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !159
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !159
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !159
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !159
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !159
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !159
  %cusan_ptrInt = ptrtoint ptr %29 to i64, !dbg !159
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !159
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !159
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !159
  %cusan_isLocalShifted51 = lshr i64 %cusan_ptrInt, 48, !dbg !159
  %cusan_isLocal52 = and i64 %cusan_isLocalShifted51, 1, !dbg !159
  %cusan_dynOff53 = mul i64 %cusan_isLocal52, 8, !dbg !159
  %cusan_dynOff54 = add i64 %cusan_dynOff53, 41, !dbg !159
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !159
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !159
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !159
  %cusan_isLocali1 = trunc i64 %cusan_isLocal52 to i1, !dbg !159
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !159
  %cusan_tagPart55 = lshr i64 %cusan_ptrInt, %cusan_dynOff54, !dbg !159
  %cusan_tag56 = and i64 %cusan_tagPart55, 63, !dbg !159
  %cusan_alignMask = shl i64 8, %cusan_tag56, !dbg !159
  %cusan_alignMask57 = sub i64 %cusan_alignMask, 1, !dbg !159
  %cusan_alignMask58 = xor i64 %cusan_alignMask57, -1, !dbg !159
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask58, !dbg !159
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !159
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !159
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !159
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !159
  %cusan_isInvalid59 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !159
  %cusan_accessOff60 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !159
  %cusan_isInvalidLeft61 = icmp slt i64 %cusan_accessOff60, 8, !dbg !159
  %cusan_isInvalid62 = or i1 %cusan_isInvalid59, %cusan_isInvalidLeft61, !dbg !159
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid62, %cusan_isInvalidPtr, !dbg !159
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !159
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn63, label %mem.cont64, !dbg !159, !prof !18

mem.cont64:                                       ; preds = %cusan_warn63, %24
  %30 = load float, ptr %cusan_rawPtr, align 4, !dbg !159, !tbaa !32, !cusan_instrumented !13
  %31 = add i32 %26, 1045504, !dbg !160
  %32 = sext i32 %31 to i64, !dbg !161
  %33 = getelementptr inbounds float, ptr %3, i64 %32, !dbg !161
  %cusan_origPtrInt2 = ptrtoint ptr %3 to i64, !dbg !161
  %cusan_gepPtrInt3 = ptrtoint ptr %33 to i64, !dbg !161
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !161
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !161
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !161
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !161
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !161
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !161
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !161
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !161
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !161
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !161
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !161
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !161
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !161
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !161
  %cusan_ptrInt65 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !161
  %cusan_isInvalidPtr66 = icmp uge i64 %cusan_ptrInt65, -9223372036854775808, !dbg !161
  %cusan_rawPtrInt67 = and i64 %cusan_ptrInt65, -1152640029630136321, !dbg !161
  %cusan_rawPtr68 = inttoptr i64 %cusan_rawPtrInt67 to ptr, !dbg !161
  %cusan_isLocalShifted69 = lshr i64 %cusan_ptrInt65, 48, !dbg !161
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !161
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !161
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !161
  %cusan_ptrEpoch73 = lshr i64 %cusan_ptrInt65, 54, !dbg !161
  %cusan_ptrEpochCast74 = trunc i64 %cusan_ptrEpoch73 to i8, !dbg !161
  %cusan_isEpochInvalid75 = icmp ugt i8 %cusan_ptrEpochCast74, %cusan_epochRem, !dbg !161
  %cusan_isLocali176 = trunc i64 %cusan_isLocal70 to i1, !dbg !161
  %cusan_isEpochInvalidOrPtr77 = and i1 %cusan_isEpochInvalid75, %cusan_isLocali176, !dbg !161
  %cusan_tagPart78 = lshr i64 %cusan_ptrInt65, %cusan_dynOff72, !dbg !161
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !161
  %cusan_alignMask80 = shl i64 8, %cusan_tag79, !dbg !161
  %cusan_alignMask81 = sub i64 %cusan_alignMask80, 1, !dbg !161
  %cusan_alignMask82 = xor i64 %cusan_alignMask81, -1, !dbg !161
  %cusan_alignedPtrInt83 = and i64 %cusan_rawPtrInt67, %cusan_alignMask82, !dbg !161
  %cusan_alignedPtr84 = inttoptr i64 %cusan_alignedPtrInt83 to ptr, !dbg !161
  %cusan_exactSize85 = load i64, ptr %cusan_alignedPtr84, align 8, !dbg !161
  %cusan_bound86 = add i64 %cusan_rawPtrInt67, 4, !dbg !161
  %cusan_sizeBound87 = add i64 %cusan_alignedPtrInt83, %cusan_exactSize85, !dbg !161
  %cusan_isInvalid88 = icmp ugt i64 %cusan_bound86, %cusan_sizeBound87, !dbg !161
  %cusan_accessOff89 = sub i64 %cusan_rawPtrInt67, %cusan_alignedPtrInt83, !dbg !161
  %cusan_isInvalidLeft90 = icmp slt i64 %cusan_accessOff89, 8, !dbg !161
  %cusan_isInvalid91 = or i1 %cusan_isInvalid88, %cusan_isInvalidLeft90, !dbg !161
  %cusan_isInvalidFinal92 = or i1 %cusan_isInvalid91, %cusan_isInvalidPtr66, !dbg !161
  %cusan_isInvalidOrEpoch93 = or i1 %cusan_isInvalidFinal92, %cusan_isEpochInvalidOrPtr77, !dbg !161
  br i1 %cusan_isInvalidOrEpoch93, label %cusan_warn94, label %mem.cont95, !dbg !161, !prof !18

mem.cont95:                                       ; preds = %cusan_warn94, %mem.cont64
  %34 = load float, ptr %cusan_rawPtr68, align 4, !dbg !161, !tbaa !32, !cusan_instrumented !13
  %35 = getelementptr inbounds float, ptr %1, i64 %32, !dbg !162
  %cusan_origPtrInt18 = ptrtoint ptr %1 to i64, !dbg !162
  %cusan_gepPtrInt19 = ptrtoint ptr %35 to i64, !dbg !162
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !162
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !162
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !162
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !162
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !162
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !162
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !162
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !162
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !162
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !162
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !162
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !162
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !162
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !162
  %cusan_ptrInt96 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !162
  %cusan_isInvalidPtr97 = icmp uge i64 %cusan_ptrInt96, -9223372036854775808, !dbg !162
  %cusan_rawPtrInt98 = and i64 %cusan_ptrInt96, -1152640029630136321, !dbg !162
  %cusan_rawPtr99 = inttoptr i64 %cusan_rawPtrInt98 to ptr, !dbg !162
  %cusan_isLocalShifted100 = lshr i64 %cusan_ptrInt96, 48, !dbg !162
  %cusan_isLocal101 = and i64 %cusan_isLocalShifted100, 1, !dbg !162
  %cusan_dynOff102 = mul i64 %cusan_isLocal101, 8, !dbg !162
  %cusan_dynOff103 = add i64 %cusan_dynOff102, 41, !dbg !162
  %cusan_ptrEpoch104 = lshr i64 %cusan_ptrInt96, 54, !dbg !162
  %cusan_ptrEpochCast105 = trunc i64 %cusan_ptrEpoch104 to i8, !dbg !162
  %cusan_isEpochInvalid106 = icmp ugt i8 %cusan_ptrEpochCast105, %cusan_epochRem, !dbg !162
  %cusan_isLocali1107 = trunc i64 %cusan_isLocal101 to i1, !dbg !162
  %cusan_isEpochInvalidOrPtr108 = and i1 %cusan_isEpochInvalid106, %cusan_isLocali1107, !dbg !162
  %cusan_tagPart109 = lshr i64 %cusan_ptrInt96, %cusan_dynOff103, !dbg !162
  %cusan_tag110 = and i64 %cusan_tagPart109, 63, !dbg !162
  %cusan_alignMask111 = shl i64 8, %cusan_tag110, !dbg !162
  %cusan_alignMask112 = sub i64 %cusan_alignMask111, 1, !dbg !162
  %cusan_alignMask113 = xor i64 %cusan_alignMask112, -1, !dbg !162
  %cusan_alignedPtrInt114 = and i64 %cusan_rawPtrInt98, %cusan_alignMask113, !dbg !162
  %cusan_alignedPtr115 = inttoptr i64 %cusan_alignedPtrInt114 to ptr, !dbg !162
  %cusan_exactSize116 = load i64, ptr %cusan_alignedPtr115, align 8, !dbg !162
  %cusan_bound117 = add i64 %cusan_rawPtrInt98, 4, !dbg !162
  %cusan_sizeBound118 = add i64 %cusan_alignedPtrInt114, %cusan_exactSize116, !dbg !162
  %cusan_isInvalid119 = icmp ugt i64 %cusan_bound117, %cusan_sizeBound118, !dbg !162
  %cusan_accessOff120 = sub i64 %cusan_rawPtrInt98, %cusan_alignedPtrInt114, !dbg !162
  %cusan_isInvalidLeft121 = icmp slt i64 %cusan_accessOff120, 8, !dbg !162
  %cusan_isInvalid122 = or i1 %cusan_isInvalid119, %cusan_isInvalidLeft121, !dbg !162
  %cusan_isInvalidFinal123 = or i1 %cusan_isInvalid122, %cusan_isInvalidPtr97, !dbg !162
  %cusan_isInvalidOrEpoch124 = or i1 %cusan_isInvalidFinal123, %cusan_isEpochInvalidOrPtr108, !dbg !162
  br i1 %cusan_isInvalidOrEpoch124, label %cusan_warn125, label %mem.cont126, !dbg !162, !prof !18

mem.cont126:                                      ; preds = %cusan_warn125, %mem.cont95
  %36 = load float, ptr %cusan_rawPtr99, align 4, !dbg !162, !tbaa !32, !cusan_instrumented !13
  %37 = fmul contract float %34, %36, !dbg !163
  %38 = fsub contract float %30, %37, !dbg !164
  %39 = getelementptr inbounds float, ptr %2, i64 %28, !dbg !165
  %cusan_origPtrInt34 = ptrtoint ptr %2 to i64, !dbg !165
  %cusan_gepPtrInt35 = ptrtoint ptr %39 to i64, !dbg !165
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !165
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !165
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !165
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !165
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !165
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !165
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !165
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !165
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !165
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !165
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !165
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !165
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !165
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !165
  %cusan_ptrInt127 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !165
  %cusan_isInvalidPtr128 = icmp uge i64 %cusan_ptrInt127, -9223372036854775808, !dbg !165
  %cusan_rawPtrInt129 = and i64 %cusan_ptrInt127, -1152640029630136321, !dbg !165
  %cusan_rawPtr130 = inttoptr i64 %cusan_rawPtrInt129 to ptr, !dbg !165
  %cusan_isLocalShifted131 = lshr i64 %cusan_ptrInt127, 48, !dbg !165
  %cusan_isLocal132 = and i64 %cusan_isLocalShifted131, 1, !dbg !165
  %cusan_dynOff133 = mul i64 %cusan_isLocal132, 8, !dbg !165
  %cusan_dynOff134 = add i64 %cusan_dynOff133, 41, !dbg !165
  %cusan_ptrEpoch135 = lshr i64 %cusan_ptrInt127, 54, !dbg !165
  %cusan_ptrEpochCast136 = trunc i64 %cusan_ptrEpoch135 to i8, !dbg !165
  %cusan_isEpochInvalid137 = icmp ugt i8 %cusan_ptrEpochCast136, %cusan_epochRem, !dbg !165
  %cusan_isLocali1138 = trunc i64 %cusan_isLocal132 to i1, !dbg !165
  %cusan_isEpochInvalidOrPtr139 = and i1 %cusan_isEpochInvalid137, %cusan_isLocali1138, !dbg !165
  %cusan_tagPart140 = lshr i64 %cusan_ptrInt127, %cusan_dynOff134, !dbg !165
  %cusan_tag141 = and i64 %cusan_tagPart140, 63, !dbg !165
  %cusan_alignMask142 = shl i64 8, %cusan_tag141, !dbg !165
  %cusan_alignMask143 = sub i64 %cusan_alignMask142, 1, !dbg !165
  %cusan_alignMask144 = xor i64 %cusan_alignMask143, -1, !dbg !165
  %cusan_alignedPtrInt145 = and i64 %cusan_rawPtrInt129, %cusan_alignMask144, !dbg !165
  %cusan_alignedPtr146 = inttoptr i64 %cusan_alignedPtrInt145 to ptr, !dbg !165
  %cusan_exactSize147 = load i64, ptr %cusan_alignedPtr146, align 8, !dbg !165
  %cusan_bound148 = add i64 %cusan_rawPtrInt129, 4, !dbg !165
  %cusan_sizeBound149 = add i64 %cusan_alignedPtrInt145, %cusan_exactSize147, !dbg !165
  %cusan_isInvalid150 = icmp ugt i64 %cusan_bound148, %cusan_sizeBound149, !dbg !165
  %cusan_accessOff151 = sub i64 %cusan_rawPtrInt129, %cusan_alignedPtrInt145, !dbg !165
  %cusan_isInvalidLeft152 = icmp slt i64 %cusan_accessOff151, 8, !dbg !165
  %cusan_isInvalid153 = or i1 %cusan_isInvalid150, %cusan_isInvalidLeft152, !dbg !165
  %cusan_isInvalidFinal154 = or i1 %cusan_isInvalid153, %cusan_isInvalidPtr128, !dbg !165
  %cusan_isInvalidOrEpoch155 = or i1 %cusan_isInvalidFinal154, %cusan_isEpochInvalidOrPtr139, !dbg !165
  br i1 %cusan_isInvalidOrEpoch155, label %cusan_warn156, label %mem.cont157, !dbg !165, !prof !18

mem.cont157:                                      ; preds = %cusan_warn156, %mem.cont126
  %40 = load float, ptr %cusan_rawPtr130, align 4, !dbg !165, !tbaa !32, !cusan_instrumented !13
  %41 = fdiv contract float %38, %40, !dbg !166
  %cusan_ptrInt158 = ptrtoint ptr %cusan_newGEP to i64, !dbg !167
  %cusan_isInvalidPtr159 = icmp uge i64 %cusan_ptrInt158, -9223372036854775808, !dbg !167
  %cusan_rawPtrInt160 = and i64 %cusan_ptrInt158, -1152640029630136321, !dbg !167
  %cusan_rawPtr161 = inttoptr i64 %cusan_rawPtrInt160 to ptr, !dbg !167
  %cusan_isLocalShifted162 = lshr i64 %cusan_ptrInt158, 48, !dbg !167
  %cusan_isLocal163 = and i64 %cusan_isLocalShifted162, 1, !dbg !167
  %cusan_dynOff164 = mul i64 %cusan_isLocal163, 8, !dbg !167
  %cusan_dynOff165 = add i64 %cusan_dynOff164, 41, !dbg !167
  %cusan_ptrEpoch166 = lshr i64 %cusan_ptrInt158, 54, !dbg !167
  %cusan_ptrEpochCast167 = trunc i64 %cusan_ptrEpoch166 to i8, !dbg !167
  %cusan_isEpochInvalid168 = icmp ugt i8 %cusan_ptrEpochCast167, %cusan_epochRem, !dbg !167
  %cusan_isLocali1169 = trunc i64 %cusan_isLocal163 to i1, !dbg !167
  %cusan_isEpochInvalidOrPtr170 = and i1 %cusan_isEpochInvalid168, %cusan_isLocali1169, !dbg !167
  %cusan_tagPart171 = lshr i64 %cusan_ptrInt158, %cusan_dynOff165, !dbg !167
  %cusan_tag172 = and i64 %cusan_tagPart171, 63, !dbg !167
  %cusan_alignMask173 = shl i64 8, %cusan_tag172, !dbg !167
  %cusan_alignMask174 = sub i64 %cusan_alignMask173, 1, !dbg !167
  %cusan_alignMask175 = xor i64 %cusan_alignMask174, -1, !dbg !167
  %cusan_alignedPtrInt176 = and i64 %cusan_rawPtrInt160, %cusan_alignMask175, !dbg !167
  %cusan_alignedPtr177 = inttoptr i64 %cusan_alignedPtrInt176 to ptr, !dbg !167
  %cusan_exactSize178 = load i64, ptr %cusan_alignedPtr177, align 8, !dbg !167
  %cusan_bound179 = add i64 %cusan_rawPtrInt160, 4, !dbg !167
  %cusan_sizeBound180 = add i64 %cusan_alignedPtrInt176, %cusan_exactSize178, !dbg !167
  %cusan_isInvalid181 = icmp ugt i64 %cusan_bound179, %cusan_sizeBound180, !dbg !167
  %cusan_accessOff182 = sub i64 %cusan_rawPtrInt160, %cusan_alignedPtrInt176, !dbg !167
  %cusan_isInvalidLeft183 = icmp slt i64 %cusan_accessOff182, 8, !dbg !167
  %cusan_isInvalid184 = or i1 %cusan_isInvalid181, %cusan_isInvalidLeft183, !dbg !167
  %cusan_isInvalidFinal185 = or i1 %cusan_isInvalid184, %cusan_isInvalidPtr159, !dbg !167
  %cusan_isInvalidOrEpoch186 = or i1 %cusan_isInvalidFinal185, %cusan_isEpochInvalidOrPtr170, !dbg !167
  br i1 %cusan_isInvalidOrEpoch186, label %cusan_warn187, label %mem.cont188, !dbg !167, !prof !18

mem.cont188:                                      ; preds = %cusan_warn187, %mem.cont157
  store float %41, ptr %cusan_rawPtr161, align 4, !dbg !167, !tbaa !32, !cusan_instrumented !13
  br label %42, !dbg !168

42:                                               ; preds = %mem.cont188, %mem.cont
  ret void, !dbg !169

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !148, !cusan_instrumented !13
  br label %mem.cont, !dbg !148

cusan_warn63:                                     ; preds = %24
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !159, !cusan_instrumented !13
  br label %mem.cont64, !dbg !159

cusan_warn94:                                     ; preds = %mem.cont64
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !161, !cusan_instrumented !13
  br label %mem.cont95, !dbg !161

cusan_warn125:                                    ; preds = %mem.cont95
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !162, !cusan_instrumented !13
  br label %mem.cont126, !dbg !162

cusan_warn156:                                    ; preds = %mem.cont126
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !165, !cusan_instrumented !13
  br label %mem.cont157, !dbg !165

cusan_warn187:                                    ; preds = %mem.cont157
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !167, !cusan_instrumented !13
  br label %mem.cont188, !dbg !167
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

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
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #4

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
!7 = !DIFile(filename: "adi.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/ADI")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "adi_kernel1", scope: !7, file: !7, line: 129, type: !12, scopeLine: 129, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 130, column: 12, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 130, column: 25, scope: !11)
!22 = !DILocation(line: 130, column: 23, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 130, column: 38, scope: !11)
!26 = !DILocation(line: 130, column: 36, scope: !11)
!27 = !DILocation(line: 132, column: 11, scope: !11)
!28 = !DILocation(line: 132, column: 7, scope: !11)
!29 = !DILocation(line: 133, column: 5, scope: !11)
!30 = !DILocation(line: 134, column: 33, scope: !11)
!31 = !DILocation(line: 134, column: 24, scope: !11)
!32 = !{!33, !33, i64 0}
!33 = !{!"float", !34, i64 0}
!34 = !{!"omnipotent char", !35, i64 0}
!35 = !{!"Simple C++ TBAA"}
!36 = !DILocation(line: 134, column: 50, scope: !11)
!37 = !DILocation(line: 134, column: 41, scope: !11)
!38 = !DILocation(line: 134, column: 64, scope: !11)
!39 = !DILocation(line: 134, column: 62, scope: !11)
!40 = !DILocation(line: 135, column: 45, scope: !11)
!41 = !DILocation(line: 134, column: 79, scope: !11)
!42 = !DILocation(line: 134, column: 39, scope: !11)
!43 = !DILocation(line: 134, column: 22, scope: !11)
!44 = !DILocation(line: 136, column: 24, scope: !11)
!45 = !DILocation(line: 137, column: 24, scope: !11)
!46 = !DILocation(line: 137, column: 39, scope: !11)
!47 = !DILocation(line: 137, column: 58, scope: !11)
!48 = !DILocation(line: 137, column: 56, scope: !11)
!49 = !DILocation(line: 136, column: 39, scope: !11)
!50 = !DILocation(line: 136, column: 22, scope: !11)
!51 = !DILocation(line: 133, column: 36, scope: !11)
!52 = !DILocation(line: 133, column: 25, scope: !11)
!53 = distinct !{!53, !29, !54, !55}
!54 = !DILocation(line: 138, column: 5, scope: !11)
!55 = !{!"llvm.loop.mustprogress"}
!56 = !DILocation(line: 140, column: 1, scope: !11)
!57 = distinct !DISubprogram(name: "adi_kernel2", scope: !7, file: !7, line: 142, type: !12, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!58 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !59)
!59 = distinct !DILocation(line: 143, column: 12, scope: !57)
!60 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !61)
!61 = distinct !DILocation(line: 143, column: 25, scope: !57)
!62 = !DILocation(line: 143, column: 23, scope: !57)
!63 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !64)
!64 = distinct !DILocation(line: 143, column: 38, scope: !57)
!65 = !DILocation(line: 143, column: 36, scope: !57)
!66 = !DILocation(line: 145, column: 11, scope: !57)
!67 = !DILocation(line: 145, column: 7, scope: !57)
!68 = !DILocation(line: 146, column: 27, scope: !57)
!69 = !DILocation(line: 146, column: 49, scope: !57)
!70 = !DILocation(line: 146, column: 47, scope: !57)
!71 = !DILocation(line: 146, column: 25, scope: !57)
!72 = !DILocation(line: 147, column: 3, scope: !57)
!73 = !DILocation(line: 148, column: 1, scope: !57)
!74 = distinct !DISubprogram(name: "adi_kernel3", scope: !7, file: !7, line: 150, type: !12, scopeLine: 150, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!75 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !76)
!76 = distinct !DILocation(line: 151, column: 12, scope: !74)
!77 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !78)
!78 = distinct !DILocation(line: 151, column: 25, scope: !74)
!79 = !DILocation(line: 151, column: 23, scope: !74)
!80 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !81)
!81 = distinct !DILocation(line: 151, column: 38, scope: !74)
!82 = !DILocation(line: 151, column: 36, scope: !74)
!83 = !DILocation(line: 153, column: 10, scope: !74)
!84 = !DILocation(line: 154, column: 5, scope: !74)
!85 = !DILocation(line: 156, column: 21, scope: !74)
!86 = !DILocation(line: 156, column: 12, scope: !74)
!87 = !DILocation(line: 157, column: 21, scope: !74)
!88 = !DILocation(line: 157, column: 12, scope: !74)
!89 = !DILocation(line: 157, column: 43, scope: !74)
!90 = !DILocation(line: 157, column: 41, scope: !74)
!91 = !DILocation(line: 156, column: 37, scope: !74)
!92 = !DILocation(line: 158, column: 11, scope: !74)
!93 = !DILocation(line: 157, column: 69, scope: !74)
!94 = !DILocation(line: 155, column: 32, scope: !74)
!95 = !DILocation(line: 154, column: 40, scope: !74)
!96 = !DILocation(line: 154, column: 25, scope: !74)
!97 = distinct !{!97, !84, !98, !55}
!98 = !DILocation(line: 159, column: 5, scope: !74)
!99 = !DILocation(line: 161, column: 1, scope: !74)
!100 = distinct !DISubprogram(name: "adi_kernel4", scope: !7, file: !7, line: 163, type: !12, scopeLine: 164, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!101 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !102)
!102 = distinct !DILocation(line: 165, column: 12, scope: !100)
!103 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !104)
!104 = distinct !DILocation(line: 165, column: 25, scope: !100)
!105 = !DILocation(line: 165, column: 23, scope: !100)
!106 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !107)
!107 = distinct !DILocation(line: 165, column: 38, scope: !100)
!108 = !DILocation(line: 165, column: 36, scope: !100)
!109 = !DILocation(line: 167, column: 10, scope: !100)
!110 = !DILocation(line: 168, column: 27, scope: !100)
!111 = !DILocation(line: 168, column: 31, scope: !100)
!112 = !DILocation(line: 168, column: 22, scope: !100)
!113 = !DILocation(line: 168, column: 50, scope: !100)
!114 = !DILocation(line: 168, column: 54, scope: !100)
!115 = !DILocation(line: 168, column: 39, scope: !100)
!116 = !DILocation(line: 168, column: 62, scope: !100)
!117 = !DILocation(line: 168, column: 60, scope: !100)
!118 = !DILocation(line: 169, column: 43, scope: !100)
!119 = !DILocation(line: 168, column: 77, scope: !100)
!120 = !DILocation(line: 168, column: 37, scope: !100)
!121 = !DILocation(line: 168, column: 20, scope: !100)
!122 = !DILocation(line: 171, column: 9, scope: !100)
!123 = !DILocation(line: 171, column: 26, scope: !100)
!124 = !DILocation(line: 171, column: 41, scope: !100)
!125 = !DILocation(line: 171, column: 60, scope: !100)
!126 = !DILocation(line: 171, column: 58, scope: !100)
!127 = !DILocation(line: 171, column: 24, scope: !100)
!128 = !DILocation(line: 170, column: 20, scope: !100)
!129 = !DILocation(line: 172, column: 3, scope: !100)
!130 = !DILocation(line: 173, column: 1, scope: !100)
!131 = distinct !DISubprogram(name: "adi_kernel5", scope: !7, file: !7, line: 175, type: !12, scopeLine: 175, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!132 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !133)
!133 = distinct !DILocation(line: 176, column: 12, scope: !131)
!134 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !135)
!135 = distinct !DILocation(line: 176, column: 25, scope: !131)
!136 = !DILocation(line: 176, column: 23, scope: !131)
!137 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !138)
!138 = distinct !DILocation(line: 176, column: 38, scope: !131)
!139 = !DILocation(line: 176, column: 36, scope: !131)
!140 = !DILocation(line: 178, column: 10, scope: !131)
!141 = !DILocation(line: 179, column: 27, scope: !131)
!142 = !DILocation(line: 179, column: 49, scope: !131)
!143 = !DILocation(line: 179, column: 47, scope: !131)
!144 = !DILocation(line: 179, column: 25, scope: !131)
!145 = !DILocation(line: 180, column: 3, scope: !131)
!146 = !DILocation(line: 181, column: 1, scope: !131)
!147 = distinct !DISubprogram(name: "adi_kernel6", scope: !7, file: !7, line: 183, type: !12, scopeLine: 184, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!148 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !149)
!149 = distinct !DILocation(line: 185, column: 12, scope: !147)
!150 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !151)
!151 = distinct !DILocation(line: 185, column: 25, scope: !147)
!152 = !DILocation(line: 185, column: 23, scope: !147)
!153 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !154)
!154 = distinct !DILocation(line: 185, column: 38, scope: !147)
!155 = !DILocation(line: 185, column: 36, scope: !147)
!156 = !DILocation(line: 187, column: 10, scope: !147)
!157 = !DILocation(line: 189, column: 25, scope: !147)
!158 = !DILocation(line: 189, column: 29, scope: !147)
!159 = !DILocation(line: 189, column: 10, scope: !147)
!160 = !DILocation(line: 190, column: 29, scope: !147)
!161 = !DILocation(line: 190, column: 10, scope: !147)
!162 = !DILocation(line: 190, column: 37, scope: !147)
!163 = !DILocation(line: 190, column: 35, scope: !147)
!164 = !DILocation(line: 189, column: 35, scope: !147)
!165 = !DILocation(line: 191, column: 9, scope: !147)
!166 = !DILocation(line: 190, column: 63, scope: !147)
!167 = !DILocation(line: 188, column: 30, scope: !147)
!168 = !DILocation(line: 192, column: 3, scope: !147)
!169 = !DILocation(line: 193, column: 1, scope: !147)
