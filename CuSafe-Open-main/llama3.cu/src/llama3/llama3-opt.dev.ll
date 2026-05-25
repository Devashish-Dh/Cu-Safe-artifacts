; ModuleID = 'src/llama3/llama3.dev.ll'
source_filename = "src/llama3/llama3.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.__half = type { i16 }

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z20_kernel_bf16_to_fp16PtP6__halfi(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid18 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid18, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !14
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %18 = mul i32 %16, %17, !dbg !22
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %20 = add i32 %18, %19, !dbg !26
  %21 = icmp slt i32 %20, %2, !dbg !27
  br i1 %21, label %22, label %31, !dbg !27

22:                                               ; preds = %mem.cont
  %23 = sext i32 %20 to i64, !dbg !28
  %24 = getelementptr inbounds i16, ptr %0, i64 %23, !dbg !28
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !28
  %cusan_gepPtrInt = ptrtoint ptr %24 to i64, !dbg !28
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !28
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !28
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !28
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !28
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !28
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !28
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !28
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !28
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !28
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !28
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !28
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !28
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !28
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !28
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !28
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !28
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !28
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !28
  %cusan_isLocalShifted19 = lshr i64 %cusan_ptrInt, 48, !dbg !28
  %cusan_isLocal20 = and i64 %cusan_isLocalShifted19, 1, !dbg !28
  %cusan_dynOff21 = mul i64 %cusan_isLocal20, 8, !dbg !28
  %cusan_dynOff22 = add i64 %cusan_dynOff21, 41, !dbg !28
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !28
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !28
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !28
  %cusan_isLocali1 = trunc i64 %cusan_isLocal20 to i1, !dbg !28
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !28
  %cusan_tagPart23 = lshr i64 %cusan_ptrInt, %cusan_dynOff22, !dbg !28
  %cusan_tag24 = and i64 %cusan_tagPart23, 63, !dbg !28
  %cusan_alignMask = shl i64 8, %cusan_tag24, !dbg !28
  %cusan_alignMask25 = sub i64 %cusan_alignMask, 1, !dbg !28
  %cusan_alignMask26 = xor i64 %cusan_alignMask25, -1, !dbg !28
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask26, !dbg !28
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !28
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !28
  %cusan_bound = add i64 %cusan_rawPtrInt, 2, !dbg !28
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !28
  %cusan_isInvalid27 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !28
  %cusan_accessOff28 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !28
  %cusan_isInvalidLeft29 = icmp slt i64 %cusan_accessOff28, 8, !dbg !28
  %cusan_isInvalid30 = or i1 %cusan_isInvalid27, %cusan_isInvalidLeft29, !dbg !28
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid30, %cusan_isInvalidPtr, !dbg !28
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !28
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn31, label %mem.cont32, !dbg !28, !prof !18

mem.cont32:                                       ; preds = %cusan_warn31, %22
  %25 = load i16, ptr %cusan_rawPtr, align 2, !dbg !28, !tbaa !29, !cusan_instrumented !13
  %26 = zext i16 %25 to i32, !dbg !28
  %27 = shl nuw i32 %26, 16, !dbg !33
  %28 = bitcast i32 %27 to float, !dbg !34
  %29 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %28) #4, !dbg !38, !srcloc !42
  %30 = getelementptr inbounds %struct.__half, ptr %1, i64 %23, !dbg !43
  %cusan_origPtrInt2 = ptrtoint ptr %1 to i64, !dbg !44
  %cusan_gepPtrInt3 = ptrtoint ptr %30 to i64, !dbg !44
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !44
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !44
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !44
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !44
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !44
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !44
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !44
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !44
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !44
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !44
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !44
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !44
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !44
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !44
  %cusan_ptrInt33 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !44
  %cusan_isInvalidPtr34 = icmp uge i64 %cusan_ptrInt33, -9223372036854775808, !dbg !44
  %cusan_rawPtrInt35 = and i64 %cusan_ptrInt33, -1152640029630136321, !dbg !44
  %cusan_rawPtr36 = inttoptr i64 %cusan_rawPtrInt35 to ptr, !dbg !44
  %cusan_isLocalShifted37 = lshr i64 %cusan_ptrInt33, 48, !dbg !44
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !44
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !44
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !44
  %cusan_ptrEpoch41 = lshr i64 %cusan_ptrInt33, 54, !dbg !44
  %cusan_ptrEpochCast42 = trunc i64 %cusan_ptrEpoch41 to i8, !dbg !44
  %cusan_isEpochInvalid43 = icmp ugt i8 %cusan_ptrEpochCast42, %cusan_epochRem, !dbg !44
  %cusan_isLocali144 = trunc i64 %cusan_isLocal38 to i1, !dbg !44
  %cusan_isEpochInvalidOrPtr45 = and i1 %cusan_isEpochInvalid43, %cusan_isLocali144, !dbg !44
  %cusan_tagPart46 = lshr i64 %cusan_ptrInt33, %cusan_dynOff40, !dbg !44
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !44
  %cusan_alignMask48 = shl i64 8, %cusan_tag47, !dbg !44
  %cusan_alignMask49 = sub i64 %cusan_alignMask48, 1, !dbg !44
  %cusan_alignMask50 = xor i64 %cusan_alignMask49, -1, !dbg !44
  %cusan_alignedPtrInt51 = and i64 %cusan_rawPtrInt35, %cusan_alignMask50, !dbg !44
  %cusan_alignedPtr52 = inttoptr i64 %cusan_alignedPtrInt51 to ptr, !dbg !44
  %cusan_exactSize53 = load i64, ptr %cusan_alignedPtr52, align 8, !dbg !44
  %cusan_bound54 = add i64 %cusan_rawPtrInt35, 2, !dbg !44
  %cusan_sizeBound55 = add i64 %cusan_alignedPtrInt51, %cusan_exactSize53, !dbg !44
  %cusan_isInvalid56 = icmp ugt i64 %cusan_bound54, %cusan_sizeBound55, !dbg !44
  %cusan_accessOff57 = sub i64 %cusan_rawPtrInt35, %cusan_alignedPtrInt51, !dbg !44
  %cusan_isInvalidLeft58 = icmp slt i64 %cusan_accessOff57, 8, !dbg !44
  %cusan_isInvalid59 = or i1 %cusan_isInvalid56, %cusan_isInvalidLeft58, !dbg !44
  %cusan_isInvalidFinal60 = or i1 %cusan_isInvalid59, %cusan_isInvalidPtr34, !dbg !44
  %cusan_isInvalidOrEpoch61 = or i1 %cusan_isInvalidFinal60, %cusan_isEpochInvalidOrPtr45, !dbg !44
  br i1 %cusan_isInvalidOrEpoch61, label %cusan_warn62, label %mem.cont63, !dbg !44, !prof !18

mem.cont63:                                       ; preds = %cusan_warn62, %mem.cont32
  store i16 %29, ptr %cusan_rawPtr36, align 2, !dbg !44, !tbaa !29, !cusan_instrumented !13
  br label %31

31:                                               ; preds = %mem.cont63, %mem.cont
  ret void, !dbg !45

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn31:                                     ; preds = %22
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !28, !cusan_instrumented !13
  br label %mem.cont32, !dbg !28

cusan_warn62:                                     ; preds = %mem.cont32
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !44, !cusan_instrumented !13
  br label %mem.cont63, !dbg !44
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

attributes #0 = { convergent norecurse nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { alwaysinline }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { convergent nounwind memory(none) }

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
!7 = !DIFile(filename: "src/llama3/llama3.cu", directory: "/home/john/nvidia/llama3.cu")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "_kernel_bf16_to_fp16", scope: !7, file: !7, line: 240, type: !12, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 66, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 241, column: 15, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 241, column: 28, scope: !11)
!22 = !DILocation(line: 241, column: 26, scope: !11)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 241, column: 41, scope: !11)
!26 = !DILocation(line: 241, column: 39, scope: !11)
!27 = !DILocation(line: 243, column: 13, scope: !11)
!28 = !DILocation(line: 246, column: 31, scope: !11)
!29 = !{!30, !30, i64 0}
!30 = !{!"short", !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C++ TBAA"}
!33 = !DILocation(line: 247, column: 31, scope: !11)
!34 = !DILocation(line: 435, column: 51, scope: !35, inlinedAt: !37)
!35 = distinct !DISubprogram(name: "__int_as_float", scope: !36, file: !36, line: 435, type: !12, scopeLine: 435, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_device_functions.h", directory: "/home/john")
!37 = distinct !DILocation(line: 248, column: 24, scope: !11)
!38 = !DILocation(line: 566, column: 1, scope: !39, inlinedAt: !41)
!39 = distinct !DISubprogram(name: "__float2half_rn", scope: !40, file: !40, line: 563, type: !12, scopeLine: 564, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!40 = !DIFile(filename: "/opt/cuda/include/cuda_fp16.hpp", directory: "")
!41 = distinct !DILocation(line: 251, column: 24, scope: !11)
!42 = !{i64 2156901329}
!43 = !DILocation(line: 251, column: 5, scope: !11)
!44 = !DILocation(line: 251, column: 22, scope: !11)
!45 = !DILocation(line: 254, column: 1, scope: !11)
