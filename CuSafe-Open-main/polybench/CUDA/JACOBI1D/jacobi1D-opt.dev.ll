; ModuleID = 'jacobi1D.dev.ll'
source_filename = "jacobi1D.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21runJacobiCUDA_kernel1iPfS_(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #0 !dbg !11 {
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
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %6 = add i32 %5, %4, !dbg !14
  %7 = add i32 %cusan_tid_x, %6, !dbg !14
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %9 = mul i32 %cusan_blk_z, %8, !dbg !14
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %11 = add i32 %10, %9, !dbg !14
  %12 = add i32 %cusan_blk_x, %11, !dbg !14
  %13 = mul i32 %12, %blockSize, !dbg !14
  %14 = add i32 %7, %13, !dbg !14
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %15 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid50 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid50, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %18 = mul i32 %16, %17, !dbg !22
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %20 = add i32 %18, %19, !dbg !26
  %21 = icmp sgt i32 %20, 0, !dbg !27
  %22 = add nsw i32 %0, -1
  %23 = icmp slt i32 %20, %22
  %24 = select i1 %21, i1 %23, i1 false, !dbg !28
  br i1 %24, label %25, label %39, !dbg !28

25:                                               ; preds = %mem.cont
  %26 = zext nneg i32 %20 to i64, !dbg !29
  %27 = getelementptr float, ptr %1, i64 %26, !dbg !29
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !29
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64, !dbg !29
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !29
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !29
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !29
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !29
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !29
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !29
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !29
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !29
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !29
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !29
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !29
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !29
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !29
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !29
  %28 = getelementptr i8, ptr %27, i64 -4, !dbg !29
  %cusan_origPtrInt2 = ptrtoint ptr %27 to i64, !dbg !29
  %cusan_gepPtrInt3 = ptrtoint ptr %28 to i64, !dbg !29
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !29
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !29
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !29
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !29
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !29
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !29
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !29
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !29
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !29
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !29
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !29
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !29
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !29
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !29
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !29
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !29
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !29
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !29
  %cusan_isLocalShifted51 = lshr i64 %cusan_ptrInt, 48, !dbg !29
  %cusan_isLocal52 = and i64 %cusan_isLocalShifted51, 1, !dbg !29
  %cusan_dynOff53 = mul i64 %cusan_isLocal52, 8, !dbg !29
  %cusan_dynOff54 = add i64 %cusan_dynOff53, 41, !dbg !29
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !29
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !29
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !29
  %cusan_isLocali1 = trunc i64 %cusan_isLocal52 to i1, !dbg !29
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !29
  %cusan_tagPart55 = lshr i64 %cusan_ptrInt, %cusan_dynOff54, !dbg !29
  %cusan_tag56 = and i64 %cusan_tagPart55, 63, !dbg !29
  %cusan_alignMask = shl i64 8, %cusan_tag56, !dbg !29
  %cusan_alignMask57 = sub i64 %cusan_alignMask, 1, !dbg !29
  %cusan_alignMask58 = xor i64 %cusan_alignMask57, -1, !dbg !29
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask58, !dbg !29
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !29
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !29
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !29
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !29
  %cusan_isInvalid59 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !29
  %cusan_accessOff60 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !29
  %cusan_isInvalidLeft61 = icmp slt i64 %cusan_accessOff60, 8, !dbg !29
  %cusan_isInvalid62 = or i1 %cusan_isInvalid59, %cusan_isInvalidLeft61, !dbg !29
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid62, %cusan_isInvalidPtr, !dbg !29
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !29
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn63, label %mem.cont64, !dbg !29, !prof !18

mem.cont64:                                       ; preds = %cusan_warn63, %25
  %29 = load float, ptr %cusan_rawPtr, align 4, !dbg !29, !tbaa !30, !cusan_instrumented !13
  %cusan_ptrInt65 = ptrtoint ptr %27 to i64, !dbg !34
  %cusan_isInvalidPtr66 = icmp uge i64 %cusan_ptrInt65, -9223372036854775808, !dbg !34
  %cusan_rawPtrInt67 = and i64 %cusan_ptrInt65, -1152640029630136321, !dbg !34
  %cusan_rawPtr68 = inttoptr i64 %cusan_rawPtrInt67 to ptr, !dbg !34
  %cusan_isLocalShifted69 = lshr i64 %cusan_ptrInt65, 48, !dbg !34
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !34
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !34
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !34
  %cusan_ptrEpoch73 = lshr i64 %cusan_ptrInt65, 54, !dbg !34
  %cusan_ptrEpochCast74 = trunc i64 %cusan_ptrEpoch73 to i8, !dbg !34
  %cusan_isEpochInvalid75 = icmp ugt i8 %cusan_ptrEpochCast74, %cusan_epochRem, !dbg !34
  %cusan_isLocali176 = trunc i64 %cusan_isLocal70 to i1, !dbg !34
  %cusan_isEpochInvalidOrPtr77 = and i1 %cusan_isEpochInvalid75, %cusan_isLocali176, !dbg !34
  %cusan_tagPart78 = lshr i64 %cusan_ptrInt65, %cusan_dynOff72, !dbg !34
  %cusan_tag79 = and i64 %cusan_tagPart78, 63, !dbg !34
  %cusan_alignMask80 = shl i64 8, %cusan_tag79, !dbg !34
  %cusan_alignMask81 = sub i64 %cusan_alignMask80, 1, !dbg !34
  %cusan_alignMask82 = xor i64 %cusan_alignMask81, -1, !dbg !34
  %cusan_alignedPtrInt83 = and i64 %cusan_rawPtrInt67, %cusan_alignMask82, !dbg !34
  %cusan_alignedPtr84 = inttoptr i64 %cusan_alignedPtrInt83 to ptr, !dbg !34
  %cusan_exactSize85 = load i64, ptr %cusan_alignedPtr84, align 8, !dbg !34
  %cusan_bound86 = add i64 %cusan_rawPtrInt67, 4, !dbg !34
  %cusan_sizeBound87 = add i64 %cusan_alignedPtrInt83, %cusan_exactSize85, !dbg !34
  %cusan_isInvalid88 = icmp ugt i64 %cusan_bound86, %cusan_sizeBound87, !dbg !34
  %cusan_accessOff89 = sub i64 %cusan_rawPtrInt67, %cusan_alignedPtrInt83, !dbg !34
  %cusan_isInvalidLeft90 = icmp slt i64 %cusan_accessOff89, 8, !dbg !34
  %cusan_isInvalid91 = or i1 %cusan_isInvalid88, %cusan_isInvalidLeft90, !dbg !34
  %cusan_isInvalidFinal92 = or i1 %cusan_isInvalid91, %cusan_isInvalidPtr66, !dbg !34
  %cusan_isInvalidOrEpoch93 = or i1 %cusan_isInvalidFinal92, %cusan_isEpochInvalidOrPtr77, !dbg !34
  br i1 %cusan_isInvalidOrEpoch93, label %cusan_warn94, label %mem.cont95, !dbg !34, !prof !18

mem.cont95:                                       ; preds = %cusan_warn94, %mem.cont64
  %30 = load float, ptr %cusan_rawPtr68, align 4, !dbg !34, !tbaa !30, !cusan_instrumented !13
  %31 = fadd contract float %29, %30, !dbg !35
  %32 = getelementptr inbounds nuw i8, ptr %cusan_newGEP, i64 4, !dbg !36
  %cusan_origPtrInt18 = ptrtoint ptr %cusan_newGEP to i64, !dbg !36
  %cusan_gepPtrInt19 = ptrtoint ptr %32 to i64, !dbg !36
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !36
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !36
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !36
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !36
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !36
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !36
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !36
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !36
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !36
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !36
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !36
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !36
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !36
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !36
  %cusan_ptrInt96 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !36
  %cusan_isInvalidPtr97 = icmp uge i64 %cusan_ptrInt96, -9223372036854775808, !dbg !36
  %cusan_rawPtrInt98 = and i64 %cusan_ptrInt96, -1152640029630136321, !dbg !36
  %cusan_rawPtr99 = inttoptr i64 %cusan_rawPtrInt98 to ptr, !dbg !36
  %cusan_isLocalShifted100 = lshr i64 %cusan_ptrInt96, 48, !dbg !36
  %cusan_isLocal101 = and i64 %cusan_isLocalShifted100, 1, !dbg !36
  %cusan_dynOff102 = mul i64 %cusan_isLocal101, 8, !dbg !36
  %cusan_dynOff103 = add i64 %cusan_dynOff102, 41, !dbg !36
  %cusan_ptrEpoch104 = lshr i64 %cusan_ptrInt96, 54, !dbg !36
  %cusan_ptrEpochCast105 = trunc i64 %cusan_ptrEpoch104 to i8, !dbg !36
  %cusan_isEpochInvalid106 = icmp ugt i8 %cusan_ptrEpochCast105, %cusan_epochRem, !dbg !36
  %cusan_isLocali1107 = trunc i64 %cusan_isLocal101 to i1, !dbg !36
  %cusan_isEpochInvalidOrPtr108 = and i1 %cusan_isEpochInvalid106, %cusan_isLocali1107, !dbg !36
  %cusan_tagPart109 = lshr i64 %cusan_ptrInt96, %cusan_dynOff103, !dbg !36
  %cusan_tag110 = and i64 %cusan_tagPart109, 63, !dbg !36
  %cusan_alignMask111 = shl i64 8, %cusan_tag110, !dbg !36
  %cusan_alignMask112 = sub i64 %cusan_alignMask111, 1, !dbg !36
  %cusan_alignMask113 = xor i64 %cusan_alignMask112, -1, !dbg !36
  %cusan_alignedPtrInt114 = and i64 %cusan_rawPtrInt98, %cusan_alignMask113, !dbg !36
  %cusan_alignedPtr115 = inttoptr i64 %cusan_alignedPtrInt114 to ptr, !dbg !36
  %cusan_exactSize116 = load i64, ptr %cusan_alignedPtr115, align 8, !dbg !36
  %cusan_bound117 = add i64 %cusan_rawPtrInt98, 4, !dbg !36
  %cusan_sizeBound118 = add i64 %cusan_alignedPtrInt114, %cusan_exactSize116, !dbg !36
  %cusan_isInvalid119 = icmp ugt i64 %cusan_bound117, %cusan_sizeBound118, !dbg !36
  %cusan_accessOff120 = sub i64 %cusan_rawPtrInt98, %cusan_alignedPtrInt114, !dbg !36
  %cusan_isInvalidLeft121 = icmp slt i64 %cusan_accessOff120, 8, !dbg !36
  %cusan_isInvalid122 = or i1 %cusan_isInvalid119, %cusan_isInvalidLeft121, !dbg !36
  %cusan_isInvalidFinal123 = or i1 %cusan_isInvalid122, %cusan_isInvalidPtr97, !dbg !36
  %cusan_isInvalidOrEpoch124 = or i1 %cusan_isInvalidFinal123, %cusan_isEpochInvalidOrPtr108, !dbg !36
  br i1 %cusan_isInvalidOrEpoch124, label %cusan_warn125, label %mem.cont126, !dbg !36, !prof !18

mem.cont126:                                      ; preds = %cusan_warn125, %mem.cont95
  %33 = load float, ptr %cusan_rawPtr99, align 4, !dbg !36, !tbaa !30, !cusan_instrumented !13
  %34 = fadd contract float %31, %33, !dbg !37
  %35 = fpext contract float %34 to double, !dbg !38
  %36 = fmul contract double %35, 3.333300e-01, !dbg !39
  %37 = fptrunc contract double %36 to float, !dbg !40
  %38 = getelementptr inbounds nuw float, ptr %2, i64 %26, !dbg !41
  %cusan_origPtrInt34 = ptrtoint ptr %2 to i64, !dbg !42
  %cusan_gepPtrInt35 = ptrtoint ptr %38 to i64, !dbg !42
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
  %cusan_ptrInt127 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !42
  %cusan_isInvalidPtr128 = icmp uge i64 %cusan_ptrInt127, -9223372036854775808, !dbg !42
  %cusan_rawPtrInt129 = and i64 %cusan_ptrInt127, -1152640029630136321, !dbg !42
  %cusan_rawPtr130 = inttoptr i64 %cusan_rawPtrInt129 to ptr, !dbg !42
  %cusan_isLocalShifted131 = lshr i64 %cusan_ptrInt127, 48, !dbg !42
  %cusan_isLocal132 = and i64 %cusan_isLocalShifted131, 1, !dbg !42
  %cusan_dynOff133 = mul i64 %cusan_isLocal132, 8, !dbg !42
  %cusan_dynOff134 = add i64 %cusan_dynOff133, 41, !dbg !42
  %cusan_ptrEpoch135 = lshr i64 %cusan_ptrInt127, 54, !dbg !42
  %cusan_ptrEpochCast136 = trunc i64 %cusan_ptrEpoch135 to i8, !dbg !42
  %cusan_isEpochInvalid137 = icmp ugt i8 %cusan_ptrEpochCast136, %cusan_epochRem, !dbg !42
  %cusan_isLocali1138 = trunc i64 %cusan_isLocal132 to i1, !dbg !42
  %cusan_isEpochInvalidOrPtr139 = and i1 %cusan_isEpochInvalid137, %cusan_isLocali1138, !dbg !42
  %cusan_tagPart140 = lshr i64 %cusan_ptrInt127, %cusan_dynOff134, !dbg !42
  %cusan_tag141 = and i64 %cusan_tagPart140, 63, !dbg !42
  %cusan_alignMask142 = shl i64 8, %cusan_tag141, !dbg !42
  %cusan_alignMask143 = sub i64 %cusan_alignMask142, 1, !dbg !42
  %cusan_alignMask144 = xor i64 %cusan_alignMask143, -1, !dbg !42
  %cusan_alignedPtrInt145 = and i64 %cusan_rawPtrInt129, %cusan_alignMask144, !dbg !42
  %cusan_alignedPtr146 = inttoptr i64 %cusan_alignedPtrInt145 to ptr, !dbg !42
  %cusan_exactSize147 = load i64, ptr %cusan_alignedPtr146, align 8, !dbg !42
  %cusan_bound148 = add i64 %cusan_rawPtrInt129, 4, !dbg !42
  %cusan_sizeBound149 = add i64 %cusan_alignedPtrInt145, %cusan_exactSize147, !dbg !42
  %cusan_isInvalid150 = icmp ugt i64 %cusan_bound148, %cusan_sizeBound149, !dbg !42
  %cusan_accessOff151 = sub i64 %cusan_rawPtrInt129, %cusan_alignedPtrInt145, !dbg !42
  %cusan_isInvalidLeft152 = icmp slt i64 %cusan_accessOff151, 8, !dbg !42
  %cusan_isInvalid153 = or i1 %cusan_isInvalid150, %cusan_isInvalidLeft152, !dbg !42
  %cusan_isInvalidFinal154 = or i1 %cusan_isInvalid153, %cusan_isInvalidPtr128, !dbg !42
  %cusan_isInvalidOrEpoch155 = or i1 %cusan_isInvalidFinal154, %cusan_isEpochInvalidOrPtr139, !dbg !42
  br i1 %cusan_isInvalidOrEpoch155, label %cusan_warn156, label %mem.cont157, !dbg !42, !prof !18

mem.cont157:                                      ; preds = %cusan_warn156, %mem.cont126
  store float %37, ptr %cusan_rawPtr130, align 4, !dbg !42, !tbaa !30, !cusan_instrumented !13
  br label %39, !dbg !43

39:                                               ; preds = %mem.cont157, %mem.cont
  ret void, !dbg !44

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn63:                                     ; preds = %25
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !29, !cusan_instrumented !13
  br label %mem.cont64, !dbg !29

cusan_warn94:                                     ; preds = %mem.cont64
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !34, !cusan_instrumented !13
  br label %mem.cont95, !dbg !34

cusan_warn125:                                    ; preds = %mem.cont95
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !36, !cusan_instrumented !13
  br label %mem.cont126, !dbg !36

cusan_warn156:                                    ; preds = %mem.cont126
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !13
  br label %mem.cont157, !dbg !42
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21runJacobiCUDA_kernel2iPfS_(i32 noundef %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !45 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !46
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !46
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !46
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !46
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !46
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !46
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !46
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !46
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !46
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !46
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !46
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !46
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !46
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !46
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !46
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !46
  %6 = add i32 %5, %4, !dbg !46
  %7 = add i32 %cusan_tid_x, %6, !dbg !46
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !46
  %9 = mul i32 %cusan_blk_z, %8, !dbg !46
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !46
  %11 = add i32 %10, %9, !dbg !46
  %12 = add i32 %cusan_blk_x, %11, !dbg !46
  %13 = mul i32 %12, %blockSize, !dbg !46
  %14 = add i32 %7, %13, !dbg !46
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !46
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !46
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !46
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !46
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !46
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !46
  %15 = add i64 %cusan_lowerV, 1, !dbg !46
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !46
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !46
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !46
  %cusan_isInvalid18 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !46
  br i1 %cusan_isInvalid18, label %cusan_warn, label %mem.cont, !dbg !46, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !46
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !46
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !46
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !46
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !48
  %18 = mul i32 %16, %17, !dbg !50
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !51
  %20 = add i32 %18, %19, !dbg !53
  %21 = icmp sgt i32 %20, 0, !dbg !54
  %22 = add nsw i32 %0, -1
  %23 = icmp slt i32 %20, %22
  %24 = select i1 %21, i1 %23, i1 false, !dbg !55
  br i1 %24, label %25, label %30, !dbg !55

25:                                               ; preds = %mem.cont
  %26 = zext nneg i32 %20 to i64
  %27 = getelementptr inbounds nuw float, ptr %1, i64 %26
  %cusan_origPtrInt = ptrtoint ptr %1 to i64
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
  %28 = getelementptr inbounds nuw float, ptr %2, i64 %26
  %cusan_origPtrInt2 = ptrtoint ptr %2 to i64, !dbg !56
  %cusan_gepPtrInt3 = ptrtoint ptr %28 to i64, !dbg !56
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !56
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !56
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !56
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !56
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !56
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !56
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !56
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !56
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !56
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !56
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !56
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !56
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !56
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !56
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !56
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !56
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !56
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !56
  %cusan_isLocalShifted19 = lshr i64 %cusan_ptrInt, 48, !dbg !56
  %cusan_isLocal20 = and i64 %cusan_isLocalShifted19, 1, !dbg !56
  %cusan_dynOff21 = mul i64 %cusan_isLocal20, 8, !dbg !56
  %cusan_dynOff22 = add i64 %cusan_dynOff21, 41, !dbg !56
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !56
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !56
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !56
  %cusan_isLocali1 = trunc i64 %cusan_isLocal20 to i1, !dbg !56
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !56
  %cusan_tagPart23 = lshr i64 %cusan_ptrInt, %cusan_dynOff22, !dbg !56
  %cusan_tag24 = and i64 %cusan_tagPart23, 63, !dbg !56
  %cusan_alignMask = shl i64 8, %cusan_tag24, !dbg !56
  %cusan_alignMask25 = sub i64 %cusan_alignMask, 1, !dbg !56
  %cusan_alignMask26 = xor i64 %cusan_alignMask25, -1, !dbg !56
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask26, !dbg !56
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !56
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !56
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !56
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !56
  %cusan_isInvalid27 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !56
  %cusan_accessOff28 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !56
  %cusan_isInvalidLeft29 = icmp slt i64 %cusan_accessOff28, 8, !dbg !56
  %cusan_isInvalid30 = or i1 %cusan_isInvalid27, %cusan_isInvalidLeft29, !dbg !56
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid30, %cusan_isInvalidPtr, !dbg !56
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !56
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn31, label %mem.cont32, !dbg !56, !prof !18

mem.cont32:                                       ; preds = %cusan_warn31, %25
  %29 = load float, ptr %cusan_rawPtr, align 4, !dbg !56, !tbaa !30, !cusan_instrumented !13
  %cusan_ptrInt33 = ptrtoint ptr %cusan_newGEP to i64, !dbg !57
  %cusan_isInvalidPtr34 = icmp uge i64 %cusan_ptrInt33, -9223372036854775808, !dbg !57
  %cusan_rawPtrInt35 = and i64 %cusan_ptrInt33, -1152640029630136321, !dbg !57
  %cusan_rawPtr36 = inttoptr i64 %cusan_rawPtrInt35 to ptr, !dbg !57
  %cusan_isLocalShifted37 = lshr i64 %cusan_ptrInt33, 48, !dbg !57
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !57
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !57
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !57
  %cusan_ptrEpoch41 = lshr i64 %cusan_ptrInt33, 54, !dbg !57
  %cusan_ptrEpochCast42 = trunc i64 %cusan_ptrEpoch41 to i8, !dbg !57
  %cusan_isEpochInvalid43 = icmp ugt i8 %cusan_ptrEpochCast42, %cusan_epochRem, !dbg !57
  %cusan_isLocali144 = trunc i64 %cusan_isLocal38 to i1, !dbg !57
  %cusan_isEpochInvalidOrPtr45 = and i1 %cusan_isEpochInvalid43, %cusan_isLocali144, !dbg !57
  %cusan_tagPart46 = lshr i64 %cusan_ptrInt33, %cusan_dynOff40, !dbg !57
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !57
  %cusan_alignMask48 = shl i64 8, %cusan_tag47, !dbg !57
  %cusan_alignMask49 = sub i64 %cusan_alignMask48, 1, !dbg !57
  %cusan_alignMask50 = xor i64 %cusan_alignMask49, -1, !dbg !57
  %cusan_alignedPtrInt51 = and i64 %cusan_rawPtrInt35, %cusan_alignMask50, !dbg !57
  %cusan_alignedPtr52 = inttoptr i64 %cusan_alignedPtrInt51 to ptr, !dbg !57
  %cusan_exactSize53 = load i64, ptr %cusan_alignedPtr52, align 8, !dbg !57
  %cusan_bound54 = add i64 %cusan_rawPtrInt35, 4, !dbg !57
  %cusan_sizeBound55 = add i64 %cusan_alignedPtrInt51, %cusan_exactSize53, !dbg !57
  %cusan_isInvalid56 = icmp ugt i64 %cusan_bound54, %cusan_sizeBound55, !dbg !57
  %cusan_accessOff57 = sub i64 %cusan_rawPtrInt35, %cusan_alignedPtrInt51, !dbg !57
  %cusan_isInvalidLeft58 = icmp slt i64 %cusan_accessOff57, 8, !dbg !57
  %cusan_isInvalid59 = or i1 %cusan_isInvalid56, %cusan_isInvalidLeft58, !dbg !57
  %cusan_isInvalidFinal60 = or i1 %cusan_isInvalid59, %cusan_isInvalidPtr34, !dbg !57
  %cusan_isInvalidOrEpoch61 = or i1 %cusan_isInvalidFinal60, %cusan_isEpochInvalidOrPtr45, !dbg !57
  br i1 %cusan_isInvalidOrEpoch61, label %cusan_warn62, label %mem.cont63, !dbg !57, !prof !18

mem.cont63:                                       ; preds = %cusan_warn62, %mem.cont32
  store float %29, ptr %cusan_rawPtr36, align 4, !dbg !57, !tbaa !30, !cusan_instrumented !13
  br label %30, !dbg !58

30:                                               ; preds = %mem.cont63, %mem.cont
  ret void, !dbg !59

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !46, !cusan_instrumented !13
  br label %mem.cont, !dbg !46

cusan_warn31:                                     ; preds = %25
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !56, !cusan_instrumented !13
  br label %mem.cont32, !dbg !56

cusan_warn62:                                     ; preds = %mem.cont32
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !13
  br label %mem.cont63, !dbg !57
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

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
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #3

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
!7 = !DIFile(filename: "jacobi1D.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/JACOBI1D")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "runJacobiCUDA_kernel1", scope: !7, file: !7, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 55, column: 11, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 55, column: 24, scope: !11)
!22 = !DILocation(line: 55, column: 22, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 55, column: 37, scope: !11)
!26 = !DILocation(line: 55, column: 35, scope: !11)
!27 = !DILocation(line: 57, column: 10, scope: !11)
!28 = !DILocation(line: 57, column: 15, scope: !11)
!29 = !DILocation(line: 58, column: 23, scope: !11)
!30 = !{!31, !31, i64 0}
!31 = !{!"float", !32, i64 0}
!32 = !{!"omnipotent char", !33, i64 0}
!33 = !{!"Simple C++ TBAA"}
!34 = !DILocation(line: 58, column: 34, scope: !11)
!35 = !DILocation(line: 58, column: 32, scope: !11)
!36 = !DILocation(line: 58, column: 41, scope: !11)
!37 = !DILocation(line: 58, column: 39, scope: !11)
!38 = !DILocation(line: 58, column: 22, scope: !11)
!39 = !DILocation(line: 58, column: 20, scope: !11)
!40 = !DILocation(line: 58, column: 12, scope: !11)
!41 = !DILocation(line: 58, column: 5, scope: !11)
!42 = !DILocation(line: 58, column: 10, scope: !11)
!43 = !DILocation(line: 59, column: 3, scope: !11)
!44 = !DILocation(line: 60, column: 1, scope: !11)
!45 = distinct !DISubprogram(name: "runJacobiCUDA_kernel2", scope: !7, file: !7, line: 62, type: !12, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!46 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !47)
!47 = distinct !DILocation(line: 63, column: 11, scope: !45)
!48 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !49)
!49 = distinct !DILocation(line: 63, column: 24, scope: !45)
!50 = !DILocation(line: 63, column: 22, scope: !45)
!51 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !52)
!52 = distinct !DILocation(line: 63, column: 37, scope: !45)
!53 = !DILocation(line: 63, column: 35, scope: !45)
!54 = !DILocation(line: 65, column: 10, scope: !45)
!55 = !DILocation(line: 65, column: 15, scope: !45)
!56 = !DILocation(line: 66, column: 12, scope: !45)
!57 = !DILocation(line: 66, column: 10, scope: !45)
!58 = !DILocation(line: 67, column: 3, scope: !45)
!59 = !DILocation(line: 68, column: 1, scope: !45)
