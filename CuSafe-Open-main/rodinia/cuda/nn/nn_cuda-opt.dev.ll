; ModuleID = 'nn_cuda.dev.ll'
source_filename = "nn_cuda.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.latLong = type { float, float }

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z6euclidP7latLongPfiff(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !11 {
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
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %8 = add i32 %7, %6, !dbg !14
  %9 = add i32 %cusan_tid_x, %8, !dbg !14
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %11 = mul i32 %cusan_blk_z, %10, !dbg !14
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %13 = add i32 %12, %11, !dbg !14
  %14 = add i32 %cusan_blk_x, %13, !dbg !14
  %15 = mul i32 %14, %blockSize, !dbg !14
  %16 = add i32 %9, %15, !dbg !14
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %17 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid34 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid34, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !14
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !19
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !22
  %21 = mul i32 %19, %20, !dbg !25
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !26
  %23 = add i32 %21, %22, !dbg !29
  %24 = mul i32 %23, %18, !dbg !30
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !31
  %26 = add i32 %24, %25, !dbg !34
  %27 = icmp slt i32 %26, %2, !dbg !35
  br i1 %27, label %28, label %41, !dbg !35

28:                                               ; preds = %mem.cont
  %29 = sext i32 %26 to i64, !dbg !36
  %30 = getelementptr inbounds %struct.latLong, ptr %0, i64 %29, !dbg !36
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !37
  %cusan_gepPtrInt = ptrtoint ptr %30 to i64, !dbg !37
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !37
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !37
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !37
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !37
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !37
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !37
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !37
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !37
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !37
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !37
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !37
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !37
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !37
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !37
  %31 = getelementptr inbounds float, ptr %1, i64 %29, !dbg !37
  %cusan_origPtrInt2 = ptrtoint ptr %1 to i64, !dbg !38
  %cusan_gepPtrInt3 = ptrtoint ptr %31 to i64, !dbg !38
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !38
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !38
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !38
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !38
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !38
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !38
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !38
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !38
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !38
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !38
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !38
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !38
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !38
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !38
  %cusan_ptrInt = ptrtoint ptr %30 to i64, !dbg !38
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !38
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !38
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !38
  %cusan_isLocalShifted35 = lshr i64 %cusan_ptrInt, 48, !dbg !38
  %cusan_isLocal36 = and i64 %cusan_isLocalShifted35, 1, !dbg !38
  %cusan_dynOff37 = mul i64 %cusan_isLocal36, 8, !dbg !38
  %cusan_dynOff38 = add i64 %cusan_dynOff37, 41, !dbg !38
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !38
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !38
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !38
  %cusan_isLocali1 = trunc i64 %cusan_isLocal36 to i1, !dbg !38
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !38
  %cusan_tagPart39 = lshr i64 %cusan_ptrInt, %cusan_dynOff38, !dbg !38
  %cusan_tag40 = and i64 %cusan_tagPart39, 63, !dbg !38
  %cusan_alignMask = shl i64 8, %cusan_tag40, !dbg !38
  %cusan_alignMask41 = sub i64 %cusan_alignMask, 1, !dbg !38
  %cusan_alignMask42 = xor i64 %cusan_alignMask41, -1, !dbg !38
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask42, !dbg !38
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !38
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !38
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !38
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !38
  %cusan_isInvalid43 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !38
  %cusan_accessOff44 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !38
  %cusan_isInvalidLeft45 = icmp slt i64 %cusan_accessOff44, 8, !dbg !38
  %cusan_isInvalid46 = or i1 %cusan_isInvalid43, %cusan_isInvalidLeft45, !dbg !38
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid46, %cusan_isInvalidPtr, !dbg !38
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !38
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn47, label %mem.cont48, !dbg !38, !prof !18

mem.cont48:                                       ; preds = %cusan_warn47, %28
  %32 = load float, ptr %cusan_rawPtr, align 4, !dbg !38, !tbaa !39, !cusan_instrumented !13
  %33 = fsub contract float %3, %32, !dbg !44
  %34 = fmul contract float %33, %33, !dbg !45
  %35 = getelementptr inbounds nuw i8, ptr %cusan_newGEP, i64 4, !dbg !46
  %cusan_origPtrInt18 = ptrtoint ptr %cusan_newGEP to i64, !dbg !46
  %cusan_gepPtrInt19 = ptrtoint ptr %35 to i64, !dbg !46
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !46
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !46
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !46
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !46
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !46
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !46
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !46
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !46
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !46
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !46
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !46
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !46
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !46
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !46
  %cusan_ptrInt49 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !46
  %cusan_isInvalidPtr50 = icmp uge i64 %cusan_ptrInt49, -9223372036854775808, !dbg !46
  %cusan_rawPtrInt51 = and i64 %cusan_ptrInt49, -1152640029630136321, !dbg !46
  %cusan_rawPtr52 = inttoptr i64 %cusan_rawPtrInt51 to ptr, !dbg !46
  %cusan_isLocalShifted53 = lshr i64 %cusan_ptrInt49, 48, !dbg !46
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !46
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !46
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !46
  %cusan_ptrEpoch57 = lshr i64 %cusan_ptrInt49, 54, !dbg !46
  %cusan_ptrEpochCast58 = trunc i64 %cusan_ptrEpoch57 to i8, !dbg !46
  %cusan_isEpochInvalid59 = icmp ugt i8 %cusan_ptrEpochCast58, %cusan_epochRem, !dbg !46
  %cusan_isLocali160 = trunc i64 %cusan_isLocal54 to i1, !dbg !46
  %cusan_isEpochInvalidOrPtr61 = and i1 %cusan_isEpochInvalid59, %cusan_isLocali160, !dbg !46
  %cusan_tagPart62 = lshr i64 %cusan_ptrInt49, %cusan_dynOff56, !dbg !46
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !46
  %cusan_alignMask64 = shl i64 8, %cusan_tag63, !dbg !46
  %cusan_alignMask65 = sub i64 %cusan_alignMask64, 1, !dbg !46
  %cusan_alignMask66 = xor i64 %cusan_alignMask65, -1, !dbg !46
  %cusan_alignedPtrInt67 = and i64 %cusan_rawPtrInt51, %cusan_alignMask66, !dbg !46
  %cusan_alignedPtr68 = inttoptr i64 %cusan_alignedPtrInt67 to ptr, !dbg !46
  %cusan_exactSize69 = load i64, ptr %cusan_alignedPtr68, align 8, !dbg !46
  %cusan_bound70 = add i64 %cusan_rawPtrInt51, 4, !dbg !46
  %cusan_sizeBound71 = add i64 %cusan_alignedPtrInt67, %cusan_exactSize69, !dbg !46
  %cusan_isInvalid72 = icmp ugt i64 %cusan_bound70, %cusan_sizeBound71, !dbg !46
  %cusan_accessOff73 = sub i64 %cusan_rawPtrInt51, %cusan_alignedPtrInt67, !dbg !46
  %cusan_isInvalidLeft74 = icmp slt i64 %cusan_accessOff73, 8, !dbg !46
  %cusan_isInvalid75 = or i1 %cusan_isInvalid72, %cusan_isInvalidLeft74, !dbg !46
  %cusan_isInvalidFinal76 = or i1 %cusan_isInvalid75, %cusan_isInvalidPtr50, !dbg !46
  %cusan_isInvalidOrEpoch77 = or i1 %cusan_isInvalidFinal76, %cusan_isEpochInvalidOrPtr61, !dbg !46
  br i1 %cusan_isInvalidOrEpoch77, label %cusan_warn78, label %mem.cont79, !dbg !46, !prof !18

mem.cont79:                                       ; preds = %cusan_warn78, %mem.cont48
  %36 = load float, ptr %cusan_rawPtr52, align 4, !dbg !46, !tbaa !47, !cusan_instrumented !13
  %37 = fsub contract float %4, %36, !dbg !48
  %38 = fmul contract float %37, %37, !dbg !49
  %39 = fadd contract float %34, %38, !dbg !50
  %40 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %39) #5, !dbg !51
  %cusan_ptrInt80 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !58
  %cusan_isInvalidPtr81 = icmp uge i64 %cusan_ptrInt80, -9223372036854775808, !dbg !58
  %cusan_rawPtrInt82 = and i64 %cusan_ptrInt80, -1152640029630136321, !dbg !58
  %cusan_rawPtr83 = inttoptr i64 %cusan_rawPtrInt82 to ptr, !dbg !58
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt80, 48, !dbg !58
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !58
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !58
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !58
  %cusan_ptrEpoch88 = lshr i64 %cusan_ptrInt80, 54, !dbg !58
  %cusan_ptrEpochCast89 = trunc i64 %cusan_ptrEpoch88 to i8, !dbg !58
  %cusan_isEpochInvalid90 = icmp ugt i8 %cusan_ptrEpochCast89, %cusan_epochRem, !dbg !58
  %cusan_isLocali191 = trunc i64 %cusan_isLocal85 to i1, !dbg !58
  %cusan_isEpochInvalidOrPtr92 = and i1 %cusan_isEpochInvalid90, %cusan_isLocali191, !dbg !58
  %cusan_tagPart93 = lshr i64 %cusan_ptrInt80, %cusan_dynOff87, !dbg !58
  %cusan_tag94 = and i64 %cusan_tagPart93, 63, !dbg !58
  %cusan_alignMask95 = shl i64 8, %cusan_tag94, !dbg !58
  %cusan_alignMask96 = sub i64 %cusan_alignMask95, 1, !dbg !58
  %cusan_alignMask97 = xor i64 %cusan_alignMask96, -1, !dbg !58
  %cusan_alignedPtrInt98 = and i64 %cusan_rawPtrInt82, %cusan_alignMask97, !dbg !58
  %cusan_alignedPtr99 = inttoptr i64 %cusan_alignedPtrInt98 to ptr, !dbg !58
  %cusan_exactSize100 = load i64, ptr %cusan_alignedPtr99, align 8, !dbg !58
  %cusan_bound101 = add i64 %cusan_rawPtrInt82, 4, !dbg !58
  %cusan_sizeBound102 = add i64 %cusan_alignedPtrInt98, %cusan_exactSize100, !dbg !58
  %cusan_isInvalid103 = icmp ugt i64 %cusan_bound101, %cusan_sizeBound102, !dbg !58
  %cusan_accessOff104 = sub i64 %cusan_rawPtrInt82, %cusan_alignedPtrInt98, !dbg !58
  %cusan_isInvalidLeft105 = icmp slt i64 %cusan_accessOff104, 8, !dbg !58
  %cusan_isInvalid106 = or i1 %cusan_isInvalid103, %cusan_isInvalidLeft105, !dbg !58
  %cusan_isInvalidFinal107 = or i1 %cusan_isInvalid106, %cusan_isInvalidPtr81, !dbg !58
  %cusan_isInvalidOrEpoch108 = or i1 %cusan_isInvalidFinal107, %cusan_isEpochInvalidOrPtr92, !dbg !58
  br i1 %cusan_isInvalidOrEpoch108, label %cusan_warn109, label %mem.cont110, !dbg !58, !prof !18

mem.cont110:                                      ; preds = %cusan_warn109, %mem.cont79
  store float %40, ptr %cusan_rawPtr83, align 4, !dbg !58, !tbaa !59, !cusan_instrumented !13
  br label %41, !dbg !60

41:                                               ; preds = %mem.cont110, %mem.cont
  ret void, !dbg !61

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn47:                                     ; preds = %28
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !38, !cusan_instrumented !13
  br label %mem.cont48, !dbg !38

cusan_warn78:                                     ; preds = %mem.cont48
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !46, !cusan_instrumented !13
  br label %mem.cont79, !dbg !46

cusan_warn109:                                    ; preds = %mem.cont79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !13
  br label %mem.cont110, !dbg !58
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.f(float) #2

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

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #3 = { alwaysinline }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind }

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
!7 = !DIFile(filename: "nn_cuda.cu", directory: "/home/john/nvidia/rodinia/cuda/nn")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "euclid", scope: !7, file: !7, line: 67, type: !12, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 79, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 71, column: 18, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 92, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 92, type: !12, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 71, column: 32, scope: !11)
!22 = !DILocation(line: 67, column: 3, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!24 = distinct !DILocation(line: 71, column: 44, scope: !11)
!25 = !DILocation(line: 71, column: 42, scope: !11)
!26 = !DILocation(line: 66, column: 3, scope: !27, inlinedAt: !28)
!27 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!28 = distinct !DILocation(line: 71, column: 57, scope: !11)
!29 = !DILocation(line: 71, column: 55, scope: !11)
!30 = !DILocation(line: 71, column: 29, scope: !11)
!31 = !DILocation(line: 53, column: 3, scope: !32, inlinedAt: !33)
!32 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!33 = distinct !DILocation(line: 72, column: 18, scope: !11)
!34 = !DILocation(line: 71, column: 69, scope: !11)
!35 = !DILocation(line: 74, column: 16, scope: !11)
!36 = !DILocation(line: 73, column: 34, scope: !11)
!37 = !DILocation(line: 75, column: 31, scope: !11)
!38 = !DILocation(line: 76, column: 41, scope: !11)
!39 = !{!40, !41, i64 0}
!40 = !{!"_ZTS7latLong", !41, i64 0, !41, i64 4}
!41 = !{!"float", !42, i64 0}
!42 = !{!"omnipotent char", !43, i64 0}
!43 = !{!"Simple C++ TBAA"}
!44 = !DILocation(line: 76, column: 30, scope: !11)
!45 = !DILocation(line: 76, column: 46, scope: !11)
!46 = !DILocation(line: 77, column: 41, scope: !11)
!47 = !{!40, !41, i64 4}
!48 = !DILocation(line: 77, column: 30, scope: !11)
!49 = !DILocation(line: 77, column: 46, scope: !11)
!50 = !DILocation(line: 76, column: 69, scope: !11)
!51 = !DILocation(line: 318, column: 44, scope: !52, inlinedAt: !54)
!52 = distinct !DISubprogram(name: "sqrtf", scope: !53, file: !53, line: 318, type: !12, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!53 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!54 = distinct !DILocation(line: 174, column: 43, scope: !55, inlinedAt: !57)
!55 = distinct !DISubprogram(name: "sqrt", scope: !56, file: !56, line: 174, type: !12, scopeLine: 174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!56 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!57 = distinct !DILocation(line: 76, column: 20, scope: !11)
!58 = !DILocation(line: 76, column: 11, scope: !11)
!59 = !{!41, !41, i64 0}
!60 = !DILocation(line: 78, column: 3, scope: !11)
!61 = !DILocation(line: 79, column: 1, scope: !11)
