; ModuleID = './alexnet_host-sm_120.ll'
source_filename = "alexnet_host.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@kernelTemplate = dso_local local_unnamed_addr addrspace(4) externally_initialized constant [25 x i32] [i32 0, i32 1, i32 2, i32 3, i32 4, i32 29, i32 30, i32 31, i32 32, i32 33, i32 58, i32 59, i32 60, i32 61, i32 62, i32 87, i32 88, i32 89, i32 90, i32 91, i32 116, i32 117, i32 118, i32 119, i32 120], align 4
@kernelTemplate2 = dso_local local_unnamed_addr addrspace(4) externally_initialized constant [25 x i32] [i32 0, i32 1, i32 2, i32 3, i32 4, i32 13, i32 14, i32 15, i32 16, i32 17, i32 26, i32 27, i32 28, i32 29, i32 30, i32 39, i32 40, i32 41, i32 42, i32 43, i32 52, i32 53, i32 54, i32 55, i32 56], align 4
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17executeFirstLayerPfS_S_S_ii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !11 {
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
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !15
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !15
  %9 = add i32 %8, %7, !dbg !15
  %10 = add i32 %cusan_tid_x, %9, !dbg !15
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !15
  %12 = mul i32 %cusan_blk_z, %11, !dbg !15
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !15
  %14 = add i32 %13, %12, !dbg !15
  %15 = add i32 %cusan_blk_x, %14, !dbg !15
  %16 = mul i32 %15, %blockSize, !dbg !15
  %17 = add i32 %10, %16, !dbg !15
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !15
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !15
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !15
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !15
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !15
  %18 = add i64 %cusan_lowerV, 1, !dbg !15
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !15
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !15
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !15
  %cusan_isInvalid114 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !15
  br i1 %cusan_isInvalid114, label %cusan_warn, label %mem.cont, !dbg !15, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !15
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !15
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !20
  %21 = add i32 %4, %20, !dbg !23
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !24
  %23 = add i32 %5, %22, !dbg !27
  %24 = mul nsw i32 %21, 2724, !dbg !28
  %25 = mul nsw i32 %23, 12, !dbg !29
  %26 = add i32 %25, %24
  %27 = mul nuw nsw i32 %19, 363
  %28 = or disjoint i32 %26, 1
  %29 = add nuw i32 %27, 121, !dbg !30
  %30 = or disjoint i32 %26, 2
  %31 = add nuw i32 %27, 242, !dbg !30
  br label %32, !dbg !31

32:                                               ; preds = %53, %mem.cont
  %33 = phi i32 [ 0, %mem.cont ], [ %54, %53 ]
  %34 = phi float [ 0.000000e+00, %mem.cont ], [ %.lcssa, %53 ]
  %35 = mul nuw nsw i32 %33, 681
  %36 = mul nuw nsw i32 %33, 11
  %37 = add nuw nsw i32 %36, %27
  %38 = add nuw i32 %29, %36
  %39 = add nuw i32 %31, %36
  br label %56, !dbg !32

40:                                               ; preds = %53
  %.lcssa.lcssa = phi float [ %.lcssa, %53 ], !dbg !33
  %41 = zext nneg i32 %19 to i64, !dbg !34
  %42 = getelementptr inbounds nuw float, ptr %0, i64 %41, !dbg !34
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !34
  %cusan_gepPtrInt = ptrtoint ptr %42 to i64, !dbg !34
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !34
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !34
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !34
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !34
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !34
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !34
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !34
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !34
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !34
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !34
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !34
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !34
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !34
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !34
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !34
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !34
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !34
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !34
  %cusan_isLocalShifted115 = lshr i64 %cusan_ptrInt, 48, !dbg !34
  %cusan_isLocal116 = and i64 %cusan_isLocalShifted115, 1, !dbg !34
  %cusan_dynOff117 = mul i64 %cusan_isLocal116, 8, !dbg !34
  %cusan_dynOff118 = add i64 %cusan_dynOff117, 41, !dbg !34
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !34
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !34
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !34
  %cusan_isLocali1 = trunc i64 %cusan_isLocal116 to i1, !dbg !34
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !34
  %cusan_tagPart119 = lshr i64 %cusan_ptrInt, %cusan_dynOff118, !dbg !34
  %cusan_tag120 = and i64 %cusan_tagPart119, 63, !dbg !34
  %cusan_alignMask = shl i64 8, %cusan_tag120, !dbg !34
  %cusan_alignMask121 = sub i64 %cusan_alignMask, 1, !dbg !34
  %cusan_alignMask122 = xor i64 %cusan_alignMask121, -1, !dbg !34
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask122, !dbg !34
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !34
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !34
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !34
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !34
  %cusan_isInvalid123 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !34
  %cusan_accessOff124 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !34
  %cusan_isInvalidLeft125 = icmp slt i64 %cusan_accessOff124, 8, !dbg !34
  %cusan_isInvalid126 = or i1 %cusan_isInvalid123, %cusan_isInvalidLeft125, !dbg !34
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid126, %cusan_isInvalidPtr, !dbg !34
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !34
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn127, label %mem.cont128, !dbg !34, !prof !19

mem.cont128:                                      ; preds = %cusan_warn127, %40
  %43 = load float, ptr %cusan_rawPtr, align 4, !dbg !34, !tbaa !35, !cusan_instrumented !14
  %44 = fadd contract float %.lcssa.lcssa, %43, !dbg !39
  %45 = fcmp contract olt float %44, 0.000000e+00, !dbg !40
  %46 = select i1 %45, float 0.000000e+00, float %44, !dbg !40
  %47 = mul nuw nsw i32 %19, 3025, !dbg !41
  %48 = mul nsw i32 %21, 55, !dbg !42
  %49 = add nsw i32 %48, %47, !dbg !43
  %50 = add nsw i32 %49, %23, !dbg !44
  %51 = sext i32 %50 to i64, !dbg !45
  %52 = getelementptr inbounds float, ptr %3, i64 %51, !dbg !45
  %cusan_origPtrInt2 = ptrtoint ptr %3 to i64, !dbg !46
  %cusan_gepPtrInt3 = ptrtoint ptr %52 to i64, !dbg !46
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !46
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !46
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !46
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !46
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !46
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !46
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !46
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !46
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !46
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !46
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !46
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !46
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !46
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !46
  %cusan_ptrInt129 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !46
  %cusan_isInvalidPtr130 = icmp uge i64 %cusan_ptrInt129, -9223372036854775808, !dbg !46
  %cusan_rawPtrInt131 = and i64 %cusan_ptrInt129, -1152640029630136321, !dbg !46
  %cusan_rawPtr132 = inttoptr i64 %cusan_rawPtrInt131 to ptr, !dbg !46
  %cusan_isLocalShifted133 = lshr i64 %cusan_ptrInt129, 48, !dbg !46
  %cusan_isLocal134 = and i64 %cusan_isLocalShifted133, 1, !dbg !46
  %cusan_dynOff135 = mul i64 %cusan_isLocal134, 8, !dbg !46
  %cusan_dynOff136 = add i64 %cusan_dynOff135, 41, !dbg !46
  %cusan_ptrEpoch137 = lshr i64 %cusan_ptrInt129, 54, !dbg !46
  %cusan_ptrEpochCast138 = trunc i64 %cusan_ptrEpoch137 to i8, !dbg !46
  %cusan_isEpochInvalid139 = icmp ugt i8 %cusan_ptrEpochCast138, %cusan_epochRem, !dbg !46
  %cusan_isLocali1140 = trunc i64 %cusan_isLocal134 to i1, !dbg !46
  %cusan_isEpochInvalidOrPtr141 = and i1 %cusan_isEpochInvalid139, %cusan_isLocali1140, !dbg !46
  %cusan_tagPart142 = lshr i64 %cusan_ptrInt129, %cusan_dynOff136, !dbg !46
  %cusan_tag143 = and i64 %cusan_tagPart142, 63, !dbg !46
  %cusan_alignMask144 = shl i64 8, %cusan_tag143, !dbg !46
  %cusan_alignMask145 = sub i64 %cusan_alignMask144, 1, !dbg !46
  %cusan_alignMask146 = xor i64 %cusan_alignMask145, -1, !dbg !46
  %cusan_alignedPtrInt147 = and i64 %cusan_rawPtrInt131, %cusan_alignMask146, !dbg !46
  %cusan_alignedPtr148 = inttoptr i64 %cusan_alignedPtrInt147 to ptr, !dbg !46
  %cusan_exactSize149 = load i64, ptr %cusan_alignedPtr148, align 8, !dbg !46
  %cusan_bound150 = add i64 %cusan_rawPtrInt131, 4, !dbg !46
  %cusan_sizeBound151 = add i64 %cusan_alignedPtrInt147, %cusan_exactSize149, !dbg !46
  %cusan_isInvalid152 = icmp ugt i64 %cusan_bound150, %cusan_sizeBound151, !dbg !46
  %cusan_accessOff153 = sub i64 %cusan_rawPtrInt131, %cusan_alignedPtrInt147, !dbg !46
  %cusan_isInvalidLeft154 = icmp slt i64 %cusan_accessOff153, 8, !dbg !46
  %cusan_isInvalid155 = or i1 %cusan_isInvalid152, %cusan_isInvalidLeft154, !dbg !46
  %cusan_isInvalidFinal156 = or i1 %cusan_isInvalid155, %cusan_isInvalidPtr130, !dbg !46
  %cusan_isInvalidOrEpoch157 = or i1 %cusan_isInvalidFinal156, %cusan_isEpochInvalidOrPtr141, !dbg !46
  br i1 %cusan_isInvalidOrEpoch157, label %cusan_warn158, label %mem.cont159, !dbg !46, !prof !19

mem.cont159:                                      ; preds = %cusan_warn158, %mem.cont128
  store float %46, ptr %cusan_rawPtr132, align 4, !dbg !46, !tbaa !35, !cusan_instrumented !14
  ret void, !dbg !47

53:                                               ; preds = %mem.cont345
  %.lcssa = phi float [ %90, %mem.cont345 ], !dbg !33
  %54 = add nuw nsw i32 %33, 1, !dbg !48
  %55 = icmp eq i32 %54, 11, !dbg !49
  br i1 %55, label %40, label %32, !dbg !31, !llvm.loop !50

56:                                               ; preds = %mem.cont345, %32
  %57 = phi i32 [ 0, %32 ], [ %91, %mem.cont345 ]
  %58 = phi float [ %34, %32 ], [ %90, %mem.cont345 ]
  %59 = mul nuw nsw i32 %57, 3, !dbg !54
  %60 = add nuw nsw i32 %59, %35, !dbg !55
  %61 = add i32 %60, %26, !dbg !56
  %62 = sext i32 %61 to i64, !dbg !57
  %63 = getelementptr inbounds float, ptr %1, i64 %62, !dbg !57
  %cusan_origPtrInt18 = ptrtoint ptr %1 to i64, !dbg !57
  %cusan_gepPtrInt19 = ptrtoint ptr %63 to i64, !dbg !57
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !57
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !57
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !57
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !57
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !57
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !57
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !57
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !57
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !57
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !57
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !57
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !57
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !57
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !57
  %cusan_ptrInt160 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !57
  %cusan_isInvalidPtr161 = icmp uge i64 %cusan_ptrInt160, -9223372036854775808, !dbg !57
  %cusan_rawPtrInt162 = and i64 %cusan_ptrInt160, -1152640029630136321, !dbg !57
  %cusan_rawPtr163 = inttoptr i64 %cusan_rawPtrInt162 to ptr, !dbg !57
  %cusan_isLocalShifted164 = lshr i64 %cusan_ptrInt160, 48, !dbg !57
  %cusan_isLocal165 = and i64 %cusan_isLocalShifted164, 1, !dbg !57
  %cusan_dynOff166 = mul i64 %cusan_isLocal165, 8, !dbg !57
  %cusan_dynOff167 = add i64 %cusan_dynOff166, 41, !dbg !57
  %cusan_ptrEpoch168 = lshr i64 %cusan_ptrInt160, 54, !dbg !57
  %cusan_ptrEpochCast169 = trunc i64 %cusan_ptrEpoch168 to i8, !dbg !57
  %cusan_isEpochInvalid170 = icmp ugt i8 %cusan_ptrEpochCast169, %cusan_epochRem, !dbg !57
  %cusan_isLocali1171 = trunc i64 %cusan_isLocal165 to i1, !dbg !57
  %cusan_isEpochInvalidOrPtr172 = and i1 %cusan_isEpochInvalid170, %cusan_isLocali1171, !dbg !57
  %cusan_tagPart173 = lshr i64 %cusan_ptrInt160, %cusan_dynOff167, !dbg !57
  %cusan_tag174 = and i64 %cusan_tagPart173, 63, !dbg !57
  %cusan_alignMask175 = shl i64 8, %cusan_tag174, !dbg !57
  %cusan_alignMask176 = sub i64 %cusan_alignMask175, 1, !dbg !57
  %cusan_alignMask177 = xor i64 %cusan_alignMask176, -1, !dbg !57
  %cusan_alignedPtrInt178 = and i64 %cusan_rawPtrInt162, %cusan_alignMask177, !dbg !57
  %cusan_alignedPtr179 = inttoptr i64 %cusan_alignedPtrInt178 to ptr, !dbg !57
  %cusan_exactSize180 = load i64, ptr %cusan_alignedPtr179, align 8, !dbg !57
  %cusan_bound181 = add i64 %cusan_rawPtrInt162, 4, !dbg !57
  %cusan_sizeBound182 = add i64 %cusan_alignedPtrInt178, %cusan_exactSize180, !dbg !57
  %cusan_isInvalid183 = icmp ugt i64 %cusan_bound181, %cusan_sizeBound182, !dbg !57
  %cusan_accessOff184 = sub i64 %cusan_rawPtrInt162, %cusan_alignedPtrInt178, !dbg !57
  %cusan_isInvalidLeft185 = icmp slt i64 %cusan_accessOff184, 8, !dbg !57
  %cusan_isInvalid186 = or i1 %cusan_isInvalid183, %cusan_isInvalidLeft185, !dbg !57
  %cusan_isInvalidFinal187 = or i1 %cusan_isInvalid186, %cusan_isInvalidPtr161, !dbg !57
  %cusan_isInvalidOrEpoch188 = or i1 %cusan_isInvalidFinal187, %cusan_isEpochInvalidOrPtr172, !dbg !57
  br i1 %cusan_isInvalidOrEpoch188, label %cusan_warn189, label %mem.cont190, !dbg !57, !prof !19

mem.cont190:                                      ; preds = %cusan_warn189, %56
  %64 = load float, ptr %cusan_rawPtr163, align 4, !dbg !57, !tbaa !35, !cusan_instrumented !14
  %65 = add nuw nsw i32 %37, %57, !dbg !58
  %66 = zext nneg i32 %65 to i64, !dbg !59
  %67 = getelementptr inbounds nuw float, ptr %2, i64 %66, !dbg !59
  %cusan_origPtrInt34 = ptrtoint ptr %2 to i64, !dbg !59
  %cusan_gepPtrInt35 = ptrtoint ptr %67 to i64, !dbg !59
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !59
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !59
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !59
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !59
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !59
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !59
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !59
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !59
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !59
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !59
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !59
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !59
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !59
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !59
  %cusan_ptrInt191 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !59
  %cusan_isInvalidPtr192 = icmp uge i64 %cusan_ptrInt191, -9223372036854775808, !dbg !59
  %cusan_rawPtrInt193 = and i64 %cusan_ptrInt191, -1152640029630136321, !dbg !59
  %cusan_rawPtr194 = inttoptr i64 %cusan_rawPtrInt193 to ptr, !dbg !59
  %cusan_isLocalShifted195 = lshr i64 %cusan_ptrInt191, 48, !dbg !59
  %cusan_isLocal196 = and i64 %cusan_isLocalShifted195, 1, !dbg !59
  %cusan_dynOff197 = mul i64 %cusan_isLocal196, 8, !dbg !59
  %cusan_dynOff198 = add i64 %cusan_dynOff197, 41, !dbg !59
  %cusan_ptrEpoch199 = lshr i64 %cusan_ptrInt191, 54, !dbg !59
  %cusan_ptrEpochCast200 = trunc i64 %cusan_ptrEpoch199 to i8, !dbg !59
  %cusan_isEpochInvalid201 = icmp ugt i8 %cusan_ptrEpochCast200, %cusan_epochRem, !dbg !59
  %cusan_isLocali1202 = trunc i64 %cusan_isLocal196 to i1, !dbg !59
  %cusan_isEpochInvalidOrPtr203 = and i1 %cusan_isEpochInvalid201, %cusan_isLocali1202, !dbg !59
  %cusan_tagPart204 = lshr i64 %cusan_ptrInt191, %cusan_dynOff198, !dbg !59
  %cusan_tag205 = and i64 %cusan_tagPart204, 63, !dbg !59
  %cusan_alignMask206 = shl i64 8, %cusan_tag205, !dbg !59
  %cusan_alignMask207 = sub i64 %cusan_alignMask206, 1, !dbg !59
  %cusan_alignMask208 = xor i64 %cusan_alignMask207, -1, !dbg !59
  %cusan_alignedPtrInt209 = and i64 %cusan_rawPtrInt193, %cusan_alignMask208, !dbg !59
  %cusan_alignedPtr210 = inttoptr i64 %cusan_alignedPtrInt209 to ptr, !dbg !59
  %cusan_exactSize211 = load i64, ptr %cusan_alignedPtr210, align 8, !dbg !59
  %cusan_bound212 = add i64 %cusan_rawPtrInt193, 4, !dbg !59
  %cusan_sizeBound213 = add i64 %cusan_alignedPtrInt209, %cusan_exactSize211, !dbg !59
  %cusan_isInvalid214 = icmp ugt i64 %cusan_bound212, %cusan_sizeBound213, !dbg !59
  %cusan_accessOff215 = sub i64 %cusan_rawPtrInt193, %cusan_alignedPtrInt209, !dbg !59
  %cusan_isInvalidLeft216 = icmp slt i64 %cusan_accessOff215, 8, !dbg !59
  %cusan_isInvalid217 = or i1 %cusan_isInvalid214, %cusan_isInvalidLeft216, !dbg !59
  %cusan_isInvalidFinal218 = or i1 %cusan_isInvalid217, %cusan_isInvalidPtr192, !dbg !59
  %cusan_isInvalidOrEpoch219 = or i1 %cusan_isInvalidFinal218, %cusan_isEpochInvalidOrPtr203, !dbg !59
  br i1 %cusan_isInvalidOrEpoch219, label %cusan_warn220, label %mem.cont221, !dbg !59, !prof !19

mem.cont221:                                      ; preds = %cusan_warn220, %mem.cont190
  %68 = load float, ptr %cusan_rawPtr194, align 4, !dbg !59, !tbaa !35, !cusan_instrumented !14
  %69 = fmul contract float %64, %68, !dbg !60
  %70 = add i32 %28, %60, !dbg !61
  %71 = sext i32 %70 to i64, !dbg !62
  %72 = getelementptr inbounds float, ptr %1, i64 %71, !dbg !62
  %cusan_origPtrInt50 = ptrtoint ptr %1 to i64, !dbg !62
  %cusan_gepPtrInt51 = ptrtoint ptr %72 to i64, !dbg !62
  %cusan_isLocalShifted52 = lshr i64 %cusan_origPtrInt50, 48, !dbg !62
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !62
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !62
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !62
  %cusan_tagPart56 = lshr i64 %cusan_origPtrInt50, %cusan_dynOff55, !dbg !62
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !62
  %cusan_shiftBaseSize58 = add i64 %cusan_tag57, 3, !dbg !62
  %cusan_leastBits59 = xor i64 %cusan_origPtrInt50, %cusan_gepPtrInt51, !dbg !62
  %cusan_isInvalid60 = lshr i64 %cusan_leastBits59, %cusan_shiftBaseSize58, !dbg !62
  %cusan_isInvalidCmp61 = icmp ugt i64 %cusan_isInvalid60, 0, !dbg !62
  %cusan_isInvalidZExt62 = zext i1 %cusan_isInvalidCmp61 to i64, !dbg !62
  %cusan_isInvalidShifted63 = shl i64 %cusan_isInvalidZExt62, 63, !dbg !62
  %cusan_newGEPInt64 = or i64 %cusan_gepPtrInt51, %cusan_isInvalidShifted63, !dbg !62
  %cusan_newGEP65 = inttoptr i64 %cusan_newGEPInt64 to ptr, !dbg !62
  %cusan_ptrInt222 = ptrtoint ptr %cusan_newGEP65 to i64, !dbg !62
  %cusan_isInvalidPtr223 = icmp uge i64 %cusan_ptrInt222, -9223372036854775808, !dbg !62
  %cusan_rawPtrInt224 = and i64 %cusan_ptrInt222, -1152640029630136321, !dbg !62
  %cusan_rawPtr225 = inttoptr i64 %cusan_rawPtrInt224 to ptr, !dbg !62
  %cusan_isLocalShifted226 = lshr i64 %cusan_ptrInt222, 48, !dbg !62
  %cusan_isLocal227 = and i64 %cusan_isLocalShifted226, 1, !dbg !62
  %cusan_dynOff228 = mul i64 %cusan_isLocal227, 8, !dbg !62
  %cusan_dynOff229 = add i64 %cusan_dynOff228, 41, !dbg !62
  %cusan_ptrEpoch230 = lshr i64 %cusan_ptrInt222, 54, !dbg !62
  %cusan_ptrEpochCast231 = trunc i64 %cusan_ptrEpoch230 to i8, !dbg !62
  %cusan_isEpochInvalid232 = icmp ugt i8 %cusan_ptrEpochCast231, %cusan_epochRem, !dbg !62
  %cusan_isLocali1233 = trunc i64 %cusan_isLocal227 to i1, !dbg !62
  %cusan_isEpochInvalidOrPtr234 = and i1 %cusan_isEpochInvalid232, %cusan_isLocali1233, !dbg !62
  %cusan_tagPart235 = lshr i64 %cusan_ptrInt222, %cusan_dynOff229, !dbg !62
  %cusan_tag236 = and i64 %cusan_tagPart235, 63, !dbg !62
  %cusan_alignMask237 = shl i64 8, %cusan_tag236, !dbg !62
  %cusan_alignMask238 = sub i64 %cusan_alignMask237, 1, !dbg !62
  %cusan_alignMask239 = xor i64 %cusan_alignMask238, -1, !dbg !62
  %cusan_alignedPtrInt240 = and i64 %cusan_rawPtrInt224, %cusan_alignMask239, !dbg !62
  %cusan_alignedPtr241 = inttoptr i64 %cusan_alignedPtrInt240 to ptr, !dbg !62
  %cusan_exactSize242 = load i64, ptr %cusan_alignedPtr241, align 8, !dbg !62
  %cusan_bound243 = add i64 %cusan_rawPtrInt224, 4, !dbg !62
  %cusan_sizeBound244 = add i64 %cusan_alignedPtrInt240, %cusan_exactSize242, !dbg !62
  %cusan_isInvalid245 = icmp ugt i64 %cusan_bound243, %cusan_sizeBound244, !dbg !62
  %cusan_accessOff246 = sub i64 %cusan_rawPtrInt224, %cusan_alignedPtrInt240, !dbg !62
  %cusan_isInvalidLeft247 = icmp slt i64 %cusan_accessOff246, 8, !dbg !62
  %cusan_isInvalid248 = or i1 %cusan_isInvalid245, %cusan_isInvalidLeft247, !dbg !62
  %cusan_isInvalidFinal249 = or i1 %cusan_isInvalid248, %cusan_isInvalidPtr223, !dbg !62
  %cusan_isInvalidOrEpoch250 = or i1 %cusan_isInvalidFinal249, %cusan_isEpochInvalidOrPtr234, !dbg !62
  br i1 %cusan_isInvalidOrEpoch250, label %cusan_warn251, label %mem.cont252, !dbg !62, !prof !19

mem.cont252:                                      ; preds = %cusan_warn251, %mem.cont221
  %73 = load float, ptr %cusan_rawPtr225, align 4, !dbg !62, !tbaa !35, !cusan_instrumented !14
  %74 = add nuw nsw i32 %38, %57, !dbg !63
  %75 = zext nneg i32 %74 to i64, !dbg !64
  %76 = getelementptr inbounds nuw float, ptr %2, i64 %75, !dbg !64
  %cusan_origPtrInt66 = ptrtoint ptr %2 to i64, !dbg !64
  %cusan_gepPtrInt67 = ptrtoint ptr %76 to i64, !dbg !64
  %cusan_isLocalShifted68 = lshr i64 %cusan_origPtrInt66, 48, !dbg !64
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !64
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !64
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !64
  %cusan_tagPart72 = lshr i64 %cusan_origPtrInt66, %cusan_dynOff71, !dbg !64
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !64
  %cusan_shiftBaseSize74 = add i64 %cusan_tag73, 3, !dbg !64
  %cusan_leastBits75 = xor i64 %cusan_origPtrInt66, %cusan_gepPtrInt67, !dbg !64
  %cusan_isInvalid76 = lshr i64 %cusan_leastBits75, %cusan_shiftBaseSize74, !dbg !64
  %cusan_isInvalidCmp77 = icmp ugt i64 %cusan_isInvalid76, 0, !dbg !64
  %cusan_isInvalidZExt78 = zext i1 %cusan_isInvalidCmp77 to i64, !dbg !64
  %cusan_isInvalidShifted79 = shl i64 %cusan_isInvalidZExt78, 63, !dbg !64
  %cusan_newGEPInt80 = or i64 %cusan_gepPtrInt67, %cusan_isInvalidShifted79, !dbg !64
  %cusan_newGEP81 = inttoptr i64 %cusan_newGEPInt80 to ptr, !dbg !64
  %cusan_ptrInt253 = ptrtoint ptr %cusan_newGEP81 to i64, !dbg !64
  %cusan_isInvalidPtr254 = icmp uge i64 %cusan_ptrInt253, -9223372036854775808, !dbg !64
  %cusan_rawPtrInt255 = and i64 %cusan_ptrInt253, -1152640029630136321, !dbg !64
  %cusan_rawPtr256 = inttoptr i64 %cusan_rawPtrInt255 to ptr, !dbg !64
  %cusan_isLocalShifted257 = lshr i64 %cusan_ptrInt253, 48, !dbg !64
  %cusan_isLocal258 = and i64 %cusan_isLocalShifted257, 1, !dbg !64
  %cusan_dynOff259 = mul i64 %cusan_isLocal258, 8, !dbg !64
  %cusan_dynOff260 = add i64 %cusan_dynOff259, 41, !dbg !64
  %cusan_ptrEpoch261 = lshr i64 %cusan_ptrInt253, 54, !dbg !64
  %cusan_ptrEpochCast262 = trunc i64 %cusan_ptrEpoch261 to i8, !dbg !64
  %cusan_isEpochInvalid263 = icmp ugt i8 %cusan_ptrEpochCast262, %cusan_epochRem, !dbg !64
  %cusan_isLocali1264 = trunc i64 %cusan_isLocal258 to i1, !dbg !64
  %cusan_isEpochInvalidOrPtr265 = and i1 %cusan_isEpochInvalid263, %cusan_isLocali1264, !dbg !64
  %cusan_tagPart266 = lshr i64 %cusan_ptrInt253, %cusan_dynOff260, !dbg !64
  %cusan_tag267 = and i64 %cusan_tagPart266, 63, !dbg !64
  %cusan_alignMask268 = shl i64 8, %cusan_tag267, !dbg !64
  %cusan_alignMask269 = sub i64 %cusan_alignMask268, 1, !dbg !64
  %cusan_alignMask270 = xor i64 %cusan_alignMask269, -1, !dbg !64
  %cusan_alignedPtrInt271 = and i64 %cusan_rawPtrInt255, %cusan_alignMask270, !dbg !64
  %cusan_alignedPtr272 = inttoptr i64 %cusan_alignedPtrInt271 to ptr, !dbg !64
  %cusan_exactSize273 = load i64, ptr %cusan_alignedPtr272, align 8, !dbg !64
  %cusan_bound274 = add i64 %cusan_rawPtrInt255, 4, !dbg !64
  %cusan_sizeBound275 = add i64 %cusan_alignedPtrInt271, %cusan_exactSize273, !dbg !64
  %cusan_isInvalid276 = icmp ugt i64 %cusan_bound274, %cusan_sizeBound275, !dbg !64
  %cusan_accessOff277 = sub i64 %cusan_rawPtrInt255, %cusan_alignedPtrInt271, !dbg !64
  %cusan_isInvalidLeft278 = icmp slt i64 %cusan_accessOff277, 8, !dbg !64
  %cusan_isInvalid279 = or i1 %cusan_isInvalid276, %cusan_isInvalidLeft278, !dbg !64
  %cusan_isInvalidFinal280 = or i1 %cusan_isInvalid279, %cusan_isInvalidPtr254, !dbg !64
  %cusan_isInvalidOrEpoch281 = or i1 %cusan_isInvalidFinal280, %cusan_isEpochInvalidOrPtr265, !dbg !64
  br i1 %cusan_isInvalidOrEpoch281, label %cusan_warn282, label %mem.cont283, !dbg !64, !prof !19

mem.cont283:                                      ; preds = %cusan_warn282, %mem.cont252
  %77 = load float, ptr %cusan_rawPtr256, align 4, !dbg !64, !tbaa !35, !cusan_instrumented !14
  %78 = fmul contract float %73, %77, !dbg !65
  %79 = fadd contract float %69, %78, !dbg !66
  %80 = add i32 %30, %60, !dbg !67
  %81 = sext i32 %80 to i64, !dbg !68
  %82 = getelementptr inbounds float, ptr %1, i64 %81, !dbg !68
  %cusan_origPtrInt82 = ptrtoint ptr %1 to i64, !dbg !68
  %cusan_gepPtrInt83 = ptrtoint ptr %82 to i64, !dbg !68
  %cusan_isLocalShifted84 = lshr i64 %cusan_origPtrInt82, 48, !dbg !68
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !68
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !68
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !68
  %cusan_tagPart88 = lshr i64 %cusan_origPtrInt82, %cusan_dynOff87, !dbg !68
  %cusan_tag89 = and i64 %cusan_tagPart88, 63, !dbg !68
  %cusan_shiftBaseSize90 = add i64 %cusan_tag89, 3, !dbg !68
  %cusan_leastBits91 = xor i64 %cusan_origPtrInt82, %cusan_gepPtrInt83, !dbg !68
  %cusan_isInvalid92 = lshr i64 %cusan_leastBits91, %cusan_shiftBaseSize90, !dbg !68
  %cusan_isInvalidCmp93 = icmp ugt i64 %cusan_isInvalid92, 0, !dbg !68
  %cusan_isInvalidZExt94 = zext i1 %cusan_isInvalidCmp93 to i64, !dbg !68
  %cusan_isInvalidShifted95 = shl i64 %cusan_isInvalidZExt94, 63, !dbg !68
  %cusan_newGEPInt96 = or i64 %cusan_gepPtrInt83, %cusan_isInvalidShifted95, !dbg !68
  %cusan_newGEP97 = inttoptr i64 %cusan_newGEPInt96 to ptr, !dbg !68
  %cusan_ptrInt284 = ptrtoint ptr %cusan_newGEP97 to i64, !dbg !68
  %cusan_isInvalidPtr285 = icmp uge i64 %cusan_ptrInt284, -9223372036854775808, !dbg !68
  %cusan_rawPtrInt286 = and i64 %cusan_ptrInt284, -1152640029630136321, !dbg !68
  %cusan_rawPtr287 = inttoptr i64 %cusan_rawPtrInt286 to ptr, !dbg !68
  %cusan_isLocalShifted288 = lshr i64 %cusan_ptrInt284, 48, !dbg !68
  %cusan_isLocal289 = and i64 %cusan_isLocalShifted288, 1, !dbg !68
  %cusan_dynOff290 = mul i64 %cusan_isLocal289, 8, !dbg !68
  %cusan_dynOff291 = add i64 %cusan_dynOff290, 41, !dbg !68
  %cusan_ptrEpoch292 = lshr i64 %cusan_ptrInt284, 54, !dbg !68
  %cusan_ptrEpochCast293 = trunc i64 %cusan_ptrEpoch292 to i8, !dbg !68
  %cusan_isEpochInvalid294 = icmp ugt i8 %cusan_ptrEpochCast293, %cusan_epochRem, !dbg !68
  %cusan_isLocali1295 = trunc i64 %cusan_isLocal289 to i1, !dbg !68
  %cusan_isEpochInvalidOrPtr296 = and i1 %cusan_isEpochInvalid294, %cusan_isLocali1295, !dbg !68
  %cusan_tagPart297 = lshr i64 %cusan_ptrInt284, %cusan_dynOff291, !dbg !68
  %cusan_tag298 = and i64 %cusan_tagPart297, 63, !dbg !68
  %cusan_alignMask299 = shl i64 8, %cusan_tag298, !dbg !68
  %cusan_alignMask300 = sub i64 %cusan_alignMask299, 1, !dbg !68
  %cusan_alignMask301 = xor i64 %cusan_alignMask300, -1, !dbg !68
  %cusan_alignedPtrInt302 = and i64 %cusan_rawPtrInt286, %cusan_alignMask301, !dbg !68
  %cusan_alignedPtr303 = inttoptr i64 %cusan_alignedPtrInt302 to ptr, !dbg !68
  %cusan_exactSize304 = load i64, ptr %cusan_alignedPtr303, align 8, !dbg !68
  %cusan_bound305 = add i64 %cusan_rawPtrInt286, 4, !dbg !68
  %cusan_sizeBound306 = add i64 %cusan_alignedPtrInt302, %cusan_exactSize304, !dbg !68
  %cusan_isInvalid307 = icmp ugt i64 %cusan_bound305, %cusan_sizeBound306, !dbg !68
  %cusan_accessOff308 = sub i64 %cusan_rawPtrInt286, %cusan_alignedPtrInt302, !dbg !68
  %cusan_isInvalidLeft309 = icmp slt i64 %cusan_accessOff308, 8, !dbg !68
  %cusan_isInvalid310 = or i1 %cusan_isInvalid307, %cusan_isInvalidLeft309, !dbg !68
  %cusan_isInvalidFinal311 = or i1 %cusan_isInvalid310, %cusan_isInvalidPtr285, !dbg !68
  %cusan_isInvalidOrEpoch312 = or i1 %cusan_isInvalidFinal311, %cusan_isEpochInvalidOrPtr296, !dbg !68
  br i1 %cusan_isInvalidOrEpoch312, label %cusan_warn313, label %mem.cont314, !dbg !68, !prof !19

mem.cont314:                                      ; preds = %cusan_warn313, %mem.cont283
  %83 = load float, ptr %cusan_rawPtr287, align 4, !dbg !68, !tbaa !35, !cusan_instrumented !14
  %84 = add nuw nsw i32 %39, %57, !dbg !69
  %85 = zext nneg i32 %84 to i64, !dbg !70
  %86 = getelementptr inbounds nuw float, ptr %2, i64 %85, !dbg !70
  %cusan_origPtrInt98 = ptrtoint ptr %2 to i64, !dbg !70
  %cusan_gepPtrInt99 = ptrtoint ptr %86 to i64, !dbg !70
  %cusan_isLocalShifted100 = lshr i64 %cusan_origPtrInt98, 48, !dbg !70
  %cusan_isLocal101 = and i64 %cusan_isLocalShifted100, 1, !dbg !70
  %cusan_dynOff102 = mul i64 %cusan_isLocal101, 8, !dbg !70
  %cusan_dynOff103 = add i64 %cusan_dynOff102, 41, !dbg !70
  %cusan_tagPart104 = lshr i64 %cusan_origPtrInt98, %cusan_dynOff103, !dbg !70
  %cusan_tag105 = and i64 %cusan_tagPart104, 63, !dbg !70
  %cusan_shiftBaseSize106 = add i64 %cusan_tag105, 3, !dbg !70
  %cusan_leastBits107 = xor i64 %cusan_origPtrInt98, %cusan_gepPtrInt99, !dbg !70
  %cusan_isInvalid108 = lshr i64 %cusan_leastBits107, %cusan_shiftBaseSize106, !dbg !70
  %cusan_isInvalidCmp109 = icmp ugt i64 %cusan_isInvalid108, 0, !dbg !70
  %cusan_isInvalidZExt110 = zext i1 %cusan_isInvalidCmp109 to i64, !dbg !70
  %cusan_isInvalidShifted111 = shl i64 %cusan_isInvalidZExt110, 63, !dbg !70
  %cusan_newGEPInt112 = or i64 %cusan_gepPtrInt99, %cusan_isInvalidShifted111, !dbg !70
  %cusan_newGEP113 = inttoptr i64 %cusan_newGEPInt112 to ptr, !dbg !70
  %cusan_ptrInt315 = ptrtoint ptr %cusan_newGEP113 to i64, !dbg !70
  %cusan_isInvalidPtr316 = icmp uge i64 %cusan_ptrInt315, -9223372036854775808, !dbg !70
  %cusan_rawPtrInt317 = and i64 %cusan_ptrInt315, -1152640029630136321, !dbg !70
  %cusan_rawPtr318 = inttoptr i64 %cusan_rawPtrInt317 to ptr, !dbg !70
  %cusan_isLocalShifted319 = lshr i64 %cusan_ptrInt315, 48, !dbg !70
  %cusan_isLocal320 = and i64 %cusan_isLocalShifted319, 1, !dbg !70
  %cusan_dynOff321 = mul i64 %cusan_isLocal320, 8, !dbg !70
  %cusan_dynOff322 = add i64 %cusan_dynOff321, 41, !dbg !70
  %cusan_ptrEpoch323 = lshr i64 %cusan_ptrInt315, 54, !dbg !70
  %cusan_ptrEpochCast324 = trunc i64 %cusan_ptrEpoch323 to i8, !dbg !70
  %cusan_isEpochInvalid325 = icmp ugt i8 %cusan_ptrEpochCast324, %cusan_epochRem, !dbg !70
  %cusan_isLocali1326 = trunc i64 %cusan_isLocal320 to i1, !dbg !70
  %cusan_isEpochInvalidOrPtr327 = and i1 %cusan_isEpochInvalid325, %cusan_isLocali1326, !dbg !70
  %cusan_tagPart328 = lshr i64 %cusan_ptrInt315, %cusan_dynOff322, !dbg !70
  %cusan_tag329 = and i64 %cusan_tagPart328, 63, !dbg !70
  %cusan_alignMask330 = shl i64 8, %cusan_tag329, !dbg !70
  %cusan_alignMask331 = sub i64 %cusan_alignMask330, 1, !dbg !70
  %cusan_alignMask332 = xor i64 %cusan_alignMask331, -1, !dbg !70
  %cusan_alignedPtrInt333 = and i64 %cusan_rawPtrInt317, %cusan_alignMask332, !dbg !70
  %cusan_alignedPtr334 = inttoptr i64 %cusan_alignedPtrInt333 to ptr, !dbg !70
  %cusan_exactSize335 = load i64, ptr %cusan_alignedPtr334, align 8, !dbg !70
  %cusan_bound336 = add i64 %cusan_rawPtrInt317, 4, !dbg !70
  %cusan_sizeBound337 = add i64 %cusan_alignedPtrInt333, %cusan_exactSize335, !dbg !70
  %cusan_isInvalid338 = icmp ugt i64 %cusan_bound336, %cusan_sizeBound337, !dbg !70
  %cusan_accessOff339 = sub i64 %cusan_rawPtrInt317, %cusan_alignedPtrInt333, !dbg !70
  %cusan_isInvalidLeft340 = icmp slt i64 %cusan_accessOff339, 8, !dbg !70
  %cusan_isInvalid341 = or i1 %cusan_isInvalid338, %cusan_isInvalidLeft340, !dbg !70
  %cusan_isInvalidFinal342 = or i1 %cusan_isInvalid341, %cusan_isInvalidPtr316, !dbg !70
  %cusan_isInvalidOrEpoch343 = or i1 %cusan_isInvalidFinal342, %cusan_isEpochInvalidOrPtr327, !dbg !70
  br i1 %cusan_isInvalidOrEpoch343, label %cusan_warn344, label %mem.cont345, !dbg !70, !prof !19

mem.cont345:                                      ; preds = %cusan_warn344, %mem.cont314
  %87 = load float, ptr %cusan_rawPtr318, align 4, !dbg !70, !tbaa !35, !cusan_instrumented !14
  %88 = fmul contract float %83, %87, !dbg !71
  %89 = fadd contract float %79, %88, !dbg !72
  %90 = fadd contract float %58, %89, !dbg !33
  %91 = add nuw nsw i32 %57, 1, !dbg !73
  %92 = icmp eq i32 %91, 11, !dbg !74
  br i1 %92, label %53, label %56, !dbg !32, !llvm.loop !75

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !15, !cusan_instrumented !14
  br label %mem.cont, !dbg !15

cusan_warn127:                                    ; preds = %40
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !34, !cusan_instrumented !14
  br label %mem.cont128, !dbg !34

cusan_warn158:                                    ; preds = %mem.cont128
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !46, !cusan_instrumented !14
  br label %mem.cont159, !dbg !46

cusan_warn189:                                    ; preds = %56
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !14
  br label %mem.cont190, !dbg !57

cusan_warn220:                                    ; preds = %mem.cont190
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !14
  br label %mem.cont221, !dbg !59

cusan_warn251:                                    ; preds = %mem.cont221
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !62, !cusan_instrumented !14
  br label %mem.cont252, !dbg !62

cusan_warn282:                                    ; preds = %mem.cont252
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !64, !cusan_instrumented !14
  br label %mem.cont283, !dbg !64

cusan_warn313:                                    ; preds = %mem.cont283
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !68, !cusan_instrumented !14
  br label %mem.cont314, !dbg !68

cusan_warn344:                                    ; preds = %mem.cont314
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !70, !cusan_instrumented !14
  br label %mem.cont345, !dbg !70
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18executepoolingCudaPfS_iiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #0 !dbg !77 {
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
  %10 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !78
  %11 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !78
  %12 = add i32 %11, %10, !dbg !78
  %13 = add i32 %cusan_tid_x, %12, !dbg !78
  %14 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !78
  %15 = mul i32 %cusan_blk_z, %14, !dbg !78
  %16 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !78
  %17 = add i32 %16, %15, !dbg !78
  %18 = add i32 %cusan_blk_x, %17, !dbg !78
  %19 = mul i32 %18, %blockSize, !dbg !78
  %20 = add i32 %13, %19, !dbg !78
  %cusan_epochIdx = urem i32 %20, 524288, !dbg !78
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !78
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !78
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !78
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !78
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !78
  %21 = add i64 %cusan_lowerV, 1, !dbg !78
  %cusan_isInvalidRight = icmp ugt i64 %21, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !78
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !78
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !78
  %cusan_isInvalid19 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !78
  br i1 %cusan_isInvalid19, label %cusan_warn, label %mem.cont, !dbg !78, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %9
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !78
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !78
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !78
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !78
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !80
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !82
  %25 = mul nsw i32 %6, %24, !dbg !84
  %26 = icmp sgt i32 %5, 0, !dbg !85
  br i1 %26, label %27, label %.loopexit, !dbg !86

27:                                               ; preds = %mem.cont
  %28 = mul i32 %6, %23, !dbg !87
  %29 = mul nsw i32 %7, %22
  %30 = add i32 %29, %28, !dbg !86
  br label %31, !dbg !86

31:                                               ; preds = %44, %27
  %32 = phi i32 [ 0, %27 ], [ %45, %44 ]
  %33 = phi float [ 0.000000e+00, %27 ], [ %.lcssa, %44 ]
  %34 = add i32 %30, %32
  %35 = mul i32 %34, %8
  %36 = add i32 %35, %25
  br label %47, !dbg !88

.loopexit.loopexit:                               ; preds = %44
  br label %.loopexit, !dbg !89

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont
  %37 = phi float [ 0.000000e+00, %mem.cont ], [ %.lcssa, %.loopexit.loopexit ], !dbg !90
  %38 = mul nsw i32 %3, %22, !dbg !89
  %39 = add i32 %38, %23, !dbg !91
  %40 = mul i32 %39, %4, !dbg !91
  %41 = add nsw i32 %40, %24, !dbg !92
  %42 = sext i32 %41 to i64, !dbg !93
  %43 = getelementptr inbounds float, ptr %1, i64 %42, !dbg !93
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !94
  %cusan_gepPtrInt = ptrtoint ptr %43 to i64, !dbg !94
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !94
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !94
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !94
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !94
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !94
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !94
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !94
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !94
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !94
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !94
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !94
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !94
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !94
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !94
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !94
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !94
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !94
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !94
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt, 48, !dbg !94
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !94
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !94
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !94
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !94
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !94
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !94
  %cusan_isLocali1 = trunc i64 %cusan_isLocal21 to i1, !dbg !94
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !94
  %cusan_tagPart24 = lshr i64 %cusan_ptrInt, %cusan_dynOff23, !dbg !94
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !94
  %cusan_alignMask = shl i64 8, %cusan_tag25, !dbg !94
  %cusan_alignMask26 = sub i64 %cusan_alignMask, 1, !dbg !94
  %cusan_alignMask27 = xor i64 %cusan_alignMask26, -1, !dbg !94
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask27, !dbg !94
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !94
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !94
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !94
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !94
  %cusan_isInvalid28 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !94
  %cusan_accessOff29 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !94
  %cusan_isInvalidLeft30 = icmp slt i64 %cusan_accessOff29, 8, !dbg !94
  %cusan_isInvalid31 = or i1 %cusan_isInvalid28, %cusan_isInvalidLeft30, !dbg !94
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid31, %cusan_isInvalidPtr, !dbg !94
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !94
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn32, label %mem.cont33, !dbg !94, !prof !19

mem.cont33:                                       ; preds = %cusan_warn32, %.loopexit
  store float %37, ptr %cusan_rawPtr, align 4, !dbg !94, !tbaa !35, !cusan_instrumented !14
  ret void, !dbg !95

44:                                               ; preds = %mem.cont64
  %.lcssa = phi float [ %55, %mem.cont64 ], !dbg !96
  %45 = add nuw nsw i32 %32, 1, !dbg !97
  %46 = icmp eq i32 %45, %5, !dbg !85
  br i1 %46, label %.loopexit.loopexit, label %31, !dbg !86, !llvm.loop !98

47:                                               ; preds = %mem.cont64, %31
  %48 = phi i32 [ 0, %31 ], [ %56, %mem.cont64 ]
  %49 = phi float [ %33, %31 ], [ %55, %mem.cont64 ]
  %50 = add i32 %36, %48, !dbg !100
  %51 = sext i32 %50 to i64, !dbg !101
  %52 = getelementptr inbounds float, ptr %0, i64 %51, !dbg !101
  %cusan_origPtrInt3 = ptrtoint ptr %0 to i64, !dbg !101
  %cusan_gepPtrInt4 = ptrtoint ptr %52 to i64, !dbg !101
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !101
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !101
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !101
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !101
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !101
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !101
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !101
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !101
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !101
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !101
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !101
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !101
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !101
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !101
  %cusan_ptrInt34 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !101
  %cusan_isInvalidPtr35 = icmp uge i64 %cusan_ptrInt34, -9223372036854775808, !dbg !101
  %cusan_rawPtrInt36 = and i64 %cusan_ptrInt34, -1152640029630136321, !dbg !101
  %cusan_rawPtr37 = inttoptr i64 %cusan_rawPtrInt36 to ptr, !dbg !101
  %cusan_isLocalShifted38 = lshr i64 %cusan_ptrInt34, 48, !dbg !101
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !101
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !101
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !101
  %cusan_ptrEpoch42 = lshr i64 %cusan_ptrInt34, 54, !dbg !101
  %cusan_ptrEpochCast43 = trunc i64 %cusan_ptrEpoch42 to i8, !dbg !101
  %cusan_isEpochInvalid44 = icmp ugt i8 %cusan_ptrEpochCast43, %cusan_epochRem, !dbg !101
  %cusan_isLocali145 = trunc i64 %cusan_isLocal39 to i1, !dbg !101
  %cusan_isEpochInvalidOrPtr46 = and i1 %cusan_isEpochInvalid44, %cusan_isLocali145, !dbg !101
  %cusan_tagPart47 = lshr i64 %cusan_ptrInt34, %cusan_dynOff41, !dbg !101
  %cusan_tag48 = and i64 %cusan_tagPart47, 63, !dbg !101
  %cusan_alignMask49 = shl i64 8, %cusan_tag48, !dbg !101
  %cusan_alignMask50 = sub i64 %cusan_alignMask49, 1, !dbg !101
  %cusan_alignMask51 = xor i64 %cusan_alignMask50, -1, !dbg !101
  %cusan_alignedPtrInt52 = and i64 %cusan_rawPtrInt36, %cusan_alignMask51, !dbg !101
  %cusan_alignedPtr53 = inttoptr i64 %cusan_alignedPtrInt52 to ptr, !dbg !101
  %cusan_exactSize54 = load i64, ptr %cusan_alignedPtr53, align 8, !dbg !101
  %cusan_bound55 = add i64 %cusan_rawPtrInt36, 4, !dbg !101
  %cusan_sizeBound56 = add i64 %cusan_alignedPtrInt52, %cusan_exactSize54, !dbg !101
  %cusan_isInvalid57 = icmp ugt i64 %cusan_bound55, %cusan_sizeBound56, !dbg !101
  %cusan_accessOff58 = sub i64 %cusan_rawPtrInt36, %cusan_alignedPtrInt52, !dbg !101
  %cusan_isInvalidLeft59 = icmp slt i64 %cusan_accessOff58, 8, !dbg !101
  %cusan_isInvalid60 = or i1 %cusan_isInvalid57, %cusan_isInvalidLeft59, !dbg !101
  %cusan_isInvalidFinal61 = or i1 %cusan_isInvalid60, %cusan_isInvalidPtr35, !dbg !101
  %cusan_isInvalidOrEpoch62 = or i1 %cusan_isInvalidFinal61, %cusan_isEpochInvalidOrPtr46, !dbg !101
  br i1 %cusan_isInvalidOrEpoch62, label %cusan_warn63, label %mem.cont64, !dbg !101, !prof !19

mem.cont64:                                       ; preds = %cusan_warn63, %47
  %53 = load float, ptr %cusan_rawPtr37, align 4, !dbg !101, !tbaa !35, !cusan_instrumented !14
  %54 = fcmp contract olt float %49, %53, !dbg !96
  %55 = select i1 %54, float %53, float %49, !dbg !96
  %56 = add nuw nsw i32 %48, 1, !dbg !102
  %57 = icmp eq i32 %56, %5, !dbg !103
  br i1 %57, label %44, label %47, !dbg !88, !llvm.loop !104

cusan_warn:                                       ; preds = %9
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !78, !cusan_instrumented !14
  br label %mem.cont, !dbg !78

cusan_warn32:                                     ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !94, !cusan_instrumented !14
  br label %mem.cont33, !dbg !94

cusan_warn63:                                     ; preds = %47
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !101, !cusan_instrumented !14
  br label %mem.cont64, !dbg !101
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z24execute3DconvolutionCudaPfS_S_S_iiiiiiii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #0 !dbg !106 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !107
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !107
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !107
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !107
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !107
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !107
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !107
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !107
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !107
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !107
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !107
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !107
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !107
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !107
  %13 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !107
  %14 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !107
  %15 = add i32 %14, %13, !dbg !107
  %16 = add i32 %cusan_tid_x, %15, !dbg !107
  %17 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !107
  %18 = mul i32 %cusan_blk_z, %17, !dbg !107
  %19 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !107
  %20 = add i32 %19, %18, !dbg !107
  %21 = add i32 %cusan_blk_x, %20, !dbg !107
  %22 = mul i32 %21, %blockSize, !dbg !107
  %23 = add i32 %16, %22, !dbg !107
  %cusan_epochIdx = urem i32 %23, 524288, !dbg !107
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !107
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !107
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !107
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !107
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !107
  %24 = add i64 %cusan_lowerV, 1, !dbg !107
  %cusan_isInvalidRight = icmp ugt i64 %24, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !107
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !107
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !107
  %cusan_isInvalid69 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !107
  br i1 %cusan_isInvalid69, label %cusan_warn, label %mem.cont, !dbg !107, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %12
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !107
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !107
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !107
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !107
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !109
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !111
  %28 = icmp slt i32 %26, %9, !dbg !113
  %29 = sub i32 %26, %9, !dbg !113
  %30 = select i1 %28, i32 %29, i32 0, !dbg !113
  %31 = add i32 %30, %8, !dbg !113
  %32 = icmp slt i32 %27, %9, !dbg !114
  %33 = sub i32 %27, %9, !dbg !114
  %34 = select i1 %32, i32 %33, i32 0, !dbg !114
  %35 = add i32 %34, %8, !dbg !114
  %36 = sub nsw i32 %6, %9, !dbg !115
  %37 = icmp slt i32 %27, %36, !dbg !116
  %38 = sub i32 %6, %27, !dbg !116
  %39 = add i32 %38, %9, !dbg !116
  %40 = select i1 %37, i32 %35, i32 %39, !dbg !116
  %41 = sub nsw i32 %5, %9, !dbg !117
  %42 = icmp slt i32 %26, %41, !dbg !118
  %43 = sub i32 %5, %26, !dbg !118
  %44 = add i32 %43, %9, !dbg !118
  %45 = select i1 %42, i32 %31, i32 %44, !dbg !118
  %46 = icmp sgt i32 %10, 0, !dbg !119
  br i1 %46, label %47, label %.loopexit9, !dbg !120

47:                                               ; preds = %mem.cont
  %48 = icmp sgt i32 %45, 0
  %49 = icmp sgt i32 %40, 0
  %50 = mul i32 %10, %25
  br label %51, !dbg !120

51:                                               ; preds = %.loopexit8, %47
  %52 = phi float [ 0.000000e+00, %47 ], [ %82, %.loopexit8 ]
  %53 = phi i32 [ 0, %47 ], [ %83, %.loopexit8 ]
  br i1 %48, label %54, label %.loopexit8, !dbg !121

54:                                               ; preds = %51
  %55 = mul nsw i32 %53, %5
  %56 = add i32 %53, %50
  %57 = mul i32 %56, %8
  br label %71, !dbg !121

.loopexit9.loopexit:                              ; preds = %.loopexit8
  br label %.loopexit9, !dbg !122

.loopexit9:                                       ; preds = %.loopexit9.loopexit, %mem.cont
  %58 = phi float [ 0.000000e+00, %mem.cont ], [ %82, %.loopexit9.loopexit ], !dbg !123
  %59 = zext nneg i32 %25 to i64, !dbg !122
  %60 = getelementptr inbounds nuw float, ptr %0, i64 %59, !dbg !122
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !122
  %cusan_gepPtrInt = ptrtoint ptr %60 to i64, !dbg !122
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !122
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !122
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !122
  %cusan_dynOff20 = add i64 %cusan_dynOff, 41, !dbg !122
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff20, !dbg !122
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !122
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !122
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !122
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !122
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !122
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !122
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !122
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !122
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !122
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !122
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !122
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !122
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !122
  %cusan_isLocalShifted70 = lshr i64 %cusan_ptrInt, 48, !dbg !122
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !122
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 8, !dbg !122
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !122
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !122
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !122
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !122
  %cusan_isLocali1 = trunc i64 %cusan_isLocal71 to i1, !dbg !122
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !122
  %cusan_tagPart74 = lshr i64 %cusan_ptrInt, %cusan_dynOff73, !dbg !122
  %cusan_tag75 = and i64 %cusan_tagPart74, 63, !dbg !122
  %cusan_alignMask = shl i64 8, %cusan_tag75, !dbg !122
  %cusan_alignMask76 = sub i64 %cusan_alignMask, 1, !dbg !122
  %cusan_alignMask77 = xor i64 %cusan_alignMask76, -1, !dbg !122
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask77, !dbg !122
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !122
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !122
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !122
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !122
  %cusan_isInvalid78 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !122
  %cusan_accessOff79 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !122
  %cusan_isInvalidLeft80 = icmp slt i64 %cusan_accessOff79, 8, !dbg !122
  %cusan_isInvalid81 = or i1 %cusan_isInvalid78, %cusan_isInvalidLeft80, !dbg !122
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid81, %cusan_isInvalidPtr, !dbg !122
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !122
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn82, label %mem.cont83, !dbg !122, !prof !19

mem.cont83:                                       ; preds = %cusan_warn82, %.loopexit9
  %61 = load float, ptr %cusan_rawPtr, align 4, !dbg !122, !tbaa !35, !cusan_instrumented !14
  %62 = fadd contract float %58, %61, !dbg !124
  %63 = fcmp contract olt float %62, 0.000000e+00, !dbg !125
  %64 = select i1 %63, float 0.000000e+00, float %62, !dbg !125
  %65 = mul nsw i32 %5, %25, !dbg !126
  %66 = add i32 %65, %26, !dbg !127
  %67 = mul i32 %66, %6, !dbg !127
  %68 = add nsw i32 %67, %27, !dbg !128
  %69 = sext i32 %68 to i64, !dbg !129
  %70 = getelementptr inbounds float, ptr %3, i64 %69, !dbg !129
  %cusan_origPtrInt21 = ptrtoint ptr %3 to i64, !dbg !130
  %cusan_gepPtrInt22 = ptrtoint ptr %70 to i64, !dbg !130
  %cusan_isLocalShifted23 = lshr i64 %cusan_origPtrInt21, 48, !dbg !130
  %cusan_isLocal24 = and i64 %cusan_isLocalShifted23, 1, !dbg !130
  %cusan_dynOff25 = mul i64 %cusan_isLocal24, 8, !dbg !130
  %cusan_dynOff26 = add i64 %cusan_dynOff25, 41, !dbg !130
  %cusan_tagPart27 = lshr i64 %cusan_origPtrInt21, %cusan_dynOff26, !dbg !130
  %cusan_tag28 = and i64 %cusan_tagPart27, 63, !dbg !130
  %cusan_shiftBaseSize29 = add i64 %cusan_tag28, 3, !dbg !130
  %cusan_leastBits30 = xor i64 %cusan_origPtrInt21, %cusan_gepPtrInt22, !dbg !130
  %cusan_isInvalid31 = lshr i64 %cusan_leastBits30, %cusan_shiftBaseSize29, !dbg !130
  %cusan_isInvalidCmp32 = icmp ugt i64 %cusan_isInvalid31, 0, !dbg !130
  %cusan_isInvalidZExt33 = zext i1 %cusan_isInvalidCmp32 to i64, !dbg !130
  %cusan_isInvalidShifted34 = shl i64 %cusan_isInvalidZExt33, 63, !dbg !130
  %cusan_newGEPInt35 = or i64 %cusan_gepPtrInt22, %cusan_isInvalidShifted34, !dbg !130
  %cusan_newGEP36 = inttoptr i64 %cusan_newGEPInt35 to ptr, !dbg !130
  %cusan_ptrInt84 = ptrtoint ptr %cusan_newGEP36 to i64, !dbg !130
  %cusan_isInvalidPtr85 = icmp uge i64 %cusan_ptrInt84, -9223372036854775808, !dbg !130
  %cusan_rawPtrInt86 = and i64 %cusan_ptrInt84, -1152640029630136321, !dbg !130
  %cusan_rawPtr87 = inttoptr i64 %cusan_rawPtrInt86 to ptr, !dbg !130
  %cusan_isLocalShifted88 = lshr i64 %cusan_ptrInt84, 48, !dbg !130
  %cusan_isLocal89 = and i64 %cusan_isLocalShifted88, 1, !dbg !130
  %cusan_dynOff90 = mul i64 %cusan_isLocal89, 8, !dbg !130
  %cusan_dynOff91 = add i64 %cusan_dynOff90, 41, !dbg !130
  %cusan_ptrEpoch92 = lshr i64 %cusan_ptrInt84, 54, !dbg !130
  %cusan_ptrEpochCast93 = trunc i64 %cusan_ptrEpoch92 to i8, !dbg !130
  %cusan_isEpochInvalid94 = icmp ugt i8 %cusan_ptrEpochCast93, %cusan_epochRem, !dbg !130
  %cusan_isLocali195 = trunc i64 %cusan_isLocal89 to i1, !dbg !130
  %cusan_isEpochInvalidOrPtr96 = and i1 %cusan_isEpochInvalid94, %cusan_isLocali195, !dbg !130
  %cusan_tagPart97 = lshr i64 %cusan_ptrInt84, %cusan_dynOff91, !dbg !130
  %cusan_tag98 = and i64 %cusan_tagPart97, 63, !dbg !130
  %cusan_alignMask99 = shl i64 8, %cusan_tag98, !dbg !130
  %cusan_alignMask100 = sub i64 %cusan_alignMask99, 1, !dbg !130
  %cusan_alignMask101 = xor i64 %cusan_alignMask100, -1, !dbg !130
  %cusan_alignedPtrInt102 = and i64 %cusan_rawPtrInt86, %cusan_alignMask101, !dbg !130
  %cusan_alignedPtr103 = inttoptr i64 %cusan_alignedPtrInt102 to ptr, !dbg !130
  %cusan_exactSize104 = load i64, ptr %cusan_alignedPtr103, align 8, !dbg !130
  %cusan_bound105 = add i64 %cusan_rawPtrInt86, 4, !dbg !130
  %cusan_sizeBound106 = add i64 %cusan_alignedPtrInt102, %cusan_exactSize104, !dbg !130
  %cusan_isInvalid107 = icmp ugt i64 %cusan_bound105, %cusan_sizeBound106, !dbg !130
  %cusan_accessOff108 = sub i64 %cusan_rawPtrInt86, %cusan_alignedPtrInt102, !dbg !130
  %cusan_isInvalidLeft109 = icmp slt i64 %cusan_accessOff108, 8, !dbg !130
  %cusan_isInvalid110 = or i1 %cusan_isInvalid107, %cusan_isInvalidLeft109, !dbg !130
  %cusan_isInvalidFinal111 = or i1 %cusan_isInvalid110, %cusan_isInvalidPtr85, !dbg !130
  %cusan_isInvalidOrEpoch112 = or i1 %cusan_isInvalidFinal111, %cusan_isEpochInvalidOrPtr96, !dbg !130
  br i1 %cusan_isInvalidOrEpoch112, label %cusan_warn113, label %mem.cont114, !dbg !130, !prof !19

mem.cont114:                                      ; preds = %cusan_warn113, %mem.cont83
  store float %64, ptr %cusan_rawPtr87, align 4, !dbg !130, !tbaa !35, !cusan_instrumented !14
  ret void, !dbg !131

71:                                               ; preds = %.loopexit, %54
  %72 = phi float [ %52, %54 ], [ %85, %.loopexit ]
  %73 = phi i32 [ 0, %54 ], [ %86, %.loopexit ]
  br i1 %49, label %74, label %.loopexit, !dbg !132

74:                                               ; preds = %71
  %75 = add i32 %73, %29
  %76 = icmp sgt i32 %75, -1
  %77 = icmp slt i32 %75, %5
  %78 = add i32 %75, %55
  %79 = mul i32 %78, %6
  %80 = add i32 %73, %57
  %81 = mul i32 %80, %8
  br label %88, !dbg !132

.loopexit8.loopexit:                              ; preds = %.loopexit
  br label %.loopexit8, !dbg !133

.loopexit8:                                       ; preds = %.loopexit8.loopexit, %51
  %82 = phi float [ %52, %51 ], [ %85, %.loopexit8.loopexit ], !dbg !123
  %83 = add nuw nsw i32 %53, 1, !dbg !133
  %84 = icmp eq i32 %83, %10, !dbg !119
  br i1 %84, label %.loopexit9.loopexit, label %51, !dbg !120, !llvm.loop !134

.loopexit.loopexit:                               ; preds = %108
  br label %.loopexit, !dbg !136

.loopexit:                                        ; preds = %.loopexit.loopexit, %71
  %85 = phi float [ %72, %71 ], [ %109, %.loopexit.loopexit ], !dbg !137
  %86 = add nuw nsw i32 %73, 1, !dbg !136
  %87 = icmp eq i32 %86, %45, !dbg !138
  br i1 %87, label %.loopexit8.loopexit, label %71, !dbg !121, !llvm.loop !139

88:                                               ; preds = %108, %74
  %89 = phi float [ %72, %74 ], [ %109, %108 ]
  %90 = phi i32 [ 0, %74 ], [ %110, %108 ]
  %91 = add i32 %90, %33, !dbg !141
  br i1 %76, label %92, label %108, !dbg !142

92:                                               ; preds = %88
  %93 = icmp sgt i32 %91, -1
  %94 = icmp slt i32 %91, %6
  %95 = and i1 %93, %94, !dbg !143
  %96 = and i1 %77, %95, !dbg !143
  br i1 %96, label %97, label %108, !dbg !143

97:                                               ; preds = %92
  %98 = add nsw i32 %91, %79, !dbg !144
  %99 = add i32 %90, %81, !dbg !145
  %100 = sext i32 %98 to i64, !dbg !146
  %101 = getelementptr inbounds float, ptr %1, i64 %100, !dbg !146
  %cusan_origPtrInt37 = ptrtoint ptr %1 to i64, !dbg !146
  %cusan_gepPtrInt38 = ptrtoint ptr %101 to i64, !dbg !146
  %cusan_isLocalShifted39 = lshr i64 %cusan_origPtrInt37, 48, !dbg !146
  %cusan_isLocal40 = and i64 %cusan_isLocalShifted39, 1, !dbg !146
  %cusan_dynOff41 = mul i64 %cusan_isLocal40, 8, !dbg !146
  %cusan_dynOff42 = add i64 %cusan_dynOff41, 41, !dbg !146
  %cusan_tagPart43 = lshr i64 %cusan_origPtrInt37, %cusan_dynOff42, !dbg !146
  %cusan_tag44 = and i64 %cusan_tagPart43, 63, !dbg !146
  %cusan_shiftBaseSize45 = add i64 %cusan_tag44, 3, !dbg !146
  %cusan_leastBits46 = xor i64 %cusan_origPtrInt37, %cusan_gepPtrInt38, !dbg !146
  %cusan_isInvalid47 = lshr i64 %cusan_leastBits46, %cusan_shiftBaseSize45, !dbg !146
  %cusan_isInvalidCmp48 = icmp ugt i64 %cusan_isInvalid47, 0, !dbg !146
  %cusan_isInvalidZExt49 = zext i1 %cusan_isInvalidCmp48 to i64, !dbg !146
  %cusan_isInvalidShifted50 = shl i64 %cusan_isInvalidZExt49, 63, !dbg !146
  %cusan_newGEPInt51 = or i64 %cusan_gepPtrInt38, %cusan_isInvalidShifted50, !dbg !146
  %cusan_newGEP52 = inttoptr i64 %cusan_newGEPInt51 to ptr, !dbg !146
  %cusan_ptrInt115 = ptrtoint ptr %cusan_newGEP52 to i64, !dbg !146
  %cusan_isInvalidPtr116 = icmp uge i64 %cusan_ptrInt115, -9223372036854775808, !dbg !146
  %cusan_rawPtrInt117 = and i64 %cusan_ptrInt115, -1152640029630136321, !dbg !146
  %cusan_rawPtr118 = inttoptr i64 %cusan_rawPtrInt117 to ptr, !dbg !146
  %cusan_isLocalShifted119 = lshr i64 %cusan_ptrInt115, 48, !dbg !146
  %cusan_isLocal120 = and i64 %cusan_isLocalShifted119, 1, !dbg !146
  %cusan_dynOff121 = mul i64 %cusan_isLocal120, 8, !dbg !146
  %cusan_dynOff122 = add i64 %cusan_dynOff121, 41, !dbg !146
  %cusan_ptrEpoch123 = lshr i64 %cusan_ptrInt115, 54, !dbg !146
  %cusan_ptrEpochCast124 = trunc i64 %cusan_ptrEpoch123 to i8, !dbg !146
  %cusan_isEpochInvalid125 = icmp ugt i8 %cusan_ptrEpochCast124, %cusan_epochRem, !dbg !146
  %cusan_isLocali1126 = trunc i64 %cusan_isLocal120 to i1, !dbg !146
  %cusan_isEpochInvalidOrPtr127 = and i1 %cusan_isEpochInvalid125, %cusan_isLocali1126, !dbg !146
  %cusan_tagPart128 = lshr i64 %cusan_ptrInt115, %cusan_dynOff122, !dbg !146
  %cusan_tag129 = and i64 %cusan_tagPart128, 63, !dbg !146
  %cusan_alignMask130 = shl i64 8, %cusan_tag129, !dbg !146
  %cusan_alignMask131 = sub i64 %cusan_alignMask130, 1, !dbg !146
  %cusan_alignMask132 = xor i64 %cusan_alignMask131, -1, !dbg !146
  %cusan_alignedPtrInt133 = and i64 %cusan_rawPtrInt117, %cusan_alignMask132, !dbg !146
  %cusan_alignedPtr134 = inttoptr i64 %cusan_alignedPtrInt133 to ptr, !dbg !146
  %cusan_exactSize135 = load i64, ptr %cusan_alignedPtr134, align 8, !dbg !146
  %cusan_bound136 = add i64 %cusan_rawPtrInt117, 4, !dbg !146
  %cusan_sizeBound137 = add i64 %cusan_alignedPtrInt133, %cusan_exactSize135, !dbg !146
  %cusan_isInvalid138 = icmp ugt i64 %cusan_bound136, %cusan_sizeBound137, !dbg !146
  %cusan_accessOff139 = sub i64 %cusan_rawPtrInt117, %cusan_alignedPtrInt133, !dbg !146
  %cusan_isInvalidLeft140 = icmp slt i64 %cusan_accessOff139, 8, !dbg !146
  %cusan_isInvalid141 = or i1 %cusan_isInvalid138, %cusan_isInvalidLeft140, !dbg !146
  %cusan_isInvalidFinal142 = or i1 %cusan_isInvalid141, %cusan_isInvalidPtr116, !dbg !146
  %cusan_isInvalidOrEpoch143 = or i1 %cusan_isInvalidFinal142, %cusan_isEpochInvalidOrPtr127, !dbg !146
  br i1 %cusan_isInvalidOrEpoch143, label %cusan_warn144, label %mem.cont145, !dbg !146, !prof !19

mem.cont145:                                      ; preds = %cusan_warn144, %97
  %102 = load float, ptr %cusan_rawPtr118, align 4, !dbg !146, !tbaa !35, !cusan_instrumented !14
  %103 = sext i32 %99 to i64, !dbg !147
  %104 = getelementptr inbounds float, ptr %2, i64 %103, !dbg !147
  %cusan_origPtrInt53 = ptrtoint ptr %2 to i64, !dbg !147
  %cusan_gepPtrInt54 = ptrtoint ptr %104 to i64, !dbg !147
  %cusan_isLocalShifted55 = lshr i64 %cusan_origPtrInt53, 48, !dbg !147
  %cusan_isLocal56 = and i64 %cusan_isLocalShifted55, 1, !dbg !147
  %cusan_dynOff57 = mul i64 %cusan_isLocal56, 8, !dbg !147
  %cusan_dynOff58 = add i64 %cusan_dynOff57, 41, !dbg !147
  %cusan_tagPart59 = lshr i64 %cusan_origPtrInt53, %cusan_dynOff58, !dbg !147
  %cusan_tag60 = and i64 %cusan_tagPart59, 63, !dbg !147
  %cusan_shiftBaseSize61 = add i64 %cusan_tag60, 3, !dbg !147
  %cusan_leastBits62 = xor i64 %cusan_origPtrInt53, %cusan_gepPtrInt54, !dbg !147
  %cusan_isInvalid63 = lshr i64 %cusan_leastBits62, %cusan_shiftBaseSize61, !dbg !147
  %cusan_isInvalidCmp64 = icmp ugt i64 %cusan_isInvalid63, 0, !dbg !147
  %cusan_isInvalidZExt65 = zext i1 %cusan_isInvalidCmp64 to i64, !dbg !147
  %cusan_isInvalidShifted66 = shl i64 %cusan_isInvalidZExt65, 63, !dbg !147
  %cusan_newGEPInt67 = or i64 %cusan_gepPtrInt54, %cusan_isInvalidShifted66, !dbg !147
  %cusan_newGEP68 = inttoptr i64 %cusan_newGEPInt67 to ptr, !dbg !147
  %cusan_ptrInt146 = ptrtoint ptr %cusan_newGEP68 to i64, !dbg !147
  %cusan_isInvalidPtr147 = icmp uge i64 %cusan_ptrInt146, -9223372036854775808, !dbg !147
  %cusan_rawPtrInt148 = and i64 %cusan_ptrInt146, -1152640029630136321, !dbg !147
  %cusan_rawPtr149 = inttoptr i64 %cusan_rawPtrInt148 to ptr, !dbg !147
  %cusan_isLocalShifted150 = lshr i64 %cusan_ptrInt146, 48, !dbg !147
  %cusan_isLocal151 = and i64 %cusan_isLocalShifted150, 1, !dbg !147
  %cusan_dynOff152 = mul i64 %cusan_isLocal151, 8, !dbg !147
  %cusan_dynOff153 = add i64 %cusan_dynOff152, 41, !dbg !147
  %cusan_ptrEpoch154 = lshr i64 %cusan_ptrInt146, 54, !dbg !147
  %cusan_ptrEpochCast155 = trunc i64 %cusan_ptrEpoch154 to i8, !dbg !147
  %cusan_isEpochInvalid156 = icmp ugt i8 %cusan_ptrEpochCast155, %cusan_epochRem, !dbg !147
  %cusan_isLocali1157 = trunc i64 %cusan_isLocal151 to i1, !dbg !147
  %cusan_isEpochInvalidOrPtr158 = and i1 %cusan_isEpochInvalid156, %cusan_isLocali1157, !dbg !147
  %cusan_tagPart159 = lshr i64 %cusan_ptrInt146, %cusan_dynOff153, !dbg !147
  %cusan_tag160 = and i64 %cusan_tagPart159, 63, !dbg !147
  %cusan_alignMask161 = shl i64 8, %cusan_tag160, !dbg !147
  %cusan_alignMask162 = sub i64 %cusan_alignMask161, 1, !dbg !147
  %cusan_alignMask163 = xor i64 %cusan_alignMask162, -1, !dbg !147
  %cusan_alignedPtrInt164 = and i64 %cusan_rawPtrInt148, %cusan_alignMask163, !dbg !147
  %cusan_alignedPtr165 = inttoptr i64 %cusan_alignedPtrInt164 to ptr, !dbg !147
  %cusan_exactSize166 = load i64, ptr %cusan_alignedPtr165, align 8, !dbg !147
  %cusan_bound167 = add i64 %cusan_rawPtrInt148, 4, !dbg !147
  %cusan_sizeBound168 = add i64 %cusan_alignedPtrInt164, %cusan_exactSize166, !dbg !147
  %cusan_isInvalid169 = icmp ugt i64 %cusan_bound167, %cusan_sizeBound168, !dbg !147
  %cusan_accessOff170 = sub i64 %cusan_rawPtrInt148, %cusan_alignedPtrInt164, !dbg !147
  %cusan_isInvalidLeft171 = icmp slt i64 %cusan_accessOff170, 8, !dbg !147
  %cusan_isInvalid172 = or i1 %cusan_isInvalid169, %cusan_isInvalidLeft171, !dbg !147
  %cusan_isInvalidFinal173 = or i1 %cusan_isInvalid172, %cusan_isInvalidPtr147, !dbg !147
  %cusan_isInvalidOrEpoch174 = or i1 %cusan_isInvalidFinal173, %cusan_isEpochInvalidOrPtr158, !dbg !147
  br i1 %cusan_isInvalidOrEpoch174, label %cusan_warn175, label %mem.cont176, !dbg !147, !prof !19

mem.cont176:                                      ; preds = %cusan_warn175, %mem.cont145
  %105 = load float, ptr %cusan_rawPtr149, align 4, !dbg !147, !tbaa !35, !cusan_instrumented !14
  %106 = fmul contract float %102, %105, !dbg !148
  %107 = fadd contract float %89, %106, !dbg !149
  br label %108, !dbg !150

108:                                              ; preds = %mem.cont176, %92, %88
  %109 = phi float [ %107, %mem.cont176 ], [ %89, %92 ], [ %89, %88 ], !dbg !137
  %110 = add nuw nsw i32 %90, 1, !dbg !151
  %111 = icmp eq i32 %110, %40, !dbg !152
  br i1 %111, label %.loopexit.loopexit, label %88, !dbg !132, !llvm.loop !153

cusan_warn:                                       ; preds = %12
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !107, !cusan_instrumented !14
  br label %mem.cont, !dbg !107

cusan_warn82:                                     ; preds = %.loopexit9
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !122, !cusan_instrumented !14
  br label %mem.cont83, !dbg !122

cusan_warn113:                                    ; preds = %mem.cont83
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !130, !cusan_instrumented !14
  br label %mem.cont114, !dbg !130

cusan_warn144:                                    ; preds = %97
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !14
  br label %mem.cont145, !dbg !146

cusan_warn175:                                    ; preds = %mem.cont145
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !147, !cusan_instrumented !14
  br label %mem.cont176, !dbg !147
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z30execute3Dconvolutiongroup2CudaPfS_S_S_iiiiiiii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #0 !dbg !155 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !156
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !156
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !156
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !156
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !156
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !156
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !156
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !156
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !156
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !156
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !156
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !156
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !156
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !156
  %13 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !156
  %14 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !156
  %15 = add i32 %14, %13, !dbg !156
  %16 = add i32 %cusan_tid_x, %15, !dbg !156
  %17 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !156
  %18 = mul i32 %cusan_blk_z, %17, !dbg !156
  %19 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !156
  %20 = add i32 %19, %18, !dbg !156
  %21 = add i32 %cusan_blk_x, %20, !dbg !156
  %22 = mul i32 %21, %blockSize, !dbg !156
  %23 = add i32 %16, %22, !dbg !156
  %cusan_epochIdx = urem i32 %23, 524288, !dbg !156
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !156
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !156
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !156
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !156
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !156
  %24 = add i64 %cusan_lowerV, 1, !dbg !156
  %cusan_isInvalidRight = icmp ugt i64 %24, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !156
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !156
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !156
  %cusan_isInvalid66 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !156
  br i1 %cusan_isInvalid66, label %cusan_warn, label %mem.cont, !dbg !156, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %12
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !156
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !156
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !156
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !156
  %26 = add i32 %4, %25, !dbg !158
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !159
  %28 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !161
  %29 = icmp slt i32 %27, %5, !dbg !163
  %30 = icmp slt i32 %28, %6
  %31 = and i1 %29, %30, !dbg !164
  br i1 %31, label %32, label %101, !dbg !164

32:                                               ; preds = %mem.cont
  %33 = shl nsw i32 %10, 1
  %34 = icmp slt i32 %10, %33, !dbg !165
  br i1 %34, label %35, label %.loopexit11, !dbg !166

35:                                               ; preds = %32
  %36 = icmp sgt i32 %8, 0
  %37 = sub nsw i32 %27, %9
  %38 = sub nsw i32 %28, %9
  %39 = add i32 %26, -1
  %40 = mul i32 %10, %39
  br label %41, !dbg !166

41:                                               ; preds = %.loopexit, %35
  %42 = phi float [ 0.000000e+00, %35 ], [ %71, %.loopexit ]
  %43 = phi i32 [ %10, %35 ], [ %72, %.loopexit ]
  br i1 %36, label %44, label %.loopexit, !dbg !167

44:                                               ; preds = %41
  %45 = mul nsw i32 %43, %5
  %46 = add i32 %43, %40
  %47 = mul i32 %46, %8
  br label %61, !dbg !167

.loopexit11.loopexit:                             ; preds = %.loopexit
  br label %.loopexit11, !dbg !168

.loopexit11:                                      ; preds = %.loopexit11.loopexit, %32
  %48 = phi float [ 0.000000e+00, %32 ], [ %71, %.loopexit11.loopexit ], !dbg !169
  %49 = sext i32 %26 to i64, !dbg !168
  %50 = getelementptr inbounds float, ptr %0, i64 %49, !dbg !168
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !168
  %cusan_gepPtrInt = ptrtoint ptr %50 to i64, !dbg !168
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !168
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !168
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !168
  %cusan_dynOff17 = add i64 %cusan_dynOff, 41, !dbg !168
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff17, !dbg !168
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !168
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !168
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !168
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !168
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !168
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !168
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !168
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !168
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !168
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !168
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !168
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !168
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !168
  %cusan_isLocalShifted67 = lshr i64 %cusan_ptrInt, 48, !dbg !168
  %cusan_isLocal68 = and i64 %cusan_isLocalShifted67, 1, !dbg !168
  %cusan_dynOff69 = mul i64 %cusan_isLocal68, 8, !dbg !168
  %cusan_dynOff70 = add i64 %cusan_dynOff69, 41, !dbg !168
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !168
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !168
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !168
  %cusan_isLocali1 = trunc i64 %cusan_isLocal68 to i1, !dbg !168
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !168
  %cusan_tagPart71 = lshr i64 %cusan_ptrInt, %cusan_dynOff70, !dbg !168
  %cusan_tag72 = and i64 %cusan_tagPart71, 63, !dbg !168
  %cusan_alignMask = shl i64 8, %cusan_tag72, !dbg !168
  %cusan_alignMask73 = sub i64 %cusan_alignMask, 1, !dbg !168
  %cusan_alignMask74 = xor i64 %cusan_alignMask73, -1, !dbg !168
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask74, !dbg !168
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !168
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !168
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !168
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !168
  %cusan_isInvalid75 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !168
  %cusan_accessOff76 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !168
  %cusan_isInvalidLeft77 = icmp slt i64 %cusan_accessOff76, 8, !dbg !168
  %cusan_isInvalid78 = or i1 %cusan_isInvalid75, %cusan_isInvalidLeft77, !dbg !168
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid78, %cusan_isInvalidPtr, !dbg !168
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !168
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn79, label %mem.cont80, !dbg !168, !prof !19

mem.cont80:                                       ; preds = %cusan_warn79, %.loopexit11
  %51 = load float, ptr %cusan_rawPtr, align 4, !dbg !168, !tbaa !35, !cusan_instrumented !14
  %52 = fadd contract float %48, %51, !dbg !170
  %53 = fcmp contract olt float %52, 0.000000e+00, !dbg !171
  %54 = select i1 %53, float 0.000000e+00, float %52, !dbg !171
  %55 = mul nsw i32 %26, %5, !dbg !172
  %56 = add i32 %55, %27, !dbg !173
  %57 = mul i32 %56, %6, !dbg !173
  %58 = add nsw i32 %57, %28, !dbg !174
  %59 = sext i32 %58 to i64, !dbg !175
  %60 = getelementptr inbounds float, ptr %3, i64 %59, !dbg !175
  %cusan_origPtrInt18 = ptrtoint ptr %3 to i64, !dbg !176
  %cusan_gepPtrInt19 = ptrtoint ptr %60 to i64, !dbg !176
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !176
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !176
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !176
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !176
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !176
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !176
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !176
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !176
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !176
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !176
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !176
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !176
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !176
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !176
  %cusan_ptrInt81 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !176
  %cusan_isInvalidPtr82 = icmp uge i64 %cusan_ptrInt81, -9223372036854775808, !dbg !176
  %cusan_rawPtrInt83 = and i64 %cusan_ptrInt81, -1152640029630136321, !dbg !176
  %cusan_rawPtr84 = inttoptr i64 %cusan_rawPtrInt83 to ptr, !dbg !176
  %cusan_isLocalShifted85 = lshr i64 %cusan_ptrInt81, 48, !dbg !176
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !176
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !176
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !176
  %cusan_ptrEpoch89 = lshr i64 %cusan_ptrInt81, 54, !dbg !176
  %cusan_ptrEpochCast90 = trunc i64 %cusan_ptrEpoch89 to i8, !dbg !176
  %cusan_isEpochInvalid91 = icmp ugt i8 %cusan_ptrEpochCast90, %cusan_epochRem, !dbg !176
  %cusan_isLocali192 = trunc i64 %cusan_isLocal86 to i1, !dbg !176
  %cusan_isEpochInvalidOrPtr93 = and i1 %cusan_isEpochInvalid91, %cusan_isLocali192, !dbg !176
  %cusan_tagPart94 = lshr i64 %cusan_ptrInt81, %cusan_dynOff88, !dbg !176
  %cusan_tag95 = and i64 %cusan_tagPart94, 63, !dbg !176
  %cusan_alignMask96 = shl i64 8, %cusan_tag95, !dbg !176
  %cusan_alignMask97 = sub i64 %cusan_alignMask96, 1, !dbg !176
  %cusan_alignMask98 = xor i64 %cusan_alignMask97, -1, !dbg !176
  %cusan_alignedPtrInt99 = and i64 %cusan_rawPtrInt83, %cusan_alignMask98, !dbg !176
  %cusan_alignedPtr100 = inttoptr i64 %cusan_alignedPtrInt99 to ptr, !dbg !176
  %cusan_exactSize101 = load i64, ptr %cusan_alignedPtr100, align 8, !dbg !176
  %cusan_bound102 = add i64 %cusan_rawPtrInt83, 4, !dbg !176
  %cusan_sizeBound103 = add i64 %cusan_alignedPtrInt99, %cusan_exactSize101, !dbg !176
  %cusan_isInvalid104 = icmp ugt i64 %cusan_bound102, %cusan_sizeBound103, !dbg !176
  %cusan_accessOff105 = sub i64 %cusan_rawPtrInt83, %cusan_alignedPtrInt99, !dbg !176
  %cusan_isInvalidLeft106 = icmp slt i64 %cusan_accessOff105, 8, !dbg !176
  %cusan_isInvalid107 = or i1 %cusan_isInvalid104, %cusan_isInvalidLeft106, !dbg !176
  %cusan_isInvalidFinal108 = or i1 %cusan_isInvalid107, %cusan_isInvalidPtr82, !dbg !176
  %cusan_isInvalidOrEpoch109 = or i1 %cusan_isInvalidFinal108, %cusan_isEpochInvalidOrPtr93, !dbg !176
  br i1 %cusan_isInvalidOrEpoch109, label %cusan_warn110, label %mem.cont111, !dbg !176, !prof !19

mem.cont111:                                      ; preds = %cusan_warn110, %mem.cont80
  store float %54, ptr %cusan_rawPtr84, align 4, !dbg !176, !tbaa !35, !cusan_instrumented !14
  br label %101, !dbg !177

61:                                               ; preds = %74, %44
  %62 = phi float [ %42, %44 ], [ %.lcssa, %74 ]
  %63 = phi i32 [ 0, %44 ], [ %75, %74 ]
  %64 = add nsw i32 %63, %37
  %65 = icmp sgt i32 %64, -1
  %66 = icmp slt i32 %64, %5
  %67 = add i32 %64, %45
  %68 = mul i32 %67, %6
  %69 = add i32 %63, %47
  %70 = mul i32 %69, %8
  br label %77, !dbg !178

.loopexit.loopexit:                               ; preds = %74
  br label %.loopexit, !dbg !179

.loopexit:                                        ; preds = %.loopexit.loopexit, %41
  %71 = phi float [ %42, %41 ], [ %.lcssa, %.loopexit.loopexit ], !dbg !169
  %72 = add nsw i32 %43, 1, !dbg !179
  %73 = icmp eq i32 %72, %33, !dbg !165
  br i1 %73, label %.loopexit11.loopexit, label %41, !dbg !166, !llvm.loop !180

74:                                               ; preds = %97
  %.lcssa = phi float [ %98, %97 ], !dbg !182
  %75 = add nuw nsw i32 %63, 1, !dbg !183
  %76 = icmp eq i32 %75, %8, !dbg !184
  br i1 %76, label %.loopexit.loopexit, label %61, !dbg !167, !llvm.loop !185

77:                                               ; preds = %97, %61
  %78 = phi float [ %62, %61 ], [ %98, %97 ]
  %79 = phi i32 [ 0, %61 ], [ %99, %97 ]
  %80 = add nsw i32 %79, %38, !dbg !187
  br i1 %65, label %81, label %97, !dbg !188

81:                                               ; preds = %77
  %82 = icmp sgt i32 %80, -1
  %83 = icmp slt i32 %80, %6
  %84 = and i1 %82, %83, !dbg !189
  %85 = select i1 %66, i1 %84, i1 false, !dbg !189
  br i1 %85, label %86, label %97, !dbg !189

86:                                               ; preds = %81
  %87 = add nsw i32 %80, %68, !dbg !190
  %88 = add i32 %79, %70, !dbg !191
  %89 = sext i32 %87 to i64, !dbg !192
  %90 = getelementptr inbounds float, ptr %1, i64 %89, !dbg !192
  %cusan_origPtrInt34 = ptrtoint ptr %1 to i64, !dbg !192
  %cusan_gepPtrInt35 = ptrtoint ptr %90 to i64, !dbg !192
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !192
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !192
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !192
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !192
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !192
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !192
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !192
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !192
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !192
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !192
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !192
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !192
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !192
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !192
  %cusan_ptrInt112 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !192
  %cusan_isInvalidPtr113 = icmp uge i64 %cusan_ptrInt112, -9223372036854775808, !dbg !192
  %cusan_rawPtrInt114 = and i64 %cusan_ptrInt112, -1152640029630136321, !dbg !192
  %cusan_rawPtr115 = inttoptr i64 %cusan_rawPtrInt114 to ptr, !dbg !192
  %cusan_isLocalShifted116 = lshr i64 %cusan_ptrInt112, 48, !dbg !192
  %cusan_isLocal117 = and i64 %cusan_isLocalShifted116, 1, !dbg !192
  %cusan_dynOff118 = mul i64 %cusan_isLocal117, 8, !dbg !192
  %cusan_dynOff119 = add i64 %cusan_dynOff118, 41, !dbg !192
  %cusan_ptrEpoch120 = lshr i64 %cusan_ptrInt112, 54, !dbg !192
  %cusan_ptrEpochCast121 = trunc i64 %cusan_ptrEpoch120 to i8, !dbg !192
  %cusan_isEpochInvalid122 = icmp ugt i8 %cusan_ptrEpochCast121, %cusan_epochRem, !dbg !192
  %cusan_isLocali1123 = trunc i64 %cusan_isLocal117 to i1, !dbg !192
  %cusan_isEpochInvalidOrPtr124 = and i1 %cusan_isEpochInvalid122, %cusan_isLocali1123, !dbg !192
  %cusan_tagPart125 = lshr i64 %cusan_ptrInt112, %cusan_dynOff119, !dbg !192
  %cusan_tag126 = and i64 %cusan_tagPart125, 63, !dbg !192
  %cusan_alignMask127 = shl i64 8, %cusan_tag126, !dbg !192
  %cusan_alignMask128 = sub i64 %cusan_alignMask127, 1, !dbg !192
  %cusan_alignMask129 = xor i64 %cusan_alignMask128, -1, !dbg !192
  %cusan_alignedPtrInt130 = and i64 %cusan_rawPtrInt114, %cusan_alignMask129, !dbg !192
  %cusan_alignedPtr131 = inttoptr i64 %cusan_alignedPtrInt130 to ptr, !dbg !192
  %cusan_exactSize132 = load i64, ptr %cusan_alignedPtr131, align 8, !dbg !192
  %cusan_bound133 = add i64 %cusan_rawPtrInt114, 4, !dbg !192
  %cusan_sizeBound134 = add i64 %cusan_alignedPtrInt130, %cusan_exactSize132, !dbg !192
  %cusan_isInvalid135 = icmp ugt i64 %cusan_bound133, %cusan_sizeBound134, !dbg !192
  %cusan_accessOff136 = sub i64 %cusan_rawPtrInt114, %cusan_alignedPtrInt130, !dbg !192
  %cusan_isInvalidLeft137 = icmp slt i64 %cusan_accessOff136, 8, !dbg !192
  %cusan_isInvalid138 = or i1 %cusan_isInvalid135, %cusan_isInvalidLeft137, !dbg !192
  %cusan_isInvalidFinal139 = or i1 %cusan_isInvalid138, %cusan_isInvalidPtr113, !dbg !192
  %cusan_isInvalidOrEpoch140 = or i1 %cusan_isInvalidFinal139, %cusan_isEpochInvalidOrPtr124, !dbg !192
  br i1 %cusan_isInvalidOrEpoch140, label %cusan_warn141, label %mem.cont142, !dbg !192, !prof !19

mem.cont142:                                      ; preds = %cusan_warn141, %86
  %91 = load float, ptr %cusan_rawPtr115, align 4, !dbg !192, !tbaa !35, !cusan_instrumented !14
  %92 = sext i32 %88 to i64, !dbg !193
  %93 = getelementptr inbounds float, ptr %2, i64 %92, !dbg !193
  %cusan_origPtrInt50 = ptrtoint ptr %2 to i64, !dbg !193
  %cusan_gepPtrInt51 = ptrtoint ptr %93 to i64, !dbg !193
  %cusan_isLocalShifted52 = lshr i64 %cusan_origPtrInt50, 48, !dbg !193
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !193
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !193
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !193
  %cusan_tagPart56 = lshr i64 %cusan_origPtrInt50, %cusan_dynOff55, !dbg !193
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !193
  %cusan_shiftBaseSize58 = add i64 %cusan_tag57, 3, !dbg !193
  %cusan_leastBits59 = xor i64 %cusan_origPtrInt50, %cusan_gepPtrInt51, !dbg !193
  %cusan_isInvalid60 = lshr i64 %cusan_leastBits59, %cusan_shiftBaseSize58, !dbg !193
  %cusan_isInvalidCmp61 = icmp ugt i64 %cusan_isInvalid60, 0, !dbg !193
  %cusan_isInvalidZExt62 = zext i1 %cusan_isInvalidCmp61 to i64, !dbg !193
  %cusan_isInvalidShifted63 = shl i64 %cusan_isInvalidZExt62, 63, !dbg !193
  %cusan_newGEPInt64 = or i64 %cusan_gepPtrInt51, %cusan_isInvalidShifted63, !dbg !193
  %cusan_newGEP65 = inttoptr i64 %cusan_newGEPInt64 to ptr, !dbg !193
  %cusan_ptrInt143 = ptrtoint ptr %cusan_newGEP65 to i64, !dbg !193
  %cusan_isInvalidPtr144 = icmp uge i64 %cusan_ptrInt143, -9223372036854775808, !dbg !193
  %cusan_rawPtrInt145 = and i64 %cusan_ptrInt143, -1152640029630136321, !dbg !193
  %cusan_rawPtr146 = inttoptr i64 %cusan_rawPtrInt145 to ptr, !dbg !193
  %cusan_isLocalShifted147 = lshr i64 %cusan_ptrInt143, 48, !dbg !193
  %cusan_isLocal148 = and i64 %cusan_isLocalShifted147, 1, !dbg !193
  %cusan_dynOff149 = mul i64 %cusan_isLocal148, 8, !dbg !193
  %cusan_dynOff150 = add i64 %cusan_dynOff149, 41, !dbg !193
  %cusan_ptrEpoch151 = lshr i64 %cusan_ptrInt143, 54, !dbg !193
  %cusan_ptrEpochCast152 = trunc i64 %cusan_ptrEpoch151 to i8, !dbg !193
  %cusan_isEpochInvalid153 = icmp ugt i8 %cusan_ptrEpochCast152, %cusan_epochRem, !dbg !193
  %cusan_isLocali1154 = trunc i64 %cusan_isLocal148 to i1, !dbg !193
  %cusan_isEpochInvalidOrPtr155 = and i1 %cusan_isEpochInvalid153, %cusan_isLocali1154, !dbg !193
  %cusan_tagPart156 = lshr i64 %cusan_ptrInt143, %cusan_dynOff150, !dbg !193
  %cusan_tag157 = and i64 %cusan_tagPart156, 63, !dbg !193
  %cusan_alignMask158 = shl i64 8, %cusan_tag157, !dbg !193
  %cusan_alignMask159 = sub i64 %cusan_alignMask158, 1, !dbg !193
  %cusan_alignMask160 = xor i64 %cusan_alignMask159, -1, !dbg !193
  %cusan_alignedPtrInt161 = and i64 %cusan_rawPtrInt145, %cusan_alignMask160, !dbg !193
  %cusan_alignedPtr162 = inttoptr i64 %cusan_alignedPtrInt161 to ptr, !dbg !193
  %cusan_exactSize163 = load i64, ptr %cusan_alignedPtr162, align 8, !dbg !193
  %cusan_bound164 = add i64 %cusan_rawPtrInt145, 4, !dbg !193
  %cusan_sizeBound165 = add i64 %cusan_alignedPtrInt161, %cusan_exactSize163, !dbg !193
  %cusan_isInvalid166 = icmp ugt i64 %cusan_bound164, %cusan_sizeBound165, !dbg !193
  %cusan_accessOff167 = sub i64 %cusan_rawPtrInt145, %cusan_alignedPtrInt161, !dbg !193
  %cusan_isInvalidLeft168 = icmp slt i64 %cusan_accessOff167, 8, !dbg !193
  %cusan_isInvalid169 = or i1 %cusan_isInvalid166, %cusan_isInvalidLeft168, !dbg !193
  %cusan_isInvalidFinal170 = or i1 %cusan_isInvalid169, %cusan_isInvalidPtr144, !dbg !193
  %cusan_isInvalidOrEpoch171 = or i1 %cusan_isInvalidFinal170, %cusan_isEpochInvalidOrPtr155, !dbg !193
  br i1 %cusan_isInvalidOrEpoch171, label %cusan_warn172, label %mem.cont173, !dbg !193, !prof !19

mem.cont173:                                      ; preds = %cusan_warn172, %mem.cont142
  %94 = load float, ptr %cusan_rawPtr146, align 4, !dbg !193, !tbaa !35, !cusan_instrumented !14
  %95 = fmul contract float %91, %94, !dbg !194
  %96 = fadd contract float %78, %95, !dbg !195
  br label %97, !dbg !196

97:                                               ; preds = %mem.cont173, %81, %77
  %98 = phi float [ %96, %mem.cont173 ], [ %78, %81 ], [ %78, %77 ], !dbg !182
  %99 = add nuw nsw i32 %79, 1, !dbg !197
  %100 = icmp eq i32 %99, %8, !dbg !198
  br i1 %100, label %74, label %77, !dbg !178, !llvm.loop !199

101:                                              ; preds = %mem.cont111, %mem.cont
  ret void, !dbg !177

cusan_warn:                                       ; preds = %12
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !156, !cusan_instrumented !14
  br label %mem.cont, !dbg !156

cusan_warn79:                                     ; preds = %.loopexit11
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !168, !cusan_instrumented !14
  br label %mem.cont80, !dbg !168

cusan_warn110:                                    ; preds = %mem.cont80
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !176, !cusan_instrumented !14
  br label %mem.cont111, !dbg !176

cusan_warn141:                                    ; preds = %86
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !192, !cusan_instrumented !14
  br label %mem.cont142, !dbg !192

cusan_warn172:                                    ; preds = %mem.cont142
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !193, !cusan_instrumented !14
  br label %mem.cont173, !dbg !193
}

; Function Attrs: norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z24executelrnNormCuda_splitPfffiiiiS_ii(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef writeonly captures(none) %7, i32 noundef %8, i32 noundef %9) local_unnamed_addr #1 !dbg !201 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !202
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !202
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !202
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !202
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !202
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !202
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !202
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !202
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !202
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !202
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !202
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !202
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !202
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !202
  %11 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !202
  %12 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !202
  %13 = add i32 %12, %11, !dbg !202
  %14 = add i32 %cusan_tid_x, %13, !dbg !202
  %15 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !202
  %16 = mul i32 %cusan_blk_z, %15, !dbg !202
  %17 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !202
  %18 = add i32 %17, %16, !dbg !202
  %19 = add i32 %cusan_blk_x, %18, !dbg !202
  %20 = mul i32 %19, %blockSize, !dbg !202
  %21 = add i32 %14, %20, !dbg !202
  %cusan_epochIdx = urem i32 %21, 524288, !dbg !202
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !202
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !202
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !202
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !202
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !202
  %22 = add i64 %cusan_lowerV, 1, !dbg !202
  %cusan_isInvalidRight = icmp ugt i64 %22, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !202
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !202
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !202
  %cusan_isInvalid38 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !202
  br i1 %cusan_isInvalid38, label %cusan_warn, label %mem.cont, !dbg !202, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %10
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !202
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !202
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !202
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !202
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !204
  %25 = add i32 %8, %24, !dbg !206
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !207
  %27 = add i32 %9, %26, !dbg !209
  %28 = tail call i32 @llvm.smax.i32(i32 %23, i32 3), !dbg !210
  %29 = add nuw nsw i32 %23, 2, !dbg !211
  %30 = tail call i32 @llvm.smin.i32(i32 %29, i32 %4), !dbg !212
  %31 = add nsw i32 %28, -3, !dbg !213
  %32 = add nsw i32 %30, -1
  %33 = icmp slt i32 %31, %32, !dbg !214
  br i1 %33, label %.preheader.preheader, label %.loopexit, !dbg !215

.preheader.preheader:                             ; preds = %mem.cont
  br label %.preheader, !dbg !215

.loopexit.loopexit:                               ; preds = %mem.cont114
  br label %.loopexit, !dbg !216

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont
  %34 = phi float [ 0.000000e+00, %mem.cont ], [ %170, %.loopexit.loopexit ], !dbg !217
  %35 = mul nsw i32 %5, %23, !dbg !216
  %36 = add i32 %25, %35, !dbg !218
  %37 = mul i32 %36, %6, !dbg !218
  %38 = add nsw i32 %37, %27, !dbg !219
  %39 = sext i32 %38 to i64, !dbg !220
  %40 = getelementptr inbounds float, ptr %0, i64 %39, !dbg !220
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !220
  %cusan_gepPtrInt = ptrtoint ptr %40 to i64, !dbg !220
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !220
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !220
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !220
  %cusan_dynOff5 = add i64 %cusan_dynOff, 41, !dbg !220
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff5, !dbg !220
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !220
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !220
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !220
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !220
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !220
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !220
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !220
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !220
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !220
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !220
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !220
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !220
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !220
  %cusan_isLocalShifted39 = lshr i64 %cusan_ptrInt, 48, !dbg !220
  %cusan_isLocal40 = and i64 %cusan_isLocalShifted39, 1, !dbg !220
  %cusan_dynOff41 = mul i64 %cusan_isLocal40, 8, !dbg !220
  %cusan_dynOff42 = add i64 %cusan_dynOff41, 41, !dbg !220
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !220
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !220
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !220
  %cusan_isLocali1 = trunc i64 %cusan_isLocal40 to i1, !dbg !220
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !220
  %cusan_tagPart43 = lshr i64 %cusan_ptrInt, %cusan_dynOff42, !dbg !220
  %cusan_tag44 = and i64 %cusan_tagPart43, 63, !dbg !220
  %cusan_alignMask = shl i64 8, %cusan_tag44, !dbg !220
  %cusan_alignMask45 = sub i64 %cusan_alignMask, 1, !dbg !220
  %cusan_alignMask46 = xor i64 %cusan_alignMask45, -1, !dbg !220
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask46, !dbg !220
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !220
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !220
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !220
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !220
  %cusan_isInvalid47 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !220
  %cusan_accessOff48 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !220
  %cusan_isInvalidLeft49 = icmp slt i64 %cusan_accessOff48, 8, !dbg !220
  %cusan_isInvalid50 = or i1 %cusan_isInvalid47, %cusan_isInvalidLeft49, !dbg !220
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid50, %cusan_isInvalidPtr, !dbg !220
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !220
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn51, label %mem.cont52, !dbg !220, !prof !19

mem.cont52:                                       ; preds = %cusan_warn51, %.loopexit
  %41 = load float, ptr %cusan_rawPtr, align 4, !dbg !220, !tbaa !35, !cusan_instrumented !14
  %42 = sitofp i32 %3 to float, !dbg !221
  %43 = fdiv contract float %1, %42, !dbg !222
  %44 = fmul contract float %43, %34, !dbg !223
  %45 = fadd contract float %44, 1.000000e+00, !dbg !224
  %46 = fmul float %2, 5.000000e-01, !dbg !225
  %47 = tail call float @llvm.trunc.f32(float %46), !dbg !225
  %48 = fmul float %47, 2.000000e+00, !dbg !225
  %49 = fsub float %2, %48, !dbg !225
  %50 = tail call float @llvm.nvvm.fabs.f32(float %49), !dbg !225
  %51 = fcmp une float %50, 1.000000e+00, !dbg !225
  %52 = tail call float @llvm.nvvm.fabs.f32(float %45), !dbg !225
  %53 = fcmp olt float %52, 0x3810000000000000, !dbg !225
  %54 = fmul float %52, 0x4170000000000000, !dbg !225
  %55 = select i1 %53, float %54, float %52, !dbg !225
  %56 = select i1 %53, float -2.400000e+01, float 0.000000e+00, !dbg !225
  %57 = bitcast float %55 to i32, !dbg !225
  %58 = add i32 %57, -1060439283, !dbg !225
  %59 = and i32 %58, -8388608, !dbg !225
  %60 = sub i32 %57, %59, !dbg !225
  %61 = bitcast i32 %60 to float, !dbg !225
  %62 = sitofp i32 %59 to float, !dbg !225
  %63 = tail call float @llvm.fma.f32(float %62, float 0x3E80000000000000, float %56), !dbg !225
  %64 = fadd float %61, -1.000000e+00, !dbg !225
  %65 = fadd float %61, 1.000000e+00, !dbg !225
  %66 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %65) #6, !dbg !225, !srcloc !232
  %67 = fmul float %64, 2.000000e+00, !dbg !225
  %68 = fmul float %66, %67, !dbg !225
  %69 = fmul float %68, %68, !dbg !225
  %70 = fsub float %64, %68, !dbg !225
  %71 = fmul float %70, 2.000000e+00, !dbg !225
  %72 = fneg float %68, !dbg !225
  %73 = tail call float @llvm.fma.f32(float %72, float %64, float %71), !dbg !225
  %74 = tail call float @llvm.nvvm.mul.rn.f(float %66, float %73) #7, !dbg !225
  %75 = tail call float @llvm.fma.f32(float %69, float 0x3F45865C80000000, float 0x3F6A5CFB60000000), !dbg !225
  %76 = tail call float @llvm.fma.f32(float %75, float %69, float 0x3F92776E60000000), !dbg !225
  %77 = tail call float @llvm.fma.f32(float %76, float %69, float 0x3FBEC709E0000000), !dbg !225
  %78 = tail call float @llvm.nvvm.mul.rn.f(float %77, float %69) #7, !dbg !225
  %79 = tail call float @llvm.fma.f32(float %68, float 0x3FF7154760000000, float %63), !dbg !225
  %80 = fsub float %63, %79, !dbg !225
  %81 = tail call float @llvm.fma.f32(float %68, float 0x3FF7154760000000, float %80), !dbg !225
  %82 = tail call float @llvm.fma.f32(float %74, float 0x3FF7154760000000, float %81), !dbg !225
  %83 = tail call float @llvm.fma.f32(float %68, float 0x3E54ABC680000000, float %82), !dbg !225
  %84 = fmul float %78, 3.000000e+00, !dbg !225
  %85 = tail call float @llvm.fma.f32(float %84, float %74, float %83), !dbg !225
  %86 = tail call float @llvm.fma.f32(float %78, float %68, float %85), !dbg !225
  %87 = tail call float @llvm.nvvm.add.rn.f(float %79, float %86) #7, !dbg !225
  %88 = fneg float %79, !dbg !225
  %89 = tail call float @llvm.nvvm.add.rn.f(float %87, float %88) #7, !dbg !225
  %90 = fneg float %89, !dbg !225
  %91 = tail call float @llvm.nvvm.add.rn.f(float %86, float %90) #7, !dbg !225
  %92 = tail call float @llvm.nvvm.mul.rn.f(float %87, float %2) #7, !dbg !225
  %93 = fneg float %92, !dbg !225
  %94 = tail call float @llvm.fma.f32(float %87, float %2, float %93), !dbg !225
  %95 = tail call float @llvm.fma.f32(float %91, float %2, float %94), !dbg !225
  %96 = tail call float @llvm.nvvm.round.f(float %92) #7, !dbg !225
  %97 = fsub float %92, %96, !dbg !225
  %98 = fadd float %97, %95, !dbg !225
  %99 = tail call float @llvm.fma.f32(float %98, float 0x3F23F971C0000000, float 0x3F55F0BDA0000000), !dbg !225
  %100 = tail call float @llvm.fma.f32(float %99, float %98, float 0x3F83B30AC0000000), !dbg !225
  %101 = tail call float @llvm.fma.f32(float %100, float %98, float 0x3FAC6AF760000000), !dbg !225
  %102 = tail call float @llvm.fma.f32(float %101, float %98, float 0x3FCEBFBD80000000), !dbg !225
  %103 = tail call float @llvm.fma.f32(float %102, float %98, float 0x3FE62E4300000000), !dbg !225
  %104 = tail call float @llvm.fma.f32(float %103, float %98, float 1.000000e+00), !dbg !225
  %105 = fptosi float %96 to i32, !dbg !225
  %106 = fcmp ogt float %96, 0.000000e+00, !dbg !225
  %107 = select i1 %106, i32 0, i32 -2097152000, !dbg !225
  %108 = add nsw i32 %107, 2130706432, !dbg !225
  %109 = bitcast i32 %108 to float, !dbg !225
  %110 = fmul float %104, %109, !dbg !225
  %111 = shl i32 %105, 23, !dbg !225
  %112 = sub i32 %111, %107, !dbg !225
  %113 = bitcast i32 %112 to float, !dbg !225
  %114 = fmul float %110, %113, !dbg !225
  %115 = tail call float @llvm.nvvm.fabs.f32(float %92), !dbg !225
  %116 = fcmp ogt float %115, 1.520000e+02, !dbg !225
  %117 = fcmp olt float %92, 0.000000e+00, !dbg !225
  %118 = select i1 %117, float 0.000000e+00, float 0x7FF0000000000000, !dbg !225
  %119 = select i1 %116, float %118, float %114, !dbg !225
  %120 = fcmp oeq float %45, 1.000000e+00, !dbg !225
  %121 = fcmp oeq float %2, 0.000000e+00, !dbg !225
  %122 = or i1 %121, %120, !dbg !225
  br i1 %122, label %155, label %123, !dbg !225

123:                                              ; preds = %mem.cont52
  %124 = fcmp uno float %52, 0.000000e+00, !dbg !225
  br i1 %124, label %128, label %125, !dbg !225

125:                                              ; preds = %123
  %126 = tail call float @llvm.nvvm.fabs.f32(float %2), !dbg !225
  %127 = fcmp uno float %126, 0.000000e+00, !dbg !225
  br i1 %127, label %128, label %130, !dbg !225

128:                                              ; preds = %125, %123
  %129 = tail call float @llvm.nvvm.add.rn.f(float %45, float %2) #7, !dbg !225
  br label %155, !dbg !225

130:                                              ; preds = %125
  %131 = fcmp oeq float %45, 0.000000e+00, !dbg !225
  %132 = fcmp oeq float %52, 0x7FF0000000000000, !dbg !225
  %133 = select i1 %131, i1 true, i1 %132, !dbg !225
  br i1 %133, label %134, label %143, !dbg !225

134:                                              ; preds = %130
  %135 = fadd float %45, %45, !dbg !225
  %136 = bitcast float %135 to i32, !dbg !225
  %137 = fcmp olt float %2, 0.000000e+00, !dbg !225
  %138 = xor i32 %136, 2139095040, !dbg !225
  %139 = select i1 %137, i32 %138, i32 %136, !dbg !225
  %140 = and i32 %139, 2147483647, !dbg !225
  %141 = select i1 %51, i32 %140, i32 %139, !dbg !225
  %142 = bitcast i32 %141 to float, !dbg !225
  br label %155, !dbg !225

143:                                              ; preds = %130
  %144 = fcmp oeq float %45, -1.000000e+00, !dbg !225
  %145 = fcmp oeq float %126, 0x7FF0000000000000, !dbg !225
  %146 = and i1 %145, %144, !dbg !225
  br i1 %146, label %155, label %147, !dbg !225

147:                                              ; preds = %143
  %148 = fcmp olt float %45, 0.000000e+00, !dbg !225
  br i1 %148, label %149, label %155, !dbg !225

149:                                              ; preds = %147
  %150 = fneg float %119, !dbg !225
  %151 = select i1 %51, float %119, float %150, !dbg !225
  %152 = tail call float @llvm.floor.f32(float %2), !dbg !225
  %153 = fcmp une float %2, %152, !dbg !225
  %154 = select i1 %153, float 0x7FFFFFFFE0000000, float %151, !dbg !225
  br label %155, !dbg !225

155:                                              ; preds = %149, %147, %143, %134, %128, %mem.cont52
  %156 = phi float [ 1.000000e+00, %mem.cont52 ], [ %129, %128 ], [ %142, %134 ], [ %154, %149 ], [ %119, %147 ], [ 1.000000e+00, %143 ], !dbg !225
  %157 = fdiv contract float %41, %156, !dbg !233
  %158 = getelementptr inbounds float, ptr %7, i64 %39, !dbg !234
  %cusan_origPtrInt6 = ptrtoint ptr %7 to i64, !dbg !235
  %cusan_gepPtrInt7 = ptrtoint ptr %158 to i64, !dbg !235
  %cusan_isLocalShifted8 = lshr i64 %cusan_origPtrInt6, 48, !dbg !235
  %cusan_isLocal9 = and i64 %cusan_isLocalShifted8, 1, !dbg !235
  %cusan_dynOff10 = mul i64 %cusan_isLocal9, 8, !dbg !235
  %cusan_dynOff11 = add i64 %cusan_dynOff10, 41, !dbg !235
  %cusan_tagPart12 = lshr i64 %cusan_origPtrInt6, %cusan_dynOff11, !dbg !235
  %cusan_tag13 = and i64 %cusan_tagPart12, 63, !dbg !235
  %cusan_shiftBaseSize14 = add i64 %cusan_tag13, 3, !dbg !235
  %cusan_leastBits15 = xor i64 %cusan_origPtrInt6, %cusan_gepPtrInt7, !dbg !235
  %cusan_isInvalid16 = lshr i64 %cusan_leastBits15, %cusan_shiftBaseSize14, !dbg !235
  %cusan_isInvalidCmp17 = icmp ugt i64 %cusan_isInvalid16, 0, !dbg !235
  %cusan_isInvalidZExt18 = zext i1 %cusan_isInvalidCmp17 to i64, !dbg !235
  %cusan_isInvalidShifted19 = shl i64 %cusan_isInvalidZExt18, 63, !dbg !235
  %cusan_newGEPInt20 = or i64 %cusan_gepPtrInt7, %cusan_isInvalidShifted19, !dbg !235
  %cusan_newGEP21 = inttoptr i64 %cusan_newGEPInt20 to ptr, !dbg !235
  %cusan_ptrInt53 = ptrtoint ptr %cusan_newGEP21 to i64, !dbg !235
  %cusan_isInvalidPtr54 = icmp uge i64 %cusan_ptrInt53, -9223372036854775808, !dbg !235
  %cusan_rawPtrInt55 = and i64 %cusan_ptrInt53, -1152640029630136321, !dbg !235
  %cusan_rawPtr56 = inttoptr i64 %cusan_rawPtrInt55 to ptr, !dbg !235
  %cusan_isLocalShifted57 = lshr i64 %cusan_ptrInt53, 48, !dbg !235
  %cusan_isLocal58 = and i64 %cusan_isLocalShifted57, 1, !dbg !235
  %cusan_dynOff59 = mul i64 %cusan_isLocal58, 8, !dbg !235
  %cusan_dynOff60 = add i64 %cusan_dynOff59, 41, !dbg !235
  %cusan_ptrEpoch61 = lshr i64 %cusan_ptrInt53, 54, !dbg !235
  %cusan_ptrEpochCast62 = trunc i64 %cusan_ptrEpoch61 to i8, !dbg !235
  %cusan_isEpochInvalid63 = icmp ugt i8 %cusan_ptrEpochCast62, %cusan_epochRem, !dbg !235
  %cusan_isLocali164 = trunc i64 %cusan_isLocal58 to i1, !dbg !235
  %cusan_isEpochInvalidOrPtr65 = and i1 %cusan_isEpochInvalid63, %cusan_isLocali164, !dbg !235
  %cusan_tagPart66 = lshr i64 %cusan_ptrInt53, %cusan_dynOff60, !dbg !235
  %cusan_tag67 = and i64 %cusan_tagPart66, 63, !dbg !235
  %cusan_alignMask68 = shl i64 8, %cusan_tag67, !dbg !235
  %cusan_alignMask69 = sub i64 %cusan_alignMask68, 1, !dbg !235
  %cusan_alignMask70 = xor i64 %cusan_alignMask69, -1, !dbg !235
  %cusan_alignedPtrInt71 = and i64 %cusan_rawPtrInt55, %cusan_alignMask70, !dbg !235
  %cusan_alignedPtr72 = inttoptr i64 %cusan_alignedPtrInt71 to ptr, !dbg !235
  %cusan_exactSize73 = load i64, ptr %cusan_alignedPtr72, align 8, !dbg !235
  %cusan_bound74 = add i64 %cusan_rawPtrInt55, 4, !dbg !235
  %cusan_sizeBound75 = add i64 %cusan_alignedPtrInt71, %cusan_exactSize73, !dbg !235
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound74, %cusan_sizeBound75, !dbg !235
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt55, %cusan_alignedPtrInt71, !dbg !235
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !235
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !235
  %cusan_isInvalidFinal80 = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr54, !dbg !235
  %cusan_isInvalidOrEpoch81 = or i1 %cusan_isInvalidFinal80, %cusan_isEpochInvalidOrPtr65, !dbg !235
  br i1 %cusan_isInvalidOrEpoch81, label %cusan_warn82, label %mem.cont83, !dbg !235, !prof !19

mem.cont83:                                       ; preds = %cusan_warn82, %155
  store float %157, ptr %cusan_rawPtr56, align 4, !dbg !235, !tbaa !35, !cusan_instrumented !14
  ret void, !dbg !236

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont114
  %159 = phi i32 [ %171, %mem.cont114 ], [ %31, %.preheader.preheader ]
  %160 = phi float [ %170, %mem.cont114 ], [ 0.000000e+00, %.preheader.preheader ]
  %161 = mul nsw i32 %159, %5, !dbg !237
  %162 = add i32 %161, %25, !dbg !238
  %163 = mul i32 %162, %6, !dbg !238
  %164 = add nsw i32 %163, %27, !dbg !239
  %165 = sext i32 %164 to i64, !dbg !240
  %166 = getelementptr inbounds float, ptr %0, i64 %165, !dbg !240
  %cusan_origPtrInt22 = ptrtoint ptr %0 to i64, !dbg !240
  %cusan_gepPtrInt23 = ptrtoint ptr %166 to i64, !dbg !240
  %cusan_isLocalShifted24 = lshr i64 %cusan_origPtrInt22, 48, !dbg !240
  %cusan_isLocal25 = and i64 %cusan_isLocalShifted24, 1, !dbg !240
  %cusan_dynOff26 = mul i64 %cusan_isLocal25, 8, !dbg !240
  %cusan_dynOff27 = add i64 %cusan_dynOff26, 41, !dbg !240
  %cusan_tagPart28 = lshr i64 %cusan_origPtrInt22, %cusan_dynOff27, !dbg !240
  %cusan_tag29 = and i64 %cusan_tagPart28, 63, !dbg !240
  %cusan_shiftBaseSize30 = add i64 %cusan_tag29, 3, !dbg !240
  %cusan_leastBits31 = xor i64 %cusan_origPtrInt22, %cusan_gepPtrInt23, !dbg !240
  %cusan_isInvalid32 = lshr i64 %cusan_leastBits31, %cusan_shiftBaseSize30, !dbg !240
  %cusan_isInvalidCmp33 = icmp ugt i64 %cusan_isInvalid32, 0, !dbg !240
  %cusan_isInvalidZExt34 = zext i1 %cusan_isInvalidCmp33 to i64, !dbg !240
  %cusan_isInvalidShifted35 = shl i64 %cusan_isInvalidZExt34, 63, !dbg !240
  %cusan_newGEPInt36 = or i64 %cusan_gepPtrInt23, %cusan_isInvalidShifted35, !dbg !240
  %cusan_newGEP37 = inttoptr i64 %cusan_newGEPInt36 to ptr, !dbg !240
  %cusan_ptrInt84 = ptrtoint ptr %cusan_newGEP37 to i64, !dbg !240
  %cusan_isInvalidPtr85 = icmp uge i64 %cusan_ptrInt84, -9223372036854775808, !dbg !240
  %cusan_rawPtrInt86 = and i64 %cusan_ptrInt84, -1152640029630136321, !dbg !240
  %cusan_rawPtr87 = inttoptr i64 %cusan_rawPtrInt86 to ptr, !dbg !240
  %cusan_isLocalShifted88 = lshr i64 %cusan_ptrInt84, 48, !dbg !240
  %cusan_isLocal89 = and i64 %cusan_isLocalShifted88, 1, !dbg !240
  %cusan_dynOff90 = mul i64 %cusan_isLocal89, 8, !dbg !240
  %cusan_dynOff91 = add i64 %cusan_dynOff90, 41, !dbg !240
  %cusan_ptrEpoch92 = lshr i64 %cusan_ptrInt84, 54, !dbg !240
  %cusan_ptrEpochCast93 = trunc i64 %cusan_ptrEpoch92 to i8, !dbg !240
  %cusan_isEpochInvalid94 = icmp ugt i8 %cusan_ptrEpochCast93, %cusan_epochRem, !dbg !240
  %cusan_isLocali195 = trunc i64 %cusan_isLocal89 to i1, !dbg !240
  %cusan_isEpochInvalidOrPtr96 = and i1 %cusan_isEpochInvalid94, %cusan_isLocali195, !dbg !240
  %cusan_tagPart97 = lshr i64 %cusan_ptrInt84, %cusan_dynOff91, !dbg !240
  %cusan_tag98 = and i64 %cusan_tagPart97, 63, !dbg !240
  %cusan_alignMask99 = shl i64 8, %cusan_tag98, !dbg !240
  %cusan_alignMask100 = sub i64 %cusan_alignMask99, 1, !dbg !240
  %cusan_alignMask101 = xor i64 %cusan_alignMask100, -1, !dbg !240
  %cusan_alignedPtrInt102 = and i64 %cusan_rawPtrInt86, %cusan_alignMask101, !dbg !240
  %cusan_alignedPtr103 = inttoptr i64 %cusan_alignedPtrInt102 to ptr, !dbg !240
  %cusan_exactSize104 = load i64, ptr %cusan_alignedPtr103, align 8, !dbg !240
  %cusan_bound105 = add i64 %cusan_rawPtrInt86, 4, !dbg !240
  %cusan_sizeBound106 = add i64 %cusan_alignedPtrInt102, %cusan_exactSize104, !dbg !240
  %cusan_isInvalid107 = icmp ugt i64 %cusan_bound105, %cusan_sizeBound106, !dbg !240
  %cusan_accessOff108 = sub i64 %cusan_rawPtrInt86, %cusan_alignedPtrInt102, !dbg !240
  %cusan_isInvalidLeft109 = icmp slt i64 %cusan_accessOff108, 8, !dbg !240
  %cusan_isInvalid110 = or i1 %cusan_isInvalid107, %cusan_isInvalidLeft109, !dbg !240
  %cusan_isInvalidFinal111 = or i1 %cusan_isInvalid110, %cusan_isInvalidPtr85, !dbg !240
  %cusan_isInvalidOrEpoch112 = or i1 %cusan_isInvalidFinal111, %cusan_isEpochInvalidOrPtr96, !dbg !240
  br i1 %cusan_isInvalidOrEpoch112, label %cusan_warn113, label %mem.cont114, !dbg !240, !prof !19

mem.cont114:                                      ; preds = %cusan_warn113, %.preheader
  %167 = load float, ptr %cusan_rawPtr87, align 4, !dbg !240, !tbaa !35, !cusan_instrumented !14
  %168 = tail call float @llvm.nvvm.mul.rn.f(float %167, float %167) #7, !dbg !241
  %169 = tail call float @llvm.nvvm.mul.rn.f(float 1.000000e+00, float %168) #7, !dbg !241
  %170 = fadd contract float %160, %169, !dbg !246
  %171 = add nuw nsw i32 %159, 1, !dbg !247
  %172 = icmp eq i32 %171, %32, !dbg !214
  br i1 %172, label %.loopexit.loopexit, label %.preheader, !dbg !215, !llvm.loop !248

cusan_warn:                                       ; preds = %10
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !202, !cusan_instrumented !14
  br label %mem.cont, !dbg !202

cusan_warn51:                                     ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !220, !cusan_instrumented !14
  br label %mem.cont52, !dbg !220

cusan_warn82:                                     ; preds = %155
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !235, !cusan_instrumented !14
  br label %mem.cont83, !dbg !235

cusan_warn113:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !240, !cusan_instrumented !14
  br label %mem.cont114, !dbg !240
}

; Function Attrs: norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18executelrnNormCudaPfffiiiiS_i(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef writeonly captures(none) %7, i32 noundef %8) local_unnamed_addr #1 !dbg !250 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !251
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !251
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !251
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !251
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !251
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !251
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !251
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !251
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !251
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !251
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !251
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !251
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !251
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !251
  %10 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !251
  %11 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !251
  %12 = add i32 %11, %10, !dbg !251
  %13 = add i32 %cusan_tid_x, %12, !dbg !251
  %14 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !251
  %15 = mul i32 %cusan_blk_z, %14, !dbg !251
  %16 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !251
  %17 = add i32 %16, %15, !dbg !251
  %18 = add i32 %cusan_blk_x, %17, !dbg !251
  %19 = mul i32 %18, %blockSize, !dbg !251
  %20 = add i32 %13, %19, !dbg !251
  %cusan_epochIdx = urem i32 %20, 524288, !dbg !251
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !251
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !251
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !251
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !251
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !251
  %21 = add i64 %cusan_lowerV, 1, !dbg !251
  %cusan_isInvalidRight = icmp ugt i64 %21, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !251
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !251
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !251
  %cusan_isInvalid38 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !251
  br i1 %cusan_isInvalid38, label %cusan_warn, label %mem.cont, !dbg !251, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %9
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !251
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !251
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !251
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !251
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !253
  %24 = shl nsw i32 %8, 5, !dbg !255
  %25 = add i32 %24, %23, !dbg !256
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !257
  %27 = add i32 %24, %26, !dbg !259
  %28 = tail call i32 @llvm.smax.i32(i32 %22, i32 3), !dbg !260
  %29 = add nuw nsw i32 %22, 2, !dbg !261
  %30 = tail call i32 @llvm.smin.i32(i32 %29, i32 %4), !dbg !262
  %31 = add nsw i32 %28, -3, !dbg !263
  %32 = add nsw i32 %30, -1
  %33 = icmp slt i32 %31, %32, !dbg !264
  br i1 %33, label %.preheader.preheader, label %.loopexit, !dbg !265

.preheader.preheader:                             ; preds = %mem.cont
  br label %.preheader, !dbg !265

.loopexit.loopexit:                               ; preds = %mem.cont114
  br label %.loopexit, !dbg !266

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont
  %34 = phi float [ 0.000000e+00, %mem.cont ], [ %170, %.loopexit.loopexit ], !dbg !267
  %35 = mul nsw i32 %5, %22, !dbg !266
  %36 = add i32 %25, %35, !dbg !268
  %37 = mul i32 %36, %6, !dbg !268
  %38 = add nsw i32 %37, %27, !dbg !269
  %39 = sext i32 %38 to i64, !dbg !270
  %40 = getelementptr inbounds float, ptr %0, i64 %39, !dbg !270
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !270
  %cusan_gepPtrInt = ptrtoint ptr %40 to i64, !dbg !270
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !270
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !270
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !270
  %cusan_dynOff5 = add i64 %cusan_dynOff, 41, !dbg !270
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff5, !dbg !270
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !270
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !270
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !270
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !270
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !270
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !270
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !270
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !270
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !270
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !270
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !270
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !270
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !270
  %cusan_isLocalShifted39 = lshr i64 %cusan_ptrInt, 48, !dbg !270
  %cusan_isLocal40 = and i64 %cusan_isLocalShifted39, 1, !dbg !270
  %cusan_dynOff41 = mul i64 %cusan_isLocal40, 8, !dbg !270
  %cusan_dynOff42 = add i64 %cusan_dynOff41, 41, !dbg !270
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !270
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !270
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !270
  %cusan_isLocali1 = trunc i64 %cusan_isLocal40 to i1, !dbg !270
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !270
  %cusan_tagPart43 = lshr i64 %cusan_ptrInt, %cusan_dynOff42, !dbg !270
  %cusan_tag44 = and i64 %cusan_tagPart43, 63, !dbg !270
  %cusan_alignMask = shl i64 8, %cusan_tag44, !dbg !270
  %cusan_alignMask45 = sub i64 %cusan_alignMask, 1, !dbg !270
  %cusan_alignMask46 = xor i64 %cusan_alignMask45, -1, !dbg !270
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask46, !dbg !270
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !270
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !270
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !270
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !270
  %cusan_isInvalid47 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !270
  %cusan_accessOff48 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !270
  %cusan_isInvalidLeft49 = icmp slt i64 %cusan_accessOff48, 8, !dbg !270
  %cusan_isInvalid50 = or i1 %cusan_isInvalid47, %cusan_isInvalidLeft49, !dbg !270
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid50, %cusan_isInvalidPtr, !dbg !270
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !270
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn51, label %mem.cont52, !dbg !270, !prof !19

mem.cont52:                                       ; preds = %cusan_warn51, %.loopexit
  %41 = load float, ptr %cusan_rawPtr, align 4, !dbg !270, !tbaa !35, !cusan_instrumented !14
  %42 = sitofp i32 %3 to float, !dbg !271
  %43 = fdiv contract float %1, %42, !dbg !272
  %44 = fmul contract float %43, %34, !dbg !273
  %45 = fadd contract float %44, 1.000000e+00, !dbg !274
  %46 = fmul float %2, 5.000000e-01, !dbg !275
  %47 = tail call float @llvm.trunc.f32(float %46), !dbg !275
  %48 = fmul float %47, 2.000000e+00, !dbg !275
  %49 = fsub float %2, %48, !dbg !275
  %50 = tail call float @llvm.nvvm.fabs.f32(float %49), !dbg !275
  %51 = fcmp une float %50, 1.000000e+00, !dbg !275
  %52 = tail call float @llvm.nvvm.fabs.f32(float %45), !dbg !275
  %53 = fcmp olt float %52, 0x3810000000000000, !dbg !275
  %54 = fmul float %52, 0x4170000000000000, !dbg !275
  %55 = select i1 %53, float %54, float %52, !dbg !275
  %56 = select i1 %53, float -2.400000e+01, float 0.000000e+00, !dbg !275
  %57 = bitcast float %55 to i32, !dbg !275
  %58 = add i32 %57, -1060439283, !dbg !275
  %59 = and i32 %58, -8388608, !dbg !275
  %60 = sub i32 %57, %59, !dbg !275
  %61 = bitcast i32 %60 to float, !dbg !275
  %62 = sitofp i32 %59 to float, !dbg !275
  %63 = tail call float @llvm.fma.f32(float %62, float 0x3E80000000000000, float %56), !dbg !275
  %64 = fadd float %61, -1.000000e+00, !dbg !275
  %65 = fadd float %61, 1.000000e+00, !dbg !275
  %66 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %65) #6, !dbg !275, !srcloc !232
  %67 = fmul float %64, 2.000000e+00, !dbg !275
  %68 = fmul float %66, %67, !dbg !275
  %69 = fmul float %68, %68, !dbg !275
  %70 = fsub float %64, %68, !dbg !275
  %71 = fmul float %70, 2.000000e+00, !dbg !275
  %72 = fneg float %68, !dbg !275
  %73 = tail call float @llvm.fma.f32(float %72, float %64, float %71), !dbg !275
  %74 = tail call float @llvm.nvvm.mul.rn.f(float %66, float %73) #7, !dbg !275
  %75 = tail call float @llvm.fma.f32(float %69, float 0x3F45865C80000000, float 0x3F6A5CFB60000000), !dbg !275
  %76 = tail call float @llvm.fma.f32(float %75, float %69, float 0x3F92776E60000000), !dbg !275
  %77 = tail call float @llvm.fma.f32(float %76, float %69, float 0x3FBEC709E0000000), !dbg !275
  %78 = tail call float @llvm.nvvm.mul.rn.f(float %77, float %69) #7, !dbg !275
  %79 = tail call float @llvm.fma.f32(float %68, float 0x3FF7154760000000, float %63), !dbg !275
  %80 = fsub float %63, %79, !dbg !275
  %81 = tail call float @llvm.fma.f32(float %68, float 0x3FF7154760000000, float %80), !dbg !275
  %82 = tail call float @llvm.fma.f32(float %74, float 0x3FF7154760000000, float %81), !dbg !275
  %83 = tail call float @llvm.fma.f32(float %68, float 0x3E54ABC680000000, float %82), !dbg !275
  %84 = fmul float %78, 3.000000e+00, !dbg !275
  %85 = tail call float @llvm.fma.f32(float %84, float %74, float %83), !dbg !275
  %86 = tail call float @llvm.fma.f32(float %78, float %68, float %85), !dbg !275
  %87 = tail call float @llvm.nvvm.add.rn.f(float %79, float %86) #7, !dbg !275
  %88 = fneg float %79, !dbg !275
  %89 = tail call float @llvm.nvvm.add.rn.f(float %87, float %88) #7, !dbg !275
  %90 = fneg float %89, !dbg !275
  %91 = tail call float @llvm.nvvm.add.rn.f(float %86, float %90) #7, !dbg !275
  %92 = tail call float @llvm.nvvm.mul.rn.f(float %87, float %2) #7, !dbg !275
  %93 = fneg float %92, !dbg !275
  %94 = tail call float @llvm.fma.f32(float %87, float %2, float %93), !dbg !275
  %95 = tail call float @llvm.fma.f32(float %91, float %2, float %94), !dbg !275
  %96 = tail call float @llvm.nvvm.round.f(float %92) #7, !dbg !275
  %97 = fsub float %92, %96, !dbg !275
  %98 = fadd float %97, %95, !dbg !275
  %99 = tail call float @llvm.fma.f32(float %98, float 0x3F23F971C0000000, float 0x3F55F0BDA0000000), !dbg !275
  %100 = tail call float @llvm.fma.f32(float %99, float %98, float 0x3F83B30AC0000000), !dbg !275
  %101 = tail call float @llvm.fma.f32(float %100, float %98, float 0x3FAC6AF760000000), !dbg !275
  %102 = tail call float @llvm.fma.f32(float %101, float %98, float 0x3FCEBFBD80000000), !dbg !275
  %103 = tail call float @llvm.fma.f32(float %102, float %98, float 0x3FE62E4300000000), !dbg !275
  %104 = tail call float @llvm.fma.f32(float %103, float %98, float 1.000000e+00), !dbg !275
  %105 = fptosi float %96 to i32, !dbg !275
  %106 = fcmp ogt float %96, 0.000000e+00, !dbg !275
  %107 = select i1 %106, i32 0, i32 -2097152000, !dbg !275
  %108 = add nsw i32 %107, 2130706432, !dbg !275
  %109 = bitcast i32 %108 to float, !dbg !275
  %110 = fmul float %104, %109, !dbg !275
  %111 = shl i32 %105, 23, !dbg !275
  %112 = sub i32 %111, %107, !dbg !275
  %113 = bitcast i32 %112 to float, !dbg !275
  %114 = fmul float %110, %113, !dbg !275
  %115 = tail call float @llvm.nvvm.fabs.f32(float %92), !dbg !275
  %116 = fcmp ogt float %115, 1.520000e+02, !dbg !275
  %117 = fcmp olt float %92, 0.000000e+00, !dbg !275
  %118 = select i1 %117, float 0.000000e+00, float 0x7FF0000000000000, !dbg !275
  %119 = select i1 %116, float %118, float %114, !dbg !275
  %120 = fcmp oeq float %45, 1.000000e+00, !dbg !275
  %121 = fcmp oeq float %2, 0.000000e+00, !dbg !275
  %122 = or i1 %121, %120, !dbg !275
  br i1 %122, label %155, label %123, !dbg !275

123:                                              ; preds = %mem.cont52
  %124 = fcmp uno float %52, 0.000000e+00, !dbg !275
  br i1 %124, label %128, label %125, !dbg !275

125:                                              ; preds = %123
  %126 = tail call float @llvm.nvvm.fabs.f32(float %2), !dbg !275
  %127 = fcmp uno float %126, 0.000000e+00, !dbg !275
  br i1 %127, label %128, label %130, !dbg !275

128:                                              ; preds = %125, %123
  %129 = tail call float @llvm.nvvm.add.rn.f(float %45, float %2) #7, !dbg !275
  br label %155, !dbg !275

130:                                              ; preds = %125
  %131 = fcmp oeq float %45, 0.000000e+00, !dbg !275
  %132 = fcmp oeq float %52, 0x7FF0000000000000, !dbg !275
  %133 = select i1 %131, i1 true, i1 %132, !dbg !275
  br i1 %133, label %134, label %143, !dbg !275

134:                                              ; preds = %130
  %135 = fadd float %45, %45, !dbg !275
  %136 = bitcast float %135 to i32, !dbg !275
  %137 = fcmp olt float %2, 0.000000e+00, !dbg !275
  %138 = xor i32 %136, 2139095040, !dbg !275
  %139 = select i1 %137, i32 %138, i32 %136, !dbg !275
  %140 = and i32 %139, 2147483647, !dbg !275
  %141 = select i1 %51, i32 %140, i32 %139, !dbg !275
  %142 = bitcast i32 %141 to float, !dbg !275
  br label %155, !dbg !275

143:                                              ; preds = %130
  %144 = fcmp oeq float %45, -1.000000e+00, !dbg !275
  %145 = fcmp oeq float %126, 0x7FF0000000000000, !dbg !275
  %146 = and i1 %145, %144, !dbg !275
  br i1 %146, label %155, label %147, !dbg !275

147:                                              ; preds = %143
  %148 = fcmp olt float %45, 0.000000e+00, !dbg !275
  br i1 %148, label %149, label %155, !dbg !275

149:                                              ; preds = %147
  %150 = fneg float %119, !dbg !275
  %151 = select i1 %51, float %119, float %150, !dbg !275
  %152 = tail call float @llvm.floor.f32(float %2), !dbg !275
  %153 = fcmp une float %2, %152, !dbg !275
  %154 = select i1 %153, float 0x7FFFFFFFE0000000, float %151, !dbg !275
  br label %155, !dbg !275

155:                                              ; preds = %149, %147, %143, %134, %128, %mem.cont52
  %156 = phi float [ 1.000000e+00, %mem.cont52 ], [ %129, %128 ], [ %142, %134 ], [ %154, %149 ], [ %119, %147 ], [ 1.000000e+00, %143 ], !dbg !275
  %157 = fdiv contract float %41, %156, !dbg !278
  %158 = getelementptr inbounds float, ptr %7, i64 %39, !dbg !279
  %cusan_origPtrInt6 = ptrtoint ptr %7 to i64, !dbg !280
  %cusan_gepPtrInt7 = ptrtoint ptr %158 to i64, !dbg !280
  %cusan_isLocalShifted8 = lshr i64 %cusan_origPtrInt6, 48, !dbg !280
  %cusan_isLocal9 = and i64 %cusan_isLocalShifted8, 1, !dbg !280
  %cusan_dynOff10 = mul i64 %cusan_isLocal9, 8, !dbg !280
  %cusan_dynOff11 = add i64 %cusan_dynOff10, 41, !dbg !280
  %cusan_tagPart12 = lshr i64 %cusan_origPtrInt6, %cusan_dynOff11, !dbg !280
  %cusan_tag13 = and i64 %cusan_tagPart12, 63, !dbg !280
  %cusan_shiftBaseSize14 = add i64 %cusan_tag13, 3, !dbg !280
  %cusan_leastBits15 = xor i64 %cusan_origPtrInt6, %cusan_gepPtrInt7, !dbg !280
  %cusan_isInvalid16 = lshr i64 %cusan_leastBits15, %cusan_shiftBaseSize14, !dbg !280
  %cusan_isInvalidCmp17 = icmp ugt i64 %cusan_isInvalid16, 0, !dbg !280
  %cusan_isInvalidZExt18 = zext i1 %cusan_isInvalidCmp17 to i64, !dbg !280
  %cusan_isInvalidShifted19 = shl i64 %cusan_isInvalidZExt18, 63, !dbg !280
  %cusan_newGEPInt20 = or i64 %cusan_gepPtrInt7, %cusan_isInvalidShifted19, !dbg !280
  %cusan_newGEP21 = inttoptr i64 %cusan_newGEPInt20 to ptr, !dbg !280
  %cusan_ptrInt53 = ptrtoint ptr %cusan_newGEP21 to i64, !dbg !280
  %cusan_isInvalidPtr54 = icmp uge i64 %cusan_ptrInt53, -9223372036854775808, !dbg !280
  %cusan_rawPtrInt55 = and i64 %cusan_ptrInt53, -1152640029630136321, !dbg !280
  %cusan_rawPtr56 = inttoptr i64 %cusan_rawPtrInt55 to ptr, !dbg !280
  %cusan_isLocalShifted57 = lshr i64 %cusan_ptrInt53, 48, !dbg !280
  %cusan_isLocal58 = and i64 %cusan_isLocalShifted57, 1, !dbg !280
  %cusan_dynOff59 = mul i64 %cusan_isLocal58, 8, !dbg !280
  %cusan_dynOff60 = add i64 %cusan_dynOff59, 41, !dbg !280
  %cusan_ptrEpoch61 = lshr i64 %cusan_ptrInt53, 54, !dbg !280
  %cusan_ptrEpochCast62 = trunc i64 %cusan_ptrEpoch61 to i8, !dbg !280
  %cusan_isEpochInvalid63 = icmp ugt i8 %cusan_ptrEpochCast62, %cusan_epochRem, !dbg !280
  %cusan_isLocali164 = trunc i64 %cusan_isLocal58 to i1, !dbg !280
  %cusan_isEpochInvalidOrPtr65 = and i1 %cusan_isEpochInvalid63, %cusan_isLocali164, !dbg !280
  %cusan_tagPart66 = lshr i64 %cusan_ptrInt53, %cusan_dynOff60, !dbg !280
  %cusan_tag67 = and i64 %cusan_tagPart66, 63, !dbg !280
  %cusan_alignMask68 = shl i64 8, %cusan_tag67, !dbg !280
  %cusan_alignMask69 = sub i64 %cusan_alignMask68, 1, !dbg !280
  %cusan_alignMask70 = xor i64 %cusan_alignMask69, -1, !dbg !280
  %cusan_alignedPtrInt71 = and i64 %cusan_rawPtrInt55, %cusan_alignMask70, !dbg !280
  %cusan_alignedPtr72 = inttoptr i64 %cusan_alignedPtrInt71 to ptr, !dbg !280
  %cusan_exactSize73 = load i64, ptr %cusan_alignedPtr72, align 8, !dbg !280
  %cusan_bound74 = add i64 %cusan_rawPtrInt55, 4, !dbg !280
  %cusan_sizeBound75 = add i64 %cusan_alignedPtrInt71, %cusan_exactSize73, !dbg !280
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound74, %cusan_sizeBound75, !dbg !280
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt55, %cusan_alignedPtrInt71, !dbg !280
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !280
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !280
  %cusan_isInvalidFinal80 = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr54, !dbg !280
  %cusan_isInvalidOrEpoch81 = or i1 %cusan_isInvalidFinal80, %cusan_isEpochInvalidOrPtr65, !dbg !280
  br i1 %cusan_isInvalidOrEpoch81, label %cusan_warn82, label %mem.cont83, !dbg !280, !prof !19

mem.cont83:                                       ; preds = %cusan_warn82, %155
  store float %157, ptr %cusan_rawPtr56, align 4, !dbg !280, !tbaa !35, !cusan_instrumented !14
  ret void, !dbg !281

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont114
  %159 = phi i32 [ %171, %mem.cont114 ], [ %31, %.preheader.preheader ]
  %160 = phi float [ %170, %mem.cont114 ], [ 0.000000e+00, %.preheader.preheader ]
  %161 = mul nsw i32 %159, %5, !dbg !282
  %162 = add i32 %161, %25, !dbg !283
  %163 = mul i32 %162, %6, !dbg !283
  %164 = add nsw i32 %163, %27, !dbg !284
  %165 = sext i32 %164 to i64, !dbg !285
  %166 = getelementptr inbounds float, ptr %0, i64 %165, !dbg !285
  %cusan_origPtrInt22 = ptrtoint ptr %0 to i64, !dbg !285
  %cusan_gepPtrInt23 = ptrtoint ptr %166 to i64, !dbg !285
  %cusan_isLocalShifted24 = lshr i64 %cusan_origPtrInt22, 48, !dbg !285
  %cusan_isLocal25 = and i64 %cusan_isLocalShifted24, 1, !dbg !285
  %cusan_dynOff26 = mul i64 %cusan_isLocal25, 8, !dbg !285
  %cusan_dynOff27 = add i64 %cusan_dynOff26, 41, !dbg !285
  %cusan_tagPart28 = lshr i64 %cusan_origPtrInt22, %cusan_dynOff27, !dbg !285
  %cusan_tag29 = and i64 %cusan_tagPart28, 63, !dbg !285
  %cusan_shiftBaseSize30 = add i64 %cusan_tag29, 3, !dbg !285
  %cusan_leastBits31 = xor i64 %cusan_origPtrInt22, %cusan_gepPtrInt23, !dbg !285
  %cusan_isInvalid32 = lshr i64 %cusan_leastBits31, %cusan_shiftBaseSize30, !dbg !285
  %cusan_isInvalidCmp33 = icmp ugt i64 %cusan_isInvalid32, 0, !dbg !285
  %cusan_isInvalidZExt34 = zext i1 %cusan_isInvalidCmp33 to i64, !dbg !285
  %cusan_isInvalidShifted35 = shl i64 %cusan_isInvalidZExt34, 63, !dbg !285
  %cusan_newGEPInt36 = or i64 %cusan_gepPtrInt23, %cusan_isInvalidShifted35, !dbg !285
  %cusan_newGEP37 = inttoptr i64 %cusan_newGEPInt36 to ptr, !dbg !285
  %cusan_ptrInt84 = ptrtoint ptr %cusan_newGEP37 to i64, !dbg !285
  %cusan_isInvalidPtr85 = icmp uge i64 %cusan_ptrInt84, -9223372036854775808, !dbg !285
  %cusan_rawPtrInt86 = and i64 %cusan_ptrInt84, -1152640029630136321, !dbg !285
  %cusan_rawPtr87 = inttoptr i64 %cusan_rawPtrInt86 to ptr, !dbg !285
  %cusan_isLocalShifted88 = lshr i64 %cusan_ptrInt84, 48, !dbg !285
  %cusan_isLocal89 = and i64 %cusan_isLocalShifted88, 1, !dbg !285
  %cusan_dynOff90 = mul i64 %cusan_isLocal89, 8, !dbg !285
  %cusan_dynOff91 = add i64 %cusan_dynOff90, 41, !dbg !285
  %cusan_ptrEpoch92 = lshr i64 %cusan_ptrInt84, 54, !dbg !285
  %cusan_ptrEpochCast93 = trunc i64 %cusan_ptrEpoch92 to i8, !dbg !285
  %cusan_isEpochInvalid94 = icmp ugt i8 %cusan_ptrEpochCast93, %cusan_epochRem, !dbg !285
  %cusan_isLocali195 = trunc i64 %cusan_isLocal89 to i1, !dbg !285
  %cusan_isEpochInvalidOrPtr96 = and i1 %cusan_isEpochInvalid94, %cusan_isLocali195, !dbg !285
  %cusan_tagPart97 = lshr i64 %cusan_ptrInt84, %cusan_dynOff91, !dbg !285
  %cusan_tag98 = and i64 %cusan_tagPart97, 63, !dbg !285
  %cusan_alignMask99 = shl i64 8, %cusan_tag98, !dbg !285
  %cusan_alignMask100 = sub i64 %cusan_alignMask99, 1, !dbg !285
  %cusan_alignMask101 = xor i64 %cusan_alignMask100, -1, !dbg !285
  %cusan_alignedPtrInt102 = and i64 %cusan_rawPtrInt86, %cusan_alignMask101, !dbg !285
  %cusan_alignedPtr103 = inttoptr i64 %cusan_alignedPtrInt102 to ptr, !dbg !285
  %cusan_exactSize104 = load i64, ptr %cusan_alignedPtr103, align 8, !dbg !285
  %cusan_bound105 = add i64 %cusan_rawPtrInt86, 4, !dbg !285
  %cusan_sizeBound106 = add i64 %cusan_alignedPtrInt102, %cusan_exactSize104, !dbg !285
  %cusan_isInvalid107 = icmp ugt i64 %cusan_bound105, %cusan_sizeBound106, !dbg !285
  %cusan_accessOff108 = sub i64 %cusan_rawPtrInt86, %cusan_alignedPtrInt102, !dbg !285
  %cusan_isInvalidLeft109 = icmp slt i64 %cusan_accessOff108, 8, !dbg !285
  %cusan_isInvalid110 = or i1 %cusan_isInvalid107, %cusan_isInvalidLeft109, !dbg !285
  %cusan_isInvalidFinal111 = or i1 %cusan_isInvalid110, %cusan_isInvalidPtr85, !dbg !285
  %cusan_isInvalidOrEpoch112 = or i1 %cusan_isInvalidFinal111, %cusan_isEpochInvalidOrPtr96, !dbg !285
  br i1 %cusan_isInvalidOrEpoch112, label %cusan_warn113, label %mem.cont114, !dbg !285, !prof !19

mem.cont114:                                      ; preds = %cusan_warn113, %.preheader
  %167 = load float, ptr %cusan_rawPtr87, align 4, !dbg !285, !tbaa !35, !cusan_instrumented !14
  %168 = tail call float @llvm.nvvm.mul.rn.f(float %167, float %167) #7, !dbg !286
  %169 = tail call float @llvm.nvvm.mul.rn.f(float 1.000000e+00, float %168) #7, !dbg !286
  %170 = fadd contract float %160, %169, !dbg !289
  %171 = add nuw nsw i32 %159, 1, !dbg !290
  %172 = icmp eq i32 %171, %32, !dbg !264
  br i1 %172, label %.loopexit.loopexit, label %.preheader, !dbg !265, !llvm.loop !291

cusan_warn:                                       ; preds = %9
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !251, !cusan_instrumented !14
  br label %mem.cont, !dbg !251

cusan_warn51:                                     ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !270, !cusan_instrumented !14
  br label %mem.cont52, !dbg !270

cusan_warn82:                                     ; preds = %155
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !280, !cusan_instrumented !14
  br label %mem.cont83, !dbg !280

cusan_warn113:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !285, !cusan_instrumented !14
  br label %mem.cont114, !dbg !285
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z14executeFCLayerPfS_S_S_iibb(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i1 noundef zeroext %6, i1 noundef zeroext %7) local_unnamed_addr #0 !dbg !293 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !294
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !294
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !294
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !294
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !294
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !294
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !294
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !294
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !294
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !294
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !294
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !294
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !294
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !294
  %9 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !294
  %10 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !294
  %11 = add i32 %10, %9, !dbg !294
  %12 = add i32 %cusan_tid_x, %11, !dbg !294
  %13 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !294
  %14 = mul i32 %cusan_blk_z, %13, !dbg !294
  %15 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !294
  %16 = add i32 %15, %14, !dbg !294
  %17 = add i32 %cusan_blk_x, %16, !dbg !294
  %18 = mul i32 %17, %blockSize, !dbg !294
  %19 = add i32 %12, %18, !dbg !294
  %cusan_epochIdx = urem i32 %19, 524288, !dbg !294
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !294
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !294
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !294
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !294
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !294
  %20 = add i64 %cusan_lowerV, 1, !dbg !294
  %cusan_isInvalidRight = icmp ugt i64 %20, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !294
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !294
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !294
  %cusan_isInvalid50 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !294
  br i1 %cusan_isInvalid50, label %cusan_warn, label %mem.cont, !dbg !294, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %8
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !294
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !294
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !294
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !294
  %22 = mul nsw i32 %5, %21, !dbg !296
  %23 = icmp sgt i32 %5, 0, !dbg !297
  br i1 %23, label %.preheader.preheader, label %.loopexit, !dbg !298

.preheader.preheader:                             ; preds = %mem.cont
  br label %.preheader, !dbg !298

.loopexit.loopexit:                               ; preds = %mem.cont157
  br label %.loopexit, !dbg !299

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont
  %24 = phi float [ 0.000000e+00, %mem.cont ], [ %43, %.loopexit.loopexit ], !dbg !300
  %25 = zext nneg i32 %21 to i64, !dbg !299
  %26 = getelementptr inbounds nuw float, ptr %0, i64 %25, !dbg !299
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !299
  %cusan_gepPtrInt = ptrtoint ptr %26 to i64, !dbg !299
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !299
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !299
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !299
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !299
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !299
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !299
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !299
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !299
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !299
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !299
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !299
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !299
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !299
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !299
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !299
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !299
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !299
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !299
  %cusan_isLocalShifted51 = lshr i64 %cusan_ptrInt, 48, !dbg !299
  %cusan_isLocal52 = and i64 %cusan_isLocalShifted51, 1, !dbg !299
  %cusan_dynOff53 = mul i64 %cusan_isLocal52, 8, !dbg !299
  %cusan_dynOff54 = add i64 %cusan_dynOff53, 41, !dbg !299
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !299
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !299
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !299
  %cusan_isLocali1 = trunc i64 %cusan_isLocal52 to i1, !dbg !299
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !299
  %cusan_tagPart55 = lshr i64 %cusan_ptrInt, %cusan_dynOff54, !dbg !299
  %cusan_tag56 = and i64 %cusan_tagPart55, 63, !dbg !299
  %cusan_alignMask = shl i64 8, %cusan_tag56, !dbg !299
  %cusan_alignMask57 = sub i64 %cusan_alignMask, 1, !dbg !299
  %cusan_alignMask58 = xor i64 %cusan_alignMask57, -1, !dbg !299
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask58, !dbg !299
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !299
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !299
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !299
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !299
  %cusan_isInvalid59 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !299
  %cusan_accessOff60 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !299
  %cusan_isInvalidLeft61 = icmp slt i64 %cusan_accessOff60, 8, !dbg !299
  %cusan_isInvalid62 = or i1 %cusan_isInvalid59, %cusan_isInvalidLeft61, !dbg !299
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid62, %cusan_isInvalidPtr, !dbg !299
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !299
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn63, label %mem.cont64, !dbg !299, !prof !19

mem.cont64:                                       ; preds = %cusan_warn63, %.loopexit
  %27 = load float, ptr %cusan_rawPtr, align 4, !dbg !299, !tbaa !35, !cusan_instrumented !14
  %28 = fadd contract float %24, %27, !dbg !301
  %29 = fcmp contract olt float %28, 0.000000e+00
  %30 = select i1 %6, i1 %29, i1 false, !dbg !302
  %31 = select i1 %30, float 0.000000e+00, float %28, !dbg !302
  %32 = getelementptr inbounds nuw float, ptr %3, i64 %25, !dbg !303
  %cusan_origPtrInt2 = ptrtoint ptr %3 to i64, !dbg !304
  %cusan_gepPtrInt3 = ptrtoint ptr %32 to i64, !dbg !304
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !304
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !304
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !304
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !304
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !304
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !304
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !304
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !304
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !304
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !304
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !304
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !304
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !304
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !304
  %cusan_ptrInt65 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !304
  %cusan_isInvalidPtr66 = icmp uge i64 %cusan_ptrInt65, -9223372036854775808, !dbg !304
  %cusan_rawPtrInt67 = and i64 %cusan_ptrInt65, -1152640029630136321, !dbg !304
  %cusan_rawPtr68 = inttoptr i64 %cusan_rawPtrInt67 to ptr, !dbg !304
  %cusan_isLocalShifted69 = lshr i64 %cusan_ptrInt65, 48, !dbg !304
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !304
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !304
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !304
  %cusan_ptrEpoch73 = lshr i64 %cusan_ptrInt65, 54, !dbg !304
  %cusan_ptrEpochCast74 = trunc i64 %cusan_ptrEpoch73 to i8, !dbg !304
  %cusan_isEpochInvalid75 = icmp ugt i8 %cusan_ptrEpochCast74, %cusan_epochRem, !dbg !304
  %cusan_isLocali176 = trunc i64 %cusan_isLocal70 to i1, !dbg !304
  %cusan_isEpochInvalidOrPtr77 = and i1 %cusan_isEpochInvalid75, %cusan_isLocali176, !dbg !304
  %cusan_tagPart78 = lshr i64 %cusan_ptrInt65, %cusan_dynOff72, !dbg !304
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !304
  %cusan_alignMask80 = shl i64 8, %cusan_tag79, !dbg !304
  %cusan_alignMask81 = sub i64 %cusan_alignMask80, 1, !dbg !304
  %cusan_alignMask82 = xor i64 %cusan_alignMask81, -1, !dbg !304
  %cusan_alignedPtrInt83 = and i64 %cusan_rawPtrInt67, %cusan_alignMask82, !dbg !304
  %cusan_alignedPtr84 = inttoptr i64 %cusan_alignedPtrInt83 to ptr, !dbg !304
  %cusan_exactSize85 = load i64, ptr %cusan_alignedPtr84, align 8, !dbg !304
  %cusan_bound86 = add i64 %cusan_rawPtrInt67, 4, !dbg !304
  %cusan_sizeBound87 = add i64 %cusan_alignedPtrInt83, %cusan_exactSize85, !dbg !304
  %cusan_isInvalid88 = icmp ugt i64 %cusan_bound86, %cusan_sizeBound87, !dbg !304
  %cusan_accessOff89 = sub i64 %cusan_rawPtrInt67, %cusan_alignedPtrInt83, !dbg !304
  %cusan_isInvalidLeft90 = icmp slt i64 %cusan_accessOff89, 8, !dbg !304
  %cusan_isInvalid91 = or i1 %cusan_isInvalid88, %cusan_isInvalidLeft90, !dbg !304
  %cusan_isInvalidFinal92 = or i1 %cusan_isInvalid91, %cusan_isInvalidPtr66, !dbg !304
  %cusan_isInvalidOrEpoch93 = or i1 %cusan_isInvalidFinal92, %cusan_isEpochInvalidOrPtr77, !dbg !304
  br i1 %cusan_isInvalidOrEpoch93, label %cusan_warn94, label %mem.cont95, !dbg !304, !prof !19

mem.cont95:                                       ; preds = %cusan_warn94, %mem.cont64
  store float %31, ptr %cusan_rawPtr68, align 4, !dbg !304, !tbaa !35, !cusan_instrumented !14
  ret void, !dbg !305

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont157
  %33 = phi i32 [ %44, %mem.cont157 ], [ 0, %.preheader.preheader ]
  %34 = phi float [ %43, %mem.cont157 ], [ 0.000000e+00, %.preheader.preheader ]
  %35 = zext nneg i32 %33 to i64, !dbg !306
  %36 = getelementptr inbounds nuw float, ptr %1, i64 %35, !dbg !306
  %cusan_origPtrInt18 = ptrtoint ptr %1 to i64, !dbg !306
  %cusan_gepPtrInt19 = ptrtoint ptr %36 to i64, !dbg !306
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !306
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !306
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !306
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !306
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !306
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !306
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !306
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !306
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !306
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !306
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !306
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !306
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !306
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !306
  %cusan_ptrInt96 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !306
  %cusan_isInvalidPtr97 = icmp uge i64 %cusan_ptrInt96, -9223372036854775808, !dbg !306
  %cusan_rawPtrInt98 = and i64 %cusan_ptrInt96, -1152640029630136321, !dbg !306
  %cusan_rawPtr99 = inttoptr i64 %cusan_rawPtrInt98 to ptr, !dbg !306
  %cusan_isLocalShifted100 = lshr i64 %cusan_ptrInt96, 48, !dbg !306
  %cusan_isLocal101 = and i64 %cusan_isLocalShifted100, 1, !dbg !306
  %cusan_dynOff102 = mul i64 %cusan_isLocal101, 8, !dbg !306
  %cusan_dynOff103 = add i64 %cusan_dynOff102, 41, !dbg !306
  %cusan_ptrEpoch104 = lshr i64 %cusan_ptrInt96, 54, !dbg !306
  %cusan_ptrEpochCast105 = trunc i64 %cusan_ptrEpoch104 to i8, !dbg !306
  %cusan_isEpochInvalid106 = icmp ugt i8 %cusan_ptrEpochCast105, %cusan_epochRem, !dbg !306
  %cusan_isLocali1107 = trunc i64 %cusan_isLocal101 to i1, !dbg !306
  %cusan_isEpochInvalidOrPtr108 = and i1 %cusan_isEpochInvalid106, %cusan_isLocali1107, !dbg !306
  %cusan_tagPart109 = lshr i64 %cusan_ptrInt96, %cusan_dynOff103, !dbg !306
  %cusan_tag110 = and i64 %cusan_tagPart109, 63, !dbg !306
  %cusan_alignMask111 = shl i64 8, %cusan_tag110, !dbg !306
  %cusan_alignMask112 = sub i64 %cusan_alignMask111, 1, !dbg !306
  %cusan_alignMask113 = xor i64 %cusan_alignMask112, -1, !dbg !306
  %cusan_alignedPtrInt114 = and i64 %cusan_rawPtrInt98, %cusan_alignMask113, !dbg !306
  %cusan_alignedPtr115 = inttoptr i64 %cusan_alignedPtrInt114 to ptr, !dbg !306
  %cusan_exactSize116 = load i64, ptr %cusan_alignedPtr115, align 8, !dbg !306
  %cusan_bound117 = add i64 %cusan_rawPtrInt98, 4, !dbg !306
  %cusan_sizeBound118 = add i64 %cusan_alignedPtrInt114, %cusan_exactSize116, !dbg !306
  %cusan_isInvalid119 = icmp ugt i64 %cusan_bound117, %cusan_sizeBound118, !dbg !306
  %cusan_accessOff120 = sub i64 %cusan_rawPtrInt98, %cusan_alignedPtrInt114, !dbg !306
  %cusan_isInvalidLeft121 = icmp slt i64 %cusan_accessOff120, 8, !dbg !306
  %cusan_isInvalid122 = or i1 %cusan_isInvalid119, %cusan_isInvalidLeft121, !dbg !306
  %cusan_isInvalidFinal123 = or i1 %cusan_isInvalid122, %cusan_isInvalidPtr97, !dbg !306
  %cusan_isInvalidOrEpoch124 = or i1 %cusan_isInvalidFinal123, %cusan_isEpochInvalidOrPtr108, !dbg !306
  br i1 %cusan_isInvalidOrEpoch124, label %cusan_warn125, label %mem.cont126, !dbg !306, !prof !19

mem.cont126:                                      ; preds = %cusan_warn125, %.preheader
  %37 = load float, ptr %cusan_rawPtr99, align 4, !dbg !306, !tbaa !35, !cusan_instrumented !14
  %38 = add nuw nsw i32 %33, %22, !dbg !307
  %39 = zext nneg i32 %38 to i64, !dbg !308
  %40 = getelementptr inbounds nuw float, ptr %2, i64 %39, !dbg !308
  %cusan_origPtrInt34 = ptrtoint ptr %2 to i64, !dbg !308
  %cusan_gepPtrInt35 = ptrtoint ptr %40 to i64, !dbg !308
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !308
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !308
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !308
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !308
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !308
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !308
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !308
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !308
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !308
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !308
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !308
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !308
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !308
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !308
  %cusan_ptrInt127 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !308
  %cusan_isInvalidPtr128 = icmp uge i64 %cusan_ptrInt127, -9223372036854775808, !dbg !308
  %cusan_rawPtrInt129 = and i64 %cusan_ptrInt127, -1152640029630136321, !dbg !308
  %cusan_rawPtr130 = inttoptr i64 %cusan_rawPtrInt129 to ptr, !dbg !308
  %cusan_isLocalShifted131 = lshr i64 %cusan_ptrInt127, 48, !dbg !308
  %cusan_isLocal132 = and i64 %cusan_isLocalShifted131, 1, !dbg !308
  %cusan_dynOff133 = mul i64 %cusan_isLocal132, 8, !dbg !308
  %cusan_dynOff134 = add i64 %cusan_dynOff133, 41, !dbg !308
  %cusan_ptrEpoch135 = lshr i64 %cusan_ptrInt127, 54, !dbg !308
  %cusan_ptrEpochCast136 = trunc i64 %cusan_ptrEpoch135 to i8, !dbg !308
  %cusan_isEpochInvalid137 = icmp ugt i8 %cusan_ptrEpochCast136, %cusan_epochRem, !dbg !308
  %cusan_isLocali1138 = trunc i64 %cusan_isLocal132 to i1, !dbg !308
  %cusan_isEpochInvalidOrPtr139 = and i1 %cusan_isEpochInvalid137, %cusan_isLocali1138, !dbg !308
  %cusan_tagPart140 = lshr i64 %cusan_ptrInt127, %cusan_dynOff134, !dbg !308
  %cusan_tag141 = and i64 %cusan_tagPart140, 63, !dbg !308
  %cusan_alignMask142 = shl i64 8, %cusan_tag141, !dbg !308
  %cusan_alignMask143 = sub i64 %cusan_alignMask142, 1, !dbg !308
  %cusan_alignMask144 = xor i64 %cusan_alignMask143, -1, !dbg !308
  %cusan_alignedPtrInt145 = and i64 %cusan_rawPtrInt129, %cusan_alignMask144, !dbg !308
  %cusan_alignedPtr146 = inttoptr i64 %cusan_alignedPtrInt145 to ptr, !dbg !308
  %cusan_exactSize147 = load i64, ptr %cusan_alignedPtr146, align 8, !dbg !308
  %cusan_bound148 = add i64 %cusan_rawPtrInt129, 4, !dbg !308
  %cusan_sizeBound149 = add i64 %cusan_alignedPtrInt145, %cusan_exactSize147, !dbg !308
  %cusan_isInvalid150 = icmp ugt i64 %cusan_bound148, %cusan_sizeBound149, !dbg !308
  %cusan_accessOff151 = sub i64 %cusan_rawPtrInt129, %cusan_alignedPtrInt145, !dbg !308
  %cusan_isInvalidLeft152 = icmp slt i64 %cusan_accessOff151, 8, !dbg !308
  %cusan_isInvalid153 = or i1 %cusan_isInvalid150, %cusan_isInvalidLeft152, !dbg !308
  %cusan_isInvalidFinal154 = or i1 %cusan_isInvalid153, %cusan_isInvalidPtr128, !dbg !308
  %cusan_isInvalidOrEpoch155 = or i1 %cusan_isInvalidFinal154, %cusan_isEpochInvalidOrPtr139, !dbg !308
  br i1 %cusan_isInvalidOrEpoch155, label %cusan_warn156, label %mem.cont157, !dbg !308, !prof !19

mem.cont157:                                      ; preds = %cusan_warn156, %mem.cont126
  %41 = load float, ptr %cusan_rawPtr130, align 4, !dbg !308, !tbaa !35, !cusan_instrumented !14
  %42 = fmul contract float %37, %41, !dbg !309
  %43 = fadd contract float %34, %42, !dbg !310
  %44 = add nuw nsw i32 %33, 1, !dbg !311
  %45 = icmp eq i32 %44, %5, !dbg !297
  br i1 %45, label %.loopexit.loopexit, label %.preheader, !dbg !298, !llvm.loop !312

cusan_warn:                                       ; preds = %8
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !294, !cusan_instrumented !14
  br label %mem.cont, !dbg !294

cusan_warn63:                                     ; preds = %.loopexit
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !299, !cusan_instrumented !14
  br label %mem.cont64, !dbg !299

cusan_warn94:                                     ; preds = %mem.cont64
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !304, !cusan_instrumented !14
  br label %mem.cont95, !dbg !304

cusan_warn125:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !306, !cusan_instrumented !14
  br label %mem.cont126, !dbg !306

cusan_warn156:                                    ; preds = %mem.cont126
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !308, !cusan_instrumented !14
  br label %mem.cont157, !dbg !308
}

; Function Attrs: norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17executeThirdLayerPfS_S_(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #1 !dbg !314 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !315
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !315
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !315
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !315
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !315
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !315
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !315
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !315
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !315
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !315
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !315
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !315
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !315
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !315
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !315
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !315
  %6 = add i32 %5, %4, !dbg !315
  %7 = add i32 %cusan_tid_x, %6, !dbg !315
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !315
  %9 = mul i32 %cusan_blk_z, %8, !dbg !315
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !315
  %11 = add i32 %10, %9, !dbg !315
  %12 = add i32 %cusan_blk_x, %11, !dbg !315
  %13 = mul i32 %12, %blockSize, !dbg !315
  %14 = add i32 %7, %13, !dbg !315
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !315
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !315
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !315
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !315
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !315
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !315
  %15 = add i64 %cusan_lowerV, 1, !dbg !315
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !315
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !315
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !315
  %cusan_isInvalid50 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !315
  br i1 %cusan_isInvalid50, label %cusan_warn, label %mem.cont, !dbg !315, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !315
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !315
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !315
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !315
  %17 = mul nuw nsw i32 %16, 1251, !dbg !317
  %18 = zext nneg i32 %17 to i64, !dbg !318
  %19 = getelementptr inbounds nuw float, ptr %1, i64 %18, !dbg !318
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !318
  %cusan_gepPtrInt = ptrtoint ptr %19 to i64, !dbg !318
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !318
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !318
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !318
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !318
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !318
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !318
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !318
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !318
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !318
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !318
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !318
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !318
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !318
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !318
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !318
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !318
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !318
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !318
  %cusan_isLocalShifted51 = lshr i64 %cusan_ptrInt, 48, !dbg !318
  %cusan_isLocal52 = and i64 %cusan_isLocalShifted51, 1, !dbg !318
  %cusan_dynOff53 = mul i64 %cusan_isLocal52, 8, !dbg !318
  %cusan_dynOff54 = add i64 %cusan_dynOff53, 41, !dbg !318
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !318
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !318
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !318
  %cusan_isLocali1 = trunc i64 %cusan_isLocal52 to i1, !dbg !318
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !318
  %cusan_tagPart55 = lshr i64 %cusan_ptrInt, %cusan_dynOff54, !dbg !318
  %cusan_tag56 = and i64 %cusan_tagPart55, 63, !dbg !318
  %cusan_alignMask = shl i64 8, %cusan_tag56, !dbg !318
  %cusan_alignMask57 = sub i64 %cusan_alignMask, 1, !dbg !318
  %cusan_alignMask58 = xor i64 %cusan_alignMask57, -1, !dbg !318
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask58, !dbg !318
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !318
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !318
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !318
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !318
  %cusan_isInvalid59 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !318
  %cusan_accessOff60 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !318
  %cusan_isInvalidLeft61 = icmp slt i64 %cusan_accessOff60, 8, !dbg !318
  %cusan_isInvalid62 = or i1 %cusan_isInvalid59, %cusan_isInvalidLeft61, !dbg !318
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid62, %cusan_isInvalidPtr, !dbg !318
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !318
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn63, label %mem.cont64, !dbg !318, !prof !19

mem.cont64:                                       ; preds = %cusan_warn63, %mem.cont
  %20 = load float, ptr %cusan_rawPtr, align 4, !dbg !318, !tbaa !35, !cusan_instrumented !14
  %21 = fadd contract float %20, 0.000000e+00, !dbg !319
  %22 = add nuw nsw i32 %17, 1, !dbg !320
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y()
  %24 = mul nuw nsw i32 %23, 1250
  br label %57, !dbg !321

25:                                               ; preds = %mem.cont157
  %.lcssa = phi float [ %69, %mem.cont157 ], !dbg !322
  %26 = fpext contract float %.lcssa to double, !dbg !323
  %27 = fmul contract double %26, 0x3FE55555571F7693, !dbg !324
  %28 = fptrunc contract double %27 to float, !dbg !325
  %29 = tail call float @llvm.nvvm.fabs.f32(float %28), !dbg !326
  %30 = fmul float %29, 0x4007154760000000, !dbg !326
  %31 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %30) #7, !dbg !326
  %32 = fadd float %31, 1.000000e+00, !dbg !326
  %33 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %32) #6, !dbg !326, !srcloc !232
  %34 = tail call float @llvm.fma.f32(float %33, float -2.000000e+00, float 1.000000e+00), !dbg !326
  %35 = fcmp oge float %29, 0x4022059680000000, !dbg !326
  %36 = select i1 %35, float 1.000000e+00, float %34, !dbg !326
  %37 = bitcast float %36 to i32, !dbg !326
  %38 = bitcast float %28 to i32, !dbg !326
  %39 = and i32 %38, -2147483648, !dbg !326
  %40 = or i32 %39, %37, !dbg !326
  %41 = bitcast i32 %40 to float, !dbg !326
  %42 = fmul float %28, %28, !dbg !326
  %43 = tail call float @llvm.fma.f32(float %42, float 0x3F901E1040000000, float 0xBFAAC795C0000000), !dbg !326
  %44 = tail call float @llvm.fma.f32(float %43, float %42, float 0x3FC10B2820000000), !dbg !326
  %45 = tail call float @llvm.fma.f32(float %44, float %42, float 0xBFD5553DA0000000), !dbg !326
  %46 = tail call float @llvm.fma.f32(float %45, float %42, float 0.000000e+00), !dbg !326
  %47 = tail call float @llvm.fma.f32(float %46, float %28, float %28), !dbg !326
  %48 = fcmp oge float %29, 0x3FE3333340000000, !dbg !326
  %49 = select i1 %48, float %41, float %47, !dbg !326
  %50 = fpext contract float %49 to double, !dbg !329
  %51 = fmul contract double %50, 1.715900e+00, !dbg !330
  %52 = fptrunc contract double %51 to float, !dbg !331
  %53 = mul nuw nsw i32 %23, 100, !dbg !332
  %54 = add nuw i32 %53, %16, !dbg !333
  %55 = zext i32 %54 to i64, !dbg !334
  %56 = getelementptr inbounds nuw float, ptr %2, i64 %55, !dbg !334
  %cusan_origPtrInt2 = ptrtoint ptr %2 to i64, !dbg !335
  %cusan_gepPtrInt3 = ptrtoint ptr %56 to i64, !dbg !335
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !335
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !335
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !335
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !335
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !335
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !335
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !335
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !335
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !335
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !335
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !335
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !335
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !335
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !335
  %cusan_ptrInt65 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !335
  %cusan_isInvalidPtr66 = icmp uge i64 %cusan_ptrInt65, -9223372036854775808, !dbg !335
  %cusan_rawPtrInt67 = and i64 %cusan_ptrInt65, -1152640029630136321, !dbg !335
  %cusan_rawPtr68 = inttoptr i64 %cusan_rawPtrInt67 to ptr, !dbg !335
  %cusan_isLocalShifted69 = lshr i64 %cusan_ptrInt65, 48, !dbg !335
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !335
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !335
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !335
  %cusan_ptrEpoch73 = lshr i64 %cusan_ptrInt65, 54, !dbg !335
  %cusan_ptrEpochCast74 = trunc i64 %cusan_ptrEpoch73 to i8, !dbg !335
  %cusan_isEpochInvalid75 = icmp ugt i8 %cusan_ptrEpochCast74, %cusan_epochRem, !dbg !335
  %cusan_isLocali176 = trunc i64 %cusan_isLocal70 to i1, !dbg !335
  %cusan_isEpochInvalidOrPtr77 = and i1 %cusan_isEpochInvalid75, %cusan_isLocali176, !dbg !335
  %cusan_tagPart78 = lshr i64 %cusan_ptrInt65, %cusan_dynOff72, !dbg !335
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !335
  %cusan_alignMask80 = shl i64 8, %cusan_tag79, !dbg !335
  %cusan_alignMask81 = sub i64 %cusan_alignMask80, 1, !dbg !335
  %cusan_alignMask82 = xor i64 %cusan_alignMask81, -1, !dbg !335
  %cusan_alignedPtrInt83 = and i64 %cusan_rawPtrInt67, %cusan_alignMask82, !dbg !335
  %cusan_alignedPtr84 = inttoptr i64 %cusan_alignedPtrInt83 to ptr, !dbg !335
  %cusan_exactSize85 = load i64, ptr %cusan_alignedPtr84, align 8, !dbg !335
  %cusan_bound86 = add i64 %cusan_rawPtrInt67, 4, !dbg !335
  %cusan_sizeBound87 = add i64 %cusan_alignedPtrInt83, %cusan_exactSize85, !dbg !335
  %cusan_isInvalid88 = icmp ugt i64 %cusan_bound86, %cusan_sizeBound87, !dbg !335
  %cusan_accessOff89 = sub i64 %cusan_rawPtrInt67, %cusan_alignedPtrInt83, !dbg !335
  %cusan_isInvalidLeft90 = icmp slt i64 %cusan_accessOff89, 8, !dbg !335
  %cusan_isInvalid91 = or i1 %cusan_isInvalid88, %cusan_isInvalidLeft90, !dbg !335
  %cusan_isInvalidFinal92 = or i1 %cusan_isInvalid91, %cusan_isInvalidPtr66, !dbg !335
  %cusan_isInvalidOrEpoch93 = or i1 %cusan_isInvalidFinal92, %cusan_isEpochInvalidOrPtr77, !dbg !335
  br i1 %cusan_isInvalidOrEpoch93, label %cusan_warn94, label %mem.cont95, !dbg !335, !prof !19

mem.cont95:                                       ; preds = %cusan_warn94, %25
  store float %52, ptr %cusan_rawPtr68, align 4, !dbg !335, !tbaa !35, !cusan_instrumented !14
  ret void, !dbg !336

57:                                               ; preds = %mem.cont157, %mem.cont64
  %58 = phi i32 [ 0, %mem.cont64 ], [ %70, %mem.cont157 ]
  %59 = phi float [ %21, %mem.cont64 ], [ %69, %mem.cont157 ]
  %60 = add nuw nsw i32 %58, %24, !dbg !337
  %61 = zext nneg i32 %60 to i64, !dbg !338
  %62 = getelementptr inbounds nuw float, ptr %0, i64 %61, !dbg !338
  %cusan_origPtrInt18 = ptrtoint ptr %0 to i64, !dbg !338
  %cusan_gepPtrInt19 = ptrtoint ptr %62 to i64, !dbg !338
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !338
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !338
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !338
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !338
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !338
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !338
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !338
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !338
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !338
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !338
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !338
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !338
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !338
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !338
  %cusan_ptrInt96 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !338
  %cusan_isInvalidPtr97 = icmp uge i64 %cusan_ptrInt96, -9223372036854775808, !dbg !338
  %cusan_rawPtrInt98 = and i64 %cusan_ptrInt96, -1152640029630136321, !dbg !338
  %cusan_rawPtr99 = inttoptr i64 %cusan_rawPtrInt98 to ptr, !dbg !338
  %cusan_isLocalShifted100 = lshr i64 %cusan_ptrInt96, 48, !dbg !338
  %cusan_isLocal101 = and i64 %cusan_isLocalShifted100, 1, !dbg !338
  %cusan_dynOff102 = mul i64 %cusan_isLocal101, 8, !dbg !338
  %cusan_dynOff103 = add i64 %cusan_dynOff102, 41, !dbg !338
  %cusan_ptrEpoch104 = lshr i64 %cusan_ptrInt96, 54, !dbg !338
  %cusan_ptrEpochCast105 = trunc i64 %cusan_ptrEpoch104 to i8, !dbg !338
  %cusan_isEpochInvalid106 = icmp ugt i8 %cusan_ptrEpochCast105, %cusan_epochRem, !dbg !338
  %cusan_isLocali1107 = trunc i64 %cusan_isLocal101 to i1, !dbg !338
  %cusan_isEpochInvalidOrPtr108 = and i1 %cusan_isEpochInvalid106, %cusan_isLocali1107, !dbg !338
  %cusan_tagPart109 = lshr i64 %cusan_ptrInt96, %cusan_dynOff103, !dbg !338
  %cusan_tag110 = and i64 %cusan_tagPart109, 63, !dbg !338
  %cusan_alignMask111 = shl i64 8, %cusan_tag110, !dbg !338
  %cusan_alignMask112 = sub i64 %cusan_alignMask111, 1, !dbg !338
  %cusan_alignMask113 = xor i64 %cusan_alignMask112, -1, !dbg !338
  %cusan_alignedPtrInt114 = and i64 %cusan_rawPtrInt98, %cusan_alignMask113, !dbg !338
  %cusan_alignedPtr115 = inttoptr i64 %cusan_alignedPtrInt114 to ptr, !dbg !338
  %cusan_exactSize116 = load i64, ptr %cusan_alignedPtr115, align 8, !dbg !338
  %cusan_bound117 = add i64 %cusan_rawPtrInt98, 4, !dbg !338
  %cusan_sizeBound118 = add i64 %cusan_alignedPtrInt114, %cusan_exactSize116, !dbg !338
  %cusan_isInvalid119 = icmp ugt i64 %cusan_bound117, %cusan_sizeBound118, !dbg !338
  %cusan_accessOff120 = sub i64 %cusan_rawPtrInt98, %cusan_alignedPtrInt114, !dbg !338
  %cusan_isInvalidLeft121 = icmp slt i64 %cusan_accessOff120, 8, !dbg !338
  %cusan_isInvalid122 = or i1 %cusan_isInvalid119, %cusan_isInvalidLeft121, !dbg !338
  %cusan_isInvalidFinal123 = or i1 %cusan_isInvalid122, %cusan_isInvalidPtr97, !dbg !338
  %cusan_isInvalidOrEpoch124 = or i1 %cusan_isInvalidFinal123, %cusan_isEpochInvalidOrPtr108, !dbg !338
  br i1 %cusan_isInvalidOrEpoch124, label %cusan_warn125, label %mem.cont126, !dbg !338, !prof !19

mem.cont126:                                      ; preds = %cusan_warn125, %57
  %63 = load float, ptr %cusan_rawPtr99, align 4, !dbg !338, !tbaa !35, !cusan_instrumented !14
  %64 = add nuw nsw i32 %22, %58, !dbg !339
  %65 = zext nneg i32 %64 to i64, !dbg !340
  %66 = getelementptr inbounds nuw float, ptr %1, i64 %65, !dbg !340
  %cusan_origPtrInt34 = ptrtoint ptr %1 to i64, !dbg !340
  %cusan_gepPtrInt35 = ptrtoint ptr %66 to i64, !dbg !340
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !340
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !340
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !340
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !340
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !340
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !340
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !340
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !340
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !340
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !340
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !340
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !340
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !340
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !340
  %cusan_ptrInt127 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !340
  %cusan_isInvalidPtr128 = icmp uge i64 %cusan_ptrInt127, -9223372036854775808, !dbg !340
  %cusan_rawPtrInt129 = and i64 %cusan_ptrInt127, -1152640029630136321, !dbg !340
  %cusan_rawPtr130 = inttoptr i64 %cusan_rawPtrInt129 to ptr, !dbg !340
  %cusan_isLocalShifted131 = lshr i64 %cusan_ptrInt127, 48, !dbg !340
  %cusan_isLocal132 = and i64 %cusan_isLocalShifted131, 1, !dbg !340
  %cusan_dynOff133 = mul i64 %cusan_isLocal132, 8, !dbg !340
  %cusan_dynOff134 = add i64 %cusan_dynOff133, 41, !dbg !340
  %cusan_ptrEpoch135 = lshr i64 %cusan_ptrInt127, 54, !dbg !340
  %cusan_ptrEpochCast136 = trunc i64 %cusan_ptrEpoch135 to i8, !dbg !340
  %cusan_isEpochInvalid137 = icmp ugt i8 %cusan_ptrEpochCast136, %cusan_epochRem, !dbg !340
  %cusan_isLocali1138 = trunc i64 %cusan_isLocal132 to i1, !dbg !340
  %cusan_isEpochInvalidOrPtr139 = and i1 %cusan_isEpochInvalid137, %cusan_isLocali1138, !dbg !340
  %cusan_tagPart140 = lshr i64 %cusan_ptrInt127, %cusan_dynOff134, !dbg !340
  %cusan_tag141 = and i64 %cusan_tagPart140, 63, !dbg !340
  %cusan_alignMask142 = shl i64 8, %cusan_tag141, !dbg !340
  %cusan_alignMask143 = sub i64 %cusan_alignMask142, 1, !dbg !340
  %cusan_alignMask144 = xor i64 %cusan_alignMask143, -1, !dbg !340
  %cusan_alignedPtrInt145 = and i64 %cusan_rawPtrInt129, %cusan_alignMask144, !dbg !340
  %cusan_alignedPtr146 = inttoptr i64 %cusan_alignedPtrInt145 to ptr, !dbg !340
  %cusan_exactSize147 = load i64, ptr %cusan_alignedPtr146, align 8, !dbg !340
  %cusan_bound148 = add i64 %cusan_rawPtrInt129, 4, !dbg !340
  %cusan_sizeBound149 = add i64 %cusan_alignedPtrInt145, %cusan_exactSize147, !dbg !340
  %cusan_isInvalid150 = icmp ugt i64 %cusan_bound148, %cusan_sizeBound149, !dbg !340
  %cusan_accessOff151 = sub i64 %cusan_rawPtrInt129, %cusan_alignedPtrInt145, !dbg !340
  %cusan_isInvalidLeft152 = icmp slt i64 %cusan_accessOff151, 8, !dbg !340
  %cusan_isInvalid153 = or i1 %cusan_isInvalid150, %cusan_isInvalidLeft152, !dbg !340
  %cusan_isInvalidFinal154 = or i1 %cusan_isInvalid153, %cusan_isInvalidPtr128, !dbg !340
  %cusan_isInvalidOrEpoch155 = or i1 %cusan_isInvalidFinal154, %cusan_isEpochInvalidOrPtr139, !dbg !340
  br i1 %cusan_isInvalidOrEpoch155, label %cusan_warn156, label %mem.cont157, !dbg !340, !prof !19

mem.cont157:                                      ; preds = %cusan_warn156, %mem.cont126
  %67 = load float, ptr %cusan_rawPtr130, align 4, !dbg !340, !tbaa !35, !cusan_instrumented !14
  %68 = fmul contract float %63, %67, !dbg !341
  %69 = fadd contract float %59, %68, !dbg !322
  %70 = add nuw nsw i32 %58, 1, !dbg !342
  %71 = icmp eq i32 %70, 1250, !dbg !343
  br i1 %71, label %25, label %57, !dbg !321, !llvm.loop !344

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !315, !cusan_instrumented !14
  br label %mem.cont, !dbg !315

cusan_warn63:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !318, !cusan_instrumented !14
  br label %mem.cont64, !dbg !318

cusan_warn94:                                     ; preds = %25
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !335, !cusan_instrumented !14
  br label %mem.cont95, !dbg !335

cusan_warn125:                                    ; preds = %57
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !338, !cusan_instrumented !14
  br label %mem.cont126, !dbg !338

cusan_warn156:                                    ; preds = %mem.cont126
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !340, !cusan_instrumented !14
  br label %mem.cont157, !dbg !340
}

; Function Attrs: norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18executeFourthLayerPfS_S_(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #1 !dbg !346 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !347
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !347
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !347
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !347
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !347
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !347
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !347
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !347
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !347
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !347
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !347
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !347
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !347
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !347
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !347
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !347
  %6 = add i32 %5, %4, !dbg !347
  %7 = add i32 %cusan_tid_x, %6, !dbg !347
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !347
  %9 = mul i32 %cusan_blk_z, %8, !dbg !347
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !347
  %11 = add i32 %10, %9, !dbg !347
  %12 = add i32 %cusan_blk_x, %11, !dbg !347
  %13 = mul i32 %12, %blockSize, !dbg !347
  %14 = add i32 %7, %13, !dbg !347
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !347
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !347
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !347
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !347
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !347
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !347
  %15 = add i64 %cusan_lowerV, 1, !dbg !347
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !347
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !347
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !347
  %cusan_isInvalid50 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !347
  br i1 %cusan_isInvalid50, label %cusan_warn, label %mem.cont, !dbg !347, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !347
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !347
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !347
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !347
  %17 = mul nuw nsw i32 %16, 101, !dbg !349
  %18 = zext nneg i32 %17 to i64, !dbg !350
  %19 = getelementptr inbounds nuw float, ptr %1, i64 %18, !dbg !350
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !350
  %cusan_gepPtrInt = ptrtoint ptr %19 to i64, !dbg !350
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !350
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !350
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !350
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !350
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !350
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !350
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !350
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !350
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !350
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !350
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !350
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !350
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !350
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !350
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !350
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !350
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !350
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !350
  %cusan_isLocalShifted51 = lshr i64 %cusan_ptrInt, 48, !dbg !350
  %cusan_isLocal52 = and i64 %cusan_isLocalShifted51, 1, !dbg !350
  %cusan_dynOff53 = mul i64 %cusan_isLocal52, 8, !dbg !350
  %cusan_dynOff54 = add i64 %cusan_dynOff53, 41, !dbg !350
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !350
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !350
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !350
  %cusan_isLocali1 = trunc i64 %cusan_isLocal52 to i1, !dbg !350
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !350
  %cusan_tagPart55 = lshr i64 %cusan_ptrInt, %cusan_dynOff54, !dbg !350
  %cusan_tag56 = and i64 %cusan_tagPart55, 63, !dbg !350
  %cusan_alignMask = shl i64 8, %cusan_tag56, !dbg !350
  %cusan_alignMask57 = sub i64 %cusan_alignMask, 1, !dbg !350
  %cusan_alignMask58 = xor i64 %cusan_alignMask57, -1, !dbg !350
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask58, !dbg !350
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !350
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !350
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !350
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !350
  %cusan_isInvalid59 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !350
  %cusan_accessOff60 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !350
  %cusan_isInvalidLeft61 = icmp slt i64 %cusan_accessOff60, 8, !dbg !350
  %cusan_isInvalid62 = or i1 %cusan_isInvalid59, %cusan_isInvalidLeft61, !dbg !350
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid62, %cusan_isInvalidPtr, !dbg !350
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !350
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn63, label %mem.cont64, !dbg !350, !prof !19

mem.cont64:                                       ; preds = %cusan_warn63, %mem.cont
  %20 = load float, ptr %cusan_rawPtr, align 4, !dbg !350, !tbaa !35, !cusan_instrumented !14
  %21 = fadd contract float %20, 0.000000e+00, !dbg !351
  %22 = add nuw nsw i32 %17, 1, !dbg !352
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y()
  %24 = mul nuw nsw i32 %23, 100
  br label %57, !dbg !353

25:                                               ; preds = %mem.cont157
  %.lcssa = phi float [ %69, %mem.cont157 ], !dbg !354
  %26 = fpext contract float %.lcssa to double, !dbg !355
  %27 = fmul contract double %26, 0x3FE55555571F7693, !dbg !356
  %28 = fptrunc contract double %27 to float, !dbg !357
  %29 = tail call float @llvm.nvvm.fabs.f32(float %28), !dbg !358
  %30 = fmul float %29, 0x4007154760000000, !dbg !358
  %31 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %30) #7, !dbg !358
  %32 = fadd float %31, 1.000000e+00, !dbg !358
  %33 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %32) #6, !dbg !358, !srcloc !232
  %34 = tail call float @llvm.fma.f32(float %33, float -2.000000e+00, float 1.000000e+00), !dbg !358
  %35 = fcmp oge float %29, 0x4022059680000000, !dbg !358
  %36 = select i1 %35, float 1.000000e+00, float %34, !dbg !358
  %37 = bitcast float %36 to i32, !dbg !358
  %38 = bitcast float %28 to i32, !dbg !358
  %39 = and i32 %38, -2147483648, !dbg !358
  %40 = or i32 %39, %37, !dbg !358
  %41 = bitcast i32 %40 to float, !dbg !358
  %42 = fmul float %28, %28, !dbg !358
  %43 = tail call float @llvm.fma.f32(float %42, float 0x3F901E1040000000, float 0xBFAAC795C0000000), !dbg !358
  %44 = tail call float @llvm.fma.f32(float %43, float %42, float 0x3FC10B2820000000), !dbg !358
  %45 = tail call float @llvm.fma.f32(float %44, float %42, float 0xBFD5553DA0000000), !dbg !358
  %46 = tail call float @llvm.fma.f32(float %45, float %42, float 0.000000e+00), !dbg !358
  %47 = tail call float @llvm.fma.f32(float %46, float %28, float %28), !dbg !358
  %48 = fcmp oge float %29, 0x3FE3333340000000, !dbg !358
  %49 = select i1 %48, float %41, float %47, !dbg !358
  %50 = fpext contract float %49 to double, !dbg !360
  %51 = fmul contract double %50, 1.715900e+00, !dbg !361
  %52 = fptrunc contract double %51 to float, !dbg !362
  %53 = mul nuw nsw i32 %23, 10, !dbg !363
  %54 = add nuw i32 %53, %16, !dbg !364
  %55 = zext i32 %54 to i64, !dbg !365
  %56 = getelementptr inbounds nuw float, ptr %2, i64 %55, !dbg !365
  %cusan_origPtrInt2 = ptrtoint ptr %2 to i64, !dbg !366
  %cusan_gepPtrInt3 = ptrtoint ptr %56 to i64, !dbg !366
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !366
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !366
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !366
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !366
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !366
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !366
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !366
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !366
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !366
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !366
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !366
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !366
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !366
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !366
  %cusan_ptrInt65 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !366
  %cusan_isInvalidPtr66 = icmp uge i64 %cusan_ptrInt65, -9223372036854775808, !dbg !366
  %cusan_rawPtrInt67 = and i64 %cusan_ptrInt65, -1152640029630136321, !dbg !366
  %cusan_rawPtr68 = inttoptr i64 %cusan_rawPtrInt67 to ptr, !dbg !366
  %cusan_isLocalShifted69 = lshr i64 %cusan_ptrInt65, 48, !dbg !366
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !366
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !366
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !366
  %cusan_ptrEpoch73 = lshr i64 %cusan_ptrInt65, 54, !dbg !366
  %cusan_ptrEpochCast74 = trunc i64 %cusan_ptrEpoch73 to i8, !dbg !366
  %cusan_isEpochInvalid75 = icmp ugt i8 %cusan_ptrEpochCast74, %cusan_epochRem, !dbg !366
  %cusan_isLocali176 = trunc i64 %cusan_isLocal70 to i1, !dbg !366
  %cusan_isEpochInvalidOrPtr77 = and i1 %cusan_isEpochInvalid75, %cusan_isLocali176, !dbg !366
  %cusan_tagPart78 = lshr i64 %cusan_ptrInt65, %cusan_dynOff72, !dbg !366
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !366
  %cusan_alignMask80 = shl i64 8, %cusan_tag79, !dbg !366
  %cusan_alignMask81 = sub i64 %cusan_alignMask80, 1, !dbg !366
  %cusan_alignMask82 = xor i64 %cusan_alignMask81, -1, !dbg !366
  %cusan_alignedPtrInt83 = and i64 %cusan_rawPtrInt67, %cusan_alignMask82, !dbg !366
  %cusan_alignedPtr84 = inttoptr i64 %cusan_alignedPtrInt83 to ptr, !dbg !366
  %cusan_exactSize85 = load i64, ptr %cusan_alignedPtr84, align 8, !dbg !366
  %cusan_bound86 = add i64 %cusan_rawPtrInt67, 4, !dbg !366
  %cusan_sizeBound87 = add i64 %cusan_alignedPtrInt83, %cusan_exactSize85, !dbg !366
  %cusan_isInvalid88 = icmp ugt i64 %cusan_bound86, %cusan_sizeBound87, !dbg !366
  %cusan_accessOff89 = sub i64 %cusan_rawPtrInt67, %cusan_alignedPtrInt83, !dbg !366
  %cusan_isInvalidLeft90 = icmp slt i64 %cusan_accessOff89, 8, !dbg !366
  %cusan_isInvalid91 = or i1 %cusan_isInvalid88, %cusan_isInvalidLeft90, !dbg !366
  %cusan_isInvalidFinal92 = or i1 %cusan_isInvalid91, %cusan_isInvalidPtr66, !dbg !366
  %cusan_isInvalidOrEpoch93 = or i1 %cusan_isInvalidFinal92, %cusan_isEpochInvalidOrPtr77, !dbg !366
  br i1 %cusan_isInvalidOrEpoch93, label %cusan_warn94, label %mem.cont95, !dbg !366, !prof !19

mem.cont95:                                       ; preds = %cusan_warn94, %25
  store float %52, ptr %cusan_rawPtr68, align 4, !dbg !366, !tbaa !35, !cusan_instrumented !14
  ret void, !dbg !367

57:                                               ; preds = %mem.cont157, %mem.cont64
  %58 = phi i32 [ 0, %mem.cont64 ], [ %70, %mem.cont157 ]
  %59 = phi float [ %21, %mem.cont64 ], [ %69, %mem.cont157 ]
  %60 = add nuw nsw i32 %58, %24, !dbg !368
  %61 = zext nneg i32 %60 to i64, !dbg !369
  %62 = getelementptr inbounds nuw float, ptr %0, i64 %61, !dbg !369
  %cusan_origPtrInt18 = ptrtoint ptr %0 to i64, !dbg !369
  %cusan_gepPtrInt19 = ptrtoint ptr %62 to i64, !dbg !369
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !369
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !369
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !369
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !369
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !369
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !369
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !369
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !369
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !369
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !369
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !369
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !369
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !369
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !369
  %cusan_ptrInt96 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !369
  %cusan_isInvalidPtr97 = icmp uge i64 %cusan_ptrInt96, -9223372036854775808, !dbg !369
  %cusan_rawPtrInt98 = and i64 %cusan_ptrInt96, -1152640029630136321, !dbg !369
  %cusan_rawPtr99 = inttoptr i64 %cusan_rawPtrInt98 to ptr, !dbg !369
  %cusan_isLocalShifted100 = lshr i64 %cusan_ptrInt96, 48, !dbg !369
  %cusan_isLocal101 = and i64 %cusan_isLocalShifted100, 1, !dbg !369
  %cusan_dynOff102 = mul i64 %cusan_isLocal101, 8, !dbg !369
  %cusan_dynOff103 = add i64 %cusan_dynOff102, 41, !dbg !369
  %cusan_ptrEpoch104 = lshr i64 %cusan_ptrInt96, 54, !dbg !369
  %cusan_ptrEpochCast105 = trunc i64 %cusan_ptrEpoch104 to i8, !dbg !369
  %cusan_isEpochInvalid106 = icmp ugt i8 %cusan_ptrEpochCast105, %cusan_epochRem, !dbg !369
  %cusan_isLocali1107 = trunc i64 %cusan_isLocal101 to i1, !dbg !369
  %cusan_isEpochInvalidOrPtr108 = and i1 %cusan_isEpochInvalid106, %cusan_isLocali1107, !dbg !369
  %cusan_tagPart109 = lshr i64 %cusan_ptrInt96, %cusan_dynOff103, !dbg !369
  %cusan_tag110 = and i64 %cusan_tagPart109, 63, !dbg !369
  %cusan_alignMask111 = shl i64 8, %cusan_tag110, !dbg !369
  %cusan_alignMask112 = sub i64 %cusan_alignMask111, 1, !dbg !369
  %cusan_alignMask113 = xor i64 %cusan_alignMask112, -1, !dbg !369
  %cusan_alignedPtrInt114 = and i64 %cusan_rawPtrInt98, %cusan_alignMask113, !dbg !369
  %cusan_alignedPtr115 = inttoptr i64 %cusan_alignedPtrInt114 to ptr, !dbg !369
  %cusan_exactSize116 = load i64, ptr %cusan_alignedPtr115, align 8, !dbg !369
  %cusan_bound117 = add i64 %cusan_rawPtrInt98, 4, !dbg !369
  %cusan_sizeBound118 = add i64 %cusan_alignedPtrInt114, %cusan_exactSize116, !dbg !369
  %cusan_isInvalid119 = icmp ugt i64 %cusan_bound117, %cusan_sizeBound118, !dbg !369
  %cusan_accessOff120 = sub i64 %cusan_rawPtrInt98, %cusan_alignedPtrInt114, !dbg !369
  %cusan_isInvalidLeft121 = icmp slt i64 %cusan_accessOff120, 8, !dbg !369
  %cusan_isInvalid122 = or i1 %cusan_isInvalid119, %cusan_isInvalidLeft121, !dbg !369
  %cusan_isInvalidFinal123 = or i1 %cusan_isInvalid122, %cusan_isInvalidPtr97, !dbg !369
  %cusan_isInvalidOrEpoch124 = or i1 %cusan_isInvalidFinal123, %cusan_isEpochInvalidOrPtr108, !dbg !369
  br i1 %cusan_isInvalidOrEpoch124, label %cusan_warn125, label %mem.cont126, !dbg !369, !prof !19

mem.cont126:                                      ; preds = %cusan_warn125, %57
  %63 = load float, ptr %cusan_rawPtr99, align 4, !dbg !369, !tbaa !35, !cusan_instrumented !14
  %64 = add nuw nsw i32 %22, %58, !dbg !370
  %65 = zext nneg i32 %64 to i64, !dbg !371
  %66 = getelementptr inbounds nuw float, ptr %1, i64 %65, !dbg !371
  %cusan_origPtrInt34 = ptrtoint ptr %1 to i64, !dbg !371
  %cusan_gepPtrInt35 = ptrtoint ptr %66 to i64, !dbg !371
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !371
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !371
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !371
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !371
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !371
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !371
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !371
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !371
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !371
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !371
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !371
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !371
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !371
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !371
  %cusan_ptrInt127 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !371
  %cusan_isInvalidPtr128 = icmp uge i64 %cusan_ptrInt127, -9223372036854775808, !dbg !371
  %cusan_rawPtrInt129 = and i64 %cusan_ptrInt127, -1152640029630136321, !dbg !371
  %cusan_rawPtr130 = inttoptr i64 %cusan_rawPtrInt129 to ptr, !dbg !371
  %cusan_isLocalShifted131 = lshr i64 %cusan_ptrInt127, 48, !dbg !371
  %cusan_isLocal132 = and i64 %cusan_isLocalShifted131, 1, !dbg !371
  %cusan_dynOff133 = mul i64 %cusan_isLocal132, 8, !dbg !371
  %cusan_dynOff134 = add i64 %cusan_dynOff133, 41, !dbg !371
  %cusan_ptrEpoch135 = lshr i64 %cusan_ptrInt127, 54, !dbg !371
  %cusan_ptrEpochCast136 = trunc i64 %cusan_ptrEpoch135 to i8, !dbg !371
  %cusan_isEpochInvalid137 = icmp ugt i8 %cusan_ptrEpochCast136, %cusan_epochRem, !dbg !371
  %cusan_isLocali1138 = trunc i64 %cusan_isLocal132 to i1, !dbg !371
  %cusan_isEpochInvalidOrPtr139 = and i1 %cusan_isEpochInvalid137, %cusan_isLocali1138, !dbg !371
  %cusan_tagPart140 = lshr i64 %cusan_ptrInt127, %cusan_dynOff134, !dbg !371
  %cusan_tag141 = and i64 %cusan_tagPart140, 63, !dbg !371
  %cusan_alignMask142 = shl i64 8, %cusan_tag141, !dbg !371
  %cusan_alignMask143 = sub i64 %cusan_alignMask142, 1, !dbg !371
  %cusan_alignMask144 = xor i64 %cusan_alignMask143, -1, !dbg !371
  %cusan_alignedPtrInt145 = and i64 %cusan_rawPtrInt129, %cusan_alignMask144, !dbg !371
  %cusan_alignedPtr146 = inttoptr i64 %cusan_alignedPtrInt145 to ptr, !dbg !371
  %cusan_exactSize147 = load i64, ptr %cusan_alignedPtr146, align 8, !dbg !371
  %cusan_bound148 = add i64 %cusan_rawPtrInt129, 4, !dbg !371
  %cusan_sizeBound149 = add i64 %cusan_alignedPtrInt145, %cusan_exactSize147, !dbg !371
  %cusan_isInvalid150 = icmp ugt i64 %cusan_bound148, %cusan_sizeBound149, !dbg !371
  %cusan_accessOff151 = sub i64 %cusan_rawPtrInt129, %cusan_alignedPtrInt145, !dbg !371
  %cusan_isInvalidLeft152 = icmp slt i64 %cusan_accessOff151, 8, !dbg !371
  %cusan_isInvalid153 = or i1 %cusan_isInvalid150, %cusan_isInvalidLeft152, !dbg !371
  %cusan_isInvalidFinal154 = or i1 %cusan_isInvalid153, %cusan_isInvalidPtr128, !dbg !371
  %cusan_isInvalidOrEpoch155 = or i1 %cusan_isInvalidFinal154, %cusan_isEpochInvalidOrPtr139, !dbg !371
  br i1 %cusan_isInvalidOrEpoch155, label %cusan_warn156, label %mem.cont157, !dbg !371, !prof !19

mem.cont157:                                      ; preds = %cusan_warn156, %mem.cont126
  %67 = load float, ptr %cusan_rawPtr130, align 4, !dbg !371, !tbaa !35, !cusan_instrumented !14
  %68 = fmul contract float %63, %67, !dbg !372
  %69 = fadd contract float %59, %68, !dbg !354
  %70 = add nuw nsw i32 %58, 1, !dbg !373
  %71 = icmp eq i32 %70, 100, !dbg !374
  br i1 %71, label %25, label %57, !dbg !353, !llvm.loop !375

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !347, !cusan_instrumented !14
  br label %mem.cont, !dbg !347

cusan_warn63:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !350, !cusan_instrumented !14
  br label %mem.cont64, !dbg !350

cusan_warn94:                                     ; preds = %25
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !366, !cusan_instrumented !14
  br label %mem.cont95, !dbg !366

cusan_warn125:                                    ; preds = %57
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !369, !cusan_instrumented !14
  br label %mem.cont126, !dbg !369

cusan_warn156:                                    ; preds = %mem.cont126
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !371, !cusan_instrumented !14
  br label %mem.cont157, !dbg !371
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.ftz.f(float) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.mul.rn.f(float, float) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.add.rn.f(float, float) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.round.f(float) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.trunc.f32(float) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.floor.f32(float) #2

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #4 {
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
define void @cusan_dummy_warning() local_unnamed_addr #4 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #5

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { norecurse nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #4 = { alwaysinline }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nounwind memory(none) }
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
!7 = !DIFile(filename: "alexnet_host.cu", directory: "/home/john/nvidia/Tango/GPU/AlexNet")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "executeFirstLayer", scope: !12, file: !12, line: 38, type: !13, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "./an_kernel.cu", directory: "/home/john/nvidia/Tango/GPU/AlexNet")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 46, column: 16, scope: !11)
!19 = !{!"branch_weights", i32 0, i32 1}
!20 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 47, column: 13, scope: !11)
!23 = !DILocation(line: 47, column: 25, scope: !11)
!24 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 54, type: !13, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 48, column: 13, scope: !11)
!27 = !DILocation(line: 48, column: 25, scope: !11)
!28 = !DILocation(line: 49, column: 38, scope: !11)
!29 = !DILocation(line: 52, column: 20, scope: !11)
!30 = !DILocation(line: 55, column: 8, scope: !11)
!31 = !DILocation(line: 55, column: 3, scope: !11)
!32 = !DILocation(line: 56, column: 5, scope: !11)
!33 = !DILocation(line: 57, column: 15, scope: !11)
!34 = !DILocation(line: 67, column: 14, scope: !11)
!35 = !{!36, !36, i64 0}
!36 = !{!"float", !37, i64 0}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !DILocation(line: 67, column: 11, scope: !11)
!40 = !DILocation(line: 68, column: 15, scope: !11)
!41 = !DILocation(line: 70, column: 34, scope: !11)
!42 = !DILocation(line: 70, column: 45, scope: !11)
!43 = !DILocation(line: 70, column: 39, scope: !11)
!44 = !DILocation(line: 70, column: 50, scope: !11)
!45 = !DILocation(line: 70, column: 3, scope: !11)
!46 = !DILocation(line: 70, column: 57, scope: !11)
!47 = !DILocation(line: 72, column: 1, scope: !11)
!48 = !DILocation(line: 55, column: 28, scope: !11)
!49 = !DILocation(line: 55, column: 21, scope: !11)
!50 = distinct !{!50, !31, !51, !52, !53}
!51 = !DILocation(line: 66, column: 3, scope: !11)
!52 = !{!"llvm.loop.mustprogress"}
!53 = !{!"llvm.loop.unroll.disable"}
!54 = !DILocation(line: 58, column: 48, scope: !11)
!55 = !DILocation(line: 58, column: 44, scope: !11)
!56 = !DILocation(line: 58, column: 61, scope: !11)
!57 = !DILocation(line: 58, column: 13, scope: !11)
!58 = !DILocation(line: 59, column: 43, scope: !11)
!59 = !DILocation(line: 59, column: 13, scope: !11)
!60 = !DILocation(line: 58, column: 74, scope: !11)
!61 = !DILocation(line: 60, column: 65, scope: !11)
!62 = !DILocation(line: 60, column: 13, scope: !11)
!63 = !DILocation(line: 61, column: 53, scope: !11)
!64 = !DILocation(line: 61, column: 13, scope: !11)
!65 = !DILocation(line: 60, column: 78, scope: !11)
!66 = !DILocation(line: 59, column: 70, scope: !11)
!67 = !DILocation(line: 62, column: 65, scope: !11)
!68 = !DILocation(line: 62, column: 13, scope: !11)
!69 = !DILocation(line: 63, column: 57, scope: !11)
!70 = !DILocation(line: 63, column: 13, scope: !11)
!71 = !DILocation(line: 62, column: 78, scope: !11)
!72 = !DILocation(line: 61, column: 80, scope: !11)
!73 = !DILocation(line: 56, column: 30, scope: !11)
!74 = !DILocation(line: 56, column: 23, scope: !11)
!75 = distinct !{!75, !32, !76, !52, !53}
!76 = !DILocation(line: 65, column: 5, scope: !11)
!77 = distinct !DISubprogram(name: "executepoolingCuda", scope: !12, file: !12, line: 83, type: !13, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!78 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !79)
!79 = distinct !DILocation(line: 89, column: 16, scope: !77)
!80 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !81)
!81 = distinct !DILocation(line: 90, column: 13, scope: !77)
!82 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !83)
!83 = distinct !DILocation(line: 91, column: 13, scope: !77)
!84 = !DILocation(line: 93, column: 16, scope: !77)
!85 = !DILocation(line: 94, column: 21, scope: !77)
!86 = !DILocation(line: 94, column: 3, scope: !77)
!87 = !DILocation(line: 92, column: 34, scope: !77)
!88 = !DILocation(line: 95, column: 5, scope: !77)
!89 = !DILocation(line: 102, column: 26, scope: !77)
!90 = !DILocation(line: 87, column: 9, scope: !77)
!91 = !DILocation(line: 102, column: 44, scope: !77)
!92 = !DILocation(line: 102, column: 59, scope: !77)
!93 = !DILocation(line: 102, column: 3, scope: !77)
!94 = !DILocation(line: 102, column: 66, scope: !77)
!95 = !DILocation(line: 105, column: 1, scope: !77)
!96 = !DILocation(line: 96, column: 15, scope: !77)
!97 = !DILocation(line: 94, column: 32, scope: !77)
!98 = distinct !{!98, !86, !99, !52, !53}
!99 = !DILocation(line: 101, column: 3, scope: !77)
!100 = !DILocation(line: 97, column: 45, scope: !77)
!101 = !DILocation(line: 96, column: 19, scope: !77)
!102 = !DILocation(line: 95, column: 34, scope: !77)
!103 = !DILocation(line: 95, column: 23, scope: !77)
!104 = distinct !{!104, !88, !105, !52, !53}
!105 = !DILocation(line: 100, column: 5, scope: !77)
!106 = distinct !DISubprogram(name: "execute3DconvolutionCuda", scope: !12, file: !12, line: 106, type: !13, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!107 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !108)
!108 = distinct !DILocation(line: 115, column: 16, scope: !106)
!109 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !110)
!110 = distinct !DILocation(line: 117, column: 13, scope: !106)
!111 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !112)
!112 = distinct !DILocation(line: 121, column: 13, scope: !106)
!113 = !DILocation(line: 130, column: 11, scope: !106)
!114 = !DILocation(line: 135, column: 11, scope: !106)
!115 = !DILocation(line: 140, column: 17, scope: !106)
!116 = !DILocation(line: 140, column: 11, scope: !106)
!117 = !DILocation(line: 143, column: 17, scope: !106)
!118 = !DILocation(line: 143, column: 11, scope: !106)
!119 = !DILocation(line: 145, column: 33, scope: !106)
!120 = !DILocation(line: 145, column: 3, scope: !106)
!121 = !DILocation(line: 148, column: 5, scope: !106)
!122 = !DILocation(line: 166, column: 14, scope: !106)
!123 = !DILocation(line: 112, column: 9, scope: !106)
!124 = !DILocation(line: 166, column: 11, scope: !106)
!125 = !DILocation(line: 167, column: 15, scope: !106)
!126 = !DILocation(line: 169, column: 29, scope: !106)
!127 = !DILocation(line: 169, column: 39, scope: !106)
!128 = !DILocation(line: 169, column: 50, scope: !106)
!129 = !DILocation(line: 169, column: 3, scope: !106)
!130 = !DILocation(line: 169, column: 57, scope: !106)
!131 = !DILocation(line: 173, column: 1, scope: !106)
!132 = !DILocation(line: 150, column: 7, scope: !106)
!133 = !DILocation(line: 146, column: 15, scope: !106)
!134 = distinct !{!134, !120, !135, !52, !53}
!135 = !DILocation(line: 165, column: 3, scope: !106)
!136 = !DILocation(line: 148, column: 33, scope: !106)
!137 = !DILocation(line: 0, scope: !106)
!138 = !DILocation(line: 148, column: 23, scope: !106)
!139 = distinct !{!139, !121, !140, !52, !53}
!140 = !DILocation(line: 164, column: 5, scope: !106)
!141 = !DILocation(line: 153, column: 30, scope: !106)
!142 = !DILocation(line: 155, column: 25, scope: !106)
!143 = !DILocation(line: 155, column: 40, scope: !106)
!144 = !DILocation(line: 156, column: 62, scope: !106)
!145 = !DILocation(line: 158, column: 69, scope: !106)
!146 = !DILocation(line: 160, column: 22, scope: !106)
!147 = !DILocation(line: 161, column: 22, scope: !106)
!148 = !DILocation(line: 160, column: 55, scope: !106)
!149 = !DILocation(line: 160, column: 19, scope: !106)
!150 = !DILocation(line: 162, column: 9, scope: !106)
!151 = !DILocation(line: 150, column: 35, scope: !106)
!152 = !DILocation(line: 150, column: 25, scope: !106)
!153 = distinct !{!153, !132, !154, !52, !53}
!154 = !DILocation(line: 163, column: 7, scope: !106)
!155 = distinct !DISubprogram(name: "execute3Dconvolutiongroup2Cuda", scope: !12, file: !12, line: 175, type: !13, scopeLine: 178, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!156 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !157)
!157 = distinct !DILocation(line: 179, column: 16, scope: !155)
!158 = !DILocation(line: 179, column: 27, scope: !155)
!159 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !160)
!160 = distinct !DILocation(line: 181, column: 13, scope: !155)
!161 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !162)
!162 = distinct !DILocation(line: 182, column: 13, scope: !155)
!163 = !DILocation(line: 184, column: 11, scope: !155)
!164 = !DILocation(line: 184, column: 17, scope: !155)
!165 = !DILocation(line: 189, column: 41, scope: !155)
!166 = !DILocation(line: 189, column: 3, scope: !155)
!167 = !DILocation(line: 192, column: 5, scope: !155)
!168 = !DILocation(line: 213, column: 14, scope: !155)
!169 = !DILocation(line: 187, column: 9, scope: !155)
!170 = !DILocation(line: 213, column: 11, scope: !155)
!171 = !DILocation(line: 216, column: 15, scope: !155)
!172 = !DILocation(line: 220, column: 29, scope: !155)
!173 = !DILocation(line: 220, column: 39, scope: !155)
!174 = !DILocation(line: 220, column: 50, scope: !155)
!175 = !DILocation(line: 220, column: 3, scope: !155)
!176 = !DILocation(line: 220, column: 57, scope: !155)
!177 = !DILocation(line: 221, column: 1, scope: !155)
!178 = !DILocation(line: 193, column: 7, scope: !155)
!179 = !DILocation(line: 190, column: 15, scope: !155)
!180 = distinct !{!180, !166, !181, !52, !53}
!181 = !DILocation(line: 210, column: 3, scope: !155)
!182 = !DILocation(line: 0, scope: !155)
!183 = !DILocation(line: 192, column: 34, scope: !155)
!184 = !DILocation(line: 192, column: 23, scope: !155)
!185 = distinct !{!185, !167, !186, !52, !53}
!186 = !DILocation(line: 209, column: 5, scope: !155)
!187 = !DILocation(line: 195, column: 32, scope: !155)
!188 = !DILocation(line: 198, column: 25, scope: !155)
!189 = !DILocation(line: 198, column: 40, scope: !155)
!190 = !DILocation(line: 199, column: 59, scope: !155)
!191 = !DILocation(line: 203, column: 39, scope: !155)
!192 = !DILocation(line: 206, column: 15, scope: !155)
!193 = !DILocation(line: 206, column: 47, scope: !155)
!194 = !DILocation(line: 206, column: 45, scope: !155)
!195 = !DILocation(line: 205, column: 19, scope: !155)
!196 = !DILocation(line: 207, column: 9, scope: !155)
!197 = !DILocation(line: 193, column: 36, scope: !155)
!198 = !DILocation(line: 193, column: 25, scope: !155)
!199 = distinct !{!199, !178, !200, !52, !53}
!200 = !DILocation(line: 208, column: 7, scope: !155)
!201 = distinct !DISubprogram(name: "executelrnNormCuda_split", scope: !12, file: !12, line: 223, type: !13, scopeLine: 227, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!202 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !203)
!203 = distinct !DILocation(line: 231, column: 16, scope: !201)
!204 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !205)
!205 = distinct !DILocation(line: 232, column: 13, scope: !201)
!206 = !DILocation(line: 232, column: 25, scope: !201)
!207 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !208)
!208 = distinct !DILocation(line: 233, column: 13, scope: !201)
!209 = !DILocation(line: 233, column: 25, scope: !201)
!210 = !DILocation(line: 234, column: 12, scope: !201)
!211 = !DILocation(line: 235, column: 18, scope: !201)
!212 = !DILocation(line: 235, column: 10, scope: !201)
!213 = !DILocation(line: 236, column: 24, scope: !201)
!214 = !DILocation(line: 236, column: 32, scope: !201)
!215 = !DILocation(line: 236, column: 3, scope: !201)
!216 = !DILocation(line: 240, column: 39, scope: !201)
!217 = !DILocation(line: 0, scope: !201)
!218 = !DILocation(line: 240, column: 49, scope: !201)
!219 = !DILocation(line: 240, column: 60, scope: !201)
!220 = !DILocation(line: 240, column: 12, scope: !201)
!221 = !DILocation(line: 241, column: 30, scope: !201)
!222 = !DILocation(line: 241, column: 28, scope: !201)
!223 = !DILocation(line: 241, column: 42, scope: !201)
!224 = !DILocation(line: 241, column: 18, scope: !201)
!225 = !DILocation(line: 235, column: 54, scope: !226, inlinedAt: !228)
!226 = distinct !DISubprogram(name: "powf", scope: !227, file: !227, line: 235, type: !13, scopeLine: 235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!227 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!228 = distinct !DILocation(line: 162, column: 10, scope: !229, inlinedAt: !231)
!229 = distinct !DISubprogram(name: "pow", scope: !230, file: !230, line: 161, type: !13, scopeLine: 161, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!230 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!231 = distinct !DILocation(line: 241, column: 12, scope: !201)
!232 = !{i32 21684}
!233 = !DILocation(line: 240, column: 68, scope: !201)
!234 = !DILocation(line: 243, column: 3, scope: !201)
!235 = !DILocation(line: 243, column: 59, scope: !201)
!236 = !DILocation(line: 244, column: 1, scope: !201)
!237 = !DILocation(line: 238, column: 39, scope: !201)
!238 = !DILocation(line: 238, column: 49, scope: !201)
!239 = !DILocation(line: 238, column: 60, scope: !201)
!240 = !DILocation(line: 238, column: 17, scope: !201)
!241 = !DILocation(line: 237, column: 53, scope: !242, inlinedAt: !243)
!242 = distinct !DISubprogram(name: "powif", scope: !227, file: !227, line: 237, type: !13, scopeLine: 237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!243 = distinct !DILocation(line: 165, column: 10, scope: !244, inlinedAt: !245)
!244 = distinct !DISubprogram(name: "pow", scope: !230, file: !230, line: 164, type: !13, scopeLine: 164, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!245 = distinct !DILocation(line: 238, column: 12, scope: !201)
!246 = !DILocation(line: 238, column: 9, scope: !201)
!247 = !DILocation(line: 236, column: 47, scope: !201)
!248 = distinct !{!248, !215, !249, !52, !53}
!249 = !DILocation(line: 239, column: 3, scope: !201)
!250 = distinct !DISubprogram(name: "executelrnNormCuda", scope: !12, file: !12, line: 245, type: !13, scopeLine: 248, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!251 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !252)
!252 = distinct !DILocation(line: 252, column: 16, scope: !250)
!253 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !254)
!254 = distinct !DILocation(line: 253, column: 13, scope: !250)
!255 = !DILocation(line: 253, column: 37, scope: !250)
!256 = !DILocation(line: 253, column: 25, scope: !250)
!257 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !258)
!258 = distinct !DILocation(line: 254, column: 13, scope: !250)
!259 = !DILocation(line: 254, column: 25, scope: !250)
!260 = !DILocation(line: 255, column: 12, scope: !250)
!261 = !DILocation(line: 256, column: 18, scope: !250)
!262 = !DILocation(line: 256, column: 10, scope: !250)
!263 = !DILocation(line: 257, column: 24, scope: !250)
!264 = !DILocation(line: 257, column: 32, scope: !250)
!265 = !DILocation(line: 257, column: 3, scope: !250)
!266 = !DILocation(line: 261, column: 39, scope: !250)
!267 = !DILocation(line: 0, scope: !250)
!268 = !DILocation(line: 261, column: 49, scope: !250)
!269 = !DILocation(line: 261, column: 60, scope: !250)
!270 = !DILocation(line: 261, column: 12, scope: !250)
!271 = !DILocation(line: 262, column: 30, scope: !250)
!272 = !DILocation(line: 262, column: 28, scope: !250)
!273 = !DILocation(line: 262, column: 42, scope: !250)
!274 = !DILocation(line: 262, column: 18, scope: !250)
!275 = !DILocation(line: 235, column: 54, scope: !226, inlinedAt: !276)
!276 = distinct !DILocation(line: 162, column: 10, scope: !229, inlinedAt: !277)
!277 = distinct !DILocation(line: 262, column: 12, scope: !250)
!278 = !DILocation(line: 261, column: 68, scope: !250)
!279 = !DILocation(line: 264, column: 3, scope: !250)
!280 = !DILocation(line: 264, column: 59, scope: !250)
!281 = !DILocation(line: 265, column: 1, scope: !250)
!282 = !DILocation(line: 259, column: 39, scope: !250)
!283 = !DILocation(line: 259, column: 49, scope: !250)
!284 = !DILocation(line: 259, column: 60, scope: !250)
!285 = !DILocation(line: 259, column: 17, scope: !250)
!286 = !DILocation(line: 237, column: 53, scope: !242, inlinedAt: !287)
!287 = distinct !DILocation(line: 165, column: 10, scope: !244, inlinedAt: !288)
!288 = distinct !DILocation(line: 259, column: 12, scope: !250)
!289 = !DILocation(line: 259, column: 9, scope: !250)
!290 = !DILocation(line: 257, column: 47, scope: !250)
!291 = distinct !{!291, !265, !292, !52, !53}
!292 = !DILocation(line: 260, column: 3, scope: !250)
!293 = distinct !DISubprogram(name: "executeFCLayer", scope: !12, file: !12, line: 266, type: !13, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!294 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !295)
!295 = distinct !DILocation(line: 271, column: 13, scope: !293)
!296 = !DILocation(line: 272, column: 20, scope: !293)
!297 = !DILocation(line: 274, column: 25, scope: !293)
!298 = !DILocation(line: 274, column: 5, scope: !293)
!299 = !DILocation(line: 277, column: 16, scope: !293)
!300 = !DILocation(line: 0, scope: !293)
!301 = !DILocation(line: 277, column: 13, scope: !293)
!302 = !DILocation(line: 278, column: 14, scope: !293)
!303 = !DILocation(line: 283, column: 5, scope: !293)
!304 = !DILocation(line: 283, column: 31, scope: !293)
!305 = !DILocation(line: 286, column: 1, scope: !293)
!306 = !DILocation(line: 275, column: 18, scope: !293)
!307 = !DILocation(line: 275, column: 69, scope: !293)
!308 = !DILocation(line: 275, column: 44, scope: !293)
!309 = !DILocation(line: 275, column: 42, scope: !293)
!310 = !DILocation(line: 275, column: 15, scope: !293)
!311 = !DILocation(line: 274, column: 36, scope: !293)
!312 = distinct !{!312, !298, !313, !52, !53}
!313 = !DILocation(line: 276, column: 5, scope: !293)
!314 = distinct !DISubprogram(name: "executeThirdLayer", scope: !12, file: !12, line: 287, type: !13, scopeLine: 289, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!315 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !316)
!316 = distinct !DILocation(line: 290, column: 17, scope: !314)
!317 = !DILocation(line: 293, column: 29, scope: !314)
!318 = !DILocation(line: 297, column: 13, scope: !314)
!319 = !DILocation(line: 297, column: 10, scope: !314)
!320 = !DILocation(line: 299, column: 3, scope: !314)
!321 = !DILocation(line: 301, column: 3, scope: !314)
!322 = !DILocation(line: 302, column: 12, scope: !314)
!323 = !DILocation(line: 306, column: 41, scope: !314)
!324 = !DILocation(line: 306, column: 39, scope: !314)
!325 = !DILocation(line: 306, column: 28, scope: !314)
!326 = !DILocation(line: 322, column: 44, scope: !327, inlinedAt: !328)
!327 = distinct !DISubprogram(name: "tanhf", scope: !227, file: !227, line: 322, type: !13, scopeLine: 322, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!328 = distinct !DILocation(line: 306, column: 22, scope: !314)
!329 = !DILocation(line: 306, column: 22, scope: !314)
!330 = !DILocation(line: 306, column: 20, scope: !314)
!331 = !DILocation(line: 306, column: 12, scope: !314)
!332 = !DILocation(line: 308, column: 37, scope: !314)
!333 = !DILocation(line: 308, column: 30, scope: !314)
!334 = !DILocation(line: 308, column: 3, scope: !314)
!335 = !DILocation(line: 308, column: 52, scope: !314)
!336 = !DILocation(line: 309, column: 1, scope: !314)
!337 = !DILocation(line: 302, column: 36, scope: !314)
!338 = !DILocation(line: 302, column: 15, scope: !314)
!339 = !DILocation(line: 303, column: 46, scope: !314)
!340 = !DILocation(line: 303, column: 15, scope: !314)
!341 = !DILocation(line: 302, column: 59, scope: !314)
!342 = !DILocation(line: 301, column: 29, scope: !314)
!343 = !DILocation(line: 301, column: 21, scope: !314)
!344 = distinct !{!344, !321, !345, !52, !53}
!345 = !DILocation(line: 304, column: 3, scope: !314)
!346 = distinct !DISubprogram(name: "executeFourthLayer", scope: !12, file: !12, line: 311, type: !13, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!347 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !348)
!348 = distinct !DILocation(line: 314, column: 17, scope: !346)
!349 = !DILocation(line: 317, column: 29, scope: !346)
!350 = !DILocation(line: 321, column: 13, scope: !346)
!351 = !DILocation(line: 321, column: 10, scope: !346)
!352 = !DILocation(line: 323, column: 3, scope: !346)
!353 = !DILocation(line: 325, column: 3, scope: !346)
!354 = !DILocation(line: 326, column: 12, scope: !346)
!355 = !DILocation(line: 330, column: 41, scope: !346)
!356 = !DILocation(line: 330, column: 39, scope: !346)
!357 = !DILocation(line: 330, column: 28, scope: !346)
!358 = !DILocation(line: 322, column: 44, scope: !327, inlinedAt: !359)
!359 = distinct !DILocation(line: 330, column: 22, scope: !346)
!360 = !DILocation(line: 330, column: 22, scope: !346)
!361 = !DILocation(line: 330, column: 20, scope: !346)
!362 = !DILocation(line: 330, column: 12, scope: !346)
!363 = !DILocation(line: 332, column: 36, scope: !346)
!364 = !DILocation(line: 332, column: 30, scope: !346)
!365 = !DILocation(line: 332, column: 3, scope: !346)
!366 = !DILocation(line: 332, column: 51, scope: !346)
!367 = !DILocation(line: 333, column: 1, scope: !346)
!368 = !DILocation(line: 326, column: 36, scope: !346)
!369 = !DILocation(line: 326, column: 15, scope: !346)
!370 = !DILocation(line: 327, column: 46, scope: !346)
!371 = !DILocation(line: 327, column: 15, scope: !346)
!372 = !DILocation(line: 326, column: 58, scope: !346)
!373 = !DILocation(line: 325, column: 28, scope: !346)
!374 = !DILocation(line: 325, column: 21, scope: !346)
!375 = distinct !{!375, !353, !376, !52, !53}
!376 = !DILocation(line: 328, column: 3, scope: !346)
