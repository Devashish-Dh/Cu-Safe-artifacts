; ModuleID = 'bfs.dev.ll'
source_filename = "bfs.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.Node = type { i32, i32 }

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z6KernelP4NodePiPbS2_S2_S1_i(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2, ptr noundef writeonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef captures(none) %5, i32 noundef %6) local_unnamed_addr #0 !dbg !11 {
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
  %8 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !15
  %9 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !15
  %10 = add i32 %9, %8, !dbg !15
  %11 = add i32 %cusan_tid_x, %10, !dbg !15
  %12 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !15
  %13 = mul i32 %cusan_blk_z, %12, !dbg !15
  %14 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !15
  %15 = add i32 %14, %13, !dbg !15
  %16 = add i32 %cusan_blk_x, %15, !dbg !15
  %17 = mul i32 %16, %blockSize, !dbg !15
  %18 = add i32 %11, %17, !dbg !15
  %cusan_epochIdx = urem i32 %18, 524288, !dbg !15
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !15
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !15
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !15
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !15
  %19 = add i64 %cusan_lowerV, 1, !dbg !15
  %cusan_isInvalidRight = icmp ugt i64 %19, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !15
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !15
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !15
  %cusan_isInvalid116 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !15
  br i1 %cusan_isInvalid116, label %cusan_warn, label %mem.cont, !dbg !15, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %7
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !15
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !15
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %21 = shl i32 %20, 9, !dbg !20
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !21
  %23 = add i32 %21, %22, !dbg !24
  %24 = icmp slt i32 %23, %6, !dbg !25
  br i1 %24, label %25, label %.loopexit, !dbg !26

25:                                               ; preds = %mem.cont
  %26 = sext i32 %23 to i64, !dbg !27
  %27 = getelementptr inbounds i8, ptr %2, i64 %26, !dbg !27
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !27
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64, !dbg !27
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !27
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !27
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !27
  %cusan_dynOff3 = add i64 %cusan_dynOff, 41, !dbg !27
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff3, !dbg !27
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !27
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !27
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !27
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !27
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !27
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !27
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !27
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !27
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !27
  %cusan_ptrInt = ptrtoint ptr %27 to i64, !dbg !27
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !27
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !27
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !27
  %cusan_isLocalShifted117 = lshr i64 %cusan_ptrInt, 48, !dbg !27
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !27
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !27
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !27
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !27
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !27
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !27
  %cusan_isLocali1 = trunc i64 %cusan_isLocal118 to i1, !dbg !27
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !27
  %cusan_tagPart121 = lshr i64 %cusan_ptrInt, %cusan_dynOff120, !dbg !27
  %cusan_tag122 = and i64 %cusan_tagPart121, 63, !dbg !27
  %cusan_alignMask = shl i64 8, %cusan_tag122, !dbg !27
  %cusan_alignMask123 = sub i64 %cusan_alignMask, 1, !dbg !27
  %cusan_alignMask124 = xor i64 %cusan_alignMask123, -1, !dbg !27
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask124, !dbg !27
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !27
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !27
  %cusan_bound = add i64 %cusan_rawPtrInt, 1, !dbg !27
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !27
  %cusan_isInvalid125 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !27
  %cusan_accessOff126 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !27
  %cusan_isInvalidLeft127 = icmp slt i64 %cusan_accessOff126, 8, !dbg !27
  %cusan_isInvalid128 = or i1 %cusan_isInvalid125, %cusan_isInvalidLeft127, !dbg !27
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid128, %cusan_isInvalidPtr, !dbg !27
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !27
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn129, label %mem.cont130, !dbg !27, !prof !19

mem.cont130:                                      ; preds = %cusan_warn129, %25
  %28 = load i8, ptr %cusan_rawPtr, align 1, !dbg !27, !tbaa !28, !range !32, !noundef !14, !cusan_instrumented !14
  %29 = trunc nuw i8 %28 to i1, !dbg !27
  br i1 %29, label %30, label %.loopexit, !dbg !26

30:                                               ; preds = %mem.cont130
  %cusan_ptrInt131 = ptrtoint ptr %cusan_newGEP to i64, !dbg !33
  %cusan_isInvalidPtr132 = icmp uge i64 %cusan_ptrInt131, -9223372036854775808, !dbg !33
  %cusan_rawPtrInt133 = and i64 %cusan_ptrInt131, -1152640029630136321, !dbg !33
  %cusan_rawPtr134 = inttoptr i64 %cusan_rawPtrInt133 to ptr, !dbg !33
  %cusan_isLocalShifted135 = lshr i64 %cusan_ptrInt131, 48, !dbg !33
  %cusan_isLocal136 = and i64 %cusan_isLocalShifted135, 1, !dbg !33
  %cusan_dynOff137 = mul i64 %cusan_isLocal136, 8, !dbg !33
  %cusan_dynOff138 = add i64 %cusan_dynOff137, 41, !dbg !33
  %cusan_ptrEpoch139 = lshr i64 %cusan_ptrInt131, 54, !dbg !33
  %cusan_ptrEpochCast140 = trunc i64 %cusan_ptrEpoch139 to i8, !dbg !33
  %cusan_isEpochInvalid141 = icmp ugt i8 %cusan_ptrEpochCast140, %cusan_epochRem, !dbg !33
  %cusan_isLocali1142 = trunc i64 %cusan_isLocal136 to i1, !dbg !33
  %cusan_isEpochInvalidOrPtr143 = and i1 %cusan_isEpochInvalid141, %cusan_isLocali1142, !dbg !33
  %cusan_tagPart144 = lshr i64 %cusan_ptrInt131, %cusan_dynOff138, !dbg !33
  %cusan_tag145 = and i64 %cusan_tagPart144, 63, !dbg !33
  %cusan_alignMask146 = shl i64 8, %cusan_tag145, !dbg !33
  %cusan_alignMask147 = sub i64 %cusan_alignMask146, 1, !dbg !33
  %cusan_alignMask148 = xor i64 %cusan_alignMask147, -1, !dbg !33
  %cusan_alignedPtrInt149 = and i64 %cusan_rawPtrInt133, %cusan_alignMask148, !dbg !33
  %cusan_alignedPtr150 = inttoptr i64 %cusan_alignedPtrInt149 to ptr, !dbg !33
  %cusan_exactSize151 = load i64, ptr %cusan_alignedPtr150, align 8, !dbg !33
  %cusan_bound152 = add i64 %cusan_rawPtrInt133, 1, !dbg !33
  %cusan_sizeBound153 = add i64 %cusan_alignedPtrInt149, %cusan_exactSize151, !dbg !33
  %cusan_isInvalid154 = icmp ugt i64 %cusan_bound152, %cusan_sizeBound153, !dbg !33
  %cusan_accessOff155 = sub i64 %cusan_rawPtrInt133, %cusan_alignedPtrInt149, !dbg !33
  %cusan_isInvalidLeft156 = icmp slt i64 %cusan_accessOff155, 8, !dbg !33
  %cusan_isInvalid157 = or i1 %cusan_isInvalid154, %cusan_isInvalidLeft156, !dbg !33
  %cusan_isInvalidFinal158 = or i1 %cusan_isInvalid157, %cusan_isInvalidPtr132, !dbg !33
  %cusan_isInvalidOrEpoch159 = or i1 %cusan_isInvalidFinal158, %cusan_isEpochInvalidOrPtr143, !dbg !33
  br i1 %cusan_isInvalidOrEpoch159, label %cusan_warn160, label %mem.cont161, !dbg !33, !prof !19

mem.cont161:                                      ; preds = %cusan_warn160, %30
  store i8 0, ptr %cusan_rawPtr134, align 1, !dbg !33, !tbaa !28, !cusan_instrumented !14
  %31 = getelementptr inbounds %struct.Node, ptr %0, i64 %26, !dbg !34
  %cusan_origPtrInt4 = ptrtoint ptr %0 to i64
  %cusan_gepPtrInt5 = ptrtoint ptr %31 to i64
  %cusan_isLocalShifted6 = lshr i64 %cusan_origPtrInt4, 48
  %cusan_isLocal7 = and i64 %cusan_isLocalShifted6, 1
  %cusan_dynOff8 = mul i64 %cusan_isLocal7, 8
  %cusan_dynOff9 = add i64 %cusan_dynOff8, 41
  %cusan_tagPart10 = lshr i64 %cusan_origPtrInt4, %cusan_dynOff9
  %cusan_tag11 = and i64 %cusan_tagPart10, 63
  %cusan_shiftBaseSize12 = add i64 %cusan_tag11, 3
  %cusan_leastBits13 = xor i64 %cusan_origPtrInt4, %cusan_gepPtrInt5
  %cusan_isInvalid14 = lshr i64 %cusan_leastBits13, %cusan_shiftBaseSize12
  %cusan_isInvalidCmp15 = icmp ugt i64 %cusan_isInvalid14, 0
  %cusan_isInvalidZExt16 = zext i1 %cusan_isInvalidCmp15 to i64
  %cusan_isInvalidShifted17 = shl i64 %cusan_isInvalidZExt16, 63
  %cusan_newGEPInt18 = or i64 %cusan_gepPtrInt5, %cusan_isInvalidShifted17
  %cusan_newGEP19 = inttoptr i64 %cusan_newGEPInt18 to ptr
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 4
  %cusan_origPtrInt20 = ptrtoint ptr %31 to i64, !dbg !35
  %cusan_gepPtrInt21 = ptrtoint ptr %32 to i64, !dbg !35
  %cusan_isLocalShifted22 = lshr i64 %cusan_origPtrInt20, 48, !dbg !35
  %cusan_isLocal23 = and i64 %cusan_isLocalShifted22, 1, !dbg !35
  %cusan_dynOff24 = mul i64 %cusan_isLocal23, 8, !dbg !35
  %cusan_dynOff25 = add i64 %cusan_dynOff24, 41, !dbg !35
  %cusan_tagPart26 = lshr i64 %cusan_origPtrInt20, %cusan_dynOff25, !dbg !35
  %cusan_tag27 = and i64 %cusan_tagPart26, 63, !dbg !35
  %cusan_shiftBaseSize28 = add i64 %cusan_tag27, 3, !dbg !35
  %cusan_leastBits29 = xor i64 %cusan_origPtrInt20, %cusan_gepPtrInt21, !dbg !35
  %cusan_isInvalid30 = lshr i64 %cusan_leastBits29, %cusan_shiftBaseSize28, !dbg !35
  %cusan_isInvalidCmp31 = icmp ugt i64 %cusan_isInvalid30, 0, !dbg !35
  %cusan_isInvalidZExt32 = zext i1 %cusan_isInvalidCmp31 to i64, !dbg !35
  %cusan_isInvalidShifted33 = shl i64 %cusan_isInvalidZExt32, 63, !dbg !35
  %cusan_newGEPInt34 = or i64 %cusan_gepPtrInt21, %cusan_isInvalidShifted33, !dbg !35
  %cusan_newGEP35 = inttoptr i64 %cusan_newGEPInt34 to ptr, !dbg !35
  %cusan_ptrInt162 = ptrtoint ptr %32 to i64, !dbg !35
  %cusan_isInvalidPtr163 = icmp uge i64 %cusan_ptrInt162, -9223372036854775808, !dbg !35
  %cusan_rawPtrInt164 = and i64 %cusan_ptrInt162, -1152640029630136321, !dbg !35
  %cusan_rawPtr165 = inttoptr i64 %cusan_rawPtrInt164 to ptr, !dbg !35
  %cusan_isLocalShifted166 = lshr i64 %cusan_ptrInt162, 48, !dbg !35
  %cusan_isLocal167 = and i64 %cusan_isLocalShifted166, 1, !dbg !35
  %cusan_dynOff168 = mul i64 %cusan_isLocal167, 8, !dbg !35
  %cusan_dynOff169 = add i64 %cusan_dynOff168, 41, !dbg !35
  %cusan_ptrEpoch170 = lshr i64 %cusan_ptrInt162, 54, !dbg !35
  %cusan_ptrEpochCast171 = trunc i64 %cusan_ptrEpoch170 to i8, !dbg !35
  %cusan_isEpochInvalid172 = icmp ugt i8 %cusan_ptrEpochCast171, %cusan_epochRem, !dbg !35
  %cusan_isLocali1173 = trunc i64 %cusan_isLocal167 to i1, !dbg !35
  %cusan_isEpochInvalidOrPtr174 = and i1 %cusan_isEpochInvalid172, %cusan_isLocali1173, !dbg !35
  %cusan_tagPart175 = lshr i64 %cusan_ptrInt162, %cusan_dynOff169, !dbg !35
  %cusan_tag176 = and i64 %cusan_tagPart175, 63, !dbg !35
  %cusan_alignMask177 = shl i64 8, %cusan_tag176, !dbg !35
  %cusan_alignMask178 = sub i64 %cusan_alignMask177, 1, !dbg !35
  %cusan_alignMask179 = xor i64 %cusan_alignMask178, -1, !dbg !35
  %cusan_alignedPtrInt180 = and i64 %cusan_rawPtrInt164, %cusan_alignMask179, !dbg !35
  %cusan_alignedPtr181 = inttoptr i64 %cusan_alignedPtrInt180 to ptr, !dbg !35
  %cusan_exactSize182 = load i64, ptr %cusan_alignedPtr181, align 8, !dbg !35
  %cusan_bound183 = add i64 %cusan_rawPtrInt164, 4, !dbg !35
  %cusan_sizeBound184 = add i64 %cusan_alignedPtrInt180, %cusan_exactSize182, !dbg !35
  %cusan_isInvalid185 = icmp ugt i64 %cusan_bound183, %cusan_sizeBound184, !dbg !35
  %cusan_accessOff186 = sub i64 %cusan_rawPtrInt164, %cusan_alignedPtrInt180, !dbg !35
  %cusan_isInvalidLeft187 = icmp slt i64 %cusan_accessOff186, 8, !dbg !35
  %cusan_isInvalid188 = or i1 %cusan_isInvalid185, %cusan_isInvalidLeft187, !dbg !35
  %cusan_isInvalidFinal189 = or i1 %cusan_isInvalid188, %cusan_isInvalidPtr163, !dbg !35
  %cusan_isInvalidOrEpoch190 = or i1 %cusan_isInvalidFinal189, %cusan_isEpochInvalidOrPtr174, !dbg !35
  br i1 %cusan_isInvalidOrEpoch190, label %cusan_warn191, label %mem.cont192, !dbg !35, !prof !19

mem.cont192:                                      ; preds = %cusan_warn191, %mem.cont161
  %33 = load i32, ptr %cusan_rawPtr165, align 4, !dbg !35, !tbaa !36, !cusan_instrumented !14
  %34 = icmp sgt i32 %33, 0, !dbg !39
  br i1 %34, label %35, label %.loopexit, !dbg !40

35:                                               ; preds = %mem.cont192
  %cusan_ptrInt193 = ptrtoint ptr %31 to i64, !dbg !41
  %cusan_isInvalidPtr194 = icmp uge i64 %cusan_ptrInt193, -9223372036854775808, !dbg !41
  %cusan_rawPtrInt195 = and i64 %cusan_ptrInt193, -1152640029630136321, !dbg !41
  %cusan_rawPtr196 = inttoptr i64 %cusan_rawPtrInt195 to ptr, !dbg !41
  %cusan_isLocalShifted197 = lshr i64 %cusan_ptrInt193, 48, !dbg !41
  %cusan_isLocal198 = and i64 %cusan_isLocalShifted197, 1, !dbg !41
  %cusan_dynOff199 = mul i64 %cusan_isLocal198, 8, !dbg !41
  %cusan_dynOff200 = add i64 %cusan_dynOff199, 41, !dbg !41
  %cusan_ptrEpoch201 = lshr i64 %cusan_ptrInt193, 54, !dbg !41
  %cusan_ptrEpochCast202 = trunc i64 %cusan_ptrEpoch201 to i8, !dbg !41
  %cusan_isEpochInvalid203 = icmp ugt i8 %cusan_ptrEpochCast202, %cusan_epochRem, !dbg !41
  %cusan_isLocali1204 = trunc i64 %cusan_isLocal198 to i1, !dbg !41
  %cusan_isEpochInvalidOrPtr205 = and i1 %cusan_isEpochInvalid203, %cusan_isLocali1204, !dbg !41
  %cusan_tagPart206 = lshr i64 %cusan_ptrInt193, %cusan_dynOff200, !dbg !41
  %cusan_tag207 = and i64 %cusan_tagPart206, 63, !dbg !41
  %cusan_alignMask208 = shl i64 8, %cusan_tag207, !dbg !41
  %cusan_alignMask209 = sub i64 %cusan_alignMask208, 1, !dbg !41
  %cusan_alignMask210 = xor i64 %cusan_alignMask209, -1, !dbg !41
  %cusan_alignedPtrInt211 = and i64 %cusan_rawPtrInt195, %cusan_alignMask210, !dbg !41
  %cusan_alignedPtr212 = inttoptr i64 %cusan_alignedPtrInt211 to ptr, !dbg !41
  %cusan_exactSize213 = load i64, ptr %cusan_alignedPtr212, align 8, !dbg !41
  %cusan_bound214 = add i64 %cusan_rawPtrInt195, 4, !dbg !41
  %cusan_sizeBound215 = add i64 %cusan_alignedPtrInt211, %cusan_exactSize213, !dbg !41
  %cusan_isInvalid216 = icmp ugt i64 %cusan_bound214, %cusan_sizeBound215, !dbg !41
  %cusan_accessOff217 = sub i64 %cusan_rawPtrInt195, %cusan_alignedPtrInt211, !dbg !41
  %cusan_isInvalidLeft218 = icmp slt i64 %cusan_accessOff217, 8, !dbg !41
  %cusan_isInvalid219 = or i1 %cusan_isInvalid216, %cusan_isInvalidLeft218, !dbg !41
  %cusan_isInvalidFinal220 = or i1 %cusan_isInvalid219, %cusan_isInvalidPtr194, !dbg !41
  %cusan_isInvalidOrEpoch221 = or i1 %cusan_isInvalidFinal220, %cusan_isEpochInvalidOrPtr205, !dbg !41
  br i1 %cusan_isInvalidOrEpoch221, label %cusan_warn222, label %mem.cont223, !dbg !41, !prof !19

mem.cont223:                                      ; preds = %cusan_warn222, %35
  %36 = load i32, ptr %cusan_rawPtr196, align 4, !dbg !41, !tbaa !42, !cusan_instrumented !14
  %37 = getelementptr inbounds i32, ptr %5, i64 %26
  %cusan_origPtrInt36 = ptrtoint ptr %5 to i64, !dbg !40
  %cusan_gepPtrInt37 = ptrtoint ptr %37 to i64, !dbg !40
  %cusan_isLocalShifted38 = lshr i64 %cusan_origPtrInt36, 48, !dbg !40
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !40
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !40
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !40
  %cusan_tagPart42 = lshr i64 %cusan_origPtrInt36, %cusan_dynOff41, !dbg !40
  %cusan_tag43 = and i64 %cusan_tagPart42, 63, !dbg !40
  %cusan_shiftBaseSize44 = add i64 %cusan_tag43, 3, !dbg !40
  %cusan_leastBits45 = xor i64 %cusan_origPtrInt36, %cusan_gepPtrInt37, !dbg !40
  %cusan_isInvalid46 = lshr i64 %cusan_leastBits45, %cusan_shiftBaseSize44, !dbg !40
  %cusan_isInvalidCmp47 = icmp ugt i64 %cusan_isInvalid46, 0, !dbg !40
  %cusan_isInvalidZExt48 = zext i1 %cusan_isInvalidCmp47 to i64, !dbg !40
  %cusan_isInvalidShifted49 = shl i64 %cusan_isInvalidZExt48, 63, !dbg !40
  %cusan_newGEPInt50 = or i64 %cusan_gepPtrInt37, %cusan_isInvalidShifted49, !dbg !40
  %cusan_newGEP51 = inttoptr i64 %cusan_newGEPInt50 to ptr, !dbg !40
  br label %38, !dbg !40

38:                                               ; preds = %56, %mem.cont223
  %39 = phi i32 [ %36, %mem.cont223 ], [ %57, %56 ]
  %40 = phi i32 [ %33, %mem.cont223 ], [ %58, %56 ]
  %41 = phi i32 [ %36, %mem.cont223 ], [ %59, %56 ]
  %42 = sext i32 %41 to i64, !dbg !43
  %43 = getelementptr inbounds i32, ptr %1, i64 %42, !dbg !43
  %cusan_origPtrInt52 = ptrtoint ptr %1 to i64, !dbg !43
  %cusan_gepPtrInt53 = ptrtoint ptr %43 to i64, !dbg !43
  %cusan_isLocalShifted54 = lshr i64 %cusan_origPtrInt52, 48, !dbg !43
  %cusan_isLocal55 = and i64 %cusan_isLocalShifted54, 1, !dbg !43
  %cusan_dynOff56 = mul i64 %cusan_isLocal55, 8, !dbg !43
  %cusan_dynOff57 = add i64 %cusan_dynOff56, 41, !dbg !43
  %cusan_tagPart58 = lshr i64 %cusan_origPtrInt52, %cusan_dynOff57, !dbg !43
  %cusan_tag59 = and i64 %cusan_tagPart58, 63, !dbg !43
  %cusan_shiftBaseSize60 = add i64 %cusan_tag59, 3, !dbg !43
  %cusan_leastBits61 = xor i64 %cusan_origPtrInt52, %cusan_gepPtrInt53, !dbg !43
  %cusan_isInvalid62 = lshr i64 %cusan_leastBits61, %cusan_shiftBaseSize60, !dbg !43
  %cusan_isInvalidCmp63 = icmp ugt i64 %cusan_isInvalid62, 0, !dbg !43
  %cusan_isInvalidZExt64 = zext i1 %cusan_isInvalidCmp63 to i64, !dbg !43
  %cusan_isInvalidShifted65 = shl i64 %cusan_isInvalidZExt64, 63, !dbg !43
  %cusan_newGEPInt66 = or i64 %cusan_gepPtrInt53, %cusan_isInvalidShifted65, !dbg !43
  %cusan_newGEP67 = inttoptr i64 %cusan_newGEPInt66 to ptr, !dbg !43
  %cusan_ptrInt224 = ptrtoint ptr %cusan_newGEP67 to i64, !dbg !43
  %cusan_isInvalidPtr225 = icmp uge i64 %cusan_ptrInt224, -9223372036854775808, !dbg !43
  %cusan_rawPtrInt226 = and i64 %cusan_ptrInt224, -1152640029630136321, !dbg !43
  %cusan_rawPtr227 = inttoptr i64 %cusan_rawPtrInt226 to ptr, !dbg !43
  %cusan_isLocalShifted228 = lshr i64 %cusan_ptrInt224, 48, !dbg !43
  %cusan_isLocal229 = and i64 %cusan_isLocalShifted228, 1, !dbg !43
  %cusan_dynOff230 = mul i64 %cusan_isLocal229, 8, !dbg !43
  %cusan_dynOff231 = add i64 %cusan_dynOff230, 41, !dbg !43
  %cusan_ptrEpoch232 = lshr i64 %cusan_ptrInt224, 54, !dbg !43
  %cusan_ptrEpochCast233 = trunc i64 %cusan_ptrEpoch232 to i8, !dbg !43
  %cusan_isEpochInvalid234 = icmp ugt i8 %cusan_ptrEpochCast233, %cusan_epochRem, !dbg !43
  %cusan_isLocali1235 = trunc i64 %cusan_isLocal229 to i1, !dbg !43
  %cusan_isEpochInvalidOrPtr236 = and i1 %cusan_isEpochInvalid234, %cusan_isLocali1235, !dbg !43
  %cusan_tagPart237 = lshr i64 %cusan_ptrInt224, %cusan_dynOff231, !dbg !43
  %cusan_tag238 = and i64 %cusan_tagPart237, 63, !dbg !43
  %cusan_alignMask239 = shl i64 8, %cusan_tag238, !dbg !43
  %cusan_alignMask240 = sub i64 %cusan_alignMask239, 1, !dbg !43
  %cusan_alignMask241 = xor i64 %cusan_alignMask240, -1, !dbg !43
  %cusan_alignedPtrInt242 = and i64 %cusan_rawPtrInt226, %cusan_alignMask241, !dbg !43
  %cusan_alignedPtr243 = inttoptr i64 %cusan_alignedPtrInt242 to ptr, !dbg !43
  %cusan_exactSize244 = load i64, ptr %cusan_alignedPtr243, align 8, !dbg !43
  %cusan_bound245 = add i64 %cusan_rawPtrInt226, 4, !dbg !43
  %cusan_sizeBound246 = add i64 %cusan_alignedPtrInt242, %cusan_exactSize244, !dbg !43
  %cusan_isInvalid247 = icmp ugt i64 %cusan_bound245, %cusan_sizeBound246, !dbg !43
  %cusan_accessOff248 = sub i64 %cusan_rawPtrInt226, %cusan_alignedPtrInt242, !dbg !43
  %cusan_isInvalidLeft249 = icmp slt i64 %cusan_accessOff248, 8, !dbg !43
  %cusan_isInvalid250 = or i1 %cusan_isInvalid247, %cusan_isInvalidLeft249, !dbg !43
  %cusan_isInvalidFinal251 = or i1 %cusan_isInvalid250, %cusan_isInvalidPtr225, !dbg !43
  %cusan_isInvalidOrEpoch252 = or i1 %cusan_isInvalidFinal251, %cusan_isEpochInvalidOrPtr236, !dbg !43
  br i1 %cusan_isInvalidOrEpoch252, label %cusan_warn253, label %mem.cont254, !dbg !43, !prof !19

mem.cont254:                                      ; preds = %cusan_warn253, %38
  %44 = load i32, ptr %cusan_rawPtr227, align 4, !dbg !43, !tbaa !44, !cusan_instrumented !14
  %45 = sext i32 %44 to i64, !dbg !45
  %46 = getelementptr inbounds i8, ptr %4, i64 %45, !dbg !45
  %cusan_origPtrInt68 = ptrtoint ptr %4 to i64, !dbg !45
  %cusan_gepPtrInt69 = ptrtoint ptr %46 to i64, !dbg !45
  %cusan_isLocalShifted70 = lshr i64 %cusan_origPtrInt68, 48, !dbg !45
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !45
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 8, !dbg !45
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !45
  %cusan_tagPart74 = lshr i64 %cusan_origPtrInt68, %cusan_dynOff73, !dbg !45
  %cusan_tag75 = and i64 %cusan_tagPart74, 63, !dbg !45
  %cusan_shiftBaseSize76 = add i64 %cusan_tag75, 3, !dbg !45
  %cusan_leastBits77 = xor i64 %cusan_origPtrInt68, %cusan_gepPtrInt69, !dbg !45
  %cusan_isInvalid78 = lshr i64 %cusan_leastBits77, %cusan_shiftBaseSize76, !dbg !45
  %cusan_isInvalidCmp79 = icmp ugt i64 %cusan_isInvalid78, 0, !dbg !45
  %cusan_isInvalidZExt80 = zext i1 %cusan_isInvalidCmp79 to i64, !dbg !45
  %cusan_isInvalidShifted81 = shl i64 %cusan_isInvalidZExt80, 63, !dbg !45
  %cusan_newGEPInt82 = or i64 %cusan_gepPtrInt69, %cusan_isInvalidShifted81, !dbg !45
  %cusan_newGEP83 = inttoptr i64 %cusan_newGEPInt82 to ptr, !dbg !45
  %cusan_ptrInt255 = ptrtoint ptr %cusan_newGEP83 to i64, !dbg !45
  %cusan_isInvalidPtr256 = icmp uge i64 %cusan_ptrInt255, -9223372036854775808, !dbg !45
  %cusan_rawPtrInt257 = and i64 %cusan_ptrInt255, -1152640029630136321, !dbg !45
  %cusan_rawPtr258 = inttoptr i64 %cusan_rawPtrInt257 to ptr, !dbg !45
  %cusan_isLocalShifted259 = lshr i64 %cusan_ptrInt255, 48, !dbg !45
  %cusan_isLocal260 = and i64 %cusan_isLocalShifted259, 1, !dbg !45
  %cusan_dynOff261 = mul i64 %cusan_isLocal260, 8, !dbg !45
  %cusan_dynOff262 = add i64 %cusan_dynOff261, 41, !dbg !45
  %cusan_ptrEpoch263 = lshr i64 %cusan_ptrInt255, 54, !dbg !45
  %cusan_ptrEpochCast264 = trunc i64 %cusan_ptrEpoch263 to i8, !dbg !45
  %cusan_isEpochInvalid265 = icmp ugt i8 %cusan_ptrEpochCast264, %cusan_epochRem, !dbg !45
  %cusan_isLocali1266 = trunc i64 %cusan_isLocal260 to i1, !dbg !45
  %cusan_isEpochInvalidOrPtr267 = and i1 %cusan_isEpochInvalid265, %cusan_isLocali1266, !dbg !45
  %cusan_tagPart268 = lshr i64 %cusan_ptrInt255, %cusan_dynOff262, !dbg !45
  %cusan_tag269 = and i64 %cusan_tagPart268, 63, !dbg !45
  %cusan_alignMask270 = shl i64 8, %cusan_tag269, !dbg !45
  %cusan_alignMask271 = sub i64 %cusan_alignMask270, 1, !dbg !45
  %cusan_alignMask272 = xor i64 %cusan_alignMask271, -1, !dbg !45
  %cusan_alignedPtrInt273 = and i64 %cusan_rawPtrInt257, %cusan_alignMask272, !dbg !45
  %cusan_alignedPtr274 = inttoptr i64 %cusan_alignedPtrInt273 to ptr, !dbg !45
  %cusan_exactSize275 = load i64, ptr %cusan_alignedPtr274, align 8, !dbg !45
  %cusan_bound276 = add i64 %cusan_rawPtrInt257, 1, !dbg !45
  %cusan_sizeBound277 = add i64 %cusan_alignedPtrInt273, %cusan_exactSize275, !dbg !45
  %cusan_isInvalid278 = icmp ugt i64 %cusan_bound276, %cusan_sizeBound277, !dbg !45
  %cusan_accessOff279 = sub i64 %cusan_rawPtrInt257, %cusan_alignedPtrInt273, !dbg !45
  %cusan_isInvalidLeft280 = icmp slt i64 %cusan_accessOff279, 8, !dbg !45
  %cusan_isInvalid281 = or i1 %cusan_isInvalid278, %cusan_isInvalidLeft280, !dbg !45
  %cusan_isInvalidFinal282 = or i1 %cusan_isInvalid281, %cusan_isInvalidPtr256, !dbg !45
  %cusan_isInvalidOrEpoch283 = or i1 %cusan_isInvalidFinal282, %cusan_isEpochInvalidOrPtr267, !dbg !45
  br i1 %cusan_isInvalidOrEpoch283, label %cusan_warn284, label %mem.cont285, !dbg !45, !prof !19

mem.cont285:                                      ; preds = %cusan_warn284, %mem.cont254
  %47 = load i8, ptr %cusan_rawPtr258, align 1, !dbg !45, !tbaa !28, !range !32, !noundef !14, !cusan_instrumented !14
  %48 = trunc nuw i8 %47 to i1, !dbg !45
  br i1 %48, label %56, label %49, !dbg !46

49:                                               ; preds = %mem.cont285
  %50 = getelementptr inbounds i8, ptr %3, i64 %45
  %cusan_origPtrInt84 = ptrtoint ptr %3 to i64
  %cusan_gepPtrInt85 = ptrtoint ptr %50 to i64
  %cusan_isLocalShifted86 = lshr i64 %cusan_origPtrInt84, 48
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41
  %cusan_tagPart90 = lshr i64 %cusan_origPtrInt84, %cusan_dynOff89
  %cusan_tag91 = and i64 %cusan_tagPart90, 63
  %cusan_shiftBaseSize92 = add i64 %cusan_tag91, 3
  %cusan_leastBits93 = xor i64 %cusan_origPtrInt84, %cusan_gepPtrInt85
  %cusan_isInvalid94 = lshr i64 %cusan_leastBits93, %cusan_shiftBaseSize92
  %cusan_isInvalidCmp95 = icmp ugt i64 %cusan_isInvalid94, 0
  %cusan_isInvalidZExt96 = zext i1 %cusan_isInvalidCmp95 to i64
  %cusan_isInvalidShifted97 = shl i64 %cusan_isInvalidZExt96, 63
  %cusan_newGEPInt98 = or i64 %cusan_gepPtrInt85, %cusan_isInvalidShifted97
  %cusan_newGEP99 = inttoptr i64 %cusan_newGEPInt98 to ptr
  %51 = getelementptr inbounds i32, ptr %5, i64 %45
  %cusan_origPtrInt100 = ptrtoint ptr %5 to i64, !dbg !47
  %cusan_gepPtrInt101 = ptrtoint ptr %51 to i64, !dbg !47
  %cusan_isLocalShifted102 = lshr i64 %cusan_origPtrInt100, 48, !dbg !47
  %cusan_isLocal103 = and i64 %cusan_isLocalShifted102, 1, !dbg !47
  %cusan_dynOff104 = mul i64 %cusan_isLocal103, 8, !dbg !47
  %cusan_dynOff105 = add i64 %cusan_dynOff104, 41, !dbg !47
  %cusan_tagPart106 = lshr i64 %cusan_origPtrInt100, %cusan_dynOff105, !dbg !47
  %cusan_tag107 = and i64 %cusan_tagPart106, 63, !dbg !47
  %cusan_shiftBaseSize108 = add i64 %cusan_tag107, 3, !dbg !47
  %cusan_leastBits109 = xor i64 %cusan_origPtrInt100, %cusan_gepPtrInt101, !dbg !47
  %cusan_isInvalid110 = lshr i64 %cusan_leastBits109, %cusan_shiftBaseSize108, !dbg !47
  %cusan_isInvalidCmp111 = icmp ugt i64 %cusan_isInvalid110, 0, !dbg !47
  %cusan_isInvalidZExt112 = zext i1 %cusan_isInvalidCmp111 to i64, !dbg !47
  %cusan_isInvalidShifted113 = shl i64 %cusan_isInvalidZExt112, 63, !dbg !47
  %cusan_newGEPInt114 = or i64 %cusan_gepPtrInt101, %cusan_isInvalidShifted113, !dbg !47
  %cusan_newGEP115 = inttoptr i64 %cusan_newGEPInt114 to ptr, !dbg !47
  %cusan_ptrInt286 = ptrtoint ptr %cusan_newGEP51 to i64, !dbg !47
  %cusan_isInvalidPtr287 = icmp uge i64 %cusan_ptrInt286, -9223372036854775808, !dbg !47
  %cusan_rawPtrInt288 = and i64 %cusan_ptrInt286, -1152640029630136321, !dbg !47
  %cusan_rawPtr289 = inttoptr i64 %cusan_rawPtrInt288 to ptr, !dbg !47
  %cusan_isLocalShifted290 = lshr i64 %cusan_ptrInt286, 48, !dbg !47
  %cusan_isLocal291 = and i64 %cusan_isLocalShifted290, 1, !dbg !47
  %cusan_dynOff292 = mul i64 %cusan_isLocal291, 8, !dbg !47
  %cusan_dynOff293 = add i64 %cusan_dynOff292, 41, !dbg !47
  %cusan_ptrEpoch294 = lshr i64 %cusan_ptrInt286, 54, !dbg !47
  %cusan_ptrEpochCast295 = trunc i64 %cusan_ptrEpoch294 to i8, !dbg !47
  %cusan_isEpochInvalid296 = icmp ugt i8 %cusan_ptrEpochCast295, %cusan_epochRem, !dbg !47
  %cusan_isLocali1297 = trunc i64 %cusan_isLocal291 to i1, !dbg !47
  %cusan_isEpochInvalidOrPtr298 = and i1 %cusan_isEpochInvalid296, %cusan_isLocali1297, !dbg !47
  %cusan_tagPart299 = lshr i64 %cusan_ptrInt286, %cusan_dynOff293, !dbg !47
  %cusan_tag300 = and i64 %cusan_tagPart299, 63, !dbg !47
  %cusan_alignMask301 = shl i64 8, %cusan_tag300, !dbg !47
  %cusan_alignMask302 = sub i64 %cusan_alignMask301, 1, !dbg !47
  %cusan_alignMask303 = xor i64 %cusan_alignMask302, -1, !dbg !47
  %cusan_alignedPtrInt304 = and i64 %cusan_rawPtrInt288, %cusan_alignMask303, !dbg !47
  %cusan_alignedPtr305 = inttoptr i64 %cusan_alignedPtrInt304 to ptr, !dbg !47
  %cusan_exactSize306 = load i64, ptr %cusan_alignedPtr305, align 8, !dbg !47
  %cusan_bound307 = add i64 %cusan_rawPtrInt288, 4, !dbg !47
  %cusan_sizeBound308 = add i64 %cusan_alignedPtrInt304, %cusan_exactSize306, !dbg !47
  %cusan_isInvalid309 = icmp ugt i64 %cusan_bound307, %cusan_sizeBound308, !dbg !47
  %cusan_accessOff310 = sub i64 %cusan_rawPtrInt288, %cusan_alignedPtrInt304, !dbg !47
  %cusan_isInvalidLeft311 = icmp slt i64 %cusan_accessOff310, 8, !dbg !47
  %cusan_isInvalid312 = or i1 %cusan_isInvalid309, %cusan_isInvalidLeft311, !dbg !47
  %cusan_isInvalidFinal313 = or i1 %cusan_isInvalid312, %cusan_isInvalidPtr287, !dbg !47
  %cusan_isInvalidOrEpoch314 = or i1 %cusan_isInvalidFinal313, %cusan_isEpochInvalidOrPtr298, !dbg !47
  br i1 %cusan_isInvalidOrEpoch314, label %cusan_warn315, label %mem.cont316, !dbg !47, !prof !19

mem.cont316:                                      ; preds = %cusan_warn315, %49
  %52 = load i32, ptr %cusan_rawPtr289, align 4, !dbg !47, !tbaa !44, !cusan_instrumented !14
  %53 = add nsw i32 %52, 1, !dbg !48
  %cusan_ptrInt317 = ptrtoint ptr %cusan_newGEP115 to i64, !dbg !49
  %cusan_isInvalidPtr318 = icmp uge i64 %cusan_ptrInt317, -9223372036854775808, !dbg !49
  %cusan_rawPtrInt319 = and i64 %cusan_ptrInt317, -1152640029630136321, !dbg !49
  %cusan_rawPtr320 = inttoptr i64 %cusan_rawPtrInt319 to ptr, !dbg !49
  %cusan_isLocalShifted321 = lshr i64 %cusan_ptrInt317, 48, !dbg !49
  %cusan_isLocal322 = and i64 %cusan_isLocalShifted321, 1, !dbg !49
  %cusan_dynOff323 = mul i64 %cusan_isLocal322, 8, !dbg !49
  %cusan_dynOff324 = add i64 %cusan_dynOff323, 41, !dbg !49
  %cusan_ptrEpoch325 = lshr i64 %cusan_ptrInt317, 54, !dbg !49
  %cusan_ptrEpochCast326 = trunc i64 %cusan_ptrEpoch325 to i8, !dbg !49
  %cusan_isEpochInvalid327 = icmp ugt i8 %cusan_ptrEpochCast326, %cusan_epochRem, !dbg !49
  %cusan_isLocali1328 = trunc i64 %cusan_isLocal322 to i1, !dbg !49
  %cusan_isEpochInvalidOrPtr329 = and i1 %cusan_isEpochInvalid327, %cusan_isLocali1328, !dbg !49
  %cusan_tagPart330 = lshr i64 %cusan_ptrInt317, %cusan_dynOff324, !dbg !49
  %cusan_tag331 = and i64 %cusan_tagPart330, 63, !dbg !49
  %cusan_alignMask332 = shl i64 8, %cusan_tag331, !dbg !49
  %cusan_alignMask333 = sub i64 %cusan_alignMask332, 1, !dbg !49
  %cusan_alignMask334 = xor i64 %cusan_alignMask333, -1, !dbg !49
  %cusan_alignedPtrInt335 = and i64 %cusan_rawPtrInt319, %cusan_alignMask334, !dbg !49
  %cusan_alignedPtr336 = inttoptr i64 %cusan_alignedPtrInt335 to ptr, !dbg !49
  %cusan_exactSize337 = load i64, ptr %cusan_alignedPtr336, align 8, !dbg !49
  %cusan_bound338 = add i64 %cusan_rawPtrInt319, 4, !dbg !49
  %cusan_sizeBound339 = add i64 %cusan_alignedPtrInt335, %cusan_exactSize337, !dbg !49
  %cusan_isInvalid340 = icmp ugt i64 %cusan_bound338, %cusan_sizeBound339, !dbg !49
  %cusan_accessOff341 = sub i64 %cusan_rawPtrInt319, %cusan_alignedPtrInt335, !dbg !49
  %cusan_isInvalidLeft342 = icmp slt i64 %cusan_accessOff341, 8, !dbg !49
  %cusan_isInvalid343 = or i1 %cusan_isInvalid340, %cusan_isInvalidLeft342, !dbg !49
  %cusan_isInvalidFinal344 = or i1 %cusan_isInvalid343, %cusan_isInvalidPtr318, !dbg !49
  %cusan_isInvalidOrEpoch345 = or i1 %cusan_isInvalidFinal344, %cusan_isEpochInvalidOrPtr329, !dbg !49
  br i1 %cusan_isInvalidOrEpoch345, label %cusan_warn346, label %mem.cont347, !dbg !49, !prof !19

mem.cont347:                                      ; preds = %cusan_warn346, %mem.cont316
  store i32 %53, ptr %cusan_rawPtr320, align 4, !dbg !49, !tbaa !44, !cusan_instrumented !14
  %cusan_ptrInt348 = ptrtoint ptr %cusan_newGEP99 to i64, !dbg !50
  %cusan_isInvalidPtr349 = icmp uge i64 %cusan_ptrInt348, -9223372036854775808, !dbg !50
  %cusan_rawPtrInt350 = and i64 %cusan_ptrInt348, -1152640029630136321, !dbg !50
  %cusan_rawPtr351 = inttoptr i64 %cusan_rawPtrInt350 to ptr, !dbg !50
  %cusan_isLocalShifted352 = lshr i64 %cusan_ptrInt348, 48, !dbg !50
  %cusan_isLocal353 = and i64 %cusan_isLocalShifted352, 1, !dbg !50
  %cusan_dynOff354 = mul i64 %cusan_isLocal353, 8, !dbg !50
  %cusan_dynOff355 = add i64 %cusan_dynOff354, 41, !dbg !50
  %cusan_ptrEpoch356 = lshr i64 %cusan_ptrInt348, 54, !dbg !50
  %cusan_ptrEpochCast357 = trunc i64 %cusan_ptrEpoch356 to i8, !dbg !50
  %cusan_isEpochInvalid358 = icmp ugt i8 %cusan_ptrEpochCast357, %cusan_epochRem, !dbg !50
  %cusan_isLocali1359 = trunc i64 %cusan_isLocal353 to i1, !dbg !50
  %cusan_isEpochInvalidOrPtr360 = and i1 %cusan_isEpochInvalid358, %cusan_isLocali1359, !dbg !50
  %cusan_tagPart361 = lshr i64 %cusan_ptrInt348, %cusan_dynOff355, !dbg !50
  %cusan_tag362 = and i64 %cusan_tagPart361, 63, !dbg !50
  %cusan_alignMask363 = shl i64 8, %cusan_tag362, !dbg !50
  %cusan_alignMask364 = sub i64 %cusan_alignMask363, 1, !dbg !50
  %cusan_alignMask365 = xor i64 %cusan_alignMask364, -1, !dbg !50
  %cusan_alignedPtrInt366 = and i64 %cusan_rawPtrInt350, %cusan_alignMask365, !dbg !50
  %cusan_alignedPtr367 = inttoptr i64 %cusan_alignedPtrInt366 to ptr, !dbg !50
  %cusan_exactSize368 = load i64, ptr %cusan_alignedPtr367, align 8, !dbg !50
  %cusan_bound369 = add i64 %cusan_rawPtrInt350, 1, !dbg !50
  %cusan_sizeBound370 = add i64 %cusan_alignedPtrInt366, %cusan_exactSize368, !dbg !50
  %cusan_isInvalid371 = icmp ugt i64 %cusan_bound369, %cusan_sizeBound370, !dbg !50
  %cusan_accessOff372 = sub i64 %cusan_rawPtrInt350, %cusan_alignedPtrInt366, !dbg !50
  %cusan_isInvalidLeft373 = icmp slt i64 %cusan_accessOff372, 8, !dbg !50
  %cusan_isInvalid374 = or i1 %cusan_isInvalid371, %cusan_isInvalidLeft373, !dbg !50
  %cusan_isInvalidFinal375 = or i1 %cusan_isInvalid374, %cusan_isInvalidPtr349, !dbg !50
  %cusan_isInvalidOrEpoch376 = or i1 %cusan_isInvalidFinal375, %cusan_isEpochInvalidOrPtr360, !dbg !50
  br i1 %cusan_isInvalidOrEpoch376, label %cusan_warn377, label %mem.cont378, !dbg !50, !prof !19

mem.cont378:                                      ; preds = %cusan_warn377, %mem.cont347
  store i8 1, ptr %cusan_rawPtr351, align 1, !dbg !50, !tbaa !28, !cusan_instrumented !14
  %cusan_ptrInt379 = ptrtoint ptr %cusan_newGEP35 to i64, !dbg !35
  %cusan_isInvalidPtr380 = icmp uge i64 %cusan_ptrInt379, -9223372036854775808, !dbg !35
  %cusan_rawPtrInt381 = and i64 %cusan_ptrInt379, -1152640029630136321, !dbg !35
  %cusan_rawPtr382 = inttoptr i64 %cusan_rawPtrInt381 to ptr, !dbg !35
  %cusan_isLocalShifted383 = lshr i64 %cusan_ptrInt379, 48, !dbg !35
  %cusan_isLocal384 = and i64 %cusan_isLocalShifted383, 1, !dbg !35
  %cusan_dynOff385 = mul i64 %cusan_isLocal384, 8, !dbg !35
  %cusan_dynOff386 = add i64 %cusan_dynOff385, 41, !dbg !35
  %cusan_ptrEpoch387 = lshr i64 %cusan_ptrInt379, 54, !dbg !35
  %cusan_ptrEpochCast388 = trunc i64 %cusan_ptrEpoch387 to i8, !dbg !35
  %cusan_isEpochInvalid389 = icmp ugt i8 %cusan_ptrEpochCast388, %cusan_epochRem, !dbg !35
  %cusan_isLocali1390 = trunc i64 %cusan_isLocal384 to i1, !dbg !35
  %cusan_isEpochInvalidOrPtr391 = and i1 %cusan_isEpochInvalid389, %cusan_isLocali1390, !dbg !35
  %cusan_tagPart392 = lshr i64 %cusan_ptrInt379, %cusan_dynOff386, !dbg !35
  %cusan_tag393 = and i64 %cusan_tagPart392, 63, !dbg !35
  %cusan_alignMask394 = shl i64 8, %cusan_tag393, !dbg !35
  %cusan_alignMask395 = sub i64 %cusan_alignMask394, 1, !dbg !35
  %cusan_alignMask396 = xor i64 %cusan_alignMask395, -1, !dbg !35
  %cusan_alignedPtrInt397 = and i64 %cusan_rawPtrInt381, %cusan_alignMask396, !dbg !35
  %cusan_alignedPtr398 = inttoptr i64 %cusan_alignedPtrInt397 to ptr, !dbg !35
  %cusan_exactSize399 = load i64, ptr %cusan_alignedPtr398, align 8, !dbg !35
  %cusan_bound400 = add i64 %cusan_rawPtrInt381, 4, !dbg !35
  %cusan_sizeBound401 = add i64 %cusan_alignedPtrInt397, %cusan_exactSize399, !dbg !35
  %cusan_isInvalid402 = icmp ugt i64 %cusan_bound400, %cusan_sizeBound401, !dbg !35
  %cusan_accessOff403 = sub i64 %cusan_rawPtrInt381, %cusan_alignedPtrInt397, !dbg !35
  %cusan_isInvalidLeft404 = icmp slt i64 %cusan_accessOff403, 8, !dbg !35
  %cusan_isInvalid405 = or i1 %cusan_isInvalid402, %cusan_isInvalidLeft404, !dbg !35
  %cusan_isInvalidFinal406 = or i1 %cusan_isInvalid405, %cusan_isInvalidPtr380, !dbg !35
  %cusan_isInvalidOrEpoch407 = or i1 %cusan_isInvalidFinal406, %cusan_isEpochInvalidOrPtr391, !dbg !35
  br i1 %cusan_isInvalidOrEpoch407, label %cusan_warn408, label %mem.cont409, !dbg !35, !prof !19

mem.cont409:                                      ; preds = %cusan_warn408, %mem.cont378
  %54 = load i32, ptr %cusan_rawPtr382, align 4, !dbg !35, !tbaa !36, !cusan_instrumented !14
  %cusan_ptrInt410 = ptrtoint ptr %cusan_newGEP19 to i64, !dbg !51
  %cusan_isInvalidPtr411 = icmp uge i64 %cusan_ptrInt410, -9223372036854775808, !dbg !51
  %cusan_rawPtrInt412 = and i64 %cusan_ptrInt410, -1152640029630136321, !dbg !51
  %cusan_rawPtr413 = inttoptr i64 %cusan_rawPtrInt412 to ptr, !dbg !51
  %cusan_isLocalShifted414 = lshr i64 %cusan_ptrInt410, 48, !dbg !51
  %cusan_isLocal415 = and i64 %cusan_isLocalShifted414, 1, !dbg !51
  %cusan_dynOff416 = mul i64 %cusan_isLocal415, 8, !dbg !51
  %cusan_dynOff417 = add i64 %cusan_dynOff416, 41, !dbg !51
  %cusan_ptrEpoch418 = lshr i64 %cusan_ptrInt410, 54, !dbg !51
  %cusan_ptrEpochCast419 = trunc i64 %cusan_ptrEpoch418 to i8, !dbg !51
  %cusan_isEpochInvalid420 = icmp ugt i8 %cusan_ptrEpochCast419, %cusan_epochRem, !dbg !51
  %cusan_isLocali1421 = trunc i64 %cusan_isLocal415 to i1, !dbg !51
  %cusan_isEpochInvalidOrPtr422 = and i1 %cusan_isEpochInvalid420, %cusan_isLocali1421, !dbg !51
  %cusan_tagPart423 = lshr i64 %cusan_ptrInt410, %cusan_dynOff417, !dbg !51
  %cusan_tag424 = and i64 %cusan_tagPart423, 63, !dbg !51
  %cusan_alignMask425 = shl i64 8, %cusan_tag424, !dbg !51
  %cusan_alignMask426 = sub i64 %cusan_alignMask425, 1, !dbg !51
  %cusan_alignMask427 = xor i64 %cusan_alignMask426, -1, !dbg !51
  %cusan_alignedPtrInt428 = and i64 %cusan_rawPtrInt412, %cusan_alignMask427, !dbg !51
  %cusan_alignedPtr429 = inttoptr i64 %cusan_alignedPtrInt428 to ptr, !dbg !51
  %cusan_exactSize430 = load i64, ptr %cusan_alignedPtr429, align 8, !dbg !51
  %cusan_bound431 = add i64 %cusan_rawPtrInt412, 4, !dbg !51
  %cusan_sizeBound432 = add i64 %cusan_alignedPtrInt428, %cusan_exactSize430, !dbg !51
  %cusan_isInvalid433 = icmp ugt i64 %cusan_bound431, %cusan_sizeBound432, !dbg !51
  %cusan_accessOff434 = sub i64 %cusan_rawPtrInt412, %cusan_alignedPtrInt428, !dbg !51
  %cusan_isInvalidLeft435 = icmp slt i64 %cusan_accessOff434, 8, !dbg !51
  %cusan_isInvalid436 = or i1 %cusan_isInvalid433, %cusan_isInvalidLeft435, !dbg !51
  %cusan_isInvalidFinal437 = or i1 %cusan_isInvalid436, %cusan_isInvalidPtr411, !dbg !51
  %cusan_isInvalidOrEpoch438 = or i1 %cusan_isInvalidFinal437, %cusan_isEpochInvalidOrPtr422, !dbg !51
  br i1 %cusan_isInvalidOrEpoch438, label %cusan_warn439, label %mem.cont440, !dbg !51, !prof !19

mem.cont440:                                      ; preds = %cusan_warn439, %mem.cont409
  %55 = load i32, ptr %cusan_rawPtr413, align 4, !dbg !51, !tbaa !42, !cusan_instrumented !14
  br label %56, !dbg !52

56:                                               ; preds = %mem.cont440, %mem.cont285
  %57 = phi i32 [ %55, %mem.cont440 ], [ %39, %mem.cont285 ], !dbg !51
  %58 = phi i32 [ %54, %mem.cont440 ], [ %40, %mem.cont285 ], !dbg !35
  %59 = add nsw i32 %41, 1, !dbg !53
  %60 = add nsw i32 %58, %57, !dbg !54
  %61 = icmp slt i32 %59, %60, !dbg !39
  br i1 %61, label %38, label %.loopexit.loopexit, !dbg !40, !llvm.loop !55

.loopexit.loopexit:                               ; preds = %56
  br label %.loopexit, !dbg !58

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont192, %mem.cont130, %mem.cont
  ret void, !dbg !58

cusan_warn:                                       ; preds = %7
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !15, !cusan_instrumented !14
  br label %mem.cont, !dbg !15

cusan_warn129:                                    ; preds = %25
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !27, !cusan_instrumented !14
  br label %mem.cont130, !dbg !27

cusan_warn160:                                    ; preds = %30
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !33, !cusan_instrumented !14
  br label %mem.cont161, !dbg !33

cusan_warn191:                                    ; preds = %mem.cont161
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !35, !cusan_instrumented !14
  br label %mem.cont192, !dbg !35

cusan_warn222:                                    ; preds = %35
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !41, !cusan_instrumented !14
  br label %mem.cont223, !dbg !41

cusan_warn253:                                    ; preds = %38
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !14
  br label %mem.cont254, !dbg !43

cusan_warn284:                                    ; preds = %mem.cont254
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !45, !cusan_instrumented !14
  br label %mem.cont285, !dbg !45

cusan_warn315:                                    ; preds = %49
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !47, !cusan_instrumented !14
  br label %mem.cont316, !dbg !47

cusan_warn346:                                    ; preds = %mem.cont316
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !49, !cusan_instrumented !14
  br label %mem.cont347, !dbg !49

cusan_warn377:                                    ; preds = %mem.cont347
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !50, !cusan_instrumented !14
  br label %mem.cont378, !dbg !50

cusan_warn408:                                    ; preds = %mem.cont378
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !35, !cusan_instrumented !14
  br label %mem.cont409, !dbg !35

cusan_warn439:                                    ; preds = %mem.cont409
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !14
  br label %mem.cont440, !dbg !51
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z7Kernel2PbS_S_S_i(ptr noundef writeonly captures(none) %0, ptr noundef captures(none) %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4) local_unnamed_addr #1 !dbg !59 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !61
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !61
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !61
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !61
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !61
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !61
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !61
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !61
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !61
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !61
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !61
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !61
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !61
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !61
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !61
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !61
  %8 = add i32 %7, %6, !dbg !61
  %9 = add i32 %cusan_tid_x, %8, !dbg !61
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !61
  %11 = mul i32 %cusan_blk_z, %10, !dbg !61
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !61
  %13 = add i32 %12, %11, !dbg !61
  %14 = add i32 %cusan_blk_x, %13, !dbg !61
  %15 = mul i32 %14, %blockSize, !dbg !61
  %16 = add i32 %9, %15, !dbg !61
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !61
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !61
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !61
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !61
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !61
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !61
  %17 = add i64 %cusan_lowerV, 1, !dbg !61
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !61
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !61
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !61
  %cusan_isInvalid34 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !61
  br i1 %cusan_isInvalid34, label %cusan_warn, label %mem.cont, !dbg !61, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !61
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !61
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !61
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !61
  %19 = shl i32 %18, 9, !dbg !63
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !64
  %21 = add i32 %19, %20, !dbg !66
  %22 = icmp slt i32 %21, %4, !dbg !67
  br i1 %22, label %23, label %31, !dbg !68

23:                                               ; preds = %mem.cont
  %24 = sext i32 %21 to i64, !dbg !69
  %25 = getelementptr inbounds i8, ptr %1, i64 %24, !dbg !69
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !69
  %cusan_gepPtrInt = ptrtoint ptr %25 to i64, !dbg !69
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
  %cusan_ptrInt = ptrtoint ptr %25 to i64, !dbg !69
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
  %cusan_bound = add i64 %cusan_rawPtrInt, 1, !dbg !69
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !69
  %cusan_isInvalid43 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !69
  %cusan_accessOff44 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !69
  %cusan_isInvalidLeft45 = icmp slt i64 %cusan_accessOff44, 8, !dbg !69
  %cusan_isInvalid46 = or i1 %cusan_isInvalid43, %cusan_isInvalidLeft45, !dbg !69
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid46, %cusan_isInvalidPtr, !dbg !69
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !69
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn47, label %mem.cont48, !dbg !69, !prof !19

mem.cont48:                                       ; preds = %cusan_warn47, %23
  %26 = load i8, ptr %cusan_rawPtr, align 1, !dbg !69, !tbaa !28, !range !32, !noundef !14, !cusan_instrumented !14
  %27 = trunc nuw i8 %26 to i1, !dbg !69
  br i1 %27, label %28, label %31, !dbg !68

28:                                               ; preds = %mem.cont48
  %29 = getelementptr inbounds i8, ptr %2, i64 %24
  %cusan_origPtrInt2 = ptrtoint ptr %2 to i64
  %cusan_gepPtrInt3 = ptrtoint ptr %29 to i64
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7
  %cusan_tag9 = and i64 %cusan_tagPart8, 63
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr
  %30 = getelementptr inbounds i8, ptr %0, i64 %24
  %cusan_origPtrInt18 = ptrtoint ptr %0 to i64, !dbg !70
  %cusan_gepPtrInt19 = ptrtoint ptr %30 to i64, !dbg !70
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !70
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !70
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !70
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !70
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !70
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !70
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !70
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !70
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !70
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !70
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !70
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !70
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !70
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !70
  %cusan_ptrInt49 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !70
  %cusan_isInvalidPtr50 = icmp uge i64 %cusan_ptrInt49, -9223372036854775808, !dbg !70
  %cusan_rawPtrInt51 = and i64 %cusan_ptrInt49, -1152640029630136321, !dbg !70
  %cusan_rawPtr52 = inttoptr i64 %cusan_rawPtrInt51 to ptr, !dbg !70
  %cusan_isLocalShifted53 = lshr i64 %cusan_ptrInt49, 48, !dbg !70
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !70
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !70
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !70
  %cusan_ptrEpoch57 = lshr i64 %cusan_ptrInt49, 54, !dbg !70
  %cusan_ptrEpochCast58 = trunc i64 %cusan_ptrEpoch57 to i8, !dbg !70
  %cusan_isEpochInvalid59 = icmp ugt i8 %cusan_ptrEpochCast58, %cusan_epochRem, !dbg !70
  %cusan_isLocali160 = trunc i64 %cusan_isLocal54 to i1, !dbg !70
  %cusan_isEpochInvalidOrPtr61 = and i1 %cusan_isEpochInvalid59, %cusan_isLocali160, !dbg !70
  %cusan_tagPart62 = lshr i64 %cusan_ptrInt49, %cusan_dynOff56, !dbg !70
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !70
  %cusan_alignMask64 = shl i64 8, %cusan_tag63, !dbg !70
  %cusan_alignMask65 = sub i64 %cusan_alignMask64, 1, !dbg !70
  %cusan_alignMask66 = xor i64 %cusan_alignMask65, -1, !dbg !70
  %cusan_alignedPtrInt67 = and i64 %cusan_rawPtrInt51, %cusan_alignMask66, !dbg !70
  %cusan_alignedPtr68 = inttoptr i64 %cusan_alignedPtrInt67 to ptr, !dbg !70
  %cusan_exactSize69 = load i64, ptr %cusan_alignedPtr68, align 8, !dbg !70
  %cusan_bound70 = add i64 %cusan_rawPtrInt51, 1, !dbg !70
  %cusan_sizeBound71 = add i64 %cusan_alignedPtrInt67, %cusan_exactSize69, !dbg !70
  %cusan_isInvalid72 = icmp ugt i64 %cusan_bound70, %cusan_sizeBound71, !dbg !70
  %cusan_accessOff73 = sub i64 %cusan_rawPtrInt51, %cusan_alignedPtrInt67, !dbg !70
  %cusan_isInvalidLeft74 = icmp slt i64 %cusan_accessOff73, 8, !dbg !70
  %cusan_isInvalid75 = or i1 %cusan_isInvalid72, %cusan_isInvalidLeft74, !dbg !70
  %cusan_isInvalidFinal76 = or i1 %cusan_isInvalid75, %cusan_isInvalidPtr50, !dbg !70
  %cusan_isInvalidOrEpoch77 = or i1 %cusan_isInvalidFinal76, %cusan_isEpochInvalidOrPtr61, !dbg !70
  br i1 %cusan_isInvalidOrEpoch77, label %cusan_warn78, label %mem.cont79, !dbg !70, !prof !19

mem.cont79:                                       ; preds = %cusan_warn78, %28
  store i8 1, ptr %cusan_rawPtr52, align 1, !dbg !70, !tbaa !28, !cusan_instrumented !14
  %cusan_ptrInt80 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !71
  %cusan_isInvalidPtr81 = icmp uge i64 %cusan_ptrInt80, -9223372036854775808, !dbg !71
  %cusan_rawPtrInt82 = and i64 %cusan_ptrInt80, -1152640029630136321, !dbg !71
  %cusan_rawPtr83 = inttoptr i64 %cusan_rawPtrInt82 to ptr, !dbg !71
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt80, 48, !dbg !71
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !71
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !71
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !71
  %cusan_ptrEpoch88 = lshr i64 %cusan_ptrInt80, 54, !dbg !71
  %cusan_ptrEpochCast89 = trunc i64 %cusan_ptrEpoch88 to i8, !dbg !71
  %cusan_isEpochInvalid90 = icmp ugt i8 %cusan_ptrEpochCast89, %cusan_epochRem, !dbg !71
  %cusan_isLocali191 = trunc i64 %cusan_isLocal85 to i1, !dbg !71
  %cusan_isEpochInvalidOrPtr92 = and i1 %cusan_isEpochInvalid90, %cusan_isLocali191, !dbg !71
  %cusan_tagPart93 = lshr i64 %cusan_ptrInt80, %cusan_dynOff87, !dbg !71
  %cusan_tag94 = and i64 %cusan_tagPart93, 63, !dbg !71
  %cusan_alignMask95 = shl i64 8, %cusan_tag94, !dbg !71
  %cusan_alignMask96 = sub i64 %cusan_alignMask95, 1, !dbg !71
  %cusan_alignMask97 = xor i64 %cusan_alignMask96, -1, !dbg !71
  %cusan_alignedPtrInt98 = and i64 %cusan_rawPtrInt82, %cusan_alignMask97, !dbg !71
  %cusan_alignedPtr99 = inttoptr i64 %cusan_alignedPtrInt98 to ptr, !dbg !71
  %cusan_exactSize100 = load i64, ptr %cusan_alignedPtr99, align 8, !dbg !71
  %cusan_bound101 = add i64 %cusan_rawPtrInt82, 1, !dbg !71
  %cusan_sizeBound102 = add i64 %cusan_alignedPtrInt98, %cusan_exactSize100, !dbg !71
  %cusan_isInvalid103 = icmp ugt i64 %cusan_bound101, %cusan_sizeBound102, !dbg !71
  %cusan_accessOff104 = sub i64 %cusan_rawPtrInt82, %cusan_alignedPtrInt98, !dbg !71
  %cusan_isInvalidLeft105 = icmp slt i64 %cusan_accessOff104, 8, !dbg !71
  %cusan_isInvalid106 = or i1 %cusan_isInvalid103, %cusan_isInvalidLeft105, !dbg !71
  %cusan_isInvalidFinal107 = or i1 %cusan_isInvalid106, %cusan_isInvalidPtr81, !dbg !71
  %cusan_isInvalidOrEpoch108 = or i1 %cusan_isInvalidFinal107, %cusan_isEpochInvalidOrPtr92, !dbg !71
  br i1 %cusan_isInvalidOrEpoch108, label %cusan_warn109, label %mem.cont110, !dbg !71, !prof !19

mem.cont110:                                      ; preds = %cusan_warn109, %mem.cont79
  store i8 1, ptr %cusan_rawPtr83, align 1, !dbg !71, !tbaa !28, !cusan_instrumented !14
  %cusan_ptrInt111 = ptrtoint ptr %3 to i64, !dbg !72
  %cusan_isInvalidPtr112 = icmp uge i64 %cusan_ptrInt111, -9223372036854775808, !dbg !72
  %cusan_rawPtrInt113 = and i64 %cusan_ptrInt111, -1152640029630136321, !dbg !72
  %cusan_rawPtr114 = inttoptr i64 %cusan_rawPtrInt113 to ptr, !dbg !72
  %cusan_isLocalShifted115 = lshr i64 %cusan_ptrInt111, 48, !dbg !72
  %cusan_isLocal116 = and i64 %cusan_isLocalShifted115, 1, !dbg !72
  %cusan_dynOff117 = mul i64 %cusan_isLocal116, 8, !dbg !72
  %cusan_dynOff118 = add i64 %cusan_dynOff117, 41, !dbg !72
  %cusan_ptrEpoch119 = lshr i64 %cusan_ptrInt111, 54, !dbg !72
  %cusan_ptrEpochCast120 = trunc i64 %cusan_ptrEpoch119 to i8, !dbg !72
  %cusan_isEpochInvalid121 = icmp ugt i8 %cusan_ptrEpochCast120, %cusan_epochRem, !dbg !72
  %cusan_isLocali1122 = trunc i64 %cusan_isLocal116 to i1, !dbg !72
  %cusan_isEpochInvalidOrPtr123 = and i1 %cusan_isEpochInvalid121, %cusan_isLocali1122, !dbg !72
  %cusan_tagPart124 = lshr i64 %cusan_ptrInt111, %cusan_dynOff118, !dbg !72
  %cusan_tag125 = and i64 %cusan_tagPart124, 63, !dbg !72
  %cusan_alignMask126 = shl i64 8, %cusan_tag125, !dbg !72
  %cusan_alignMask127 = sub i64 %cusan_alignMask126, 1, !dbg !72
  %cusan_alignMask128 = xor i64 %cusan_alignMask127, -1, !dbg !72
  %cusan_alignedPtrInt129 = and i64 %cusan_rawPtrInt113, %cusan_alignMask128, !dbg !72
  %cusan_alignedPtr130 = inttoptr i64 %cusan_alignedPtrInt129 to ptr, !dbg !72
  %cusan_exactSize131 = load i64, ptr %cusan_alignedPtr130, align 8, !dbg !72
  %cusan_bound132 = add i64 %cusan_rawPtrInt113, 1, !dbg !72
  %cusan_sizeBound133 = add i64 %cusan_alignedPtrInt129, %cusan_exactSize131, !dbg !72
  %cusan_isInvalid134 = icmp ugt i64 %cusan_bound132, %cusan_sizeBound133, !dbg !72
  %cusan_accessOff135 = sub i64 %cusan_rawPtrInt113, %cusan_alignedPtrInt129, !dbg !72
  %cusan_isInvalidLeft136 = icmp slt i64 %cusan_accessOff135, 8, !dbg !72
  %cusan_isInvalid137 = or i1 %cusan_isInvalid134, %cusan_isInvalidLeft136, !dbg !72
  %cusan_isInvalidFinal138 = or i1 %cusan_isInvalid137, %cusan_isInvalidPtr112, !dbg !72
  %cusan_isInvalidOrEpoch139 = or i1 %cusan_isInvalidFinal138, %cusan_isEpochInvalidOrPtr123, !dbg !72
  br i1 %cusan_isInvalidOrEpoch139, label %cusan_warn140, label %mem.cont141, !dbg !72, !prof !19

mem.cont141:                                      ; preds = %cusan_warn140, %mem.cont110
  store i8 1, ptr %cusan_rawPtr114, align 1, !dbg !72, !tbaa !28, !cusan_instrumented !14
  %cusan_ptrInt142 = ptrtoint ptr %cusan_newGEP to i64, !dbg !73
  %cusan_isInvalidPtr143 = icmp uge i64 %cusan_ptrInt142, -9223372036854775808, !dbg !73
  %cusan_rawPtrInt144 = and i64 %cusan_ptrInt142, -1152640029630136321, !dbg !73
  %cusan_rawPtr145 = inttoptr i64 %cusan_rawPtrInt144 to ptr, !dbg !73
  %cusan_isLocalShifted146 = lshr i64 %cusan_ptrInt142, 48, !dbg !73
  %cusan_isLocal147 = and i64 %cusan_isLocalShifted146, 1, !dbg !73
  %cusan_dynOff148 = mul i64 %cusan_isLocal147, 8, !dbg !73
  %cusan_dynOff149 = add i64 %cusan_dynOff148, 41, !dbg !73
  %cusan_ptrEpoch150 = lshr i64 %cusan_ptrInt142, 54, !dbg !73
  %cusan_ptrEpochCast151 = trunc i64 %cusan_ptrEpoch150 to i8, !dbg !73
  %cusan_isEpochInvalid152 = icmp ugt i8 %cusan_ptrEpochCast151, %cusan_epochRem, !dbg !73
  %cusan_isLocali1153 = trunc i64 %cusan_isLocal147 to i1, !dbg !73
  %cusan_isEpochInvalidOrPtr154 = and i1 %cusan_isEpochInvalid152, %cusan_isLocali1153, !dbg !73
  %cusan_tagPart155 = lshr i64 %cusan_ptrInt142, %cusan_dynOff149, !dbg !73
  %cusan_tag156 = and i64 %cusan_tagPart155, 63, !dbg !73
  %cusan_alignMask157 = shl i64 8, %cusan_tag156, !dbg !73
  %cusan_alignMask158 = sub i64 %cusan_alignMask157, 1, !dbg !73
  %cusan_alignMask159 = xor i64 %cusan_alignMask158, -1, !dbg !73
  %cusan_alignedPtrInt160 = and i64 %cusan_rawPtrInt144, %cusan_alignMask159, !dbg !73
  %cusan_alignedPtr161 = inttoptr i64 %cusan_alignedPtrInt160 to ptr, !dbg !73
  %cusan_exactSize162 = load i64, ptr %cusan_alignedPtr161, align 8, !dbg !73
  %cusan_bound163 = add i64 %cusan_rawPtrInt144, 1, !dbg !73
  %cusan_sizeBound164 = add i64 %cusan_alignedPtrInt160, %cusan_exactSize162, !dbg !73
  %cusan_isInvalid165 = icmp ugt i64 %cusan_bound163, %cusan_sizeBound164, !dbg !73
  %cusan_accessOff166 = sub i64 %cusan_rawPtrInt144, %cusan_alignedPtrInt160, !dbg !73
  %cusan_isInvalidLeft167 = icmp slt i64 %cusan_accessOff166, 8, !dbg !73
  %cusan_isInvalid168 = or i1 %cusan_isInvalid165, %cusan_isInvalidLeft167, !dbg !73
  %cusan_isInvalidFinal169 = or i1 %cusan_isInvalid168, %cusan_isInvalidPtr143, !dbg !73
  %cusan_isInvalidOrEpoch170 = or i1 %cusan_isInvalidFinal169, %cusan_isEpochInvalidOrPtr154, !dbg !73
  br i1 %cusan_isInvalidOrEpoch170, label %cusan_warn171, label %mem.cont172, !dbg !73, !prof !19

mem.cont172:                                      ; preds = %cusan_warn171, %mem.cont141
  store i8 0, ptr %cusan_rawPtr145, align 1, !dbg !73, !tbaa !28, !cusan_instrumented !14
  br label %31, !dbg !74

31:                                               ; preds = %mem.cont172, %mem.cont48, %mem.cont
  ret void, !dbg !75

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !61, !cusan_instrumented !14
  br label %mem.cont, !dbg !61

cusan_warn47:                                     ; preds = %23
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !69, !cusan_instrumented !14
  br label %mem.cont48, !dbg !69

cusan_warn78:                                     ; preds = %28
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !70, !cusan_instrumented !14
  br label %mem.cont79, !dbg !70

cusan_warn109:                                    ; preds = %mem.cont79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !71, !cusan_instrumented !14
  br label %mem.cont110, !dbg !71

cusan_warn140:                                    ; preds = %mem.cont110
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !72, !cusan_instrumented !14
  br label %mem.cont141, !dbg !72

cusan_warn171:                                    ; preds = %mem.cont141
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !73, !cusan_instrumented !14
  br label %mem.cont172, !dbg !73
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #3 {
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
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #4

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
!7 = !DIFile(filename: "bfs.cu", directory: "/home/john/nvidia/rodinia/cuda/bfs")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "Kernel", scope: !12, file: !12, line: 22, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "./kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/bfs")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 24, column: 12, scope: !11)
!19 = !{!"branch_weights", i32 0, i32 1}
!20 = !DILocation(line: 24, column: 22, scope: !11)
!21 = !DILocation(line: 53, column: 3, scope: !22, inlinedAt: !23)
!22 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!23 = distinct !DILocation(line: 24, column: 47, scope: !11)
!24 = !DILocation(line: 24, column: 45, scope: !11)
!25 = !DILocation(line: 25, column: 9, scope: !11)
!26 = !DILocation(line: 25, column: 22, scope: !11)
!27 = !DILocation(line: 25, column: 25, scope: !11)
!28 = !{!29, !29, i64 0}
!29 = !{!"bool", !30, i64 0}
!30 = !{!"omnipotent char", !31, i64 0}
!31 = !{!"Simple C++ TBAA"}
!32 = !{i8 0, i8 2}
!33 = !DILocation(line: 27, column: 20, scope: !11)
!34 = !DILocation(line: 28, column: 13, scope: !11)
!35 = !DILocation(line: 28, column: 64, scope: !11)
!36 = !{!37, !38, i64 4}
!37 = !{!"_ZTS4Node", !38, i64 0, !38, i64 4}
!38 = !{!"int", !30, i64 0}
!39 = !DILocation(line: 28, column: 43, scope: !11)
!40 = !DILocation(line: 28, column: 3, scope: !11)
!41 = !DILocation(line: 28, column: 32, scope: !11)
!42 = !{!37, !38, i64 0}
!43 = !DILocation(line: 30, column: 13, scope: !11)
!44 = !{!38, !38, i64 0}
!45 = !DILocation(line: 31, column: 8, scope: !11)
!46 = !DILocation(line: 31, column: 7, scope: !11)
!47 = !DILocation(line: 33, column: 16, scope: !11)
!48 = !DILocation(line: 33, column: 27, scope: !11)
!49 = !DILocation(line: 33, column: 15, scope: !11)
!50 = !DILocation(line: 34, column: 30, scope: !11)
!51 = !DILocation(line: 28, column: 97, scope: !11)
!52 = !DILocation(line: 35, column: 5, scope: !11)
!53 = !DILocation(line: 28, column: 109, scope: !11)
!54 = !DILocation(line: 28, column: 76, scope: !11)
!55 = distinct !{!55, !40, !56, !57}
!56 = !DILocation(line: 36, column: 4, scope: !11)
!57 = !{!"llvm.loop.mustprogress"}
!58 = !DILocation(line: 38, column: 1, scope: !11)
!59 = distinct !DISubprogram(name: "Kernel2", scope: !60, file: !60, line: 22, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!60 = !DIFile(filename: "./kernel2.cu", directory: "/home/john/nvidia/rodinia/cuda/bfs")
!61 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !62)
!62 = distinct !DILocation(line: 24, column: 12, scope: !59)
!63 = !DILocation(line: 24, column: 22, scope: !59)
!64 = !DILocation(line: 53, column: 3, scope: !22, inlinedAt: !65)
!65 = distinct !DILocation(line: 24, column: 47, scope: !59)
!66 = !DILocation(line: 24, column: 45, scope: !59)
!67 = !DILocation(line: 25, column: 9, scope: !59)
!68 = !DILocation(line: 25, column: 22, scope: !59)
!69 = !DILocation(line: 25, column: 25, scope: !59)
!70 = !DILocation(line: 28, column: 20, scope: !59)
!71 = !DILocation(line: 29, column: 23, scope: !59)
!72 = !DILocation(line: 30, column: 10, scope: !59)
!73 = !DILocation(line: 31, column: 29, scope: !59)
!74 = !DILocation(line: 32, column: 2, scope: !59)
!75 = !DILocation(line: 33, column: 1, scope: !59)
