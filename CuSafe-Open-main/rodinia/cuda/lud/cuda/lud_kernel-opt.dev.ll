; ModuleID = 'lud_kernel.dev.ll'
source_filename = "lud_kernel.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ12lud_diagonalPfiiE6shadow = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ13lud_perimeterPfiiE3dia = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ13lud_perimeterPfiiE8peri_row = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ13lud_perimeterPfiiE8peri_col = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ12lud_internalPfiiE8peri_row = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ12lud_internalPfiiE8peri_col = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z12lud_diagonalPfii(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid41 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid41, label %cusan_warn, label %mem.cont, !dbg !14, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !14
  %17 = add i32 %2, %16, !dbg !19
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !20
  %19 = add i32 %2, %18, !dbg !23
  %20 = icmp slt i32 %17, %1, !dbg !24
  %21 = icmp slt i32 %19, %1
  %22 = and i1 %20, %21, !dbg !25
  br i1 %22, label %23, label %29, !dbg !25

23:                                               ; preds = %mem.cont
  %24 = mul nsw i32 %17, %1, !dbg !26
  %25 = add nsw i32 %24, %19, !dbg !27
  %26 = sext i32 %25 to i64, !dbg !28
  %27 = getelementptr inbounds float, ptr %0, i64 %26, !dbg !28
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !28
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64, !dbg !28
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !28
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !28
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !28
  %cusan_dynOff24 = add i64 %cusan_dynOff, 41, !dbg !28
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff24, !dbg !28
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
  %cusan_isLocalShifted42 = lshr i64 %cusan_ptrInt, 48, !dbg !28
  %cusan_isLocal43 = and i64 %cusan_isLocalShifted42, 1, !dbg !28
  %cusan_dynOff44 = mul i64 %cusan_isLocal43, 8, !dbg !28
  %cusan_dynOff45 = add i64 %cusan_dynOff44, 41, !dbg !28
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !28
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !28
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !28
  %cusan_isLocali1 = trunc i64 %cusan_isLocal43 to i1, !dbg !28
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !28
  %cusan_tagPart46 = lshr i64 %cusan_ptrInt, %cusan_dynOff45, !dbg !28
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !28
  %cusan_alignMask = shl i64 8, %cusan_tag47, !dbg !28
  %cusan_alignMask48 = sub i64 %cusan_alignMask, 1, !dbg !28
  %cusan_alignMask49 = xor i64 %cusan_alignMask48, -1, !dbg !28
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask49, !dbg !28
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !28
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !28
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !28
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !28
  %cusan_isInvalid50 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !28
  %cusan_accessOff51 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !28
  %cusan_isInvalidLeft52 = icmp slt i64 %cusan_accessOff51, 8, !dbg !28
  %cusan_isInvalid53 = or i1 %cusan_isInvalid50, %cusan_isInvalidLeft52, !dbg !28
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid53, %cusan_isInvalidPtr, !dbg !28
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !28
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn54, label %mem.cont55, !dbg !28, !prof !18

mem.cont55:                                       ; preds = %cusan_warn54, %23
  %28 = load float, ptr %cusan_rawPtr, align 4, !dbg !28, !tbaa !29, !cusan_instrumented !13
  br label %29, !dbg !33

29:                                               ; preds = %mem.cont55, %mem.cont
  %30 = phi float [ %28, %mem.cont55 ], [ 0.000000e+00, %mem.cont ]
  %31 = zext nneg i32 %16 to i64, !dbg !34
  %32 = zext nneg i32 %18 to i64, !dbg !34
  %33 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %31, i64 %32, !dbg !34
  %cusan_lowerV56 = ptrtoint ptr %33 to i64, !dbg !34
  %34 = add i64 %cusan_lowerV56, 4, !dbg !34
  %cusan_isInvalidRight57 = icmp ugt i64 %34, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !34
  %cusan_accessOff58 = sub i64 %cusan_lowerV56, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !34
  %cusan_isInvalidLeft59 = icmp slt i64 %cusan_accessOff58, 0, !dbg !34
  %cusan_isInvalid60 = or i1 %cusan_isInvalidRight57, %cusan_isInvalidLeft59, !dbg !34
  br i1 %cusan_isInvalid60, label %cusan_warn61, label %mem.cont62, !dbg !34, !prof !18

mem.cont62:                                       ; preds = %cusan_warn61, %29
  store float %30, ptr %33, align 4, !dbg !34, !tbaa !29
  tail call void @llvm.nvvm.barrier0(), !dbg !35
  %35 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %32, i64 %31
  %36 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %31, i64 %31
  %37 = and i32 %16, 1
  %38 = and i32 %16, 1022
  %39 = icmp eq i32 %37, 0
  br label %40, !dbg !36

40:                                               ; preds = %163, %mem.cont62
  %41 = phi i32 [ 0, %mem.cont62 ], [ %164, %163 ]
  %42 = icmp samesign ugt i32 %18, %41, !dbg !37
  %43 = icmp eq i32 %16, %41
  %44 = and i1 %42, %43, !dbg !38
  br i1 %44, label %45, label %95, !dbg !38

45:                                               ; preds = %40
  %cusan_lowerV63 = ptrtoint ptr %35 to i64
  %46 = add i64 %cusan_lowerV63, 4
  %cusan_isInvalidRight64 = icmp ugt i64 %46, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024)
  %cusan_accessOff65 = sub i64 %cusan_lowerV63, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64)
  %cusan_isInvalidLeft66 = icmp slt i64 %cusan_accessOff65, 0
  %cusan_isInvalid67 = or i1 %cusan_isInvalidRight64, %cusan_isInvalidLeft66
  br i1 %cusan_isInvalid67, label %cusan_warn68, label %mem.cont69, !prof !18

mem.cont69:                                       ; preds = %cusan_warn68, %45
  %47 = load float, ptr %35, align 4, !tbaa !29
  switch i32 %16, label %.preheader.preheader [
    i32 0, label %89
    i32 1, label %75
  ], !dbg !39

.preheader.preheader:                             ; preds = %mem.cont69
  br label %.preheader, !dbg !39

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont111
  %48 = phi float [ %69, %mem.cont111 ], [ %47, %.preheader.preheader ], !dbg !40
  %49 = phi i32 [ %71, %mem.cont111 ], [ 0, %.preheader.preheader ]
  %50 = zext nneg i32 %49 to i64, !dbg !40
  %51 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %32, i64 %50, !dbg !40
  %cusan_lowerV70 = ptrtoint ptr %51 to i64, !dbg !40
  %52 = add i64 %cusan_lowerV70, 4, !dbg !40
  %cusan_isInvalidRight71 = icmp ugt i64 %52, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !40
  %cusan_accessOff72 = sub i64 %cusan_lowerV70, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !40
  %cusan_isInvalidLeft73 = icmp slt i64 %cusan_accessOff72, 0, !dbg !40
  %cusan_isInvalid74 = or i1 %cusan_isInvalidRight71, %cusan_isInvalidLeft73, !dbg !40
  br i1 %cusan_isInvalid74, label %cusan_warn75, label %mem.cont76, !dbg !40, !prof !18

mem.cont76:                                       ; preds = %cusan_warn75, %.preheader
  %53 = load float, ptr %51, align 4, !dbg !40, !tbaa !29
  %54 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %50, i64 %31, !dbg !41
  %cusan_lowerV77 = ptrtoint ptr %54 to i64, !dbg !41
  %55 = add i64 %cusan_lowerV77, 4, !dbg !41
  %cusan_isInvalidRight78 = icmp ugt i64 %55, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !41
  %cusan_accessOff79 = sub i64 %cusan_lowerV77, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !41
  %cusan_isInvalidLeft80 = icmp slt i64 %cusan_accessOff79, 0, !dbg !41
  %cusan_isInvalid81 = or i1 %cusan_isInvalidRight78, %cusan_isInvalidLeft80, !dbg !41
  br i1 %cusan_isInvalid81, label %cusan_warn82, label %mem.cont83, !dbg !41, !prof !18

mem.cont83:                                       ; preds = %cusan_warn82, %mem.cont76
  %56 = load float, ptr %54, align 4, !dbg !41, !tbaa !29
  %57 = fmul contract float %53, %56, !dbg !42
  %58 = fsub contract float %48, %57, !dbg !43
  %cusan_lowerV84 = ptrtoint ptr %35 to i64, !dbg !43
  %59 = add i64 %cusan_lowerV84, 4, !dbg !43
  %cusan_isInvalidRight85 = icmp ugt i64 %59, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !43
  %cusan_accessOff86 = sub i64 %cusan_lowerV84, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !43
  %cusan_isInvalidLeft87 = icmp slt i64 %cusan_accessOff86, 0, !dbg !43
  %cusan_isInvalid88 = or i1 %cusan_isInvalidRight85, %cusan_isInvalidLeft87, !dbg !43
  br i1 %cusan_isInvalid88, label %cusan_warn89, label %mem.cont90, !dbg !43, !prof !18

mem.cont90:                                       ; preds = %cusan_warn89, %mem.cont83
  store float %58, ptr %35, align 4, !dbg !43, !tbaa !29
  %60 = or disjoint i32 %49, 1, !dbg !44
  %61 = zext nneg i32 %60 to i64, !dbg !40
  %62 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %32, i64 %61, !dbg !40
  %cusan_lowerV91 = ptrtoint ptr %62 to i64, !dbg !40
  %63 = add i64 %cusan_lowerV91, 4, !dbg !40
  %cusan_isInvalidRight92 = icmp ugt i64 %63, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !40
  %cusan_accessOff93 = sub i64 %cusan_lowerV91, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !40
  %cusan_isInvalidLeft94 = icmp slt i64 %cusan_accessOff93, 0, !dbg !40
  %cusan_isInvalid95 = or i1 %cusan_isInvalidRight92, %cusan_isInvalidLeft94, !dbg !40
  br i1 %cusan_isInvalid95, label %cusan_warn96, label %mem.cont97, !dbg !40, !prof !18

mem.cont97:                                       ; preds = %cusan_warn96, %mem.cont90
  %64 = load float, ptr %62, align 4, !dbg !40, !tbaa !29
  %65 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %61, i64 %31, !dbg !41
  %cusan_lowerV98 = ptrtoint ptr %65 to i64, !dbg !41
  %66 = add i64 %cusan_lowerV98, 4, !dbg !41
  %cusan_isInvalidRight99 = icmp ugt i64 %66, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !41
  %cusan_accessOff100 = sub i64 %cusan_lowerV98, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !41
  %cusan_isInvalidLeft101 = icmp slt i64 %cusan_accessOff100, 0, !dbg !41
  %cusan_isInvalid102 = or i1 %cusan_isInvalidRight99, %cusan_isInvalidLeft101, !dbg !41
  br i1 %cusan_isInvalid102, label %cusan_warn103, label %mem.cont104, !dbg !41, !prof !18

mem.cont104:                                      ; preds = %cusan_warn103, %mem.cont97
  %67 = load float, ptr %65, align 4, !dbg !41, !tbaa !29
  %68 = fmul contract float %64, %67, !dbg !42
  %69 = fsub contract float %58, %68, !dbg !43
  %cusan_lowerV105 = ptrtoint ptr %35 to i64, !dbg !43
  %70 = add i64 %cusan_lowerV105, 4, !dbg !43
  %cusan_isInvalidRight106 = icmp ugt i64 %70, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !43
  %cusan_accessOff107 = sub i64 %cusan_lowerV105, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !43
  %cusan_isInvalidLeft108 = icmp slt i64 %cusan_accessOff107, 0, !dbg !43
  %cusan_isInvalid109 = or i1 %cusan_isInvalidRight106, %cusan_isInvalidLeft108, !dbg !43
  br i1 %cusan_isInvalid109, label %cusan_warn110, label %mem.cont111, !dbg !43, !prof !18

mem.cont111:                                      ; preds = %cusan_warn110, %mem.cont104
  store float %69, ptr %35, align 4, !dbg !43, !tbaa !29
  %71 = add nuw i32 %49, 2, !dbg !44
  %72 = icmp eq i32 %71, %38, !dbg !39
  br i1 %72, label %73, label %.preheader, !dbg !39, !llvm.loop !45

73:                                               ; preds = %mem.cont111
  %.lcssa21 = phi float [ %69, %mem.cont111 ], !dbg !43
  %.lcssa = phi i32 [ %71, %mem.cont111 ], !dbg !44
  %74 = zext nneg i32 %.lcssa to i64, !dbg !40
  br label %75, !dbg !39

75:                                               ; preds = %mem.cont69, %73
  %76 = phi float [ %.lcssa21, %73 ], [ poison, %mem.cont69 ]
  %77 = phi float [ %.lcssa21, %73 ], [ %47, %mem.cont69 ]
  %78 = phi i64 [ %74, %73 ], [ 0, %mem.cont69 ]
  br i1 %39, label %89, label %79, !dbg !39

79:                                               ; preds = %75
  %80 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %32, i64 %78, !dbg !40
  %cusan_lowerV112 = ptrtoint ptr %80 to i64, !dbg !40
  %81 = add i64 %cusan_lowerV112, 4, !dbg !40
  %cusan_isInvalidRight113 = icmp ugt i64 %81, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !40
  %cusan_accessOff114 = sub i64 %cusan_lowerV112, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !40
  %cusan_isInvalidLeft115 = icmp slt i64 %cusan_accessOff114, 0, !dbg !40
  %cusan_isInvalid116 = or i1 %cusan_isInvalidRight113, %cusan_isInvalidLeft115, !dbg !40
  br i1 %cusan_isInvalid116, label %cusan_warn117, label %mem.cont118, !dbg !40, !prof !18

mem.cont118:                                      ; preds = %cusan_warn117, %79
  %82 = load float, ptr %80, align 4, !dbg !40, !tbaa !29
  %83 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %78, i64 %31, !dbg !41
  %cusan_lowerV119 = ptrtoint ptr %83 to i64, !dbg !41
  %84 = add i64 %cusan_lowerV119, 4, !dbg !41
  %cusan_isInvalidRight120 = icmp ugt i64 %84, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !41
  %cusan_accessOff121 = sub i64 %cusan_lowerV119, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !41
  %cusan_isInvalidLeft122 = icmp slt i64 %cusan_accessOff121, 0, !dbg !41
  %cusan_isInvalid123 = or i1 %cusan_isInvalidRight120, %cusan_isInvalidLeft122, !dbg !41
  br i1 %cusan_isInvalid123, label %cusan_warn124, label %mem.cont125, !dbg !41, !prof !18

mem.cont125:                                      ; preds = %cusan_warn124, %mem.cont118
  %85 = load float, ptr %83, align 4, !dbg !41, !tbaa !29
  %86 = fmul contract float %82, %85, !dbg !42
  %87 = fsub contract float %77, %86, !dbg !43
  %cusan_lowerV126 = ptrtoint ptr %35 to i64, !dbg !43
  %88 = add i64 %cusan_lowerV126, 4, !dbg !43
  %cusan_isInvalidRight127 = icmp ugt i64 %88, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !43
  %cusan_accessOff128 = sub i64 %cusan_lowerV126, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !43
  %cusan_isInvalidLeft129 = icmp slt i64 %cusan_accessOff128, 0, !dbg !43
  %cusan_isInvalid130 = or i1 %cusan_isInvalidRight127, %cusan_isInvalidLeft129, !dbg !43
  br i1 %cusan_isInvalid130, label %cusan_warn131, label %mem.cont132, !dbg !43, !prof !18

mem.cont132:                                      ; preds = %cusan_warn131, %mem.cont125
  store float %87, ptr %35, align 4, !dbg !43, !tbaa !29
  br label %89, !dbg !48

89:                                               ; preds = %mem.cont69, %mem.cont132, %75
  %90 = phi float [ %76, %75 ], [ %87, %mem.cont132 ], [ %47, %mem.cont69 ], !dbg !49
  %cusan_lowerV133 = ptrtoint ptr %36 to i64, !dbg !48
  %91 = add i64 %cusan_lowerV133, 4, !dbg !48
  %cusan_isInvalidRight134 = icmp ugt i64 %91, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !48
  %cusan_accessOff135 = sub i64 %cusan_lowerV133, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !48
  %cusan_isInvalidLeft136 = icmp slt i64 %cusan_accessOff135, 0, !dbg !48
  %cusan_isInvalid137 = or i1 %cusan_isInvalidRight134, %cusan_isInvalidLeft136, !dbg !48
  br i1 %cusan_isInvalid137, label %cusan_warn138, label %mem.cont139, !dbg !48, !prof !18

mem.cont139:                                      ; preds = %cusan_warn138, %89
  %92 = load float, ptr %36, align 4, !dbg !48, !tbaa !29
  %93 = fdiv contract float %90, %92, !dbg !50
  %cusan_lowerV140 = ptrtoint ptr %35 to i64, !dbg !51
  %94 = add i64 %cusan_lowerV140, 4, !dbg !51
  %cusan_isInvalidRight141 = icmp ugt i64 %94, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !51
  %cusan_accessOff142 = sub i64 %cusan_lowerV140, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !51
  %cusan_isInvalidLeft143 = icmp slt i64 %cusan_accessOff142, 0, !dbg !51
  %cusan_isInvalid144 = or i1 %cusan_isInvalidRight141, %cusan_isInvalidLeft143, !dbg !51
  br i1 %cusan_isInvalid144, label %cusan_warn145, label %mem.cont146, !dbg !51, !prof !18

mem.cont146:                                      ; preds = %cusan_warn145, %mem.cont139
  store float %93, ptr %35, align 4, !dbg !51, !tbaa !29
  br label %95, !dbg !52

95:                                               ; preds = %mem.cont146, %40
  tail call void @llvm.nvvm.barrier0(), !dbg !53
  %96 = icmp samesign uge i32 %18, %41, !dbg !54
  %97 = icmp samesign ugt i32 %16, %41
  %98 = and i1 %96, %97, !dbg !55
  br i1 %98, label %99, label %163, !dbg !55

99:                                               ; preds = %95
  %100 = icmp eq i32 %41, 0, !dbg !56
  %cusan_lowerV147 = ptrtoint ptr %33 to i64, !dbg !57
  %101 = add i64 %cusan_lowerV147, 4, !dbg !57
  %cusan_isInvalidRight148 = icmp ugt i64 %101, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !57
  %cusan_accessOff149 = sub i64 %cusan_lowerV147, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !57
  %cusan_isInvalidLeft150 = icmp slt i64 %cusan_accessOff149, 0, !dbg !57
  %cusan_isInvalid151 = or i1 %cusan_isInvalidRight148, %cusan_isInvalidLeft150, !dbg !57
  br i1 %cusan_isInvalid151, label %cusan_warn152, label %mem.cont153, !dbg !57, !prof !18

mem.cont153:                                      ; preds = %cusan_warn152, %99
  %102 = load float, ptr %33, align 4, !dbg !57, !tbaa !29
  br i1 %100, label %151, label %103, !dbg !58

103:                                              ; preds = %mem.cont153
  %104 = and i32 %41, 1, !dbg !58
  %105 = icmp eq i32 %41, 1, !dbg !58
  br i1 %105, label %136, label %106, !dbg !58

106:                                              ; preds = %103
  %107 = and i32 %41, 2147483646, !dbg !58
  br label %108, !dbg !58

108:                                              ; preds = %mem.cont195, %106
  %109 = phi float [ %102, %106 ], [ %130, %mem.cont195 ], !dbg !59
  %110 = phi i32 [ 0, %106 ], [ %132, %mem.cont195 ]
  %111 = zext nneg i32 %110 to i64, !dbg !59
  %112 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %31, i64 %111, !dbg !59
  %cusan_lowerV154 = ptrtoint ptr %112 to i64, !dbg !59
  %113 = add i64 %cusan_lowerV154, 4, !dbg !59
  %cusan_isInvalidRight155 = icmp ugt i64 %113, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !59
  %cusan_accessOff156 = sub i64 %cusan_lowerV154, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !59
  %cusan_isInvalidLeft157 = icmp slt i64 %cusan_accessOff156, 0, !dbg !59
  %cusan_isInvalid158 = or i1 %cusan_isInvalidRight155, %cusan_isInvalidLeft157, !dbg !59
  br i1 %cusan_isInvalid158, label %cusan_warn159, label %mem.cont160, !dbg !59, !prof !18

mem.cont160:                                      ; preds = %cusan_warn159, %108
  %114 = load float, ptr %112, align 4, !dbg !59, !tbaa !29
  %115 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %111, i64 %32, !dbg !60
  %cusan_lowerV161 = ptrtoint ptr %115 to i64, !dbg !60
  %116 = add i64 %cusan_lowerV161, 4, !dbg !60
  %cusan_isInvalidRight162 = icmp ugt i64 %116, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !60
  %cusan_accessOff163 = sub i64 %cusan_lowerV161, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !60
  %cusan_isInvalidLeft164 = icmp slt i64 %cusan_accessOff163, 0, !dbg !60
  %cusan_isInvalid165 = or i1 %cusan_isInvalidRight162, %cusan_isInvalidLeft164, !dbg !60
  br i1 %cusan_isInvalid165, label %cusan_warn166, label %mem.cont167, !dbg !60, !prof !18

mem.cont167:                                      ; preds = %cusan_warn166, %mem.cont160
  %117 = load float, ptr %115, align 4, !dbg !60, !tbaa !29
  %118 = fmul contract float %114, %117, !dbg !61
  %119 = fsub contract float %109, %118, !dbg !62
  %cusan_lowerV168 = ptrtoint ptr %33 to i64, !dbg !62
  %120 = add i64 %cusan_lowerV168, 4, !dbg !62
  %cusan_isInvalidRight169 = icmp ugt i64 %120, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !62
  %cusan_accessOff170 = sub i64 %cusan_lowerV168, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !62
  %cusan_isInvalidLeft171 = icmp slt i64 %cusan_accessOff170, 0, !dbg !62
  %cusan_isInvalid172 = or i1 %cusan_isInvalidRight169, %cusan_isInvalidLeft171, !dbg !62
  br i1 %cusan_isInvalid172, label %cusan_warn173, label %mem.cont174, !dbg !62, !prof !18

mem.cont174:                                      ; preds = %cusan_warn173, %mem.cont167
  store float %119, ptr %33, align 4, !dbg !62, !tbaa !29
  %121 = or disjoint i32 %110, 1, !dbg !63
  %122 = zext nneg i32 %121 to i64, !dbg !59
  %123 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %31, i64 %122, !dbg !59
  %cusan_lowerV175 = ptrtoint ptr %123 to i64, !dbg !59
  %124 = add i64 %cusan_lowerV175, 4, !dbg !59
  %cusan_isInvalidRight176 = icmp ugt i64 %124, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !59
  %cusan_accessOff177 = sub i64 %cusan_lowerV175, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !59
  %cusan_isInvalidLeft178 = icmp slt i64 %cusan_accessOff177, 0, !dbg !59
  %cusan_isInvalid179 = or i1 %cusan_isInvalidRight176, %cusan_isInvalidLeft178, !dbg !59
  br i1 %cusan_isInvalid179, label %cusan_warn180, label %mem.cont181, !dbg !59, !prof !18

mem.cont181:                                      ; preds = %cusan_warn180, %mem.cont174
  %125 = load float, ptr %123, align 4, !dbg !59, !tbaa !29
  %126 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %122, i64 %32, !dbg !60
  %cusan_lowerV182 = ptrtoint ptr %126 to i64, !dbg !60
  %127 = add i64 %cusan_lowerV182, 4, !dbg !60
  %cusan_isInvalidRight183 = icmp ugt i64 %127, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !60
  %cusan_accessOff184 = sub i64 %cusan_lowerV182, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !60
  %cusan_isInvalidLeft185 = icmp slt i64 %cusan_accessOff184, 0, !dbg !60
  %cusan_isInvalid186 = or i1 %cusan_isInvalidRight183, %cusan_isInvalidLeft185, !dbg !60
  br i1 %cusan_isInvalid186, label %cusan_warn187, label %mem.cont188, !dbg !60, !prof !18

mem.cont188:                                      ; preds = %cusan_warn187, %mem.cont181
  %128 = load float, ptr %126, align 4, !dbg !60, !tbaa !29
  %129 = fmul contract float %125, %128, !dbg !61
  %130 = fsub contract float %119, %129, !dbg !62
  %cusan_lowerV189 = ptrtoint ptr %33 to i64, !dbg !62
  %131 = add i64 %cusan_lowerV189, 4, !dbg !62
  %cusan_isInvalidRight190 = icmp ugt i64 %131, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !62
  %cusan_accessOff191 = sub i64 %cusan_lowerV189, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !62
  %cusan_isInvalidLeft192 = icmp slt i64 %cusan_accessOff191, 0, !dbg !62
  %cusan_isInvalid193 = or i1 %cusan_isInvalidRight190, %cusan_isInvalidLeft192, !dbg !62
  br i1 %cusan_isInvalid193, label %cusan_warn194, label %mem.cont195, !dbg !62, !prof !18

mem.cont195:                                      ; preds = %cusan_warn194, %mem.cont188
  store float %130, ptr %33, align 4, !dbg !62, !tbaa !29
  %132 = add nuw i32 %110, 2, !dbg !63
  %133 = icmp eq i32 %132, %107, !dbg !58
  br i1 %133, label %134, label %108, !dbg !58, !llvm.loop !64

134:                                              ; preds = %mem.cont195
  %.lcssa23 = phi float [ %130, %mem.cont195 ], !dbg !62
  %.lcssa22 = phi i32 [ %132, %mem.cont195 ], !dbg !63
  %135 = zext nneg i32 %.lcssa22 to i64, !dbg !59
  br label %136, !dbg !58

136:                                              ; preds = %134, %103
  %137 = phi float [ poison, %103 ], [ %.lcssa23, %134 ]
  %138 = phi float [ %102, %103 ], [ %.lcssa23, %134 ]
  %139 = phi i64 [ 0, %103 ], [ %135, %134 ]
  %140 = icmp eq i32 %104, 0, !dbg !58
  br i1 %140, label %151, label %141, !dbg !58

141:                                              ; preds = %136
  %142 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %31, i64 %139, !dbg !59
  %cusan_lowerV196 = ptrtoint ptr %142 to i64, !dbg !59
  %143 = add i64 %cusan_lowerV196, 4, !dbg !59
  %cusan_isInvalidRight197 = icmp ugt i64 %143, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !59
  %cusan_accessOff198 = sub i64 %cusan_lowerV196, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !59
  %cusan_isInvalidLeft199 = icmp slt i64 %cusan_accessOff198, 0, !dbg !59
  %cusan_isInvalid200 = or i1 %cusan_isInvalidRight197, %cusan_isInvalidLeft199, !dbg !59
  br i1 %cusan_isInvalid200, label %cusan_warn201, label %mem.cont202, !dbg !59, !prof !18

mem.cont202:                                      ; preds = %cusan_warn201, %141
  %144 = load float, ptr %142, align 4, !dbg !59, !tbaa !29
  %145 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %139, i64 %32, !dbg !60
  %cusan_lowerV203 = ptrtoint ptr %145 to i64, !dbg !60
  %146 = add i64 %cusan_lowerV203, 4, !dbg !60
  %cusan_isInvalidRight204 = icmp ugt i64 %146, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !60
  %cusan_accessOff205 = sub i64 %cusan_lowerV203, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !60
  %cusan_isInvalidLeft206 = icmp slt i64 %cusan_accessOff205, 0, !dbg !60
  %cusan_isInvalid207 = or i1 %cusan_isInvalidRight204, %cusan_isInvalidLeft206, !dbg !60
  br i1 %cusan_isInvalid207, label %cusan_warn208, label %mem.cont209, !dbg !60, !prof !18

mem.cont209:                                      ; preds = %cusan_warn208, %mem.cont202
  %147 = load float, ptr %145, align 4, !dbg !60, !tbaa !29
  %148 = fmul contract float %144, %147, !dbg !61
  %149 = fsub contract float %138, %148, !dbg !62
  %cusan_lowerV210 = ptrtoint ptr %33 to i64, !dbg !62
  %150 = add i64 %cusan_lowerV210, 4, !dbg !62
  %cusan_isInvalidRight211 = icmp ugt i64 %150, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !62
  %cusan_accessOff212 = sub i64 %cusan_lowerV210, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !62
  %cusan_isInvalidLeft213 = icmp slt i64 %cusan_accessOff212, 0, !dbg !62
  %cusan_isInvalid214 = or i1 %cusan_isInvalidRight211, %cusan_isInvalidLeft213, !dbg !62
  br i1 %cusan_isInvalid214, label %cusan_warn215, label %mem.cont216, !dbg !62, !prof !18

mem.cont216:                                      ; preds = %cusan_warn215, %mem.cont209
  store float %149, ptr %33, align 4, !dbg !62, !tbaa !29
  br label %151, !dbg !66

151:                                              ; preds = %mem.cont216, %136, %mem.cont153
  %152 = phi float [ %102, %mem.cont153 ], [ %137, %136 ], [ %149, %mem.cont216 ], !dbg !57
  %153 = zext nneg i32 %41 to i64, !dbg !66
  %154 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %31, i64 %153, !dbg !66
  %cusan_lowerV217 = ptrtoint ptr %154 to i64, !dbg !66
  %155 = add i64 %cusan_lowerV217, 4, !dbg !66
  %cusan_isInvalidRight218 = icmp ugt i64 %155, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !66
  %cusan_accessOff219 = sub i64 %cusan_lowerV217, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !66
  %cusan_isInvalidLeft220 = icmp slt i64 %cusan_accessOff219, 0, !dbg !66
  %cusan_isInvalid221 = or i1 %cusan_isInvalidRight218, %cusan_isInvalidLeft220, !dbg !66
  br i1 %cusan_isInvalid221, label %cusan_warn222, label %mem.cont223, !dbg !66, !prof !18

mem.cont223:                                      ; preds = %cusan_warn222, %151
  %156 = load float, ptr %154, align 4, !dbg !66, !tbaa !29
  %157 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %153, i64 %32, !dbg !67
  %cusan_lowerV224 = ptrtoint ptr %157 to i64, !dbg !67
  %158 = add i64 %cusan_lowerV224, 4, !dbg !67
  %cusan_isInvalidRight225 = icmp ugt i64 %158, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !67
  %cusan_accessOff226 = sub i64 %cusan_lowerV224, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !67
  %cusan_isInvalidLeft227 = icmp slt i64 %cusan_accessOff226, 0, !dbg !67
  %cusan_isInvalid228 = or i1 %cusan_isInvalidRight225, %cusan_isInvalidLeft227, !dbg !67
  br i1 %cusan_isInvalid228, label %cusan_warn229, label %mem.cont230, !dbg !67, !prof !18

mem.cont230:                                      ; preds = %cusan_warn229, %mem.cont223
  %159 = load float, ptr %157, align 4, !dbg !67, !tbaa !29
  %160 = fmul contract float %156, %159, !dbg !68
  %161 = fsub contract float %152, %160, !dbg !57
  %cusan_lowerV231 = ptrtoint ptr %33 to i64, !dbg !57
  %162 = add i64 %cusan_lowerV231, 4, !dbg !57
  %cusan_isInvalidRight232 = icmp ugt i64 %162, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !57
  %cusan_accessOff233 = sub i64 %cusan_lowerV231, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !57
  %cusan_isInvalidLeft234 = icmp slt i64 %cusan_accessOff233, 0, !dbg !57
  %cusan_isInvalid235 = or i1 %cusan_isInvalidRight232, %cusan_isInvalidLeft234, !dbg !57
  br i1 %cusan_isInvalid235, label %cusan_warn236, label %mem.cont237, !dbg !57, !prof !18

mem.cont237:                                      ; preds = %cusan_warn236, %mem.cont230
  store float %161, ptr %33, align 4, !dbg !57, !tbaa !29
  br label %163, !dbg !69

163:                                              ; preds = %mem.cont237, %95
  tail call void @llvm.nvvm.barrier0(), !dbg !70
  %164 = add nuw nsw i32 %41, 1, !dbg !71
  %165 = icmp eq i32 %164, 16, !dbg !72
  br i1 %165, label %166, label %40, !dbg !36, !llvm.loop !73

166:                                              ; preds = %163
  br i1 %22, label %167, label %174, !dbg !75

167:                                              ; preds = %166
  %168 = mul nsw i32 %17, %1
  %169 = add nsw i32 %168, %19
  %170 = sext i32 %169 to i64
  %171 = getelementptr inbounds float, ptr %0, i64 %170
  %cusan_origPtrInt25 = ptrtoint ptr %0 to i64, !dbg !76
  %cusan_gepPtrInt26 = ptrtoint ptr %171 to i64, !dbg !76
  %cusan_isLocalShifted27 = lshr i64 %cusan_origPtrInt25, 48, !dbg !76
  %cusan_isLocal28 = and i64 %cusan_isLocalShifted27, 1, !dbg !76
  %cusan_dynOff29 = mul i64 %cusan_isLocal28, 8, !dbg !76
  %cusan_dynOff30 = add i64 %cusan_dynOff29, 41, !dbg !76
  %cusan_tagPart31 = lshr i64 %cusan_origPtrInt25, %cusan_dynOff30, !dbg !76
  %cusan_tag32 = and i64 %cusan_tagPart31, 63, !dbg !76
  %cusan_shiftBaseSize33 = add i64 %cusan_tag32, 3, !dbg !76
  %cusan_leastBits34 = xor i64 %cusan_origPtrInt25, %cusan_gepPtrInt26, !dbg !76
  %cusan_isInvalid35 = lshr i64 %cusan_leastBits34, %cusan_shiftBaseSize33, !dbg !76
  %cusan_isInvalidCmp36 = icmp ugt i64 %cusan_isInvalid35, 0, !dbg !76
  %cusan_isInvalidZExt37 = zext i1 %cusan_isInvalidCmp36 to i64, !dbg !76
  %cusan_isInvalidShifted38 = shl i64 %cusan_isInvalidZExt37, 63, !dbg !76
  %cusan_newGEPInt39 = or i64 %cusan_gepPtrInt26, %cusan_isInvalidShifted38, !dbg !76
  %cusan_newGEP40 = inttoptr i64 %cusan_newGEPInt39 to ptr, !dbg !76
  %cusan_lowerV238 = ptrtoint ptr %33 to i64, !dbg !76
  %172 = add i64 %cusan_lowerV238, 4, !dbg !76
  %cusan_isInvalidRight239 = icmp ugt i64 %172, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), i64 1024), !dbg !76
  %cusan_accessOff240 = sub i64 %cusan_lowerV238, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr) to i64), !dbg !76
  %cusan_isInvalidLeft241 = icmp slt i64 %cusan_accessOff240, 0, !dbg !76
  %cusan_isInvalid242 = or i1 %cusan_isInvalidRight239, %cusan_isInvalidLeft241, !dbg !76
  br i1 %cusan_isInvalid242, label %cusan_warn243, label %mem.cont244, !dbg !76, !prof !18

mem.cont244:                                      ; preds = %cusan_warn243, %167
  %173 = load float, ptr %33, align 4, !dbg !76, !tbaa !29
  %cusan_ptrInt245 = ptrtoint ptr %cusan_newGEP40 to i64, !dbg !77
  %cusan_isInvalidPtr246 = icmp uge i64 %cusan_ptrInt245, -9223372036854775808, !dbg !77
  %cusan_rawPtrInt247 = and i64 %cusan_ptrInt245, -1152640029630136321, !dbg !77
  %cusan_rawPtr248 = inttoptr i64 %cusan_rawPtrInt247 to ptr, !dbg !77
  %cusan_isLocalShifted249 = lshr i64 %cusan_ptrInt245, 48, !dbg !77
  %cusan_isLocal250 = and i64 %cusan_isLocalShifted249, 1, !dbg !77
  %cusan_dynOff251 = mul i64 %cusan_isLocal250, 8, !dbg !77
  %cusan_dynOff252 = add i64 %cusan_dynOff251, 41, !dbg !77
  %cusan_ptrEpoch253 = lshr i64 %cusan_ptrInt245, 54, !dbg !77
  %cusan_ptrEpochCast254 = trunc i64 %cusan_ptrEpoch253 to i8, !dbg !77
  %cusan_isEpochInvalid255 = icmp ugt i8 %cusan_ptrEpochCast254, %cusan_epochRem, !dbg !77
  %cusan_isLocali1256 = trunc i64 %cusan_isLocal250 to i1, !dbg !77
  %cusan_isEpochInvalidOrPtr257 = and i1 %cusan_isEpochInvalid255, %cusan_isLocali1256, !dbg !77
  %cusan_tagPart258 = lshr i64 %cusan_ptrInt245, %cusan_dynOff252, !dbg !77
  %cusan_tag259 = and i64 %cusan_tagPart258, 63, !dbg !77
  %cusan_alignMask260 = shl i64 8, %cusan_tag259, !dbg !77
  %cusan_alignMask261 = sub i64 %cusan_alignMask260, 1, !dbg !77
  %cusan_alignMask262 = xor i64 %cusan_alignMask261, -1, !dbg !77
  %cusan_alignedPtrInt263 = and i64 %cusan_rawPtrInt247, %cusan_alignMask262, !dbg !77
  %cusan_alignedPtr264 = inttoptr i64 %cusan_alignedPtrInt263 to ptr, !dbg !77
  %cusan_exactSize265 = load i64, ptr %cusan_alignedPtr264, align 8, !dbg !77
  %cusan_bound266 = add i64 %cusan_rawPtrInt247, 4, !dbg !77
  %cusan_sizeBound267 = add i64 %cusan_alignedPtrInt263, %cusan_exactSize265, !dbg !77
  %cusan_isInvalid268 = icmp ugt i64 %cusan_bound266, %cusan_sizeBound267, !dbg !77
  %cusan_accessOff269 = sub i64 %cusan_rawPtrInt247, %cusan_alignedPtrInt263, !dbg !77
  %cusan_isInvalidLeft270 = icmp slt i64 %cusan_accessOff269, 8, !dbg !77
  %cusan_isInvalid271 = or i1 %cusan_isInvalid268, %cusan_isInvalidLeft270, !dbg !77
  %cusan_isInvalidFinal272 = or i1 %cusan_isInvalid271, %cusan_isInvalidPtr246, !dbg !77
  %cusan_isInvalidOrEpoch273 = or i1 %cusan_isInvalidFinal272, %cusan_isEpochInvalidOrPtr257, !dbg !77
  br i1 %cusan_isInvalidOrEpoch273, label %cusan_warn274, label %mem.cont275, !dbg !77, !prof !18

mem.cont275:                                      ; preds = %cusan_warn274, %mem.cont244
  store float %173, ptr %cusan_rawPtr248, align 4, !dbg !77, !tbaa !29, !cusan_instrumented !13
  br label %174, !dbg !78

174:                                              ; preds = %mem.cont275, %166
  ret void, !dbg !79

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn54:                                     ; preds = %23
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !28, !cusan_instrumented !13
  br label %mem.cont55, !dbg !28

cusan_warn61:                                     ; preds = %29
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !34, !cusan_instrumented !13
  br label %mem.cont62, !dbg !34

cusan_warn68:                                     ; preds = %45
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont69

cusan_warn75:                                     ; preds = %.preheader
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !13
  br label %mem.cont76, !dbg !40

cusan_warn82:                                     ; preds = %mem.cont76
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !41, !cusan_instrumented !13
  br label %mem.cont83, !dbg !41

cusan_warn89:                                     ; preds = %mem.cont83
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !13
  br label %mem.cont90, !dbg !43

cusan_warn96:                                     ; preds = %mem.cont90
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !13
  br label %mem.cont97, !dbg !40

cusan_warn103:                                    ; preds = %mem.cont97
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !41, !cusan_instrumented !13
  br label %mem.cont104, !dbg !41

cusan_warn110:                                    ; preds = %mem.cont104
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !13
  br label %mem.cont111, !dbg !43

cusan_warn117:                                    ; preds = %79
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !13
  br label %mem.cont118, !dbg !40

cusan_warn124:                                    ; preds = %mem.cont118
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !41, !cusan_instrumented !13
  br label %mem.cont125, !dbg !41

cusan_warn131:                                    ; preds = %mem.cont125
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !13
  br label %mem.cont132, !dbg !43

cusan_warn138:                                    ; preds = %89
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !48, !cusan_instrumented !13
  br label %mem.cont139, !dbg !48

cusan_warn145:                                    ; preds = %mem.cont139
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !13
  br label %mem.cont146, !dbg !51

cusan_warn152:                                    ; preds = %99
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !13
  br label %mem.cont153, !dbg !57

cusan_warn159:                                    ; preds = %108
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !13
  br label %mem.cont160, !dbg !59

cusan_warn166:                                    ; preds = %mem.cont160
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !60, !cusan_instrumented !13
  br label %mem.cont167, !dbg !60

cusan_warn173:                                    ; preds = %mem.cont167
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !62, !cusan_instrumented !13
  br label %mem.cont174, !dbg !62

cusan_warn180:                                    ; preds = %mem.cont174
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !13
  br label %mem.cont181, !dbg !59

cusan_warn187:                                    ; preds = %mem.cont181
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !60, !cusan_instrumented !13
  br label %mem.cont188, !dbg !60

cusan_warn194:                                    ; preds = %mem.cont188
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !62, !cusan_instrumented !13
  br label %mem.cont195, !dbg !62

cusan_warn201:                                    ; preds = %141
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !59, !cusan_instrumented !13
  br label %mem.cont202, !dbg !59

cusan_warn208:                                    ; preds = %mem.cont202
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !60, !cusan_instrumented !13
  br label %mem.cont209, !dbg !60

cusan_warn215:                                    ; preds = %mem.cont209
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !62, !cusan_instrumented !13
  br label %mem.cont216, !dbg !62

cusan_warn222:                                    ; preds = %151
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !66, !cusan_instrumented !13
  br label %mem.cont223, !dbg !66

cusan_warn229:                                    ; preds = %mem.cont223
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !67, !cusan_instrumented !13
  br label %mem.cont230, !dbg !67

cusan_warn236:                                    ; preds = %mem.cont230
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !13
  br label %mem.cont237, !dbg !57

cusan_warn243:                                    ; preds = %167
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !76, !cusan_instrumented !13
  br label %mem.cont244, !dbg !76

cusan_warn274:                                    ; preds = %mem.cont244
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !77, !cusan_instrumented !13
  br label %mem.cont275, !dbg !77
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z13lud_perimeterPfii(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !80 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !81
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !81
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !81
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !81
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !81
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !81
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !81
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !81
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !81
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !81
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !81
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !81
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !81
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !81
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !81
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !81
  %6 = add i32 %5, %4, !dbg !81
  %7 = add i32 %cusan_tid_x, %6, !dbg !81
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !81
  %9 = mul i32 %cusan_blk_z, %8, !dbg !81
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !81
  %11 = add i32 %10, %9, !dbg !81
  %12 = add i32 %cusan_blk_x, %11, !dbg !81
  %13 = mul i32 %12, %blockSize, !dbg !81
  %14 = add i32 %7, %13, !dbg !81
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !81
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !81
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !81
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !81
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !81
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !81
  %15 = add i64 %cusan_lowerV, 1, !dbg !81
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !81
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !81
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !81
  %cusan_isInvalid80 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !81
  br i1 %cusan_isInvalid80, label %cusan_warn, label %mem.cont, !dbg !81, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !81
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !81
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !81
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !81
  %17 = add i32 %2, %16, !dbg !83
  %18 = icmp slt i32 %17, %1, !dbg !84
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !85
  %20 = add i32 %2, %19, !dbg !86
  %21 = icmp ult i32 %20, %1
  %22 = and i1 %18, %21, !dbg !87
  br i1 %22, label %23, label %29, !dbg !87

23:                                               ; preds = %mem.cont
  %24 = mul i32 %20, %1, !dbg !88
  %25 = add i32 %24, %17, !dbg !89
  %26 = zext i32 %25 to i64, !dbg !90
  %27 = getelementptr inbounds nuw float, ptr %0, i64 %26, !dbg !90
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !90
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64, !dbg !90
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !90
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !90
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !90
  %cusan_dynOff15 = add i64 %cusan_dynOff, 41, !dbg !90
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff15, !dbg !90
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !90
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !90
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !90
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !90
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !90
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !90
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !90
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !90
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !90
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !90
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !90
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !90
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !90
  %cusan_isLocalShifted81 = lshr i64 %cusan_ptrInt, 48, !dbg !90
  %cusan_isLocal82 = and i64 %cusan_isLocalShifted81, 1, !dbg !90
  %cusan_dynOff83 = mul i64 %cusan_isLocal82, 8, !dbg !90
  %cusan_dynOff84 = add i64 %cusan_dynOff83, 41, !dbg !90
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !90
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !90
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !90
  %cusan_isLocali1 = trunc i64 %cusan_isLocal82 to i1, !dbg !90
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !90
  %cusan_tagPart85 = lshr i64 %cusan_ptrInt, %cusan_dynOff84, !dbg !90
  %cusan_tag86 = and i64 %cusan_tagPart85, 63, !dbg !90
  %cusan_alignMask = shl i64 8, %cusan_tag86, !dbg !90
  %cusan_alignMask87 = sub i64 %cusan_alignMask, 1, !dbg !90
  %cusan_alignMask88 = xor i64 %cusan_alignMask87, -1, !dbg !90
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask88, !dbg !90
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !90
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !90
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !90
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !90
  %cusan_isInvalid89 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !90
  %cusan_accessOff90 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !90
  %cusan_isInvalidLeft91 = icmp slt i64 %cusan_accessOff90, 8, !dbg !90
  %cusan_isInvalid92 = or i1 %cusan_isInvalid89, %cusan_isInvalidLeft91, !dbg !90
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid92, %cusan_isInvalidPtr, !dbg !90
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !90
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn93, label %mem.cont94, !dbg !90, !prof !18

mem.cont94:                                       ; preds = %cusan_warn93, %23
  %28 = load float, ptr %cusan_rawPtr, align 4, !dbg !90, !tbaa !29, !cusan_instrumented !13
  br label %29, !dbg !91

29:                                               ; preds = %mem.cont94, %mem.cont
  %30 = phi float [ %28, %mem.cont94 ], [ 0.000000e+00, %mem.cont ]
  %31 = zext nneg i32 %19 to i64, !dbg !86
  %32 = zext nneg i32 %16 to i64, !dbg !86
  %33 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %31, i64 %32, !dbg !86
  %cusan_lowerV95 = ptrtoint ptr %33 to i64, !dbg !86
  %34 = add i64 %cusan_lowerV95, 4, !dbg !86
  %cusan_isInvalidRight96 = icmp ugt i64 %34, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), i64 1024), !dbg !86
  %cusan_accessOff97 = sub i64 %cusan_lowerV95, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft98 = icmp slt i64 %cusan_accessOff97, 0, !dbg !86
  %cusan_isInvalid99 = or i1 %cusan_isInvalidRight96, %cusan_isInvalidLeft98, !dbg !86
  br i1 %cusan_isInvalid99, label %cusan_warn100, label %mem.cont101, !dbg !86, !prof !18

mem.cont101:                                      ; preds = %cusan_warn100, %29
  store float %30, ptr %33, align 4, !dbg !86, !tbaa !29
  tail call void @llvm.nvvm.barrier0(), !dbg !92
  %35 = add i32 %17, 16, !dbg !93
  %36 = icmp slt i32 %20, %1, !dbg !94
  %37 = icmp slt i32 %35, %1
  %38 = and i1 %36, %37, !dbg !95
  br i1 %38, label %39, label %52, !dbg !95

39:                                               ; preds = %mem.cont101
  %40 = mul nsw i32 %20, %1, !dbg !96
  %41 = add nsw i32 %40, %35, !dbg !97
  %42 = sext i32 %41 to i64, !dbg !98
  %43 = getelementptr inbounds float, ptr %0, i64 %42, !dbg !98
  %cusan_origPtrInt16 = ptrtoint ptr %0 to i64, !dbg !98
  %cusan_gepPtrInt17 = ptrtoint ptr %43 to i64, !dbg !98
  %cusan_isLocalShifted18 = lshr i64 %cusan_origPtrInt16, 48, !dbg !98
  %cusan_isLocal19 = and i64 %cusan_isLocalShifted18, 1, !dbg !98
  %cusan_dynOff20 = mul i64 %cusan_isLocal19, 8, !dbg !98
  %cusan_dynOff21 = add i64 %cusan_dynOff20, 41, !dbg !98
  %cusan_tagPart22 = lshr i64 %cusan_origPtrInt16, %cusan_dynOff21, !dbg !98
  %cusan_tag23 = and i64 %cusan_tagPart22, 63, !dbg !98
  %cusan_shiftBaseSize24 = add i64 %cusan_tag23, 3, !dbg !98
  %cusan_leastBits25 = xor i64 %cusan_origPtrInt16, %cusan_gepPtrInt17, !dbg !98
  %cusan_isInvalid26 = lshr i64 %cusan_leastBits25, %cusan_shiftBaseSize24, !dbg !98
  %cusan_isInvalidCmp27 = icmp ugt i64 %cusan_isInvalid26, 0, !dbg !98
  %cusan_isInvalidZExt28 = zext i1 %cusan_isInvalidCmp27 to i64, !dbg !98
  %cusan_isInvalidShifted29 = shl i64 %cusan_isInvalidZExt28, 63, !dbg !98
  %cusan_newGEPInt30 = or i64 %cusan_gepPtrInt17, %cusan_isInvalidShifted29, !dbg !98
  %cusan_newGEP31 = inttoptr i64 %cusan_newGEPInt30 to ptr, !dbg !98
  %cusan_ptrInt102 = ptrtoint ptr %cusan_newGEP31 to i64, !dbg !98
  %cusan_isInvalidPtr103 = icmp uge i64 %cusan_ptrInt102, -9223372036854775808, !dbg !98
  %cusan_rawPtrInt104 = and i64 %cusan_ptrInt102, -1152640029630136321, !dbg !98
  %cusan_rawPtr105 = inttoptr i64 %cusan_rawPtrInt104 to ptr, !dbg !98
  %cusan_isLocalShifted106 = lshr i64 %cusan_ptrInt102, 48, !dbg !98
  %cusan_isLocal107 = and i64 %cusan_isLocalShifted106, 1, !dbg !98
  %cusan_dynOff108 = mul i64 %cusan_isLocal107, 8, !dbg !98
  %cusan_dynOff109 = add i64 %cusan_dynOff108, 41, !dbg !98
  %cusan_ptrEpoch110 = lshr i64 %cusan_ptrInt102, 54, !dbg !98
  %cusan_ptrEpochCast111 = trunc i64 %cusan_ptrEpoch110 to i8, !dbg !98
  %cusan_isEpochInvalid112 = icmp ugt i8 %cusan_ptrEpochCast111, %cusan_epochRem, !dbg !98
  %cusan_isLocali1113 = trunc i64 %cusan_isLocal107 to i1, !dbg !98
  %cusan_isEpochInvalidOrPtr114 = and i1 %cusan_isEpochInvalid112, %cusan_isLocali1113, !dbg !98
  %cusan_tagPart115 = lshr i64 %cusan_ptrInt102, %cusan_dynOff109, !dbg !98
  %cusan_tag116 = and i64 %cusan_tagPart115, 63, !dbg !98
  %cusan_alignMask117 = shl i64 8, %cusan_tag116, !dbg !98
  %cusan_alignMask118 = sub i64 %cusan_alignMask117, 1, !dbg !98
  %cusan_alignMask119 = xor i64 %cusan_alignMask118, -1, !dbg !98
  %cusan_alignedPtrInt120 = and i64 %cusan_rawPtrInt104, %cusan_alignMask119, !dbg !98
  %cusan_alignedPtr121 = inttoptr i64 %cusan_alignedPtrInt120 to ptr, !dbg !98
  %cusan_exactSize122 = load i64, ptr %cusan_alignedPtr121, align 8, !dbg !98
  %cusan_bound123 = add i64 %cusan_rawPtrInt104, 4, !dbg !98
  %cusan_sizeBound124 = add i64 %cusan_alignedPtrInt120, %cusan_exactSize122, !dbg !98
  %cusan_isInvalid125 = icmp ugt i64 %cusan_bound123, %cusan_sizeBound124, !dbg !98
  %cusan_accessOff126 = sub i64 %cusan_rawPtrInt104, %cusan_alignedPtrInt120, !dbg !98
  %cusan_isInvalidLeft127 = icmp slt i64 %cusan_accessOff126, 8, !dbg !98
  %cusan_isInvalid128 = or i1 %cusan_isInvalid125, %cusan_isInvalidLeft127, !dbg !98
  %cusan_isInvalidFinal129 = or i1 %cusan_isInvalid128, %cusan_isInvalidPtr103, !dbg !98
  %cusan_isInvalidOrEpoch130 = or i1 %cusan_isInvalidFinal129, %cusan_isEpochInvalidOrPtr114, !dbg !98
  br i1 %cusan_isInvalidOrEpoch130, label %cusan_warn131, label %mem.cont132, !dbg !98, !prof !18

mem.cont132:                                      ; preds = %cusan_warn131, %39
  %44 = load float, ptr %cusan_rawPtr105, align 4, !dbg !98, !tbaa !29, !cusan_instrumented !13
  %45 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %31, i64 %32, !dbg !86
  %cusan_lowerV133 = ptrtoint ptr %45 to i64, !dbg !86
  %46 = add i64 %cusan_lowerV133, 4, !dbg !86
  %cusan_isInvalidRight134 = icmp ugt i64 %46, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !86
  %cusan_accessOff135 = sub i64 %cusan_lowerV133, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft136 = icmp slt i64 %cusan_accessOff135, 0, !dbg !86
  %cusan_isInvalid137 = or i1 %cusan_isInvalidRight134, %cusan_isInvalidLeft136, !dbg !86
  br i1 %cusan_isInvalid137, label %cusan_warn138, label %mem.cont139, !dbg !86, !prof !18

mem.cont139:                                      ; preds = %cusan_warn138, %mem.cont132
  store float %44, ptr %45, align 4, !dbg !86, !tbaa !29
  %47 = mul nsw i32 %35, %1, !dbg !99
  %48 = add nsw i32 %47, %20, !dbg !100
  %49 = sext i32 %48 to i64, !dbg !101
  %50 = getelementptr inbounds float, ptr %0, i64 %49, !dbg !101
  %cusan_origPtrInt32 = ptrtoint ptr %0 to i64, !dbg !101
  %cusan_gepPtrInt33 = ptrtoint ptr %50 to i64, !dbg !101
  %cusan_isLocalShifted34 = lshr i64 %cusan_origPtrInt32, 48, !dbg !101
  %cusan_isLocal35 = and i64 %cusan_isLocalShifted34, 1, !dbg !101
  %cusan_dynOff36 = mul i64 %cusan_isLocal35, 8, !dbg !101
  %cusan_dynOff37 = add i64 %cusan_dynOff36, 41, !dbg !101
  %cusan_tagPart38 = lshr i64 %cusan_origPtrInt32, %cusan_dynOff37, !dbg !101
  %cusan_tag39 = and i64 %cusan_tagPart38, 63, !dbg !101
  %cusan_shiftBaseSize40 = add i64 %cusan_tag39, 3, !dbg !101
  %cusan_leastBits41 = xor i64 %cusan_origPtrInt32, %cusan_gepPtrInt33, !dbg !101
  %cusan_isInvalid42 = lshr i64 %cusan_leastBits41, %cusan_shiftBaseSize40, !dbg !101
  %cusan_isInvalidCmp43 = icmp ugt i64 %cusan_isInvalid42, 0, !dbg !101
  %cusan_isInvalidZExt44 = zext i1 %cusan_isInvalidCmp43 to i64, !dbg !101
  %cusan_isInvalidShifted45 = shl i64 %cusan_isInvalidZExt44, 63, !dbg !101
  %cusan_newGEPInt46 = or i64 %cusan_gepPtrInt33, %cusan_isInvalidShifted45, !dbg !101
  %cusan_newGEP47 = inttoptr i64 %cusan_newGEPInt46 to ptr, !dbg !101
  %cusan_ptrInt140 = ptrtoint ptr %cusan_newGEP47 to i64, !dbg !101
  %cusan_isInvalidPtr141 = icmp uge i64 %cusan_ptrInt140, -9223372036854775808, !dbg !101
  %cusan_rawPtrInt142 = and i64 %cusan_ptrInt140, -1152640029630136321, !dbg !101
  %cusan_rawPtr143 = inttoptr i64 %cusan_rawPtrInt142 to ptr, !dbg !101
  %cusan_isLocalShifted144 = lshr i64 %cusan_ptrInt140, 48, !dbg !101
  %cusan_isLocal145 = and i64 %cusan_isLocalShifted144, 1, !dbg !101
  %cusan_dynOff146 = mul i64 %cusan_isLocal145, 8, !dbg !101
  %cusan_dynOff147 = add i64 %cusan_dynOff146, 41, !dbg !101
  %cusan_ptrEpoch148 = lshr i64 %cusan_ptrInt140, 54, !dbg !101
  %cusan_ptrEpochCast149 = trunc i64 %cusan_ptrEpoch148 to i8, !dbg !101
  %cusan_isEpochInvalid150 = icmp ugt i8 %cusan_ptrEpochCast149, %cusan_epochRem, !dbg !101
  %cusan_isLocali1151 = trunc i64 %cusan_isLocal145 to i1, !dbg !101
  %cusan_isEpochInvalidOrPtr152 = and i1 %cusan_isEpochInvalid150, %cusan_isLocali1151, !dbg !101
  %cusan_tagPart153 = lshr i64 %cusan_ptrInt140, %cusan_dynOff147, !dbg !101
  %cusan_tag154 = and i64 %cusan_tagPart153, 63, !dbg !101
  %cusan_alignMask155 = shl i64 8, %cusan_tag154, !dbg !101
  %cusan_alignMask156 = sub i64 %cusan_alignMask155, 1, !dbg !101
  %cusan_alignMask157 = xor i64 %cusan_alignMask156, -1, !dbg !101
  %cusan_alignedPtrInt158 = and i64 %cusan_rawPtrInt142, %cusan_alignMask157, !dbg !101
  %cusan_alignedPtr159 = inttoptr i64 %cusan_alignedPtrInt158 to ptr, !dbg !101
  %cusan_exactSize160 = load i64, ptr %cusan_alignedPtr159, align 8, !dbg !101
  %cusan_bound161 = add i64 %cusan_rawPtrInt142, 4, !dbg !101
  %cusan_sizeBound162 = add i64 %cusan_alignedPtrInt158, %cusan_exactSize160, !dbg !101
  %cusan_isInvalid163 = icmp ugt i64 %cusan_bound161, %cusan_sizeBound162, !dbg !101
  %cusan_accessOff164 = sub i64 %cusan_rawPtrInt142, %cusan_alignedPtrInt158, !dbg !101
  %cusan_isInvalidLeft165 = icmp slt i64 %cusan_accessOff164, 8, !dbg !101
  %cusan_isInvalid166 = or i1 %cusan_isInvalid163, %cusan_isInvalidLeft165, !dbg !101
  %cusan_isInvalidFinal167 = or i1 %cusan_isInvalid166, %cusan_isInvalidPtr141, !dbg !101
  %cusan_isInvalidOrEpoch168 = or i1 %cusan_isInvalidFinal167, %cusan_isEpochInvalidOrPtr152, !dbg !101
  br i1 %cusan_isInvalidOrEpoch168, label %cusan_warn169, label %mem.cont170, !dbg !101, !prof !18

mem.cont170:                                      ; preds = %cusan_warn169, %mem.cont139
  %51 = load float, ptr %cusan_rawPtr143, align 4, !dbg !101, !tbaa !29, !cusan_instrumented !13
  br label %55, !dbg !102

52:                                               ; preds = %mem.cont101
  %53 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %31, i64 %32, !dbg !86
  %cusan_lowerV171 = ptrtoint ptr %53 to i64, !dbg !86
  %54 = add i64 %cusan_lowerV171, 4, !dbg !86
  %cusan_isInvalidRight172 = icmp ugt i64 %54, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !86
  %cusan_accessOff173 = sub i64 %cusan_lowerV171, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft174 = icmp slt i64 %cusan_accessOff173, 0, !dbg !86
  %cusan_isInvalid175 = or i1 %cusan_isInvalidRight172, %cusan_isInvalidLeft174, !dbg !86
  br i1 %cusan_isInvalid175, label %cusan_warn176, label %mem.cont177, !dbg !86, !prof !18

mem.cont177:                                      ; preds = %cusan_warn176, %52
  store float 0.000000e+00, ptr %53, align 4, !dbg !86, !tbaa !29
  br label %55, !dbg !103

55:                                               ; preds = %mem.cont177, %mem.cont170
  %56 = phi float [ %51, %mem.cont170 ], [ 0.000000e+00, %mem.cont177 ]
  %57 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr), i64 0, i64 %32, i64 %31, !dbg !86
  %cusan_lowerV178 = ptrtoint ptr %57 to i64, !dbg !86
  %58 = add i64 %cusan_lowerV178, 4, !dbg !86
  %cusan_isInvalidRight179 = icmp ugt i64 %58, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !86
  %cusan_accessOff180 = sub i64 %cusan_lowerV178, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), !dbg !86
  %cusan_isInvalidLeft181 = icmp slt i64 %cusan_accessOff180, 0, !dbg !86
  %cusan_isInvalid182 = or i1 %cusan_isInvalidRight179, %cusan_isInvalidLeft181, !dbg !86
  br i1 %cusan_isInvalid182, label %cusan_warn183, label %mem.cont184, !dbg !86, !prof !18

mem.cont184:                                      ; preds = %cusan_warn183, %55
  store float %56, ptr %57, align 4, !dbg !86, !tbaa !29
  tail call void @llvm.nvvm.barrier0(), !dbg !104
  %59 = icmp samesign ult i32 %16, 16
  %60 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %31, i64 %32
  %61 = and i32 %19, 1
  %62 = icmp eq i32 %19, 1
  %63 = and i32 %19, 1022
  %64 = icmp eq i32 %61, 0
  br label %67, !dbg !105

65:                                               ; preds = %114
  %66 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %31, i64 %31
  br label %117, !dbg !106

67:                                               ; preds = %114, %mem.cont184
  %68 = phi i32 [ 1, %mem.cont184 ], [ %115, %114 ]
  %69 = icmp eq i32 %19, %68, !dbg !107
  %70 = and i1 %59, %69, !dbg !108
  br i1 %70, label %71, label %114, !dbg !108

71:                                               ; preds = %67
  %cusan_lowerV185 = ptrtoint ptr %60 to i64
  %72 = add i64 %cusan_lowerV185, 4
  %cusan_isInvalidRight186 = icmp ugt i64 %72, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), i64 1024)
  %cusan_accessOff187 = sub i64 %cusan_lowerV185, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64)
  %cusan_isInvalidLeft188 = icmp slt i64 %cusan_accessOff187, 0
  %cusan_isInvalid189 = or i1 %cusan_isInvalidRight186, %cusan_isInvalidLeft188
  br i1 %cusan_isInvalid189, label %cusan_warn190, label %mem.cont191, !prof !18

mem.cont191:                                      ; preds = %cusan_warn190, %71
  %73 = load float, ptr %60, align 4, !tbaa !29
  br i1 %62, label %101, label %.preheader.preheader, !dbg !109

.preheader.preheader:                             ; preds = %mem.cont191
  br label %.preheader, !dbg !109

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont233
  %74 = phi i32 [ %97, %mem.cont233 ], [ 0, %.preheader.preheader ]
  %75 = phi float [ %95, %mem.cont233 ], [ %73, %.preheader.preheader ]
  %76 = zext nneg i32 %74 to i64, !dbg !110
  %77 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %31, i64 %76, !dbg !110
  %cusan_lowerV192 = ptrtoint ptr %77 to i64, !dbg !110
  %78 = add i64 %cusan_lowerV192, 4, !dbg !110
  %cusan_isInvalidRight193 = icmp ugt i64 %78, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), i64 1024), !dbg !110
  %cusan_accessOff194 = sub i64 %cusan_lowerV192, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), !dbg !110
  %cusan_isInvalidLeft195 = icmp slt i64 %cusan_accessOff194, 0, !dbg !110
  %cusan_isInvalid196 = or i1 %cusan_isInvalidRight193, %cusan_isInvalidLeft195, !dbg !110
  br i1 %cusan_isInvalid196, label %cusan_warn197, label %mem.cont198, !dbg !110, !prof !18

mem.cont198:                                      ; preds = %cusan_warn197, %.preheader
  %79 = load float, ptr %77, align 4, !dbg !110, !tbaa !29
  %80 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %76, i64 %32, !dbg !111
  %cusan_lowerV199 = ptrtoint ptr %80 to i64, !dbg !111
  %81 = add i64 %cusan_lowerV199, 4, !dbg !111
  %cusan_isInvalidRight200 = icmp ugt i64 %81, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !111
  %cusan_accessOff201 = sub i64 %cusan_lowerV199, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft202 = icmp slt i64 %cusan_accessOff201, 0, !dbg !111
  %cusan_isInvalid203 = or i1 %cusan_isInvalidRight200, %cusan_isInvalidLeft202, !dbg !111
  br i1 %cusan_isInvalid203, label %cusan_warn204, label %mem.cont205, !dbg !111, !prof !18

mem.cont205:                                      ; preds = %cusan_warn204, %mem.cont198
  %82 = load float, ptr %80, align 4, !dbg !111, !tbaa !29
  %83 = fmul contract float %79, %82, !dbg !112
  %84 = fsub contract float %75, %83, !dbg !113
  %cusan_lowerV206 = ptrtoint ptr %60 to i64, !dbg !113
  %85 = add i64 %cusan_lowerV206, 4, !dbg !113
  %cusan_isInvalidRight207 = icmp ugt i64 %85, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !113
  %cusan_accessOff208 = sub i64 %cusan_lowerV206, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft209 = icmp slt i64 %cusan_accessOff208, 0, !dbg !113
  %cusan_isInvalid210 = or i1 %cusan_isInvalidRight207, %cusan_isInvalidLeft209, !dbg !113
  br i1 %cusan_isInvalid210, label %cusan_warn211, label %mem.cont212, !dbg !113, !prof !18

mem.cont212:                                      ; preds = %cusan_warn211, %mem.cont205
  store float %84, ptr %60, align 4, !dbg !113, !tbaa !29
  %86 = or disjoint i32 %74, 1, !dbg !114
  %87 = zext nneg i32 %86 to i64, !dbg !110
  %88 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %31, i64 %87, !dbg !110
  %cusan_lowerV213 = ptrtoint ptr %88 to i64, !dbg !110
  %89 = add i64 %cusan_lowerV213, 4, !dbg !110
  %cusan_isInvalidRight214 = icmp ugt i64 %89, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), i64 1024), !dbg !110
  %cusan_accessOff215 = sub i64 %cusan_lowerV213, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), !dbg !110
  %cusan_isInvalidLeft216 = icmp slt i64 %cusan_accessOff215, 0, !dbg !110
  %cusan_isInvalid217 = or i1 %cusan_isInvalidRight214, %cusan_isInvalidLeft216, !dbg !110
  br i1 %cusan_isInvalid217, label %cusan_warn218, label %mem.cont219, !dbg !110, !prof !18

mem.cont219:                                      ; preds = %cusan_warn218, %mem.cont212
  %90 = load float, ptr %88, align 4, !dbg !110, !tbaa !29
  %91 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %87, i64 %32, !dbg !111
  %cusan_lowerV220 = ptrtoint ptr %91 to i64, !dbg !111
  %92 = add i64 %cusan_lowerV220, 4, !dbg !111
  %cusan_isInvalidRight221 = icmp ugt i64 %92, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !111
  %cusan_accessOff222 = sub i64 %cusan_lowerV220, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft223 = icmp slt i64 %cusan_accessOff222, 0, !dbg !111
  %cusan_isInvalid224 = or i1 %cusan_isInvalidRight221, %cusan_isInvalidLeft223, !dbg !111
  br i1 %cusan_isInvalid224, label %cusan_warn225, label %mem.cont226, !dbg !111, !prof !18

mem.cont226:                                      ; preds = %cusan_warn225, %mem.cont219
  %93 = load float, ptr %91, align 4, !dbg !111, !tbaa !29
  %94 = fmul contract float %90, %93, !dbg !112
  %95 = fsub contract float %84, %94, !dbg !113
  %cusan_lowerV227 = ptrtoint ptr %60 to i64, !dbg !113
  %96 = add i64 %cusan_lowerV227, 4, !dbg !113
  %cusan_isInvalidRight228 = icmp ugt i64 %96, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !113
  %cusan_accessOff229 = sub i64 %cusan_lowerV227, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft230 = icmp slt i64 %cusan_accessOff229, 0, !dbg !113
  %cusan_isInvalid231 = or i1 %cusan_isInvalidRight228, %cusan_isInvalidLeft230, !dbg !113
  br i1 %cusan_isInvalid231, label %cusan_warn232, label %mem.cont233, !dbg !113, !prof !18

mem.cont233:                                      ; preds = %cusan_warn232, %mem.cont226
  store float %95, ptr %60, align 4, !dbg !113, !tbaa !29
  %97 = add nuw i32 %74, 2, !dbg !114
  %98 = icmp eq i32 %97, %63, !dbg !109
  br i1 %98, label %99, label %.preheader, !dbg !109, !llvm.loop !115

99:                                               ; preds = %mem.cont233
  %.lcssa14 = phi float [ %95, %mem.cont233 ], !dbg !113
  %.lcssa = phi i32 [ %97, %mem.cont233 ], !dbg !114
  %100 = zext nneg i32 %.lcssa to i64, !dbg !110
  br label %101, !dbg !109

101:                                              ; preds = %99, %mem.cont191
  %102 = phi i64 [ 0, %mem.cont191 ], [ %100, %99 ]
  %103 = phi float [ %73, %mem.cont191 ], [ %.lcssa14, %99 ]
  br i1 %64, label %114, label %104, !dbg !109

104:                                              ; preds = %101
  %105 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %31, i64 %102, !dbg !110
  %cusan_lowerV234 = ptrtoint ptr %105 to i64, !dbg !110
  %106 = add i64 %cusan_lowerV234, 4, !dbg !110
  %cusan_isInvalidRight235 = icmp ugt i64 %106, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), i64 1024), !dbg !110
  %cusan_accessOff236 = sub i64 %cusan_lowerV234, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), !dbg !110
  %cusan_isInvalidLeft237 = icmp slt i64 %cusan_accessOff236, 0, !dbg !110
  %cusan_isInvalid238 = or i1 %cusan_isInvalidRight235, %cusan_isInvalidLeft237, !dbg !110
  br i1 %cusan_isInvalid238, label %cusan_warn239, label %mem.cont240, !dbg !110, !prof !18

mem.cont240:                                      ; preds = %cusan_warn239, %104
  %107 = load float, ptr %105, align 4, !dbg !110, !tbaa !29
  %108 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %102, i64 %32, !dbg !111
  %cusan_lowerV241 = ptrtoint ptr %108 to i64, !dbg !111
  %109 = add i64 %cusan_lowerV241, 4, !dbg !111
  %cusan_isInvalidRight242 = icmp ugt i64 %109, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !111
  %cusan_accessOff243 = sub i64 %cusan_lowerV241, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), !dbg !111
  %cusan_isInvalidLeft244 = icmp slt i64 %cusan_accessOff243, 0, !dbg !111
  %cusan_isInvalid245 = or i1 %cusan_isInvalidRight242, %cusan_isInvalidLeft244, !dbg !111
  br i1 %cusan_isInvalid245, label %cusan_warn246, label %mem.cont247, !dbg !111, !prof !18

mem.cont247:                                      ; preds = %cusan_warn246, %mem.cont240
  %110 = load float, ptr %108, align 4, !dbg !111, !tbaa !29
  %111 = fmul contract float %107, %110, !dbg !112
  %112 = fsub contract float %103, %111, !dbg !113
  %cusan_lowerV248 = ptrtoint ptr %60 to i64, !dbg !113
  %113 = add i64 %cusan_lowerV248, 4, !dbg !113
  %cusan_isInvalidRight249 = icmp ugt i64 %113, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !113
  %cusan_accessOff250 = sub i64 %cusan_lowerV248, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), !dbg !113
  %cusan_isInvalidLeft251 = icmp slt i64 %cusan_accessOff250, 0, !dbg !113
  %cusan_isInvalid252 = or i1 %cusan_isInvalidRight249, %cusan_isInvalidLeft251, !dbg !113
  br i1 %cusan_isInvalid252, label %cusan_warn253, label %mem.cont254, !dbg !113, !prof !18

mem.cont254:                                      ; preds = %cusan_warn253, %mem.cont247
  store float %112, ptr %60, align 4, !dbg !113, !tbaa !29
  br label %114, !dbg !117

114:                                              ; preds = %mem.cont254, %101, %67
  tail call void @llvm.nvvm.barrier0(), !dbg !117
  %115 = add nuw nsw i32 %68, 1, !dbg !118
  %116 = icmp eq i32 %115, 16, !dbg !119
  br i1 %116, label %65, label %67, !dbg !105, !llvm.loop !120

117:                                              ; preds = %144, %65
  %118 = phi i32 [ 0, %65 ], [ %145, %144 ]
  %119 = icmp eq i32 %19, %118, !dbg !122
  %120 = and i1 %59, %119, !dbg !123
  br i1 %120, label %121, label %128, !dbg !123

121:                                              ; preds = %117
  %cusan_lowerV255 = ptrtoint ptr %66 to i64, !dbg !124
  %122 = add i64 %cusan_lowerV255, 4, !dbg !124
  %cusan_isInvalidRight256 = icmp ugt i64 %122, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), i64 1024), !dbg !124
  %cusan_accessOff257 = sub i64 %cusan_lowerV255, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), !dbg !124
  %cusan_isInvalidLeft258 = icmp slt i64 %cusan_accessOff257, 0, !dbg !124
  %cusan_isInvalid259 = or i1 %cusan_isInvalidRight256, %cusan_isInvalidLeft258, !dbg !124
  br i1 %cusan_isInvalid259, label %cusan_warn260, label %mem.cont261, !dbg !124, !prof !18

mem.cont261:                                      ; preds = %cusan_warn260, %121
  %123 = load float, ptr %66, align 4, !dbg !124, !tbaa !29
  %cusan_lowerV262 = ptrtoint ptr %57 to i64, !dbg !125
  %124 = add i64 %cusan_lowerV262, 4, !dbg !125
  %cusan_isInvalidRight263 = icmp ugt i64 %124, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !125
  %cusan_accessOff264 = sub i64 %cusan_lowerV262, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), !dbg !125
  %cusan_isInvalidLeft265 = icmp slt i64 %cusan_accessOff264, 0, !dbg !125
  %cusan_isInvalid266 = or i1 %cusan_isInvalidRight263, %cusan_isInvalidLeft265, !dbg !125
  br i1 %cusan_isInvalid266, label %cusan_warn267, label %mem.cont268, !dbg !125, !prof !18

mem.cont268:                                      ; preds = %cusan_warn267, %mem.cont261
  %125 = load float, ptr %57, align 4, !dbg !125, !tbaa !29
  %126 = fdiv contract float %125, %123, !dbg !125
  %cusan_lowerV269 = ptrtoint ptr %57 to i64, !dbg !125
  %127 = add i64 %cusan_lowerV269, 4, !dbg !125
  %cusan_isInvalidRight270 = icmp ugt i64 %127, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !125
  %cusan_accessOff271 = sub i64 %cusan_lowerV269, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), !dbg !125
  %cusan_isInvalidLeft272 = icmp slt i64 %cusan_accessOff271, 0, !dbg !125
  %cusan_isInvalid273 = or i1 %cusan_isInvalidRight270, %cusan_isInvalidLeft272, !dbg !125
  br i1 %cusan_isInvalid273, label %cusan_warn274, label %mem.cont275, !dbg !125, !prof !18

mem.cont275:                                      ; preds = %cusan_warn274, %mem.cont268
  store float %126, ptr %57, align 4, !dbg !125, !tbaa !29
  br label %128, !dbg !126

128:                                              ; preds = %mem.cont275, %117
  tail call void @llvm.nvvm.barrier0(), !dbg !127
  %129 = icmp samesign ugt i32 %19, %118, !dbg !128
  %130 = and i1 %59, %129, !dbg !129
  br i1 %130, label %131, label %144, !dbg !129

131:                                              ; preds = %128
  %132 = zext nneg i32 %118 to i64, !dbg !130
  %133 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr), i64 0, i64 %32, i64 %132, !dbg !130
  %cusan_lowerV276 = ptrtoint ptr %133 to i64, !dbg !130
  %134 = add i64 %cusan_lowerV276, 4, !dbg !130
  %cusan_isInvalidRight277 = icmp ugt i64 %134, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !130
  %cusan_accessOff278 = sub i64 %cusan_lowerV276, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), !dbg !130
  %cusan_isInvalidLeft279 = icmp slt i64 %cusan_accessOff278, 0, !dbg !130
  %cusan_isInvalid280 = or i1 %cusan_isInvalidRight277, %cusan_isInvalidLeft279, !dbg !130
  br i1 %cusan_isInvalid280, label %cusan_warn281, label %mem.cont282, !dbg !130, !prof !18

mem.cont282:                                      ; preds = %cusan_warn281, %131
  %135 = load float, ptr %133, align 4, !dbg !130, !tbaa !29
  %136 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %132, i64 %31, !dbg !131
  %cusan_lowerV283 = ptrtoint ptr %136 to i64, !dbg !131
  %137 = add i64 %cusan_lowerV283, 4, !dbg !131
  %cusan_isInvalidRight284 = icmp ugt i64 %137, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), i64 1024), !dbg !131
  %cusan_accessOff285 = sub i64 %cusan_lowerV283, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr) to i64), !dbg !131
  %cusan_isInvalidLeft286 = icmp slt i64 %cusan_accessOff285, 0, !dbg !131
  %cusan_isInvalid287 = or i1 %cusan_isInvalidRight284, %cusan_isInvalidLeft286, !dbg !131
  br i1 %cusan_isInvalid287, label %cusan_warn288, label %mem.cont289, !dbg !131, !prof !18

mem.cont289:                                      ; preds = %cusan_warn288, %mem.cont282
  %138 = load float, ptr %136, align 4, !dbg !131, !tbaa !29
  %139 = fmul contract float %135, %138, !dbg !132
  %cusan_lowerV290 = ptrtoint ptr %57 to i64, !dbg !133
  %140 = add i64 %cusan_lowerV290, 4, !dbg !133
  %cusan_isInvalidRight291 = icmp ugt i64 %140, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !133
  %cusan_accessOff292 = sub i64 %cusan_lowerV290, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), !dbg !133
  %cusan_isInvalidLeft293 = icmp slt i64 %cusan_accessOff292, 0, !dbg !133
  %cusan_isInvalid294 = or i1 %cusan_isInvalidRight291, %cusan_isInvalidLeft293, !dbg !133
  br i1 %cusan_isInvalid294, label %cusan_warn295, label %mem.cont296, !dbg !133, !prof !18

mem.cont296:                                      ; preds = %cusan_warn295, %mem.cont289
  %141 = load float, ptr %57, align 4, !dbg !133, !tbaa !29
  %142 = fsub contract float %141, %139, !dbg !133
  %cusan_lowerV297 = ptrtoint ptr %57 to i64, !dbg !133
  %143 = add i64 %cusan_lowerV297, 4, !dbg !133
  %cusan_isInvalidRight298 = icmp ugt i64 %143, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !133
  %cusan_accessOff299 = sub i64 %cusan_lowerV297, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), !dbg !133
  %cusan_isInvalidLeft300 = icmp slt i64 %cusan_accessOff299, 0, !dbg !133
  %cusan_isInvalid301 = or i1 %cusan_isInvalidRight298, %cusan_isInvalidLeft300, !dbg !133
  br i1 %cusan_isInvalid301, label %cusan_warn302, label %mem.cont303, !dbg !133, !prof !18

mem.cont303:                                      ; preds = %cusan_warn302, %mem.cont296
  store float %142, ptr %57, align 4, !dbg !133, !tbaa !29
  br label %144, !dbg !134

144:                                              ; preds = %mem.cont303, %128
  tail call void @llvm.nvvm.barrier0(), !dbg !135
  %145 = add nuw nsw i32 %118, 1, !dbg !136
  %146 = icmp eq i32 %145, 16, !dbg !137
  br i1 %146, label %147, label %117, !dbg !106, !llvm.loop !138

147:                                              ; preds = %144
  br i1 %38, label %148, label %161, !dbg !140

148:                                              ; preds = %147
  %149 = mul nsw i32 %20, %1
  %150 = add nsw i32 %149, %35
  %151 = sext i32 %150 to i64
  %152 = getelementptr inbounds float, ptr %0, i64 %151
  %cusan_origPtrInt48 = ptrtoint ptr %0 to i64, !dbg !141
  %cusan_gepPtrInt49 = ptrtoint ptr %152 to i64, !dbg !141
  %cusan_isLocalShifted50 = lshr i64 %cusan_origPtrInt48, 48, !dbg !141
  %cusan_isLocal51 = and i64 %cusan_isLocalShifted50, 1, !dbg !141
  %cusan_dynOff52 = mul i64 %cusan_isLocal51, 8, !dbg !141
  %cusan_dynOff53 = add i64 %cusan_dynOff52, 41, !dbg !141
  %cusan_tagPart54 = lshr i64 %cusan_origPtrInt48, %cusan_dynOff53, !dbg !141
  %cusan_tag55 = and i64 %cusan_tagPart54, 63, !dbg !141
  %cusan_shiftBaseSize56 = add i64 %cusan_tag55, 3, !dbg !141
  %cusan_leastBits57 = xor i64 %cusan_origPtrInt48, %cusan_gepPtrInt49, !dbg !141
  %cusan_isInvalid58 = lshr i64 %cusan_leastBits57, %cusan_shiftBaseSize56, !dbg !141
  %cusan_isInvalidCmp59 = icmp ugt i64 %cusan_isInvalid58, 0, !dbg !141
  %cusan_isInvalidZExt60 = zext i1 %cusan_isInvalidCmp59 to i64, !dbg !141
  %cusan_isInvalidShifted61 = shl i64 %cusan_isInvalidZExt60, 63, !dbg !141
  %cusan_newGEPInt62 = or i64 %cusan_gepPtrInt49, %cusan_isInvalidShifted61, !dbg !141
  %cusan_newGEP63 = inttoptr i64 %cusan_newGEPInt62 to ptr, !dbg !141
  %cusan_lowerV304 = ptrtoint ptr %60 to i64, !dbg !141
  %153 = add i64 %cusan_lowerV304, 4, !dbg !141
  %cusan_isInvalidRight305 = icmp ugt i64 %153, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !141
  %cusan_accessOff306 = sub i64 %cusan_lowerV304, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr) to i64), !dbg !141
  %cusan_isInvalidLeft307 = icmp slt i64 %cusan_accessOff306, 0, !dbg !141
  %cusan_isInvalid308 = or i1 %cusan_isInvalidRight305, %cusan_isInvalidLeft307, !dbg !141
  br i1 %cusan_isInvalid308, label %cusan_warn309, label %mem.cont310, !dbg !141, !prof !18

mem.cont310:                                      ; preds = %cusan_warn309, %148
  %154 = load float, ptr %60, align 4, !dbg !141, !tbaa !29
  %cusan_ptrInt311 = ptrtoint ptr %cusan_newGEP63 to i64, !dbg !142
  %cusan_isInvalidPtr312 = icmp uge i64 %cusan_ptrInt311, -9223372036854775808, !dbg !142
  %cusan_rawPtrInt313 = and i64 %cusan_ptrInt311, -1152640029630136321, !dbg !142
  %cusan_rawPtr314 = inttoptr i64 %cusan_rawPtrInt313 to ptr, !dbg !142
  %cusan_isLocalShifted315 = lshr i64 %cusan_ptrInt311, 48, !dbg !142
  %cusan_isLocal316 = and i64 %cusan_isLocalShifted315, 1, !dbg !142
  %cusan_dynOff317 = mul i64 %cusan_isLocal316, 8, !dbg !142
  %cusan_dynOff318 = add i64 %cusan_dynOff317, 41, !dbg !142
  %cusan_ptrEpoch319 = lshr i64 %cusan_ptrInt311, 54, !dbg !142
  %cusan_ptrEpochCast320 = trunc i64 %cusan_ptrEpoch319 to i8, !dbg !142
  %cusan_isEpochInvalid321 = icmp ugt i8 %cusan_ptrEpochCast320, %cusan_epochRem, !dbg !142
  %cusan_isLocali1322 = trunc i64 %cusan_isLocal316 to i1, !dbg !142
  %cusan_isEpochInvalidOrPtr323 = and i1 %cusan_isEpochInvalid321, %cusan_isLocali1322, !dbg !142
  %cusan_tagPart324 = lshr i64 %cusan_ptrInt311, %cusan_dynOff318, !dbg !142
  %cusan_tag325 = and i64 %cusan_tagPart324, 63, !dbg !142
  %cusan_alignMask326 = shl i64 8, %cusan_tag325, !dbg !142
  %cusan_alignMask327 = sub i64 %cusan_alignMask326, 1, !dbg !142
  %cusan_alignMask328 = xor i64 %cusan_alignMask327, -1, !dbg !142
  %cusan_alignedPtrInt329 = and i64 %cusan_rawPtrInt313, %cusan_alignMask328, !dbg !142
  %cusan_alignedPtr330 = inttoptr i64 %cusan_alignedPtrInt329 to ptr, !dbg !142
  %cusan_exactSize331 = load i64, ptr %cusan_alignedPtr330, align 8, !dbg !142
  %cusan_bound332 = add i64 %cusan_rawPtrInt313, 4, !dbg !142
  %cusan_sizeBound333 = add i64 %cusan_alignedPtrInt329, %cusan_exactSize331, !dbg !142
  %cusan_isInvalid334 = icmp ugt i64 %cusan_bound332, %cusan_sizeBound333, !dbg !142
  %cusan_accessOff335 = sub i64 %cusan_rawPtrInt313, %cusan_alignedPtrInt329, !dbg !142
  %cusan_isInvalidLeft336 = icmp slt i64 %cusan_accessOff335, 8, !dbg !142
  %cusan_isInvalid337 = or i1 %cusan_isInvalid334, %cusan_isInvalidLeft336, !dbg !142
  %cusan_isInvalidFinal338 = or i1 %cusan_isInvalid337, %cusan_isInvalidPtr312, !dbg !142
  %cusan_isInvalidOrEpoch339 = or i1 %cusan_isInvalidFinal338, %cusan_isEpochInvalidOrPtr323, !dbg !142
  br i1 %cusan_isInvalidOrEpoch339, label %cusan_warn340, label %mem.cont341, !dbg !142, !prof !18

mem.cont341:                                      ; preds = %cusan_warn340, %mem.cont310
  store float %154, ptr %cusan_rawPtr314, align 4, !dbg !142, !tbaa !29, !cusan_instrumented !13
  %155 = mul nsw i32 %35, %1
  %156 = add nsw i32 %155, %20
  %157 = sext i32 %156 to i64
  %158 = getelementptr inbounds float, ptr %0, i64 %157
  %cusan_origPtrInt64 = ptrtoint ptr %0 to i64, !dbg !143
  %cusan_gepPtrInt65 = ptrtoint ptr %158 to i64, !dbg !143
  %cusan_isLocalShifted66 = lshr i64 %cusan_origPtrInt64, 48, !dbg !143
  %cusan_isLocal67 = and i64 %cusan_isLocalShifted66, 1, !dbg !143
  %cusan_dynOff68 = mul i64 %cusan_isLocal67, 8, !dbg !143
  %cusan_dynOff69 = add i64 %cusan_dynOff68, 41, !dbg !143
  %cusan_tagPart70 = lshr i64 %cusan_origPtrInt64, %cusan_dynOff69, !dbg !143
  %cusan_tag71 = and i64 %cusan_tagPart70, 63, !dbg !143
  %cusan_shiftBaseSize72 = add i64 %cusan_tag71, 3, !dbg !143
  %cusan_leastBits73 = xor i64 %cusan_origPtrInt64, %cusan_gepPtrInt65, !dbg !143
  %cusan_isInvalid74 = lshr i64 %cusan_leastBits73, %cusan_shiftBaseSize72, !dbg !143
  %cusan_isInvalidCmp75 = icmp ugt i64 %cusan_isInvalid74, 0, !dbg !143
  %cusan_isInvalidZExt76 = zext i1 %cusan_isInvalidCmp75 to i64, !dbg !143
  %cusan_isInvalidShifted77 = shl i64 %cusan_isInvalidZExt76, 63, !dbg !143
  %cusan_newGEPInt78 = or i64 %cusan_gepPtrInt65, %cusan_isInvalidShifted77, !dbg !143
  %cusan_newGEP79 = inttoptr i64 %cusan_newGEPInt78 to ptr, !dbg !143
  %cusan_lowerV342 = ptrtoint ptr %57 to i64, !dbg !143
  %159 = add i64 %cusan_lowerV342, 4, !dbg !143
  %cusan_isInvalidRight343 = icmp ugt i64 %159, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !143
  %cusan_accessOff344 = sub i64 %cusan_lowerV342, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr) to i64), !dbg !143
  %cusan_isInvalidLeft345 = icmp slt i64 %cusan_accessOff344, 0, !dbg !143
  %cusan_isInvalid346 = or i1 %cusan_isInvalidRight343, %cusan_isInvalidLeft345, !dbg !143
  br i1 %cusan_isInvalid346, label %cusan_warn347, label %mem.cont348, !dbg !143, !prof !18

mem.cont348:                                      ; preds = %cusan_warn347, %mem.cont341
  %160 = load float, ptr %57, align 4, !dbg !143, !tbaa !29
  %cusan_ptrInt349 = ptrtoint ptr %cusan_newGEP79 to i64, !dbg !144
  %cusan_isInvalidPtr350 = icmp uge i64 %cusan_ptrInt349, -9223372036854775808, !dbg !144
  %cusan_rawPtrInt351 = and i64 %cusan_ptrInt349, -1152640029630136321, !dbg !144
  %cusan_rawPtr352 = inttoptr i64 %cusan_rawPtrInt351 to ptr, !dbg !144
  %cusan_isLocalShifted353 = lshr i64 %cusan_ptrInt349, 48, !dbg !144
  %cusan_isLocal354 = and i64 %cusan_isLocalShifted353, 1, !dbg !144
  %cusan_dynOff355 = mul i64 %cusan_isLocal354, 8, !dbg !144
  %cusan_dynOff356 = add i64 %cusan_dynOff355, 41, !dbg !144
  %cusan_ptrEpoch357 = lshr i64 %cusan_ptrInt349, 54, !dbg !144
  %cusan_ptrEpochCast358 = trunc i64 %cusan_ptrEpoch357 to i8, !dbg !144
  %cusan_isEpochInvalid359 = icmp ugt i8 %cusan_ptrEpochCast358, %cusan_epochRem, !dbg !144
  %cusan_isLocali1360 = trunc i64 %cusan_isLocal354 to i1, !dbg !144
  %cusan_isEpochInvalidOrPtr361 = and i1 %cusan_isEpochInvalid359, %cusan_isLocali1360, !dbg !144
  %cusan_tagPart362 = lshr i64 %cusan_ptrInt349, %cusan_dynOff356, !dbg !144
  %cusan_tag363 = and i64 %cusan_tagPart362, 63, !dbg !144
  %cusan_alignMask364 = shl i64 8, %cusan_tag363, !dbg !144
  %cusan_alignMask365 = sub i64 %cusan_alignMask364, 1, !dbg !144
  %cusan_alignMask366 = xor i64 %cusan_alignMask365, -1, !dbg !144
  %cusan_alignedPtrInt367 = and i64 %cusan_rawPtrInt351, %cusan_alignMask366, !dbg !144
  %cusan_alignedPtr368 = inttoptr i64 %cusan_alignedPtrInt367 to ptr, !dbg !144
  %cusan_exactSize369 = load i64, ptr %cusan_alignedPtr368, align 8, !dbg !144
  %cusan_bound370 = add i64 %cusan_rawPtrInt351, 4, !dbg !144
  %cusan_sizeBound371 = add i64 %cusan_alignedPtrInt367, %cusan_exactSize369, !dbg !144
  %cusan_isInvalid372 = icmp ugt i64 %cusan_bound370, %cusan_sizeBound371, !dbg !144
  %cusan_accessOff373 = sub i64 %cusan_rawPtrInt351, %cusan_alignedPtrInt367, !dbg !144
  %cusan_isInvalidLeft374 = icmp slt i64 %cusan_accessOff373, 8, !dbg !144
  %cusan_isInvalid375 = or i1 %cusan_isInvalid372, %cusan_isInvalidLeft374, !dbg !144
  %cusan_isInvalidFinal376 = or i1 %cusan_isInvalid375, %cusan_isInvalidPtr350, !dbg !144
  %cusan_isInvalidOrEpoch377 = or i1 %cusan_isInvalidFinal376, %cusan_isEpochInvalidOrPtr361, !dbg !144
  br i1 %cusan_isInvalidOrEpoch377, label %cusan_warn378, label %mem.cont379, !dbg !144, !prof !18

mem.cont379:                                      ; preds = %cusan_warn378, %mem.cont348
  store float %160, ptr %cusan_rawPtr352, align 4, !dbg !144, !tbaa !29, !cusan_instrumented !13
  br label %161, !dbg !145

161:                                              ; preds = %mem.cont379, %147
  ret void, !dbg !146

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !81, !cusan_instrumented !13
  br label %mem.cont, !dbg !81

cusan_warn93:                                     ; preds = %23
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !13
  br label %mem.cont94, !dbg !90

cusan_warn100:                                    ; preds = %29
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !13
  br label %mem.cont101, !dbg !86

cusan_warn131:                                    ; preds = %39
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !98, !cusan_instrumented !13
  br label %mem.cont132, !dbg !98

cusan_warn138:                                    ; preds = %mem.cont132
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !13
  br label %mem.cont139, !dbg !86

cusan_warn169:                                    ; preds = %mem.cont139
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !101, !cusan_instrumented !13
  br label %mem.cont170, !dbg !101

cusan_warn176:                                    ; preds = %52
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !13
  br label %mem.cont177, !dbg !86

cusan_warn183:                                    ; preds = %55
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !13
  br label %mem.cont184, !dbg !86

cusan_warn190:                                    ; preds = %71
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont191

cusan_warn197:                                    ; preds = %.preheader
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !110, !cusan_instrumented !13
  br label %mem.cont198, !dbg !110

cusan_warn204:                                    ; preds = %mem.cont198
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !13
  br label %mem.cont205, !dbg !111

cusan_warn211:                                    ; preds = %mem.cont205
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !13
  br label %mem.cont212, !dbg !113

cusan_warn218:                                    ; preds = %mem.cont212
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !110, !cusan_instrumented !13
  br label %mem.cont219, !dbg !110

cusan_warn225:                                    ; preds = %mem.cont219
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !13
  br label %mem.cont226, !dbg !111

cusan_warn232:                                    ; preds = %mem.cont226
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !13
  br label %mem.cont233, !dbg !113

cusan_warn239:                                    ; preds = %104
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !110, !cusan_instrumented !13
  br label %mem.cont240, !dbg !110

cusan_warn246:                                    ; preds = %mem.cont240
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !111, !cusan_instrumented !13
  br label %mem.cont247, !dbg !111

cusan_warn253:                                    ; preds = %mem.cont247
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !13
  br label %mem.cont254, !dbg !113

cusan_warn260:                                    ; preds = %121
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !124, !cusan_instrumented !13
  br label %mem.cont261, !dbg !124

cusan_warn267:                                    ; preds = %mem.cont261
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !125, !cusan_instrumented !13
  br label %mem.cont268, !dbg !125

cusan_warn274:                                    ; preds = %mem.cont268
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !125, !cusan_instrumented !13
  br label %mem.cont275, !dbg !125

cusan_warn281:                                    ; preds = %131
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !130, !cusan_instrumented !13
  br label %mem.cont282, !dbg !130

cusan_warn288:                                    ; preds = %mem.cont282
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !131, !cusan_instrumented !13
  br label %mem.cont289, !dbg !131

cusan_warn295:                                    ; preds = %mem.cont289
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !133, !cusan_instrumented !13
  br label %mem.cont296, !dbg !133

cusan_warn302:                                    ; preds = %mem.cont296
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !133, !cusan_instrumented !13
  br label %mem.cont303, !dbg !133

cusan_warn309:                                    ; preds = %148
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !141, !cusan_instrumented !13
  br label %mem.cont310, !dbg !141

cusan_warn340:                                    ; preds = %mem.cont310
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !142, !cusan_instrumented !13
  br label %mem.cont341, !dbg !142

cusan_warn347:                                    ; preds = %mem.cont341
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !143, !cusan_instrumented !13
  br label %mem.cont348, !dbg !143

cusan_warn378:                                    ; preds = %mem.cont348
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !144, !cusan_instrumented !13
  br label %mem.cont379, !dbg !144
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z12lud_internalPfii(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !147 {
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
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !148
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !148
  %6 = add i32 %5, %4, !dbg !148
  %7 = add i32 %cusan_tid_x, %6, !dbg !148
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !148
  %9 = mul i32 %cusan_blk_z, %8, !dbg !148
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !148
  %11 = add i32 %10, %9, !dbg !148
  %12 = add i32 %cusan_blk_x, %11, !dbg !148
  %13 = mul i32 %12, %blockSize, !dbg !148
  %14 = add i32 %7, %13, !dbg !148
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !148
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !148
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !148
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !148
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !148
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !148
  %15 = add i64 %cusan_lowerV, 1, !dbg !148
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !148
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !148
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !148
  %cusan_isInvalid39 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !148
  br i1 %cusan_isInvalid39, label %cusan_warn, label %mem.cont, !dbg !148, !prof !18

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !148
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !148
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !148
  %16 = add nsw i32 %2, 16, !dbg !148
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !149
  %18 = shl nuw nsw i32 %17, 4, !dbg !152
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !153
  %20 = add nuw nsw i32 %18, %19, !dbg !155
  %21 = add i32 %20, %16, !dbg !156
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !157
  %23 = shl i32 %22, 4, !dbg !160
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !161
  %25 = add i32 %23, %24, !dbg !163
  %26 = add i32 %25, %16, !dbg !164
  %27 = icmp slt i32 %21, %1, !dbg !165
  %28 = add i32 %2, %24
  %29 = icmp ult i32 %28, %1
  %30 = and i1 %29, %27, !dbg !166
  br i1 %30, label %31, label %37, !dbg !166

31:                                               ; preds = %mem.cont
  %32 = mul nsw i32 %21, %1, !dbg !167
  %33 = add i32 %32, %28, !dbg !168
  %34 = zext i32 %33 to i64, !dbg !169
  %35 = getelementptr inbounds nuw float, ptr %0, i64 %34, !dbg !169
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !169
  %cusan_gepPtrInt = ptrtoint ptr %35 to i64, !dbg !169
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !169
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !169
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !169
  %cusan_dynOff6 = add i64 %cusan_dynOff, 41, !dbg !169
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff6, !dbg !169
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !169
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !169
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !169
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !169
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !169
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !169
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !169
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !169
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !169
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !169
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !169
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !169
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !169
  %cusan_isLocalShifted40 = lshr i64 %cusan_ptrInt, 48, !dbg !169
  %cusan_isLocal41 = and i64 %cusan_isLocalShifted40, 1, !dbg !169
  %cusan_dynOff42 = mul i64 %cusan_isLocal41, 8, !dbg !169
  %cusan_dynOff43 = add i64 %cusan_dynOff42, 41, !dbg !169
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !169
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !169
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !169
  %cusan_isLocali1 = trunc i64 %cusan_isLocal41 to i1, !dbg !169
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !169
  %cusan_tagPart44 = lshr i64 %cusan_ptrInt, %cusan_dynOff43, !dbg !169
  %cusan_tag45 = and i64 %cusan_tagPart44, 63, !dbg !169
  %cusan_alignMask = shl i64 8, %cusan_tag45, !dbg !169
  %cusan_alignMask46 = sub i64 %cusan_alignMask, 1, !dbg !169
  %cusan_alignMask47 = xor i64 %cusan_alignMask46, -1, !dbg !169
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask47, !dbg !169
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !169
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !169
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !169
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !169
  %cusan_isInvalid48 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !169
  %cusan_accessOff49 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !169
  %cusan_isInvalidLeft50 = icmp slt i64 %cusan_accessOff49, 8, !dbg !169
  %cusan_isInvalid51 = or i1 %cusan_isInvalid48, %cusan_isInvalidLeft50, !dbg !169
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid51, %cusan_isInvalidPtr, !dbg !169
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !169
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn52, label %mem.cont53, !dbg !169, !prof !18

mem.cont53:                                       ; preds = %cusan_warn52, %31
  %36 = load float, ptr %cusan_rawPtr, align 4, !dbg !169, !tbaa !29, !cusan_instrumented !13
  br label %37, !dbg !170

37:                                               ; preds = %mem.cont53, %mem.cont
  %38 = phi float [ %36, %mem.cont53 ], [ 0.000000e+00, %mem.cont ]
  %39 = zext nneg i32 %19 to i64, !dbg !171
  %40 = zext nneg i32 %24 to i64, !dbg !171
  %41 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 %40, !dbg !171
  %cusan_lowerV54 = ptrtoint ptr %41 to i64, !dbg !171
  %42 = add i64 %cusan_lowerV54, 4, !dbg !171
  %cusan_isInvalidRight55 = icmp ugt i64 %42, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !171
  %cusan_accessOff56 = sub i64 %cusan_lowerV54, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !171
  %cusan_isInvalidLeft57 = icmp slt i64 %cusan_accessOff56, 0, !dbg !171
  %cusan_isInvalid58 = or i1 %cusan_isInvalidRight55, %cusan_isInvalidLeft57, !dbg !171
  br i1 %cusan_isInvalid58, label %cusan_warn59, label %mem.cont60, !dbg !171, !prof !18

mem.cont60:                                       ; preds = %cusan_warn59, %37
  store float %38, ptr %41, align 4, !dbg !171, !tbaa !29
  %43 = add i32 %2, %19, !dbg !172
  %44 = icmp ult i32 %43, %1, !dbg !173
  %45 = icmp slt i32 %26, %1
  %46 = and i1 %44, %45, !dbg !174
  br i1 %46, label %47, label %53, !dbg !174

47:                                               ; preds = %mem.cont60
  %48 = mul i32 %43, %1, !dbg !175
  %49 = add i32 %26, %48, !dbg !176
  %50 = zext i32 %49 to i64, !dbg !177
  %51 = getelementptr inbounds nuw float, ptr %0, i64 %50, !dbg !177
  %cusan_origPtrInt7 = ptrtoint ptr %0 to i64, !dbg !177
  %cusan_gepPtrInt8 = ptrtoint ptr %51 to i64, !dbg !177
  %cusan_isLocalShifted9 = lshr i64 %cusan_origPtrInt7, 48, !dbg !177
  %cusan_isLocal10 = and i64 %cusan_isLocalShifted9, 1, !dbg !177
  %cusan_dynOff11 = mul i64 %cusan_isLocal10, 8, !dbg !177
  %cusan_dynOff12 = add i64 %cusan_dynOff11, 41, !dbg !177
  %cusan_tagPart13 = lshr i64 %cusan_origPtrInt7, %cusan_dynOff12, !dbg !177
  %cusan_tag14 = and i64 %cusan_tagPart13, 63, !dbg !177
  %cusan_shiftBaseSize15 = add i64 %cusan_tag14, 3, !dbg !177
  %cusan_leastBits16 = xor i64 %cusan_origPtrInt7, %cusan_gepPtrInt8, !dbg !177
  %cusan_isInvalid17 = lshr i64 %cusan_leastBits16, %cusan_shiftBaseSize15, !dbg !177
  %cusan_isInvalidCmp18 = icmp ugt i64 %cusan_isInvalid17, 0, !dbg !177
  %cusan_isInvalidZExt19 = zext i1 %cusan_isInvalidCmp18 to i64, !dbg !177
  %cusan_isInvalidShifted20 = shl i64 %cusan_isInvalidZExt19, 63, !dbg !177
  %cusan_newGEPInt21 = or i64 %cusan_gepPtrInt8, %cusan_isInvalidShifted20, !dbg !177
  %cusan_newGEP22 = inttoptr i64 %cusan_newGEPInt21 to ptr, !dbg !177
  %cusan_ptrInt61 = ptrtoint ptr %cusan_newGEP22 to i64, !dbg !177
  %cusan_isInvalidPtr62 = icmp uge i64 %cusan_ptrInt61, -9223372036854775808, !dbg !177
  %cusan_rawPtrInt63 = and i64 %cusan_ptrInt61, -1152640029630136321, !dbg !177
  %cusan_rawPtr64 = inttoptr i64 %cusan_rawPtrInt63 to ptr, !dbg !177
  %cusan_isLocalShifted65 = lshr i64 %cusan_ptrInt61, 48, !dbg !177
  %cusan_isLocal66 = and i64 %cusan_isLocalShifted65, 1, !dbg !177
  %cusan_dynOff67 = mul i64 %cusan_isLocal66, 8, !dbg !177
  %cusan_dynOff68 = add i64 %cusan_dynOff67, 41, !dbg !177
  %cusan_ptrEpoch69 = lshr i64 %cusan_ptrInt61, 54, !dbg !177
  %cusan_ptrEpochCast70 = trunc i64 %cusan_ptrEpoch69 to i8, !dbg !177
  %cusan_isEpochInvalid71 = icmp ugt i8 %cusan_ptrEpochCast70, %cusan_epochRem, !dbg !177
  %cusan_isLocali172 = trunc i64 %cusan_isLocal66 to i1, !dbg !177
  %cusan_isEpochInvalidOrPtr73 = and i1 %cusan_isEpochInvalid71, %cusan_isLocali172, !dbg !177
  %cusan_tagPart74 = lshr i64 %cusan_ptrInt61, %cusan_dynOff68, !dbg !177
  %cusan_tag75 = and i64 %cusan_tagPart74, 63, !dbg !177
  %cusan_alignMask76 = shl i64 8, %cusan_tag75, !dbg !177
  %cusan_alignMask77 = sub i64 %cusan_alignMask76, 1, !dbg !177
  %cusan_alignMask78 = xor i64 %cusan_alignMask77, -1, !dbg !177
  %cusan_alignedPtrInt79 = and i64 %cusan_rawPtrInt63, %cusan_alignMask78, !dbg !177
  %cusan_alignedPtr80 = inttoptr i64 %cusan_alignedPtrInt79 to ptr, !dbg !177
  %cusan_exactSize81 = load i64, ptr %cusan_alignedPtr80, align 8, !dbg !177
  %cusan_bound82 = add i64 %cusan_rawPtrInt63, 4, !dbg !177
  %cusan_sizeBound83 = add i64 %cusan_alignedPtrInt79, %cusan_exactSize81, !dbg !177
  %cusan_isInvalid84 = icmp ugt i64 %cusan_bound82, %cusan_sizeBound83, !dbg !177
  %cusan_accessOff85 = sub i64 %cusan_rawPtrInt63, %cusan_alignedPtrInt79, !dbg !177
  %cusan_isInvalidLeft86 = icmp slt i64 %cusan_accessOff85, 8, !dbg !177
  %cusan_isInvalid87 = or i1 %cusan_isInvalid84, %cusan_isInvalidLeft86, !dbg !177
  %cusan_isInvalidFinal88 = or i1 %cusan_isInvalid87, %cusan_isInvalidPtr62, !dbg !177
  %cusan_isInvalidOrEpoch89 = or i1 %cusan_isInvalidFinal88, %cusan_isEpochInvalidOrPtr73, !dbg !177
  br i1 %cusan_isInvalidOrEpoch89, label %cusan_warn90, label %mem.cont91, !dbg !177, !prof !18

mem.cont91:                                       ; preds = %cusan_warn90, %47
  %52 = load float, ptr %cusan_rawPtr64, align 4, !dbg !177, !tbaa !29, !cusan_instrumented !13
  br label %53, !dbg !178

53:                                               ; preds = %mem.cont91, %mem.cont60
  %54 = phi float [ %52, %mem.cont91 ], [ 0.000000e+00, %mem.cont60 ]
  %55 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 %39, i64 %40, !dbg !171
  %cusan_lowerV92 = ptrtoint ptr %55 to i64, !dbg !171
  %56 = add i64 %cusan_lowerV92, 4, !dbg !171
  %cusan_isInvalidRight93 = icmp ugt i64 %56, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !171
  %cusan_accessOff94 = sub i64 %cusan_lowerV92, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !171
  %cusan_isInvalidLeft95 = icmp slt i64 %cusan_accessOff94, 0, !dbg !171
  %cusan_isInvalid96 = or i1 %cusan_isInvalidRight93, %cusan_isInvalidLeft95, !dbg !171
  br i1 %cusan_isInvalid96, label %cusan_warn97, label %mem.cont98, !dbg !171, !prof !18

mem.cont98:                                       ; preds = %cusan_warn97, %53
  store float %54, ptr %55, align 4, !dbg !171, !tbaa !29
  tail call void @llvm.nvvm.barrier0(), !dbg !179
  %57 = and i1 %27, %45, !dbg !180
  br i1 %57, label %58, label %193, !dbg !180

58:                                               ; preds = %mem.cont98
  %59 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 0, !dbg !181
  %cusan_lowerV99 = ptrtoint ptr %59 to i64, !dbg !181
  %60 = add i64 %cusan_lowerV99, 4, !dbg !181
  %cusan_isInvalidRight100 = icmp ugt i64 %60, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff101 = sub i64 %cusan_lowerV99, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft102 = icmp slt i64 %cusan_accessOff101, 0, !dbg !181
  %cusan_isInvalid103 = or i1 %cusan_isInvalidRight100, %cusan_isInvalidLeft102, !dbg !181
  br i1 %cusan_isInvalid103, label %cusan_warn104, label %mem.cont105, !dbg !181, !prof !18

mem.cont105:                                      ; preds = %cusan_warn104, %58
  %61 = load float, ptr %59, align 4, !dbg !181, !tbaa !29
  %62 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 0, i64 %40, !dbg !182
  %cusan_lowerV106 = ptrtoint ptr %62 to i64, !dbg !182
  %63 = add i64 %cusan_lowerV106, 4, !dbg !182
  %cusan_isInvalidRight107 = icmp ugt i64 %63, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff108 = sub i64 %cusan_lowerV106, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft109 = icmp slt i64 %cusan_accessOff108, 0, !dbg !182
  %cusan_isInvalid110 = or i1 %cusan_isInvalidRight107, %cusan_isInvalidLeft109, !dbg !182
  br i1 %cusan_isInvalid110, label %cusan_warn111, label %mem.cont112, !dbg !182, !prof !18

mem.cont112:                                      ; preds = %cusan_warn111, %mem.cont105
  %64 = load float, ptr %62, align 4, !dbg !182, !tbaa !29
  %65 = fmul contract float %61, %64, !dbg !183
  %66 = fadd contract float %65, 0.000000e+00, !dbg !184
  %67 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 1, !dbg !181
  %cusan_lowerV113 = ptrtoint ptr %67 to i64, !dbg !181
  %68 = add i64 %cusan_lowerV113, 4, !dbg !181
  %cusan_isInvalidRight114 = icmp ugt i64 %68, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff115 = sub i64 %cusan_lowerV113, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft116 = icmp slt i64 %cusan_accessOff115, 0, !dbg !181
  %cusan_isInvalid117 = or i1 %cusan_isInvalidRight114, %cusan_isInvalidLeft116, !dbg !181
  br i1 %cusan_isInvalid117, label %cusan_warn118, label %mem.cont119, !dbg !181, !prof !18

mem.cont119:                                      ; preds = %cusan_warn118, %mem.cont112
  %69 = load float, ptr %67, align 4, !dbg !181, !tbaa !29
  %70 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 1, i64 %40, !dbg !182
  %cusan_lowerV120 = ptrtoint ptr %70 to i64, !dbg !182
  %71 = add i64 %cusan_lowerV120, 4, !dbg !182
  %cusan_isInvalidRight121 = icmp ugt i64 %71, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff122 = sub i64 %cusan_lowerV120, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft123 = icmp slt i64 %cusan_accessOff122, 0, !dbg !182
  %cusan_isInvalid124 = or i1 %cusan_isInvalidRight121, %cusan_isInvalidLeft123, !dbg !182
  br i1 %cusan_isInvalid124, label %cusan_warn125, label %mem.cont126, !dbg !182, !prof !18

mem.cont126:                                      ; preds = %cusan_warn125, %mem.cont119
  %72 = load float, ptr %70, align 4, !dbg !182, !tbaa !29
  %73 = fmul contract float %69, %72, !dbg !183
  %74 = fadd contract float %66, %73, !dbg !184
  %75 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 2, !dbg !181
  %cusan_lowerV127 = ptrtoint ptr %75 to i64, !dbg !181
  %76 = add i64 %cusan_lowerV127, 4, !dbg !181
  %cusan_isInvalidRight128 = icmp ugt i64 %76, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff129 = sub i64 %cusan_lowerV127, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft130 = icmp slt i64 %cusan_accessOff129, 0, !dbg !181
  %cusan_isInvalid131 = or i1 %cusan_isInvalidRight128, %cusan_isInvalidLeft130, !dbg !181
  br i1 %cusan_isInvalid131, label %cusan_warn132, label %mem.cont133, !dbg !181, !prof !18

mem.cont133:                                      ; preds = %cusan_warn132, %mem.cont126
  %77 = load float, ptr %75, align 4, !dbg !181, !tbaa !29
  %78 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 2, i64 %40, !dbg !182
  %cusan_lowerV134 = ptrtoint ptr %78 to i64, !dbg !182
  %79 = add i64 %cusan_lowerV134, 4, !dbg !182
  %cusan_isInvalidRight135 = icmp ugt i64 %79, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff136 = sub i64 %cusan_lowerV134, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft137 = icmp slt i64 %cusan_accessOff136, 0, !dbg !182
  %cusan_isInvalid138 = or i1 %cusan_isInvalidRight135, %cusan_isInvalidLeft137, !dbg !182
  br i1 %cusan_isInvalid138, label %cusan_warn139, label %mem.cont140, !dbg !182, !prof !18

mem.cont140:                                      ; preds = %cusan_warn139, %mem.cont133
  %80 = load float, ptr %78, align 4, !dbg !182, !tbaa !29
  %81 = fmul contract float %77, %80, !dbg !183
  %82 = fadd contract float %74, %81, !dbg !184
  %83 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 3, !dbg !181
  %cusan_lowerV141 = ptrtoint ptr %83 to i64, !dbg !181
  %84 = add i64 %cusan_lowerV141, 4, !dbg !181
  %cusan_isInvalidRight142 = icmp ugt i64 %84, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff143 = sub i64 %cusan_lowerV141, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft144 = icmp slt i64 %cusan_accessOff143, 0, !dbg !181
  %cusan_isInvalid145 = or i1 %cusan_isInvalidRight142, %cusan_isInvalidLeft144, !dbg !181
  br i1 %cusan_isInvalid145, label %cusan_warn146, label %mem.cont147, !dbg !181, !prof !18

mem.cont147:                                      ; preds = %cusan_warn146, %mem.cont140
  %85 = load float, ptr %83, align 4, !dbg !181, !tbaa !29
  %86 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 3, i64 %40, !dbg !182
  %cusan_lowerV148 = ptrtoint ptr %86 to i64, !dbg !182
  %87 = add i64 %cusan_lowerV148, 4, !dbg !182
  %cusan_isInvalidRight149 = icmp ugt i64 %87, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff150 = sub i64 %cusan_lowerV148, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft151 = icmp slt i64 %cusan_accessOff150, 0, !dbg !182
  %cusan_isInvalid152 = or i1 %cusan_isInvalidRight149, %cusan_isInvalidLeft151, !dbg !182
  br i1 %cusan_isInvalid152, label %cusan_warn153, label %mem.cont154, !dbg !182, !prof !18

mem.cont154:                                      ; preds = %cusan_warn153, %mem.cont147
  %88 = load float, ptr %86, align 4, !dbg !182, !tbaa !29
  %89 = fmul contract float %85, %88, !dbg !183
  %90 = fadd contract float %82, %89, !dbg !184
  %91 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 4, !dbg !181
  %cusan_lowerV155 = ptrtoint ptr %91 to i64, !dbg !181
  %92 = add i64 %cusan_lowerV155, 4, !dbg !181
  %cusan_isInvalidRight156 = icmp ugt i64 %92, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff157 = sub i64 %cusan_lowerV155, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft158 = icmp slt i64 %cusan_accessOff157, 0, !dbg !181
  %cusan_isInvalid159 = or i1 %cusan_isInvalidRight156, %cusan_isInvalidLeft158, !dbg !181
  br i1 %cusan_isInvalid159, label %cusan_warn160, label %mem.cont161, !dbg !181, !prof !18

mem.cont161:                                      ; preds = %cusan_warn160, %mem.cont154
  %93 = load float, ptr %91, align 4, !dbg !181, !tbaa !29
  %94 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 4, i64 %40, !dbg !182
  %cusan_lowerV162 = ptrtoint ptr %94 to i64, !dbg !182
  %95 = add i64 %cusan_lowerV162, 4, !dbg !182
  %cusan_isInvalidRight163 = icmp ugt i64 %95, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff164 = sub i64 %cusan_lowerV162, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft165 = icmp slt i64 %cusan_accessOff164, 0, !dbg !182
  %cusan_isInvalid166 = or i1 %cusan_isInvalidRight163, %cusan_isInvalidLeft165, !dbg !182
  br i1 %cusan_isInvalid166, label %cusan_warn167, label %mem.cont168, !dbg !182, !prof !18

mem.cont168:                                      ; preds = %cusan_warn167, %mem.cont161
  %96 = load float, ptr %94, align 4, !dbg !182, !tbaa !29
  %97 = fmul contract float %93, %96, !dbg !183
  %98 = fadd contract float %90, %97, !dbg !184
  %99 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 5, !dbg !181
  %cusan_lowerV169 = ptrtoint ptr %99 to i64, !dbg !181
  %100 = add i64 %cusan_lowerV169, 4, !dbg !181
  %cusan_isInvalidRight170 = icmp ugt i64 %100, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff171 = sub i64 %cusan_lowerV169, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft172 = icmp slt i64 %cusan_accessOff171, 0, !dbg !181
  %cusan_isInvalid173 = or i1 %cusan_isInvalidRight170, %cusan_isInvalidLeft172, !dbg !181
  br i1 %cusan_isInvalid173, label %cusan_warn174, label %mem.cont175, !dbg !181, !prof !18

mem.cont175:                                      ; preds = %cusan_warn174, %mem.cont168
  %101 = load float, ptr %99, align 4, !dbg !181, !tbaa !29
  %102 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 5, i64 %40, !dbg !182
  %cusan_lowerV176 = ptrtoint ptr %102 to i64, !dbg !182
  %103 = add i64 %cusan_lowerV176, 4, !dbg !182
  %cusan_isInvalidRight177 = icmp ugt i64 %103, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff178 = sub i64 %cusan_lowerV176, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft179 = icmp slt i64 %cusan_accessOff178, 0, !dbg !182
  %cusan_isInvalid180 = or i1 %cusan_isInvalidRight177, %cusan_isInvalidLeft179, !dbg !182
  br i1 %cusan_isInvalid180, label %cusan_warn181, label %mem.cont182, !dbg !182, !prof !18

mem.cont182:                                      ; preds = %cusan_warn181, %mem.cont175
  %104 = load float, ptr %102, align 4, !dbg !182, !tbaa !29
  %105 = fmul contract float %101, %104, !dbg !183
  %106 = fadd contract float %98, %105, !dbg !184
  %107 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 6, !dbg !181
  %cusan_lowerV183 = ptrtoint ptr %107 to i64, !dbg !181
  %108 = add i64 %cusan_lowerV183, 4, !dbg !181
  %cusan_isInvalidRight184 = icmp ugt i64 %108, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff185 = sub i64 %cusan_lowerV183, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft186 = icmp slt i64 %cusan_accessOff185, 0, !dbg !181
  %cusan_isInvalid187 = or i1 %cusan_isInvalidRight184, %cusan_isInvalidLeft186, !dbg !181
  br i1 %cusan_isInvalid187, label %cusan_warn188, label %mem.cont189, !dbg !181, !prof !18

mem.cont189:                                      ; preds = %cusan_warn188, %mem.cont182
  %109 = load float, ptr %107, align 4, !dbg !181, !tbaa !29
  %110 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 6, i64 %40, !dbg !182
  %cusan_lowerV190 = ptrtoint ptr %110 to i64, !dbg !182
  %111 = add i64 %cusan_lowerV190, 4, !dbg !182
  %cusan_isInvalidRight191 = icmp ugt i64 %111, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff192 = sub i64 %cusan_lowerV190, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft193 = icmp slt i64 %cusan_accessOff192, 0, !dbg !182
  %cusan_isInvalid194 = or i1 %cusan_isInvalidRight191, %cusan_isInvalidLeft193, !dbg !182
  br i1 %cusan_isInvalid194, label %cusan_warn195, label %mem.cont196, !dbg !182, !prof !18

mem.cont196:                                      ; preds = %cusan_warn195, %mem.cont189
  %112 = load float, ptr %110, align 4, !dbg !182, !tbaa !29
  %113 = fmul contract float %109, %112, !dbg !183
  %114 = fadd contract float %106, %113, !dbg !184
  %115 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 7, !dbg !181
  %cusan_lowerV197 = ptrtoint ptr %115 to i64, !dbg !181
  %116 = add i64 %cusan_lowerV197, 4, !dbg !181
  %cusan_isInvalidRight198 = icmp ugt i64 %116, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff199 = sub i64 %cusan_lowerV197, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft200 = icmp slt i64 %cusan_accessOff199, 0, !dbg !181
  %cusan_isInvalid201 = or i1 %cusan_isInvalidRight198, %cusan_isInvalidLeft200, !dbg !181
  br i1 %cusan_isInvalid201, label %cusan_warn202, label %mem.cont203, !dbg !181, !prof !18

mem.cont203:                                      ; preds = %cusan_warn202, %mem.cont196
  %117 = load float, ptr %115, align 4, !dbg !181, !tbaa !29
  %118 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 7, i64 %40, !dbg !182
  %cusan_lowerV204 = ptrtoint ptr %118 to i64, !dbg !182
  %119 = add i64 %cusan_lowerV204, 4, !dbg !182
  %cusan_isInvalidRight205 = icmp ugt i64 %119, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff206 = sub i64 %cusan_lowerV204, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft207 = icmp slt i64 %cusan_accessOff206, 0, !dbg !182
  %cusan_isInvalid208 = or i1 %cusan_isInvalidRight205, %cusan_isInvalidLeft207, !dbg !182
  br i1 %cusan_isInvalid208, label %cusan_warn209, label %mem.cont210, !dbg !182, !prof !18

mem.cont210:                                      ; preds = %cusan_warn209, %mem.cont203
  %120 = load float, ptr %118, align 4, !dbg !182, !tbaa !29
  %121 = fmul contract float %117, %120, !dbg !183
  %122 = fadd contract float %114, %121, !dbg !184
  %123 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 8, !dbg !181
  %cusan_lowerV211 = ptrtoint ptr %123 to i64, !dbg !181
  %124 = add i64 %cusan_lowerV211, 4, !dbg !181
  %cusan_isInvalidRight212 = icmp ugt i64 %124, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff213 = sub i64 %cusan_lowerV211, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft214 = icmp slt i64 %cusan_accessOff213, 0, !dbg !181
  %cusan_isInvalid215 = or i1 %cusan_isInvalidRight212, %cusan_isInvalidLeft214, !dbg !181
  br i1 %cusan_isInvalid215, label %cusan_warn216, label %mem.cont217, !dbg !181, !prof !18

mem.cont217:                                      ; preds = %cusan_warn216, %mem.cont210
  %125 = load float, ptr %123, align 4, !dbg !181, !tbaa !29
  %126 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 8, i64 %40, !dbg !182
  %cusan_lowerV218 = ptrtoint ptr %126 to i64, !dbg !182
  %127 = add i64 %cusan_lowerV218, 4, !dbg !182
  %cusan_isInvalidRight219 = icmp ugt i64 %127, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff220 = sub i64 %cusan_lowerV218, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft221 = icmp slt i64 %cusan_accessOff220, 0, !dbg !182
  %cusan_isInvalid222 = or i1 %cusan_isInvalidRight219, %cusan_isInvalidLeft221, !dbg !182
  br i1 %cusan_isInvalid222, label %cusan_warn223, label %mem.cont224, !dbg !182, !prof !18

mem.cont224:                                      ; preds = %cusan_warn223, %mem.cont217
  %128 = load float, ptr %126, align 4, !dbg !182, !tbaa !29
  %129 = fmul contract float %125, %128, !dbg !183
  %130 = fadd contract float %122, %129, !dbg !184
  %131 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 9, !dbg !181
  %cusan_lowerV225 = ptrtoint ptr %131 to i64, !dbg !181
  %132 = add i64 %cusan_lowerV225, 4, !dbg !181
  %cusan_isInvalidRight226 = icmp ugt i64 %132, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff227 = sub i64 %cusan_lowerV225, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft228 = icmp slt i64 %cusan_accessOff227, 0, !dbg !181
  %cusan_isInvalid229 = or i1 %cusan_isInvalidRight226, %cusan_isInvalidLeft228, !dbg !181
  br i1 %cusan_isInvalid229, label %cusan_warn230, label %mem.cont231, !dbg !181, !prof !18

mem.cont231:                                      ; preds = %cusan_warn230, %mem.cont224
  %133 = load float, ptr %131, align 4, !dbg !181, !tbaa !29
  %134 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 9, i64 %40, !dbg !182
  %cusan_lowerV232 = ptrtoint ptr %134 to i64, !dbg !182
  %135 = add i64 %cusan_lowerV232, 4, !dbg !182
  %cusan_isInvalidRight233 = icmp ugt i64 %135, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff234 = sub i64 %cusan_lowerV232, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft235 = icmp slt i64 %cusan_accessOff234, 0, !dbg !182
  %cusan_isInvalid236 = or i1 %cusan_isInvalidRight233, %cusan_isInvalidLeft235, !dbg !182
  br i1 %cusan_isInvalid236, label %cusan_warn237, label %mem.cont238, !dbg !182, !prof !18

mem.cont238:                                      ; preds = %cusan_warn237, %mem.cont231
  %136 = load float, ptr %134, align 4, !dbg !182, !tbaa !29
  %137 = fmul contract float %133, %136, !dbg !183
  %138 = fadd contract float %130, %137, !dbg !184
  %139 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 10, !dbg !181
  %cusan_lowerV239 = ptrtoint ptr %139 to i64, !dbg !181
  %140 = add i64 %cusan_lowerV239, 4, !dbg !181
  %cusan_isInvalidRight240 = icmp ugt i64 %140, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff241 = sub i64 %cusan_lowerV239, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft242 = icmp slt i64 %cusan_accessOff241, 0, !dbg !181
  %cusan_isInvalid243 = or i1 %cusan_isInvalidRight240, %cusan_isInvalidLeft242, !dbg !181
  br i1 %cusan_isInvalid243, label %cusan_warn244, label %mem.cont245, !dbg !181, !prof !18

mem.cont245:                                      ; preds = %cusan_warn244, %mem.cont238
  %141 = load float, ptr %139, align 4, !dbg !181, !tbaa !29
  %142 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 10, i64 %40, !dbg !182
  %cusan_lowerV246 = ptrtoint ptr %142 to i64, !dbg !182
  %143 = add i64 %cusan_lowerV246, 4, !dbg !182
  %cusan_isInvalidRight247 = icmp ugt i64 %143, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff248 = sub i64 %cusan_lowerV246, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft249 = icmp slt i64 %cusan_accessOff248, 0, !dbg !182
  %cusan_isInvalid250 = or i1 %cusan_isInvalidRight247, %cusan_isInvalidLeft249, !dbg !182
  br i1 %cusan_isInvalid250, label %cusan_warn251, label %mem.cont252, !dbg !182, !prof !18

mem.cont252:                                      ; preds = %cusan_warn251, %mem.cont245
  %144 = load float, ptr %142, align 4, !dbg !182, !tbaa !29
  %145 = fmul contract float %141, %144, !dbg !183
  %146 = fadd contract float %138, %145, !dbg !184
  %147 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 11, !dbg !181
  %cusan_lowerV253 = ptrtoint ptr %147 to i64, !dbg !181
  %148 = add i64 %cusan_lowerV253, 4, !dbg !181
  %cusan_isInvalidRight254 = icmp ugt i64 %148, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff255 = sub i64 %cusan_lowerV253, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft256 = icmp slt i64 %cusan_accessOff255, 0, !dbg !181
  %cusan_isInvalid257 = or i1 %cusan_isInvalidRight254, %cusan_isInvalidLeft256, !dbg !181
  br i1 %cusan_isInvalid257, label %cusan_warn258, label %mem.cont259, !dbg !181, !prof !18

mem.cont259:                                      ; preds = %cusan_warn258, %mem.cont252
  %149 = load float, ptr %147, align 4, !dbg !181, !tbaa !29
  %150 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 11, i64 %40, !dbg !182
  %cusan_lowerV260 = ptrtoint ptr %150 to i64, !dbg !182
  %151 = add i64 %cusan_lowerV260, 4, !dbg !182
  %cusan_isInvalidRight261 = icmp ugt i64 %151, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff262 = sub i64 %cusan_lowerV260, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft263 = icmp slt i64 %cusan_accessOff262, 0, !dbg !182
  %cusan_isInvalid264 = or i1 %cusan_isInvalidRight261, %cusan_isInvalidLeft263, !dbg !182
  br i1 %cusan_isInvalid264, label %cusan_warn265, label %mem.cont266, !dbg !182, !prof !18

mem.cont266:                                      ; preds = %cusan_warn265, %mem.cont259
  %152 = load float, ptr %150, align 4, !dbg !182, !tbaa !29
  %153 = fmul contract float %149, %152, !dbg !183
  %154 = fadd contract float %146, %153, !dbg !184
  %155 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 12, !dbg !181
  %cusan_lowerV267 = ptrtoint ptr %155 to i64, !dbg !181
  %156 = add i64 %cusan_lowerV267, 4, !dbg !181
  %cusan_isInvalidRight268 = icmp ugt i64 %156, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff269 = sub i64 %cusan_lowerV267, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft270 = icmp slt i64 %cusan_accessOff269, 0, !dbg !181
  %cusan_isInvalid271 = or i1 %cusan_isInvalidRight268, %cusan_isInvalidLeft270, !dbg !181
  br i1 %cusan_isInvalid271, label %cusan_warn272, label %mem.cont273, !dbg !181, !prof !18

mem.cont273:                                      ; preds = %cusan_warn272, %mem.cont266
  %157 = load float, ptr %155, align 4, !dbg !181, !tbaa !29
  %158 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 12, i64 %40, !dbg !182
  %cusan_lowerV274 = ptrtoint ptr %158 to i64, !dbg !182
  %159 = add i64 %cusan_lowerV274, 4, !dbg !182
  %cusan_isInvalidRight275 = icmp ugt i64 %159, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff276 = sub i64 %cusan_lowerV274, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft277 = icmp slt i64 %cusan_accessOff276, 0, !dbg !182
  %cusan_isInvalid278 = or i1 %cusan_isInvalidRight275, %cusan_isInvalidLeft277, !dbg !182
  br i1 %cusan_isInvalid278, label %cusan_warn279, label %mem.cont280, !dbg !182, !prof !18

mem.cont280:                                      ; preds = %cusan_warn279, %mem.cont273
  %160 = load float, ptr %158, align 4, !dbg !182, !tbaa !29
  %161 = fmul contract float %157, %160, !dbg !183
  %162 = fadd contract float %154, %161, !dbg !184
  %163 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 13, !dbg !181
  %cusan_lowerV281 = ptrtoint ptr %163 to i64, !dbg !181
  %164 = add i64 %cusan_lowerV281, 4, !dbg !181
  %cusan_isInvalidRight282 = icmp ugt i64 %164, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff283 = sub i64 %cusan_lowerV281, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft284 = icmp slt i64 %cusan_accessOff283, 0, !dbg !181
  %cusan_isInvalid285 = or i1 %cusan_isInvalidRight282, %cusan_isInvalidLeft284, !dbg !181
  br i1 %cusan_isInvalid285, label %cusan_warn286, label %mem.cont287, !dbg !181, !prof !18

mem.cont287:                                      ; preds = %cusan_warn286, %mem.cont280
  %165 = load float, ptr %163, align 4, !dbg !181, !tbaa !29
  %166 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 13, i64 %40, !dbg !182
  %cusan_lowerV288 = ptrtoint ptr %166 to i64, !dbg !182
  %167 = add i64 %cusan_lowerV288, 4, !dbg !182
  %cusan_isInvalidRight289 = icmp ugt i64 %167, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff290 = sub i64 %cusan_lowerV288, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft291 = icmp slt i64 %cusan_accessOff290, 0, !dbg !182
  %cusan_isInvalid292 = or i1 %cusan_isInvalidRight289, %cusan_isInvalidLeft291, !dbg !182
  br i1 %cusan_isInvalid292, label %cusan_warn293, label %mem.cont294, !dbg !182, !prof !18

mem.cont294:                                      ; preds = %cusan_warn293, %mem.cont287
  %168 = load float, ptr %166, align 4, !dbg !182, !tbaa !29
  %169 = fmul contract float %165, %168, !dbg !183
  %170 = fadd contract float %162, %169, !dbg !184
  %171 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 14, !dbg !181
  %cusan_lowerV295 = ptrtoint ptr %171 to i64, !dbg !181
  %172 = add i64 %cusan_lowerV295, 4, !dbg !181
  %cusan_isInvalidRight296 = icmp ugt i64 %172, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff297 = sub i64 %cusan_lowerV295, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft298 = icmp slt i64 %cusan_accessOff297, 0, !dbg !181
  %cusan_isInvalid299 = or i1 %cusan_isInvalidRight296, %cusan_isInvalidLeft298, !dbg !181
  br i1 %cusan_isInvalid299, label %cusan_warn300, label %mem.cont301, !dbg !181, !prof !18

mem.cont301:                                      ; preds = %cusan_warn300, %mem.cont294
  %173 = load float, ptr %171, align 4, !dbg !181, !tbaa !29
  %174 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 14, i64 %40, !dbg !182
  %cusan_lowerV302 = ptrtoint ptr %174 to i64, !dbg !182
  %175 = add i64 %cusan_lowerV302, 4, !dbg !182
  %cusan_isInvalidRight303 = icmp ugt i64 %175, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff304 = sub i64 %cusan_lowerV302, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft305 = icmp slt i64 %cusan_accessOff304, 0, !dbg !182
  %cusan_isInvalid306 = or i1 %cusan_isInvalidRight303, %cusan_isInvalidLeft305, !dbg !182
  br i1 %cusan_isInvalid306, label %cusan_warn307, label %mem.cont308, !dbg !182, !prof !18

mem.cont308:                                      ; preds = %cusan_warn307, %mem.cont301
  %176 = load float, ptr %174, align 4, !dbg !182, !tbaa !29
  %177 = fmul contract float %173, %176, !dbg !183
  %178 = fadd contract float %170, %177, !dbg !184
  %179 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %39, i64 15, !dbg !181
  %cusan_lowerV309 = ptrtoint ptr %179 to i64, !dbg !181
  %180 = add i64 %cusan_lowerV309, 4, !dbg !181
  %cusan_isInvalidRight310 = icmp ugt i64 %180, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), i64 1024), !dbg !181
  %cusan_accessOff311 = sub i64 %cusan_lowerV309, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr) to i64), !dbg !181
  %cusan_isInvalidLeft312 = icmp slt i64 %cusan_accessOff311, 0, !dbg !181
  %cusan_isInvalid313 = or i1 %cusan_isInvalidRight310, %cusan_isInvalidLeft312, !dbg !181
  br i1 %cusan_isInvalid313, label %cusan_warn314, label %mem.cont315, !dbg !181, !prof !18

mem.cont315:                                      ; preds = %cusan_warn314, %mem.cont308
  %181 = load float, ptr %179, align 4, !dbg !181, !tbaa !29
  %182 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 15, i64 %40, !dbg !182
  %cusan_lowerV316 = ptrtoint ptr %182 to i64, !dbg !182
  %183 = add i64 %cusan_lowerV316, 4, !dbg !182
  %cusan_isInvalidRight317 = icmp ugt i64 %183, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), i64 1024), !dbg !182
  %cusan_accessOff318 = sub i64 %cusan_lowerV316, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr) to i64), !dbg !182
  %cusan_isInvalidLeft319 = icmp slt i64 %cusan_accessOff318, 0, !dbg !182
  %cusan_isInvalid320 = or i1 %cusan_isInvalidRight317, %cusan_isInvalidLeft319, !dbg !182
  br i1 %cusan_isInvalid320, label %cusan_warn321, label %mem.cont322, !dbg !182, !prof !18

mem.cont322:                                      ; preds = %cusan_warn321, %mem.cont315
  %184 = load float, ptr %182, align 4, !dbg !182, !tbaa !29
  %185 = fmul contract float %181, %184, !dbg !183
  %186 = fadd contract float %178, %185, !dbg !184
  %187 = mul nsw i32 %21, %1
  %188 = add nsw i32 %187, %26
  %189 = sext i32 %188 to i64
  %190 = getelementptr inbounds float, ptr %0, i64 %189
  %cusan_origPtrInt23 = ptrtoint ptr %0 to i64, !dbg !185
  %cusan_gepPtrInt24 = ptrtoint ptr %190 to i64, !dbg !185
  %cusan_isLocalShifted25 = lshr i64 %cusan_origPtrInt23, 48, !dbg !185
  %cusan_isLocal26 = and i64 %cusan_isLocalShifted25, 1, !dbg !185
  %cusan_dynOff27 = mul i64 %cusan_isLocal26, 8, !dbg !185
  %cusan_dynOff28 = add i64 %cusan_dynOff27, 41, !dbg !185
  %cusan_tagPart29 = lshr i64 %cusan_origPtrInt23, %cusan_dynOff28, !dbg !185
  %cusan_tag30 = and i64 %cusan_tagPart29, 63, !dbg !185
  %cusan_shiftBaseSize31 = add i64 %cusan_tag30, 3, !dbg !185
  %cusan_leastBits32 = xor i64 %cusan_origPtrInt23, %cusan_gepPtrInt24, !dbg !185
  %cusan_isInvalid33 = lshr i64 %cusan_leastBits32, %cusan_shiftBaseSize31, !dbg !185
  %cusan_isInvalidCmp34 = icmp ugt i64 %cusan_isInvalid33, 0, !dbg !185
  %cusan_isInvalidZExt35 = zext i1 %cusan_isInvalidCmp34 to i64, !dbg !185
  %cusan_isInvalidShifted36 = shl i64 %cusan_isInvalidZExt35, 63, !dbg !185
  %cusan_newGEPInt37 = or i64 %cusan_gepPtrInt24, %cusan_isInvalidShifted36, !dbg !185
  %cusan_newGEP38 = inttoptr i64 %cusan_newGEPInt37 to ptr, !dbg !185
  %cusan_ptrInt323 = ptrtoint ptr %190 to i64, !dbg !185
  %cusan_isInvalidPtr324 = icmp uge i64 %cusan_ptrInt323, -9223372036854775808, !dbg !185
  %cusan_rawPtrInt325 = and i64 %cusan_ptrInt323, -1152640029630136321, !dbg !185
  %cusan_rawPtr326 = inttoptr i64 %cusan_rawPtrInt325 to ptr, !dbg !185
  %cusan_isLocalShifted327 = lshr i64 %cusan_ptrInt323, 48, !dbg !185
  %cusan_isLocal328 = and i64 %cusan_isLocalShifted327, 1, !dbg !185
  %cusan_dynOff329 = mul i64 %cusan_isLocal328, 8, !dbg !185
  %cusan_dynOff330 = add i64 %cusan_dynOff329, 41, !dbg !185
  %cusan_ptrEpoch331 = lshr i64 %cusan_ptrInt323, 54, !dbg !185
  %cusan_ptrEpochCast332 = trunc i64 %cusan_ptrEpoch331 to i8, !dbg !185
  %cusan_isEpochInvalid333 = icmp ugt i8 %cusan_ptrEpochCast332, %cusan_epochRem, !dbg !185
  %cusan_isLocali1334 = trunc i64 %cusan_isLocal328 to i1, !dbg !185
  %cusan_isEpochInvalidOrPtr335 = and i1 %cusan_isEpochInvalid333, %cusan_isLocali1334, !dbg !185
  %cusan_tagPart336 = lshr i64 %cusan_ptrInt323, %cusan_dynOff330, !dbg !185
  %cusan_tag337 = and i64 %cusan_tagPart336, 63, !dbg !185
  %cusan_alignMask338 = shl i64 8, %cusan_tag337, !dbg !185
  %cusan_alignMask339 = sub i64 %cusan_alignMask338, 1, !dbg !185
  %cusan_alignMask340 = xor i64 %cusan_alignMask339, -1, !dbg !185
  %cusan_alignedPtrInt341 = and i64 %cusan_rawPtrInt325, %cusan_alignMask340, !dbg !185
  %cusan_alignedPtr342 = inttoptr i64 %cusan_alignedPtrInt341 to ptr, !dbg !185
  %cusan_exactSize343 = load i64, ptr %cusan_alignedPtr342, align 8, !dbg !185
  %cusan_bound344 = add i64 %cusan_rawPtrInt325, 4, !dbg !185
  %cusan_sizeBound345 = add i64 %cusan_alignedPtrInt341, %cusan_exactSize343, !dbg !185
  %cusan_isInvalid346 = icmp ugt i64 %cusan_bound344, %cusan_sizeBound345, !dbg !185
  %cusan_accessOff347 = sub i64 %cusan_rawPtrInt325, %cusan_alignedPtrInt341, !dbg !185
  %cusan_isInvalidLeft348 = icmp slt i64 %cusan_accessOff347, 8, !dbg !185
  %cusan_isInvalid349 = or i1 %cusan_isInvalid346, %cusan_isInvalidLeft348, !dbg !185
  %cusan_isInvalidFinal350 = or i1 %cusan_isInvalid349, %cusan_isInvalidPtr324, !dbg !185
  %cusan_isInvalidOrEpoch351 = or i1 %cusan_isInvalidFinal350, %cusan_isEpochInvalidOrPtr335, !dbg !185
  br i1 %cusan_isInvalidOrEpoch351, label %cusan_warn352, label %mem.cont353, !dbg !185, !prof !18

mem.cont353:                                      ; preds = %cusan_warn352, %mem.cont322
  %191 = load float, ptr %cusan_rawPtr326, align 4, !dbg !185, !tbaa !29, !cusan_instrumented !13
  %192 = fsub contract float %191, %186, !dbg !185
  %cusan_ptrInt354 = ptrtoint ptr %cusan_newGEP38 to i64, !dbg !185
  %cusan_isInvalidPtr355 = icmp uge i64 %cusan_ptrInt354, -9223372036854775808, !dbg !185
  %cusan_rawPtrInt356 = and i64 %cusan_ptrInt354, -1152640029630136321, !dbg !185
  %cusan_rawPtr357 = inttoptr i64 %cusan_rawPtrInt356 to ptr, !dbg !185
  %cusan_isLocalShifted358 = lshr i64 %cusan_ptrInt354, 48, !dbg !185
  %cusan_isLocal359 = and i64 %cusan_isLocalShifted358, 1, !dbg !185
  %cusan_dynOff360 = mul i64 %cusan_isLocal359, 8, !dbg !185
  %cusan_dynOff361 = add i64 %cusan_dynOff360, 41, !dbg !185
  %cusan_ptrEpoch362 = lshr i64 %cusan_ptrInt354, 54, !dbg !185
  %cusan_ptrEpochCast363 = trunc i64 %cusan_ptrEpoch362 to i8, !dbg !185
  %cusan_isEpochInvalid364 = icmp ugt i8 %cusan_ptrEpochCast363, %cusan_epochRem, !dbg !185
  %cusan_isLocali1365 = trunc i64 %cusan_isLocal359 to i1, !dbg !185
  %cusan_isEpochInvalidOrPtr366 = and i1 %cusan_isEpochInvalid364, %cusan_isLocali1365, !dbg !185
  %cusan_tagPart367 = lshr i64 %cusan_ptrInt354, %cusan_dynOff361, !dbg !185
  %cusan_tag368 = and i64 %cusan_tagPart367, 63, !dbg !185
  %cusan_alignMask369 = shl i64 8, %cusan_tag368, !dbg !185
  %cusan_alignMask370 = sub i64 %cusan_alignMask369, 1, !dbg !185
  %cusan_alignMask371 = xor i64 %cusan_alignMask370, -1, !dbg !185
  %cusan_alignedPtrInt372 = and i64 %cusan_rawPtrInt356, %cusan_alignMask371, !dbg !185
  %cusan_alignedPtr373 = inttoptr i64 %cusan_alignedPtrInt372 to ptr, !dbg !185
  %cusan_exactSize374 = load i64, ptr %cusan_alignedPtr373, align 8, !dbg !185
  %cusan_bound375 = add i64 %cusan_rawPtrInt356, 4, !dbg !185
  %cusan_sizeBound376 = add i64 %cusan_alignedPtrInt372, %cusan_exactSize374, !dbg !185
  %cusan_isInvalid377 = icmp ugt i64 %cusan_bound375, %cusan_sizeBound376, !dbg !185
  %cusan_accessOff378 = sub i64 %cusan_rawPtrInt356, %cusan_alignedPtrInt372, !dbg !185
  %cusan_isInvalidLeft379 = icmp slt i64 %cusan_accessOff378, 8, !dbg !185
  %cusan_isInvalid380 = or i1 %cusan_isInvalid377, %cusan_isInvalidLeft379, !dbg !185
  %cusan_isInvalidFinal381 = or i1 %cusan_isInvalid380, %cusan_isInvalidPtr355, !dbg !185
  %cusan_isInvalidOrEpoch382 = or i1 %cusan_isInvalidFinal381, %cusan_isEpochInvalidOrPtr366, !dbg !185
  br i1 %cusan_isInvalidOrEpoch382, label %cusan_warn383, label %mem.cont384, !dbg !185, !prof !18

mem.cont384:                                      ; preds = %cusan_warn383, %mem.cont353
  store float %192, ptr %cusan_rawPtr357, align 4, !dbg !185, !tbaa !29, !cusan_instrumented !13
  br label %193, !dbg !186

193:                                              ; preds = %mem.cont384, %mem.cont98
  ret void, !dbg !187

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !148, !cusan_instrumented !13
  br label %mem.cont, !dbg !148

cusan_warn52:                                     ; preds = %31
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !169, !cusan_instrumented !13
  br label %mem.cont53, !dbg !169

cusan_warn59:                                     ; preds = %37
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !171, !cusan_instrumented !13
  br label %mem.cont60, !dbg !171

cusan_warn90:                                     ; preds = %47
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !177, !cusan_instrumented !13
  br label %mem.cont91, !dbg !177

cusan_warn97:                                     ; preds = %53
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !171, !cusan_instrumented !13
  br label %mem.cont98, !dbg !171

cusan_warn104:                                    ; preds = %58
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont105, !dbg !181

cusan_warn111:                                    ; preds = %mem.cont105
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont112, !dbg !182

cusan_warn118:                                    ; preds = %mem.cont112
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont119, !dbg !181

cusan_warn125:                                    ; preds = %mem.cont119
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont126, !dbg !182

cusan_warn132:                                    ; preds = %mem.cont126
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont133, !dbg !181

cusan_warn139:                                    ; preds = %mem.cont133
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont140, !dbg !182

cusan_warn146:                                    ; preds = %mem.cont140
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont147, !dbg !181

cusan_warn153:                                    ; preds = %mem.cont147
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont154, !dbg !182

cusan_warn160:                                    ; preds = %mem.cont154
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont161, !dbg !181

cusan_warn167:                                    ; preds = %mem.cont161
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont168, !dbg !182

cusan_warn174:                                    ; preds = %mem.cont168
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont175, !dbg !181

cusan_warn181:                                    ; preds = %mem.cont175
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont182, !dbg !182

cusan_warn188:                                    ; preds = %mem.cont182
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont189, !dbg !181

cusan_warn195:                                    ; preds = %mem.cont189
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont196, !dbg !182

cusan_warn202:                                    ; preds = %mem.cont196
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont203, !dbg !181

cusan_warn209:                                    ; preds = %mem.cont203
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont210, !dbg !182

cusan_warn216:                                    ; preds = %mem.cont210
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont217, !dbg !181

cusan_warn223:                                    ; preds = %mem.cont217
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont224, !dbg !182

cusan_warn230:                                    ; preds = %mem.cont224
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont231, !dbg !181

cusan_warn237:                                    ; preds = %mem.cont231
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont238, !dbg !182

cusan_warn244:                                    ; preds = %mem.cont238
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont245, !dbg !181

cusan_warn251:                                    ; preds = %mem.cont245
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont252, !dbg !182

cusan_warn258:                                    ; preds = %mem.cont252
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont259, !dbg !181

cusan_warn265:                                    ; preds = %mem.cont259
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont266, !dbg !182

cusan_warn272:                                    ; preds = %mem.cont266
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont273, !dbg !181

cusan_warn279:                                    ; preds = %mem.cont273
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont280, !dbg !182

cusan_warn286:                                    ; preds = %mem.cont280
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont287, !dbg !181

cusan_warn293:                                    ; preds = %mem.cont287
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont294, !dbg !182

cusan_warn300:                                    ; preds = %mem.cont294
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont301, !dbg !181

cusan_warn307:                                    ; preds = %mem.cont301
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont308, !dbg !182

cusan_warn314:                                    ; preds = %mem.cont308
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !181, !cusan_instrumented !13
  br label %mem.cont315, !dbg !181

cusan_warn321:                                    ; preds = %mem.cont315
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !182, !cusan_instrumented !13
  br label %mem.cont322, !dbg !182

cusan_warn352:                                    ; preds = %mem.cont322
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !185, !cusan_instrumented !13
  br label %mem.cont353, !dbg !185

cusan_warn383:                                    ; preds = %mem.cont353
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !185, !cusan_instrumented !13
  br label %mem.cont384, !dbg !185
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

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
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #4

attributes #0 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent nocallback nounwind }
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
!7 = !DIFile(filename: "lud_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/lud/cuda")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "lud_diagonal", scope: !7, file: !7, line: 7, type: !12, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 54, column: 3, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 54, type: !12, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!17 = distinct !DILocation(line: 11, column: 31, scope: !11)
!18 = !{!"branch_weights", i32 0, i32 1}
!19 = !DILocation(line: 11, column: 29, scope: !11)
!20 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 12, column: 31, scope: !11)
!23 = !DILocation(line: 12, column: 29, scope: !11)
!24 = !DILocation(line: 14, column: 20, scope: !11)
!25 = !DILocation(line: 14, column: 33, scope: !11)
!26 = !DILocation(line: 15, column: 57, scope: !11)
!27 = !DILocation(line: 15, column: 70, scope: !11)
!28 = !DILocation(line: 15, column: 44, scope: !11)
!29 = !{!30, !30, i64 0}
!30 = !{!"float", !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C++ TBAA"}
!33 = !DILocation(line: 16, column: 5, scope: !11)
!34 = !DILocation(line: 0, scope: !11)
!35 = !DILocation(line: 20, column: 5, scope: !11)
!36 = !DILocation(line: 22, column: 5, scope: !11)
!37 = !DILocation(line: 23, column: 26, scope: !11)
!38 = !DILocation(line: 23, column: 31, scope: !11)
!39 = !DILocation(line: 24, column: 13, scope: !11)
!40 = !DILocation(line: 25, column: 43, scope: !11)
!41 = !DILocation(line: 25, column: 68, scope: !11)
!42 = !DILocation(line: 25, column: 66, scope: !11)
!43 = !DILocation(line: 25, column: 40, scope: !11)
!44 = !DILocation(line: 24, column: 33, scope: !11)
!45 = distinct !{!45, !39, !46, !47}
!46 = !DILocation(line: 25, column: 79, scope: !11)
!47 = !{!"llvm.loop.mustprogress"}
!48 = !DILocation(line: 26, column: 63, scope: !11)
!49 = !DILocation(line: 26, column: 38, scope: !11)
!50 = !DILocation(line: 26, column: 61, scope: !11)
!51 = !DILocation(line: 26, column: 36, scope: !11)
!52 = !DILocation(line: 27, column: 9, scope: !11)
!53 = !DILocation(line: 28, column: 9, scope: !11)
!54 = !DILocation(line: 30, column: 26, scope: !11)
!55 = !DILocation(line: 30, column: 32, scope: !11)
!56 = !DILocation(line: 31, column: 27, scope: !11)
!57 = !DILocation(line: 33, column: 46, scope: !11)
!58 = !DILocation(line: 31, column: 13, scope: !11)
!59 = !DILocation(line: 32, column: 53, scope: !11)
!60 = !DILocation(line: 32, column: 78, scope: !11)
!61 = !DILocation(line: 32, column: 76, scope: !11)
!62 = !DILocation(line: 32, column: 50, scope: !11)
!63 = !DILocation(line: 31, column: 33, scope: !11)
!64 = distinct !{!64, !58, !65, !47}
!65 = !DILocation(line: 32, column: 99, scope: !11)
!66 = !DILocation(line: 33, column: 49, scope: !11)
!67 = !DILocation(line: 33, column: 74, scope: !11)
!68 = !DILocation(line: 33, column: 72, scope: !11)
!69 = !DILocation(line: 34, column: 9, scope: !11)
!70 = !DILocation(line: 35, column: 9, scope: !11)
!71 = !DILocation(line: 22, column: 34, scope: !11)
!72 = !DILocation(line: 22, column: 19, scope: !11)
!73 = distinct !{!73, !36, !74, !47}
!74 = !DILocation(line: 36, column: 5, scope: !11)
!75 = !DILocation(line: 38, column: 33, scope: !11)
!76 = !DILocation(line: 39, column: 51, scope: !11)
!77 = !DILocation(line: 39, column: 49, scope: !11)
!78 = !DILocation(line: 40, column: 5, scope: !11)
!79 = !DILocation(line: 41, column: 1, scope: !11)
!80 = distinct !DISubprogram(name: "lud_perimeter", scope: !7, file: !7, line: 43, type: !12, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!81 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !82)
!82 = distinct !DILocation(line: 48, column: 14, scope: !80)
!83 = !DILocation(line: 52, column: 16, scope: !80)
!84 = !DILocation(line: 52, column: 21, scope: !80)
!85 = !DILocation(line: 54, column: 3, scope: !15, inlinedAt: !86)
!86 = !DILocation(line: 0, scope: !80)
!87 = !DILocation(line: 52, column: 34, scope: !80)
!88 = !DILocation(line: 53, column: 57, scope: !80)
!89 = !DILocation(line: 53, column: 79, scope: !80)
!90 = !DILocation(line: 53, column: 32, scope: !80)
!91 = !DILocation(line: 53, column: 9, scope: !80)
!92 = !DILocation(line: 57, column: 5, scope: !80)
!93 = !DILocation(line: 62, column: 44, scope: !80)
!94 = !DILocation(line: 64, column: 22, scope: !80)
!95 = !DILocation(line: 64, column: 35, scope: !80)
!96 = !DILocation(line: 65, column: 53, scope: !80)
!97 = !DILocation(line: 65, column: 66, scope: !80)
!98 = !DILocation(line: 65, column: 38, scope: !80)
!99 = !DILocation(line: 73, column: 53, scope: !80)
!100 = !DILocation(line: 73, column: 66, scope: !80)
!101 = !DILocation(line: 73, column: 38, scope: !80)
!102 = !DILocation(line: 73, column: 9, scope: !80)
!103 = !DILocation(line: 72, column: 35, scope: !80)
!104 = !DILocation(line: 77, column: 5, scope: !80)
!105 = !DILocation(line: 79, column: 5, scope: !80)
!106 = !DILocation(line: 87, column: 5, scope: !80)
!107 = !DILocation(line: 80, column: 25, scope: !80)
!108 = !DILocation(line: 80, column: 30, scope: !80)
!109 = !DILocation(line: 81, column: 13, scope: !80)
!110 = !DILocation(line: 82, column: 37, scope: !80)
!111 = !DILocation(line: 82, column: 49, scope: !80)
!112 = !DILocation(line: 82, column: 47, scope: !80)
!113 = !DILocation(line: 82, column: 34, scope: !80)
!114 = !DILocation(line: 81, column: 33, scope: !80)
!115 = distinct !{!115, !109, !116, !47}
!116 = !DILocation(line: 82, column: 64, scope: !80)
!117 = !DILocation(line: 84, column: 9, scope: !80)
!118 = !DILocation(line: 79, column: 34, scope: !80)
!119 = !DILocation(line: 79, column: 19, scope: !80)
!120 = distinct !{!120, !105, !121, !47}
!121 = !DILocation(line: 85, column: 5, scope: !80)
!122 = !DILocation(line: 88, column: 25, scope: !80)
!123 = !DILocation(line: 88, column: 30, scope: !80)
!124 = !DILocation(line: 89, column: 33, scope: !80)
!125 = !DILocation(line: 89, column: 30, scope: !80)
!126 = !DILocation(line: 90, column: 9, scope: !80)
!127 = !DILocation(line: 91, column: 9, scope: !80)
!128 = !DILocation(line: 93, column: 25, scope: !80)
!129 = !DILocation(line: 93, column: 29, scope: !80)
!130 = !DILocation(line: 94, column: 43, scope: !80)
!131 = !DILocation(line: 94, column: 62, scope: !80)
!132 = !DILocation(line: 94, column: 60, scope: !80)
!133 = !DILocation(line: 94, column: 40, scope: !80)
!134 = !DILocation(line: 95, column: 9, scope: !80)
!135 = !DILocation(line: 96, column: 9, scope: !80)
!136 = !DILocation(line: 87, column: 34, scope: !80)
!137 = !DILocation(line: 87, column: 19, scope: !80)
!138 = distinct !{!138, !106, !139, !47}
!139 = !DILocation(line: 97, column: 5, scope: !80)
!140 = !DILocation(line: 100, column: 35, scope: !80)
!141 = !DILocation(line: 101, column: 55, scope: !80)
!142 = !DILocation(line: 101, column: 53, scope: !80)
!143 = !DILocation(line: 104, column: 55, scope: !80)
!144 = !DILocation(line: 104, column: 53, scope: !80)
!145 = !DILocation(line: 104, column: 9, scope: !80)
!146 = !DILocation(line: 105, column: 1, scope: !80)
!147 = distinct !DISubprogram(name: "lud_internal", scope: !7, file: !7, line: 107, type: !12, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!148 = !DILocation(line: 112, column: 29, scope: !147)
!149 = !DILocation(line: 67, column: 3, scope: !150, inlinedAt: !151)
!150 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !16, file: !16, line: 67, type: !12, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!151 = distinct !DILocation(line: 112, column: 44, scope: !147)
!152 = !DILocation(line: 112, column: 55, scope: !147)
!153 = !DILocation(line: 54, column: 3, scope: !15, inlinedAt: !154)
!154 = distinct !DILocation(line: 112, column: 70, scope: !147)
!155 = !DILocation(line: 112, column: 42, scope: !147)
!156 = !DILocation(line: 112, column: 68, scope: !147)
!157 = !DILocation(line: 66, column: 3, scope: !158, inlinedAt: !159)
!158 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !16, file: !16, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!159 = distinct !DILocation(line: 113, column: 44, scope: !147)
!160 = !DILocation(line: 113, column: 55, scope: !147)
!161 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !162)
!162 = distinct !DILocation(line: 113, column: 70, scope: !147)
!163 = !DILocation(line: 113, column: 42, scope: !147)
!164 = !DILocation(line: 113, column: 68, scope: !147)
!165 = !DILocation(line: 115, column: 20, scope: !147)
!166 = !DILocation(line: 115, column: 33, scope: !147)
!167 = !DILocation(line: 116, column: 59, scope: !147)
!168 = !DILocation(line: 116, column: 81, scope: !147)
!169 = !DILocation(line: 116, column: 46, scope: !147)
!170 = !DILocation(line: 116, column: 9, scope: !147)
!171 = !DILocation(line: 0, scope: !147)
!172 = !DILocation(line: 120, column: 17, scope: !147)
!173 = !DILocation(line: 120, column: 32, scope: !147)
!174 = !DILocation(line: 120, column: 45, scope: !147)
!175 = !DILocation(line: 121, column: 71, scope: !147)
!176 = !DILocation(line: 121, column: 84, scope: !147)
!177 = !DILocation(line: 121, column: 46, scope: !147)
!178 = !DILocation(line: 121, column: 9, scope: !147)
!179 = !DILocation(line: 125, column: 5, scope: !147)
!180 = !DILocation(line: 132, column: 33, scope: !147)
!181 = !DILocation(line: 129, column: 16, scope: !147)
!182 = !DILocation(line: 129, column: 43, scope: !147)
!183 = !DILocation(line: 129, column: 41, scope: !147)
!184 = !DILocation(line: 129, column: 13, scope: !147)
!185 = !DILocation(line: 133, column: 49, scope: !147)
!186 = !DILocation(line: 133, column: 9, scope: !147)
!187 = !DILocation(line: 134, column: 1, scope: !147)
