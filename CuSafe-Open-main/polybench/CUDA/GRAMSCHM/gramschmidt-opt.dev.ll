; ModuleID = 'gramschmidt.dev.ll'
source_filename = "gramschmidt.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z19gramschmidt_kernel1iiPfS_S_i(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, ptr noundef readnone captures(none) %4, i32 noundef %5) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid90 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid90, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %21 = mul i32 %19, %20, !dbg !22
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %23 = sub nsw i32 0, %22, !dbg !26
  %24 = icmp eq i32 %21, %23, !dbg !26
  br i1 %24, label %25, label %88, !dbg !26

25:                                               ; preds = %mem.cont
  %26 = icmp sgt i32 %0, 0, !dbg !27
  br i1 %26, label %27, label %.loopexit, !dbg !28

27:                                               ; preds = %25
  %28 = and i32 %0, 3, !dbg !28
  %29 = icmp ult i32 %0, 4, !dbg !28
  br i1 %29, label %.loopexit1, label %30, !dbg !28

30:                                               ; preds = %27
  %31 = and i32 %0, 2147483644, !dbg !28
  %32 = add i32 %5, 8192
  %33 = add i32 %5, 16384
  %34 = add i32 %5, 24576
  br label %35, !dbg !28

35:                                               ; preds = %mem.cont197, %30
  %36 = phi i32 [ 0, %30 ], [ %63, %mem.cont197 ]
  %37 = phi float [ 0.000000e+00, %30 ], [ %62, %mem.cont197 ]
  %38 = shl nsw i32 %36, 13, !dbg !29
  %39 = add nsw i32 %38, %5, !dbg !30
  %40 = sext i32 %39 to i64, !dbg !31
  %41 = getelementptr inbounds float, ptr %2, i64 %40, !dbg !31
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !31
  %cusan_gepPtrInt = ptrtoint ptr %41 to i64, !dbg !31
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !31
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !31
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !31
  %cusan_dynOff9 = add i64 %cusan_dynOff, 41, !dbg !31
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff9, !dbg !31
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !31
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !31
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !31
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !31
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !31
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !31
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !31
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !31
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !31
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !31
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !31
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !31
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !31
  %cusan_isLocalShifted91 = lshr i64 %cusan_ptrInt, 48, !dbg !31
  %cusan_isLocal92 = and i64 %cusan_isLocalShifted91, 1, !dbg !31
  %cusan_dynOff93 = mul i64 %cusan_isLocal92, 8, !dbg !31
  %cusan_dynOff94 = add i64 %cusan_dynOff93, 41, !dbg !31
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !31
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !31
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !31
  %cusan_isLocali1 = trunc i64 %cusan_isLocal92 to i1, !dbg !31
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !31
  %cusan_tagPart95 = lshr i64 %cusan_ptrInt, %cusan_dynOff94, !dbg !31
  %cusan_tag96 = and i64 %cusan_tagPart95, 63, !dbg !31
  %cusan_alignMask = shl i64 8, %cusan_tag96, !dbg !31
  %cusan_alignMask97 = sub i64 %cusan_alignMask, 1, !dbg !31
  %cusan_alignMask98 = xor i64 %cusan_alignMask97, -1, !dbg !31
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask98, !dbg !31
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !31
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !31
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !31
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !31
  %cusan_isInvalid99 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !31
  %cusan_accessOff100 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !31
  %cusan_isInvalidLeft101 = icmp slt i64 %cusan_accessOff100, 8, !dbg !31
  %cusan_isInvalid102 = or i1 %cusan_isInvalid99, %cusan_isInvalidLeft101, !dbg !31
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid102, %cusan_isInvalidPtr, !dbg !31
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !31
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn103, label %mem.cont104, !dbg !31, !prof !18

mem.cont104:                                      ; preds = %cusan_warn103, %35
  %42 = load float, ptr %cusan_rawPtr, align 4, !dbg !31, !tbaa !32, !cusan_instrumented !13
  %43 = fmul contract float %42, %42, !dbg !36
  %44 = fadd contract float %37, %43, !dbg !37
  %45 = add i32 %32, %38, !dbg !30
  %46 = sext i32 %45 to i64, !dbg !31
  %47 = getelementptr inbounds float, ptr %2, i64 %46, !dbg !31
  %cusan_origPtrInt10 = ptrtoint ptr %2 to i64, !dbg !31
  %cusan_gepPtrInt11 = ptrtoint ptr %47 to i64, !dbg !31
  %cusan_isLocalShifted12 = lshr i64 %cusan_origPtrInt10, 48, !dbg !31
  %cusan_isLocal13 = and i64 %cusan_isLocalShifted12, 1, !dbg !31
  %cusan_dynOff14 = mul i64 %cusan_isLocal13, 8, !dbg !31
  %cusan_dynOff15 = add i64 %cusan_dynOff14, 41, !dbg !31
  %cusan_tagPart16 = lshr i64 %cusan_origPtrInt10, %cusan_dynOff15, !dbg !31
  %cusan_tag17 = and i64 %cusan_tagPart16, 63, !dbg !31
  %cusan_shiftBaseSize18 = add i64 %cusan_tag17, 3, !dbg !31
  %cusan_leastBits19 = xor i64 %cusan_origPtrInt10, %cusan_gepPtrInt11, !dbg !31
  %cusan_isInvalid20 = lshr i64 %cusan_leastBits19, %cusan_shiftBaseSize18, !dbg !31
  %cusan_isInvalidCmp21 = icmp ugt i64 %cusan_isInvalid20, 0, !dbg !31
  %cusan_isInvalidZExt22 = zext i1 %cusan_isInvalidCmp21 to i64, !dbg !31
  %cusan_isInvalidShifted23 = shl i64 %cusan_isInvalidZExt22, 63, !dbg !31
  %cusan_newGEPInt24 = or i64 %cusan_gepPtrInt11, %cusan_isInvalidShifted23, !dbg !31
  %cusan_newGEP25 = inttoptr i64 %cusan_newGEPInt24 to ptr, !dbg !31
  %cusan_ptrInt105 = ptrtoint ptr %cusan_newGEP25 to i64, !dbg !31
  %cusan_isInvalidPtr106 = icmp uge i64 %cusan_ptrInt105, -9223372036854775808, !dbg !31
  %cusan_rawPtrInt107 = and i64 %cusan_ptrInt105, -1152640029630136321, !dbg !31
  %cusan_rawPtr108 = inttoptr i64 %cusan_rawPtrInt107 to ptr, !dbg !31
  %cusan_isLocalShifted109 = lshr i64 %cusan_ptrInt105, 48, !dbg !31
  %cusan_isLocal110 = and i64 %cusan_isLocalShifted109, 1, !dbg !31
  %cusan_dynOff111 = mul i64 %cusan_isLocal110, 8, !dbg !31
  %cusan_dynOff112 = add i64 %cusan_dynOff111, 41, !dbg !31
  %cusan_ptrEpoch113 = lshr i64 %cusan_ptrInt105, 54, !dbg !31
  %cusan_ptrEpochCast114 = trunc i64 %cusan_ptrEpoch113 to i8, !dbg !31
  %cusan_isEpochInvalid115 = icmp ugt i8 %cusan_ptrEpochCast114, %cusan_epochRem, !dbg !31
  %cusan_isLocali1116 = trunc i64 %cusan_isLocal110 to i1, !dbg !31
  %cusan_isEpochInvalidOrPtr117 = and i1 %cusan_isEpochInvalid115, %cusan_isLocali1116, !dbg !31
  %cusan_tagPart118 = lshr i64 %cusan_ptrInt105, %cusan_dynOff112, !dbg !31
  %cusan_tag119 = and i64 %cusan_tagPart118, 63, !dbg !31
  %cusan_alignMask120 = shl i64 8, %cusan_tag119, !dbg !31
  %cusan_alignMask121 = sub i64 %cusan_alignMask120, 1, !dbg !31
  %cusan_alignMask122 = xor i64 %cusan_alignMask121, -1, !dbg !31
  %cusan_alignedPtrInt123 = and i64 %cusan_rawPtrInt107, %cusan_alignMask122, !dbg !31
  %cusan_alignedPtr124 = inttoptr i64 %cusan_alignedPtrInt123 to ptr, !dbg !31
  %cusan_exactSize125 = load i64, ptr %cusan_alignedPtr124, align 8, !dbg !31
  %cusan_bound126 = add i64 %cusan_rawPtrInt107, 4, !dbg !31
  %cusan_sizeBound127 = add i64 %cusan_alignedPtrInt123, %cusan_exactSize125, !dbg !31
  %cusan_isInvalid128 = icmp ugt i64 %cusan_bound126, %cusan_sizeBound127, !dbg !31
  %cusan_accessOff129 = sub i64 %cusan_rawPtrInt107, %cusan_alignedPtrInt123, !dbg !31
  %cusan_isInvalidLeft130 = icmp slt i64 %cusan_accessOff129, 8, !dbg !31
  %cusan_isInvalid131 = or i1 %cusan_isInvalid128, %cusan_isInvalidLeft130, !dbg !31
  %cusan_isInvalidFinal132 = or i1 %cusan_isInvalid131, %cusan_isInvalidPtr106, !dbg !31
  %cusan_isInvalidOrEpoch133 = or i1 %cusan_isInvalidFinal132, %cusan_isEpochInvalidOrPtr117, !dbg !31
  br i1 %cusan_isInvalidOrEpoch133, label %cusan_warn134, label %mem.cont135, !dbg !31, !prof !18

mem.cont135:                                      ; preds = %cusan_warn134, %mem.cont104
  %48 = load float, ptr %cusan_rawPtr108, align 4, !dbg !31, !tbaa !32, !cusan_instrumented !13
  %49 = fmul contract float %48, %48, !dbg !36
  %50 = fadd contract float %44, %49, !dbg !37
  %51 = add i32 %33, %38, !dbg !30
  %52 = sext i32 %51 to i64, !dbg !31
  %53 = getelementptr inbounds float, ptr %2, i64 %52, !dbg !31
  %cusan_origPtrInt26 = ptrtoint ptr %2 to i64, !dbg !31
  %cusan_gepPtrInt27 = ptrtoint ptr %53 to i64, !dbg !31
  %cusan_isLocalShifted28 = lshr i64 %cusan_origPtrInt26, 48, !dbg !31
  %cusan_isLocal29 = and i64 %cusan_isLocalShifted28, 1, !dbg !31
  %cusan_dynOff30 = mul i64 %cusan_isLocal29, 8, !dbg !31
  %cusan_dynOff31 = add i64 %cusan_dynOff30, 41, !dbg !31
  %cusan_tagPart32 = lshr i64 %cusan_origPtrInt26, %cusan_dynOff31, !dbg !31
  %cusan_tag33 = and i64 %cusan_tagPart32, 63, !dbg !31
  %cusan_shiftBaseSize34 = add i64 %cusan_tag33, 3, !dbg !31
  %cusan_leastBits35 = xor i64 %cusan_origPtrInt26, %cusan_gepPtrInt27, !dbg !31
  %cusan_isInvalid36 = lshr i64 %cusan_leastBits35, %cusan_shiftBaseSize34, !dbg !31
  %cusan_isInvalidCmp37 = icmp ugt i64 %cusan_isInvalid36, 0, !dbg !31
  %cusan_isInvalidZExt38 = zext i1 %cusan_isInvalidCmp37 to i64, !dbg !31
  %cusan_isInvalidShifted39 = shl i64 %cusan_isInvalidZExt38, 63, !dbg !31
  %cusan_newGEPInt40 = or i64 %cusan_gepPtrInt27, %cusan_isInvalidShifted39, !dbg !31
  %cusan_newGEP41 = inttoptr i64 %cusan_newGEPInt40 to ptr, !dbg !31
  %cusan_ptrInt136 = ptrtoint ptr %cusan_newGEP41 to i64, !dbg !31
  %cusan_isInvalidPtr137 = icmp uge i64 %cusan_ptrInt136, -9223372036854775808, !dbg !31
  %cusan_rawPtrInt138 = and i64 %cusan_ptrInt136, -1152640029630136321, !dbg !31
  %cusan_rawPtr139 = inttoptr i64 %cusan_rawPtrInt138 to ptr, !dbg !31
  %cusan_isLocalShifted140 = lshr i64 %cusan_ptrInt136, 48, !dbg !31
  %cusan_isLocal141 = and i64 %cusan_isLocalShifted140, 1, !dbg !31
  %cusan_dynOff142 = mul i64 %cusan_isLocal141, 8, !dbg !31
  %cusan_dynOff143 = add i64 %cusan_dynOff142, 41, !dbg !31
  %cusan_ptrEpoch144 = lshr i64 %cusan_ptrInt136, 54, !dbg !31
  %cusan_ptrEpochCast145 = trunc i64 %cusan_ptrEpoch144 to i8, !dbg !31
  %cusan_isEpochInvalid146 = icmp ugt i8 %cusan_ptrEpochCast145, %cusan_epochRem, !dbg !31
  %cusan_isLocali1147 = trunc i64 %cusan_isLocal141 to i1, !dbg !31
  %cusan_isEpochInvalidOrPtr148 = and i1 %cusan_isEpochInvalid146, %cusan_isLocali1147, !dbg !31
  %cusan_tagPart149 = lshr i64 %cusan_ptrInt136, %cusan_dynOff143, !dbg !31
  %cusan_tag150 = and i64 %cusan_tagPart149, 63, !dbg !31
  %cusan_alignMask151 = shl i64 8, %cusan_tag150, !dbg !31
  %cusan_alignMask152 = sub i64 %cusan_alignMask151, 1, !dbg !31
  %cusan_alignMask153 = xor i64 %cusan_alignMask152, -1, !dbg !31
  %cusan_alignedPtrInt154 = and i64 %cusan_rawPtrInt138, %cusan_alignMask153, !dbg !31
  %cusan_alignedPtr155 = inttoptr i64 %cusan_alignedPtrInt154 to ptr, !dbg !31
  %cusan_exactSize156 = load i64, ptr %cusan_alignedPtr155, align 8, !dbg !31
  %cusan_bound157 = add i64 %cusan_rawPtrInt138, 4, !dbg !31
  %cusan_sizeBound158 = add i64 %cusan_alignedPtrInt154, %cusan_exactSize156, !dbg !31
  %cusan_isInvalid159 = icmp ugt i64 %cusan_bound157, %cusan_sizeBound158, !dbg !31
  %cusan_accessOff160 = sub i64 %cusan_rawPtrInt138, %cusan_alignedPtrInt154, !dbg !31
  %cusan_isInvalidLeft161 = icmp slt i64 %cusan_accessOff160, 8, !dbg !31
  %cusan_isInvalid162 = or i1 %cusan_isInvalid159, %cusan_isInvalidLeft161, !dbg !31
  %cusan_isInvalidFinal163 = or i1 %cusan_isInvalid162, %cusan_isInvalidPtr137, !dbg !31
  %cusan_isInvalidOrEpoch164 = or i1 %cusan_isInvalidFinal163, %cusan_isEpochInvalidOrPtr148, !dbg !31
  br i1 %cusan_isInvalidOrEpoch164, label %cusan_warn165, label %mem.cont166, !dbg !31, !prof !18

mem.cont166:                                      ; preds = %cusan_warn165, %mem.cont135
  %54 = load float, ptr %cusan_rawPtr139, align 4, !dbg !31, !tbaa !32, !cusan_instrumented !13
  %55 = fmul contract float %54, %54, !dbg !36
  %56 = fadd contract float %50, %55, !dbg !37
  %57 = add i32 %34, %38, !dbg !30
  %58 = sext i32 %57 to i64, !dbg !31
  %59 = getelementptr inbounds float, ptr %2, i64 %58, !dbg !31
  %cusan_origPtrInt42 = ptrtoint ptr %2 to i64, !dbg !31
  %cusan_gepPtrInt43 = ptrtoint ptr %59 to i64, !dbg !31
  %cusan_isLocalShifted44 = lshr i64 %cusan_origPtrInt42, 48, !dbg !31
  %cusan_isLocal45 = and i64 %cusan_isLocalShifted44, 1, !dbg !31
  %cusan_dynOff46 = mul i64 %cusan_isLocal45, 8, !dbg !31
  %cusan_dynOff47 = add i64 %cusan_dynOff46, 41, !dbg !31
  %cusan_tagPart48 = lshr i64 %cusan_origPtrInt42, %cusan_dynOff47, !dbg !31
  %cusan_tag49 = and i64 %cusan_tagPart48, 63, !dbg !31
  %cusan_shiftBaseSize50 = add i64 %cusan_tag49, 3, !dbg !31
  %cusan_leastBits51 = xor i64 %cusan_origPtrInt42, %cusan_gepPtrInt43, !dbg !31
  %cusan_isInvalid52 = lshr i64 %cusan_leastBits51, %cusan_shiftBaseSize50, !dbg !31
  %cusan_isInvalidCmp53 = icmp ugt i64 %cusan_isInvalid52, 0, !dbg !31
  %cusan_isInvalidZExt54 = zext i1 %cusan_isInvalidCmp53 to i64, !dbg !31
  %cusan_isInvalidShifted55 = shl i64 %cusan_isInvalidZExt54, 63, !dbg !31
  %cusan_newGEPInt56 = or i64 %cusan_gepPtrInt43, %cusan_isInvalidShifted55, !dbg !31
  %cusan_newGEP57 = inttoptr i64 %cusan_newGEPInt56 to ptr, !dbg !31
  %cusan_ptrInt167 = ptrtoint ptr %cusan_newGEP57 to i64, !dbg !31
  %cusan_isInvalidPtr168 = icmp uge i64 %cusan_ptrInt167, -9223372036854775808, !dbg !31
  %cusan_rawPtrInt169 = and i64 %cusan_ptrInt167, -1152640029630136321, !dbg !31
  %cusan_rawPtr170 = inttoptr i64 %cusan_rawPtrInt169 to ptr, !dbg !31
  %cusan_isLocalShifted171 = lshr i64 %cusan_ptrInt167, 48, !dbg !31
  %cusan_isLocal172 = and i64 %cusan_isLocalShifted171, 1, !dbg !31
  %cusan_dynOff173 = mul i64 %cusan_isLocal172, 8, !dbg !31
  %cusan_dynOff174 = add i64 %cusan_dynOff173, 41, !dbg !31
  %cusan_ptrEpoch175 = lshr i64 %cusan_ptrInt167, 54, !dbg !31
  %cusan_ptrEpochCast176 = trunc i64 %cusan_ptrEpoch175 to i8, !dbg !31
  %cusan_isEpochInvalid177 = icmp ugt i8 %cusan_ptrEpochCast176, %cusan_epochRem, !dbg !31
  %cusan_isLocali1178 = trunc i64 %cusan_isLocal172 to i1, !dbg !31
  %cusan_isEpochInvalidOrPtr179 = and i1 %cusan_isEpochInvalid177, %cusan_isLocali1178, !dbg !31
  %cusan_tagPart180 = lshr i64 %cusan_ptrInt167, %cusan_dynOff174, !dbg !31
  %cusan_tag181 = and i64 %cusan_tagPart180, 63, !dbg !31
  %cusan_alignMask182 = shl i64 8, %cusan_tag181, !dbg !31
  %cusan_alignMask183 = sub i64 %cusan_alignMask182, 1, !dbg !31
  %cusan_alignMask184 = xor i64 %cusan_alignMask183, -1, !dbg !31
  %cusan_alignedPtrInt185 = and i64 %cusan_rawPtrInt169, %cusan_alignMask184, !dbg !31
  %cusan_alignedPtr186 = inttoptr i64 %cusan_alignedPtrInt185 to ptr, !dbg !31
  %cusan_exactSize187 = load i64, ptr %cusan_alignedPtr186, align 8, !dbg !31
  %cusan_bound188 = add i64 %cusan_rawPtrInt169, 4, !dbg !31
  %cusan_sizeBound189 = add i64 %cusan_alignedPtrInt185, %cusan_exactSize187, !dbg !31
  %cusan_isInvalid190 = icmp ugt i64 %cusan_bound188, %cusan_sizeBound189, !dbg !31
  %cusan_accessOff191 = sub i64 %cusan_rawPtrInt169, %cusan_alignedPtrInt185, !dbg !31
  %cusan_isInvalidLeft192 = icmp slt i64 %cusan_accessOff191, 8, !dbg !31
  %cusan_isInvalid193 = or i1 %cusan_isInvalid190, %cusan_isInvalidLeft192, !dbg !31
  %cusan_isInvalidFinal194 = or i1 %cusan_isInvalid193, %cusan_isInvalidPtr168, !dbg !31
  %cusan_isInvalidOrEpoch195 = or i1 %cusan_isInvalidFinal194, %cusan_isEpochInvalidOrPtr179, !dbg !31
  br i1 %cusan_isInvalidOrEpoch195, label %cusan_warn196, label %mem.cont197, !dbg !31, !prof !18

mem.cont197:                                      ; preds = %cusan_warn196, %mem.cont166
  %60 = load float, ptr %cusan_rawPtr170, align 4, !dbg !31, !tbaa !32, !cusan_instrumented !13
  %61 = fmul contract float %60, %60, !dbg !36
  %62 = fadd contract float %56, %61, !dbg !37
  %63 = add nuw nsw i32 %36, 4, !dbg !38
  %64 = icmp eq i32 %63, %31, !dbg !28
  br i1 %64, label %.loopexit1.loopexit, label %35, !dbg !28, !llvm.loop !39

.loopexit1.loopexit:                              ; preds = %mem.cont197
  %.lcssa = phi float [ %62, %mem.cont197 ], !dbg !37
  %65 = and i32 %0, 2147483644, !dbg !28
  br label %.loopexit1, !dbg !28

.loopexit1:                                       ; preds = %.loopexit1.loopexit, %27
  %66 = phi float [ poison, %27 ], [ %.lcssa, %.loopexit1.loopexit ]
  %67 = phi i32 [ 0, %27 ], [ %65, %.loopexit1.loopexit ]
  %68 = phi float [ 0.000000e+00, %27 ], [ %.lcssa, %.loopexit1.loopexit ]
  %69 = icmp eq i32 %28, 0, !dbg !28
  br i1 %69, label %.loopexit, label %.preheader.preheader, !dbg !28

.preheader.preheader:                             ; preds = %.loopexit1
  br label %.preheader, !dbg !28

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont228
  %70 = phi i32 [ %80, %mem.cont228 ], [ %67, %.preheader.preheader ]
  %71 = phi float [ %79, %mem.cont228 ], [ %68, %.preheader.preheader ]
  %72 = phi i32 [ %81, %mem.cont228 ], [ 0, %.preheader.preheader ]
  %73 = shl nsw i32 %70, 13, !dbg !29
  %74 = add nsw i32 %73, %5, !dbg !30
  %75 = sext i32 %74 to i64, !dbg !31
  %76 = getelementptr inbounds float, ptr %2, i64 %75, !dbg !31
  %cusan_origPtrInt58 = ptrtoint ptr %2 to i64, !dbg !31
  %cusan_gepPtrInt59 = ptrtoint ptr %76 to i64, !dbg !31
  %cusan_isLocalShifted60 = lshr i64 %cusan_origPtrInt58, 48, !dbg !31
  %cusan_isLocal61 = and i64 %cusan_isLocalShifted60, 1, !dbg !31
  %cusan_dynOff62 = mul i64 %cusan_isLocal61, 8, !dbg !31
  %cusan_dynOff63 = add i64 %cusan_dynOff62, 41, !dbg !31
  %cusan_tagPart64 = lshr i64 %cusan_origPtrInt58, %cusan_dynOff63, !dbg !31
  %cusan_tag65 = and i64 %cusan_tagPart64, 63, !dbg !31
  %cusan_shiftBaseSize66 = add i64 %cusan_tag65, 3, !dbg !31
  %cusan_leastBits67 = xor i64 %cusan_origPtrInt58, %cusan_gepPtrInt59, !dbg !31
  %cusan_isInvalid68 = lshr i64 %cusan_leastBits67, %cusan_shiftBaseSize66, !dbg !31
  %cusan_isInvalidCmp69 = icmp ugt i64 %cusan_isInvalid68, 0, !dbg !31
  %cusan_isInvalidZExt70 = zext i1 %cusan_isInvalidCmp69 to i64, !dbg !31
  %cusan_isInvalidShifted71 = shl i64 %cusan_isInvalidZExt70, 63, !dbg !31
  %cusan_newGEPInt72 = or i64 %cusan_gepPtrInt59, %cusan_isInvalidShifted71, !dbg !31
  %cusan_newGEP73 = inttoptr i64 %cusan_newGEPInt72 to ptr, !dbg !31
  %cusan_ptrInt198 = ptrtoint ptr %cusan_newGEP73 to i64, !dbg !31
  %cusan_isInvalidPtr199 = icmp uge i64 %cusan_ptrInt198, -9223372036854775808, !dbg !31
  %cusan_rawPtrInt200 = and i64 %cusan_ptrInt198, -1152640029630136321, !dbg !31
  %cusan_rawPtr201 = inttoptr i64 %cusan_rawPtrInt200 to ptr, !dbg !31
  %cusan_isLocalShifted202 = lshr i64 %cusan_ptrInt198, 48, !dbg !31
  %cusan_isLocal203 = and i64 %cusan_isLocalShifted202, 1, !dbg !31
  %cusan_dynOff204 = mul i64 %cusan_isLocal203, 8, !dbg !31
  %cusan_dynOff205 = add i64 %cusan_dynOff204, 41, !dbg !31
  %cusan_ptrEpoch206 = lshr i64 %cusan_ptrInt198, 54, !dbg !31
  %cusan_ptrEpochCast207 = trunc i64 %cusan_ptrEpoch206 to i8, !dbg !31
  %cusan_isEpochInvalid208 = icmp ugt i8 %cusan_ptrEpochCast207, %cusan_epochRem, !dbg !31
  %cusan_isLocali1209 = trunc i64 %cusan_isLocal203 to i1, !dbg !31
  %cusan_isEpochInvalidOrPtr210 = and i1 %cusan_isEpochInvalid208, %cusan_isLocali1209, !dbg !31
  %cusan_tagPart211 = lshr i64 %cusan_ptrInt198, %cusan_dynOff205, !dbg !31
  %cusan_tag212 = and i64 %cusan_tagPart211, 63, !dbg !31
  %cusan_alignMask213 = shl i64 8, %cusan_tag212, !dbg !31
  %cusan_alignMask214 = sub i64 %cusan_alignMask213, 1, !dbg !31
  %cusan_alignMask215 = xor i64 %cusan_alignMask214, -1, !dbg !31
  %cusan_alignedPtrInt216 = and i64 %cusan_rawPtrInt200, %cusan_alignMask215, !dbg !31
  %cusan_alignedPtr217 = inttoptr i64 %cusan_alignedPtrInt216 to ptr, !dbg !31
  %cusan_exactSize218 = load i64, ptr %cusan_alignedPtr217, align 8, !dbg !31
  %cusan_bound219 = add i64 %cusan_rawPtrInt200, 4, !dbg !31
  %cusan_sizeBound220 = add i64 %cusan_alignedPtrInt216, %cusan_exactSize218, !dbg !31
  %cusan_isInvalid221 = icmp ugt i64 %cusan_bound219, %cusan_sizeBound220, !dbg !31
  %cusan_accessOff222 = sub i64 %cusan_rawPtrInt200, %cusan_alignedPtrInt216, !dbg !31
  %cusan_isInvalidLeft223 = icmp slt i64 %cusan_accessOff222, 8, !dbg !31
  %cusan_isInvalid224 = or i1 %cusan_isInvalid221, %cusan_isInvalidLeft223, !dbg !31
  %cusan_isInvalidFinal225 = or i1 %cusan_isInvalid224, %cusan_isInvalidPtr199, !dbg !31
  %cusan_isInvalidOrEpoch226 = or i1 %cusan_isInvalidFinal225, %cusan_isEpochInvalidOrPtr210, !dbg !31
  br i1 %cusan_isInvalidOrEpoch226, label %cusan_warn227, label %mem.cont228, !dbg !31, !prof !18

mem.cont228:                                      ; preds = %cusan_warn227, %.preheader
  %77 = load float, ptr %cusan_rawPtr201, align 4, !dbg !31, !tbaa !32, !cusan_instrumented !13
  %78 = fmul contract float %77, %77, !dbg !36
  %79 = fadd contract float %71, %78, !dbg !37
  %80 = add nuw nsw i32 %70, 1, !dbg !38
  %81 = add nuw nsw i32 %72, 1, !dbg !28
  %82 = icmp eq i32 %81, %28, !dbg !28
  br i1 %82, label %.loopexit.loopexit, label %.preheader, !dbg !28, !llvm.loop !42

.loopexit.loopexit:                               ; preds = %mem.cont228
  br label %.loopexit, !dbg !44

.loopexit:                                        ; preds = %.loopexit.loopexit, %.loopexit1, %25
  %83 = phi float [ 0.000000e+00, %25 ], [ %66, %.loopexit1 ], [ %79, %.loopexit.loopexit ], !dbg !51
  %84 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %83) #7, !dbg !44
  %85 = mul nsw i32 %5, 8193, !dbg !52
  %86 = sext i32 %85 to i64, !dbg !53
  %87 = getelementptr inbounds float, ptr %3, i64 %86, !dbg !53
  %cusan_origPtrInt74 = ptrtoint ptr %3 to i64, !dbg !54
  %cusan_gepPtrInt75 = ptrtoint ptr %87 to i64, !dbg !54
  %cusan_isLocalShifted76 = lshr i64 %cusan_origPtrInt74, 48, !dbg !54
  %cusan_isLocal77 = and i64 %cusan_isLocalShifted76, 1, !dbg !54
  %cusan_dynOff78 = mul i64 %cusan_isLocal77, 8, !dbg !54
  %cusan_dynOff79 = add i64 %cusan_dynOff78, 41, !dbg !54
  %cusan_tagPart80 = lshr i64 %cusan_origPtrInt74, %cusan_dynOff79, !dbg !54
  %cusan_tag81 = and i64 %cusan_tagPart80, 63, !dbg !54
  %cusan_shiftBaseSize82 = add i64 %cusan_tag81, 3, !dbg !54
  %cusan_leastBits83 = xor i64 %cusan_origPtrInt74, %cusan_gepPtrInt75, !dbg !54
  %cusan_isInvalid84 = lshr i64 %cusan_leastBits83, %cusan_shiftBaseSize82, !dbg !54
  %cusan_isInvalidCmp85 = icmp ugt i64 %cusan_isInvalid84, 0, !dbg !54
  %cusan_isInvalidZExt86 = zext i1 %cusan_isInvalidCmp85 to i64, !dbg !54
  %cusan_isInvalidShifted87 = shl i64 %cusan_isInvalidZExt86, 63, !dbg !54
  %cusan_newGEPInt88 = or i64 %cusan_gepPtrInt75, %cusan_isInvalidShifted87, !dbg !54
  %cusan_newGEP89 = inttoptr i64 %cusan_newGEPInt88 to ptr, !dbg !54
  %cusan_ptrInt229 = ptrtoint ptr %cusan_newGEP89 to i64, !dbg !54
  %cusan_isInvalidPtr230 = icmp uge i64 %cusan_ptrInt229, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt231 = and i64 %cusan_ptrInt229, -1152640029630136321, !dbg !54
  %cusan_rawPtr232 = inttoptr i64 %cusan_rawPtrInt231 to ptr, !dbg !54
  %cusan_isLocalShifted233 = lshr i64 %cusan_ptrInt229, 48, !dbg !54
  %cusan_isLocal234 = and i64 %cusan_isLocalShifted233, 1, !dbg !54
  %cusan_dynOff235 = mul i64 %cusan_isLocal234, 8, !dbg !54
  %cusan_dynOff236 = add i64 %cusan_dynOff235, 41, !dbg !54
  %cusan_ptrEpoch237 = lshr i64 %cusan_ptrInt229, 54, !dbg !54
  %cusan_ptrEpochCast238 = trunc i64 %cusan_ptrEpoch237 to i8, !dbg !54
  %cusan_isEpochInvalid239 = icmp ugt i8 %cusan_ptrEpochCast238, %cusan_epochRem, !dbg !54
  %cusan_isLocali1240 = trunc i64 %cusan_isLocal234 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr241 = and i1 %cusan_isEpochInvalid239, %cusan_isLocali1240, !dbg !54
  %cusan_tagPart242 = lshr i64 %cusan_ptrInt229, %cusan_dynOff236, !dbg !54
  %cusan_tag243 = and i64 %cusan_tagPart242, 63, !dbg !54
  %cusan_alignMask244 = shl i64 8, %cusan_tag243, !dbg !54
  %cusan_alignMask245 = sub i64 %cusan_alignMask244, 1, !dbg !54
  %cusan_alignMask246 = xor i64 %cusan_alignMask245, -1, !dbg !54
  %cusan_alignedPtrInt247 = and i64 %cusan_rawPtrInt231, %cusan_alignMask246, !dbg !54
  %cusan_alignedPtr248 = inttoptr i64 %cusan_alignedPtrInt247 to ptr, !dbg !54
  %cusan_exactSize249 = load i64, ptr %cusan_alignedPtr248, align 8, !dbg !54
  %cusan_bound250 = add i64 %cusan_rawPtrInt231, 4, !dbg !54
  %cusan_sizeBound251 = add i64 %cusan_alignedPtrInt247, %cusan_exactSize249, !dbg !54
  %cusan_isInvalid252 = icmp ugt i64 %cusan_bound250, %cusan_sizeBound251, !dbg !54
  %cusan_accessOff253 = sub i64 %cusan_rawPtrInt231, %cusan_alignedPtrInt247, !dbg !54
  %cusan_isInvalidLeft254 = icmp slt i64 %cusan_accessOff253, 8, !dbg !54
  %cusan_isInvalid255 = or i1 %cusan_isInvalid252, %cusan_isInvalidLeft254, !dbg !54
  %cusan_isInvalidFinal256 = or i1 %cusan_isInvalid255, %cusan_isInvalidPtr230, !dbg !54
  %cusan_isInvalidOrEpoch257 = or i1 %cusan_isInvalidFinal256, %cusan_isEpochInvalidOrPtr241, !dbg !54
  br i1 %cusan_isInvalidOrEpoch257, label %cusan_warn258, label %mem.cont259, !dbg !54, !prof !18

mem.cont259:                                      ; preds = %cusan_warn258, %.loopexit
  store float %84, ptr %cusan_rawPtr232, align 4, !dbg !54, !tbaa !32, !cusan_instrumented !13
  br label %88, !dbg !55

88:                                               ; preds = %mem.cont259, %mem.cont
  ret void, !dbg !56

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn103:                                    ; preds = %35
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !31, !cusan_instrumented !13
  br label %mem.cont104, !dbg !31

cusan_warn134:                                    ; preds = %mem.cont104
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !31, !cusan_instrumented !13
  br label %mem.cont135, !dbg !31

cusan_warn165:                                    ; preds = %mem.cont135
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !31, !cusan_instrumented !13
  br label %mem.cont166, !dbg !31

cusan_warn196:                                    ; preds = %mem.cont166
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !31, !cusan_instrumented !13
  br label %mem.cont197, !dbg !31

cusan_warn227:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !31, !cusan_instrumented !13
  br label %mem.cont228, !dbg !31

cusan_warn258:                                    ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !13
  br label %mem.cont259, !dbg !54
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z19gramschmidt_kernel2iiPfS_S_i(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4, i32 noundef %5) local_unnamed_addr #1 !dbg !57 {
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
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !58
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !58
  %9 = add i32 %8, %7, !dbg !58
  %10 = add i32 %cusan_tid_x, %9, !dbg !58
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !58
  %12 = mul i32 %cusan_blk_z, %11, !dbg !58
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !58
  %14 = add i32 %13, %12, !dbg !58
  %15 = add i32 %cusan_blk_x, %14, !dbg !58
  %16 = mul i32 %15, %blockSize, !dbg !58
  %17 = add i32 %10, %16, !dbg !58
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !58
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !58
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !58
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !58
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !58
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !58
  %18 = add i64 %cusan_lowerV, 1, !dbg !58
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !58
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !58
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !58
  %cusan_isInvalid34 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !58
  br i1 %cusan_isInvalid34, label %cusan_warn, label %mem.cont, !dbg !58, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !58
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !58
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !58
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !58
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !60
  %21 = mul i32 %19, %20, !dbg !62
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !63
  %23 = add i32 %21, %22, !dbg !65
  %24 = icmp slt i32 %23, %0, !dbg !66
  br i1 %24, label %25, label %37, !dbg !66

25:                                               ; preds = %mem.cont
  %26 = shl nsw i32 %23, 13, !dbg !67
  %27 = add nsw i32 %5, %26, !dbg !68
  %28 = sext i32 %27 to i64, !dbg !69
  %29 = getelementptr inbounds float, ptr %2, i64 %28, !dbg !69
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !69
  %cusan_gepPtrInt = ptrtoint ptr %29 to i64, !dbg !69
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !69
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !69
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !69
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !69
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !69
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !69
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !69
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !69
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !69
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !69
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !69
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !69
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !69
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !69
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !69
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !69
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !69
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !69
  %cusan_isLocalShifted35 = lshr i64 %cusan_ptrInt, 48, !dbg !69
  %cusan_isLocal36 = and i64 %cusan_isLocalShifted35, 1, !dbg !69
  %cusan_dynOff37 = mul i64 %cusan_isLocal36, 8, !dbg !69
  %cusan_dynOff38 = add i64 %cusan_dynOff37, 41, !dbg !69
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !69
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !69
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !69
  %cusan_isLocali1 = trunc i64 %cusan_isLocal36 to i1, !dbg !69
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !69
  %cusan_tagPart39 = lshr i64 %cusan_ptrInt, %cusan_dynOff38, !dbg !69
  %cusan_tag40 = and i64 %cusan_tagPart39, 63, !dbg !69
  %cusan_alignMask = shl i64 8, %cusan_tag40, !dbg !69
  %cusan_alignMask41 = sub i64 %cusan_alignMask, 1, !dbg !69
  %cusan_alignMask42 = xor i64 %cusan_alignMask41, -1, !dbg !69
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask42, !dbg !69
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !69
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !69
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !69
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !69
  %cusan_isInvalid43 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !69
  %cusan_accessOff44 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !69
  %cusan_isInvalidLeft45 = icmp slt i64 %cusan_accessOff44, 8, !dbg !69
  %cusan_isInvalid46 = or i1 %cusan_isInvalid43, %cusan_isInvalidLeft45, !dbg !69
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid46, %cusan_isInvalidPtr, !dbg !69
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !69
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn47, label %mem.cont48, !dbg !69, !prof !18

mem.cont48:                                       ; preds = %cusan_warn47, %25
  %30 = load float, ptr %cusan_rawPtr, align 4, !dbg !69, !tbaa !32, !cusan_instrumented !13
  %31 = mul nsw i32 %5, 8193, !dbg !70
  %32 = sext i32 %31 to i64, !dbg !71
  %33 = getelementptr inbounds float, ptr %3, i64 %32, !dbg !71
  %cusan_origPtrInt2 = ptrtoint ptr %3 to i64, !dbg !71
  %cusan_gepPtrInt3 = ptrtoint ptr %33 to i64, !dbg !71
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !71
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !71
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !71
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !71
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !71
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !71
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !71
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !71
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !71
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !71
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !71
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !71
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !71
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !71
  %cusan_ptrInt49 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !71
  %cusan_isInvalidPtr50 = icmp uge i64 %cusan_ptrInt49, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt51 = and i64 %cusan_ptrInt49, -1152640029630136321, !dbg !71
  %cusan_rawPtr52 = inttoptr i64 %cusan_rawPtrInt51 to ptr, !dbg !71
  %cusan_isLocalShifted53 = lshr i64 %cusan_ptrInt49, 48, !dbg !71
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !71
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !71
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !71
  %cusan_ptrEpoch57 = lshr i64 %cusan_ptrInt49, 54, !dbg !71
  %cusan_ptrEpochCast58 = trunc i64 %cusan_ptrEpoch57 to i8, !dbg !71
  %cusan_isEpochInvalid59 = icmp ugt i8 %cusan_ptrEpochCast58, %cusan_epochRem, !dbg !71
  %cusan_isLocali160 = trunc i64 %cusan_isLocal54 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr61 = and i1 %cusan_isEpochInvalid59, %cusan_isLocali160, !dbg !71
  %cusan_tagPart62 = lshr i64 %cusan_ptrInt49, %cusan_dynOff56, !dbg !71
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !71
  %cusan_alignMask64 = shl i64 8, %cusan_tag63, !dbg !71
  %cusan_alignMask65 = sub i64 %cusan_alignMask64, 1, !dbg !71
  %cusan_alignMask66 = xor i64 %cusan_alignMask65, -1, !dbg !71
  %cusan_alignedPtrInt67 = and i64 %cusan_rawPtrInt51, %cusan_alignMask66, !dbg !71
  %cusan_alignedPtr68 = inttoptr i64 %cusan_alignedPtrInt67 to ptr, !dbg !71
  %cusan_exactSize69 = load i64, ptr %cusan_alignedPtr68, align 8, !dbg !71
  %cusan_bound70 = add i64 %cusan_rawPtrInt51, 4, !dbg !71
  %cusan_sizeBound71 = add i64 %cusan_alignedPtrInt67, %cusan_exactSize69, !dbg !71
  %cusan_isInvalid72 = icmp ugt i64 %cusan_bound70, %cusan_sizeBound71, !dbg !71
  %cusan_accessOff73 = sub i64 %cusan_rawPtrInt51, %cusan_alignedPtrInt67, !dbg !71
  %cusan_isInvalidLeft74 = icmp slt i64 %cusan_accessOff73, 8, !dbg !71
  %cusan_isInvalid75 = or i1 %cusan_isInvalid72, %cusan_isInvalidLeft74, !dbg !71
  %cusan_isInvalidFinal76 = or i1 %cusan_isInvalid75, %cusan_isInvalidPtr50, !dbg !71
  %cusan_isInvalidOrEpoch77 = or i1 %cusan_isInvalidFinal76, %cusan_isEpochInvalidOrPtr61, !dbg !71
  br i1 %cusan_isInvalidOrEpoch77, label %cusan_warn78, label %mem.cont79, !dbg !71, !prof !18

mem.cont79:                                       ; preds = %cusan_warn78, %mem.cont48
  %34 = load float, ptr %cusan_rawPtr52, align 4, !dbg !71, !tbaa !32, !cusan_instrumented !13
  %35 = fdiv contract float %30, %34, !dbg !72
  %36 = getelementptr inbounds float, ptr %4, i64 %28, !dbg !73
  %cusan_origPtrInt18 = ptrtoint ptr %4 to i64, !dbg !74
  %cusan_gepPtrInt19 = ptrtoint ptr %36 to i64, !dbg !74
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !74
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !74
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !74
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !74
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !74
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !74
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !74
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !74
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !74
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !74
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !74
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !74
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !74
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !74
  %cusan_ptrInt80 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !74
  %cusan_isInvalidPtr81 = icmp uge i64 %cusan_ptrInt80, -9223372036854775808, !dbg !74
  %cusan_rawPtrInt82 = and i64 %cusan_ptrInt80, -1152640029630136321, !dbg !74
  %cusan_rawPtr83 = inttoptr i64 %cusan_rawPtrInt82 to ptr, !dbg !74
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt80, 48, !dbg !74
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !74
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !74
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !74
  %cusan_ptrEpoch88 = lshr i64 %cusan_ptrInt80, 54, !dbg !74
  %cusan_ptrEpochCast89 = trunc i64 %cusan_ptrEpoch88 to i8, !dbg !74
  %cusan_isEpochInvalid90 = icmp ugt i8 %cusan_ptrEpochCast89, %cusan_epochRem, !dbg !74
  %cusan_isLocali191 = trunc i64 %cusan_isLocal85 to i1, !dbg !74
  %cusan_isEpochInvalidOrPtr92 = and i1 %cusan_isEpochInvalid90, %cusan_isLocali191, !dbg !74
  %cusan_tagPart93 = lshr i64 %cusan_ptrInt80, %cusan_dynOff87, !dbg !74
  %cusan_tag94 = and i64 %cusan_tagPart93, 63, !dbg !74
  %cusan_alignMask95 = shl i64 8, %cusan_tag94, !dbg !74
  %cusan_alignMask96 = sub i64 %cusan_alignMask95, 1, !dbg !74
  %cusan_alignMask97 = xor i64 %cusan_alignMask96, -1, !dbg !74
  %cusan_alignedPtrInt98 = and i64 %cusan_rawPtrInt82, %cusan_alignMask97, !dbg !74
  %cusan_alignedPtr99 = inttoptr i64 %cusan_alignedPtrInt98 to ptr, !dbg !74
  %cusan_exactSize100 = load i64, ptr %cusan_alignedPtr99, align 8, !dbg !74
  %cusan_bound101 = add i64 %cusan_rawPtrInt82, 4, !dbg !74
  %cusan_sizeBound102 = add i64 %cusan_alignedPtrInt98, %cusan_exactSize100, !dbg !74
  %cusan_isInvalid103 = icmp ugt i64 %cusan_bound101, %cusan_sizeBound102, !dbg !74
  %cusan_accessOff104 = sub i64 %cusan_rawPtrInt82, %cusan_alignedPtrInt98, !dbg !74
  %cusan_isInvalidLeft105 = icmp slt i64 %cusan_accessOff104, 8, !dbg !74
  %cusan_isInvalid106 = or i1 %cusan_isInvalid103, %cusan_isInvalidLeft105, !dbg !74
  %cusan_isInvalidFinal107 = or i1 %cusan_isInvalid106, %cusan_isInvalidPtr81, !dbg !74
  %cusan_isInvalidOrEpoch108 = or i1 %cusan_isInvalidFinal107, %cusan_isEpochInvalidOrPtr92, !dbg !74
  br i1 %cusan_isInvalidOrEpoch108, label %cusan_warn109, label %mem.cont110, !dbg !74, !prof !18

mem.cont110:                                      ; preds = %cusan_warn109, %mem.cont79
  store float %35, ptr %cusan_rawPtr83, align 4, !dbg !74, !tbaa !32, !cusan_instrumented !13
  br label %37, !dbg !75

37:                                               ; preds = %mem.cont110, %mem.cont
  ret void, !dbg !76

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !13
  br label %mem.cont, !dbg !58

cusan_warn47:                                     ; preds = %25
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !69, !cusan_instrumented !13
  br label %mem.cont48, !dbg !69

cusan_warn78:                                     ; preds = %mem.cont48
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !13
  br label %mem.cont79, !dbg !71

cusan_warn109:                                    ; preds = %mem.cont79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !74, !cusan_instrumented !13
  br label %mem.cont110, !dbg !74
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z19gramschmidt_kernel3iiPfS_S_i(i32 noundef %0, i32 noundef %1, ptr noundef captures(none) %2, ptr noundef captures(none) %3, ptr noundef readonly captures(none) %4, i32 noundef %5) local_unnamed_addr #2 !dbg !77 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !78
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !78
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !78
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !78
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !78
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !78
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !78
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !78
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !78
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !78
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !78
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !78
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !78
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !78
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !78
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !78
  %9 = add i32 %8, %7, !dbg !78
  %10 = add i32 %cusan_tid_x, %9, !dbg !78
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !78
  %12 = mul i32 %cusan_blk_z, %11, !dbg !78
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !78
  %14 = add i32 %13, %12, !dbg !78
  %15 = add i32 %cusan_blk_x, %14, !dbg !78
  %16 = mul i32 %15, %blockSize, !dbg !78
  %17 = add i32 %10, %16, !dbg !78
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !78
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !78
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !78
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !78
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !78
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !78
  %18 = add i64 %cusan_lowerV, 1, !dbg !78
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !78
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !78
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !78
  %cusan_isInvalid208 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !78
  br i1 %cusan_isInvalid208, label %cusan_warn, label %mem.cont, !dbg !78, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !78
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !78
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !78
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !78
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !80
  %21 = mul i32 %19, %20, !dbg !82
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !83
  %23 = add i32 %21, %22, !dbg !85
  %24 = icmp sgt i32 %23, %5, !dbg !86
  %25 = icmp slt i32 %23, %1
  %26 = and i1 %25, %24, !dbg !87
  br i1 %26, label %27, label %129, !dbg !87

27:                                               ; preds = %mem.cont
  %28 = shl nsw i32 %5, 13, !dbg !88
  %29 = add nsw i32 %28, %23, !dbg !89
  %30 = sext i32 %29 to i64, !dbg !90
  %31 = getelementptr inbounds float, ptr %3, i64 %30, !dbg !90
  %cusan_origPtrInt = ptrtoint ptr %3 to i64, !dbg !91
  %cusan_gepPtrInt = ptrtoint ptr %31 to i64, !dbg !91
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !91
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !91
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !91
  %cusan_dynOff15 = add i64 %cusan_dynOff, 41, !dbg !91
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff15, !dbg !91
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !91
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !91
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !91
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !91
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !91
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !91
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !91
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !91
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !91
  %cusan_ptrInt = ptrtoint ptr %31 to i64, !dbg !91
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !91
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !91
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !91
  %cusan_isLocalShifted209 = lshr i64 %cusan_ptrInt, 48, !dbg !91
  %cusan_isLocal210 = and i64 %cusan_isLocalShifted209, 1, !dbg !91
  %cusan_dynOff211 = mul i64 %cusan_isLocal210, 8, !dbg !91
  %cusan_dynOff212 = add i64 %cusan_dynOff211, 41, !dbg !91
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !91
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !91
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !91
  %cusan_isLocali1 = trunc i64 %cusan_isLocal210 to i1, !dbg !91
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !91
  %cusan_tagPart213 = lshr i64 %cusan_ptrInt, %cusan_dynOff212, !dbg !91
  %cusan_tag214 = and i64 %cusan_tagPart213, 63, !dbg !91
  %cusan_alignMask = shl i64 8, %cusan_tag214, !dbg !91
  %cusan_alignMask215 = sub i64 %cusan_alignMask, 1, !dbg !91
  %cusan_alignMask216 = xor i64 %cusan_alignMask215, -1, !dbg !91
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask216, !dbg !91
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !91
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !91
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !91
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !91
  %cusan_isInvalid217 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !91
  %cusan_accessOff218 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !91
  %cusan_isInvalidLeft219 = icmp slt i64 %cusan_accessOff218, 8, !dbg !91
  %cusan_isInvalid220 = or i1 %cusan_isInvalid217, %cusan_isInvalidLeft219, !dbg !91
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid220, %cusan_isInvalidPtr, !dbg !91
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !91
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn221, label %mem.cont222, !dbg !91, !prof !18

mem.cont222:                                      ; preds = %cusan_warn221, %27
  store float 0.000000e+00, ptr %cusan_rawPtr, align 4, !dbg !91, !tbaa !32, !cusan_instrumented !13
  %32 = icmp sgt i32 %0, 0, !dbg !92
  br i1 %32, label %33, label %129, !dbg !93

33:                                               ; preds = %mem.cont222
  %34 = and i32 %0, 1, !dbg !93
  %35 = icmp eq i32 %0, 1, !dbg !93
  br i1 %35, label %67, label %36, !dbg !93

36:                                               ; preds = %33
  %37 = and i32 %0, 2147483646, !dbg !93
  br label %38, !dbg !93

38:                                               ; preds = %mem.cont408, %36
  %39 = phi float [ 0.000000e+00, %36 ], [ %62, %mem.cont408 ], !dbg !94
  %40 = phi i32 [ 0, %36 ], [ %63, %mem.cont408 ]
  %41 = shl nsw i32 %40, 13, !dbg !94
  %42 = add nsw i32 %41, %5, !dbg !95
  %43 = sext i32 %42 to i64, !dbg !96
  %44 = getelementptr inbounds float, ptr %4, i64 %43, !dbg !96
  %cusan_origPtrInt16 = ptrtoint ptr %4 to i64, !dbg !96
  %cusan_gepPtrInt17 = ptrtoint ptr %44 to i64, !dbg !96
  %cusan_isLocalShifted18 = lshr i64 %cusan_origPtrInt16, 48, !dbg !96
  %cusan_isLocal19 = and i64 %cusan_isLocalShifted18, 1, !dbg !96
  %cusan_dynOff20 = mul i64 %cusan_isLocal19, 8, !dbg !96
  %cusan_dynOff21 = add i64 %cusan_dynOff20, 41, !dbg !96
  %cusan_tagPart22 = lshr i64 %cusan_origPtrInt16, %cusan_dynOff21, !dbg !96
  %cusan_tag23 = and i64 %cusan_tagPart22, 63, !dbg !96
  %cusan_shiftBaseSize24 = add i64 %cusan_tag23, 3, !dbg !96
  %cusan_leastBits25 = xor i64 %cusan_origPtrInt16, %cusan_gepPtrInt17, !dbg !96
  %cusan_isInvalid26 = lshr i64 %cusan_leastBits25, %cusan_shiftBaseSize24, !dbg !96
  %cusan_isInvalidCmp27 = icmp ugt i64 %cusan_isInvalid26, 0, !dbg !96
  %cusan_isInvalidZExt28 = zext i1 %cusan_isInvalidCmp27 to i64, !dbg !96
  %cusan_isInvalidShifted29 = shl i64 %cusan_isInvalidZExt28, 63, !dbg !96
  %cusan_newGEPInt30 = or i64 %cusan_gepPtrInt17, %cusan_isInvalidShifted29, !dbg !96
  %cusan_newGEP31 = inttoptr i64 %cusan_newGEPInt30 to ptr, !dbg !96
  %cusan_ptrInt223 = ptrtoint ptr %cusan_newGEP31 to i64, !dbg !96
  %cusan_isInvalidPtr224 = icmp uge i64 %cusan_ptrInt223, -9223372036854775808, !dbg !96
  %cusan_rawPtrInt225 = and i64 %cusan_ptrInt223, -1152640029630136321, !dbg !96
  %cusan_rawPtr226 = inttoptr i64 %cusan_rawPtrInt225 to ptr, !dbg !96
  %cusan_isLocalShifted227 = lshr i64 %cusan_ptrInt223, 48, !dbg !96
  %cusan_isLocal228 = and i64 %cusan_isLocalShifted227, 1, !dbg !96
  %cusan_dynOff229 = mul i64 %cusan_isLocal228, 8, !dbg !96
  %cusan_dynOff230 = add i64 %cusan_dynOff229, 41, !dbg !96
  %cusan_ptrEpoch231 = lshr i64 %cusan_ptrInt223, 54, !dbg !96
  %cusan_ptrEpochCast232 = trunc i64 %cusan_ptrEpoch231 to i8, !dbg !96
  %cusan_isEpochInvalid233 = icmp ugt i8 %cusan_ptrEpochCast232, %cusan_epochRem, !dbg !96
  %cusan_isLocali1234 = trunc i64 %cusan_isLocal228 to i1, !dbg !96
  %cusan_isEpochInvalidOrPtr235 = and i1 %cusan_isEpochInvalid233, %cusan_isLocali1234, !dbg !96
  %cusan_tagPart236 = lshr i64 %cusan_ptrInt223, %cusan_dynOff230, !dbg !96
  %cusan_tag237 = and i64 %cusan_tagPart236, 63, !dbg !96
  %cusan_alignMask238 = shl i64 8, %cusan_tag237, !dbg !96
  %cusan_alignMask239 = sub i64 %cusan_alignMask238, 1, !dbg !96
  %cusan_alignMask240 = xor i64 %cusan_alignMask239, -1, !dbg !96
  %cusan_alignedPtrInt241 = and i64 %cusan_rawPtrInt225, %cusan_alignMask240, !dbg !96
  %cusan_alignedPtr242 = inttoptr i64 %cusan_alignedPtrInt241 to ptr, !dbg !96
  %cusan_exactSize243 = load i64, ptr %cusan_alignedPtr242, align 8, !dbg !96
  %cusan_bound244 = add i64 %cusan_rawPtrInt225, 4, !dbg !96
  %cusan_sizeBound245 = add i64 %cusan_alignedPtrInt241, %cusan_exactSize243, !dbg !96
  %cusan_isInvalid246 = icmp ugt i64 %cusan_bound244, %cusan_sizeBound245, !dbg !96
  %cusan_accessOff247 = sub i64 %cusan_rawPtrInt225, %cusan_alignedPtrInt241, !dbg !96
  %cusan_isInvalidLeft248 = icmp slt i64 %cusan_accessOff247, 8, !dbg !96
  %cusan_isInvalid249 = or i1 %cusan_isInvalid246, %cusan_isInvalidLeft248, !dbg !96
  %cusan_isInvalidFinal250 = or i1 %cusan_isInvalid249, %cusan_isInvalidPtr224, !dbg !96
  %cusan_isInvalidOrEpoch251 = or i1 %cusan_isInvalidFinal250, %cusan_isEpochInvalidOrPtr235, !dbg !96
  br i1 %cusan_isInvalidOrEpoch251, label %cusan_warn252, label %mem.cont253, !dbg !96, !prof !18

mem.cont253:                                      ; preds = %cusan_warn252, %38
  %45 = load float, ptr %cusan_rawPtr226, align 4, !dbg !96, !tbaa !32, !cusan_instrumented !13
  %46 = add nsw i32 %41, %23, !dbg !97
  %47 = sext i32 %46 to i64, !dbg !98
  %48 = getelementptr inbounds float, ptr %2, i64 %47, !dbg !98
  %cusan_origPtrInt32 = ptrtoint ptr %2 to i64, !dbg !98
  %cusan_gepPtrInt33 = ptrtoint ptr %48 to i64, !dbg !98
  %cusan_isLocalShifted34 = lshr i64 %cusan_origPtrInt32, 48, !dbg !98
  %cusan_isLocal35 = and i64 %cusan_isLocalShifted34, 1, !dbg !98
  %cusan_dynOff36 = mul i64 %cusan_isLocal35, 8, !dbg !98
  %cusan_dynOff37 = add i64 %cusan_dynOff36, 41, !dbg !98
  %cusan_tagPart38 = lshr i64 %cusan_origPtrInt32, %cusan_dynOff37, !dbg !98
  %cusan_tag39 = and i64 %cusan_tagPart38, 63, !dbg !98
  %cusan_shiftBaseSize40 = add i64 %cusan_tag39, 3, !dbg !98
  %cusan_leastBits41 = xor i64 %cusan_origPtrInt32, %cusan_gepPtrInt33, !dbg !98
  %cusan_isInvalid42 = lshr i64 %cusan_leastBits41, %cusan_shiftBaseSize40, !dbg !98
  %cusan_isInvalidCmp43 = icmp ugt i64 %cusan_isInvalid42, 0, !dbg !98
  %cusan_isInvalidZExt44 = zext i1 %cusan_isInvalidCmp43 to i64, !dbg !98
  %cusan_isInvalidShifted45 = shl i64 %cusan_isInvalidZExt44, 63, !dbg !98
  %cusan_newGEPInt46 = or i64 %cusan_gepPtrInt33, %cusan_isInvalidShifted45, !dbg !98
  %cusan_newGEP47 = inttoptr i64 %cusan_newGEPInt46 to ptr, !dbg !98
  %cusan_ptrInt254 = ptrtoint ptr %cusan_newGEP47 to i64, !dbg !98
  %cusan_isInvalidPtr255 = icmp uge i64 %cusan_ptrInt254, -9223372036854775808, !dbg !98
  %cusan_rawPtrInt256 = and i64 %cusan_ptrInt254, -1152640029630136321, !dbg !98
  %cusan_rawPtr257 = inttoptr i64 %cusan_rawPtrInt256 to ptr, !dbg !98
  %cusan_isLocalShifted258 = lshr i64 %cusan_ptrInt254, 48, !dbg !98
  %cusan_isLocal259 = and i64 %cusan_isLocalShifted258, 1, !dbg !98
  %cusan_dynOff260 = mul i64 %cusan_isLocal259, 8, !dbg !98
  %cusan_dynOff261 = add i64 %cusan_dynOff260, 41, !dbg !98
  %cusan_ptrEpoch262 = lshr i64 %cusan_ptrInt254, 54, !dbg !98
  %cusan_ptrEpochCast263 = trunc i64 %cusan_ptrEpoch262 to i8, !dbg !98
  %cusan_isEpochInvalid264 = icmp ugt i8 %cusan_ptrEpochCast263, %cusan_epochRem, !dbg !98
  %cusan_isLocali1265 = trunc i64 %cusan_isLocal259 to i1, !dbg !98
  %cusan_isEpochInvalidOrPtr266 = and i1 %cusan_isEpochInvalid264, %cusan_isLocali1265, !dbg !98
  %cusan_tagPart267 = lshr i64 %cusan_ptrInt254, %cusan_dynOff261, !dbg !98
  %cusan_tag268 = and i64 %cusan_tagPart267, 63, !dbg !98
  %cusan_alignMask269 = shl i64 8, %cusan_tag268, !dbg !98
  %cusan_alignMask270 = sub i64 %cusan_alignMask269, 1, !dbg !98
  %cusan_alignMask271 = xor i64 %cusan_alignMask270, -1, !dbg !98
  %cusan_alignedPtrInt272 = and i64 %cusan_rawPtrInt256, %cusan_alignMask271, !dbg !98
  %cusan_alignedPtr273 = inttoptr i64 %cusan_alignedPtrInt272 to ptr, !dbg !98
  %cusan_exactSize274 = load i64, ptr %cusan_alignedPtr273, align 8, !dbg !98
  %cusan_bound275 = add i64 %cusan_rawPtrInt256, 4, !dbg !98
  %cusan_sizeBound276 = add i64 %cusan_alignedPtrInt272, %cusan_exactSize274, !dbg !98
  %cusan_isInvalid277 = icmp ugt i64 %cusan_bound275, %cusan_sizeBound276, !dbg !98
  %cusan_accessOff278 = sub i64 %cusan_rawPtrInt256, %cusan_alignedPtrInt272, !dbg !98
  %cusan_isInvalidLeft279 = icmp slt i64 %cusan_accessOff278, 8, !dbg !98
  %cusan_isInvalid280 = or i1 %cusan_isInvalid277, %cusan_isInvalidLeft279, !dbg !98
  %cusan_isInvalidFinal281 = or i1 %cusan_isInvalid280, %cusan_isInvalidPtr255, !dbg !98
  %cusan_isInvalidOrEpoch282 = or i1 %cusan_isInvalidFinal281, %cusan_isEpochInvalidOrPtr266, !dbg !98
  br i1 %cusan_isInvalidOrEpoch282, label %cusan_warn283, label %mem.cont284, !dbg !98, !prof !18

mem.cont284:                                      ; preds = %cusan_warn283, %mem.cont253
  %49 = load float, ptr %cusan_rawPtr257, align 4, !dbg !98, !tbaa !32, !cusan_instrumented !13
  %50 = fmul contract float %45, %49, !dbg !99
  %51 = fadd contract float %39, %50, !dbg !100
  %cusan_ptrInt285 = ptrtoint ptr %31 to i64, !dbg !100
  %cusan_isInvalidPtr286 = icmp uge i64 %cusan_ptrInt285, -9223372036854775808, !dbg !100
  %cusan_rawPtrInt287 = and i64 %cusan_ptrInt285, -1152640029630136321, !dbg !100
  %cusan_rawPtr288 = inttoptr i64 %cusan_rawPtrInt287 to ptr, !dbg !100
  %cusan_isLocalShifted289 = lshr i64 %cusan_ptrInt285, 48, !dbg !100
  %cusan_isLocal290 = and i64 %cusan_isLocalShifted289, 1, !dbg !100
  %cusan_dynOff291 = mul i64 %cusan_isLocal290, 8, !dbg !100
  %cusan_dynOff292 = add i64 %cusan_dynOff291, 41, !dbg !100
  %cusan_ptrEpoch293 = lshr i64 %cusan_ptrInt285, 54, !dbg !100
  %cusan_ptrEpochCast294 = trunc i64 %cusan_ptrEpoch293 to i8, !dbg !100
  %cusan_isEpochInvalid295 = icmp ugt i8 %cusan_ptrEpochCast294, %cusan_epochRem, !dbg !100
  %cusan_isLocali1296 = trunc i64 %cusan_isLocal290 to i1, !dbg !100
  %cusan_isEpochInvalidOrPtr297 = and i1 %cusan_isEpochInvalid295, %cusan_isLocali1296, !dbg !100
  %cusan_tagPart298 = lshr i64 %cusan_ptrInt285, %cusan_dynOff292, !dbg !100
  %cusan_tag299 = and i64 %cusan_tagPart298, 63, !dbg !100
  %cusan_alignMask300 = shl i64 8, %cusan_tag299, !dbg !100
  %cusan_alignMask301 = sub i64 %cusan_alignMask300, 1, !dbg !100
  %cusan_alignMask302 = xor i64 %cusan_alignMask301, -1, !dbg !100
  %cusan_alignedPtrInt303 = and i64 %cusan_rawPtrInt287, %cusan_alignMask302, !dbg !100
  %cusan_alignedPtr304 = inttoptr i64 %cusan_alignedPtrInt303 to ptr, !dbg !100
  %cusan_exactSize305 = load i64, ptr %cusan_alignedPtr304, align 8, !dbg !100
  %cusan_bound306 = add i64 %cusan_rawPtrInt287, 4, !dbg !100
  %cusan_sizeBound307 = add i64 %cusan_alignedPtrInt303, %cusan_exactSize305, !dbg !100
  %cusan_isInvalid308 = icmp ugt i64 %cusan_bound306, %cusan_sizeBound307, !dbg !100
  %cusan_accessOff309 = sub i64 %cusan_rawPtrInt287, %cusan_alignedPtrInt303, !dbg !100
  %cusan_isInvalidLeft310 = icmp slt i64 %cusan_accessOff309, 8, !dbg !100
  %cusan_isInvalid311 = or i1 %cusan_isInvalid308, %cusan_isInvalidLeft310, !dbg !100
  %cusan_isInvalidFinal312 = or i1 %cusan_isInvalid311, %cusan_isInvalidPtr286, !dbg !100
  %cusan_isInvalidOrEpoch313 = or i1 %cusan_isInvalidFinal312, %cusan_isEpochInvalidOrPtr297, !dbg !100
  br i1 %cusan_isInvalidOrEpoch313, label %cusan_warn314, label %mem.cont315, !dbg !100, !prof !18

mem.cont315:                                      ; preds = %cusan_warn314, %mem.cont284
  store float %51, ptr %cusan_rawPtr288, align 4, !dbg !100, !tbaa !32, !cusan_instrumented !13
  %52 = or disjoint i32 %41, 8192, !dbg !94
  %53 = add nsw i32 %52, %5, !dbg !95
  %54 = sext i32 %53 to i64, !dbg !96
  %55 = getelementptr inbounds float, ptr %4, i64 %54, !dbg !96
  %cusan_origPtrInt48 = ptrtoint ptr %4 to i64, !dbg !96
  %cusan_gepPtrInt49 = ptrtoint ptr %55 to i64, !dbg !96
  %cusan_isLocalShifted50 = lshr i64 %cusan_origPtrInt48, 48, !dbg !96
  %cusan_isLocal51 = and i64 %cusan_isLocalShifted50, 1, !dbg !96
  %cusan_dynOff52 = mul i64 %cusan_isLocal51, 8, !dbg !96
  %cusan_dynOff53 = add i64 %cusan_dynOff52, 41, !dbg !96
  %cusan_tagPart54 = lshr i64 %cusan_origPtrInt48, %cusan_dynOff53, !dbg !96
  %cusan_tag55 = and i64 %cusan_tagPart54, 63, !dbg !96
  %cusan_shiftBaseSize56 = add i64 %cusan_tag55, 3, !dbg !96
  %cusan_leastBits57 = xor i64 %cusan_origPtrInt48, %cusan_gepPtrInt49, !dbg !96
  %cusan_isInvalid58 = lshr i64 %cusan_leastBits57, %cusan_shiftBaseSize56, !dbg !96
  %cusan_isInvalidCmp59 = icmp ugt i64 %cusan_isInvalid58, 0, !dbg !96
  %cusan_isInvalidZExt60 = zext i1 %cusan_isInvalidCmp59 to i64, !dbg !96
  %cusan_isInvalidShifted61 = shl i64 %cusan_isInvalidZExt60, 63, !dbg !96
  %cusan_newGEPInt62 = or i64 %cusan_gepPtrInt49, %cusan_isInvalidShifted61, !dbg !96
  %cusan_newGEP63 = inttoptr i64 %cusan_newGEPInt62 to ptr, !dbg !96
  %cusan_ptrInt316 = ptrtoint ptr %cusan_newGEP63 to i64, !dbg !96
  %cusan_isInvalidPtr317 = icmp uge i64 %cusan_ptrInt316, -9223372036854775808, !dbg !96
  %cusan_rawPtrInt318 = and i64 %cusan_ptrInt316, -1152640029630136321, !dbg !96
  %cusan_rawPtr319 = inttoptr i64 %cusan_rawPtrInt318 to ptr, !dbg !96
  %cusan_isLocalShifted320 = lshr i64 %cusan_ptrInt316, 48, !dbg !96
  %cusan_isLocal321 = and i64 %cusan_isLocalShifted320, 1, !dbg !96
  %cusan_dynOff322 = mul i64 %cusan_isLocal321, 8, !dbg !96
  %cusan_dynOff323 = add i64 %cusan_dynOff322, 41, !dbg !96
  %cusan_ptrEpoch324 = lshr i64 %cusan_ptrInt316, 54, !dbg !96
  %cusan_ptrEpochCast325 = trunc i64 %cusan_ptrEpoch324 to i8, !dbg !96
  %cusan_isEpochInvalid326 = icmp ugt i8 %cusan_ptrEpochCast325, %cusan_epochRem, !dbg !96
  %cusan_isLocali1327 = trunc i64 %cusan_isLocal321 to i1, !dbg !96
  %cusan_isEpochInvalidOrPtr328 = and i1 %cusan_isEpochInvalid326, %cusan_isLocali1327, !dbg !96
  %cusan_tagPart329 = lshr i64 %cusan_ptrInt316, %cusan_dynOff323, !dbg !96
  %cusan_tag330 = and i64 %cusan_tagPart329, 63, !dbg !96
  %cusan_alignMask331 = shl i64 8, %cusan_tag330, !dbg !96
  %cusan_alignMask332 = sub i64 %cusan_alignMask331, 1, !dbg !96
  %cusan_alignMask333 = xor i64 %cusan_alignMask332, -1, !dbg !96
  %cusan_alignedPtrInt334 = and i64 %cusan_rawPtrInt318, %cusan_alignMask333, !dbg !96
  %cusan_alignedPtr335 = inttoptr i64 %cusan_alignedPtrInt334 to ptr, !dbg !96
  %cusan_exactSize336 = load i64, ptr %cusan_alignedPtr335, align 8, !dbg !96
  %cusan_bound337 = add i64 %cusan_rawPtrInt318, 4, !dbg !96
  %cusan_sizeBound338 = add i64 %cusan_alignedPtrInt334, %cusan_exactSize336, !dbg !96
  %cusan_isInvalid339 = icmp ugt i64 %cusan_bound337, %cusan_sizeBound338, !dbg !96
  %cusan_accessOff340 = sub i64 %cusan_rawPtrInt318, %cusan_alignedPtrInt334, !dbg !96
  %cusan_isInvalidLeft341 = icmp slt i64 %cusan_accessOff340, 8, !dbg !96
  %cusan_isInvalid342 = or i1 %cusan_isInvalid339, %cusan_isInvalidLeft341, !dbg !96
  %cusan_isInvalidFinal343 = or i1 %cusan_isInvalid342, %cusan_isInvalidPtr317, !dbg !96
  %cusan_isInvalidOrEpoch344 = or i1 %cusan_isInvalidFinal343, %cusan_isEpochInvalidOrPtr328, !dbg !96
  br i1 %cusan_isInvalidOrEpoch344, label %cusan_warn345, label %mem.cont346, !dbg !96, !prof !18

mem.cont346:                                      ; preds = %cusan_warn345, %mem.cont315
  %56 = load float, ptr %cusan_rawPtr319, align 4, !dbg !96, !tbaa !32, !cusan_instrumented !13
  %57 = add nsw i32 %52, %23, !dbg !97
  %58 = sext i32 %57 to i64, !dbg !98
  %59 = getelementptr inbounds float, ptr %2, i64 %58, !dbg !98
  %cusan_origPtrInt64 = ptrtoint ptr %2 to i64, !dbg !98
  %cusan_gepPtrInt65 = ptrtoint ptr %59 to i64, !dbg !98
  %cusan_isLocalShifted66 = lshr i64 %cusan_origPtrInt64, 48, !dbg !98
  %cusan_isLocal67 = and i64 %cusan_isLocalShifted66, 1, !dbg !98
  %cusan_dynOff68 = mul i64 %cusan_isLocal67, 8, !dbg !98
  %cusan_dynOff69 = add i64 %cusan_dynOff68, 41, !dbg !98
  %cusan_tagPart70 = lshr i64 %cusan_origPtrInt64, %cusan_dynOff69, !dbg !98
  %cusan_tag71 = and i64 %cusan_tagPart70, 63, !dbg !98
  %cusan_shiftBaseSize72 = add i64 %cusan_tag71, 3, !dbg !98
  %cusan_leastBits73 = xor i64 %cusan_origPtrInt64, %cusan_gepPtrInt65, !dbg !98
  %cusan_isInvalid74 = lshr i64 %cusan_leastBits73, %cusan_shiftBaseSize72, !dbg !98
  %cusan_isInvalidCmp75 = icmp ugt i64 %cusan_isInvalid74, 0, !dbg !98
  %cusan_isInvalidZExt76 = zext i1 %cusan_isInvalidCmp75 to i64, !dbg !98
  %cusan_isInvalidShifted77 = shl i64 %cusan_isInvalidZExt76, 63, !dbg !98
  %cusan_newGEPInt78 = or i64 %cusan_gepPtrInt65, %cusan_isInvalidShifted77, !dbg !98
  %cusan_newGEP79 = inttoptr i64 %cusan_newGEPInt78 to ptr, !dbg !98
  %cusan_ptrInt347 = ptrtoint ptr %cusan_newGEP79 to i64, !dbg !98
  %cusan_isInvalidPtr348 = icmp uge i64 %cusan_ptrInt347, -9223372036854775808, !dbg !98
  %cusan_rawPtrInt349 = and i64 %cusan_ptrInt347, -1152640029630136321, !dbg !98
  %cusan_rawPtr350 = inttoptr i64 %cusan_rawPtrInt349 to ptr, !dbg !98
  %cusan_isLocalShifted351 = lshr i64 %cusan_ptrInt347, 48, !dbg !98
  %cusan_isLocal352 = and i64 %cusan_isLocalShifted351, 1, !dbg !98
  %cusan_dynOff353 = mul i64 %cusan_isLocal352, 8, !dbg !98
  %cusan_dynOff354 = add i64 %cusan_dynOff353, 41, !dbg !98
  %cusan_ptrEpoch355 = lshr i64 %cusan_ptrInt347, 54, !dbg !98
  %cusan_ptrEpochCast356 = trunc i64 %cusan_ptrEpoch355 to i8, !dbg !98
  %cusan_isEpochInvalid357 = icmp ugt i8 %cusan_ptrEpochCast356, %cusan_epochRem, !dbg !98
  %cusan_isLocali1358 = trunc i64 %cusan_isLocal352 to i1, !dbg !98
  %cusan_isEpochInvalidOrPtr359 = and i1 %cusan_isEpochInvalid357, %cusan_isLocali1358, !dbg !98
  %cusan_tagPart360 = lshr i64 %cusan_ptrInt347, %cusan_dynOff354, !dbg !98
  %cusan_tag361 = and i64 %cusan_tagPart360, 63, !dbg !98
  %cusan_alignMask362 = shl i64 8, %cusan_tag361, !dbg !98
  %cusan_alignMask363 = sub i64 %cusan_alignMask362, 1, !dbg !98
  %cusan_alignMask364 = xor i64 %cusan_alignMask363, -1, !dbg !98
  %cusan_alignedPtrInt365 = and i64 %cusan_rawPtrInt349, %cusan_alignMask364, !dbg !98
  %cusan_alignedPtr366 = inttoptr i64 %cusan_alignedPtrInt365 to ptr, !dbg !98
  %cusan_exactSize367 = load i64, ptr %cusan_alignedPtr366, align 8, !dbg !98
  %cusan_bound368 = add i64 %cusan_rawPtrInt349, 4, !dbg !98
  %cusan_sizeBound369 = add i64 %cusan_alignedPtrInt365, %cusan_exactSize367, !dbg !98
  %cusan_isInvalid370 = icmp ugt i64 %cusan_bound368, %cusan_sizeBound369, !dbg !98
  %cusan_accessOff371 = sub i64 %cusan_rawPtrInt349, %cusan_alignedPtrInt365, !dbg !98
  %cusan_isInvalidLeft372 = icmp slt i64 %cusan_accessOff371, 8, !dbg !98
  %cusan_isInvalid373 = or i1 %cusan_isInvalid370, %cusan_isInvalidLeft372, !dbg !98
  %cusan_isInvalidFinal374 = or i1 %cusan_isInvalid373, %cusan_isInvalidPtr348, !dbg !98
  %cusan_isInvalidOrEpoch375 = or i1 %cusan_isInvalidFinal374, %cusan_isEpochInvalidOrPtr359, !dbg !98
  br i1 %cusan_isInvalidOrEpoch375, label %cusan_warn376, label %mem.cont377, !dbg !98, !prof !18

mem.cont377:                                      ; preds = %cusan_warn376, %mem.cont346
  %60 = load float, ptr %cusan_rawPtr350, align 4, !dbg !98, !tbaa !32, !cusan_instrumented !13
  %61 = fmul contract float %56, %60, !dbg !99
  %62 = fadd contract float %51, %61, !dbg !100
  %cusan_ptrInt378 = ptrtoint ptr %31 to i64, !dbg !100
  %cusan_isInvalidPtr379 = icmp uge i64 %cusan_ptrInt378, -9223372036854775808, !dbg !100
  %cusan_rawPtrInt380 = and i64 %cusan_ptrInt378, -1152640029630136321, !dbg !100
  %cusan_rawPtr381 = inttoptr i64 %cusan_rawPtrInt380 to ptr, !dbg !100
  %cusan_isLocalShifted382 = lshr i64 %cusan_ptrInt378, 48, !dbg !100
  %cusan_isLocal383 = and i64 %cusan_isLocalShifted382, 1, !dbg !100
  %cusan_dynOff384 = mul i64 %cusan_isLocal383, 8, !dbg !100
  %cusan_dynOff385 = add i64 %cusan_dynOff384, 41, !dbg !100
  %cusan_ptrEpoch386 = lshr i64 %cusan_ptrInt378, 54, !dbg !100
  %cusan_ptrEpochCast387 = trunc i64 %cusan_ptrEpoch386 to i8, !dbg !100
  %cusan_isEpochInvalid388 = icmp ugt i8 %cusan_ptrEpochCast387, %cusan_epochRem, !dbg !100
  %cusan_isLocali1389 = trunc i64 %cusan_isLocal383 to i1, !dbg !100
  %cusan_isEpochInvalidOrPtr390 = and i1 %cusan_isEpochInvalid388, %cusan_isLocali1389, !dbg !100
  %cusan_tagPart391 = lshr i64 %cusan_ptrInt378, %cusan_dynOff385, !dbg !100
  %cusan_tag392 = and i64 %cusan_tagPart391, 63, !dbg !100
  %cusan_alignMask393 = shl i64 8, %cusan_tag392, !dbg !100
  %cusan_alignMask394 = sub i64 %cusan_alignMask393, 1, !dbg !100
  %cusan_alignMask395 = xor i64 %cusan_alignMask394, -1, !dbg !100
  %cusan_alignedPtrInt396 = and i64 %cusan_rawPtrInt380, %cusan_alignMask395, !dbg !100
  %cusan_alignedPtr397 = inttoptr i64 %cusan_alignedPtrInt396 to ptr, !dbg !100
  %cusan_exactSize398 = load i64, ptr %cusan_alignedPtr397, align 8, !dbg !100
  %cusan_bound399 = add i64 %cusan_rawPtrInt380, 4, !dbg !100
  %cusan_sizeBound400 = add i64 %cusan_alignedPtrInt396, %cusan_exactSize398, !dbg !100
  %cusan_isInvalid401 = icmp ugt i64 %cusan_bound399, %cusan_sizeBound400, !dbg !100
  %cusan_accessOff402 = sub i64 %cusan_rawPtrInt380, %cusan_alignedPtrInt396, !dbg !100
  %cusan_isInvalidLeft403 = icmp slt i64 %cusan_accessOff402, 8, !dbg !100
  %cusan_isInvalid404 = or i1 %cusan_isInvalid401, %cusan_isInvalidLeft403, !dbg !100
  %cusan_isInvalidFinal405 = or i1 %cusan_isInvalid404, %cusan_isInvalidPtr379, !dbg !100
  %cusan_isInvalidOrEpoch406 = or i1 %cusan_isInvalidFinal405, %cusan_isEpochInvalidOrPtr390, !dbg !100
  br i1 %cusan_isInvalidOrEpoch406, label %cusan_warn407, label %mem.cont408, !dbg !100, !prof !18

mem.cont408:                                      ; preds = %cusan_warn407, %mem.cont377
  store float %62, ptr %cusan_rawPtr381, align 4, !dbg !100, !tbaa !32, !cusan_instrumented !13
  %63 = add nuw i32 %40, 2, !dbg !101
  %64 = icmp eq i32 %63, %37, !dbg !93
  br i1 %64, label %65, label %38, !dbg !93, !llvm.loop !102

65:                                               ; preds = %mem.cont408
  %.lcssa14 = phi float [ %62, %mem.cont408 ], !dbg !100
  %.lcssa13 = phi i32 [ %63, %mem.cont408 ], !dbg !101
  %66 = shl nsw i32 %.lcssa13, 13, !dbg !94
  br label %67, !dbg !93

67:                                               ; preds = %65, %33
  %68 = phi float [ 0.000000e+00, %33 ], [ %.lcssa14, %65 ]
  %69 = phi i32 [ 0, %33 ], [ %66, %65 ]
  %70 = icmp eq i32 %34, 0, !dbg !93
  br i1 %70, label %82, label %71, !dbg !93

71:                                               ; preds = %67
  %72 = add nsw i32 %69, %5, !dbg !95
  %73 = sext i32 %72 to i64, !dbg !96
  %74 = getelementptr inbounds float, ptr %4, i64 %73, !dbg !96
  %cusan_origPtrInt80 = ptrtoint ptr %4 to i64, !dbg !96
  %cusan_gepPtrInt81 = ptrtoint ptr %74 to i64, !dbg !96
  %cusan_isLocalShifted82 = lshr i64 %cusan_origPtrInt80, 48, !dbg !96
  %cusan_isLocal83 = and i64 %cusan_isLocalShifted82, 1, !dbg !96
  %cusan_dynOff84 = mul i64 %cusan_isLocal83, 8, !dbg !96
  %cusan_dynOff85 = add i64 %cusan_dynOff84, 41, !dbg !96
  %cusan_tagPart86 = lshr i64 %cusan_origPtrInt80, %cusan_dynOff85, !dbg !96
  %cusan_tag87 = and i64 %cusan_tagPart86, 63, !dbg !96
  %cusan_shiftBaseSize88 = add i64 %cusan_tag87, 3, !dbg !96
  %cusan_leastBits89 = xor i64 %cusan_origPtrInt80, %cusan_gepPtrInt81, !dbg !96
  %cusan_isInvalid90 = lshr i64 %cusan_leastBits89, %cusan_shiftBaseSize88, !dbg !96
  %cusan_isInvalidCmp91 = icmp ugt i64 %cusan_isInvalid90, 0, !dbg !96
  %cusan_isInvalidZExt92 = zext i1 %cusan_isInvalidCmp91 to i64, !dbg !96
  %cusan_isInvalidShifted93 = shl i64 %cusan_isInvalidZExt92, 63, !dbg !96
  %cusan_newGEPInt94 = or i64 %cusan_gepPtrInt81, %cusan_isInvalidShifted93, !dbg !96
  %cusan_newGEP95 = inttoptr i64 %cusan_newGEPInt94 to ptr, !dbg !96
  %cusan_ptrInt409 = ptrtoint ptr %cusan_newGEP95 to i64, !dbg !96
  %cusan_isInvalidPtr410 = icmp uge i64 %cusan_ptrInt409, -9223372036854775808, !dbg !96
  %cusan_rawPtrInt411 = and i64 %cusan_ptrInt409, -1152640029630136321, !dbg !96
  %cusan_rawPtr412 = inttoptr i64 %cusan_rawPtrInt411 to ptr, !dbg !96
  %cusan_isLocalShifted413 = lshr i64 %cusan_ptrInt409, 48, !dbg !96
  %cusan_isLocal414 = and i64 %cusan_isLocalShifted413, 1, !dbg !96
  %cusan_dynOff415 = mul i64 %cusan_isLocal414, 8, !dbg !96
  %cusan_dynOff416 = add i64 %cusan_dynOff415, 41, !dbg !96
  %cusan_ptrEpoch417 = lshr i64 %cusan_ptrInt409, 54, !dbg !96
  %cusan_ptrEpochCast418 = trunc i64 %cusan_ptrEpoch417 to i8, !dbg !96
  %cusan_isEpochInvalid419 = icmp ugt i8 %cusan_ptrEpochCast418, %cusan_epochRem, !dbg !96
  %cusan_isLocali1420 = trunc i64 %cusan_isLocal414 to i1, !dbg !96
  %cusan_isEpochInvalidOrPtr421 = and i1 %cusan_isEpochInvalid419, %cusan_isLocali1420, !dbg !96
  %cusan_tagPart422 = lshr i64 %cusan_ptrInt409, %cusan_dynOff416, !dbg !96
  %cusan_tag423 = and i64 %cusan_tagPart422, 63, !dbg !96
  %cusan_alignMask424 = shl i64 8, %cusan_tag423, !dbg !96
  %cusan_alignMask425 = sub i64 %cusan_alignMask424, 1, !dbg !96
  %cusan_alignMask426 = xor i64 %cusan_alignMask425, -1, !dbg !96
  %cusan_alignedPtrInt427 = and i64 %cusan_rawPtrInt411, %cusan_alignMask426, !dbg !96
  %cusan_alignedPtr428 = inttoptr i64 %cusan_alignedPtrInt427 to ptr, !dbg !96
  %cusan_exactSize429 = load i64, ptr %cusan_alignedPtr428, align 8, !dbg !96
  %cusan_bound430 = add i64 %cusan_rawPtrInt411, 4, !dbg !96
  %cusan_sizeBound431 = add i64 %cusan_alignedPtrInt427, %cusan_exactSize429, !dbg !96
  %cusan_isInvalid432 = icmp ugt i64 %cusan_bound430, %cusan_sizeBound431, !dbg !96
  %cusan_accessOff433 = sub i64 %cusan_rawPtrInt411, %cusan_alignedPtrInt427, !dbg !96
  %cusan_isInvalidLeft434 = icmp slt i64 %cusan_accessOff433, 8, !dbg !96
  %cusan_isInvalid435 = or i1 %cusan_isInvalid432, %cusan_isInvalidLeft434, !dbg !96
  %cusan_isInvalidFinal436 = or i1 %cusan_isInvalid435, %cusan_isInvalidPtr410, !dbg !96
  %cusan_isInvalidOrEpoch437 = or i1 %cusan_isInvalidFinal436, %cusan_isEpochInvalidOrPtr421, !dbg !96
  br i1 %cusan_isInvalidOrEpoch437, label %cusan_warn438, label %mem.cont439, !dbg !96, !prof !18

mem.cont439:                                      ; preds = %cusan_warn438, %71
  %75 = load float, ptr %cusan_rawPtr412, align 4, !dbg !96, !tbaa !32, !cusan_instrumented !13
  %76 = add nsw i32 %69, %23, !dbg !97
  %77 = sext i32 %76 to i64, !dbg !98
  %78 = getelementptr inbounds float, ptr %2, i64 %77, !dbg !98
  %cusan_origPtrInt96 = ptrtoint ptr %2 to i64, !dbg !98
  %cusan_gepPtrInt97 = ptrtoint ptr %78 to i64, !dbg !98
  %cusan_isLocalShifted98 = lshr i64 %cusan_origPtrInt96, 48, !dbg !98
  %cusan_isLocal99 = and i64 %cusan_isLocalShifted98, 1, !dbg !98
  %cusan_dynOff100 = mul i64 %cusan_isLocal99, 8, !dbg !98
  %cusan_dynOff101 = add i64 %cusan_dynOff100, 41, !dbg !98
  %cusan_tagPart102 = lshr i64 %cusan_origPtrInt96, %cusan_dynOff101, !dbg !98
  %cusan_tag103 = and i64 %cusan_tagPart102, 63, !dbg !98
  %cusan_shiftBaseSize104 = add i64 %cusan_tag103, 3, !dbg !98
  %cusan_leastBits105 = xor i64 %cusan_origPtrInt96, %cusan_gepPtrInt97, !dbg !98
  %cusan_isInvalid106 = lshr i64 %cusan_leastBits105, %cusan_shiftBaseSize104, !dbg !98
  %cusan_isInvalidCmp107 = icmp ugt i64 %cusan_isInvalid106, 0, !dbg !98
  %cusan_isInvalidZExt108 = zext i1 %cusan_isInvalidCmp107 to i64, !dbg !98
  %cusan_isInvalidShifted109 = shl i64 %cusan_isInvalidZExt108, 63, !dbg !98
  %cusan_newGEPInt110 = or i64 %cusan_gepPtrInt97, %cusan_isInvalidShifted109, !dbg !98
  %cusan_newGEP111 = inttoptr i64 %cusan_newGEPInt110 to ptr, !dbg !98
  %cusan_ptrInt440 = ptrtoint ptr %cusan_newGEP111 to i64, !dbg !98
  %cusan_isInvalidPtr441 = icmp uge i64 %cusan_ptrInt440, -9223372036854775808, !dbg !98
  %cusan_rawPtrInt442 = and i64 %cusan_ptrInt440, -1152640029630136321, !dbg !98
  %cusan_rawPtr443 = inttoptr i64 %cusan_rawPtrInt442 to ptr, !dbg !98
  %cusan_isLocalShifted444 = lshr i64 %cusan_ptrInt440, 48, !dbg !98
  %cusan_isLocal445 = and i64 %cusan_isLocalShifted444, 1, !dbg !98
  %cusan_dynOff446 = mul i64 %cusan_isLocal445, 8, !dbg !98
  %cusan_dynOff447 = add i64 %cusan_dynOff446, 41, !dbg !98
  %cusan_ptrEpoch448 = lshr i64 %cusan_ptrInt440, 54, !dbg !98
  %cusan_ptrEpochCast449 = trunc i64 %cusan_ptrEpoch448 to i8, !dbg !98
  %cusan_isEpochInvalid450 = icmp ugt i8 %cusan_ptrEpochCast449, %cusan_epochRem, !dbg !98
  %cusan_isLocali1451 = trunc i64 %cusan_isLocal445 to i1, !dbg !98
  %cusan_isEpochInvalidOrPtr452 = and i1 %cusan_isEpochInvalid450, %cusan_isLocali1451, !dbg !98
  %cusan_tagPart453 = lshr i64 %cusan_ptrInt440, %cusan_dynOff447, !dbg !98
  %cusan_tag454 = and i64 %cusan_tagPart453, 63, !dbg !98
  %cusan_alignMask455 = shl i64 8, %cusan_tag454, !dbg !98
  %cusan_alignMask456 = sub i64 %cusan_alignMask455, 1, !dbg !98
  %cusan_alignMask457 = xor i64 %cusan_alignMask456, -1, !dbg !98
  %cusan_alignedPtrInt458 = and i64 %cusan_rawPtrInt442, %cusan_alignMask457, !dbg !98
  %cusan_alignedPtr459 = inttoptr i64 %cusan_alignedPtrInt458 to ptr, !dbg !98
  %cusan_exactSize460 = load i64, ptr %cusan_alignedPtr459, align 8, !dbg !98
  %cusan_bound461 = add i64 %cusan_rawPtrInt442, 4, !dbg !98
  %cusan_sizeBound462 = add i64 %cusan_alignedPtrInt458, %cusan_exactSize460, !dbg !98
  %cusan_isInvalid463 = icmp ugt i64 %cusan_bound461, %cusan_sizeBound462, !dbg !98
  %cusan_accessOff464 = sub i64 %cusan_rawPtrInt442, %cusan_alignedPtrInt458, !dbg !98
  %cusan_isInvalidLeft465 = icmp slt i64 %cusan_accessOff464, 8, !dbg !98
  %cusan_isInvalid466 = or i1 %cusan_isInvalid463, %cusan_isInvalidLeft465, !dbg !98
  %cusan_isInvalidFinal467 = or i1 %cusan_isInvalid466, %cusan_isInvalidPtr441, !dbg !98
  %cusan_isInvalidOrEpoch468 = or i1 %cusan_isInvalidFinal467, %cusan_isEpochInvalidOrPtr452, !dbg !98
  br i1 %cusan_isInvalidOrEpoch468, label %cusan_warn469, label %mem.cont470, !dbg !98, !prof !18

mem.cont470:                                      ; preds = %cusan_warn469, %mem.cont439
  %79 = load float, ptr %cusan_rawPtr443, align 4, !dbg !98, !tbaa !32, !cusan_instrumented !13
  %80 = fmul contract float %75, %79, !dbg !99
  %81 = fadd contract float %68, %80, !dbg !100
  %cusan_ptrInt471 = ptrtoint ptr %31 to i64, !dbg !100
  %cusan_isInvalidPtr472 = icmp uge i64 %cusan_ptrInt471, -9223372036854775808, !dbg !100
  %cusan_rawPtrInt473 = and i64 %cusan_ptrInt471, -1152640029630136321, !dbg !100
  %cusan_rawPtr474 = inttoptr i64 %cusan_rawPtrInt473 to ptr, !dbg !100
  %cusan_isLocalShifted475 = lshr i64 %cusan_ptrInt471, 48, !dbg !100
  %cusan_isLocal476 = and i64 %cusan_isLocalShifted475, 1, !dbg !100
  %cusan_dynOff477 = mul i64 %cusan_isLocal476, 8, !dbg !100
  %cusan_dynOff478 = add i64 %cusan_dynOff477, 41, !dbg !100
  %cusan_ptrEpoch479 = lshr i64 %cusan_ptrInt471, 54, !dbg !100
  %cusan_ptrEpochCast480 = trunc i64 %cusan_ptrEpoch479 to i8, !dbg !100
  %cusan_isEpochInvalid481 = icmp ugt i8 %cusan_ptrEpochCast480, %cusan_epochRem, !dbg !100
  %cusan_isLocali1482 = trunc i64 %cusan_isLocal476 to i1, !dbg !100
  %cusan_isEpochInvalidOrPtr483 = and i1 %cusan_isEpochInvalid481, %cusan_isLocali1482, !dbg !100
  %cusan_tagPart484 = lshr i64 %cusan_ptrInt471, %cusan_dynOff478, !dbg !100
  %cusan_tag485 = and i64 %cusan_tagPart484, 63, !dbg !100
  %cusan_alignMask486 = shl i64 8, %cusan_tag485, !dbg !100
  %cusan_alignMask487 = sub i64 %cusan_alignMask486, 1, !dbg !100
  %cusan_alignMask488 = xor i64 %cusan_alignMask487, -1, !dbg !100
  %cusan_alignedPtrInt489 = and i64 %cusan_rawPtrInt473, %cusan_alignMask488, !dbg !100
  %cusan_alignedPtr490 = inttoptr i64 %cusan_alignedPtrInt489 to ptr, !dbg !100
  %cusan_exactSize491 = load i64, ptr %cusan_alignedPtr490, align 8, !dbg !100
  %cusan_bound492 = add i64 %cusan_rawPtrInt473, 4, !dbg !100
  %cusan_sizeBound493 = add i64 %cusan_alignedPtrInt489, %cusan_exactSize491, !dbg !100
  %cusan_isInvalid494 = icmp ugt i64 %cusan_bound492, %cusan_sizeBound493, !dbg !100
  %cusan_accessOff495 = sub i64 %cusan_rawPtrInt473, %cusan_alignedPtrInt489, !dbg !100
  %cusan_isInvalidLeft496 = icmp slt i64 %cusan_accessOff495, 8, !dbg !100
  %cusan_isInvalid497 = or i1 %cusan_isInvalid494, %cusan_isInvalidLeft496, !dbg !100
  %cusan_isInvalidFinal498 = or i1 %cusan_isInvalid497, %cusan_isInvalidPtr472, !dbg !100
  %cusan_isInvalidOrEpoch499 = or i1 %cusan_isInvalidFinal498, %cusan_isEpochInvalidOrPtr483, !dbg !100
  br i1 %cusan_isInvalidOrEpoch499, label %cusan_warn500, label %mem.cont501, !dbg !100, !prof !18

mem.cont501:                                      ; preds = %cusan_warn500, %mem.cont470
  store float %81, ptr %cusan_rawPtr474, align 4, !dbg !100, !tbaa !32, !cusan_instrumented !13
  br label %82, !dbg !104

82:                                               ; preds = %mem.cont501, %67
  br i1 %35, label %115, label %83, !dbg !104

83:                                               ; preds = %82
  %84 = and i32 %0, 2147483646, !dbg !104
  br label %85, !dbg !104

85:                                               ; preds = %mem.cont749, %83
  %86 = phi i32 [ 0, %83 ], [ %111, %mem.cont749 ]
  %87 = shl nsw i32 %86, 13, !dbg !105
  %88 = add nsw i32 %87, %5, !dbg !106
  %89 = sext i32 %88 to i64, !dbg !107
  %90 = getelementptr inbounds float, ptr %4, i64 %89, !dbg !107
  %cusan_origPtrInt112 = ptrtoint ptr %4 to i64, !dbg !107
  %cusan_gepPtrInt113 = ptrtoint ptr %90 to i64, !dbg !107
  %cusan_isLocalShifted114 = lshr i64 %cusan_origPtrInt112, 48, !dbg !107
  %cusan_isLocal115 = and i64 %cusan_isLocalShifted114, 1, !dbg !107
  %cusan_dynOff116 = mul i64 %cusan_isLocal115, 8, !dbg !107
  %cusan_dynOff117 = add i64 %cusan_dynOff116, 41, !dbg !107
  %cusan_tagPart118 = lshr i64 %cusan_origPtrInt112, %cusan_dynOff117, !dbg !107
  %cusan_tag119 = and i64 %cusan_tagPart118, 63, !dbg !107
  %cusan_shiftBaseSize120 = add i64 %cusan_tag119, 3, !dbg !107
  %cusan_leastBits121 = xor i64 %cusan_origPtrInt112, %cusan_gepPtrInt113, !dbg !107
  %cusan_isInvalid122 = lshr i64 %cusan_leastBits121, %cusan_shiftBaseSize120, !dbg !107
  %cusan_isInvalidCmp123 = icmp ugt i64 %cusan_isInvalid122, 0, !dbg !107
  %cusan_isInvalidZExt124 = zext i1 %cusan_isInvalidCmp123 to i64, !dbg !107
  %cusan_isInvalidShifted125 = shl i64 %cusan_isInvalidZExt124, 63, !dbg !107
  %cusan_newGEPInt126 = or i64 %cusan_gepPtrInt113, %cusan_isInvalidShifted125, !dbg !107
  %cusan_newGEP127 = inttoptr i64 %cusan_newGEPInt126 to ptr, !dbg !107
  %cusan_ptrInt502 = ptrtoint ptr %cusan_newGEP127 to i64, !dbg !107
  %cusan_isInvalidPtr503 = icmp uge i64 %cusan_ptrInt502, -9223372036854775808, !dbg !107
  %cusan_rawPtrInt504 = and i64 %cusan_ptrInt502, -1152640029630136321, !dbg !107
  %cusan_rawPtr505 = inttoptr i64 %cusan_rawPtrInt504 to ptr, !dbg !107
  %cusan_isLocalShifted506 = lshr i64 %cusan_ptrInt502, 48, !dbg !107
  %cusan_isLocal507 = and i64 %cusan_isLocalShifted506, 1, !dbg !107
  %cusan_dynOff508 = mul i64 %cusan_isLocal507, 8, !dbg !107
  %cusan_dynOff509 = add i64 %cusan_dynOff508, 41, !dbg !107
  %cusan_ptrEpoch510 = lshr i64 %cusan_ptrInt502, 54, !dbg !107
  %cusan_ptrEpochCast511 = trunc i64 %cusan_ptrEpoch510 to i8, !dbg !107
  %cusan_isEpochInvalid512 = icmp ugt i8 %cusan_ptrEpochCast511, %cusan_epochRem, !dbg !107
  %cusan_isLocali1513 = trunc i64 %cusan_isLocal507 to i1, !dbg !107
  %cusan_isEpochInvalidOrPtr514 = and i1 %cusan_isEpochInvalid512, %cusan_isLocali1513, !dbg !107
  %cusan_tagPart515 = lshr i64 %cusan_ptrInt502, %cusan_dynOff509, !dbg !107
  %cusan_tag516 = and i64 %cusan_tagPart515, 63, !dbg !107
  %cusan_alignMask517 = shl i64 8, %cusan_tag516, !dbg !107
  %cusan_alignMask518 = sub i64 %cusan_alignMask517, 1, !dbg !107
  %cusan_alignMask519 = xor i64 %cusan_alignMask518, -1, !dbg !107
  %cusan_alignedPtrInt520 = and i64 %cusan_rawPtrInt504, %cusan_alignMask519, !dbg !107
  %cusan_alignedPtr521 = inttoptr i64 %cusan_alignedPtrInt520 to ptr, !dbg !107
  %cusan_exactSize522 = load i64, ptr %cusan_alignedPtr521, align 8, !dbg !107
  %cusan_bound523 = add i64 %cusan_rawPtrInt504, 4, !dbg !107
  %cusan_sizeBound524 = add i64 %cusan_alignedPtrInt520, %cusan_exactSize522, !dbg !107
  %cusan_isInvalid525 = icmp ugt i64 %cusan_bound523, %cusan_sizeBound524, !dbg !107
  %cusan_accessOff526 = sub i64 %cusan_rawPtrInt504, %cusan_alignedPtrInt520, !dbg !107
  %cusan_isInvalidLeft527 = icmp slt i64 %cusan_accessOff526, 8, !dbg !107
  %cusan_isInvalid528 = or i1 %cusan_isInvalid525, %cusan_isInvalidLeft527, !dbg !107
  %cusan_isInvalidFinal529 = or i1 %cusan_isInvalid528, %cusan_isInvalidPtr503, !dbg !107
  %cusan_isInvalidOrEpoch530 = or i1 %cusan_isInvalidFinal529, %cusan_isEpochInvalidOrPtr514, !dbg !107
  br i1 %cusan_isInvalidOrEpoch530, label %cusan_warn531, label %mem.cont532, !dbg !107, !prof !18

mem.cont532:                                      ; preds = %cusan_warn531, %85
  %91 = load float, ptr %cusan_rawPtr505, align 4, !dbg !107, !tbaa !32, !cusan_instrumented !13
  %cusan_ptrInt533 = ptrtoint ptr %31 to i64, !dbg !108
  %cusan_isInvalidPtr534 = icmp uge i64 %cusan_ptrInt533, -9223372036854775808, !dbg !108
  %cusan_rawPtrInt535 = and i64 %cusan_ptrInt533, -1152640029630136321, !dbg !108
  %cusan_rawPtr536 = inttoptr i64 %cusan_rawPtrInt535 to ptr, !dbg !108
  %cusan_isLocalShifted537 = lshr i64 %cusan_ptrInt533, 48, !dbg !108
  %cusan_isLocal538 = and i64 %cusan_isLocalShifted537, 1, !dbg !108
  %cusan_dynOff539 = mul i64 %cusan_isLocal538, 8, !dbg !108
  %cusan_dynOff540 = add i64 %cusan_dynOff539, 41, !dbg !108
  %cusan_ptrEpoch541 = lshr i64 %cusan_ptrInt533, 54, !dbg !108
  %cusan_ptrEpochCast542 = trunc i64 %cusan_ptrEpoch541 to i8, !dbg !108
  %cusan_isEpochInvalid543 = icmp ugt i8 %cusan_ptrEpochCast542, %cusan_epochRem, !dbg !108
  %cusan_isLocali1544 = trunc i64 %cusan_isLocal538 to i1, !dbg !108
  %cusan_isEpochInvalidOrPtr545 = and i1 %cusan_isEpochInvalid543, %cusan_isLocali1544, !dbg !108
  %cusan_tagPart546 = lshr i64 %cusan_ptrInt533, %cusan_dynOff540, !dbg !108
  %cusan_tag547 = and i64 %cusan_tagPart546, 63, !dbg !108
  %cusan_alignMask548 = shl i64 8, %cusan_tag547, !dbg !108
  %cusan_alignMask549 = sub i64 %cusan_alignMask548, 1, !dbg !108
  %cusan_alignMask550 = xor i64 %cusan_alignMask549, -1, !dbg !108
  %cusan_alignedPtrInt551 = and i64 %cusan_rawPtrInt535, %cusan_alignMask550, !dbg !108
  %cusan_alignedPtr552 = inttoptr i64 %cusan_alignedPtrInt551 to ptr, !dbg !108
  %cusan_exactSize553 = load i64, ptr %cusan_alignedPtr552, align 8, !dbg !108
  %cusan_bound554 = add i64 %cusan_rawPtrInt535, 4, !dbg !108
  %cusan_sizeBound555 = add i64 %cusan_alignedPtrInt551, %cusan_exactSize553, !dbg !108
  %cusan_isInvalid556 = icmp ugt i64 %cusan_bound554, %cusan_sizeBound555, !dbg !108
  %cusan_accessOff557 = sub i64 %cusan_rawPtrInt535, %cusan_alignedPtrInt551, !dbg !108
  %cusan_isInvalidLeft558 = icmp slt i64 %cusan_accessOff557, 8, !dbg !108
  %cusan_isInvalid559 = or i1 %cusan_isInvalid556, %cusan_isInvalidLeft558, !dbg !108
  %cusan_isInvalidFinal560 = or i1 %cusan_isInvalid559, %cusan_isInvalidPtr534, !dbg !108
  %cusan_isInvalidOrEpoch561 = or i1 %cusan_isInvalidFinal560, %cusan_isEpochInvalidOrPtr545, !dbg !108
  br i1 %cusan_isInvalidOrEpoch561, label %cusan_warn562, label %mem.cont563, !dbg !108, !prof !18

mem.cont563:                                      ; preds = %cusan_warn562, %mem.cont532
  %92 = load float, ptr %cusan_rawPtr536, align 4, !dbg !108, !tbaa !32, !cusan_instrumented !13
  %93 = fmul contract float %91, %92, !dbg !109
  %94 = add nsw i32 %87, %23, !dbg !110
  %95 = sext i32 %94 to i64, !dbg !111
  %96 = getelementptr inbounds float, ptr %2, i64 %95, !dbg !111
  %cusan_origPtrInt128 = ptrtoint ptr %2 to i64, !dbg !112
  %cusan_gepPtrInt129 = ptrtoint ptr %96 to i64, !dbg !112
  %cusan_isLocalShifted130 = lshr i64 %cusan_origPtrInt128, 48, !dbg !112
  %cusan_isLocal131 = and i64 %cusan_isLocalShifted130, 1, !dbg !112
  %cusan_dynOff132 = mul i64 %cusan_isLocal131, 8, !dbg !112
  %cusan_dynOff133 = add i64 %cusan_dynOff132, 41, !dbg !112
  %cusan_tagPart134 = lshr i64 %cusan_origPtrInt128, %cusan_dynOff133, !dbg !112
  %cusan_tag135 = and i64 %cusan_tagPart134, 63, !dbg !112
  %cusan_shiftBaseSize136 = add i64 %cusan_tag135, 3, !dbg !112
  %cusan_leastBits137 = xor i64 %cusan_origPtrInt128, %cusan_gepPtrInt129, !dbg !112
  %cusan_isInvalid138 = lshr i64 %cusan_leastBits137, %cusan_shiftBaseSize136, !dbg !112
  %cusan_isInvalidCmp139 = icmp ugt i64 %cusan_isInvalid138, 0, !dbg !112
  %cusan_isInvalidZExt140 = zext i1 %cusan_isInvalidCmp139 to i64, !dbg !112
  %cusan_isInvalidShifted141 = shl i64 %cusan_isInvalidZExt140, 63, !dbg !112
  %cusan_newGEPInt142 = or i64 %cusan_gepPtrInt129, %cusan_isInvalidShifted141, !dbg !112
  %cusan_newGEP143 = inttoptr i64 %cusan_newGEPInt142 to ptr, !dbg !112
  %cusan_ptrInt564 = ptrtoint ptr %96 to i64, !dbg !112
  %cusan_isInvalidPtr565 = icmp uge i64 %cusan_ptrInt564, -9223372036854775808, !dbg !112
  %cusan_rawPtrInt566 = and i64 %cusan_ptrInt564, -1152640029630136321, !dbg !112
  %cusan_rawPtr567 = inttoptr i64 %cusan_rawPtrInt566 to ptr, !dbg !112
  %cusan_isLocalShifted568 = lshr i64 %cusan_ptrInt564, 48, !dbg !112
  %cusan_isLocal569 = and i64 %cusan_isLocalShifted568, 1, !dbg !112
  %cusan_dynOff570 = mul i64 %cusan_isLocal569, 8, !dbg !112
  %cusan_dynOff571 = add i64 %cusan_dynOff570, 41, !dbg !112
  %cusan_ptrEpoch572 = lshr i64 %cusan_ptrInt564, 54, !dbg !112
  %cusan_ptrEpochCast573 = trunc i64 %cusan_ptrEpoch572 to i8, !dbg !112
  %cusan_isEpochInvalid574 = icmp ugt i8 %cusan_ptrEpochCast573, %cusan_epochRem, !dbg !112
  %cusan_isLocali1575 = trunc i64 %cusan_isLocal569 to i1, !dbg !112
  %cusan_isEpochInvalidOrPtr576 = and i1 %cusan_isEpochInvalid574, %cusan_isLocali1575, !dbg !112
  %cusan_tagPart577 = lshr i64 %cusan_ptrInt564, %cusan_dynOff571, !dbg !112
  %cusan_tag578 = and i64 %cusan_tagPart577, 63, !dbg !112
  %cusan_alignMask579 = shl i64 8, %cusan_tag578, !dbg !112
  %cusan_alignMask580 = sub i64 %cusan_alignMask579, 1, !dbg !112
  %cusan_alignMask581 = xor i64 %cusan_alignMask580, -1, !dbg !112
  %cusan_alignedPtrInt582 = and i64 %cusan_rawPtrInt566, %cusan_alignMask581, !dbg !112
  %cusan_alignedPtr583 = inttoptr i64 %cusan_alignedPtrInt582 to ptr, !dbg !112
  %cusan_exactSize584 = load i64, ptr %cusan_alignedPtr583, align 8, !dbg !112
  %cusan_bound585 = add i64 %cusan_rawPtrInt566, 4, !dbg !112
  %cusan_sizeBound586 = add i64 %cusan_alignedPtrInt582, %cusan_exactSize584, !dbg !112
  %cusan_isInvalid587 = icmp ugt i64 %cusan_bound585, %cusan_sizeBound586, !dbg !112
  %cusan_accessOff588 = sub i64 %cusan_rawPtrInt566, %cusan_alignedPtrInt582, !dbg !112
  %cusan_isInvalidLeft589 = icmp slt i64 %cusan_accessOff588, 8, !dbg !112
  %cusan_isInvalid590 = or i1 %cusan_isInvalid587, %cusan_isInvalidLeft589, !dbg !112
  %cusan_isInvalidFinal591 = or i1 %cusan_isInvalid590, %cusan_isInvalidPtr565, !dbg !112
  %cusan_isInvalidOrEpoch592 = or i1 %cusan_isInvalidFinal591, %cusan_isEpochInvalidOrPtr576, !dbg !112
  br i1 %cusan_isInvalidOrEpoch592, label %cusan_warn593, label %mem.cont594, !dbg !112, !prof !18

mem.cont594:                                      ; preds = %cusan_warn593, %mem.cont563
  %97 = load float, ptr %cusan_rawPtr567, align 4, !dbg !112, !tbaa !32, !cusan_instrumented !13
  %98 = fsub contract float %97, %93, !dbg !112
  %cusan_ptrInt595 = ptrtoint ptr %cusan_newGEP143 to i64, !dbg !112
  %cusan_isInvalidPtr596 = icmp uge i64 %cusan_ptrInt595, -9223372036854775808, !dbg !112
  %cusan_rawPtrInt597 = and i64 %cusan_ptrInt595, -1152640029630136321, !dbg !112
  %cusan_rawPtr598 = inttoptr i64 %cusan_rawPtrInt597 to ptr, !dbg !112
  %cusan_isLocalShifted599 = lshr i64 %cusan_ptrInt595, 48, !dbg !112
  %cusan_isLocal600 = and i64 %cusan_isLocalShifted599, 1, !dbg !112
  %cusan_dynOff601 = mul i64 %cusan_isLocal600, 8, !dbg !112
  %cusan_dynOff602 = add i64 %cusan_dynOff601, 41, !dbg !112
  %cusan_ptrEpoch603 = lshr i64 %cusan_ptrInt595, 54, !dbg !112
  %cusan_ptrEpochCast604 = trunc i64 %cusan_ptrEpoch603 to i8, !dbg !112
  %cusan_isEpochInvalid605 = icmp ugt i8 %cusan_ptrEpochCast604, %cusan_epochRem, !dbg !112
  %cusan_isLocali1606 = trunc i64 %cusan_isLocal600 to i1, !dbg !112
  %cusan_isEpochInvalidOrPtr607 = and i1 %cusan_isEpochInvalid605, %cusan_isLocali1606, !dbg !112
  %cusan_tagPart608 = lshr i64 %cusan_ptrInt595, %cusan_dynOff602, !dbg !112
  %cusan_tag609 = and i64 %cusan_tagPart608, 63, !dbg !112
  %cusan_alignMask610 = shl i64 8, %cusan_tag609, !dbg !112
  %cusan_alignMask611 = sub i64 %cusan_alignMask610, 1, !dbg !112
  %cusan_alignMask612 = xor i64 %cusan_alignMask611, -1, !dbg !112
  %cusan_alignedPtrInt613 = and i64 %cusan_rawPtrInt597, %cusan_alignMask612, !dbg !112
  %cusan_alignedPtr614 = inttoptr i64 %cusan_alignedPtrInt613 to ptr, !dbg !112
  %cusan_exactSize615 = load i64, ptr %cusan_alignedPtr614, align 8, !dbg !112
  %cusan_bound616 = add i64 %cusan_rawPtrInt597, 4, !dbg !112
  %cusan_sizeBound617 = add i64 %cusan_alignedPtrInt613, %cusan_exactSize615, !dbg !112
  %cusan_isInvalid618 = icmp ugt i64 %cusan_bound616, %cusan_sizeBound617, !dbg !112
  %cusan_accessOff619 = sub i64 %cusan_rawPtrInt597, %cusan_alignedPtrInt613, !dbg !112
  %cusan_isInvalidLeft620 = icmp slt i64 %cusan_accessOff619, 8, !dbg !112
  %cusan_isInvalid621 = or i1 %cusan_isInvalid618, %cusan_isInvalidLeft620, !dbg !112
  %cusan_isInvalidFinal622 = or i1 %cusan_isInvalid621, %cusan_isInvalidPtr596, !dbg !112
  %cusan_isInvalidOrEpoch623 = or i1 %cusan_isInvalidFinal622, %cusan_isEpochInvalidOrPtr607, !dbg !112
  br i1 %cusan_isInvalidOrEpoch623, label %cusan_warn624, label %mem.cont625, !dbg !112, !prof !18

mem.cont625:                                      ; preds = %cusan_warn624, %mem.cont594
  store float %98, ptr %cusan_rawPtr598, align 4, !dbg !112, !tbaa !32, !cusan_instrumented !13
  %99 = or disjoint i32 %87, 8192, !dbg !105
  %100 = add nsw i32 %99, %5, !dbg !106
  %101 = sext i32 %100 to i64, !dbg !107
  %102 = getelementptr inbounds float, ptr %4, i64 %101, !dbg !107
  %cusan_origPtrInt144 = ptrtoint ptr %4 to i64, !dbg !107
  %cusan_gepPtrInt145 = ptrtoint ptr %102 to i64, !dbg !107
  %cusan_isLocalShifted146 = lshr i64 %cusan_origPtrInt144, 48, !dbg !107
  %cusan_isLocal147 = and i64 %cusan_isLocalShifted146, 1, !dbg !107
  %cusan_dynOff148 = mul i64 %cusan_isLocal147, 8, !dbg !107
  %cusan_dynOff149 = add i64 %cusan_dynOff148, 41, !dbg !107
  %cusan_tagPart150 = lshr i64 %cusan_origPtrInt144, %cusan_dynOff149, !dbg !107
  %cusan_tag151 = and i64 %cusan_tagPart150, 63, !dbg !107
  %cusan_shiftBaseSize152 = add i64 %cusan_tag151, 3, !dbg !107
  %cusan_leastBits153 = xor i64 %cusan_origPtrInt144, %cusan_gepPtrInt145, !dbg !107
  %cusan_isInvalid154 = lshr i64 %cusan_leastBits153, %cusan_shiftBaseSize152, !dbg !107
  %cusan_isInvalidCmp155 = icmp ugt i64 %cusan_isInvalid154, 0, !dbg !107
  %cusan_isInvalidZExt156 = zext i1 %cusan_isInvalidCmp155 to i64, !dbg !107
  %cusan_isInvalidShifted157 = shl i64 %cusan_isInvalidZExt156, 63, !dbg !107
  %cusan_newGEPInt158 = or i64 %cusan_gepPtrInt145, %cusan_isInvalidShifted157, !dbg !107
  %cusan_newGEP159 = inttoptr i64 %cusan_newGEPInt158 to ptr, !dbg !107
  %cusan_ptrInt626 = ptrtoint ptr %cusan_newGEP159 to i64, !dbg !107
  %cusan_isInvalidPtr627 = icmp uge i64 %cusan_ptrInt626, -9223372036854775808, !dbg !107
  %cusan_rawPtrInt628 = and i64 %cusan_ptrInt626, -1152640029630136321, !dbg !107
  %cusan_rawPtr629 = inttoptr i64 %cusan_rawPtrInt628 to ptr, !dbg !107
  %cusan_isLocalShifted630 = lshr i64 %cusan_ptrInt626, 48, !dbg !107
  %cusan_isLocal631 = and i64 %cusan_isLocalShifted630, 1, !dbg !107
  %cusan_dynOff632 = mul i64 %cusan_isLocal631, 8, !dbg !107
  %cusan_dynOff633 = add i64 %cusan_dynOff632, 41, !dbg !107
  %cusan_ptrEpoch634 = lshr i64 %cusan_ptrInt626, 54, !dbg !107
  %cusan_ptrEpochCast635 = trunc i64 %cusan_ptrEpoch634 to i8, !dbg !107
  %cusan_isEpochInvalid636 = icmp ugt i8 %cusan_ptrEpochCast635, %cusan_epochRem, !dbg !107
  %cusan_isLocali1637 = trunc i64 %cusan_isLocal631 to i1, !dbg !107
  %cusan_isEpochInvalidOrPtr638 = and i1 %cusan_isEpochInvalid636, %cusan_isLocali1637, !dbg !107
  %cusan_tagPart639 = lshr i64 %cusan_ptrInt626, %cusan_dynOff633, !dbg !107
  %cusan_tag640 = and i64 %cusan_tagPart639, 63, !dbg !107
  %cusan_alignMask641 = shl i64 8, %cusan_tag640, !dbg !107
  %cusan_alignMask642 = sub i64 %cusan_alignMask641, 1, !dbg !107
  %cusan_alignMask643 = xor i64 %cusan_alignMask642, -1, !dbg !107
  %cusan_alignedPtrInt644 = and i64 %cusan_rawPtrInt628, %cusan_alignMask643, !dbg !107
  %cusan_alignedPtr645 = inttoptr i64 %cusan_alignedPtrInt644 to ptr, !dbg !107
  %cusan_exactSize646 = load i64, ptr %cusan_alignedPtr645, align 8, !dbg !107
  %cusan_bound647 = add i64 %cusan_rawPtrInt628, 4, !dbg !107
  %cusan_sizeBound648 = add i64 %cusan_alignedPtrInt644, %cusan_exactSize646, !dbg !107
  %cusan_isInvalid649 = icmp ugt i64 %cusan_bound647, %cusan_sizeBound648, !dbg !107
  %cusan_accessOff650 = sub i64 %cusan_rawPtrInt628, %cusan_alignedPtrInt644, !dbg !107
  %cusan_isInvalidLeft651 = icmp slt i64 %cusan_accessOff650, 8, !dbg !107
  %cusan_isInvalid652 = or i1 %cusan_isInvalid649, %cusan_isInvalidLeft651, !dbg !107
  %cusan_isInvalidFinal653 = or i1 %cusan_isInvalid652, %cusan_isInvalidPtr627, !dbg !107
  %cusan_isInvalidOrEpoch654 = or i1 %cusan_isInvalidFinal653, %cusan_isEpochInvalidOrPtr638, !dbg !107
  br i1 %cusan_isInvalidOrEpoch654, label %cusan_warn655, label %mem.cont656, !dbg !107, !prof !18

mem.cont656:                                      ; preds = %cusan_warn655, %mem.cont625
  %103 = load float, ptr %cusan_rawPtr629, align 4, !dbg !107, !tbaa !32, !cusan_instrumented !13
  %cusan_ptrInt657 = ptrtoint ptr %31 to i64, !dbg !108
  %cusan_isInvalidPtr658 = icmp uge i64 %cusan_ptrInt657, -9223372036854775808, !dbg !108
  %cusan_rawPtrInt659 = and i64 %cusan_ptrInt657, -1152640029630136321, !dbg !108
  %cusan_rawPtr660 = inttoptr i64 %cusan_rawPtrInt659 to ptr, !dbg !108
  %cusan_isLocalShifted661 = lshr i64 %cusan_ptrInt657, 48, !dbg !108
  %cusan_isLocal662 = and i64 %cusan_isLocalShifted661, 1, !dbg !108
  %cusan_dynOff663 = mul i64 %cusan_isLocal662, 8, !dbg !108
  %cusan_dynOff664 = add i64 %cusan_dynOff663, 41, !dbg !108
  %cusan_ptrEpoch665 = lshr i64 %cusan_ptrInt657, 54, !dbg !108
  %cusan_ptrEpochCast666 = trunc i64 %cusan_ptrEpoch665 to i8, !dbg !108
  %cusan_isEpochInvalid667 = icmp ugt i8 %cusan_ptrEpochCast666, %cusan_epochRem, !dbg !108
  %cusan_isLocali1668 = trunc i64 %cusan_isLocal662 to i1, !dbg !108
  %cusan_isEpochInvalidOrPtr669 = and i1 %cusan_isEpochInvalid667, %cusan_isLocali1668, !dbg !108
  %cusan_tagPart670 = lshr i64 %cusan_ptrInt657, %cusan_dynOff664, !dbg !108
  %cusan_tag671 = and i64 %cusan_tagPart670, 63, !dbg !108
  %cusan_alignMask672 = shl i64 8, %cusan_tag671, !dbg !108
  %cusan_alignMask673 = sub i64 %cusan_alignMask672, 1, !dbg !108
  %cusan_alignMask674 = xor i64 %cusan_alignMask673, -1, !dbg !108
  %cusan_alignedPtrInt675 = and i64 %cusan_rawPtrInt659, %cusan_alignMask674, !dbg !108
  %cusan_alignedPtr676 = inttoptr i64 %cusan_alignedPtrInt675 to ptr, !dbg !108
  %cusan_exactSize677 = load i64, ptr %cusan_alignedPtr676, align 8, !dbg !108
  %cusan_bound678 = add i64 %cusan_rawPtrInt659, 4, !dbg !108
  %cusan_sizeBound679 = add i64 %cusan_alignedPtrInt675, %cusan_exactSize677, !dbg !108
  %cusan_isInvalid680 = icmp ugt i64 %cusan_bound678, %cusan_sizeBound679, !dbg !108
  %cusan_accessOff681 = sub i64 %cusan_rawPtrInt659, %cusan_alignedPtrInt675, !dbg !108
  %cusan_isInvalidLeft682 = icmp slt i64 %cusan_accessOff681, 8, !dbg !108
  %cusan_isInvalid683 = or i1 %cusan_isInvalid680, %cusan_isInvalidLeft682, !dbg !108
  %cusan_isInvalidFinal684 = or i1 %cusan_isInvalid683, %cusan_isInvalidPtr658, !dbg !108
  %cusan_isInvalidOrEpoch685 = or i1 %cusan_isInvalidFinal684, %cusan_isEpochInvalidOrPtr669, !dbg !108
  br i1 %cusan_isInvalidOrEpoch685, label %cusan_warn686, label %mem.cont687, !dbg !108, !prof !18

mem.cont687:                                      ; preds = %cusan_warn686, %mem.cont656
  %104 = load float, ptr %cusan_rawPtr660, align 4, !dbg !108, !tbaa !32, !cusan_instrumented !13
  %105 = fmul contract float %103, %104, !dbg !109
  %106 = add nsw i32 %99, %23, !dbg !110
  %107 = sext i32 %106 to i64, !dbg !111
  %108 = getelementptr inbounds float, ptr %2, i64 %107, !dbg !111
  %cusan_origPtrInt160 = ptrtoint ptr %2 to i64, !dbg !112
  %cusan_gepPtrInt161 = ptrtoint ptr %108 to i64, !dbg !112
  %cusan_isLocalShifted162 = lshr i64 %cusan_origPtrInt160, 48, !dbg !112
  %cusan_isLocal163 = and i64 %cusan_isLocalShifted162, 1, !dbg !112
  %cusan_dynOff164 = mul i64 %cusan_isLocal163, 8, !dbg !112
  %cusan_dynOff165 = add i64 %cusan_dynOff164, 41, !dbg !112
  %cusan_tagPart166 = lshr i64 %cusan_origPtrInt160, %cusan_dynOff165, !dbg !112
  %cusan_tag167 = and i64 %cusan_tagPart166, 63, !dbg !112
  %cusan_shiftBaseSize168 = add i64 %cusan_tag167, 3, !dbg !112
  %cusan_leastBits169 = xor i64 %cusan_origPtrInt160, %cusan_gepPtrInt161, !dbg !112
  %cusan_isInvalid170 = lshr i64 %cusan_leastBits169, %cusan_shiftBaseSize168, !dbg !112
  %cusan_isInvalidCmp171 = icmp ugt i64 %cusan_isInvalid170, 0, !dbg !112
  %cusan_isInvalidZExt172 = zext i1 %cusan_isInvalidCmp171 to i64, !dbg !112
  %cusan_isInvalidShifted173 = shl i64 %cusan_isInvalidZExt172, 63, !dbg !112
  %cusan_newGEPInt174 = or i64 %cusan_gepPtrInt161, %cusan_isInvalidShifted173, !dbg !112
  %cusan_newGEP175 = inttoptr i64 %cusan_newGEPInt174 to ptr, !dbg !112
  %cusan_ptrInt688 = ptrtoint ptr %108 to i64, !dbg !112
  %cusan_isInvalidPtr689 = icmp uge i64 %cusan_ptrInt688, -9223372036854775808, !dbg !112
  %cusan_rawPtrInt690 = and i64 %cusan_ptrInt688, -1152640029630136321, !dbg !112
  %cusan_rawPtr691 = inttoptr i64 %cusan_rawPtrInt690 to ptr, !dbg !112
  %cusan_isLocalShifted692 = lshr i64 %cusan_ptrInt688, 48, !dbg !112
  %cusan_isLocal693 = and i64 %cusan_isLocalShifted692, 1, !dbg !112
  %cusan_dynOff694 = mul i64 %cusan_isLocal693, 8, !dbg !112
  %cusan_dynOff695 = add i64 %cusan_dynOff694, 41, !dbg !112
  %cusan_ptrEpoch696 = lshr i64 %cusan_ptrInt688, 54, !dbg !112
  %cusan_ptrEpochCast697 = trunc i64 %cusan_ptrEpoch696 to i8, !dbg !112
  %cusan_isEpochInvalid698 = icmp ugt i8 %cusan_ptrEpochCast697, %cusan_epochRem, !dbg !112
  %cusan_isLocali1699 = trunc i64 %cusan_isLocal693 to i1, !dbg !112
  %cusan_isEpochInvalidOrPtr700 = and i1 %cusan_isEpochInvalid698, %cusan_isLocali1699, !dbg !112
  %cusan_tagPart701 = lshr i64 %cusan_ptrInt688, %cusan_dynOff695, !dbg !112
  %cusan_tag702 = and i64 %cusan_tagPart701, 63, !dbg !112
  %cusan_alignMask703 = shl i64 8, %cusan_tag702, !dbg !112
  %cusan_alignMask704 = sub i64 %cusan_alignMask703, 1, !dbg !112
  %cusan_alignMask705 = xor i64 %cusan_alignMask704, -1, !dbg !112
  %cusan_alignedPtrInt706 = and i64 %cusan_rawPtrInt690, %cusan_alignMask705, !dbg !112
  %cusan_alignedPtr707 = inttoptr i64 %cusan_alignedPtrInt706 to ptr, !dbg !112
  %cusan_exactSize708 = load i64, ptr %cusan_alignedPtr707, align 8, !dbg !112
  %cusan_bound709 = add i64 %cusan_rawPtrInt690, 4, !dbg !112
  %cusan_sizeBound710 = add i64 %cusan_alignedPtrInt706, %cusan_exactSize708, !dbg !112
  %cusan_isInvalid711 = icmp ugt i64 %cusan_bound709, %cusan_sizeBound710, !dbg !112
  %cusan_accessOff712 = sub i64 %cusan_rawPtrInt690, %cusan_alignedPtrInt706, !dbg !112
  %cusan_isInvalidLeft713 = icmp slt i64 %cusan_accessOff712, 8, !dbg !112
  %cusan_isInvalid714 = or i1 %cusan_isInvalid711, %cusan_isInvalidLeft713, !dbg !112
  %cusan_isInvalidFinal715 = or i1 %cusan_isInvalid714, %cusan_isInvalidPtr689, !dbg !112
  %cusan_isInvalidOrEpoch716 = or i1 %cusan_isInvalidFinal715, %cusan_isEpochInvalidOrPtr700, !dbg !112
  br i1 %cusan_isInvalidOrEpoch716, label %cusan_warn717, label %mem.cont718, !dbg !112, !prof !18

mem.cont718:                                      ; preds = %cusan_warn717, %mem.cont687
  %109 = load float, ptr %cusan_rawPtr691, align 4, !dbg !112, !tbaa !32, !cusan_instrumented !13
  %110 = fsub contract float %109, %105, !dbg !112
  %cusan_ptrInt719 = ptrtoint ptr %cusan_newGEP175 to i64, !dbg !112
  %cusan_isInvalidPtr720 = icmp uge i64 %cusan_ptrInt719, -9223372036854775808, !dbg !112
  %cusan_rawPtrInt721 = and i64 %cusan_ptrInt719, -1152640029630136321, !dbg !112
  %cusan_rawPtr722 = inttoptr i64 %cusan_rawPtrInt721 to ptr, !dbg !112
  %cusan_isLocalShifted723 = lshr i64 %cusan_ptrInt719, 48, !dbg !112
  %cusan_isLocal724 = and i64 %cusan_isLocalShifted723, 1, !dbg !112
  %cusan_dynOff725 = mul i64 %cusan_isLocal724, 8, !dbg !112
  %cusan_dynOff726 = add i64 %cusan_dynOff725, 41, !dbg !112
  %cusan_ptrEpoch727 = lshr i64 %cusan_ptrInt719, 54, !dbg !112
  %cusan_ptrEpochCast728 = trunc i64 %cusan_ptrEpoch727 to i8, !dbg !112
  %cusan_isEpochInvalid729 = icmp ugt i8 %cusan_ptrEpochCast728, %cusan_epochRem, !dbg !112
  %cusan_isLocali1730 = trunc i64 %cusan_isLocal724 to i1, !dbg !112
  %cusan_isEpochInvalidOrPtr731 = and i1 %cusan_isEpochInvalid729, %cusan_isLocali1730, !dbg !112
  %cusan_tagPart732 = lshr i64 %cusan_ptrInt719, %cusan_dynOff726, !dbg !112
  %cusan_tag733 = and i64 %cusan_tagPart732, 63, !dbg !112
  %cusan_alignMask734 = shl i64 8, %cusan_tag733, !dbg !112
  %cusan_alignMask735 = sub i64 %cusan_alignMask734, 1, !dbg !112
  %cusan_alignMask736 = xor i64 %cusan_alignMask735, -1, !dbg !112
  %cusan_alignedPtrInt737 = and i64 %cusan_rawPtrInt721, %cusan_alignMask736, !dbg !112
  %cusan_alignedPtr738 = inttoptr i64 %cusan_alignedPtrInt737 to ptr, !dbg !112
  %cusan_exactSize739 = load i64, ptr %cusan_alignedPtr738, align 8, !dbg !112
  %cusan_bound740 = add i64 %cusan_rawPtrInt721, 4, !dbg !112
  %cusan_sizeBound741 = add i64 %cusan_alignedPtrInt737, %cusan_exactSize739, !dbg !112
  %cusan_isInvalid742 = icmp ugt i64 %cusan_bound740, %cusan_sizeBound741, !dbg !112
  %cusan_accessOff743 = sub i64 %cusan_rawPtrInt721, %cusan_alignedPtrInt737, !dbg !112
  %cusan_isInvalidLeft744 = icmp slt i64 %cusan_accessOff743, 8, !dbg !112
  %cusan_isInvalid745 = or i1 %cusan_isInvalid742, %cusan_isInvalidLeft744, !dbg !112
  %cusan_isInvalidFinal746 = or i1 %cusan_isInvalid745, %cusan_isInvalidPtr720, !dbg !112
  %cusan_isInvalidOrEpoch747 = or i1 %cusan_isInvalidFinal746, %cusan_isEpochInvalidOrPtr731, !dbg !112
  br i1 %cusan_isInvalidOrEpoch747, label %cusan_warn748, label %mem.cont749, !dbg !112, !prof !18

mem.cont749:                                      ; preds = %cusan_warn748, %mem.cont718
  store float %110, ptr %cusan_rawPtr722, align 4, !dbg !112, !tbaa !32, !cusan_instrumented !13
  %111 = add nuw i32 %86, 2, !dbg !113
  %112 = icmp eq i32 %111, %84, !dbg !104
  br i1 %112, label %113, label %85, !dbg !104, !llvm.loop !114

113:                                              ; preds = %mem.cont749
  %.lcssa = phi i32 [ %111, %mem.cont749 ], !dbg !113
  %114 = shl nsw i32 %.lcssa, 13, !dbg !105
  br label %115, !dbg !104

115:                                              ; preds = %113, %82
  %116 = phi i32 [ 0, %82 ], [ %114, %113 ]
  br i1 %70, label %129, label %117, !dbg !104

117:                                              ; preds = %115
  %118 = add nsw i32 %116, %5, !dbg !106
  %119 = sext i32 %118 to i64, !dbg !107
  %120 = getelementptr inbounds float, ptr %4, i64 %119, !dbg !107
  %cusan_origPtrInt176 = ptrtoint ptr %4 to i64, !dbg !107
  %cusan_gepPtrInt177 = ptrtoint ptr %120 to i64, !dbg !107
  %cusan_isLocalShifted178 = lshr i64 %cusan_origPtrInt176, 48, !dbg !107
  %cusan_isLocal179 = and i64 %cusan_isLocalShifted178, 1, !dbg !107
  %cusan_dynOff180 = mul i64 %cusan_isLocal179, 8, !dbg !107
  %cusan_dynOff181 = add i64 %cusan_dynOff180, 41, !dbg !107
  %cusan_tagPart182 = lshr i64 %cusan_origPtrInt176, %cusan_dynOff181, !dbg !107
  %cusan_tag183 = and i64 %cusan_tagPart182, 63, !dbg !107
  %cusan_shiftBaseSize184 = add i64 %cusan_tag183, 3, !dbg !107
  %cusan_leastBits185 = xor i64 %cusan_origPtrInt176, %cusan_gepPtrInt177, !dbg !107
  %cusan_isInvalid186 = lshr i64 %cusan_leastBits185, %cusan_shiftBaseSize184, !dbg !107
  %cusan_isInvalidCmp187 = icmp ugt i64 %cusan_isInvalid186, 0, !dbg !107
  %cusan_isInvalidZExt188 = zext i1 %cusan_isInvalidCmp187 to i64, !dbg !107
  %cusan_isInvalidShifted189 = shl i64 %cusan_isInvalidZExt188, 63, !dbg !107
  %cusan_newGEPInt190 = or i64 %cusan_gepPtrInt177, %cusan_isInvalidShifted189, !dbg !107
  %cusan_newGEP191 = inttoptr i64 %cusan_newGEPInt190 to ptr, !dbg !107
  %cusan_ptrInt750 = ptrtoint ptr %cusan_newGEP191 to i64, !dbg !107
  %cusan_isInvalidPtr751 = icmp uge i64 %cusan_ptrInt750, -9223372036854775808, !dbg !107
  %cusan_rawPtrInt752 = and i64 %cusan_ptrInt750, -1152640029630136321, !dbg !107
  %cusan_rawPtr753 = inttoptr i64 %cusan_rawPtrInt752 to ptr, !dbg !107
  %cusan_isLocalShifted754 = lshr i64 %cusan_ptrInt750, 48, !dbg !107
  %cusan_isLocal755 = and i64 %cusan_isLocalShifted754, 1, !dbg !107
  %cusan_dynOff756 = mul i64 %cusan_isLocal755, 8, !dbg !107
  %cusan_dynOff757 = add i64 %cusan_dynOff756, 41, !dbg !107
  %cusan_ptrEpoch758 = lshr i64 %cusan_ptrInt750, 54, !dbg !107
  %cusan_ptrEpochCast759 = trunc i64 %cusan_ptrEpoch758 to i8, !dbg !107
  %cusan_isEpochInvalid760 = icmp ugt i8 %cusan_ptrEpochCast759, %cusan_epochRem, !dbg !107
  %cusan_isLocali1761 = trunc i64 %cusan_isLocal755 to i1, !dbg !107
  %cusan_isEpochInvalidOrPtr762 = and i1 %cusan_isEpochInvalid760, %cusan_isLocali1761, !dbg !107
  %cusan_tagPart763 = lshr i64 %cusan_ptrInt750, %cusan_dynOff757, !dbg !107
  %cusan_tag764 = and i64 %cusan_tagPart763, 63, !dbg !107
  %cusan_alignMask765 = shl i64 8, %cusan_tag764, !dbg !107
  %cusan_alignMask766 = sub i64 %cusan_alignMask765, 1, !dbg !107
  %cusan_alignMask767 = xor i64 %cusan_alignMask766, -1, !dbg !107
  %cusan_alignedPtrInt768 = and i64 %cusan_rawPtrInt752, %cusan_alignMask767, !dbg !107
  %cusan_alignedPtr769 = inttoptr i64 %cusan_alignedPtrInt768 to ptr, !dbg !107
  %cusan_exactSize770 = load i64, ptr %cusan_alignedPtr769, align 8, !dbg !107
  %cusan_bound771 = add i64 %cusan_rawPtrInt752, 4, !dbg !107
  %cusan_sizeBound772 = add i64 %cusan_alignedPtrInt768, %cusan_exactSize770, !dbg !107
  %cusan_isInvalid773 = icmp ugt i64 %cusan_bound771, %cusan_sizeBound772, !dbg !107
  %cusan_accessOff774 = sub i64 %cusan_rawPtrInt752, %cusan_alignedPtrInt768, !dbg !107
  %cusan_isInvalidLeft775 = icmp slt i64 %cusan_accessOff774, 8, !dbg !107
  %cusan_isInvalid776 = or i1 %cusan_isInvalid773, %cusan_isInvalidLeft775, !dbg !107
  %cusan_isInvalidFinal777 = or i1 %cusan_isInvalid776, %cusan_isInvalidPtr751, !dbg !107
  %cusan_isInvalidOrEpoch778 = or i1 %cusan_isInvalidFinal777, %cusan_isEpochInvalidOrPtr762, !dbg !107
  br i1 %cusan_isInvalidOrEpoch778, label %cusan_warn779, label %mem.cont780, !dbg !107, !prof !18

mem.cont780:                                      ; preds = %cusan_warn779, %117
  %121 = load float, ptr %cusan_rawPtr753, align 4, !dbg !107, !tbaa !32, !cusan_instrumented !13
  %cusan_ptrInt781 = ptrtoint ptr %cusan_newGEP to i64, !dbg !108
  %cusan_isInvalidPtr782 = icmp uge i64 %cusan_ptrInt781, -9223372036854775808, !dbg !108
  %cusan_rawPtrInt783 = and i64 %cusan_ptrInt781, -1152640029630136321, !dbg !108
  %cusan_rawPtr784 = inttoptr i64 %cusan_rawPtrInt783 to ptr, !dbg !108
  %cusan_isLocalShifted785 = lshr i64 %cusan_ptrInt781, 48, !dbg !108
  %cusan_isLocal786 = and i64 %cusan_isLocalShifted785, 1, !dbg !108
  %cusan_dynOff787 = mul i64 %cusan_isLocal786, 8, !dbg !108
  %cusan_dynOff788 = add i64 %cusan_dynOff787, 41, !dbg !108
  %cusan_ptrEpoch789 = lshr i64 %cusan_ptrInt781, 54, !dbg !108
  %cusan_ptrEpochCast790 = trunc i64 %cusan_ptrEpoch789 to i8, !dbg !108
  %cusan_isEpochInvalid791 = icmp ugt i8 %cusan_ptrEpochCast790, %cusan_epochRem, !dbg !108
  %cusan_isLocali1792 = trunc i64 %cusan_isLocal786 to i1, !dbg !108
  %cusan_isEpochInvalidOrPtr793 = and i1 %cusan_isEpochInvalid791, %cusan_isLocali1792, !dbg !108
  %cusan_tagPart794 = lshr i64 %cusan_ptrInt781, %cusan_dynOff788, !dbg !108
  %cusan_tag795 = and i64 %cusan_tagPart794, 63, !dbg !108
  %cusan_alignMask796 = shl i64 8, %cusan_tag795, !dbg !108
  %cusan_alignMask797 = sub i64 %cusan_alignMask796, 1, !dbg !108
  %cusan_alignMask798 = xor i64 %cusan_alignMask797, -1, !dbg !108
  %cusan_alignedPtrInt799 = and i64 %cusan_rawPtrInt783, %cusan_alignMask798, !dbg !108
  %cusan_alignedPtr800 = inttoptr i64 %cusan_alignedPtrInt799 to ptr, !dbg !108
  %cusan_exactSize801 = load i64, ptr %cusan_alignedPtr800, align 8, !dbg !108
  %cusan_bound802 = add i64 %cusan_rawPtrInt783, 4, !dbg !108
  %cusan_sizeBound803 = add i64 %cusan_alignedPtrInt799, %cusan_exactSize801, !dbg !108
  %cusan_isInvalid804 = icmp ugt i64 %cusan_bound802, %cusan_sizeBound803, !dbg !108
  %cusan_accessOff805 = sub i64 %cusan_rawPtrInt783, %cusan_alignedPtrInt799, !dbg !108
  %cusan_isInvalidLeft806 = icmp slt i64 %cusan_accessOff805, 8, !dbg !108
  %cusan_isInvalid807 = or i1 %cusan_isInvalid804, %cusan_isInvalidLeft806, !dbg !108
  %cusan_isInvalidFinal808 = or i1 %cusan_isInvalid807, %cusan_isInvalidPtr782, !dbg !108
  %cusan_isInvalidOrEpoch809 = or i1 %cusan_isInvalidFinal808, %cusan_isEpochInvalidOrPtr793, !dbg !108
  br i1 %cusan_isInvalidOrEpoch809, label %cusan_warn810, label %mem.cont811, !dbg !108, !prof !18

mem.cont811:                                      ; preds = %cusan_warn810, %mem.cont780
  %122 = load float, ptr %cusan_rawPtr784, align 4, !dbg !108, !tbaa !32, !cusan_instrumented !13
  %123 = fmul contract float %121, %122, !dbg !109
  %124 = add nsw i32 %116, %23, !dbg !110
  %125 = sext i32 %124 to i64, !dbg !111
  %126 = getelementptr inbounds float, ptr %2, i64 %125, !dbg !111
  %cusan_origPtrInt192 = ptrtoint ptr %2 to i64, !dbg !112
  %cusan_gepPtrInt193 = ptrtoint ptr %126 to i64, !dbg !112
  %cusan_isLocalShifted194 = lshr i64 %cusan_origPtrInt192, 48, !dbg !112
  %cusan_isLocal195 = and i64 %cusan_isLocalShifted194, 1, !dbg !112
  %cusan_dynOff196 = mul i64 %cusan_isLocal195, 8, !dbg !112
  %cusan_dynOff197 = add i64 %cusan_dynOff196, 41, !dbg !112
  %cusan_tagPart198 = lshr i64 %cusan_origPtrInt192, %cusan_dynOff197, !dbg !112
  %cusan_tag199 = and i64 %cusan_tagPart198, 63, !dbg !112
  %cusan_shiftBaseSize200 = add i64 %cusan_tag199, 3, !dbg !112
  %cusan_leastBits201 = xor i64 %cusan_origPtrInt192, %cusan_gepPtrInt193, !dbg !112
  %cusan_isInvalid202 = lshr i64 %cusan_leastBits201, %cusan_shiftBaseSize200, !dbg !112
  %cusan_isInvalidCmp203 = icmp ugt i64 %cusan_isInvalid202, 0, !dbg !112
  %cusan_isInvalidZExt204 = zext i1 %cusan_isInvalidCmp203 to i64, !dbg !112
  %cusan_isInvalidShifted205 = shl i64 %cusan_isInvalidZExt204, 63, !dbg !112
  %cusan_newGEPInt206 = or i64 %cusan_gepPtrInt193, %cusan_isInvalidShifted205, !dbg !112
  %cusan_newGEP207 = inttoptr i64 %cusan_newGEPInt206 to ptr, !dbg !112
  %cusan_ptrInt812 = ptrtoint ptr %126 to i64, !dbg !112
  %cusan_isInvalidPtr813 = icmp uge i64 %cusan_ptrInt812, -9223372036854775808, !dbg !112
  %cusan_rawPtrInt814 = and i64 %cusan_ptrInt812, -1152640029630136321, !dbg !112
  %cusan_rawPtr815 = inttoptr i64 %cusan_rawPtrInt814 to ptr, !dbg !112
  %cusan_isLocalShifted816 = lshr i64 %cusan_ptrInt812, 48, !dbg !112
  %cusan_isLocal817 = and i64 %cusan_isLocalShifted816, 1, !dbg !112
  %cusan_dynOff818 = mul i64 %cusan_isLocal817, 8, !dbg !112
  %cusan_dynOff819 = add i64 %cusan_dynOff818, 41, !dbg !112
  %cusan_ptrEpoch820 = lshr i64 %cusan_ptrInt812, 54, !dbg !112
  %cusan_ptrEpochCast821 = trunc i64 %cusan_ptrEpoch820 to i8, !dbg !112
  %cusan_isEpochInvalid822 = icmp ugt i8 %cusan_ptrEpochCast821, %cusan_epochRem, !dbg !112
  %cusan_isLocali1823 = trunc i64 %cusan_isLocal817 to i1, !dbg !112
  %cusan_isEpochInvalidOrPtr824 = and i1 %cusan_isEpochInvalid822, %cusan_isLocali1823, !dbg !112
  %cusan_tagPart825 = lshr i64 %cusan_ptrInt812, %cusan_dynOff819, !dbg !112
  %cusan_tag826 = and i64 %cusan_tagPart825, 63, !dbg !112
  %cusan_alignMask827 = shl i64 8, %cusan_tag826, !dbg !112
  %cusan_alignMask828 = sub i64 %cusan_alignMask827, 1, !dbg !112
  %cusan_alignMask829 = xor i64 %cusan_alignMask828, -1, !dbg !112
  %cusan_alignedPtrInt830 = and i64 %cusan_rawPtrInt814, %cusan_alignMask829, !dbg !112
  %cusan_alignedPtr831 = inttoptr i64 %cusan_alignedPtrInt830 to ptr, !dbg !112
  %cusan_exactSize832 = load i64, ptr %cusan_alignedPtr831, align 8, !dbg !112
  %cusan_bound833 = add i64 %cusan_rawPtrInt814, 4, !dbg !112
  %cusan_sizeBound834 = add i64 %cusan_alignedPtrInt830, %cusan_exactSize832, !dbg !112
  %cusan_isInvalid835 = icmp ugt i64 %cusan_bound833, %cusan_sizeBound834, !dbg !112
  %cusan_accessOff836 = sub i64 %cusan_rawPtrInt814, %cusan_alignedPtrInt830, !dbg !112
  %cusan_isInvalidLeft837 = icmp slt i64 %cusan_accessOff836, 8, !dbg !112
  %cusan_isInvalid838 = or i1 %cusan_isInvalid835, %cusan_isInvalidLeft837, !dbg !112
  %cusan_isInvalidFinal839 = or i1 %cusan_isInvalid838, %cusan_isInvalidPtr813, !dbg !112
  %cusan_isInvalidOrEpoch840 = or i1 %cusan_isInvalidFinal839, %cusan_isEpochInvalidOrPtr824, !dbg !112
  br i1 %cusan_isInvalidOrEpoch840, label %cusan_warn841, label %mem.cont842, !dbg !112, !prof !18

mem.cont842:                                      ; preds = %cusan_warn841, %mem.cont811
  %127 = load float, ptr %cusan_rawPtr815, align 4, !dbg !112, !tbaa !32, !cusan_instrumented !13
  %128 = fsub contract float %127, %123, !dbg !112
  %cusan_ptrInt843 = ptrtoint ptr %cusan_newGEP207 to i64, !dbg !112
  %cusan_isInvalidPtr844 = icmp uge i64 %cusan_ptrInt843, -9223372036854775808, !dbg !112
  %cusan_rawPtrInt845 = and i64 %cusan_ptrInt843, -1152640029630136321, !dbg !112
  %cusan_rawPtr846 = inttoptr i64 %cusan_rawPtrInt845 to ptr, !dbg !112
  %cusan_isLocalShifted847 = lshr i64 %cusan_ptrInt843, 48, !dbg !112
  %cusan_isLocal848 = and i64 %cusan_isLocalShifted847, 1, !dbg !112
  %cusan_dynOff849 = mul i64 %cusan_isLocal848, 8, !dbg !112
  %cusan_dynOff850 = add i64 %cusan_dynOff849, 41, !dbg !112
  %cusan_ptrEpoch851 = lshr i64 %cusan_ptrInt843, 54, !dbg !112
  %cusan_ptrEpochCast852 = trunc i64 %cusan_ptrEpoch851 to i8, !dbg !112
  %cusan_isEpochInvalid853 = icmp ugt i8 %cusan_ptrEpochCast852, %cusan_epochRem, !dbg !112
  %cusan_isLocali1854 = trunc i64 %cusan_isLocal848 to i1, !dbg !112
  %cusan_isEpochInvalidOrPtr855 = and i1 %cusan_isEpochInvalid853, %cusan_isLocali1854, !dbg !112
  %cusan_tagPart856 = lshr i64 %cusan_ptrInt843, %cusan_dynOff850, !dbg !112
  %cusan_tag857 = and i64 %cusan_tagPart856, 63, !dbg !112
  %cusan_alignMask858 = shl i64 8, %cusan_tag857, !dbg !112
  %cusan_alignMask859 = sub i64 %cusan_alignMask858, 1, !dbg !112
  %cusan_alignMask860 = xor i64 %cusan_alignMask859, -1, !dbg !112
  %cusan_alignedPtrInt861 = and i64 %cusan_rawPtrInt845, %cusan_alignMask860, !dbg !112
  %cusan_alignedPtr862 = inttoptr i64 %cusan_alignedPtrInt861 to ptr, !dbg !112
  %cusan_exactSize863 = load i64, ptr %cusan_alignedPtr862, align 8, !dbg !112
  %cusan_bound864 = add i64 %cusan_rawPtrInt845, 4, !dbg !112
  %cusan_sizeBound865 = add i64 %cusan_alignedPtrInt861, %cusan_exactSize863, !dbg !112
  %cusan_isInvalid866 = icmp ugt i64 %cusan_bound864, %cusan_sizeBound865, !dbg !112
  %cusan_accessOff867 = sub i64 %cusan_rawPtrInt845, %cusan_alignedPtrInt861, !dbg !112
  %cusan_isInvalidLeft868 = icmp slt i64 %cusan_accessOff867, 8, !dbg !112
  %cusan_isInvalid869 = or i1 %cusan_isInvalid866, %cusan_isInvalidLeft868, !dbg !112
  %cusan_isInvalidFinal870 = or i1 %cusan_isInvalid869, %cusan_isInvalidPtr844, !dbg !112
  %cusan_isInvalidOrEpoch871 = or i1 %cusan_isInvalidFinal870, %cusan_isEpochInvalidOrPtr855, !dbg !112
  br i1 %cusan_isInvalidOrEpoch871, label %cusan_warn872, label %mem.cont873, !dbg !112, !prof !18

mem.cont873:                                      ; preds = %cusan_warn872, %mem.cont842
  store float %128, ptr %cusan_rawPtr846, align 4, !dbg !112, !tbaa !32, !cusan_instrumented !13
  br label %129, !dbg !116

129:                                              ; preds = %mem.cont873, %115, %mem.cont222, %mem.cont
  ret void, !dbg !116

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !78, !cusan_instrumented !13
  br label %mem.cont, !dbg !78

cusan_warn221:                                    ; preds = %27
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !91, !cusan_instrumented !13
  br label %mem.cont222, !dbg !91

cusan_warn252:                                    ; preds = %38
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !96, !cusan_instrumented !13
  br label %mem.cont253, !dbg !96

cusan_warn283:                                    ; preds = %mem.cont253
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !98, !cusan_instrumented !13
  br label %mem.cont284, !dbg !98

cusan_warn314:                                    ; preds = %mem.cont284
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !13
  br label %mem.cont315, !dbg !100

cusan_warn345:                                    ; preds = %mem.cont315
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !96, !cusan_instrumented !13
  br label %mem.cont346, !dbg !96

cusan_warn376:                                    ; preds = %mem.cont346
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !98, !cusan_instrumented !13
  br label %mem.cont377, !dbg !98

cusan_warn407:                                    ; preds = %mem.cont377
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !13
  br label %mem.cont408, !dbg !100

cusan_warn438:                                    ; preds = %71
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !96, !cusan_instrumented !13
  br label %mem.cont439, !dbg !96

cusan_warn469:                                    ; preds = %mem.cont439
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !98, !cusan_instrumented !13
  br label %mem.cont470, !dbg !98

cusan_warn500:                                    ; preds = %mem.cont470
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !100, !cusan_instrumented !13
  br label %mem.cont501, !dbg !100

cusan_warn531:                                    ; preds = %85
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !13
  br label %mem.cont532, !dbg !107

cusan_warn562:                                    ; preds = %mem.cont532
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !108, !cusan_instrumented !13
  br label %mem.cont563, !dbg !108

cusan_warn593:                                    ; preds = %mem.cont563
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !13
  br label %mem.cont594, !dbg !112

cusan_warn624:                                    ; preds = %mem.cont594
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !13
  br label %mem.cont625, !dbg !112

cusan_warn655:                                    ; preds = %mem.cont625
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !13
  br label %mem.cont656, !dbg !107

cusan_warn686:                                    ; preds = %mem.cont656
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !108, !cusan_instrumented !13
  br label %mem.cont687, !dbg !108

cusan_warn717:                                    ; preds = %mem.cont687
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !13
  br label %mem.cont718, !dbg !112

cusan_warn748:                                    ; preds = %mem.cont718
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !13
  br label %mem.cont749, !dbg !112

cusan_warn779:                                    ; preds = %117
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !13
  br label %mem.cont780, !dbg !107

cusan_warn810:                                    ; preds = %mem.cont780
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !108, !cusan_instrumented !13
  br label %mem.cont811, !dbg !108

cusan_warn841:                                    ; preds = %mem.cont811
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !13
  br label %mem.cont842, !dbg !112

cusan_warn872:                                    ; preds = %mem.cont842
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !13
  br label %mem.cont873, !dbg !112
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.f(float) #4

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #5 {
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
define void @cusan_dummy_warning() local_unnamed_addr #5 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #6

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #5 = { alwaysinline }
attributes #6 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nounwind }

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
!7 = !DIFile(filename: "gramschmidt.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/GRAMSCHM")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "gramschmidt_kernel1", scope: !7, file: !7, line: 109, type: !12, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 111, column: 13, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 111, column: 26, scope: !11)
!22 = !DILocation(line: 111, column: 24, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 111, column: 39, scope: !11)
!26 = !DILocation(line: 113, column: 11, scope: !11)
!27 = !DILocation(line: 116, column: 19, scope: !11)
!28 = !DILocation(line: 116, column: 5, scope: !11)
!29 = !DILocation(line: 117, column: 18, scope: !11)
!30 = !DILocation(line: 117, column: 23, scope: !11)
!31 = !DILocation(line: 117, column: 14, scope: !11)
!32 = !{!33, !33, i64 0}
!33 = !{!"float", !34, i64 0}
!34 = !{!"omnipotent char", !35, i64 0}
!35 = !{!"Simple C++ TBAA"}
!36 = !DILocation(line: 117, column: 28, scope: !11)
!37 = !DILocation(line: 117, column: 11, scope: !11)
!38 = !DILocation(line: 116, column: 30, scope: !11)
!39 = distinct !{!39, !28, !40, !41}
!40 = !DILocation(line: 118, column: 5, scope: !11)
!41 = !{!"llvm.loop.mustprogress"}
!42 = distinct !{!42, !43}
!43 = !{!"llvm.loop.unroll.disable"}
!44 = !DILocation(line: 318, column: 44, scope: !45, inlinedAt: !47)
!45 = distinct !DISubprogram(name: "sqrtf", scope: !46, file: !46, line: 318, type: !12, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!46 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!47 = distinct !DILocation(line: 174, column: 43, scope: !48, inlinedAt: !50)
!48 = distinct !DISubprogram(name: "sqrt", scope: !49, file: !49, line: 174, type: !12, scopeLine: 174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!49 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!50 = distinct !DILocation(line: 119, column: 21, scope: !11)
!51 = !DILocation(line: 0, scope: !11)
!52 = !DILocation(line: 119, column: 14, scope: !11)
!53 = !DILocation(line: 119, column: 5, scope: !11)
!54 = !DILocation(line: 119, column: 19, scope: !11)
!55 = !DILocation(line: 120, column: 3, scope: !11)
!56 = !DILocation(line: 121, column: 1, scope: !11)
!57 = distinct !DISubprogram(name: "gramschmidt_kernel2", scope: !7, file: !7, line: 123, type: !12, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!58 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !59)
!59 = distinct !DILocation(line: 125, column: 11, scope: !57)
!60 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !61)
!61 = distinct !DILocation(line: 125, column: 24, scope: !57)
!62 = !DILocation(line: 125, column: 22, scope: !57)
!63 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !64)
!64 = distinct !DILocation(line: 125, column: 37, scope: !57)
!65 = !DILocation(line: 125, column: 35, scope: !57)
!66 = !DILocation(line: 127, column: 9, scope: !57)
!67 = !DILocation(line: 128, column: 25, scope: !57)
!68 = !DILocation(line: 128, column: 30, scope: !57)
!69 = !DILocation(line: 128, column: 21, scope: !57)
!70 = !DILocation(line: 128, column: 46, scope: !57)
!71 = !DILocation(line: 128, column: 37, scope: !57)
!72 = !DILocation(line: 128, column: 35, scope: !57)
!73 = !DILocation(line: 128, column: 5, scope: !57)
!74 = !DILocation(line: 128, column: 19, scope: !57)
!75 = !DILocation(line: 129, column: 3, scope: !57)
!76 = !DILocation(line: 130, column: 1, scope: !57)
!77 = distinct !DISubprogram(name: "gramschmidt_kernel3", scope: !7, file: !7, line: 132, type: !12, scopeLine: 133, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!78 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !79)
!79 = distinct !DILocation(line: 134, column: 11, scope: !77)
!80 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !81)
!81 = distinct !DILocation(line: 134, column: 24, scope: !77)
!82 = !DILocation(line: 134, column: 22, scope: !77)
!83 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !84)
!84 = distinct !DILocation(line: 134, column: 37, scope: !77)
!85 = !DILocation(line: 134, column: 35, scope: !77)
!86 = !DILocation(line: 136, column: 10, scope: !77)
!87 = !DILocation(line: 136, column: 15, scope: !77)
!88 = !DILocation(line: 137, column: 9, scope: !77)
!89 = !DILocation(line: 137, column: 14, scope: !77)
!90 = !DILocation(line: 137, column: 5, scope: !77)
!91 = !DILocation(line: 137, column: 19, scope: !77)
!92 = !DILocation(line: 140, column: 19, scope: !77)
!93 = !DILocation(line: 140, column: 5, scope: !77)
!94 = !DILocation(line: 141, column: 28, scope: !77)
!95 = !DILocation(line: 141, column: 33, scope: !77)
!96 = !DILocation(line: 141, column: 24, scope: !77)
!97 = !DILocation(line: 141, column: 49, scope: !77)
!98 = !DILocation(line: 141, column: 40, scope: !77)
!99 = !DILocation(line: 141, column: 38, scope: !77)
!100 = !DILocation(line: 141, column: 21, scope: !77)
!101 = !DILocation(line: 140, column: 30, scope: !77)
!102 = distinct !{!102, !93, !103, !41}
!103 = !DILocation(line: 142, column: 5, scope: !77)
!104 = !DILocation(line: 144, column: 5, scope: !77)
!105 = !DILocation(line: 145, column: 28, scope: !77)
!106 = !DILocation(line: 145, column: 33, scope: !77)
!107 = !DILocation(line: 145, column: 24, scope: !77)
!108 = !DILocation(line: 145, column: 40, scope: !77)
!109 = !DILocation(line: 145, column: 38, scope: !77)
!110 = !DILocation(line: 145, column: 16, scope: !77)
!111 = !DILocation(line: 145, column: 7, scope: !77)
!112 = !DILocation(line: 145, column: 21, scope: !77)
!113 = !DILocation(line: 144, column: 30, scope: !77)
!114 = distinct !{!114, !104, !115, !41}
!115 = !DILocation(line: 146, column: 5, scope: !77)
!116 = !DILocation(line: 148, column: 1, scope: !77)
